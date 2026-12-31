# Piekło 4: wesołe miasteczko dla grzeszników (SINNERS' CARNIVAL). Namioty w pasy, karuzele, diabelski młyn, budki, girlandy żarówek, krzywe lustra; na drugim poziomie pechowa aleja: rozbite lustra, drabiny, parasole i trzynastki.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
sin,cos,pi=math.sin,math.cos,math.pi
def rad(a): return math.radians(a)
def dysk(g,x,y,z,w,h,c,kind='plain'):     # okrągła warstwa, w = średnica
    g.b(x,y,z,w,w*.5,h-.03,c,kind); g.b(x,y,z,w*.5,w,h-.015,c,kind); g.b(x,y,z,w*.8,w*.8,h,c,kind)
def tarcza(g,x,y,z,r,gr,c,kind='plain'):  # krąg stojący przodem do -y, środek na wysokości z
    for a,b in((2,1),(1,2),(1.6,1.6)): g.b(x,y,z-b*r/2,a*r,gr,b*r,c,kind)
def wianek(g,x,y,z,r,h,kol,n=12,gr=.4,wys=0):  # ściana w kole z pionowych pasów; wys = co drugi pas niższy (ząbki)
    s=2*r*math.tan(pi/n)+.03
    for i in range(n):
        with g.at(x,y,z,i*360/n+180/n): g.b(r-gr/2,0,-(wys if i%2 else 0),gr,s,h+(wys if i%2 else 0),kol[i%len(kol)])
def dach(g,x,y,z,r,h,kol,n=12,w=4):       # stożek w pasy: kolejne wianki, każdy węższy
    for i in range(w):
        q=1-i/w; wianek(g,x,y,z+h*i/w,r*q,h/w+.02,kol,n,r/w+.12)
def zarowka(g,x,y,z,k=1.,c='i4zar'): g.b(x,y,z,.24*k,.24*k,.28*k,c,'glow')
def gwiazda(g,x,y,z,r,c,gr=.12,kind='plain'):  # gwiazdka przodem do -y
    g.b(x,y,z-r*.3,r*1.9,gr,r*.5,c,kind); g.b(x,y,z-r*.2,r*.7,gr,r*1.2,c,kind); g.b(x-r*.5,y,z-r*.95,r*.46,gr,r*.8,c,kind); g.b(x+r*.5,y,z-r*.95,r*.46,gr,r*.8,c,kind)
def kotek(g,x,y,z,k,c,co=0):              # głowa kota: pluszak, wózek, kula na szczycie
    g.b(x,y,z,.9*k,.8*k,.74*k,c); g.b(x,y,z+.12*k,1.04*k,.7*k,.5*k,c)
    for q in(-1,1): g.b(x+q*.3*k,y,z+.72*k,.28*k,.26*k,.3*k,c); g.b(x+q*.22*k,y-.42*k,z+.3*k,.16*k,.06,.24*k,'tusz' if co==0 else 'i4zar','plain' if co==0 else 'glow')
    g.b(x,y-.42*k,z+.16*k,.14*k,.06,.1*k,'i4wat')

# ---------- to, z czego są ściany: namioty, wata cukrowa, lizaki, maszty ----------
KN=(('i4kar','i4kre'),('i4tur','i4kre'),('i4fio','i4zlo'),('i4wat','i4kre'),('i4graj','i4fioj'))
def namiot(g,x,y,h=6.,k=0):
    c=KN[k]; r=1.55+h*.09; s=h*.44; g.obj(); dysk(g,x,y,0,r*2.3,.16,'i4desc')
    wianek(g,x,y,0,r,s,c,12,.5); g.b(x,y,0,r*1.7,r*1.7,s,c[1]); wianek(g,x,y,s-.5,r+.24,.5,c,12,.4,.22); dach(g,x,y,s,r+.24,h*.5,c,12,4)
    with g.at(x,y,0,45): g.b(0,-r-.02,0,1.2,.12,s*.8,'tusz'); g.b(0,-r-.02,s*.78,.8,.12,.26,'tusz'); [g.b(q*.72,-r-.06,0,.3,.2,s*.8,c[0]) for q in(-1,1)]; [g.b(q*.2,-r-.1,s*.34,.13,.05,.18,'i4zar','glow') for q in(-1,1)] if k!=1 else None
    z=s+h*.5; g.b(x,y,z-.1,.36,.36,.3,'i4zlo'); g.b(x,y,z+.1,.1,.1,1.,'i4zloc'); g.b(x+.36,y,z+.6,.7,.08,.46,c[0])
def wata(g,x,y,h=6.,c=('i4wat','i4watj')):   # drzewo z waty cukrowej na patyku
    g.obj(); dysk(g,x,y,0,1.5,.2,'i4krec'); n=int(h*.5/.5)
    for i in range(n): g.b(x,y,i*.5,.54,.54,.52,'i4kre' if i%2 else 'i4kar')
    z=n*.5-.2; u=h-z
    for i,(q,w) in enumerate(((0,.62),(.16,.92),(.36,1.),(.56,.86),(.76,.6),(.9,.3))):
        W=w*(2.2+h*.17); X=x+((i*7)%3-1)*.14; dysk(g,X,y+((i*5)%3-1)*.12,z+u*q,W,u*.24,c[i%2]); g.b(X-W*.2,y-W*.44,z+u*q+.1,W*.3,.3,u*.12,c[1-i%2]); g.b(X+W*.44,y+W*.1,z+u*q+.06,.3,W*.3,u*.12,c[1-i%2])
    g.b(x+.1,y,h-.14,.3,.3,.4,c[1])
def puszek(g,x,y,k=1.,c=('i4wat','i4watj')):  # niski krzak z waty
    g.obj(); dysk(g,x,y,0,2.1*k,.6*k,c[0]); dysk(g,x+.1*k,y+.1*k,.55*k,1.7*k,.5*k,c[0]); dysk(g,x-.1*k,y,1.*k,1.*k,.4*k,c[1]); g.b(x-.6*k,y-.7*k,.3*k,.5*k,.3*k,.3*k,c[1]); g.b(x+.8*k,y-.1*k,.4*k,.3*k,.5*k,.3*k,c[1]); g.b(x+.9*k,y+.6*k,0,.8*k,.7*k,.5*k,c[0])
def lizak(g,x,y,h=6.,c=('i4kar','i4kre')):   # zakręcony lizak
    g.obj(); dysk(g,x,y,0,1.3,.24,'i4krec'); r=h*.23; z=h-r
    for i in range(int((z-r*.6)/.45)): g.b(x,y,i*.45,.4,.4,.46,'i4kre' if i%2 else c[0])
    with g.at(x,y,0,45):
        tarcza(g,0,0,z,r,.7,c[1])
        for s in(-1,1):
            for i in range(22):
                a=i*.42; q=r*.94*(1-i/24); g.b(cos(a)*q,s*.36,z+sin(a)*q-.16,.34,.1,.34,c[0])
        g.b(0,-.42,z-r-.3,1.1,.24,.4,'i4zlo'); [g.b(q*.6,-.42,z-r-.42,.4,.24,.64,'i4zlo') for q in(-1,1)]
def maszt(g,x,y,h=8.,k=0):                  # słup z żarówkami i kocią gwiazdą na czubku
    g.obj(); dysk(g,x,y,0,1.7,.4,'i4metc'); g.b(x,y,.4,1.,1.,.5,'i4kar'); n=int((h-2.4)/.9)
    for i in range(n):
        z=.9+i*.9; g.b(x,y,z,.56,.56,.92,'i4kre' if i%2 else ('i4kar','i4tur')[k])
        for a,b in((-.34,0),(.34,0),(0,-.34),(0,.34)): zarowka(g,x+a,y+b,z+.3,.9,'i4zar' if (i+k)%3 else 'i4wat')
    z=.9+n*.9; dysk(g,x,y,z,1.5,.24,'i4zlo')
    with g.at(x,y,0,45): kotek(g,0,0,z+.24,1.5,('i4kar','i4tur')[k],1); [g.b(q*.6,0,z+1.3,.24,.24,.5,'i4kre') for q in(-1,1)]
    g.swiatlo(x,y,4.6,'i4zar')

# ---------- wielkie atrakcje ----------
def mlyn(g,x,y,R=4.7):                      # diabelski młyn: rogi na piaście, wagoniki jak kocie głowy
    g.obj(); Z=R+1.9
    with g.at(x,y,0,45):
        g.b(0,0,0,7.4,3.4,.4,'i4desc'); g.b(0,0,.4,6.8,2.8,.2,'i4kar')
        for s in(-1,1):
            for q in(-1,1):
                for i in range(9): t=i/9; g.b(q*(2.7-2.5*t),s*1.05,.5+(Z-.5)*t,.44,.34,Z/9+.06,'i4tur' if i%2 else 'i4kre')
            g.b(0,s*1.05,1.9,4.2,.24,.24,'i4turc')
        for i in range(24):                 # obręcz
            a=i*pi/12; X,Zz=cos(a)*R,Z+sin(a)*R
            for s in(-1,1): g.b(X,s*.5,Zz-.36,1.28 if abs(sin(a))>.7 else .5,.24,.5 if abs(sin(a))>.7 else 1.28,'i4kar' if i%2 else 'i4kre')
            zarowka(g,cos(a)*(R-.02),-.72,Zz-.1,1.1,'i4zar' if i%2 else 'i4wat')
        for i in range(12):                 # szprychy
            a=i*pi/6
            for j in range(1,8): q=R*j/8; g.b(cos(a)*q,0,Z+sin(a)*q-.1,.24,.24,.24,'i4metj')
        tarcza(g,0,-.9,Z,.95,1.,'i4zlo'); kotek(g,0,-1.5,Z-.66,1.5,'i4kar',1); [g.b(q*.7,-1.5,Z+.6,.24,.24,.7,'i4kre') for q in(-1,1)]
        for i in range(8):                  # wagoniki wiszą prosto
            a=(i+.5)*pi/4; X,Zz=cos(a)*R,Z+sin(a)*R; c=('i4kar','i4tur','i4zlo','i4fio')[i%4]; g.b(X,0,Zz-.5,.16,.16,.5,'i4metc'); g.b(X,0,Zz-1.44,1.2,1.1,.5,c); g.b(X,0,Zz-.96,1.04,.9,.36,'tusz'); g.b(X,0,Zz-.62,1.24,1.1,.24,c); [g.b(X+q*.4,0,Zz-.4,.3,.34,.28,c) for q in(-1,1)]; [g.b(X+q*.2,-.5,Zz-.9,.14,.1,.2,'i4zar','glow') for q in(-1,1)] if i%3==0 else None
        g.b(2.9,-1.9,.0,1.4,1.2,1.7,'i4kar'); g.b(2.9,-1.9,1.7,1.7,1.5,.24,'i4zlo'); g.b(2.7,-2.54,.8,.6,.06,.6,'i4zar','glow')
    g.swiatlo(x+1.6,y-1.6,6.5,'i4zar')
def karuzela(g,x,y,k=1.):
    g.obj()
    with g.at(x,y,0,0,k):
        dysk(g,0,0,0,7.6,.4,'i4karc'); dysk(g,0,0,.4,7.,.3,'i4des'); wianek(g,0,0,.7,1.1,3.6,('i4metj','i4zlo'),8,.3); g.b(0,0,.7,1.7,1.7,3.6,'i4zloc')
        for i in range(8):                  # koniki, czyli kotki na drążkach
            a=i*45+8; c=('i4kre','i4wat','i4tur','i4fioj','i4kre','i4zlo','i4kar','i4watb')[i]; z=1.3+(i%2)*.55
            with g.at(cos(rad(a))*2.6,sin(rad(a))*2.6,0,a+90):
                g.b(0,0,.7,.14,.14,3.7,'i4zlo'); g.b(0,0,z,1.3,.62,.6,c); g.b(.7,0,z+.4,.5,.56,.66,c); [g.b(.7,q*.18,z+1.02,.18,.16,.2,c) for q in(-1,1)]; g.b(-.76,0,z+.4,.2,.2,.6,c); g.b(-.05,0,z+.58,.5,.7,.16,'i4kar' if c!='i4kar' else 'i4zlo'); [g.b(a_,q*.2,z-.36,.18,.18,.4,c) for a_ in(-.45,.45) for q in(-1,1)]
        wianek(g,0,0,4.2,3.75,.62,('i4kar','i4kre'),12,.5,.24); [zarowka(g,cos(rad(i*30))*3.86,sin(rad(i*30))*3.86,4.76,1.2,'i4zar' if i%2 else 'i4wat') for i in range(12)]; dach(g,0,0,4.8,3.9,2.4,('i4kar','i4kre'),12,4)
        g.b(0,0,7.1,.5,.5,.4,'i4zlo'); kotek(g,0,0,7.4,.9,'i4zlo')
    g.swiatlo(x,y-2.6,6.,'i4zar')
def bigtop(g,x,y,k=0):                      # wielki namiot cyrkowy z dwoma czubkami
    c=KN[k]; g.obj(); r=4.5
    wianek(g,x,y,0,r,3.2,c,16,.6); dysk(g,x,y,0,r*1.7,3.2,c[1]); wianek(g,x,y,2.7,r+.34,.6,c,16,.5,.3); dach(g,x,y,3.2,r+.34,4.2,c,16,5); g.b(x,y,7.2,1.5,1.5,1.,c[1]); dach(g,x,y,8.,1.5,1.8,c,8,3)
    g.b(x,y,9.7,.14,.14,1.8,'i4zlo'); g.b(x+.7,y,10.6,1.4,.1,.8,'i4zlo'); g.b(x+.6,y,10.8,.5,.14,.4,c[0])
    [ (g.b(x+cos(rad(a))*(r+.9),y+sin(rad(a))*(r+.9),0,.2,.2,1.,'i4zloc'),[zarowka(g,x+cos(rad(a+q*7.5))*(r+.5),y+sin(rad(a+q*7.5))*(r+.5),2.8-.12*abs(q),1.2,'i4zar' if q%2 else 'i4wat') for q in(-1,0,1)]) for a in range(0,360,30)]
    with g.at(x,y,0,45):
        g.b(0,-r-.3,0,2.8,.5,3.,'i4zlo'); g.b(0,-r-.5,0,2.2,.3,2.6,'tusz'); [g.b(q*.86,-r-.64,0,.6,.2,2.6,c[0]) for q in(-1,1)]; [g.b(q*.6,-r-.66,1.7,.3,.2,.9,c[0]) for q in(-1,1)]; g.b(0,-r-.5,3.,3.4,.4,.8,c[0]); kotek(g,0,-r-.6,3.4,1.5,'i4zlo'); [zarowka(g,-1.5+i*.6,-r-.74,3.08,1.1) for i in range(6)]; g.b(0,-r-1.6,0,1.8,2.2,.1,'i4kar')
    g.swiatlo(x+3.6,y-3.6,5.,'i4zar')
def strachy(g,x,y):                         # dom strachów: wchodzi się przez paszczę
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,0,0,8.,4.,.3,'i4gra'); g.b(0,.5,.3,7.4,2.8,5.8,'i4fioc'); g.b(0,-.2,.3,6.,2.6,5.2,'i4fio'); g.b(0,-1.,.3,4.8,1.6,4.6,'i4fio')
        g.b(0,-1.84,.3,3.6,.2,2.4,'tusz'); g.b(0,-1.7,2.7,4.2,.6,.5,'i4kar'); [g.b(-1.5+i*.6,-1.96,2.1,.36,.24,.7,'i4kre') for i in range(6)]; [g.b(q*1.3,-1.96,.3,.36,.24,.6,'i4kre') for q in(-1,1)]; g.b(0,-2.9,.1,1.9,2.6,.24,'i4wat'); g.b(0,-2.9,.3,.24,2.4,.06,'i4kar')
        for q in(-1,1):
            tarcza(g,q*1.35,-1.86,4.1,.72,.2,'i4zar','glow'); g.b(q*1.35+(.12 if q>0 else 0),-2.02,3.8,.3,.1,.62,'tusz'); g.b(q*1.3,-1.98,4.6,1.5,.2,.34,'i4fioc')
            g.b(q*2.5,-.3,5.4,1.2,1.4,1.1,'i4fio'); g.b(q*2.6,-.3,6.4,.7,.9,.9,'i4fio'); g.b(q*2.5,-1.02,5.6,.6,.1,.9,'i4wat'); g.b(q*1.5,-.2,5.4,.5,.5,.6,'i4kre'); g.b(q*1.7,-.2,5.9,.4,.4,.8,'i4krec')
            g.b(q*3.3,-1.3,.3,.9,.9,4.4,'i4graj'); dach(g,q*3.3,-1.3,4.7,.9,1.5,('i4kar','i4gra'),8,3); g.b(q*3.3,-1.78,2.4,.4,.06,.8,'i4zar','glow')
        g.b(0,-1.86,3.2,.6,.3,.4,'i4wat')
    g.swiatlo(x+2.2,y-2.2,5.,'i4wat')
def statek(g,x,y):                          # huśtawka-łódź na wielkim stojaku
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,0,0,7.6,3.4,.36,'i4desc')
        for s in(-1,1):
            for q in(-1,1):
                for i in range(8): t=i/8; g.b(q*(3.2-3.*t),s*1.35,.3+7.*t,.4,.34,.94,'i4kre' if i%2 else 'i4fio')
        g.b(0,0,7.2,1.,3.2,.6,'i4zlo'); kotek(g,0,-1.7,7.,1.1,'i4kar')
        with g.at(.9,0,0): 
            for i in range(-4,5):
                q=abs(i)/4; z=1.5+q*q*1.5+i*.16; g.b(i*.72,0,z,.76,1.7*(1-q*.4),.9,'i4kar' if i%2 else 'i4karc'); g.b(i*.72,0,z+.86,.78,1.84*(1-q*.4),.2,'i4zlo')
                if abs(i)<3: g.b(i*.72,-.1,z+1.,.5,.5,.5,('i4fioj','i4tur','i4wat','i4watb','i4zlo')[i+2]); [g.b(i*.72+s*.14,-.1,z+1.46,.14,.14,.18,('i4fioj','i4tur','i4wat','i4watb','i4zlo')[i+2]) for s in(-1,1)]
            kotek(g,3.3,0,4.2,1.1,'i4zlo'); g.b(-3.2,0,3.,.4,.4,1.2,'i4zlo')
            for q in(-1,1): [g.b(q*(2.2-2.*t/6)-.15*t,0,3.4+t*.62,.14,.14,.66,'i4metj') for t in range(6)]
    g.swiatlo(x+1.6,y-1.6,5.,'i4zar')
def kolej(g,x,y):                           # pętla kolejki górskiej z wagonikiem do góry nogami
    g.obj(); R=3.4; Z=R+1.
    with g.at(x,y,0,45):
        for q in(-1,1): 
            for i in range(9): g.b(q*3.9,0,i*.95,.3,.3,.97,'i4kre' if i%2 else 'i4turc')
            [g.b(q*3.4,0,1.2+i*2.2,1.1,.2,.2,'i4turc') for i in range(4)]
        for i in range(28):
            a=i*2*pi/28; [g.b(cos(a)*R,s*.55,Z+sin(a)*R-.3,.9 if abs(sin(a))>.7 else .34,.2,.34 if abs(sin(a))>.7 else .9,'i4kar') for s in(-1,1)]
            if i%2: g.b(cos(a)*R,0,Z+sin(a)*R-.12,.24,1.1,.24,'i4krec')
            if i%4==0: zarowka(g,cos(a)*(R+.3),-.7,Z+sin(a)*(R+.3)-.1,1.1)
        for i in range(4): [g.b(q*(3.6+i*.7),s*.55,.8+i*.1,.74,.2,.24,'i4kar') for q in(-1,1) for s in(-1,1)]
        for i,c in((-1,'i4tur'),(0,'i4kar'),(1,'i4zlo')): X=i*1.3; g.b(X,0,Z+R-1.24+abs(i)*-.24,1.1,1.1,.7,c); kotek(g,X,0,Z+R-2.+abs(i)*-.24,.62,('i4fioj','i4wat','i4kre')[i+1])
    g.swiatlo(x+1.4,y-1.4,5.,'i4zar')
def scena(g,x,y):                           # scena dyrektora: kurtyna, organy i reflektory; patrzy na kamerę
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,.4,0,11.,5.,.7,'i4karc'); g.b(0,.4,.7,10.6,4.6,.5,'i4des'); [g.b(-5.+i*1.,-2.12,.1,.5,.1,.9,'i4zlo') for i in range(11)]; [zarowka(g,-5.+i*1.,-1.7,1.2,1.2,'i4zar' if i%2 else 'i4wat') for i in range(11)]
        for i in range(3): g.b(0,-2.5-i*.5,0,3.,.6,.9-i*.3,'i4kar')
        g.b(0,2.2,1.2,9.8,.8,6.6,'i4karc')
        for i in range(11): g.b(-4.5+i*.9,1.7+(i%2)*.16,1.2,.8,.4,6.2,'i4kar' if i%2 else 'i4karc')
        for q in(-1,1):
            g.b(q*4.9,.6,1.2,1.,1.,7.,'i4zlo'); [g.b(q*4.9,.6,z,1.2,1.2,.24,'i4zloc') for z in(2.4,4.4,6.4)]; [zarowka(g,q*4.9,.04,1.6+i*.8,1.2) for i in range(8)]
            for i in range(5): g.b(q*(4.1-i*.5),1.1,7.4-i*.1-1.7+i*.3,.6,.4,2.-i*.26,'i4kar' if i%2 else 'i4karj')
            g.b(q*3.4,-1.,1.2,.7,.7,.5,'i4gra'); g.b(q*3.4,-1.2,1.6,.8,.9,.7,'i4gra'); g.b(q*3.4,-1.68,1.68,.6,.06,.54,'i4zar','glow')
        g.b(0,.9,7.9,11.,1.2,.9,'i4kar'); g.b(0,.9,8.8,11.4,1.4,.24,'i4zlo'); [g.b(-4.8+i*.96,.26,7.4-(i%2)*.24,.94,.16,.7+(i%2)*.24,'i4zlo' if i%2 else 'i4kar') for i in range(11)]
        g.b(0,.9,9.,3.6,1.,.7,'i4zlo'); kotek(g,0,.7,9.3,2.6,'i4kar',1); g.b(0,.7,11.3,2.,1.8,.2,'i4gra'); g.b(0,.7,11.5,1.3,1.2,1.2,'i4gra'); g.b(0,.7,11.6,1.36,1.26,.3,'i4kar'); [ (g.b(q*.8,.7,8.9,.2,.2,.2,'i4zar')) for q in(-1,1)]
        for i in range(7): H=1.6+abs(i-3)*.5; g.b(-1.8+i*.6,1.2,2.2,.42,.42,H,'i4zlo'); g.b(-1.8+i*.6,.98,2.5,.24,.06,.3,'tusz')
        g.b(0,.9,1.2,4.6,1.2,1.,'i4fio'); g.b(0,.2,1.8,3.6,.5,.24,'i4kre')
    g.swiatlo(x+2,y-2,8.,'i4zar')

# ---------- przy ścianach ----------
def budka(g,x,y,rot=0,co=0):                # 0 strzelnica z kaczkami, 1 kasa z biletami, 2 wata cukrowa, 3 rybki w kulach, 4 pluszaki do wygrania
    A,B=(('i4kar','i4kre'),('i4fio','i4zlo'),('i4wat','i4kre'),('i4tur','i4kre'),('i4karc','i4wat'))[co]; g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,4.8,2.9,.3,'i4desc'); g.b(0,.9,.3,4.4,.9,3.4,'i4graj'); [g.b(q*2.1,-.9,.3,.3,.3,3.5,'i4kre') for q in(-1,1)]
        [g.b(-2.+i*.5,-.9,.3,.5,.5,1.1,(A,B)[i%2]) for i in range(9)]; g.b(0,-1.,1.4,4.8,.9,.18,'i4des'); [g.b(q*2.1,0,.3,.3,1.9,1.1,A) for q in(-1,1)]
        for i in range(9): g.b(-2.32+i*.58,-.5,3.74,.58,2.4,.26,(A,B)[i%2]); g.b(-2.32+i*.58,-1.76,3.42-(i%2)*.14,.58,.14,.5+(i%2)*.14,(A,B)[i%2])
        g.b(0,.4,4.,4.6,2.,.3,(A,B)[0]); g.b(0,-.4,4.2,3.,.3,1.,'i4gra'); [zarowka(g,-1.4+i*.4,-.6,4.2,.9) for i in range(8)]; [zarowka(g,-1.4+i*.4,-.6,5.,.9,'i4wat') for i in range(8)]
        if co==0:
            for j in range(2):
                g.b(0,.3,1.9+j*.9,4.,.2,.1,'i4tur')
                for i in range(4): X=-1.4+i*.9+j*.3; g.b(X,.24,2.+j*.9,.5,.16,.34,'i4zlo'); g.b(X+.2,.24,2.26+j*.9,.28,.16,.28,'i4zlo'); g.b(X+.4,.24,2.32+j*.9,.16,.16,.1,'i4kar')
            tarcza(g,0,-.62,4.72,.42,.1,'i4kre'); tarcza(g,0,-.7,4.72,.26,.1,'i4kar'); g.b(-1.4,-1.1,1.58,1.,.16,.16,'i4metc'); g.b(-1.9,-1.1,1.5,.3,.2,.3,'i4futc')
        elif co==1:
            g.b(0,-.6,1.6,3.8,.1,2.,'i4zar','glow'); [g.b(-1.5+i*.5,-.7,1.6,.09,.08,2.,'i4zloc') for i in range(7)]; g.b(0,-.64,4.4,1.6,.06,.5,'i4kre'); [g.b(-.5+i*.3,-.7,4.46,.12,.05,.38,'i4kar') for i in range(4)]; g.b(.9,-1.2,1.58,.5,.4,.3,'i4kar'); g.b(1.,-1.5,1.2,.3,.1,.5,'i4kre')
        elif co==2:
            [ (g.b(-1.3+i*1.3,-1.,1.58,.1,.1,.8,'i4kre'),dysk(g,-1.3+i*1.3,-1.,2.1,.8,.7,('i4wat','i4watb','i4watj')[i]),dysk(g,-1.3+i*1.3,-1.,2.7,.5,.4,('i4watj','i4kre','i4wat')[i])) for i in range(3)]; dysk(g,0,.1,1.5,2.,.5,'i4metj'); dysk(g,0,.1,1.9,1.5,.4,'i4wat'); dysk(g,0,-.4,5.1,1.3,.5,'i4wat'); dysk(g,0,-.4,5.5,.9,.5,'i4watj')
        elif co==3:
            [ (dysk(g,-1.5+i*1.,-1.,1.58,.76,.6,'i4watb'),g.b(-1.5+i*1.,-1.3,1.8,.3,.3,.2,('i4kar','i4zlo','i4fio','i4wat')[i]),g.b(-1.5+i*1.,-1.,2.16,.5,.5,.06,'i4kre')) for i in range(4)]; g.b(0,.3,2.4,3.8,.4,.1,'i4des'); [dysk(g,-1.4+i*.95,.3,2.5,.6,.5,'i4watb') for i in range(4)]; g.b(-.2,-.62,4.56,1.1,.1,.4,'i4watb'); g.b(.5,-.62,4.42,.3,.1,.7,'i4watb')
        else:
            for j in range(2): 
                g.b(0,.3,1.9+j*.95,4.,.4,.1,'i4des'); [kotek(g,-1.5+i*1.,.2,2.+j*.95,.74,('i4zlo','i4watb','i4wat','i4fioj','i4kre','i4tur')[(i+j*3)%6]) for i in range(4)]
            gwiazda(g,0,-.62,4.74,.5,'i4zlo'); [ (tarcza(g,-1.+i*1.,-1.2,1.76,.3,.12,'i4kar')) for i in range(3)]
    X,Y=x+2.2*sin(rad(rot)),y-2.2*cos(rad(rot)); g.swiatlo(X,Y,4.4,'i4zar')
def krzywe(g,x,y,co=0,rot=45):              # krzywe lustro: odbicie za długie, za grube albo z rogami
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,2.6,1.2,.4,'i4zloc'); h=4.2
        for i in range(8): X=sin(i*.95+co*2)*.2; g.b(X,0,.4+i*h/8,2.2,.5,h/8+.02,'i4zlo' if i%2 else 'i4zloc'); g.b(X,-.24,.4+i*h/8,1.7,.12,h/8+.02,'i4watb'); g.b(X-.5,-.32,.4+i*h/8,.2,.04,h/8+.02,'i4watj')
        g.b(0,0,4.6,1.4,.5,.4,'i4zlo'); g.b(0,0,5.,.6,.5,.5,'i4kar'); zarowka(g,-1.1,-.2,4.6,1.2); zarowka(g,1.1,-.2,4.6,1.2)
        c='i4graj'
        if co==0: g.b(0,-.36,.6,.5,.05,2.4,c); g.b(.1,-.36,2.9,.7,.05,.9,c); [g.b(.1+q*.24,-.36,3.8,.2,.05,.4,c) for q in(-1,1)]; [g.b(.1+q*.15,-.4,3.2,.12,.04,.3,'i4zar') for q in(-1,1)]
        elif co==1: g.b(0,-.36,.6,1.5,.05,1.1,c); g.b(0,-.36,1.6,1.1,.05,.7,c); [g.b(q*.4,-.36,2.3,.26,.05,.22,c) for q in(-1,1)]; [g.b(q*.24,-.4,1.8,.2,.04,.2,'i4zar') for q in(-1,1)]
        else: g.b(0,-.36,.6,.9,.05,1.3,c); g.b(-.1,-.36,1.8,1.1,.05,1.,c); [g.b(-.1+q*.4,-.36,2.7,.18,.05,.6,'i4kar') for q in(-1,1)]; [g.b(-.1+q*.26,-.4,2.2,.24,.04,.16,'i4kar') for q in(-1,1)]; g.b(-.1,-.4,1.96,.6,.04,.1,'i4kre')
def girlanda(g,x,y,rot=0,dl=5.):            # dwa słupki w pasy i sznur żarówek
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1):
            dysk(g,q*dl/2,0,0,.9,.2,'i4metc'); [g.b(q*dl/2,0,.2+i*.5,.3,.3,.52,'i4kre' if i%2 else 'i4kar') for i in range(7)]; dysk(g,q*dl/2,0,3.7,.6,.3,'i4zlo')
        n=9
        for i in range(n):
            t=(i+.5)/n; z=3.6-.95*(1-(2*t-1)**2); g.b(-dl/2+t*dl,0,z,dl/n+.04,.1,.1,'i4gra'); g.b(-dl/2+t*dl,0,z-.36,.28,.28,.34,('i4zar','i4wat','i4turj')[i%3],'glow')
    g.swiatlo(x,y,4.,'i4zar')
def plotek(g,x,y,rot=0,dl=4.):              # barierka z kolorowych klepek zakończonych kocimi uszami
    g.obj()
    with g.at(x,y,0,rot):
        n=int(dl/.62)
        for i in range(n): X=-dl/2+(i+.5)*dl/n; c=('i4kar','i4kre','i4tur','i4kre')[i%4]; g.b(X,0,0,.44,.2,1.3,c); [g.b(X+q*.14,0,1.3,.14,.18,.2,c) for q in(-1,1)]
        g.b(0,.14,.4,dl,.12,.2,'i4zloc'); g.b(0,.14,.9,dl,.12,.2,'i4zloc')
def lampa(g,x,y):                           # latarnia z trzema kulami
    g.obj(); dysk(g,x,y,0,1.1,.3,'i4gra'); g.b(x,y,.3,.26,.26,3.4,'i4graj'); g.b(x,y,1.6,.42,.42,.16,'i4zlo')
    with g.at(x,y,0,45): g.b(0,0,3.3,2.1,.2,.2,'i4zlo'); [ (dysk(g,q*.95,0,3.44,.62,.6,'i4zar' if q else 'i4zar','glow'),g.b(q*.95,0,4.02,.3,.3,.16,'i4zlo')) for q in(-1,1)]; dysk(g,0,0,3.7,.76,.74,'i4zar','glow'); [g.b(q*.2,0,4.42,.2,.2,.26,'i4zlo') for q in(-1,1)]
    g.swiatlo(x,y,5.,'i4zar')
def strzalka(g,x,y,c='i4kar',s=1):          # neonowa strzałka z żarówkami: tędy, tędy
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,0,0,1.6,1.,.3,'i4metc'); g.b(0,.1,.2,.3,.3,2.,'i4metc'); g.b(0,0,1.9,2.8,.4,1.1,c); [g.b(s*(1.5+i*.34),0,1.5+i*.32,.36,.4,1.9-i*.64,c) for i in range(3)]; g.b(0,-.24,2.2,2.2,.06,.5,'i4kre')
        for i in range(6): zarowka(g,-1.2+i*.48,-.26,1.98,.8); zarowka(g,-1.2+i*.48,-.26,2.7,.8)
    g.swiatlo(x,y,3.,'i4zar')
def silomierz(g,x,y):                       # uderz młotem: kto dobije do dzwonka?
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,0,0,2.8,2.4,.4,'i4kar'); g.b(0,.3,.4,1.2,.6,7.4,'i4kre'); g.b(0,0,.4,.9,.5,7.2,'i4gra')
        for i in range(9): g.b(.0,-.28,.9+i*.74,.7,.06,.4,('i4suk','i4suk','i4tur','i4tur','i4zlo','i4zlo','i4wat','i4kar','i4kar')[i],'glow' if i<4 else 'plain'); [g.b(q*.56,-.02,.9+i*.74,.12,.2,.12,'i4zar','glow') for q in(-1,1)]
        dysk(g,0,.1,7.8,1.6,.3,'i4zlo'); dysk(g,0,.1,8.1,1.2,.7,'i4zlo'); g.b(0,.1,8.8,.4,.4,.3,'i4zloc'); dysk(g,0,-1.1,.4,1.2,.3,'i4met')
        with g.at(1.9,-.5,0,20): g.b(0,0,0,.2,.2,2.,'i4futc'); g.b(0,0,1.7,1.4,.7,.7,'i4kar'); [g.b(q*.6,0,1.66,.2,.78,.78,'i4zlo') for q in(-1,1)]
    g.swiatlo(x+.8,y-.8,3.6,'i4zar')
def armata(g,x,y,rot=30):                   # cyrkowa armata z gwiazdą
    g.obj()
    with g.at(x,y,0,rot):
        [ (tarcza(g,0,q*.95,.9,.86,.3,'i4zlo'),tarcza(g,0,q*1.06,.9,.5,.24,'i4kar')) for q in ()]
        for q in(-1,1): 
            for a,b in((1.7,.86),(.86,1.7),(1.36,1.36)): g.b(-.2,q*.95,.86-b/2,a,.3,b,'i4zlo')
            g.b(-.2,q*1.14,.6,.5,.12,.5,'i4kar')
        g.b(-.9,0,.4,2.2,1.1,.5,'i4karc')
        for i in range(6): X=-1.2+i*.62; Z=.9+i*.34; W=1.24+(.14 if i in(0,5) else 0); g.b(X,0,Z,.72,W,W*.94,'i4kar' if i%2==0 else 'i4kre'); g.b(X,0,Z+.12,.72,W+.12,W*.7,'i4kar' if i%2==0 else 'i4kre')
        g.b(2.28,0,3.02,.12,.9,.9,'tusz'); g.b(-1.7,0,1.2,.4,.6,.6,'i4zlo'); g.b(-2.,0,1.5,.1,.1,.6,'i4kre'); zarowka(g,-2.,0,2.1,1.1,'i4kar')
def kule(g,x,y,k=1.):                       # piramida kul armatnich
    g.obj(); 
    for a,b,z in((-.5,-.5,0),(.5,-.5,0),(-.5,.5,0),(.5,.5,0),(0,0,.72)): dysk(g,x+a*k,y+b*k,z*k,.96*k,.8*k,'i4graj' if z else 'i4gra'); g.b(x+(a-.2)*k,y+(b-.3)*k,(z+.5)*k,.2*k,.2*k,.2*k,'i4metj')
def pilka(g,x,y,k=1.,c=('i4kar','i4kre')):  # wielka piłka cyrkowa
    g.obj()
    for z,w,i in((0,.9,0),(.36,1.5,1),(.8,1.8,0),(1.3,1.5,1),(1.7,.9,0)): wianek(g,x,y,z*k,w*k*.9,.5*k,c if i==0 else c[::-1],8,w*k*.8)
    dysk(g,x,y,.8*k,2.5*k,.5*k,'i4zlo'); dysk(g,x,y,2.16*k,.5*k,.1,'i4zlo')
def podest(g,x,y,k=1.,c=('i4kar','i4zlo')): # bęben, na którym siadają zwierzaki
    g.obj(); wianek(g,x,y,0,1.3*k,1.1*k,c,12,.5*k); dysk(g,x,y,0,2.2*k,1.1*k,c[0]); dysk(g,x,y,1.1*k,2.9*k,.24*k,'i4kre'); dysk(g,x,y,1.3*k,2.3*k,.1*k,'i4kar')
def obrecz(g,x,y,rot=45):                   # płonąca obręcz na stojaku
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,2.2,1.4,.3,'i4kar'); g.b(0,0,.3,.3,.3,1.1,'i4zlo'); Z=2.9
        for i in range(16): a=i*pi/8; g.b(cos(a)*1.5,0,Z+sin(a)*1.5-.2,.44,.3,.44,'i4zlo' if i%2 else 'i4kar')
        for i in range(8): a=i*pi/4+.2; X,Zz=cos(a)*1.66,Z+sin(a)*1.66; g.b(X,-.1,Zz-.1,.4,.3,.4,'i4karj','glow'); g.b(X,-.1,Zz+.2,.24,.24,.4,'i4zar','glow')
    g.swiatlo(x,y,4.,'i4wat')
def woz(g,x,y,rot=0,co=0):                  # wóz cyrkowy z kratami; w środku tylko oczy
    g.obj(); A=('i4kar','i4tur')[co]
    with g.at(x,y,0,rot):
        for a in(-1.4,1.4):
            for q in(-1,1):
                for w,h in((1.2,.6),(.6,1.2),(.98,.98)): g.b(a,q*1.1,.62-h/2,w,.24,h,'i4zlo'); 
                g.b(a,q*1.24,.44,.36,.1,.36,A)
        g.b(0,0,.8,4.6,2.,.5,A); g.b(0,.1,1.3,4.2,1.6,2.1,'tusz'); [g.b(-1.9+i*.54,-.86,1.3,.14,.14,2.1,'i4zlo') for i in range(8)]; [g.b(q*2.1,0,1.3,.3,1.9,2.1,A) for q in(-1,1)]
        for i in range(8): g.b(-2.18+i*.62,0,3.4,.62,2.3,.4,(A,'i4kre')[i%2])
        g.b(0,0,3.8,4.2,1.6,.4,A); g.b(0,0,4.2,3.,.9,.24,'i4zlo'); [g.b((-.7,.8)[co]+q*.26,-.74,2.2,.2,.08,.34,('i4zar','i4wat')[co],'glow') for q in(-1,1)]; g.b((-.7,.8)[co],-.74,1.8,.5,.08,.12,'i4kre')
        g.b(2.9,0,.7,1.4,.2,.2,'i4futc')
def wycinanka(g,x,y,co=0):                  # tablica do zdjęć z dziurą na głowę
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,0,0,2.8,.3,4.,('i4watb','i4zlo')[co]); g.b(0,.5,0,.3,1.,.24,'i4futc'); g.b(0,-.18,0,2.8,.06,.7,('i4tur','i4kar')[co]); [g.b(q*1.4,0,0,.2,.4,4.1,'i4kar') for q in(-1,1)]; g.b(0,0,4.,3.,.4,.24,'i4kar')
        g.b(0,-.18,2.5,1.,.08,1.,'tusz')
        if co==0: g.b(0,-.2,1.2,1.3,.08,1.3,'i4ski'); [g.b(q*.95,-.2,1.9,.7,.08,.5,'i4ski') for q in(-1,1)]; g.b(0,-.24,.6,1.1,.08,.7,'i4gra'); [g.b(q*1.05,-.24,2.3,.3,.08,.5,'i4ski') for q in(-1,1)]
        else: g.b(0,-.2,1.3,.9,.08,1.2,'i4wat'); g.b(.1,-.24,.7,1.1,.08,.8,'i4tur'); g.b(.5,-.24,.4,.9,.08,.5,'i4tur'); g.b(1.,-.24,.5,.3,.08,.9,'i4turj'); [g.b(q*.24,-.28,1.8,.3,.06,.3,'i4fio') for q in(-1,1)]
def organy(g,x,y):                          # katarynka parowa
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,0,0,3.6,1.8,.4,'i4zloc'); g.b(0,0,.4,3.2,1.5,1.7,'i4fio'); g.b(0,-.8,.7,2.6,.1,1.1,'i4kre'); [tarcza(g,q*.8,-.86,1.25,.36,.08,'i4kar') for q in(-1,1)]; g.b(0,-.9,1.7,2.8,.5,.2,'i4kre'); [g.b(-1.2+i*.34,-.96,1.88,.14,.3,.08,'tusz') for i in range(8)]
        for i in range(7): H=1.3+(3-abs(i-3))*.45; g.b(-1.26+i*.42,.1,2.1,.34,.34,H,'i4zlo'); g.b(-1.26+i*.42,-.1,2.4,.2,.06,.26,'tusz'); g.b(-1.26+i*.42,.1,2.1+H,.44,.44,.14,'i4kar')
        dysk(g,-.42,.1,4.8,.6,.4,'i4krec'); dysk(g,.6,.1,4.6,.8,.5,'i4krec')
def balony(g,x,y,k=1.,z0=0):                # pęk balonów przywiązany do ciężarka
    g.obj(.5 if z0==0 else .3); g.b(x,y,0,.6*k,.6*k,.4*k,'i4metc')
    for i,(a,b,h,c) in enumerate(((0,0,3.6,'i4kar'),(.75,-.3,2.9,'i4zlo'),(-.7,-.3,3.,'i4tur'),(.2,.7,2.7,'i4fio'),(-.4,-.8,2.3,'i4wat'))):
        X,Y=x+a*k,y+b*k; g.b(x+a*k*.5,y+b*k*.5,.4*k,.07,.07,h*k*.8,'i4kre'); dysk(g,X,Y,h*k-.4*k,.9*k,.9*k,c); dysk(g,X,Y,h*k-.55*k,.5*k,.2*k,c); g.b(X-.2*k,Y-.42*k,h*k+.1*k,.18*k,.08,.24*k,'i4kre')
def lawka(g,x,y,rot=0):
    g.obj()
    with g.at(x,y,0,rot): [ (g.b(q*1.2,0,0,.24,.9,.7,'i4zloc'),g.b(q*1.2,.4,.7,.24,.2,.9,'i4zloc')) for q in(-1,1)]; [g.b(0,-.3+i*.32,.7,3.,.28,.14,('i4kar','i4kre','i4kar')[i]) for i in range(3)]; [g.b(0,.44,1.+i*.34,3.,.14,.28,('i4kre','i4kar')[i]) for i in range(2)]; g.b(.7,-.1,.84,.6,.5,.7,'i4kre'); g.b(.7,-.1,1.5,.7,.6,.24,'i4kar'); g.b(.7,-.1,1.7,.5,.4,.2,'i4zar')
def beczka(g,x,y,k=1.,c='i4tur'): g.obj(); dysk(g,x,y,0,1.2*k,.3*k,c); dysk(g,x,y,.3*k,1.36*k,.24*k,'i4zlo'); dysk(g,x,y,.5*k,1.4*k,.5*k,c); dysk(g,x,y,1.*k,1.36*k,.24*k,'i4zlo'); dysk(g,x,y,1.2*k,1.2*k,.24*k,c); dysk(g,x,y,1.4*k,.9*k,.08,'i4kre')
def skrzynka(g,x,y,k=1.,co=0):              # skrzynka: rakiety, popcorn albo pluszaki
    g.obj()
    with g.at(x,y,0,12): 
        g.b(0,0,0,1.6*k,1.3*k,1.1*k,'i4desc'); [g.b(q*.6*k,0,0,.2*k,1.4*k,1.14*k,'i4des') for q in(-1,1)]
        if co==0: [ (g.b(a*k,b*k,.6*k,.3*k,.3*k,1.3*k,c),g.b(a*k,b*k,1.86*k,.18*k,.18*k,.3*k,'i4kre')) for a,b,c in((-.4,0,'i4kar'),(.05,.2,'i4tur'),(.42,-.1,'i4zlo'),(0,-.34,'i4fio'))]
        elif co==1: g.b(0,0,1.*k,1.4*k,1.1*k,.3*k,'i4kre'); g.b(-.1*k,.1*k,1.26*k,.9*k,.7*k,.26*k,'i4zar'); g.b(.3*k,-.2*k,1.26*k,.4*k,.4*k,.2*k,'i4kre')
        else: kotek(g,-.3*k,0,.9*k,.8*k,'i4wat'); kotek(g,.44*k,-.1*k,.8*k,.7*k,'i4watb')
def kupka(g,x,y,k=1.):                      # góra rozsypanego popcornu
    g.obj(); dysk(g,x,y,0,2.*k,.34*k,'i4kre'); dysk(g,x+.1*k,y,.3*k,1.4*k,.3*k,'i4zar'); dysk(g,x,y,.56*k,.8*k,.3*k,'i4kre'); [g.b(x+cos(i*1.1)*.9*k,y+sin(i*1.1)*.8*k,.2*k,.3*k,.3*k,.3*k,'i4zar' if i%2 else 'i4kre') for i in range(6)]
    with g.at(x+.9*k,y-.7*k,0,30): g.b(0,0,0,1.*k,.7*k,.6*k,'i4kar'); [g.b(q*.3*k,0,-.0,.16*k,.74*k,.62*k,'i4kre') for q in(-1,1)]
def laska(g,x,y,k=1.):                      # cukrowa laska wbita w ziemię
    g.obj(); [g.b(x,y,i*.34*k,.36*k,.36*k,.36*k,'i4kre' if i%2 else 'i4kar') for i in range(6)]; [g.b(x+(.1+i*.28)*k,y,(2.04+(.2 if i in(1,2) else 0))*k,.36*k,.36*k,.4*k,'i4kar' if i%2 else 'i4kre') for i in range(4)]; g.b(x+1.*k,y,1.7*k,.34*k,.34*k,.4*k,'i4kar')
def choragiewki(g,x,y,k=1.): 
    g.obj(); g.b(x,y,0,.9*k,.7*k,.3*k,'i4metc'); [ (g.b(x+a*k,y+b*k,.2*k,.1,.1,h*k,'i4zloc'),g.b(x+(a+.36)*k,y+b*k,(h-.4)*k,.7*k,.08,.5*k,c)) for a,b,h,c in((0,0,2.3,'i4kar'),(-.4,.1,1.7,'i4tur'),(.35,-.2,1.5,'i4zlo'))]
def labedz(g,x,y,rot=30):                   # łódka-łabędź z tunelu miłości
    g.obj()
    with g.at(x,y,-.3,rot,1.05):
        g.b(0,0,0,3.6,2.2,.8,'i4watj'); g.b(-.2,0,.7,3.,2.4,.5,'i4kre'); g.b(-.2,0,1.,2.,1.4,.24,'i4kar'); g.b(-1.7,0,.8,.8,1.6,1.2,'i4kre'); g.b(-2.,0,1.6,.5,1.,.9,'i4kre')
        for i in range(5): g.b(1.6+(.24,.4,.36,.2,0)[i],0,.8+i*.5,.6,.6,.54,'i4kre')
        g.b(1.8,0,3.2,1.,.8,.7,'i4kre'); g.b(2.5,0,3.2,.6,.4,.34,'i4kar'); [g.b(2.,q*.42,3.5,.18,.06,.2,'tusz') for q in(-1,1)]; [g.b(1.5,q*.24,3.86,.24,.2,.3,'i4kre') for q in(-1,1)]
        kotek(g,-.7,-.3,1.2,.8,'i4fioj'); kotek(g,-.7,.45,1.2,.8,'i4tur'); g.b(-.7,.1,2.4,.4,.2,.36,'i4kar')
    g.swiatlo(x,y,3.6,'i4wat')
def kaczka(g,x,y,c='i4zlo'): g.obj(.3); g.b(x,y,-.1,1.,.8,.5,c); g.b(x-.4,y,.3,.4,.6,.24,c); g.b(x+.24,y,.36,.56,.56,.5,c); g.b(x+.6,y,.46,.26,.3,.14,'i4kar'); g.b(x+.36,y-.3,.6,.12,.05,.14,'tusz'); g.b(x,y,-.06,1.6,1.3,.06,'i4kre')
def pianka(g,x,y): g.obj(.3); [g.b(x+a,y+b,0,w,w*.8,.12+w*.1,'i4kre') for a,b,w in((0,0,.7),(.5,.2,.4),(-.4,.3,.5))]

# ---------- pechowa aleja ----------
MGL=('i4watb','i4metj','i4turj')
def rozbite(g,x,y,rot=45,co=0):             # stłuczone lustro w ozdobnej ramie: pajęczyna pęknięć, brakujący kawałek leży pod spodem
    g.obj(); R_=('i4fio','i4tur','i4kar')[co]; C=('i4fioc','i4turc','i4karc')[co]
    with g.at(x,y,0,rot):
        g.b(0,.1,0,3.4,1.4,.36,C); g.b(0,0,.36,3.,.9,.3,R_)
        g.b(0,.1,.6,3.1,.5,3.9,R_); g.b(0,.1,4.4,2.3,.5,.5,R_); g.b(0,.1,4.8,1.2,.5,.4,R_); g.b(0,-.05,5.05,.7,.6,.7,'i4zlo'); [ (g.b(q*1.5,-.1,.9+i*1.15,.42,.6,.5,'i4zlo')) for q in(-1,1) for i in range(4)]
        g.b(0,-.2,.95,2.3,.1,3.3,'i4gra'); g.b(0,-.2,4.2,1.5,.1,.4,'i4gra')
        # kawałki szkła: każdy trochę inaczej odbija
        for a,b,w,h,c in((-.66,1.05,.86,.9,0),(.42,1.,1.1,.6,1),(-.72,2.1,.74,.8,2),(-.1,1.9,.46,.7,0),(.74,1.75,.62,.9,2),(-.5,3.05,1.1,.66,1),(.62,2.8,.86,.5,0),(.2,3.45,.9,.5,2),(-.5,3.85,.7,.34,0),(.36,4.1,.7,.36,1)): g.b(a,-.28,b,w,.1,h,MGL[(c+co)%3]); g.b(a-w*.24,-.35,b+h*.18,.12,.04,h*.62,'i4kre')
        g.b(.1,-.36,2.55,.3,.06,.3,'i4kre')
        for a,b,w,k in((-.5,-1.1,.7,20),(.5,-.9,.5,-30),(.1,-1.4,.4,60),(1.,-1.3,.34,10)):
            with g.at(a,b,0,k): g.b(0,0,.02,w,.44,.1,MGL[co]); g.b(-w*.1,0,.12,w*.4,.1,.03,'i4kre')
    g.swiatlo(x+1.6*sin(rad(rot)),y-1.6*cos(rad(rot)),2.6,('i4watb','i4turj','i4wat')[co])
def drabina(g,x,y,rot=0,co=0):              # rozstawiona drabina malarza, na szczycie wiadro, które zaraz spadnie
    g.obj(); D,C=(('i4futj','i4fut'),('i4zlo','i4zloc'))[co]
    with g.at(x,y,0,rot):
        H=5.4
        for s in(-1,1):
            n=9
            for i in range(n):
                t=(i+.5)/n
                for q in(-1,1): g.b(q*(1.05-.34*t),s*(1.3*(1-t)+.12),i*H/n,.26,.3,H/n+.03,D if s<0 else C)
                if i%2==1 and s<0 or i%3==1 and s>0: g.b(0,s*(1.3*(1-t)+.12),i*H/n+.1,1.8-.6*t,.34,.2,C if s<0 else D)
        g.b(0,0,H,1.7,.9,.22,D); g.b(0,0,H+.22,1.4,.7,.1,'i4kar')
        dysk(g,.2,-.05,H+.32,.9,.8,'i4metj'); dysk(g,.2,-.05,H+1.06,1.,.12,'i4suk'); g.b(.44,-.5,H+.5,.24,.1,.6,'i4suk'); g.b(.3,-.52,H+.3,.14,.08,.7,'i4suk')
        [g.b(q*.78,0,2.,.08,2.,.08,'i4met') for q in(-1,1)]
    dysk(g,x+.9,y-1.3,0,1.3,.06,'i4suk'); dysk(g,x+1.5,y-.9,0,.6,.06,'i4suk')
def parasol(g,x,y,co=0,k=1.,prz=22):        # otwarty parasol porzucony na ziemi (otwarty pod dachem przynosi pecha, więc tu dachu nie ma)
    A,B=(('i4fio','i4kre'),('i4kar','i4gra'),('i4tur','i4kre'),('i4fioc','i4suk'),('i4wat','i4kre'))[co]; g.obj()
    # czasza: kolejne wianki coraz węższe, stoi na brzegu i na czubku rączki
    with g.at(x,y,0,co*37):
        for i in range(6):
            r=(2.1-i*.36)*k; z=(1.1+i*.3+(0 if i else -.1))*k
            for j in range(10):
                with g.at(0,0,z+0,j*36+18): g.b(r-.2*k,0,-(.16*k if i==0 and j%2 else 0),.44*k,2*r*math.tan(pi/10)+.03,.34*k,A if j%2 else B)
        dysk(g,0,0,2.86*k,.7*k,.16*k,A); g.b(0,0,3.*k,.16*k,.16*k,.6*k,'i4zlo')
        g.b(0,0,0,.16*k,.16*k,1.8*k,'i4metc'); g.b(.3*k,0,0,.6*k,.18*k,.2*k,'i4futc'); g.b(.6*k,0,.1*k,.18*k,.18*k,.5*k,'i4futc')
def trzynastka(g,x,y,co=0):                 # szyld z żarówek: 13, podkowa do góry nogami, czarny kot, pęknięte serce
    g.obj()
    with g.at(x,y,0,45):
        dysk(g,0,0,0,1.4,.3,'i4gra'); g.b(0,0,.2,.3,.3,2.8,'i4metc'); g.b(0,0,2.8,2.7,.36,2.6,'i4gra'); [g.b(q*1.35,0,2.7,.16,.44,2.8,('i4fio','i4tur','i4kar','i4wat')[co]) for q in(-1,1)]; g.b(0,0,5.4,2.86,.44,.16,('i4fio','i4tur','i4kar','i4wat')[co]); Z=4.1; f=-.22
        c=('i4zar','i4turj','i4fioj','i4karj')[co]
        def n(a,b,w,h,k=c): g.b(a,f,Z+b-h/2,w,.1,h,k,'glow')
        if co==0: n(-.7,0,.3,1.7); n(-.92,.56,.24,.3); n(.4,.7,1.,.3); n(.4,0,.8,.28); n(.4,-.7,1.,.3); n(.84,.35,.3,.6); n(.84,-.35,.3,.6)
        elif co==1: n(0,.66,1.1,.34); [ (n(q*.6,.1,.34,1.1),n(q*.5,-.62,.34,.5)) for q in(-1,1)]; [n(q*.6,.3,.12,.12,'i4gra') for q in(-1,1)]
        elif co==2: n(0,-.2,1.4,.9); n(0,-.2,1.1,1.1); [ (n(q*.5,.56,.36,.5),n(q*.32,-.1,.26,.3,'i4zar')) for q in(-1,1)]
        else: [n(q*.44,.3,.7,.7) for q in(-1,1)]; n(0,-.1,1.1,.6); n(0,-.56,.56,.5); n(.06,.1,.14,.4,'i4gra'); n(-.08,-.2,.14,.4,'i4gra'); n(.06,-.54,.14,.4,'i4gra')
    g.swiatlo(x,y,4.,('i4zar','i4tur','i4fioj','i4kar')[co])
def podkowa(g,x,y):                         # olbrzymia podkowa wisi do góry nogami i całe szczęście z niej wycieka
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,0,0,3.4,1.7,.4,'i4fioc'); g.b(0,0,.4,2.9,1.3,.3,'i4fio')
        for i in range(13):
            a=rad(-32+i*244/12); X,Z=cos(a)*1.75,2.95+sin(a)*1.95
            with g.at(X,0,0,0): g.b(0,0,Z-.34,.86,.8,.72,'i4met' if i%2 else 'i4metj'); 
            if i%2==0 and 0<i<12: g.b(X,-.42,Z-.1,.24,.1,.24,'i4gra')
        [g.b(q*1.42,0,.7,.9,.9,1.2,'i4metc') for q in(-1,1)]
        [g.b(q*1.42,-.1,1.4-j*.3,.3-.05*j,.96,.3,'i4zar','glow') for q in(-1,1) for j in range(3)]
        dysk(g,-1.5,-1.2,0,1.1,.08,'i4zar','glow'); dysk(g,1.5,-1.2,0,.8,.08,'i4zar','glow'); g.b(0,-.44,4.7,1.3,.1,.5,'i4kar'); g.b(0,-.5,4.82,.9,.06,.24,'i4kre')
    g.swiatlo(x+1,y-1,3.2,'i4zar')
def solniczka(g,x,y,k=1.):                  # wielka solniczka leży na boku i wszystko się wysypało
    g.obj()
    with g.at(x,y,0,30,k):
        for i in range(6): g.b(-1.9+i*.5,0,.0,.52,1.5+.1*(i%2),1.5,'i4watb' if i%2 else 'i4metj'); g.b(-1.9+i*.5,-.0,.1,.52,1.76,1.2,'i4watb' if i%2 else 'i4metj')
        g.b(-2.3,0,.1,.3,1.4,1.3,'i4watb'); g.b(1.3,0,0,.6,1.8,1.7,'i4met'); g.b(1.7,0,.2,.3,1.4,1.3,'i4metc'); [g.b(1.88,a*.36,.5+b*.4,.06,.18,.18,'i4gra') for a in(-1,0,1) for b in(0,1)]
        g.b(-.6,-.9,.4,1.,.06,.7,'i4kar'); g.b(-.6,-.94,.56,.5,.04,.4,'i4kre'); g.b(-.4,-.7,1.5,2.4,.2,.05,'i4kre')
        for i in range(7): r=1.7-i*.24; dysk(g,3.,.0,i*.17,2*r,.2,'i4kre' if i%3 else 'i4metj')
        [g.b(2.2+cos(i*1.7)*(1.6+i%3*.3),sin(i*1.7)*(1.6+i%3*.3),0,.2,.2,.14,'i4kre') for i in range(12)]
def kocur(g,x,y,co=0):                      # czarny kot siedzi na skrzynce i patrzy; zawsze jest o jeden krok od przebiegnięcia drogi
    g.obj()
    with g.at(x,y,0,(20,62,45)[co]):
        D=('i4fut','i4fioc','i4turc')[co]; J=('i4futj','i4fio','i4tur')[co]
        g.b(0,0,0,2.1,1.9,1.5,D); [g.b(0,-.98,.1+i*.5,2.14,.08,.36,J) for i in range(3)]; [g.b(q*.94,-1.,0,.22,.12,1.5,D) for q in(-1,1)]; g.b(0,0,1.5,2.3,2.1,.16,J)
        z=1.66; K='i4gra'; g.b(0,.2,z,1.3,1.2,1.,K); g.b(0,.1,z+.9,1.04,.9,.6,K); [g.b(q*.32,-.6,z,.36,.44,.3,'i4graj') for q in(-1,1)]; g.b(0,-.36,z+.2,.8,.2,.9,'i4graj')
        kotek(g,0,-.1,z+1.4,1.35,K,1); [g.b(1.1+.14*i,.5-.1*i,z-.5+i*.34 if i else z-.9,.3,.3,.5,K) for i in range(5)]; g.b(0,-.52,z+1.3,.9,.14,.16,'i4kar'); g.b(0,-.6,z+1.12,.24,.12,.24,'i4zlo')
    g.swiatlo(x+.8,y-.8,1.4,'i4zar')
def slupki(g,x,y,rot=0,dl=4.):              # barierki w pasy: „uwaga, świeży pech”
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1):
            for s in(-1,1): g.b(q*dl/2,s*.36,0,.24,.24,.8,'i4metc'); g.b(q*dl/2,s*.2,.7,.24,.24,.9,'i4metc')
            zarowka(g,q*dl/2,0,2.1,1.5,'i4karj'); g.b(q*dl/2,0,1.5,.3,.36,.6,'i4gra')
        for z,h in((.6,.34),(1.24,.5)):
            n=9
            for i in range(n): g.b(-dl/2+(i+.5)*dl/n,0,z,dl/n+.02,.16,h,'i4kre' if (i+(z>1))%2 else 'i4fio')
        with g.at(0,-.14,1.1,0): g.b(0,0,0,1.1,.12,.8,'i4zlo'); g.b(-.26,-.08,.16,.12,.04,.5,'i4gra'); g.b(.18,-.08,.54,.36,.04,.12,'i4gra'); g.b(.18,-.08,.34,.3,.04,.1,'i4gra'); g.b(.18,-.08,.14,.36,.04,.12,'i4gra'); g.b(.32,-.08,.2,.1,.04,.4,'i4gra')
def fontanna(g,x,y):                        # studnia życzeń z kotem, któremu odpadła machająca łapa; zamiast wody zwiędłe koniczyny
    g.obj(); wianek(g,x,y,0,2.7,.8,('i4fio','i4tur'),12,.5); dysk(g,x,y,0,4.8,.5,'i4suk'); dysk(g,x,y,.5,2.4,.5,'i4fioc'); 
    with g.at(x,y,1.,45):
        g.b(0,0,0,1.9,1.6,1.8,'i4kre'); kotek(g,0,-.1,1.7,2.1,'i4kre'); g.b(0,-.2,1.6,1.7,1.7,.24,'i4kar'); g.b(1.1,-.1,1.5,.5,.5,.5,'i4kre'); g.b(1.1,-.1,2.,.3,.3,.12,'i4gra'); g.b(-.9,-.6,.4,.5,.6,.5,'i4kre')
        g.b(0,-.86,.6,.9,.1,.9,'i4suk'); [g.b(a,-.93,b,.3,.06,.3,'i4turj') for a,b in((-.2,1.06),(.2,1.06),(-.2,.72),(.2,.72))]
        g.b(.3,-.96,2.5,.12,.05,.5,'i4gra'); g.b(.44,-.96,2.4,.3,.05,.1,'i4gra') # pęknięcie na policzku
        with g.at(1.9,-1.1,-.5,30): g.b(0,0,0,.5,1.5,.5,'i4kre'); g.b(0,-.8,0,.66,.5,.6,'i4kre'); g.b(0,.76,.1,.3,.06,.3,'i4gra')
    for i in range(9): a=i*.7+.3; r=1.35+i%3*.4; [g.b(x+cos(a)*r+u*.16,y+sin(a)*r+v*.16,.5,.28,.28,.12,'i4turj' if i%2 else 'i4sukc') for u,v in((-1,0),(1,0),(0,1),(0,-1))[:3 if i%3 else 4]]
    g.swiatlo(x,y,5.,'i4turj')

# ---------- drobiazgi pod nogami ----------
KF=('i4kar','i4zlo','i4tur','i4wat','i4fioj','i4kre')
def konfetti(g,x,y,k=0): g.obj(.3); [g.b(x+(((i*37+k*13)%17)-8)*.09,y+(((i*53+k*29)%17)-8)*.09,0,.14 if i%2 else .2,.2 if i%2 else .12,.04,KF[(i+k)%6]) for i in range(9)]
def prazona(g,x,y,k=0): g.obj(.3); [ (g.b(x+(((i*31+k*7)%11)-5)*.12,y+(((i*43+k*11)%11)-5)*.12,0,.22,.2,.18,'i4kre'),g.b(x+(((i*31+k*7)%11)-5)*.12+.08,y+(((i*43+k*11)%11)-5)*.12,.08,.12,.12,.14,'i4zar')) for i in range(4)]
def bilet(g,x,y,k=0):
    g.obj(.3)
    for i in range(2):
        with g.at(x+((i*5+k)%3-1)*.3,y+((i*7+k)%3-1)*.3,0,(i*47+k*31)%90): g.b(0,0,.02+i*.02,.6,.3,.04,('i4kre','i4wat')[(i+k)%2]); g.b(.1,0,.06+i*.02,.12,.2,.02,'i4kar')
def serpentyna(g,x,y,k=0): g.obj(.3); c=KF[k%6]; [g.b(x-.7+i*.24,y+sin(i*1.3+k)*.26,0,.26,.16,.07,c) for i in range(7)]
def cukierek(g,x,y,k=0):
    g.obj(.3); c=KF[k%5]
    with g.at(x,y,0,k*50+15): dysk(g,0,0,0,.44,.26,c); [g.b(q*.34,0,.04,.24,.3,.16,'i4kre') for q in(-1,1)]
def odlam(g,x,y,k=0):                       # odłamki lustra
    g.obj(.3)
    for i in range(2+k%2):
        with g.at(x+((i*5+k)%3-1)*.42,y+((i*7+k*3)%3-1)*.38,0,(i*67+k*41)%90): w=.62-.14*i; g.b(0,0,0,w,w*.6,.06,MGL[(i+k)%3]); g.b(w*.2,w*.3,0,w*.5,w*.5,.06,MGL[(i+k)%3]); g.b(-w*.1,0,.06,w*.5,.08,.02,'i4kre')
def listek(g,x,y,k=0):                      # koniczyna: zawsze trzy listki, czwartego nie ma
    g.obj(.3)
    for j in range(1+k%3):
        X,Y=x+((j*5+k)%3-1)*.5,y+((j*4+k*2)%3-1)*.5; c=('i4suk','i4tur','i4sukc')[(j+k)%3]; g.b(X+.05,Y-.2,0,.08,.4,.06,'i4sukc')
        for a in(0,1,2): b=rad(90+a*120+k*25); g.b(X+cos(b)*.2,Y+sin(b)*.2,.03,.28,.28,.1,c)
        g.b(X,Y,.12,.12,.12,.03,'i4turj')
def sol(g,x,y,k=0): g.obj(.3); [g.b(x+(((i*31+k*7)%13)-6)*.11,y+(((i*43+k*11)%13)-6)*.09,0,.12+.08*(i%3==0),.12,.07+.05*(i%2),'i4kre' if i%3 else 'i4metj') for i in range(11)]
def wejscie(g,x,y):                         # brama: dwie wieżyczki, łuk z żarówek i szczerzący się kocur na środku
    g.obj(); y+=1.8
    for q in(-1,1):
        X=x+q*4.3; dysk(g,X,y,0,2.3,.4,'i4karc'); wianek(g,X,y,.4,.95,4.8,('i4kar','i4kre'),8,.4); g.b(X,y,.4,1.4,1.4,4.8,'i4kre'); wianek(g,X,y,4.9,1.2,.5,('i4zlo','i4kar'),8,.4,.2); dach(g,X,y,5.4,1.25,2.,('i4kar','i4kre'),8,3); g.b(X,y,7.3,.12,.12,.9,'i4zlo'); g.b(X+.4,y,7.8,.8,.08,.5,'i4tur'); g.swiatlo(X,y-1.4,4.4,'i4zar')
        zarowka(g,X,y-1.06,2.,1.4); zarowka(g,X,y-1.06,3.4,1.4,'i4wat')
    for i in range(-5,6): z=5.5+1.3*(1-(i/5.5)**2); g.b(x+i*.68,y,z,.72,.5,.7,'i4fio' if i%2 else 'i4fioc'); zarowka(g,x+i*.68,y-.32,z+.2,1.1,'i4zar' if i%2 else 'i4wat')
    g.b(x,y-.1,6.9,2.4,1.,1.7,'i4kar'); g.b(x,y-.1,7.1,2.8,.9,1.2,'i4kar'); [ (g.b(x+q*.8,y-.1,8.6,.7,.7,.6,'i4kar'),g.b(x+q*.8,y-.1,9.1,.36,.5,.4,'i4kar'),g.b(x+q*.56,y-.64,7.7,.5,.1,.5,'i4zar','glow'),g.b(x+q*.5,y-.7,7.74,.2,.06,.4,'tusz')) for q in(-1,1)]; g.b(x,y-.64,7.06,1.7,.1,.44,'i4kre'); [g.b(x-.6+i*.4,y-.7,7.06,.06,.06,.44,'tusz') for i in range(4)]
ZIE=('i4zie i4ziec i4ziej i4des i4desc i4kar i4kre i4tur i4gra i4zlo i4suk i4fioc i4mur','i4des i4desc i4kar i4kre i4tur i4gra i4zlo i4suk i4fioc','i4gra','i4graj',['swiatlo','i4zar','i4wat','i4tur'],'i4wat i4karj')
BIOM=dict(wejscie=wejscie,fuga='i4desc',kreska='i4graj')
def atlas(rz):
    o=lambda f,*a:lambda g,x,y:f(g,x,y,*a)
    rz('drzewo',o(namiot,5.6,0),o(namiot,6.6,1),o(namiot,7.8,2),o(namiot,8.6,0),o(wata,5.4),o(wata,6.8,('i4watb','i4kre')),o(wata,8.),o(lizak,5.8),o(lizak,7.2,('i4fio','i4watj')),o(maszt,8.2,0))
    rz('niski',o(puszek,.9,('i4fioc','i4fio')),o(puszek,1.25,('i4fioc','i4fio')),o(puszek,1.05,('i4graj','i4fioc')),o(puszek,.8),o(puszek,1.15),o(puszek,.95,('i4watb','i4kre')),o(kupka,.8),o(beczka,.9),o(skrzynka,.9,1),o(laska,1.),o(choragiewki,.9))
    rz('namiot',o(namiot,5.,3)); rz('wata',o(wata,4.4)); rz('lizak',o(lizak,4.),o(lizak,4.8,('i4tur','i4kre'))); rz('maszt',o(maszt,6.,1))
    rz('mlyn',mlyn); rz('karuzela',o(karuzela,1.)); rz('bigtop',o(bigtop,0)); rz('strachy',strachy); rz('statek',statek); rz('kolej',kolej); rz('tron',scena); rz('fontanna',fontanna)
    rz('budka',*[o(budka,r,c) for r,c in((0,0),(90,1),(45,2),(0,3),(90,4))]); rz('lustro',*[o(krzywe,c,r) for c,r in((0,45),(1,20),(2,70))]); rz('girX',o(girlanda,0)); rz('girY',o(girlanda,90)); rz('plotX',o(plotek,0)); rz('plotY',o(plotek,90))
    rz('lampa',lampa); rz('strzalka',o(strzalka),o(strzalka,'i4tur',-1)); rz('silomierz',silomierz); rz('armata',o(armata,20),o(armata,-60)); rz('kule',o(kule,1.)); rz('pilka',o(pilka,1.),o(pilka,.8,('i4tur','i4kre'))); rz('podest',o(podest,1.),o(podest,.8,('i4tur','i4kre')))
    rz('obrecz',o(obrecz,45)); rz('woz',o(woz,0,0)); rz('wycinanka',o(wycinanka,0),o(wycinanka,1)); rz('organy',organy); rz('balony',o(balony,1.1)); rz('lawka',o(lawka,0),o(lawka,60)); rz('beczka',o(beczka,1.),o(beczka,1.1,'i4kar')); rz('skrzynka',o(skrzynka,1.1,0),o(skrzynka,1.1,1),o(skrzynka,1.1,2)); rz('kupka',o(kupka,1.2)); rz('laska',o(laska,1.3))
    rz('labedz',labedz,dz=.45); rz('kaczka',o(kaczka),o(kaczka,'i4kre'),o(kaczka,'i4tur'),dz=.45); rz('pianka',pianka,dz=.45); rz('laseczka',lambda g,x,y:(laska(g,x,y,.5),g.typ(.3)))
    rz('rozbite',*[o(rozbite,r,c) for r,c in((45,0),(15,1),(75,2))]); rz('drabina',*[o(drabina,r,c) for r,c in((20,0),(100,1))]); rz('parasol',o(parasol,0),o(parasol,1),o(parasol,2),o(parasol,3,.8)); rz('solniczka',o(solniczka,1.)); rz('kocur',*[o(kocur,c) for c in (0,2)]); rz('trzynastka',*[o(trzynastka,c) for c in range(3)]); rz('podkowa',podkowa); rz('sznurX',o(slupki,0)); rz('sznurY',o(slupki,90))
    rz('konfetti',*[o(konfetti,k) for k in range(5)]); rz('prazona',*[o(prazona,k) for k in range(3)]); rz('bilet',*[o(bilet,k) for k in range(3)]); rz('serpentyna',*[o(serpentyna,k) for k in range(5)]); rz('cukierek',*[o(cukierek,k) for k in range(5)]); rz('odlam',*[o(odlam,k) for k in range(5)]); rz('listek',*[o(listek,k) for k in range(5)]); rz('sol',*[o(sol,k) for k in range(3)])
