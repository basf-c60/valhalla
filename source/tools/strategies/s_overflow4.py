"""OVERFLOW4: is an object duplicated when it is dropped or put at a location whose floor is full (line 3210 sends the object to 5300, where Klepto
makes room, and 5320 returns with e = 1)?  Cases: CASE=plain  - drop a jewel on a full floor of plain objects;
CASE=named - drop Skalir on the same floor; CASE=chest - the chest at 51 open, put Skalir in it with the floor full (the case of s_overflow3).
Every object in the game is counted before and after the command, and the copies of the dropped object are listed. Lines start with OVERFLOW4."""
import os
from strategies.s_objects import census
from strategies._common import names
from strategies.s_overflow3 import where
from strategies.s_overflow import floor
CASE = os.environ.get('CASE', 'plain')
PLAIN = [(70, 1), (96, 2), (71, 3), (77, 4), (85, 5), (87, 6)]

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    yield ('#freeze',)
    yield ('#quiet',)
    obj = code['jewel'] if CASE == 'plain' else code['skalir']
    m_ = g.vars()['m$'][2]
    for loc in range(1, 82):                      # the dropped object exists only in the pocket
        for k in range(5, 17, 2):
            if g.mem[m_ + (loc - 1) * 18 + k] == obj: g.mem[m_ + (loc - 1) * 18 + k] = 0; g.mem[m_ + (loc - 1) * 18 + k + 1] = 0
    yield ('#setc', 1, 4 if CASE == 'plain' else 1, obj)
    yield ('#setc', 1, 5, code['key'])
    yield ('#poke', 47864, 250)
    h = 51 if CASE == 'chest' else 52
    m = m_ + (h - 1) * 18
    if CASE == 'chest':
        keep = [(70, 1), (68, 17), (96, 2), (71, 3), (77, 4), (87, 5)]
    else:
        keep = PLAIN
    for i, (c, p) in enumerate(keep):
        yield ('#poke', m + 5 + 2 * i, c); yield ('#poke', m + 6 + 2 * i, p)
    start = 53 if CASE != 'chest' else 52
    yield ('#setvar', 'h', start); yield ('#setc', 1, 13, start)
    yield ('#quiet',)
    yield 'go west'
    if CASE == 'chest':
        yield ('#quiet',)
        yield 'open chest'
    before = census(g)[obj]; tot = sum(census(g).values()); cw = where(g, obj)
    yield ('#quiet',)
    yield ('drop %s' if CASE != 'chest' else 'put %s in chest') % nm[obj].lower()
    print('OVERFLOW4', CASE, '| at', g.h, '| err', g.mem[23610], '| copies of', nm[obj], before, '->', census(g)[obj], '| objects in the game', tot, '->',
          sum(census(g).values()), '| copies before', cw, 'after', where(g, obj), '| floor', floor(g, g.h), '|', g.new_text[:90], flush=True)
