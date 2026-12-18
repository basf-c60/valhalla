def strategy(g):
    yield ('#setc', 1, 3, 82)       # Grimnir in the helmet slot
    yield ('#poke', 47864, 5)
    yield 'go north'
    print('h', g.h, flush=True)
    print('TEXT:', g.new_text, flush=True)
    yield 'who'
    print('TEXT2:', g.new_text[:400], flush=True)
