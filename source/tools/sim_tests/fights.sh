#!/bin/bash
# usage: fights.sh P I  -> player strength P, Idun strength I (others removed)
cat > work/cmds/f_$1_$2.txt <<EOF
#quiet 14
#poke c\$:1:20 $1
#poke c\$:14:20 $2
hit idun
#wait 1200
#dump
EOF
rm -f work/map_f.txt
echo "player $1 vs Idun $2:"; CH=1,14 timeout 900 python3 tools/play.py work/valhalla.z80 work/map_f.txt 1 work/f.png < work/cmds/f_$1_$2.txt 2>&1 | grep -E "^   \|(You|Idun)|c.\((1|14)\)" | tail -6
