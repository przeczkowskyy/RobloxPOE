# Wioska: baza strefy średniowiecznej. Na łące przy ognisku rozbiły się koty (namioty, wanna w stogu, kocioł), dookoła stoją chaty pod strzechą, kuźnia, kram, studnia i wiatrak; z lewej świecą wrota, którymi przyleciały, z tyłu brama z ostrokołu na szlak.
# Ruchome rzeczy (płomienie, wrota, śmigła, kury, świnka, dymy) rysuje gra: Wioska.luau.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad(28,21)   # świat: x od -56 do 56, y od -42 do 42; kratka (i,j) to x=i*4-54, y=40-j*4
U.pole('b',13,10.4,7.2,5.4,2.8); U.pole('a',6.4,12.2,3.4,3.1,2.8); U.pole('e',22,8.6,3,2.6,2.8)
U.sciezka('c',[(16,6),(16,3)],3,szlak=False); U.pole('d',21.6,14.2,3.1,3.1,2.8); U.sciezka('d',[(18,12),(19,13)],3,szlak=False); U.pole('b',11.4,16.2,2.8,1.4,2.6)
U.woda(11.4,16.6,1.8,.8)
U.droga([(16,2),(16,6),(14.6,9.4)]); U.droga([(6.2,12.6),(9.2,12.),(11.6,11.4)]); U.droga([(15.4,11.4),(18.4,12.4),(21,14)]); U.droga([(15.6,8),(18.6,8.2),(21.6,8.4)]); U.droga([(14.6,8.6),(11.6,8.4),(8.6,8.2)])
U.daj('S',6,13)
WIDOK=(12,9); ZIARNO=23
if __name__=='__main__':
    U.sprawdz(baza=True); U.zapisz(KLIENT+'/UkladWioska.luau')
else:
    from swiat import M
    from mathutils import Matrix
    FX,FY=0,-4                              # ognisko; płomienie dokłada Wioska.luau
    class pochyl:                           # klocek pochylony: obrót wokół osi y (kat) i x (kx) w miejscu x,y,z
        def __init__(s,x,y,z,kat=0,kx=0): s.m=Matrix.Translation((x,y,z))@Matrix.Rotation(math.radians(kat),4,'Y')@Matrix.Rotation(math.radians(kx),4,'X')
        def __enter__(s): M.append(M[-1]@s.m)
        def __exit__(s,*a): M.pop()
    # domy stoją za podłogą, więc las musi im zrobić miejsce
    DOMY=[(-33,17.4,6.6),(-34,8,6.6),(23,21,7),(37,10,7.5),(-37.5,-8,6),(-5.4,24,6.4),(2,23,4),(-20,17,6)]
    def las(f): return lambda g,x,y,h: None if any((x-a)**2+(y-b)**2<r*r for a,b,r in DOMY) or 6<x<18 and y>18 else f(g,x,y,h)
    fala=lambda g,x,y: math.sin(x*.3+y*.5+1.8*g.szum(x,y))+.5*math.sin(x*.21-y*.34)
    def ziemia(g,x,y):
        s=g.szum(x,y); d=math.hypot(x-FX,y-FY)+.8*s
        if abs(x+13.4)/12.5+abs(y-6.2)/4.6+.12*s<1.16 and y<11.4 or math.hypot(x-14,y-4)+.5*s<4.4: return (('srkamj','srkam','srkam')[(int(x+200)*5+int(y+200)*3)%7%3],.1)    # bruk przed kuźnią, kramem i przy studni
        if d<4.4 or g.odSzlaku(x,y)<1.5: return ('srbloc' if (int(x+200)*3+int(y+200)*7)%11==0 else 'srblo',.1)
        if 5.<math.hypot(x-32.4,(y+17)*1.05)+.5*s<6.6: return 'srblo',.1
        if abs(x-27.4)<4.4 and abs(y-.4)<3.3: return ('srbloc','srblo','srbloc')[(int(x+200)+int(y+200)*2)%3],.12                                                      # chlewik
        if abs(x-29.6)<3.6 and abs(y-9.4)<3. and int(y+200)%2==0: return 'srbloc',.12                                                                                    # grządki
        q=fala(g,x,y); return ('srtraj' if q>.95 else 'srtra' if (int(x+200)//2+int(y+200)//2)%2 else 'srtrac',0.)
    spod=lambda g,x,y:'srzie' if (int(x+200)//2+int(y+200)//2)%2 else 'srziec'
    # ---------- drzewa ----------
    def okr(g,x,y,z,w,h,c): g.b(x,y,z,w,w*.55,h,c); g.b(x,y,z,w*.55,w,h,c); g.b(x,y,z,w*.82,w*.82,h-.01,c)
    def dab(g,x,y,h,k=1.,c=('srziec','srzie','srtrac','srtra')):
        g.obj(); g.b(x,y,0,1.7*k,1.7*k,.4,'srdrec'); g.b(x,y,0,1.1*k,1.1*k,h-3.4,'srdre'); z=h-4.6
        for w,q,i in((3.8,1.1,0),(5.,1.3,0),(4.8,1.1,1),(3.6,.9,2),(2.,.7,3)): okr(g,x+.12*i,y-.1*i,z,w*k,q,c[i]); z+=q-.02
    def topola(g,x,y,h):
        g.obj(); g.b(x,y,0,.8,.8,1.6,'srdre'); n=6
        for i,w in enumerate((1.6,2.4,2.7,2.4,1.8,1.)): okr(g,x,y,1.2+i*(h-1.6)/n,w,(h-1.6)/n+.05,('srziec','srzie')[i%2])
    def jablon(g,x,y,h=5.4,c='srsad'):
        g.obj(); g.b(x,y,0,.9,.9,h-2.6,'srdre'); z=h-3.4
        for w,q,k in((3.2,.9,'srzie'),(4.,1.,'srzie'),(3.2,.9,'srtrac'),(1.8,.6,'srtra')): okr(g,x,y,z,w,q,k); z+=q-.02
        for a in range(7): u=a*2.4; g.b(x+1.75*math.cos(u),y+1.75*math.sin(u),h-3.1+.42*(a%4),.55,.55,.5,c)
    def swierk(g,x,y,h): g.swierk(x,y,h,2.1,('srziec','srzie'),'srdre')
    def krzak(g,x,y,k=1.,kw=None):
        g.obj(); okr(g,x,y,0,2.3*k,.8*k,'srziec'); okr(g,x+.1,y-.05,.78*k,1.6*k,.6*k,'srzie')
        if kw:
            for u,v,z in((.5,-.8,.7),(-.6,-.6,.9),(.2,-.3,1.3),(.9,.1,.8)): g.b(x+u*k,y+v*k,z*k,.3,.3,.3,kw)
    def glaz(g,x,y,k=1.): g.obj(); g.b(x,y,0,1.7*k,1.4*k,.8*k,'srkam'); g.b(x+.2*k,y+.1*k,.8*k,1.1*k,1.*k,.45*k,'srkamj'); g.b(x-1.*k,y-.4*k,0,.7*k,.7*k,.45*k,'srkamc'); g.b(x+.2*k,y+.1*k,1.24*k,.7*k,.6*k,.1,'srzie')
    def siano(g,x,y,k=1.,rot=0):            # snopek
        g.obj()
        with g.at(x,y,0,rot): okr(g,0,0,0,1.5*k,.9*k,'srslo'); okr(g,0,0,.85*k,1.1*k,.24*k,'srher'); okr(g,0,0,1.05*k,1.6*k,.8*k,'srsloj')
    DZ=[(3.2,las(lambda g,x,y,h:dab(g,x,y,min(h,g.los([7.4,8.2,9.])),g.los([.9,1.,1.1])))),(1.5,las(lambda g,x,y,h:topola(g,x,y,min(h,g.los([8.4,9.6,10.6]))))),(1.1,las(lambda g,x,y,h:jablon(g,x,y,min(h,g.los([5.2,6.]))))),(.9,las(lambda g,x,y,h:swierk(g,x,y,min(h,g.los([7,8.4])))))]
    NI=[(4,las(lambda g,x,y,h:krzak(g,x,y,min(h/1.45,g.los([.8,1.,1.1])),g.los([None,None,'papier','srherj','srsad'])))),(1.4,las(lambda g,x,y,h:glaz(g,x,y,min(h/1.4,g.los([.7,.9]))))),(.6,las(lambda g,x,y,h:siano(g,x,y,min(1.,h/1.9)))),(.8,las(lambda g,x,y,h:g.paproc(x,y,1.1,'srzie')))]
    # ---------- domy ----------
    def strzecha(g,w,d,z,rh,ov=.7,cz='srkam'):      # dwuspadowy dach w warstwach, kalenica wzdłuż x; w, d = mury
        D=d/2+ov; a=math.degrees(math.atan2(rh,d/2)); L=math.hypot(D,D*rh/(d/2)); z0=z-ov*rh/(d/2); n=4
        for q in(1,-1):
            for i in range(n):
                e=(i+.5)/n; y=-q*(D-D*e); u=z0+D*rh/(d/2)*e
                with pochyl(0,y,u,0,q*a): g.b(0,-q*.18,-.1+.07*(i%2),w+2*ov+(.3 if i%2 else 0),L/n+.5,.62,('srslo','srsloc')[i%2])
            for i in range(int(w/1.1)+2):             # końce słomy na okapie
                g.b(-(w+2*ov)/2+.5+i*1.1,-q*(D+.05),z0-.34-.16*(i%2),.7,.4,.5,('srsloc','srslo','srsloj')[i%3])
        g.b(0,0,z+rh+.1,w+2*ov+.2,1.,.55,'srsloj')
        for i in range(int(w/1.6)+1): g.b(-(w/2)+.4+i*1.6,0,z+rh+.05,.3,1.5,.7,'srdre')
    def mur(g,w,d,h,rh,t='srtyn',b='srdre'):         # podmurówka, tynk, szczyty i belki
        g.b(0,0,0,w+.4,d+.4,.8,'srkam')
        for i in range(int(w/1.2)): g.b(-w/2+.8+i*1.2,-d/2-.2,.1+.32*(i%2),.8,.1,.3,('srkamj','srkamc')[i%2])
        for i in range(int(d/1.2)): g.b(w/2+.2,-d/2+.8+i*1.2,.1+.32*(i%2),.1,.8,.3,('srkamc','srkamj')[i%2]); g.b(-w/2-.2,-d/2+.8+i*1.2,.1+.32*(i%2),.1,.8,.3,('srkamc','srkamj')[i%2])
        g.b(0,0,.8,w,d,h-.8,t); n=int(rh/.4)
        for i in range(n): g.b(0,0,h+i*.4,w-.1,d*(1-(i+.6)/n),.42,t)
        for q in(-1,1):
            for p in(-1,1): g.b(q*w/2,p*d/2,.8,.46,.46,h-.8,b)
            g.b(0,q*d/2,h-.4,w+.2,.3,.4,b); g.b(q*w/2,0,h-.4,.3,d+.2,.4,b); g.b(q*w/2,0,.8,.24,.36,h+rh-1.4,b); g.b(q*w/2,0,h*.52,.22,d,.3,b)
            for p in(-1,1):
                with pochyl(q*w/2,p*d*.25,.85,0,-p*32): g.b(0,0,0,.2,.28,h*.55,b)
    def okno(g,x,y,z,w=1.3,h=1.2,ok='srgra',kw=True,sw=True):   # na ścianie patrzącej na -y
        g.b(x,y-.05,z,w+.3,.16,h+.3,'srdrec'); g.b(x,y-.1,z+.15,w,.16,h,'swiatlo','glow' if sw else 'plain'); g.b(x,y-.16,z+.15,.14,.16,h,'srdrec'); g.b(x,y-.16,z+.1+h/2,w,.16,.14,'srdrec')
        for q in(-1,1): g.b(x+q*(w/2+.45),y-.1,z,.6,.2,h+.3,ok); g.b(x+q*(w/2+.45),y-.2,z+h*.45,.3,.08,.3,'srtyn')
        if kw:
            g.b(x,y-.4,z-.4,w+.7,.55,.4,'srdre')
            for i in range(4): g.b(x-w/2+i*w/3,y-.45,z,.34,.34,.36,('srherj','srzie','papier','srsad')[i])
    def drzwi(g,x,y,k='srher'):
        g.b(x,y-.05,.8,1.9,.2,2.9,'srdrec'); g.b(x,y-.12,.8,1.5,.2,2.6,k)
        for q in(-.5,0,.5): g.b(x+q,y-.2,.8,.08,.1,2.6,'srdrec')
        for z in(1.3,2.7): g.b(x-.2,y-.24,z,1.1,.1,.2,'srzelc')
        g.b(x+.5,y-.28,1.9,.2,.14,.3,'zloto'); g.b(x,y-.7,0,2.2,1.2,.5,'srkamj'); g.b(x,y-1.4,0,1.8,.7,.24,'srkam')
    def komin(g,x,y,z,h):
        g.b(x,y,z,1.3,1.3,h,'srkam'); g.b(x,y,z+h,1.6,1.6,.4,'srkamj')
        for i in range(int(h/.6)): g.b(x+(.3 if i%2 else -.3),y-.62,z+.1+i*.6,.5,.12,.3,('srkamj','srkamc')[i%2])
    def chata(g,x,y,rot,w=8.4,d=6.,h=4.8,rh=3.,ok='srgra',dr='srher',t='srtyn',sw=True):
        g.obj()
        with g.at(x,y,0,rot):
            mur(g,w,d,h,rh,t); drzwi(g,-w*.12,-d/2,dr); okno(g,w*.27,-d/2,1.5,1.4,1.3,ok,sw=sw); okno(g,-w*.38,-d/2,1.7,.8,1.,ok,False,sw)
            for q in(-1,1):
                with g.at(q*w/2,0,0,q*90): okno(g,-d*.24*q,0,1.6,.9,1.,ok,False,sw); okno(g,0,0,h+.3,.7,.7,ok,False,sw)
            komin(g,-w*.28,d*.22,h+rh*.4,rh*.62+1.3); strzecha(g,w,d,h,rh,.5)
    def beczka(g,x,y,k=1.,w=None):
        okr(g,x,y,0,1.5*k,1.8*k,'srdre')
        for z in(.3,1.2): okr(g,x,y,z*k,1.62*k,.2*k,'srzel')
        okr(g,x,y,1.8*k,1.2*k,.04,w or 'srdrej')
    def worek(g,x,y,c='srtyn',w='srslo'): g.b(x,y,0,1.5,1.3,1.1,c); g.b(x,y,1.1,1.2,1.,.3,w); g.b(x,y,1.4,.6,.5,.2,w)
    def slup(g,x,y,h=6.6): g.obj(); g.b(x,y,0,.8,.8,.4,'srkam'); g.b(x,y,.3,.34,.34,h-.3,'srdre'); g.b(x,y,h,.55,.55,.3,'zloto')
    def pochodnia(g,x,y,r=4.2):              # latarnia na słupku z hakiem
        g.obj(); g.b(x,y,0,.9,.9,.35,'srkam'); g.b(x,y,.35,.34,.34,3.3,'srdre'); g.b(x+.55,y,3.35,1.3,.24,.24,'srdre'); g.b(x+1.,y,3.1,.08,.08,.3,'srzelc'); g.b(x+1.,y,2.96,.8,.8,.16,'srzelc'); g.b(x+1.,y,2.3,.62,.62,.68,'swiatlo','glow'); g.b(x+1.,y,2.16,.8,.8,.16,'srzelc'); g.swiatlo(x+.6,y,r)
    def plot(g,x,y,dl=4.,rot=0):
        g.obj()
        with g.at(x,y,0,rot):
            n=max(2,int(dl/1.3))
            for i in range(n+1): g.b(-dl/2+dl*i/n,0,0,.32,.32,1.4+.16*(i%2),'srdre')
            for z in(.45,1.): g.b(0,-.05,z,dl,.2,.26,'srdrej')
    def kram(g,x,y):                         # lada z desek na beczkach, wierzch na wysokości 1.6; kot stoi z tyłu (y+2.35), nad nim daszek w pasy
        g.obj()
        for q in(-3.,0,3.): okr(g,x+q,y,0,1.7,1.36,'srdre'); okr(g,x+q,y,.3,1.8,.18,'srzel'); okr(g,x+q,y,1.,1.8,.18,'srzel')
        g.b(x,y,1.36,8.2,2.2,.24,'srdrej'); g.b(x,y-1.08,1.06,8.,.12,.36,'srdrec'); g.b(x,y-1.15,.26,4.,.1,.96,'papier')
        for q in(-3.4,-1.2,1.,3.2): g.b(x+q,y-.1,1.6,.1,2.,.01,'srdre')
        g.obj()
        for q in(-4.3,4.3): g.b(x+q,y+4.3,0,.4,.4,6.4,'srdre'); g.b(x+q,y+.9,0,.36,.36,5.4,'srdre'); g.b(x+q,y+.9,5.3,.6,.6,.3,'zloto')
        with pochyl(x,y+2.6,5.8,0,13):
            for i in range(9): g.b(-4+i,0,0,1.,4.4,.18,'srher' if i%2 else 'krem')
            for i in range(9): g.b(-4+i,-2.15,-.42 if i%2 else -.5,.98,.14,.5,'srher' if i%2 else 'krem')
        g.obj(); g.b(x,y+4.6,0,7.8,.3,4.4,'srdrec')
        for z in(1.6,3.): g.b(x,y+4.2,z,7.4,.8,.16,'srdrej')
        for i,c in enumerate(('srgra','srher','zloto','srzie','krem','srgraj','srherj')): g.b(x-3+i,y+4.1,1.76,.56,.5,.6+.25*(i%3),c); g.b(x-3+i*1.02,y+4.1,3.16,.5,.5,.5+.2*(i%2),('krem','srgra','srherc','zlotoc','srzie','srsad','srdrej')[i])
        for i,u in enumerate((-2.4,-.9,2.2)):  # szynka, kiełbasa i pęk czosnku pod daszkiem
            g.b(x+u,y+1.,4.5,.08,.08,.7,'tusz'); g.b(x+u,y+1.,3.7+.2*(i==1),.6 if i!=1 else .3,.5 if i!=1 else .3,.9,('srherj','srher','papier')[i])
        g.obj(); beczka(g,x+5.9,y+2.6); g.obj(); worek(g,x+6.2,y+.6); g.obj(); worek(g,x-5.8,y+2.8,'srsloj','srzie')
        g.b(x-6.4,y+1.2,0,1.6,1.2,.9,'srdrej')
        for i in range(5): g.b(x-6.9+.5*(i%3),y+.95+.5*(i//3),.9,.46,.46,.4,('srher','srherj','srzie')[i%3])
    def kuznia(g,x,y):                       # otwarta szopa: tylny mur, palenisko z kominem, strzecha na wysokich słupach, przed nią kowadło
        g.obj()
        with g.at(x,y,0):
            g.b(0,2.8,0,9.6,.8,5.4,'srkam')
            for i in range(24): g.b(-4.4+(i*7%19)*.48,2.38,.3+(i%9)*.55,.8,.1,.34,('srkamj','srkamc')[i%2])
            for q in(-1,1): g.b(q*4.5,1.2,0,.6,3.6,1.,'srkam'); g.b(q*4.5,-2.7,0,.5,.5,5.4,'srdre'); g.b(q*4.5,-2.7,0,.9,.9,.6,'srkam'); g.b(q*4.5,2.4,0,.5,.5,5.4,'srdre')
            g.b(0,-2.7,5.,9.6,.4,.5,'srdre')
            for q in(-1,1):
                with pochyl(q*4.3,-2.7,4.1,q*-45): g.b(0,0,0,.24,.24,1.5,'srdre')
            strzecha(g,9.6,6.,5.6,2.4,.35)
            g.b(-1.9,1.3,3.4,2.2,2.2,6.,'srkam'); g.b(-1.9,1.3,9.4,2.6,2.6,.5,'srkamj')
            for i in range(9): g.b(-1.9+(.5 if i%2 else -.5),.18,3.8+i*.62,.9,.12,.36,('srkamj','srkamc')[i%2])
        g.obj(); g.b(x-1.9,y+1.2,0,3.4,2.6,1.5,'srkamc'); g.b(x-1.9,y+1.2,1.5,3.6,2.8,.3,'srkamj'); g.b(x-1.9,y+1.,1.7,2.5,1.8,.3,'ogien','glow'); g.b(x-2.3,y+.9,1.95,1.,.8,.3,'swiatlo','glow'); g.b(x-1.2,y+1.3,1.95,.7,.7,.2,'ogienj','glow'); g.b(x-1.9,y-.14,.3,1.6,.1,.8,'ogien','glow'); g.swiatlo(x-1.9,y-1.4,5.,'ogienj')
        g.obj(); u,v=x+1.6,y-4.4; g.b(u,v,0,1.3,1.3,1.,'srdre'); g.b(u,v,.2,1.4,1.4,.2,'srzel'); g.b(u,v,1.,.8,.6,.4,'srzelc'); g.b(u,v,1.35,2.,.8,.45,'srzel'); g.b(u+1.2,v,1.45,.6,.5,.3,'srzel'); g.b(u,v,1.8,1.9,.7,.05,'srzelj'); g.b(u-.2,v,1.85,1.,.24,.14,'ogien','glow')   # kowadło z rozgrzaną sztabą
        g.obj(); beczka(g,x+2.6,y+.6,1.,'niebj')
        for i in range(4): g.b(x+.9+i*.8,y+2.34,3.2-.3*(i%2),.5,.1,.6,'srzelc'); g.b(x+.9+i*.8,y+2.3,3.32-.3*(i%2),.24,.1,.5,'srkam')      # podkowy na murze
        g.obj(); g.b(x+6.,y-3.2,0,.4,.4,3.6,'srdre'); g.b(x+6.,y-3.4,2.4,1.7,.2,1.7,'zloto'); g.b(x+6.,y-3.45,2.55,1.4,.2,1.4,'srgra'); g.b(x+6.,y-3.58,2.7,.24,.1,1.,'srdrej'); g.b(x+6.,y-3.6,3.3,.9,.12,.4,'srzelj')    # szyld z młotem
        g.obj()
        for i in range(3):
            with pochyl(x-5.4+i*.5,y-3.4,0,-10+8*i): g.b(0,0,0,.18,.18,3.4,'srdrej'); g.b(0,0,3.2,.4,.12,.9,'srzelj')                    # włócznie
        g.b(x-4.9,y-3.4,.9,1.8,.3,.24,'srdre'); g.obj(); g.b(x-5.4,y-1.,0,1.6,1.3,1.,'srdrej'); g.b(x-5.4,y-1.,1.,1.3,1.,.3,'tusz'); g.b(x-5.6,y-1.1,1.2,.5,.5,.2,'srzelc')
    def wiatrak(g,x,y):                      # śmigła dokłada gra (os = x, y-3.3, z 9.6)
        g.obj(); okr(g,x,y,0,8.,1.6,'srkam')
        for i in range(14): a=-2.9+i*.24; g.b(x+4.*math.cos(a),y+4.*math.sin(a),.3+.5*(i%2),.7,.7,.4,('srkamj','srkamc')[i%2])
        for i in range(6): okr(g,x,y,1.6+i*1.5,7.-.44*i,1.52,'srtyn' if i%3 else 'srtync')
        okr(g,x,y,4.6,6.5,.3,'srdre'); okr(g,x,y,7.6,5.6,.3,'srdre')
        for i in range(5): okr(g,x,y,10.6+i*.62,6.2-i*1.24,.7,('srslo','srsloc')[i%2])
        g.b(x,y,13.6,.7,.7,.5,'srsloj'); g.b(x,y-2.7,9.2,.9,1.2,.9,'srdrec')
        g.b(x,y-3.5,1.6,2.,.3,2.9,'srdrec'); g.b(x,y-3.6,1.6,1.6,.3,2.6,'srgra'); g.b(x,y-4.4,0,2.6,1.6,.8,'srkamj'); g.b(x,y-4.1,.8,2.2,1.,.8,'srkam')
        with g.at(x,y-3.02,0): okno(g,0,0,6.,1.,1.1,'srgra',False)
        with g.at(x+3.05,y,0,90): okno(g,0,0,5.4,1.,1.1,'srgra',False)
        g.b(x+3.6,y-3.,0,1.5,1.3,1.1,'srtyn'); g.b(x+3.6,y-3.,1.1,1.1,.9,.4,'papier'); g.b(x+5.,y-2.2,0,1.5,1.3,1.1,'srtyn'); g.b(x+5.,y-2.2,1.1,1.1,.9,.4,'papier')
    def studnia(g,x,y):
        g.obj(); okr(g,x,y,0,3.4,1.3,'srkam')
        for i in range(12): a=i*math.pi/6; g.b(x+1.5*math.cos(a),y+1.5*math.sin(a),.2+.45*(i%2),.7,.7,.4,('srkamj','srkamc')[i%2])
        okr(g,x,y,1.3,3.6,.24,'srkamj'); okr(g,x,y,1.5,2.4,.06,'tusz')
        for q in(-1,1): g.b(x+q*1.6,y,1.4,.36,.36,3.8,'srdre')
        g.b(x,y,3.4,3.6,.34,.34,'srdre'); g.b(x+2.1,y,3.3,.24,.24,.6,'srzelc'); g.b(x+2.1,y-.4,3.2,.2,1.,.2,'srzelc'); okr(g,x,y,3.32,.9,.5,'srtyn')
        g.b(x-.1,y,2.2,.08,.08,1.2,'tusz'); okr(g,x-.1,y,1.7,.8,.7,'srdrej'); okr(g,x-.1,y,2.1,.86,.16,'srzel')
        with g.at(x,y,0): strzecha(g,3.8,2.4,5.1,1.4,.35)
    def palisada(g,x,y,n,krok=1.05,rot=0):
        g.obj()
        with g.at(x,y,0,rot):
            for i in range(n):
                q=i*krok; h=4.6+.5*(i%2)+.2*(i%3); g.b(q,0,0,1.,1.,h,('srdre','srdrej')[i%2]); g.b(q,0,h,.7,.7,.4,'srdrej'); g.b(q,0,h+.4,.36,.36,.4,'srdrej')
            g.b((n-1)*krok/2,-.5,2.6,n*krok,.24,.4,'srdrec')
    def brama(g,x,y):                       # dwie wieżyczki, belka z herbem i deska z napisem na łańcuchach
        for q in(-1,1):
            g.obj(); u=x+q*6.; g.b(u,y,0,3.4,3.4,1.2,'srkamc'); g.b(u,y,1.2,3.,3.,7.,'srkam')
            for i in range(11): g.b(u+((i*5)%7-3)*.36,y-1.52,1.6+i*.56,.8,.1,.36,('srkamj','srkamc')[i%2]); g.b(u+1.52,y+((i*3)%7-3)*.36,1.4+i*.56,.1,.8,.36,('srkamc','srkamj')[i%2])
            g.b(u,y,8.2,3.8,3.8,.6,'srkamj')
            for a in(-1,0,1):
                for p in(-1,1): g.b(u+a*1.5,y+p*1.5,8.8,.8,.8,.8,'srkamj'); g.b(u+p*1.5,y+a*1.5,8.8,.8,.8,.8,'srkamj')
            g.b(u,y,8.8,.24,.24,4.2,'srdre'); g.b(u+1.2,y,11.4,2.2,.14,1.5,'srher' if q<0 else 'srgra'); g.b(u+2.6,y,11.7,.7,.14,.8,'srher' if q<0 else 'srgra'); g.b(u+1.1,y-.1,11.8,.7,.1,.7,'zloto')
            g.b(u,y-1.9,5.,.2,.8,.2,'srzelc'); g.b(u,y-2.2,3.9,.8,.8,.18,'srzelc'); g.b(u,y-2.2,4.08,.6,.6,.8,'swiatlo','glow'); g.b(u,y-2.2,4.88,.9,.9,.2,'srzelc'); g.swiatlo(u,y-3.,4.5)
        g.obj(); g.b(x,y,7.,9.2,1.4,1.2,'srdre'); g.b(x,y-.75,6.9,9.2,.16,.24,'srdrec')
        for q in(-3,-1.5,0,1.5,3): g.b(x+q,y-.74,7.4,.34,.14,.6,'srdrej')
        for q in(-3.,3.): g.b(x+q,y-.5,6.4,.14,.14,.8,'tusz')
        g.obj(); g.b(x,y-.5,4.6,8.4,.34,1.8,'srdrej'); g.b(x,y-.5,4.44,8.6,.44,.24,'srdrec'); g.b(x,y-.5,6.3,8.6,.44,.24,'srdrec')
        palisada(g,x-15.6,y+.6,8); palisada(g,x+8.6,y+.6,7)
    def tablica(g,x,y):
        g.obj()
        for q in(-1.8,1.8): g.b(x+q,y,0,.4,.4,4.5,'srdre')
        g.b(x,y-.1,1.5,4.2,.24,2.5,'srdrej'); g.b(x,y-.1,1.4,4.4,.32,.2,'srdre'); g.b(x,y-.1,3.95,4.4,.32,.2,'srdre')
        with g.at(x,y,0): strzecha(g,4.2,1.2,4.4,.9,.35)
        for u,z,w,h,c in((-1.3,1.9,.9,1.2,'papier'),(-1.25,3.3,.7,.45,'krem'),(-.1,1.8,.95,1.75,'papier'),(1.15,2.6,.9,1.1,'krem'),(1.2,1.75,.7,.6,'papier')): g.b(x+u,y-.25,z,w,.05,h,c)
        for u,z,w,h,c in((-.1,2.4,.2,.75,'czerc'),(-.1,2.1,.2,.2,'czerc'),(-1.3,2.7,.55,.09,'szary'),(-1.35,2.45,.45,.09,'szary'),(1.15,3.3,.5,.09,'szary'),(1.1,3.05,.4,.09,'szary')): g.b(x+u,y-.3,z,w,.04,h,c)
    # ---------- obozowisko kotów ----------
    def namiot(g,x,y,rot,w,d,h,kol,kot=False,n=4):   # dwuspadowy namiot, wejście na -y; kot = pyszczek i uszy
        g.obj(); a,c=kol; L=math.hypot(w/2,h); ka=math.degrees(math.asin(h/L))
        with g.at(x,y,0,rot):
            g.b(0,0,0,w,d,.4,'srdre'); g.b(0,0,.3,w*.5,d-.5,1.6,'mrokc')
            for q in(-1,1):
                with pochyl(q*w/4,0,h/2,q*ka):
                    for i in range(n): g.b(0,-d/2+d*(i+.5)/n,-.1,L+.3,d/n,.2,kol[i%2])
                    for u,v,k in((-.6,-1.2,'zloto'),(.9,.8,'srherj')): g.b(u,v,-.18 if q<0 else .06,1.1,1.1,.18,k)   # łaty
            for k in range(int(h/.4)):
                z=k*.4; W=w/2*(1-(z+.2)/h); O=max(0,w*.2*(1-z/(h*(.44 if kot else .66))))
                if O>.05: g.b(0,-d/2+.42,z,2*O+.3,.1,.42,'mrokc')
                for q in(-1,1):
                    if W-O>.05: g.b(q*(W+O)/2,-d/2+.16,z,W-O,.22,.41,a)
            g.b(0,0,h-.12,.34,d+.5,.34,'srdrej')
            for q in(-1,1): g.b(q*(w/2+.7),-d/2+.3,0,.2,.2,.7,'srdre')
            if kot:
                for q in(-1,1):
                    for i in range(5): g.b(q*(1.3+i*.1),-d/2+.12,h-2.05+i*.46,1.6-i*.32,.36,.47,a)
                    for i,s in enumerate((.95,.62,.3)): g.b(q*(1.38+i*.1),-d/2-.09,h-1.8+i*.42,s,.06,.43,'roz')
                g.typ(.5)
                for q in(-1,1): g.b(q*.6,-d/2-.02,h*.52,.4,.1,.66,'tusz'); g.b(q*.6-.08,-d/2-.06,h*.52+.36,.16,.06,.2,'papier')
                g.b(0,-d/2-.02,h*.47,.36,.12,.24,'roz')
    def karton(g,x,y,rot):                   # domek z pudła po telewizorze
        g.obj()
        with g.at(x,y,0,rot):
            g.b(0,0,0,4.4,3.4,3.,'karton'); g.b(0,-1.72,0,1.5,.08,1.9,'tusz'); g.b(0,-1.75,1.9,1.1,.08,.4,'tusz'); g.b(1.4,-1.74,1.2,.8,.08,.9,'krem'); g.b(-1.5,-1.74,2.1,1.,.08,.5,'kartonj'); g.b(2.22,0,1.,.08,1.,1.,'swiatlo','glow')
            for q in(-1,1):
                with pochyl(0,q*1.7,3.,0,q*-50): g.b(0,q*.75,-.05,4.4,1.6,.12,'kartonj')
            g.b(0,0,2.99,4.2,3.2,.02,'kartonc'); g.b(0,0,2.96,4.5,.5,.06,'kartonj')
    def wanna(g,x,y):                        # wanna, którą przyleciały koty, wbita w stóg siana
        g.obj(); okr(g,x,y,0,7.4,1.3,'srsloc'); okr(g,x+.1,y,1.2,5.8,1.,'srslo'); okr(g,x+.2,y,2.1,4.2,.5,'srsloj')
        for i in range(16): a=i*.39; g.b(x+3.4*math.cos(a),y+3.4*math.sin(a),0,.9,.7,.5+.3*(i%3),('srslo','srsloc','srsloj')[i%3])
        g.obj()
        with g.at(x-.1,y-.2,2.,-14), pochyl(0,0,0,-13):
            for q in(-1,1):
                for p in(-1,1): g.b(q*1.8,p*1.,-.5,.5,.5,.9,'zloto')
            g.b(0,0,.2,4.6,2.6,1.7,'papier'); g.b(0,0,.5,5.,2.2,1.2,'papier'); g.b(0,0,1.8,5.3,3.,.3,'papier'); g.b(0,0,2.1,4.3,2.1,.04,'niebj')
            for i in range(7): g.b(-1.7+i*.55,.5*(i%2)-.3,2.1,.6,.6,.3+.2*(i%3),'papier')
            g.b(2.4,0,2.1,.4,.4,1.2,'stal'); g.b(2.1,0,3.1,.8,.3,.3,'stal'); g.b(0,-1.52,.9,1.6,.08,.7,'niebj'); g.b(0,-1.56,1.1,.9,.08,.3,'papier')
        g.obj(); g.b(x+4.7,y-1.4,0,1.7,1.2,.8,'karton'); g.b(x+4.7,y-1.4,.8,1.8,.4,.06,'kartonj')
        with pochyl(x+3.9,y-2.6,0,0,14): g.b(0,0,0,.2,.2,2.6,'srdrej'); g.b(0,0,0,.9,.2,.9,'srzelj')
    def kociol(g,x,y):                       # kocioł zaklinacza; bulgocze w grze
        g.obj()
        for i in range(8): a=i*math.pi/4; g.b(x+1.5*math.cos(a),y+1.5*math.sin(a),0,.7,.7,.45,('srkam','srkamj')[i%2])
        for a in(0,60,120):
            with g.at(x,y,0,a): g.b(0,0,.1,2.2,.4,.4,'srdre')
        g.b(x,y,.35,1.2,1.2,.3,'ogien','glow')
        for z,w in((.7,1.7),(1.,2.3),(1.6,2.5),(2.1,2.2)): okr(g,x,y,z,w,.6,'srzelc')
        okr(g,x,y,2.6,2.6,.24,'srzel'); g.b(x,y,2.76,1.9,1.1,.14,'zielj','glow'); g.b(x,y,2.76,1.1,1.9,.14,'zielj','glow')
        g.swiatlo(x,y,4.4,'fioletj')
    def lawa(g,x,y,rot,dl=3.4):              # kłoda do siedzenia, wierzch na wysokości .9
        g.obj()
        with g.at(x,y,0,rot): g.b(0,0,.08,dl,1.15,.62,'srdre'); g.b(0,0,0,dl,.8,.86,'srdre'); g.b(dl/2,0,.16,.08,.84,.54,'srdrej'); g.b(-dl*.22,.1,.86,1.1,.6,.1,'srzie')
    def dyby(g,x,y):                         # dyby, w których ktoś całkiem wygodnie śpi
        g.obj(); g.b(x,y+.4,0,5.,3.4,.5,'srdrej')
        for q in(-1.4,0,1.4): g.b(x+q,y+.4,.5,.08,3.4,.02,'srdrec')
        for q in(-1,1): g.b(x+q*1.9,y-.5,.5,.4,.4,2.7,'srdre'); g.b(x+q*1.9,y-.5,3.2,.55,.55,.24,'srzel')
        g.b(x,y-.55,1.2,3.6,.3,.55,'srdrej'); g.b(x,y-.72,1.4,.3,.1,.24,'srzelc')
        for q in(-1.15,1.15): g.b(x+q,y-.72,1.55,.4,.1,.3,'tusz')
    def swinia(g,x,y):                       # chlewik; świnkę rysuje gra
        plot(g,x,y-3.6,9.2); plot(g,x,y+3.6,9.2); plot(g,x-4.6,y,7.,90); plot(g,x+4.6,y,7.,90)
        g.obj(); g.b(x+2.4,y+2.4,0,2.8,1.,.7,'srdre'); g.b(x+2.4,y+2.4,.7,2.4,.7,.1,'srslo'); g.b(x+1.9,y+2.4,.8,.5,.5,.3,'srherj'); g.b(x+2.9,y+2.3,.8,.5,.5,.3,'srzie')
        g.typ(.12); okr(g,x-1.4,y-1.,0,3.2,.03,'srbloc'); okr(g,x-1.4,y-1.,.03,2.2,.02,'srdre')
    def grzadka(g,x,y):
        for i in range(3):
            for k in range(5):
                u,v=x-2.8+k*1.4,y-2.+i*2.; g.obj(.3)
                if (i+k)%3==0: okr(g,u,v,0,.9,.34,'srtra'); okr(g,u,v,.3,.6,.3,'srtraj')
                elif (i+k)%3==1: g.b(u,v,0,.4,.4,.16,'srherj'); [g.b(u+a,v+b,.1,.12,.12,.6,'srzie') for a,b in((.1,0),(-.12,.06),(0,-.12))]
                else: okr(g,u,v,0,.8,.5,'srsad'); g.b(u,v,.5,.14,.14,.2,'srziec')
    def strach(g,x,y):                       # strach na wróble w garnku na głowie
        g.obj(.5); g.b(x,y,0,.3,.3,3.,'srdre'); g.b(x,y,2.1,3.2,.26,.26,'srdre'); g.b(x,y,1.3,1.4,1.,1.3,'srgra'); g.b(x,y-.52,1.6,.5,.06,.5,'srherj')
        for q in(-1,1): g.b(x+q*1.3,y,1.95,.9,.7,.5,'srgra'); g.b(x+q*1.9,y,1.9,.5,.4,.5,'srslo'); g.b(x+q*.28,y-.62,3.,.2,.06,.26,'tusz')
        g.b(x,y,2.6,1.2,1.1,1.,'srslo'); okr(g,x,y,3.5,1.5,.8,'srzel'); okr(g,x,y,3.4,1.7,.16,'srzelj')
    def tarcza(g,x,y,r=0):                  # łucznicza tarcza ze snopka słomy
        g.obj()
        with g.at(x,y,0,r):
            for q in(-1,1): g.b(q*.8,.4,0,.25,.25,2.6,'srdre')
            for z,w,h,c,o in((1.,2.9,1.7,'srslo',0),(.6,1.8,2.5,'srslo',0),(1.15,2.3,1.4,'papier',.12),(.85,1.4,2.,'papier',.12),(1.3,1.7,1.1,'srgra',.2),(1.05,1.,1.6,'srgra',.2),(1.55,.8,.6,'srher',.27)): g.b(0,-o,z,w,.3,h,c)
    def rycerz(g,x,y,c='srher'):             # słomiany rycerz: garnek na głowie, tarcza z łapą i drewniany miecz
        g.obj(); g.b(x,y,0,.4,.4,2.,'srdre'); g.b(x,y,1.,1.7,1.4,1.7,'srslo'); g.b(x,y,1.2,1.8,1.5,1.,c); g.b(x,y,2.6,1.4,1.3,1.1,'srsloj'); okr(g,x,y,3.4,1.8,.8,'srzel'); g.b(x,y-.8,3.2,1.5,.2,.3,'srzelj')
        for q in(-1,1): g.b(x+q*.36,y-.7,2.9,.2,.06,.3,'tusz')
        g.b(x,y,2.,3.4,.3,.3,'srdre'); g.b(x-1.5,y-.3,1.1,1.3,.24,1.5,'zloto'); g.b(x-1.5,y-.4,1.25,1.,.24,1.2,'srgra'); g.b(x-1.5,y-.54,1.6,.5,.1,.4,'papier')
        with pochyl(x+1.7,y-.2,1.8,14): g.b(0,0,0,.3,.2,2.6,'srdrej'); g.b(0,0,.4,1.,.24,.24,'srdre')
    def wejscie(g,x,y):                     # tu nic: wrota rysuje gra, a cokół jest niżej
        return
    WX,WY=-36.,-8.                         # wrota
    def drobne(g):
        # ---------- ognisko i kłody ----------
        g.obj()
        for i in range(12): a=i*math.pi/6; g.b(FX+1.75*math.cos(a),FY+1.75*math.sin(a),0,.74,.74,.42+.12*(i%2),g.los(['srkam','srkamj']))
        g.zajmij(FX,FY,8.4); g.swiatlo(FX,FY,9)
        lawa(g,-5.9,-4.6,96,3.2); lawa(g,.7,1.9,4,3.4); lawa(g,5.7,-2.3,300,3.)
        for x,y in((-2.4,-6.2),(3.,-3.4)):   # kociołek z zupą obok i rybki na patykach
            g.obj()
            with pochyl(x,y,0,28 if x<0 else -28): g.b(0,0,0,.14,.14,2.3,'srdrej'); g.b(0,0,1.3,.34,.3,1.,'niebj'); g.b(0,0,2.3,.6,.2,.3,'nieb')
        # ---------- obozowisko: namioty, karton, wanna, kocioł ----------
        namiot(g,-17.6,-2.2,0,6.2,5.4,5.,('krem','srgraj'),True); g.zajmij(-17.6,-2,5); g.typ(.12); g.b(-17.6,-6.4,0,3.2,1.8,.05,'srher'); g.b(-17.6,-6.4,.05,2.6,1.3,.02,'krem')
        karton(g,-11.4,-17.2,-14); g.zajmij(-11.4,-17.2,3.4)
        kociol(g,-10.6,-10.6); g.obj(); g.b(-12.1,-8.9,0,2.,2.,1.7,'srdrej'); g.b(-12.1,-8.9,0,2.1,2.1,.24,'srdre'); g.b(-12.1,-8.9,1.5,2.1,2.1,.24,'srdre'); g.zajmij(-10.6,-10.6,4.6); g.typ(.12); g.b(-14.6,-9.,0,2.6,3.,.04,'fioletc'); g.b(-14.6,-9.,.04,2.,2.4,.02,'srgraj')
        wanna(g,-26.4,-17.2); g.zajmij(-26.4,-17.2,5.6)
        # ---------- wrota: kamienny cokół i pęknięta posadzka ----------
        g.obj(.12); okr(g,WX,WY,0,9.,.18,'srkamc'); okr(g,WX,WY,.18,7.6,.14,'srkam')
        for i in range(14): a=i*.45; g.b(WX+3.9*math.cos(a),WY+3.9*math.sin(a),.1,.9,.9,.24,('srkamj','fioletj','srkam')[i%3])
        g.swiatlo(WX,WY-1.6,7.5,'chaosj'); g.zajmij(WX,WY,6)
        for x,y in((-31.4,-4.4),(-40.4,-12.2),(-31.6,-11.6)): glaz(g,x,y,.8)
        # ---------- kuźnia, kram, wiatrak, studnia ----------
        kuznia(g,-20.6,13.4); g.zajmij(-20.6,11,7.8); kram(g,-6.4,10.); g.zajmij(-6.4,11.4,7.4); g.swiatlo(-6.4,7.4,5)
        wiatrak(g,-35,8.6); g.zajmij(-34,6,6); studnia(g,14,3.4); g.zajmij(14,3.4,3.4); tablica(g,1.8,17.2); g.zajmij(2.4,14.6,4)
        # ---------- chaty na skraju ----------
        chata(g,-33.4,17.6,10,8.4,6.); chata(g,-5.6,24.,-4,8.8,6.,ok='srzie',dr='srgra'); chata(g,23.6,19.2,-6,9.4,6.4,5.,3.2,'srher','srgra'); g.zajmij(23,15,6); chata(g,37.8,9.4,-34,8.8,6.2,4.8,3.2,'srzie','srher'); g.zajmij(36,8,5.6)
        brama(g,10,22.4); g.zajmij(10,20,8)
        # ---------- chlewik, grządki, dyby ----------
        swinia(g,27.4,.4); g.zajmij(27.4,.4,6.2); grzadka(g,29.6,9.4); strach(g,29.4,12.8); g.zajmij(29.6,9.4,4.8); dyby(g,16.6,-7.8); g.zajmij(16.6,-8.4,3.6)
        # ---------- plac treningowy ----------
        g.obj(); [g.b(26+q,-9.,0,.36,.36,3.3,'srdre') for q in(-2.6,2.6)]; g.b(26,-9.1,1.9,5.7,.28,1.5,'srdrej'); g.b(26,-9.1,1.75,5.9,.36,.2,'srdrec'); g.b(26,-9.1,3.3,5.9,.36,.2,'srdrec'); g.zajmij(26,-9,3)
        tarcza(g,31.6,-7.4,4); tarcza(g,39.8,-10.6,-24); rycerz(g,42,-17); rycerz(g,24.4,-22,'srgra'); g.zajmij(32.4,-17,8)
        g.typ(.12)
        for u,v,w,d in((0,-.5,2.4,1.6),(0,-.6,1.5,2.),(-1.7,.7,.8,1.1),(-.62,1.5,.85,1.2),(.62,1.5,.85,1.2),(1.7,.7,.8,1.1)): g.b(32.4+u*1.1,-17+v*1.1,0,w*1.1,d*1.1,.03,'krem')
        # ---------- staw z kaczkami (kaczki w grze) ----------
        g.obj(); g.b(-9.4,-22.,0,1.5,1.4,.62,'karton'); g.b(-9.4,-22.,.62,1.1,1.,.1,'nieb'); g.obj(); okr(g,-6.9,-21.6,0,1.1,.9,'srdrej'); okr(g,-6.9,-21.6,.5,1.2,.16,'srzel'); g.b(-6.9,-21.6,.8,.5,.2,.6,'niebj'); g.zajmij(-8.4,-21.8,3.2)
        for x,y in((-15.8,-25.4),(-16.2,-27.),(-3.2,-29.),(-2.6,-27.4),(-10.4,-31.4)): g.trzcina(x,y,1.1)
        for x,y,k in((-12.6,-28.4,'papier'),(-13.4,-26.8,None),(-4.8,-28.8,'srsad'),(-6.4,-29.6,None)): g.lilia(x,y,'srzie',k)
        jablon(g,-20.,-22.6,5.6); g.zajmij(-20,-22.6,2.4); jablon(g,1.4,-24.2,5.2,'srher'); g.zajmij(1.4,-24.2,2.4)
        # ---------- latarnie, słupy, wóz z sianem, sąg drewna ----------
        for x,y,r in((-22.8,-8.8,4.4),(-14.6,-13.4,3.8),(5.4,7.6,4),(20.2,-14.6,4.4),(18.4,8.8,4),(-28.6,4.6,4),(6.6,-20.4,4)): pochodnia(g,x,y,r); g.zajmij(x,y,1.6)
        slup(g,-12.8,17.4,7.2); slup(g,24.,-7.6,6.6); slup(g,37.,-6.4,6.6)
        g.obj(); wx,wy=-27.4,8.6; g.b(wx,wy,.9,4.6,2.4,.3,'srdre')
        for q in(-1,1): g.b(wx,wy+q*1.2,1.2,4.6,.2,.7,'srdrej')
        for q in(-1.5,1.5):
            for a in range(4):
                with pochyl(wx+q,wy-1.5,1.,a*45): g.b(0,0,-1.,.34,.3,2.,'srdrec')
            g.b(wx+q,wy-1.6,.8,.4,.4,.4,'srzel')
        g.b(wx,wy,1.2,4.,1.9,1.1,'srslo'); g.b(wx+.2,wy,2.2,2.8,1.5,.6,'srsloj'); g.zajmij(wx,wy,3.6)
        g.obj()
        for r,n in((0,4),(1,3),(2,2)):
            for i in range(n): x=17.6+(i-(n-1)/2)*.9; g.b(x,12.6,r*.78,.84,2.6,.78,'srdre'); g.b(x,11.26,r*.78+.12,.56,.06,.54,'srdrej')
        g.zajmij(17.6,12.4,2.6)
        # miejsce dla kociaka, skrytki i kur
        g.zajmij(10,-15.4,5); g.zajmij(-21.8,-12.6,2.4); g.zajmij(19.6,3.4,3); g.zajmij(-30,-13,3)
        g.rozrzuc(8,lambda g,x,y:glaz(g,x,y,g.los([.5,.6])),1.1,3); g.rozrzuc(5,lambda g,x,y:siano(g,x,y,.9),1.,4); g.rozrzuc(7,lambda g,x,y:krzak(g,x,y,.8,g.los(['papier','srherj','srsad'])),1.1,3,lambda x,y:not g.odScian(x,y,3))
        luz=lambda x,y:g.odSzlaku(x,y)>2.2 and math.hypot(x-14,y-4)>5 and not(-27<x<0 and 1<y<12)
        def kwiatek(g,x,y): g.kwiat(x,y,g.los(['srherj','papier','zloto','srgraj','srsad']))
        g.rozrzuc(150,kwiatek,.4,.5,luz)
        def koniczyna(g,x,y): g.obj(.3); g.b(x,y,0,.7,.26,.16,'srzie'); g.b(x,y,0,.26,.7,.16,'srzie'); g.b(x,y,.14,.24,.24,.14,g.los(['papier','srtraj']))
        g.rozrzuc(90,koniczyna,.4,.5,luz)
    BIOM=dict(ziemia=ziemia,spod=spod,drzewa=DZ,niskie=NI,drobne=drobne,wejscie=wejscie,fuga='srbloc',kreska='srzie',rozstaw=3.9,prog=6.8,woda=['woda','woda','wodaj'],
        brzegwody=lambda g,x,y:(g.obj(.3),g.b(x,y,0,.96,.96,.18+.14*(g.R()>.6),g.los(['srkam','srkamj','srzie']))) if g.R()<.6 else None)
