"""HUNGERFOOD: the help file says that characters "die of hunger when there is food lying around". Thor (strength START, default 30) is at location 52 with
Odin (strength 255) and the player; nobody else is there, and the game runs freely (the player types nothing after walking in). CASE=floor: the six floor
places of 52 hold food and Thor carries nothing. CASE=pocket: Thor carries food in slots 4 to 9 and the floor is empty. CASE=alone: as floor, but without Odin. CASE=none: no food anywhere. The strength is set after the player has walked in, because walking in sets it to the maximum (line 5122).
Thor's strength is read every 20 frames; a rise is a meal or a drink, a fall of 5 an action. A trial ends when Thor dies (he is then somewhere else with his
full strength) or after FRAMES frames. Lines start with HUNGERFOOD."""
import os
from strategies._common import names
from strategies.s_objects import arrive, give, set_floor, floor

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    th, od = code['thor'], code['odin']; pv = g.vars()['p$'][2]
    CASE = os.environ.get('CASE', 'floor'); N = int(os.environ.get('TRIALS', '10')); FR = int(os.environ.get('FRAMES', '6000')); START = int(os.environ.get('START', '30'))
    for tr in range(N):
        for n in (th, od):
            for k in range(1, 13): g.set_c(n, k, 0)
            g.mem[pv + (n - 1) * 3 + 1] = 0
        if CASE == 'pocket':
            for k in range(4, 10): give(g, th, k, 96)
        set_floor(g, 52, [(96, 0)] * 6 if CASE != 'pocket' else [])
        ev = []
        lines = {}; deaths = []; acts_ = []
        def hook(gg, th=th):
            ppc = gg.mem[23621] + 256 * gg.mem[23622]
            lines[ppc] = lines.get(ppc, 0) + 1
            if os.environ.get('ACTLOG') and 4100 <= ppc < 4700 and ppc % 100 in (5, 10) and (not acts_ or acts_[-1][0] != gg.frames // 4):
                acts_.append((gg.frames // 4, gg.num('s'), ppc // 100 * 100, gg.frames))
            if ppc == 5610 and (not deaths or gg.frames - deaths[-1][0] > 200):
                v = gg.vars(); n = gg.num('n')
                ys = v.get('y$'); txt = bytes(gg.mem[ys[2]:ys[2] + ys[3]]).decode('latin-1') if ys and len(ys) > 3 else '?'
                deaths.append((gg.frames, n, txt))
            st = (gg.c(th, 20), gg.c(th, 13))
            if not ev or ev[-1][1] != st:
                ev.append((gg.frames, st, sum(1 for a, b in floor(gg, 52) if a == 96), sum(1 for k in range(1, 13) if gg.c(th, k) == 96)))
        g.hook = hook
        yield from arrive(g, 52, keep=(th,) if CASE == 'alone' else (th, od))
        set_floor(g, 52, [(96, 0)] * 6 if CASE in ('floor', 'alone') else [])
        for k in range(4, 10): g.set_c(th, k, 0)
        g.mem[pv + (th - 1) * 3 + 1] = 0
        if CASE == 'pocket':
            for k in range(4, 10): give(g, th, k, 96)
        g.set_c(th, 20, START); g.set_c(od, 20, 255)
        lines.clear(); deaths.clear(); acts_.clear()
        ev.clear(); ev.append((g.frames, (START, 52), sum(1 for a, b in floor(g, 52) if a == 96), sum(1 for k in range(1, 13) if g.c(th, k) == 96)))
        for step in range(FR // 100):
            yield ('#run', 100); g.set_c(1, 20, 175)
            if any(e[1][1] != 52 for e in ev[1:]): break
        g.hook = None
        if os.environ.get('DEBUG'): print('HUNGERFOOD raw', ev[:8], '| screen', ' / '.join(r.strip() for r in g.rows() if r.strip())[-400:], flush=True)
        seq = []; died = None; meals = 0; acts = 0
        for (f0, (s0, l0), fl0, pk0), (f1, (s1, l1), fl1, pk1) in zip(ev, ev[1:]):
            if l1 != l0 and s0 == 0: died = (f1 - ev[0][0], fl0, pk0); seq.append('DIES(floor food %d, carried food %d)' % (fl0, pk0)); break
            if s1 == s0 - 5: acts += 1; seq.append('-5')
            elif s1 > s0: meals += 1; seq.append('+%d' % (s1 - s0))
            elif s1 != s0: seq.append('%+d' % (s1 - s0))
            if l1 != l0: seq.append('moves to %d' % l1)
        scr = ' / '.join(r.strip() for r in g.rows() if r.strip())
        dd = [(nm[n] if n in nm else n, t) for f, n, t in deaths]
        cause = 'deaths seen at line 5610: ' + (', '.join('%s %s' % x for x in dd) if dd else 'none')
        if os.environ.get('ACTLOG'):
            from collections import Counter
            print('HUNGERFOOD actions chosen', Counter((nm.get(a[1], a[1]), a[2]) for a in acts_).most_common(), '| first frames', [a[3] - acts_[0][3] for a in acts_[:12]] if acts_ else '', flush=True)
        if os.environ.get('LINES'): print('HUNGERFOOD lines', sorted(lines.items(), key=lambda x: -x[1])[:25], flush=True)
        print('HUNGERFOOD', CASE, 'start', START, 'trial', tr + 1, '|', 'died' if died else 'did not die', '|', cause, '| meals or drinks', meals, '| actions', acts, '| Odin at', g.loc(od), '| Thor at', g.loc(th), 'strength', g.c(th, 20), '| food on the floor of 52', sum(1 for a, b in floor(g, 52) if a == 96), 'food carried by Thor', sum(1 for k in range(1, 13) if g.c(th, k) == 96), 'other objects carried by Thor', sum(1 for k in range(4, 13) if g.c(th, k) not in (0, 96)), 'objects on the floor', sum(1 for a, b in floor(g, 52) if a), '| strength changes:', ' '.join(seq)[:300], flush=True)
