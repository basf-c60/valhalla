"""For each character LO..HI: predict from the game's own formula whether the character can ever take an order
(f - charisma/2 of the player > 2 means never), then ask up to TRIES times, alternating with a decoy character
so that the same-character rule does not apply. Output: predicted never / observed refusals."""
import os
LO = int(os.environ.get('LO', '2')); HI = int(os.environ.get('HI', '37')); TRIES = int(os.environ.get('TRIES', '6'))
def name(g, n):
    b = g.vars()['d$'][2] + (n - 1) * 11
    return bytes(g.mem[b + 1:b + 1 + g.mem[b]]).decode('latin1').lower()
DIRS = ['east', 'southeast', 'south', 'southwest', 'northeast', 'north']
def strategy(g):
    yield ('#freeze',)
    yield ('#quiet',)
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield 'go east'
    co = g.num('co')
    for n in range(LO, HI + 1):
        dec = 4 if n != 4 else 3
        pa = g.c(1, 17) >> 4; ch = g.c(1, 17) & 15; pn = g.c(n, 17) >> 4
        f = abs(pa - pn) / co
        never = f - ch / 2 > 2
        ref = acc = unk = 0
        for t in range(TRIES):
            d = DIRS[t % len(DIRS)]
            yield ('#quiet', n, dec)
            yield ('#setc', n, 13, g.h); yield ('#setc', dec, 13, g.h); yield ('#setc', 1, 20, 170)
            yield '%s go %s' % (name(g, n), d)
            tx = g.new_text
            print('  try', t, name(g, n), d, repr(tx[:90]), flush=True)
            if 'refuses' in tx: ref += 1
            elif 'You ask' in tx: acc += 1; break
            else: unk += 1
            yield ('#quiet', n, dec)
            yield ('#setc', n, 13, g.h); yield ('#setc', dec, 13, g.h); yield ('#setc', 1, 20, 170)
            yield '%s go %s' % (name(g, dec), d)
        print('F8 char', n, name(g, n), 'align', pn, 'f', round(f, 2), 'predicted-never', never, 'refused', ref, 'accepted', acc, 'unclear', unk, flush=True)
