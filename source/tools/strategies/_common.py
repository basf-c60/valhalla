"""Helpers shared by the character-behaviour measurements."""
import re
def names(g):
    out = {}
    for code in range(1, 100):
        base = 45024 + 8 + (code - 1) * 11
        ln = g.mem[base]
        out[code] = ''.join(chr(c) for c in g.mem[base + 1:base + 1 + ln])
    return out
def sentences(text):
    return [s.strip() for s in re.split(r'(?<=[.!?])\s+', text) if s.strip()]
def stable(g, want):
    """Read the location variable h only when the BASIC program is not in the middle of a line that borrows it (line 5520
    sets h to the location of a character for a moment)."""
    for _ in range(12):
        if g.h == want: return
        yield ('#run', 7)
