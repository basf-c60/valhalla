"""Live check of the exact chances in tools/seedcount.py: a random value is poked into SEED (23670-23671) before every trial,
so the trials do not share the fixed starting sequence of the other runs.
MODE: diff (alternate Thor and Odin), rep (repeat requests to Odin), help1 (he cleared), help2 (he set), attack."""
import os, random
MODE = os.environ.get('MODE', 'diff'); N = int(os.environ.get('N', '100')); RS = int(os.environ.get('RS', '1'))
DIRS = ['east', 'southeast', 'south', 'southwest', 'northeast', 'north']
def strategy(g):
    rnd = random.Random(RS)
    yield ('#freeze',)
    yield ('#quiet', 2, 3, 4)
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield 'go east'
    n = ok = 0
    for i in range(N):
        yield ('#quiet', 2, 3, 4)
        for c in (2, 3, 4): yield ('#setc', c, 13, g.h)
        yield ('#setc', 1, 20, 170)
        s = rnd.randrange(65536)
        yield ('#poke', 23670, s % 256); yield ('#poke', 23671, s // 256)
        d = DIRS[i % len(DIRS)]
        if MODE == 'diff':
            who = 'thor' if i % 2 == 0 else 'odin'
            yield '%s go %s' % (who, d)
            hit = 'refuses' in g.new_text
        elif MODE == 'rep':
            yield 'odin go %s' % d
            tx = g.new_text
            if i == 0: continue          # the first request has no earlier request to the same character
            hit = 'refuses' in tx
        elif MODE == 'help1':
            yield ('#setvar', 'he', 0)
            yield 'help'
            hit = g.num('he') == 1
        elif MODE == 'help2':
            yield ('#setvar', 'he', 1)
            yield 'help'
            tx = g.new_text
            hit = bool(tx.strip()) and 'Sorry' not in tx
        else:
            yield ('#setc', 2, 13, g.h); yield ('#setc', 2, 17, 3 * 16 + (g.c(2, 17) & 15))
            yield ('#setc', 2, 20, 255); yield ('#setc', 1, 20, 255)
            for k in (1, 2, 3): yield ('#setc', 2, k, 0)
            yield ('#setc', 1, 17, 8 * 16 + (g.c(1, 17) & 15))
            b = g.c(1, 17) >> 4
            yield 'attack loki'
            hit = (g.c(1, 17) >> 4) != b
        n += 1; ok += hit
        print('SEED', MODE, i, 'seed', s, 'hit', int(hit), '|', g.new_text[:50].replace('\n', ' '), flush=True)
    print('RESULT', MODE, 'hits', ok, 'of', n, flush=True)
