"""CROWD2: who leaves a crowd (lines 5517 to 5523)? Six characters stand at location 39 with the player. Three are 'eligible'
(follow number 15, alignment 1: they pass both tests of line 5518 for every random number from 3 to 13), three are 'not
eligible' (follow 0, alignment 15: they fail the follow test every time). Line 4020 starts with RETURN so that nobody acts,
and everybody else is parked at 81. The player's move west (a real command) starts the first pass at the crowded location; the script counts the names in the 'X leaves.' sentences over TRIALS runs from a saved state with a new random seed each time."""
import os
from collections import Counter
from strategies._common import names, sentences
ELIG = [int(x) for x in os.environ.get('ELIG', '4,3,5').split(',')]
INEL = [int(x) for x in os.environ.get('INEL', '10,8,6').split(',')]
TOTAL = int(os.environ.get('TOTAL', '60000'))
def strategy(g):
    nm = names(g)
    yield ('#setvar', 'h', 40); yield ('#setc', 1, 13, 40)
    yield ('#linehead', 4020, 254)
    yield ('#quiet', *(ELIG + INEL))
    for n in ELIG:
        yield ('#setc', n, 17, 0x10 | (g.c(n, 17) & 15)); yield ('#setc', n, 19, (g.c(n, 19) & 0xF0) | 15)
    for n in INEL:
        yield ('#setc', n, 17, 0xF0 | (g.c(n, 17) & 15)); yield ('#setc', n, 19, (g.c(n, 19) & 0xF0) | int(os.environ.get('INELFOLLOW', '0')))
    for n in ELIG + INEL: yield ('#setc', n, 13, 39)
    yield ('#setc', 1, 20, 175)
    CK = '/tmp/crowd_%d.pkl' % os.getpid(); yield ('#save', CK)
    import random
    rnd = random.Random(int(os.environ.get('SEEDX', '9')))
    left = Counter(); trials_with = 0
    for t in range(int(os.environ.get('TRIALS', '80'))):
        yield ('#load', CK, rnd.randrange(1, 1 << 24))
        yield 'go west'
        txt = g.new_text; who = [s.split()[-2] for s in sentences(txt) if s.endswith(' leaves.')]
        print('TRIAL', t, 'at', g.h, 'leavers', who, flush=True)
        left.update(who); trials_with += bool(who)
    print('CROWD eligible', [nm[n] for n in ELIG], 'not eligible', [nm[n] for n in INEL], dict(left),
          'eligible leavers', sum(left[nm[n]] for n in ELIG), 'of', sum(left.values()), 'trials with a leaver', trials_with, flush=True)
