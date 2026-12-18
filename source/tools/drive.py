"""Interactive scripted play of Valhalla in SkoolKit's C simulator.

A strategy is a generator that yields command strings (typed followed by ENTER)
or ('#poke', ...) tuples; between commands it can read the game state through the
Game object g (g.h, g.c(n, k), g.new_text, g.strength ...).

Usage: drive.py STRATEGY_MODULE [SEED]    (module defines strategy(g))
"""
import sys, os, re, importlib
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from skoolkit.snapshot import Snapshot
from skoolkit.simutils import from_snapshot
from skoolkit.csimulator import CSimulator
import vars as V

SETTLE = int(os.environ.get("SETTLE", "10"))
HOLD = int(os.environ.get("HOLD", "20"))
GAP = int(os.environ.get("GAP", "12"))
KEYS = {}
rows = ['^zxcv', 'asdfg', 'qwert', '12345', '09876', 'poiuy', '\nlkjh', ' $mnb']
for r, s in enumerate(rows):
    for b, ch in enumerate(s):
        KEYS[ch] = (r, 1 << b)


class Tracer:
    def __init__(self):
        self.keyboard = [0] * 8
        self.border = 0
    printer = None  # a list: a ZX Printer is attached and every byte written to port 251 is appended to it
    rec = None      # a list: every write to port 254 is appended as (T-states, value) (a tape being saved)
    play = None     # (edges, offset): the EAR bit read from port 254 follows these edge times (a tape being played)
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
            v ^= 0xFF
            if self.play is not None:
                import bisect
                edges, off = self.play
                if off is None and 0x05E0 <= registers[24] < 0x0600:      # the first read made by the ROM's LD-EDGE routine starts the tape
                    self.play = (edges, registers[25] + 20000 - edges[0]); edges, off = self.play
                if off is not None:
                    n = bisect.bisect_right(edges, registers[25] - off)
                    if n % 2: v |= 0x40
            return v
        if self.printer is not None and port & 0xFF == 0xFB:
            return 0x81         # a ZX Printer that is present (bit 6 clear) and always ready (bit 7 and bit 0 set)
        return 0xFF
    def write_port(self, registers, port, value, offset=0):
        if self.rec is not None and port % 2 == 0:
            self.rec.append((registers[25], value))
        if self.printer is not None and port & 0xFF == 0xFB:
            self.printer.append(value)


class Game:
    def __init__(self, snapshot, seed=None, strategy=None, resume=None):
        snap = Snapshot.get(snapshot)
        self.sim = from_snapshot(CSimulator, snap, config={'fast_djnz': True, 'fast_ldir': True})
        self.mem = self.sim.memory
        self.resumed = False
        if resume:
            import pickle
            m, regs, n = pickle.load(open(resume, 'rb'))
            for i, b in enumerate(m): self.mem[16384 + i] = b
            for i, v in enumerate(regs): self.sim.registers[i] = v
            self.resumed = True
        if seed is not None:
            self.mem[23672] = seed % 256; self.mem[23673] = (seed // 256) % 256
        self.tracer = Tracer()
        self.sim.set_tracer(self.tracer)
        self.frames = 0
        self.script = [(None, 60 if self.resumed else 400)]      # (keys, frames)
        self.gen = strategy(self) if strategy else None
        self.idx = 0
        self.left = 60 if self.resumed else 400
        self.waiting = False
        self.wait_n = 0
        self.seen = False
        self.stable = 0
        self.done = False
        self.log = []
        self.old_rows = self.rows()
        self.new_text = ''
        self.last_cmd = ''
        self.ncmds = 0
        self.hook = None          # a function called once per frame (it must not change the game)

    # ---- state access
    def vars(self):
        return V.parse(self.mem)
    def num(self, name):
        a = self.vars()[name][2]
        return self.mem[a+2] + 256*self.mem[a+3]
    @property
    def h(self):
        return self.num('h')
    def c(self, n, k):
        return self.mem[self.vars()['c$'][2] + (n-1)*20 + k - 1]
    def set_c(self, n, k, val):
        self.mem[self.vars()['c$'][2] + (n-1)*20 + k - 1] = val
    @property
    def strength(self):
        return self.c(1, 20)
    def items(self, n=1):
        return [self.c(n, k) for k in range(1, 13) if self.c(n, k)]
    def has(self, code, n=1):
        return code in self.items(n)
    def loc(self, n):
        return self.c(n, 13)
    def rows(self):
        v = self.vars()
        a = v['n$'][2]
        t = bytes(self.mem[a:a+640]).decode('latin1')
        return [t[r:r+32].rstrip() for r in range(0, 640, 32)]
    def floor(self, h=None):
        h = h or self.h
        v = self.vars()['m$'][2]
        rec = self.mem[v+(h-1)*18: v+h*18]
        return list(rec[5:16])

    # ---- keyboard script
    def queue_cmd(self, line):
        s = self.script
        s.append((['^', '1'], 20)); s.append((None, 12))
        for ch in line:
            s.append((ch.lower(), HOLD)); s.append((None, GAP))
        s.append(("\n", 20)); s.append((None, SETTLE)); s.append(("WAIT", 0)); s.append((None, 60))

    def apply(self, ch):
        kb = self.tracer.keyboard
        for r in range(8): kb[r] = 0
        if ch and ch != 'WAIT':
            for c in (ch if isinstance(ch, list) else [ch]):
                r, b = KEYS[c]; kb[r] |= b

    def diff_new(self):
        old, new = self.old_rows, self.rows()
        res = new
        for s in range(len(old) + 1):
            if old[s:] == new[:len(old) - s]:
                res = new[len(old) - s:]
                break
        self.old_rows = new
        return ' '.join(t.strip() for t in res if t.strip())

    def next_step(self):
        """Called when the script queue is exhausted: ask the strategy for the next command."""
        self.new_text = self.diff_new()
        if self.last_cmd:
            self.log.append((self.ncmds, self.last_cmd, self.h, self.strength, self.new_text))
        if self.gen is None:
            return False
        try:
            item = next(self.gen)
        except StopIteration:
            return False
        while isinstance(item, tuple):
            op = item[0]
            if op == '#poke':
                self.mem[item[1]] = item[2]
            elif op == '#setc':
                self.set_c(item[1], item[2], item[3])
            elif op == '#save':
                import pickle
                pickle.dump((bytes(self.sim.memory[16384:]), list(self.sim.registers), self.ncmds), open(item[1], 'wb'))
            elif op == '#idle':      # queue item[1] frames with no key pressed before the next command
                self.script.append((None, item[1]))
            elif op == '#type':      # type item[1] and ENTER, then return to the strategy at once (no wait for the reply)
                sc = self.script
                sc.append((['^', '1'], 20)); sc.append((None, 12))
                for ch in item[1]:
                    sc.append((ch.lower(), HOLD)); sc.append((None, GAP))
                sc.append(("\n", 20)); sc.append((None, 1))
                self.last_cmd = ''
                return True
            elif op == '#keys':      # press the keys in item[1] one after another ("\n" is ENTER), then return at once
                sc = self.script
                for ch in item[1]:
                    sc.append((ch, HOLD)); sc.append((None, GAP))
                sc.append((None, 1))
                self.last_cmd = ''
                return True
            elif op == '#run':       # let the game run for item[1] frames with no key pressed, and type nothing
                self.script.append((None, item[1]))
                self.last_cmd = ''
                return True
            elif op == '#linehead':  # replace the first byte of the body of BASIC line item[1] (a token) by item[2]
                a = self.mem[23635] + 256 * self.mem[23636]
                while self.mem[a] < 0x40:
                    num = self.mem[a] * 256 + self.mem[a + 1]; ln = self.mem[a + 2] + 256 * self.mem[a + 3]
                    if num == item[1]:
                        self.mem[a + 4] = item[2]; break
                    a += 4 + ln
                else:
                    raise RuntimeError('line %d not found' % item[1])
            elif op == '#load':      # restore a state written by #save, and set the frame counter (the seed of RANDOMIZE)
                import pickle
                m, regs, n = pickle.load(open(item[1], 'rb'))
                for i, b in enumerate(m): self.mem[16384 + i] = b
                for i, v in enumerate(regs): self.sim.registers[i] = v
                if len(item) > 2:
                    self.mem[23672] = item[2] % 256; self.mem[23673] = (item[2] // 256) % 256; self.mem[23674] = (item[2] // 65536) % 256
                    sd = (item[2] * 40503 + 12345) % 65536           # the seed of RND itself (system variable SEED)
                    self.mem[23670] = sd % 256; self.mem[23671] = sd // 256
                self.old_rows = self.rows()
            elif op == '#freeze':      # line 8100: GO SUB VAL "4000" -> VAL "6999" (a RETURN): no random NPC actions
                for i, ch in enumerate(b'6999'):
                    self.mem[43168 + i] = ch
            elif op == '#setvar':
                a = self.vars()[item[1]][2]; val = item[2]
                self.mem[a:a+5] = bytes([0, 0, val % 256, val // 256, 0])
            elif op == '#quiet':
                keep = {1} | set(item[1:])
                v = self.vars(); c = v['c$'][2]; gg = v['g$'][2]
                for n in range(2, 40):
                    if n not in keep:
                        self.mem[c+(n-1)*20+12] = 81
                        self.mem[v['p$'][2] + (n-1)*3 + 2] = 0
                for j in range(32):
                    a = gg + j*2
                    if self.mem[a] != 0 and self.mem[a] not in keep:
                        self.mem[a] = 0; self.mem[a+1] = 0
            item = next(self.gen)
        self.last_cmd = item
        self.ncmds += 1
        self.queue_cmd(item)
        return True

    def draw(self, scr, frame, border, keyboard):
        self.frames += 1
        self.left -= 1
        if self.hook: self.hook(self)
        if self.script[self.idx][0] == 'WAIT':
            ppc = self.mem[23621] + 256 * self.mem[23622]
            if ppc != 100:
                self.seen = True; self.stable = 0
            elif self.seen or self.wait_n > 800:
                self.stable += 1
            self.left = 0 if self.stable >= 40 else 1
            self.wait_n += 1
            if self.wait_n > 40000: self.left = 0
        if self.left <= 0:
            self.wait_n = 0; self.seen = False; self.stable = 0
            self.idx += 1
            if self.idx >= len(self.script):
                if not self.next_step():
                    return False
            self.left = self.script[self.idx][1]
            self.apply(self.script[self.idx][0])
        return True

    def run(self):
        self.apply(None)
        self.sim.trace(self.sim.registers[24], -1, 0, 0, True, self.draw, set(), self.tracer.keyboard, None, None)


def main():
    mod = importlib.import_module(sys.argv[1])
    seed = int(sys.argv[2]) if len(sys.argv) > 2 else None
    g = Game(os.path.join(ROOT, 'work/valhalla.z80'), seed, mod.strategy, os.environ.get('RESUME'))
    g.run()
    for e in g.log:
        print(e)


if __name__ == '__main__':
    main()
