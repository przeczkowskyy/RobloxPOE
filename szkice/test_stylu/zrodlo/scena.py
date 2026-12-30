# Jedna scena testowa, cztery sposoby rysowania. python scena.py
# Kształty powstają raz (kolor, ton, kreska, światło), a styl decyduje tylko, jak je pokazać.
import math, numpy as np
from PIL import Image
W,H,K=640,360,3
LW=2   # grubość zewnętrznej kreski
hx=lambda s:np.array([int(s[i:i+2],16) for i in(0,2,4)],float)
def sh(m,dy,dx):
    o=np.zeros_like(m); h,w=m.shape[:2]
    o[max(0,dy):h+min(0,dy),max(0,dx):w+min(0,dx)]=m[max(0,-dy):h+min(0,-dy),max(0,-dx):w+min(0,-dx)]; return o
def dil(m,r):
    o=m.copy()
    for y in range(-r,r+1):
        for x in range(-r,r+1):
            if x*x+y*y<=r*r+(r>1): o|=sh(m,y,x)
    return o
class Sp:
    def __init__(s,l,t,r,b):
        l-=2;t-=2;r+=2;b+=2;s.l,s.t=l,t; s.Y,s.X=np.mgrid[t:b,l:r].astype(float); q=s.X.shape
        s.a=np.zeros(q,bool); s.col=np.zeros(q+(3,)); s.tone=np.ones(q,int); s.ink=np.zeros(q,int); s.em=np.zeros(q)
    # --- maski ---
    def el(s,x,y,rx,ry,n=2,rot=0):
        c,d=math.cos(rot),math.sin(rot); u=(s.X-x)*c+(s.Y-y)*d; v=-(s.X-x)*d+(s.Y-y)*c; return np.abs(u/rx)**n+np.abs(v/ry)**n<.985
    def poly(s,p):
        o=np.zeros(s.X.shape,bool); n=len(p)
        for i in range(n):
            (x1,y1),(x2,y2)=p[i],p[(i+1)%n]
            if y1==y2: continue
            o^=((s.Y>=min(y1,y2))&(s.Y<max(y1,y2))&(s.X<(s.Y-y1)*(x2-x1)/(y2-y1)+x1))
        return o
    def tube(s,p,w0,w1=None):
        w1=w0 if w1 is None else w1; o=np.zeros(s.X.shape,bool); n=len(p)-1
        for i in range(n):
            (x1,y1),(x2,y2)=p[i],p[i+1]; dx,dy=x2-x1,y2-y1; t=np.clip(((s.X-x1)*dx+(s.Y-y1)*dy)/(dx*dx+dy*dy+1e-9),0,1)
            r=(w0+(w1-w0)*(i+t)/n)/2; o|=np.hypot(s.X-x1-t*dx,s.Y-y1-t*dy)<=r
        return o
    # --- rysowanie ---
    def part(s,m,c,sh_=3,hi=1,line=1,em=0):
        c=hx(c)
        if line: r=dil(m,line)&~m&s.a; s.ink[r]=1; s.col[r]=c
        s.a|=m; s.col[m]=c; s.ink[m]=0; s.tone[m]=1; s.em[m]=em
        if hi: s.tone[m&~sh(m,hi,hi)]=2
        if sh_: s.tone[m&~sh(m,-sh_,-max(1,sh_*2//3))]=0
        return m
    def mark(s,m,c=None,tone=None,em=None):
        m=m&s.a
        if c: s.col[m]=hx(c); s.ink[m]=0
        if tone is not None: s.tone[m]=tone
        if em is not None: s.em[m]=em
    def kr(s,m): s.ink[m&s.a]=1
    def done(s,r=None):
        r=r or LW
        for _ in range(r):
            g=dil(s.a,1)&~s.a; best=np.zeros_like(s.col); got=np.zeros(s.a.shape,bool)
            for d in((1,0),(-1,0),(0,1),(0,-1)):
                q=sh(s.a,*d)&g&~got; best[q]=sh(s.col,*d)[q]; got|=q
            s.col[g]=best[g]; s.ink[g]=2; s.a|=g
        return s
rng=np.random.default_rng(4); U=rng.uniform
# ================= POSTACIE I RZECZY (stopy w 0,0) =================
def kot():
    s=Sp(-40,-74,54,8); O,D='f79a3e','c9622b'
    s.part(s.tube([(-9,-9),(-21,-10),(-27,-19),(-23,-28)],7,5),O); s.mark(s.el(-26,-21,5,2),D);s.mark(s.el(-23,-28,4,3),D)
    s.part(s.poly([(-10,-25),(10,-25),(16,-5),(-17,-4)]),'e8433f')
    for q in(-1,1): s.part(s.el(q*6,-3,6,4,2.5),'6b4030',2)
    s.part(s.poly([(-10,-25),(10,-25),(12,-7),(-12,-7)]),'22a093'); s.mark(s.poly([(-13,-13),(13,-13),(13,-10),(-13,-10)]),'7a4a30'); s.part(s.el(0,-12,3,3,4),'ffd23f',1)
    s.part(s.el(-13,-15,4,6),'22a093',2);s.part(s.el(-14,-10,4,4),O,1)
    s.part(s.poly([(22,-20),(39,-48),(45,-52),(44,-44),(28,-16)]),'eaf6ff',2); s.kr(s.tube([(27,-22),(40,-44)],1))
    s.part(s.tube([(17,-23),(30,-15)],5),'ffd23f',1);s.part(s.tube([(9,-20),(18,-15)],8),'22a093',2);s.part(s.el(20,-16,5,4.5),O,1)
    s.part(s.el(0,-25,12,4),'e8433f',1)
    for q in(-1,1): s.part(s.poly([(q*20,-44),(q*18,-64),(q*15,-64),(q*3,-54)]),O,2);s.mark(s.poly([(q*17,-48),(q*16,-59),(q*8,-53)]),'f7a9a0')
    s.part(s.el(0,-41,22,17,3.2),O,4,2)
    for i in(-1,0,1): s.mark(s.tube([(i*6,-58),(i*5,-52)],3),D)
    for q in(-1,1): s.mark(s.tube([(q*21,-39),(q*16,-38)],2),D);s.mark(s.tube([(q*21,-34),(q*17,-34)],2),D)
    s.part(s.el(2,-32,9,6),'fff1da',2,0)
    for q in(-1,1): s.part(s.el(2+q*8,-42,7,8.5),'ffffff',0,0);s.kr(s.el(4+q*8,-41,2.4,3.2));s.mark(s.el(3.4+q*8,-42.4,.9,.9),'ffffff')
    for q in(-1,1): s.kr(s.tube([(2+q*3,-49),(2+q*13,-54)],3))
    s.mark(s.el(3,-35,2.4,1.6),'ef7f80');s.kr(s.tube([(-1,-31),(3,-29),(7,-31)],1.4));s.mark(s.el(-14,-32,3,2),'f58a78');s.mark(s.el(17,-32,2.5,2),'f58a78')
    return s.done()
def ges():
    s=Sp(-78,-172,78,8); B='fffaf0'
    for x in(-4,18): s.part(s.tube([(x,-30),(x,-4)],6),'f08a2c',2);s.part(s.poly([(x-15,1),(x-2,-8),(x+4,-8),(x+10,1)]),'f08a2c',2)
    s.part(s.poly([(40,-66),(70,-80),(66,-66),(72,-60),(44,-42)]),B,3); s.part(s.el(12,-52,46,32,2.3),B,7,2)
    s.part(s.el(27,-54,26,17,2.2,.12),'cfd8e8',5,2)
    for x,y in((18,-52),(31,-50),(24,-44),(38,-55)): s.kr(s.tube([(x-4,y-1),(x,y+2),(x+4,y-1)],1.3))
    s.part(s.poly([(-34,-78),(-4,-82),(2,-60),(-4,-30),(-22,-28),(-36,-48)]),'8fa3bf',5,2)
    s.part(s.el(-18,-54,8,8),'ffd23f',2)
    for x,y in((-29,-70),(-9,-74),(-9,-37),(-28,-47)): s.mark(s.el(x,y,1.6,1.6),'eef4ff')
    s.part(s.tube([(-14,-76),(-21,-96),(-20,-120)],25,20),B,6,2)
    s.part(s.poly([(-32,-84),(-14,-79),(0,-84),(2,-75),(-14,-69),(-35,-75)]),'e8433f',2)
    s.part(s.poly([(-34,-126),(-70,-119),(-68,-115),(-34,-113)]),'d9701c',1); s.part(s.poly([(-34,-134),(-74,-124),(-72,-120),(-34,-119)]),'f7932f',2)
    s.part(s.el(-21,-128,22,18,2.4),B,5,2)
    s.part(s.poly([(-18,-152),(-12,-168),(4,-172),(18,-160),(8,-160),(-2,-148)]),'e8433f',3)
    s.part(s.el(-19,-139,22,15,2.4)&(s.Y<-138),'8fa3bf',3,2);s.part(s.tube([(-42,-138),(3,-138)],5),'ffd23f',1)
    for x in(-33,-17): s.part(s.el(x,-128,7,7.5),'ffffff',0,0);s.kr(s.el(x-2.4,-127,2.3,2.8));s.mark(s.el(x-3,-128,.8,.8),'ffffff')
    s.kr(s.tube([(-42,-137),(-29,-132)],3));s.kr(s.tube([(-8,-137),(-21,-132)],3))
    return s.done()
def dom():
    s=Sp(-112,-178,112,10)
    s.part(s.poly([(40,-120),(40,-168),(62,-168),(62,-110)]),'b98a86',4);s.part(s.poly([(36,-174),(66,-174),(66,-164),(36,-164)]),'d8aaa0',2)
    s.part(s.poly([(-78,0),(-80,-88),(80,-88),(78,0)]),'f8e2b4',7,0)
    for i in range(9): s.part(s.el(-72+i*18,-4,9.5,6,3),['a9b2cc','bcc4da','98a2c0'][i%3],2)
    for x in(-76,76): s.part(s.poly([(x-5,-4),(x-5,-88),(x+5,-88),(x+5,-4)]),'9a5a3a',2)
    s.part(s.poly([(-78,-56),(-78,-63),(78,-63),(78,-56)]),'9a5a3a',2)
    s.part(s.el(-2,-36,17,20)&(s.Y<-20)|s.poly([(-19,-36),(15,-36),(15,0),(-19,0)]),'6d3f2e',3);s.part(s.el(-2,-34,13,16)&(s.Y<-20)|s.poly([(-15,-34),(11,-34),(11,0),(-15,0)]),'3f9a9a',4)
    s.kr(s.tube([(-6,-48),(-6,0)],1));s.kr(s.tube([(3,-48),(3,0)],1));s.part(s.el(7,-20,2.5,2.5),'ffd23f',1)
    for x in(-48,46):
        s.part(s.poly([(x-16,-50),(x+16,-50),(x+16,-17),(x-16,-17)]),'9a5a3a',2);s.part(s.poly([(x-12,-46),(x+12,-46),(x+12,-21),(x-12,-21)]),'ffe07a',0,0,1,1);s.kr(s.poly([(x-1,-46),(x+1,-46),(x+1,-21),(x-1,-21)])|s.poly([(x-12,-35),(x+12,-35),(x+12,-33),(x-12,-33)]))
        s.part(s.poly([(x-18,-17),(x+18,-17),(x+15,-9),(x-15,-9)]),'b9704a',2)
        for i in range(5): s.part(s.el(x-13+i*6.5,-18,4,3.6),['ff6a78','ffd23f','ffffff'][i%3],1,0)
    r=s.poly([(-102,-76),(-66,-150),(66,-152),(102,-78)]);s.part(r,'e8583f',0,2)
    for j in range(6):
        y=-142+j*12.5
        for i in range(-9,10):
            x=i*13+(6.5 if j%2 else 0); q=s.el(x,y,7,10)&r&(s.Y>y); s.kr((dil(q,1)&~q)&r&(s.Y>y+3)); 
            if (i*7+j*3)%5==0: s.mark(q&(s.ink==0),None,2)
    s.mark(r&(s.X>40+ (s.Y+150)*.35),None,0)
    s.part(s.tube([(-66,-151),(66,-153)],8),'c9402f',2);s.part(s.tube([(-102,-76),(102,-78)],7),'9a5a3a',2)
    s.part(s.el(0,-108,15,15),'9a5a3a',2);s.part(s.el(0,-108,11,11),'ffe07a',0,0,1,1);s.kr(s.tube([(0,-119),(0,-97)],2)|s.tube([(-11,-108),(11,-108)],2))
    return s.done()
def drzewo(c,k=1.,seed=1):
    g=np.random.default_rng(seed);s=Sp(int(-62*k),int(-128*k),int(62*k),8)
    s.part(s.poly([(-9*k,-50*k),(9*k,-50*k),(8*k,-8*k),(17*k,2),(4*k,-1),(-3*k,3),(-8*k,-1),(-17*k,1),(-8*k,-10*k)]),'9a5f42',4);s.kr(s.tube([(-2*k,-34*k),(-3*k,-20*k)],1.2));s.kr(s.tube([(4*k,-26*k),(3*k,-14*k)],1.2))
    m=np.zeros(s.X.shape,bool)
    for x,y,r in((0,-78,36),(-29,-66,24),(29,-64,25),(-17,-97,24),(18,-98,23),(0,-54,26)): m|=s.el(x*k,y*k,r*k,r*.88*k)
    s.part(m,c,int(8*k),2)
    for x,y,r in((-24,-92,13),(8,-104,14),(-34,-64,12),(4,-74,16),(34,-72,12),(-10,-52,12),(24,-50,11)):
        q=s.el(x*k,y*k,r*k,r*.8*k)&m; s.kr((dil(q,1)&~q)&m&(s.Y>y*k+1)&(np.abs(s.X-x*k)<r*k)); s.mark(q&(s.Y<y*k-2)&~sh(q,3,2),None,2)
    for _ in range(16): x,y=g.uniform(-40,40)*k,g.uniform(-105,-46)*k;q=s.el(x,y,2.2,1.4)&m&(s.ink==0);s.mark(q,None,g.choice([0,2]))
    return s.done()
def krzak(c):
    s=Sp(-28,-30,28,6);m=s.el(-11,-10,13,11)|s.el(10,-9,14,10)|s.el(0,-16,13,11);s.part(m,c,4,2)
    for x,y in((-9,-12),(7,-17),(11,-7)): s.kr(s.tube([(x-4,y),(x,y+3),(x+4,y)],1.2))
    for x,y in((-14,-15),(3,-21),(16,-12),(-2,-7)): s.part(s.el(x,y,2.4,2.4),'ff6a78',1)
    return s.done()
def kamien(k=1.):
    s=Sp(int(-24*k),int(-24*k),int(24*k),6);s.part(s.poly([(-18*k,0),(-20*k,-9*k),(-9*k,-19*k),(6*k,-18*k),(17*k,-9*k),(18*k,0)]),'aab4d0',5,2);s.kr(s.tube([(-4*k,-14*k),(-1*k,-8*k),(-5*k,-4*k)],1.2));return s.done()
def lampa():
    s=Sp(-16,-70,16,6);s.part(s.el(0,-2,8,4,3),'5a5a86',2);s.part(s.poly([(-2.5,-4),(-2.5,-46),(2.5,-46),(2.5,-4)]),'5a5a86',1);s.part(s.poly([(-8,-46),(-9,-60),(9,-60),(8,-46)]),'ffe07a',0,0,1,1);s.kr(s.tube([(0,-60),(0,-46)],1.4));s.part(s.poly([(-12,-59),(-4,-67),(4,-67),(12,-59)]),'e8583f',2);return s.done()
def skrzynia():
    s=Sp(-24,-36,24,6);s.part(s.poly([(-17,0),(-18,-15),(18,-15),(17,0)]),'9a5a3a',3);s.part(s.el(0,-15,19,13,3)&(s.Y<-14),'f0a02c',3,2)
    for x in(-10,10): s.mark(s.poly([(x-2,-28),(x+2,-28),(x+2,0),(x-2,0)])&(s.ink==0),'ffd86a')
    s.part(s.poly([(-4,-18),(4,-18),(4,-9),(-4,-9)]),'ffe9a0',1,1,1,1);return s.done()
def plot(n):
    s=Sp(-6,-28,n*20+8,6)
    for y in(-9,-17): s.part(s.tube([(0,y),(n*20,y+1)],5),'c98556',2)
    for i in range(n+1): s.part(s.poly([(i*20-4,0),(i*20-4,-21),(i*20,-25),(i*20+4,-21),(i*20+4,0)]),'c98556',2)
    return s.done()
def ciecie():
    s=Sp(-10,-64,64,34)
    for c,dx,r in(('ff8a2c',0,0),('ffd23f',4,1),('fffdf0',8,2)):
        a=s.el(0+dx,-14,44-r*1,40)&~s.el(-13+dx+r*4,-20,45,40);s.part(a,c,0,0,1,1)
    return s.done()
def piorko(a):
    s=Sp(-10,-8,10,8);s.part(s.el(0,0,6.5,2.8,2,a),'ffffff',1,0);return s.done(1)
IK=dict(sword="..........##|........####|.......####.|......####..|.....####...|#...####....|##.####.....|.#####......|..###.......|.##.##......|##...##.....",star=".....##.....|.....##.....|....####....|....####....|############|.##########.|...######...|..########..|..###..###..|.##......##.",
 wind="..######....|.......##...|........#...|#########...|............|##########..|..........#.|..........#.|.#####...##.|......###...",pot="....####....|.....##.....|.....##.....|....#..#....|...#....#...|..#......#..|.#.######.#.|.#########..|.#########..|..#######...|...#####....")
def guzik(c,k):
    s=Sp(-24,-24,24,26);s.part(s.el(0,2,18,18,5),c,0,0);s.mark(s.el(0,2,18,18,5)&(s.Y>14),None,0);s.part(s.el(0,-1,18,17,5),c,0,2)
    q=np.zeros(s.X.shape,bool)
    for j,r in enumerate(IK[k].split('|')):
        for i,h in enumerate(r):
            if h=='#': q|=(np.abs(s.X-(i*2-11.5))<1.1)&(np.abs(s.Y-(j*2-11.5))<1.1)
    s.part(q,'ffffff',0,0,2);return s.done(2)
def serce(on):
    s=Sp(-10,-10,10,12);s.part(s.el(-3.4,-2.5,4.4,4.4)|s.el(3.4,-2.5,4.4,4.4)|s.poly([(-7.6,-1),(7.6,-1),(0,8.4)]),'ff4f5e' if on else '7a7396',2,0);s.mark(s.el(-4,-4,1.5,1.5),'ffffff') if on else 0;return s.done()
# ================= SKŁADANIE =================
class Scena:
    def __init__(s,naklejka=0):
        s.nak=naklejka;s.col=np.zeros((H,W,3));s.tone=np.ones((H,W),int);s.ink=np.zeros((H,W),int);s.em=np.zeros((H,W));s.cien=np.zeros((H,W),bool);s.bial=np.zeros((H,W),bool);s.ui=np.zeros((H,W),bool);s.obj=np.zeros((H,W),bool);s.post=np.zeros((H,W),bool)
    def put(s,p,x,y,cien=0,ui=0,post=0):
        h,w=p.a.shape;x0,y0=int(x+p.l),int(y+p.t);a0,b0=max(0,x0),max(0,y0);a1,b1=min(W,x0+w),min(H,y0+h)
        if a1<=a0 or b1<=b0:return
        S=np.s_[b0:b1,a0:a1];T=np.s_[b0-y0:b1-y0,a0-x0:a1-x0]
        if s.nak and not ui:
            g=np.zeros((H,W),bool);g[S]=p.a[T];g=dil(g,2)&~g;s.bial|=g;s.ink[g]=0;s.cien[g]=0;s.obj[g]=1
        m=p.a[T]
        for A,B in((s.col,p.col),(s.tone,p.tone),(s.ink,p.ink),(s.em,p.em)):A[S][m]=B[T][m]
        s.cien[S][m]=0;s.bial[S][m]=0;s.obj[S][m]=1;s.post[S][m]=post
        if ui:s.ui[S][m]=1
yy,xx=np.mgrid[0:H,0:W].astype(float);sz=lambda f,g,a:np.sin(xx*f+a)*np.sin(yy*g+a*2)
def zbuduj(nak=0):
    global rng,U
    rng=np.random.default_rng(4);U=rng.uniform;s=Scena(nak);G=np.ones((H,W),bool)
    s.col[:]=hx('7fcf5f');pl=sz(.021,.035,1)+.6*sz(.05,.06,3);s.col[pl>.42]=hx('8ed96b');s.col[pl<-.5]=hx('70c257')
    # ścieżka i plac
    e=1.1*np.sin(xx*.09)+1.4*np.sin(yy*.11+xx*.05)
    def kap(p,w):
        o=np.full((H,W),1e9)
        for (x1,y1),(x2,y2) in zip(p,p[1:]):
            t=np.clip(((xx-x1)*(x2-x1)+(yy-y1)*(y2-y1))/((x2-x1)**2+(y2-y1)**2),0,1);o=np.minimum(o,np.hypot(xx-x1-t*(x2-x1),yy-y1-t*(y2-y1))-w)
        return o
    def lacz(a,b,k=26):h=np.clip(.5+.5*(b-a)/k,0,1);return b*(1-h)+a*h-k*h*(1-h)
    d=(np.hypot((xx-338)/1.8,yy-240)-66);d=lacz(d,kap([(234,160),(238,196),(290,232)],17));d=lacz(d,kap([(420,246),(500,240),(570,246),(660,262)],17));d=lacz(d,kap([(320,290),(296,330),(290,380)],20));d=d+e
    sc=d<0;s.col[sc]=hx('f0d49a');s.col[sc&(sz(.06,.09,2)>.35)]=hx('f7e0ac');rim=sc&~sh(sc,3,0);s.col[rim]=hx('d8ae72');s.ink[dil(sc,1)&~sc]=1;s.col[dil(sc,1)&~sc]=hx('70c257')
    # bruk
    for _ in range(70):
        x,y=U(200,480),U(176,300);r=U(6,10)
        if not(0<int(y)<H) or d[int(y),int(x)]>-13:continue
        q=((xx-x)/r)**2+((yy-y)/(r*.55))**2<=1;o=dil(q,1)
        if (s.ink[o]>0).any() or s.obj[o].any():continue
        s.col[q]=hx(['e2bf86','d9c9b8','e8cb95'][rng.integers(3)]);s.ink[o&~q]=1;s.tone[q&~sh(q,-2,-1)]=0;s.tone[q&~sh(q,1,1)]=2;s.obj[q]=1
    s.obj[:]=0
    # woda z brzegiem
    w=np.hypot((xx-52)/1.55,(yy-352)/.92)-78+3*np.sin(xx*.07)+2*np.sin(yy*.13);brzeg=w<7;woda=(w<0)&(sh((w<0),9,0));br=(w<0)&~woda
    s.ink[dil(w<0,2)&~(w<0)]=2;s.col[dil(w<0,2)&~(w<0)]=hx('70c257');s.col[br]=hx('b9794e');s.tone[br&sh(~(w<0),7,0)==0]=1;s.tone[br&~sh(br,2,0)]=2;s.ink[(dil(woda,1)&br)]=1;s.col[woda]=hx('3fb6d8');s.col[woda&(w<-34)]=hx('2f9fca');s.sc=sc
    q=woda&(np.abs(w+9-1.5*np.sin(xx*.2))<1.2);s.col[q]=hx('c9f4fb');s.woda=woda
    for x,y in((38,318),(88,334),(20,346),(112,322)):
        t=(np.abs(yy-y-1.2*np.sin((xx-x)*.5))<.9)&(np.abs(xx-x)<9);s.col[t&woda]=hx('c9f4fb')
    for x,y in((70,316),(48,338)):
        q=(((xx-x)/11)**2+((yy-y)/6)**2<=1)&~((np.abs(yy-y+(xx-x)*.4)<1.5)&(xx>x));s.ink[dil(q,1)&~q&woda]=1;s.col[q]=hx('5fc46a');s.tone[q&~sh(q,-2,-1)]=0
    land=~sc&~dil(w<0,3)
    # kępki i kwiaty
    for _ in range(230):
        x,y=int(U(4,W-6)),int(U(8,H-4))
        if not land[y-6:y+2,x-4:x+5].all():continue
        for dx,h in((-3,3),(0,5),(3,3)):
            for i in range(h):s.tone[y-i,min(W-1,max(0,x+dx+(1 if dx>0 and i>1 else -1 if dx<0 and i>1 else 0)))]=0
    for _ in range(46):
        x,y=int(U(8,W-8)),int(U(10,H-8))
        if not land[y-5:y+6,x-5:x+6].all():continue
        c=['ffffff','ff8fa8','ffd23f','b79cff'][rng.integers(4)];q=(np.abs(xx-x)+np.abs(yy-y)<=2);s.ink[dil(q,1)&~q]=1;s.col[q]=hx(c);s.col[y,x]=hx('f7932f')
    # cienie na ziemi
    def cn(x,y,rx,ry):s.cien|=((xx-x)/rx)**2+((yy-y)/ry)**2<=1
    R=[(dom,(),236,168,(262,168,104,15)),(drzewo,('4fb868',1.05,1),72,206,(84,206,44,12)),(drzewo,('ff9fb0',.95,5),446,120,(456,120,40,11)),(drzewo,('f5a83f',1.15,9),575,176,(588,176,48,13)),(drzewo,('4fb868',.9,3),512,66,(520,66,36,10)),(drzewo,('4fb868',1.,7),20,120,(30,120,40,11)),(drzewo,('4fb868',1.05,12),612,372,(620,372,44,12)),
     (krzak,('5cc46a',),352,170,(356,170,26,7)),(krzak,('5cc46a',),118,226,(122,226,26,7)),(krzak,('5cc46a',),540,300,(544,300,26,7)),(kamien,(1.,),500,184,(504,184,21,6)),(kamien,(.7,),524,190,(527,190,15,5)),(kamien,(.9,),166,320,(170,320,19,5)),(plot,(4,),466,338,(508,339,46,5)),(lampa,(),158,190,(164,190,14,5)),(lampa,(),470,212,(476,212,14,5)),(skrzynia,(),424,322,(429,322,24,6)),
     (kot,(),258,272,(262,272,24,7)),(ges,(),410,262,(424,262,56,13))]
    for r in R:cn(*r[4])
    s.cien&=~woda
    for f,a,x,y,_ in sorted(R,key=lambda r:r[3]):s.put(f(*a),x,y,post=f in(kot,ges))
    s.put(ciecie(),282,262)
    for x,y,a in((346,196,.5),(338,214,-.7),(352,176,1.2),(330,184,-.2),(356,226,.9),(322,204,.3)):s.put(piorko(a),x,y,post=1)
    for i in range(6):s.put(serce(i<4),20+i*21,18,ui=1)
    for i,(c,k) in enumerate((('ff5a5a','sword'),('ffb02e','star'),('3f9ff0','wind'),('3fbf68','pot'))):s.put(guzik(c,k),257+i*42,334,ui=1)
    s.swiat=[(188,-29+168,62,'ffc861'),(282,-31+168,62,'ffc861'),(236,60,46,'ffc861'),(158,138,84,'ffc861'),(470,160,88,'ffc861'),(300,250,84,'ffd27a'),(424,310,50,'ffb04a')];return s
# ================= CZTERY STYLE =================
mix=lambda a,b,k:a*(1-k)+b*k
bay=(np.array([[0,8,2,10],[12,4,14,6],[3,11,1,9],[15,7,13,5]])/16-.47)[(yy.astype(int)%4),(xx.astype(int)%4)]
def sat(a,k):l=a.mean(-1,keepdims=True);return l+(a-l)*k
def naklejki():
    s=zbuduj(1);c=sat(s.col,1.12);t=s.tone[...,None];o=np.where(t==0,mix(c*.74,hx('6a3fa0'),.14),np.where(t==2,mix(c,np.full(3,255.),.42),c));o[s.cien]=mix(o*.68,hx('4a3f9a'),.2)[s.cien];o[s.ink>0]=hx('1c1230');gr=(s.ink>0)&~s.obj;o[gr]=mix(s.col*.55,hx('2f3f5a'),.25)[gr];o[s.bial]=255;return o
def noc():
    s=zbuduj();c=sat(s.col,1.1);t=s.tone[...,None];o=np.where(t==0,c*.68,np.where(t==2,mix(c,np.full(3,255.),.3),c));o[s.cien]*=.6
    L=np.zeros((H,W,3))+np.array([.27,.33,.72])
    for x,y,r,k in s.swiat:
        d=np.hypot(xx-x,(yy-y-18)*1.25)/(r*1.35);v=np.clip(1-d,0,1);v=np.floor(np.clip(v+bay*.13,0,1)*5)/5;L+=v[...,None]*hx(k)/255*1.05
    q=s.woda[...,None];o=np.where(q,mix(o,hx('46e0e8'),.35),o);L=np.where(q,L+.22,L)
    L=np.where(s.post[...,None],np.maximum(L,np.array([.74,.74,.95])),L);f=o*np.minimum(L,1.12);zl=np.clip(L[...,:1]-.45,0,1);f=mix(f,hx('ffc873'),.2*zl);f=np.where((s.em>0)[...,None]|s.ui[...,None],o*1.04,f);f[s.ink>0]=hx('0d0b2b');gr=(s.ink>0)&~s.obj;f[gr]=mix(f[gr],(s.col*.3*np.minimum(L,1))[gr],.5)
    from PIL import ImageFilter
    e=np.where(((s.em>0)&(s.ink==0)&~s.ui)[...,None],np.clip(f,0,255),0).astype(np.uint8);g=np.asarray(Image.fromarray(e).filter(ImageFilter.GaussianBlur(7))).astype(float);g=np.floor(g/14+bay[...,None]*.9+.4).clip(0)*14
    return 255-(255-np.clip(f,0,255))*(1-g/255*.75)
def bajka():
    s=zbuduj();c=mix(sat(s.col,.9),hx('ffeccb'),.24);t=s.tone[...,None];vi=hx('a77fc0');o=np.where(t==0,mix(c*.9,vi,.3),np.where(t==2,mix(c,hx('fffbe8'),.6),c));o[s.cien]=mix(o,hx('6f74b8'),.42)[s.cien]
    k=mix(sat(s.col,1.15)*.36,hx('6a2f5a'),.42);o[s.ink>0]=k[s.ink>0];gr=(s.ink>0)&~s.obj;o[gr]=mix(s.col*.72,hx('7a6aa0'),.2)[gr]
    # skośne smugi ciepłego światła
    b=((xx+yy*.8)%230<64)&~s.ui;o[b]=mix(o,hx('fff3c4'),.16)[b];return o
def druk():
    s=zbuduj();P=np.array([hx(c) for c in'f7e8c8 ef5a4c f7983c f9cd4c 2f9c98 a5d59a 3f6fb0 ffffff b0b6cc f6a3b0 58b07c'.split()]);u,iv=np.unique(s.col.reshape(-1,3),axis=0,return_inverse=True);w=np.array([.9,1.1,.8]);m=P[(((u[:,None]-P[None])*w)**2).sum(-1).argmin(1)];tr={tuple(hx(c)) for c in('7fcf5f','8ed96b','70c257')};m=np.array([hx('b4dd9c') if tuple(q) in tr else hx('b0b6cc') if tuple(q)==tuple(hx('7a7396')) else hx('5fb7c4') if tuple(q) in(tuple(hx('3fb6d8')),) else hx('2f9c98') if tuple(q)==tuple(hx('2f9fca')) else v for q,v in zip(u,m)]);o=m[iv.ravel()].reshape(H,W,3).copy();ink=hx('2a1a3e')
    X,Y=xx.astype(int),yy.astype(int);hat=((X+Y)%4==0)
    o[(s.tone==0)&hat&s.obj]=ink;gr=(s.tone==0)&~s.obj;o[gr]=hx('2f9c98');o[(s.tone==2)&s.obj]=mix(o,hx('fffaf0'),.75)[(s.tone==2)&s.obj]
    o[s.cien&hat]=ink;o[s.cien&((X-Y)%8==0)]=ink;dots=(X%6==0)&(Y%6==0)|((X+3)%6==0)&((Y+3)%6==0);z=s.sc&~s.obj&~s.cien&(s.ink==0)&dots&(sz(.02,.03,2)>.1);o[z]=hx('f7983c');o[s.ink>0]=ink
    g=np.random.default_rng(1).random((H,W));o[(g>.985)&(s.ink>0)]=hx('5a4668');o[(g<.006)&(s.ink==0)]=mix(o,hx('f7e8c8'),.6)[(g<.006)&(s.ink==0)];return o
def zapisz(o,f):Image.fromarray(np.clip(o,0,255).astype(np.uint8)).resize((W*K,H*K),0).save(f)
if __name__=='__main__':
    import sys
    LW=3 if sys.argv[1]=='naklejki' else 2
    N=dict(naklejki=naklejki,noc=noc,bajka=bajka,druk=druk);n=sys.argv[1];zapisz(N[n](),f't_{n}.png');print('ok',n)
