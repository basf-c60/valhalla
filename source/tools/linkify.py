"""Turn bare addresses in skool comments into #R macros."""
import re

def addresses(lines):
    addrs = set()
    for l in lines:
        m = re.match(r'^[a-z@* ]?(\d{5})\s', l)
        if m and not l.startswith(';'):
            addrs.add(int(m.group(1)))
    return addrs

SKIP = re.compile(r'#HTML\[.*?\]|<code>.*?</code>|"[^"]*"|#R\d+|#LINK\([^)]*\)\([^)]*\)|USR \d+|CODE \d+,\d+')

def link_text(text, addrs):
    out = []
    pos = 0
    for m in SKIP.finditer(text):
        out.append(_link(text[pos:m.start()], addrs))
        out.append(m.group(0))
        pos = m.end()
    out.append(_link(text[pos:], addrs))
    return ''.join(out)

def _link(seg, addrs):
    def rep(m):
        n = int(m.group(2))
        pre = m.group(1)
        before = seg[max(0, m.start(2) - 2):m.start(2)]
        after = seg[m.end(2):m.end(2) + 1]
        if n not in addrs or re.search(r'[+\-*/=]\s?$', before) or after in '+*/-' and after:
            return m.group(0)
        return pre + '#R' + m.group(2)
    return re.sub(r'(^|[^\d#R$,.])(\d{5})(?!\d)', rep, seg)

_LINE_REF = re.compile(r'\b([Ll]ines?) (\d{1,4})((?:(?: to | and |, | ?- ?)\d{1,4})*)')

def basic_lines(text, valid, never=(6800,)):
    """Turn 'line 3210', 'lines 5312-5320' and 'lines 200 to 215' into links to the BASIC listing page. A number that is
    not a line of the program links to the line a GO TO or GO SUB to it would reach (the next line), as BASIC does."""
    ordered = sorted(valid)
    def one(n):
        v = int(n)
        if v < 10 or v in never: return n
        if v in valid: return '#LINK(BasicListing#l%d)(%s)' % (v, n)
        nxt = [x for x in ordered if x >= v]
        return '#LINK(BasicListing#l%d)(%s)' % (nxt[0], n) if nxt else n
    def rep(m):
        out = m.group(1) + ' ' + one(m.group(2))
        for part in re.finditer(r'( to | and |, | ?- ?)(\d{1,4})', m.group(3)):
            out += part.group(1) + one(part.group(2))
        return out
    res = []
    pos = 0
    for m in SKIP.finditer(text):
        res.append(_LINE_REF.sub(rep, text[pos:m.start()]))
        res.append(m.group(0))
        pos = m.end()
    res.append(_LINE_REF.sub(rep, text[pos:]))
    return ''.join(res)

def basic_line_numbers(lines):
    return {int(m.group(1)) for l in lines for m in [re.match(r'^; BASIC line (\d+)$', l)] if m and int(m.group(1)) != 1}

def linkify(path):
    lines = open(path).read().split('\n')
    addrs = addresses(lines)
    valid = basic_line_numbers(lines)
    out = []
    in_html = False
    bal = 0
    prev_blank = True
    for l in lines:
        title = l.startswith(';') and prev_blank
        prev_blank = not l.strip()
        if l.startswith(';') and (in_html or '#HTML[' in l):
            seg = l if in_html else l[l.index('#HTML['):]
            bal = (bal if in_html else 0) + seg.count('[') - seg.count(']')
            in_html = bal > 0
            out.append(l)
            continue
        if l.startswith(';'):
            body = link_text(l[1:], addrs)
            if not title: body = basic_lines(body, valid)
            out.append(';' + body)
        elif (re.match(r'^[a-z* ]\d{5} ', l) or re.match(r'^\s+;', l)) and ';' in l:   # an instruction comment, or its continuation
            i = l.index(';')
            out.append(l[:i + 1] + basic_lines(link_text(l[i + 1:], addrs), valid))
        else:
            out.append(l)
    open(path, 'w').write('\n'.join(out))
