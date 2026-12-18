"""PAUSE: the verb "pause" (line 6000). Steps: with a crowd at the start location, the world runs for FRAMES frames with nothing typed (control: events and
changes of the data are counted); then "pause" is typed and the world is left for FRAMES frames (nothing may happen: the BASIC program waits in lines 6030 and
6040); then a command ("go west") is typed (the game should go on and the move should be made); the events after that are counted. The data compared are all
character records (c$), all location records (m$) and p$. Lines start with PAUSE."""
import os
from strategies._common import names
from strategies.s_objects import last
FRAMES = int(os.environ.get('FRAMES', '4000'))

def snap(g):
    v = g.vars()
    return bytes(g.mem[v['c$'][2]:v['c$'][2] + 39 * 20]) + bytes(g.mem[v['m$'][2]:v['m$'][2] + 81 * 18]) + bytes(g.mem[v['p$'][2]:v['p$'][2] + 100 * 3])

def diffcount(a, b): return sum(1 for x, y in zip(a, b) if x != y)

def strategy(g):
    yield 'go east'
    for n in range(2, 14): yield ('#setc', n, 13, g.h)
    yield ('#setc', 1, 20, 175)
    s0 = snap(g); yield ('#run', FRAMES)
    t = g.new_text; s1 = snap(g)
    print('PAUSE control: running', FRAMES, 'frames | bytes of the data that changed', diffcount(s0, s1), '| sentences on the screen', len([x for x in t.split('.') if x.strip()]), '|', t[-80:], flush=True)
    yield ('#setc', 1, 20, 175)
    yield 'pause'
    print('PAUSE typed | pa', g.num('pa'), '|', last(g, 90), flush=True)
    s2 = snap(g); yield ('#run', FRAMES)
    t = g.new_text; s3 = snap(g)
    print('PAUSE paused: waited', FRAMES, 'frames | bytes of the data that changed', diffcount(s2, s3), '| new text', repr(t[-60:]), '| BASIC line', g.mem[23621] + 256 * g.mem[23622], flush=True)
    yield ('#setc', 1, 20, 175)
    h0 = g.h
    yield 'go west'
    print('PAUSE command typed | player moved from', h0, 'to', g.h, '| pa', g.num('pa'), '|', last(g, 90), flush=True)
    s4 = snap(g); yield ('#run', FRAMES)
    t = g.new_text; s5 = snap(g)
    print('PAUSE after the command: waited', FRAMES, 'frames | bytes of the data that changed', diffcount(s4, s5), '| sentences', len([x for x in t.split('.') if x.strip()]), '|', t[-60:], flush=True)
