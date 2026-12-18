"""Measure line 1356: the player attacks a victim; the alignment nibble of the player (byte 17) should move one step
with probability 1/2, up if the victim is bad (alignment below 8), down if good."""
import os
N = int(os.environ.get('N', '50'))
def strategy(g):
    yield ('#freeze',)
    yield ('#quiet', 2)
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield 'go east'
    res = {}
    for label, va in (('bad victim', 3), ('good victim', 12)):
        ch, up, down = 0, 0, 0
        for i in range(N):
            yield ('#quiet', 2)
            yield ('#setc', 2, 13, g.h)
            yield ('#setc', 2, 17, va * 16 + (g.c(2, 17) & 15))
            yield ('#setc', 2, 20, 255); yield ('#setc', 1, 20, 255)
            for k in (1, 2, 3): yield ('#setc', 2, k, 0)
            yield ('#setc', 1, 17, 8 * 16 + (g.c(1, 17) & 15))
            before = g.c(1, 17)
            yield 'attack loki'
            after = g.c(1, 17)
            d = (after >> 4) - (before >> 4)
            ch += d != 0; up += d > 0; down += d < 0
            print('ALIGN', label, i, 'delta', d, '|', g.new_text[:70], flush=True)
        res[label] = (N, ch, up, down)
        print('RESULT', label, 'attacks', N, 'changed', ch, 'up', up, 'down', down, flush=True)
