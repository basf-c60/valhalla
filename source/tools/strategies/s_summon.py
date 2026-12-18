"""SUMMON: what "summon X" does. Each case starts from one saved state at location 52 with the target parked elsewhere, and is run with
20 different random seeds. Cases: a good target (Idun, f below 8), a bad target (Loki, f of 8 or more), a good target with nobody else
on screen, and a good target who is already there. Prints, for each run, the reply, whether the target ended up in the room, the
strength before and after, and where the target was before and after. Nobody acts on their own (lines 4020 and 5512 return at once)."""
import os
from strategies._common import names
from strategies.s_objects import arrive, last

N = int(os.environ.get('N', '20'))


def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    idun, loki, odin = code['idun'], code['loki'], code['odin']
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    ck = f'/tmp/summon_{os.getpid()}.pkl'
    if os.environ.get('CASE') == 'crowd':
        # 5, 6, 7 and 8 other characters in the room (not counting the target, who is away): where does "Sorry..." start?
        others = [n for n in range(2, 40) if n not in (idun, 24) and nm[n] and nm[n].lower() not in ('snake', 'raven')]
        for k in (5, 6, 7, 8):
            yield from arrive(g, 52, keep=tuple(others[:k]))
            yield ('#save', ck)
            for tr in range(3):
                yield ('#load', ck, 3000 + 1231 * tr)
                before = g.c(idun, 13)
                yield 'summon idun'
                print('CROWD', k, 'others |', f'run {tr + 1} | Idun at {before} -> {g.c(idun, 13)} (room {g.h}) |', last(g, 120), flush=True)
        return
    cases = [('good target (Idun), a bystander on screen', idun, True, False), ('bad target (Loki), a bystander on screen', loki, True, False),
             ('good target (Idun), nobody else on screen', idun, False, False), ('good target (Idun), already in the room', idun, True, True)]
    for tag, tgt, by, here in cases:
        keep = tuple(x for x in ((odin,) if by else ()) + ((tgt,) if here else ()))
        yield from arrive(g, 52, keep=keep)
        yield ('#save', ck)
        res = {'arrived': 0, 'refused': 0, 'sorry': 0, 'arrived_after_refusal': 0}
        for tr in range(N):
            yield ('#load', ck, 3000 + 1231 * tr)
            s0 = g.c(1, 20); w0 = g.c(tgt, 13)
            yield 'summon ' + nm[tgt].lower()
            rep = last(g, 200); s1 = g.c(1, 20); w1 = g.c(tgt, 13)
            ref = 'refuses' in rep; sorry = 'Sorry' in rep; arr = w1 == g.h and w0 != g.h
            res['refused'] += ref; res['sorry'] += sorry; res['arrived'] += arr; res['arrived_after_refusal'] += (ref and arr)
            print(f'SUMMON {tag} | run {tr + 1} | target at {w0} -> {w1} (room {g.h}) | strength {s0} -> {s1} | {rep}', flush=True)
        print('SUMMON-TOTAL', tag, '|', N, 'runs |', res, flush=True)
