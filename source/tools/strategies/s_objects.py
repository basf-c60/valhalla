"""OBJECTS: experiments behind the Objects page. EXP picks one:

start  - at the first prompt, print every object in every location record and every character's slots (run with
         several seeds and compare: the startup code does not place anything)
rings  - "jump" without a ring, with a ring, twice from the same place, from the place it lands, and a request to
         another character who holds a ring ("thor jump"); prints where everyone ended up and who holds the rings
slots  - try to pick up a second weapon, shield or helmet (an axe while holding Felstrong and so on)
use    - eat food, drink wine, throw a fireball, throw lightning and throw an axe at another character; prints the
         count of each object in the whole game before and after, and the reserve fo
trade  - buy, sell and give a second weapon (Thor holds Felstrong or an axe; the player holds the other)
refuse - give, sell and buy a jewel when the receiver has no free slot or is too weak to carry it
fightdeath - the player is killed by Thor: the carried jewel is scattered and food regrows where the player returns
more   - the regrowth when the player arrives by jumping and after dying of hunger
grow   - set the reserve fo to 50 and walk into one location after another; prints the floor before and after each
         arrival and fo, until well after fo is back above 100

Nobody acts on their own (line 4020 starts with RETURN) and nobody comes or goes (line 5512 starts with RETURN)."""
import os
from collections import Counter
from strategies._common import names
from strategies.s_mapwalk import DIRS

EXP = os.environ.get('EXP', 'start')


def census(g):
    v = g.vars(); m = v['m$'][2]; c = v['c$'][2]
    cnt = Counter()
    for h in range(1, 82):
        r = g.mem[m + (h - 1) * 18: m + h * 18]
        for k in range(5, 17, 2):
            if r[k]: cnt[r[k]] += 1
    for n in range(1, 40):
        for k in range(12):
            t = g.mem[c + (n - 1) * 20 + k]
            if t: cnt[t] += 1
    return cnt


def floor(g, h):
    m = g.vars()['m$'][2]
    r = g.mem[m + (h - 1) * 18: m + h * 18]
    return [(r[k], r[k + 1]) for k in range(5, 17, 2)]


def set_floor(g, h, items):
    m = g.vars()['m$'][2]
    for i in range(6):
        t, x = items[i] if i < len(items) else (0, 0)
        g.mem[m + (h - 1) * 18 + 5 + 2 * i] = t; g.mem[m + (h - 1) * 18 + 6 + 2 * i] = x


def arrive(g, h, keep=(), avoid=None):
    """Walk into h from its first neighbour, with the characters in keep waiting there and everybody else parked."""
    dn, a = next((dn, h - dd) for dn, dd in DIRS if 1 <= h - dd <= 81 and h - dd != avoid)
    park = next(p for p in (81, 1, 2) if p not in (h, a))
    v = g.vars(); c = v['c$'][2]; pv = v['p$'][2]
    for n in range(2, 40):
        g.mem[c + (n - 1) * 20 + 12] = h if n in keep else park
        g.mem[pv + (n - 1) * 3 + 2] = 0
    for k in range(1, 13): g.set_c(1, k, 0)
    g.mem[pv + 1] = 0
    g.set_c(1, 20, 175)
    yield ('#setvar', 'h', a); yield ('#setvar', 'ph', a); yield ('#setc', 1, 13, a)
    ca = g.vars()['c()'][2]
    for k in range(8): g.mem[ca + 5 * k: ca + 5 * k + 5] = bytes([0, 0, 1, 0, 0])
    yield 'go ' + dn


def give(g, n, k, t):
    """Put object t in slot k of character n, and add its weight to the weight the character carries (p$(n,2))."""
    pv = g.vars()['p$'][2]
    g.set_c(n, k, t)
    g.mem[pv + (n - 1) * 3 + 1] += g.mem[pv + (t - 1) * 3 + 1]


def last(g, n=110):
    return ' '.join(g.new_text.split())[-n:]


def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    if EXP == 'start':
        v = g.vars(); m = v['m$'][2]
        for h in range(1, 82):
            print('LOC', h, [t for t, x in floor(g, h) if t], flush=True)
        for n in range(1, 40):
            print('CHR', n, g.items(n), 'at', g.loc(n), flush=True)
        return
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    if EXP == 'rings':
        thor = code['thor']
        yield from arrive(g, 40)
        yield 'jump'
        print('NORING at 40 ->', g.h, '|', last(g), flush=True)
        give(g, 1, 4, 85); g.set_c(1, 20, 175)
        yield 'jump'
        print('RING at 40 ->', g.h, 'ring kept:', g.has(85), '|', last(g), flush=True)
        here = g.h; g.set_c(1, 20, 175)
        yield 'jump'
        print('RING again from', here, '->', g.h, 'ring kept:', g.has(85), '|', last(g), flush=True)
        for rep in range(2):
            yield from arrive(g, 40)
            give(g, 1, 7 + rep, 85); g.set_c(1, 20, 175)
            yield 'jump'
            print('RING at 40, repeat', rep + 1, 'slot', 7 + rep, '->', g.h, 'ring kept:', g.has(85), '|', last(g), flush=True)
        # another character with a ring
        ck = f'/tmp/objrings_{os.getpid()}.pkl'
        yield from arrive(g, 40, keep=(thor,))
        give(g, thor, 12, 85); g.set_c(thor, 20, 200)
        yield ('#save', ck)
        for tr in range(12):
            yield ('#load', ck, 1000 + 977 * tr)
            yield 'thor jump'
            print('THOR try', tr + 1, 'thor at', g.loc(thor), 'player at', g.h, 'thor has ring:', g.has(85, thor), '|', last(g), flush=True)
            if g.loc(thor) != 40: break
        # another character without a ring
        yield ('#load', ck, 5)
        g.set_c(thor, 12, 0)
        for tr in range(6):
            yield 'thor jump'
            print('THOR NORING try', tr + 1, 'thor at', g.loc(thor), '|', last(g), flush=True)
            yield 'odin go east'
        return
    if EXP == 'slots':
        cases = [('axe', 63, 1, 'felstrong', 64), ('felstrong', 64, 1, 'axe', 63), ('sword', 67, 1, 'skalir', 69),
                 ('shield', 65, 2, 'skornir', 72), ('helmet', 83, 3, 'grimnir', 82), ('axe', 63, 1, 'sword', 67)]
        for i, (held, hc, slot, want, wc) in enumerate(cases):
            h = 52 + i
            set_floor(g, h, [(wc, 20)])
            yield from arrive(g, h)
            give(g, 1, slot, hc)
            yield 'get ' + want
            print('SLOTS holding', held, 'get', want, '| slots 1-12:', [nm[t] for t in g.items()], '|', last(g), flush=True)
        # an empty weapon slot: the second weapon is taken
        set_floor(g, 60, [(64, 20)])
        yield from arrive(g, 60)
        give(g, 1, 4, 63)
        yield 'get felstrong'
        print('SLOTS axe in slot 4 (poked), get felstrong | slots:', [g.c(1, k) for k in range(1, 13)], '|', last(g), flush=True)
        return
    if EXP == 'use':
        # eat and drink from the pocket, then throw at a chest (no fight back), then a fireball at Thor (he fights back)
        thor = code['thor']
        set_floor(g, 52, [(68, 24)])
        yield from arrive(g, 52)
        for k, t in zip(range(4, 12), (96, 70, 87, 66, 63, 77)):
            give(g, 1, k, t)
        for cmd, t in (('eat food', 96), ('drink wine', 70), ('throw fireball at chest', 87), ('throw lightning at chest', 66),
                       ('throw axe at chest', 63), ('throw rock at chest', 77)):
            before = census(g); fo = g.num('fo'); fl = floor(g, 52)
            g.set_c(1, 20, 150)
            yield cmd
            reply = last(g, 90)
            yield 'l'
            after = census(g)
            print('USE', repr(cmd), 'count of', nm[t], before[t], '->', after[t], '| all objects', sum(before.values()), '->',
                  sum(after.values()), '| fo', fo, '->', g.num('fo'), '| floor of 52', [nm[x] for x, _ in fl if x], '->',
                  [nm[x] for x, _ in floor(g, 52) if x], '| carried', [nm[x] for x in g.items()], '|', reply, flush=True)
        set_floor(g, 53, [])
        yield from arrive(g, 53, keep=(thor,))
        give(g, 1, 4, 87); g.set_c(1, 20, 250)
        before = census(g)
        yield 'throw fireball at thor'
        reply = last(g, 160)
        after = census(g)
        print('USE throw fireball at thor | fireballs', before[87], '->', after[87], '| floor of 53', [nm[x] for x, _ in floor(g, 53) if x], '|', reply, flush=True)
        return
    if EXP == 'slot9':
        # FN a (line 46) looks at slots 1 to 8 only: an object in slots 9 to 12 cannot be used by jump, open, eat and so on
        yield from arrive(g, 40)
        for k in range(4, 9): give(g, 1, k, 77)
        give(g, 1, 9, 85); g.set_c(1, 20, 175)
        yield 'jump'
        print('SLOT9 ring in slot 9 (slots 4-8 full) ->', g.h, '| slots', [nm[t] for t in g.items()], '|', last(g), flush=True)
        g.set_c(1, 20, 175)
        yield 'drop rock'
        g.set_c(1, 20, 175)
        yield 'jump'
        print('SLOT9 after dropping a rock (ring still in slot 9) ->', g.h, '|', last(g), flush=True)
        g.set_c(1, 20, 175)
        yield 'drop ring'
        g.set_c(1, 20, 175)
        yield 'get ring'
        print('SLOT9 ring dropped and picked up again: slots', [g.c(1, k) for k in range(1, 13)], '|', last(g), flush=True)
        g.set_c(1, 20, 175)
        yield 'jump'
        print('SLOT9 jump with the ring in slot', [g.c(1, k) for k in range(1, 13)].index(85) + 1 if g.has(85) else None, '->', g.h, '|', last(g), flush=True)
        # the key: a shut chest at 51 (the ring is in it)
        yield from arrive(g, 51)
        for k in range(4, 9): give(g, 1, k, 77)
        give(g, 1, 10, 80); g.set_c(1, 20, 255)
        yield 'open chest'
        print('SLOT9 key in slot 10 -> open chest |', last(g), flush=True)
        g.set_c(1, 20, 255)
        yield 'drop rock'
        g.set_c(1, 20, 255)
        yield 'drop key'
        yield 'get key'
        g.set_c(1, 20, 255)
        yield 'open chest'
        print('SLOT9 key now in slot', [g.c(1, k) for k in range(1, 13)].index(80) + 1 if g.has(80) else None, '-> open chest |', last(g), flush=True)
        # food in slot 11 with no food on the floor
        set_floor(g, 52, [])
        yield from arrive(g, 52)
        for k in range(4, 9): give(g, 1, k, 77)
        give(g, 1, 11, 96); g.set_c(1, 20, 100)
        yield 'eat food'
        print('SLOT9 food in slot 11, none on the floor -> eat food |', last(g), '| strength', g.strength, 'food still carried', g.has(96), flush=True)
        yield 'drop food'
        print('SLOT9 drop food (bget looks at slots 4 to 12) |', last(g), '| floor', [nm[t] for t, x in floor(g, 52) if t], flush=True)
        return
    if EXP == 'throw':
        # where a thrown object goes; and whether it is lost when the throw is refused
        set_floor(g, 52, [(68, 16)])
        yield from arrive(g, 52)
        give(g, 1, 1, 63); give(g, 1, 4, 77); give(g, 1, 5, 77); give(g, 1, 6, 77); give(g, 1, 7, 77); g.set_c(1, 20, 175)
        def show(tag, ob):
            c = census(g)
            print('THROW', tag, '| player at', g.c(1, 14), '| floor', [(nm[t], x) for t, x in floor(g, 52) if t], '| carried',
                  [nm[t] for t in g.items()], '| count of', nm[ob], c[ob], '| all', sum(c.values()), '|', last(g, 100), flush=True)
        show('start', 63)
        yield 'throw axe at chest'
        show('after "throw axe at chest"', 63)
        g.set_c(1, 20, 175)
        yield 'drop rock'
        show('after "drop rock"', 77)
        g.set_c(1, 20, 175)
        yield 'throw rock at rock'
        show('after "throw rock at rock"', 77)
        g.set_c(1, 20, 175)
        yield 'throw rock at sword'
        show('after "throw rock at sword" (no sword here)', 77)
        g.set_c(1, 20, 175)
        yield 'throw rock at odin'
        show('after "throw rock at odin" (Odin is elsewhere)', 77)
        return
    if EXP == 'trade':
        thor = code['thor']
        pv = g.vars()['p$'][2]
        def money(n): return g.c(n, 15) * 256 + g.c(n, 16)
        def setmoney(n, m): g.set_c(n, 15, m // 256); g.set_c(n, 16, m % 256)
        def state(tag, reply):
            print('TRADE', tag, '| player', [nm[t] for t in g.items()], money(1), 'crowns | thor', [nm[t] for t in g.items(thor)],
                  money(thor), 'crowns |', reply, flush=True)
        ck = f'/tmp/objtrade_{os.getpid()}.pkl'
        set_floor(g, 52, [])
        yield from arrive(g, 52, keep=(thor,))
        old = g.c(thor, 1)
        g.mem[pv + (thor - 1) * 3 + 1] += g.mem[pv + 63 * 3 + 1] - g.mem[pv + (old - 1) * 3 + 1]   # weight: Felstrong for his axe
        g.set_c(thor, 1, 64); g.set_c(thor, 20, 255)
        give(g, 1, 1, 63); setmoney(1, 400); g.set_c(1, 20, 175)
        yield ('#save', ck)
        state('start', '')
        cases = [('buy felstrong from thor for 300 crowns', 'buy Felstrong, holding an axe'),
                 ('give axe to thor', 'give the axe to Thor, who holds Felstrong'),
                 ('sell axe to thor', 'sell the axe to Thor, who holds Felstrong')]
        for cmd, tag in cases:
            for tr in range(8):
                yield ('#load', ck, 3000 + 1231 * tr)
                yield cmd
                reply = last(g, 200)
                if 'refuses' not in reply: break
            state(f'{tag} (try {tr + 1}): "{cmd}"', reply)
        # control: Thor with an empty weapon slot takes the axe
        for cmd, tag in (('give axe to thor', 'control: give the axe to Thor, whose weapon slot is empty'),
                         ('sell axe to thor', 'control: sell the axe to Thor, whose weapon slot is empty')):
            for tr in range(8):
                yield ('#load', ck, 7000 + 977 * tr)
                g.mem[pv + (thor - 1) * 3 + 1] -= g.mem[pv + 63 * 3 + 1]
                g.set_c(thor, 1, 0)
                yield cmd
                reply = last(g, 200)
                if 'refuses' not in reply: break
            state(f'{tag} (try {tr + 1}): "{cmd}"', reply)
        # buying when the player's weapon slot is empty, as a control
        for tr in range(4):
            yield ('#load', ck, 9000 + 311 * tr)
            g.set_c(1, 1, 0); g.mem[pv + 1] -= g.mem[pv + 62 * 3 + 1]
            yield 'buy felstrong from thor for 300 crowns'
            reply = last(g, 200)
            if 'refuses' not in reply: break
        state(f'control: buy Felstrong with an empty weapon slot (try {tr + 1})', reply)
        return
    if EXP == 'refuse':
        # trades where the receiver cannot take the object: no free slot (line 3120) or too heavy (line 3110)
        thor = code['thor']; rock = code['jewel']; food = code['food']
        pv = g.vars()['p$'][2]
        def money(n): return g.c(n, 15) * 256 + g.c(n, 16)
        def setmoney(n, m): g.set_c(n, 15, m // 256); g.set_c(n, 16, m % 256)
        def weight(n): return g.mem[pv + (n - 1) * 3 + 1]
        def state(tag, reply):
            print('REFUSE', tag, '| player', [nm[t] for t in g.items()], money(1), 'crowns, carries', weight(1), 'strength', g.c(1, 20),
                  '| thor', [nm[t] for t in g.items(thor)], money(thor), 'crowns, carries', weight(thor), 'strength', g.c(thor, 20),
                  '|', reply, flush=True)
        ck = f'/tmp/objrefuse_{os.getpid()}.pkl'
        set_floor(g, 52, [])
        yield from arrive(g, 52, keep=(thor,))
        g.set_c(thor, 20, 255); setmoney(thor, 150); setmoney(1, 400); g.set_c(1, 20, 175)
        yield ('#save', ck)
        state('start', '')
        cases = [('give', 'give jewel to thor', 'player'), ('sell', 'sell jewel to thor', 'player'),
                 ('buy', 'buy jewel from thor for 60 crowns', 'thor')]
        for kind, cmd, holder in cases:
            receiver = 1 if holder == 'thor' else thor
            for cond in ('control', 'full', 'heavy'):
                for tr in range(8):
                    yield ('#load', ck, 3000 + 1231 * tr)
                    give(g, 1 if holder == 'player' else thor, 4 if holder == 'player' else 12, rock)
                    if holder == 'thor' and cond == 'full':
                        for k in range(4, 13): g.set_c(1, k, food)
                    if cond == 'full' and holder == 'player':
                        g.set_c(thor, 12, food)
                    if cond == 'heavy':
                        if receiver == 1: g.mem[pv + 1] = 100
                        g.set_c(receiver, 20, weight(receiver) + 1 if receiver != 1 else 100)
                    if tr == 0: state(f'{kind}, {cond}: set up', '')
                    yield cmd
                    reply = last(g, 200)
                    if 'refuses' not in reply: break
                state(f'{kind}, {cond} (try {tr + 1}): "{cmd}"', reply)
        return
    if EXP == 'fightdeath':
        # the player is killed in a fight with Thor (line 1376 sends the loser to line 5615): the carried jewel is scattered, and the
        # player comes back at 21, 30 or 39; is food laid on the floor there when the reserve fo is below 100?
        thor = code['thor']; jewel = code['jewel']; pv = g.vars()['p$'][2]
        for i, h in enumerate((52, 53, 54, 61, 62, 63, 64, 55)):
            for tr in range(6):
                yield from arrive(g, h, keep=(thor,))
                for d in (21, 30, 39): set_floor(g, d, [])
                g.set_c(thor, 20, 255); g.set_c(thor, 1, 64)
                g.set_c(1, 20, 60)
                give(g, 1, 4, jewel)
                yield ('#setvar', 'fo', 50)
                before = census(g)[jewel]
                yield 'attack thor'
                reply = last(g, 160)
                if 'kills' in reply or 'die' in reply: break
            held = [nm[t] for t in g.items()]
            print('FIGHTDEATH at', h, f'(try {tr + 1}) -> player at', g.h, 'strength', g.c(1, 20), 'holds', held, '| jewels in the game', before, '->',
                  census(g)[jewel], '| new on floor', [nm[t] for t, x in floor(g, g.h) if t], 'fo 50 ->', g.num('fo'), '|', reply, flush=True)
        return
    if EXP == 'more':
        # regrowth after a jump
        jumps = [h for h in range(1, 82) if g.mem[g.vars()['m$'][2] + (h - 1) * 18 + 2] not in (0, 80)][:10]
        m = g.vars()['m$'][2]
        for h in jumps:
            dest = g.mem[m + (h - 1) * 18 + 2]
            set_floor(g, dest, [])
            yield from arrive(g, h)
            give(g, 1, 4, 85); g.set_c(1, 20, 175)
            yield ('#setvar', 'fo', 50)
            yield 'jump'
            print('MORE jump from', h, 'to', g.h, '(ringway', dest, ') new', [nm[t] for t, x in floor(g, g.h) if t and t != 85],
                  'fo 50 ->', g.num('fo'), '|', last(g, 60), flush=True)
    if EXP in ('more', 'death'):
        # regrowth after dying of hunger: "drop rock" costs 5, and the player dies at the start of the next ordinary command (line 8402)
        for i, h in enumerate((52, 53, 54, 61, 62, 63, 64, 55)):
            yield from arrive(g, h)
            for d in (21, 30, 39): set_floor(g, d, [])
            yield ('#setvar', 'fo', 50)
            give(g, 1, 4, 77); give(g, 1, 5, 77); g.set_c(1, 20, 3)
            yield 'drop rock'
            yield 'drop rock'
            yield 'l'
            print('MORE death at', h, '-> player at', g.h, 'new', [nm[t] for t, x in floor(g, g.h) if t], 'fo 50 ->', g.num('fo'),
                  '|', last(g, 80), flush=True)
        return
    if EXP == 'regrow':
        # the same location entered again with the same empty floor and fo below 100: is the new food and wine the same?
        for h in (3, 5, 9, 15, 18, 27, 33, 47):
            for which in range(3):
                yield ('#setvar', 'fo', 50)
                set_floor(g, h, [])
                yield from arrive(g, h)
                print('REGROW', h, 'visit', which + 1, [(nm[t], x) for t, x in floor(g, h) if t], 'fo ->', g.num('fo'), flush=True)
        return
    if EXP == 'grow':
        yield ('#setvar', 'fo', 50)
        order = [h for h in range(1, 82) if h not in (80,)]
        for h in order[:60]:
            before = floor(g, h); fo = g.num('fo')
            yield from arrive(g, h)
            after = floor(g, h)
            new = [nm[t] for (t0, _), (t, _) in zip(before, after) if not t0 and t]
            print('GROW', h, 'empty before', sum(1 for t, _ in before if not t), 'new', new, 'fo', fo, '->', g.num('fo'), flush=True)
        return
