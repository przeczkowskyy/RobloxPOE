# Pustynia 1: szepczące wydmy (WHISPERING DUNES). Południe, złote fale piasku, żebra i czaszki olbrzymów, wraki wozów, zasypane kolumny; pod spodem jaskinia z solą i korzeniami.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad(40,32); U.zejscia=True
# polany: a brama, b wraki karawany, c galeria żeber, d wzgórze wiatrowskazów, e zatopiona kolumnada (skrzynia strzeżona), f ogród kaktusów (ślepy), g misa czaszki (ołtarzyk), h ruchome piaski,
# i rozstaje, j arena czerwia, k gejzery, l ukryta spiżarnia za murem, m wielka łapa (ślepy), n mielizna rekinów, s zaułek z dziurą (ślepy), t porzucony stragan (ślepy), o i p jaskinia pod piaskiem
POLA='''
2  f4-9 m14-18 t23-24 j30-34
3  f3-10 m13-19 t22-25 j28-36
4  f3-10 m13-20 t22-25 j27-37
5  f3-10 m14-20 t22-23 j27-37
6  f4-9 g15-16 n21-24 j27-37
7  d5-6 g11-18 n20-25 j27-37
8  d3-8 g10-18 n20-25 j27-37
9  d2-9 g10-19 n20-25 j27-37
10 d2-9 g10-19 n20-25 j28-36
11 d2-8 g10-18 n20-25 j29-35
12 d2-7 g11-18 n21-24 k31-32
13 d3-6 g12-17 n22-23 k30-35
14 d4-5 i22-27 k30-36
15 b3-7 e14-19 i22-28 k30-37
16 b2-8 e12-20 i22-28 k29-37
17 b2-8 l10-10 e12-20 i21-28 k29-36
18 b2-8 l9-10 e12-20 i21-25
19 b2-8 l10-10 e12-20 i22-25
20 b2-8 e12-20 i22-25
21 b3-7 s9-11 e13-19 i23-24
22 b4-5 s8-11 e14-18 h22-25
23 a4-5 s9-11 c15-16 h20-25 o33-36
24 a3-7 s10-11 c13-17 h20-25 o32-37
25 a2-8 c10-18 h19-25 o32-37
26 a2-8 c9-18 h19-25 o35-36
27 a2-8 c9-18 h20-25 p31-36
28 a2-7 c10-17 h20-25 p31-37
29 a3-6 c11-16 h21-24 p32-36
'''
for w in POLA.split('\n'):
    q=w.split()
    for s in q[1:]:
        a,b=map(int,s[1:].split('-'))
        for i in range(a,b+1): U._d(s[0],i,int(q[0]))
# szlak karawan: brama, wraki, wiatrowskazy, czaszka, mielizna, rozstaje, gejzery, arena; druga droga przez żebra i ruchome piaski
U.droga([(3,27),(5,24),(4.6,20),(5,16),(4.6,12.5),(6,9.5),(10,9.6),(14,9.6),(19,9.6),(22,10),(22.6,13.5),(24.5,16.4),(29,16.6),(31.6,14.6),(31.5,11)])
U.droga([(3,27),(8,26.4),(13,26.4),(18,25.5),(22.6,24.4),(23.5,21),(24,17)]); U.droga([(15.5,26),(15.6,22),(16,18),(20.5,17.6),(24,17)])
U.droga([(5.6,10),(5.6,6),(6.5,4)]); U.droga([(15.4,9),(15.5,4)]); U.droga([(22.6,8),(22.6,4)]); U.droga([(11,26),(10.5,23)])
for z,i,j in [('S',3,27),('M',32,6),('L',9,18),('H',10,19),('D',10,22),('U',34,23),('Z',36,28),('H',31,28),
    ('Q',7,17),('k',24,3),
    ('C',4,3),('C',17,2),('C',36,14),('C',20,28),('E',16,18),('A',14,10),
    ('h',2,20),('h',8,11),('h',10,5),('h',25,8),('h',28,15),('h',11,29),('h',35,17),('h',18,12),('h',24,28),('h',32,24),
    ('r',4,21),('r',12,25),('r',17,7),('r',26,16),('r',34,25),
    ('p',3,10),('p',14,28),('p',19,18),('p',33,16),
    ('b',22,8),('b',24,11),('b',22,26),('b',11,12),
    ('o',7,20),('o',13,20),('o',17,11),('o',32,14),
    ('s',7,3),('s',7,12),('s',24,19),('s',17,28),
    ('e',9,4),('e',16,27),('e',19,15),('e',34,28),
    ('f',5,5),('f',17,4),('f',23,4),('f',35,15),
    ('g',11,8),('g',23,24),('g',4,17),
    ('N',15,4),('N',25,17),('N',6,9)]: U.daj(z,i,j)
KTO=dict(r=4,p=2,b=2,o=2,s=2,e=2,f=3,g=3,N=1)
# ---------- wygląd ----------
SX,SY=U.kol*2,U.wier*2; JAMA='op'
KRAT=[(i*4+2-SX,SY-j*4-2,U.p[j][i]) for j in range(U.wier) for i in range(U.kol) if U.p[j][i]!=' ']
def blizej(x,y): return min(KRAT,key=lambda q:(q[0]-x)**2+(q[1]-y)**2)[2]   # przy której polanie leży to miejsce
def KR(i,j): return i*4+2-SX,SY-j*4-2
ARENA=KR(32,6)
PIACHY=[(*KR(21.4,24.6),4.6),(*KR(23.4,27),3.6),(*KR(24,18.2),3.4)]                # ruchome piaski: środek i promień; te same liczby ma Pus1.luau
GEJZERY=[KR(31.4,15.4),KR(34.4,14.1),KR(34.6,16.2),KR(32.6,13.4),KR(12.6,8.2),KR(16.6,12),KR(5,11.6),KR(22.4,12)]   # tak samo gejzery
def fala(x,y): return math.sin((x*.34+y*.94)*.62+1.5*math.sin((x*.94-y*.34)*.13)+.9*math.sin(x*.21))       # zmarszczki na piasku: grzbiety biegną tak samo jak wydmy
def dysk(g,x,y,z,w,h,c,kind='plain'):
    g.b(x,y,z,w,w*.5,h-.03,c,kind); g.b(x,y,z,w*.5,w,h-.015,c,kind); g.b(x,y,z,w*.8,w*.8,h,c,kind)
def ziemia(g,x,y):
    l=g.litera(x,y); s=g.odSzlaku(x,y); q=(int(x+200)//2+int(y+200)//2)%2
    if l in JAMA: return ('p1jamaj' if g.szum(x,y)>.4 else 'p1jama' if q else 'p1jamac'),(.1 if g.szum(x,y)>.4 else 0.)
    for a,b,r in PIACHY:                     # ruchome piaski: ciemniejsze kręgi coraz bliżej środka
        d=math.hypot(x-a,y-b)
        if d<r+.4: return ('p1cienc' if d<r*.2 else ('p1cien','ppiasekc')[int(d*.9)%2]),.1
    for a,b in GEJZERY:
        if math.hypot(x-a,y-b)<1.7: return 'p1cien',.1
    if l=='j':                               # arena: wielkie kręgi po czerwiu
        d=math.hypot(x-ARENA[0],y-ARENA[1])+.8*math.sin(math.atan2(y-ARENA[1],x-ARENA[0])*3)
        k=d%5.2
        return ('p1wydmac',.1) if k<.9 else ('p1wydmaj',.1) if k<1.7 else (('p1wydma' if q else 'ppiasek'),0.)
    if s<1.5: return 'p1ubite',.1
    if l=='e' and g.szum(x,y)>-.1: return ('pskalaj' if (int(x+200)//3+int(y+200)//3)%2 else 'pskala'),.1     # stara posadzka wychodzi spod piasku
    f=fala(x,y)
    return ('p1wydmaj' if f>.72 else 'p1wydma' if f>-.15 else 'ppiasek' if f>-.7 else 'p1wydmac'),0.
def spod(g,x,y):
    l=blizej(x,y)
    if l in JAMA: return 'p1jamad'
    f=fala(x,y); return 'p1wydmac' if f<.3 else 'p1wydma'
def odl(g,x,y):                            # ile klocków stąd do najbliższej podłogi
    G=type(g).podloga.__globals__; a,b=G['blok'](x,y); return float(G['D'][a,b]) if 0<=a<G['W_'] and 0<=b<G['H_'] else 9.
def wydma(g,x,y,h,k=1.,rot=None,c=('p1wydmac','p1wydma','p1wydmaj'),n=None,sc=False):      # wydma jak fala: grzbiet wygięty w sierp, stroma ściana i jęzor piasku patrzą na widza; sc = ściana krainy, nie wchodzi na podłogę
    g.obj(); n=n or max(5,int(8*k)); L=6.6*k/n; rot=45+g.R()*36-18 if rot is None else rot; f=g.R()*.5-.25; cr,sr=math.cos(math.radians(rot)),math.sin(math.radians(rot))
    wolno=lambda u,v:not sc or not g.podloga(x+cr*u-sr*v,y+sr*u+cr*v)
    with g.at(x,y,0,rot):
        for i in range(n):
            t=(i+.5)/n*2-1; q=max(0.,1-abs(t-f*(1-t*t))**2.1); e=h*(.16+.84*q**.8); u=t*3.3*k; s=-(1.25*t*t-.5)*k
            w=s-1.25*k*(1-.25*t*t); W=1.05*k*(1-.3*t*t)
            if wolno(u,s-W) and wolno(u,s+W): g.b(u,s,0,L+.02,2*W,e,c[1]); g.b(u,s+.25*k,e,L+.02,.95*k,.14,c[2])
            if wolno(u,s+1.5*k) and wolno(u,s+2.2*k): g.b(u,s+1.5*k,0,L+.02,1.7*k,e*.66,c[1])
            if wolno(u,w-.2*k): g.b(u,w,0,L+.02,.75*k,e*.36,c[0]); g.b(u,w,e*.36,L+.02,.5*k,.1,c[1])
        if k>.8:
            for z in(.52,.72): m=int(n*.22); u0=(-.1+f)*3.*k; g.b(u0,.5*k-1.08*k,h*z,(1.9-(z-.5)*3)*k,.12,.13,c[2])
def ostaniec(g,x,y,h,k=1.):                # skała w warstwy, szersza u góry
    g.obj(); W=2.5*k; z=0; i=0; r=g.R()*30-15
    with g.at(x,y,0,r):
        while z<h-.3:
            q=min(h-z,(.9,.5,1.1,.4,.8,.6)[i%6]); t=z/h; w=W*(1.12-.34*math.sin(t*2.6)+.1*(i%2)); c=('pskala','pskalac','pskala','pterakj','pskalaj','pskalac')[i%6]
            g.b((i%3-1)*.08,(i*7%3-1)*.08,z,w,w*.72,q+.01,c); g.b(0,0,z,w*.7,w,q,c); z+=q; i+=1
        g.b(.1,0,z,W*.62,W*.6,.26,'p1wydmaj')
def glaz(g,x,y,k=1.):
    g.obj(); a,b=g.los([('pskala','pskalaj'),('pskala','pskalaj'),('pskalac','pskala')]); g.b(x,y,0,1.7*k,1.4*k,.85*k,a); g.b(x+.25*k,y+.15*k,.85*k,1.*k,.9*k,.5*k,b); g.b(x-1.*k,y-.4*k,0,.7*k,.8*k,.5*k,a)
def kaktus(g,x,y,h=3.6,kw=True):           # wysoki kaktus z rękami, na czubku kwiat
    g.obj(); r=g.R()*40-20; w=.95
    with g.at(x,y,0,r):
        g.b(0,0,0,w,w,h,'p1kaktus'); g.b(0,0,h,w*.7,w*.7,.22,'p1kaktusj')
        for q in(-.25,.25): g.b(q,-w/2,.2,.12,.08,h-.3,'p1kaktusj'); g.b(w/2,q,.2,.08,.12,h-.3,'p1kaktusj')
        for s,z,e in((-1,h*.38,h*.36),(1,h*.52,h*.28)):
            g.b(s*.8,0,z,.9,.6,.6,'p1kaktus'); g.b(s*1.15,0,z,.62,.62,e+.6,'p1kaktus'); g.b(s*1.15,0,z+e+.6,.44,.44,.16,'p1kaktusj'); g.b(s*1.15,-.32,z+.2,.1,.06,e+.3,'p1kaktusj')
        if kw: g.b(0,0,h+.2,.7,.3,.22,'p1kwiat'); g.b(0,0,h+.2,.3,.7,.22,'p1kwiat'); g.b(0,0,h+.4,.26,.26,.14,'zloto')
def beczulek(g,x,y,k=1.,kw=True):          # okrągły kaktus jak poduszka na szpilki
    g.obj(); dysk(g,x,y,0,1.3*k,.3*k,'p1kaktusc'); dysk(g,x,y,.3*k,1.6*k,.6*k,'p1kaktus'); dysk(g,x,y,.9*k,1.1*k,.28*k,'p1kaktusj')
    for r in range(0,360,45): g.b(x+math.cos(math.radians(r))*.82*k,y+math.sin(math.radians(r))*.82*k,.5*k,.14,.14,.14,'p1kosc')
    if kw: g.b(x,y,1.16*k,.7*k,.36*k,.2,'p1kwiat'); g.b(x,y,1.16*k,.36*k,.7*k,.2,'p1kwiat'); g.b(x,y,1.3*k,.24*k,.24*k,.16,'zloto')
def opuncja(g,x,y,k=1.):                   # kaktus z placków
    g.obj()
    with g.at(x,y,0,g.R()*70-35,k):
        for a,b,z,w,h in((0,0,0,1.1,1.1),(-.62,.1,.8,.9,.95),(.6,-.1,.7,1.,1.),(.1,0,1.1,.8,.9),(1.05,0,1.5,.6,.65)): g.b(a,b,z,w,.42,h,'p1kaktus' if z<1 else 'p1kaktusj'); g.b(a,b,z+h-.02,w*.6,.34,.14,'p1kaktusj')
        for a,z in((-.7,1.86),(.2,2.1),(1.05,2.2)): g.b(a,0,z,.26,.26,.24,'p1kwiat')
def sucharek(g,x,y,k=1.):                  # suchy krzak
    g.obj(.3); 
    for i in range(6): r=math.radians(i*60+g.R()*30); g.b(x+math.cos(r)*.32*k,y+math.sin(r)*.32*k,.0,.12,.12,.5*k,'p1cienc'); g.b(x+math.cos(r)*.55*k,y+math.sin(r)*.55*k,.42*k,.12,.12,.45*k,'ppien')
def trawka(g,x,y):                         # kępka suchej trawy
    g.obj(.3); c=g.los(['pskalac','p1cien','ppalma'])
    for a,b,h in((0,0,.7),(.26,.1,.5),(-.24,.12,.55),(.06,-.24,.4)): g.b(x+a,y+b,0,.14,.14,h,c)
def kamyki(g,x,y):
    g.obj(.3)
    for i in range(3): g.b(x+(g.R()-.5)*1.2,y+(g.R()-.5)*1.2,0,.34,.3,.2,g.los(['pskala','pskalac','pskalaj']))
def kostka(g,x,y):                         # mała kość na piasku
    g.obj(.3)
    with g.at(x,y,0,g.R()*180): g.b(0,0,0,.9,.18,.16,'p1kosc'); [g.b(q*.48,e,0,.24,.22,.2,'p1kosc') for q in(-1,1) for e in(-.12,.12)]
def zebra(g,x,y,rot=0,n=4,h=5.,w=6.4,od=2.2):       # wielkie żebra: przechodzi się między nimi, łuki spotykają się wysoko nad ścieżką
    g.obj()
    with g.at(x,y,0,rot):
        for i in range(n):
            a=(i-(n-1)/2)*od; e=h*(1-.12*abs(i-(n-1)/2)); W=w/2*(1-.06*abs(i-(n-1)/2)); u=i*37%3
            for s in(-1,1):
                if (i*2+s)%7==5: M=4          # jedno żebro złamane
                else: M=8
                for m in range(M):
                    t=m/7*1.42; g.b(a,s*W*math.cos(t)**.8,e*math.sin(t)-.1,.62-.035*m,.95-.05*m,e*.21,'p1kosc' if m%2 or m>5 else 'p1koscc')
                g.b(a,s*W,0,1.1,1.25,.3,'p1wydmac')
def kregoslup(g,x,y,rot=0,n=6):            # kręgi wystające z piasku
    g.obj()
    with g.at(x,y,0,rot):
        for i in range(n): z=.5*math.sin(i/(n-1)*3.14)+.05; g.b((i-(n-1)/2)*1.15,0,0,.85,1.1,z+.55,'p1koscc'); g.b((i-(n-1)/2)*1.15,0,z+.5,.5,.42,.7,'p1kosc'); [g.b((i-(n-1)/2)*1.15,q*.75,z+.2,.4,.6,.24,'p1kosc') for q in(-1,1)]
def czaszka(g,x,y,k=1.,rot=0,rogi=True):   # czaszka olbrzyma: oczodoły, nos, zęby i zakręcone rogi
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,.6,0,3.8,3.,2.3,'p1kosc'); g.b(0,.6,2.3,3.2,2.5,.6,'p1kosc'); g.b(0,.8,2.9,2.2,1.7,.34,'p1kosc'); g.b(0,-1.4,0,2.5,1.9,1.35,'p1kosc'); g.b(0,-1.3,1.35,1.7,1.5,.4,'p1koscc')
        for s in(-1,1):
            g.b(s*1.02,-.98,1.05,1.12,.3,1.1,'tusz'); g.b(s*1.02,-1.02,2.1,1.4,.34,.28,'p1koscc'); g.b(s*.34,-2.38,.72,.34,.1,.42,'tusz'); g.b(s*1.92,.3,.9,.3,1.4,.9,'p1koscc')
            if rogi:
                for i in range(6): t=i/5; g.b(s*(1.9+1.9*math.sin(t*2.2)),.9-t*.7,2.+1.9*t*t+.3*t,.95-.1*i,.9-.1*i,.85-.06*i,'p1koscd' if i%2 else 'p1koscc')
        for i in range(5): g.b(-.95+i*.48,-2.36,0,.3,.2,.42,'papier')
        g.b(1.86,.8,0,.2,2.2,.5,'p1wydmac'); g.b(0,-1.2,2.86,.5,.12,.1,'p1koscd')
def kolo(g,x,y,rot=0,k=1.,z=0,lez=False):  # koło wozu: wbite w piasek albo leżące
    g.obj()
    with g.at(x,y,z,rot,k):
        if lez: dysk(g,0,0,.02,2.5,.3,'wieko'); dysk(g,0,0,.1,1.7,.26,'p1wydmac'); g.b(0,0,.1,2.2,.24,.3,'skrzynia'); g.b(0,0,.1,.24,2.2,.3,'skrzynia'); g.b(0,0,.1,.6,.6,.4,'pskalac'); return
        for a,b,w,h in((0,1.02,1.2,.26),(0,-1.02,1.2,.26),(.95,0,.26,1.2),(-.95,0,.26,1.2),(.66,.72,.42,.42),(-.66,.72,.42,.42),(.66,-.72,.42,.42),(-.66,-.72,.42,.42)): g.b(a,0,1.05+b-h/2,w,.34,h,'wieko')
        g.b(0,0,.2,.18,.26,1.7,'skrzynia'); g.b(0,0,.96,1.8,.26,.18,'skrzynia'); g.b(0,0,.8,.5,.44,.5,'pskalac')
def dzban(g,x,y,k=1.,c=None,pek=False):
    a,b=c or g.los([('pterak','pterakj'),('pturkus','pturkusj'),('pindygoj','pkosc'),('pterakc','pterak')]); g.obj(); dysk(g,x,y,0,.8*k,.3*k,a); dysk(g,x,y,.3*k,1.15*k,.6*k,a); dysk(g,x,y,.5*k,1.2*k,.16*k,b); dysk(g,x,y,.9*k,.8*k,.2*k,a)
    if not pek: g.b(x,y,1.1*k,.46*k,.46*k,.24*k,a); dysk(g,x,y,1.3*k,.74*k,.16*k,b)
    else: g.b(x,y,1.06*k,.5*k,.5*k,.04,'tusz')
def skrzynki(g,x,y,rot=0):                 # rozsypany towar
    g.obj()
    with g.at(x,y,0,rot):
        g.b(-.6,0,0,1.3,1.2,1.1,'wieko'); g.b(-.6,0,.45,1.36,1.26,.16,'skrzynia'); g.b(.8,.2,0,1.1,1.,.8,'skrzynia'); g.b(.8,.2,.8,1.,.9,.1,'wieko'); g.b(-.4,.1,1.1,1.,.95,.8,'wieko'); g.b(-.4,.1,1.42,1.06,1.,.14,'skrzynia')
        g.b(.7,-1.,0,.7,.55,.24,'p1kwiat'); g.b(1.4,-.8,0,.34,.34,.34,'zloto'); g.b(-.5,-1.1,0,.9,.3,.3,'pturkus')
def woz(g,x,y,rot=0,c=('pturkus','papier'),styl=0):     # wrak kupieckiego wozu: podarta buda w pasy, jedno koło obok, przód wryty w piasek
    g.obj()
    with g.at(x,y,0,rot):
        for i in range(6): u=-2.5+i; g.b(u,0,.75-.11*i,1.02,2.6,.34,'wieko' if i%2 else 'skrzynia'); [g.b(u,s*1.34,1.-.11*i,1.02,.2,.75,'skrzynia') for s in(-1,1)]
        for s in(-1,1):                      # koła tylne stoją, przednie zapadły się w piach
            for a,b,w,h in((0,.95,1.1,.24),(0,-.95,1.1,.24),(.88,0,.24,1.1),(-.88,0,.24,1.1),(.6,.66,.4,.4),(-.6,.66,.4,.4),(.6,-.66,.4,.4),(-.6,-.66,.4,.4)): g.b(-1.7+a,s*1.62,1.02+b-h/2,w,.28,h,'pien')
            g.b(-1.7,s*1.62,.86,1.6,.2,.16,'pien'); g.b(-1.7,s*1.62,.2,.16,.2,1.6,'pien'); g.b(-1.7,s*1.7,.8,.4,.3,.4,'pskalac')
            g.b(1.9,s*1.62,0,1.3,.26,.5,'pien')
        for i in range(5):                   # obręcze budy; na dwóch zostało płótno
            u=-2.4+i*1.15; z=1.5-.12*i; pl=i in((0,1,2),(0,1,4),(1,2))[styl]
            for s in(-1,1): g.b(u,s*1.28,z,.2,.2,1.3,'ppien'); g.b(u,s*.9,z+1.25,.2,.8,.2,'ppien')
            g.b(u,0,z+1.42,.2,1.5,.2,'ppien')
            if pl:
                q=c[i%2]; g.b(u+.1,0,z+1.52,1.14,1.6,.18,q); [g.b(u+.1,s*1.06,z+1.2,1.14,.7,.24,q) for s in(-1,1)]; g.b(u+.1,1.36,z+.2,1.14,.16,1.2,q); g.b(u+.1,-1.36,z+.55 if i%2 else z+.2,1.14,.16,.85 if i%2 else 1.2,q)
        g.b(3.2,.3,0,2.2,.24,.3,'pien'); g.b(1.4,0,.3,2.6,3.6,.34,'p1wydma'); g.b(2.2,-.4,.3,1.8,2.6,.62,'p1wydma')
def wiatrowskaz(g,x,y,h=6.,c=None,rot=20): # tyczka ze szmatami, które ciągną z wiatrem
    c=c or g.los([('czer','papier'),('pturkus','papier'),('pindygoj','zloto'),('p1kwiat','papier')]); g.obj(); g.b(x,y,0,1.1,1.1,.4,'pskala'); g.b(x,y,0,.3,.3,h,'ppien'); g.b(x,y,h,.44,.44,.3,'p1kosc')
    with g.at(x,y,0,rot):
        for n,(z,L) in enumerate(((h-.75,5),(h-1.9,4),(h-3.,3))):
            for i in range(L): g.b(.55+i*.62,math.sin(i*1.4+n)*.16,z-.05*i*i*.5+.1*math.sin(i*2+n),.66,.16,.66-.09*i,c[(i+n)%2])
def kolumna(g,x,y,h=5.,rot=0,glow=False):  # zasypana kolumna z głowicą, trochę przekrzywiona
    g.obj(); n=max(1,int((h-1.)/1.1)); e=(h-1.)/n; p=.1*rot
    dysk(g,x,y,0,2.6,.34,'p1wydmac')
    for i in range(n): dysk(g,x+p*i,y,i*e,1.5-(.06 if i%2 else 0),e+.01,'pskalaj' if i%2 else 'pkosc'); [g.b(x+p*i+q*.4,y-.76,i*e+.12,.12,.08,e-.2,'pskalac') for q in(-1,1)]
    X=x+p*n; z=h-1.; dysk(g,X,y,z,1.8,.3,'pskalac'); g.b(X,y,z+.3,2.2,2.2,.4,'pskalaj'); g.b(X,y,z+.7,1.6,1.6,.2,'pturkus')
def kolumnal(g,x,y,rot=0,n=4):             # kolumna leżąca w kawałkach
    g.obj()
    with g.at(x,y,0,rot):
        for i in range(n): u=(i-(n-1)/2)*1.35+(.4 if i==n-1 else 0); c='pkosc' if i%2 else 'pskalaj'; [g.b(u,0,(1.5-d)/2-.2,1.2,w,d,c) for w,d in((1.5,.8),(.8,1.5),(1.2,1.2))]
        g.b((n+.6)*.72,.1,0,.6,2.,1.7,'pskalac')
def luk(g,x,y,h=6.,rot=0):                 # ułamany łuk świątyni
    g.obj()
    with g.at(x,y,0,rot):
        for s,e in((-1,h),(1,h*.62)):
            for i in range(int(e/1.05)): g.b(s*2.4,0,i*1.05,1.5-(.1 if i%2 else 0),1.5-(.1 if i%2 else 0),1.06,'pskalaj' if i%2 else 'pskala')
        g.b(-1.7,0,h-.6,3.,1.6,.8,'pskalac'); g.b(-1.2,0,h+.2,2.2,1.4,.5,'pskalaj'); g.b(-2.,-.84,h-.44,1.4,.1,.5,'pturkus')
def tabliczka(g,x,y,rot=0,znak=0):         # drewniana tabliczka z rysunkiem zamiast napisu: łapa, czaszka, strzałka, ryba
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,.26,.26,1.9,'ppien'); g.b(0,-.1,1.05,1.9,.22,1.15,'wieko'); g.b(0,-.12,1.1,1.7,.24,.12,'skrzynia'); g.b(.78,-.1,2.1,.3,.2,.2,'wieko')
        q=((0,1.42,.5,.36),(-.42,1.76,.2,.2),(0,1.86,.2,.2),(.42,1.76,.2,.2)) if znak==0 else ((0,1.6,.7,.42),(0,1.36,.4,.3)) if znak==1 else ((-.1,1.55,.9,.2),(.35,1.42,.2,.46),(.55,1.55,.24,.2)) if znak==2 else ((-.1,1.5,.8,.34),(.5,1.4,.2,.54))
        for a,z,w,h in q: g.b(a,-.24,z,w,.08,h,'tusz')
        if znak==1: [g.b(a,-.3,1.72,.16,.06,.16,'wieko') for a in(-.16,.16)]
def slup(g,x,y):                           # drogowskaz na rozstajach: za dużo desek, każda w inną stronę
    g.obj(); g.b(x,y,0,1.6,1.6,.5,'pskala'); g.b(x,y,.5,.5,.5,7.2,'ppien'); g.b(x,y,7.6,.8,.8,.24,'p1kosc')
    for i,(z,r,c) in enumerate(((6.4,-20,'pturkus'),(5.3,195,'wieko'),(4.2,-65,'czerc'),(3.2,110,'wieko'),(2.2,-8,'pindygoj'))):
        with g.at(x,y,z,r): g.b(1.3,0,0,2.6,.26,.8,c); g.b(2.75,0,.16,.4,.24,.48,c); g.b(1.2,-.16,.34,1.4,.08,.14,'papier'); g.b(1.2,.16,.34,1.4,.08,.14,'papier')
def pomost(g,x,y,rot=0):                   # pomost rybacki na środku pustyni, z wędką
    g.obj()
    with g.at(x,y,0,rot):
        for i in range(8): g.b(-2.8+i*.8,0,.75,.74,2.,.2,'wieko' if i%3 else 'skrzynia')
        for u in(-2.8,0,2.6): [g.b(u,s*.9,0,.34,.34,1.5,'ppien') for s in(-1,1)]
        g.b(2.4,-.5,.95,.7,.7,.7,'pturkus'); g.b(2.4,-.5,1.65,.74,.74,.1,'papier')
        for i in range(6): g.b(3.+i*.5,.4,1.1+i*.42,.6,.14,.2,'ppien')
        g.b(5.7,.4,.5,.06,.06,2.8,'papier'); g.b(5.7,.4,.2,.3,.3,.34,'czer')
def lapa(g,x,y,k=1.,rot=0):                # wielka koścista łapa wystaje z piasku
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,2.4,1.4,2.,'p1koscc'); g.b(0,0,2.,3.2,1.5,.9,'p1kosc')
        for i in range(4):
            u=-1.35+i*.9; e=(1.5,2.1,2.,1.4)[i]; g.b(u,0,2.9,.66,.8,e*.5,'p1kosc'); g.b(u,-.12,2.9+e*.5,.72,.86,.18,'p1koscd'); g.b(u,-.3,3.08+e*.5,.6,.7,e*.45,'p1kosc'); g.b(u,-.85,3.+e*.95,.44,.8,.4,'p1koscc'); g.b(u,-1.3,2.7+e*.95,.3,.34,.5,'p1koscd')
        g.b(-1.9,-.2,1.2,.8,.7,.6,'p1kosc'); g.b(-2.35,-.4,1.6,.4,.5,.9,'p1kosc'); dysk(g,0,0,0,4.4,.5,'p1wydmac')
def stragan(g,x,y,rot=0):                  # porzucony stragan w pasy
    g.obj()
    with g.at(x,y,0,rot):
        for a in(-1.9,1.9): [g.b(a,b,0,.26,.26,3.4 if b>0 else 2.8,'ppien') for b in(-1.,1.)]
        for i in range(6): g.b(-2.1+i*.84,-.1,3.1,.84,1.5,.2,'czer' if i%2 else 'papier'); g.b(-2.1+i*.84,.9,3.4,.84,1.1,.2,'czer' if i%2 else 'papier'); g.b(-2.1+i*.84,-1.2,2.75,.84,.9,.2,'czer' if i%2 else 'papier'); g.b(-2.1+i*.84,-1.7,2.3,.84,.12,.5,'czer' if i%2 else 'papier')
        g.b(0,-.5,0,4.,1.2,1.1,'wieko'); g.b(0,-.5,1.1,4.3,1.5,.16,'skrzynia')
        for a,c in((-1.5,'pterak'),(-.7,'pturkus'),(1.4,'zloto')): g.b(a,-.5,1.26,.5,.5,.5,c); g.b(a,-.5,1.76,.3,.3,.16,c)
def palma(g,x,y,h=5.,sucha=False):         # palma z kokosami
    g.obj(); n=6; p=(g.R()-.5)*1.4
    for i in range(n): g.b(x+p*(i/n)**2,y,i*h/n,.72-.05*i,.72-.05*i,h/n+.03,'ppien' if i%2 else 'p1cienc')
    X=x+p; a,b=('p1cien','pskalac') if sucha else ('ppalma','ppalmac')
    for r in range(0,360,45):
        with g.at(X,y,h,r+10): g.b(.7,0,.1,1.4,.6,.2,a); g.b(1.7,0,-.1,1.,.7,.2,b if r%90 else a); g.b(2.35,0,-.5,.6,.5,.46,b)
    g.b(X,y,h+.1,.8,.8,.36,a); [g.b(X+math.cos(r)*.45,y+math.sin(r)*.45,h-.35,.4,.4,.4,'p1cienc') for r in(0.,2.1,4.2)]
def wiatrnia(g,x,y,h=9.):                  # wieża z desek na wzgórzu: wielki rękaw na wiatr
    g.obj(); 
    for a,b in((-1.5,-1.5),(1.5,-1.5),(-1.5,1.5),(1.5,1.5)):
        for i in range(5): g.b(x+a*(1-.1*i),y+b*(1-.1*i),i*h*.13,.36,.36,h*.13+.05,'ppien')
    for z in(.2,.42): g.b(x,y-1.5*(1-.4*z),h*z,3.*(1-.4*z)+.4,.22,.26,'wieko'); g.b(x+1.5*(1-.4*z),y,h*z,.22,3.*(1-.4*z)+.4,.26,'wieko')
    g.b(x,y,h*.65,3.,3.,.3,'skrzynia'); g.b(x,y,h*.65,.4,.4,h*.42,'ppien'); g.b(x,y,h*1.07,.7,.7,.4,'zloto')
    with g.at(x,y,h*.92,20):
        for i in range(7): w=1.7-.15*i; g.b(.9+i*.75,.12*math.sin(i*1.3),-.06*i*i*.4-w/2+.6,.78,w,w,'czer' if i%2 else 'papier')
def dziob(g,x,y,k=1.,rot=0):               # skalna brama: dwie skały oparte o siebie, dziura patrzy na polanę
    g.obj()
    with g.at(x,y,0,rot,k): g.b(-2.,0,0,1.8,2.2,3.4,'pskala'); g.b(2.,0,0,1.7,2.2,2.8,'pskalac'); g.b(0,0,2.8,4.6,2.,1.2,'pskala'); g.b(.4,.1,4.,3.,1.6,.6,'pskalaj'); g.b(0,.5,0,2.4,1.,2.8,'tusz')
def krater(g,x,y):                         # wylot gejzeru: niski wianek z ziemi
    g.obj(.3)
    for i in range(10): r=math.radians(i*36); g.b(x+math.cos(r)*1.25,y+math.sin(r)*1.25,0,.6,.6,.2+.12*(i%3),'p1cien' if i%2 else 'pskalac')
def brzegpiachu(g,x,y,r):                  # kamyki, deski i kość dookoła ruchomych piasków, żeby było je widać z daleka
    for i in range(int(r*3)):
        a=i*6.283/int(r*3)+.2; X,Y=x+math.cos(a)*(r+.5),y+math.sin(a)*(r+.5)
        if not g.podloga(X,Y): continue
        g.obj(.3); g.b(X,Y,0,.5,.4,.16+.1*(i%2),'pskalac' if i%3 else 'pskalaj')
# ---------- jaskinia ----------
def skalajamy(g,x,y,h,k=1.):               # ściana jaskini: ciemny blok w tarasy, na krawędziach sól
    g.obj(); r=g.R()*40-20
    with g.at(x,y,0,r): g.b(0,0,0,3.4*k,2.8*k,h*.55,'p1jamac'); g.b(.2,.1,h*.55,2.7*k,2.2*k,h*.3,'p1jama'); g.b(-.1,.2,h*.85,1.8*k,1.5*k,h*.15,'p1jamaj'); g.b(1.*k,-.9*k,h*.55,.5,.5,.35,'p1sol','glow') if g.R()<.5 else None
def stalagmit(g,x,y,h=3.,k=1.):
    g.obj(); n=5
    for i in range(n): w=1.5*k*(1-i/n*.82); dysk(g,x+(i%2-.5)*.1,y,i*h/n,w,h/n+.02,('p1jama','p1jamaj')[i%2])
    g.b(x,y,h,.24*k,.24*k,.3,'p1solj','glow')
def sol(g,x,y,k=1.,c=None):                # świecące kryształki soli
    a,b=c or g.los([('p1sol','p1solj'),('p1sol','p1solj'),('p1solr','p1solj')]); g.obj()
    for i in range(6):
        r=math.radians(i*66+g.R()*30); q=(0 if i==5 else .62)*k; e=(2.1 if i==5 else .7+g.R()*.8)*k
        with g.at(x+math.cos(r)*q,y+math.sin(r)*q,0,i*31): g.b(0,0,0,.56*k,.56*k,e,a,'glow' if i%2 else 'plain'); g.b(0,0,e,.32*k,.32*k,.28*k,b,'glow')
def korzen(g,x,y,h=2.4,rot=None):          # gruby korzeń wraca łukiem w ziemię
    g.obj(); rot=g.R()*180 if rot is None else rot
    with g.at(x,y,0,rot):
        for i in range(-4,5): z=h*(1-(i/4.2)**2); g.b(i*.78,.14*math.sin(i*1.7),max(0,z-.55),.86,.74,.72,'ppien' if i%2 else 'p1cienc')
        for u in(-3.1,3.1): g.b(u,0,0,1.2,1.1,.6,'p1cienc')
        g.b(1.2,-.5,h*.7,.2,.7,.2,'ppien'); g.b(-.9,.5,h*.8,.2,.8,.2,'ppien')
def korzenie(g,x,y,h=7.):                  # korzenie schodzą ze stropu
    g.obj(); r=g.R()*3
    for i in range(4):
        a=r+i*1.7
        for m in range(7): q=.35+.13*(6-m); g.b(x+math.cos(a+m*.22)*q,y+math.sin(a+m*.22)*q,m*h/7,.56-.03*m,.56-.03*m,h/7+.05,'ppien' if (m+i)%2 else 'p1cienc')
def piaskospad(g,x,y,h=9.):                # piasek sypie się z góry; na dole świetlisty kopczyk
    g.obj(.3); dysk(g,x,y,0,3.4,.4,'p1wydmac'); dysk(g,x,y,.4,2.2,.4,'p1wydma'); dysk(g,x,y,.8,1.1,.3,'p1wydmaj'); g.b(x,y,1.,.5,.5,h,'p1wydmaj'); g.b(x+.2,y-.3,1.,.2,.2,h*.8,'p1wydma'); g.swiatlo(x,y,6.,'p1wydmaj')
def grzybjamy(g,x,y,k=1.):
    g.obj(.3)
    for i,(a,b,e) in enumerate(((0,0,.9),(.5,.2,.6),(-.4,.3,.5))): g.b(x+a*k,y+b*k,0,.2*k,.2*k,e*k,'papier'); g.b(x+a*k,y+b*k,e*k,.72*k,.72*k,.26*k,'p1solr' if i%2 else 'p1sol','glow')
# ---------- wejście i drobiazgi ----------
def wejscie(g,x,y):                        # brama z dwóch kłów: sznur szmatek i czaszka na środku
    g.obj()
    for q in(-1,1):
        X=x+q*4.4; dysk(g,X,y+1.6,0,2.2,.5,'pskala')
        for i in range(8): t=i/7; g.b(X-q*(t*t*2.6),y+1.6,i*.86,1.15-.09*i,1.15-.09*i,.92,'p1kosc' if i%2 else 'p1koscc')
        g.b(X-q*.2,y+1.6,1.7,1.3,1.3,.3,'pturkus'); g.b(X-q*.35,y+1.6,2.5,1.24,1.24,.2,'czer')
    for i in range(9): q=-1.9+i*.475; z=6.-.9*(1-(q/2.)**2); g.b(x+q,y+1.4,z,.5,.1,.1,'ppien'); g.b(x+q,y+1.36,z-.62,.4,.1,.62,('czer','papier','pturkus','zloto')[i%4])
    g.swiatlo(x,y,5)
def drobne(g):
    K=g.kratka; Z=g.zajmij; w=lambda a,b:(a+b)*.7071
    def st(f,i,j,r,*a,**k): x,y=K(i,j); f(g,x,y,*a,**k); Z(x,y,r)
    for x,y,r in PIACHY: brzegpiachu(g,x,y,r); Z(x,y,r+.8)
    for x,y in GEJZERY: krater(g,x,y); Z(x,y,2.4)
    # pustka w środku planszy, za daleko od każdej polany: dosypany piasek i wielka skała
    G=type(g).podloga.__globals__; g.typ(0.)
    for a in range(12,G['W_']-12):
        for b in range(12,G['H_']-12):
            if G['D'][a,b]>8 and 33<a<62 and 60<b<96: g.b(a-G['MG']-SX+.5,b-G['MG']-SY+.5,-1,1,1,1,'p1wydmac')
    st(ostaniec,9.7,14.3,3.,6.5,2.); st(wydma,8.6,13.3,2.,4.4,1.2); st(wydma,10.2,15.5,2.,3.6,1.1)
    # a: brama
    st(tabliczka,5.4,28,1.2,-10,0); st(dzban,2.2,25.2,1.); st(dzban,2.7,24.9,.9,.8); st(kolo,7.6,24.9,1.6,30); st(wiatrowskaz,2.2,28.3,1.4,5.2)
    # b: wraki karawany; kupiec stoi przy największym
    st(woz,4.6,18.6,3.4,-14); st(woz,7.6,15.8,3.2,76,('czer','papier'),1); st(woz,2.8,16.2,3.,104,('pindygoj','zloto'),2); st(skrzynki,6.4,18.9,1.8,20); st(skrzynki,5.6,20.6,1.8,-60); st(kolo,3.2,19.9,1.6,0,1.,0,True); st(kolo,6.2,16.6,1.4,60)
    for i,j in((5.5,17.3),(8.2,18.9),(2.3,18.3),(4.4,20.7)): x,y=K(i,j); g.wolne(x,y,.8) and (dzban(g,x,y,.9,pek=g.R()<.5),Z(x,y,1.))
    # c: galeria żeber nad szlakiem
    st(zebra,13.8,26.4,.1,6,6,7.2,9.4,2.7); st(czaszka,9.9,28.1,2.8,1.1,-50); st(kregoslup,14.6,24.5,2.6,8,5); st(tabliczka,17.6,26.6,1.2,14,1)
    # d: wzgórze wiatrowskazów
    st(wiatrnia,8.2,8.4,2.6); 
    for i,j,h in((3.2,8.3,6),(2.3,11,6.6),(6.7,12,5.4),(4.4,9.2,5),(7.6,10.7,5.)): st(wiatrowskaz,i,j,1.4,h)
    # e: kolumnada dookoła strzeżonej skrzyni
    for i,j,h,r in((12.3,16.2,5,0),(12.2,18.4,3.4,1),(12.4,20.2,4.4,-1),(20.4,19.7,3.2,-1),(13.2,21.4,2.8,0),(18.6,21.6,3.6,1),(13.7,14.7,4.6,0),(17.8,14.6,3.4,1)): st(kolumna,i,j,1.7,h,r)
    st(kolumnal,18.3,20.5,2.2,30,3); st(kolumnal,13.2,16.4,2.2,-40,3); st(luk,16.,14.3,.1,6.)
    # f: ogród kaktusów
    for i,j,h in((4.2,4.3,4),(6.2,3.2,5),(9.8,3.3,4.4),(8.4,5.5,3.6),(3.3,5.1,3.2),(9.9,4.6,3.)): st(kaktus,i,j,1.3,h)
    for i,j,k in((5.9,4.2,1.),(8.,3.2,1.2),(7.4,5.7,.9),(3.4,3.2,.9),(9.,4.8,.8)): st(beczulek,i,j,1.2,k)
    for i,j in((5.1,2.2),(8.8,2.4),(5.,6.2),(6.6,5.2)): st(opuncja,i,j,1.4,1.)
    # g: misa czaszki; olbrzym leży przy dalekiej ścianie i patrzy na ołtarzyk
    st(czaszka,12.4,6.9,4.6,2.1,-8); st(zebra,17.4,8.6,2.6,60,3,4.4,4.6,2.); st(kregoslup,16.4,7.2,2.4,-20,5); st(tabliczka,10.3,11.4,1.2,-14,1)
    # m: wielka łapa
    st(lapa,18.8,3.,3.6,1.35,-14); st(kregoslup,14.2,3.2,2.2,70,4); st(kaktus,16.4,2.4,1.2,3.4)
    # n: mielizna rekinów z pomostem
    st(pomost,21.6,6.8,3.4,-32); st(tabliczka,24.8,9.6,1.2,-10,3); st(tabliczka,20.4,10.6,1.2,14,3); st(glaz,21.6,9.4,1.8,1.4); st(glaz,23.4,7.6,1.6,1.1); st(glaz,22.6,11.2,1.5,1.); st(palma,25.2,11.,1.2,5.4); st(kolo,20.6,8.4,1.4,20)
    # t: stragan
    st(stragan,23.4,1.95,2.6,0); st(dzban,22.3,3.8,1.); st(dzban,25.1,2.9,1.,1.1)
    # i: rozstaje
    st(slup,25.4,15.4,1.6); st(kaktus,22.3,14.6,1.2,3.8); st(beczulek,27.6,14.7,1.2,1.); st(glaz,23.4,16.,1.5,1.1); st(czaszka,27.6,17.2,2.,.7,-30,False); st(kolumna,22.4,20.2,1.6,3.4,1)
    # h: ruchome piaski połknęły wóz i kogoś w kapeluszu
    st(woz,20.4,27.7,3.,150,('pturkus','papier'),2); st(tabliczka,19.4,26,1.2,-12,1); st(tabliczka,24.9,22.8,1.2,10,1); st(palma,25.2,25.8,1.2,5.); st(glaz,22.4,22.7,1.5,1.)
    x,y,r=PIACHY[1]; g.obj(.3); dysk(g,x+.4,y+.2,0,1.9,.16,'wieko'); dysk(g,x+.4,y+.2,.16,1.1,.5,'wieko'); dysk(g,x+.4,y+.2,.2,1.16,.18,'czerc')
    # k: pole gejzerów
    st(ostaniec,36.6,15.4,1.6,4.2,.9); st(glaz,30.6,14.2,1.4,1.); st(glaz,33.6,15.1,1.4,1.2); st(tabliczka,30.6,17,1.2,-10,2); st(kaktus,35.6,13.7,1.2,3.2); st(kregoslup,32.6,17,2.2,4,4)
    # s: zaułek z dziurą
    st(dziob,9.4,21.,2.4,.8,0); st(tabliczka,10.9,22.9,1.1,12,2); st(wiatrowskaz,8.4,22.3,1.1,4.6)
    # j: arena; przy ścianach żebra i to, czego czerw nie dogryzł
    for i,j,r in((28.,4.2,70),(36.2,8.4,72),(29,9.7,-20),(35.4,3.2,-20)): st(zebra,i,j,2.4,r,2,5.,4.,2.2)
    st(czaszka,30.4,2.4,3.4,1.5,-16); st(woz,36.4,5.4,3.,96,('czer','papier'),2); st(kolo,27.6,8.2,1.6,80); st(kregoslup,34.6,10.1,2.4,24,5); st(kolumna,27.4,6.2,1.7,3.,1)
    # o i p: jaskinia
    x,y=K(33.2,24.6); piaskospad(g,x,y); Z(x,y,2.)
    for i,j,k in((32.2,25,1.2),(36.9,24.1,1.4),(33.4,27.2,1.),(35.8,28.9,1.3),(31.2,27.2,1.2),(34.6,29,.9)): st(sol,i,j,1.3,k); x,y=K(i,j); g.swiatlo(x,y-1,4.4,'p1sol')
    for i,j,h in((32.4,24,2.6),(36.9,25,3.),(33.2,29,2.2),(36.8,27.2,3.)): st(stalagmit,i,j,1.1,h)
    x,y=K(35,26.6); korzen(g,x,y+3.4,3.6,0); st(korzen,34.8,27.9,1.9,1.6,30)
    g.rozrzuc(16,lambda g,x,y:grzybjamy(g,x,y,g.los([.8,1.])),.6,1.2,lambda x,y:g.litera(x,y) in JAMA)
    gora=lambda x,y:g.litera(x,y) not in JAMA
    luz=lambda x,y:gora(x,y) and g.litera(x,y)!='j' and g.odSzlaku(x,y)>2.3 and min(math.hypot(x-a,y-b) for a,b in g.miejsca('E')+g.miejsca('A'))>9.4
    g.rozrzuc(12,lambda g,x,y:beczulek(g,x,y,g.los([.7,.9,1.])),1.2,4,luz); g.rozrzuc(9,lambda g,x,y:kaktus(g,x,y,g.los([2.6,3.2]),g.R()<.6),1.2,6,luz); g.rozrzuc(16,lambda g,x,y:glaz(g,x,y,g.los([.7,.9,1.1])),1.4,4,luz); g.rozrzuc(8,lambda g,x,y:opuncja(g,x,y,.8),1.2,5,luz)
    plask=lambda x,y:gora(x,y) and g.odSzlaku(x,y)>1.
    g.rozrzuc(60,sucharek,.7,2.,luz); g.rozrzuc(130,trawka,.5,1.,plask); g.rozrzuc(70,kamyki,.6,1.6,plask); g.rozrzuc(46,kostka,.6,2.,plask)
# ---------- ściany ----------
def drz(g,x,y,h):
    l=blizej(x,y); r=g.R(); d=odl(g,x,y)
    if l in JAMA: return skalajamy(g,x,y,min(h,g.los([4.,5.,6.])),min(1.,(d+.3)/2.3))
    if r<.6: wydma(g,x,y,min(h-.4,g.los([2.8,3.4,4.,4.8])),min(g.los([.95,1.12]),(d+.4)/2.9),sc=True)
    elif r<.8: ostaniec(g,x,y,min(h-.4,g.los([3.6,4.6,5.8,7.])),min(g.los([.9,1.1,1.25]),(d+.1)/2.4))
    elif l=='e' or r<.86: kolumna(g,x,y,min(h-.4,g.los([3.6,5.,6.])),g.los([-1,0,1]))
    elif l in'cgjm' and d>2: zebra(g,x,y,g.los([10,50,90,140]),2,min(h-.4,5.),4.,1.9)
    elif r<.93: palma(g,x,y,min(h-.8,g.los([4.4,5.4])))
    else: kaktus(g,x,y,min(h-.6,g.los([3.4,4.4])))
def nis(g,x,y,h):
    l=blizej(x,y); r=g.R(); d=odl(g,x,y)
    if l in JAMA:
        if r<.5: skalajamy(g,x,y,min(h+.6,2.4),.36 if d<2 else .6)
        elif r<.74: stalagmit(g,x,y,min(h+.7,2.6),.8)
        elif r<.92 or d<2: sol(g,x,y,min(.9,h/2+.3))
        else: korzen(g,x,y,1.1)
        return
    if r<.56: wydma(g,x,y,min(h,g.los([.9,1.2,1.6])),.3 if d<2 else .46,n=5,sc=True)
    elif r<.8: glaz(g,x,y,min(h/1.4,.8 if d<2 else g.los([.8,1.,1.15])))
    elif r<.86: beczulek(g,x,y,min(1.,h/1.5))
    elif r<.9: opuncja(g,x,y,min(.9,h/2.2))
    elif r<.95: kaktus(g,x,y,min(h+.3,2.4),False)
    else: sucharek(g,x,y)
# ---------- rzeczy tylko do losowych map (atlas) ----------
def koloT(g,x,y,z,R_,h,c,n=12,szer=None,prz=()):       # krąg z desek na zmianę w dwóch barwach; prz = które deski opuścić
    for i in range(n):
        if i in prz: continue
        a=360/n*i
        with g.at(x,y,z,a): g.b(0,-R_*.86,0,(szer or R_*.56),R_*.3,h,c[i%2])
def namiotT(g,x,y,c=('czer','papier'),k=1.):           # namiot turniejowy: pasiasta ściana, spiczasty dach, proporzec
    g.obj(); r=2.5*k; dysk(g,x,y,0,2*r*.8,.12,'p1wydmac'); koloT(g,x,y,0,r,2.4*k,c,prz=(1,)); g.b(x+.9*k,y-1.5*k,0,1.2*k,.5*k,1.9*k,'tusz')
    for i in range(6): t=i/6; koloT(g,x,y,2.4*k+i*.46*k,r*(1.12-t),.5*k,c)
    koloT(g,x,y,2.2*k,r*1.16,.34*k,('zloto','zlotoc')); g.b(x,y,5.1*k,.24,.24,1.7,'ppien'); g.b(x,y,6.8*k,.4,.4,.3,'zloto')
    with g.at(x,y,5.1*k+.7,20): g.b(.75,0,0,1.3,.12,.8,c[0]); g.b(1.6,0,.16,.5,.12,.44,c[0])
def bariera(g,x,y,rot=0,c=('czer','papier')):          # drewniana bariera z areny rycerzy: belka w pasy i małe proporczyki
    g.obj()
    with g.at(x,y,0,rot):
        for u in(-2.1,0,2.1): g.b(u,0,0,.42,.42,1.7,'ppien'); g.b(u,0,1.7,.56,.56,.2,'zloto')
        for i in range(8): g.b(-2.1+(i+.5)*.525,0,1.,.53,.3,.42,c[i%2]); g.b(-2.1+(i+.5)*.525,-.2,.62,.3,.08,.36,c[(i+1)%2])
def kopie(g,x,y,rot=0):                                # stojak z kopiami
    g.obj()
    with g.at(x,y,0,rot):
        g.b(-1.3,0,0,.3,.9,2.,'pien'); g.b(1.3,0,0,.3,.9,2.,'pien'); g.b(0,0,1.5,3.,.3,.3,'wieko'); g.b(0,0,.4,3.,.3,.24,'wieko')
        for i,(u,h,c) in enumerate(((-.9,5.4,('czer','papier')),(-.25,6.2,('pturkus','papier')),(.4,5.,('pindygoj','zloto')),(1.,5.8,('czer','zloto')))):
            for m in range(6): g.b(u+.05*(m-2)*(1 if i%2 else -1),-.2,m*h/6,.3-.02*m,.3-.02*m,h/6+.02,c[m%2])
            g.b(u+.17*(1 if i%2 else -1),-.2,h,.2,.2,.5,'stalj'); g.b(u,-.2,h*.28,.66,.66,.2,'stal')
def tarczaS(g,x,y,rot=0,c=('czer','zloto'),znak=0):    # tarcza na paliku
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,.1,0,.3,.3,3.,'ppien'); g.b(0,-.14,1.5,1.9,.24,1.3,c[1]); g.b(0,-.14,1.05,1.4,.24,.5,c[1]); g.b(0,-.14,.72,.7,.24,.36,c[1]); g.b(0,-.2,1.62,1.6,.24,1.04,c[0]); g.b(0,-.2,1.16,1.1,.24,.5,c[0]); g.b(0,-.2,.86,.44,.24,.32,c[0])
        if znak==0: g.b(-.3,-.36,1.75,.42,.1,.5,'papier'); g.b(.3,-.36,1.75,.42,.1,.5,'papier'); g.b(0,-.36,1.56,1.1,.1,.26,'papier')      # dwa garby
        else: g.b(0,-.36,1.3,.24,.1,1.2,'papier'); g.b(0,-.36,1.85,1.2,.1,.24,'papier')
def kukla(g,x,y,rot=0):                                # słup do ćwiczeń: ramię z tarczą i workiem, na górze garnek zamiast głowy
    g.obj()
    with g.at(x,y,0,rot):
        dysk(g,0,0,0,1.7,.36,'pskalac'); g.b(0,0,.3,.5,.5,3.3,'ppien'); g.b(0,0,2.9,3.8,.34,.34,'wieko'); g.b(0,0,1.7,1.1,.8,1.3,'p1wydmaj'); g.b(0,0,2.2,1.16,.86,.2,'czer')
        g.b(-1.8,-.2,1.9,1.2,.24,1.3,'pturkus'); g.b(-1.8,-.3,2.3,.6,.16,.5,'papier'); g.b(1.7,0,2.3,.1,.1,.6,'ppien'); dysk(g,1.7,0,1.3,1.,1.,'p1cien')
        dysk(g,0,0,3.6,1.,.8,'pskalac'); g.b(0,-.5,3.9,.7,.1,.16,'tusz'); g.b(0,0,4.4,.3,.3,.5,'czer')
def studniaP(g,x,y):                                   # studnia pod daszkiem
    g.obj(); koloT(g,x,y,0,1.7,1.2,('pskala','pskalaj'),10,1.1); dysk(g,x,y,.5,2.3,.3,'pturkus'); dysk(g,x,y,.8,1.6,.02,'pturkusj','glow'); koloT(g,x,y,1.2,1.75,.24,('pskalac','pskala'),10,1.15)
    for q in(-1.5,1.5): g.b(x+q,y,0,.36,.36,3.7,'ppien')
    g.b(x,y,3.2,3.4,.26,.26,'pien'); g.b(x,y,2.2,.1,.1,1.,'papier'); g.b(x,y,1.7,.7,.7,.6,'wieko')
    for i in range(5): g.b(x,y+(-1.2+i*.6),3.7+(.7-abs(i-2)*.35),4.2,.62,.24,'pturkus' if i%2 else 'papier')
def koryto(g,x,y,rot=0):                               # poidło: tu piją wielbłądy
    g.obj()
    with g.at(x,y,0,rot):
        for u in(-1.6,1.6): g.b(u,0,0,.5,1.3,.5,'pien')
        g.b(0,0,.4,4.,1.4,.9,'skrzynia'); g.b(0,0,1.3,4.2,1.6,.16,'wieko'); g.b(0,0,1.36,3.6,1.,.12,'pturkusj','glow'); g.b(.8,-.86,.5,.5,.2,.5,'zloto'); g.b(2.4,-.3,0,.7,.7,.7,'wieko'); g.b(2.4,-.3,.7,.5,.5,.06,'pturkus')
def toboly(g,x,y,rot=0):                               # sterta tobołów z karawany
    g.obj()
    with g.at(x,y,0,rot):
        dysk(g,-.8,0,0,1.7,1.2,'czer'); g.b(-.8,0,1.2,.6,.6,.4,'czerc'); g.b(-.8,0,.5,1.76,.3,.2,'zloto'); dysk(g,.9,.3,0,1.5,1.,'pturkus'); g.b(.9,.3,1.,.5,.5,.36,'pturkusj'); g.b(.2,-1.1,0,1.5,.9,.8,'p1cien'); g.b(.2,-1.1,.3,1.56,.96,.2,'papier')
        for i in range(3): g.b(-.2+i*.02,.1,1.5+i*.0,2.2,.7,.7,'pindygoj') if i==0 else None
        g.b(.9,.1,1.5,.16,.74,.74,'zloto'); g.b(-1.3,.1,1.5,.16,.74,.74,'zloto')
def siodlo(g,x,y,rot=0):                               # siodło z chwostami na koziołku
    g.obj()
    with g.at(x,y,0,rot):
        for u in(-1.,1.): [g.b(u,q*.6,0,.26,.26,1.6,'ppien') for q in(-1,1)]
        g.b(0,0,1.5,2.6,.5,.4,'pien'); g.b(0,0,1.8,1.9,1.5,.4,'czer'); g.b(-.8,0,2.2,.4,1.2,.7,'zloto'); g.b(.8,0,2.2,.4,1.,.5,'zloto'); [g.b(0,q*.8,.9,1.7,.14,1.,'czerc') for q in(-1,1)]; [g.b(-.6+i*.6,-.9,.7,.2,.1,.4,'zloto') for i in range(3)]
def spiewak(g,x,y,h=6.,k=1.):                          # śpiewająca skała: dziury jak we flecie
    g.obj(); n=max(3,int(h/1.1)); 
    for i in range(n):
        t=i/n; w=(2.9-1.2*t+.35*math.sin(i*2.1))*k; dysk(g,x+.25*math.sin(i*1.3),y,i*h/n,w,h/n+.01,('pskala','pskalaj','pskalac','pskala')[i%4])
        if i%2: X=x+.25*math.sin(i*1.3); g.b(X-.1,y-w*.5,i*h/n+.18,.62*k,.16,.6*k,'tusz'); g.b(X+w*.5,y+.1,i*h/n+.18,.16,.62*k,.6*k,'tusz')
    dysk(g,x,y,h,1.5*k,.24,'p1wydmaj')
def uszysko(g,x,y,k=1.,rot=0):                         # zasypany posąg: z piachu wystają same wielkie uszy i czoło
    g.obj()
    with g.at(x,y,0,rot,k):
        dysk(g,0,0,0,7.,.5,'p1wydmac'); dysk(g,0,.3,.5,5.4,.4,'p1wydma'); g.b(0,0,.6,3.6,2.6,1.9,'pskalaj'); g.b(0,0,2.5,2.8,2.2,.5,'pskala'); g.b(0,-1.34,1.3,3.,.14,.3,'pturkus')
        for s in(-1,1):
            g.b(s*.85,-1.36,1.7,.9,.12,.24,'tusz')
            for i in range(7): w=(1.7,2.1,2.3,2.2,1.9,1.4,.8)[i]; X=s*(1.2+.34*i); g.b(X,.2,2.7+i*.8,w,.8,.82,'pskalaj' if i%2 else 'pskala'); g.b(X-.02*s,-.26,2.8+i*.8,w*.55,.12,.7,'p1kwiat' if i<5 else 'pskalac') if i<6 else None
        g.b(0,-1.4,2.5,.7,.2,.7,'zloto')
def dzwonnica(g,x,y,rot=0):                            # rama z trzema dzwonkami
    g.obj()
    with g.at(x,y,0,rot):
        for u in(-2.,2.): g.b(u,0,0,.9,.9,.4,'pskala'); g.b(u,0,.3,.4,.4,4.4,'czer'); g.b(u,0,4.7,.6,.6,.3,'zloto')
        g.b(0,0,4.2,5.4,.5,.36,'czerc'); g.b(0,0,4.6,4.8,.7,.2,'pturkus')
        for u,s in((-1.2,.8),(0.05,1.1),(1.25,.7)): g.b(u,0,4.2-.5,.1,.1,.5,'tusz'); z=3.7-1.1*s; dysk(g,u,0,z+.7*s,.7*s,.42*s,'zloto'); dysk(g,u,0,z+.2*s,1.*s,.5*s,'zloto'); dysk(g,u,0,z,1.25*s,.22*s,'zlotoc'); g.b(u,0,z-.2*s,.24*s,.24*s,.24*s,'tusz')
def dzwonki(g,x,y,h=5.,c=('pturkus','czer')):          # tyczka z kościanymi dzwonkami na wietrze
    g.obj(); g.b(x,y,0,1.1,1.1,.4,'pskala'); g.b(x,y,.3,.3,.3,h,'ppien'); dysk(g,x,y,h-.2,2.6,.24,c[0]); dysk(g,x,y,h+.04,1.7,.24,'papier'); g.b(x,y,h+.2,.5,.5,.5,'zloto')
    for i in range(6): a=i*1.047; q=1.5+.4*(i%3); X,Y=x+math.cos(a)*1.05,y+math.sin(a)*1.05; g.b(X,Y,h-.2-q,.07,.07,q,'tusz'); g.b(X,Y,h-.5-q,.26,.26,.9+.2*(i%2),'p1kosc' if i%2 else c[1])
def gongP(g,x,y,rot=0):                                # gong
    g.obj()
    with g.at(x,y,0,rot):
        for u in(-1.6,1.6): g.b(u,0,0,.8,1.2,.34,'pien'); g.b(u,0,.3,.36,.36,3.8,'czerc')
        g.b(0,0,4.,4.2,.5,.34,'czer')
        for a,b in((2.2,1.2),(1.2,2.2),(1.8,1.8)): g.b(0,-.02*a,2.3-b/2,a,.2,b,'zloto')
        g.b(0,-.16,1.9,.8,.14,.8,'zlotoc'); g.b(-.7,0,3.3,.08,.08,.8,'tusz'); g.b(.7,0,3.3,.08,.08,.8,'tusz')
def beben(g,x,y,k=1.,c='czer'):                        # bęben
    g.obj(); dysk(g,x,y,0,1.5*k,.2*k,'zloto'); dysk(g,x,y,.2*k,1.4*k,.9*k,c); dysk(g,x,y,1.1*k,1.55*k,.2*k,'zloto'); dysk(g,x,y,1.3*k,1.3*k,.05*k,'p1kosc')
    for i in range(8): a=i*.785; g.b(x+math.cos(a)*.72*k,y+math.sin(a)*.72*k,.2*k,.12*k,.12*k,.9*k,'papier')
def nora(g,x,y):                                       # wejście do norki fenków z daszkiem z piasku
    g.obj(); dysk(g,x,y,0,3.4,.5,'p1wydmac'); dysk(g,x+.1,y+.2,.5,2.7,.6,'p1wydma'); dysk(g,x+.1,y+.4,1.1,1.8,.5,'p1wydmaj'); g.b(x-.1,y-1.2,.06,1.1,.7,.94,'tusz'); g.b(x-.1,y-1.4,1.,1.5,.4,.26,'pskalac')
ZIE=('p1wydma p1wydmaj p1wydmac ppiasek p1cien p1ubite pskala pskalaj p1mok','p1ubite p1wydmaj p1wydmac p1cien pskala pskalaj','p1wydmac','p1cien',['swiatlo'],'p2woda p2wodaj')
def rdzen(f,r):                                         # rzecz ze ściany krainy zatrzymuje tylko środkiem, żeby końce wydm nie zatykały wąskich przejść
    import swiat
    def d(g,x,y):
        n=len(swiat.KL); f(g,x,y); q=[(max(-r,min(k[0],k[3])),max(-r,min(k[1],k[4])),k[2],min(r,max(k[0],k[3])),min(r,max(k[1],k[4])),*k[5:]) for k in swiat.KL[n:]]
        swiat.KL[n:]=[k if k[0]<k[3] and k[1]<k[4] else (0,0,5,.1,.1,5.1,*k[6:]) for k in q]
    return d
def atlas(rz0):
    rz=lambda n,*fs,**k:rz0(n,*[rdzen(f,1.25 if n=='drzewo' else .7) if n in('drzewo','niski') else f for f in fs],**k)
    W=lambda h,k,r,n=None:lambda g,x,y:wydma(g,x,y,h,k,r,n=n)
    rz('drzewo',W(2.8,.95,40),W(3.4,1.1,54),W(4.,1.12,32),W(4.8,1.2,47),W(5.4,1.2,40),*[(lambda h,k:lambda g,x,y:ostaniec(g,x,y,h,k))(h,k) for h,k in((3.6,.9),(5.4,1.1))],lambda g,x,y:kaktus(g,x,y,4.4),lambda g,x,y:palma(g,x,y,5.4))
    rz('niski',W(.9,.4,38,5),W(1.2,.46,55,5),W(1.6,.46,45,5),*[(lambda k:lambda g,x,y:glaz(g,x,y,k))(k) for k in(.7,.9,1.1)],lambda g,x,y:beczulek(g,x,y,.85),lambda g,x,y:opuncja(g,x,y,.8),lambda g,x,y:kaktus(g,x,y,2.2,False))
    rz('kaktus',*wys(kaktus,2.6,3.2,4.)); rz('beczulek',*[(lambda k:lambda g,x,y:beczulek(g,x,y,k))(k) for k in(.7,.9,1.1)]); rz('opuncja',*[(lambda k:lambda g,x,y:opuncja(g,x,y,k))(k) for k in(.8,1.)]); rz('glaz',*[(lambda k:lambda g,x,y:glaz(g,x,y,k))(k) for k in(.7,.9,1.1,1.3)])
    rz('palma',palma,lambda g,x,y:palma(g,x,y,4.,True)); rz('sucharek',*ile(sucharek,3)); rz('trawka',*ile(trawka,5)); rz('kamyki',*ile(kamyki,4)); rz('kostka',*ile(kostka,4))
    rz('zebra',lambda g,x,y:zebra(g,x,y,70,2,5.,4.,2.2),lambda g,x,y:zebra(g,x,y,-20,2,5.,4.,2.2)); rz('kregoslup',*[(lambda r,n:lambda g,x,y:kregoslup(g,x,y,r,n))(r,n) for r,n in((8,5),(70,4))])
    rz('czaszka',lambda g,x,y:czaszka(g,x,y,.8,-20),lambda g,x,y:czaszka(g,x,y,.8,40,False)); rz('czaszkaD',lambda g,x,y:czaszka(g,x,y,1.45,20)); rz('kolo',*obr(kolo,20,75),lambda g,x,y:kolo(g,x,y,0,1.,0,True)); rz('skrzynki',skrzynki); rz('toboly',*obr(toboly,10,70))
    rz('dzban',lambda g,x,y:dzban(g,x,y,.9,('pterak','pterakj')),lambda g,x,y:dzban(g,x,y,1.,('pturkus','pturkusj')),lambda g,x,y:dzban(g,x,y,.8,('pindygoj','pkosc'),True)); rz('woz',lambda g,x,y:woz(g,x,y,-14),lambda g,x,y:woz(g,x,y,76,('czer','papier'),1))
    rz('wiatrowskaz',*[(lambda h,c:lambda g,x,y:wiatrowskaz(g,x,y,h,c))(h,c) for h,c in((5.2,('czer','papier')),(6.2,('pturkus','papier')),(5.6,('p1kwiat','papier')))]); rz('kolumna',*[(lambda h,r:lambda g,x,y:kolumna(g,x,y,h,r))(h,r) for h,r in((3.2,1),(4.6,0),(5.8,-1))]); rz('kolumnal',*obr(kolumnal,30))
    rz('tabliczka',*[(lambda r,z:lambda g,x,y:tabliczka(g,x,y,r,z))(r,z) for r,z in((-10,0),(14,1))]); rz('stragan',lambda g,x,y:stragan(g,x,y,12)); rz('wiatrnia',wiatrnia)
    rz('namiot',lambda g,x,y:namiotT(g,x,y),lambda g,x,y:namiotT(g,x,y,('pturkus','papier'),.9)); rz('namiotD',lambda g,x,y:namiotT(g,x,y,('ppurpura','zloto'),1.3)); rz('bariera',*obr(bariera,0,90)); rz('kopie',*obr(kopie,10))
    rz('tarcza',lambda g,x,y:tarczaS(g,x,y,20),lambda g,x,y:tarczaS(g,x,y,60,('pturkus','papier'),1),lambda g,x,y:tarczaS(g,x,y,40,('pindygo','zloto'),0)); rz('kukla',*obr(kukla,20)); rz('studnia',studniaP); rz('koryto',*obr(koryto,0,60)); rz('siodlo',*obr(siodlo,20))
    rz('spiewak',*[(lambda h,k:lambda g,x,y:spiewak(g,x,y,h,k))(h,k) for h,k in((3.4,.8),(5.6,1.05))]); rz('uszysko',lambda g,x,y:uszysko(g,x,y,1.1,30)); rz('dzwonnica',*obr(dzwonnica,0,90)); rz('dzwonki',lambda g,x,y:dzwonki(g,x,y,4.4),lambda g,x,y:dzwonki(g,x,y,5.4,('p1kwiat','pindygoj'))); rz('gong',*obr(gongP,15)); rz('beben',lambda g,x,y:beben(g,x,y,.8),lambda g,x,y:beben(g,x,y,1.1,'pturkus')); rz('nora',nora)
BIOM=dict(ziemia=ziemia,spod=spod,wejscie=wejscie,drobne=drobne,fuga='p1wydmac',kreska='p1wydmac',rozstaw=4.3,prog=3.4,drzewa=[(1,drz)],niskie=[(1,nis)])
WIDOK=(14,9)
if __name__=='__main__':
    ok=U.sprawdz(); print({z:len(U.gdzie(z)) for z in KTO},'potworów',sum(KTO[z]*len(U.gdzie(z)) for z in KTO)); print({l:sum(r.count(l) for r in U.p) for l in 'abcdefghijklmnopst'})
    if ok: U.zapisz(KLIENT+'/UkladPus1.luau')
