# Strefa Azteków, kraina 1: szepcząca dżungla (WHISPERLEAF JUNGLE). Figowce z korzeniami, palmy, liany, wielkie kwiaty, zarośnięte kamienne głowy i wodospady.
import os,sys,math
P=lambda a:math.radians(a)
def dysk(g,x,y,z,w,h,c,k='plain'): g.b(x,y,z,w,w*.5,h-.02,c,k); g.b(x,y,z,w*.5,w,h-.01,c,k); g.b(x,y,z,w*.8,w*.8,h,c,k)
def lisc(g,x,y,z,r,dl,c,c2=None,opad=.5,sz=.9):   # długi liść: cztery odcinki, coraz niżej
    with g.at(x,y,z,r):
        for a,w,q,k in((.2,.42,.7,0),(.48,.3,1.,.22),(.72,.26,.95,.6),(.93,.22,.55,1.)): g.b(dl*a,0,-opad*k-.1,dl*w,sz*q,.24+opad*.3*(k>0),c2 if c2 and k==1. else c)
        if c2: g.b(dl*.36,0,.12,dl*.6,.14,.08,c2)
def liana(g,x,y,z,dl,c='a1lisc',kw=None):         # zwisa z góry, na końcu kwiat
    n=int(dl/.8)
    for i in range(n): g.b(x+(.08 if i%2 else -.08),y,z-(i+1)*.8,.18,.18,.84,c)
    if n>1: g.b(x+.2,y,z-dl*.5,.5,.24,.3,'a1lisj')
    if kw: g.b(x,y,z-n*.8-.35,.5,.5,.4,kw); g.b(x,y,z-n*.8-.5,.24,.24,.2,'zloto')
FIG=[('a1lis','a1lisj'),('a1lisc','a1lis'),('a1lis','a1lim'),('a1lisc','a1lisj')]
def figowiec(g,x,y,h,r=3.,c=None):                # figowiec: korzenie jak płetwy, korona z kilku kęp, liany z kwiatami
    g.obj(); x,y=round(x),round(y); a,b=c or g.los(FIG)
    for q in range(0,360,60):
        with g.at(x,y,0,q+12): g.b(.95,0,0,1.5,.44,.8,'a1pienc'); g.b(.7,0,.6,.95,.42,1.1,'a1pien')
    g.b(x,y,0,1.5,1.5,h*.62,'a1pien'); g.b(x+.3,y-.3,h*.2,1.,1.,h*.42,'a1pienj')
    for q in(30,150,270): 
        with g.at(x,y,h*.5,q): g.b(.9,0,0,1.6,.5,.5,'a1pien')
    z=h*.6; dysk(g,x,y,z,r*1.5,.7,a)
    for i,q in enumerate((-45,75,160,250)):       # kępy dookoła, przednia najniżej
        X,Y,e=x+math.cos(P(q))*r*.56,y+math.sin(P(q))*r*.56,(0,.55,1.1,.5)[i]; w=r*(1.05,1.15,1.2,1.1)[i]
        dysk(g,X,Y,z+e,w,.9,a); dysk(g,X,Y,z+e+.88,w*.74,.6,b if i%2==0 else a); dysk(g,X,Y,z+e+1.46,w*.4,.3,b)
    dysk(g,x+.1*r,y+.1*r,z+.8,r*1.5,1.3,a); dysk(g,x+.1*r,y+.1*r,z+2.08,r*1.15,.7,b); dysk(g,x+.05*r,y+.15*r,z+2.76,r*.62,.4,'a1lim' if b!='a1lim' else 'a1lisj')
    for i in range(3):
        q=P(i*118-60); X,Y=x+math.cos(q)*r*.86,y+math.sin(q)*r*.86
        if h>5: liana(g,X,Y,h*.62,min(h*.42,2.4+(i%2)),'a1lisc' if i%2 else 'a1lisj',g.los(['a1mag','a1magj','a1fioj']))
def ceiba(g,x,y,h,c=None):                        # kapok: gładki wysoki pień, piętra parasoli
    g.obj(); x,y=round(x),round(y); a,b=c or g.los(FIG)
    for q in(20,110,200,290):
        with g.at(x,y,0,q): g.b(1.,0,0,1.3,.36,1.,'a1pienj'); g.b(.75,0,.9,.7,.34,1.2,'a1pienj')
    g.b(x,y,0,1.2,1.2,h*.94,'a1pienj'); g.b(x-.35,y+.3,h*.1,.7,.7,h*.7,'a1pien')
    for f,w,k in((.56,2.,a),(.76,2.5,b),(.92,1.8,a)):
        X=x+(.5 if f<.6 else -.4 if f<.8 else 0); dysk(g,X,y,h*f,w*2,.7,k); dysk(g,X,y,h*f+.6,w*1.3,.5,b if k==a else a)
    liana(g,x+1.6,y-1.4,h*.76,min(3.2,h*.3),'a1lisj',g.los(['a1mag','a1fioj']))
def palma(g,x,y,h,c=('a1lis','a1lim')):           # palma: wygięty pień w obręczach, liście jak wachlarze, kokosy
    g.obj(); p=(g.R()-.5)*2.2; n=6
    for i in range(n): t=i/(n-1); g.b(x+p*t*t,y,i*h*.13,.8-.05*i,.8-.05*i,h*.135,'a1pienj' if i%2 else 'a1pien'); g.b(x+p*t*t,y,i*h*.13,.95-.05*i,.95-.05*i,.16,'a1pienc')
    X,z=x+p,h*.76
    for i in range(8): lisc(g,X,y,z+(.35 if i%2 else 0),i*45+10,2.9 if i%2 else 2.5,c[0] if i%2 else 'a1lisj',c[1] if i%2 else None,.9,.75)
    g.b(X,y,z+.2,.7,.7,.5,c[1])
    for q,e in((-.4,-.35),(.42,-.3),(.05,.45)): g.b(X+q,y+e,z-.3,.42,.42,.42,'a1pienc')
def bananowiec(g,x,y,h):                          # bananowiec: szerokie obwisłe liście, kiść i fioletowy pąk
    g.obj(); g.b(x,y,0,1.1,1.1,h*.3,'a1lisj'); g.b(x,y,h*.28,.9,.9,h*.3,'a1lim'); g.b(x,y,h*.5,.6,.6,h*.2,'a1lisj'); z=h*.62
    for i,(q,dl,op) in enumerate(((20,3.1,1.5),(75,2.6,.9),(130,3.,1.4),(190,2.8,1.),(250,2.9,1.6),(285,2.3,.5),(330,3.2,1.8))): lisc(g,x,y,z+.3*(i%3),q,dl,'a1lis' if i%2 else 'a1lisj','a1lim',op,1.25)
    g.b(x,y,z+.4,.6,.6,.9,'a1lim')
    with g.at(x+.62,y-.62,z-.1,45):
        g.b(0,.2,0,.24,.7,.24,'a1pien'); g.b(0,0,-.3,.2,.2,.5,'a1pien')
        for i in range(3): g.b(0,0,-.75-i*.42,1.1-i*.2,1.-i*.2,.38,'zloto' if i%2 else 'l1zboze')
        g.b(0,0,-2.1,.44,.44,.55,'a1magc')
def krzewP(g,x,y,k=1.,c=None):                    # podszyt: szerokie liście w kępie
    g.obj(); a,b=c or g.los([('a1lis','a1lisj'),('a1lisc','a1lis'),('a1lisj','a1lim')])
    g.b(x,y,0,1.1*k,1.1*k,.5*k,a)
    for i in range(6): lisc(g,x,y,.45*k+.18*k*(i%2),i*60+g.R()*20,1.35*k,a if i%2 else b,None,.35*k,.62*k)
    g.b(x,y,.5*k,.5*k,.5*k,.6*k,b)
def skrzydlo(g,x,y,h):                            # alokazja: jeden wielki sercowaty liść na łodydze
    g.obj(); g.b(x,y,0,.22,.22,h*.7,'a1lisj')
    for q,e in((0,1.),(140,.7),(230,.62)):
        with g.at(x,y,h*.62*e,q): g.b(.5,0,0,.8,1.1,.18,'a1lis'); g.b(1.,0,-.12,.8,.8,.18,'a1lis'); g.b(1.45,0,-.3,.4,.4,.2,'a1lisj'); g.b(.8,0,.14,1.3,.12,.08,'a1lim')
def kamien(g,x,y,k=1.):                           # głaz z mchem
    g.obj(); g.b(x,y,0,1.6*k,1.3*k,.8*k,'a1kamc'); g.b(x+.2*k,y+.1*k,.8*k,1.1*k,.9*k,.4*k,'a1kam'); g.b(x+.1*k,y+.15*k,1.2*k,.8*k,.7*k,.12,'a1mch'); g.b(x-.85*k,y-.6*k,0,.7*k,.6*k,.45*k,'a1kam'); g.b(x-.4*k,y-.3*k,.8*k,.7*k,.5*k,.1,'a1mch')
def korzen(g,x,y,dl=4.,rot=0,h=1.6,k=.6):         # korzeń wygięty w łuk
    g.obj()
    with g.at(x,y,0,rot):
        n=7
        for i in range(n): t=i/(n-1)*2-1; z=h*(1-t*t); g.b(t*dl/2,.12*math.sin(i*2),max(0,z-k),dl/n+.24,k,k+(z*.12 if abs(t)>.6 else 0),'a1pien' if i%2 else 'a1pienj')
        g.b(0,0,h-.02,1.2,k*.8,.12,'a1mch'); g.b(-dl/2,0,0,.9,.9,.4,'a1pienc'); g.b(dl/2,0,0,.9,.9,.4,'a1pienc')
def glowa(g,x,y,k=1.,rot=45,uszy=True,oko=False): # olbrzymia kamienna głowa kota w opasce, do brody w ziemi
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,.2,0,4.8,4.2,1.2,'a1kam'); g.b(0,.1,1.,5.2,4.4,2.,'a1kamj'); g.b(0,.2,2.9,5.,4.2,.8,'a1kamj')
        g.b(0,-2.2,.3,3.2,.9,1.3,'papier' if oko else 'a1kamj'); g.b(0,-2.72,1.15,1.2,.4,.55,'a1gli'); g.b(0,-2.7,.5,2.4,.16,.22,'a1kamc'); g.b(0,-2.7,.6,.22,.16,.6,'a1kamc')     # pysk, nos, usta
        for q in(-1,1):
            g.b(q*1.45,-2.14,1.7,1.5,.3,1.1,'a1spodc'); g.b(q*1.45,-2.3,1.82,1.15,.16,.8,'a1glif' if oko else 'a1kam','glow' if oko else 'plain'); g.b(q*1.4,-2.4,1.86,.4,.12,.72,'a1spodc'); g.b(q*1.45,-2.4,2.72,1.9,.5,.36,'a1kam')
            g.b(q*2.75,-.6,.4,.7,2.1,2.1,'a1kamc'); g.b(q*3.05,-.6,.9,.3,1.2,1.1,'a1tur')                                 # kolczyki
            if uszy: g.b(q*1.75,-.7,4.3,1.5,1.3,1.,'a1kamj'); g.b(q*1.85,-.7,5.3,.9,.9,.6,'a1kam'); g.b(q*1.7,-1.4,4.5,.8,.14,.7,'a1gli')
        g.b(0,-.1,3.5,5.6,4.8,.85,'a1gli')                                                                              # opaska z płytkami
        for i,q in enumerate((-2.1,-1.05,0,1.05,2.1)): g.b(q,-2.56,3.6,.8,.18,.64,'a1tur' if i%2 else 'zloto' if i==2 else 'a1kamj')
        g.b(0,.5,4.35,4.4,3.4,.5,'a1kam'); g.b(-.4,1.1,4.84,3.4,2.2,.25,'a1mch'); g.b(1.9,1.2,4.3,1.6,2.,.7,'a1mch'); g.b(-2.62,.6,1.6,.3,1.8,1.6,'a1mch'); g.b(2.62,1.4,1.2,.3,1.2,1.9,'a1mch')
        for q,z,d in((-2.45,3.5,1.9),(2.5,3.5,2.6),(.62,3.5,.8)): g.b(q,-2.62,z-d,.18,.18,d,'a1lisj'); g.b(q+.14,-2.7,z-d*.6,.36,.2,.3,'a1lis')
        g.b(.6,.3,4.9,.24,.24,.6,'a1lisj'); g.b(.6,.3,5.4,.8,.8,.3,'a1mag'); g.b(.6,.3,5.68,.34,.34,.2,'zloto')
def glowka(g,x,y,rot=45): glowa(g,x,y,.5,rot,True)
def wodospad(g,x,y,h=9.,w=3.):                    # wodospad: skalna ściana, trzy progi, piana i jeziorko
    g.obj(); x,y=round(x),round(y)
    for a,b,q,e in((0,1.4,w*2.2,1.),(-w*.9,.7,w*.9,.74),(w*.95,.8,w*.9,.62)): g.b(x+a,y+b,0,q,2.6,h*e*.55,'a1kamc'); g.b(x+a*.95,y+b+.2,h*e*.55,q*.86,2.3,h*e*.45,'a1kam'); g.b(x+a*.95,y+b+.2,h*e,q*.7,2.,.3,'a1mch')
    for z0,z1,d in((h*.62,h+.1,0.),(h*.3,h*.62,-.7),(0,h*.3,-1.3)):
        g.b(x,y+d,z0,w,.7,z1-z0,'a1wod'); 
        for i in range(4): g.b(x-w*.38+i*w*.25,y+d-.36,z0+(i%2)*.2,w*.1,.14,z1-z0-.3,'a1wodj'); 
        g.b(x,y+d-.3,z0,w*1.15,1.,.3,'papier')
    g.b(x,y+.4,h,w,1.8,.14,'a1wodj'); dysk(g,x,y-2.9,0,w*2.,.2,'a1wod'); dysk(g,x,y-2.9,.2,w*1.5,.06,'a1wodj'); dysk(g,x,y-2.2,.24,w*.9,.3,'papier')
    for i in range(9): q=P(i*40); g.b(x+math.cos(q)*w,y-2.9+math.sin(q)*w*.95,0,1.,.9,.45+.2*(i%2),'a1kam' if i%2 else 'a1kamj')
    lisc(g,x-w*.9,y-.6,h*.7,200,2.2,'a1lisj','a1lim',.8); lisc(g,x+w*.95,y-.5,h*.58,-30,2.2,'a1lis','a1lim',.8); liana(g,x+w*1.1,y-.7,h*.6,3.,'a1lisj','a1mag'); liana(g,x-w*1.05,y-.7,h*.72,3.6,'a1lisc','a1magj')
def raflezja(g,x,y,k=1.,c=('a1mag','a1magj','a1magc')):   # kwiat większy od kotka, leży na ziemi
    g.obj()
    for i in range(6):
        with g.at(x,y,0,i*60+15): g.b(1.05*k,0,.1,1.3*k,1.15*k,.34*k,c[0]); g.b(1.65*k,0,.24*k,.6*k,.8*k,.3*k,c[0]); g.b(1.1*k,.2*k,.44*k,.34*k,.34*k,.06,c[1]); g.b(.8*k,-.25*k,.44*k,.24*k,.24*k,.06,c[1])
    dysk(g,x,y,.1,1.6*k,.8*k,c[2]); dysk(g,x,y,.7*k,1.8*k,.24*k,c[1]); dysk(g,x,y,.94*k,1.2*k,.05,c[2])
    for i in range(5): q=P(i*72); g.b(x+math.cos(q)*.3*k,y+math.sin(q)*.3*k,.95*k,.14,.14,.4*k,'zloto')
def helikonia(g,x,y,h=2.2):                       # helikonia: czerwono-żółte kły na łodydze
    g.obj()
    for a,b,e in((0,0,1.),(.5,.3,.75),(-.45,.25,.66)):
        g.b(x+a,y+b,0,.16,.16,h*e,'a1lisj')
        for i in range(4): s=1 if i%2 else -1; g.b(x+a+s*.24,y+b,h*e-.2-i*.3,.5,.24,.26,'a1czr'); g.b(x+a+s*.5,y+b,h*e-.06-i*.3,.2,.2,.24,'zloto')
    lisc(g,x,y,.3,210,1.5,'a1lis',None,.2); lisc(g,x,y,.3,-20,1.5,'a1lisj',None,.2)
def orchidea(g,x,y,c='a1fioj'):                   # drobny storczyk
    g.obj(.3); g.b(x,y,0,.1,.1,.6,'a1lisj'); g.b(x,y,.55,.5,.16,.16,c); g.b(x,y,.55,.16,.5,.16,c); g.b(x,y,.7,.16,.16,.2,'a1mag' if c!='a1mag' else 'zloto')
def dzbanecznik(g,x,y,k=1.,c='a1ven'):            # roślina-dzbanek z klapką
    g.obj()
    for a,b,e in((0,0,1.),(.95,.5,.7),(-.8,.6,.62)):
        X,Y,q=x+a*k,y+b*k,k*e; dysk(g,X,Y,0,.7*q,.5*q,'a1venc'); dysk(g,X,Y,.45*q,1.05*q,1.*q,c); dysk(g,X,Y,1.4*q,1.3*q,.24*q,'a1pys'); dysk(g,X,Y,1.62*q,.8*q,.04,'a1pysc'); g.b(X+.3*q,Y+.5*q,1.6*q,.9*q,.5*q,.24*q,'a1venj'); g.b(X+.15*q,Y+.15*q,1.95*q,.9*q,.7*q,.18*q,'a1venj')
        for i in(-1,1): g.b(X+i*.2*q,Y-.52*q,.7*q,.14*q,.1,.6*q,'a1pys')
def mrowisko(g,x,y,k=1.):                         # kopiec mrówek-kucharek: ganki, chorągiewki z liści
    g.obj(); dysk(g,x,y,0,4.4*k,.9*k,'a1glic'); dysk(g,x+.1*k,y,.9*k,3.4*k,1.*k,'a1gli'); dysk(g,x-.1*k,y+.1*k,1.9*k,2.3*k,1.*k,'a1gli'); dysk(g,x,y+.1*k,2.9*k,1.3*k,.8*k,'a1glij'); dysk(g,x,y+.1*k,3.7*k,.6*k,.05,'a1mroc')
    with g.at(x,y,0,45,k):
        for a,z,d in((0,.1,-2.15),(-.75,1.1,-1.7),(.7,1.5,-1.55),(.05,2.3,-1.2)): g.b(a,d,z,.66,.24,.6,'a1mroc'); g.b(a,d-.05,z+.55,.84,.3,.18,'a1glij')
    for i,(a,b,z) in enumerate(((1.9,-.9,.7),(-1.6,-1.,.8),(.9,.3,2.9),(-.5,-1.9,.6))): g.b(x+a*k,y+b*k,z*k,.1,.1,.9*k,'a1pienc'); g.b(x+a*k+.35*k,y+b*k,z*k+.4*k,.7*k,.1,.5*k,'a1lim' if i%2 else 'a1lisj')
def skrawki(g,x,y):                               # skrawki liści zgubione po drodze
    g.obj(.3)
    for _ in range(3):
        with g.at(x+g.R()*1.2-.6,y+g.R()*1.2-.6,0,g.R()*90): g.b(0,0,0,.44,.3,.08,g.los(['a1lim','a1lisj','a1lis']))
def lisciol(g,x,y):                               # zeschły liść na ziemi
    g.obj(.3)
    with g.at(x,y,0,g.R()*180): k=g.los(['a1lisc','a1lis','a1glic','a1lisj']); g.b(0,0,0,.8,.36,.07,k); g.b(.44,0,0,.24,.18,.06,k); g.b(0,0,.07,.7,.07,.03,'a1lim')
def platek(g,x,y):                                # różowe płatki
    g.obj(.3)
    for _ in range(3): g.b(x+g.R()*1.3-.65,y+g.R()*1.3-.65,0,.3,.24,.07,g.los(['a1mag','a1magj','a1magj']))
def paproc(g,x,y,k=.8): g.paproc(x,y,k,g.los(['a1lis','a1lisj','a1lisc']))
def kepa(g,x,y):                                  # kępka trawy
    g.obj(.3)
    for i in range(4): g.b(x+g.R()*.7-.35,y+g.R()*.7-.35,0,.12,.12,.35+g.R()*.45,g.los(['a1lisj','a1lim','a1lis']))
def grzybki(g,x,y,k=.7,c='a1fioj'):               # blade grzybki w cieniu
    g.obj(.3)
    for a,b,e in((0,0,1.),(.4,.2,.7),(-.3,.3,.55)): g.b(x+a*k,y+b*k,0,.16*k,.16*k,.55*e*k,'papier'); g.b(x+a*k,y+b*k,.5*e*k,.6*e*k,.6*e*k,.24*e*k,c)
def stela(g,x,y,h=4.,rot=45):                     # kamienna stela z płaskorzeźbą kota
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,2.2,1.4,.5,'a1kamc'); g.b(0,0,.5,1.7,.9,h-.5,'a1kam'); g.b(0,0,h,1.3,.8,.35,'a1kamj'); g.b(-.3,.1,h+.3,.8,.6,.16,'a1mch')
        g.b(0,-.5,h*.62,1.1,.14,.8,'a1kamj'); [g.b(q*.4,-.5,h*.62+.75,.3,.14,.3,'a1kamj') for q in(-1,1)]; [g.b(q*.26,-.6,h*.62+.34,.22,.08,.22,'a1tur') for q in(-1,1)]; g.b(0,-.6,h*.62+.1,.2,.08,.14,'a1kamc')
        for i in range(3): g.b(0,-.5,.8+i*h*.15,1.2-.2*(i%2),.12,h*.08,'a1kamc' if i%2 else 'a1kamj')
        g.b(.7,-.5,h*.3,.18,.16,h*.5,'a1lisj'); g.b(.8,-.56,h*.45,.4,.16,.3,'a1lis')
def kolumna(g,x,y,h=2.6):                         # pęknięta kolumna z twarzą
    g.obj(); g.b(x,y,0,1.9,1.9,.4,'a1kamc'); dysk(g,x,y,.4,1.4,h-.4,'a1kam'); dysk(g,x,y,h*.5,1.55,.3,'a1tur'); g.b(x+.15,y-.1,h,.9,.8,.4,'a1kamj'); g.b(x-.2,y+.2,h+.1,.8,.7,.2,'a1mch'); g.b(x+.76,y+.2,h*.2,.14,.4,h*.6,'a1mch')
def piramidka(g,x,y,k=1.):                        # mała świątynia schodkowa pochłonięta przez dżunglę
    g.obj(); x,y=round(x),round(y); z=0
    for i,w in enumerate((8.4,6.8,5.2,3.8)): W=w*k; g.b(x,y,z,W,W,1.1*k,'a1kam' if i%2 else 'a1kamc'); g.b(x,y,z+1.1*k,W+.14,W+.14,.18,'a1kamj'); z+=1.26*k
    for d in(0,1):                                 # schody z dwóch widocznych stron
        for i in range(10):
            q=(4.7-i*.27)*k; s=(0,-q) if d==0 else (q,0); g.b(x+s[0],y+s[1],0,1.9*k if d==0 else .5*k,.5*k if d==0 else 1.9*k,.5*k*(i+1),'a1kamj' if i%2 else 'a1kam')
    g.b(x,y,z,2.8*k,2.8*k,1.7*k,'a1kam'); g.b(x,y,z+1.7*k,3.3*k,3.3*k,.4*k,'a1kamc'); g.b(x,y,z+2.1*k,2.2*k,2.2*k,.6*k,'a1kamj'); g.b(x,y,z+2.7*k,1.2*k,1.2*k,.5*k,'a1mch')
    g.b(x,y-1.42*k,z,1.*k,.14,1.2*k,'a1spodc'); g.b(x+1.42*k,y,z,.14,1.*k,1.2*k,'a1spodc'); [g.b(x+q*.22*k,y-1.5*k,z+.6*k,.2*k,.1,.2*k,'a1glif','glow') for q in(-1,1)]
    for a,b,w,e in((-3.2,-3.4,1.6,1.2),(3.3,2.6,1.8,2.4),(-2.4,-2.7,1.,3.7),(2.4,-2.6,1.4,2.45)): g.b(x+a*k,y+b*k,e*k,w*k,w*.8*k,.24,'a1mch')
    with g.at(x-1.4*k,y+1.2*k,z+1.6*k,0): g.b(0,0,0,.7,.7,2.,'a1pien'); dysk(g,0,0,1.8,3.4,.9,'a1lis'); dysk(g,0,0,2.6,2.2,.7,'a1lisj')   # drzewo, które wyrosło na dachu
    for a,b,z0,d in((-1.9*k,-3.45*k,2.4*k,1.8),(1.4*k,-2.7*k,3.6*k,2.2),(2.7*k,-1.*k,3.6*k,2.),(3.5*k,1.9*k,2.4*k,1.6)): liana(g,x+a,y+b,z0,d,'a1lisj',g.los(['a1mag',None]))
def misa(g,x,y,k=1.):                             # kamienna misa z ogniem: daje światło
    g.obj(); g.b(x,y,0,1.5*k,1.5*k,.35*k,'a1kamc'); g.b(x,y,.35*k,.8*k,.8*k,1.*k,'a1kam'); dysk(g,x,y,1.3*k,1.8*k,.5*k,'a1kamj'); g.b(x+.02,y-.92*k,1.38*k,.6*k,.1,.3*k,'a1tur'); g.b(x+.92*k,y,1.38*k,.1,.6*k,.3*k,'a1tur'); dysk(g,x,y,1.75*k,1.3*k,.12*k,'a1czr','glow'); g.b(x,y,1.85*k,.7*k,.7*k,.5*k,'swiatlo','glow'); g.b(x+.1*k,y,2.3*k,.34*k,.34*k,.45*k,'papier','glow'); g.swiatlo(x,y,4.6)
def totemik(g,x,y,n=3,k=1.,rot=45):               # drewniany totem z kocich pysków
    g.obj(); C=[('a1tur','a1turj','zloto'),('a1czr','krem','a1tur'),('a1gli','zloto','a1czr')]
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,1.9,1.9,.3,'a1kamc')
        for i in range(n):
            a,b,c=C[i%3]; z=.3+i*1.35; g.b(0,0,z,1.4,1.3,1.15,a); g.b(0,0,z+1.12,1.6,1.5,.22,c); g.b(0,-.72,z+.12,.9,.26,.42,b); g.b(0,-.88,z+.2,.5,.1,.14,'tusz')
            for q in(-1,1): g.b(q*.38,-.68,z+.62,.36,.14,.34,'papier'); g.b(q*.36,-.76,z+.68,.18,.1,.2,'tusz'); g.b(q*.86,0,z+.2,.4,.6,.6,b)
        z=.3+n*1.35
        for q in(-1,1): g.b(q*.5,0,z,.4,.5,.5,C[(n-1)%3][0])
        for i,c in enumerate(('a1czr','zloto','a1tur')): g.b(-.4+i*.4,.3,z,.24,.2,1.1+.4*(i==1),c)
def stolT(g,x,y,k=1.):                            # podest totemu: krąg z płytami
    g.obj(); dysk(g,x,y,0,5.4*k,.5*k,'a1kamc'); dysk(g,x,y,.5*k,4.6*k,.4*k,'a1kam'); dysk(g,x,y,.9*k,3.2*k,.3*k,'a1kamj'); 
    for i in range(8): q=P(i*45); g.b(x+math.cos(q)*2.*k,y+math.sin(q)*2.*k,.9*k,.6*k,.6*k,.16*k,'a1tur' if i%2 else 'zlotoc')
    totemik(g,x,y,4,1.25*k)
def glif(g,x,y,r=0,n=0,k=1.):                     # płyta z glifem w ziemi, bez kolizji
    g.obj(.3)
    with g.at(x,y,0,r,k):
        g.b(0,0,0,1.7,1.7,.06,'a1kamj'); g.b(0,0,.06,1.4,1.4,.02,'a1kam')
        if n==0: g.b(0,0,.08,.9,.2,.02,'a1tur'); g.b(0,.35,.08,.2,.5,.02,'a1tur'); g.b(0,-.4,.08,.5,.2,.02,'a1tur')
        elif n==1: g.b(0,0,.08,.9,.9,.02,'a1tur'); g.b(0,0,.1,.5,.5,.02,'a1kam'); g.b(0,0,.12,.2,.2,.02,'a1tur')
        elif n==2: [g.b(-.35+i*.35,0,.08,.18,.9,.02,'a1czr') for i in range(3)]
        else: g.b(0,-.2,.08,.8,.3,.02,'a1czr'); [g.b(q*.3,.25,.08,.24,.3,.02,'a1czr') for q in(-1,1)]
def bloki(g,x,y,k=1.):                            # rozsypane bloki budowli
    g.obj(); g.b(x,y,0,1.6*k,1.2*k,.9*k,'a1kamc'); g.b(x+.2*k,y+.1*k,.9*k,.9*k,.9*k,.6*k,'a1kam'); g.b(x-1.*k,y-.6*k,0,.8*k,.7*k,.6*k,'a1kamj'); g.b(x+1.1*k,y-.5*k,0,.7*k,.9*k,.4*k,'a1kam'); g.b(x,y-.62*k,.3*k,.6*k,.08,.4*k,'a1tur'); g.b(x-.2*k,y+.2*k,1.5*k,.6*k,.6*k,.1,'a1mch')
def koc(g,x,y):                                   # obozowisko botanika: namiot z liścia, notes, latarka, słoje
    g.obj(); 
    for q in(-1.5,1.5): g.b(x+q,y+.6,0,.2,.2,2.3 if q<0 else 2.6,'a1pien')
    with g.at(x,y+.4,2.2,8): g.b(0,0,0,4.6,3.2,.22,'a1lis'); g.b(0,0,.22,4.4,.3,.1,'a1lim'); [g.b(-1.6+i*.8,0,.22,.14,2.8,.06,'a1lisj') for i in range(5)]
    g.b(x-.4,y+.4,0,2.6,1.6,.3,'krem'); g.b(x-1.3,y+.4,.3,.7,1.2,.26,'a1turj'); g.b(x+1.5,y-.7,0,1.,.8,.8,'karton'); g.b(x+1.5,y-.7,.8,.5,.5,.6,'a1turj'); g.b(x+1.5,y-.7,1.4,.4,.4,.12,'pien'); g.b(x+.4,y-1.3,0,.8,.6,.12,'papier'); g.b(x+.4,y-1.3,.12,.5,.06,.03,'a1mag'); g.b(x-1.6,y-1.1,0,.6,.6,.7,'latarnia'); g.b(x-1.6,y-1.1,.2,.64,.64,.34,'swiatlo','glow'); g.swiatlo(x-1.6,y-1.1,3.4)
def kladkaL(g,x,y,dl=7.,rot=0):                   # most z lin wysoko między pniami
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1): g.b(q*dl/2,0,0,1.,1.,5.4,'a1pien'); dysk(g,q*dl/2,0,5.2,3.4,.9,'a1lis'); dysk(g,q*dl/2,0,6.,2.2,.7,'a1lisj')
        for i in range(9): t=i/8*2-1; z=4.2-1.1*(1-t*t); g.b(t*dl/2*.9,0,z,.6,1.3,.16,'wieko' if i%2 else 'skrzynia'); g.b(t*dl/2*.9,-.6,z+.6,.85,.1,.12,'skoraj'); g.b(t*dl/2*.9,.6,z+.6,.85,.1,.12,'skoraj')
        liana(g,1.,-.6,3.3,1.8,'a1lisj','a1mag')
def lilia(g,x,y,k=1.,kw=None):                    # wiktoria: wielki liść z brzegiem, na nim czasem kwiat
    g.obj(.3); dysk(g,x,y,-.45,1.9*k,.12,'a1lisj'); 
    for i in range(8): q=P(i*45); g.b(x+math.cos(q)*.86*k,y+math.sin(q)*.86*k,-.36,.42*k,.42*k,.16,'a1mag' if i%2 else 'a1lim')
    if kw: g.b(x,y,-.33,.7,.7,.2,kw); g.b(x,y,-.13,.4,.4,.24,'papier'); g.b(x,y,.08,.16,.16,.14,'zloto')
def papirus(g,x,y,h=1.8):                         # trzcina z pióropuszem nad wodą
    g.obj(.3)
    for _ in range(3): a,b=(g.R()-.5)*.8,(g.R()-.5)*.8; e=h*(.7+.4*g.R()); g.b(x+a,y+b,0,.1,.1,e,'a1lisj'); g.b(x+a,y+b,e-.1,.7,.16,.16,'a1lim'); g.b(x+a,y+b,e-.1,.16,.7,.16,'a1lim')
def gniazdoP(g,x,y):                              # budka z papugami na pniu
    g.obj(); g.b(x,y,0,1.1,1.1,1.9,'a1pien'); g.b(x,y,1.9,1.9,1.9,.2,'a1pienj'); g.b(x,y,2.1,1.5,1.5,.3,'a1glic')
    for a,b,c,d in((-.35,-.2,'a1czr','a1tur'),(.4,.25,'a1tur','zloto')): g.b(x+a,y+b,2.3,.5,.5,.8,c); g.b(x+a,y+b,3.05,.44,.44,.44,c); g.b(x+a+.14,y+b-.24,3.1,.2,.2,.2,'papier'); g.b(x+a-.1,y+b-.3,3.05,.2,.2,.24,'tusz'); g.b(x+a+.1,y+b+.35,1.9,.3,.24,.6,d)
def wejscie(g,x,y):                               # brama dżungli: dwie głowy, między nimi łuk z korzeni i kwiatów
    for q in(-1,1): glowa(g,x+q*6.1,y+3.6,.56,45,True,True)
    korzen(g,x,y+4.4,12.8,0,7.,1.4); g.obj()
    for q in(-3.8,-1.4,1.2,3.6): dysk(g,x+q,y+4.4,6.6-abs(q)*.55,2.8,.8,'a1lis' if q<0 else 'a1lisj')
    for q in(-3.,-1.6,0,1.7,3.1): liana(g,x+q,y+4.2,6.-abs(q)*.5,1.6+(abs(q)<1)*.6,'a1lisj',('a1mag','a1magj','a1fioj')[int(abs(q))%3])
    for q in(-1,1): misa(g,x+q*3.6,y+1.4,.8)
ZIE=('a1traw a1trawc a1trawj a1spod a1spodc a1gli a1glic a1glij a1kam a1kamc a1kamj a1mch a1wod a1wodj a1magj a1lisc','a1gli a1glic a1glij a1kam a1kamc a1kamj','a1glic','a1lisj',['swiatlo','a1glif'],'a1wod a1wodj')
def atlas(rz):
    rz('drzewo',*[(lambda h,r,c:lambda g,x,y:figowiec(g,x,y,h,r,c))(h,r,c) for h,r,c in((5.8,2.5,FIG[0]),(7.,3.,FIG[2]),(8.6,3.3,FIG[1]))],*[(lambda h,c:lambda g,x,y:ceiba(g,x,y,h,c))(h,c) for h,c in((8.5,FIG[0]),(11.,FIG[2]))],*wys(palma,5.6,7.4),*wys(bananowiec,4.8))
    rz('niski',*[(lambda k,c:lambda g,x,y:krzewP(g,x,y,k,c))(k,c) for k,c in((.85,FIG[0]),(1.05,FIG[2]),(1.2,FIG[1]))],*wys(skrzydlo,1.7,2.1),lambda g,x,y:kamien(g,x,y,.9),lambda g,x,y:kamien(g,x,y,.75),lambda g,x,y:helikonia(g,x,y,1.6),lambda g,x,y:korzen(g,x,y,2.6,30,.95,.45),lambda g,x,y:korzen(g,x,y,2.6,120,.95,.45))
    rz('glowaD',lambda g,x,y:glowa(g,x,y,1.2,25)); rz('glowa',lambda g,x,y:glowa(g,x,y,.62),lambda g,x,y:glowa(g,x,y,.55,75,False)); rz('wodospad',lambda g,x,y:wodospad(g,x,y,9.,3.)); rz('piramidka',piramidka)
    rz('figD',lambda g,x,y:figowiec(g,x,y,11.,4.4,FIG[2])); rz('palma',*wys(palma,6.4)); rz('bananowiec',*wys(bananowiec,4.2))
    rz('raflezja',lambda g,x,y:raflezja(g,x,y,1.15,('a1fio','a1fioj','a1magc')),lambda g,x,y:raflezja(g,x,y,1.25)); rz('helikonia',*wys(helikonia,2.3)); rz('dzban',lambda g,x,y:dzbanecznik(g,x,y,1.2),lambda g,x,y:dzbanecznik(g,x,y,1.5)); rz('skrzydlo',*wys(skrzydlo,1.6,2.2,2.6))
    rz('mrowisko',lambda g,x,y:mrowisko(g,x,y,.8),lambda g,x,y:mrowisko(g,x,y,1.1)); rz('mrowiskoD',lambda g,x,y:mrowisko(g,x,y,1.7)); rz('stela',*wys(stela,3.2,4.2)); rz('kolumna',*wys(kolumna,1.8,2.8)); rz('totem',lambda g,x,y:totemik(g,x,y,2),lambda g,x,y:totemik(g,x,y,3)); rz('tron',lambda g,x,y:glowa(g,x,y,1.55,45,True,True))
    rz('lampa',lambda g,x,y:misa(g,x,y,.9)); rz('misa',lambda g,x,y:misa(g,x,y,1.1)); rz('kamien',*[(lambda k:lambda g,x,y:kamien(g,x,y,k))(k) for k in(.6,.8,1.05)]); rz('krzak',*[(lambda c:lambda g,x,y:krzewP(g,x,y,.9,c))(c) for c in FIG[:3]]); rz('korzen',lambda g,x,y:korzen(g,x,y,4.4,20,1.9),lambda g,x,y:korzen(g,x,y,5.,110,2.2)); rz('bloki',lambda g,x,y:bloki(g,x,y,.9),lambda g,x,y:bloki(g,x,y,1.2)); rz('koc',koc); rz('papugi',gniazdoP)
    rz('glif',*[(lambda r,n:lambda g,x,y:glif(g,x,y,r,n))(r,n) for r,n in((0,0),(0,1),(45,2),(45,3),(0,3),(45,1))]); rz('skrawki',*ile(skrawki,4)); rz('lisciol',*ile(lisciol,6)); rz('platek',*ile(platek,4)); rz('paproc',*[(lambda k:lambda g,x,y:paproc(g,x,y,k))(k) for k in(.7,.9,1.1)]); rz('kepa',*ile(kepa,4)); rz('grzybek',lambda g,x,y:grzybki(g,x,y,.8),lambda g,x,y:grzybki(g,x,y,.7,'a1magj')); rz('orchidea',*[(lambda c:lambda g,x,y:orchidea(g,x,y,c))(c) for c in('a1fioj','a1magj','a1mag','papier')])
    rz('lilia',lambda g,x,y:lilia(g,x,y,.9),lambda g,x,y:lilia(g,x,y,1.1,'a1magj'),lambda g,x,y:lilia(g,x,y,.7),dz=.45); rz('papirus',*ile(papirus,4))
BIOM=dict(wejscie=wejscie)
