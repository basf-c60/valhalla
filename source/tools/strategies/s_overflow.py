import os
SCEN = os.environ.get('SCEN', 'A')
MODE = os.environ.get('MODE', 'put')   # put | drop (final objects dropped on the floor) | plain (fill with plain floor objects)
A = [(4, 80), (5, 70), (6, 96), (7, 71), (8, 77), (9, 87), (10, 85), (11, 66)]
B = [(1, 69), (2, 72), (3, 82), (4, 79), (5, 78), (6, 80), (7, 70), (8, 96)]
WORDS_A = ['wine', 'food', 'jewel', 'rock', 'fireball', 'ring', 'lightning']
WORDS_B = ['ofnir', 'drapnir', 'skornir', 'skalir', 'grimnir', 'wine', 'food']
def floor(g, h):
    m = g.vars()['m$'][2] + (h - 1) * 18
    return [(g.mem[m + 5 + 2*i], g.mem[m + 6 + 2*i]) for i in range(6)]
def strategy(g):
    yield ('#freeze',)
    yield ('#quiet',)
    items = A if SCEN == 'A' else B
    words = WORDS_A if SCEN == 'A' else WORDS_B
    for k, code in items: yield ('#setc', 1, k, code)
    yield ('#setc', 1, 4 if SCEN == 'B' else 4, 80 if SCEN == 'A' else 79)
    if SCEN == 'A': yield ('#setc', 1, 4, 80)
    yield ('#poke', 47864, 250)
    yield ('#setvar', 'h', 52); yield ('#setc', 1, 13, 52)
    yield 'go west'
    print('at', g.h, 'floor', floor(g, g.h), flush=True)
    yield ('#quiet',)
    yield 'open chest'
    print('op', g.num('op'), 'err', g.mem[23610], flush=True)
    if MODE == 'plain':
        m = g.vars()['m$'][2] + (g.h - 1) * 18
        for i, (c, p) in zip((3, 4, 5), ((96, 1), (71, 2), (77, 3))):
            yield ('#poke', m + 5 + 2*i, c); yield ('#poke', m + 6 + 2*i, p)
        print('plain-filled floor', floor(g, g.h), flush=True)
        words = ['ring', 'lightning', 'fireball']
    for n, w in enumerate(words):
        yield ('#quiet',)
        if MODE == 'drop' and n >= 3:
            yield 'drop %s' % w
        elif MODE == 'plain':
            yield 'put %s in chest' % w
        else:
            yield 'put %s in chest' % w
        print(MODE, w, '| floor', floor(g, g.h), '| err', g.mem[23610], 'ppc', g.mem[23621] + 256 * g.mem[23622], '|', g.new_text[:100], flush=True)
