"""TRIES: like s_follow, but the program counter is sampled every frame and every visit to line 4010 (one try of the idle
loop) is counted, so that the chance of an arrival can be given per try. Environment: X, TRIALS."""
import os, random
from strategies._common import names, stable
JITTER = int(os.environ.get('JITTER', '0')); X = int(os.environ.get('X', '4')); TRIALS = int(os.environ.get('TRIALS', '20')); LIMIT = int(os.environ.get('LIMIT', '4000'))
CK = '/tmp/tries_%d.pkl' % X
def strategy(g):
    nm = names(g); rnd = random.Random(5000 + X)
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield 'go east'
    yield ('#linehead', 4020, 254); yield ('#linehead', 5500, 254)
    yield ('#quiet', X)
    yield ('#setc', X, 13, 6); yield ('#setc', X, 20, 255); yield ('#setc', 1, 20, 175)
    yield ('#setvar', 'ph', 6); yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield ('#run', 2)
    yield ('#save', CK)
    tot_tries = 0; arrivals = 0; cens_tries = 0
    for t in range(TRIALS):
        yield ('#load', CK, rnd.randrange(1, 1 << 24))
        tries = 0; last = None; arrived = False
        for k in range(LIMIT):
            if JITTER: g.mem[23672] = rnd.randrange(256); g.mem[23673] = rnd.randrange(256)
            yield ('#run', 1)
            ppc = g.mem[23621] + 256 * g.mem[23622]
            if ppc == 4020 and last != 4020: tries += 1      # a try that fails ends at line 4020 (switched to RETURN)
            last = ppc
            if g.loc(X) == 5: arrived = True; tries += 1; break      # the try that succeeded never reaches line 4020
        tot_tries += tries; arrivals += arrived
        print('TRIAL', t, 'tries', tries, 'arrived', arrived, 'frames', k + 1, flush=True)
    print('TRIES', X, nm[X], 'arrivals', arrivals, 'of', TRIALS, 'tries in total', tot_tries, 'arrivals per try', arrivals / max(1, tot_tries), flush=True)
