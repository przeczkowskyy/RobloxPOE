--!native
--!optimize 2
-- Miejsca: bazy stref (zaułek i obóz) oraz krainy. Kto i co w nich stoi, rozmowy z kotami, auta na ulicy i przechodzenie z miejsca na miejsce.
-- To, co jest tylko w obozie (kto gdzie siedzi, ogień, lampki, taksówka na skraju lasu), opisuje Oboz.luau.
local PAL = require(script.Parent.Paleta)
local R, O, K = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Kotek)
local J = O.J -- tłumaczenie napisów
local Rz, Ms, Tl = require(script.Parent.Rzeczy), require(script.Parent.Miasto), require(script.Parent.Tlo)
local Pj = require(script.Parent.Przejazd) -- ekran podróży między poziomami
local Pa, Lu, Ta, Qu = require(script.Parent.Panele), require(script.Parent.Lupy), require(script.Parent.Targ), require(script.Parent.Questy)
local Po, Sf, Ob = require(script.Parent.Postac), require(script.Parent.Strefy), require(script.Parent.Oboz)
local Kw = Sf.pustynia and require(script.Parent.Karawan) or nil -- baza na pustyni: ma te same pola co Oboz
local floor, max, min, abs, sin, cos, sqrt, pi = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.sqrt, math.pi
local Mi = {}
local c = O.c
local INK, PAP, cZOL = R.INK, R.PAP, c(PAL.zloto)
local g = Random.new()
local G, kot = nil, nil -- kot, dzwiek, kostka, kat, przenies(n), dotyk, ekran
local D = game:GetService("RunService"):IsRunning() and require(script.Parent.Dzwieki) or nil -- długie nagrania (auta, ognisko) grają tylko w grze

-- gdzie kotek się pojawia
Mi.START = { zaulek = { -8.3, -10 }, oboz = Ob.START, proba = { 14.14, -15.56 } }
-- gdzie stają kocie drzwiczki (Portal.luau): wolne miejsce blisko startu
Mi.PORTAL = { zaulek = { -2.5, -8 }, oboz = Ob.PORTAL }
local NAZWA = { zaulek = "THE ALLEY", oboz = "THE CAMP", proba = "TEST LAND" }
-- x, y, z = miejsce, st = gdzie kotek podchodzi, tab = napis nad głową, ik i kol = znaczek i barwa ramki, wz = wysokość napisu
-- kot = kto z Miasto.KOTY, rot = w którą stronę patrzy, mowi = co mówi po kliknięciu, sklep = co sprzedaje, okno = które okno otwiera
local OB = {
	zaulek = {
		{ id = "stash", x = -9.5, y = -4.8, z = 0, st = { -7.4, -4.8 }, tab = "STASH", ik = "karton", kol = PAL.karton, wz = 2.4, okno = "skryt", karton = true },
		{ id = "sklep", kot = "sklep", x = -.4, y = 3.7, z = 0, rot = 28, st = { -.4, -1.2 }, tab = "SHOPKEEPER", ik = "zl", kol = PAL.guzik, wz = 3.7, sklep = "sklep", mowi = { "Fresh from the dumpster!\nWell, almost.", "All nine lives tested.\nNo refunds.", "New stuff every 15 minutes.\nI never sleep. I nap." } },
		{ id = "zaklinacz", kot = "zaklinacz", x = 8.05, y = -8, z = .2, rot = 40, st = { 5.8, -9.8 }, siedzi = true, miesza = true, tab = "ENCHANTER", ik = "czar", kol = PAL.fiolet, wz = 4, sklep = "zaklinacz", mowi = { "Careful, the brew bites back.", "Stronger potions?\nYou came to the right bowl.", "Three stirs left, one stir right.\nOr was it the other way?" } },
		{ id = "brama", x = 17, y = 15.8, z = 4.1, st = { 17, 13.6 }, szyld = { 12.75, 21.25, 4.1, 7.9 }, okno = "mapa" },
		{ id = "spioch", kot = "spioch", x = 11.4, y = 3.6, z = 1.5, rot = 45, st = { 10.2, 1.6 }, siedzi = true, spi = true, mowi = { "Zzz... five more naps...", "Zzz... fish...", "Zzz... not my alarm..." } },
		{ id = "quest", kot = "quest", x = 15.5, y = 9.1, z = 0, rot = 58, st = { 17.2, 7.4 }, tab = "QUESTS", ik = "zadanie", kol = PAL.zlotoc, wz = 3.9, okno = "quest", mowi = Qu.mowi },
		{ id = "straznik", kot = "brama", x = 18.6, y = 12.8, z = 0, rot = 45, st = { 17.2, 11 }, mowi = { "Past this sign\nthe adventure starts.", "Look both ways.\nThe taxi won't.", "Bring a sword.\nAnd a snack." } },
		{ id = "plotka1", kot = "plotka1", x = 17.4, y = -11.4, z = 0, rot = 80, st = { 15.8, -12.4 }, mowi = { "I read the bones.\nThey said: soup.", "She thinks it's Tuesday." } },
		{ id = "plotka2", kot = "plotka2", x = 18.7, y = -10.1, z = 0, rot = 10, st = { 17.2, -9 }, mowi = { "It is Tuesday.", "Nice cape.\nWhere did you find it?" } },
		{ id = "maly", kot = "maly", x = 13, y = -14, z = 0, rot = 0, biega = { 13, -14, 4.2 }, k = .72, mowi = { "You can't catch me!", "I'm gonna be a hero too!", "Is that a real sword?!" } },
	},
	proba = {
		{ id = "powrot", x = 10.6, y = -17.4, z = 0, st = { 11.4, -18.6 }, tab = "BACK TO ALLEY", ik = "dom", kol = PAL.czer, wz = 4, dokad = "zaulek", drogowskaz = true },
	},
	oboz = Ob.OB,
}
-- obiekty miejsc, które powstają w innym module (kampania); ukr = jeszcze w ciemności, nie = już nie istnieje, rys = własny obrazek, gdy = co robi kliknięcie, stan = znak nad głową
local zajete = {} -- na których planszach rzeczy już zajęły swoje miejsca
function Mi.dodaj(n, l) OB[n] = l if not l then zajete[n] = nil end end
function Mi.nazwij(n, t) NAZWA[n] = t end
Mi.OB = OB
-- baza każdej strefy: ogn = ognisko, lada = środek blatu sklepikarza, brama = gdzie samo otwiera się okno z mapą (bliżej niż y0 albo poza x0..x1 zamek się odblokowuje, dalej niż y1 okno wyskakuje)
local BAZA = {
	zaulek = { ogn = { 9.4, -9.6 }, lada = { -.4, 1.35 }, brama = { x0 = 11, x1 = 23, y0 = 12.4, y1 = 14 } },
	oboz = Ob.BAZA,
}
local OGN = BAZA.zaulek.ogn
local BAZY = { oboz = Ob } -- bazy opisane w osobnych plikach (Oboz, Karawan, Wioska, Ruiny, Przystan); wszystkie mają te same pola
Mi.BAZY = BAZY
for i = 3, #Sf.L do
	local id = Sf.L[i].baza
	local f = script.Parent:FindFirstChild(id:sub(1, 1):upper() .. id:sub(2))
	local B = f and require(f)
	if not B then
		-- bazy jeszcze nie ma: udaje ją obóz
		B = setmetatable({ OB = {}, WROTA = Ob.PRZYST, DZIAD = { x = -5.9, y = -4.6, z = .86, rot = 72, st = { -7.2, -7.4 }, wz = 5.3 }, taxi = false }, { __index = Ob })
		for _, o in Ob.OB do if o ~= Ob.taxi then table.insert(B.OB, table.clone(o)) end end
		Sf.ZAST[id] = "oboz"
	end
	BAZY[id] = B
	Mi.START[id], Mi.PORTAL[id], NAZWA[id], OB[id], BAZA[id] = B.START, B.PORTAL, Sf.DOM[i], B.OB, B.BAZA
end
-- pasy ruchu: y, w prawo czy w lewo
local PASY = { { 22.3, true }, { 26.8, false } }

-- ---------- klatki kotów ----------
-- spokojne koty mają po kilkanaście gotowych klatek; liczą się w wolnych chwilach, a animacja idzie tam i z powrotem albo w kółko
local FR = {}
local KL = 12
local function wejscie(o, t) return { v = 0, skret = 0, przysp = 0, glowa = 0, siedzi = o.siedzi, spi = o.spi, mruga = o.spi, miesza = o.miesza and t * 2.4 or nil, gra = o.gra and t * 2.4 or nil } end
local function nastepna(o)
	local q = FR[o.id]
	if not q then
		q = { st = K.nowy(), l = {} } FR[o.id] = q
		-- ruch musi się najpierw ustalić
		for _ = 1, 100 do K.krok(q.st, 1 / 30, wejscie(o, q.st.czas)) end
	end
	if #q.l >= KL then return end
	local ok = (o.miesza or o.gra) and 2 * pi / 2.4 or 1.25 -- jak długo trwa cała seria klatek
	table.insert(q.l, K.rysuj(q.st, o.rot, Ms.KOTY[o.kot], o.k))
	for _ = 1, 4 do K.krok(q.st, ok / KL / 4, wejscie(o, q.st.czas)) end
end
local function klatka(o, czas)
	if not FR[o.id] then nastepna(o) end
	local l = FR[o.id].l
	local n = #l
	if n < KL then return l[1] end
	if o.miesza or o.gra then return l[floor(czas * 2.4 / (2 * pi) * KL) % KL + 1] end
	local i = floor(czas * (o.spi and 6 or 9.6) + #o.id) % (2 * KL - 2)
	return l[i < KL and i + 1 or 2 * KL - 1 - i]
end
local AUT = {}
local function auto(nr, wPrawo, f)
	local k = nr * 4 + (wPrawo and 2 or 0) + f
	if not AUT[k] then AUT[k] = Ms.auto(nr, wPrawo, f) end
	return AUT[k]
end
local OGI, KAR = {}, {}
local function ogien(f) if not OGI[f] then OGI[f] = Ms.ognisko(f) end return OGI[f] end
local function karton(e) if not KAR[e] then KAR[e] = Ms.karton(e / 6) end return KAR[e] end
-- co policzyć zawczasu
local kolejka = nil -- ta sama lista, z której główna pętla liczy obrazki w wolnych chwilach
function Mi.zadania(l)
	kolejka = l
	for i = 1, KL do for _, o in OB.zaulek do if o.kot and not o.biega and not o.ukr then table.insert(l, function() nastepna(o) end) end end end
	for f = 0, 7 do table.insert(l, function() ogien(f) end) end
	Tl.zadania(l)
	for e = 0, 6 do table.insert(l, function() karton(e) end) end
	for nr = 1, #Ms.AUTA do for f = 0, 1 do for _, p in { true, false } do table.insert(l, function() auto(nr, p, f) end) end end end
end

-- ---------- przechodzenie między miejscami ----------
local prz = nil -- { t, n, faza }: kółko zamyka się na kotku, w ciemności zmienia się plansza, kółko się otwiera
local zator = 0 -- jak długo jeszcze widać, że droga jest zamknięta (kraina nie przyjechała z serwera)
local napis = 9 -- jak dawno pokazała się nazwa miejsca
local mowa, zywy, nad = nil, {}, nil -- rozmowa { o, t, txt, buy }, koty rysowane na żywo, przedmiot pod myszą
local auta, nast = {}, 1.5
local sc = nil -- scenka przed podróżą: { rodz = "taxi" | "wlaz", t, n, ... }; kotkiem rusza wtedy scenka, a nie gracz
function Mi.zajety() return prz ~= nil or sc ~= nil or kot ~= nil and kot.scena ~= nil end
function Mi.start(x)
	G = x kot = x.kot
	for _, b in BAZY do b.start(x) end
	Mi.wszedl()
end
-- obóz i karawana liczą swoje koty i krajobrazy dopiero przy pierwszym wejściu: kto gra w mieście, nie czeka na nie
local function zbierzBaze(n)
	for i = 1, KL do for _, o in OB[n] do if o.kot and not o.biega and not o.ukr then table.insert(kolejka, function() nastepna(o) end) end end end
	BAZY[n].zadania(kolejka) Tl.zadaniaLasu(kolejka, n)
	for e = 0, 6 do table.insert(kolejka, function() karton(e) end) end
end
local function zajmij(o)
	local i, j = floor((o.x + 85) * 2), floor((o.y + 85) * 2)
	for a = -1, 1 do for b = -1, 1 do if abs(a) + abs(b) < 2 then local k = (j + b) * 340 + i + a if buffer.readu8(O.kolizje, k) == 0 then buffer.writeu8(O.kolizje, k, 1) end end end end
end
-- wołane po każdym wejściu na planszę
function Mi.wszedl()
	mowa, nad = nil, nil
	table.clear(auta) nast = 1.5
	napis = 0
	-- tam, gdzie siedzą koty, nie da się wejść
	if BAZY[O.gdzie] then BAZY[O.gdzie].wszedl() end
	if zajete[O.gdzie] then return end
	zajete[O.gdzie] = true
	if BAZY[O.gdzie] and kolejka then zbierzBaze(O.gdzie) end
	for _, o in OB[O.gdzie] do
		if (o.kot and not o.biega or o.drogowskaz or o.blok) and not o.zl then zajmij(o) end
	end
end
-- kot, który właśnie dołączył do bazy (Zlecenia.luau): zajmuje swoje miejsce i liczy klatki w wolnych chwilach
function Mi.postaw(o) zajmij(o) if kolejka then for i = 1, KL do table.insert(kolejka, function() nastepna(o) end) end end end
local KRAW, PRZYST = { 17, 19.4 }, 17 -- skąd kotek skacze do taksówki i gdzie ona staje
local function taxi(n)
	sc = { rodz = "taxi", t = 0, n = n, x0 = kot.x, y0 = kot.y }
	kot.scena = { v = 1 }
	nast = 9
	local a = { nr = 5, p = PASY[1], x = -13, y = PASY[1][1], v = 0, taxi = true }
	if D then a.gl = D.przejazd(false, 1.3) end
	table.insert(auta, a) sc.a = a
end
-- z obozu do miasta: taksówka stoi na skraju lasu, kotek wskakuje, a ona cofa na starą drogę
local function kurs(n)
	sc = { rodz = "kurs", t = 0, n = n, x0 = kot.x, y0 = kot.y, a = Ob.taxi }
	kot.scena = { v = 1 }
end
-- z obozu do krainy: kotek wybiega pod łukiem na leśną ścieżkę
local function szlak(n)
	local dl, l, x, y = 0, {}, kot.x, kot.y
	for _, q in BAZY[O.gdzie].SZLAK do
		local d = sqrt((q[1] - x) ^ 2 + (q[2] - y) ^ 2)
		if d > .3 then table.insert(l, { x, y, q[1], q[2], dl, d }) dl += d x, y = q[1], q[2] end
	end
	sc = { rodz = "szlak", t = 0, n = n, l = l, dl = dl }
	kot.scena = { v = 1 }
end
-- z dalszych baz (wioska, ruiny, przystań) do innych stref wraca się przez świecące wrota, które zostawił Grimalkin: kotek wskakuje w sam środek
local function wrota(n)
	sc = { rodz = "wrota", t = 0, n = n, x0 = kot.x, y0 = kot.y }
	kot.scena = { v = 1 }
end
-- z karawany wszędzie jedzie się wozem: kotek wskakuje do środka, drzwi się zamykają i wielbłąd rusza. To sama scenka: baza zawsze zostaje na miejscu
local function karawana(n)
	sc = { rodz = "woz", t = 0, n = n, x0 = kot.x, y0 = kot.y }
	kot.scena = { v = 1 }
end
-- skąd rusza podróż z bazy: { x, y, z jak daleka jeszcze widać, że kotek tam dobiega (do kwadratu), scenka }; z daleka kotek przenosi się tam w ciemności
local function skad(n)
	if O.gdzie == "zaulek" then return 17, 14.6, 90, taxi end
	if O.gdzie == "karawan" then return Kw.PRZYST[1], Kw.PRZYST[2], 170, karawana end
	local B = BAZY[O.gdzie]
	if Sf.strefa(n) == Sf.strefa(O.gdzie) then return B.SZLAK[1][1], B.SZLAK[1][2] - 1.5, 130, szlak end
	if O.gdzie ~= "oboz" then return B.WROTA[1], B.WROTA[2] - 3, 170, wrota end
	return Ob.PRZYST[1], Ob.PRZYST[2], 170, kurs
end
-- drabina na dach treningowy: przy ścianie pod schodami pożarowymi; DRAB = gdzie kotek trzyma się szczebli, y zejścia = gdzie z niej zeskakuje
local DRAB, ZEJ = { 8.45, 2.7 }, 1.4
local function odlR(m) return sqrt((m[1] - kot.x) ^ 2 + (m[2] - kot.y) ^ 2) end
local szcz = 0 -- na którym szczeblu jest kotek: przy każdym słychać łapy
local function szczebel() local n = floor(kot.zz / .82) if n ~= szcz then szcz = n G.dzwiek("krok") end end
local function drabina(n)
	sc = { rodz = "drabina", t = 0, n = n, x0 = kot.x, y0 = kot.y, dl = max(.15, odlR(DRAB) / 9) }
	kot.scena = { v = 1 } kot.cel = G.kat(DRAB[1] - kot.x, DRAB[2] - kot.y)
end
-- z zaułka do krain i do lasu jedzie się taksówką, z obozu do krain leśnych biegnie się ścieżką; na dach treningowy wchodzi się po drabinie, a gdy kotek jest od niej daleko, przechodzi się zwyczajnie
function Mi.podroz(n)
	if Mi.zajety() or n == O.gdzie then return end
	Pa.zamknijWszystko() Lu.stoj() mowa = nil
	kot.anim, kot.t, kot.blok = "stoi", 0, false
	O.jest(n) -- prośba idzie od razu, więc kraina zdąży przyjechać, zanim skończy się scenka z taksówką
	if Sf.wBazie(O.gdzie) and n ~= "trening" then
		local x, y, blisko, f = skad(n)
		if (kot.x - x) ^ 2 + (kot.y - y) ^ 2 < blisko then f(n) else prz = { t = 0, n = n, faza = "zamyka", taxi = true, szlak = f == szlak or f == karawana } end
	elseif O.gdzie == "zaulek" and odlR(DRAB) < 6 then drabina(n) return
	else prz = { t = 0, n = n, faza = "zamyka" } end
	G.dzwiek("zryw", .8, .7)
end
-- samo zamknięcie i otwarcie koła, bez pojazdu; przed() wykonuje się w ciemności, tuż po przeniesieniu na planszę n (kocie drzwiczki stawiają wtedy kotka tam, gdzie trzeba)
function Mi.zKomiksu(n, obraz)
	if Mi.zajety() then return end
	Pa.zamknijWszystko() Lu.stoj() mowa = nil
	kot.anim, kot.t, kot.blok = "stoi", 0, false
	if not n or n == O.gdzie then prz = { t = -.1, n = O.gdzie, faza = "otwiera", tlo = obraz } else prz = { t = 0, n = n, faza = "ciemno", tlo = obraz } end
end
function Mi.przejdz(n, przed)
	if Mi.zajety() then return false end
	Pa.zamknijWszystko() Lu.stoj() mowa = nil
	kot.anim, kot.t, kot.blok = "stoi", 0, false
	prz = { t = 0, n = n, faza = "zamyka", przed = przed, portal = true }
	return true
end
-- skok w inne miejsce tej samej planszy (drapaki): koło się zamyka, a kotek spada na łapki w (x, y)
function Mi.przerzuc(x, y)
	if Mi.zajety() then return false end
	Pa.zamknijWszystko() Lu.stoj() mowa = nil
	kot.anim, kot.t, kot.blok = "stoi", 0, false
	prz = { t = 0, n = O.gdzie, faza = "zamyka", tu = { x, y }, lekko = true }
	return true
end
-- skok do włazu: kotek wpada w dziurę i spada na niższy poziom
function Mi.wlaz(n, x, y)
	if Mi.zajety() then return end
	Pa.zamknijWszystko() Lu.stoj() mowa = nil
	kot.anim, kot.t, kot.blok = "stoi", 0, false
	O.jest(n)
	sc = { rodz = "wlaz", t = 0, n = n, x0 = kot.x, y0 = kot.y, x = x, y = y }
	kot.scena = { v = 0 } kot.cel = G.kat(x - kot.x, y - kot.y)
	G.dzwiek("zryw", .9, 1.1)
end
-- dziura do podziemi na tej samej planszy: kotek wskakuje w (x, y) i spada w (X, Y)
function Mi.zejdz(x, y, X, Y)
	if Mi.zajety() then return end
	Pa.zamknijWszystko() Lu.stoj() mowa = nil
	kot.anim, kot.t, kot.blok = "stoi", 0, false
	sc = { rodz = "wlaz", t = 0, n = O.gdzie, x0 = kot.x, y0 = kot.y, x = x, y = y, tu = { X, Y } }
	kot.scena = { v = 0 } kot.cel = G.kat(x - kot.x, y - kot.y)
	G.dzwiek("zryw", .9, 1.1)
end
-- i z powrotem: w górę po drabinie stojącej w (x, y), a potem wyskok z dziury w (X, Y) na miejsce (X1, Y1)
-- n i przed: wyjście z sekretnego miejsca (Nory.luau); drabina prowadzi na inną planszę, a przed() stawia tam kotka
function Mi.wejdzGora(x, y, X, Y, X1, Y1, n, przed)
	if Mi.zajety() then return end
	Pa.zamknijWszystko() Lu.stoj() mowa = nil
	kot.anim, kot.t, kot.blok = "stoi", 0, false
	sc = { rodz = "wspina", t = 0, n = n or O.gdzie, przed = przed, x0 = kot.x, y0 = kot.y, x = x, y = y - .6, dl = max(.12, sqrt((x - kot.x) ^ 2 + (y - .6 - kot.y) ^ 2) / 9), tu = not n and { X1, Y1 } or nil, gora = not n and { X, Y } or nil }
	kot.scena = { v = 1 } kot.cel = G.kat(x - kot.x, y - kot.y)
	return true
end
-- kliknięcie skraca scenkę
function Mi.pomin()
	if prz and prz.faza == "jedzie" and prz.t > .3 then prz.t = 99 return end
	if prz and prz.ek and prz.faza == "ciemno" and prz.ek.t > .3 then prz.ek.dl = 0 return end
	if not sc or sc.t < .3 then return end
	kot.scena.ukr = true
	local r = sc.rodz
	if Kw then Kw.otw = r == "woz" and 0 or Kw.otw end
	if sc.gl then sc.gl(0, true) end
	prz = prz or { t = 0, n = sc.n, faza = "zamyka", wpada = r ~= "drabina" and r ~= "szlak" and r ~= "wspina", tu = sc.tu, gora = sc.gora, przed = sc.przed, wspina = r == "wspina" or r == "drabina", ulica = r == "taxi" or r == "kurs", szlak = r == "szlak" or r == "woz", woz = r == "woz", wbiega = r == "szlak" or r == "woz" and Sf.strefa(sc.n) == 3 }
	sc = nil
end
local function skok(x0, y0, x1, y1, e, h) kot.x, kot.y, kot.zz = x0 + (x1 - x0) * e, y0 + (y1 - y0) * e, sin(e * pi) * h end
local wBramie = true -- kotek stoi już pod szyldem przygody
local function scenka(dt)
	if not sc then
		local q = kot.scena
		-- powrót z dachu: kotek schodzi po szczeblach i zeskakuje na bruk
		if q and q.schodzi and not (prz and prz.faza ~= "otwiera") then
			q.t += dt
			local e = min(1, max(0, q.t) / .8)
			kot.zz = q.schodzi + (.9 - q.schodzi) * e kot.cel = G.kat(0, 1) szczebel()
			if e >= 1 then
				local d = min(1, (q.t - .8) / .22)
				q.v = 0 kot.y = DRAB[2] + (ZEJ - DRAB[2]) * d kot.zz = .9 * (1 - d * d)
				if d >= 1 then kot.zz = 0 kot.scena = nil kot.cel = 45 K.pchnij(kot.st, "sq", -5) G.dzwiek("krok") end
			end
			return
		end
		-- powrót karawaną: drzwi się otwierają i kotek zeskakuje na piasek
		if q and q.wysiada and not (prz and prz.faza ~= "otwiera") then
			q.t += dt
			local a, b = Kw.DRZWI, Kw.PRZYST
			Kw.otw = math.clamp(q.t / .35, 0, 1)
			if q.t > .05 and not q.dz then q.dz = true G.dzwiek("drewno", .9, .8) end
			if q.t > .45 then
				local e = min(1, (q.t - .45) / .42)
				q.ukr = nil skok(a[1], a[2], b[1], b[2], e, 1.6) kot.zz += 1.9 * (1 - e) kot.cel = G.kat(0, -1)
				if e >= 1 then kot.zz = 0 kot.scena = nil K.pchnij(kot.st, "sq", -6) G.dzwiek("krok", 1, .8) for i = 0, 7 do local v = i * pi / 4 G.kostka(kot.x + cos(v) * .6, kot.y + sin(v) * .6, .1, PAL.krem, 3) end end
			end
			return
		end
		-- wejście do krainy leśnej: kotek wbiega ze ścieżki
		if q and q.wbiega and not (prz and prz.faza ~= "otwiera") then
			q.t += dt
			local e, w = min(1, max(0, q.t) / .5), q.wbiega
			kot.x, kot.y = w[1] + (w[3] - w[1]) * e, w[2] + (w[4] - w[2]) * e
			kot.cel = G.kat(w[3] - w[1], w[4] - w[2])
			if e >= 1 then kot.scena = nil kot.niet = max(kot.niet, 1.5) kot.cel = 45 end
			return
		end
		-- wyskok z dziury po wejściu z podziemi
		if q and q.wyskok and not (prz and prz.faza ~= "otwiera") then
			q.t += dt
			local e, w = min(1, max(0, q.t) / .42), q.wyskok
			skok(w[1], w[2], w[3], w[4], e, 3.4) q.rol = e > .1 and e < .9 and e or nil kot.cel = G.kat(w[3] - w[1], w[4] - w[2])
			if e >= 1 then kot.zz = 0 kot.scena = nil kot.niet = max(kot.niet, 1.5) kot.cel = 45 K.pchnij(kot.st, "sq", -7) G.dzwiek("krok", 1, .8) for i = 0, 9 do local a = i * pi / 5 G.kostka(kot.x + cos(a) * .6, kot.y + sin(a) * .6, .1, i % 2 == 0 and PAL.piasek or PAL.krem, 3) end end
			return
		end
		-- spadanie na nowe miejsce
		if q and q.spada and not (prz and prz.faza ~= "otwiera") then
			q.t += dt
			local e = min(1, max(0, q.t) / .5)
			kot.zz = q.spada * (1 - e * e) q.rol = q.t < .42 and (max(0, q.t) * 2.2) % 1 or nil
			if e >= 1 then
				kot.zz = 0 kot.scena = nil kot.niet = max(kot.niet, 1.5)
				K.pchnij(kot.st, "sq", -11) G.dzwiek("uderzenie", .9, .9) G.dzwiek("cialo", .7, .8) G.wstrzas(4) G.krag(kot.x, kot.y, 2.6, .35)
				for i = 0, 15 do local a = i * pi / 8 G.kostka(kot.x + cos(a) * .7, kot.y + sin(a) * .7, .1, ({ PAL.krem, PAL.piasek, PAL.kanalj })[i % 3 + 1], 4) end
			end
		end
		return
	end
	sc.t += dt
	local t, q = sc.t, kot.scena
	if sc.rodz == "wlaz" then
		local e = min(1, t / .5)
		skok(sc.x0, sc.y0, sc.x, sc.y, e, 3.2) q.rol = e > .25 and (e - .25) / .75 or nil
		if e >= 1 and not q.ukr then q.ukr = true kot.zz = 0 G.dzwiek("rzut", .9, .6) for _ = 1, 8 do G.kostka(sc.x, sc.y, .3, PAL.kanalj, 3) end end
		if t > .62 and not prz then prz = { t = 0, n = sc.n, faza = "zamyka", wpada = true, tu = sc.tu } sc = nil end
		return
	end
	if sc.rodz == "wspina" then
		local e = min(1, t / sc.dl)
		kot.x, kot.y = sc.x0 + (sc.x - sc.x0) * e, sc.y0 + (sc.y - sc.y0) * e
		if e < 1 then return end
		kot.cel, q.v = G.kat(0, 1), .55
		kot.zz = min(6.6, (t - sc.dl) * 7) szczebel()
		if kot.zz > 3.4 and not prz then prz = { t = 0, n = sc.n, faza = "zamyka", tu = sc.tu, gora = sc.gora, przed = sc.przed, wspina = true } end
		return
	end
	if sc.rodz == "drabina" then
		-- dojście do ściany, potem w górę po szczeblach; pod pomostem ekran się zamyka
		if t < sc.dl then
			local e = t / sc.dl
			kot.x, kot.y = sc.x0 + (DRAB[1] - sc.x0) * e, sc.y0 + (DRAB[2] - sc.y0) * e
			return
		end
		kot.x, kot.y, kot.cel, q.v = DRAB[1], DRAB[2], G.kat(0, 1), .55
		kot.zz = min(6.6, (t - sc.dl) * 6) szczebel()
		if kot.zz > 4 and not prz then prz = { t = 0, n = sc.n, faza = "zamyka", wspina = true } end
		return
	end
	if sc.rodz == "szlak" then
		local u = t * 8.6
		local w = sc.l[#sc.l]
		for _, l in sc.l do if u < l[5] + l[6] then w = l break end end
		local e = min(1, (u - w[5]) / w[6])
		kot.x, kot.y, kot.cel = w[1] + (w[3] - w[1]) * e, w[2] + (w[4] - w[2]) * e, G.kat(w[3] - w[1], w[4] - w[2])
		if u > sc.dl - 3.6 and not prz then prz = { t = 0, n = sc.n, faza = "zamyka", szlak = true, wbiega = true } end
		return
	end
	if sc.rodz == "wrota" then
		local p = BAZY[O.gdzie].WROTA
		local dl = max(.2, sqrt((p[1] - sc.x0) ^ 2 + (p[2] - sc.y0) ^ 2) / 9)
		local e = min(1, t / dl)
		kot.x, kot.y, kot.cel = sc.x0 + (p[1] - sc.x0) * e, sc.y0 + (p[2] - sc.y0) * e, G.kat(p[1] - sc.x0, p[2] - sc.y0)
		kot.zz = max(0, sin(pi * math.clamp((t - dl + .45) / .9, 0, 1)) * 1.6)
		if t > dl - .1 and not prz then prz = { t = 0, n = sc.n, faza = "zamyka", portal = true } G.dzwiek("zryw", .9, 1.3) for i = 0, 11 do G.kostka(p[1] + cos(i * pi / 6) * 1.6, p[2] + sin(i * pi / 6) * 1.6, 1, i % 2 == 0 and PAL.chaosj or PAL.fioletj, 4) end end
		return
	end
	if sc.rodz == "woz" then
		local a, p = Kw.DRZWI, Kw.PRZYST
		local d = min(1, t / max(.2, sqrt((p[1] - sc.x0) ^ 2 + (p[2] - sc.y0) ^ 2) / 9))
		sc.td = sc.td or d >= 1 and t or nil
		if d < 1 then kot.x, kot.y, kot.cel = sc.x0 + (p[1] - sc.x0) * d, sc.y0 + (p[2] - sc.y0) * d, G.kat(p[1] - sc.x0, p[2] - sc.y0) return end
		local u = t - sc.td
		if u < .45 then
			if not sc.hop then sc.hop = true G.dzwiek("zryw", .9, 1.2) end
			local e = u / .45
			skok(p[1], p[2], a[1], a[2], e, 1.6) kot.zz += 1.9 * e q.v = 0 kot.cel = G.kat(0, 1)
			return
		end
		if not q.ukr then q.ukr = true kot.zz = 0 G.dzwiek("karton", .8) end
		-- drzwi: chwila, trzask, a potem Humphrey rusza
		local z = math.clamp((u - .6) / .32, 0, 1)
		Kw.otw = 1 - z * z
		if z >= 1 and not sc.trz then sc.trz = true G.dzwiek("wozdrzwi") G.dzwiek("uderzenie", .5, .7) G.wstrzas(3) G.dzwiek("woz", .7) for i = -3, 3 do G.kostka(a[1] + i * .4, a[2] - .4, 1.4, PAL.krem, 3) end end
		local e = max(0, u - 1.15)
		Kw.dx = e * e * 5.2
		kot.x, kot.y = a[1] + Kw.dx, a[2]
		if sc.gl then sc.gl(max(0, 1 - e * .7), e > 1.4) end
		if e > .85 and not prz then prz = { t = 0, n = sc.n, faza = "zamyka", szlak = true, woz = true, wbiega = Sf.strefa(sc.n) == 3 } end
		return
	end
	if sc.rodz == "kurs" then
		local a, p = sc.a, Ob.PRZYST
		local d = min(1, t / max(.25, sqrt((p[1] - sc.x0) ^ 2 + (p[2] - sc.y0) ^ 2) / 9))
		sc.td = sc.td or d >= 1 and t or nil
		if d < 1 then kot.x, kot.y, kot.cel = sc.x0 + (p[1] - sc.x0) * d, sc.y0 + (p[2] - sc.y0) * d, G.kat(p[1] - sc.x0, p[2] - sc.y0) return end
		local u = t - sc.td
		if u < .5 then
			if not sc.hop then sc.hop = true G.dzwiek("zryw", .9, 1.2) end
			skok(p[1], p[2], a.x, a.y, u / .5, 3.4) q.v, q.rol = 0, u / .5 kot.cel = G.kat(a.x - p[1], a.y - p[2])
			return
		end
		if not q.ukr then q.ukr = true kot.zz = 0 G.dzwiek("karton") G.wstrzas(2) if D then sc.gl = D.przejazd(false, 1.6) end for _ = 1, 6 do G.kostka(a.x + 1.6, a.y - 1, .3, PAL.szaryj, 2) end end
		local e = max(0, u - .8)
		a.x = Ob.TAXI[1] - e * e * 9
		if sc.gl then sc.gl(max(0, 1 - e * .8), e > 1.2) end
		if e > 0 and g:NextNumber() < dt * 24 then G.kostka(a.x + 3.6, a.y - .6, .3, ({ PAL.szaryj, PAL.papier })[g:NextInteger(1, 2)], 2) end
		if e > .55 and not prz then prz = { t = 0, n = sc.n, faza = "zamyka", wpada = true, ulica = true } end
		return
	end
	-- taksówka: podjeżdża, kotek wskakuje, odjazd w prawo; kamera jedzie za autem
	local a = sc.a
	if t < 1.6 then
		local e = min(1, t / 1.6)
		a.x = -13 + (PRZYST + 13) * (1 - (1 - e) ^ 2)
		local d = min(1, t / .8)
		kot.x, kot.y = sc.x0 + (KRAW[1] - sc.x0) * d, sc.y0 + (KRAW[2] - sc.y0) * d
		q.v = d < 1 and 1 or 0 kot.cel = d < 1 and G.kat(KRAW[1] - sc.x0, KRAW[2] - sc.y0) or 180
	elseif t < 2.1 then
		a.x = PRZYST
		if not sc.hop then sc.hop = true G.dzwiek("zryw", .9, 1.2) end
		local e = (t - 1.6) / .5
		skok(KRAW[1], KRAW[2], PRZYST, a.y, e, 3.4) q.v, q.rol = 0, e
	else
		if not q.ukr then q.ukr = true kot.zz = 0 G.dzwiek("karton") G.wstrzas(2) for _ = 1, 6 do G.kostka(a.x - 1.6, a.y - 1, .3, PAL.szaryj, 2) end end
		local e = max(0, t - 2.4)
		a.x = PRZYST + e * e * 11 kot.x, kot.y = a.x, a.y
		if e > 0 and g:NextNumber() < dt * 24 then G.kostka(a.x - 2, a.y - .6, .3, ({ PAL.szaryj, PAL.papier })[g:NextInteger(1, 2)], 2) end
		if e > .85 and not prz then prz = { t = 0, n = sc.n, faza = "zamyka", wpada = true, ulica = true } end
		if e > 1.6 then sc = nil end
	end
end
local ZAM, OTW = .42, .5

-- ---------- rozmowy i klikanie ----------
local function odl(x, y) return sqrt((x - kot.x) ^ 2 + (y - kot.y) ^ 2) end
-- dokąd kotek właśnie zmierza i czy ekran jest już czarny (Wyprawa.luau przygotowuje wtedy mapę)
function Mi.dokad() if prz and prz.tu or sc and sc.tu then return nil end if prz and prz.faza ~= "otwiera" and prz.faza ~= "jedzie" then return prz.n, prz.faza == "ciemno" end if prz and prz.taxi or sc then return prz and prz.n or sc.n, false end return nil end
local function dojscie(o) if o.st then return o.st[1], o.st[2] end return o.x, o.y end
local function otworz(o)
	mowa = nil
	if o.sklep then Ta.kto = o.sklep if Pa.otworz("targ") then o.uzyty = true end
	elseif o.klik then local t = o.klik(o) if t then mowa = { o = o, t = 0, txt = t } o.nr = (o.nr or 0) + 1 end
	elseif o.okno then if o.okno == "quest" then Qu.naTablice() end Pa.otworz(o.okno) end
end
function Qu.przy() for _, o in OB[O.gdzie] or {} do if o.okno == "quest" and odl(o.x, o.y) < 9 then return true end end return false end
local function uzyj(o)
	kot.cel = G.kat(o.x - kot.x, o.y - kot.y)
	if o.gdy then o.gdy(o)
	elseif o.dokad then Mi.podroz(o.dokad)
	elseif o.mowi then
		o.nr = (o.nr or 0) % (type(o.mowi) == "table" and #o.mowi or 99) + 1
		mowa = { o = o, t = 0, txt = type(o.mowi) == "table" and o.mowi[o.nr] or o.mowi(), buy = o.sklep and "BUY" or o.okno and "QUESTS" or nil }
		if o.guz then mowa.buy = o.guz() end
		G.dzwiek("klik", .8, 1.1)
	elseif o.okno then otworz(o) end
end
-- z daleka kotek najpierw podchodzi
local function idz(o)
	if o.sklep and Pa.otwarte("targ") and Ta.kto == o.sklep or o.okno and Pa.otwarte(o.okno) then return end
	local x, y = dojscie(o)
	if odl(x, y) < 2.6 or odl(o.x, o.y) < 3 then Lu.stoj() uzyj(o) return end
	if o.biega then uzyj(o) return end
	Lu.dojdz({ x = x, y = y, zas = .9, gdy = function() uzyj(o) end })
end
-- przedmiot pod punktem ekranu
local function pod(x, y, zap)
	if not OB[O.gdzie] then return nil end
	local naj, w = nil, -1e9
	for _, o in OB[O.gdzie] do
		if o.ukr or o.nie or o.ozd or o.rup or o.krata or o.pras or o.zuz and o.sk ~= "oltarz" then continue end
		local t = false
		if o.szyld then
			-- deska szyldu: punkt ekranu zamieniony na miejsce na desce
			local q = o.szyld
			local X = (x + O.cx - O.MW / 2) / R.KX - o.y
			local Z = (O.MH / 2 - (o.y - X) * R.KY - (y + O.cy)) / R.KZ
			t = X > q[1] - .3 and X < q[2] + .3 and Z > q[3] - .4 and Z < q[4] + .4
		elseif o.pw then t = x >= o.px - zap and x < o.px + o.pw + zap and y >= o.py - zap and y < o.py + o.ph + zap end
		if not t and o.nx then t = x >= o.nx - zap and x < o.nx + o.nw + zap and y >= o.ny - zap and y < o.ny + 26 + zap end
		if t and (o.Y or 0) > w then naj, w = o, o.Y or 0 end
	end
	return naj
end
local function naBuy(x, y, zap) return mowa and mowa.bx and x >= mowa.bx - zap and x < mowa.bx + mowa.bw + zap and y >= mowa.by - zap and y < mowa.by + mowa.bh + zap end
function Mi.nad(x, y, zap) return naBuy(x, y, zap or 0) or pod(x, y, zap or 0) ~= nil end
-- zwraca, czy kliknięcie w coś trafiło
function Mi.wcisk(x, y, zap)
	if prz then return true end
	if naBuy(x, y, zap) then local o = mowa.o kot.cel = G.kat(o.x - kot.x, o.y - kot.y) G.dzwiek("klik") otworz(o) return true end
	local o = pod(x, y, zap)
	if o then idz(o) return true end
	return false
end

function Mi.mozna() return true end -- podłącza Wyprawa przez init
function Mi.glosnosc(m, e) if D then D.glosnosc(m, e) end end
function Mi.wczytaj(n) if D then D.wczytaj(n) end end -- nagrania krainy, do której wchodzi kotek
-- ---------- upływ czasu ----------
local GLOS = nil -- trzaskanie ogniska, bulgotanie w misce i muzyka zaułka
local function dzwieki(dt)
	if not D then return end
	if not GLOS then GLOS = { ogien = D.petla("ognisko"), woda = D.petla("bulgot"), muz = D.muzyka() } end
	local cis = prz and prz.faza ~= "otwiera"
	local ba = BAZA[O.gdzie]
	local w = ba and max(0, 1 - odl(ba.ogn[1], ba.ogn[2]) / 17) or 0
	if prz then w *= prz.faza == "zamyka" and max(0, 1 - prz.t / ZAM) or prz.faza == "otwiera" and min(1, prz.t / OTW) or 0 end
	GLOS.ogien(w * w, dt) GLOS.woda(O.gdzie == "zaulek" and w * w or 0, dt)
	local tu = D.tlo(O.gdzie)
	for _, n in D.PETLE do
		if n == tu and not GLOS[n] then GLOS[n] = D.petla(n) end
		if GLOS[n] then GLOS[n](n == tu and not cis and 1 or 0, dt) end
	end
	GLOS.muz(Mi.utwor and Mi.utwor() or O.gdzie, not cis and 1 or 0, dt)
end
local function ruchAut(dt)
	nast -= dt
	if nast <= 0 then
		nast = g:NextNumber(4.5, 10)
		local suma = 0
		for _, a in Ms.AUTA do suma += a[3] end
		local r, nr = g:NextNumber() * suma, 1
		for i, a in Ms.AUTA do r -= a[3] if r <= 0 then nr = i break end end
		local p = PASY[g:NextInteger(1, 2)]
		local v = g:NextNumber(14, 19)
		local a = { nr = nr, p = p, x = p[2] and -14 or 48, y = p[1], v = v }
		if D then a.gl = D.przejazd(nr == 6, abs(17 - a.x) / v) end -- najgłośniejsza chwila nagrania wypada, gdy auto mija wylot zaułka
		table.insert(auta, a)
	end
	for i = #auta, 1, -1 do
		local a = auta[i]
		if a.taxi and sc and sc.a == a then continue end
		a.x += (a.p[2] and 1 or -1) * a.v * dt
		-- im bliżej ulicy stoi kotek, tym głośniej
		if a.gl then a.gl(max(.7, 1 - max(0, a.y - kot.y - 6) / 36) * (prz and prz.faza ~= "otwiera" and 0 or 1)) end
		if a.x < -15 or a.x > 49 then if a.gl then a.gl(0, true) end table.remove(auta, i) end
	end
end
function Mi.krok(dt, czas)
	napis += dt zator = max(0, zator - dt)
	if prz then
		prz.t += dt
		if prz.ek then prz.ek.t += dt end
		if prz.faza == "ciemno" then
			kot.niet = max(kot.niet, .5) -- na starej planszy świat dalej żyje, a gracz go nie widzi
			if prz.ulica or prz.szlak then prz.z = (prz.z or 0) + dt end -- taksówka jedzie, dopóki kraina się wczytuje
		end
		if prz.faza == "zamyka" and prz.t >= ZAM then prz.faza = "ciemno" prz.t = 0
		elseif prz.faza == "ciemno" and prz.gotowe and prz.taxi then
			-- daleko od ulicy albo od ścieżki: w ciemności kotek staje przy bramie i dopiero wtedy zaczyna się podróż
			local n, s = prz.n, prz.szlak
			local x, y, _, f = skad(n)
			kot.x, kot.y, kot.camx, kot.camy, kot.vx, kot.vy = x, y, nil, nil, 0, 0
			prz = { t = -.1, n = n, faza = "otwiera", szlak = s, taxi = true }
			f(n)
		elseif prz.faza == "ciemno" and prz.gotowe and prz.tu then
			-- ta sama plansza, inne piętro
			sc = nil kot.scena = nil
			kot.x, kot.y, kot.camx, kot.camy, kot.vx, kot.vy, kot.zz = prz.tu[1], prz.tu[2], nil, nil, 0, 0, 0
			if prz.gora then kot.scena = { v = 0, t = -.12, wyskok = { prz.gora[1], prz.gora[2], kot.x, kot.y } } kot.x, kot.y = prz.gora[1], prz.gora[2]
			elseif prz.lekko then kot.scena = { v = 0, spada = 6, t = -.12 } kot.zz = 6 kot.niet = max(kot.niet, 2)
			else kot.scena = { v = 0, spada = 15, t = -.12 } kot.zz = 15 end
			prz.faza, prz.t = "otwiera", -.1
		elseif prz.faza == "ciemno" and prz.gotowe and not O.jest(prz.n) then
			-- kraina jeszcze jedzie z serwera: czekamy w ciemności, a po 25 s bez skutku wracamy
			kot.niet = max(kot.niet, .5)
			if prz.t > 25 then
				if Sf.wBazie(O.gdzie) and prz.n ~= "trening" then local x, y = skad(prz.n) kot.x, kot.y, kot.camx, kot.camy = x, y, nil, nil end
				sc = nil kot.scena = nil kot.zz = 0 prz.faza, prz.t = "otwiera", -.1
				zator = 4 G.dzwiek("nie")
			end
		elseif prz.faza == "ciemno" and prz.gotowe and not Mi.mozna(prz.n) then -- mapa jeszcze się układa
		elseif prz.faza == "ciemno" and prz.gotowe and prz.ek and (prz.ek.t < prz.ek.dl or prz.ek.czeka) then -- ekran podróży: tyle, żeby dało się go obejrzeć; kliknięcie skraca
		elseif prz.faza == "ciemno" and prz.gotowe then
			-- pełna czerń jest już na ekranie, więc wczytywanie planszy nie będzie widoczne
			for _, a in auta do if a.gl then a.gl(0, true) end end
			if sc and sc.gl then sc.gl(0, true) end -- taksówka z obozu nie jest na liście aut
			sc = nil kot.scena = nil
			local stad = O.gdzie
			G.przenies(prz.n) Mi.wszedl()
			if stad == "trening" and prz.n == "zaulek" then
				-- z dachu wraca się po drabinie, a nie w kąt kotka
				kot.x, kot.y, kot.zz = DRAB[1], DRAB[2], 5
				kot.scena = { v = .55, schodzi = 5, t = -.1 }
				kot.rot, kot.cel, kot.rotp = G.kat(0, 1), G.kat(0, 1), G.kat(0, 1)
			end
			if prz.wpada then kot.scena = { v = 0, spada = 15, t = -.12 } kot.zz = 15 end
			if BAZY[prz.n] and BAZY[prz.n].POWROT and Sf.strefa(stad) == Sf.strefa(prz.n) and not prz.portal then
				-- z krainy wraca się tą samą ścieżką, spod łuku
				local w = BAZY[prz.n].POWROT
				kot.scena = { v = 1, t = -.12, wbiega = w } kot.x, kot.y = w[1], w[2]
			end
			if prz.n == "karawan" and not prz.portal and not prz.ulica then
				-- wóz przywiózł kotka z powrotem do bazy
				kot.x, kot.y = Kw.DRZWI[1], Kw.DRZWI[2] Kw.otw = 0
				kot.scena = { v = 0, t = -.2, wysiada = true, ukr = true }
			end
			if prz.wbiega then
				-- ostatnie kroki spod drzew na miejsce startu; łapy ruszają się już w czasie biegu przez las
				kot.scena = { v = 1, t = -.12, wbiega = { kot.x - .9, kot.y + 3.2, kot.x, kot.y } }
				kot.x, kot.y = kot.x - .9, kot.y + 3.2
			end
			if prz.przed then prz.przed() kot.camx = nil end
			if prz.ulica then prz.faza, prz.t = "jedzie", 0 if D then prz.gl = D.przejazd(false, 1) end
			elseif prz.wbiega or prz.woz then prz.faza, prz.t = "jedzie", 0 if prz.woz then prz.cisz = G.dzwiek("woz") G.dzwiek("g_wielblad", .8) end
			else prz.faza, prz.t = "otwiera", -.1 end
		elseif prz.faza == "jedzie" then
			-- plansza już czeka; taksówka jedzie przez miasto, a kotek wysiada przed wejściem (albo biegnie leśną ścieżką)
			kot.niet = max(kot.niet, 2) napis = 0
			if prz.gl then prz.gl(max(0, 1 - max(0, prz.t - 1.5) / .8)) end
			if prz.t > (prz.woz and Tl.CZASW or prz.szlak and Tl.CZASL or Tl.CZAS) then if prz.cisz then prz.cisz() end if prz.gl then prz.gl(0, true) end prz.faza, prz.t, prz.byl = "otwiera", -.1, true end
		elseif prz.faza == "otwiera" and prz.t > OTW then prz = nil end
	end
	dzwieki(dt)
	scenka(dt)
	local l = OB[O.gdzie] or {}
	if O.gdzie == "zaulek" then ruchAut(dt) elseif BAZY[O.gdzie] then BAZY[O.gdzie].krok(dt, czas) end
	for _, o in l do
		if o.biega then
			-- kociak biega w kółko z krótkimi przystankami; zagadany staje i patrzy na kotka
			local q = zywy[o.id] or { st = K.nowy(), a = 0, v = 0, rot = 0, p = 0 } zywy[o.id] = q
			local stoi = mowa and mowa.o == o
			q.p += dt
			local cel = (stoi or q.p % 9 > 6.6) and 0 or 1
			q.v += (cel - q.v) * (1 - math.exp(-6 * dt))
			q.a += q.v * dt * 1.25
			local x, y = o.biega[1] + cos(q.a) * o.biega[3], o.biega[2] + sin(q.a) * o.biega[3] * .8
			local r = stoi and G.kat(kot.x - o.x, kot.y - o.y) or cel == 1 and G.kat(-sin(q.a), cos(q.a) * .8) or q.rot
			local ro = ((r - q.rot + 180) % 360 - 180) * (1 - math.exp(-9 * dt))
			q.rot += ro o.x, o.y = x, y
			K.krok(q.st, dt, { v = q.v, skret = ro / max(dt, .001), przysp = 0, glowa = 0, gest = stoi and mowa.t < 1.2, mruga = czas % 3.1 < .12 })
		elseif o.karton then o.e = math.clamp((o.e or 0) + (Pa.otwarte("skryt") and dt or -dt) / .22, 0, 1) end
	end
	if mowa then
		local o, m = mowa.o, mowa
		m.t += dt
		local q = zywy[o.id]
		if o.rot and not o.biega and not o.spi then
			if not q then q = { st = K.nowy() } zywy[o.id] = q for _ = 1, 60 do K.krok(q.st, 1 / 30, wejscie(o, czas)) end end
			local w = wejscie(o, czas)
			w.glowa = math.clamp((G.kat(kot.x - o.x, kot.y - o.y) - o.rot + 180) % 360 - 180, -55, 55)
			w.gest = m.t < 1 and not o.miesza and not o.gra w.mruga = czas % 2.9 < .12
			K.krok(q.st, dt, w)
		end
		if odl(o.x, o.y) > 8 or not m.buy and m.t > 4.5 or kot.hp <= 0 then mowa = nil end
	end
	-- wejście pod szyld samo otwiera mapę; drugi raz dopiero po odejściu od bramy
	local br = BAZA[O.gdzie] and BAZA[O.gdzie].brama
	if br then
		if sc or prz then wBramie = true
		elseif kot.y < br.y0 or kot.x < br.x0 or kot.x > br.x1 then wBramie = false
		elseif kot.y > br.y1 and not wBramie and kot.hp > 0 then
			wBramie = true
			if Mi.brama and Mi.brama() then -- przed nauką brama tylko odsyła do starego kota
			elseif not Pa.cokolwiek() then Lu.stoj() mowa = nil Pa.otworz("mapa") end
		end
	end
	-- odejście zamyka okno
	if not Pa.otwarte("quest") then Qu.zdal = true end
	for _, o in l do
		local n = o.sklep and Ta.kto == o.sklep and "targ" or o.okno
		if n and Pa.otwarte(n) and odl(o.x, o.y) > 8.5 and not (n == "quest" and Qu.zdal) then Pa.zamknij(n) end
	end
end

-- ---------- rysowanie ----------
local OBW = setmetatable({}, { __mode = "k" })
local function obwodka(s) if not OBW[s] then OBW[s] = R.obwodka(s, cZOL, 2) end return OBW[s] end
local licz = 0
function Mi.duszki(dodaj, ekran, czas)
	licz += 1
	for _, o in OB[O.gdzie] or {} do
		if o.ukr or o.nie then continue end
		local s, dol = nil, 0
		if o.kot then
			if o.biega or mowa and mowa.o == o and not o.spi then
				-- kot na żywo: nowy obrazek co drugą klatkę
				local q = zywy[o.id]
				if q and (not q.s or licz % 2 == 0) then q.s = K.rysuj(q.st, q.rot or o.rot, Ms.KOTY[o.kot], o.k) end
				s = q and q.s
			end
			s = s or klatka(o, czas)
		elseif o.karton then s = karton(floor(o.e * 6 + .5)) if o.e == 0 and nad ~= o and not o.stoi then o.sam = s s = nil end
		elseif o.rys then s = o.rys(czas, o)
		elseif o.drogowskaz then o.s = o.s or Ms.drogowskaz() s = o.s end
		local X, Y = ekran(o.x, o.y)
		o.Y = Y
		if o.pole then o.px, o.py, o.pw, o.ph = X - O.cx - o.pole[1] // 2, Y - O.cy + o.pole[3], o.pole[1], o.pole[2] end -- rzecz narysowana na planszy: samo pole kliknięcia
		local w = s or o.sam
		if w then
			-- pole kliknięcia
			o.px, o.py, o.pw, o.ph = X - O.cx + w.ox + 2, Y - O.cy + w.oy - floor(o.z * R.KZ) + 2, w.w - 4, w.h - 4
			if s then dodaj(nad == o and obwodka(s) or s, o, o.z) end
		end
	end
	local ba = BAZA[O.gdzie]
	if not ba then return end
	-- towar wyłożony na ladzie to naprawdę to, co jest w sklepie
	for i, q in { { -2.7, .05 }, { -1.6, -.15 }, { -.3, .15 }, { 1.5, -.15 }, { 2.8, .15 } } do
		local t = Ta.towar(i % 2 == 1 and "bron" or "panc")[i + 1]
		if t and not t.sprz then dodaj(Rz.naZiemi(t.it, floor(czas * 4 + i) % 2), { x = ba.lada[1] + q[1], y = ba.lada[2] + q[2] }, 1.6) end
	end
	if BAZY[O.gdzie] then BAZY[O.gdzie].duszki(dodaj, ekran, czas) return end
	dodaj(ogien(floor(czas * 9) % 8), { x = OGN[1], y = OGN[2] }, 0)
	Mi.pod_ = Mi.pod_ or Ms.poduszka()
	dodaj(Mi.pod_, { x = 8.05, y = -8 }, 0)
	for _, a in auta do dodaj(auto(a.nr, a.p[2], floor(a.x * .9) % 2), a, 0) end
end
local function strzalka(x, y, k)
	for q = 0, 1 do local kk, o = q == 0 and INK or k, 2 - 2 * q O.pkt(x - 3 - o, y - 18 - o, 7 + 2 * o, 10 + 2 * o, kk) for i = 0, 8 do O.pkt(x - 8 + i - o, y - 9 + i, 17 - 2 * i + 2 * o, 1 + o, kk) end end
end
local function wymiary(m, X, Y)
	local o, l, w = m.o, J.t(m.txt):split("\n"), 0
	for _, t in l do w = max(w, O.szer(J.got(t))) end
	w = max(w + 28, m.buy and O.dlN(m.buy, 3) + 74 or 0)
	return l, w, #l * 18 + 16 + (m.buy and 40 or 0), math.clamp(X - w // 2, 6, max(6, O.FW - w - 6)), Y - floor((o.z + (o.siedzi and 2.5 or o.k and 2.2 or 2.9)) * R.KZ) - 8
end
-- o ile kamera podnosi się podczas rozmowy, żeby dymek nie chował się pod sercami i przyciskami okien
function Mi.kamera(ekran, gora)
	if not mowa then return 0 end
	local X, Y = ekran(mowa.o.x, mowa.o.y)
	local _, ky = ekran(kot.x, kot.y)
	local cy = math.clamp(ky - 24, O.FH / 2, max(O.FH / 2, O.MH - O.FH / 2)) - O.FH / 2
	local _, w, h, x, d = wymiary(mowa, X - O.cx, Y - cy)
	return math.clamp((x + w > O.FW - 4 * O.ikonaW - 14 and gora + 64 or x < 250 and gora + 70 or gora) + h - d, 0, 150)
end
local function dymek(ekran, gora)
	local m, o = mowa, mowa.o
	local X, Y = ekran(o.x, o.y)
	X -= O.cx
	local l, w, h, x, d = wymiary(m, X, Y - O.cy)
	Y = d
	local ile = floor(m.t * 38)
	local e = 1 - (1 - min(1, m.t * 6)) ^ 3
	local y = max(gora, Y - h) + floor((1 - e) * 10)
	-- litery pojawiają się po kolei
	O.zPamieci("dymek", `{o.id}{o.nr}{min(ile, #J.t(m.txt))}{x - X}`, w, h + 10, x, y, function()
		O.owal(0, 0, w, h, 7, PAP) O.owal(1, 1, w - 2, h - 2, 7, INK) O.owal(3, 3, w - 6, h - 6, 5, PAP)
		local dx = math.clamp(X - x, 16, w - 16)
		for i = 0, 7 do O.pkt(dx - 8 + i, h - 3 + i, 17 - 2 * i, 1, INK) end for i = 0, 5 do O.pkt(dx - 6 + i, h - 4 + i, 13 - 2 * i, 1, PAP) end
		local n = ile
		for i, t in l do if n > 0 then O.tekst(t:sub(1, n), 14, 11 + (i - 1) * 18, INK, nil, true) end n -= #t end
	end)
	if m.buy then
		local bw = O.dlN(m.buy, 3) + 46
		m.bw, m.bh, m.bx, m.by = bw, 32, x + (w - bw) // 2, y + h - 41
		local f = R.farba(PAL.ziel)
		O.zPamieci("dymekb", m.buy, m.bw, m.bh, m.bx, m.by, function()
			O.owal(0, 0, bw, 32, 5, INK) O.owal(2, 2, bw - 4, 28, 5, function(_, r) return r < 2 and f[1] or r > 21 and f[4] or f[2] end)
			local w3 = O.dlN(m.buy, 3)
			O.znak(o.ik, (bw - w3 - 18) // 2, 9) O.napisSr(m.buy, (bw - w3 - 18) // 2 + 18, 15, PAP, 3, true)
		end)
	end
	return { tx = x, ty = y, tw = w, th = h }
end
-- napisy, dymek i strzałki nad światem; mx, my = mysz (albo nic), zaj = miejsca, których nie zasłaniają nazwy łupów
function Mi.napisy(ekran, czas, mx, my, zaj, gora)
	nad = mx and not prz and not naBuy(mx, my, 0) and pod(mx, my, 0) or nil
	if BAZY[O.gdzie] then BAZY[O.gdzie].napisy(ekran, czas) end
	local okno = Pa.cokolwiek() -- przy otwartym oknie tabliczki znikają, żeby nie wchodziły na napisy
	for _, o in OB[O.gdzie] or {} do
		o.nx = nil
		if o.ukr or o.nie then continue end
		local X, Y = ekran(o.x, o.y)
		X -= O.cx Y -= O.cy
		if o.tab and not okno and not (mowa and mowa.o == o) then
			local w = O.dlN(o.tab, 2) + 32
			local x, y = X - w // 2, Y - floor(o.wz * R.KZ) - 26
			if x > -w and x < O.FW and y > -30 and y < O.FH then
				O.zPamieci("tabl" .. o.id, `{nad == o}{o.tab}{o.kol}`, w, 26, x, y, function()
					O.owal(0, 0, w, 26, 5, nad == o and (o.ramN and PAP or cZOL) or o.ramN or PAP) O.owal(1, 1, w - 2, 24, 5, INK) O.owal(3, 3, w - 6, 20, 3, R.farba(o.kol)[2]) O.owal(5, 5, w - 10, 16, 3, c(PAL.mapa))
					O.znak(o.ik, 9, 6) O.napisSr(o.tab, 26, 12, o.kolN or PAP, 2, true) -- kolN: barwa napisu, u schowków to ich rzadkość
				end)
				o.nx, o.ny, o.nw = x, y, w
				table.insert(zaj, { tx = x, ty = y, tw = w, th = 26 })
			end
		end
		if (o.okno == "quest" or o.stan) and not okno and not (mowa and mowa.o == o) then
			-- wykrzyknik: jest co wziąć; znak zapytania: złoty czeka z nagrodą, szary przypomina o zadaniu w toku
			local st = (o.stan or Qu.stan)()
			if st and not o.bezZn then O.napisSr(st == "nowe" and "!" or "?", X, Y - floor(o.wz * R.KZ) - 48 - (st == "ma" and 0 or floor(abs(sin(czas * 3.4)) * 7)), st == "ma" and c(PAL.szaryj) or cZOL, 5) end
		end
		if o.szyld then
			local q = o.szyld
			local function p(x, z) local a, b = ekran(x, o.y) return a - O.cx, b - O.cy - floor(z * R.KZ) end
			if nad == o then
				-- złota ramka wokół deski
				local x0, x1 = q[1] - .25, q[2] + .25
				local n = floor((x1 - x0) * R.KX)
				for i = 0, n do local a, b = p(x0 + (x1 - x0) * i / n, q[4] + .15) O.pkt(a - 1, b - 2, 3, 3, cZOL) a, b = p(x0 + (x1 - x0) * i / n, q[3] - .15) O.pkt(a - 1, b, 3, 3, cZOL) end
				for _, x in { x0, x1 } do local a, b = p(x, q[4] + .15) local _, d = p(x, q[3] - .15) O.pkt(a - 1, b - 2, 3, d - b + 5, cZOL) end
			end
			local a, b = p((q[1] + q[2]) / 2, q[4])
			if not Pa.otwarte("mapa") then strzalka(a, b - 8 - floor(abs(sin(czas * 4)) * 8), cZOL) end
		end
		if o.spi then
			-- chrapanie
			for i = 0, 2 do local t = (czas * .45 + i / 3) % 1 if t < .85 then O.napisSr("Z", X + 12 + floor(t * 16 + sin(t * 7) * 3), Y - floor((o.z + 1.7) * R.KZ) - floor(t * 34), PAP, t < .3 and 1 or 2) end end
		end
	end
	if O.gdzie == "zaulek" then
		-- para nad miską
		local X, Y = ekran(OGN[1], OGN[2])
		X -= O.cx Y -= O.cy + 22
		-- wiatr znosi ją w bok, żeby nie zasłaniała pyszczka zaklinacza
		for i = 0, 2 do
			local t = (czas * .36 + i / 3) % 1
			local r = floor(3 + t * 5)
			local x, y = X + 9 + floor(t * 30 + sin(t * 6 + i * 2) * 3) - r, Y + 4 - floor(t * 40) - r
			O.wz(x, y, 2 * r, 2 * r, function(q, s) return (q - r + .5) ^ 2 + (s - r + .5) ^ 2 < r * r and (x + q + y + s) % 2 == 0 and (t < .4 or (x + q) % 2 == 0) and PAP or nil end)
		end
	end
	if mowa then
		table.insert(zaj, dymek(ekran, gora))
		if mx and naBuy(mx, my, 0) then O.obrys(mowa.bx + 2, mowa.by + 2, mowa.bw - 4, mowa.bh - 4, 2, PAP) end
	end
	if zator > 0 then O.napisSr("ROAD BLOCKED, TRY AGAIN", O.FW // 2, floor(O.FH * .3), PAP, 3) end
	-- nazwa miejsca po wejściu
	if napis < 2.6 and not (prz and prz.faza ~= "otwiera") and (napis < 2.2 or napis % .1 < .06) then
		local e = 1 - (1 - min(1, max(0, napis - .15) * 3)) ^ 3
		local t, k = NAZWA[O.gdzie], O.FH > 500 and 5 or 4
		O.napisSr(t, O.FW // 2, floor(O.FH * (O.FH > 500 and .27 or .63) + (1 - e) * 24), PAP, k)
	end
end
local function kotekW(rot) return K.rysuj(kot.st, rot, Po.wyglad) end
-- ekran podróży (Przejazd.luau) należy się każdej zmianie planszy poza tymi, które mają własny obraz: komiksem, skokiem na tej samej planszy i dojściem do pojazdu w ciemności
local function ekran_()
	if prz.ek == nil then
		local od, n = O.gdzie, prz.n
		prz.ek = prz.faza ~= "otwiera" and not prz.tlo and not prz.tu and not (prz.taxi and prz.szlak) and { n = n, od = od, nazwa = NAZWA[n], rada = Pj.rada(), t = 0, dl = 0 } or false
		local e = prz.ek
		if e and not (prz.ulica or prz.szlak or prz.taxi) then
			local nora = Sf.wNorze(n) or Sf.wNorze(od)
			e.szyb = prz.wpada and "dol" or (prz.gora or prz.wspina) and "gora" or nil
			e.dl = (nora or n == "trening" or od == "trening") and .9 or e.szyb and 1.8 or prz.portal and 1.8 or 2.4
			if not e.szyb then e.got = Tl.gotowyBieg(n) end
			e.czeka = not e.szyb and not e.got
		elseif e then e.jazda = true e.t = -9 end
	end
	return prz.ek
end
-- czy ekran podróży zasłania teraz wszystko (wtedy świata pod nim nie trzeba rysować)
function Mi.pelna() return prz ~= nil and prz.gotowe == true and (prz.faza == "ciemno" or prz.faza == "jedzie") end
-- kółko przejścia, na samym wierzchu
function Mi.zaslona()
	if not prz then return end
	-- na drabinie koło trzyma się kotka, a nie ziemi pod nim
	local x, y = kot.sx, kot.sy - 18 - ((sc and (sc.rodz == "drabina" or sc.rodz == "wspina") or kot.scena and kot.scena.schodzi) and floor(kot.zz * R.KZ) or 0)
	local m = sqrt(max(x, O.FW - x) ^ 2 + max(y, O.FH - y) ^ 2) + 8
	local u = 0
	if prz.faza == "zamyka" then u = 1 - prz.t / ZAM u = u * u elseif prz.faza == "otwiera" then u = max(0, prz.t / OTW) u = u * u else prz.gotowe = true end
	-- za kołem: ulica, po której jedzie taksówka, leśna ścieżka albo otoczenie krainy; po podróży zostaje jej ostatni widok
	local ul = prz.ulica
	if prz.tlo and buffer.len(prz.tlo) >= O.FW * O.FH * 4 then O.kolo(x, y, m * u, prz.tlo) return end -- ostatnia strona komiksu
	if prz.tu then O.kolo(x, y, m * u) return end -- między piętrami sama ciemność
	if prz.szlak and prz.taxi then O.kolo(x, y, m * u, Tl.zaKolem(O.gdzie)) return end -- kotek dopiero przenosi się pod łuk
	local e, z = ekran_(), prz.z or 0
	if e and not e.jazda then
		-- dopóki krajobraz się liczy, za kołem jest ciemność; gotowy wyłania się z niej, gdy koło się zamknie
		local b = nil
		if e.czeka then
			if not e.got then e.got = Tl.gotowyBieg(e.n) end
			if e.got and prz.faza ~= "zamyka" then e.czeka, e.kolo, e.t = nil, true, 0 end
		end
		if not e.czeka then b = Pj.obraz(e, kotekW) end
		O.kolo(x, y, m * u, b)
		return
	end
	-- przy taksówce, wozie i ścieżce tablica zjeżdża, gdy ekran jest już cały
	if e and not prz.taxi and prz.faza ~= "zamyka" and e.t < 0 then e.t = 0 end
	local function tab(b) return e and e.t >= 0 and not prz.taxi and Pj.napisy(b, e) or b end
	if prz.woz then
		O.kolo(x, y, m * u, tab(Tl.las(prz.faza == "jedzie" and min(prz.t, Tl.CZASW) or prz.byl and Tl.CZASW + 1 or 0, prz.n, kotekW, nil, Kw.jazda, z)))
		return
	end
	if prz.szlak then
		O.kolo(x, y, m * u, tab(Tl.las(prz.faza == "jedzie" and min(prz.t, Tl.CZASL) or prz.byl and Tl.CZASL + 1 or 0, prz.n, kotekW, nil, nil, z)))
		return
	end
	O.kolo(x, y, m * u, tab(Tl.miasto(not ul and 0 or prz.faza == "jedzie" and min(prz.t, Tl.CZAS) or prz.byl and Tl.CZAS + 1 or 0, ul and prz.n or nil, kotekW, z)))
end
return Mi
