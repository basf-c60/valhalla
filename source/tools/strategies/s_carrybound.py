"""CARRYBOUND: the carrying limit of line 3110 at its exact boundary, for the player and for characters asked to pick up.

Line 3110 refuses an object t when FN w(t)+FN w(n) > FN k(n): its weight plus the weight already carried (p$(n,2)) is more than
the strength. For each subject (the player, or a character the player asks: "thor get rock") and each object, the object is
put on the floor of location 39 (the first object place of its m$ record), the subject is put there, the player walks in from
a neighbouring location with a plain exit (the array c() of exits is set for it first), and the subject's strength is set to the weight carried plus the object's weight plus 5, 4 or 0. Line 5455 takes 5 from the
strength of whoever acts (the subroutine at line 3375) before the verb is carried out, so the test of line 3110 sees the
strength less 5: the object should be taken with 5 and refused with 4 and with 0.
Nobody else is present, nobody acts (line 4020 starts with RETURN) and nobody comes or goes (line 5512 starts with RETURN).
The variable la is cleared before every request (see the bug about asking twice). A request that the character refuses is
asked again, up to five times. The script prints whether the object ended up with the subject and the carried weight before
and after. Environment: SUBJECTS, OBJECTS."""
import os
from strategies._common import names
SUBJECTS = [int(x) for x in os.environ.get('SUBJECTS', '1,4,3,5').split(',')]
OBJECTS = [int(x) for x in os.environ.get('OBJECTS', '77,78,85,96').split(',')]
DIRS = [('north', 9), ('northeast', 10), ('east', 1), ('southeast', -8), ('south', -9), ('southwest', -10), ('west', -1), ('northwest', 8)]
B = 39


def strategy(g):
    nm = names(g)
    m = g.vars()['m$'][2]
    A, DIR = next((a, dn) for a in range(1, 81) for k, (dn, dd) in enumerate(DIRS)
                  if a + dd == B and (g.mem[m + (a - 1) * 18 + 1] >> (7 - k)) & 1)
    print('ENTER', B, 'from', A, 'going', DIR, flush=True)
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    for n in SUBJECTS:
        for t in OBJECTS:
            for extra in (5, 4, 0):
                yield ('#quiet', *([n] if n > 1 else []))
                for k in range(1, 13):
                    if g.c(n, k) == t: yield ('#setc', n, k, 0)
                m = g.vars()['m$'][2]                    # read again each time: the arrays move when strings change length
                # the object on the floor of B, in the first place
                g.mem[m + (B - 1) * 18 + 5] = t; g.mem[m + (B - 1) * 18 + 6] = 20
                for h_ in range(1, 82):                  # and nowhere else on a floor
                    for j in range(6):
                        if h_ != B and g.mem[m + (h_ - 1) * 18 + 5 + 2 * j] == t: g.mem[m + (h_ - 1) * 18 + 5 + 2 * j] = 0
                if n > 1: yield ('#setc', n, 13, B)
                yield ('#setvar', 'h', A); yield ('#setc', 1, 13, A); yield ('#setc', 1, 20, 175)
                m = g.vars()['m$'][2]; ca = g.vars()['c()'][2]; bits = g.mem[m + (A - 1) * 18 + 1]
                for k in range(8): g.mem[ca + 5 * k: ca + 5 * k + 5] = bytes([0, 0, (bits >> (7 - k)) & 1, 0, 0])
                yield 'go ' + DIR
                if g.h != B: print('MOVE FAILED', g.h, repr(g.new_text[-120:]), flush=True)
                pv = g.vars()['p$'][2]
                carried = g.mem[pv + (n - 1) * 3 + 1]; w = g.mem[pv + (t - 1) * 3 + 1]
                strength = carried + w + extra
                word = nm[t].lower()
                for attempt in range(5):
                    yield ('#setc', n, 20, strength)
                    if n > 1: yield ('#setc', 1, 20, 175)
                    yield ('#setvar', 'la', 0)
                    yield (f'get {word}' if n == 1 else f'{nm[n].lower()} get {word}')
                    txt = g.new_text
                    if 'refuses' not in txt: break
                got = t in [g.c(n, k) for k in range(1, 13)]
                pv = g.vars()['p$'][2]; after = g.mem[pv + (n - 1) * 3 + 1]
                print('CARRY', nm[n], 'object', nm[t], 'weight', w, 'carried', carried, 'strength', strength,
                      'expected', 'taken' if extra == 5 else 'refused', 'result', 'taken' if got else 'refused',
                      'carried after', after, 'strength after', g.c(n, 20), '|', txt.strip()[-90:], flush=True)
