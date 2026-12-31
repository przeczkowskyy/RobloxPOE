# Piekło 1: popielne równiny przed bramą (ASHEN GATES). Rzeka dusz, łodzie, martwe drzewa z drapaków, świece, połamane kolumny i kolejka, która stoi od wieków.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
sin,cos,pi=math.sin,math.cos,math.pi
def rad(a): return math.radians(a)
def dysk(g,x,y,z,w,h,c,kind='plain'):     # okrągła warstwa, w = średnica
    g.b(x,y,z,w,w*.5,h-.03,c,kind); g.b(x,y,z,w*.5,w,h-.015,c,kind); g.b(x,y,z,w*.8,w*.8,h,c,kind)
def tarcza(g,x,y,z,r,gr,c,kind='plain'):  # krąg stojący przodem do -y, środek na wysokości z
    for a,b in((2,1),(1,2),(1.6,1.6)): g.b(x,y,z-b*r/2,a*r,gr,b*r,c,kind)
def popiol(g,x,y,k=1.):                   # kupka popiołu pod rzeczą
    g.b(x,y,0,2.4*k,1.6*k,.22*k,'i1popj'); g.b(x+.2*k,y-.1*k,0,1.6*k,2.3*k,.2*k,'i1popj'); g.b(x,y,.2*k,1.4*k,1.1*k,.16*k,'i1pop')
def plomien(g,x,y,z,k=1.,c='i1plom',c2='i1roz'):
    g.b(x,y,z,.34*k,.34*k,.3*k,c2,'glow'); g.b(x,y,z+.12*k,.24*k,.24*k,.5*k,c,'glow'); g.b(x+.03*k,y,z+.6*k,.12*k,.12*k,.24*k,c,'glow')

# ---------- drzewa z drapaków ----------
def drapak(g,x,y,h=6.,wiek=0):            # martwe drzewo owinięte sznurkiem, z półkami i pomponem na nitce
    g.obj(); popiol(g,x,y,.9); r=.86 if h>6 else .7
    for i in range(4): a=i*90+20; g.b(x+cos(rad(a))*.55,y+sin(rad(a))*.55,0,.6,.6,.5,'i1drz')
    g.b(x,y,0,r+.16,r+.16,.7,'i1drz'); z=.6; n=int((h-1.2)/.3)
    for i in range(n):                    # sznurek owinięty warstwami, miejscami postrzępiony
        goly=(i*7+wiek*5)%11 in(3,4); c='i1drzj' if goly else ('i1szn' if i%2 else 'i1sznc')
        g.b(x,y,z,r-.14 if goly else r+(.06 if i%2 else 0),r-.14 if goly else r+(.06 if i%2 else 0),.31,c); z+=.3
    # półki do leżenia
    for i,(q,a) in enumerate(((.44,30),(.7,210))):
        if h<5 and i: break
        zz=h*q; dx,dy=cos(rad(a+wiek*70)),sin(rad(a+wiek*70)); X,Y=x+dx*.95,y+dy*.95
        g.b(x+dx*.5,y+dy*.5,zz-.24,.9,.9,.2,'i1drz'); g.b(X,Y,zz,1.7,1.7,.22,'i1bordc'); g.b(X,Y,zz+.2,1.5,1.5,.16,'i1bord' if i==0 else 'i1granj')
        if i==0: g.b(X+dx*.5,Y+dy*.5,zz-.9,.05,.05,.9,'i1drz'); g.b(X+dx*.5,Y+dy*.5,zz-1.2,.36,.36,.36,'i1roz')
    # gołe konary
    g.b(x,y,z,.66,.66,.5,'i1drz'); z+=.4
    for i in range(5):
        a=i*72+wiek*31+10; dx,dy=cos(rad(a)),sin(rad(a)); u=.4
        for s in range(3 if h>5 else 2):
            g.b(x+dx*u,y+dy*u,z-.2+s*.42,.5-.1*s,.5-.1*s,.44,'i1drz' if s<2 else 'i1drzj'); u+=.42
        g.b(x+dx*(u-.1)-dy*.3,y+dy*(u-.1)+dx*.3,z+.7,.2,.2,.7,'i1drzj'); g.b(x+dx*(u-.2)+dy*.24,y+dy*(u-.2)-dx*.24,z+.9,.16,.16,.5,'i1drzj')
def iglica(g,x,y,h=6.):                   # skalny kieł z żarem w szczelinach
    g.obj(); popiol(g,x,y,1.1); w=2.3
    for i in range(6):
        q=i/6; g.b(x+(i%2-.5)*.14,y+(i%3-1)*.1,h*q,w*(1-q*.82),w*(1-q*.82)*.9,h/6+.02,'i1zar' if i%2 else 'i1spal')
        if i<4: g.b(x+w*(1-q*.82)*.5,y-.1+i%2*.3,h*q+.1,.08,.2,h/8,'i1czer','glow'); g.b(x-.2+i%2*.4,y-w*(1-q*.82)*.45,h*q+.2,.2,.08,h/9,'i1roz','glow')
    g.b(x+.9,y-.7,0,.9,.9,h*.24,'i1spal'); g.b(x-.9,y+.5,0,.8,.8,h*.32,'i1zar')
def kolumna(g,x,y,h=6.,cala=True,k=1.):   # marmurowa kolumna, przeważnie ułamana
    g.obj(); g.b(x,y,0,1.9*k,1.9*k,.36,'i1marc'); g.b(x,y,.34,1.6*k,1.6*k,.24,'i1mar'); n=int((h-1.)/.9)
    for i in range(n):
        d=((i*5)%3-1)*.05; dysk(g,x+d,y,.56+i*.9,1.24*k,.88,'i1mar'); g.b(x+d,y,.56+i*.9+.84,1.3*k,1.3*k*.5,.06,'i1marc')
        for a in(-.38,0,.38): g.b(x+d+a*k,y-.61*k,.6+i*.9,.1,.06,.8,'i1marc'); g.b(x+d+.61*k,y+a*k,.6+i*.9,.06,.1,.8,'i1marc')
    z=.56+n*.9
    if cala: g.b(x,y,z,1.6*k,1.6*k,.24,'i1zl'); g.b(x,y,z+.22,1.96*k,1.96*k,.42,'i1mar'); [ (g.b(x+q*.62*k,y+.1,z+.62,.52,.4,.5,'i1mar'),g.b(x+q*.62*k,y+.1,z+1.1,.28,.3,.26,'i1mar')) for q in(-1,1)]
    else: g.b(x-.2,y+.1,z,.8*k,.9*k,.42,'i1mar'); g.b(x-.36,y+.2,z+.4,.4*k,.4*k,.3,'i1marc'); popiol(g,x+1.1,y-.9,.5); g.b(x+1.1,y-.9,.2,.7,.5,.4,'i1mar')
def swiecznik(g,x,y,h=5.,n=5):            # pęk ogromnych świec, które zapłakały się woskiem
    g.obj(); dysk(g,x,y,0,2.5,.3,'i1woskc'); L=[(0,0,1.,.95),(.75,-.45,.66,.7),(-.7,-.35,.52,.75),(.2,.8,.74,.62),(-.6,.6,.36,.6),(.9,.5,.3,.55)]
    for i,(a,b,q,w) in enumerate(L[:n]):
        H=h*q; dysk(g,x+a,y+b,0,w,H,'i1wosk'); dysk(g,x+a,y+b,H-.05,w*1.06,.16,'i1woskc')
        for s in range(4): t=s*90+i*40; g.b(x+a+cos(rad(t))*w*.48,y+b+sin(rad(t))*w*.48,H-.3-(s*.37+i*.2)%1.1,.2,.2,.5+(s*.37+i*.2)%1.1,'i1woskc')
        g.b(x+a,y+b,H+.1,.07,.07,.2,'tusz'); plomien(g,x+a,y+b,H+.22,1.1 if i else 1.4)
    g.swiatlo(x,y,4.2,'i1plom')
def walowisko(g,x,y,h=5.):                # skalna ściana z niszami: w każdej ktoś czeka
    g.obj(); g.b(x,y,0,2.8,2.4,h*.72,'i1zar'); g.b(x-.3,y+.2,h*.7,2.,1.8,h*.2,'i1spal'); g.b(x+.2,y+.1,h*.88,1.2,1.1,h*.12,'i1zar'); g.b(x,y,h*.36,2.94,2.54,.2,'i1spal')
    for i in range(2):
        z=.5+i*h*.36; g.b(x+(i-.5)*1.1,y-1.22,z,.9,.1,1.1,'tusz'); g.b(x+(i-.5)*1.1,y-1.28,z+.1,.5,.1,.6,'i1duch','glow'); [g.b(x+(i-.5)*1.1+q*.12,y-1.34,z+.42,.09,.06,.14,'tusz') for q in(-1,1)]
        g.b(x+1.42,y+(i-.5)*-1.,z+.2,.1,.8,1.,'tusz'); g.b(x+1.46,y+(i-.5)*-1.,z+.3,.1,.44,.5,'i1roz','glow')

# ---------- niskie rzeczy przy ścianach ----------
def kopczyk(g,x,y,k=1.):
    g.obj(); g.b(x,y,0,2.2*k,1.7*k,.4*k,'i1pop'); g.b(x,y,0,1.6*k,2.2*k,.36*k,'i1pop'); g.b(x-.1*k,y+.1*k,.34*k,1.5*k,1.3*k,.34*k,'i1popj'); g.b(x-.2*k,y+.1*k,.66*k,.8*k,.7*k,.24*k,'i1popj')
def glaz(g,x,y,k=1.):
    g.obj(); g.b(x,y,0,1.7*k,1.4*k,.8*k,'i1zar'); g.b(x+.1*k,y,.7*k,1.1*k,1.*k,.4*k,'i1spal'); g.b(x-.9*k,y-.3*k,0,.7*k,.7*k,.5*k,'i1spal'); g.b(x+.86*k,y-.2*k,.14*k,.06,.5*k,.12,'i1czer','glow'); g.b(x+.1*k,y-.71*k,.3*k,.6*k,.06,.1,'i1czer','glow')
def pienek(g,x,y,k=1.):                   # złamany drapak
    g.obj(); g.b(x,y,0,.9*k,.9*k,.3,'i1drz'); [g.b(x,y,.3+i*.26,.78*k+(i%2)*.06,.78*k+(i%2)*.06,.27,'i1szn' if i%2 else 'i1sznc') for i in range(int(3*k)+1)]; z=.3+(int(3*k)+1)*.26; g.b(x-.1,y,z,.4,.44,.36,'i1drz'); g.b(x+.2,y+.1,z,.2,.2,.6,'i1drzj'); popiol(g,x+.7,y-.6,.5)
def swieczki(g,x,y,k=1.):
    g.obj(); 
    for i,(a,b,h,w) in enumerate(((0,0,1.3,.5),(.5,-.3,.8,.42),(-.45,-.2,.6,.46),(.1,.5,.95,.4))): dysk(g,x+a*k,y+b*k,0,w*k,h*k,'i1wosk'); g.b(x+a*k,y+b*k,h*k-.1,w*k*1.04,w*k*.6,.14,'i1woskc'); plomien(g,x+a*k,y+b*k,h*k+.04,.7*k)
    g.b(x,y,0,1.6*k,1.3*k,.08,'i1woskc'); g.swiatlo(x,y,2.6,'i1plom')
def swieca(g,x,y,h=1.2,c='i1wosk'):       # jedna, do łanu świec
    g.obj(); dysk(g,x,y,0,.5,h,c); g.b(x,y,0,.76,.6,.1,'i1woskc'); g.b(x+.2,y-.2,h*.3,.14,.14,h*.6,'i1woskc'); plomien(g,x,y,h,.8)

# ---------- kolejka ----------
def slupek(g,x,y): dysk(g,x,y,0,.8,.14,'i1zlc'); g.b(x,y,.1,.18,.18,1.3,'i1zl'); g.b(x,y,1.36,.3,.3,.3,'i1zl'); [g.b(x+q*.1,y,1.62,.09,.12,.14,'i1zl') for q in(-1,1)]
def sznur(g,x,y,rot=0,dl=4.,c='i1bord'):  # dwa słupki z kocimi uszami i aksamitny sznur
    g.obj()
    with g.at(x,y,0,rot):
        n=int(dl/2); L=[-dl/2+i*dl/n for i in range(n+1)]
        for a in L: slupek(g,a,0)
        for a,b in zip(L,L[1:]):
            for i in range(7): t=(i+.5)/7; g.b(a+(b-a)*t,0,1.24-.62*(1-(2*t-1)**2),(b-a)/7+.04,.2,.2,c)
def tablica(g,x,y,co=0):                  # tabliczki dla czekających
    g.obj()
    with g.at(x,y,0,18):
        dysk(g,0,0,0,1.,.16,'i1zlc'); g.b(0,0,.1,.2,.2,2.,'i1drz'); g.b(0,-.1,1.5,2.1,.18,1.4,'i1drz'); g.b(0,-.2,1.6,1.9,.1,1.2,('i1wosk','i1gran','i1bord','i1wosk')[co]); f=-.28
        if co==0:                         # strzałka w lewo i w prawo naraz
            g.b(0,f,2.12,1.2,.06,.16,'tusz'); [ (g.b(q*.6,f,2.02,.14,.06,.36,'tusz'),g.b(q*.72,f,2.1,.14,.06,.2,'tusz')) for q in(-1,1)]; g.b(0,f,1.74,.7,.06,.1,'i1czer')
        elif co==1:                       # numerek: 666 na wyświetlaczu
            for i in(-1,0,1): X=i*.52; g.b(X-.14,f,1.8,.09,.06,.8,'i1roz','glow'); g.b(X+.14,f,1.8,.09,.06,.42,'i1roz','glow'); [g.b(X,f,z,.32,.06,.09,'i1roz','glow') for z in(1.8,2.16,2.52)]
        elif co==2:                       # łapka: tu stać
            g.b(0,f,1.78,.62,.06,.42,'i1wosk'); [g.b(a,f,b,.2,.06,.24,'i1wosk') for a,b in((-.44,2.1),(-.16,2.32),(.16,2.32),(.44,2.1))]
        else:                             # zegarek bez wskazówek
            tarcza(g,0,f,2.2,.46,.06,'i1gran'); g.b(0,f-.04,2.2,.08,.05,.34,'i1wosk'); g.b(.12,f-.04,2.16,.3,.05,.08,'i1wosk')
def duch(g,x,y,k=1.,co=0,rot=0):          # dusza w kolejce: przezroczysty kot z numerkiem albo z walizką
    g.obj(.3)
    with g.at(x,y,.25,rot,k):
        g.b(0,.1,0,.6,.5,.2,'i1duchc','glow'); g.b(0,0,.18,.9,.74,.8,'i1duch','glow'); g.b(0,-.06,.96,1.1,.86,.8,'i1duch','glow'); [ (g.b(q*.36,0,1.74,.3,.26,.34,'i1duch','glow'),g.b(q*.24,-.5,1.26,.16,.06,.28,'i1gran')) for q in(-1,1)]; g.b(0,-.5,1.12,.14,.06,.08,'i1roz'); g.b(.3,.5,.1,.24,.5,.24,'i1duchc','glow')
        if co==0: g.b(-.5,-.44,.62,.5,.08,.56,'papier'); g.b(-.5,-.5,.74,.24,.04,.3,'i1czer')
        elif co==1: g.b(.72,-.1,0,.6,.9,.7,'i1sznc'); g.b(.72,-.1,.7,.14,.4,.14,'i1drz'); g.b(.72,-.1,.2,.64,.94,.1,'i1drz')
        elif co==2: g.b(0,-.04,1.96,.86,.74,.2,'i1bord'); g.b(0,0,2.14,.56,.5,.3,'i1bord'); g.b(0,-.5,1.34,.7,.05,.1,'i1gran')
        else: [g.b(0,-.6,1.4+i*.24,.5-i*.12,.05,.06,'papier') for i in range(2)]; g.b(0,-.52,1.3,.86,.05,.1,'i1granj')
def kolejka(g,x,y,n=4,rot=0):             # kilka dusz jedna za drugą między sznurami
    with g.at(x,y,0,rot):
        for i in range(n): duch(g,-(n-1)*.8+i*1.6,0,.92+(i%2)*.1,(i*3+n)%4,90)
    g.swiatlo(x,y,3.4,'i1duch')
def automat(g,x,y):                       # bierz numerek
    g.obj()
    with g.at(x,y,0,14):
        g.b(0,0,0,1.5,1.2,.3,'i1gran'); g.b(0,0,.3,1.2,.9,2.,'i1czer'); g.b(0,0,2.3,1.4,1.1,.3,'i1bord'); [g.b(q*.45,.1,2.58,.4,.3,.4,'i1czer') for q in(-1,1)]; g.b(0,-.48,1.5,.86,.08,.6,'i1gran'); [g.b(-.26+i*.26,-.54,1.62,.12,.05,.36,'i1plom','glow') for i in range(3)]
        g.b(0,-.5,.98,.6,.1,.2,'tusz')
        for i in range(5): g.b(.02*i,-.66-.14*i,.92-.17*i,.4,.16,.12,'papier' if i%2 else 'i1wosk')
        g.b(.3,-1.3,.02,.9,.4,.06,'papier'); g.b(.9,-1.2,.02,.4,.6,.05,'i1wosk')
def okienko(g,x,y,rot=0):                 # budka z okienkiem: ZARAZ WRACAM od trzystu lat
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,4.6,3.2,.4,'i1bruc'); g.b(0,0,.4,4.,2.8,3.6,'i1bord'); [g.b(q*1.9,-1.3,.4,.4,.4,3.7,'i1zl') for q in(-1,1)]; g.b(0,-1.46,1.6,2.4,.12,1.8,'tusz'); g.b(0,-1.5,1.6,2.2,.1,1.6,'i1plom','glow')
        for i in range(-2,3): g.b(i*.48,-1.58,1.6,.1,.08,1.7,'i1zlc')
        g.b(0,-1.8,1.36,3.,.7,.2,'i1drzj'); g.b(-.6,-1.8,1.56,.7,.4,.3,'papier'); g.b(.8,-1.9,1.56,.3,.3,.26,'i1zl')
        for i in range(5): g.b(-1.84+i*.92,-1.75,3.7-.06*(i%2),.94,1.2,.2,'i1wosk' if i%2 else 'i1czer'); g.b(-1.84+i*.92,-2.3,3.44,.94,.1,.36,'i1wosk' if i%2 else 'i1czer')
        g.b(0,0,4.,4.6,3.4,.4,'i1bordc'); g.b(0,0,4.4,3.4,2.4,.5,'i1bord'); g.b(0,-.4,4.9,2.8,.3,1.1,'i1gran'); [g.b(-.9+i*.6,-.58,5.2,.3,.06,.5,'i1roz','glow') for i in range(4)]
        [ (g.b(q*1.5,.2,4.9,.7,.5,.5,'i1bord'),g.b(q*1.5,.2,5.36,.36,.4,.4,'i1bord')) for q in(-1,1)]
    popiol(g,x+2.6,y-1.4,.8); g.swiatlo(x,y-2.2,4.6,'i1plom')
def lawka(g,x,y,rot=0,co=0):              # ławka dla czekających
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1): g.b(q*1.3,0,0,.2,1.,.7,'i1gran'); g.b(q*1.3,.44,.7,.2,.16,1.,'i1gran')
        for i in range(3): g.b(0,-.36+i*.34,.7,3.2,.28,.14,'i1drzj')
        for i in range(2): g.b(0,.46,1.1+i*.36,3.2,.14,.28,'i1drzj')
        if co==1:                         # ktoś zasnął pod gazetą
            g.b(-.2,-.05,.84,1.9,.8,.5,'i1duch','glow'); g.b(-.9,-.1,.9,.8,.8,.7,'i1duch','glow'); g.b(-.1,-.1,1.3,1.5,.9,.1,'papier'); [g.b(-.3+i*.4,-.2,1.4,.26,.5,.03,'i1marc') for i in range(3)]; g.b(-.9,-.1,1.6,.26,.2,.26,'i1duch','glow'); [g.b(-1.+i*.24,.1,2.2+i*.4,.2+.06*i,.06,.06,'papier') for i in range(3)]
        elif co==2: g.b(.8,0,.84,.9,.5,.7,'i1sznc'); g.b(.8,0,1.54,.3,.12,.14,'i1drz'); g.b(-.7,0,.84,.5,.5,.5,'i1zl')
def bagaz(g,x,y,k=1.,s=0):                # sterta walizek
    g.obj()
    for i,(a,b,z,w,d,h,c,r) in enumerate(((0,0,0,1.7,1.1,.7,'i1sznc',8),(.1,.1,.7,1.4,.9,.55,'i1bord',-14),(-.1,0,1.25,1.,.8,.5,'i1granj',22),(1.3,-.5,0,.8,.6,1.1,'i1drzj',30),(-1.2,.3,0,.7,.7,.8,'i1diac',0))[s:]):
        with g.at(x+a*k,y+b*k,(z-(0,.7,1.25)[s] if i<3-s and s else z)*k,r,k): g.b(0,0,0,w,d,h,c); [g.b(q*w*.3,0,-.0,.12,d+.06,h+.03,'i1zlc') for q in(-1,1)]; g.b(0,0,h,.34,.12,.14,'i1drz'); g.b(0,-d/2-.03,h*.4,.2,.05,.2,'i1zl')
def biwak(g,x,y,rot=0):                   # namiot z koca tych, co czekają od wczoraj
    g.obj()
    with g.at(x,y,0,rot):
        for i in range(6): w=2.9-i*.5; g.b(0,0,i*.42,w,3.,.44,'i1granj' if i%2 else 'i1gran')
        g.b(0,-1.52,0,1.3,.1,1.4,'tusz'); g.b(0,-1.56,.1,.5,.08,.24,'i1duch','glow'); [g.b(q*.16,-1.6,.6,.12,.06,.16,'i1plom','glow') for q in(-1,1)]; g.b(0,-1.5,2.4,.14,.14,.7,'i1drz'); g.b(.3,-1.5,2.8,.6,.06,.34,'i1roz')
        [g.b(q*1.7,-1.4,0,.14,.14,.4,'i1drz') for q in(-1,1)]
    g.obj(); X,Y=x+2.2*cos(rad(rot-60)),y+2.2*sin(rad(rot-60)); [g.b(X+cos(i*1.05)*.5,Y+sin(i*1.05)*.5,0,.36,.36,.24,'i1spal') for i in range(6)]; plomien(g,X,Y,.1,1.6); g.swiatlo(X,Y,3.6,'i1roz')

# ---------- rzeka dusz ----------
def lodz(g,x,y,rot=0,zal=0.,wrak=False,k=1.): # łódź z kocim dziobem; na wodzie część kadłuba jest zanurzona
    g.obj()
    with g.at(x,y,-zal,rot,k):
        for i in range(-4,5):
            q=abs(i)/4; w=2.*(1-q*q*.72); z=q*q*.7
            if wrak and i in(1,2): 
                g.b(i*.8,-w*.42,z,.76,.24,.5,'i1drz'); continue
            g.b(i*.8,0,z,.82,w*.8,.3,'i1drz'); [g.b(i*.8,s*w*.46,z+.2,.82,.24,.9,'i1gran' if i%2 else 'i1granj') for s in(-1,1)]; [g.b(i*.8,s*w*.5,z+1.02,.84,.2,.16,'i1zl') for s in(-1,1)]
        g.b(3.7,0,.8,.5,.5,1.8,'i1drz'); g.b(3.8,0,2.5,1.,.9,.8,'i1gran'); [ (g.b(3.6,s*.3,3.26,.26,.26,.36,'i1gran'),g.b(4.32,s*.22,2.84,.06,.18,.24,'i1duszj','glow')) for s in(-1,1)]; g.b(-3.6,0,1.,.4,.4,1.2,'i1drz'); g.b(-3.5,0,2.1,.3,.3,.6,'i1drz')
        [g.b(a,0,.86,.4,1.5,.14,'i1drzj') for a in(-1.4,1.2 if not wrak else -.2)]
        if wrak: popiol(g,1.4,-.8,1.1); g.b(2.4,-1.6,0,1.6,.24,.14,'i1drzj')
        else: g.b(-.4,.9,1.16,3.6,.14,.14,'i1szn'); g.b(1.6,.9,1.1,.9,.5,.12,'i1szn')
    if zal: g.swiatlo(x,y,3.4,'i1duszj')
def pomost(g,x,y,rot=0,dl=5.):
    g.obj()
    with g.at(x,y,0,rot):
        for i in range(int(dl/.55)): g.b(-dl/2+.28+i*.55,0,.5,.48,2.1,.16,'i1drzj' if i%3 else 'i1drz')
        for a in(-dl/2+.3,0,dl/2-.3):
            for s in(-1,1): g.b(a,s*1.,-.4,.26,.26,1.5,'i1drz'); g.b(a,s*1.,1.1,.32,.32,.12,'i1zlc')
        g.b(dl/2-.3,1.,1.2,.1,.1,1.4,'i1drz'); g.b(dl/2-.3,.7,2.5,.12,.7,.1,'i1drz'); g.b(dl/2-.3,.5,1.9,.36,.36,.5,'i1duszj','glow'); g.b(dl/2-.3,.5,2.38,.44,.44,.12,'i1zl')
    g.swiatlo(x+cos(rad(rot))*dl*.4,y+sin(rad(rot))*dl*.4,3.6,'i1duszj')
def boja(g,x,y):                          # dzwonek na wodzie
    g.obj(); dysk(g,x,y,-.2,1.2,.5,'i1bord'); dysk(g,x,y,.3,.9,.2,'i1wosk'); [g.b(x+a*.3,y+b*.3,.5,.1,.1,1.1,'i1zlc') for a in(-1,1) for b in(-1,1)]; g.b(x,y,1.55,.8,.8,.14,'i1zlc'); g.b(x,y,.98,.4,.4,.44,'i1zl'); g.b(x,y,1.7,.24,.24,.3,'i1duszj','glow')
def zniczl(g,x,y,c='i1roz'):              # lampion puszczony na wodę
    g.obj(.3); dysk(g,x,y,0,.95,.12,'i1bordc'); [g.b(x+cos(i*1.05)*.42,y+sin(i*1.05)*.42,.06,.26,.26,.24,c) for i in range(6)]; g.b(x,y,.1,.3,.3,.3,'i1wosk'); plomien(g,x,y,.38,.6)
def szuwar(g,x,y,k=1.):                   # popielna trzcina ze świecącymi czubkami
    g.obj(.3)
    for i in range(5): a,b=((i*37)%11-5)*.09*k,((i*53)%11-5)*.08*k; h=(.8+(i*29)%7*.16)*k; g.b(x+a,y+b,0,.09,.09,h,'i1drz'); g.b(x+a,y+b,h,.15,.15,.32*k,'i1duszj' if i%2 else 'i1drzj','glow' if i%2 else 'plain')
def dusza_w(g,x,y,co=0):                  # głowa duszy wystaje z rzeki
    g.obj(.3); k=.8; g.b(x,y,-.1,1.,.8,.55,'i1duch','glow'); [ (g.b(x+q*.3,y,.44,.26,.22,.28,'i1duch','glow'),g.b(x+q*.2,y-.44,.14,.13,.06,.2,'i1gran')) for q in(-1,1)]; g.b(x,y,-.05,1.6,1.3,.08,'i1duszj'); 
    if co: g.b(x,y,.4,.8,.7,.2,'i1czer'); g.b(x,y,.58,.5,.5,.24,'i1wosk')
def osc(g,x,y,rot=0,k=1.):                # szkielet wieloryba-ryby, w połowie w popiele
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(-3.4,0,0,2.4,2.2,1.4,'i1wosk'); g.b(-4.4,0,0,1.,1.5,1.,'i1wosk'); g.b(-3.2,0,1.3,1.6,1.7,.6,'i1wosk'); [g.b(-3.5,q*1.08,.7,.7,.14,.6,'tusz') for q in(-1,1)]; [g.b(-4.8+i*.3,q*.6,.5,.16,.3,.3,'i1woskc') for i in range(3) for q in(-1,1)]
        for i in range(6):
            a=-1.6+i*.95; h=2.5-abs(i-1.5)*.38; g.b(a,0,h-.2,.8,.4,.36,'i1woskc'); 
            for s in(-1,1): g.b(a,s*.6,h-.35,.3,.9,.26,'i1wosk'); g.b(a,s*1.05,h-1.2,.28,.26,1.,'i1wosk'); g.b(a,s*(1.12-.1*(i%2)),0,.24,.24,max(.3,h-1.1),'i1woskc')
        [g.b(4.6+i*.4,s*(.3+i*.42),.7+i*.36,.5,.5,.44,'i1wosk') for i in range(3) for s in(-1,1)]; g.b(4.2,0,.3,1.,.4,.6,'i1woskc')
    popiol(g,x,y,1.4); popiol(g,x-2,y+1,1.1)

# ---------- brama, sąd i reszta ----------
def przeslo(g,x,y,rot=0,dl=4.):           # żelazny płot z kocimi uszami
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1): g.b(q*dl/2,0,0,.4,.4,2.3,'i1bruc'); g.b(q*dl/2,0,2.3,.56,.56,.2,'i1zlc'); g.b(q*dl/2,0,2.5,.3,.3,.3,'i1zl')
        n=int(dl/.56)
        for i in range(1,n): a=-dl/2+i*dl/n; g.b(a,0,.2,.13,.13,1.7+(.3 if i%2 else 0),'i1gran'); g.b(a,0,1.9+(.3 if i%2 else 0),.24,.16,.2,'i1zl'); [g.b(a+s*.08,0,2.08+(.3 if i%2 else 0),.07,.12,.12,'i1zl') for s in(-1,1)]
        [g.b(0,0,z,dl-.3,.16,.16,'i1granj') for z in(.4,1.5)]
def brama(g,x,y,rot=0):                   # skrzydło prawdziwej bramy, zawsze zamknięte
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1):
            g.b(q*3.6,0,0,2.2,2.2,.7,'i1bruc'); g.b(q*3.6,0,.7,1.7,1.7,6.6,'i1mar'); [g.b(q*3.6,0,z,1.86,1.86,.24,'i1marc') for z in(2.2,3.9,5.6)]; g.b(q*3.6,0,7.3,2.3,2.3,.5,'i1zl'); g.b(q*3.6,0,7.8,1.5,1.5,1.2,'i1mar'); [ (g.b(q*3.6+s*.46,0,9.,.5,.6,.6,'i1mar'),g.b(q*3.6+s*.34,-.78,8.3,.3,.08,.36,'i1roz','glow')) for s in(-1,1)]
        for i in range(-4,5): h=6.4-abs(i)*.24; g.b(i*.62,0,.3,.2,.2,h,'i1gran'); g.b(i*.62,0,.3+h,.34,.24,.4,'i1zl')
        [g.b(0,0,z,5.4,.24,.24,'i1granj') for z in(.7,3.,5.)]; tarcza(g,0,-.16,4.,.95,.2,'i1zl'); tarcza(g,0,-.28,4.,.66,.2,'i1bord'); g.b(0,-.44,3.66,.5,.08,.4,'i1zl'); [g.b(a,-.44,b,.18,.08,.2,'i1zl') for a,b in((-.34,4.),(-.12,4.2),(.12,4.2),(.34,4.))]
        g.b(0,-.4,2.1,1.5,.16,.7,'papier'); g.b(0,-.5,2.3,1.1,.05,.14,'i1czer')
    g.swiatlo(x,y-1.5,5.,'i1roz')
def kolumna_lez(g,x,y,rot=0):             # przewrócona kolumna
    g.obj()
    with g.at(x,y,0,rot):
        for i in range(4):
            a=-2.4+i*1.5+(.3 if i>1 else 0); g.b(a,0,.0,1.36,1.3,.7,'i1mar'); g.b(a,0,.16,1.36,1.56,.36,'i1mar'); g.b(a,0,.6,1.36,1.,.3,'i1mar'); g.b(a+.68,0,.08,.06,1.2,.7,'i1marc'); [g.b(a,s*.36,.86,1.2,.08,.06,'i1marc') for s in(-1,0,1)]
        g.b(3.9,0,0,.8,1.9,1.5,'i1mar'); g.b(3.4,0,.1,.24,1.5,1.2,'i1zl')
    popiol(g,x-.6,y-.9,.8)
def posag(g,x,y,rot=0):                   # trójgłowy piesek na cokole
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,3.4,3.,.5,'i1bruc'); g.b(0,0,.5,2.8,2.4,1.5,'i1bru'); g.b(0,0,2.,3.2,2.8,.3,'i1bruj'); g.b(0,-1.24,.9,1.4,.08,.7,'i1zl')
        z=2.3; g.b(0,.3,z,1.9,1.6,1.9,'i1zar'); [g.b(q*.6,-.7,z,.5,.6,1.3,'i1zar') for q in(-1,1)]; g.b(0,1.2,z+.2,.4,.4,1.6,'i1zar')
        for q in(-1,0,1):
            X,Z=q*1.05,z+1.7+(0 if q else .5); g.b(X,-.3,Z,1.05,.96,.9,'i1spal' if q else 'i1zar'); g.b(X,-.9,Z,.54,.5,.4,'i1spal' if q else 'i1zar'); [ (g.b(X+s*.4,-.2,Z+.8,.26,.24,.5,'i1spal' if q else 'i1zar'),g.b(X+s*.24,-.8,Z+.5,.2,.08,.2,'i1plom','glow')) for s in(-1,1)]; g.b(X,-1.16,Z+.26,.2,.08,.14,'i1roz'); g.b(X,-.3,Z-.12,1.1,1.,.16,'i1zl')
    g.swiatlo(x,y-1.6,3.4,'i1plom')
def lampa(g,x,y):                         # żelazna latarnia z różowym ogniem
    g.obj(); dysk(g,x,y,0,1.,.24,'i1bruc'); g.b(x,y,.2,.24,.24,3.,'i1gran'); g.b(x,y,1.4,.4,.4,.16,'i1zlc'); g.b(x,y,3.1,.9,.9,.16,'i1zlc'); g.b(x,y,3.26,.6,.6,.8,'i1roz','glow'); g.b(x,y,3.3,.3,.3,.9,'i1plom','glow'); [g.b(x+a*.36,y+b*.36,3.2,.1,.1,.9,'i1gran') for a in(-1,1) for b in(-1,1)]; g.b(x,y,4.06,1.,1.,.2,'i1gran'); [g.b(x+q*.28,y,4.24,.26,.2,.3,'i1gran') for q in(-1,1)]
    g.swiatlo(x,y,5.,'i1roz')
def urna(g,x,y,k=1.,c='i1granj'):
    g.obj(); dysk(g,x,y,0,.8*k,.2*k,c); dysk(g,x,y,.2*k,1.2*k,.5*k,c); dysk(g,x,y,.5*k,1.26*k,.14*k,'i1zl'); dysk(g,x,y,.66*k,1.*k,.3*k,c); dysk(g,x,y,.94*k,.6*k,.24*k,c); dysk(g,x,y,1.16*k,.9*k,.12*k,'i1zl'); g.b(x+.8*k,y-.5*k,0,.8*k,.6*k,.12*k,'i1popj')
def fumarola(g,x,y,k=1.):                 # dymi się i żarzy
    g.obj(); g.b(x,y,0,1.9*k,1.6*k,.4*k,'i1zar'); g.b(x,y,.4*k,1.4*k,1.2*k,.4*k,'i1spal'); g.b(x,y,.78*k,.8*k,.7*k,.06,'i1czer','glow'); g.b(x,y,.8*k,.4*k,.4*k,.07,'i1plom','glow'); [g.b(x+(i%2-.5)*.3*k,y+.1,(1.2+i*.5)*k,(.4+i*.12)*k,(.36+i*.1)*k,.3*k,'i1popj') for i in range(3)]; g.swiatlo(x,y,3.,'i1czer')
def dzwon(g,x,y,rot=0):
    g.obj()
    with g.at(x,y,0,rot):
        [ (g.b(q*1.2,0,0,.34,.9,.24,'i1drz'),g.b(q*1.2,0,.2,.3,.3,3.,'i1drz')) for q in(-1,1)]; g.b(0,0,3.1,3.2,.44,.34,'i1drzj'); g.b(0,0,2.7,.2,.2,.5,'i1zlc'); dysk(g,0,0,1.5,1.5,.3,'i1zl'); dysk(g,0,0,1.8,1.2,.7,'i1zl'); dysk(g,0,0,2.46,.8,.3,'i1zlc'); g.b(0,0,1.2,.3,.3,.4,'i1zlc'); g.b(.3,-.1,.4,.08,.08,.9,'i1szn')
def szafka(g,x,y,rot=0,h=3):              # szafa na akta, nie domyka się
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,1.8,1.5,.2,'i1gran'); g.b(0,0,.2,1.7,1.4,h*1.,'i1bru')
        for i in range(h):
            o=.7 if (i*2+h)%3==0 else 0; g.b(0,-.74-o/2,.3+i,1.5,.1+o,.8,'i1bruj'); g.b(0,-.82-o,.6+i,.5,.08,.14,'i1zl')
            if o: [g.b(-.5+j*.25,-.8,.9+i,.1,.5,.4,('papier','i1szn','papier','i1czer','papier')[j]) for j in range(5)]
        [g.b(a,b,h+.2+c,1.1,.9,.2,q) for a,b,c,q in((0,0,0,'i1szn'),(.1,.05,.2,'papier'),(-.05,0,.4,'i1bord'),(.05,.05,.6,'papier'))]; g.b(.9,-1.2,0,.8,.6,.1,'papier')
def zwoje(g,x,y,k=1.):                    # stos akt i zwojów
    g.obj()
    for i,(a,b,z,c) in enumerate(((0,0,0,'i1szn'),(.1,.1,.26,'papier'),(-.1,0,.52,'i1bord'),(.05,.05,.78,'i1szn'),(0,0,1.04,'papier'),(.1,0,1.3,'i1granj'))[:3 if k<.9 else 6]): g.b(x+a,y+b,z*k*1.1,1.4*k,1.1*k,.27*k*1.1,c); g.b(x+a+.05,y+b-.05,(z+.06)*k*1.1,1.36*k,1.14*k,.14*k,'papier')
    g.b(x+1.1*k,y-.3*k,0,.4*k,1.2*k,.36*k,'i1wosk'); g.b(x+1.1*k,y-.3*k,.02,.44*k,.3*k,.4*k,'i1czer')
def waga(g,x,y,rot=0,h=5.):               # waga sprawiedliwości: jedna szala z rybą zawsze niżej
    g.obj()
    with g.at(x,y,0,rot):
        dysk(g,0,0,0,2.6,.4,'i1bruc'); dysk(g,0,0,.4,1.8,.4,'i1mar'); dysk(g,0,0,.8,.6,h-1.6,'i1zl'); dysk(g,0,0,h*.5,.9,.24,'i1zlc'); g.b(0,0,h-.9,.8,.8,.8,'i1zl'); [g.b(q*.26,0,h-.16,.26,.3,.4,'i1zl') for q in(-1,1)]
        for i in range(-5,6): g.b(i*.42,0,h-.8+i*.09,.46,.26,.26,'i1zl')
        for q,z in((-1,h*.3),(1,h*.48)):
            [g.b(q*2.1+a*.6,b*.6,z,.06,.06,h-.9+q*.45-z,'i1zlc') for a in(-1,1) for b in(-1,1)]; dysk(g,q*2.1,0,z-.1,1.9,.2,'i1zl'); dysk(g,q*2.1,0,z+.1,1.5,.05,'i1zlc')
            if q<0: g.b(q*2.1,0,z+.14,1.,.4,.4,'i1duszj'); g.b(q*2.1+.6,0,z+.14,.3,.6,.3,'i1dusz')
            else: g.b(q*2.1,0,z+.14,.5,.5,.16,'papier')
def lawa(g,x,y,rot=0,n=4):                # ława przysięgłych: wszyscy śpią
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,n*1.4+.6,2.,.5,'i1drz'); g.b(0,-.7,.5,n*1.4+.6,.3,1.2,'i1bord'); g.b(0,-.7,1.7,n*1.4+.8,.44,.16,'i1zl'); g.b(0,.8,.5,n*1.4+.6,.3,2.2,'i1bordc'); [g.b(-n*.7+i*1.4,-.88,.7,.9,.06,.8,'i1bordc') for i in range(n+1) if i<n+1 and abs(-n*.7+i*1.4)<n*.7+.1]
    with g.at(x,y,0,rot):
        for i in range(n): duch(g,-n*.7+.7+i*1.4,0,.86,(i+n)%4)
def trybuna(g,x,y):                       # pulpit sędziego nad areną; patrzy na kamerę (w dół ekranu)
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,.4,0,9.,4.6,.6,'i1bruc'); g.b(0,.5,.6,8.,3.8,.5,'i1bru'); g.b(0,.2,1.1,6.4,2.4,3.2,'i1bord'); g.b(0,.2,4.3,7.,2.9,.36,'i1zl'); g.b(0,-1.02,1.5,5.4,.1,2.4,'i1bordc')
        tarcza(g,0,-1.16,2.8,1.,.16,'i1zl'); g.b(0,-1.28,2.4,.9,.08,.5,'i1bordc'); [g.b(a,-1.28,b,.24,.08,.28,'i1bordc') for a,b in((-.6,2.9),(-.2,3.14),(.2,3.14),(.6,2.9))]
        for q in(-1,1):
            kolumna(g,q*4.2,.6,6.6,True,.8); g.b(q*2.4,-.4,4.66,.5,.5,.9,'i1wosk'); plomien(g,q*2.4,-.4,5.56,1.1)
        g.b(0,2.,1.1,4.4,.8,7.4,'i1bordc'); g.b(0,1.9,8.3,4.8,1.,.4,'i1zl'); [ (g.b(q*1.6,1.9,8.7,1.1,.8,.9,'i1bordc'),g.b(q*1.6,1.9,9.5,.6,.6,.7,'i1bordc'),g.b(q*1.6,1.48,8.8,.5,.1,.6,'i1roz')) for q in(-1,1)]; g.b(0,1.54,4.7,3.4,.1,3.,'i1bord'); zwoje(g,1.2,-.2,.5)
    g.swiatlo(x+1,y-1,6.5,'i1plom')
def siatka(g,x,y):                        # stojak na siatki na motyle
    g.obj()
    with g.at(x,y,0,20):
        g.b(0,0,0,2.,.9,.5,'i1drz'); g.b(0,0,.5,1.8,.7,.3,'i1drzj')
        for i in(-1,0,1):
            X=i*.6; h=2.4+(i%2)*.4; g.b(X,0,.4,.13,.13,h,'i1szn'); [g.b(X+cos(t*pi/4)*.42,0,h+.8+sin(t*pi/4)*.42,.2,.14,.2,'i1zl') for t in range(8)]; g.b(X,.24,h+.5,.6,.5,.6,'i1duch'); g.b(X,.5,h+.2,.3,.36,.5,'i1duchc')
def sloik(g,x,y,k=1.,c='i1duch'):         # słoik z duszą
    g.obj(); dysk(g,x,y,0,1.*k,.14*k,'i1granj'); dysk(g,x,y,.14*k,1.1*k,1.*k,c,'glow'); dysk(g,x,y,1.14*k,.8*k,.16*k,'i1duchc'); dysk(g,x,y,1.28*k,.96*k,.24*k,'i1bord'); [g.b(x+q*.18*k,y-.56*k,.6*k,.13*k,.06,.24*k,'i1gran') for q in(-1,1)]; g.b(x+.55*k,y+.1*k,.4*k,.06,.4*k,.5*k,'papier')
def regal(g,x,y,rot=0):                   # półka ze słoikami
    g.obj()
    with g.at(x,y,0,rot):
        [g.b(q*1.7,0,0,.24,.9,3.7,'i1drz') for q in(-1,1)]; [g.b(0,0,z,3.6,1.,.18,'i1drzj') for z in(.3,1.5,2.7)]; g.b(0,.42,.3,3.4,.1,3.3,'i1drz'); g.b(0,0,3.7,3.9,1.1,.2,'i1zlc')
        for j in range(3):
            for i in range(4):
                if (i*3+j*5)%7==0: continue
                X,Z=-1.2+i*.8,.5+j*1.2; g.b(X,-.1,Z,.56,.56,.62,('i1duch','i1roz','i1duszj','i1plom')[(i+j*2)%4],'glow'); g.b(X,-.1,Z+.62,.44,.44,.16,'i1bord'); [g.b(X+q*.1,-.4,Z+.26,.08,.05,.16,'i1gran') for q in(-1,1)]
    g.swiatlo(x,y-1.2,3.6,'i1duch')
def gablota(g,x,y,rot=0):                 # motyle przypięte szpilkami
    g.obj()
    with g.at(x,y,0,rot):
        [g.b(q*1.3,0,0,.2,.8,1.2,'i1drz') for q in(-1,1)]; g.b(0,0,1.1,3.2,.5,2.2,'i1drzj'); g.b(0,-.26,1.3,2.8,.06,1.8,'i1wosk')
        for i,(a,b,c) in enumerate(((-.9,2.4,'i1roz'),(0,2.5,'i1duszj'),(.9,2.3,'i1plom'),(-.5,1.6,'i1granj'),(.5,1.5,'i1czer'))): [g.b(a+q*.2,-.32,b,.26,.05,.4,c) for q in(-1,1)]; g.b(a,-.36,b,.08,.05,.36,'tusz')
# ---------- drobiazgi pod nogami ----------
def bilety(g,x,y,k=0):
    g.obj(.3)
    for i in range(3):
        with g.at(x+((i*37+k*13)%9-4)*.13,y+((i*53+k*7)%9-4)*.13,0,(i*47+k*31)%90): g.b(0,0,.02+i*.02,.5,.3,.04,('papier','i1wosk','papier')[i]); g.b(.08,0,.06+i*.02,.2,.12,.02,('i1czer','i1granj','i1czer')[(i+k)%3])
def rybka(g,x,y,rot=0):
    g.obj(.3)
    with g.at(x,y,.02,rot): g.b(0,0,0,1.,.1,.1,'i1wosk'); [g.b(-.2+i*.22,0,0,.08,.5-.1*i,.08,'i1wosk') for i in range(3)]; g.b(-.56,0,0,.34,.34,.18,'i1wosk'); g.b(.52,0,0,.12,.44,.1,'i1wosk'); g.b(-.6,-.1,.16,.08,.08,.05,'tusz')
def iskry(g,x,y):
    g.obj(.3); g.b(x,y,0,.6,.5,.06,'i1spal'); g.b(x+.1,y,.05,.26,.2,.06,'i1czer','glow'); g.b(x-.3,y+.3,.0,.14,.14,.08,'i1plom','glow'); g.b(x+.4,y-.3,0,.12,.12,.08,'i1roz','glow')
def trawka(g,x,y,k=1.):                   # sztywne popielne źdźbła
    g.obj(.3); [g.b(x+((i*31)%9-4)*.09*k,y+((i*47)%9-4)*.09*k,0,.08,.08,(.3+(i*23)%5*.13)*k,'i1drzj' if i%2 else 'i1bru') for i in range(6)]
def pajac(g,x,y): g.obj(.3); g.b(x,y,0,.5,.4,.3,'i1popj'); g.b(x+.4,y+.2,0,.3,.3,.2,'i1popj')
def wejscie(g,x,y):                       # brama z żelaza: dwie kolumny, kocie uszy i napis z płomyków; kolumny stoją z tyłu, żeby kratki obok zostały wolne
    g.obj(); y+=1.8
    for q in(-1,1):
        X=x+q*4.3; g.b(X,y,0,2.,1.9,.5,'i1bruc'); g.b(X,y,.5,1.6,1.5,5.2,'i1mar'); [g.b(X,y,z,1.76,1.66,.2,'i1marc') for z in(1.9,3.4,4.9)]; g.b(X,y,5.7,2.1,2.,.5,'i1zl'); g.b(X,y,6.2,1.2,1.2,.3,'i1zar'); plomien(g,X,y,6.4,2.4); g.swiatlo(X,y-1.4,4.4,'i1roz')
        for i in range(3): a=x+q*(3.2-i*.42); g.b(a,y+.1+i*.4,.1,.16,.16,2.9-i*.2,'i1gran'); g.b(a,y+.1+i*.4,3.-i*.2,.26,.26,.3,'i1zl')
    for i in range(-4,5): z=6.2+1.1*(1-(i/4.5)**2); g.b(x+i*.84,y,z,.88,.4,.5,'i1gran'); g.b(x+i*.84,y,z+.44,.88,.24,.14,'i1zl')
    [ (g.b(x+q*1.,y,7.7,.9,.36,.7,'i1gran'),g.b(x+q*1.,y,8.34,.5,.3,.5,'i1gran')) for q in(-1,1)]; [g.b(x+q*.7,y-.22,6.5,.4,.1,.5,'i1plom','glow') for q in(-1,1)]
ZIE=('i1pop i1popc i1popj i1zar i1spal i1bru i1bruc i1bruj i1bord i1mar i1marc i1drzj i1zlc','i1bru i1bruc i1bruj i1bord i1mar i1marc i1drzj i1zlc','i1bruc','i1drzj',['swiatlo','i1plom','i1roz','i1duszj','i1duch','i1czer'],'i1dusz i1duszc i1duszj')
BIOM=dict(wejscie=wejscie)
def atlas(rz):
    rz('drzewo',*[lambda g,x,y,h=h,w=w:drapak(g,x,y,h,w) for h,w in((5.2,0),(6.6,1),(8.2,3))],*wys(iglica,5.4,7.2,8.8),lambda g,x,y:kolumna(g,x,y,6.8),*wys(walowisko,5.2,7.))
    rz('niski',*wys(kopczyk,.8,1.1),*wys(glaz,.9,1.3),*wys(pienek,.9,1.2),lambda g,x,y:swieczki(g,x,y,.9),lambda g,x,y:trawka(g,x,y,1.6))
    rz('glaz',*wys(glaz,1.,1.5)); rz('kopczyk',*wys(kopczyk,1.,1.5)); rz('drapak',*[lambda g,x,y,h=h,w=w:drapak(g,x,y,h,w) for h,w in((4.6,4),)])
    rz('swiece',lambda g,x,y:swiecznik(g,x,y,3.2,5),lambda g,x,y:swiecznik(g,x,y,4.4,6),lambda g,x,y:swiecznik(g,x,y,2.4,4)); rz('swieczki',*wys(swieczki,1.,1.3)); rz('lampa',lampa)
    rz('zboze',*wys(swieca,.7,1.,1.3,1.6)); rz('kuku',*wys(swieca,2.2,2.8,3.4))
    rz('kolumna',lambda g,x,y:kolumna(g,x,y,3.4,False),lambda g,x,y:kolumna(g,x,y,5.2,False),lambda g,x,y:kolumna(g,x,y,5.4)); rz('kolumnaL',*obr(kolumna_lez,20,110))
    rz('sznurX',lambda g,x,y:sznur(g,x,y,0,4.),lambda g,x,y:sznur(g,x,y,0,6.)); rz('sznurY',lambda g,x,y:sznur(g,x,y,90,4.),lambda g,x,y:sznur(g,x,y,90,6.))
    rz('tablica',*[lambda g,x,y,c=c:tablica(g,x,y,c) for c in range(4)]); rz('duch',lambda g,x,y:duch(g,x,y,1.,0,0),lambda g,x,y:duch(g,x,y,1.05,1,45),lambda g,x,y:duch(g,x,y,.95,2,20),lambda g,x,y:duch(g,x,y,1.,3,70))
    rz('kolejka',lambda g,x,y:kolejka(g,x,y,4,0),lambda g,x,y:kolejka(g,x,y,5,90)); rz('automat',automat); rz('okienko',okienko)
    rz('lawka',lambda g,x,y:lawka(g,x,y,10,1),lambda g,x,y:lawka(g,x,y,60,2),lambda g,x,y:lawka(g,x,y,0,0)); rz('bagaz',lambda g,x,y:bagaz(g,x,y,1.),lambda g,x,y:bagaz(g,x,y,1.1,2)); rz('biwak',*obr(biwak,10,50))
    rz('lodzw',*[lambda g,x,y,r=r:lodz(g,x,y,r,.5) for r in(15,80)],dz=.45); rz('lodz',lambda g,x,y:lodz(g,x,y,30,.1,True),lambda g,x,y:lodz(g,x,y,-20,.0)); rz('pomost',*obr(pomost,0,90)); rz('boja',boja,dz=.45); rz('lampion',lambda g,x,y:zniczl(g,x,y),lambda g,x,y:zniczl(g,x,y,'i1duszj'),lambda g,x,y:zniczl(g,x,y,'i1czer'),dz=.45); rz('duszaw',lambda g,x,y:dusza_w(g,x,y),lambda g,x,y:dusza_w(g,x,y,1),dz=.45); rz('szuwar',*wys(szuwar,1.,1.5))
    rz('osc',*obr(osc,20)); rz('plotX',lambda g,x,y:przeslo(g,x,y,0)); rz('plotY',lambda g,x,y:przeslo(g,x,y,90)); rz('brama',brama); rz('posag',*obr(posag,45)); rz('urna',lambda g,x,y:urna(g,x,y,1.),lambda g,x,y:urna(g,x,y,1.3,'i1bord'),lambda g,x,y:urna(g,x,y,.8,'i1zar')); rz('fumarola',*wys(fumarola,1.,1.5)); rz('dzwon',*obr(dzwon,20,70))
    rz('szafka',lambda g,x,y:szafka(g,x,y,10,3),lambda g,x,y:szafka(g,x,y,50,2),lambda g,x,y:szafka(g,x,y,0,4)); rz('zwoje',*wys(zwoje,1.,.8)); rz('waga',lambda g,x,y:waga(g,x,y,45,4.8)); rz('lawa',lambda g,x,y:lawa(g,x,y,45,4),lambda g,x,y:lawa(g,x,y,0,3)); rz('tron',trybuna)
    rz('siatka',siatka); rz('sloik',lambda g,x,y:sloik(g,x,y,1.),lambda g,x,y:sloik(g,x,y,1.3,'i1duszj'),lambda g,x,y:sloik(g,x,y,.8,'i1roz')); rz('regal',*obr(regal,10,50)); rz('gablota',*obr(gablota,0,40))
    rz('bilety',*[lambda g,x,y,k=k:bilety(g,x,y,k) for k in range(4)]); rz('rybka',*obr(rybka,20,75,140)); rz('iskry',iskry); rz('trawka',*wys(trawka,.8,1.1)); rz('pajac',pajac)
