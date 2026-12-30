# Płaskie ikonki przedmiotów (2D, widok z przodu): python ikony2d.py [podgląd.png]. Na postaci są modele 3D z Rzeczy.luau.
import numpy as np
from PIL import Image,ImageDraw
from paleta import rgb
A=lambda n:np.array(rgb(n),float)
INK,PAP=A('tusz'),A('papier')
def dil(m,n=1):
    for _ in range(n):
        q=m.copy();q[1:]|=m[:-1];q[:-1]|=m[1:];q[:,1:]|=m[:,:-1];q[:,:-1]|=m[:,1:];m=q
    return m
def prz(m,dy,dx):
    q=np.zeros_like(m);h,w=m.shape
    q[max(0,dy):h+min(0,dy),max(0,dx):w+min(0,dx)]=m[max(0,-dy):h+min(0,-dy),max(0,-dx):w+min(0,-dx)];return q
class I:
    def __init__(s,w=44,h=44):
        s.w,s.h=w,h;s.c=np.zeros((h,w,3));s.a=np.zeros((h,w),bool);s.t=None;s.y,s.x=np.mgrid[0:h,0:w]
    def tr(s,p): return p if s.t is None else [s.t(*q) for q in p]
    def pol(s,p):
        i=Image.new('L',(s.w*6,s.h*6));ImageDraw.Draw(i).polygon([(x*6,y*6) for x,y in s.tr(p)],fill=255)
        return np.array(i).reshape(s.h,6,s.w,6).mean((1,3))>127
    def el(s,cx,cy,rx,ry): return s.pol([(cx+rx*np.cos(t),cy+ry*np.sin(t)) for t in np.linspace(0,2*np.pi,48,endpoint=False)])
    def pr(s,x,y,w,h): return s.pol([(x,y),(x+w,y),(x+w,y+h),(x,y+h)])
    def cz(s,m,k,plaski=0,linia=1):
        k=A(k) if isinstance(k,str) else k
        if linia: g=dil(m)&~m&s.a;s.c[g]=INK
        s.a|=m;s.c[m]=k
        if plaski:return m
        cie=m&~prz(m,-3,-2);s.c[cie]=k*.8;s.c[cie&((s.x+s.y)%3==0)]=k*.5+INK*.25
        s.c[m&~(prz(m,1,0)&prz(m,0,1))]=k*.45+PAP*.55
        return m
    def kres(s,m): s.c[m&s.a]=INK
    def gotowe(s):
        o=np.zeros((s.h,s.w,4),np.uint8);k=dil(s.a,2);o[k]=[*INK,255];o[s.a,:3]=np.clip(s.c[s.a],0,255);return o
# ksz = odmiana: None zwykły, 'lekki' (rapier albo smukły długi miecz), 'ogien', 'zimno', 'blysk'
OPR={None:('skora','zloto'),'lekki':('kamizelka','zloto'),'ogien':('czerc','ogienj'),'zimno':('niebc','stalj'),'blysk':('fioletc','mapaj')}
def miecz(s,kat,sk,dlugi,ksz=None):
    # u w poprzek, v wzdłuż (0 = głowica); środek ikony = środek miecza
    L=(55 if dlugi and ksz else 54 if dlugi else 46 if ksz=='lekki' else 39 if ksz else 43);a=np.radians(kat);cx,cy=s.w/2,s.h/2
    s.t=lambda u,v:(cx+(u*np.cos(a)+(v-L/2)*np.sin(a))*sk,cy+(u*np.sin(a)-(v-L/2)*np.cos(a))*sk)
    g=16 if dlugi else 12;b=4.3 if dlugi else 3.6;k='stalj' if dlugi else 'papier';rek,jel=OPR[ksz]
    if ksz: g=17 if dlugi else 11;b=3.7 if dlugi else 4.1
    d=L-g
    if dlugi and not ksz: rek='czerc'
    if ksz=='ogien': # falujące ostrze jak płomień
        f=lambda r:[(-b*r*x,g+d*y) for x,y in((.8,0),(1.25,.16),(.75,.3),(1.2,.46),(.6,.6),(.95,.74),(.3,.88))]+[(0,g+d*(.55+.45*r))]+[(b*r*x,g+d*y) for x,y in((.95,.8),(.5,.66),(1.15,.53),(.7,.38),(1.25,.23),(.8,.08),(.8,0))]
        s.cz(s.pol(f(1.12)),'ogien');s.cz(s.pol([(u,g+(v-g)*.84) for u,v in f(.56)]),'ogienj',1,0);s.cz(s.pol([(-.8,g),(.8,g),(0,g+d*.55)]),'blyskj',1,0)
    elif ksz=='zimno': # kryształ z odłamkami przy jelcu
        for q in(-1,1): s.cz(s.pol([(q*2,g),(q*(b+4.4),g+9.6),(q*(b+.6),g+2)]),'zimno',1)
        s.cz(s.pol([(-b*.8,g),(-b*1.35,g+d*.34),(-b*.8,g+d*.5),(-b*.95,g+d*.68),(0,L+1),(b*.7,g+d*.8),(b*.95,g+d*.56),(b*1.35,g+d*.24),(b*.8,g)]),'zimnoj')
        s.cz(s.pol([(.4,g),(0,L),(b*.7,g+d*.8),(b*.95,g+d*.56),(b*1.35,g+d*.24),(b*.8,g)]),'zimno',1,0);s.cz(s.pol([(-b*.6,g+2),(-b*.9,g+d*.32),(-b*.2,g+d*.42)]),'papier',1,0)
    elif ksz=='blysk': # ostrze załamane jak piorun
        # dwa (w długim trzy) klocki ostrza przesunięte względem siebie, na końcu ostry czubek
        n=3 if dlugi else 2;h=d*.74/n;X=lambda i:(1.5 if i%2 else -1.5)
        lw=[];pr=[]
        for i in range(n): lw+=[(X(i)-b*.8,g+i*h+(1.6 if i else 0)),(X(i)-b*.8,g+i*h+h+(1.6 if X(i)<0 else -1.2))];pr+=[(X(i)+b*.8,g+i*h+(0 if not i else 1.6 if X(i)>0 else -1.2)),(X(i)+b*.8,g+i*h+h-(1.2 if X(i)>0 else -1.6))]
        k0=X(n-1);s.cz(s.pol(lw+[(-k0*.6,L+1)]+pr[::-1]),'blysk')
        s.cz(s.pol([(X(i)-b*.35-.7*(j%2),g+i*h+j*h*.9) for i in range(n) for j in(0,1)]+[(-k0*.3,L-5)]+[(X(i)+b*.25,g+i*h+j*h*.9) for i in range(n-1,-1,-1) for j in(1,0)]),'papier',1,0)
    elif ksz: # smukłe ostrze
        b=2.9 if dlugi else 2.1;s.cz(s.pol([(-b,g),(b,g),(b,L-8),(0,L),(-b,L-8)]),'papier');s.cz(s.pol([(0,g),(b,g),(b,L-8),(0,L)]),'stalj',1,0)
        if dlugi: s.cz(s.pol([(-.9,g),(.9,g),(.9,L-20),(0,L-17),(-.9,L-20)]),'ziel',1,0)
    else:
        s.cz(s.pol([(-b,g),(b,g),(b,L-6),(0,L),(-b,L-6)]),k)
        s.cz(s.pol([(0,g),(b,g),(b,L-6),(0,L)]),'stal',1,0)
        if dlugi: s.cz(s.pol([(-1.1,g),(1.1,g),(1.1,L-13),(0,L-10),(-1.1,L-13)]),'niebc',1,0)
    s.cz(s.pol([(-1.9,3),(1.9,3),(1.9,g),(-1.9,g)]),rek,1)
    for v in range(5,g-1,3): s.cz(s.pol([(-1.9,v),(1.9,v+1),(1.9,v+2),(-1.9,v+1)]),'skoraj' if not ksz else jel,1,0)
    w=9.5 if dlugi else 7
    if ksz=='lekki' and not dlugi: # kosz rapiera i kabłąk
        s.cz(linia(s,5.6,g-1,4.8,4,1.9),'zloto',1);s.cz(linia(s,4.8,4.4,0,1.6,1.9),'zloto',1);s.cz(s.pol([(-7.4,g+1.6),(7.4,g+1.6),(4.6,g-3.2),(-4.6,g-3.2)]),'zloto');s.cz(s.el(0,g-.8,1.4,1.4),'ziel',1,0)
    elif ksz=='lekki': # jelec ze skrzydeł
        for q in(-1,1):
            for i in(0,1,2): s.cz(s.pol([(q*1.5,g-2+i*1.4),(q*(11.4-i*2.4),g+3+i*3),(q*(8-i*1.6),g-1.6+i*2.4)]),('stalj','papier','papier')[i],1)
        s.cz(s.el(0,g,2.6,2.6),'zloto')
    elif ksz=='ogien':
        for q in(-1,1): s.cz(s.pol([(0,g-1.8),(q*(w-1),g-1.8),(q*(w+1.6),g+5),(q*(w-3),g+1.8),(0,g+1.8)]),'ogienc',1)
        s.cz(s.el(0,g,2.6,2.6),'ogienj')
    else:
        s.cz(s.pol([(-w,g-1.6),(w,g-1.6),(w,g+1.8),(-w,g+1.8)]),jel)
        if dlugi or ksz:
            for q in(-1,1): s.cz(s.el(q*w,g+.4,2.4,2.8),'zlotoc' if not ksz else 'zimno' if ksz=='zimno' else 'blysk')
    s.cz(s.el(0,2,2.9,2.9),jel if ksz!='blysk' else 'blysk');s.t=None
KROJ=(('skora','skoraj'),('stal','stalj'),('zielc','skoraj'),('czerc','zloto'))
def tarcza(s,zel,sk=1.):
    cx,cy=s.w/2,s.h/2;q=lambda r:[(cx+x*sk*r,cy+y*sk*r) for x,y in[(-15,-17),(0,-19),(15,-17),(15,2),(11,11),(0,19),(-11,11),(-15,2)]]
    ram,pol=(('skoraj','skora'),('stal','nieb'),('skora','zielc'),('zloto','czerc'))[zel];od,zel=zel,zel%2
    s.cz(s.pol(q(1)),ram);m=s.cz(s.pol(q(.78)),pol)
    if zel:
        s.cz(m&s.pr(cx-2*sk,0,4*sk,99),'stalj' if od==1 else 'papier',1,0);s.cz(m&s.pr(0,cy-7*sk,99,4*sk),'stalj' if od==1 else 'papier',1,0)
    else:
        for x in(-6,0,6): s.kres(m&s.pr(cx+x*sk-.5,0,1,199))
    s.cz(s.el(cx,cy-5*sk,5*sk,5*sk),'zloto');s.cz(s.el(cx,cy-5*sk,1.8*sk,1.8*sk),'zlotoc',1,0)
    for x,y in((-12,-14),(12,-14),(-12,1),(12,1),(0,15)): s.cz(s.el(cx+x*sk,cy+y*sk,1.2,1.2),'papier' if zel else 'zloto',1,0)
def helm(s,zel):
    a,b=KROJ[zel];od,zel=zel,zel%2
    if zel:
        s.cz(s.pol([(20,2),(24,2),(27,5),(27,14),(17,14),(17,5)]),'czer' if od==1 else 'papier')
        m=s.cz(s.el(22,22,16,16)&(s.y<24)|s.pol([(6,22),(38,22),(37,37),(29,42),(15,42),(7,37)]),a)
        s.cz(s.pol([(5,20),(39,20),(39,25),(5,25)]),b)
        s.cz(s.pol([(11,27),(33,27),(33,31),(24.5,31),(24.5,40),(19.5,40),(19.5,31),(11,31)]),'tusz',1,0)
        s.cz(s.pr(20.5,8,3,13),b,1)
        for x in(9,35): s.cz(s.el(x,22.5,1.2,1.2),'zloto',1,0)
    else:
        for q in(-1,1): s.cz(s.pol([(22+q*17,20),(22+q*9,20),(22+q*9,34),(22+q*13,40),(22+q*17,33)]),a)
        s.cz(s.el(22,22,17,17)&(s.y<24),a);s.cz(s.pr(4,20,36,6),b);s.kres(s.pr(21.5,6,1,14))
        for x in range(8,38,5): s.cz(s.el(x+.5,23,1.1,1.1),'skora',1,0)
        s.cz(s.el(22,6,3,3),'zloto')
        if od==2: s.cz(s.pol([(33,21),(43,3),(36,5),(29,17)]),'papier');s.cz(linia(s,32,20,40,6,1.2),'czer',1,0)
        for q in(-1,1): s.cz(s.el(22+q*13,37,1.7,1.7),'zloto',1)
def zbroja(s,zel):
    a,b=KROJ[zel];od,zel=zel,zel%2
    s.cz(s.pol([(12,6),(17,6),(22,11),(27,6),(32,6),(34,18),(32,26),(34,40),(10,40),(12,26),(10,18)]),a)
    for q in(-1,1): s.cz(s.pol([(22+q*9,4),(22+q*15,5),(22+q*19,10),(22+q*19,18),(22+q*12,17)]),b)
    if zel:
        s.kres(s.pr(21.5,12,1,20));s.cz(s.pol([(13,17),(20,17),(20,24),(14,25)]),b,1);s.cz(s.pol([(31,17),(24,17),(24,24),(30,25)]),b,1)
        for y in(29,33): s.kres(s.pr(12,y,20,1))
        s.cz(s.el(22,14,2.6,2.6),'zloto')
    else:
        for y in(14,19,24): s.cz(s.pol([(18,y),(26,y+3),(26,y+5),(18,y+2)]),b,1);s.cz(s.pol([(26,y),(18,y+3),(18,y+5),(26,y+2)]),b,1,0)
        for q in(-1,1): s.kres(s.pr(22+q*7-.5,18,1,14))
    s.cz(s.pr(10,33.5 if not zel else 36,24,4),b if not zel else 'skora')
    if not zel: s.cz(s.pr(19.5,32.5,5,6),'zloto')
def spodnie(s,zel):
    a,b=KROJ[zel];od,zel=zel,zel%2
    for q in(-1,1): s.cz(s.pol([(22,10),(22+q*12,9),(22+q*14,40),(22+q*3,40),(22+q*.6,20)]),a)
    for q in(-1,1):
        if zel: s.cz(s.el(22+q*8.4,26,4.4,4.4),b);s.cz(s.pol([(22+q*4,33),(22+q*13.6,33),(22+q*13.8,36),(22+q*4,36)]),b,1)
        else: s.cz(s.pol([(22+q*3,35.5),(22+q*13.8,35.5),(22+q*14,40),(22+q*3,40)]),b);s.kres(s.pol([(22+q*10,12),(22+q*11,12),(22+q*11.6,35),(22+q*10.6,35)]))
    s.cz(s.pr(9,4,26,6.5),b if zel else 'skoraj');s.cz(s.pr(19,3.4,6,7.6),'zloto');s.cz(s.pr(20.8,5.6,2.4,3.2),'tusz',1,0)
def rece(s,zel):
    a,b=KROJ[zel];od,zel=zel,zel%2
    for ox,oy,q in((30.5,3,1),(13.5,6,-1)):
        # palce, dłoń, kciuk, mankiet
        X=lambda x:ox+q*x
        s.cz(s.pol([(X(5),oy+13),(X(10),oy+9),(X(12.4),oy+11),(X(12),oy+16),(X(6),oy+23)]),a)
        s.cz(s.pol([(X(-8),oy+4),(X(-6),oy),(X(4),oy),(X(6),oy+4),(X(6.4),oy+22),(X(-8),oy+22)]),a)
        for x in(-4.6,-1,2.6): s.kres(s.pr(X(x)-.5,oy,1,9))
        if zel: s.cz(s.pr(min(X(-7.5),X(6)),oy+10,13.5,3),b,1)
        s.cz(s.pol([(X(-7.6),oy+21),(X(6),oy+21),(X(8),oy+34),(X(-10),oy+34)]),b);s.cz(s.pol([(X(-8.2),oy+25.5),(X(6.6),oy+25.5),(X(7),oy+28),(X(-8.8),oy+28)]),'zloto' if zel else 'skora',1,0)
def buty(s,zel):
    a,b=KROJ[zel];od,zel=zel,zel%2
    for ox,oy in((16,3),(2,7)):
        s.cz(s.pol([(ox+3,oy),(ox+14,oy),(ox+14,oy+17),(ox+22,oy+20),(ox+25,oy+25),(ox+25,oy+30),(ox+3,oy+30)]),a)
        s.cz(s.pol([(ox+1.5,oy-.5),(ox+15.5,oy-.5),(ox+15.5,oy+5),(ox+1.5,oy+5)]),b)
        s.cz(s.pol([(ox+2,oy+29),(ox+25.6,oy+29),(ox+25.6,oy+32.5),(ox+2,oy+32.5)]),'tusz' if not zel else 'szary',1)
        s.cz(s.pol([(ox+3,oy+14),(ox+14,oy+14),(ox+14,oy+17),(ox+3,oy+17)]),b if zel else 'zlotoc',1)
        if zel: s.kres(s.pol([(ox+17,oy+19),(ox+18,oy+19),(ox+18,oy+29),(ox+17,oy+29)]))
def pierscien(s,m,k):
    s.cz(s.el(22,28,13,12.5)&~s.el(22,28,7.6,7.2),m)
    s.cz(s.pol([(14,13),(30,13),(27,19),(17,19)]),m)
    s.cz(s.pol([(16,4),(28,4),(32,9),(22,18),(12,9)]),k);s.cz(s.pol([(18,5.4),(26,5.4),(24,9),(20,9)]),A(k)*.4+PAP*.6,1,0)
def amulet(s,k):
    m=s.el(22,13,14,11)&~s.el(22,13,11.4,8.4)&(s.y<24);s.cz(m,'zloto',1);s.cz(m&((s.x+s.y)%5<2),'zlotoc',1,0)
    s.cz(s.pr(20,21,4,5),'zlotoc',1)
    s.cz(s.pol([(22,22),(33,31),(22,42),(11,31)]),'zloto');s.cz(s.pol([(22,25.5),(28.5,31),(22,38),(15.5,31)]),k);s.cz(s.pol([(22,26.6),(25,29.6),(20,31),(18,30.4)]),A(k)*.4+PAP*.6,1,0)
def igla(s):
    # igła z uchem w prawym górnym rogu i niebieską nitką
    P_=[(33,12),(39,17),(38,25),(31,28),(27,34),(32,40),(40,38)];m=np.zeros((s.h,s.w),bool)
    for p,q in zip(P_,P_[1:]): m|=linia(s,*p,*q,2.4)
    s.cz(m,'niebj',1);s.cz(s.pol([(4,40),(28,10),(33,6),(38,6),(38,11),(34,16)]),'stalj');s.cz(s.pol([(4,40),(38,11),(34,16)]),'stal',1,0);s.cz(s.pol([(30.4,12.6),(34.6,8.4),(36,9.6),(31.8,13.8)]),'tusz',1,0)
def kosc(s):
    # kostka w rzucie z góry: jedynka na wierzchu, trójka i piątka na bokach
    s.cz(s.pol([(22,3),(40,12.4),(22,22),(4,12.4)]),'papier',1);s.cz(s.pol([(4,12.4),(22,22),(22,42),(4,32)]),'krem',1);s.cz(s.pol([(40,12.4),(22,22),(22,42),(40,32)]),'slotc',1)
    s.cz(s.el(22,12.6,5,2.9),'czer',1,0)
    for x,y in((8,19.4),(13,27.2),(18,34.8)): s.cz(s.el(x,y,2,2.6),'tusz',1,0)
    for x,y in((26,25),(36,19.6),(31,27.2),(26,35),(36,29.6)): s.cz(s.el(x,y,2,2.6),'tusz',1,0)
TECZA=('czer','zloto','ziel','nieb','rzad3')
def klebek(s,k,j=None):
    # nitka zwisa z boku, a kłębek to trzy pola zwojów biegnących w różne strony
    c=A(k);P_=[(30,34),(34,38.4),(38.6,37.4),(39.4,33.6),(42,33)]
    t=np.zeros((s.h,s.w),bool)
    for p,q in zip(P_,P_[1:]): t|=linia(s,*p,*q,2.6)
    s.cz(t,k,1);m=s.cz(s.el(20.6,20.8,17.4,17),k,1)
    d1,d2,d3=np.hypot(s.x+1,s.y-40),np.hypot(s.x-44,s.y-27),np.hypot(s.x-25,s.y+14)
    a=m&(d1<28);b=m&~a&(d2<20);e=m&~a&~b
    for o,d in((a,d1),(b,d2),(e,d3)):
        r=d%4.4
        if k=='papier': # tęczowa: każdy zwój w następnej barwie
            for i,b in enumerate(TECZA): z=o&((d//4.4).astype(int)%5==i);s.c[z]=A(b);s.c[z&(r<1.2)]=A(b)*.55+INK*.2;s.c[z&(r>=2)&(r<3.2)]=A(b)*.55+PAP*.45
            continue
        s.c[o&(r<1.2)]=c*.55+INK*.2;s.c[o&(r>=2)&(r<3.2)]=A(j) if j else c*.5+PAP*.5
    s.kres(m&((np.abs(d1-28)<.7)|(~a&(np.abs(d2-20)<.7))))
    cie=m&~s.el(18.4,18.4,17.4,17);s.c[cie&((s.x+s.y)%2==0)]=INK if k=='papier' else c*.45+INK*.2
# ---------- łuk i różdżka ----------
def obrot(s,kat,sk,cx=None,cy=None):
    # układ (u w poprzek, v w górę) obrócony o kat; środek w środku ikony
    a=np.radians(kat);cx=s.w/2 if cx is None else cx;cy=s.h/2 if cy is None else cy
    s.t=lambda u,v:(cx+(u*np.cos(a)+v*np.sin(a))*sk,cy+(u*np.sin(a)-v*np.cos(a))*sk)
def linia(s,x0,y0,x1,y1,g):
    d=np.hypot(x1-x0,y1-y0) or 1;nx,ny=-(y1-y0)/d*g/2,(x1-x0)/d*g/2
    return s.pol([(x0+nx,y0+ny),(x1+nx,y1+ny),(x1-nx,y1-ny),(x0-nx,y0-ny)])
def strzala(s,x0,y0,x1,y1,k='papier',g=2.,gr=1.):
    d=np.hypot(x1-x0,y1-y0);ux,uy=(x1-x0)/d,(y1-y0)/d;P_=lambda a,b:(x0+ux*a-uy*b,y0+uy*a+ux*b)
    s.cz(s.pol([P_(0,-g/2),P_(d-5*gr,-g/2),P_(d-5*gr,g/2),P_(0,g/2)]),'skoraj',1)
    for q in(-1,1): s.cz(s.pol([P_(0,q*g/2),P_(6*gr,q*g/2),P_(4*gr,q*3.6*gr),P_(-2.4*gr,q*3.6*gr)]),'czer',1)
    s.cz(s.pol([P_(d-7*gr,-3.9*gr),P_(d+1,0),P_(d-7*gr,3.9*gr),P_(d-5.4*gr,0)]),k,1)
LUK={None:('skora','zloto','czer','papier'),'lekki':('stalj','ziel','kamizelka','papier'),'ogien':('ogienc','ogienj','tusz','ogien'),'zimno':('zimno','papier','niebc','zimnoj'),'blysk':('fioletc','blysk','blysk','blysk')}
def luk(s,kat,sk,ze=True,ksz=None):
    ra,ko,uch,gr=LUK[ksz];obrot(s,kat,sk,None if ze else s.w/2-3.8*sk)
    s.cz(linia(s,-3.4,-18.6,-3.4,18.6,1.1/max(1,sk*.5)),'papier',1)
    # odmiany żywiołów mają kolce na grzbiecie, lekka ma lotki
    E=lambda t,r=1.:(-4.5+15.5*np.cos(t)*r,21*np.sin(t)*r)
    if ksz and ksz!='lekki':
        for q in(-1,1):
            for t0,dl in((.42,1.34 if ze else 1.13),(.82,1.3 if ze else 1.2)):
                (x0,y0),(x1,y1)=E(q*(t0-.15),.95),E(q*(t0+.17),.95);x2,y2=E(q*(t0+(.26 if ksz=='ogien' else .02)),dl);s.cz(s.pol([(x0,y0),(x2,y2),(x1,y1)]),'ogienj' if ksz=='ogien' else 'zimnoj' if ksz=='zimno' else 'blysk',1)
    if ksz=='lekki':
        for q in(-1,1): s.cz(s.pol([E(q*.5,.96),E(q*.62,1.4 if ze else 1.2),E(q*.95,1.34 if ze else 1.24),E(q*.9,.96)]),'papier',1);s.cz(linia(s,*E(q*.62,1.),*E(q*.8,1.3 if ze else 1.17),1.1),'ziel',1,0)
    m=s.el(-4.5,0,15.5,21)&~s.el(-7.2,0,14,19.6)
    o=s.pol([(-3.8,-30),(30,-30),(30,30),(-3.8,30)]);s.cz(m&o,ra)
    if ksz in('ogien','zimno','blysk'): s.cz(s.el(-4.5,0,13.9,20.1)&~s.el(-6.6,0,13.9,19.8)&o&s.a,{'ogien':'ogien','zimno':'zimnoj','blysk':'fiolet'}[ksz],1,0)
    for q in(-1,1): s.cz(s.el(-3.2,q*19.4,1.8+.5*(ksz is not None),1.8+.5*(ksz is not None)),ko,1)
    s.cz(s.pol([(5.6,-4.4),(11.8,-4.4),(11.8,4.4),(5.6,4.4)]),uch)
    if ze: strzala(s,-13,0,17,0,gr)
    s.t=None
ROZ={None:('skora','zloto','zlotoc'),'gwiazda':('niebc','stalj','stalj'),'ogien':('czerc','ogienj','ogienc'),'zimno':('niebj','papier','zimnoc'),'blysk':('latarnia','blysk','fioletc')}
def rozdzka(s,kat,sk,ksz=None):
    kij,op,ram=ROZ[ksz];obrot(s,kat,sk)
    s.cz(s.pol([(-2,-19),(2,-19),(1.5,8),(-1.5,8)]),kij)
    for v in(-15,-11,-7): s.cz(s.pol([(-1.9,v),(1.9,v+1.4),(1.9,v+3),(-1.9,v+1.6)]),op,1,0)
    if ksz=='gwiazda':
        s.cz(s.el(0,6,2.8,2.2),'stalj',1);s.cz(s.pol([(np.sin(i*np.pi/5)*(9.6 if i%2==0 else 4.4),14+np.cos(i*np.pi/5)*(9.6 if i%2==0 else 4.4)) for i in range(10)]),'zloto');s.cz(s.el(0,14,2.6,2.6),'papier',1,0);s.t=None;return
    if ksz=='zimno':
        for q in(-1,1): s.cz(s.pol([(q*.6,6),(q*7.4,11),(q*8.6,18),(q*3.4,13.6)]),'zimno')
        s.cz(s.pol([(0,6),(4,12),(0,23),(-4,12)]),'zimnoj');s.cz(s.pol([(0,6),(4,12),(0,23)]),'zimno',1,0);s.cz(s.pol([(-3,12),(-.6,9),(-.6,17)]),'papier',1,0);s.t=None;return
    for q in(-1,1): s.cz(s.pol([(0,5),(q*5,8),(q*7,14),(q*4.6,18.4),(q*4.4,13),(q*1.4,9)]),ram)
    if ksz=='ogien': s.cz(s.pol([(0,7),(4.6,10.4),(4.8,15),(2.2,17.4),(2.6,20.4),(-.6,24),(-1.4,19.6),(-4.4,17),(-4.8,11)]),'ogien');s.cz(s.pol([(0,8.6),(2.8,11.4),(1.6,14.8),(-.4,18.6),(-2.8,13.6)]),'ogienj',1,0);s.cz(s.el(0,11.4,1.2,1.6),'blyskj',1,0)
    elif ksz=='blysk': s.cz(s.pol([(1.6,24),(-4.6,14.6),(-1,14.8),(-2.4,7),(4.8,15.4),(1.2,15.4),(5,22.6)]),'blysk');s.cz(s.pol([(1.6,22),(-2.4,15.4),(.4,15.6)]),'papier',1,0)
    else: s.cz(s.pol([(0,8.4),(4.2,13.4),(0,21),(-4.2,13.4)]),'fiolet');s.cz(s.pol([(0,10),(0,18.6),(-2.8,13.4)]),'fioletj',1,0)
    s.t=None
# ---------- znaki: rysowane w polu 24x24, w dwóch wielkościach ----------
def plomien(s,cx=12,cy=12,r=10,a='ogien',b='ogienj'):
    q=lambda l,k:[(cx+x*r*k,cy+y*r*k+(1-k)*r*.62) for x,y in l]
    K=[(0,-1.08),(.34,-.55),(.5,-.72),(.82,.1),(.78,.6),(.4,1),(-.4,1),(-.78,.6),(-.82,.05),(-.5,-.4),(-.3,-.2)]
    s.cz(s.pol(q(K,1)),a);s.cz(s.pol(q(K,.56)),b,1)
def piorun(s,cx=12,cy=12,r=11,k='blysk'):
    s.cz(s.pol([(cx+x*r,cy+y*r) for x,y in[(.2,-1),(-.62,.12),(-.06,.12),(-.3,1),(.62,-.22),(.08,-.22),(.56,-1)]]),k)
def platek(s,cx=12,cy=12,r=10.5,k='zimnoj',g=2.2):
    m=np.zeros((s.h,s.w),bool)
    for i in range(3):
        a=np.radians(i*60+30);c,z=np.cos(a),np.sin(a);m|=linia(s,cx-c*r,cy-z*r,cx+c*r,cy+z*r,g)
        for q in(-1,1):
            for w in(-1,1):
                b=a+w*.95;m|=linia(s,cx+q*c*r*.55,cy+q*z*r*.55,cx+q*(c*r*.55+np.cos(b)*r*.42),cy+q*(z*r*.55+np.sin(b)*r*.42),g*.8)
    s.cz(m,k,1);return m
def zn_miecz(s):
    s.cz(s.pol([(21.5,2.5),(20.6,7.4),(10.4,17),(7,13.6),(16.6,3.4)]),'papier');s.cz(s.pol([(21.5,2.5),(20.6,7.4),(10.4,17),(8.7,15.3)]),'stal',1,0)
    s.cz(s.pol([(4.4,12.4),(6.6,10.4),(13.6,17.4),(11.6,19.6)]),'zloto');s.cz(s.pol([(7.4,14.6),(9.4,16.6),(4.6,21.4),(2.6,19.4)]),'skora')
def zn_serce(s,plus=0):
    s.cz(s.el(7.6,8.6,5.6,5.6)|s.el(16.4,8.6,5.6,5.6)|s.pol([(2.6,10.6),(21.4,10.6),(12,21.6)]),'czer');s.cz(s.el(7,7.4,2,1.6),'papier',1,0)
    if plus: s.cz(s.pr(10.6,7.6,3,9.4)|s.pr(7.4,10.8,9.4,3),'papier',1)
def zn_but(s): s.cz(s.pol([(6,3),(14,3),(14,12),(20,14.4),(21.6,17.6),(21.6,20),(6,20)]),'ziel');s.cz(s.pr(5,2.4,10,4.4),'zielj');s.cz(s.pr(5.4,18.6,16.6,3),'skora',1)
def zn_tarcza(s,a='stal',b='stalj'):
    q=lambda r:[(12+x*r,11.6+y*r) for x,y in[(-9,-8),(0,-10),(9,-8),(9,1),(6.4,6.4),(0,10.6),(-6.4,6.4),(-9,1)]]
    s.cz(s.pol(q(1)),b);s.cz(s.pol(q(.7)),a)
def zn_szyb(s):
    for x,k in((2.6,'zielj'),(9.6,'ziel')): s.cz(s.pol([(x,4),(x+4.6,4),(x+11.6,12),(x+4.6,20),(x,20),(x+6.6,12)]),k)
def zn_piorko(s): s.cz(s.pol([(20.6,2.6),(21.4,8.4),(17,14.6),(9.6,18),(6,18),(6,14.4),(9.4,7.6),(14.6,3.6)]),'papier');s.cz(linia(s,3,21,17,6.6,1.6),'zielc',1);[s.kres(linia(s,*l,.7)) for l in((11,12.6,10.6,8.6),(12.4,11.4,17.4,11.8),(9.4,14.6,14,16))]
def zn_cel(s):
    s.cz(s.el(12,12,9,9)&~s.el(12,12,6,6),'zlotoc')
    for q in((10.8,.8,2.4,6.4),(10.8,16.8,2.4,6.4),(.8,10.8,6.4,2.4),(16.8,10.8,6.4,2.4)): s.cz(s.pr(*q),'zloto',1)
    s.cz(s.el(12,12,2.4,2.4),'czer',1)
def zn_cios(s): s.cz(s.pol([(12+np.cos(i*np.pi/8)*(10.8 if i%2==0 else 5.4),12+np.sin(i*np.pi/8)*(10.8 if i%2==0 else 5.4)) for i in range(16)]),'zloto');s.cz(s.el(12,12,3.2,3.2),'czer',1)
def zn_koniczyna(s):
    s.cz(linia(s,12,12,16,22,2),'zielc',1)
    for x,y in((7.4,7.6),(16.6,7.6),(7.4,15),(16.6,15)): s.cz(s.el(x,y,4.8,4.6),'ziel')
    s.cz(s.el(12,11.4,1.8,1.8),'zielj',1,0)
def zn_gwiazda(s): s.cz(s.pol([(12+np.sin(i*np.pi/5)*(11 if i%2==0 else 5),12.6-np.cos(i*np.pi/5)*(11 if i%2==0 else 5)) for i in range(10)]),'fioletj');s.cz(s.el(12,12.6,2.6,2.6),'papier',1,0)
def zn_kropla(s,plus=0):
    s.cz(s.el(12,14.6,7.2,7)|s.pol([(12,1.6),(18.4,11.4),(5.6,11.4)]),'nieb');s.cz(s.el(9,14.6,1.6,2.6),'papier',1,0)
    if plus: s.cz(s.pr(10.8,10,3,9)|s.pr(7.8,13,9,3),'papier',1)
def zn_ksiazka(s,k='kamizelka'): s.cz(s.pol([(3,3.6),(19,2),(21,3.6),(21,19.6),(5,21.6),(3,20)]),k);s.cz(s.pol([(5,18.4),(20.4,16.8),(20.4,19.4),(5,21)]),'papier',1);s.cz(s.pol([(12,5),(16.4,9.6),(12,14.2),(7.6,9.6)]),'zloto',1)
def zn_kula(s):
    s.cz(s.el(12,12,9.6,9.6),'ogien');a=s.el(12,12,9.6,9.6)
    s.cz(a&s.pol([(12,12),(30,2),(30,40),(12,40)]),'zimno',1);s.cz(a&s.pol([(12,12),(12,40),(-10,40),(-10,2)]),'blysk',1);s.cz(s.el(8.6,7.6,2.2,1.6),'papier',1,0)
def zn_pryzmat(s):
    zn_tarcza(s,'mapaj','stalj')
    for q,k in(((5.6,6.4,4.4,11),'ogien'),((10,5.2,4.4,14),'zimno'),((14.4,6.4,4.2,11),'blysk')): s.cz(s.pr(*q),k,1,0)
def zn_odp(s,k,j): zn_tarcza(s,k,j)
def zn_mikst(s):
    s.cz(s.el(12,15.4,8,7),'papier');s.cz(s.el(12,15.4,8,7)&(s.y>=s.tr([(0,13)])[0][1] if s.t else s.y>=13),'ziel');s.cz(s.pr(9.4,4.6,5.2,5.4),'papier');s.cz(s.pr(8.6,1.8,6.8,3.4),'skora',1);s.cz(s.el(8.8,16,1.4,2.2),'papier',1,0)
def zn_klodka(s):
    s.cz(s.el(12,9.4,6,7)&~s.el(12,9.4,3.2,4.2)&~s.pr(0,11,24,20),'stalj',1);s.cz(s.pr(4.4,10.4,15.2,11),'zlotoc');s.cz(s.el(12,14.6,1.9,1.9)|s.pr(11.1,15,1.8,4),'tusz',1,0)
def zn_rol(s): # przewrót: strzałka zawinięta w kółko
    s.cz(s.el(11.4,13,9.6,9.4)&~s.el(11.4,13,4.8,4.8)&~s.pol([(11.4,13),(11.4,-4),(30,-4),(30,13)]),'ziel');s.cz(s.pol([(11,.6),(21.6,6.2),(11,12.4)]),'zielj')
# ---------- hexy drzewka: znaki nowych statystyk i mocy klas ----------
def gw(s,x,y,r,k='fioletj',m=.42,n=4): s.cz(s.pol([(x+np.sin(i*np.pi/n)*r*(1 if i%2==0 else m),y-np.cos(i*np.pi/n)*r*(1 if i%2==0 else m)) for i in range(2*n)]),k)
def zn_umd(s): zn_ksiazka(s,'fiolet');gw(s,12,9.6,6,'papier')
def zn_odn(s): s.cz(s.el(12,12,10,10),'stalj');s.cz(s.el(12,12,7,7),'papier',1);s.cz(linia(s,12,12,12,6.6,1.8),'czer',1,0);s.cz(linia(s,12,12,16,13.6,1.8),'tusz',1,0)
def zn_podp(s): plomien(s);s.cz(s.pol([(15,2),(22.6,2),(22.6,9.6),(20.2,7.2),(16.4,11),(13.6,8.2),(17.4,4.4)]),'zloto')
def zn_roz(s):
    s.cz(s.pol([(3,9),(8,2),(11,10),(9,21),(4,18)]),'zimno');s.cz(s.pol([(13,9),(16,1.6),(21.6,8),(20,18),(14.4,21)]),'zimnoj');s.cz(s.pol([(10.4,12.6),(13.6,11),(13.2,22),(10.6,22)]),'papier')
def zn_por(s):
    piorun(s);gw(s,4.8,5.4,4.4,'papier');gw(s,19.4,18.6,4.4,'papier')
def zn_zl(s):
    for y in(17.6,13.4,9.2): s.cz(s.el(12,y,9.4,4.6),'zloto')
    s.cz(s.el(12,8.4,5,2),'zlotoc',1,0)
def zn_krad(s): s.cz(s.el(12,15,7.6,7)|s.pol([(12,1),(18.8,11.6),(5.2,11.6)]),'czer');s.cz(s.pol([(8,12),(16,12),(14.8,18.6),(12.8,14.6),(11.2,14.6),(9.2,18.6)]),'papier',1)
def zn_kolc(s):
    for i in range(8): a=i*np.pi/4;s.cz(s.pol([(12+np.cos(a)*11.4,12+np.sin(a)*11.4),(12+np.cos(a+.5)*6,12+np.sin(a+.5)*6),(12+np.cos(a-.5)*6,12+np.sin(a-.5)*6)]),'stalj',1)
    s.cz(s.el(12,12,6.6,6.6),'stal');s.cz(s.el(10,10,1.8,1.8),'papier',1,0)
def luk_(s,x,y,r,g,k,a0=-1.05,a1=1.05,kat=0): s.cz(s.pol([(x+np.cos(t+kat)*r,y+np.sin(t+kat)*r) for t in np.linspace(a0,a1,16)]+[(x+np.cos(t+kat)*(r-g*np.cos((t)/max(a1,.1)*1.45)),y+np.sin(t+kat)*(r-g*np.cos((t)/max(a1,.1)*1.45))) for t in np.linspace(a1,a0,16)]),k)
def zn_fala(s):
    luk_(s,2,12,20,5,'zloto');luk_(s,2,12,13.4,4,'papier');s.cz(s.el(3.6,12,2.6,2.6),'czer')
def zn_szal(s): zn_serce(s);s.cz(s.pol([(4,6.4),(10.6,9.6),(10.4,12),(4.8,10)]),'tusz',1,0);s.cz(s.pol([(20,6.4),(13.4,9.6),(13.6,12),(19.2,10)]),'tusz',1,0);s.cz(s.pol([(7,14.6),(17,14.6),(15,17.4),(13,15.8),(11,17.4),(9,15.8)]),'papier',1,0)
def zn_kat(s): # topór
    s.cz(s.pr(10.6,2,3,20.6),'skora');s.cz(s.pol([(13,3),(19,1.6),(22.4,8),(19,14.4),(13,12)]),'stalj');s.cz(s.pol([(11,3),(5,1.6),(1.6,8),(5,14.4),(11,12)]),'stal');s.cz(s.pr(9.6,5.6,5,4),'czer',1)
def zn_tytan(s): # pięść
    s.cz(s.pr(7,15,11,7.6),'czerc');s.cz(s.pol([(3,7),(20.6,7),(21.6,10),(20,17),(5,17),(3,13)]),'skoraj')
    for i in range(4): s.cz(s.pr(3.4+i*4.5,2.4,4.2,7.4),'skoraj')
    s.cz(s.pol([(3,11.4),(13.6,10.4),(14.4,14),(4,15)]),'papier',1)
def zn_gwiazdy(s): gw(s,12,8,7.6,'papier');gw(s,5,17.4,5.4,'fioletj');gw(s,19,17.4,5.4,'fioletj')
def zn_manat(s): zn_tarcza(s,'niebc','stalj');s.t0=s.t;t=s.t;s.t=(lambda x,y:t(6.4+x*.47,5.4+y*.47)) if t else (lambda x,y:(6.4+x*.47,5.4+y*.47));zn_kropla(s);s.t=t
def zn_echo(s): 
    for r,k in((11,'fiolet'),(7.6,'fioletj'),(4.2,'papier')): s.cz(s.el(12,12,r,r)&~s.el(12,12,max(r-1.9,0),max(r-1.9,0)),k,1)
    gw(s,12,12,3.4,'zloto')
def zn_dwie(s): strzala(s,2,17,16,3);strzala(s,8,22,22,8)
def zn_oko(s): s.cz(s.pol([(1,12),(6,6),(12,4),(18,6),(23,12),(18,18),(12,20),(6,18)]),'papier');s.cz(s.el(12,12,5.4,5.4),'ziel',1);s.cz(s.el(12,12,2.2,4),'tusz',1,0);s.cz(s.el(10.4,9.8,1.2,1.2),'papier',1,0)
def zn_cien(s): # kaptur
    s.cz(s.pol([(12,1),(19,6),(21.6,14),(21,22),(3,22),(2.4,14),(5,6)]),'zielc');s.cz(s.pol([(12,6),(16.6,10),(16.6,17),(12,20),(7.4,17),(7.4,10)]),'tusz',1,0);s.cz(s.pol([(8.4,12),(11,13.2),(10.6,14.8),(8.4,14)]),'zloto',1,0);s.cz(s.pol([(15.6,12),(13,13.2),(13.4,14.8),(15.6,14)]),'zloto',1,0)
def zn_runy(s): zn_miecz(s);gw(s,6.4,6.4,5.4,'fioletj')
def zn_odbij(s): s.cz(linia(s,2,4,10.6,17.6,2.4),'zielj',1);s.cz(linia(s,10.6,17.6,17.6,7.4,2.4),'zielj',1);s.cz(s.pol([(21.4,1.6),(21.8,11.4),(13.4,5.6)]),'papier');s.cz(s.pr(4,19,14,3),'zimno',1)
def zn_zwinny(s):
    zn_but(s);s.cz(s.pol([(12.6,9),(1,2),(1.6,6),(3.4,6.6),(2,9.4),(4.6,10),(4,12.6),(12,13)]),'papier')
def zn_taniec(s):
    for q in(0,1):
        f=(lambda x:24-x) if q else (lambda x:x)
        s.cz(s.pol([(f(2),2),(f(5.6),2.6),(f(18),15),(f(15),18),(f(2.6),5.6)]),'stalj' if q else 'papier');s.cz(linia(s,f(13),19.6,f(19.6),13,2.4),'zloto',1);s.cz(linia(s,f(17.6),17.6,f(21),21,2.8),'skora',1)
def zn_skarb(s): s.cz(s.pr(2.4,10,19.2,11.4),'skrzynia');s.cz(s.pol([(2.4,10),(3.6,4.6),(8,2.4),(16,2.4),(20.4,4.6),(21.6,10)]),'wieko');s.cz(s.pr(2,9,20,2.4),'zloto',1);s.cz(s.pr(9.8,8,4.4,6.4),'zloto',1)
# --- druga porcja heksów ---
def zn_prz(s): # grot przebija kryształ z trzema barwami
    s.cz(s.pol([(16,1.6),(22.4,8),(22.4,16),(16,22.4),(9.6,16),(9.6,8)]),'zimnoj');s.cz(s.pol([(16,1.6),(22.4,8),(16,12),(9.6,8)]),'ogien',1);s.cz(s.pol([(16,12),(22.4,8),(22.4,16),(16,22.4)]),'blysk',1)
    s.cz(linia(s,1,12,13,12,2.6),'papier');s.cz(s.pol([(12,7),(20.4,12),(12,17)]),'papier')
def zn_prza(s): # grot rozbija tarczę
    zn_tarcza(s);s.cz(s.pol([(12,8),(14,12),(11,14),(13.4,19),(9.4,14.4),(11.4,11.6)]),'tusz',1,0);s.cz(linia(s,1,3,10,10,2.6),'zlotoc');s.cz(s.pol([(14.6,14),(6.6,12),(12,6)]),'zloto')
def zn_nadmiar(s): zn_kropla(s);s.cz(s.pol([(13.6,7),(8,15),(11.4,15),(9.6,21),(16.4,12.6),(12.8,12.6)]),'blyskj')
def zn_spektrum(s): # pryzmat rozszczepia światło
    s.cz(linia(s,1,14,9,12,2),'papier',1)
    for i,k in enumerate(('ogien','zimno','blysk')): s.cz(linia(s,14,12,23,8+i*5,2.6),k,1)
    s.cz(s.pol([(11,3),(19,19.6),(3,19.6)]),'papier');s.cz(s.pol([(11,3),(12.6,19.6),(3,19.6)]),'fioletj',1)
def zn_dystans(s): # luneta celownika z daleka
    s.cz(s.el(9,14,7.6,7.6),'papier');s.cz(s.el(9,14,4.8,4.8),'czer',1);s.cz(s.el(9,14,2,2),'papier',1);strzala(s,22.4,1.6,9.6,13.6,'papier',2.2)
def zn_grot(s): s.cz(s.pol([(21.6,2.4),(18.6,13.4),(10.6,5.4)]),'papier');s.cz(linia(s,14,10,4,20,2.8),'zlotoc');s.cz(s.pol([(21.6,2.4),(18.6,13.4),(14.6,9.4)]),'stal',1);gw(s,6,7,5,'blyskj');gw(s,18,18.6,4.4,'blyskj')
def zn_mlot(s): s.cz(linia(s,5,21,13,10,3.2),'zlotoc');s.cz(s.pol([(7,5),(13,.8),(22.4,11),(17,15.4)]),'stal');s.cz(s.pol([(7,5),(13,.8),(15,3),(9,7.4)]),'stalj',1)
def zn_uczta(s): zn_serce(s);s.cz(s.pol([(12,8),(13.6,8),(13.6,11),(16.6,11),(16.6,13.6),(13.6,13.6),(13.6,16.6),(10.4,16.6),(10.4,13.6),(7.4,13.6),(7.4,11),(10.4,11),(10.4,8)]),'papier')
def zn_lawina(s): platek(s,8,9,7.6);platek(s,17.4,16.6,5.6,'papier')
def zn_rozped(s): zn_szyb(s);gw(s,18.6,5,4.6,'blyskj')
def zn_feniks(s): plomien(s);s.cz(s.pol([(12,10),(15,13),(21,8),(19,17),(12,22),(5,17),(3,8),(9,13)]),'zloto');s.cz(s.el(12,12.4,2.2,2.6),'papier',1)
def zn_brama(s): # dwie strzałki mijają się: przejście między krainami
    s.cz(s.pol([(2,6),(13,6),(13,2),(22,8),(13,14),(13,10),(2,10)]),'zloto');s.cz(s.pol([(22,16),(11,16),(11,12),(2,18),(11,23),(11,20),(22,20)]),'fioletj')
def zn_ryzyko(s): # czaszka
    s.cz(s.el(12,10,9,8.6)|s.pr(7.4,14,9.2,7),'papier');s.cz(s.el(8.4,10.6,2.5,2.7),'tusz',1,0);s.cz(s.el(15.6,10.6,2.5,2.7),'tusz',1,0);s.cz(s.pr(10.4,17.6,1.1,3.4),'tusz',1,0);s.cz(s.pr(13,17.6,1.1,3.4),'tusz',1,0)
def wyzej(s,k='zloto'): # dwie strzałki w górę: szybciej rośnie
    for y in (15.4,8.6): s.cz(s.pol([(13.4,y),(18.4,y-5.4),(23.4,y),(23.4,y+3.6),(18.4,y-1.4),(13.4,y+3.6)]),k)
def zn_nogien(s): plomien(s,8.4,13,8.8);wyzej(s)
def zn_nzimno(s): platek(s,8,13.4,8,'zimnoj',2.);wyzej(s)
def zn_nblysk(s): piorun(s,7.6,13,9.6);wyzej(s,'papier')
def zn_nakl(s): # trzy warstwy: stosy żywiołów
    for y,k in ((17.4,'blysk'),(12,'zimno'),(6.6,'ogien')): s.cz(s.pol([(12,y-5),(22.6,y),(12,y+5),(1.4,y)]),k)
ZNAKI={'nogien':zn_nogien,'nzimno':zn_nzimno,'nblysk':zn_nblysk,'nakl':zn_nakl,'prz':zn_prz,'prza':zn_prza,'nadmiar':zn_nadmiar,'spektrum':zn_spektrum,'dystans':zn_dystans,'grot':zn_grot,'mlot':zn_mlot,'uczta':zn_uczta,'lawina':zn_lawina,'rozped':zn_rozped,'feniks':zn_feniks,'brama':zn_brama,'ryzyko':zn_ryzyko,'umd':zn_umd,'odn':zn_odn,'podp':zn_podp,'roz':zn_roz,'por':zn_por,'zl':zn_zl,'krad':zn_krad,'kolc':zn_kolc,'fala':zn_fala,'szal':zn_szal,'kat':zn_kat,'tytan':zn_tytan,'gwiazdy':zn_gwiazdy,'manat':zn_manat,'echo':zn_echo,'dwie':zn_dwie,'oko':zn_oko,'cien':zn_cien,'runy':zn_runy,'odbij':zn_odbij,'zwinny':zn_zwinny,'taniec':zn_taniec,'skarb':zn_skarb,
'mikst':zn_mikst,'rol':zn_rol,'klodka':zn_klodka,'atk':zn_miecz,'tempo':zn_szyb,'szyb':zn_but,'unik':zn_piorko,'kryt':zn_cel,'krytm':zn_cios,'luck':zn_koniczyna,'czar':zn_gwiazda,'mp':zn_kropla,'mpr':lambda s:zn_kropla(s,1),'armor':zn_tarcza,
'blok':lambda s:zn_tarcza(s,'nieb','zloto'),'hp':zn_serce,'hpr':lambda s:zn_serce(s,1),'ogien':plomien,'zimno':platek,'blysk':piorun,'el':zn_kula,'rogien':lambda s:zn_odp(s,'ogien','ogienj'),'rzimno':lambda s:zn_odp(s,'zimno','zimnoj'),
'rblysk':lambda s:zn_odp(s,'blysk','blyskj'),'res':zn_pryzmat,'slot':zn_ksiazka,'os':lambda s:zn_tarcza(s,'oslona','oslonaj')}
# ---------- umiejętności: kafelek z tłem w barwie żywiołu ----------
UM=dict(wir=('miecz',None),fala=('miecz','ogien'),krwznak=('miecz','pas'),skok=('miecz','zimno'),wtorny=('miecz','pas'),szarza=('miecz','blysk'),duchy=('miecz',None),naostrz=('miecz','pas'),niebo=('miecz','zloto'),trojca=('miecz','trzy'),
wachlarz=('luk',None),lodowa=('luk','zimno'),lowznak=('luk','pas'),deszcz=('luk','ogien'),odpryski=('luk','pas'),gromstrz=('luk','blysk'),traba=('luk',None),szybkie=('luk','pas'),feniks=('luk','ogien'),burza=('luk','blysk'),
kula=('rozdzka','ogien'),nova=('rozdzka','zimno'),gwznak=('rozdzka','pas'),lancuch=('rozdzka','blysk'),orbity=('rozdzka','pas'),meteor=('rozdzka','ogien'),orb=('rozdzka','zimno'),przeplyw=('rozdzka','pas'),dziura=('rozdzka','noc'),promien=('rozdzka','trzy'))
BARWA={'miecz':'czer','luk':'ziel','rozdzka':'fiolet'}
TLO={None:('latarnia','skala'),'ogien':('ogienc','ogien'),'zimno':('zimnoc','zimno'),'blysk':('mapa','fiolet'),'zloto':('zlotoc','zloto'),'noc':('mapac','fioletc'),'trzy':('mapac','mapaj'),'pas':('mapac','mapaj')}
def kolec(s,x,y,h,b,p=0,k='zimnoj'): s.cz(s.pol([(x-b,y),(x+p,y-h),(x+b,y)]),k);s.cz(s.pol([(x+b*.1,y),(x+p,y-h),(x+b,y)]),'zimno',1,0)
def smuga(s,cx,cy,r0,r1,a0,a1,k):
    # wstęga cięcia zwężająca się ku końcowi
    t=np.radians(np.linspace(a0,a1,24));g=np.linspace(0,1,24)**.7
    s.cz(s.pol([(cx+np.cos(a)*r1,cy+np.sin(a)*r1) for a in t]+[(cx+np.cos(a)*(r1-(r1-r0)*w),cy+np.sin(a)*(r1-(r1-r0)*w)) for a,w in zip(t[::-1],g[::-1])]),k,1)
def lapa(s,x,y,r,k,palce=None,linia=1):
    # odcisk kociej łapki: poduszka i cztery palce; palce = osobne kolory (klejnoty)
    m=s.el(x,y+r*.34,r*.56,r*.44)|s.el(x-r*.28,y+r*.52,r*.3,r*.3)|s.el(x+r*.28,y+r*.52,r*.3,r*.3);P_=[(-.74,-.1,.22,.29),(-.27,-.58,.23,.31),(.27,-.58,.23,.31),(.74,-.1,.22,.29)]
    if palce is None:
        for a,b,c,d in P_: m|=s.el(x+a*r,y+b*r,c*r,d*r)
        s.cz(m,k,1,linia);return
    s.cz(m,k,1,linia)
    for (a,b,c,d),q in zip(P_,palce): s.cz(s.el(x+a*r,y+b*r,c*r,d*r),q,1,linia)
def ostrze(s,x,y,kat,dl,g,k='papier',j='stal'):
    # samo ostrze: czubek w punkcie (x, y) przesunięty o dl wzdłuż kąta
    a=np.radians(kat);c,z=np.cos(a),np.sin(a);P_=lambda u,v:(x+c*u-z*v,y+z*u+c*v)
    s.cz(s.pol([P_(0,-g),P_(dl-g*2,-g),P_(dl,0),P_(dl-g*2,g),P_(0,g)]),k,1);s.cz(s.pol([P_(0,0),P_(dl,0),P_(dl-g*2,g),P_(0,g)]),j,1,0)
def strzalka(s,cx,cy,r,a0,a1,g,k):
    # łuk zakończony grotem
    t=np.radians(np.linspace(a0,a1,20));s.cz(s.pol([(cx+np.cos(a)*(r+g/2),cy+np.sin(a)*(r+g/2)) for a in t]+[(cx+np.cos(a)*(r-g/2),cy+np.sin(a)*(r-g/2)) for a in t[::-1]]),k,1)
    a=t[-1];d=1 if a1>a0 else -1;ux,uy=-np.sin(a)*d,np.cos(a)*d;x,y=cx+np.cos(a)*r,cy+np.sin(a)*r
    s.cz(s.pol([(x+ux*g*1.7,y+uy*g*1.7),(x+np.cos(a)*g*1.4,y+np.sin(a)*g*1.4),(x-np.cos(a)*g*1.4,y-np.sin(a)*g*1.4)]),k,1)
def umiej(id):
    s=I();bron,el=UM[id];a,b=A(TLO[el][0]),A(TLO[el][1])
    if el=='pas': b=A(BARWA[bron])*.75+A('mapa')*.25
    s.a[:]=1;d=np.hypot(s.x-21.5,s.y-21.5);s.c[:]=a
    s.c[(d<19)&((s.x+s.y)%2==0)|(d<13)]=a*.6+b*.4
    for y in range(44):
        if y%4==3:s.c[y,(d[y]>17)&(s.x[y]%4==y//4%2*2)]=a*.7
    if id=='wir':
        smuga(s,22,22,11,20,-200,60,'papier');smuga(s,22,22,10,16,-20,190,'zloto');s.t=lambda x,y:(7+x*1.25,7+y*1.25);zn_miecz(s)
    elif id=='fala':
        smuga(s,10,34,17,31,-95,8,'ogienj');smuga(s,10,34,13,24,-90,2,'ogien');plomien(s,33,12,7);plomien(s,12,31,8.6)
    elif id=='skok':
        for q in((7,41,15,4,-2),(37,41,15,4,2),(14,42,20,4,-1),(30,42,20,4,1)): kolec(s,*q)
        obrot(s,180,.92,22,19);miecz_pr(s)
    elif id=='szarza':
        for y,x0,g in((13,3,2),(22,1,2.6),(31,4,2)): s.cz(linia(s,x0,y,x0+17,y,g),'fioletj',1)
        piorun(s,27,22,19)
    elif id=='wachlarz':
        for x,y in((8,8),(36,8)): strzala(s,22,40,x,y)
        strzala(s,22,41,22,5)
    elif id=='lodowa':
        platek(s,27,17,14,'zimno',2.4);strzala(s,6,38,33,11,'zimnoj',2.4,1.2)
    elif id=='deszcz':
        for x,y in((13,15),(33,12),(23,25)): plomien(s,x-1,y-6,6.4);strzala(s,x-4+1,y-11,x+5-3,y+15,'ogienj',2)
        for x in(8,20,35): s.cz(s.el(x,41,4,1.4),'ogien',1)
    elif id=='gromstrz':
        piorun(s,14,20,17);strzala(s,8,39,38,9,'blyskj',2.4,1.2)
    elif id=='kula':
        for q,k,g in((-6,'ogien',7),(5,'ogien',6),(0,'ogienj',7)): s.cz(s.pol([(20+q,29-q*.2),(6+q*1.2,8-q*.6+3),(29+q*.6,20-q)]),k,1)
        s.cz(s.el(27,27,12,12),'ogien');s.cz(s.el(27.6,27.6,8,8),'ogienj',1);s.cz(s.el(28,28,4,4),'papier',1,0)
    elif id=='nova':
        for i in range(8):
            t=np.radians(i*45+22.5);c,z=np.cos(t),np.sin(t);s.cz(s.pol([(22+c*10-z*4,22+z*10+c*4),(22+c*21,22+z*21),(22+c*10+z*4,22+z*10-c*4)]),'zimnoj',1)
        s.cz(s.el(22,22,11.6,11.6),'zimnoc');platek(s,22,22,9,'papier',2)
    elif id=='lancuch':
        P_=[(5,9),(16,19),(13,27),(26,22),(24,34),(39,36)]
        for g,k in((5.4,'blysk'),(2.2,'papier')):
            m=np.zeros((44,44),bool)
            for p,q in zip(P_,P_[1:]): m|=linia(s,*p,*q,g)
            s.cz(m,k,1,int(g>3))
        for x,y in((5,9),(26,22),(39,36)): s.cz(s.el(x,y,4,4),'blyskj',1)
    elif id=='meteor':
        for q in((38,3,18,20),(30,1,14,18),(43,12,24,26)): s.cz(s.pol([(q[2]-5,q[3]-3),(q[0],q[1]),(q[2]+6,q[3]+5)]),'ogien' if q[0]!=30 else 'ogienj',1)
        s.cz(s.pol([(8,20),(17,15),(27,19),(30,29),(24,37),(13,38),(5,30)]),'latarnia');s.cz(s.el(13,26,2.6,2.2),'ogienj',1);s.cz(s.el(21,31,3,2.4),'ogien',1);s.cz(s.el(20,22,2,1.6),'ogien',1)
    # --- nowe: miecz ---
    elif id=='krwznak':
        lapa(s,22,22,14.5,'czer');s.cz(s.el(18,25.6,2.6,1.8),'czerj',1,0)
        for q in(-5,0,5): s.cz(linia(s,29+q,9-q*.2,13+q,36+q*.2,1.7),'papier',1)
    elif id=='wtorny':
        for r,k in((17.5,'piasekc'),(12,'piasek')): s.cz(s.el(22,28,r,r*.6)&~s.el(22,28,r-2.6,(r-2.6)*.6),k,1)
        for p in([(22,28),(15,31),(17,33),(8,38)],[(22,28),(29,30),(28,33),(36,37)],[(22,28),(18,24),(12,25),(7,21)],[(22,28),(27,24),(32,25),(37,20)]):
            for a_,b_ in zip(p,p[1:]): s.kres(linia(s,*a_,*b_,2))
        for x,y,r in((12,13,3),(31,11,3.6),(22,8,2.6)): s.cz(s.pol([(x-r,y),(x-r*.4,y-r),(x+r,y-r*.5),(x+r*.8,y+r*.8),(x-r*.5,y+r)]),'skala',1)
        s.cz(s.pol([(22,31),(15.6,18),(20,18),(20,12),(24,12),(24,18),(28.4,18)]),'zloto',1)
    elif id=='duchy':
        for i in range(4):
            t=np.radians(i*90+38);ostrze(s,22+np.cos(t)*8.5,22+np.sin(t)*8.5,i*90+100,17,2.7,'oslonaj','oslona')
            s.cz(linia(s,22+np.cos(t)*8.5-np.cos(t)*4.4,22+np.sin(t)*8.5-np.sin(t)*4.4,22+np.cos(t)*8.5+np.cos(t)*4.4,22+np.sin(t)*8.5+np.sin(t)*4.4,2.2),'papier',1)
        s.cz(s.el(22,22,3.4,3.4),'oslonaj',1)
    elif id=='naostrz':
        for k,q in(('ogien',-5.4),('blysk',5.4),('zimno',0)): s.cz(s.pol([(22+q-5,33),(22+q-6,20),(22+q*1.5,2.6+abs(q)*.7),(22+q+6,20),(22+q+5,33)]),k,1)
        ostrze(s,22,33,-90,25,3.2);s.cz(s.pr(13.6,31,16.8,3.6),'zloto',1);s.cz(s.pr(20.4,34.6,3.2,5.4),'skora',1)
    elif id=='niebo':
        for q in(-13,13,0): s.cz(s.pol([(22+q*.8-2.5,0),(22+q*.8+2.5,0),(22+q*1.2+4,40),(22+q*1.2-4,40)]),'blyskj',1,0)
        for q in((8,43,8,3.2,-3),(36,43,8,3.2,3),(15,44,9,3,-2),(29,44,9,3,2)): s.cz(s.pol([(q[0]-q[3],q[1]),(q[0]+q[4],q[1]-q[2]),(q[0]+q[3],q[1])]),'skala',1)
        s.cz(s.pol([(16.4,13),(27.6,13),(27.6,31),(22,41),(16.4,31)]),'papier',1);s.cz(s.pol([(22,13),(27.6,13),(27.6,31),(22,41)]),'stal',1,0);s.cz(s.pr(20.8,13,2.4,18),'niebj',1,0)
        s.cz(s.pr(9.6,9.6,24.8,4.4),'czer',1);s.cz(s.pr(20,2.6,4,7),'skora',1);s.cz(s.el(22,2.8,3.4,2.8),'zloto',1)
    elif id=='trojca':
        for x0,y0,x1,y1,k in((4,12,40,33,'ogien'),(4,34,40,11,'zimno'),(23,2.6,20,41.6,'blysk')):
            d=np.hypot(x1-x0,y1-y0);nx,ny=-(y1-y0)/d,(x1-x0)/d;cx,cy=(x0+x1)/2,(y0+y1)/2
            for g,c in((4.2,k),(1.5,'papier')): s.cz(s.pol([(x0,y0),(cx+nx*g,cy+ny*g),(x1,y1),(cx-nx*g,cy-ny*g)]),c,1,int(g>2))
        gw(s,22,22.4,7,'papier')
    # --- nowe: łuk ---
    elif id=='lowznak':
        s.cz(s.el(22,22,17,17)&~s.el(22,22,14.2,14.2),'papier',1)
        for q in((20.6,1.6,2.8,8),(20.6,34.4,2.8,8),(1.6,20.6,8,2.8),(34.4,20.6,8,2.8)): s.cz(s.pr(*q),'papier',1)
        lapa(s,22,21.6,10.6,'zielj')
    elif id=='odpryski':
        # gruba strzała pęka na trzy odłamki
        s.cz(linia(s,5,39,21,23,3.4),'piasek',1)
        for k,q in(('czer',0),('papier',1),('czer',2)): s.cz(linia(s,3.6+q*2.4,34.6-q*2.4,9.4+q*2.4,40.4-q*2.4,2.4),k,1)
        for kat in(-84,-42,0):
            a=np.radians(kat);c,z=np.cos(a),np.sin(a);P_=lambda u,v:(23+c*u-z*v,21+z*u+c*v)
            s.cz(s.pol([P_(6,-1.5),P_(12,-1.5),P_(12,1.5),P_(6,1.5)]),'piasek',1);s.cz(s.pol([P_(11,-3.6),P_(18.4,0),P_(11,3.6)]),'papier',1)
        gw(s,23,21,8.4,'zloto')
    elif id=='traba':
        for i,(y,r,x) in enumerate(((38,4,20),(32.6,7,22.4),(26.8,10,20.4),(20.4,13,23),(13.4,16,21),(6.6,18.4,22.4))):
            s.cz(s.el(x,y,r,4.2),('piasek','papier','skalaj')[i%3],1);s.cz(s.el(x,y-1,r*.62,1.7),'cien',1,0)
        strzala(s,4,31,17,24,'papier',2,.8);strzala(s,40,28,30,14,'papier',2,.8)
    elif id=='szybkie':
        s.cz(s.el(24,23,14.4,14.4),'stalj',1);s.cz(s.el(24,23,11.2,11.2),'papier',1)
        for i in range(12): t=i*np.pi/6;s.kres(s.el(24+np.cos(t)*9.2,23+np.sin(t)*9.2,.9,.9))
        s.cz(s.pol([(24,23),(24,11.8),(33.7,17.4),(33.7,28.6)]),'zielj',1,0);s.cz(linia(s,24,23,24,14,2),'czer',1,0);s.cz(linia(s,24,23,31.4,27,2),'tusz',1,0)
        for y,x in((13,2.6),(22,1.4),(31,3.4)): s.cz(linia(s,x,y,x+8,y,2.2),'zielj',1)
    elif id=='feniks':
        for q in(-1,1): s.cz(s.pol([(22,23),(22+q*8,12),(22+q*20,5),(22+q*18.6,14),(22+q*20.4,18),(22+q*16,21),(22+q*16.6,26),(22+q*10,28),(22,31)]),'ogien',1);s.cz(s.pol([(22,24),(22+q*8,16),(22+q*15,11),(22+q*13,20),(22+q*8,25),(22,29)]),'ogienj',1,0)
        for x,y in((14,40),(22,43),(30,40)): s.cz(s.pol([(22-3.4,26),(x,y),(22+3.4,26)]),'ogien',1)
        s.cz(s.pol([(17.6,20),(22,10),(26.4,20),(25,31),(19,31)]),'ogienj',1);s.cz(s.pol([(18.2,12.4),(22,2),(25.8,12.4)]),'papier',1);s.cz(s.el(22,17.4,1.5,1.7),'tusz',1,0)
    elif id=='burza':
        for x,y,r in((9,34,8.6),(21,30.6,10.6),(34,35,8)): piorun(s,x,y,r)
        m=s.el(12,17,9.4,7.4)|s.el(23,12.6,11.4,9.8)|s.el(33.4,17.4,8.6,7)|s.pr(10,17,25,7);s.cz(m,'szaryj',1);s.cz(m&(s.y>18),'cien',1,0);s.cz(s.el(19.6,8.4,4.4,2.6),'papier',1,0)
    # --- nowe: różdżka ---
    elif id=='gwznak':
        lapa(s,22,24.6,13.4,'fioletj');s.cz(s.el(18,28,2.4,1.7),'papier',1,0);gw(s,32.6,10.4,8.4,'zloto');gw(s,9.6,9.6,5,'papier')
    elif id=='orbity':
        s.cz(s.el(22,22,18.4,9.6)&~s.el(22,22,16,7.4),'fioletj',1);s.cz(s.el(22,20.6,6.6,6.6),'fiolet',1);s.cz(s.el(20,18.4,2.1,1.7),'papier',1,0)
        gw(s,8,15,7,'zloto');gw(s,37,17.6,6.6,'zloto');gw(s,24,32,8,'zloto')
    elif id=='orb':
        for i in range(8):
            t=np.radians(i*45+12);c,z=np.cos(t),np.sin(t);s.cz(s.pol([(22+c*13-z*2.8,22+z*13+c*2.8),(22+c*21.4,22+z*21.4),(22+c*13+z*2.8,22+z*13-c*2.8)]),'zimnoj',1)
        s.cz(s.el(22,22,12,12),'zimno',1);s.cz(s.el(22,22,12,12)&~s.el(19.6,19.4,11,11),'zimnoc',1,0);platek(s,22,22,7.6,'papier',1.8);s.cz(s.el(16.4,15.6,2.2,1.7),'papier',1,0)
    elif id=='przeplyw':
        for i,k in enumerate(('ogien','blysk','zimno')): strzalka(s,22,22,13.4,i*120-82,i*120+8,5,k)
        gw(s,22,22,6.4,'papier')
    elif id=='dziura':
        for q in range(3):
            t=np.radians(np.linspace(0,215,26)+q*120);r=np.linspace(20.6,8,26);g=np.linspace(.6,5,26);s.cz(s.pol([(22+np.cos(a)*(b_+w/2),22+np.sin(a)*(b_+w/2)*.86) for a,b_,w in zip(t,r,g)]+[(22+np.cos(a)*(b_-w/2),22+np.sin(a)*(b_-w/2)*.86) for a,b_,w in zip(t[::-1],r[::-1],g[::-1])]),('fiolet','fioletj','rzad3')[q],1,0)
        s.cz(s.el(22,22,10,8.6),'papier',1,0);s.cz(s.el(22,22,8.4,7.2),'tusz',1,0)
        for x,y in((7,9),(37,33),(35,8),(9,36)): s.cz(s.pr(x-1,y-1,2.4,2.4),'papier',1,0)
    elif id=='promien':
        for k,q in(('ogien',-6.2),('zimno',0),('blysk',6.2)): s.cz(linia(s,12+q*.35,32+q*.35,44+q,q*1.1,6.2),k,1)
        s.cz(linia(s,12,32,46,-2,2.4),'papier',1,0);s.cz(linia(s,2,42,10,34,3.6),'skora',1);gw(s,12.4,31.4,9,'fioletj');s.cz(s.el(12.4,31.4,2.6,2.6),'papier',1,0)
    s.t=None
    if el=='pas':
        # pasywne są okrągłe: tusz, obręcz w kolorze broni, tusz
        o=np.zeros((44,44,4),np.uint8);c=s.c.copy();k=A(BARWA[bron])
        for r0,r1,q in((20.4,22.4,INK),(17.9,20.4,k),(17.1,17.9,INK)): c[(d>=r0)&(d<r1)]=q
        c[(d>=17.9)&(d<20.4)&(s.x+s.y<34)]=k*.45+PAP*.55
        o[...,:3]=c.clip(0,255);o[d<21.9,3]=255;o[d>=21.9]=0;return o
    g=np.zeros((44,44),bool)
    for y,q in((0,2),(1,1),(43,2),(42,1)): g[y,:q]=g[y,44-q:]=1
    o=np.zeros((44,44,4),np.uint8);o[...,:3]=s.c.clip(0,255);o[~g,3]=255;o[g]=0;return o
def miecz_pr(s):
    s.cz(s.pol([(-4,-4),(4,-4),(4,18),(0,24),(-4,18)]),'papier');s.cz(s.pol([(0,-4),(4,-4),(4,18),(0,24)]),'stal',1,0)
    s.cz(s.pol([(-9,-7),(9,-7),(9,-3),(-9,-3)]),'zloto');s.cz(s.pol([(-2,-15),(2,-15),(2,-7),(-2,-7)]),'skora');s.cz(s.el(0,-16,3,3),'zloto');s.t=None
# okładki tomów: 1 zwykła książka, 10 legendarna; k = okładka, o = okucia, l = łapka
TOMY=[None,dict(k='skora',l='skoraj'),dict(k='wieko',l='papier'),dict(k='ziel',l='papier'),dict(k='nieb',o='stalj',l='stalj'),dict(k='nieb',o='stalj',l='papier'),dict(k='niebc',o='zloto',l='zloto'),
    dict(k='rzad3',o='zloto',l='zloto'),dict(k='fioletc',o='zloto',l='fioletj'),dict(k='czerc',o='zloto',l='papier'),dict(k='zloto',o='papier',l='papier')]
def tom(lv):
    s=I();T=TOMY[lv];k=A(T['k']);o=T.get('o');w=12.6 if lv<4 else 13 if lv<9 else 11.6;g,d=(7,37) if lv<4 else (6,38) if lv<8 else (9,39);cx=22.6 if lv<9 else 22
    x0,x1=cx-w,cx+w
    if lv==10: # promienie za księgą
        for i in range(12):
            t=np.radians(i*30+15);c,z=np.cos(t),np.sin(t);s.cz(s.pol([(22+c*8-z*2.4,24+z*8+c*2.4),(22+c*(22.5 if i%2 else 18),24+z*(22.5 if i%2 else 18)),(22+c*8+z*2.4,24+z*8-c*2.4)]),'blyskj',1,0)
    if lv>=9: # skrzydła po bokach
        for q in(-1,1):
            for a,b,c in((0,17,'stalj'),(6,14,'papier'),(12,10,'stalj')): s.cz(s.pol([(cx+q*(w-2),g+5+a),(cx+q*(w+b*.56),g-1+a),(cx+q*(w+b*.5),g+6+a),(cx+q*(w-2),g+13+a)]),c,1)
    if lv>=8: # kocie uszy na górnym brzegu
        for q in(-1,1): s.cz(s.pol([(cx+q*(w-.6),g+3),(cx+q*(w-2),g-7.4),(cx+q*3.4,g+3)]),o if lv<10 else 'zloto',1);s.cz(s.pol([(cx+q*(w-2.8),g+2),(cx+q*(w-3.6),g-3.6),(cx+q*6,g+2)]),'roz',1,0)
    if lv==3: s.cz(s.pol([(cx+3,d),(cx+7.4,d),(cx+7.4,d+6),(cx+5.2,d+4),(cx+3,d+6)]),'czer',1)
    # kartki pod okładką, okładka, grzbiet
    s.cz(s.pol([(x0+2,d-3),(x1,d-3),(x1,d+3),(x0+2,d+3)]),'papier',1);s.kres(s.pr(x0+3,d+.4,x1-x0-4,.9))
    m=s.cz(s.pol([(x0,g+1.4),(x0+1.4,g),(x1-1.4,g),(x1,g+1.4),(x1,d-1),(x0+2.4,d-1),(x0,d+2)]),k,1);s.c[m&((s.x+s.y)%4==0)&(s.x>x1-9)]=k*.8
    s.cz(s.pol([(x0,g+1.4),(x0+1.4,g),(x0+4.4,g),(x0+4.4,d-1),(x0+2.4,d-1),(x0,d+2)]),k*.62,1)
    ex=(x0+4.4+x1)/2;ey=(g+d-1)/2
    if lv==1: # wytarta: łata i oderwany róg
        s.cz(s.pol([(x1-7,g+1.6),(x1-1.6,g+1.6),(x1-1.6,g+7),(x1-6.4,g+6.4)]),'skoraj',1)
        for x,y in((x1-7.6,g+3),(x1-4,g+7.6)): s.kres(s.pr(x,y,1,1.6))
        s.cz(s.pol([(x1-4.6,d-1),(x1+.6,d-6),(x1+.6,d)]),'krem',1)
    if lv==2: s.cz(s.pr(x0,d-9.6,x1-x0+1,4),'skora',1);s.cz(s.el(ex,d-7.6,2.4,2.4),'zloto',1)
    if lv==3:
        for y in np.arange(g+2,d-3,3.4):
            for x in(x0+6.2,x1-2): s.cz(s.pr(x-.5,y,1.1,1.9),'zielj',1,0)
        for x in np.arange(x0+7.4,x1-2.4,3.4):
            for y in(g+1.6,d-3): s.cz(s.pr(x,y-.4,1.9,1.1),'zielj',1,0)
    if o:
        q=2.2 if lv>4 else 0
        if lv>4: s.cz(s.pol([(x0+5.4,g+1),(x1-1,g+1),(x1-1,d-2),(x0+5.4,d-2)])&~s.pol([(x0+7.2,g+2.8),(x1-2.8,g+2.8),(x1-2.8,d-3.8),(x0+7.2,d-3.8)]),o,1)
        r=6.4 if lv<7 else 7.4
        for a,b,c,e in((x0+4.8,g,1,1),(x1+.4,g,-1,1),(x0+4.8,d-.6,1,-1),(x1+.4,d-.6,-1,-1)): s.cz(s.pol([(a,b),(a+c*r,b),(a,b+e*r)]),o,1)
        if lv in(5,6) or lv>=8: s.cz(s.pr(x1-1.6,ey-3.4,4,6.8),o if lv<10 else 'czer',1)
    if lv==5: s.cz(s.el(ex,ey,8.6,8.6),'stal',1);s.cz(s.el(ex,ey,6.8,6.8),'niebc',1,0)
    if lv==9: s.cz(s.el(ex,ey+.4,8.4,8.8),'zloto',1);s.cz(s.el(ex,ey+.4,6.8,7.2),'czer',1,0)
    if lv==10: s.cz(s.el(ex,ey+.4,8.6,9),'czer',1)
    klej=('ogien','zimno','blysk','zielj') if lv in(7,8) else ('ogien','blysk','zimno','rzad3') if lv==10 else None
    lapa(s,ex,ey,(8.6,8.6,8.8,8.6,6.2,8.6,9,8.6,6.8,7.2)[lv-1],T['l'],klej)
    if lv==10: # korona między uszami
        s.cz(s.pol([(cx-6,g+2.4),(cx-6.6,g-5),(cx-3,g-1.6),(cx,g-6.6),(cx+3,g-1.6),(cx+6.6,g-5),(cx+6,g+2.4)]),'papier',1)
        for x,c in((-4,'czer'),(0,'nieb'),(4,'ziel')): s.cz(s.el(cx+x,g+.4,1.3,1.3),c,1,0)
    if lv>=8:
        for x,y,r in((4,8,3.4),(40,33,3.6)) if lv<10 else ((4,5,3.8),(40,6,3.8),(5,38,3.4),(39.6,38,3.4)): gw(s,x,y,r,'papier')
    return s.gotowe()
def znak(f,n):
    w=26 if n==1 else 44;s=I(w,w);k=1. if n==1 else 1.66;o=(w-24*k)/2;s.t=lambda x,y:(o+x*k,o+y*k);f(s);s.t=None;return s.gotowe()
def zrob():
    m,d={}, {}
    def n(id,f,*a): i=I();f(i,*a);m[id]=i.gotowe()
    n('miecz',miecz,45,1.12,0);n('dlugi',miecz,45,1.02,1);n('luk',luk,45,.98);n('rozdzka',rozdzka,45,1.02);n('tarczad',tarcza,0);n('tarczaz',tarcza,1)
    for k,f in(('helm',helm),('zbroja',zbroja),('spodnie',spodnie),('rece',rece),('buty',buty)): n(k+'s',f,0);n(k+'z',f,1)
    for k,f in(('helm',helm),('zbroja',zbroja),('spodnie',spodnie),('rece',rece),('buty',buty)): n(k+'sl',f,2);n(k+'zr',f,3)
    n('tarczadl',tarcza,2);n('tarczazr',tarcza,3)
    # odmiany broni: przyrostek l lekka, o ogień, i lód, b błyskawica (te same nazwy co w Rzeczy.luau)
    OD=(('l','lekki'),('o','ogien'),('i','zimno'),('b','blysk'))
    for q,z in OD: n('miecz'+q,miecz,45,1.12 if q!='l' else 1.08,0,z);n('dlugi'+q,miecz,45,1.02,1,z);n('luk'+q,luk,45,.98,True,z);n('rozdzka'+q,rozdzka,45,1.02,'gwiazda' if q=='l' else z)
    n('pierr',pierscien,'zloto','czer');n('piers',pierscien,'stalj','nieb');n('piere',pierscien,'zloto','ziel');n('amur',amulet,'czer');n('amus',amulet,'nieb')
    for id,f,a in(('miecz',miecz,(0,1.9,0)),('dlugi',miecz,(0,1.72,1)),('luk',luk,(0,2.5,False)),('rozdzka',rozdzka,(0,2.1)),('tarczad',tarcza,(0,1.18)),('tarczaz',tarcza,(1,1.18)),('tarczadl',tarcza,(2,1.18)),('tarczazr',tarcza,(3,1.18)),
        *[(k+q,f,(*a,'gwiazda' if k=='rozdzka' and q=='l' else z)) for q,z in OD for k,f,a in(('miecz',miecz,(0,1.9,0)),('dlugi',miecz,(0,1.72,1)),('luk',luk,(0,2.5,False)),('rozdzka',rozdzka,(0,2.1)))]): i=I(44,134);f(i,*a);d[id]=i.gotowe()
    for i in(2,3,4): n(f'wl{i}',klebek,f'rzad{i}')
    n('wlt',klebek,'papier');n('wlc',klebek,'chaosc','chaos');n('igla',igla);n('kosc',kosc)
    for id in UM: m['u_'+id]=umiej(id)
    for i in range(1,11): m[f'tom{i}']=tom(i)
    for k,f in ZNAKI.items(): m['z_'+k]=znak(f,2)
    return m,d,{k:znak(f,1) for k,f in ZNAKI.items()}
if __name__=='__main__':
    import sys
    m,d,z=zrob();o=Image.new('RGB',(14*48,(len(m)//14+1)*48+146+30),tuple(rgb('slot')))
    for k,(id,b) in enumerate(m.items()): i=Image.fromarray(b);o.paste(i,(2+k%14*48,2+k//14*48),i)
    y=(len(m)//14+1)*48
    for k,(id,b) in enumerate(d.items()): i=Image.fromarray(b);o.paste(i,(4+k*48,y+6),i)
    for k,(id,b) in enumerate(z.items()): i=Image.fromarray(b);o.paste(i,(2+k*28,y+146),i)
    o.resize((o.width*2,o.height*2),0).save(sys.argv[1]);print(len(m),len(d),len(z))
