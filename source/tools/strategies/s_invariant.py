"""INVARIANT: the world runs on its own with nothing frozen (lines 4020 and 5512 unchanged) and the player moves about now and then. After every
STEP frames two things are checked from the data: (1) the weight stored for each character (p$(n,2)) equals the sum of the weights of the objects in
its 12 slots; (2) the number of every kind of object in the game. A change in the number of an object kind is written out with the text that was
printed at that time, so that each can be explained (food or wine eaten or drunk or grown, a throw from too close, lightning or a fireball used,
and so on). Output lines: INV start, INV bad (a weight that does not match), INV change, INV end.
Environment: TOTAL frames (default 30000), STEP (default 100), CROWD (comma list of character numbers placed at the start location)."""
import os
from strategies._common import names
from strategies.s_objects import census
TOTAL = int(os.environ.get('TOTAL', '30000')); STEP = int(os.environ.get('STEP', '100'))
HOOKKIND = int(os.environ.get('HOOKKIND', '71')); HOOKFROM = int(os.environ.get('HOOKFROM', '0'))
TRACE = [int(x) for x in os.environ.get('TRACE', '').split(',') if x]
FINE = int(os.environ.get('FINE', '0'))   # from this frame on, read every 10 frames and print each pocket-or-floor change of a key

def weights_bad(g):
    v = g.vars(); c = v['c$'][2]; pv = v['p$'][2]; bad = []
    for n in range(1, 40):
        tot = sum(g.mem[pv + (g.mem[c + (n - 1) * 20 + k] - 1) * 3 + 1] for k in range(12) if g.mem[c + (n - 1) * 20 + k])
        if tot != g.mem[pv + (n - 1) * 3 + 1]: bad.append((n, tot, g.mem[pv + (n - 1) * 3 + 1]))
    return bad

def positions(g):
    v = g.vars(); m = v['m$'][2]; c = v['c$'][2]; out = {}
    for h in range(1, 82):
        r = g.mem[m + (h - 1) * 18: m + h * 18]
        for k in range(5, 17, 2):
            if r[k]: out.setdefault(r[k], []).append(('floor', h, (k - 5) // 2, r[k + 1]))
    for n in range(1, 40):
        for k in range(12):
            t = g.mem[c + (n - 1) * 20 + k]
            if t: out.setdefault(t, []).append(('pocket', n, k + 1))
    return out

def strategy(g):
    nm = names(g)
    yield 'go east'
    for n in [int(x) for x in os.environ.get('CROWD', '').split(',') if x]:
        yield ('#setc', n, 13, g.h)
    def hook(gg):
        pos = positions(gg).get(HOOKKIND, [])
        old = hook.last
        if old is not None and pos != old:
            ln = gg.mem[23621] + 256 * gg.mem[23622]; st = gg.mem[23623]
            es = gg.mem[23613] + 256 * gg.mem[23614]
            stack = [gg.mem[es + 2 + 3 * i + 1] + 256 * gg.mem[es + 2 + 3 * i + 2] for i in range(10)]   # return lines of the GO SUB stack, newest first (guess of the layout)
            print('INV stack', stack, 'raw', [gg.mem[es + i] for i in range(0, 32)], flush=True)
            print('INV hook frame', gg.frames, 'basic line', ln, 'statement', st, nm[HOOKKIND], 'left', [q for q in old if q not in pos], 'arrived', [q for q in pos if q not in old], '| text', gg.new_text[-80:], flush=True)
        hook.last = pos
    hook.last = None
    first = census(g); print('INV start | weights bad', weights_bad(g), '| objects', sum(first.values()), flush=True)
    poss = [positions(g)]
    reads = [(0, first, '')]                     # (frame, census, text) at every step
    k = 0; moves = ['go west', 'go east']; stable = {}
    while k < TOTAL:
        if not FINE or k < FINE or k % STEP == 0: yield ('#setc', 1, 20, 175)
        if FINE and k >= FINE:
            if k % STEP == 0 and (k // STEP) % 25 == 24:      # the same moves as the coarse run, so that the run does not change
                if os.environ.get('WATCH'):
                    yield ('#type', moves[(k // STEP // 25) % 2])
                    for i in range(int(os.environ.get('WATCH'))):
                        yield ('#run', 5)
                        now = positions(g); old = poss[-1]
                        for x in set(now) | set(old):
                            if nm[x] in ('food', 'wine'): continue
                            bb = [q for q in old.get(x, []) if q not in now.get(x, [])]; aa = [q for q in now.get(x, []) if q not in old.get(x, [])]
                            if bb or aa: print('INV watch', i * 5, nm[x], 'left', bb, 'arrived', aa, '| text', g.new_text[-160:], '| player at', g.h, flush=True)
                        poss.append(now)
                else:
                    yield moves[(k // STEP // 25) % 2]
                k += 0
            else:
                yield ('#run', 10)
                k += 10 - STEP
            now = positions(g); old = poss[-1]
            for x in set(now) | set(old):
                if nm[x] in ('food', 'wine'): continue
                bb = [q for q in old.get(x, []) if q not in now.get(x, [])]; aa = [q for q in now.get(x, []) if q not in old.get(x, [])]
                if bb or aa: print('INV fine', k, nm[x], 'left', bb, 'arrived', aa, '|', g.new_text, flush=True)
            poss.append(now); reads.append((k + STEP, census(g), g.new_text)); k += STEP
            continue
        if (k // STEP) % 25 == 24:
            yield moves[(k // STEP // 25) % 2]
        else:
            yield ('#run', STEP)
        k += STEP
        reads.append((k, census(g), g.new_text)); poss.append(positions(g))
        if os.environ.get('HOOKFROM') and k >= HOOKFROM and g.hook is None: g.hook = hook
        if TRACE and TRACE[0] <= k <= TRACE[1]:
            now = poss[-1]; old = poss[-2]
            for x in set(now) | set(old):
                if nm[x] in ('food', 'wine'): continue
                bb = [q for q in old.get(x, []) if q not in now.get(x, [])]; aa = [q for q in now.get(x, []) if q not in old.get(x, [])]
                if bb or aa: print('INV trace', k, nm[x], 'left', bb, 'arrived', aa, '|', g.new_text, flush=True)
        wb = weights_bad(g)
        if wb: print('INV bad', k, wb, '|', g.new_text, flush=True)
        if len(reads) >= 2:                      # drift from the first census; a drift counts once it holds at two readings in a row
            (k1, c1, t1), (k2, c2, _) = reads[-2:]
            d1 = {x: c1[x] - first[x] for x in set(c1) | set(first) if c1[x] != first[x]}
            d2 = {x: c2[x] - first[x] for x in set(c2) | set(first) if c2[x] != first[x]}
            if d1 == d2 and d1 != stable:
                ch = {nm[x]: d1.get(x, 0) - stable.get(x, 0) for x in set(d1) | set(stable) if d1.get(x, 0) != stable.get(x, 0)}
                print('INV drift', k1, '|', ch, '|', t1, flush=True)
                for x in set(d1) | set(stable):
                    if d1.get(x, 0) != stable.get(x, 0) and nm[x] not in ('food', 'wine'):
                        b_, a_ = poss[-3].get(x, []), poss[-2].get(x, [])
                        print('INV where', nm[x], 'only before', [q for q in b_ if q not in a_], 'only after', [q for q in a_ if q not in b_], flush=True)
                stable = d1
    print('INV end | drift', {nm[x]: v for x, v in stable.items()}, '| weights bad', weights_bad(g), '| objects', sum(reads[-1][1].values()), flush=True)
