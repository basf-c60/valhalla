"""CHESTASK: another character is asked to open a container ("thor open chest"). The rule (lines 1955 and 1969): the one who opens must carry a key (code 80) and
must have at least (35 - sp) * 6 strength left after the cost of the action (5, line 5455). PART=A: Thor, holding a key, at each of the six locations
of the quest chests, with strength need+4 (expected: stays shut) and need+5 (expected: opens). PART=B: at location 73, each character in turn, holding a
key and with its own strength at the start of the game (the real data), is asked; the table of the Rules page says which ones are strong enough.
A request refused by chance is repeated (up to 10 times). Lines start with CHESTASK."""
import os
from strategies._common import names
from strategies.s_objects import arrive, give, last
PART = os.environ.get('PART', 'A')
LOCS = [(73, 'chest'), (37, 'chest'), (4, 'cupboard'), (44, 'chest'), (6, 'cupboard'), (81, 'chest')]
CHARS = [int(x) for x in os.environ.get('CHARS', ','.join(str(i) for i in range(2, 40))).split(',')]

def case(g, nm, n, loc, word, strength, pv):
    for tr in range(10):
        yield from arrive(g, loc, keep=(n,))
        yield ('#idle', 20)
        for k in range(1, 13): g.set_c(n, k, 0)
        g.mem[pv + (n - 1) * 3 + 1] = 0
        give(g, n, 4, 80)
        g.set_c(n, 20, strength)
        yield ('#setvar', 'op', 0); yield ('#setvar', 'la', 0)
        yield ('%s open %s' % (nm[n].lower(), word))
        rep = last(g, 140)
        if 'refuses' not in rep: break
    return g.num('op'), rep, tr + 1

def strategy(g):
    nm = names(g); pv = g.vars()['p$'][2]
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    thor = 4
    if PART == 'A':
        for loc, word in LOCS:
            yield from arrive(g, loc, keep=(thor,))
            need = (35 - g.num('sp')) * 6
            for s_ in (need + 4, need + 5):
                op, rep, tr = yield from case(g, nm, thor, loc, word, s_, pv)
                print('CHESTASK A', loc, word, '| need', need, '| Thor strength', s_, '| after the cost', s_ - 5, '| open', op, '| expect', int(s_ - 5 >= need), '| try', tr, '|', rep[-80:], flush=True)
    else:
        loc, word = LOCS[0]
        yield from arrive(g, loc, keep=(thor,))
        need = (35 - g.num('sp')) * 6
        start_str = {n: g.c(n, 20) for n in range(2, 40)}
        for n in CHARS:
            op, rep, tr = yield from case(g, nm, n, loc, word, start_str[n], pv)
            print('CHESTASK B', n, nm[n], '| start strength', start_str[n], '| need', need, '| open', op, '| expect', int(start_str[n] - 5 >= need), '| try', tr, '|', rep[-80:], flush=True)
