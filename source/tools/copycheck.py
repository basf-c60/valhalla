import sys
"""Copy-editing checks on the documentation's own prose (skool comments and ref pages)."""
import re, sys
from spellchecker import SpellChecker

def prose_lines():
    out = []
    sk = open('game.skool').read().split('\n')
    para = []
    start = 0
    for i, l in enumerate(sk + ['']):
        if l.startswith(';') and l[1:].strip() and l[1:].strip() != '.':
            if not para:
                start = i + 1
            para.append(l[1:].strip())
            continue
        if para:
            text = ' '.join(para)
            if '#HTML[<code>' not in text and not text.startswith('Variable '):
                out.append(('skool', start, text))
            para = []
        if re.match(r'^[a-z* ]\d{5} ', l) and ';' in l:
            out.append(('skool', i + 1, l.split(';', 1)[1]))
    for name in ('game.ref', 'game-characters.ref', 'game-places.ref', 'game-objects.ref'):
        for i, l in enumerate(open(name).read().split('\n')):
            if l.startswith('[') or l.startswith('<tr><th') or re.match(r'^\w+=', l):
                continue
            out.append((name, i + 1, l))
    return out

def clean(t):
    t = re.sub(r'#HTML\[.*?\]', 'X', t)
    t = re.sub(r'<code>.*?</code>', 'X', t)
    t = re.sub(r'"[^"]*"', 'X', t)
    t = re.sub(r'</?(a|b|i|em|strong|span|sup|sub)(\s[^>]*)?>', '', t)
    t = re.sub(r'<[^>]+>', ' ', t)
    t = re.sub(r'#[A-Z]+(\([^)]*\))*(\[[^\]]*\])?\d*', 'X', t)
    cnt = iter(range(100000))
    t = re.sub(r'\b[A-Z]{2,}[A-Z0-9-]*\b|[A-Z]+\+\d', lambda m: 'Q%d' % next(cnt), t)
    t = re.sub(r'\bX\b', lambda m: 'Q%d' % next(cnt), t)
    t = re.sub(r"\b[A-Za-z]+\$(\(\))?|\$\(?\)?", lambda m: 'Q%d' % next(cnt), t)
    return t

lines = prose_lines()
for _l in open('game.skool'):
    _m = re.match(r'; Variable (\w+)', _l)
    if _m:
        known_vars = True
issues = []
spell = SpellChecker(language='en')
known = set('''fightdeath neighbour saveload chestask cthrow questorder exitplan exitplay objobs cthrow exitplan exitplay txt lok xlok defence walkthrough paperplay ringways tipshop playthrough misc randomised seedcount vinos valhalla midgard asgard skoolkit sjasmplus loki odin thor idun mary klepto hel boldir saga heimdal skadi
nidhogg felstrong skalir skornir grimnir drapnir ofnir valheim learmont jas legend tokenised vocabulary bytecode
rem usr syntad ioad priad fad tokad brkad gi gx gp gm glie geat geatp gdrink gdrinkp ggeto gget gdropo gdrop
garmd garmo gemb gfire gturn mdesc nloc rad dest strlen vars sprite sprites sna2skool skool skool2bin
fireball fireballs ringway interrupt pixel pixels attribute attributes stipple stippled stippling
mirrors multiplies plotted plotting uncommented unreferenced lookup redraws redrawing redraw redrawn
subroutine subroutines prepositions preposition rom frames ok etc rst ldi cpl ld jp jr djnz nop bc hl de ix iy af sp
xor lfsr dither unsupported pre recall tokens caps lowercase uppercase flagpole ripples ripple
te tb lc ln ca im ex so sc iv mt me la neg cx ct op wh sp fo pf ph lq vt ven pt ptv vtv
backwards renumbered hexadecimal ascii ink colour colours behaviour keypress keypresses headerless initialise opcode dov neighbouring capitalised centre vlogo vmc vdrive css html vocab sna skoolhtml'''.split())
varnames = set(re.findall(r'^; Variable (\w+)', open('game.skool').read(), re.M))
known |= {v.lower() for v in varnames}
for _l in open('game-vocab.ref'):
    for _w in re.findall(r"[A-Za-z']+", _l):
        known.add(_w.lower().strip("'").replace("'s", ''))
for src, n, t in lines:
    raw = t
    c = clean(t)
    if re.search(r"\b(we|our|us|my|I)\b", c) and not re.search(r'\bI register|\bI=|\bI key|my\b', raw):
        issues.append((src, n, 'first person', raw.strip()[:90]))
    if re.search(r"\b\w+n't\b|\b\w+'(ll|re|ve|d)\b|\bit's\b", c, re.I):
        issues.append((src, n, 'contraction', raw.strip()[:90]))
    if re.search(r'\S  +\S', raw.strip()) and src != 'skool':
        issues.append((src, n, 'double space', raw.strip()[:90]))
    if re.search(r'\b(\w+) \1\b', c, re.I) and not re.search(r'\b(\d+) \1\b', c):
        issues.append((src, n, 'repeated word', raw.strip()[:90]))
    if re.search(r' [,.;:](\s|$)', c):
        issues.append((src, n, 'space before punctuation', raw.strip()[:90]))
    if re.search(r'[a-z],[A-Za-z]', c):
        issues.append((src, n, 'no space after comma', raw.strip()[:90]))
    words = re.findall(r"[A-Za-z][a-z]+", c)
    for w in spell.unknown([w.lower() for w in words]):
        if w not in known and len(w) > 2:
            issues.append((src, n, 'spelling: ' + w, raw.strip()[:90]))

# every mention of a BASIC line in the pages and comments must link to the BASIC listing page
sys.path.insert(0, 'tools')
from linkify import basic_lines, basic_line_numbers
_valid = basic_line_numbers(open('game.skool').read().split('\n'))
for _name in ('game.ref', 'game-map.ref', 'game-characters.ref', 'game-places.ref', 'game-objects.ref'):
    for _i, _l in enumerate(open(_name).read().split('\n'), 1):
        if _l.startswith('['):
            continue
        if basic_lines(_l, _valid) != _l:
            issues.append((_name, _i, 'unlinked BASIC line', _l.strip()[:90]))
# a line holding only '.' is not a paragraph break in a ref file (blank lines are); it would show as a stray full stop
for _name in ('game.ref', 'game-map.ref', 'game-characters.ref', 'game-places.ref', 'game-objects.ref'):
    for _i, _l in enumerate(open(_name).read().split('\n'), 1):
        if _l.strip() == '.':
            issues.append((_name, _i, 'stray paragraph dot', _l))
seen = set()
for i in issues:
    key = (i[2], i[3])
    if key in seen:
        continue
    seen.add(key)
    print(*i, sep=' | ')
print('issues:', len(seen))
