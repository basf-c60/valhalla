"""INVARIANT2: every loss of an object in free play is explained. The characters of CROWD (default 2 to 13) stand at the start location with the world running on
its own (nothing frozen), and each is given ARM rocks (default 3), so that many throws are made (line 4430). Every STEP frames (default 20, so that the
text on the screen is complete) the number of every kind of object is read; a change that holds at two readings in a row is a drift, and is printed with
the text of the two steps. Used to see that a rock is lost only when a "too close to throw the rock" message is printed (or lightning or a fireball is thrown).
Lines: I2 drift (kind, change, text), I2 end (the drift of every kind, the throws and the "too close" messages counted from the texts)."""
import os, re
from strategies._common import names
from strategies.s_objects import census, give
from strategies.s_invariant import weights_bad
TOTAL = int(os.environ.get('TOTAL', '20000')); STEP = int(os.environ.get('STEP', '20')); ARM = int(os.environ.get('ARM', '3'))
CROWD = [int(x) for x in os.environ.get('CROWD', ','.join(str(i) for i in range(2, 14))).split(',') if x]

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}; rock = code['rock']
    yield 'go east'
    pv = g.vars()['p$'][2]
    for n in CROWD:
        yield ('#setc', n, 13, g.h)
        for k in range(4, 4 + ARM):
            if not g.c(n, k): give(g, n, k, rock)
    first = census(g); stable = {}; reads = [(0, first, '')]
    throws = 0; close = 0; text_all = []
    k = 0
    while k < TOTAL:
        yield ('#setc', 1, 20, 175)
        yield ('#run', STEP); k += STEP
        t = g.new_text; text_all.append(t)
        throws += len(re.findall(r'throws the rock at', t)); close += len(re.findall(r'too close to throw the rock', t))
        reads.append((k, census(g), t))
        if len(reads) >= 2:
            (k1, c1, t1), (k2, c2, t2) = reads[-2:]
            d1 = {x: c1[x] - first[x] for x in set(c1) | set(first) if c1[x] != first[x]}
            d2 = {x: c2[x] - first[x] for x in set(c2) | set(first) if c2[x] != first[x]}
            if d1 == d2 and d1 != stable:
                ch = {nm[x]: d1.get(x, 0) - stable.get(x, 0) for x in set(d1) | set(stable) if d1.get(x, 0) != stable.get(x, 0)}
                if set(ch) - {'food', 'wine'}:
                    tt = ' '.join(r[2] for r in reads[-6:])
                    print('I2 drift', k1, '|', ch, '| too close in the last 6 steps:', len(re.findall(r'too close to throw the rock', tt)), '|', tt[-300:], flush=True)
                stable = d1
    print('I2 end | drift', {nm[x]: v for x, v in stable.items()}, '| throws of a rock seen', throws, '| too close seen', close, '| weights bad', weights_bad(g), flush=True)
