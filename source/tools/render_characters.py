"""Draw every character and object with graphics command 2 and make contact sheets."""
exec(open('tools/render.py').read().split('def main():')[0])
from PIL import Image, ImageChops, ImageDraw
snap = Snapshot.get('work/valhalla.z80')
mem0 = [0] * 16384 + list(open('work/mem.bin', 'rb').read())
def name(code):
    base = 45024 + 8 + (code - 1) * 11
    ln = mem0[base]
    return ''.join(chr(c) for c in mem0[base + 1:base + 1 + ln]) if 0 < ln < 11 else str(code)
sim = from_snapshot(CSimulator, snap)
gfx(sim, [1, 4, 4, 3, 3])
shot(sim, '/tmp/plain.png')
base = Image.open('/tmp/plain.png').convert('RGB')
def render(code):
    sim = from_snapshot(CSimulator, snap)
    gfx(sim, [1, 4, 4, 3, 3])
    gfx(sim, [2, code, 15, 0, 1])
    shot(sim, '/tmp/c.png')
    im = Image.open('/tmp/c.png').convert('RGB')
    bb = ImageChops.difference(im, base).getbbox()
    return im, bb
os.makedirs('images/pictures', exist_ok=True)
for kind, codes, fname in (('characters', range(1, 40), 'characters.png'), ('objects', range(63, 98), 'objects.png')):
    cells = []
    for c in codes:
        im, bb = render(c)
        if not bb:
            continue
        cx, cy = (bb[0] + bb[2]) // 2, (bb[1] + bb[3]) // 2
        if kind == 'characters':
            crop = im.crop((cx - 48, max(0, bb[3] - 96), cx + 48, max(0, bb[3] - 96) + 96))
        else:
            crop = im.crop((cx - 16, bb[3] - 30, cx + 16, bb[3] + 2)).resize((96, 96), Image.NEAREST)
        cells.append((name(c), crop))
        if kind == 'characters':
            crop.save('images/pictures/char_%02d.png' % c)
    cols = 8
    rows = (len(cells) + cols - 1) // cols
    sheet = Image.new('RGB', (cols * 100, rows * 116), 'white')
    d = ImageDraw.Draw(sheet)
    for i, (nm, crop) in enumerate(cells):
        x, y = (i % cols) * 100, (i // cols) * 116
        sheet.paste(crop, (x + 2, y + 2))
        d.text((x + 4, y + 100), nm, fill='black')
    sheet.save('images/pictures/' + fname)
    print(kind, len(cells), [nm for nm, _ in cells])
