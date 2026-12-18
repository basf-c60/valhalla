"""Write game-rules.ref: tables for the fight and trading rules, computed from the
game's own data (work/mem.bin) and the ROM random number generator."""
import sys, os
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import vars as V
mem = bytes(16384) + open(os.path.join(ROOT, 'work/mem.bin'), 'rb').read()
r = V.parse(mem)
c = r['c$'][2]; d = r['d$'][2]; p = r['p$'][2]
def word(n):
    b = d + (n - 1) * 11
    return bytes(mem[b+1:b+1+mem[b]]).decode('latin1')
def rec(n):
    return list(mem[c+(n-1)*20:c+n*20])
LC = 39
player_g = rec(1)[16] >> 4

# The ROM RND: seed = ((seed+1)*75 mod 65537)-1, and RND = seed/65536. The seed visits all
# 65536 values 0..65535 once per cycle, so counting seeds gives the exact probability.
def p_refuse(f):
    if f == 0: return 0, 65536
    n = sum(1 for s in range(65536) if s * f / 65536 > 9)
    return n, 65536

out = []
w = out.append
# trading table
w('[TradeTable]')
w('#TABLE(default,centre,centre,centre,centre)')
w('{ =h f | =h Price when the player buys | =h Price when the player sells | =h Chance the seller refuses to sell }')
for f in range(0, 16):
    n, t = p_refuse(f)
    w('{ %d | %.3f x value | %.3f x value | %.1f%% }' % (f, 1 + f/32, 1 - f/32, 100.0 * n / t))
w('TABLE#')
w('')
# characters table
w('[CharacterTable]')
w('#TABLE(default,,centre,centre,centre,centre,centre,centre)')
w('{ =h Character | =h No. | =h Start strength | =h Maximum strength | =h Weapon, shield, helmet | =h f from the player | =h Can be asked }')
for n in range(2, LC + 1):
    rc = rec(n)
    mx = (rc[17] >> 4) * 16 + 15
    f = abs(player_g - (rc[16] >> 4))
    slots = ', '.join(word(x) if x else '-' for x in rc[:3])
    ok = 'yes' if f - (rec(1)[16] & 15) / 2 <= 2 else 'never'
    w('{ %s | %d | %d | %d | %s | %d | %s }' % (word(n), n, rc[19], mx, slots, f, ok))
w('TABLE#')
w('')
# fight table
w('[FightTable]')
w('#TABLE(default,centre,,)')
w('{ =h Gap between the totals | =h Result | =h Effect on strength }')
w('{ below 20 | The fight is drawn | Both lose 32 }')
w('{ 20 to 63, loser is not the player | The winner "defeats" the loser | The winner loses 32 and the loser 64; the loser is sent away }')
w('{ 20 to 63, loser is the player | The winner "kills" the player | The winner loses 32; the player dies (see #LINK(Facts#death)(Death is not final)) }')
w('{ 64 or more | The winner "kills" the loser | The winner loses 32; the loser dies }')
w('TABLE#')
w('')
w('[Weapons]')
w('#TABLE(default,centre,)')
w('{ =h Object code | =h Bonus to the total }')
w('{ 0 (bare hands) | 0 }')
w('{ 1 to 66 | 40 }')
w('{ 67 or more | 80 }')
w('TABLE#')
open(os.path.join(ROOT, 'game-rules.ref'), 'w').write('\n'.join(out) + '\n')
print('rules written', len(out))
