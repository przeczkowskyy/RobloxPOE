# Kraina pustyni 2: MIRAGE OASIS. Oaza o złotej godzinie: wielkie jeziorko z kładkami, bazar namiotów, biały dziedziniec, arena z mozaiki, a w prawym dolnym rogu zalana cysterna.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad(40,32); U.zejscia=True
# a wejście, c palmowy staw, e bazar, g taras z fontanną, i trzcinowisko, l wielkie jeziorko, j biały dziedziniec (ołtarz), n studnia z zejściem, k ogród (strzeżona skrzynia), m arena bossa, r schowek za murem, s zatoczka z leżakami, u i v zalana cysterna
U.pole('a',5.2,5,3.4,3.2); U.sciezka('b',[(9,5),(10,6),(11,6)],3); U.pole('c',15.4,5.4,4.6,3.5)
U.sciezka('d',[(20,5),(21,6)],2); U.pole('e',26.6,5.8,5.2,3.9,2.6); U.sciezka('f',[(32,6),(32,5)],2); U.pole('g',35,5,2.6,3)
U.sciezka('h',[(5,8),(5,10)],3); U.pole('i',5.6,13.6,3.8,3.8); U.sciezka('q',[(6,17),(6,18)],2); U.pole('k',6.4,22.8,4.3,4.3,2.6)
U.pole('l',16.6,14,5.8,3.9,2.6); U.sciezka('l',[(15,9),(15,10)],2); U.sciezka('o',[(9,14),(11,14)],2)
U.pole('j',28.2,14,4.4,4.1,2.5); U.sciezka('p',[(27,9),(27,10)],3); U.sciezka('t',[(22,14),(24,14)],2)
U.sciezka('n',[(32,14),(33,14)],2); U.pole('n',35.4,13.4,2.4,3.4)
U.sciezka('w',[(17,18),(17,19)],3); U.pole('m',18.2,24.6,6.2,4.4,2.5); U.sciezka('x',[(10,24),(12,24)],3)
U.pole('s',20,9.6,1.4,1.4,3)
U.pole('r',10.6,28,1.9,1.2); U._d('r',9,27)
U.pole('u',33.6,24.5,3.9,2.7,3.6); U.pole('v',35,29,1.6,.4); U._d('v',35,28)
# woda: staw, jeziorko z wyspą, sadzawki i kanały w cysternie
for q in ((15.6,5.,2.3,1.6),(17,5.8,1.4,1.2),(3.4,13,.9,1.6),(4,15.4,1.1,.9),(7.6,11.8,.9,.8),(16.6,14,4.4,2.7),(14,15,1.4,1.4),(19.6,13,1.4,1.6),(36.6,3.6,.6,.8),(3.6,24.8,.8,.9)): U.woda(*q)
def lad(cx,cy,rx,ry):
    for j in range(U.wier):
        for i in range(U.kol):
            if ((i-cx)/(rx+.01))**2+((j-cy)/(ry+.01))**2<=1 and U.z[j][i]=='~': U.z[j][i]='.'
lad(17,14,1.5,1.2)
for i,j in((2,12),(2,13),(2,14),(2,15),(3,15),(3,16)):
    if U.z[j][i]=='.': U.z[j][i]='~'
for i in range(30,38):
    if U.z[25][i]=='.': U.z[25][i]='~'
for j in range(21,25):
    if U.z[j][32]=='.': U.z[j][32]='~'
for q in ((13,14,15,14),(17,11,17,12),(17,16,17,17),(31,25,31,25),(35,25,35,25),(32,23,32,23)): U.kladka(*q)
for z,l in {'S':[(4,4)],'M':[(18,25)],'Q':[(13,11)],'k':[(35,7)],'E':[(6,23)],'A':[(28,14)],'D':[(35,13)],'U':[(31,22)],'Z':[(36,27)],'H':[(35,29),(11,28)],'L':[(35,28),(9,27)],
  'C':[(17,14),(20,9),(28,2),(30,26)],'h':[(6,2),(12,3),(23,3),(36,6),(4,10),(35,16),(3,20),(25,16),(9,12)],
  'f':[(8,6),(18,3),(9,13),(25,12),(30,7),(8,26),(20,16)],'c':[(13,4),(13,8),(4,17),(19,10),(5,19),(34,27),(27,16)],'w':[(23,5),(31,12),(5,26),(14,17),(28,8)],
  'e':[(29,4),(34,3),(7,16),(29,17),(9,21),(20,6)],'o':[(25,8),(35,11),(4,21),(17,8)],'g':[(6,11),(34,5),(12,12),(33,26)],'s':[(34,23),(31,27)],'N':[(24,3),(36,22),(37,15)]}.items():
    for i,j in l: U.daj(z,i,j)
KTO=dict(f=3,w=2,c=3,e=2,o=1,g=1,s=4,N=1)
for q in ([(4,4),(9,5)],[(12,6),(13,8),(15,9)],[(12,6),(14,7.4),(18,7),(20,5)],[(22,6),(27,6),(31,6)],[(27,6),(27,9),(28,13)],[(33,5),(35,6)],[(5,8),(6,12),(9,14)],[(6,12),(6,17),(6,22)],[(11,14),(17,14),(17,18)],[(17,14),(17,11),(15,10)],[(21,14),(23,14),(28,14),(33,14),(35,13)],[(6,22),(10,24),(14,24)],[(17,19),(18,24)]): U.droga(q)

# ---------- wygląd ----------
FONT=[(26.4,5.4),(35,4.6),(25.6,11.9),(31.1,15.9)]   # fontanny (kratki układu); te same liczby są w Pus2.luau, bo tam sikają wodą
sin,cos,pi=math.sin,math.cos,math.pi
def srub(a,r): return cos(a)*r,sin(a)*r
def w_(g,q): return g.kratka(q[0],q[1])
def kratkaTu(x,y): return int((x+U.kol*2)//4),int((U.wier*2-y)//4)
def pod(x,y): i,j=kratkaTu(x,y); return i>=27 and j>=19             # cysterna i skała dookoła niej
def bialo(x,y): i,j=kratkaTu(x,y); return 23<=i<=33 and 9<=j<=18 and not(i<=24 and j>=17)   # okolice białego dziedzińca
def znak(i,j): return U.z[j][i] if 0<=i<U.kol and 0<=j<U.wier else ' '
def przy_wodzie(g,x,y,r): return any(g.podloga(x+a*r,y+b*r) and g.wodaTu(x+a*r,y+b*r) for a,b in((1,0),(-1,0),(0,1),(0,-1),(.7,.7),(-.7,-.7),(.7,-.7),(-.7,.7)))
def pokladka(x,y): i,j=kratkaTu(x,y); return znak(i,j)=='='
NAM=(((23.2,1.5),'pturkus',1.12),((26.9,.9),'czer',1.),((30.4,1.4),'ppurpura',1.12),((20.7,8.),'zloto',.95),((3.2,18.),'czer',1.),((13,21.2),'pindygo',.95),((1.6,20.6),'ppurpura',.95))   # namioty: miejsce, barwa, wielkość
PAW=(((33.6,9.9),.95),((24.7,20.3),1.))                       # białe pawilony
def przy_wielkim(g,x,y,r=6.4):               # tu nie stawiać palm, żeby nie zasłoniły namiotów i pawilonów
    return any((x-a)**2+(y-b)**2<r*r or abs((x-y)-(a-b)-7)<6 and abs((x+y)-(a+b))<6 for q,*_ in NAM+PAW for a,b in[w_(g,q)])
def gwiazda(dx,dy,r):                         # ośmioramienna gwiazda z dwóch kwadratów
    a,b=abs(dx),abs(dy); return max(a,b)<=r or a+b<=r*1.42
def ziemia(g,x,y):
    l=g.litera(x,y); X,Y=math.floor(x),math.floor(y); k=(X//2+Y//2)%2
    if l in'uv':
        if przy_wodzie(g,x,y,1): return ('p2kafc',.1)
        return ('p2cystj' if (X//2)%4==0 and (Y//2)%4==0 else 'p2cyst' if k else 'p2cystc',.1)
    if l=='m':
        a,b=g.miejsca('M')[0]; dx,dy=X+.5-a,Y+.5-b; r=math.hypot(dx,dy)
        if r<2.2: return ('zloto' if r<1.2 else 'pindygo',.1)
        if gwiazda(dx,dy,4.6): return ('p2plyt' if gwiazda(dx,dy,3.6) else 'p2kafc',.1)
        if r<8.2: return ('pindygo' if (int(math.degrees(math.atan2(dy,dx))+360)//15)%2 else 'p2kaf',.1)
        if r<9.4: return ('zlotoc' if k else 'zloto',.1)
        if r<13.6: return (('p2plyt','p2plytc','pturkusj')[2 if (X//2)%3==0 and (Y//2)%3==0 else k],.1)
        if r<14.8: return ('p2kaf',.1)
        q=g.szum(x,y); return ('ppiasekj' if q>.5 else 'p2pias' if q>-.4 or r<17 else 'p2piasc',0.)
    if l in'jg' or l=='p' and Y<28:
        a,b=w_(g,(28,14)) if l!='g' else w_(g,FONT[1]); dx,dy=X+.5-a,Y+.5-b
        if l=='j' and gwiazda(dx,dy,6.2): return ('p2kaf' if gwiazda(dx,dy,2.2) or not gwiazda(dx,dy,5.) else 'p2plyt' if k else 'pturkusj',.1)
        if not(g.podloga(x+1.4,y) and g.podloga(x-1.4,y) and g.podloga(x,y+1.4) and g.podloga(x,y-1.4)): return ('p2kaf' if (X+Y)//2%2 else 'p2kafc',.1)
        return ('p2plyt' if k else 'p2plytc',.1)
    d=g.odSzlaku(x,y); q=g.szum(x,y)
    if d<1.55: return ('p2piasc' if g.R()<.9 else 'ppiasekc',.1)
    ziel=przy_wodzie(g,x,y,2) or przy_wodzie(g,x,y,4) and q>-.5 or przy_wodzie(g,x,y,6) and q>.25 or l in'ik' and q>-.1 or q>.72
    if ziel: return ('p2traw' if k else 'p2trawc',0.)
    return ('ppiasekj' if q<-.62 else 'p2pias' if k or g.R()<.5 else 'ppiasek',0.)
def spod(g,x,y):
    X,Y=int(x+200)//2,int(y+200)//2
    if pod(x,y): return 'pnoc' if (X+Y)%2 else 'mapac'
    return 'p2trawc' if (X+Y)%2 else 'ppalma'
# ---------- rośliny i skały ----------
def korona(g,X,Y,t,k=1.,n=9,c=('ppalma','ppalmac')):
    a0=g.R()*40
    for i in range(n):
        with g.at(X,Y,t,a0+i*360/n,k):
            c1,c2=c[i%2],c[(i+1)%2]; o=.25*(i%3)
            g.b(.7,0,.1+o,1.3,.55,.34,c[1]); g.b(1.7,0,.22+o,1.2,1.,.26,c1); g.b(1.7,0,.46+o,1.1,.3,.08,'p2traw'); g.b(2.7,0,-.12+o,1.1,1.05,.3,c1); g.b(3.4,0,-.75+o,.8,.8,.68,c[0]); g.b(3.75,0,-1.5+o,.5,.5,.8,c2)
    g.b(X,Y,t,1.1*k,1.1*k,.8*k,c[1]); g.b(X,Y,t+.7*k,.5*k,.5*k,.6*k,c[0])
def kokos(g,x,y,z,k=1.): g.b(x,y,z,.6*k,.6*k,.6*k,'pien'); g.b(x,y,z+.08,.68*k,.4*k,.42*k,'buryp')
def palma(g,x,y,h):                           # wysoka palma z wygiętym pniem i kokosami
    g.obj(); x,y=round(x),round(y); t=max(4.2,min(h-1.6,g.los([6.4,7.6,8.8,9.8]))); a=g.R()*6.3; w=g.los([.9,1.4,2.]); n=int(t/.72); X=Y=0
    for i in range(4): u,v=srub(i*1.57+a,.62); g.b(x+u,y+v,0,.62,.62,.35,'ppien')
    for i in range(n):
        q=i/n; X,Y=x+cos(a)*w*q*q,y+sin(a)*w*q*q; r=.98-.4*q; g.b(X,Y,i*t/n,r,r,t/n+.1,'ppien'); g.b(X,Y,i*t/n+t/n*.6,r+.14,r+.14,t/n*.3,'pien')
    for i in range(3): u,v=srub(a+1+i*2.1,.55); kokos(g,X+u,Y+v,t-.62)
    korona(g,X,Y,t,g.los([.92,1.,1.08]))
def daktylowiec(g,x,y,h):                     # niska, gęsta palma z kiściami daktyli
    g.obj(); x,y=round(x),round(y); t=max(2.,min(h-2.4,g.los([2.6,3.4,4.2]))); n=int(t/.6)
    for i in range(n): g.b(x,y,i*t/n,1.3-i*.03,.9,t/n+.08,'ppien' if i%2 else 'pien'); g.b(x,y,i*t/n,.9,1.3-i*.03,t/n+.08,'ppien' if i%2 else 'pien')
    for i in range(4): u,v=srub(i*1.57+.6,.95); g.b(x+u,y+v,t-1.,.5,.5,1.,'pterak'); g.b(x+u,y+v,t-1.2,.3,.3,.3,'pterakj')
    korona(g,x,y,t,.86,10,('ppalmac','drzewo7'))
def ostaniec(g,x,y,h):                        # skała z piaskowca w poziome pasy
    g.obj(); x,y=round(x),round(y); t=min(h,g.los([5,6.5,8])); n=int(t/.95)
    for i in range(n): q=1-i/n*.45; r=g.los([3.4,3.7,4.])*q; c=('pskala','pskalaj','pskala','pskalac')[i%4]; g.b(x+(i%2)*.2,y,i*.95,r,r*.7,.97,c); g.b(x,y-(i%2)*.2,i*.95,r*.7,r,.97,c)
    g.b(x+.3,y,n*.95,1.6,1.3,.3,'p2traw')
def krzak(g,x,y,h):
    k=min(h/1.4,g.los([.9,1.1,1.25])); g.krzak(x,y,k,g.los([('ppalmac','ppalma'),('drzewo7','ppalmac'),('ppalmac','p2trawc')]))
    if g.R()<.5:
        c=g.los(['p2lotos','p2plyt','p2lotos','ppurpura'])
        for i in range(4): u,v=srub(i*1.6+g.R(),.62*k); g.b(x+u,y+v,.75*k,.34,.34,.26,c)
def agawa(g,x,y,h):
    g.obj(.3 if h<.8 else .5); k=min(h,1.5)
    for i in range(8):
        with g.at(x,y,0,i*45+10,k*.75): g.b(.35,0,0,.6,.4,.7,'p2kaf'); g.b(.75,0,.45,.4,.3,.75,'pturkusj')
    g.b(x,y,0,.5,.5,k*1.1,'pturkusj')
def glaz(g,x,y,h): k=min(h/1.3,g.los([.8,1.,1.25])); g.kamien(x,y,k,g.los([('pskala','pskalaj'),('pskalac','pskala')]))
def palki(g,x,y,h=2.,ile=6):                  # trzciny
    g.obj(.3)
    for _ in range(ile): a,q,k=(g.R()-.5)*1.3,(g.R()-.5)*1.3,min(h,1.3+g.R()*1.2); g.b(x+a,y+q,0,.14,.14,k,g.los(['ppalmac','ppalma'])); (g.b(x+a,y+q,k-.1,.28,.28,.62,'pterakc') if g.R()<.6 else g.b(x+a+.1,y+q,k-.1,.12,.3,.5,'p2traw'))
def trawka(g,x,y):
    g.obj(.3)
    for i in range(5): u,v=srub(i*1.26+g.R(),.3); g.b(x+u,y+v,0,.2,.2,.4+g.R()*.5,g.los(['ppalma','ppalmac','p2trawc']))
def lotos(g,x,y,kw=True):                     # liść i kwiat lotosu na wodzie
    g.obj(.3); g.b(x,y,-.45,1.3,.9,.12,'ppalma'); g.b(x,y,-.45,.9,1.3,.12,'ppalma'); g.b(x+.4,y-.4,-.45,.4,.4,.13,'p2woda')
    if kw:
        for i in range(4): u,v=srub(i*1.57+.4,.26); g.b(x+u,y+v,-.33,.36,.36,.34,'p2lotos')
        g.b(x,y,-.33,.3,.3,.52,'p2flamj'); g.b(x,y,.16,.18,.18,.12,'zloto')
# ---------- budowle ----------
def dywan(g,x,y,w,d,c=('ppurpura','pindygo','zloto'),rot=0):   # płaski, kotek po nim chodzi
    g.typ(.12)
    with g.at(x,y,0,rot):
        g.b(0,0,-.05,w,d,.13,c[0]); g.b(0,0,-.05,w-.7,d-.7,.16,c[2]); g.b(0,0,-.05,w-1.1,d-1.1,.19,c[1]); g.b(0,0,-.05,w*.34,d*.34,.22,c[2]); g.b(0,0,-.05,w*.2,d*.2,.25,c[0])
        n=int(d/.55)
        for q in(-1,1):
            for i in range(n): g.b(q*(w/2+.16),-d/2+.3+i*.55,-.05,.3,.2,.1,'pkosc')
def poduszka(g,x,y,c='p2lotos',z=0): g.obj(.3); g.b(x,y,z,1.1,1.1,.3,c); g.b(x,y,z+.1,.8,.8,.34,c); g.b(x,y,z+.42,.2,.2,.08,'zloto')
def lampion(g,x,y,z,r=3.4,c='pturkus'): g.b(x,y,z,.6,.6,.72,'swiatlo','glow'); g.b(x,y,z+.72,.8,.8,.16,c); g.b(x,y,z+.88,.36,.36,.2,'zloto'); g.b(x,y,z-.12,.74,.74,.14,c); g.swiatlo(x,y,r)
def lampka(g,x,y,z): g.b(x,y,z,.6,.6,.72,'swiatlo','glow'); g.b(x,y,z+.72,.8,.8,.16,'zlotoc'); g.b(x,y,z-.12,.74,.74,.14,'zlotoc'); g.swiatlo(x,y,3.4,'p2wodaj')   # w cysternie blask jest turkusowy, od wody
def slupek(g,x,y,r=4.2):                       # słupek z wiszącym lampionem
    g.obj(); g.b(x,y,0,.9,.9,.35,'pskalaj'); g.b(x,y,.3,.34,.34,2.9,'ppien'); g.b(x+.45,y,3.05,1.3,.26,.24,'ppien'); g.b(x+.9,y,2.75,.08,.08,.34,'tusz'); lampion(g,x+.9,y,1.85,r)
def namiot(g,x,y,c='pturkus',k=1.,rot=0):      # okrągły pasiasty namiot, przód od strony widza (-y), w środku dywan i światło
    g.obj()
    with g.at(x,y,0,rot,k):
        for i in range(16):
            a=i/16*2*pi; u,v=srub(a,2.9)
            if v<-2.2: continue
            g.b(u,v,0,1.25,1.25,2.7,c if i%2 else 'p2plyt')
        g.b(0,-1.4,.02,2.7,1.8,.06,'ppurpura'); g.b(0,-1.7,0,2.2,.5,2.4,'tusz'); g.b(0,-1.86,.2,1.,.3,1.2,'swiatlo','glow')
        for q in(-1,1): g.b(q*1.35,-2.7,0,.8,.5,2.5,'p2plyt'); g.b(q*1.2,-2.95,.9,.9,.3,.3,'zloto')
        for i in range(6):
            r=3.7-i*.62; z=2.6+i*.55
            for s in range(12): a=s/12*2*pi+.13; u,v=srub(a,r*.62); g.b(u,v,z,r*.62,r*.62,.62,c if s%2 else 'p2plyt')
        for s in range(14): u,v=srub(s/14*2*pi,3.35); g.b(u,v,2.2,.75,.75,.5,'zloto' if s%2 else c)
        g.b(0,0,5.7,.5,.5,.8,'zloto'); g.b(0,0,6.4,.16,.16,1.5,'ppien'); g.b(.75,0,7.1,1.4,.12,.7,c)
    g.swiatlo(x,y-3.6*k,3.6)
def fontanna(g,x,y):                           # ośmiokątna fontanna z kafelków, w Pus2.luau co jakiś czas sika na podłogę
    g.obj()
    for r,z,h,c in((4.6,0,.75,'p2kaf'),(4.8,.62,.24,'p2plyt')): g.b(x,y,z,r,r*.52,h,c); g.b(x,y,z,r*.52,r,h,c); g.b(x,y,z,r*.8,r*.8,h,c)
    for i in range(8): u,v=srub(i*pi/4+.39,2.28); g.b(x+u,y+v,.2,.5,.5,.3,'pindygo' if i%2 else 'zloto')
    for r in(3.9,): g.b(x,y,.7,r,r*.5,.2,'p2wodaj'); g.b(x,y,.7,r*.5,r,.2,'p2wodaj'); g.b(x,y,.7,r*.78,r*.78,.2,'p2woda')
    g.b(x,y,.7,.9,.9,1.5,'p2plyt'); g.b(x,y,2.1,2.4,1.4,.35,'p2plyt'); g.b(x,y,2.1,1.4,2.4,.35,'p2plyt'); g.b(x,y,2.4,1.9,1.1,.12,'p2wodaj'); g.b(x,y,2.4,1.1,1.9,.12,'p2wodaj'); g.b(x,y,2.4,.5,.5,1.,'zloto'); g.b(x,y,3.3,.8,.8,.3,'p2wodaj','glow')
    for i in range(4): u,v=srub(i*pi/2+.78,1.1); g.b(x+u,y+v,.9,.18,.18,1.3,'p2wodaj')
def pawilon(g,x,y,k=1.):                       # biały pawilon: cztery kolumny i turkusowa kopuła
    g.obj()
    with g.at(x,y,0,0,k):
        g.b(0,0,0,7.4,7.4,.45,'p2plytc'); g.b(0,0,.45,6.6,6.6,.2,'p2kaf'); g.b(0,0,.65,5.6,5.6,.05,'p2plyt')
        for a in(-1,1):
            for b in(-1,1): g.b(a*2.7,b*2.7,.5,1.1,1.1,.5,'p2plytc'); g.b(a*2.7,b*2.7,1.,.7,.7,3.6,'p2plyt'); g.b(a*2.7,b*2.7,4.3,1.1,1.1,.4,'zloto')
        for a,b,w,d in((0,-2.9,6.6,.8),(0,2.9,6.6,.8),(-2.9,0,.8,6.6),(2.9,0,.8,6.6)): g.b(a,b,4.7,w,d,1.1,'p2plyt'); g.b(a,b,5.5,w+.2,d+.2,.3,'p2kaf')
        for i in range(-2,3):
            if i: g.b(i*1.05,-3.36,4.9,.4,.1,.5,'pindygo'); g.b(3.36,i*1.05,4.9,.1,.4,.5,'pindygo')
        for r,z in((6.2,5.8),(5.6,6.5),(4.8,7.2),(3.6,7.9),(2.,8.5)): c='pturkus' if r!=5.6 else 'pturkusj'; g.b(0,0,z,r,r*.6,.75,c); g.b(0,0,z,r*.6,r,.75,c); g.b(0,0,z,r*.84,r*.84,.75,c)
        g.b(0,0,9.1,.5,.5,1.1,'zloto'); g.b(0,0,10.1,.9,.3,.5,'zloto')
        g.b(0,-2.9,4.,.08,.08,.7,'tusz')
    lampion(g,x,y-2.9*k,3.2*k,5.)
def sciana(g,x,y,wz,h,c=('p2plyt','p2plytc','p2kaf'),luk=True):   # odcinek muru 4 klocki z niszą; wz = wzdłuż x (True) albo y
    g.obj()
    with g.at(x,y,0,0 if wz else 90):
        g.b(0,.6,0,4.05,1.6,h,c[0]); g.b(0,.5,0,4.1,1.8,.6,c[1]); g.b(0,.6,h,4.1,1.9,.4,c[2])
        for i in range(2): g.b(-1.+i*2,.6,h+.4,1.,1.6,.6,c[0]); g.b(-1.+i*2,.6,h+1.,.6,1.1,.35,c[2])
        s=-1 if wz else -1
        if luk: g.b(0,-.22,.6,1.9,.12,h*.42,c[2]); g.b(0,-.28,.6,1.5,.12,h*.42-.2,'pindygo' if c[0]=='p2plyt' else 'mapac'); g.b(0,-.22,.6+h*.42,1.1,.12,.4,c[2])
def straganik(g,x,y,c='czer',tow='pterakj'):  # kram bazarowy: pasiasty daszek, na ladzie towar
    g.obj()
    for q in(-1.9,1.9): g.b(x+q,y-1.,0,.3,.3,3.2,'ppien'); g.b(x+q,y+1.2,0,.3,.3,3.8,'ppien')
    g.b(x,y-.5,0,3.9,1.3,1.3,'wieko'); g.b(x,y-.5,1.3,4.2,1.6,.2,'skrzynia'); g.b(x,y-1.2,.3,3.6,.1,.7,c)
    for i in range(4): u=-1.35+i*.9; g.b(x+u,y-.5,1.5,.75,1.1,.25,'pkosc'); g.b(x+u,y-.5,1.7,.6,.85,.35,(tow,'ppalma','zloto','pindygoj')[i])
    for i in range(6):
        k=c if i%2 else 'p2plyt'; g.b(x-2.1+i*.84,y-1.2,3.,.86,1.,.24,k); g.b(x-2.1+i*.84,y-.3,3.35,.86,1.1,.24,k); g.b(x-2.1+i*.84,y+.7,3.7,.86,1.2,.24,k); g.b(x-2.1+i*.84,y-1.72,2.6,.86,.14,.55,k)
def dzban(g,x,y,k=1.,c='pterak'): g.obj(); g.b(x,y,0,.8*k,.8*k,.3*k,c); g.b(x,y,.25*k,1.3*k,.9*k,.9*k,c); g.b(x,y,.25*k,.9*k,1.3*k,.9*k,c); g.b(x,y,.6*k,1.36*k,.94*k,.2*k,'pkosc'); g.b(x,y,.6*k,.94*k,1.36*k,.2*k,'pkosc'); g.b(x,y,1.1*k,.6*k,.6*k,.4*k,c); g.b(x,y,1.45*k,.9*k,.9*k,.18*k,c); g.b(x,y,1.6*k,.5*k,.5*k,.05,'tusz')
def beczka(g,x,y): dzban(g,x,y,1.1,'pturkus')
def skrzynka(g,x,y): g.obj(); g.b(x,y,0,1.5,1.5,1.1,'wieko'); [g.b(x,y,z,1.6,1.6,.2,'skrzynia') for z in(0,.9)]; [g.b(x-.4+(i%3)*.4,y-.4+(i//3)*.4,1.1,.42,.42,.3,'pterakj' if i%2 else 'pterakc') for i in range(9)]
def worki(g,x,y): g.obj(); [(g.b(x+u,y+v,0,1.1,1.1,.9,'pkosc'),g.b(x+u,y+v,.9,.9,.9,.2,c)) for u,v,c in((-.7,0,'zloto'),(.6,.4,'pterak'),(.3,-.8,'ppalma'))]
def stolik(g,x,y):                             # niski stolik z herbatą i poduszki
    g.obj(); g.b(x,y,0,.9,.9,.7,'pterakc'); g.b(x,y,.7,2.4,1.5,.2,'zlotoc'); g.b(x,y,.7,1.5,2.4,.2,'zlotoc'); g.b(x,y,.7,2.,2.,.2,'zlotoc'); g.b(x,y,.9,.6,.6,.7,'p2plyt'); g.b(x+.45,y,1.1,.4,.16,.2,'p2plyt'); g.b(x,y,1.6,.3,.3,.2,'zloto'); g.b(x-.7,y-.4,.9,.32,.32,.3,'p2kaf'); g.b(x+.3,y-.8,.9,.32,.32,.3,'p2kaf')
    for u,v,c in((-2.1,.2,'p2lotos'),(1.9,.7,'pturkus'),(.2,-2.1,'zloto')): poduszka(g,x+u,y+v,c)
def lezak(g,x,y,c='czer'):                     # leżak i parasol: ktoś tu jest na urlopie
    g.obj(); g.b(x,y,.5,1.3,3.,.2,'p2plyt'); [g.b(x,y-1.2+i*.8,.7,1.3,.4,.06,c) for i in range(4)]; g.b(x,y+1.7,.6,1.3,.3,1.3,'p2plyt'); g.b(x,y+1.62,1.2,1.,.3,.5,c)
    for a in(-.5,.5):
        for b in(-1.2,1.3): g.b(x+a,y+b,0,.2,.2,.5,'ppien')
    g.b(x+1.9,y+1.,0,.2,.2,4.,'ppien')
    for i in range(8): u,v=srub(i*pi/4,1.15); g.b(x+1.9+u,y+1.+v,3.7,1.25,1.25,.28,c if i%2 else 'p2plyt'); g.b(x+1.9+u*.5,y+1.+v*.5,3.95,.9,.9,.28,c if i%2 else 'p2plyt')
    g.b(x+1.9,y+1.,4.2,.4,.4,.35,'zloto')
def ratownik(g,x,y):                           # wysokie krzesło ratownika
    g.obj()
    for a in(-1,1):
        for b in(-1,1): g.b(x+a*.95,y+b*.8,0,.3,.3,3.6,'p2plyt')
    for z in(.8,1.6,2.4): g.b(x,y-.8,z,1.9,.22,.22,'p2plyt')
    g.b(x,y,3.4,2.3,2.,.3,'czer'); g.b(x,y+.9,3.7,2.3,.25,1.7,'p2plyt'); g.b(x,y+.75,4.,1.7,.12,.8,'czer'); [g.b(x+a*1.05,y,3.7,.25,1.7,.7,'p2plyt') for a in(-1,1)]
    g.b(x+1.25,y,5.2,.14,.14,1.6,'ppien'); g.b(x+1.9,y,6.,1.3,.12,.8,'czer')
    for i in range(8): u,v=srub(i*pi/4,.62); g.b(x-1.3,y+u*.9,1.9+v*.9,.3,.45,.45,'czer' if i%2 else 'p2plyt')
def kolo(g,x,y,c='p2gum'):                     # dmuchane koło na wodzie
    g.obj(.3)
    for i in range(10): u,v=srub(i*pi/5,.85); g.b(x+u,y+v,-.45,.62,.62,.42,c if i%2 else 'p2plyt')
def siodlo(g,x,y):                             # zdjęte siodło wielbłąda z sakwami
    g.obj(); g.b(x,y,0,2.4,1.6,.9,'ppurpura'); g.b(x,y,.9,1.6,1.2,.3,'pterakc'); g.b(x-.8,y,1.1,.35,1.1,.9,'ppien'); g.b(x+.8,y,1.1,.35,1.1,.7,'ppien'); [g.b(x+q*.9,y-1.,.1,.9,.6,.8,'pterak') for q in(-1,1)]; [g.b(x-1.+i*.4,y-.84,.1,.2,.1,.4,'zloto') for i in range(6)]
def studnia(g,x,y):                            # stara studnia z kołowrotem obok zejścia do cysterny
    g.obj()
    for i in range(10): u,v=srub(i*pi/5,1.35); g.b(x+u,y+v,0,.95,.95,1.1+.15*(i%2),'pskalaj' if i%2 else 'pskala')
    g.b(x,y,.5,1.8,1.8,.2,'p2woda')
    for q in(-1.5,1.5): g.b(x+q,y,0,.4,.4,3.8,'ppien')
    g.b(x,y,3.1,3.2,.35,.35,'ppien'); g.b(x,y,2.1,.1,.1,1.,'skoraj'); g.b(x,y,1.6,.7,.7,.6,'wieko')
    for i in range(3): g.b(x,y-.9+i*.45,3.6+i*.4,4.2-.2*i,.7,.3,'pterak'); g.b(x,y+.9-i*.45,3.6+i*.4,4.2-.2*i,.7,.3,'pterakc')
def girlanda(g,x,y,dl):                        # lampiony na sznurze między słupami, wzdłuż x
    g.obj()
    for q in(-dl/2,dl/2): g.b(x+q,y,0,.4,.4,4.6,'ppien'); g.b(x+q,y,4.5,.7,.7,.3,'zloto')
    n=int(dl/1.1)
    for i in range(n):
        u=-dl/2+(i+.5)*dl/n; z=4.4-1.1*(1-(2*u/dl)**2); g.b(x+u,y,z,dl/n+.05,.1,.1,'tusz')
        if i%2: lampion(g,x+u,y,z-1.,2.6,('pturkus','ppurpura','czer')[i//2%3])
def lampa_duza(g,x,y):                         # kamienny cokół z mosiężną lampą przy arenie (trzy są w grze, ta tylko udaje)
    g.obj(); g.b(x,y,0,2.4,2.4,1.,'p2plytc'); g.b(x,y,1.,2.8,2.8,.3,'p2kaf'); g.b(x,y,1.3,1.1,1.1,.3,'zlotoc'); g.b(x,y,1.6,1.9,1.3,.7,'zloto'); g.b(x,y,1.6,1.3,1.9,.7,'zloto'); g.b(x+1.3,y,1.9,.9,.5,.4,'zloto'); g.b(x+1.8,y,2.2,.5,.45,.4,'zlotoc'); g.b(x-1.2,y,1.6,.25,.4,1.,'zlotoc'); g.b(x,y,2.3,.8,.8,.3,'zlotoc'); g.b(x,y,2.6,.3,.3,.4,'pturkus')
def kolumna(g,x,y,h=8.,c=('p2cystj','p2cyst')):  # kolumna cysterny z kapitelem i śladem dawnego poziomu wody
    g.obj(); g.b(x,y,0,2.2,2.2,.7,c[1]); g.b(x,y,.7,1.7,1.7,.35,c[0]); g.b(x,y,1.,1.25,1.25,h-2.2,c[0]); g.b(x,y,1.05,1.32,1.32,1.4,'p2kafc'); g.b(x,y,h-1.3,1.7,1.7,.45,'zlotoc'); g.b(x,y,h-.85,2.4,2.4,.85,c[1])
def mur_c(g,x,y,wz,h):                         # ściana cysterny: rzędy cegieł, kafelki, nisza ze światełkiem
    g.obj()
    with g.at(x,y,0,0 if wz else 90):
        for i in range(int(h)): g.b(.1*(i%2),.8,i,4.05,2.,1.,'p2cystc' if i%2 else 'p2cyst')
        g.b(0,-.24,1.1,4.05,.12,.5,'p2kaf')
        for i in range(4): g.b(-1.5+i,-.3,1.2,.4,.1,.3,'zloto' if i%2 else 'p2plyt')
        for q in(-1.75,1.75): g.b(q,-.35,0,.6,.5,h-.6,'p2cystj')
        if h>6: g.b(0,-.26,2.2,2.3,.12,2.7,'mapac'); g.b(0,-.26,4.8,1.6,.12,.5,'mapac'); g.b(0,-.3,2.,2.7,.3,.25,'p2cystj'); [g.b(a,-.3,z,w,.2,.3,'p2cystj') for a,z,w in((-1.3,4.7,.5),(1.3,4.7,.5),(-.9,5.1,.6),(.9,5.1,.6),(0,5.4,1.4))]; g.b(0,-.5,2.25,.5,.5,1.1,'p2kaf'); g.b(0,-.5,3.3,.7,.7,.2,'zlotoc')
        g.b(0,.8,h,4.1,2.2,.4,'p2cystj')
def rynna(g,x,y):                              # kamienny pysk lwa, z którego leci woda do kanału
    g.obj(.3); g.b(x,y,2.2,1.6,.5,1.6,'pskalaj'); g.b(x,y-.3,2.5,1.,.4,.9,'pskala'); g.b(x,y-.55,2.6,.6,.3,.4,'tusz'); g.b(x,y-.8,-.4,.6,.4,3.2,'p2wodaj'); g.b(x+.1,y-1.05,-.4,.3,.2,2.9,'papier')
def smuga(g,x,y,r=3.):                         # plama światła z otworu w stropie
    g.typ(.12); g.b(x,y,-.05,2.6,1.6,.08,'p2wodaj','glow'); g.b(x,y,-.05,1.6,2.6,.08,'p2wodaj','glow'); g.swiatlo(x,y,r,'p2wodaj')
def wejscie(g,x,y):                            # brama do oazy: dwa białe słupy, turkusowy łuk i lampion
    g.obj()
    for q in(-1,1): g.b(x+q*3.5,y+1.2,0,1.9,1.9,.7,'p2plytc'); g.b(x+q*3.5,y+1.2,.7,1.4,1.4,4.6,'p2plyt'); g.b(x+q*3.5,y+.46,1.4,.7,.1,1.6,'p2kaf'); g.b(x+q*3.5,y+1.2,5.3,1.9,1.9,.4,'zloto'); g.b(x+q*2.6,y+1.2,4.6,1.2,1.1,1.1,'p2plyt')
    g.b(x,y+1.2,5.6,8.6,1.5,.9,'p2plyt'); g.b(x,y+1.2,6.5,8.9,1.8,.35,'p2kaf'); g.b(x,y+.44,5.75,2.6,.1,.6,'pindygo')
    for r,z in((3.2,6.8),(2.6,7.4),(1.6,8.)): g.b(x,y+1.2,z,r,r*.5,.65,'pturkus'); g.b(x,y+1.2,z,r*.7,r*.7,.65,'pturkus')
    g.b(x,y+1.2,8.5,.35,.35,.9,'zloto'); g.b(x,y+1.1,5.2,.08,.08,.5,'tusz'); lampion(g,x,y+1.1,4.2,5.)
    for q in(-1,1): g.b(x+q*3.5,y+1.2,5.7,1.1,1.1,.3,'p2kaf')
def stos(g,x,y,l):                             # rzeczy ustawione obok siebie: l = [(du, dv, funkcja)]
    for u,v,f in l:
        if g.wolne(x+u,y+v,.7): f(g,x+u,y+v); g.zajmij(x+u,y+v,.9)
# ---------- co stoi za brzegiem podłogi ----------
def pustkaDo(x,y,di,dj):                       # ile kratek dalej w tę stronę jest podłoga (0 = brak w pobliżu)
    i,j=kratkaTu(x,y)
    for q in range(1,3):
        if znak(i+di*q,j+dj*q)!=' ': return q
    return 0
def wysokie(g,x,y,h):
    if pod(x,y) or bialo(x,y) and (pustkaDo(x,y,1,0)==1 or pustkaDo(x,y,0,1)==1): return
    if przy_wielkim(g,x,y): return
    r=g.R()
    if r<.62: palma(g,x,y,h)
    elif r<.84: daktylowiec(g,x,y,h)
    else: ostaniec(g,x,y,h)
def niskie(g,x,y,h):
    if pod(x,y):
        i,j=kratkaTu(x,y)
        if pustkaDo(x,y,-1,0)==1 or pustkaDo(x,y,0,-1)==1: g.obj(); k=min(h,g.los([.8,1.1,1.4])); g.b(x,y,0,1.5,1.5,k,g.los(['p2cystc','p2cyst','p2cystc'])); g.b(x,y,k,1.1,1.1,.12,'p2cystj')
        return
    if bialo(x,y) and (pustkaDo(x,y,1,0)==1 or pustkaDo(x,y,0,1)==1) or any((x-a)**2+(y-b)**2<(4.6*k)**2 for q,k in[(q,k) for q,_,k in NAM]+list(PAW) for a,b in[w_(g,q)]): return
    r=g.R()
    if r<.5: krzak(g,x,y,h)
    elif r<.72: glaz(g,x,y,h)
    elif r<.86: agawa(g,x,y,h)
    else: palki(g,x,y,min(h,2.),5)
def brzeg(g,x,y):
    if g.litera(x,y)in'uvjg': g.obj(.3); g.b(x,y,0,.98,.98,.2,'p2kaf' if int(x+y)%2 else 'pturkusj'); return
    r=g.R()
    if r<.2: palki(g,x,y,1.7,4)
    elif r<.5: g.obj(.3); g.b(x,y,0,.96,.96,.16+.12*(g.R()>.6),g.los(['pskala','pskalaj','ppiasekj']))
    elif r<.62: trawka(g,x,y)
def drobne(g):
    P=lambda i,j:g.kratka(i,j)
    # wielkie rzeczy, które prowadzą wzrok
    for q in FONT: x,y=w_(g,q); fontanna(g,x,y); g.zajmij(x,y,3.4)
    for q,c,k in NAM: x,y=w_(g,q); namiot(g,x,y,c,k); g.zajmij(x,y,3.6*k)
    for q,k in PAW: x,y=w_(g,q); pawilon(g,x,y,k); g.zajmij(x,y,4.4*k)
    # biały dziedziniec i taras: mury od dalszych stron, cysterna: cegła i kafelki
    for j in range(1,U.wier-1):
        for i in range(1,U.kol-1):
            if U.z[j][i]!=' ': continue
            x,y=P(i,j)
            for wz,(di,dj) in((True,(0,1)),(False,(1,0))):
                l=U.p[j+dj][i+di]
                if U.z[j+dj][i+di]==' ' or l not in'jguv': continue
                X,Y=(x,y-1.4) if wz else (x+1.4,y)
                if l in'uv': mur_c(g,X,Y,wz,8 if l=='u' else 4)
                else: sciana(g,X,Y,wz,3.6 if (i+j)%3 else 4.4)
    for i,j in((29.7,21.3),(33.5,23.5),(35.5,26.5),(32.5,26.5)): x,y=P(i,j); kolumna(g,x,y,8.5 if j<22 else 7.); g.zajmij(x,y,1.5)
    x,y=P(32,21.); rynna(g,x,y-2.9)
    for i,j in((30.6,23.6),(34.6,22.4),(36.4,23.6),(33.4,27),(36,26.6)): x,y=P(i,j); smuga(g,x,y) if g.podloga(x,y) and not g.wodaTu(x,y) else None
    for i,j in((30,24.4),(37,26.),(34,24.4),(35,29),(33,21.9),(36.4,21.9)): x,y=P(i,j); g.obj(.3); lampka(g,x,y+(1.4 if j<22 else 0),3. if j<22 else 0)
    # kładki: słupki z liną i lampionem
    for i,j in U.gdzie('='):
        x,y=g.kratka(i,j)
        for a,b in((1,0),(-1,0),(0,1),(0,-1)):
            if znak(i+a,j-b)!='~': continue
            g.obj(.3)
            for q in(-1.5,1.5): g.b(x+a*1.95+(q if b else 0),y+b*1.95+(q if a else 0),-.5,.3,.3,1.5,'ppien'); g.b(x+a*1.95+(q if b else 0),y+b*1.95+(q if a else 0),1.,.4,.4,.2,'zloto')
            g.b(x+a*1.95,y+b*1.95,.72,3.9 if b else .1,3.9 if a else .1,.12,'skoraj')
    # bazar: dywany, kramy, girlanda
    dywan(g,*P(24.6,6.6),5.4,3.6); dywan(g,*P(29,5.6),4.2,5.8,('pturkus','p2plyt','czer')); dywan(g,*P(26.6,8.),4.6,3.2,('czer','pindygo','zloto')); dywan(g,*P(26.,3.2),4.4,3.,('pindygo','czer','p2plyt'))
    for i,j,c,t in((22.7,2.7,'pindygo','pterakj'),(28.8,1.9,'pturkus','p2lotos'),(25.1,1.7,'ppurpura','p2gum'),(3.,24.,'pturkus','pterakj')):
        x,y=P(i,j)
        straganik(g,x,y,c,t); g.zajmij(x,y,2.4)
    x,y=P(27.4,3.5); girlanda(g,x,y,9.)
    # polany: każda ma swoje rzeczy
    stos(g,*P(25.,7.),[(0,0,stolik)]); stos(g,*P(29.,6.),[(0,0,stolik)]); stos(g,*P(22.6,4.),[(0,0,worki),(1.8,1.2,dzban)]); stos(g,*P(30.6,6.),[(0,0,siodlo)]); stos(g,*P(24.,8.6),[(0,0,skrzynka),(1.7,.4,beczka)])
    for i,j,c in((20.8,10.4,'czer'),(19.2,9.2,'pindygo'),(18.4,8.2,'czer'),(3.,6.4,'pturkus')):
        x,y=P(i,j)
        if g.wolne(x,y,1.2): lezak(g,x,y,c); g.zajmij(x,y,2.2)
    x,y=P(11.9,10.6); ratownik(g,x,y); g.zajmij(x,y,1.6)
    x,y=P(36.4,11.2); studnia(g,x,y); g.zajmij(x,y,2.4)
    for i,j in((13.6,27.),(23.6,21.2),(22.4,27.2)): x,y=P(i,j); lampa_duza(g,x,y); g.zajmij(x,y,2.)
    stos(g,*P(36.6,15),[(0,0,skrzynka),(-1.8,.6,dzban)]); stos(g,*P(33.4,12),[(0,0,dzban),(1.4,.6,beczka)]); stos(g,*P(3.,3.),[(0,0,dzban),(1.5,.4,beczka)]); stos(g,*P(36.6,7),[(0,0,beczka),(-1.5,.5,dzban)]); stos(g,*P(9.4,25.6),[(0,0,worki)]); stos(g,*P(9.9,19.6),[(0,0,siodlo)])
    dywan(g,*P(16.8,14.3),3.4,4.8,('ppurpura','p2lotos','zloto')); dywan(g,*P(4.,20.6),4.,3.,('pturkus','ppurpura','p2plyt'))
    x,y=P(4.,20.); poduszka(g,x+1.4,y-1.4,'zloto'); poduszka(g,x-1.,y-1.6,'p2lotos')
    for i,j,c in((14.6,5.2,'p2gum'),(18.8,14.6,'czer'),(13.4,15.4,'pturkus'),(3.4,13.2,'zloto')): kolo(g,*P(i,j),c)
    for q in((8.4,3.8),(9.6,7.2),(12.6,7.2),(19.4,4.),(21.8,5.),(29.,8.2),(33.,4.),(6.8,9.2),(3.2,11.4),(8.8,12.2),(10.8,13.),(11.4,16.4),(21.8,12.8),(22.,15.4),(18.8,17.),(15.8,18.4),(6.9,18.),(9.8,22.6),(3.,22.6),(25.2,14.9),(29.2,10.6),(33.2,15.2),(33.4,13.),(19.4,20.8),(15.,20.8),(24.,24.6),(12.4,25.8),(26,4.3)):
        x,y=w_(g,q)
        if g.wolne(x,y,.7): slupek(g,x,y); g.zajmij(x,y,1.)
    # woda: lotosy i trzciny
    SX,SY=U.kol*2,U.wier*2; lil=[]
    for _ in range(9000):
        if len(lil)>=88: break
        x,y=math.floor((g.R()*2-1)*SX)+.5,math.floor((g.R()*2-1)*SY)+.5
        if g.litera(x,y)==' ' or pod(x,y) or not g.podloga(x,y) or not g.wodaTu(x,y) or not g.wodaTu(x+1,y) or not g.wodaTu(x,y-1) or pokladka(x,y) or any(abs(x-a)+abs(y-b)<2.4 for a,b in lil): continue
        lil.append((x,y)); r=g.R()
        if r<.84: lotos(g,x,y,g.R()<.55)
        else: palki(g,x,y,1.8,5)
    pusto=lambda x,y:g.litera(x,y)not in'mjguv' and not pokladka(x,y) and g.odSzlaku(x,y)>1.5
    # palmy rosnące na samych polanach
    def nisko(g,x,y): palma(g,x,y,8.4)
    for q in((8.,3.),(13.,2.9),(18.6,6.9),(12.4,9.9),(20.8,17.),(3.,17.2),(9.8,19.4),(24.2,9.),(34.6,17.),(17.9,13.2),(8.6,10.6)):
        x,y=w_(g,q)
        if g.wolne(x,y,.7): palma(g,x,y,8.6); g.zajmij(x,y,1.6)
    g.rozrzuc(16,lambda g,x,y:glaz(g,x,y,1.4),1.1,4,pusto)
    g.rozrzuc(18,lambda g,x,y:krzak(g,x,y,1.4),1.2,4,pusto)
    g.rozrzuc(12,lambda g,x,y:agawa(g,x,y,1.3),1.,4,pusto)
    g.rozrzuc(10,lambda g,x,y:dzban(g,x,y,.9,g.los(['pterak','pturkus','pskalaj'])),.9,4,pusto)
    g.rozrzuc(110,lambda g,x,y:palki(g,x,y,2.,5),.7,.8,lambda x,y:pusto(x,y) and any(g.wodaTu(x+a,y+b) for a,b in((2,0),(-2,0),(0,2),(0,-2))))
    g.rozrzuc(190,lambda g,x,y:trawka(g,x,y),.4,.5,pusto)
    g.rozrzuc(50,lambda g,x,y:g.kwiat(x,y,g.los(['p2lotos','p2plyt','zloto','fioletj'])),.4,1.5,lambda x,y:pusto(x,y) and przy_wodzie(g,x,y,4))
# ---------- rzeczy tylko do losowych map (atlas) ----------
WZD=(('ppurpura','pindygo','zloto'),('czer','p2plyt','pturkus'),('pturkus','zloto','ppurpura'),('pindygoj','czer','p2plyt'))   # barwy dywanów: brzeg, środek, wzór
def rolka(g,x,y,dl=4.,c=WZD[0],rot=0,z=0,r=1.):     # zwinięty dywan
    with g.at(x,y,z,rot):
        n=int(dl/.8)
        for i in range(n):
            q=-dl/2+(i+.5)*dl/n; k=c[0] if i in(0,n-1) else c[2] if i in(1,n-2) else c[1]
            g.b(q,0,0,dl/n+.02,r,r*.62,k); g.b(q,0,r*.1,dl/n+.02,r*.8,r*.8,k); g.b(q,0,r*.2,dl/n+.02,r*1.04,r*.36,k)
        for q in(-1,1): g.b(q*(dl/2+.03),0,r*.24,.1,r*.6,r*.5,'pkosc'); g.b(q*(dl/2+.08),0,r*.4,.1,r*.26,r*.2,c[0])
def rolki(g,x,y,rot=0):                               # sterta zwiniętych dywanów
    g.obj()
    for i,(b,z) in enumerate(((-1.05,0),(0,0),(1.05,0),(-.52,.8),(.52,.8),(0,1.6))): a=math.radians(rot); rolka(g,x-math.sin(a)*b,y+math.cos(a)*b,4.2-.3*(i%2),WZD[i%4],rot,z)
def rolkaS(g,x,y): g.obj(); rolka(g,x,y,3.6,g.los(WZD),g.los([0,90]))
def beczkaR(g,x,y):                                   # kosz, z którego stoją zwinięte dywany
    g.obj(); g.b(x,y,0,2.2,1.5,1.4,'skoraj'); g.b(x,y,0,1.5,2.2,1.4,'skoraj'); g.b(x,y,.5,2.26,1.56,.2,'skora'); g.b(x,y,.5,1.56,2.26,.2,'skora'); g.b(x,y,1.3,1.9,1.9,.2,'skora')
    for i,(u,v,h) in enumerate(((-.5,.4,4.6),(.5,.5,5.4),(-.1,-.4,3.8),(.6,-.4,4.2))):
        c=WZD[i%4]; g.b(x+u,y+v,1.,.8,.8,h-1,c[0]); g.b(x+u,y+v,1.8,.84,.84,.3,c[2]); g.b(x+u,y+v,h-.7,.84,.84,.3,c[2]); g.b(x+u,y+v,h,.6,.6,.08,'pkosc'); g.b(x+u,y+v,h+.04,.26,.26,.08,c[1])
def wieszak(g,x,y,c=WZD[0],rot=0,h=5.4):             # wielki dywan na drążku: ozdobna krata, frędzle
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-2.5,2.5): g.b(q,0,0,.8,1.4,.3,'pien'); g.b(q,0,.2,.36,.36,h,'ppien'); g.b(q,0,h+.1,.6,.6,.4,'zloto')
        g.b(0,0,h-.2,5.6,.3,.3,'pien')
        W=4.2; H=h-.9; z=.8; g.b(0,-.12,z,W,.26,H,c[0]); g.b(0,-.2,z+.4,W-.8,.22,H-.8,c[2]); g.b(0,-.26,z+.65,W-1.3,.2,H-1.3,c[1])
        m=z+H/2
        for i in range(5): w=2.2-abs(i-2)*.86; g.b(0,-.32,m-1.2+i*.48,w,.18,.5,c[2])
        g.b(0,-.38,m-.3,.7,.16,.7,c[0]); [g.b(q*(W/2-.85),-.32,m+p*(H/2-1.1),.44,.18,.44,c[2]) for q in(-1,1) for p in(-1,1)]
        for i in range(11): g.b(-W/2+.2+i*(W-.4)/10,-.12,z-.5,.16,.16,.5,'pkosc')
def sterta(g,x,y,n=7):                                # złożone dywany jeden na drugim, na górze poduszka
    g.obj()
    for i in range(n): c=WZD[(i*3)%4]; k=2.9+.35*((i*7)%3-1); g.b(x+.12*((i*5)%3-1),y+.1*((i*3)%3-1),i*.5,k,k*.74,.5,c[0]); g.b(x+.12*((i*5)%3-1),y+.1*((i*3)%3-1),i*.5+.16,k+.08,k*.74+.08,.16,c[2])
    g.b(x,y,n*.5,1.5,1.3,.5,'p2lotos'); g.b(x,y,n*.5+.1,1.1,1.5,.34,'p2lotos'); g.b(x,y,n*.5+.5,.3,.3,.14,'zloto')
def waga(g,x,y):                                      # kupiecka waga: na jednej szali złoto, na drugiej ryba
    g.obj(); g.b(x,y,0,2.,1.3,.4,'zlotoc'); g.b(x,y,.4,.4,.4,3.6,'zloto'); g.b(x,y,3.9,.7,.7,.5,'zloto')
    with g.at(x,y,3.7,0):
        for i in range(-6,7): g.b(i*.3,0,-i*.06,.32,.26,.26,'zloto')
    for q,z in((-1,2.1),(1,1.35)):
        X=x+q*1.8; [g.b(X+e*.5,y,z+.1,.07,.07,1.9,'tusz') for e in(-1,1)]; g.b(X,y,z,1.7,1.1,.2,'zlotoc'); g.b(X,y,z,1.1,1.7,.2,'zlotoc')
        if q>0: g.b(X,y,z+.2,.9,.9,.4,'zloto'); g.b(X+.1,y,z+.6,.5,.5,.3,'zloto')
        else: g.b(X,y,z+.2,1.1,.4,.4,'pturkus'); g.b(X-.7,y,z+.2,.3,.5,.5,'pturkusj')
def szyld(g,x,y,c='czer'):                            # tablica przeceny: liczba przekreślona i monety
    g.obj(); [g.b(x+q,y,0,.3,.3,3.4,'ppien') for q in(-1.1,1.1)]; g.b(x,y-.1,1.5,3.1,.3,2.,c); g.b(x,y-.2,1.7,2.7,.26,1.6,'p2plyt')
    for i in range(4): g.b(x-.9+i*.12,y-.36,1.9+i*.3,.3,.06,.34,c); g.b(x+.9-i*.12-.3,y-.36,1.9+i*.3,.3,.06,.34,c)
    g.b(x-.9,y-.36,2.8,.4,.06,.36,'zloto'); g.b(x+.8,y-.36,1.9,.4,.06,.36,'zloto'); g.b(x,y,3.4,3.5,.7,.3,c)
def stosDz(g,x,y,n=3):                                # piramida dzbanów
    B=('pterak','pturkus','pterakc','zloto','pskalaj')
    k=0
    for w in range(n):
        m=n-w
        for i in range(m): dzban(g,x+(i-(m-1)/2)*1.3,y+.12*w,.9,B[(i*2+w)%5]) if w==0 else dzbanZ(g,x+(i-(m-1)/2)*1.3,y+.12*w,w*1.32,.9,B[(i*2+w*3)%5])
def dzbanZ(g,x,y,z,k,c):
    with g.at(x,y,z,0): g.b(0,0,0,.8*k,.8*k,.3*k,c); g.b(0,0,.25*k,1.3*k,.9*k,.9*k,c); g.b(0,0,.25*k,.9*k,1.3*k,.9*k,c); g.b(0,0,.6*k,1.36*k,.94*k,.2*k,'pkosc'); g.b(0,0,1.1*k,.6*k,.6*k,.4*k,c); g.b(0,0,1.45*k,.9*k,.9*k,.18*k,c); g.b(0,0,1.6*k,.5*k,.5*k,.05,'tusz')
def dzbanW(g,x,y,k=1.,c=('pterak','pterakj','pkosc'),oczy=False):   # dzban większy od kota, w którym można się schować
    g.obj()
    for r,z,h,q in((2.2,0,.5,0),(3.2,.5,.7,0),(3.9,1.2,1.,1),(4.2,2.2,.8,2),(4.,3.,.9,1),(3.3,3.9,.7,0),(2.3,4.6,.6,0),(2.,5.2,.5,2),(2.9,5.7,.5,1)): r*=k; z*=k; h*=k; col=c[q]; g.b(x,y,z,r,r*.5,h+.01,col); g.b(x,y,z,r*.5,r,h+.01,col); g.b(x,y,z,r*.8,r*.8,h+.01,col)
    g.b(x,y,6.2*k,1.8*k,1.8*k,.04,'tusz')
    for q in(-1,1): g.b(x+q*1.7*k,y,4.2*k,1.2*k,.5*k,.4*k,c[0]); g.b(x+q*2.1*k,y,3.6*k,.4*k,.5*k,1.*k,c[0])
    for i in range(6): a=i*1.047; g.b(x+math.cos(a)*1.72*k,y+math.sin(a)*1.72*k,2.35*k,.6*k,.6*k,.5*k,c[0])
    if oczy: g.b(x,y,5.7*k,2.2*k,2.2*k,.62*k,'tusz'); [g.b(x+q*.45*k,y-1.45*k,5.75*k,.4*k,.12,.4*k,'papier') for q in(-1,1)]
def skorupy(g,x,y):                                   # rozbity dzban
    g.obj(.4); c=g.los(['pterak','pturkus','pterakc']); g.b(x,y,0,1.3,.9,.5,c); g.b(x,y,0,.9,1.3,.5,c); g.b(x,y,.5,.7,.7,.03,'tusz')
    for i in range(6): a=i*1.05+g.R(); q=1.+g.R()*.7; g.b(x+math.cos(a)*q,y+math.sin(a)*q,0,.35+.3*g.R(),.3+.2*g.R(),.24,c if i%2 else 'pkosc')
def skarb(g,x,y,k=1.):                                # kopiec złota z klejnotami i koroną
    g.obj()
    for r,z,h,c in((4.6,0,.5,'zlotoc'),(3.8,.5,.5,'zloto'),(2.8,1.,.5,'zloto'),(1.7,1.5,.5,'zloto')): r*=k; g.b(x,y,z*k,r,r*.55,h*k,c); g.b(x,y,z*k,r*.55,r,h*k,c); g.b(x,y,z*k,r*.8,r*.8,h*k,c)
    for i in range(14): a=i*2.4; q=(1.+.24*i%2.)*k; g.b(x+math.cos(a)*q,y+math.sin(a)*q,max(.2,(1.9-q*.72))*k,.42,.42,.2,('zloto','czer','pturkus','zlotoc','ppurpura','p2plyt','zloto')[i%7])
    g.b(x+.2*k,y,2.*k,1.1*k,1.1*k,.4*k,'zlotoc'); [g.b(x+.2*k+u*.45*k,y+v*.45*k,2.4*k,.24*k,.24*k,.5*k,'zloto') for u in(-1,1) for v in(-1,1)]
def kufer(g,x,y,rot=0):                               # otwarty kufer pełen złota
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,2.8,1.8,1.3,'skrzynia'); [g.b(q,0,-.01,.3,1.9,1.36,'zloto') for q in(-1.1,1.1)]; g.b(0,0,1.2,2.4,1.4,.4,'zloto'); g.b(-.5,.1,1.5,.9,.8,.35,'zloto'); g.b(.6,-.2,1.5,.4,.4,.4,'czer'); g.b(.1,-.3,1.55,.35,.35,.35,'pturkus')
        g.b(0,.95,1.3,2.8,.4,1.6,'wieko'); g.b(0,1.,2.8,2.9,.6,.3,'skrzynia'); g.b(0,-.95,.7,.5,.16,.5,'zloto')
def sezam(g,x,y,k=1.):                                # zamknięte skalne drzwi z wykutym kotem
    g.obj()
    for i in range(6): r=(9.6-i*.7)*k; g.b(x+(i%2)*.2,y+.9,i*1.25*k,r,2.8*k,1.27*k,('pskala','pskalaj','pskalac')[i%3])
    g.b(x,y+.9,7.5*k,4.*k,2.*k,.8*k,'pskalaj'); g.b(x,y-.5*k,0,5.4*k,.6*k,5.4*k,'pskalac'); g.b(x,y-.5*k,5.4*k,3.8*k,.6*k,.8*k,'pskalac'); g.b(x,y-.8*k,0,2.3*k*2,.4*k,5.*k,'p2plytc'); g.b(x,y-1.02*k,0,.16,.1,5.*k,'tusz')
    # głowa kota: uszy, złote oko, opaska, wąsy
    g.b(x,y-1.05*k,2.1*k,3.*k,.24*k,2.4*k,'pskala'); g.b(x,y-1.2*k,2.2*k,2.6*k,.24*k,1.8*k,'p2plyt'); [g.b(x+q*.95*k,y-1.2*k,4.*k,.7*k,.24*k,.5*k,'p2plyt') for q in(-1,1)]; [g.b(x+q*1.1*k,y-1.2*k,4.5*k,.35*k,.24*k,.35*k,'p2plyt') for q in(-1,1)]; g.b(x,y-1.36*k,2.3*k,1.3*k,.2*k,.7*k,'p2plytc'); g.b(x,y-1.5*k,2.8*k,.4*k,.14*k,.26*k,'p2lotos'); g.b(x-.62*k,y-1.36*k,3.2*k,.56*k,.14*k,.5*k,'zloto'); g.b(x-.62*k,y-1.44*k,3.2*k,.16*k,.1,.5*k,'tusz'); g.b(x+.62*k,y-1.36*k,3.05*k,.8*k,.14*k,.7*k,'tusz'); g.b(x,y-1.34*k,3.7*k,2.6*k,.12*k,.16*k,'tusz')
    for q in(-1,1): g.b(x+q*3.3*k,y-.8*k,0,1.*k,1.*k,3.*k,'p2plytc'); g.b(x+q*3.3*k,y-.8*k,3.*k,1.3*k,1.3*k,.3*k,'zloto'); g.b(x+q*3.3*k,y-.8*k,3.3*k,.8*k,.8*k,.8*k,'swiatlo','glow')
def posag(g,x,y,rot=0):                               # kamienny kot z dzbanem na głowie
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,2.6,2.6,.8,'p2plytc'); g.b(0,0,.8,2.2,2.2,.2,'p2kaf'); g.b(0,.1,1.,1.8,1.6,1.6,'pskala'); [g.b(q*.7,-.7,1.,.6,.9,.6,'pskalaj') for q in(-1,1)]; [g.b(q*1.1,-.2,1.3,.5,.7,1.4,'pskalaj') for q in(-1,1)]
        g.b(0,-.1,2.5,2.2,1.4,1.3,'pskalaj'); g.b(0,-.75,2.6,1.1,.4,.5,'pskala'); [g.b(q*.5,-.84,3.1,.4,.1,.36,'zloto') for q in(-1,1)]; [g.b(q*.5,-.9,3.1,.12,.06,.36,'tusz') for q in(-1,1)]; g.b(0,-.98,2.95,.26,.08,.16,'p2lotos'); [g.b(q*.85,-.2,3.7,.6,.5,.4,'pskalaj') for q in(-1,1)]; [g.b(q*.95,-.2,4.1,.3,.4,.35,'pskalaj') for q in(-1,1)]
    dzbanZ(g,x,y,3.8,.95,'pturkus')
def koksownik(g,x,y):                                 # miska z ogniem na trójnogu
    g.obj(); [g.b(x+math.cos(a)*.6,y+math.sin(a)*.6,0,.24,.24,1.8,'zlotoc') for a in(.5,2.6,4.7)]; g.b(x,y,1.6,1.9,1.2,.5,'zloto'); g.b(x,y,1.6,1.2,1.9,.5,'zloto'); g.b(x,y,2.1,1.1,1.1,.5,'swiatlo','glow'); g.b(x+.1,y,2.6,.6,.6,.6,'swiatlo','glow'); g.b(x,y,3.2,.3,.3,.4,'zloto','glow'); g.swiatlo(x,y,5.)
ZIE=('p2pias p2piasc ppiasekj p2traw p2trawc p2plyt p2plytc p2kaf ppurpura pindygo zloto','p2piasc p2plyt p2plytc p2kaf ppurpura pindygo zloto','ppiasekc','p2trawc',['swiatlo'],'p2woda p2wodaj')
def rdzen(f,r):                                         # rzecz ze ściany krainy zatrzymuje tylko środkiem, żeby nie zatykała wąskich przejść
    import swiat
    def d(g,x,y):
        n=len(swiat.KL); f(g,x,y); q=[(max(-r,min(k[0],k[3])),max(-r,min(k[1],k[4])),k[2],min(r,max(k[0],k[3])),min(r,max(k[1],k[4])),*k[5:]) for k in swiat.KL[n:]]
        swiat.KL[n:]=[k if k[0]<k[3] and k[1]<k[4] else (0,0,5,.1,.1,5.1,*k[6:]) for k in q]
    return d
def atlas(rz0):
    rz=lambda n,*fs,**k:rz0(n,*[rdzen(f,1.25 if n=='drzewo' else .7) if n in('drzewo','niski') else f for f in fs],**k)
    A=lambda f,*a,**k:lambda g,x,y:f(g,x,y,*a,**k)
    rz('drzewo',*[A(palma,h) for h in(8.,9.4,10.6)],*[A(daktylowiec,h) for h in(5.4,6.2)],*[A(ostaniec,h) for h in(5.,6.5,8.)]); rz('niski',*[A(krzak,h) for h in(1.2,1.6,1.6)],A(agawa,1.3),A(glaz,1.),A(glaz,1.3),A(palki,2.,6))
    rz('palma',A(palma,8.6),A(daktylowiec,5.8)); rz('krzak',*[A(krzak,1.5)]*2); rz('agawa',A(agawa,1.2),A(agawa,1.5)); rz('glaz',A(glaz,1.),A(glaz,1.4)); rz('ostaniec',A(ostaniec,5.),A(ostaniec,6.5)); rz('trawka',*[trawka]*4); rz('palki',*[A(palki,2.,5)]*3); rz('lotos',lotos,A(lotos,False),dz=.45)
    rz('kwiat',*[(lambda c:lambda g,x,y:g.kwiat(x,y,c))(c) for c in('p2lotos','zloto')])
    rz('namiot',A(namiot,'pturkus',1.),A(namiot,'czer',.95)); rz('namiotP',A(namiot,'ppurpura',1.12)); rz('pawilon',A(pawilon,.8)); rz('fontanna',fontanna); rz('studnia',studnia); rz('siodlo',siodlo); rz('stolik',stolik)
    rz('stragan',A(straganik,'czer','pterakj'),A(straganik,'pturkus','p2lotos'),A(straganik,'ppurpura','zloto')); rz('slupek',slupek); rz('worki',worki); rz('skrzynka',skrzynka); rz('poduszka',A(poduszka,'p2lotos'),A(poduszka,'pturkus'))
    rz('dywanL',*[A(dywan,4.4,3.,c,r) for c,r in((WZD[0],0),(WZD[1],90),(WZD[2],0),(WZD[3],90))]); rz('dzban',A(dzban,.9,'pterak'),A(dzban,1.1,'pturkus'),A(dzban,1.,'pterakc'))
    rz('rolki',A(rolki,0),A(rolki,90)); rz('rolka',*[lambda g,x,y,c=c,r=r:(g.obj(),rolka(g,x,y,3.6,c,r)) for c,r in((WZD[0],0),(WZD[1],90),(WZD[2],20))]); rz('beczkaR',beczkaR); rz('wieszak',*[A(wieszak,c,r) for c,r in((WZD[0],0),(WZD[1],0),(WZD[2],90),(WZD[3],-18))]); rz('sterta',A(sterta,7),A(sterta,4)); rz('waga',waga); rz('szyld',A(szyld,'czer'),A(szyld,'pturkus'))
    rz('stosDz',A(stosDz,3),A(stosDz,2)); rz('dzbanW',A(dzbanW,1.),A(dzbanW,.8,('pturkus','pturkusj','p2plyt')),A(dzbanW,.72,('pterakc','pterak','zloto'),True)); rz('skorupy',*[skorupy]*3); rz('skarb',A(skarb,1.),A(skarb,.6)); rz('kufer',A(kufer,14),A(kufer,75)); rz('sezam',A(sezam,1.)); rz('posag',A(posag,20),A(posag,60)); rz('koksownik',koksownik)
BIOM=dict(ziemia=ziemia,spod=spod,woda=['p2woda','p2woda','p2woda','p2wodaj'],brzegwody=brzeg,wejscie=wejscie,drobne=drobne,fuga='ppiasekc',kreska='ppiasekc',rozstaw=4.2,drzewa=[(1,wysokie)],niskie=[(1,niskie)])
WIDOK=(18,16)
if __name__=='__main__': U.sprawdz(); print('grup',sum(len(U.gdzie(z)) for z in KTO),'potworów',sum(len(U.gdzie(z))*n for z,n in KTO.items()),'suchych kratek',sum(c not in' ~' for r in U.z for c in r)); U.zapisz(KLIENT+'/UkladPus2.luau')
