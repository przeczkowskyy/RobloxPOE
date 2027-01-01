--!native
--!optimize 2
-- Samouczek i dach treningowy: kroki nauki z celem na górze ekranu, stwory do ćwiczenia (bez łupu i doświadczenia), a w zaułku drabina na dach i stary kot.
-- Naukę można pominąć (Paweł, 31.12; wcześniej Karol chciał inaczej): w rozmowie albo przyciskiem pod tabliczką, a gracz i tak dostaje to, co dałaby lekcja. Kroki: ruch, walka, hełm, włóczka, księga, drzewko. Ciąg dalszy to kanały, tam prowadzi Slad.luau. Ka.st.lek = 2: nauka skończona.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Rz, Po, Um = require(script.Parent.Rzeczy), require(script.Parent.Postac), require(script.Parent.Umiejetnosci)
local Pa, Lu, Mi = require(script.Parent.Panele), require(script.Parent.Lupy), require(script.Parent.Miejsca)
local Zl, Tr = require(script.Parent.Zlecenia), require(script.Parent.Tropy) -- koty w bazach i ich roboty; ślady łapek
local Ka, Dz, Ma, Sl = require(script.Parent.Kampania), require(script.Parent.Dziadek), require(script.Parent.Mapa), require(script.Parent.Slad)
local floor, max, min, sqrt, sin, cos, pi = math.floor, math.max, math.min, math.sqrt, math.sin, math.cos, math.pi
local g = Random.new()
local c = O.c
local INK, PAP = R.INK, R.PAP
local Sa = { nr = nil } -- nr = który krok nauki trwa (nil = nauki nie ma)
local G, kot = nil, nil -- kot, wrogowie, nowy(typ, x, y, mo), kulka(x, y), dzwiek, krag, kostka, upusc, czas, daj, napis, dotyk, potrzeba, ekran, krok(nr)

-- ---------- miejsca ----------
Mi.START.trening = { -9, -7 }
Mi.nazwij("trening", "TRAINING ROOF")
local function doKanalow() Ka.st.wszedl = true Ka.wersja += 1 G.podroz(Ka.cel()) end -- z zaułka zawsze taksówką
-- w czasie pierwszej nauki nie ma dokąd uciec; bez niej taksówka nie rusza
local function wLekcji() return Sa.nr ~= nil and Ka.st.lek ~= 2 end
function Sa.trzyma()
	if not wLekcji() then return false end
	G.dzwiek("nie") G.napis("FINISH THE LESSON FIRST", c(PAL.czerj))
	return true
end
function Mi.brama()
	if Ka.st.lek == 2 then return false end
	G.dzwiek("nie") G.napis("TALK TO GRANDPA MOG FIRST", c(PAL.zloto))
	return true
end
Ma.zamek.kanal1 = function() return Ka.st.lek ~= 2 and "GRANDPA MOG'S LESSON FIRST" or nil end
Ma.zamek.zlom1 = function() return Ka.st.lek ~= 2 and "GRANDPA MOG'S LESSON FIRST" or Ka.zamek("zlom1") end
Ma.zamek.muzeum1 = function() return Ka.st.lek ~= 2 and "GRANDPA MOG'S LESSON FIRST" or Ka.zamek("muzeum1") end
Ma.dokad.muzeum1, Ma.dokad.zlom1 = Ka.celM, Ka.celZ
Ma.cel = { muzeum1 = Ka.celM, zlom1 = Ka.celZ, kanal1 = Ka.cel } -- to samo, ale tylko do odczytu: czyj zegar odnowy widać nad wyspą
Ma.zamek.zaulek = function() return wLekcji() and "FINISH THE LESSON FIRST" or nil end
Ma.dokad.kanal1 = function() Ka.st.wszedl = true return Ka.cel() end
-- strefa leśna: nazwy krain biorą się z ich własnych plików, a zamki z Kampanii; Ma.stan mówi mapie, których bossów gracz już pokonał
Ma.stan = function() return Ka.st end
-- po ostatnim bossie strefy dziadek opowiada, co dalej, a komiks włącza się, gdy gracz wybierze następną strefę: u dziadka albo na mapie (tak chciał Paweł, 1.01.2027)
-- id = opowieść, baza = dokąd potem trafia kotek, gdy = kiedy na gracza czeka; zawsze = można ją czytać od początku
local Sf, Las, Kx = require(script.Parent.Strefy), require(script.Parent.Las), require(script.Parent.Komiks)
local KOM = {
	{ id = "poczatek", zawsze = true, gdy = function() return false end },
	{ id = "las", baza = "oboz", gdy = function(s) return (s.trex or 0) > 0 and (s.las or 1) < 2 end, d = "The T-Rex is beaten, but Grimalkin ran away with the dog. Old Mog knows more." },
	{ id = "pustynia", baza = "karawan", gdy = function(s) return Sf.pustynia ~= nil and ((s[Las.L.las5.BOSS] or 0) > 0 or (s.las or 1) > 5) and (s.las or 1) < 7 end, d = "The king of the woods is beaten, but Grimalkin is gone again. Tell old Mog!" },
	{ id = "brama", baza = Sf.L[4] and "wioska" or nil, gdy = function(s) return Sf.pustynia ~= nil and (s[Las.L.pus5.BOSS] or 0) > 0 and (s.las or 1) < 12 end, d = "The Sphinx is beaten and the gate is open. Tell old Mog!" },
	{ id = "ruiny", baza = "ruiny", gdy = function(s) return Sf.L[5] ~= nil and (s[Las.L.sre5.BOSS] or 0) > 0 and (s.las or 1) < 17 end, d = "The castle has fallen, but Grimalkin got away again. Tell old Mog!" },
	{ id = "pieklo", baza = "przystan", gdy = function(s) return Sf.L[6] ~= nil and (s[Las.L.azt5.BOSS] or 0) > 0 and (s.las or 1) < 22 end, d = "Grimalkin is beaten! But where is his dog? Tell old Mog!" },
	{ id = "koniec", gdy = function(s) return Sf.L[6] ~= nil and (s[Las.L.pie5.BOSS] or 0) > 0 end, d = "It is over. Old Mog wants to hear everything." },
}
local function widzial(id) return Ka.st.komiks ~= nil and Ka.st.komiks[id] == true end
-- pierwszy komiks, na który gracz zasłużył, a jeszcze go nie widział
function Sa.czekaKomiks() for _, q in KOM do if Kx.O[q.id] and q.gdy(Ka.st) and not widzial(q.id) then return q end end return nil end
-- czy dziadek nie powiedział jeszcze, co dalej
local function nowina() local q = Sa.czekaKomiks() return q and (q.id == "koniec" or not (Ka.st.wie and Ka.st.wie[q.id])) and q or nil end
Sl.komiks, Sl.zl, Tr.czeka = nowina, Zl, Sa.czekaKomiks
-- dziadek już wszystko powiedział: pora wybrać na mapie następną strefę
Sl.dalej = function(x, y)
	local q = Sa.czekaKomiks()
	if not q or not q.baza then return nil end
	local z = Sf.L[Sf.strefa(q.baza)].n
	return { id = "dalej" .. q.id, t = `GO TO {z}`, d = "Open the map at the gate and pick the next land.", x = x, y = y, z = 3 }
end
-- komiks przed podróżą z mapy do nowej bazy; prawda = komiks sam zajmie się drogą
function Ma.komiks(m) local q = Sa.czekaKomiks() if q and q.baza == m then Sa.komiks(q.id) return true end return false end
-- pierwszy komiks: od razu po PLAY, zanim nowy gracz zobaczy zaułek
function Sa.poczatek()
	if Ka.st.lek == 2 or Ka.st.krokL or Ka.st.sam or kot.lvl > 1 or O.gdzie ~= "zaulek" or not Kx.O.poczatek or Ka.st.komiks and Ka.st.komiks.poczatek then return end
	Sa.komiks("poczatek", true)
end
function Sa.komiks(id, znowu)
	for _, q in KOM do if q.id == id then
		Pa.zamknijWszystko()
		Kx.otworz(id, function(obraz)
			Ka.st.komiks = Ka.st.komiks or {} Ka.st.komiks[id] = true Ka.wersja += 1
			Mi.zKomiksu(not znowu and q.baza or nil, obraz)
		end)
	end end
end
Ma.zamek.oboz = function() return Ka.zamek("oboz") end
-- zamek krainy to zamek jej pierwszego poziomu
for z = 2, #Sf.L do
	local s = Sf.L[z]
	if z > 2 then Ma.zamek[s.baza] = function() return Ka.zamek(s.baza) end end
	for i, n in s.kraje do Ma.KRAJ[n].n = Ka.POZ[n].kn or Ka.POZ[n].n Ma.zamek[n] = function() return Ka.zamek(Sf.poziomy(n)[1]) end end
end
Ma.zlec = Zl.naMapie
Ma.zamekP, Ma.ruszam, Ma.nazwaP = Ka.zamekP, Ka.zMapy, function(n) local b = require(script.Parent.Bestie).T[Ka.POZ[n].mini] return Ka.POZ[n].n, b and b.n end
table.insert(Mi.OB.zaulek, { id = "nadach", x = 8.45, y = 3.05, z = 0, st = { 8.45, 1.5 }, pole = { 56, 176, -172 }, tab = "TRAINING ROOF", ik = "atk", kol = PAL.nieb, wz = 5.6, gdy = function() if Ka.st.lek == 2 then G.podroz("trening") else Sa.zagadaj() end end })
table.insert(Mi.OB.zaulek, { id = "dziad", kot = "dziad", k = 1.22, x = 24, y = -13.5, z = 1.45, rot = 90, siedzi = true, st = { 24.6, -16.6 }, tab = Dz.NAZ, ik = "zadanie", kol = PAL.zielc, wz = 5.9, stan = function() return Ka.st.lek ~= 2 and "nowe" or (nowina() or Ka.st.krol > 0 and not Ka.st.podz) and "gotowe" or nil end, gdy = function() Sa.zagadaj() end })
-- w obozie leśnym dziadek siedzi na kłodzie przy ogniu i robi to samo, co w zaułku; ćwiczy się na polanie obok, a nie na dachu
local Ob = require(script.Parent.Oboz)
local Ce = require(script.Parent.Cel) -- pasek trafionego przeciwnika
table.insert(Mi.OB.oboz, { id = "o_dziad", kot = "dziad", k = 1.22, x = -5.9, y = -4.6, z = .86, rot = 72, siedzi = true, st = { -7.2, -7.4 }, tab = Dz.NAZ, ik = "zadanie", kol = PAL.zielc, wz = 5.3, stan = function() return (nowina() or Ka.st.krol > 0 and not Ka.st.podz) and "gotowe" or nil end, gdy = function() Sa.zagadaj() end })
-- na pustyni siedzi przy ogniu obok karawany
local Kw = Sf.pustynia and require(script.Parent.Karawan) or nil
if Kw then table.insert(Mi.OB.karawan, { id = "k_dziad", kot = "dziad", k = 1.22, x = -5.9, y = -5, z = .34, rot = 72, siedzi = true, st = { -7.4, -7.6 }, tab = Dz.NAZ, ik = "zadanie", kol = PAL.zielc, wz = 5, stan = function() return nowina() and "gotowe" or nil end, gdy = function() Sa.zagadaj() end }) end
-- w dalszych bazach miejsce dziadka podaje plik bazy (pole DZIAD)
for z = 4, #Sf.L do
	local b = Sf.L[z].baza
	local q = Mi.BAZY[b].DZIAD
	table.insert(Mi.OB[b], { id = b .. "_dziad", kot = "dziad", k = 1.22, x = q.x, y = q.y, z = q.z or 0, rot = q.rot, siedzi = true, st = q.st, tab = Dz.NAZ, ik = "zadanie", kol = PAL.zielc, wz = q.wz or 5, stan = function() return nowina() and "gotowe" or nil end, gdy = function() Sa.zagadaj() end })
end
Mi.dodaj("trening", {
	{ id = "wyjscie", x = 5.4, y = 15.7, z = 0, st = { 5.4, 12.6 }, pole = { 60, 80, -70 }, tab = "BACK TO ALLEY", ik = "dom", kol = PAL.czer, wz = 4.4, gdy = function() if not Sa.trzyma() then G.podroz("zaulek") end end },
})

-- ---------- stwory do ćwiczenia ----------
local ZAS_X, ZAS_Y = 17, 11.5 -- ile plandeki zajmują stwory
local function brzeg()
	-- miejsce na plandece z dala od kotka
	for _ = 1, 20 do
		local x, y = g:NextNumber(-ZAS_X, ZAS_X), g:NextNumber(-ZAS_Y, ZAS_Y)
		if (x - kot.x) ^ 2 + (y - kot.y) ^ 2 > 64 then return x, y end
	end
	return ZAS_X * (kot.x > 0 and -1 or 1), 0
end
local function wpusc(typ, n, mo)
	for _ = 1, n do
		local x, y = brzeg()
		local w = G.nowy(typ, x, y, mo or 1)
		w.tren, w.bezl, w.zly, w.lek = true, true, Sa.nr ~= nil, Sa.nr ~= nil
		if w.lek then w.mo = .4 end -- w lekcji same podchodzą, ale gryzą słabo
		G.krag(w.x, w.y, 1.4, .35)
		for _ = 1, 6 do G.kostka(w.x, w.y, .3, ({ PAL.papier, PAL.niebj, PAL.nieb })[g:NextInteger(1, 3)], 4) end
	end
end
local function ileZyje() local n = 0 for _, w in G.wrogowie do if w.tren and w.hp > 0 then n += 1 end end return n end
local function sprzatnij() for _, w in G.wrogowie do if w.tren then w.hp = 0 w.bezl = true end end end

-- ---------- kroki nauki ----------
local licz, bylHp, bylAnim = 0, {}, nil
local function odl(x, y) return sqrt((x - kot.x) ^ 2 + (y - kot.y) ^ 2) end
local function trafienia()
	-- ile razy oberwał worek treningowy
	for _, w in G.wrogowie do
		if w.typ == "kulka" then
			local b = bylHp[w]
			if b and w.hp < b - .5 then licz += 1 end
			bylHp[w] = w.hp
		end
	end
	return licz
end
local function ruchy(a) if kot.anim == a and bylAnim ~= a then licz += 1 end bylAnim = kot.anim return licz end
-- ---------- broń na start: gracz sam wybiera, czym chce walczyć; do broni dostaje jej pierwszą umiejętność ----------
local STARTOWE = { miecz = true, dlugi = true, luk = true, rozdzka = true }
local function dajBron(id)
	local b, t = Po.eq.bron1, Po.eq.bron2
	-- własna, już ulepszona broń wraca do plecaka; zwykła startowa po prostu się zamienia
	if b and (#b.bon > 0 or b.wers or not STARTOWE[b.id]) then Po.dodaj(b) end
	-- drewniana tarcza z pierwszego wyboru należy do zwykłego miecza: dzięki niej jest równie dobry jak dwa razy cięższy długi
	if t and t.start and id ~= "miecz" then Po.eq.bron2 = nil t = nil end
	if t and not Rz.razem(Rz.B[id], t.d) then Po.dodaj(t) Po.eq.bron2 = nil end
	Po.eq.bron1 = Rz.nowy(id)
	if id == "miecz" and not Po.eq.bron2 and Ka.st.lek ~= 2 then Po.eq.bron2 = Rz.nowy("tarczad", 1) Po.eq.bron2.start = true end
	Po.licz() Po.poZmianie() Um.wersja += 1
	Ka.st.bron = id Ka.wersja += 1
	G.dzwiek("zaloz") G.napis(Po.eq.bron1.d.n, c(PAL.zloto))
end
local function umieBron()
	-- pierwsza umiejętność trzymanej broni, zawsze na pasku: tego kroku nie da się zablokować
	local b = Um.bron()
	if not b then dajBron(Ka.st.bron or "miecz") b = Um.bron() end
	local id = Um.KOL[b][1]
	if not Um.zna[id] then Um.zna[id] = 1 Um.wersja += 1 end
	if not Um.gdzie(id) then Um.wloz(id, 1) end
	return id
end
local function mam(f) for _, q in Po.inne do if f(q) then return true end end return false end
local function maHelm() for _, l in { Po.plecak, Po.eq } do for _, it in l do if it == Sa.helm then return true end end end return false end
-- ---------- włóczka, księga i punkt: nauka daje je sama i pilnuje, żeby nie zabrakło ----------
local function ileUlepszen() local n = 0 for _, l in { Po.eq, Po.plecak } do for _, it in l do n += it.bon and #it.bon or 0 end end return n end
local function ileUmie() local n = 0 for _, lv in Um.zna do n += lv end return n end
local function ileHeksow() local n = 0 for _ in Po.kup do n += 1 end return n end
local function wloczka()
	-- pasuje do czegoś, co gracz ma: zwykle niebieska na nowy hełm
	for _, q in Po.inne do if q.d.wlo then for _, it in Po.eq do if Rz.moze(it, q) then return true end end end end
	for _, id in { "wl2", "wl3", "wl4" } do
		local w = Rz.nowy(id, 1)
		for _, it in Po.eq do if Rz.moze(it, w) then return Po.dodaj(w) end end
	end
	return false
end
local function tom()
	-- numer tomu na półce, który czegoś nauczy przy broni w łapie; gdy takiego nie ma, dziadek dokłada najcieńszy pasujący
	local b = Um.bron() or "miecz"
	for i, lv in Um.tomy do if Um.ileDa(lv, b) > 0 then return i end end
	for lv = 1, 10 do if Um.ileDa(lv, b) > 0 then if not Um.znajdz(lv) then Um.wyrzuc(1) Um.znajdz(lv) end return #Um.tomy end end
	return nil
end
local function heksKlasy() local b = Um.bron() for i, q in Po.KLASY do if q.br == b then return Po.KLASA[i] end end return Po.KLASA[1] end
-- t = cel, d i dt = podpowiedź na komputer i na telefon, ile = ile razy, x i y = gdzie skacze strzałka, wsk = co pokazuje w oknach (Pa.wskaz), mowa = co najpierw mówi dziadek
-- maks = zabezpieczenie: po tylu sekundach dziadek pomaga łapą, żeby nikt nie utknął
local KROKI = {
	{ id = "ruch", t = "WALK TO THE BIG PAW", d = "Walk with W A S D", dt = "Drag the left side of the screen to walk", x = 0, y = 0, ok = function() return odl(0, 0) < 2.4 end },
	{ id = "atak", t = "HIT THE TRAINING BALL", ile = 5, d = "Hold left click to attack", dt = "Hold the big sword button", x = 14.6, y = 0, z = 3.2, n = trafienia },
	{ id = "rol", t = "ROLL", ile = 2, d = "SPACE rolls: nothing hurts you then", dt = "The round arrow button rolls: nothing hurts you then", n = function() return ruchy("zryw") end },
	{ id = "lup", t = "PICK UP THE HELMET", d = "Click its name on the ground", dt = "Tap its name on the ground", maks = 40,
		rob = function() local it = Rz.nowy("helms", 1) it.tren = true Sa.helm = it Lu.upusc(it, kot.x + 1.5, kot.y - 1.5) end, ok = maHelm },
	{ id = "zaloz", t = "WEAR THE HELMET", d = "Open the BAG and click the helmet", dt = "Open the BAG and tap the helmet twice", wsk = function() return "zaloz", Sa.helm end, maks = 90, ok = function() return Po.eq.helm ~= nil end,
		pomoc = function()
			-- hełm z tej lekcji sam wskakuje na głowę, skądkolwiek
			local it = Sa.helm or Rz.nowy("helms", 1)
			for i, q in Po.plecak do if q == it then Po.plecak[i] = nil end end
			for i = #Lu.lista, 1, -1 do if Lu.lista[i].it == it then table.remove(Lu.lista, i) end end
			Po.eq.helm = it Po.licz() Po.poZmianie()
		end },
	{ id = "wlo", mowa = "l_wlo", t = "TIE THE YARN TO YOUR HELMET", d = "BAG, OTHERS tab, click the yarn, then click the helmet", dt = "BAG, OTHERS tab, tap the yarn twice, then tap the helmet", wsk = function() return "wlo" end, maks = 150,
		rob = function() licz = ileUlepszen() wloczka() end, ok = function() if ileUlepszen() > licz then return true end if G.czas() % 2 < .05 and not Pa.cokolwiek() then wloczka() end return false end },
	{ id = "tom", mowa = "l_tom", t = "READ THE SKILL BOOK", d = "Open SKILLS, click the book, OPEN it and pick a skill", dt = "Open SKILLS, tap the book, OPEN it and pick a skill", wsk = function() return "tom", not Pa.zajety() and tom() or nil end, maks = 150,
		rob = function() licz = ileUmie() tom() end, ok = function() return ileUmie() > licz and not Pa.zajety() end },
	{ id = "umie", t = "USE YOUR SKILL ON THE RATS", ile = 5, d = "Press Q: it is on the bar at the bottom", dt = "Tap the first skill button", rob = function() umieBron() Pa.zamknijWszystko() wpusc("szczur", 5, .6) end, n = function() return 5 - ileZyje() end },
	{ id = "klasa", mowa = "l_drz", t = "CHOOSE YOUR CLASS", d = "Open the SKILL TREE and click a big hex twice", dt = "Open the SKILL TREE and tap a big hex until it says yes", wsk = function() return "klasa", heksKlasy() end,
		rob = function() if kot.lvl < 2 then G.daj(0, max(1, G.potrzeba() - kot.exp)) end end, ok = function() return Po.klasa ~= nil end },
	{ id = "punkt", t = "SPEND YOUR SKILL POINT", d = "Click the hex under the arrow. Every level gives one point", dt = "Tap the hex under the arrow twice. Every level gives one point", wsk = function() return "punkt", Po.polec() end, maks = 120,
		rob = function() licz = ileHeksow() if Po.punkty < 1 and Ka.st.lek ~= 2 then Po.punkty += 1 Po.wersjaD += 1 Po.licz() end end, ok = function() return ileHeksow() > licz or Po.punkty < 1 end,
		pomoc = function() local i = Po.polec() if i then Po.kupuj(i) end end },
	{ id = "final", mowa = "l_fin", t = "LAST TEST: THE BRUTE", ile = 4, d = "Roll out of the red mark before he hits", dt = "Roll out of the red mark before he hits", rob = function() Pa.zamknijWszystko() wpusc("szczur", 3, .7) wpusc("osilek", 1, .7) kot.hp, kot.mp = kot.mhp, kot.mmp end, n = function() return 4 - ileZyje() end },
}
Sa.KROKI = KROKI
local czeka, zrobiony, trwa = 0, nil, 0 -- przerwa po zaliczonym kroku, żeby zdążyć przeczytać DONE; trwa = ile sekund gracz próbuje (bez rozmów)
local function zacznij(i)
	Sa.nr = i licz, bylAnim, trwa = 0, kot.anim, 0
	table.clear(bylHp)
	zrobiony = nil
	if Ka.st.lek ~= 2 then Ka.st.krokL = i Ka.wersja += 1 end
	local k = KROKI[i]
	if G.krok then G.krok(i, k.id) end
	if k.rob then k.rob() end
	if k.mowa then Pa.zamknijWszystko() Dz.otworz(k.mowa) end
end
local function koniec()
	Sa.nr, zrobiony = nil, nil
	sprzatnij()
	Pa.zamknijWszystko()
	if Ka.st.lek ~= 2 then
		Ka.st.sam, Ka.st.lek, Ka.st.krokL = true, 2, nil Ka.wersja += 1
		Ka.st.rady = Ka.st.rady or {}
		for _, q in { "wlo", "tom", "punkt" } do Ka.st.rady[q] = true end -- to już było na lekcji
		umieBron()
		G.daj(150, 0)
		if G.krok then G.krok(#KROKI + 1, "finished") end
	end
	if Sa.helm then Sa.helm.tren = nil end
end

-- pominięcie: ta sama nagroda, co po lekcji (hełm, włóczka, księga, drugi poziom i złoto), a krótkie podpowiedzi pokażą się później same
function Sa.pomin()
	local pierwsza = Ka.st.lek ~= 2
	if pierwsza then
		umieBron()
		if not maHelm() and not Po.eq.helm then Po.eq.helm = Sa.helm or Rz.nowy("helms", 1) end
		for i = #Lu.lista, 1, -1 do if Lu.lista[i].it == Sa.helm then table.remove(Lu.lista, i) end end
		if ileUlepszen() < 1 and not mam(function(q) return q.d.wlo end) then Po.dodaj(Rz.nowy("wl2", 1)) end
		if ileUmie() < 2 then tom() end
		if kot.lvl < 2 then G.daj(0, max(1, G.potrzeba() - kot.exp)) end
		Po.licz()
	end
	koniec()
	if pierwsza then for _, q in { "wlo", "tom", "punkt" } do Ka.st.rady[q] = nil end end
	G.napis("LESSON SKIPPED", c(PAL.zloto))
	if O.gdzie == "trening" then G.podroz("zaulek") end
end

-- ---------- rozmowy, które prowadzą naukę ----------
local POMIN = { "SKIP THE LESSON", function() Sa.pomin() end, PAL.szary }
local TRE, W = "trening", Dz.W
function Sa.ruszNauke() local i = Ka.st.lek ~= 2 and math.clamp(tonumber(Ka.st.krokL) or 1, 1, #KROKI) or 1 if O.gdzie == TRE then zacznij(i) else Sa.zaraz = i G.podroz(TRE) end end
-- broń: ikona na dużym przycisku; wybór zmienia tylko startową broń, własna wraca do plecaka
local function wybor(id, n, k) return { n, function() dajBron(id) return "uczyc" end, k, ik = function() return Rz.ikona({ id = id }) end } end
W.start = {
	t = { "Psst! Kitten! Yes, you.\nCome closer, my voice is not what it was.", "You know what GRIMALKIN did. He has our light and our dog,\nand his spilled magic woke up the rats, the scrap and the bones.\nSo we broke into the CITY MUSEUM. Swords! Bows! Wands!", "The museum left four things for you. What will you fight with?\nSWORD: quick, with a shield. LONG SWORD: slow and heavy.\nBOW: far and fast. STAFF: magic that explodes." },
	bh = 72, op = { wybor("miecz", "SWORD", PAL.czerc), wybor("dlugi", "LONG SWORD", PAL.szary), wybor("luk", "BOW", PAL.ziel), wybor("rozdzka", "STAFF", PAL.fioletc) },
}
W.bron = { t = { "Changed your mind? Good cats do.\nWhat will you fight with?" }, bh = 72, op = W.start.op }
W.uczyc = {
	t = { function() local b = Um.bron() return `A {b == "luk" and "bow" or b == "rozdzka" and "staff" or "sword"}! Good taste.\nNow come up to my roof. I will show you how to stay alive.` end },
	op = { { "TEACH ME, GRANDPA!", function() Sa.ruszNauke() end, PAL.ziel }, POMIN, { "OTHER WEAPON", "bron" } },
}
W.nowa = { t = { "You! You ran away from my lesson last time.\nNobody told you about yarn, books and the tree, did they?" }, op = { { "TEACH ME, GRANDPA!", function() Sa.ruszNauke() end, PAL.ziel }, POMIN } }
W.dalej = { t = { "You left in the middle of my lesson!\nCome, we finish what we started." }, op = { { "YES, TEACH ME", function() Sa.ruszNauke() end, PAL.ziel }, POMIN, { "OTHER WEAPON", "bron" } } }
W.l_wlo = { t = { "Look at you, a real helmet cat!\nNow the best trick of all: YARN.", "It is torn from the Great Yarn. Tie a ball to an item\nand the item wakes up with one new random bonus.", "BLUE yarn is for plain items. PURPLE and GOLDEN balls\nadd more, one after another. Rare STYLE balls let you choose.\nTake this blue one and tie it to your helmet." }, op = { { "GIVE ME THE YARN", function() end, PAL.ziel } } }
W.l_tom = { t = { "Skills live in BOOKS. Rats love to steal them.\nRead one, pick a skill, and it jumps on your bar.", "The thicker the book, the better the skills.\nReading about a skill you know makes it stronger.\nHere, my old one. Mind the fish stains." }, op = { { "GIVE ME THE BOOK", function() end, PAL.ziel } } }
W.l_drz = { t = { "You grew! Every level gives you 1 point for the SKILL TREE.\nThat is where real power comes from.", "But first: who are you?\nWARRIOR: strong and hard to kill. RANGER: quick and lucky.\nMAGE: big spells. You choose only ONCE, so look around first." }, op = { { "SHOW ME THE TREE", function() Pa.otworz("drzewo") Pa.naHeks(heksKlasy()) end, PAL.ziel } } }
W.l_fin = { t = { "One last thing. Big ones draw a RED MARK before they hit.\nInside the mark: pain. Outside: dinner time.\nShow me that you can roll!" }, op = { { "I AM READY", function() end, PAL.ziel } } }
W.koniec = {
	t = { "Not bad! My knee hurts just from looking at you.\nHere, 150 gold. Buy yourself something sharp.", "The SEWERS are your real exam. The RAT KING sits\nthree floors down. Follow the golden arrow around you:\nthat is me, whispering where to go next.", "Beat a land's boss and the taxi will know the road\nto the next one. That is how we take the city back." },
	op = { { "TO THE TAXI", doKanalow, PAL.ziel }, { "BACK TO THE ALLEY", function() G.podroz("zaulek") end }, { "STAY AND TRAIN", function() end, PAL.szary } },
}
table.insert(W.menu.op, 7, { "REPEAT THE LESSON", function() Sa.ruszNauke() end })
W.krol = { t = { "You did WHAT?! The Rat King... beaten?\nI felt it, you know. My whiskers stopped shaking.", "He will crawl back, kings always do, and with better loot.\nBut the paw prints lead further, out to the old JUNKYARD.\nThe taxi knows the road. Mind the dog. He is... large." }, op = { { "THANK YOU, GRANDPA", "menu", PAL.ziel } } }
function Dz.trening() local cw = Mi.BAZY[O.gdzie] and Mi.BAZY[O.gdzie].CWICZ if cw then Lu.dojdz({ x = cw[1], y = cw[2], zas = .9, gdy = function() end }) elseif O.gdzie ~= TRE then G.podroz(TRE) end end
-- „dokąd iść": zależy od tego, co gracz już zrobił
function Dz.dokad()
	local s = Ka.st
	if Mi.BAZY[O.gdzie] then local z = Sf.strefa(O.gdzie) local i = math.clamp((s.las or 1) - (z - 2) * 5, 1, 5) return Mi.BAZY[O.gdzie].dokad(i, Ma.KRAJ[Sf.L[z].kraje[i]].n) end
	if s.krol > 0 then return "The sewers are clear for now. The Rat King comes back\nafter a while, so hunt him for legendary gear.\nThe next land is the JUNKYARD. Take the taxi." end
	if not s.wszedl then return "Go to the big gate by the street and take the taxi.\nThe first floor is THE OLD DRAIN. Rusty lives there\nand he pays well for smashing rat nests." end
	if s.naj == 1 then return "THE OLD DRAIN. Smash the nests for gear, then find\nGNAW THE DIGGER. He sits on the way down.\nStuck? Train on the roof and upgrade your sword." end
	if s.naj == 2 then return "FLOODED HALLS. Follow the green water.\nBIG GLOOP guards the hole. He splits when you hit him,\nso keep moving. Old Finn lost a lantern there too." end
	return "RAT KING'S COURT. Drink your flasks early,\nroll out of the red marks, and do not chase his little rats.\nBreak them only when they surround you."
end
-- co dziadek mówi po ostatnim bossie strefy, zanim włączy się komiks
local NOWINY = {
	las = { "You beat the T-REX?! And HE still got away. Typical Grimalkin.\nHe never could sit still. Or share.", "Two sets of prints lead out of the museum, straight to the woods.\nOne cat, one dog. And the dog ones are bigger than last week.\nI do not like that.", "There is a camp in the WILDWOOD and a taxi that goes there.\nReady? Say the word, or pick it on the map yourself." },
	pustynia = { "The king of the woods is down! And HE jumped into a hollow log\nand never came out of it. I looked. Twice.", "You saw PICKLE? As big as YOU? With red eyes?\nOh, this is bad. That word is starting to work.", "He dropped this stone: a map to the LOST SANDS.\nCamels smell, but they are faster than my knee. Shall we?" },
	brama = { "He tricked a SPHINX and opened a gate in TIME.\nWho builds a gate in time? And who leaves it open?", "And PICKLE looked back at you? Good.\nThen there is still a dog in there.", "The gate will not wait for us.\nHold my hat. We jump when you say so." },
	ruiny = { "An advisor to a KING! He always wanted a big chair.\nI was a leader too. I got a cardboard box.", "He left through his portal again, and it still smells\nlike cocoa and hot stone. PICKLE hardly fit through.", "One more jump. This time he has nowhere left to run.\nSay when." },
	pieklo = { "You beat HIM! Grimalkin himself!\nAnd he only wanted more than one fish bone. Silly cat.", "But the leash snapped, CERBERUS is loose and he dug a hole\nall the way down. If he opens the door there,\nit will rain cat demons.", "We promised to bring that dog home.\nSo. Down we go. Ready?" },
	koniec = { "You are back! All nine lives? Let me count them.", "And who is that behind your leg? So small! So loud!\nSit down, kitten. I want to hear everything.\nThe part with the tail twice." },
}
-- wszystkie komiksy po kolei: dla dziadka i dla okna QUESTS
function Sa.komiksy() local l = {} for _, k in KOM do if Kx.O[k.id] then table.insert(l, { id = k.id, tyt = Kx.O[k.id].tyt, jest = k.zawsze or Sa.proba or widzial(k.id) }) end end return l end
do local Kr = require(script.Parent.Kronika) Kr.komiksy, Kr.komiks = Sa.komiksy, function(id) Sa.komiks(id, true) end end
-- ilu ostatnich bossów stref już padło: od tego zależy koniec opowieści dziadka
function Dz.postep() local s, n = Ka.st, 0 if (s.trex or 0) > 0 then n = 1 for z = 2, #Sf.L do if (s[Las.L[Sf.L[z].kraje[5]].BOSS] or 0) > 0 then n = z end end end return n end
function Sa.zagadaj()
	for _, w in { W.menu, W.walka } do for _, q in w.op do if q[1]:sub(1, 9) == "TRAINING " then q[1] = O.gdzie == "oboz" and "TRAINING GLADE" or Mi.BAZY[O.gdzie] and "TRAINING GROUND" or "TRAINING ROOF" end end end
	if Ka.st.lek ~= 2 then Dz.otworz(Ka.st.krokL and "dalej" or Ka.st.sam and "nowa" or "start") return end
	W.lore.t = Dz.lore()
	local q = Sa.czekaKomiks()
	if q then
		-- najpierw rozmowa; drugi raz dziadek powtarza tylko ostatnie zdanie i pyta, czy ruszamy
		local t, byla = NOWINY[q.id], not nowina()
		if byla and q.id ~= "koniec" then t = { t[#t] } end
		Ka.st.wie = Ka.st.wie or {} if not Ka.st.wie[q.id] then Ka.st.wie[q.id] = true Ka.wersja += 1 end
		W.nowina = { t = t, op = { { q.baza and "LET'S GO!" or "TELL THE STORY", function() Sa.komiks(q.id) end, PAL.ziel }, { "ASK SOMETHING", "menu" }, { "NOT YET", function() end, PAL.szary } } }
		Dz.otworz("nowina")
		return
	end
	-- obejrzane komiksy można przeczytać jeszcze raz
	if not W.menu.kom then
		W.menu.kom = true table.insert(W.menu.op, 8, { "COMICS", "komiksy", PAL.fiolet })
	end
	if W.menu.kom then
		local l = {}
		for _, k in Sa.komiksy() do if k.jest then table.insert(l, { k.tyt, function() Sa.komiks(k.id, true) end, PAL.fiolet }) end end
		table.insert(l, { "BACK", "menu", PAL.szary })
		W.komiksy = { t = { "Ah, the picture books! My eyes are bad,\nbut I still smell the ink. Which one?" }, op = l }
	end
	if Ka.st.krol > 0 and not Ka.st.podz then Ka.st.podz = true Ka.wersja += 1 Dz.otworz("krol") return end
	Dz.otworz("menu")
end

-- ---------- podpowiedzi: każda raz, wtedy gdy rzecz pojawi się pierwszy raz ----------
local RADY = {
	{ id = "wlo", t = "YOUR FIRST YARN", d = "One random bonus for one item. Save it for gear you want to keep.", okno = 2, gdy = function() return mam(function(q) return q.id == "wl2" or q.id == "wl3" or q.id == "wl4" end) end },
	{ id = "styl", t = "STYLE YARN", d = "You choose the bonus: fire, luck, speed... Only 2 fit on one item.", okno = 2, gdy = function() return mam(function(q) return q.d.kr == "styl" end) end },
	{ id = "tecza", t = "RAINBOW YARN", d = "One more bonus over the limit. Keep it for the best thing you own.", okno = 2, gdy = function() return mam(function(q) return q.id == "wlt" end) end },
	{ id = "chaos", t = "CHAOS YARN", d = "It doubles a bonus or curses the item. Once per item, no way back!", okno = 2, gdy = function() return mam(function(q) return q.id == "wlc" end) end },
	{ id = "tom", t = "SKILL TOME", d = "Open SKILLS and read it to learn or improve a skill.", okno = 3, gdy = function() return #Um.tomy > 0 end },
	{ id = "punkt", t = "SKILL POINT", d = "Open the SKILL TREE. The first big hex chooses your class.", okno = 4, gdy = function() return Po.punkty > 0 and kot.lvl > 1 end },
	{ id = "zdrowie", t = "LOW HEALTH", d = "Press 1 to drink the red flask. It refills by itself.", dt = "Tap the red flask in the corner. It refills by itself.", gdy = function() return kot.hp > 0 and kot.hp < kot.mhp * .35 end },
	{ id = "torba", t = "BAG IS FULL", d = "The SHOPKEEPER at your base buys everything you do not need.", gdy = function() return Po.wolny() == nil end },
}
local rada, radaT, radaP = nil, 0, 0 -- pokazywana podpowiedź, jak długo, przerwa przed następną
local function rady(dt)
	-- w walce za zamkniętą bramą dziadek nie gada o włóczkach: rada wraca po walce, zostaje tylko ta o zdrowiu
	local walka = Ka.zamknieta()
	if walka and rada and rada.id ~= "zdrowie" then if radaT < 5 then Ka.st.rady[rada.id] = nil end rada = nil radaP = 4 end
	if rada then
		radaT += dt
		if radaT > 10 or rada.okno and radaT > 1 and Pa.cokolwiek() then rada = nil radaP = 4 end
		return
	end
	radaP -= dt
	if radaP > 0 or Ka.st.lek ~= 2 or Sa.nr or Mi.zajety() or Pa.cokolwiek() then return end
	radaP = .5
	Ka.st.rady = Ka.st.rady or {}
	for _, r in RADY do
		if not Ka.st.rady[r.id] and (not walka or r.id == "zdrowie") and r.gdy() then rada, radaT = r, 0 Ka.st.rady[r.id] = true Ka.wersja += 1 G.dzwiek("kartka") return end
	end
end

-- ---------- upływ czasu ----------
function Sa.start(x) G = x kot = x.kot Sl.start(x) Zl.start(Ka.gra()) Tr.start(Ka.gra()) for _, b in Mi.BAZY do b.gra(x) end end
local bylo, powitany, fala = false, false, 0
-- woła gra po każdym wejściu na planszę
function Sa.wejdz(n)
	if Sa.nr and n ~= TRE then Sa.nr = nil end
	if n ~= TRE then return end
	if not bylo then bylo = true G.kulka(14.6, 0) G.kulka(-14.6, 0) end
	for i = #G.wrogowie, 1, -1 do if G.wrogowie[i].tren then table.remove(G.wrogowie, i) end end
	fala = 0
	if Sa.zaraz then local i = Sa.zaraz Sa.zaraz = nil zacznij(i) end
end
function Sa.krok(dt)
	Dz.krok(dt)
	Zl.krok(dt) Tr.krok()
	if Dz.otwarte() then kot.niet = max(kot.niet, .6) return end
	trwa += dt
	rady(dt)
	-- nowy gracz: stary kot zaczepia go sam
	if Ka.st.lek ~= 2 and not powitany and O.gdzie == "zaulek" and not Mi.zajety() and not Pa.cokolwiek() and G.czas() > 1.2 then powitany = true Sa.zagadaj() return end
	Sl.krok(dt)
	if Sl.dzwiek then Sl.dzwiek = nil if not Sa.nr then G.dzwiek("kartka", .8) end end
	if O.gdzie ~= TRE then return end
	local k = Sa.nr and KROKI[Sa.nr]
	if k then
		if zrobiony then
			czeka -= dt
			if czeka <= 0 then
				if Sa.nr < #KROKI then zacznij(Sa.nr + 1) else koniec() Dz.otworz("koniec") end
			end
			return
		end
		kot.mp = min(kot.mmp, kot.mp + kot.mmp * .25 * dt)
		if not Po.eq.bron1 then umieBron() end
		local ok
		if k.maks and trwa > k.maks then ok = true if k.pomoc then k.pomoc() end
		elseif k.n then ok = k.n() >= k.ile else ok = k.ok() end
		-- kto padł w nauce, dostaje kolejną próbę z pełnym zdrowiem
		if ok then
			zrobiony, czeka = true, 1.1
			G.dzwiek("poziom", .45, 1.2) G.krag(kot.x, kot.y, 2.4, .4)
			for _ = 1, 10 do G.kostka(kot.x, kot.y, 1.6, ({ PAL.zloto, PAL.papier, PAL.zielj })[g:NextInteger(1, 3)], 5) end
		end
		return
	end
	-- wolny trening: plandeka jest cały czas pełna, a mana szybko wraca
	kot.mp = min(kot.mmp, kot.mp + kot.mmp * .12 * dt)
	fala -= dt
	if fala <= 0 then
		fala = .5
		local n = ileZyje()
		if n < 20 and Ka.st.lek == 2 then
			local r = g:NextNumber()
			wpusc(r < .74 and "szczur" or r < .92 and "proca" or "osilek", n < 12 and 3 or 1, 1)
		end
	end
end

-- ---------- napisy ----------
-- przycisk pod tabliczką nauki: pierwsze kliknięcie pyta, drugie pomija
local guzP, pewny = nil, -9
function Sa.wcisk(x, y)
	local q = guzP
	if not q or x < q.x or y < q.y or x >= q.x + q.w or y >= q.y + q.h then return false end
	if G.czas() - pewny < 4 then pewny = -9 Sa.pomin() else pewny = G.czas() G.dzwiek("klik") end
	return true
end
Sl.zaslania = Pa.zaslania
-- strzałka w otwartych oknach: rysowana na samym wierzchu
function Sa.wskaz(czas)
	if zrobiony or Dz.otwarte() or Mi.zajety() then return end
	local k = Sa.nr and O.gdzie == TRE and KROKI[Sa.nr]
	if not (k and k.wsk) then return end
	local co, it = k.wsk()
	if (co == "klasa" or co == "punkt") and Pa.otwarte("drzewo") and Sa.srodek ~= it then Sa.srodek = it if co == "klasa" then Pa.naHeks(it) end end
	local x, y, wGore = Pa.wskaz(co, it)
	if x then Dz.strzalka(x, y, czas, wGore) end
end
function Sa.rysuj(ekran, czas, gora)
	guzP = nil
	if Mi.zajety() or Dz.otwarte() then return end
	local function wSwiecie(x, y, z) local X, Y = ekran(x, y) Dz.strzalka(math.clamp(X - O.cx, 26, O.FW - 26), math.clamp(Y - O.cy - floor((z or 1) * R.KZ), gora + (O.FH < 515 and 40 or 70), O.FH - 90), czas) end
	-- nowy cel przez chwilę stoi na środku, z głową dziadka; potem zwija się pod serca
	local cel = not Sa.nr and not rada and not Pa.cokolwiek() and not Ce.zajety and Sl.cel
	local duzy = cel and Sl.nowy < 6
	if cel then Sl.rysuj(ekran, czas, gora, duzy, Dz.strzalka) end
	local k = Sa.nr and O.gdzie == TRE and KROKI[Sa.nr] or rada or duzy and cel
	if not k then return end
	-- tabliczka: głowa dziadka, cel i podpowiedź
	local tel = O.FH < 515
	local t = zrobiony and "WELL DONE!" or k.t .. (k.ile and `  {min(k.ile, max(0, k.n and floor(k.n()) or 0))}/{k.ile}` or "")
	local d = G.dotyk and k.dt or k.d or ""
	local sz = tel and 2 or 3
	local w = max(O.dlN(t, sz), O.szer(d)) + 70
	local h = tel and 44 or 52
	-- między sercami a przyciskami; gdy się nie mieści, pod nimi
	local l0, l1 = 3 * O.serceW + 54, O.FW - 4 * O.ikonaW - 12
	local x, y = (O.FW - w) // 2, gora
	local pasek = false -- na telefonie stoi najwyżej, obok przycisków Robloxa
	if x < l0 or x + w > l1 then
		if w < l1 - l0 then x = l0 + (l1 - l0 - w) // 2
		elseif gora >= h + 6 and Sa.p0 and w <= Sa.p1 - Sa.p0 then x, y, pasek = Sa.p0 + (Sa.p1 - Sa.p0 - w) // 2, 4, true
		else y = gora + max(O.serceH, O.ikonaH) + 8 end
	end
	-- pasek życia trafionego przeciwnika ma pierwszeństwo, rada schodzi pod niego, a na telefonie nad umiejętności
	if k == rada and Ce.zajety and Ce.dol then if tel then x, y, pasek = (O.FW - w) // 2, O.FH - 106 - h, false else y = max(y, Ce.dol) end end
	if Pa.zaslania(x, y, w, h) then
		-- okno zasłania górę: sama podpowiedź na dole ekranu
		if d and not Pa.kartaHeksa() then O.napisSr(d:upper(), O.FW // 2, O.FH - 16, c(PAL.zloto), O.dlN(d, 2) < O.FW - 20 and 2 or 1) end
		return
	end
	O.zPamieci("nauka", `{t}{d}{w}{sz}`, w, h, x, y, function()
		O.owal(0, 0, w, h, 7, PAP) O.owal(1, 1, w - 2, h - 2, 7, INK) O.owal(3, 3, w - 6, h - 6, 5, c(PAL.mapa))
		O.napisSr(t, 56, tel and 15 or 18, zrobiony and c(PAL.zielj) or c(PAL.zloto), sz, true)
		O.tekst(d, 56, h - 18, PAP)
	end)
	O.ikonaSr(Dz.glowa(.8), x + 28, y + h // 2 + (czas % 2 < 1 and 0 or 1))
	if k == rada then
		if k.okno then local bx, by = Pa.przycisk(k.okno) Dz.strzalka(bx + O.ikonaW // 2, by + O.ikonaH + 6, czas, true) end
		return
	end
	if k == cel then return end
	if zrobiony then return end
	do
		local t = czas - pewny < 4 and "SURE? CLICK AGAIN" or "SKIP THE LESSON"
		if G.dotyk and czas - pewny < 4 then t = "SURE? TAP AGAIN" end
		local gw, gh = O.dlN(t, 2) + 20, tel and 26 or 24
		local gx, gy = pasek and x or x + w - gw, y + h + 4
		guzP = { x = gx, y = gy, w = gw, h = gh }
		O.owal(gx, gy, gw, gh, 5, INK) O.owal(gx + 2, gy + 2, gw - 4, gh - 4, 3, c(czas - pewny < 4 and PAL.czer or PAL.guzik))
		O.napisSr(t, gx + gw // 2, gy + gh // 2 - 1, PAP, 2)
	end
	if k.x then wSwiecie(k.sx or k.x, k.sy or k.y, k.z) end
end
return Sa
