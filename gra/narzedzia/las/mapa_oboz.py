# Obóz: baza strefy leśnej. Na środku ognisko, dookoła namioty, stragan na kłodach, tablica z zadaniami, stawek i polana treningowa; łuk po prawej u góry prowadzi na szlak.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad(25,20)
U.pole('b',12,10.5,5.3,4.6,2.6); U.pole('a',3.6,14.6,1.7,1.9,3); U.sciezka('a',[(5,14),(7,13)],3,szlak=False); U.sciezka('c',[(14,6),(14,2)],szlak=False)
U.pole('d',20,14,2.4,3.1,2.6); U.sciezka('d',[(17,12),(18,13)],3,szlak=False); U.pole('b',9.5,16,2.6,1.6)
U.woda(9.6,16.6,1.7,.8)
U.droga([(14.5,1.5),(14.5,6.5),(13.6,8.6)]); U.droga([(5.4,15),(8,13.1),(10.4,11.9)]); U.droga([(14.2,11.2),(16.8,12.2),(19.6,13.6)])
U.daj('S',5,15)
WIDOK=(12,10); ZIARNO=11
if __name__=='__main__':
    U.sprawdz(baza=True); U.zapisz(KLIENT+'/UkladOboz.luau')
else:
    from swiat import M,cien
    from mathutils import Matrix
    FX,FY=0,-4                              # ognisko; płomienie dokłada Oboz.luau
    class pochyl:                           # klocek pochylony: obrót wokół osi y (kat) i x (kx) w miejscu x,y,z
        def __init__(s,x,y,z,kat=0,kx=0): s.m=Matrix.Translation((x,y,z))@Matrix.Rotation(math.radians(kat),4,'Y')@Matrix.Rotation(math.radians(kx),4,'X')
        def __enter__(s): M.append(M[-1]@s.m)
        def __exit__(s,*a): M.pop()
    def ziemia(g,x,y):
        if x<-32.5 and abs(y+17)<2.7+.5*g.szum(x,y): return ('asfalt' if (int(x)+int(y*2))%5 else 'asfaltc',.1)   # koniec starej drogi, na której czeka taksówka
        d=math.hypot(x-FX,y-FY)+.8*g.szum(x,y)
        if d<4.4 or g.odSzlaku(x,y)<1.5: return 'obglina',.1
        if 5.<math.hypot(x-32,(y+18)*1.05)+.5*g.szum(x,y)<6.6: return 'obglina',.1                                   # wydeptany krąg treningowy
        return ('obtrawa' if (int(x+200)//2+int(y+200)//2)%2 else 'obtrawac',0.)
    spod=lambda g,x,y:'obsciol' if (int(x+200)//2+int(y+200)//2)%2 else 'drzewo4'
    def brzoza(g,x,y,h=4,r=2.):
        g.drzewo(x,y,h,r,('drzewo2','szlamj') if g.R()<.3 else ('drzewo1','drzewo2'),'papier')
        for z in(.9,1.8,2.7): g.b(x+.42,y-.3,z,.4,.6,.22,'latarnia')
    DZ=[(3,lambda g,x,y,h:g.drzewo(x,y,min(h-4.8,g.los([3,3.5,4,4.5])),g.los([2,2.4,2.6]),g.los([('drzewo3','drzewo4'),('drzewo5','drzewo6'),('drzewo1','drzewo2')]))),
        (2.4,lambda g,x,y,h:g.swierk(x,y,min(h,g.los([8,9,10])),g.los([2,2.3]))),(.8,lambda g,x,y,h:brzoza(g,round(x),round(y),min(h-4.8,g.los([3.5,4.5])),2.))]
    NI=[(4,lambda g,x,y,h:g.krzak(x,y,min(h/1.4,g.los([.9,1.1,1.2])),g.los([('drzewo5','drzewo6'),('drzewo3','drzewo4')]))),(1,lambda g,x,y,h:g.kamien(x,y,min(h/1.3,g.los([.8,1,1.2])))),(.7,lambda g,x,y,h:g.paproc(x,y,1.2)),(.3,lambda g,x,y,h:g.grzyb(x,y,min(.9,h/2),g.los(['czer','fiolet'])))]
    def namiot(g,x,y,rot,w,d,h,kol,kot=False,n=4):   # dwuspadowy namiot, wejście na -y; kot = pyszczek i uszy
        g.obj(); a,c=kol; L=math.hypot(w/2,h); ka=math.degrees(math.asin(h/L))
        with g.at(x,y,0,rot):
            g.b(0,0,0,w,d,.4,'pien'); g.b(0,0,.3,w*.5,d-.5,1.6,'mrokc')
            for q in(-1,1):
                with pochyl(q*w/4,0,h/2,q*ka):
                    for i in range(n): g.b(0,-d/2+d*(i+.5)/n,-.1,L+.3,d/n,.2,kol[i%2])
            for k in range(int(h/.4)):           # przednia ściana: ciemne wejście i dwie poły
                z=k*.4; W=w/2*(1-(z+.2)/h); O=max(0,w*.2*(1-z/(h*(.44 if kot else .66))))
                if O>.05: g.b(0,-d/2+.42,z,2*O+.3,.1,.42,'mrokc')
                for q in(-1,1):
                    if W-O>.05: g.b(q*(W+O)/2,-d/2+.16,z,W-O,.22,.41,a)
            g.b(0,0,h-.12,.34,d+.5,.34,'wieko')
            for q in(-1,1):
                with pochyl(q*.02,-d/2+.02,h-.1,q*28): g.b(0,0,0,.2,.2,1.1,'wieko')
            for q in(-1,1): g.b(q*(w/2+.7),-d/2+.3,0,.2,.2,.7,'pien')
            if kot:
                for q in(-1,1):              # uszy, oczy, nos i wąsy na przedniej ścianie
                    for i in range(5): g.b(q*(1.3+i*.1),-d/2+.12,h-2.05+i*.46,1.6-i*.32,.36,.47,a)
                    for i,s in enumerate((.95,.62,.3)): g.b(q*(1.38+i*.1),-d/2-.09,h-1.8+i*.42,s,.06,.43,'roz')
                g.typ(.5)
                for q in(-1,1): g.b(q*.6,-d/2-.02,h*.52,.4,.1,.66,'tusz'); g.b(q*.6-.08,-d/2-.06,h*.52+.36,.16,.06,.2,'papier')
                g.b(0,-d/2-.02,h*.47,.36,.12,.24,'roz')
    def lawa(g,x,y,rot,dl=3.4):             # kłoda do siedzenia, wierzch na wysokości .9
        g.obj()
        with g.at(x,y,0,rot): g.b(0,0,.08,dl,1.15,.62,'pien'); g.b(0,0,0,dl,.8,.86,'pien'); g.b(dl/2,0,.16,.08,.84,.54,'kartonj'); g.b(dl/2+.02,0,.32,.08,.4,.24,'karton'); g.b(-dl*.22,.1,.86,1.1,.6,.1,'mechj')
    def slup(g,x,y,h=6.6): g.obj(); g.b(x,y,0,.8,.8,.4,'skala'); g.b(x,y,.3,.34,.34,h-.3,'wieko'); g.b(x,y,h,.55,.55,.25,'pien')
    def stragan(g,x,y):                     # dwa wielkie pnie i gruba deska; sklepikarz stoi z tyłu (y+2.35), nad nim pasiasty daszek
        g.obj()
        for q in(-2.7,2.7):
            for w,d in((1.9,1.1),(1.1,1.9),(1.6,1.6)): g.b(x+q,y,0,w,d,1.36,'pien')
            g.b(x+q,y,0,2.2,1.2,.3,'pien')
        g.b(x,y,1.36,7.8,2.1,.24,'wieko'); g.b(x,y+1.06,1.4,7.8,.1,.2,'kartonj'); g.b(x,y-.98,1.06,7.5,.12,.36,'skrzynia')
        for q in(-3.1,-.9,1.4,3.2): g.b(x+q,y-.1,1.6,.1,1.9,.01,'skrzynia')
        g.b(x,y-1.05,.1,4.1,.1,1.14,'papier'); g.obj()
        for q in(-4.1,4.1): g.b(x+q,y+4.1,0,.4,.4,6.2,'wieko'); g.b(x+q,y+.9,0,.36,.36,5.3,'wieko')
        with pochyl(x,y+2.5,5.72,0,13):
            for i in range(9): g.b(-4+i,0,0,1.,4.2,.18,'guzik' if i%2 else 'krem')
            for i in range(9): g.b(-4+i,-2.05,-.42 if i%2 else -.5,.98,.14,.5,'guzik' if i%2 else 'krem')
        g.obj()                              # towar obok: beczka, skrzynki i worek
        for w,d in((1.5,.8),(.8,1.5),(1.24,1.24)): g.b(x+5.7,y+2.6,0,w,d,1.9,'skora')
        for z in(.35,1.35):
            for w,d in((1.62,.88),(.88,1.62),(1.34,1.34)): g.b(x+5.7,y+2.6,z,w,d,.18,'latarnia')
        g.b(x+5.7,y+2.6,1.9,.9,.9,.3,'szlamj'); g.obj(); g.b(x-5.4,y+2.3,0,1.7,1.7,1.4,'skrzynia')
        for z in(0,1.16): g.b(x-5.4,y+2.3,z,1.82,1.82,.26,'wieko')
        g.b(x-5.4,y+2.3,1.42,1.1,1.1,.5,'krem')
    def tablica(g,x,y):
        g.obj()
        for q in(-1.8,1.8): g.b(x+q,y,0,.36,.36,4.3,'pien')
        g.b(x,y-.1,1.5,4.2,.24,2.3,'skrzynia'); g.b(x,y-.1,1.4,4.4,.32,.2,'wieko'); g.b(x,y-.1,3.75,4.4,.32,.2,'wieko')
        for i in range(3): g.b(x,y-.5+i*.4,4.3+(i==1)*.22,5,.5,.22,'drzewo3')
        for u,z,w,h,c in((-1.3,1.9,.9,1.2,'papier'),(-1.25,3.2,.7,.45,'krem'),(-.1,1.8,.95,1.75,'papier'),(1.15,2.5,.9,1.1,'krem'),(1.2,1.75,.7,.6,'papier')): g.b(x+u,y-.25,z,w,.05,h,c)
        for u,z,w,h,c in((-.1,2.4,.2,.75,'czerc'),(-.1,2.1,.2,.2,'czerc'),(-1.3,2.7,.55,.09,'szary'),(-1.35,2.45,.45,.09,'szary'),(1.15,3.2,.5,.09,'szary'),(1.1,2.95,.4,.09,'szary')): g.b(x+u,y-.3,z,w,.04,h,c)
    def brama(g,x,y):                       # łuk z dwóch pochylonych pni, w poprzek deska z napisem
        g.obj()
        for q in(-1,1):
            for i in range(8): g.b(x+q*(4.7-i*i*.028),y,i*.95,1.,1.,1.,'pien')
            g.b(x+q*4.9,y,0,1.9,1.7,.5,'pien'); g.b(x+q*4.9,y-.6,.4,1.2,.5,.4,'mechj')
            for u,z,w,d,h,c in((3.9,6.9,3.6,2.4,1.1,'drzewo3'),(3.2,7.8,2.8,2.,.9,'drzewo4'),(4.6,7.6,2.,2.8,.9,'drzewo5')): g.b(x+q*u,y,z,w,d,h,c)
        g.b(x,y,7.3,6.6,.7,.7,'pien')
        for q in(-2.9,2.9): g.b(x+q,y-.1,6.2,.12,.12,1.2,'tusz')
        g.obj(); g.b(x,y-.1,4.55,7.7,.34,1.75,'skrzynia'); g.b(x,y-.1,4.4,7.9,.44,.22,'wieko'); g.b(x,y-.1,6.2,7.9,.44,.22,'wieko'); 
        for q in(-1,1): g.obj(); g.b(x+q*4.4,y-.95,3.9,.12,.8,.12,'latarnia'); g.b(x+q*4.4,y-1.25,2.9,.62,.62,.16,'latarnia'); g.b(x+q*4.4,y-1.25,3.06,.46,.46,.62,'swiatlo','glow'); g.b(x+q*4.4,y-1.25,3.68,.7,.7,.2,'latarnia')
        g.swiatlo(x,y-2.4,5.)
    def tarcza(g,x,y,r=0):
        g.obj()
        with g.at(x,y,0,r):
            for q in(-1,1): g.b(q*.8,.4,0,.25,.25,2.6,'wieko')
            for z,w,h,c,o in((1.,2.9,1.7,'skoraj',0),(.6,1.8,2.5,'skoraj',0),(1.15,2.3,1.4,'papier',.12),(.85,1.4,2.,'papier',.12),(1.3,1.7,1.1,'czerc',.2),(1.05,1.,1.6,'czerc',.2),(1.55,.8,.6,'papier',.27)): g.b(0,-o,z,w,.3,h,c)
    def kukla(g,x,y):                       # słomiana kukła kota z wiadrem na głowie
        g.obj(); g.b(x,y,0,.35,.35,2,'pien'); g.b(x,y,1.,1.5,1.2,1.5,'skoraj'); g.b(x,y,1.5,3.2,.4,.4,'wieko'); g.b(x,y,1.2,1.6,1.3,.25,'skora')
        g.b(x,y,2.5,1.5,1.3,1.2,'skoraj')
        for q in(-1,1): g.b(x+q*.5,y,3.7,.45,.5,.5,'skoraj'); g.b(x+q*.36,y-.68,2.95,.12,.06,.4,'tusz'); g.b(x+q*.36,y-.68,3.09,.4,.06,.12,'tusz'); g.b(x+q*1.5,y,1.35,.4,.6,.7,'skoraj')
        g.b(x,y-.68,1.6,.5,.06,.5,'czerc')
    def wejscie(g,x,y):                     # koniec drogi: słupek przystanku i latarnia
        x-=1.4; y-=6.2; g.obj(); g.b(x-2.4,y+3.6,0,.8,.8,.3,'skala'); g.b(x-2.4,y+3.6,.3,.24,.24,3.4,'latarnia'); g.b(x-2.4,y+3.45,2.9,1.7,.2,1.2,'zloto'); g.b(x-2.4,y+3.4,3.3,1.5,.16,.4,'latarnia')
        for q in range(4): g.b(x-3.+q*.4,y+3.33,3.3+.2*(q%2),.2,.05,.2,'papier')
    def drobne(g):
        # ---------- ognisko i siedziska ----------
        g.obj()
        for i in range(12): a=i*math.pi/6; g.b(FX+1.75*math.cos(a),FY+1.75*math.sin(a),0,.74,.74,.42+.12*(i%2),g.los(['skala','skalaj']))
        g.zajmij(FX,FY,8); g.swiatlo(FX,FY,9)
        lawa(g,-5.9,-4.6,96,3.2); lawa(g,-3.6,-.2,45,2.8); lawa(g,.7,1.9,4,3.4); lawa(g,5.7,-2.3,300,3.)
        for x,y in((-2.6,-6.),(3.1,-3.2)):   # rybki na patykach
            g.obj()
            with pochyl(x,y,0,28 if x<0 else -28): g.b(0,0,0,.14,.14,2.3,'wieko'); g.b(0,0,1.3,.34,.3,1.,'niebj'); g.b(0,0,2.3,.6,.2,.3,'nieb')
        # ---------- namioty ----------
        namiot(g,-13.4,3.4,90,6.,5.6,5.,('kosz','obplotno')); g.zajmij(-13,3,5)
        g.obj(); g.b(-10.2,6.4,0,.2,.2,6.4,'wieko'); g.b(-9.3,6.4,5.2,1.7,.1,1.1,'czerc'); g.b(-9.3,6.34,5.5,.6,.06,.5,'papier')
        g.typ(.12); g.b(-8.6,.8,0,2.8,3.4,.04,'fioletc'); g.b(-8.6,.8,.04,2.2,2.8,.02,'niebj')
        namiot(g,-17.,-5.2,0,5.8,5.4,4.9,('rudy','krem'),True); g.zajmij(-17,-5,5); g.zajmij(-12.4,-7.4,2)
        g.typ(.12); g.b(-17,-9.4,0,3.,1.8,.05,'czerc'); g.b(-17,-9.4,.05,2.4,1.3,.02,'krem')
        # ---------- stragan, tablica, brama ----------
        stragan(g,-5.4,8.); g.zajmij(-5.4,9,6.5); g.swiatlo(-5.4,5.4,5)
        tablica(g,2.6,14.); g.zajmij(3.4,11,4); brama(g,10,17.4); g.zajmij(10,16,5)
        slup(g,1.2,15.8,7.2); slup(g,20.6,11.4); slup(g,24.8,-9.4); slup(g,35.4,-8.8); g.zajmij(20.6,11.4,1)
        # ---------- hamak ----------
        for x in(15.6,22.2): g.obj(); g.b(x,3.6,0,1.1,1.1,.4,'pien'); g.b(x,3.6,0,.7,.7,4.2,'pien'); g.b(x,3.6,4.2,.9,.9,.2,'kartonj')
        g.obj()
        for i in range(13):
            u=-3+i*.5; z=1.1+(u/3)**2*1.9; g.b(18.9+u,3.6,z,.54,1.9*(1-abs(u)/6),.16,'czerj' if i%2 else 'krem')
        g.zajmij(18.9,3.6,4.4)
        # ---------- polana treningowa ----------
        g.obj(); [g.b(26+q,-9.2,0,.36,.36,3.3,'pien') for q in(-2.6,2.6)]; g.b(26,-9.3,1.9,5.7,.28,1.5,'skrzynia'); g.b(26,-9.3,1.75,5.9,.36,.2,'wieko'); g.b(26,-9.3,3.3,5.9,.36,.2,'wieko'); 
        tarcza(g,30.6,-9.6,4); tarcza(g,39.4,-12.4,-24); kukla(g,41,-18.4); kukla(g,23.6,-22.6); g.zajmij(32,-18,8)
        g.typ(.12)                           # namalowana łapa
        for u,v,w,d in((0,-.5,2.4,1.6),(0,-.6,1.5,2.),(-1.7,.7,.8,1.1),(-.62,1.5,.85,1.2),(.62,1.5,.85,1.2),(1.7,.7,.8,1.1)): g.b(32+u*1.1,-18+v*1.1,0,w*1.1,d*1.1,.03,'krem')
        for x,y,r in((21.4,-17,90),(42.6,-23,90)): g.plotek(x,y,4,r)
        # ---------- staw ----------
        g.obj(.5); g.b(-6.2,-28.6,-.5,2.2,1.6,.9,'karton'); g.b(-6.2,-28.6,.4,1.9,1.3,.02,'kartonc'); g.b(-6.2,-28.6,.3,.14,.14,1.9,'wieko'); g.b(-5.7,-28.6,1.3,.9,.06,.7,'papier')   # łódka z pudełka
        g.obj(); [g.b(-3.6+q,-22.6,0,.26,.26,2.9,'pien') for q in(-1.7,1.7)]; g.b(-3.6,-22.6,2.7,3.6,.12,.12,'wieko')
        for q in(-1,0,1): g.b(-3.6+q,-22.6,1.5,.5,.2,.9,'niebj'); g.b(-3.6+q,-22.6,1.2,.7,.16,.34,'nieb'); g.b(-3.6+q,-22.6,2.4,.1,.1,.4,'tusz')
        g.obj(); g.b(-9.2,-22.4,0,1.5,1.4,.62,'karton'); g.b(-9.2,-22.4,.62,1.1,1.,.1,'nieb'); g.obj(); g.b(-6.9,-21.8,0,1.,1.,.9,'nieb'); g.b(-6.9,-21.8,.9,1.1,1.1,.12,'stal'); g.b(-6.9,-21.8,.86,.5,.2,.5,'niebj')
        g.zajmij(-8,-22,3.4); g.zajmij(-3.6,-22.6,2)
        for x,y in((-14.8,-24.6),(-15.6,-23.8),(-10.6,-31.),(-2.6,-29.8),(-3.4,-31)): g.trzcina(x,y,1.1)
        for x,y,k in((-12.4,-27.4,'papier'),(-13.6,-26.4,None),(-9.2,-30.4,'roz'),(-10.6,-28.4,None)): g.lilia(x,y,'drzewo2',k)
        # ---------- drewno na opał, latarnie, krzaki ----------
        g.obj()
        for r,n in((0,4),(1,3),(2,2)):
            for i in range(n): y=-1.4+(i-(n-1)/2)*.9; g.b(25.,y,r*.78,3.,.84,.78,'pien'); g.b(26.54,y,r*.78+.12,.06,.56,.54,'kartonj')
        g.zajmij(25,-1.4,3); g.pniak(21.4,-3.4,1.1); g.obj(.5); g.b(21.4,-3.4,.9,.16,.16,1.5,'wieko'); g.b(21.6,-3.4,2.1,.9,.2,.6,'stal'); g.zajmij(21.4,-3.4,1.6)
        for x,y,r in((-22.6,-12.8,4.5),(-10.8,-14.8,4.5),(5.2,6.9,4),(17.2,-15.6,4.5),(14.8,8.4,3.6)): g.latarnia(x,y,r); g.zajmij(x,y,1.6)
        g.zajmij(-37,-17,5.4); g.zajmij(-27,-13,2.8); g.zajmij(12,-8,5.4); g.zajmij(-28,-20,4); g.zajmij(14.6,11.6,2.4)
        g.rozrzuc(5,lambda g,x,y:g.kamien(x,y,g.los([.6,.8])),1.1,3); g.rozrzuc(5,lambda g,x,y:g.pniak(x,y,.9),1.1,5); g.rozrzuc(4,lambda g,x,y:g.grzyb(x,y,.7,g.los(['czer','fiolet'])),.9,3)
        g.rozrzuc(30,lambda g,x,y:g.paproc(x,y,g.los([.7,.9])),.7,1.2,lambda x,y:g.odSzlaku(x,y)>2.4 and not g.odScian(x,y,3)); g.rozrzuc(170,lambda g,x,y:g.kwiat(x,y),.4,.5,lambda x,y:g.odSzlaku(x,y)>2)
    BIOM=dict(ziemia=ziemia,spod=spod,drzewa=DZ,niskie=NI,drobne=drobne,wejscie=wejscie,fuga='obglinac',kreska='drzewo3',woda=['woda','woda','wodaj'])
