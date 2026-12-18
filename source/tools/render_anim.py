"""Record animations drawn by the graphics interpreter (walking, eating, fighting, fire)."""
exec(open('tools/render.py').read().split('def main():')[0])
snap = Snapshot.get('work/valhalla.z80')

def gfx_frames(sim, cmd, frames, every=2):
    mem = sim.memory
    for i, b in enumerate(cmd):
        mem[BUF + i] = b
    mem[23629] = BUF % 256; mem[23630] = BUF // 256
    mem[23666] = len(cmd); mem[23667] = 0
    mem[STOP] = 0
    sp = 52240
    mem[sp] = STOP % 256; mem[sp + 1] = STOP // 256
    set_sp(sim, sp)
    count = [0]
    def draw(scr, frame, border, keyboard):
        count[0] += 1
        if count[0] % every == 0:
            frames.append(Frame(scr_udgs(sim.memory, 8, 9, 16, 8), 2, delay=every * 2))
        return True
    sim.set_tracer(T())
    sim.trace(63407, STOP, 0, 0, False, draw, None, [0] * 8, None, None)

def anim(setup, cmd, fname, every=2):
    sim = from_snapshot(CSimulator, snap)
    gfx(sim, [1, 4, 4, 3, 3])
    for c in setup:
        gfx(sim, c)
    frames = [Frame(scr_udgs(sim.memory, 8, 9, 16, 8), 2, delay=50)]
    gfx_frames(sim, cmd, frames, every)
    frames.append(Frame(scr_udgs(sim.memory, 8, 9, 16, 8), 2, delay=100))
    with open('images/pictures/' + fname, 'wb') as f:
        ImageWriter().write_image(frames, f)
    print(fname, len(frames))

anim([[2, 4, 10, 0, 1]], [3, 4, 10, 20, 0, 1], 'walk.png', 3)
anim([[2, 4, 14, 0, 1]], [5, 4, 14, 0, 1], 'eat.png', 3)
anim([[2, 3, 10, 0, 1], [2, 2, 20, 0, 0]], [17, 0, 11, 19, 1], 'fireball.png', 1)

