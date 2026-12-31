# Kraina 5: serce lasu (HEARTWOOD), ostatnia mapa strefy. Prastara część lasu w barwach późnej jesieni, kamienne kręgi, wielkie korzenie, złote światło run spod ziemi.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad()
# ---------- układ: litera = polana ----------
# a brama lasu (start), b gaj run, c zapadłe ruiny, d kocie posągi, e zagajnik skarbu, f krąg strażnika, g aleja królewska, h polana króla (główny boss),
# i sadzawka światła, j totemy, k gniazdowisko, l schody z korzeni, m ukryta kapliczka, n zaułek ogrodnika
RYS='''


    ccccc   dddddd  eeee
   ccccccc ddddddddeeeeee    hhhhh
  ccccccccdddddddddeeeeee   hhhhhhh
  ccccccccdddddddddeeeeee  hhhhhhhhh
  ccccccc  ddddddd  eeee  hhhhhhhhhhh
   cccccc  dddddd         hhhhhhhhhhh
     bb     ddd     gggggghhhhhhhhhhh
   bbbbb   ffffff  ggggggghhhhhhhhhhh
  bbbbbbb ffffffffggggggg hhhhhhhhhhh
  bbbbbbbbffffffffggggggg hhhhhhhhhhh
  bbbbbbbbfffffffff gggg   hhhhhhhhh
  bbbbbbb fffffffff         hhhhhhh
   bbbbb  fffffffffmmmmmmm   hhhhh
     bb   ffffffff   mmmmmm    ll
     aa    ffffff    mmmmm  llllllll
   aaaaa    iii            lllllllllll
  aaaaaaa iiiiiii  jjjjjjj lllllllllll
  aaaaaaaaiiiiiiiijjjjjjjj  lllllllll
  aaaaaaaaiiiiiiiijjjjjjjj    ll
  aaaaaaa iiiiiiiijjjjjjjjkkkkkkkkknnn
   aaaaa  iiiiiii  jjjjjjjkkkkkkkkknnn
    aaa    iiiii    jjjjj  kkkkkkk nn
'''.split('\n')[1:]
for j,r in enumerate(RYS):
    for i,l in enumerate(r):
        if l!=' ': U._d(l,i,j)
# wydeptane przejścia: dwie drogi od bramy, obie prowadzą do króla
U.droga([(5,21),(5.5,17),(5.5,12),(9,11.5),(13.5,12.5)]); U.droga([(5,20),(9.5,19.6),(13.5,19.8),(17.5,20),(21.5,20.5),(25.5,21.6),(30.4,21.6),(30.4,18),(31.4,15.6),(31,9)])
U.droga([(13.5,12.5),(18,10.6),(22,9.6),(25,8.6),(31,8.5)]); U.droga([(5.5,12),(5.5,8),(6,5),(10,4.6),(14,4.8),(18.5,4.4),(22,4.4)]); U.droga([(13.2,7),(13,9.4),(13.5,12.5),(13.4,16.6),(13.4,19.8)]); U.droga([(30.4,21.6),(36,21.6)])
def daj(z,*m):
    for i,j in m: U.daj(z,i,j)
U.woda(12.3,21.9,1.6,.8); U.woda(15.6,18.4,.6,.6)
daj('S',(4,21)); daj('B',(31,8)); daj('w',(13,12))
daj('Q',(7,18)); daj('k',(36,21)); daj('L',(19,14)); daj('H',(24,15)); daj('E',(14,3)); daj('A',(21,20))
daj('C',(23,3),(3,5),(36,17)); daj('h',(2,19),(2,12),(8,4),(17,4),(24,10),(11,20),(23,23),(28,16))
# r duchy, p armatka i duchy, b drzewiec i duch, s posągi, e jelenie, o korzenie, g drzewiec z obstawą, f posąg i armatki, N totem
daj('r',(6,9),(7,13),(5,3),(12,6),(16,21),(20,22),(33,22),(33,16)); daj('p',(3,10),(21,5),(12,18),(31,23)); daj('b',(3,3),(23,18),(22,11)); daj('s',(16,3),(20,9)); daj('e',(15,6),(28,21),(29,18))
daj('o',(6,6),(15,20),(27,22)); daj('g',(35,18)); daj('f',(20,11)); daj('N',(8,6),(24,20),(28,17))
WIDOK=(29,10); ZIARNO=11
# ---------- wygląd ----------
MI=dict(czer=('l5lis','l5lisj'),zlo=('l5zlo','zloto'),fio=('fioletc','fiolet'),bor=('czerc','l5lis')); GLOW='blyskj'
def kr(g,x,y,z,r,h,c,kind='plain'):       # okrągła warstwa z trzech klocków
    g.b(x,y,z,2*r,1.1*r,h,c,kind); g.b(x,y,z,1.1*r,2*r,h,c,kind); g.b(x,y,z,1.62*r,1.62*r,h-.01,c,kind)
def kepa(g,x,y,z,r,h,c):                  # kępa liści: dwa skrzyżowane klocki i czapka
    g.b(x,y,z,2*r,1.5*r,h,c); g.b(x,y,z+.12,1.5*r,2*r,h-.24,c); g.b(x,y,z+h,1.2*r,1.2*r,.3,c)
def prastare(g,x,y,h,c,r=3.):             # gruby pień z przyporami i szeroka, warstwowa korona
    g.obj(); x,y=round(x),round(y); a,b=MI[c]
    for q,w in((0,1.),(90,.8),(180,.95),(270,.85)):
        with g.at(x,y,0,q+g.R()*24-12): g.b(1.25,0,0,1.7*w,.75,.75,'l5kora'); g.b(.95,0,.7,.8*w,.65,1.,'l5kora')
    g.b(x,y,0,1.7,1.7,h-2.6,'l5kora'); g.b(x+.2,y-.25,.9,1.5,1.4,.35,'l5koraj'); g.b(x,y,h-3.6,2.2,2.2,.5,'l5koraj')
    # korona z kęp różnej wielkości, żeby nie wyglądała jak kapelusz grzyba; spod kęp wystają konary
    for q in(20,140,260):
        with g.at(x,y,h-4.,q+g.R()*30): g.b(r*.42,0,0,r*.8,.6,.6,'l5kora')
    kepa(g,x,y,h-3.3,r*.72,1.9,a); q0=g.R()*360; n=5
    for i in range(n):
        q=math.radians(q0+i*360/n); w=r*(.42+.16*g.R()); kepa(g,x+math.cos(q)*r*.6,y+math.sin(q)*r*.6,h-3.4+g.R()*.9,w,1.5,a if i%2 else b)
    kepa(g,x+.3,y-.3,h-1.7,r*.5,1.2,b); g.b(x+.3,y-.3,h-.5,r*.5,r*.5,.4,b)
def smukle(g,x,y,h,c):                    # wysokie, wąskie drzewo o koronie z kilku pięter
    g.obj(); x,y=round(x),round(y); a,b=MI[c]; g.b(x,y,0,1.2,1.2,.5,'l5kora'); g.b(x,y,0,.8,.8,h-1,'l5kora'); z=h*.36; n=3 if h<8 else 4
    for i in range(n): q=(2.1,1.8,1.4,.95)[i+4-n]; kr(g,x,y,z,q,(h-h*.36)/n*.82,a if i%2==0 else b); z+=(h-h*.36)/n
def suche(g,x,y,h):                       # bezlistne drzewo, na gałęzi wisi lampion
    g.obj(); g.b(x,y,0,1.5,1.5,.6,'l5koraj'); g.b(x,y,0,1.,1.,h*.62,'l5koraj'); g.b(x+.3,y,h*.6,.75,.75,h*.3,'l5koraj'); g.b(x-1.1,y,h*.5,1.8,.55,.5,'l5koraj'); g.b(x-1.8,y,h*.5,.5,.5,1.5,'l5koraj'); g.b(x+1.2,y-.2,h*.68,1.5,.5,.45,'l5koraj'); g.b(x+1.8,y-.2,h*.7,.45,.45,1.2,'l5koraj')
    g.b(x-1.8,y,h*.5-.9,.08,.08,.9,'tusz'); g.b(x-1.8,y,h*.5-1.5,.5,.5,.6,'swiatlo','glow')
def krzew(g,x,y,k=1.,c='czer'):
    g.obj(); a,b=MI[c]; g.b(x,y,0,2*k,1.3*k,.75*k,a); g.b(x,y,0,1.3*k,2*k,.75*k,a); g.b(x,y,.75*k,1.2*k,1.2*k,.5*k,b)
def runa(g,x,y,k=1.,rot=0,z=0.,pion=False): # świecący kocie znak: łapka albo kreski
    g.obj(.3)
    with g.at(x,y,z,rot):
        g.b(0,0,0,.62*k,.5*k,.06,GLOW,'glow')
        for q,e in((-.42,.42),(-.14,.62),(.16,.62),(.44,.42)): g.b(q*k,e*k,0,.2*k,.26*k,.06,GLOW,'glow')
def menhir(g,x,y,h=3.,w=1.6,rot=0,zn=True):
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,w*1.15,w*.85,.5,'skala'); g.b(0,0,0,w,w*.68,h*.72,'l5kam'); g.b(.08,0,h*.72,w*.78,w*.6,h*.28,'l5kam'); g.b(-w*.2,.1,h*.72,w*.5,w*.5,.14,'l5lis')
        if zn:
            for z,q in((h*.28,.5),(h*.4,.24),(h*.52,.5)): g.b(0,-w*.35,z,w*q,.08,.16,GLOW,'glow')
def posag(g,x,y,k=1.,rot=45,oczy=True,c='l5kam'): # siedzący kamienny kot na cokole
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,2.5,2.5,.55,'skala'); g.b(0,0,.55,2.1,2.1,.35,'skalaj'); g.b(0,-1.06,.12,1.1,.06,.26,GLOW,'glow')
        g.b(0,.2,.9,1.4,1.5,1.3,c); g.b(0,-.05,1.5,1.15,1.1,1.4,c); g.b(.85,.45,.9,.35,1.2,.35,c)
        for q in(-1,1): g.b(q*.32,-.68,.9,.42,.6,1.1,c); g.b(q*.44,-.05,3.95,.42,.36,.5,c); g.b(q*.34,-.86,3.25,.3,.08,.22,GLOW if oczy else 'tusz','glow' if oczy else 'plain')
        g.b(0,-.2,2.75,1.5,1.25,1.2,c); g.b(0,-.86,2.9,.6,.14,.3,'skalaj'); g.b(.25,.1,3.95,.6,.7,.12,'l5lis'); g.b(-.3,.5,2.1,.8,.6,.12,'l5zlo')
def korzen(g,x,y,dl=5.,rot=0,h=1.8,w=.9,c='l5kora'):  # korzeń wygięty w łuk nad ziemią
    g.obj(); n=max(5,int(dl*1.4))
    with g.at(x,y,0,rot):
        for i in range(n):
            t=i/(n-1); z=h*math.sin(math.pi*t)**.8; g.b((t-.5)*dl,.35*math.sin(t*5),max(0,z-w*.5),dl/n*1.45,w*(1.1-.35*math.sin(math.pi*t)),w,c if i%3 else 'l5koraj')
def wezel(g,x,y,k=1.):                    # plątanina korzeni przy ziemi
    for r in range(3): korzen(g,x+g.R()-.5,y+g.R()-.5,3.4*k,r*60+g.R()*30,.9*k,.6*k)
def kolumna(g,x,y,h=3.,cala=False):
    g.obj(); g.b(x,y,0,1.9,1.9,.5,'skala'); kr(g,x,y,.5,.68,h,'skalaj'); g.b(x,y,.5+h*.4,1.45,1.45,.18,'skala')
    if cala: g.b(x,y,.5+h,1.9,1.9,.5,'skala')
    else: g.b(x+.2,y-.1,.5+h,.9,.8,.4,'skalaj'); g.b(x,y,.5+h,.7,.7,.14,'l5zlo')
def ruina(g,x,y,dl=6.,rot=0,h=2.6):       # kawałek starego muru z cegieł różnej wysokości
    g.obj(); n=int(dl/1.3)
    with g.at(x,y,0,rot):
        for i in range(n):
            q=(i-(n-1)/2)*1.3; H=h*(.45+.55*g.R())
            z=0
            while z<H: g.b(q+(.2 if int(z/.8)%2 else 0),0,z,1.28,1.1,.78,g.los(['l5kam','skala','skalaj'])); z+=.8
            if g.R()<.5: g.b(q,0,z,1.,1.,.2,g.los(['l5lis','l5zlo','fiolet']))
def misa(g,x,y,k=1.):                     # kamienna misa ze złotym ogniem
    g.obj(); g.b(x,y,0,1.5*k,1.5*k,.4*k,'skala'); g.b(x,y,.4*k,.7*k,.7*k,1.*k,'l5kam'); g.b(x,y,1.4*k,1.7*k,1.7*k,.5*k,'skala'); g.b(x,y,1.9*k,1.2*k,1.2*k,.5*k,'swiatlo','glow'); g.b(x,y,2.4*k,.6*k,.6*k,.5*k,GLOW,'glow'); g.swiatlo(x,y,4.6*k)
def gniazdo(g,x,y,k=1.):                  # ogromne gniazdo z jajami
    g.obj()
    for i in range(12):
        a=i*30; r=math.radians(a)
        with g.at(x+math.cos(r)*1.5*k,y+math.sin(r)*1.5*k,0,a+90+g.R()*20): g.b(0,0,0,1.6*k,.55*k,.9*k,g.los(['l5kora','l5koraj','skrzynia'])); g.b(0,0,.8*k,1.3*k,.4*k,.35*k,'l5koraj')
    kr(g,x,y,0,1.3*k,.3,'wieko')
    for q,e,c in((-.5,-.2,'fioletj'),(.45,.1,'papier'),(0,.6,'fioletj')): g.b(x+q*k,y+e*k,.3,.7*k,.7*k,.6*k,c); g.b(x+q*k,y+e*k,.9*k,.45*k,.45*k,.3*k,c)
def totem(g,x,y,k=1.,rot=45):             # trzy kocie głowy jedna na drugiej
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,2,2,.4,'skala')
        for i,(a,b) in enumerate((('l5koraj','l5lis'),('l5kora','fiolet'),('l5koraj','l5zlo'))):
            z=.4+i*1.45; g.b(0,0,z,1.5-.12*i,1.4-.1*i,1.35,a); g.b(0,-.68+.05*i,z+.75,1.2,.1,.24,b)
            for q in(-1,1): g.b(q*.33,-.72+.05*i,z+.72,.3,.1,.3,GLOW if i==2 else 'papier','glow' if i==2 else 'plain'); g.b(q*(.85-.05*i),0,z+.9,.35,.4,.55,b)
            g.b(0,-.75+.05*i,z+.3,.5,.1,.16,'tusz')
        for q in(-1,1): g.b(q*.4,0,4.75,.36,.4,.5,'l5koraj')
def liscie(g,x,y,k=1.):                   # kilka opadłych liści
    g.obj(.3); c=g.los(['l5lis','l5lisj','l5zlo','zloto','fiolet','l5lis'])
    for _ in range(g.los([2,3,4])):
        with g.at(x+g.R()*1.3-.65,y+g.R()*1.3-.65,0,g.R()*90): g.b(0,0,0,.42*k,.26*k,.05,c)
def grzybek(g,x,y,k=.5):
    g.obj(.3); g.b(x,y,0,.3*k,.3*k,.7*k,'krem'); g.b(x,y,.6*k,1.1*k,1.1*k,.35*k,'fiolet'); g.b(x,y,.9*k,.7*k,.7*k,.25*k,'fioletj')
def tron(g,x,y,k=1.):                     # tron z korzeni: siedzisko z poduszką, oparcie jak drapak i poroże z konarów
    g.obj()
    with g.at(x,y,0,45,k):
        g.b(0,0,0,7,5.4,.6,'skala'); g.b(0,.2,.6,6,4.4,.5,'l5kam'); g.b(0,-2.75,.15,3.2,.08,.3,GLOW,'glow')
        g.b(0,.3,1.1,4.2,3.2,1.3,'l5kora'); g.b(0,0,2.4,3.4,2.5,.45,'fioletc'); g.b(0,0,2.85,2.7,1.9,.2,'fiolet')
        g.b(0,1.9,1.1,4.6,1.1,5.2,'l5kora'); g.b(0,1.9,6.3,3.2,1.,1.1,'l5kora'); g.b(0,1.3,3.2,2.9,.2,3.2,'karton'); 
        for i in range(5): g.b(0,1.17,3.4+i*.6,2.9,.08,.16,'kartonc')
        for q,z in((-.7,3.6),(-.2,3.8),(.3,3.6)): g.b(q,1.1,z,.14,.08,1.7,'buryp')     # ślady pazurów
        for q in(-1,1):
            g.b(q*2.5,.2,1.1,.9,3.4,1.9,'l5koraj'); g.b(q*2.5,-1.5,1.1,1.1,1.,2.3,'l5kora'); g.b(q*2.9,1.7,1.1,1.1,1.1,3.6,'l5koraj')
            g.b(q*1.9,1.9,6.6,.7,.7,2.,'l5koraj'); g.b(q*2.7,1.9,7.9,1.5,.6,.6,'l5koraj'); g.b(q*3.3,1.9,8.2,.5,.5,1.5,'l5koraj'); g.b(q*1.9,1.9,8.4,.5,.5,1.4,'l5koraj'); g.b(q*2.,1.8,9.4,1.2,1.,.6,'l5lis'); g.b(q*3.3,1.8,9.4,1.2,1.,.6,'l5zlo')
        g.b(0,1.9,7.4,.9,.9,.9,'swiatlo','glow'); g.b(-2.7,1.3,6.8,.06,.06,1.1,'tusz'); g.b(-2.7,1.3,6.1,.7,.7,.7,'fiolet')
    g.swiatlo(x+2*k,y-2*k,6)
# ---------- rzeczy poziomów p1 i p2 (składane w grze, Skladak) ----------
# p1: aleja menhirów i kamienny krąg; p2: gaj zbójców i mapa skarbów
ZIE=('l5pperg l5ppergc l5kam skala skalaj krem l5lis l5sciol l5sciolc','skalaj l5ppergc')
MECH='l5pmech'
def kr_(g,x,y,z,r,h,k): g.b(x,y,z,r,r*.5,h,k); g.b(x,y,z,r*.5,r,h,k); g.b(x,y,z,r*.8,r*.8,h,k)
def krag_t(g,x,y):                            # kamienny krąg z trzema bramami i ołtarzem słońca
    for q,h in((-6.4,6.4),(0,7.6),(6.4,6.4)):
        g.obj(); [g.b(x+q+a*1.6,y+.6,0,1.5,1.7,h,'l5kam') for a in(-1,1)]; [g.b(x+q+a*1.6,y+.6,0,1.8,2.,.6,'skala') for a in(-1,1)]; g.b(x+q,y+.6,h,5.4,2.,1.4,'skalaj'); g.b(x+q-1.2,y+.5,h+1.4,2.4,1.7,.3,MECH); g.b(x+q+1.9,y-.5,h-.7,1.1,.3,1.4,MECH)
        for a in(-1,1): [g.b(x+q+a*1.6,y-.32,z,w,.1,.24,'blyskj','glow') for z,w in((h*.3,.8),(h*.42,.4),(h*.54,.8))]
    g.obj(); kr_(g,x,y+1.,8.,3.4,.01,'l5kam'); g.b(x,y+.4,9.,2.6,.8,2.6,'l5zlo'); g.b(x,y+.4,9.4,3.4,.7,1.8,'l5zlo'); g.b(x,y+.4,8.6,1.8,.7,3.4,'l5zlo'); g.b(x,y-.1,9.5,1.6,.2,1.6,'blyskj','glow'); g.b(x,y-2.2,0,3.6,1.8,1.3,'skala'); g.b(x,y-2.2,1.3,4.2,2.2,.4,'skalaj'); g.b(x,y-2.2,1.7,1.2,.8,.3,'swiatlo','glow'); g.swiatlo(x,y-2.4,6.4)
def trylit(g,x,y,r=0):                        # brama z trzech głazów
    g.obj()
    with g.at(x,y,0,r): [g.b(q*1.5,0,0,1.3,1.4,4.2,'l5kam') for q in(-1,1)]; [g.b(q*1.5,0,0,1.6,1.7,.5,'skala') for q in(-1,1)]; g.b(0,0,4.2,4.8,1.6,1.1,'skalaj'); g.b(-.9,0,5.3,2.2,1.4,.24,MECH); g.b(1.7,-.75,3.6,.9,.2,1.1,MECH); [g.b(-1.5,-.75,z,w,.1,.2,'blyskj','glow') for z,w in((1.3,.7),(1.8,.35),(2.3,.7))]
def menhirR(g,x,y,k=0):                       # strzelisty menhir z alei, każdy z inną miną
    h=(4.6,3.6,5.4)[k]; g.obj(); g.b(x,y,0,2.2,1.9,.5,'skala'); g.b(x,y,.4,1.7,1.4,h*.6,'l5kam'); g.b(x+.1,y,.4+h*.6,1.4,1.2,h*.4,'l5kam'); g.b(x+.1,y,.4+h,.9,.9,.4,'skalaj'); g.b(x-.4,y+.1,h*.98,.8,.9,.3,MECH); g.b(x+.8,y-.3,1.,.3,.9,1.6,MECH)
    z=h*.62; [g.b(x+q*.36,y-.74,z,.34,.12,.2 if k==1 else .36,'tusz') for q in(-1,1)]; g.b(x,y-.8,z-.7,.34,.2,.8,'skalaj'); g.b(x,y-.76,z-1.1,.7,.12,.22 if k<2 else .5,'tusz')
def glowaM(g,x,y,r=0):                        # wielka kamienna głowa wystająca z ziemi
    g.obj()
    with g.at(x,y,0,r):
        g.b(0,.3,0,3.4,3.4,.4,'l5sciol'); g.b(0,0,.2,2.6,2.6,3.4,'l5kam'); g.b(0,.1,3.6,2.4,2.4,1.4,'l5kam'); g.b(0,.1,5.,2.8,2.8,.7,'skala'); g.b(.2,.1,5.7,2.,2.,.4,MECH); g.b(0,-1.4,3.5,2.6,.5,.6,'skala')
        g.b(0,-1.6,2.,.8,.8,1.8,'skalaj'); [g.b(q*.7,-1.34,2.9,.6,.12,.4,'tusz') for q in(-1,1)]; g.b(0,-1.36,1.1,1.5,.16,.36,'tusz'); [g.b(q*1.5,.1,2.,.5,1.,2.2,'skala') for q in(-1,1)]; g.b(-.9,-1.2,.2,.8,.4,1.,MECH)
def kregle(g,x,y):                            # kamienne kręgle, jeden leży
    g.obj()
    for a,b in((0,-1.1),(-.8,0),(.8,0),(-1.6,1.1),(0,1.1)): kr_(g,x+a,y+b,0,.9,.9,'papier'); kr_(g,x+a,y+b,.9,.6,.5,'l5lis'); kr_(g,x+a,y+b,1.4,.5,.3,'papier'); kr_(g,x+a,y+b,1.7,.7,.6,'papier')
    with g.at(x+1.9,y+1.,0,30): g.b(0,0,0,1.,.9,.8,'papier'); g.b(.9,0,.1,.5,.6,.6,'l5lis'); g.b(1.4,0,.1,.7,.7,.6,'papier')
    kr_(g,x-2.,y-.9,0,1.5,.4,'skala'); kr_(g,x-2.,y-.9,.3,1.9,.9,'l5kam'); kr_(g,x-2.,y-.9,1.2,1.4,.4,'l5kam'); [g.b(x-2.+a,y-1.75,1.,.24,.14,.24,'tusz') for a in(-.3,.1)]
def dolmen(g,x,y):                            # kamienny stół, pod nim ognik
    g.obj(); [g.b(x+a,y+b,0,.9,.9,1.9,'l5kam') for a,b in((-1.5,-.9),(1.5,-.9),(-1.5,.9),(1.5,.9))]; g.b(x,y,1.9,5.,3.4,.8,'skalaj'); g.b(x-1.,y+.4,2.7,2.4,1.8,.2,MECH); g.b(x,y,.1,.8,.8,.7,'swiatlo','glow'); g.b(x+1.2,y-.6,2.7,.7,.7,.6,'l5kam'); g.b(x+1.2,y-.6,3.3,.5,.5,.4,'skala'); g.b(x+1.2,y-.6,3.7,.3,.3,.3,'skalaj'); g.swiatlo(x,y-1.,3.4)
def kopczyk(g,x,y,k=0):                       # kamienie ułożone jeden na drugim
    g.obj(); z=0
    for r,h,c in(((2.4,.9,'skala'),(1.8,.8,'l5kam'),(1.4,.6,'skalaj'),(.9,.5,'l5kam'),(.5,.5,'skala')),((1.9,.7,'l5kam'),(1.3,.6,'skala'),(.8,.5,'skalaj')))[k]: kr_(g,x+(z*3%1-.5)*.3,y,z,r,h,c); z+=h
    g.b(x-.4,y,z,.5,.5,.14,MECH)
# p2
def domekZ(g,x,y):                            # zbójecki domek na dębie: pomost, drabina, chorągiew z lisią łapą
    g.obj(); g.b(x,y+1.6,0,3.4,3.,7.4,'l5kora'); [g.b(x+a,y+1.6+b,0,1.6,1.4,1.6,'l5koraj') for a,b in((-2.2,-.4),(2.2,.2),(.3,-1.9))]; g.b(x,y+.6,5.6,11.,5.6,.6,'skrzynia'); [g.b(x-5.+i*2.5,y-2.,6.2,.3,.3,1.4,'l5kora') for i in range(5)]; g.b(x,y-2.,7.3,10.6,.24,.3,'wieko')
    g.b(x-1.6,y+1.2,6.2,5.,3.4,3.2,'wieko'); g.b(x-1.6,y-.56,6.3,1.3,.14,2.,'l5kora'); g.b(x-3.3,y-.56,7.4,1.,.14,1.,'swiatlo','glow'); g.b(x-.1,y-.56,7.4,.9,.14,1.,'swiatlo','glow'); [g.b(x-1.6,y+1.2,9.4+i*.7,6.2-i*1.5,4.4-i*1.1,.7,('l5pziel','l5pzielc')[i%2]) for i in range(4)]
    g.obj(); kr_(g,x+3.4,y+2.4,7.6,6.4,1.8,'l5lis'); kr_(g,x+3.4,y+2.4,9.4,4.8,1.6,'l5lisj'); kr_(g,x+3.4,y+2.4,11.,2.8,1.2,'l5zlo'); kr_(g,x-4.6,y+3.4,8.4,4.2,1.6,'l5zlo')
    g.obj(); [g.b(x+3.4+q*.6,y-2.5,0,.2,.2,6.4,'wieko') for q in(-1,1)]; [g.b(x+3.4,y-2.5,.7+i*.9,1.3,.16,.18,'krem') for i in range(6)]; g.b(x-4.6,y-2.2,6.2,.24,.24,4.6,'l5kora'); g.b(x-3.4,y-2.2,9.,2.2,.12,1.6,'l5pziel'); g.b(x-3.4,y-2.3,9.3,.7,.1,.5,'papier'); [g.b(x-3.4+a,y-2.3,9.95,.24,.1,.3,'papier') for a in(-.4,0,.4)]; g.b(x+4.6,y-2.1,4.6,.5,.5,.8,'swiatlo','glow'); g.swiatlo(x,y-2.4,7.)
def tarczaS(g,x,y,r=0):                       # tarcza strzelnicza ze strzałami
    g.obj()
    with g.at(x,y,0,r):
        [g.b(q*1.1,.3,0,.3,.3,3.2,'wieko') for q in(-1,1)]; g.b(0,.9,0,.3,1.2,1.6,'wieko')
        for s,z,k in((3.,.5,'krem'),(2.2,.9,'l5pziel'),(1.4,1.3,'krem'),(.7,1.65,'l5zlo')): g.b(0,-.02*(4-s)*4,z,s,.4,3.-2*(z-.5),k); g.b(0,-.02*(4-s)*4,z+.3,s+.5,.36,3.-2*(z-.5)-.6,k)
        for a,z,k in((.2,1.9,'papier'),(-.8,2.7,'l5lis')): g.b(a,-1.,z,.12,1.7,.12,'l5kora'); g.b(a,-1.9,z-.1,.4,.5,.34,k)
def skarbiec(g,x,y):                          # otwarta skrzynia, z której się wysypuje
    g.obj(); g.b(x,y,0,3.2,2.,1.5,'skrzynia'); g.b(x,y+.9,1.5,3.2,.5,1.7,'wieko'); g.b(x,y+.64,1.7,2.7,.1,1.2,'l5kora'); [g.b(x+q*1.2,y-.1,0,.3,2.2,1.6,'l5zlo') for q in(-1,1)]; g.b(x,y-1.06,.8,.6,.1,.7,'l5zlo'); g.b(x,y-.1,1.5,2.7,1.5,.4,'zloto'); g.b(x-.4,y,1.9,1.4,1.,.4,'blyskj'); g.b(x+.8,y-.2,1.8,.5,.5,.6,'unik'); g.b(x-1.,y-.3,1.8,.4,.4,.5,'oslonaj'); g.b(x,y,2.2,.3,.3,.2,'blyskj','glow')
    for a,b in((-2.1,-.8),(2.1,-1.1),(-1.2,-1.7),(.9,-1.8),(1.5,-1.4)): g.b(x+a,y+b,0,.6,.6,.2,'zloto')
def listG(g,x,y,k=0):                         # słup z listami gończymi
    g.obj(); [g.b(x+q*1.5,y,0,.35,.35,3.4,'l5kora') for q in(-1,1)]; g.b(x,y,1.2,3.6,.3,2.2,'wieko'); g.b(x,y,3.4,4.,.8,.3,'l5pzielc'); g.b(x-.7,y-.2,1.4,1.4,.1,1.8,'krem'); g.b(x+.9,y-.2,1.8,1.1,.1,1.3,'papier')
    g.b(x-.7,y-.28,2.1,.8,.08,.6,('l5psierc','l5kora')[k]); [g.b(x-.7+q*.3,y-.28,2.7,.22,.08,.24,('l5psierc','l5kora')[k]) for q in(-1,1)]; [g.b(x-.7+q*.18,y-.34,2.35,.14,.06,.16,'papier') for q in(-1,1)]; g.b(x-.7,y-.28,1.6,1.,.08,.18,'tusz'); [g.b(x+.9,y-.28,2.+i*.35,.8,.08,.12,'tusz') for i in range(3)]
def namiotL(g,x,y,k=0):                       # szałas z liści, w środku posłanie
    a,b=(('l5pziel','l5pzielc'),('l5lis','l5lisj'))[k]; g.obj()
    for i in range(5): g.b(x,y+.4,i*.75,4.6-i*.95,3.4,.76,a if i%2 else b)
    g.b(x,y-1.34,0,1.7,.12,1.6,'tusz'); g.b(x,y-1.36,1.6,.9,.12,.7,'tusz'); g.b(x,y-1.7,0,1.3,1.2,.3,'fiolet'); g.b(x,y+.4,3.75,.3,3.8,.3,'l5kora'); g.b(x+1.6,y-1.4,1.2,.9,.2,.5,'l5zlo'); g.b(x-1.5,y-1.4,.4,.8,.2,.5,'l5zlo')
def kociolek(g,x,y):                          # ognisko z kociołkiem i kłodami do siedzenia
    g.obj(); [g.b(x+math.cos(i*1.05)*1.,y+math.sin(i*1.05)*1.,0,.5,.5,.4,'l5kam') for i in range(6)]; g.b(x,y,0,.9,.9,.6,'swiatlo','glow'); g.b(x,y,.6,.5,.5,.4,'blyskj','glow'); [g.b(x+q*1.5,y,0,.24,.24,3.,'wieko') for q in(-1,1)]; g.b(x,y,3.,3.6,.24,.24,'wieko'); g.b(x,y,2.4,.1,.1,.6,'stal'); kr_(g,x,y,1.4,1.6,1.,'latarnia'); kr_(g,x,y,2.3,1.3,.14,'l5pmech')
    with g.at(x-2.6,y-1.2,0,70): g.b(0,0,0,2.4,.9,.8,'l5koraj'); g.b(1.22,0,.1,.06,.7,.6,'wieko')
    g.b(x+2.4,y-1.,0,.9,.9,1.,'l5koraj'); g.b(x+2.4,y-1.,1.,.8,.8,.08,'wieko'); g.swiatlo(x,y,5.)
def wozL(g,x,y):                              # wóz z cudzymi rzeczami
    g.obj(); g.b(x,y,.9,4.6,2.4,.4,'wieko'); [g.b(x,y+q*1.2,1.3,4.6,.2,.8,'skrzynia') for q in(-1,1)]; [kr_(g,x+a,y-1.4,.0,1.5,.01,'l5kora') for a in(-1.4,1.4)]
    for a in(-1.4,1.4): g.b(x+a,y-1.44,.1,1.5,.3,.9,'l5kora'); g.b(x+a,y-1.44,-.0,.9,.3,1.5,'l5kora') if False else g.b(x+a,y-1.46,.0,.9,.3,1.3,'l5kora'); g.b(x+a,y-1.62,.45,.4,.1,.4,'l5zlo')
    g.b(x-1.4,y+.1,1.3,1.5,1.5,1.2,'fiolet'); g.b(x-1.4,y+.1,2.5,.7,.7,.4,'l5zlo'); g.b(x+.4,y,1.3,1.6,1.6,.8,'zloto'); g.b(x+.4,y,2.1,1.,1.,.5,'blyskj'); g.b(x+1.6,y+.4,1.3,.8,.8,2.6,'krem'); g.b(x+1.6,y+.4,3.9,1.1,1.1,.5,'l5lis'); g.b(x+.2,y-.8,1.5,.5,.4,1.2,'oslonaj'); g.b(x+3.6,y,.9,2.6,.2,.2,'l5kora')
def pniak(g,x,y):                             # wydrążony pień: skrytka z oczami w środku
    g.obj(); kr_(g,x,y,0,2.8,2.4,'l5kora'); kr_(g,x,y,2.4,2.2,.3,'wieko'); kr_(g,x,y,2.62,1.6,.1,'l5kora'); g.b(x,y-1.42,.3,1.2,.1,1.3,'tusz'); [g.b(x+q*.25,y-1.5,1.,.24,.08,.24,'blyskj','glow') for q in(-1,1)]; [g.b(x+a,y+b,0,1.1,1.1,.8,'l5koraj') for a,b in((-1.4,-.7),(1.5,.3))]; g.b(x+1.2,y-1.,1.5,.9,.7,.24,'l5lis')
def atlas(rz):
    ob=lambda f,*l:[(lambda q:lambda g,x,y:f(g,x,y,q))(q) for q in l]
    rz('kragT',krag_t); rz('trylit',*ob(trylit,0,90)); rz('menhirR',*ob(menhirR,0,1,2)); rz('glowaM',*ob(glowaM,0,40)); rz('kregle',kregle); rz('dolmen',dolmen); rz('kopczyk',*ob(kopczyk,0,1))
    rz('domekZ',domekZ); rz('tarczaS',*ob(tarczaS,0,60)); rz('skarbiec',skarbiec); rz('listG',*ob(listG,0,1)); rz('namiotL',*ob(namiotL,0,1)); rz('kociolek',kociolek); rz('wozL',wozL); rz('pniak',pniak)
def szlachta(g,x,y,rot): posag(g,x,y,1.05,rot)
AX,AY=31*4+2-80,52-8.5*4-2                # środek areny króla
FX,FY=13.4*4+2-80,52-12.4*4-2             # środek kręgu strażnika
def ziemia(g,x,y):
    q=(int(x+200)//2+int(y+200)//2)%2; l=g.litera(x,y)
    if l=='h':                            # posadzka kręgu króla: spokojna, z dwoma obwodami
        d=math.hypot(x-AX,y-AY)
        if d<3.2 or 9.2<d<10.3 or 16.6<d<17.9: return 'l5sciez',.1
        return ('l5ziem' if q else 'l5ziemc'),0.
    if l=='f':
        d=math.hypot(x-FX,y-FY)
        if d<2.6 or 8<d<9.2: return 'l5sciez',.1
        if d<8: return ('l5ziem' if q else 'l5ziemc'),0.
    if g.odSzlaku(x,y)<1.75: return 'l5sciez',.1
    s=g.szum(x,y)
    if s>-.1 and not g.odScian(x,y,2.4): q2=(int(x+200)*7+int(y+200)*13)%5; return ('l5lisj' if q2<2 else 'l5zlo' if q2==2 else 'l5ziemc'),0.
    if s>.62: return ('l5lisj' if q else 'l5ziemc'),0.
    if s<-.66: return ('l5zlo' if q else 'l5ziem'),0.
    return ('l5ziem' if q else 'l5ziemc'),0.
def spod(g,x,y): return 'l5sciol' if (int(x+200)//2+int(y+200)//2)%2 else 'l5sciolc'
def brzeg(g,x,y): g.obj(.3); g.b(x,y,0,.96,.96,.2+.14*(g.R()>.6),g.los(['skala','l5kam','skalaj']))
def wejscie(g,x,y):                       # brama: dwa kamienne koty i łuk z korzeni z lampionami
    for q in(-1,1): posag(g,x+q*5.2,y+2.2,1.15,45)
    korzen(g,x,y+3.6,12.5,0,6.4,1.5); g.obj()
    for q in(-2.6,-.9,.9,2.6): z=5.7-abs(q)*.28; g.b(x+q,y+3.5,z-.8,.1,.1,.8,'tusz'); g.b(x+q,y+3.5,z-1.4,.6,.6,.65,'swiatlo','glow')
    for q,c in((-3.4,'l5lis'),(-1.2,'l5zlo'),(1.4,'l5lis'),(3.6,'fiolet')): g.b(x+q,y+3.6,6.4-abs(q)*.5,2.2,1.8,.7,c)
    g.swiatlo(x,y,6)
def drobne(g):
    K=g.kratka
    def st(f,i,j,r,*a):
        x,y=K(i,j); f(g,x,y,*a); g.zajmij(x,y,r)
    # polana króla: tron pod ścianą, kamienny krąg przy brzegu, w posadzce runy
    tron(g,AX-13.6,AY+13.6,1.12); g.zajmij(AX-13.6,AY+13.6,6)
    for i in range(24):
        a=math.radians(i*15); X,Y=AX+math.cos(a)*20.3,AY+math.sin(a)*20.3
        if i%2==0 and 1<i<21 and i!=12 and g.litera(X,Y)=='h' and g.wolne(X,Y,1.): menhir(g,X,Y,3.2 if i%4 else 4.2,1.9,45); g.zajmij(X,Y,2.4)
    for i in range(8): a=math.radians(i*45+22.5); runa(g,AX+math.cos(a)*13.4,AY+math.sin(a)*13.4,1.3,i*45-67.5)
    for i in range(24):                    # świecące kreski w zewnętrznym pierścieniu
        a=math.radians(i*15); X,Y=AX+math.cos(a)*17.2,AY+math.sin(a)*17.2; g.obj(.3)
        with g.at(X,Y,0,i*15): g.b(0,0,0,.26,1.5 if i%2 else .7,.06,GLOW,'glow')
    for i,j in((25,7.0),(25,10.1),(29.8,15.2),(33.4,15.2)): x,y=K(i,j); (misa(g,x,y,.95),g.zajmij(x,y,1.6)) if g.wolne(x,y,.6) else None
    # krąg strażnika
    for i in range(12):
        a=math.radians(i*30+15); X,Y=FX+math.cos(a)*11.6,FY+math.sin(a)*11.6
        if g.litera(X,Y)=='f' and g.wolne(X,Y,.9): menhir(g,X,Y,2.4+(i%3)*.5,1.5,45); g.zajmij(X,Y,2)
    for i in range(18):
        a=math.radians(i*20); X,Y=FX+math.cos(a)*8.6,FY+math.sin(a)*8.6; g.obj(.3)
        with g.at(X,Y,0,i*20): g.b(0,0,0,.24,1.2 if i%3 else .5,.06,GLOW,'glow')
    for i in range(6): a=math.radians(i*60); runa(g,FX+math.cos(a)*5.6,FY+math.sin(a)*5.6,1.,i*60-90)
    # aleja królewska: szpaler kotów
    for i,j in((19,8.7),(21,7.9),(23,7.9),(18.6,11.6),(21.2,12.2),(23.6,11.3)): x,y=K(i,j); (szlachta(g,x,y,45),g.zajmij(x,y,2.2)) if g.wolne(x,y,1.) else None
    # zapadłe ruiny
    for i,j,dl,r in((4.4,2.1,7,0),(2.2,6.6,5,90),(7.6,2.6,4,90),(6.2,4.6,4,0)): x,y=K(i,j); ruina(g,x,y,dl,r); g.zajmij(x,y,dl*.45)
    for i,j,h in((5.2,5.4,3.4),(7.6,5.6,2.2),(3.6,7.2,2.8),(6.8,3.5,3.6)): x,y=K(i,j); (kolumna(g,x,y,h,h>3.3),g.zajmij(x,y,1.8)) if g.wolne(x,y,.9) else None
    # kocie posągi: jeden olbrzym i kilka mniejszych
    st(posag,11.4,3.4,4,2.05,45)
    for i,j in((13.6,2.2),(16.6,5.2),(11.2,6.6),(17.6,2.9)): x,y=K(i,j); (posag(g,x,y,1.1,45),g.zajmij(x,y,2)) if g.wolne(x,y,1) else None
    # gaj run, totemy, gniazdowisko, kapliczka, zaułek ogrodnika
    for i,j,h in((2.6,9.6,3.6),(7.4,9.8,3.),(2.4,13.4,3.2),(7.6,12.2,3.8),(5,14.2,2.6)): x,y=K(i,j); (menhir(g,x,y,h,1.7,45),g.zajmij(x,y,2)) if g.wolne(x,y,1) else None
    for i,j in((4.4,11.8),(6.4,10.6),(4.6,9)): runa(g,*K(i,j),1.2,30)
    for i,j,k in((19.4,18.4,1.15),(22.6,18.2,1.),(18.8,21.6,1.25),(22.4,22.6,1.)): x,y=K(i,j); (totem(g,x,y,k),g.zajmij(x,y,2)) if g.wolne(x,y,1) else None
    for i,j,k in((26.6,20.9,1.2),(29.8,22.9,1.05),(34,22.6,1.),(32.2,20.9,.9)): x,y=K(i,j); (gniazdo(g,x,y,k),g.zajmij(x,y,2.6*k)) if g.wolne(x,y,1.6) else None
    x,y=K(23.6,14.2); posag(g,x,y,1.4,45); g.zajmij(x,y,3); g.swiatlo(x,y,6)
    for i,j in((21.4,14.4),(24.8,16),(22,16.2)): x,y=K(i,j); (misa(g,x,y,.8),g.zajmij(x,y,1.4)) if g.wolne(x,y,.7) else None
    # schody z korzeni i korzenie jak mosty
    for i,j,dl,r,h in((30.2,16.6,8,90,3.4),(34.2,16.3,7,80,3.),(27.6,18.8,6,20,2.6),(10.4,19.4,6,90,2.8),(17.4,19.2,6.5,80,3.),(5.6,8.2,8,0,4.2),(5.6,15.6,8.5,0,4.4),(18.4,4.5,8,90,3.8)): x,y=K(i,j); korzen(g,x,y,dl,r,h,1.1); [g.zajmij(x+math.cos(math.radians(r))*dl/2*s,y+math.sin(math.radians(r))*dl/2*s,1.1) for s in(-1,1)]
    x,y=K(12.3,21.9); g.swiatlo(x,y,7,GLOW); x,y=K(5.5,18.6); g.swiatlo(x,y,5)
    nie=lambda x,y:g.litera(x,y) not in 'hf' and g.odSzlaku(x,y)>2.2
    g.rozrzuc(14,lambda g,x,y:menhir(g,x,y,g.los([1.6,2.1,2.6]),1.4,45,g.R()<.6),1.2,4,nie); g.rozrzuc(16,lambda g,x,y:wezel(g,x,y,g.los([.8,1.])),1.8,4,nie); g.rozrzuc(24,lambda g,x,y:krzew(g,x,y,g.los([.7,.9]),g.los(list(MI))),1.1,3.5,nie); g.rozrzuc(14,lambda g,x,y:g.kamien(x,y,g.los([.7,.9]),('l5kam','skalaj')),1.1,4,nie)
    g.rozrzuc(16,lambda g,x,y:runa(g,x,y,.9,g.R()*360),.8,3,nie); g.rozrzuc(60,lambda g,x,y:grzybek(g,x,y,g.los([.5,.7])),.5,1.5,nie)
    g.rozrzuc(300,liscie,.5,.5,lambda x,y:g.litera(x,y)!='h'); g.rozrzuc(40,liscie,.5,1.5,lambda x,y:g.litera(x,y)=='h' and math.hypot(x-AX,y-AY)>17)
    for x,y in g.miejsca('~'): g.lilia(x+g.R(),y+g.R(),g.los(['l5lis','l5zlo']),g.los([None,'papier']))
BIOM=dict(ziemia=ziemia,spod=spod,woda=['oslonaj','blyskj','blyskj'],brzegwody=brzeg,wejscie=wejscie,drobne=drobne,fuga='l5ziemc',kreska='l5kora',rozstaw=4.4,prog=5.6,
    drzewa=[(w,(lambda c:lambda g,x,y,h:prastare(g,x,y,min(h,g.los([6.5,7.5,8.5])),c,g.los([2.5,2.9,3.2])))(c)) for w,c in((3,'czer'),(2.2,'zlo'),(2,'fio'),(1.6,'bor'))]+[(w,(lambda c:lambda g,x,y,h:smukle(g,x,y,min(h,g.los([7,8.5,10])),c))(c)) for w,c in((1.4,'czer'),(1.2,'zlo'),(1.2,'fio'))]+[(1,lambda g,x,y,h:suche(g,x,y,min(h,g.los([6,7.5]))))],
    niskie=[(1.6,lambda g,x,y,h:krzew(g,x,y,min(h/1.3,g.los([.9,1.1])),'czer')),(1.3,lambda g,x,y,h:krzew(g,x,y,min(h/1.3,g.los([.9,1.1])),'zlo')),(1.3,lambda g,x,y,h:krzew(g,x,y,min(h/1.3,g.los([.8,1.1])),'fio')),(1.2,lambda g,x,y,h:g.kamien(x,y,min(h/1.3,g.los([.8,1.1])),('l5kam','skalaj'))),(1.1,lambda g,x,y,h:korzen(g,x,y,2.6,g.R()*180,min(1.2,h),.55))])
if __name__=='__main__':
    if U.sprawdz(): U.zapisz(KLIENT+'/UkladLas5.luau')
