"""ALLGIVE: every kind of object is given to Thor, sold to Thor, dropped and picked up again, one object kind at a time, with nobody else present
and the other characters held still. The trades of the Objects page were run with a jewel, an axe and Felstrong only. For each object the number of
objects in the game is counted before and after each command, and the pockets are shown. Lines start with ALLGIVE."""
from strategies._common import names
from strategies.s_objects import arrive, give, last, census, set_floor, floor
from strategies.s_askexit import slot_for

def strategy(g):
    nm = names(g); pv = g.vars()['p$'][2]
    thor = [k for k, v in nm.items() if v and v.lower() == 'thor'][0]
    def clear(n):
        for k in range(1, 13): g.set_c(n, k, 0)
        g.mem[pv + (n - 1) * 3 + 1] = 0
    def money(n): return g.c(n, 15) * 256 + g.c(n, 16)
    def setmoney(n, m): g.set_c(n, 15, m // 256); g.set_c(n, 16, m % 256)
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    kinds = [t for t in range(63, 97) if nm.get(t) and t not in (68, 73, 76) and g.mem[pv + (t - 1) * 3 + 1] > 0]
    for t in kinds:
        word = nm[t].lower()
        for cmd in ('give %s to thor', 'sell %s to thor', 'drop %s'):
            for tr in range(8):
                set_floor(g, 52, [])
                yield from arrive(g, 52, keep=(thor,))
                yield ('#idle', 30)
                clear(1); clear(thor)
                g.set_c(1, 20, 175); g.set_c(thor, 20, 255); setmoney(1, 500); setmoney(thor, 3000)
                give(g, 1, slot_for(t, ()), t); yield ('#setvar', 'la', 0)
                c0 = census(g)[t]
                yield cmd % word
                rep = last(g, 120)
                if 'refuses' not in rep: break
            yield ('#idle', 60)
            c1 = census(g)[t]
            print('ALLGIVE', t, nm[t], '|', cmd % word, '| try', tr + 1, '| player', [nm[x] for x in g.items(1)], 'Thor', [nm[x] for x in g.items(thor)],
                  'floor', [nm[a] for a, b in floor(g, 52) if a], '| count', c0, '->', c1, '| crowns', money(1), money(thor), '|', rep, flush=True)
