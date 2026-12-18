#!/bin/bash
# usage: trade.sh NAME FIELD17 AMOUNT
{ echo "#quiet 14"; echo "#poke c\$:1:17 $2"; echo "buy food from idun for $3 crowns"; echo "#wait 900"; echo "#dump"; } > work/cmds/t_$1.txt
rm -f work/map_t.txt
echo "== $1: player field17=$2 (nibble $(( $2 / 16 ))), offer $3 crowns"
CH=1 timeout 900 python3 tools/play.py work/valhalla.z80 work/map_t.txt 1 work/t.png < work/cmds/t_$1.txt 2>&1 | grep -E "^   \|" | tail -4
