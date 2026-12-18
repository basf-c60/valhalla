"""PRINT: the verbs "print", "noprint" and "copy" with a ZX Printer attached (the driver answers port 251 like a printer that is always ready and counts the bytes
written to it: the ROM sends 8 rows of 256 dot bytes for every printed line of text, 22 lines of 8 rows for COPY). Steps: with the printer attached (1) a command
before "print" (nothing should be sent); (2) "print", then a move that makes the game report events; (3) "noprint" and the same move again; (4) "copy".
The bytes sent to the printer are counted at each step. Lines start with PRINT. Also "pause": see s_pause.py."""
from strategies._common import names
from strategies.s_objects import last

def strategy(g):
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    g.tracer.printer = []
    def count(tag):
        n = len(g.tracer.printer); print('PRINT', tag, '| bytes sent to the printer so far', n, '| pf', g.num('pf'), '|', last(g, 70), flush=True); return n
    yield 'go east'
    count('go east, before print')
    yield 'look'
    count('look, before print')
    yield 'print'
    count('print')
    a = len(g.tracer.printer)
    yield 'go west'
    b = count('go west, after print')
    yield 'look'
    c = count('look, after print')
    yield 'noprint'
    d = count('noprint')
    yield 'go east'
    e = count('go east, after noprint')
    yield 'copy'
    f = count('copy')
    print('PRINT summary | bytes: after print and a move', b - a, '| look', c - b, '| after noprint and a move', e - d, '| copy', f - e, '| per text line', 8 * 257, '| COPY lines', 176, 'rows x 257 =', 176 * 257, flush=True)
