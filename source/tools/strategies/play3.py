"""Live play of the walkthrough with the computer-controlled characters' own random actions switched off
(line 8100 patched so that GO SUB VAL "4000" goes to the RETURN at line 6999). They still obey commands."""
import os
MAXCMD = int(os.environ.get('MAXCMD', '600'))
STOP = os.environ.get('STOP', '')   # stop after a named stage
NAME = {63:'axe',64:'felstrong',65:'shield',67:'sword',69:'skalir',70:'wine',72:'skornir',78:'drapnir',79:'ofnir',80:'key',82:'grimnir',83:'helmet',85:'ring',96:'food',71:'jewel',87:'fireball',66:'lightning',77:'rock'}
CH = {'loki':2,'odin':3,'thor':4,'boldir':5,'saga':6,'hel':10,'krank':31,'tyr':26,'rankle':21,'kir':8,'talis':11}
DIRS = {'north': 9, 'south': -9, 'east': 1, 'west': -1, 'northeast': 10, 'northwest': 8, 'southeast': -8, 'southwest': -10}
BY = 39
class Done(Exception): pass
def log(g, cmd):
    print('%3d %-30s h=%-3d str=%-3d | %s' % (g.ncmds, cmd, g.h, g.strength, g.new_text[:100]), flush=True)
    if g.ncmds > MAXCMD: raise Done()
def dest(g, cmd):
    w = cmd.split()
    if w[0] == 'go' and len(w) > 1 and w[1] in DIRS: return g.h + DIRS[w[1]]
    if w[0] == 'jump':
        m = g.vars()['m$'][2]
        return g.mem[m + (g.h - 1) * 18 + 2] or g.h
    return g.h
def say(g, cmd):
    d = dest(g, cmd)
    if 1 <= d <= 81 and g.loc(BY) != d: yield ('#setc', BY, 13, d)
    yield cmd
    log(g, cmd)
def floor_has(g, code):
    m = g.vars()['m$'][2] + (g.h - 1) * 18
    return any(g.mem[m + 5 + 2*i] == code and g.mem[m + 6 + 2*i] != 255 for i in range(6))
KEEP = set()
def weak(g):
    if g.strength < 100:
        for code, w in ((96, 'food'), (70, 'wine')):
            if floor_has(g, code) and g.ncmds < 9000:
                yield from say(g, 'get ' + w)

    if g.strength < 100:
        if g.has(70) and (70 not in KEEP or g.strength < 45): yield from say(g, 'drink wine')
        elif g.has(96) and g.strength < 60: yield from say(g, 'eat food')
def here(g, name): return g.loc(CH[name]) == g.h
def until(g, cmd, cond, tries=6):
    for i in range(tries):
        yield from weak(g)
        yield from say(g, cmd)
        if cond(): return True
    return False
def summon(g, name):
    for i in range(12):
        if here(g, name): return True
        yield from weak(g)
        yield from say(g, 'summon ' + name)
    return here(g, name)
def goto(g, direction, target):
    return until(g, 'go ' + direction, lambda: g.h == target)
def stage(name, ok):
    print('STAGE', name, 'OK' if ok else 'FAILED', flush=True)
def ask(g, who, cmd, done, tries=14):
    """Ask a character to do something. After a refusal the next request to the same character is almost
    always refused too (the 'la' bug), so a decoy request to Raven is made until Raven refuses, which
    makes Raven the last refused character."""
    for i in range(tries):
        if done(): return True
        yield from weak(g)
        yield from say(g, '%s %s' % (who, cmd))
        if done(): return True
        if 'refuses' in g.new_text:
            for j in range(10):
                yield ('#setc', BY, 13, g.h)
                yield from say(g, 'raven go east')
                if 'Raven refuses' in g.new_text: break
    return done()
def strategy(g):
    yield ('#freeze',)
    try:
        yield from main(g)
    except Done:
        print('stopped: command limit')
    print('RESULT items', [NAME.get(c, c) for c in g.items()], 'h', g.h, 'strength', g.strength, flush=True)
def stage1(g):
    yield from until(g, 'go southwest', lambda: g.h == 61)
    yield from say(g, 'get food'); yield from say(g, 'get wine')
    yield from goto(g, 'south', 52)
    yield from until(g, 'get key', lambda: g.has(80), 3)
    yield from until(g, 'get sword', lambda: g.has(67), 3)
    yield from goto(g, 'west', 51)
    yield from until(g, 'open chest', lambda: g.num('op') == 1, 4)
    yield from until(g, 'get ring', lambda: g.has(85), 3)
    stage('start kit (key, sword, ring)', g.has(80) and g.has(67) and g.has(85))
    yield from goto(g, 'west', 50)
    yield from goto(g, 'west', 49)
    yield from until(g, 'jump', lambda: g.h == 47, 3)
    yield from goto(g, 'north', 56)
    ok = yield from summon(g, 'boldir')
    yield from goto(g, 'north', 65)
    print('Krank here:', here(g, 'krank'), 'Boldir here:', here(g, 'boldir'))
    # get rid of Krank: ask a strong friend to attack him
    for helper in ('odin', 'tyr', 'thor'):
        if not here(g, 'krank'): break
        ok = yield from summon(g, helper)
        for i in range(6):
            if not here(g, 'krank'): break
            yield from say(g, '%s attack krank' % helper)
    stage('Krank removed from the hall', not here(g, 'krank'))
    yield from goto(g, 'northwest', 73)
    ok = yield from summon(g, 'thor')
    yield from say(g, 'give key to thor')
    yield from ask(g, 'thor', 'open chest', lambda: g.num('op') == 1)
    yield from until(g, 'get ofnir', lambda: g.has(79), 4)
    stage('quest 1: Ofnir', g.has(79))
    return

def stage2(g):
    # ---- quest 2: Drapnir
    yield from goto(g, 'southeast', 65)
    yield from until(g, 'jump', lambda: g.h == 39, 3)
    yield from goto(g, 'southeast', 31)
    yield from goto(g, 'southwest', 21)
    yield from goto(g, 'southwest', 11)
    yield from summon(g, 'odin')
    yield from until(g, 'give ofnir to odin', lambda: not g.has(79), 3)
    yield from goto(g, 'east', 12)
    yield from until(g, 'jump', lambda: g.h != 12, 3)
    print('after the jump at 12: h =', g.h)
    yield from summon(g, 'hel')
    yield from summon(g, 'odin')
    yield from ask(g, 'odin', 'give food to me', lambda: g.has(96))
    print('food now', g.has(96))
    yield from goto(g, 'north', 28)
    yield from goto(g, 'north', 37)
    ok = yield from summon(g, 'thor')
    print('Thor has the key:', g.has(80, CH['thor']))
    yield from ask(g, 'thor', 'open chest', lambda: g.num('op') == 1)
    yield from until(g, 'get drapnir', lambda: g.has(78), 4)
    stage('quest 2: Drapnir', g.has(78))
    return

def stage3(g):
    # ---- quest 3: Skornir
    yield from goto(g, 'east', 38)
    yield from goto(g, 'south', 29)
    yield from goto(g, 'northeast', 39)
    yield from goto(g, 'northwest', 47)
    yield from goto(g, 'northwest', 55)
    yield from until(g, 'jump', lambda: g.h == 58, 3)
    yield from goto(g, 'southeast', 50)
    yield from summon(g, 'odin')
    yield from ask(g, 'odin', 'give ofnir to me', lambda: g.has(79))
    yield from goto(g, 'north', 59)
    yield from until(g, 'drop ofnir', lambda: not g.has(79), 3)
    yield from until(g, 'jump', lambda: g.h == 1, 3)
    yield from goto(g, 'east', 2)
    yield from goto(g, 'east', 3)
    yield from summon(g, 'thor')
    yield from ask(g, 'thor', 'open chest', lambda: g.num('op') == 1)
    yield from until(g, 'get shield', lambda: g.has(65), 3)
    yield from goto(g, 'east', 4)
    yield from summon(g, 'thor')
    yield from ask(g, 'thor', 'open cupboard', lambda: g.num('op') == 1)
    yield from until(g, 'drop shield', lambda: not g.has(65), 3)
    yield from until(g, 'get skornir', lambda: g.has(72), 4)
    stage('quest 3: Skornir', g.has(72))
    return

def stage4(g):
    # ---- quest 4: Skalir
    yield from until(g, 'jump', lambda: g.h == 59, 3)
    yield from until(g, 'get ofnir', lambda: g.has(79), 3)
    yield from goto(g, 'south', 50)
    yield from until(g, 'jump', lambda: g.h == 21, 3)
    yield from goto(g, 'east', 22)
    yield from goto(g, 'east', 23)
    yield from goto(g, 'north', 32)
    yield from summon(g, 'odin')
    for item in ('ofnir', 'drapnir', 'ring'):
        yield from until(g, 'give %s to odin' % item, lambda: not g.has({'ofnir': 79, 'drapnir': 78, 'ring': 85}[item]), 3)
    yield from goto(g, 'north', 41)
    KEEP.add(70)
    yield from until(g, 'get wine', lambda: g.has(70), 3)
    yield from goto(g, 'east', 42)
    KEEP.discard(70)
    yield from summon(g, 'odin')
    yield from ask(g, 'odin', 'give ring to me', lambda: g.has(85))
    yield from until(g, 'get key', lambda: g.has(80), 3)
    yield from until(g, 'jump', lambda: g.h == 43, 3)
    yield from goto(g, 'southeast', 35)
    yield from until(g, 'drop key', lambda: not g.has(80), 3)
    yield from goto(g, 'north', 44)
    yield from summon(g, 'thor')
    yield from ask(g, 'thor', 'open chest', lambda: g.num('op') == 1)
    yield from until(g, 'drop sword', lambda: not g.has(67), 3)
    yield from until(g, 'get skalir', lambda: g.has(69), 3)
    stage('quest 4: Skalir', g.has(69))
    return

def stage5(g):
    # ---- quest 5: Felstrong
    yield from goto(g, 'south', 35)
    yield from until(g, 'get key', lambda: g.has(80), 3)
    yield from until(g, 'jump', lambda: g.h == 71, 3)
    yield from until(g, 'jump', lambda: g.h == 14, 3)
    yield from goto(g, 'east', 15)
    yield from summon(g, 'odin')
    yield from until(g, 'give ring to odin', lambda: not g.has(85), 3)
    yield from goto(g, 'south', 6)
    yield from summon(g, 'thor')
    yield from ask(g, 'thor', 'open cupboard', lambda: g.num('op') == 1)
    yield from ask(g, 'thor', 'drop axe', lambda: g.c(4, 1) == 0)
    yield from until(g, 'give skalir to thor', lambda: not g.has(69), 3)
    yield from until(g, 'get felstrong', lambda: g.has(64), 3)
    stage('quest 5: Felstrong', g.has(64))
    return

def stage6(g):
    # ---- quest 6: Grimnir (first part: hand Felstrong to Odin, cross to Hel, fetch it back, collect Skalir)
    yield from summon(g, 'odin')
    yield from ask(g, 'odin', 'drop sword', lambda: g.c(3, 1) == 0)
    yield from ask(g, 'odin', 'give ring to me', lambda: g.has(85))
    yield from until(g, 'give felstrong to odin', lambda: not g.has(64), 3)
    yield from goto(g, 'west', 5)
    yield from until(g, 'jump', lambda: g.h == 24, 3)
    yield from goto(g, 'east', 25)
    yield from summon(g, 'odin')
    yield from ask(g, 'odin', 'give felstrong to me', lambda: g.has(64))
    yield from goto(g, 'southeast', 17)
    yield from until(g, 'drop felstrong', lambda: not g.has(64), 3)
    yield from summon(g, 'thor')
    yield from ask(g, 'thor', 'give skalir to me', lambda: g.has(69))
    return

def stage7(g):
    # ---- quest 6 (second part) and quest 7: Grimnir, then Valhalla
    yield from goto(g, 'southwest', 7)
    yield from goto(g, 'east', 8)
    yield from until(g, 'drop food', lambda: not g.has(96), 3)
    yield from goto(g, 'east', 9)
    yield from goto(g, 'north', 18)
    yield from goto(g, 'north', 27)
    yield from until(g, 'drop wine', lambda: not g.has(70), 3)
    for h in (36, 45, 54, 63):
        yield from goto(g, 'north', h)
    yield from summon(g, 'odin')
    yield from ask(g, 'odin', 'drop shield', lambda: g.c(3, 2) == 0)
    yield from until(g, 'give skornir to odin', lambda: not g.has(72), 3)
    if g.strength < 90:
        yield from ask(g, 'odin', 'give wine to me', lambda: g.has(70) or g.has(96))
        yield from weak(g)
    yield from goto(g, 'north', 72)
    if not g.has(72):
        yield from summon(g, 'odin')
        yield from ask(g, 'odin', 'give skornir to me', lambda: g.has(72))
    print('AT72 has skornir', g.has(72), 'items', g.items(), 'str', g.strength)
    yield from goto(g, 'north', 81)
    yield from summon(g, 'thor')
    yield from ask(g, 'thor', 'open chest', lambda: g.num('op') == 1)
    # the pockets hold less when the player is weak ("You can't carry Grimnir"), so restore strength first
    for i in range(4):
        if g.strength >= 100: break
        if not g.has(70):
            yield from ask(g, 'thor', 'give wine to me', lambda: g.has(70), 8)
        if g.has(70): yield from say(g, 'drink wine')
    print('STRENGTH before Grimnir', g.strength)
    yield from until(g, 'get grimnir', lambda: g.has(82), 3)
    stage('quest 6: Grimnir', g.has(82))
    yield from goto(g, 'southwest', 71)
    yield from goto(g, 'north', 80)
    stage('quest 7: Valhalla reached', g.h == 80)
    print('FINAL items', g.items(), 'h', g.h)
    return

STAGES = [stage1, stage2, stage3, stage4, stage5, stage6, stage7]
def main(g):
    start = int(os.environ.get('START', '1'))
    for i, st in enumerate(STAGES, 1):
        if i < start: continue
        yield from st(g)
        yield ('#save', 'work/ckpt_after_stage%d.pkl' % i)
        if STOP == 'stage%d' % i: return
