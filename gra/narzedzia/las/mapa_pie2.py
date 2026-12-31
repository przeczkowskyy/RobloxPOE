# Piekło 2: kuźnie (CINDER FORGES). Kratownice nad lawą, piece z pyszczkami, rury z zaśniedziałej miedzi, łańcuchy, wózki, kowadła i pola wbitych mieczy.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
sin,cos,pi=math.sin,math.cos,math.pi
def rad(a): return math.radians(a)
def dysk(g,x,y,z,w,h,c,kind='plain'):     # okrągła warstwa, w = średnica
    g.b(x,y,z,w,w*.5,h-.03,c,kind); g.b(x,y,z,w*.5,w,h-.015,c,kind); g.b(x,y,z,w*.8,w*.8,h,c,kind)
def tarcza(g,x,y,z,r,gr,c,kind='plain'):  # krąg stojący przodem do -y, środek na wysokości z
    for a,b in((2,1),(1,2),(1.6,1.6)): g.b(x,y,z-b*r/2,a*r,gr,b*r,c,kind)
def zuzel(g,x,y,k=1.):                    # okruchy pod rzeczą
    g.b(x,y,0,2.3*k,1.5*k,.2*k,'i2zuzj'); g.b(x+.2*k,y-.1*k,0,1.5*k,2.2*k,.18*k,'i2zuzj'); g.b(x-.5*k,y-.5*k,.18*k,.5*k,.4*k,.16*k,'i2zuz')
def plomien(g,x,y,z,k=1.):
    g.b(x,y,z,.4*k,.4*k,.3*k,'i2law','glow'); g.b(x,y,z+.12*k,.28*k,.28*k,.5*k,'i2zar','glow'); g.b(x+.03*k,y,z+.58*k,.13*k,.13*k,.26*k,'i2zarj','glow')
def para(g,x,y,z,k=1.,n=3):               # kłąb pary idzie w górę
    for i in range(n): g.b(x+((i%2)-.5)*.3*k,y+(i%3-1)*.12*k,z+i*.46*k,(.42+i*.16)*k,(.38+i*.14)*k,.4*k,'i2par' if i%2 else 'i2parc')
def ogniwa(g,x,y,z,n,c='i2zelj',k=1.):    # łańcuch zwisający w dół od z
    for i in range(n): 
        if i%2: g.b(x,y,z-(i+1)*.27*k,.1*k,.24*k,.3*k,c)
        else: g.b(x,y,z-(i+1)*.27*k,.24*k,.1*k,.3*k,c)
def lancuch(g,x0,y0,z0,x1,y1,z1,zw=.4,n=0,c='i2zelj'): # łańcuch między dwoma punktami, z zwisem
    n=n or int(math.hypot(x1-x0,y1-y0)/.3)+1; po=abs(x1-x0)>abs(y1-y0)
    for i in range(n): t=(i+.5)/n; z=z0+(z1-z0)*t-zw*(1-(2*t-1)**2); q=i%2; g.b(x0+(x1-x0)*t,y0+(y1-y0)*t,z,(.34 if po else .24) if q else (.34 if po else .1),(.1 if q else .24) if po else .34,.1 if q else .24,c)
def nity(g,x,y,z,w,h,c='i2blk',f=.05):    # nity w rogach płyty patrzącej na -y
    for a in(-1,1):
        for b in(0,1): g.b(x+a*w/2,y,z+b*h,.1,f,.1,c)

# ---------- wieże za ścianami ----------
def komin(g,x,y,h=7.,wiek=0):             # ceglany komin w żelaznych obręczach, dymi
    g.obj(); zuzel(g,x,y,1.); g.b(x,y,0,2.2,2.2,.5,'i2zel'); g.b(x,y,.5,1.9,1.9,.5,'i2cegc'); n=int((h-1.4)/.42); z=1.
    for i in range(n):
        w=1.72-.62*i/n; g.b(x,y,z,w,w,.43,('i2ceg','i2cegc')[i%2]); 
        if (i*7+wiek)%4==0: g.b(x-w*.24,y-w*.5,z+.06,w*.4,.06,.3,'i2cegj'); g.b(x+w*.5,y+w*.1,z+.06,.06,w*.4,.3,'i2cegj')
        if i%5==3: g.b(x,y,z+.1,w+.16,w+.16,.2,'i2mosc'); g.b(x+.1,y-w*.5-.1,z+.08,.2,.08,.24,'i2mos')
        z+=.42
    g.b(x,y,z,1.5,1.5,.3,'i2zel'); g.b(x,y,z+.3,1.24,1.24,.4,'i2cegc'); g.b(x,y,z+.66,.8,.8,.08,'i2law','glow'); [g.b(x+q*.44,y+.1,z+.68,.3,.3,.36,'i2zel') for q in(-1,1)]; para(g,x+.1,y,z+.9,1.3,3)
    # drzwiczki do sadzy
    g.b(x,y-.98,.7,.8,.1,.8,'i2zelc'); g.b(x,y-1.04,.82,.56,.06,.5,'i2law','glow'); [g.b(x+q*.16,y-1.08,.8,.07,.05,.56,'i2zelc') for q in(-1,0,1)]
def wieza(g,x,y,h=7.):                    # wieża pieca: brzuch, kosz z żarem i drabinka
    g.obj(); zuzel(g,x,y,1.2); dysk(g,x,y,0,3.2,.5,'i2zel'); dysk(g,x,y,.5,2.7,h*.3,'i2ceg'); dysk(g,x,y,.5+h*.3,2.9,.3,'i2zelj'); dysk(g,x,y,.8+h*.3,2.3,h*.3,'i2cegc'); dysk(g,x,y,.8+h*.6,2.5,.26,'i2mosc'); dysk(g,x,y,1.06+h*.6,1.6,h*.2,'i2ceg'); z=1.06+h*.8; dysk(g,x,y,z,2.3,.5,'i2zel'); dysk(g,x,y,z+.5,1.8,.1,'i2law','glow'); plomien(g,x-.3,y,z+.5,1.6); plomien(g,x+.4,y+.2,z+.5,1.2); [g.b(x+q*.8,y+.1,z+.5,.5,.4,.6,'i2zel') for q in(-1,1)]
    # pyszczek: oczy i ruszt
    g.b(x,y-1.36,.6,1.5,.12,h*.2,'i2zelc'); g.b(x,y-1.42,.7,1.2,.08,h*.2-.2,'i2law','glow'); [g.b(x+i*.34,y-1.48,.62,.1,.07,h*.2,'i2zel') for i in(-1,0,1)]; [ (g.b(x+q*.5,y-1.17,1.1+h*.36,.44,.1,.5,'i2zar','glow'),g.b(x+q*.5,y-1.24,1.1+h*.36,.14,.06,.4,'tusz')) for q in(-1,1)]
    for i in range(int(h*.55/.4)): g.b(x+1.3,y-.5,.7+i*.4,.1,.6,.1,'i2mos')
    [g.b(x+1.3,y-.5+q*.3,.4,.1,.1,h*.58,'i2mos') for q in(-1,1)]; g.swiatlo(x,y-1.4,3.8,'i2law')
def iglica(g,x,y,h=6.):                   # zastygły żużel: warstwy jak wylane ciasto
    g.obj(); zuzel(g,x,y,1.); w=2.5; n=7
    for i in range(n):
        q=i/n; W=w*(1-q*.78); g.b(x+(i%2-.5)*.22,y+(i%3-1)*.12,h*q,W,W*.86,h/n+.02,'i2sad' if i%2 else 'i2sadc'); g.b(x+(i%2-.5)*.22,y+(i%3-1)*.12,h*(q+.92/n),W*.94,W*.8,h/n*.12,'i2zuzc')
        if i<5: g.b(x+(i%3-1)*W*.2,y-W*.45,h*q+.1,.16,.1,h/n*.8,'i2law','glow'); g.b(x+W*.5+(i%2-.5)*.22,y+(i%2-.4)*.3,h*q+.1,.1,.16,h/n*.7,'i2lawj','glow')
    g.b(x+1.,y-.7,0,.9,.9,h*.2,'i2sad'); g.b(x-1.,y+.5,0,.9,.8,h*.28,'i2sadc'); g.b(x+1.,y-.7,h*.2,.4,.4,.06,'i2law','glow')
def zbiornik(g,x,y,h=6.4):                # miedziany kocioł na nogach, z zegarem i rurą
    g.obj(); zuzel(g,x,y,1.); [g.b(x+a*.9,y+b*.8,0,.3,.3,h*.36,'i2zel') for a in(-1,1) for b in(-1,1)]; [g.b(x,y+b*.8,h*.18,2.,.14,.14,'i2zelj') for b in(-1,1)]
    z=h*.34; dysk(g,x,y,z,2.,.3,'i2patc'); dysk(g,x,y,z+.3,2.7,h*.4,'i2pat'); [dysk(g,x,y,z+.3+h*.4*q,2.86,.16,'i2mosc') for q in(.12,.8)]; dysk(g,x,y,z+.3+h*.4,2.1,.3,'i2patj'); dysk(g,x,y,z+.6+h*.4,1.1,.3,'i2pat'); g.b(x,y,z+.9+h*.4,.36,.36,.5,'i2mos'); g.b(x,y,z+1.36+h*.4,.9,.2,.16,'i2law')
    tarcza(g,x-.2,y-1.4,z+.3+h*.22,.46,.12,'i2mos'); tarcza(g,x-.2,y-1.47,z+.3+h*.22,.34,.1,'i2par'); g.b(x-.1,y-1.54,z+.34+h*.22,.3,.05,.08,'i2law')
    [g.b(x+1.5,y+.2,z+.2+i*.0,.44,.44,.1,'i2mos') for i in range(1)]; g.b(x+1.5,y+.2,0,.34,.34,z+h*.36,'i2pat'); g.b(x+1.5,y+.2,h*.2,.46,.46,.16,'i2mos'); g.b(x+1.24,y+.2,z+h*.3,.6,.34,.34,'i2pat'); para(g,x+.4,y+.3,z+1.2+h*.4,1.,2)
def rurownia(g,x,y,h=7.):                 # pęk pionowych rur z kolankami i zaworami
    g.obj(); zuzel(g,x,y,1.1); g.b(x,y,0,2.6,1.6,.4,'i2zel')
    for i,(a,b,q,w,c,d) in enumerate(((-.8,0,1.,.5,'i2pat','i2patc'),(0,.25,.82,.6,'i2zelj','i2zel'),(.8,-.05,.64,.5,'i2pat','i2patc'),(-.2,-.5,.4,.4,'i2bl','i2blc'))):
        H=h*q; g.b(x+a,y+b,.3,w,w,H,c); [g.b(x+a,y+b,.3+H*t,w+.14,w+.14,.18,'i2mosc') for t in(.2,.55,.9)]
        s=1 if i%2 else -1; g.b(x+a+s*.4,y+b,H+.2,w+.6,w,w,c); g.b(x+a+s*.9,y+b,H-.3,w,w,w+.5,c); g.b(x+a+s*.9,y+b,H-.4,w+.14,w+.14,.16,'i2mosc')
        if i%2==0: para(g,x+a+s*.9,y+b,H-1.4,.7,2)
    for a,z in((-.8,h*.35),(.8,h*.24)): zawor(g,x+a,y-.34,z,.42)
    g.b(x-.2,y-.72,1.2,.6,.1,.44,'i2mos'); g.b(x-.2,y-.78,1.28,.4,.06,.28,'i2par')
def zawor(g,x,y,z,r=.4,c='i2law'):        # czerwone kółko
    [g.b(x+cos(i*pi/3)*r,y,z+sin(i*pi/3)*r-.1,.2,.14,.2,c) for i in range(6)]; g.b(x,y,z-.06,r*1.7,.1,.12,c); g.b(x,y,z-r*.8,.12,.1,r*1.6,c); g.b(x,y-.04,z-.1,.2,.16,.2,'i2mos')

# ---------- niskie rzeczy ----------
def halda(g,x,y,k=1.):
    g.obj(); g.b(x,y,0,2.2*k,1.7*k,.42*k,'i2zuzc'); g.b(x,y,0,1.6*k,2.2*k,.38*k,'i2zuzc'); g.b(x-.1*k,y+.1*k,.36*k,1.5*k,1.3*k,.36*k,'i2zuz'); g.b(x-.2*k,y+.1*k,.7*k,.8*k,.7*k,.26*k,'i2zuzj'); g.b(x+.5*k,y-.8*k,.3*k,.3*k,.2*k,.16*k,'i2law','glow')
def glaz(g,x,y,k=1.):
    g.obj(); g.b(x,y,0,1.7*k,1.4*k,.8*k,'i2sad'); g.b(x+.1*k,y,.7*k,1.1*k,1.*k,.4*k,'i2sadc'); g.b(x+.1*k,y,1.08*k,.9*k,.8*k,.08*k,'i2zuzc'); g.b(x-.9*k,y-.3*k,0,.7*k,.7*k,.5*k,'i2sadc'); g.b(x+.86*k,y-.2*k,.14*k,.06,.6*k,.14,'i2law','glow'); g.b(x+.1*k,y-.71*k,.3*k,.7*k,.06,.12,'i2law','glow'); g.b(x+.3*k,y-.71*k,.4*k,.12,.06,.3*k,'i2lawj','glow')
def wegiel(g,x,y,k=1.):
    g.obj(); g.b(x,y,0,2.*k,1.6*k,.36*k,'i2weg'); g.b(x+.1*k,y+.1*k,.3*k,1.4*k,1.1*k,.36*k,'i2weg'); [g.b(x+((i*37)%17-8)*.1*k,y+((i*53)%13-6)*.1*k,(.3+(i*29)%5*.1)*k,.4*k,.36*k,.3*k,'i2wegj' if i%2 else 'i2weg') for i in range(8)]; g.b(x+.2*k,y-.2*k,.62*k,.3*k,.3*k,.22*k,'i2law','glow'); g.b(x-.5*k,y-.5*k,.4*k,.24*k,.24*k,.2*k,'i2zar','glow')
def sztabki(g,x,y,k=1.,c='i2mos',d='i2mosc'):  # piramidka sztabek
    g.obj()
    for r,(n,rot) in enumerate(((3,0),(2,0),(1,0))):
        for i in range(n): X=x+(i-(n-1)/2)*.62*k; g.b(X,y,r*.34*k,.56*k,1.3*k,.32*k,d); g.b(X,y,r*.34*k+.1*k,.44*k,1.2*k,.23*k,c)
    g.b(x+1.3*k,y-.4*k,0,1.2*k,.5*k,.3*k,d); g.b(x+1.3*k,y-.4*k,.1*k,1.1*k,.4*k,.22*k,c)
def kolano(g,x,y,k=1.):                   # urwana rura wystaje z ziemi i paruje
    g.obj(); g.b(x,y,0,.9*k,.9*k,.2*k,'i2mosc'); g.b(x,y,.1*k,.6*k,.6*k,1.1*k,'i2pat'); g.b(x+.4*k,y,1.*k,1.2*k,.6*k,.6*k,'i2pat'); g.b(x+1.*k,y,.92*k,.18*k,.78*k,.78*k,'i2mos'); g.b(x+1.1*k,y,1.08*k,.06,.44*k,.44*k,'i2sadc'); para(g,x+1.4*k,y,1.2*k,.7*k,2); zuzel(g,x-.2*k,y-.6*k,.5*k)
def zebatka(g,x,y,k=1.,rot=20,c='i2bl',d='i2blc'): # koło zębate w połowie w ziemi
    g.obj()
    with g.at(x,y,0,rot,k):
        for i in range(12):
            a=i*pi/6; X,Z=cos(a)*1.3,.7+sin(a)*1.3
            if Z>-.2: g.b(X,0,max(0,Z-.2),.44,.44,.42,d)
        for a,b in((2.4,1.3),(1.3,2.4),(1.95,1.95)): z=.7-b/2; g.b(0,0,max(0,z),a,.32,b+min(0,z),c)
        tarcza(g,0,-.18,.8,.46,.12,d); tarcza(g,0,-.24,.8,.24,.1,'i2mos')
    zuzel(g,x+.4,y-.5,.8*k)

# ---------- kuźnia ----------
def kowadlo(g,x,y,k=1.,co=0,rot=10):
    g.obj()
    with g.at(x,y,0,rot,k):
        if co==2: g.b(0,0,0,1.7,1.2,.8,'i2ceg'); g.b(0,0,.34,1.74,1.24,.08,'i2cegc')
        else: dysk(g,0,0,0,1.5,.8,'i2skoc'); dysk(g,0,0,.7,1.4,.12,'i2sko'); dysk(g,0,0,.3,1.6,.14,'i2zelj')
        z=.8; g.b(0,0,z,1.2,.9,.24,'i2zelc'); g.b(0,0,z+.24,.7,.6,.4,'i2zel'); g.b(0,0,z+.62,1.6,.84,.44,'i2zel'); g.b(0,0,z+1.02,1.64,.88,.08,'i2blj'); g.b(1.,0,z+.74,.5,.5,.3,'i2zel'); g.b(1.34,0,z+.84,.34,.26,.18,'i2zelj'); g.b(-.9,0,z+.8,.3,.7,.26,'i2zel')
        if co==0: g.b(.1,-.1,z+1.1,1.9,.24,.1,'i2zar','glow'); g.b(-.7,-.1,z+1.1,.5,.2,.12,'i2law','glow'); g.b(-1.1,-.1,z+1.1,.5,.18,.14,'i2skoc') # rozgrzany miecz
        elif co==1: g.b(.2,.1,z+1.1,.8,.5,.44,'i2bl'); g.b(.2,.1,z+1.2,.86,.56,.12,'i2blc'); g.b(.2,-.6,z+1.24,.18,1.2,.18,'i2skoc') # młot
        else: g.b(-.1,0,z+1.1,.5,.5,.34,'i2law','glow'); g.b(-.1,0,z+1.44,.3,.3,.1,'i2zar','glow'); [g.b(-.1+q*.16,-.02,z+1.5,.12,.2,.2,'i2law','glow') for q in(-1,1)] # rozgrzana łapka
    if co!=1: g.swiatlo(x,y-.4,2.4,'i2law')
def piecyk(g,x,y,k=1.,rot=0):             # piecyk z pyszczkiem i uszami
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,2.4,2.,.3,'i2zel'); g.b(0,0,.3,2.1,1.7,1.9,'i2ceg'); [g.b(0,0,.3+i*.5,2.14,1.74,.06,'i2cegc') for i in range(1,4)]; g.b(0,0,2.2,2.4,2.,.3,'i2zelj'); [ (g.b(q*.8,.1,2.5,.5,.5,.4,'i2zel'),g.b(q*.86,.1,2.88,.26,.3,.24,'i2zel')) for q in(-1,1)]; g.b(0,.3,2.5,.6,.6,1.3,'i2zel'); g.b(0,.3,3.8,.8,.8,.2,'i2mosc'); para(g,0,.3,4.1,.8,2)
        g.b(0,-.88,.5,1.3,.1,.9,'i2sadc'); g.b(0,-.93,.56,1.1,.08,.7,'i2law','glow'); g.b(0,-.97,.56,.7,.06,.4,'i2zar','glow'); [g.b(i*.3,-1.02,.5,.09,.06,.86,'i2zel') for i in(-1,0,1)]; [ (g.b(q*.55,-.9,1.62,.4,.08,.34,'i2zar','glow'),g.b(q*.52,-.96,1.62,.13,.05,.3,'tusz')) for q in(-1,1)]
        g.b(.9,-1.3,0,.7,.5,.3,'i2weg'); g.b(-.8,-1.2,0,.5,.5,.24,'i2wegj')
    g.swiatlo(x,y-1.4*k,3.4,'i2law')
def beczka(g,x,y,k=1.,co=0):              # beczka z wodą do hartowania: coś jeszcze syczy
    g.obj(); c=('i2sko','i2pat','i2sko')[co]; dysk(g,x,y,0,1.3*k,1.5*k,c); [dysk(g,x,y,z*k,1.4*k,.14*k,'i2zelj') for z in(.24,1.1)]; dysk(g,x,y,1.48*k,1.36*k,.1*k,'i2zel'); dysk(g,x,y,1.56*k,1.1*k,.04,'i2wod' if co<2 else 'i2sadc')
    if co==0: g.b(x+.1*k,y,1.4*k,.16*k,.5*k,1.1*k,'i2blj'); g.b(x+.1*k,y,2.4*k,.24*k,.7*k,.14*k,'i2mos'); g.b(x+.1*k,y,2.5*k,.16*k,.16*k,.4*k,'i2skoc'); para(g,x-.3*k,y+.1*k,1.7*k,.7*k,3)
    elif co==1: g.b(x-.5*k,y-.4*k,1.*k,.1,.1,.6*k,'i2wodj'); g.b(x,y-.76*k,.5*k,.5*k,.1,.5*k,'i2par'); g.b(x,y-.8*k,.6*k,.2*k,.05,.3*k,'i2wod')
    else: g.b(x,y,1.5*k,.7*k,.7*k,.16*k,'i2law','glow'); g.b(x+.9*k,y-.6*k,0,1.*k,.7*k,.05,'i2sadc')
def stojak(g,x,y,rot=0,co=0):             # stojak na broń; część wykuł ktoś bardzo głodny
    g.obj()
    with g.at(x,y,0,rot):
        [g.b(q*1.6,0,0,.26,.9,.24,'i2skoc') for q in(-1,1)]; [g.b(q*1.6,0,.2,.22,.22,1.9,'i2skoc') for q in(-1,1)]; [g.b(0,0,z,3.4,.2,.18,'i2sko') for z in(.6,1.8)]
        for i in range(4):
            X=-1.05+i*.7; t=(i+co)%5
            if t==0: g.b(X,-.16,.1,.24,.1,2.,'i2blj'); g.b(X,-.16,2.1,.6,.18,.14,'i2mos'); g.b(X,-.16,2.2,.14,.14,.5,'i2skoc')
            elif t==1: g.b(X,-.16,0,.12,.12,3.,'i2sko'); [g.b(X+q*.2,-.16,2.9,.1,.1,.6 if q else .8,'i2blj') for q in(-1,0,1)]; g.b(X,-.16,2.84,.54,.12,.12,'i2blj')
            elif t==2: g.b(X,-.16,0,.12,.12,2.4,'i2sko'); g.b(X,-.16,2.2,.7,.4,.5,'i2bl')
            elif t==3: g.b(X,-.16,.3,.2,.14,.9,'i2skoc'); g.b(X,-.16,1.2,.44,.12,1.,'i2blk'); g.b(X,-.16,2.2,.6,.12,.3,'i2blk'); [g.b(X+q*.1,-.24,1.9,.08,.05,.1,'tusz') for q in(-1,1)] # miecz-ryba
            else: g.b(X,-.16,0,.12,.12,2.2,'i2sko'); g.b(X+.2,-.16,2.,.5,.1,.5,'i2mos'); g.b(X-.1,-.16,2.4,.3,.1,.2,'i2mos')
def wozek(g,x,y,rot=0,co=0,k=1.):         # wózek na kawałku toru
    g.obj()
    with g.at(x,y,0,rot,k):
        [g.b(0,q*.6,0,4.2,.16,.14,'i2blj') for q in(-1,1)]; [g.b(-1.7+i*.85,0,0,.3,1.7,.1,'i2skoc') for i in range(5)]
        for a in(-.7,.7):
            for q in(-1,1): tarcza(g,a,q*.72,.44,.34,.14,'i2zelc'); tarcza(g,a,q*.8,.44,.14,.1,'i2mos')
        g.b(0,0,.5,2.1,1.2,.2,'i2zel'); g.b(0,0,.7,2.3,1.4,.3,'i2blc'); g.b(0,0,1.,2.5,1.6,.7,'i2bl'); g.b(0,0,1.66,2.7,1.8,.14,'i2blj'); [g.b(a,-.82,1.1,.12,.06,.5,'i2zelj') for a in(-.8,0,.8)]; g.b(0,0,1.7,2.3,1.4,.12,'i2weg')
        if co==0: [g.b(((i*37)%19-9)*.1,((i*53)%11-5)*.1,1.76+(i%3)*.1,.5,.5,.4,'i2wegj' if i%2 else 'i2weg') for i in range(9)]; g.b(.3,-.2,2.1,.3,.3,.26,'i2law','glow')
        elif co==1: [g.b(-.7+i%3*.7,-.3+i//3*.6,1.8,.6,.5,.4,('i2mos','i2mosc')[i%2]) for i in range(6)]; g.b(0,0,2.2,.6,.5,.36,'i2mos')
        else: g.b(0,0,1.76,2.2,1.3,.14,'i2law','glow'); g.b(.2,.1,1.86,1.4,.7,.08,'i2zar','glow'); g.b(-.9,-.86,1.1,.3,.1,.6,'i2law','glow')
    if co==2: g.swiatlo(x,y,3.4,'i2law')
def mlot(g,x,y,rot=0):                    # młot parowy: trzy piętra żelaza po to, żeby spłaszczyć sardynkę
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,4.4,3.,.5,'i2zel'); g.b(0,0,.5,1.8,1.6,.7,'i2blc'); g.b(0,0,1.2,2.,1.7,.16,'i2blj'); g.b(0,-.2,1.36,.9,.3,.05,'i2par'); g.b(.5,-.2,1.36,.2,.44,.05,'i2par')
        for q in(-1,1): g.b(q*1.7,0,.5,.6,1.2,4.6,'i2bl'); g.b(q*1.7,-.64,.7,.4,.08,4.2,'i2blc'); nity(g,q*1.7,-.7,1.,.2,3.4)
        g.b(0,0,5.,4.6,1.7,.8,'i2blc'); g.b(0,0,5.8,1.5,1.5,1.6,'i2pat'); g.b(0,0,6.2,1.66,1.66,.18,'i2mosc'); g.b(0,0,7.3,1.7,1.7,.24,'i2mosc'); g.b(0,0,7.5,.6,.6,.4,'i2mos'); para(g,.3,0,8.,.9,2)
        g.b(0,0,3.4,.5,.5,1.7,'i2blk'); g.b(0,0,2.5,1.9,1.5,1.,'i2zelj'); g.b(0,0,2.4,2.,1.6,.16,'i2zelc'); tarcza(g,1.7,-.76,3.2,.4,.12,'i2mos'); g.b(1.7,-.86,3.1,.34,.05,.08,'i2law'); g.b(2.3,-.4,1.8,.6,.16,.16,'i2zelj'); g.b(2.6,-.4,1.7,.24,.3,.36,'i2law')
def kadz(g,x,y,rot=0):                    # kadź na widłach leje metal do rynny
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1): g.b(q*2.1,0,0,.8,1.6,.3,'i2zel'); g.b(q*2.1,0,.3,.44,.5,4.6,'i2zelj'); g.b(q*2.1,0,3.7,.6,.7,.5,'i2mosc')
        g.b(0,0,4.9,4.9,.6,.5,'i2zel'); g.b(0,0,4.96,4.,.66,.1,'i2mos'); [ogniwa(g,q*1.2,0,4.9,5,'i2blj') for q in(-1,1)]
        dysk(g,0,0,2.,2.3,.3,'i2zelc'); dysk(g,0,0,2.3,2.7,1.4,'i2zel'); dysk(g,0,0,2.8,2.82,.18,'i2mosc'); dysk(g,0,0,3.6,2.9,.2,'i2zelj'); dysk(g,0,0,3.72,2.4,.12,'i2law','glow'); g.b(.2,.2,3.8,1.,.8,.08,'i2zar','glow')
        g.b(0,-1.5,3.3,.8,.6,.4,'i2zelj'); g.b(0,-1.75,.4,.36,.2,3.1,'i2zar','glow'); g.b(0,-1.75,.4,.6,.3,.5,'i2law','glow'); g.b(0,-2.1,0,2.4,1.5,.4,'i2zelc'); g.b(0,-2.1,.38,2.,1.1,.06,'i2law','glow'); g.b(.1,-1.9,.42,1.,.6,.05,'i2zar','glow')
    g.swiatlo(x,y-1.6,4.8,'i2law')
def forma(g,x,y,rot=0,co=0):              # forma do odlewu: łapa, ryba albo dzwonek
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,2.6,2.2,.5,'i2zelj'); g.b(0,0,.46,2.3,1.9,.1,'i2sad'); [g.b(a*1.2,b*1.,.1,.3,.3,.6,'i2zel') for a in(-1,1) for b in(-1,1)]; z=.54
        if co==0: g.b(0,-.2,z,.9,.7,.07,'i2law','glow'); g.b(0,-.2,z+.05,.5,.36,.05,'i2zar','glow'); [g.b(a,b,z,.3,.34,.07,'i2law','glow') for a,b in((-.62,.24),(-.22,.5),(.22,.5),(.62,.24))]
        elif co==1: g.b(-.1,0,z,1.2,.6,.07,'i2law','glow'); g.b(-.1,0,z+.05,.7,.26,.05,'i2zar','glow'); g.b(.7,0,z,.3,.8,.07,'i2law','glow'); g.b(-.7,0,z,.3,.34,.07,'i2law','glow')
        else: g.b(0,.1,z,.7,.9,.07,'i2law','glow'); g.b(0,-.3,z,1.1,.3,.07,'i2law','glow'); g.b(0,-.6,z,.3,.24,.07,'i2zar','glow')
    g.swiatlo(x,y,2.6,'i2law')
def miech(g,x,y,rot=0):                   # miech wielkości łóżka
    g.obj()
    with g.at(x,y,0,rot):
        [g.b(q*1.2,.4,0,.3,.3,1.,'i2skoc') for q in(-1,1)]; g.b(0,1.2,0,2.4,.3,.9,'i2skoc'); g.b(0,0,.8,2.6,3.,.2,'i2sko')
        for i in range(5): g.b(0,.1+i*.12,1.+i*.26,2.4-.1*(i%2)*3,2.6-i*.18,.27,'i2cegc' if i%2 else 'i2ceg')
        g.b(0,.6,2.3,2.6,2.6,.22,'i2sko'); [g.b(a,.6,2.5,.14,2.4,.06,'i2mosc') for a in(-1,1)]; g.b(0,2.2,2.4,.3,1.2,.2,'i2skoc'); g.b(0,-1.7,.8,.9,.8,.6,'i2mosc'); g.b(0,-2.3,.9,.44,.6,.36,'i2zelj'); [ (g.b(q*.5,-.76,1.9,.34,.1,.3,'i2par'),g.b(q*.46,-.82,1.92,.12,.06,.2,'tusz')) for q in(-1,1)]

# ---------- rury, łańcuchy, tabliczki ----------
def rura(g,x,y,rot=0,dl=4.,c='i2pat'):    # rurociąg na podpórkach, z zaworem
    g.obj()
    with g.at(x,y,0,rot):
        [ (g.b(a,0,0,.5,.9,.2,'i2zel'),g.b(a,0,.1,.24,.24,.7,'i2zel')) for a in(-dl/2+.5,dl/2-.5)]; g.b(0,0,.7,dl,.6,.44,c); g.b(0,0,.78,dl,.44,.6,c); g.b(0,-.1,1.32,dl,.16,.05,'i2patj' if c=='i2pat' else 'i2blk')
        [g.b(a,0,.6,.2,.76,.8,'i2mosc') for a in(-dl/2+.1,0,dl/2-.1)]; g.b(.8,0,1.4,.16,.16,.4,'i2mos'); g.b(.8,0,1.8,.76,.16,.14,'i2law'); g.b(.8,0,1.8,.16,.76,.14,'i2law'); g.b(-dl/2+1.,-.36,.6,.2,.12,.2,'i2wodj'); g.b(-dl/2+1.,-.4,.1,.08,.08,.5,'i2wodj')
def slupek(g,x,y,h=1.5): g.b(x,y,0,.7,.7,.2,'i2zelc'); g.b(x,y,.2,.36,.36,h,'i2zel'); g.b(x,y,h+.1,.5,.5,.2,'i2mosc'); g.b(x,y,h+.3,.3,.3,.24,'i2mos')
def bariera(g,x,y,rot=0,dl=4.):           # łańcuch między słupkami w ostrzegawcze paski
    g.obj()
    with g.at(x,y,0,rot):
        L=[-dl/2,0,dl/2] if dl>3 else [-dl/2,dl/2]
        for a in L: slupek(g,a,0); g.b(a,0,.6,.4,.4,.24,'i2zar'); g.b(a,0,1.1,.4,.4,.2,'i2zar')
    for a,b in zip(L,L[1:]):
        r=rad(rot); lancuch(g,x+a*cos(r),y+a*sin(r),1.5,x+b*cos(r),y+b*sin(r),1.5,.5)
def tablica(g,x,y,co=0):
    g.obj()
    with g.at(x,y,0,18):
        g.b(0,0,0,.9,.7,.2,'i2zelc'); g.b(0,0,.1,.2,.2,2.,'i2zelj'); g.b(0,-.1,1.4,2.2,.18,1.5,'i2zelj'); g.b(0,-.2,1.5,2.,.1,1.3,('i2zar','i2par','i2law','i2zar')[co]); f=-.28; nity(g,0,f,1.56,1.8,1.1,'i2zelj')
        if co==0: [g.b(a,f,b,w,.06,.16,'tusz') for a,b,w in((0,1.7,1.),(0,1.86,.7),(0,2.02,.44),(0,2.18,.2))]; g.b(0,f-.03,1.78,.12,.05,.26,'i2law') # uwaga, gorące
        elif co==1: g.b(-.3,f,1.7,.56,.06,.86,'tusz'); g.b(-.3,f-.03,1.86,.24,.05,.54,'i2par'); [g.b(.3+i*.16,f,1.74+i*.0,.09,.06,.76,'i2law') for i in range(3)] # zero dni bez wypadku
        elif co==2: g.b(0,f,1.74,.5,.06,.36,'i2par'); [g.b(a,f,b,.17,.06,.22,'i2par') for a,b in((-.36,2.04),(-.13,2.2),(.13,2.2),(.36,2.04))]; [g.b(-.6+i*.17,f-.04,1.64+i*.13,.2,.05,.16,'tusz') for i in range(8)] # nie dotykać łapą
        else: tarcza(g,0,f,2.1,.5,.06,'tusz'); tarcza(g,0,f-.04,2.1,.36,.05,'i2zar'); g.b(0,f-.06,1.5,.24,.05,.6,'tusz') # śrubka? guzik? nikt nie wie
def lampa(g,x,y):                         # latarnia: koszyk z żarówką
    g.obj(); g.b(x,y,0,1.,1.,.26,'i2zelc'); g.b(x,y,.2,.28,.28,3.1,'i2zel'); g.b(x,y,1.3,.44,.44,.16,'i2mosc'); g.b(x+.3,y,3.2,.9,.2,.2,'i2zel'); X=x+.6; g.b(X,y,2.9,.6,.6,.3,'i2zelj'); g.b(X,y,2.2,.46,.46,.7,'i2zar','glow'); g.b(X,y,2.3,.24,.24,.5,'i2zarj','glow'); [g.b(X+a*.3,y+b*.3,2.14,.08,.08,.8,'i2zelc') for a in(-1,1) for b in(-1,1)]; g.b(X,y,2.08,.7,.7,.1,'i2zelc'); g.swiatlo(X,y,4.6,'i2zar')
def beben(g,x,y,rot=0):                   # bęben z nawiniętym łańcuchem i korbą
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1): g.b(q*1.5,0,0,.34,1.8,.3,'i2zelc'); g.b(q*1.5,0,.2,.3,.5,1.3,'i2zel'); tarcza(g,0,0,0,.01,.01,'i2zel')
        for q in(-1,1): [g.b(q*1.15,0,1.4-b/2,.16,a,b,'i2mosc') for a,b in((2.3,1.2),(1.2,2.3),(1.8,1.8))]
        for i in range(6): [g.b(-.9+i*.36,0,1.4-b/2,.3,a,b,'i2zelj' if i%2 else 'i2blc') for a,b in((1.7,.9),(.9,1.7),(1.36,1.36))]
        g.b(1.85,0,1.3,.5,.2,.2,'i2blj'); g.b(2.06,0,.8,.16,.2,.7,'i2blj'); g.b(2.3,0,.76,.5,.24,.24,'i2law'); lancuch(g,-.4,-.8,1.4,-.6,-2.2,.1,.1,7,'i2blj')
def klatka(g,x,y,co=0):                   # klatka na łańcuchu; w środku ktoś obrażony
    g.obj(); g.b(x-1.3,y,0,1.,1.2,.3,'i2zelc'); g.b(x-1.3,y,.2,.34,.34,4.6,'i2zel'); g.b(x-.5,y,4.6,2.2,.34,.34,'i2zel'); g.b(x-.9,y,4.1,.24,.24,.6,'i2zelj'); ogniwa(g,x+.3,y,4.6,4,'i2blj'); X=x+.3
    dysk(g,X,y,1.2,1.7,.2,'i2zelj'); dysk(g,X,y,3.2,1.7,.2,'i2zelj'); g.b(X,y,3.4,.5,.5,.24,'i2mosc'); [g.b(X+cos(i*pi/4)*.76,y+sin(i*pi/4)*.76,1.3,.1,.1,2.,'i2zelj') for i in range(8)]
    if co==0: g.b(X,y,1.4,.8,.7,.7,'i2fio'); g.b(X,y-.04,2.,.94,.8,.66,'i2fio'); [ (g.b(X+q*.32,y,2.62,.24,.24,.3,'i2fio'),g.b(X+q*.22,y-.46,2.3,.2,.06,.1,'i2zar'),g.b(X+q*.3,y-.4,1.7,.2,.3,.2,'i2fioc')) for q in(-1,1)]
    else: g.b(X,y,1.6,.14,.14,1.2,'i2par'); [g.b(X,y,1.8+i*.3,.7-.1*i,.12,.1,'i2par') for i in range(3)]; g.b(X,y,2.8,.4,.3,.3,'i2par')
def dzwig(g,x,y,rot=0):                   # żuraw z hakiem, na haku sztaba z łapką
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,2.4,2.4,.4,'i2zelc'); g.b(0,0,.4,1.8,1.8,.4,'i2zar'); [g.b(-.6+i*.6,-.92,.42,.3,.06,.36,'tusz') for i in range(3)]
        for a in(-.6,.6):
            for b in(-.6,.6): g.b(a,b,.8,.2,.2,6.,'i2zelj')
        for i in range(6): g.b(0,-.6,1.2+i*1.,1.3,.12,.14,'i2zelj'); g.b(.6,0,1.7+i*1.,.12,1.3,.14,'i2zelj'); g.b(((i%2)-.5)*.6,-.62,1.5+i*1.,.5,.1,.14,'i2blj')
        g.b(0,0,6.8,1.6,1.6,.3,'i2mosc'); g.b(.2,0,7.1,1.5,1.4,1.1,'i2zar'); g.b(.2,-.72,7.4,.8,.06,.5,'i2wodj'); g.b(1.6,0,7.3,5.6,.4,.44,'i2zelj'); g.b(-1.6,0,7.2,1.2,1.,.8,'i2zelc'); [g.b(.8+i*.7,-.22,7.36,.3,.06,.3,'i2zar') for i in range(5)]
        ogniwa(g,3.8,0,7.3,10,'i2blj'); g.b(3.8,0,4.3,.5,.4,.4,'i2zar'); g.b(3.8,0,3.9,.2,.2,.5,'i2zelj'); g.b(3.7,0,3.7,.6,.2,.24,'i2zelj'); g.b(3.8,0,2.6,1.5,1.2,1.,'i2bl'); g.b(3.8,-.62,2.8,.5,.06,.36,'i2zelc'); [g.b(3.8+a,-.62,b,.16,.06,.2,'i2zelc') for a,b in((-.34,3.1),(-.12,3.26),(.12,3.26),(.34,3.1))]
def huta(g,x,y,rot=0):                    # hala pieca: wielka gardziel, przed nią rynna żaru
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,.4,0,6.6,4.,.5,'i2zel'); g.b(0,.5,.5,5.8,3.4,3.4,'i2ceg'); [g.b(0,.5,.5+i*.7,5.86,3.46,.08,'i2cegc') for i in range(1,5)]; g.b(0,.5,3.9,6.4,3.9,.4,'i2zelj'); [g.b(0,.5,4.3+i*.5,5.6-i*1.1,3.,.52,'i2cegc' if i%2 else 'i2ceg') for i in range(3)]
        g.b(0,-1.24,.5,3.4,.12,2.7,'i2zelj'); g.b(0,-1.3,.5,2.9,.1,2.4,'i2law','glow'); g.b(0,-1.36,.5,2.,.08,1.7,'i2zar','glow'); g.b(0,-1.4,.5,1.,.06,.9,'i2zarj','glow'); [g.b(-1.2+i*.8,-1.46,2.2,.4,.1,.7,'i2par') for i in range(4)]
        [ (g.b(q*2.3,-1.26,2.3,.8,.1,.8,'i2zar','glow'),g.b(q*2.2,-1.33,2.4,.22,.06,.6,'tusz'),g.b(q*2.3,.6,4.3,1.1,1.1,.7,'i2zel'),g.b(q*2.4,.6,5.,.6,.7,.5,'i2zel')) for q in(-1,1)]
        g.b(1.6,1.2,4.6,1.,1.,3.,'i2cegc'); g.b(1.6,1.2,7.5,1.24,1.24,.3,'i2mosc'); para(g,1.6,1.2,7.9,1.2,3); g.b(0,-2.4,0,1.8,2.2,.3,'i2zelc'); g.b(0,-2.4,.26,1.3,2.1,.08,'i2law','glow'); g.b(0,-2.2,.3,.6,1.6,.06,'i2zar','glow')
    g.swiatlo(x,y-2.4,5.6,'i2law')
def wielkipiec(g,x,y):                    # tron trzeciego poziomu: piec-matka z kocim pyskiem, patrzy w dół ekranu; po bokach rury z wodą
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,.6,0,11.,5.,.6,'i2zel'); dysk(g,0,.8,.6,7.4,1.,'i2zelj'); dysk(g,0,.8,1.6,6.6,3.6,'i2cegc'); [dysk(g,0,.8,z,6.76,.24,'i2mosc') for z in(1.7,3.4,5.1)]; dysk(g,0,.8,5.2,5.6,1.6,'i2ceg'); dysk(g,0,.8,6.8,6.,.4,'i2zelj'); dysk(g,0,.8,7.2,4.6,.14,'i2law','glow'); [plomien(g,a,.8+b,7.3,2.4) for a,b in((-1.2,0),(1.1,.4),(0,-.8))]
        [ (g.b(q*2.4,.9,7.1,1.5,1.2,1.1,'i2zel'),g.b(q*2.6,.9,8.2,.9,.9,.8,'i2zel'),g.b(q*2.4,.26,7.3,.7,.1,.7,'i2law')) for q in(-1,1)]
        g.b(0,-2.52,1.,4.,.2,2.3,'i2zelc'); g.b(0,-2.6,1.1,3.6,.14,2.,'i2law','glow'); g.b(0,-2.68,1.1,2.6,.1,1.3,'i2zar','glow'); g.b(0,-2.74,1.1,1.4,.08,.7,'i2zarj','glow')
        for i in range(5): g.b(-1.4+i*.7,-2.8,2.5,.44,.14,.7,'i2blk'); g.b(-1.4+i*.7,-2.8,1.,.44,.14,.5,'i2blk')
        [ (g.b(q*1.5,-2.5,4.,1.3,.14,1.1,'i2zar','glow'),g.b(q*1.3,-2.6,4.1,.34,.08,.9,'tusz')) for q in(-1,1)]; g.b(0,-2.6,3.6,.7,.16,.4,'i2lawj','glow')
        for q in(-1,1):
            g.b(q*4.6,.8,.6,.9,.9,6.4,'i2pat'); [g.b(q*4.6,.8,z,1.1,1.1,.24,'i2mos') for z in(1.6,3.8,6.)]; g.b(q*4.1,.8,6.4,1.8,.8,.8,'i2pat'); zawor(g,q*4.6,.2,3.,.6,'i2wod'); g.b(q*4.6,-.5,.6,.7,1.6,.6,'i2pat'); g.b(q*4.6,-1.4,.56,.8,.2,.7,'i2mos'); g.b(q*4.6,-1.7,.6,.4,.3,.3,'i2wodj')
    g.swiatlo(x+1.4,y-1.4,7.,'i2law')
def mniej(g,x,y,f,k):                     # to samo trochę mniejsze
    with g.at(x,y,0,0,k): f(g,0,0)
def wodociag(g,x,y):                      # wieża ciśnień: jedyna chłodna rzecz w okolicy
    g.obj(); [g.b(x+a*.9,y+b*.9,0,.24,.24,3.,'i2zelj') for a in(-1,1) for b in(-1,1)]; [g.b(x,y-.9,z,2.,.12,.14,'i2zelj') for z in(.9,2.1)]; [g.b(x+.9,y,z,.12,2.,.14,'i2zelj') for z in(.9,2.1)]; dysk(g,x,y,3.,2.9,.24,'i2zel'); dysk(g,x,y,3.24,2.6,2.,'i2wod'); [dysk(g,x,y,z,2.72,.14,'i2blj') for z in(3.5,4.9)]; dysk(g,x,y,5.24,2.8,.2,'i2blc'); dysk(g,x,y,5.4,1.6,.3,'i2blj'); g.b(x-.2,y-1.36,3.9,.5,.1,.6,'i2wodj'); g.b(x-.2,y-1.36,4.4,.24,.1,.3,'i2wodj'); g.b(x,y,0,.4,.4,3.,'i2pat'); g.b(x+.2,y-1.,0,1.1,.9,.06,'i2wodj'); g.b(x,y-1.,2.5,.3,.3,.5,'i2pat'); g.b(x,y-1.,.06,.09,.09,2.4,'i2wodj')
def stolowka(g,x,y,rot=0):                # bufet pracowniczy: rybka z rusztu
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,4.4,2.6,.3,'i2zel'); g.b(0,-.5,.3,4.,1.2,1.2,'i2pat'); g.b(0,-.6,1.5,4.3,1.5,.16,'i2blj'); [g.b(q*1.9,.8,.3,.24,.24,3.3,'i2zelj') for q in(-1,1)]; [g.b(q*1.9,-1.1,1.6,.16,.16,1.9,'i2zelj') for q in(-1,1)]; g.b(0,.9,.3,3.8,.2,3.,'i2patc')
        for i in range(6): g.b(-2.+i*.8,-.2,3.5,.8,2.8,.2,'i2par' if i%2 else 'i2law'); g.b(-2.+i*.8,-1.62,3.3,.8,.1,.34,'i2par' if i%2 else 'i2law')
        g.b(-.9,-.6,1.66,1.6,1.,.14,'i2zelc'); g.b(-.9,-.6,1.78,1.4,.8,.05,'i2law','glow'); [ (g.b(-1.4+i*.5,-.6,1.86,.24,.7,.16,'i2blk'),g.b(-1.4+i*.5,-.16,1.86,.34,.16,.14,'i2blk')) for i in range(3)]; g.b(1.2,-.5,1.66,.6,.6,.7,'i2sko'); g.b(1.2,-.5,2.3,.5,.5,.1,'i2parc'); g.b(.5,-.8,1.66,.4,.4,.3,'i2mos')
        g.b(0,.76,2.2,2.2,.08,.8,'i2sadc'); g.b(-.3,.7,2.4,.9,.05,.4,'i2par'); g.b(.4,.7,2.36,.3,.05,.5,'i2par')
        para(g,-.9,-.5,2.1,.7,2)
    g.swiatlo(x,y-1.,3.6,'i2zar')
def skrzynia(g,x,y,rot=0,co=0):
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,1.8,1.4,1.1,'i2sko'); [g.b(0,0,z,1.86,1.46,.12,'i2skoc') for z in(.0,.5,1.)]; g.b(0,0,1.06,1.5,1.1,.08,'i2sadc')
        if co==0: # hełmy
            for a,b in((-.4,-.2),(.4,-.1),(0,.3)): g.b(a,b,1.1,.7,.6,.4,'i2bl'); g.b(a,b,1.5,.44,.4,.16,'i2blj'); [g.b(a+q*.24,b,1.56,.16,.2,.2,'i2bl') for q in(-1,1)]
        else: [g.b(-.5+i*.34,(i%2-.5)*.4,1.1,.12,.7,.5,'i2mos' if i%2 else 'i2blk') for i in range(4)]
def manekin(g,x,y,rot=0):                 # zbroja na stojaku
    g.obj()
    with g.at(x,y,0,rot):
        dysk(g,0,0,0,1.2,.2,'i2skoc'); g.b(0,0,.2,.2,.2,1.,'i2sko'); g.b(0,0,1.1,1.1,.8,1.1,'i2bl'); g.b(0,-.42,1.2,.6,.08,.8,'i2blk'); g.b(0,0,1.,1.2,.9,.2,'i2mosc'); [g.b(q*.74,0,1.7,.5,.7,.5,'i2blj') for q in(-1,1)]; g.b(0,0,2.3,.9,.8,.8,'i2bl'); g.b(0,-.42,2.5,.7,.08,.2,'tusz'); [g.b(q*.3,0,3.06,.26,.26,.34,'i2bl') for q in(-1,1)]; g.b(0,.1,3.1,.16,.5,.5,'i2law')

# ---------- lawa ----------
def kra(g,x,y,k=1.,rot=0):                # zastygły kożuch na lawie
    g.obj(.3)
    with g.at(x,y,0,rot,k): g.b(0,0,0,2.2,1.4,.2,'i2sadc'); g.b(.1,.1,0,1.5,2.,.18,'i2sadc'); g.b(0,0,.18,1.5,1.1,.08,'i2sad'); g.b(.2,-.1,.22,.7,.12,.06,'i2law','glow'); g.b(-.2,.3,.22,.12,.5,.06,'i2law','glow')
def babel(g,x,y,k=1.):                    # bąbel lawy
    g.obj(.3); dysk(g,x,y,0,1.*k,.2*k,'i2lawj','glow'); dysk(g,x,y,.16*k,.74*k,.24*k,'i2lawj','glow'); g.b(x-.14*k,y-.14*k,.36*k,.3*k,.3*k,.12*k,'i2zar','glow'); [g.b(x+cos(i*1.6)*.9*k,y+sin(i*1.6)*.8*k,0,.24*k,.24*k,.16*k,'i2zar','glow') for i in range(4)]
def helm(g,x,y):                          # kask ochronny ktoś zgubił w bardzo złym miejscu
    g.obj(.3); g.b(x,y,0,1.1,1.,.14,'i2zar'); g.b(x,y,.1,.86,.8,.4,'i2zar'); g.b(x,y,.46,.24,.84,.14,'i2par'); [g.b(x+q*.3,y,.44,.22,.24,.24,'i2zar') for q in(-1,1)]
def wyspa(g,x,y):                         # słup z łańcuchami pośrodku lawowego jeziora
    g.obj(); dysk(g,x,y,-.3,4.4,.7,'i2sad'); dysk(g,x,y,.4,3.6,.2,'i2zuzc'); dysk(g,x,y,.6,2.2,.4,'i2zel'); g.b(x,y,1.,1.2,1.2,4.6,'i2blc'); [g.b(x,y,z,1.4,1.4,.24,'i2mosc') for z in(1.6,3.2,4.8)]; g.b(x,y,5.6,1.7,1.7,.4,'i2zelj'); [g.b(x+q*.5,y,6.,.4,.4,.5,'i2zelj') for q in(-1,1)]; [ (g.b(x+q*.36,y-.62,4.1,.36,.08,.4,'i2zar','glow'),g.b(x+q*.34,y-.67,4.1,.12,.05,.3,'tusz')) for q in(-1,1)]
    for a,b in((-1,-.4),(1,-.4),(.5,1)): lancuch(g,x+a*.7,y+b*.6,4.9,x+a*3.2,y+b*3.,-.1,.2,14,'i2zelj')
    g.swiatlo(x,y-2,4.,'i2law')
def drut(g,x,y,k=1.):                     # pogięte druty i wióry na brzegu
    g.obj(.3); [g.b(x+((i*37)%11-5)*.1*k,y+((i*53)%11-5)*.09*k,0,.09,.09,(.4+(i*29)%7*.15)*k,('i2zelj','i2mosc','i2pat')[i%3]) for i in range(6)]; [g.b(x+((i*37)%11-5)*.1*k+.1,y+((i*53)%11-5)*.09*k,(.36+(i*29)%7*.15)*k,.28*k,.09,.09,('i2zelj','i2mosc','i2pat')[i%3]) for i in range(0,6,2)]
def otwor(g,x,y,k=1.):                    # kratka, z której bucha para
    g.obj(.3); g.b(x,y,0,1.3*k,1.3*k,.08,'i2zelc'); [g.b(x-.45*k+i*.3*k,y,.06,.14*k,1.2*k,.07,'i2zelj') for i in range(4)]; g.b(x,y,.02,1.,1.,.07,'i2law','glow'); para(g,x,y,.3,.7*k,2)

# ---------- drobiazgi ----------
def miecz(g,x,y,h=1.4,c='i2blj',t=0):     # wbity w ziemię sztych, do łanu mieczy
    g.obj(); g.b(x,y,0,.8,.6,.16,'i2zuzj'); g.b(x,y,0,.46,.18,h,c); g.b(x-.1,y-.1,0,.14,.03,h,'i2blk'); g.b(x,y,h,1.1,.3,.22,'i2mos'); g.b(x,y,h+.2,.24,.22,.5,('i2skoc','i2law','i2pat')[t%3]); g.b(x,y,h+.68,.38,.32,.26,'i2mos')
def halabarda(g,x,y,h=2.6,t=0):
    g.obj(); g.b(x,y,0,.8,.6,.16,'i2zuzj'); g.b(x,y,0,.2,.2,h,'i2sko')
    if t%2: [g.b(x+q*.34,y,h-.1,.17,.16,.7 if q else 1.,'i2blk') for q in(-1,0,1)]; g.b(x,y,h-.2,.86,.18,.2,'i2blj')
    else: g.b(x+.42,y,h-.5,.7,.16,.9,'i2blj'); g.b(x+.78,y,h-.4,.16,.12,.7,'i2blk'); g.b(x,y,h,.22,.16,.6,'i2blk'); g.b(x-.32,y,h-.24,.46,.16,.28,'i2blj')
def sruby(g,x,y,k=0):
    g.obj(.3)
    for i in range(4):
        X,Y=x+((i*37+k*13)%11-5)*.13,y+((i*53+k*7)%11-5)*.12; c=('i2blj','i2mos','i2bl','i2patj')[(i+k)%4]; g.b(X,Y,0,.3,.26,.12,c); g.b(X,Y,.1,.12,.12,.12+.14*(i%2),'i2blc')
def narzedzia(g,x,y,rot=0,co=0):
    g.obj(.3)
    with g.at(x,y,.02,rot):
        if co==0: g.b(0,0,0,1.3,.2,.1,'i2blj'); g.b(.7,.12,0,.3,.2,.1,'i2blj'); g.b(.7,-.12,0,.3,.2,.1,'i2blj'); g.b(-.7,0,0,.36,.4,.1,'i2blj')
        elif co==1: g.b(-.2,0,0,1.3,.16,.12,'i2sko'); g.b(.5,0,0,.4,.8,.3,'i2zelj'); g.b(.5,0,.28,.3,.7,.04,'i2blj')
        else: [g.b(.1,q*.12*(1),0,1.2,.1,.1,'i2zelj') for q in(-1,1)]; g.b(-.7,0,0,.4,.3,.12,'i2zelj'); g.b(.8,0,0,.3,.44,.12,'i2law')
def puszka(g,x,y):                        # pusta puszka po sardynkach
    g.obj(.3); g.b(x,y,0,.8,.6,.24,'i2blj'); g.b(x,y,.2,.6,.42,.05,'i2sadc'); g.b(x+.4,y+.2,.2,.3,.5,.3,'i2blk'); g.b(x-.1,y,.22,.4,.1,.06,'i2par')
def iskry(g,x,y):
    g.obj(.3); g.b(x,y,0,.6,.5,.06,'i2sad'); g.b(x+.1,y,.05,.26,.2,.06,'i2law','glow'); g.b(x-.3,y+.3,0,.14,.14,.08,'i2zar','glow'); g.b(x+.4,y-.3,0,.12,.12,.08,'i2lawj','glow'); g.b(x+.5,y+.4,0,.1,.1,.06,'i2zar','glow')
def trawka(g,x,y,k=1.):                   # metalowe wióry
    g.obj(.3); [g.b(x+((i*31)%9-4)*.1*k,y+((i*47)%9-4)*.09*k,0,.08,.08,(.2+(i*23)%5*.11)*k,'i2blj' if i%2 else 'i2zelj') for i in range(5)]; g.b(x+.1,y,0,.4*k,.1,.09,'i2mos')
def pajac(g,x,y): g.obj(.3); g.b(x,y,0,.5,.4,.26,'i2zuzj'); g.b(x+.4,y+.2,0,.3,.3,.18,'i2sad')
def wejscie(g,x,y):                       # brama huty: dwa ceglane piece, między nimi belka z hakiem i kocie uszy z blachy
    g.obj(); y+=1.8
    for q in(-1,1):
        X=x+q*4.3; g.b(X,y,0,2.,1.9,.5,'i2zel'); g.b(X,y,.5,1.7,1.6,5.,'i2ceg'); [g.b(X,y,.5+z*.7,1.74,1.64,.08,'i2cegc') for z in range(1,7)]; [g.b(X,y,z,1.9,1.8,.22,'i2mosc') for z in(1.8,4.2)]; g.b(X,y,5.5,2.1,2.,.44,'i2zelj'); g.b(X,y,5.94,1.3,1.3,.24,'i2zelc'); plomien(g,X,y,6.1,2.4); g.b(X,y-.84,2.4,.9,.1,1.2,'i2zelc'); g.b(X,y-.9,2.5,.7,.08,1.,'i2law','glow'); [g.b(X+a*.2,y-.95,2.4,.08,.06,1.2,'i2zelj') for a in(-1,0,1)]; g.swiatlo(X,y-1.4,4.4,'i2law')
    g.b(x,y,6.,7.2,.7,.6,'i2zelj'); g.b(x,y-.36,6.1,6.8,.06,.4,'i2zar'); [g.b(x-3.+i*.86,y-.4,6.1,.4,.05,.4,'tusz') for i in range(8)]; [ (g.b(x+q*1.1,y,6.6,1.,.5,.8,'i2bl'),g.b(x+q*1.1,y,7.4,.56,.4,.5,'i2bl')) for q in(-1,1)]; [g.b(x+q*.8,y-.3,6.7,.4,.1,.4,'i2zar','glow') for q in(-1,1)]; [ogniwa(g,x+q*2.4,y,6.,4,'i2blj') for q in(-1,1)]
ZIE=('i2zuz i2zuzc i2zuzj i2sad i2sadc i2bl i2blc i2blj i2zel i2zelc i2zelj i2mosc i2zar i2ceg i2cegc i2cegj','i2bl i2blc i2blj i2zel i2zelc i2zelj i2mosc i2zar i2ceg i2cegc i2cegj','i2zelc','i2zelj',['swiatlo','i2law','i2lawj','i2zar','i2zarj'],'i2law i2lawc i2lawj')
BIOM=dict(wejscie=wejscie)
def atlas(rz):
    rz('drzewo',*[lambda g,x,y,h=h,w=w:komin(g,x,y,h,w) for h,w in((5.4,0),(7.,1),(8.6,2))],*wys(wieza,5.8,7.4),*wys(iglica,4.8,6.6),lambda g,x,y:zbiornik(g,x,y,6.2),lambda g,x,y:rurownia(g,x,y,7.))
    rz('niski',*wys(halda,.8,1.1),*wys(glaz,.9,1.3),lambda g,x,y:wegiel(g,x,y,1.),lambda g,x,y:kolano(g,x,y,1.),lambda g,x,y:sztabki(g,x,y,.9,'i2blj','i2blc'),lambda g,x,y:zebatka(g,x,y,.9))
    rz('glaz',*wys(glaz,1.,1.5)); rz('halda',*wys(halda,1.,1.5)); rz('wegiel',*wys(wegiel,1.,1.4)); rz('sztabki',lambda g,x,y:sztabki(g,x,y,1.),lambda g,x,y:sztabki(g,x,y,1.1,'i2patj','i2pat')); rz('zebatka',lambda g,x,y:zebatka(g,x,y,1.2,20),lambda g,x,y:zebatka(g,x,y,1.5,60,'i2mos','i2mosc'))
    rz('kowadlo',*[lambda g,x,y,c=c:kowadlo(g,x,y,1.1,c,(10,40,-20)[c]) for c in range(3)]); rz('piecyk',lambda g,x,y:piecyk(g,x,y,1.,0),lambda g,x,y:piecyk(g,x,y,1.15,45)); rz('beczka',*[lambda g,x,y,c=c:beczka(g,x,y,1.,c) for c in range(3)]); rz('stojak',lambda g,x,y:stojak(g,x,y,0,0),lambda g,x,y:stojak(g,x,y,45,2))
    rz('wozek',lambda g,x,y:wozek(g,x,y,0,0),lambda g,x,y:wozek(g,x,y,90,1),lambda g,x,y:wozek(g,x,y,45,2)); rz('mlot',lambda g,x,y:mlot(g,x,y,20)); rz('kadz',lambda g,x,y:kadz(g,x,y,20)); rz('forma',*[lambda g,x,y,c=c:forma(g,x,y,(0,45,20)[c],c) for c in range(3)]); rz('miech',*obr(miech,20))
    rz('ruraX',lambda g,x,y:rura(g,x,y,0,4.),lambda g,x,y:rura(g,x,y,0,5.6,'i2bl')); rz('ruraY',lambda g,x,y:rura(g,x,y,90,4.),lambda g,x,y:rura(g,x,y,90,5.6,'i2bl')); rz('lancX',lambda g,x,y:bariera(g,x,y,0,4.4)); rz('lancY',lambda g,x,y:bariera(g,x,y,90,4.4)); rz('zawor',lambda g,x,y:rurownia(g,x,y,3.4))
    rz('tablica',*[lambda g,x,y,c=c:tablica(g,x,y,c) for c in range(4)]); rz('lampa',lampa); rz('beben',*obr(beben,20,70)); rz('klatka',lambda g,x,y:klatka(g,x,y,0),lambda g,x,y:klatka(g,x,y,1)); rz('dzwig',*obr(dzwig,-20)); rz('huta',huta); rz('tron',wielkipiec); rz('wodociag',lambda g,x,y:mniej(g,x,y,wodociag,.89)); rz('stolowka',lambda g,x,y:mniej(g,x,y,stolowka,.95)); rz('skrzynia',lambda g,x,y:skrzynia(g,x,y,10,0),lambda g,x,y:skrzynia(g,x,y,55,1)); rz('manekin',*obr(manekin,20,60)); rz('kominN',lambda g,x,y:komin(g,x,y,4.2,3))
    rz('kra',lambda g,x,y:kra(g,x,y,1.,10),lambda g,x,y:kra(g,x,y,.7,70),dz=.45); rz('babel',*wys(babel,.8,1.2),dz=.45); rz('helm',helm,dz=.45); rz('wyspa',wyspa,dz=.45); rz('drut',*wys(drut,1.,1.4)); rz('otwor',*wys(otwor,1.))
    rz('zboze',*[lambda g,x,y,h=h,c=c,t=t:miecz(g,x,y,h,c,t) for h,c,t in((1.1,'i2blj',0),(1.4,'i2bl',1),(1.,'i2patj',2),(1.6,'i2blj',1))]); rz('kuku',lambda g,x,y:halabarda(g,x,y,2.4,0),lambda g,x,y:halabarda(g,x,y,2.8,1),lambda g,x,y:halabarda(g,x,y,2.1,1))
    rz('sruby',*[lambda g,x,y,k=k:sruby(g,x,y,k) for k in range(3)]); rz('narzedzia',*[lambda g,x,y,k=k:narzedzia(g,x,y,(20,75,130)[k],k) for k in range(3)]); rz('puszka',puszka); rz('iskry',iskry); rz('trawka',*wys(trawka,1.,1.3)); rz('pajac',pajac)
