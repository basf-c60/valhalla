"""ASKEXIT: another character is asked to go through a special exit ("thor go north"). The conditions of the exit (lines 3870 to 3874) are
tested with FN a(n, object), where n is the one who moves, so the objects must be carried by the character that is asked, and not by the player.
For every special exit four cases are tried with Thor as the one asked (the objects are given to the one named):
  thor   - Thor carries the object o1 and not the object o2 (a character condition is met or broken as the exit needs)      expect: Thor moves
  player - the player carries o1 and Thor carries nothing (if o1 is an object)                                              expect: blocked
  o2thor - Thor carries o1 and o2 (if o2 is an object)                                                                      expect: blocked
  o2play - Thor carries o1; the player carries o2 (if o2 is an object)                                                      expect: Thor moves
A request that Thor refuses by chance is tried again with another seed (up to 12 times). Environment: ONLY = comma list of locations.
Lines start with ASKEXIT; the result is where Thor stood afterwards."""
import os
from strategies._common import names
from strategies.s_mapwalk import DIRS
from strategies.s_objects import arrive, give, last

def slot_for(t, used):
    if t in (63, 64, 67, 69): return 1
    if t in (65, 72): return 2
    if t in (82, 83): return 3
    k = 4
    while k in used: k += 1
    return k

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    WHO = os.environ.get('WHO', 'thor'); thor = code[WHO]
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    v = g.vars(); m = v['m$'][2]; s = v['s$'][2]; pv = v['p$'][2]
    exits = []
    for h in range(1, 82):
        t = g.mem[m + (h - 1) * 18]
        if t <= 128: continue
        rec = g.mem[s + (t - 129) * 9: s + (t - 128) * 9]
        for k, (dn, dd) in enumerate(DIRS):
            if (rec[4] >> (7 - k)) & 1: exits.append((h, dn, h + dd, rec[2], rec[3]))
    LIM = os.environ.get('ONLY')
    for h, dn, nx, o1, o2 in exits:
        if LIM and str(h) not in LIM.split(','): continue
        cases = [('thor', True)]
        if 0 < o1 < 40 or o1 == 0: pass
        if o1 > 39: cases.append(('player', False))
        if o2 > 39: cases += [('o2thor', False), ('o2play', True)]
        for label, expect in cases:
            for tr in range(12):
                yield from arrive(g, h, keep=(thor,), avoid=nx)
                yield ('#idle', 20)
                park = g.loc(2) if g.loc(2) != h else 81
                for n in (1, thor):
                    for k in range(1, 13): g.set_c(n, k, 0)
                    g.mem[pv + (n - 1) * 3 + 1] = 0
                g.set_c(thor, 20, 255); g.set_c(1, 20, 175)
                for o, want in ((o1, True), (o2, False)):          # characters in the condition
                    if 0 < o < 40 and o != thor: g.set_c(o, 13, h if want else park)
                tk, pk = set(), set()
                def hand(n, o, used):
                    k = slot_for(o, used); used.add(k); give(g, n, k, o)
                if o1 > 39:
                    if label == 'player': hand(1, o1, pk)
                    else: hand(thor, o1, tk)
                if o2 > 39:
                    if label == 'o2thor': hand(thor, o2, tk)
                    if label == 'o2play': hand(1, o2, pk)
                yield ('#setvar', 'la', 0)
                yield (WHO + ' go ' + dn)
                rep = last(g, 120)
                if 'refuses' not in rep: break
            res = 'moved' if g.loc(thor) == nx else ('stayed' if g.loc(thor) == h else f'elsewhere {g.loc(thor)}')
            print('ASKEXIT' if WHO == 'thor' else 'ASKEXIT_' + WHO, h, dn, nx, 'o1', nm[o1] if o1 else '-', 'o2', nm[o2] if o2 else '-', label, '| expect', 'moved' if expect else 'blocked',
                  '|', nm[thor], res, '| try', tr + 1, '|', rep[-90:], flush=True)
