"""The 39 characters as the game stores them, read from the memory image work/mem.bin.

c$ (BASIC array, 39 records of 20 bytes, data at 48171):
    bytes 1-3   equipment slots: weapon, shield, helmet     (line 3112 puts each object in its slot)
    bytes 4-12  other objects carried
    byte 13     location (1-81), byte 14 position along the ground (0-31)
    bytes 15-16 money (high byte, low byte)
    byte 17     alignment (high nibble) and charisma (low nibble)
    byte 18     strength cap (high nibble) and bravery (low nibble)
    byte 19     brains (high nibble) and the 'following value' (low nibble)
    byte 20     strength now
p$ (BASIC array, 100 records of 3 bytes, data at 47863): kind code, weight carried, home location.
Graphics record (59562, five bytes): number, body type and facing, two sprite numbers, speed bits.
"""
import os
import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
mem = bytes(16384) + open(os.path.join(ROOT, 'work/mem.bin'), 'rb').read()
C, P, G, D = 48171, 47863, 59562, 45024 + 8

BODY = {0: 'tall figure', 1: 'small figure', 2: 'dragon', 3: 'broad figure', 4: 'four-legged animal', 5: 'snake', 6: 'bird'}
SLOT = {1: 'weapon', 2: 'shield', 3: 'helmet'}


def word(code):
    base = D + (code - 1) * 11
    return ''.join(chr(c) for c in mem[base + 1:base + 1 + mem[base]])


def region(h):
    """Hell, Midgard or Asgard, as line 3915 works it out."""
    if h <= 45:
        return 'Hell'
    return 'Asgard' if (h - 1) % 9 > 4 else 'Midgard'


def card_alignment(nib):
    """Rating (1 to 5) and side on the inlay card: 1 to 7 are bad, 8 to 15 good."""
    if nib <= 7:
        return 'bad', {1: 5, 2: 4, 3: 3, 4: 3, 5: 2, 6: 2, 7: 1}.get(nib, 5)
    return 'good', {8: 1, 9: 1, 10: 2, 11: 2, 12: 3, 13: 3, 14: 4, 15: 5}[nib]


def characters():
    out = []
    for n in range(1, 40):
        r = [mem[C + (n - 1) * 20 + k] for k in range(20)]
        q = [mem[P + (n - 1) * 3 + k] for k in range(3)]
        g = mem[G + (n - 1) * 5: G + n * 5]
        assert g[0] == n
        side, rating = card_alignment(r[16] >> 4)
        out.append({
            'n': n, 'name': word(n) if n > 1 else 'you', 'body': g[1] >> 1, 'facing': g[1] & 1, 'speed': g[4] >> 6,
            'align': r[16] >> 4, 'side': side, 'align_rating': rating, 'charisma': r[16] & 15,
            'str_nib': r[17] >> 4, 'cap': (r[17] >> 4) * 16 + 15, 'bravery': r[17] & 15,
            'brains': r[18] >> 4, 'follow': r[18] & 15, 'strength': r[19], 'loc': r[12], 'x': r[13],
            'money': r[14] * 256 + r[15], 'items': [(k + 1, word(c)) for k, c in enumerate(r[:12]) if c],
            'kind': q[0], 'weight': q[1], 'home': q[2],
        })
    return out


# ---- exact chances over the 65,536 seeds of the ROM's random number generator ------------------------------------
def _rnd_arrays(tries=10):
    """For every seed (the frame counter that RANDOMIZE copies into SEED at the start of line 8100) the two numbers that
    each try draws: RND for the choice of character (line 4010: FN r(lc-1)+1, that is 2 to 39) and RND for the test
    p > RND*8. The ROM generator is seed -> (seed+1)*75 mod 65537 - 1, and RND = seed/65536."""
    s = np.arange(65536, dtype=np.int64)
    pick, test = [], []
    for _ in range(tries):
        s = ((s + 1) * 75) % 65537 - 1
        pick.append(np.floor(s / 65536 * 38).astype(np.int64) + 2)
        s = ((s + 1) * 75) % 65537 - 1
        test.append(s / 65536)
    return np.array(pick), np.array(test)


_ARR = None


def per_pass(character, home=False, tries=10):
    """Chance that the character is chosen and passes the test in at least one of the ten tries of one pass of line 8100,
    over all seeds. With home=True the test on the following value is skipped (line 4010: OR p=h)."""
    global _ARR
    if _ARR is None:
        _ARR = _rnd_arrays(tries)
    pick, test = _ARR
    hit = np.zeros(65536, dtype=bool)
    for k in range(pick.shape[0]):
        ok = pick[k] == character['n']
        if not home:
            ok &= character['follow'] > test[k] * 8
        hit |= ok
    return hit.mean()


def friend_class(c, player_align=15):
    """'friend' (f below 5), 'enemy' (f above 11) or 'neutral', with f = |alignment - the player's alignment|."""
    f = abs(c['align'] - player_align)
    return ('friend' if f < 5 else 'enemy' if f > 11 else 'neutral'), f


if __name__ == '__main__':
    for c in characters():
        cl, f = friend_class(c)
        print(c['n'], c['name'], BODY[c['body']], c['align'], c['charisma'], c['cap'], c['bravery'], c['brains'], c['follow'], c['loc'],
              c['home'], c['money'], cl, f, '%.3f' % per_pass(c) if cl != 'neutral' else '-', '%.3f' % per_pass(c, True))
