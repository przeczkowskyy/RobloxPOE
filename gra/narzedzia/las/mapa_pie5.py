# Piekło 5: OSTATNIA BRAMA (THE LAST GATE). Twierdza nad przepaścią przy portalu do kociego świata: wielkie kocie posągi, łańcuchy z kłódkami, pęknięcia, przez które widać niebo i trawę, a dookoła zabawki pewnego psa o trzech głowach.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
sin,cos,pi=math.sin,math.cos,math.pi
from mapa_pie4 import dysk,tarcza,wianek
def ogien(g,x,y,z,k=1.):
    dysk(g,x,y,z,1.*k,.34*k,'i0law','glow'); dysk(g,x-.06*k,y+.04*k,z+.3*k,.74*k,.4*k,'i0lawj','glow'); g.b(x+.1*k,y,z+.62*k,.4*k,.4*k,.44*k,'i0iskr','glow'); g.b(x-.16*k,y+.1*k,z+.9*k,.22*k,.22*k,.34*k,'i0iskr','glow'); g.b(x+.34*k,y-.1*k,z+.44*k,.24*k,.24*k,.4*k,'i0lawj','glow')
def uszy(g,x,y,z,k,c,cw='i5roz',roz=.32):
    for q in(-1,1): g.b(x+q*roz*k,y,z,.4*k,.34*k,.3*k,c); g.b(x+q*(roz+.03)*k,y,z+.28*k,.24*k,.24*k,.28*k,c); g.b(x+q*roz*k,y-.18*k,z+.04*k,.2*k,.05,.26*k,cw)
def glowa(g,x,y,z,k,c,cj,cc,oko='i5fioj'):      # głowa posągu przodem do -y, k = szerokość
    g.b(x,y,z,.96*k,.84*k,.76*k,c); g.b(x,y,z+.12*k,1.08*k,.74*k,.5*k,c); g.b(x,y-.44*k,z+.06*k,.5*k,.12*k,.26*k,cj); g.b(x,y-.51*k,z+.24*k,.16*k,.06*k,.1*k,cc); uszy(g,x,y+.02*k,z+.74*k,k,c,cc)
    for q in(-1,1): g.b(x+q*.27*k,y-.44*k,z+.34*k,.26*k,.06*k,.16*k,oko,'glow'); g.b(x+q*.27*k,y-.45*k,z+.5*k,.32*k,.08*k,.07*k,cc); [g.b(x+q*.5*k,y-.4*k,z+(.1+i*.1)*k,.3*k,.05,.05,cc) for i in(0,1)]
def ogniwo(g,x,y,z,k=1.,c='i5lan',cj='i5lanj'): g.b(x,y,z,.9*k,.24*k,.2*k,c); g.b(x,y,z+.44*k,.9*k,.24*k,.2*k,cj); [g.b(x+q*.4*k,y,z+.08*k,.2*k,.24*k,.46*k,c) for q in(-1,1)]

# ---------- to, z czego są ściany ----------
def wieza(g,x,y,h=7.,k=0):                    # baszta z kocimi uszami i oknem
    g.obj(); r=1.5+h*.05; s=h*.66; dysk(g,x,y,0,r*2.4,.4,'i5murc'); n=int(s/.8)
    for i in range(n): dysk(g,x+((i*3)%2)*.05,y,.4+i*s/n,r*(1.9 if i%2 else 1.98),s/n+.02,'i5mur' if (i+k)%3 else 'i5murc')
    z=.4+s; dysk(g,x,y,z,r*2.3,.5,'i5murj'); wianek(g,x,y,z+.5,r*1.08,.5,('i5mur','i5murj'),8,.4)
    with g.at(x,y,0,45):
        for q in(-1,1): g.b(q*r*.62,0,z+.5,r*.7,r*.6,h*.1,'i5fio'); g.b(q*r*.66,0,z+.5+h*.1,r*.42,r*.4,h*.1,'i5fio'); g.b(q*r*.62,-r*.32,z+.6,r*.36,.08,h*.12,'i5roz')
        g.b(0,-r*.96,s*.5,.7,.16,1.2,'i5murc'); g.b(0,-r*1.,s*.5+.1,.5,.14,.9,'i5slo','glow'); g.b(0,-r*1.03,s*.5+.1,.08,.14,.9,'i5murc'); g.b(0,-r*1.0,.2,1.,.2,1.6,'i5otch') if k else None
    if h>8: g.b(x,y,z+.5,.12,.12,2.6,'i5zloc'); g.b(x+.5,y,z+2.3,1.,.08,.7,'i0law')
def iglica(g,x,y,h=6.,c=('i5fio','i5fioj','i5fioc')): # odłam przepaści: kryształowa iglica
    g.obj(); dysk(g,x,y,0,2.2,.4,'i5ziec')
    for a,b,q,w in((0,0,1.,1.),(.8,.3,.55,.62),(-.7,.4,.66,.6),(.1,-.75,.42,.56),(-.5,-.5,.28,.4)):
        H=h*q
        for i in range(5): t=i/5; g.b(x+a+t*a*.22,y+b+t*.1,.2+H*t,w*(1.15-t*.95),w*(1.15-t*.95),H/5+.02,c[1] if i in(3,4) else c[0] if (i+int(q*10))%2 else c[2],'glow' if i==4 else 'plain')
def kolumna(g,x,y,h=6.,zl=0):
    g.obj(); dysk(g,x,y,0,2.1,.5,'i5plac'); dysk(g,x,y,.5,1.7,.3,'i5zlo'); n=int((h-1.4)/.7)
    for i in range(n): dysk(g,x,y,.8+i*.7,1.24 if i%2 else 1.3,.72,'i5pla' if i%2 else 'i5plac')
    z=.8+n*.7
    if zl: g.b(x+.2,y,z,.8,.9,.4,'i5pla'); g.b(x-.3,y+.2,z,.5,.5,.7,'i5plac'); g.b(x+1.5,y-.8,0,.9,.8,.5,'i5pla'); g.b(x+1.2,y+.9,0,.6,.6,.4,'i5plac')
    else: dysk(g,x,y,z,1.9,.34,'i5zlo'); g.b(x,y,z+.34,2.1,2.1,.4,'i5pla'); ogien(g,x,y,z+.7,.9); g.swiatlo(x,y,4.,'i0lawj')
def drapak(g,x,y,h=7.):                       # słup do ostrzenia pazurów: sznur, półki i wisząca mysz
    g.obj(); g.b(x,y,0,2.6,2.6,.5,'i5fut'); n=int((h-.6)/.42)
    for i in range(n): dysk(g,x,y,.5+i*.42,.9,.44,'i5psib' if i%2 else 'i0rog')
    for z,a in((h*.4,1),(h*.68,-1)): g.b(x+a*.7,y-a*.2,z,2.,1.7,.34,'i5fut'); g.b(x+a*.7,y-a*.2,z+.34,1.7,1.4,.12,'i5futj')
    g.b(x,y,h-.1,2.1,2.1,.4,'i5fut'); g.b(x,y,h+.3,1.8,1.8,.2,'i5futj'); g.b(x+1.4,y-.6,h*.4-1.4,.05,.05,1.4,'papier'); g.b(x+1.4,y-.6,h*.4-1.8,.5,.4,.4,'i5murj'); [g.b(x+1.4+q*.2,y-.6,h*.4-1.5,.18,.1,.2,'i5roz') for q in(-1,1)]
def posag(g,x,y,k=1.,zl=0):                    # wielki siedzący kot; zl = z utrąconym uchem i mchem z tamtej strony
    g.obj(); c,cj,cc='i5mur','i5murj','i5murc'
    with g.at(x,y,0,45,k):
        g.b(0,0,0,4.2,4.4,.7,'i5plac'); g.b(0,0,.7,3.7,3.9,.4,'i5pla'); g.b(0,-2.24,.16,1.6,.08,.36,'i5zlo')
        g.b(0,.7,1.1,2.9,2.4,1.5,c); g.b(0,.5,2.4,2.4,2.,1.3,c); g.b(0,.1,3.3,2.,1.6,.9,c); g.b(0,-.6,1.3,1.3,.5,2.4,cj); g.b(0,-.3,3.9,1.9,1.5,.34,'i5zlo'); g.b(0,-1.05,3.6,.6,.3,.6,'i5zlo')
        for q in(-1,1): g.b(q*.66,-.86,1.1,.72,.8,2.5,c); g.b(q*.66,-1.2,1.1,.86,1.1,.5,cj); g.b(q*1.3,.5,1.1,.7,1.9,1.,cc)
        glowa(g,0,-.26,4.2,2.2,c,cj,cc,'i5slo' if zl else 'i0lawj'); g.b(1.7,1.4,1.1,.6,.6,.9,cc); g.b(1.9,.6,1.1,.6,1.8,.5,cc)
        if zl: g.b(-.7,-.2,5.86,1.,.9,.9,None) if False else None; [g.b(a,b,z,w,w,.2,'i5tra') for a,b,z,w in((.6,-.4,5.86,.8),(-1.2,.8,2.58,.8),(1.,-1.2,1.58,.6),(-.3,.5,6.,.5))]; g.b(.6,-.4,6.06,.2,.2,.2,'i5roz')
def gruz(g,x,y,k=1.,c='i5mur',d=0):
    g.obj(); g.b(x,y,0,1.6*k,1.4*k,.8*k,c); g.b(x-.1*k,y+.1*k,.8*k,1.1*k,.9*k,.6*k,'i5murj' if c=='i5mur' else 'i5mur'); g.b(x+.9*k,y-.3*k,0,.8*k,.9*k,.5*k,'i5murc'); g.b(x-.8*k,y-.6*k,0,.7*k,.6*k,.4*k,c); g.b(x-.6*k,y+.8*k,0,.8*k,.7*k,.6*k,'i5murc')
    if d==1: g.b(x+.1*k,y,1.4*k,.5*k,.5*k,.16*k,'i5tra'); g.b(x+.9*k,y-.3*k,.5*k,.6*k,.6*k,.14*k,'i5tra')
    elif d==2: g.b(x,y-.72*k,.2*k,.5*k,.06,.4*k,'i0lawj','glow')
def krysztal(g,x,y,k=1.,c=('i5fio','i5fioj')):
    g.obj()
    for a,b,h,w in((0,0,1.7,.6),(.55,.1,1.1,.46),(-.5,.2,1.3,.44),(.1,-.5,.8,.44)): g.b(x+a*k,y+b*k,0,w*k,w*k,h*k*.7,c[0]); g.b(x+a*1.1*k,y+b*k,h*k*.7,w*k*.7,w*k*.7,h*k*.36,c[1],'glow')

# ---------- wielkie rzeczy ----------
def portal(g,x,y):                             # tron areny: brama do kociego świata, dwa posągi na straży; samo światło w środku rysuje Pie5.luau
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,.4,0,15.,5.,.6,'i5murc'); g.b(0,.3,.6,13.4,4.4,.4,'i5plac'); [g.b(0,-2.3-i*.5,0,5.,.6,.8-i*.3,'i5pla' if i%2 else 'i5plac') for i in range(2)]
        g.b(0,1.4,1.,7.4,.8,8.6,'i5otch')
        for q in(-1,1):
            for i in range(9): g.b(q*4.1,.9,1.+i*.92,1.5 if i%2 else 1.36,1.7 if i%2 else 1.56,.94,'i5mur' if i%2 else 'i5murj')
            g.b(q*4.1,.9,9.2,1.9,2.,.5,'i5zlo'); [g.b(q*4.1,.02,2.2+i*2.4,.7,.1,.7,'i5zlo') for i in range(3)]; [g.b(q*4.1,-.04,2.34+i*2.4,.4,.1,.4,('i0law','i5sli','i5fioj')[i],'glow') for i in range(3)]
        for i in range(-4,5): z=8.7+2.2*(1-(i/4.8)**2); g.b(i*.94,.9,z,1.,1.5,1.3,'i5mur' if i%2 else 'i5murj')
        g.b(0,.5,11.,2.8,1.6,1.9,'i5zlo'); g.b(0,.5,11.2,3.2,1.3,1.4,'i5zlo'); uszy(g,0,.5,12.8,2.9,'i5zlo','i5zloc'); [g.b(q*.7,-.36,11.9,.6,.1,.5,'i5nie','glow') for q in(-1,1)]; g.b(0,-.36,11.36,.6,.1,.3,'i5zloc')
        for q in(-1,1):                       # strażnicy
            X=q*6.4; g.b(X,0,1.,2.5,2.8,.6,'i5pla'); g.b(X,.5,1.6,2.,1.7,1.9,'i5mur'); g.b(X,.2,3.4,1.6,1.3,.7,'i5mur'); [g.b(X+s*.46,-.6,1.6,.56,.6,2.1,'i5murj') for s in(-1,1)]; g.b(X,0,4.,1.5,1.2,.26,'i5zlo'); glowa(g,X,-.1,4.2,1.7,'i5mur','i5murj','i5murc','i5slo')
            ogien(g,q*2.9,-1.5,1.7,.8); dysk(g,q*2.9,-1.5,1.,.9,.7,'i5zloc')
        for a,b,w in((-2.6,-1.3,.8),(3.2,-1.9,.7),(-4.9,-1.6,.8),(.4,-1.7,.5)): g.b(a,b,1.,w,w,.16,'i5tra'); g.b(a+.1,b,1.16,.14,.14,.3,'i5slo')
    g.swiatlo(x+2,y-2,8.,'i5nie')
def pekn(g,x,y,k=0):                          # pęknięcie w powietrzu: po drugiej stronie dzień, chmury i trawa
    g.obj(); H=(4.6,3.6,5.4)[k]
    with g.at(x,y,0,45):
        n=9; W=(1.7,2.2,1.4)[k]
        for i in range(n):
            t=(i+.5)/n; w=W*(1-abs(2*t-1)**1.6)+.3; X=sin(i*2.1+k*2)*.32; z=.5+H*i/n; h=H/n+.02
            g.b(X,.1,z-.05,w+.5,.2,h+.1,'i5fioj','glow'); c='i5tra' if t<.24 else 'i5trac' if t<.32 else 'i5niej' if t<.46 else 'i5nie'; g.b(X,-.04,z,w,.16,h,c,'glow')
            if .5<t<.64: g.b(X+.2,-.14,z+.1,w*.5,.06,h*.6,'i5chm','glow')
            if i==n-2: g.b(X,-.14,z,.34,.06,.34,'i5slo','glow')
        for a,z,w in((-1.5,1.6,.3),(1.6,2.6,.36),(1.2,.9,.24),(-1.3,H*.8,.26)): g.b(a,.1,z,w,.2,w,'i5mur'); g.b(a,-.02,z+.04,w*.5,.06,w*.5,'i5murj')
        dysk(g,0,-.2,0,2.6,.2,'i5tra'); g.b(-.7,-.8,.2,.14,.14,.4,'i5trac'); g.b(-.7,-.8,.56,.3,.3,.16,'i5roz'); g.b(.8,-.6,.2,.14,.14,.3,'i5trac'); g.b(.8,-.6,.46,.28,.28,.16,'i5slo')
    g.swiatlo(x,y,5.,'i5nie')
def buda(g,x,y):                              # buda na trzy głowy
    g.obj()
    with g.at(x,y,0,45):
        g.b(0,0,0,8.6,4.6,.5,'i5psic')
        for i in range(8): g.b(0,.1,.5+i*.42,8.,4.,.44,'i0dre' if i%2 else 'i0drec')
        for q,c in((-1,'i0law'),(0,'i5sli'),(1,'i5fio')): X=q*2.6; g.b(X,-2.,.5,1.9,.12,1.7,'i5otch'); g.b(X,-2.,2.2,1.4,.12,.4,'i5otch'); g.b(X,-2.06,2.7,1.5,.12,.5,c); [g.b(X+s*1.05,-2.05,.5,.2,.14,2.,c) for s in(-1,1)]; g.b(X+q*.2,-2.5,.5,1.3,.9,.12,c); [g.b(X+s*.26,-2.1,1.3,.24,.06,.2,'i0iskr','glow') for s in(-1,1)] if q!=0 else g.b(X,-2.3,.62,.7,.5,.2,'i5roz')
        for i in range(6): g.b(0,.1,3.86+i*.46,9.-i*1.3,4.8-i*.3,.48,'i0law' if i%2 else 'i0lawc')
        g.b(0,.1,6.5,1.4,3.2,.4,'i5zlo'); g.b(0,-2.4,4.6,3.6,.2,.9,'i5psib'); [g.b(-1.3+i*.52,-2.54,4.8,.3,.08,.5,'i5psic') for i in range(6)]
def misa(g,x,y,k=1.,c='i0law'):                 # wielka miska
    g.obj(); wianek(g,x,y,0,1.7*k,1.1*k,(c,),10,.5); dysk(g,x,y,0,3.*k,.7*k,c); dysk(g,x,y,.7*k,2.7*k,.16*k,'i5psic'); wianek(g,x,y,1.*k,1.8*k,.24*k,('i5zlo',),10,.4)
    for a,b in((0,0),(.7,.3),(-.6,.5),(-.2,-.7),(.5,-.6)): g.b(x+a*k,y+b*k,.8*k,.5*k,.5*k,.4*k,'i0dre' if a>0 else 'i0drej')
    with g.at(x,y,0,45): kosc(g,0,-1.86*k,.5*k,.8*k,0) if k>.8 else None
def kosc(g,x,y,z,k=1.,ob=1):
    if ob: g.obj()
    g.b(x,y,z,1.5*k,.3*k,.3*k,'i0kosc'); [ (g.b(x+q*.8*k,y,z-.14*k,.4*k,.36*k,.34*k,'i0kosc'),g.b(x+q*.8*k,y,z+.16*k,.4*k,.36*k,.34*k,'i0kosc')) for q in(-1,1)]
def koscL(g,x,y,k=1.,rot=30):
    g.obj()
    with g.at(x,y,0,rot): g.b(0,0,.2*k,2.4*k,.5*k,.5*k,'i0kosc'); [(g.b(q*1.3*k,-.3*k,.1*k,.7*k,.6*k,.7*k,'i0kosc'),g.b(q*1.3*k,.3*k,.1*k,.7*k,.6*k,.7*k,'i0koscc')) for q in(-1,1)]; g.b(.4*k,-.27*k,.36*k,.5*k,.04,.2*k,'i0koscc')
def pilka(g,x,y,k=1.,c=('i5sli','i5slic')):      # przegryziona piłka
    g.obj(); [dysk(g,x,y,i*.3*k,(1.1,1.7,1.9,1.7,1.1)[i]*k,.32*k,c[0]) for i in range(5)]; wianek(g,x,y,.66*k,.97*k,.16*k,('i5chm',),10,.1); g.b(x-.5*k,y-.8*k,.9*k,.3*k,.14*k,.3*k,c[1]); g.b(x-.1*k,y-.94*k,.8*k,.2*k,.1*k,.24*k,c[1])
def kaczka(g,x,y,k=1.):                       # piszcząca mysz bez ucha
    g.obj(); g.b(x,y,0,1.3*k,2.*k,1.*k,'i5murj'); g.b(x,y-1.1*k,.1*k,.9*k,.6*k,.7*k,'i5murj'); g.b(x,y-1.46*k,.3*k,.24*k,.2*k,.2*k,'i5roz'); g.b(x+.5*k,y-.6*k,.9*k,.6*k,.2*k,.6*k,'i5roz'); [g.b(x+q*.26*k,y-1.4*k,.56*k,.14*k,.06,.2*k,'tusz') for q in(-1,1)]; g.b(x,y+1.2*k,.2*k,.2*k,.8*k,.2*k,'i5roz'); g.b(x+.2*k,y+1.8*k,.2*k,.2*k,.7*k,.2*k,'i5roz'); g.b(x-.4*k,y+.3*k,1.*k,.3*k,.4*k,.2*k,'i5chm')
def klodka(g,x,y,k=1.,c='i5zlo'):
    g.obj()
    with g.at(x,y,0,30): g.b(0,0,0,2.2*k,1.*k,1.8*k,c); g.b(0,0,.2*k,2.4*k,.9*k,1.4*k,c); g.b(0,-.54*k,.9*k,.5*k,.08,.5*k,'i5otch'); g.b(0,-.54*k,.4*k,.24*k,.08,.6*k,'i5otch'); [g.b(q*.7*k,0,1.8*k,.34*k,.34*k,1.*k,'i5lan') for q in(-1,1)]; g.b(0,0,2.7*k,1.74*k,.34*k,.34*k,'i5lanj'); g.b(1.5*k,.4*k,0,.9*k,.3*k,.24*k,'i5lan'); g.b(2.*k,-.2*k,0,.3*k,.9*k,.24*k,'i5lanc')
def lancuch(g,x,y,rot=0):                    # łańcuch na dwóch kocich słupkach
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1): g.b(q*2.4,0,0,1.,1.,.4,'i5murc'); g.b(q*2.4,0,.4,.7,.7,1.5,'i5mur'); g.b(q*2.4,0,1.9,.9,.9,.3,'i5zlo'); uszy(g,q*2.4,0,2.2,.9,'i5zlo','i5zloc')
        for i in range(7): t=(i-3)/3; ogniwo(g,(i-3)*.64,0,.55+t*t*.8,.76 if i%2 else .6)
def krata_(g,x,y,rot=0):                     # płot z żelaznych prętów z kocimi uszami
    g.obj()
    with g.at(x,y,0,rot):
        for z in(.7,2.1): g.b(0,0,z,5.,.2,.2,'i5lanc')
        for i in range(7): X=-2.4+i*.8; g.b(X,0,0,.24,.24,2.8+(i%2)*.4,'i5lan' if i%2 else 'i5lanc'); g.b(X,0,2.8+(i%2)*.4,.4,.3,.2,'i5zlo'); [g.b(X+q*.13,0,3.+(i%2)*.4,.12,.2,.2,'i5zlo') for q in(-1,1)]
def znicz(g,x,y,k=1.):
    g.obj(); dysk(g,x,y,0,1.5*k,.3*k,'i5murc'); [g.b(x+a*k,y+b*k,.2*k,.2*k,.2*k,1.5*k,'i5lanc') for a,b in((-.4,-.3),(.4,-.3),(0,.45))]; dysk(g,x,y,1.5*k,1.6*k,.5*k,'i5zloc'); dysk(g,x,y,1.9*k,1.8*k,.24*k,'i5zlo'); ogien(g,x,y,2.1*k,1.2*k); g.swiatlo(x,y,5.,'i0lawj')
def pochodnia(g,x,y):
    g.obj(); dysk(g,x,y,0,1.2,.4,'i5murc'); g.b(x,y,.4,.5,.5,3.,'i5mur'); g.b(x,y,1.8,.7,.7,.24,'i5zlo'); g.b(x,y,3.4,1.1,1.1,.4,'i5zloc'); ogien(g,x,y,3.7,1.); uszy(g,x,y+.4,3.7,1.1,'i5zloc','i5zloc'); g.swiatlo(x,y,5.4,'i0lawj')
def sztandar(g,x,y,rot=0,c='i5fio',cc='i5fioc',zn=0): # zn 0 = serce, 1 = koci łeb
    g.obj()
    with g.at(x,y,0,rot):
        [ (g.b(q*1.7,0,0,.8,.8,.4,'i5murc'),g.b(q*1.7,0,.4,.26,.26,5.4,'i5zloc'),g.b(q*1.7,0,5.8,.46,.46,.4,'i5zlo')) for q in(-1,1)]; g.b(0,0,5.3,3.4,.2,.24,'i5zlo')
        for i in range(5): X=-1.2+i*.6; g.b(X,-.04-(i%2)*.08,1.5-(2-abs(i-2))*.34,.62,.12,3.9+(2-abs(i-2))*.34,c if i%2 else cc)
        if zn==0:
            for i,(w,h) in enumerate(((.4,.3),(1.,.3),(1.6,.3),(2.1,.34),(2.1,.34))): g.b(0,-.2,2.3+i*.3,w,.08,h,'i5roz')
            [g.b(q*.56,-.2,3.78,.8,.08,.34,'i5roz') for q in(-1,1)]; g.b(-.62,-.25,3.5,.34,.06,.3,'i5chm')
        else:
            g.b(0,-.2,2.6,1.9,.08,1.1,'i5zlo'); [(g.b(q*.7,-.2,3.6,.5,.08,.4,'i5zlo'),g.b(q*.76,-.2,3.96,.26,.08,.3,'i5zlo'),g.b(q*.46,-.25,3.1,.34,.06,.3,cc)) for q in(-1,1)]; g.b(0,-.25,2.86,.26,.06,.16,cc)
def lapa(g,x,y,k=1.):                         # kamienna łapa, reszty posągu nie ma
    g.obj()
    with g.at(x,y,0,35): g.b(0,.6*k,0,2.*k,2.4*k,1.9*k,'i5mur'); g.b(0,-.8*k,0,2.4*k,1.4*k,1.2*k,'i5murj'); [ (g.b(i*.8*k,-1.6*k,0,.7*k,.7*k,.9*k,'i5murj'),g.b(i*.8*k,-2.*k,.1*k,.2*k,.3*k,.3*k,'i5zlo')) for i in(-1,0,1)]; g.b(.2*k,1.1*k,1.9*k,1.2*k,1.2*k,.5*k,'i5murc'); g.b(-.4*k,.6*k,1.9*k,.8*k,.7*k,.16*k,'i5tra')
def leb(g,x,y,k=1.):                          # spadła głowa posągu
    g.obj()
    with g.at(x,y,0,25): glowa(g,0,0,0,2.6*k,'i5mur','i5murj','i5murc','i5slo'); g.b(1.9*k,.6*k,0,.9*k,.8*k,.6*k,'i5murc'); g.b(-1.7*k,.8*k,0,.7*k,.7*k,.5*k,'i5mur'); g.b(-.6*k,.2*k,1.96*k,.8*k,.8*k,.16*k,'i5tra')
def kolL(g,x,y,rot=0):
    g.obj()
    with g.at(x,y,0,rot): [ (tarcza(g,0,-2.4+i*.8,.62,.6 if i%2 else .64,.82,'i5pla' if i%2 else 'i5plac')) for i in range(6)]; g.b(0,2.6,0,1.7,.5,1.6,'i5zlo'); g.b(1.1,-2.4,0,.7,.7,.5,'i5plac')
def skrzynka(g,x,y,k=1.,d=0):
    g.obj(); c,cc=('i0dre','i0drec') if d<2 else ('i5fio','i5fioc'); g.b(x,y,0,1.5*k,1.5*k,1.4*k,c); [g.b(x+a*.7*k,y+b*.7*k,0,.24*k,.24*k,1.5*k,cc) for a in(-1,1) for b in(-1,1)]; g.b(x,y,1.36*k,1.6*k,1.6*k,.14*k,cc)
    if d==0: g.b(x,y,1.5*k,.9*k,.24*k,.24*k,'i0kosc'); [g.b(x+q*.5*k,y,1.44*k,.24*k,.5*k,.34*k,'i0kosc') for q in(-1,1)]
    elif d==1: g.b(x+.1*k,y,1.5*k,1.1*k,1.1*k,.9*k,c); g.b(x+.1*k,y,2.4*k,1.2*k,1.2*k,.12*k,cc)
    else: [g.b(x+a*k,y+b*k,1.5*k,.4*k,.4*k,.4*k,c2) for a,b,c2 in((-.3,-.2,'i0law'),(.3,-.1,'i5sli'),(0,.4,'i5roz'))]
def beczka(g,x,y,k=1.): g.obj(); [dysk(g,x,y,i*.4*k,(1.1,1.3,1.36,1.3,1.1)[i]*k,.42*k,'i0drej' if i%2 else 'i0dre') for i in range(5)]; [wianek(g,x,y,z*k,.7*k,.14*k,('i5lan',),8,.1) for z in(.5,1.4)]
def hydrant(g,x,y): g.obj(); dysk(g,x,y,0,1.5,.3,'i5zloc'); dysk(g,x,y,.3,1.,1.7,'i0law'); dysk(g,x,y,2.,1.2,.24,'i5zlo'); dysk(g,x,y,2.2,.9,.5,'i0law'); g.b(x,y,2.7,.3,.3,.3,'i5zlo'); [g.b(x+q*.7,y,1.2,.4,.5,.5,'i5zlo') for q in(-1,1)]; g.b(x,y-.6,1.1,.6,.3,.6,'i5zlo'); g.b(x,y-.76,1.26,.3,.06,.3,'i0lawc')
def dzwon(g,x,y):
    g.obj()
    with g.at(x,y,0,45): [g.b(q*1.5,0,0,.6,1.,4.6,'i5mur') for q in(-1,1)]; g.b(0,0,4.5,4.,1.1,.5,'i5murj'); uszy(g,0,0,5.,2.4,'i5murj','i5murc',.5); g.b(0,0,4.1,.3,.3,.5,'i5lanc'); dysk(g,0,0,3.2,1.2,.9,'i5zlo'); dysk(g,0,0,2.6,1.6,.64,'i5zlo'); dysk(g,0,0,2.4,1.9,.24,'i5zloc'); g.b(0,0,2.1,.4,.4,.4,'i5lanc')
def widly(g,x,y,rot=20):                     # stojak na widły
    g.obj()
    with g.at(x,y,0,rot): g.b(0,.3,0,3.,.5,.4,'i0drec'); g.b(0,.3,1.6,3.,.3,.3,'i0dre'); [ (g.b(-1.+i,.0,.3,.16,.16,3.,'i0drej'),g.b(-1.+i,0,3.2,.7,.16,.16,'i5lan'),[g.b(-1.+i+q*.28,0,3.3,.12,.14,.7,'i5lanj') for q in(-1,0,1)]) for i in range(3)]
def luk(g,x,y,rot=0):                          # zawalony łuk twierdzy
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1): n=6 if q<0 else 3; [g.b(q*2.4,0,i*.9,1.3 if i%2 else 1.2,1.3 if i%2 else 1.2,.92,'i5mur' if i%2 else 'i5murj') for i in range(n)]
        g.b(-1.6,0,5.2,1.2,1.1,.9,'i5murj'); g.b(-.7,0,5.8,1.1,1.,.8,'i5mur'); g.b(2.5,.1,2.7,.8,.9,.5,'i5murc'); g.b(.9,-.5,0,1.1,1.,.7,'i5murj'); g.b(-.2,.7,0,.8,.8,.5,'i5murc'); ogniwo(g,-.4,0,4.7,.8); ogniwo(g,-.4,0,4.1,.7); ogniwo(g,-.4,0,3.5,.8)
# ---------- drobiazgi na ziemi i w przepaści ----------
def kostki(g,x,y,k=0):
    g.obj(.3)
    with g.at(x,y,0,k*47+12): g.b(0,0,0,.7,.16,.14,'i0kosc'); [g.b(q*.38,0,0,.2,.3,.18,'i0kosc') for q in(-1,1)]
def trawa(g,x,y,k=0):                          # kępka z tamtej strony
    g.obj(.3); dysk(g,x,y,0,1.2+k*.24,.07,'i5tra'); [g.b(x+a,y+b,.06,.1,.1,.24+c*.1,'i5trac') for a,b,c in((-.3,.1,1),(.26,-.16,0),(.1,.34,2))]; c=('i5roz','i5slo','i5chm','i5niej')[k%4]; g.b(x+.1,y-.2,.06,.07,.07,.34,'i5trac'); g.b(x+.1,y-.2,.36,.24,.24,.12,c)
def iskry(g,x,y,k=0): g.obj(.3); [g.b(x+cos(i*2.1+k)*.4,y+sin(i*2.1+k)*.4,0,.16,.16,.12+(i%2)*.1,('i0lawj','i0iskr','i0law')[i%3],'glow') for i in range(3+k%2)]
def drapy(g,x,y,k=0):                           # ślady pazurów
    g.obj(.3)
    with g.at(x,y,0,k*50+20): [g.b(-.4+i*.27,i%2*.14,0,.1,1.3-abs(i-1.5)*.3,.02,'i5otch') for i in range(4)]
def okruch(g,x,y,k=0): g.obj(.3); g.b(x,y,0,.4+k*.08,.36,.24,'i5murj' if k%2 else 'i5mur'); g.b(x+.4,y-.2,0,.24,.22,.14,'i5murc')
def slina(g,x,y,k=0): g.obj(.3); dysk(g,x,y,0,1.1+k*.3,.05,'i5sli'); dysk(g,x+.6,y+.3,0,.5,.05,'i5sli'); g.b(x-.2,y-.1,.05,.3,.2,.02,'i5slij')
def kepa(g,x,y,k=0):                           # skała unosząca się w przepaści
    g.obj(); dysk(g,x,y,.2,(1.9,1.4,2.3)[k],.4,'i5murc'); dysk(g,x,y,.6,(1.6,1.1,2.)[k],.3,'i5mur'); dysk(g,x,y,.9,(1.3,.9,1.7)[k],.1,'i5tra' if k==2 else 'i5murj'); g.typ(.4) if hasattr(g,'typ') else None
def duszek(g,x,y): g.obj(.3); dysk(g,x,y,.3,.5,.5,'i0duszj','glow'); g.b(x,y,.8,.24,.24,.24,'i0dusz','glow')
def wejscie(g,x,y):                            # brama krainy: dwie baszty, kocia czaszka z rogami, uniesiona krata
    g.obj(); y+=1.8
    for q in(-1,1):
        X=x+q*4.2
        for i in range(6): dysk(g,X,y,i*.94,2.5 if i%2 else 2.66,.96,'i5mur' if i%2 else 'i5murj')
        dysk(g,X,y,5.6,3.,.5,'i5zlo'); uszy(g,X,y,6.1,2.7,'i5fio','i5roz'); g.b(X,y-1.3,2.4,.7,.2,1.2,'i5slo','glow'); ogien(g,x+q*2.5,y-1.1,1.6,.8); dysk(g,x+q*2.5,y-1.1,0,.9,1.6,'i5murc'); g.swiatlo(X,y-1.6,4.6,'i0lawj')
    for i in range(-4,5): z=5.4+1.5*(1-(i/4.6)**2); g.b(x+i*.76,y,z,.8,1.2,.9,'i5mur' if i%2 else 'i5murc')
    for i in range(-3,4): g.b(x+i*.8,y+.1,4.9+(1-abs(i)/4)*1.2,.2,.2,1.1,'i5lan'); g.b(x+i*.8,y+.1,4.6+(1-abs(i)/4)*1.2,.14,.14,.4,'i5lanj')
    glowa(g,x,y-.3,7.1,2.4,'i0kosc','i0kosc','i0koscc','i0lawj'); [ (g.b(x+q*1.5,y-.2,8.4,.8,.5,.5,'i0rog'),g.b(x+q*1.9,y-.2,8.8,.4,.4,.9,'i0rog')) for q in(-1,1)]
ZIE=('i5zie i5ziec i5ziej i5mur i5murc i5pla i5plac i5zlo i5otch i5tra i5trac i5sztc i5tonc i5roz i5fioc','i5mur i5murc i5pla i5plac i5zlo i5sztc i5tonc i5roz i5fioc','i5otch','i5murj',['swiatlo','i0lawj','i5nie','i5fioj'],'i5otc i5fio')
BIOM=dict(wejscie=wejscie,fuga='i5plac',kreska='i5murc')
def atlas(rz):
    o=lambda f,*a:lambda g,x,y:f(g,x,y,*a)
    rz('drzewo',o(wieza,6.4,0),o(wieza,7.6,1),o(wieza,9.,0),o(iglica,5.2),o(iglica,6.8,('i5murc','i5murj','i5ziec')),o(iglica,8.),o(kolumna,6.4),o(kolumna,4.8,1),o(drapak,6.8),o(posag,.9))
    rz('niski',o(gruz,1.),o(gruz,1.3,'i5mur',1),o(gruz,.9,'i5murc',2),o(gruz,1.1,'i5plac'),o(krysztal,1.),o(krysztal,1.3,('i5murc','i5murj')),o(iglica,2.6),o(skrzynka,.9,0),o(beczka,.9),o(gruz,1.15,'i5murc'),o(krysztal,.9,('i5tonc','i5tonj')))
    rz('tron',portal); rz('posag',o(posag,1.25),o(posag,1.2,1)); rz('pekn',*[o(pekn,k) for k in range(3)]); rz('buda',buda); rz('luk',o(luk,0),o(luk,90)); rz('wieza',o(wieza,8.,1)); rz('kolumna',o(kolumna,5.6)); rz('kolumnaL',o(kolL,30),o(kolL,-50)); rz('drapak',o(drapak,5.4)); rz('iglica',o(iglica,6.))
    rz('misa',o(misa,1.),o(misa,1.2,'i5sli'),o(misa,.8,'i5fio')); rz('koscd',o(koscL,1.2,30),o(koscL,1.5,-40)); rz('pilka',o(pilka,1.),o(pilka,1.3,('i0law','i0lawc')),o(pilka,.8,('i5fio','i5fioc'))); rz('mysz',o(kaczka,1.)); rz('klodka',o(klodka,1.),o(klodka,1.3,'i5lan')); rz('lancX',o(lancuch,0)); rz('lancY',o(lancuch,90)); rz('kratX',o(krata_,0)); rz('kratY',o(krata_,90))
    rz('znicz',o(znicz,1.)); rz('lampa',pochodnia); rz('sztX',o(sztandar,0)); rz('sztY',o(sztandar,90,'i5tonc','i5otch',1)); rz('lapa',o(lapa,1.2)); rz('leb',o(leb,1.)); rz('skrzynka',*[o(skrzynka,1.1,d) for d in range(3)]); rz('beczka',o(beczka,1.1)); rz('hydrant',hydrant); rz('dzwon',dzwon); rz('widly',o(widly,20),o(widly,100)); rz('gruz',o(gruz,1.2,'i5mur',1),o(gruz,1.1,'i5plac')); rz('krysztal',o(krysztal,1.1),o(krysztal,1.2,('i5tonc','i5tonj')))
    rz('kostki',*[o(kostki,k) for k in range(4)]); rz('trawa',*[o(trawa,k) for k in range(4)]); rz('iskry',*[o(iskry,k) for k in range(3)]); rz('drapy',*[o(drapy,k) for k in range(4)]); rz('okruch',*[o(okruch,k) for k in range(3)]); rz('slina',*[o(slina,k) for k in range(3)]); rz('kepa',*[o(kepa,k) for k in range(3)],dz=.45); rz('duszek',duszek,dz=.45)
