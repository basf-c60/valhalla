#!/bin/bash
for i in $(seq 1 $1); do
cat > work/cmds/d5_$i.txt <<EOF
go west
#wait $((i*53+i*i*17))
#poke c\$:1:20 1
#poke c\$:1:4 70
#poke c\$:1:5 63
#poke c\$:1:6 67
#poke 47864 14
go east
go west
#wait 3500
#dump
EOF
rm -f work/map_d5.txt
echo -n "run $i: "; timeout 900 python3 tools/play.py work/valhalla.z80 work/map_d5.txt 1 work/d5.png < work/cmds/d5_$i.txt 2>&1 | grep -E "c.\(1\)|dump|ERR" | tr '\n' ' '; echo
done
