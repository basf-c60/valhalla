import os
NAMES = {2:'loki',3:'odin',4:'thor',5:'boldir',6:'saga',10:'hel',21:'rankle',22:'boogi',24:'klepto',28:'snor',29:'glut',13:'nidhog',8:'kir'}
TARGETS = [int(x) for x in os.environ.get('TARGETS', '5').split(',')]
N = int(os.environ.get('TRIALS', '30'))
MODE = os.environ.get('MODE', 'first')   # first: la reset before each ask; repeat: ask again right after a refusal
def one(g, tg, reset_la):
    yield ('#quiet',) + tuple(TARGETS)
    if reset_la:
        yield ('#setvar', 'la', 0)
    yield ('#setc', 1, 20, 175)
    yield ('#setc', tg, 13, 1)
    yield ('#setc', tg, 14, 5)
    yield 'summon ' + NAMES[tg]
def strategy(g):
    for tg in TARGETS:
        ok = ref = other = 0
        if MODE == 'first':
            for i in range(N):
                yield from one(g, tg, True)
                arrived = g.loc(tg) == g.h
                refused = g.num('la') == tg
                if refused: ref += 1
                elif arrived: ok += 1
                else: other += 1
            f = abs(g.c(1, 17) // 16 - g.c(tg, 17) // 16)
            print('first-ask target', NAMES[tg], 'f', f, 'arrived', ok, 'refused', ref, 'neither', other, flush=True)
        else:
            # keep asking (resetting la) until a refusal happens, then ask again at once
            r_ok = r_ref = r_other = 0
            tries = 0
            while r_ok + r_ref + r_other < N and tries < 400:
                tries += 1
                yield from one(g, tg, True)
                if g.num('la') == tg:
                    yield from one(g, tg, False)       # immediate repeat, la still = tg
                    if g.num('la') == tg and g.loc(tg) != g.h: r_ref += 1
                    elif g.loc(tg) == g.h: r_ok += 1
                    else: r_other += 1
            print('repeat-after-refusal target', NAMES[tg], 'second ask: arrived', r_ok, 'refused again', r_ref, 'neither', r_other, flush=True)
