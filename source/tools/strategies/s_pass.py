"""PASS: one pass of the idle loop at a time, with the seed of RANDOMIZE known, so that the game's own result can be compared
with the result worked out from the random numbers for that seed. The setup is that of s_tries: the player at location 5,
character X at 6 (the location the player came from), everybody else parked at 81, lines 4020 and 5500 start with RETURN.
A state is saved at the end of a pass (the program counter has left lines 4010, 4020 and 8100). Each trial restores it with
the frame counter set to a new random value F, and then reads the program line (PPC) and the seed of RND (SEED) every frame
until X arrives or the pass is over. The script prints F and every frame at which SEED changed or line 4020 was entered, and whether X arrived.
The seed that RANDOMIZE set is found afterwards (tools/passcheck.py) from the SEED values seen during the pass.
With HOME_TEST set, X is put at location 30 instead, with its home (p$ byte 3) set to the player's location, to test the
home rule. Environment: X, HOME_TEST, TRIALS, SEEDX, LIMIT (frames per pass, 3000), FLIST (frame counter values to use instead of random ones), VERBOSE."""
import os, random
from strategies._common import names
X = int(os.environ.get('X', '4')); TRIALS = int(os.environ.get('TRIALS', '100'))
CK = '/tmp/pass_%d_%d.pkl' % (X, os.getpid())
def ppc(g): return g.mem[23621] + 256 * g.mem[23622]
def seed(g): return g.mem[23670] + 256 * g.mem[23671]
def strategy(g):
    nm = names(g); rnd = random.Random(int(os.environ.get('SEEDX', '1')) * 1000 + X)
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield 'go east'
    yield ('#linehead', 4020, 254); yield ('#linehead', 5500, 254)
    yield ('#quiet', X)
    HOME = bool(os.environ.get('HOME_TEST'))
    if HOME:     # the home rule: X far away (location 30) with its home set to the player's location 5
        yield ('#setc', X, 13, 30); pa = g.vars()['p$'][2] + (X - 1) * 3 + 2; yield ('#poke', pa, 5)
    else:
        yield ('#setc', X, 13, 6)
    yield ('#setc', X, 20, 255); yield ('#setc', 1, 20, 175)
    BACK = 30 if HOME else 6
    yield ('#setvar', 'ph', 6); yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    # run until a pass has started and then ended
    inpass = False
    for k in range(20000):
        yield ('#run', 1)
        p = ppc(g)
        if g.loc(X) == 5: yield ('#setc', X, 13, BACK); inpass = False; continue    # arrived during setup: send back, wait again
        if p in (4010, 4020, 8100): inpass = True
        elif inpass and p in (8110, 8120): break
    print('SAVED at line', ppc(g), 'X at', g.loc(X), flush=True)
    yield ('#save', CK)
    for t in range(TRIALS):
        F = rnd.randrange(1, 1 << 16)
        if os.environ.get('FLIST'): F = [int(x) for x in os.environ['FLIST'].split(',')][t]
        yield ('#load', CK, F)
        trace = []; started = False; arrived = False
        for k in range(int(os.environ.get('LIMIT', '3000'))):
            yield ('#run', 1)
            p, s = ppc(g), seed(g)
            if not trace or trace[-1][2] != s or (p == 4020 and trace[-1][1] != 4020): trace.append((k, p, s))
            if p in (4010, 4020): started = True
            if os.environ.get('VERBOSE') and k % 50 == 0: print('  frame', k, 'line', p, 'X at', g.loc(X), 'h', g.h, flush=True)
            if g.loc(X) == 5: arrived = True; break
            if started and p in (8110, 8120): break
        print('PASS', t, 'F', F, 'arrived', arrived, 'frames', k + 1, 'trace', trace, flush=True)
