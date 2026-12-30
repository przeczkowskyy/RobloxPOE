--!native
--!optimize 2
-- Skrytka: duże okno na rzeczy odłożone w kartonie obok śmietnika. Na szerokim ekranie stoi obok ekwipunku, na wąskim ma plecak w środku.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Rz, Po = require(script.Parent.Rzeczy), require(script.Parent.Postac)
local floor, max, min, ceil = math.floor, math.max, math.min, math.ceil
local Skr = {}
local c = O.c
local INK, PAP = R.INK, R.PAP
local KREM, KROP, PUSTE, PUSK, SYL = c(PAL.krem), c(PAL.kropka), c(PAL.slot), c(PAL.slotc), c(PAL.sylw)
local cSZ, cZIE, cCZE = c(PAL.szary), c(PAL.zielc), c(PAL.czerc)
local H, X, PAN = nil, nil, nil -- cegiełki z Panele.luau
function Skr.start(h) H = h X = h.X PAN = h.PAN end
local S, KR = 48, 51

-- ---------- układ ----------
function Skr.rozloz(p, g, e)
	p.tab, p.str = p.tab or 1, p.str or 1
	local wa = O.FH < 515 or e.x < 655
	p.waski = wa
	-- kolumny i rzędy skrytki; w wąskim oknie obok niej stoi strona plecaka 5 na 4
	local kol, wie = 12, 7
	if wa then kol, wie = math.clamp((O.FW - 49) // KR - 5, 4, 12), math.clamp((O.FH - 80) // KR, 4, 7) end
	p.kol, p.wie = kol, wie
	p.ile = min(Po.STRS, kol * wie)
	p.stron = ceil(Po.STRS / p.ile)
	p.str = min(p.str, p.stron)
	local sw = kol * KR - 3
	p.w, p.h = 24 + sw + (wa and 11 + 5 * KR - 3 or 0), 66 + wie * KR + 7
	p.x = wa and (O.FW - p.w) // 2 or e.x - p.w - 6
	p.y = wa and max(4, O.FH - p.h - 4) or max(4, min(e.y, O.FH - p.h - 4))
	p.st = { { typ = "x", x = p.w - 27, y = 5, w = 21, h = 21 } }
	local w1 = (sw - 7 * 3) // 8
	for i = 1, Po.ZAKS do table.insert(p.st, { typ = "stz", id = i, x = 12 + (i - 1) * (w1 + 3), y = 33, w = w1, h = 28 }) end
	if p.stron > 1 then for i = -1, 1, 2 do table.insert(p.st, { typ = "sts", id = i, x = 118 + (i > 0 and 62 or 0), y = 4, w = 28, h = 23 }) end end
	local zam = p.tab > Po.otwS
	if zam then table.insert(p.st, { typ = "kup", id = "sk" .. p.tab, x = 12 + sw // 2 - 110, y = 66 + p.wie * KR // 2 + 12, w = 220, h = 32 }) end
	for i = 1, p.ile do
		local nr = (p.str - 1) * p.ile + i
		if nr <= Po.STRS then table.insert(p.st, { typ = zam and "zam" or "st", id = (p.tab - 1) * Po.STRS + nr, x = 12 + (i - 1) % kol * KR, y = 66 + (i - 1) // kol * KR, w = S, h = S }) end
	end
	if wa then
		local x0 = 12 + sw + 14
		p.bx = x0
		table.insert(p.st, { typ = "zakl", id = "rz", n = "Items", x = x0, y = 33, w = 68, h = 28 }) table.insert(p.st, { typ = "zakl", id = "in", n = "Others", x = x0 + 71, y = 33, w = 74, h = 28 })
		if Po.otw[e.tab] > 1 then for i = -1, 1, 2 do table.insert(p.st, { typ = "sbs", id = i, x = x0 + (i < 0 and 150 or 218), y = 33, w = 32, h = 28 }) end end
		local str = min(e.str, Po.otw[e.tab])
		p.bstr = str
		for i = 1, Po.STR do table.insert(p.st, { typ = e.tab == "rz" and "pl" or "in", id = (str - 1) * Po.STR + i, x = x0 + (i - 1) % 5 * KR, y = 66 + (i - 1) // 5 * KR, w = S, h = S }) end
	end
end
function Skr.klucz() local p = PAN.skryt return `{p.tab} {p.str} {Po.otwS}` end
function Skr.kluczR() return `{PAN.ekw.tab} {PAN.ekw.str} {Po.otw.rz}{Po.otw["in"]}` end
local function otworzT(i)
	local p = PAN.skryt
	if p.tab == i then return end
	p.tab, p.str = i, 1
	H.odznacz() H.ulozone() X.dzwiek("klik")
end
Skr.zakladka = otworzT

-- ---------- przekładanie ----------
local function usun(a) if a.typ == "st" then Po.skrytka[a.id] = nil elseif a.typ == "pl" then Po.plecak[a.id] = nil elseif a.typ == "in" then Po.inne[a.id] = nil else Po.eq[a.id] = nil end Po.wersja += 1 end
local function mignij(j)
	local p = PAN.skryt
	for _, s in p.st do if s.typ == "st" and s.id == j then H.mignij(p, s) return end end
end
-- ze skrytki do plecaka; gdy stos wejdzie tylko częściowo, reszta zostaje na miejscu
local function doPlecaka(a, it)
	usun(a)
	if Po.dodaj(it) then X.dzwiek("wez") H.wpadlo(it, Rz.nazwa(it), it.jak) return end
	Po.skrytka[a.id] = it Po.wersja += 1
	H.nie(it.ile and "OTHERS FULL" or "BAG FULL")
end
-- z plecaka albo z kotka na zakładkę t, najlepiej na miejsce j
local function doSkrytki(a, it, t, j)
	if t > Po.otwS then H.nie("LOCKED") return end
	local gdzie = Po.schowaj(it, t, j)
	if not gdzie then H.nie("TAB FULL") return end
	-- odłożona rzecz znika z poprzedniego miejsca (ze stosu wszystko weszło, więc też)
	usun(a)
	if a.typ == "eq" then Po.licz() end
	X.dzwiek("zaloz")
	-- widać zakładkę, na którą trafiła
	local p = PAN.skryt
	if t == p.tab and gdzie > 0 then
		local s = ((gdzie - 1) % Po.STRS) // p.ile + 1
		if s ~= p.str then p.str = s H.ulozone() end
		mignij(gdzie)
	end
end
-- kliknięcie: rzecz przechodzi na drugą stronę
function Skr.przenies(s)
	if s.typ == "st" then local it = Po.skrytka[s.id] if it then doPlecaka(s, it) end
	else local it = s.typ == "pl" and Po.plecak[s.id] or s.typ == "in" and Po.inne[s.id] if it then doSkrytki(s, it, PAN.skryt.tab) end end
end
-- upuszczenie: a = skąd, s = na co, it = rzecz
function Skr.upusc(a, s, it)
	if s.typ == "stz" then if a.typ ~= "st" or (a.id - 1) // Po.STRS + 1 ~= s.id then
		if a.typ == "st" then
			if s.id > Po.otwS then H.nie("LOCKED") return end
			usun(a)
			if not Po.schowaj(it, s.id) then Po.skrytka[a.id] = it H.nie("TAB FULL") else X.dzwiek("zaloz") end
		else doSkrytki(a, it, s.id) end
	end return end
	if s.typ == "st" then
		local q = Po.skrytka[s.id]
		if a.typ == "st" then if a.id ~= s.id then Po.zamien(Po.skrytka, a.id, s.id) X.dzwiek("wez") end return end
		-- na zajęte miejsce: takie same stosy się łączą, a rzeczy tego samego rodzaju zamieniają się miejscami
		if q and a.typ ~= "eq" and (q.ile ~= nil) == (it.ile ~= nil) then
			if q.ile and q.id == it.id and q.ile < q.d.stos then Po.przeloz(it, q) if it.ile < 1 then usun(a) end
			else (a.typ == "pl" and Po.plecak or Po.inne)[a.id], Po.skrytka[s.id] = q, it Po.wersja += 1 end
			X.dzwiek("wez")
			return
		end
		doSkrytki(a, it, PAN.skryt.tab, s.id)
		return
	end
	if a.typ ~= "st" then return end
	if s.typ == "eq" then
		-- prosto na kotka: przez wolne miejsce w plecaku
		local j = not it.ile and Po.wolny()
		if not j then H.nie(it.ile and "WRONG SLOT" or "BAG FULL") return end
		usun(a) Po.plecak[j] = it
		local ok, w = Po.zaloz(j, s.id)
		if ok then X.dzwiek(it.d.dmg and "bron" or "zaloz") else Po.plecak[j] = nil Po.skrytka[a.id] = it Po.wersja += 1 H.nie(w or "WRONG SLOT") end
		return
	end
	local wl = it.ile and "in" or "pl"
	if s.typ == wl then
		local g_ = it.ile and Po.inne or Po.plecak
		local q = g_[s.id]
		if q and q.ile and q.id == it.id and q.ile < q.d.stos then Po.przeloz(it, q) if it.ile < 1 then usun(a) end
		else g_[s.id], Po.skrytka[a.id] = it, q Po.wersja += 1 end
		X.dzwiek("wez")
	elseif s.typ == "zam" or s.typ == "kup" then H.nie("LOCKED")
	else doPlecaka(a, it) end
end
function Skr.wcisk(s, prawy)
	if s.typ == "stz" then if not prawy then otworzT(s.id) end
	elseif s.typ == "sts" then if not prawy then local p = PAN.skryt p.str = (p.str + s.id - 1) % p.stron + 1 H.odznacz() H.ulozone() X.dzwiek("klik") end
	elseif s.typ == "sbs" then if not prawy then local e = PAN.ekw H.strona((min(e.str, Po.otw[e.tab]) + s.id - 1) % Po.otw[e.tab] + 1) end
	else return false end
	return true
end
-- kółko: następna odblokowana zakładka i jedna do kupienia
function Skr.kolko(d) otworzT((PAN.skryt.tab + d - 1) % min(Po.ZAKS, Po.otwS + 1) + 1) end

-- ---------- rysunek ----------
-- tło z pustymi miejscami jest duże i zawsze takie samo, więc rysuje się raz
local TLO = {}
local function tlo(p)
	local k = `{p.w} {p.h} {p.kol} {p.waski} {p.str == p.stron}`
	if TLO.k ~= k then
		local s = { w = p.w, h = p.h, col = buffer.create(p.w * p.h * 4) }
		O.naBuforze(s.col, p.w, p.h, function()
			H.ramka(p.w, p.h, "STASH", PAL.kartonc)
			for _, q in p.st do if q.typ == "st" or q.typ == "zam" or q.typ == "pl" or q.typ == "in" then H.okienko(q.x, q.y, S, S, nil, true) end end
			if p.waski then for y = 34, p.h - 14, 6 do O.pkt(p.bx - 9, y, 2, 4, SYL) end end
		end)
		TLO.k, TLO.s = k, s
	end
	return TLO.s
end
function Skr.rys(p, cs)
	O.plat(tlo(p), 0, 0)
	local pelne = {}
	for i = 1, Po.otwS * Po.STRS do if Po.skrytka[i] then pelne[(i - 1) // Po.STRS + 1] = true end end
	for _, s in p.st do
		local sx, sy = s.x + s.w // 2, s.y + s.h // 2
		if s.typ == "stz" then
			local tu, zam = s.id == p.tab, s.id > Po.otwS
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, tu and c(PAL.guzik) or zam and SYL or pelne[s.id] and PAP or PUSK)
			if zam then O.napisSr(tostring(s.id), sx - 8, sy, tu and PAP or KREM, 2) O.znak("robux", sx + 2, sy - 6)
			else O.napisSr(tostring(s.id), sx, sy, PAP, 3) end
		elseif s.typ == "sts" or s.typ == "sbs" then
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, KREM)
			for i = 0, 6 do O.pkt(sx + s.id * (3 - i), sy - i, 2, 2 * i + 1, INK) end
		elseif s.typ == "zakl" then
			local tu = s.id == PAN.ekw.tab
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, tu and c(PAL.skoraj) or PAP)
			O.tekst(s.n, sx, sy - 5, tu and INK or cSZ, 1)
		elseif s.typ == "st" or s.typ == "pl" or s.typ == "in" then
			local it = H.rzecz(s)
			if it and not it.leci and not (cs and cs.typ == s.typ and cs.id == s.id) then H.miejsce(s, it) end
		elseif s.typ == "zam" then O.owal(s.x, s.y, S, S, 3, SYL) O.owal(s.x + 2, s.y + 2, S - 4, S - 4, 3, function(q, r) return (q + r) % 4 == 0 and PUSTE or PUSK end)
		end
	end
	if p.stron > 1 then O.napisSr(`{p.str}/{p.stron}`, 164, 15, PAP, 2) end
	if p.waski and Po.otw[PAN.ekw.tab] > 1 then O.napisSr(tostring(p.bstr), p.bx + 200, 47, PAP, 2) end
	for _, s in p.st do if s.typ == "kup" then H.kartaKupna(s, s.x - 15, s.y - 73) end end
end
function Skr.karta(s, p)
	if s.typ == "st" then
		local it = Po.skrytka[s.id]
		O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, it and PAP or SYL)
		if not it then return end
		local uw = { X.dotyk and "Tap again to take" or "Click to take", cZIE }
		local w = H.szerRzeczy(it, uw)
		-- po lewej od okna, a na wąskim ekranie po tej stronie, gdzie jest miejsce
		local x = p.x - w - 6
		if x < 2 then x = p.x + s.x + s.w + 6 if x + w > O.FW then x = p.x + s.x - w - 6 end end
		H.kartaRzeczy(1, it, false, x, p.y + s.y - 30, false, uw)
		local ob = not it.d.kr and Po.eq[Po.miejsce(it.d)]
		if ob and p.x - w - 6 >= 2 then local w2 = H.szerRzeczy(ob) if x - w2 - 4 > 0 then H.kartaRzeczy(2, ob, true, x - w2 - 4, p.y + s.y - 30, true) end end
	elseif s.typ == "stz" or s.typ == "sts" or s.typ == "sbs" or s.typ == "zakl" or s.typ == "kup" then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP) end
end
return Skr
