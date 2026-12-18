"""Play Valhalla in SkoolKit's C simulator with scripted keypresses.

Usage: play.py SNAPSHOT MAPFILE [SEED] < commands.txt
Each input line is typed and followed by ENTER. Records executed addresses
(union across runs) in MAPFILE and writes screenshots to work/shots/.
"""
import sys, os, re
from skoolkit.snapshot import Snapshot
from skoolkit.simutils import from_snapshot
from skoolkit.csimulator import CSimulator
from skoolkit.image import ImageWriter
from skoolkit.graphics import Frame, scr_udgs

KEYS = {}
rows = ['^zxcv', 'asdfg', 'qwert', '12345', '09876', 'poiuy', '\nlkjh', ' $mnb']
for r, s in enumerate(rows):
    for b, ch in enumerate(s):
        KEYS[ch] = (r, 1 << b)
KEYS['_'] = KEYS[' ']

class Tracer:
    def __init__(self):
        self.keyboard = [0] * 8
        self.border = 0
    def read_port(self, registers, port):
        if port % 2 == 0:
            h = (port // 256) ^ 0xFF
            v = 0x40
            i = 0
            while h:
                if h % 2:
                    v |= self.keyboard[i]
                h //= 2
                i += 1
            return v ^ 0xFF
        return 0xFF
    def write_port(self, registers, port, value, offset=0):
        pass

def main():
    snap = Snapshot.get(sys.argv[1])
    mapfile = sys.argv[2]
    seed = int(sys.argv[3]) if len(sys.argv) > 3 else None
    sim = from_snapshot(CSimulator, snap, config={'fast_djnz': True, 'fast_ldir': True})
    mem = sim.memory
    if seed is not None:
        mem[23672] = seed % 256; mem[23673] = (seed // 256) % 256
    tracer = Tracer()
    sim.set_tracer(tracer)
    exec_map = set()
    if os.path.exists(mapfile):
        exec_map = {int(l) for l in open(mapfile)}
    script = []  # list of (keys-to-hold or None, frames)
    lines = [l.rstrip('\n') for l in sys.stdin]
    script.append((None, 400))
    for line in lines:
        if line.startswith('#wait '):
            script.append((None, int(line[6:]))); continue
        if line.startswith(('#poke ', '#dump', '#quiet', '#setvar')):
            script.append(((line,), 0)); continue
        if line.startswith('#hold '):
            _, keys, n = line.split()
            script.append((keys.split('+'), int(n))); continue
        script.append((['^', '1'], 20)); script.append((None, 12))
        for tok in re.findall(r'\{[^}]+\}|.', line):
            if tok.startswith('{'):
                script.append((tok[1:-1].split("+"), 20))
            else:
                script.append((tok.lower(), 20))
            script.append((None, 12))
        script.append(("\n", 20)); script.append((None, 100)); script.append(("WAIT", 0))
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import vars as V
    def num(v, name):
        a = v[name][2]
        return mem[a+2] + 256*mem[a+3]
    def directive(line):
        v = V.parse(mem)
        if line.startswith('#quiet'):
            keep = {1} | {int(x) for x in line.split()[1:]}
            c = v['c$'][2]; g = v['g$'][2]
            for n in range(2, 40):
                if n not in keep:
                    mem[c+(n-1)*20+12] = 81
            for j in range(32):
                a = g + j*2
                if mem[a] not in (0,) and mem[a] not in keep:
                    mem[a] = 0; mem[a+1] = 0
        elif line.startswith('#setvar'):
            _, name, val = line.split(); a = v[name][2]; val = int(val)
            mem[a:a+5] = bytes([0, 0, val % 256, val // 256, 0])
        elif line.startswith('#poke '):
            _, a, val = line.split()
            if a.startswith('c$'):   # c$(n,k) as c$:n:k
                _, n, k = a.split(':'); a = v['c$'][2] + (int(n)-1)*20 + int(k)-1
            a = int(a); mem[a] = int(val)
        else:
            n = bytes(mem[v['n$'][2]:v['n$'][2]+640]).decode('latin1')
            print('--- dump: h=%d ph=%d' % (num(v,'h'), num(v,'ph')))
            rows = [n[r:r+32].rstrip() for r in range(0, 640, 32)]
            rows = [t for t in rows if t.strip()]
            if os.environ.get('LAST'): rows = rows[-int(os.environ['LAST']):]
            for t in rows: print('   |' + t)
            c = v['c$'][2]
            for k in map(int, os.environ.get('CH','1,2').split(',')):
                rec = list(mem[c+(k-1)*20:c+k*20])
                print('   c$(%d)=%s' % (k, rec))
            if os.environ.get('FIND'):
                mb = v['m$'][2]
                for code in map(int, os.environ['FIND'].split(',')):
                    locs = [h for h in range(1, 82) for k in (6, 8, 10, 12, 14, 16) if mem[mb+(h-1)*18+k-1] == code]
                    print('   object', code, 'on the floor at locations', locs)
            print('   frames', state['frames'], 'ERR_NR', mem[23610], 'PPC', mem[23621]+256*mem[23622], 'SUBPPC', mem[23623], 'NEWPPC', mem[23618]+256*mem[23619])
    state = {'i': 0, 'left': script[0][1], 'frames': 0}
    def apply(i):
        kb = tracer.keyboard
        for r in range(8): kb[r] = 0
        ch = script[i][0]
        if isinstance(ch, tuple):
            directive(ch[0]); ch = None
        if ch and ch != 'WAIT':
            for c in (ch if isinstance(ch, list) else [ch]):
                r, b = KEYS[c]; kb[r] |= b
    apply(0)
    def draw(scr, frame, border, keyboard):
        state['frames'] += 1
        if os.environ.get('DBG') and state['frames'] % 10 == 0:
            print(state['frames'], state['i'], script[state['i']][0], mem[53939], mem[53942], mem[23611], mem[23560], sim.registers[24])
        state['left'] -= 1
        if script[state['i']][0] == 'WAIT':
            state['left'] = 0 if (mem[53939] & 3) == 0 and state.get('w', 0) > 50 else 1
            state['w'] = state.get('w', 0) + 1
            if state['w'] > 20000: state['left'] = 0
        if state['left'] <= 0:
            state['w'] = 0
            state['i'] += 1
            if state['i'] >= len(script):
                return False
            state['left'] = script[state['i']][1]
            apply(state['i'])
        return True
    stopf = int(os.environ.get('STOPF', '0'))
    if stopf:
        def draw2(scr, frame, border, keyboard):
            r = draw(scr, frame, border, keyboard)
            return r and state['frames'] < stopf
        sim.trace(sim.registers[24], -1, 0, 0, True, draw2, exec_map, tracer.keyboard, None, None)
        from skoolkit.traceutils import disassemble
        pcs = []
        def tf(pc, i, t0):
            if 23755 <= pc < 65536 and not (65129 <= pc < 65320): pcs.append(pc)
        def draw3(scr, frame, border, keyboard):
            r = draw(scr, frame, border, keyboard)
            return r and state['frames'] < stopf + int(os.environ.get('NF', '15'))
        sim.trace(sim.registers[24], -1, 0, 0, True, draw3, exec_map, tracer.keyboard, lambda pc: '', tf)
        last = None
        for pc in pcs:
            if pc != last: print(pc, end=' ')
            last = pc
        print()
        return
    sim.trace(sim.registers[24], -1, 0, 0, True, draw, exec_map, tracer.keyboard, None, None)
    with open(mapfile, 'w') as f:
        for a in sorted(exec_map):
            f.write(f'{a}\n')
    out = sys.argv[4] if len(sys.argv) > 4 else 'work/end.png'
    scr = mem[16384:23296]
    iw = ImageWriter()
    with open(out, 'wb') as f:
        iw.write_image([Frame(scr_udgs(mem, 0, 0, 32, 24), 2)], f)
    open(out + '.mem', 'wb').write(bytes(mem[16384:65536]))
    print('frames', state['frames'], 'PC', sim.registers[24], 'map', len(exec_map))

main()
