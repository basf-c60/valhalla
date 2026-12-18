"""PICPRESENT: does the picture of a location change when characters and objects are present? For each location 1 to 81 the picture (the top 17 rows
of the screen, pixels and colours) is read after arriving with nobody there and nothing on the floor, and again after arriving with 12 characters there,
objects on the floor and objects carried by the player. The scenery flags at 57151 are set to 0 before each arrival. Lines start with PICPRESENT."""
import os
from strategies._common import names
from strategies.s_objects import arrive, give, set_floor

from strategies.s_mapwalk import shot

def pic(g):
    b = bytearray()
    for r in range(17):
        for s in range(8):
            a = 0x4000 + (r // 8) * 2048 + s * 256 + (r % 8) * 32
            b += g.mem[a:a + 32]
        b += g.mem[0x5800 + r * 32: 0x5800 + r * 32 + 32]
    return bytes(b)

def strategy(g):
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    same = 0; diff = []; allrows = set()
    LOCS = [int(x) for x in os.environ.get('LOCS', ','.join(str(i) for i in range(1, 82))).split(',')]
    MODE = os.environ.get('MODE', 'both')
    for h in LOCS:
        g.mem[57151] = 0
        set_floor(g, h, [])
        yield from arrive(g, h)
        p0 = pic(g)
        if os.environ.get('SHOT'): shot(g, f'/tmp/pp_{MODE}_{h}_a.png')
        g.mem[57151] = 0
        if MODE != 'chars': set_floor(g, h, [(t, 0) for t in (63, 67, 71, 96, 70)])
        yield from arrive(g, h, keep=tuple(range(2, 14)) if MODE != 'objects' else ())
        if MODE != 'chars':
            for k, t in enumerate((63, 65, 83, 71, 96)): give(g, 1, k + 1, t)
        p1 = pic(g)
        if os.environ.get('SHOT'): shot(g, f'/tmp/pp_{MODE}_{h}_b.png')
        if p0 == p1: same += 1
        else: diff.append(h)
        rows = sorted({i // 288 for i, (a, b) in enumerate(zip(p0, p1)) if a != b})
        allrows |= set(rows)
        print('PICPRESENT', MODE, h, 'same' if p0 == p1 else 'DIFFERENT', sum(a != b for a, b in zip(p0, p1)), 'bytes', flush=True)
    print('PICPRESENT RESULT', same, 'same of', len(LOCS), '; different:', len(diff), '; rows that differ:', sorted(allrows), flush=True)
