"""BLOCKED: what the game prints when the special exit out of Loki's hall (72, north to 81) is refused. The exit needs Skornir
to be carried and Loki to be absent. Cases: neither condition met, one of them met, both met (the exit opens), and a direction
with no exit at all (a plain wall) for comparison."""
from strategies._common import names
from strategies.s_objects import give, last, arrive
import mappage as M


def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    loki = code['loki']; sk = code['skornir']
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    free = {k for k, *_ in M.exits(72)}
    wall = M.DN[next(k for k in range(8) if k not in free)]
    cases = [('plain wall (no exit that way)', False, False, wall),
             ('no Skornir, Loki absent', False, False, 'north'), ('Skornir, Loki present', True, True, 'north'),
             ('no Skornir, Loki present', False, True, 'north'), ('Skornir, Loki absent', True, False, 'north')]
    for tag, has, here, d in cases:
        yield from arrive(g, 72, keep=(loki,) if here else ())
        if has: give(g, 1, 2, sk)
        at = g.h
        yield 'go ' + d
        print('BLOCKED', tag, '| at', at, '| go', d, '| now at', g.h, '|', last(g, 160), flush=True)
