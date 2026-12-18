import os
FO = int(os.environ.get('FO', '10'))
PATH = ['go southwest', 'go south', 'go west', 'go east', 'go north', 'go northeast', 'go southwest', 'go south', 'go west', 'go east', 'go north', 'go northeast']
def fl(g, h):
    m = g.vars()['m$'][2] + (h - 1) * 18
    return [(g.mem[m + 5 + 2*i], g.mem[m + 6 + 2*i]) for i in range(6)]
def strategy(g):
    yield ('#quiet',)
    yield ('#poke', 47864, 5)
    seen = {}
    for rnd in range(3):
        for c in PATH:
            yield ('#quiet',)
            yield ('#setvar', 'fo', FO)
            yield ('#setc', 1, 20, 175)
            before = fl(g, g.h)
            yield c
            h = g.h
            after = fl(g, h)
            new = [o for o, p in after if o in (70, 96)]
            old = [o for o, p in seen.get(h, after) if o in (70, 96)]
            print(c, '-> h', h, 'floor now', [o for o, p in after if o], 'fo', g.num('fo'), flush=True)
            seen[h] = after
