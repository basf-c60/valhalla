import os
NAMES = {2:'loki',3:'odin',4:'thor',5:'boldir',6:'saga',10:'hel',21:'rankle',22:'boogi',28:'snor',29:'glut',8:'kir',14:'idun'}
TARGETS = [int(x) for x in os.environ.get('TARGETS', '5').split(',')]
N = int(os.environ.get('TRIALS', '30'))
BY = int(os.environ.get('BYSTANDERS', '2'))
MODE = os.environ.get('MODE', 'first')
STAND = [14, 19, 24, 22, 20, 12, 9][:BY]
def ask(g, tg, reset):
    if reset: yield ('#setvar', 'la', 0)
    yield ('#setc', 1, 20, 175)
    yield ('#setc', tg, 13, 1); yield ('#setc', tg, 14, 5)
    yield 'summon ' + NAMES[tg]
def outcome(g):
    t = g.new_text
    if 'You summon' in t: return 'ok'
    if 'Sorry' in t: return 'sorry'
    if 'refuses to summon' in t: return 'refuses'
    if os.environ.get('SHOW'): print('   other text:', t[:140], flush=True)
    return 'other'
def strategy(g):
    keep = tuple(TARGETS) + tuple(STAND)
    yield ('#quiet',) + keep
    for b in STAND:
        yield ('#setc', b, 13, 61)
    yield ('#setvar', 'h', 71)
    yield ('#setc', 1, 13, 71)
    yield 'go southwest'
    for tg in TARGETS:
        c = {'ok': 0, 'sorry': 0, 'refuses': 0, 'other': 0}
        c2 = {'ok': 0, 'sorry': 0, 'refuses': 0, 'other': 0}
        tries = 0
        while sum(c.values()) < N and tries < 3 * N:
            tries += 1
            yield ('#quiet',) + keep
            for b in STAND:
                if g.loc(b) != g.h: yield ('#setc', b, 13, g.h)
            yield from ask(g, tg, True)
            o = outcome(g); c[o] += 1
            if MODE == 'repeat' and o == 'refuses':
                yield from ask(g, tg, False)
                c2[outcome(g)] += 1
        f = abs(g.c(1, 17) // 16 - g.c(tg, 17) // 16)
        print('target', NAMES[tg], 'f', f, 'first ask:', c, ('| second ask right after a refusal: %s' % c2) if MODE == 'repeat' else '', flush=True)
