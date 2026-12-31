# Piekło 3: lodowe dno (THE FROZEN PIT). Tu piekło zamarzło na kość: bryły z rzeczami zamrożonymi w środku, sople, przeręble, bałwany z rogami i zorza za ścianami.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
sin,cos,pi=math.sin,math.cos,math.pi
def rad(a): return math.radians(a)
def dysk(g,x,y,z,w,h,c,kind='plain'):     # okrągła warstwa, w = średnica
    g.b(x,y,z,w,w*.5,h-.03,c,kind); g.b(x,y,z,w*.5,w,h-.015,c,kind); g.b(x,y,z,w*.8,w*.8,h,c,kind)
def tarcza(g,x,y,z,r,gr,c,kind='plain'):  # krąg stojący przodem do -y, środek na wysokości z
    for a,b in((2,1),(1,2),(1.6,1.6)): g.b(x,y,z-b*r/2,a*r,gr,b*r,c,kind)
def snieg(g,x,y,k=1.):                    # śnieg pod rzeczą
    g.b(x,y,0,2.4*k,1.6*k,.2*k,'i3snic'); g.b(x+.2*k,y-.1*k,0,1.6*k,2.3*k,.18*k,'i3snic'); g.b(x-.4*k,y-.4*k,.16*k,.9*k,.7*k,.14*k,'i3sni')
def czapa(g,x,y,z,w,d,h=.26):             # czapa śniegu z nawisem
    g.b(x,y,z,w+.16,d+.16,h*.6,'i3sni'); g.b(x,y,z+h*.5,w*.86,d*.86,h*.6,'i3snij'); g.b(x-w*.3,y-d*.5-.04,z-.14,w*.24,.14,.2,'i3sni'); g.b(x+w*.5+.04,y+d*.2,z-.2,.14,d*.24,.26,'i3sni')
def sople(g,x,y,z,w,n=4,k=1.,os_=0):      # rząd sopli zwisających od z w dół
    for i in range(n):
        t=(i+.5)/n-.5; l=(.3+((i*7+3)%5)*.13)*k; a,b=(x+t*w,y) if os_==0 else (x,y+t*w)
        g.b(a,b,z-l*.5,.16*k,.16*k,l*.5,'i3lodj'); g.b(a,b,z-l,.08*k,.08*k,l*.55,'i3lod')
def plomyk(g,x,y,z,k=1.):                 # niebieski płomyk
    g.b(x,y,z,.34*k,.34*k,.3*k,'i3lodc','glow'); g.b(x,y,z+.12*k,.24*k,.24*k,.44*k,'i3zor','glow'); g.b(x+.02*k,y,z+.52*k,.12*k,.12*k,.24*k,'i3zorj','glow')

# ---------- wysokie, za ścianami ----------
def iglica(g,x,y,h=6.,zw=0):              # lodowy kieł: coraz węższe bryły, na krawędziach szron
    g.obj(); snieg(g,x,y,1.3); n=7; A,B,C=(('i3lod','i3lodc','i3lodj'),('i3skaj','i3ska','i3zofj'))[zw]
    for i in range(n):
        q=i/n; W=2.7*(1-q*.84); X=x+sin(i*1.7)*.14; Y=y+cos(i*2.3)*.12; g.b(X,Y,h*q,W,W*.86,h/n+.02,B if i%2 else A); g.b(X-W*.3,Y-W*.43-.02,h*q+.1,W*.2,.06,h/n*.8,C); g.b(X+W*.5+.01,Y-W*.2,h*q+.16,.06,W*.2,h/n*.6,C)
        if i%3==2: g.b(X,Y,h*(q+.95/n),W*.98,W*.84,.12,'i3sni')
    for a,b,k in((1.3,-.7,.36),(-1.25,.4,.46),(.5,1.2,.28)): g.b(x+a,y+b,0,.86,.8,h*k*.6,B); g.b(x+a+.06,y+b,h*k*.6,.52,.5,h*k*.4,A); g.b(x+a+.06,y+b,h*k,.24,.24,.3,C)
def skala(g,x,y,h=5.):                    # fioletowa turnia pod grubą czapą
    g.obj(); snieg(g,x,y,1.4); w=3.; n=5
    for i in range(n):
        q=i/n; W=w*(1-q*.5); X=x+((i*3)%4-1.5)*.13; Y=y+((i*5)%4-1.5)*.12; g.b(X,Y,h*q,W,W*.84,h/n,'i3skac' if i%2 else 'i3ska'); g.b(X-W*.2,Y-W*.42-.02,h*q+.1,W*.3,.06,h/n*.5,'i3skaj')
        if i<n-1: czapa(g,X+W*.1,Y,h*(q+1/n)-.04,W*.98,W*.82,.16)
        if i in(1,3): sople(g,X-W*.1,Y-W*.44,h*(q+1/n),W*.7,4,1.1)
    czapa(g,x,y,h,w*.52,w*.44,.5); g.b(x+.1,y,h+.4,.7,.6,.3,'i3snij')
def jodla(g,x,y,h=5.,k=1.):               # jodła w śniegu, każde piętro ma białą krawędź
    g.obj(); snieg(g,x,y,.8*k); g.b(x,y,0,.5*k,.5*k,h*.24,'i3drzc'); n=5
    for i in range(n):
        q=i/n; W=2.9*k*(1-q*.8); z=h*(.16+q*.76); X=x+(i%2-.5)*.1; c=('i3cho','i3choc')[i%2]; g.b(X,y,z,W,W*.6,h*.13,c); g.b(X,y,z,W*.6,W,h*.13,c); g.b(X,y,z,W*.82,W*.82,h*.15,c)
        g.b(X,y,z+h*.13,W*.8,W*.5,.14,'i3sni'); g.b(X,y,z+h*.13,W*.5,W*.8,.14,'i3sni'); g.b(X+W*.3,y-W*.42,z+.04,W*.24,.12,.14,'i3snij'); g.b(X-W*.34,y-W*.36,z+.02,W*.2,.12,.12,'i3choj')
    g.b(x,y,h*.94,.4*k,.4*k,h*.12,'i3cho'); g.b(x,y,h*1.04,.34*k,.34*k,.2,'i3snij')
def zorza(g,x,y,h=6.,c=0):                # zorza zamarznięta na wieszaku ze skał: świecące wstęgi
    g.obj(); snieg(g,x,y,1.2); A,B,C,D=(('i3zor','i3zorj','i3zof','i3zofj'),('i3zof','i3zofj','i3zor','i3zorj'))[c]
    [g.b(x+q*1.9,y,0,.8,.8,.9+.3*q,'i3ska') for q in(-1,1)]; [czapa(g,x+q*1.9,y,.9+.3*q,.8,.8,.2) for q in(-1,1)]
    for i in range(15):
        t=i/14; X=x-2.1+t*4.2; Y=y+sin(t*7.5)*.75; b=h*(.3+.14*sin(t*9+1)); t2=h*(.8+.2*sin(t*5+c)); g.b(X,Y,b,.36,.3,(t2-b)*.36,B,'glow'); g.b(X,Y,b+(t2-b)*.34,.36,.28,(t2-b)*.38,A,'glow')
        if i%2==0: g.b(X,Y,b+(t2-b)*.7,.34,.2,(t2-b)*.3,C,'glow')
        if i%4==1: g.b(X,Y,t2+.2,.16,.12,.34,D,'glow')
    g.swiatlo(x,y-1.4,4.6,A)
def wodospad(g,x,y,h=6.):                 # wodospad, któremu zamarzło w połowie skoku
    g.obj(); snieg(g,x,y,1.4); g.b(x,y+.7,0,4.2,1.6,h*.92,'i3ska'); g.b(x,y+.7,h*.3,4.36,1.7,.3,'i3skac'); g.b(x,y+.7,h*.62,4.3,1.66,.3,'i3skac'); czapa(g,x,y+.7,h*.92,4.2,1.6,.4)
    for i in range(9): X=x-1.5+i*.38; l=h*(.86-((i*5)%4)*.05); d=.5+((i*3)%3)*.16; g.b(X,y-.2-d*.2,.1,.36,d,l,('i3lod','i3lodj','i3lodc')[i%3]); g.b(X,y-.2-d*.2,l,.36,d+.2,.18,'i3sni')
    for i in range(5): a=-1.6+i*.8; g.b(x+a,y-1.1,0,.6,.7,.3+((i*3)%4)*.22,'i3lodj' if i%2 else 'i3lod')
    sople(g,x-1.9,y-.16,h*.8,.6,2,1.4); sople(g,x+1.9,y-.16,h*.7,.6,2,1.6)

# ---------- niskie i średnie ----------
def glaz(g,x,y,k=1.):
    g.obj(); g.b(x,y,0,2.1*k,1.5*k,.8*k,'i3ska'); g.b(x+.1*k,y,.0,1.5*k,2.*k,.7*k,'i3ska'); g.b(x-.1*k,y+.1*k,.7*k,1.5*k,1.3*k,.5*k,'i3skaj'); g.b(x-.5*k,y-.78*k,.16*k,.6*k,.06,.36*k,'i3skac'); czapa(g,x-.1*k,y+.1*k,1.18*k,1.4*k,1.2*k,.24); g.b(x+.9*k,y-.5*k,0,.7*k,.7*k,.36*k,'i3ska'); g.b(x+.9*k,y-.5*k,.34*k,.62*k,.6*k,.14*k,'i3sni')
def zaspa(g,x,y,k=1.):
    g.obj(); g.b(x,y,0,2.5*k,1.6*k,.4*k,'i3snic'); g.b(x,y,0,1.7*k,2.2*k,.42*k,'i3snic'); g.b(x-.1*k,y+.1*k,.36*k,1.8*k,1.5*k,.34*k,'i3sni'); g.b(x-.2*k,y+.2*k,.66*k,1.1*k,1.*k,.26*k,'i3snij'); g.b(x+.8*k,y-.8*k,0,.6*k,.5*k,.24*k,'i3sni')
def bryla(g,x,y,k=1.,r=10):               # lodowe klocki jeden na drugim
    g.obj()
    with g.at(x,y,0,r,k):
        for a,b,z,w,h,c in((0,0,0,1.7,1.1,'i3lodc'),(1.2,-.3,0,.9,.7,'i3lod'),(-.2,.1,1.1,1.1,.8,'i3lod')):
            g.b(a,b,z,w,w*.92,h,c); g.b(a-w*.24,b-w*.46-.02,z+h*.2,w*.2,.05,h*.6,'i3lodj'); g.b(a+w*.1,b-w*.46-.02,z+h*.5,w*.1,.05,h*.3,'i3lodk'); g.b(a,b,z+h-.04,w*.9,w*.82,.1,'i3lodj')
        czapa(g,-.2,.1,1.9,.9,.8,.18)
def sopel(g,x,y,k=1.):                    # sople rosnące z ziemi
    g.obj(); snieg(g,x,y,.7*k)
    for i,(a,b,h,w) in enumerate(((0,0,2.1,.7),(.62,-.2,1.3,.5),(-.55,-.1,1.5,.52),(.1,-.6,.9,.4),(-.2,.55,1.2,.44))): g.b(x+a*k,y+b*k,0,w*k,w*k,h*.5*k,('i3lodc','i3lod')[i%2]); g.b(x+a*k,y+b*k,h*.48*k,w*.62*k,w*.62*k,h*.3*k,'i3lod'); g.b(x+a*k,y+b*k,h*.76*k,w*.32*k,w*.32*k,h*.26*k,'i3lodj'); g.b(x+a*k-w*.2*k,y+b*k-w*.5*k-.02,.1,w*.24*k,.05,h*.36*k,'i3lodk')
def zamro(g,x,y,co=0,r=12):               # bryła lodu, a w środku coś, co ktoś tu zostawił
    g.obj(); snieg(g,x,y,1.1)
    with g.at(x,y,0,r):
        g.b(0,0,0,2.,1.7,2.3,'i3lod'); g.b(0,0,2.24,1.8,1.5,.14,'i3lodj'); g.b(0,-.86,.1,1.74,.06,2.04,'i3lodc'); g.b(1.01,0,.1,.06,1.4,2.04,'i3lodc'); [g.b(a,-.9,b,w,.05,h,'i3lodk') for a,b,w,h in((-.84,.2,.12,1.7),(-.6,1.96,.5,.1),(.78,.16,.08,.7))]; g.b(1.05,-.5,1.2,.05,.12,.8,'i3lodk'); czapa(g,-.3,.2,2.34,1.1,.9,.2); sople(g,.3,-.9,2.3,1.1,4,.8)
        f=-.92
        if co==0: # budzik, który dzwoni od stu lat
            tarcza(g,0,f,1.1,.52,.08,'i3czer'); tarcza(g,0,f-.05,1.1,.4,.08,'i3kos'); g.b(0,f-.1,1.1,.07,.05,.3,'tusz'); g.b(.1,f-.1,1.08,.22,.05,.07,'tusz'); [g.b(q*.36,f,1.6,.3,.08,.2,'i3zlo') for q in(-1,1)]; [g.b(q*.3,f,.5,.12,.08,.2,'i3czec') for q in(-1,1)]
        elif co==1: # but i skarpeta
            g.b(-.1,f,.5,.9,.08,.36,'i3czer'); g.b(-.3,f,.8,.5,.08,.7,'i3czer'); g.b(-.3,f-.03,1.4,.62,.08,.2,'i3snij'); g.b(.0,f-.03,.44,1.1,.08,.12,'tusz'); g.b(-.3,f-.05,1.1,.5,.05,.1,'i3zlo')
        elif co==2: # rybka w pół skoku
            g.b(.1,f,.9,.9,.08,.5,'i3zlo'); g.b(.1,f-.02,1.02,1.1,.08,.26,'i3zlo'); g.b(-.56,f,.84,.26,.08,.64,'i3zloc'); g.b(.1,f,1.36,.4,.08,.2,'i3zloc'); g.b(.36,f-.05,1.14,.16,.06,.18,'tusz'); g.b(.2,f-.05,.96,.1,.05,.2,'i3zloc'); [g.b(a,f,b,.14,.06,.14,'i3lodk') for a,b in((.7,1.6),(.5,1.84),(.8,.6))]
        elif co==3: # diabełek w pół kichnięcia
            g.b(0,f,.4,.7,.08,.7,'i3zof'); g.b(0,f-.02,1.,.9,.08,.7,'i3zof'); [g.b(q*.34,f,1.66,.18,.08,.26,'i3kos') for q in(-1,1)]; [g.b(q*.2,f-.06,1.32,.24,.05,.08,'tusz') for q in(-1,1)]; g.b(0,f-.06,1.04,.36,.05,.2,'tusz'); [g.b(a,f-.02,b,.12,.06,.12,'i3lodk') for a,b in((.5,.9),(.66,.7),(.6,1.16),(.76,.96))]; g.b(-.52,f,.6,.36,.08,.14,'i3zof')
        elif co==4: # czajnik z herbatą
            g.b(0,f,.6,.9,.08,.6,'i3cho'); g.b(0,f-.02,.7,1.1,.08,.36,'i3cho'); g.b(0,f,1.2,.6,.08,.12,'i3choj'); g.b(0,f,1.3,.18,.08,.16,'i3zlo'); g.b(.66,f,.9,.26,.08,.18,'i3cho'); g.b(.8,f,1.04,.14,.08,.26,'i3cho'); g.b(-.64,f,.74,.14,.08,.46,'i3choc'); [g.b(.84+i*.02,f,1.4+i*.22,.18,.06,.14,'i3snij') for i in range(2)]
        else: # kaczka z gumy
            g.b(-.06,f,.56,.96,.08,.46,'i3zlo'); g.b(.24,f-.02,.94,.5,.08,.5,'i3zlo'); g.b(.58,f-.03,1.08,.26,.08,.14,'i3czej'); g.b(.3,f-.06,1.2,.1,.05,.14,'tusz'); g.b(-.5,f,.86,.2,.08,.26,'i3zlo'); g.b(-.1,f-.06,.7,.44,.05,.18,'i3zloc')
def balwan(g,x,y,co=0,r=20):              # bałwan z rogami; każdy z innym humorem
    g.obj(); snieg(g,x,y,.9)
    with g.at(x,y,0,r):
        dysk(g,0,0,0,1.7,.4,'i3sni'); dysk(g,0,0,.3,1.9,.7,'i3sni'); dysk(g,0,0,1.,1.3,.8,'i3snij'); dysk(g,0,0,1.76,1.05,.8,'i3snij'); dysk(g,0,0,1.6,1.16,.22,('i3czer','i3zof','i3cho')[co]); g.b(.3,-.6,1.1,.24,.1,.6,('i3czec','i3zof','i3choc')[co])
        [g.b(q*.36,0,2.5,.2,.2,.3,'i3czer') for q in(-1,1)]; [g.b(q*.42,0,2.76,.13,.13,.2,'i3czec') for q in(-1,1)]; [g.b(q*.2,-.54,2.2,.13,.06,.2,'tusz') for q in(-1,1)]; g.b(0,-.68,2.06,.14,.4,.14,'i3zlo'); g.b(0,-.54,1.9,.4 if co!=1 else .2,.05,.07 if co!=1 else .16,'tusz'); [g.b(0,-.66,z,.14,.06,.14,'tusz') for z in(1.14,1.4)]
        for q in(-1,1): g.b(q*.94,0,1.3+(.2 if q>0 else 0),.8,.09,.09,'i3drzc'); g.b(q*1.26,0,1.3+(.2 if q>0 else 0),.08,.08,.34,'i3drzc')
        if co==0: g.b(1.36,0,0,.12,.12,2.4,'i3drz'); [g.b(1.36+q*.2,0,2.3,.1,.1,.46,'i3met') for q in(-1,0,1)]; g.b(1.36,0,2.24,.54,.12,.12,'i3met') # widły
        elif co==1: dysk(g,0,0,2.56,.9,.14,'i3graj'); dysk(g,0,0,2.7,.6,.44,'i3gra') # kapelusz
        else: g.b(0,.0,2.5,.8,.8,.2,'i3choj'); g.b(0,0,2.68,.5,.5,.24,'i3cho'); g.b(0,0,2.9,.24,.24,.2,'i3snij')
def lampa(g,x,y):                         # latarnia z niebieskim płomykiem, pod daszkiem śnieg
    g.obj(); snieg(g,x,y,.5); g.b(x,y,0,.7,.7,.3,'i3gra'); g.b(x,y,.2,.22,.22,2.7,'i3gra'); g.b(x,y,1.1,.36,.36,.14,'i3zloc'); g.b(x,y,2.84,.76,.76,.14,'i3graj'); [g.b(x+a*.28,y+b*.28,2.94,.09,.09,.8,'i3gra') for a in(-1,1) for b in(-1,1)]; plomyk(g,x,y,2.98,1.1); g.b(x,y,3.7,.86,.86,.14,'i3graj'); czapa(g,x,y,3.84,.7,.7,.24); sople(g,x,y-.42,3.74,.7,4,.6); g.swiatlo(x,y,4.4,'i3zor')
def plot(g,x,y,r=0,l=4.):                 # drewniany płotek ze śniegiem
    g.obj()
    with g.at(x,y,0,r):
        n=int(l/.8)
        for i in range(n+1): X=-l/2+i*l/n; h=1.25+((i*7)%3)*.14; g.b(X,0,0,.3,.24,h,('i3drz','i3drzj')[i%2]); g.b(X,0,h,.36,.32,.14,'i3snij')
        [g.b(0,.1,z,l,.12,.18,'i3drzc') for z in(.36,.84)]; g.b(0,.06,1.,l*.96,.2,.1,'i3sni')
def banda(g,x,y,r=0,l=4.4):               # banda lodowiska: białe deski, czerwony pas, poręcz
    g.obj()
    with g.at(x,y,0,r):
        g.b(0,0,0,l,.3,1.1,'i3snij'); g.b(0,0,.0,l+.04,.36,.24,'i3zlo'); g.b(0,-.17,.62,l,.05,.18,'i3czer'); g.b(0,0,1.1,l+.1,.42,.16,'i3graj'); [g.b(q*l/2,0,0,.3,.44,1.34,'i3gra') for q in(-1,1)]; [czapa(g,q*l/2,0,1.34,.3,.4,.14) for q in(-1,1)]
        g.b(-.8,-.18,.3,.5,.05,.26,'i3czej'); g.b(.9,-.18,.3,.8,.05,.2,'i3lod') # reklama
def trybuna(g,x,y,r=0):                   # ławki dla publiczności i publiczność: pingwiny z kwiatami
    g.obj()
    with g.at(x,y,0,r):
        for i in range(3): g.b(0,i*1.1-.6,0,5.,1.1,.6+i*.7,('i3graj','i3gra')[i%2]); g.b(0,i*1.1-.94,.6+i*.7,5.1,.42,.12,'i3czer'); g.b(0,i*1.1-1.16,.1,4.8,.06,.4+i*.66,'i3glec')
        for i,(a,j) in enumerate(((-1.8,0),(-.5,0),(1.4,0),(-1.2,1),(.4,1),(1.9,1),(-1.9,2),(-.3,2),(1.1,2))):
            Y=j*1.1-.86; Z=.72+j*.7; g.b(a,Y,Z,.62,.54,.86,'i3gra'); g.b(a,Y-.26,Z+.06,.42,.08,.56,'i3snij'); g.b(a,Y,Z+.8,.54,.5,.42,'i3gra'); g.b(a,Y-.27,Z+.86,.2,.12,.12,'i3zlo'); [g.b(a+q*.14,Y-.27,Z+1.02,.09,.05,.12,'i3lodk') for q in(-1,1)]
            if i%3==0: g.b(a+.42,Y-.2,Z+.4,.08,.08,.5,'i3cho'); g.b(a+.42,Y-.2,Z+.86,.26,.26,.2,'i3czej')
            elif i%3==1: g.b(a,Y,Z+1.2,.5,.46,.14,'i3czer'); g.b(a,Y,Z+1.32,.2,.2,.16,'i3snij')
        [g.b(q*2.56,.5,0,.16,3.3,2.5,'i3drzc') for q in(-1,1)]; [g.b(q*2.56,.5,2.5,.24,3.4,.14,'i3sni') for q in(-1,1)]
def kurtyna(g,x,y,r=0):                   # scena baletowa: czerwone zasłony ze szronem, gwiazda i światełka
    g.obj()
    with g.at(x,y,0,r):
        g.b(0,0,0,6.4,2.4,.5,'i3drz'); g.b(0,-.1,.5,6.2,2.2,.08,'i3lodj'); [g.b(q*3.,0,.5,.7,1.,4.6,'i3gra') for q in(-1,1)]; [g.b(q*3.,0,.5+z,.84,1.14,.2,'i3zlo') for q in(-1,1) for z in(.2,4.)]; g.b(0,.4,.5,5.4,.2,4.4,'i3glec')
        [(g.b(q*(1.1+i*.36),-.1-(i%2)*.12,.5,.4,.5,4.2,('i3czer','i3czec')[i%2]),g.b(q*(1.1+i*.36),-.36-(i%2)*.12,.5,.36,.06,.3+((i*3)%4)*.12,'i3snij')) for q in(-1,1) for i in range(5)]
        g.b(0,0,5.,7.2,1.4,.7,'i3czer'); [g.b(-3.1+i*.62,-.76,4.6+(i%2)*.1,.56,.1,.5,('i3czer','i3czec')[i%2]) for i in range(11)]; g.b(0,0,5.7,7.4,1.5,.2,'i3zlo'); czapa(g,0,0,5.9,7.,1.3,.34); sople(g,0,-.8,5.1,6.4,12,1.)
        g.b(0,-.8,5.1,.9,.1,.3,'i3zlo','glow'); g.b(0,-.8,4.94,.4,.1,.7,'i3zlo','glow'); [g.b(-2.7+i*.9,-1.24,.36,.24,.12,.24,'i3zorj','glow') for i in range(7)]; [g.b(a,.2,z,.3,.1,.3,'i3lodk') for a,z in((-.4,3.),(.3,2.2),(.1,3.6))]; g.swiatlo(0,-2,5.,'i3zorj')
def reflektor(g,x,y,r=30,c='i3zofj'):     # reflektor na trójnogu
    g.obj(); snieg(g,x,y,.5)
    with g.at(x,y,0,r):
        [g.b(a,b,0,.14,.14,1.7,'i3gra') for a,b in((-.5,.3),(.5,.3),(0,-.4))]; g.b(0,0,1.6,.3,.3,.7,'i3graj'); g.b(0,0,2.2,1.2,1.1,1.1,'i3gra'); g.b(0,-.6,2.3,1.,.12,.9,c,'glow'); g.b(0,-.66,2.44,.6,.1,.6,'i3snij','glow'); [g.b(q*.66,-.3,2.3,.1,.9,.9,'i3met') for q in(-1,1)]; czapa(g,0,.1,3.3,1.1,.9,.18); g.swiatlo(0,-1.6,3.6,c)
def roza(g,x,y,k=1.):                     # lodowa róża w zaspie
    g.obj(.3); g.b(x,y,0,.7*k,.5*k,.14*k,'i3sni'); g.b(x,y,.1*k,.1*k,.1*k,.8*k,'i3choj'); g.b(x+.16*k,y,.4*k,.24*k,.1*k,.1*k,'i3choj'); g.b(x,y,.84*k,.46*k,.46*k,.26*k,'i3czej'); g.b(x,y,1.04*k,.32*k,.32*k,.2*k,'i3roz'); g.b(x,y,1.2*k,.14*k,.14*k,.1*k,'i3lodk')
def kwietnik(g,x,y,r=0):                  # skrzynka lodowych róż dla primadonny
    g.obj()
    with g.at(x,y,0,r):
        g.b(0,0,0,2.4,1.1,.7,'i3zlo'); g.b(0,-.02,.14,2.44,1.12,.2,'i3zloc'); g.b(0,0,.66,2.2,.9,.12,'i3snij')
        for i in range(7): a=-.9+i*.3; b=((i*5)%3-1)*.24; h=.6+((i*3)%4)*.16; g.b(a,b,.7,.09,.09,h,'i3choj'); g.b(a,b,.7+h,.36,.36,.24,('i3czej','i3roz','i3zof')[i%3]); g.b(a,b,.9+h,.2,.2,.14,'i3lodk')
def sanki(g,x,y,r=20,co=0):
    g.obj(); snieg(g,x,y,.7)
    with g.at(x,y,0,r):
        [(g.b(q*.5,0,.1,.12,2.6,.14,'i3met'),g.b(q*.5,-1.36,.16,.12,.14,.5,'i3met'),g.b(q*.5,-.7,.2,.1,.1,.4,'i3drzc'),g.b(q*.5,.7,.2,.1,.1,.4,'i3drzc')) for q in(-1,1)]; [g.b(a,0,.56,.24,2.3,.12,('i3czer','i3drzj')[i%2]) for i,a in enumerate((-.52,-.26,0,.26,.52))]; g.b(0,-1.5,.6,.9,.08,.08,'i3zlo')
        if co: g.b(0,.3,.68,.9,.9,.7,'i3zof'); g.b(0,.3,.66,.22,.94,.76,'i3zlo'); g.b(0,.3,.66,.94,.22,.76,'i3zlo'); g.b(0,.3,1.4,.4,.4,.2,'i3zlo')
        else: g.b(0,0,.66,.9,2.,.1,'i3snij')
def lyzwy(g,x,y): g.obj(.3); [(g.b(x+q*.34,y+q*.1,.16,.34,.8,.3,'i3snij'),g.b(x+q*.34,y+.2+q*.1,.4,.34,.4,.4,'i3snij'),g.b(x+q*.34,y+q*.1,0,.08,1.,.18,'i3met'),g.b(x+q*.34,y-.16+q*.1,.46,.2,.2,.08,'i3czej')) for q in(-1,1)]
def namiot(g,x,y,r=0,c=0):                # wędkarski namiot, w środku ciepła lampka i termos
    g.obj(); snieg(g,x,y,1.5); A,B=(('i3cho','i3choc'),('i3zof','i3graj'))[c]
    with g.at(x,y,0,r):
        n=6
        for i in range(n): w=3.4*(1-i/n*.86); g.b(0,0,i*.5,w,2.8,.52,A if i%2 else B); g.b(0,0,i*.5+.44,w+.06,2.86,.1,'i3sni')
        g.b(0,-1.42,0,1.3,.1,1.6,'i3gra'); g.b(0,-1.46,.06,1.,.1,1.3,'i3zlo','glow'); g.b(-.1,-1.52,.06,.3,.08,.7,'i3czer'); g.b(-.1,-1.54,.76,.2,.08,.14,'i3met'); g.b(.3,-1.52,.06,.36,.08,.4,'i3drz'); czapa(g,0,0,3.,.6,2.7,.3); g.b(0,-1.5,3.1,.1,.1,.9,'i3drzc'); g.b(.36,-1.5,3.6,.7,.06,.4,'i3czer'); g.swiatlo(0,-2.,3.8,'i3zlo')
def suszarnia(g,x,y,r=15):                # rybki na sznurku, sztywne jak deski
    g.obj(); snieg(g,x,y,.8)
    with g.at(x,y,0,r):
        [(g.b(q*1.6,0,0,.2,.2,2.5,'i3drz'),g.b(q*1.6,.4,0,.14,.14,1.6,'i3drzc'),czapa(g,q*1.6,0,2.5,.24,.24,.12)) for q in(-1,1)]; g.b(0,0,2.3,3.4,.12,.12,'i3drzc')
        for i in range(5): a=-1.2+i*.6; c=('i3met','i3zlo','i3lodc')[i%3]; g.b(a,0,1.2,.36,.14,.8,c); g.b(a,0,2.,.2,.12,.24,c); g.b(a,0,.98,.44,.12,.24,c); g.b(a+.08,-.08,1.76,.08,.05,.1,'tusz'); g.b(a,-.08,1.3,.2,.04,.4,'i3metj')
def wedka(g,x,y,r=0):                     # wędka nad przeręblem, spławik już przymarzł
    g.obj(.3); dysk(g,x+.9,y-.6,0,1.3,.1,'i3lodk'); dysk(g,x+.9,y-.6,.06,1.,.06,'i3wod'); g.b(x-.7,y+.3,0,.5,.5,.3,'i3sni')
    for i in range(6): g.b(x-.7+i*.24,y+.3-i*.13,.2+i*.3,.12,.12,.34,'i3drzj' if i%2 else 'i3drz')
    g.b(x+.8,y-.55,.2,.04,.04,1.7,'i3metj'); g.b(x+.8,y-.55,.1,.2,.2,.2,'i3czer')
def przerebel(g,x,y,k=1.):                # dziura w lodzie z piłą i kostkami wyciętego lodu
    g.obj(.3); dysk(g,x,y,0,2.3*k,.12,'i3lodk'); dysk(g,x,y,.08,1.8*k,.06,'i3wod'); dysk(g,x+.1,y,.1,1.2*k,.05,'i3wodc'); g.b(x+1.2*k,y+.5*k,0,.6*k,.6*k,.5*k,'i3lod'); g.b(x+1.2*k,y+.5*k,.46*k,.5*k,.5*k,.1,'i3lodk'); g.b(x-.3*k,y-.2*k,.13,.2,.12,.05,'i3wodj')
def lodka(g,x,y,r=30):                    # łódka wmarznięta w lód, na niej ktoś zostawił kalosze
    g.obj(); snieg(g,x,y,1.1)
    with g.at(x,y,0,r):
        g.b(0,0,0,1.6,3.2,.5,'i3drzc'); g.b(0,0,.4,1.9,3.5,.36,'i3drz'); g.b(0,-1.9,.3,1.,.6,.56,'i3drz'); g.b(0,0,.7,1.4,3.,.1,'i3drzc'); g.b(0,.6,.76,1.6,.4,.14,'i3drzj'); g.b(0,-.6,.76,1.6,.4,.14,'i3drzj'); [g.b(q*.95,0,.7,.12,3.4,.16,'i3czer') for q in(-1,1)]; [(g.b(q*.2,.6,.9,.24,.3,.4,'i3zlo'),g.b(q*.2,.46,.9,.24,.44,.16,'i3zlo')) for q in(-1,1)]; g.b(-.3,-1.2,.76,.8,.7,.2,'i3snij'); [g.b(a,b,0,.7,.6,.34,'i3lodj') for a,b in((-1.2,.9),(1.2,-.8),(1.1,1.2))]
def beczka(g,x,y,co=0):                   # beczka śledzi albo gorącej zupy
    g.obj(); dysk(g,x,y,0,1.3,.4,'i3drz'); dysk(g,x,y,.3,1.44,.7,'i3drz'); dysk(g,x,y,.9,1.3,.4,'i3drz'); [dysk(g,x,y,z,1.5,.14,'i3met') for z in(.24,1.)]; dysk(g,x,y,1.28,1.1,.06,('i3wod','i3zlo')[co])
    if co==0: [(g.b(x+a,y+b,1.2,.2,.14,.7,'i3met'),g.b(x+a,y+b,1.8,.36,.12,.2,'i3metj')) for a,b in((-.3,.1),(.1,-.2),(.34,.2))]
    else: [g.b(x+(i%2-.5)*.4,y,1.5+i*.4,.4-i*.06,.36,.3,'i3snij') for i in range(3)]; g.b(x+.4,y-.1,1.3,.1,.1,.7,'i3drzj')
def skrzynia(g,x,y,r=10,co=0):
    g.obj()
    with g.at(x,y,0,r):
        g.b(0,0,0,1.8,1.4,1.1,'i3drz'); [g.b(0,0,z,1.86,1.46,.12,'i3drzc') for z in(0,.5,1.)]
        if co==0: czapa(g,0,0,1.1,1.6,1.3,.26); g.b(-.2,-.74,.3,.7,.05,.5,'i3kos'); g.b(-.2,-.78,.5,.4,.04,.08,'i3czer')
        else: [g.b(-.5+i*.34,((i*3)%3-1)*.24,1.,.34,.34,.34,('i3lodj','i3lod','i3lodk')[i%3]) for i in range(4)]; g.b(.1,.1,1.3,.34,.34,.3,'i3lod')
def prezent(g,x,y,k=1.,c=0,r=15):         # paczka z kokardą; nie wiadomo, od kogo
    A,B=(('i3czer','i3zlo'),('i3cho','i3snij'),('i3zof','i3zorj'),('i3glej','i3czej'))[c]; g.obj()
    with g.at(x,y,0,r,k):
        g.b(0,0,0,1.3,1.2,1.,A); g.b(0,0,.8,1.42,1.32,.3,A); g.b(0,0,.02,.26,1.34,1.1,B); g.b(0,0,.02,1.44,.26,1.1,B); [g.b(q*.26,0,1.1,.4,.26,.26,B) for q in(-1,1)]; g.b(0,0,1.1,.2,.24,.2,A); g.b(.46,-.4,1.08,.5,.44,.08,'i3snij')
def stosik(g,x,y):                        # górka paczek
    prezent(g,x-.7,y+.3,1.1,0,10); prezent(g,x+.7,y+.2,.9,1,-20); prezent(g,x+.1,y-.8,.8,2,35)
    with g.at(x-.5,y+.3,1.2,30,.66): g.b(0,0,0,1.3,1.2,1.,'i3glej'); g.b(0,0,.02,.26,1.24,1.06,'i3czej'); g.b(0,0,.02,1.34,.26,1.06,'i3czej'); g.b(0,0,1.04,.5,.5,.24,'i3czej')
def worek(g,x,y,k=1.):                    # wór pełen paczek, łata na boku
    g.obj(); snieg(g,x,y,.9*k); dysk(g,x,y,0,2.1*k,.5*k,'i3czec'); dysk(g,x,y,.4*k,2.4*k,1.*k,'i3czer'); dysk(g,x,y,1.36*k,1.9*k,.5*k,'i3czer'); dysk(g,x,y,1.8*k,1.4*k,.24*k,'i3zlo'); dysk(g,x,y,2.*k,1.7*k,.3*k,'i3czej'); g.b(x-.4*k,y-1.2*k,.6*k,.6*k,.06,.5*k,'i3graj'); g.b(x-.2*k,y+.1*k,2.2*k,.6*k,.6*k,.5*k,'i3cho'); g.b(x-.2*k,y+.1*k,2.2*k,.16*k,.64*k,.54*k,'i3snij'); g.b(x+.4*k,y-.2*k,2.2*k,.5*k,.5*k,.36*k,'i3zof')
def laska(g,x,y,h=2.4):                   # cukrowa laska w paski zamiast słupka
    g.obj(); snieg(g,x,y,.5); n=int(h/.3)
    for i in range(n): g.b(x,y,i*.3,.32,.32,.31,('i3snij','i3czer')[i%2])
    for i,(a,z) in enumerate(((.1,0),(.34,.2),(.64,.22),(.88,.06),(.94,-.26))): g.b(x+a,y,n*.3+z,.34,.32,.34,('i3snij','i3czer')[(i+n)%2])
    g.b(x,y-.2,h*.55,.6,.12,.2,'i3cho'); g.b(x,y-.24,h*.5,.2,.1,.3,'i3zlo')
def chatka(g,x,y,c=0):                    # chatka z bali: dach pełen śniegu, sople, z okna widać ciepło
    g.obj(); snieg(g,x,y,2.); 
    with g.at(x,y,0,0):
        for i in range(6): g.b(0,0,.1+i*.42,4.,3.2,.4,('i3drz','i3drzc')[i%2]); [g.b(q*2.02,-1.5,.1+i*.42,.3,.4,.36,'i3drzj') for q in(-1,1)]
        n=6
        for i in range(n): w=4.9*(1-i/n*.86); g.b(0,0,2.6+i*.36,w,3.9,.38,'i3drzc' if i%2 else 'i3graj'); g.b(0,0,2.6+i*.36+.2,w*.98,3.94,.2,'i3sni' if i%2 else 'i3snij')
        sople(g,0,-1.98,2.7,4.4,9,1.1); g.b(-.9,-1.64,.1,1.1,.1,1.9,'i3gra'); g.b(-.9,-1.7,.2,.9,.08,1.6,('i3czer','i3cho')[c]); g.b(-.6,-1.76,.9,.12,.06,.12,'i3zlo'); g.b(1.,-1.64,1.,1.2,.1,1.,'i3gra'); g.b(1.,-1.7,1.1,1.,.08,.8,'i3zlo','glow'); g.b(1.,-1.75,1.1,.1,.06,.8,'i3gra'); g.b(1.,-1.75,1.46,1.,.06,.1,'i3gra'); g.b(1.,-1.76,.9,1.3,.24,.14,'i3snij')
        g.b(1.2,.5,3.4,.9,.9,2.,'i3ska'); czapa(g,1.2,.5,5.4,.9,.9,.24); [g.b(1.2+(i%2-.5)*.4,.5,5.7+i*.5,.5+i*.1,.5,.4,'i3snic') for i in range(3)]; g.swiatlo(1.,-2.6,4.,'i3zlo')
def iglo(g,x,y,k=1.):
    g.obj(); snieg(g,x,y,1.5*k)
    for i,(w,z) in enumerate(((3.6,0),(3.5,.5),(3.1,1.),(2.4,1.5),(1.4,1.9))): dysk(g,x,y,z*k,w*k,.52*k,('i3sni','i3snij')[i%2]); 
    for i in range(3): [g.b(x+a*k,y-(1.76-i*.2)*k,(.12+i*.5)*k,.05,.08,.4*k,'i3lodc') for a in((-.5,.6),(-.9,.2,.9),(-.4,.5))[i]]
    g.b(x-.1*k,y-1.8*k,0,1.5*k,.8*k,1.2*k,'i3snij'); g.b(x-.1*k,y-2.22*k,0,1.*k,.06,.9*k,'i3gra'); g.b(x-.1*k,y-2.26*k,.1*k,.5*k,.06,.4*k,'i3zor','glow'); g.swiatlo(x,y-2.6*k,3.,'i3zor')
def tablica(g,x,y,co=0):                  # znak na słupku
    g.obj(); snieg(g,x,y,.5)
    with g.at(x,y,0,18):
        g.b(0,0,0,.2,.2,2.,'i3drzc'); g.b(0,-.1,1.4,2.1,.16,1.4,'i3drz'); g.b(0,-.2,1.5,1.9,.1,1.2,('i3zlo','i3kos','i3lodj','i3czej')[co]); f=-.28; czapa(g,0,-.1,2.8,2.1,.2,.2)
        if co==0: # cienki lód: kotek w dziurze
            g.b(0,f,1.72,1.4,.05,.1,'tusz'); g.b(0,f,1.82,.6,.05,.34,'tusz'); [g.b(q*.2,f,2.14,.16,.05,.14,'tusz') for q in(-1,1)]; [g.b(q*.5,f,2.2,.1,.05,.26,'i3czer') for q in(-1,1)]
        elif co==1: # tylko ryby na pokaz
            g.b(0,f,1.9,.9,.05,.4,'i3glej'); g.b(-.56,f,1.84,.24,.05,.5,'i3glej'); g.b(.28,f-.03,2.1,.12,.05,.12,'tusz')
        elif co==2: # śnieżynka
            g.b(0,f,2.04,1.1,.05,.12,'i3gle'); g.b(0,f,1.6,.12,.05,1.,'i3gle'); [g.b(a,f,b,.2,.05,.2,'i3gle') for a,b in((-.3,1.8),(.3,1.8),(-.3,2.24),(.3,2.24))]
        else: # lista: grzeczni, niegrzeczni
            [g.b(-.1,f,1.66+i*.24,1.2,.05,.08,'i3gra') for i in range(4)]; [g.b(.7,f,1.64+i*.24,.14,.05,.14,('i3cho','i3czer')[i%2]) for i in range(4)]
def lodowka(g,x,y):                       # lodówka na samym dnie piekła; ktoś zostawił otwartą
    g.obj(); snieg(g,x,y,.9); g.b(x,y,0,1.7,1.4,3.,'i3snij'); g.b(x,y-.02,1.9,1.74,1.44,.08,'i3met'); g.b(x,y-.72,.2,1.4,.08,1.6,'i3gle'); g.b(x,y-.76,.3,1.2,.06,1.4,'i3lodk','glow'); [g.b(x,y-.8,z,1.2,.08,.07,'i3met') for z in(.8,1.3)]; g.b(x-.3,y-.84,.86,.3,.1,.3,'i3czer'); g.b(x+.2,y-.84,1.36,.4,.1,.2,'i3zlo'); g.b(x+1.,y-1.2,.14,.14,1.,1.7,'i3snij'); g.b(x+.4,y-.74,2.1,.12,.12,.6,'i3met'); g.b(x-.4,y-.74,2.4,.4,.06,.34,'i3zof'); czapa(g,x,y,3.,1.6,1.3,.24); g.swiatlo(x,y-1.4,3.4,'i3lodk')
def kominek(g,x,y):                       # tron trzeciego poziomu: ogromny lodowy kominek z rogami, w nim niebieski ogień, na gzymsie skarpety
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,.6,0,11.6,4.4,.6,'i3skac'); g.b(0,.5,.5,11.2,4.2,.3,'i3sni'); g.b(0,1.2,.6,9.,2.8,6.4,'i3ska')
        for i in range(8): [g.b(-3.8+j*1.5+(i%2)*.4,-.24,.8+i*.76,1.3,.1,.62,('i3skaj','i3ska','i3zie')[(i*3+j)%3]) for j in range(6)]
        [g.b(q*4.,.3,.6,1.7,2.6,5.,'i3lodc') for q in(-1,1)]; [g.b(q*4.,-1.04,.8+i*1.6,1.3,.12,1.2,'i3lod') for q in(-1,1) for i in range(3)]; [g.b(q*4.3,-1.12,1.+i*1.6,.2,.06,.8,'i3lodk') for q in(-1,1) for i in range(3)]
        g.b(0,-.4,.6,5.6,.3,3.6,'i3gra'); g.b(0,-.6,.6,5.,.2,3.2,'i3glec'); [(g.b(a,-.9,.7,1.,.5,h*.4,'i3lodc','glow'),g.b(a,-1.,.8,.7,.4,h*.7,'i3zor','glow'),g.b(a,-1.1,.9,.36,.3,h,'i3zorj','glow')) for a,h in((-1.6,1.6),(-.6,2.4),(.5,2.8),(1.5,1.8))]; [g.b(a,-1.3,.6,1.8,.5,.4,'i3drzc') for a in(-1.2,1.)]
        g.b(0,.1,5.4,10.4,3.2,.8,'i3drz'); g.b(0,-1.56,5.5,10.,.1,.5,'i3drzj'); czapa(g,0,.1,6.2,10.4,3.2,.5); sople(g,0,-1.6,5.5,9.8,18,1.5)
        for i,c in enumerate(('i3czer','i3cho','i3zof','i3glej')): a=-3.+i*2.; g.b(a,-1.76,4.1,.5,.2,1.4,c); g.b(a+.26,-1.8,4.,.9,.24,.44,c); g.b(a,-1.78,5.2,.66,.26,.36,'i3snij')
        g.b(0,1.,6.6,5.,2.2,2.2,'i3ska'); g.b(0,-.14,7.,2.8,.1,1.4,'i3skaj'); [ (g.b(q*.7,-.22,7.5,.8,.1,.6,'i3zlo','glow'),g.b(q*.6,-.28,7.5,.24,.06,.5,'tusz')) for q in(-1,1)]; g.b(0,-.24,7.1,.4,.1,.24,'i3roz'); czapa(g,0,1.,8.8,5.,2.2,.5)
        for q in(-1,1):
            for i in range(6): g.b(q*(2.6+.5*i-.06*i*i),.9,7.4+i*.42+i*i*.05,1.3-i*.16,1.1-i*.13,.62,('i3kos','i3drzj')[i%2]) # rogi
        dysk(g,4.4,-.6,6.6,1.,.4,'i3zlo'); g.b(4.4,-.6,7.,.3,.3,.8,'i3snij'); plomyk(g,4.4,-.6,7.8,1.4); g.b(-4.2,-.6,6.6,.9,.7,1.,'i3czer'); g.b(-4.2,-.6,6.62,.2,.74,1.04,'i3zlo')
    g.swiatlo(x+1.6,y-1.6,8.,'i3zor')

# ---------- na wodzie, drobne ----------
def kra(g,x,y,k=1.,r=0):
    g.obj(.3)
    with g.at(x,y,0,r,k): g.b(0,0,0,2.2,1.4,.2,'i3lodj'); g.b(.1,.1,0,1.5,2.,.19,'i3lodj'); g.b(0,0,.18,1.6,1.2,.08,'i3snij'); g.b(.3,-.2,.24,.5,.4,.1,'i3sni')
def krak(g,x,y):                          # kra z pingwinem, który czeka na przystanek
    kra(g,x,y,1.1,30); g.b(x,y,.26,.6,.54,.9,'i3gra'); g.b(x,y-.26,.3,.42,.08,.6,'i3snij'); g.b(x,y,1.1,.54,.5,.42,'i3gra'); g.b(x,y-.28,1.18,.2,.14,.12,'i3zlo'); [g.b(x+q*.14,y-.27,1.34,.09,.05,.1,'i3lodk') for q in(-1,1)]; [g.b(x+q*.38,y,.4,.14,.36,.6,'i3graj') for q in(-1,1)]; g.b(x+.6,y+.1,.26,.36,.3,.36,'i3drz')
def babel(g,x,y,k=1.): g.obj(.3); [g.b(x+cos(i*2.1)*.5*k,y+sin(i*2.1)*.4*k,0,(.4-i*.07)*k,(.4-i*.07)*k,.16*k,'i3lodk' if i%2 else 'i3wodj') for i in range(4)]
def wyspa(g,x,y):                         # góra lodowa z chorągiewką: ktoś tu był pierwszy
    g.obj(); dysk(g,x,y,-.3,5.,.7,'i3lodc'); dysk(g,x,y,.4,4.4,.3,'i3lodj'); g.b(x-.5,y+.3,.6,2.6,2.2,1.6,'i3lod'); g.b(x-.4,y-.82,.8,.6,.06,1.2,'i3lodk'); g.b(x+1.,y-.3,.6,1.6,1.5,1.,'i3lodc'); g.b(x-.7,y+.4,2.2,1.7,1.5,1.5,'i3lodj'); g.b(x-.8,y+.5,3.7,.9,.8,1.,'i3lod'); czapa(g,x-.8,y+.5,4.6,.9,.8,.3); czapa(g,x+1.,y-.3,1.6,1.5,1.4,.2); g.b(x-.8,y+.5,4.8,.1,.1,1.5,'i3drzc'); g.b(x-.3,y+.5,5.8,.9,.06,.5,'i3czer'); sople(g,x-.6,y-.84,2.2,1.8,5,1.2)
def brzegs(g,x,y,k=1.): g.obj(.3); g.b(x,y,0,1.1*k,.8*k,.22*k,'i3sni'); g.b(x+.3*k,y+.2*k,.16*k,.6*k,.5*k,.16*k,'i3snij'); g.b(x-.5*k,y-.3*k,0,.4*k,.3*k,.14*k,'i3lodj')
def lodnapatyku(g,x,y,h=1.4,c=0):         # pole lodów na patyku, dojrzałe do zbioru
    g.obj(.3); A,B=(('i3czej','i3roz'),('i3zor','i3zorj'),('i3zof','i3zofj'),('i3zlo','i3kos'))[c]; g.b(x,y,0,.42,.36,.12,'i3sni'); g.b(x,y,0,.14,.1,h*.44,'i3kos'); g.b(x,y,h*.38,.5,.26,h*.5,A); g.b(x,y,h*.86,.38,.24,h*.12,A); g.b(x-.12,y-.14,h*.46,.1,.04,h*.34,B); g.b(x+.27,y,h*.5,.04,.12,h*.26,B)
def jodelka(g,x,y,h=2.): g.obj(.3); jod=2; g.b(x,y,0,.24,.24,h*.3,'i3drzc'); [ (g.b(x,y,h*(.2+i*.24),1.3*(1-i*.26),1.3*(1-i*.26),h*.2,('i3cho','i3choc')[i%2]),g.b(x,y,h*(.38+i*.24),1.1*(1-i*.26),1.1*(1-i*.26),.1,'i3snij')) for i in range(3)]; g.b(x,y,h*.9,.24,.24,h*.14,'i3snij')
def okruch(g,x,y,k=0): g.obj(.3); [g.b(x+((i*37+k*13)%11-5)*.13,y+((i*53+k*7)%11-5)*.12,0,.28-.04*(i%3),.22,.14+.1*(i%2),('i3lodj','i3lod','i3lodk','i3snij')[(i+k)%4]) for i in range(4)]
def platki(g,x,y,k=0): g.obj(.3); [g.b(x+((i*31+k*17)%13-6)*.15,y+((i*47+k*5)%13-6)*.14,0,.16,.16,.05,('i3snij','i3lodk')[i%2]) for i in range(6)]
def trawka(g,x,y,k=1.): g.obj(.3); [g.b(x+((i*31)%9-4)*.1*k,y+((i*47)%9-4)*.09*k,0,.08,.08,(.24+(i*23)%5*.12)*k,'i3lodj' if i%2 else 'i3choj') for i in range(5)]; g.b(x,y,0,.5*k,.3*k,.08,'i3sni')
def smuga(g,x,y,r=0): # ślad łyżwy: dwie cienkie rysy
    g.obj(.3)
    with g.at(x,y,0,r): g.b(0,0,0,.08,2.2,.03,'i3lodk'); g.b(.24,.2,0,.06,1.6,.03,'i3lodk')
def gwiazdka(g,x,y): g.obj(.3); g.b(x,y,.02,.5,.1,.06,'i3zorj','glow'); g.b(x,y,.02,.1,.5,.06,'i3zorj','glow'); g.b(x+.5,y+.3,.02,.12,.12,.06,'i3zofj','glow')
def rekaw(g,x,y,c=0): g.obj(.3); g.b(x,y,0,.5,.7,.16,('i3czer','i3zof','i3cho')[c]); g.b(x-.3,y-.1,0,.2,.26,.14,('i3czer','i3zof','i3cho')[c]); g.b(x,y+.36,.0,.56,.2,.2,'i3snij') # zgubiona rękawiczka
def wejscie(g,x,y):                       # brama: dwa lodowe rogi, między nimi soplowa girlanda i wielka śnieżynka
    g.obj(); y+=1.8
    for q in(-1,1):
        X=x+q*4.3; g.b(X,y,0,2.,1.9,.6,'i3ska'); czapa(g,X,y,.6,1.9,1.8,.2)
        for i in range(8): w=1.6-i*.15; g.b(X-q*(.02*i*i),y,.7+i*.76,w,w,.8,('i3lod','i3lodc')[i%2]); g.b(X-q*(.02*i*i)-w*.24,y-w*.5-.02,.8+i*.76,w*.2,.05,.5,'i3lodk')
        plomyk(g,X,y-1.3,.9,1.6); g.swiatlo(X,y-1.6,4.2,'i3zor')
    g.b(x,y,5.9,7.,.5,.4,'i3drz'); czapa(g,x,y,6.3,7.,.5,.3); sople(g,x,y-.2,5.96,6.6,14,1.5); g.b(x,y-.4,5.5,1.6,.12,.24,'i3lodk'); g.b(x,y-.4,4.86,.24,.12,1.5,'i3lodk'); [g.b(x+a,y-.42,b,.36,.1,.36,'i3lodj') for a,b in((-.5,5.1),(.5,5.1),(-.5,5.8),(.5,5.8))]
ZIE=('i3sni i3snic i3zie i3ziec i3ziej i3lod i3lodc i3lodj i3gle i3glec i3glej i3ska i3skaj i3snij','i3lod i3lodc i3lodj i3gle i3glec i3glej','i3lodc','i3zie',['swiatlo','i3zor','i3zorj','i3zof','i3zlo'],'i3wod i3wodc i3wodj')
BIOM=dict(wejscie=wejscie)
def atlas(rz):
    rz('drzewo',*wys(iglica,5.,7.),lambda g,x,y:iglica(g,x,y,6.,1),*wys(skala,4.4,6.),lambda g,x,y:jodla(g,x,y,5.4,1.1),lambda g,x,y:jodla(g,x,y,7.,1.3),lambda g,x,y:zorza(g,x,y,6.6,0),lambda g,x,y:zorza(g,x,y,7.6,1),wodospad)
    rz('niski',*wys(zaspa,.9,1.2),*wys(glaz,.9,1.2),lambda g,x,y:bryla(g,x,y,.9,10),lambda g,x,y:bryla(g,x,y,.8,50),lambda g,x,y:jodla(g,x,y,2.4,.6),*wys(sopel,.9))
    rz('glaz',*wys(glaz,1.,1.4)); rz('zaspa',*wys(zaspa,1.,1.4)); rz('bryla',lambda g,x,y:bryla(g,x,y,1.,15),lambda g,x,y:bryla(g,x,y,1.2,60)); rz('sopel',*wys(sopel,1.,1.35)); rz('jodla',lambda g,x,y:jodla(g,x,y,3.4,.8),lambda g,x,y:jodla(g,x,y,4.4,1.))
    rz('zamro',*[lambda g,x,y,c=c:zamro(g,x,y,c,(12,50,-10,20,8,40)[c]) for c in range(6)]); rz('balwan',*[lambda g,x,y,c=c:balwan(g,x,y,c,(20,40,0)[c]) for c in range(3)]); rz('lampa',lampa)
    rz('plotX',lambda g,x,y:plot(g,x,y,0)); rz('plotY',lambda g,x,y:plot(g,x,y,90)); rz('bandaX',lambda g,x,y:banda(g,x,y,0)); rz('bandaY',lambda g,x,y:banda(g,x,y,90)); rz('trybuna',lambda g,x,y:trybuna(g,x,y,0)); rz('kurtyna',lambda g,x,y:kurtyna(g,x,y,0)); rz('reflektor',lambda g,x,y:reflektor(g,x,y,30),lambda g,x,y:reflektor(g,x,y,60,'i3zorj'))
    rz('kwietnik',lambda g,x,y:kwietnik(g,x,y,0),lambda g,x,y:kwietnik(g,x,y,80)); rz('sanki',lambda g,x,y:sanki(g,x,y,20,0),lambda g,x,y:sanki(g,x,y,60,1)); rz('namiot',lambda g,x,y:namiot(g,x,y,0,0),lambda g,x,y:namiot(g,x,y,20,1)); rz('suszarnia',lambda g,x,y:suszarnia(g,x,y,15)); rz('lodka',lambda g,x,y:lodka(g,x,y,30)); rz('beczka',lambda g,x,y:beczka(g,x,y,0),lambda g,x,y:beczka(g,x,y,1)); rz('skrzynia',lambda g,x,y:skrzynia(g,x,y,10,0),lambda g,x,y:skrzynia(g,x,y,50,1))
    rz('prezent',*[lambda g,x,y,c=c:prezent(g,x,y,(1.,1.24,.92,1.1)[c],c,(15,50,-10,30)[c]) for c in range(4)]); rz('stosik',stosik); rz('worek',*wys(worek,1.,1.25)); rz('laska',*wys(laska,2.1,2.7)); rz('chatka',lambda g,x,y:chatka(g,x,y,0),lambda g,x,y:chatka(g,x,y,1)); rz('iglo',iglo); rz('tablica',*[lambda g,x,y,c=c:tablica(g,x,y,c) for c in range(4)]); rz('lodowka',lodowka); rz('tron',kominek)
    rz('kra',lambda g,x,y:kra(g,x,y,1.,10),lambda g,x,y:kra(g,x,y,.7,70),dz=.45); rz('krak',krak,dz=.45); rz('babel',*wys(babel,.9),dz=.45); rz('wyspa',wyspa,dz=.45); rz('brzegs',*wys(brzegs,1.,1.3)); rz('przerebel',*wys(przerebel,1.)); rz('wedka',wedka)
    rz('zboze',*[lambda g,x,y,h=h,c=c:lodnapatyku(g,x,y,h,c) for h,c in((1.3,0),(1.6,1),(1.2,2),(1.5,3))]); rz('kuku',*wys(jodelka,1.8,2.3))
    rz('okruch',*[lambda g,x,y,k=k:okruch(g,x,y,k) for k in range(3)]); rz('platki',*[lambda g,x,y,k=k:platki(g,x,y,k) for k in range(2)]); rz('trawka',*wys(trawka,1.,1.3)); rz('roza',*wys(roza,1.,1.2)); rz('lyzwy',lyzwy); rz('smuga',*[lambda g,x,y,r=r:smuga(g,x,y,r) for r in(0,40,75,120)]); rz('gwiazdka',gwiazdka); rz('rekaw',lambda g,x,y:rekaw(g,x,y,0),lambda g,x,y:rekaw(g,x,y,1))
