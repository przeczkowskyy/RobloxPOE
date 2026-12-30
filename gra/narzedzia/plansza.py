# Kraina testowa z klocków: blender -b --factory-startup -P plansza.py -- <folder na warstwy>
import os,sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from swiat import *
MW,MH=2160,1560                       # rozmiar planszy w pikselach
random.seed(11); R=random.random
# ---------- układ planszy ----------
DR=[([(0,-66),(-3,-46),(-2,-31),(1,-20),(0,-8),(2,2),(1,12)],2.2),([(0,-8),(-9,-8),(-17,-3),(-26,-2),(-40,1),(-56,-3)],1.9),([(0,-8),(9,-6),(17,-1),(23,3)],1.9),([(-26,-2),(-35,6),(-37,22)],1.7),([(23,3),(33,-6),(37,-22)],1.7),([(1,12),(-1,20)],1.6),([(-37,22),(-30,36),(-26,60)],1.6),([(0,-31),(-14,-36),(-28,-36)],1.6),([(23,3),(34,16),(36,34)],1.6)]
def odc(p,a,b):
    dx,dy=b[0]-a[0],b[1]-a[1]; q=max(0,min(1,((p[0]-a[0])*dx+(p[1]-a[1])*dy)/(dx*dx+dy*dy))); return math.hypot(p[0]-a[0]-q*dx,p[1]-a[1]-q*dy)
def dpath(s,t):
    w=.5*math.sin(s*.9+t*.4)+.4*math.sin(t*1.1-s*.3); v=min(min(odc((s,t),a,b) for a,b in zip(l,l[1:]))-r for l,r in DR)
    return min(v,math.hypot(s,(t+8)*.95)-5.6,math.hypot(s-23,t-3)-8.2,math.hypot(s+37,t-23)-6.4,math.hypot(s-37,t+24)-6.4,math.hypot(s+29,t+36)-5.4,math.hypot(s-36,t-35)-5.6)+w*.6
def path(x,y): return dpath(*ST(x,y))<0
ST_=((-18.5,-15,6.6,4.3),(15.5,-22,4.6,3.),(-20,22,5.6,3.8),(16,-44,5.4,3.6),(-44,-20,4.6,3.4))
def pond(x,y): s,t=ST(x,y); return any(((s-a)/c)**2+((t-b)/d)**2<1 for a,b,c,d in ST_)
CX,CY=P(-2,26); CX,CY=round(CX),round(CY)          # narożnik kaplicy
def kap(x,y,m=0): return CX-m<x<CX+13+m and CY-11-m<y<CY+m
def arena(s,t): return math.hypot(s-23,t-3)
SM,TM=MW/2/K+3,MH/2/(K*.6)+3
for X in range(-86,86):
    for Y in range(-86,86):
        x,y=X+.5,Y+.5; s,t=ST(x,y)
        if abs(s)>SM or t>TM or t<-TM-1: continue
        typ(0.); i,j=X//2,Y//2
        if pond(x,y): typ(.2); box(x,y,-1,1,1,.55,random.choice(['2fc4d6','3bd0df','2fc4d6','8cecf0']))
        elif path(x,y): typ(.1); box(x,y,-1,1,1,1.0,'f3d9a6')
        else: box(x,y,-1,1,1,1,'7be39a' if (i+j)%2 else '70da92')
obj()
for i in range(-84,84):
    for j in range(-84,84):
        x,y=i+.5,j+.5
        if not pond(x,y) and any(pond(x+a,y+b) for a,b in((1,0),(-1,0),(0,1),(0,-1))) and abs(ST(x,y)[0])<SM: box(x,y,0,.96,.96,.3+.25*(R()>.6),'f6ead2')
# płyty posadzki: arena i dziedziniec kaplicy
typ(.1)
for i in range(-42,42):
    for j in range(-42,42):
        x,y=i*2+1,j*2+1; s,t=ST(x,y)
        if arena(s,t)<7.4 or math.hypot(s,t+8)<4.2 or math.hypot(s+37,t-23)<5.2 or math.hypot(s-37,t+24)<5.2: box(x,y,0,1.94,1.94,.12,random.choice(['f7e6cf','f7e6cf','e8cfe0']))
for i in range(6):
    for j in range(5): box(CX+1.8+i*2,CY-1.6-j*2,0,1.94,1.94,.16,random.choice(['f7e6cf','e8cfe0']))
def flower(x,y):
    obj(.3); c=random.choice(['ff7f8f','ffd34d','ffffff','b98cff','ff9a5c'])
    box(x,y,0,.1,.1,.4,'3a9c62'); box(x,y,.4,.42,.14,.14,c); box(x,y,.4,.14,.42,.14,c); box(x,y,.42,.15,.15,.17,'ffc83d')
DRZ=[]
def tree(s,t,cols,h=3,r=2.4):
    obj();x,y=P(s,t); x,y=round(x),round(y); DRZ.append((s,t))
    box(x,y,0,1.4,1.4,.4,'8a5a44'); box(x,y,0,1,1,h+1,'9b6750'); z=h
    for q,hh in((.72,1),(1,1),(1,1),(.8,1),(.45,.8)):
        w=round(r*2*q); c=cols[0] if q>.9 else cols[1]
        box(x,y,z,w,max(1,w-2),hh,c); box(x,y,z,max(1,w-2),w,hh,c)
        if w>2: box(x,y,z,w-1,w-1,hh-.01,c)
        z+=hh
def bush(s,t,c):
    obj();x,y=P(s,t);x,y=round(x),round(y); box(x,y,0,2,1.4,.8,c[0]);box(x,y,0,1.4,2,.8,c[0]);box(x,y,.8,1.2,1.2,.5,c[1])
def rock(s,t,k):
    obj();x,y=P(s,t); box(x,y,0,1.5*k,1.2*k,.8*k,'d9cdea');box(x+.35*k,y+.1*k,.8*k,.7*k,.8*k,.45*k,'e6dcf2');box(x-.9*k,y-.5*k,0,.6*k,.6*k,.4*k,'d9cdea')
PK=('ff8fa8','ffabba');CO=('ff8a5f','ffa677');MI_=('38bfa4','5dd6b6');LI=('b58cf2','caa6ff')
def zajete(s,t,m=1.):
    x,y=P(s,t); return dpath(s,t)<m or pond(x,y) or any(((s-a)/(c+m))**2+((t-b)/(d+m))**2<1 for a,b,c,d in ST_) or kap(x,y,1.5+m)
def zaslania(s,t,h): return any(zajete(s+a,t+1+b*1.1,.0) for a in(-2,0,2) for b in range(int(h*1.35/1.1)))
# las na obrzeżach, potem pojedyncze drzewa w środku; drzewo nie może zasłaniać ścieżki
kr=[]
for k in range(9000):
    s,t=(R()*2-1)*(SM-1),(R()*2-1)*(TM-1); brzeg=max(abs(s)/(SM-3),abs(t)/(TM-3)); h=random.choice([2,2,3,3,4])
    if (brzeg<.8 and R()>.09) or zajete(s,t,2.6) or zaslania(s,t,h+4.6) or any(math.hypot(s-a,(t-b))<(4.6 if brzeg>.8 else 8.5) for a,b in DRZ): continue
    c=random.choice([PK,PK,CO,MI_] if s<-4 else [CO,LI,PK,MI_] if s<10 else [LI,CO,LI,PK]); tree(s,t,c,h,random.choice([2,2.4,2.5]))
def rozrzuc(n,f,m,od):
    k=0;l=[]
    for _ in range(9000):
        if k>=n: break
        s,t=(R()*2-1)*(SM-3),(R()*2-1)*(TM-3)
        if zajete(s,t,m) or any(math.hypot(s-a,t-b)<od for a,b in l) or any(math.hypot(s-a,t-b)<2.6 for a,b in DRZ): continue
        f(s,t);l.append((s,t));k+=1
rozrzuc(52,lambda s,t:bush(s,t,random.choice([MI_,MI_,PK,CO] if s<8 else [LI,MI_,CO])),1.2,5)
rozrzuc(24,lambda s,t:rock(s,t,random.choice([.7,.9,1.2])),1.,7)
rozrzuc(300,lambda s,t:flower(*P(s,t)),.3,1.1)
# ---------- ruiny ----------
G={'R':'ff5f6d','Y':'ffd23f','B':'35b6f0','P':'a06bff','T':'2fd2b0','O':'ff9440'}
W1=["....SS....SS....","...SSSS..SSSS...","..SSSSSSSSSSSS..",".SSSSSLLLLSSSSS.","SSSSSLRYYBLSSSSS","SSSSLRYYYYBLSSSS","SSSLRROYYTBBLSSS","SSSLROOYYTTBLSSS","SSSLPOOYYTTPLSSS","SSSLPPOYYTPPLSSS","SSSLRPPYYPPBLSSS","SSSLRRPYYPBBLSSS","SSSLLLLLLLLLLSSS","SSSSSSSSSSSSSSSS"]
W2=[".............","SS...........","SSS..........","SSSS.........","SSSSS...S....","SSSSS..SSS...","SSS....SSSS..","SSL....LSSSS.","SSL....LSSSS.","SSL....LSSSSS","SSL....LSSSSS","SSL....LSSSSS","SSL....LSSSSS","SSL....LSSSSS"]
W3=["S.......SS....","SS..S...SSS..S","SSSSSS.SSSS.SS","SSSSSSSSSSSSSS"]
def wall(rows,axis,o):
    H=len(rows)
    for r,row in enumerate(rows):
        for i,ch in enumerate(row):
            if ch=='.':continue
            z=(H-1-r)*.72; u=i*.72+.36; x,y=(o[0]+u,o[1]) if axis=='x' else (o[0],o[1]+u)
            c,d,k=(G[ch],.3,'glow') if ch in G else ('fff2d6',1.7,'plain') if ch=='L' else ('ecd9c4',1.25,'plain')
            w,dd=(.72,d) if axis=='x' else (d,.72); box(x,y,z,w,dd,.72,c,k)
obj(); wall(W1,'x',(CX,CY)); wall([r[::-1] for r in W2],'y',(CX-.2,CY-13*.72+.3))
ax,ay=P(23,12.4); obj(); wall(W3,'x',(ax-4,ay)); obj(); wall([r[::-1] for r in W3],'y',(ax-4.2,ay-14*.72+.3))
def ivy(x,y,z,n):
    obj()
    for _ in range(n): box(x+(R()-.5)*1.5,y-.75,z+(R()-.5)*3,.36,.3,.36,random.choice(['45c07a','6bdb93','ff9fb4']))
ivy(CX+1.4,CY,6,16);ivy(CX+10.4,CY,5,20);ivy(ax-1,ay,1.6,10)
def pillar(x,y,h,broken=False):
    obj(); box(x,y,0,1.8,1.8,.5,'f8ead8');box(x,y,.5,1.2,1.2,h,'ecd9c4')
    if broken: box(x+.2,y,h+.5,.7,.9,.45,'ecd9c4')
    else: box(x,y,h+.5,1.8,1.8,.5,'f8ead8'); box(x,y,h+1.18,.9,.9,.8,'ffc94a','glow');box(x,y,h+1.98,1.2,1.2,.25,'ff7466')
pillar(CX+3,CY-8.6,3.6);pillar(CX+4,CY-12.6,1.4,True);pillar(CX+13.6,CY-3,3.6)
for a,h,b in((170,3.4,0),(60,1.2,1),(-20,3.4,0),(-110,1.,1)):
    for u,w in((-37,23),(37,-24)): pillar(*P(u+5.9*math.cos(math.radians(a)),w+5.9*math.sin(math.radians(a))),h,bool(b))
for a,h,b in((200,3.4,0),(150,1.6,1),(-20,3.4,0),(25,1.2,1),(-60,1.,1),(-120,1.4,1)): pillar(*P(23+7.9*math.cos(math.radians(a)),3+7.9*math.sin(math.radians(a))),h,bool(b))
def lamp(s,t):
    obj(); x,y=P(s,t); box(x,y,0,.8,.8,.3,'6a4a9c'); box(x,y,.3,.3,.3,2.3,'6a4a9c'); box(x,y,2.6,.9,.9,.15,'ff7466'); box(x,y,2.75,.66,.66,.7,'ffd65a','glow'); box(x,y,3.45,1,1,.22,'ff7466'); box(x,y,3.67,.5,.5,.2,'ff7466')
for s,t in((-4.6,-27),(4,-19),(-6,-3.6),(6.2,-11.4),(-5.4,-13),(-13,-1.4),(-22,1.4),(-24,-5.6),(-33,1.6),(-31.4,19),(-41,29),(31,-9),(32,-19),(42.4,-28),(-10,-33),(-5,-40),(30,8),(31,31),(41,38),(12.6,1.8),(12.5,-7.8),(4.8,4),(-2,8)): lamp(s,t)
def mush(s,t,k,c):
    obj(); x,y=P(s,t)
    with at(x,y,0,0,k):
        box(0,0,0,.7,.7,1.1,'fff1dc');box(0,0,1,2,2,.45,c);box(0,0,1.45,1.5,1.5,.35,c);box(0,0,1.8,.8,.8,.2,c)
        for a,b in((.6,-.6),(-.4,-.75),(.75,.3)): box(a,b,1.2,.42,.42,.3,'ffffff')
for a in((-9.5,-19,1.1,'ff6675'),(-8,-20.4,.7,'ff9a5c'),(-27,-13,1.,'ff6675'),(9.6,-24,.9,'ff6675'),(21.5,-20,1.1,'8d6cf0'),(8.5,1,.8,'ff6675'),(-12,5.5,1.1,'8d6cf0'),(-10.4,4.6,.7,'ff6675'),(6,-30,.8,'ff9a5c'),(31,-7,1.,'8d6cf0'),(-28,6,1.,'ff9a5c'),(-43,14,1.1,'8d6cf0'),(-30,29,1.,'ff6675'),(44,-15,1.1,'ff6675'),(30,-30,.8,'ff9a5c'),(-22,-29,1.1,'ff6675'),(-36,-31,.8,'8d6cf0'),(28,38,1.,'ff9a5c'),(8,-37,1.,'ff6675'),(45,6,1.1,'8d6cf0'),(-14,34,1.,'ff6675')): mush(*a)
for a,b,c,d in ST_:
    for q in((.1,.2),(-.45,-.2),(.4,-.35),(-.1,.62)):
        obj(.3); x,y=P(a+q[0]*c,b+q[1]*d); x,y=math.floor(x)+.5,math.floor(y)+.5; box(x,y,-.45,.9,.9,.1,'54cf7e'); box(x+.15,y,-.35,.3,.3,.22,'ff9fc0')
for s,t,c in((-6.2,-24,'ffd23f'),(28,-1.8,'ff7a45'),(-30,-6,'ffd23f'),(9,8.6,'ff7a45'),(-41.5,20,'ffd23f'),(41.4,-21,'ff7a45'),(-32.6,-38,'ff7a45'),(39.6,33,'ffd23f')):
    obj(1.);x,y=P(s,t); box(x,y,.0,1.5,1.05,.7,'a8603c');box(x,y,.7,1.6,1.15,.42,c);box(x,y-.56,.45,.34,.14,.42,'fff3a8')
# ---------- kolizje: brzeg planszy i woda ----------
kolizje()
for x0,y0,z0,x1,y1,z1,c,ty in KL:
    if abs(ty-.2)<.01: zam(x0-.2,y0-.2,x1+.2,y1+.2)
for j in range(N):
    for i in range(N):
        s,t=ST((i+.5)/2-85,(j+.5)/2-85)
        if abs(s)>MW/2/K-1.5 or t<-MH/2/(K*.6)+1.5 or t>MH/2/(K*.6)-6: B[j,i]=2
renderuj(MW,MH,kap=[CX,CY],okno=W1)
print('drzewa',len(DRZ))
