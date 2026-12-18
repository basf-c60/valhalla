"""REFUSAL: how often does a seller refuse to sell (line 1129, RND*f above 9)? The player (alignment 15) types "buy jewel from <name> for 2000 crowns"
to character WHO (default loki) holding a jewel, from one saved state, TRIALS times with a different random seed each time (the seed is set with
#load). The reply "refuses to sell" is counted. The expected share of refusals is 1 - 9/f when f is above 9 (f = alignment difference / co), worked
out over all 65,536 seeds of the generator by the page. Lines start with REFUSAL."""
import os
from strategies._common import names
from strategies.s_objects import arrive, give, last, set_floor
TRIALS = int(os.environ.get('TRIALS', '100')); WHO = os.environ.get('WHO', 'loki')

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    n = code[WHO]; jewel = code['jewel']; pv = g.vars()['p$'][2]
    def setmoney(k, m): g.set_c(k, 15, m // 256); g.set_c(k, 16, m % 256)
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    set_floor(g, 52, [])
    yield from arrive(g, 52, keep=(n,))
    for k in (1, n):
        for s_ in range(1, 13): g.set_c(k, s_, 0)
        g.mem[pv + (k - 1) * 3 + 1] = 0
    g.set_c(1, 20, 175); g.set_c(n, 20, 255); setmoney(1, 3000); setmoney(n, 3000)
    give(g, n, 4, jewel)
    ck = f'/tmp/refusal_{os.getpid()}.pkl'
    yield ('#save', ck)
    co = g.num('co'); f = abs((g.c(1, 17) >> 4) - (g.c(n, 17) >> 4)) / co
    ref = 0; sold = 0; other = 0
    for tr in range(TRIALS):
        yield ('#load', ck, 5000 + 1237 * tr)
        yield 'buy jewel from %s for 2000 crowns' % WHO
        rep = last(g, 120)
        if 'refuses to sell' in rep: ref += 1
        elif 'accepts' in rep: sold += 1
        else: other += 1; print('REFUSAL other', rep, flush=True)
    exp = 0 if f <= 9 else 1 - 9 / f
    print('REFUSAL', WHO, 'f', round(f, 3), '| trials', TRIALS, '| refused', ref, '| sold', sold, '| other', other, '| expected share', round(exp, 4), 'expected count', round(exp * TRIALS, 1), flush=True)
