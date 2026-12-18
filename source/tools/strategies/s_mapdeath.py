"""MAPDEATH: where the player comes back after dying (line 5621: one of 30, 39 and 21, never the location of the death).
The player walks into a location (as in s_mapwalk), its strength is set to 0, and it types "look": line 8402 makes it die of
hunger. Repeated from several locations, including 30, 39 and 21 themselves."""
import os
from strategies.s_mapwalk import arrive
LOCS = [int(x) for x in os.environ.get('LOCS', '71,30,39,21,5,50,71,30,39,21,60,12').split(',')]


def strategy(g):
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    for i, h in enumerate(LOCS):
        yield from arrive(g, h)
        g.set_c(1, 20, 0); yield ('#setvar', 'lq', 0)
        yield 'look'
        for _ in range(30):
            if g.h != h: break
            yield ('#run', 100)
        print('DEATH', i, 'died at', h, 'came back at', g.h, '|', g.new_text.strip()[-90:], flush=True)
