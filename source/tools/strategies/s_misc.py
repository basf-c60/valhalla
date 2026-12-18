"""MODE=carry: try to pick up the chest (location 51) and the cupboard (location 4), with plenty of carrying capacity.
MODE=order: 'thor attack loki' typed by the player (Thor is the attacker): does Thor's alignment move?"""
import os
MODE = os.environ.get('MODE', 'carry'); N = int(os.environ.get('N', '40'))
def strategy(g):
    yield ('#freeze',)
    yield ('#quiet',)
    if MODE == 'carry':
        yield ('#poke', 47864, 0)
        yield ('#setvar', 'h', 52); yield ('#setc', 1, 13, 52)
        yield 'go west'
        print('at', g.h, flush=True)
        for w in ('get chest', 'get chest', 'push chest', 'take chest'):
            yield ('#quiet',); yield ('#setc', 1, 20, 175)
            yield w
            print('CARRY', w, 'h', g.h, 'items', g.items(), '|', repr(g.new_text[:80]), flush=True)
        yield ('#setvar', 'h', 3); yield ('#setc', 1, 13, 3)
        yield 'go east'
        print('at', g.h, flush=True)
        for w in ('get cupboard', 'get cupboard'):
            yield ('#quiet',); yield ('#setc', 1, 20, 175)
            yield w
            print('CARRY', w, 'h', g.h, 'items', g.items(), '|', repr(g.new_text[:80]), flush=True)
        return
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield 'go east'
    for label, va in (('bad victim', 3), ('good victim', 12)):
        ch = up = down = acc = 0
        for i in range(N):
            yield ('#quiet', 2, 3, 4)
            yield ('#setc', 2, 13, g.h); yield ('#setc', 4, 13, g.h); yield ('#setc', 3, 13, g.h)
            yield 'odin go east'
            yield ('#setc', 2, 17, va * 16 + (g.c(2, 17) & 15))
            yield ('#setc', 2, 20, 255); yield ('#setc', 4, 20, 255); yield ('#setc', 1, 20, 255)
            for k in (1, 2, 3): yield ('#setc', 2, k, 0)
            yield ('#setc', 4, 17, 8 * 16 + (g.c(4, 17) & 15))
            before = g.c(4, 17); pb = g.c(1, 17)
            yield 'thor attack loki'
            tx = g.new_text
            after = g.c(4, 17)
            d = (after >> 4) - (before >> 4)
            if 'refuses' not in tx: acc += 1; ch += d != 0; up += d > 0; down += d < 0
            print('ORDER', label, i, 'thor delta', d, 'player delta', (g.c(1, 17) >> 4) - (pb >> 4), '|', tx[:70], flush=True)
        print('RESULT', label, 'accepted', acc, 'thor changed', ch, 'up', up, 'down', down, flush=True)
