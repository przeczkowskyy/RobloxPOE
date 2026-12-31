--!native
--!optimize 2
-- Las: zbiera krainy wszystkich stref poza miastem (las, pustynia, królestwo, ruiny, podziemia) w jedno miejsce, z którego czytają Kampania, Bestie, Scenka i Skarby.
-- Każda kraina to plik LasN.luau i dwa poziomy przed nim. Czego w nim nie ma, bierze się z DOM poniżej albo z wyglądu strefy. Opis pól: notatki „Jak zrobić krainę leśną” i „Jak zrobić poziom i krainę”.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Lo, KRJ = require(script.Parent.Losuj), require(script.Parent.Krajobraz)
local Sf, PD = require(script.Parent.Strefy), require(script.Parent.Pustynia)
local Las = { L = {}, N = {} } -- N = wszystkie poziomy po kolei: las1p1, las1p2, las1, las2p1…
-- wygląd domyślny strefy: pustynia ma swój, dalsze strefy w pliku Sre.luau, Azt.luau, Pie.luau (pole DOM); czego i tam nie ma, bierze się z pustyni
local DOMY = { pus = PD.DOM }
Las.STREFA = {} -- [przedrostek] = plik strefy: DOM, OTOCZ, TEREN, MINI, MAPA (tło okna mapy)
for _, p in { "sre", "azt", "pie" } do local f = script.Parent:FindFirstChild(p:sub(1, 1):upper() .. p:sub(2)) Las.STREFA[p] = f and Sf.jestStrefa(p) and require(f) or {} DOMY[p] = Las.STREFA[p].DOM or {} end
-- ---------- poziomy krainy ----------
-- Kraina ma trzy poziomy: LasNp1.luau, LasNp2.luau i LasN.luau (ostatni, tam stoi główny boss krainy). Plik poziomu podaje tylko to, co jest inne niż w krainie: resztę dziedziczy.
-- Tego nie dziedziczy, bo należy do jednego poziomu:
local WLASNE = {}
for _, q in { "T", "RU", "POC", "SCENKI", "SMIERC", "PRZEM", "STANY", "start", "rysuj", "zadania", "GLOSY", "MOWA", "KOT", "RADA", "RADAK", "WEJ", "BOSS", "FIN", "BRAMA", "UKLAD", "ZNAJ", "MO", "XP", "N", "LOSUJ", "KRAJ", "ODC", "buduj", "krok", "podloga", "duszki", "czysc", "zginal", "pusta", "WAGA" } do WLASNE[q] = true end
local function plik(n) local f = script.Parent:FindFirstChild(n:sub(1, 1):upper() .. n:sub(2)) return f and Sf.prawdziwa(n) and require(f) or nil end
-- zanim kraina dostanie swój przepis na losową mapę, pożycza go od pierwszej krainy lasu
local ZASTL, ZASTK = Lo.KR.las1, table.clone(KRJ.las1)
ZASTK.atlas = "1"
local function razem(a, b) local r = table.clone(a) for x, y in b or {} do r[x] = y end return r end
for z = 2, #Sf.L do for _, k in Sf.L[z].kraje do
	local baza = plik(k) or PD.pusta(k)
	local los, kra = baza.LOSUJ or Lo.KR[k], baza.KRAJ or KRJ[k]
	if not (los and kra) then los, kra = ZASTL, ZASTK end
	kra.atlas = kra.atlas or k:sub(1, 3) == "las" and k:sub(4) or k -- folder dane/atlas… wspólny dla trzech poziomów
	Lo.KR[k], KRJ[k] = nil, nil
	for _, n in Sf.poziomy(k) do
		local q = baza
		if n ~= k then
			q = plik(n) or PD.pusta(n)
			q.baza = baza
			setmetatable(q, { __index = function(_, pole) if not WLASNE[pole] then return baza[pole] end return nil end })
		end
		if q.pusta then q.UKLAD = nil end
		-- losowa mapa: LOSUJ = układ (Losuj.luau), KRAJ = krajobraz (Krajobraz.luau), ODC = barwa światła { barwa, moc }. Poziom dopisuje tylko różnice do swojej krainy. Kto ma UKLAD, ten ma stałą planszę dane/<nazwa>.
		if not q.UKLAD then
			Lo.KR[n], KRJ[n] = razem(los, n ~= k and q.LOSUJ), razem(kra, n ~= k and q.KRAJ)
			KRJ[n].odcien = q.ODC
		end
		Las.L[n] = q
		table.insert(Las.N, n)
	end
end end
local cos, sin, pi = math.cos, math.sin, math.pi
local function kr(o, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(0, 0, z, q[1] * r, q[2] * r, h, k) end end

-- ---------- wygląd domyślny ----------
local D = {}
Las.DOM = D
-- skrzynia: e = uchylenie wieka 0..4, uk = ukryta, zl = po bossie
function D.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.7 or 1.2)
	local a, b, m = zl and PAL.drzewo7 or uk and PAL.mrokj or PAL.pien, zl and PAL.korona or uk and PAL.mech or PAL.wieko, zl and PAL.papier or PAL.zloto
	o:m(0, 0, 0, 15, 10, 7, a) for q = -1, 1 do o:m(q * 6.4, 0, 0, 2, 10.8, 7.2, b) end o:m(0, 0, 0, 15.6, 10.6, 1.4, b)
	if e > 0 then o:m(0, 0, 6.4, 12.6, 8, .9, PAL.zloto) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 7, 2, 2, 1, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	w:m(0, -5, 0, 15.4, 10.4, 2.6, a) w:m(0, -5, 2.4, 13.4, 8, 1.2, a) for q = -1, 1 do w:m(q * 6.4, -5, 0, 2.1, 11, 3.2, b) end
	for _, q in { { -3, -7 }, { 4, -3 } } do w:m(q[1], q[2], 3.4, 3.4, 2.4, .8, PAL.drzewo2) end
	w:m(0, -10.4, -1.6, 3, .9, 3.4, m)
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę zarasta cierniami; e = wysokość 0..6
function D.krata(e, pion, sr)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.4, 10, .8, PAL.pien) o:m(0, 0, .8, 3.4, 9, .4, PAL.drzewo6)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4.2
	for i = -1, 1 do
		for z = 0, h, 4 do o:m((z // 4 + i) % 2 * 1.4 - .7, i * 3.2, 1 + z, 2.2, 2.6, 4.4, (z // 4 + i) % 3 == 0 and PAL.wieko or PAL.skrzynia) end
		o:m(0, i * 3.2, h + 2, 1.4, 1.4, 2.4, PAL.krem)
	end
	for z = 5, h, 6 do o:m(-1.6, (z % 4) - 2, z, 1.2, 3, 2, PAL.drzewo3) o:m(1.8, 2 - (z % 4), z + 2, 1.2, 1.2, 1.2, PAL.krem) end
	return R.duszek(o, { prog = .5 })
end
-- omszałe głazy zasłaniające ukryte przejście; u = ile razy oberwały
function D.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 2 do for i = 0, 3 - w % 2 do
		if not (u == 1 and w == 2) and not (u > 1 and w > 0 and i ~= 2) then
			o:m((w + i) % 2 - .5, -15 + i * 10 + (w % 2) * 5, w * 7.4, 13, 10, 7.6, (w + i) % 3 == 0 and PAL.skalaj or PAL.skala)
			if (w * 2 + i) % 3 == 0 then o:m((w + i) % 2 - .5, -15 + i * 10 + (w % 2) * 5, w * 7.4 + 7.6, 9, 7, 1, PAL.drzewo2) end
		end
	end end
	for _, q in { { -13, 6 }, { -3, 12 }, { 5, 4 }, { 12, 10 } } do o:m(6.8, q[1], q[2], .5, 1, 6, PAL.tusz) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- rupiecie, które pękają pod kotkiem: numer = wygląd, f = 1..3 odmiana; RUPKOL = barwy odłamków
D.RUP = { 1, 1, 2, 3, 2 }
D.RUPKOL = { { PAL.drzewo2, PAL.drzewo4, PAL.pien }, { PAL.czerj, PAL.krem, PAL.papier }, { PAL.pien, PAL.wieko, PAL.skrzynia } }
function D.rupiec(typ, f)
	local o = R.model(f * 11 - 20, 1.05)
	if typ == 1 then -- kępa liści
		for i = 0, 5 do local a = i * pi / 3 + f o:m(cos(a) * 5, sin(a) * 5, 0, 6, 6, 5 + (i * f) % 3 * 2, ({ PAL.drzewo2, PAL.drzewo4, PAL.drzewo6 })[(i + f) % 3 + 1]) end o:m(0, 0, 4, 7, 7, 6, PAL.drzewo2)
	elseif typ == 2 then -- grzyb
		kr(o, 0, 5, 7, PAL.krem) kr(o, 7, 13, 2.4, ({ PAL.czerj, PAL.grzyb, PAL.fiolet })[f]) kr(o, 9.4, 10, 2.4, ({ PAL.czerj, PAL.grzyb, PAL.fiolet })[f]) for _, q in { { -3, -3 }, { 3, -1 }, { 0, 3 } } do o:m(q[1], q[2], 11.8, 2, 2, .5, PAL.papier) end
	else -- pieniek z odrostem
		kr(o, 0, 13, 7 + f, PAL.pien) kr(o, 7 + f, 11, .5, PAL.karton) kr(o, 7.5 + f, 6, .3, PAL.wieko) o:m(7, 0, 0, 5, 4, 3, PAL.pien) o:m(-5, 5, 0, 4, 4, 3, PAL.drzewo2)
	end
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia (fale wrogów): stan 0 = zamknięta, 1 = trwa walka (świeci), 2..5 = otwiera się; f = klatka 0..3
function D.strongbox(stan, f)
	local o = R.model(0, 1.9)
	o:m(0, 0, 0, 19, 13, 1.6, PAL.skala) o:m(0, 0, 1.6, 16, 10.6, 8, PAL.pien) for q = -1, 1 do o:m(q * 6.6, 0, 1.6, 2.4, 11.6, 8.2, PAL.zlotoc) end
	for q = -1, 1, 2 do o:m(q * 3, -5.6, 4.4, 1.6, .8, 2.4, stan == 1 and (f % 2 == 0 and PAL.blyskj or PAL.zloto) or PAL.tusz) end
	local w = o:at(0, .53, .96, 0, 1, math.max(0, stan - 1) * -24)
	w:m(0, -5.4, 0, 16.4, 11.2, 3, PAL.skrzynia) w:m(0, -5.4, 3, 13, 8.4, 1.6, PAL.skrzynia) for q = -1, 1 do w:m(q * 6.6, -5.4, 0, 2.5, 11.8, 3.6, PAL.zlotoc) end
	for q = -1, 1, 2 do w:m(q * 5, -5.4, 4.4, 4, 3.4, 3.4, PAL.skrzynia) w:m(q * 5, -5.4, 7.6, 2.2, 2, 1.8, PAL.skrzynia) end -- kocie uszy na wieku
	w:m(0, -11.2, -2, 3.6, 1, 4, PAL.zloto)
	if stan > 1 then o:m(0, 0, 9, 13, 8, .9, PAL.zloto) end
	return R.duszek(o, { prog = .5 })
end
-- koci ołtarzyk z ośćmi: stan 0 = czeka, 1 = płonie (fale), 2 = zgasł
function D.oltarz(stan, f)
	local o = R.model(0, 1.7)
	kr(o, 0, 20, 2.4, PAL.skala) kr(o, 2.4, 15, 6, PAL.skalaj) kr(o, 8.4, 18, 2, PAL.skala)
	for q = -1, 1, 2 do o:m(q * 6.6, 3, 10.4, 3, 3, 4.6, PAL.papier) o:m(q * 6.6, 3, 15, 1, 1, 1 + f % 2, stan == 1 and PAL.czerj or stan == 0 and PAL.zloto or PAL.latarnia) end
	-- rybia ość na talerzu
	o:m(0, -1, 10.4, 11, 6, .8, PAL.niebj) o:m(0, -1, 11.4, 9, 1, 1, PAL.papier) for i = -2, 2 do o:m(i * 1.6, -1, 11.4, .7, 4.6 - math.abs(i) * .6, .8, PAL.papier) end o:m(-5, -1, 11.4, 2.6, 2.6, 1.6, PAL.papier) o:m(5, -1, 11.4, 1, 4, 1, PAL.papier)
	-- posążek kota z tyłu
	o:m(0, 5.6, 10.4, 6, 4.4, 7, stan == 1 and PAL.mrokj or PAL.skala) o:m(0, 5, 17, 7, 5.4, 5, stan == 1 and PAL.mrokj or PAL.skala) for q = -1, 1, 2 do o:m(q * 2.4, 5, 22, 2, 2, 2.4, PAL.skala) o:m(q * 1.6, 2.1, 19, 1.4, .5, 1.4, stan == 1 and PAL.czer or PAL.zloto) end
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do obozu, staje na arenie po pokonaniu bossa
function D.powrot()
	local o = R.model(20, 1.3)
	o:m(0, 0, 0, 2.6, 2.6, 22, PAL.pien) o:m(0, 0, 0, 7, 6, 2, PAL.skala) o:m(1, -1.6, 14, 15, 1.4, 5, PAL.wieko) o:m(9, -1.6, 15, 2.6, 1.4, 3, PAL.wieko)
	-- kocia łapka na desce i lampka na czubku
	o:m(-1, -2.5, 15, 3, .5, 2, PAL.krem) for i = -1, 1 do o:m(-1 + i * 1.5, -2.5, 17.3, 1, .5, 1, PAL.krem) end
	o:m(0, 0, 22, 3.4, 3.4, 3.6, PAL.swiatlo) o:m(0, 0, 25.6, 4.2, 4.2, 1, PAL.latarnia)
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz na następny poziom krainy: czerwona strzałka z tyloma pazurami, który to poziom
function D.naprzod(nr)
	local o = R.model(-24, 1.35)
	o:m(0, 0, 0, 7, 6, 2, PAL.skala) o:m(0, 0, 0, 2.6, 2.6, 24, PAL.pien)
	o:m(-1, -1.6, 13, 16, 1.4, 7, PAL.czer) o:m(-9.6, -1.6, 14.2, 2.4, 1.4, 4.6, PAL.czer) o:m(-11.4, -1.6, 15.4, 1.8, 1.4, 2.2, PAL.czer) o:m(-1, -2.4, 13, 16, .3, 1, PAL.czerc)
	for i = 1, nr do local x = (i - (nr + 1) / 2) * 4 o:m(x, -2.5, 14.8, 1.4, .5, 3.6, PAL.papier) o:m(x + .5, -2.5, 14.2, 1, .5, 1, PAL.papier) end
	o:m(0, 0, 24, 3.4, 3.4, 3.2, PAL.swiatlo) o:m(0, 0, 27.2, 4.2, 4.2, 1, PAL.czerc)
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: n = napis, rys(e) = obrazek (e = 0 zamknięty, 1 otwarty), dz = dźwięk otwarcia
D.SCHOWKI = {
	{ n = "HOLLOW LOG", dz = "drewno", rys = function(e)
		local o = R.model(24, 1.2)
		for i = -2, 2 do o:m(i * 4, 0, 0, 4.2, 8, 7, i % 2 == 0 and PAL.pien or PAL.skrzynia) end o:m(-10.4, 0, 1, .6, 6, 5, e == 1 and PAL.zloto or PAL.tusz) o:m(3, 1, 7, 7, 5, 1, PAL.drzewo2)
		if e == 1 then o:m(-13, -2, 0, 3, 3, 1, PAL.zloto) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "PICNIC BASKET", dz = "karton", rys = function(e)
		local o = R.model(-14, 1.2)
		o:m(0, 0, 0, 13, 9, 7, PAL.karton) for i = 0, 1 do o:m(0, 0, 1.6 + i * 3, 13.6, 9.6, 1, PAL.kartonc) end
		local w = o:at(0, .45, .7, 0, 1, e * -70) w:m(0, -4.5, 0, 13.4, 9.4, 1.4, PAL.czerj) for i = -1, 1 do w:m(i * 4, -4.5, 1.4, 2, 9.4, .3, PAL.papier) end
		o:m(0, 0, e == 1 and 6 or 8, 1.4, 9.8, 1.4, PAL.wieko)
		return R.duszek(o, { prog = .5 })
	end },
}
-- pole krainy albo wygląd domyślny
function Las.co(n, pole)
	local k = Las.L[n]
	local v = k and k[pole]
	local pre = n:sub(1, 3)
	if v == nil and DOMY[pre] then v = DOMY[pre][pole] if v == nil then v = PD.DOM[pole] end end
	if v == nil then return D[pole] end
	return v
end
function Las.jest(n) return Las.L[n] ~= nil end

-- ---------- złożenie wszystkiego razem ----------
Las.SMIERC, Las.PRZEM = {}, {} -- sceny śmierci i drugiej fazy bossów (opis pól: Scenka.luau)
Las.T, Las.POC, Las.SCENKI, Las.STANY = {}, {}, {}, {} -- potwory, obrazki pocisków, wejścia bossów, nazwy stanów do wspólnej gry
local czyj = {} -- [typ potwora] = kraina, która umie go narysować
-- wyważenie zwykłych potworów: ile razy więcej życia i ile razy mocniejsze ciosy. Liczone pod kotka po mieście: poziom 37-46, wydane drzewko, cztery umiejętności (sprawdza sucho/bossowie.py). Bossowie mają hp i bije u siebie.
local WAGA = { las1 = { 1.7, 1.5 }, las2 = { 1.9, 1.6 }, las3 = { 2.1, 1.7 }, las4 = { 2.3, 1.8 }, las5 = { 2.5, 1.9 } }
for _, n in Las.N do
	local k = Las.L[n]
	WAGA[n] = WAGA[n] or k.WAGA or WAGA[Sf.kraj(n)] or k.baza and k.baza.WAGA or { 3, 2 } -- krainy pustyni i dalsze mają swoje liczby u siebie
	for ty, t in k.T or {} do if Las.T[ty] then error(`dwie krainy mają potwora {ty}`) end Las.T[ty] = t czyj[ty] = k if not t.boss then t.hp *= WAGA[n][1] t.bije = WAGA[n][2] end end
	for p, f in k.POC or {} do Las.POC[p] = f end
	for ty, s in k.SCENKI or {} do Las.SCENKI[ty] = s end
	for ty, s in k.SMIERC or {} do Las.SMIERC[ty] = s end
	for ty, s in k.PRZEM or {} do Las.PRZEM[ty] = s end
	for _, s in k.STANY or {} do table.insert(Las.STANY, s) end
end
for i = 1, 5 do Las.L["nlas" .. i] = Las.L["las" .. i] end -- sekretne miejsca lasu (Nory.luau) wyglądają jak ich kraina
function Las.start(N)
	local RU = {}
	for _, n in Las.N do local k = Las.L[n] if k.start then k.start(N) end for ty, f in k.RU or {} do RU[ty] = f end end
	return RU
end
function Las.rysuj(w, duszek, czas, r) return czyj[w.typ].rysuj(w, duszek, czas, r) end
-- obrazki potworów do policzenia zawczasu: poziom dokłada swoje do tych z krainy
function Las.zadania(n, l, duszek) local k = Las.L[n] if k.baza and k.baza.zadania then k.baza.zadania(l, duszek) end if k.zadania then k.zadania(l, duszek) end end
-- haki, których kraina może użyć albo nie: krok(dt), podloga(ekran, O), duszki(dodaj, duszek, czas), czysc(), zginal(w)
function Las.hak(n, h, ...) local k = Las.L[n] if k and k[h] then k[h](...) end end
return Las
