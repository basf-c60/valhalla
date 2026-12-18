"""EXIT25: the exit east from location 25 needs Felstrong carried. In the real walkthrough run Felstrong is carried over the exit southeast from 25 instead, so the exit
east was never crossed. From the state after Felstrong was taken at 6 (work/ckpt_after_stage5.pkl) the steps of the walkthrough (lines 141 to 159 of work/playthrough_live.txt) are typed again:
Odin is summoned, gives the ring, takes Felstrong, the player jumps to 24, walks east to 25, summons Odin and gets Felstrong back; then "go east". A request that is refused
is typed again (up to 10 times). Lines start with EXIT25."""
from strategies.s_objects import last

def strategy(g):
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    yield ('#load', '/home/claude/work/ckpt_after_stage5.pkl', 1)
    steps = [('summon odin', 'arrives'), ('odin drop sword', 'drops'), ('odin give ring to me', 'You take the ring'), ('give felstrong to odin', 'Odin takes'),
             ('go west', 'You go'), ('get food', 'You get'), ('eat food', 'You eat'), ('jump', 'You jump'), ('go east', 'You go'), ('summon odin', 'arrives'),
             ('odin give felstrong to me', 'You take Felstrong'), ('go east', 'You go')]
    for cmd, ok in steps:
        for tr in range(10):
            g.set_c(1, 20, 175)
            yield cmd
            rep = last(g, 120)
            if ok in rep: break
        print('EXIT25', cmd, '| try', tr + 1, '| now at', g.h, '| holds', g.items(), '|', rep, flush=True)
    print('EXIT25 RESULT 25 east | expected 26 | at', g.h, '|', 'OK' if g.h == 26 else 'MISMATCH', flush=True)
