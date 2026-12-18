"""DEFEAT: what happens to a character that loses a fight without being killed ("Thor defeats Loki")? Line 1374 takes 64 from the loser and sends it to line 4110
(leaving). Loki is given strength LOKI (default 40) and Thor, unarmed, is asked to attack him, with strengths chosen so that the result is a defeat; a per-frame hook
records Loki's strength and place and the BASIC lines of interest. Lines start with DEFEAT."""
import os
from strategies._common import names
from strategies.s_objects import arrive, give, last

WATCH = {1372, 1374, 1376, 4110, 4115, 5450, 5610, 5615, 5620, 5622, 5630, 5705, 5760, 5122}
def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    th, lo = code['thor'], code['loki']; pv = g.vars()['p$'][2]
    LOKI = int(os.environ.get('LOKI', '40'))
    if not os.environ.get('FREE'):
        yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    for tr in range(int(os.environ.get('TRIALS', '6'))):
        for thor_s in (LOKI + 40, LOKI + 50, LOKI + 60, LOKI + 45, LOKI + 55):
            yield from arrive(g, 52, keep=(th, lo))
            for n in (th, lo):
                for k in range(1, 13): g.set_c(n, k, 0)
                g.mem[pv + (n - 1) * 3 + 1] = 0
            g.set_c(th, 20, thor_s); g.set_c(lo, 20, LOKI); g.set_c(1, 20, 175)
            ev = []
            def hook(gg):
                ppc = gg.mem[23621] + 256 * gg.mem[23622]
                st = (gg.c(lo, 20), gg.c(lo, 13), ppc if ppc in WATCH else None)
                if not ev or ev[-1][1] != st: ev.append((gg.frames, st))
            g.hook = hook
            yield ('#setvar', 'la', 0)
            yield 'thor attack loki'
            rep = last(g, 160)
            if os.environ.get('UNFREEZE') and 'defeats Loki' in rep:
                yield ('#linehead', 4020, 241); yield ('#linehead', 5512, 241)
            yield ('#run', int(os.environ.get('AFTER', '600')))
            g.hook = None
            if 'defeats Loki' in rep: break
        f0 = ev[0][0] if ev else 0
        trace = []
        for f, (s, l, p) in ev:
            item = '%d:%s@%s%s' % (f - f0, s, l, ('/' + str(p)) if p else '')
            if not trace or trace[-1] != item: trace.append(item)
        print('DEFEAT trial', tr + 1, '| Thor', thor_s, 'Loki', LOKI, '|', rep[-80:], '| Loki now', g.c(lo, 20), 'at', g.loc(lo), '| trace', ' '.join(trace)[-1500:], flush=True)
