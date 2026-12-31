# Dopisuje barwy krainy do Paleta.luau (wielu naraz może pisać, robi kolejkę). Z folderu narzedzia:
#   python -B farby.py sre2 s2mur=8a7f9c s2murc=6a5f7c     → dopisuje albo zmienia barwy w wierszach [sre2]
#   python -B farby.py sre2                                → pokazuje barwy krainy
import sys,os,re,time,colorsys
P=os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),'zrodla','klient','Paleta.luau'); Z=P+'.zamek'
k=sys.argv[1]; nowe=dict(a.split('=') for a in sys.argv[2:])
for n,h in nowe.items():
    if not re.fullmatch(r'[a-z]\w*',n) or not re.fullmatch(r'[0-9a-f]{6}',h): sys.exit(f'zły zapis: {n}={h} (nazwa=rrggbb, małe litery)')
for i in range(100):
    try: os.mkdir(Z); break
    except FileExistsError: time.sleep(.1)
else: sys.exit('zamek zajęty: '+Z)
try:
    s=open(P,encoding='utf8').read(); zn=f'\t-- [{k}]\n'
    if zn not in s:
        if not nowe: sys.exit('brak wierszy '+k)
        i=s.index('\n}'); s=s[:i+1]+zn+s[i+1:]
    a=s.index(zn)+len(zn); m=re.compile(r'^\t-- |^\}',re.M).search(s,a); b=m.start(); sek=s[a:b]; reszta=s[:a]+s[b:]
    wl=dict(re.findall(r'(\w+) = "([0-9a-f]{6})"',sek)); inne=dict(re.findall(r'(\w+) = "([0-9a-f]{6})"',reszta))
    for n,h in nowe.items():
        if n in inne: sys.exit(f'nazwa {n} należy do innej krainy')
        H,L,S=colorsys.rgb_to_hls(*[int(h[q:q+2],16)/255 for q in(0,2,4)])
        if .045<H<.105 and S>.72 and .38<L<.72: print(f'UWAGA {n}={h}: to pomarańczowy, a on jest tylko dla kotka gracza')
        wl[n]=h
    if nowe:
        w=[f'{n} = "{h}",' for n,h in wl.items()]; s=s[:a]+''.join('\t'+' '.join(w[i:i+12])+'\n' for i in range(0,len(w),12))+s[b:]
        open(P+'.tmp','w',encoding='utf8',newline='\n').write(s); os.replace(P+'.tmp',P)
    print(k,len(wl),'barw:',' '.join(f'{n}={h}' for n,h in wl.items()))
finally: os.rmdir(Z)
