# Kraina leśna 2: bagno. Wielkie jezioro z kładkami na środku, dookoła polany; dwa wejścia na wyspę bossa.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad()
# a brzeg z wejściem, c trzcinowisko, e zatopiona łódka, f ślepy cypel, h łacha błota, i zatoczka ze strzeżoną skrzynią, j jezioro, k chatka na palach, l ogniki, o stara wierzba, m wyspa bossa, n schowek za tamą
U.pole('a',5,5,3.6,3.2); U.sciezka('b',[(9,5),(10,6),(11,6)],3); U.pole('c',15.6,5,4.8,3.2); U.pole('c',17,4,3.2,2)
U.sciezka('d',[(21,5),(22,6)],2); U.pole('e',27.2,5.2,5.2,3.4); U.sciezka('f',[(32,6),(33,5)],2); U.pole('f',35,4.4,2.6,2.7)
U.sciezka('g',[(5,8),(4,10)],3); U.pole('h',6,14.6,4.2,4); U.pole('h',8,13,3,2.4); U.sciezka('i',[(5,19),(5,20)],2); U.pole('i',4.8,21.6,3,2.2)
U.pole('j',17.5,13,6.6,3.9,2.6); U.sciezka('j',[(15,8),(16,9)],2); U.sciezka('k',[(18,17),(18,18)],2); U.pole('k',17.4,20.8,5,2.9); U.pole('k',15,21.4,2,1.6)
U.pole('l',28,12.2,4.4,2.6); U.sciezka('l',[(28,9),(28,10)],2); U.sciezka('l',[(24,13),(25,13)],2); U.sciezka('o',[(32,12),(33,12)],2); U.pole('o',35.4,11.4,2.2,2.9)
U.sciezka('m',[(30,15),(30,16)],3); U.pole('m',30.8,19.6,6.1,4,2.6); U.sciezka('k',[(23,20),(24,20)],3)
U.pole('n',10,21.6,1.4,1.6); U._d('n',12,21)
# woda: nieregularne plamy z kilku elips
for q in ((13.4,3.2,1.6,1.1),(12.4,4,.6,.9),(17.5,6.9,1.6,.8),(27.4,4.8,2.9,1.5),(28.8,5.6,1.5,1.2),(3.2,13,1,1.6),(3.2,17.4,1,1),(9.6,17.4,.9,1),(8.6,12.6,.9,1),(3,22.6,1,1),(15.4,12.2,4.1,3.1),(20,14,3.8,3.1),(20.6,11.2,2.9,2.1),(13.2,14.6,1.9,1.9),(20.5,21.8,1.4,1.5),(16.5,19.4,1.3,.7),(29.6,11.8,1.3,.8),(26,11.4,.7,.7),(37,11,.6,2.4),(35,2.4,1.9,.9)): U.woda(*q)
# m: wyspa, więc od strony widza dookoła jest woda, a z tyłu dwie zatoczki
for i,j in [(i,j) for j in range(U.wier) for i in range(U.kol) if U.p[j][i]=='m' and (U.z[j+1][i]==' ' or U.z[j][i+1]==' ')]: U.z[j][i]='~'
for q in ((26,17,1.3,1.1),(36,17,1.5,1.2),(36.4,22,1.2,1.3),(26.4,22.6,1.6,1)): U.woda(*q)
# suchy ląd na jeziorze: wysepka z ołtarzykiem i kępa trzcin, a między nimi kładki
def lad(cx,cy,rx,ry):
    for j in range(U.wier):
        for i in range(U.kol):
            if ((i-cx)/(rx+.01))**2+((j-cy)/(ry+.01))**2<=1 and U.z[j][i]=='~': U.z[j][i]='.'
lad(18,12.4,1.7,1.5); lad(14.6,15.8,1.4,.8)
U._d('h',11,15); U.woda(11,15,.4,.4)
for q in ((16,9,16,12),(10,13,16,13),(20,13,24,13),(18,14,18,17),(10,15,14,15),(16,16,18,16)): U.kladka(*q)
for z,l in {'S':[(4,4)],'M':[(31,19)],'Q':[(15,20)],'k':[(36,4)],'E':[(4,21)],'A':[(18,12)],'H':[(10,22)],'L':[(12,21)],'C':[(14,16),(35,9),(25,2)],
  'h':[(6,2),(19,3),(31,7),(3,12),(8,17),(19,18),(25,14),(36,14)],
  'r':[(9,6),(5,9),(17,18),(25,13),(17,2)],'s':[(20,6),(30,3),(31,13)],'o':[(16,5),(7,12),(35,11)],'p':[(18,4),(31,5),(16,9),(20,20)],
  'g':[(7,16),(25,5),(14,22)],'b':[(4,14),(28,8),(29,14)],'e':[(34,6),(12,6)],'f':[(27,13),(17,21)],'N':[(9,14),(36,13)]}.items():
    for i,j in l: U.daj(z,i,j)
KTO=dict(r=4,s=3,o=2,p=2,g=1,b=3,e=3,f=2,N=1)
# wydeptane ślady przez polany
for q in ([(4,4),(9,5)],[(12,6),(16,5),(21,5)],[(16,5),(15,8)],[(23,6),(27,8),(28,9)],[(23,6),(25,3),(31,3),(32,6)],[(34,5),(36,4)],[(28,11),(27,13),(25,13)],[(28,12),(33,12),(35,10)],[(29,13),(31,14),(31,17)],[(5,8),(6,12),(9,13)],[(6,12),(5,17),(5,21)],[(18,18),(19,21),(23,20),(28,20)],[(19,21),(13,21)]): U.droga(q)

# ---------- wygląd ----------
# KEPY: suche kępy na wyspie bossa (kratki układu). Gdy boss podnosi wodę, tylko na nich jest sucho; te same liczby są w Las2.luau.
KEPY=[(27.4,18.4),(30,16.9),(33.6,17.2),(35.2,19.8),(33.2,21.9),(29,21.8)]
WIERZBA=(23.6,17.4)                         # wielka stara wierzba: widać ją z chatki, z jeziora i spod wyspy bossa
sin,cos,pi=math.sin,math.cos,math.pi
def srub(a,r): return cos(a)*r,sin(a)*r
def w_(g,q): return g.kratka(q[0],q[1])
def przy_wodzie(g,x,y,r=1): return any(g.podloga(x+a*r,y+b*r) and g.wodaTu(x+a*r,y+b*r) for a,b in((1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1)))
def ziemia(g,x,y):
    d=g.odSzlaku(x,y); q=g.szum(x,y)
    if d<1.55: return ('l2bloto',.1)
    if przy_wodzie(g,x,y) or przy_wodzie(g,x,y,2) and g.R()<.5: return ('l2blotoc' if g.R()<.35 else 'l2bloto',.1)
    l=g.litera(x,y)
    if q>.62 or l=='h' and q>-.15 or l=='i' and q>.1: return ('l2blotoc' if l=='h' and q>.7 and g.R()<.5 else 'l2bloto',.1)
    if l=='m':
        a,b=g.miejsca('M')[0]; r=math.hypot(x-a,y-b)+q
        if r<6.4: return ('l2blotoc' if 5.2<r and g.R()<.55 else 'l2bloto',.1)
    if l in'lo' and q<.1: return ('l2liscc' if (int(x+200)//2+int(y+200)//2)%2 else 'l2lisc',0.)
    k=(int(x+200)//2+int(y+200)//2)%2
    if q<-.6: return ('mech' if g.R()<.12 else 'l2lisc',0.)
    return ('l2trawa' if k else 'l2trawac',0.)
def spod(g,x,y): return 'l2liscc' if (int(x+200)//2+int(y+200)//2)%2 else 'drzewo7'
def blisko_wierzby(g,x,y,r): a,b=w_(g,WIERZBA); return (x-a)**2+(y-b)**2<r*r
# płacząca wierzba: krzywy pień i długie wąsy liści
def wierzba(g,x,y,h):
    if blisko_wierzby(g,x,y,5.4): return
    g.obj(); x,y=round(x),round(y); s=g.los([-1,1]); t=max(2.6,min(h-3.2,g.los([3,3.6,4.4]))); c=g.los([('l2lisc','l2liscc'),('l2lisc','l2liscc'),('drzewo6','drzewo5')])
    for a in range(0,360,90): u,v=srub(math.radians(a+g.R()*50),.9); g.b(x+u,y+v,0,.8,.8,.45,'l2kora')
    for i in range(5): g.b(x+s*.62*sin(i*.75),y+.12*i,i*t/5,1.25-i*.07,1.25-i*.07,t/5+.12,'l2kora')
    X,Y=x+s*.5,y+.4
    for r,z,hh,k in((4.6,0,.8,1),(5.2,.7,.9,0),(3.8,1.5,.8,0),(2.2,2.2,.6,0)): g.b(X,Y,t+z,r,r*.62,hh-.1,c[k]); g.b(X,Y,t+z,r*.62,r,hh-.05,c[k]); g.b(X,Y,t+z,r*.84,r*.84,hh,c[k])
    for i in range(13):
        a=i/13*2*pi; u,v=srub(a,2.35+.25*(i%2)); dl=min(t-.5,g.los([1.3,1.8,2.5,3.])); g.b(X+u,Y+v,t+.7-dl,.5,.5,dl+.2,c[i%2] if i%5 else 'mechj')
# suche, powykręcane drzewo z brodami mchu
def suche(g,x,y,h):
    if blisko_wierzby(g,x,y,5): return
    g.obj(); h=min(h,g.los([6,7.5,9])); n=6; a0=g.R()*6
    X,Y=x,y
    for a in range(3): u,v=srub(a0+a*2.1,.75); g.b(x+u,y+v,0,.7,.7,.5,'l2kora')
    for i in range(n):
        X+=cos(a0+i*1.1)*.28; Y+=sin(a0+i*1.1)*.28; g.b(X,Y,i*h/n,1.15-i*.13,1.15-i*.13,h/n+.15,'l2kora')
        if i>1:
            u,v=srub(a0+i*2.3,1)
            for q in range(1,4): g.b(X+u*q*.62,Y+v*q*.62,i*h/n+q*.34,.72-q*.1,.72-q*.1,.45,'l2kora')
            g.b(X+u*1.86,Y+v*1.86,i*h/n-.2,.3,.3,1.3,'mechj'); g.b(X+u*1.1,Y+v*1.1,i*h/n-.6,.3,.3,1.1,'mech')
# cypr błotny: szeroka stopa i płaskie korony
def cypr(g,x,y,h):
    if blisko_wierzby(g,x,y,5): return
    g.obj(); x,y=round(x),round(y); h=min(h,g.los([8,9.5,11]))
    for a in range(0,360,60): u,v=srub(math.radians(a),1.); g.b(x+u,y+v,0,.6,.6,.9,'pien')
    g.b(x,y,0,1.7,1.7,1.3,'pien'); g.b(x,y,1.2,1.15,1.15,h-3.4,'pien')
    for z,r in((h-3.6,3.6),(h-2.2,4.2),(h-1.,2.6)): k=g.los([0,1]); g.b(x+k*.4,y,z,r,r*.6,.75,'l2liscc'); g.b(x,y+k*.3,z,r*.6,r,.75,'l2liscc'); g.b(x,y,z+.6,r*.66,r*.66,.5,'l2lisc'); g.b(x+r*.34,y-r*.3,z-1.1,.34,.34,1.2,'mechj')
def krzak(g,x,y,h): g.krzak(x,y,min(h/1.4,g.los([.9,1.1,1.25])),g.los([('l2liscc','l2lisc'),('drzewo5','drzewo6'),('l2lisc','mech')]))
def korzen(g,x,y,h):
    g.obj(); a=g.R()*180
    with g.at(x,y,0,a): g.b(-.8,0,0,.5,.5,min(h,.9),'l2kora'); g.b(0,0,min(h,.9)-.35,1.9,.5,.42,'l2kora'); g.b(.9,.1,0,.45,.45,min(h,.8),'l2kora')
def palki(g,x,y,h=2.,ile=6):                 # kępa pałki wodnej
    g.obj(.3)
    for _ in range(ile): a,q,k=(g.R()-.5)*1.3,(g.R()-.5)*1.3,min(h,1.2+g.R()*1.1); g.b(x+a,y+q,0,.13,.13,k,'mech'); (g.b(x+a,y+q,k-.1,.26,.26,.6,'buryp') if g.R()<.7 else g.b(x+a+.1,y+q,k-.1,.12,.3,.5,'mechj'))
def pokladka(x,y): i,j=int((x+U.kol*2)//4),int((U.wier*2-y)//4); return 0<=i<U.kol and 0<=j<U.wier and U.z[j][i]=='='
def turzyca(g,x,y):                           # kępka ostrej trawy
    g.obj(.3)
    for i in range(5): u,v=srub(i*1.26+g.R(),.32); g.b(x+u,y+v,0,.2,.2,.45+g.R()*.5,g.los(['l2lisc','mech','mechj']))
def omszaly(g,x,y,h):
    k=min(h/1.3,g.los([.8,1.,1.25])); g.kamien(x,y,k); g.b(x,y,.8*k,1.2*k,1.*k,.14,'mechj')
def brzeg(g,x,y):
    r=g.R()
    if r<.2: palki(g,x,y,1.7,4)
    elif r<.42: g.obj(.3); g.b(x,y,0,.96,.96,.16+.12*(g.R()>.6),g.los(['skala','l2blotoc','l2blotoc']))
    elif r<.56: turzyca(g,x,y)
def lampion(g,x,y,z,r=3.4): g.b(x,y,z,.62,.62,.7,'swiatlo','glow'); g.b(x,y,z+.7,.85,.85,.18,'latarnia'); g.b(x,y,z-.12,.8,.8,.14,'latarnia'); g.swiatlo(x,y,r)
def ognik(g,x,y,z=1.5,k=1.):                  # błędny ognik wisi nad ziemią
    g.obj(.3); g.b(x,y,z,.46*k,.46*k,.5*k,'blyskj','glow'); g.b(x,y,z+.5*k,.24*k,.24*k,.34*k,'swiatlo','glow'); g.b(x+.42*k,y,z-.3,.16,.16,.16,'swiatlo','glow'); g.b(x-.3*k,y+.3,z+.7,.14,.14,.14,'blyskj','glow'); g.swiatlo(x,y,2.6*k)
def wejscie(g,x,y):                           # dwie pochylone wierzby, lampy i stary kalosz na kołku
    g.obj()
    for q in(-1,1):
        for i in range(7): g.b(x+q*(3.6-i*i*.06),y+1.2,i*.82,1.-i*.05,1.-i*.05,.95,'l2kora')
        g.b(x+q*2.1,y+1.2,5.3,3.,2.4,.8,'l2liscc'); g.b(x+q*1.7,y+1.2,6.,2.4,1.8,.7,'l2lisc')
        for i in range(5): g.b(x+q*(1.+i*.75),y+(.3 if i%2 else 2.1),5.4-1.2-(i%3)*.5,.34,.34,1.4+(i%3)*.5,'l2lisc' if i%2 else 'mechj')
    g.b(x,y+1.2,5.5,2.8,.6,.55,'l2kora')
    for q in(-1.1,1.1): g.b(x+q,y+1.1,4.6,.1,.1,.9,'tusz'); g.b(x+q,y+1.1,3.9,.56,.56,.65,'swiatlo','glow'); g.b(x+q,y+1.1,4.55,.76,.76,.16,'latarnia')
    g.swiatlo(x,y,4.8)
def lodka(g,x,y):                             # zatopiona łódka: dziób sterczy z wody, na maszcie strzępy żagla
    g.obj()
    with g.at(x,y,-.6,0):
        for i in range(14):
            u=-5.2+i*.8; z=max(-1.,-1.1+i*.27); w=(1.7,2.2,2.6,2.9,3.,3.1,3.1,3.,2.8,2.5,2.1,1.6,1.,.6)[i]
            g.b(u,0,z,.85,w,.5,'skrzynia')
            for q in(-1,1): d=1.3 if not(i in(5,6) and q<0) else .5; g.b(u,q*w/2,z+.3,.85,.34,d,'wieko' if i%2 else 'skrzynia'); g.b(u,q*w/2,z+.3+d,.85,.5,.22,'nieb')
        g.b(5.5,0,2.2,.7,.5,1.7,'skrzynia'); g.b(.6,.2,.4,.5,.5,7.4,'pien')
        g.b(.6,.2,6.6,5.2,.3,.3,'pien')
        for i,dl in enumerate((2.6,3.6,2.9,1.4,3.2,2.2,1.)): g.b(-1.6+i*.72,.05,6.6-dl,.7,.14,dl,'krem' if i%3 else 'sylw')
        g.b(.6,.2,7.8,.1,.1,.9,'pien'); g.b(1.2,.2,8.1,1.2,.1,.6,'czer')
        g.b(-2.3,.2,.3,1.1,1.1,.9,'skrzynia'); g.b(-2.2,.2,1.2,.6,.6,.3,'mechj'); g.b(3.2,-.3,1.7,1.2,.8,.22,'mechj')
def chatka(g,x,y):                            # chatka na palach: krzywy dach z trzciny, okno świeci, pod spodem woda
    g.obj()
    for a in(-1,1):
        for b in(-1,1): g.b(x+a*2.4,y+b*1.9,-1,.5,.5,3.2,'pien'); g.b(x+a*2.4,y+b*1.9,-.4,.8,.8,.3,'mechj')
    g.b(x,y,2.,6.2,5.2,.35,'wieko')
    for i in range(4): g.b(x-2.7+i*1.8,y-2.5,2.35,.2,.2,.9,'pien')
    g.b(x,y-2.5,3.15,5.8,.2,.2,'pien')
    g.b(x-.2,y+.5,2.35,4.6,3.6,3.1,'skrzynia')
    for z in(2.9,3.9,4.9): g.b(x-.2,y+.5,z,4.7,3.7,.16,'pien')
    g.b(x-1.1,y-1.35,2.35,1.2,.2,2.1,'l2blotoc'); g.b(x+1.1,y-1.36,3.3,1.3,.2,1.2,'wieko'); g.b(x+1.1,y-1.48,3.45,1.,.12,.9,'swiatlo','glow'); g.b(x+1.1,y-1.56,3.45,.14,.1,.9,'pien')
    g.b(x+2.16,y+.6,3.4,.12,1.1,1.,'swiatlo','glow'); g.b(x+2.24,y+.6,3.4,.1,.14,1.,'pien')
    for i in range(6): k=1-i/6.; g.b(x-.2+(i%2)*.1,y+.5,5.3+i*.5,5.9-.25*i,.9+4.4*k,.62,'skoraj' if i%2 else 'karton')
    for i in range(5): g.b(x-2.6+i*1.2,y-2.05,4.7-.2*(i%2),.5,.3,.9,'karton')
    g.b(x+1.4,y+1.2,6.6,.9,.9,2.6,'skala'); g.b(x+1.4,y+1.2,9.2,1.2,1.2,.3,'skalaj')
    g.b(x-2.9,y-2.4,4.6,.1,.1,.6,'tusz'); lampion(g,x-2.9,y-2.4,3.8,5.)
    for i in range(3): g.b(x+2.95,y-1.4+i*.8,4.4,.06,.06,.5,'tusz'); g.b(x+2.95,y-1.4+i*.8,3.7,.16,.36,.8,'stalj' if i%2 else 'niebj')
    g.b(x-3.6,y-1.2,-.5,.2,.2,3.4,'pien'); g.b(x-3.6,y-.2,-.5,.2,.2,3.4,'pien')
    for i in range(5): g.b(x-3.6,y-.7,.1+i*.55,.2,1.1,.16,'wieko')
def wielka(g,x,y):                            # stara wierzba: pień jak wieża, dziupla świeci, liście wiszą kurtyną
    g.obj()
    for i in range(9): u,v=srub(i*.7+.2,2.4+.5*(i%2)); g.b(x+u,y+v,0,1.3,1.3,.7+.5*(i%3),'l2kora'); g.b(x+u*.72,y+v*.72,0,1.2,1.2,1.7,'l2kora')
    for i,(r,o) in enumerate(((3.6,0),(3.2,.2),(3.,.5),(3.,.7),(3.2,.6))): g.b(x+o,y,i*1.5,r,r*.7,1.6,'l2kora'); g.b(x+o,y,i*1.5,r*.7,r,1.6,'l2kora')
    g.b(x+.2,y-1.7,1.6,1.5,.3,2.2,'tusz'); g.b(x+.2,y-1.8,1.4,1.8,.3,.3,'pien'); g.b(x+.2,y-1.86,2.1,.8,.14,1.,'swiatlo','glow'); g.swiatlo(x+.2,y-3.4,4.)
    for r,z,k in((9.6,6.6,'l2liscc'),(11.,7.5,'l2lisc'),(9.4,8.5,'l2lisc'),(7.,9.4,'l2lisc'),(4.4,10.2,'l2lisc')): g.b(x+.5,y,z,r,r*.55,.9,k); g.b(x+.5,y,z,r*.55,r,.95,k); g.b(x+.5,y,z,r*.8,r*.8,1.,k)
    for i in range(34):
        a=i/34*2*pi; u,v=srub(a,5.1+.45*(i%2)); dl=(2.6,4.2,3.2,5.,3.6,4.6)[i%6]; g.b(x+.5+u,y+v,7.7-dl,.62,.62,dl,('l2lisc','l2liscc','l2lisc','mechj')[i%4])
    for i in range(5): u,v=srub(i*1.3+.4,4.2); g.b(x+.5+u,y+v,5.2,.08,.08,1.4,'tusz'); lampion(g,x+.5+u,y+v,4.6,3.2)
def kepa(g,x,y,k=1.):                          # sucha kępa: płaska, więc nie zatrzymuje, ale wystaje ponad wodę
    g.typ(.12)
    for u,v,r,q,z,c in((0,0,5.6,3.6,.1,'l2skor'),(0,0,3.6,5.6,.09,'l2skor'),(0,0,4.7,4.7,.11,'l2skor'),(.2,.1,4.6,3.,.2,'l2skorj'),(-.1,-.2,3.,4.7,.19,'l2skorj'),(0,0,3.9,3.9,.21,'l2skorj'),(-.6,.5,2.2,1.4,.27,'mechj'),(.8,-.7,1.6,1.8,.28,'mechj')): g.b(x+u*k,y+v*k,-.05,r*k,q*k,z+.05,c)
    for i in range(7): u,v=srub(i*.9+g.R()*.5,2.3+g.R()*.4); turzyca(g,x+u*k,y+v*k)
def stojak(g,x,y):                             # suszarnia ryb przy chatce
    g.obj()
    for q in(-1.6,1.6): g.b(x+q,y,0,.3,.3,2.6,'pien')
    g.b(x,y,2.4,3.8,.24,.24,'pien')
    for i,c in enumerate(('stalj','niebj','stalj','roz')): g.b(x-1.2+i*.8,y,2.05,.07,.07,.4,'tusz'); g.b(x-1.2+i*.8,y,1.1,.42,.16,.95,c); g.b(x-1.2+i*.8,y,.85,.6,.16,.28,c)
def beczka(g,x,y,c='l2liscc'):
    g.obj(); g.b(x,y,0,1.3,.8,1.6,'skrzynia'); g.b(x,y,0,.8,1.3,1.6,'skrzynia'); g.b(x,y,0,1.1,1.1,1.62,'skrzynia')
    for z in(.3,1.1): g.b(x,y,z,1.36,.86,.18,'latarnia'); g.b(x,y,z,.86,1.36,.18,'latarnia')
    g.b(x,y,1.62,.8,.8,.1,c)
def skrzynka(g,x,y):
    g.obj(); g.b(x,y,0,1.4,1.4,1.2,'wieko'); [g.b(x,y,z,1.5,1.5,.2,'skrzynia') for z in(0,1.)]
def kotwica(g,x,y):
    g.obj(); g.b(x,y,0,.35,.35,2.6,'skala'); g.b(x,y,2.6,.8,.3,.7,'skala'); g.b(x,y,2.,1.6,.3,.3,'skala'); g.b(x,y,.2,2.6,.35,.4,'skala'); [g.b(x+q*1.3,y,.3,.4,.4,.9,'skala') for q in(-1,1)]
def wielkigrzyb(g,x,y,k):
    g.obj()
    with g.at(x,y,0,0,k):
        g.b(0,0,0,.9,.9,2.3,'krem'); g.b(0,0,2.1,3.2,2.2,.6,'fioletc'); g.b(0,0,2.1,2.2,3.2,.62,'fioletc'); g.b(0,0,2.7,2.4,2.4,.5,'fiolet'); g.b(0,0,3.2,1.4,1.4,.35,'fiolet')
        for u,v,z in((1.2,-.9,2.4),(-.3,-1.5,2.35),(.5,-.5,3.05),(-.7,.3,3.05)): g.b(u,v,z,.45,.45,.24,'l2sluz','glow')
    g.swiatlo(x,y,2.6*k)
def jajo(g,x,y,k=1.): g.obj(); g.b(x,y,0,1.1*k,1.1*k,.8*k,'krem'); g.b(x,y,.7*k,.8*k,.8*k,.5*k,'papier'); g.b(x+.3*k,y-.5*k,.3*k,.3*k,.12*k,.3*k,'l2skorj')
def stos(g,x,y,l):                             # rzeczy ustawione obok siebie: l = [(du, dv, funkcja)]
    for u,v,f in l:
        if g.wolne(x+u,y+v,.7): f(g,x+u,y+v); g.zajmij(x+u,y+v,.9)
def drobne(g):
    M=g.miejsca('M')[0]
    lodka(g,*w_(g,(27.4,5.1))); chatka(g,*w_(g,(17.2,18.9))); wielka(g,*w_(g,WIERZBA))
    for q in KEPY: x,y=w_(g,q); kepa(g,x,y); g.zajmij(x,y,2.6)
    # kładki: słupki z liną po bokach
    for i,j in U.gdzie('='):
        x,y=g.kratka(i,j)
        for a,b in((1,0),(-1,0),(0,1),(0,-1)):
            if U.z[j-b][i+a]!='~': continue
            g.obj(.3)
            for q in(-1.5,1.5): g.b(x+a*1.95+(q if b else 0),y+b*1.95+(q if a else 0),-.5,.3,.3,1.5+.3*g.R(),'pien')
            if g.R()<.75: g.b(x+a*1.95,y+b*1.95,.72,3.9 if b else .1,3.9 if a else .1,.12,'skoraj')
    # polany: każda ma swoje rzeczy
    P=lambda i,j:g.kratka(i,j)
    stos(g,*P(20.6,18.8),[(0,0,stojak),(-3.4,1.6,beczka),(-4.4,.2,skrzynka)]); stos(g,*P(13.4,20.4),[(0,0,skrzynka),(1.2,1.2,beczka),(-1,1.6,skrzynka)])
    stos(g,*P(24.4,6.6),[(0,0,kotwica),(3,-1,skrzynka)]); stos(g,*P(30.6,3.6),[(0,0,beczka),(1.8,.6,skrzynka),(.6,-1.8,beczka)]); stos(g,*P(33.4,6.),[(0,0,beczka)])
    for q,k in(((26.2,14),1.),((30.4,11.2),.8),((24.6,11.8),.7),((31.6,13.6),.9),((33.6,13.4),.7),((8.6,10.6),.7),((22,7.6),.7)):
        x,y=w_(g,q)
        if g.wolne(x,y,1.): wielkigrzyb(g,x,y,k); g.zajmij(x,y,1.4)
    # brzeg wyspy bossa: ości, skorupki jaj i zaostrzone kołki
    for q in((25.4,19),(30.2,22.),(36,18.6)):
        x,y=w_(g,q)
        if g.wolne(x,y,.8): jajo(g,x,y); jajo(g,x+1.1,y+.7,.8); g.zajmij(x,y,1.6)
    for q in((26.2,20.2),(31.6,22.9),(36.4,20.6),(28.6,16.2)):
        x,y=w_(g,q)
        if g.wolne(x,y,1.): g.obj(); g.b(x,y,0,.5,.5,1.5,'papier'); g.b(x+.7,y+.2,0,.4,.4,1.1,'krem'); g.b(x-.7,y-.1,0,.4,.4,.9,'krem'); g.zajmij(x,y,1.2)
    # woda: lilie, wystające pieńki, ogniki
    SX,SY=U.kol*2,U.wier*2; lil=[]
    for _ in range(9000):
        if len(lil)>=150: break
        x,y=math.floor((g.R()*2-1)*SX)+.5,math.floor((g.R()*2-1)*SY)+.5
        if g.litera(x,y)==' ' or not g.podloga(x,y) or not g.wodaTu(x,y) or U.z[int((SY-y)//4)][int((x+SX)//4)]=='=' or any(abs(x-a)+abs(y-b)<1.8 for a,b in lil): continue
        r=g.R(); lil.append((x,y))
        if r<.72: g.lilia(x,y,g.los(['l2skorj','l2lisc','l2skorj']),g.los([None,None,'roz','papier','fioletj']))
        elif r<.86: g.obj(.3); g.b(x,y,-.45,.6,.6,.7+g.R()*.8,'l2kora'); g.b(x,y,.2,.4,.4,.12,'mechj')
        elif r<.93: palki(g,x,y,1.8,5)
        else: ognik(g,x,y,1.3+g.R(),.9)
    for q in((26.4,11.6),(29.5,13.6),(31.4,11.2),(24.6,12.2),(17.2,11.4),(19.6,13.6),(33.4,3.2),(36.8,6),(2.6,20.6),(13.6,22.6),(9.6,20.6),(36.6,9.4)):
        x,y=w_(g,q); ognik(g,x,y,1.5+g.R()*.8,1.1)
    for q in((8.4,7.4),(20.4,3.4),(14.4,8),(22.4,7.4),(29.6,9.3),(3.4,8.6),(8.6,14.6),(18.8,17.4),(22.6,19.4),(24.6,21.4),(29.2,15.2),(31.8,15.4)):
        x,y=w_(g,q)
        if g.wolne(x,y,.7): g.obj(); g.b(x,y,0,.42,.42,2.6,'pien'); g.b(x+.45,y,2.4,1.1,.3,.24,'pien'); g.b(x+.8,y,2.1,.08,.08,.35,'tusz'); lampion(g,x+.8,y,1.3,3.8); g.zajmij(x,y,1.)
    nieb=lambda x,y:g.litera(x,y)!='m' and not pokladka(x,y)
    g.rozrzuc(12,lambda g,x,y:g.kloda(x,y,g.los([3.,4.]),g.los([0,30,-30,90])),2.,5,nieb)
    g.rozrzuc(16,lambda g,x,y:g.pniak(x,y,g.los([.8,1.])),1.,4,nieb)
    g.rozrzuc(20,lambda g,x,y:omszaly(g,x,y,2),1.1,4,nieb)
    g.rozrzuc(22,lambda g,x,y:krzak(g,x,y,1.4),1.2,4,nieb)
    g.rozrzuc(16,lambda g,x,y:g.grzyb(x,y,g.los([.6,.8,.5]),g.los(['fiolet','fioletc','kosz']),'l2sluz'),1.,4,nieb)
    g.rozrzuc(120,lambda g,x,y:palki(g,x,y,2.,5),.7,.8,lambda x,y:not pokladka(x,y) and any(g.wodaTu(x+a,y+b) for a,b in((2,0),(-2,0),(0,2),(0,-2))))
    g.rozrzuc(230,lambda g,x,y:turzyca(g,x,y),.4,.5,lambda x,y:g.odSzlaku(x,y)>1.6 and not pokladka(x,y))
    g.rozrzuc(46,lambda g,x,y:g.paproc(x,y,.9,'l2liscc'),.7,1.2,nieb)
    g.rozrzuc(40,lambda g,x,y:g.kwiat(x,y,g.los(['fioletj','papier','niebj'])),.4,1.5,lambda x,y:not pokladka(x,y))
BIOM=dict(ziemia=ziemia,spod=spod,woda=['l2woda','l2woda','l2woda','l2wodaj'],brzegwody=brzeg,wejscie=wejscie,drobne=drobne,fuga='l2blotoc',kreska='l2liscc',rozstaw=4.,
 drzewa=[(4,wierzba),(1.6,suche),(1.6,cypr)],niskie=[(4,krzak),(1.4,omszaly),(1.2,korzen),(1.6,lambda g,x,y,h:palki(g,x,y,min(h,2.),6))])
WIDOK=(18,14)
if __name__=='__main__': U.sprawdz(); print('grup',sum(len(U.gdzie(z)) for z in KTO),'potworów',sum(len(U.gdzie(z))*n for z,n in KTO.items()),'suchych kratek',sum(c not in' ~' for r in U.z for c in r)); U.zapisz(KLIENT+'/UkladLas2.luau')
