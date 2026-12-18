"""SAVELOAD: the game's own "save" and "load" commands with a tape. The driver records every write to port 254 while "save" runs (the sound that the ROM
makes for the tape), turns the changes of the MIC bit (bit 3) into the edge times of a tape, and plays them back to the ROM loader (the first read of port 254 by the
loader's edge routine starts the tape) when "load" runs. Steps: (1) a state with known values is made (strength, crowns, an object in a pocket, the place
of Thor, the player's location) and "save" is typed; (2) the values are changed and the player walks away; (3) "load" is typed with the tape playing;
(4) the values are read again. Lines start with SAVELOAD."""
import os
from strategies._common import names
from strategies.s_objects import give, last

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    pv = g.vars()['p$'][2]
    def money(n): return g.c(n, 15) * 256 + g.c(n, 16)
    def setmoney(n, m): g.set_c(n, 15, m // 256); g.set_c(n, 16, m % 256)
    def state(tag):
        print('SAVELOAD', tag, '| at', g.h, '| strength', g.strength, '| crowns', money(1), '| pocket', [nm[t] for t in g.items()], '| Thor at', g.loc(code['thor']),
              '| Thor strength', g.c(code['thor'], 20), '| op', g.num('op'), '|', last(g, 110), flush=True)
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)     # nobody moves, so that the values can be compared exactly
    yield ('#setvar', 'h', 52); yield ('#setvar', 'ph', 52); yield ('#setc', 1, 13, 52)
    yield 'go west'                                                     # location 51, with the chest
    give(g, 1, 5, code['key']); g.set_c(1, 20, 250)
    yield 'open chest'
    print('SAVELOAD chest opened: op =', g.num('op'), '|', last(g, 60), flush=True)
    g.set_c(1, 20, 111); setmoney(1, 777); give(g, 1, 4, code['ring']); g.set_c(code['thor'], 20, 222)
    state('before save')
    g.tracer.rec = []
    yield 'save'
    rec = g.tracer.rec; g.tracer.rec = None
    edges = []; prev = None
    for t, v in rec:
        bit = (v >> 3) & 1
        if prev is not None and bit != prev: edges.append(t)
        prev = bit
    blocks = (len(edges) - 3225) / 16 - 2
    print('SAVELOAD tape recorded | port writes', len(rec), '| edges', len(edges), '| bytes in the block', blocks, '(edges less 3223 leader and 2 sync, 16 per byte, less flag and parity) | about', round((edges[-1] - edges[0]) / 3.5e6, 1), 'seconds of tape |', last(g, 60), flush=True)
    state('after save')
    g.set_c(1, 20, 44); setmoney(1, 5); g.set_c(1, 4, 0); g.mem[pv + 1] = 0; g.set_c(code['thor'], 20, 33); g.set_c(code['thor'], 13, 20)
    yield 'go west'
    state('changed')
    g.tracer.play = (edges, None)
    yield 'load'
    g.tracer.play = None
    state('after load')
    yield ('#run', 600)
    state('600 frames later')
