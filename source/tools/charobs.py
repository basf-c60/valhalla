"""Read the output of strategies/s_census.py (and friends) and tabulate what the characters did. The alignment, brains and
'following value' of every character come from the memory image, so every event can be checked against the rules in
lines 4000 to 4620 of the BASIC program."""
import re, sys, collections
mem = [0] * 16384 + list(open('work/mem.bin', 'rb').read())
C = 48171
def name(code):
    base = 45024 + 8 + (code - 1) * 11
    return ''.join(chr(c) for c in mem[base + 1:base + 1 + mem[base]])
NAMES = {name(i): i for i in range(1, 40)}
NAMES['you'] = 1
def rec(n, k): return mem[C + (n - 1) * 20 + k - 1]
def align(n): return rec(n, 17) >> 4
def brains(n): return rec(n, 19) >> 4
def diff(a, b): return abs(align(a) - align(b))
def events(files):
    out = []
    for fn in files:
        for ln in open(fn):
            m = re.match(r'EV (\d+) (\d+) (.*)', ln)
            if not m: continue
            for s in re.split(r'(?<=\.)\s+', m.group(3).strip()):
                out.append(s)
    return out
def parse(s):
    """Return (kind, actor, details) for one sentence."""
    s = s.rstrip('.')
    m = re.match(r'(\w+) asks (\w+) to (\w+)(?: (?:the |a |an |some )?(\w+))?(?: (?:at|to|from|with|for) (?:the )?(\w+))?', s)
    if m and m.group(1) in NAMES and m.group(2) in NAMES: return ('ask', m.group(1), m.groups()[1:])
    m = re.match(r'(\w+) (leaves|arrives)$', s)
    if m and m.group(1) in NAMES: return (m.group(2)[:-1] if m.group(2) == 'leaves' else 'arrive', m.group(1), ())
    m = re.match(r'(\w+) refuses to (\w+)', s)
    if m and m.group(1) in NAMES: return ('refuse', m.group(1), (m.group(2),))
    m = re.match(r'(\w+) (gets|drops|eats|drinks|gives|throws|attacks|steals|kills|defeats|dies)(.*)$', s)
    if m and m.group(1) in NAMES: return (m.group(2), m.group(1), m.group(3).strip())
    return ('other', None, s)
if __name__ == '__main__':
    ev = events(sys.argv[1:])
    kinds = collections.Counter(); per = collections.defaultdict(collections.Counter)
    for s in ev:
        k, a, d = parse(s); kinds[k] += 1
        if a: per[a][k] += 1
    print(len(ev), 'sentences'); print(kinds.most_common())


def analyse(files):
    """Check every observed event against the rules of lines 4000 to 4620. Returns a dict of counts."""
    ev = [parse(s) for s in events(files)]
    r = collections.defaultdict(int)
    r['sentences'] = len(ev)
    r['kinds'] = collections.Counter(k for k, a, d in ev)
    attack_f = []; give_f = []; own_drop = collections.Counter(); own_give = collections.Counter()
    ask_attack_refused = 0
    prev = None
    for i, (k, a, d) in enumerate(ev):
        # was this action asked for by the sentence just before it?
        asked = prev is not None and prev[0] == 'ask' and prev[2][0] == a
        if k == 'attacks':
            tgt = re.match(r'(?:the )?(\w+)', d)
            t = tgt.group(1) if tgt else ''
            if t == 'you': t = 'you'
            if t in NAMES and a in NAMES: attack_f.append((diff(NAMES[a], NAMES[t]), a, t, asked))
        if k == 'gives':
            m = re.search(r' to (\w+)$', d)
            if m and m.group(1) in NAMES and a in NAMES: give_f.append((diff(NAMES[a], NAMES[m.group(1)]), a, m.group(1), asked))
        if k == 'drops' and a in NAMES:
            (r.__setitem__ if False else (lambda *x: None))()
            own_drop[('asked' if asked else 'own', brains(NAMES[a]) > 7)] += 1
        prev = (k, a, d)
    r['attack_f'] = attack_f; r['give_f'] = give_f; r['drops'] = own_drop
    return r
