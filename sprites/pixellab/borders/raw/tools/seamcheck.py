import sys, glob, os
import numpy as np
from PIL import Image, ImageDraw
OUT='C:/Users/stefa/github/ruby/sprites/pixellab/borders/'
names=sys.argv[1].split(',')
K=2
rows=[]
for n in names:
    r=np.array(Image.open(OUT+n+'_row.png')); c=np.array(Image.open(OUT+n+'_col.png'))
    rows.append((n,np.concatenate([r]*4,1),np.concatenate([c]*4,0)))
W=10+max(a.shape[1] for _,a,_ in rows)*K+20+max(c.shape[1] for *_,c in rows)*K*1+10
H=sum(max(a.shape[0]*K+16, 0) for _,a,_ in rows)+10
H=max(H, 10)
canvas=Image.new('RGBA',(W+300, max(H, 4*64*K+20)),(120,150,90,255))
d=ImageDraw.Draw(canvas)
y=10
for n,a,c in rows:
    im=Image.fromarray(a).resize((a.shape[1]*K,a.shape[0]*K),Image.NEAREST)
    d.text((10,y),n,fill=(255,255,255,255))
    canvas.alpha_composite(im,(10,y+12)); y+=a.shape[0]*K+18
x=10+64*4*K+20
for n,a,c in rows:
    im=Image.fromarray(c).resize((c.shape[1]*K,c.shape[0]*K),Image.NEAREST)
    canvas.alpha_composite(im,(x,10)); x+=c.shape[1]*K+10
canvas.save(sys.argv[2])
