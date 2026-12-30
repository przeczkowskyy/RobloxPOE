import haft as H, numpy as np, math
from haft import *
import ksztalty as K
F.update({k:v.split() for k,v in {'4':'10001 10001 10001 11111 00001 00001 00001','8':'01110 10001 10001 01110 10001 10001 01110','.':'0 0 0 0 0 0 1',',':'00 00 00 00 00 01 10'}.items()})
def spr(n,size,flat=None):
    a,sh=K.S[n]; z=size/100; W=size+4; im=Image.new('RGBA',(W,W)); d=ImageDraw.Draw(im); d.fontmode='1'
    def poly(q,col): d.polygon([(x*z+W/2,y*z+W/2) for x,y in K.rot(q,a)],fill=flat or col)
    for s in sh:
        if s[0]=='p': poly(s[2],s[1])
        elif s[0]=='c':
            if max(s[4],s[5])*z<.8:
                x,y=K.rot([(s[2],s[3])],a)[0]; d.point((int(x*z+W/2),int(y*z+W/2)),fill=flat or s[1]); continue
            poly([(s[2]+s[4]*math.cos(t/16*math.pi),s[3]+s[5]*math.sin(t/16*math.pi)) for t in range(32)],s[1])
        else:
            q=[(x*z+W/2,y*z+W/2) for x,y in K.rot(s[3],a)]; d.line(q,fill=flat or s[1],width=max(1,round(s[2]*z)),joint='curve')
    return ic(W,W,lambda dd:dd._image.paste(im,(0,0)),outline=not flat)
def mid(e,cx,cy,im): e.icon(cx-im.width//2,cy-im.height//2,im)
W=460; e=El(W,234)
e.patch(0,2,W,230,PLUM,PLUM2,ECRU,ECRU2,'plain',r=6)
PL=tuple(int(v*.9) for v in PLUM); P=['.##..##.','.##..##.','#......#','#..##..#','..####..','.######.','.######.']
for y in range(14,224,22):
    for x in range(12+(y//22%2)*17,W-12,34):
        for j,r in enumerate(P):
            for i,ch in enumerate(r):
                if ch=='#' and e.k[y+j,x+i]==1: e.put(x+i,y+j,PL,1)
mid(e,150,18,spr('shelf',44)); e.text(262,8,'WEAPONS',WH,big=3,shadow=INK,center=True)
e.patch(W-30,0,29,29,RED,RED2,ECRU,ECRU2,'plain',dash=None); e.text(W-19,4,'X',WH,big=3,shadow=INK) if 0 else e.text(W-16,8,'X',WH,big=2,shadow=INK,center=True)
# lewa strona
e.patch(9,35,114,147,LEAF,LEAF2,ECRU,ECRU2,'plain',dash=None); LL=tuple(min(255,v+26) for v in LEAF)
for y in range(39,178):
    for x in range(13,119):
        if e.k[y,x]==1: e.put(x,y,(236,222,250) if int((math.atan2(y-72,x-66)+7)*16/math.pi/2)%2 else (214,192,236),1)
mid(e,67,69,spr('mug',60)); e.label(66,101,'KITCHEN SHELF',pad=7)
e.text(66,117,'PICK A MUG.',bold=0,center=True); e.text(66,126,'PUSH IT. SAY SORRY.',bold=0,center=True)
e.patch(14,137,104,41,LEAF,LEAF2,ECRU,ECRU2,'gingham'); e.text(66,143,'PUSH A MUG',WH,big=2,shadow=INK,center=True); e.text(66,163,'100 FISH',GOLD,shadow=INK,center=True)
# karty
RAR=[((176,172,186),(120,114,132),'diag'),(LEAF,LEAF2,'dots'),(SKY,SKY2,'check'),(MUS,MUS2,'stripe')]
for i,(n,ic_,o,r,nw,b,bc) in enumerate(K.CARDS):
    x=126+(i%4)*82; y=35+(i//4)*62; g,g2,pt=RAR[r]; e.patch(x,y,80,60,g,g2,ECRU,ECRU2,pt,dash=None)
    mid(e,x+40,y+28,spr(ic_,35)); w=mask(n,0).shape[1]+8
    for jj in range(11):
        for ii in range(w): e.put(x+40-w//2+ii,y+1+jj,INK if jj in(0,10) or ii in(0,w-1) else ECRU,2 if jj in(0,10) or ii in(0,w-1) else 1)
    e.text(x+44-w//2,y+3,n,bold=0)
    for jj in range(12):
        for ii in range(3,77):
            if e.k[y+45+jj,x+ii]: e.put(x+ii,y+45+jj,tuple(int(v*.55) for v in g2),1)
    e.text(x+40,y+47,o,(WH,(206,240,150),(176,226,255),GOLD)[r],center=True)
    if nw:
        for jj in range(11):
            for ii in range(23): e.put(x-1+ii,y+33+jj,INK if jj in(0,10) or ii in(0,22) else GOLD,2)
        e.text(x+2,y+35,'NEW',RED2,bold=0)
    e.patch(x+61,y+30,20,20,bc,tuple(int(v*.8) for v in bc),ECRU,ECRU2,dash=None,r=2); mid(e,x+71,y+40,spr(b,13))
x=372;y=97                       # puste miejsce: slad po nitce
for i in range(80):
    for j in range(60):
        if (i in(0,79) and j%6<3 and 3<j<56) or (j in(0,59) and i%6<3 and 3<i<76): e.put(x+i,y+j,(196,160,214))
e.tag(126,159,214,24); mid(e,150,170,spr('shelf',28)); e.text(248,163,'PICK ONE, PUSH IT OFF,',bold=0,center=True); e.text(248,172,'KEEP THE WEAPON!',RED2,bold=0,center=True)
e.patch(343,158,109,26,(150,146,160),(120,114,132),ECRU2,(200,176,140),'plain',dash=None); e.text(398,162,'PUSH ALL 5',WH,shadow=INK,center=True); e.text(398,172,'LEVEL 25',ECRU,shadow=INK,center=True)
# polka: zablokowane = sam szkic kreda na materiale
e.patch(9,186,442,43,TEAL,TEAL2,ECRU,ECRU2,'gingham',dash=None)
for i,(n,t) in enumerate(K.SLOTS):
    x=18+i*71; on=i==0
    e.patch(x,184 if on else 187,69,45 if on else 41,SKY if on else TEAL2,SKY2,GOLD if on else ECRU2,MUS if on else (190,160,130),'check' if on else 'plain',dash=None)
    im=spr(n,34 if on else 30,None if on else (8,74,82)); 
    if not on:
        a=np.array(im); m=a[...,3]>0; q=np.pad(m,1); n4=(q[:-2,1:-1]|q[2:,1:-1]|q[1:-1,:-2]|q[1:-1,2:])&~m; yy,xx=np.nonzero(n4); s=(xx+yy)%3>0; a[yy[s],xx[s]]=(190,236,228,255); im=Image.fromarray(a)
    mid(e,x+35,201 if on else 203,im); w=mask(t).shape[1]
    if on: e.label(x+35,216,t,pad=6)
    else: e.text(x+35,218,t,ECRU,shadow=INK,center=True)
r=render(e); r.save('okno_weapons.png'); bg=Image.open('podglad_4k.png').convert('RGBA'); bg=Image.blend(bg,Image.new('RGBA',bg.size,(40,16,34,255)),.62)
l=Image.new('RGBA',bg.size); l.paste(r,(8*S,1*S)); o=Image.alpha_composite(bg,l).convert('RGB'); o.save('okno_podglad_4k.png'); o.resize((1904,946),Image.LANCZOS).save('okno_podglad.png')
