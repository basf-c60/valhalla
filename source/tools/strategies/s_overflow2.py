"""Controls for the container-overflow claim. SCEN=C: full floor of six plain objects, no container, drop a
seventh. SCEN=F: closed chest plus five plain objects (full floor), drop a seventh object on the floor."""
import os
SCEN = os.environ.get('SCEN', 'C')
PLAIN = [(70, 1), (96, 2), (71, 3), (77, 4), (87, 5), (85, 6)]
def slots(g, h):
    m = g.vars()['m$'][2] + (h - 1) * 18
    return [(g.mem[m + 5 + 2*i], g.mem[m + 6 + 2*i]) for i in range(6)]
def strategy(g):
    yield ('#freeze',)
    yield ('#quiet',)
    for k, code in [(4, 80), (5, 66), (6, 69), (7, 72), (8, 82)]: yield ('#setc', 1, k, code)
    yield ('#poke', 47864, 120)
    h = 52 if SCEN == 'C' else 51
    m = g.vars()['m$'][2] + (h - 1) * 18
    if SCEN == 'C':
        for i, (c, p) in enumerate(PLAIN):
            yield ('#poke', m + 5 + 2*i, c); yield ('#poke', m + 6 + 2*i, p)
        yield ('#setvar', 'h', 53); yield ('#setc', 1, 13, 53)
        yield 'go west'
    else:
        keep = [(70, 1), (68, 17), (96, 2), (71, 3), (77, 4), (87, 5)]
        for i, (c, p) in enumerate(keep):
            yield ('#poke', m + 5 + 2*i, c); yield ('#poke', m + 6 + 2*i, p)
        yield ('#setvar', 'h', 52); yield ('#setc', 1, 13, 52)
        yield 'go west'
    print('at', g.h, 'floor', slots(g, g.h), flush=True)
    for w in ['lightning', 'skornir', 'grimnir']:
        yield ('#quiet',)
        yield 'drop %s' % w
        print('drop', w, '| floor', slots(g, g.h), '| err', g.mem[23610], 'ppc', g.mem[23621] + 256 * g.mem[23622], '|', g.new_text[:100], flush=True)
