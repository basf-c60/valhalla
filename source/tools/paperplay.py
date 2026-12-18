"""Replay the printed walkthrough as a pure path through the game's data (no simulator):
every move is checked against the exits, special-location conditions and ringways in m$ and s$.
Characters named in 'summon' are taken to be present until the next move; an item given to a
character is out of the player's pockets until 'retrieve'."""
import sys, os
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import vars as V
mem = bytes(16384) + open(os.path.join(ROOT, 'work/mem.bin'), 'rb').read()
r = V.parse(mem); m = r['m$'][2]; s = r['s$'][2]; d = r['d$'][2]
def word(n):
    b = d + (n - 1) * 11; return bytes(mem[b+1:b+1+mem[b]]).decode('latin1')
CODE = {w: n for n in range(1, 100) for w in [word(n)] if w}
DIRS = {'N': 9, 'NE': 10, 'E': 1, 'SE': -8, 'S': -9, 'SW': -10, 'W': -1, 'NW': 8}
IDX = {'N': 0, 'NE': 1, 'E': 2, 'SE': 3, 'S': 4, 'SW': 5, 'W': 6, 'NW': 7}
ITEM = {'key': 80, 'sword': 67, 'ring': 85, 'food': 96, 'wine': 70, 'ofnir': 79, 'drapnir': 78, 'skornir': 72, 'skalir': 69,
        'felstrong': 64, 'grimnir': 82, 'shield': 65, 'helmet': 83, 'axe': 63}
CHAR = {'boldir': 5, 'thor': 4, 'odin': 3, 'hel': 10, 'krank': 31, 'loki': 2, 'saga': 6, 'tyr': 26}
def rec(h): return mem[m + (h-1)*18: m + h*18]
def special(h):
    t = rec(h)[0]
    if t <= 128: return None
    return mem[s + (t-129)*9: s + (t-128)*9]
class P:
    def __init__(self):
        self.h = 71; self.inv = set(); self.present = set(); self.out = {}; self.ok = True; self.n = 0
    def fail(self, msg):
        self.ok = False; print('   !! step %d, at %d: %s' % (self.n, self.h, msg))
    def move(self, dname):
        h = self.h; rc = rec(h); sp = special(h)
        k = IDX[dname]
        plain = (rc[1] >> (7 - k)) & 1
        nx = h + DIRS[dname]
        if not (1 <= nx <= 81): return self.fail('no such location')
        if plain: self.h = nx; self.present = set(); return
        if sp is None or not (sp[4] >> (7 - k)) & 1:
            return self.fail('no exit %s' % dname)
        o1, o2 = sp[2], sp[3]
        if o1:
            if o1 > 39 and o1 not in self.inv: return self.fail('needs %s' % word(o1))
            if 0 < o1 <= 39 and o1 not in self.present: return self.fail("needs %s's help" % word(o1))
        if o2:
            if o2 > 39 and o2 in self.inv: return self.fail('must not carry %s' % word(o2))
            if 0 < o2 <= 39 and o2 in self.present: return self.fail('%s must not be present' % word(o2))
        self.h = nx; self.present = set()
    def jump(self):
        if ITEM['ring'] not in self.inv: return self.fail('jump without a ring')
        w = rec(self.h)[2]
        if not w: return self.fail('no ringway here')
        self.h = w; self.present = set()
def run(steps, title):
    p = P(); print(title)
    for st in steps:
        p.n += 1
        a = st.split()
        if a[0] == 'go': p.move(a[1])
        elif a[0] == 'jump': p.jump()
        elif a[0] == 'summon': p.present.add(CHAR[a[1]])
        elif a[0] == 'get': p.inv.add(ITEM[a[1]])
        elif a[0] == 'drop' or a[0] == 'lose':
            for x in a[1:]: p.inv.discard(ITEM[x])
        elif a[0] == 'give':       # give item to a character (character stays in play)
            for x in a[1:]: p.inv.discard(ITEM[x])
        elif a[0] == 'note': pass
    print('  ended at', p.h, 'carrying', sorted(word(c) for c in p.inv), 'OK' if p.ok else 'with failures')
    return p
if __name__ == '__main__':
    import json
    steps = [l.strip() for l in open(sys.argv[1]) if l.strip() and not l.startswith('#')]
    run(steps, sys.argv[1])
