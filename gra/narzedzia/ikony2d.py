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
    px=py=0 # przesunięcie środka rysunku w obrot()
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
    a=np.radians(kat);cx=(s.w/2 if cx is None else cx)+s.px;cy=(s.h/2 if cy is None else cy)+s.py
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
# katana: wąskie, lekko wygięte ostrze, okrągły jelec, długa rękojeść w oplocie
def katana(s,kat,sk):
    L=56;g=18;obrot(s,kat,sk);f=s.t;s.t=lambda u,v:f(u,v-L/2)
    x=lambda v:5.4*((v-g)/(L-g))**2-1.6
    lw=[(x(v)-1.9,v) for v in np.linspace(g,L-3.4,9)];pr=[(x(v)+1.7,v) for v in np.linspace(L-6.4,g,9)]
    s.cz(s.pol(lw+[(x(L)+1.3,L)]+pr),'papier');s.cz(s.pol([(u+1.7,v) for u,v in lw]+[(x(L)+.8,L-1.4)]+pr),'stal',1,0)
    s.cz(s.pol([(-1.9,2),(1.9,2),(1.9,g),(-1.9,g)]),'tusz',1)
    for v in range(4,g-2,3): s.cz(s.pol([(-1.9,v),(0,v+1.3),(1.9,v),(1.9,v+1.3),(0,v+2.6),(-1.9,v+1.3)]),'czer',1,0)
    s.cz(s.pol([(-5.4,g-1.4),(5.4,g-1.4),(6.2,g+.4),(5.4,g+1.8),(-5.4,g+1.8),(-6.2,g+.4)]),'zloto')
    s.cz(s.pol([(-2.3,.4),(2.3,.4),(2.3,3),(-2.3,3)]),'zloto',1);s.t=None
# włócznia: długi drzewiec, liściasty grot, pod nim chwost
def wlocznia(s,kat,sk):
    obrot(s,kat,sk);s.cz(s.pol([(-1.2,-27),(1.2,-27),(1.2,12),(-1.2,12)]),'skora');s.cz(s.pol([(-1.7,-29),(1.7,-29),(1.7,-26),(-1.7,-26)]),'stal',1)
    for v in(-9,-6,-3): s.cz(s.pol([(-1.4,v),(1.4,v+.6),(1.4,v+2),(-1.4,v+1.4)]),'skoraj',1,0)
    s.cz(s.pol([(-1.6,13),(1.6,13),(3.8,6.4),(1.6,8),(0,5.4),(-1.6,8),(-3.8,6.4)]),'czer')
    s.cz(s.pol([(-1.6,13),(1.6,13),(4.6,18.4),(3.2,23),(0,29.4),(-3.2,23),(-4.6,18.4)]),'papier');s.cz(s.pol([(0,13),(1.6,13),(4.6,18.4),(3.2,23),(0,29.4)]),'stal',1,0)
    s.cz(s.pol([(-2.6,11.6),(2.6,11.6),(2.6,14.2),(-2.6,14.2)]),'zloto',1);s.t=None
# długi łuk (dl) i łuk kompozytowy: ze = ze strzałą
def luk2(s,kat,sk,ze,dl):
    obrot(s,kat,sk,None if ze else s.w/2-(3. if dl else 2.3)*sk)
    # t od -1 do 1 wzdłuż łuku: długi jest wysoki i płaski, kompozytowy ma końce odgięte w drugą stronę
    if dl: X=lambda t:7.4-9.2*t*t;H=25.5
    else: X=lambda t:2+5.4*np.cos(np.pi*1.12*t)+64*max(0,abs(t)-.74)**2;H=19.6
    T=np.linspace(-1,1,41);q0=2.9 if dl else 4.8;gr=lambda t:q0*(1-.5*abs(t))
    cz_=max(range(41),key=lambda i:-X(T[i]))
    c=X(1) if dl else X(T[cz_]);y=H*(1 if dl else abs(T[cz_]))
    s.cz(linia(s,c,-y,c,y,1.1/max(1,sk*.5)),'papier',1)
    s.cz(s.pol([(X(t)+gr(t)/2,H*t) for t in T]+[(X(t)-gr(t)/2,H*t) for t in T[::-1]]),'wieko' if dl else 'czerc')
    if not dl:
        for q in(-1,1):
            for t0 in(.34,.6): s.cz(s.pol([(X(t)+gr(t)*k,H*t) for k,l in((.62,(t0,t0+.13)),(-.62,(t0+.13,t0))) for t in(q*l[0],q*l[1])]),'stalj',1)
    for q in(-1,1): s.cz(s.el(X(1),q*H,1.9,1.9),'skoraj' if dl else 'zloto',1)
    s.cz(s.pol([(X(0)-2.6,-4.6),(X(0)+2.4,-4.6),(X(0)+2.4,4.6),(X(0)-2.6,4.6)]),'zielc' if dl else 'tusz')
    if dl:
        for v in(-3.6,2.2): s.cz(s.pol([(X(0)-2.8,v),(X(0)+2.6,v),(X(0)+2.6,v+1.5),(X(0)-2.8,v+1.5)]),'papier',1,0)
    if ze: strzala(s,-13,0,17,0,'papier')
    s.t=None
# berło: gruby kij i duża kula w złotej obręczy
def berlo(s,kat,sk):
    obrot(s,kat,sk);s.cz(s.pol([(-1.9,-19),(1.9,-19),(1.9,5),(-1.9,5)]),'fioletc')
    for v in(-20.6,-8.6,3.2): s.cz(s.pol([(-2.9,v),(2.9,v),(2.9,v+2.6),(-2.9,v+2.6)]),'zloto',1)
    s.cz(s.el(0,13.4,8,8),'wodaj');s.cz(s.el(-2.6,16.2,2.2,2.2),'papier',1,0)
    s.cz(s.pol([(-9.6,12),(9.6,12),(9.6,15),(-9.6,15)])&~s.el(0,17.6,6.4,4),'zloto',1)
    for q in(-1,1): s.cz(s.pol([(q*2,5),(q*9.6,8.6),(q*9.8,18.4),(q*7.4,15),(q*7,10.4),(q*1.6,7.4)]),'zloto',1)
    s.cz(s.pol([(-2.2,20.6),(2.2,20.6),(0,25)]),'zloto',1);s.t=None
# ---------- nowe bazy: broń, tarcze, kołczany i rzeczy w drugą łapę do różdżki ----------
# układ jak w obrot(): u w poprzek, v w górę; duza = wysokie pole 44x134
def oplot(s,b,v0,v1,k,co=3.):
    for v in np.arange(v0,v1,co): s.cz(s.pol([(-b,v),(b,v+1),(b,v+2.1),(-b,v+1.1)]),k,1,0)
def maczeta(s,kat,sk):
    obrot(s,kat,sk);s.cz(s.pol([(-2,-17),(2,-17),(2,-6),(-2,-6)]),'skora');s.cz(s.pol([(-2,-16.6),(-4.6,-20),(-3.4,-22.4),(1.6,-22),(2.4,-16.6)]),'skora');oplot(s,2,-15.4,-8,'skoraj')
    # prosty grzbiet z lewej, z prawej brzuch ostrza szeroki przy końcu
    o=[(2.4,-5),(3.2,2),(5.4,8.6),(6.8,13.6),(6.2,17.6),(3.4,20.8),(-3.6,23)]
    s.cz(s.pol([(-2.2,-5)]+o),'stalj');s.cz(s.pol([(-2.2,-5),(-3.6,23),(-1.8,20),(-.6,-5)]),'stal',1,0)
    s.cz(s.pol(o+[(1.8,18.8),(4.2,16),(4.6,13.4),(3.4,9),(1.4,2.4),(1,-5)]),'papier',1,0);s.kres(s.el(-.2,15,1.,1.))
    s.cz(s.pol([(-3.4,-6.8),(3.4,-6.8),(3.4,-4.4),(-3.4,-4.4)]),'latarnia',1);s.t=None
def szabla(s,kat,sk):
    obrot(s,kat,sk);x=lambda v:-3.2+.0125*(v+9)**2*(1 if v>-9 else 0)
    V=np.linspace(-9,18,14);lw=[(x(v)-2.3,v) for v in V];pr=[(x(v)+2.1,v) for v in V[::-1] if v<17.6]
    s.cz(s.pol(lw+[(x(22.4)+.4,22.8)]+pr),'papier');s.cz(s.pol([(u+2.3,v) for u,v in lw]+[(x(22.4)+.2,22)]+pr),'stal',1,0)
    s.t=(lambda t:lambda u,v:t(u-3.2,v))(s.t)
    s.cz(s.pol([(-1.9,-20),(1.9,-20),(1.9,-10),(-1.9,-10)]),'czerc',1);oplot(s,1.9,-19,-12,'czer')
    P_=[(5.4,-9),(6.4,-13),(5.6,-17.4),(2.6,-21)]
    for a,b in zip(P_,P_[1:]): s.cz(linia(s,*a,*b,2.),'zloto',1)
    s.cz(s.pol([(-6,-10.6),(6.4,-10.6),(6.4,-7.6),(-4.6,-7.6)]),'zloto');s.cz(s.el(0,-21,2.9,2.6),'zloto');s.t=None
def gladius(s,kat,sk):
    obrot(s,kat,sk)
    l=[(-4.6,-6),(-4.8,-1),(-3.5,5),(-4.9,11.6),(-3.4,16.4),(0,22.4)]
    s.cz(s.pol(l+[(-u,v) for u,v in l[::-1]]),'stalj');s.cz(s.pol([(0,-6)]+[(-u,v) for u,v in l]),'stal',1,0)
    s.cz(s.pol([(-.8,-5),(.8,-5),(.8,14),(0,17),(-.8,14)]),'skala',1,0)
    s.cz(s.pol([(-2,-18),(2,-18),(2,-9),(-2,-9)]),'krem',1)
    for v in(-15.4,-13): s.kres(s.pol([(-2,v),(2,v),(2,v+.8),(-2,v+.8)]))
    s.cz(s.pol([(-7,-6.4),(7,-6.4),(6.2,-9),(3.6,-10.6),(-3.6,-10.6),(-6.2,-9)]),'skora');s.cz(s.pol([(-7,-7.4),(7,-7.4),(7,-5.6),(-7,-5.6)]),'zloto',1,0)
    s.cz(s.el(0,-19.6,3.6,3.3),'skora');s.t=None
def mlotw(s,kat,sk,b=12.5):
    obrot(s,kat,sk);s.cz(s.pol([(-1.7,-27),(1.7,-27),(1.7,12),(-1.7,12)]),'skora');s.cz(s.pol([(-2.6,-29),(2.6,-29),(2.6,-25.8),(-2.6,-25.8)]),'stal',1);oplot(s,1.7,-24,-10,'czerc',2.9)
    s.cz(s.pol([(-1.8,22),(1.8,22),(0,27.4)]),'stalj',1)
    s.cz(s.pol([(-b+2.4,10.6),(b-2.4,10.6),(b-2.4,22.4),(-b+2.4,22.4)]),'stal')
    for q in(-1,1): s.cz(s.pol([(q*b,9.4),(q*(b-3.4),9.4),(q*(b-3.4),23.6),(q*b,23.6)]),'stalj')
    s.cz(s.pol([(-2.9,9.6),(2.9,9.6),(2.9,23.4),(-2.9,23.4)]),'latarnia')
    for v in(12.4,20.4): s.cz(s.el(0,v,1.1,1.1),'stalj',1,0)
    s.t=None
def claymore(s,kat,sk,b=6.6):
    obrot(s,kat,sk);s.cz(s.pol([(-b,-8),(-b,19),(-b+1.6,22),(0,28),(b-1.6,22),(b,19),(b,-8)]),'stalj')
    s.cz(s.pol([(b-2,-8),(b-2,19.6),(0,26.4),(0,28),(b-1.6,22),(b,19),(b,-8)]),'papier',1,0);s.cz(s.pol([(-b,-8),(-b,19),(-b+1.6,22),(0,28),(0,26),(-b+1.9,19.4),(-b+1.9,-8)]),'papier',1,0)
    s.cz(s.pol([(-1.7,-8),(1.7,-8),(1.7,14),(0,18),(-1.7,14)]),'skala',1,0);s.kres(s.pol([(-.5,-7),(.5,-7),(.5,14),(-.5,14)]))
    s.cz(s.pol([(-1.9,-25),(1.9,-25),(1.9,-10),(-1.9,-10)]),'skora',1);oplot(s,1.9,-23.6,-13,'skoraj')
    s.cz(s.pol([(-9.6,-11.4),(9.6,-11.4),(9.6,-7.4),(-9.6,-7.4)]),'stal')
    for q in(-1,1): s.cz(s.el(q*(9.6 if b<7 else 9.2),-9.4,2.5,3.2),'zloto')
    s.cz(s.el(0,-26,3.1,2.9),'stal');s.t=None
def topor(s,kat,sk,b=13.):
    obrot(s,kat,sk);s.cz(s.pol([(-1.7,-27),(1.7,-27),(1.7,25),(-1.7,25)]),'skora');s.cz(s.pol([(-2.6,-29),(2.6,-29),(2.6,-26),(-2.6,-26)]),'stal',1);oplot(s,1.7,-24,-12,'czerc')
    s.cz(s.pol([(-2,12.4),(-7.4,15.2),(-2,18.8)]),'stalj',1)
    L_=[(2,11),(6.4,9.6),(9.4,4.6),(b-1,1.4),(b+.8,8),(b+1.4,15.4),(b+.8,22.6),(b-1,28.6),(9.4,25.6),(6.4,21),(2,19.6)]
    s.cz(s.pol(L_),'stalj');s.cz(s.pol([(b-1,1.4),(b+.8,8),(b+1.4,15.4),(b+.8,22.6),(b-1,28.6),(b-3,25.8),(b-1.6,20.6),(b-1.2,15.4),(b-1.6,9.6),(b-3,4)]),'papier',1,0)
    s.kres(s.pol([(5.6,12.4),(6.6,12.4),(6.6,18.4),(5.6,18.4)]))
    s.cz(s.pol([(-2.8,10),(2.8,10),(2.8,21),(-2.8,21)]),'stal');s.t=None
def lukc(s,kat,sk,ze):
    obrot(s,kat,sk,None if ze else s.w/2-1.8*sk);X=lambda t:7-12.4*abs(t)**2.2;H=21.8;T=np.linspace(-1,1,41);gr=lambda t:6.6*(1-.36*abs(t))
    s.cz(linia(s,X(1),-H,X(1),H,1.2/max(1,sk*.5)),'papier',1)
    s.cz(s.pol([(X(t)+gr(t)/2,H*t) for t in T]+[(X(t)-gr(t)/2,H*t) for t in T[::-1]]),'pien')
    P_=lambda t,k:(X(t)+gr(t)*k,H*t)
    for q in(-1,1):
        for t0 in((.44,) if ze else (.36,.66)):
            s.cz(s.pol([P_(q*t0,.66),P_(q*(t0+.17),.66),P_(q*(t0+.17),-.66),P_(q*t0,-.66)]),'stal');s.cz(s.el(*P_(q*(t0+.085),0),.8,.8),'latarnia',1,0)
        s.cz(s.el(X(1)+.2,q*H,2.4,2.4),'stal',1)
    s.cz(s.pol([(X(0)-4,-4.8),(X(0)+3,-4.8),(X(0)+3,4.8),(X(0)-4,4.8)]),'papier')
    for v in(-3.,-.2,2.6): s.cz(s.pol([(X(0)-4,v),(X(0)+3,v-1),(X(0)+3,v),(X(0)-4,v+1)]),'skoraj',1,0)
    if ze: strzala(s,-14,0,17,0,'stalj',2.,1.15)
    s.t=None
def kusza(s,kat,sk,b=15.,op=5.4):
    obrot(s,kat,sk)
    s.cz(s.pol([(-3.4,19),(3.4,19),(2.6,26),(-2.6,26)])&~s.pol([(-1.5,20),(1.5,20),(1.2,24.2),(-1.2,24.2)]),'stal',1)
    s.cz(s.pol([(-2.3,-10),(2.3,-10),(2.3,20),(-2.3,20)]),'skora');s.cz(s.pol([(-2.2,-9),(2.2,-9),(4,-20),(3.4,-26),(-3.4,-26),(-4,-20)]),'pien')
    s.cz(s.pol([(2.2,-7),(4.6,-9.4),(4.6,-11),(2.2,-10)]),'stal',1)
    # ramiona i cięciwa napięta do orzecha
    for q in(-1,1):
        s.cz(linia(s,q*(b-1),18-op,0,-3,1.1),'papier',1)
        s.cz(s.pol([(0,20),(q*b*.55,20-op*.25),(q*b,19-op),(q*(b-1),16-op),(q*b*.5,15.6-op*.3),(0,15)]),'stal')
        s.cz(s.el(q*(b-.6),17.4-op,1.7,1.7),'zloto',1)
    s.cz(s.pol([(-2.9,12.6),(2.9,12.6),(2.9,19.6),(-2.9,19.6)]),'latarnia')
    s.cz(s.pol([(-.9,-3),(.9,-3),(.9,17),(-.9,17)]),'skoraj',1);s.cz(s.pol([(-2,-3),(2,-3),(1.2,2),(-1.2,2)]),'czer',1);s.cz(s.pol([(-2.6,16),(2.6,16),(0,24)]),'papier',1);s.t=None
def dzialko(s,kat,sk):
    # z boku: lufa do góry w prawo, pod nią łoże z kółkami, z tyłu lont
    obrot(s,kat,sk);s.cz(s.pol([(3,-15),(9,-15),(9,-5),(7.4,4),(3,6)]),'skora')
    s.cz(s.pol([(-4.6,-13),(-3.4,17),(3.4,17),(4.6,-13)]),'latarnia');s.cz(s.pol([(-4.6,-13),(4.6,-13),(3.4,-17),(-3.4,-17)]),'latarnia');s.cz(s.el(0,-18.8,2,2),'zloto',1)
    s.cz(s.pol([(-4.8,16),(4.8,16),(4.8,21),(-4.8,21)]),'latarnia');s.cz(s.pol([(-3,19.8),(3,19.8),(3,21.6),(-3,21.6)]),'tusz',1)
    for v,b in((-13.4,5.3),(-3,4.9),(9,4.4)): s.cz(s.pol([(-b,v),(b,v),(b,v+2.6),(-b,v+2.6)]),'zloto',1)
    for v,r in((-11,4.2),(-.4,3.8)): s.cz(s.el(9.2,v,r,r),'pien');s.cz(s.el(9.2,v,1.3,1.3),'zloto',1,0)
    s.cz(linia(s,-3.6,-9.6,-7.6,-12.6,1.5),'skoraj',1);s.cz(s.pol([(-8,-10),(-6.4,-13.4),(-8.4,-16.6),(-10.8,-15),(-13,-15.4),(-11.2,-12.6),(-11.6,-9.6)]),'ogien',1);s.cz(s.el(-8.9,-13,1.5,1.5),'blyskj',1,0);s.t=None
def dzialko_g(s,sk):
    # z góry: lufa pionowo, po bokach koła, na dole koniec łoża i płonący lont
    obrot(s,0,sk);s.cz(s.pol([(-4.6,-20),(4.6,-20),(5.6,6),(-5.6,6)]),'skora')
    for q in(-1,1):
        for v in(-15,1): s.cz(s.pol([(q*5.6,v-4),(q*9,v-4),(q*9,v+4),(q*5.6,v+4)]),'pien');s.cz(s.pol([(q*7.6,v-1),(q*10,v-1),(q*10,v+1),(q*7.6,v+1)]),'zloto',1)
    s.cz(s.pol([(-5.6,-15),(-4.2,22),(4.2,22),(5.6,-15)]),'latarnia');s.cz(s.pol([(-5.6,-15),(5.6,-15),(3.4,-19.4),(-3.4,-19.4)]),'latarnia');s.cz(s.el(0,-21,2.1,2.1),'zloto',1)
    s.cz(s.pol([(-5.8,20.6),(5.8,20.6),(5.8,26),(-5.8,26)]),'latarnia');s.cz(s.pol([(-3.8,24),(3.8,24),(3.8,27),(-3.8,27)]),'tusz',1)
    for v,b in((-15.6,6.3),(-3,5.7),(11,5.2)): s.cz(s.pol([(-b,v),(b,v),(b,v+2.6),(-b,v+2.6)]),'zloto',1)
    s.cz(s.el(0,-9.6,1.3,1.3),'tusz',1,0);s.cz(linia(s,0,-9.6,4.4,-7,1.4),'skoraj',1);s.cz(s.pol([(3.4,-8.6),(4.4,-5.4),(6.4,-2),(8,-5),(7.6,-8.4),(5.4,-10)]),'ogien',1);s.cz(s.el(5.8,-6.8,1.4,1.5),'blyskj',1,0);s.t=None
def kostur(s,kat,sk,kst,dol=-28):
    obrot(s,kat,sk);kij,op=dict(drewno=('skora','skoraj'),klejnot=('fioletc','zloto'),blysk=('latarnia','zloto'),ogien=('czerc','zloto'),zimno=('niebj','papier'))[kst]
    if kst=='drewno':
        # krzywy kij: trzy odcinki, na górze zawijas
        R_=[(-1,dol),(1.2,dol+14),(-1.4,-4),(-.4,9)]
        for a,b,g in zip(R_,R_[1:],(3.4,3.8,4.2)): s.cz(linia(s,*a,*b,g),kij)
        for a in R_[1:3]: s.cz(s.el(*a,2.5,2.2),kij,0,0)
        t=np.radians(np.linspace(186,-128,26));cx,cy=4.4,14.2;G=np.linspace(4.2,2.4,26)
        s.cz(s.pol([(cx+np.cos(a)*(5.2+g/2),cy+np.sin(a)*(5.2+g/2)) for a,g in zip(t,G)]+[(cx+np.cos(a)*(5.2-g/2),cy+np.sin(a)*(5.2-g/2)) for a,g in zip(t[::-1],G[::-1])]),kij)
        s.cz(s.pol([(-1.6,7),(-1.2,11),(1.4,11),(1.6,7)]),kij,1,0)
        s.cz(s.el(cx,cy,2.6,2.6),'fiolet',1);s.cz(s.el(cx-.6,cy+.7,1.2,1.2),'fioletj',1,0)
        s.cz(s.pol([(-1.6,2),(-5,8.6),(-8.4,8),(-7.4,4)]),'ziel',1);s.cz(linia(s,-2,3,-6.6,7,.9),'zielj',1,0)
        for v in(-17,-14): s.cz(s.pol([(-1.8+.8,v),(1.8+.8,v+.8),(1.8+.8,v+2),(-1.8+.8,v+1.2)]),op,1,0)
        s.t=None;return
    s.cz(s.pol([(-1.8,dol),(1.8,dol),(1.8,8),(-1.8,8)]),kij);s.cz(s.pol([(-2.6,dol-1),(2.6,dol-1),(2.6,dol+2),(-2.6,dol+2)]),op,1)
    if kst=='zimno':
        oplot(s,1.8,-14,-6,op)
        for q in(-1,1): s.cz(s.pol([(q*.6,5),(q*8.4,11.4),(q*9.4,18),(q*3,13)]),'zimno',1);s.cz(s.pol([(q*.6,4),(q*5,2.4),(q*7.4,5.4),(q*1.6,8.4)]),'zimnoj',1)
        s.cz(s.pol([(0,4.4),(4.6,11),(3.4,21),(0,27.4),(-3.4,21),(-4.6,11)]),'zimnoj');s.cz(s.pol([(0,4.4),(4.6,11),(3.4,21),(0,27.4)]),'zimno',1,0);s.cz(s.pol([(-3,11.4),(-1,8.4),(-1,20.6),(-2.4,19)]),'papier',1,0);s.t=None;return
    if kst=='blysk':
        for v in(-16,-10,-4): s.cz(s.pol([(-2.7,v),(2.7,v+1.2),(2.7,v+3.4),(-2.7,v+2.2)]),op,1)
        for q in(-1,1): s.cz(s.pol([(q*.6,5),(q*7.4,8.8),(q*9.4,14),(q*8.6,24.6),(q*6.4,17),(q*5.2,13),(q*.6,10)]),'latarnia');s.cz(s.el(q*8.4,24,1.6,1.6),'zloto',1)
        s.cz(s.pol([(-2.6,4.4),(2.6,4.4),(2.6,8.8),(-2.6,8.8)]),'zloto',1)
        s.cz(s.pol([(2.4,28),(-4.4,17.6),(-.8,17.6),(-2.6,9.4),(4.6,19.4),(1,19.4),(5,26.4)]),'blysk');s.cz(s.pol([(2.2,26),(-2.4,18.6),(.6,18.8)]),'blyskj',1,0);s.t=None;return
    oplot(s,1.8,-14,-6,op)
    if kst=='klejnot':
        for q in(-1,1): s.cz(s.pol([(0,5),(q*6,8.6),(q*9,15),(q*6.6,22.6),(q*5.4,14.6),(q*1.4,10)]),'zloto')
        s.cz(s.pol([(-2.8,3.4),(2.8,3.4),(2.8,7.6),(-2.8,7.6)]),'zlotoc',1)
        s.cz(s.pol([(0,8.4),(6,16),(4,23),(-4,23),(-6,16)]),'ziel');s.cz(s.pol([(-6,16),(-4,23),(4,23),(2,18),(-2.6,18)]),'zielj',1,0);s.cz(s.pol([(-2.6,18),(2,18),(0,9.4)]),'zielj',1,0);s.cz(s.pol([(2,18),(4,23),(6,16),(0,8.4)]),'zielc',1,0);s.cz(s.el(-2.4,20.6,1.1,1.1),'papier',1,0)
    else:
        s.cz(s.pol([(0,9),(6.4,13),(6.4,18),(3.4,20.6),(3.8,24.6),(-.8,29),(-1.8,23),(-6,19.6),(-6.6,13.4)]),'ogien');s.cz(s.pol([(0,10),(4,14),(2.4,18.4),(-.2,23.4),(-4,16.6)]),'ogienj',1,0);s.cz(s.el(0,14.4,1.7,2.4),'blyskj',1,0)
        s.cz(s.pol([(-2.6,4),(2.6,4),(7.6,10.8),(8.2,14.6),(4.8,12.4),(-4.8,12.4),(-8.2,14.6),(-7.6,10.8)]),'zloto')
    s.t=None
def kocialapa(s,kat,sk):
    obrot(s,kat,sk);s.cz(s.pol([(-1.9,-21),(1.9,-21),(1.7,2),(-1.7,2)]),'pien');s.cz(s.pol([(-2.8,-22.4),(2.8,-22.4),(2.8,-19),(-2.8,-19)]),'zloto',1);oplot(s,1.8,-15,-8,'skoraj')
    s.cz(s.pol([(-3,0),(3,0),(3,4),(-3,4)]),'zloto',1)
    # wysunięty pazur, potem palce i poduszki
    s.cz(s.pol([(1,18),(5,17),(6.4,21),(5.4,26.4),(3.2,22.6)]),'stalj',1);s.cz(s.pol([(1.6,18),(3.4,18),(5,24.6),(3.4,22)]),'papier',1,0)
    s.cz(s.pol([(-4.2,3.4),(4.2,3.4),(6.6,8),(6.6,14),(-6.6,14),(-6.6,8)]),'krem')
    for x,y in((-6.2,14.6),(-2.2,17.4),(2.4,17.4),(6.4,14.6)): s.cz(s.el(x,y,2.7,3.2),'krem',0,1 if x!=2.4 else 1)
    s.cz(s.el(0,9.4,3.6,2.9),'roz',1,0)
    for x,y in((-6.2,14.6),(-2.2,17.2),(2.4,17.2),(6.4,14.6)): s.cz(s.el(x,y,1.2,1.5),'roz',1,0)
    s.t=None
def puklerz(s,sk):
    cx,cy=s.w/2,s.h/2;s.cz(s.el(cx,cy,15*sk,15*sk),'stal');m=s.cz(s.el(cx,cy,11.8*sk,11.8*sk),'skora')
    for x in(-6.6,-2.2,2.2,6.6): s.kres(m&s.pr(cx+x*sk-.5,0,1,199))
    for i in range(8): a=i*np.pi/4+np.pi/8;s.cz(s.el(cx+np.cos(a)*13.4*sk,cy+np.sin(a)*13.4*sk,1.1*sk,1.1*sk),'latarnia',1,0)
    s.cz(s.el(cx,cy,5.4*sk,5.4*sk),'stal');s.cz(s.el(cx,cy,3.4*sk,3.4*sk),'stalj',1,0);s.cz(s.el(cx-1*sk,cy-1.2*sk,1.2*sk,1.2*sk),'papier',1,0)
def lustro(s,a,b):
    cx,cy=s.w/2,s.h/2;s.cz(s.pol([(cx-3.4,cy+b-2),(cx+3.4,cy+b-2),(cx,cy+b+3)]),'zloto',1);s.cz(s.el(cx,cy,a,b),'zloto');s.cz(s.el(cx,cy,a-2.6,b-2.6),'zlotoc',1);m=s.cz(s.el(cx,cy,a-3.6,b-3.6),'zimnoj',1,0)
    s.cz(m&~prz(m,-3,-3),'wodaj',1,0)
    for x,g in((-9,4.6),(-1.4,2)): s.cz(m&s.pol([(cx+x-8,cy+b),(cx+x+8+b*.2,cy-b),(cx+x+8+b*.2+g,cy-b),(cx+x-8+g,cy+b)]),'papier',1,0)
    for x,y in((0,-b+.6),(0,b-.6),(-a+.6,0),(a-.6,0)): s.cz(s.el(cx+x,cy+y,2.7,2.7),'zloto',1);s.cz(s.el(cx+x,cy+y,1.2,1.2),'nieb',1,0)
def wieza(s,a,b):
    cx,cy=s.w/2,s.h/2;q=lambda d:[(cx-a+d,cy-b+4+d),(cx-a+5+d*.5,cy-b+d),(cx+a-5-d*.5,cy-b+d),(cx+a-d,cy-b+4+d),(cx+a-d,cy+b-4-d),(cx+a-5-d*.5,cy+b-d),(cx-a+5+d*.5,cy+b-d),(cx-a+d,cy+b-4-d)]
    s.cz(s.pol(q(0)),'latarnia');m=s.cz(s.pol(q(3.2)),'stal')
    for y in(-b*.62,b*.62-3): s.cz(m&s.pr(0,cy+y,199,3.4),'latarnia',1,0)
    s.cz(m&s.pr(cx-a+4.4,cy-b*.62+3.4,2,b*1.24-6.4),'stalj',1,0)
    for x in(-1,1):
        for y in(-b+4.4,-b*.33,b*.33,b-4.4): s.cz(s.el(cx+x*(a-1.7),cy+y,1.1,1.1),'stalj',1,0)
    lapa(s,cx,cy+.6,a*.62,'zloto')
def kolczasta(s,r):
    cx,cy=s.w/2,s.h/2
    for i in range(8):
        a=i*np.pi/4;c,z=np.cos(a),np.sin(a);d=r+(5.6 if i%2==0 else 5)
        s.cz(s.pol([(cx+c*d,cy+z*d),(cx+c*(r-2)-z*3,cy+z*(r-2)+c*3),(cx+c*(r-2)+z*3,cy+z*(r-2)-c*3)]),'stalj',1)
    o=lambda R_:s.pol([(cx+np.cos(i*np.pi/4+np.pi/8)*R_,cy+np.sin(i*np.pi/4+np.pi/8)*R_) for i in range(8)])
    s.cz(o(r),'latarnia');m=s.cz(o(r-3),'czerc')
    s.kres(m&(s.pr(cx-.5,0,1,199)|s.pr(0,cy-.5,199,1)))
    for i in range(4): a=i*np.pi/2+np.pi/4;s.cz(s.el(cx+np.cos(a)*r*.6,cy+np.sin(a)*r*.6,1.4,1.4),'stal',1,0)
    s.cz(s.el(cx,cy,r*.4,r*.4),'latarnia');s.cz(s.pol([(cx,cy-r*.42),(cx+r*.26,cy),(cx,cy+r*.42),(cx-r*.26,cy)]),'stalj',1);s.cz(s.pol([(cx,cy-r*.42),(cx+r*.26,cy),(cx,cy+r*.42)]),'stal',1,0)
KOL={'skora':('skora','skoraj','czer'),'piora':('kamizelka','papier','papier'),'osci':('krem','skoraj','papier'),'kolce':('czerc','stal','stalj'),'zwiad':('zielc','skoraj','zielj'),'runy':('fioletc','zloto','fioletj')}
def kolczan(s,kt,h,a=8.6,kat=10,sk=1.):
    # tuba lekko pochylona, h = wysokość tuby, nad nią lotki strzał
    tu,br,lo=KOL[kt];obrot(s,kat,sk);d=-h/2-5;g=d+h;fl=9.5 if h<40 else 17
    for i,(x,w) in enumerate(((-4.9,-1),(4.9,-1),(0,1.6))):
        x*=a/8.6;y=g+fl+w
        s.cz(linia(s,x,g-1,x,y-1,1.5),'stal' if kt=='kolce' else 'skoraj',1)
        if kt=='piora': # duże białe pióra
            s.cz(s.pol([(x-.6,g+1),(x-3.4,g+4),(x-3,y),(x+.4,y+4),(x+3,y),(x+3,g+4)]),'papier',1);s.cz(linia(s,x,g+1,x,y+1,1),'kamizelka',1,0)
        elif kt=='kolce': # stalowe groty z zadziorami
            s.cz(s.pol([(x,y+3),(x-3.4,y-4),(x-1.2,y-3),(x-2.6,y-7.4),(x,y-5.4),(x+2.6,y-7.4),(x+1.2,y-3),(x+3.4,y-4)]),'stalj',1);s.cz(s.pol([(x,y+3),(x,y-5.4),(x+1.2,y-3),(x+3.4,y-4)]),'stal',1,0)
        else:
            for q in(-1,1): s.cz(s.pol([(x+q*.5,y+2),(x+q*2.9,y+3),(x+q*2.9,y-fl*.5),(x+q*.5,y-fl*.68)]),lo if q<0 or kt!='skora' else 'papier',1)
            s.cz(s.pol([(x-.6,y+1.6),(x+.6,y+1.6),(x+.6,y-fl*.6),(x-.6,y-fl*.6)]),'papier' if kt in('skora','zwiad','runy') else 'skoraj',1,0)
    m=s.cz(s.pol([(-a,g),(a,g),(a*.78,d),(-a*.78,d)]),tu)
    s.cz(s.pol([(-a-1.4,g-3.6),(a+1.4,g-3.6),(a+1.4,g+1.4),(-a-1.4,g+1.4)]),br);s.cz(s.pol([(-a*.8-1,d-1.6),(a*.8+1,d-1.6),(a*.8+1,d+2.6),(-a*.8-1,d+2.6)]),br)
    c=(g+d)/2-.6
    if kt=='skora': 
        s.cz(m&s.pol([(-a,c+4.6),(a,c-2.4),(a,c+.8),(-a,c+7.8)]),'skoraj',1,1);s.cz(s.el(0,c+2.6,2.6,2.6),'zloto',1)
    elif kt=='piora':
        for v in(c+4,c-3.6): s.cz(m&s.pol([(-a,v),(0,v-3.4),(a,v),(a,v+2.2),(0,v-1.2),(-a,v+2.2)]),'papier',1,0)
    elif kt=='osci': # szkielet ryby
        L_=h*.34;s.cz(linia(s,0,c-L_,0,c+L_*.7,1.7),'tusz',1,0)
        for v in np.arange(c-L_*.55,c+L_*.5,3.4): s.cz(linia(s,-4.2,v-1.6,0,v,1.3)|linia(s,4.2,v-1.6,0,v,1.3),'tusz',1,0)
        s.cz(s.pol([(-3.6,c+L_*.62),(3.6,c+L_*.62),(0,c+L_+2.6)]),'tusz',1,0);s.cz(s.pol([(0,c-L_+2),(-4,c-L_-2.4),(4,c-L_-2.4)]),'tusz',1,0);s.cz(s.el(.9,c+L_*.86,.9,.9),'krem',1,0)
    elif kt=='kolce':
        for q in(-1,1):
            for v in((c+4,c-4) if h<40 else (c+14,c+4,c-6,c-16)): s.cz(s.pol([(q*a*.7,v+2.4),(q*(a+5),v+4.4),(q*(a+1.6),v-.4),(q*a*.7,v-2)]),'stalj',1)
        s.cz(m&s.pol([(-a,c+1.4),(a,c+1.4),(a,c-1.4),(-a,c-1.4)]),'latarnia',1,0)
    elif kt=='zwiad': # kieszonka i skrzydełko
        s.cz(s.pol([(-3.4,c-7),(5,c-7),(5,c+.4),(-3.4,c+.4)]),'skora');s.cz(s.pol([(-3.8,c-1.8),(5.4,c-1.8),(5.4,c+1.8),(-3.8,c+1.8)]),'skoraj',1);s.cz(s.el(.8,c-1.8,1.1,1.1),'zloto',1,0)
        for i,(kt_,dl) in enumerate(((196,8.6),(164,10.4),(130,10.4))):
            q=np.radians(kt_);ux,uy=np.cos(q),np.sin(q);F=lambda u,v:(-a*.35+ux*u-uy*v,c+6.6+uy*u+ux*v)
            s.cz(s.pol([F(0,-1.5),F(dl*.7,-2.),F(dl,0),F(dl*.7,2.),F(0,1.5)]),'papier',1);s.cz(s.pol([F(1,-.4),F(dl*.7,-.4),F(dl*.7,.4),F(1,.4)]),'stalj',1,0)
        s.cz(s.el(-a*.35,c+6.6,1.9,2.2),'zloto',1)
    else:
        w=(7.4 if h<40 else 15)
        for v,k,j in((c+w,'ogien','ogienj'),(c,'zimno','zimnoj'),(c-w,'blysk','blyskj')): r=3.1 if h<40 else 4.6;s.cz(s.pol([(0,v+r),(r,v),(0,v-r),(-r,v)]),k,1);s.cz(s.pol([(0,v+r*.5),(r*.5,v),(0,v-r*.5),(-r*.5,v)]),j,1,0)
    s.t=None
def fokus(s,ro,sk=1.,h=0):
    # rzeczy trzymane w drugiej łapie przy różdżce; h = o ile wyższe w wysokim polu
    obrot(s,0,sk)
    if ro=='kula':
        y=3+h
        s.cz(s.pol([(-3,-12-h),(3,-12-h),(3,y-9),(-3,y-9)]),'zlotoc')
        s.cz(s.pol([(-10,-17-h),(10,-17-h),(8,-12.4-h),(-8,-12.4-h)]),'zloto')
        if h: s.cz(s.el(0,-(h+12)/2+y/2-4,4.4,3.4),'zloto')
        s.cz(s.el(0,y+2,13.4,13.4),'fiolet');s.cz(s.el(1.6,y-.4,9.6,9),'fioletc',1,0);s.cz(s.el(-.4,y+2.4,8.8,8.6),'fiolet',1,0);s.cz(s.pol([(0,y+8),(1.4,y+3.6),(5.8,y+2.2),(1.4,y+.8),(0,y-3.6),(-1.4,y+.8),(-5.8,y+2.2),(-1.4,y+3.6)]),'papier',1,0);s.cz(s.el(-6.6,y+8.6,2.4,1.8),'papier',1,0)
        s.cz(s.pol([(-10.6,y-5),(-5,y-9.4),(5,y-9.4),(10.6,y-5),(7,y-13),(-7,y-13)]),'zloto')
    elif ro=='ksiega':
        b,H=13.5,16+h
        s.cz(s.pol([(-b+1,-H-2),(b+1.4,-H-2),(b+1.4,H-2.4),(-b+1,H-2.4)]),'krem');s.cz(s.pol([(-b,-H),(b,-H),(b,H),(-b,H)]),'nieb');s.cz(s.pol([(-b,-H),(-b+4,-H),(-b+4,H),(-b,H)]),'niebc',1,0);s.kres(s.pol([(-b+4,-H),(-b+4.9,-H),(-b+4.9,H),(-b+4,H)]))
        for x,y,c,e in((b,H,-1,-1),(b,-H,-1,1),(-b,H,1,-1),(-b,-H,1,1)): s.cz(s.pol([(x,y),(x+c*6.4,y),(x,y+e*6.4)]),'zloto',1)
        for v in((-H*.5,H*.5) if h else ()): s.cz(s.pol([(-b,v-1.4),(-b+4.6,v-1.4),(-b+4.6,v+1.4),(-b,v+1.4)]),'zloto',1)
        s.cz(s.pol([(2.4+np.sin(i*np.pi/5)*(7 if i%2==0 else 3),np.cos(i*np.pi/5)*(7 if i%2==0 else 3)) for i in range(10)]),'zloto');s.cz(s.el(2.4,0,1.5,1.5),'papier',1,0)
        s.cz(s.pol([(b-2,-2.4),(b+2.4,-2.4),(b+2.4,2.4),(b-2,2.4)]),'zloto',1)
    elif ro=='dzwonek':
        y=-h*.6
        s.cz(s.pol([(-2.6,y+4),(2.6,y+4),(2,18+h),(-2,18+h)]),'skora');s.cz(s.el(0,18+h,3.4,2.6),'zloto',1)
        for v in np.arange(y+11,14+h,4.4): s.cz(s.pol([(-2.6,v),(2.6,v+.8),(2.6,v+2),(-2.6,v+1.2)]),'skoraj',1,0)
        s.cz(s.el(0,y-16.4,3.4,3.2),'latarnia');k=1+h*.012
        l=[(-4,y+7),(-6.6,y+3),(-7.4*k,y-4),(-10*k,y-10),(-13.4,y-15)];s.cz(s.pol(l+[(-u,v) for u,v in l[::-1]]),'stalj');s.cz(s.pol([(3,y+7),(4,y+7),(6.6,y+3),(7.4*k,y-4),(10*k,y-10),(13.4,y-15),(7,y-15),(4.4,y-4)]),'stal',1,0);s.cz(s.pol([(-5,y+3),(-3.4,y+3),(-4.6,y-6),(-7.4,y-11),(-6.6,y-4)]),'papier',1,0)
        s.cz(s.pol([(-14,y-16.4),(14,y-16.4),(14,y-13),(-14,y-13)]),'stal')
        for q in(-1,1): s.cz(s.pol([(0,y+7.4),(q*8.6,y+12.4),(q*9.4,y+5),(q*1,y+5.4)]),'czer',1);s.cz(s.pol([(q*.6,y+6.4),(q*3.4,y+5),(q*6,y-3),(q*3.4,y-2)]),'czer',1)
        s.cz(s.el(0,y+7,2.4,2.4),'czerj',1)
    elif ro=='czaszka':
        y=3+h*.7
        s.cz(s.pol([(-2,-19-h),(2,-19-h),(1.8,y-4),(-1.8,y-4)]),'skora');s.cz(s.pol([(-2.8,-20-h),(2.8,-20-h),(2.8,-17-h),(-2.8,-17-h)]),'zlotoc',1)
        for v in np.arange(-13-h,y-12,4.4): s.cz(s.pol([(-2,v),(2,v+.8),(2,v+2),(-2,v+1.2)]),'skoraj',1,0)
        # czaszka ryby z boku, pysk w prawo, za okiem płetwa i kręgi
        for i,q in enumerate((9.4,6.2,2.8)): s.cz(s.pol([(-8,y+q-1.4),(-16.4,y+q+3.4-i*2.2),(-15.6,y+q-2.4-i*1.4),(-8,y+q-4)]),'krem',1)
        s.cz(s.pol([(-10,y+8),(-5,y+14),(3,y+14.4),(10,y+10.4),(16.4,y+4.6),(14.6,y+2),(8.4,y+2),(6.4,y-2),(12.4,y-3),(13,y-6),(3,y-8.4),(-6,y-6.4),(-10.4,y)]),'krem')
        for x in(9.6,12.2): s.cz(s.pol([(x-1.2,y+2.4),(x+1.2,y+2.4),(x,y-.2)]),'papier',1,0)
        s.cz(s.el(-1.4,y+6.6,4.2,4.2),'tusz',1,0);s.cz(s.el(-1,y+6.4,1.6,1.6),'zimno',1,0);s.kres(linia(s,-7,y+5,-5.4,y-4.6,1.1));s.cz(s.el(9.4,y+7.6,.9,.9),'tusz',1,0)
    elif ro=='latarnia':
        H=9+h
        t=np.linspace(np.pi,0,14);s.cz(s.pol([(np.cos(a)*6.4,H+6+np.sin(a)*7.4) for a in t]+[(np.cos(a)*4,H+6+np.sin(a)*5) for a in t[::-1]]),'zloto',1)
        s.cz(s.pol([(-9.4,-H-1),(9.4,-H-1),(9.4,H),(-9.4,H)]),'mrok');s.cz(s.pol([(-7.4,-H+1),(7.4,-H+1),(7.4,H-1),(-7.4,H-1)]),'zimnoc',1,0)
        f=H/9;s.cz(s.pol([(0,8.4*f),(3.4,3*f),(5.4,-2.4*f),(3.4,-7*f),(-3.4,-7*f),(-5.4,-2.4*f),(-3.6,2*f)]),'zimno',1,0);s.cz(s.pol([(.2,4.6*f),(3,-2.6*f),(1.8,-6*f),(-1.8,-6*f),(-3,-2.6*f)]),'zimnoj',1,0);s.cz(s.el(0,-3.8*f,1.3,1.8*f),'papier',1,0)
        for q in(-1,1): s.cz(s.pol([(q*7.4,-H),(q*10.4,-H),(q*10.4,H),(q*7.4,H)]),'latarnia',1)
        for v in((-H*.36,H*.36) if h else ()): s.cz(s.pol([(-9.4,v-.7),(9.4,v-.7),(9.4,v+.7),(-9.4,v+.7)]),'latarnia',1,0)
        s.cz(s.pol([(-12.4,H-.6),(12.4,H-.6),(6.4,H+6.4),(-6.4,H+6.4)]),'latarnia');s.cz(s.pol([(-12.4,-H-5),(12.4,-H-5),(11,-H),(-11,-H)]),'latarnia');s.cz(s.el(0,H+7,2,2),'zloto',1)
    else:
        H=13+h;b=9.6
        m=s.cz(s.pol([(-b,H),(b,H),(b*.86,H*.52),(1.8,1),(1.8,-1),(b*.86,-H*.52),(b,-H),(-b,-H),(-b*.86,-H*.52),(-1.8,-1),(-1.8,1),(-b*.86,H*.52)]),'zimnoj')
        w=s.pol([(-b*.72,H*.56),(b*.72,H*.56),(1,1.6),(1,-H*.6),(-1,-H*.6),(-1,1.6)])|s.pol([(0,-H*.34),(b*.74,-H*.74),(b*.84,-H),(-b*.84,-H),(-b*.74,-H*.74)]);s.cz(w&m,'zloto',1,0);s.cz(m&s.pol([(0,-H*.4),(b*.5,-H*.74),(b*.84,-H),(b*.2,-H)]),'zlotoc',1,0)
        s.cz(m&s.pol([(-b*.8,H*.95),(-b*.52,H*.95),(-b*.52,H*.6),(-b*.8,H*.6)]),'papier',1,0)
        for q in(-1,1): s.cz(s.pol([(q*(b+.6),-H),(q*(b+3),-H),(q*(b+3),H),(q*(b+.6),H)]),'zlotoc',1)
        for q in(-1,1): s.cz(s.pol([(-b-4,q*H-2.4),(b+4,q*H-2.4),(b+4,q*H+2.4),(-b-4,q*H+2.4)]),'zloto')
    s.t=None
def prze(f,s,dx,dy,*a): s.px,s.py=dx,dy;f(s,*a);s.px=s.py=0
# ---------- unikaty (Unikaty.luau, modele w UniModele.luau) ----------
def szpon(s,x0,y0,x1,y1,wyg,g,k,j=None,linia_=1,wy=.8):
    # wygięty kieł: gruby na g u nasady, ostry na końcu; j = jaśniejszy brzeg po stronie wygięcia
    t=np.linspace(0,1,16);d=np.hypot(x1-x0,y1-y0);nx,ny=-(y1-y0)/d,(x1-x0)/d;mx,my=(x0+x1)/2+nx*wyg*2,(y0+y1)/2+ny*wyg*2
    X=(1-t)**2*x0+2*t*(1-t)*mx+t*t*x1;Y=(1-t)**2*y0+2*t*(1-t)*my+t*t*y1;w=g/2*(1-t)**wy
    s.cz(s.pol(list(zip(X+nx*w,Y+ny*w))+list(zip(X-nx*w,Y-ny*w))[::-1]),k,0,linia_)
    if j: s.cz(s.pol(list(zip(X+nx*w,Y+ny*w))+list(zip(X+nx*w*.2,Y+ny*w*.2))[::-1]),j,1,0)
def gwia(s,cx,cy,r,k,kat=0,m=.46,n=5,**a): return s.cz(s.pol([(cx+np.sin(i*np.pi/n+kat)*r*(1 if i%2==0 else m),cy+np.cos(i*np.pi/n+kat)*r*(1 if i%2==0 else m)) for i in range(2*n)]),k,**a)
def osc(s,x0,y0,x1,y1,g=1.4,k='papier',r=3.4):
    # ość: kręgosłup, żebra, głowa na końcu 1
    d=np.hypot(x1-x0,y1-y0);ux,uy=(x1-x0)/d,(y1-y0)/d;F=lambda a,b:(x0+ux*a-uy*b,y0+uy*a+ux*b)
    s.cz(linia(s,*F(0,0),*F(d-3,0),g),k,1)
    for i in range(3): a=d*(.24+.19*i);s.cz(linia(s,*F(a,-r*(.8+.1*i)),*F(a,r*(.8+.1*i)),g),k,1)
    s.cz(s.pol([F(-1.4,-3),F(2,0),F(-1.4,3)]),k,1);m=s.cz(s.pol([F(d-4,-3.2),F(d-.6,-2.6),F(d+3,0),F(d-.6,2.6),F(d-4,3.2)]),k,1);s.cz(s.el(*F(d-1.4,.9),.9,.9),'tusz',1,0)
def x_pazur(s,kat,sk,ro=1.):
    obrot(s,kat,sk);s.cz(s.pol([(-2,-20),(2,-20),(2,-8),(-2,-8)]),'czarnyp',1);oplot(s,2,-18.6,-10,'czer');s.cz(s.el(0,-20.6,3,2.4),'stalj')
    for i in(-1,1,0): szpon(s,i*5.6*ro,-3,i*8.4*ro+3*ro,21.6-abs(i)*2.6,3*ro,5.6*ro,'stalj','papier')
    s.cz(s.el(0,-6.4,8.6*ro,4.6),'czarny')
    for i in(-1,1,0): s.cz(s.el(i*5.8*ro,-3-abs(i)*.8,3.3*ro,3.3),'czarny',0,1);s.cz(s.el(i*5.8*ro,-3-abs(i)*.8,1.6*ro,1.6),'roz',1,0)
    s.t=None
def x_kucharz(s,kat,sk,b=9.):
    obrot(s,kat,sk);s.cz(s.pol([(-2.2,-21),(2.2,-21),(2.2,-8),(-2.2,-8)]),'czerc',1);oplot(s,2.2,-19,-11,'zloto');s.cz(s.el(0,-21.4,3.2,2.4),'zlotoc')
    z=[(b,-8+i*4.6+d) if d in(0,4.6) else (b+3.6,-8+i*4.6+d) for i in range(6) for d in(0,2.3)]
    s.cz(s.pol([(3,-8)]+z+[(b,19.6),(3,19.6)]),'papier')
    s.cz(s.pol([(-5,-8),(b-1,-8),(b-1,19.6),(b-4,21.6),(-5,21.6)]),'asfaltc');s.cz(s.pol([(b-2.4,-8),(b-.4,-8),(b-.4,19.6),(b-2.4,20.6)]),'czerc',1,0);s.cz(s.pol([(-5,-8),(-2.6,-8),(-2.6,21.6),(-5,21.6)]),'latarnia',1,0)
    s.cz(s.el(1.8,8,4.2,4),'zloto',1);s.cz(s.el(2.6,7.6,1.6,2.8),'tusz',1,0);s.cz(s.pol([(-3,15),(7,9.6),(7.2,12),(-3,17.6)]),'tusz',1,0);s.cz(linia(s,-1.4,-3.4,4.6,-1.4,1.3),'tusz',1,0)
    s.cz(s.pol([(-3.4,-9.6),(3.4,-9.6),(3.4,-7),(-3.4,-7)]),'latarnia',1);s.t=None
def x_sardynka(s,kat,sk,b=12.6):
    obrot(s,kat,sk);s.cz(s.pol([(-1.8,-28),(1.8,-28),(1.8,10),(-1.8,10)]),'skora');s.cz(s.pol([(-2.8,-30),(2.8,-30),(2.8,-26.6),(-2.8,-26.6)]),'zloto',1);oplot(s,1.8,-25,-9,'niebj')
    # ogon sardynki, puszka, zwinięte wieczko
    s.cz(s.pol([(-b*.62,18),(-b*.1,18),(-b*.2,26),(-b*.02,32),(-b*.38,28.6),(-b*.78,32.4),(-b*.56,26)]),'szybaj');s.cz(s.pol([(-b*.62,18),(-b*.44,18),(-b*.42,25.6),(-b*.56,26)]),'kaluzaj',1,0)
    s.cz(s.pol([(-b,7),(b,7),(b,21),(-b,21)]),'stalj');s.cz(s.pol([(-b+.4,10),(b-.4,10),(b-.4,18),(-b+.4,18)]),'nieb',1)
    s.cz(s.el(-b*.1,14,b*.44,2.6),'papier',1,0);s.cz(s.pol([(b*.24,14),(b*.56,17),(b*.56,11)]),'papier',1,0);s.cz(s.el(-b*.34,14.5,.9,.9),'tusz',1,0)
    for v in(6,19.4): s.cz(s.pol([(-b-1.2,v),(b+1.2,v),(b+1.2,v+2.8),(-b-1.2,v+2.8)]),'zloto',1)
    s.cz(s.el(b*.7,23.4,3.2,3),'stal');s.cz(s.el(b*.7,23.4,1.2,1.1),'tusz',1,0);s.t=None
def x_kielz(s,kat,sk,b=13.):
    obrot(s,kat,sk)
    for v,d,w in((-2,7,5),(6,6.4,4.6),(13.4,5,3.8)): s.cz(s.pol([(b*.2,v-3),(b*.36+d*b/13,v+w),(b*.2,v+3)]),'zimnoj',1)
    szpon(s,0,-13,b*.24,29.6,b*.2,b,'zimno','zimnoj',1,.72);szpon(s,-b*.22,-10,b*.12,24,b*.18,b*.2,'papier',None,0)
    s.cz(s.pol([(-1.9,-26),(1.9,-26),(1.9,-13),(-1.9,-13)]),'niebc',1);oplot(s,1.9,-25,-15,'stalj');s.cz(s.pol([(-2.6,-26),(2.6,-26),(0,-31.4)]),'zimno',1)
    for q in(-1,1): s.cz(s.pol([(q*b*.36,-13),(q*b*.62,-13),(q*b*.6,-19)]),'zimno',1)
    m=s.el(0,-11.4,5,4)
    for q in(-1,1): m|=s.el(q*b*.32,-11.6,4,3.6)|s.el(q*b*.56,-11,3,3)
    s.cz(m,'papier');s.t=None
def x_luk(s,kat,sk,ro,ze):
    obrot(s,kat,sk,None if ze else s.w/2-3.8*sk);E=lambda t,r=1.:(-4.5+15.5*np.cos(t)*r,21*np.sin(t)*r);T=np.linspace(-1.42,1.42,40)
    x,h=-3.4,19.6
    if ro=='burza':
        if ze: strzala(s,-14,0,19,0,'blysk',2.,1.)
        P_=[(x+1.2,-h),(x-1.8,-11.6),(x+1.8,-9.6),(x-1.6,-1.4),(x+1.8,.6),(x-1.6,8.6),(x+1.8,10.6),(x+.6,h)]
        for a,b in zip(P_,P_[1:]): s.cz(linia(s,*a,*b,1.9),'blysk',1)
        s.cz(s.pol([E(t,1.06) for t in T]+[E(t,.84) for t in T[::-1]]),'szyba')
        for q in(-1,1):
            for t,r in((.34,3.6),(.66,4.4),(.98,3.6)): s.cz(s.el(*E(q*t,1.02 if ze else .96),r,r*.95),'szybaj' if r<4 else 'kaluzaj')
            c=E(q*1.42,.95);s.cz(s.pol([(c[0]+3,c[1]-q*3),(c[0]-1.6,c[1]+q*.4),(c[0]+.8,c[1]+q*.6),(c[0]-1.4,c[1]+q*4.4),(c[0]+4.4,c[1]-q*.2),(c[0]+1.8,c[1]-q*.4)]),'blysk',1)
        s.cz(s.pol([(8.6,-4),(12.8,-4),(12.8,4),(8.6,4)]),'niebc');s.cz(s.pol([(8.6,-.8),(12.8,.2),(12.8,1.6),(8.6,.6)]),'blysk',1,0)
    else:
        if ze: # igła zamiast strzały
            s.cz(s.pol([(-12,-1.5),(-6,-1.5),(14,-.8),(21,0),(14,.8),(-6,1.5),(-12,1.5)]),'stalj',1);s.cz(s.pol([(-10.4,-.6),(-6.6,-.6),(-6.6,.6),(-10.4,.6)]),'tusz',1,0)
        s.cz(linia(s,x,-h,x,h,1.5),'czer',1)
        W=[1.6+1.6*(1-abs(t)/1.42)+(1.4*max(0,1-abs(t-1.08)/.36)) for t in T];n=[(E(t),w) for t,w in zip(T,W)]
        s.cz(s.pol([(a+np.cos(t)*w/2,b+np.sin(t)*w/2) for ((a,b),w),t in zip(n,T)]+[(a-np.cos(t)*w/2,b-np.sin(t)*w/2) for ((a,b),w),t in list(zip(n,T))[::-1]]),'stalj')
        s.cz(linia(s,*E(.96),*E(1.2),1.1),'tusz',1,0)
        a,b=(7.6,14.4) if ze else (7.4,11.6) # w wysokim polu szpulka jest węższa, żeby się zmieściła
        s.cz(s.pol([(a,-4.4),(b,-4.4),(b,4.4),(a,4.4)]),'czer')
        for v in(-2.6,-.2,2.2): s.cz(s.pol([(a,v-.4),(b,v+.4),(b,v+1.2),(a,v+.4)]),'czerc',1,0)
        for v in(-6.6,4.4): s.cz(s.pol([(a-1.2,v),(b+.9,v),(b+.9,v+2.4),(a-1.2,v+2.4)]),'piasek',1)
        P_=[(14.4,-2),(17.6,-5),(15.4,-9),(18.4,-12.6)] if ze else [(4.6,-6.4),(3,-10),(5.4,-13),(4,-17)]
        for a,b in zip(P_,P_[1:]): s.cz(linia(s,*a,*b,1.2),'czer',1)
    s.t=None
def x_oko(s,kat,sk):
    obrot(s,kat,sk);s.cz(s.pol([(-1.9,-21),(1.9,-21),(1.7,4),(-1.7,4)]),'fioletc');s.cz(s.pol([(-2.8,-22.6),(2.8,-22.6),(2.8,-19.4),(-2.8,-19.4)]),'zloto',1);oplot(s,1.8,-15,-6,'zloto')
    y=12.4
    for i in range(-2,3): a=i*.42;s.cz(s.pol([(np.sin(a-.14)*8,y+np.cos(a-.14)*8),(np.sin(a)*13.4,y+np.cos(a)*12.8),(np.sin(a+.14)*8,y+np.cos(a+.14)*8)]),'tusz',1)
    s.cz(s.pol([(-4,1.6),(4,1.6),(2.6,5),(-2.6,5)]),'zloto',1);s.cz(s.el(0,y,9.6,9),'fioletc');s.cz(s.pol([(-8.6,y),(-4.6,y+5),(0,y+6.4),(4.6,y+5),(8.6,y),(4.6,y-5),(0,y-6.4),(-4.6,y-5)]),'papier',1);s.cz(s.el(0,y,4.6,4.8),'ziel',1,0);s.cz(s.el(0,y,1.5,4),'tusz',1,0);s.cz(s.el(-2,y+2.2,1.2,1.2),'papier',1,0);s.t=None
def x_spada(s,kat,sk,ro=1.):
    obrot(s,kat,sk)
    for x0,y0,x1,y1,g,k in((1,13,-15*ro,-3,5,'niebj'),(5,9,-6*ro,-9,3.2,'papier'),(-3,16,-15*ro,7,3,'papier')): s.cz(s.pol([(x0-g*.35,y0+g*.35),(x1,y1),(x0+g*.35,y0-g*.35)]),k,1)
    s.cz(s.pol([(-1.8,-22),(1.8,-22),(1.5,8),(-1.5,8)]),'mrok');s.cz(s.el(0,-22,2.6,2.2),'stalj',1)
    for i,v in enumerate((-17,-12,-7,-2)): s.cz(s.el(.6 if i%2 else -.6,v,.9,.9),'blyskj',1,0)
    gwia(s,3*ro,13,10.6,'zloto',.4);s.cz(s.el(3*ro,13,2.8,2.8),'papier',1,0);s.t=None
def x_pokrywa(s,r):
    cx,cy=s.w/2,s.h/2
    for k,q in(('latarnia',1.),('stal',.86),('stalj',.66),('stal',.46)): s.cz(s.el(cx,cy,r*q,r*q),k,0 if q>.9 or q==.66 else 1)
    s.cz(s.pol([(cx-r*.42,cy-1.8),(cx+r*.42,cy-1.8),(cx+r*.42,cy+1.8),(cx-r*.42,cy+1.8)]),'latarnia')
    for q in(-1,1): s.cz(s.el(cx+q*r*.42,cy,2.4,2.6),'latarnia',1)
    osc(s,cx+r*.1,cy+r*.86,cx+r*.86,cy-r*.52,1.5);s.kres(linia(s,cx-r*.7,cy-r*.3,cx-r*.44,cy-r*.52,1.2)|linia(s,cx-r*.44,cy-r*.52,cx-r*.5,cy-r*.2,1.2))
def x_drzemka(s,a,b):
    cx,cy=s.w/2,s.h/2;q=lambda x0,y0,x1,y1,c:[(x0+c,y0),(x1-c,y0),(x1,y0+c),(x1,y1-c),(x1-c,y1),(x0+c,y1),(x0,y1-c),(x0,y0+c)]
    m=s.cz(s.pol(q(cx-a,cy-b,cx+a,cy+b,3)),'papier')
    for i in range(-2,3): s.cz(m&s.pr(cx+i*a*.42-1,0,2.,199),'wodaj',1,0)
    s.cz(s.pol(q(cx-a+2.6,cy-b+3,cx+a-2.6,cy-b+3+min(b*.62,17),3.4)),'krem')
    for x in(-1,1):
        for y in(3.6,2.4+min(b*.62,17)): s.cz(s.el(cx+x*(a-3.2),cy-b+y,1.5,1.5),'czer',1,0)
    for x,y,r in((-3,0,3.),(2.6,-2.4,2.2)): Y=cy-b+3+min(b*.62,17)/2+y;s.kres(linia(s,cx+x-r,Y-r,cx+x+r,Y-r,1.3)|linia(s,cx+x+r,Y-r,cx+x-r,Y+r,1.3)|linia(s,cx+x-r,Y+r,cx+x+r,Y+r,1.3))
    y=cy-b*.06;s.cz(s.pol([(cx-a-1,y),(cx+a+1,y),(cx+a+1,cy+b-1),(cx+a-2,cy+b+1),(cx-a+2,cy+b+1),(cx-a-1,cy+b-1)]),'fioletc');s.cz(s.pr(cx-a-1.4,y-1,2*a+2.8,4.6),'fioletj',1)
    for i,Y in enumerate(np.arange(y+7.6,cy+b-2,5.4)):
        for x in((-.5,.5) if i%2 else (-.8,0,.8)): s.cz(s.el(cx+x*(a-2),Y,1.2,1.2),'fioletj',1,0)
def x_puszka(s,h,a=8.6,kat=10,sk=1.):
    obrot(s,kat,sk);d=-h/2-5;g=d+h;fl=9.5 if h<40 else 17
    s.cz(s.el(-a*.5,g+4.6,a*.9,a*.62),'stal');s.cz(s.el(-a*.5,g+4.6,a*.6,a*.38),'stalj',1,0)
    for x,w,k in((-4.4,-.6,'czer'),(4.8,-1,'nieb'),(1,2,'czer')):
        y=g+fl+w;x*=a/8.6;s.cz(linia(s,x,g-1,x,y-1,1.5),'skoraj',1)
        for q in(-1,1): s.cz(s.pol([(x+q*.5,y+2),(x+q*2.9,y+3),(x+q*2.9,y-fl*.5),(x+q*.5,y-fl*.68)]),k if q<0 else 'papier',1)
    m=s.cz(s.pol([(-a,g),(a,g),(a,d),(-a,d)])|s.el(0,d,a,2.4),'stalj');s.cz(s.el(0,g,a+1,3),'stal',1);s.cz(s.el(0,g,a-1.6,1.7),'mrok',1,0)
    s.cz(m&s.pol([(-a,g-5),(a,g-5),(a,d+2),(-a,d+2)]),'czer',1);c=(g-5+d+2)/2;w=min((g-5-d-2)*.3,5.4);s.cz(s.el(-1.2,c,4.4,w*.62),'papier',1,0);s.cz(s.pol([(2.4,c),(6,c+w*.7),(6,c-w*.7)]),'papier',1,0);s.cz(s.el(-3.2,c+.5,.9,.9),'tusz',1,0)
    if h>40:
        for v in(c+13,c-13): s.cz(m&s.pol([(-a,v-1),(a,v-1),(a,v+1),(-a,v+1)]),'papier',1,0)
    s.cz(s.pol([(-a-.8,d-1.4),(a+.8,d-1.4),(a+.8,d+1.4),(-a-.8,d+1.4)])|s.el(0,d-1.4,a+.6,2),'stal',1);s.t=None
def x_jez(s,h,a=8.,kat=10,sk=1.):
    obrot(s,kat,sk);d=-h/2-5;g=d+h;fl=10 if h<40 else 18
    K_=lambda x0,y0,x1,y1,w:(s.cz(s.pol([(x0-(y1-y0)/np.hypot(x1-x0,y1-y0)*w,y0+(x1-x0)/np.hypot(x1-x0,y1-y0)*w),(x1,y1),(x0+(y1-y0)/np.hypot(x1-x0,y1-y0)*w,y0-(x1-x0)/np.hypot(x1-x0,y1-y0)*w)]),'krem',1),s.cz(linia(s,x0+(x1-x0)*.62,y0+(y1-y0)*.62,x1,y1,1.3),'tusz',1,0))
    for x,y in((-4,g+fl-2),(4.4,g+fl-3),(0,g+fl+1)): K_(x*.8,g-2,x*1.2,y,1.7)
    n=4 if h<40 else 8
    for i in range(n):
        v=d+3+(h-8)*i/(n-1)
        for q in(-1,1): K_(q*a*.7,v-1,q*(a+6.4),v+5.6,1.9)
    m=s.cz(s.pol([(-a,g-2),(-a*.7,g+.6),(a*.7,g+.6),(a,g-2),(a*.9,d+2),(a*.5,d-1),(-a*.5,d-1),(-a*.9,d+2)]),'buryp')
    for i in range(n-1):
        v=d+2+(h-14)*i/(n-1)
        for x in((-3.4,3.4) if i%2 else (-.1,)): K_(x,v-1,x*1.1,v+5.8,1.5)
    for q in(-1,1): s.cz(s.el(q*5.4,g-.4,2.4,2.4),'bury',1);s.cz(s.el(q*5.4,g-.4,1,1),'roz',1,0)
    s.cz(s.el(0,g-6,6,5),'buryb');s.cz(s.el(0,g-7.6,2,1.5),'tusz',1,0)
    for q in(-1,1): s.cz(s.el(q*3,g-4.2,1.,1.4),'tusz',1,0)
    s.t=None
def x_slepie(s,sk=1.,h=0):
    obrot(s,0,sk);y=2+h
    s.cz(s.pol([(-9,-18-h),(9,-18-h),(7,-13.6-h),(-7,-13.6-h)]),'zloto');s.cz(s.pol([(-3,-14-h),(3,-14-h),(3,y-9),(-3,y-9)]),'zlotoc',1)
    if h: s.cz(s.el(0,-h/2-8,4.6,3.4),'zloto')
    for q in(-1,1): s.cz(s.pol([(q*3,y+9),(q*12.6,y+5),(q*11.4,y+17)]),'czarnyp');s.cz(s.pol([(q*6,y+10.4),(q*10.8,y+8.4),(q*10.4,y+14)]),'roz',1,0)
    s.cz(s.el(0,y,13.6,12.6),'czarnyp');s.cz(s.pol([(-11,y),(-6,y+6),(0,y+7.8),(6,y+6),(11,y),(6,y-6),(0,y-7.8),(-6,y-6)]),'blysk',1);s.cz(s.el(0,y-1,6,5.4),'zlotoc',1,0);s.cz(s.el(0,y+.4,5.6,5.4),'blysk',1,0);s.cz(s.pol([(0,y+7.4),(1.9,y),(0,y-7.4),(-1.9,y)]),'tusz',1,0);s.cz(s.el(-4.4,y+3.2,1.7,1.5),'papier',1,0)
    s.cz(s.pol([(-9,y-8.6),(-5,y-11),(5,y-11),(9,y-8.6),(6,y-14),(-6,y-14)]),'zloto',1);s.t=None
def x_kulaz(s,sk=1.,h=0):
    # szklana kula: nóżka, woda, brzeg; z góry wyskakuje duch rybki
    obrot(s,0,sk);y=-3+h*.6
    s.cz(s.pol([(-9,-19-h),(9,-19-h),(6.6,-14.6-h),(-6.6,-14.6-h)]),'zloto')
    if h: s.cz(s.pol([(-2.6,-15-h),(2.6,-15-h),(2.6,y-9),(-2.6,y-9)]),'zlotoc',1);s.cz(s.el(0,(-15-h+y-10)/2,4.6,3.4),'zloto')
    F=lambda x,v:(x*.86+v*.34+1,y+15+v*.94-x*.3)
    s.cz(s.pol([F(-2,-7),F(2,-7),F(1,-13),F(-1.4,-12)]),'oslona',1);s.cz(s.pol([F(0,9.6),F(4.6,5),F(5.4,0),F(2.6,-6),F(5.6,-11),F(0,-9),F(-5.6,-11),F(-2.6,-6),F(-5.4,0),F(-4.6,5)]),'oslonaj')
    for q in(-1,1): s.cz(s.pol([F(q*4.8,2.4),F(q*9,-1.6),F(q*4.4,-2.4)]),'oslona',1);s.cz(s.el(*F(q*2.4,4.6),1.3,1.5),'tusz',1,0)
    m=s.cz(s.el(0,y-3,13.4,10.6)&~s.pol([(-20,y+5),(20,y+5),(20,y+30),(-20,y+30)]),'zimnoj');s.cz(m&s.pol([(-20,y+1),(-6,y+2),(2,y+.6),(20,y+1.6),(20,y-30),(-20,y-30)]),'oslona',1,0);s.cz(m&s.pol([(-20,y-8),(20,y-8),(20,y-30),(-20,y-30)]),'oslonac',1,0)
    s.cz(s.el(-8.4,y-2,1.5,3.6),'papier',1,0)
    for a,b in((5,-3),(8,.4),(3,-6)): s.cz(s.el(a,y+b,1.1,1.1),'papier',1,0)
    s.cz(s.pol([(-10.6,y+3.6),(10.6,y+3.6),(10.6,y+6.6),(-10.6,y+6.6)]),'stalj',1);s.t=None
# hełmy
def x_korona(s):
    for x,y in((4,40),(39,38),(33,42),(9,43)): s.cz(s.el(x,y,1.3,1.1),'kartonc',1)
    for x,y in((8,12),(36,12),(22,5)): # grzanki
        s.cz(s.pol([(x-5,y+3),(x-6,y-1),(x-4,y-4.4),(x+4,y-4.4),(x+6,y-1),(x+5,y+3),(x+5,28),(x-5,28)]),'kartonc');s.cz(s.pol([(x-3,y+2.4),(x-3.8,y-.6),(x-2.4,y-2.4),(x+2.4,y-2.4),(x+3.8,y-.6),(x+3,y+2.4),(x+3,28),(x-3,28)]),'kartonj',1,0)
    for x in(15,29): s.cz(s.pol([(x-3.4,14),(x+3.4,14),(x+3.4,28),(x-3.4,28)]),'kartonj',1)
    s.cz(s.pol([(3,23),(41,23),(39,37),(5,37)]),'kartonj');s.cz(s.pol([(4.4,33),(39.6,33),(39,37),(5,37)]),'kartonc',1,0);s.cz(s.pr(3.6,24.6,36.8,2.6),'zloto',1,0)
    s.cz(s.el(22,29.4,3.4,3.2),'czer',1);s.cz(s.el(21,28.4,1.1,1.),'papier',1,0)
    for x in(10,34): s.cz(s.el(x,30,1.7,1.7),'nieb',1)
def x_pomysl(s):
    for x0,y0,x1,y1 in((22,1,22,-3),(9.6,7,6.6,4),(34.4,7,37.4,4),(6.4,16,2,16),(37.6,16,42,16)): s.cz(linia(s,x0,y0+1,x1,y1+1,2.4),'blysk',1)
    s.cz(s.el(22,14,10.6,10.4)|s.pol([(16,20),(28,20),(26.4,28),(17.6,28)]),'blyskj');s.cz(s.el(18,10,2.2,3),'papier',1,0)
    for a,b in(((18.6,25),(17.4,16)),((17.4,16),(20.4,18.4)),((20.4,18.4),(22,14.6)),((22,14.6),(23.6,18.4)),((23.6,18.4),(26.6,16)),((26.6,16),(25.4,25))): s.cz(linia(s,*a,*b,1.3),'blyskc',1,0)
    s.cz(s.pr(16.6,25,10.8,7),'stal');s.kres(s.pol([(16.6,27.6),(27.4,26.6),(27.4,27.6),(16.6,28.6)])|s.pol([(16.6,30),(27.4,29),(27.4,30),(16.6,31)]))
    s.cz(s.pol([(5,31),(39,31),(40,39),(4,39)]),'fioletc');s.cz(s.pr(19,32.6,6,5),'zloto',1);s.cz(s.pr(21,34,2,2.2),'tusz',1,0)
    for q in(-1,1): s.cz(s.el(22+q*18,36,3.4,5),'latarnia',1);s.cz(s.el(22+q*18,36,1.4,2.4),'zloto',1,0)
def x_akwarium(s):
    m=s.cz(s.el(22,20,18.4,17),'zimnoj');s.cz(m&s.pr(0,25,44,20),'oslona',1,0);s.cz(m&s.pol([(3,25),(12,23.4),(22,25.4),(32,23.4),(41,25),(41,27),(3,27)]),'oslonaj',1,0)
    s.cz(s.pol([(12,5),(17,3.4),(27,3.4),(32,5),(30,8),(14,8)]),'stalj',1);s.cz(s.el(9.6,15,1.9,5.4),'papier',1,0);s.cz(s.el(12.6,8.6,1.6,1.4),'papier',1,0)
    # w środku został tylko zamek z akwarium i bąbelki
    s.cz(s.pol([(14,34),(14,21),(17,21),(17,23),(19.6,23),(19.6,17),(22,14),(24.4,17),(24.4,23),(27,23),(27,21),(30,21),(30,34)]),'skalaj');s.cz(s.pol([(19,34),(19,29.4),(22,26.6),(25,29.4),(25,34)]),'tusz',1,0);s.cz(s.pr(21,18.4,2,2.8),'tusz',1,0)
    for x,y,r in((34.6,20,1.8),(35.4,14,1.3),(33.6,27,1.4),(30.4,12,1.1)): s.cz(s.el(x,y,r,r),'papier',1,0)
    s.cz(s.pol([(6,33),(38,33),(40,40.6),(4,40.6)]),'zloto');s.cz(s.pr(5,36,34,1.8),'zlotoc',1,0)
    for x in(9,22,35): s.cz(s.el(x,37,1.3,1.3),'papier',1,0)
# napierśniki
def x_plaszcz(s):
    for q in(-1,1): s.cz(s.pol([(22+q*9,7),(22+q*16,9),(22+q*20.4,28),(22+q*13.4,30),(22+q*9.6,18)]),'niebc');s.cz(s.pol([(22+q*20,24.6),(22+q*20.8,29.6),(22+q*13,31.4),(22+q*12.4,26.4)]),'krem',1)
    s.cz(s.pol([(12,6),(32,6),(33.4,24),(37.4,42),(6.6,42),(10.6,24)]),'niebc')
    L_=['czer','krem','ziel','zloto','fioletj','zielj','roz','stalj','zlotoc']
    for i,k in enumerate(L_):
        r,c=divmod(i,3);y=15.6+r*8.8;x=22+(c-1)*(7+r*1.7)+(1 if r%2 else -.6);m=s.cz(s.pol([(x-3.2,y-2.6),(x+3,y-3.2),(x+3.4,y+2.8),(x-2.8,y+3.2)]),k,1);s.kres(m&s.pr(x-.5,y-1.4,1,1)|m&s.pr(x-2,y+1,1,1)|m&s.pr(x+1.6,y+.6,1,1))
    m=s.el(22,7.4,6,5)
    for q in(-1,1): m|=s.el(22+q*7,6.6,4.6,4.4)|s.el(22+q*11,8.4,3.6,3.6)
    s.cz(m,'krem');s.cz(s.pol([(17.4,5),(26.6,5),(22,13)]),'tusz',1,0)
def x_kaktus(s):
    K_=lambda x0,y0,x1,y1:s.cz(linia(s,x0,y0,x1,y1,1.5),'papier',1)
    for q in(-1,1):
        for x,y,X,Y in((17,12,21,7.4),(18.4,17,22,15),(18,22.6,21.6,23.4),(11.6,30,16,29),(11.6,36,15.6,37)): K_(22+q*x,y,22+q*X,Y)
    for q in(-1,1): s.cz(s.pol([(22+q*8,6),(22+q*15,8),(22+q*19.6,16),(22+q*18.6,26),(22+q*12,26),(22+q*9,16)]),'ziel');s.cz(s.pol([(22+q*19,22.6),(22+q*18.8,27.4),(22+q*11.6,27.4),(22+q*11.4,22.6)]),'zielj',1)
    m=s.cz(s.pol([(12,6),(32,6),(34,18),(33,41),(11,41),(10,18)]),'ziel')
    for x in(15,22,29): s.cz(m&s.pr(x-1.3,6,2.6,32),'zielj',1,0)
    s.cz(s.pr(10.6,37,22.8,4.6),'zielc',1)
    for x in(13,18.4,25.4,30.6): s.kres(s.pr(x-.5,37,1,4.6))
    for x,y in((18.4,16),(25.8,19),(18.4,25),(25.8,29),(18,32.6),(12.6,21),(31.6,24)): s.cz(linia(s,x-1.7,y+1.5,x+1.7,y-1.5,1.2)|linia(s,x-1.7,y-1.5,x+1.7,y+1.5,1.2),'papier',1,0)
    s.cz(s.pol([(14,3),(30,3),(31,9),(13,9)]),'zielj');s.cz(s.el(22,5,5,2),'tusz',1,0)
    for i in range(5): s.cz(s.el(34+np.sin(i*1.257)*3.4,9+np.cos(i*1.257)*3.4,2.4,2.4),'roz',1,1 if i<3 else 0)
    s.cz(s.el(34,9,1.9,1.9),'zloto',1,0)
def x_szklo(s):
    for q in(-1,1):
        for x,y in((21,0),(18,-1),(13,1)): s.cz(s.pol([(22+q*(x-7),12),(22+q*x,y+1),(22+q*(x-2.4),14)]),'papier' if x!=18 else 'wodaj',1)
        s.cz(s.pol([(22+q*8,8),(22+q*15,9),(22+q*18.6,16),(22+q*17.6,25),(22+q*11.4,24),(22+q*9,16)]),'zimnoj')
    m=s.cz(s.pol([(13,8),(18,8),(22,13),(26,8),(31,8),(34,18),(32,26),(34,40),(10,40),(12,26),(10,18)]),'zimnoj')
    for x,g in((13,3.4),(19,1.6)): s.cz(m&s.pol([(x-4,41),(x+8,6),(x+8+g,6),(x-4+g,41)]),'papier',1,0)
    s.cz(m&s.pol([(30,8),(36,8),(36,41),(28,41)]),'wodaj',1,0)
    P_=[(27,13),(24,18),(27.6,21.6),(23,27),(25.4,31)]
    for a,b in zip(P_,P_[1:]): s.kres(m&linia(s,*a,*b,1.2))
    s.kres(m&(linia(s,27.6,21.6,31.6,23,1.)|linia(s,23,27,18.6,25.4,1.)))
    s.cz(s.pol([(12.6,31.4),(25.4,29.6),(26.2,36),(13.4,37.8)]),'czer',1);s.cz(s.pol([(15,33),(23.8,31.8),(24,33),(15.2,34.2)])|s.pol([(15.4,35.4),(21,34.6),(21.2,35.6),(15.6,36.4)]),'papier',1,0)
# spodnie
def x_uciekaja(s):
    for q in(-1,1): # biegną: nogawki w rozkroku
        for i in(2,1,0): s.cz(s.pol([(22+q*13,31+i*2),(22+q*(21.6-i),25+i*4.4),(22+q*(20-i*1.4),30.6+i*3.4),(22+q*13,36+i)]),'papier' if i!=1 else 'stalj',1)
        s.cz(s.pol([(22,9),(22+q*11.4,9),(22+q*17,36.6),(22+q*7.4,39.6),(22+q*.4,21)]),'kamizelka');s.cz(s.pol([(22+q*8.4,10),(22+q*11.6,10),(22+q*16.8,36),(22+q*13.6,37)]),'papier',1,0)
        s.cz(s.pol([(22+q*6.4,37.6),(22+q*17.2,34),(22+q*18.4,38),(22+q*7.6,41.8)]),'czer',1)
    s.cz(s.pr(10,4,24,6),'papier')
    for x in range(13,33,4): s.kres(s.pr(x,4,1,6))
    for a,b in(((21,9),(18.6,17)),((23,9),(25,15))): s.cz(linia(s,*a,*b,1.6),'czer',1)
def x_kanapa(s):
    for q in(-1,1):
        s.cz(s.pol([(22,12),(22+q*14,12),(22+q*16.4,37),(22+q*2,37),(22+q*.6,22)]),'kosz')
        for y in((18.6,27) if q<0 else ()): s.kres(linia(s,22+q*2.4,y+2,22+q*8.6,y,1.)|linia(s,22+q*8.6,y,22+q*15,y+2,1.));s.cz(s.el(22+q*8.6,y,1.8,1.8),'zloto',1)
        s.cz(s.pol([(22+q*1.4,34),(22+q*17.4,34),(22+q*18,41.4),(22+q*2,41.4)]),'obplotno')
    s.cz(s.pol([(5,5),(9,3),(35,3),(39,5),(39,12),(35,14),(9,14),(5,12)]),'obplotno');s.kres(s.pr(21.5,3,1,11))
    for x in(13.4,30.6): s.cz(s.el(x,8.4,1.7,1.7),'zloto',1)
    # w kieszeni popcorn
    for x,y in((31,19),(34.6,17),(38,19.4)): s.cz(s.el(x,y,2.6,2.4),'krem',1)
    s.cz(s.pol([(28.4,21),(40.6,21),(39,33),(30,33)]),'papier');s.cz(s.pol([(31,21),(33.4,21),(33.6,33),(31.8,33)])|s.pol([(35.8,21),(38.2,21),(37.2,33),(35.4,33)]),'czer',1,0)
def x_glodne(s):
    for q in(-1,1): s.cz(s.pol([(22,18),(22+q*13,16),(22+q*14.4,41),(22+q*3,41),(22+q*.6,28)]),'fioletc');s.cz(s.pol([(22+q*2.8,37),(22+q*14.2,37),(22+q*14.6,41.6),(22+q*3,41.6)]),'fiolet',1);s.cz(s.pol([(22+q*5,29),(22+q*10.6,28.4),(22+q*11,33.6),(22+q*5.4,34)]),'fiolet',1)
    s.cz(s.pol([(8,9),(36,9),(37,25),(7,25)]),'fioletc')
    for q in(-1,1): s.cz(s.el(22+q*6.6,6.6,4.8,4.8),'papier');s.cz(s.el(22+q*5.6,7.4,2,2.4),'tusz',1,0)
    m=s.cz(s.pol([(9,13),(35,13),(34,20),(28,24),(16,24),(10,20)]),'czerc',1)
    for x in range(10,35,5): s.cz(m&s.pol([(x,12),(x+4.6,12),(x+2.3,18)]),'papier',1,0)
    for x in range(13,30,5): s.cz(m&s.pol([(x,25),(x+4.6,25),(x+2.3,19.6)]),'papier',1,0)
    s.cz(s.pol([(24,20),(30,20),(30.6,28),(27.4,31),(24.4,28)]),'czerj',1)
# buty
def x_para(s,f):
    for ox,oy in((16,3),(2,7)): f(ox,oy)
def x_goracy(s):
    def f(ox,oy):
        for i,(x,h) in enumerate(((4,10),(8.4,14),(13,9))): s.cz(s.pol([(ox+x-3.4,oy+10),(ox+x-3,oy+5),(ox+x,oy+9-h),(ox+x+3,oy+5),(ox+x+3.4,oy+10)]),'ogien' if i!=1 else 'ogienj',1)
        s.cz(s.pol([(ox+3,oy+6),(ox+14,oy+6),(ox+14,oy+17),(ox+22,oy+20),(ox+25,oy+25),(ox+25,oy+30),(ox+3,oy+30)]),'ogienc');s.cz(s.pol([(ox+1.6,oy+6),(ox+15.4,oy+6),(ox+15.4,oy+10.4),(ox+1.6,oy+10.4)]),'ogien',1)
        s.cz(s.pol([(ox+2,oy+28.6),(ox+25.6,oy+28.6),(ox+25.6,oy+32.5),(ox+2,oy+32.5)]),'ogienj',1)
        P_=[(ox+5,oy+15),(ox+8,oy+19),(ox+6.4,oy+22),(ox+11,oy+26)]
        for a,b in zip(P_,P_[1:]): s.cz(linia(s,*a,*b,1.4),'ogienj',1,0)
        for x in(15.6,19,22.4): s.cz(s.el(ox+x,oy+26,1.2,1.6),'tusz',1,0)
    x_para(s,f)
def x_lyzwa(s):
    def f(ox,oy):
        s.cz(s.pol([(ox+1,oy+29.6),(ox+25,oy+29.6),(ox+28,oy+26.4),(ox+27.4,oy+32.4),(ox+1,oy+32.6)]),'stalj',1)
        for x in(6,19): s.cz(s.pr(ox+x,oy+25,3,5),'latarnia',1)
        s.cz(s.pol([(ox+3,oy+2),(ox+14,oy+2),(ox+14.6,oy+13),(ox+22,oy+16.6),(ox+25,oy+21),(ox+25,oy+25.6),(ox+3,oy+25.6)]),'papier');s.cz(s.pol([(ox+3,oy+22.6),(ox+25,oy+22.6),(ox+25,oy+25.8),(ox+3,oy+25.8)]),'niebc',1,0)
        for y in(7.6,11): s.cz(linia(s,ox+9.6,oy+y+1.4,ox+15,oy+y,1.5),'nieb',1,0)
        m=s.el(ox+3.6,oy+1.6,3,2.8)
        for x in(7.4,11,14): m|=s.el(ox+x,oy+1.2,3,2.8)
        s.cz(m,'zimno',0)
    x_para(s,f)
def x_skarpeta(s):
    def f(ox,oy):
        m=s.cz(s.pol([(ox+4,oy-1),(ox+14,oy-1),(ox+14,oy+17),(ox+22,oy+20),(ox+25,oy+25),(ox+25,oy+31),(ox+7,oy+31),(ox+4,oy+26)]),'papier')
        for y in(5,11.4): s.cz(m&s.pr(0,oy+y,44,3.4),'fioletc',1,0)
        s.cz(m&s.pol([(ox+3,oy+18),(ox+9,oy+19.4),(ox+10.6,oy+25),(ox+8,oy+32),(ox+3,oy+32)]),'czer',1,0);s.cz(m&s.pol([(ox+12.4,oy+15),(ox+15.6,oy+16.4),(ox+14,oy+32),(ox+11,oy+32)]),'fioletc',1,0);s.cz(m&s.pol([(ox+20,oy+16),(ox+27,oy+16),(ox+27,oy+33),(ox+19,oy+33)]),'czer',1,0)
        s.cz(s.pol([(ox+2.8,oy-2),(ox+15.2,oy-2),(ox+15.2,oy+2.6),(ox+2.8,oy+2.6)]),'czer',1)
        if ox==2: s.cz(s.el(ox+22.4,oy+24.8,2.7,2.9),'tusz',1,0);s.cz(s.el(ox+23,oy+25.2,1.9,2),'roz',1,0)
    x_para(s,f)
# rękawice
def x_bokser(s):
    for ox,oy,q in((31,2,1),(13,7,-1)):
        X=lambda x:ox+q*x
        s.cz(s.pol([(X(-5.4),oy+20),(X(5.4),oy+20),(X(6.4),oy+34),(X(-6.4),oy+34)]),'papier');s.cz(s.pr(min(X(-6),X(6)),oy+26,12,3),'zloto',1,0);s.cz(s.el(X(0),oy+11.4,11.4,11),'czer');s.cz(s.el(X(-7.6),oy+14,4.4,6),'czerc',0);s.cz(s.el(X(3.6),oy+5.4,2.6,1.8),'papier',1,0)
        s.kres(linia(s,X(-3),oy+20.4,X(6),oy+20.8,1.1))
def x_lepkie(s):
    for ox,oy,q in((30.5,3,1),(13.5,6,-1)):
        X=lambda x:ox+q*x
        s.cz(s.pol([(X(5),oy+13),(X(10),oy+9),(X(12.4),oy+11),(X(12),oy+16),(X(6),oy+23)]),'czarny')
        for x,y in((-6.6,2),(-2.6,0),(1.4,0),(5,2.4)): s.cz(s.pol([(X(x-1.8),oy+y+3),(X(x+1.8),oy+y+3),(X(x+1.8),oy+14),(X(x-1.8),oy+14)]),'czarny',1);s.cz(s.el(X(x),oy+y+2.2,1.9,2.4),'roz',1)
        s.cz(s.pol([(X(-8.4),oy+9),(X(6.8),oy+9),(X(6.4),oy+22),(X(-8),oy+22)]),'czarny')
        m=s.cz(s.pol([(X(-7.6),oy+21),(X(6),oy+21),(X(7.4),oy+34),(X(-9.4),oy+34)]),'papier')
        for y in(21,26.6,32): s.cz(m&s.pr(0,oy+y,44,2.8),'czarnyp',1,0)
        s.cz(s.el(X(-1),oy+13.6,5,5),'zloto');s.cz(s.el(X(-1),oy+13.6,2.9,2.9),'zlotoc',1,0);s.cz(s.pr(X(-1)-.8,oy+11.6,1.6,4),'zloto',1,0)
def x_kuchenne(s):
    for ox,oy,q in((28.6,1,-1),(15.4,6,1)): # kciuki na zewnątrz
        X=lambda x:ox+q*x
        s.cz(s.pol([(X(-5),oy+22),(X(-12),oy+15),(X(-12.4),oy+10),(X(-9),oy+8.6),(X(-4),oy+14)]),'zielc')
        m=s.cz(s.pol([(X(-7),oy+6),(X(-3),oy),(X(5),oy),(X(9),oy+6),(X(8.4),oy+27),(X(-7),oy+27)]),'zielc')
        for a in range(-60,60,7): s.cz(m&(s.pol([(a,0),(a+1.4,0),(a+45.4,44),(a+44,44)])|s.pol([(a+44,0),(a+45.4,0),(a+1.4,44),(a,44)])),'zielj',1,0)
        s.cz(m&s.el(X(1),oy-1,7.6,5.4),'tusz',1,0);s.cz(m&s.el(X(1),oy-2,5.6,4.4),'czerc',1,0)
        s.cz(s.pol([(X(-8.4),oy+26),(X(9.6),oy+26),(X(9.8),oy+34),(X(-8.6),oy+34)]),'krem');s.cz(s.pr(min(X(-6),X(7)),oy+29,13,1.6),'czer',1,0)
    plomien(s,7,9,5.4)
# amulety i pierścienie
def x_lanc(s,k='zloto',j='zlotoc',y=11):
    m=s.el(22,y,13.6,10.4)&~s.el(22,y,11,7.8)&(s.y<y+9);s.cz(m,k,1);s.cz(m&((s.x+s.y)%5<2),j,1,0)
def x_dzwon(s):
    x_lanc(s);s.cz(s.el(22,20.4,3.4,3),'zloto',1);s.cz(s.el(22,39.4,3.4,2.8),'zlotoc',1);l=[(-3,21),(-7,24),(-8,31),(-12.4,36.6),(-12.4,39)]
    s.cz(s.pol([(22+x,y) for x,y in l]+[(22-x,y) for x,y in l[::-1]]),'niebj');s.cz(s.pol([(9.6,35.6),(34.4,35.6),(34.4,39),(9.6,39)]),'niebc',1);s.cz(s.pol([(24.4,23),(18,31),(21.4,31),(19.6,36),(26.6,28.6),(23,28.6),(26,23.4)]),'blysk',1)
    for q in(-1,1): s.cz(s.pol([(22+q*13,24),(22+q*17.6,27.4),(22+q*15.6,28),(22+q*20,33),(22+q*14.4,29.6),(22+q*16,28.6)]),'blysk',1)
def x_serce(s):
    x_lanc(s,'czer','czerc');P_=[(30,37),(35,41),(40,39),(41,34)]
    for a,b in zip(P_,P_[1:]): s.cz(linia(s,*a,*b,2.2),'czer',1)
    m=s.cz(s.el(15.6,25,8,7.4)|s.el(28.4,25,8,7.4)|s.pol([(8.4,28),(35.6,28),(22,42)]),'czer')
    for i in range(5): s.cz(m&linia(s,6+i*6,18,14+i*6,42,1.2),'czerj',1,0)
    e=m&s.pol([(22,17),(44,17),(44,30),(30,34)]);s.cz(e,'czer',1,0)
    for i in range(4): s.cz(e&linia(s,20,24+i*4.4,40,16+i*4.4,1.2),'czerc',1,0)
    s.cz(s.el(13.4,22.6,2,1.6),'papier',1,0)
def x_kiel(s):
    x_lanc(s,'stal','latarnia');szpon(s,20.6,23,27,42.4,-3,11.4,'krem','papier',1,.7);s.cz(s.pol([(12.6,19),(30,19),(28.6,26),(14,26)]),'stal');s.cz(s.el(21.4,22.6,3,2.8),'czer',1);s.cz(s.el(20.6,21.8,1,.9),'papier',1,0);s.cz(s.el(27,40,2.2,2.6)|s.pol([(27,34.6),(28.6,39),(25.4,39)]),'czer',1)
def x_obr(s,k,cx=22,cy=29,r=12.6): return s.cz(s.el(cx,cy,r,r*.95)&~s.el(cx,cy,r*.58,r*.56),k)
def x_kot(s):
    x_obr(s,'czarnyp')
    for q in(-1,1): s.cz(s.pol([(22+q*2.4,6),(22+q*10.6,.6),(22+q*10.8,12)]),'czarnyp');s.cz(s.pol([(22+q*6,5.6),(22+q*9.4,3.4),(22+q*9.4,8)]),'roz',1,0)
    s.cz(s.el(22,12.6,11,9),'czarnyp')
    for q in(-1,1): s.cz(s.el(22+q*4.8,12,3,3.4),'blysk',1);s.cz(s.el(22+q*4.8,12,1,2.8),'tusz',1,0)
    s.cz(s.pol([(20.4,16),(23.6,16),(22,18)]),'roz',1,0)
def x_dwa(s):
    a=x_obr(s,'stal',15,27,12);b=x_obr(s,'niebj',29.4,29.4,12);m=s.el(24,18,5,5)&a;s.cz(a&s.pr(20,30,10,14),'stal',0,1)
    for x,y in((15,11),(29.4,13.4)): s.cz(s.pol([(x-4,y-6),(x+4,y-6),(x+7,y-1.6),(x,y+6.4),(x-7,y-1.6)]),'fiolet');s.cz(s.pol([(x-2.6,y-4.8),(x+2.6,y-4.8),(x+1,y-1.4),(x-3,y-1.4)]),'fioletj',1,0)
def x_zab(s):
    x_obr(s,'zlotoc',22,31,11.6);s.cz(s.pol([(12,21),(32,21),(30,26),(14,26)]),'zloto')
    s.cz(s.pol([(10,5),(14,2),(19,3.4),(22,5),(25,3.4),(30,2),(34,5),(34.6,12),(32,18),(30.6,24),(26.6,24),(24.4,18.6),(19.6,18.6),(17.4,24),(13.4,24),(12,18),(9.4,12)]),'papier')
    s.cz(s.pol([(28,3),(33.6,5),(34.2,12),(31.6,18),(30.2,23.4),(28,23.4),(30,12)]),'pazur',1,0);P_=[(16,3),(18,8),(15.6,10.6),(17.4,14)]
    for a,b in zip(P_,P_[1:]): s.kres(linia(s,*a,*b,1.2))
def x_humor(s):
    x_obr(s,'stalj');s.cz(s.el(22,13,14,10.6),'stal');m=s.el(22,13,11.4,8.2);k=np.arctan2(s.y-13,s.x-22)+np.hypot(s.x-22,(s.y-13)*1.3)*.16
    s.cz(m,'ogien',1)
    for i,c in enumerate(('ogien','blysk','zimno')): s.cz(m&(((k+np.pi)/(2*np.pi/3)).astype(int)%3==i),c,1,0)
    s.cz(s.el(17.6,9.4,2.8,1.8),'papier',1,0)
def ub(f): return (f,None) # ubrania i biżuteria mają tylko małą ikonę
# nazwa -> (rysunek małej ikony, rysunek wysokiej); te same nazwy co w Rzeczy.luau
BAZY={
    'mieczm':(lambda s:maczeta(s,45,1.06),lambda s:maczeta(s,0,2.2)),'mieczk':(lambda s:prze(szabla,s,-1.4,.6,33,1.04),lambda s:szabla(s,0,2.16)),'mieczg':(lambda s:gladius(s,45,1.06),lambda s:gladius(s,0,2.1)),
    'dlugih':(lambda s:mlotw(s,45,.84),lambda s:mlotw(s,0,1.9,10.2)),'dlugic':(lambda s:claymore(s,45,.92),lambda s:claymore(s,0,1.72,8.2)),'dlugit':(lambda s:prze(topor,s,-1.6,1.4,45,.82,11.4),lambda s:prze(topor,s,-3.6,0,0,1.82,10.4)),
    'lukh':(lambda s:lukc(s,45,.92,True),lambda s:lukc(s,0,2.4,False)),'luks':(lambda s:kusza(s,45,.84),lambda s:kusza(s,0,1.9,10.4,3.4)),'luka':(lambda s:dzialko(s,52,.98),lambda s:dzialko_g(s,1.98)),
    **{'rozdzka'+q:((lambda s,k=k,z=z:kostur(s,45,z,k)),(lambda s,k=k:kostur(s,0,2.02,k))) for q,k,z in(('','drewno',.94),('g','klejnot',.92),('e','blysk',.86),('f','ogien',.9),('z','zimno',.92))},
    'rozdzkap':(lambda s:prze(kocialapa,s,-1,1.6,40,.96),lambda s:kocialapa(s,0,2.06)),
    'tarczadm':(lambda s:puklerz(s,1.16),lambda s:puklerz(s,1.28)),'tarczads':(lambda s:lustro(s,14,18.4),lambda s:lustro(s,18,29)),'tarczazw':(lambda s:wieza(s,14.6,20),lambda s:wieza(s,19.4,46)),'tarczazk':(lambda s:kolczasta(s,14.6),lambda s:kolczasta(s,15)),
    **{'kolczan'+q:((lambda s,k=k:prze(kolczan,s,0,.8,k,24,8.6,10,.95)),(lambda s,k=k:kolczan(s,k,66,11,0,1.1))) for q,k in(('','skora'),('f','piora'),('o','osci'),('k','kolce'),('z','zwiad'),('r','runy'))},
    **{'fokus'+q:((lambda s,k=k,z=z:fokus(s,k,z)),(lambda s,k=k,z=z,h=h,w=w:fokus(s,k,w,h))) for q,k,z,w,h in(('','kula',1.,1.36,13),('k','ksiega',1.08,1.3,6),('d','dzwonek',.95,1.36,14),('c','czaszka',1.,1.22,16),('l','latarnia',.96,1.46,12),('h','klepsydra',1.12,1.4,14))},
    # unikaty
    'xmiecz1':(lambda s:prze(x_pazur,s,-1.6,1.4,45,1.),lambda s:prze(x_pazur,s,-2.6,0,0,2.1,.82)),'xmiecz2':(lambda s:prze(x_kucharz,s,-1.4,1.2,45,.98),lambda s:prze(x_kucharz,s,-4.6,0,0,2.1,6.6)),
    'xdlugi1':(lambda s:prze(x_sardynka,s,-1,.6,45,.8),lambda s:x_sardynka(s,0,1.86,10)),'xdlugi2':(lambda s:prze(x_kielz,s,-.6,0,45,.86),lambda s:prze(x_kielz,s,-1.4,0,0,1.9,13)),
    'xluk1':(lambda s:x_luk(s,-45,.94,'burza',True),lambda s:x_luk(s,0,2.3,'burza',False)),'xluk2':(lambda s:x_luk(s,-45,.94,'igla',True),lambda s:x_luk(s,0,2.3,'igla',False)),
    'xrozdzka1':(lambda s:prze(x_oko,s,-1,1.4,42,.96),lambda s:x_oko(s,0,1.96)),'xrozdzka2':(lambda s:prze(x_spada,s,.4,1,40,.96),lambda s:x_spada(s,0,1.9,.62)),
    'xtarcza1':(lambda s:x_pokrywa(s,18.6),lambda s:x_pokrywa(s,19.4)),'xtarcza2':(lambda s:x_drzemka(s,14.6,18.6),lambda s:x_drzemka(s,18,44)),
    'xkolczan1':(lambda s:prze(x_puszka,s,0,1.4,24,8.6,10,.95),lambda s:x_puszka(s,66,11,0,1.1)),'xkolczan2':(lambda s:prze(x_jez,s,0,1.2,25,7.6,10,.92),lambda s:x_jez(s,66,9.4,0,1.1)),
    'xfokus1':(lambda s:x_slepie(s,1.04),lambda s:x_slepie(s,1.4,15)),'xfokus2':(lambda s:prze(x_kulaz,s,0,1.6,.98),lambda s:x_kulaz(s,1.36,14)),
    **{i:ub(f) for i,f in dict(xhelm1=x_korona,xhelm2=x_pomysl,xhelm3=x_akwarium,xzbroja1=x_plaszcz,xzbroja2=x_kaktus,xzbroja3=x_szklo,xspodnie1=x_uciekaja,xspodnie2=x_kanapa,xspodnie3=x_glodne,xbuty1=x_goracy,xbuty2=x_lyzwa,xbuty3=x_skarpeta,
        xrece1=x_bokser,xrece2=x_lepkie,xrece3=x_kuchenne,xamulet1=x_dzwon,xamulet2=x_serce,xamulet3=x_kiel,xpier1=x_kot,xpier2=x_dwa,xpier3=x_zab,xpier4=x_humor).items()},
}
# ---------- runy: kocie zawieszki na sznurku (Runy.luau), stopień widać po liczbie koralików u góry ----------
def r_sznur(s,t):
    for q in(-1,1): s.cz(linia(s,22+q*9,3,22,13,1.8),'zlotoc',1)
    for i in range(t): s.cz(s.el(22+(i-(t-1)/2)*6.4,5,2.7,2.7),('niebj','fioletj','zloto')[t-1],1)
def r_pazur(s):
    for x,g in((12,0),(22,3),(32,0)): s.cz(s.pol([(x-4,15+g),(x+4,15+g),(x+3.4,25+g),(x-3,39+g),(x-3.6,27+g)]),'pazur')
    s.cz(s.pr(7,12,30,7),'czer');s.cz(s.el(22,15.4,2.4,2.4),'zloto',1)
def r_klaczek(s):
    P=[(22+(15 if i%2 else 9.4)*np.cos(i*np.pi/9),27+(14.4 if i%2 else 9.4)*np.sin(i*np.pi/9)) for i in range(18)]
    s.cz(s.pol(P),'blysk');s.cz(s.pol([(24,17),(16,28),(21.4,28),(18,37),(28.6,25),(22.6,25),(27,17)]),'papier',1)
    for x,y in((6,18),(38,19),(7,37)): s.cz(s.el(x,y,1.6,1.6),'blyskj',1)
def r_zar(s):
    s.cz(s.pol([(22,9),(30,19),(36,27),(33,37),(22,41),(11,37),(8,28),(14,22),(15,16)]),'ogien')
    s.cz(s.pol([(22,20),(28,29),(26,36),(22,38),(17,36),(15.6,30)]),'ogienj',1,0);s.cz(s.pol([(22,28),(24.6,33),(22,36.4),(19.4,33)]),'blyskj',1,0)
def r_ryba(s):
    s.cz(s.pol([(28,27),(41,17),(38.4,27),(41,37)]),'zimno');s.cz(s.el(19,27,14.6,9.4),'zimnoj');s.cz(s.el(10.6,24.6,2,2),'tusz',1,0)
    for x in(18,23,28): s.kres(linia(s,x,21,x+2,27,1.1));s.kres(linia(s,x+2,27,x,33,1.1))
    s.cz(s.pol([(13,18.4),(21,12.6),(25,18.6)]),'zimno',1)
    for x in(12,19,26): s.cz(s.pol([(x-1.8,35),(x+1.8,35),(x,41)]),'papier',1)
def r_wasy(s):
    for q in(-1,1):
        for y0,y1 in((25,18),(28,28),(31,38)): s.cz(linia(s,22+q*6,y0,22+q*19,y1,1.9),'papier',1)
    s.cz(s.el(17.6,31,5.8,5),'papier');s.cz(s.el(26.4,31,5.8,5),'papier');s.cz(s.pol([(16,20),(28,20),(22,28.4)]),'roz')
def r_dzwonek(s):
    s.cz(s.el(22,36.6,3.4,3.4),'zlotoc',1);s.cz(s.el(22,23,12,12)&(s.y<26)|s.pol([(10,23),(34,23),(37,34),(7,34)]),'zloto');s.cz(s.pr(6,32,32,4),'zlotoc',1);s.cz(s.pol([(14,18),(17,15),(17,28),(13.6,28)]),'blyskj',1,0)
def r_tunczyk(s):
    s.cz(s.el(22,36,16,5.4)|s.pr(6,21,32,15),'nieb');s.cz(s.el(22,20,16,5.4),'stalj',1);s.cz(s.el(22,20,11.6,3.2),'stal',1,0)
    s.cz(s.el(20,31.4,7,4),'czerj',1);s.cz(s.pol([(26,31.4),(32,27.4),(32,35.4)]),'czerj',1);s.cz(s.el(16.4,30.6,1,1),'tusz',1,0)
def r_wieczko(s):
    s.cz(s.el(22,27,15.4,14),'stal');s.cz(s.el(22,27,11.6,10.4),'stalj',1);s.cz(s.el(22,27,8,7),'stal',1,0)
    s.cz(s.el(22,23,4.6,5.4)&~s.el(22,22,2,2.6),'zloto',1);s.cz(s.el(22,28.4,1.8,1.8),'zlotoc',1,0)
def r_poduszka(s):
    for x,y in((7,16),(37,16),(7,38),(37,38)): s.cz(s.el(x,y,3.4,3.4),'zloto',1)
    s.cz(s.pol([(7,16),(22,19),(37,16),(34.6,27),(37,38),(22,35.4),(7,38),(9.4,27)]),'fioletj');s.cz(s.el(22,30,4.6,3.6),'fiolet',1)
    for x,y in((15.6,25.6),(20,22.4),(25,22.4),(29,25.6)): s.cz(s.el(x,y,1.9,2.2),'fiolet',1,0)
def r_mleko(s):
    s.cz(s.pol([(16,15),(28,15),(28,20),(34,26),(34,41),(10,41),(10,26),(16,20)]),'papier');s.cz(s.pr(14.4,11,15.2,5),'niebj',1);s.cz(s.pr(10,28,24,9),'niebj',1,0)
    s.cz(s.el(22,33.6,3,2.4),'papier',1,0)
    for x,y in((18,31.4),(22,29.8),(26,31.4)): s.cz(s.el(x,y,1.3,1.4),'papier',1,0)
def r_pioro(s):
    s.cz(s.pol([(31,10),(37,17),(35,27),(26,36),(16,38),(13,33),(16,23),(23,14)]),'ziel');s.cz(s.pol([(31,10),(37,17),(35,27),(26,36),(16,38)]),'zielj',1,0)
    s.cz(linia(s,31,12,8,42,1.9),'papier',1)
    for a,b,c,d in((24,21,17,22),(20,27,14,29),(27,17,35,20),(22,25,31,29)): s.kres(linia(s,a,b,c,d,1))
def r_futro(s):
    # miękki pompon z futra: kępki dookoła i jasny brzuszek
    m=np.zeros((s.h,s.w),bool)
    for i in range(9): m|=s.el(22+10.4*np.cos(i*2*np.pi/9-.3),27.4+8.8*np.sin(i*2*np.pi/9-.3),5.4,5.2)
    s.cz(m|s.el(22,27.4,11,10),'bury');s.cz(s.el(22,29,8.4,6.8),'buryb',1)
    for x,y in((13,20),(20,17),(28,18),(33,25),(17,27),(23,30),(27,26)): s.kres(linia(s,x,y,x+1.6,y+2.6,1));s.kres(linia(s,x+1.6,y+2.6,x+3.4,y+.4,1))
def r_otwieracz(s):
    for q in(-1,1): s.cz(s.pol([(22+q*2,20),(22+q*6.4,21),(22+q*10.6,41),(22+q*4.8,41)]),'czer')
    s.cz(s.pol([(13,9),(31,9),(33,17),(28,22),(16,22),(11,17)]),'stalj');s.cz(s.el(22,15.4,5.6,5.6),'stal',1);s.cz(s.el(22,15.4,1.8,1.8),'tusz',1,0)
    for i in range(8): s.kres(linia(s,22+3.6*np.cos(i*np.pi/4),15.4+3.6*np.sin(i*np.pi/4),22+5.4*np.cos(i*np.pi/4),15.4+5.4*np.sin(i*np.pi/4),1))
    s.cz(s.pol([(17,3),(27,3),(25,8),(19,8)]),'zloto')
RUNY=dict(rpaz=r_pazur,rskr=r_klaczek,rzar=r_zar,rlod=r_ryba,rwas=r_wasy,rdzw=r_dzwonek,rtun=r_tunczyk,rpok=r_wieczko,rpod=r_poduszka,rmle=r_mleko,rpio=r_pioro,rfut=r_futro)
def runa(s,f,t): f(s);r_sznur(s,t)
for k,f in RUNY.items():
    for t in(1,2,3): BAZY[f'{k}{t}']=(lambda s,f=f,t=t:runa(s,f,t),None)
BAZY['otw']=(r_otwieracz,None)
def baza(id,duza=False):
    i=I(44,134) if duza else I();BAZY[id][duza](i);return i.gotowe()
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
# cechy, celność i szczyty drzewka z wadą
def zn_str(s): # hantel
    s.cz(s.pr(5,10.4,14,3.2),'stalj');
    for x,h in((1.4,9),(19.2,9),(4.6,14),(16,14)): s.cz(s.pr(x,12-h/2,3.4,h),'czer')
def zn_dex(s): # kocia łapka ze śladem pędu
    lapa(s,14,12.4,9.4,'zielj')
    for y,x in((7,1.2),(12.4,.6),(17.8,1.8)): s.cz(linia(s,x,y,x+4.6,y,1.9),'ziel',1)
def zn_int(s): # żarówka
    s.cz(s.el(12,9.4,8,8)|s.pr(8.4,13,7.2,4.6),'blyskj');s.cz(s.el(9,6.8,2.2,1.8),'papier',1,0);s.cz(linia(s,10,17,10,11.4,1.3),'zlotoc',1,0);s.cz(linia(s,14,17,14,11.4,1.3),'zlotoc',1,0);s.cz(linia(s,10,11.4,14,11.4,1.3),'zlotoc',1,0)
    s.cz(s.pr(8.4,17.6,7.2,4.6),'stal');s.kres(s.pr(8.4,19.4,7.2,.9))
def zn_celn(s): # tarcza ze strzałą w środku
    for r,k in((9.4,'czer'),(6.4,'papier'),(3.4,'czer')): s.cz(s.el(10.6,13.4,r,r),k,int(r<9))
    strzala(s,22.6,1.4,11,13,'zloto',2.2,.7)
def zn_umysl(s): zn_int(s);[s.cz(linia(s,*l,2.2),'zloto',1) for l in((.8,4,3.4,5.6),(23.2,4,20.6,5.6),(.4,11.6,3,11.2),(23.6,11.6,21,11.2))]
def zn_taniecl(s): lapa(s,8,16.4,6.6,'zielj');lapa(s,16.4,7.6,6.6,'papier')
def zn_silacz(s): zn_str(s);gw(s,12,12,7.4,'zloto')
def zn_duch(s): # kotek duch
    s.cz(s.pol([(4,21.6),(4,6),(5.4,1.4),(9.4,4.4),(14.6,4.4),(18.6,1.4),(20,6),(20,21.6),(17,18.6),(14.6,21.8),(12,18.6),(9.4,21.8),(7,18.6)]),'oslonaj')
    for x in(8.8,15.2): s.cz(s.el(x,10.4,1.6,2.2),'tusz',1,0)
def zn_pewna(s): zn_celn(s);s.cz(linia(s,2,21.6,8,21.6,2.6),'stalj',1);s.cz(linia(s,5,24,5,18.6,2.6),'stalj',1)
def zn_kamien(s): zn_serce(s);s.c[s.a]=s.c[s.a].mean(1,keepdims=True)*.7+A('stal')*.35;s.kres(linia(s,12,6,10,11,1.2));s.kres(linia(s,10,11,14,14,1.2));s.kres(linia(s,14,14,12,20,1.2))
def zn_kazda(s): # trzy kółka: dowolna z trzech cech
    for x,y,k in((12,7,'czer'),(6.4,16.4,'nieb'),(17.6,16.4,'ziel')): s.cz(s.el(x,y,5.6,5.6),k)
    s.cz(s.el(12,13.4,2.6,2.6),'papier')
ZNAKI={'kazda':zn_kazda,'str':zn_str,'dex':zn_dex,'int':zn_int,'cel':zn_celn,'umysl':zn_umysl,'taniecl':zn_taniecl,'silacz':zn_silacz,'duch':zn_duch,'pewna':zn_pewna,'kamien':zn_kamien,'nogien':zn_nogien,'nzimno':zn_nzimno,'nblysk':zn_nblysk,'nakl':zn_nakl,'prz':zn_prz,'prza':zn_prza,'nadmiar':zn_nadmiar,'spektrum':zn_spektrum,'dystans':zn_dystans,'grot':zn_grot,'mlot':zn_mlot,'uczta':zn_uczta,'lawina':zn_lawina,'rozped':zn_rozped,'feniks':zn_feniks,'brama':zn_brama,'ryzyko':zn_ryzyko,'umd':zn_umd,'odn':zn_odn,'podp':zn_podp,'roz':zn_roz,'por':zn_por,'zl':zn_zl,'krad':zn_krad,'kolc':zn_kolc,'fala':zn_fala,'szal':zn_szal,'kat':zn_kat,'tytan':zn_tytan,'gwiazdy':zn_gwiazdy,'manat':zn_manat,'echo':zn_echo,'dwie':zn_dwie,'oko':zn_oko,'cien':zn_cien,'runy':zn_runy,'odbij':zn_odbij,'zwinny':zn_zwinny,'taniec':zn_taniec,'skarb':zn_skarb,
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
    n('miecz',miecz,45,1.12,0);n('dlugi',miecz,45,1.02,1);n('luk',luk,45,.98);n('rozdzkam',rozdzka,45,1.02);n('tarczad',tarcza,0);n('tarczaz',tarcza,1)
    for k,f in(('helm',helm),('zbroja',zbroja),('spodnie',spodnie),('rece',rece),('buty',buty)): n(k+'s',f,0);n(k+'z',f,1)
    for k,f in(('helm',helm),('zbroja',zbroja),('spodnie',spodnie),('rece',rece),('buty',buty)): n(k+'sl',f,2);n(k+'zr',f,3)
    n('tarczadl',tarcza,2);n('tarczazr',tarcza,3)
    # odmiany broni: przyrostek l lekka, o ogień, i lód, b błyskawica (te same nazwy co w Rzeczy.luau)
    OD=(('l','lekki'),('o','ogien'),('i','zimno'),('b','blysk'))
    for q,z in OD: n('miecz'+q,miecz,45,1.12 if q!='l' else 1.08,0,z);n('dlugi'+q,miecz,45,1.02,1,z);n('luk'+q,luk,45,.98,True,z);n('rozdzka'+q,rozdzka,45,1.02,'gwiazda' if q=='l' else z)
    # rodzaje z własnym kształtem (dlugik katana, dlugip włócznia, lukd długi łuk, lukk łuk kompozytowy, rozdzkak berło)
    n('dlugik',katana,45,1.0);n('dlugip',wlocznia,45,.94);n('lukd',luk2,45,.96,True,True);n('lukk',luk2,45,1.,True,False);n('rozdzkak',berlo,45,1.02)
    for id,f,a in(('dlugik',katana,(0,2.1)),('dlugip',wlocznia,(0,2.05)),('lukd',luk2,(0,2.3,False,True)),('lukk',luk2,(0,2.7,False,False)),('rozdzkak',berlo,(0,2.1))): i=I(44,134);f(i,*a);d[id]=i.gotowe()
    n('pierr',pierscien,'zloto','czer');n('piers',pierscien,'stalj','nieb');n('piere',pierscien,'zloto','ziel');n('amur',amulet,'czer');n('amus',amulet,'nieb')
    for id,f,a in(('miecz',miecz,(0,1.9,0)),('dlugi',miecz,(0,1.72,1)),('luk',luk,(0,2.5,False)),('rozdzkam',rozdzka,(0,2.1)),('tarczad',tarcza,(0,1.18)),('tarczaz',tarcza,(1,1.18)),('tarczadl',tarcza,(2,1.18)),('tarczazr',tarcza,(3,1.18)),
        *[(k+q,f,(*a,'gwiazda' if k=='rozdzka' and q=='l' else z)) for q,z in OD for k,f,a in(('miecz',miecz,(0,1.9,0)),('dlugi',miecz,(0,1.72,1)),('luk',luk,(0,2.5,False)),('rozdzka',rozdzka,(0,2.1)))]): i=I(44,134);f(i,*a);d[id]=i.gotowe()
    for id,q in BAZY.items(): # nowe bazy broni, tarcz, kołczanów i rzeczy do różdżek, a na końcu unikaty (ubrania i biżuteria bez wysokiej ikony)
        m[id]=baza(id)
        if q[1]: d[id]=baza(id,True)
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
