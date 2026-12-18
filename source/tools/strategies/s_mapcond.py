"""MAPCOND: the conditions of the special exits (lines 3860 to 3874), each tried both ways.

A special location (its terrain byte in m$ is above 128) has a record in s$ whose fifth byte opens extra directions; a move
that way is allowed only if the mover carries the object o1 (or, if o1 is a character, o1 is at the location), and does not
carry the object o2 (or o2, a character, is not at the location). For every special exit the player walks into the location
as in s_mapwalk (carrying nothing, nobody else near), the state is saved, and the move is tried with the condition met and
with it broken, one condition at a time (with the other one met). The script prints each case, the expected result and where
the player ended up."""
import os
from strategies._common import names
from strategies.s_mapwalk import arrive, DIRS


def strategy(g):
    nm = names(g)
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    v = g.vars(); m = v['m$'][2]; s = v['s$'][2]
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
        a = yield from arrive(g, h)
        park = g.loc(2)
        ck = f'/tmp/mapcond_{os.getpid()}.pkl'
        yield ('#save', ck)
        cases = []
        def meet(o, want):      # want True: o is carried / present; False: not
            return (o, want)
        if o1: cases.append(('o1 met' + (', o2 met' if o2 else ''), [meet(o1, True)] + ([meet(o2, False)] if o2 else []), True))
        if o1: cases.append(('o1 broken', [meet(o1, False)] + ([meet(o2, False)] if o2 else []), False))
        if o2: cases.append(('o2 broken' + (', o1 met' if o1 else ''), ([meet(o1, True)] if o1 else []) + [meet(o2, True)], False))
        if o2 and not o1: cases.append(('o2 met', [meet(o2, False)], True))
        for label, conds, expect in cases:
            yield ('#load', ck)
            slot = 4
            for o, want in conds:
                if o <= 39:
                    g.set_c(o, 13, h if want else park)
                elif want:
                    g.set_c(1, slot, o); slot += 1
            g.set_c(1, 20, 175)
            yield 'go ' + dn
            ok = g.h == nx
            print('COND', h, dn, nx, 'o1', nm[o1] if o1 else '-', 'o2', nm[o2] if o2 else '-', label, 'expected', 'moved' if expect else 'blocked',
                  'result', 'moved' if ok else ('blocked' if g.h == h else f'elsewhere {g.h}'), '|', g.new_text.strip()[-80:], flush=True)
