"""ROLL: the action roll of line 4070 and the choice of partners at line 4050, checked one action at a time.

The player goes east from the start (to location 71, with Loki, Thor, Leer and Skadi) and the characters in CROWD are moved
there as well; then no key is pressed for TOTAL frames. Every frame the script reads the program line (PPC), the seed of RND
(SEED), the frame counter (FRAMES) and the variables s, n1, n2.

Line 4070 is RANDOMIZE followed by GO TO 4000+FN r(6)*100, so the seed is the frame counter of that moment and the action is
INT(RND*6)+1 for the first random number after it. When the program is first seen on a line from 4100 to 4699 after line
4070, the script looks for the frame counter value F (the current value or one of the twelve before; the line search of GO TO takes about five frames) whose first random number,
or second, is the SEED it reads, works out the action from it and records the line that the program was actually seen on.
When the program is first seen on line 4410 to 4430 (attack) or 4510 to 4530 (give), it records s, n1 and n2 and the
alignments of the three, to check that n1 is the partner nearer to s in alignment and n2 the further one (line 4050).
The strength of every character present is topped up every frame so that nobody dies and the crowd stays the same."""
import os
from collections import Counter
from strategies._common import names
TOTAL = int(os.environ.get('TOTAL', '40000'))
CROWD = [int(x) for x in os.environ.get('CROWD', '3,5,6,8,10,13,20,21').split(',') if x]


def step(s): return ((s + 1) * 75) % 65537 - 1


def strategy(g):
    nm = names(g)
    yield 'go east'
    for n in CROWD: yield ('#setc', n, 13, g.h)
    home = g.h
    present = [n for n in range(2, 40) if g.loc(n) == home]
    print('AT', home, 'present', [nm[n] for n in present], flush=True)
    last = 0; waiting = False; rolls = Counter(); agree = disagree = unknown = reseeded = 0
    pair_ok = pair_bad = 0; acts = Counter()
    align = lambda n: g.c(n, 17) >> 4
    for k in range(TOTAL):
        if k % 200 == 0:
            for n in present + [1]: yield ('#setc', n, 20, 160)
            for n in present: yield ('#setc', n, 13, home)
        yield ('#run', 1)
        p = g.mem[23621] + 256 * g.mem[23622]
        if p == 4070 or (4030 <= p <= 4060): waiting = True
        if waiting and 4100 <= p < 4700:
            waiting = False
            sd = g.mem[23670] + 256 * g.mem[23671]
            fr = g.mem[23672] + 256 * g.mem[23673]
            act = None
            for d in range(0, 13):
                s0 = (fr - d) % 65536; s1 = step(s0)
                if sd in (s1, step(s1)):
                    act = int(s1 / 65536 * 6) + 1; break
            seen = p // 100 - 40
            if act is None and p // 100 == 41 and abs(sd - fr) <= 12:
                reseeded += 1      # line 4105 starts with its own RANDOMIZE, which replaces the seed before it is read
            elif act is None:
                unknown += 1
                if unknown <= 12: print('UNKNOWN frame', k, 'line', p, 'SEED', sd, 'FRAMES', fr, 'last line', last, flush=True)
            else:
                rolls[act] += 1
                ok = seen == act or (seen == 6 and act in (2, 3, 4, 6))
                agree += ok; disagree += not ok
                if not ok: print('ROLL MISMATCH frame', k, 'line', p, 'worked out', act, flush=True)
            if seen in (4, 5):
                s, n1, n2 = g.num('s'), g.num('n1'), g.num('n2')
                f1, f2 = abs(align(s) - align(n1)), abs(align(s) - align(n2))
                ok = f1 <= f2
                pair_ok += ok; pair_bad += not ok
                acts[seen] += 1
                print('PAIR frame', k, 'line', p, 's', nm.get(s, s), 'n1', nm.get(n1, n1), f1, 'n2', nm.get(n2, n2), f2, 'ok' if ok else 'BAD', flush=True)
        last = p
    print('ROLL rolls', dict(sorted(rolls.items())), 'agree', agree, 'disagree', disagree, 'seed not found', unknown, 'seen on line 4105 with the seed already replaced', reseeded,
          'pairs in order', pair_ok, 'out of order', pair_bad, flush=True)
