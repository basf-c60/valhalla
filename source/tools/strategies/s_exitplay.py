"""EXITPLAY: the three kinds of special exit that the real-game run of the walkthrough never crossed (avoid an axe at 51, avoid a helmet
at 66, Odin must be there at 69), crossed in the real game from the real start with typed commands. (The chest at 51 needs a key: a first route without one failed with "You have no key.", and the route was corrected.) The routes come from
tools/exitplan.py. Other characters are held still (lines 4020 and 5512 return at once) and the player's strength is topped up
before each command so that hunger does not interfere."""
import os
from strategies._common import names
from strategies.s_objects import last

ROUTES = [('51 north: avoid an axe (carrying nothing)', ['go southwest', 'go southwest', 'go north'], 60),
          ('69 north: Odin must be there (he starts at 69)', ['go southwest', 'go northwest', 'go north'], 78),
          ('66 north: avoid a helmet (key from 52, ring from the chest at 51, jump from 60)', ['go southwest', 'go south', 'get key', 'go west', 'open chest', 'get ring', 'go north', 'jump', 'go north'], 75)]
base = ROUTES[2][1][:-1]
for d, goal in (('northeast', 76), ('east', 67), ('southeast', 58), ('northwest', 74)):
    ROUTES.append(('66 %s: avoid a helmet (the same route as the one to the north)' % d, base + ['go ' + d], goal))

def strategy(g):
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    ck = f'/tmp/exitplay_{os.getpid()}.pkl'
    yield ('#save', ck)
    for tag, cmds, goal in ROUTES:
        yield ('#load', ck, 4000)
        for c in cmds:
            g.set_c(1, 20, 175)
            yield c
            print('EXITPLAY', tag, '|', c, '| now at', g.h, '|', last(g, 120), flush=True)
        print('EXITPLAY RESULT', tag, '| expected', goal, '| at', g.h, '|', 'OK' if g.h == goal else 'MISMATCH', flush=True)
