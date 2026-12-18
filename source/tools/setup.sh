#!/bin/bash
# Recreate the work/ files from the tape image (not included).
# Usage: tools/setup.sh path/to/Valhalla.tzx
set -e
ROOT=$(cd "$(dirname "$0")/.." && pwd)
TAPE=${1:?give the path to the Valhalla TZX file}
mkdir -p "$ROOT/work"
cd "$ROOT"
tap2sna.py --ram load=5,16384 --ram load=7,53350 --ram load=9,23755 "$TAPE" work/loaded.z80 > /dev/null
tap2sna.py "$TAPE" work/valhalla.z80 > /dev/null
python3 tools/snap2bin.py work/loaded.z80 work/mem.bin
tapinfo.py -b 9 "$TAPE" > work/vdrive_basic.txt
python3 - <<'PY'
import re
t = open('work/vdrive_basic.txt').read()
with open('work/vdrive_condensed.txt', 'w') as f:
    for l in t.split('\n'):
        f.write(re.sub(r'(\{0x00\})+', lambda m: '{0x00 x%d}' % (len(m.group(0)) // 6), l) + '\n')
PY
cat work/map.txt work/seeds.txt > work/map_seeds.txt
python3 tools/codemap.py work/map_seeds.txt 23755 24000 work/codeREM.txt
python3 tools/codemap.py work/map_seeds.txt 53350 65536 work/code53350.txt
python3 tools/analyse.py
echo "work/ files ready; now run tools/package.sh"
