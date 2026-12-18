"""Draw a map of the 81 locations from the game's data (m$ and s$): terrain, exits, special
locations and ringways. Writes images/pictures/map.png and prints the legend facts."""
import sys, os, re
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import vars as V
from PIL import Image, ImageDraw, ImageFont
mem = bytes(16384) + open(os.path.join(ROOT, 'work/mem.bin'), 'rb').read()
r = V.parse(mem)
m = r['m$'][2]; s = r['s$'][2]; d = r['d$'][2]
def word(n):
    b = d + (n - 1) * 11
    return bytes(mem[b+1:b+1+mem[b]]).decode('latin1')
NAMES = {1: 'icy waste', 2: 'marsh', 3: 'plain', 4: 'lakes', 5: 'forest', 6: 'mountains', 7: 'cave', 8: 'hall'}
COL = {1: (200, 230, 245), 2: (150, 190, 130), 3: (170, 215, 120), 4: (110, 160, 230), 5: (50, 140, 70),
       6: (170, 160, 150), 7: (110, 90, 80), 8: (220, 190, 110)}
# direction order N, NE, E, SE, S, SW, W, NW
DIRS = [(0, -1), (1, -1), (1, 0), (1, 1), (0, 1), (-1, 1), (-1, 0), (-1, -1)]
CELL = 72; PAD = 40
W = PAD * 2 + 9 * CELL
img = Image.new('RGB', (W, W), (255, 255, 255))
dr = ImageDraw.Draw(img)
try:
    font = ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf', 12)
    big = ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf', 14)
except Exception:
    font = big = ImageFont.load_default()
def centre(h):
    row, col = divmod(h - 1, 9)
    return PAD + col * CELL + CELL // 2, PAD + (8 - row) * CELL + CELL // 2
stats = {'special': 0, 'ring': 0, 'terrain': {}}
info = {}
for h in range(1, 82):
    rec = mem[m + (h-1)*18: m + h*18]
    te = rec[0]; mask = rec[1]; wh = rec[2]
    sp = 0; name = ''; exits_special = 0
    if te == 0: te = 3
    if te > 128:
        sp = te - 128; te = mem[s + (sp-1)*9]
        nm = mem[s + (sp-1)*9 + 1]
        name = word(nm) if nm else ''
        exits_special = mem[s + (sp-1)*9 + 4]
        stats['special'] += 1
    stats['terrain'][te] = stats['terrain'].get(te, 0) + 1
    c = [(mask >> (7 - k)) & 1 for k in range(8)]   # line 3760: c(1) is bit 7 (north) ... c(8) is bit 0 (north-west)
    ck = [(exits_special >> (7 - k)) & 1 for k in range(8)] if sp else [0]*8
    info[h] = (te, c, wh, sp, name, ck)
for h in range(1, 82):
    te, c, wh, sp, name, ex = info[h]
    cx, cy = centre(h)
    x0, y0 = cx - CELL // 2, cy - CELL // 2
    dr.rectangle([x0 + 1, y0 + 1, x0 + CELL - 1, y0 + CELL - 1], fill=COL.get(te, (255, 0, 255)), outline=(90, 90, 90))
    if sp: dr.rectangle([x0 + 3, y0 + 3, x0 + CELL - 3, y0 + CELL - 3], outline=(160, 0, 0), width=2)
    dr.text((x0 + 4, y0 + 3), str(h), fill=(0, 0, 0), font=font)
    for k, (dx, dy) in enumerate(DIRS):
        if c[k]:
            dr.line([cx, cy, cx + dx * CELL * 0.45, cy + dy * CELL * 0.45], fill=(0, 0, 0), width=2)
    for k, (dx, dy) in enumerate(DIRS):
        if ex[k]:
            dr.line([cx, cy, cx + dx * CELL * 0.45, cy + dy * CELL * 0.45], fill=(200, 0, 0), width=2)
    if sp and name:
        t = ''.join(ch if 32 <= ord(ch) < 127 else ' ' for ch in name)[:11]
        dr.text((x0 + 4, y0 + CELL - 16), t, fill=(120, 0, 0), font=font)
    if wh:
        dr.ellipse([x0 + CELL - 16, y0 + 4, x0 + CELL - 6, y0 + 14], outline=(120, 0, 160), width=2)
        stats['ring'] += 1
for i in range(9):
    dr.text((PAD + i * CELL + CELL // 2 - 4, 12), str(i + 1), fill=(0, 0, 0), font=big)
    dr.text((14, PAD + (8 - i) * CELL + CELL // 2 - 8), str(i * 9 + 1) + '+', fill=(0, 0, 0), font=font)
n_open = sum(sum(v[1]) for v in info.values()); n_sp_exits = sum(sum(v[5]) for v in info.values())
_PL = {'icy waste': 'icy wastes', 'marsh': 'marshes', 'plain': 'plains', 'lakes': 'areas of lakes', 'forest': 'forests',
       'mountains': 'mountain locations', 'cave': 'caves', 'hall': 'halls'}
_tl = ['%d %s' % (v, _PL.get(NAMES[k], NAMES[k])) for k, v in sorted(stats['terrain'].items())]
terr = ', '.join(_tl[:-1]) + ' and ' + _tl[-1]
open(os.path.join(ROOT, 'game-map.ref'), 'w').write('''[MapSection]
<h3>The map of 81 locations</h3>
<p><img src="../images/pictures/map.png" alt="A 9 by 9 grid of the locations, coloured by terrain, with exits drawn as lines from the centre of each square"></p>
<p>The map is drawn by <code>tools/render_map.py</code> from the location records in m$ (#R48951) and the special location records in s$ (#R50756). North is at the top, and the numbers are the location numbers used by the game: a location is 9 more than the one to its south, and 1 more than the one to its west. The colours show the terrain; there are %s. Black lines are the exits of an ordinary location (the array c, set by line 3760). Red lines are the extra exits of a special location (the array k, line 3765). A square with a red edge and a name is a special location (there are %d of them). A ring marks a location whose ringway leads somewhere (%d). The player starts in Valheim (71).</p>
<p>Not every direction that looks open on the map can be used, because a special location may also need an object or a character (see line 3860). The map shows %d ordinary exits and %d special ones. It does not show the ringways or the positions of the characters and objects.</p>
''' % (terr, stats['special'], stats['ring'], n_open, n_sp_exits))
out = os.path.join(ROOT, 'images/pictures/map.png')
img.save(out)
print('map written', out)
print('special', stats['special'], 'ringways', stats['ring'], 'terrain', {NAMES[k]: v for k, v in sorted(stats['terrain'].items())})

# link the mentions of BASIC lines to the BASIC listing page
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from linkify import basic_lines
_valid = {int(m.group(1)) for l in open(os.path.join(ROOT, 'work/vdrive_condensed.txt')) for m in [re.match(r'\s*(\d+) ', l)] if m and int(m.group(1)) != 1}
_p = os.path.join(ROOT, 'game-map.ref')
_text = open(_p).read()                # read before opening for writing, which empties the file
open(_p, 'w').write('\n'.join(l if l.startswith('[') else basic_lines(l, _valid) for l in _text.split('\n')))
