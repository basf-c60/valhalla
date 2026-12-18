"""TRADE2: sell, give and buy with every character in turn (the trades of the Objects page were tried with Thor only). For each character n of CHARS
(default 2 to 39), in location 52 with nobody else there and the other characters held still (lines 4020 and 5512):
  sell - the player holds a jewel and types "sell jewel to <n>"
  give - the player holds a jewel and types "give jewel to <n>"
  buy  - n holds a jewel and the player types "buy jewel from <n> for 2000 crowns"
Both have 3000 crowns. After each command the objects the two carry, the crowns, the weights (p$(n,2)) and the number of jewels in the game are
printed with the expected price: the value of the jewel times (1 - f/ww) rounded down for a sale, times (1 + f/ww) for a purchase, with f the
difference of the alignments divided by co. A refusal by the random request test is tried again with another seed (up to 8 times); "refuses to
sell" at a purchase is a different test (RND*f above 9) and is written out too. Lines start with TRADE2."""
import os
from strategies._common import names
from strategies.s_objects import arrive, give, last, census, set_floor

CHARS = [int(x) for x in os.environ.get('CHARS', ','.join(str(i) for i in range(2, 40))).split(',')]

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    jewel = code['jewel']; pv = g.vars()['p$'][2]
    def money(n): return g.c(n, 15) * 256 + g.c(n, 16)
    def setmoney(n, m): g.set_c(n, 15, m // 256); g.set_c(n, 16, m % 256)
    def weight(n): return g.mem[pv + (n - 1) * 3 + 1]
    def clear(n):
        for k in range(1, 13): g.set_c(n, k, 0)
        g.mem[pv + (n - 1) * 3 + 1] = 0
    def wsum(n):
        return sum(g.mem[pv + (t - 1) * 3 + 1] for t in g.items(n))
    co = g.num('co'); val = g.mem[pv + (jewel - 1) * 3 + 2]
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    for n in CHARS:
        who = nm[n].lower()
        f = abs((g.c(1, 17) >> 4) - (g.c(n, 17) >> 4)) / co
        for phase in ('sell', 'give', 'buy'):
            for tr in range(8):
                set_floor(g, 52, [])
                yield from arrive(g, 52, keep=(n,))
                yield ('#idle', 30)
                clear(1); clear(n)
                g.set_c(1, 20, 175); g.set_c(n, 20, 255); setmoney(1, 3000); setmoney(n, 3000)
                yield ('#setvar', 'la', 0)
                if phase == 'buy': give(g, n, 4, jewel)
                else: give(g, 1, 4, jewel)
                cmd = {'sell': f'sell jewel to {who}', 'give': f'give jewel to {who}', 'buy': f'buy jewel from {who} for 2000 crowns'}[phase]
                m1, m2 = money(1), money(n)
                yield cmd
                reply = last(g, 160)
                if 'refuses' not in reply or 'refuses to sell' in reply: break
            exp = int(val * (1 - f / 32)) if phase == 'sell' else (val * (1 + f / 32) if phase == 'buy' else 0)
            print('TRADE2', n, nm[n], phase, '| try', tr + 1, '| f', round(f, 3), 'value', val, 'expected', exp, '| player', [nm[t] for t in g.items(1)],
                  money(1) - m1, 'crowns | char', [nm[t] for t in g.items(n)], money(n) - m2, 'crowns | weights', weight(1), wsum(1), weight(n), wsum(n),
                  '| jewels in game', census(g)[jewel], '|', reply, flush=True)
