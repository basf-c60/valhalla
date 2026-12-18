"""SOLO: how many characters must be present before they do anything? GROUP (comma-separated numbers) stands at location 39,
where the player arrives from 40 with a real move (which empties the list of characters present, a$), everybody else is
parked at 81 and line 5512 (the start of the arrivals and departures, so that nobody comes or goes) starts with RETURN. The player presses no key for TOTAL frames; the text
that appears is printed as 'EV frame text'."""
import os
GROUP = [int(x) for x in os.environ.get('GROUP', '4').split(',')]
TOTAL = int(os.environ.get('TOTAL', '20000')); STEP = int(os.environ.get('STEP', '100'))
def strategy(g):
    yield ('#setvar', 'h', 40); yield ('#setc', 1, 13, 40)
    yield ('#linehead', 5512, 254)
    yield ('#quiet', *GROUP)
    for n in GROUP: yield ('#setc', n, 13, 39); yield ('#setc', n, 20, 255)
    yield ('#setc', 1, 20, 175)
    yield 'go west'
    print('AT', g.h, 'present', [n for n in range(2, 40) if g.loc(n) == g.h], flush=True)
    k = 0; n_ev = 0
    while k < TOTAL:
        yield ('#setc', 1, 20, 175)
        yield ('#run', STEP); k += STEP
        t = g.new_text
        if t: print('EV', k, g.h, t, flush=True); n_ev += 1
    print('SOLO group', GROUP, 'frames', TOTAL, 'polls with new text', n_ev, flush=True)
