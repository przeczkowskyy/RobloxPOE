--!native
--!optimize 2
-- Miejsca: zaułek i krainy. Kto i co w nich stoi, rozmowy z kotami, auta na ulicy i przechodzenie z miejsca na miejsce.
local PAL = require(script.Parent.Paleta)
local R, O, K = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Kotek)
local Rz, Ms = require(script.Parent.Rzeczy), require(script.Parent.Miasto)
local Pa, Lu, Ta, Qu = require(script.Parent.Panele), require(script.Parent.Lupy), require(script.Parent.Targ), require(script.Parent.Questy)
local floor, max, min, abs, sin, cos, sqrt, pi = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.sqrt, math.pi
local Mi = {}
local c = O.c
local INK, PAP, cZOL = R.INK, R.PAP, c(PAL.zloto)
local g = Random.new()
local G, kot = nil, nil -- kot, dzwiek, kostka, kat, przenies(n), dotyk, ekran
local D = game:GetService("RunService"):IsRunning() and require(script.Parent.Dzwieki) or nil -- długie nagrania (auta, ognisko) grają tylko w grze

-- gdzie kotek się pojawia
Mi.START = { zaulek = { -8.3, -10 }, proba = { 14.14, -15.56 } }
local NAZWA = { zaulek = "THE ALLEY", proba = "TEST LAND" }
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
}
local OGN = { 9.4, -9.6 }
-- pasy ruchu: y, w prawo czy w lewo
local PASY = { { 22.3, true }, { 26.8, false } }

-- ---------- klatki kotów ----------
-- spokojne koty mają po kilkanaście gotowych klatek; liczą się w wolnych chwilach, a animacja idzie tam i z powrotem albo w kółko
local FR = {}
local KL = 12
local function wejscie(o, t) return { v = 0, skret = 0, przysp = 0, glowa = 0, siedzi = o.siedzi, spi = o.spi, mruga = o.spi, miesza = o.miesza and t * 2.4 or nil } end
local function nastepna(o)
	local q = FR[o.id]
	if not q then
		q = { st = K.nowy(), l = {} } FR[o.id] = q
		-- ruch musi się najpierw ustalić
		for _ = 1, 100 do K.krok(q.st, 1 / 30, wejscie(o, q.st.czas)) end
	end
	if #q.l >= KL then return end
	local ok = o.miesza and 2 * pi / 2.4 or 1.25 -- jak długo trwa cała seria klatek
	table.insert(q.l, K.rysuj(q.st, o.rot, Ms.KOTY[o.kot], o.k))
	for _ = 1, 4 do K.krok(q.st, ok / KL / 4, wejscie(o, q.st.czas)) end
end
local function klatka(o, czas)
	if not FR[o.id] then nastepna(o) end
	local l = FR[o.id].l
	local n = #l
	if n < KL then return l[1] end
	if o.miesza then return l[floor(czas * 2.4 / (2 * pi) * KL) % KL + 1] end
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
function Mi.zadania(l)
	for i = 1, KL do for _, o in OB.zaulek do if o.kot and not o.biega then table.insert(l, function() nastepna(o) end) end end end
	for f = 0, 7 do table.insert(l, function() ogien(f) end) end
	for e = 0, 6 do table.insert(l, function() karton(e) end) end
	for nr = 1, #Ms.AUTA do for f = 0, 1 do for _, p in { true, false } do table.insert(l, function() auto(nr, p, f) end) end end end
end

-- ---------- przechodzenie między miejscami ----------
local prz = nil -- { t, n, faza }: kółko zamyka się na kotku, w ciemności zmienia się plansza, kółko się otwiera
local napis = 9 -- jak dawno pokazała się nazwa miejsca
local mowa, zywy, nad = nil, {}, nil -- rozmowa { o, t, txt, buy }, koty rysowane na żywo, przedmiot pod myszą
local auta, nast = {}, 1.5
function Mi.zajety() return prz ~= nil end
function Mi.start(x)
	G = x kot = x.kot
	Mi.wszedl()
end
local zajete = {}
-- wołane po każdym wejściu na planszę
function Mi.wszedl()
	mowa, nad = nil, nil
	table.clear(auta) nast = 1.5
	napis = 0
	-- tam, gdzie siedzą koty, nie da się wejść
	if zajete[O.gdzie] then return end
	zajete[O.gdzie] = true
	for _, o in OB[O.gdzie] do
		if o.kot and not o.biega or o.drogowskaz then
			local i, j = floor((o.x + 85) * 2), floor((o.y + 85) * 2)
			for a = -1, 1 do for b = -1, 1 do if abs(a) + abs(b) < 2 then local k = (j + b) * 340 + i + a if buffer.readu8(O.kolizje, k) == 0 then buffer.writeu8(O.kolizje, k, 1) end end end end
		end
	end
end
function Mi.podroz(n)
	if prz or n == O.gdzie then return end
	Pa.zamknijWszystko() Lu.stoj() mowa = nil
	prz = { t = 0, n = n, faza = "zamyka" }
	G.dzwiek("zryw", .8, .7)
end
local ZAM, OTW = .42, .5

-- ---------- rozmowy i klikanie ----------
local function odl(x, y) return sqrt((x - kot.x) ^ 2 + (y - kot.y) ^ 2) end
local function dojscie(o) if o.st then return o.st[1], o.st[2] end return o.x, o.y end
local function otworz(o)
	mowa = nil
	if o.sklep then Ta.kto = o.sklep if Pa.otworz("targ") then o.uzyty = true end
	elseif o.okno then Pa.otworz(o.okno) end
end
local function uzyj(o)
	kot.cel = G.kat(o.x - kot.x, o.y - kot.y)
	if o.dokad then Mi.podroz(o.dokad)
	elseif o.mowi then
		o.nr = (o.nr or 0) % (type(o.mowi) == "table" and #o.mowi or 99) + 1
		mowa = { o = o, t = 0, txt = type(o.mowi) == "table" and o.mowi[o.nr] or o.mowi(), buy = o.sklep and "BUY" or o.okno and "QUESTS" or nil }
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

-- ---------- upływ czasu ----------
local GLOS = nil -- trzaskanie ogniska, bulgotanie w misce i muzyka zaułka
local function dzwieki(dt)
	if not D then return end
	if not GLOS then GLOS = { ogien = D.petla("ognisko"), woda = D.petla("bulgot"), muz = D.muzyka() } end
	local w = O.gdzie == "zaulek" and max(0, 1 - odl(OGN[1], OGN[2]) / 17) or 0
	if prz then w *= prz.faza == "zamyka" and max(0, 1 - prz.t / ZAM) or prz.faza == "otwiera" and min(1, prz.t / OTW) or 0 end
	GLOS.ogien(w * w, dt) GLOS.woda(w * w, dt)
	GLOS.muz(O.gdzie == "zaulek" and not (prz and prz.faza ~= "otwiera") and 1 or 0, dt)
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
		a.x += (a.p[2] and 1 or -1) * a.v * dt
		-- im bliżej ulicy stoi kotek, tym głośniej
		if a.gl then a.gl(max(.7, 1 - max(0, a.y - kot.y - 6) / 36) * (prz and prz.faza ~= "otwiera" and 0 or 1)) end
		if a.x < -15 or a.x > 49 then if a.gl then a.gl(0, true) end table.remove(auta, i) end
	end
end
function Mi.krok(dt, czas)
	napis += dt
	if prz then
		prz.t += dt
		if prz.faza == "zamyka" and prz.t >= ZAM then prz.faza = "ciemno" prz.t = 0
		elseif prz.faza == "ciemno" and prz.gotowe then
			-- pełna czerń jest już na ekranie, więc wczytywanie planszy nie będzie widoczne
			for _, a in auta do if a.gl then a.gl(0, true) end end
			G.przenies(prz.n) Mi.wszedl()
			prz.faza, prz.t = "otwiera", -.1
		elseif prz.faza == "otwiera" and prz.t > OTW then prz = nil end
	end
	dzwieki(dt)
	local l = OB[O.gdzie]
	if O.gdzie == "zaulek" then ruchAut(dt) end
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
		if not o.biega and not o.spi then
			if not q then q = { st = K.nowy() } zywy[o.id] = q for _ = 1, 60 do K.krok(q.st, 1 / 30, wejscie(o, czas)) end end
			local w = wejscie(o, czas)
			w.glowa = math.clamp((G.kat(kot.x - o.x, kot.y - o.y) - o.rot + 180) % 360 - 180, -55, 55)
			w.gest = m.t < 1 and not o.miesza w.mruga = czas % 2.9 < .12
			K.krok(q.st, dt, w)
		end
		if odl(o.x, o.y) > 8 or not m.buy and m.t > 4.5 or kot.hp <= 0 then mowa = nil end
	end
	-- odejście zamyka okno
	for _, o in l do
		local n = o.sklep and Ta.kto == o.sklep and "targ" or o.okno
		if n and Pa.otwarte(n) and odl(o.x, o.y) > 8.5 then Pa.zamknij(n) end
	end
end

-- ---------- rysowanie ----------
local OBW = setmetatable({}, { __mode = "k" })
local function obwodka(s) if not OBW[s] then OBW[s] = R.obwodka(s, cZOL, 2) end return OBW[s] end
local licz = 0
function Mi.duszki(dodaj, ekran, czas)
	licz += 1
	for _, o in OB[O.gdzie] do
		local s, dol = nil, 0
		if o.kot then
			if o.biega or mowa and mowa.o == o and not o.spi then
				-- kot na żywo: nowy obrazek co drugą klatkę
				local q = zywy[o.id]
				if q and (not q.s or licz % 2 == 0) then q.s = K.rysuj(q.st, q.rot or o.rot, Ms.KOTY[o.kot], o.k) end
				s = q and q.s
			end
			s = s or klatka(o, czas)
		elseif o.karton then s = karton(floor(o.e * 6 + .5)) if o.e == 0 and nad ~= o then o.sam = s s = nil end
		elseif o.drogowskaz then o.s = o.s or Ms.drogowskaz() s = o.s end
		local X, Y = ekran(o.x, o.y)
		o.Y = Y
		local w = s or o.sam
		if w then
			-- pole kliknięcia
			o.px, o.py, o.pw, o.ph = X - O.cx + w.ox + 2, Y - O.cy + w.oy - floor(o.z * R.KZ) + 2, w.w - 4, w.h - 4
			if s then dodaj(nad == o and obwodka(s) or s, o, o.z) end
		end
	end
	if O.gdzie ~= "zaulek" then return end
	dodaj(ogien(floor(czas * 9) % 8), { x = OGN[1], y = OGN[2] }, 0)
	Mi.pod_ = Mi.pod_ or Ms.poduszka()
	dodaj(Mi.pod_, { x = 8.05, y = -8 }, 0)
	-- towar wyłożony na ladzie to naprawdę to, co jest w sklepie
	for i, q in { { -3.1, 1.4 }, { -2, 1.2 }, { -.7, 1.5 }, { 1.1, 1.2 }, { 2.4, 1.5 } } do
		local t = Ta.towar(i % 2 == 1 and "bron" or "panc")[i + 1]
		if t and not t.sprz then dodaj(Rz.naZiemi(t.it, floor(czas * 4 + i) % 2), { x = q[1], y = q[2] }, 1.6) end
	end
	for _, a in auta do dodaj(auto(a.nr, a.p[2], floor(a.x * .9) % 2), a, 0) end
end
local function strzalka(x, y, k)
	for q = 0, 1 do local kk, o = q == 0 and INK or k, 2 - 2 * q O.pkt(x - 3 - o, y - 18 - o, 7 + 2 * o, 10 + 2 * o, kk) for i = 0, 8 do O.pkt(x - 8 + i - o, y - 9 + i, 17 - 2 * i + 2 * o, 1 + o, kk) end end
end
local function wymiary(m, X, Y)
	local o, l, w = m.o, m.txt:split("\n"), 0
	for _, t in l do w = max(w, O.szer(t)) end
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
	O.zPamieci("dymek", `{o.id}{o.nr}{min(ile, #m.txt)}{x - X}`, w, h + 10, x, y, function()
		O.owal(0, 0, w, h, 7, PAP) O.owal(1, 1, w - 2, h - 2, 7, INK) O.owal(3, 3, w - 6, h - 6, 5, PAP)
		local dx = math.clamp(X - x, 16, w - 16)
		for i = 0, 7 do O.pkt(dx - 8 + i, h - 3 + i, 17 - 2 * i, 1, INK) end for i = 0, 5 do O.pkt(dx - 6 + i, h - 4 + i, 13 - 2 * i, 1, PAP) end
		local n = ile
		for i, t in l do if n > 0 then O.tekst(t:sub(1, n), 14, 11 + (i - 1) * 18, INK) end n -= #t end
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
	local okno = Pa.cokolwiek() -- przy otwartym oknie tabliczki znikają, żeby nie wchodziły na napisy
	for _, o in OB[O.gdzie] do
		local X, Y = ekran(o.x, o.y)
		X -= O.cx Y -= O.cy
		o.nx = nil
		if o.tab and not okno and not (mowa and mowa.o == o) then
			local w = O.dlN(o.tab, 2) + 32
			local x, y = X - w // 2, Y - floor(o.wz * R.KZ) - 26
			if x > -w and x < O.FW and y > -30 and y < O.FH then
				O.zPamieci("tabl" .. o.id, tostring(nad == o), w, 26, x, y, function()
					O.owal(0, 0, w, 26, 5, nad == o and cZOL or PAP) O.owal(1, 1, w - 2, 24, 5, INK) O.owal(3, 3, w - 6, 20, 3, R.farba(o.kol)[2]) O.owal(5, 5, w - 10, 16, 3, c(PAL.mapa))
					O.znak(o.ik, 9, 6) O.napisSr(o.tab, 26, 12, PAP, 2, true)
				end)
				o.nx, o.ny, o.nw = x, y, w
				table.insert(zaj, { tx = x, ty = y, tw = w, th = 26 })
			end
		end
		if o.okno == "quest" and not okno and not (mowa and mowa.o == o) then
			-- wykrzyknik: jest co wziąć; znak zapytania: złoty czeka z nagrodą, szary przypomina o zadaniu w toku
			local st = Qu.stan()
			if st then O.napisSr(st == "nowe" and "!" or "?", X, Y - floor(o.wz * R.KZ) - 48 - (st == "ma" and 0 or floor(abs(sin(czas * 3.4)) * 7)), st == "ma" and c(PAL.szaryj) or cZOL, 5) end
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
	-- nazwa miejsca po wejściu
	if napis < 2.6 and not (prz and prz.faza ~= "otwiera") and (napis < 2.2 or napis % .1 < .06) then
		local e = 1 - (1 - min(1, max(0, napis - .15) * 3)) ^ 3
		local t, k = NAZWA[O.gdzie], O.FH > 500 and 5 or 4
		O.napisSr(t, O.FW // 2, floor(O.FH * (O.FH > 500 and .27 or .63) + (1 - e) * 24), PAP, k)
	end
end
-- kółko przejścia, na samym wierzchu
function Mi.zaslona()
	if not prz then return end
	local x, y = kot.sx, kot.sy - 18
	local m = sqrt(max(x, O.FW - x) ^ 2 + max(y, O.FH - y) ^ 2) + 8
	local u = 0
	if prz.faza == "zamyka" then u = 1 - prz.t / ZAM u = u * u elseif prz.faza == "otwiera" then u = max(0, prz.t / OTW) u = u * u else prz.gotowe = true end
	O.kolo(x, y, m * u)
end
return Mi
