"""QUEST: statements of the manual about the quest objects. (1) Ofnir "cannot be used as an ordinary key": at the chest in 51 the player holds Ofnir and no key and types "open chest".
(2) Drapnir "cannot be used as an ordinary ring": at 53 (it has a ringway) the player holds Drapnir and no ring and types "jump". (3) Death keeps the special objects except Ofnir and
Drapnir: the player holds Skalir (weapon slot), Skornir (shield slot), Grimnir (helmet slot), Ofnir and Drapnir and is killed by Thor. (4) The same for another character: Leer holds
the five objects and Thor, with a sword, asked by the player to attack him, kills him (a fight is a kill when the winner's total is 64 or more above the loser's). Lines start with QUEST."""
import os
from strategies._common import names
from strategies.s_objects import arrive, give, last, census

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    ofnir, drapnir, skornir, skalir, grimnir = code['ofnir'], code['drapnir'], code['skornir'], code['skalir'], code['grimnir']
    thor, leer = code['thor'], code['leer']
    pv = g.vars()['p$'][2]
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    def clear(n):
        for k in range(1, 13): g.set_c(n, k, 0)
        g.mem[pv + (n - 1) * 3 + 1] = 0
    # (1)
    yield ('#setvar', 'h', 52); yield ('#setvar', 'ph', 52); yield ('#setc', 1, 13, 52)
    yield 'go west'
    clear(1); give(g, 1, 4, ofnir); g.set_c(1, 20, 175)
    yield 'open chest'
    print('QUEST 1 Ofnir as a key at the chest in', g.h, '| op', g.num('op'), '|', last(g, 80), flush=True)
    clear(1); give(g, 1, 4, code['key']); g.set_c(1, 20, 175)
    yield 'open chest'
    print('QUEST 1 control with a key | op', g.num('op'), '|', last(g, 80), flush=True)
    # (2)
    yield ('#setvar', 'h', 52); yield ('#setvar', 'ph', 52); yield ('#setc', 1, 13, 52)
    yield 'go east'
    clear(1); give(g, 1, 4, drapnir); g.set_c(1, 20, 175)
    h0 = g.h
    yield 'jump'
    print('QUEST 2 Drapnir as a ring at', h0, '| now at', g.h, '|', last(g, 80), flush=True)
    clear(1); give(g, 1, 4, code['ring']); g.set_c(1, 20, 175)
    yield 'jump'
    print('QUEST 2 control with a ring | from', h0, 'now at', g.h, '|', last(g, 80), flush=True)
    # (3) the player dies
    for tr in range(4):
        yield from arrive(g, 52, keep=(thor,))
        yield ('#idle', 30)
        clear(1); clear(thor)
        give(g, 1, 1, skalir); give(g, 1, 2, skornir); give(g, 1, 3, grimnir); give(g, 1, 4, ofnir); give(g, 1, 5, drapnir)
        g.set_c(thor, 20, 255); g.set_c(1, 20, 40)
        before = {n: census(g)[c] for n, c in (('Ofnir', ofnir), ('Drapnir', drapnir))}
        yield 'attack thor'
        if 'kills you' in last(g, 200): break
    yield ('#idle', 300)
    print('QUEST 3 the player was killed | came back at', g.h, '| holds', [nm[t] for t in g.items()], '| Ofnir in the game', before['Ofnir'], '->', census(g)[ofnir],
          '| Drapnir', before['Drapnir'], '->', census(g)[drapnir], '|', last(g, 70), flush=True)
    # (4) Leer is killed
    for tr in range(10):
        yield from arrive(g, 52, keep=(thor, leer))
        yield ('#idle', 30)
        clear(1); clear(thor); clear(leer)
        give(g, leer, 1, skalir); give(g, leer, 2, skornir); give(g, leer, 3, grimnir); give(g, leer, 4, ofnir); give(g, leer, 5, drapnir)
        give(g, thor, 1, code['sword'])
        g.set_c(thor, 20, 255); g.set_c(leer, 20, 40); g.set_c(1, 20, 175)
        yield ('#setvar', 'la', 0)
        yield 'thor attack leer with sword'
        rep = last(g, 200)
        if 'refuses' not in rep: break
    yield ('#idle', 600)
    print('QUEST 4 Leer', 'was killed' if ('kills Leer' in rep or 'defeats Leer' in rep) else 'was not killed', '| Leer at', g.loc(leer), 'holds', [nm[t] for t in g.items(leer)], 'strength', g.c(leer, 20), '|', rep[-100:], flush=True)
