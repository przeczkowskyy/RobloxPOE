# Przystan: baza strefy THE UNDERWORLD, bezpieczna grota kotków na skraju podziemi. Na środku ognisko w plamie światła, które wpada z góry; dookoła namioty z łatanych płócien, kram pod odwróconą łodzią, krąg świec zaklinacza i ogródek. Lewym dolnym brzegiem płynie rzeka dusz z pomostem i łódkami, z tyłu po lewej świeci brama portalu, po prawej brama na szlak.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad(28,23)   # świat: x od -56 do 56, y od -46 do 46; kratka (i,j) to x=i*4-54, y=44-j*4
U.pole('b',13.2,11.6,6.9,5.,2.8); U.pole('a',6.2,6.6,2.8,2.7,2.6); U.sciezka('a',[(7.5,8),(9,10)],3,szlak=False)
U.sciezka('c',[(16.5,7),(16.5,3.6)],3,szlak=False); U.pole('d',21.6,15.4,3.2,3.2,2.8); U.sciezka('d',[(18,13),(19,14)],3,szlak=False)
U.pole('b',8.6,14.6,3.4,2.6,2.6)
U.sciezka('e',[(3.6,10.6),(4.4,15),(7.6,18.6),(16,18.9)],4,szlak=False)
for j in range(U.wier):
    for i in range(U.kol):
        if U.p[j][i]=='e': U.z[j][i]='~'
U.kladka(8,16,8,19)
U.droga([(16.5,3),(16.5,8),(15.2,10.4)]); U.droga([(6.4,7),(8,9),(11,11)]); U.droga([(16,12.6),(18.6,13.8),(21,15)]); U.droga([(11.6,13.4),(9,15),(8.4,17)])
U.daj('S',7,9)
WIDOK=(14,11); ZIARNO=23
if __name__=='__main__':
    U.sprawdz(baza=True); U.zapisz(KLIENT+'/UkladPrzystan.luau')
else:
    from swiat import M
    from mathutils import Matrix
    FX,FY=0,-4                              # ognisko; płomienie dokłada Przystan.luau
    class pochyl:                           # klocek pochylony: obrót wokół osi y (kat) i x (kx) w miejscu x,y,z
        def __init__(s,x,y,z,kat=0,kx=0): s.m=Matrix.Translation((x,y,z))@Matrix.Rotation(math.radians(kat),4,'Y')@Matrix.Rotation(math.radians(kx),4,'X')
        def __enter__(s): M.append(M[-1]@s.m)
        def __exit__(s,*a): M.pop()
    OGR=(15.6,4.4)                          # ogródek w drugiej plamie światła
    def ziemia(g,x,y):
        s=g.szum(x,y); d=math.hypot(x-FX,y-FY)+.8*s
        if d<4.4 or g.odSzlaku(x,y)<1.5: return 'i0szl' if (int(x+200)+int(y+200))%2 else 'i0szlc',.1
        if 5.<math.hypot(x-32.4,(y+17.6)*1.05)+.5*s<6.6: return 'i0szl',.1
        if math.hypot(x-OGR[0],(y-OGR[1])*1.1)+.7*s<4.4: return ('i0mechj' if (int(x+200)//2+int(y+200)//2)%2 else 'i0mech'),0.
        if any(g.wodaTu(x+a,y+b) for a,b in((2.4,0),(-2.4,0),(0,2.4),(0,-2.4),(1.7,1.7),(-1.7,-1.7))): return ('i0mech' if s>-.1 else 'i0mechc'),0.
        k=(int(math.floor((x+200)/2))+int(math.floor((y+200)/2)))%2
        if s>.62: return 'i0mech' if k else 'i0mechc',0.
        if 6.<d<12.6: return ('i0plj' if k else 'i0pl'),0.          # plama światła spod dziury w stropie
        return ('i0pl' if k else 'i0plc'),0.
    spod=lambda g,x,y:'i0skac' if (int(x+200)//2+int(y+200)//2)%2 else 'i0skad'
    def krysztal(g,x,y,k=1.,c=('i0dusz','i0duszj','i0duszc')):
        g.obj(); g.b(x,y,0,1.5*k,1.2*k,.4*k,'i0skac')
        for u,v,h,w,a,q in((0,0,2.2,.6,0,0),(.5,-.2,1.4,.46,24,1),(-.5,.1,1.6,.46,-20,2),(.1,-.5,1.,.4,8,1)):
            with pochyl(x+u*k,y+v*k,.2*k,a,-6): g.b(0,0,0,w*k,w*k,h*k,c[q],'glow' if q==1 else 'plain'); g.b(0,0,h*k,w*.6*k,w*.6*k,.3*k,c[1])
    def glaz(g,x,y,k=1.,zar=False):
        g.obj()
        for z,w,d,c in((0,2.4,2.,'i0skac'),(.7,2.1,1.8,'i0ska'),(1.35,1.6,1.4,'i0skaj'),(1.95,.9,.9,'i0ska')): g.b(x+.14*z*k,y,z*k,w*k,d*k,.74*k,c)
        g.b(x-1.4*k,y-.6*k,0,.9*k,.8*k,.7*k,'i0ska')
        if zar: g.b(x-.3*k,y-1.02*k,.3*k,.16*k,.1,1.*k,'i0lawj'); g.b(x+.1*k,y-1.02*k,.2*k,.5*k,.1,.16*k,'i0lawj')
    def turnia(g,x,y,h=9,k=1.):              # ściana groty: słup z nierównych półek, na niektórych mech
        g.obj(); n=max(3,int(h/1.05))
        for i in range(n):
            e=i/n; w=(3.5-1.5*e*e+.5*(((i*7+int(x*3))%4)==0))*k; dx=.16*((i*3+int(y))%4-1.5)
            g.b(x+dx,y,i*1.05,w,w*.84,1.08,('i0ska','i0skac','i0ska','i0skaj')[(i+int(x))%4]); 
            if (i*5+int(x+y))%7==0: g.b(x+dx,y-w*.36,i*1.05+1.0,w*.9,w*.3,.16,'i0mechj'); g.b(x+dx-w*.2,y-w*.45,i*1.05+.3,w*.3,.1,.8,'i0mech')
        g.b(x,y,n*1.05,1.3*k,1.1*k,.7,'i0skaj')
    def grzyb(g,x,y,k=1.,c=('i0dusz','i0duszj')):
        g.obj(.3); g.b(x,y,0,.34*k,.34*k,.8*k,'i0kosc'); g.b(x,y,.75*k,1.3*k,1.3*k,.3*k,c[0]); g.b(x,y,1.02*k,.9*k,.9*k,.24*k,c[0]); g.b(x-.2*k,y-.68*k,.8*k,.26*k,.06,.18*k,c[1],'glow'); g.b(x+.3*k,y-.68*k,.86*k,.18*k,.06,.16*k,c[1],'glow'); g.b(x,y,1.26*k,.4*k,.4*k,.08,c[1])
    def paproc(g,x,y,k=1.): g.paproc(x,y,k,g.los(['i0mechj','i0mech']))
    DZ=[(4,lambda g,x,y,h:turnia(g,x,y,min(h-1.,g.los([7,9,11,13])),g.los([1.,1.15]))),(1.2,lambda g,x,y,h:glaz(g,x,y,min(h/2.8,g.los([1.6,2.,2.4])),g.R()<.4)),(.7,lambda g,x,y,h:krysztal(g,x,y,min(h/2.6,g.los([1.6,2.2]))))]
    NI=[(3,lambda g,x,y,h:glaz(g,x,y,min(h/2.7,g.los([.6,.8,.95])))),(1.6,lambda g,x,y,h:krysztal(g,x,y,min(h/2.6,g.los([.5,.7])))),(1.8,lambda g,x,y,h:grzyb(g,x,y,min(h/1.4,g.los([1.,1.3])))),(1.6,lambda g,x,y,h:paproc(g,x,y,1.1))]
    def dywan(g,x,y,rot,w,d,a='i0pur',b='pindygo',c='zloto'):
        g.typ(.12)
        with g.at(x,y,0,rot):
            g.b(0,0,0,w,d,.05,a); g.b(0,0,.05,w-.7,d-.7,.02,c); g.b(0,0,.07,w-.95,d-.95,.02,b); g.b(0,0,.09,w*.4,d*.4,.02,a)
            for q in(-1,1):
                for i in range(int(d/.5)): g.b(q*(w/2+.14),-d/2+.25+i*.5,0,.28,.16,.04,'krem')
    def lawa(g,x,y,rot,dl):                 # pień do siedzenia, wys. .86
        g.obj()
        with g.at(x,y,0,rot): g.b(0,0,.08,dl,1.15,.62,'i0dre'); g.b(0,0,0,dl,.8,.86,'i0dre'); g.b(dl/2,0,.16,.08,.84,.54,'i0plo'); g.b(dl/2+.02,0,.32,.08,.4,.24,'i0ploc'); g.b(-dl*.22,.1,.86,1.1,.6,.1,'i0mechj')
    def slup(g,x,y,h=6.6): g.obj(); g.b(x,y,0,.8,.8,.4,'i0ska'); g.b(x,y,.3,.34,.34,h-.3,'i0drej'); g.b(x,y,h,.55,.55,.3,'i0dusz')
    def namiot(g,x,y,rot,dl,sz,h,k1,k2,lat='zloto'):   # dwuspadowe płótno w pasy z łatami, wejście od -y po obrocie
        g.obj(); n=9
        with g.at(x,y,0,rot):
            for i in range(n):
                e=i/n; w=sz*(1-e)*.5; z=h*e
                for q in(-1,1):
                    for u in range(6): g.b(q*w,-dl/2+(u+.5)*dl/6,z,sz/n*.62,dl/6+.01,h/n+.04,k1 if u%2 else k2)
                g.b(0,dl/2-.1,z,2*w,.16,h/n+.02,k1)
            g.b(0,-dl/2+.5,0,sz*.52,.1,h*.52,'tusz'); 
            for q in(-1,1): g.b(q*sz*.3,-dl/2+.3,0,sz*.2,.16,h*.44,k2); g.b(q*sz*.24,-dl/2+.3,h*.42,sz*.16,.16,h*.2,k2)
            g.b(0,0,h-.1,.4,dl+.9,.34,'i0drej'); 
            for q in(-1,1): g.b(0,q*(dl/2+.4),h-.2,.6,.3,.54,'i0plo')
            g.b(sz*.31,-dl*.18,h*.34,.12,dl*.17,h*.16,lat); g.b(-sz*.24,dl*.2,h*.5,.12,dl*.15,h*.14,'roz')
            for q in(-1,1):
                for v in(-1,1): g.b(q*(sz/2+.5),v*dl*.46,0,.24,.24,.6,'i0plo')
    def lodka(g,x,y,rot,k1='i0lod',k2='i0lodj',z=-.62,lamp=True,k=1.):   # łódka z zadartymi końcami i latarnią na dziobie
        g.obj()
        with g.at(x,y,z,rot,k):
            for i in range(-4,5):
                e=abs(i)/4; w=2.5*(1-e*e*.72); u=.95*e*e
                g.b(i*.66,0,u,.68,w,.3,k1)
                for q in(-1,1): g.b(i*.66,q*w/2,u+.1,.68,.26,.74,k1 if i%2 else k2); g.b(i*.66,q*w/2,u+.8,.68,.34,.16,k2)
            for q in(-1,1): g.b(q*2.95,0,1.,.4,.5,1.5,k2); g.b(q*3.1,0,2.3,.5,.4,.5,'zlotoc')
            for q in(-.9,.7): g.b(q,0,.62,.5,2.1,.16,'i0plo')
            if lamp: g.b(-3.1,0,2.8,.16,.16,1.5,'latarnia'); g.b(-3.6,0,4.2,1.1,.14,.14,'latarnia'); g.b(-4.,0,3.3,.6,.6,.7,'i0duszj','glow'); g.b(-4.,0,4.,.7,.7,.16,'latarnia')
    def kram(g,x,y):                        # lada z kadłuba, sklepikarz stoi z tyłu (y+2.35), daszek to odwrócona łódź na palach
        g.obj(); g.b(x,y,0,7.2,1.7,1.36,'i0lod')
        for q in range(-3,4): g.b(x+q*1.05,y-.9,.05,.12,.08,1.3,'i0drec')
        g.b(x,y,1.36,8.,2.3,.24,'i0plo'); g.b(x,y-1.1,1.12,7.8,.12,.3,'i0lodj'); g.b(x,y-1.05,.18,3.7,.08,.9,'papier')
        for q in(-1,1): g.b(x+q*3.7,y-.2,0,.9,1.6,1.5,'i0drej'); g.b(x+q*3.9,y-1.,1.6,.5,.5,.8,'zlotoc')
        for q in(-4.1,4.1): g.obj(); g.b(x+q,y+4.1,0,.44,.44,6.4,'i0drej'); g.b(x+q,y+.8,0,.4,.4,5.9,'i0drej')
        g.obj()
        for i in range(-7,8):                # odwrócony kadłub: przekrój łukowy, dziób i rufa opadają
            e=abs(i)/7; w=5.4*(1-e*e*.62); z=6.1-.9*e*e
            for q,(s,t) in enumerate(((1.,.5),(.86,.5),(.62,.5),(.34,.4))): g.b(x+i*.72,y+2.45,z+q*.48,.73,w*s,t,('i0lod','i0lodj')[(i+q)%2] if q<3 else 'i0plo')
            if i%2: g.b(x+i*.72,y+2.45-w/2-.03,z-.3,.5,.1,.44,'krem' if i%4==1 else 'i0pur')
        g.b(x,y+2.45,8.,9.4,.3,.3,'i0plo'); g.b(x-5.6,y+2.45,5.7,.5,.4,1.6,'i0plo'); g.b(x+5.6,y+2.45,5.7,.5,.4,1.6,'i0plo')
        g.obj(); g.b(x,y+4.6,0,7.6,.3,4.4,'i0drec')
        for z in(1.6,3.): g.b(x,y+4.2,z,7.2,.8,.16,'i0drej')
        for i,c in enumerate(('i0dusz','czer','zloto','pindygoj','krem','i0duszj','i0purj')): g.b(x-3+i,y+4.1,1.76,.56,.5,.6+.25*(i%3),c); g.b(x-3+i*1.02,y+4.1,3.16,.5,.5,.5+.2*(i%2),('krem','pindygo','czerc','zlotoc','i0dusz','roz','i0pur')[i])
        g.obj()                              # beczki, kotwica, skrzynka świec
        for u,v in((5.8,2.7),(6.9,1.3)):
            for w,d in((1.5,.8),(.8,1.5),(1.24,1.24)): g.b(x+u,y+v,0,w,d,1.9,'i0dre')
            for z in(.35,1.35):
                for w,d in((1.62,.88),(.88,1.62),(1.34,1.34)): g.b(x+u,y+v,z,w,d,.18,'i0zelj')
        g.b(x+5.8,y+2.7,1.9,.9,.9,.3,'i0duszj')
        g.obj(); g.b(x-5.8,y+2.2,0,1.8,1.7,1.3,'i0drej')
        for z in(0,1.1): g.b(x-5.8,y+2.2,z,1.92,1.82,.24,'i0plo')
        for u,v,h in((-.4,.2,.9),(.3,-.2,.6),(.4,.4,1.1)): g.b(x-5.8+u,y+2.2+v,1.3,.36,.36,h,'krem'); g.b(x-5.8+u,y+2.2+v,1.3+h,.16,.16,.26,'i0iskr','glow')
    def swieca(g,x,y,h=1.,k=1.): g.obj(.3); g.b(x,y,0,.8*k,.8*k,.16,'krem'); g.b(x,y,0,.5*k,.5*k,h,'papier'); g.b(x+.2*k,y-.2*k,h*.4,.2,.2,h*.5,'krem'); g.b(x,y,h,.2,.2,.4,'i0iskr','glow')
    def tablica(g,x,y):
        g.obj()
        for q in(-1.8,1.8): g.b(x+q,y,0,.4,.4,4.5,'i0drej'); g.b(x+q,y,4.4,.7,.7,.7,'i0kosc'); g.b(x+q,y-.38,4.55,.44,.06,.2,'tusz')
        g.b(x,y-.1,1.5,4.2,.24,2.5,'i0lod'); g.b(x,y-.1,1.4,4.4,.32,.2,'i0plo'); g.b(x,y-.1,3.95,4.4,.32,.2,'i0plo')
        for u,z,w,h,c in((-1.3,1.9,.9,1.2,'papier'),(-1.25,3.3,.7,.45,'krem'),(-.1,1.8,.95,1.75,'papier'),(1.15,2.6,.9,1.1,'krem'),(1.2,1.75,.7,.6,'papier')): g.b(x+u,y-.25,z,w,.05,h,c)
        for u,z,w,h,c in((-.1,2.4,.2,.75,'czerc'),(-.1,2.1,.2,.2,'czerc'),(-1.3,2.7,.55,.09,'szary'),(-1.35,2.45,.45,.09,'szary'),(1.15,3.3,.5,.09,'szary'),(1.1,3.05,.4,.09,'szary')): g.b(x+u,y-.3,z,w,.04,h,c)
    def brama(g,x,y):                       # brama na szlak: dwie skalne turnie, na nich głowy kamiennych kotów, w poprzek deska z napisem (pisze Przystan.luau)
        g.obj()
        for q in(-1,1):
            for i in range(7): w=2.6-.16*i; g.b(x+q*(5.1-.05*i),y,i*1.,w,w*.86,1.02,('i0skaj','i0ska','i0plj')[i%3])
            g.b(x+q*5.1,y,0,3.2,2.6,.6,'i0skac'); g.b(x+q*5.1,y-1.2,.5,1.6,.4,.3,'i0mechj')
            a=x+q*4.8; g.b(a,y,7.,2.7,2.1,2.,'i0plj'); g.b(a,y-.3,7.2,2.2,1.9,1.4,'i0plj')
            for v in(-1,1): g.b(a+v*.85,y,9.,.7,.8,.8,'i0plj'); g.b(a+v*.85,y-.1,9.7,.4,.5,.4,'i0pl'); g.b(a+v*.55,y-1.28,7.9,.5,.08,.5,'i0duszj','glow')
            g.b(a,y-1.28,7.5,.3,.08,.2,'i0pls')
        g.b(x,y,7.1,7.4,.8,.8,'i0drej')
        for q in(-2.9,2.9): g.b(x+q,y-.1,6.2,.14,.14,1.1,'i0zelj')
        g.obj(); g.b(x,y-.1,4.55,7.7,.34,1.75,'i0lod'); g.b(x,y-.1,4.4,7.9,.44,.22,'i0plo'); g.b(x,y-.1,6.2,7.9,.44,.22,'i0plo')
        for q in(-1,1): g.obj(); g.b(x+q*3.7,y-1.05,3.9,.12,1.3,.12,'latarnia'); g.b(x+q*3.7,y-1.6,2.9,.62,.62,.16,'latarnia'); g.b(x+q*3.7,y-1.6,3.06,.46,.46,.62,'i0iskr','glow'); g.b(x+q*3.7,y-1.6,3.68,.7,.7,.2,'latarnia')
        g.swiatlo(x,y-2.4,5.)
    def wrota(g,x,y):                       # brama portalu z Ruin: kamienny krąg na stopniach, wir w środku rysuje gra
        g.obj(); g.b(x,y,0,10.4,3.6,.3,'i0pls'); g.b(x,y-.2,.3,9.2,2.8,.3,'i0plc')
        for i in range(17):
            a=math.radians(-26+i*232/16)
            with pochyl(x+4.05*math.cos(a),y+.2,4.35+4.05*math.sin(a),90-math.degrees(a)): g.b(0,0,-.8,1.66,1.5,1.6,('i0plj','i0pl')[i%2]); g.b(0,-.8,-.26,.5,.12,.6,'fioletj' if i%2 else 'chaosj','glow')
        for q in(-1,1): g.b(x+q*3.7,y,.5,2.,2.,2.4,'i0plj'); g.b(x+q*3.7,y-1.04,1.2,.9,.1,.9,'i0pls'); g.b(x+q*2.1,y+.2,8.6,1.4,1.2,1.2,'i0plj'); g.b(x+q*2.2,y+.2,9.7,.8,.9,.9,'i0pl')
        for i in range(6): a=math.radians(200+i*28); 
        g.swiatlo(x,y-3.4,6.4,'fioletj')
    def tarcza(g,x,y,r=0):
        g.obj()
        with g.at(x,y,0,r):
            for q in(-1,1): g.b(q*.8,.4,0,.25,.25,2.6,'i0drej')
            for z,w,h,c,o in((1.,2.9,1.7,'krem',0),(.6,1.8,2.5,'krem',0),(1.15,2.3,1.4,'i0pur',.12),(.85,1.4,2.,'i0pur',.12),(1.3,1.7,1.1,'krem',.2),(1.05,1.,1.6,'krem',.2),(1.55,.8,.6,'i0dusz',.27)): g.b(0,-o,z,w,.3,h,c)
    def kukla(g,x,y):                       # worek z doczepionymi rogami i widłami z kuchni
        g.obj(); g.b(x,y,0,.4,.4,3.,'i0drej'); g.b(x,y-.1,1.,1.7,1.4,2.2,'i0purj'); g.b(x,y-.1,1.2,1.4,1.7,1.8,'i0purj'); g.b(x,y,1.9,3.2,.3,.3,'i0drej'); g.b(x,y-.1,1.6,1.8,1.76,.2,'i0drec')
        for q in(-1,1): g.b(x+q*.36,y-.98,2.3,.24,.06,.3,'tusz'); g.b(x+q*.62,y-.1,3.2,.44,.44,.5,'i0rog'); g.b(x+q*.8,y-.1,3.6,.3,.3,.5,'i0rog')
        g.b(x,y-.98,1.95,.7,.06,.14,'tusz'); g.b(x+1.7,y-.1,1.,.16,.16,2.4,'i0zelj')
        for q in(-.3,0,.3): g.b(x+1.7+q,y-.1,3.4,.12,.12,.6,'i0zelj')
    def drzewko(g,x,y):                     # jedyne prawdziwe drzewo w podziemiach
        g.obj(); g.b(x,y,0,1.5,1.5,.4,'pien'); g.b(x,y,0,.9,.9,3.8,'pien'); g.b(x+.8,y,2.9,1.4,.5,.5,'pien')
        for z,w,c in((3.6,4.2,'drzewo3'),(4.5,5.,'drzewo1'),(5.5,4.2,'drzewo2'),(6.5,2.6,'drzewo1')): g.b(x,y,z,w,w-1.8,1.05,c); g.b(x,y,z,w-1.8,w,1.05,c); g.b(x,y,z,w-.9,w-.9,1.04,c)
        for u,v,z in((1.6,-1.6,4.7),(-1.2,-2.1,5.),(2.2,-.4,5.7),(-1.9,-.9,4.2),(.3,-2.3,4.6)): g.b(x+u,y+v,z,.4,.4,.4,'roz')
    def wejscie(g,x,y): pass
    def drobne(g):
        # ---------- brama portalu, z której kotki tu przyszły ----------
        wrota(g,-29,22.4); g.zajmij(-29,21,8)
        for q in(-1,1): krysztal(g,-29+q*7.,17.6,1.2,('fiolet','fioletj','chaosj')); g.zajmij(-29+q*7,17.6,1.8)
        dywan(g,-29,16.8,0,4.2,3.,'i0pur','i0purc','krem')
        for x,y,k in((-35.6,13.4,1.),(-21.,14.8,.8)): g.obj(); g.b(x,y,0,1.8*k,1.5*k,1.1*k,'skrzynia'); g.b(x,y,1.1*k,1.9*k,1.6*k,.24,'wieko'); g.obj(); g.b(x+1.7*k,y-.5,0,1.1*k,1.1*k,.8*k,'karton'); g.zajmij(x,y,2.6)   # bagaże po przeprowadzce
        # ---------- ognisko i siedziska ----------
        g.obj()
        for i in range(12): a=i*math.pi/6; g.b(FX+1.75*math.cos(a),FY+1.75*math.sin(a),0,.74,.74,.42+.12*(i%2),g.los(['i0ska','i0skaj']))
        g.zajmij(FX,FY,8.2); g.swiatlo(FX,FY,12); g.swiatlo(FX,FY,7)
        lawa(g,-5.9,-4.6,96,3.2); lawa(g,-3.6,-.2,45,2.8); lawa(g,5.7,-2.3,300,3.)
        for x,y in((-2.6,-6.),(3.1,-3.2)):   # kiełbaski na patykach
            g.obj()
            with pochyl(x,y,0,28 if x<0 else -28): g.b(0,0,0,.14,.14,2.3,'i0drej'); g.b(0,0,1.3,.4,.34,1.,'czerj'); g.b(0,0,2.2,.24,.24,.2,'czerc')
        g.obj(); g.b(3.6,.8,0,1.6,1.4,.16,'i0zelj'); g.b(3.6,.8,.16,1.4,1.2,1.,'i0zel'); g.b(3.6,.8,1.1,1.5,1.3,.2,'i0zelj'); g.b(3.6,.8,1.24,1.,.8,.1,'i0duszj'); g.zajmij(3.6,.8,1.6)   # garnek z zupą
        # ---------- kram, namioty ----------
        kram(g,-8.4,9.2); g.zajmij(-8.4,11,7); g.swiatlo(-8.4,6.4,5)
        namiot(g,-19.6,5.6,28,6.4,5.8,5.4,'i0pur','krem'); g.zajmij(-19.6,5.6,4.6); namiot(g,-24.4,-2.6,64,5.6,5.2,4.8,'pturkus','krem','czer'); g.zajmij(-24.4,-2.6,4.4)
        namiot(g,23.4,-3.6,-14,5.8,5.4,4.8,'pindygo','roz','i0duszj'); g.zajmij(23.4,-3.6,4.4)
        dywan(g,-16.4,1.2,28,3.,2.2,'czerc','krem','zloto')
        tablica(g,2.4,15.4); g.zajmij(3,12.6,4); brama(g,12,19.4); g.zajmij(12,18,5.4)
        # ---------- krąg świec zaklinacza: łapa z kredy i kamień do siedzenia ----------
        X,Y=-14.6,-8.4; g.typ(.12)
        for i in range(20): a=i*math.pi/10; g.b(X+3.1*math.cos(a),Y+3.1*math.sin(a),0,.8,.5 if i%2 else .8,.03,'fioletj')
        for u,v,w,d in((0,-.7,1.7,1.1),(0,-.8,1.1,1.5),(-1.3,.3,.6,.8),(-.46,.95,.6,.9),(.46,.95,.6,.9),(1.3,.3,.6,.8)): g.b(X+u,Y-.9+v,0,w,d,.03,'krem')
        for i in range(7):
            a=math.radians(20+i*48); swieca(g,X+3.6*math.cos(a),Y+3.6*math.sin(a),(.7,1.2,.9)[i%3])
        g.obj(); g.b(X,Y+1.2,0,2.2,1.8,.7,'i0ska'); g.b(X,Y+1.2,.7,1.9,1.6,.16,'i0purj'); g.zajmij(X,Y,5); g.swiatlo(X,Y,5,'fioletj')
        # ---------- ogródek pod dziurą w stropie ----------
        x,y=OGR; drzewko(g,x+.6,y+1.4); g.swiatlo(x,y-1,6.4,'krem'); g.zajmij(x,y,4.2)
        for a in range(0,360,24):
            r=math.radians(a)
            if abs(math.sin(r)+.9)>.25: g.obj(.3); g.b(x+4.5*math.cos(r),y+4.1*math.sin(r),0,.8,.7,.4,g.los(['i0plj','i0pl']))
        for _ in range(26):
            a=g.R()*6.28; r=1.8+g.R()*2.1; g.kwiat(x+r*math.cos(a),y+.94*r*math.sin(a),g.los(['papier','zloto','roz','niebj']))
        g.obj(); g.b(x-2.6,y-1.8,0,.9,.9,.8,'niebj'); g.b(x-2.6,y-1.8,.8,1.,1.,.12,'stal'); g.b(x-1.9,y-1.8,.5,.7,.2,.2,'stal'); g.b(x-1.5,y-1.8,.7,.3,.4,.3,'stal')   # konewka
        # ---------- plac treningowy ----------
        g.obj(); [g.b(26+q,-8.8,0,.36,.36,3.3,'i0drej') for q in(-2.6,2.6)]; g.b(26,-8.9,1.9,5.7,.28,1.5,'i0lod'); g.b(26,-8.9,1.75,5.9,.36,.2,'i0plo'); g.b(26,-8.9,3.3,5.9,.36,.2,'i0plo'); g.zajmij(26,-8.8,3)
        tarcza(g,31.6,-8.2,4); tarcza(g,39.6,-11.4,-24); kukla(g,42,-18); kukla(g,24.4,-23); g.zajmij(32.4,-17.6,8)
        g.typ(.12)
        for u,v,w,d in((0,-.5,2.4,1.6),(0,-.6,1.5,2.),(-1.7,.7,.8,1.1),(-.62,1.5,.85,1.2),(.62,1.5,.85,1.2),(1.7,.7,.8,1.1)): g.b(32.4+u*1.1,-17.6+v*1.1,0,w*1.1,d*1.1,.03,'krem')
        # ---------- rzeka dusz: pomost, łódki, suszące się ryby ----------
        lodka(g,-15.2,-28.6,8); lodka(g,-28.6,-23.,-52,'pturkus','pturkusj',lamp=False,k=.9); lodka(g,4.6,-31.4,-6,'i0pur','i0purj',lamp=False)
        g.obj()
        for x,y in((-24.1,-26.),(-19.9,-26.),(-24.1,-33.4),(-19.9,-33.4)): g.b(x,y,-.8,.5,.5,2.2,'i0drej'); g.b(x,y,1.3,.6,.6,.2,'i0plo')
        g.obj(); g.b(-24.1,-33.4,1.5,.2,.2,1.9,'latarnia'); g.b(-24.1,-33.4,3.2,.7,.7,.7,'i0duszj','glow'); g.b(-24.1,-33.4,3.9,.8,.8,.2,'latarnia')
        g.obj(); [g.b(-9.4+q,-20.6,0,.26,.26,2.9,'i0drej') for q in(-1.7,1.7)]; g.b(-9.4,-20.6,2.7,3.6,.12,.12,'i0plo')
        for q,c in((-1,'niebj'),(0,'i0kosc'),(1,'roz')): g.b(-9.4+q,-20.6,1.5,.5,.2,.9,c); g.b(-9.4+q,-20.6,1.2,.7,.16,.34,c); g.b(-9.4+q,-20.6,2.4,.1,.1,.4,'tusz')
        g.zajmij(-9.4,-20.6,2)
        g.obj(); g.b(-16.8,-20.8,0,1.6,1.4,.5,'i0dre'); g.b(-16.8,-20.8,.1,1.8,1.2,.3,'i0drej'); g.obj(); g.b(-14.7,-20.6,0,1.,1.,.9,'nieb'); g.b(-14.7,-20.6,.9,1.1,1.1,.12,'stal'); g.zajmij(-16,-20.6,3)
        for x,y in((-5.2,-24.),(2.4,-24.4),(-31.6,-14.),(-34,-8.)): g.trzcina(x,y,1.1)
        for x,y,k in((-10.4,-32.,'papier'),(-34.4,-14.,'roz'),(-1.6,-28.2,None),(-7.,-27.6,'i0iskr'),(10.4,-30.4,'papier'),(-38.4,-4.,None)): g.lilia(x,y,'i0mechj',k)
        # ---------- lampiony, słupy, pranie ----------
        def lampion(x,y,h=2.9,r=4.2): g.obj(); g.b(x,y,0,.9,.9,.3,'i0ska'); g.b(x,y,.3,.3,.3,h,'latarnia'); g.b(x,y,h+.3,1.,1.,.16,'zlotoc'); g.b(x,y,h+.46,.7,.7,.7,'i0iskr','glow'); g.b(x,y,h+1.16,1.,1.,.2,'zlotoc'); g.b(x,y,h+1.36,.5,.5,.3,'zloto'); g.swiatlo(x,y,r); g.zajmij(x,y,1.6)
        for x,y in((-22.6,10.2),(5.2,8.),(16.6,-10.4),(-4.6,-17.4),(-26.6,-12.4),(8.2,24.4),(38.6,-6.4)): lampion(x,y)
        for x,y in((-16.4,15.4),(-14.8,3.6),(20.6,12.)): slup(g,x,y,6.8); g.zajmij(x,y,1.2)
        slup(g,24.,-7.6,6.6); slup(g,37.,-6.8,6.6)
        g.zajmij(-25,12,4); g.zajmij(-11.4,-13.4,2.4); g.zajmij(12,-9,4.8); g.zajmij(9,-13,3)
        g.rozrzuc(9,lambda g,x,y:glaz(g,x,y,g.los([.5,.6])),1.1,3); g.rozrzuc(7,lambda g,x,y:krysztal(g,x,y,g.los([.6,.8])),1.,4); g.rozrzuc(24,lambda g,x,y:grzyb(g,x,y,g.los([.8,1.,1.2]),g.los([('i0dusz','i0duszj'),('i0dusz','i0duszj'),('i0purj','roz'),('fiolet','fioletj')])),.7,1.8)
        g.rozrzuc(30,lambda g,x,y:paproc(g,x,y,g.los([.8,1.])),.7,1.2,lambda x,y:g.odSzlaku(x,y)>2.4)
        def kamyk(g,x,y): g.obj(.3); g.b(x,y,0,.4,.3,.18,g.los(['i0ska','i0skaj','i0pls']))
        g.rozrzuc(90,kamyk,.3,.5)
        def kwiatek(g,x,y): g.kwiat(x,y,g.los(['i0duszj','papier','fioletj']))
        g.rozrzuc(60,kwiatek,.4,.4,lambda x,y:g.odSzlaku(x,y)>2 and g.szum(x,y)>.2)
    BIOM=dict(ziemia=ziemia,spod=spod,drzewa=DZ,niskie=NI,drobne=drobne,wejscie=wejscie,fuga='i0pls',kreska='i0pls',rozstaw=3.6,prog=5.6,woda=['i0woda']*7+['i0wodac','i0wodac','i0wodaj'],
        brzegwody=lambda g,x,y:(g.obj(.3),g.b(x,y,0,.96,.96,.18+.14*(g.R()>.6),g.los(['i0ska','i0skaj','i0mechj']))) if g.R()<.6 else None)
