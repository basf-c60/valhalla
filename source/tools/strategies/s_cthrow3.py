"""CTHROW3: the damage of a throw that fails because the thrower is too close (line 1482). Line 1473 takes strength from the target (m: 2 for
most objects, 20 for an axe, 10 for a sword) before the distance is tested at 1482. Thor throws OBJ (each of sword, axe) at Loki from
the same place (x 10 and 10) and from one place away (x 10 and 11); the strength of Loki and the objects in the game are read before and
after. Output lines start with CTHROW3."""
from strategies._common import names
from strategies.s_objects import arrive, give, last, census

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    thor, loki = code['thor'], code['loki']
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    for obn in ('rock', 'sword', 'axe'):
        ob = code[obn]
        for x2 in (10, 11):
            for tr in range(8):
                yield from arrive(g, 52, keep=(thor, loki))
                g.set_c(thor, 20, 255); g.set_c(loki, 20, 255)
                for k in range(1, 13): g.set_c(thor, k, 0); g.set_c(loki, k, 0)
                for n in (thor, loki): g.mem[g.vars()['p$'][2] + (n - 1) * 3 + 1] = 0
                yield ('#setvar', 'la', 0)
                give(g, thor, 1 if obn != 'rock' else 4, ob)
                g.set_c(thor, 14, 10); g.set_c(loki, 14, x2)
                before = census(g)[ob]; l0 = g.c(loki, 20)
                yield 'thor throw %s at loki' % obn
                rep = last(g, 200)
                if 'refuses' not in rep: break
            print('CTHROW3', obn, '| x 10 and', x2, '| Loki strength', l0, '->', g.c(loki, 20), '| objects in the game', before, '->', census(g)[ob], '|', rep[-90:], flush=True)
