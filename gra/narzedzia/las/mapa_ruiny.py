# Ruiny: baza strefy Azteków i Majów. Na środku ognisko na kamiennym kalendarzu, za nim zarośnięta piramida z kocim obserwatorium; targ pod wielkim drzewem, ołtarz zaklinacza, cenote, hamaki, boisko do ćwiczeń, brama na szlak i świecące wrota, przez które koty tu przyszły (sam blask rysuje gra: Ruiny.luau).
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad(28,21)   # świat: x od -56 do 56, y od -42 do 42; kratka (i,j) to x=i*4-54, y=40-j*4
U.pole('b',13.5,10.9,6.9,4.5,2.8); U.pole('a',7,13.3,2.6,2.3,2.8); U.sciezka('a',[(8,13),(9,12)],3,szlak=False)
U.pole('c',18,8,2.2,1.6,2.8); U.sciezka('c',[(18,8),(18,3.6)],3,szlak=False)
U.pole('d',21.1,14,3.5,3.4,5); U.sciezka('d',[(17,12),(19,13)],3,szlak=False)
U.pole('b',11,16.1,3.6,2.3,2.4); U.pole('e',20.9,10.2,3.4,2.2,4)
U.woda(10.9,16.9,2.1,1.2)
U.droga([(7,14),(9.6,12.4),(12,11.4)]); U.droga([(15,10.6),(17,8.6),(18,7),(18,3)]); U.droga([(15,11.8),(18.4,13),(21,14)]); U.droga([(12.8,12.6),(12,14.6)]); U.droga([(10.4,8.4),(11.8,10)])
U.daj('S',7,14)
WIDOK=(14,10); ZIARNO=27
PIR=(-13,15.6,16.6,13.6)                 # piramida: środek x, y, szerokość, głębokość
if __name__=='__main__':
    U.sprawdz(baza=True); U.zapisz(KLIENT+'/UkladRuiny.luau')
else:
    from swiat import M
    from mathutils import Matrix
    FX,FY=0,-4                              # ognisko; płomienie dokłada Ruiny.luau
    class pochyl:                           # klocek pochylony: obrót wokół osi y (kat) i x (kx) w miejscu x,y,z
        def __init__(s,x,y,z,kat=0,kx=0): s.m=Matrix.Translation((x,y,z))@Matrix.Rotation(math.radians(kat),4,'Y')@Matrix.Rotation(math.radians(kx),4,'X')
        def __enter__(s): M.append(M[-1]@s.m)
        def __exit__(s,*a): M.pop()
    def ziemia(g,x,y):
        s=g.szum(x,y); d=math.hypot(x-FX,y-FY); a=math.degrees(math.atan2(y-FY,x-FX))%360
        if d<9.4+.5*s:                                     # kamienny kalendarz: pierścienie i promienie, gdzieniegdzie trawa
            if s>.62 and d>5: return 'aztzie',0.
            return ('aztkamc' if d<3 else 'aztplytc' if d<8.4 else 'aztplyt'),.1
        if 5.6<math.hypot(x-31,(y+17)*1.05)+.3*s<6.8: return 'aztkamj',.1
        if abs(x-31)<9.6 and abs(y+17)<8.4: return ('aztplyt' if (int(x+200)//2+int(y+200)//2)%2 else 'aztplytc') if s<.5 else 'aztzie',.1 if s<.5 else 0.
        if g.odSzlaku(x,y)<1.5: return ('aztplyt' if (int(x+200)+int(y+200))%3 else 'aztkamj'),.1
        if g.odSzlaku(x,y)<2.3 and s>.1: return 'aztsc',.1
        if x>13 and y>9 and abs(x-18)<4.4: return 'aztsc',.1
        if s>.55: return 'aztzorz' if False else 'aztziec',0.
        return ('aztzie' if (int(x+200)//2+int(y+200)//2)%2 else 'aztziec'),0.
    spod=lambda g,x,y:'aztlisc' if (int(x+200)//2+int(y+200)//2)%2 else 'aztmechc'
    # ---------- rośliny ----------
    def lisc(g,x,y,z,a,dl,c,c2,sz=.9,op=.55):    # długi liść z czterech odcinków, coraz niżej
        with g.at(x,y,z,a):
            zz=[.05,.14,-.16*op*dl*.55*2,-op*dl*.44]
            for i in range(4): g.b((i+.55)*dl/4,0,zz[i],dl/4+.16,sz*(1-.2*i),.24 if i<2 else zz[i-1]-zz[i]+.12,c if i%2 else c2)
    def palma(g,x,y,h=6.,k=1.,kr=.9):
        g.obj(); u=v=0; n=int(h/.7)
        for i in range(n): g.b(x+u,y+v,i*.7,.64-.02*i,.64-.02*i,.78,'aztpien' if i%2 else 'wieko'); u+=.08*kr; v-=.04*kr
        for q,a in enumerate(range(0,360,45)): lisc(g,x+u,y+v,n*.7,a+12,3.1*k,'aztlisj','aztlis' if q%2 else 'aztlisc',.95*k,.7)
        g.b(x+u,y+v,n*.7+.1,.8,.8,.35,'aztlisj')
        for a,b in((.35,.3),(-.35,-.2),(.2,-.4)): g.b(x+u+a,y+v+b,n*.7-.4,.42,.42,.46,'wieko')
    def banan(g,x,y,h=4.,kisc=True):
        g.obj(); n=max(1,int(h*.5/.6))
        for i in range(n): g.b(x,y,i*.6,.6,.6,.64,'aztmech' if i%2 else 'aztmechj')
        for i,a in enumerate(range(0,360,60)): lisc(g,x,y,n*.6-.1+(i%2)*.4,a+g.R()*14,h*.66,'aztlisj' if i%2 else 'aztmechj','aztlis',1.25,.62)
        if kisc: g.b(x+.6,y-.6,n*.6-.9,.5,.5,.9,'aztkuk'); g.b(x+.6,y-.6,n*.6-1.3,.3,.3,.4,'aztcync')
    def korona(g,x,y,z,r,c):
        for q,hh in((.7,.7),(1,.9),(.94,.8),(.62,.7)):
            w=r*2*q; k=c[0] if q>.9 else c[1]; g.b(x,y,z,w,w*.66,hh,k); g.b(x,y,z,w*.66,w,hh,k); g.b(x,y,z,w*.88,w*.88,hh-.02,k); z+=hh
        for i in range(9): a=i*2.4; q=.25+.62*((i*5)%7)/7; g.b(x+r*q*math.cos(a),y+r*q*math.sin(a),z-.5-1.1*q,.95+.4*(i%3)*.5,.95,.9,('aztlisj','aztlis','aztmechj')[i%3])
    def ceiba(g,x,y,h=9.,r=3.,lian=True):           # kapok: korzenie jak płetwy, gładki pień, piętra korony i liany
        g.obj()
        for a in range(20,380,72):
            with g.at(x,y,0,a):
                for i in range(4): g.b(.7+i*.5,0,0,.55,.34,2.2-i*.55,'aztpien' if i%2 else 'wieko')
        g.b(x,y,0,1.3,1.3,h*.62,'aztpien'); g.b(x,y,h*.2,1.4,1.1,.3,'wieko'); g.b(x,y,h*.42,1.4,1.1,.3,'wieko')
        for u,v,z,q in((-.62*r,.3*r,h*.5,.62),(.66*r,-.1*r,h*.56,.66),(0,0,h*.66,1.)): korona(g,x+u,y+v,z,r*q,('aztlisj','aztlis') if q<1 else ('aztlis','aztlisc'))
        if lian:
            for u,v,d in((r*.8,-r*.4,1.8),(-r*.2,-r*.8,2.6),(r*.3,-r*.7,1.3),(-r*.9,-.1,2.)): g.b(x+u,y+v,h*.62-d,.14,.14,d+.6,'aztlisc'); g.b(x+u,y+v,h*.62-d-.3,.36,.36,.36,'aztroz')
    def krzew(g,x,y,k=1.,c=('aztlis','aztlisj')):
        g.obj(.3)
        for i,a in enumerate(range(0,360,51)): lisc(g,x,y,.15+.35*(i%2)*k,a+g.R()*20,1.5*k,c[i%2],c[1-i%2],.62*k,.4)
        g.b(x,y,0,.5*k,.5*k,.7*k,c[1])
    def alok(g,x,y,k=1.):                           # wielki sercowaty liść na łodydze
        g.obj(.3)
        for a,h in((20,2.),(150,1.5),(260,1.7)):
            with g.at(x,y,0,a):
                g.b(.25*k,0,0,.14,.14,h*k,'aztmechj')
                with pochyl(.3*k,0,h*k,28): g.b(.5*k,0,0,1.3*k,1.2*k,.14,'aztlis'); g.b(1.15*k,0,0,.7*k,.7*k,.14,'aztlisj'); g.b(.5*k,0,.1,1.5*k,.12,.08,'aztmechj')
    def ruina(g,x,y,k=1.):                          # rozsypane bloki z mchem
        g.obj(); c=g.los(['aztkam','aztkamj'])
        with g.at(x,y,0,g.los([-14,6,18]),k): g.b(0,0,0,1.7,1.2,.9,c); g.b(.2,.05,.9,1.1,1.,.7,'aztkam'); g.b(-.3,0,.88,.8,1.24,.16,'aztmech'); g.b(1.3,-.5,0,.8,.8,.55,'aztkamc'); g.b(0,-.63,.3,.9,.08,.26,'aztkamc')
    def filar(g,x,y,h=4.):                          # samotny filar z reliefem
        g.obj(); g.b(x,y,0,1.7,1.7,.5,'aztkamc')
        for i in range(int(h/.9)): g.b(x,y,.5+i*.9,1.24,1.24,.92,('aztkam','aztkamj')[i%2]); g.b(x,y-.63,.7+i*.9,.6,.08,.45,'aztkamc' if i%3 else 'aztcyn'); g.b(x+.63,y,.7+i*.9,.08,.6,.45,'aztkamc')
        z=.5+int(h/.9)*.9; g.b(x,y,z,1.6,1.6,.4,'aztkamj'); g.b(x-.2,y,z+.4,1.2,1.3,.2,'aztmech'); g.b(x+.6,y-.7,z-1.3,.16,.16,1.6,'aztlis')
    PX,PY,PW,PD=PIR
    def poza(f): return lambda g,x,y,h: None if abs(x-PX)<PW/2+2.6 and abs(y-PY)<PD/2+2.2 or abs(x-18)<6.6 and 10<y<19 or abs(x-31)<10 and -9.4<y<-3 or abs(x+26)<6 and -8<y<-3 else f(g,x,y,h)
    DZ=[(3,poza(lambda g,x,y,h:ceiba(g,x,y,min(h,g.los([8,10,11.5])),g.los([2.6,3.])))),(2.6,poza(lambda g,x,y,h:palma(g,x,y,min(h-1.4,g.los([5,6.4,7.6])),1.1,g.los([-1,1])))),(1.8,poza(lambda g,x,y,h:banan(g,x,y,min(h,5.4)))),(.4,poza(lambda g,x,y,h:filar(g,x,y,min(h-1.4,g.los([4,5.5])))))]
    NI=[(3.4,poza(lambda g,x,y,h:krzew(g,x,y,min(h/1.2,g.los([.9,1.1,1.25])),g.los([('aztlis','aztlisj'),('aztlisc','aztlis'),('aztmech','aztmechj')])))),(1.8,poza(lambda g,x,y,h:alok(g,x,y,min(h/2.2,1.)))),(1.3,poza(lambda g,x,y,h:ruina(g,x,y,min(h/1.7,g.los([.7,.95]))))),(.8,poza(lambda g,x,y,h:banan(g,x,y,min(h*1.2,2.6),False)))]
    # ---------- kamień ----------
    def mech(g,x,y,z,w): g.b(x,y,z,w,.5,.14,'aztmech'); g.b(x+w*.2,y-.16,z-.3,w*.3,.3,.34,'aztmechj')
    def greka(g,x,y,z,n,w,k):                       # schodkowy meander na ścianie, która patrzy na -y
        for i in range(n):
            X=x+(i-(n-1)/2)*w; g.b(X-w*.28,y,z,w*.2,.1,w*.72,k); g.b(X,y,z+w*.52,w*.4,.1,w*.2,k); g.b(X+w*.16,y,z+w*.22,w*.2,.1,w*.4,k); g.b(X+w*.3,y,z,w*.3,.1,w*.2,k)
    def twarz(g,x,y,z,s,k,kj,e,kly=True):           # maska kota-jaguara, patrzy na -y; s = połowa szerokości
        g.b(x,y,z,2*s,.5,1.5*s,k); g.b(x,y-.12,z+1.12*s,1.9*s,.5,.3*s,kj)
        for q in(-1,1):
            g.b(x+q*.72*s,y,z+1.45*s,.5*s,.5,.5*s,k); g.b(x+q*.72*s,y-.2,z+1.5*s,.24*s,.2,.28*s,'aztcyn')
            g.b(x+q*.48*s,y-.3,z+.68*s,.5*s,.14,.4*s,kj); g.b(x+q*.48*s,y-.36,z+.72*s,.34*s,.1,.3*s,e); g.b(x+q*.44*s,y-.42,z+.72*s,.1*s,.08,.3*s,'tusz')
            g.b(x+q*.95*s,y-.1,z+.2*s,.24*s,.5,.8*s,'aztjad')
        g.b(x,y-.34,z+.42*s,.5*s,.36,.3*s,kj); g.b(x,y-.5,z+.56*s,.34*s,.16,.18*s,'aztcync'); g.b(x,y-.24,z+.06*s,1.2*s,.2,.28*s,'tusz')
        if kly:
            for q in(-.42,-.14,.14,.42): g.b(x+q*s,y-.36,z+(.0 if abs(q)>.3 else .16)*s,.14*s,.1,(.34 if abs(q)>.3 else .18)*s,'aztkamj')
    def glowa(g,x,y,k=1.,rot=45,wianek=True):       # wielka kamienna głowa kota w hełmie, do brody w ziemi; czubek na wysokości 3.5k
        g.obj()
        with g.at(x,y,0,rot,k):
            for w,d,z,h,c in((3.2,2.8,0,.6,'aztkam'),(3.9,3.2,.3,2.,'aztkam'),(3.5,3.6,.3,2.1,'aztkamj'),(3.8,3.3,2.2,.7,'aztkam'),(3.3,2.9,2.9,.5,'aztkam'),(2.4,2.1,3.4,.3,'aztkamj')): g.b(0,0,z,w,d,h,c)
            g.b(0,-.05,2.16,4.05,3.75,.4,'aztjad'); g.b(0,-1.95,2.1,1.1,.3,.56,'aztkuk'); g.b(0,-2.08,2.2,.5,.1,.34,'aztcyn')
            for q in(-1,1):
                g.b(q*1.4,.1,2.8,1.,1.1,1.1,'aztkam'); g.b(q*1.4,-.46,2.9,.54,.1,.66,'aztcync')
                g.b(q*.86,-1.84,1.3,1.1,.18,.62,'aztkamc'); g.b(q*.86,-1.94,1.36,.86,.12,.42,'krem'); g.b(q*.78,-2.02,1.36,.36,.1,.42,'aztkamc'); g.b(q*.86,-1.96,1.84,1.2,.34,.2,'aztkam')
                g.b(q*2.02,-.3,.7,.36,1.3,1.4,'aztkamj'); g.b(q*2.1,-.3,.9,.4,.6,.6,'aztjad'); g.b(q*.62,-1.94,.62,.7,.34,.5,'aztkam')
            g.b(0,-2.,.9,.8,.5,.7,'aztkam'); g.b(0,-2.28,1.16,.62,.14,.34,'aztcyn'); g.b(0,-1.9,.24,1.5,.3,.26,'aztkamc'); g.b(0,-1.96,.5,.16,.3,.4,'aztkamc')
            g.b(-1.1,.6,3.44,1.4,1.4,.14,'aztmech'); g.b(-1.97,-.9,1.7,.2,.9,.5,'aztmech'); g.b(1.98,.9,1.4,.14,1.1,.8,'aztmech'); g.b(1.4,-1.7,0,1.1,.5,.3,'aztmechj')
            if wianek:
                for i in range(7): a=math.radians(200+i*23); g.b(2.05*math.cos(a),1.95*math.sin(a),2.6,.42,.42,.4,('aztroz','aztslo','papier')[i%3])
    def piramida(g):
        g.obj(); n=5; h=1.55; z=0
        for i in range(n):
            w,d=PW-i*2.5,PD-i*2.1; y=PY+i*.28
            g.b(PX,y,z,w,d,h-.4,'aztkam' if i%2==0 else 'aztkamj'); g.b(PX,y,z+h-.4,w+.34,d+.34,.4,'aztkamc' if i%2==0 else 'aztkam')
            fy=y-d/2; fx=PX+w/2
            for q in(-1,1):
                m=int((w/2-3)/1.5)
                for k in range(m): X=PX+q*(3.7+k*1.5); g.b(X,fy-.04,z+.22,1.,.1,.72,'aztcyn' if (k+i)%2 else 'aztjad'); g.b(X,fy-.08,z+.4,.44,.1,.36,'aztkuk')
            for k in range(int(d/1.6)): Y=fy+1.+k*1.6; g.b(fx+.04,Y,z+.22,.1,1.,.72,'aztcync' if (k+i)%2 else 'aztjadc'); g.b(fx+.08,Y,z+.4,.1,.44,.36,'aztkuk')
            for k in range(6): X=PX+(-1 if k%2 else 1)*(3.2+g.R()*max(.1,w/2-3.6)); mech(g,X,fy-.02,z+h-.02,1.2+g.R()*1.4)
            for k in range(2): X=PX+(1 if k else -1)*(3.4+g.R()*max(.1,w/2-4)); [lisc(g,X,fy+.5,z+h,a+g.R()*20,1.1,'aztlisj','aztlis',.5,.5) for a in range(0,360,72)]
            for k in range(4): Y=fy+g.R()*d*.8+.6; g.b(fx+.02,Y,z+h-.02,.5,1.2+g.R(),.14,'aztmech'); g.b(fx+.2,Y,z+h-.7-.4*(k%2),.16,.4,.8+.4*(k%2),'aztlis' if k%2 else 'aztmechj')
            Y=fy+1.4+g.R()*(d-2.4); [lisc(g,fx-.5,Y,z+h,a+g.R()*20,1.1,'aztlisj','aztlis',.5,.5) for a in range(0,360,72)]
            z+=h
        # wyłom w rogu i korzenie figowca, który usiadł na piramidzie
        x0=PX-PW/2; y0=PY-PD/2
        for i in range(12): a=i/11; g.b(x0+.7+3.6*a+.5*math.sin(i*1.3),y0-.22+a*3.4,h*n*a*.82-.2,.5,.5,h*n/10+.4,'aztpien' if i%2 else 'wieko')
        for i in range(9): a=i/8; g.b(x0+3.4+1.2*a+.4*math.sin(i*1.7),y0-.22+a*3.,h*n*a*.8-.2,.4,.4,h*n/7+.3,'wieko' if i%2 else 'aztpien')
        g.b(x0+4.6,y0+4.6,z-1.6,1.,1.,3.6,'aztpien')
        for u,v,q,r in((-1.2,.4,1.6,1.7),(1.1,-.2,2.2,1.5),(0,.6,3.,1.9)): korona(g,x0+4.6+u,y0+4.8+v,z+q-.6,r,('aztlisj','aztlis') if q<2 else ('aztlis','aztlisc'))
        for u,v,d in((-2.2,-.6,2.6),(.9,-1.5,2.),(2.,-.8,1.2)): g.b(x0+4.6+u,y0+4.8+v,z+1.2-d,.14,.14,d,'aztlisc'); g.b(x0+4.6+u,y0+4.8+v,z+1.-d,.36,.36,.36,'aztroz')
        # schody z balustradami i głowami pierzastych kotów u dołu
        g.obj(); m=17; yb=y0-2.1; yt=PY+.28*(n-1)-(PD-(n-1)*2.1)/2+.2
        for i in range(m): Y=yb+(yt-yb)*i/(m-1); g.b(PX,(Y+yt+.6)/2,z*i/m,3.6,yt+.6-Y,z/m+.02,'aztkamj' if i%2 else 'aztplyt')
        for q in(-1,1):
            for i in range(m): Y=yb+(yt-yb)*i/(m-1); g.b(PX+q*2.2,(Y+yt+.6)/2,z*i/m,.86,yt+.6-Y,z/m+.4,'aztkam'); g.b(PX+q*2.2,Y,z*i/m+.42,.5,.1,.3,'aztcyn' if i%3==0 else 'aztkamc')
            X=PX+q*2.2; g.b(X,yb-.6,0,1.5,1.5,1.3,'aztkam'); g.b(X,yb-1.4,.2,1.1,.6,.6,'aztkamj'); g.b(X,yb-1.72,.24,.9,.1,.18,'tusz'); g.b(X,yb-.5,1.3,1.1,1.1,.4,'aztkamc')
            for p in(-1,1): g.b(X+p*.42,yb-1.38,.92,.34,.1,.3,'aztkuk'); g.b(X+p*.42,yb-1.44,.92,.12,.08,.3,'tusz'); g.b(X+p*.56,yb-.3,1.6,.36,.5,.5,'aztkam'); g.b(X+p*1.,yb-.4,.5,.6,.3,.9,'aztjad'); g.b(X+p*1.4,yb-.3,.7,.4,.24,.8,'aztcyn')
        # świątynia na szczycie: trzy wejścia, fryz z maską i grzebień dachu; przed nią daszek i luneta
        tx,ty=PX+.6,PY+2.4; g.obj(); g.b(tx,ty,z,5.6,3.2,2.4,'aztkamj'); g.b(tx,ty,z+2.3,6.,3.6,.3,'aztkamc'); g.b(tx,ty,z+2.6,5.8,3.4,1.1,'aztcyn'); g.b(tx,ty,z+3.7,6.1,3.7,.3,'aztkamc')
        for q in(-1.8,0,1.8): g.b(tx+q,ty-1.64,z,1.,.12,1.8,'tusz'); g.b(tx+q,ty-1.7,z+1.7,1.3,.14,.24,'aztkuk')
        for q in(-.9,.9): g.b(tx+2.84,ty+q,z,.12,.8,1.7,'tusz')
        greka(g,tx,ty-1.76,z+2.8,5,1.1,'aztkamj')
        for i in range(5): g.b(tx,ty+.4,z+4+i*.5,4.6-i*.7,1.,.52,'aztkam' if i%2 else 'aztkamj')
        for q in(-1.3,0,1.3): g.b(tx+q,ty-.14,z+4.3,.7,.14,.7,'aztmrok')
        g.b(tx-1.4,ty+.2,z+5.,1.4,1.1,.2,'aztmech'); g.b(tx+1.9,ty-1.76,z+3.2,.7,.2,1.,'aztlis')
        g.swiatlo(PX,y0-3,5)
        for q in(-1,1):                                    # misy z ogniem po bokach schodów (płomień jest namalowany)
            X=PX+q*4.6; Y=y0-1.3; g.obj(); g.b(X,Y,0,1.,1.,.9,'aztkamc'); g.b(X,Y,.9,1.7,1.7,.4,'aztkamj'); g.b(X,Y,1.3,1.1,1.1,.5,'ogien','glow'); g.b(X,Y,1.7,.7,.7,.6,'ogienj','glow'); g.b(X,Y,2.2,.36,.36,.4,'zloto','glow'); g.swiatlo(X,Y,4.4)
    def luneta(g,x,y,z):
        g.obj(.3)
        for a in(0,120,240):
            with g.at(x,y,z,a), pochyl(.42,0,0,-18): g.b(0,0,0,.16,.16,2.1,'wieko')
        with pochyl(x,y,z+2.1,40,30): g.b(0,0,-1.1,.5,.5,1.7,'zlotoc'); g.b(0,0,.5,.7,.7,1.2,'aztjad'); g.b(0,0,1.6,.8,.8,.16,'zloto')
    # ---------- brama na szlak i wrota ----------
    def brama(g,x,y):
        g.obj()
        for q in(-1,1):
            X=x+q*5.; g.b(X,y,0,3.2,2.8,.7,'aztkamc')
            for i in range(5): g.b(X,y,.7+i*1.16,2.5-(i%2)*.12,2.2,1.18,('aztkam','aztkamj')[i%2])
            twarz(g,X,y-1.2,2.2,.95,'aztkam','aztkamj','aztjadj'); greka(g,X,y-1.16,.9,2,1.,'aztcyn')
            g.b(X,y,6.4,3.,2.6,.5,'aztkamc'); g.b(X+q*.5,y-.2,6.9,1.4,2.2,.2,'aztmech')
            for i in range(3): g.b(X+q*(1.5+i*.1),y-.5-i*.5,3.+i,.18,.18,3.6-i*.8,'aztlis')
            g.b(X+q*2.6,y-.6,0,1.5,1.5,.7,'aztkam'); g.b(X+q*2.6,y-.6,.7,1.7,1.7,.3,'aztkamj'); g.b(X+q*2.6,y-.6,1.,1.,1.,.5,'ogien','glow'); g.b(X+q*2.6,y-.6,1.4,.6,.6,.6,'ogienj','glow'); g.b(X+q*2.6,y-.6,1.9,.3,.3,.4,'zloto','glow'); g.swiatlo(X+q*2.6,y-.6,4)
        g.b(x,y,6.,8.,2.,1.,'aztkam'); g.b(x,y,6.9,10.6,2.4,.5,'aztkamc'); g.b(x,y,7.4,6.6,1.8,1.7,'aztcyn'); g.b(x,y,9.1,7.2,2.2,.4,'aztkamc'); g.b(x,y,9.5,3.8,1.4,.6,'aztkam')
        twarz(g,x,y-1.,6.9,1.9,'aztkam','aztkamj','aztslo')
        for i in range(-4,5): g.b(x+i*.62,y+.1,9.9+(1.6-abs(i)*.22),.44,.3,1.1,('aztjad','aztcyn','aztjadj')[abs(i)%3]); g.b(x+i*.5,y+.1,9.6,.4,.36,1.9-abs(i)*.2,('aztlis','aztjad')[abs(i)%2])
        g.b(x-2.6,y-.7,7.3,1.,.6,.3,'aztmech'); g.b(x+3.,y-1.1,5.4,.16,.16,1.8,'aztlis'); g.b(x+3.,y-1.1,5.2,.36,.36,.36,'aztroz')
        g.b(x,y-1.16,4.5,8.3,.26,1.9,'kwoz'); g.b(x,y-1.2,4.35,8.5,.34,.22,'zlotoc'); g.b(x,y-1.2,6.3,8.5,.34,.22,'zlotoc')
    def wrota(g,x,y):                       # rama wrót: stary kamień, a w nim świeże pęknięcia czaru Grimalkina
        g.obj(.3); g.b(x,y-.6,0,10.4,5.,.22,'aztkamc'); g.b(x,y-.5,.22,8.8,3.8,.2,'aztkam')
        g.obj()
        for q in(-1,1):
            X=x+q*3.7
            for i in range(6): g.b(X+q*.08*(i%2),y,.2+i*1.05,1.9-(i%2)*.14,1.9,1.07,('aztkam','aztkamj')[i%2]); g.b(X-q*.2,y-.98,.45+i*1.05,.6,.08,.5,('chaosj','aztmrok')[i%2],'glow' if i%2==0 else 'plain')
            g.b(X+q*1.4,y-.8,0,1.3,1.3,.9,'aztkamc'); g.b(X+q*.6,y,6.5,1.1,1.2,.8,'aztkamc')
        g.b(x,y,6.3,8.6,2.,1.1,'aztkam'); g.b(x,y,7.4,7.,1.7,.6,'aztkamj'); g.b(x-.6,y,8.,3.4,1.4,.5,'aztkamc')
        for i in range(-3,4): g.b(x+i*1.,y-1.03,6.55,.5,.08,.56,'chaosj' if i%2 else 'aztcyn','glow' if i%2 else 'plain')
        g.b(x,y-1.1,6.4,1.5,.3,1.5,'aztkamj'); g.b(x,y-1.28,6.8,.8,.1,.6,'chaosj','glow'); g.b(x,y-1.34,6.8,.2,.08,.6,'tusz')
        g.b(x+2.8,y-.4,7.4,1.8,1.4,.24,'aztmech'); g.b(x+3.8,y-1.04,4.8,.18,.18,2.,'aztlis'); g.b(x-4.4,y-1.04,3.6,.18,.18,3.4,'aztlis')
        g.swiatlo(x,y-3.4,7,'fioletj')
    # ---------- obozowe rzeczy ----------
    PAS=('aztcyn','aztkuk','aztjad','krem','aztroz','aztcyn','krem','aztjad')
    def mata(g,x,y,rot,w,d,p=PAS):          # tkana mata w pasy z frędzlami
        g.typ(.12)
        with g.at(x,y,0,rot):
            n=len(p)
            for i,c in enumerate(p): g.b(-w/2+(i+.5)*w/n,0,0,w/n+.01,d,.05,c)
            for i in range(0,n,2): X=-w/2+(i+.5)*w/n; [g.b(X,-d/2+(k+.5)*d/4,.05,w/n*.5,.3,.02,p[(i+3)%n]) for k in range(4)]
            for q in(-1,1):
                for i in range(int(d/.5)): g.b(q*(w/2+.14),-d/2+.25+i*.5,0,.28,.16,.04,'krem')
    def stolek(g,x,y,c='aztcyn',k=1.): g.obj(); g.b(x,y,0,1.5*k,1.3*k,.5,'aztkamc'); g.b(x,y,.5,1.8*k,1.6*k,.24,'aztkam'); g.b(x,y,.74,1.5*k,1.3*k,.14,c)
    def slup(g,x,y,h=6.6): g.obj(); g.b(x,y,0,.9,.9,.5,'aztkamc'); g.b(x,y,.4,.36,.36,h-.4,'aztpien'); g.b(x,y,h-.9,.5,.5,.3,'aztcyn'); g.b(x,y,h,.6,.6,.3,'aztkuk')
    def namiot(g,x,y,rot,w,d,h,p):          # namiot z tkanych koców na dwóch tyczkach, wejście na -y
        g.obj(); n=6
        with g.at(x,y,0,rot):
            for i in range(n):
                q=1-i/n
                for k in range(8): g.b(0,-d/2+(k+.5)*d/8,i*h/n,w*q,d/8+.01,h/n+.02,p[(k+i//2)%len(p)] if i!=2 else 'krem')
            for i in range(5): g.b(0,-d/2-.03,i*h/n*.8,w*.52*(1-i/5),.1,h/n*.82,'tusz')
            for q in(-1,1): g.b(0,q*(d/2+.1),0,.3,.3,h+.9,'aztpien')
            g.b(0,0,h-.06,.34,d+1.,.3,'aztpien'); g.b(0,-d/2-.1,h+.9,.5,.5,.4,'aztkuk')
    def stragan(g,x,y):                     # lada na wysokości 1.6, kot stoi z tyłu (y+2.35), nad nim daszek z liści i kolorowa płachta
        g.obj(); g.b(x,y,0,7.4,1.9,1.36,'aztkam'); g.b(x,y-1.,0,7.6,.16,.3,'aztkamc')
        for i in range(5): g.b(x-3+i*1.5,y-.98,.4,1.1,.08,.76,'aztcyn' if i%2 else 'aztjad'); g.b(x-3+i*1.5,y-1.02,.58,.5,.08,.4,'aztkuk')
        g.b(x,y,1.36,8.,2.3,.24,'wieko'); g.b(x,y-1.05,.24,3.7,.1,.96,'papier')
        g.obj()
        for q in(-4.2,4.2): g.b(x+q,y+4.3,0,.42,.42,6.6,'aztpien'); g.b(x+q,y+.9,0,.38,.38,5.5,'aztpien')
        with pochyl(x,y+2.6,5.9,0,13):
            for i in range(9): g.b(-4+i,0,0,1.,4.4,.16,PAS[i%8])
            for i in range(9): g.b(-4+i,-2.15,-.42 if i%2 else -.56,.98,.14,.56,PAS[i%8])
            for i in range(6): g.b(-3.9+i*1.5,1.2+.3*(i%2),.16,1.3,2.6,.16,'aztlisj' if i%2 else 'aztlis')
        g.obj(); g.b(x,y+4.6,0,7.6,.3,4.4,'aztpien')
        for z in(1.6,3.): g.b(x,y+4.2,z,7.2,.8,.16,'wieko')
        for i,c in enumerate(('aztjad','aztcyn','aztkuk','aztglin','krem','aztjadj','aztroz')): g.b(x-3+i,y+4.1,1.76,.56,.5,.6+.25*(i%3),c); g.b(x-3+i*1.02,y+4.1,3.16,.5,.5,.5+.2*(i%2),('krem','aztglinj','aztcync','aztslo','aztjad','aztroz','aztglin')[i])
        for i in range(4): g.b(x-2.4+i*1.6,y+1.,4.5,.24,.24,.9,('aztcyn','aztkuk')[i%2]); g.b(x-2.4+i*1.6,y+1.,4.2,.18,.18,.3,'aztlis')      # papryka i kukurydza na sznurkach
        for u,v,c in((-5.5,2.2,'aztcyn'),(-6.2,.6,'aztkuk'),(-5.1,-.2,'aztmechj')): g.obj(); g.b(x+u,y+v,0,1.4,1.4,1.,'aztglinj'); g.b(x+u,y+v,.4,1.5,1.5,.2,'aztglin'); g.b(x+u,y+v,1.,1.1,1.1,.26,c); g.b(x+u,y+v,1.26,.6,.6,.2,c)
        for u,v,c in((5.5,2.8,'aztglin'),(6.3,1.5,'aztglinj')):
            g.obj()
            for z,w in((0,1.),(.4,1.5),(1.,1.6),(1.6,1.),(2.,.8)): g.b(x+u,y+v,z,w,w*.8,.5,c); g.b(x+u,y+v,z,w*.8,w,.5,c)
            g.b(x+u,y+v,1.1,1.64,1.3,.24,'aztcync'); g.b(x+u,y+v,2.4,1.1,1.1,.2,c); g.b(x+u,y+v,2.6,.7,.7,.02,'tusz')
    def oltarz(g,x,y):                      # podest zaklinacza: dwa stopnie, kocioł z kopalem, pióra
        g.obj(.3); g.b(x,y,0,6.6,5.4,.3,'aztkamc')
        g.obj(); g.b(x,y+.5,.3,5.2,3.6,.56,'aztkam'); greka(g,x,y-1.34,.36,4,1.2,'aztjad'); g.b(x,y+.5,.86,5.,3.4,.06,'aztcyn'); g.b(x,y+.5,.92,3.6,2.4,.05,'aztkuk')
        g.obj(); g.b(x,y+3.1,0,4.8,.9,4.2,'aztkam'); g.b(x,y+3.1,4.2,5.4,1.3,.5,'aztkamc'); twarz(g,x,y+2.7,1.5,1.5,'aztkamj','aztkam','fioletj')
        for i in range(-3,4): g.b(x+i*.62,y+3.1,4.7,.46,.26,1.8-abs(i)*.24,('aztjad','aztroz','fioletj')[abs(i)%3])
        for u,c in((-2.9,'aztjad'),(2.9,'aztroz')): g.obj(); g.b(x+u,y-.9,0,.9,.9,.8,'aztkamc'); g.b(x+u,y-.9,.8,1.3,1.3,.4,'aztglin'); g.b(x+u,y-.9,1.2,.8,.8,.2,'fioletj','glow'); g.b(x+u,y-.9,1.4,.4,.4,.3,'papier','glow')
        g.swiatlo(x,y-2.,5,'fioletj')
    def tarcza(g,x,y,r=0):                  # tarcza ze słońcem na stojaku
        g.obj()
        with g.at(x,y,0,r):
            for q in(-1,1): g.b(q*.8,.4,0,.25,.25,2.6,'aztpien')
            for z,w,h,c,o in((1.,2.9,1.7,'aztkuk',0),(.6,1.8,2.5,'aztkuk',0),(1.15,2.3,1.4,'aztcyn',.12),(.85,1.4,2.,'aztcyn',.12),(1.3,1.7,1.1,'krem',.2),(1.05,1.,1.6,'krem',.2),(1.55,.8,.6,'aztjad',.27)): g.b(0,-o,z,w,.3,h,c)
    def kukla(g,x,y):                       # worek z pyszczkiem psa, w pióropuszu
        g.obj(); g.b(x,y,0,.4,.4,3.4,'aztpien'); g.b(x,y,3.3,2.2,.3,.3,'aztpien'); g.b(x,y-.1,1.,1.7,1.4,2.2,'aztglinj'); g.b(x,y-.1,1.2,1.4,1.7,1.8,'aztglinj'); g.b(x,y-.1,2.6,1.75,1.75,.2,'aztcyn')
        for q in(-1,1): g.b(x+q*.36,y-.98,2.1,.24,.06,.3,'tusz'); g.b(x+q*.9,y-.1,2.5,.4,.7,.9,'aztglin')
        for q in(-.6,-.2,.2,.6): g.b(x+q,y,3.3,.3,.2,1.1-abs(q)*.5,'aztjad' if q*q<.1 else 'aztlisj')
        g.b(x,y-.98,1.7,.4,.06,.26,'tusz')
    def tablica(g,x,y):
        g.obj()
        for q in(-1.8,1.8): g.b(x+q,y,0,.36,.36,4.4,'aztpien'); g.b(x+q,y,4.4,.5,.5,.3,'aztkuk')
        g.b(x,y-.1,1.5,4.2,.24,2.5,'aztkam'); g.b(x,y-.1,1.4,4.4,.32,.2,'aztkamc'); g.b(x,y-.1,3.95,4.4,.32,.2,'aztcyn')
        for u,z,w,h,c in((-1.3,1.9,.9,1.2,'papier'),(-1.25,3.3,.7,.45,'krem'),(-.1,1.8,.95,1.75,'papier'),(1.15,2.6,.9,1.1,'krem'),(1.2,1.75,.7,.6,'papier')): g.b(x+u,y-.25,z,w,.05,h,c)
        for u,z,w,h,c in((-.1,2.4,.2,.75,'czerc'),(-.1,2.1,.2,.2,'czerc'),(-1.3,2.7,.55,.09,'szary'),(-1.35,2.45,.45,.09,'szary'),(1.15,3.3,.5,.09,'szary'),(1.1,3.05,.4,.09,'szary')): g.b(x+u,y-.3,z,w,.04,h,c)
    def lampa(g,x,y,h=2.4,r=4.2):           # kamienna lampka z kocim pyskiem
        g.obj(); g.b(x,y,0,1.1,1.1,.4,'aztkamc'); g.b(x,y,.4,.5,.5,h-.4,'aztkam'); g.b(x,y,h,1.3,1.3,.2,'aztkamj'); g.b(x,y,h+.2,.8,.8,.76,'swiatlo','glow'); g.b(x,y,h+.96,1.3,1.3,.24,'aztkamc')
        for q in(-.42,.42): g.b(x+q,y,h+1.2,.36,.36,.34,'aztkam')
        g.swiatlo(x,y,r)
    def boisko(g):                          # boisko do gry w piłkę: pochyła ściana z kamienną obręczą
        x,y=31,-6.2; g.obj()
        for z,h,d,c in((0,.7,3.2,'aztkam'),(.7,.7,2.4,'aztkamj'),(1.4,2.,1.4,'aztkam')): g.b(x,y+(3.2-d)/2,z,17.6,d,h,c); g.b(x,y+(3.2-d)/2,z+h-.24,17.8,d+.14,.26,'aztkamc')
        greka(g,x+5.2,y+.14,1.7,4,1.5,'aztcyn')
        for k in range(6): X=x-8+k*3.1+g.R(); mech(g,X,y+.4 if k%2 else y-1.5,3.36 if k%2 else .68,1.2+g.R())
        for i in range(8):
            with pochyl(x+.6,y-.5,2.9,i*45): g.b(0,0,.68,.72,.5,.44,'aztjad' if i%2 else 'aztjadj')
        g.b(x+.6,y,2.6,.6,1.,.6,'aztkamc')
        for q in(-1,1): X=x+q*9.6; g.obj(); [g.b(X,y+.6,i*1.1,1.9-.12*(i%2),1.9,1.12,('aztkam','aztkamj')[i%2]) for i in range(4)]; g.b(X,y+.6,4.4,2.2,2.2,.4,'aztkamc'); twarz(g,X,y-.36,1.7,.8,'aztkam','aztkamj','aztslo'); g.b(X-.3,y+.6,4.8,1.4,1.7,.2,'aztmech')
        g.b(x-5.4,y-.06,1.45,5.9,.26,1.6,'kwoz'); g.b(x-5.4,y-.1,1.3,6.1,.34,.2,'zlotoc'); g.b(x-5.4,y-.1,3.,6.1,.34,.2,'zlotoc')
        g.obj(); g.b(38.4,-11.4,0,1.5,1.1,1.4,'tusz'); g.b(38.4,-11.4,.14,1.7,1.4,1.1,'popielp'); g.b(38.4,-11.4,.3,1.1,1.6,.9,'popielp')      # gumowa piłka
        for q in range(9): X=23.+q*2.; g.obj(); g.b(X,-26.6+.2*(q%2),0,1.5,.9,.5 if q%3 else .8,('aztkam','aztkamj','aztkamc')[q%3])
    def kalendarz(g,x,y):                   # kamień słońca wpuszczony w plac: pierścień glifów, promienie i zewnętrzna obręcz
        g.typ(.12)
        for i in range(20):
            with g.at(x,y,0,i*18): g.b(3.3,0,0,1.2,.98,.05,'aztkamj'); g.b(3.3,0,.05,.6,.5,.02,('aztcyn','aztjad','aztkamc','aztkuk')[i%4])
        for i in range(8):
            with g.at(x,y,0,i*45+22.5):
                for k in range(4): g.b(4.5+k*.62,0,0,.64,2.3-k*.6,.06,'aztcyn' if i%2 else 'aztkuk')
                g.b(4.6,0,.06,.7,.8,.02,'krem')
            with g.at(x,y,0,i*45): g.b(5.1,0,0,1.5,.8,.05,'aztjad'); g.b(5.1,0,.05,.8,.36,.02,'aztjadj')
        for i in range(32):
            if i in(5,6,19,27): continue        # brakujące płyty
            with g.at(x,y,0,i*11.25): g.b(7.7,0,0,1.,1.36,.06,('aztkam','aztkamj')[i%2]); g.b(7.7,0,.06,.36,.5,.02,('aztkamc','aztcyn')[i%4==0])
    def milpa(g,x,y,nx,ny):                 # poletko kukurydzy
        g.typ(.12); g.b(x,y,0,nx*1.5+.6,ny*1.5+.4,.06,'aztsc')
        for i in range(nx):
            for j in range(ny):
                X,Y=x+(i-(nx-1)/2)*1.5,y+(j-(ny-1)/2)*1.5; h=2.+g.R()*.8; g.obj(.3); g.b(X,Y,0,.24,.24,h,'aztmechj')
                for q,a in enumerate((20,150,265)): lisc(g,X,Y,h*(.3+.18*q),a+g.R()*30,1.2,'aztlisj','aztmechj',.34,.6)
                g.b(X+.2,Y-.2,h*.5,.34,.34,.7,'aztkuk'); g.b(X+.2,Y-.2,h*.5+.7,.2,.2,.3,'aztglinj'); g.b(X,Y,h,.3,.3,.4,'aztslo')
    def drobne(g):
        kalendarz(g,FX,FY)
        for q in((PX,PY-1,10.6),(-26,-6.4,6.4),(18,15.4,8),(31,-6,9.6),(-26,-15,5),(-22,-13,2.4),(12,-7,4.8),(4,-15,4.4)): g.zajmij(*q)
        piramida(g); luneta(g,PX+3.5,PY-2.,7.75)
        # ---------- ognisko, maty, siedzenia ----------
        g.obj()
        for i in range(12): a=i*math.pi/6; g.b(FX+1.75*math.cos(a),FY+1.75*math.sin(a),0,.74,.74,.42+.12*(i%2),g.los(['aztkamc','aztkamj']))
        g.zajmij(FX,FY,8.4); g.swiatlo(FX,FY,9)
        mata(g,-6.4,-5.2,96,4.6,3.2); mata(g,-3.4,.6,40,4.4,3.,('aztjad','krem','aztcyn','krem','aztjad','aztkuk','aztjad','krem')); mata(g,6.6,-2.2,-64,4.6,3.2,('aztroz','aztkuk','aztroz','krem','aztcyn','krem','aztroz','aztkuk'))
        stolek(g,-3.6,-.2,'aztkuk'); stolek(g,5.7,-2.3,'aztjad'); stolek(g,-1.2,2.2,'aztroz',.8); stolek(g,6.4,-6.,'aztcyn',.8)
        g.obj(); g.b(-5.9,-4.7,0,1.9,1.9,.6,'aztkam'); g.b(-5.9,-4.7,.6,2.2,2.,.26,'aztkamj'); g.b(-5.9,-4.7,.8,1.7,1.5,.1,'aztcyn'); g.b(-7.1,-4.9,.2,.5,1.9,2.3,'aztkam')   # kamienny tron dziadka
        for q in(-1,1): g.b(-5.6,-4.7+q*1.1,.7,1.6,.36,.5,'aztkamc')
        g.obj(); g.b(3.2,-.6,0,1.4,1.4,.5,'aztkamc'); g.b(3.2,-.6,.5,1.9,1.9,.16,'aztglin'); [g.b(3.2+u,-.6+v,.66,.7,.26,.2,c) for u,v,c in((-.4,.4,'aztkuk'),(.4,.1,'aztslo'),(-.2,-.4,'aztkuk'))]      # placki i kukurydza na kamieniu
        # ---------- targ, ołtarz, tablica ----------
        stragan(g,3.6,8.6); g.zajmij(3.6,10,7.4); g.swiatlo(3.6,6,5)
        oltarz(g,-20.6,1.2); g.zajmij(-20.6,1.4,5.6)
        tablica(g,11.2,13.4); g.zajmij(11.2,12,4)
        ceiba(g,8.4,17.8,12.4,3.8)
        # ---------- brama, wrota ----------
        brama(g,18,15.4); wrota(g,-26,-6.4)
        # ---------- wielkie głowy ----------
        glowa(g,3.4,-16.4,1.3,8); g.zajmij(3.4,-16.4,5); glowa(g,-32.4,-14.4,.85,12,False); g.zajmij(-32.4,-14.4,3); glowa(g,13.6,-6.6,.66,-6,False); g.zajmij(13.6,-6.6,2.4)
        # ---------- hamak, namioty, poletko ----------
        slup(g,-17.6,-19.6,3.4); slup(g,-11.,-13.,3.4); palma(g,-30.6,-20.4,6.2,1.1,-1); g.zajmij(-30.6,-20.4,1.6); g.zajmij(-17.6,-19.6,1.4); g.zajmij(-11,-13,1.4); g.zajmij(-14.3,-16.3,3.6)
        g.obj(.3)
        for i in range(9):
            e=(i-4)/4; z=1.1+1.5*e*e; X,Y=-14.3+e*3.1,-16.3+e*3.1
            with g.at(X,Y,z,45): g.b(0,0,0,1.02,2.1-.9*abs(e),.16,PAS[i%8]); g.b(0,1.-.45*abs(e),.04,1.02,.2,.3,'krem'); g.b(0,-1.+.45*abs(e),.04,1.02,.2,.3,'krem')
        namiot(g,25.4,3.2,12,3.8,3.8,3.2,('aztcyn','krem','aztjad','krem')); g.zajmij(25.4,3.2,3.4); namiot(g,31.4,1.6,-8,3.4,3.6,2.9,('aztkuk','aztroz','krem','aztroz')); g.zajmij(31.4,1.6,3.2)
        milpa(g,27.4,8.6,5,2); g.zajmij(27.4,8.6,4.6)
        g.obj(); g.b(28.6,.2,0,.8,.8,.5,'aztkamc'); g.b(28.6,.2,.5,1.1,1.1,.5,'aztglin'); g.b(28.6,.2,1.,.7,.7,.06,'aztcync'); g.zajmij(28.6,.2,1.4)
        # ---------- boisko ----------
        boisko(g); tarcza(g,39.6,-15.6,-24); kukla(g,40.6,-20.6); kukla(g,22.6,-22.4); g.zajmij(31,-17,9)
        g.typ(.12)
        for u,v,w,d in((0,-.5,2.4,1.6),(0,-.6,1.5,2.),(-1.7,.7,.8,1.1),(-.62,1.5,.85,1.2),(.62,1.5,.85,1.2),(1.7,.7,.8,1.1)): g.b(31+u*1.1,-17+v*1.1,0,w*1.1,d*1.1,.03,'aztcyn')
        # ---------- cenote ----------
        for x,y,h,kr in((-21.4,-25.4,6.6,1),(1.4,-29.,5.,-1),(-.6,-23.,4.8,1)): palma(g,x,y,h,1.1,kr); g.zajmij(x,y,1.6)
        banan(g,-20.4,-30.4,4.2)
        for x,y in((-18.4,-25.4),(-17.6,-31.),(-2.2,-30.4),(-3.4,-24.6)): g.trzcina(x,y,1.1)
        for x,y,k in((-15.6,-28.6,'aztroz'),(-14.4,-25.6,None),(-6.6,-30.6,'papier'),(-5.4,-27.4,'aztroz'),(-10.,-31.,None)): g.lilia(x,y,'aztlisj',k)
        g.typ(.2)
        for a in range(-8,9):               # studnia bez dna na środku cenote
            for b in range(-5,6):
                X,Y=-10.5+a,-27.5+b; q=(a/6.4)**2+(b/3.6)**2+.16*g.szum(X,Y)
                if q<1 and g.wodaTu(X,Y): g.b(X,Y,-.46,1.,1.,.02,'aztjadc' if q<.42 else 'aztjad')
        g.obj(); g.b(-9.4,-21.6,0,2.2,1.8,.42,'aztkam'); g.b(-9.4,-21.6,.42,1.7,1.4,.08,'aztcyn'); g.obj(); g.b(-6.7,-21.4,0,1.,1.,.9,'aztglin'); g.b(-6.7,-21.4,.9,1.1,1.1,.12,'aztglinj'); g.b(-6.7,-21.4,.86,.5,.2,.5,'niebj'); g.zajmij(-8.4,-21.4,3.2)
        # ---------- skrytka, donice, lampy, girlandy ----------
        g.zajmij(-12.4,-9.4,2.2)
        for x,y,c in((-3.4,7.2,'aztroz'),(9.6,7.6,'aztslo'),(-17.4,-8.6,'aztroz')):
            g.obj(); g.b(x,y,0,1.1,1.1,.9,'aztglin'); g.b(x,y,.4,1.2,1.2,.24,'aztcync'); g.b(x,y,.9,1.3,1.3,.2,'aztglinj')
            for i in range(6): a=i*1.05; g.b(x+.42*math.cos(a),y+.42*math.sin(a),1.1+.2*(i%2),.42,.42,.46,c if i%2 else 'aztlis')
            g.zajmij(x,y,1.4)
        for x,y,r in((-20.6,-11.6,4.4),(-31.6,-9.8,4.),(-6.4,-16.6,4.4),(9.6,-13.4,4.4),(20.6,-11.4,4.2),(13.,6.,4.),(-15.4,-1.6,4.2),(20.6,5.,3.8)): lampa(g,x,y,2.3,r); g.zajmij(x,y,1.6)
        for x,y in((-4.4,5.4),(9.6,4.6)): slup(g,x,y,6.6); g.zajmij(x,y,1.2)
        g.rozrzuc(6,lambda g,x,y:ruina(g,x,y,g.los([.5,.62])),1.1,3); g.rozrzuc(22,lambda g,x,y:krzew(g,x,y,g.los([.5,.62]),g.los([('aztlis','aztlisj'),('aztmech','aztmechj')])),.8,1.2,lambda x,y:g.odSzlaku(x,y)>2.4)
        def plyta(g,x,y):                       # stara płyta z glifem w trawie
            g.typ(.12)
            with g.at(x,y,0,g.los([0,8,-10,45])): g.b(0,0,0,1.5,1.5,.05,'aztkamj'); g.b(0,0,.05,1.1,1.1,.02,'aztkam'); g.b(0,0,.07,.5,.5,.02,g.los(['aztcyn','aztjad','aztkamc'])); [g.b(u,v,.07,.2,.2,.02,'aztkamc') for u,v in((-.4,-.4),(.4,-.4),(-.4,.4),(.4,.4))]
        g.rozrzuc(12,plyta,1.,2.4,lambda x,y:g.odSzlaku(x,y)>2.8 and math.hypot(x-FX,y-FY)>10)
        def kamyk(g,x,y): g.obj(.3); g.b(x,y,0,.4,.3,.18,g.los(['aztkam','aztkamj','aztkamc']))
        g.rozrzuc(60,kamyk,.3,.5)
        def kwiatek(g,x,y): g.kwiat(x,y,g.los(['aztroz','papier','aztslo','aztcyn']))
        g.rozrzuc(110,kwiatek,.4,.4,lambda x,y:g.odSzlaku(x,y)>2.2 and math.hypot(x-FX,y-FY)>9.6)
        def trawka(g,x,y): g.obj(.3); [g.b(x+u,y+v,0,.12,.12,h,c) for u,v,h,c in((-.2,0,.5,'aztmechj'),(0,.1,.75,'aztmech'),(.2,-.05,.55,'aztmechj'))]
        g.rozrzuc(130,trawka,.3,.4,lambda x,y:g.odSzlaku(x,y)>1.8 and math.hypot(x-FX,y-FY)>9.6)
    def wejscie(g,x,y): pass
    BIOM=dict(ziemia=ziemia,spod=spod,drzewa=DZ,niskie=NI,drobne=drobne,wejscie=wejscie,fuga='aztkamc',kreska='aztmechc',rozstaw=4.,prog=6.2,woda=['aztwoda','aztwoda','aztwodaj'],
        brzegwody=lambda g,x,y:(g.obj(.3),g.b(x,y,0,.98,.98,.3+.2*(g.R()>.6),g.los(['aztkam','aztkamj','aztkamc'])),g.b(x,y,.3,.6,.6,.24,'aztmech') if g.R()<.3 else None) if g.R()<.86 else None)
