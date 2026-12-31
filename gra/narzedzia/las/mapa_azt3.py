# Strefa Azteków, kraina 3: miasto z boiskiem (THE BALL COURT). Schodkowe platformy z kolorowym tynkiem, domy z malowidłami, targ z kakao i papryką, kamienne obręcze, płaskorzeźby graczy, pióropusze na masztach, różowo kwitnące drzewa.
import os,sys,math
P=lambda a:math.radians(a)
def dysk(g,x,y,z,w,h,c,k='plain'): g.b(x,y,z,w,w*.5,h-.02,c,k); g.b(x,y,z,w*.5,w,h-.01,c,k); g.b(x,y,z,w*.8,w*.8,h,c,k)
def kula(g,x,y,z,r):                              # gumowa piłka
    for a,w,h in((0,.62,.24),(.2,.9,.3),(.46,1.,.34),(.78,.9,.3),(1.04,.6,.2)): dysk(g,x,y,z+a*r*.8,r*w,h*r*.8+.02,'a3gum')
    g.b(x-.2*r,y-.46*r,z+.5*r,.24*r,.16*r,.2*r,'a3gumj')
KW=[('a3roz','a3rozj','a3rozc'),('a3zol','a3zolj','a3zolc'),('a3rozj','a3pra','a3roz')]
def kwitnace(g,x,y,h,c=None):                    # drzewo trąbkowe: jasny pień, korona cała w kwiatach, płatki pod spodem
    g.obj(); x,y=round(x),round(y); a,b,d=c or g.los(KW)
    for q in(20,140,260):
        with g.at(x,y,0,q): g.b(.55,0,0,.9,.4,.4,'a3dre')
    g.b(x,y,0,.9,.9,h*.52,'a3drej'); g.b(x+.25,y-.2,.3,.5,.5,h*.4,'a3dre'); z=h*.46
    for q in(-40,80,200):
        with g.at(x,y,z,q): g.b(.8,0,0,1.5,.4,.4,'a3dre')
    for i,(X,Y,e,w) in enumerate(((-1.2,.9,.5,2.8),(1.3,.6,.2,2.9),(.2,-1.3,0.,2.7),(-.9,-.5,1.3,2.3),(.5,.5,1.9,2.9),(.3,.2,2.8,1.7))): dysk(g,x+X,y+Y,z+e,w,1.1,(d,a,a,b,a,b)[i]); g.b(x+X-.2*w,y+Y-.2*w,z+e+1.06,w*.3,w*.3,.24,b if i%2 else a)
    for i in range(6): q=P(i*61+9); g.b(x+math.cos(q)*(1.5+i%3*.4),y+math.sin(q)*(1.5+i%2*.6),0,.34,.3,.07,b if i%2 else a)
def kakaowiec(g,x,y,h,c=None):                   # kakaowiec: strąki rosną prosto z pnia
    g.obj(); x,y=round(x),round(y); g.b(x,y,0,.8,.8,h*.6,'a3kak'); g.b(x-.2,y+.2,0,.6,.6,h*.5,'a3kakc'); g.b(x,y,0,1.5,1.5,.24,'a3lisc'); z=h*.5
    for i,(q,e,k) in enumerate(((-60,.9,'a3pap'),(20,1.5,'a3zol'),(-110,1.9,'a3zol'),(-20,2.3,'a3pap'))):
        if e<z:
            with g.at(x,y,e,q): g.b(.62,0,0,.46,.42,.8,k); g.b(.62,0,.76,.26,.26,.2,'a3lisc')
    for i in range(7):
        with g.at(x,y,z+(.0,.5,.2)[i%3],i*51+10): g.b(1.3,0,0,1.9,1.1,.5,'a3lis' if i%2 else 'a3lisc'); g.b(2.2,0,-.3,.8,.8,.44,'a3lisj' if i%2 else 'a3lis')
    dysk(g,x,y,z+.7,3.,.8,'a3lis'); dysk(g,x+.2,y+.1,z+1.48,1.9,.6,'a3lisj')
def cyprys(g,x,y,h,c=None):                      # równo przycięte drzewko w malowanej donicy
    g.obj(); x,y=round(x),round(y); g.b(x,y,0,1.7,1.7,1.1,'a3tyk'); g.b(x,y,.4,1.8,1.8,.3,'a3kre'); g.b(x,y,1.1,1.9,1.9,.2,'a3tykc'); g.b(x,y,1.3,.5,.5,.6,'a3dre')
    for i in range(4): w=(1.9,1.7,1.4,1.)[i]; dysk(g,x,y,1.7+i*(h-2.2)/4,w,(h-2.2)/4-.06,'a3lis' if i%2 else 'a3lisc')
    g.b(x,y,h-.5,.4,.4,.5,'a3lisj')
def papryka(g,x,y,k=1.,c='a3pap'):               # krzak papryki
    g.obj(); g.b(x,y,0,.9*k,.9*k,.4*k,'a3lisc'); dysk(g,x,y,.35*k,1.6*k,.6*k,'a3lis'); dysk(g,x,y,.93*k,1.*k,.4*k,'a3lisj')
    for i in range(6): q=P(i*60+15); g.b(x+math.cos(q)*.85*k,y+math.sin(q)*.85*k,(.2+.24*(i%3))*k,.3*k,.3*k,.55*k,c if i%4 else 'a3zol'); g.b(x+math.cos(q)*.85*k,y+math.sin(q)*.85*k,(.74+.24*(i%3))*k,.2*k,.2*k,.12*k,'a3lisc')
def kwietnik(g,x,y,k=1.,c='a3zol'):              # kamienna skrzynka z kwiatami
    g.obj(); g.b(x,y,0,1.9*k,1.9*k,.6*k,'a3kam'); g.b(x,y,.5*k,2.1*k,2.1*k,.2*k,'a3kamj'); g.b(x,y,.68*k,1.6*k,1.6*k,.1,'a3kakc')
    for a in(-.5,0,.5):
        for b in(-.5,0,.5): g.b(x+a*k,y+b*k,.76*k,.4*k,.4*k,(.3+.2*(abs(a+b)<.3))*k,'a3lis'); g.b(x+a*k,y+b*k,(1.02+.2*(abs(a+b)<.3))*k,.46*k,.46*k,.26*k,c if (a+b)%1 else 'a3rozj')
def kukurydza(g,x,y,k=1.,n=5):                   # kępa kukurydzy z kolbami
    g.obj(); g.b(x,y,0,1.7*k,1.5*k,.3*k,'a3ziec')
    for i,(a,b,h) in enumerate(((-.5,.35,2.5),(.45,.4,2.8),(0,-.4,2.3),(-.6,-.45,1.9),(.6,-.4,2.))[:n]):
        X,Y=x+a*k,y+b*k; g.b(X,Y,.2,.3*k,.3*k,h*k,'a3lis'); g.b(X,Y,(h+.1)*k,.26*k,.26*k,.6*k,'a3zolc'); g.b(X+.22*k,Y-.22*k,h*.5*k,.36*k,.36*k,.7*k,'a3kuk'); g.b(X+.22*k,Y-.22*k,h*.5*k-.16,.44*k,.44*k,.34*k,'a3lisj')
        for q in(i*50,i*50+180):
            with g.at(X,Y,h*.4*k,q): g.b(.5*k,0,0,.8*k,.3*k,.2*k,'a3lisj'); g.b(.95*k,0,-.2*k,.34*k,.3*k,.3*k,'a3lis')
def blok(g,x,y,k=1.,n=0):                        # obrobiony kamień z gliniastym malowidłem
    g.obj(); g.b(x,y,0,1.7*k,1.7*k,1.*k,'a3kam'); g.b(x,y,.98*k,1.5*k,1.5*k,.14*k,'a3kamj'); g.b(x,y-.86*k,.2*k,1.1*k,.1,.6*k,('a3tyk','a3tur','a3nie')[n%3]); g.b(x,y-.92*k,.36*k,.5*k,.06,.28*k,'a3kre'); g.b(x+.86*k,y,.2*k,.1,1.1*k,.6*k,('a3tur','a3zol','a3tyk')[n%3])
    if n%2: g.b(x-.9*k,y-.7*k,0,.8*k,.7*k,.6*k,'a3kamc'); g.b(x-.2*k,y+.2*k,1.1*k,.7*k,.7*k,.5*k,'a3kam')
def klasa(g,x,y,z,w,d,h,c,c2,k='a3kre'):         # jeden stopień platformy: pochyły dół, panel z malowidłem i gzyms
    g.b(x,y,z,w+.3,d+.3,h*.34,'a3kam'); g.b(x,y,z+h*.34,w,d,h*.5,c); g.b(x,y,z+h*.84,w+.4,d+.4,h*.16+.02,k)
    n=max(2,int(w/1.5))
    for i in range(n): X=-w/2+(i+.5)*w/n; g.b(x+X,y-d/2-.04,z+h*.44,w/n*.5,.12,h*.3,c2); g.b(x+w/2+.04,y+X*d/w,z+h*.44,.12,d/n*.5,h*.3,c2)
def piramida(g,x,y,k=1.,c=('a3tyk','a3zol')):    # schodkowa platforma ze świątynią kotka na szczycie
    g.obj(); x,y=round(x),round(y); z=0
    for i in range(4): w=(10.4,8.2,6.,4.)[i]*k; klasa(g,x,y,z,w,w,1.5*k,c[0] if i%2==0 else 'a3kre',c[1] if i%2==0 else 'a3tur','a3kre' if i%2==0 else 'a3tykj'); z+=1.5*k
    for s in(0,1):                               # schody na obu widocznych bokach, z balustradą
        for i in range(12):
            t=i/12; D=(5.9-t*4.2)*k; H=(t+1/12)*6*k
            if s==0: g.b(x,y-D,0,2.*k,.5*k,H,'a3kamj' if i%2 else 'a3kam'); [g.b(x+q*1.25*k,y-D,0,.5*k,.52*k,H+.34*k,'a3kre') for q in(-1,1)]
            else: g.b(x+D,y,0,.5*k,2.*k,H,'a3kamj' if i%2 else 'a3kam'); [g.b(x+D,y+q*1.25*k,0,.52*k,.5*k,H+.34*k,'a3kre') for q in(-1,1)]
    g.b(x,y,z,2.9*k,2.9*k,1.9*k,'a3kre'); g.b(x,y-1.46*k,z,1.1*k,.12,1.4*k,'a3kakc'); g.b(x+1.46*k,y,z,.12,1.1*k,1.4*k,'a3kakc'); g.b(x,y,z+1.9*k,3.3*k,3.3*k,.4*k,c[0]); g.b(x,y,z+2.3*k,2.6*k,2.6*k,1.1*k,'a3tur')
    for s in(-1,1): g.b(x+s*.85*k,y-.85*k*0,z+3.4*k,.6*k,.6*k,.7*k,'a3tur'); 
    for q in(-.6,0,.6): g.b(x+q*k,y-1.34*k,z+2.5*k,.36*k,.12,.6*k,'a3zol'); g.b(x+1.34*k,y+q*k,z+2.5*k,.12,.36*k,.6*k,'a3zol')
def dom(g,x,y,k=1.,c=('a3tyk','a3kre','a3tur')): # dom z płaskim dachem, malowany pas, markiza, dzbany i suszące się papryki
    g.obj(); x,y=round(x),round(y); w,d=6.*k,5.*k; g.b(x,y,0,w+.8,d+.8,.5,'a3kam'); g.b(x,y,.5,w,d,3.*k,c[1]); g.b(x,y,.5,w+.1,d+.1,1.*k,c[0]); g.b(x,y,.5+1.*k,w+.14,d+.14,.24,'a3zol'); z=.5+3.*k
    g.b(x,y,z,w+.6,d+.6,.4,c[0]); g.b(x,y,z+.4,w-.4,d-.4,.1,'a3krec')
    for i in range(5): g.b(x-w/2+.5+i*(w-1)/4,y-d/2,z+.38,.6*k,.6*k,.6*k,c[2]); g.b(x+w/2,y-d/2+.5+i*(d-1)/4,z+.38,.6*k,.6*k,.6*k,c[2])
    g.b(x-.9*k,y-d/2-.06,.5,1.5*k,.14,2.2*k,'a3kakc'); g.b(x-.9*k,y-d/2-.12,2.6*k,1.9*k,.24,.3,'a3kam')
    for i in range(5): g.b(x-1.9*k+i*.5*k,y-d/2-.8*k,2.75*k-.0,.5*k,1.5*k,.2,'a3kre' if i%2 else c[0])
    for q in(-2.1,.3): g.b(x+q*k,y-d/2-1.4*k,.0,.24,.24,2.75*k,'a3dre')
    g.b(x+1.7*k,y-d/2-.06,1.7*k,1.1*k,.14,1.*k,'a3kakc'); g.b(x+1.7*k,y-d/2-.1,1.6*k,1.4*k,.2,.24,'a3tur')
    for i,q in enumerate((-1.4,-.2,1.)):         # malowidło na bocznej ścianie: słońce, kot, piłka
        g.b(x+w/2+.06,y+q*k,1.9*k,.12,.8*k,.8*k,('a3zol','a3tur','a3tyk')[i]); g.b(x+w/2+.1,y+q*k,2.1*k,.1,.4*k,.4*k,('a3tyk','a3zol','a3kre')[i])
    for i in range(4): g.b(x+w/2+.26,y-1.9*k+i*.24*k,1.1*k+(i%2)*.2,.3,.26*k,.7*k,'a3pap')
    g.b(x-1.4*k,y+1.*k,z+.45,1.4*k,1.2*k,.9*k,c[1]); g.b(x-1.4*k,y+1.*k,z+.45+.9*k,1.7*k,1.5*k,.24,c[2])
def trybuna(g,x,y,k=1.):                         # trybuna: cztery ławy, kolorowe poduszki, chorągwie z piór i daszek
    g.obj(); x,y=round(x),round(y)
    with g.at(x,y,0,45,k):
        for i in range(4): g.b(0,-2.4+i*1.5,0,10.,1.6,.9+i*.9,('a3kam','a3tyk','a3kam','a3tyk')[i]); g.b(0,-2.4+i*1.5,.88+i*.9,10.2,1.7,.2,'a3kamj' if i%2==0 else 'a3kre')
        for i in range(4):
            for j in range(5):
                if (i*3+j*2)%4: g.b(-4+j*2.+(i%2)*.5,-2.6+i*1.5,1.08+i*.9,.9,.9,.24,('a3zol','a3tur','a3roz','a3nie')[(i+j)%4])
        for q in(-1,1): g.b(q*5.3,-.2,0,.9,6.4,2.4,'a3kre'); g.b(q*5.3,2.6,0,1.,1.,5.4,'a3tyk'); g.b(q*5.3,2.6,5.4,1.4,1.4,.3,'a3zol')
        g.b(0,3.4,3.6,10.,.5,2.8,'a3kre'); g.b(0,3.1,4.3,8.6,.2,.9,'a3tyk'); [g.b(-3.6+i*1.2,2.98,4.44,.6,.12,.6,'a3zol' if i%2 else 'a3tur') for i in range(7)]
        for i in range(9): g.b(-4.4+i*1.1,3.4,6.4,.6,.5,1.1+.5*(i%2),('a3tur','a3roz','a3zol')[i%3])
KOS=[('a3pap','a3kre'),('a3tur','a3kre'),('a3zol','a3tyk')]
def stragan(g,x,y,rot=0,n=0):                    # stragan: pasiasta markiza, lada i towar: 0 kakao, 1 papryki, 2 pióra i tkaniny
    g.obj(); c=KOS[n%3]
    with g.at(x,y,0,rot):
        for a in(-1.8,1.8): g.b(a,-1.,0,.34,.34,2.5,'a3dre'); g.b(a,1.,0,.34,.34,3.1,'a3dre')
        for i in range(8): g.b(-1.93+i*.55,-.75,2.5,.56,1.4,.22,c[i%2]); g.b(-1.93+i*.55,.55,2.82,.56,1.4,.22,c[i%2]); g.b(-1.93+i*.55,-1.42,2.24,.5,.2,.4,c[i%2])
        g.b(0,-.6,0,3.4,1.1,1.,'a3drej'); g.b(0,-1.18,.2,3.,.1,.5,c[0]); g.b(0,-.6,1.,3.6,1.3,.14,'a3dre')
        if n==0:
            for i in range(3): X=-1.1+i*1.1; dysk(g,X,-.6,1.14,.9,.4,'a3krec'); dysk(g,X,-.6,1.5,.7,.16,('a3kak','a3kakc','a3kakj')[i])
        elif n==1:
            for i in range(3): X=-1.1+i*1.1; g.b(X,-.6,1.14,.9,.9,.3,'a3drej'); [g.b(X-.22+.22*j,-.6+.2*(j%2),1.4,.24,.5,.3,('a3pap','a3zol','a3lisj')[i]) for j in range(3)]
        else:
            for i in range(3): X=-1.1+i*1.1; g.b(X,-.6,1.14,.8,.9,.3,('a3nie','a3roz','a3tur')[i]); g.b(X,-.6,1.42,.7,.8,.24,('a3zol','a3fio','a3kre')[i])
            for i in range(5): g.b(-1.4+i*.7,.9,1.2,.4,.2,1.4,('a3tur','a3roz','a3zol','a3nie','a3pap')[i])
def worki(g,x,y,k=1.):                           # worki z ziarnem kakao
    g.obj()
    for a,b,e,c in((-.7,.3,1.,'a3kak'),(.65,.35,.9,'a3kakj'),(0,-.6,.8,'a3kakc')): X,Y,q=x+a*k,y+b*k,k*e; dysk(g,X,Y,0,1.35*q,.9*q,'a3krec'); dysk(g,X,Y,.86*q,1.1*q,.34*q,'a3kre'); dysk(g,X,Y,1.14*q,.84*q,.16*q,c); g.b(X-.2*q,Y-.66*q,.3*q,.5*q,.12,.4*q,'a3tyk')
def kosz(g,x,y,k=1.,n=0):                        # kosze z papryką, kukurydzą, strąkami
    g.obj()
    for i,(a,b,e) in enumerate(((-.5,.2,1.),(.7,-.3,.8))):
        X,Y,q=x+a*k,y+b*k,k*e; dysk(g,X,Y,0,1.2*q,.8*q,'a3drej'); dysk(g,X,Y,.3*q,1.26*q,.2*q,'a3dre'); dysk(g,X,Y,.76*q,1.3*q,.16*q,'a3dre'); c=('a3pap','a3kuk','a3roz')[(i+n)%3]
        for j in range(5): w=P(j*72); g.b(X+math.cos(w)*.3*q,Y+math.sin(w)*.3*q,.86*q,.36*q,.36*q,(.3+.1*(j%2))*q,c if j%3 else 'a3lisj')
def czekolada(g,x,y,k=1.):                       # palenisko z garem kakao: para i bąble
    g.obj(); dysk(g,x,y,0,2.2*k,.4*k,'a3kamc'); [g.b(x+math.cos(P(q))*.8*k,y+math.sin(P(q))*.8*k,.3*k,.5*k,.5*k,.4*k,'a3kam') for q in range(0,360,60)]; g.b(x,y,.36*k,1.*k,1.*k,.3*k,'a3papj','glow'); g.b(x,y,.4*k,.6*k,.6*k,.4*k,'swiatlo','glow')
    dysk(g,x,y,.8*k,1.8*k,1.*k,'a3tyk'); dysk(g,x,y,1.2*k,1.86*k,.24*k,'a3zol'); dysk(g,x,y,1.78*k,2.*k,.2*k,'a3tykc'); dysk(g,x,y,1.96*k,1.5*k,.06,'a3kak'); g.b(x-.2*k,y-.2*k,2.*k,.4*k,.4*k,.16*k,'a3kakj'); g.b(x+.3*k,y+.2*k,2.*k,.3*k,.3*k,.12*k,'a3pra'); g.b(x+.5*k,y+.3*k,1.9*k,.2*k,.2*k,1.2*k,'a3dre'); g.swiatlo(x,y,4.5)
def obrecz(g,x,y,rot=0,k=1.):                    # mur boiska z kamienną obręczą
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,.5,0,4.6,1.4,1.,'a3kam'); g.b(0,.6,1.,4.2,1.1,3.6,'a3kre'); g.b(0,.6,1.,4.3,1.2,.9,'a3tyk'); g.b(0,.5,4.6,4.8,1.6,.4,'a3tur'); [g.b(-1.8+i*1.2,.4,5.,.7,1.,.5,'a3tyk' if i%2 else 'a3zol') for i in range(4)]
        # obręcz jest pionowa i wystaje ze ściany
        for i in range(12): q=P(i*30); g.b(math.cos(q)*1.12,-.5,2.6+math.sin(q)*1.12,.6,.9,.6,'a3zol')
        g.b(0,.0,2.1,1.7,.12,1.7,'a3kakc')
        for q in(-1,1): g.b(q*1.8,-.02,1.9,.6,.14,1.6,'a3zol'); g.b(q*1.8,-.08,2.3,.34,.1,.8,'a3tyk')
def stela(g,x,y,rot=45,k=1.,n=0):                # płaskorzeźba: gracz z piłką
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,2.6,1.4,.5,'a3kamc'); g.b(0,0,.5,2.2,.8,3.6,'a3kam'); g.b(0,0,4.1,2.5,1.,.3,'a3kamj'); [g.b(q*.7,0,4.4,.5,.7,.6,'a3kamj') for q in(-1,1)]; g.b(0,-.42,.7,1.8,.1,3.1,'a3tyk' if n==0 else 'a3turc')
        g.b(-.1,-.52,1.7,.8,.16,.9,'a3kre'); g.b(-.1,-.54,2.6,.8,.2,.7,'a3kre'); [g.b(-.1+q*.26,-.54,3.3,.24,.2,.24,'a3kre') for q in(-1,1)]; g.b(-.4,-.52,.9,.34,.16,.8,'a3kre'); g.b(.3,-.52,1.1,.34,.16,.6,'a3kre'); g.b(.5,-.52,1.9,.6,.16,.3,'a3kre'); dysk(g,.62,-.5,2.3 if n==0 else 1.,.5,.5,'a3zol')
        for i in range(3): g.b(-.6+i*.3,-.54,3.45+.1*(i%2),.24,.16,.34,('a3zol','a3roz','a3tur')[i])
def gracz(g,x,y,k=1.,rot=45):                    # kamienny kot z piłką na głowie
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,2.2,2.2,.5,'a3kamc'); g.b(0,0,.5,1.8,1.8,1.3,'a3tyk'); g.b(0,-.92,.7,1.2,.1,.8,'a3zol'); g.b(.92,0,.7,.1,1.2,.8,'a3zol'); g.b(0,0,1.8,2.1,2.1,.24,'a3kre'); z=2.04
        for q in(-1,1): g.b(q*.36,0,z,.46,.6,.7,'a3kam')
        g.b(0,0,z+.7,1.3,1.,1.,'a3kam'); g.b(0,0,z+.8,1.5,1.2,.4,'a3tur'); g.b(0,-.1,z+1.7,1.5,1.3,1.1,'a3kamj'); [g.b(q*.5,-.1,z+2.8,.4,.4,.4,'a3kamj') for q in(-1,1)]; [g.b(q*.34,-.78,z+2.2,.3,.08,.3,'a3kakc') for q in(-1,1)]; g.b(0,-.8,z+1.9,.5,.08,.16,'a3kakc')
        for q in(-1,1): g.b(q*.95,-.1,z+1.1,.4,.5,1.6,'a3kam')
        kula(g,0,-.1,z+3.2,1.7)
def maszt(g,x,y,k=1.,n=0):                       # maszt z pióropuszem i proporcem
    g.obj(); c=(('a3tur','a3roz','a3zol'),('a3pap','a3zol','a3nie'),('a3roz','a3fio','a3turj'))[n%3]; g.b(x,y,0,1.1*k,1.1*k,.6*k,'a3kam'); g.b(x,y,.6*k,.34*k,.34*k,4.*k,'a3dre'); dysk(g,x,y,4.4*k,.9*k,.5*k,'a3zol')
    with g.at(x,y,4.6*k,45):
        for i in range(-3,4): h=(2.2-abs(i)*.36)*k; g.b(i*.42*k,.0,.1,.44*k,.26*k,h,c[abs(i)%3]); g.b(i*.42*k,-.04,h,.34*k,.24*k,.3*k,c[(abs(i)+1)%3])
        g.b(0,-.3,-2.4*k,1.4*k,.2,1.9*k,c[0]); g.b(0,-.42,-1.8*k,.7*k,.1,.7*k,c[2]); [g.b(q*.45*k,-.3,-2.8*k,.4*k,.2,.44*k,c[1]) for q in(-1,0,1)]
def suszarka(g,x,y,rot=0):                       # stojak z papryką i kolbami
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1.6,1.6): g.b(q,0,0,.4,.4,2.6,'a3dre'); g.b(q,0,2.6,.56,.56,.2,'a3zol')
        g.b(0,0,2.2,3.4,.34,.34,'a3drej')
        for i in range(5): X=-1.2+i*.6; c=('a3pap','a3kuk')[i%2]; g.b(X,-.1,1.4-.2*(i%3),.44,.4,.9+.2*(i%3),c); g.b(X,-.1,1.24-.2*(i%3),.3,.3,.3,'a3papc' if i%2==0 else 'a3lisj')
def pilki(g,x,y,k=1.):                           # stojak z gumowymi piłkami
    g.obj(); g.b(x,y,0,3.*k,1.7*k,.3*k,'a3dre'); [g.b(x+q*1.5*k,y,0,.3*k,1.8*k,1.*k,'a3drej') for q in(-1,1)]
    for a,b,z in((-.85,0,.3),(0,0.,.3),(.85,0,.3),(-.42,0,1.),(.42,0,1.)): kula(g,x+a*k,y+b*k,z*k,.9*k)
def ognisko(g,x,y,k=1.):                         # kadzielnica na słupku, różowe światło
    g.obj(); g.b(x,y,0,1.*k,1.*k,.3*k,'a3kamc'); g.b(x,y,.3*k,.6*k,.6*k,1.5*k,'a3tyk'); g.b(x,y,.9*k,.7*k,.7*k,.26*k,'a3zol'); dysk(g,x,y,1.8*k,1.4*k,.4*k,'a3kam'); dysk(g,x,y,2.16*k,1.*k,.4*k,'a3papj','glow'); g.b(x,y,2.4*k,.56*k,.56*k,.7*k,'swiatlo','glow'); g.b(x+.1*k,y,3.*k,.28*k,.28*k,.4*k,'a3rozj','glow'); g.swiatlo(x,y,5.)
def fontanna(g,x,y,k=1.):                        # kwadratowy basen z głową ptaka, z której leci woda
    g.obj(); x,y=round(x),round(y); g.b(x,y,0,7.*k,7.*k,.5*k,'a3kamc'); g.b(x,y,.48*k,6.4*k,6.4*k,.6*k,'a3kre'); [(g.b(x+q*2.9*k,y,.5*k,.7*k,6.5*k,.9*k,'a3tyk'),g.b(x,y+q*2.9*k,.5*k,6.5*k,.7*k,.9*k,'a3tyk')) for q in(-1,1)]; g.b(x,y,1.*k,5.2*k,5.2*k,.1,'a3wod'); g.b(x-.3*k,y-.3*k,1.08*k,3.6*k,3.6*k,.06,'a3wodj')
    [g.b(x+a*2.9*k,y+b*2.9*k,.5*k,1.*k,1.*k,1.4*k,'a3tur') for a in(-1,1) for b in(-1,1)]; [g.b(x+a*2.9*k,y+b*2.9*k,1.9*k,1.2*k,1.2*k,.24*k,'a3zol') for a in(-1,1) for b in(-1,1)]
    with g.at(x,y,1.*k,45,k): g.b(0,1.,0,2.2,1.8,2.6,'a3kam'); g.b(0,.7,2.4,2.,2.,1.7,'a3kamj'); g.b(0,-.6,2.6,.8,1.,.6,'a3zol'); [g.b(q*.7,-.34,3.2,.5,.12,.5,'a3kakc') for q in(-1,1)]; [g.b(i*.5,1.2,4.,.46,.5,1.6-abs(i)*.3,('a3tur','a3roz','a3zol')[abs(i)%3]) for i in range(-2,3)]; g.b(0,-1.1,0,.6,.5,2.7,'a3wodj'); g.b(0,-1.3,.1,1.4,1.,.2,'papier')
def ceiba(g,x,y): kwitnace(g,x,y,8.4,KW[0])
# ---------- drobiazgi bez kolizji ----------
def glif(g,x,y,r=0,n=0):
    g.obj(.3)
    with g.at(x,y,0,r):
        g.b(0,0,0,1.7,1.7,.06,'a3kamj'); g.b(0,0,.06,1.44,1.44,.02,'a3kam')
        if n==0: dysk(g,0,0,.08,1.,.02,'a3tyk'); g.b(0,0,.1,.4,.4,.02,'a3zol')
        elif n==1: g.b(0,0,.08,1.,.24,.02,'a3tur'); g.b(0,.34,.08,.24,.24,.02,'a3tur'); g.b(-.36,.34,.08,.24,.24,.02,'a3tur'); g.b(.36,.34,.08,.24,.24,.02,'a3tur'); g.b(0,-.34,.08,1.,.24,.02,'a3tur')
        else: g.b(0,-.1,.08,.8,.6,.02,'a3nie'); [g.b(q*.28,.34,.08,.24,.24,.02,'a3nie') for q in(-1,1)]; [g.b(q*.2,-.05,.1,.14,.14,.02,'a3kre') for q in(-1,1)]
def platki(g,x,y,c='a3roz'):
    g.obj(.3)
    for i in range(5): g.b(x+g.R()*1.6-.8,y+g.R()*1.6-.8,0,.26,.2,.06,c if i%2 else 'a3rozj')
def papryczki(g,x,y):
    g.obj(.3)
    for _ in range(3): a,b=g.R()*1.1-.55,g.R()*1.1-.55; g.b(x+a,y+b,0,.44,.2,.18,'a3pap'); g.b(x+a+.26,y+b,.02,.16,.16,.14,'a3lis')
def ziarna(g,x,y):
    g.obj(.3)
    for _ in range(6): g.b(x+g.R()*1.2-.6,y+g.R()*1.2-.6,0,.2,.16,.12,g.los(['a3kak','a3kakj','a3kuk']))
def kepa(g,x,y):
    g.obj(.3)
    for i in range(4): g.b(x+g.R()*.7-.35,y+g.R()*.7-.35,0,.14,.14,.3+g.R()*.4,g.los(['a3lisj','a3lis']))
def paproc(g,x,y,k=.8): g.paproc(x,y,k,g.los(['a3lis','a3lisj','a3lisc']))
def dywanik(g,x,y,n=0):                          # tkanina rozłożona na bruku
    g.obj(.3); c=(('a3tyk','a3zol','a3tur'),('a3nie','a3kre','a3roz'))[n%2]; g.b(x,y,0,2.8,1.8,.06,c[0]); [g.b(x-1.+i*.5,y,.06,.2,1.7,.02,c[1+i%2]) for i in range(5)]; [g.b(x-1.5,y-.7+i*.35,0,.24,.14,.05,c[1]) for i in range(5)]
def lotos(g,x,y,k=1.,kw=None):
    g.obj(.3); dysk(g,x,y,-.45,1.6*k,.12,'a3lisj'); g.b(x+.4*k,y-.4*k,-.4,.5*k,.14*k,.1,'a3lis')
    if kw: [g.b(x+math.cos(P(i*72))*.26*k,y+math.sin(P(i*72))*.26*k,-.33,.32*k,.32*k,.34*k,kw) for i in range(5)]; g.b(x,y,-.33,.26*k,.26*k,.5*k,'a3zol')
def tron(g,x,y):                                 # ława trenera i tablica wyników z kropek i kresek
    g.obj(); g.b(x,y,0,8.6,8.6,.6,'a3kam'); g.b(x,y,.58,7.8,7.8,.5,'a3kre')
    with g.at(x,y,1.06,45):
        g.b(0,-.6,0,4.6,1.8,1.1,'a3tyk'); g.b(0,-.6,1.1,4.8,2.,.24,'a3zol'); [g.b(-1.5+i*1.5,-.7,1.32,1.2,1.4,.24,('a3tur','a3roz','a3tur')[i]) for i in range(3)]
        for q in(-1,1): g.b(q*3.2,1.4,0,.9,.9,6.,'a3tyk'); g.b(q*3.2,1.4,6.,1.3,1.3,.4,'a3zol'); [g.b(q*3.2+(i-1)*.44,1.4,6.4,.42,.4,1.5-.4*abs(i-1),('a3roz','a3tur','a3roz')[i]) for i in range(3)]
        g.b(0,1.5,2.4,5.6,.6,3.4,'a3kam'); g.b(0,1.16,2.7,5.,.14,2.8,'a3kakc'); g.b(0,1.06,2.7,.24,.12,2.8,'a3zol')
        for s,n in((-1,3),(1,2)):                # wynik: kropka = 1, kreska = 5
            g.b(s*1.35,1.04,3.1,1.6,.12,.36,'a3kre'); g.b(s*1.35,1.04,3.7,1.6,.12,.36,'a3kre'); [g.b(s*1.35+(i-(n-1)/2)*.6,1.04,4.4,.4,.12,.4,'a3kre','glow') for i in range(n)]
        kula(g,0,1.4,5.8,1.9)
    g.swiatlo(x,y-1.5,6.)
def wejscie(g,x,y):                              # brama: dwaj kamienni gracze, między nimi schodkowy łuk z obręczą
    for q in(-1,1): gracz(g,x+q*6.1,y+2.5,1.,45)
    g.obj()
    for q in(-1,1): g.b(x+q*5.7,y+4.4,0,1.5,1.5,.5,'a3kam'); g.b(x+q*5.7,y+4.4,.5,1.4,1.3,3.8,'a3kre'); g.b(x+q*5.7,y+4.4,.5,1.5,1.4,1.1,'a3tyk'); g.b(x+q*5.7,y+4.4,4.3,1.9,1.7,.3,'a3zol'); g.b(x+q*5.,y+4.4,4.6,3.,1.5,.9,'a3tyk'); g.b(x+q*3.8,y+4.4,5.5,3.2,1.5,.8,'a3kre')
    g.b(x,y+4.4,6.3,10.8,1.7,.7,'a3tyk'); [g.b(x-3.9+i*1.3,y+3.5,6.44,.7,.12,.44,'a3zol' if i%2 else 'a3tur') for i in range(7)]; g.b(x,y+4.4,7.,11.2,1.9,.24,'a3kre')
    for i in range(11): g.b(x-4.+i*.8,y+4.4,7.2,.6,.4,2.1-abs(i-5)*.24,('a3tur','a3roz','a3zol')[i%3])
    for i in range(12): w=P(i*30); g.b(x+math.cos(w)*1.,y+3.3,4.9+math.sin(w)*1.,.5,.5,.5,'a3zol')
    g.swiatlo(x,y+3.6,5.)
    for q in(-1,1): ognisko(g,x+q*3.9,y+.8,.6)
ZIE=('a3kam a3kamc a3kamj a3kre a3krec a3tyk a3zie a3ziec a3ziej a3lis a3lisj a3tur a3zol a3roz a3nie','a3kam a3kamj a3kre a3krec a3ziej','a3kamc','a3lisj',['swiatlo','a3rozj'],'a3wod a3wodc a3turc')
def atlas(rz):
    rz('drzewo',*[(lambda h,c:lambda g,x,y:kwitnace(g,x,y,h,c))(h,c) for h,c in((5.8,KW[0]),(7.2,KW[2]),(6.4,KW[1]))],*[(lambda h:lambda g,x,y:kakaowiec(g,x,y,h))(h) for h in(5.,6.4)],lambda g,x,y:cyprys(g,x,y,6.4))
    rz('niski',lambda g,x,y:papryka(g,x,y,1.),lambda g,x,y:papryka(g,x,y,.85,'a3zol'),lambda g,x,y:kwietnik(g,x,y,.85),lambda g,x,y:blok(g,x,y,.9,0),lambda g,x,y:blok(g,x,y,.8,1),lambda g,x,y:kukurydza(g,x,y,.8,5),lambda g,x,y:blok(g,x,y,1.,2))
    rz('piramidaD',lambda g,x,y:piramida(g,x,y,.85),lambda g,x,y:piramida(g,x,y,.8,('a3tur','a3rozj'))); rz('domD',lambda g,x,y:dom(g,x,y,.86),lambda g,x,y:dom(g,x,y,.86,('a3nie','a3kre','a3zol')),lambda g,x,y:dom(g,x,y,.82,('a3tur','a3rozj','a3tyk'))); rz('trybunaD',lambda g,x,y:trybuna(g,x,y,.85)); rz('fontannaD',lambda g,x,y:fontanna(g,x,y,.8)); rz('tron',tron); rz('ceibaD',ceiba)
    rz('stragan',*[(lambda r,n:lambda g,x,y:stragan(g,x,y,r,n))(r,n) for r,n in((0,0),(90,1),(0,2),(90,0),(0,1))]); rz('worki',lambda g,x,y:worki(g,x,y,1.)); rz('kosz',lambda g,x,y:kosz(g,x,y,1.,0),lambda g,x,y:kosz(g,x,y,1.1,1)); rz('czekolada',lambda g,x,y:czekolada(g,x,y,1.))
    rz('obrecz',lambda g,x,y:obrecz(g,x,y,0,.95),lambda g,x,y:obrecz(g,x,y,90,.95)); rz('stela',lambda g,x,y:stela(g,x,y,45,.9,0),lambda g,x,y:stela(g,x,y,0,.8,1)); rz('gracz',lambda g,x,y:gracz(g,x,y,.9)); rz('maszt',*[(lambda n:lambda g,x,y:maszt(g,x,y,.9,n))(n) for n in(0,1,2)]); rz('suszarka',lambda g,x,y:suszarka(g,x,y,0),lambda g,x,y:suszarka(g,x,y,90)); rz('pilki',lambda g,x,y:pilki(g,x,y,.95)); rz('ognisko',lambda g,x,y:ognisko(g,x,y,.95))
    rz('kwietnik',lambda g,x,y:kwietnik(g,x,y,1.),lambda g,x,y:kwietnik(g,x,y,1.,'a3roz')); rz('kukurydza',lambda g,x,y:kukurydza(g,x,y,1.),lambda g,x,y:kukurydza(g,x,y,.9,4)); rz('papryka',lambda g,x,y:papryka(g,x,y,1.1)); rz('blok',lambda g,x,y:blok(g,x,y,.8,0),lambda g,x,y:blok(g,x,y,1.05,1)); rz('kakaowiec',lambda g,x,y:kakaowiec(g,x,y,4.6))
    rz('glif',*[(lambda r,n:lambda g,x,y:glif(g,x,y,r,n))(r,n) for r,n in((0,0),(0,1),(45,2),(0,2))]); rz('platki',*ile(platki,2),lambda g,x,y:platki(g,x,y,'a3zol')); rz('papryczki',*ile(papryczki,2)); rz('ziarna',*ile(ziarna,2)); rz('kepa',*ile(kepa,4)); rz('paproc',*[(lambda k:lambda g,x,y:paproc(g,x,y,k))(k) for k in(.7,1.)]); rz('dywanik',lambda g,x,y:dywanik(g,x,y,0),lambda g,x,y:dywanik(g,x,y,1))
    rz('lotos',lambda g,x,y:lotos(g,x,y,.9),lambda g,x,y:lotos(g,x,y,1.,'a3roz'),dz=.45)
BIOM=dict(wejscie=wejscie)
