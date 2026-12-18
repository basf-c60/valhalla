"""Build game.ctl and game.skool for the Valhalla disassembly."""
import json, os, re, subprocess, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), 'tools'))
from symbols import SYM, GFX
from commenter import comment
import notes

ROOT = os.path.dirname(os.path.abspath(__file__))
mem = [0] * 16384 + list(open(os.path.join(ROOT, 'work/mem.bin'), 'rb').read())
info = json.load(open(os.path.join(ROOT, 'work/routines.json')))
ins = {int(a): v for a, v in info['instrs'].items()}
inline = {int(a): v for a, v in info['inline'].items()}
callers = {int(k): v for k, v in info['callers'].items()}
jt = {int(k): v for k, v in info['jt'].items()}
starts = sorted((set(info['starts']) | set(notes.EXTRA_STARTS)) - set(notes.NOT_STARTS))

titles = {}
for a in starts:
    titles[a] = notes.title_for(a, jt, callers)
for a, d in notes.DATA.items():
    titles[a] = (d[1], d[2])

def esc(s):
    return s.replace('\n', ' ')

out = []
w = out.append
w('@ 16384 start')
w('@ 16384 org')
w('@ 16384 set-handle-unsupported-macros=1')
# Loading screen
w('b 16384 Loading screen')
w('D 16384 The screen loaded from the "vlogo" block. #HTML[<br>]#SCR2(loading)')
w('B 16384,6144,32 Display file')
w('B 22528,768,32 Attribute file')
w('i 23296')

# Graphics command handlers start by checking the length of x$ (in A)
for _a, (_k, _n) in jt.items():
    if _k != 'gfx' or _a not in ins:
        continue
    _seq = sorted(x for x in ins if _a <= x < _a + 20)
    _seen_cp = False
    for _x in _seq[:6]:
        _t = ins[_x][0]
        if _t.startswith('CP ') and not _seen_cp and _x not in notes.COMMENTS:
            notes.COMMENTS[_x] = f'Is x$ {_t[3:]} characters long?'
            _seen_cp = True
        elif _t in ('JP NZ,56932', 'JP NC,56932') and _seen_cp and _x not in notes.COMMENTS:
            notes.COMMENTS[_x] = 'Return to BASIC if not' if 'NZ' in _t else 'Return to BASIC if it is too long'
            break
# Colour fills: describe the parameters loaded before calls to the fill routines
COLOURS = ['black', 'blue', 'red', 'magenta', 'green', 'cyan', 'yellow', 'white']
FILLS = {56634, 56637, 56640, 57131, 58287, 58290, 58285, 55917, 55914, 56841}
def attr_text(v):
    t = f'{COLOURS[v & 7]} ink on {COLOURS[(v >> 3) & 7]} paper'
    if v & 64:
        t = 'bright ' + t
    return t
_ss = sorted(ins)
for _i, _a in enumerate(_ss):
    _t = ins[_a][0]
    _m = re.fullmatch(r'LD (A|DE|HL),(\d+)', _t)
    if not _m or _a in notes.COMMENTS:
        continue
    _tgt = None
    for _b in _ss[_i + 1:_i + 5]:
        _tb = ins[_b][0]
        _mm = re.fullmatch(r'(?:CALL|JP) (\d+)', _tb)
        if _mm:
            _tgt = int(_mm.group(1))
            break
    if _tgt not in FILLS:
        continue
    _r, _v = _m.group(1), int(_m.group(2))
    if _r == 'A':
        if _tgt in (55917, 55914, 56841):
            continue
        notes.COMMENTS[_a] = f'A={_v}: {attr_text(_v)}'
    elif _r == 'DE':
        notes.COMMENTS[_a] = f'D={_v // 256} rows, E={_v % 256} columns'
    else:
        notes.COMMENTS[_a] = f'H=row {_v // 256}, L=column {_v % 256}'
prev_of = {}
_sorted = sorted(ins)
for i, a_ in enumerate(_sorted):
    if i and _sorted[i - 1] + ins[_sorted[i - 1]][1] + inline.get(_sorted[i - 1] + ins[_sorted[i - 1]][1], 0) == a_:
        prev_of[a_] = ins[_sorted[i - 1]][0]
def prev_text(a_):
    return prev_of.get(a_)
code_bytes = set()
for s_, (t_, size_, k_) in ins.items():
    code_bytes.update(range(s_, s_ + size_))

# Self-modifying code: which instructions have operands written by others
import re as _re
_starts_sorted = sorted(ins)
import bisect as _bisect
def _containing(addr):
    i = _bisect.bisect_right(_starts_sorted, addr) - 1
    if i >= 0:
        s0 = _starts_sorted[i]
        if s0 <= addr < s0 + ins[s0][1]:
            return s0
    return None
patched_by = {}
patch_target = {}
for _a, (_t, _s, _k) in ins.items():
    _m = _re.fullmatch(r'LD \((\d+)\),(A|HL|BC|DE|IX|IY|SP)', _t)
    if _m:
        _n = int(_m.group(1))
        _c = _containing(_n)
        if _c is not None and _c != _a:
            patched_by.setdefault(_c, []).append(_a)
            patch_target[_a] = (_c, _m.group(2))

def emit_code(b, end):
    ttl, desc = titles.get(b) or notes.title_for(b, jt, callers)
    w(f'c {b} {ttl}')
    w(f'D {b} {esc(desc)}')
    for r in notes.REGS.get(b, []):
        w(f'R {b} {r}')
    for addr in sorted(x for x in ins if b <= x < end):
        txt = ins[addr][0]
        c = notes.COMMENTS.get(addr) or comment(addr, txt, titles, prev_text(addr), code=code_bytes)
        w(f'  {addr} {esc(c)}')
        n = inline.get(addr + ins[addr][1])
        if n:
            p = addr + ins[addr][1]
            w(f'B {p},{n} {notes.inline_comment(ins[addr][0], p, n, mem)}')

# BASIC program, line by line
listing = {}
for l in open(os.path.join(ROOT, 'work/vdrive_condensed.txt')):
    m = re.match(r'\s*(\d+) (.*)', l.rstrip('\n'))
    if m:
        listing[int(m.group(1))] = m.group(2)
a = 23755
first = True
while a < 44378:
    n = mem[a] * 256 + mem[a + 1]
    L = mem[a + 2] + 256 * mem[a + 3]
    text = listing.get(n, '')
    if n == 1:
        w(f'@ {a} org')
        notes.basic_line1(w, a, L, emit_code)
    else:
        w(f'b {a} BASIC line {n}')
        t = text.replace('{', '(').replace('}', ')')
        w(f'D {a} #HTML[<code>{notes.html(str(n) + " " + t)}</code>]')
        if n in notes.BASIC_NOTES:
            w(f'D {a} {notes.BASIC_NOTES[n]}')
        w(f'B {a},4 Line number {n} and length {L}')
        if L > 0:
            w(f'B {a+4},{L},16')
    a += 4 + L

# Variables
a = 44378
while a < 52211:
    b = mem[a]
    t = b >> 5
    nm = chr((b & 31) + 96)
    if t == 3:
        size = 6; full = nm; kind = 'number'
    elif t == 5:
        j = a + 1
        while mem[j] < 128:
            j += 1
        full = nm + ''.join(chr(x) for x in mem[a + 1:j]) + chr(mem[j] - 128)
        size = j + 6 - a; kind = 'number'
    elif t == 2:
        size = 3 + mem[a + 1] + 256 * mem[a + 2]; full = nm + '$'; kind = 'string'
    elif t == 4:
        size = 3 + mem[a + 1] + 256 * mem[a + 2]; full = nm + '()'; kind = 'numeric array'
    elif t == 6:
        size = 3 + mem[a + 1] + 256 * mem[a + 2]; full = nm + '$()'; kind = 'character array'
    elif t == 7:
        size = 19; full = nm; kind = 'FOR-NEXT control variable'
    else:
        break
    size = min(size, 52211 - a)
    desc = notes.VARS.get(full, '')
    if not desc and kind == 'number':
        vb = mem[a + size - 5:a + size]
        if vb[0] == 0 and vb[4] == 0:
            val = vb[2] + 256 * vb[3]
            if vb[1] == 255:
                val -= 65536
            used_goto = any(re.search(r'GO (SUB|TO) ' + re.escape(full) + r'\b', t) for t in listing.values())
            if val in notes.DATA:
                desc = f'Holds the address of the {notes.DATA[val][1][0].lower() + notes.DATA[val][1][1:]} (#R{val}), for use with PEEK.'
            elif val in titles and val >= 23760:
                desc = f'Holds the address of #R{val}, for use with USR.'
            elif 53350 <= val < 54413:
                desc = f'Holds the address of the {SYM.get(val, "workspace")} (#R{val}), for use with PEEK and POKE.'
            elif used_goto and val in listing:
                desc = f'Holds {val}: GO SUB {full} or GO TO {full} goes to line {val}.'
            elif re.fullmatch(r'[klz]\d|[loz]', full) and 0 <= val <= 20:
                desc = f'The number {val}, kept in a variable to save memory (a reference to a variable takes less space than the number itself).'
            else:
                desc = f'Holds {val} when the game is loaded.'
    w(f'b {a} Variable {full} ({kind})')
    if desc:
        w(f'D {a} {desc}')
    notes.var_body(w, a, size, full, kind, mem)
    a += size
w('i 52211')

# Machine code block
blocks = sorted(set(starts) | set(notes.DATA))
code_bytes = set()
for s, (txt, size, k) in ins.items():
    if s >= 53350:
        code_bytes.update(range(s, s + size))
for s, n in inline.items():
    code_bytes.update(range(s, s + n))
# data blocks: gaps not covered by code
gap_starts = []
prev_code = True
for addr in range(53350, 65536):
    is_code = addr in code_bytes
    if not is_code and prev_code:
        gap_starts.append(addr)
    if is_code and not prev_code and addr > 53350:
        gap_starts.append(addr)
    prev_code = is_code
for g in gap_starts:
    if g not in notes.DATA and g not in blocks:
        blocks.append(g)
blocks = sorted(set(b for b in blocks if b >= 53350))

def block_end(i):
    return blocks[i + 1] if i + 1 < len(blocks) else 65536

for i, b in enumerate(blocks):
    end = block_end(i)
    if b == 53350:
        w('@ 53350 org')
    if b in notes.DATA:
        typ, ttl, desc, body = notes.DATA[b]
        w(f'{typ} {b} {ttl}')
        if desc:
            w(f'D {b} {esc(desc)}')
        for line in body(b, end, mem):
            w(line)
        continue
    if b not in code_bytes:
        refs_ = sorted({x for x, v in ins.items() if any(str(y) in re.findall(r'\((\d+)\)', v[0]) for y in range(b, end))})
        ttl, desc = notes.gap_title(b, end, mem)
        if refs_:
            owners_ = sorted({max(s_ for s_ in blocks if s_ <= r_) for r_ in refs_})
            ttl = "Variables for the fighting pose routines" if b == 63608 else "Variables"
            desc = 'Used by ' + ', '.join(f'#R{o_}' for o_ in owners_) + '.'
            if len(owners_) == 1:
                ttl = 'Variables for ' + (titles.get(owners_[0]) or notes.title_for(owners_[0], jt, callers))[0][0].lower() + (titles.get(owners_[0]) or notes.title_for(owners_[0], jt, callers))[0][1:]
        w(f'b {b} {ttl}')
        w(f'D {b} {esc(desc)}')
        for line in notes.gap_body(b, end, mem):
            w(line)
        continue
    ttl, desc = titles.get(b) or notes.title_for(b, jt, callers)
    w(f'c {b} {ttl}')
    w(f'D {b} {esc(desc)}')
    for r in notes.REGS.get(b, []):
        w(f'R {b} {r}')
    for addr in sorted(x for x in ins if b <= x < end):
        txt = ins[addr][0]
        c = notes.COMMENTS.get(addr) or comment(addr, txt, titles, prev_text(addr), code=code_bytes)
        if addr in patch_target and addr not in notes.COMMENTS:
            _c, _r = patch_target[addr]
            c = f'Write {_r} into the instruction at {_c} (self-modifying code)'
        if addr in patched_by and not any(k in c for k in ('operand', 'self-modifying', 'written', 'replaced', 'see ')):
            c += ' (operand changed by ' + ', '.join(str(x) for x in sorted(set(patched_by[addr]))[:4]) + ')'
        w(f'  {addr} {esc(c)}')
        n = inline.get(addr + ins[addr][1])
        if n:
            p = addr + ins[addr][1]
            w(f'B {p},{n} {notes.inline_comment(ins[addr][0], p, n, mem)}')
    # data inside a code block (gaps)
open(os.path.join(ROOT, 'game.ctl'), 'w').write('\n'.join(out) + '\n')
with open(os.path.join(ROOT, 'game.skool'), 'w') as f:
    subprocess.run(['sna2skool.py', '-c', os.path.join(ROOT, 'game.ctl'), os.path.join(ROOT, 'work/loaded.z80')],
                   stdout=f, check=True, stderr=subprocess.DEVNULL)
from linkify import linkify
linkify(os.path.join(ROOT, 'game.skool'))
print('blocks', len(blocks))

# Vocabulary table (from d$ in the variables area) for the Vocabulary page
def vocab_rows():
    a = 45024
    dims = mem[a + 3]
    n = mem[a + 4] + 256 * mem[a + 5]
    L = mem[a + 6] + 256 * mem[a + 7]
    base = a + 8
    rows = []
    for i in range(n):
        e = mem[base + i * L: base + (i + 1) * L]
        ln = e[0]
        word = ''.join(chr(c) for c in e[1:1 + ln]) if 0 < ln < L else ''
        if word.strip() and all(32 <= ord(c) < 127 for c in word):
            rows.append((i + 1, word.strip()))
    return rows
rows = vocab_rows()
with open(os.path.join(ROOT, 'game-vocab.ref'), 'w') as f:
    f.write('[VocabTable]\n#TABLE(default,centre,,centre,,centre,)\n{ =h Code | =h Word | =h Code | =h Word | =h Code | =h Word }\n')
    for i in range(0, len(rows), 3):
        cells = []
        for code, word in rows[i:i + 3]:
            cells += [str(code), word.replace('|', '')]
        while len(cells) < 6:
            cells += ['', '']
        f.write('{ ' + ' | '.join(cells) + ' }\n')
    f.write('TABLE#\n')
print('vocabulary words', len(rows))

# Command dispatch table: verbs go to line 50*v-4000 (line 5455), commands to 50*sc-700 (line 100)
basic_lines = sorted(listing)
def first_line(n):
    for x in basic_lines:
        if x >= n:
            return x
words = dict(rows)
with open(os.path.join(ROOT, 'game-vocab.ref'), 'a') as f:
    f.write('\n[CommandsTable]\n#TABLE(default,centre,,centre,centre)\n{ =h Word | =h Code | =h GO TO | =h First line }\n')
    for code in range(101, 125):
        if code in words:
            t = 50 * code - 4000
            f.write(f'{{ {words[code]} | {code} | {t} | {first_line(t)} }}\n')
    f.write('TABLE#\n\n[SpecialTable]\n#TABLE(default,centre,,centre,centre)\n{ =h Word | =h Code | =h GO TO | =h First line }\n')
    for code in range(132, 147):
        if code in words:
            t = 50 * code - 700
            f.write(f'{{ {words[code]} | {code} | {t} | {first_line(t)} }}\n')
    f.write('TABLE#\n')

# Counts taken from the generated files
skool = open(os.path.join(ROOT, 'game.skool')).read().split('\n')
ref = open(os.path.join(ROOT, 'game.ref')).read()
n_code = sum(1 for l in skool if l.startswith('c'))
n_data = sum(1 for l in skool if l[:1] in 'bwt' and l[1:6].isdigit())
n_instr = sum(1 for a in ins)
executed_real = {int(l.split()[0]) for l in open(os.path.join(ROOT, 'work/map.txt')) if l.strip()}
n_exec = sum(1 for a in ins if a in executed_real)
n_comm = sum(1 for l in skool if re.match(r'^[c* ]\d{5} ', l) and int(l[1:6]) in ins and ';' in l and l.split(';', 1)[1].strip())

# The BASIC listing page: every line of the program with its comment, grouped by routine
import html as _h
from linkify import link_text, addresses, basic_lines as link_basic
BASIC_SECTIONS = [
    (10, 'Credit and the graphics subroutine'), (30, 'User-defined functions'),
    (100, 'The parser and the rude-word scene'), (200, 'Asking another character to act'),
    (600, 'The commands l and r'), (1055, 'The verb go'), (1102, 'The verb offer (buying from a character)'),
    (1201, 'The verbs get and take'), (1351, 'The verbs hit, attack and kill'), (1402, 'The verb drop'),
    (1452, 'The verb throw'), (1505, 'The verb jump'), (1605, 'The verb put'), (1705, 'The verb drink'),
    (1752, 'The verb give'), (1805, 'The verb buy'), (1856, 'The verb sell'), (1905, 'The verb eat'),
    (1955, 'The verb open'), (2002, 'The verb summon'), (2102, 'The verbs close and shut'),
    (2150, 'The verbs unlock and lock'), (2900, 'A sentence that makes no sense'),
    (3110, 'Objects carried by a character (bput and bget)'), (3210, 'Objects on the floor (mput, mget and mfi)'),
    (3320, 'Listing what a character carries (blist)'), (3355, 'Strength (csa and css)'),
    (3410, 'Money (moba, mobs, moma and moms)'), (3610, 'Locations: position, properties, exits (mprop, mnex and cango)'),
    (3902, 'Describing a location (mdesc)'), (3980, 'Printing an error message (de)'),
    (4010, 'Random actions of the other characters'), (5007, 'Printing text (np and pr)'),
    (5105, 'The player arrives at a location (nloc)'), (5205, 'Entry places (efi)'),
    (5300, 'Klepto steals an object'), (5405, 'Carrying out a verb (dov)'),
    (5500, 'Arrivals and departures of the other characters'), (5610, 'Death (die)'),
    (5655, 'Fighters take their places (gap)'), (5705, 'A character leaves or arrives (dep and arr)'),
    (5900, 'Special commands (l, r, pause, save, list, who, load, print, copy and what)'),
    (6500, 'Describing a location and its exits'), (6550, 'The help command'),
    (6610, 'The condition of a character'), (6999, 'A lone RETURN'), (7010, 'Drawing the scenery (gter)'),
    (7050, 'Building graphics commands'), (8100, 'The main loop'), (9800, 'Start of the program'),
    (9901, 'The error messages'),
]
def basic_section(n):
    cur = None
    for s, title in BASIC_SECTIONS:
        if s <= n: cur = (s, title)
    return cur
_addrs = addresses(open(os.path.join(ROOT, 'game.skool')).read().split('\n'))
def _fp(a):
    b = mem[a:a + 5]
    return (b[2] + 256 * b[3]) if b[0] == 0 and b[1] == 0 else None
def _note(n):
    return link_basic(link_text(_h.escape(notes.BASIC_NOTES.get(n, ''), quote=False), _addrs), set(line_addr) - {1})
line_addr = {}
a_ = 23755
while a_ < 44378:
    n_ = mem[a_] * 256 + mem[a_ + 1]
    line_addr[n_] = a_
    a_ += 4 + mem[a_ + 2] + 256 * mem[a_ + 3]
varinfo = {}
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import vars as _V
for _k, _v in _V.parse(bytes(mem)).items():
    if len(_v) >= 3 and _v[1] == 'num':
        varinfo[_k] = _fp(_v[2])
NUMBER_NAMES = ['l', 'o', 'z'] + ['k%d' % i for i in range(3, 10)] + ['l%d' % i for i in range(0, 10)] + ['z0', 'co', 'ww', 'bs', 'lc', 'ln', 'mb', 'con', 'mt', 'me', 'nn', 'ne', 'ea', 'se', 'ss', 'sw', 'we', 'nw']
LABEL_NAMES = ['gx', 'gp', 'gm', 'mo', 'np', 'pr', 'lf', 'dov', 'rf', 'de', 'synt', 'ver', 'bput', 'bget', 'mput', 'mget', 'mfi', 'blist', 'csa', 'css', 'moba', 'mobs', 'moma', 'moms', 'mprop', 'mnex', 'cango', 'mdesc', 'md2', 'rep', 'rp2', 'v0', 'gap', 'nloc', 'efi', 'die', 'dep', 'arr', 'mx', 'gter', 'glie', 'geat', 'geatp', 'gdrink', 'gdrinkp', 'ggeto', 'gget', 'gdropo', 'gdrop', 'garmd', 'garmo', 'gemb', 'gfire', 'gturn']
with open(os.path.join(ROOT, 'game-basic.ref'), 'w') as f:
    f.write('[BasicListingContent]\n')
    f.write('<p>This is the whole BASIC program, one row for each line, in line-number order and grouped by routine. '
            'The first column links to the line in the data blocks, where the tokenised bytes are. The second column is the '
            'line as the game lists it, and the third says what it does. Line 1 holds the machine code and is described '
            'in the routines. A name that stands for a number or a line (such as <code>l</code> or <code>de</code>) is '
            'explained in the key at the end of this page.</p>\n')
    f.write('<h3>Contents</h3>\n<ul class="basic-toc">\n')
    secs = []
    for s, title in BASIC_SECTIONS:
        nxt = [x for x in sorted(line_addr) if x >= s]
        secs.append((s, title))
    ordered = sorted(n for n in line_addr if n != 1)
    for s, title in secs:
        members = [n for n in ordered if basic_section(n) and basic_section(n)[0] == s]
        if members:
            f.write(f'<li><a href="#s{s}">{_h.escape(title, quote=False)}</a> ({('line %d' % members[0]) if members[0] == members[-1] else ('lines %d to %d' % (members[0], members[-1]))})</li>\n')
    f.write('<li><a href="#key">Key to the names used in the listing</a></li>\n</ul>\n')
    cur = None
    for n in ordered:
        s = basic_section(n)
        if s != cur:
            if cur is not None: f.write('</table>\n')
            cur = s
            f.write(f'<h3 id="s{s[0]}">{_h.escape(s[1], quote=False)}</h3>\n<table class="default basic">\n<tr><th>Line</th><th>Statement</th><th>What it does</th></tr>\n')
        text = listing.get(n, '')
        f.write(f'<tr id="l{n}"><td>#R{line_addr[n]}({n})</td><td><code>{notes.html(text)}</code></td><td>{_note(n)}</td></tr>\n')
    if cur is not None: f.write('</table>\n')
    f.write('<h3 id="key">Key to the names used in the listing</h3>\n')
    f.write('<p>The program keeps many small numbers in variables. The values below are read from the variables area of the loaded game.</p>\n')
    f.write('<table class="default"><tr><th>Name</th><th>Value</th><th>Name</th><th>Value</th><th>Name</th><th>Value</th><th>Name</th><th>Value</th></tr>\n')
    cells = [(k, varinfo[k]) for k in NUMBER_NAMES if varinfo.get(k) is not None]
    for i in range(0, len(cells), 4):
        row = cells[i:i + 4]
        f.write('<tr>' + ''.join(f'<td><code>{k}</code></td><td>{v}</td>' for k, v in row) + '<td></td><td></td>' * (4 - len(row)) + '</tr>\n')
    f.write('</table>\n')
    f.write('<p>Other variables hold the number of a line, so that <code>GO SUB de</code> calls a routine by name. The table gives the line each one holds and the first line of the program at or after it (which is where the call lands).</p>\n')
    f.write('<table class="default"><tr><th>Name</th><th>Holds</th><th>Lands on</th><th>What is there</th></tr>\n')
    for k in LABEL_NAMES:
        v = varinfo.get(k)
        if v is None: continue
        land = first_line(v)
        short = notes.BASIC_NOTES.get(land, '')
        short = short.split('. ')[0]
        f.write(f'<tr><td><code>{k}</code></td><td>{v}</td><td><a href="#l{land}">{land}</a></td><td>{link_text(_h.escape(short, quote=False), _addrs)}</td></tr>\n')
    f.write('</table>\n')

# The Characters page: the table and every measured figure come from the memory image and the logs in work/charobs
import charpage
with open(os.path.join(ROOT, 'game-characters.ref'), 'w') as f:
    f.write(charpage.build())
import mappage
with open(os.path.join(ROOT, 'game-places.ref'), 'w') as f:
    f.write('[MapContent]\n' + mappage.build())
import objpage
with open(os.path.join(ROOT, 'game-objects.ref'), 'w') as f:
    f.write('[ObjectsContent]\n' + objpage.build())

n_bugs = len(re.findall(r'^\[Bug:', ref, re.M))
n_facts = len(re.findall(r'^\[Fact:', ref, re.M))
n_lines = sum(1 for l in skool if l.startswith('; BASIC line'))
n_vars = sum(1 for l in skool if l.startswith('; Variable '))
with open(os.path.join(ROOT, 'game-vocab.ref'), 'a') as f:
    n_exec_real = sum(1 for a in ins if a in executed_real)
    f.write(f'\n[NInstr]\n{n_instr:,}\n\n[NExec]\n{n_exec_real:,}\n')
n_blocks = n_code + n_data
n_basic = len(ordered)
n_basic_noted = sum(1 for n in ordered if _note(n).strip())
assert n_basic_noted == n_basic, (n_basic_noted, n_basic)
assert n_comm == n_instr, (n_comm, n_instr)
n_chars = 38   # characters 2 to 39 of c$ (character 1 is the player)

# The front page: hero, counts and cards, then the index groups
cards = [
    ('reference/overview.html', 'Overview',
     'What the game is, how the BASIC program and the machine code share the work, and the memory map.'),
    ('reference/characters.html', 'Characters and how they behave',
     f'The {n_chars} other characters: who follows the player, who fights and who gives, with the odds behind each rule.'),
    ('reference/map.html', 'The map',
     'The 81 locations: how the region and the picture are decided, who owns a place, and which exits need an object or a character.'),
    ('reference/objects.html', 'Objects',
     'What each object is good for, where it starts, what uses objects up, and how rings and ringways work.'),
    ('maps/routines.html', 'Browse the code',
     'Every routine, with its purpose, inputs and outputs, and a comment on each instruction.'),
    ('reference/basic_listing.html', 'The BASIC program',
     f'All {n_basic} lines of the BASIC program, each with a note on what it does.'),
    ('reference/bugs.html', 'Bugs',
     f'The {n_bugs} faults in the original, each confirmed in the simulator or traced in the code.'),
    ('reference/facts.html', 'Trivia',
     f'The {n_facts} odd facts about the program, checked against the code or in the simulator.'),
    ('graphics/pictures.html', 'Pictures',
     'The characters, objects, terrains and buildings, drawn by the game\'s own graphics code, with three recorded animations and the map.'),
]
stats = [(n_blocks, 'blocks titled and described'), (n_comm, 'instruction comments'), (n_facts, 'trivia entries'),
         (n_bugs, 'bugs in the original'), (n_basic, 'BASIC lines explained')]
with open(os.path.join(ROOT, 'game-vocab.ref'), 'a') as f:
    f.write('\n[Template:home]\n<div class="hero">\n<h1 class="page-title">Valhalla, taken apart</h1>\n')
    f.write('<p class="lede">An annotated disassembly of <em>Valhalla</em> (Legend, 1983) for the ZX Spectrum: an adventure in '
            f'Norse myth in which {n_chars} other characters act on their own while the player types. Most of the game is a BASIC '
            'program; machine code runs the line editor, the parser and the animated pictures. Every routine is titled and '
            'explained, and every instruction and every BASIC line is commented.</p>\n<ul class="stats">\n')
    for n, label in stats:
        f.write(f'<li><b>{n:,}</b><span>{label}</span></li>\n')
    f.write('</ul>\n</div>\n<div class="cards">\n')
    for href, title, text in cards:
        f.write(f'<a class="card" href="{href}"><strong>{title}</strong><span>{text}</span></a>\n')
    f.write('</div>\n<# foreach($section,sections) #>\n<div class="section-header">{$section[header]}</div>\n<ul class="index-list">\n'
            '<# foreach($item,$section[items]) #>\n<li><a href="{$item[href]}">{$item[link_text]}</a>{$item[other_text]}</li>\n'
            '<# endfor #>\n</ul>\n<# endfor #>\n')
print('counts', n_blocks, n_code, n_data, n_instr, n_comm, n_bugs, n_facts, n_basic)
