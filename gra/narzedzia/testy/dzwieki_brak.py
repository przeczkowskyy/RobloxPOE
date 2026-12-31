# dźwięki użyte w kodzie, których nigdzie nie ma w spisie (byłaby cisza): z narzedzia: python -B testy/dzwieki_brak.py. Zostają cztery sklejane w kodzie: ciecie, lup, skarb, traf
import re,glob,sys
sys.stdout.reconfigure(encoding='utf8')
S={f.replace('\\','/').split('/')[-1]:open(f,encoding='utf8').read() for f in glob.glob('../zrodla/klient/*.luau')}
zn=set()
for f,s in S.items(): zn|=set(re.findall(r'\b(\w+) *= *\{ *\{ *\{ *\d{7}',s))
gdzie={}
for f,s in S.items():
    for n in re.findall(r'\b(\w+) *= *\{ *\{ *\{ *\d{7}',s): gdzie.setdefault(n,set()).add(f)
uz={}
for f,s in S.items():
    for m in re.finditer(r'dzwiek\("(\w+)"|graj\("(\w+)"|\{ *"(g_\w+)"|"(g_\w+)"',s):
        n=m[1] or m[2] or m[3] or m[4]
        if n not in zn: uz.setdefault(n,set()).add(f)
print(len(zn))
for k,v in sorted(uz.items()): print('BRAK',k,sorted(v)[:9])
if len(sys.argv)>1: print({n:sorted(gdzie[n]) for n in zn if re.search(sys.argv[1],n)})
