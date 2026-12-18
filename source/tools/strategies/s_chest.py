import os
# Container strength rule: line 1969: (35-sp)*6 > strength  => "not strong enough".
LOC = int(os.environ.get('LOC', '73'))
TESTS = [int(x) for x in os.environ.get('STR', '178,179').split(',')]
WORD = 'cupboard' if LOC in (4, 6) else 'chest'
def strategy(g):
    yield ('#quiet',)
    yield ('#setvar', 'h', LOC + 1)
    yield ('#setc', 1, 13, LOC + 1)
    yield ('#setc', 1, 4, 80)
    yield ('#poke', 47864, 5)
    yield 'go west'
    print('at', g.h, 'sp', g.num('sp'), 'need', (35 - g.num('sp')) * 6, flush=True)
    for s in TESTS:
        yield ('#quiet',)
        yield ('#setvar', 'op', 0)
        yield ('#setc', 1, 20, s)
        yield 'open ' + WORD
        print('start strength', s, '-> after', g.strength, 'open flag op =', g.num('op'), flush=True)
