# Spisy do sejfu Obsidian (../../Sejf/Spisy) prosto z kodu gry: python -B sejf.py. Studio musi być otwarte i nie grać; niczego w grze nie zmienia.
# Puścić po każdej zmianie liczb: przedmiotów, umiejętności, drzewka, cen, kartonów, zadań, przeciwników albo palety.
import sys, os, re, json, datetime
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__))); sys.dont_write_bytecode = True
import okno, studio_mcp as SM
sys.stdout.reconfigure(encoding='utf-8')
TU = os.path.dirname(os.path.abspath(__file__)); GRA = os.path.dirname(TU)
CEL = os.path.join(os.path.dirname(GRA), 'Sejf', 'Spisy'); KL = os.path.join(GRA, 'zrodla', 'klient')
P = 'Sejf%d' % os.getpid()

LUA = r'''
local X=game.ServerStorage.@P@.Gra
local PAL,Rz,Po,Um,Dr,Sk,Ta,Kr,Qu=require(X.Paleta),require(X.Rzeczy),require(X.Postac),require(X.Umiejetnosci),require(X.Drzewo),require(X.Sklep),require(X.Targ),require(X.Kartony),require(X.Questy)
Po.licz()
local function op(l) local w={} for _,b in l or {} do table.insert(w,Rz.opis(b[1],b[2])) end return w end
local d={}
d.prz={} for id,q in Rz.B do table.insert(d.prz,{id=id,n=q.n,rodz=q.rodz,gdzie=q.gdzie,dmg=q.dmg,cdmg=q.cdmg,armor=q.armor,blok=q.blok,st=op(q.st),dwu=q.dwu,r=Rz.B[q.r].n,pre=Rz.NAZ[q.pre[1]]:gsub("^ ",""),pa=q.pre[2],pz=q.pre[3]}) end
d.zak={} for k,v in Rz.ZAK do table.insert(d.zak,{n=(Rz.NAZ[k]:gsub('^ ','')),a=v[1],z=v[2]}) end
d.pule={} for n,id in {["broń"]="miecz",["różdżka"]="rozdzka",["zbroja"]="zbrojas",["buty"]="butys",["tarcza"]="tarczad",["pierścień i amulet"]="pierr"} do local w={} for _,k in Rz.pula(Rz.B[id]) do table.insert(w,(Rz.NAZ[k]:gsub('^ ',''))) end table.sort(w) d.pule[n]=w end
d.chaos={} for k,v in Rz.CH do table.insert(d.chaos,{n=(Rz.NAZ[k]:gsub('^ ','')),a=v[1],z=v[2]}) end
d.kraft={} for id,q in Rz.W do table.insert(d.kraft,{id=id,n=q.n,stos=q.stos}) end
d.um={} for _,b in Um.BRON do for i,id in Um.KOL[b.id] do local u=Um.L[id]
	local s={} if u.sk then for _,q in Um.skala(id) do table.insert(s,q[1]..' '..q[2]) end end
	table.insert(d.um,{bron=b.n,n=u.n,od=u.od,el=u.el and Um.ZYW[u.el].n,mp=u.mp,cd=u.cd,pas=u.pas,ef=u.ef and {u.ef[1],u.ef[2],u.ef[3]},op=table.concat(u.op,' '),sk=s}) end end
d.umdmg,d.ummana=Um.DMG,Um.MANA
d.drz={} for _,w in Dr.W do local g=w.gal
	table.insert(d.drz,{typ=w.typ,s=w.s,gr=g and g.n,n=w.d and w.d.n,op=w.d and ((w.d.wzm and w.d.wzm..'% more damage' or '')..(w.d.wzm and w.d.op and '. ' or '')..(w.d.op or '')),st=op(w.st),bst=op(w.bst),br=w.br}) end
d.strefy=Dr.NAZWY
d.sklep={} for k,q in Sk.L do table.insert(d.sklep,{n=q.n,op=q.op,zl=q.zl,robux=q.robux}) end
d.ceny={rodz={},rzad=Ta._C[2],tomy=Ta._C[3],wlo={},co=Ta.CO,mik=Ta.MIK}
for id,m in Ta._C[1] do d.ceny.rodz[Rz.B[id].n]=m end for _,q in Ta._C[4] do table.insert(d.ceny.wlo,{n=Rz.W[q[1]].n,c=q[2]}) end
d.kart={co={},box={}} for _,q in Kr.CO do table.insert(d.kart.co,{n=Rz.B[q[1]].n,p=q[2]}) end for _,b in Kr.BOX do table.insert(d.kart.box,{n=b.n,c=b.cena,r=b.r}) end
d.que={} for i,q in Qu.L do local w={} for s=1,5 do Qu.Z[i].s=s local z,x=Qu.nagroda(i) table.insert(w,{ile=Qu.ileTrzeba(i),zl=z,exp=x}) end Qu.Z[i].s=1
	table.insert(d.que,{n=q.n,t=q.tt or q.t,nag=q.nag and Rz.W[q.nag].n,w=w}) end
@RE@
d.wrog={} for id,q in RE do table.insert(d.wrog,{id=id,hp=q.hp,exp=q.exp,zl=q.zl}) end
local Las,Be=require(X.Las),require(X.Bestie)
d.kr={} for _,n in Las.N do local k,l=Las.L[n],{} local MO=k.MO or Las.L[n:sub(1,4)].MO*(n:match("p1$") and .9 or .95) for ty,q in k.T do local w=q.boss or ty=="l5straz" table.insert(l,{n=q.n,b=w,hp=math.floor(q.hp*(q.boss and 1 or 1+(MO-1)*2.4)),exp=math.floor(q.exp*(w and 5 or 1)*(1+(MO-1)*2)),zl=q.zl}) end table.insert(d.kr,{id=n,n=k.N,l=l}) end
d.mia={} for ty,q in Be.T do if not Las.T[ty] then table.insert(d.mia,{n=q.n,b=q.boss,hp=q.hp,exp=q.exp,zl=q.zl}) end end
-- całość nie mieści się w jednej odpowiedzi, więc idzie po kawałku
local t=game:GetService('HttpService'):JSONEncode(d)
return '['..#t..']'..t:sub(@OD@+1,@OD@+40000)
'''

def dane():
    init = open(os.path.join(KL, 'init.client.luau'), encoding='utf8').read()
    m = re.search(r'^local RE = \{.*$', init, re.M)
    lua = LUA.replace('@P@', P).replace('@RE@', m.group(0))
    with SM.StudioMCP(timeout=60) as s:
        sid = okno.okno(s)['id']
        c = lambda kod: s.call('execute_luau', dict(code=kod, datamodel_type='Edit', studio_id=sid))['text']
        c("local f=Instance.new('Folder') f.Name='%s' f.Parent=game.ServerStorage return 1" % P)
        try:
            for sc, kl, t in okno.zrodla():
                n = 'Gra' if not sc else sc[-1]
                rodz = 'game.ServerStorage.' + P + (''.join("['%s']" % x for x in (['Gra'] + sc)[:-1]) if sc else '')
                if kl == 'LocalScript': t = 'return {}'
                if n == 'Targ': t = t.rstrip()[:-len('return Ta')] + 'Ta._C = { RODZ, RZAD, TOMY, WLO }\nreturn Ta'
                r = c("local m=Instance.new('ModuleScript') m.Name='%s' m.Source=[====[\n%s]====] m.Parent=%s return 'ok'" % (n, t, rodz))
                if 'ok' not in r: sys.exit('nie weszło: %s %s' % (n, r[:300]))
            r, ile = '', 1
            while len(r.encode()) < ile:
                q = c(lua.replace('@OD@', str(len(r.encode()))))
                m = re.match(r'\[(\d+)\]', q)
                if not m: sys.exit('gra nie oddała danych: ' + q[:600])
                ile = int(m[1]); q = q[m.end():]
                if not q: break
                r += q
        finally: c("local o=game.ServerStorage:FindFirstChild('%s') if o then o:Destroy() end return 1" % P)
    i = r.find('{')
    try: return json.JSONDecoder().raw_decode(r[i:])[0]
    except Exception: sys.exit('gra nie oddała danych: ' + r[:900])

BRON = {'miecz': 'miecz', 'luk': 'łuk', 'rozdzka': 'różdżka'}
def lic(v): return ('%d' % v if float(v) == int(v) else ('%.2f' % v).rstrip('0')).replace('.', ',')
def tys(v): return f'{int(v):,}'.replace(',', ' ')
def tab(nag, w): return '| ' + ' | '.join(nag) + ' |\n|' + '---|' * len(nag) + '\n' + ''.join('| ' + ' | '.join(str(x).replace('|', '/') for x in r) + ' |\n' for r in w) + '\n'
def pisz(n, tyt, skad, tresc):
    t = f'---\nstatus: spis\ntags: [spis]\n---\n# {tyt}\n\n> Ten spis pisze skrypt `gra/narzedzia/sejf.py` prosto z kodu gry ({skad}). Nie poprawiaj go ręcznie: zmień liczbę w kodzie i puść skrypt jeszcze raz.\n\n' + tresc.strip() + '\n'
    os.makedirs(CEL, exist_ok=True); p = os.path.join(CEL, n + '.md')
    if os.path.exists(p) and open(p, encoding='utf8').read() == t: return
    open(p, 'w', encoding='utf8', newline='\n').write(t); print('zmieniony:', n)

d = dane()
RZ = ['Common', 'Rare', 'Epic', 'Legendary']

# ---- przedmioty ----
KOL = ['bron', 'helm', 'zbroja', 'spodnie', 'rece', 'buty', 'pier', 'amulet']
t = '## Lista\nPrefiks to baza, którą dana odmiana ma zawsze; losuje się tylko jej wartość.\n\n' + tab(['Nazwa', 'Rodzaj', 'Obrażenia', 'Czary', 'Pancerz', 'Blok', 'Prefiks', 'Od', 'Do', 'Stałe liczby', 'Odmiana czego'],
    [[q['n'], q['rodz'], '-'.join(map(lic, q['dmg'])) if q.get('dmg') else '', '-'.join(map(lic, q['cdmg'])) if q.get('cdmg') else '', q.get('armor') or '', f"{q['blok']}%" if q.get('blok') else '', q['pre'], q['pa'], q['pz'], ', '.join(q['st'] or []), q['r'] if q['r'] != q['n'] else '']
     for q in sorted(d['prz'], key=lambda q: (KOL.index(q['gdzie']), q['rodz'], q['n']))])
t += '## Sufiksy i ich przedziały\nWartość losuje się z przedziału, niskie wypadają częściej. Bez znaku % = dodaje liczbę. Na samej broni obrażenia mają inny przedział: procent 6–24, a liczba zależy od siły broni.\n\n' + tab(['Sufiks', 'Od', 'Do'], [[q['n'], q['a'], q['z']] for q in sorted(d['zak'], key=lambda q: q['n'].lstrip('% '))])
t += '## Jaki sufiks może dostać która część\n' + tab(['Część', 'Możliwe sufiksy'], [[k, ', '.join(v)] for k, v in sorted(d['pule'].items())])
t += '## Moc z włóczki chaosu\n' + tab(['Moc', 'Od', 'Do'], [[q['n'], q['a'], q['z']] for q in sorted(d['chaos'], key=lambda q: q['n'])])
t += '## Rzeczy do ulepszania\n' + tab(['Nazwa', 'Ile w jednym miejscu'], [[q['n'], q['stos']] for q in sorted(d['kraft'], key=lambda q: q['id'])])
pisz('Spis przedmiotów', 'Spis przedmiotów', '`Rzeczy.luau`', t)

# ---- umiejętności ----
t = f"Każdy poziom ponad pierwszy możliwy: +{d['umdmg']}% obrażeń i +{d['ummana']}% kosztu many.\n\n"
for b in ('SWORD', 'BOW', 'WAND'):
    w = []
    for q in [q for q in d['um'] if q['bron'] == b]:
        if q.get('pas'): il = f"{q['ef'][0]}: {q['ef'][1]}{lic(q['pas'][0])}{q['ef'][2]}, co poziom {q['ef'][1] or '+'}{lic(q['pas'][1])}{q['ef'][2]}"
        else: il = ', '.join(q['sk'] or [])
        w.append([q['n'], q['od'], 'pasywna' if q.get('pas') else q.get('el') or 'bez żywiołu', q.get('mp') or '', lic(q['cd']) + ' s' if q.get('cd') else '', il, q['op']])
    t += f'## {b}\n' + tab(['Nazwa', 'Od tomu', 'Żywioł', 'Mana', 'Odnowienie', 'Z czego rośnie', 'Opis w grze'], w)
pisz('Spis umiejętności', 'Spis umiejętności', '`Umiejetnosci.luau`', t)

# ---- drzewko ----
ile = {}
for q in d['drz']: ile[q['s']] = ile.get(q['s'], 0) + 1
t = f"Razem heksów: **{len(d['drz'])}**. " + ', '.join(f"{d['strefy'][s - 1]} {ile[s]}" for s in sorted(ile)) + '.\n\n'
MIS = {'krotka': 'miecz jednoręczny', 'dluga': 'długi miecz lub włócznia', 'ciezka': 'młot lub topór', 'sztylet': 'sztylet', 'luki': 'łuk', 'kusza': 'kusza', 'armata': 'armata', 'kostury': 'laska', 'rozdzki': 'różdżka', 'burza': 'laska burzy', 'lod': 'lodowa laska', 'zar': 'ognista laska'} # mistrzostwa broni (Rz.mistrz)
def prem(q): return ', '.join((q['st'] or []) + [f'{x} (tylko {MIS.get(q["br"]) or BRON[q["br"]]})' for x in q['bst'] or []])
for s in sorted(ile):
    k = [q for q in d['drz'] if q['s'] == s]; t += f"## {d['strefy'][s - 1]}\n"
    for typ, n in ((('k',), 'Główny heks'), (('d', 't'), 'Duże heksy'), (('w',), 'Heksy z kilkoma premiami'), (('r',), 'Ryzykowne')):
        w = [[q['n'], q['gr'], prem(q), q.get('op') or ''] for q in k if q['typ'] in typ]
        if w: t += f'**{n}**\n\n' + tab(['Nazwa', 'Grupa', 'Premie', 'Działanie specjalne'], sorted(w, key=lambda x: (x[1], x[0])))
    gr = {}
    for q in k:
        if q['typ'] == 'm': gr.setdefault(q['gr'], []).append(prem(q))
    t += '**Małe heksy**\n\n' + tab(['Grupa', 'Ile', 'Premie'], [[g, len(v), '; '.join(sorted(v))] for g, v in sorted(gr.items())])
pisz('Spis drzewka', 'Spis drzewka', '`Drzewo.luau`', t)

# ---- ceny ----
c = d['ceny']
t = f"## Przedmioty\nCena = cena rzadkości × mnożnik rodzaju × losowo 0,9-1,12. Towar zmienia się co {c['co'] // 60} minut.\n\n" + tab(RZ, [[tys(v) for v in c['rzad']]])
t += tab(['Rodzaj', 'Mnożnik'], [[k, lic(v)] for k, v in sorted(c['rodz'].items())])
t += '## Tomy\nLosowo 0,92-1,1 tej ceny.\n\n' + tab(['Poziom', 'Złoto'], [[i + 1, tys(v)] for i, v in enumerate(c['tomy'])])
t += '## Rzeczy do ulepszania\n' + tab(['Nazwa', 'Złoto'], [[q['n'], tys(q['c'])] for q in c['wlo']])
for k, n in (('hp', 'zdrowia'), ('mp', 'many')):
    t += f'## Mikstury {n}\n' + tab(['Poziom', 'Leczy' if k == 'hp' else 'Oddaje', 'Ładunki', 'Jeden wraca co', 'Złoto'], [[i + 1, lic(q['moc'] * 100) + '%', q['maks'], f"{q['cd']} s", tys(q['cena']) if q.get('cena') else 'na start'] for i, q in enumerate(c['mik'][k])])
t += '## Dokupowanie miejsca\n' + tab(['Nazwa', 'Co daje', 'Złoto', 'Robuxy'], [[q['n'], q['op'], tys(q['zl']) if q.get('zl') else '', q.get('robux') or ''] for q in sorted(d['sklep'], key=lambda q: q['n'])])
pisz('Spis cen', 'Spis cen', '`Targ.luau`, `Sklep.luau`', t)

# ---- kartony ----
k = d['kart']
t = 'Dokładnie te procenty widzi gracz. Szczęście kotka niczego tu nie zmienia.\n\n## Kartony\n' + tab(['Karton', 'Złoto'] + RZ, [[q['n'], tys(q['c'])] + [f'{x}%' for x in q['r']] for q in k['box']])
t += '## Co wypada\nSzansa jest na rodzaj rzeczy; która to odmiana, losuje się po równo.\n\n' + tab(['Rodzaj', 'Szansa'], [[q['n'], f"{q['p']}%"] for q in sorted(k['co'], key=lambda q: (-q['p'], q['n']))])
pisz('Spis kartonów', 'Spis kartonów', '`Kartony.luau`', t)

# ---- zadania i przeciwnicy ----
t = 'Każde zadanie wraca pięć razy, za każdym razem trudniejsze i lepiej płatne. W tabeli: ile trzeba zrobić / złoto / EXP.\n\n' + tab(['Zadanie', 'Treść', 'I', 'II', 'III', 'IV', 'V', 'Dodatkowo'],
    [[q['n'], q['t'].replace('%d', '…')] + [f"{w['ile']} / {tys(w['zl'])} / {w['exp']}" for w in q['w']] + [q.get('nag') or ''] for q in d['que']])
pisz('Spis zadań od kotka', 'Spis zadań od kotka', '`Questy.luau`', t)
STR = {'las': 'Las', 'pus': 'Pustynia', 'sre': 'Królestwo', 'azt': 'Ruiny', 'pie': 'Podziemia'}
NW = {'krolik': 'Królik', 'golem': 'Golem leśny', 'kulka': 'Kulka treningowa'}
WR = lambda l: tab(['Przeciwnik', 'Życie', 'EXP'], [[('**' + q['n'] + '**') if q.get('b') else q['n'], tys(q['hp']), tys(q['exp'])] for q in sorted(l, key=lambda q: q['hp'])])
t = '**Pogrubione** to bossowie. Od lasu w dół liczby są takie jak w grze; rzadki potwór ma 1,8 (niebieski) albo 3,2 raza (złoty) więcej życia.\n\n' + ''.join(f"## {STR.get(k['id'][:3], k['id'][:3])} {k['id'][3]}, poziom {k['id'][5:] or 3}: {k['n']}\n" + WR(k['l']) for k in d['kr'])
t += '## Miasto\nLiczby z pierwszych kanałów; dalsze krainy mnożą życie i EXP.\n\n' + WR(d['mia']) + '## Kraina testowa\nDuży golem ma 3,6 razy tyle życia co zwykły.\n\n' + tab(['Przeciwnik', 'Życie', 'EXP', 'Złoto'], [[NW.get(q['id'], q['id']), q['hp'], q.get('exp') or '', '-'.join(map(str, q['zl'])) if q.get('zl') else ''] for q in sorted(d['wrog'], key=lambda q: q['hp'])])
pisz('Spis przeciwników', 'Spis przeciwników', '`LasN.luau`, `Bestie.luau`, `init.client.luau`', t)

# ---- pliki i paleta ----
def opis(p):
    for l in open(p, encoding='utf8').read().split('\n')[:6]:
        m = re.match(r'(?:--(?!!)|#(?!!)|""")\s*(.+)', l)
        if m: return m.group(1).rstrip('"')
    return ''
t = '## Gra (`gra/zrodla/klient`)\n' + tab(['Plik', 'Co robi'], [[f'`{f}`', opis(os.path.join(KL, f))] for f in sorted(os.listdir(KL)) if f.endswith('.luau')])
t += '## Narzędzia (`gra/narzedzia`)\n' + tab(['Plik', 'Co robi'], [[f'`{f}`', opis(os.path.join(TU, f))] for f in sorted(os.listdir(TU)) if f.endswith('.py')])
TE = os.path.join(TU, 'testy')
if os.path.isdir(TE): t += '## Testy (`gra/narzedzia/testy`)\n' + tab(['Plik', 'Co robi'], [[f'`{f}`', opis(os.path.join(TE, f))] for f in sorted(os.listdir(TE)) if f.endswith(('.py', '.luau', '.sh'))])
pisz('Spis plików', 'Spis plików', 'pierwsza linijka opisu w każdym pliku', t)
pal = open(os.path.join(KL, 'Paleta.luau'), encoding='utf8').read()
pisz('Spis barw', 'Spis barw', '`Paleta.luau`', '![[paleta.png]]\n\nPełna lista z opisami:\n\n```lua\n' + pal.strip() + '\n```')
print('gotowe:', len(d['prz']), 'przedmiotów,', len(d['um']), 'umiejętności,', len(d['drz']), 'heksów,', len(d['que']), 'zadań')
