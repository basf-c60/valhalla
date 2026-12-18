"""Exact chances from the ZX Spectrum ROM random number generator: SEED -> (SEED+1)*75 mod 65537 - 1, RND = SEED/65536.
Two RND calls in one BASIC line use consecutive seeds, so their values are linked; all 65,536 seeds are counted."""
def step(s): return ((s + 1) * 75) % 65537 - 1
def rnd(s):
    n = step(s); return n, n / 65536.0
third, eighth, tenth, half = 1/3, 1/8, 1/10, 1/2
N = 65536
tot = dict(diff_refuse=0, repeat_accept=0, help_first_ok=0, help_repeat_ok=0, attack_move=0)
for s0 in range(N):
    s1, x1 = rnd(s0); s2, x2 = rnd(s1)
    tot['diff_refuse'] += x1 < third
    tot['repeat_accept'] += (not (x1 < third)) and (not (x2 > eighth))   # line 210: both RND calls always made
    tot['help_first_ok'] += not (x2 > half)                              # he=0: first term false, second RND is the second call
    tot['help_repeat_ok'] += (not (x1 > tenth)) and (not (x2 > half))    # he=1: RND>1/10 OR RND>1/2
    tot['attack_move'] += x1 < half
for k, v in tot.items(): print(k, v, '/', N, '= %.4f' % (v / N))
print('repeat refuse = %.4f' % (1 - tot['repeat_accept'] / N))
