"""Combine executed addresses with static branch following to map code."""
import sys
from skoolkit.traceutils import disassemble
from skoolkit.snapshot import Snapshot

mem = [0] * 16384 + list(open('work/mem.bin', 'rb').read())
execd = {int(l.split()[0]) for l in open(sys.argv[1])}
LO, HI = int(sys.argv[2]), int(sys.argv[3])

def length_and_targets(addr):
    """Return (length, targets, falls_through) for the instruction at addr."""
    op = mem[addr]
    text, size = disassemble(mem, addr, '', 'd', 'd')
    targets = []
    falls = True
    t = text.split()
    mnem = t[0]
    if mnem in ('JP', 'JR', 'CALL', 'DJNZ'):
        arg = t[-1].split(',')[-1]
        if arg.isdigit():
            targets.append(int(arg))
        elif arg.startswith('$'):
            targets.append(int(arg[1:], 16))
        if mnem in ('JP', 'JR') and ',' not in text and not arg.startswith('('):
            falls = False
        if arg.startswith('('):
            falls = False
    if mnem == 'RET' and len(t) == 1:
        falls = False
    if mnem == 'RETI' or mnem == 'RETN':
        falls = False
    if mnem == 'RST':
        n = t[1]
        targets.append(int(n[1:], 16) if n.startswith('$') else int(n))
    return size, targets, falls, text

INLINE = {56027: 6, 56286: 6, 57040: 4, 57463: 3, 57670: 2}
inline_data = {}
code = set()
work = [a for a in execd if LO <= a < HI]
seen = set()
while work:
    a = work.pop()
    while LO <= a < HI and a not in seen:
        seen.add(a)
        size, targets, falls, text = length_and_targets(a)
        for b in range(a, a + size):
            code.add(b)
        if text.startswith('CALL') and ',' not in text and targets and targets[0] in INLINE:
            n = INLINE[targets[0]]
            inline_data[a + size] = n
            for b in range(a + size, a + size + n):
                code.add(b)
            a += n
        for tg in targets:
            if LO <= tg < HI and tg not in seen:
                work.append(tg)
        if not falls:
            break
        a += size

starts = sorted(seen)
with open(sys.argv[4], 'w') as f:
    for a in starts:
        f.write(f'{a} {"E" if a in execd else "S"}\n')
with open(sys.argv[4] + '.inline', 'w') as f:
    for a in sorted(inline_data):
        f.write(f'{a} {inline_data[a]}\n')
print('instructions', len(starts), 'executed', len([a for a in starts if a in execd]), 'code bytes', len(code))
