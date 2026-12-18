def strategy(g):
    yield ('#quiet',)
    yield ('#poke', 47864, 5)
    for what, code, name in ((96, 96, 'food'), (70, 70, 'wine')):
        for start in (40, 80, 100):
            yield ('#quiet',)
            yield ('#setc', 1, 4, code)
            yield ('#setc', 1, 20, start)
            yield ('#setvar', 'fo', 150)
            before = g.strength
            yield ('eat ' if name == 'food' else 'drink ') + name
            print(name, 'strength', start, '->', g.strength, 'gain+cost', g.strength - start, 'fo', g.num('fo'), 'item still held:', code in g.items(), flush=True)
