# Kraina 1: słoneczne łąki (SUNNY PLAINS). Otwarte polany między łanami zboża i kukurydzy, wiatrak na wzgórzu, strumyk, sad, pasieka i pole stracha na wróble.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad()
# polany wpisane wierszami: litera polany i kolumny od-do; a brama, b kwietna łąka farmera, c rżysko, d strumyk, e wzgórze z wiatrakiem, k ślepy zaułek za wiatrakiem,
# f sad, g bele siana, h pasieka, i pastwisko, n rozstaje przed areną, l ukryty schowek farmera, j arena
POLA='''
2  e6-11 f19-22 j29-34
3  k2-4 e6-13 f17-23 j28-36
4  k2-4 e5-14 f15-26 j27-37
5  k2-4 e6-14 f15-26 j27-37
6  e7-13 l17-17 f19-23 j27-37
7  e8-9 e12-13 l15-18 f20-22 j27-37
8  b7-8 d12-13 l15-18 f20-21 j27-37
9  b3-9 d11-14 g20-21 j28-37
10 b2-9 d11-16 g19-24 j28-36
11 b2-10 d11-16 g18-25 j29-35
12 b2-10 d11-16 g17-26 n31-32
13 b2-9 d11-16 g18-26 n31-32
14 b3-8 d12-16 g18-25 n27-35
15 a5-6 c12-13 g19-24 n26-36
16 a5-6 c10-18 h21-22 n26-36
17 a3-7 c9-19 h20-25 n26-35
18 a2-8 c9-19 h19-27 n30-31
19 a2-8 c9-19 h19-27 i29-36
20 a2-8 c9-18 h19-28 i29-37
21 a3-7 c10-18 h20-27 i29-37
22 a4-6 c11-17 h21-26 i29-36
23 c12-15 h22-24 i30-34
'''
for w in POLA.split('\n'):
    q=w.split()
    for s in q[1:]:
        a,b=map(int,s[1:].split('-'))
        for i in range(a,b+1): U._d(s[0],i,int(q[0]))
# strumyk przez polanę d, przez niego kładka
for j in range(9,15):
    if U.z[j][14]=='.': U.z[j][14]='~'
U.kladka(14,11,14,12)
# wydeptana droga: brama, farmer, wiatrak, sad, arena oraz dołem przez rżysko, pasiekę i pastwisko
U.droga([(3,20),(5,18),(5,14),(6,11),(8,8),(9,5),(14,4),(20,5),(27,5)])
U.droga([(5,18),(9,19),(14,18),(19,18),(23,19),(28,20),(31,19),(30,17),(31,12)])
U.droga([(6,11),(10,11),(14,11),(18,12),(21,12),(21,9)]); U.droga([(21,12),(21,17)]); U.droga([(12,7),(12,11)]); U.droga([(12,11),(13,16)])
for z,i,j in [('S',3,20),('M',32,6),('L',17,6),('H',16,8),
    ('Q',4,10),('k',33,22),
    ('C',2,4),('C',36,20),('C',35,15),('E',22,12),('A',24,21),
    ('h',7,20),('h',8,13),('h',17,20),('h',11,13),('h',22,2),('h',25,13),('h',26,20),('h',28,15),
    ('r',6,13),('r',22,6),('r',15,19),
    ('p',7,10),('p',8,3),('p',23,14),('p',32,20),
    ('b',12,20),('b',23,11),('b',33,15),('b',30,21),
    ('o',13,17),('o',18,4),('o',28,16),
    ('s',15,13),('s',12,5),('s',20,18),
    ('e',12,10),('e',19,14),('e',25,18),
    ('f',16,17),('f',34,21),('f',20,3),
    ('g',3,5),('g',28,14),
    ('N',11,3),('N',21,20),('N',26,18)]: U.daj(z,i,j)
KTO=dict(r=4,p=2,b=3,o=2,s=3,e=2,f=3,g=2,N=1)
# ---------- wygląd ----------
SX,SY=U.kol*2,U.wier*2
KRAT=[(i*4+2-SX,SY-j*4-2,U.p[j][i]) for j in range(U.wier) for i in range(U.kol) if U.p[j][i]!=' ']
def blizej(x,y): return min(KRAT,key=lambda q:(q[0]-x)**2+(q[1]-y)**2)[2]   # przy której polanie leży to miejsce
WIATRAK=(9*4+2-SX,SY-1*4+1)               # te same liczby ma Las1.luau: tam kręcą się skrzydła
ARENA=(32*4+2-SX,SY-6*4-2)
ZBOZE,KUKU='cg','jn'                       # przy których polanach rośnie zboże, a przy których kukurydza
def fala(x,y): return math.sin((x-y)*.36+1.7*math.sin((x+y)*.11)+.8*math.sin(x*.23))
def lapa(x,y):                             # krąg w zbożu w kształcie kociej łapy
    u,v=((x-ARENA[0])+(y-ARENA[1]))*.7071,((y-ARENA[1])-(x-ARENA[0]))*.7071      # u = w prawo, v = w górę ekranu
    q=[(u,v+4.4,9.2,7.)]+[(u-a,v-b,3.1,3.7) for a,b in((-11.4,3.),(-4.2,8.6),(4.2,8.6),(11.4,3.))]
    return min((math.hypot(a/p,b/r)-1)*min(p,r) for a,b,p,r in q)            # odległość od brzegu śladu w klockach, w środku ujemna
def ziemia(g,x,y):
    l=g.litera(x,y); s=g.odSzlaku(x,y)
    if l=='j': q=lapa(x,y); return ('krem' if q<-1.6 and int(-q*1.1)%2 else 'l1zboze',.1) if q<-.5 else ('l1zbozec',.1) if q<.55 else (('l1siano','l1siano','piasek')[int(y+200)%3],.1)
    if s<1.5: return ('piasek',.1)
    if l=='c': return (('l1zboze','piasek','piasek')[int(y+200)%3],.1)
    if l=='g' and fala(y,x)>.1: return ('l1laka',0.)
    f=fala(x,y); return ('l1laka' if f>.45 else 'trawa' if f>-.5 else 'trawac',0.)
def spod(g,x,y): l=blizej(x,y); return 'l1zbozec' if l in ZBOZE else 'l1lakac' if l in KUKU else 'trawac'
def klos(g,x,y,z): g.b(x,y,z,.14,.14,.34,'l1zbozec'); g.b(x,y,z+.3,.3,.3,.44,'l1zboze')
def lan(g,q,h0,dh,c,czub):                  # zwarty łan: jeden kobierzec, wyższy tam, gdzie przechodzi fala wiatru; q = [(x,y,dopuszczalna wysokość,odległość od podłogi)]
    g.obj()
    for x,y,h,d in q: g.b(x,y,0,1,1,min(h-.35,h0+dh*fala(x,y)+.16*g.R()),c[(int(x*7+200)*3+int(y*5+200))%len(c)])
    for x,y,h,d in q: czub(x,y,min(h-.35,h0+dh*fala(x,y)),d)
def czubKuku(g):                           # kukurydza: liście na boki, wiechy i kolby
    def f(x,y,z,d):
        r=g.R(); a,b=x+(g.R()-.5)*.5,y+(g.R()-.5)*.5
        if r<.62: g.b(a,b,z,.18,.18,.75,'l1kukuc'); g.b(a,b,z+.6,.34,.34,.4,'l1zboze')
        if r<.4:
            with g.at(a,b,z+.12,g.R()*360): g.b(.4,0,0,.8,.3,.14,'l1kuku'); g.b(-.4,0,.14,.8,.3,.14,'l1laka')
        if d<=2 and z>.9 and r>.45:
            for u,v in((.52,0),(0,-.52)): g.b(x+u,y+v,z*.42,.34,.34,.7,'zloto'); g.b(x+u,y+v,z*.42-.14,.42,.42,.34,'l1laka')
    return f
def slonecznik(g,x,y,h=1.7):
    g.obj(.3); g.b(x,y,0,.18,.18,h,'drzewo5'); g.b(x+.3,y,h*.45,.6,.3,.1,'drzewo6')
    g.b(x,y-.16,h-.1,1.1,.22,.62,'zloto'); g.b(x,y-.16,h-.34,.62,.22,1.1,'zloto'); g.b(x,y-.24,h-.1,.62,.24,.62,'buryp')
def kepa(g,x,y,c=None):                    # kępa wysokiej trawy, która kładzie się na wietrze
    g.obj(.3); c=c or g.los(['drzewo2','drzewo4','l1lakac','drzewo2'])
    for a,b,h in((0,0,.9),(.34,.1,.7),(-.3,.16,.75),(.1,-.3,.55)): g.b(x+a,y+b,0,.2,.2,h,c); g.b(x+a+.12,y+b,h-.1,.2,.2,.26,c)
def mak(g,x,y): 
    c=g.los(['czer','czer','niebj','papier','roz']); g.kwiat(x,y,c)
def bela(g,x,y,rot=0,k=1.):                # okrągła bela siana
    g.obj()
    with g.at(x,y,0,rot,k):
        for w,d in((2.4,1.3),(1.3,2.4),(1.95,1.95)): g.b(0,0,(2.4-d)/2,1.9,w,d,'l1siano')
        for q in(-1,1): g.b(q*.96,0,.6,.06,1.2,1.2,'l1zbozec'); g.b(q*.99,0,.9,.06,.6,.6,'l1zboze')
        for q in(-.5,.5): g.b(q,0,.24,.12,2.02,1.96,'l1zbozec')
def kostki(g,x,y,rot=0,n=3):               # ułożone kostki siana
    g.obj()
    with g.at(x,y,0,rot):
        for i,(a,b,z) in enumerate(((-1.05,0,0),(1.05,0,0),(0,.1,1.))[:n]):
            g.b(a,b,z,2.,1.2,1.,'l1siano')
            for q in(-.5,.5): g.b(a+q,b,z-.01,.14,1.26,1.04,'skora')
def snopek(g,x,y,k=1.):
    g.obj()
    with g.at(x,y,0,g.R()*40,k): g.b(0,0,0,1.2,1.2,.6,'l1zbozec'); g.b(0,0,.6,.8,.8,.4,'l1siano'); g.b(0,0,.72,.92,.92,.18,'skora'); g.b(0,0,1.,1.2,1.2,.5,'l1siano'); g.b(0,0,1.5,.8,.8,.36,'l1zboze'); [g.b(a,b,1.44,.3,.3,.5,'l1zboze') for a,b in((-.5,-.4),(.5,-.2),(.1,.5))]
def ulik(g,x,y,c):                         # malowany domek dla pszczół (te żywe są zwykłym gniazdem w grze)
    g.obj()
    for a in(-.5,.5): g.b(x+a,y,0,.2,.9,.4,'pien')
    g.b(x,y,.4,1.5,1.3,.8,c); g.b(x,y,1.2,1.5,1.3,.7,'papier'); g.b(x,y,1.9,1.8,1.6,.25,'skora'); g.b(x,y-.68,.5,.7,.08,.18,'tusz')
def jablon(g,x,y,h=2.2):
    g.drzewo(x,y,h,2.4,('drzewo1','drzewo2'))
    for a,b,z in((-1.2,-2.2,.9),(.7,-2.5,1.6),(2.4,-.6,1.),(2.5,.7,2.1),(-.2,-2.3,2.5),(1.7,-1.7,2.8)): g.b(round(x)+a,round(y)+b,h+z,.5,.5,.5,'czer')
def studnia(g,x,y):
    g.obj()
    for w,d in((3.,1.6),(1.6,3.),(2.4,2.4)): g.b(x,y,0,w,d,1.1,'skala')
    for w,d in((3.2,1.8),(1.8,3.2),(2.6,2.6)): g.b(x,y,1.1,w,d,.25,'skalaj')
    g.b(x,y,1.35,1.7,1.7,.02,'szyba')
    for q in(-1,1): g.b(x+q*1.3,y,1.1,.3,.3,2.2,'pien')
    g.b(x,y,2.9,2.6,.24,.24,'pien'); g.b(x,y,2.2,.1,.1,.7,'skoraj'); g.b(x,y,1.75,.6,.6,.5,'wieko')
    for i in range(3): g.b(x,y,3.3+i*.4,3.6,2.6-i*.9,.4,'czerc')
def woz(g,x,y,rot=0):                      # drabiniasty wóz z sianem
    g.obj()
    with g.at(x,y,0,rot):
        for a in(-1.4,1.4):
            for q in(-1,1): g.b(a,q*1.15,0,1.5,.24,1.,'pien'); g.b(a,q*1.15,-.0,1.,.26,1.5,'pien'); g.b(a,q*1.3,.5,.4,.1,.5,'zlotoc')
        g.b(0,0,1.,4.4,2.,.3,'wieko')
        for q in(-1,1): g.b(0,q*1.05,1.3,4.6,.16,.2,'pien'); g.b(0,q*1.05,1.8,4.6,.16,.2,'pien'); [g.b(a,q*1.05,1.,.18,.18,1.2,'pien') for a in(-2,-.7,.7,2)]
        g.b(0,0,1.3,4.,1.8,.8,'l1siano'); g.b(.1,0,2.1,3.2,1.5,.5,'l1zboze'); g.b(-3.3,0,.9,2.4,.2,.2,'pien')
def koryto(g,x,y,rot=0):
    g.obj()
    with g.at(x,y,0,rot): g.b(0,0,.25,3.2,1.2,.7,'wieko'); g.b(0,0,.96,2.8,.8,.02,'woda'); [g.b(q,0,0,.3,1.1,.3,'pien') for q in(-1.2,1.2)]
def straszek(g,x,y,rot=0,c='nieb'):        # mały, zwykły strach: zapowiedź tego dużego
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,.28,.28,2.2,'pien'); g.b(0,0,1.75,2.7,.24,.24,'pien'); g.b(0,0,1.1,1.1,.7,1.,c); [g.b(q*.95,0,1.6,.8,.5,.5,c) for q in(-1,1)]; [g.b(q*1.5,0,1.56,.3,.4,.5,'l1siano') for q in(-1,1)]
        g.b(0,0,2.1,.95,.85,.8,'l1jutowy'); g.b(-.22,-.45,2.45,.16,.06,.16,'tusz'); g.b(.22,-.45,2.45,.16,.06,.16,'tusz'); g.b(0,-.45,2.25,.4,.06,.08,'tusz')
        g.b(0,0,2.9,1.6,1.5,.14,'l1zbozec'); g.b(0,0,3.04,.85,.8,.45,'l1zbozec')
def wiatrak(g,x,y):                        # sama wieża: skrzydła dokłada gra, bo się kręcą
    with g.at(x,y,0,0,1.3): wieza(g,0,0)
def wieza(g,x,y):
    g.obj()
    for i,(w,h,c) in enumerate(((5.2,.8,'skala'),(4.8,2.,'papier'),(4.4,2.,'papier'),(4.,1.8,'papier'),(3.6,1.2,'papier'))):
        z=(0,.8,2.8,4.8,6.6)[i]; g.b(x,y,z,w,w*.62,h,c); g.b(x,y,z,w*.62,w,h,c); g.b(x,y,z,w*.84,w*.84,h,c)
    for z in(2.7,6.5): g.b(x,y,z,4.2,4.2,.22,'l1zbozec')
    for i in range(4): g.b(x,y,7.8+i*.55,4.6-i*1.1,4.6-i*1.1,.55,'czerc')
    g.b(x,y,10.,.4,.4,.5,'zloto')
    g.b(x,y-2.45,.8,1.3,.3,1.9,'wieko'); g.b(x,y-2.55,.9,.9,.2,1.6,'pien'); g.b(x+.25,y-2.68,1.6,.18,.1,.18,'zloto'); g.b(x,y-2.8,0,1.9,1.,.4,'skalaj')
    g.b(x+2.2,y-.2,4.2,.2,.9,.9,'szyba'); g.b(x-1.1,y-2.2,4.2,.9,.2,.9,'szyba'); g.b(x,y-2.2,7.0,.7,.9,.7,'pien')
def bliskoWiatraka(x,y): return -6<x-WIATRAK[0]<9 and -10<y-WIATRAK[1]<6
def drz(g,x,y,h):
    l=blizej(x,y)
    if bliskoWiatraka(x,y): return
    if l in KUKU or l in ZBOZE and g.R()<.7: return    # w łanie drzewo to rzadkość
    if l=='f' : return jablon(g,x,y,min(h-5,2.4))
    g.drzewo(x,y,min(h-4.8,g.los([2.5,3,3.5])),g.los([2.,2.4,2.5]),g.los([('drzewo1','drzewo2'),('drzewo2','l1laka'),('drzewo3','drzewo4')]))
def nis(g,x,y,h):
    l=blizej(x,y)
    if abs(x-WIATRAK[0])<4 and abs(y-WIATRAK[1])<4 or l in ZBOZE+KUKU: return
    r=g.R()
    if r<.44: g.krzak(x,y,min(h/1.4,g.los([.8,1.,1.15])),g.los([('drzewo5','drzewo6'),('drzewo3','drzewo4'),('drzewo1','drzewo2')]))
    elif r<.6: slonecznik(g,x,y,min(h+.2,1.9)) if l in'bhk' else kepa(g,x,y)
    elif r<.86: kepa(g,x,y)
    elif r<.94: g.kamien(x,y,min(h/1.3,.95))
    else: g.kwiat(x,y)
def drobne(g):
    R=g.R; los=g.los
    G=type(g).podloga.__globals__          # tablice z las.py: odległość od podłogi i dopuszczalna wysokość
    pole={}
    for a in range(1,G['W_']-1):
        for b in range(1,G['H_']-1):
            if 1<=G['D'][a,b]<=7:
                x,y=a-G['MG']-SX+.5,b-G['MG']-SY+.5; l=blizej(x,y)
                if l in ZBOZE+KUKU: pole.setdefault(l,[]).append((x,y,float(G['HM'][a,b]),G['D'][a,b]))
    def klosy(x,y,z,d):
        if R()<(.75 if d<3 else .4): klos(g,x+(R()-.5)*.6,y+(R()-.5)*.6,z-.1)
    for l,q in pole.items():
        if l in KUKU: lan(g,q,2.1,.35,['l1kuku','l1kuku','l1kukuc'],czubKuku(g))
        else: lan(g,q,1.25,.35,['l1siano','l1siano','l1siano','l1siano','l1zbozec'],klosy)
    wiatrak(g,*WIATRAK)
    # rzeczy, po których poznaje się polanę
    K=g.kratka
    def st(i,j,f,*a,r=1.6,du=0,dv=0): x,y=K(i,j); f(g,x+du,y+dv,*a); g.zajmij(x+du,y+dv,r)
    st(3,12,studnia,r=2.6); st(9,12,lambda g,x,y:g.plotek(x,y,3.6,90)); st(3,9,woz,8,r=3.2,dv=1.)
    st(11,17,snopek); st(12,22,woz,0,r=3.2); st(17,22,lambda g,x,y:kostki(g,x,y,0),r=2.4)
    st(20,11,bela,20,r=2); st(24,13,bela,80,r=2); st(25,11,bela,-30,r=2); st(20,14,bela,90,r=2); st(22,15,lambda g,x,y:kostki(g,x,y,90),r=2.4)
    for i,j,c in((22,17,'niebj'),(24,17,'roz'),(20,19,'zielj'),(23,22,'niebj'),(25,21,'zielj'),(26,19,'roz')): st(i,j,ulik,c,r=1.5)
    st(35,21,koryto,0,r=2); st(30,20,koryto,90,r=2); st(29,17,straszek,-12,'czerc',r=1.6); st(34,17,straszek,14,'nieb',r=1.6); st(27,16,g.__class__.drogowskaz,r=1.4)
    for i,j in((18,3),(22,4),(20,6)): st(i,j,jablon,r=1.7,dv=1)
    st(7,4,lambda g,x,y:kostki(g,x,y,30),r=2.4); st(12,3,snopek); st(3,3,snopek)
    # płotek wokół pastwiska
    for j in range(U.wier):
        for i in range(U.kol):
            if U.p[j][i]=='i':
                x,y=K(i,j)
                for a,b in((1,0),(-1,0),(0,1),(0,-1)):
                    if U.p[j+b][i+a]==' ': g.plotek(x+a*2.1,y-b*2.1,4.,90 if a else 0)
    def nakl(x,y): i,j=int((x+SX)//4),int((SY-y)//4); return 0<=j<U.wier and 0<=i<U.kol and U.z[j][i]=='='
    def w(l): return lambda x,y: g.litera(x,y) in l and g.odSzlaku(x,y)>1.4 and not nakl(x,y)
    g.rozrzuc(26,snopek,1.1,2.2,w('c')); g.rozrzuc(6,lambda g,x,y:bela(g,x,y,R()*180),1.8,3,w('g')); g.rozrzuc(4,lambda g,x,y:bela(g,x,y,R()*180,.9),1.8,5,w('n'))
    g.rozrzuc(12,lambda g,x,y:g.kamien(x,y,los([.5,.7,.9])),1.2,4,w('abdeikn')); g.rozrzuc(10,lambda g,x,y:g.krzak(x,y,.85),1.2,5,w('abdef'))
    g.rozrzuc(30,lambda g,x,y:g.trzcina(x,y),.5,.2,lambda x,y:g.litera(x,y)=='d' and any(g.wodaTu(x+a,y+b) for a,b in((1.5,0),(-1.5,0),(0,1.5),(0,-1.5))))
    g.rozrzuc(90,kepa,.6,.7,w('abdefhikl')); g.rozrzuc(150,mak,.4,.3,w('b')); g.rozrzuc(26,slonecznik,.6,1.4,w('bk')); g.rozrzuc(90,lambda g,x,y:g.kwiat(x,y,los(['roz','papier','fioletj'])),.4,.3,w('h')); g.rozrzuc(110,mak,.4,.8,w('adefikn'))
    def widly(g,x,y):
        g.obj()
        with g.at(x,y,0,R()*360): g.b(0,0,0,.2,.2,2.2,'pien'); g.b(0,0,2.1,1.1,.2,.2,'stal'); [g.b(a,0,2.2,.16,.16,.8,'stalj') for a in(-.45,0,.45)]
    brzeg=lambda x,y: g.litera(x,y)=='j' and not all(g.podloga(x+a,y+b) for a,b in((-4,0),(0,4),(-3,3),(4,0),(0,-4),(3,-3)))
    g.rozrzuc(3,widly,.6,9,brzeg); g.rozrzuc(4,lambda g,x,y:bela(g,x,y,R()*180),1.7,9,brzeg); g.rozrzuc(5,lambda g,x,y:snopek(g,x,y,1.),1.2,6,brzeg)
    def scier(g,x,y): g.obj(.3); [g.b(x+a,y,0,.14,.14,.3+R()*.2,'l1zbozec') for a in(-.4,0,.4)]
    g.rozrzuc(150,scier,.4,.1,w('cj')); g.rozrzuc(26,lambda g,x,y:(g.obj(.3),g.b(x,y,0,.42,.42,.4,'czer'),g.b(x,y,.4,.1,.1,.16,'pien')),.4,.4,w('f'))
    for i,j in((5,16),(14,15),(28,19)): x,y=K(i,j); g.swiatlo(x,y,0.1)
def wejscie(g,x,y):                        # brama z polnych desek, na belce kłosy i lampka
    g.obj()
    for q in(-1,1): g.b(x+q*3.,y+1.2,0,.7,.7,5.,'pien'); g.b(x+q*3.,y+1.2,0,1.2,1.2,.5,'skala'); g.b(x+q*3.,y+1.2,3.2,1.5,1.3,1.5,'l1siano'); g.b(x+q*3.,y+1.2,3.7,1.6,1.4,.3,'czerc')
    g.b(x,y+1.2,5.,8.,.6,.6,'wieko'); g.b(x,y+.8,4.1,3.6,.24,1.,'wieko')
    for a in(-.9,0,.9): g.b(x+a,y+.62,4.6,.4,.1,.36,'krem')
    g.b(x,y+.62,4.25,1.3,.1,.34,'krem')
    for q in(-2.2,2.2): g.b(x+q,y+1.1,4.4,.1,.1,.7,'tusz'); g.b(x+q,y+1.1,3.9,.5,.5,.6,'swiatlo','glow')
    g.swiatlo(x,y,4.5)
BIOM=dict(ziemia=ziemia,spod=spod,drzewa=[(1,drz)],niskie=[(1,nis)],drobne=drobne,wejscie=wejscie,rozstaw=6.4,kreska='drzewo2')
WIDOK=(20,12)
# ---------- poziomy las1p1 (miasteczko kowbojów) i las1p2 (ogrody królowej pszczół): rzeczy tylko do atlasu ----------
ZIE=('skoraj fioletj zloto','skoraj zloto')
def saloon(g,x,y):                         # fałszywa fasada z wahadłowymi drzwiami i łapą na szyldzie
    g.obj(); g.b(x,y,0,11.,5.4,.5,'skrzynia'); g.b(x,y+.6,.5,9.6,4.,4.2,'wieko')
    for i in range(9): g.b(x-4.4+i*1.1,y-1.45,.5,.14,.12,4.2,'pien')
    g.obj(); g.b(x,y-1.2,4.7,10.4,.7,2.6,'l1zbozec'); g.b(x,y-1.2,7.3,7.4,.7,1.1,'l1zbozec'); g.b(x,y-1.2,8.4,4.6,.7,.5,'pien')
    g.b(x,y-1.2,7.2,10.8,.9,.3,'pien'); g.b(x,y-1.62,5.1,7.4,.2,1.8,'czerc'); g.b(x,y-1.75,5.4,2.,.1,.8,'papier'); [g.b(x+a,y-1.75,6.3,.5,.1,.4,'papier') for a in(-.7,0,.7)]
    for q in(-1,1): g.b(x+q*2.6,y-1.75,5.6,1.3,.1,.3,'l1zboze'); g.b(x+q*2.6,y-1.75,6.1,1.3,.1,.3,'l1zboze')
    g.obj(); g.b(x,y+.8,4.7,9.2,3.4,.5,'pien'); g.b(x,y+1.,5.2,7.6,2.4,.5,'skrzynia')
    g.b(x,y-1.5,.5,2.6,.2,3.1,'tusz'); [g.b(x+q*.7,y-1.62,1.3,1.1,.16,1.5,'cegla') for q in(-1,1)]; [g.b(x+q*.7,y-1.72,1.5+k*.45,.8,.08,.14,'ceglac') for q in(-1,1) for k in(0,1,2)]
    for q in(-1,1): g.b(x+q*3.2,y-1.5,1.6,1.7,.2,1.6,'pien'); g.b(x+q*3.2,y-1.6,1.75,1.3,.14,1.3,'swiatlo','glow'); g.b(x+q*3.2,y-1.7,1.75,.14,.1,1.3,'pien')
    g.obj()                               # podcień na słupach, poręcz do koni i koryto
    g.b(x,y-2.6,3.9,11.,2.4,.3,'czerc'); g.b(x,y-3.7,3.8,11.2,.3,.5,'pien')
    for a in(-5.,-1.9,1.9,5.): g.b(x+a,y-3.5,.4,.4,.4,3.5,'pien')
    g.obj(); g.b(x+3.6,y-4.8,1.1,3.2,.25,.25,'pien'); [g.b(x+3.6+q*1.4,y-4.8,0,.3,.3,1.3,'pien') for q in(-1,1)]
    g.swiatlo(x,y-5.,4.)
def wieza_wodna(g,x,y):                    # beczka na nogach nad miasteczkiem
    g.obj()
    for a in(-1,1):
        for b in(-1,1): g.b(x+a*1.6,y+b*1.6,0,.45,.45,4.6,'pien')
    for z in(1.3,3.): g.b(x,y-1.6,z,3.4,.25,.25,'skrzynia'); g.b(x+1.6,y,z,.25,3.4,.25,'skrzynia')
    g.obj(); g.b(x,y,4.5,5.,5.,.4,'pien')
    for w,d in((4.6,2.4),(2.4,4.6),(3.8,3.8)): g.b(x,y,4.9,w,d,3.4,'wieko')
    for z in(5.4,7.4):
        for w,d in((4.7,2.5),(2.5,4.7),(3.9,3.9)): g.b(x,y,z,w,d,.25,'stal')
    for i in range(4): g.b(x,y,8.3+i*.45,5.2-i*1.2,5.2-i*1.2,.45,'czerc')
    g.b(x+.4,y-2.5,3.6,.5,.7,1.4,'stal'); g.b(x+.4,y-2.9,2.9,.35,.35,.8,'stalj')
def barylka(g,x,y,k=1.,c='wieko'):
    g.obj()
    with g.at(x,y,0,0,k):
        for w,d in((1.6,.9),(.9,1.6),(1.35,1.35)): g.b(0,0,0,w,d,1.8,c)
        for z in(.3,1.3):
            for w,d in((1.7,1.),(1.,1.7),(1.45,1.45)): g.b(0,0,z,w,d,.2,'stal')
        g.b(0,0,1.8,1.1,1.1,.06,'pien')
def barylki(g,x,y): barylka(g,x-.9,y+.3); barylka(g,x+.9,y+.1,.95); barylka(g,x+.1,y-1.1,.8,'skrzynia')
def afisz(g,x,y):                          # WANTED: list gończy za kotkiem
    g.obj(); [g.b(x+q*1.1,y,0,.3,.3,3.2,'pien') for q in(-1,1)]; g.b(x,y,1.1,2.6,.24,2.,'wieko')
    g.b(x,y-.16,1.2,1.8,.1,1.8,'krem'); g.b(x,y-.24,2.65,1.4,.06,.22,'czerc'); g.b(x,y-.24,1.75,.9,.06,.7,'pien'); [g.b(x+q*.32,y-.24,2.45,.24,.06,.16,'pien') for q in(-1,1)]; g.b(x,y-.24,1.35,1.2,.06,.2,'pien')
def kolo(g,x,y,r=0):                       # koło od wozu
    g.obj()
    with g.at(x,y,0,r):
        for i in range(14): a=i*math.pi/7; g.b(math.cos(a)*1.2,0,1.2+math.sin(a)*1.2,.56,.34,.5,('pien','skrzynia')[i%2])
        g.b(0,0,.2,.2,.2,2.3,'wieko'); g.b(0,0,1.32,2.3,.2,.2,'wieko')
        g.b(0,-.1,1.15,.55,.44,.55,'czerc')
def czacha(g,x,y):                         # czaszka byka na paliku
    g.obj(); g.b(x,y,0,.35,.35,1.5,'pien'); g.b(x,y-.1,1.4,1.1,.8,1.,'krem'); g.b(x,y-.4,1.1,.7,.5,.5,'papier'); [g.b(x+q*.3,y-.54,1.75,.28,.1,.3,'tusz') for q in(-1,1)]
    for q in(-1,1): g.b(x+q*.95,y,2.1,.9,.3,.3,'papier'); g.b(x+q*1.35,y,2.3,.3,.3,.55,'papier')
def poj(g,x,y):                            # siodło na płotku
    g.plotek(x,y,3.4,0); g.obj(); g.b(x,y,1.3,1.2,1.3,.3,'skora'); g.b(x,y,1.6,1.,.5,.35,'pien'); g.b(x,y-.7,.6,.7,.14,.8,'skora'); g.b(x,y-.76,.3,.4,.1,.4,'stalj')
def ulW(g,x,y):                            # pleciony ul wielki jak dom, z balkonem dla królowej
    g.obj()
    for i,(w,h) in enumerate(((7.4,1.3),(8.,1.4),(7.6,1.4),(6.8,1.3),(5.4,1.2),(3.6,1.),(1.6,.8))):
        z=(0,1.3,2.7,4.1,5.4,6.6,7.6)[i]
        for a,b in((1.,.5),(.5,1.),(.8,.8)): g.b(x,y,z,w*a,w*b,h,('l1siano','l1zboze')[i%2])
        for a,b in((1.02,.52),(.52,1.02),(.82,.82)): g.b(x,y,z,w*a,w*b,.2,'l1zbozec')
    g.b(x,y,8.4,.5,.5,.6,'zloto'); g.obj()
    g.b(x,y-3.9,0,2.4,.6,2.5,'l1zbozec'); g.b(x,y-4.1,0,1.7,.5,2.1,'tusz'); g.b(x,y-4.3,0,2.6,1.2,.3,'skora')
    g.b(x,y-3.7,4.1,2.6,1.2,.3,'skora'); g.b(x,y-3.5,4.4,1.6,.3,1.4,'tusz'); [g.b(x+q,y-4.2,4.4,.2,.2,.6,'zloto') for q in(-1.1,0,1.1)]
    g.b(x+3.5,y,3.,.6,1.3,1.1,'tusz'); g.b(x+3.8,y,2.6,.3,1.6,.4,'swiatlo'); g.b(x+3.85,y-.4,1.6,.2,.5,1.,'swiatlo'); g.swiatlo(x,y-5.4,3.4)
def plaster(g,x,y,r=0,k=1.):               # stojący plaster miodu: sześciokąty, z jednego kapie
    g.obj()
    with g.at(x,y,0,r,k):
        g.b(0,.1,0,4.2,.7,.5,'l1zbozec')
        for i in range(4):
            for j in range(3):
                a=-1.65+i*1.1; z=.4+j*1.05+(i%2)*.5
                g.b(a,0,z,1.12,.6,1.08,'l1zbozec'); g.b(a,-.3,z+.14,.8,.12,.8,('zloto','l1zboze','tusz','zloto','l1siano')[(i*2+j*3)%5])
        g.b(-.55,-.42,.5,.3,.12,1.1,'swiatlo'); g.b(.55,-.42,1.6,.24,.12,.7,'swiatlo')
def sloj(g,x,y,k=1.):
    g.obj()
    with g.at(x,y,0,0,k):
        for w,d in((1.7,.9),(.9,1.7),(1.4,1.4)): g.b(0,0,0,w,d,1.7,'zloto')
        for w,d in((1.8,1.),(1.,1.8),(1.5,1.5)): g.b(0,0,1.7,w,d,.4,'czerj')
        g.b(0,-.9,.5,1.1,.1,.8,'papier'); g.b(0,-.96,.75,.5,.06,.3,'czer')
def lawenda(g,x,y):
    g.obj(.3)
    for _ in range(5): a,b,h=(g.R()-.5)*1.1,(g.R()-.5)*1.1,.45+g.R()*.35; g.b(x+a,y+b,0,.14,.14,h,'drzewo5'); g.b(x+a,y+b,h,.24,.24,.62,('fiolet','fioletj','oknod')[int(g.R()*3)])
def tulipan(g,x,y,c='czerj',h=2.6):        # kwiat wielki jak drzewo
    g.obj(); g.b(x,y,0,.4,.4,h,'drzewo5')
    for q,z in((1,.3),(-1,.7)): g.b(x+q*.7,y,z,1.2,.5,.3,'drzewo6'); g.b(x+q*1.2,y,z+.25,.5,.4,.8,'drzewo4')
    g.b(x,y,h,1.8,1.8,1.,c); g.b(x,y,h+1.,2.,2.,.5,c)
    for a,b in((-.7,-.7),(.7,-.7),(-.7,.7),(.7,.7)): g.b(x+a,y+b,h+1.5,.6,.6,.7,c)
    g.b(x,y,h+1.5,1.,1.,.2,'zloto')
def altana(g,x,y):                         # łuk z różami nad ogrodową ławką
    g.obj(); [g.b(x+q*2.,y+b,0,.4,.4,4.2,'papier') for q in(-1,1) for b in(-.8,.8)]; g.b(x,y,4.2,5.2,2.4,.35,'papier'); g.b(x,y,4.55,3.8,1.8,.35,'papier')
    g.b(x,y+.3,.7,3.2,1.,.25,'niebj'); g.b(x,y+.8,.95,3.2,.2,1.1,'niebj'); [g.b(x+q*1.3,y+.3,0,.25,.9,.7,'niebj') for q in(-1,1)]
    g.obj()
    for i in range(11):
        a=i/10; u=-2.4+4.8*a; g.b(x+u,y-.95+(i%3)*.5,4.6+math.sin(a*3.14)*.5,.8,.8,.6,('drzewo5','drzewo6')[i%2])
        if i%2==0: g.b(x+u,y-1.2,4.9+math.sin(a*3.14)*.5,.55,.5,.5,('roz','czerj','papier')[i%3])
    for q in(-1,1):
        for k in range(3): g.b(x+q*2.1,y-1.,.6+k*1.3,.7,.5,.8,('drzewo5','drzewo6')[k%2]); g.b(x+q*2.1,y-1.25,1.+k*1.3,.45,.3,.45,('czerj','roz','papier')[k])
def atlas(rz):
    rz('saloon',saloon); rz('wieza',wieza_wodna); rz('barylki',barylki,lambda g,x,y:barylka(g,x,y)); rz('afisz',afisz); rz('kolo',*obr(kolo,10,80)); rz('czacha',czacha); rz('siodlo',poj)
    rz('ulW',ulW); rz('plaster',*obr(plaster,0,90,-14)); rz('sloj',sloj,lambda g,x,y:(sloj(g,x-.8,y,.8),sloj(g,x+.8,y-.3,1.1))); rz('lawenda',*ile(lawenda,4))
    rz('tulipan',*[(lambda c,h:lambda g,x,y:tulipan(g,x,y,c,h))(c,h) for c,h in(('czerj',2.6),('fioletj',3.4),('roz',2.),('papier',3.))]); rz('altana',altana)
if __name__=='__main__':
    U.sprawdz(); n=sum(U.z[j][i] in KTO for j in range(U.wier) for i in range(U.kol)); print('grupy',n,'potwory',sum(KTO.get(c,0) for r in U.z for c in r)); U.zapisz(KLIENT+'/UkladLas1.luau')
