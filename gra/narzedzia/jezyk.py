# Polskie napisy gry: robi Slownik1.luau i Slownik2.luau z jezyk/pl.txt. python -B jezyk.py
# Wiersz pl.txt: angielski|polski. {} = wstawiana wartość, {!} = wartość, która też musi być w słowniku, {2} = numer wartości, gdy zmienia się kolejność, \n = nowy wiersz.
# Liczby zapisywać zwyczajnie: "+5 GOLD" pasuje też do "+80 GOLD". Wielkość liter gra bierze z angielskiego napisu. Napis bez tłumaczenia zostaje po angielsku.
import os,re,sys
sys.stdout.reconfigure(encoding='utf-8')
T=os.path.dirname(os.path.abspath(__file__)); K=os.path.join(os.path.dirname(T),'zrodla','klient')
OG='ąćęłńóśźżĄĆĘŁŃÓŚŹŻ'; TY=dict(zip(OG,['~'+c for c in 'acelnosxzACELNOSXZ'])); LZ=r'\{!?\}|\d+(?:[.,]\d+)?'
def main():
    w=[];wid={};zle=0
    def blad(*x):
        nonlocal zle; zle+=1; print(*x)
    for nr,l in enumerate(open(os.path.join(T,'jezyk','pl.txt'),encoding='utf8').read().split('\n'),1):
        if not l: continue
        if l.count('|')!=1: blad(nr,'ma być jedna kreska |:',l); continue
        a,b=l.split('|')
        for x,y in zip('ÉÀéà','EAea'): b=b.replace(x,y)
        if [c for c in a if ord(c)>126] or [c for c in b if ord(c)>126 and c not in OG]: blad(nr,'znak, którego nie ma w piśmie gry:',l)
        if '{2}' not in b and [q.replace('!','') for q in re.findall(LZ,a)]!=[q.replace('!','') for q in re.findall(LZ,b)]: blad(nr,'inna kolejność liczb albo wartości:',l)
        if '{!}' in b: blad(nr,'{!} tylko po angielskiej stronie:',l)
        if a.count('\\n')!=b.count('\\n'): blad(nr,'inna liczba wierszy:',l)
        k=a.lower()
        if k in wid: w[wid[k]]=(a,b); print(nr,'powtórzony, liczy się ostatni:',a); continue
        wid[k]=len(w); w.append((a,b))
    if zle: sys.exit(f'Popraw {zle} wierszy, słownika nie zapisano')
    pol=len(w)//2
    for n,cz in((1,w[:pol]),(2,w[pol:])):
        t=f'-- słownik polskich napisów, część {n} z 2; robi go narzedzia/jezyk.py z narzedzia/jezyk/pl.txt: angielski|polski, ~a to a z ogonkiem i tak dalej, ~x = ź, ~z = ż\nreturn [==[\n'+'\n'.join(a+'|'+''.join(TY.get(c,c) for c in b) for a,b in cz)+'\n]==]\n'
        open(os.path.join(K,f'Slownik{n}.luau'),'w',encoding='utf8',newline='\n').write(t); print(f'Slownik{n}',len(cz),'napisów',len(t.encode()),'bajtów')
if __name__=='__main__': main()
