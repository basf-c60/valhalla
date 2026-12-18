"""RECOVER: after the crash of line 5310 (error 3, Subscript wrong: an ordinary object put in a full chest) the hints say GO TO 6800 carries on. The
crash is made as in s_overflow3.py; then the keys G, 6, 8, 0, 0 and ENTER are pressed at the report (G is the GO TO keyword in the editor's K mode),
and the next game commands are typed. The error number, the line that stopped, the screen and the replies are printed. Lines start with RECOVER."""
from strategies.s_overflow import B, WORDS_B
from strategies.s_objects import census

def strategy(g):
    yield ('#freeze',)
    yield ('#quiet',)
    for k, code in B: yield ('#setc', 1, k, code)
    yield ('#setc', 1, 4, 79)
    yield ('#poke', 47864, 250)
    yield ('#setvar', 'h', 52); yield ('#setc', 1, 13, 52)
    yield 'go west'
    yield ('#quiet',)
    yield 'open chest'
    for w in WORDS_B:
        yield ('#quiet',)
        yield 'put %s in chest' % w
        if g.mem[23610] != 255: break
    print('RECOVER put', w, flush=True)
    ppc = g.mem[23621] + 256 * g.mem[23622]
    print('RECOVER after the crash | ERR_NR', g.mem[23610], '| line', ppc, '| screen', ' / '.join(r for r in g.rows() if r.strip())[:200], flush=True)
    esp = g.mem[23613] + 256 * g.mem[23614]
    print('RECOVER bytes from ERR_SP', esp, list(g.mem[esp:esp + 30]), '| NEWPPC', g.mem[23618] + 256 * g.mem[23619], 'stmt', g.mem[23620], '| PPC', g.mem[23621] + 256 * g.mem[23622], 'SUBPPC', g.mem[23623], flush=True)
    seen = []
    def hook(gg):
        st = (gg.mem[23621] + 256 * gg.mem[23622], gg.mem[23623], gg.mem[23618] + 256 * gg.mem[23619], gg.mem[23620], gg.mem[23610])
        if not seen or seen[-1][1] != st: seen.append((gg.frames, st))
    g.hook = hook
    yield ('#keys', ['g', '6', '8', '0', '0', '\n'])
    yield ('#run', 200)
    ppc = g.mem[23621] + 256 * g.mem[23622]
    print('RECOVER after GO TO 6800 | ERR_NR', g.mem[23610], '| line', ppc, '| screen', ' / '.join(r for r in g.rows() if r.strip())[:240], flush=True)
    for fr, st in seen[:40]: print('RECOVER trace frame', fr, '(PPC, SUBPPC, NEWPPC, NSPPC, ERR_NR) =', st, flush=True)
    g.hook = None
    return
    for cmd in ('go east', 'go west', 'get jewel'):
        yield cmd
        print('RECOVER typed', cmd, '| ERR_NR', g.mem[23610], '| at', g.h, '|', g.new_text.strip()[-120:], flush=True)
