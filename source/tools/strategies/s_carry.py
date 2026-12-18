"""CARRY: does the carrying limit (line 3110) stop characters picking things up? Thor and Odin (GROUP) stand alone together at
location 39 with the player (arrived from 40 with a real move), everybody else parked at 81 and no arrivals or departures
(line 5512 starts with RETURN). Their strength is set to STR before every poll of 10 frames, so that hunger and fights play no
part. The weight each one carries is read from p$ (byte 2) and printed. Prints every sentence with 'gets', and the total."""
import os
from strategies._common import names, sentences
GROUP = [int(x) for x in os.environ.get('GROUP', '4,3').split(',')]
STR = int(os.environ.get('STR', '255')); TOTAL = int(os.environ.get('TOTAL', '40000'))
def strategy(g):
    nm = names(g)
    yield ('#setvar', 'h', 40); yield ('#setc', 1, 13, 40)
    yield ('#linehead', 5512, 254)
    yield ('#quiet', *GROUP)
    for n in GROUP: yield ('#setc', n, 13, 39)
    yield ('#setc', 1, 20, 175)
    yield 'go west'
    pv = g.vars()['p$'][2]
    print('CARRIED', {nm_: g.mem[pv + (n_ - 1) * 3 + 1] for nm_, n_ in ((nm[n], n) for n in GROUP)}, 'STR', STR, flush=True)
    k = 0; gets = 0; acts = 0
    while k < TOTAL:
        for n in GROUP: yield ('#setc', n, 20, STR)
        yield ('#setc', 1, 20, 175)
        yield ('#run', 10); k += 10
        t = g.new_text
        for s in sentences(t) if t else []:
            acts += 1
            if ' gets ' in s: gets += 1; print('GET', k, s, flush=True)
    print('CARRY STR', STR, 'frames', TOTAL, 'sentences', acts, 'gets', gets, flush=True)
