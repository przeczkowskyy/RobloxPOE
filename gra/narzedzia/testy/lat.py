# punktowe podmiany w pliku: plik(ścieżka, [(stare, nowe)]); przerywa, gdy starego tekstu nie ma dokładnie raz
def plik(p,l):
    s=open(p,encoding='utf8').read()
    for a,b in l:
        assert s.count(a)==1,(p,a[:120],s.count(a)); s=s.replace(a,b)
    open(p,'w',encoding='utf8',newline='\n').write(s)
