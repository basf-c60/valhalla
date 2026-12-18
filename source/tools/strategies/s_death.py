"""DEATH (KIND=watch only records strength changes for 40,000 frames and sets nothing; KIND=hunger waits for 'dies of hunger', KIND=kill for 'kills Loki'): Loki's strength is set to 0 in a crowd (Loki, Thor, Leer and Skadi stand at the start location). The script runs
until the text says that Loki dies, and prints what happened to Loki's record: location, strength, objects carried. It also
prints every change of strength of the other characters together with the text that came with it."""
import os
KIND = os.environ.get('KIND', 'hunger')
from strategies._common import names
def floors(g):
    v = g.vars()['m$'][2]; tot = 0
    for h in range(1, 82):
        rec = g.mem[v + (h - 1) * 18: v + h * 18]
        tot += sum(1 for k in range(5, 16, 2) if rec[k])
    return tot
def strategy(g):
    nm = names(g)
    yield 'go east'
    yield ('#setvar', 'h', 71); yield ('#setc', 1, 13, 71)
    for n in (2, 4, 33, 35): yield ('#setc', n, 13, 71)
    if KIND != 'watch': yield ('#setc', 2, 20, 0)
    before = {n: (g.loc(n), g.c(n, 20), [nm[x] for x in g.items(n)]) for n in range(2, 40)}
    print('BEFORE Loki', before[2], 'floor objects on the map', floors(g), flush=True)
    last = {n: g.c(n, 20) for n in (2, 4, 33, 35)}
    if os.environ.get('LOKITXT'):
        from collections import deque
        recent = deque(maxlen=60); hl = {n: g.c(n, 20) for n in (2, 4, 33, 35)}
        def hook(gg):
            recent.append(gg.mem[23621] + 256 * gg.mem[23622])
            for n in (2, 4, 33, 35):
                s_ = gg.c(n, 20)
                if s_ != hl[n]:
                    lines_ = []
                    for p_ in recent:
                        if not lines_ or lines_[-1] != p_: lines_.append(p_)
                    print('CHG', gg.frames, nm[n], hl[n], '->', s_, '| at', gg.c(n, 13), '| player at', gg.c(1, 13), '| recent lines', lines_[-12:], flush=True)
                    hl[n] = s_
        g.hook = hook
    for k in range(4000):
        yield ('#setc', 1, 20, 175)
        yield ('#run', 10)
        t = g.new_text
        if t and (k < 120 or (os.environ.get('LOKITXT') and 'Loki' in t)): print('TXT', k * 10, t[:200], flush=True)
        for n in (2, 4, 33, 35):
            s = g.c(n, 20)
            if s != last[n]:
                print('STR', k * 10, nm[n], last[n], '->', s, '|', t[:120], *(('| at', g.loc(n)) if os.environ.get('LOKITXT') else ()), flush=True); last[n] = s
        if KIND == 'watch': continue
        if ('of hunger' in t) if KIND == 'hunger' else ('kills Loki' in t):
            print('TEXT', t, flush=True)
            for w in (200, 400, 800):
                yield ('#run', w)
                print('AFTER', w, 'Loki', (g.loc(2), g.c(2, 20), [nm[x] for x in g.items(2)]), 'player at', g.h, 'floor objects on the map', floors(g), flush=True)
            break
