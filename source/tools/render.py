"""Render scenery by calling the game's graphics interpreter (USR gi) in the simulator.

Usage: render.py SNAPSHOT OUTDIR
Writes terrain_N.png for terrain types 1-8, and feature_N.png for building features 0-3
drawn over a plain.
"""
import os, sys
from skoolkit.snapshot import Snapshot
from skoolkit.simutils import from_snapshot
from skoolkit.csimulator import CSimulator
from skoolkit.image import ImageWriter
from skoolkit.graphics import Frame, scr_udgs

STOP = 52250
BUF = 52260

class T:
    border = 0
    keyboard = [0] * 8
    def read_port(self, registers, port):
        return 255
    def write_port(self, registers, port, value, offset=0):
        pass

def gfx(sim, cmd):
    sim.set_tracer(T())
    mem = sim.memory
    for i, b in enumerate(cmd):
        mem[BUF + i] = b
    mem[23629] = BUF % 256; mem[23630] = BUF // 256      # DEST
    mem[23666] = len(cmd); mem[23667] = 0                # STRLEN
    mem[STOP] = 0                                        # NOP
    sp = 52240
    mem[sp] = STOP % 256; mem[sp + 1] = STOP // 256
    set_sp(sim, sp)
    sim.trace(63407, STOP, 50000000, 0, False, None, None, None, None, None)

def set_sp(sim, sp):
    from skoolkit.simutils import SP
    sim.registers[SP] = sp

def shot(sim, path):
    iw = ImageWriter()
    with open(path, 'wb') as f:
        iw.write_image([Frame(scr_udgs(sim.memory, 0, 0, 32, 17), 2)], f)

def main():
    snap = Snapshot.get(sys.argv[1])
    out = sys.argv[2]
    os.makedirs(out, exist_ok=True)
    names = {1: 'icy waste', 2: 'marsh', 3: 'plain', 4: 'lakes', 5: 'forest', 6: 'mountains', 7: 'cave', 8: 'terrain 8'}
    for te in range(1, 9):
        sim = from_snapshot(CSimulator, snap)
        gfx(sim, [1, 4, 4, te, 6 if te == 8 else te])
        shot(sim, os.path.join(out, f'terrain_{te}.png'))
        print('terrain', te, names[te])
    for f in range(4):
        sim = from_snapshot(CSimulator, snap)
        gfx(sim, [1, 4, 4, 3, 3])
        gfx(sim, [18, f * 16 + 4])
        shot(sim, os.path.join(out, f'feature_{f}.png'))
        print('feature', f)
    # The waving flag: graphics command 20 toggles between two sprites
    sim = from_snapshot(CSimulator, snap)
    gfx(sim, [1, 4, 4, 3, 3])
    gfx(sim, [18, 0 * 16 + 4])
    frames = []
    for i in range(4):
        frames.append(Frame(scr_udgs(sim.memory, 8, 2, 8, 6), 3, delay=25))
        gfx(sim, [20])
    with open(os.path.join(out, 'flag.png'), 'wb') as f:
        ImageWriter().write_image(frames, f)
    print('flag')

main()
