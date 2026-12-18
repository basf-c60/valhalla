"""Measure the request-refusal test of line 210 with the real game. Thor and Odin stand next to the player at
location 6, where the way east is blocked. Request 'go east' alternately from Thor and Odin (each request is to a
different character from the last one, so only the RND<1/3 test applies), then repeat the same character (the
la bug: the repeat is refused whenever RND>1/8 as well). Outcome: the text contains 'refuses'."""
import os
N = int(os.environ.get('N', '100')); R = int(os.environ.get('R', '30'))
def setup(g):
    yield ('#quiet', 3, 4)
    yield ('#setc', 3, 13, g.h); yield ('#setc', 4, 13, g.h)
    yield ('#setc', 1, 20, 170)
def strategy(g):
    yield ('#freeze',)
    yield ('#quiet', 3, 4)
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield 'go east'
    alt = []; rep = []
    for i in range(N):
        who = 'thor' if i % 2 == 0 else 'odin'
        yield from setup(g)
        yield '%s go east' % who
        t = g.new_text
        alt.append(('refuses' in t, 'Sorry' in t))
        print('ALT', i, who, 'refuse' if 'refuses' in t else 'ok', '|', t[:60], flush=True)
    yield from setup(g)
    yield 'thor go east'
    for i in range(R):
        yield from setup(g)
        yield 'thor go east'
        t = g.new_text
        rep.append('refuses' in t)
        print('REP', i, 'refuse' if 'refuses' in t else 'ok', '|', t[:60], flush=True)
    a = [x for x, s in alt if not s]
    print('RESULT alternating: refused %d of %d (sorry %d); repeated same character: refused %d of %d' % (sum(a), len(a), sum(s for x, s in alt), sum(rep), len(rep)), flush=True)
