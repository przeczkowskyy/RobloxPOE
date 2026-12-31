# Strefa Azteków, kraina 2: zatopione studnie (THE SUNKEN CENOTE). Wapienne tarasy, turkusowa woda, pomosty, trzciny, pływające ogrody, łodzie z kwiatami i posągi skaczące do wody.
import os,sys,math
P=lambda a:math.radians(a)
def dysk(g,x,y,z,w,h,c,k='plain'): g.b(x,y,z,w,w*.5,h-.02,c,k); g.b(x,y,z,w*.5,w,h-.01,c,k); g.b(x,y,z,w*.8,w*.8,h,c,k)
def pasmo(g,x,y,z,dl,c,kw=None):                 # zwisające pasmo liści
    n=max(1,int(dl/.7))
    for i in range(n): g.b(x+(.07 if i%2 else -.07),y,z-(i+1)*.7,.3-.02*i,.26,.74,c)
    if kw: g.b(x,y,z-n*.7-.3,.44,.44,.34,kw)
LI=[('a2lis','a2lisj'),('a2lisc','a2lis'),('a2trzc','a2trz')]
def wierzba(g,x,y,h,c=None):                     # wierzba nad wodą: korona jak parasol, pasma do ziemi
    g.obj(); x,y=round(x),round(y); a,b=c or g.los(LI)
    for q in(10,130,250):
        with g.at(x,y,0,q): g.b(.7,0,0,1.1,.5,.5,'a2desc')
    g.b(x,y,0,1.1,1.1,h*.66,'a2desc'); g.b(x+.3,y-.25,h*.1,.6,.6,h*.5,'a2des')
    z=h*.62; dysk(g,x,y,z,4.8,.7,a); dysk(g,x,y,z+.68,4.,.8,b); dysk(g,x+.2,y+.2,z+1.46,2.6,.6,a); dysk(g,x+.2,y+.2,z+2.04,1.3,.35,b)
    for i in range(11):
        q=P(i*33+8); r=2.35+(i%3)*.16; X,Y=x+math.cos(q)*r,y+math.sin(q)*r; pasmo(g,X,Y,z+.4,min(z-.4,1.8+(i*7%5)*.5),b if i%2 else a,'a2lilj' if i%5==0 else None)
def mangrowiec(g,x,y,h,c=None):                  # mangrowiec na szczudłach z korzeni
    g.obj(); x,y=round(x),round(y); a,b=c or g.los(LI)
    for q in range(0,360,60):
        with g.at(x,y,0,q+20): g.b(1.75,0,0,.34,.34,.9,'a2desc'); g.b(1.4,0,.7,.5,.34,.7,'a2des'); g.b(.9,0,1.2,.7,.36,.5,'a2desc'); g.b(.45,0,1.5,.6,.4,.5,'a2des')
    g.b(x,y,1.5,1.,1.,h*.5,'a2des'); g.b(x-.3,y+.2,1.6,.7,.7,h*.4,'a2desc'); z=h*.6
    for i,q in enumerate((-50,60,170,250)): X,Y,e=x+math.cos(P(q))*1.7,y+math.sin(P(q))*1.7,(0,.5,.9,.4)[i]; dysk(g,X,Y,z+e,2.9,.7,a); dysk(g,X,Y,z+e+.68,2.,.5,b); 
    dysk(g,x,y,z+1.1,3.4,.9,a); dysk(g,x,y,z+1.98,2.4,.6,b); dysk(g,x+.2,y+.2,z+2.56,1.2,.3,'a2trzj')
def topola(g,x,y,h,c=None):                      # wąskie drzewo sadzone na brzegach pływających ogrodów
    g.obj(); x,y=round(x),round(y); a,b=c or g.los(LI); g.b(x,y,0,.7,.7,h*.3,'a2desc'); g.b(x,y,0,1.3,1.3,.3,'a2bag'); n=5
    for i in range(n): w=(1.7,2.3,2.3,1.8,1.1)[i]; dysk(g,x+(.12 if i%2 else -.1),y,h*(.18+.16*i),w,h*.17,a if i%2 else b)
    g.b(x,y,h*.98,.5,.5,.5,b)
def trzcina(g,x,y,h=2.2,n=7):                    # kępa trzcin z pałkami: grube łodygi, szerokie liście na boki
    g.obj(); dysk(g,x,y,0,1.5,.35,'a2trzc')
    for q,z in((15,.5),(75,.9),(140,.6),(205,1.),(265,.55),(325,.95)):
        with g.at(x,y,0,q): g.b(.35,0,.2,.5,.4,z,'a2trz'); g.b(.8,0,z,.7,.36,.24,'a2trzj'); g.b(1.2,0,z-.22,.4,.3,.24,'a2trz')
    for i,(a,b) in enumerate(((0,0),(.5,.25),(-.45,.35),(.1,-.55),(-.5,-.3))[:max(3,n-3)]): e=h*(1.,.8,.88,.66,.74)[i]; g.b(x+a,y+b,0,.3,.3,e,'a2trz' if i%2 else 'a2trzj'); g.b(x+a,y+b,e-.1,.46,.46,.8,'a2desc'); g.b(x+a,y+b,e+.7,.22,.22,.3,'a2trzj')
def taro(g,x,y,k=1.,kw=None):                    # kolokazja: szerokie liście, czasem biała kalia
    g.obj(); g.b(x,y,0,.9*k,.9*k,.3*k,'a2lisc')
    for i in range(5):
        with g.at(x,y,.35*k+.16*k*(i%2),i*72+20): g.b(.75*k,0,.1,1.1*k,.95*k,.2*k,'a2lis' if i%2 else 'a2lisj'); g.b(1.35*k,0,-.06,.4*k,.5*k,.18*k,'a2lis'); g.b(.75*k,0,.3*k,1.1*k,.1,.06,'a2trzj')
    if kw: g.b(x,y,.4*k,.16,.16,1.3*k,'a2lisj'); g.b(x,y,1.6*k,.6*k,.6*k,.24*k,kw); g.b(x+.1,y+.1,1.8*k,.7*k,.6*k,.2*k,kw); g.b(x-.04,y-.04,1.84*k,.16*k,.16*k,.4*k,'a2mar')
def skala(g,x,y,k=1.):                           # wapień wymyty wodą: dziurki, mech, mokry dół
    g.obj(); g.b(x,y,0,1.9*k,1.5*k,.35*k,'a2wapm'); g.b(x+.1*k,y+.1*k,.35*k,1.6*k,1.3*k,.6*k,'a2wapc'); g.b(x+.25*k,y+.2*k,.95*k,1.1*k,.9*k,.4*k,'a2wap'); g.b(x+.3*k,y+.25*k,1.35*k,.7*k,.6*k,.1,'a2mch'); g.b(x-.95*k,y-.5*k,0,.7*k,.7*k,.5*k,'a2wap'); g.b(x-.2*k,y-.58*k,.5*k,.3*k,.08,.26*k,'a2gleb')
def wodospadek(g,x,y,z0,z1,w,os=0):              # pas wody z góry na dół; os 0 = na przodzie (y), 1 = na boku (x)
    s=(w,.22) if os==0 else (.22,w); g.b(x,y,z0,s[0],s[1],z1-z0,'a2wod'); [g.b(x+(q*w if os==0 else .08),y+(q*w if os==1 else -.08),z0+.1,.14*w if os==0 else .2,.2 if os==0 else .14*w,z1-z0-.2,'a2wodj') for q in(-.28,.06,.32)]
    g.b(x-(0 if os==0 else -.2),y-(.2 if os==0 else 0),z0,s[0]*1.25+.1,s[1]*1.25+.3,.2,'papier')
def cenote(g,x,y,k=1.):                          # studnia: gruby pierścień wapienia, głęboka woda, korzenie i wodospad do środka
    g.obj(); x,y=round(x),round(y); dysk(g,x,y,0,11.*k,.6*k,'a2wapm'); dysk(g,x,y,.6*k,10.2*k,.9*k,'a2wapc'); dysk(g,x,y,1.48*k,9.6*k,.16,'a2gleb'); dysk(g,x,y,1.62*k,7.4*k,.06,'a2wodc'); dysk(g,x-.4*k,y-.4*k,1.66*k,4.6*k,.06,'a2wod')
    for i in range(16):
        q=P(i*22.5); X,Y=x+math.cos(q)*4.75*k,y+math.sin(q)*4.75*k; tyl=math.sin(q)-math.cos(q)>.3; h=(1.4 if tyl else .55)+.3*(i%3)
        with g.at(X,Y,1.3*k,math.degrees(q)): g.b(0,0,0,1.5*k,2.1*k,h*k,'a2wap' if i%2 else 'a2wapc'); g.b(.1,0,h*k,1.2*k,1.6*k,.14,'a2mch' if i%3 else 'a2wapj')
    for a,b,d in((-3.6,3.1,2.),(-1.4,4.4,2.6),(-4.4,.8,1.8)): pasmo(g,x+a*k,y+b*k,3.9*k,d,'a2lisj','a2lil')
    g.b(x-.4*k,y+4.*k,1.6*k,1.7*k,.4,2.1*k,'a2wod'); [g.b(x+(-.9+i*.5)*k,y+3.76*k,1.6*k,.2*k,.14,2.*k,'a2wodj') for i in range(3)]; g.b(x-.4*k,y+3.5*k,1.66*k,2.2*k,.9*k,.2,'papier')
    for a,b,r in((1.5,-1.2,.9),(-1.6,-2.2,.7),(2.6,.6,.6)): dysk(g,x+a*k,y+b*k,1.74*k,r*1.4*k,.1,'a2lisj'); g.b(x+a*k,y+b*k,1.84*k,.4*k,.4*k,.3*k,'a2lil')
def tarasy(g,x,y,k=1.):                          # misy z wapienia, z jednej do drugiej przelewa się woda
    g.obj(); x,y=round(x),round(y)
    for a,b,z,w in((0.,2.6,4.6,4.4),(-2.2,.7,3.1,4.2),(1.9,.2,2.2,4.4),(-1.,-2.,1.1,4.8),(2.4,-2.6,.4,3.8)):
        X,Y=x+a*k,y+b*k; dysk(g,X,Y,0,w*k*.96,z*k*.6,'a2wapm'); dysk(g,X,Y,z*k*.6,w*k,z*k*.4+.02,'a2wapc'); dysk(g,X,Y,z*k,w*k*1.08,.3*k,'a2wapj'); dysk(g,X,Y,z*k+.28*k,w*k*.86,.08,'a2wod'); dysk(g,X-.2*k,Y-.2*k,z*k+.34*k,w*k*.5,.05,'a2wodj')
    for a,b,z0,z1,w,o in((-.9,.35,3.4,4.9,1.4,0),(2.,.9,2.5,4.9,1.3,0),(-2.2,-1.45,1.4,3.4,1.5,0),(1.4,-2.1,.7,2.5,1.4,0),(-1.2,-4.5,0,1.4,1.7,0),(4.4,-2.6,0,.7,1.4,1)): wodospadek(g,x+a*k,y+b*k,z0*k,z1*k,w*k,o)
    for a,b,z in((-1.7,3.6,4.9),(3.5,1.3,2.5),(-3.7,1.6,3.4)): g.b(x+a*k,y+b*k,z*k,.9*k,.7*k,.4*k,'a2mch'); pasmo(g,x+a*k,y+(b-.5)*k,z*k,1.2,'a2lisj','a2lil')
def nurekD(g,x,y,k=1.):                          # posąg skoczka, który trafił na płytką wodę: widać tylko nogi i ogon
    g.obj(); x,y=round(x),round(y); dysk(g,x,y,0,8.4*k,.4*k,'a2wapm'); dysk(g,x,y,.38*k,8.*k,.3*k,'a2wap'); dysk(g,x,y,.66*k,7.*k,.06,'a2wodc'); dysk(g,x,y,.72*k,5.*k,.06,'a2wod'); dysk(g,x,y,.78*k,3.6*k,.12,'papier')
    with g.at(x,y,.7*k,45,k):
        g.b(0,0,0,3.1,2.5,1.7,'a2wapc'); g.b(0,0,1.7,3.3,2.7,.6,'a2nie'); g.b(0,0,2.3,3.,2.4,.5,'a2wapc'); [g.b(q*1.1,-1.36,1.8,.4,.1,.4,'a2mar') for q in(-1,0,1)]
        for q,d,e in((-1,-.1,0.),(1,.35,.5)):
            g.b(q*.85,d,2.8,1.2,1.3,2.+e,'a2wap'); g.b(q*.85,d,3.6+e*.5,1.36,1.46,.34,'a2kor'); g.b(q*.85,d-.3,4.8+e,1.4,2.,.7,'a2wapj'); g.b(q*.85,d-.4,5.5+e,.8,.9,.12,'a2lil'); [g.b(q*.85+w*.42,d-1.05,5.5+e,.3,.34,.12,'a2lil') for w in(-1,0,1)]
        g.b(0,1.2,2.4,.5,.5,1.3,'a2wapc'); g.b(0,1.5,3.5,.46,.46,1.4,'a2wap'); g.b(.25,1.7,4.7,.46,.46,.8,'a2wapj')
        for a,b,z in((-1.5,.4,1.7),(1.56,-.3,.9),(.4,1.36,1.2)): g.b(a,b,z,.4,.9,.8,'a2mch')
    for i in range(5): q=P(i*72+15); g.b(x+math.cos(q)*3.9*k,y+math.sin(q)*3.9*k,.4*k,.9*k,.8*k,.5*k,'a2wapj' if i%2 else 'a2wapc')
def nurek(g,x,y,k=1.,rot=45,h=1.6):              # mały posąg kota w pozie do skoku, na cokole
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,2.,2.,.4,'a2wapm'); g.b(0,0,.4,1.6,1.6,h,'a2wapc'); g.b(0,0,.4+h*.5,1.7,1.7,.3,'a2nie'); g.b(0,0,h+.4,1.9,1.9,.24,'a2wapj'); z=h+.64
        for q in(-1,1): g.b(q*.32,.4,z,.4,.6,.9,'a2wap')
        g.b(0,.1,z+.8,1.1,.9,.6,'a2nie'); g.b(0,-.2,z+1.3,1.1,.9,.7,'a2wap'); g.b(0,-.75,z+1.5,1.2,1.,.95,'a2wapj'); [g.b(q*.4,-.6,z+2.4,.32,.34,.32,'a2wapj') for q in(-1,1)]; g.b(0,-1.27,z+1.95,1.24,.12,.36,'a2kor'); [g.b(q*.3,-1.33,z+1.98,.34,.1,.28,'a2wodj') for q in(-1,1)]
        for q in(-1,1): g.b(q*.66,-.7,z+1.4,.3,.9,.34,'a2wap'); g.b(q*.4,-1.5,z+1.36,.3,.9,.3,'a2wap')
        g.b(0,-2.,z+1.36,.6,.4,.3,'a2wapj'); g.b(0,.75,z+.9,.24,.5,.24,'a2wapc'); g.b(0,1.,z+1.,.24,.24,.7,'a2wap'); g.b(-.7,.5,h+.62,.5,.8,.14,'a2mch')
KW=['a2mar','a2lil','papier','a2kor']
def grzadka(g,x,y,rot=0,k=1.,n=0):               # pływający ogród: płotek z trzciny, ziemia, rzędy kwiatów i warzyw
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,3.9,2.5,.44,'a2desc'); g.b(0,0,.44,3.6,2.2,.1,'a2bag')
        for a in(-1.9,1.9):
            for b in(-1.2,1.2): g.b(a,b,0,.24,.24,.95,'a2des')
        for i in range(5): g.b(-1.5+i*.75,-1.26,.1,.6,.1,.26,'a2desj' if i%2 else 'a2des')
        for r in range(3):
            c=KW[(r+n)%4]
            for i in range(5):
                X,Y=-1.4+i*.7,-.7+r*.7
                if (r+n)%3==2: g.b(X,Y,.54,.16,.16,1.1+.2*(i%2),'a2trz'); g.b(X+.1,Y-.06,1.1,.2,.2,.44,'a2mar'); g.b(X-.16,Y,.8,.4,.14,.12,'a2trzj')
                else: g.b(X,Y,.54,.44,.44,.24,'a2lisj'); g.b(X,Y,.76,.34,.34,.2,c); 
def lodz(g,x,y,rot=0,k=1.,c=('a2kor','a2nie')):   # łódź z kwietnym łukiem
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,.1,5.4,1.9,.55,c[0]); g.b(0,0,.65,5.6,2.1,.16,'a2mar'); g.b(0,0,.7,5.,1.5,.14,'a2desj'); [g.b(q*3.05,0,.4,.9,1.4,.5,c[0]) for q in(-1,1)]; [g.b(q*3.3,0,.8,.5,1.,.3,'a2mar') for q in(-1,1)]
        for a in(-1.7,1.7):
            for b in(-.8,.8): g.b(a,b,.7,.18,.18,2.,c[1])
        g.b(0,0,2.7,4.4,2.2,.24,'a2desj'); g.b(0,0,2.94,3.8,1.5,.2,c[0]); [g.b(-1.7+i*.68,-1.14,2.56,.5,.3,.44,KW[i%4]) for i in range(6)]; g.b(0,-1.2,3.,2.5,.2,.7,c[1]); [g.b(-.8+i*.55,-1.32,3.16,.3,.08,.4,'a2mar' if i%2 else 'papier') for i in range(4)]
        g.b(0,0,.84,2.6,.7,.4,'a2des'); g.b(-.6,.0,1.24,.5,.5,.5,'a2gar'); g.b(.5,.1,1.24,.5,.4,.3,'a2lil')
def pal(g,x,y,k=1.):                             # pal z liną i lampionem
    g.obj(); g.b(x,y,0,.5*k,.5*k,2.9*k,'a2des'); g.b(x,y,2.9*k,.7*k,.7*k,.2*k,'a2desc'); g.b(x,y,1.*k,.7*k,.7*k,.4*k,'krem'); g.b(x+.6*k,y,2.6*k,1.1*k,.16*k,.16*k,'a2desc'); g.b(x+1.05*k,y,2.3*k,.08,.08,.34*k,'tusz'); dysk(g,x+1.05*k,y,1.6*k,.9*k,.7*k,'a2lil','glow'); dysk(g,x+1.05*k,y,1.78*k,.98*k,.3*k,'swiatlo','glow'); g.b(x+1.05*k,y,1.46*k,.4*k,.4*k,.14*k,'a2mar'); g.swiatlo(x+1.05*k,y,4.)
def perla(g,x,y,k=1.):                           # rozwarta muszla ze świecącą perłą
    g.obj(); dysk(g,x,y,0,1.9*k,.3*k,'a2wapm'); dysk(g,x,y,.3*k,2.3*k,.4*k,'a2lilj'); dysk(g,x,y,.68*k,1.8*k,.06,'a2lil')
    with g.at(x,y,.5*k,45): [g.b(i*.42*k,.8*k,.0,.42*k,.34*k,(1.7-abs(i)*.3)*k,'a2lilj' if i%2 else 'a2lil') for i in range(-2,3)]
    dysk(g,x,y,.72*k,.9*k,.6*k,'papier','glow'); g.b(x,y,1.3*k,.5*k,.5*k,.14*k,'a2wodj','glow'); g.swiatlo(x,y,4.6,'a2wodj')
def koncha(g,x,y,k=1.):                          # wielka skręcona muszla
    g.obj()
    for i,(w,c) in enumerate(((1.7,'a2wap'),(1.4,'a2lilj'),(1.1,'a2wap'),(.8,'a2lilj'),(.5,'a2wapj'),(.26,'a2lil'))): dysk(g,x+i*.26*k,y+i*.2*k,(.0+i*.32)*k,w*k,.5*k,c)
    g.b(x-.8*k,y-.5*k,.1*k,.6*k,.8*k,.7*k,'a2lil'); g.b(x-1.05*k,y-.7*k,.2*k,.3*k,.6*k,.4*k,'a2korc')
def dzbany(g,x,y,k=1.):                          # malowane dzbany
    g.obj()
    for a,b,e,c in((0,.2,1.,'a2gar'),(.95,-.3,.7,'a2nie'),(-.8,-.45,.6,'a2wap')): X,Y,q=x+a*k,y+b*k,k*e; dysk(g,X,Y,0,.8*q,.3*q,c); dysk(g,X,Y,.3*q,1.3*q,.8*q,c); dysk(g,X,Y,.55*q,1.34*q,.24*q,'a2mar' if c!='a2wap' else 'a2kor'); dysk(g,X,Y,1.08*q,.7*q,.3*q,c); dysk(g,X,Y,1.36*q,.9*q,.14*q,'a2desj'); g.b(X,Y,1.49*q,.5*q,.5*q,.04,'a2wodc')
def siec(g,x,y,rot=0):                           # suszarnia: sieć i ryby na sznurku
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1.7,1.7): g.b(q,0,0,.44,.44,2.7,'a2des'); g.b(q,0,2.7,.6,.6,.2,'a2kor')
        g.b(0,0,2.3,3.6,.3,.3,'a2desj')
        g.b(0,.1,1.3,3.,.12,1.1,'a2wapj'); [g.b(-1.2+i*.6,.02,1.1+.2*(i%2),.3,.14,.4,'a2wap') for i in range(5)]
        for i,c in enumerate(('a2niej','a2kor','a2mar')): X=-1.+i; g.b(X,-.2,1.3,.5,.24,.9,c); g.b(X,-.2,1.,.7,.24,.34,c); g.b(X+.06,-.3,2.,.1,.06,.1,'tusz')
def kolumna(g,x,y,h=2.8):                        # wapienna kolumna z falą, woda sięgała połowy
    g.obj(); g.b(x,y,0,1.8,1.8,.4,'a2wapm'); dysk(g,x,y,.4,1.4,h*.4,'a2wapm'); dysk(g,x,y,.4+h*.4,1.36,h*.6-.4,'a2wap'); dysk(g,x,y,h*.55,1.54,.3,'a2nie'); g.b(x,y,h,1.7,1.7,.3,'a2wapj'); g.b(x-.3,y+.2,h+.3,.9,.8,.14,'a2mch'); g.b(x+.75,y-.2,h*.3,.12,.4,h*.6,'a2lisj')
def rybak(g,x,y):                                # miejsce wędkarza: parasol z trzciny, stołek, wiadro z rybami, wędka
    g.obj(); g.b(x,y+.4,0,.2,.2,2.9,'a2des'); dysk(g,x,y+.4,2.5,3.8,.24,'a2trz'); dysk(g,x,y+.4,2.72,2.6,.3,'a2trzj'); dysk(g,x,y+.4,3.,1.2,.3,'a2trz'); g.b(x-.9,y-.5,0,.8,.8,.55,'a2desc'); g.b(x-.9,y-.5,.55,.9,.9,.14,'a2kor'); dysk(g,x+1.1,y-.6,0,.9,.7,'a2nie'); g.b(x+1.,y-.6,.6,.24,.2,.5,'a2niej'); g.b(x+1.25,y-.5,.6,.24,.2,.4,'a2lil')
    for i in range(6): g.b(x-.2+i*.34,y-1.4,.3+i*.34,.4,.09,.12,'a2desj')
    g.b(x+1.75,y-1.4,1.,.03,.03,1.2,'papier'); g.b(x-1.7,y+.6,0,1.,.8,.7,'karton'); g.b(x-1.7,y+.6,.7,.3,.3,.3,'a2gar')
def glif(g,x,y,r=0,n=0):                         # płyta z falą, rybą albo muszlą, bez kolizji
    g.obj(.3)
    with g.at(x,y,0,r):
        g.b(0,0,0,1.7,1.7,.06,'a2wapj'); g.b(0,0,.06,1.44,1.44,.02,'a2wap')
        if n==0: [(g.b(-.45+i*.45,-.1,.08,.36,.14,.02,'a2nie'),g.b(-.3+i*.45,.1,.08,.12,.4,.02,'a2nie')) for i in range(3)]
        elif n==1: g.b(-.1,0,.08,.8,.4,.02,'a2kor'); g.b(.45,0,.08,.2,.6,.02,'a2kor'); g.b(-.3,.06,.1,.1,.1,.02,'tusz')
        else: [g.b(-.4+i*.2,-.05*abs(i-2),.08,.12,.9-.16*abs(i-2),.02,'a2nie') for i in range(5)]; g.b(0,-.5,.08,.5,.14,.02,'a2nie')
def lilia(g,x,y,k=1.,kw=None):                   # liść lilii, czasem z kwiatem
    g.obj(.3); dysk(g,x,y,-.45,1.7*k,.12,'a2lisj'); g.b(x+.5*k,y-.5*k,-.4,.5*k,.14*k,.1,'a2lis'); g.b(x-.1*k,y,-.34,1.1*k,.08,.03,'a2trzj')
    if kw:
        for i in range(5): q=P(i*72); g.b(x+math.cos(q)*.26*k,y+math.sin(q)*.26*k,-.33,.32*k,.32*k,.34*k,kw)
        g.b(x,y,-.33,.26*k,.26*k,.5*k,'a2mar')
def brzozka(g,x,y,h=1.7):                        # trzcinki przy brzegu
    g.obj(.3)
    for _ in range(4): a,b=(g.R()-.5)*.8,(g.R()-.5)*.8; e=h*(.6+.4*g.R()); g.b(x+a,y+b,0,.1,.1,e,g.los(['a2trz','a2trzc','a2trzj'])); 
    g.b(x+a,y+b,e-.1,.2,.2,.5,'a2desc')
def kaczka(g,x,y):                               # drewniana kaczka wabik
    g.obj(.3); g.b(x,y,-.4,1.,.6,.4,'a2mar'); g.b(x+.45,y,-.2,.3,.4,.3,'a2mar'); g.b(x-.35,y,0,.5,.5,.5,'a2mar'); g.b(x-.68,y,.08,.26,.24,.16,'a2kor'); g.b(x-.46,y-.28,.24,.12,.06,.14,'tusz')
def muszelki(g,x,y):
    g.obj(.3)
    for _ in range(3): a,b=g.R()*1.2-.6,g.R()*1.2-.6; g.b(x+a,y+b,0,.28,.22,.12,g.los(['a2lilj','a2wapj','a2kor'])); g.b(x+a,y+b,.1,.14,.12,.08,'papier')
def kwiatki(g,x,y,c='a2mar'):                    # aksamitki
    g.obj(.3)
    for _ in range(4): a,b=g.R()*1.1-.55,g.R()*1.1-.55; g.b(x+a,y+b,0,.09,.09,.3,'a2lisj'); g.b(x+a,y+b,.26,.3,.3,.18,c); g.b(x+a,y+b,.42,.14,.14,.08,'a2marc' if c=='a2mar' else 'a2mar')
def kepa(g,x,y):
    g.obj(.3)
    for i in range(4): g.b(x+g.R()*.7-.35,y+g.R()*.7-.35,0,.12,.12,.35+g.R()*.45,g.los(['a2lisj','a2trzj','a2trz']))
def kaluza(g,x,y,k=1.): g.obj(.3); dysk(g,x,y,0,1.7*k,.05,'a2wod'); dysk(g,x-.1,y-.1,.03,1.*k,.04,'a2wodj'); g.b(x+.9*k,y+.4*k,0,.4*k,.3*k,.05,'a2wod')
def paproc(g,x,y,k=.8): g.paproc(x,y,k,g.los(['a2lis','a2lisj','a2lisc']))
def tron(g,x,y):                                 # tron z rozwartej muszli, po bokach leje się woda
    g.obj(); dysk(g,x,y,0,9.,.6,'a2wapm'); dysk(g,x,y,.58,8.2,.5,'a2wap'); dysk(g,x,y,1.06,7.,.08,'a2wod')
    with g.at(x,y,1.1,45):
        g.b(0,0,0,4.6,3.6,.8,'a2wapj'); g.b(0,-.4,.8,3.6,2.2,.3,'a2lil')
        for i in range(-4,5): g.b(i*.72,1.4+.05*abs(i),.3,.7,.7,5.4-abs(i)**1.5*.42,'a2lilj' if i%2 else 'a2lil'); g.b(i*.72,1.02+.05*abs(i),4.5-abs(i)**1.5*.4,.4,.14,.5,'a2mar')
        dysk(g,0,1.1,4.1,1.1,1.,'papier','glow')
        for q in(-1,1): g.b(q*3.6,.4,0,1.2,1.2,2.6,'a2wapc'); g.b(q*3.6,.4,2.6,1.6,1.6,.3,'a2nie'); g.b(q*3.6,-.3,0,.8,.24,2.5,'a2wod'); g.b(q*3.6,-.44,.1,.2,.14,2.3,'a2wodj'); g.b(q*3.6,-.6,0,1.2,.6,.24,'papier')
    g.swiatlo(x,y-1.5,6.,'a2wodj')
def wejscie(g,x,y):                              # brama: dwaj skoczkowie na cokołach, między nimi łuk z trzcin i lampiony
    for q in(-1,1): nurek(g,x+q*6.4,y+4.,1.25,45 if q<0 else 45,2.2)
    g.obj()
    for i in range(9): t=i/4-1; z=6.6-2.4*t*t; g.b(x+t*4.7,y+4.4,z,1.3,.8,.6,'a2trz' if i%2 else 'a2trzc'); g.b(x+t*4.7,y+4.4,z+.6,1.,.5,.3,KW[i%4])
    for q in(-1,1): g.b(x+q*4.9,y+4.4,0,.5,.5,4.8,'a2des')
    for i,q in enumerate((-2.8,0,2.8)): z=5.4-abs(q)*.3; g.b(x+q,y+4.3,z,.08,.08,1.,'tusz'); dysk(g,x+q,y+4.3,z-.8,1.1,.9,('a2lil','a2wodj','a2lil')[i],'glow'); g.b(x+q,y+4.3,z-1.,.5,.5,.2,'a2mar')
    g.swiatlo(x,y+3.6,5.); 
    for q in(-1,1): perla(g,x+q*3.8,y+1.2,.75)
ZIE=('a2wap a2wapc a2wapj a2wapm a2trz a2trzc a2trzj a2lis a2lisj a2bag a2bagc a2pia a2mch a2des a2desj a2nie a2wodj','a2wap a2wapc a2wapj a2wapm a2des a2desj','a2wapc','a2trzj',['swiatlo','a2wodj'],'a2wod a2wodc a2wodj a2gleb')
def atlas(rz):
    rz('drzewo',*[(lambda h,c:lambda g,x,y:wierzba(g,x,y,h,c))(h,c) for h,c in((5.6,LI[0]),(7.2,LI[2]))],*[(lambda h,c:lambda g,x,y:mangrowiec(g,x,y,h,c))(h,c) for h,c in((5.4,LI[0]),(6.8,LI[1]))],*[(lambda h,c:lambda g,x,y:topola(g,x,y,h,c))(h,c) for h,c in((6.2,LI[2]),(8.,LI[0]))])
    rz('niski',lambda g,x,y:trzcina(g,x,y,2.1),lambda g,x,y:trzcina(g,x,y,2.6,9),lambda g,x,y:taro(g,x,y,.9),lambda g,x,y:taro(g,x,y,1.05,'papier'),lambda g,x,y:skala(g,x,y,.8),lambda g,x,y:skala(g,x,y,1.),lambda g,x,y:trzcina(g,x,y,1.6,5))
    rz('cenoteD',lambda g,x,y:cenote(g,x,y,.95)); rz('tarasyD',lambda g,x,y:tarasy(g,x,y,1.)); rz('nurekD',lambda g,x,y:nurekD(g,x,y,1.)); rz('nurek',lambda g,x,y:nurek(g,x,y,.95),lambda g,x,y:nurek(g,x,y,1.1,0,1.1)); rz('tron',tron)
    rz('grzadka',lambda g,x,y:grzadka(g,x,y,0,1.,0),lambda g,x,y:grzadka(g,x,y,90,1.,1)); rz('lodz',lambda g,x,y:lodz(g,x,y,0,.9),lambda g,x,y:lodz(g,x,y,90,.9,('a2nie','a2kor')))
    rz('pal',lambda g,x,y:pal(g,x,y,1.)); rz('perla',lambda g,x,y:perla(g,x,y,.9)); rz('koncha',lambda g,x,y:koncha(g,x,y,.9),lambda g,x,y:koncha(g,x,y,1.3)); rz('dzbany',lambda g,x,y:dzbany(g,x,y,.9),lambda g,x,y:dzbany(g,x,y,1.2)); rz('siec',siec); rz('kolumna',*wys(kolumna,2.,3.2)); rz('koc',rybak)
    rz('trzcina',lambda g,x,y:trzcina(g,x,y,2.4,8)); rz('taro',lambda g,x,y:taro(g,x,y,1.15,'papier'),lambda g,x,y:taro(g,x,y,1.,'a2lilj')); rz('kamien',*[(lambda k:lambda g,x,y:skala(g,x,y,k))(k) for k in(.6,.9)]); rz('wierzbaD',lambda g,x,y:wierzba(g,x,y,8.6,LI[0]))
    rz('glif',*[(lambda r,n:lambda g,x,y:glif(g,x,y,r,n))(r,n) for r,n in((0,0),(0,1),(45,2),(0,2))]); rz('muszelki',*ile(muszelki,3)); rz('kwiatki',*ile(kwiatki,3),lambda g,x,y:kwiatki(g,x,y,'a2lil')); rz('kepa',*ile(kepa,4)); rz('kaluza',kaluza,lambda g,x,y:kaluza(g,x,y,.7)); rz('paproc',*[(lambda k:lambda g,x,y:paproc(g,x,y,k))(k) for k in(.7,1.)])
    rz('lilia',lambda g,x,y:lilia(g,x,y,.9),lambda g,x,y:lilia(g,x,y,1.,'a2lil'),lambda g,x,y:lilia(g,x,y,.8,'papier'),dz=.45); rz('trzcinki',*ile(brzozka,4)); rz('kaczka',kaczka,dz=.45)
BIOM=dict(wejscie=wejscie)
