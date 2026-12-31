# Pustynia 3: kanion grzmotów (THUNDER CANYON). Czerwone i fioletowe warstwy skał, przepaść z trzema mostami linowymi, miasteczko widmo, obóz bandytów, kopalnia i iglica z gniazdem Mamy Roc.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad(40,32); U.zejscia=True
# polany: a brama kanionu, b miasteczko widmo, c plac pojedynków (słupy cienia), d skalne grzyby (tor głazu), e krąg totemów (ślepa), s balkon nad przepaścią (ślepy), x przepaść, n skalny łuk z ołtarzykiem,
# g schody do gniazda, m arena Mamy Roc, j pióra z żelaza, k kopalnia z torami, t rozbity wóz (ślepy), f obóz bandytów z sejfem (tor głazu), h ogród kaktusów, l kryjówka za murem, o i p chodniki kopalni
POLA='''
2  e4-8 n17-21 m31-35
3  e3-9 x12-14 n16-22 m30-36
4  e3-9 x12-14 n15-23 m28-37
5  e3-9 x12-14 n15-23 g24-26 m27-37
6  e4-8 x12-14 n15-23 g24-26 m27-37
7  e5-6 x12-14 n15-23 m27-37
8  d3-11 x12-14 n15-23 m27-37
9  d2-11 x12-14 n16-22 m28-36
10 d2-8 x12-26 j31-32
11 d2-11 x12-27 j30-33
12 d2-8 s9-11 x12-27 j29-34
13 d2-8 s9-11 f13-19 x25-27 k29-34
14 d3-7 f12-20 x25-27 k28-35
15 b3-6 f12-20 h23-24 x25-27 k28-35
16 b2-8 f12-20 h22-24 x25-27 k28-35 t36-37
17 b2-9 f12-20 h21-24 x25-27 k28-35 t36-37
18 b2-9 f12-20 h21-24 x25-27 k28-34 t37-37
19 b2-9 f12-19 h22-24 x25-27 k29-33
20 b2-11 f12-18 h22-24 x25-27
21 b2-11 f12-17 h21-24
22 b3-8 f14-15 h20-23
23 a4-5 c13-16 h19-23
24 a3-7 c11-23
25 a2-8 c10-23 o29-32 p33-37
26 a2-18 o29-32 p33-37
27 a2-18 l20-22 o29-30 p36-37
28 a2-8 c10-17 l20-22 o29-32 p33-37
29 a3-6 c12-16 o29-32 p33-37
'''
ZAM={(11,11):'s',(10,11):'s',(9,11):'s'}                # wyjątki od liter w wierszach
for w in POLA.split('\n'):
    q=w.split()
    for s in q[1:]:
        a,b=map(int,s[1:].split('-')); j=int(q[0])
        for i in range(a,b+1):
            l=ZAM.get((i,j),s[0])
            if l=='a' and i>9 and j in(26,27): l='c'
            if l=='c' and i>17 and j in(24,25): l='h'
            U._d(l,i,j)
U._d('l',19,27)
for j in range(U.wier):
    for i in range(U.kol):
        if U.p[j][i]=='x': U.z[j][i]='~'
U.kladka(12,8,14,9); U.kladka(17,10,18,12); U.kladka(25,17,27,18)
# wydeptane szlaki
U.droga([(3,27),(5,24),(5,20.5),(5.4,16),(5,12.5),(6,9),(11,8.5),(13,8.5),(16,8),(20,6),(25,5.5),(29,5.5)])
U.droga([(3,27),(9,26.5),(14,26),(20,24.5),(22.6,21),(22.8,17.5),(26,17.5),(29,17.4),(31.5,15),(31.5,11),(31.5,8.5)])
U.droga([(5,20.5),(11,20.5),(14.6,20.4),(16.6,16),(17.5,13.5),(17.5,11),(17.6,8),(18.6,6.6)]); U.droga([(14.5,20.6),(14.5,24),(14,26)]); U.droga([(18,18),(22.6,17.5)]); U.droga([(5.6,9),(5.5,6.5),(6,4)])
for z,i,j in [('S',3,27),('M',32,6),('L',19,27),('H',21,28),('D',33,18),('U',30,25),('Z',37,29),('H',32,29),
    ('Q',7,18),('k',37,17),('C',6,2),('C',10,13),('C',36,16),('C',20,22),('E',16,17),('A',19,5),
    ('h',2,19),('h',9,18),('h',2,10),('h',9,4),('h',12,15),('h',20,14),('h',22,8),('h',11,28),('h',6,29),('h',35,14),('h',34,12),('h',24,20),('h',37,25),
    ('r',4,21),('r',13,25),('r',20,3),('r',30,14),
    ('p',4,11),('p',15,28),('p',22,18),('p',21,8),
    ('b',6,13),('b',31,18),('b',34,15),('b',35,28),('b',16,26),
    ('o',7,21),('o',16,24),('o',18,14),
    ('s',22,23),('s',21,4),('s',12,27),
    ('e',4,4),('e',17,3),('e',7,10),('e',31,12),
    ('f',2,17),('f',12,18),('f',29,18),('f',34,25),
    ('g',19,19),('g',16,7),
    ('N',29,16),('N',14,14),('N',23,25)]: U.daj(z,i,j)
KTO=dict(r=2,p=3,b=3,o=2,s=4,e=2,f=3,g=3,N=1)
# ---------- wygląd ----------
def sr(i,j): return i*4+2-80,62-j*4                     # środek kratki w klockach
def kr_(x,y): return int((x+80)//4),int((64-y)//4)       # kratka pod punktem
def dol(x,y): i,j=(x+80)/4,(64-y)/4; return i>26.4 and j>22.6 or i>25.2 and j>24.4        # okolica podziemi: ciemna skała kopalni
# warstwy skał: te same wysokości w całym kanionie, więc paski biegną przez wszystkie ściany; dno, wierzch, barwa, o ile występ jest szerszy
WAR=[(0,1.2,'p3skalac',.1),(1.2,2,'p3fio',-.25),(2,3.4,'p3skala',.1),(3.4,3.8,'p3krem',.25),(3.8,5.4,'p3skala',-.1),(5.4,6.2,'p3fioj',-.35),(6.2,7.8,'p3skalaj',0),(7.8,8.2,'p3krem',.2),(8.2,9.8,'p3skala',-.1),(9.8,10.7,'p3fio',-.4),(10.7,12.2,'p3skala',0),(12.2,12.6,'p3krem',.2),(12.6,14.2,'p3skalaj',-.1),(14.2,15.2,'p3fioj',-.3)]
POZ=[2,3.8,5.4,7.8,9.8,12.6,14.2]
KOPW=[(0,1.5,'p3kopc',0),(1.5,2.1,'p3fio',-.2),(2.1,3.8,'p3kop',0),(3.8,4.4,'p3kopj',.1),(4.4,6.4,'p3kopc',-.2),(6.4,7,'p3fio',-.3),(7,9,'p3kop',-.2)]
REZ=[(28.6,49.6,42,63),(-50,-9.6,-39.4,7)]             # miejsca iglicy i drugiego domu
def wolno(x,y,r=0): return not any(a-r<x<c+r and b-r<y<d+r for a,b,c,d in REZ)
def odl(g,x,y,n=4):                                      # jak daleko do podłogi
    m=n+1.
    for a in range(-n,n+1):
        for b in range(-n,n+1):
            if g.podloga(x+a,y+b): m=min(m,max(abs(a),abs(b)))
    return m
def slup(g,x,y,w,d,h,W=WAR,zw=.035):
    for a,b,k,s in W:
        if a>=h-.2: break
        t=min(b,h); q=1-zw*a; u,v=w*q+s,d*q+s; g.b(x,y,a,u,v*.74,t-a,k); g.b(x,y,a,u*.74,v,t-a,k)
def skaly(g,x,y,h):
    if not wolno(x,y,2): return None
    if dol(x,y): return kopskala(g,x,y,h)
    n=odl(g,x,y); w=min(6.4,2*n-.5); g.obj()
    if -46<x<-24 and -18<y<4: h=min(h,3.8)                  # przed drugim domem tylko niskie skały, bo by go zasłoniły
    if x>62 and -28<y<-6: h=min(h,3.)                       # tak samo przed rozbitym wozem, gdzie leży zguba
    # wysokość tarasu zmienia się powoli, więc sąsiednie skały zlewają się w jedną ścianę z półkami
    q=math.sin(x*.13+1.7)+math.sin(y*.17-x*.05)+.6*math.sin((x+y)*.29); t=[p for p in POZ if p<=h]; e=0 if q>.35 else 1 if q>-.75 else 2
    if g.R()<.16: e+=1
    h=t[max(0,len(t)-1-e)] if t else 2.
    if h>=9 and g.R()<.13 and n>2: return iglak(g,x,y,min(HMAX(h),14.2))
    u,v=w*(.88+g.R()*.16),w*(.88+g.R()*.16); slup(g,x,y,u,v,h,zw=.014)
    k=1-.014*h; g.b(x+(g.R()-.5)*.8,y+(g.R()-.5)*.8,h,u*k*.55,v*k*.55,.35+g.R()*.5,g.los(['p3skalaj','p3skala','p3piasj']))
    if g.R()<.3 and w>3: a=g.los([-1,1]); g.b(x+a*u*.42,y-v*.5,0,1.5,1.1,1.+g.R()*1.6,'p3skala')
    if g.R()<.12 and h<9: krzaczek(g,x+.6,y-.6,h+.3,.8)
def HMAX(h): return h
def iglak(g,x,y,h):                                      # osobna iglica z głazem na czubku
    slup(g,x,y,3.4,3.2,h-1.6,zw=.045); g.b(x+.1,y,h-1.6,1.1,1.,.5,'p3fio'); g.b(x+.2,y-.1,h-1.1,2.6,2.,.8,'p3skala'); g.b(x+.2,y-.1,h-1.1,2.,2.6,.8,'p3skala'); g.b(x+.2,y-.1,h-.3,1.9,1.8,.35,'p3skalaj')
def kopskala(g,x,y,h):
    n=odl(g,x,y); w=min(4.9,2*n-.4); g.obj(); h=min(h,g.los([4.4,6.4,7,9])); u,v=w*(.9+g.R()*.14),w*(.9+g.R()*.14); slup(g,x,y,u,v,h,KOPW,.02)
    g.b(x+(g.R()-.5),y+(g.R()-.5),h,u*.5,v*.5,.6,'p3kopj')
    if g.R()<.6:                                          # żyła rudy na ścianie od strony widza
        c,z=g.los([('p3ruda','p3rudaj'),('zlotoc','zloto')]),.8
        for q in range(4): g.b(x-u*.3+q*u*.2,y-v*.5-.06,z+q*.55*(1 if g.R()<.8 else -.3),.5,.3,.5,c[q%2],'glow' if q%2 else 'plain'); g.b(x+u*.5+.06,y-v*.25+q*v*.17,z+.4+q*.5,.3,.45,.45,c[(q+1)%2],'glow' if q%2==0 else 'plain')
# skalny grzyb: cienka noga, szeroki płaski kapelusz
def grzybek(g,x,y,h=5.4,k=1.):
    g.obj(); n=1.5*k
    g.b(x,y,0,n*1.7,n*1.4,.6,'p3skalac'); z=.6; t=h-2.1
    for i,(c,s) in enumerate((('p3fio',1.15),('p3skala',1.),('p3krem',1.1),('p3skala',.85),('p3skalaj',.95))): q=t/5; g.b(x,y,z,n*s,n*s*.8,q,c); g.b(x,y,z,n*s*.8,n*s,q,c); z+=q
    for w,c,q in((3.4,'p3skalac',.5),(4.3,'p3skala',.7),(4.5,'p3krem',.25),(3.9,'p3skalaj',.6),(2.4,'p3skalaj',.4)): g.b(x,y,z,w*k,w*k*.72,q,c); g.b(x,y,z,w*k*.72,w*k,q,c); z+=q
def krzaczek(g,x,y,z=0,k=1.):                            # suchy krzak: patyki na wszystkie strony
    g.obj(.3); c=g.los(['p3drew','p3drewj','p3scc'])
    for i in range(6):
        with g.at(x,y,z,i*60+g.R()*30): g.b(.35*k,0,0,.7*k,.13,.3*k,c); g.b(.75*k,0,.2*k,.13,.13,.7*k,c); g.b(.95*k,0,.6*k,.4*k,.11,.11,c)
    g.b(x,y,z,.3*k,.3*k,.8*k,c)
def biegacz(g,x,y,k=1.):                                 # kula suchego ziela
    g.obj(.3); c='p3drewj'
    for w,z,h in((1.,0,1.6),(1.5,.25,1.1),(.7,0,1.75)): g.b(x,y,z*k,w*k,w*k*.75,h*k,c); g.b(x,y,z*k,w*k*.75,w*k,h*k,'p3scc')
def glaz(g,x,y,k=1.,h=9.):
    g.obj(); c=('p3kop','p3kopj','p3fio') if dol(x,y) else ('p3skala','p3skalaj','p3fio')
    g.b(x,y,0,1.9*k,1.5*k,.6*k,c[2]); g.b(x,y,.6*k,1.7*k,1.6*k,.55*k,c[0]); g.b(x-.1*k,y+.1*k,1.15*k,1.2*k,1.*k,.5*k,c[1]); g.b(x+1.05*k,y-.5*k,0,.8*k,.8*k,.55*k,c[0])
def kaktus(g,x,y,k=1.):
    g.obj(); h=3.2*k; g.b(x,y,0,.95*k,.7*k,h,'p3kak'); g.b(x,y,0,.7*k,.95*k,h,'p3kak'); g.b(x,y,h,.6*k,.6*k,.25*k,'p3kakj')
    for s,z,t in((1,1.1,1.2),(-1,1.6,.9)): g.b(x+s*.75*k,y,z*k,.8*k,.5*k,.5*k,'p3kak'); g.b(x+s*1.*k,y,z*k,.5*k,.5*k,(.5+t)*k,'p3kak'); g.b(x+s*1.*k,y,(z+.5+t)*k,.34*k,.34*k,.16*k,'p3kakj')
    for i in range(4): g.b(x+(i%2-.5)*.5*k,y-.5*k,(.6+i*.62)*k,.1,.08,.2,'p3kakj')
    if g.R()<.5: g.b(x,y,h+.2*k,.45*k,.45*k,.3*k,'roz')
def opuncja(g,x,y,k=1.):
    g.obj()
    for a,z,w,h in((0,0,1.1,1.3),(-.6,1.,.9,1.),(.55,1.1,.85,.95),(.1,1.9,.7,.7)): g.b(x+a*k,y,z*k,w*k,.4*k,h*k,'p3kak'); g.b(x+a*k,y-.02,z*k+h*k*.15,w*k*.7,.46*k,h*k*.7,'p3kakj' if a else 'p3kak')
    for a,z in((-.7,2.),(.7,2.05),(.1,2.6)): g.b(x+a*k,y,z*k,.26*k,.26*k,.26*k,'roz')
def czaszka(g,x,y,rot=0,k=1.):                           # czaszka krowy
    g.obj(.3)
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,.9,.8,.6,'pkosc'); g.b(0,-.7,0,.55,.8,.4,'pkosc'); g.b(0,-1.1,.05,.4,.1,.15,'tusz')
        for s in(-1,1): g.b(s*.25,-.42,.35,.2,.1,.2,'tusz'); g.b(s*.8,.1,.35,.8,.24,.24,'papier'); g.b(s*1.15,.1,.5,.22,.22,.6,'papier')
def kosci(g,x,y):
    g.obj(.3)
    with g.at(x,y,0,g.R()*180): g.b(0,0,0,1.4,.24,.24,'pkosc'); [g.b(s*.75,e*.16,0,.3,.28,.28,'pkosc') for s in(-1,1) for e in(-1,1)]
# ---------- miasteczko widmo ----------
def poster(g,x,y,z,c='czer'):                            # afisz WANTED: pyszczek i dwie linijki
    g.b(x,y,z,1.,.1,1.35,'p3afisz'); g.b(x,y-.07,z+1.02,.8,.06,.16,'tusz'); g.b(x,y-.07,z+.42,.5,.06,.48,c); [g.b(x+s*.17,y-.09,z+.84,.14,.06,.14,c) for s in(-1,1)]; g.b(x,y-.07,z+.14,.7,.06,.12,'zlotoc')
def tablica(g,x,y,k=1):                                  # tablica z afiszami WANTED
    g.obj()
    for s in(-1,1): g.b(x+s*1.5,y,0,.3,.3,3.1,'p3drewc')
    g.b(x,y,.9,3.2,.22,1.9,'p3drew'); g.b(x,y,2.8,3.7,.6,.25,'p3drewc'); poster(g,x-.75,y-.16,1.1,'czer'); poster(g,x+.72,y-.16,1.2,'p3fio')
def fasada(g,x,y,k,c,szyld,okno='p3drewc'):              # dom z westernu: wysoki fałszywy front, weranda, drzwi wahadłowe
    g.obj(); g.b(x,y+1.2,0,k,5.2,4.4,c); g.b(x,y+1.4,4.4,k*.9,4.4,.8,'p3drewc')
    g.obj(); g.b(x,y-1.5,0,k+.4,.5,6.6,'p3drew'); g.b(x,y-1.5,6.6,k*.62,.5,.8,'p3drew'); g.b(x,y-1.6,6.5,k+.7,.7,.3,'p3drewc'); g.b(x,y-1.6,7.4,k*.7,.7,.3,'p3drewc')
    for i in range(int(k)): g.b(x-k/2+.5+i,y-1.78,.1,.08,.06,6.3,'p3drewc')
    g.obj(); g.b(x,y-1.85,4.9,k*.74,.2,1.3,szyld); g.b(x,y-1.98,5.1,k*.66,.1,.9,'p3krem'); [g.b(x-k*.26+q*k*.13,y-2.05,5.3,k*.07,.06,.5,'tusz') for q in range(5)]
    g.obj(); g.b(x,y-1.85,.2,1.7,.2,2.9,'tusz')
    for s in(-1,1): g.b(x+s*.45,y-2.05,.9,.8,.16,1.4,'czer' if szyld!='czer' else 'p3drewj'); g.b(x+s*k*.34,y-1.8,1.3,1.3,.2,1.7,okno); g.b(x+s*k*.34,y-1.92,1.45,1.05,.1,1.4,'latarnia'); g.b(x+s*k*.34+.1,y-2.,2.,1.3,.1,.2,'p3drewj')
    g.obj(); g.b(x,y-3,0,k+.4,2.6,.25,'p3drewj'); g.b(x,y-3,3.9,k+.8,2.8,.25,'p3drewc')
    for s in(-1,1): g.b(x+s*k*.48,y-4.1,.25,.3,.3,3.7,'p3drewc'); g.b(x+s*k*.3,y-4.15,.95,k*.34,.16,.16,'p3drew')
def beczka(g,x,y,k=1.,c='p3drew'):
    g.obj(); g.b(x,y,0,1.2*k,.9*k,1.5*k,c); g.b(x,y,0,.9*k,1.2*k,1.5*k,c); g.b(x,y,.3*k,1.3*k,1.*k,.18,'p3kop'); g.b(x,y,1.05*k,1.3*k,1.*k,.18,'p3kop'); g.b(x,y,1.5*k,.8*k,.8*k,.08,'p3drewc')
def wieza(g,x,y):                                        # wieża ciśnień z napisem i kapiącą rurą
    g.obj()
    for a in(-1,1):
        for b in(-1,1): g.b(x+a*1.5,y+b*1.3,0,.4,.4,5.2,'p3drewc')
    for z in(1.4,3.4): g.b(x,y-1.35,z,3.2,.2,.25,'p3drew'); g.b(x+1.55,y,z,.2,2.8,.25,'p3drew')
    g.b(x,y,5.1,4.4,4.,.35,'p3drewc'); g.obj()
    for w,z,h,c in((3.9,5.45,1.1,'p3drew'),(4.,6.55,.25,'p3kop'),(3.9,6.8,1.1,'p3drewj'),(4.,7.9,.25,'p3kop'),(3.9,8.15,.5,'p3drew')): g.b(x,y,z,w,w*.7,h,c); g.b(x,y,z,w*.7,w,h,c)
    g.obj(); g.b(x,y,8.65,4.2,3.6,.4,'p3skalac'); g.b(x,y,9.05,2.8,2.4,.5,'p3skalac'); g.b(x,y,9.55,1.2,1.,.5,'p3skala'); g.obj(); g.b(x,y-2.2,5.4,.3,.7,.3,'stal'); g.b(x,y-2.45,4.7,.3,.3,.9,'stal')
def kolo(g,x,y,rot=0,k=1.,lezy=False):
    g.obj()
    with g.at(x,y,0,rot,k):
        for q in range(8):
            a=q*math.pi/4; g.b(math.cos(a)*1.05,0,1.05+math.sin(a)*1.05,.62,.24,.62,'p3drew')
        for a,b in((2.,.16),(.16,2.)): g.b(0,0,1.05-b/2+.05,a,.18,b,'p3drewj')
        g.b(0,-.05,.85,.45,.36,.45,'p3drewc')
def dylizans(g,x,y,rot=0):                               # dyliżans bandytów
    with g.at(x,y,0,rot):
        g.obj(); g.b(0,0,1.1,5.4,2.5,.4,'p3drewc'); g.b(.3,0,1.5,3.6,2.4,2.4,'czerc'); g.b(.3,0,3.9,4.2,2.8,.35,'zlotoc'); g.b(.3,0,4.25,3.4,2.2,.25,'p3drewc')
        for s in(-.8,1.2): g.b(s,-1.22,2.5,1.,.12,1.1,'latarnia'); g.b(s,-1.28,2.6,.5,.08,.9,'p3afisz')
        g.b(.3,-1.24,1.6,3.6,.1,.25,'zloto'); g.b(-2.5,0,1.5,1.5,2.2,.9,'p3drew'); g.b(-2.9,0,2.4,.5,2.2,.7,'p3drew')
        g.obj(); g.b(-.5,.2,4.5,1.4,1.2,.8,'p3drew'); g.b(1.2,-.2,4.5,1.2,1.,.6,'p3fio')
        for u in(-1.9,1.9):
            for v in(-1.45,1.45):
                for q in range(8): a=q*math.pi/4; g.b(u+math.cos(a)*.9,v,1.+math.sin(a)*.9,.55,.22,.55,'p3drewj')
                g.b(u,v,.8,.4,.3,.4,'zlotoc'); g.b(u,v,.95,1.7,.14,.14,'p3drewj'); g.b(u,v,.2,.14,.14,1.7,'p3drewj')
def namiot(g,x,y,c='p3krem',d='p3skalac'):
    g.obj()
    for i in range(6): g.b(x,y,i*.55,4.6-i*.72,4.2,.6,c if i%2 else d)
    g.b(x,y-2.15,0,1.8,.12,1.8,'tusz'); g.b(x,y-2.15,1.8,.9,.12,.6,'tusz'); g.b(x,y,3.3,.35,4.8,.25,'p3drewc')
def ognisko(g,x,y):
    g.obj()
    for i in range(8): a=i*math.pi/4; g.b(x+math.cos(a)*1.25,y+math.sin(a)*1.25,0,.6,.6,.4,g.los(['p3skala','p3fio']))
    for r in(20,80,140):
        with g.at(x,y,0,r): g.b(0,0,.1,1.8,.35,.35,'p3drewc')
    g.b(x,y,.4,.8,.8,.6,'czerj','glow'); g.b(x,y,.9,.5,.5,.7,'swiatlo','glow'); g.b(x+.1,y,1.5,.22,.22,.4,'swiatlo','glow'); g.swiatlo(x,y,5.2)
    g.obj()                                               # kociołek z fasolą na trójnogu
    for s in(-1,1): g.b(x+s*1.5,y,0,.2,.2,2.9,'p3drewc')
    g.b(x,y,2.8,3.2,.2,.2,'p3drewc'); g.b(x,y,2.1,.12,.12,.7,'stal'); g.b(x,y,1.5,1.1,.9,.7,'latarnia')
def slonce(g,x,y):                                       # plac pojedynków: słup zegara, na którym zawsze jest dwunasta
    g.obj(); g.b(x,y,0,2.6,2.2,.5,'p3skalac'); g.b(x,y,.5,1.8,1.5,.5,'p3skala'); g.b(x,y,1.,.6,.6,3.4,'p3drewc'); g.b(x,y,4.4,2.6,.8,2.4,'p3drew'); g.b(x,y,6.8,1.8,.9,.5,'p3drewc'); g.b(x,y,4.2,3.,1.,.25,'p3drewc')
    g.obj(); g.b(x,y-.45,4.6,2.,.12,2.,'papier'); g.b(x,y-.55,5.5,.18,.1,.95,'tusz'); g.b(x+.02,y-.6,5.5,.3,.1,.6,'czer')
    for a,b in((0,.82),(.82,0),(0,-.82),(-.82,0)): g.b(x+a,y-.54,5.55+b,.2,.08,.2,'tusz')
# ---------- totemy, łuk, luneta ----------
def totem(g,x,y,n=4,sk=True,k=1.):
    B=[('czer','p3krem','zloto'),('pturkus','p3krem','czer'),('p3fio','zloto','p3krem'),('p3krem','czer','pturkus'),('zlotoc','p3fio','p3krem')]
    g.obj(); g.b(x,y,0,2.3*k,2.*k,.4,'p3skalac'); z=.4
    for i in range(n):
        a,b,c=B[(i*2+int(x))%5]; w=(1.9-.12*i)*k; g.obj(); g.b(x,y,z,w,w*.86,1.75*k,a); g.b(x,y,z,w*1.1,w*.94,.22*k,'p3drewc')
        for s in(-1,1): g.b(x+s*w*.25,y-w*.45,z+1.*k,.5*k,.16,.42*k,b); g.b(x+s*w*.25,y-w*.5,z+1.08*k,.22*k,.1,.24*k,'tusz'); g.b(x+w*.51,y+s*w*.22,z+.6*k,.1,.4*k,.5*k,b)
        if i%2: g.b(x,y-w*.6,z+.6*k,.55*k,.6*k,.35*k,c)   # dziób
        else: g.b(x,y-w*.46,z+.35*k,1.1*k,.14,.36*k,c); [g.b(x+q*.28*k,y-w*.5,z+.42*k,.14*k,.1,.2*k,'papier') for q in(-1,0,1)]
        for s in(-1,1): g.b(x+s*w*.4,y,z+1.75*k,.4*k,.5*k,.35*k,a)
        z+=1.75*k
    if sk:                                               # skrzydła ptaka gromu
        g.obj(); g.b(x,y,z-1.2*k,5.4*k,.35,.8*k,'p3fioj'); g.b(x,y,z-1.55*k,4.4*k,.3,.4*k,'czer')
        for s in(-1,1): [g.b(x+s*(1.3+q*.55)*k,y-.1,z-(2.-q*.12)*k,.36*k,.25,.7*k,('p3krem','pturkus')[q%2]) for q in range(3)]
    g.b(x,y,z+.1,1.*k,.9*k,.4*k,'zloto')
def luk(g,x,y,rot=0):                                    # wielki skalny łuk
    with g.at(x,y,0,rot):
        g.obj(); slup(g,-5.4,0,4.2,3.6,7.8); slup(g,5.6,.2,3.6,3.4,7.8)
        g.obj(); g.b(-3.4,0,6.6,2.,2.8,1.2,'p3skalaj'); g.b(3.8,0,6.6,1.8,2.8,1.2,'p3skalaj'); g.b(0,0,7.8,12.6,3.,.45,'p3krem'); g.b(.2,0,8.25,12.2,3.2,1.2,'p3skala'); g.b(-.6,0,9.45,9.4,2.6,.6,'p3fio'); g.b(-1.2,0,10.05,5.6,2.2,.6,'p3skala'); g.b(2.6,.2,10.05,1.6,1.4,.4,'p3skalaj')
def luneta(g,x,y):                                       # luneta na monety przy krawędzi
    g.obj(); g.b(x,y,0,1.2,1.2,.3,'stal'); g.b(x,y,.3,.4,.4,1.9,'stal'); g.b(x+.1,y+.1,2.1,1.6,.7,.7,'pturkus'); g.b(x+1.05,y+.1,2.2,.5,.55,.5,'zlotoc'); g.b(x-.85,y+.1,2.25,.3,.4,.4,'tusz'); g.b(x,y-.35,1.2,.5,.3,.7,'czer')
def pioro(g,x,y,rot=0,h=3.4):                            # żelazne pióro Mamy Roc wbite w ziemię
    g.obj()
    with g.at(x,y,0,rot): g.b(0,0,0,.24,.24,h,'stal'); g.b(-.42,0,.6,.7,.12,h*.68,'stalj'); g.b(.42,0,.9,.7,.12,h*.62,'stal'); g.b(0,0,h,.5,.14,.5,'stalj'); g.b(0,0,0,1.,.8,.3,'p3fio')
# ---------- kopalnia ----------
def tory(g,x0,y0,x1,y1):                                 # tory wzdłuż osi x albo y
    poz=abs(x1-x0)>abs(y1-y0); n=int(max(abs(x1-x0),abs(y1-y0))/1.1); g.obj(.3)
    for i in range(n+1):
        x,y=x0+(x1-x0)*i/n,y0+(y1-y0)*i/n
        if g.podloga(x,y) and not g.wodaTu(x,y): g.b(x,y,0,.42 if poz else 2.7,2.7 if poz else .42,.1,'p3drewc' if i%3 else 'p3drew')
    g.obj(.3)
    for s in(-.85,.85): g.b((x0+x1)/2+(0 if poz else s),(y0+y1)/2+(s if poz else 0),.1,abs(x1-x0)+.4 if poz else .18,.18 if poz else abs(y1-y0)+.4,.14,'stalj')
def wagonik(g,x,y,rot=0,c='zloto'):
    with g.at(x,y,0,rot):
        g.obj(); g.b(0,0,.35,2.6,1.7,.3,'p3kop'); g.b(0,0,.65,2.9,2.,1.3,'stal'); g.b(0,0,1.8,3.1,2.2,.25,'p3kopj'); g.b(0,0,2.,2.6,1.7,.12,'tusz')
        for a in(-.9,.9):
            for b in(-1,1): g.b(a,b*.95,0,.7,.2,.7,'tusz'); g.b(a,b*1.02,.22,.26,.14,.26,'stalj')
        if c: g.obj(); [g.b(a,b,2.05,w,w*.9,h,k) for a,b,w,h,k in((-.6,.2,1.1,.6,c),(.5,-.2,1.2,.5,'p3kopj'),(.1,.4,.9,.9,c),(.8,.4,.6,.7,c))]
def szyb(g,x,y):                                         # wieża szybu z kołem
    g.obj()
    for a in(-1,1):
        for b in(-1,1):
            for q in range(5): g.b(x+a*(2.3-q*.3),y+b*(1.9-q*.24),q*1.6,.45,.45,1.7,'p3drewc')
    for z,w in((1.5,4.4),(3.2,3.8),(4.8,3.1),(6.4,2.6)): g.b(x,y-(1.9-z*.15),z,w,.25,.3,'p3drew'); g.b(x+2.3-z*.19,y,z,.25,w*.8,.3,'p3drew')
    g.b(x,y,8.,2.9,2.5,.35,'p3drew'); g.obj()
    for q in range(8): a=q*math.pi/4; g.b(x+math.cos(a)*1.15,y-.3,9.6+math.sin(a)*1.15,.66,.3,.66,'czerc')
    g.b(x,y-.3,9.5,2.1,.2,.2,'czer'); g.b(x,y-.3,8.6,.2,.2,2.1,'czer'); g.b(x,y-.4,9.4,.5,.4,.5,'zloto'); g.obj(.3); g.b(x+1.15,y-.3,.4,.09,.09,9.2,'tusz')
def szopa(g,x,y):
    g.obj(); g.b(x,y,0,5.4,3.8,3.2,'p3drew'); [g.b(x-2.4+q*.95,y-1.93,.1,.1,.08,3.,'p3drewc') for q in range(6)]; g.b(x,y+.1,3.2,6.2,4.8,.35,'p3drewc'); g.b(x,y+.5,3.55,6.,3.6,.35,'p3kop'); g.b(x,y+.9,3.9,5.8,2.4,.35,'p3kopj')
    g.obj(); g.b(x-1.2,y-2.,0,1.5,.2,2.4,'tusz'); g.b(x+1.3,y-2.,1.2,1.3,.2,1.1,'latarnia'); g.b(x+1.3,y-2.1,1.3,1.1,.1,.9,'swiatlo','glow'); g.swiatlo(x+1.3,y-3.2,2.8); g.b(x-1.2,y-2.05,2.6,1.9,.16,.6,'p3krem'); [g.b(x-1.8+q*.4,y-2.15,2.78,.2,.08,.24,'czer') for q in range(4)]
def tnt(g,x,y,k=1.):
    g.obj(); g.b(x,y,0,1.7*k,1.4*k,1.2*k,'czer'); g.b(x,y,.08*k,1.8*k,1.5*k,.2*k,'p3drewc'); g.b(x,y,.98*k,1.8*k,1.5*k,.2*k,'p3drewc'); g.b(x,y-.73*k,.4*k,1.1*k,.08,.45*k,'p3krem'); [g.b(x+q*.32*k,y-.78*k,.48*k,.16*k,.06,.3*k,'tusz') for q in(-1,0,1)]
def ruda(g,x,y,c='zloto',k=1.):
    g.obj()
    for i in range(7): a=i*.9; r=(.3+i*.17)*k; g.b(x+math.cos(a)*r,y+math.sin(a)*r,0,(1.2-i*.06)*k,(1.1-i*.05)*k,(1.5-i*.16)*k,('p3kopj','p3fio',c)[i%3])
def stempel(g,x,y,rot=0,w=4.6):                          # drewniana rama podpierająca strop chodnika, na niej lampa
    g.obj()
    with g.at(x,y,0,rot):
        for s in(-1,1): g.b(s*w/2,0,0,.7,.7,3.5,'p3drew'); g.b(s*w/2,0,0,.95,.95,.35,'p3drewc'); g.b(s*(w/2-.55),0,2.7,.9,.4,.4,'p3drewj')
        g.b(0,0,3.5,w+1.4,.85,.6,'p3drewj'); g.b(0,-.1,2.75,.1,.1,.75,'tusz'); g.b(0,-.1,2.2,.6,.6,.65,'swiatlo','glow'); g.b(0,-.1,2.8,.7,.7,.15,'latarnia')
def lampka(g,x,y,r=4.6):
    g.obj(); g.b(x,y,0,.5,.5,2.2,'p3drewc'); g.b(x,y-.35,1.9,.2,.7,.2,'p3drewc'); g.b(x,y-.6,1.2,.55,.55,.6,'swiatlo','glow'); g.b(x,y-.6,1.75,.66,.66,.16,'latarnia'); g.swiatlo(x,y-.8,r)
def krysztal(g,x,y,k=1.,c=('p3ruda','p3rudaj')):
    g.obj()
    for a,b,h,w in((0,0,2.,.7),(.6,-.2,1.2,.5),(-.55,-.1,1.4,.5),(.15,-.55,.8,.45)): g.b(x+a*k,y+b*k,0,w*k,w*k,h*k,c[0]); g.b(x+a*k,y+b*k,h*k,w*k*.6,w*k*.6,.3*k,c[1],'glow')
    g.swiatlo(x,y,2.6,'p3rudaj')
# ---------- iglica z gniazdem ----------
def iglica(g,x,y):
    g.obj(); slup(g,x,y,12.4,10.6,3.8,zw=.03); g.obj(); slup(g,x-.3,y+.4,9.6,8.4,9.8,zw=.028); g.obj(); slup(g,x+4.4,y-1.4,3.6,3.4,5.4); slup(g,x-4.8,y-2.4,3.2,3.2,3.8)
    g.obj()
    for i,(w,c) in enumerate(((8.4,'p3skalac'),(9.4,'p3skala'),(9.8,'p3krem'))): g.b(x-.3,y+.4,9.8+i*.42,w,w*.7,.44,c); g.b(x-.3,y+.4,9.8+i*.42,w*.7,w*.92,.44,c)
    # gniazdo z całych pni, w środku wielkie jaja
    X,Y=x-.3,y+.4
    for z,r,n in((11.1,4.,12),(11.7,4.5,13),(12.3,4.8,14)):
        g.obj()
        for i in range(n):
            a=i*2*math.pi/n+z
            with g.at(X+math.cos(a)*r,Y+math.sin(a)*r*.84,z,math.degrees(a)+90+(i%3-1)*22): g.b(0,0,0,3.,.55,.62,('p3drew','p3drewc','p3drewj')[i%3])
    g.obj(); g.b(X,Y,11.4,7,5.8,.5,'p3scc')
    for a,b,k in((-1.5,-.6,1.),(1.2,-1.,.9),(.2,.9,1.05)):
        g.obj(); [(g.b(X+a,Y+b,11.7+z*k,w*k,w*.7*k,h*k,c),g.b(X+a,Y+b,11.7+z*k,w*.7*k,w*k,h*k,c)) for z,w,h,c in((0,1.9,.5,'p3jajoc'),(.4,2.5,1.1,'p3jajo'),(1.4,2.2,.6,'p3jajo'),(2.,1.7,.45,'p3jajo'),(2.4,1.1,.3,'papier'))]; [g.b(X+a+u*k,Y+b-1.27*k+v,11.7+q*k,.34,.08,.34,'p3fioj') for u,q,v in((-.4,.6,0),(.35,1.05,0),(-.1,1.55,.14))]
    for i,(a,b,r) in enumerate(((-5.4,-3.2,20),(5.6,-4.,-24),(1.4,-6.2,8))): pioro(g,x+a,y+b,r,3.)
# ---------- ziemia ----------
MO={(i,j) for j in range(U.wier) for i in range(U.kol) if U.z[j][i]=='='}
TORY=[('g',2,12,12,12),('w',35,15,27,15),('g',13,21,13,12)]          # tory przeszkód: g = głaz, w = wagonik; kratki od-do (to samo w Pus3.luau)
def tor(x,y):                                            # jak daleko od środka toru głazu
    m=99
    for t,a,b,c,d in TORY:
        if t!='g': continue
        (X,Y),(V,W)=sr(a,b),sr(c,d)
        if min(X,V)-2<=x<=max(X,V)+2 and min(Y,W)-2<=y<=max(Y,W)+2: m=min(m,abs(y-Y) if b==d else abs(x-X))
    return m
def ziemia(g,x,y):
    i,j=kr_(x,y); l,sz=g.litera(x,y),g.odSzlaku(x,y); k=(int(x+200)//2+int(y+200)//2)%2
    if (i,j) in MO: return 'p3dol',.1
    if l in'op':
        if g.szum(x-3,y+2)>.5: return 'p3kopj',.1
        return ('p3kop' if k else 'p3kopc'),.1
    if l=='m':                                           # arena: wytarta przez szpony misa, dwa kręgi
        a,b=sr(32,5.6); r=math.hypot(x-a,y-b)
        if 7.2<r<8.2 or 14<r<14.9: return 'p3skala',.1
        if r<=7.2: return ('p3sc' if k else 'p3scc'),.1
        return ('p3piasj' if k else 'p3pias'),0.
    t=tor(x,y)
    if t<2.2: return ('p3fuga',.1) if 1.1<t<2.1 else ('p3scc',.1)
    if sz<1.75: return ('p3sc' if k else 'p3scc') if g.szum(x,y)>.45 else 'p3sc',.1
    if l=='b' and sz<4 and g.szum(x+3,y)>.1: return 'p3piasj',.1
    q=g.szum(x+7,y-3)
    if -.06<q<.05: return 'p3piasj',0.                   # jasne fale piasku
    if .42<q<.5: return 'p3scc',0.
    return ('p3pias' if k else 'p3piasc'),0.
def spod(g,x,y): return g.los(['p3kopc','p3kop']) if dol(x,y) else g.los(['p3skalac','p3fio','p3skala','p3skalac'])
# przepaść: na dnie klocki udają pionową ścianę po dalszej stronie: pasy skał schodzą w dół, w mgłę i ciemność
SC=['p3skalaj','p3skala','p3krem','p3skala','p3fioj','p3skalac','p3fio','p3mgla']
def przepasc(g):
    def woda(x,y): return g.podloga(x,y) and (g.wodaTu(x,y) or kr_(x,y) in MO)
    g.obj(.4)
    for a in range(-80,80):
        for b in range(-64,64):
            x,y=a+.5,b+.5
            if not(g.podloga(x,y) and g.wodaTu(x,y)): continue
            n=0; bok=False
            while n<16:
                if not woda(x-n-1,y+n): bok=True; break  # trafia w ścianę zwróconą w prawo
                if not woda(x-n-1,y+n+1): break
                n+=1
            most=any(kr_(x-q,y+q) in MO or kr_(x-q-1,y+q) in MO for q in range(0,3))
            if n<8: c=SC[n]; c='p3dol' if most and n>1 else {'p3skalaj':'p3skala','p3skala':'p3skalac','p3krem':'p3scc','p3fioj':'p3fio','p3skalac':'p3fio'}.get(c,c) if bok else c
            else:
                s=g.szum(x+9,y+4)+.25*math.sin((x+y)*.35); c='p3mglaj' if s>.62 else 'p3mgla' if s>.12 else 'p3dol' if s>-.5 else 'p3dolc'
                if most: c='p3dolc'
            g.b(x,y,-.45,1,1,.03,c)
def brzeg(g,x,y):                                        # kruszejąca krawędź
    if kr_(x,y) in MO: return
    r=g.R(); g.obj(.3)
    g.b(x,y,0,.98,.98,.12,'p3skalaj')
    if r<.3: g.b(x,y,.1,.8,.7,.3+g.R()*.35,g.los(['p3skala','p3fioj','p3skalaj']))
def most(g,i0,j0,i1,j1):                                 # słupy i liny mostu; deski układa las.py
    (x0,y0),(x1,y1)=sr(i0,j0),sr(i1,j1); poz=x1-x0>abs(y1-y0); D=(x1-x0)/2+2 if poz else (y0-y1)/2+2; S=(y0-y1)/2+2 if poz else (x1-x0)/2+2; X,Y=(x0+x1)/2,(y0+y1)/2
    def p(u,v): return (X+u,Y+v) if poz else (X+v,Y+u)
    for s in(-1,1):
        for e in(-1,1):
            g.obj(); x,y=p(e*(D+.35),s*(S-.1)); g.b(x,y,0,.7,.7,3.,'p3drewc'); g.b(x,y,3.,.9,.9,.3,'p3drewj'); g.b(x,y,1.9,.86,.86,.4,'p3krem')
        g.obj(.3); n=int(D*2/1.); 
        for q in range(n+1):
            u=-D+q*2*D/n; h=2.5-1.35*(1-(u/D)**2); x,y=p(u,s*(S-.05)); g.b(x,y,h,1.12 if poz else .2,.2 if poz else 1.12,.2,'p3krem')
            if q%2==0: g.b(x,y,.08,.12,.12,h,'p3scc')
        for q in range(1,4): x,y=p(-D+q*D/2,s*(S-.05)); g.b(x,y,2.5-1.35*(1-((q*D/2-D)/D)**2)-.75,.5,.2,.75,('czer','pturkus','zloto')[q-1])   # chorągiewki modlitewne
def wejscie(g,x,y):                                      # brama: dwa totemy i belka z czaszką
    totem(g,x-4.2,y+2.6,3,False,.9); totem(g,x+4.2,y+2.6,3,False,.9); g.obj(); g.b(x,y+2.6,5.3,10.4,.8,.8,'p3drewc'); g.b(x,y+2.5,5.1,4.4,.5,1.4,'p3drew'); g.b(x,y+2.2,5.4,3.6,.1,.8,'p3krem'); [g.b(x-1.35+q*.45,y+2.12,5.6,.24,.08,.4,'tusz') for q in range(7)]
    g.obj(); g.b(x,y+2.2,6.6,1.1,.8,.9,'pkosc'); [g.b(x+s*.3,y+1.78,7.,.25,.08,.25,'tusz') for s in(-1,1)]; [g.b(x+s*1.,y+2.2,7.1,1.1,.3,.3,'papier') for s in(-1,1)]; [g.b(x+s*1.5,y+2.2,7.3,.3,.3,.8,'papier') for s in(-1,1)]
def drobne(g):
    p=sr
    def st(f,i,j,r,*a): x,y=p(i,j); f(g,x,y,*a); g.zajmij(x,y,r)
    przepasc(g); most(g,12,9,14,8); most(g,17,12,18,10); most(g,25,18,27,17); iglica(g,35.4,56)
    # miasteczko widmo: ulica z fasadami przy dalszej ścianie
    st(fasada,3.4,15.6,0,7,'p3drewj','czer'); fasada(g,*p(8.5,15.6),5.6,'p3kopj','pturkus')
    st(wieza,2.7,20.7,2.8); st(tablica,5.7,17.4,1.8); st(kolo,9.2,20.9,1.4,30); st(beczka,6.4,15.9,.9); st(beczka,6.75,16.3,.9,.8,'p3skalac'); st(beczka,4.3,22,.9) if g.odScian(*p(4.3,22),1) else None
    st(dylizans,3.2,22,3,14) if 0 else None
    # skalne grzyby
    for i,j,h,k in((3.1,9.4,6.4,1.1),(7.6,10.3,5.,.9),(2.6,13.4,4.6,.85),(7.2,13.6,5.8,1.),(5.2,10.4,3.8,.7)):
        x,y=p(i,j)
        if g.wolne(x,y,1.5): grzybek(g,x,y,h,k); g.zajmij(x,y,2)
    # krąg totemów
    st(totem,4.3,2.4,1.8,4,True); st(totem,8.8,3.2,1.6,3,False); st(totem,3.2,5.4,1.6,3,False); st(ognisko,6.4,4.2,2.)
    st(luneta,11.3,11.3,1.2); st(tablica,20.4,20.,1.6) if g.odScian(*p(20.4,20.),1) else None
    luk(g,*p(19.,2.25),0); g.zajmij(*p(17.6,2.25),2.6); g.zajmij(*p(20.4,2.25),2.6); st(totem,24.2,4.4,1.5,4,True,.9) if g.odScian(*p(24.2,4.4),1) else totem(g,*p(24.6,4.1),4,True,.9); totem(g,*p(26.4,7.3),4,True,.9)
    # obóz bandytów
    st(dylizans,18.6,15.7,3.2,-18); st(namiot,13.5,17.3,2.8) if 0 else None; st(namiot,16.6,14.1,2.6); st(namiot,19.3,17.9,2.6,'p3krem','pturkus') if g.wolne(*p(19.3,17.9),2) else None; st(ognisko,15.4,19.6,2.2); st(tablica,14.7,13.4,1.7)
    for i,j in((19.6,18.6),(12.2,19.4),(19.9,16.8)):
        if g.wolne(*p(i,j),.8): st(beczka,i,j,1)
    st(slonce,11.8,25.,1.8); st(tablica,14.6,23.4,1.6); st(kolo,17.6,27.4,1.4,-20) if g.odScian(*p(17.4,27.2),1) else None
    # kopalnia
    tory(g,*p(35.4,15),*p(27.6,15)); stempel(g,*p(35.75,15),90,4.2); st(szyb,30.6,13.6,3.4) if g.odScian(*p(30.6,13.6),2) else szyb(g,*p(30.6,13.4)); szopa(g,*p(34.6,12.4)) if 0 else None
    st(wagonik,32.6,19.,1.8,20); st(ruda,34.5,16.6,1.6,'zloto'); st(ruda,28.7,14.2,1.6,'p3ruda'); st(tnt,34.,14.1,1.1); st(tnt,34.5,14.3,1.,.8); st(lampka,31.8,17.8,1); st(lampka,33.9,17.1,1)
    st(dylizans,37.,15.6,0,70) if 0 else None; st(kolo,36.3,18.2,1.3,15); st(tnt,37.3,15.9,1.)
    # żelazne pióra przy wejściach na arenę
    for i,j,r,h in((29.4,12.3,14,3.6),(33.6,11.3,-20,3.2),(30.4,10.9,-8,2.8),(34.3,12.,24,2.6),(28.4,8.6,10,3.4),(36.2,4.2,-16,3.6),(35.6,8.6,22,2.6),(28.6,4.3,-12,2.8),(24.4,6.4,14,2.6)):
        x,y=p(i,j)
        if g.wolne(x,y,.7): pioro(g,x,y,r,h); g.zajmij(x,y,1.2)
    for i,j,r in((29.6,7.6,24),(34.6,3.4,-30),(33.8,7.9,62)):
        x,y=p(i,j); g.obj(.3)
        with g.at(x,y,0,r):
            for q in(-1,0,1): g.b(0,q*.8,0,5.4-abs(q),.34,.05,'p3skalac'); g.b(2.9-abs(q)*.5,q*.8,0,.5,.6,.35,'p3skalaj')
    def skorupa(g,x,y): g.obj(.3); k=g.los([.8,1.1]); g.b(x,y,0,1.3*k,1.*k,.6*k,'p3jajo'); g.b(x+.1,y,.6*k,.8*k,.7*k,.05,'p3jajoc'); g.b(x+.8*k,y-.5*k,0,.6*k,.5*k,.35*k,'papier'); g.b(x-.7*k,y-.4*k,0,.4*k,.4*k,.25*k,'p3jajo')
    g.rozrzuc(9,skorupa,1.,3,lambda x,y:g.litera(x,y) in'mgj'); g.rozrzuc(10,lambda g,x,y:(g.obj(.3),[g.b(x+q*.45,y+q*.2,0,.5,.55-abs(q)*.06,.14,'p3pioj' if q%2 else 'p3pio') for q in(-2,-1,0,1,2)]),.9,2,lambda x,y:g.litera(x,y) in'mgj')
    ob=lambda *l:(lambda x,y:g.litera(x,y) in l and tor(x,y)>3); nie=lambda *l:(lambda x,y:g.litera(x,y) not in l and g.litera(x,y) not in 'xop' and tor(x,y)>3)
    # ogród kaktusów
    g.rozrzuc(13,lambda g,x,y:kaktus(g,x,y,g.los([.9,1.1,1.35])),1.3,1.6,ob('h')); g.rozrzuc(9,lambda g,x,y:opuncja(g,x,y,g.los([.8,1.])),1.1,1.2,ob('h'))
    g.rozrzuc(11,lambda g,x,y:kaktus(g,x,y,g.los([.8,1.,1.2])),1.4,5,nie('h','m','n')); g.rozrzuc(8,lambda g,x,y:opuncja(g,x,y,.8),1.1,5,nie('h','m'))
    # podziemia: stemple przy dalszych ścianach, lampy, ruda, kryształy, tory
    for i,j,r in((30.5,24.35,0),(33.5,24.35,0),(36.4,24.35,0),(32.4,27.35,0),(34.9,27.35,0),(28.35,26.4,90),(28.35,28.6,90)): stempel(g,*p(i,j),r)
    tory(g,*p(31.3,28.55),*p(37.2,28.55)); st(wagonik,33.2,28.55,1.8,0,'p3ruda')
    for i,j in((29,27.2),(34.4,25.),(36.6,27.4),(32.,25.)): st(lampka,i,j,1)
    g.rozrzuc(7,lambda g,x,y:krysztal(g,x,y,g.los([.7,1.]),g.los([('p3ruda','p3rudaj'),('p3fioj','p3prad')])),1.1,1.2,lambda x,y:g.litera(x,y) in'op'); g.rozrzuc(6,lambda g,x,y:ruda(g,x,y,g.los(['zloto','p3ruda']),.7),1.1,1.4,lambda x,y:g.litera(x,y) in'op'); g.rozrzuc(5,lambda g,x,y:glaz(g,x,y,.7),1.,1.,lambda x,y:g.litera(x,y) in'op')
    # kryjówka za murem
    for i,j in((22.,27.),(20.3,28.2)): 
        if g.wolne(*p(i,j),.9): st(ruda,i,j,1.2,'zloto',.8)
    # wszędzie
    g.rozrzuc(16,lambda g,x,y:glaz(g,x,y,g.los([.6,.85,1.1])),1.4,4,nie('b')); g.rozrzuc(40,lambda g,x,y:krzaczek(g,x,y,0,g.los([.8,1.,1.2])),.9,1.6,nie()); g.rozrzuc(14,biegacz,1.,3,nie('m')); g.rozrzuc(11,lambda g,x,y:czaszka(g,x,y,g.los([-20,10,30]),g.los([.8,1.])),1.,3,nie()); g.rozrzuc(20,kosci,.8,2,nie())
    g.rozrzuc(26,lambda g,x,y:(g.obj(.3),[g.b(x+a,y+b,0,w,w*.8,w*.6,g.los(['p3skala','p3fioj','p3skalaj'])) for a,b,w in((0,0,.6),(.5,-.3,.4),(-.4,-.35,.35))]),.7,1.,nie())
    for i,j in((8.6,26.),(9.4,21.),(23.8,23.6),(10.,8.)): 
        if g.wolne(*p(i,j),.8): st(lampka,i,j,1)
def nis(f): return lambda g,x,y,h: f(g,x,y,h) if wolno(x,y,.6) else None
def niski(g,x,y,h):
    n=odl(g,x,y,2)
    if dol(x,y): return glaz(g,x,y,min(h/1.7,g.los([.8,1.,1.2])))
    q=g.R()
    if q<.5: g.obj(); w=1.5+g.R(); slup(g,x,y,w,w*.9,min(h,g.los([1.2,2.,2.])))
    elif q<.78: glaz(g,x,y,min(h/1.7,g.los([.7,.9,1.1])))
    elif q<.9: krzaczek(g,x,y,0,1.)
    elif h>1.6 and q<.96: opuncja(g,x,y,.6)
    else: glaz(g,x,y,.6)
# ---------- atlas do losowych map (poziomy 1 i 2) ----------
# płaskowyż słonia kolejarza
def torS(g,x,y,rot=0,n=4):                              # kawałek torów, trochę pogięty
    with g.at(x,y,0,rot):
        g.obj(.3)
        for i in range(n): g.b((i-(n-1)/2)*1.15,g.R()*.2,0,.45,2.8,.12,'p3drewc' if i%3 else 'p3drew')
        for s in(-.85,.85): g.b(0,s,.12,n*1.15,.18,.14,'stalj')
def koziol(g,x,y,rot=0):                                # kozioł oporowy na końcu torów
    with g.at(x,y,0,rot):
        g.obj(); g.b(0,0,0,.6,3.2,.3,'p3drewc')
        for s in(-1,1): g.b(0,s,.3,.5,.45,1.9,'p3drew'); g.b(-.7,s,.3,.5,.45,1.,'p3drewc')
        g.b(.1,0,1.7,.7,3.6,.8,'papier')
        for q in(-1,0,1): g.b(.14,q*1.2,1.72,.72,.55,.76,'czer')
        for s in(-1,1): g.b(.1,s*1.5,2.5,.5,.5,.4,'zloto')
def semafor(g,x,y,k=1,rot=0):                           # semafor: ramię w górę albo w dół i lampa
    with g.at(x,y,0,rot):
        g.obj(); g.b(0,0,0,1.3,1.3,.5,'p3kop'); g.b(0,0,.5,.42,.42,6.6,'p3krem')
        for z in(1.6,3.6): g.b(0,0,z,.46,.46,.7,'czer')
        g.b(0,-.1,7.1,.9,.8,.8,'p3kopc'); g.b(0,-.5,7.25,.5,.1,.5,'swiatlo','glow'); g.b(0,0,7.9,.5,.5,.3,'zloto')
        for i in range(4): g.b(.5+i*.62,-.1,6.1+(i*.42 if k else -i*.42),.7,.22,.6,'czer' if i!=2 else 'papier')
        for i in range(5): g.b(-.32,0,.9+i*1.1,.3,.5,.1,'stal')
def zwrotnica(g,x,y):                                   # dźwignia zwrotnicy z ciężarkiem
    g.obj(); g.b(x,y,0,1.5,.9,.35,'p3drewc'); g.b(x,y,.35,.7,.6,.5,'stal'); [g.b(x+i*.24,y,.8+i*.42,.24,.24,.5,'stalj') for i in range(4)]; g.b(x+.95,y,2.4,.5,.4,.5,'czer'); g.b(x-.4,y,.6,.7,.6,.6,'tusz')
def drezyna(g,x,y,rot=0):                               # ręczna drezyna z wahadłem
    with g.at(x,y,0,rot):
        torS(g,0,0,0,4); g.obj(); g.b(0,0,.75,3.2,2.1,.3,'p3drewj'); g.b(0,0,1.05,.5,.5,1.7,'czer'); g.b(-.7,0,2.7,1.4,.24,.24,'zloto'); g.b(.7,0,2.45,1.4,.24,.24,'zloto')
        for a in(-1.4,1.4): g.b(a,0,2.9 if a<0 else 2.3,.24,1.5,.24,'zlotoc')
        for a in(-1.,1.):
            for b in(-.95,.95): g.b(a,b,.25,.85,.2,.85,'tusz'); g.b(a,b*1.06,.5,.3,.16,.3,'stalj')
def ciuchcia(g,x,y):                                    # zardzewiała lokomotywa, która wjechała w skałę
    torS(g,x,y,0,7); g.obj()
    for i in range(3): g.b(x-2.2+i*1.9,y-1.15,.25,1.5,.3,1.5,'tusz'); g.b(x-2.2+i*1.9,y-1.28,.75,.5,.16,.5,'zloto')
    g.b(x-.1,y,1.1,7.4,2.3,.5,'czerc'); g.b(x-1.2,y,1.6,4.6,2.2,1.3,'p3kopc'); g.b(x-1.2,y,1.8,4.6,1.7,1.7,'p3kopc'); g.b(x-1.2,y,3.5,4.4,1.,.2,'p3kopj')
    for a in(-3.,-1.4,.2): g.b(x+a,y,1.65,.3,2.35,1.45,'zloto')
    g.obj(); g.b(x-3.6,y,1.7,.3,1.9,1.5,'zlotoc'); g.b(x-3.75,y,2.,.2,1.1,.9,'swiatlo','glow'); g.b(x-2.7,y,3.6,.8,.8,1.3,'p3kopc'); g.b(x-2.7,y,4.9,1.4,1.4,.6,'czer'); g.b(x-2.7,y,5.5,1.1,1.1,.3,'zloto'); g.b(x-1.,y,3.6,.9,.9,.7,'zloto')
    g.obj(); g.b(x+2.4,y,1.6,2.6,2.5,2.6,'czer'); g.b(x+2.4,y-1.28,2.7,1.5,.1,1.1,'tusz'); g.b(x+2.4,y,4.2,3.2,3.,.35,'p3kopc'); g.b(x+2.4,y,4.55,2.4,2.2,.25,'p3kop')
    for i in range(4): g.b(x-4.1-i*.2,y,.2,.4,2.4-i*.5,.9-i*.18,'czer')
def szyny(g,x,y):                                       # sterta szyn i podkładów
    g.obj(); [g.b(x,y-.9+i*.6,0,3.8,.5,.35,'p3drew' if i%2 else 'p3drewc') for i in range(4)]; [g.b(x+(i%2)*.3,y-.6+i*.55,.35,4.2,.2,.24,'stalj') for i in range(3)]; g.b(x,y,.6,3.9,.2,.24,'stal')
def bagaz(g,x,y):                                       # skrzynie i walizki, które się zsunęły
    g.obj(); g.b(x,y,0,1.8,1.6,1.4,'p3drew'); [g.b(x,y,z,1.9,1.7,.2,'p3drewc') for z in(0,1.2)]; g.b(x+1.5,y-.6,0,1.3,.8,1.,'pindygo'); g.b(x+1.5,y-.6,.9,.5,.2,.3,'zloto'); g.b(x+.2,y+.1,1.4,1.3,1.,.8,'czerc'); g.b(x+.2,y-.42,1.6,.3,.1,.3,'zloto')
# wąwóz echa kojota
def malunek(g,x,y):                                     # skała z namalowanym tunelem i drogą w środku
    g.obj(); slup(g,x,y+.6,6.6,2.8,5.4,zw=.02); g.b(x,y+.6,5.4,3.8,1.8,.5,'p3skalaj'); g.obj()
    for i,(w,h) in enumerate(((4.4,2.6),(3.9,3.3),(3.,3.9),(1.8,4.2))): g.b(x,y-.98-i*.02,0,w,.14,h,'papier')
    for i,(w,h) in enumerate(((3.8,2.4),(3.3,3.),(2.5,3.5),(1.4,3.8))): g.b(x,y-1.1-i*.02,0,w,.14,h,'tusz')
    for i,(w,h) in enumerate(((2.8,.4),(1.9,.8),(1.1,1.2),(.5,1.6))): g.b(x,y-1.24-i*.02,0,w,.1,h,'p3kopj')
    for i in range(3): g.b(x,y-1.36,.1+i*.5,.26-i*.05,.08,.28,'zloto')
    g.b(x+2.9,y-1.5,0,.8,.8,.7,'stal'); g.b(x+2.9,y-1.5,.7,.6,.6,.08,'papier'); g.b(x+3.2,y-1.4,.6,.12,.12,.9,'p3drew')       # wiadro z farbą
def acme(g,x,y,k=1.,c='czer'):                          # skrzynia ACME
    g.obj(); g.b(x,y,0,2.*k,2.*k,1.7*k,'p3drewj'); [g.b(x,y,z*k,2.12*k,2.12*k,.24*k,'p3drew') for z in(0,1.5)]; g.b(x,y-1.04*k,.5*k,1.7*k,.1,.7*k,'papier'); [g.b(x+(q-1.5)*.4*k,y-1.1*k,.62*k,.26*k,.08,.46*k,c) for q in range(4)]; g.b(x,y,1.74*k,1.3*k,.3*k,.1,c)
def kowadlo(g,x,y):                                     # kowadło, które już spadło, i tarcza pod nim
    g.obj(.3); [g.b(x,y,i*.03,w,w*.76,.05,c) or g.b(x,y,i*.03,w*.76,w,.05,c) for i,(w,c) in enumerate(((3.6,'czer'),(2.7,'papier'),(1.8,'czer')))]
    g.obj(); g.b(x+.4,y+.2,.1,1.2,.9,.4,'p3kopc'); g.b(x+.4,y+.2,.5,.7,.6,.5,'p3kop'); g.b(x+.4,y+.2,1.,1.9,.9,.6,'p3kopc'); g.b(x-.8,y+.2,1.15,.7,.5,.4,'p3kop'); g.b(x+.4,y-.28,1.1,.8,.08,.4,'papier')
def gramofon(g,x,y,rot=0):                              # wielka tuba na skrzyni: tu się słucha echa
    with g.at(x,y,0,rot):
        g.obj(); g.b(0,0,0,2.2,2.,1.4,'p3drewc'); g.b(0,0,1.4,2.4,2.2,.24,'p3drewj'); g.b(0,0,1.64,1.5,1.5,.14,'tusz'); g.b(0,0,1.76,.4,.4,.1,'czer'); g.b(1.2,0,.6,.5,.2,.2,'zloto')
        g.obj(); g.b(.5,.6,1.7,.3,.3,1.4,'zlotoc')
        for i,w in enumerate((.6,.9,1.4,2.1,2.9)): g.b(.5,.5-i*.42,3.+i*.16,w,.46,w,'zloto' if i%2 else 'zlotoc')
        g.b(.5,-1.42,3.9,1.7,.1,1.7,'p3kopc')
def banjo(g,x,y):                                       # pieniek, banjo i kubek
    g.obj(); g.b(x,y,0,1.7,1.4,.9,'p3drew'); g.b(x,y,0,1.4,1.7,.9,'p3drew'); g.b(x,y,.9,1.2,1.2,.08,'p3drewj'); g.obj()
    with g.at(x+1.3,y-.4,0,20): g.b(0,0,0,1.7,.4,1.2,'p3krem'); g.b(0,0,.2,1.3,.42,1.6-.6,'p3krem'); g.b(0,-.05,-.02,1.1,.5,1.3,'papier'); g.b(0,.05,1.2,.3,.3,2.2,'p3drewc'); g.b(0,.05,3.4,.6,.36,.6,'czer')
    g.b(x-.3,y-.2,.98,.5,.5,.6,'stal')
def strzalki(g,x,y):                                    # drogowskaz w trzy strony, każda mówi co innego
    g.obj(); g.b(x,y,0,.4,.4,5.,'p3drewc')
    for z,a,c in((4.,1,'p3krem'),(3.,-1,'p3afisz'),(2.,1,'p3drewj')): g.b(x+a*.8,y-.25,z,2.4,.2,.75,c); g.b(x+a*2.1,y-.25,z+.16,.4,.2,.43,c); [g.b(x+a*.8+(q-1.5)*.5,y-.37,z+.22,.3,.06,.3,'tusz') for q in range(4)]
def kakt(g,x,y):                                        # kaktus w kowbojskim kapeluszu
    kaktus(g,x,y,1.25); g.obj(); g.b(x,y,4.1,2.3,1.7,.22,'p3drew'); g.b(x,y,4.3,1.3,1.1,.9,'p3drew'); g.b(x,y,4.32,1.4,1.2,.25,'czer')
def plot(g,x,y):                                        # połamany płot
    g.obj()
    for i in range(4): g.b(x-2.1+i*1.4,y+(i%2)*.12,0,.4,.4,(1.9,1.5,2.1,1.1)[i],'p3drew')
    for z in(.6,1.3): g.b(x-.4,y-.1,z,4.4 if z<1 else 3.,.18,.26,'p3drewj')
def skalaA(g,x,y,h,w=4.4):                              # jedna skała do ściany wąwozu
    u,v=w*(.92+g.R()*.16),w*(.88+g.R()*.16); g.obj(); slup(g,x,y,u,v,h,zw=.016); k=1-.016*h
    g.b(x+(g.R()-.5)*.6,y+(g.R()-.5)*.6,h,u*k*.55,v*k*.55,.35+g.R()*.5,g.los(['p3skalaj','p3skala','p3piasj']))
    if g.R()<.5: a=g.los([-1,1]); g.b(x+a*u*.4,y-v*.48,0,1.4,1.,.9+g.R()*1.2,'p3skala')
def polka(g,x,y,h):                                     # niska skałka z krzakiem
    g.obj(); slup(g,x,y,2.7,2.4,h); g.b(x+.2,y,h,1.4,1.2,.3,'p3skalaj')
def kamyki(g,x,y): g.obj(.3); [g.b(x+a,y+b,0,w,w*.8,w*.6,g.los(['p3skala','p3fioj','p3skalaj'])) for a,b,w in((0,0,.6),(.5,-.3,.4),(-.4,-.35,.35))]
def kepka(g,x,y):                                       # sucha trawa
    g.obj(.3); c=g.los(['p3drewj','p3kakj','p3scc']); [g.b(x+math.cos(i*1.3)*.3,y+math.sin(i*1.3)*.3,0,.12,.12,.4+g.R()*.5,c) for i in range(6)]
# farby ziemi w losowych mapach; druga lista = te, które leżą na ścieżkach i placach; potem barwa spoin, trawek i świateł
ZIE=('p3pias p3piasc p3piasj p3sc p3scc p3skala p3skalaj p3fuga p3fio p3fioj p3krem p3kop p3kopj zloto czer','p3sc p3scc p3skala p3skalaj p3fuga p3fio p3fioj p3krem p3kop p3kopj zloto czer','p3fuga','p3drewj',['swiatlo','latarnia'],'p3dol p3mgla')
def rdzen(f,r):                                         # rzecz ze ściany krainy zatrzymuje tylko środkiem, żeby nie zatykała wąskich przejść
    import swiat
    def d(g,x,y):
        n=len(swiat.KL); f(g,x,y); q=[(max(-r,min(k[0],k[3])),max(-r,min(k[1],k[4])),k[2],min(r,max(k[0],k[3])),min(r,max(k[1],k[4])),*k[5:]) for k in swiat.KL[n:]]
        swiat.KL[n:]=[k if k[0]<k[3] and k[1]<k[4] else (0,0,5,.1,.1,5.1,*k[6:]) for k in q]
    return d
def atlas(rz0):
    rz=lambda n,*fs,**k:rz0(n,*[rdzen(f,1.25 if n=='drzewo' else .7) if n in('drzewo','niski') else f for f in fs],**k)
    A=lambda f,*a,**k:lambda g,x,y:f(g,x,y,*a,**k)
    rz('drzewo',*[A(skalaA,h,w) for h,w in((3.8,4.6),(5.4,4.6),(5.4,4.2),(7.8,4.6),(7.8,4.2),(9.8,4.4))],lambda g,x,y:(g.obj(),iglak(g,x,y,8.6))); rz('niski',A(polka,1.2),A(polka,2.),A(glaz,1.),A(glaz,1.3),A(krzaczek,0,1.3),A(opuncja,.9))
    rz('skala',A(skalaA,5.4,4.),A(skalaA,7.8,4.)); rz('grzybek',A(grzybek,5.4,.9),A(grzybek,4.4,.8)); rz('kaktus',A(kaktus,1.),A(kaktus,1.3)); rz('kakt',kakt); rz('opuncja',A(opuncja,1.)); rz('glaz',A(glaz,1.),A(glaz,1.4))
    rz('krzaczek',A(krzaczek,0,1.),A(krzaczek,0,1.2)); rz('biegacz',biegacz); rz('kosci',kosci); rz('czaszka',A(czaszka,0,1.),A(czaszka,20,.9)); rz('kamyki',*[kamyki]*4); rz('kepka',*[kepka]*4)
    rz('tablica',tablica); rz('beczka',A(beczka,1.),A(beczka,.9,'p3skalac')); rz('wieza',wieza); rz('kolo',A(kolo,0),A(kolo,20)); rz('ognisko',ognisko); rz('totem',A(totem,3,False,.9),A(totem,4,True,.9)); rz('tnt',A(tnt,1.)); rz('ruda',A(ruda,'zloto',1.),A(ruda,'p3ruda',1.)); rz('krysztal',A(krysztal,1.)); rz('lampka',lampka)
    # kolej
    rz('torS',A(torS,0),A(torS,90)); rz('koziol',A(koziol,0),A(koziol,90)); rz('semafor',A(semafor,1),A(semafor,0,90)); rz('zwrotnica',zwrotnica); rz('drezyna',A(drezyna,0),A(drezyna,90)); rz('ciuchcia',ciuchcia); rz('szyny',szyny); rz('bagaz',bagaz); rz('wagonik',A(wagonik,0),A(wagonik,90,'p3ruda')); rz('szyb',szyb); rz('szopa',szopa); rz('stempel',A(stempel,0))
    # wąwóz
    rz('malunek',malunek); rz('acme',A(acme,1.),A(acme,.85,'pindygo')); rz('kowadlo',kowadlo); rz('gramofon',A(gramofon,0),A(gramofon,-20)); rz('banjo',banjo); rz('strzalki',strzalki); rz('plot',plot); rz('dylizans',A(dylizans,-18)); rz('namiot',A(namiot),A(namiot,'p3krem','pturkus')); rz('fasada',A(fasada,6.,'p3drewj','czer'),A(fasada,5.6,'p3kopj','pturkus')); rz('luk',luk); rz('slonce',slonce)
BIOM=dict(ziemia=ziemia,spod=spod,drobne=drobne,wejscie=wejscie,brzegwody=brzeg,woda=['p3dol'],fuga='p3fuga',kreska='p3fuga',rozstaw=3.5,prog=3.3,drzewa=[(1,skaly)],niskie=[(1,nis(niski))])
WIDOK=(20,16)
ZIARNO=33
if __name__=='__main__':
    ok=U.sprawdz(); print({z:len(U.gdzie(z)) for z in KTO},'potworów',sum(KTO[z]*len(U.gdzie(z)) for z in KTO)); print({l:sum(r.count(l) for r in U.p) for l in 'abcdefghijklmnopstx'})
    if ok: U.zapisz(KLIENT+'/UkladPus3.luau')
