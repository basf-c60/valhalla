exec(open('tools/render.py').read().split('def main():')[0])
from PIL import Image
snap=Snapshot.get('work/valhalla.z80')
os.makedirs('work/renderf',exist_ok=True)
for f in range(4,14):
    sim=from_snapshot(CSimulator, snap)
    gfx(sim,[1,4,4,3,3])
    gfx(sim,[18,f*16+6])
    shot(sim,f'work/renderf/feature_{f}.png')
ims=[Image.open(f'work/renderf/feature_{f}.png') for f in range(4,14)]
w,h=ims[0].size
s=Image.new('RGB',(w*2,h*5),'white')
for i,im in enumerate(ims): s.paste(im,((i%2)*w,(i//2)*h))
s=s.resize((w,h*5//2))
s.save('work/renderf/sheet.png')
sim=from_snapshot(CSimulator, snap); gfx(sim,[1,4,4,3,3]); shot(sim,'work/renderf/plain.png')
from PIL import ImageChops
base=Image.open('work/renderf/plain.png').convert('RGB')
crops=[]
for f in range(4,14):
    im=Image.open(f'work/renderf/feature_{f}.png').convert('RGB')
    bb=ImageChops.difference(im,base).getbbox()
    if bb:
        x0,y0,x1,y1=bb; c=im.crop((max(0,x0-16),max(0,y0-16),min(512,x1+16),min(272,y1+16)))
    else: c=im.crop((0,0,64,64))
    c=c.resize((c.width*2,c.height*2),Image.NEAREST)
    crops.append((f,c,bb))
W=max(c.width for _,c,_ in crops); H=sum(c.height+10 for _,c,_ in crops)
s=Image.new('RGB',(W,H),'white'); y=0
for f,c,bb in crops:
    s.paste(c,(0,y)); y+=c.height+10; print(f,bb)
s.save('work/renderf/crops.png')
for f,c,bb in crops:
    if f!=13: c.save(f'images/pictures/feature_{f}.png')
