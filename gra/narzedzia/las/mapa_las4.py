# Kraina 4: grzybowy jar. Zejście w dół wąwozu: start na górze ekranu, arena wiedźmy na dole.
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad()
# ---------- układ ----------
U.pole('a',5,4.4,3,2.4,3)                                            # wejście do jaru
U.sciezka('b',[(8.5,4.5),(10,5.5)])
U.pole('c',13.5,6,3.4,3.4,2.4)                                       # czarci krąg: rozwidlenie
U.sciezka('d',[(17.5,4.5),(19,4)])
U.pole('e',23,5,4,3.2,2.5)                                           # kryształowe jeziorko
U.sciezka('f',[(27.5,5),(29,5.5)])
U.pole('g',33,5.6,4,3.7,2.8)                                         # wioska z grzybowych domków (kot z zadaniem)
U.sciezka('h',[(11.5,10),(9.5,11.5)])
U.pole('i',5.8,14.4,3.8,3.4,2.8)                                     # kretowiska
U.sciezka('j',[(10.5,14.5),(12,14)])
U.pole('k',16.6,13.8,4.2,3.2,2.6)                                    # olbrzymi grzyb
U.sciezka('l',[(21,12),(22,11.5)])
U.pole('m',26,11.2,3.9,2.7,2.6)                                      # ćmi gaj
U.sciezka('n',[(33.5,10),(33,11.5),(30.5,12)])                       # schodki pod areną
U.sciezka('w',[(31.5,13.5),(31.5,13.5)])
U.pole('o',31,19,4.9,4.4,3)                                        # arena
U.sciezka('p',[(5.5,18.5),(5.5,19)])
U.pole('q',5.5,21.5,3.2,1.9,3)                                       # ślepy zaułek
U.sciezka('r',[(16.5,17.5),(16.5,18.5)])
U.pole('s',17,21,4.6,2.4,2.8)                                        # jama ślimaków
U.pole('t',23.2,16.4,1.8,1.9,3); U.sciezka('t',[(21,15.5),(22,16)],2)# legowisko ze strzeżoną skrzynią
U.sciezka('u',[(21.5,21),(25,20.5)])                                 # tylne wejście na arenę
U.pole('v',10.6,18.6,1.6,1.6,4)
U._d('v',11,16)                                                      # ukryta komnata za murem
U.gladz()
U.woda(23,5.4,1.9,1.4); U.kladka(21,5,25,5); U.woda(14,20.4,.8,.9)   # jeziorka
for l in([(4,4),(8,4.5)],[(10,5.5),(13,6),(17.5,4.5)],[(19,4.4),(23,5),(27.5,5)],[(29,5.5),(33,5.6),(33.5,10)],[(13,6),(11.5,10)],[(9.5,11.5),(6,14.4),(10.5,14.5)],[(12,14),(16.6,13.8),(21,12)],[(22,11.5),(26,11.4),(30.5,12)],
         [(31.5,13.5),(31,19)],[(6,14.4),(5.5,18.5)],[(5.5,19),(5,21)],[(16.6,13.8),(16.5,17.5)],[(16.5,18.5),(17,20.6),(21.5,21)],[(25,20.5),(31,19)]): U.droga(l)
D=U.daj
D('S',4,4); D('M',31,19)
D('L',11,16); D('H',10,19)
D('C',7,22); D('C',25,3); D('C',20,22)
D('E',23,17); D('A',15,22)
D('Q',34,4); D('k',4,22)
for z,l in dict(
    r=[(13,4),(9,11),(21,6),(18,16),(33,12)],                        # purchawki
    p=[(31,7),(4,14),(14,13),(24,10),(20,20)],                       # nornice w kapeluszach
    b=[(12,8),(8,13),(28,12)],                                       # kret i nornice
    g=[(5,16),(19,13)],                                              # dwa krety
    o=[(24,7),(17,11),(5,21)],                                       # plujki
    s=[(22,3),(18,21),(35,8)],                                       # ślimak i purchawki
    e=[(32,4),(26,12),(16,16)],                                      # ćma, plujka, nornica
    f=[(16,20),(23,20)],                                             # ćma i ślimak
    N=[(16,5),(24,12)]).items():
    for i,j in l: D(z,i,j)
for i,j in((7,6),(10,5),(26,4),(36,5),(3,13),(13,15),(27,9),(8,21)): D('h',i,j)
WIDOK=(14,5)
# ---------- wygląd ----------
import math,random
KAP=[('l4kap','oknod'),('l4mag','chaosj'),('oslonac','oslona'),('niebc','niebj'),('chaosc','l4mag')]   # kapelusz i jego jaśniejszy czubek
def dysk(g,x,y,z,w,h,c,kind='plain'):
    g.b(x,y,z,w,w*.5,h-.03,c,kind); g.b(x,y,z,w*.5,w,h-.015,c,kind); g.b(x,y,z,w*.8,w*.8,h,c,kind)   # wierzchy na różnych wysokościach, bo wspólna płaszczyzna rzuca cień sama na siebie
def swieci(c): return 'l4blask' if c in('oslonac','niebc') else 'l4blaskf'
def muchomor(g,x,y,h,w=None,k=None):      # szeroki kapelusz w kropki, pod spodem świecące blaszki
    a,b=k or g.los(KAP); w=w or min(7.,max(3.,h*.72)); s=swieci(a); n=h-w*.34; g.obj(); x,y=round(x*2)/2,round(y*2)/2
    dysk(g,x,y,0,w*.36,.5,'l4trz'); dysk(g,x,y,.5,w*.24,n-.5,'l4trz'); dysk(g,x,y,n*.62,w*.42,.3,'fioletj')
    dysk(g,x,y,n-.35,w*.82,.35,s,'glow'); dysk(g,x,y,n,w,w*.13,a); dysk(g,x,y,n+w*.13,w*.84,w*.11,a); dysk(g,x,y,n+w*.24,w*.56,w*.1,b)
    for q in range(5): r=q*72+20; g.b(x+math.cos(math.radians(r))*w*.33,y+math.sin(math.radians(r))*w*.33,n+w*.2,w*.12,w*.12,w*.07,s,'glow')
    g.b(x+w*.12,y-w*.06,n+w*.33,w*.16,w*.16,w*.05,s,'glow')
def dzwonek(g,x,y,h):                     # smukły, z kapeluszem jak dzwon i świecącym rąbkiem
    a,b=g.los(KAP[2:4]+KAP[:1]); s=swieci(a); g.obj(); p=(g.R()-.5)*1.6
    for i in range(4): g.b(x+p*(i/4)**2,y,i*h*.17,.62-.05*i,.62-.05*i,h*.18,'l4trz')
    X=x+p*.8; z=h*.6; dysk(g,X,y,z-.2,2.5,.25,s,'glow'); dysk(g,X,y,z,2.8,h*.09,a); dysk(g,X,y,z+h*.09,2.3,h*.12,a); dysk(g,X,y,z+h*.21,1.5,h*.1,b); g.b(X,y,z+h*.31,.6,.6,h*.06,b)
def smardz(g,x,y,h):                      # smardz: wysoki kapelusz jak plaster miodu
    g.obj(); w=min(2.8,h*.4); dysk(g,x,y,0,w*.62,h*.32,'l4trz'); z=h*.3; n=4
    for i in range(n):
        q=w*(1,1.02,.82,.5)[i]; dysk(g,x,y,z,q,h*.17,'buryp' if i%2 else 'wrogj')
        for r in range(0,360,60): g.b(x+math.cos(math.radians(r+i*30))*q*.42,y+math.sin(math.radians(r+i*30))*q*.42,z+h*.04,q*.2,q*.2,h*.08,'tusz')
        z+=h*.17
def huby(g,x,y,h):                        # martwy pień z hubami jak półki
    g.obj(); x,y=round(x),round(y); c,b=g.los(KAP); s=swieci(c); dysk(g,x,y,0,1.9,.5,'mrokj'); dysk(g,x,y,.5,1.35,h*.8,'wrog'); g.b(x+.3,y,h*.8,.6,.7,h*.2,'wrog'); g.b(x-.9,y+.1,h*.62,1.2,.4,.4,'wrog')
    for i in range(int(h//1.5)):
        r=(-60,20,-110)[i%3]; X,Y=x+math.cos(math.radians(r))*1.,y+math.sin(math.radians(r))*1.; z=1+i*1.35
        g.b(X,Y,z-.16,1.5,1.3,.17,s,'glow'); g.b(X,Y,z,1.7,1.5,.3,c); g.b(X,Y,z+.3,1.1,1.,.2,b)
def koral(g,x,y,h):                       # koralowiec: rozgałęzione palce ze świecącymi czubkami
    h=min(h,4.4); g.obj(); c=g.los(['l4mag','fiolet','oknod']); dysk(g,x,y,0,1.5,.7,c)
    for i in range(7):
        r=math.radians(i*51); q=.0 if i==6 else .62; e=h*(.55+.45*((i*37)%10)/10); g.b(x+math.cos(r)*q,y+math.sin(r)*q,.5,.42,.42,e*.6,c); g.b(x+math.cos(r)*q*1.5,y+math.sin(r)*q*1.5,.5+e*.45,.38,.38,e*.4,c); g.b(x+math.cos(r)*q*1.5,y+math.sin(r)*q*1.5,.5+e*.85,.42,.42,.4,'l4blaskf','glow')
def krysztal(g,x,y,k=1.,c=None):
    a,b=c or g.los([('oslona','oslonaj'),('fiolet','l4blaskf'),('oslona','l4blask')]); g.obj()
    for i in range(5):
        r=math.radians(i*72+g.R()*30); q=(0 if i==4 else .55)*k; e=(2.4 if i==4 else .8+g.R()*.9)*k
        with g.at(x+math.cos(r)*q,y+math.sin(r)*q,0,i*31): g.b(0,0,0,.52*k,.52*k,e,a); g.b(0,0,e,.3*k,.3*k,.35*k,b,'glow')
def grzybki(g,x,y,k=1.,typ=.5,n=3):       # kępka małych świecących grzybków
    g.obj(typ); a,b=g.los(KAP); s=swieci(a)
    for i in range(n):
        r=math.radians(i*125+g.R()*40); q=(.0 if i==0 else .62)*k; e=(1.2,.75,.5,.6)[i%4]*k; X,Y=x+math.cos(r)*q,y+math.sin(r)*q
        g.b(X,Y,0,.24*k,.24*k,e,'l4trz'); g.b(X,Y,e-.08,.62*k,.62*k,.1,s,'glow'); g.b(X,Y,e,.9*k,.62*k,.2*k,a); g.b(X,Y,e,.62*k,.9*k,.2*k,a); g.b(X,Y,e+.2*k,.5*k,.5*k,.16*k,b)
def glaz(g,x,y,k=1.):                     # omszały głaz
    g.obj(); g.b(x,y,0,1.7*k,1.4*k,.9*k,'skala'); g.b(x+.3*k,y+.15*k,.9*k,1.*k,.9*k,.5*k,'skalaj'); g.b(x-1.*k,y-.4*k,0,.7*k,.8*k,.5*k,'skala'); g.b(x-.2*k,y+.1*k,.9*k,.9*k,.9*k,.14,'l4tur'); g.b(x+.35*k,y+.1*k,1.4*k,.7*k,.6*k,.12,'oslonac')
def korzen(g,x,y,h=2.,rot=None):          # korzeń, który wychodzi z ziemi łukiem
    g.obj(); rot=g.R()*180 if rot is None else rot
    with g.at(x,y,0,rot):
        for i in range(-3,4): z=h*(1-(i/3.2)**2); g.b(i*.75,0,max(0,z-.45),.85,.62,.6,'wrog' if i%2 else 'buryp')
        g.b(0,0,h+.1,.7,.5,.12,'oslonac'); g.b(2.4,0,0,1.1,1.,.5,'buryp'); g.b(-2.4,0,0,1.1,1.,.5,'buryp')
def slepia(g,x,y,k=1.):                   # ciemny krzak, z którego coś patrzy
    g.obj(); dysk(g,x,y,0,2.1*k,.8*k,'l4las'); dysk(g,x,y,.8*k,1.5*k,.5*k,'mrokj')
    for q in(-.3,.3): g.b(x+.45*k+q*k,y-.86*k+q*k*.15,.62*k,.24*k,.14,.26*k,'blyskj','glow')
def paprotka(g,x,y): g.paproc(x,y,.95,g.los(['oslonac','l4turc','guzik']))
def kopiec(g,x,y,k=1.,krecik=False):      # kretowisko
    g.obj(); dysk(g,x,y,0,2.6*k,.4*k,'wrog'); dysk(g,x,y,.4*k,1.9*k,.4*k,'buryp'); dysk(g,x,y,.8*k,1.1*k,.3*k,'wrog')
    if krecik: g.b(x,y,1.1*k,.34,.34,.5,'l4trz'); g.b(x,y,1.5*k,.8,.8,.25,'l4mag')
    for r in(20,140,250): g.b(x+math.cos(math.radians(r))*1.4*k,y+math.sin(math.radians(r))*1.4*k,0,.4,.35,.25,'buryp')
def domek(g,x,y,k=1.,c=('czerc','czerc'),okno='swiatlo',kom=True):   # grzybowy domek: drzwi i okna patrzą na polanę (w stronę widza)
    g.obj()
    with g.at(x,y,0,0,k):
        dysk(g,0,0,0,4.6,.4,'skala'); dysk(g,0,0,.4,3.6,1.2,'l4trz'); dysk(g,0,0,1.6,3.3,2.6,'l4trz'); dysk(g,0,0,.4,3.75,.35,'fioletj')
        g.b(-.1,-1.86,.4,1.25,.2,2.1,'pien'); g.b(-.1,-1.92,2.5,1.5,.24,.28,'wieko'); g.b(.25,-1.98,1.3,.16,.12,.16,'zloto'); g.b(-.1,-2.4,0,1.7,1.1,.28,'skalaj'); g.b(-.1,-1.95,1.9,.5,.1,.45,okno,'glow')
        g.b(1.72,.1,1.7,.24,1.2,1.2,okno,'glow'); g.b(1.82,.1,2.24,.14,1.3,.14,'pien'); g.b(1.82,.1,1.7,.14,.14,1.2,'pien'); g.b(1.86,.1,1.45,.34,1.6,.22,'wieko'); g.b(1.92,.4,1.67,.24,.3,.3,'l4mag'); g.b(1.92,-.2,1.67,.24,.3,.3,'zloto')
        dysk(g,0,0,4.1,4.4,.24,'l4blaskf','glow'); dysk(g,0,0,4.3,5.4,.8,c[0]); dysk(g,0,0,5.1,4.6,.7,c[0]); dysk(g,0,0,5.8,3.2,.6,c[0]); dysk(g,0,0,6.4,1.6,.4,c[1])
        for a,b_,z in((1.9,-1.1,5.1),(-1.2,-1.7,5.1),(.8,-.8,5.8),(1.7,1.,5.1),(.1,-2.2,4.5),(2.4,.3,4.6)): g.b(a,b_,z-.1,.7,.7,.4,'papier')
        if kom: g.b(-1.2,.8,5.6,.75,.75,1.8,'skala'); g.b(-1.2,.8,7.4,.95,.95,.22,'skalaj')
    g.swiatlo(x+2.8*k,y-.4*k,3.4*k); g.swiatlo(x,y-3.4*k,2.8*k)
def olbrzym(g,x,y,h=15.,w=11.,k=('l4kap','oknod')):        # olbrzymi grzyb: widać go z daleka
    g.obj(); n=h*.66; s='l4blaskf'
    for i,(q,z) in enumerate(((4.4,0),(3.6,.8),(3.,2.),(2.6,4.),(2.6,6.4))): dysk(g,x,y,z,q,(n-z) if i==4 else 2.6,'l4trz')
    dysk(g,x,y,n*.55,4.4,.4,'fioletj'); dysk(g,x,y,n*.55-.3,3.6,.3,'fioletj')
    dysk(g,x,y,n-.7,w*.6,.5,s,'glow'); dysk(g,x,y,n-.3,w*.88,.4,'l4blask','glow'); dysk(g,x,y,n,w,1.3,k[0]); dysk(g,x,y,n+1.3,w*.88,1.2,k[0]); dysk(g,x,y,n+2.5,w*.66,1.1,k[0]); dysk(g,x,y,n+3.6,w*.36,.7,k[1])
    for i in range(9): r=math.radians(i*40+10); q=w*(.44 if i%2 else .3); g.b(x+math.cos(r)*q,y+math.sin(r)*q,n+(1.1 if i%2 else 2.3),1.3,1.3,.45,s,'glow')
    for z,r in((1.6,-70),(3.2,-20),(4.8,-85)): g.b(x+math.cos(math.radians(r))*1.8,y+math.sin(math.radians(r))*1.8,z,1.9,1.6,.35,'oslonac'); g.b(x+math.cos(math.radians(r))*1.8,y+math.sin(math.radians(r))*1.8,z-.2,1.6,1.3,.2,'l4blask','glow')
    g.swiatlo(x+3,y-4.5,8.5,'l4blaskf')
def misa(g,x,y):                          # przewrócony kapelusz olbrzyma: miska pełna świecącej rosy
    g.obj(); dysk(g,x,y,0,4.6,.5,'l4mag'); dysk(g,x,y,.5,6.4,.6,'l4mag'); dysk(g,x,y,1.1,7.4,.45,'l4mag'); dysk(g,x,y,1.4,6.6,.2,'chaosj'); dysk(g,x,y,1.5,6.,.12,'l4blask','glow'); g.b(x+1.4,y-.6,1.6,1.,.5,.06,'papier'); g.b(x-1.2,y+.8,1.6,.7,.4,.06,'papier')
    for r in(0,65,130,200,290): g.b(x+math.cos(math.radians(r))*3.,y+math.sin(math.radians(r))*3.,.7,.9,.9,.3,'chaosj')
    with g.at(x-5.2,y-1.4,0,24): g.b(0,0,0,3.4,1.8,1.7,'l4trz'); g.b(0,0,.2,3.4,2.,1.3,'l4trz'); g.b(1.75,0,.3,.1,1.3,1.1,'fioletj')
    g.swiatlo(x,y,7,'l4blask')
def skorupa(g,x,y,k=1.):                  # pusta muszla wielkiego ślimaka
    c=g.los(['chaosj','fiolet','niebj']); g.obj(); dysk(g,x,y,0,2.6*k,1.1*k,c); dysk(g,x+.2,y,1.1*k,1.9*k,.7*k,c); dysk(g,x+.3,y,1.8*k,1.1*k,.5*k,c); g.b(x+.3,y,2.3*k,.4*k,.4*k,.3*k,'papier'); g.b(x-.9*k,y-1.*k,0,1.2*k,.8*k,.9*k,'tusz'); dysk(g,x+.1,y,1.02*k,2.3*k,.12,'papier')
def kokon(g,x,y,h=5.):                    # ćmi kokon na zagiętym patyku
    g.obj()
    for i in range(6): g.b(x-(i/5)**2*1.5,y,i*h/6,.36,.36,h/6+.05,'wrog')
    X=x-2.1; g.b(X+.3,y,h-.25,1.,.3,.25,'wrog'); g.b(X,y,h-1.,.12,.12,.8,'papier'); dysk(g,X,y,h-2.5,.95,1.6,'fioletj'); dysk(g,X,y,h-2.,1.05,.2,'papier'); dysk(g,X,y,h-1.4,1.,.2,'papier'); g.b(X,y-.42,h-2.3,.4,.2,.9,'l4blaskf','glow')
    g.swiatlo(X,y-.6,2.6,'l4blaskf')
def ziemia(g,x,y):
    ax,ay=g.kratka(31,19); d=math.hypot(x-ax,y-ay)
    if g.litera(x,y)=='o':                # arena: spokojna posadzka z jednym czarcim kręgiem
        if 7.4<d<8.6: return 'l4sci',.1
        if d<=7.4: return ('l4zie' if (int(x+200)//2+int(y+200)//2)%2 else 'l4ziec'),0.
    elif g.odSzlaku(x,y)<1.45: return 'l4sci',.1
    q=(int(x+200)//2+int(y+200)//2)%2
    if g.szum(x,y)>.42: return ('l4tur' if q else 'l4turc'),0.
    return ('l4zie' if q else 'l4ziec'),0.
def spod(g,x,y): return 'l4las' if g.szum(x,y)<.3 else 'l4turc' if (int(x+200)//2+int(y+200)//2)%2 else 'l4las'
def brzeg(g,x,y):
    if g.R()<.16: krysztal(g,x,y,.55)
    elif g.R()<.6: g.obj(.3); g.b(x,y,0,.96,.96,.16+.14*(g.R()>.6),g.los(['skala','skalaj','l4turc']))
def wejscie(g,x,y):                       # dwa pochylone grzyby nad ścieżką i sznur lampek między nimi
    g.obj()
    for q in(-1,1):
        X=x+q*4.4
        for i in range(7): g.b(X-q*(i*i*.045),y+1.6,i*.85,.95-.05*i,.95-.05*i,.9,'l4trz')
        X-=q*1.9; dysk(g,X,y+1.6,5.6,3.6,.3,'l4blaskf','glow'); dysk(g,X,y+1.6,5.85,4.4,.75,'l4mag' if q>0 else 'l4kap'); dysk(g,X,y+1.6,6.6,3.3,.6,'l4mag' if q>0 else 'l4kap'); dysk(g,X,y+1.6,7.2,1.6,.4,'chaosj' if q>0 else 'oknod')
        for a,b in((1.2,-1.2),(-1.,-1.3),(0,1)): g.b(X+a,y+1.6+b,6.45,.6,.6,.3,'papier')
    for i in range(6): q=-2.1+i*.84; z=5.1-.45*(1-(q/2.3)**2); g.b(x+q,y+1.4,z,.1,.1,.5,'tusz'); g.b(x+q,y+1.4,z-.4,.42,.42,.45,'l4blask' if i%2 else 'swiatlo','glow')
    g.swiatlo(x,y,5,'l4blask')
def drobne(g):
    K=g.kratka
    def st(f,i,j,r,*a): x,y=K(i,j); f(g,x,y,*a); g.zajmij(x,y,r)
    # czarci krąg: grzybki w kole, można między nimi przejść
    x,y=K(13.3,6.2)
    for i in range(16):
        r=math.radians(i*22.5); X,Y=x+math.cos(r)*6.4,y+math.sin(r)*6.4
        if g.wolne(X,Y,.4): grzybki(g,X,Y,.8,.3,2); g.zajmij(X,Y,.6)
    g.swiatlo(x,y,7,'l4blaskf')
    # olbrzymy za polanami, tam gdzie niczego nie zasłonią
    st(olbrzym,13.1,1.15,5); st(olbrzym,1.3,14.2,5,13.,9.5,('oslonac','oslona')); st(olbrzym,24.6,.55,5,12.,9.,('l4mag','chaosj'))
    # wioska
    st(domek,30.4,2.2,3.6,1.1); st(domek,33.5,1.6,3.4,.9,('l4kap','oknod'),'swiatlo',False); st(domek,36.3,2.8,3.6,1.,('oslonac','oslona'))
    x,y=K(33.2,6.6); g.obj(); dysk(g,x,y,0,2.4,.8,'skala'); dysk(g,x,y,.8,2.,.1,'l4blask','glow'); [g.b(x+q,y,0,.3,.3,2.6,'pien') for q in(-1.15,1.15)]; g.b(x,y,2.6,3.1,2.,.3,'l4mag'); g.b(x,y,2.9,2.,1.3,.3,'chaosj'); g.zajmij(x,y,1.8); g.swiatlo(x,y,3.4,'l4blask')   # studnia
    # kretowiska, miska z rosą, muszle, kokony, kryształy w ukrytej komnacie
    for i,j in((3.4,12.4),(6.8,12.2),(6.2,15.6),(3.2,17.2),(8.6,15.3),(5.2,13.2),(7.8,16.8)): x,y=K(i,j); (kopiec(g,x,y,.9+.25*g.R(),g.R()<.5),g.zajmij(x,y,1.8)) if g.wolne(x,y,1.2) else None
    st(misa,16.9,14.6,5)
    for i,j in((13.2,22.8),(21.,19.6),(18.6,19.4),(14.2,18.9),(17.,22.9)): x,y=K(i,j); (skorupa(g,x,y,.9+.3*g.R()),g.zajmij(x,y,2)) if g.wolne(x,y,1.1) else None
    for i,j in((23.4,9.6),(29.4,9.8),(25.6,9.1),(28.9,13.2),(23.2,13.2)): x,y=K(i,j); kokon(g,x,y,4.6); g.zajmij(x,y,1.6)
    for i,j in((9,17.6),(11.8,18),(9.2,20),(11.6,19.8),(24.6,15.),(22.2,18.2)): x,y=K(i,j); krysztal(g,x,y,1.1); g.zajmij(x,y,1.4)
    x,y=K(10,18.6); g.swiatlo(x,y,6,'l4blask'); x,y=K(23,17); g.swiatlo(x,y,5,'l4blaskf')
    # widownia dookoła areny
    ax,ay=K(31,19)
    g.rozrzuc(20,lambda g,x,y:(glaz if g.R()<.35 else grzybki)(g,x,y,1.),1.,1.4,lambda x,y:g.litera(x,y)=='o' and not g.odScian(x,y,2.6))
    for i in range(12):
        r=math.radians(i*30); X,Y=ax+math.cos(r)*8,ay+math.sin(r)*8; grzybki(g,X,Y,.6,.3,2); g.zajmij(X,Y,.4)
    most=lambda x,y:any(abs(x-a)<2.4 and abs(y-b)<2.4 for a,b in g.miejsca('='))
    nie=lambda x,y:g.litera(x,y)!='o' and g.odSzlaku(x,y)>2.4 and not most(x,y)
    g.rozrzuc(26,lambda g,x,y:glaz(g,x,y,g.los([.7,.9,1.1])),1.4,3.5,nie); g.rozrzuc(12,lambda g,x,y:korzen(g,x,y,g.los([1.2,1.6])),2.2,4,nie); g.rozrzuc(20,lambda g,x,y:krysztal(g,x,y,g.los([.6,.8,1.])),1.1,4,nie)
    g.rozrzuc(34,lambda g,x,y:grzybki(g,x,y,g.los([1.,1.3,1.6]),.5,4),1.2,3.5,nie); g.rozrzuc(70,lambda g,x,y:paprotka(g,x,y),.7,1.6,nie)
    g.rozrzuc(230,lambda g,x,y:grzybki(g,x,y,g.los([.45,.55,.7]),.3,g.los([1,2,3])),.4,.9,lambda x,y:not most(x,y))
    for x,y in g.miejsca('~')[::3]: g.lilia(x+g.R(),y+g.R(),g.los(['guzik','oslonac']),g.los([None,'l4blaskf','papier']))
def lampy(g,x,y,h):                       # co kilka grzybów kładzie na ścieżkę plamę światła
    if g.R()<.16: g.swiatlo(x+1.6,y-1.6,3.6,g.los(['l4blask','l4blaskf']))
WOLNE=[(13.1,1.15,6.5),(1.3,14.2,6),(24.6,.55,5.5),(30.4,2.2,5.4),(33.5,1.6,5),(36.3,2.8,5.4),(37.6,5.,6),(11,16,5.4)]    # tu stoją olbrzymy i domki, a za murem jest przejście, więc las się odsuwa
def z_lampa(f,lampa=True):
    def d(g,x,y,h):
        if any(math.hypot(x-g.kratka(i,j)[0],y-g.kratka(i,j)[1])<r-(0 if lampa is not None else 2.2) for i,j,r in WOLNE): return
        f(g,x,y,h); lampa and lampy(g,x,y,h)
    return d
BIOM=dict(ziemia=ziemia,spod=spod,woda=['oslonac','oslonac','oslona'],brzegwody=brzeg,wejscie=wejscie,drobne=drobne,fuga='l4zie',kreska='l4turc',rozstaw=3.9,prog=5.6,
    drzewa=[(4,z_lampa(lambda g,x,y,h:muchomor(g,x,y,min(h,g.los([5.5,6.5,7.5,8.5,9.5]))))),(2.2,z_lampa(lambda g,x,y,h:dzwonek(g,x,y,min(h,g.los([6,7.5,9]))))),(1,z_lampa(lambda g,x,y,h:smardz(g,x,y,min(h,g.los([5,6,7]))),False)),(1.1,z_lampa(lambda g,x,y,h:huby(g,x,y,min(h,g.los([5.5,7,8]))),False))],
    niskie=[(w,z_lampa(f,None)) for w,f in((3,lambda g,x,y,h:grzybki(g,x,y,min(1.7,max(.8,h)),.5,4)),(1.6,lambda g,x,y,h:glaz(g,x,y,min(h/1.5,g.los([.8,1.,1.2])))),(1.2,lambda g,x,y,h:koral(g,x,y,max(1.4,h*1.2))),(1,lambda g,x,y,h:krysztal(g,x,y,min(1.,h/2))),(1.4,lambda g,x,y,h:paprotka(g,x,y)),(.5,lambda g,x,y,h:slepia(g,x,y,min(1.3,h))),(.6,lambda g,x,y,h:korzen(g,x,y,min(1.4,h))))])
if __name__=='__main__':
    if U.sprawdz(): U.zapisz(KLIENT+'/UkladLas4.luau')
