# Karawan: baza strefy pustynnej o zmierzchu. Na środku ognisko na dywanach, dookoła kram z wozu, namiot zaklinacza, wodopój z palmami, odpoczywające wielbłądy i plac treningowy; tylnym skrajem biegnie droga, na której stoi wóz (rysuje go gra: Woz.luau).
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad(28,21)   # świat: x od -56 do 56, y od -42 do 42; kratka (i,j) to x=i*4-54, y=40-j*4
U.pole('b',13,10.6,6.6,5,2.8); U.pole('a',7.2,14.2,2.4,2.2,2.8); U.sciezka('a',[(8,13),(9,12)],3,szlak=False)
U.sciezka('c',[(11,5.6),(24,5.6)],3,szlak=False); U.pole('d',21.6,14.2,3.1,3.1,2.8); U.sciezka('d',[(18,12),(19,13)],3,szlak=False); U.pole('b',11.4,16.4,2.6,1.6,2.6)
U.woda(11.4,16.7,1.6,.7)
U.droga([(11,5.6),(24.6,5.6)]); U.droga([(7.4,14.3),(9.6,12.4),(11.6,11.4)]); U.droga([(15.4,11.4),(18.4,12.4),(21,14)]); U.droga([(14.6,9.4),(15.5,7)])
U.daj('S',7,14)
WIDOK=(14,10); ZIARNO=19
if __name__=='__main__':
    U.sprawdz(baza=True); U.zapisz(KLIENT+'/UkladKarawan.luau')
else:
    from swiat import M
    from mathutils import Matrix
    FX,FY=0,-4                              # ognisko; płomienie dokłada Karawan.luau
    class pochyl:                           # klocek pochylony: obrót wokół osi y (kat) i x (kx) w miejscu x,y,z
        def __init__(s,x,y,z,kat=0,kx=0): s.m=Matrix.Translation((x,y,z))@Matrix.Rotation(math.radians(kat),4,'Y')@Matrix.Rotation(math.radians(kx),4,'X')
        def __enter__(s): M.append(M[-1]@s.m)
        def __exit__(s,*a): M.pop()
    fala=lambda g,x,y: math.sin(x*.42+y*.9+2.2*g.szum(x,y))
    def ziemia(g,x,y):
        if 13.6<y+.5*g.szum(x,y)<21.4 and x>-13:           # droga karawan: dwie koleiny
            return ('kkolej' if abs(abs(y-17.4)-2.6)<.75 else 'kdroga',.1)
        d=math.hypot(x-FX,y-FY)+.8*g.szum(x,y)
        if d<4.2 or g.odSzlaku(x,y)<1.5: return 'kdroga',.1
        if 5.<math.hypot(x-32.4,(y+17)*1.05)+.5*g.szum(x,y)<6.6: return 'kdroga',.1
        if g.wodaTu(x+2,y) or g.wodaTu(x-2,y) or g.wodaTu(x,y+2) or g.wodaTu(x,y-2) if abs(x+8)<14 and y<-18 else False: return 'ktrawa',.1
        return ('kpiasek' if fala(g,x,y)>-.25 else 'kpiasekc',0.)
    spod=lambda g,x,y:'kpiasekc' if fala(g,x,y)>.1 else 'kpiasekd'
    def palma(g,x,y,h=5.,k=1.,kr=.9):
        g.obj(); u=v=0
        for i in range(int(h/.7)): g.b(x+u,y+v,i*.7,.62-.02*i,.62-.02*i,.78,'ppien' if i%2 else 'wieko'); u+=.09*kr; v-=.05*kr
        z=int(h/.7)*.7; x+=u; y+=v
        for n,a in enumerate(range(0,360,45)):
            with g.at(x,y,z,a+12):
                for i,(q,dz) in enumerate(((.7,.1),(1.5,.12),(2.2,-.25),(2.8,-.8))): g.b(q*k,0,dz*k,.95*k,(.95-.17*i)*k,.24,'ppalma' if (n+i)%2 else 'ppalmac')
        g.b(x,y,z+.1,.8,.8,.35,'ppalma')
        for a,b in((.35,.3),(-.35,-.2),(.2,-.4)): g.b(x+a,y+b,z-.35,.4,.4,.42,'wieko')
    def kaktus(g,x,y,h=2.6,k=1.):
        g.obj(); g.b(x,y,0,.8*k,.8*k,h,'ppalmac'); g.b(x,y,h,.55*k,.55*k,.2,'ppalma')
        for q,z,w in((-1,.4,.9),(1,.55,.7)):
            g.b(x+q*.7*k,y,h*z,.8*k,.5*k,.45,'ppalmac'); g.b(x+q*1.05*k,y,h*z,.46*k,.46*k,w*k+.3,'ppalma')
        g.b(x,y-.1,h+.2,.3,.3,.2,'roz')
    def skala(g,x,y,k=1.):
        g.obj()
        for z,w,d,c in((0,2.3,1.9,'kskalac'),(.7,2.,1.7,'kskala'),(1.3,1.6,1.5,'kskalaj'),(1.9,1.,1.,'kskala')): g.b(x+.12*z*k,y,z*k,w*k,d*k,.72*k,c)
        g.b(x-1.4*k,y-.6*k,0,.8*k,.7*k,.6*k,'kskala')
    def iglica(g,x,y,h=7,k=1.):
        g.obj(); n=int(h/.8)
        for i in range(n): w=(2.6-1.7*i/n+.35*((i*5)%3==0))*k; g.b(x+.1*((i*3)%4-1.5),y,i*.8,w,w*.86,.82,('kskala','kskalaj','kskalac')[i%3])
    def krzaczek(g,x,y,k=1.):
        g.obj(.3)
        for a in range(0,360,50):
            with g.at(x,y,0,a+g.R()*20): g.b(.4*k,0,.05,.7*k,.14*k,.12,'ksucha'); g.b(.75*k,0,.2*k,.4*k,.12*k,.3*k,'ksucha')
    DZ=[(2.6,lambda g,x,y,h:skala(g,x,y,min(h/2.7,g.los([1.6,2.,2.4])))),(1.6,lambda g,x,y,h:iglica(g,x,y,min(h,g.los([6,8,10])),g.los([1.,1.2]))),(1.5,lambda g,x,y,h:palma(g,x,y,min(h-1.4,g.los([4.6,5.6,6.4])),1.05,g.los([-1,1]))),(.8,lambda g,x,y,h:kaktus(g,x,y,min(h-.8,3.4),1.2))]
    NI=[(3,lambda g,x,y,h:skala(g,x,y,min(h/2.7,g.los([.6,.8,.95])))),(1.4,lambda g,x,y,h:kaktus(g,x,y,min(h,1.7),.7)),(2.4,lambda g,x,y,h:krzaczek(g,x,y,1.1)),(.5,lambda g,x,y,h:(g.obj(.3),g.b(x,y,0,.9,.6,.5,'pkosc'),g.b(x+.2,y-.32,.2,.16,.05,.16,'tusz'),g.b(x-.2,y-.32,.2,.16,.05,.16,'tusz')))]
    def dywan(g,x,y,rot,w,d,a='ppurpura',b='pindygo',c='zloto'):
        g.typ(.12)
        with g.at(x,y,0,rot):
            g.b(0,0,0,w,d,.05,a); g.b(0,0,.05,w-.7,d-.7,.02,c); g.b(0,0,.07,w-.95,d-.95,.02,b); g.b(0,0,.09,w*.4,d*.4,.02,a); g.b(0,0,.11,w*.18,d*.18,.02,c)
            for q in(-1,1):
                for i in range(int(d/.5)): g.b(q*(w/2+.14),-d/2+.25+i*.5,0,.28,.16,.04,'krem')
    def poducha(g,x,y,c,k=1.,z=0): g.obj(); g.b(x,y,z,1.7*k,1.5*k,.34*k,c); g.b(x,y,z+.08,1.9*k,1.3*k,.2*k,c); g.b(x,y,z+.34*k,.3*k,.3*k,.06,'zloto')
    def slup(g,x,y,h=6.6): g.obj(); g.b(x,y,0,.8,.8,.4,'kskala'); g.b(x,y,.3,.34,.34,h-.3,'wieko'); g.b(x,y,h,.55,.55,.3,'zloto')
    def kolo(g,x,y,r):                      # koło wozu w płaszczyźnie xz
        for i in range(8):
            with pochyl(x,y,r,i*45): g.b(0,0,r*.74,r*.86,.4,r*.26,'wieko' if i%2 else 'kwozd')
        for i in range(4):
            with pochyl(x,y,r,i*45): g.b(0,0,-r*.8,.22,.28,r*1.6,'zlotoc')
        g.b(x,y-.06,r-.3,.6,.56,.6,'zloto')
    def kram(g,x,y):                        # wóz sklepikarza z opuszczoną klapą: lada na wysokości 1.6, kot stoi z tyłu (y+2.35), nad nim daszek w pasy
        g.obj(); g.b(x,y,0,7.4,1.9,1.36,'kwoz')
        for q in(-3,-1.5,0,1.5,3): g.b(x+q,y-.98,.1,.12,.06,1.2,'kwozc')
        g.b(x,y,1.36,8.,2.3,.24,'wieko'); g.b(x,y-1.1,1.1,7.7,.12,.3,'zloto')
        g.b(x,y-1.05,.2,3.6,.08,.86,'papier')
        for q in(-3.3,3.3): kolo(g,x+q,y-1.3,.95)
        g.obj()
        for q in(-4.1,4.1): g.b(x+q,y+4.3,0,.4,.4,6.4,'wieko'); g.b(x+q,y+.9,0,.36,.36,5.4,'wieko')
        with pochyl(x,y+2.6,5.8,0,13):
            for i in range(9): g.b(-4+i,0,0,1.,4.4,.18,'ppurpura' if i%2 else 'krem')
            for i in range(9): g.b(-4+i,-2.15,-.42 if i%2 else -.5,.98,.14,.5,'ppurpura' if i%2 else 'krem')
        g.obj(); g.b(x,y+4.6,0,7.6,.3,4.4,'kwozc')
        for z in(1.6,3.): g.b(x,y+4.2,z,7.2,.8,.16,'wieko')
        for i,c in enumerate(('pturkus','czer','zloto','pindygoj','krem','pturkusj','ppurpura')): g.b(x-3+i,y+4.1,1.76,.56,.5,.6+.25*(i%3),c); g.b(x-3+i*1.02,y+4.1,3.16,.5,.5,.5+.2*(i%2),('krem','pindygo','czerc','zlotoc','pturkus','roz','pterak')[i])
        g.obj()                              # dzbany i worki z przyprawami obok
        for u,v,c in((5.6,3.,'pterak'),(6.6,1.9,'pterakj')):
            for z,w in((0,1.),(.4,1.5),(1.,1.6),(1.6,1.),(2.,.8)): g.b(x+u,y+v,z,w,w*.8,.5,c); g.b(x+u,y+v,z,w*.8,w,.5,c)
            g.b(x+u,y+v,2.4,1.1,1.1,.2,c); g.b(x+u,y+v,2.6,.7,.7,.02,'tusz')
        for u,v,c in((-5.6,2.6,'czerj'),(-6.3,1.,'zloto'),(-5.2,.2,'ppalma')): g.b(x+u,y+v,0,1.5,1.3,1.1,'krem'); g.b(x+u,y+v,1.1,1.2,1.,.3,c); g.b(x+u,y+v,1.4,.6,.5,.2,c)
    def namiot(g,x,y,rot,r,h,k1,k2):         # okrągły namiot: ośmiokątny dach ze spadkiem i frędzlami, wejście na -y
        g.obj()
        with g.at(x,y,0,rot):
            for n,(w,d) in enumerate(((2*r,r),(r,2*r),(1.62*r,1.62*r))): g.b(0,0,0,w,d,h*.46,k1 if n<2 else k2)
            g.b(0,-r-.02,0,r*.8,.12,h*.44,'tusz')
            for q in(-1,1): g.b(q*r*.5,-r-.1,0,r*.3,.2,h*.45,'zlotoc'); g.b(q*r*.42,-r-.16,h*.2,r*.22,.2,.24,'zloto')
            n=7
            for i in range(n):
                q=1.12-i*(1.08/n); z=h*.46+i*h*.54/n; k=k1 if i%2 else k2
                for w,d in((2*r*q,r*q),(r*q,2*r*q),(1.6*r*q,1.6*r*q)): g.b(0,0,z,w,d,h*.54/n+.02,k)
            for i in range(8):
                a=i*math.pi/4+.39; g.b(1.1*r*math.cos(a),1.1*r*math.sin(a),h*.38,.3,.3,h*.1,'zloto')
            g.b(0,0,h,.3,.3,1.1,'wieko'); g.b(0,0,h+1.,.6,.6,.5,'zloto')
    def wielblad(g,x,y,rot,c=('kwiel','kwielc','kwielj'),cz='pindygo'):   # leży z podwiniętymi nogami
        g.obj(); a,b,j=c
        with g.at(x,y,0,rot):
            for q in(-1,1): g.b(1.3,q*.8,0,1.7,.6,.6,b); g.b(-1.4,q*.8,0,1.7,.6,.6,b)
            g.b(0,0,.3,4.6,2.,1.6,a); g.b(0,0,1.9,4.,1.6,.4,a)
            for q in(-1.05,1.05): g.b(q,0,2.2,1.5,1.4,.6,a); g.b(q,0,2.8,1.1,1.,.5,a); g.b(q,0,3.2,.6,.6,.3,b)
            g.b(0,0,1.5,1.3,2.16,1.,cz); g.b(0,0,2.3,1.2,1.7,.2,cz)
            for q in(-1,1): g.b(0,q*1.1,1.4,1.5,.08,.24,'zloto')
            g.b(2.6,0,.9,1.1,1.,1.3,a); g.b(3.2,0,1.6,.9,.84,1.6,a); g.b(3.5,0,2.9,1.4,1.1,1.1,a); g.b(4.4,0,2.85,.9,.9,.76,j); g.b(4.88,0,3.2,.08,.5,.16,'kwield')
            for q in(-1,1): g.b(3.3,q*.56,3.8,.3,.26,.5,a); g.b(3.9,q*.57,3.4,.5,.06,.14,'tusz')
            g.b(3.6,0,4.,.6,.7,.3,b); g.b(4.,0,2.8,.16,1.16,1.,'czer'); g.b(-2.4,0,.8,.24,.3,1.1,b)
    def tarcza(g,x,y,r=0):
        g.obj()
        with g.at(x,y,0,r):
            for q in(-1,1): g.b(q*.8,.4,0,.25,.25,2.6,'wieko')
            for z,w,h,c,o in((1.,2.9,1.7,'krem',0),(.6,1.8,2.5,'krem',0),(1.15,2.3,1.4,'pturkus',.12),(.85,1.4,2.,'pturkus',.12),(1.3,1.7,1.1,'krem',.2),(1.05,1.,1.6,'krem',.2),(1.55,.8,.6,'ppurpura',.27)): g.b(0,-o,z,w,.3,h,c)
    def kukla(g,x,y):                       # worek z piaskiem z narysowanym pyszczkiem psa
        g.obj(); g.b(x,y,0,.4,.4,3.4,'pien'); g.b(x,y,3.3,2.2,.3,.3,'pien'); g.b(x,y-.1,1.,1.7,1.4,2.2,'pterakj'); g.b(x,y-.1,1.2,1.4,1.7,1.8,'pterakj'); g.b(x,y-.1,2.6,1.75,1.75,.2,'wieko')
        for q in(-1,1): g.b(x+q*.36,y-.98,2.1,.24,.06,.3,'tusz'); g.b(x+q*.9,y-.1,2.5,.4,.7,.9,'pterakc')
        g.b(x,y-.98,1.7,.4,.06,.26,'tusz')
    def tablica(g,x,y):
        g.obj()
        for q in(-1.8,1.8): g.b(x+q,y,0,.36,.36,4.4,'wieko'); g.b(x+q,y,4.4,.5,.5,.3,'zloto')
        g.b(x,y-.1,1.5,4.2,.24,2.5,'kwoz'); g.b(x,y-.1,1.4,4.4,.32,.2,'zlotoc'); g.b(x,y-.1,3.95,4.4,.32,.2,'zlotoc')
        for u,z,w,h,c in((-1.3,1.9,.9,1.2,'papier'),(-1.25,3.3,.7,.45,'krem'),(-.1,1.8,.95,1.75,'papier'),(1.15,2.6,.9,1.1,'krem'),(1.2,1.75,.7,.6,'papier')): g.b(x+u,y-.25,z,w,.05,h,c)
        for u,z,w,h,c in((-.1,2.4,.2,.75,'czerc'),(-.1,2.1,.2,.2,'czerc'),(-1.3,2.7,.55,.09,'szary'),(-1.35,2.45,.45,.09,'szary'),(1.15,3.3,.5,.09,'szary'),(1.1,3.05,.4,.09,'szary')): g.b(x+u,y-.3,z,w,.04,h,c)
    def lampion(g,x,y,h=2.9,r=4.2):
        g.obj(); g.b(x,y,0,.9,.9,.3,'kskala'); g.b(x,y,.3,.3,.3,h,'latarnia'); g.b(x,y,h+.3,1.,1.,.16,'zlotoc'); g.b(x,y,h+.46,.7,.7,.7,'swiatlo','glow'); g.b(x,y,h+1.16,1.,1.,.2,'zlotoc'); g.b(x,y,h+1.36,.5,.5,.3,'zloto'); g.swiatlo(x,y,r)
    def wejscie(g,x,y):                     # kamienny drogowskaz karawan
        g.obj(); x-=5.4; y+=3.4
        for i,(w,c) in enumerate(((1.8,'kskala'),(1.5,'kskalaj'),(1.3,'kskala'),(1.,'kskalaj'),(.7,'kskala'))): g.b(x,y,i*.62,w,w*.85,.64,c)
        g.b(x,y,3.1,.2,.2,1.6,'wieko'); g.b(x+.8,y,3.9,1.5,.08,.7,'ppurpura'); g.b(x+.7,y-.05,4.1,.4,.06,.3,'zloto')
    def drobne(g):
        # ---------- ognisko, dywany i poduchy ----------
        dywan(g,-4.9,-5.4,96,4.4,3.4); dywan(g,-2.9,.9,40,4.4,3.,'pturkus','ppurpura','krem'); dywan(g,5.6,-2.4,-64,4.6,3.2,'pterak','pindygo','zloto'); dywan(g,2.4,-9.6,8,4.2,2.8,'pindygo','pturkus','zloto')
        g.obj()
        for i in range(12): a=i*math.pi/6; g.b(FX+1.75*math.cos(a),FY+1.75*math.sin(a),0,.74,.74,.42+.12*(i%2),g.los(['kskala','kskalaj']))
        g.zajmij(FX,FY,8.4); g.swiatlo(FX,FY,9)
        for x,y,c in((-3.6,-.2,'czer'),(5.7,-2.3,'pturkus'),(-5.9,-5.,'zlotoc'),(2.6,-10.,'ppurpura'),(-1.4,1.8,'pindygoj'),(7.2,-4.4,'krem')): poducha(g,x,y,c)
        g.obj(); g.b(2.6,-1.,0,.9,.9,.3,'zlotoc'); g.b(2.6,-1.,.3,1.1,.8,.9,'zloto'); g.b(2.6,-1.,.3,.8,1.1,.9,'zloto'); g.b(2.6,-1.,1.2,.5,.5,.3,'zlotoc'); g.b(3.3,-1.,.8,.5,.16,.16,'zloto')   # samowar
        # ---------- kram, namiot zaklinacza, namiot do spania ----------
        kram(g,-8.4,8.6); g.zajmij(-8.4,10,7); g.swiatlo(-8.4,6,5)
        namiot(g,-18.6,.6,0,3.3,6.2,'pindygo','ppurpura'); g.zajmij(-18.6,.6,4.6); dywan(g,-15.4,-5.,10,5.,3.6,'ppurpura','pindygo','zloto'); g.zajmij(-15.4,-5,3.4); g.swiatlo(-16,-4.6,4,'fioletj')
        namiot(g,17.6,4.6,14,3.,5.6,'krem','pterak'); g.zajmij(17.6,4.6,4.4)
        tablica(g,-1.6,14.6); g.zajmij(-1,12,4)
        # ---------- droga: miejsce na wóz, palik i siano ----------
        g.zajmij(9,17.4,10); g.zajmij(21,17.4,7); g.zajmij(31,17.4,6)
        g.obj(); g.b(24.2,14.2,0,3.2,1.2,.9,'wieko'); g.b(24.2,14.2,.9,2.9,1.,.4,'pniebo' if 'pniebo' in g.PAL else 'niebj'); g.zajmij(24.2,14.2,2.4)
        g.obj(); g.b(28.4,13.9,0,2.2,1.4,1.2,'l1siano'); g.b(28.4,13.9,.4,2.3,1.5,.2,'wieko'); g.b(28.2,13.9,1.2,1.4,1.2,.8,'l1siano'); g.zajmij(28.4,14,2)
        # ---------- wielbłądy i hamak między palmami ----------
        wielblad(g,17.4,-4.6,28); g.zajmij(18,-4.4,3.6); wielblad(g,13.4,-15.4,200,('kskalaj','kskala','krem'),'ppurpura'); g.zajmij(13,-15.6,3.6)
        # ---------- plac treningowy ----------
        g.obj(); [g.b(26+q,-8.2,0,.36,.36,3.3,'wieko') for q in(-2.6,2.6)]; g.b(26,-8.3,1.9,5.7,.28,1.5,'kwoz'); g.b(26,-8.3,1.75,5.9,.36,.2,'zlotoc'); g.b(26,-8.3,3.3,5.9,.36,.2,'zlotoc'); g.zajmij(26,-8.2,3)
        tarcza(g,31.6,-7.4,4); tarcza(g,39.8,-10.6,-24); kukla(g,42,-17); kukla(g,24.4,-22); g.zajmij(32.4,-17,8)
        g.typ(.12)
        for u,v,w,d in((0,-.5,2.4,1.6),(0,-.6,1.5,2.),(-1.7,.7,.8,1.1),(-.62,1.5,.85,1.2),(.62,1.5,.85,1.2),(1.7,.7,.8,1.1)): g.b(32.4+u*1.1,-17+v*1.1,0,w*1.1,d*1.1,.03,'krem')
        # ---------- wodopój ----------
        for x,y,h,kr in((-17.6,-23.4,6.4,1),(-2.4,-29.6,5.,-1),(-15.4,-31.4,5.4,-1),(-1.6,-21.4,4.6,1)): palma(g,x,y,h,1.1,kr); g.zajmij(x,y,1.6)
        for x,y in((-14.8,-25.2),(-13.8,-30.6),(-3.6,-28.),(-9.,-31.4)): g.trzcina(x,y,1.1)
        for x,y,k in((-11.4,-27.4,'papier'),(-9.6,-28.8,'roz'),(-6.6,-27.6,None)): g.lilia(x,y,'ppalma',k)
        g.obj(); g.b(-9.4,-21.4,0,1.7,1.5,.4,'czer'); g.b(-9.4,-21.4,.08,1.9,1.3,.24,'czer'); g.obj(); g.b(-6.9,-21.,0,1.,1.,.9,'pterak'); g.b(-6.9,-21.,.9,1.1,1.1,.12,'pterakc'); g.b(-6.9,-21.,.86,.5,.2,.5,'niebj'); g.zajmij(-8.4,-21.4,3.2)
        # ---------- stosy rzeczy, dywany do trzepania, luneta ----------
        g.obj(); slup(g,-22.4,-9.4,3.4); slup(g,-22.4,-4.,3.4); g.obj(); g.b(-22.4,-6.7,3.3,.24,5.4,.24,'wieko')
        for q,c in((-1.5,'pterak'),(.1,'pturkus'),(1.6,'krem')): g.b(-22.3,-6.7+q,1.3,.16,1.3,2.1,c); g.b(-22.2,-6.7+q,1.6,.1,.9,.3,'zloto')
        g.zajmij(-22.4,-6.7,3.4)
        g.obj(); g.b(10.2,-9.6,0,.4,.4,.2,'wieko')
        for a in(0,120,240):
            with g.at(10.2,-9.6,0,a), pochyl(.42,0,0,-18): g.b(0,0,0,.16,.16,2.5,'wieko')
        with pochyl(10.2,-9.6,2.5,0,-52): g.b(0,0,-1.1,.5,.5,1.7,'zlotoc'); g.b(0,0,.5,.7,.7,1.2,'pindygo'); g.b(0,0,1.6,.8,.8,.16,'zloto')
        g.zajmij(10.2,-9.6,2.2); g.zajmij(-12.4,-8.,2.2)
        for x,y,r in((-24.4,-20.,4.4),(-11.6,-14.6,4.4),(4.8,6.8,4),(20.4,-12.,4.4),(15.4,10.6,3.6),(-19.4,-13.4,3.6),(38.6,13.4,3.6)): lampion(g,x,y,2.7,r); g.zajmij(x,y,1.6)
        for x,y in((-16.6,14.4),(-3.6,6.4),(-14.6,3.2)): slup(g,x,y,6.8); g.zajmij(x,y,1.2)
        slup(g,24.,-7.6,6.6); slup(g,37.,-6.4,6.6)
        g.zajmij(-25,-16,4.4); g.zajmij(-22,-13,2.4); g.zajmij(12,-7,4.8)
        g.rozrzuc(7,lambda g,x,y:skala(g,x,y,g.los([.5,.6])),1.1,3); g.rozrzuc(6,lambda g,x,y:kaktus(g,x,y,g.los([1.3,1.8]),.7),1.,4)
        g.rozrzuc(26,lambda g,x,y:krzaczek(g,x,y,g.los([.8,1.])),.7,1.4,lambda x,y:g.odSzlaku(x,y)>2.4 and not 13<y<22)
        def kamyk(g,x,y): g.obj(.3); g.b(x,y,0,.4,.3,.18,g.los(['kskala','kskalaj','kskalac']))
        g.rozrzuc(90,kamyk,.3,.5)
        def kwiatek(g,x,y): g.kwiat(x,y,g.los(['roz','papier','fioletj']))
        g.rozrzuc(26,kwiatek,.4,.4,lambda x,y:y<-17 and abs(x+8)<13)
    BIOM=dict(ziemia=ziemia,spod=spod,drzewa=DZ,niskie=NI,drobne=drobne,wejscie=wejscie,fuga='kpiasekd',kreska='kpiasekd',rozstaw=4.2,prog=6.2,woda=['kwoda','kwoda','kwodaj'],
        brzegwody=lambda g,x,y:(g.obj(.3),g.b(x,y,0,.96,.96,.18+.14*(g.R()>.6),g.los(['kskala','kskalaj','ppalma']))) if g.R()<.6 else None)
