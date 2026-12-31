# Średniowiecze 4: DRAGON'S CRAG. Skalne przełęcze pod gniazdem smoka: spalone wieże, balisty, porzucone obozy rycerzy, wielkie kości, sterty złota i para, która bucha z ziemi.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
sin,cos,pi=math.sin,math.cos,math.pi
def rad(a): return math.radians(a)
def okr(g,x,y,z,w,h,c,kind='plain'): g.b(x,y,z,w,w*.52,h-.02,c,kind); g.b(x,y,z,w*.52,w,h-.01,c,kind); g.b(x,y,z,w*.8,w*.8,h,c,kind)
def tarcza(g,x,y,z,r,gr,c,kind='plain'):  # krąg stojący przodem do -y
    for a,b in((2,1),(1,2),(1.6,1.6)): g.b(x,y,z-b*r/2,a*r,gr,b*r,c,kind)
def ogien(g,x,y,z,k=1.): g.b(x,y,z,.5*k,.5*k,.34*k,'s4law','glow'); g.b(x,y,z+.14*k,.32*k,.32*k,.6*k,'s4lawj','glow'); g.b(x+.05*k,y,z+.7*k,.16*k,.16*k,.26*k,'s4lawj','glow')
def kopcaj(g,x,y,k=1.,c=('s4wegc','s4weg')): g.b(x,y,0,2.4*k,1.5*k,.16,c[0]); g.b(x+.2*k,y-.1*k,0,1.5*k,2.3*k,.14,c[0]); g.b(x,y,.14,1.3*k,1.1*k,.12,c[1])

# ---------- skały ----------
SK=('s4ska','s4skac','s4ska','s4skaj')
def turnia(g,x,y,h=7.,co=0):              # skalna iglica z warstw; co: 1 = nora z oczami, 2 = gniazdo na czubku, 3 = szczelina z żarem, 4 = kosodrzewina
    g.obj(); n=max(5,int(h/1.15)); q=h/n
    for i in range(n):
        e=i/n; w=3.3*(1-e*.72)+(.24 if i%2 else 0); a,b=((i*37)%7-3)*.07,((i*23)%5-2)*.08
        g.b(x+a,y+b,i*q,w,w*.86,q+.03,SK[(i*3+int(h))%4]); g.b(x+a+w*.16,y+b-w*.12,i*q+q*.72,w*.72,w*.66,q*.32,'s4skaj' if i%2 else 's4ska')
        if i%3==1: g.b(x+a+w*.5,y+b-.1,i*q+.1,.5,.8,q*.7,'s4skac'); g.b(x+a-.3,y+b-w*.44,i*q+.1,.9,.4,q*.6,'s4skac')
    g.b(x+1.5,y-1.,0,1.2,1.1,h*.22,'s4skac'); g.b(x+1.5,y-1.,h*.22,.8,.7,.14,'s4skaj'); g.b(x-1.4,y-.9,0,1.1,1.,h*.14,'s4ska')
    if co==1: g.b(x-.2,y-1.52,.4,1.3,.3,1.4,'tusz'); g.b(x-.2,y-1.56,1.7,.9,.3,.3,'tusz'); [g.b(x-.2+s*.26,y-1.72,1.1,.2,.06,.26,'s4lawj','glow') for s in(-1,1)]
    if co==2:
        z=n*q; okr(g,x,y,z-.1,2.5,.4,'s4zwe'); okr(g,x,y,z+.2,2.9,.36,'s4zwej'); [g.b(x+cos(a*.9)*1.3,y+sin(a*.9)*1.3,z+.3,.9,.14,.14,'s4zwe') for a in range(7)]; [g.b(x+a,y+b,z+.4,.6,.6,.8,c) for a,b,c in((-.4,-.2,'s4kos'),(.4,.1,'s4smoj'),(0,.5,'s4kos'))]
    if co==3:
        for i in range(5): g.b(x+1.32-i*.22,y-.7+(i%2)*.4,.5+i*h*.12,.16,.3,h*.13,'s4law','glow'); g.b(x-.5+(i%2)*.4,y-1.36+i*.2,.5+i*h*.12,.3,.16,h*.13,'s4lawj' if i%2 else 's4law','glow')
        g.swiatlo(x,y-1.,3.6,'s4law')
    if co==4:
        for a,b,z in((.9,-.9,h*.36),(-.8,-.7,h*.52),(.3,-.3,h*.8)): g.b(x+a,y+b,z,1.3,1.,.5,'s4trawc'); g.b(x+a,y+b,z+.42,.8,.7,.4,'s4traw')
def bazalt(g,x,y,h=5.,k=1.):              # sześcienne słupy bazaltu jak organy
    g.obj()
    for i,(a,b,q) in enumerate(((0,.8,1.),(-.95,.5,.84),(.95,.55,.9),(-.5,-.3,.66),(.5,-.25,.74),(-1.4,-.6,.4),(1.4,-.5,.5),(0,-1.1,.32),(.9,-1.2,.2))):
        H=h*q; g.b(x+a*k,y+b*k,0,.98*k,.8*k,H,('s4skac','s4weg','s4ska')[i%3]); g.b(x+a*k,y+b*k,0,.7*k,.98*k,H-.02,('s4skac','s4weg','s4ska')[i%3]); g.b(x+a*k,y+b*k,H,.8*k,.7*k,.12,'s4skaj')
def zwegl(g,x,y,h=6.,s=0):                # zwęglone drzewo, na gałęzi siedzi kruk albo wisi but
    g.obj(); kopcaj(g,x,y,1.); g.b(x,y,0,1.1,1.1,.6,'s4zwe'); g.b(x+.06,y,.5,.76,.76,h*.5,'s4zwe'); g.b(x-.06,y+.04,h*.48,.6,.6,h*.36,'s4zwej'); g.b(x+.1,y,h*.8,.36,.36,h*.2,'s4zwe'); g.b(x+.36,y-.36,1.2,.12,.12,h*.24,'s4law','glow')
    for i,(a,z,d) in enumerate(((20+s*50,.5,1.7),(150+s*40,.62,1.5),(265+s*30,.74,1.2),(80,.86,.9))):
        dx,dy=cos(rad(a)),sin(rad(a)); g.b(x+dx*d*.4,y+dy*d*.4,h*z,abs(dx)*d*.8+.26,abs(dy)*d*.8+.26,.28,'s4zwe'); g.b(x+dx*d*.86,y+dy*d*.86,h*z+.2,.24,.24,.7,'s4zwej'); g.b(x+dx*d*.7,y+dy*d*.7,h*z+.24,.18,.18,.5,'s4zwe')
    if s==1: a=rad(70); X,Y=x+cos(a)*1.4,y+sin(a)*1.4; X,Y=x+1.,y-.9; g.b(X,Y,h*.5,.5,.8,.5,'tusz'); g.b(X+.05,Y-.4,h*.5+.36,.42,.42,.4,'tusz'); g.b(X+.05,Y-.72,h*.5+.46,.16,.3,.14,'s4szy'); g.b(X-.02,Y-.62,h*.5+.6,.08,.05,.1,'papier')
    if s==2: g.b(x-.9,y-.7,h*.42,.06,.06,.9,'papier'); g.b(x-.9,y-.7,h*.42-.6,.4,.4,.7,'srher'); g.b(x-.9,y-.95,h*.42-.6,.42,.7,.3,'srher')
def glaz(g,x,y,k=1.,m=0):
    g.obj(); g.b(x,y,0,1.8*k,1.4*k,.8*k,'s4skac'); g.b(x+.1*k,y+.05*k,.7*k,1.3*k,1.1*k,.5*k,'s4ska'); g.b(x+.1*k,y+.1*k,1.16*k,.9*k,.8*k,.16*k,'s4skaj'); g.b(x-1.*k,y-.4*k,0,.8*k,.8*k,.5*k,'s4ska'); g.b(x-1.*k,y-.4*k,.5*k,.5*k,.5*k,.1,'s4skaj')
    if m==1: g.b(x+.1*k,y+.05*k,1.28*k,.8*k,.7*k,.1,'s4mch'); g.b(x+.4*k,y-.7*k,.5*k,.6*k,.1,.4*k,'s4mch')
def ciern(g,x,y,k=1.,c='s4zwe'):          # suchy ciernisty krzak
    g.obj()
    for i in range(7):
        a=i*51; dx,dy=cos(rad(a)),sin(rad(a)); g.b(x+dx*.4*k,y+dy*.4*k,0,.2*k,.2*k,.9*k,c); g.b(x+dx*.75*k,y+dy*.75*k,.6*k+(i%3)*.14,.7*k*abs(dx)+.18,.7*k*abs(dy)+.18,.18*k,'s4zwej'); g.b(x+dx*.95*k,y+dy*.95*k,.7*k+(i%3)*.2,.14*k,.14*k,.5*k,c)
    g.b(x,y,.2,.6*k,.6*k,.8*k,c)
def zywo(g,x,y,k=1.):                     # kępa górskiej trawy z kwiatkami
    g.obj(); okr(g,x,y,0,2.*k,.6*k,'s4trawc'); okr(g,x,y,.56*k,1.4*k,.44*k,'s4traw'); [g.b(x+a*k,y+b*k,.8*k,.24,.24,.24,'papier') for a,b in((.4,-.4),(-.4,-.2),(.1,.3))]

# ---------- spalone wieże i obóz ----------
def kamienie(g,w,d,z,h,s=0):              # mur z ciosów: tło i jaśniejsze kamienie na obu widocznych ścianach
    g.b(0,0,z,w,d,h,'s4ska'); n=int(h/.7)
    for j in range(n):
        for i in range(int(w/1.1)):
            if (i*3+j*5+s)%4: g.b(-w/2+.62+i*1.1+(.3 if j%2 else 0)*(1 if i<int(w/1.1)-1 else 0),-d/2-.03,z+.08+j*.7,.92,.08,.56,('s4skaj','s4skac','s4ska')[(i+j*2+s)%3])
        for i in range(int(d/1.1)):
            if (i*5+j*3+s)%4: g.b(w/2+.03,-d/2+.62+i*1.1+(.3 if j%2 else 0)*(1 if i<int(d/1.1)-1 else 0),z+.08+j*.7,.08,.92,.56,('s4skac','s4skag','s4skac')[(i*2+j+s)%3])
def wieza(g,x,y,h=9.,k=0):                # spalona wieża strażnicza: ułamany czubek, osmalone okna, resztka chorągwi
    g.obj(); kopcaj(g,x,y,2.3)
    with g.at(x,y,0,0):
        g.b(0,0,0,5.2,5.2,.7,'s4skac'); kamienie(g,4.4,4.4,.7,h*.62,k); z=.7+h*.62; g.b(0,0,z,4.7,4.7,.3,'s4skac'); z+=.3
        kamienie(g,4.2,4.2,z,h*.18,k+1); z+=h*.18
        # ułamana korona, każdy róg innej wysokości
        for a,b,q in((-1.6,1.6,h*.26),(-.4,1.7,h*.2),(.8,1.7,h*.12),(1.7,1.6,h*.22),(-1.7,.4,h*.17),(1.7,.3,h*.08),(-1.7,-.8,h*.07),(-1.6,-1.7,h*.12),(1.7,-1.7,.4)): g.b(a,b,z,1.1,1.1,q,'s4ska'); g.b(a,b,z+q,1.12,1.12,.12,'s4skaj')
        g.b(0,0,z-.2,3.2,3.2,.24,'s4sad')
        for i in range(4): g.b(-1.2+i*.9,.4-i*.3,z,.22,.22,1.+(i*7%4)*.3,'s4zwe')
        # drzwi, okna z sadzą nad nimi i żar w środku
        g.b(0,-2.24,.7,1.7,.14,2.3,'s4sad'); g.b(0,-2.26,2.9,1.1,.14,.5,'s4sad'); [g.b(q*1.,-2.3,.7,.3,.2,2.4,'s4skaj') for q in(-1,1)]; g.b(.5,-2.5,.7,.6,.1,1.6,'s4zwe')
        for a,zz in((-1.1,h*.52),(1.1,h*.44)): g.b(a,-2.26,zz,.7,.12,1.3,'s4law' if a<0 else 's4sad','glow' if a<0 else 'plain'); g.b(a,-2.28,zz+1.3,.9,.1,1.2,'s4sad'); g.b(a,-2.3,zz-.16,1.,.2,.16,'s4skaj')
        g.b(2.26,-.2,h*.4,.12,.7,1.4,'s4law','glow'); g.b(2.28,-.2,h*.4+1.4,.1,.9,1.3,'s4sad')
        if k%2==0:                        # przypalona chorągiew
            g.b(1.2,-2.34,h*.62,2.,.1,.2,'srdre'); [g.b(.5+i*.36,-2.4,h*.62-1.1-(i*5%4)*.3,.36,.08,1.1+(i*5%4)*.3,'srgra' if i%2 else 'srgraj') for i in range(5)]; [g.b(.5+i*.36,-2.42,h*.62-1.2-(i*5%4)*.3,.36,.06,.2,'s4sad') for i in range(5)]
    for i,(a,b,q) in enumerate(((3.2,-1.8,1.),(2.6,-3.,.7),(-3.1,-2.2,.8))): g.b(x+a,y+b,0,1.1*q,.9*q,.7*q,('s4ska','s4skac','s4skaj')[i])
    ogien(g,x-2.6,y-2.9,0,1.2); g.swiatlo(x-1,y-2.6,5.,'s4law')
def wiezaM(g,x,y,h=6.,k=0):               # wąska baszta przy ścianie
    g.obj()
    with g.at(x,y,0,0):
        g.b(0,0,0,3.,3.,.4,'s4skac'); kamienie(g,2.6,2.6,.4,h-1.6,k); z=h-1.2; g.b(0,0,z,3.,3.,.24,'s4skac'); [g.b(a,b,z+.24,.8,.8,.5+((i*3+k)%4)*.26,'s4skaj' if i%2 else 's4ska') for i,(a,b) in enumerate(((-1.,1.),(1.,1.),(-1.,-1.),(1.,-1.)))]
        g.b(0,-1.34,1.8,.5,.1,1.2,'s4sad'); g.b(0,-1.36,3.,.8,.08,.8,'s4sad'); g.b(1.34,0,2.2,.1,.5,1.2,'s4sad')
def mur(g,x,y,rot=0,dl=4.,h=2.):          # kawałek zburzonego muru
    g.obj()
    with g.at(x,y,0,rot):
        n=int(dl); 
        for i in range(n): q=h*(1,.72,.9,.5,.8)[i%5]; g.b(-dl/2+.5+i,0,0,1.02,1.1,q,'s4ska' if i%2 else 's4skac'); g.b(-dl/2+.5+i,0,q,.96,1.04,.12,'s4skaj'); g.b(-dl/2+.5+i,-.58,q*.3,.7,.08,.44,'s4skaj'); g.b(-dl/2+.5+i,-.58,q*.68,.5,.08,.3,'s4skac')
        g.b(dl/2+.5,-.7,0,.7,.6,.5,'s4skac'); g.b(-dl/2-.3,-.8,0,.5,.6,.4,'s4ska')
def balista(g,x,y,rot=0,zl=False):        # wielka kusza na kołach; zl = połamana
    g.obj()
    with g.at(x,y,0,rot):
        for a in(-1.1,1.1):
            for b in(-1.2,1.3): 
                with g.at(a*1.18,b,.75,90): tarcza(g,0,0,0,.75,.3,'srdrec'); tarcza(g,0,-.04,0,.5,.36,'srdrej'); g.b(0,-.2,-.16,.3,.1,.32,'srzel')
        g.b(0,0,.7,2.,3.6,.36,'srdre'); g.b(0,0,1.02,1.2,1.2,.9,'srdrec'); g.b(0,-.4,1.8,.7,5.,.4,'srdre'); g.b(0,-.4,2.18,.3,4.8,.12,'srdrec'); g.b(0,1.9,1.7,1.7,.3,.3,'srzel'); [g.b(q*.9,1.9,1.5,.2,.2,.8,'srdrej') for q in(-1,1)]
        if not zl:
            for q in(-1,1):
                for i in range(4): g.b(q*(.5+i*.62),-2.3+i*i*.16,1.84,.7,.34-.03*i,.34,'srdrej' if i%2 else 'srdre'); g.b(q*2.6,-.9,1.86,.2,.5,.3,'srzel')
                for i in range(5): g.b(q*(2.5-i*.5),-.7+i*.42,1.98,.56,.1,.08,'s4kos')
            g.b(0,-1.2,2.26,.22,3.8,.22,'srdrej'); g.b(0,-3.2,2.2,.5,.5,.34,'srzel'); g.b(0,-3.6,2.26,.24,.5,.22,'srzelj'); [g.b(q*.2,.5,2.3,.1,.7,.26,'srher') for q in(-1,1)]
        else:
            for i in range(4): g.b(.5+i*.62,-2.3+i*i*.16,1.84,.7,.34,.34,'srdre'); 
            g.b(-1.2,-2.2,.9,1.2,.3,.3,'srdre'); g.b(-2.,-2.6,0,.3,1.6,.3,'srdrej'); g.b(.3,-1.4,2.2,.9,1.4,.1,'s4sad')
def katapulta(g,x,y,rot=0):
    g.obj()
    with g.at(x,y,0,rot):
        for a in(-1.3,1.3): g.b(a,0,.5,.4,4.6,.4,'srdre'); g.b(a,-.2,.9,.36,.36,2.8,'srdrec'); g.b(a,-1.1,.9,.3,.3,2.,'srdre'); [ (g.b(a*1.2,b,0,.36,1.2,1.2,'srdrec'),g.b(a*1.28,b,.3,.3,.6,.6,'srdrej')) for b in(-1.6,1.6)]
        g.b(0,-.2,3.4,3.2,.5,.4,'srdrec'); g.b(0,1.9,.8,2.8,.4,.4,'srdre')
        for i in range(8): g.b(0,2.3-i*.42,1.1+i*.44,.42,.5,.4,'srdrej' if i%2 else 'srdre')
        okr(g,0,2.9,.8,1.5,.5,'srdre'); g.b(0,2.9,1.2,1.,1.,.9,'s4skac'); g.b(0,2.9,1.9,.7,.7,.4,'s4ska'); g.b(0,-.6,1.4,2.2,.5,.5,'s4kosc')
def namiot(g,x,y,k=0,rot=0):              # namiot oblężniczy, jeden bok nadpalony
    a,b=(('srher','srtyn'),('srgra','srtyn'),('srzie','srtyn'))[k%3]; g.obj()
    with g.at(x,y,0,rot):
        for i in range(7): w=4.-i*.52; g.b(0,0,i*.44,w,3.8,.46,a if i%2 else b)
        g.b(0,-1.92,0,1.5,.08,1.7,'s4sad'); g.b(0,-1.92,1.6,.8,.08,.6,'s4sad'); g.b(0,-1.8,2.9,.16,.16,1.5,'srdre'); g.b(.5,-1.8,3.8,1.,.08,.5,a); g.b(1.5,.6,.9,1.,1.5,1.,'s4sad'); g.b(1.1,.8,1.8,.7,1.1,.7,'s4zwe')
        [ (g.b(q*2.4,-1.6,0,.16,.16,.5,'srdre'),g.b(q*2.4,1.5,0,.16,.16,.5,'srdre')) for q in(-1,1)]
def ognisko(g,x,y,k=0):                   # nad ogniem rożen; k=1: piecze się hełm z kiełbaskami
    g.obj(); [g.b(x+cos(i*.79)*1.,y+sin(i*.79)*1.,0,.5,.5,.36,'s4skac' if i%2 else 's4ska') for i in range(8)]; [g.b(x+a,y,0,1.3,.26,.24,'s4zwe') for a in(-.1,.1)]; g.b(x,y,.1,.26,1.3,.26,'s4zwej'); ogien(g,x,y,.3,1.7); ogien(g,x+.3,y-.2,.2,1.)
    [g.b(x+q*1.5,y,0,.18,.18,2.5,'srdre') for q in(-1,1)]; g.b(x,y,2.4,3.3,.16,.16,'srzelj')
    if k: g.b(x,y,2.,.9,.8,.9,'srzel'); g.b(x,y-.42,2.3,.7,.08,.16,'tusz'); g.b(x,y,2.9,.24,.6,.4,'srher'); [g.b(x+q,y,2.2,.24,.24,.6,'srherc') for q in(-1.,1.)]
    else: okr(g,x,y,1.3,1.3,.9,'srzelc'); okr(g,x,y,2.16,1.1,.08,'s4mch')
    g.swiatlo(x,y,5.,'s4law')
def tarczownik(g,x,y,k=0):                # duża tarcza oblężnicza na podpórce
    a,b=(('srgra','s4zlo'),('srher','srtyn'),('srzie','s4zlo'))[k%3]; g.obj(); g.b(x,y,.1,2.2,.3,2.8,'srdre'); g.b(x,y-.16,.24,1.9,.12,2.5,a); g.b(x,y-.24,.24,.3,.08,2.5,b); g.b(x,y-.24,1.4,1.9,.08,.3,b); g.b(x,y-.3,1.3,.6,.12,.6,'srzelj'); g.b(x,y,2.9,1.4,.3,.3,'srdre'); g.b(x+.4,y+.6,0,.2,1.2,.2,'srdrec'); g.b(x-.5,y-.32,.9,.08,.7,.08,'srdrej'); g.b(x-.5,y-.62,.84,.2,.2,.2,'srherj'); g.b(x+.6,y-.32,2.1,.08,.6,.08,'srdrej')
def beczka(g,x,y,k=1.,c='s4sad'):         # beczka smoły albo prochu
    g.obj(); okr(g,x,y,0,1.2*k,.4*k,'srdre'); okr(g,x,y,.4*k,1.34*k,.6*k,'srdrej'); okr(g,x,y,1.*k,1.2*k,.4*k,'srdre'); [okr(g,x,y,z*k,1.36*k,.12*k,'srzelc') for z in(.3,1.)]; g.b(x,y,1.4*k,.8*k,.8*k,.05,c)
def kosz(g,x,y):                          # kosz z głazami do katapulty
    g.obj(); okr(g,x,y,0,2.,1.,'srsloc'); [okr(g,x,y,z,2.1,.14,'srdre') for z in(.2,.7)]; okr(g,x,y,.98,2.14,.16,'srslo'); [g.b(x+a,y+b,.9+c,.8,.8,.7,q) for a,b,c,q in((-.4,-.3,0,'s4ska'),(.4,-.2,.1,'s4skaj'),(0,.4,.1,'s4skac'),(.05,0,.6,'s4ska'))]
def krowa(g,x,y,rot=0,spad=0):            # amunicja czeka w kolejce do katapulty
    g.obj()
    with g.at(x,y,0,rot):
        [g.b(a*.5,b*.7,0,.34,.34,.8,'s4zwe') for a in(-1,1) for b in(-1,1)]; g.b(0,0,.7,1.5,2.3,1.2,'papier'); g.b(.5,.4,1.1,.6,.9,.84,'s4sad'); g.b(-.5,-.5,1.3,.6,.7,.64,'s4sad'); g.b(0,-1.5,1.3,1.1,1.,1.,'papier'); g.b(-.3,-1.5,1.9,.52,1.04,.44,'s4sad'); g.b(0,-2.1,1.3,1.,.4,.5,'s4koz'); [g.b(q*.24,-2.32,1.46,.14,.05,.14,'s4sad') for q in(-1,1)]
        [ (g.b(q*.3,-2.03,1.9,.18,.06,.24,'tusz'),g.b(q*.7,-1.4,1.9,.4,.3,.24,'papier'),g.b(q*.44,-1.5,2.3,.2,.2,.36,'s4kos')) for q in(-1,1)]; g.b(0,-1.3,.9,.4,.4,.4,'s4zlo'); g.b(0,1.2,1.4,.12,.12,.8,'papier'); g.b(0,1.3,.9,.24,.24,.5,'s4sad')
        if spad: okr(g,0,0,1.9,1.5,.1,'srher'); [g.b(a*.7,b*.5,1.96,.08,.08,1.5,'srtyn') for a in(-1,1) for b in(-1,1)]; okr(g,0,0,3.3,2.8,.4,'srher'); okr(g,0,0,3.66,2.,.4,'srtyn'); okr(g,0,0,4.,1.2,.3,'srher')
def ul(g,x,y):                            # kosz z pszczołami: też amunicja
    g.obj(); g.b(x,y,0,1.7,1.4,.4,'srdre'); [okr(g,x,y,.4+i*.32,w,.34,('srslo','srsloc')[i%2]) for i,w in enumerate((1.5,1.6,1.5,1.2,.7))]; g.b(x,y-.76,.7,.4,.12,.34,'tusz'); [g.b(x+a,y+b,z,.2,.2,.16,'s4zlo') for a,b,z in((.9,-.6,1.4),(-.8,-.8,1.),(.3,-1.,2.))]
def pale(g,x,y,rot=0,n=5):                # zaostrzone pale przeciw konnicy
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,.5,n*.8,.24,.24,'srdrec')
        for i in range(n): u=-(n-1)*.4+i*.8; [g.b(u,.5-j*.3,j*.42,.32,.32,.5,'srdre' if i%2 else 'srdrej') for j in range(4)]; g.b(u,-.74,1.62,.18,.18,.36,'srtyn')

# ---------- kości i skarby ----------
def zebra(g,x,y,rot=0,k=1.,n=5):          # klatka z żeber: można pod nią przebiec
    g.obj()
    with g.at(x,y,0,rot,k):
        for i in range(n):
            a=-(n-1)*.8+i*1.6; h=4.2-abs(i-(n-1)/2)*.5; g.b(a,0,h-.1,1.1,.6,.6,'s4kosc'); g.b(a,0,h+.44,.4,.3,.4,'s4kos')
            for s in(-1,1): g.b(a,s*.9,h-.3,.42,1.3,.42,'s4kos'); g.b(a,s*1.7,h-1.3,.4,.42,1.2,'s4kos'); g.b(a,s*1.8,h-2.6,.36,.38,1.4,'s4kosc'); g.b(a,s*1.6,0,.32,.34,max(.4,h-2.5),'s4kos')
def czaszkaS(g,x,y,rot=0,k=1.):           # czaszka smoka, w oczodołach świeczki
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,.4,.6,2.8,2.6,1.6,'s4kos'); g.b(0,.6,2.1,2.2,1.8,.5,'s4kos'); g.b(0,-1.6,.6,1.8,2.2,1.,'s4kos'); g.b(0,-2.6,1.4,1.4,.6,.4,'s4kosc'); [g.b(q*.4,-2.92,1.2,.3,.1,.3,'tusz') for q in(-1,1)]; g.b(0,-1.2,0,1.7,2.6,.4,'s4kosc')
        for q in(-1,1):
            g.b(q*.9,-.86,1.2,.7,.2,.7,'tusz'); g.b(q*.9,-.96,1.3,.3,.1,.36,'s4lawj','glow'); g.b(q*1.42,-.1,1.2,.1,.8,.6,'tusz'); [g.b(q*(.8-.02*i),-1.+-.44*i,.36,.2,.2,.34,'papier') for i in range(4)]
            [g.b(q*(1.1+i*.3),1.4+i*.5,2.2+i*.34,.5-.06*i,.7,.44-.04*i,'s4kosc' if i%2 else 's4kos') for i in range(4)]
    g.swiatlo(x,y-1,2.6,'s4lawj')
def kosci(g,x,y,k=0):                     # hełm, żebra i kość: ktoś tu już był
    g.obj(); g.b(x,y,0,1.2,.3,.26,'s4kos'); g.b(x+.6,y+.1,0,.3,.5,.3,'s4kos'); g.b(x-.5,y-.5,0,.8,.8,.7,'srzel'); g.b(x-.5,y-.92,.3,.6,.06,.14,'tusz'); g.b(x-.5,y-.4,.68,.2,.6,.36,'srher' if k else 'srgra'); g.b(x+.7,y-.6,0,1.1,.16,.14,'srzelj'); g.b(x+.2,y-.6,0,.16,.5,.18,'s4zloc')
def moneta(g,x,y,z,r=0,k=1.):
    with g.at(x,y,z,r): g.b(0,0,0,.42*k,.3*k,.1,'s4zlo'); g.b(0,0,0,.3*k,.42*k,.1,'s4zlo'); g.b(0,0,.09,.2*k,.2*k,.03,'s4zloj')
def zloto(g,x,y,k=1.,s=0):                # sterta złota: monety warstwami, z wierzchu korony, kielichy i miecz
    g.obj()
    for i,w in enumerate((4.,3.4,2.7,1.9,1.1)): okr(g,x+.1*(i%2),y-.05*i,i*.42*k,w*k,.44*k,('s4zloc','s4zlo','s4zlo','s4zlo','s4zloj')[i])
    for i in range(26):
        a=i*2.4; e=(i%5)/5; r=(2.1-e*1.6)*k; moneta(g,x+cos(a)*r,y+sin(a)*r,(.06+e*2.0)*k,i*40,1.)
    if s==0: z=2.*k; [g.b(x+a*.4*k,y+b*.4*k,z,.26,.26,.6,'s4zloj') for a in(-1,0,1) for b in(-1,0,1) if a or b]; g.b(x,y,z,1.1*k,1.1*k,.3,'s4zlo'); g.b(x,y-.56*k,z+.06,.2,.08,.2,'s4law')
    if s==1: g.b(x+.3,y-.2,1.4*k,.2,.2,2.6,'srzelj'); g.b(x+.3,y-.2,3.3*k,1.,.24,.2,'s4zlo'); g.b(x+.3,y-.2,3.5*k,.2,.2,.6,'srher'); g.b(x+.3,y-.2,3.5*k+.6,.3,.3,.26,'s4law')
    if s==2: g.b(x-.2,y-.3,1.7*k,1.6,1.1,.9,'srdre'); g.b(x-.2,y-.3,2.5*k,1.7,1.2,.2,'s4zlo'); g.b(x-.2,y+.3,2.6*k,1.6,.3,1.1,'srdre'); [g.b(x-.7+i*.34,y-.3,2.6*k+.06,.3,.6,.2,('s4zloj','srgraj','s4zlo','s4law')[i%4]) for i in range(4)]
    g.b(x+1.5*k,y-1.2*k,.3,.5,.5,.12,'s4zloj'); g.b(x+1.5*k,y-1.2*k,.4,.16,.16,.4,'s4zlo'); g.b(x+1.5*k,y-1.2*k,.76,.6,.6,.4,'s4zlo'); g.b(x-1.6*k,y-.9*k,.4,.4,.4,.4,'srgraj','glow'); g.swiatlo(x,y-1,3.2,'s4zlo')
def zlotko(g,x,y,n=6):
    g.obj(.3)
    for i in range(n): a=i*2.4+g.R(); r=.2+.62*g.R(); moneta(g,x+cos(a)*r,y+sin(a)*r,.0+.05*(i%2),g.R()*180)
def kielich(g,x,y):
    g.obj(); okr(g,x,y,0,.9,.16,'s4zloc'); g.b(x,y,.14,.26,.26,.6,'s4zlo'); okr(g,x,y,.7,1.,.66,'s4zlo'); okr(g,x,y,1.34,1.1,.12,'s4zloj'); g.b(x,y-.5,.9,.22,.08,.22,'s4law'); g.b(x+.5,y,.9,.08,.22,.22,'srgraj'); [moneta(g,x+a,y+b,0,a*90) for a,b in((.8,-.4),(-.7,-.6),(.3,-.9))]
def tronS(g,x,y):                         # legowisko smoka: góra złota pod skalnym łukiem, nad nią zęby żeber i rozwieszony plan zjadania rycerzy
    turnia(g,x-4.6,y+1.2,9.,3); turnia(g,x+4.6,y+2.2,10.,0); g.obj(); [g.b(x-3.4+i*1.15,y+2.2,7.2+(1.1-abs(i-3)*.36),1.3,1.9,1.3,SK[i%4]) for i in range(7)]; [g.b(x-2.6+i*1.3,y+1.6,6.4-(i*7%3)*.3,.5,.5,1.4,'s4skac') for i in range(5)]
    zloto(g,x,y+.6,1.65,9); g.obj(); [g.b(x+a,y+b,1.6,.5,.5,2.4,c) for a,b,c in((-2.4,.6,'s4kos'),(2.4,.8,'s4kos'))]; g.b(x,y+.8,3.4,2.4,1.7,.5,'srher'); g.b(x,y+.8,3.8,2.1,1.4,.3,'srherj'); [g.b(x+a,y+b,3.5,.3,.3,.4,'s4zloj') for a in(-1.2,1.2) for b in(.1,1.6)]
    zloto(g,x-2.6,y-1.4,.8,1); zloto(g,x+2.9,y-1.2,.86,2); g.swiatlo(x,y-1,8.,'s4zlo')

# ---------- para i ogień ----------
def gejzer(g,x,y,k=1.):                   # kamienny kominek, z którego bucha para
    g.obj(); [g.b(x+cos(i*1.05)*.9*k,y+sin(i*1.05)*.9*k,0,.9*k,.8*k,(.5+(i*5%3)*.16)*k,('s4ska','s4skac','s4skaj')[i%3]) for i in range(6)]; g.b(x,y,.1,1.1*k,1.1*k,.24*k,'s4sad'); g.b(x,y,.36*k,.7*k,.7*k,.06,'s4law','glow')
    for i,(a,w) in enumerate(((0,.7),(.16,.95),(-.12,1.2),(.2,1.),(.42,.7))): g.b(x+a*k,y+.1*k,(.8+i*.72)*k,w*k,w*k*.8,.6*k,'s4par'); g.b(x+(a+.26)*k,y-.1*k,(1.1+i*.72)*k,w*k*.6,w*k*.6,.44*k,'s4par')
    g.swiatlo(x,y,3.,'s4law')
def szczelina(g,x,y,rot=0,dl=3.4):        # pęknięta ziemia z żarem; płaska, da się po niej biegać
    g.obj(.3)
    with g.at(x,y,0,rot):
        for i in range(int(dl/.5)): u=-dl/2+i*.5; v=sin(i*1.7)*.24; w=.5-.34*abs(u)/dl; g.b(u,v,0,.62,w+.3,.05,'s4sad'); g.b(u,v,.04,.56,w,.04,'s4law','glow'); g.b(u,v,.07,.4,w*.4,.03,'s4lawj','glow')
        g.b(.4,.5,0,.4,.9,.05,'s4sad'); g.b(.4,.5,.04,.2,.8,.04,'s4law','glow')
def popiol(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.5,y+(g.R()-.5)*1.5,0,.5+.5*g.R(),.4+.4*g.R(),.05+.05*g.R(),g.los(['s4weg','s4wegc','s4wegj'])) for _ in range(5)]
def rozen(g,x,y):                         # smoczy grill: zbroja na rożnie, obok sosy
    g.obj(); kopcaj(g,x,y,1.7); [g.b(x+a*.6,y+b*.4,.1,.5,.4,.3,'s4law','glow') for a in(-2,-1,0,1,2) for b in(-1,1)]; [ (g.b(x+q*2.2,y,0,.3,.3,2.4,'s4kos'),g.b(x+q*2.2-.2,y,2.3,.2,.3,.5,'s4kos'),g.b(x+q*2.2+.2,y,2.3,.2,.3,.5,'s4kos')) for q in(-1,1)]; g.b(x,y,2.4,5.2,.2,.2,'srzelc')
    g.b(x-.2,y,1.9,1.6,1.1,1.1,'srzelj'); g.b(x+.9,y,2.,.8,.9,.9,'srzel'); g.b(x+.9,y-.46,2.3,.6,.08,.16,'tusz'); g.b(x+1.4,y,2.3,.4,.24,.5,'srher'); [g.b(x-1.4,y+s*.3,2.1,1.,.4,.4,'srzel') for s in(-1,1)]; [g.b(x-1.9,y+s*.3,1.9,.3,.44,.7,'srzelc') for s in(-1,1)]; g.b(x-.2,y-.58,2.2,.5,.08,.5,'srgra')
    g.b(x+2.6,y-1.6,0,1.4,1.,.9,'srdre'); [ (g.b(x+2.2+i*.4,y-1.6,.9,.28,.28,.6,c),g.b(x+2.2+i*.4,y-1.6,1.5,.14,.14,.2,'papier')) for i,c in enumerate(('srher','s4zlo','s4mch'))]; g.swiatlo(x,y,5.,'s4law')

# ---------- dolina bazyliszka ----------
def rycerz(g,x,y,rot=0,p=0,k=1.):         # skamieniały rycerz-kot; p = poza: 0 zasłania oczy, 1 ucieka, 2 z mieczem, 3 robi sobie portret, 4 zgadza się z malarzem (kapelusz)
    g.obj()
    with g.at(x,y,0,rot,k):
        a,b,c='s4gla','s4glac','s4glaj'; g.b(0,0,0,1.9,1.7,.3,b); z=.3; [g.b(q*.34,(-.3*q if p==1 else 0),z,.44,.5,.8,b) for q in(-1,1)]; g.b(0,0,z+.7,1.2,.84,1.1,a); g.b(0,0,z+1.76,1.36,1.1,1.05,a); g.b(0,0,z+1.7,1.2,1.,.16,b); [ (g.b(q*.44,.05,z+2.76,.34,.3,.4,a),g.b(q*.3,-.58,z+2.16,.24,.06,.26,b)) for q in(-1,1)]; g.b(0,-.6,z+2.02,.16,.08,.1,c); g.b(0,-.44,z+1.2,.8,.06,.3,c); g.b(0,.5,z+.4,.24,.24,1.,b)
        if p==0: [g.b(q*.46,-.62,z+1.9,.56,.3,.6,c) for q in(-1,1)]; [g.b(q*.7,-.3,z+1.3,.32,.6,.5,a) for q in(-1,1)]
        elif p==1: g.b(.8,-.3,z+1.5,.4,.9,.36,a); g.b(-.8,.5,z+1.5,.4,.9,.36,a); g.b(0,-.58,z+1.84,.5,.06,.3,b)
        elif p==2: g.b(.76,-.2,z+1.2,.36,.4,.9,a); g.b(.76,-.3,z+2.1,.18,.18,2.,c); g.b(.76,-.3,z+2.1,.7,.2,.16,b); g.b(-.9,-.3,z+.7,.24,.9,1.2,c)
        elif p==3: g.b(.8,-.6,z+1.5,.34,1.2,.34,a); g.b(.8,-1.3,z+1.5,.9,.12,.8,b); g.b(.8,-1.22,z+1.58,.7,.08,.62,c); g.b(-.7,0,z+.9,.34,.4,.7,a)
        else: g.b(0,0,z+2.7,1.9,1.7,.18,b); g.b(0,.1,z+2.86,1.,.9,.6,a); g.b(.6,.2,z+3.1,.2,.9,.5,c); [g.b(q*.7,-.1,z+.9,.34,.4,.8,a) for q in(-1,1)]
        g.b(.5,-.44,z+1.,.4,.1,.5,'s4mch'); g.b(-.5,.2,z+2.7,.5,.4,.1,'s4mch')
def pioroK(g,x,y,rot=0,k=1.,c=('s4gla','s4glac')): # ogromne pióro wbite w ziemię, skamieniałe
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,.22,.22,3.2,c[1])
        for i in range(6): w=(.5,.8,1.,1.,.8,.5)[i]; [g.b(q*w*.5,.03*i,.5+i*.46,w*.8,.16,.42,c[(i+(q>0))%2]) for q in(-1,1)]; 
        g.b(0,.1,3.2,.5,.16,.5,c[0])
def gniazdoK(g,x,y):                      # kurnik bazyliszka: wielkie gniazdo z gałęzi, w środku lusterko (zakryte) i kolba kukurydzy
    g.obj(); okr(g,x,y,0,5.,.6,'s4zwe'); okr(g,x,y,.5,5.6,.6,'s4zwej'); okr(g,x,y,1.06,4.2,.1,'srsloc')
    for i in range(16): a=i*22.5; g.b(x+cos(rad(a))*2.5,y+sin(rad(a))*2.5,.8+(i%3)*.2,1.5 if i%2 else .2,.2 if i%2 else 1.5,.2,('s4zwe','srdre','srsloc')[i%3])
    g.b(x-.9,y+.6,1.1,1.3,.3,2.,'srdre'); g.b(x-.9,y+.4,1.2,1.5,.2,1.9,'srherc'); [g.b(x+a,y+b,1.1,.9,.9,.3,'s4szy') for a,b in((.9,-.4),(.2,.9))]; g.b(x+.9,y-.4,1.4,.4,.4,.9,'s4szy'); g.b(x+1.2,y+.9,1.1,.8,.8,.7,'s4gla'); g.b(x+1.2,y+.9,1.7,.5,.5,.4,'s4glaj')
def lustroT(g,x,y,k=0):                   # wypolerowana tarcza oparta o skałę
    g.obj(); g.b(x,y+.5,0,1.8,1.,1.3,'s4skac'); g.b(x,y,.1,2.,.3,1.7,'s4zloc'); g.b(x,y,1.7,1.5,.3,.4,'s4zloc'); g.b(x,y-.06,0,1.,.3,.3,'s4zloc'); g.b(x,y-.14,.3,1.6,.14,1.5,'srgraj'); g.b(x-.3,y-.2,.5,.24,.06,1.2,'papier'); g.b(x+.1,y-.2,.7,.12,.06,.8,'papier')
def sadlo(g,x,y,k=1.):                    # siarkowe oczko: zielona woda bulgocze
    g.obj(); okr(g,x,y,0,3.*k,.3,'s4skac'); okr(g,x,y,.06,3.3*k,.16,'s4szy'); okr(g,x,y,.28,2.4*k,.05,'s4bazj','glow'); [okr(g,x+a*k,y+b*k,.3,.5,.24,'s4oko','glow') for a,b in((.5,-.3),(-.4,.2),(.1,.6))]; g.b(x+.2,y,1.,.8*k,.7*k,.5*k,'s4par'); g.b(x-.1,y,1.6,1.1*k,.8*k,.5*k,'s4par'); g.b(x+.3,y,2.3,.8*k,.6*k,.4*k,'s4par'); g.swiatlo(x,y,3.6,'s4oko')
def malarz(g,x,y):                        # sztaluga: ktoś chciał namalować bazyliszka z natury
    g.obj(); [g.b(x+q*.7,y,0,.2,.2,2.4,'srdre') for q in(-1,1)]; g.b(x,y+.8,0,.2,.2,2.2,'srdre'); g.b(x,y-.1,1.1,2.2,.2,1.8,'srtyn'); g.b(x,y-.2,1.2,2.,.06,1.6,'srnie4'); g.b(x-.2,y-.26,1.4,.9,.06,.8,'s4baz'); g.b(x-.2,y-.28,2.1,.5,.06,.4,'s4szy'); g.b(x-.2,y-.3,2.44,.4,.06,.2,'s4law'); g.b(x+.5,y-.28,1.3,.8,.06,.2,'s4bazj'); g.b(x,y-.2,1.,2.4,.4,.14,'srdrej')
    rycerz(g,x+1.9,y-1.,200,4,.86); g.b(x+1.,y-1.5,0,.7,.5,.2,'srdrej'); [g.b(x+.8+i*.2,y-1.5,.2,.16,.2,.08,c) for i,c in enumerate(('srher','srgra','s4zlo'))]
# ---------- tablice i drobiazgi ----------
def tablica(g,x,y,co=0):                  # znaki przy szlaku: smok, nie patrz, dni bez pożaru: zero
    g.obj(); g.b(x,y,0,.26,.26,1.6,'srdre'); g.b(x,y-.1,1.3,2.1,.2,1.5,'srdrec'); g.b(x,y-.18,1.4,1.9,.12,1.3,('s4zlo','srtyn','srtyn')[co]); f=y-.26
    if co==0: g.b(x-.1,f,1.7,.9,.06,.4,'srherc'); g.b(x+.5,f,1.9,.4,.06,.5,'srherc'); g.b(x+.8,f,2.1,.3,.06,.2,'srherc'); g.b(x-.6,f,1.6,.3,.06,.3,'srherc'); g.b(x-.1,f,2.1,.6,.06,.34,'srherc'); g.b(x+.5,f,2.4,.12,.06,.16,'srherc')
    elif co==1: g.b(x,f,1.8,1.3,.06,.5,'tusz'); g.b(x,f-.04,1.9,1.1,.06,.3,'papier'); g.b(x,f-.08,1.88,.34,.06,.34,'s4baz'); [g.b(x-.6+i*.24,f-.12,1.5+i*.2,.26,.06,.2,'srher') for i in range(6)]
    else: g.b(x-.2,f,1.6,.14,.06,.8,'srherc'); g.b(x+.4,f,1.6,.14,.06,.8,'srherc'); [g.b(x+.1,f,z,.6,.06,.14,'srherc') for z in(1.6,2.28)]; g.b(x-.7,f,1.6,.3,.06,.5,'s4law'); g.b(x-.7,f-.02,1.6,.16,.06,.3,'s4lawj')
def proporzec(g,x,y,k=0):                 # podarta chorągiew na drzewcu
    a,b=(('srher','srtyn'),('srgra','s4zlo'),('s4sad','srher'))[k%3]; g.obj(); g.b(x,y,0,.7,.7,.3,'s4skac'); g.b(x,y,.2,.2,.2,4.4,'srdre'); g.b(x,y,4.5,.34,.34,.34,'s4zlo'); [g.b(x+.3+i*.4,y-.02*i,2.7+(i*3%4)*.24,.42,.1,1.7-(i*3%4)*.24,a if i%2 else b) for i in range(5)]
def lampa(g,x,y):                         # żelazny kosz z ogniem
    g.obj(); [g.b(x+a*.4,y+b*.4,0,.18,.18,1.6,'srzelc') for a in(-1,1) for b in(-1,1)]; g.b(x,y,.7,.9,.9,.12,'srzel'); okr(g,x,y,1.5,1.3,.16,'srzelc'); [g.b(x+cos(i*1.05)*.56,y+sin(i*1.05)*.56,1.6,.16,.16,.7,'srzel') for i in range(6)]; ogien(g,x,y,1.7,1.7); g.swiatlo(x,y,5.4,'s4law')
def miecz(g,x,y,r=0):                     # miecz w kamieniu; koło niego kilka śladów po szarpaniu
    g.obj(); glaz(g,x,y,.9); g.b(x+.1,y,1.1,.24,.14,1.3,'srzelj'); g.b(x+.1,y,2.3,.9,.2,.2,'s4zlo'); g.b(x+.1,y,2.5,.2,.2,.5,'srher'); g.b(x+.1,y,3.,.3,.3,.24,'s4zlo'); g.b(x+1.1,y-.8,0,.5,.6,.36,'srdrec')
def strzaly(g,x,y,r=0):
    g.obj(.3)
    for i,(a,b) in enumerate(((0,0),(.5,.3),(-.4,.4))): g.b(x+a,y+b,0,.12,.12,.9,'srdrej'); g.b(x+a+.04,y+b,.8,.3,.1,.34,('srher','srgra','srtyn')[(i+r)%3]); g.b(x+a+.04,y+b,.8,.1,.3,.34,('srher','srgra','srtyn')[(i+r)%3])
def kamyk(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.1,y+(g.R()-.5)*1.1,0,.24+.3*g.R(),.2+.3*g.R(),.16+.14*g.R(),g.los(['s4ska','s4skac','s4skaj'])) for _ in range(3)]
def kosc(g,x,y,r=0):
    g.obj(.3)
    with g.at(x,y,0,r): g.b(0,0,0,.9,.2,.2,'s4kos'); [g.b(s*.5,e*.12,0,.24,.22,.24,'s4kos') for s in(-1,1) for e in(-1,1)]
def trawka(g,x,y,c=('s4traw','s4trawj','s4trawc')): g.obj(.3); [g.b(x+(g.R()-.5)*.8,y+(g.R()-.5)*.8,0,.12,.12,.3+.36*g.R(),c[i%3]) for i in range(5)]
def szarotka(g,x,y): g.obj(.3); g.b(x,y,0,.1,.1,.3,'s4trawc'); g.b(x,y,.28,.5,.18,.08,'papier'); g.b(x,y,.28,.18,.5,.08,'papier'); g.b(x,y,.34,.16,.16,.1,'s4zlo')
def pierze(g,x,y,r=0):
    g.obj(.3)
    with g.at(x,y,0,r): g.b(0,0,0,1.,.1,.08,'s4glaj'); [g.b(-.2+i*.24,s*.12,0,.2,.2-.02*i,.07,('s4baz','s4bazj','s4szy')[(i+r)%3]) for i in range(3) for s in(-1,1)]
def iskry(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.3,y+(g.R()-.5)*1.3,0,.16,.16,.1,g.los(['s4law','s4lawj','s4law']),'glow') for _ in range(4)]
def wejscie(g,x,y):                       # skalna brama z czaszką smoka nad przejściem
    for q in(-1,1): turnia(g,x+q*6.,y+3.6,8.6 if q<0 else 7.8,3 if q<0 else 4); lampa(g,x+q*3.2,y+.6)
    g.obj(); 
    for i in range(10): u=-4.5+i; g.b(x+u,y+3.6,4.6+.9*cos(u*.33),1.1,1.7,1.2,SK[i%4]); g.b(x+u,y+3.6,5.76+.9*cos(u*.33),1.,1.5,.16,'s4skaj')
    with g.at(0,0,3.6): czaszkaS(g,x,y+3.1,0,.92)
    tablica(g,x+7.6,y-.4,0)
BIOM=dict(wejscie=wejscie)
#      wszystkie farby ziemi | te na ścieżkach | spoiny | trawka | światło | lawa
ZIE=('s4zie s4ziec s4ziej s4traw s4trawc s4trawj s4weg s4wegc s4wegj s4gla s4glac s4zloc s4sad s4bazc s4szy s4szyc','s4ziej s4ziec s4wegj s4weg s4gla s4glac','s4skac','s4trawc',['swiatlo','s4lawj'],'s4law s4law s4lawj')
def atlas(rz):
    P=lambda f,*l:[(lambda a:lambda g,x,y:f(g,x,y,*a))(a) for a in l]
    rz('drzewo',*P(turnia,(6.4,4),(7.2,0),(8.,1),(8.6,3),(9.4,2)),*P(bazalt,(6.4,1.1)),*P(zwegl,(6.4,1),(7.2,0)),*P(wiezaM,(7.,0)))
    rz('niski',*P(glaz,(.8,1),(1.1,),(1.3,1)),*P(ciern,(1.2,)),*P(zywo,(1.,)),*P(bazalt,(1.7,.8)),*P(pale,(0,4)),*P(mur,(0,3.,1.4)))
    rz('wieza',*P(wieza,(9.,0))); rz('wiezaM',*P(wiezaM,(6.,2))); rz('mur',*P(mur,(0,5.,2.),(90,5.,2.))); rz('balista',*P(balista,(20,),(-35,),(60,True))); rz('katapulta',*P(katapulta,(20,),(-30,))); rz('namiot',*P(namiot,(0,),(1,12),(2,-14)))
    rz('ognisko',*P(ognisko,(0,),(1,))); rz('tarczownik',*P(tarczownik,(0,),(1,),(2,))); rz('beczka',*P(beczka,(1.,),(1.1,'s4law'))); rz('kosz',kosz); rz('krowa',*P(krowa,(20,),(70,1),(-30,))); rz('ul',ul); rz('pale',*P(pale,(0,),(90,)))
    rz('zebra',*P(zebra,(0,),(60,.9,4))); rz('czaszka',*P(czaszkaS,(0,),(35,1.15))); rz('kosci',*P(kosci,(0,),(1,))); rz('zloto',*P(zloto,(1.,0),(1.1,1),(.95,2))); rz('zlotko',*ile(zlotko,4)); rz('kielich',kielich); rz('tron',tronS)
    rz('gejzer',*P(gejzer,(1.05,))); rz('szczelina',*P(szczelina,(10,),(70,),(130,),(-20,2.4))); rz('popiol',*ile(popiol,4)); rz('rozen',rozen)
    rz('rycerz',*P(rycerz,(20,0),(60,1),(-10,2),(30,3))); rz('pioro',*P(pioroK,(30,1.),(80,1.2),(-20,.8))); rz('gniazdoK',gniazdoK); rz('lustro',lustroT); rz('siarka',*P(sadlo,(1.1,))); rz('malarz',malarz)
    rz('tablica',*P(tablica,(0,),(1,),(2,))); rz('proporzec',*P(proporzec,(0,),(1,),(2,))); rz('lampa',lampa); rz('miecz',miecz); rz('glaz',*P(glaz,(.9,),(1.2,1))); rz('zwegl',*P(zwegl,(5.2,2))); rz('bazalt',*P(bazalt,(4.,1.05)))
    rz('strzaly',*P(strzaly,(0,),(1,),(2,))); rz('kamyk',*ile(kamyk,4)); rz('kosc',*P(kosc,(20,),(80,),(140,))); rz('trawka',*ile(trawka,4)); rz('szarotka',szarotka); rz('pierze',*P(pierze,(20,),(100,),(160,))); rz('iskry',*ile(iskry,3))
