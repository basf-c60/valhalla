"""EXITPLAY2: the special exits that no real-game run had crossed, crossed in the real game from the states of the real walkthrough run
(work/ckpt_after_stage1..7.pkl, saved by strategies/play3.py: the player holds the quest objects as the walkthrough got them). For each exit a shortest route of
typed commands is searched on the map from every checkpoint (an exit that needs a character present: "summon <name>" first; an object that must not be carried:
"drop <name>" first; "jump" when a ring is carried), the cheapest is typed into the real game, and the place reached is compared with the exit's target.
The other characters are held still (lines 4020 and 5512) and the strength is topped up. Lines start with EXITPLAY2."""
import os
from collections import deque
import mappage as M
from strategies._common import names
from strategies.s_objects import last
from strategies.s_exitplay import ROUTES   # noqa (keeps the first routes in one place)

TARGETS = [tuple(int(x) if x.isdigit() else x for x in t.split(':')) for t in os.environ.get('TARGETS', '14:west,17:west,19:east,19:south,21:north,21:west,25:east,40:north,48:north,65:north,65:northeast,79:east,81:south').split(',')]

def route(start, car, target):
    th, td = target; car = frozenset(car)
    s0 = (start, car, frozenset()); prev = {s0: None}; dq = deque([s0])
    while dq:
        s = dq.popleft(); h, c, pres = s
        for k, nx, kind, o1, o2 in M.exits(h):
            ok = True
            if kind != 'plain':
                for o, need in ((o1, True), (o2, False)):
                    if not o: continue
                    has = (o in pres) if o <= 39 else (o in c)
                    if has != need: ok = False
            if (h, M.DN[k]) == (th, td):
                if not ok:
                    # try to make it ok with one more step: summon / drop
                    for o, need in ((o1, True), (o2, False)):
                        if o and o <= 39 and need and o not in pres:
                            ns = (h, c, pres | {o})
                            if ns not in prev: prev[ns] = (s, 'summon ' + M.word(o).lower()); dq.append(ns)
                        if o and o > 39 and not need and o in c:
                            ns = (h, c - {o}, pres)
                            if ns not in prev: prev[ns] = (s, 'drop ' + M.word(o).lower()); dq.append(ns)
                    continue
                path = ['go ' + td]; x = s
                while prev[x]: x, cmd = prev[x]; path.append(cmd)
                return list(reversed(path))
            if ok:
                ns = (nx, c, frozenset())
                if ns not in prev: prev[ns] = (s, 'go ' + M.DN[k]); dq.append(ns)
            else:
                for o, need in ((o1, True), (o2, False)):
                    if o and o <= 39 and need and o not in pres:
                        ns = (h, c, pres | {o})
                        if ns not in prev: prev[ns] = (s, 'summon ' + M.word(o).lower()); dq.append(ns)
                    if o and o > 39 and not need and o in c:
                        ns = (h, c - {o}, pres)
                        if ns not in prev: prev[ns] = (s, 'drop ' + M.word(o).lower()); dq.append(ns)
        if 85 in c and M.rec(h)[2]:
            ns = (M.rec(h)[2], c, frozenset())
            if ns not in prev: prev[ns] = (s, 'jump'); dq.append(ns)
    return None

def strategy(g):
    nm = names(g)
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    states = []
    for i in range(1, 8):
        yield ('#load', f'/home/claude/work/ckpt_after_stage{i}.pkl', 1)
        states.append((i, g.h, set(g.items())))
    for th, td in TARGETS:
        nx = next(nx for k, nx, kind, o1, o2 in M.exits(th) if M.DN[k] == td)
        best = None
        for i, h, car in states:
            r = route(h, car, (th, td))
            if r and (best is None or len(r) < len(best[1])): best = (i, r)
        if not best: print('EXITPLAY2 RESULT', th, td, '| no route from any checkpoint', flush=True); continue
        i, cmds = best
        yield ('#load', f'/home/claude/work/ckpt_after_stage{i}.pkl', 1)
        for c in cmds:
            g.set_c(1, 20, 175)
            yield c
            print('EXITPLAY2', th, td, '|', c, '| now at', g.h, '|', last(g, 100), flush=True)
        print('EXITPLAY2 RESULT', th, td, '| from checkpoint', i, '| expected', nx, '| at', g.h, '|', 'OK' if g.h == nx else 'MISMATCH', flush=True)
