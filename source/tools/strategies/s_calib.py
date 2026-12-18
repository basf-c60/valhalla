"""CALIB: how long does one try of the idle loop (line 8100 calls line 4010) take, in frames? With the other characters
switched off (lines 4020 and 5500 start with RETURN) the program counter is sampled once per frame and every visit to
line 4010 is counted; a pass of the loop is ten tries."""
from collections import Counter
def strategy(g):
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield 'go east'
    yield ('#linehead', 4020, 254); yield ('#linehead', 5500, 254)
    yield ('#quiet', 4)
    yield ('#run', 20)
    c = Counter(); last = None; tries = 0; passes = 0; N = 3000
    for k in range(N):
        yield ('#run', 1)
        ppc = g.mem[23621] + 256 * g.mem[23622]
        c[ppc] += 1
        if ppc == 4010 and last != 4010: tries += 1
        last = ppc
    print('CALIB frames', N, 'visits to line 4010', tries, 'frames per try', N / tries, 'frames per pass of ten tries', 10 * N / tries, flush=True)
