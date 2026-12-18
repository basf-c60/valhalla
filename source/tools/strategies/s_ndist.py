"""NDIST: as s_tries, but the value of the variable n (the character picked at line 4010) is recorded at every try, to see whether the picks are uniform. TRIES: like s_follow, but the program counter is sampled every frame and every visit to line 4010 (one try of the idle
loop) is counted, so that the chance of an arrival can be given per try. Environment: X, TRIALS, LIMIT, JITTER, SEEDX, FINISH (let an arrival in progress at the frame limit finish)."""
import os, random
from strategies._common import names, stable
JITTER = int(os.environ.get('JITTER', '0')); X = int(os.environ.get('X', '4')); TRIALS = int(os.environ.get('TRIALS', '20')); LIMIT = int(os.environ.get('LIMIT', '4000'))
CK = '/tmp/ndist_%d.pkl' % X
from collections import Counter
ALLN = Counter()
def strategy(g):
    nm = names(g); rnd = random.Random(int(os.environ.get('SEEDX', '5000')) + X)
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
        tries = 0; last = None; arrived = False; ns = []
        for k in range(LIMIT):
            if JITTER: g.mem[23672] = rnd.randrange(256); g.mem[23673] = rnd.randrange(256)
            yield ('#run', 1)
            ppc = g.mem[23621] + 256 * g.mem[23622]
            if ppc == 4020 and last != 4020: tries += 1; ns.append(g.num('n'))      # a try that fails ends at line 4020 (switched to RETURN)
            last = ppc
            if g.loc(X) == 5: arrived = True; tries += 1; break      # the try that succeeded never reaches line 4020
        late = False
        if not arrived and os.environ.get('FINISH'):
            # the frame limit came in the middle of something: if it is an arrival (the program is not on a line of the idle
            # loop), let it finish, with no jitter, so that the random numbers of the later trials are the same as without FINISH
            for k2 in range(2500):
                ppc = g.mem[23621] + 256 * g.mem[23622]
                if ppc in (4010, 4020, 8100, 8110, 8120, 5500): break
                yield ('#run', 1)
                if g.loc(X) == 5: arrived = True; late = True; tries += 1; break
        ALLN.update(ns)
        tot_tries += tries; arrivals += arrived
        print('TRIAL', t, 'tries', tries, 'arrived', arrived, 'frames', k + 1, 'after the limit' if late else '', flush=True)
    print('TRIES', X, nm[X], 'arrivals', arrivals, 'of', TRIALS, 'tries in total', tot_tries, 'arrivals per try', arrivals / max(1, tot_tries), flush=True)
    print('NDIST', sorted(ALLN.items()), 'n==%d' % X, ALLN[X], 'of', sum(ALLN.values()), flush=True)
