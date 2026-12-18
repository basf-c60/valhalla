"""PAY: the player buys a jewel from Thor, offering different amounts, to see where the crowns go. Lines start with PAY."""
from strategies._common import names
from strategies.s_objects import arrive, give, last, set_floor
def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    jewel = code['jewel']; thor = code['thor']; pv = g.vars()['p$'][2]
    def money(n): return g.c(n, 15) * 256 + g.c(n, 16)
    def setmoney(n, m): g.set_c(n, 15, m // 256); g.set_c(n, 16, m % 256)
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    for offer in (60, 100, 255, 256, 500, 2000):
      for tm in (0, 3000):
        for tr in range(8):
            set_floor(g, 52, [])
            yield from arrive(g, 52, keep=(thor,))
            yield ('#idle', 30)
            for n in (1, thor):
                for k in range(1, 13): g.set_c(n, k, 0)
                g.mem[pv + (n - 1) * 3 + 1] = 0
            g.set_c(1, 20, 175); g.set_c(thor, 20, 255); setmoney(1, 3000); setmoney(thor, tm)
            give(g, thor, 4, jewel); yield ('#setvar', 'la', 0)
            m1, m2 = money(1), money(thor)
            yield 'buy jewel from thor for %d crowns' % offer
            rep = last(g, 120)
            if 'refuses to sell' not in rep: break
        print('PAY offer', offer, '| Thor had', tm, '| player', money(1) - m1, '| Thor', money(thor) - m2, '|', rep[-70:], flush=True)
