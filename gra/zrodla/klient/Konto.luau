-- Konto: zamienia stan gry na zwykłe tabele i z powrotem, prosi serwer o zapis i wczytuje go przy wejściu. Samo zapisywanie robi serwer (zrodla/serwer/Zapis).
local Run, RS, Players = game:GetService("RunService"), game:GetService("ReplicatedStorage"), game:GetService("Players")
local PAL = require(script.Parent.Paleta)
local Rz, Po, Um = require(script.Parent.Rzeczy), require(script.Parent.Postac), require(script.Parent.Umiejetnosci)
local Qu, Ka, Ta = require(script.Parent.Questy), require(script.Parent.Kampania), require(script.Parent.Targ)
local floor, clamp = math.floor, math.clamp
local Ko = { zapis = false }
local F = nil -- folder z połączeniami do serwera

-- ---------- rzeczy ----------
local function bonus(b) return b and { b[1], b[2], b.styl and "s" or b.x2 and "x" or nil } or nil end
local function zBonusu(q)
	if type(q) ~= "table" or type(q[1]) ~= "string" or type(q[2]) ~= "number" or not Rz.NAZ[q[1]] then return nil end
	return { q[1], q[2], styl = q[3] == "s" or nil, x2 = q[3] == "x" or nil }
end
function Ko.rzecz(it)
	if it.d.kr then return { i = it.id, n = it.ile } end
	local b = {}
	for i, q in it.bon do b[i] = bonus(q) end
	return { i = it.id, w = it.wers, l = it.lv, y = it.wym and 1 or nil, b = #b > 0 and b or nil, g = it.gn, r = it.run and #it.run > 0 and table.clone(it.run) or nil, p = bonus(it.pre), p2 = bonus(it.pre2), t = bonus(it.tecz), c = it.chaos and { t = it.chaos.t, b = bonus(it.chaos.b) } or nil }
end
function Ko.zRzeczy(q)
	if type(q) ~= "table" then return nil end
	if Rz.W[q.i] then local n = clamp(floor(tonumber(q.n) or 1), 1, Rz.W[q.i].stos) return Rz.nowy(q.i, n) end
	local d = Rz.B[q.i]
	if not d then return nil end -- rzecz, której już nie ma w grze
	local it = Rz.nowy(q.i) -- bez rzadkości: zwykła broń, a wersję wpisuje dopiero zapis
	it.bon = {}
	for _, x in type(q.b) == "table" and q.b or {} do local b = zBonusu(x) if b and #it.bon < Rz.MAKS then table.insert(it.bon, b) end end
	-- prefiks trzyma się przedziału, jaki ta rzecz ma dziś
	local p = zBonusu(q.p)
	if d.typ and type(q.w) == "string" and Rz.WER[q.w] then Rz.wersja(it, q.w) end
	if p and p[1] == it.pre[1] then it.pre[2] = clamp(p[2], it.pre[3], it.pre[4]) end
	-- drugi prefiks wersji z żywiołem (w starszych zapisach był jedynym)
	local p2 = zBonusu(q.p2) or p
	if it.pre2 and p2 and p2[1] == it.pre2[1] then it.pre2[2] = clamp(p2[2], it.pre2[3], it.pre2[4]) end
	it.tecz = zBonusu(q.t)
	if type(q.c) == "table" and type(q.c.t) == "string" then it.chaos = { t = q.c.t, b = zBonusu(q.c.b) } end
	if d.unik then
		-- unikat ma zawsze te same statystyki; zapis mówi tylko, jak mocno wypadły
		local ma = {} for _, b in it.bon do ma[b[1]] = b[2] end
		it.bon = Rz.nowy(q.i).bon
		for _, b in it.bon do if ma[b[1]] then b[2] = clamp(ma[b[1]], b[3], b[4]) end end
		it.tecz, it.chaos = nil, nil
	end
	-- miejsca na runy i same runy: nie więcej, niż ta rzecz mieści
	local gn = type(q.g) == "number" and clamp(floor(q.g), 0, Rz.Ru.limit(it)) or 0
	it.gn = gn > 0 and gn or nil
	for _, id in gn > 0 and type(q.r) == "table" and q.r or {} do local w = Rz.W[id] if w and w.ru and Rz.Ru.pasuje(d, w) and #(it.run or {}) < gn then it.run = it.run or {} table.insert(it.run, id) end end
	it.jak = d.unik and Rz.UNI or Rz.jakosc(#it.bon)
	-- wymagany poziom; stary zapis go nie ma, wtedy rzecz nigdy nie wymaga więcej, niż kotek już osiągnął
	it.wym = q.y == 1 or nil -- rzecz sprzed cech nie wymaga ich nigdy
	it.lv = type(q.l) == "number" and clamp(floor(q.l), 1, 99) or math.min(Rz.poziom(it), Po.lvl)
	return it
end
local function lista(l) local w = {} for i, it in l do if type(i) == "number" then table.insert(w, { m = i, r = Ko.rzecz(it) }) end end return w end
local function zListy(l, maks) local w = {} for _, q in type(l) == "table" and l or {} do local it = type(q) == "table" and type(q.m) == "number" and q.m >= 1 and q.m <= maks and Ko.zRzeczy(q.r) if it then w[floor(q.m)] = it end end return w end

-- ---------- cały stan ----------
local przed = nil -- dawny poziom i punkty, sprzed nowego tempa gry
function Ko.zbierz(x)
	local eq, sloty, zad, kup = {}, {}, {}, {}
	for s, it in Po.eq do eq[s] = Ko.rzecz(it) end
	for b, l in Um.sloty do local t = {} for i = 1, 5 do t[i] = l[i] or "" end sloty[b] = t end
	for i, z in Qu.Z do zad[Qu.L[i].id] = { st = z.st or "", s = z.s, n = z.n } end
	local ce = {} -- wybrane cechy: nazwa heksu = cecha
	for i in Po.kup do table.insert(kup, Po.WEZ[i].id) if Po.ce[i] then ce[Po.WEZ[i].id] = Po.ce[i] end end
	table.sort(kup)
	local st = table.clone(Ka.st)
	return {
		v = 1, tempo = 1, przed = przed, lvl = x.kot.lvl, exp = floor(x.kot.exp), zl = floor(x.kot.zl), hpm = x.mik.hp.lv, mpm = x.mik.mp.lv,
		eq = eq, plecak = lista(Po.plecak), inne = lista(Po.inne), skrytka = lista(Po.skrytka),
		orz = Po.otw.rz, oin = Po.otw["in"], ost = Po.otwS, slot5 = Po.slot5, klasa = Po.klasa or 0, kup = kup, ukl = Po.UKL, ce = ce, ceO = Po.ceO, punkty = Po.punkty,
		zna = table.clone(Um.zna), tomy = table.clone(Um.tomy), sloty = sloty, zad = zad, st = st,
	}
end
-- zapis sprzed nowego tempa gry (Ka.CEL): poziomy znaczyły co innego, więc dawny poziom zamienia się na ten, z którym dziś jest się w tym samym miejscu gry.
-- Klasa, rzeczy, złoto i umiejętności zostają, wszystkie punkty drzewka wracają do wydania. Dawne liczby zostają w polu przed, więc da się to cofnąć.
local DAWNE = { { 1, 1 }, { 11, 4 }, { 18, 6 }, { 22, 7.5 }, { 27, 9 }, { 31, 10.2 }, { 37, 13 }, { 41, 16 }, { 51, 28 }, { 66, 40 }, { 81, 51 }, { 96, 61 }, { 111, 70 }, { 500, 200 } }
function Ko.nowyPoziom(l)
	for i = 2, #DAWNE do local a, b = DAWNE[i - 1], DAWNE[i] if l <= b[1] then return floor(a[2] + (b[2] - a[2]) * (l - a[1]) / (b[1] - a[1])) end end
	return 200
end
local function przelicz(d)
	przed = type(d.przed) == "table" and d.przed or nil
	if d.tempo == 1 then return end
	local l = clamp(floor(d.lvl or 1), 1, 500)
	local n = Ko.nowyPoziom(l)
	przed = { lvl = l, exp = d.exp or 0, punkty = d.punkty or 0, kup = d.kup }
	d.lvl, d.exp, d.tempo = n, 0, 1
	if n < l then d.kup, d.punkty = {}, n - 1 end
end
function Ko.zastosuj(d, x)
	local kot = x.kot
	przelicz(d)
	kot.lvl, kot.exp, kot.zl = clamp(floor(d.lvl or 1), 1, 500), d.exp or 0, d.zl or 0
	kot.zlp = kot.zl
	Po.lvl = kot.lvl
	Po.otw.rz, Po.otw["in"], Po.otwS, Po.slot5 = clamp(d.orz or 1, 1, Po.STRONY.rz), clamp(d.oin or 1, 1, Po.STRONY["in"]), clamp(d.ost or Po.otwS, 1, Po.ZAKS), d.slot5 == true
	table.clear(Po.eq)
	for s, q in d.eq do local it = Ko.zRzeczy(q) if it and Po.pasuje(it.d, s) then it.lv = math.min(it.lv or 1, Po.lvl) Po.eq[s] = it end end -- co kotek ma na sobie, tego nie straci
	Po.plecak, Po.inne, Po.skrytka = zListy(d.plecak, Po.ILE), zListy(d.inne, Po.ILE), zListy(d.skrytka, Po.STRS * Po.ZAKS)
	-- plecak ma teraz jedną stronę: rzeczy z dawnych dalszych stron przechodzą do skrytki, a złoto za kupione strony wraca
	for i in Po.plecak do
		if i > Po.STRONY.rz * Po.STR then
			for t = 1, Po.ZAKS do if Po.schowaj(Po.plecak[i], t) then Po.otwS = math.max(Po.otwS, t) Po.plecak[i] = nil break end end
		end
	end
	if (d.orz or 1) > 1 then kot.zl += d.orz > 2 and 12500 or 2500 kot.zlp = kot.zl end
	-- drzewko: heksy zapisują się po nazwie, więc przetrwają jego powiększenie; za usunięte wracają punkty
	Po.klasa = Po.KLASA[d.klasa] and d.klasa or nil
	Po.kup, Po.punkty = {}, d.punkty or 0
	table.clear(Po.ce)
	local dce = type(d.ce) == "table" and d.ce or {}
	Po.ceO = Rz.CNAZ[d.ceO] and d.ceO or nil
	if Po.klasa then
		Po.kup[Po.KLASA[Po.klasa]] = true
		local nr = {}
		for i, e in Po.WEZ do nr[e.id] = i end
		for _, id in type(d.kup) == "table" and d.kup or {} do
			local i = nr[id]
			-- zapis z dawnym układem drzewka: punkty wracają, klasa zostaje
			if d.ukl ~= Po.UKL then if not (i and Po.WEZ[i].kl) and not id:match("^%d:S$") then Po.punkty += 1 end
			elseif not i then Po.punkty += 1 elseif not Po.WEZ[i].kl then Po.kup[i] = true if Po.WEZ[i].wyb then Po.ce[i] = Rz.CNAZ[dce[id]] and dce[id] or Po.WEZ[i].dom end end
		end
	end
	Po.wersjaD += 1
	table.clear(Um.zna) table.clear(Um.tomy)
	for id, lv in type(d.zna) == "table" and d.zna or {} do if Um.L[id] and type(lv) == "number" then Um.zna[id] = clamp(floor(lv), 1, 10) end end
	for _, lv in type(d.tomy) == "table" and d.tomy or {} do if type(lv) == "number" and #Um.tomy < Um.ILE then table.insert(Um.tomy, clamp(floor(lv), 1, 10)) end end
	for b, l in Um.sloty do table.clear(l) local q = type(d.sloty) == "table" and d.sloty[b] for i = 1, 5 do local id = q and q[i] if id and Um.zna[id] and Um.L[id].bron == b then l[i] = id end end end
	Um.wersja += 1
	for _, n in { "hp", "mp" } do Ta.ustawMik(x.mik[n], n, clamp(floor(d[n .. "m"] or 1), 1, #Ta.MIK[n])) end
	Qu.wczytaj(type(d.zad) == "table" and d.zad or {})
	for k, v in d.st do Ka.st[k] = v end
	for _, k in { "skrz", "zad", "mini", "rady" } do if type(Ka.st[k]) ~= "table" then Ka.st[k] = {} end end
	Ka.st.naj, Ka.st.krol = clamp(tonumber(Ka.st.naj) or 1, 1, 3), tonumber(Ka.st.krol) or 0
	if Ka.st.zlo ~= nil then Ka.st.zlo = clamp(floor(tonumber(Ka.st.zlo) or 1), 1, 3) end
	if Ka.st.muz ~= nil then Ka.st.muz = clamp(floor(tonumber(Ka.st.muz) or 1), 1, 3) end
	if Ka.st.las ~= nil then Ka.st.las = clamp(floor(tonumber(Ka.st.las) or 1), 1, 25) end -- numer najdalszej otwartej krainy: 1..5 las, 6..10 pustynia, 11..15 królestwo, 16..20 ruiny, 21..25 podziemia
	for _, k in { "zn", "komiks", "zl", "kar", "wie" } do if Ka.st[k] ~= nil and type(Ka.st[k]) ~= "table" then Ka.st[k] = nil end end -- zguby z podziemi i obejrzane komiksy
	Ka.wersja += 1 Po.wersja += 1
	Po.licz()
	kot.hp, kot.mp, kot.os = kot.mhp, kot.mmp, Po.S.mos
end

-- ---------- rozmowa z serwerem ----------
-- wczytuje postęp, zanim pokaże się pierwsza klatka gry (przykrywa to ekran ładowania z ReplicatedFirst); w próbach poza grą od razu oddaje nil
function Ko.wczytaj()
	if not Run:IsRunning() then return nil end
	F = RS:WaitForChild("Konto", 10)
	local w = nil
	if F then local ok, q = pcall(function() return F:WaitForChild("Wczytaj", 5):InvokeServer() end) w = ok and q or nil end
	Ko.zapis = w ~= nil and w.zapis == true
	Ko.brak = not Ko.zapis
	Ko.tester = w ~= nil and w.tester == true
	return w and w.d
end
local X, ost, kl, licz = nil, 0, "", 0
function Ko.start(x) X = x end
local function klucz()
	local s = Ka.st
	return `{Po.wersja} {Po.wersjaD} {Um.wersja} {Qu.wersja} {Ka.wersja} {X.kot.lvl} {floor(X.kot.exp)} {floor(X.kot.zl)} {X.mik.hp.lv}{X.mik.mp.lv} {Po.otwS}{Po.otw.rz}{Po.otw["in"]} {s.krol}`
end
-- co kilka sekund, tylko gdy coś się zmieniło
function Ko.krok(dt)
	if not (Ko.zapis and F and X) then return end
	licz += dt
	if licz < 5 then return end
	licz = 0
	local k = klucz()
	if k == kl then return end
	kl = k
	local r = F:FindFirstChild("Zapisz")
	if r then r:FireServer(Ko.zbierz(X)) end
end
-- krok samouczka (nr i nazwa) albo osiągnięcie (sama nazwa): do statystyk gry
function Ko.zdarzenie(nr, id) local r = F and F:FindFirstChild("Krok") if r then r:FireServer(nr, id) end end
return Ko
