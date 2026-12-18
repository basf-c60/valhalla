"""Write the Map page (game-places.ref): the 81 locations, their regions, names and owners, how their pictures are drawn,
and how the player can get in and out. Everything is read from the memory image (work/mem.bin) and from the logs of the
simulator runs in work/ (strategies s_mapwalk, s_mapcond, s_mapring and s_mapdeath)."""
import os, re, sys, html
from collections import deque
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import vars as V
import characters as CH

mem = bytes(16384) + open(os.path.join(ROOT, 'work/mem.bin'), 'rb').read()
VA = V.parse(mem)
M, S, D = VA['m$'][2], VA['s$'][2], VA['d$'][2]
DN = ['north', 'northeast', 'east', 'southeast', 'south', 'southwest', 'west', 'northwest']
DD = [9, 10, 1, -8, -9, -10, -1, 8]
TERR = {1: 'icy waste', 2: 'marsh', 3: 'plain', 4: 'lakes', 5: 'forest', 6: 'mountains', 7: 'cave', 8: 'hall'}
PHRASE = {1: 'an icy waste', 2: 'a marsh', 3: 'a plain', 4: 'an area of lakes', 5: 'a forest', 6: 'the mountains', 7: 'a cave'}
HELLCOL = {56, 57, 65, 66, 81}
DEATH = (30, 39, 21)
FEATURE = {0: 'tower with a flag', 1: 'two towers joined by a wall', 2: 'tower on a battlemented wall',
           3: 'two towers and a gateway', 4: 'low building', 5: 'open cupboard', 6: 'shut cupboard', 7: 'door',
           8: 'open chest', 9: 'shut chest', 10: 'small window', 11: 'tall window', 12: 'portcullis', 13: 'black sky'}


def word(n):
    b = D + (n - 1) * 11
    return bytes(mem[b + 1:b + 1 + mem[b]]).decode('latin1').replace('\x80', ' ')


def rec(h): return mem[M + (h - 1) * 18: M + h * 18]


def sprec(h):
    t = rec(h)[0]
    return mem[S + (t - 129) * 9: S + (t - 128) * 9] if t > 128 else None


def region(h):
    if h <= 45: return 'Hell'
    return 'Asgard' if (h - 1) % 9 > 4 else 'Midgard'


def terrain(h):
    t = rec(h)[0]
    if t > 128: t = sprec(h)[0]
    return t or 3


def far(h):
    if h > 72: return 3
    t = terrain(h + 9) if rec(h + 9)[0] else 3
    return 6 if t == 8 else t


def name(h):
    sp = sprec(h)
    return word(sp[1]) if sp and sp[1] else ''


def printed(h):
    """The description line 3900 builds: 'You are in ' + name (+ ' hall') + ', which is in ' + terrain + ' in ' + region."""
    n = name(h); x = 'You are in '
    if n: x += n + (' hall' if len(n) > 1 and n[-2] == "'" else '') + ', which is in '
    te = terrain(h)
    if te < 8: x += PHRASE[te] + ' in '
    return x + region(h) + '.'


def display(h):
    n = name(h)
    return (n + ' hall' if n.endswith("'s") else n) if n else TERR[terrain(h)]


def owner(h):
    n = name(h)
    return n[:-2] if n.endswith("'s") else ''


def cond_text(o, need):
    if not o: return ''
    if o <= 39: return (f'{word(o)} must be there' if need else f'{word(o)} must not be there')
    return (f'carry {word(o)}' if need else f'do not carry {word(o)}')


def exits(h):
    """[(direction index, destination, kind, o1, o2)]: kind 'plain' (line 3860) or 'special' (lines 3865-3874)."""
    out = []; b = rec(h)[1]; sp = sprec(h)
    for k in range(8):
        nx = h + DD[k]
        if (b >> (7 - k)) & 1: out.append((k, nx, 'plain', 0, 0))
        elif sp and (sp[4] >> (7 - k)) & 1: out.append((k, nx, 'special', sp[2], sp[3]))
    return out


def features(h):
    out = []
    x = rec(h)[17]
    if x: out.append(x)
    sp = sprec(h)
    if sp: out += [y for y in sp[5:9] if y]
    return out


def feature_text(x):
    p, pos = x >> 4, x & 15
    return f'{FEATURE.get(p, "feature %d" % p)} at {pos}'


def names_and(xs):
    return xs[0] if len(xs) == 1 else ', '.join(xs[:-1]) + ' and ' + xs[-1]


def read(p):
    p = os.path.join(ROOT, 'work', p)
    return open(p).read() if os.path.exists(p) else ''


def L(n): return f'#LINK(BasicListing#l{n})({n})'


def exit_cross():
    """The special exits that the real-game walkthrough run crossed (from its log), and all special exits."""
    spec = [(h, DN[k], nx, o1, o2) for h in range(1, 82) for k, nx, kind, o1, o2 in exits(h) if kind != 'plain']
    used = set(); prev = 71
    for l in read('playthrough_live.txt').split('\n'):
        m = re.match(r'\s*\d+ (.+?)\s+h=(\d+)', l)
        if not m: continue
        cmd, h = m.group(1), int(m.group(2))
        if cmd.startswith('go ') and h != prev and cmd[3:] in DN:
            k = DN.index(cmd[3:])
            for kk, nx, kind, o1, o2 in exits(prev):
                if kk == k and nx == h and kind != 'plain': used.add((prev, cmd[3:], h, o1, o2))
        prev = h
    return [s_ for s_ in spec if s_ in used], spec


def band_count():
    """How many of the pictures in images/locations have the yellow band of #R58124 (yellow paper over most of rows 13 to 15)."""
    try:
        from PIL import Image
    except ImportError:
        return None
    yes = n = 0
    for h in range(1, 82):
        if terrain(h) in (1, 7, 8): continue
        p = os.path.join(ROOT, f'images/locations/loc_{h:02d}.png')
        if not os.path.exists(p): return None
        im = Image.open(p).convert('RGB'); n += 1
        px = [im.getpixel((x, y)) for x in range(0, 512, 16) for y in (212, 228, 244)]
        yes += sum(1 for q in px if q[0] > 150 and q[1] > 150 and q[2] < 80) > len(px) / 2
    return yes, n


def reach(use_special, use_ring, use_death, start=71):
    seen = {start}; q = deque([start])
    if use_death:
        for d in DEATH:
            if d not in seen: seen.add(d); q.append(d)
    while q:
        h = q.popleft(); nxt = [nx for k, nx, kind, o1, o2 in exits(h) if kind == 'plain' or use_special]
        if use_ring and rec(h)[2]: nxt.append(rec(h)[2])
        for x in nxt:
            if x not in seen: seen.add(x); q.append(x)
    return seen


def build():
    o = []; w = o.append
    chars = CH.characters()
    homes = {}
    for c in chars:
        if c['home'] and c['n'] > 1: homes.setdefault(c['home'], []).append(c['name'])
    obs = read('mapobs_a.txt') + read('mapobs_b.txt')
    arrive = {int(a): t for a, t in re.findall(r'^ARRIVE (\d+) from \d+ at \d+ \| (.*)$', obs, re.M)}
    moves = {(int(a), d): int(b) for a, d, b in re.findall(r'^MOVE (\d+) (\w+) to (\d+)', obs, re.M)}
    again = {int(a) for a in re.findall(r'^ARRIVE (\d+) ', read('mapobs_again.txt'), re.M)}

    # ---- short answers ---------------------------------------------------------------------------------------
    w('<h2 id="short">Short answers</h2><ul>')
    w(f'<li><b>Background.</b> The picture of a location is built from four things: its terrain, the terrain of the location to its '
      'north (drawn on the skyline), up to five building features stored with the location, and random details. Both random number '
      f'generators are seeded from the location number, so the random details come out the same on every visit (lines {L(7010)} to {L(7039)}). '
      '<a href="#draw">More</a>.</li>')
    w(f'<li><b>Regions.</b> Only the location number decides the region (line {L(3915)}). Locations 1 to 45 are Hell. Of '
      'the rest, the left five columns are Midgard and the right four are Asgard. <a href="#regions">More</a>.</li>')
    w('<li><b>Owners.</b> A location has an owner only in its name. The special-location record holds a word for the '
      'name, and a name such as "Krank\'s" is printed as "Krank\'s hall". The name has no other effect, and the owner '
      'need not live there. <a href="#owners">More</a>.</li>')
    w('<li><b>Getting in.</b> Every location can be entered, but not always freely. A move needs an exit in the map '
      'data. A special location has extra exits with conditions: an object must be carried or not carried, or a '
      'character must be there or not there. These conditions belong to the location being left. Ringways need the '
      'ring, and a player who dies comes back at 30, 39 or 21. <a href="#moves">More</a>.</li>')
    w('</ul>')

    # ---- grid ------------------------------------------------------------------------------------------------
    w('<h2 id="grid">The 81 locations</h2>')
    w('<p>The world is a grid of 9 by 9 locations held in the array m$ (#R48951), with one 18-byte record each. '
      'North is at the top: a location is 9 more than the one to its south, and 1 more than the one to its west '
      f'(line {L(3810)}). Each cell below gives the number, the name or the terrain, and (by its colour) the region. '
      'A cell with a red edge is a special location, which has a record in s$ as well. "R" marks a ringway, and "D" '
      'a place where a dead player comes back.</p>')
    col = {'Hell': '#f4c7c3', 'Midgard': '#d9ead3', 'Asgard': '#cfe2f3'}
    w('<table class="mapgrid" style="border-collapse:collapse;margin:0.5em 0">')
    for row in range(8, -1, -1):
        w('<tr>')
        for c_ in range(9):
            h = row * 9 + c_ + 1
            sp = sprec(h)
            label = display(h)
            marks = (' R' if rec(h)[2] else '') + (' D' if h in DEATH else '')
            style = ('width:6.5em;height:3.2em;vertical-align:top;font-size:0.85em;padding:3px;'
                     f'background:{col[region(h)]};' + ('border:2px solid #a00;' if sp else 'border:1px solid #888;'))
            w(f'<td style="{style}"><b>{h}</b>{marks}<br>{html.escape(label)}</td>')
        w('</tr>')
    w('</table>')
    w('<p>The colours are Hell (red), Midgard (green) and Asgard (blue). The exits are drawn on the map on the '
      '#LINK(Pictures)(Pictures) page.</p>')
    w('<p>A location record in m$ holds these bytes:</p>')
    w('<ul>')
    w('<li>Byte 1: the terrain (1 to 8), or 128 plus the number of a special-location record.</li>')
    w('<li>Byte 2: the exits, one bit for each direction, from north (bit 7) round to north-west (bit 0). Line '
      f'{L(3760)} reads them into the array c().</li>')
    w('<li>Byte 3: the ringway destination.</li>')
    w('<li>Bytes 4 and 5: the money on the floor.</li>')
    w('<li>Bytes 6 to 17: six objects, with their positions on the screen (position 255 is inside the chest or '
      'cupboard there).</li>')
    w('<li>Byte 18: a building feature.</li>')
    w('</ul>')
    w('<p>There are 36 special-location records in s$ (#R50756), 9 bytes each. A record holds the terrain, a word '
      'for the name, the objects or characters o1 and o2 of the conditions, more exits (which line '
      f'{L(3765)} reads into the array k()), and four more building features.</p>')

    # ---- regions ---------------------------------------------------------------------------------------------
    w('<h2 id="regions">Regions</h2>')
    cnt = {r_: [h for h in range(1, 82) if region(h) == r_] for r_ in ('Hell', 'Midgard', 'Asgard')}
    w(f'<p>The region is not stored anywhere. Line {L(3915)} works it out from the location number when the '
      'description is printed. The location is in Hell if the number is 45 or less (the bottom five rows). Otherwise '
      'it is in Asgard if the column, (h-1) mod 9, is above 4 (the right four columns), and in Midgard if not. That '
      f'gives {len(cnt["Hell"])} locations in Hell, {len(cnt["Midgard"])} in Midgard (46 to 50, 55 to 59, 64 to 68 '
      f'and 73 to 77) and {len(cnt["Asgard"])} in Asgard (51 to 54, 60 to 63, 69 to 72 and 78 to 81). The region is '
      'used for nothing else.</p>')
    ending = [h for h, t in arrive.items() if h == 80 and 'congratulates you' in t]
    seen_ok = sum(1 for h, t in arrive.items() if printed(h) in t.replace('\x80', ' '))
    if arrive:
        w('<p>This was checked in the simulator by walking into every location (see <a href="#gallery">the '
          f'pictures</a>). For {seen_ok} of the {len(arrive) - len(ending)} locations whose description could be read, '
          'the game printed exactly the description worked out here from the data, region and name included. The space '
          'in "the Pits" (11) and "El Vinos" (66) is character 128, a blank block graphic, in the name.'
          + (' At 80 (VALHALLA) the description scrolled away at once. Walking in there starts the ending, in which every '
             'character arrives and congratulates the player (line ' + L(5135) + '; see #LINK(Facts#ending)(The ending)).' if ending else '') + '</p>')
    w(f'<p>The pictures use a second, different list. Line {L(7010)} sends graphics command 19, which selects the red colours of Hell '
      '(#R64450), for the locations below 46. It also sends it for ' + names_and([f'{h} ({display(h)}, {region(h)})' for h in sorted(HELLCOL)]) +
      '. So these five places are drawn in the colours of Hell, although the game says that they are in Midgard or '
      'Asgard.</p>')

    # ---- drawing ---------------------------------------------------------------------------------------------
    w('<h2 id="draw">How the picture is drawn</h2>')
    w(f'<p>When the player arrives (line {L(5105)}), line {L(3760)} reads the location record: the terrain te, the '
      'exits and the ringway. (For a special location the terrain is looked up in s$, and a terrain of 0 becomes 3, '
      f'a plain.) Line {L(3770)} sets tb, the terrain of the location to the north (3 for the top row, 6 for a hall). '
      'Then the subroutine at line ' + L(7010) + ' draws the picture:</p><ol>')
    w(f'<li>RANDOMIZE h*ln*k5, that is 500 times the location number, so that every random choice that follows comes out the same each '
      'time the location is drawn.</li>')
    w('<li>Graphics command 19 for the Hell colours, as described under <a href="#regions">Regions</a>.</li>')
    band = band_count()
    w('<li>Graphics command 1 (#R58051) with the two halves of the location number, te and tb. It seeds the scenery\'s own random '
      'number generator from the location number (#R56885), clears the picture, and draws the terrain te (the routines are listed on '
      'the #LINK(Pictures)(Pictures) page). One time in four, by that generator, it adds a yellow band across rows 13 to 15, but never '
      'in an icy waste, a cave or a hall.' + (f' In the pictures below, {band[0]} of the {band[1]} locations where the band can appear have one.' if band else '')
      + ' Then, if te is below 6 and tb is not below te, it draws the terrain tb as a skyline in the top six rows. For example, there are '
      'mountains on the horizon when the location to the north is mountains, and a strip of water when it is lakes. Mountains, '
      'caves and halls fill the whole picture, so they show no skyline.</li>')
    w(f'<li>For a hall (te 8, line {L(7012)}), a row of tall windows (graphics command 18, feature 11). The first is '
      'at position 1, 2 or 3, and each of the others is 2 to 5 places further on, up to position 14. The style of '
      'the hall\'s ceiling is chosen by the scenery generator.</li>')
    w(f'<li>The building feature in byte 18 of the location record, and for a special location the four in its s$ record (lines '
      f'{L(7015)} and {L(7018)}). Each is a graphics command 18 whose high nibble is the feature and whose low nibble is the position. A castle (features 0 to 3) then gets a row of windows (lines {L(7022)} to {L(7030)}): 4 for feature 0, 6 for '
      'feature 1, 3 small ones for feature 2, and 5 in a fixed pattern for feature 3. In features 0 and 1 the second window is tall, the '
      'fifth window of feature 1 is small, and the rest are small or tall at random. A low building (feature 4) gets a small window one '
      f'time in two, and a door one time in four (lines {L(7035)} and {L(7037)}).</li></ol>')
    w(f'<p>The objects on the floor and the characters present are drawn after that (lines {L(5110)} to {L(5125)}), so they are not '
      'part of the background.</p>')
    tcount = {}
    for h in range(1, 82): tcount[terrain(h)] = tcount.get(terrain(h), 0) + 1
    w('<p>Terrain of the 81 locations: ' + ', '.join(f'{TERR[t]} {n}' for t, n in sorted(tcount.items())) + '. Locations whose '
      f'picture has a skyline: {sum(1 for h in range(1, 82) if terrain(h) < 6 and far(h) >= terrain(h))}.</p>')
    variants = ''
    if again:
        from PIL import Image, ImageChops
        cls = {'same': [], 'band': [], 'flag': [], 'other': []}
        for h in sorted(again):
            pa, pb = (os.path.join(ROOT, f'images/locations/loc_{h:02d}{x}.png') for x in ('', '_b'))
            if not (os.path.exists(pa) and os.path.exists(pb)): continue
            d = ImageChops.difference(Image.open(pa).convert('RGB'), Image.open(pb).convert('RGB'))
            top = d.crop((0, 0, 512, 200)).getbbox()
            if d.getbbox() is None: cls['same'].append(h)
            elif top is None: cls['band'].append(h)
            elif top[2] - top[0] <= 12 and top[3] - top[1] <= 14: cls['flag'].append(h)
            else: cls['other'].append(h)
        n = sum(len(v) for v in cls.values())
        groups = re.findall(r'^GROUP (.*)$', read('mapobs_flags.txt'), re.M)
        if n:
            ending80 = 80 in cls['other']
            other = [h for h in cls['other'] if h != 80]
            variants = (f' Every location was entered a second time from another direction (<code>AGAIN=1</code>), and the two pictures were compared. '
                        f'In {len(cls["same"]) + len(cls["band"])} of the {n} the background was the same: {len(cls["same"])} {"was" if len(cls["same"]) == 1 else "were"} identical pixel for pixel, '
                        f'and {len(cls["band"])} differed only on the ground where the player stands, because the player walked in from another side. '
                        f'In {len(cls["flag"])} ({names_and(list(map(str, cls["flag"])))}) only the flag on a tower differed: it waves at random while the '
                        f'game waits (graphics command 20, line {L(8110)}). In {len(other)} ({names_and(list(map(str, other)))}) the colours and stippling '
                        'of the buildings differed' + (', and at 80 the characters of the ending were in the picture' if ending80 else '') + '.')
            if groups:
                variants += (' So a building is not always drawn the same way. It also depends on values that the previous picture left in the '
                             'variables of the graphics code. Location 48, drawn three times in a row, came out one way the first time and another way '
                             'the next two times. It was also drawn after the scenery flags at #R57151 had been set to ten different values '
                             '(<code>FLAGS=...</code>), and the pictures fell into three groups: '
                             + names_and([f'flags {names_and(g.split())}' for g in groups]).replace(' and flags', '; and flags').replace(', flags', '; flags')
                             + '. (The first group is the first picture of that run.) One cause is clear in the code. Command 1 keeps bits 0 to 2 of the '
                             'flags from the picture before (#R58091), and bit 2 is the Hell colours bit set by command 19. So a building drawn while that '
                             'bit is still set comes out in the colours of Hell. In the game\'s data this cannot happen, because every location drawn in '
                             'Hell colours clears the bit again: it is a cave or a hall (#R58759 and #R58968), or it has a castle or a low building, whose '
                             'colours clear it at #R57223. What else carries over from one '
                             'picture to the next was not identified.</p><table class="mapvariants" style="width:100%"><tr>'
                             + ''.join(f'<td style="width:33%;vertical-align:top;font-size:0.85em;text-align:center"><img style="width:100%" src="../images/locations/var48_{v}.png" alt="Location 48 drawn with the scenery flags left at {v}"><br>flags left at {v}</td>' for v in (0, 1, 4))
                             + '</tr></table><p>')
    w('<h3 id="gallery">Every location as the game draws it</h3>')
    w('<p>Each picture was taken in the simulator after the player had walked into the location with a real command, with nobody '
      'else there and nothing carried (<code>tools/strategies/s_mapwalk.py</code>). So it shows the background, the objects that lie '
      'there at the start, and the player. North is at the top, as in the grid above.' + variants + '</p>')
    w('<table class="mapgallery" style="border-collapse:collapse;width:100%">')
    GTD = 'width:11.1%;vertical-align:top;font-size:0.8em;padding:2px;text-align:center'
    for row in range(8, -1, -1):
        w('<tr>')
        for c_ in range(9):
            h = row * 9 + c_ + 1
            img = f'loc_{h:02d}.png'
            if os.path.exists(os.path.join(ROOT, 'images/locations', img)):
                alt = f'Location {h}: {name(h) + ", " if name(h) else ""}{TERR[terrain(h)]} in {region(h)}'
                w(f'<td style="{GTD}"><img style="width:100%" src="../images/locations/{img}" alt="{html.escape(alt)}"><br>{h} {html.escape(display(h))}{" (after the ending)" if h == 80 else ""}</td>')
            else:
                w(f'<td style="{GTD}">{h}</td>')
        w('</tr>')
    w('</table>')

    # ---- owners ----------------------------------------------------------------------------------------------
    w('<h2 id="owners">Names and owners</h2>')
    named = [h for h in range(1, 82) if name(h)]
    w('<p>Only special locations can have a name. Byte 2 of the s$ record is a word in the vocabulary, and line '
      f'{L(3905)} prints it in the description. If the word ends in "\'s", the game adds " hall". That is the only '
      'place where the name is used, so "owning" a location means no more than that. Of the 36 special locations, '
      f'{len(named)} have a name:</p>')
    w('<table class="default"><tr><th>Location</th><th>Printed as</th><th>Owner</th><th>Terrain</th><th>Region</th><th>The owner\'s home</th><th>Characters whose home it is</th></tr>')
    by = {c['name']: c for c in chars}
    for h in named:
        n = name(h); own = owner(h)
        hm = by[own]['home'] if own in by else None
        w(f'<tr><td>{h}</td><td>{html.escape(n + (" hall" if own else ""))}</td><td>{own or "-"}</td><td>{TERR[terrain(h)]}</td><td>{region(h)}</td>'
          f'<td>{(str(hm) + (" (here)" if hm == h else "")) if own else "-"}</td><td>{", ".join(homes.get(h, [])) or "-"}</td></tr>')
    w('</table>')
    owners = [(h, owner(h)) for h in named if owner(h)]
    match = [h for h, own in owners if own in by and by[own]['home'] == h]
    w(f'<p>So {len(owners)} halls have an owner: ' + ', '.join(f'{own} ({h})' for h, own in owners) + f'. Krank has two. Only '
      + ' and '.join(f'{owner(h)}\'s hall at {h}' for h in match) + (' are' if len(match) > 1 else ' is') + ' also the owner\'s home in the sense of the characters\' rule. '
      '(That home is byte 3 of the p$ record, which draws a character to the player when the player is there; see the #LINK(Characters#away)(Characters page).) '
      'The other halls belong to characters whose home is elsewhere: ' + ', '.join(f'{own} ({h}) lives at {by[own]["home"]}' for h, own in owners if own in by and by[own]['home'] != h) + '.</p>')
    w('<p>The conditions of two halls do mention their owner. The special exit out of Loki\'s hall (72) cannot be '
      'used while Loki is there (it also needs Skornir to be carried), and the three special exits out of Krank\'s hall at 65 cannot be used while Krank is '
      'there. These are the ordinary conditions described under <a href="#moves">Getting in and out</a>, not a rule '
      'about owners.</p>')
    homelist = sorted(homes.items())
    w('<p>The homes of the characters, by location: ' + '; '.join(f'{h}: {", ".join(v)}' for h, v in homelist) + '.</p>')

    # ---- moves -----------------------------------------------------------------------------------------------
    w('<h2 id="moves">Getting in and out</h2>')
    w(f'<p>A move ("go north", line {L(1065)}) is tested in two steps. First the subroutine at line {L(3860)} (cango) looks at the location '
      'the player is leaving:</p><ol>')
    w('<li>If its exit bit for that direction is set (the array c(), from byte 2 of the m$ record), the way is open.</li>')
    w('<li>Otherwise, if it is a special location and its s$ record opens that direction (the array k()), the way is '
      f'open only if the conditions of that special location hold (lines {L(3870)} to {L(3874)}). If o1 is an object, '
      'whoever is moving must carry it; if it is a character, it must be at the location. If o2 is an object, it '
      'must not be carried; if it is a character, it must not be at the location. The same two conditions apply to '
      'every special exit of that location.</li>')
    w('<li>Otherwise the reply is "The way north is blocked." (error 14).</li></ol>')
    w('<p><b>The reply never says why.</b> Whatever fails, a missing exit or a special exit whose condition is not met, '
      'the reply is the same "The way north is blocked." (with the direction that was tried). A wall and a refused special exit '
      'cannot be told apart from the text. The player has to work out the condition, for example from the characters listed '
      'in the room description or from the objects carried. Checked in the simulator (<code>tools/strategies/s_blocked.py</code>) '
      'at Loki\'s hall (72), where the exit north needs Skornir to be carried and Loki to be absent: with neither condition met, '
      'with only one of them met, and in a direction with no exit at all, the reply was exactly "The way north is blocked." (or '
      'the direction tried). With both met the player went to 81.</p>')
    w(f'<p>Then line {L(3810)} (mnex) works out the next location and checks only that it is from 1 to 81. No exit in the data '
      'leads off the map or across its east or west edge, so for the player this check never fails. (It matters for characters leaving a '
      'crowd, which do not use cango; see the #LINK(Characters#away)(Characters page).)</p>')
    w(f'<p>Two more ways lead somewhere else. "Jump" (line {L(1505)}) needs the ring (line {L(1510)}) and a ringway in byte 3 of the '
      f'location record (line {L(1515)}). It takes the player straight to that location, whatever the exits. And a player who dies '
      f'comes back at 30, 39 or 21, picked at random, but never at the place of death (line {L(5621)}). Other characters are not '
      'limited in the same way: they arrive and leave through the rules on the #LINK(Characters#away)(Characters page).</p>')

    # every location: ways in, ways out
    ins = {h: [] for h in range(1, 82)}
    for h in range(1, 82):
        for k, nx, kind, o1, o2 in exits(h):
            ins[nx].append((h, k, kind, o1, o2))
    ring_in = {}
    for h in range(1, 82):
        if rec(h)[2]: ring_in.setdefault(rec(h)[2], []).append(h)
    def conds(o1, o2):
        c = [x for x in (cond_text(o1, True), cond_text(o2, False)) if x]
        return ' and '.join(c) if c else 'no condition'
    noplain = [h for h in range(1, 82) if not any(kind == 'plain' for _, _, kind, _, _ in ins[h])]
    noout = [h for h in range(1, 82) if not exits(h)]
    only_ring = [h for h in range(1, 82) if not ins[h]]
    a = reach(False, False, False); b = reach(False, True, False); c = reach(False, True, True); d = reach(True, True, True)
    w(f'<p><b>Can the player enter every location?</b> Yes: every location has at least one way in. But {len(noplain)} of them have no '
      'ordinary exit leading in, and can be entered only through a special exit with its condition, by ringway, or after dying:</p>')
    w('<table class="default"><tr><th>Location</th><th>Ways in</th></tr>')
    for h in noplain:
        ways = [f'from {a_} going {DN[k]}: {conds(o1, o2)}' for a_, k, kind, o1, o2 in ins[h]]
        ways += [f'by ringway from {x} (with the ring)' for x in ring_in.get(h, [])]
        if h in DEATH: ways.append('after dying')
        w(f'<tr><td>{h} {html.escape(display(h))}</td><td>{"; ".join(ways)}</td></tr>')
    w('</table>')
    w(f'<p>Locations {" and ".join(map(str, noout))} have no exit at all. The only ways out are the ringway (to '
      + ', and to '.join(f'{rec(h)[2]} from {h}' for h in noout) + ') or dying.' if noout else '')
    w(f' Locations {names_and(list(map(str, only_ring)))} can be reached only by ringway.' if only_ring else '')
    w('</p>')
    w(f'<p>Starting from Valheim (71) and using only the free exits, the player can reach {len(a)} locations. With the ring and the '
      f'ringways it is {len(b)}; counting the places where a dead player comes back, {len(c)}; and with the special exits as well, '
      f'all {len(d)}, provided that the right objects and characters can be brought along.</p>')
    w('<p>The special exits and their conditions (each condition belongs to the location being left):</p>')
    w('<table class="default"><tr><th>From</th><th>Direction</th><th>To</th><th>Condition</th></tr>')
    for h in range(1, 82):
        for k, nx, kind, o1, o2 in exits(h):
            if kind == 'special':
                w(f'<tr><td>{h} {html.escape(display(h))}</td><td>{DN[k]}</td><td>{nx}</td><td>{conds(o1, o2)}</td></tr>')
    w('</table>')

    # checks
    w('<h3 id="checks">Checked in the simulator</h3><ul>')
    if moves:
        agree = 0; tot = 0; bad = []
        for (h, dn), to in moves.items():
            k = DN.index(dn); ex = {kk: (nx, kind, o1, o2) for kk, nx, kind, o1, o2 in exits(h)}
            exp = h
            if k in ex:
                nx, kind, o1, o2 = ex[k]
                if kind == 'plain' or (not o1 and (o2 <= 39 or True)): exp = nx
            tot += 1; agree += (exp == to)
            if exp != to: bad.append((h, dn, exp, to))
        w(f'<li>Every direction from every location, carrying nothing and with nobody near ({tot} moves): in {agree} the player ended up '
          'where the data says. The player moved through every free exit, and through every special exit whose only condition is '
          'something not to carry, and was blocked everywhere else' + (f'. The others: {bad}' if bad else '') + '.</li>')
    cond = re.findall(r'^COND (\d+) (\w+) (\d+) o1 (\S+) o2 (\S+) (.*?) expected (\w+) result (\w+)', read('mapobs_cond.txt'), re.M)
    if cond:
        ok = sum(1 for r in cond if r[6] == r[7])
        nex = len({(r[0], r[1]) for r in cond})
        w(f'<li>Every special exit ({nex}) with its conditions met and with each of them broken in turn ({len(cond)} moves): {ok} gave the '
          'expected result.</li>')
    rg = re.findall(r'^RING (\d+) expected (\d+) result (\d+)', read('mapobs_ring.txt'), re.M)
    if rg:
        ok = sum(1 for r in rg if r[1] == r[2])
        nr = re.search(r'^RINGLESS (\d+) to (\d+) \| (.*)$', read('mapobs_ring.txt'), re.M)
        w(f'<li>Every ringway ({len(rg)}), jumping with the ring: {ok} took the player to the location in the data.'
          + (f' Without the ring the jump failed ("{html.escape(nr.group(3).strip())}").' if nr and nr.group(1) == nr.group(2) else '') + '</li>')
    dt = re.findall(r'^DEATH \d+ died at (\d+) came back at (\d+)', read('mapobs_death.txt'), re.M)
    if dt:
        ok = sum(1 for a_, b_ in dt if int(b_) in DEATH and a_ != b_)
        w(f'<li>Dying of hunger {len(dt)} times at various places, including 30, 39 and 21. The player came back at '
          + names_and(sorted({b_ for a_, b_ in dt})) + f'. In {ok} of {len(dt)} cases it came back at one of 30, 39 and 21, and not where it died.</li>')
    w('</ul>')
    crossed, spec = exit_cross()
    ep = re.findall(r'^EXITPLAY RESULT (.*?) \| expected (\d+) \| at (\d+) \| (\w+)', read('objobs/exitplay.txt'), re.M)
    if crossed:
        w('<h3 id="realgame">Played in a real game</h3>')
        w(f'<p>The walkthrough route was typed into the real game from the start (<code>tools/strategies/play3.py</code>; the log is '
          f'<code>work/playthrough_live.txt</code>). Counting the moves in that log, it crossed {len(crossed)} of the {len(spec)} special exits, '
          f'with the objects and characters that each one needs gathered on the way. Among them are the exits that need a character: Hel at 19 '
          f'(exit north), Boldir at 56, and Krank away from 65. The hall of Loki is the hardest. The exit from 63 to the hall needs the player '
          f'not to carry Skornir, and the exit north out of the hall needs the player to carry it. In the run, the player gave Skornir to Odin '
          f'before going in, brought Odin into the hall with "summon odin", and asked him to give it back there.</p>')
        kinds_missing = sorted({(s_[3], s_[4]) for s_ in spec} - {(s_[3], s_[4]) for s_ in crossed})
        w(f'<p>Every kind of condition (the pair of the two condition codes) was crossed in that run except {len(kinds_missing)}: '
          f'avoiding an axe (exit north from 51), avoiding a helmet (the five exits from 66) and needing Odin to be there (exit north from 69). '
          'Those were crossed in the real game as well, from the start with typed commands (<code>tools/strategies/s_exitplay.py</code>):</p><ul>')
        for tag, goal, at, res in ep:
            w(f'<li>{html.escape(tag[0].upper() + tag[1:])}: the player ended at {at}, as expected ({goal}).</li>' if res == 'OK' else
              f'<li>{html.escape(tag)}: expected {goal} but the player ended at {at}.</li>')
        w('</ul>')
        e2 = re.findall(r'^EXITPLAY2 RESULT (\d+) (\w+) \| from checkpoint (\d+) \| expected (\d+) \| at (\d+) \| (\w+)', read('objobs/exitplay2.txt'), re.M)
        e25 = re.findall(r'^EXIT25 RESULT .*\| (\w+)$', read('objobs/exit25.txt'), re.M)
        w('<p>The other special exits were crossed in the real game from the states that the walkthrough run saved after each of its stages '
          '(<code>work/ckpt_after_stage1.pkl</code> to <code>stage7.pkl</code>, where the player holds the quest objects as the walkthrough got them). '
          'A shortest route on the map from the state that suits each exit was typed in (<code>tools/strategies/s_exitplay2.py</code>), with a "summon" '
          'where a character must be present and a "drop" where an object must not be carried:</p><ul>')
        for th, td, ck, goal, at, res in e2:
            w(f'<li>Exit {td} from {th} (from the state after stage {ck}): the player ended at {at}, as expected ({goal}).</li>' if res == 'OK' else
              f'<li>Exit {td} from {th}: expected {goal} but the player ended at {at}.</li>')
        for r in e25:
            w('<li>Exit east from 25 needs Felstrong. The walkthrough carries Felstrong over the other exit (southeast) from 25, so this one was crossed by typing the '
              'walkthrough\'s own steps again from the state after Felstrong was taken (jump to 24, east, summon Odin, get Felstrong from him, east; '
              '<code>tools/strategies/s_exit25.py</code>): ' + ('the player ended at 26, as expected.' if r == 'OK' else 'it failed.') + '</li>')
        w('</ul><p>The first try of the helmet route failed at the chest in 51 with "You have no key." because the route had left out the key from 52. '
          'The route was corrected and passed. The tests held the other characters still and topped up the player\'s strength before each command.</p>')

    # floor
    w('<h2 id="floor">What lies on the floor</h2>')
    w('<p>Each location has room for six objects (bytes 6 to 17 of its record) and some money (bytes 4 and 5). When '
      'the player arrives, and the food reserve fo has fallen below 100, empty places may fill with new food or wine '
      f'(line {L(5112)}; see #LINK(Rules#food)(Eating, drinking and the food reserve)). A character that dies leaves '
      f'its objects on the floors of random locations (line {L(5616)}).</p>')

    # limits
    w('<h2 id="presence">Pictures with characters and objects</h2>')
    pp = read('objpage_dummy') if False else read('objobs/picpresent.txt')
    rs = re.search(r'PICPRESENT RESULT (\d+) same of (\d+) ; different: (\d+)', pp)
    nb = [int(x) for x in re.findall(r'(?:DIFFERENT|same) (\d+) bytes', pp)]
    if rs and nb:
        w(f'<p>The pictures above were taken with nothing carried and nobody present. For each of the {rs.group(2)} locations the picture (the top '
          f'17 rows of the screen, pixels and colours) was read again after arriving with 12 characters present, objects on the floor and five '
          f'objects carried by the player (<code>tools/strategies/s_picpresent.py</code>). It differed in {rs.group(3)} of the {rs.group(2)}, by {min(nb)} to {max(nb)} bytes. '
          'The game draws a small figure for every character present, and a small symbol for every object on the floor, along the ground of the '
          'scenery. The player is drawn as a figure too, and stood in a different place in the picture of location 1 when objects were present.</p>'
          '<p><img src="../images/locations/present_01.png" alt="Location 1 drawn empty (above) and with 12 characters and objects present (below)" width="512" height="552"></p>')
    w('<h2 id="limits">Limits of these tests</h2><ul>')
    cr_, sp_ = exit_cross(); ep_ = re.findall(r'^EXITPLAY RESULT .*\| OK$', read('objobs/exitplay.txt'), re.M)
    e2_ = re.findall(r'^EXITPLAY2 RESULT .*\| OK$', read('objobs/exitplay2.txt'), re.M) + re.findall(r'^EXIT25 RESULT .*\| OK$', read('objobs/exit25.txt'), re.M)
    w(f'<li>{len(cr_) + len(ep_) + len(e2_)} of the {len(sp_)} special exits were crossed in a real game, with typed commands (see "Played in a real game" above). '
      'The ones from the later checkpoints start from states saved by the walkthrough run and not from the start of the game, and characters were held still.</li>')
    def ask_sum(fn, who):
        ax = [l for l in read(fn).split('\n') if l.startswith('ASKEXIT')]
        if not ax: return None
        okc = sum(1 for l in ax if {'moved': 'moved', 'blocked': 'stayed'}[re.search(r'expect (\w+)', l).group(1)] == re.search(r'\| \w+ (moved|stayed|elsewhere)', l).group(1))
        return who, len(ax), okc, len(set(tuple(l.split()[1:3]) for l in ax))
    parts = [x for x in (ask_sum('objobs/askexit.txt', 'Thor'), ask_sum('objobs/askexit_odin.txt', 'Odin')) if x]
    if parts:
        w('<li>A character asked to go through a special exit uses the same test, with the character as the mover (<code>tools/strategies/s_askexit.py</code>). '
          'Each exit was tried with the conditions met by the character and by the player, and broken: ' +
          ' '.join(f'with {who}, {nex} of the {len(sp_)} special exits ({n} cases, <code>work/objobs/askexit{"_odin" if who == "Odin" else ""}.txt</code>): the result was the one the conditions give in {ok} of {n}.' for who, n, ok, nex in parts) +
          ' The character moved when it carried the object that the exit asks for (or when the player carried the second object), and stayed when only the player '
          'carried the first, or when the character carried the second. '
          'A first run with Thor had 5 cases (the exits west from 6, south from 15 and south from 19) in which he left and was back at once. In each of them '
          'the exit led to the location that the player had come from, and a character in that location can follow the player back (line ' + L(4010) +
          '). When the player came from another neighbour, all the cases matched.</li>')
    w('</ul>')
    return '\n'.join(o) + '\n'


if __name__ == '__main__':
    print(build())
