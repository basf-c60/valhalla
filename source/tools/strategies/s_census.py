"""CENSUS: the player waits at the start location (71) and presses no key for TOTAL frames while the characters act on their
own, with the program unchanged. The text printed on the screen is read every STEP frames; every event is written to the
output as 'EV <frame> <sentence>'. Strength of the player is topped up so that the player never starves."""
import os
TOTAL = int(os.environ.get('TOTAL', '40000')); STEP = int(os.environ.get('STEP', '100'))
def strategy(g):
    yield 'go east'
    for n in [int(x) for x in os.environ.get('CROWD', '').split(',') if x]:
        yield ('#setc', n, 13, g.h)
    k = 0
    while k < TOTAL:
        yield ('#setc', 1, 20, 175)
        yield ('#run', STEP); k += STEP
        t = g.new_text
        if t: print('EV', k, g.h, t, flush=True)
