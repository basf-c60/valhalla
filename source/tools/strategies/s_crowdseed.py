"""CROWDSEED: the crowd rule (lines 5512 to 5523) checked pass by pass against the seed, with random crowds at random places.

Each trial picks a random location B with a plain exit from a neighbour A, and a random crowd of 5 to 9 characters (from 2 to
39). Everybody else is parked at 81 with no home, line 4020 starts with RETURN (nobody acts), the crowd is put at B, the player
at A, and the player walks into B with a real move so that the screen and the list a$ are built by the game (line 5512 is made
to start with RETURN during the move, so that nobody leaves before the count starts, and then put back). Then the game runs
with no key pressed. For every pass the script records the seed that RANDOMIZE set at line 8100, the list a$ (the variable, or when it is empty, the list that line 5502 builds from the screen row g$) and the positions
of all characters at the end of the ten tries, and which crowd member, if any, left during the pass. The prediction is worked
out by tools/crowdcheck.py: each of the ten tries uses one random number (the picked character is present) or two (it is not),
line 8110 uses one, line 5512 one (a departure needs at least 1/2 and at least five others present), line 5517 picks p from
3 to 13 and line 5518 tries up to eight members of a$ for one with follow number at least p and alignment at most p, the last
one tried going if none fits. When a character walks in during the ten tries, the printing of the sentence reseeds the
generator (line 5021: RANDOMIZE), and the remaining tries go on from the new seed; the script then records that seed and the
number of tries that follow it; line 5520 then draws directions until the next location number is from 1 to 81, and line
5705 moves the leaver there. The destination is recorded too. The trial ends when fewer than five others are left or after PASSES passes.
Environment: TRIALS, PASSES, SEEDX."""
import os, random
from strategies._common import names
TRIALS = int(os.environ.get('TRIALS', '40')); PASSES = int(os.environ.get('PASSES', '8'))
DIRS = [('north', 9), ('northeast', 10), ('east', 1), ('southeast', -8), ('south', -9), ('southwest', -10), ('west', -1), ('northwest', 8)]


def strategy(g):
    nm = names(g); rnd = random.Random(int(os.environ.get('SEEDX', '3')))
    yield ('#linehead', 4020, 254)
    m = g.vars()['m$'][2]
    exits = []
    for a in range(1, 81):
        bits = g.mem[m + (a - 1) * 18 + 1]
        for k, (dn, dd) in enumerate(DIRS):
            b = a + dd
            if (bits >> (7 - k)) & 1 and 1 <= b <= 80 and b != a: exits.append((a, dn, b))
    for t in range(TRIALS):
        a, dn, b = rnd.choice(exits)
        crowd = rnd.sample(range(2, 40), rnd.randint(5, 9))
        yield ('#quiet', *crowd)
        for n in crowd: yield ('#setc', n, 13, b); yield ('#setc', n, 20, 200)
        yield ('#setvar', 'h', a); yield ('#setc', 1, 13, a); yield ('#setc', 1, 20, 175)
        # the exits of the current location are kept in the array c() by line 3760 when the player arrives; set them for A
        ca = g.vars()['c()'][2]; bits = g.mem[m + (a - 1) * 18 + 1]
        for k in range(8):
            g.mem[ca + 5 * k: ca + 5 * k + 5] = bytes([0, 0, (bits >> (7 - k)) & 1, 0, 0])
        yield ('#linehead', 5512, 254)               # no arrivals or departures while the move is being made
        yield 'go ' + dn
        yield ('#linehead', 5512, 241)               # line 5512 starts with LET again
        if g.h != b:
            print('TRIAL', t, 'move from', a, dn, 'to', b, 'failed, at', g.h, repr(g.new_text[-160:]), flush=True); continue
        print('TRIAL', t, 'at', b, 'crowd', [nm[n] for n in crowd], flush=True)
        last = None; npass = 0; rec = None; seed0 = None; ended = False; fresh = False; tr = []; ntries = 0
        for k in range(PASSES * 700):
            yield ('#run', 1)
            p = g.mem[23621] + 256 * g.mem[23622]; sd = g.mem[23670] + 256 * g.mem[23671]
            newpass = p == 8100 and last not in (4010, 4020, 8100, None)     # line 8100 is also seen between the tries
            if newpass: fresh = True
            if p == 8100 and fresh: seed0 = sd; ntries = 0   # the last frame on line 8100 before the first try: RANDOMIZE has run
            if p == 4010 and last == 8100: ntries += 1
            if p == 4010: fresh = False
            if os.environ.get('TRACE') and (not tr or tr[-1][1:] != (p, sd)): tr.append((k, p, sd))
            if os.environ.get('TRACE') and newpass: print('TRACE', tr, flush=True); tr = []
            if p in (8110, 8120, 5500, 5502, 5512) and last in (4010, 4020, 8100) and seed0 is not None:
                v = g.vars(); gg = v['g$'][2]; aa = v['a$']
                astr = list(g.mem[aa[2]:aa[2] + aa[3]])  # line 5500 keeps a$ as it is unless it is empty
                if not astr:                             # line 5502 then builds it from CODE g$(1,j), two bytes a place
                    astr = [g.mem[gg + 2 * j] for j in range(32) if g.mem[gg + 2 * j] > 1]
                locs = [g.loc(n) for n in range(1, 40)]
                rec = (seed0, astr, locs, ntries)
            if newpass and rec is not None:
                now = [n for n in crowd if g.loc(n) != b]
                left = [n for n in range(2, 40) if rec[2][n - 1] == b and g.loc(n) != b]
                dest = [g.loc(n) for n in left]
                print('PASS', t, npass, 'seed', rec[0], 'tries', rec[3], 'a$', rec[1], 'h', b, 'locs', rec[2], 'left', left, 'to', dest, flush=True)
                npass += 1; rec = None
                for n in crowd: yield ('#setc', n, 20, 200)
                if sum(1 for n in range(2, 40) if g.loc(n) == b) < 5 or npass >= PASSES: ended = True; break
            last = p
        crowd_left = [nm[n] for n in crowd if g.loc(n) != b]
        print('END', t, 'passes', npass, 'left', crowd_left, flush=True)
