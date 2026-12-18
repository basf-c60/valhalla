import os
FO = int(os.environ.get('FO', '230'))
TRIALS = int(os.environ.get('TRIALS', '12'))
def floor(g, h):
    m = g.vars()['m$'][2] + (h - 1) * 18
    return [(g.mem[m + 5 + 2*i], g.mem[m + 6 + 2*i]) for i in range(6)]
def clear(g, h):
    m = g.vars()['m$'][2] + (h - 1) * 18
    for i in range(12): g.mem[m + 5 + i] = 0
def strategy(g):
    yield ('#quiet',)
    # eating and drinking
    yield ('#setc', 1, 4, 96)
    yield ('#setc', 1, 5, 70)
    yield ('#poke', 47864, 5)
    yield ('#setc', 1, 20, 60)
    yield ('#setvar', 'fo', 200)
    yield 'eat food'
    print('eat food: strength 60 ->', g.strength, 'fo', g.num('fo'), flush=True)
    yield ('#setc', 1, 20, 60)
    yield 'drink wine'
    print('drink wine: strength 60 ->', g.strength, 'fo', g.num('fo'), flush=True)
    # spawning on arrival at an empty location
    tot = fills = 0
    kinds = {70: 0, 96: 0}
    for i in range(TRIALS):
        yield ('#quiet',)
        yield ('#setvar', 'fo', FO)
        yield ('#setvar', 'h', 32)
        yield ('#setc', 1, 13, 32)
        yield 'go west'
        # we are now in 31 (arrived by walking); clear its floor so that the next arrival rolls again
        f = floor(g, 31)
        n = sum(1 for o, p in f if o)
        for o, p in f:
            if o in kinds: kinds[o] += 1
        fills += n; tot += 6
        print(' arrival', i + 1, 'h', g.h, 'floor', [o for o, p in f if o], 'fo', g.num('fo'), flush=True)
        clear(g, 31)
        yield ('#setvar', 'h', 32)
        yield ('#setc', 1, 13, 32)
        yield 'go west'   # go back to 31 again? (arrive again; this arrival rolls too)
        clear(g, 31)
    print('FO', FO, 'slots filled', fills, 'of', tot, kinds, flush=True)
