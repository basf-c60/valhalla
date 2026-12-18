"""OVERFLOW3: which objects are lost when the program stops at line 5310 (error 3, Subscript wrong)? The same set-up as s_overflow.py with
SCEN=B (the chest at 51, full floor, named objects). Before the command that stops the program, and after it, every object in the game is
counted (the count reads the data, so it still works after the stop). Output lines start with OVERFLOW3."""
from strategies.s_objects import census
from strategies._common import names
from strategies.s_overflow import B, WORDS_B, floor

def where(g, code):
    v = g.vars(); m = v['m$'][2]; c = v['c$'][2]; out = []
    for h in range(1, 82):
        r = g.mem[m + (h - 1) * 18: m + h * 18]
        for k in range(5, 17, 2):
            if r[k] == code: out.append(('floor', h, (k - 5) // 2, r[k + 1]))
    for n in range(1, 40):
        for k in range(12):
            if g.mem[c + (n - 1) * 20 + k] == code: out.append(('pocket', n, k + 1))
    return out

def strategy(g):
    nm = names(g)
    yield ('#freeze',)
    yield ('#quiet',)
    for k, code in B: yield ('#setc', 1, k, code)
    yield ('#setc', 1, 4, 79)
    m_ = g.vars()['m$'][2]
    for loc in range(1, 82):                      # each named object of the set-up exists only in the player's pocket
        for k in range(5, 17, 2):
            if g.mem[m_ + (loc - 1) * 18 + k] in (69, 72, 78, 79, 82): g.mem[m_ + (loc - 1) * 18 + k] = 0; g.mem[m_ + (loc - 1) * 18 + k + 1] = 0
    yield ('#poke', 47864, 250)
    yield ('#setvar', 'h', 52); yield ('#setc', 1, 13, 52)
    yield 'go west'
    yield ('#quiet',)
    yield 'open chest'
    for w in WORDS_B:
        yield ('#quiet',)
        before = census(g)
        cw = {x: where(g, x) for x in (69, 82)}
        pocket = [nm[t] for t in g.items()]
        yield 'put %s in chest' % w
        after = census(g)
        err = g.mem[23610]
        d = {nm[k]: after[k] - before[k] for k in set(before) | set(after) if after[k] != before[k]}
        print('OVERFLOW3 put', w, '| err', err, '| objects before', sum(before.values()), 'after', sum(after.values()), '| changes', d,
              '| pocket before', pocket, '| pocket after', [nm[t] for t in g.items()], '| floor', floor(g, g.h), '| Skalir before', cw[69], 'after', where(g, 69), '| Grimnir before', cw[82], 'after', where(g, 82), '|', g.new_text[:80], flush=True)
