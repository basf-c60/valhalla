"""MAPWALK: visit every location, draw it as the game draws it, and try every direction out of it.

For each location h (LOCS, default 1 to 81) the player is put at a neighbouring location A, every direction out of A is
opened in the array c() (the exits that line 3760 keeps for the current location), and the player walks into h with a real
command, so that the game itself runs line 5100 (nloc): the location's properties (line 3760), the scenery (line 7010)
and the description (line 3900). The picture (the top 17 character rows of the screen) is saved as
images/locations/loc_NN.png and the description is printed. Nobody else is near (all the other characters are parked at a
location that is neither h nor A, with no home), nobody acts (line 4020 starts with RETURN) and nobody comes or goes (line
5512 starts with RETURN). The player carries nothing.

The state is then saved, and for each of the eight directions it is restored and the player types "go <direction>". The
script prints where the player ended up and the reply. With AGAIN set, every location is entered a second time from a
different neighbour and only the picture is saved (as loc_NN_b.png), to check that a location looks the same every time. With FLAGS set (a list of values), each location in LOCS is drawn once
for each value put into the scenery flags at 57151 first, and the pictures are written to /tmp."""
import os
from skoolkit.image import ImageWriter
from skoolkit.graphics import Frame, scr_udgs
from strategies._common import names
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DIRS = [('north', 9), ('northeast', 10), ('east', 1), ('southeast', -8), ('south', -9), ('southwest', -10), ('west', -1), ('northwest', 8)]
LOCS = [int(x) for x in os.environ.get('LOCS', ','.join(map(str, range(1, 82)))).split(',')]
AGAIN = bool(os.environ.get('AGAIN')); TRY = not os.environ.get('NOTRY')
OUT = os.path.join(ROOT, 'images/locations'); os.makedirs(OUT, exist_ok=True)


def shot(g, path):
    with open(path, 'wb') as f:
        ImageWriter().write_image([Frame(scr_udgs(g.mem, 0, 0, 32, 17), 2)], f)


def arrive(g, h, which=0):
    """Walk into h from a neighbour (the first, or with which=1 another one, in the order of DIRS)."""
    cands = [(dn, h - dd) for dn, dd in DIRS if 1 <= h - dd <= 81]
    dn, a = cands[min(which, len(cands) - 1)] if which == 0 else cands[-1]
    park = next(p for p in (81, 1, 2) if p not in (h, a))
    v = g.vars(); c = v['c$'][2]; pv = v['p$'][2]
    for n in range(2, 40):
        g.mem[c + (n - 1) * 20 + 12] = park; g.mem[pv + (n - 1) * 3 + 2] = 0
    for k in range(1, 13): g.set_c(1, k, 0)
    g.set_c(1, 20, 175)
    yield ('#setvar', 'h', a); yield ('#setvar', 'ph', a); yield ('#setc', 1, 13, a)
    ca = g.vars()['c()'][2]
    for k in range(8): g.mem[ca + 5 * k: ca + 5 * k + 5] = bytes([0, 0, 1, 0, 0])
    yield 'go ' + dn
    return a


def strategy(g):
    nm = names(g)
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    FLAGS = os.environ.get('FLAGS')
    if FLAGS:      # draw each location once for each value of the scenery flags at 57151 left by the picture before
        for h in LOCS:
            for v in [int(x) for x in FLAGS.split(',')]:
                g.mem[57151] = v
                yield from arrive(g, h)
                shot(g, os.path.join('/tmp', f'loc_{h:02d}_flags{v}.png'))
                print('FLAGS', h, v, flush=True)
        return
    for h in LOCS:
        a = yield from arrive(g, h, 1 if AGAIN else 0)
        txt = g.new_text.strip()
        shot(g, os.path.join(OUT, f'loc_{h:02d}{"_b" if AGAIN else ""}.png'))
        print('ARRIVE', h, 'from', a, 'at', g.h, '|', txt, flush=True)
        if AGAIN or not TRY: continue
        ck = f'/tmp/mapwalk_{os.getpid()}.pkl'
        yield ('#save', ck)
        for dn, dd in DIRS:
            yield ('#load', ck)
            g.set_c(1, 20, 175)
            yield 'go ' + dn
            print('MOVE', h, dn, 'to', g.h, '|', g.new_text.strip()[-100:], flush=True)
