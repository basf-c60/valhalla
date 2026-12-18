#!/bin/bash
# Build the Valhalla disassembly release from scratch and check it.
set -e
ROOT=$(cd "$(dirname "$0")/.." && pwd)
OUT=$ROOT/release/valhalla-disassembly
SJASM=${SJASMPLUS:-$ROOT/bin/sjasmplus}
cd "$ROOT"
rm -rf "$ROOT/release"
mkdir -p "$OUT/html" "$OUT/source"
python3 build.py
python3 tools/rules.py
python3 tools/render_map.py
cp game.skool game.ref game-vocab.ref game-basic.ref game-characters.ref game-places.ref game-objects.ref game-rules.ref game-map.ref skoolkit.css valhalla.css valhalla.js game.ctl build.py notes.py symbols.py README.md "$OUT/source/"
mkdir -p "$OUT/source/tools"
cp -r tools/sim_tests "$OUT/source/tools/sim_tests"
cp tools/paperplay.py tools/seedcount.py tools/characters.py tools/charpage.py tools/charobs.py tools/passcheck.py tools/crowdcheck.py tools/mappage.py tools/objpage.py "$OUT/source/tools/"; mkdir -p "$OUT/source/tools/strategies"; cp tools/drive.py "$OUT/source/tools/"; cp tools/strategies/*.py "$OUT/source/tools/strategies/"; cp tools/commenter.py tools/linkify.py tools/play.py tools/vars.py tools/rules.py tools/render_map.py tools/codemap.py tools/analyse.py tools/snap2bin.py tools/setup.sh tools/package.sh tools/checklinks.py tools/copycheck.py tools/render.py tools/render_features.py tools/render_characters.py tools/render_anim.py "$OUT/source/tools/"
mkdir -p "$OUT/source/work" "$OUT/source/images/screens"
cp work/map.txt work/seeds.txt "$OUT/source/work/"; cp work/mapobs_*.txt "$OUT/source/work/" 2>/dev/null || true; mkdir -p "$OUT/source/work/objobs"; cp work/objobs/*.txt "$OUT/source/work/objobs/"
cp images/screens/*.png "$OUT/source/images/screens/"
mkdir -p "$OUT/source/images/pictures" "$OUT/source/images/locations"
cp images/locations/loc_??.png images/locations/loc_??_b.png images/locations/var48_?.png "$OUT/source/images/locations/"
cp images/locations/present_??.png "$OUT/source/images/locations/"
cp images/pictures/*.png "$OUT/source/images/pictures/"
cp notes_comments.py "$OUT/source/"
cp -r work/cmds "$OUT/source/work/cmds"; cp work/walk_all.txt work/playthrough_live.txt "$OUT/source/work/"; mkdir -p "$OUT/source/work/charobs"; cp work/charobs/*.txt "$OUT/source/work/charobs/"
skool2html.py -d "$OUT/html" game.skool game.ref game-vocab.ref game-basic.ref game-characters.ref game-places.ref game-objects.ref game-rules.ref game-map.ref > work/html.log 2>&1
mkdir -p "$OUT/html/valhalla/images/screens"
cp images/screens/*.png "$OUT/html/valhalla/images/screens/"
mkdir -p "$OUT/html/valhalla/images/pictures" "$OUT/html/valhalla/images/locations"
cp images/locations/loc_??.png images/locations/var48_?.png "$OUT/html/valhalla/images/locations/"
cp images/locations/present_??.png "$OUT/html/valhalla/images/locations/"
cp images/pictures/*.png "$OUT/html/valhalla/images/pictures/"
skool2asm.py game.skool > "$OUT/valhalla.asm" 2> work/asm.log
skool2asm.py game.skool > work/valhalla_dec.asm 2>> work/asm.log
skool2ctl.py game.skool > "$OUT/valhalla.ctl"
skool2bin.py game.skool work/rebuilt.bin > /dev/null
python3 - <<'PY'
a=open('work/rebuilt.bin','rb').read(); m=open('work/mem.bin','rb').read()
ok=all(a[x-16384]==m[x-16384] for s,e in [(16384,23296),(23755,52211),(53350,65536)] for x in range(s,e))
print('byte-identical rebuild:', ok)
import hashlib; print('MD5 of 53350-65535:', hashlib.md5(a[53350-16384:]).hexdigest())
PY
# Assemble with sjasmplus and compare
python3 - <<'PY'
import re
src=open('work/valhalla_dec.asm').read().split('\n')
out=['  DEVICE ZXSPECTRUM48']
for l in src:
    out.append(l)
out.append('  SAVEBIN "work/sjasm.bin",16384,49152')
open('work/sjasm.asm','w').write('\n'.join(out)+'\n')
PY
"$SJASM" --nologo --msg=war work/sjasm.asm > work/sjasm.log 2>&1 || { tail -5 work/sjasm.log; exit 1; }
python3 - <<'PY'
a=open('work/sjasm.bin','rb').read(); m=open('work/mem.bin','rb').read()
ok=all(a[x-16384]==m[x-16384] for s,e in [(16384,23296),(23755,52211),(53350,65536)] for x in range(s,e))
print('sjasmplus:', 'identical' if ok else 'DIFFERENT')
PY
echo "HTML errors: $(grep -c 'ERROR' work/html.log || true)"
python3 tools/checklinks.py "$OUT/html"
cd "$ROOT/release" && zip -qr valhalla-disassembly.zip valhalla-disassembly && echo "zip: $(ls -la valhalla-disassembly.zip | awk '{print $5}') bytes"
