"""Measure the help test of line 6550. MODE=first: he is cleared before every help; success is seen as he=1 afterwards.
MODE=repeat: he is set to 1 before every help; success is any reply that is not 'Sorry..'."""
import os
MODE = os.environ.get('MODE', 'first'); N = int(os.environ.get('N', '60'))
def strategy(g):
    yield ('#freeze',)
    yield ('#quiet',)
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield 'go east'
    ok = 0; n = 0
    for i in range(N):
        yield ('#quiet',)
        yield ('#setvar', 'he', 0 if MODE == 'first' else 1)
        yield ('#setc', 1, 20, 170)
        yield 'help'
        t = g.new_text
        if MODE == 'first': s = g.num('he') == 1
        else: s = bool(t.strip()) and 'Sorry' not in t
        ok += s; n += 1
        print('HELP', MODE, i, 'ok' if s else 'sorry', 'he', g.num('he'), '|', repr(t[:70]), flush=True)
    print('RESULT help', MODE, 'success', ok, 'of', n, flush=True)
