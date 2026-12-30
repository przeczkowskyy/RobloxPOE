"""UI w stylu haftu krzyzykowego. 1 piksel rysunku = 4 px ekranu 1904x946. Uruchom: python haft.py"""
import os, numpy as np
from PIL import Image, ImageDraw
INK=(62,28,44); ECRU=(255,241,214); ECRU2=(232,209,170); RED=(214,52,48); RED2=(166,30,44)
MUS=(246,170,38); MUS2=(204,120,20); TEAL=(28,158,150); TEAL2=(14,112,114); ROSE=(240,104,138); ROSE2=(196,62,106)
LEAF=(104,178,62); LEAF2=(62,132,50); SKY=(92,176,226); SKY2=(48,126,190); ORG=(240,136,48); ORG2=(204,92,28)
GOLD=(255,206,64); WOOD=(186,120,66); WOOD2=(140,82,46); GREY=(170,166,178); GREY2=(120,112,132); PLUM=(134,84,160); PLUM2=(92,52,120); WH=(255,252,244)

F={k:v.split() for k,v in {
'A':'01110 10001 10001 11111 10001 10001 10001','B':'11110 10001 10001 11110 10001 10001 11110','C':'01111 10000 10000 10000 10000 10000 01111',
'D':'11110 10001 10001 10001 10001 10001 11110','E':'11111 10000 10000 11110 10000 10000 11111','F':'11111 10000 10000 11110 10000 10000 10000',
'G':'01111 10000 10000 10011 10001 10001 01111','H':'10001 10001 10001 11111 10001 10001 10001','I':'1 1 1 1 1 1 1',
'K':'10001 10010 10100 11000 10100 10010 10001','L':'1000 1000 1000 1000 1000 1000 1111','M':'100001 110011 101101 101101 100001 100001 100001',
'N':'10001 11001 11001 10101 10011 10011 10001','O':'01110 10001 10001 10001 10001 10001 01110','P':'11110 10001 10001 11110 10000 10000 10000',
'R':'11110 10001 10001 11110 10100 10010 10001','S':'01111 10000 10000 01110 00001 00001 11110','T':'11111 00100 00100 00100 00100 00100 00100',
'U':'10001 10001 10001 10001 10001 10001 01110','V':'10001 10001 10001 10001 10001 01010 00100','W':'1000001 1000001 1000001 1001001 1001001 1001001 0110110',
'X':'10001 10001 01010 00100 01010 10001 10001','Y':'10001 10001 01010 00100 00100 00100 00100',
'0':'01110 10001 10001 10001 10001 10001 01110','1':'010 110 010 010 010 010 111','2':'11110 00001 00001 01110 10000 10000 11111','3':'11110 00001 00001 01110 00001 00001 11110',
'5':'11111 10000 11110 00001 00001 00001 11110','6':'01110 10000 10000 11110 10001 10001 01110','9':'01110 10001 10001 01111 00001 00001 01110',
'+':'000 000 010 111 010 000 000','/':'001 001 001 010 100 100 100','!':'1 1 1 1 1 0 1',':':'0 0 1 0 1 0 0','%':'11001 11001 00010 00100 01000 10011 10011',' ':'00 00 00 00 00 00 00'}.items()}
def mask(t,bold=1,big=1):
    out=[]
    for ch in t:
        g=np.array([[int(c) for c in r] for r in F[ch]],bool)
        if bold: g=np.pad(g,((0,0),(0,1)))|np.pad(g,((0,0),(1,0)))
        if ch=='+': g=np.array([[int(c) for c in r] for r in '000000 001100 001100 111111 111111 001100 001100'.split()],bool)
        if big==3: g=scale3(g)
        if big==2: g=g.repeat(2,0)
        out+=[g,np.zeros((g.shape[0],1 if big<3 else 2),bool)]
    return np.hstack(out[:-1])
def scale3(g):
    p=np.pad(g,1); H,W=g.shape; o=np.zeros((H*3,W*3),bool)
    for y in range(H):
        for x in range(W):
            A,B,C,D,E_,Fv,G,Hh,I=p[y:y+3,x:x+3].ravel(); c=np.full((3,3),E_)
            if D==B and D!=Hh and B!=Fv: c[0,0]=D
            if B==Fv and B!=D and Fv!=Hh: c[0,2]=Fv
            if D==Hh and D!=B and Hh!=Fv: c[2,0]=D
            if Hh==Fv and D!=Hh and B!=Fv: c[2,2]=Fv
            o[y*3:y*3+3,x*3:x*3+3]=c
    return o

class El:                      # k: 1 = tkanina, 2 = scieg
    def __init__(s,w,h): s.w,s.h=w,h; s.c=np.zeros((h,w,3),np.uint8); s.k=np.zeros((h,w),np.uint8)
    def put(s,x,y,c,k=2):
        if 0<=x<s.w and 0<=y<s.h: s.c[y,x]=c; s.k[y,x]=k
    def text(s,x,y,t,c=INK,bold=1,big=1,shadow=None,center=False):
        m=mask(t,bold,big)
        if center: x-=m.shape[1]//2
        ys,xs=np.nonzero(m)
        if shadow:
            for dx,dy in ((-1,0),(1,0),(0,-1),(0,1),(1,1),(1,2),(0,2),(-1,1),(0,3),(1,3)) if big==3 else ((0,1),(1,1),(1,0),(-1,0),(0,-1)):
                for a,b in zip(xs,ys): s.put(x+a+dx,y+b+dy,shadow)
        for a,b in zip(xs,ys): s.put(x+a,y+b,c)
        return m.shape[1]
    def icon(s,x,y,im):
        a=np.array(im)
        for j,i in zip(*np.nonzero(a[...,3])): s.put(x+i,y+j,a[j,i,:3])
    def patch(s,x,y,w,h,g,g2,edge,edge2,pat='plain',dash=ECRU,r=3):
        inside=lambda i,j,m:(m<=i<w-m and m<=j<h-m and min(i-m,w-1-m-i)+min(j-m,h-1-m-j)>=r-(m>0))
        L=tuple(min(255,int(v+(255-v)*.22)) for v in g)
        for j in range(h):
            for i in range(w):
                if not inside(i,j,0): continue
                if not inside(i,j,1): s.put(x+i,y+j,INK); continue
                if not inside(i,j,3): s.put(x+i,y+j,edge if (i+j)%4<2 else edge2); continue
                c=g
                if pat=='gingham': c=(L,g,g2)[(i//4%2)+(j//4%2)]
                if pat=='dots' and (i%8,j%8) in((3,3),(4,3),(3,4),(4,4),(7,7),(0,7),(7,0),(0,0)): c=L
                if pat=='stripe' and i%6<3: c=L
                if pat=='diag' and (i+j)%8<3: c=L
                if pat=='check' and (i//3+j//3)%2: c=L
                s.put(x+i,y+j,c,1)
        if dash:
            for i in range(w):
                for j in range(h):
                    if inside(i,j,4) and not inside(i,j,5) and ((i%4<2) if j in(4,h-5) else (j%4<2)): s.put(x+i,y+j,dash)
    def loop(s,cx,y,c,c2):
        for i,row in enumerate(['..######..','.#oooooo#.','#oo####oo#','#o#....#o#','#o#....#o#']):
            for q,ch in enumerate(row):
                if ch!='.': s.put(cx-5+q,y+i,INK if ch=='#' else (c if (q+i)%2 else c2))
    def tag(s,x,y,w,h,base=ECRU,line=RED):
        for j in range(h):
            cut=(j%4 if j%4<3 else 1)
            for i in range(cut,w-cut):
                e=j in(0,h-1) or i in(cut,w-cut-1)
                s.put(x+i,y+j,INK if e else base,2 if e else 1)
        for j in range(3,h-3,2):
            s.put(x+4,y+j,line); s.put(x+w-5,y+j,line)
    def label(s,cx,y,t,pad=8,**k):
        w=mask(t).shape[1]+2*pad; s.tag(cx-w//2,y,w,13,**(k if pad>7 else {**k,'line':ECRU})); s.text(cx-w//2+pad,y+3,t)
    def button(s,x,y,c,c2,t):   # guzik krawiecki
        d=ImageDraw.Draw(im:=Image.new('RGBA',(15,15)))
        d.ellipse((0,0,14,14),fill=INK); d.ellipse((1,1,13,13),fill=c2); d.ellipse((1,1,13,12),fill=c); d.arc((2,2,12,12),170,280,fill=tuple(min(255,v+60) for v in c))
        s.icon(x,y,im); m=mask(t); s.text(x+(15-m.shape[1]+1)//2,y+4,t,WH)

def ic(w,h,fn,outline=True):
    im=Image.new('RGBA',(w,h)); d=ImageDraw.Draw(im); d.fontmode='1'; fn(d)
    if outline:
        a=np.array(im); m=a[...,3]>0; p=np.pad(m,1); n=(p[:-2,1:-1]|p[2:,1:-1]|p[1:-1,:-2]|p[1:-1,2:])&~m; a[n]=(*INK,255); im=Image.fromarray(a)
    return im
def px(d,pts,c):
    for p in pts: d.point(p,fill=c)
def fish(d):
    d.polygon([(1,4),(7,9),(7,13),(1,18),(3,11)],fill=ORG2); d.polygon([(2,6),(7,10),(4,11)],fill=ORG)
    d.polygon([(10,5),(15,1),(19,5)],fill=ORG2); d.polygon([(12,18),(16,21),(18,18)],fill=ORG2)
    d.ellipse((6,4,25,19),fill=ORG); d.chord((6,4,25,19),20,160,fill=GOLD); d.line((11,6,17,5),fill=(255,190,110))
    px(d,[(9,10),(11,12),(9,14),(12,9),(12,15)],ORG2)
    d.ellipse((16,7,22,13),fill=WH); d.rectangle((18,8,21,12),fill=PLUM2); px(d,[(19,9),(18,9),(19,8)],WH); d.line((22,16,24,15),fill=INK)
def star(d,cx=11,cy=11,R=11,c=GOLD,c2=MUS2):
    import math
    P=[(cx+(R if i%2==0 else R*.5)*math.sin(i*math.pi/5),cy-(R if i%2==0 else R*.5)*math.cos(i*math.pi/5)) for i in range(10)]
    d.polygon(P,fill=c)
    if R>6: d.polygon([P[4],P[5],P[6],(cx,cy+2)],fill=c2); d.line((cx-3,cy-3,cx-1,cy-6),fill=WH); d.point((cx-4,cy-1),fill=WH)
def shop(d):
    d.rectangle((3,11,22,22),fill=WOOD); d.rectangle((5,11,20,16),fill=WOOD2); d.rectangle((2,17,23,19),fill=GOLD); d.line((2,19,23,19),fill=MUS2)
    d.ellipse((7,13,11,16),fill=ORG); d.ellipse((14,13,18,16),fill=ROSE)
    for i in range(6):
        c=RED if i%2==0 else WH; x=1+i*4; d.rectangle((x,2,x+3,9),fill=c); d.rectangle((x+1,10,x+2,10),fill=c); d.line((x,9,x+3,9),fill=RED2 if i%2==0 else ECRU2)
def mapa(d):
    d.rectangle((2,3,23,20),fill=ECRU); d.rectangle((1,1,24,4),fill=ECRU2); d.rectangle((1,19,24,22),fill=ECRU2); d.line((1,4,24,4),fill=WOOD); d.line((1,22,24,22),fill=WOOD)
    d.ellipse((4,7,9,12),fill=LEAF); d.line((5,8,6,8),fill=WH)
    for a in(0,1):
        d.line((16+a,7,21+a,12),fill=RED); d.line((21+a,7,16+a,12),fill=RED)
    px(d,[(7,14),(8,16),(10,17),(12,16),(14,16),(16,14),(8,15),(13,16)],WOOD2)
def gear(d):
    d.rectangle((8,1,12,19),fill=GREY); d.rectangle((1,8,19,12),fill=GREY)
    d.polygon([(3,5),(5,3),(17,15),(15,17)],fill=GREY); d.polygon([(15,3),(17,5),(5,17),(3,15)],fill=GREY)
    d.ellipse((3,3,17,17),fill=GREY); d.chord((3,3,17,17),20,160,fill=GREY2); d.ellipse((5,5,15,15),fill=(206,202,212)); d.ellipse((7,7,13,13),fill=INK); d.ellipse((8,8,12,12),fill=GOLD)
def blaster(d):
    d.polygon([(4,23),(7,25),(11,19),(8,17)],fill=PLUM2); d.polygon([(6,14),(14,20),(16,17),(9,12)],fill=GOLD); d.line((7,15,13,19),fill=MUS2)
    d.polygon([(10,13),(14,17),(23,5),(20,2)],fill=RED); d.polygon([(11,13),(12,14),(21,4),(20,3)],fill=(255,150,140)); d.polygon([(20,2),(23,5),(24,1)],fill=WH)
    d.ellipse((17,11,21,15),fill=ROSE); px(d,[(12,4),(11,5),(12,5),(13,5),(12,6),(22,19),(21,20),(22,20),(23,20),(22,21)],GOLD)
def gift(d):
    d.rectangle((3,10,22,23),fill=ROSE); d.rectangle((3,20,22,23),fill=ROSE2); d.rectangle((1,7,24,11),fill=(250,140,168)); d.line((1,11,24,11),fill=ROSE2)
    d.rectangle((11,7,14,23),fill=GOLD); d.line((14,8,14,23),fill=MUS2)
    d.ellipse((4,1,11,7),fill=GOLD); d.ellipse((14,1,21,7),fill=GOLD); d.rectangle((7,3,9,5),fill=MUS2); d.rectangle((16,3,18,5),fill=MUS2); d.rectangle((11,3,14,7),fill=GOLD)
def box(d):
    d.polygon([(1,3),(8,7),(6,11),(0,7)],fill=WOOD); d.polygon([(33,3),(26,7),(28,11),(34,7)],fill=WOOD)
    d.rectangle((5,8,29,25),fill=(214,152,86)); d.rectangle((24,8,29,25),fill=WOOD); d.rectangle((5,5,29,8),fill=(236,180,112)); d.rectangle((15,5,19,11),fill=ECRU)
    d.ellipse((9,12,21,22),fill=INK); d.polygon([(10,14),(11,10),(14,13)],fill=INK); d.polygon([(20,14),(19,10),(16,13)],fill=INK)
    for x in(11,16): d.rectangle((x,15,x+3,18),fill=GOLD); d.line((x+2,15,x+2,18),fill=INK)
    px(d,[(25,17),(27,17),(26,19),(26,20),(27,20),(25,20)],WOOD2)
def paw(d,x,y,c): px(d,[(x,y),(x+2,y-1),(x+4,y),(x+1,y+2),(x+2,y+2),(x+3,y+2),(x+1,y+3),(x+2,y+3),(x+3,y+3),(x+2,y+1)],c)
def mugs(d):
    for x,y,c,c2 in((2,6,RED,RED2),(14,3,GOLD,MUS2),(26,8,LEAF,LEAF2)):
        d.rectangle((x+8,y+4,x+11,y+10),fill=c2); d.rectangle((x+9,y+6,x+9,y+8),fill=INK); d.rectangle((x,y,x+8,19),fill=c); d.rectangle((x+7,y,x+8,19),fill=c2); d.rectangle((x,y,x+8,y+1),fill=ECRU); paw(d,x+1,(y+19)//2,WH)
    d.rectangle((1,20,37,23),fill=WOOD); d.line((1,20,37,20),fill=(222,160,100)); d.rectangle((6,24,9,26),fill=WOOD2); d.rectangle((29,24,32,26),fill=WOOD2)
def cat(d,x,y,c,c2,belly=WH):
    d.polygon([(x+1,y+8),(x+2,y),(x+8,y+5)],fill=c); d.polygon([(x+18,y+8),(x+17,y),(x+11,y+5)],fill=c)
    px(d,[(x+3,y+3),(x+3,y+4),(x+4,y+4),(x+16,y+3),(x+16,y+4),(x+15,y+4)],ROSE)
    d.rounded_rectangle((x,y+5,x+19,y+18),4,fill=c); d.rectangle((x+7,y+13,x+12,y+17),fill=belly)
    for q in(8,11): d.line((x+q,y+5,x+q,y+7),fill=c2)
    d.line((x,y+11,x+1,y+11),fill=c2); d.line((x+18,y+11,x+19,y+11),fill=c2)
    for q in(4,13): d.rectangle((x+q,y+8,x+q+2,y+12),fill=INK); d.point((x+q+1,y+9),fill=WH)
    px(d,[(x+9,y+13),(x+10,y+13)],ROSE2); px(d,[(x+8,y+14),(x+9,y+15),(x+10,y+15),(x+11,y+14)],INK); px(d,[(x+3,y+14),(x+4,y+14),(x+15,y+14),(x+16,y+14)],ROSE)
def outlined(*a):
    return ic(22,21,lambda d:cat(d,1,1,*a))
def team():
    im=Image.new('RGBA',(44,30))
    for args,p in(((GREY,GREY2),(0,1)),((WH,ECRU2,ECRU),(22,1)),((ORG,ORG2),(11,9))):
        c=outlined(*args); im.alpha_composite(c,p)
    return im
def tree(d):
    d.rectangle((13,20,18,29),fill=WOOD); d.rectangle((17,20,18,29),fill=WOOD2); d.line((10,29,21,29),fill=WOOD2)
    for b,c in(((1,9,16,23),LEAF2),((15,9,30,23),LEAF2),((6,1,25,20),LEAF),((2,9,14,20),LEAF),((17,9,28,20),LEAF)): d.ellipse(b,fill=c)
    d.arc((8,3,22,17),190,270,fill=(178,226,110))
    for x,y in((15,7),(8,15),(23,15)): star(d,x,y,4)
def skull(d):
    d.polygon([(2,11),(3,0),(11,6)],fill=PLUM); d.polygon([(23,11),(22,0),(14,6)],fill=PLUM); d.ellipse((1,4,24,19),fill=PLUM); d.rectangle((7,17,18,23),fill=PLUM); d.chord((1,4,24,19),20,160,fill=PLUM2); d.rectangle((7,17,18,18),fill=PLUM)
    d.polygon([(4,9),(11,13),(10,16),(5,15)],fill=INK); d.polygon([(21,9),(14,13),(15,16),(20,15)],fill=INK)
    px(d,[(7,13),(8,13),(8,14),(7,14),(17,13),(18,13),(17,14),(18,14)],GOLD); px(d,[(12,17),(13,17),(12,16),(13,16)],INK)
    for x in(9,12,15): d.line((x,20,x,23),fill=INK)
def tools(d):
    d.line((4,19,15,8),fill=WOOD,width=3); d.ellipse((12,1,20,9),fill=WOOD); d.ellipse((14,3,18,7),fill=WOOD2)
    d.line((18,19,8,9),fill=WOOD2,width=3); d.ellipse((0,0,11,11),fill=GREY2); d.ellipse((2,2,9,9),fill=(74,64,92)); d.arc((2,2,9,9),180,270,fill=GREY)
def hero(d):
    d.polygon([(5,17),(1,27),(20,27),(17,17)],fill=RED); d.rectangle((6,18,15,27),fill=SKY2); d.rectangle((9,20,12,23),fill=GOLD); cat(d,1,0,ORG,ORG2)

E={}; POS={}
def new(n,x,y,w,h): E[n]=El(w,h); POS[n]=(x,y); return E[n]
# --- liczniki: wszyte metki
e=new('ryby',0,14,96,28); e.tag(12,3,82,21); e.icon(1,2,ic(27,23,fish)); e.text(31,7,'699',big=2); e.button(72,6,LEAF,LEAF2,'+')
e=new('gwiazdki',97,14,62,28); e.tag(10,3,50,21,line=MUS2); e.icon(0,2,ic(23,22,star)); e.text(32,7,'1',big=2)
e=new('przychod',24,39,62,14); e.label(29,0,'+5/MIN',base=(206,236,160),line=LEAF2)
# --- lapki kuchenne po bokach
def pot(n,x,y,w,h,g,g2,pat,im,t,badge=False,t2=None,pad=8):
    W=max(w,max(mask(q).shape[1]+2*pad for q in(t,t2 or t)))+(6 if badge else 0); H=h+10; e=new(n,x,y,W,H); cx=(W-(6 if badge else 0))//2
    e.loop(cx,0,g,g2); e.patch(cx-w//2,4,w,h,g,g2,ECRU,ECRU2,pat,dash=None); e.icon(cx-im.width//2,8,im)
    if t2: e.label(cx,H-23,t,pad=pad); e.label(cx,H-13,t2,pad=pad)
    else: e.label(cx,H-13,t,pad=pad)
    if badge: e.button(cx+w//2-9,1,RED,RED2,'!')
    return e
pot('sklep',2,54,38,37,RED,RED2,'stripe',ic(25,24,shop),'SHOP')
pot('mapa',4,103,38,37,TEAL,TEAL2,'dots',ic(26,24,mapa),'MAP')
pot('skrzynia',370,43,40,47,SKY,SKY2,'diag',ic(26,27,blaster),'WEAPON',t2='CRATE',pad=5)
pot('prezent',423,43,40,42,MUS,MUS2,'dots',ic(26,25,gift),'CLAIM!',badge=True,pad=5)
e=new('zapros',373,13,71,30); e.patch(0,0,71,28,SKY,SKY2,ECRU,ECRU2,'check',dash=None); e.icon(3,4,outlined(ORG,ORG2)); e.text(27,6,'INVITE',WH,shadow=INK); e.text(27,16,'+10%',GOLD,shadow=INK); 
e.icon(56,15,ic(27,23,fish).resize((13,11),0))
e=new('ustawienia',446,13,28,30); e.patch(0,0,28,28,PLUM,PLUM2,ECRU,ECRU2,'check',dash=None); e.icon(4,4,ic(21,21,gear))
# --- wydarzenie i zadanie
def bar(e,x,y,w,f,c,c2):       # pasek postepu: nitka i igla
    for i in range(w):
        for j in range(7):
            b=i in(0,w-1) or j in(0,6)
            if b and i in(0,w-1) and j in(0,6): continue
            e.put(x+i,y+j,INK if b else ((c if (i+j)%4<2 else c2) if i<f*(w-2) else ECRU2),2 if b or i<f*(w-2) else 1)
e=new('deszcz_ryb',366,102,107,26); e.patch(4,0,103,25,SKY,SKY2,ECRU,ECRU2,'stripe',dash=None); e.icon(0,1,ic(27,23,fish)); e.tag(27,3,76,19,line=SKY2); e.text(35,5,'FISH RAIN!',bold=0); e.text(35,13,'0:22 LEFT',RED2,bold=0)
e=new('zadanie',366,129,107,29); e.patch(4,0,103,28,LEAF,LEAF2,ECRU,ECRU2,'gingham',dash=None); e.icon(2,3,ic(22,21,tools)); e.text(30,5,'CLAIM!',WH,shadow=INK); e.text(76,5,'3/3',GOLD,shadow=INK); bar(e,28,16,74,1,GOLD,MUS)
# --- komunikat: wstega
e=new('komunikat',148,155,176,30)
for sx,dx in((10,1),(150,-1)):
    for j in range(15):
        for i in range(18):
            q=i if dx==1 else 17-i; cut=5-abs(j-7)*5//7
            if q>=cut: e.put(sx-2+i,13+j,INK if j in(0,14) or q==cut else RED2,1)
for j in range(17):
    for i in range(146): e.put(15+i,8+j,INK if j in(0,16) or i in(0,145) else (ECRU if j in(2,14) and i%4<2 else RED),2 if j in(2,14) and i%4<2 else 1)
e.text(92,13,'LEVEL 5: NEW LOOK!',WH,shadow=INK,center=True); e.icon(5,0,ic(22,29,hero))
# --- dol
def big(n,x,w,g,g2,pat,im,t,badge=False):
    e=new(n,x,186,w,50); e.patch(0,8,w,41,g,g2,ECRU,ECRU2,pat); e.icon(w//2-im.width//2,2,im); e.label(w//2,34,t)
    if badge: e.button(w-16,4,RED,RED2,'!')
big('pudelka',36,68,ORG,ORG2,'dots',ic(35,27,box),'CAT BOXES',True)
big('bronie',105,67,PLUM,PLUM2,'stripe',ic(39,28,mugs),'WEAPONS',True)
big('druzyna',303,67,SKY,SKY2,'check',team(),'MY TEAM',True)
big('drzewo',371,67,ROSE,ROSE2,'dots',ic(32,31,tree),'CAT TREE')
e=new('graj',164,177,147,59); e.patch(9,13,129,45,RED,RED2,ECRU,ECRU2,'gingham',r=5); e.text(75,18,'PLAY',WH,big=3,shadow=INK,center=True); e.label(74,44,'LEVEL 5',line=RED); e.icon(3,3,ic(26,25,skull))

# --- render: kazdy piksel = scieg 8x8
S=8; j,i=np.mgrid[0:S,0:S]; a=abs(i-j); b=abs(i+j-7); X=np.full((S,S),.76); X[np.minimum(a,b)==2]=.9; X[b<=1]=.98; X[a<=1]=1.07
T=np.where((i<4)^(j<4),.955,1.0); T[:, 0]*=.95; T[0]*=.95
def render(e):
    c=e.c.repeat(S,0).repeat(S,1).astype(float); k=e.k.repeat(S,0).repeat(S,1); t=np.where(k==2,np.tile(X,(e.h,e.w)),np.tile(T,(e.h,e.w)))
    return Image.fromarray(np.dstack([np.clip(c*t[...,None],0,255),(k>0)*255]).astype(np.uint8),'RGBA')
if __name__=='__main__':
    import cv2
    src=cv2.imread('oryginal.png')[:946,:1904]; H,W=src.shape[:2]; m=np.zeros((H,W),np.uint8)
    for x0,y0,x1,y1 in((0,54,632,192),(8,196,152,502),(1498,48,1892,346),(1466,380,1884,556),(592,686,1296,760),(648,712,764,830),(146,756,1752,H),(364,776,440,850),(1258,764,1500,946),(1540,764,1690,800)): m[y0:y1,x0:x1]=255
    clean=cv2.inpaint(cv2.resize(src,None,fx=.25,fy=.25,interpolation=cv2.INTER_AREA),cv2.resize(m,None,fx=.25,fy=.25,interpolation=cv2.INTER_NEAREST),6,cv2.INPAINT_TELEA)
    clean=cv2.resize(clean,(W,H),interpolation=cv2.INTER_CUBIC); mm=cv2.GaussianBlur(m,(9,9),0)[...,None]/255; bg=(src*(1-mm)+clean*mm).astype(np.uint8)
    Image.fromarray(bg[...,::-1]).save('tlo.png')
    base=Image.fromarray(bg[...,::-1]).resize((W*2,H*2),Image.LANCZOS).convert('RGBA'); ui=Image.new('RGBA',base.size)
    os.makedirs('elementy',exist_ok=True)
    for n,e in E.items():
        r=render(e); r.save(f'elementy/{n}.png'); x,y=(v*S for v in POS[n]); sh=Image.new('RGBA',r.size,(50,20,40,0)); sh.putalpha(r.getchannel('A').point(lambda v:v*90//255))
        for im,dy in((sh,S*2),(r,0)):
            l=Image.new('RGBA',ui.size); l.paste(im,(x,y+dy)); ui=Image.alpha_composite(ui,l)
    ui.save('ui_przezroczyste.png'); out=Image.alpha_composite(base,ui).convert('RGB'); out.save('podglad_4k.png'); out.resize((W,H),Image.LANCZOS).save('podglad.png')
