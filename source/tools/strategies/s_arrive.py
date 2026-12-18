"""ARRIVE: how often does somebody walk in when the player's location is quiet (nobody else present, line 5525)? The player
arrives with a real move (40 -> 39) while lines 4020 and 5512 are switched off, so nobody acts, comes or goes; then line 5512 is
switched on again and the state is saved. Every trial restores that state with a new frame counter and seed, runs the game
(the frame counter is set to a random value every frame, so that the passes of the idle loop are independent)
until somebody is at the player's location, and records the number of frames and who it was."""
import os, random
from strategies._common import names, stable
TRIALS = int(os.environ.get('TRIALS', '60')); STEP = int(os.environ.get('STEP', '20')); LIMIT = int(os.environ.get('LIMIT', '4000'))
CK = '/tmp/arrive.pkl'
def strategy(g):
    nm = names(g); rnd = random.Random(77)
    yield ('#setvar', 'h', 40); yield ('#setc', 1, 13, 40)
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    yield ('#quiet',)
    yield ('#setc', 1, 20, 175)
    yield 'go west'
    yield ('#quiet',); yield ('#setvar', 'ph', 0)
    yield ('#linehead', 5512, 241)       # LET again: arrivals and departures work
    yield ('#run', 2)
    yield ('#save', CK)
    got = 0; frames = []; who = []; passes = 0
    for t in range(TRIALS):
        yield ('#load', CK, rnd.randrange(1, 1 << 24))
        waited = 0; here = []; last = None
        while waited < LIMIT:
            g.mem[23672] = rnd.randrange(256); g.mem[23673] = rnd.randrange(256)      # the frame counter is what RANDOMIZE copies
            yield ('#run', 1); waited += 1
            ppc = g.mem[23621] + 256 * g.mem[23622]
            if ppc == 5512 and last != 5512: passes += 1       # the end of a pass: the test of line 5512 is made here
            last = ppc
            here = [n for n in range(2, 40) if g.loc(n) == 39]
            if here: break
        if here: got += 1; frames.append(waited); who.append(nm[here[0]])
        print('TRIAL', t, waited, [nm[n] for n in here], flush=True)
    print('ARRIVE trials', TRIALS, 'arrivals', got, 'mean frames', sum(frames) / max(1, len(frames)), 'distinct characters', len(set(who)), 'passes', passes, flush=True)
