"""Valhalla walkthrough, quest 1 (Ofnir), played with all characters alive."""
import os
MAXCMD = int(os.environ.get('MAXCMD', '300'))
NAME = {63:'axe',65:'shield',67:'sword',70:'wine',80:'key',85:'ring',96:'food',79:'ofnir',78:'drapnir',83:'helmet'}
CH = {'boldir':5,'thor':4,'odin':3,'hel':10,'krank':31,'tyr':26,'saga':6}
HELPERS = (5, 4, 3, 10)
BY = 39
class Done(Exception): pass
DIRS = {'north': 9, 'south': -9, 'east': 1, 'west': -1, 'northeast': 10, 'northwest': 8, 'southeast': -8, 'southwest': -10}
def dest(g, cmd):
    w = cmd.split()
    if w[0] == 'go' and len(w) > 1 and w[1] in DIRS: return g.h + DIRS[w[1]]
    if w[0] == 'jump':
        m = g.vars()['m$'][2]
        return g.mem[m + (g.h - 1) * 18 + 2] or g.h
    return g.h
def log(g, cmd):
    t = g.new_text
    print('%3d %-28s h=%-3d str=%-3d | %s' % (g.ncmds, cmd, g.h, g.strength, t[:110]), flush=True)
    if g.ncmds > MAXCMD: raise Done()
def say(g, cmd):
    yield ('#quiet',) + HELPERS + (BY,)
    d = dest(g, cmd)
    if 1 <= d <= 81: yield ('#setc', BY, 13, d)
    yield cmd
    log(g, cmd)
def eat_if_weak(g):
    if g.strength < 90:
        if g.has(96): yield from say(g, 'eat food')
        elif g.has(70): yield from say(g, 'drink wine')
def until(g, cmd, cond, tries=8):
    for i in range(tries):
        yield from eat_if_weak(g)
        yield from say(g, cmd)
        if cond(): return True
    return False
def here(g, name): return g.loc(CH[name]) == g.h
def summon(g, name):
    for i in range(14):
        if here(g, name): return True
        yield from eat_if_weak(g)
        yield from say(g, 'summon ' + name)
        if here(g, name): return True
        yield from say(g, 'who')
    return here(g, name)
def strategy(g):
    try:
        yield from main(g)
    except Done:
        print('stopped: command limit')
    print('RESULT items', [NAME.get(c, c) for c in g.items()], 'h', g.h, 'strength', g.strength, flush=True)
def main(g):
    ok = yield from until(g, 'go southwest', lambda: g.h == 61); print('at 61', ok)
    yield from say(g, 'get food'); yield from say(g, 'get wine')
    ok = yield from until(g, 'go south', lambda: g.h == 52); print('at 52', ok)
    yield from until(g, 'get key', lambda: g.has(80), 4)
    yield from until(g, 'get sword', lambda: g.has(67), 4)
    ok = yield from until(g, 'go west', lambda: g.h == 51); print('at 51', ok)
    yield from until(g, 'open chest', lambda: g.num('op') == 1, 6)
    yield from until(g, 'get ring', lambda: g.has(85), 4)
    print('have ring', g.has(85), 'key', g.has(80))
    ok = yield from until(g, 'go west', lambda: g.h == 50); print('at 50', ok)
    ok = yield from until(g, 'go west', lambda: g.h == 49); print('at 49', ok)
    ok = yield from until(g, 'jump', lambda: g.h == 47); print('jumped to', g.h)
    ok = yield from until(g, 'go north', lambda: g.h == 56); print('at 56', ok)
    ok = yield from summon(g, 'boldir'); print('boldir here', ok)
    ok = yield from until(g, 'go north', lambda: g.h == 65); print('at 65 (Krank hall)', ok)
    print('Krank here', here(g, 'krank'))
