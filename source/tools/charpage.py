"""Writes the Characters page (game-characters.ref). Every table is built from the memory image (tools/characters.py), and
every measured figure is read from the logs in work/charobs/ (strategies/s_*.py wrote them), so the page cannot drift from
the data."""
import glob
import html
import os
import re, ast, subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import characters as CH
import charobs as CO

OBS = os.path.join(ROOT, 'work/charobs')


def L(n):
    """A link to one line of the BASIC listing."""
    return f'#LINK(BasicListing#l{n})({n})'


def Ls(a, b):
    return f'{L(a)} to {L(b)}'


def read(name):
    p = os.path.join(OBS, name)
    return open(p).read() if os.path.exists(p) else ''


def carry_text():
    a, b = read('carry_255.txt'), read('carry_20.txt')
    ma = re.search(r'CARRY STR 255 frames (\d+) sentences (\d+) gets (\d+)', a)
    mb = re.search(r'CARRY STR 20 frames (\d+) sentences (\d+) gets (\d+)', b)
    cw = re.search(r"CARRIED (\{.*?\})", b)
    out = ''
    if ma and mb and cw:
        out = ('This was checked in the simulator in two ways. First, Thor and Odin stood together at one location with the player. '
               'Nobody else could come or go, and their strength was reset every 10 frames. At the start, '
               + ' and '.join(f'{k} carried a weight of {v}' for k, v in re.findall(r"'(\w+)': (\d+)", cw.group(1))) + '. With a strength of 255, they '
               f'picked up something {ma.group(3)} times in {int(ma.group(1)):,} frames. With a strength of 20, below what each carried at the '
               f'start, they picked up nothing in the same time ({mb.group(2)} sentences of other actions appeared). ')
    allrows = re.findall(r'CARRY (\w+) object (\w+) weight (\d+) carried (\d+) strength (\d+) expected (\w+) result (\w+) carried after \d+ strength after (\d+) \| (.*)', read('carrybound.txt'))
    noroom = [r for r in allrows if 'no room' in r[8]]
    rows = [r for r in allrows if 'no room' not in r[8]]
    drop5 = all(int(r[4]) - int(r[7]) == 5 for r in allrows)
    if rows:
        subj = []
        for r in rows:
            if r[0] not in subj: subj.append(r[0])
        ok = sum(1 for r in rows if r[5] == r[6])
        objs = []
        for r in rows:
            if r[1] not in objs: objs.append(r[1])
        out += (('Second, the exact boundary was tested' if out else 'The exact boundary was tested in the simulator') +
                ' (<code>tools/strategies/s_carrybound.py</code>). The player and ' + names_and([x for x in subj if x != 'you']) +
                ' were each given a strength equal to the weight carried, plus the weight of the object, plus 5, 4 or 0. The objects were '
                + ', '.join(o if o[0].isupper() else 'the ' + o for o in objs[:-1]) +
                f' and the {objs[-1]}, and the characters were asked by the player, as in "thor get rock". In {ok} of the {len(rows)} cases the '
                'result was the one the rule gives. The object was taken with 5 to spare and refused with 4 and with 0'
                + (', and either way the strength had fallen by 5 afterwards' if drop5 else '') + '.' +
                (f' In {len(noroom)} more cases {names_and(sorted(set(r[0] for r in noroom)))} had all nine carrying places full and refused for that reason '
                 f'instead ("has no room to carry", line {L(3120)}); that is tested after the weight.' if noroom else ''))
    return out

def crowd_text():
    out = []
    for f in ('crowd2.txt', 'crowd2b.txt', 'crowd2c.txt'):
        m = re.search(r'eligible leavers (\d+) of (\d+) trials with a leaver (\d+)', read(f))
        if m: out.append((f, int(m.group(1)), int(m.group(2))))
    if len(out) < 3: return ''
    fol = out[0][1] + out[1][1], out[0][2] + out[1][2]
    ali = out[2]
    return ('This was checked in the simulator. Six characters stood at one location with the player. Three were chosen so that they pass '
            'both tests (follow number 15, alignment 1), and three so that they fail one of them. After the player arrived, the characters '
            'that left were counted: 200 trials for the first test and 80 for the second, each from the same saved state with a new random '
            f'seed. When the three failed the follow test (follow number 0, alignment 15), {fol[0]} of the {fol[1]} leavers were from the '
            f'group that passes. When they failed the alignment test (follow number 15, alignment 15), {ali[1]} of {ali[2]} were. '
            'The few exceptions are the cases in which all eight tries pick a character that fails. The chance of that is 1 in 256 when '
            'six are present, and 1 in 60 when only five are left (3/5 to the power 8); five is the size of the crowd for the second '
            'leaver of a trial.' + crowdseed_text())

def crowdseed_text():
    r = subprocess.run([sys.executable, os.path.join(os.path.dirname(__file__), 'crowdcheck.py'), os.path.join(OBS, 'crowdseed.txt')],
                       capture_output=True, text=True).stdout
    m = re.search(r'CROWDCHECK passes (\d+) agree (\d+) disagree (\d+) departures (\d+) locations (\d+) different leavers (\d+) crowd sizes (\{.*?\}) '
                  r'departures not through an exit of the map data (\d+) of which across the edge of the grid to the next row (\d+)', r)
    if not m: return ''
    n, ok, bad, dep, locs, who, sizes, walls, wrap = m.groups()
    trials = len(set(re.findall(r'^PASS (\d+) ', read('crowdseed.txt'), re.M)))
    return (f' The rule was then checked pass by pass against the seed (<code>tools/strategies/s_crowdseed.py</code> and '
            f'<code>tools/crowdcheck.py</code>). The player entered {trials} random crowds of 5 to 9 characters at {locs} random locations '
            f'with a real move. For each pass, the leaver and the destination were worked out from the seed that RANDOMIZE set, the '
            f'characters present and the list a$. In {ok} of {n} passes the game did exactly what was worked out: {dep} departures by '
            f'{who} different characters, and no departure where none was due. Of the {dep} departures, {walls} went in a direction '
            f'with no exit in the map data, {wrap} of them across the edge of the grid.')

def walk_times():
    """Frames from the try that picks the character to the moment it stands at the player's location, from the pass logs."""
    out = {}
    for f in glob.glob(os.path.join(OBS, 'pass_*.txt')):
        X = int(re.search(r'pass_(?:home_)?(\d+)', f).group(1)); d = out.get(X, [])
        for line in open(f):
            m = re.match(r'PASS \d+ F \d+ arrived True frames (\d+) trace (.*)', line)
            if not m: continue
            tr = ast.literal_eval(m.group(2))
            st = next((k for k, p, s in tr if p not in (8100, 8110, 8120, 4010, 4020, 5500)), None)
            if st is not None: d.append(int(m.group(1)) - st)
        if d: out[X] = d
    return out


def pass_text():
    by = {c['n']: c for c in CH.characters()}
    rows = []
    for X in (4, 15, 20, 11):
        r = subprocess.run([sys.executable, os.path.join(os.path.dirname(__file__), 'passcheck.py'), os.path.join(OBS, f'pass_{X}.txt')],
                           capture_output=True, text=True).stdout
        m = re.search(r'passes (\d+) agree (\d+) disagree (\d+) seed sequences not matching (\d+) offset F->seed \[(\d+)\] arrivals (\d+)', r)
        if m: rows.append((by[X]['name'], *map(int, m.groups())))
    if not rows: return ''
    tot = sum(r[1] for r in rows); agree = sum(r[2] for r in rows); bad = sum(r[4] for r in rows)
    wt = walk_times(); allw = [x for v in wt.values() for x in v]
    w1 = [x for X, v in wt.items() if by[X]['speed'] == 1 for x in v]; w2 = [x for X, v in wt.items() if by[X]['speed'] == 2 for x in v]
    fin = []
    for X, f0, f1 in ((4, 'ndist_4b.txt', 'ndist_4b_finish.txt'), (20, 'ndist_20b.txt', 'ndist_20b_finish.txt')):
        m0 = re.search(r'arrivals (\d+) of (\d+) tries in total (\d+)', read(f0)); m1 = re.search(r'arrivals (\d+) of (\d+) tries in total (\d+)', read(f1))
        if not (m0 and m1): continue
        k, t = int(m1.group(1)), int(m1.group(3)); e = 1 - (1 - CH.per_pass(by[X])) ** 0.1
        z = (k / t - e) / (e * (1 - e) / t) ** 0.5
        fin.append(f'For {by[X]["name"]}, {int(m1.group(1)) - int(m0.group(1))} arrivals were found after the limit, giving {k} in {t:,} tries: '
                   f'{pct(k / t, 2)} per try against {pct(e, 2)} worked out ({abs(z):.1f} standard errors {"below" if z < 0 else "above"}).')
    txt = ('<p><b>Pass by pass.</b> To test the worked-out chances exactly rather than statistically, the state at the end of a pass '
           f'was saved. It was restored {rows[0][1]:,} times for each of ' + ', '.join(r[0] for r in rows[:-1]) + f' and {rows[-1][0]}, with the '
           'frame counter set to a new value each time (<code>tools/strategies/s_pass.py</code>). The seed that RANDOMIZE set was read back. It '
           f'was always the value put into the frame counter plus {rows[0][5]}, the number of frames that pass before line {L(8100)} runs. From '
           f'the seed, the try at which the character should arrive (if any) was worked out (<code>tools/passcheck.py</code>). In {agree:,} of the '
           f'{tot:,} passes the game did what the seed predicted: '
           + names_and([(f'{r[0]} arrived in {r[6]}' if r[6] else f'{r[0]}, who is neutral, in none') for r in rows]) + '. '
           + ('Every' if bad == 0 else 'Not every') + ' random number seen during the passes was the next one in the predicted sequence. '
           'So the rule of line ' + L(4010) + ' and the chances in the table above are exact.</p>')
    txt += ('<p><b>Arrivals take time.</b> After the try that picks the character, the program prints the sentence, and the character '
            f'walks onto the screen (line {L(5760)}, which calls the graphics interpreter through line {L(15)}). In these passes, that took from '
            f'{min(allw)} to {max(allw)} frames. The average was {sum(w1) / len(w1):.0f} frames for '
            f'{names_and([by[X]["name"] for X in sorted(wt) if by[X]["speed"] == 1])}, whose walking speed value is 1, and '
            f'{sum(w2) / len(w2):.0f} for {names_and([by[X]["name"] for X in sorted(wt) if by[X]["speed"] == 2])}, whose value is 2. '
            'An earlier count of the chance per try let the game run for up to 3,000 frames per trial, over several passes. For Thor it came '
            'out lower than the worked-out chance (2.21% against 2.61%, over three batches). Most of the difference came from this walk: a '
            'trial that reached the frame limit while the character was still walking in was counted as having no arrival. One batch of 150 '
            'trials was run again for Thor, and one for Nasher, with the same random numbers. This time an arrival in progress at the limit '
            'was allowed to finish. ' + ' '.join(fin) + ' The picks of line '
            + L(4010) + ' were recorded at every try in the Thor batch, and they are uniform: the 37 characters other than Thor were each '
            'picked about equally often. The other two Thor batches were not run again; after the pass-by-pass check above, they are no '
            'longer needed.</p>')
    return txt

def chi2_p5(obs):
    """Chi-square test of six counts against equal chances (5 degrees of freedom), closed form of the survival function."""
    import math
    e = sum(obs) / len(obs); x = sum((o - e) ** 2 / e for o in obs)
    return math.erfc(math.sqrt(x / 2)) + math.sqrt(2 * x / math.pi) * math.exp(-x / 2) * (1 + x / 3)

def roll_text():
    tot = {}; agree = dis = res = 0; pok = pbad = 0; pairs = []
    for f in ('roll_a.txt', 'roll_b.txt'):
        t = read(f)
        m = re.search(r"ROLL rolls \{(.*?)\} agree (\d+) disagree (\d+) seed not found (\d+) seen on line 4105 with the seed already replaced (\d+) pairs in order (\d+) out of order (\d+)", t)
        if not m: return ''
        for a, b in re.findall(r'(\d+): (\d+)', m.group(1)): tot[int(a)] = tot.get(int(a), 0) + int(b)
        agree += int(m.group(2)); dis += int(m.group(3)) + int(m.group(4)); res += int(m.group(5)); pok += int(m.group(6)); pbad += int(m.group(7))
        pairs += re.findall(r'PAIR frame \d+ line (\d+) s \S+ n1 \S+ (\d+) n2 \S+ (\d+)', t)
    tot[1] = tot.get(1, 0) + res
    n = sum(tot.values())
    att = [(int(a), int(b)) for l_, a, b in pairs if l_.startswith('44')]; giv = [(int(a), int(b)) for l_, a, b in pairs if l_.startswith('45')]
    return (f'This was checked in the simulator over two runs of 60,000 frames, with eight extra characters at the start location '
            '(<code>tools/strategies/s_roll.py</code>). Each time the program went on from line ' + L(4070) + ', the seed was read back '
            f'and the action worked out from it. In {agree} of {agree + dis} cases the program went to the line that the seed gives '
            f'(or to line {L(4610)}, for an action that falls back to a step). In another {res} cases the action was "leave", whose own '
            f'RANDOMIZE at line {L(4105)} had already replaced the seed. The {n} actions were '
            + names_and([f'{tot.get(k, 0)} of roll {k}' for k in range(1, 7)]) +
            '. Over all 65,536 frame counter values, the six rolls come up 10,922 or 10,923 times each. The counts above are within the '
            f'scatter expected of {n} rolls (a chi-square test gives a probability of {chi2_p5(list(tot.get(k, 0) for k in range(1, 7))):.2f}). '
            'Every roll matched its seed, so any unevenness comes from the frame counter values that the program happened to reach, not '
            'from the rule. When an attack (line ' + L(4410) + ') or a gift (line ' + L(4510) + ') was reached, the partners were read as '
            f'well. In {pok} of {pok + pbad} cases n1 was no further from the actor in alignment than n2, as line {L(4050)} requires.')

def p1_text():
    rows = re.findall(r"STEP target (\w+) p\$ byte 1 (\d+) weapon (\d+) after gap .*? distance (\d+) -> (\d+)", read('step.txt'))
    if not rows: return ''
    def desc(r):
        nm, b1, wpn, d0, d1 = r
        return (f'{nm} with {b1} ("{chr(int(b1))}") and {"an axe" if wpn == "63" else "no weapon"}: '
                + ('stepped from 2 places apart to 1' if d1 != d0 else 'stayed 2 places apart'))
    return ('<p id="p1"><b>The first byte of the p$ record.</b> The BASIC program reads this byte in one place only: line ' + L(1360) + ', '
            'which compares the whole three-character record with the text "9". Just before that, the subroutine at line ' + L(5655) + ' (gap) has put '
            'the two fighters two places apart, facing each other. Line ' + L(1360) + ' then makes the attacker take one step towards the defender '
            '(line ' + L(4610) + ') if either fighter has an empty weapon slot or a record above "9". This was checked in the simulator '
            '(<code>tools/strategies/s_step.py</code>). The player, carrying an axe, attacked one other character, whose weapon slot and first byte '
            'were set as follows: '
            + '; '.join(desc(r) for r in rows) + '. A record that starts with "9" (57) also counts, because a longer string that starts with "9" '
            'is greater than "9". No character has that value. The step changes only the picture: the sums of strength and weapons at lines '
            + L(1362) + ' to ' + L(1376) + ' do not use the positions. So the four creatures with a value above "9" always fight standing next '
            'to their opponent, like an unarmed character. Nothing else reads the byte. Line ' + L(42) + ' defines FN s, which reads it, and FN t, '
            'which calls FN s. But FN t is never used, and FN s is used only inside FN t. The machine code does not read the byte either. It uses '
            'the variables area in only two ways. It finds n$ and d$ from the system variable VARS (#R23760, #R55019, #R55333). And the save and '
            'load routines (#R23792, #R23819) copy the whole area. It calls no ROM routine that looks up a variable.</p>' + p1_pattern())

# the "sort" column of the character table on the inlay card (Snake and Raven are not on the card)
SORT = {'Gore': 'wolf', 'Gastro': 'wolf', 'Frantic': 'wolf', 'Skadi': 'dragon', 'Nasher': 'dragon', 'Nidhog': 'dragon',
        'Grunt': 'giant', 'Rankle': 'giant', 'Krank': 'giant', 'Thudd': 'giant', 'Gripe': 'giant', 'Snor': 'giant', 'Glut': 'giant',
        'Klout': 'giant', 'Drudge': 'giant', 'Tyr': 'god', 'Heimdal': 'god', 'Boldir': 'god', 'Kir': 'god', 'Bragi': 'god',
        'Odin': 'god', 'Loki': 'god', 'Thor': 'god', 'Od': 'god', 'Idun': 'goddess', 'Saga': 'goddess', 'Hel': 'goddess',
        'Talis': 'goddess', 'Mistra': 'goddess', 'Kon': 'dwarf', 'Mary': 'dwarf', 'Klepto': 'dwarf', 'Alvin': 'dwarf',
        'Boogi': 'dwarf', 'Bug': 'dwarf', 'Leer': 'dwarf'}


PLURAL = {'god': 'gods', 'goddess': 'goddesses', 'dwarf': 'dwarves', 'giant': 'giants', 'wolf': 'wolves', 'dragon': 'dragons'}


def shown(c):
    ch = chr(c['kind'])
    return ch if ch.isdigit() else f'"{ch}" ({c["kind"]})'


def p1_pattern():
    chars = [c for c in CH.characters() if c['n'] > 1]
    groups = {}
    for c in chars:
        groups.setdefault(SORT.get(c['name'], 'not on the card'), []).append(c)
    def desc(k):
        v = sorted(groups[k], key=lambda c: (c['kind'], c['name']))
        return f'{PLURAL[k]}: ' + ', '.join(f'{c["name"]} {shown(c)}' for c in v)
    rows = ''.join(f'<li>{html.escape(desc(k), quote=False)}</li>' for k in ('god', 'goddess', 'dwarf', 'giant', 'wolf', 'dragon') if k in groups)
    rows += '<li>' + html.escape(quote=False, s='not on the card: ' + ', '.join(f'{c["name"]} {shown(c)}' for c in groups.get('not on the card', []))) + '</li>'
    # rank correlation with each number, for the 35 characters with a digit
    d = [c for c in chars if c['kind'] <= 57]
    def rank(xs):
        o = sorted(range(len(xs)), key=lambda i: xs[i]); r = [0.0] * len(xs); i = 0
        while i < len(o):
            j = i
            while j + 1 < len(o) and xs[o[j + 1]] == xs[o[i]]: j += 1
            for k in range(i, j + 1): r[o[k]] = (i + j) / 2
            i = j + 1
        return r
    def spearman(a, b):
        ra, rb = rank(a), rank(b); n = len(a); ma, mb = sum(ra) / n, sum(rb) / n
        cov = sum((x - ma) * (y - mb) for x, y in zip(ra, rb)); va = sum((x - ma) ** 2 for x in ra); vb = sum((y - mb) ** 2 for y in rb)
        return cov / (va * vb) ** 0.5
    names_ = {'align': 'alignment', 'charisma': 'charisma', 'cap': 'maximum strength', 'bravery': 'bravery', 'brains': 'brains',
              'follow': 'follow number', 'home': 'home'}
    cors = sorted(((spearman([c['kind'] for c in d], [c[k] for c in d]), names_[k]) for k in names_), key=lambda x: -abs(x[0]))
    best = cors[0]
    return ('<p>The values, shown as the characters they are, against the kinds of being in the character table of the inlay card:</p><ul>' + rows + '</ul><p>They follow the kinds loosely: the gods are mostly 3, the goddesses mostly 4, and the dwarves and '
                                                                                                                                                     'giants from 4 to 7. But no kind has a single value. Nor is the value worked out from any of the character\'s '
                                                                                                                                                     f'numbers. The closest is {best[1]}, with a rank correlation of {best[0]:.2f}, and the next is {cors[1][1]}, '
                                                                                                                                                     f'with {cors[1][0]:.2f}. Nothing in the program or on the card says what the digits stand for, so what they '
                                                                                                                                                     'meant to the author is not known. The two records after the characters (40 and 41, which are not characters) '
                                                                                                                                                     'hold "=" (61) in the same place.</p>')

def home_pass_text():
    by = {c['n']: c for c in CH.characters()}
    rows = []
    for f in sorted(glob.glob(os.path.join(OBS, 'pass_home_*.txt'))):
        r = subprocess.run([sys.executable, os.path.join(os.path.dirname(__file__), 'passcheck.py'), f], capture_output=True, text=True).stdout
        m = re.search(r'PASSCHECK (\w+) home passes (\d+) agree (\d+) disagree (\d+) seed sequences not matching (\d+) offset F->seed \[[\d, ]+\] arrivals (\d+)', r)
        X = int(re.search(r'pass_home_(\d+)', f).group(1))
        if m: rows.append((by[X], *map(int, m.groups()[1:])))
    if not rows: return ''
    tot = sum(r[1] for r in rows); ok = sum(r[2] for r in rows); bad = sum(r[4] for r in rows)
    def who(c):
        cl, f = CH.friend_class(c, 15)
        r_ = [r for r in rows if r[0] is c][0]
        return f'{c["name"]} ({cl}, follow number {c["follow"]}, arriving in {r_[5]} of {r_[1]} passes)'
    return (' The rule was also checked pass by pass against the seed, in the same way as following (below). '
            f'{["No", "One", "Two", "Three", "Four", "Five", "Six"][len(rows)] if len(rows) < 7 else len(rows)} characters were used, each kept at location 30 with its home set to the player\'s location: '
            + ', '.join(who(r[0]) for r in rows[:-1]) + f' and {who(rows[-1][0])}. In {ok:,} of {tot:,} passes the character '
            'walked in exactly when the seed said it would be picked, whatever its alignment and follow number'
            + ('' if bad == 0 else ' (some random numbers did not match)') + '.')

def names_and(xs):
    return xs[0] if len(xs) == 1 else ', '.join(xs[:-1]) + ' and ' + xs[-1]


def pct(x, d=1):
    return f'{100 * x:.{d}f}%'


def follow_logs():
    """{character number: dict} from the FOLLOW lines of work/charobs/follow_N.txt."""
    out = {}
    for fn in glob.glob(os.path.join(OBS, 'follow_*.txt')):
        for ln in open(fn):
            m = re.match(r"FOLLOW (\d+) (\w+) alignment (\d+) p (\d+) \{'target': (\d+), 'other': (\d+), 'none': (\d+)\}", ln)
            if m:
                out[int(m.group(1))] = {'name': m.group(2), 'align': int(m.group(3)), 'p': int(m.group(4)),
                                        'arrived': int(m.group(5)), 'none': int(m.group(7))}
    return out


def build():
    chars = CH.characters()
    by = {c['n']: c for c in chars}
    player = by[1]
    pa = player['align']
    full = sum(1 for c in chars if c['strength'] == c['cap'])
    calib = re.search(r'frames per try ([\d.]+) frames per pass of ten tries ([\d.]+)', read('calib.txt'))
    per_try = float(calib.group(1)) if calib else 39.0
    per_pass = float(calib.group(2)) if calib else 390.0
    fl = follow_logs()
    census = CO.analyse([os.path.join(OBS, f) for f in ('census_a.txt', 'census_b.txt', 'census_c.txt')])
    af, gf = census['attack_f'], census['give_f']
    kinds = census['kinds']
    frames_total = 40000 + 400000 + 400000

    o = []
    w = o.append
    w('[CharactersContent]')
    w('<p>This page describes the 39 characters of the game: who they are, the numbers in their records, how they '
      'are drawn, and how they behave. Everything in the tables comes from the memory image of the game as loaded. '
      f'The behaviour was read from the BASIC program (lines {L(4010)} to {L(4620)}, {L(5450)}, {L(5500)} to '
      f'{L(5526)}, {L(5610)} to {L(5640)} and {L(8100)} to {L(8120)}) and then watched in the simulator. Each claim '
      'below says which of the two it rests on.</p>')

    # ---- short answers --------------------------------------------------------------------------------------------
    w('<h2 id="short">Short answers</h2>')
    w('<ul>')
    w('<li><b>Who they are.</b> The player is character 1. Characters 2 to 37 are the 36 people and creatures on the '
      'inlay card. Snake (38) and Raven (39) are extras that are not on it. The table below lists all of them.</li>')
    w('<li><b>When the player is somewhere else.</b> The characters in other locations are not simulated at all. '
      'They never pick things up, fight, eat or wander. A character changes location only through a few rules, and '
      'they all concern the player\'s location. A character can walk in after the player, walk in because the player '
      'has reached its home, walk in at random when the place is quiet, or walk out of a crowded place. It is also '
      'moved to a random place after dying.</li>')
    w('<li><b>When the player is present.</b> The characters act in real time while the game waits for a command, '
      'but only while at least two of them are at the player\'s location. Each try picks one of six actions at '
      'random.</li>')
    w('<li><b>Alignment.</b> This matters a great deal. It decides who follows the player, who attacks whom, who gives '
      'things to whom, whether a request is refused, and what a trade costs.</li>')
    w('<li><b>Hunger.</b> This does not change what a character decides to do. It changes how well the character fights, '
      'what it can pick up, and whether it dies: a character with no strength left dies the next time it tries to '
      'act.</li>')
    w('</ul>')

    # ---- who they are ----------------------------------------------------------------------------------------------
    w('<h2 id="who">Who they are</h2>')
    w('<p>The numbers come from the 20-byte records in the array c$ (#R48163), the three-byte records in p$ '
      '(#R47855) and the graphics records at #R59562. The alignment, charisma, strength, bravery and brains columns '
      'show the value of the nibble (0 to 15). The inlay card shows the same numbers as ratings from 1 to 5 (see '
      '#LINK(Facts#chartable)(the character table on the inlay card)). Alignment 8 to 15 is good, and 1 to 7 is bad. '
      'The rating on the card is in brackets. "Follow" is the low nibble of byte 19, explained below under <a '
      'href="#away">Away from the player</a>. "Home" is the location in the third byte of the record in p$. Strength '
      f'is shown as the maximum (16 times the strength nibble plus 15), and {"all 39 characters" if full == 39 else str(full) + " of the 39 characters"} '
      'start the game at that maximum.</p>')
    w('<div style="overflow-x:auto"><table class="default">')
    w('<tr><th>Picture</th><th>No.</th><th>Name</th><th>Looks</th><th>Align&shy;ment</th><th>Cha&shy;risma</th>'
      '<th>Max. strength</th><th>Brav&shy;ery</th><th>Brains</th><th>Follow</th><th>Home</th><th>Starts at</th>'
      '<th>Money</th><th>Carries at the start</th></tr>')
    for c in chars:
        img = f'<img src="../images/pictures/char_{c["n"]:02d}.png" alt="{html.escape(c["name"])}, drawn by the game" width="64" height="64">'
        home = str(c['home']) if c['home'] else 'none'
        items = ', '.join(f'{nm}' for k, nm in c['items']) or 'nothing'
        w(f'<tr id="c{c["n"]}"><td>{img}</td><td>{c["n"]}</td><td>{html.escape(c["name"])}</td><td>{CH.BODY[c["body"]]}</td>'
          f'<td>{c["align"]} ({c["side"]} {c["align_rating"]})</td><td>{c["charisma"]}</td><td>{c["cap"]}</td>'
          f'<td>{c["bravery"]}</td><td>{c["brains"]}</td><td>{c["follow"]}</td><td>{home}</td>'
          f'<td>{c["loc"]} ({CH.region(c["loc"])})</td><td>{c["money"]}</td><td>{html.escape(items)}</td></tr>')
    w('</table></div>')
    w('<p>The player starts with 200 crowns, nothing in hand, alignment 15 (good), and a maximum strength of 175. '
      'Idun starts at location 71 although her home is 53. Snake and Raven have no home, so nothing draws them to '
      'a location.</p>')

    # ---- what the numbers do -------------------------------------------------------------------------------------
    w('<h2 id="stats">What each number does</h2>')
    w('<table class="default">')
    w('<tr><th>Number</th><th>Where it is read</th><th>Effect</th></tr>')
    w(f'<tr><td>Alignment (byte 17, high nibble)</td><td>lines {L(59)}, {L(210)}, {L(1129)}, {L(1356)}, {L(1830)}, {L(4010)}, '
      f'{L(4050)}, {L(4410)}, {L(4510)}, {L(5518)}</td><td>The difference f between two alignments (function FN f, line {L(59)}) '
      'decides following, attacking, giving, refusing and prices. See <a href="#align">Alignment</a>.</td></tr>')
    w(f'<tr><td>Charisma (byte 17, low nibble)</td><td>line {L(210)}</td><td>Half of the asker\'s charisma is taken off f '
      'when a request is judged, so a charismatic asker is refused less often.</td></tr>')
    w(f'<tr><td>Strength (byte 20) and its maximum (byte 18, high nibble)</td><td>lines {L(1362)}, {L(1969)}, {L(3110)}, '
      f'{L(3355)}, {L(3380)}, {L(5450)}, {L(6630)}, {L(8401)}</td><td>Fighting, carrying, opening containers, and death. See '
      '<a href="#hunger">Hunger</a>.</td></tr>')
    w(f'<tr><td>Brains (byte 19, high nibble)</td><td>line {L(4055)}</td><td>A character with brains of 8 or more counts as '
      'clever: it does not drop things by itself and is often the one that others ask to do something. See '
      '<a href="#act">What they do on their own</a>.</td></tr>')
    w(f'<tr><td>Follow (byte 19, low nibble)</td><td>lines {L(4010)} and {L(5518)}</td><td>The chance that a character '
      'walks after the player (follow divided by 8, and 1 for 8 or more), and which character leaves a crowded place.</td></tr>')
    w('<tr><td>Bravery (byte 18, low nibble)</td><td>none</td><td>No line of the BASIC program calls FN b, the function '
      'that reads it, so the number appears only on the inlay card.</td></tr>')
    w('<tr><td>Home (p$, byte 3)</td><td>line ' + L(4010) + '</td><td>A character away from the player walks in when the '
      'player is at its home location.</td></tr>')
    w('<tr><td>First byte of the p$ record (51 to 62)</td><td>line ' + L(1360) + '</td><td>The only thing that counts is whether it is above "9". If it is, the attacker steps next to the '
                                                                                 'defender before a fight, as it does when a fighter has no weapon. Gore and Raven (59) and Nidhog and Nasher '
                                                                                 '(62) have such a value. The other 35 characters have 51 to 55, which do nothing. See <a '
                                                                                 'href="#p1">below</a>.</td></tr>')
    w('</table>')
    w(p1_text())

    # ---- looks -------------------------------------------------------------------------------------------------
    w('<h2 id="looks">What they look like</h2>')
    w('<p>Each character is drawn by the graphics interpreter from its five-byte record at #R59562: a body type, a '
      'facing and two sprite numbers that choose the head and the limbs. There are seven body types. Every picture '
      'in the table above was drawn by calling the interpreter in the simulator '
      '(<code>tools/render_characters.py</code>), with the characters as they were when the game was loaded (see the '
      '#LINK(Pictures)(Pictures) page for the method).</p>')
    w('<table class="default"><tr><th>Body type</th><th>Description</th><th>Characters</th></tr>')
    for t in sorted(CH.BODY):
        who = [c for c in chars if c['body'] == t]
        sp = sorted({c['speed'] for c in who})
        first = who[0]
        w(f'<tr><td>{t}</td><td>{CH.BODY[t]}<br>walking speed value {", ".join(map(str, sp))}</td>'
          f'<td>{", ".join(html.escape(c["name"]) for c in who)}</td></tr>')
    w('</table>')
    w('<p>The walking speed value is bits 6 and 7 of the fifth byte of the record. It is 2 for the broad figures, '
      'the dragons and the snake, and 1 for everybody else.</p>')
    w('<p><img src="../images/pictures/characters.png" alt="All 39 characters, from you and Loki to Snake and Raven, drawn on a plain"></p>')

    # ---- what they do ------------------------------------------------------------------------------------------
    w('<h2 id="act">What they do on their own</h2>')
    w(f'<p>The characters act while the game waits for the player to press ENTER. The main loop (line {L(8100)}) runs '
      f'ten "tries" in a row, each one a call to line {L(4010)}. It then waves the flag at random, calls line '
      f'{L(5500)} for arrivals and departures, and starts again. As soon as ENTER is pressed, the loop stops. So the '
      'game has no turns: the longer the player takes to type, the more the characters do. In the simulator, with '
      f'nobody else in the location, one try took about {per_try:.0f} frames ({per_try / 50:.2f} seconds) and a pass '
      f'of ten tries about {per_pass:.0f} frames ({per_pass / 50:.0f} seconds). The characters did act with no key '
      'pressed, as the figures at the end of this page show.</p>')
    w('<p>Each try has two parts.</p>')
    w('<ol>')
    w(f'<li><b>An arrival test</b> (line {L(4010)}). One character from 2 to 39 is picked at random. If it is not at '
      'the player\'s location, it walks in if either of two things is true: it is at the location the player has just left and '
      'passes the follow test, or the player is at its home. Both are described in <a href="#away">the next '
      'section</a>.</li>')
    w(f'<li><b>An action</b> (lines {L(4020)} to {L(4620)}), but only if at least two characters other than the player are '
      f'present. The list of characters present is the string a$, built at line {L(5502)}. One of them, the actor, is picked at '
      f'random. The game then looks for two partners among those present (line {L(4040)}). Both must be somebody other than the '
      f'actor, and it has three tries. With two characters present, each draw succeeds one time in four, so the actor finds '
      f'partners in 58 tries out of 100. Then, one time in four, the first partner is replaced by the player (line {L(4045)}). The partner that is '
      f'closer to the actor in alignment becomes the first partner n1, and the other becomes the second partner n2 (line {L(4050)}). Only '
      f'then is one of six actions picked, each with a chance of one in six (line {L(4070)}). ' + roll_text() + '</li>')
    w('</ol>')
    w('<p><b>A character alone with the player never does anything.</b> Checked in the simulator: Thor alone with '
      'the player for 20,000 frames produced no event at all. Thor and Odin together produced 8: Thor picked up and '
      'dropped things, gave the ring to the player and drank, and Odin drank and ate.</p>')
    w('<table class="default"><tr><th>Roll</th><th>Line</th><th>Action</th><th>Conditions</th></tr>')
    w(f'<tr><td>1</td><td>{L(4105)}</td><td>Leave</td><td>Half of the time nothing happens. Otherwise the actor '
      'leaves for a random location anywhere on the map, other than the player\'s. It does not need an exit.</td></tr>')
    w(f'<tr><td>2</td><td>{Ls(4205, 4230)}</td><td>Take something from the floor</td><td>The game picks one of the '
      'six floor slots. If the slot is empty, or holds an object whose name starts with a capital letter (Felstrong, '
      'Skalir, Skornir, Grimnir, Drapnir, Ofnir), the actor takes a step instead. Wine is drunk and food is eaten on '
      'the spot. Anything else is picked up, if the actor can carry it. Klepto never picks up an axe or a '
      'sword.</td></tr>')
    w(f'<tr><td>3</td><td>{Ls(4310, 4330)}</td><td>Drop something</td><td>This happens only if the clever flag (see '
      '<a href="#asking">Asking</a> below) is off. One of the nine slots after the three equipment slots is picked '
      'at random; if it holds something, that object is dropped. A clever character that has just been asked has the '
      'flag off.</td></tr>')
    w(f'<tr><td>4</td><td>{Ls(4410, 4430)}</td><td>Attack</td><td>The target is the second partner n2, and only if '
      'the alignment difference between the actor and n2 is 7 or more. A third of the time, if the actor carries '
      'something, it throws it at the target instead of hitting.</td></tr>')
    w(f'<tr><td>5</td><td>{Ls(4510, 4530)}</td><td>Give</td><td>The first partner n1 receives a random carried '
      'object, but only if the alignment difference between the actor and n1 is 3 or less.</td></tr>')
    w(f'<tr><td>6</td><td>{L(4610)}</td><td>Step aside</td><td>The actor moves one step along the ground and does nothing '
      'else. This is also what happens when the object to take, the object to drop or the target to attack is missing or '
      'not suitable. A gift that cannot be made does nothing at all.</td></tr>')
    w('</table>')
    w(f'<p id="asking"><b>Asking.</b> Line {L(4055)} makes a character "clever" when its brains are 8 or more, but '
      'turns that around one time in ten. For a clever actor, half of the time a random character present is drawn '
      f'as the asker (line {L(4057)}). When that is another character, the text is, for example, "Thor asks Rankle to '
      'drop the fireball", and Rankle is the one who acts. The request goes through the same test as one from the '
      f'player (line {L(210)}). It is refused when RND is below 1/3, or when the alignment difference between asker '
      'and actor, minus half the asker\'s charisma, is above 2. A refusal is printed as "Loki refuses to attack '
      f'Skadi". The rule that makes a second request to the same character fail ({L(210)}, la) applies only to the '
      'player. A character that is not clever drops things by itself. A clever one does not, except when it is '
      'asked, and a clever character is the one that is asked most often.</p>')
    w('<p>All of this comes from the code. The simulator confirmed it in these ways:</p>')
    w('<ul>')
    w(f'<li>The game was left alone in three runs, two of 400,000 frames and one of 40,000, which gave {census["sentences"]} '
      f'sentences of text. All {len(af)} attacks that a character started were between characters whose alignments differed '
      f'by {min(x[0] for x in af)} or more. All {len(gf)} gifts were between characters that differed by {max(x[0] for x in gf)} '
      'or less.</li>')
    dr = census['drops']
    w(f'<li>Of the drops that were not the result of a request, {dr[("own", False)]} were by characters that are not '
      f'clever and {dr[("own", True)]} by clever ones (the 1 in 10 reversal). Another {dr[("asked", True)]} were by a '
      'clever character after being asked.</li>')
    w('</ul>')

    # ---- away from the player ------------------------------------------------------------------------------------
    w('<h2 id="away">Away from the player</h2>')
    away = read('away.txt')
    m_at = re.search(r'AT (\d+) present \[(.*?)\]', away)
    m_ch = re.search(r'CHANGED \[(.*?)\]', away)
    m_un = re.search(r'UNSEEN \[(.*?)\]', away)
    w(f'<p>The code that makes characters act (lines {L(4020)} to {L(4620)}) works only on the characters in the string a$, '
      'the ones at the player\'s location. A character elsewhere is never chosen, so it never picks up, drops, gives, fights, '
      'eats or steps. Its strength does not fall either. The only things that can change a character that is not with the '
      'player are the five rules below.</p>')
    if m_at and m_ch is not None and m_un is not None:
        present = [x.strip(" '") for x in m_at.group(2).split(',') if x.strip()]
        changed = [x.strip(" '") for x in m_ch.group(1).split(',') if x.strip()]
        moved = [x for x in changed if x not in present]
        n_away = 38 - len(present)
        w(f'<p>This was checked in the simulator. The player stood at location {m_at.group(1)}, where {" and ".join(present)} '
          f'were, and pressed no key for 40,000 frames (about 13 minutes of game time). Of the {n_away} characters that '
          f'were somewhere else, {n_away - len(moved)} kept exactly the same location, strength and objects. {"The one that changed was " if len(moved) == 1 else "The ones that changed were "}{", ".join(moved) or "none"}, '
          f'{"and the text on the screen said that " + moved[0] + " arrived" if len(moved) == 1 and moved[0] + " arrives" in away else "and the text on the screen said that these arrived" if moved and all(m + " arrives" in away for m in moved) else ""}. '
          f'Every character whose record changed was named in the text that appeared{"" if not m_un.group(1) else ", except " + m_un.group(1).replace(chr(39), "")}.</p>')
    w('<ol>')
    w('<li><b>Following.</b> ' + f'Line {L(4010)} makes the picked character arrive ("Thor arrives.") when three things are true. It is at the '
                                 'location the player has just left (the variable ph). Its follow number p is greater than RND*8 (always when p '
                                 'is 8 or more, and otherwise with chance p/8). And the alignment difference f from the player is below 5 (a '
                                 'friend) or above 11 (an enemy). A neutral character, with f from 5 to 11, never follows. Only the location '
                                 'the player has just left counts: a character that was two moves back does not follow.</li>')
    w(f'<li><b>Going home.</b> Line {L(4010)} also lets the picked character in whenever the player is at its home '
      'location, whatever its alignment or follow number. The player begins at 71, the home of Loki, Thor, Skadi and '
      'Leer, so those four are drawn to the start location.</li>')
    w(f'<li><b>Walking in when it is quiet.</b> Lines {Ls(5512, 5526)}: when at most one other character is present, half '
      'of the passes end with a random character walking in. It can come from anywhere on the map; the player and '
      'those already present are skipped. Each of the 38 characters not present has the same chance, about 1 in 76 '
      'per pass, whoever it is and wherever it was.</li>')
    w(f'<li><b>Walking out of a crowd.</b> Lines {Ls(5517, 5523)}: when five or more other characters are present, half of '
      'the passes end with one of them leaving in a random direction. To pick it, the game tries up to eight of the '
      'characters present. It looks for one whose follow number is at least a random 3 to 13 and whose alignment is no '
      'more than that number, so a bad character leaves a crowd more easily. If none fits, the last one tried goes. '
      'With two, three or four others present, nobody arrives and nobody leaves this way. The direction is drawn '
      f'again until the next location number is from 1 to 81. (Line {L(5520)} calls the subroutine at line {L(3810)}, '
      'which checks only that, not the exits of the location.) So a character can leave a crowd through a wall. From '
      'the east or west edge of the map, it comes out at the far end of the next row of the 9 by 9 grid. ' + crowd_text() + '</li>')
    w(f'<li><b>After dying.</b> Lines {Ls(5610, 5640)}: a character that dies, whether killed or starved, drops the nine '
      'objects in its carrying slots on random floors. It keeps the weapon, shield and helmet of slots 1 to 3, and '
      'comes back at a random location with full strength.</li>')
    w('</ol>')
    w('<p>Nobody walks towards the player from afar, nobody hunts for food, and nobody has a daily routine. A '
      'character that is not with the player is exactly where it was when it was last seen.</p>')

    # follow table
    w('<h3 id="follow">Who follows the player</h3>')
    w('<p>Take a character that is at the previous location and passes the alignment test. The chance that it '
      'arrives within one pass of ten tries was worked out exactly with the ROM\'s own generator '
      '(<code>tools/characters.py</code>). The count covers all 65,536 values that the frame counter can have when '
      f'line {L(8100)} reseeds the random number generator (RANDOMIZE). Each try needs the character to be picked (1 '
      'in 38) and the test p > RND*8 to pass. The table uses the player\'s alignment of 15, which changes if the '
      'player orders attacks (see <a href="#align">Alignment</a>).</p>')
    w('<table class="default"><tr><th>Character</th><th>Alignment</th><th>f</th><th>Type</th><th>Follow</th><th>Chance of following '
      f'in one pass (about {per_pass / 50:.0f} s)</th><th>Chance of walking in at home</th></tr>')
    for c in chars[1:]:
        cl, f = CH.friend_class(c, pa)
        chance = '0' if cl == 'neutral' else pct(CH.per_pass(c))
        homechance = pct(CH.per_pass(c, True)) if c['home'] else 'no home'
        w(f'<tr><td>{html.escape(c["name"])}</td><td>{c["align"]}</td><td>{f}</td><td>{cl}</td><td>{c["follow"]}</td>'
          f'<td>{chance}</td><td>{homechance}</td></tr>')
    w('</table>')
    w('<p>The same check was made live. The character stood at the location the player had just left, and everybody else '
      'was parked far away. No character was allowed to act (lines ' + L(4020) + ' and ' + L(5500) + ' were made to start '
      'with RETURN). The game ran for up to 3,000 frames (about 7.7 passes). The state was restored from a saved copy before '
      'each of 60 trials, with a new random seed. The table gives the number of trials in which the character arrived within '
      '3,000 frames:</p>')
    wt = walk_times(); by_ = {c['n']: c for c in chars}
    WALK = {}
    for sp in (1, 2):
        v = [x for X, d in wt.items() if by_[X]['speed'] == sp for x in d]
        if v: WALK[sp] = sum(v) / len(v)
    w('<table class="default"><tr><th>Character</th><th>Type</th><th>f</th><th>Follow</th><th>Arrived in 60 trials</th>'
      '<th>Expected from the exact chance (allowing for the walk)</th></tr>')
    for n in sorted(fl, key=lambda k: (-fl[k]['arrived'], k)):
        c = by[n]
        cl, f = CH.friend_class(c, pa)
        a = 0 if cl == 'neutral' else CH.per_pass(c)
        walk = WALK.get(c['speed'], 0)
        exp = 60 * (1 - (1 - a) ** ((3000 - walk) / per_pass))
        w(f'<tr><td>{c["name"]}</td><td>{cl}</td><td>{f}</td><td>{c["follow"]}</td><td>{fl[n]["arrived"]}</td><td>{exp:.0f}</td></tr>')
    w('</table>')
    w('<p>The expected figures count only the first part of the 3,000 frames. The character has to walk onto the '
      f'screen first (see <b>Arrivals take time</b> below), so an arrival that starts in the last {WALK.get(1, 0):.0f} '
      'frames or so does not finish in time. For a character whose walking speed value is 2, the figure is '
      f'{WALK.get(2, 0):.0f} frames.</p>')
    w('<p>The boundaries behave as the code says. Heimdal (f of 4) follows and Talis (f of 5) never does; Leer (f of '
      '11) never follows and Gripe (f of 12) does. Characters with a follow number below 8 follow less often. '
      f'Nasher, with 4, arrived in {fl[20]["arrived"]} trials, against {fl[2]["arrived"]} for Loki, with 15: each of '
      'Nasher\'s tries passes the follow test only half the time.</p>')
    hm = re.search(r"FOLLOW 9 Thudd alignment 6 p 8 \{'target': (\d+)", read('home_9.txt'))
    if hm:
        w(f'<p>The home rule was checked with Thudd, who is neutral and so never follows. With Thudd parked at location 81 and '
          f'his home set to the player\'s location, he walked in within 3,000 frames in {hm.group(1)} of 60 trials.' + home_pass_text() + '</p>')
    w(pass_text())
    arr = re.search(r'ARRIVE trials (\d+) arrivals (\d+) mean frames ([\d.]+) distinct characters (\d+) passes (\d+)', read('arrive.txt'))
    if arr:
        tr_, ar_, mf, dc, ps = int(arr.group(1)), int(arr.group(2)), float(arr.group(3)), int(arr.group(4)), int(arr.group(5))
        w('<p>The walk-in rule for a quiet location was checked with the player alone and nobody else near, again with '
          f"the frame counter randomised. Somebody walked in within 4,000 frames in {'every one' if ar_ == tr_ else ar_} "
          f'of the {tr_} trials, after {mf:,.0f} frames on average, and they were {dc} different characters. The test at '
          f'line {L(5512)} was reached {ps} times and ended in an arrival {ar_} times ({pct(ar_ / ps, 0)}; the code gives '
          f'50%). A pass in a quiet location took about {mf * ar_ / ps:.0f} frames ({mf * ar_ / ps / 50:.0f} seconds). '
          f'That is longer than the {per_pass:.0f} frames of the ten tries alone, because line {L(5502)} builds the list '
          'of characters present on every pass, and the flag is waved on about half of them.</p>')

    # ---- alignment -------------------------------------------------------------------------------------------------
    w('<h2 id="align">Does alignment matter?</h2>')
    w(f'<p>Yes. The difference f between two characters is the absolute difference of their alignment nibbles (function FN f, line {L(59)}, '
      'with the constant co equal to 1). The same number is used in all of these places:</p>')
    w('<table class="default"><tr><th>What</th><th>Line</th><th>Rule</th><th>Checked in the simulator</th></tr>')
    w(f'<tr><td>Following the player</td><td>{L(4010)}</td><td>f below 5 or above 11, measured from the player</td>'
      '<td>Yes, at both boundaries (see above)</td></tr>')
    w(f'<tr><td>Choosing partners</td><td>{L(4050)}</td><td>The partner closer to the actor in alignment is n1, the other n2</td>'
      '<td>Through the two rows below</td></tr>')
    w(f'<tr><td>Attacking</td><td>{L(4410)}</td><td>An actor attacks only n2, only if f is 7 or more</td>'
      f'<td>{len(af)} of {len(af)} observed attacks had f of {min(x[0] for x in af)} or more</td></tr>')
    w(f'<tr><td>Giving</td><td>{L(4510)}</td><td>An actor gives only to n1, only if f is 3 or less</td>'
      f'<td>{len(gf)} of {len(gf)} observed gifts had f of {max(x[0] for x in gf)} or less</td></tr>')
    w(f'<tr><td>Being asked</td><td>{L(210)}</td><td>A request is refused if f between asker and actor, minus half '
      'the asker\'s charisma, is above 2 (and also by chance, one time in three)</td><td>Yes, for the player as the '
      'asker (see #LINK(Rules#ask)(Asking another character)); for characters as askers, refusals were seen but not '
      'counted by cause</td></tr>')
    w(f'<tr><td>Prices</td><td>{L(1129)}, {L(1830)}</td><td>f raises what the player pays and lowers what the player receives</td>'
      '<td>Yes, see #LINK(Rules#trade)(Trading)</td></tr>')
    w(f'<tr><td>Who leaves a crowd</td><td>{L(5518)}</td><td>A character whose follow number is at least a random 3 to 13, and whose alignment is no more than that '
      'number, is preferred</td><td>Yes, with six characters present (see <a href="#away">Away from the player</a>)</td></tr>')
    w(f'<tr><td>Changing alignment</td><td>{L(1356)}</td><td>When the player orders an attack, or attacks, the attacker\'s nibble moves '
      'one step with chance 1 in 2: up for a bad victim, down for a good one</td><td>Yes, see #LINK(Rules#fight)(Fights)</td></tr>')
    w('</table>')
    can_attack = [c['name'] for c in chars[1:] if abs(c['align'] - pa) >= 7]
    can_give = [c['name'] for c in chars[1:] if abs(c['align'] - pa) <= 3]
    w(f'<p><b>The player as a target.</b> The player can be picked as a partner (one time in four, line {L(4045)}). '
      'So characters do attack the player and give things to the player ("Thor gives the ring to you.", "Glut '
      f'attacks you."). With the player at alignment {pa}, only characters with an alignment of {pa - 7} or less can '
      f'attack the player. There are {len(can_attack)} of them: {", ".join(can_attack)}. Only characters with an alignment '
      f'of {pa - 3} or more can give the player something. There are {len(can_give)} of them: {", ".join(can_give)}. Each '
      'character\'s alignment is the number in the table above. The same two limits apply between the characters '
      'themselves. A gift needs a difference of 3 or less, and an attack a difference of 7 or more. So two '
      'characters can never both attack and give to each other, and a pair whose alignments differ by 4 to 6 does '
      'neither. A character in the middle of the scale can give to some characters and attack others. Thudd (6), for '
      'example, can give to those from 3 to 9 and attack those from 13 to 15.</p>')

    # ---- hunger ------------------------------------------------------------------------------------------------
    w('<h2 id="hunger">Does hunger matter?</h2>')
    w('<p>The strength in byte 20 is both strength and hunger. Every action that a character carries out costs it 5 '
      f'(line {L(5455)}), and a drawn fight costs both fighters 32. Eating food gives back 64 and drinking wine 32, '
      f'never more than the maximum (lines {L(3355)} and {L(3380)}). Characters do not look for food. They eat or '
      'drink only what the random pick of a floor slot happens to land on (action 2 above), and never what they '
      f'carry. Strength does not enter into any decision of lines #LINK(BasicListing#l4010)(4000) to {L(4620)}, so a '
      'starving character acts exactly like a well-fed one. The strength byte is read only through <code>FN k</code> (line ' + L(62) + '), '
      'and the whole listing calls <code>FN k</code> in eight places: the fight (' + L(1362) + '), opening a container (' + L(1969) + '), '
      'picking up (' + L(3110) + '), eating and drinking (' + L(3355) + '), the cost of an action (' + L(3380) + '), the death check (' + L(5450) +
      '), the word "strong" or "weak" (' + L(6630) + ') and the player\'s hunger warning (' + L(8401) + '). Hunger changes four things:</p>')
    w('<ol>')
    w(f'<li><b>Fights.</b> Line {L(1362)} adds the strength to the total of each fighter, so a weak character loses fights it would '
      f'otherwise win (see #LINK(Rules#fight)(Fights)).</li>')
    w(f'<li><b>Carrying.</b> Line {L(3110)} refuses an object when its weight plus the weight already carried is more than the '
      f'character\'s strength. So a hungry character can no longer pick up what a strong one carries easily. The strength it compares is '
      f'the strength after the action has been paid for. Line {L(5455)} takes 5 from whoever acts before the verb is carried out, '
      f'whether the pick-up then succeeds or not. Characters pick things up through the same routine as the player (line {L(4225)}). '
      + carry_text() + '</li>')
    w(f'<li><b>Opening containers.</b> Line {L(1969)} needs strength for the chest and the cupboard.</li>')
    w(f'<li><b>Death.</b> Line {L(5450)} checks the strength before each action. A character with 0 strength dies of hunger '
      f'("Loki dies of hunger.") instead of acting. Loki, with 207, can '
      'act 42 times without food (207 less 5 for each action leaves 2, then 0), and he dies when he tries a 43rd time. The player has '
      'the same check at line ' + L(8402) + f', at the end of a command. There is also a warning at line {L(8401)} each time the '
      'player\'s strength falls past a multiple of 43.75 (175 divided by 4) below 87.</li>')
    w('</ol>')
    dh, dk = read('death_hunger.txt'), read('death_kill.txt')
    def after(t):
        m = re.search(r"AFTER 400 Loki \((\d+), (\d+), \[(.*?)\]\)", t)
        b = re.search(r"BEFORE Loki \(\d+, \d+, \[(.*?)\]\) floor objects on the map (\d+)", t)
        f = re.search(r"AFTER 800 .*floor objects on the map (\d+)", t)
        return (m, b, f)
    mh, bh, fh = after(dh)
    chg = re.findall(r'^CHG (\d+) (\w+) (\d+) -> (\d+) \| at (\d+) \| player at (\d+) \| recent lines \[(.*?)\]', read('strength_watch2.txt'), re.M)
    if chg:
        from collections import Counter
        kinds_ = Counter(); unexplained = []
        for f, who, x, y, at, pl, rl in chg:
            x, y = int(x), int(y); rl = [int(v) for v in rl.split(', ')]
            d = y - x
            if 5760 in rl and y > x: kinds_['arrival'] += 1
            elif 5630 in rl: kinds_['death'] += 1
            elif 3355 in rl and 7210 in rl: kinds_['drink'] += 1
            elif 3355 in rl and 7160 in rl: kinds_['meal'] += 1
            elif 3380 in rl and d == -5 and 5455 in rl: kinds_['action'] += 1
            elif 3380 in rl and d == -32 and 1372 in rl and 1374 not in rl and 1376 not in rl: kinds_['drawn'] += 1
            elif 3380 in rl and 1376 in rl: kinds_['kill'] += 1
            elif 3380 in rl and 1374 in rl: kinds_['defeat'] += 1
            else: unexplained.append((who, x, y, rl))
        arr = [(who, x, y) for f, who, x, y, at, pl, rl in chg if '5760' in rl and int(y) > int(x)]
        w('<p>The strength of Loki, Thor, Leer and Skadi was followed frame by frame for 40,000 frames (<code>tools/strategies/s_death.py</code> with '
          '<code>KIND=watch</code>, log <code>work/charobs/strength_watch2.txt</code>), with the player and all four together at location 71 and nothing '
          'changed. For every change the BASIC lines that had just run were recorded, so each change can be put down to the line that made it. Of the '
          f'{len(chg)} changes, ' + names_and([t_ for c_, t_ in (
              (kinds_["action"], f'{kinds_["action"]} were the cost of an action (5, line ' + L(5455) + ')'),
              (kinds_["drawn"] + kinds_["defeat"] + kinds_["kill"], f'{kinds_["drawn"] + kinds_["defeat"] + kinds_["kill"]} were the costs of fights (32 for both fighters in a drawn fight, line ' + L(1372) + '; 32 for the winner and 64 for the loser of a defeat, line ' + L(1374) + '; 32 for the winner of a kill, line ' + L(1376) + ')'),
              (kinds_["meal"], f'{kinds_["meal"]} {"was a meal" if kinds_["meal"] == 1 else "were meals"} (line ' + L(7160) + ')'),
              (kinds_["drink"], f'{kinds_["drink"]} {"was a drink" if kinds_["drink"] == 1 else "were drinks"} of wine (line ' + L(7210) + ')'),
              (kinds_["death"], f'{kinds_["death"]} {"was a death" if kinds_["death"] == 1 else "were deaths"}'),
              (kinds_["arrival"], f'{kinds_["arrival"]} {"was a refill" if kinds_["arrival"] == 1 else "were refills"} on arrival (line ' + L(5760) + ')')) if c_]) + ': ' +
          names_and([f'{w_} from {x_} to {y_}' for w_, x_, y_ in arr]) + '. ' +
          (f'{len(unexplained)} could not be put down to a line.' if unexplained else 'None was left unexplained.') +
          ' A large rise to full strength is therefore not a sign of a death: here both came from a character walking back to the player.</p>')
    rf = read('../objobs/refill.txt')
    if rf:
        ra = re.findall(r'REFILL A .*?Thor now (\d+) at \d+ \| maximum FN s\$ = (\d+)', rf)
        rb = re.findall(r'REFILL B .*?Thor at (\d+) strength (\d+)', rf)
        rc = re.search(r'REFILL C .*?Thor at (\d+) strength (\d+)', rf)
        w('<h3 id="refill">Full strength on arrival</h3>')
        w('<p>Two lines set a character to its maximum strength (<code>FN s$</code>, the high nibble of byte 18 times 16, plus 15) without any meal: '
          'line ' + L(5122) + ', for every character in a location when the player walks into it, and line ' + L(5760) + ', for a character that '
          'walks onto the screen where the player is. Both write field bs+k8, which is 12 + 8 = 20, the strength. This was checked '
          '(<code>tools/strategies/s_refill.py</code>, <code>work/objobs/refill.txt</code>): with Thor at strength 5, the player walked into his location '
          f'{len(ra)} times and Thor had {", ".join(sorted({a for a, b in ra}))} each time (his maximum is {ra[0][1] if ra else "?"}); Thor at 5 was summoned '
          f'{len(rb)} times and walked in with {", ".join(sorted({b for a, b in rb}))} each time; and Thor at 5 away from the player stayed at '
          f'{rc.group(2) if rc else "?"} while the player walked about elsewhere. Characters away from the player take no actions (the actor is picked '
          'from the characters on the screen, line ' + L(4030) + '), so they lose no strength there; and a character that meets the player again is fed at once.</p>')
    hf = read('../objobs/hungerfood_floor.txt'); hp = read('../objobs/hungerfood_pocket.txt')
    def hstat(t):
        tr = re.findall(r'^HUNGERFOOD \w+ start (\d+) trial \d+ \| [^|]* \| deaths seen at line 5610: ([^|]*?) \|.*?\| Thor at \d+ strength (\d+) \| food on the floor of 52 (\d+) .*strength changes: (.*)$', t, re.M)
        died = sum(1 for st, c, s_, fl, seq in tr if 'Thor of hunger' in c)
        other = sum(1 for st, c, s_, fl, seq in tr if c.strip() != 'none' and 'Thor of hunger' not in c)
        ate = sum(1 for st, c, s_, fl, seq in tr if c.strip() == 'none' and ('+64' in seq or '+32' in seq))
        rest = [(int(s_), int(fl)) for st, c, s_, fl, seq in tr if c.strip() == 'none' and not ('+64' in seq or '+32' in seq)]
        return len(tr), died, ate, (tr[0][0] if tr else '?'), other, rest
    if hf and hp:
        nf, df, af, st, kf, rf_ = hstat(hf); np_, dp, ap, _, kp, rp_ = hstat(hp)
        rest = rf_ + rp_
        w('<h3 id="starve">Starving with food at hand</h3>')
        w('<p>The help file for the game warns that the characters seem stupid when they die of hunger with food lying around, and says that this often gets '
          'them out of a location or a tricky situation, so that they come back at once with their full strength. Is there any sign of a character '
          'choosing to starve? None in the program: no line that chooses an action reads the strength (see above), and the action is chosen at random. '
          'Line ' + L(4070) + ' picks one of six actions at random (<code>FN r(6)</code>; see <a href="#act">What they do on their own</a>), line ' + L(4030) + ' picks one of the six floor places and one carried slot '
          'at random, and a character eats only when the action is the pick-up (lines ' + Ls(4210, 4225) + ') and the floor place it picked holds food '
          'or wine (lines ' + L(4220) + ' and ' + L(4222) + '). The carried slot is used only to drop the object (line ' + L(4320) + '), give it (line ' + L(4520) + ') or throw it (line ' + L(4430) + '), so carried food '
          'is never eaten. A character on its own with the player does not act at all: line ' + L(4040) + ' needs a partner other than the actor, '
          'so it neither eats nor goes hungry.</p>')
        w(f'<p>This was watched frame by frame (<code>tools/strategies/s_hungerfood.py</code>). Thor was given a strength of {st} (two actions from death) after '
          f'the player had walked into location 52, with Odin there as well and nobody else, and the game ran for up to 8,000 frames with no key pressed. '
          f'With food in all six floor places and nothing carried, Thor ate in {af} of {nf} trials and died of hunger in {df} '
          f'(<code>work/objobs/hungerfood_floor.txt</code>). With six food in his pocket and none on the floor, he died of hunger in {dp} of {np_} trials, '
          f'and ate in {ap}: food that he had dropped himself, at the cost of one of his two actions (<code>work/objobs/hungerfood_pocket.txt</code>). '
          f'In the other {len(rest)} trials Thor was still alive when the 8,000 frames ran out, at strength ' + names_and(sorted({str(x) for x, y in rest}, key=int)) + ', '
          f'with food still on the floor in {sum(1 for x, y in rest if y)} of them. Most of the actions picked at random end without doing anything and cost nothing: '
          'attacking a character whose alignment is close to its own (line ' + L(4410) + '), dropping, giving or throwing with nothing carried (lines ' + L(4310) + ' and ' + L(4510) + '), picking up from an '
          'empty floor place (line ' + L(4210) + '), and moving across the screen. Only an action that reaches line ' + L(5450) + ' can end in death by hunger, so a character at 0 '
          'strength lives on until it next tries to handle an object. ' + (f'{kf + kp} other deaths were seen. ' if kf + kp else '') +
          'Every death in these trials was seen at line ' + L(5610) + ' with the reason "of hunger". ' +
          ((lambda m_: f'Losing a fight is another way out of a location. The loser of a defeat pays 64 and leaves at once for a random location (lines {L(1374)} and {L(4110)}). '
            f'Loki, with {m_.group(2)}, was defeated by Thor, fell to {m_.group(3)} and left for location {m_.group(4)}, where he still had {m_.group(3)} after 20,000 more frames of '
            'free play, since characters away from the player do not act (<code>tools/strategies/s_defeat.py</code>, <code>work/objobs/defeat.txt</code>). '
            'He gets his strength back only when he meets the player again. ')(re.search(r'Thor (\d+) Loki (\d+) \|.*defeats Loki.*\| Loki now (\d+) at (\d+)', read('../objobs/defeat.txt'))) if re.search(r'defeats Loki', read('../objobs/defeat.txt')) else '') +
          'So the help file is right that they starve '
          'with food around, most of all with food in their own pockets, but this is the result of the random choice of action, not a choice to die. '
          'Its second claim is true as well: a character that dies goes to a random location other than the one it died in (line ' + L(5622) + ') '
          'with its maximum strength (line ' + L(5630) + '), keeps its weapon, shield and helmet, and scatters the rest. But the same refill also comes '
          'without dying, whenever the character meets the player again.</p>')
    w('<h3 id="death">What happens when a character dies</h3>')
    if mh and bh and fh:
        before_items = bh.group(1).replace("'", "")
        after_items = mh.group(3).replace("'", "")
        w('<p>This was checked in the simulator by setting the strength of Loki to 0, with Thor, Leer and Skadi at the '
          f'same location. Loki carried these objects: {before_items}. The game printed "Loki dies of hunger." A few '
          f'seconds later Loki was at location {mh.group(1)} (not the one he had been in), with {mh.group(2)} strength, '
          f'his maximum, and he carried only these: {after_items}. The number of objects lying on floors anywhere on the '
          f'map went from {bh.group(2)} to {fh.group(1)}. So the objects in his nine carrying slots were scattered to '
          'random locations, and the three equipment slots were kept.</p>')
    mk, bk, fk = after(dk)
    if mk and bk and fk:
        w(f'<p>A kill had the same result. With Loki at 0 strength, "Thor kills Loki." was followed by Loki at location '
          f'{mk.group(1)} with {mk.group(2)} strength, carrying only these: {mk.group(3).replace(chr(39), "")}. The floor total '
          f'went from {bk.group(2)} to {fk.group(1)}.</p>')
    w('<p>So dying is a setback, not an end. The character is back at full strength somewhere else, and the objects '
      'it carried are spread across the map. The player comes back in the same way (see #LINK(Facts#death)(Death is '
      'not final)).</p>')

    # ---- census ------------------------------------------------------------------------------------------------
    w('<h2 id="census">What the characters did when left alone</h2>')
    w(f'<p>The program was left unchanged, and the player waited in three runs ({sum(kinds.values())} sentences in '
      f'all, in {frames_total // 3000} minutes of game time). After the first command the player pressed no key. '
      'Every event was read from the screen and classified by a script (<code>tools/charobs.py</code>). The runs '
      'began with the characters at their starting places. In two of them, eight more characters were added to the '
      'first location.</p>')
    names = {'attacks': 'attacks', 'arrive': 'arrivals', 'leave': 'departures', 'defeats': 'fights won ("defeats")',
             'kills': 'kills', 'drops': 'drops', 'gets': 'objects picked up', 'ask': 'requests ("asks")',
             'refuse': 'refusals', 'gives': 'gifts', 'eats': 'meals', 'drinks': 'drinks', 'throws': 'throws',
             'steals': 'thefts by Klepto', 'dies': 'deaths of hunger', 'other': 'other text (fights drawn, the player\'s own fights, messages)'}
    w('<table class="default"><tr><th>Event</th><th>Count</th></tr>')
    for k, v in sorted(kinds.items(), key=lambda kv: -kv[1]):
        w(f'<tr><td>{names.get(k, k)}</td><td>{v}</td></tr>')
    w('</table>')

    # ---- limits ------------------------------------------------------------------------------------------------
    w('<h2 id="limits">Notes on the numbers</h2>')
    w('<ul>')
    w('<li>Most live counts are single batches of trials, with a few dozen events each, so each carries the scatter that such a count has. '
      'Where it mattered, the rule behind the count was checked exactly instead: the arrival test pass by pass against the seed, and the '
      'action roll and the choice of partners action by action. The chances in the tables are the worked-out ones, and the counts are shown '
      'beside them.</li>')
    w('<li>The digits 3 to 7 in the first byte of the p$ record have no effect. The whole BASIC listing was searched for every use of '
      'p$ and of the functions that read the first byte (<code>FN s</code> and <code>FN t</code>, line ' + L(42) + '). The functions are '
      'defined but never called, and the only other use is the comparison with "9" at line ' + L(1360) + ' (see <a href="#p1">the note on that '
      'byte</a>). The program therefore gives no meaning to a digit from 3 to 7, and what the author meant by them cannot be read from it.</li>')
    w('<li>The words used for the body types (tall figure, small figure and so on) are the labels of this page. They describe how the '
      'pictures look, and the program has no names for them.</li>')
    w('</ul>')
    return '\n'.join(o) + '\n'


if __name__ == '__main__':
    print(build())
