# Sekretne miejsca miasta i lasu: osiem małych plansz za ukrytymi klapami, dziurami i drzwiami. Którą budować, mówi NORA, np. NORA=nkanal bash las/zbuduj.sh mapa_nory nkanal
# Bez NORA skrypt zapisuje układy wszystkich ośmiu do UkladNory.luau. Cyfry w układzie to grupy potworów: 1 lekka, 2 strzelcy, 3 ciężka; jakie to potwory, wynika z krainy, do której miejsce należy (Nory.luau).
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
KRAJE=['nkanal','nzlom','nmuzeum','nlas1','nlas2','nlas3','nlas4','nlas5']
# a = przy wejściu, b = sala, c = skrytka; S wejście, H skrzynia, h schowek, ~ woda, = kładka
RYS=dict(
nkanal='''
..........................
..........................
...................cccccc.
..aaaaa..bbbbbbbb..ccHccc.
..aSaaa..bbbb~~bb..cccccc.
..aaaaa..b1bb~~bbccccchcc.
..aaaaa..bbbb~~bbccccc3cc.
..aaaaaabbbbb~~bb..cccccc.
..aaaaaabbb2b==bb..cccccc.
..aahaa..bbbb==bb.........
..aaaaa..bbbb~~1b.........
.........bhbb~~bb.........
.........bbbb~~bb.........
..........................
..........................''',
nzlom='''
..........................
..........................
..aaaaaa...bbbbbbbbbb.....
..aSaaaa...bbbb1bbbbb.....
..aaaaaa...bhbbbbbb2b.....
..aaaaaaabbbbbbbbbbbb.....
..aaaaaaabbbbb3bbbbbb.....
..aahaaa...bbbbbbbbbb.....
...........bbbbbbb1bb.....
..............bb..........
..............cc..........
...........cccccccc.......
...........cccHcchc.......
...........cccccccc.......
...........cccccccc.......
..........................
..........................''',
nmuzeum='''
..........................
..........................
..aaaaaa..bbbbbbbbbbbbb...
..aSaaaa..bbbbbbbb2bbbb...
..aaaaaa..bb1bbbbbbbbbb...
..aaaaaaaabbbbbbbbbbb3b...
..aaaaaaaabbb..bbb..bbb...
..aaaaaa..bbb..bbb..bbb...
..aahaaa..bbbbbbbbbbbbb...
..........bbhbbb1bbbbbb...
..........bbbbbbbbbbbbb...
................cc........
..............cccccc......
..............ccHchc......
..............cccccc......
..............cccccc......
..........................
..........................''',
nlas1='''
........................
........................
..aaaaaa....bbbbbbbb....
..aSaaaa..bbbbbbbbbbb...
..aaaaaa..bb1bbbbbhbb...
..aaaaaaaabbbbbbbbbbb...
..aaahaaaabbbbb3bbbbb...
..aaaaaa..bb1bbbbb2bb...
...aaaa...bbbbbbbbbbb...
............bbbbbbbb....
...............cc.......
.............cccccc.....
.............ccHchc.....
.............cccccc.....
..............cccc......
........................
........................''',
nlas2='''
..........................
..........................
...aaaaa....bbbbbbbb......
..aaSaaaa..bbbb1bbbbb.....
..aaaaaaa.bbbb~~~~bbbb....
..aahaaaabbbb~~~~~~b2b....
..aaaaaaabb1b~~~~~~bbb....
...aaaaa..bbb~~~~~~bbb....
....aaa...bbbb~~~~bhbb....
...........bbbbbb3bbb.....
............bbbbbbbb......
................cc........
..............cccccc......
.............cccHcccc.....
.............cchccccc.....
..............cccccc......
..........................
..........................''',
nlas3='''
........................
........................
......bbbbbbbbb.........
....bbbbbbbbbbbbb.......
...bbbbb1bbbbbbbbb......
...bbbhbbbbbbb2bbb......
..bbbbbbbbbbbbbbbbb.....
..bbbbbbbbbbbbbbbbbccc..
..bSbbbbbb3bbbbbbbbccc..
..bbbbbbbbbbbbbbbbb.cc..
..bbbbbbbbbbbbbb1bb.cc..
...bbbbbbbbbbbbbbb.cccc.
...bbbbh1bbbbbbbbb.cHcc.
....bbbbbbbbbbbbb..cchc.
......bbbbbbbbb....cccc.
........................
........................''',
nlas4='''
..........................
..........................
...aaaa......bbbbbbb......
..aaSaaa...bbbbb1bbbbb....
..aaaaaa..bbbbbbbbbbbbb...
..aaaaaaabbbb2bb~~~bbhb...
..aahaaaabbbbbb~~~~bbbb...
...aaaa...bbbbb~~~~bbbb...
..........bb1bbb~~bb3bb...
...........bbbbbbbbbbb....
.............bbbbbbb......
...............cc.........
.............cccccc.......
............cccHchcc......
.............cccccc.......
..............cccc........
..........................
..........................''',
nlas5='''
..........................
..........................
..aaaaaa...bbbbbbbbbb.....
..aSaaaa..bbbbbbbbbbbb....
..aaaaaa..bb1bbbbbb2bb....
..aaaaaaaabbbbbbbbbbbb....
..aaaaaaaabbbbbbbbbbbb....
..aahaaa..bbbb3bbbbbhb....
..aaaaaa..bbbbbbb1bbbb....
...........bbbbbbbbbb.....
..............ccc.........
...........cccccccc.......
..........cccccHcccc......
..........cchccccccc......
...........cccccccc.......
..........................
..........................''')
def zrob(n):
    w=[r for r in RYS[n].split('\n') if r]; k=max(len(r.rstrip('.')) for r in w)+2; w=[r[:k].ljust(k,'.') for r in w]   # zostają dokładnie dwie puste kratki z każdej strony
    while w[-1].strip('.') or w[-2].strip('.'): w.append('.'*k)
    u=Uklad(k,len(w)); u.nazwa=n
    for j,r in enumerate(w):
        for i,z in enumerate(r):
            if z=='.': continue
            if z in'abc': u._d(z,i,j)
    for j,r in enumerate(w):               # znaki stoją na polanie sąsiada
        for i,z in enumerate(r):
            if z in'.abc': continue
            l=next(r[i+q] for q in(-1,1,-2,2,-3,3,-4,4) if 0<=i+q<k and r[i+q] in'abc'); u._d(l,i,j); u.z[j][i]=z
    return u
NORA=os.environ.get('NORA') or 'nkanal'
U=zrob(NORA); ZIARNO=7; WIDOK=(U.kol//2,U.wier//2)
if __name__=='__main__':
    t='-- Układy sekretnych miejsc miasta i lasu. Plik robi narzedzia/las/mapa_nory.py, nie poprawiać ręcznie. Cyfry = grupy potworów (Nory.luau), reszta znaków jak w Poziomy.luau.\nreturn {\n'
    for n in KRAJE:
        u=zrob(n); print(n); assert u.sprawdz(baza=True),n
        t+=f'\t{n} = {{\n\t\tbok = 4,\n'+''.join('\t\t"'+''.join(r)+'",\n' for r in u.z)+'\t\tpok = {\n'+''.join('\t\t\t"'+''.join(r)+'",\n' for r in u.p)+'\t\t},\n\t},\n'
    open(KLIENT+'/UkladNory.luau','w',encoding='utf8',newline='\n').write(t+'}\n')
else:
    import __main__ as L
    from swiat import M
    from mathutils import Matrix
    PI=math.pi; los=lambda g,*l:g.los(list(l))
    def kr(g,x,y,z,r,h,c,kind='plain'): g.b(x,y,z,2*r,1.1*r,h,c,kind); g.b(x,y,z,1.1*r,2*r,h,c,kind); g.b(x,y,z,1.62*r,1.62*r,h-.01,c,kind)
    class pochyl:
        def __init__(s,x,y,z,kat=0,kx=0): s.m=Matrix.Translation((x,y,z))@Matrix.Rotation(math.radians(kat),4,'Y')@Matrix.Rotation(math.radians(kx),4,'X')
        def __enter__(s): M.append(M[-1]@s.m)
        def __exit__(s,*a): M.pop()
    # ---------- ściany: z tyłu wysokie, z przodu ścięte, żeby nic nie zasłaniały ----------
    def mury(g,barwa,wierzch,dol=None,pas=None,n=3,h1=1.25,wys=(7.,4.8,2.8,1.2),nier=0.,krawedz=None):
        D,HM,W,H=L.D,L.HM,L.W_,L.H_; X0,Y0=-L.MG-L.SX,-L.MG-L.SY; R=g.R; po=L.podl; ST={}
        for a in range(3,W-3):
            for b in range(3,H-3):
                if po[a,b] or D[a,b]>6: continue
                bl=any(po[a+u,b-v] for u in(0,1,2) for v in(0,1,2) if u or v); hm=HM[a,b]
                ST[a,b]=next((w for w in wys if hm>=w),wys[3]) if bl else wys[3]
        def bloki(kom,n,off):
            gr={}
            for a,b in kom: gr.setdefault(((a+off)//n,(b+off)//n),[]).append((a,b))
            for q in gr.values():
                for b in sorted({b for _,b in q}):
                    r=sorted(a for a,c in q if c==b); s=r[0]
                    for i,a in enumerate(r):
                        if i+1==len(r) or r[i+1]!=a+1:
                            yield s,b,a,b
                            if i+1<len(r): s=r[i+1]
        def cale(kom,n,off):               # pełne prostokąty w jednym kawałku, reszta w paskach
            gr={}
            for a,b in kom: gr.setdefault(((a+off)//n,(b+off)//n),[]).append((a,b))
            for q in gr.values():
                a0,a1,b0,b1=min(a for a,_ in q),max(a for a,_ in q),min(b for _,b in q),max(b for _,b in q)
                if (a1-a0+1)*(b1-b0+1)==len(q): yield a0,b0,a1,b1
                else: yield from bloki(q,99,0)
        def kl(q,z,h,c,o=0.): a0,b0,a1,b1=q; g.b(X0+(a0+a1+1)/2,Y0+(b0+b1+1)/2,z,a1-a0+1+o,b1-b0+1+o,h,c)
        for hh in sorted(set(ST.values())):
            kom=[k for k,v in ST.items() if v==hh]; g.obj(.4)
            if hh==wys[3]:
                for q in cale([k for k in kom if D[k]==1],n,0): kl(q,0,hh-.1*(R()<.4),krawedz or barwa(g,q,0,hh))
                for q in cale([k for k in kom if D[k]>1],4,1): kl(q,0,hh-.1-nier*R(),wierzch)
                continue
            z=0; i=0
            while z<hh-.4:
                h=min(h1,hh-.3-z); h=h if hh-.3-z-h>.4 else hh-.3-z
                for q in cale(kom,n,i*2%3 if n>1 else 0): kl(q,z,h,dol if dol and i==0 else barwa(g,q,z,hh),.24 if dol and i==0 else nier*(R()-.5))
                z+=h; i+=1
                if z>=hh-.35: break
            if pas:
                for q in cale(kom,1,0): kl(q,hh*.62,.4,pas(q),.08)
            for q in cale(kom,4,1): kl(q,hh-.3,.3-nier*.4*R(),wierzch,.26)
        # odcinki ścian widoczne z przodu: (środek x, y, obrót, długość, wysokość, polana)
        wyn=[]
        for kier in(True,False):
            for s in range(3,(H if kier else W)-3):
                o=[]
                for t in range(3,(W if kier else H)-2):
                    k=(t,s) if kier else (s,t); prz=(t,s-1) if kier else (s+1,t); v=ST.get(k,0)
                    if v>4 and po[prz] and (not o or ST[o[-1]]==v): o.append(k); continue
                    if len(o)>2:
                        t0=(X0+o[0][0]) if kier else (Y0+o[0][1]); q=(Y0+o[0][1]) if kier else (X0+o[0][0]+1)
                        x,y=(t0+len(o)/2,q) if kier else (q,t0+len(o)/2); wyn.append((x,y,0 if kier else 90,len(o),ST[o[0]],g.litera(x+(0 if kier else 1.5),y-(1.5 if kier else 0))))
                    o=[k] if v>4 and po[prz] else []
        return wyn
    def wzdluz(o,co):                       # punkty co tyle klocków na odcinku ściany
        x,y,rot,n,h,l=o; m=max(1,int(n//co))
        for i in range(m): t=(i+.5)*n/m-n/2; yield (x+t,y) if rot==0 else (x,y+t)
    # ---------- wspólne rzeczy ----------
    def lampa(g,x,y,rot=0,z=3.4,c='swiatlo',r=4.6):      # kaganek na ścianie
        g.obj(.4)
        with g.at(x,y,0,rot): g.b(0,-.1,z-.3,.5,.2,.9,'latarnia'); g.b(0,-.5,z+.5,.2,.9,.2,'latarnia'); g.b(0,-.8,z-.5,.8,.8,.16,'latarnia'); g.b(0,-.8,z-.34,.6,.6,.7,c,'glow'); g.b(0,-.8,z+.36,.84,.84,.2,'latarnia')
        a=math.radians(rot); g.swiatlo(x+math.sin(a)*2.4,y-math.cos(a)*2.4,r,c)
    def swieca(g,x,y,k=1.,c='krem'): g.obj(); kr(g,x,y,0,.5*k,.2,'zlotoc'); g.b(x,y,.2,.42*k,.42*k,1.*k,c); g.b(x,y,.2+1.*k,.2,.2,.36,'swiatlo','glow'); g.swiatlo(x,y,2.4)
    def beczka(g,x,y,k=1.,c='wieko',o='latarnia'):
        g.obj(); kr(g,x,y,0,.85*k,.5*k,c); kr(g,x,y,.5*k,1.*k,1.2*k,c); kr(g,x,y,1.7*k,.85*k,.5*k,c)
        for z in(.4,1.6): kr(g,x,y,z*k,1.05*k,.2*k,o)
        kr(g,x,y,2.2*k,.7*k,.04,'pien')
    def lezaca(g,x,y,rot=0,k=1.,c='wieko'):              # beczka na boku, z kranikiem
        g.obj()
        with g.at(x,y,0,rot,k):
            for q in(-.7,.7): g.b(q,0,0,.3,1.8,.5,'pien')
            for u,w,d,h,z in((0,2.8,2.2,1.2,.9),(0,2.8,1.3,2.2,.4),(0,2.8,1.8,1.8,.6)): g.b(u,0,z,w,d,h,c)
            for q in(-.9,.9): g.b(q,0,.86,.24,2.3,1.3,'latarnia'); g.b(q,0,.36,.24,1.4,2.3,'latarnia')
            g.b(0,-1.2,.7,.24,.4,.24,'zloto')
    def skrzynka(g,x,y,k=1.,rot=0,c='wieko',c2='skrzynia'):
        g.obj()
        with g.at(x,y,0,rot,k):
            g.b(0,0,0,1.8,1.8,1.7,c2)
            for z in(0,1.4): g.b(0,0,z,1.96,1.96,.34,c)
            for u,v in((-.85,-.85),(.85,-.85),(.85,.85)): g.b(u,v,0,.32,.32,1.7,c)
    def regal(g,x,y,rot=0,w=4.,rz=('czer','nieb','ziel','zloto','krem'),c='wieko',h=4.):       # półki pod ścianą, przód na -y
        g.obj()
        with g.at(x,y,0,rot):
            g.b(0,.1,0,w,.3,h,'pien')
            for q in(-1,1): g.b(q*w/2,-.4,0,.24,1.2,h+.1,c)
            for z in(.3,1.6,2.9): g.b(0,-.4,z,w,1.1,.2,c)
            for z in(.5,1.8,3.1):
                u=-w/2+.5
                while u<w/2-.3:
                    s=los(g,.4,.5,.62); hh=los(g,.5,.7,.9)
                    if g.R()<.86: g.b(u,-.45,z,s,s,hh,los(g,*rz)); g.b(u,-.45,z+hh,s*.6,s*.6,.12,'krem')
                    u+=s+.18
    def gruz(g,x,y,k=1.,c=('skala','skalaj')): g.obj(); g.b(x,y,0,1.3*k,1.1*k,.7*k,c[0]); g.b(x+.7*k,y-.3*k,0,.7*k,.8*k,.45*k,c[1]); g.b(x-.5*k,y+.5*k,0,.8*k,.6*k,.5*k,c[1]); g.b(x,y,.7*k,.6*k,.6*k,.4*k,c[1])
    def kamyk(c): return lambda g,x,y:(g.obj(.3),g.b(x,y,0,.42,.32,.16,g.los(list(c))))
    def moneta(g,x,y): g.obj(.3); g.b(x,y,0,.36,.3,.1,g.los(['zloto','zlotoc']))
    def skarb(g,x,y,k=1.):
        g.obj()
        for u,v,r,h in((0,0,1.4,.35),(-.7,.35,.9,.5),(.6,.45,.95,.75),(.3,.2,.7,1.1)): kr(g,x+u*k,y+v*k,0,r*k,h*k,'zlotoc' if h<.4 else 'zloto')
        for _ in range(7): a=g.R()*6.28; r=(1.1+.7*g.R())*k; g.b(x+math.cos(a)*r,y+math.sin(a)*r,0,.32,.3,.28,g.los(['czer','ziel','niebj','zloto','zloto','zlotoc']))
    def pajeczyna(g,x,y,rot=0,k=1.):                     # w rogu między ścianami
        g.obj(.4)
        with g.at(x,y,0,rot,k):
            for i,(u,z,w) in enumerate(((0,3.2,2.4),(0,2.6,1.7),(0,2.1,1.1),(0,3.8,1.7))): g.b(u,-.05,z,w,.05,.1,'papier')
            for u in(-.8,0,.8): g.b(u,-.05,2.1+abs(u)*.8,.1,.05,2.-abs(u)*.8,'papier')
    def osc(g,x,y,k=1.,rot=0):
        g.obj(.3)
        with g.at(x,y,0,rot,k): g.b(0,0,0,1.9,.16,.12,'papier'); [g.b(-.5+i*.4,0,0,.12,.8-.12*i,.1,'papier') for i in range(4)]; g.b(-1.1,0,0,.6,.5,.2,'papier'); g.b(-1.2,-.1,.2,.12,.12,.04,'tusz'); g.b(1.,0,0,.12,.8,.12,'papier')
    def drabina(g,x,y,swiatlo='swiatlo',a='wieko',h=7.,barwa='kanalj'):   # droga na górę: drabina przy ścianie i słup światła
        g.obj(.4); y+=1.75
        for q in(-.75,.75): g.b(x+q,y,0,.26,.26,h,a)
        for i in range(int(h/.85)): g.b(x,y-.05,.5+i*.85,1.6,.2,.2,a)
        g.typ(.12); kr(g,x,y-1.6,0,1.7,.03,swiatlo); kr(g,x,y-1.6,.03,1.2,.02,'papier'); g.swiatlo(x,y-1.6,5.,swiatlo)
    def drzwi(g,x,y,c='wieko',c2='pien',r='gzyms',h=4.4):   # otwarte drzwi w ścianie, za nimi jasno
        g.obj(.4); y+=1.9
        g.b(x,y,0,3.,.2,h,'swiatlo','glow'); g.b(x,y-.1,.0,2.4,.2,h-.6,'papier','glow')
        for q in(-1.7,1.7): g.b(x+q,y-.15,0,.5,.6,h+.3,r)
        g.b(x,y-.15,h,3.9,.6,.5,r)
        g.obj(.4)
        with g.at(x-1.4,y-.3,0,-62): g.b(1.3,0,0,2.6,.24,h-.2,c); [g.b(1.3,-.14,z,2.4,.08,.24,c2) for z in(.7,2.,3.3)]; g.b(2.3,-.2,1.8,.24,.2,.3,'zloto')
        g.typ(.12); g.b(x,y-1.7,0,2.8,2.6,.03,'swiatlo'); g.swiatlo(x,y-1.6,5.)
    def korzen(g,x,y,rot,dl=5.,k=1.,c=('l5kora','l5koraj')):       # gruby korzeń leżący na ziemi, coraz cieńszy
        g.obj(.4 if k>.8 else .3)
        with g.at(x,y,0,rot):
            n=max(3,int(dl/.8)); v=0
            for i in range(n): w=(1.15-.85*i/n)*k; v+=.28*math.sin(i*1.1+x); g.b(.4+i*.8,v,0,.95,w,w*.75,c[i%2])
    def wiszacy(g,x,y,rot,c=('l5kora','l5koraj'),h=5.4):           # korzeń spływający po ścianie
        g.obj(.4)
        with g.at(x,y,0,rot):
            u=0
            for i in range(int(h/.7)): z=h-.7-i*.7; u+=.22*math.sin(i*1.3+x+y); w=.75-.3*abs(z/h-.5); g.b(u,-.14,z,w,.42,.8,c[i%2])
            g.b(u+.3,-.6,0,.6,1.,.5,c[0])
    def krysztal(g,x,y,k=1.,c=('l4blask','l4trz'),sw='l4blask'):
        g.obj()
        for u,v,w,h in((0,0,.9,2.6),(-.8,.2,.6,1.5),(.75,-.1,.62,1.8),(.2,.7,.55,1.3)): g.b(x+u*k,y+v*k,0,w*k,w*k,h*k,c[0],'glow'); g.b(x+u*k,y+v*k,h*k,w*.6*k,w*.6*k,.4*k,c[1],'glow')
        g.swiatlo(x,y,3.4*k,sw)
    def grzybek(g,x,y,k=1.,c='l4blask',n='l4trz',sw=None):
        g.obj(); kr(g,x,y,0,.42*k,1.6*k,n); kr(g,x,y,1.5*k,1.5*k,.5*k,c,'glow' if sw else 'plain'); kr(g,x,y,2.*k,1.1*k,.4*k,c,'glow' if sw else 'plain'); kr(g,x,y,2.4*k,.55*k,.24*k,n)
        if sw: g.swiatlo(x,y,3.*k,sw)
    def moze(g,f,x,y,r=1.4,*a,**k):          # postaw, jeśli jest miejsce
        if g.wolne(x,y,r): f(g,x,y,*a,**k); g.zajmij(x,y,r); return True
    def brzeg(g,od=2.6): return lambda x,y:g.odScian(x,y,1.) and not g.odScian(x,y,od)
    def tyl(g,x,y): return not g.podloga(x-2.2,y) or not g.podloga(x,y+2.2)   # pod tylną ścianą, gdzie rzecz niczego nie zasłoni
    N=NORA
    los2=lambda x,y,m:((int(x+400)*73856093)^(int(y+400)*19349663))%m
    B={}
    # ================= KANAŁY: piwnica przemytników =================
    if N=='nkanal':
        def ziemia(g,x,y):
            a,b=int((x+200)//2),int((y+200)//2)
            if g.wodaTu(x+1,y) or g.wodaTu(x-1,y): return 'kmurj',.1
            return ('kanalj' if los2(a,b,11)==0 else 'kanal' if (a+b)%2 else 'kanalc'),.0
        B=dict(ziemia=ziemia,spod=lambda g,x,y:'kmurc',woda=['szlam','szlam','szlamj'],wejscie=lambda g,x,y:drabina(g,x,y,a='stal'))
        def rura(g,o):
            x,y,rot,n,h,l=o
            g.obj(.4)
            with g.at(x,y,0,rot):
                g.b(0,-.35,h-1.9,n,.5,.5,'stal'); g.b(0,-.35,h-1.78,n,.62,.16,'stalj')
                for i in range(int(n//4)): g.b(-n/2+2+i*4,-.35,h-2.02,.5,.76,.76,'rdza')
        def drobne(g):
            od=mury(g,lambda g,q,z,hh:'kmurj' if g.R()<.14 else 'kmurc' if g.R()<.2 else 'kmur','kanalc',dol='kmurc')
            for i,o in enumerate(od):
                if o[4]>6: rura(g,o)
                for k,(x,y) in enumerate(wzdluz(o,9)): lampa(g,x,y,o[2],3.1 if o[4]>6 else 2.6)
            for x,y in((13,4.4),):          # wylot ścieku w tylnej ścianie
                X,Y=g.kratka(13.5,3); Y+=2.; g.obj(.4); kr2=[(3.4,1.),(3.,2.4),(2.,3.)]
                for w,h in kr2: g.b(X,Y+.1,-.4,w+.5,.5,h+.5,'kmurj'); g.b(X,Y-.1,-.4,w,.4,h,'tusz')
                for q in(-.9,0,.9): g.b(X+q,Y-.2,-.4,.16,.3,2.8,'latarnia')
                g.b(X,Y-.3,-.45,2.4,1.2,.12,'szlamj')
            p=lambda i,j:g.kratka(i,j)
            for i,j,f in((6.2,3.1,lambda g,x,y:(beczka(g,x-.4,y),beczka(g,x+1.6,y-.2,.9,'kosz'))),(9.3,3.2,lambda g,x,y:skrzynka(g,x,y,1.1,8)),(10.6,3.1,lambda g,x,y:skrzynka(g,x,y,.9,-12)),(11.7,3.1,lambda g,x,y:beczka(g,x,y,1.,'kosz')),(15.6,3.2,lambda g,x,y:lezaca(g,x,y,0)),(19.2,2.4,lambda g,x,y:skarb(g,x,y,.9)),(23.4,2.4,lambda g,x,y:skarb(g,x,y,1.1)),(24,5.8,lambda g,x,y:skarb(g,x,y,.8)),(19.4,7.4,lambda g,x,y:skrzynka(g,x,y,1.,10))):
                x,y=p(i,j); f(g,x,y); g.zajmij(x,y,1.7)
            x,y=p(21,2); regal(g,x,y+1.2,0,4.6,('czer','ziel','niebj','zloto','kosz')); g.zajmij(x,y,2.4)
            x,y=p(5.4,8.6); g.obj(); g.b(x,y,0,2.6,2.,1.1,'wieko'); g.b(x,y,1.1,2.9,2.3,.2,'karton'); g.b(x-.5,y,1.3,1.4,1.,.05,'papier'); g.b(x-.7,y+.1,1.35,.5,.08,.04,'czer'); g.b(x+.9,y-.4,1.3,.4,.4,.6,'krem'); g.b(x+.9,y-.4,1.9,.18,.18,.34,'swiatlo','glow'); g.swiatlo(x,y,3.); g.zajmij(x,y,2.)   # stolik z mapą
            g.rozrzuc(8,lambda g,x,y:g.los([beczka,skrzynka,skrzynka])(g,x,y,g.los([.8,.95])),1.3,3,lambda x,y:tyl(g,x,y)); g.rozrzuc(9,lambda g,x,y:gruz(g,x,y,.7,('kmur','kmurj')),1.,3,brzeg(g))
            g.rozrzuc(5,lambda g,x,y:osc(g,x,y,.9,g.R()*360),1.,4); g.rozrzuc(24,moneta,.4,1.,lambda x,y:g.litera(x,y)=='c'); g.rozrzuc(46,kamyk(('kmurj','kanalj','szlam')),.4,.8)
        B['brzegwody']=lambda g,x,y:(g.obj(.3),g.b(x,y,0,.98,.98,.16,g.los(['kmurj','kmur','szlam']))) if g.R()<.8 else None
    # ================= ZŁOMOWISKO: schron pod wrakiem =================
    if N=='nzlom':
        def ziemia(g,x,y):
            a,b=int((x+200)//4),int((y+200)//4)
            if g.litera(x,y)=='b' and abs(abs(x-g.kratka(15.5,5)[0])-15)<.5: return 'zloto' if int(y+200)%4<2 else 'tusz',.1
            return ('asfaltc' if (a+b)%2 else 'asfalt'),.1 if los2(a,b,5)==0 else 0.
        B=dict(ziemia=ziemia,spod=lambda g,x,y:'latarnia',wejscie=lambda g,x,y:drabina(g,x,y,a='zlotoc'))
        def ekran_(g,x,y,rot):              # ściana z monitorami i pokrętłami
            g.obj()
            with g.at(x,y,0,rot):
                g.b(0,-.5,0,5.,1.1,1.5,'latarnia'); g.b(0,-.7,1.5,5.2,1.4,.2,'stal')
                for i,(u,z,w,h,c) in enumerate(((-1.7,1.8,1.5,1.2,'zielj'),(0,1.8,1.6,1.3,'niebj'),(1.7,1.8,1.4,1.1,'zielj'),(-.9,3.3,1.5,1.1,'swiatlo'),(.8,3.3,1.4,1.1,'zielj'))): g.b(u,-.4,z,w,.7,h,'skala'); g.b(u,-.78,z+.18,w-.36,.1,h-.36,c,'glow')
                for i in range(8): g.b(-2.1+i*.6,-1.,1.7,.24,.24,.14,('czer','zloto','ziel')[i%3])
            a=math.radians(rot); g.swiatlo(x+math.sin(a)*2.6,y-math.cos(a)*2.6,4.4,'zielj')
        def opony(g,x,y,k=1.):
            g.obj()
            for i in range(3): kr(g,x+.12*(i%2),y,i*.62*k,1.1*k,.56*k,'latarnia'); kr(g,x+.12*(i%2),y,i*.62*k+.1,1.14*k,.1,'olej')
            kr(g,x,y,1.8*k,.55*k,.06,'tusz')
        def lozko(g,x,y,rot=0):
            g.obj()
            with g.at(x,y,0,rot):
                for u in(-1.9,1.9):
                    for v in(-.9,.9): g.b(u,v,0,.24,.24,4.4,'stal')
                for z,c in((.6,'ziel'),(3.,'nieb')): g.b(0,0,z,4.,2.,.24,'latarnia'); g.b(0,0,z+.24,3.8,1.9,.4,'krem'); g.b(.5,0,z+.4,2.8,2.,.34,c); g.b(-1.4,0,z+.6,.8,1.4,.3,'papier')
        def drobne(g):
            od=mury(g,lambda g,q,z,hh:('rdza','rdzac','rdza','stal','rdzac')[(q[0]+q[1])%5],'latarnia',dol='olej',pas=lambda q:'zloto' if (q[0]+q[1])//2%2 else 'tusz',n=1,h1=7)
            for o in od:
                for x,y in wzdluz(o,10): lampa(g,x,y,o[2],3.3 if o[4]>6 else 2.4,'swiatlo')
            p=g.kratka
            x,y=p(15.5,2); ekran_(g,x,y+1.4,0); g.zajmij(x,y,3.4)
            x,y=p(6.4,2.4); lozko(g,x,y+.2); g.zajmij(x,y,2.8)
            x,y=p(12.4,2.2); regal(g,x,y+1.,0,4.,('czer','kosz','zloto','stal','krem'),'stal'); g.zajmij(x,y,2.2); x,y=p(18.9,2.2); regal(g,x,y+1.,0,4.4,('lakier','rdza','kosz','krem'),'stal'); g.zajmij(x,y,2.4)
            for i,j,k in((11.3,11.3,1.),(18.2,11.4,1.),(17.6,14.2,.9)): x,y=p(i,j); skarb(g,x,y,k); g.zajmij(x,y,1.7)
            x,y=p(11.4,13.8); g.obj(); [g.b(x+u,y+v,z,1.7,.8,.5,'zloto' if (u+z)%1<.5 else 'zlotoc') for z,l in((0,((-.9,-.5),(.9,-.5),(-.9,.45),(.9,.45))),(.5,((-.9,0),(.9,0))),(1.,((0,0),))) for u,v in l]; g.zajmij(x,y,2.)   # sztabki
            x,y=p(5.6,5.6); g.obj(.3); g.b(x,y,0,5.4,4.,.04,'czerc'); g.b(x,y,.04,4.6,3.2,.02,'zlotoc'); g.b(x,y,.06,4.2,2.8,.02,'czer')
            g.rozrzuc(6,lambda g,x,y:opony(g,x,y,g.los([.9,1.])),1.4,4,lambda x,y:tyl(g,x,y)); g.rozrzuc(5,lambda g,x,y:beczka(g,x,y,1.,g.los(['kosz','rdza','nieb']),'latarnia'),1.3,3,lambda x,y:tyl(g,x,y)); g.rozrzuc(5,lambda g,x,y:skrzynka(g,x,y,1.,g.R()*30-15,'lakier','kosz'),1.4,4,lambda x,y:tyl(g,x,y))
            def czesc(g,x,y): g.obj(.3); g.b(x,y,0,.7,.24,.16,g.los(['stal','rdzaj','stalj'])); g.b(x+.3,y,0,.24,.6,.18,'stal')
            g.rozrzuc(34,czesc,.5,1.4); g.rozrzuc(20,moneta,.4,1.,lambda x,y:g.litera(x,y)=='c'); g.rozrzuc(20,kamyk(('rdzaj','latarnia','skala')),.4,.8)
            def plama(g,x,y): g.typ(.12); kr(g,x,y,0,.9+g.R(),.03,'olej')
            g.rozrzuc(5,plama,1.6,4)
    # ================= MUZEUM: magazyn, którego nie ma na planie =================
    if N=='nmuzeum':
        def ziemia(g,x,y):
            a,b=int((x+200)//2),int((y+200)//2); l=g.litera(x,y)
            if l=='c': return ('fioletc' if (a+b)%2 else 'fiolet'),.0
            k,m=int(x+200),int(y+200); return ('skoraj' if ((k//4+m)%4<2) else 'karton' if (k//4+m)%4==2 else 'kartonj'),.0
        B=dict(ziemia=ziemia,spod=lambda g,x,y:'mrokj',wejscie=lambda g,x,y:drzwi(g,x,y,'fiolet','fioletc'))
        def posag(g,x,y,k=1.,rot=30,c='papier',c2='krem'):       # popiersie kota na postumencie
            g.obj()
            with g.at(x,y,0,rot,k):
                g.b(0,0,0,1.9,1.9,.4,'skala'); g.b(0,0,.4,1.5,1.5,1.3,'skalaj'); g.b(0,0,1.7,1.8,1.8,.25,'skala'); g.b(0,0,1.95,1.,.8,.6,c2); g.b(0,0,2.5,1.5,1.3,1.2,c)
                for q in(-1,1): g.b(q*.5,0,3.7,.4,.36,.5,c); g.b(q*.32,-.68,3.,.22,.08,.26,'tusz')
                g.b(0,-.7,2.75,.3,.1,.16,'roz')
        def plotno(g,x,y,k=1.,rot=0):                            # coś wielkiego pod prześcieradłem
            g.obj()
            with g.at(x,y,0,rot,k):
                g.b(0,0,0,3.4,2.4,.7,'krem'); g.b(0,0,.7,3.,2.,1.2,'papier'); g.b(-.3,0,1.9,2.,1.6,1.1,'papier'); g.b(-.4,0,3.,1.1,1.1,.6,'krem')
                for q in(-1.2,0,1.2): g.b(q,-1.24,0,.4,.1,1.3,'sylw')
        def obraz(g,x,y,rot,nr):
            g.obj(.4)
            with g.at(x,y,0,rot):
                w,h=((3.4,2.5),(2.4,2.9),(2.8,2.2))[nr%3]; z=1.9
                g.b(0,-.1,z,w,.2,h,'zlotoc'); g.b(0,-.16,z+.22,w-.44,.2,h-.44,('niebj','ziel','czerc','fioletj')[nr%4])
                if nr%3==0: g.b(0,-.28,z+.4,1.1,.06,.7,'karton'); g.b(0,-.28,z+1.1,.9,.06,.5,'karton'); [g.b(q*.3,-.28,z+1.6,.2,.06,.24,'karton') for q in(-1,1)]
                elif nr%3==1: g.b(0,-.28,z+1.1,1.1,.06,.5,'papier'); g.b(.65,-.28,z+.95,.3,.06,.8,'papier'); g.b(-.35,-.32,z+1.35,.12,.06,.12,'tusz')
                else: g.b(0,-.28,z+.5,1.8,.06,.4,'ziel'); g.b(.5,-.28,z+1.2,.5,.06,.5,'zloto')
        def drobne(g):
            od=mury(g,lambda g,q,z,hh:'skora' if z<1.3 else 'fioletc' if g.litera(L.SX*-1-L.MG+q[2]+2,-L.SY-L.MG+q[1]-1)=='c' else 'tynkc' if g.R()<.12 else 'tynk','gzyms',dol='pien',pas=lambda q:'zlotoc',n=4,h1=1.5); nr=0
            for o in od:
                pk=list(wzdluz(o,5.4))
                for i,(x,y) in enumerate(pk):
                    if o[4]>6 and i%2==0 and o[3]>4: obraz(g,x,y,o[2],nr); nr+=1
                    elif i%2 or o[3]<=4: lampa(g,x,y,o[2],2.7 if o[4]<6 else 3.4)
            p=g.kratka
            for i,j,k,r in((11,2.4,1.,20),(13.6,2.4,1.,10),(22,2.6,1.,40),(10.4,8.6,.9,60),(14.6,12.3,.9,20),(19,12.3,.9,30)): x,y=p(i,j); posag(g,x,y,k,r,*g.los([('papier','krem'),('stalj','stal'),('zloto','zlotoc')])); g.zajmij(x,y,1.7)
            for i,j,r in((16.3,2.5,0),(19.6,2.5,6),(21.4,9.3,90)): x,y=p(i,j); plotno(g,x,y,1.,r); g.zajmij(x,y,2.4)
            for i,j in((13.5,6.6),(18.6,6.6)):                  # wysokie regały między przejściami: tylko z tyłu wysokie
                pass
            for i,j,k in((14.4,15,1.),(18.8,15,1.)): x,y=p(i,j); skarb(g,x,y,k); g.zajmij(x,y,1.6)
            x,y=p(6.4,2.2); regal(g,x,y+1.,0,4.,('ceglaj','niebj','papier','zloto','czarnyb')); g.zajmij(x,y,2.2)
            x,y=p(6.6,6.6); g.obj(); g.b(x,y,0,2.8,1.8,1.3,'wieko'); g.b(x,y,1.3,3.,2.,.2,'skora'); g.b(x-.4,y,1.5,1.2,.9,.05,'papier'); g.b(x+.9,y+.3,1.5,.5,.5,.2,'zlotoc'); g.b(x+.9,y+.3,1.7,.2,.2,.7,'zlotoc'); g.b(x+.9,y+.3,2.3,.9,.6,.4,'ziel','glow'); g.swiatlo(x,y,3.4); g.zajmij(x,y,2.2)
            g.rozrzuc(12,lambda g,x,y:skrzynka(g,x,y,g.los([1.,1.2,1.3]),g.R()*20-10,'karton','kartonc'),1.6,3,lambda x,y:tyl(g,x,y)); g.rozrzuc(6,lambda g,x,y:gruz(g,x,y,.6,('papier','krem')),1.,3,brzeg(g))
            def slomka(g,x,y): g.obj(.3); [g.b(x+g.R()-.5,y+g.R()-.5,0,.6,.1,.06,'piasek') for _ in range(4)]
            g.rozrzuc(26,slomka,.6,1.2); g.rozrzuc(20,moneta,.4,1.,lambda x,y:g.litera(x,y)=='c')
    # ================= LAS 1: piwniczka pod polem =================
    if N=='nlas1':
        def ziemia(g,x,y):
            if g.litera(x,y)!='c' and (g.odSzlaku(x,y)<1 or los2((x+200)//3,(y+200)//3,9)==0): return 'l1siano',.1
            return ('obglina' if g.szum(x,y)>-.1 else 'obglinac'),.0
        B=dict(ziemia=ziemia,spod=lambda g,x,y:'pien',wejscie=lambda g,x,y:drabina(g,x,y))
        def dynia(g,x,y,k=1.,c='l1kuku'): g.obj(); kr(g,x,y,0,.8*k,.3*k,'l1kukuc'); kr(g,x,y,.2*k,1.05*k,.8*k,c); kr(g,x,y,1.*k,.75*k,.24*k,'l1kukuc'); g.b(x,y,1.2*k,.3*k,.3*k,.5*k,'pien')
        def ser(g,x,y,k=1.): g.obj(); kr(g,x,y,0,1.2*k,.9*k,'zloto'); kr(g,x,y,.9*k,1.1*k,.06,'l1zboze'); [g.b(x+u*k,y+v*k,.96*k,.3*k,.3*k,.03,'zlotoc') for u,v in((-.4,.2),(.3,-.4),(.5,.4))]
        def worek(g,x,y,k=1.,c='l1jutowy'): g.obj(); kr(g,x,y,0,1.*k,1.2*k,c); kr(g,x,y,1.2*k,.8*k,.4*k,c); kr(g,x,y,1.6*k,.4*k,.3*k,'l1jutac'); kr(g,x,y,1.9*k,.6*k,.2*k,c)
        def drobne(g):
            def barwa(g,q,z,hh): return g.los(['skala','skalaj','skala']) if z<1.4 else 'wieko' if (q[0]+q[1])%9<2 else 'skrzynia' if g.R()<.7 else 'pien'
            od=mury(g,barwa,'l1jutac',dol='skala',n=2,h1=1.35)
            for o in od:
                for i,(x,y) in enumerate(wzdluz(o,7)):
                    lampa(g,x,y,o[2],3. if o[4]>6 else 2.4)
                    a=math.radians(o[2]);
                    for q in(-2.6,2.4):
                        if o[4]>6 and o[3]>8:       # warkocze czosnku i pęki ziół
                            X,Y=x+q*math.cos(a),y+q*math.sin(a); g.obj(.4)
                            with g.at(X,Y,0,o[2]): [g.b(.1*(k%2),-.3,4.4-k*.5,.5,.44,.42,('papier','krem')[k%2] if q<0 else ('drzewo1','drzewo2')[k%2]) for k in range(4)]; g.b(0,-.2,4.8,.12,.2,.7,'wieko')
            p=g.kratka
            for i,j,r in((13,2.4,0),(15.4,2.4,0),(17.8,2.4,0)): x,y=p(i,j); lezaca(g,x,y,r,1.1,g.los(['wieko','skrzynia'])); g.zajmij(x,y,2.2)
            x,y=p(6,2.3); regal(g,x,y+1.,0,4.4,('czer','l1kuku','zloto','roz','drzewo1')); g.zajmij(x,y,2.4)
            x,y=p(10.3,3.4); regal(g,x-.9,y,90,3.6,('czer','l1kuku','zloto','roz','drzewo1')); g.zajmij(x,y,2.)
            for i,j,k in((13.4,11.4,1.),(17.6,11.4,.9),(17.4,13.4,.9)): x,y=p(i,j); skarb(g,x,y,k); g.zajmij(x,y,1.6)
            for f,n in((dynia,7),(ser,5),(worek,7)): g.rozrzuc(n,lambda g,x,y:f(g,x,y,g.los([.8,1.])),1.3,2.6,lambda x,y:tyl(g,x,y) or not g.odScian(x,y,3))
            g.rozrzuc(5,lambda g,x,y:skrzynka(g,x,y,.9,g.R()*30),1.4,3,lambda x,y:tyl(g,x,y)); g.rozrzuc(40,kamyk(('obglinac','skalaj','l1siano')),.4,.8); g.rozrzuc(18,moneta,.4,1.,lambda x,y:g.litera(x,y)=='c')
            def marchew(g,x,y): g.obj(.3); g.b(x,y,0,.8,.26,.24,'czerj'); g.b(x-.5,y,0,.4,.4,.2,'drzewo2')
            g.rozrzuc(12,marchew,.6,2)
    # ================= LAS 2: zatopiona grota =================
    if N=='nlas2':
        def ziemia(g,x,y): return ('l2trawa' if g.szum(x,y)>.32 else 'l2bloto' if g.szum(x+7,y)>-.2 else 'l2blotoc'),.0
        B=dict(ziemia=ziemia,spod=lambda g,x,y:'l2skor',woda=['l2woda','l2woda','l2wodaj'],wejscie=lambda g,x,y:drabina(g,x,y,'l2wodaj','l2kora'))
        def lodka(g,x,y,rot=0):
            g.obj()
            with g.at(x,y,0,rot):
                g.b(0,0,0,4.6,1.7,.3,'pien')
                for q in(-1,1): g.b(0,q*.95,.1,4.4,.24,1.,'wieko'); g.b(0,q*1.,1.05,4.6,.34,.16,'skrzynia')
                for q in(-1,1): g.b(q*2.4,0,.1,.5,1.5,1.2,'wieko'); g.b(q*2.8,0,.4,.4,.8,1.1,'skrzynia')
                g.b(-.6,0,.9,.7,1.8,.16,'skrzynia'); g.b(1.1,0,.3,1.2,1.,.5,'zloto'); g.b(.8,.2,.8,.6,.5,.3,'zlotoc')
        def stalagmit(g,x,y,k=1.): g.obj(); [kr(g,x,y,i*.8*k,(1.1-.25*i)*k,.82*k,('l2skor','l2kora','l2skorj','l2kora')[i]) for i in range(4)]
        def drobne(g):
            od=mury(g,lambda g,q,z,hh:'l2skorj' if g.R()<.16 else 'l2kora' if g.R()<.35 else 'l2skor','l2liscc',dol='l2kora',n=2,h1=1.1,nier=.3)
            for o in od:
                for i,(x,y) in enumerate(wzdluz(o,3.4)):
                    if i%3==1: lampa(g,x,y,o[2],2.8,'l2sluz',4.4)
                    else: wiszacy(g,x,y,o[2],('l2lisc','l2skorj') if i%2 else ('l2kora','l2skor'),o[4]*.8)
            p=g.kratka; x,y=p(11.4,3.4); lodka(g,x,y,28); g.zajmij(x,y,2.8)
            for i,j,k in((14,12.6,.9),(19.4,12.5,1.),(13.6,14.4,.9),(18.6,14.6,.8)): x,y=p(i,j); skarb(g,x,y,k); g.zajmij(x,y,1.6)
            g.rozrzuc(12,lambda g,x,y:stalagmit(g,x,y,g.los([.6,.8,.95])),1.2,3,lambda x,y:tyl(g,x,y) or not g.odScian(x,y,2.4)); g.rozrzuc(10,lambda g,x,y:grzybek(g,x,y,g.los([.6,.8]),'l2sluz','krem','l2sluz'),1.,4,brzeg(g,3.4))
            for x,y in[(a,b) for a in range(-60,60,2) for b in range(-50,50,2) if g.podloga(a,b) and g.wodaTu(a,b)]:
                if g.R()<.12: g.lilia(x,y,'l2skorj',g.los([None,'roz','papier']))
            g.rozrzuc(12,lambda g,x,y:g.trzcina(x,y,.9),.7,1.6,lambda x,y:any(g.wodaTu(x+u,y+v) for u,v in((3,0),(-3,0),(0,3),(0,-3)))); g.rozrzuc(16,lambda g,x,y:g.paproc(x,y,.9,'l2skorj'),.8,2,brzeg(g)); g.rozrzuc(4,lambda g,x,y:osc(g,x,y,1.,g.R()*360),1.,4); g.rozrzuc(36,kamyk(('l2skorj','l2kora','l2trawac')),.4,.8); g.rozrzuc(16,moneta,.4,1.,lambda x,y:g.litera(x,y)=='c')
    # ================= LAS 3: wnętrze wielkiego drzewa =================
    if N=='nlas3':
        CX,CY=(10-U.kol/2)*4+2,(U.wier/2-8)*4-2
        def ziemia(g,x,y):
            if g.litera(x,y)=='c': return ('l3iglyc' if int(x+200)%4<2 else 'l3igly'),.0
            r=math.hypot(x-CX,y-CY)+.7*g.szum(x,y); return ('l3kora' if r%5<.7 else 'l3igly' if r%5<3 else 'l3iglyc'),.0
        B=dict(ziemia=ziemia,spod=lambda g,x,y:'l3kora',wejscie=lambda g,x,y:None)
        def wejsc(g):                       # drzwi są w lewej ścianie pnia
            x,y=g.miejsca('S')[0]; g.obj(.4)
            with g.at(x-1.9,y,0,90):
                g.b(0,-.1,0,3.,.3,4.4,'swiatlo','glow'); g.b(0,-.2,0,2.4,.3,3.8,'papier','glow')
                for q in(-1.7,1.7): g.b(q,-.25,0,.5,.6,4.6,'l3dab')
                g.b(0,-.25,4.3,3.9,.6,.5,'l3dab')
            g.typ(.12); g.b(x,y,0,2.6,2.8,.03,'swiatlo'); g.swiatlo(x,y,5.)
        def dziupla(g,x,y,rot,z,c='l3lampa'):  # świecące okienko, w środku ktoś mieszka
            g.obj(.4)
            with g.at(x,y,0,rot): g.b(0,-.08,z,1.9,.2,1.5,'l3kora'); g.b(0,-.08,z-.2,1.3,.2,1.9,'l3kora'); g.b(0,-.16,z+.1,1.3,.2,1.1,c,'glow'); g.b(-.3,-.24,z+.4,.24,.1,.3,'tusz'); g.b(.3,-.24,z+.4,.24,.1,.3,'tusz'); g.b(0,-.4,z-.5,2.2,.7,.22,'wieko')
            a=math.radians(rot); g.swiatlo(x+math.sin(a)*2.4,y-math.cos(a)*2.4,3.6,c)
        def huba(g,x,y,rot,z,k=1.):
            g.obj(.4)
            with g.at(x,y,0,rot): g.b(0,-.5*k,z,2.2*k,1.1*k,.3,'l3iglyc'); g.b(0,-.4*k,z+.3,1.7*k,.8*k,.24,'krem')
        def drobne(g):
            od=mury(g,lambda g,q,z,hh:('l3kora','pien','l3kora','wieko','pien','skrzynia')[(q[0]*3+q[1]*5)%6],'l3swj',dol='l3kora',n=1,h1=9,wys=(8.6,5.4,2.8,1.1),nier=.3); nr=0; wejsc(g)
            for o in od:
                for i,(x,y) in enumerate(wzdluz(o,3.2)):
                    nr+=1
                    if (x-g.miejsca('S')[0][0])**2+(y-g.miejsca('S')[0][1])**2<30: continue
                    if nr%4==1: dziupla(g,x,y,o[2],3.2 if o[4]>6 else 2.2)
                    elif nr%4==3: lampa(g,x,y,o[2],3. if o[4]>6 else 2.4,'l3lampa')
                    else: huba(g,x,y,o[2],1.6+(nr*7%5)*.7,.9)
            p=g.kratka
            # kręte schody z desek pod tylną ścianą i kocie legowisko
            for i in range(7): x,y=p(6.6+i*.72,2.6-.0*i); 
            x,y=p(10.4,2.6); g.obj(); [g.b(x-5+i*1.5,y+.6,0,1.5,2.2,.5+i*.62,('wieko','skrzynia')[i%2]) for i in range(7)]; [g.b(x-5+i*1.5,y-.5,.5+i*.62,.2,.2,1.4,'pien') for i in range(7)]; g.zajmij(x,y,5.4)
            x,y=p(10,8.4); g.typ(.12); kr(g,x,y,0,5.4,.04,'czerc'); kr(g,x,y,.04,4.8,.02,'l3lampa'); kr(g,x,y,.06,4.5,.02,'czer'); kr(g,x,y,.08,1.6,.02,'l3lampa')
            for i,j,k in((20.4,7.3,.9),(19.4,13.8,.9),(22.2,11.4,.9)): x,y=p(i,j); skarb(g,x,y,k); g.zajmij(x,y,1.6)
            x,y=p(15.4,3.7); regal(g,x,y+1.4,0,3.6,('czer','ziel','nieb','zloto','fiolet')); g.zajmij(x,y,2.)
            def zoledz(g,x,y,k=1.): g.obj(); kr(g,x,y,0,.7*k,.9*k,'karton'); kr(g,x,y,.9*k,.85*k,.4*k,'pien'); g.b(x,y,1.3*k,.2,.2,.3,'pien')
            g.rozrzuc(14,lambda g,x,y:zoledz(g,x,y,g.los([.8,1.,1.2])),1.,2.4,brzeg(g,3.4)); g.rozrzuc(8,lambda g,x,y:grzybek(g,x,y,g.los([.6,.8]),'czerj','krem'),1.,3,brzeg(g,3.4)); g.rozrzuc(5,lambda g,x,y:swieca(g,x,y,g.los([.8,1.1])),.9,4,brzeg(g,3.4)); g.rozrzuc(5,lambda g,x,y:skrzynka(g,x,y,.9,g.R()*30),1.4,3,lambda x,y:tyl(g,x,y))
            def lisc(g,x,y): g.obj(.3); g.b(x,y,0,.6,.4,.08,g.los(['l3dabj','l3trawc','l3swj']))
            g.rozrzuc(60,lisc,.4,.8); g.rozrzuc(16,moneta,.4,1.,lambda x,y:g.litera(x,y)=='c')
    # ================= LAS 4: świecąca grota grzybów =================
    if N=='nlas4':
        def ziemia(g,x,y): return ('l4tur' if g.szum(x+3,y)>.5 else 'l4turc' if g.szum(x+3,y)>.3 else 'l4zie' if g.szum(x,y+9)>-.1 else 'l4ziec'),.0
        B=dict(ziemia=ziemia,spod=lambda g,x,y:'l4las',woda=['l4turc','l4tur','l4blask'],wejscie=lambda g,x,y:drabina(g,x,y,'l4blask','l4sci'))
        def drobne(g):
            od=mury(g,lambda g,q,z,hh:'l4sci' if g.R()<.16 else 'l4kap' if g.R()<.3 else 'l4las','l4zie',dol='l4kap',n=2,h1=1.1,nier=.34); nr=0
            for o in od:
                for i,(x,y) in enumerate(wzdluz(o,3)):
                    nr+=1; a=math.radians(o[2]); X,Y=x+math.sin(a)*1.1,y-math.cos(a)*1.1
                    if nr%3==1: krysztal(g,X,Y,g.los([.8,1.]),('l4blaskf','l4trz') if nr%2 else ('l4blask','l4trz'),'l4blaskf' if nr%2 else 'l4blask'); g.zajmij(X,Y,1.4)
                    elif nr%3==2:             # półki z hub, które świecą
                        g.obj(.4)
                        with g.at(x,y,0,o[2]): [g.b(u,-.5,z,w,1.,.28,'l4blask','glow') for u,z,w in((-.5,1.6,1.4),(.4,2.7,1.8),(-.2,3.7,1.1))]
                        g.swiatlo(X,Y,3.2,'l4blask')
                    else: wiszacy(g,x,y,o[2],('l4kap','l4sci'),o[4]*.8)
            p=g.kratka
            for i,j,k,c,s in((12.2,3.6,1.7,'l4mag','l4blaskf'),(20.8,4.4,1.5,'l4blask','l4blask'),(11.4,8.6,1.3,'l4kap',None),(3,6.6,1.3,'l4mag','l4blaskf'),(22,7,1.4,'l4mag',None)): x,y=p(i,j); moze(g,grzybek,x,y,1.8,k,c,'l4trz',s)
            for i,j,k in((13,14,.9),(18.2,12.6,.9),(16.6,14.6,.8)): x,y=p(i,j); skarb(g,x,y,k); g.zajmij(x,y,1.6)
            g.rozrzuc(20,lambda g,x,y:grzybek(g,x,y,g.los([.5,.7,.9]),g.los(['l4blask','l4mag','l4kap','l4blaskf']),'l4trz'),1.,2.6,brzeg(g,3.4)); g.rozrzuc(7,lambda g,x,y:krysztal(g,x,y,.6,('l4blask','l4trz')),1.,4,brzeg(g,3.)); g.rozrzuc(5,lambda g,x,y:gruz(g,x,y,.8,('l4kap','l4sci')),1.1,3,brzeg(g))
            def zarodnik(g,x,y): g.obj(.3); g.b(x,y,0,.2,.2,.2,g.los(['l4blask','l4blaskf']),'glow')
            g.rozrzuc(50,zarodnik,.3,1.); g.rozrzuc(30,kamyk(('l4sci','l4turc','l4kap')),.4,.8); g.rozrzuc(14,moneta,.4,1.,lambda x,y:g.litera(x,y)=='c')
    # ================= LAS 5: komnata korzeni =================
    if N=='nlas5':
        def ziemia(g,x,y):
            if g.litera(x,y)=='c': a,b=int((x+200)//2),int((y+200)//2); return ('l5kam' if (a+b)%2 else 'l5ziemc'),.0
            return ('l5sciol' if g.szum(x,y)>.45 else 'l5sciolc' if g.szum(x,y)>.3 else 'l5ziem' if g.szum(x+9,y)>-.1 else 'l5ziemc'),.0
        B=dict(ziemia=ziemia,spod=lambda g,x,y:'l5kora',wejscie=lambda g,x,y:drzwi(g,x,y,'l5koraj','l5kora','l5kam'))
        def tron(g,x,y):                    # opuszczony tron z korzeni, w koronie z liści
            g.obj(); g.b(x,y,0,3.6,2.6,.6,'l5kam'); g.b(x,y+.2,.6,2.2,1.8,1.,'l5koraj'); g.b(x,y+.9,.6,2.6,.6,4.4,'l5kora')
            for q in(-1,1): g.b(x+q*1.2,y,.6,.5,2.,1.7,'l5kora'); g.b(x+q*1.1,y+.9,5.,.5,.5,1.4,'l5koraj'); g.b(x+q*1.6,y+.9,5.8,.9,.4,.4,'l5koraj'); g.b(x+q*2.,y+.9,6.1,.3,.3,.9,'l5zlo')
            g.b(x,y+.55,3.4,1.2,.2,1.2,'l5lis'); g.b(x,y+.5,3.7,.7,.2,.7,'l5zlo'); g.b(x,y-.1,1.6,1.9,1.5,.24,'l5lis')
        def drobne(g):
            od=mury(g,lambda g,q,z,hh:'l5kam' if g.R()<.5 else 'l5koraj' if g.R()<.4 else 'l5kora','l5koraj',dol='l5kora',n=2,h1=1.2,nier=.24); nr=0
            for o in od:
                for i,(x,y) in enumerate(wzdluz(o,2.8)):
                    nr+=1
                    if (x-g.miejsca('S')[0][0])**2+(y-g.miejsca('S')[0][1])**2<16: continue
                    if nr%4==2: lampa(g,x,y,o[2],3. if o[4]>6 else 2.4,'l5zlo')
                    else: wiszacy(g,x,y,o[2],('l5kora','l5koraj'),o[4]*.85)
            p=g.kratka
            x,y=p(15.5,10.9); x,y=p(15,11.2); x,y=p(12.4,11.3); tron(g,x,y+.4); g.zajmij(x,y,2.8)
            for i,j,k in((17.4,11.4,1.),(18.6,13.4,.9),(11,13.6,.9)): x,y=p(i,j); skarb(g,x,y,k); g.zajmij(x,y,1.6)
            for i,j,r,d in((10.4,3.4,-20,6),(21,3.2,200,5),(20.8,8.2,160,6),(3.,8,20,4),(14.4,2.6,-70,4)): x,y=p(i,j); korzen(g,x,y,r,d); g.zajmij(x,y,1.6)
            g.rozrzuc(6,lambda g,x,y:swieca(g,x,y,g.los([.8,1.1])),.9,4,brzeg(g,3.4)); g.rozrzuc(8,lambda g,x,y:grzybek(g,x,y,g.los([.6,.8]),'l5lisj','krem'),1.,3,brzeg(g,3.4)); g.rozrzuc(7,lambda g,x,y:gruz(g,x,y,.8,('l5kam','l5sciez')),1.1,3,brzeg(g))
            def lisc(g,x,y): g.obj(.3); g.b(x,y,0,.6,.42,.08,g.los(['l5lis','l5lisj','l5zlo']))
            g.rozrzuc(90,lisc,.4,.7); g.rozrzuc(12,lambda g,x,y:g.kwiat(x,y,'l5kwiat'),.4,1.4); g.rozrzuc(16,moneta,.4,1.,lambda x,y:g.litera(x,y)=='c')
    nic=lambda g,x,y,h:None
    BIOM=dict(B,drobne=drobne,drzewa=[(1,nic)],niskie=[(1,nic)],fuga=dict(nkanal='kmurc',nzlom='asfaltc',nmuzeum='skoraj',nlas1='obglinac',nlas2='l2blotoc',nlas3='l3iglyc',nlas4='l4ziec',nlas5='l5ziemc')[N],kreska=dict(nkanal='kanalc',nzlom='asfaltc',nmuzeum='karton',nlas1='obglinac',nlas2='l2trawac',nlas3='l3iglyc',nlas4='l4turc',nlas5='l5sciolc')[N])
    BIOM.setdefault('brzegwody',lambda g,x,y:(g.obj(.3),g.b(x,y,0,.96,.96,.18+.14*(g.R()>.6),g.los(['l2skorj','l2kora'] if N=='nlas2' else ['l4sci','l4kap','l4turc']))) if g.R()<.7 else None)
