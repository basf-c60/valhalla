"""Measure what eating and drinking do to strength, from several starting strengths."""
STARTS = [10, 50, 100, 140, 150, 175]
def strategy(g):
    yield ('#freeze',)
    yield ('#quiet',)
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield 'go east'
    for item, cmd in ((96, 'eat food'), (70, 'drink wine'), (0, 'go east')):
        for s0 in STARTS:
            yield ('#quiet',)
            yield ('#setc', 1, 20, s0); yield ('#setc', 1, 4, item); yield ('#poke', 47864, 100)
            yield cmd
            print('RES', cmd, 'start', s0, 'after', g.strength, 'delta', g.strength - s0, '|', g.new_text[:50], flush=True)
