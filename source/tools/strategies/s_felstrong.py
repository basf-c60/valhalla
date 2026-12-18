"""FELSTRONG: the cupboard with Felstrong (location 6, the fifth quest object in the manual's list) reached from the start with typed commands, before Ofnir, Drapnir, Skornir or
Skalir (the order computed by tools/questorder.py allows it). Route: the key from 52, the ring from the chest at 51, a jump from 53 to 56, a jump from 56 to 39 (Hell), then
31 and Rankle's hall (40), and a jump from there to 6. Other characters are held still. At 6 the cupboard is opened by Thor, who is placed there (a helper needs 203 strength
at least, and nobody can be summoned where nobody else is on screen), and the player, with no weapon in hand, takes Felstrong. Lines start with FELSTRONG."""
import os
from strategies._common import names
from strategies.s_objects import last, give

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    route = ['go southwest', 'go south', 'get key', 'go west', 'open chest', 'get ring', 'go east', 'go east', 'jump', 'jump',
             'go southeast', 'go north', 'jump']
    for c in route:
        g.set_c(1, 20, 175)
        yield c
        print('FELSTRONG', c, '| now at', g.h, '| pocket', [nm[t] for t in g.items()], '|', last(g, 110), flush=True)
    thor = code['thor']
    g.set_c(thor, 13, g.h); g.set_c(thor, 20, 255)
    for k in range(1, 13): g.set_c(thor, k, 0)
    g.mem[g.vars()['p$'][2] + (thor - 1) * 3 + 1] = 0
    yield 'give key to thor'
    print('FELSTRONG give key to thor | Thor holds', [nm[t] for t in g.items(thor)], '|', last(g, 90), flush=True)
    for tr in range(8):
        yield ('#setvar', 'la', 0)
        yield 'thor open cupboard'
        rep = last(g, 120)
        print('FELSTRONG thor open cupboard | try', tr + 1, '| op', g.num('op'), '|', rep, flush=True)
        if g.num('op'): break
    g.set_c(1, 20, 175)
    yield 'get felstrong'
    print('FELSTRONG get felstrong | at', g.h, '| pocket', [nm[t] for t in g.items()], '|', last(g, 90), flush=True)
