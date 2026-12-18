# Summon right after arriving in a location where nobody else is on screen.
def strategy(g):
    yield ('#quiet', 4)
    yield ('#setvar', 'h', 71); yield ('#setc', 1, 13, 71)
    sorry = arrived = other = 0
    moves = ['go southwest', 'go south', 'go west', 'go east']  # 61, 52, 51 then back to 52
    for rnd in range(4):
        for mv in moves:
            yield ('#quiet', 4)
            yield ('#setc', 1, 20, 175)
            yield mv
            yield ('#setc', 4, 13, 1); yield ('#setc', 4, 14, 5)
            yield ('#setvar', 'la', 0)
            yield 'summon thor'
            t = g.new_text
            if 'Sorry' in t: sorry += 1
            elif g.loc(4) == g.h or 'You summon' in t: arrived += 1
            else: other += 1
            print('  at', g.h, ':', t[:90], flush=True)
    print('summon on arrival with nobody on screen: sorry', sorry, 'summoned', arrived, 'other', other, flush=True)
