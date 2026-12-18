"""REFILL: lines 5122 and 5760 set field bs+k8 = 20 (the strength) of a character to FN s$, its maximum strength. (A) Thor has strength 5 at location 52 and the
player walks in. (B) Thor has strength 5 and is parked at 81; the player is at 52 with Odin and summons Thor, who walks in. (C) Thor has strength 5 at 81 while the
player is elsewhere and types 20 commands. Thor's strength is read before and after. Lines start with REFILL."""
from strategies._common import names
from strategies.s_objects import arrive, last

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    th, od = code['thor'], code['odin']
    yield ('#linehead', 4020, 254)
    # A
    for tr in range(3):
        g.set_c(th, 20, 5)
        yield from arrive(g, 52, keep=(th,))
        print('REFILL A player walks into 52 where Thor (strength 5) is | Thor now', g.c(th, 20), 'at', g.loc(th), '| maximum FN s$ =', (g.c(th, 18) >> 4) * 16 + 15, flush=True)
    # B
    for tr in range(3):
        yield from arrive(g, 52, keep=(od,))
        g.set_c(th, 13, 81); g.set_c(th, 20, 5)
        for k in range(10):
            yield 'summon thor'
            if g.loc(th) == 52: break
        print('REFILL B Thor (strength 5) summoned to the player | tries', k + 1, '| Thor at', g.loc(th), 'strength', g.c(th, 20), '|', last(g, 80), flush=True)
    # C
    yield from arrive(g, 52, keep=(od,))
    g.set_c(th, 13, 81); g.set_c(th, 20, 5)
    for k in range(10):
        yield 'go east'; yield 'go west'
    print('REFILL C Thor (strength 5) at 81 while the player walked 20 times elsewhere | Thor at', g.loc(th), 'strength', g.c(th, 20), flush=True)
