"""AWAY: do characters that are not at the player's location do anything? The player arrives with a real move (40 -> 39) at
an empty location, with the program unchanged, and presses no key for TOTAL frames. The record of every character (location,
strength, objects carried) is compared before and after, and the characters whose record changed are compared with the
characters named in the text that appeared on the screen. Prints 'CHANGED' and 'UNSEEN' lists."""
import os, re
from strategies._common import names
TOTAL = int(os.environ.get('TOTAL', '40000')); STEP = int(os.environ.get('STEP', '100'))
def rec(g, n): return (g.loc(n), g.c(n, 20), tuple(g.items(n)))
def strategy(g):
    nm = names(g); by = {v: k for k, v in nm.items() if k < 40}
    yield ('#setvar', 'h', 40); yield ('#setc', 1, 13, 40)
    for n in range(2, 40):
        if g.loc(n) == 39 or g.loc(n) == 40: yield ('#setc', n, 13, 81)
    yield ('#setc', 1, 20, 175)
    yield 'go west'
    before = {n: rec(g, n) for n in range(2, 40)}
    print('AT', g.h, 'present', [nm[n] for n in range(2, 40) if g.loc(n) == g.h], flush=True)
    seen = set(); k = 0; text = []
    while k < TOTAL:
        yield ('#setc', 1, 20, 175)
        yield ('#run', STEP); k += STEP
        t = g.new_text
        if t:
            text.append(t)
            for w in re.findall(r'[A-Z][a-z]+', t):
                if w in by: seen.add(by[w])
    yield ('#run', 1)
    after = {n: rec(g, n) for n in range(2, 40)}
    changed = [n for n in range(2, 40) if before[n] != after[n]]
    print('CHANGED', [nm[n] for n in changed], flush=True)
    print('NAMED IN TEXT', sorted(nm[n] for n in seen), flush=True)
    print('UNSEEN', [nm[n] for n in changed if n not in seen], flush=True)
    print('UNCHANGED', 38 - len(changed), 'of 38; text:', ' '.join(text)[:400], flush=True)
