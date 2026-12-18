"""STEP: what the first byte of the p$ record does in a fight (line 1360).

The player and one other character (TARGET) stand alone at location 40 (everybody else parked at 81, line 4020 starts with
RETURN so that nobody acts, line 5512 starts with RETURN so that nobody comes or goes). The player carries an axe in the weapon
slot. The target's weapon slot is set to an axe (63) or emptied (WEAPON=0), and the first byte of its p$ record can be
changed (P1). The player then types "attack <target>". Every frame the script reads the program line (PPC) and the positions
on the screen of the two fighters (byte 14 of their c$ records). It prints the positions when the program first comes back
to line 1360 after the subroutine at line 5650 (gap: the two fighters are put two places apart, facing each other), and
when it first reaches line 1362 (after the optional step of line 4600)."""
import os
from strategies._common import names
TARGET = int(os.environ.get('TARGET', '4')); WEAPON = int(os.environ.get('WEAPON', '63')); P1 = os.environ.get('P1')


def strategy(g):
    nm = names(g)
    yield ('#setvar', 'h', 41); yield ('#setc', 1, 13, 41)
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    yield ('#quiet', TARGET)
    yield ('#setc', TARGET, 13, 40)
    yield ('#setc', 1, 20, 175); yield ('#setc', TARGET, 20, 175)
    yield ('#setc', 1, 1, 63); yield ('#setc', TARGET, 1, WEAPON)
    pa = g.vars()['p$'][2] + (TARGET - 1) * 3
    if P1: yield ('#poke', pa, int(P1))
    yield 'go west'
    print('AT', g.h, 'target', nm[TARGET], 'at', g.loc(TARGET), 'p$ byte 1', g.mem[pa], 'weapon', g.c(TARGET, 1), flush=True)
    yield ('#setc', 1, 20, 175); yield ('#setc', TARGET, 20, 175)
    yield ('#type', 'attack ' + nm[TARGET].lower())
    in_gap = False; after_gap = None; at_1362 = None
    for k in range(3000):
        yield ('#run', 1)
        p = g.mem[23621] + 256 * g.mem[23622]
        x1, xt = g.c(1, 14), g.c(TARGET, 14)
        if 5650 <= p <= 5694: in_gap = True
        elif in_gap and p == 1360 and after_gap is None: after_gap = (x1, xt)
        if p == 1362 and at_1362 is None:
            at_1362 = (x1, xt); break
    gap = abs(after_gap[0] - after_gap[1]) if after_gap else None
    print('STEP target', nm[TARGET], 'p$ byte 1', g.mem[pa], 'weapon', WEAPON, 'after gap (player, target)', after_gap,
          'at line 1362', at_1362, 'distance', gap, '->', abs(at_1362[0] - at_1362[1]) if at_1362 else None, flush=True)
