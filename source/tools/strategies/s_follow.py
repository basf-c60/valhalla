"""FOLLOW (line 4010 on its own; MODE=home tests the home clause instead): does a character at the location the player has just left (variable ph) walk after the player?
The player stands at 5 and presses no key. The character X stands at ph = 6, everybody else is parked at 81, and the
game runs until somebody arrives (polled every STEP frames, at most LIMIT frames). The state is restored from a saved
checkpoint before every trial, with a new frame counter and seed, and the frame counter is set to a new random value at
every poll, so that the passes of the idle loop (each of which reseeds the generator from the frame counter) are independent. Prints who arrived and when.
Environment: X (character number), TRIALS, STEP, LIMIT."""
import os, random
from strategies._common import names, stable
MODE = os.environ.get('MODE', 'follow'); X = int(os.environ.get('X', '4')); TRIALS = int(os.environ.get('TRIALS', '40'))
STEP = int(os.environ.get('STEP', '20')); LIMIT = int(os.environ.get('LIMIT', '3000'))
CK = '/tmp/follow_%s_%d.pkl' % (MODE, X)
def strategy(g):
    nm = names(g); rnd = random.Random(1000 + X)
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield 'go east'
    yield ('#linehead', 4020, 254)     # line 4020 starts with RETURN: the other characters do nothing at all (line 4010 has already run)
    yield ('#linehead', 5500, 254)     # line 5500 starts with RETURN: no arrivals or departures from line 5500
    yield ('#quiet', X)
    yield ('#setc', X, 20, 255); yield ('#setc', 1, 20, 175)
    if MODE == 'home':       # X is far away (81) but 5 is its home (third byte of its record in p$): line 4010 'OR p=h'
        yield ('#poke', 47863 + (X - 1) * 3 + 2, 5); yield ('#setvar', 'ph', 0)
    else:                    # X stands at ph = 6, the place the player has just left
        yield ('#setc', X, 13, 6); yield ('#setvar', 'ph', 6)
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield ('#run', 2)
    yield ('#save', CK)
    res = {'target': 0, 'other': 0, 'none': 0}; times = []
    for t in range(TRIALS):
        yield ('#load', CK, rnd.randrange(1, 1 << 24))
        waited = 0; who = None
        while waited < LIMIT:
            g.mem[23672] = rnd.randrange(256); g.mem[23673] = rnd.randrange(256)      # new frame counter: RANDOMIZE copies it
            yield ('#run', STEP); waited += STEP
            yield from stable(g, 5)
            here = [n for n in range(2, 40) if g.loc(n) == g.h]
            if here: who = here; break
        if who is None: res['none'] += 1
        elif who == [X]: res['target'] += 1; times.append(waited)
        else: res['other'] += 1; times.append(waited)
        print('TRIAL', t, 'after', waited, 'frames', [nm[n] for n in (who or [])], flush=True)
    al = g.c(X, 17) >> 4; p = g.c(X, 19) & 15
    print('FOLLOW', X, nm[X], 'alignment', al, 'p', p, res, 'mean frames to first arrival', sum(times) / max(1, len(times)), flush=True)
