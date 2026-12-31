# Układ planszy lasu: polany i ścieżki na kratkach po 4 klocki. Z tego samego układu powstaje plansza (las.py) i plik gry (UkladN.luau).
# Kolumna rośnie w prawo w dół ekranu, wiersz w lewo w dół ekranu. Wiersz 0 i kolumna 0 to daleki brzeg (góra ekranu).
import math,os
ZN="abcdefghijklmnopqrstuvwxyzABCDEFGHIJ"   # litera = polana (zapala się w całości), najwyżej 36
class Uklad:
    def __init__(s,kol=40,wier=26):
        s.kol,s.wier=kol,wier; s.z=[[' ']*kol for _ in range(wier)]; s.p=[[' ']*kol for _ in range(wier)]; s.szlak=[]; s.zejscia=False   # zejscia = True: na planszy są dziury do podziemi (D i U, d i u)
    def _d(s,l,i,j):
        assert 2<=i<s.kol-2 and 2<=j<s.wier-2,('za blisko brzegu, zostawić 2 kratki',l,i,j)
        if s.z[j][i]==' ': s.z[j][i]='.'; s.p[j][i]=l
    def pole(s,l,cx,cy,rx,ry,k=2.4):          # polana: k=2 elipsa, większe k = bardziej prostokąt
        for j in range(s.wier):
            for i in range(s.kol):
                if abs((i-cx)/(rx+.01))**k+abs((j-cy)/(ry+.01))**k<=1: s._d(l,i,j)
    def sciezka(s,l,pkt,sz=2,szlak=True):     # ścieżka przez punkty (kolumna, wiersz), sz = szerokość w kratkach (co najmniej 2)
        for (a,b),(c,d) in zip(pkt,pkt[1:]):
            n=int(max(abs(c-a),abs(d-b))*4)+1
            for q in range(n+1):
                x,y=a+(c-a)*q/n,b+(d-b)*q/n
                for u in range(sz):
                    for v in range(sz): s._d(l,int(math.floor(x-(sz-1)/2+u+.5)),int(math.floor(y-(sz-1)/2+v+.5)))
        if szlak: s.szlak.append(list(pkt))
    def droga(s,pkt): s.szlak.append(list(pkt)) # sam wydeptany ślad na ziemi, bez zmiany układu
    def daj(s,z,i,j):
        assert s.z[j][i]!=' ',(z,'poza polaną',i,j); assert s.z[j][i] in'.~=',(z,'miejsce zajęte przez',s.z[j][i],i,j); s.z[j][i]=z
    def woda(s,cx,cy,rx,ry,k=2.):
        for j in range(s.wier):
            for i in range(s.kol):
                if abs((i-cx)/(rx+.01))**k+abs((j-cy)/(ry+.01))**k<=1 and s.z[j][i]=='.': s.z[j][i]='~'
    def kladka(s,i0,j0,i1,j1):
        for j in range(j0,j1+1):
            for i in range(i0,i1+1):
                if s.z[j][i]=='~': s.z[j][i]='='
    def gdzie(s,z): return [(i,j) for j in range(s.wier) for i in range(s.kol) if s.z[j][i]==z]
    def rys(s): return '\n'.join('%2d %s'%(j,''.join(w)) for j,w in enumerate(s.z))+'\n   '+''.join(str(i%10) for i in range(s.kol))
    def gladz(s):                             # odcina pojedyncze kratki, które sterczą z polany (czubki elips): i tak nie da się na nie wejść
        zm=True
        while zm:
            zm=False
            for j in range(1,s.wier-1):
                for i in range(1,s.kol-1):
                    if s.z[j][i]=='.' and sum(s.z[j+b][i+a]!=' ' for a,b in((1,0),(-1,0),(0,1),(0,-1)))<2: s.z[j][i]=s.p[j][i]=' '; zm=True
    def sprawdz(s,baza=False):
        s.gladz(); w=[]; st=s.gdzie('S')
        if len(st)!=1: w.append('ma być dokładnie jedno S')
        def zalej(a,mur):
            o={a};k=[a]
            for i,j in k:
                # dziura D prowadzi na dół do wyjścia U (druga para: d i u); brama G otwiera się w trakcie gry
                for b in((i+1,j),(i-1,j),(i,j+1),(i,j-1),*(s.gdzie({'D':'U','U':'D','d':'u','u':'d'}.get(s.z[j][i],'-')) if s.zejscia else ())):
                    if b not in o and 0<=b[0]<s.kol and 0<=b[1]<s.wier and s.z[b[1]][b[0]] not in(' ~L' if mur else ' ~'): o.add(b);k.append(b)
            return o
        if st:
            o=zalej(st[0],True); o2=zalej(st[0],False); sek=0
            for j in range(s.wier):
                for i in range(s.kol):
                    z=s.z[j][i]
                    if z not in' ~' and (i,j) not in o2: w.append(f'nie da się dojść do {z} {i},{j}')
                    if z not in' ~LH.' and (i,j) not in o: w.append(f'{z} {i},{j} dostępne tylko przez ukryty mur')
        if not baza:
            if len(s.gdzie('M')+s.gdzie('B'))!=1: w.append('ma być dokładnie jedno M albo B')
            else:
                bi,bj=(s.gdzie('M')+s.gdzie('B'))[0]; l=s.p[bj][bi]; ile=sum(r.count(l) for r in s.p)
                if ile<40: w.append(f'arena bossa ma tylko {ile} kratek (co najmniej 40)')
        for l in ZN:
            q=[(i,j) for j in range(s.wier) for i in range(s.kol) if s.p[j][i]==l]
            if q:
                o={q[0]};k=[q[0]];zb=set(q)
                for i,j in k:
                    for b in((i+1,j),(i-1,j),(i,j+1),(i,j-1)):
                        if b in zb and b not in o:o.add(b);k.append(b)
                if len(o)!=len(q): w.append(f'polana {l} jest w kawałkach')
        lit=sorted({c for r in s.p for c in r}-{' '}); wr=sum(1 for r in s.z for c in r if c in'rpbosNefgh')
        print(s.rys()); print('polany',''.join(lit),'kratek',sum(c!=' ' for r in s.z for c in r),'grup wrogów',wr)
        for x in w: print('UWAGA',x)
        return not w
    def zapisz(s,plik):
        with open(plik,'w',encoding='utf8',newline='\n') as f:
            f.write('-- Układ planszy. Plik robi narzedzia/las (python las/mapaN.py), nie poprawiać ręcznie. Znaki jak w Poziomy.luau.\nreturn {\n\tbok = 4,\n')
            for r in s.z: f.write('\t"'+''.join(r)+'",\n')
            f.write('\tpok = {\n'); [f.write('\t\t"'+''.join(r)+'",\n') for r in s.p]; f.write('\t},\n}\n')
        print('zapisane',plik)
KLIENT=os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))),'zrodla','klient')
