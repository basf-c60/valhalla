#!/bin/bash
# usage: fight2.sh NAME "pokes..." COMMAND
name=$1; pokes=$2; cmd=$3
{ echo "#quiet 14"; echo "$pokes" | tr ';' '\n'; echo "$cmd"; echo "#wait 1200"; echo "#dump"; } > work/cmds/f2_$name.txt
rm -f work/map_f.txt
echo "== $name: $pokes ; $cmd"
CH=1,14 timeout 900 python3 tools/play.py work/valhalla.z80 work/map_f.txt 1 work/f.png < work/cmds/f2_$name.txt 2>&1 | grep -E "^   \|(You|Idun|The)|c.\((1|14)\)" | tail -6
