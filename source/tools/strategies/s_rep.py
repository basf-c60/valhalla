import os
R = int(os.environ.get('R', '40'))
def strategy(g):
    yield ('#freeze',)
    yield ('#quiet', 3, 4)
    yield ('#setvar', 'h', 5); yield ('#setc', 1, 13, 5)
    yield 'go east'
    for i in range(R):
        yield ('#quiet', 3, 4)
        yield ('#setc', 3, 13, g.h); yield ('#setc', 4, 13, g.h); yield ('#setc', 1, 20, 170)
        d = ['east', 'southeast', 'south', 'southwest', 'northeast'][i % 5]
        yield 'thor go ' + d
        print('REP', i, 'la', g.num('la'), 'ppc', g.mem[23621] + 256 * g.mem[23622], 'err', g.mem[23610], 'thorloc', g.loc(4), 'h', g.h, '|', repr(g.new_text[:90]), flush=True)
