# Rozkład drzewka: python -B drzewko_uklad.py [ziarno]. Układa grupy i drogi nieregularnie, jak w Path of Exile, i zapisuje klient/DrzewoUklad.luau.
# Bez ziarna próbuje wielu i bierze najlepsze. Po zmianie rozkładu podnieść D.WER w Drzewo.luau: gracze dostaną wszystkie punkty z powrotem.
# Miary: promień małego heksu = 1; x w prawo, y w dół; środek mapy (0, 0). Grupa to ścieżka w swoim polu, najlepszy heks na jej końcu, a drogi biegną granicami pól (diagram Woronoja), więc nic się nie przecina.
import math,os,random,sys,heapq,itertools
TU=os.path.dirname(os.path.abspath(__file__)); CEL=os.path.join(os.path.dirname(TU),'zrodla','klient','DrzewoUklad.luau')
# miejsca grup klasy: odległość od środka i kąt od osi krainy. Przy starcie słabsze i różne, dalej mocniejsze, na brzegu najlepsze i mistrzostwa broni (M1-M3)
KW={'E1':(17,-36),'E2':(18,-10),'G1':(17,16),'G2':(23,38),
    'L':(30,-38),'OL':(31,-14),'OR':(29,10),'R':(33,30),'N1':(43,-40),'XL':(43,-19),'N2':(42,3),'XR':(44,24),
    'M1':(57,-44),'T':(58,-27),'M2':(60,-10),'XT':(57,7),'M3':(59,23),'K':(58,40)}
PO={'B':(28,60),'D':(43,62),'M':(59,54),'F':(60,68)}
MA={'l1':(26,-56),'p1':(25,-1),'l2':(50,-52),'p2':(36,46)}
MP={'m1':(20,58),'m3':(36,56)}   # strona klasy i; m2 i m4 leżą po stronie następnej klasy
MP2={'m2':(35,-48),'m4':(50,-51)}
ILE={'wew':4,'sred':5,'zewn':6,'mist':7,'mala':3}   # ile heksów ma ścieżka razem z dużym na końcu
OB={'wew':5.4,'sred':6.1,'zewn':6.9,'mist':7.4,'mala':4.5} # promień pola, w którym mieści się ścieżka
RO={'wew':1.7,'sred':1.7,'zewn':1.95,'mist':1.95,'mala':1.5} # promień dużego heksu
def msc(p,k):
    a=math.radians(p[1]+120*k-90); return p[0]*math.cos(a),p[0]*math.sin(a)
def ciala():
    w=[('S',0,0,9.4,'start')]
    def d(n,m,k,ty): w.append((n,)+msc(m,k)+(OB[ty],ty))
    for i in range(3):
        p=f'{i+1}:'
        for n,m in KW.items(): d(p+n+'_',m,i,'mist' if n[0]=='M' else 'zewn' if n in('T','XT','K') else 'wew' if n in('E1','E2','G1','G2') else 'sred')
        for n,m in MA.items(): d(p+n,m,i,'mala')
        for n,m in PO.items(): d(p+n+'_',m,i,{'B':'sred','M':'mist'}.get(n,'zewn'))
        for n,m in MP.items(): d(p+n,m,i,'mala')
        for n,m in MP2.items(): d(p+n,m,i+1,'mala')
    return w
def krawedz(W,x,y):   # odległość od brzegu wypukłego pola; ujemna poza polem
    m=1e9
    for i in range(len(W)):
        (a,b),(c,d)=W[i-1],W[i]; l=math.hypot(c-a,d-b)
        if l>.01: m=min(m,((c-a)*(y-b)-(d-b)*(x-a))/l)
    return m
def sciezka(R,ty,x,y,wx,wy,W,prze):
    # W = wielokąt pola, prze = heksy i kreski dróg dookoła (x, y, promień)
    # ścieżka grupy: wchodzi od heksu drogi (wx, wy), skręca łukiem, esem albo zygzakiem i kończy się dużym heksem, raczej daleko od środka mapy
    n=ILE[ty]; duz=RO[ty]; maly=1.05 if ty=='mala' else .9; naj=None; ile=0; ka=math.atan2(y-wy,x-wx)
    for pr in range(500):
        th=ka+R.gauss(0,.5); od0=R.uniform(2.4,3.6); q=[(wx+od0*math.cos(th),wy+od0*math.sin(th))]
        k=R.gauss(0,.42); k2=R.choice((k,-k,-k*.6,0,R.gauss(0,.4))); zg=R.choice((0,0,0,.35)); prz=R.randint(1,max(1,n-2))
        for i in range(1,n):
            th+=(k if i<=prz else k2)+zg*(-1)**i; l=(R.uniform(2.35,2.75) if ty!='mala' else 2.75) if i<n-1 else maly+duz+R.uniform(.55,.9)
            q.append((q[-1][0]+l*math.cos(th),q[-1][1]+l*math.sin(th)))
        r=[maly]*(n-1)+[duz]
        if any(krawedz(W,a,b)<c+(.1 if i==0 else .45) for i,((a,b),c) in enumerate(zip(q,r))): continue
        if any((a-e)**2+(b-f)**2<(c+g)**2 for (a,b),c in zip(q,r) for e,f,g in prze): continue
        if any(math.hypot(q[i][0]-q[j][0],q[i][1]-q[j][1])<r[i]+r[j]+(1.1 if j==n-1 else .8) for i in range(n) for j in range(i+2,n)): continue
        w=math.hypot(*q[-1])+.7*math.hypot(q[-1][0]-q[0][0],q[-1][1]-q[0][1])+R.uniform(0,3.5)
        if naj is None or w>naj[0]: naj=(w,q)
        ile+=1
        if ile>25: break
    return naj and naj[1]
def tnij(w,ax,ay,b,kto):   # część wielokąta, gdzie ax*x+ay*y<=b; krawędzie pamiętają sąsiada
    o=[]
    for i,(p,s) in enumerate(w):
        q=w[(i+1)%len(w)][0]; dp,dq=ax*p[0]+ay*p[1]-b,ax*q[0]+ay*q[1]-b
        if dp<=0: o.append((p,s))
        if (dp<0<dq) or (dq<0<dp):
            t=dp/(dp-dq); r=(p[0]+(q[0]-p[0])*t,p[1]+(q[1]-p[1])*t); o.append((r,kto if dp<0 else s))
    return o
od=lambda a,b: math.hypot(a[0]-b[0],a[1]-b[1])
def zbuduj(z):
    R=random.Random(z); w=ciala(); n=len(w)
    cel=[[x*1.04,y*1.04] for _,x,y,_,_ in w]; r=[q[3] for q in w]
    luz=[0]+[R.choice((0,0,0,.4,1.2,2.6)) for _ in range(n-1)]
    for i in range(1,n):
        s=2.4; cel[i][0]+=R.gauss(0,s); cel[i][1]+=R.gauss(0,s)
    P=[list(q) for q in cel]; P[0]=[0,0]
    for it in range(260):
        for i in range(n):
            for j in range(i+1,n):
                dx,dy=P[j][0]-P[i][0],P[j][1]-P[i][1]; d=math.hypot(dx,dy) or .01; m=r[i]+r[j]+luz[i]+luz[j]
                if d<m:
                    u=(m-d)/d*.5
                    if i==0: P[j][0]+=dx*u*2; P[j][1]+=dy*u*2
                    else: P[i][0]-=dx*u; P[i][1]-=dy*u; P[j][0]+=dx*u; P[j][1]+=dy*u
        if it<200:
            for i in range(1,n): P[i][0]+=(cel[i][0]-P[i][0])*.03; P[i][1]+=(cel[i][1]-P[i][1])*.03
    zas=max(math.hypot(*P[i])+r[i] for i in range(n))
    # punkty na obrzeżu: dzięki nim zewnętrzne pola też są zamknięte, a brzeg jest postrzępiony
    duch=[]
    for a in range(0,360,9):
        a=math.radians(a+R.uniform(-3,3)); q=max(math.hypot(*P[i])+r[i] for i in range(n) if abs((math.atan2(P[i][1],P[i][0])-a+math.pi)%(2*math.pi)-math.pi)<.22 or i==0)+R.uniform(4.5,6.5)
        duch.append((q*math.cos(a),q*math.sin(a)))
    X=[tuple(p) for p in P]+duch; r2=r+[4.2]*len(duch)
    W=[];naz={}   # wierzchołki pól
    def wierz(p):
        for i,q in enumerate(W):
            if abs(q[0]-p[0])<1e-4 and abs(q[1]-p[1])<1e-4: return i
        W.append(p); return len(W)-1
    kr={};pole={i:[] for i in range(n)}
    for i in range(n):
        x,y=X[i]; g=90; w0=[((x+a*g,y+b*g),None) for a,b in((-1,-1),(1,-1),(1,1),(-1,1))]
        for j in sorted(range(len(X)),key=lambda j:od(X[i],X[j]))[1:40]:
            dx,dy=X[j][0]-x,X[j][1]-y; d=math.hypot(dx,dy); t=(d*d+r2[i]**2-r2[j]**2)/(2*d); ux,uy=dx/d,dy/d
            w0=tnij(w0,ux,uy,ux*x+uy*y+t,j)
            if len(w0)<3: return None
        id_=[wierz(p) for p,_ in w0]
        for k,(p,s) in enumerate(w0):
            a,b=id_[k],id_[(k+1)%len(id_)]
            if a!=b: kr[(min(a,b),max(a,b))]=(i,s)
        pole[i]=id_
    # wierzchołki leżące za blisko siebie łączą się w jeden
    oj=list(range(len(W)))
    def f(i):
        while oj[i]!=i: i=oj[i]
        return i
    for (a,b) in sorted(kr,key=lambda e:od(W[e[0]],W[e[1]])):
        a,b=f(a),f(b)
        if a!=b and od(W[a],W[b])<3.1: W[a]=((W[a][0]+W[b][0])/2,(W[a][1]+W[b][1])/2); oj[b]=a
    E={}
    for (a,b),q in kr.items():
        a,b=f(a),f(b)
        if a!=b: E[(min(a,b),max(a,b))]=q
    pole={i:list(dict.fromkeys(f(a) for a in l)) for i,l in pole.items()}
    sas={}
    for a,b in E: sas.setdefault(a,{})[b]=od(W[a],W[b]); sas.setdefault(b,{})[a]=od(W[a],W[b])
    # wejście do każdej grupy: raczej od strony środka, ale nie zawsze
    wej={}
    for i in range(1,n):
        c=[a for a in pole[i] if a in sas]
        wej[i]=min(c,key=lambda a: math.hypot(*W[a])*.9+od(W[a],X[i])*.5+R.uniform(0,3.5))
    # drogi: najkrótsze do każdej grupy przy losowo wydłużonych odcinkach, potem część pozostałych, żeby były obejścia
    wag={e:od(W[e[0]],W[e[1]])*R.uniform(.7,1.5) for e in E}
    pocz=[a for a in pole[0]]
    dl={a:0 for a in pocz};pop={};ko=[(0,a) for a in pocz];heapq.heapify(ko)
    while ko:
        d,a=heapq.heappop(ko)
        if d>dl[a]: continue
        for b in sas[a]:
            q=d+wag[(min(a,b),max(a,b))]
            if q<dl.get(b,1e9): dl[b]=q; pop[b]=a; heapq.heappush(ko,(q,b))
    zost={(min(a,b),max(a,b)) for a,b in zip(pole[0],pole[0][1:]+pole[0][:1])}&set(E)
    for i,a in wej.items():
        while a in pop: zost.add((min(a,pop[a]),max(a,pop[a]))); a=pop[a]
    def dlug(a,b):
        d={a:0};k=[(0,a)]
        while k:
            q,x=heapq.heappop(k)
            if x==b: return q
            if q>d[x]: continue
            for y in sas[x]:
                if (min(x,y),max(x,y)) in zost and q+sas[x][y]<d.get(y,1e9): d[y]=q+sas[x][y]; heapq.heappush(k,(d[y],y))
        return 1e9
    ma={a for e in zost for a in e}; res=[e for e in E if e not in zost]; R.shuffle(res)
    for e in res:
        a,b=e
        if a in ma and b in ma:
            o=dlug(a,b)/od(W[a],W[b])
            if R.random()<(.8 if o>7 else .4 if o>4 else .08): zost.add(e)
    # heksy na drogach: nierówne odstępy, część odcinków wygięta w łuk
    H=[];nr={};L=[]
    def nowy(p): H.append(p); return len(H)
    for a in sorted({a for e in zost for a in e}): nr[a]=nowy(W[a])
    def przeszk(p,ii): return min(od(p,X[i])-r[i] for i in ii if i is not None and i<n)
    for e in sorted(zost):
        a,b=W[e[0]],W[e[1]]; d=od(a,b); ile=max(0,round(d/R.uniform(3.7,5.6))-1)
        while ile and d/(ile+1)<3.0: ile-=1
        nx,ny=-(b[1]-a[1])/d,(b[0]-a[0])/d; luk=R.uniform(.06,.2)*d*R.choice((-1,1)) if d>6 and R.random()<.5 else 0
        pu=lambda t,l: (a[0]+(b[0]-a[0])*t+nx*l*4*t*(1-t),a[1]+(b[1]-a[1])*t+ny*l*4*t*(1-t))
        for l in(luk,-luk,luk/2,-luk/2,0):
            if l==0 or min(przeszk(pu(t/8,l),E[e]) for t in range(1,8))>-.55: luk=l;break
        ts=[(k+1)/(ile+1)+R.uniform(-.12,.12)/(ile+1) for k in range(ile)]; t0,pr=0,nr[e[0]]
        for t in ts+[1]:
            q=nr[e[1]] if t==1 else nowy(pu(t,luk))
            m=(t0+t)/2; s=pu(m,luk); x,y=pu(t0,luk),pu(t,luk); L.append((pr,q,round((s[0]-(x[0]+y[0])/2)*nx+(s[1]-(x[1]+y[1])/2)*ny,2))); t0,pr=t,q
    # start: każdy główny heks klasy ma dwie albo trzy drogi do pierścienia wokół środka
    st=[]
    for k in range(3):
        a0=math.radians(-90+120*k); s=(6*math.cos(a0),6*math.sin(a0))
        c=sorted((abs((math.atan2(H[nr[a]-1][1],H[nr[a]-1][0])-a0+math.pi)%(2*math.pi)-math.pi),a) for a in pole[0] if a in nr)
        l=[a for q,a in c if q<math.radians(62)][:3]
        if len(l)<2: return None
        st+=[(k+1,nr[a]) for a in l]
    kre=[(x,y,.9+.45) for x,y in H]
    for a,b,_ in L:
        (x0,y0),(x1,y1)=H[a-1],H[b-1]
        for k in range(1,6): kre.append((x0+(x1-x0)*k/6,y0+(y1-y0)*k/6,.6))
    G=[]
    for i in range(1,n):
        id_,_,_,_,ty=w[i]; p=W[wej[i]]; x,y=X[i]
        W0=[W[a] for a in pole[i]]
        if sum(W0[k-1][0]*W0[k][1]-W0[k][0]*W0[k-1][1] for k in range(len(W0)))<0: W0.reverse()
        prze=[q for q in kre if od(q,X[i])<16 and od(q,p)>(1.5 if q[2]<1 else .1)]
        s=sciezka(R,ty,x,y,p[0],p[1],W0,prze)
        if not s: return None
        G.append((id_,X[i][0],X[i][1],s,nr[wej[i]],ty))
    # ---- sprawdzenie ----
    pun=[('0',0,0,1.9)]+[(f'S{k}',6*math.cos(math.radians(-90+120*k)),6*math.sin(math.radians(-90+120*k)),2.0) for k in range(3)]+[(f'a{i+1}',x,y,.9) for i,(x,y) in enumerate(H)]
    for id_,_,_,s,_,ty in G:
        for j,(x,y) in enumerate(s): pun.append((id_+(str(j+1) if ty=='mala' or j<len(s)-1 else '0'),x,y,RO[ty] if j==len(s)-1 else 1.2 if ty=='mala' and j==1 else .9))
    zle=0
    for i,a in enumerate(pun):
        for b in pun[i+1:]:
            d=math.hypot(a[1]-b[1],a[2]-b[2])
            if d<a[3]+b[3]+.12: zle+=1+(a[3]+b[3]+.12-d)
    # odcinki dróg nie mogą iść po cudzych heksach
    poz={q[0]:q for q in pun}; ods=[(f'a{a}',f'a{b}') for a,b,_ in L]+[(f'S{k-1}',f'a{a}') for k,a in st]+[(f'a{g[4]}',g[0]+'1') for g in G]+[(g[0]+str(j+1),g[0]+(str(j+2) if g[5]=='mala' or j<len(g[3])-2 else '0')) for g in G for j in range(len(g[3])-1)]
    for a,b in ods:
        A,B=poz[a],poz[b]; dx,dy=B[1]-A[1],B[2]-A[2]; dd=dx*dx+dy*dy
        for q in pun:
            if q[0] in(a,b): continue
            t=((q[1]-A[1])*dx+(q[2]-A[2])*dy)/dd
            if 0<t<1:
                d=abs((q[1]-A[1])*dy-(q[2]-A[2])*dx)/math.sqrt(dd)
                if d<q[3]+.05: zle+=1
    # koszt dojścia do dużych heksów od każdej klasy: klasy mają mieć podobnie
    sa={}
    for a,b in ods: sa.setdefault(a,[]).append(b); sa.setdefault(b,[]).append(a)
    ko={}
    for k in range(3):
        d={f'S{k}':0};q=[f'S{k}']
        for x in q:
            for y in sa.get(x,()):
                if y not in d and not y.startswith('S'): d[y]=d[x]+1; q.append(y)
        for g in G: ko[k,g[0]]=d.get(g[0]+('3' if g[5]=='mala' else '0'),99)
    nie=0; sr=[]
    for m in KW:
        c=[ko[k,f'{k+1}:{m}_'] for k in range(3)]; nie+=max(c)-min(c); sr.append(sum(c)/3)
    # nazwa grupy pod dużym heksem albo nad nim: tam, gdzie mniej zasłania
    G2=[]
    for g in G:
        x,y=g[3][-1]; r=RO[g[5]]
        def tlok(z_): return sum(max(0,1-max(abs(a-x)-(5.4 if g[5]=='mist' else 3.4)-c*.5,abs(b-(y+z_*(r+1.5)))-.6-c*.6,0)/.5) for _,a,b,c in pun)
        G2.append(g+(1 if tlok(1)<=tlok(-1)+.01 else -1,))
    G=G2
    dal=max(abs(p[1]) for p in pun),max(abs(p[2]) for p in pun)
    return dict(z=z,zle=zle,nie=nie,sr=sum(sr)/len(sr),H=H,L=L,st=st,G=G,pun=pun,ods=ods,dal=dal,ko=ko)
def zapisz(u):
    l=lambda v:('%.2f'%v).rstrip('0').rstrip('.').replace('-0.','-.').replace('0.','.',1) if abs(v)<1 else ('%.2f'%v).rstrip('0').rstrip('.')
    t='-- Miejsca heksów drzewka. Robi to narzedzia/drzewko_uklad.py (ziarno %d); nie poprawiać ręcznie, bo skrypt nadpisze.\n-- Miara: promień małego heksu = 1, środek mapy (0, 0), x w prawo, y w dół.\nreturn {\n'%u['z']
    t+='\t-- ścieżki grup: numer heksu drogi, od którego się wchodzi, strona nazwy (1 pod dużym heksem, -1 nad nim), potem x, y kolejnych heksów; ostatni to duży\n\tG = {\n'+''.join('\t\t["%s"] = { %d, %d, %s },\n'%(g[0],g[4],g[6],', '.join(l(c) for q in g[3] for c in q)) for g in u['G'])+'\t},\n'
    t+='\t-- heksy dróg: x, y\n\tH = { '+', '.join('{ %s, %s }'%(l(x),l(y)) for x,y in u['H'])+' },\n\t-- połączenia dróg: od, do, wygięcie łuku\n\tL = { '+', '.join('{ %d, %d%s }'%(a,b,', '+l(c) if abs(c)>.05 else '') for a,b,c in u['L'])+' },\n'
    t+='\t-- wyjścia z głównych heksów klas: klasa, heks drogi\n\tS = { '+', '.join('{ %d, %d }'%q for q in u['st'])+' },\n\tZAS = { %d, %d }, -- najdalszy heks w bok i w górę\n}\n'%(math.ceil(u['dal'][0]),math.ceil(u['dal'][1]))
    open(CEL,'w',encoding='utf8',newline='\n').write(t)
def ocena(u): return u['zle']*100+u['nie']+abs(u['sr']-13)*2
if __name__=='__main__':
    if len(sys.argv)>1: u=zbuduj(int(sys.argv[1]))
    else:
        from concurrent.futures import ProcessPoolExecutor
        with ProcessPoolExecutor(8) as x: l=[u for u in x.map(zbuduj,range(1,641)) if u]
        l.sort(key=ocena); u=l[0]; print([(q['z'],round(q['zle'],1),q['nie'],round(q['sr'],1),len(q['H'])) for q in l[:8]])
    print('ziarno',u['z'],'błędów',round(u['zle'],1),'różnica klas',u['nie'],'średni koszt',round(u['sr'],1),'dróg',len(u['H']),'zasięg',u['dal']); zapisz(u)
