"""Find routine entry points, callers and block boundaries; write work/routines.json."""
import json
from skoolkit.traceutils import disassemble

m = [0] * 16384 + list(open('work/mem.bin', 'rb').read())
instrs = {}
for l in open('work/code53350.txt'):
    a, k = l.split()
    a = int(a)
    t, s = disassemble(m, a, '', 'd', 'd')
    instrs[a] = (t, s, k)
for l in open('work/codeREM.txt'):
    a, k = l.split()
    a = int(a)
    t, s = disassemble(m, a, '', 'd', 'd')
    instrs[a] = (t, s, k)
inline = {}
for f in ('work/code53350.txt.inline',):
    for l in open(f):
        a, n = map(int, l.split())
        inline[a] = n

w = lambda a: m[a] + 256 * m[a + 1]
JT = {w(63453 + 2 * i): ("gfx", i + 1) for i in range(22)}
T2 = {w(58194 + 2 * i): ('t58194', i) for i in range(16)}
T3 = {w(64241 + 2 * i): ('t64241', i) for i in range(15)}
BASIC = {53363: 'syntad', 54413: 'ioad', 55019: 'priad', 63407: 'gi', 54749: 'brkad',
         23760: 'USR 23760', 23792: 'USR 23792', 23819: 'USR 23819', 65129: 'interrupt'}

callers = {}
jumps = {}
for a, (t, s, k) in instrs.items():
    op = t.split()[0]
    if op in ('CALL', 'JP', 'JR', 'DJNZ'):
        arg = t.split()[-1].split(',')[-1]
        if arg.isdigit():
            tg = int(arg)
            (callers if op == 'CALL' else jumps).setdefault(tg, []).append(a)

entries = set(callers) | set(BASIC)
for d in (JT, T2, T3):
    entries |= set(d)
entries |= {55414, 62747, 64333, 57128}
entries = {e for e in entries if e in instrs}
# also block starts after unconditional end where the next address is code not reached by fallthrough
ends = set()
for a, (t, s, k) in instrs.items():
    nxt = a + s + inline.get(a + s, 0)
    if t in ('RET', 'RETI') or (t.startswith('JP ') and ',' not in t) or (t.startswith('JR ') and ',' not in t) or t.startswith('JP (')  :
        if nxt in instrs:
            ends.add(nxt)
# A block start after an end only if no fallthrough into it
starts = sorted(entries)
info = {'instrs': {a: [t, s, k] for a, (t, s, k) in instrs.items()}, 'callers': callers, 'jumps': jumps,
        'entries': sorted(entries), 'starts': starts,
        'jt': {a: v for d in (JT, T2, T3) for a, v in d.items()}, 'basic': BASIC, 'inline': inline}
json.dump(info, open('work/routines.json', 'w'))
print('entries', len(entries), 'starts', len(starts))
