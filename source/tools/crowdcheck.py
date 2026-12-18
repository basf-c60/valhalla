"""Compare the passes recorded by strategies/s_crowdseed.py with the departures worked out from their seeds.

    python3 tools/crowdcheck.py work/charobs/crowdseed.txt
"""
import re, sys, ast, os
sys.path.insert(0, os.path.dirname(__file__))
import characters as C
sys.path.insert(0, os.path.dirname(__file__))
import vars as V
_mem = bytes(16384) + open(os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'work/mem.bin'), 'rb').read()
_m = V.parse(_mem)['m$'][2]
EXITS = {h: _mem[_m + (h - 1) * 18 + 1] for h in range(1, 82)}


def step(s):
    return ((s + 1) * 75) % 65537 - 1


def predict(seed0, a_list, locs, h, by, tries=10):
    s = seed0
    for _ in range(tries):                                  # the ten tries of line 8100 (line 4010; 4020 is a RETURN)
        s = step(s); n = int(s / 65536 * 38) + 2
        if locs[n - 1] != h: s = step(s)                 # the follow test draws a second number only for an absent character
    s = step(s)                                          # line 8110: the flag
    s = step(s)                                          # line 5512
    if s / 65536 < 0.5 or len(a_list) < 5: return None
    s = step(s); p = int(s / 65536 * 11) + 3             # line 5517
    n = None
    for j in range(8):                                   # line 5518
        s = step(s); n = a_list[int(s / 65536 * len(a_list))]
        if not (by[n]['follow'] < p or by[n]['align'] > p): break
    while True:                                          # line 5520: a direction (88 north ... 95 north-west) until on the map
        s = step(s); d = int(s / 65536 * 8)
        nx = h + 9 * (d in (0, 1, 7)) - 9 * (d in (3, 4, 5)) + (d in (1, 2, 3)) - (d in (5, 6, 7))
        if 1 <= nx <= 81: break
    return n, nx


def check(path):
    by = {c['n']: c for c in C.characters()}
    agree = dis = deps = walls = wrap = 0; sizes = {}; places = set(); who = set()
    for line in open(path):
        m = re.match(r'PASS (\d+) (\d+) seed (\d+) tries (\d+) a\$ (\[.*?\]) h (\d+) locs (\[.*?\]) left (\[.*?\]) to (\[.*?\])', line)
        if not m: continue
        seed0, ntr, a_list, h, locs, left = int(m.group(3)), int(m.group(4)), ast.literal_eval(m.group(5)), int(m.group(6)), ast.literal_eval(m.group(7)), ast.literal_eval(m.group(8))
        dest = ast.literal_eval(m.group(9))
        pr = predict(seed0, a_list, locs, h, by, ntr)
        ok = (pr is None and not left) or (pr is not None and left == [pr[0]] and dest == [pr[1]])
        if left and pr:
            nx = pr[1]; bits = EXITS[h]
            real = any(((bits >> (7 - k)) & 1) and h + dd == nx for k, dd in enumerate((9, 10, 1, -8, -9, -10, -1, 8)))
            walls += not real; wrap += abs((nx - 1) % 9 - (h - 1) % 9) > 1
        agree += ok; dis += not ok
        if not ok: print('DISAGREE', line[:160], 'predicted', pr)
        if left: deps += 1; who.add(left[0])
        places.add(h); sizes[len(a_list)] = sizes.get(len(a_list), 0) + 1
    print(f'CROWDCHECK passes {agree + dis} agree {agree} disagree {dis} departures {deps} locations {len(places)} '
          f'different leavers {len(who)} crowd sizes {dict(sorted(sizes.items()))} departures not through an exit of the map data {walls} '
          f'of which across the edge of the grid to the next row {wrap}')


if __name__ == '__main__':
    for p in sys.argv[1:]: check(p)
