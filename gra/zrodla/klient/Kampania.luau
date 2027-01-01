--!native
--!optimize 2
-- Kampania: kanały pod miastem. Kto i co stoi na każdym poziomie, odkrywanie mapy, minibossowie, gniazda, skrzynie, ukryte przejścia, zadania i minimapa.
-- Układ poziomów (gdzie co stoi) jest w Poziomy.luau, a robi go narzedzia/uklady.py; stwory są w Bestie.luau.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Rz, Lu, Be, Mi = require(script.Parent.Rzeczy), require(script.Parent.Lupy), require(script.Parent.Bestie), require(script.Parent.Miejsca)
local Pz, Qu = require(script.Parent.Poziomy), require(script.Parent.Questy)
local Sc, Zd = require(script.Parent.Scenka), require(script.Parent.Zlom2)
local Las, Sf, Sk, Mm = require(script.Parent.Las), require(script.Parent.Strefy), require(script.Parent.Skarby), require(script.Parent.Minimapa) -- krainy leśne, strefy, skarby i minimapa
local Zj = require(script.Parent.Zejscia) -- dziury do podziemi, zguby i wielka brama (pustynia)
local No = require(script.Parent.Nory) -- sekretne miejsca: ukryte klapy i drzwi w mieście i w lesie
local Dr = require(script.Parent.Drobiazgi) -- postój kota
local El, Lo = require(script.Parent.Elity), require(script.Parent.Losuj) -- ulepszone potwory; losowe układy lasu
local Ka = { wersja = 0 }
Ka.lupBossa = nil -- f(w, pierwszy raz?): dodatkowy łup po scenie śmierci bossa, podłącza init
local floor, max, min, abs, sin, cos, pi, sqrt = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi, math.sqrt
local g = Random.new()
local c = O.c
local INK, PAP = R.INK, R.PAP
local BOK = Pz.bok
local G, kot = nil, nil -- kot, wrogowie, nowy(typ, x, y, mo), dzwiek, kostka, krag, wstrzas, daj(zl, exp), podroz(n)

-- mo = ile razy mocniej biją stwory, zy = ile razy więcej mają życia, bz = jaką część życia z Bestii ma tu boss; mini = kto pilnuje wyjścia
-- doświadczenie i poziomy liczą się niżej same: z tego, z którym poziomem kotek ma wyjść z każdej strefy (Ka.CEL)
Ka.POZ = {
	kanal1 = { nr = 1, n = "THE OLD DRAIN", mo = .8, zy = .8, bz = .7, mini = "kopacz", dalej = "kanal2" },
	kanal2 = { nr = 2, n = "FLOODED HALLS", mo = .95, zy = 1.1, bz = .6, mini = "szlamkrol", dalej = "kanal3", wroc = "kanal1" },
	kanal3 = { nr = 3, n = "RAT KING'S COURT", mo = 1.3, zy = 1.5, bz = .55, mini = "krol", wroc = "kanal2" },
	-- druga kraina: otwarta po Królu Szczurów (krainy otwierają bossowie, nie poziom kotka: Karol, 30.12)
	zlom1 = { nr = 4, n = "RUSTY ACRES", mo = 1.7, zy = 1.8, bz = .55, mini = "brutus", dalej = "zlom2", zlom = 1 },
	zlom2 = { nr = 5, n = "THE CRUSHER LINE", mo = 1.85, zy = 1.9, bz = .55, mini = "racco", dalej = "zlom3", wroc = "zlom1", zlom = 2, kto = { r = "puszek puszek puszek", p = "dron szop szop", b = "spawacz szop puszek", o = "opona opona", N = "kontener" } },
	zlom3 = { nr = 6, n = "THE MAGNET YARD", mo = 2, zy = 2, bz = .5, mini = "magnus", wroc = "zlom2", zlom = 3, kto = { r = "puszek puszek puszek puszek", p = "dron dron", b = "pies spawacz", o = "spawacz spawacz opona", N = "kontener" } },
	-- trzecia kraina: muzeum nocą, trzy sale. kto = jaka grupa stoi pod którym znakiem układu
	muzeum1 = { nr = 7, n = "HALL OF ARMS", mo = 2.2, zy = 2.1, bz = .5, mini = "clanks", dalej = "muzeum2", muz = 1, mapa = "fiolet", mur = { PAL.fioletc, PAL.mapaj, PAL.fiolet }, kto = { r = "helm helm helm", p = "ostrze ostrze", b = "zbroja helm helm", o = "ostrze helm helm helm", N = "gablota" } },
	muzeum2 = { nr = 8, n = "TOMB WING", mo = 2.4, zy = 2.3, bz = .48, mini = "faraon", dalej = "muzeum3", wroc = "muzeum1", muz = 2, mapa = "piasekc", mur = { PAL.piasekc, PAL.skora, PAL.piasek }, kto = { r = "skarab skarab skarab skarab", p = "idol skarab skarab", b = "mumia mumia", o = "mumia idol", N = "sarkofag" } },
	muzeum3 = { nr = 9, n = "DINO HALL", mo = 2.65, zy = 2.5, bz = .45, mini = "trex", wroc = "muzeum2", muz = 3, mapa = "kosz", mur = { PAL.niebc, PAL.mrokj, PAL.nieb }, kto = { r = "raptorek raptorek raptorek", p = "ptak ptak", b = "trice raptorek", o = "raptor raptor", N = "jaja" } },
}
-- dalsze strefy: każda kraina ma trzy poziomy, każdy w swoim pliku (Las.luau). las = numer krainy 1..25 (1-5 las, 6-10 pustynia, 11-15 królestwo, 16-20 ruiny, 21-25 podziemia), poz = poziom 1..3, kr = kraina, wsz = miejsce w Las.N
local PROWIZ = Lo.uklad(Las.N[1], 1) -- losowa mapa powstaje dopiero w podróży (Wyprawa.luau); do tego czasu wszystkie krainy pokazują ten sam układ
-- potwory i bossowie krain były strojeni na kotka o poziomach 37-111; teraz idzie on tą samą drogą z poziomami 15-70, więc wszyscy są słabsi o tyle, o ile słabszy jest kotek
-- po jednej liczbie na strefę; sprawdzone botem: bossowie padają w takim samym czasie jak przedtem (testy/bossowie.luau)
local SILA, ZYCIE = { 1, .52, .54, .54, .54, .52 }, { 1, .43, .4, .4, .4, .35 }
local GLOWNY = { 1, .38, .4, .36, .4, .32 } -- życie głównego bossa strefy (ostatni poziom ostatniej krainy): ta walka i tak jest najdłuższa
local INACZEJ = { azt3p1 = .5 } -- poprawka życia pojedynczych bossów, których pomysł (osłony, pomocnicy) wydłuża walkę słabszemu kotkowi
for i, n in Las.N do
	local k, kr = Las.L[n], Sf.kraj(n)
	local z = Sf.strefa(n)
	Pz[n] = Lo.jest(n) and PROWIZ or k.UKLAD
	local las, poz = (z - 2) * 5 + table.find(Sf.L[z].kraje, kr), Sf.poziom(n)
	Ka.POZ[n] = { nr = 9 + las, n = k.N, mo = (k.MO or Las.L[kr].MO * (.85 + poz * .05)) * SILA[z], zy = (k.ZY or 1) * ZYCIE[z], bz = (i % 15 == 0 and GLOWNY or ZYCIE)[z] * (INACZEJ[n] or 1), mini = k.BOSS, las = las, poz = poz, kr = kr, wsz = i, mapa = k.MAPA, kto = k.KTO }
end
local ILEKR = (#Sf.L - 1) * 5 -- ile jest krain poza miastem
-- ---------- tempo gry ----------
-- z którym poziomem kotek wychodzi z każdej strefy, gdy przejdzie każdą mapę raz; jeden poziom to jeden punkt drzewka. Propozycja: zmiana tych sześciu liczb przestawia całą grę.
Ka.CEL = { 15, 28, 40, 51, 61, 70 }
local MIASTO = { 4, 6, 7.5, 9, 10.2, 11.4, 12.6, 13.8 } -- to samo po każdej mapie miasta: na początku szybciej, żeby od razu było co wybierać
-- ile doświadczenia trzeba na następny poziom kotka
function Ka.potrzeba(lv) return floor(70 * lv ^ 1.5 / 5 + .5) * 5 end
-- mapa daje tyle, ile dzieli poziom na wejściu od poziomu na wyjściu; boss, zadanie kota i ołtarz mają w tym stałe części, resztę dzielą między siebie potwory
local CZ = { boss = .25, zad = .15, oltarz = .06 }
local ZABITE, ELITY = .85, 1.15 -- ile potworów gracz zwykle pokonuje i ile dokładają dowódcy
do
	local function razem(a, b) local s = 0 for l = floor(a), floor(b) do s += Ka.potrzeba(l) * (min(b, l + 1) - max(a, l)) end return s end
	local mapy = { "kanal1", "kanal2", "kanal3", "zlom1", "zlom2", "zlom3", "muzeum1", "muzeum2", "muzeum3", table.unpack(Las.N) }
	local od = 1
	for i, n in mapy do
		local p = Ka.POZ[n]
		local z = i > 9 and (i - 10) // 15 + 2 or 1
		p.do_ = MIASTO[i] or i == 9 and Ka.CEL[1] or Ka.CEL[z - 1] + (Ka.CEL[z] - Ka.CEL[z - 1]) * ((i - 10) % 15 + 1) / 15
		p.od, p.lv = od, floor(od)
		p.bud = razem(od, p.do_)
		od = p.do_
	end
end
-- część doświadczenia całej mapy za zadanie (ułamek), zaokrąglona do ładnej liczby
function Ka.expZad(n, ile)
	local p = Ka.POZ[n]
	local v = p and p.bud and p.bud * (ile or CZ.zad) or 0
	local k = v < 100 and 5 or v < 1000 and 10 or v < 10000 and 50 or 100
	return max(5, floor(v / k + .5) * k)
end
function Ka.expOltarz(n) return Ka.expZad(n, CZ.oltarz) end
-- potwory mapy są już na miejscu: od tego, kto na niej stoi, zależy, ile jest wart każdy z nich (p.xp)
local function wycen(n, l)
	local p, s = Ka.POZ[n], 0
	if p.nora then p.xp = Ka.POZ[p.nora].xp return end -- sekretne miejsce: jak w jego krainie
	for _, w in l do if w.bt and not w.bt.boss and not w.bezl and not w.tren then s += w.bt.exp end end
	p.xp = s > 0 and p.bud * (1 - CZ.boss - CZ.zad) / (s * ZABITE * ELITY) or 1
end
-- kto odstaje od mapy poziomem, ten szybciej dogania albo wolniej ucieka: dzięki temu wszyscy kończą strefę podobnie
function Ka.tempo(n, lv)
	local p = Ka.POZ[n]
	if not p or not p.od then return 1 end
	if lv > p.do_ + 1 then return max(.1, .8 ^ (lv - p.do_ - 1)) end
	return lv < p.od - 1 and min(2, 1 + .2 * (p.od - 1 - lv)) or 1
end
-- ile doświadczenia daje pokonany w
function Ka.exp(w, lv)
	local n = O.gdzie
	local p = Ka.POZ[n]
	if not p or not w.bt then return nil end
	return (w.bt.boss and p.mini == (w.bt.pierw or w.typ) and p.bud * CZ.boss or w.bt.exp * (p.xp or 1)) * Ka.tempo(n, lv)
end
No.dopisz(Ka.POZ, Pz) -- sekretne miejsca miasta i lasu
-- krainy otwierają bossowie: zamek mówi, kogo trzeba najpierw pokonać
-- numer pierwszej krainy strefy z (3 i dalej) otwiera główny boss strefy przed nią, także w zapisach sprzed tej strefy
local function zamekStrefy(z)
	if z == 2 then return (Ka.st.trex or 0) < 1 and (Ka.st.las or 0) < 1 and "BEAT THE T-REX FIRST" or nil end
	local b = Las.L[Sf.L[z - 1].kraje[5]].BOSS
	return (Ka.st[b] or 0) < 1 and (Ka.st.las or 1) < (z - 2) * 5 + 1 and `BEAT {Be.T[b].n} FIRST` or nil
end
function Ka.zamek(n)
	local p, z = Ka.POZ[n], Sf.strefa(n)
	if z > 1 and Sf.wBazie(n) then return zamekStrefy(z) end
	if p and p.las then
		local las = max(1, Ka.st.las or 1)
		local w = zamekStrefy(z)
		if w then return w end
		if p.las % 5 ~= 1 and p.las > las then return `BEAT {Be.T[Las.L[Sf.L[z].kraje[(p.las - 2) % 5 + 1]].BOSS].n} FIRST` end
		-- poziom krainy otwiera boss poprzedniego poziomu; kto przeszedł krainę dawniej, gdy miała jeden poziom, ma otwarte wszystkie
		if p.poz > 1 and las <= p.las and not Ka.st.mini[n] then local q = Ka.POZ[Las.N[p.wsz - 1]] if not Ka.st.mini[Las.N[p.wsz - 1]] then return `BEAT {Be.T[q.mini].n} FIRST` end end
		return nil
	end
	if n == "zlom1" and Ka.st.krol < 1 then return "BEAT THE RAT KING FIRST" end
	-- dawniej muzeum otwierał Brutus: komu już je otworzył, temu zostaje otwarte
	if n == "muzeum1" and (Ka.st.magnus or 0) < 1 and (Ka.st.brutus or 0) < 1 then return "BEAT MAGNUS FIRST" end
	return nil
end
-- poziomy miasta na mapie krain: następny otwiera boss poprzedniego albo zejście, którym kotek już przeszedł
local GLEB = { kanal = "naj", zlom = "zlo", muzeum = "muz" }
function Ka.zamekP(n)
	local kr, i = n:match("^(%a+)(%d)$")
	if not GLEB[kr] then return Ka.zamek(n) end
	i = tonumber(i)
	if i == 1 or i <= (Ka.st[GLEB[kr]] or 1) then return nil end
	local q = kr .. i - 1
	if i == (Ka.st[GLEB[kr]] or 1) + 1 and Ka.st.mini[q] then return nil end
	return `BEAT {Be.T[Ka.POZ[q].mini].n} FIRST`
end
function Ka.celZ() return "zlom" .. math.clamp(Ka.st.zlo or 1, 1, 3) end
function Ka.celM() return "muzeum" .. math.clamp(Ka.st.muz or 1, 1, 3) end
local FIN = { krol = { baner = "SEWERS CLEARED!", pod = "the city can sleep again", tab = "KING'S HOARD", wej = "lord of the drains" }, magnus = { baner = "JUNKYARD CLEARED!", pod = "please recycle responsibly", tab = "MAGNUS'S TOOLBOX", wej = "he picks up everything. even cats." }, trex = { baner = "MUSEUM CLEARED!", pod = "please do not feed the exhibits", tab = "REX'S NEST EGG", wej = "66 million years without a snack" } }
-- drugi wiersz pod imieniem bossa, który nie zamyka krainy
for _, n in Las.N do local k = Las.L[n] if k.FIN then FIN[k.BOSS] = k.FIN end end
local WEJ = { kopacz = "nobody digs like Gnaw", szlamkrol = "do not step in him", brutus = "nobody leaves his yard", racco = "finders keepers, losers weepers", clanks = "the armour nobody wears", faraon = "3000 years without a nap" }
for _, n in Las.N do local k = Las.L[n] if k.WEJ then WEJ[k.BOSS] = WEJ[k.BOSS] or k.WEJ end end
local POZ = Ka.POZ
local function mgla(n) local u = Pz[n] O.mgla[n] = { kol = #u[1], wier = #u, bok = BOK, odk = {}, u = u } end
for n in POZ do
	mgla(n)
	Mi.nazwij(n, POZ[n].n)
end
-- to, co zostaje między sesjami: najgłębszy otwarty poziom, otwarte skrzynie, zrobione zadania, ile razy pokonany Król
Ka.st = { naj = 1, skrz = {}, zad = {}, krol = 0, mini = {} }
function Ka.jest(n) return POZ[n or O.gdzie] ~= nil end
function Ka.cel() return "kanal" .. math.clamp(Ka.st.naj, 1, 3) end
local function znak(n, i, j) local w = Pz[n][j + 1] return w and i >= 0 and w:sub(i + 1, i + 1) or " " end
local function srodek(n, i, j) local m = O.mgla[n] return i * BOK + BOK / 2 - m.kol * BOK / 2, m.wier * BOK / 2 - j * BOK - BOK / 2 end
local function kratka(n, x, y) local m = O.mgla[n] return floor((x + m.kol * BOK / 2) / BOK), floor((m.wier * BOK / 2 - y) / BOK) end
-- pierwsze miejsce z danym znakiem
local function gdzie(n, z) for j, w in Pz[n] do if type(j) == "number" then local i = w:find(z, 1, true) if i then return srodek(n, i - 1, j - 1) end end end end
for n in POZ do local x, y = gdzie(n, "S") Mi.START[n] = { x + .8, y - .6 } end
-- kotek jedzie z mapy prosto na poziom miasta: staje na jego początku, a nie przy zejściu, którym kiedyś wracał
function Ka.zMapy(n)
	local kr, i = n:match("^(%a+)(%d)$")
	local g = GLEB[kr]
	if not g then return end
	local x, y = gdzie(n, "S") Mi.START[n] = { x + .8, y - .6 }
	if kr == "kanal" then Ka.st.wszedl = true end
	if tonumber(i) > (Ka.st[g] or 1) then Ka.st[g] = tonumber(i) end
	Ka.wersja += 1
end

-- ---------- wygląd ----------
local PAM = {}
local function pam(k, f, ...) if not PAM[k] then PAM[k] = f(...) end return PAM[k] end
-- skrzynia: e = uchylenie wieka 0..4; uk = omszała, ukryta; zl = złota po bossie
local function skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.7 or 1.2)
	local a, b, m = zl and PAL.czerc or uk and PAL.mrokj or PAL.skrzynia, zl and PAL.korona or uk and PAL.mech or PAL.wieko, zl and PAL.papier or PAL.zloto
	o:m(0, 0, 0, 15, 10, 7, a) for q = -1, 1 do o:m(q * 6.4, 0, 0, 2, 10.8, 7.2, b) end o:m(0, 0, 0, 15.6, 10.6, 1.4, b)
	if e > 0 then o:m(0, 0, 6.4, 12.6, 8, .9, PAL.zloto) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 7, 2, 2, 1, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	w:m(0, -5, 0, 15.4, 10.4, 2.6, a) w:m(0, -5, 2.4, 13.4, 8, 1.2, a) for q = -1, 1 do w:m(q * 6.4, -5, 0, 2.1, 11, 3.2, b) end
	w:m(0, -10.4, -1.6, 3, .9, 3.4, m)
	return R.duszek(o, { prog = .5 })
end
-- lina z ulicy: węzły i światło pod nią
local function linaS(f)
	local o = R.model(0, .8)
	for a = 0, 11 do o:m(math.cos(a * pi / 6) * 9, math.sin(a * pi / 6) * 9, 0, 3, 3, .5, a % 2 == 0 and PAL.zloto or PAL.zlotoc) end
	local w = ({ 0, 1, 0, -1 })[f + 1]
	for i = 0, 13 do o:m(w * i / 14, 0, i * 6, 2.4, 2.4, 6, i % 2 == 0 and PAL.karton or PAL.skora) if i % 3 == 1 then o:m(w * i / 14, 0, i * 6 + 1, 4.2, 4.2, 3.4, PAL.skora) end end
	return R.duszek(o, { prog = .5 })
end
-- właz w podłodze: zamknięty na kłódkę albo otwarty, z drabiną i światłem
local function wlaz(otw, f)
	local o = R.model(0, 1)
	for _, q in { { 34, 16 }, { 16, 34 }, { 27, 27 } } do o:m(0, 0, 0, q[1], q[2], 1.2, PAL.latarnia) end
	if otw then
		for _, q in { { 26, 12 }, { 12, 26 }, { 20, 20 } } do o:m(0, 0, 1.2, q[1], q[2], .1, INK == 0 and PAL.tusz or PAL.tusz) end
		for _, q in { { 18, 8 }, { 8, 18 }, { 13, 13 } } do o:m(0, 0, 1.35, q[1] - f, q[2] - f, .1, PAL.okno) end
		for q = -1, 1, 2 do o:m(q * 4, 11, 0, 1.4, 1.4, 17, PAL.stal) end for i = 0, 3 do o:m(0, 11, 3 + i * 4, 8, 1, 1.2, PAL.stalj) end
	else
		for _, q in { { 28, 12 }, { 12, 28 }, { 22, 22 } } do o:m(0, 0, 1.2, q[1], q[2], 1.4, PAL.skala) end
		for i = -1, 1 do o:m(0, i * 6, 2.6, 18, 2, .6, PAL.stalj) end
		for i = -3, 3 do o:m(i * 4, -i * 1.2, 3, 3, 3, 1.4, i % 2 == 0 and PAL.stal or PAL.latarnia) end o:m(0, -2, 4, 6.4, 5, 5, PAL.zloto) o:m(0, -4.6, 5.6, 1.6, .5, 2, PAL.tusz)
	end
	return R.duszek(o, { prog = .5 })
end
-- spękany mur zasłaniający ukryte przejście; u = ile razy już oberwał
-- pion = przejście biegnie w głąb, więc mur stoi w poprzek
local function murek(u, pion, zl)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 3 do for i = 0, 3 do
		if not (u == 1 and w == 3 and i % 2 == 0) and not (u > 1 and w > 1 and i ~= 3) then o:m((w + i) % 2 * .8 - .4, -16 + i * 10 + (w % 2) * 2, w * 6.4, 14, 9.4, 6, zl == 1 and ({ PAL.rdza, PAL.wieko, PAL.skrzynia, PAL.kosz })[(w * 3 + i) % 4 + 1] or zl and zl[(w * 2 + i) % 3 + 1] or (w + i) % 3 == 0 and PAL.kmurj or PAL.kmur) end
	end end
	for _, q in { { -14, 5 }, { -4, 11 }, { 3, 6 }, { 9, 14 }, { 14, 4 } } do o:m(7.4, q[1], q[2], .5, 1, 7, PAL.tusz) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- krata w wejściu do sali bossa: pręty wysuwają się z podłogi; e = jak wysoko (0..6), st = 1 kanały, 2 złomowisko, 3 muzeum; jeden kawałek ma klocek szerokości, żeby kotek dobrze chował się za prętami
local function krata(e, pion, st, sr)
	local o = R.model(pion and 90 or 0, 1)
	local h = e * (st == 2 and 3.3 or 4.6)
	o:m(0, 0, 0, 4.4, 10, .7, PAL.latarnia) o:m(0, 0, .7, 2, 10, .2, PAL.tusz)
	if st == 2 then
		-- blacha falista z pasem ostrzegawczym
		if e < 1 then for i = -2, 2 do o:m(0, i * 2.2, .7, 1.4, 1.2, .8, i % 2 == 0 and PAL.zloto or PAL.tusz) end return R.duszek(o, { prog = .5 }) end
		for i = -2, 2 do o:m(i % 2 * .7, i * 2, .7, 1.8, 2, h, i % 3 == 0 and PAL.rdza or i % 2 == 0 and PAL.skala or PAL.latarnia) end
		if h > 6 then for i = -2, 2 do o:m(.4, i * 2, h - 4, 3, 2, 3.4, i % 2 == 0 and PAL.zloto or PAL.tusz) end end
		return R.duszek(o, { prog = .5 })
	end
	local a, b = st == 3 and PAL.zloto or PAL.stal, st == 3 and PAL.zlotoc or PAL.latarnia
	for i = -1, 0 do o:m(0, i * 5 + 2.5, .7, 1.9, 1.9, h, a) o:m(0, i * 5 + 2.5, h + .7, 1.1, 1.1, 2.2, st == 3 and PAL.blyskj or PAL.stalj) end
	for _, q in { 4, 14, 23 } do if h > q + 1 then o:m(0, 0, q, 1.2, 10, 1.7, b) end end
	if st == 3 and sr and h > 20 then o:m(0, 0, h - 5, 3.4, 5, 5, PAL.latarnia) o:m(0, 0, h, 2.6, 3.4, 3, PAL.czerj) end -- lampka alarmu
	return R.duszek(o, { prog = .5 })
end
-- złoty klucz francuski Sparky'ego, wbity w ziemię
local function kluczS(f)
	local o = R.model(24, 1.2)
	o:m(0, 0, 0, 7, 5, 1.4, PAL.pylc) o:m(0, 0, 1, 2, 1.4, 10, f % 2 == 0 and PAL.zloto or PAL.blyskj) o:m(0, 0, 10, 6, 1.6, 2.4, PAL.zloto) for q = -1, 1, 2 do o:m(q * 2.3, 0, 12, 1.6, 1.6, 3, PAL.zlotoc) end
	return R.duszek(o, { prog = .5 })
end
-- zguby z dalszych placów: wielki czerwony guzik i kluczyki do dźwigu
local function guzikS(f)
	local o = R.model(24, 1.3)
	o:m(0, 0, 0, 12, 12, 3, PAL.zloto) o:m(0, -6.1, .6, 12, .3, 1, PAL.tusz) for _, q in { { 9, 5 }, { 5, 9 }, { 7.6, 7.6 } } do o:m(0, 0, 3, q[1], q[2], f % 2 == 0 and 3.4 or 2.6, PAL.czer) o:m(-1, -1, 3 + (f % 2 == 0 and 3.4 or 2.6), q[1] * .5, q[2] * .5, .3, PAL.czerj) end
	return R.duszek(o, { prog = .5 })
end
local function kluczeS(f)
	local o = R.model(24, 1.3)
	for a = 0, 5 do o:m(math.cos(a * pi / 3) * 3, 0, 9 + math.sin(a * pi / 3) * 3, 1.6, 1.2, 1.6, PAL.stalj) end
	for q = -1, 1, 2 do local k = o:at(q * .14, 0, .68, 0, 1, 0, q * 16) k:m(0, 0, -6, 1.3, 1.2, 6, f % 2 == 0 and PAL.zloto or PAL.blyskj) k:m(q * 1.2, 0, -5.6, 1.4, 1.1, 1.1, PAL.zlotoc) k:m(q * 1.2, 0, -3.6, 1.4, 1.1, 1.1, PAL.zlotoc) end o:m(0, .8, 1, 3.4, 1, 4, PAL.czer)
	return R.duszek(o, { prog = .5 })
end
-- zguby z muzeum: latarka, złota sardynka i ząb
local function latarkaS(f)
	local o = R.model(24, 1.2)
	o:m(0, 0, 0, 14, 4, 4, PAL.czer) o:m(-8, 0, -.4, 3.4, 5.4, 5, PAL.latarnia) o:m(-10.4, 0, 0, 1.4, 4.4, 4.2, f % 2 == 0 and PAL.blyskj or PAL.zloto) o:m(1, 0, 4, 3, 1.6, .8, PAL.zloto)
	return R.duszek(o, { prog = .5 })
end
local function sardynkaS(f)
	local o = R.model(24, 1.3)
	o:m(0, 0, 0, 10, 8, 1.4, PAL.piasek) o:m(0, 0, 2, 9, 2.6, 5, f % 2 == 0 and PAL.zloto or PAL.blyskj) o:m(-5, 0, 2.6, 2.4, 2.2, 3.8, PAL.zloto) o:m(5.6, 0, 2, 2, 1.4, 5.4, PAL.zlotoc) o:m(0, 0, 7, 4, 1, 1.6, PAL.zlotoc) for q = -1, 1, 2 do o:m(-4, q * 1.5, 4.6, 1.2, .4, 1.2, PAL.tusz) end
	return R.duszek(o, { prog = .5 })
end
local function zabS(f)
	local o = R.model(24, 1.3)
	o:m(0, 0, 0, 8, 6, 1, f % 2 == 0 and PAL.zloto or PAL.zlotoc) o:m(0, 0, 1, 1.4, 1.4, 3, PAL.papier) o:m(0, 0, 3.4, 2.8, 2.6, 4, PAL.papier) o:m(0, 0, 7, 4.4, 3.8, 4, PAL.papier) o:m(0, 0, 10.8, 5.4, 4.4, 3, PAL.sylw)
	return R.duszek(o, { prog = .5 })
end
local function lampion(f)
	local o = R.model(20, 1)
	o:m(0, 0, 0, 6, 6, 1.6, PAL.zlotoc) o:m(0, 0, 1.6, 4.6, 4.6, 5.4, f % 2 == 0 and PAL.blyskj or PAL.zloto) for q = -1, 1, 2 do o:m(q * 2.4, -2.4, 1.6, .8, .8, 5.4, PAL.skora) o:m(q * 2.4, 2.4, 1.6, .8, .8, 5.4, PAL.skora) end o:m(0, 0, 7, 6.4, 6.4, 1.4, PAL.czer) o:m(0, 0, 8.4, 3, 3, 1.6, PAL.czerc)
	return R.duszek(o, { prog = .5 })
end

-- rupiecie do rozbicia: 1 beczka, 2 skrzynka, 3 worek śmieci. Nie zatrzymują kotka: pękają, gdy w nie wbiegnie albo uderzy.
local function rupiec(typ, f)
	local o = R.model(typ == 2 and f * 7 - 7 or 0, 1.05)
	if typ == 1 then
		local a = ({ PAL.kosz, PAL.ceglac, PAL.kamizelka })[f]
		for _, q in { { 15, 8 }, { 8, 15 }, { 12.4, 12.4 } } do o:m(0, 0, 0, q[1], q[2], 19, a) end
		for _, z in { 3.4, 13.4 } do for _, q in { { 16.2, 8.8 }, { 8.8, 16.2 }, { 13.4, 13.4 } } do o:m(0, 0, z, q[1], q[2], 1.8, PAL.latarnia) end end
		o:m(0, 0, 19, 9, 9, .6, f == 2 and PAL.szlam or PAL.latarnia)
	elseif typ == 4 then -- stos opon
		for i = 0, f do for _, q in { { 17, 8 }, { 8, 17 }, { 13.6, 13.6 } } do o:m((i * f) % 3 - 1, (i * 2) % 3 - 1, i * 5, q[1], q[2], 4.8, PAL.latarnia) end end
		for _, q in { { 8, 4 }, { 4, 8 }, { 6, 6 } } do o:m((f * f) % 3 - 1, (f * 2) % 3 - 1, f * 5 + 4.8, q[1], q[2], .2, PAL.tusz) end
	elseif typ == 5 then -- waza
		local a, b = ({ PAL.ceglaj, PAL.niebj, PAL.guzik })[f], ({ PAL.tusz, PAL.papier, PAL.zloto })[f]
		local function kr(z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(0, 0, z, q[1] * r, q[2] * r, h, k) end end
		kr(0, 8, 1.6, a) kr(1.6, 11, 2.4, a) kr(4, 13.4, 5, a) kr(5.4, 13.8, 2, b) kr(9, 11, 2, a) kr(11, 6.4, 2.6, a) kr(13.6, 9.4, 1.6, b)
	elseif typ == 6 then -- popiersie kota na postumencie
		o:m(0, 0, 0, 12, 12, 2, PAL.mrokj) o:m(0, 0, 2, 9.4, 9.4, 9, PAL.skala) o:m(0, 0, 11, 11.4, 11.4, 1.6, PAL.skalaj)
		o:m(0, 0, 12.6, 6, 4.4, 3, PAL.krem) o:m(0, 0, 15.4, 9, 8, 7, PAL.papier) for q = -1, 1, 2 do o:m(q * 3, .4, 22.2, 2.4, 2.2, 2.8, PAL.papier) o:m(q * 2, -4.2, 18.6, 1.4, .4, 1.6, PAL.sylw) end
		if f == 2 then o:m(0, -4.4, 16.4, 7, .6, 1.2, PAL.sylw) elseif f == 3 then o:m(0, 0, 21.6, 10, 9, 1.4, PAL.zloto) end
	elseif typ == 2 then
		o:m(0, 0, 0, 15, 15, 14, PAL.skrzynia)
		for _, z in { 0, 11.6 } do o:m(0, 0, z, 16.2, 16.2, 2.6, PAL.wieko) end
		for _, q in { { -1, -1 }, { 1, -1 }, { 1, 1 } } do o:m(q[1] * 6.8, q[2] * 6.8, 2, 2.6, 2.6, 10, PAL.wieko) end
	else
		o:m(0, 0, 0, 14, 12, 7, PAL.latarnia) o:m(.6 * f, 0, 7, 10.4, 9, 3.4, PAL.latarnia) o:m(0, 0, 10.4, 4, 4, 3, PAL.mrokj)
	end
	return R.duszek(o, { prog = .5 })
end
local KOLR = { { PAL.kosz, PAL.latarnia, PAL.kamizelka }, { PAL.skrzynia, PAL.wieko, PAL.wieko }, { PAL.latarnia, PAL.papier, PAL.karton }, { PAL.latarnia, PAL.mrokj, PAL.olej }, { PAL.ceglaj, PAL.niebj, PAL.papier }, { PAL.papier, PAL.krem, PAL.skala } }

-- ---------- napisy ----------
local ban = nil -- duży napis na środku: { t, pod, k, c }
local pot = nil -- napis, który czeka, aż skończy się poprzedni
function Ka.baner(t, pod, k) ban = { t = 0, n = t, pod = pod, k = k or PAP } end
function Ka.potem(t, pod, k) pot = { t, pod, k } end
function Ka.napis(t, k) Ka.baner(t, nil, k) end -- krótka podpowiedź bossa
local function napis(t, k) G.napis(t, k) end

-- ---------- nagrody ----------
function Ka.styl(ile) return Rz.nowy(Rz.STYL[g:NextInteger(1, #Rz.STYL)], ile or 1) end
local function rzuc(it, x, y) Lu.upusc(it, x, y) end
local function lup(o, bogata)
	rzuc(Rz.los(bogata and 6 or 2, G.luck()), o.x, o.y - 1.2)
	if bogata then rzuc(Ka.styl(1), o.x, o.y - 1.2) end
	G.daj((bogata and 160 or 60) * POZ[O.gdzie].nr, 0)
	napis(`+{(bogata and 160 or 60) * POZ[O.gdzie].nr} GOLD`, c(PAL.zloto))
end
local function otworzSkrzynie(o)
	if o.otw then return end
	o.otw, o.t0 = true, G.czas()
	if o.klucz then Ka.st.skrz[o.klucz] = true Ka.wersja += 1 end
	o.tab = nil
	G.dzwiek("lup" .. (o.uk and 4 or 2)) G.wstrzas(o.uk and 4 or 2)
	G.krag(o.x, o.y, o.uk and 3 or 2, .4)
	for _ = 1, o.uk and 26 or 12 do G.kostka(o.x, o.y, 1, ({ PAL.zloto, PAL.blyskj, PAL.papier })[g:NextInteger(1, 3)], 5) end
	if o.uk then Ka.baner("SECRET FOUND", nil, c(PAL.zloto)) end
	if o.boss then
		rzuc(Rz.los(6, G.luck() + 40), o.x, o.y - 1.6)
		rzuc(Rz.nowy(Rz.odmiana(({ "miecz", "dlugi", "luk", "rozdzka" })[g:NextInteger(1, 4)]), o.pierw and 4 or 3), o.x, o.y - 1.6)
		rzuc(Ka.styl(1), o.x, o.y - 1.6) rzuc(Rz.nowy("wl4", 1), o.x, o.y - 1.6)
		G.daj(900, 0) napis("+900 GOLD", c(PAL.zloto))
	else lup(o, o.uk) end
end

-- ---------- co stoi na poziomie ----------
local OBI = {} -- obiekty poziomu, te same tabele, które dostaje Miejsca
local MOWA = {
	kanal1 = {
		kot = "hydraulik", n = "RUSTY",
		nowe = "Rats chewed my pipes!\nSmash both NESTS up here\nand I'll pay you well.", ma = "Nests are piles of trash.\nThey spit out rats\nuntil you smash them.", gotowe = "Blessed silence!\nTake this. And psst:\nroom up north has a chest.", koniec = "Pipes are happy.\nI am happy.",
		ile = function() return Ka.st.gn or 0 end, trzeba = 2, zl = 260, exp = 90, nag = "butys", jak = 2,
	},
	kanal2 = {
		kot = "rybak", n = "OLD FINN",
		nowe = "Slingshot rats took\nmy lucky lantern.\nEast side. Fetch it?", ma = "Follow the green water\nto the east.\nMy lantern still glows.", gotowe = "My lantern! Here.\nA hollow wall hides\nnear the north room...", koniec = "Fish bite better\nwith a lantern.",
		ile = function() return Ka.st.lat and 1 or 0 end, trzeba = 1, zl = 420, exp = 200,
		rzecz = { k = "lat", tab = "FINN'S LANTERN", n = "LANTERN FOUND", m = lampion }, nag = "amus", jak = 3,
	},
	zlom1 = {
		kot = "sparky", n = "SPARKY",
		nowe = "That big dog buried\nmy golden wrench!\nIt's in the north yard.", ma = "Go north, past the cars.\nMind the crows. They dive\nwhere the red circle is.", gotowe = "My wrench! You legend.\nPsst: one car wall is hollow,\nnorth of the dumpster yard.", koniec = "With this wrench\nI can fix anything.\nExcept Brutus.",
		ile = function() return Ka.st.klu and 1 or 0 end, trzeba = 1, zl = 650, exp = 320,
		rzecz = { k = "klu", tab = "GOLDEN WRENCH", n = "WRENCH FOUND", m = kluczS }, nag = "piere", jak = 3,
	},
	zlom2 = {
		kot = "bolt", n = "BOLT",
		nowe = "The presses won't stop!\nThose raccoons took\nthe BIG RED BUTTON.", ma = "Try the south-west yard.\nAnd hey: presses squash\nraccoons too. Hee hee.", gotowe = "Click! ...still running.\nOh well. Psst: a wall is\nhollow in the south yard.", koniec = "Click. Click. Click.\nNope.",
		ile = function() return Ka.st.guz and 1 or 0 end, trzeba = 1, zl = 750, exp = 380,
		rzecz = { k = "guz", tab = "BIG RED BUTTON", n = "BUTTON FOUND", m = guzikS }, nag = "spodnies", jak = 3,
	},
	zlom3 = {
		kot = "otis", n = "OTIS",
		nowe = "I left the keys in\nmy crane for ONE minute.\nNow he drives himself!", ma = "The keys flew off\nto the north-east.\nHe pulls everything. Duck!", gotowe = "My keys! Now knock him\nout. Psst: the wall east\nof the middle yard is hollow.", koniec = "Next time:\nhandbrake.",
		ile = function() return Ka.st.kluc and 1 or 0 end, trzeba = 1, zl = 850, exp = 430,
		rzecz = { k = "kluc", tab = "CRANE KEYS", n = "KEYS FOUND", m = kluczeS }, nag = "reces", jak = 3,
	},
	muzeum1 = {
		kot = "straznik", n = "NAPS",
		nowe = "I am the night guard.\nI fell asleep, and now\nthe helmets are WALKING.", ma = "My flashlight is somewhere\nin these halls. Find it\nand I'll guard... again.", gotowe = "Light! Thank you, kitty.\nPsst: one wall here\nsounds hollow. Knock knock.", koniec = "I'm awake. Totally.\nZzz... awake.",
		ile = function() return Ka.st.lat2 and 1 or 0 end, trzeba = 1, zl = 900, exp = 480,
		rzecz = { k = "lat2", tab = "NAPS'S FLASHLIGHT", n = "FLASHLIGHT FOUND", m = latarkaS }, nag = "helms", jak = 3,
	},
	muzeum2 = {
		kot = "archeo", n = "DR. DIGBY",
		nowe = "The Golden Sardine is gone!\nPurramses fed on it\nfor 3000 years. Find it!", ma = "Look for a golden glow\nin the sand. And ROLL\nif bandages catch you!", gotowe = "It still smells fishy.\nWonderful! Take this,\nit was in a mummy's pocket.", koniec = "History is just gossip\nwith more dust.",
		ile = function() return Ka.st.sard and 1 or 0 end, trzeba = 1, zl = 1200, exp = 700,
		rzecz = { k = "sard", tab = "GOLDEN SARDINE", n = "SARDINE FOUND", m = sardynkaS }, nag = "amus", jak = 4,
	},
	muzeum3 = {
		kot = "prof", n = "PROF. FOSSIL",
		nowe = "My T-Rex stood up\nand walked out of class!\nI need his missing tooth.", ma = "The tooth is as long\nas your tail. The raptors\nplay fetch with it.", gotowe = "Now he can smile again!\nLure him into a wall.\nHe gets very dizzy.", koniec = "Bones never lie.\nThey do bite, though.",
		ile = function() return Ka.st.zab and 1 or 0 end, trzeba = 1, zl = 1600, exp = 1000,
		rzecz = { k = "zab", tab = "T-REX TOOTH", n = "TOOTH FOUND", m = zabS }, nag = "zbrojas", jak = 4,
	},
}
for _, n in Las.N do MOWA[n] = Las.L[n].MOWA end
local function stanZad(n)
	local z, m = Ka.st.zad[n], MOWA[n]
	if z == "koniec" then return nil end
	if not z then return "nowe" end
	return m.ile() >= m.trzeba and "gotowe" or "ma"
end
local function rozmowa(n)
	local m, s = MOWA[n], stanZad(n)
	if s == "nowe" then Ka.st.zad[n] = "ma" G.dzwiek("kartka", 1.2) Ka.wersja += 1 return m.nowe
	elseif s == "gotowe" then
		Ka.st.zad[n] = "koniec" Ka.wersja += 1
		local xp = Ka.expZad(n) G.daj(m.zl, xp) napis(`+{m.zl} GOLD  +{xp} EXP`, c(PAL.zloto)) G.dzwiek("poziom", .6, 1.1) G.dzwiek("kasa")
		rzuc(Rz.nowy(Rz.odmiana(m.nag), m.jak), kot.x, kot.y)
		Ka.odchodzi = n -- zaraz się spakuje i przeprowadzi do bazy (Zlecenia.luau)
		return m.gotowe
	end
	return s == "ma" and m.ma or m.koniec
end
local function zamkniete(n) return not Ka.st.mini[n] end
local PRAS = 5.2 -- co ile sekund uderza prasa
local gra = game:GetService("RunService"):IsRunning()
local function zegar() return gra and workspace:GetServerTimeNow() or G.czas() end -- wspólny czas, żeby u wszystkich graczy prasy biły naraz
local SALA = {} -- [poziom] = { nr = pomieszczenie bossa, kr = kawałki krat, zam = zamknięta, e = jak wysoko stoi 0..1, pusto = od ilu sekund nie ma w środku żywego kota }
local dodajKraty
local function dalejN(n) return POZ[n].muz and "NEXT HALL" or POZ[n].zlom and "NEXT YARD" or "GO DEEPER" end
Ka.dalejN = dalejN
local function buduj(n)
	local p, l = POZ[n], {}
	Zj.zapomnij(n)
	OBI[n] = l
	for j, w in Pz[n] do
		if type(j) ~= "number" then continue end
		for i = 0, #w - 1 do
			local z = w:sub(i + 1, i + 1)
			z = p.zn and p.zn[z] or z
			if z == " " or z == "." or z == "~" or z == "=" or z == "," or z == "E" or z == "A" or z == "h" then continue end -- E, A, h stawia Skarby.luau
			local x, y = srodek(n, i, j - 1)
			local q = (j - 1) * 1000 + i
			local function dod(o) o.id, o.x, o.y, o.z, o.q = `{n}{i}_{j}`, x, y, o.z or 0, q table.insert(l, o) return o end
			if z == "S" then
				dod({ st = { x + .4, y - .4 }, tab = p.nora and "BACK OUT" or p.wroc and ((p.muz or p.zlom) and "BACK" or "UP") or Sf.doBazy(n), ik = "dom", kol = PAL.nieb, wz = 5.4, z = 0, rys = false, gdy = function()
					if p.nora then No.wyjdz(n, x, y) return end
					if p.wroc then local X, Y = gdzie(p.wroc, "X") Mi.START[p.wroc] = { X, Y - 2.6 } end
					G.podroz(p.wroc or Sf.baza(n))
				end })
			elseif z == "X" then
				dod({ st = { x, y - 2 }, tab = zamkniete(n) and "LOCKED" or dalejN(n), ik = "dom", kol = PAL.czer, wz = 2.6, wlaz = true,
					rys = function(cz) local ot = not zamkniete(n) return pam(ot and "wl" .. floor(cz * 3) % 2 or "wl", wlaz, ot, floor(cz * 3) % 2 * 2) end,
					gdy = function()
						if zamkniete(n) then G.dzwiek("nie") Ka.baner(`DEFEAT {Be.T[p.mini].n}`, p.muz and "to open the next hall" or p.zlom and "to open the next yard" or "to open the way down", c(PAL.czerj)) return end
						local X, Y = gdzie(p.dalej, "S") Mi.START[p.dalej] = { X + .8, Y - .6 }
						if p.muz then Ka.st.muz = max(Ka.st.muz or 1, p.muz + 1) elseif p.zlom then Ka.st.zlo = max(Ka.st.zlo or 1, p.zlom + 1) else Ka.st.naj = max(Ka.st.naj, POZ[p.dalej].nr) end Ka.wersja += 1
						G.zejdz(p.dalej, x, y)
					end })
			elseif z == "C" or z == "H" then
				local uk = z == "H"
				local kl = not p.las and not p.nora and `{n}{i}_{j}` or nil -- w lesie układ jest co wyprawę inny, więc skrzynie też są nowe
				dod({ st = { x, y - 1.6 }, tab = uk and "SECRET CHEST" or "CHEST", ik = "karton", kol = uk and PAL.rzad4 or PAL.karton, wz = 2.4, blok = true, skrz = true, uk = uk, klucz = kl, otw = kl ~= nil and Ka.st.skrz[kl] or false,
					rys = function(cz, o) return pam(`sk{o.uk}{o.otw and min(4, floor((G.czas() - (o.t0 or -9)) * 14)) or 0}{p.las and n}`, p.las and Las.co(n, "skrzynia") or skrzynia, o.otw and min(4, floor((G.czas() - (o.t0 or -9)) * 14)) or 0, o.uk) end, gdy = otworzSkrzynie })
				if l[#l].otw then l[#l].tab = nil end
			elseif z == "Q" then
				local m = MOWA[n]
				if not m then continue end
				-- postój widać z daleka: koc, tobołek i latarnia; kot, który przeniósł się do bazy, już tu nie stoi
				table.insert(l, { id = "postoj" .. n, ozd = true, x = x - .3, y = y + 1.1, z = 0, q = q, rys = function(cz) return Dr.rys("postoj", floor(cz * 3) % 2) end })
				if stanZad(n) == nil then continue end
				dod({ kto = n, kot = m.kot, rot = 45, st = { x + 1.2, y - 1.8 }, tab = m.n, ik = "zadanie", kol = PAL.zlotoc, wz = 3.9, stan = function() return stanZad(n) end, mowi = function() return rozmowa(n) end })
			elseif z == "k" then
				local q_ = MOWA[n] and MOWA[n].rzecz
				if q_ and not Ka.st[q_.k] then dod({ st = { x, y - .6 }, wez = true, tab = q_.tab, ik = "zadanie", kol = PAL.zloto, wz = 2, rys = function(cz) return pam(q_.k .. floor(cz * 3) % 2, q_.m, floor(cz * 3) % 2) end, gdy = function(o)
					Ka.st[q_.k] = true o.nie = true G.dzwiek("wez") G.dzwiek("poziom", .5, 1.3) napis(q_.n, c(PAL.zloto)) Ka.wersja += 1
				end }) end
			elseif z == "P" then
				-- prasa: rama stoi zawsze, młot wali co kilka sekund; sąsiednie prasy uderzają jedna po drugiej
				dod({ pras = true, x0 = x, h = 6, faza = (i * 1.7 + (j - 1) * .75) % PRAS, rys = function(_, o_) return pam("pra" .. o_.h, Zd.prasa, o_.h) end })
			elseif z == "L" then
				local o = dod({ st = { x, y }, wz = 3, mur = true, u = 0, pion = znak(n, i - 1, j - 1) == " ", rys = function(_, q_) return pam(`mu{q_.u}{q_.pion}{p.zlom and "z" or p.muz or n}`, p.las and Las.co(n, "murek") or murek, q_.u, q_.pion, p.zlom and 1 or p.mur) end })
				o.drzwi = { floor((x + 85) * 2) - 4, floor((y + 85) * 2) - 4 }
			elseif p.las and p.las > 5 and Zj.ZN[z] then Zj.znak(n, z, x, y, dod)
			elseif p.kto and p.kto[z] then
				local l_ = p.kto[z]:split(" ")
				for k, ty in l_ do local a = k * 2 * pi / #l_ + i G.nowy(ty, x + (#l_ > 1 and cos(a) * 1.7 or 0), y + (#l_ > 1 and sin(a) * 1.7 or 0), p.mo) end
			elseif p.zlom and (z == "r" or z == "p" or z == "b" or z == "o" or z == "N") then
				if z == "r" then for k = 0, 2 do local a = k * 2.1 + i G.nowy("szop", x + cos(a) * 1.7, y + sin(a) * 1.7, p.mo) end
				elseif z == "p" then G.nowy("wrona", x - 1.5, y, p.mo) G.nowy("wrona", x + 1.5, y + 1, p.mo)
				elseif z == "b" then G.nowy("pies", x, y, p.mo) G.nowy("szop", x + 2, y - 1, p.mo)
				elseif z == "o" then G.nowy("opona", x - 1.3, y, p.mo) G.nowy("opona", x + 1.6, y + 1, p.mo)
				else G.nowy("kontener", x, y, p.mo) end
			elseif z == "r" then for k = 0, p.nr == 1 and 1 or 2 do local a = k * 2.3 + i G.nowy("szczur", x + cos(a) * 1.5, y + sin(a) * 1.5, p.mo) end
			elseif z == "p" then G.nowy("proca", x, y, p.mo) G.nowy("szczur", x + 1.4, y - 1.2, p.mo) if p.nr ~= 1 then G.nowy("proca", x - 1.6, y + 1, p.mo) end
			elseif z == "b" then G.nowy("osilek", x, y, p.mo) if p.nr ~= 1 then G.nowy("szczur", x + 2, y - 1, p.mo) G.nowy("szczur", x - 2, y - 1, p.mo) end
			elseif z == "o" then G.nowy("szlam", x, y, p.mo)
			elseif z == "N" then G.nowy("gniazdo", x, y, p.mo)
			elseif z == "M" or z == "B" then
				local b = G.nowy(p.mini, x, y, p.mo)
				b.czeka, b.ukr = true, true
			end
		end
	end
	dodajKraty(n, l)
	Zj.koniec(n, l)
	local t = { srodek = srodek, znak = znak, pok = Ka.pok(n), szlak = function(i, j, r) return Lo.naSzlaku(Pz[n], i, j, r) end }
	if not p.nora then Las.hak(n, "buduj", n, l, t) end
	Sk.buduj(n, l, t)
	t.boss = SALA[n] and SALA[n].nr
	if not p.nora then require(script.Parent.Drapaki).buduj(n, l, t) end
	-- rupiecie stoją pod murami, po jednym do trzech, zawsze w tych samych miejscach
	local gs = Random.new(p.nr * 77)
	local function mur(i, j) local z = znak(n, i, j) return z == " " end
	for j = 0, #Pz[n] - 1 do for i = 0, #Pz[n][j + 1] - 1 do
		if znak(n, i, j) == "." and gs:NextNumber() < .2 then
			local dx = mur(i - 1, j) and -1 or mur(i + 1, j) and 1 or 0
			local dy = mur(i, j - 1) and 1 or mur(i, j + 1) and -1 or 0
			if dx ~= 0 or dy ~= 0 then
				local x, y = srodek(n, i, j)
				for k = 1, gs:NextInteger(1, 3) do
					local typ = (p.las and Las.co(n, "RUP") or p.zlom and { 4, 4, 1, 2, 4 } or p.muz and { 5, 5, 6, 5, 2 } or { 1, 1, 2, 2, 3 })[gs:NextInteger(1, 5)]
					local f = gs:NextInteger(1, 3)
					local a = (k - 1) * 1.5 - .8
					table.insert(l, { id = `ru{i}_{j}_{k}`, rup = typ, q = j * 1000 + i, z = 0, x = x + (dx ~= 0 and dx * gs:NextNumber(.7, 1) or a), y = y + (dy ~= 0 and dy * gs:NextNumber(.7, 1) or a),
						rys = function() return pam(`rup{typ}{f}{p.las and n}`, p.las and Las.co(n, "rupiec") or rupiec, typ, f) end })
				end
			end
		end
	end end
	No.wejscie(n, l, t)
	Mi.dodaj(n, l)
end
local function rozbij(o, dx, dy)
	o.nie = true
	G.dzwiek(o.rup == 3 and "pyk" or "rozpad", .55, 1.45 + g:NextNumber() * .3)
	for _ = 1, 9 do G.kostka(o.x + g:NextNumber(-.4, .4), o.y + g:NextNumber(-.4, .4), g:NextNumber(.2, 1.2), (POZ[O.gdzie].las and Las.co(O.gdzie, "RUPKOL") or KOLR)[o.rup][g:NextInteger(1, 3)], 5) end
	if g:NextNumber() < .3 then G.monety(o.x, o.y, g:NextInteger(1, 4) + POZ[O.gdzie].nr) end
end
local function zastaw(o, v)
	-- mur blokuje przejście, dopóki stoi
	for a = 0, 7 do for b = 0, 7 do local i, j = o.drzwi[1] + a, o.drzwi[2] + b buffer.writeu8(O.kolizje, j * 340 + i, v) end end
	Ka.wersjaT = (Ka.wersjaT or 0) + 1 -- drogi potworów liczą się od nowa
end
local bylo = {}
function Ka.byla(n) return bylo[n] end
-- wołane po każdym wejściu na planszę
function Ka.wejdz(n)
	ban = nil
	if SALA[n] and SALA[n].zam then Ka.kraty(n, false) end
	if not POZ[n] then return end
	require(script.Parent.Odnowa).wejdz(n)
	Ka.krat, Ka.boss = nil, nil
	if not bylo[n] then
		bylo[n] = true
		buduj(n)
		wycen(n, G.wrogowie)
		El.rozstaw(G.wrogowie, n ~= "kanal1" and max(1.05, POZ[n].mo), Mi.START[n][1], Mi.START[n][2])
		for _, o in OBI[n] do if o.mur then zastaw(o, 2) end end
	end
	for _, o in OBI[n] do if o.wlaz then o.tab = zamkniete(n) and "LOCKED" or dalejN(n) elseif o.rup then o.nie = nil end end
	Sk.wejdz(n)
end

-- ---------- odkrywanie: całe pomieszczenie zapala się, gdy kotek do niego wejdzie, a sąsiednie widać w półmroku ----------
local POK = {} -- [poziom] = { nr[kratka] = numer pomieszczenia, kr[numer] = kratki, sas[numer] = sąsiednie pomieszczenia }
local ZN = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJ"
local function polany(n)
	local q = { nr = {}, kr = {}, sas = {} }
	for j, w in Pz[n].pok do for i = 0, #w - 1 do
		local k = ZN:find(w:sub(i + 1, i + 1), 1, true)
		if k then q.nr[(j - 1) * 1000 + i] = k q.kr[k] = q.kr[k] or {} table.insert(q.kr[k], (j - 1) * 1000 + i) end
	end end
	for r, k in q.nr do for _, d in { 1, -1, 1000, -1000 } do local s = q.nr[r + d] if s and s ~= k then q.sas[k] = q.sas[k] or {} q.sas[k][s] = r end end end
	POK[n] = q
end
for n in POZ do polany(n) end
function Ka.pok(n) return POK[n] end
-- ---------- sala bossa: krata zamyka się za kotkiem i opada dopiero po walce ----------
-- Każdy gracz liczy to sam z tego, co i tak wie: czy boss się obudził i gdzie są koty. Kto przybiegnie później, przeciśnie się między prętami do środka, ale już nie wyjdzie.
local function salaBossa(n)
	for j, w in Pz[n] do
		local i = type(j) == "number" and w:find("[MB]")
		if i then SALA[n] = { nr = POK[n].nr[(j - 1) * 1000 + i - 1], kr = {}, zam = false, e = 0, pusto = 9 } end
	end
end
for n in POZ do salaBossa(n) end
local function wSali(n, x, y) local i, j = kratka(n, x, y) return POK[n].nr[j * 1000 + i] == SALA[n].nr end
-- z zapasem: kto dociśnięty odrzutem stoi na samej linii kraty, dalej jest w środku. Bez tego krata się otwierała, a boss wracał spać
local function wSaliZ(n, x, y) return wSali(n, x, y) or wSali(n, x - .3, y) or wSali(n, x + .3, y) or wSali(n, x, y - .3) or wSali(n, x, y + .3) end
function dodajKraty(n, l)
	local s = SALA[n]
	if not s then return end
	local styl = POZ[n].las and n or POZ[n].zlom and 2 or POZ[n].muz and 3 or 1
	local kra = POZ[n].las and Las.co(n, "krata")
	for _, q in POK[n].kr[s.nr] do
		for _, d in { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } } do
			local i, j = q % 1000 + d[1], q // 1000 + d[2]
			local b = j * 1000 + i
			if POK[n].nr[b] and POK[n].nr[b] ~= s.nr and znak(n, i, j) ~= " " then
				-- krata stoi w wejściu, tuż przy sali; układ liczy wiersze w dół, a świat w górę
				local x, y = srodek(n, i, j)
				x, y = x - d[1] * 1.5, y + d[2] * 1.5
				for k = -1.5, 1.5 do
					local X, Y = x + (d[2] ~= 0 and k or 0), y + (d[1] ~= 0 and k or 0)
					-- przed = sala jest za kratą, więc pręty mają zasłaniać tego, kto stoi w środku
					local o = { id = `kr{q}_{b}_{k}`, krata = true, q = b, x = X, y = Y, x0 = X, y0 = Y, przed = d[1] + d[2] > 0, z = 0, f = 0, ukr = true, pierw = k == -.5, zaMurem = znak(n, i, j) == "L",
						rys = function(_, o_) if kra then return pam(`kra{styl}{d[2] ~= 0}{o_.f}{k == -.5}`, kra, o_.f, d[2] ~= 0, k == -.5) end return pam(`kra{styl}{d[2] ~= 0}{o_.f}{k == -.5}`, krata, o_.f, d[2] ~= 0, styl, k == -.5) end }
					table.insert(l, o) table.insert(s.kr, o)
				end
			end
		end
	end
end
-- przez kratę nie przejdzie nikt oprócz kotka, który dopiero wchodzi (kot.przez); 4 = krata, 0 = wolne
function Ka.kraty(n, zam)
	local s = SALA[n]
	s.zam = zam
	for _, o in s.kr do
		local i0, j0 = floor((o.x0 + 85) * 2), floor((o.y0 + 85) * 2)
		for a = -2, 1 do for b = -2, 1 do
			local i, j = i0 + a, j0 + b
			-- kawałek ma klocek na klocek
			if abs((i + .5) / 2 - 85 - o.x0) < .51 and abs((j + .5) / 2 - 85 - o.y0) < .51 then local k = j * 340 + i local v = buffer.readu8(O.kolizje, k) if zam and v == 0 then buffer.writeu8(O.kolizje, k, 4) elseif not zam and v == 4 then buffer.writeu8(O.kolizje, k, 0) end end
		end end
	end
	Ka.wersjaT = (Ka.wersjaT or 0) + 1
end
-- próby bossów (Ustawienia.luau): najpierw boss staje się znowu niepokonany, a po odnowieniu krainy kotek dostaje miejsce tuż przed wejściem do jego sali. W piramidzie staje przed bramą z trzema kryształami w łapkach
function Ka.znowu(n) Ka.st.mini[n] = nil if n == "pus5" then for i = 1, 3 do Ka.st["p5k" .. i], Ka.st["p5w" .. i] = true, nil end end end
function Ka.podSala(n)
	local s = SALA[n]
	if not s then return end
	for _, o in Ka.rzeczy(n) do if o.brama and not o.otw then return o.st[1], o.st[2] end end
	local naj = nil
	for _, o in s.kr do if o.pierw and (not naj or naj.zaMurem and not o.zaMurem) then naj = o end end
	if naj then return srodek(n, naj.q % 1000, naj.q // 1000) end
end
-- sala bossa dla ataków na całą arenę (Bestie.luau): p = punkty wolnej podłogi, wol = te, wokół których jest dość miejsca na bezpieczny krążek, pole = powierzchnia
function Be.sala()
	local n = O.gdzie
	local s = SALA[n]
	if not s or not s.nr then return nil end
	if not s.cala then
		local p, wol = {}, {}
		for _, q in POK[n].kr[s.nr] do
			local x0, y0 = srodek(n, q % 1000, q // 1000)
			for a = -1, 1, 2 do for b = -1, 1, 2 do
				local x, y = x0 + a, y0 + b
				if not G.zajete(x, y) then
					table.insert(p, { x = x, y = y })
					local ok = true
					for i = 0, 7 do local u, v = math.cos(i * math.pi / 4) * 2.3, math.sin(i * math.pi / 4) * 2.3 if not wSali(n, x + u, y + v) or G.zajete(x + u, y + v) or G.zajete(x + u * 1.6, y + v * 1.6) then ok = false break end end
					if ok then table.insert(wol, p[#p]) end
				end
			end end
		end
		s.cala = { p = p, wol = wol, pole = #p * 4 }
	end
	return s.cala
end
function Be.wSali(x, y) local s = SALA[O.gdzie] return s == nil or s.nr == nil or wSaliZ(O.gdzie, x, y) end
function Ka.zamknieta() local s = SALA[O.gdzie] return s ~= nil and s.zam end
-- czy między tymi dwoma miejscami stoi zamknięta krata
function Ka.odciety(x, y, x1, y1) local n = O.gdzie local s = SALA[n] return s ~= nil and s.zam and wSaliZ(n, x, y) ~= wSaliZ(n, x1, y1) end
-- skok i doskok nie wyniosą kotka z zamkniętej sali
function Ka.wewnatrz(x, y)
	local n = O.gdzie
	local s = SALA[n]
	if not s or not s.zam or kot.przez or wSali(n, x, y) then return x, y end
	local dx, dy = x - kot.x, y - kot.y
	local ile = math.ceil(sqrt(dx * dx + dy * dy) / .4)
	local X, Y = kot.x, kot.y
	for i = 1, ile do local a, b = kot.x + dx * i / ile, kot.y + dy * i / ile if not wSali(n, a, b) then break end if not G.zajete(a, b) then X, Y = a, b end end
	return X, Y
end
local function krokSali(n, dt)
	local s = SALA[n]
	if not s then return end
	local b = nil
	for _, w in G.wrogowie do if w.bt and w.bt.boss and w.hp > 0 and not w.czeka and (w.bt.pierw or w.typ) == POZ[n].mini then b = w end end
	if b then Ka.boss = b end
	local ja = wSali(n, kot.x, kot.y) or s.zam and not kot.przez and wSaliZ(n, kot.x, kot.y)
	local kto = ja and kot.hp > 0
	-- położenie innych kotów jest zgadywane z ich pędu, więc kto pcha się na kratę, bywa pół klocka za nią
	local function wSrodku(x, y) return wSali(n, x, y) or s.zam and (wSali(n, x - 1.4, y) or wSali(n, x + 1.4, y) or wSali(n, x, y - 1.4) or wSali(n, x, y + 1.4)) end
	for _, k in G.inni do if k.gotowy and k.hp > 0 and wSrodku(k.x, k.y) then kto = true end end
	s.pusto = kto and 0 or s.pusto + dt
	local zam = b ~= nil and s.pusto < 1.2
	if zam ~= s.zam or zam and s.mur ~= Ka.murow then
		if zam ~= s.zam then
			local o = s.kr[1]
			for _, q in s.kr do if (q.x - kot.x) ^ 2 + (q.y - kot.y) ^ 2 < (o.x - kot.x) ^ 2 + (o.y - kot.y) ^ 2 then o = q end end
			local v = math.clamp(1.3 - sqrt((o.x - kot.x) ^ 2 + (o.y - kot.y) ^ 2) / 34, 0, 1)
			if v > 0 then
				if zam then G.dzwiek("rzmetal", v, .6) G.dzwiek("wielkie", v * .8, 1.2) G.wstrzas(6 * v) else G.dzwiek("rzmetal", v * .7, .5) end
				for _, q in s.kr do for _ = 1, 3 do G.kostka(q.x + g:NextNumber(-.8, .8), q.y + g:NextNumber(-.8, .8), .2, ({ PAL.skala, PAL.stal, PAL.piasek })[g:NextInteger(1, 3)], zam and 6 or 3) end end
			end
			if zam and ja and kot.hp > 0 then napis("NO WAY BACK!", c(PAL.czerj)) end
			-- kogo krata zastała w przejściu, ten staje obok
			if zam and not G.gosc() then for _, w in G.wrogowie do if w.hp > 0 and not w.czeka then for _, q in s.kr do if abs(w.x - q.x) < 1.3 and abs(w.y - q.y) < 1.3 then w.x, w.y = G.wolne(w.x, w.y) break end end end end end
		end
		s.mur = Ka.murow
		Ka.kraty(n, zam)
	end
	s.e = zam and min(1, s.e + dt * 4) or max(0, s.e - dt * 1.6)
	for _, o in s.kr do
		-- bliżej widza, a o tyle samo wyżej: na ekranie to samo miejsce, ale rysuje się później
		local b = o.przed and ja and s.e > 0 and .7 or 0
		o.x, o.y, o.z = o.x0 + b, o.y0 - b, b * 2 * R.KY / R.KZ
		o.f = floor(s.e * 6 + .5) o.ukr = not O.mgla[n].odk[o.q] or o.zaMurem and Ka.mur(n, o.q)
	end
	-- wchodzić wolno zawsze, wychodzić nie
	local byl = kot.przez
	kot.przez = not (zam and ja)
	if byl and not kot.przez and s.e >= 1 and kot.hp > 0 then G.dzwiek("rzmetal", .7, 1.2) napis("NO WAY BACK!", c(PAL.czerj)) end
	-- ktoś walczy w środku, a ten kotek stoi przed kratą
	if zam and not ja and kot.hp > 0 and G.czas() - (s.pod or -99) > 9 then
		for _, o in s.kr do if (o.x - kot.x) ^ 2 + (o.y - kot.y) ^ 2 < 64 then s.pod = G.czas() Ka.baner("SQUEEZE THROUGH!", "your team is fighting in there", c(PAL.zloto)) break end end
	end
	-- wszyscy polegli albo uciekli: boss wraca spać i leczy połowę ran, więc następna próba jest trochę łatwiejsza
	if b and s.pusto > 3 and not G.gosc() and not b.kona and not Sc.jest() then
		local hp = b.hp + (b.mhp - b.hp) * .5
		Be.odwolaj(b) G.uspokoj(b)
		b.czeka, b.ukr, b.zap, b.wst = true, true, nil, nil
		local druga = b.bt.pierw
		G.ozyw(b) -- z drugiej fazy wraca do pierwszej, ale z połową życia
		b.hp = druga and b.mhp * .5 or hp Ka.boss = nil
	end
end

-- ---------- droga potwora: kratkami, więc zauważa i goni tylko tam, dokąd naprawdę da się dobiec ----------
local TRO = setmetatable({}, { __mode = "k" }) -- [do kogo] = { q = jego kratka, v = stan murów i krat, n = poziom, d[kratka] = ile kratek zostało }
local function pole(n, k)
	local i, j = kratka(n, k.x, k.y)
	local q, t, v = j * 1000 + i, TRO[k], Ka.wersjaT or 0
	if t and t.q == q and t.v == v and t.n == n then return t.d end
	local s, nr = SALA[n], POK[n].nr
	local d, kol, a = { [q] = 0 }, { q }, 1
	while kol[a] do
		local p = kol[a] a += 1
		if d[p] >= 18 then break end
		for _, r in { 1, -1, 1000, -1000 } do
			local b = p + r
			if not d[b] then
				local zn = znak(n, b % 1000, b // 1000)
				if zn ~= " " and zn ~= "" and zn ~= "~" and not (zn == "L" and Ka.mur(n, b)) and not (zn == "G" and Zj.brama(n, b)) and not (s and s.zam and (nr[b] == s.nr) ~= (nr[p] == s.nr)) then d[b] = d[p] + 1 table.insert(kol, b) end
			end
		end
	end
	TRO[k] = { q = q, v = v, n = n, d = d }
	return d
end
-- kolizje sięgają pół klocka poza kratki polany: potwór, który tam stanie, liczy się do najbliższej kratki (inaczej znikał, nie słyszał kotka i zamierał na zawsze)
local function skraj(n, x, y)
	local i, j = kratka(n, x, y)
	local nr, naj, jak = POK[n].nr, 1e9, nil
	if nr[j * 1000 + i] then return nil end
	for a = -1, 1 do for b = -1, 1 do
		if nr[(j + b) * 1000 + i + a] then local X, Y = srodek(n, i + a, j + b) local e = max(abs(x - X), abs(y - Y)) if e < naj then naj, jak = e, (j + b) * 1000 + i + a end end
	end end
	return jak
end
-- ile klocków drogi z miejsca (x, y) do k; gdy na wprost stoi ściana, także punkt, do którego trzeba najpierw dobiec
function Ka.trop(x, y, k)
	local n = O.gdzie
	if not POZ[n] then return nil end
	local d = pole(n, k)
	local i, j = kratka(n, x, y)
	local a = j * 1000 + i
	if not d[a] and znak(n, i, j) == " " then a = skraj(n, x, y) or a end
	if not d[a] then return znak(n, i, j) ~= "~" and 1e9 or nil end
	local ile = d[a] * BOK
	if G.prosto(x, y, k.x, k.y) then return ile end
	local X, Y = nil, nil
	for r = 1, 3 do
		local lep = nil
		for _, s in { 1, -1, 1000, -1000 } do if d[a + s] and d[a + s] < d[a] then lep = a + s break end end
		if not lep then break end
		a = lep
		local x1, y1 = srodek(n, a % 1000, a // 1000)
		if r > 1 and not G.prosto(x, y, x1, y1) then break end
		X, Y = x1, y1
	end
	return ile, X, Y
end
-- ukryte pomieszczenie (za murem) nie prześwituje, dopóki mur stoi
local function ukryte(n, k) for _, o in OBI[n] do if o.mur and not o.nie and POK[n].nr[o.q] == k then return true end end return Zj.ukryte(n, k) end
local zwiedz = {} -- [poziom][pomieszczenie] = już odkryte; we wspólnej grze mapa jest wspólna
local function wejdzDo(n, k)
	local m, p = O.mgla[n], POK[n]
	O.zapal(k, O.STOP)
	for _, q in p.kr[k] do if m.odk[q] == nil then m.odk[q] = true end end
	for s in p.sas[k] or {} do if not ukryte(n, s) then O.zapal(s, 1) end end
	Ka.wersjaM = (Ka.wersjaM or 0) + 1
	zwiedz[n] = zwiedz[n] or {} zwiedz[n][k] = true
end
function Ka.mur(n, q) for _, o in OBI[n] do if o.mur and o.q == q then return not o.nie end end return false end
function Ka.odkryte(n, q) return O.mgla[n].odk[q] == true end
local function widac(x, y) local i, j = kratka(O.gdzie, x, y) return Zj.odk(O.gdzie)[j * 1000 + i] == true end
local function naSkraju(x, y) local q = skraj(O.gdzie, x, y) return q ~= nil and Zj.odk(O.gdzie)[q] == true end

local function rozwal(o, zdal)
	o.u += 1
	G.dzwiek("rozpad", .8, 1 + o.u * .1) G.wstrzas(3)
	for _ = 1, 14 do G.kostka(o.x + g:NextNumber(-.6, .6), o.y + g:NextNumber(-1.8, 1.8), g:NextNumber(.4, 2), ({ PAL.kmur, PAL.kmurj, PAL.kanalj })[g:NextInteger(1, 3)], 5) end
	if o.u >= 3 then if not zdal then G.slij("mur", o.id) end o.nie = true Ka.st.murek = true Ka.murow = (Ka.murow or 0) + 1 zastaw(o, 0) Ka.krat = nil G.dzwiek("wielkie", .7) napis("A HIDDEN PASSAGE!", c(PAL.zloto)) end
end
local cios = nil
-- boss się budzi; kto jest obok, ogląda wejście, a do dalekiego kota boss dopiero ruszy
-- klK = co boss miał, zanim pierwszy raz wstał. Po porażce kotka wszystko inne znika, bo inaczej wracał schowany, skurczony albo w połowie dawnego ataku
local ZOSTAJE = { id = true, celK = true, dodM = true, mhp0 = true, ws = true, wsT = true, tx = true, ty = true, tz = true, klK = true }
function Ka.swiezy(w)
	if not w.klK then return end
	local zb = {}
	for a in w do if not w.klK[a] and not ZOSTAJE[a] then table.insert(zb, a) end end
	for _, a in zb do w[a] = nil end
end
function Ka.wejscie(w)
	if not w.klK then local q = {} for a in w do q[a] = true end w.klK = q end
	w.czeka, w.ukr, w.zap, w.wst = nil, true, .8, 9 -- najpierw zatrzaskuje się krata, a dopiero potem widać bossa
	w.zly = true
	Ka.boss = w
end
local function pokaz(w)
	w.zap, w.ukr, w.wst = nil, nil, nil
	if kot.hp > 0 and not Mi.zajety() and not Sc.jest() and ((w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2 < 484 or wSali(O.gdzie, kot.x, kot.y)) then
		G.zamknij()
		ban = nil
		Sc.wejscie(w, FIN[w.typ] and FIN[w.typ].wej or WEJ[w.typ], function() end)
	else w.wst = 3 end
end
local function wylania(w)
	if Mi.zajety() or Sc.jest() then return end
	if G.gosc() then if G.czas() - (w.pros or -9) > .6 then w.pros = G.czas() G.popros(w) end return end -- bossa budzi gospodarz
	G.budzi(w)
	Ka.wejscie(w)
end
-- co inni gracze zrobili z mapą: odkryte pomieszczenie, rozbity mur
function Ka.zdalnie(co, v)
	local n = O.gdzie
	if not POZ[n] then return end
	if co == "pok" and POK[n].kr[v] and not (zwiedz[n] and zwiedz[n][v]) then wejdzDo(n, v)
	elseif co == "mur" then for _, o in OBI[n] do if o.mur and o.id == v and not o.nie then o.u = 2 rozwal(o, true) end end Zj.zdalnie(n, v) end
end
function Ka.stanMapy()
	local n, w = O.gdzie, {}
	if not POZ[n] then return w end
	for _, o in OBI[n] do if o.mur and o.nie then table.insert(w, { "mur", o.id }) end end
	local ile = require(script.Parent.Odnowa).zostalo(n)
	if ile then table.insert(w, { "zeg", floor(ile) + 1 }) end
	if Zj.stan(n) then table.insert(w, { "mur", Zj.stan(n) }) end
	for k in zwiedz[n] or {} do table.insert(w, { "pok", k }) end
	return w
end
function Ka.bezBossa() return POZ[O.gdzie] ~= nil and zamkniete(O.gdzie) end
function Ka.krok(dt)
	if ban then ban.t += dt if ban.t > 3 then ban = nil end elseif pot then Ka.baner(pot[1], pot[2], pot[3]) ban.t = -.3 pot = nil end
	local n = O.gdzie
	if not POZ[n] then return end
	local i, j = kratka(n, kot.x, kot.y)
	local q = j * 1000 + i
	local pk = POK[n].nr[q]
	if pk and pk ~= Ka.krat then Ka.krat = pk wejdzDo(n, pk) G.slij("pok", pk) end
	Zj.krok(n, q)
	O.palSie()
	krokSali(n, dt)
	Sk.krok(dt, n)
	require(script.Parent.Drapaki).krok(dt, n) require(script.Parent.Odnowa).krok(n) No.krok(dt, n)
	Las.hak(n, "krok", dt)
	for _, w in G.wrogowie do
		if w.hp > 0 then
			if w.czeka then
				-- boss budzi się, gdy kotek wejdzie do sali na kilka kroków. Tylko w mieście pokonanego kiedyś da się obejść szerokim łukiem (przez jego salę idzie się dalej), ale nie wtedy, gdy na tej mapie już walczył
				if kot.hp > 0 and SALA[n] and wSali(n, kot.x, kot.y) then
					local kr = 1e9
					for _, o in SALA[n].kr do if not o.ukr then kr = min(kr, (o.x - kot.x) ^ 2 + (o.y - kot.y) ^ 2) end end
					local d = (w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2
					if (zamkniete(n) or POZ[n].las or w.klK) and kr > 36 or d < (FIN[w.typ] and 121 or 56) then wylania(w) end
				end
			elseif w.zap then w.zap -= dt if w.zap <= 0 then pokaz(w) end
			elseif w.bt and w.bt.boss and SALA[n] and SALA[n].zam then
				-- boss w zamkniętej arenie jest zawsze widoczny i nie może z niej wypaść: po skoku za krawędź wraca do ostatniego dobrego miejsca, inaczej kotek zostałby zamknięty z nikim
				w.ukr = false
				if wSali(n, w.x, w.y) and not G.zajete(w.x, w.y) then w.osx, w.osy = w.x, w.y
				elseif w.osx and w.z < .2 and not w.pod and not G.gosc() then local e = min(1, dt * 7) w.x += (w.osx - w.x) * e w.y += (w.osy - w.y) * e end
			else w.ukr = not widac(w.x, w.y) and not naSkraju(w.x, w.y) end
		end
	end
	-- mur rozbija się zwykłymi ciosami
	local bije = kot.anim == "tnie" and kot.traf or kot.anim == "skill" and kot.t > .15
	for _, o in OBI[n] do
		if o.rup then
			if not o.nie then
				o.ukr = not Zj.odk(n)[o.q]
				local d = (o.x - kot.x) ^ 2 + (o.y - kot.y) ^ 2
				if d < 1.5 and kot.hp > 0 or bije and d < 9 then rozbij(o) end
			end
			continue
		end
		if o.krata then continue end
		if o.pras then
			o.ukr = not O.mgla[n].odk[o.q]
			local t = zegar() + o.faza
			local f = t % PRAS
			o.h = f < 4 and 6 or f < 4.1 and 3 or f < 4.4 and 0 or f < 4.98 and floor((f - 4.4) / .1) + 1 or 6
			local d = (o.x - kot.x) ^ 2 + (o.y - kot.y) ^ 2
			if f > 3 and f < 4 and o.raz ~= t // PRAS and d < 900 and not o.ukr then
				o.raz = t // PRAS
				-- każdy gracz liczy swoje prasy sam, a potwory miażdży tylko gospodarz
				table.insert(Be.strefy, { wy = true, x = o.x, y = o.y, ro = 2.1, t = 0, dl = 4.08 - f, dmg = 34 * POZ[n].mo, f = function(X, Y)
					local v = math.clamp(1.2 - sqrt((X - kot.x) ^ 2 + (Y - kot.y) ^ 2) / 16, 0, 1)
					if v > 0 then G.dzwiek("wielkie", v * .6, 1.4) G.dzwiek("rzmetal", v * .5, .6) G.wstrzas(4 * v) for _ = 1, 10 do G.kostka(X + g:NextNumber(-2, 2), Y + g:NextNumber(-2, 2), .2, ({ PAL.blyskj, PAL.pylj, PAL.stal })[g:NextInteger(1, 3)], 5) end end
					Be.rani(X, Y, 1.9, .6)
				end })
			end
			continue
		end
		local od = Zj.odk(n)
		o.ukr = o.nie or not (od[o.q] or (o.mur or o.brama) and (od[o.q + 1] or od[o.q - 1] or od[o.q + 1000] or od[o.q - 1000]))
		if o.mur and not o.nie and bije and not cios and abs(kot.x - o.x) < 4.2 and abs(kot.y - o.y) < 4.2 then rozwal(o) cios = true end
		if (o.x - kot.x) ^ 2 + (o.y - kot.y) ^ 2 < 2.6 then if o.skrz and not o.otw then otworzSkrzynie(o) elseif o.wez and not o.nie then o.gdy(o) end end
	end
	if not bije then cios = nil end
end
-- powrót prosto z areny bossa: w mieście lina na ulicę, w lesie drogowskaz do obozu
-- tam, gdzie zniknął Grimalkin z psem (sceny w Scenka, Las5b i Sre5b), licząc od miejsca bossa: stoi tu wyjście, a ślady łapek prowadzą do niego przez arenę
local UCIECZKA = { muzeum3 = { 12, 15.5 }, las5 = { 13, 4.5 }, sre5 = { 9, 10 } }
local function linaN(n, q)
	local X, Y = gdzie(n, "B")
	if not X then X, Y = gdzie(n, "M") end
	local uc = UCIECZKA[n]
	X += uc and uc[1] or 5 Y += uc and uc[2] or 4 -- obok miejsca, gdzie staje skrzynia
	if uc then X, Y = G.wolne(X, Y) end
	if POZ[n].las then
		X, Y = G.wolne(X, Y)
		table.insert(OBI[n], { id = "lina" .. n, x = X, y = Y, z = 0, q = q, st = { X, Y - 1.6 }, tab = "BACK TO " .. Sf.DOM[Sf.strefa(n)]:gsub("^THE ", ""), ik = "dom", kol = PAL.ziel, wz = 4, rys = function() return pam("powrot" .. n, Las.co(n, "powrot")) end, gdy = function() G.podroz(Sf.baza(n)) end })
		-- a po drugiej stronie drogowskaz prosto na następny poziom tej samej krainy
		local dal = POZ[n].poz < 3 and Las.N[POZ[n].wsz + 1]
		if dal then
			local x, y = G.wolne(X - 9, Y)
			table.insert(OBI[n], { id = "dalej" .. n, x = x, y = y, z = 0, q = q, st = { x, y - 1.6 }, tab = `LEVEL {POZ[n].poz + 1}`, ik = "cel", kol = PAL.czer, wz = 4, rys = function() return pam("dalej" .. n, Las.co(n, "naprzod"), POZ[n].poz + 1) end, gdy = function() G.podroz(dal) end })
		end
	else table.insert(OBI[n], { id = "lina" .. n, x = X, y = Y, z = 0, q = q, st = { X, Y - 1.6 }, tab = "UP TO THE ALLEY", ik = "dom", kol = PAL.nieb, wz = 5.4, rys = function(cz) return pam("lina" .. floor(cz * 3) % 4, linaS, floor(cz * 3) % 4) end, gdy = function() G.podroz("zaulek") end }) end
	return X, Y - 1.6
end
-- woła główna pętla, gdy coś z listy Bestii padnie
function Ka.zginal(w)
	w.zgon = G.czas()
	local n = O.gdzie
	if not POZ[n] then return end
	Sk.zginal(w)
	Las.hak(n, "zginal", w)
	if w.worek then G.monety(w.x, w.y, min(30, w.worek * 2)) napis("GOT IT BACK!", c(PAL.zloto)) w.worek, w.ucieka = nil, nil end -- szop oddaje łup z nawiązką
	if w.bt.stoi then
		if n == "kanal1" then Ka.st.gn = (Ka.st.gn or 0) + 1 end
		-- za rozbite gniazdo zawsze jest rzecz
		rzuc(Rz.nowy(Rz.odmiana(({ "miecz", "helms", "zbrojas", "spodnies", "reces", "butys", "luk", "rozdzka", "pierr", "piere" })[g:NextInteger(1, 10)]), g:NextNumber() < .15 and 3 or 2), w.x, w.y)
		napis(w.typ == "kontener" and "DUMPSTER CLOSED" or w.bt.kon or "NEST DESTROYED", c(PAL.zloto)) Ka.wersja += 1
	elseif w.bt.boss then
		local pierwszy = not Ka.st.mini[n]
		Ka.st.mini[n] = true Ka.boss = nil Ka.wersja += 1
		if Ka.poBossie then Ka.poBossie(n) end
		if G.zdarzenie then G.zdarzenie(nil, ({ kanal1 = "nora", kanal2 = "szlam", kanal3 = "krol", zlom1 = "brutus", zlom2 = "racco", zlom3 = "magnus", muzeum1 = "clanks", muzeum2 = "faraon", muzeum3 = "trex" })[n] or w.bt.pierw or w.typ) end
		if POZ[n].las and POZ[n].poz == 3 then Ka.st.las = max(Ka.st.las or 1, min(ILEKR, POZ[n].las + 1)) end
		local typ = w.bt.pierw or w.typ
		local fi = FIN[typ]
		if fi then Ka.st[typ] = (Ka.st[typ] or 0) + 1 end
		Sc.zgon(w, function()
		if Ka.lupBossa then Ka.lupBossa(w, pierwszy) end
		if fi then
			Ka.baner(fi.baner, fi.pod, c(PAL.zloto)) G.dzwiek("poziom", 1, .8)
			local o = { id = `boss{typ}{Ka.st[typ]}`, pierw = Ka.st[typ] == 1, x = w.x, y = w.y - .5, z = 0, q = 0, st = { w.x, w.y - 2.6 }, tab = fi.tab, ik = "karton", kol = PAL.rzad4, wz = 3.2, skrz = true, uk = true, boss = true, otw = false,
				rys = function(_, q) return pam(`skz{POZ[n].las and n}{q.otw and min(4, floor((G.czas() - q.t0) * 14)) or 0}`, POZ[n].las and Las.co(n, "skrzynia") or skrzynia, q.otw and min(4, floor((G.czas() - q.t0) * 14)) or 0, true, true) end, gdy = otworzSkrzynie }
			local i, j = kratka(n, w.x, w.y) o.q = j * 1000 + i
			table.insert(OBI[n], o)
			-- z dna krainy wraca się po linie prosto na ulicę, a z areny w lesie ścieżką do obozu
			if (POZ[n].wroc or POZ[n].las) and not Ka.lina[n] then
				Ka.lina[n] = true
				local X, Y = linaN(n, o.q)
				if Ka.poFinale then Ka.poFinale(n, w.x, w.y, X, Y) end
			end
		else
			Ka.baner(POZ[n].las and (POZ[n].poz < 3 and `LEVEL {POZ[n].poz + 1} IS OPEN` or "A NEW TRAIL IS OPEN") or POZ[n].muz and "THE NEXT HALL IS OPEN" or POZ[n].zlom and "THE NEXT YARD IS OPEN" or "THE WAY DOWN IS OPEN", POZ[n].las and (POZ[n].poz < 3 and "follow the sign, or go back and rest" or "find it on the map in " .. Sf.DOM[Sf.strefa(n)]:lower()) or nil, c(PAL.zloto)) G.dzwiek("poziom", .8, .9)
			if POZ[n].las and not Ka.lina[n] then Ka.lina[n] = true local i, j = kratka(n, w.x, w.y) linaN(n, j * 1000 + i) end
			for _, o in OBI[n] do if o.wlaz then o.tab = dalejN(n) end end
		end
		end)
	end
end
function Ka.gra() return G end -- to, co gra podała Kampanii, dla modułów, które z niej korzystają
function Ka.nrSali(n) return SALA[n] and SALA[n].nr end
Ka.srodek, Ka.kratka = srodek, kratka
function Ka.start(x) G = x kot = x.kot Zj.start({ G = G, Ka = Ka, gdzie = gdzie, srodek = srodek, kratka = kratka, znak = znak, zastaw = zastaw, pam = pam, napis = napis }) No.start(G) Mm.start({ G = G, POZ = POZ, SALA = SALA, OBI = OBI, POK = POK, kratka = kratka, znak = znak, srodek = srodek }) end
function Ka.widziane(x, y) return widac(x, y) end
-- ---------- dla śladu (Slad.luau): co gdzie stoi i którędy tam dojść ----------
Ka.MOWA, Ka.stan, Ka.punkt = MOWA, stanZad, gdzie
Ka.lina = {} -- na których poziomach wisi już lina na ulicę
function Ka.rzeczy(n) return OBI[n] or {} end
local dro = {} -- odległość każdej kratki od celu, liczona raz na cel
-- miejsce kilka kratek dalej na najkrótszej drodze do celu; drugi wynik: ile kratek zostało
function Ka.dalejDo(n, tx, ty)
	local ti, tj = kratka(n, tx, ty)
	local ki, kj = kratka(n, kot.x, kot.y)
	local dx, dy = Zj.przez(n, kj * 1000 + ki, tj * 1000 + ti) -- cel na innym piętrze: najpierw do dziury albo do drabiny
	if dx then tx, ty = dx, dy ti, tj = kratka(n, tx, ty) end
	local q = tj * 1000 + ti
	local kl = `{n} {q} {Ka.murow or 0}`
	if dro.kl ~= kl then
		local d, kol, i = { [q] = 0 }, { q }, 1
		while kol[i] do
			local a = kol[i] i += 1
			for _, s in { 1, -1, 1000, -1000 } do
				local b = a + s
				local z = not d[b] and znak(n, b % 1000, b // 1000) or " "
				if z ~= " " and z ~= "" and z ~= "~" and not (z == "L" and Ka.mur(n, b)) and not (z == "G" and Zj.brama(n, b)) then d[b] = d[a] + 1 table.insert(kol, b) end
			end
		end
		dro = { kl = kl, d = d }
	end
	local d = dro.d
	local i, j = kratka(n, kot.x, kot.y)
	local a = j * 1000 + i
	if not d[a] or d[a] < 3 then return tx, ty, d[a] or 99 end
	local ile = d[a]
	for _ = 1, 4 do for _, s in { 1, -1, 1000, -1000 } do if d[a + s] and d[a + s] < d[a] then a += s break end end end
	local x, y = srodek(n, a % 1000, a // 1000)
	return x, y, ile
end
-- kraina dostaje nowy układ (Wyprawa.luau): wszystko, co było policzone ze starego, przepada
function Ka.nowa(n, u)
	Pz[n] = u or Pz[n] -- pustynia ma stały układ, ale skarby, bramy i potwory stają od nowa
	mgla(n) polany(n) SALA[n] = nil salaBossa(n)
	local x, y = gdzie(n, "S")
	Mi.START[n] = { x + .8, y - .6 }
	OBI[n], bylo[n], zwiedz[n], Ka.lina[n], Ka.krat, Ka.boss = nil, nil, nil, nil, nil, nil
	dro = {}
	table.clear(TRO)
	Mi.dodaj(n, nil) Zj.zapomnij(n) No.nowa(n) Sk.zapomnij(n) Mm.zapomnij(n)
	require(script.Parent.Drapaki).zapomnij(n) require(script.Parent.Odnowa).swieza(n)
	Ka.wersja += 1 Ka.wersjaM = (Ka.wersjaM or 0) + 1 Ka.wersjaT = (Ka.wersjaT or 0) + 1
end
function Ka.okna() return false end
-- co ma teraz grać: walka z bossem ma własną muzykę
function Ka.utwor()
	local b = Ka.boss
	if b and b.hp > 0 and POZ[O.gdzie] and kot.hp > 0 and (b.x - kot.x) ^ 2 + (b.y - kot.y) ^ 2 < 900 then local ty = b.bt.pierw or b.typ return Las.L[O.gdzie] and Las.L[O.gdzie].BOSS == ty and ty or FIN[ty] and "krol" or "boss" end
	return Sf.rodzic(O.gdzie)
end

-- ---------- minimapa i napisy ----------
local KY = c(PAL.pylj)
local KB, KP, KS, KZ_, KC, KG = c(PAL.kanalj), c(PAL.mapa), c(PAL.szlam), c(PAL.zloto), c(PAL.karton), c(PAL.czer)
-- mapa jest obrócona tak jak świat: kratka to mały romb 6 na 3 piksele
function Ka.rysuj(gora, czas)
	local n = O.gdzie
	if POZ[n] and Mm.rysuj(gora, czas) then
	elseif POZ[n] and (O.FH > 515 or not Ka.okna()) then
		local m = O.mgla[n]
		local W, H = (m.kol + m.wier) * 3 + 12, floor((m.kol + m.wier) * 1.5) + 12
		-- komputer: prawy dolny róg, gdzie nie zasłania jej plecak; telefon: pod przyciskami, a przy otwartym oknie znika
		local dol = O.FH > 515
		local x0, y0 = O.FW - W - 8, dol and O.FH - H - 8 or gora + O.ikonaH + 24
		Qu.przes = not dol and H + 8 or nil
		local function rzut(i, j) return 6 + (i + m.wier - 1 - j) * 3, 6 + floor((i + j) * 1.5) end
		O.zPamieci("minim", `{n} {Ka.wersjaM or 0} {Ka.wersja}`, W, H, x0, y0, function()
			O.wz(0, 0, W, H, function(q, r) return (q + r) % 2 == 0 and INK or nil end)
			for q, w in m.odk do
				local i, j = q % 1000, q // 1000
				local z = znak(n, i, j)
				if w and z ~= " " then
					-- wiersze układu idą z góry na dół, więc na ekranie schodzą w prawo w dół
					local X, Y = rzut(i, j)
					O.pkt(X, Y, 6, 3, POZ[n].muz and c(z == "~" and PAL.karton or PAL[POZ[n].mapa]) or z == "~" and KS or POZ[n].zlom and KY or KB)
				end
			end
			for _, o in OBI[n] or {} do
				if m.odk[o.q] and not o.nie then
					local X, Y = rzut(o.q % 1000, o.q // 1000)
					local k = o.wlaz and KZ_ or o.skrz and not o.otw and KC or o.kot and c(PAL.zielj) or nil
					if k then O.pkt(X, Y - 1, 6, 5, INK) O.pkt(X + 1, Y, 4, 3, k) end
				end
			end
		end)
		for _, w in G.wrogowie do if w.bt and w.bt.stoi and w.hp > 0 and not w.ukr or w.bt and w.bt.boss and w.hp > 0 and not w.ukr then local i, j = kratka(n, w.x, w.y) local X, Y = rzut(i, j) O.pkt(x0 + X + 1, y0 + Y, 4, 3, KG) end end
		if SALA[n] and SALA[n].zam then for _, o in SALA[n].kr do if o.pierw and not o.ukr then local X, Y = rzut(o.q % 1000, o.q // 1000) O.pkt(x0 + X, y0 + Y + 1, 6, 1, KG) end end end
		for _, k in G.inni do if k.gotowy then local i, j = kratka(n, k.x, k.y) local X, Y = rzut(i, j) O.pkt(x0 + X, y0 + Y - 1, 6, 5, INK) O.pkt(x0 + X + 1, y0 + Y, 4, 3, k.kol) end end
		if czas % .7 < .5 then local i, j = kratka(n, kot.x, kot.y) local X, Y = rzut(i, j) O.pkt(x0 + X, y0 + Y - 1, 6, 5, INK) O.pkt(x0 + X + 1, y0 + Y, 4, 3, PAP) end
	end
	if not POZ[n] then Qu.przes = nil end
	if ban and ban.t >= 0 and (ban.t < 2.6 or ban.t % .1 < .06) then
		local e = 1 - (1 - min(1, ban.t * 3.4)) ^ 3
		local k = O.dlN(ban.n, 4) < O.FW - 40 and (O.FH > 500 and O.dlN(ban.n, 5) < O.FW - 40 and 5 or 4) or 3
		local y = floor(O.FH * (O.FH > 500 and .3 or .34) + (1 - e) * 24)
		O.napisSr(ban.n, O.FW // 2, y, ban.k, k)
		if ban.pod then O.napisSr(ban.pod:upper(), O.FW // 2, y + 7 * k, PAP, 2) end
	end
end
return Ka
