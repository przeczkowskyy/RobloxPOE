--!native
--!optimize 2
-- Tomy: okno umiejętności z półką na księgi, przycisk OPEN, czytanie i otwarta księga, w której gracz wybiera, czego kotek się nauczy albo co ulepszy.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Rz, Po, Um = require(script.Parent.Rzeczy), require(script.Parent.Postac), require(script.Parent.Umiejetnosci)
local Sk = require(script.Parent.Sklep)
local Ks = {}
local floor, max, min, abs, sin, cos, pi = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi
local c = O.c
local INK, PAP = R.INK, R.PAP
local KREM, KROP, PUSTE, PUSK, SYL = c(PAL.krem), c(PAL.kropka), c(PAL.slot), c(PAL.slotc), c(PAL.sylw)
local cTXT, cSZ, cZIE, cCZE, cNIE, cZOL, cZLC, cZLJ = INK, c(PAL.szary), c(PAL.zielc), c(PAL.czerc), c(PAL.niebc), c(PAL.zloto), c(PAL.zlotoc), c(PAL.zielj)
local H, X, PAN = nil, nil, nil -- cegiełki z Panele.luau: ramka, okienko, karta, kreska, blad, ulozone
local KLU = { "Q", "E", "R", "F", "G" }
Ks.KLU = KLU
function Ks.start(h) H = h X = h.X PAN = h.PAN end

local function zao(v) return tostring(floor(v + .5)) end
local function barwaPuli(p) return Rz.JAK[Um.PULE[p].jak].pas end
-- cena rzeczy ze Sklepu: znak waluty i liczba z przecinkiem
function Ks.cena(k)
	local q = Sk.L[k]
	local t = tostring(q.zl or q.robux)
	if #t > 3 then t = t:sub(1, #t - 3) .. "," .. t:sub(-3) end
	return q.zl and "zl" or "robux", t
end
-- strzałka: w prawo (między starą a nową wartością) i w górę (ulepszenie)
function Ks.wPrawo(x, y, k) O.pkt(x, y, 5, 2, k) for i = 0, 3 do O.pkt(x + 5 + i, y - 3 + i, 1, 8 - 2 * i, k) end end
local function wGore(x, y, k, ob)
	if ob then for i = 0, 4 do O.pkt(x - i - 1, y + i - 1, 2 * i + 3, 3, ob) end O.pkt(x - 2, y + 4, 5, 6, ob) end
	for i = 0, 4 do O.pkt(x - i, y + i, 2 * i + 1, 1, k) end O.pkt(x - 1, y + 5, 3, 4, k)
end
local function klodka(x, y, k, ob) O.owal(x - 5, y - 6, 11, 12, 3, ob or INK) O.pkt(x - 2, y - 4, 5, 1, k) O.pkt(x - 3, y - 3, 1, 3, k) O.pkt(x + 3, y - 3, 1, 3, k) O.pkt(x - 4, y, 9, 5, k) O.pkt(x, y + 1, 1, 2, ob or INK) end
local function gwiazdka(x, y, m, k) O.pkt(x - m - 1, y - 2, 2 * m + 3, 5, INK) O.pkt(x - 2, y - m - 1, 5, 2 * m + 3, INK) O.pkt(x - m, y - 1, 2 * m + 1, 3, k) O.pkt(x - 1, y - m, 3, 2 * m + 1, k) O.pkt(x, y, 1, 1, PAP) end
-- tabliczka z krótkim napisem, zwraca szerokość
local function plakietka(x, y, w, h, kol) local f = R.farba(kol) O.owal(x, y, w, h, 3, INK) O.owal(x + 2, y + 2, w - 4, h - 4, 0, function(_, r) return r < 1 and f[1] or r > h - 7 and f[3] or f[2] end) end
-- nazwa na kafelku; za długa dzieli się na dwa wiersze (dz = podział nazwy z jednego słowa)
local function nazwaK(u, x, y, w, k)
	if O.dlN(u.n, 1) > w then
		local a, b = (O.J.pl and O.J.t(u.n) or u.dz or u.n):match("^(%S+) (.+)$")
		if a then O.J.got(a) O.J.got(b) O.napisSr(a, x, y - 4, k, 1) O.napisSr(b, x, y + 5, k, 1) return end
	end
	O.napisSr(u.n, x, y, k, 1)
end

local ksi = nil -- otwarta księga: { nr, lv, t, etap = "leci" | "okno" | "nauka", strona, wyb }
-- ---------- karty ----------
local BN = { miecz = "Sword", luk = "Bow", rozdzka = "Staff" }
local function liczbaP(v) return v % 1 < .001 and zao(v) or ("%.2f"):format(v) end
-- typ: "sk" kafelek w oknie, "slot" pasek, "uk" kafelek w otwartej księdze (lv = jej poziom)
function Ks.kartaUm(id, typ, x, y, lv)
	local u, zna = Um.L[id], Um.zna[id]
	local z = Um.ZYW[u.el]
	local co = lv and Um.co(id, lv)
	-- a = poziom, który teraz działa, b = poziom po przeczytaniu; porównanie tylko przy ulepszaniu
	local por = co == "ulepsz"
	local b = (por or co == "nowa") and lv or zna or u.od
	local w = { "-" }
	for _, t in u.op do table.insert(w, { t, cTXT }) end
	table.insert(w, "-")
	local function wiersz(n, f, zn, gorzej, dop)
		local nowe, stare = f(b), por and f(zna) or nil
		if stare == nowe then stare = nil end
		table.insert(w, { n, cTXT, nowe .. (dop or ""), stare and (gorzej and cCZE or cZIE) or cTXT, z = zn, byla = stare })
	end
	wiersz("Level", function(l) return tostring(l) end, "umd")
	if u.pas then wiersz(u.ef[1], function(l) return u.ef[2] .. liczbaP(Um.moc(id, l)) .. u.ef[3] end, u.ef.z)
	else
		wiersz("Damage", function(l) local p, q = Um.obrazenia(id, l) return `{zao(p)}-{zao(q)}` end, u.el and (u.el == "trzy" and "el" or u.el) or "atk", false, u.ile and "  x" .. u.ile or u.za and " " .. u.za)
		wiersz("Mana cost", function(l) return tostring(Um.koszt(id, l)) end, "mp", true)
		table.insert(w, { "Cooldown", cTXT, ("%.1f s"):format(Um.cd(id)), cTXT, z = "odn" })
		table.insert(w, "-")
		if z then table.insert(w, { z.st, c(z.cc) }) end
		table.insert(w, { "Grows with:", cSZ })
		for _, q in Um.skala(id) do table.insert(w, { q[1], cNIE, q[2], cNIE, z = q[3] }) end
	end
	table.insert(w, "-")
	local tap = X.dotyk and "Tap" or "Click"
	local wyb = lv and ksi and ksi.wyb == id
	if co == "nowa" then table.insert(w, { wyb and `{tap} again to learn it` or `New skill! {tap} to pick it`, cZIE })
	elseif co == "ulepsz" then table.insert(w, { wyb and `{tap} again to upgrade it` or `{tap} to pick this upgrade`, cZIE })
	elseif co == "ma" then table.insert(w, { `Already LV {zna}`, cCZE }) if zna < Um.MAKS then table.insert(w, { `A tome LV {zna + 1} or higher upgrades it`, cSZ }) end
	elseif co == "za" then table.insert(w, { `Needs a tome LV {u.od} or higher`, cCZE })
	elseif not zna then table.insert(w, { `Learn it from a tome LV {u.od} or higher`, cNIE })
	else
		if zna < Um.MAKS then
			table.insert(w, { `A tome LV {zna + 1} or higher upgrades it`, cSZ })
			if not u.pas then table.insert(w, { `Each level: damage +{Um.DMG}%, mana cost +{Um.MANA}%`, cSZ }) end
		end
		if u.pas then table.insert(w, { `Always on with a {BN[u.bron]:lower()}`, cNIE })
		else table.insert(w, { typ == "slot" and (X.dotyk and "Drag it out to take it off" or "Right click to take it off") or Um.gdzie(id) and `{tap} to take it off the bar` or `{tap} to put it on the bar`, cNIE }) end
	end
	local kol = u.pas and Um.BRON[u.bron == "miecz" and 1 or u.bron == "luk" and 2 or 3].c or z and z.cc or PAL.latarnia
	return H.karta(1, `u{id}{typ}{lv}{wyb}{Po.wersja}{Um.wersja}`, x, y, u.n, kol, `{BN[u.bron]} {u.pas and "passive" or "skill"}`, u.pas and "Passive" or z and z.n or "Physical", w)
end
-- uw = własny ostatni wiersz (w sklepie)
function Ks.kartaTomu(lv, x, y, uw)
	local p = Um.pula(lv)
	local w = { "-", { p > 1 and `Learn a new skill from pools LV 1-{Um.PULE[p].n:match("%d+$")}` or "Learn a new skill from pool LV 1-3", cTXT }, { `or upgrade one you know to LV {lv}`, cTXT }, "-" }
	for _, b in Um.BRON do
		local n = Um.ileDa(lv, b.id, true)
		table.insert(w, { b.n:sub(1, 1) .. b.n:sub(2):lower(), cTXT, n > 0 and `{n} to pick` or "nothing new", n > 0 and cZIE or cSZ, z = b.id == "miecz" and "atk" or b.id == "luk" and "kryt" or "czar" })
	end
	table.insert(w, "-")
	local za = lv > Po.lvl
	if lv > 1 then table.insert(w, { "REQUIRES LEVEL " .. lv, za and cCZE or cSZ, z = za and "zamek" or nil }) end
	table.insert(w, uw or { za and "Drag it out to drop it" or X.dotyk and "Tap to open, drag out to drop" or "Right click to open, drag out to drop", cSZ })
	return H.karta(1, `t{lv}{Um.wersja}{Po.lvl}{uw and uw[1]}`, x, y, "TOME LV " .. lv, barwaPuli(p), "Skill tome", Rz.JAK[Um.PULE[p].jak].n, w)
end

-- ---------- układ okien ----------
local menu = nil -- przycisk OPEN przy tomie: { s, x, y, w, h }
function Ks.zajety() return ksi ~= nil end
function Ks.klucz() return ksi and ksi.strona or 0 end
local function szeroko() return O.FW > 1080 end -- na szerokim ekranie księga stoi z boku, a kotek zostaje widoczny
-- o ile pikseli kamera odsuwa się od kotka, żeby stał pośrodku wolnego miejsca
function Ks.odsun()
	if not ksi or ksi.strona == 0 or ksi.etap == "nauka" then return 0 end
	local p = PAN.tom
	return ksi.strona > 0 and floor(O.FW / 2 - p.x / 2) or floor(O.FW / 2 - (p.x + p.w + O.FW) / 2)
end
function Ks.rozloz(g)
	-- umiejętności: z lewej dziesięć kafelków wybranej broni w czterech pulach, z prawej półka na tomy i pasek
	local p = PAN.um
	p.w, p.h = 652, 352
	p.x, p.y = floor(O.FW / 2 - p.w / 2), max(4, floor(min(O.FH / 2 - p.h / 2 - 20, O.FH - p.h - 4)))
	p.st = { { typ = "x", x = p.w - 27, y = 5, w = 21, h = 21 } }
	for i, b in Um.BRON do table.insert(p.st, { typ = "zak", id = b.id, n = b.n, k = b.c, x = 12 + (i - 1) * 106, y = 34, w = 102, h = 24 }) end
	for i, m in Um.MIE do table.insert(p.st, { typ = "sk", id = i, x = 56 + (m[2] - 1) * 91, y = 64 + (m[1] - 1) * 71, w = 88, h = 68 }) end
	for i = 1, Um.ILE do table.insert(p.st, { typ = "tom", id = i, x = 342 + (i - 1) % 6 * 50, y = 56 + (i - 1) // 6 * 50, w = 48, h = 48 }) end
	for i = 1, 5 do table.insert(p.st, { typ = "slot", id = i, x = 342 + floor((i - 1) * 62.5), y = 297, w = 48, h = 48 }) end
	-- otwarta księga: na lewej kartce pule 1 i 2, na prawej 3 i 4
	p = PAN.tom
	p.w, p.h = 652, 350
	local st = ksi and ksi.strona or 0
	p.x = st > 0 and O.FW - p.w - 24 or st < 0 and 24 or floor(O.FW / 2 - p.w / 2)
	p.y = max(4, floor(min(O.FH / 2 - p.h / 2, O.FH - p.h - 4)))
	if st ~= 0 then p.y = max(p.y, min(g + O.ikonaH + 14, O.FH - p.h - 104)) end
	p.st = { { typ = "x", x = p.w - 34, y = 21, w = 23, h = 22 } }
	for i, b in Um.BRON do table.insert(p.st, { typ = "zak", id = b.id, n = b.n, k = b.c, x = 16 + (i - 1) * 101, y = 34, w = 98, h = 23 }) end
	for i, m in Um.MIE do
		local dwa = m[1] % 2 == 0
		table.insert(p.st, { typ = "uk", id = i, x = (m[1] < 3 and 16 or 337) + (m[2] - 1) * 101 + (dwa and 50 or 0), y = m[1] % 2 == 1 and 77 or 193, w = 98, h = 98 })
	end
	table.insert(p.st, { typ = "ok", x = 372, y = 300, w = 230, h = 30 })
end
function Ks.umie(s)
	if s.typ == "sk" then return Um.KOL[PAN.um.tab][s.id] elseif s.typ == "slot" then return Um.sloty[PAN.um.tab][s.id] elseif s.typ == "uk" then return Um.KOL[PAN.tom.tab][s.id] end
	return nil
end

-- ---------- okno umiejętności ----------
local function zakladka(s, tu, ile)
	O.owal(s.x, s.y, s.w, s.h, 5, INK)
	if tu then local f = R.farba(s.k) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(_, r) return r < 2 and f[1] or r > s.h - 8 and f[4] or f[2] end) else O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, PUSK) end
	O.napisSr(s.n, s.x + s.w // 2 - (ile and 11 or 0), s.y + s.h // 2, tu and PAP or KREM, 2)
	if ile then O.owal(s.x + s.w - 23, s.y + 4, 18, s.h - 8, 3, INK) O.napisSr(tostring(ile), s.x + s.w - 14, s.y + s.h // 2, ile > 0 and cZOL or cSZ, 1) end
end
function Ks.rysUm(p, cs)
	H.ramka(p.w, p.h, "SKILLS", PAL.guzik)
	for i = 0, 5 do O.pkt(331 + i, 34, 1, p.h - 44, (i == 2 or i == 3) and SYL or i % 2 == 0 and PUSK or KROP) end -- grzbiet otwartej księgi
	O.napisSr("TOMES", 342, 45, PAP, 2, true)
	O.tekst(`{#Um.tomy} / {Um.ILE}`, 640, 41, #Um.tomy < Um.ILE and cTXT or cCZE, 2)
	O.tekst(#Um.tomy > 0 and (X.dotyk and "Tap a tome to open it" or "Right click a tome to open it") or "Enemies sometimes drop tomes", 342, 259, cSZ)
	O.napisSr("SKILL BAR", 342, 285, PAP, 2, true)
	-- pule: jakie tomy je otwierają, w kolorach rzadkości
	for i, q in Um.PULE do
		local y = 64 + (i - 1) * 71
		plakietka(12, y, 40, 68, barwaPuli(i))
		O.napisSr("TOME", 32, y + 22, PAP, 1) O.napisSr("LV", 32, y + 34, PAP, 1) O.napisSr(q.n, 32, y + 47, PAP, 1)
	end
	for _, s in p.st do
		if s.typ == "zak" then zakladka(s, s.id == p.tab)
		elseif s.typ == "sk" then
			local id = Ks.umie(s)
			local u, zna = Um.L[id], Um.zna[id]
			O.owal(s.x, s.y, s.w, s.h, 5, zna and INK or SYL) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(q, r) return zna and (r > s.h - 18 and (q + r) % 4 == 0 and KROP or PAP) or (q + r) % 6 == 0 and PUSK or KREM end)
			if zna then O.ikonaSr(Rz.ik("u_" .. id), s.x + s.w // 2, s.y + 26) else O.ikonaDuch(Rz.ik("u_" .. id), s.x + s.w // 2, s.y + 26) klodka(s.x + s.w - 11, s.y + 11, PUSTE, SYL) end
			nazwaK(u, s.x + s.w // 2, s.y + 58, s.w - 2, zna and PAP or KREM)
			if zna then
				plakietka(s.x + s.w - 24, s.y + 3, 21, 16, barwaPuli(Um.pula(zna))) O.napisSr(tostring(zna), s.x + s.w - 13, s.y + 11, PAP, 1)
				local j = Um.gdzie(id)
				if j then plakietka(s.x + 3, s.y + 3, 18, 16, PAL.guzik) O.napisSr(KLU[j], s.x + 12, s.y + 11, PAP, 1)
				elseif u.pas then plakietka(s.x + 3, s.y + 3, 22, 16, PAL.ziel) O.napisSr("ON", s.x + 14, s.y + 11, PAP, 1) end
			end
		elseif s.typ == "tom" then
			local lv = Um.tomy[s.id]
			if cs and cs.typ == "tom" and cs.id == s.id or s.id > #Um.tomy - Um.wLocie then lv = nil end -- trzymany w łapie albo jeszcze w locie
			local J = lv and Um.PULE[Um.pula(lv)].jak
			H.okienko(s.x, s.y, s.w, s.h, J and c(Rz.JAK[J].tlo), not lv, J)
			if lv then O.ikonaSr(Rz.ik("tom" .. lv), s.x + 24, s.y + 24) O.napisSr(tostring(lv), s.x + s.w - (lv > 9 and 14 or 10), s.y + s.h - 10, lv > Po.lvl and c(PAL.czerj) or PAP, 2) end
		elseif s.typ == "slot" then
			local id = Ks.umie(s)
			if cs and cs.typ == "slot" and cs.id == s.id then id = nil end
			H.okienko(s.x, s.y, s.w, s.h, PUSTE, true)
			if s.id > Po.S.sloty then
				-- piąte miejsce: do kupienia
				local zn, t = Ks.cena("slot5")
				klodka(s.x + 24, s.y + 15, KREM, cSZ)
				local w = O.dlN(t, 1) + 15
				O.owal(s.x + 24 - w // 2 - 3, s.y + 26, w + 6, 17, 3, INK) O.znak(zn, s.x + 24 - w // 2, s.y + 28) O.napisSr(t, s.x + 24 - w // 2 + 14, s.y + 34, PAP, 1, true)
			elseif id then O.ikonaSr(Rz.ik("u_" .. id), s.x + 24, s.y + 24) end
			O.napisSr(KLU[s.id], s.x + 2, s.y + 7, PAP, 2, true)
		end
	end
end

-- ---------- otwarta księga ----------
local PALCE = { { -6, -1 }, { -3, -5 }, { 1, -5 }, { 4, -1 } }
local function lapka(x, y, k, ob)
	for faza = ob and 1 or 2, 2 do
		local o = faza == 1 and 1 or 0
		O.owal(x - 3 - o, y - o, 8 + 2 * o, 6 + 2 * o, 3, faza == 1 and ob or k)
		for _, q in PALCE do O.pkt(x + q[1] - o, y + q[2] - o, 3 + 2 * o, 4 + 2 * o, faza == 1 and ob or k) end
	end
end
function Ks.rysTom(p)
	if not ksi then return end
	local lv, w, h = ksi.lv, p.w, p.h
	local d = Um.OKL[lv]
	local f, G0 = R.farba(d.a), 14 -- G0 = góra okładki, nad nią wystają uszy i wstążka
	if lv >= 8 then
		-- kocie uszy na okładce
		local o = R.farba(lv == 10 and PAL.papier or d.o)
		for _, x in { 74, w - 75 } do
			for r = 0, 15 do O.pkt(x - r - 6, r, 2 * r + 13, 1, INK) end
			for r = 2, 15 do O.pkt(x - r - 2, r, 2 * r + 5, 1, r < 5 and o[1] or o[2]) if r > 5 then O.pkt(x - r + 3, r, 2 * r - 5, 1, c(PAL.roz)) end end
		end
	end
	O.owal(0, G0, w, h - G0, 7, PAP) O.owal(1, G0 + 1, w - 2, h - G0 - 2, 7, INK)
	O.owal(3, G0 + 3, w - 6, h - G0 - 6, 5, function(q, r) return r < 2 and f[1] or r > h - G0 - 11 and f[4] or (q + r) % 6 == 0 and f[3] or f[2] end)
	-- kartki: u dołu widać grubość, przy grzbiecie cień
	for i = 0, 1 do
		local x, sz = i == 0 and 10 or w // 2 + 1, w // 2 - 11
		O.owal(x, G0 + 9, sz, h - G0 - 18, 3, INK)
		O.owal(x + 1, G0 + 10, sz - 2, h - G0 - 20, 3, function(q, r)
			local dol = h - G0 - 21 - r
			if dol < 7 then return dol % 2 == 0 and SYL or PAP end
			local s = i == 0 and sz - 3 - q or q
			if s < 12 then return (q + r) % (s < 5 and 2 or 4) == 0 and SYL or KREM end
			return (q % 6 == 0 and r % 6 == 0 or (q + 3) % 6 == 0 and (r + 3) % 6 == 0) and KROP or KREM
		end)
	end
	-- okucia na rogach i klejnoty
	if d.o then
		local o = R.farba(d.o)
		for i = 0, 3 do
			local x, y = i % 2 == 0 and 0 or w - 24, i < 2 and G0 or h - 24
			O.wz(x, y, 24, 24, function(q, r)
				local a, b = i % 2 == 0 and q or 23 - q, i < 2 and r or 23 - r
				if a + b < 3 or a + b > 29 then return nil end
				if a < 2 or b < 2 or a + b > 26 or a + b < 5 then return INK end
				return (a < 4 or b < 4) and o[1] or a + b > 22 and o[4] or o[2]
			end)
			if lv >= 7 then local k = R.farba(({ PAL.ogien, PAL.zimno, PAL.blysk, PAL.ziel })[i + 1]) O.owal(i % 2 == 0 and 6 or w - 17, i < 2 and G0 + 6 or h - 17, 11, 11, 3, INK) O.owal(i % 2 == 0 and 8 or w - 15, i < 2 and G0 + 8 or h - 15, 7, 7, 3, k[2]) O.pkt(i % 2 == 0 and 9 or w - 14, i < 2 and G0 + 9 or h - 14, 3, 2, k[1]) end
		end
	end
	-- wstążka z poziomem tomu
	local t = "TOME LV " .. lv
	local sz = O.dlN(t, 2) + 64
	local x0 = w // 2 - sz // 2
	local k = R.farba(barwaPuli(Um.pula(lv)))
	for q = -1, 1, 2 do local x = q < 0 and x0 - 12 or x0 + sz - 6 O.wz(x, 9, 18, 21, function(a, b) local e = q < 0 and a or 17 - a if e < abs(b - 10) * .6 then return nil end return (b < 2 or b > 18 or e < abs(b - 10) * .6 + 2) and INK or k[4] end) end
	O.owal(x0, 3, sz, 25, 3, INK) O.owal(x0 + 2, 5, sz - 4, 21, 3, function(_, r) return r < 2 and k[1] or r > 16 and k[3] or k[2] end)
	O.napisSr(t, w // 2, 16, PAP, 2)
	lapka(x0 + 16, 14, PAP, INK) lapka(x0 + sz - 18, 14, PAP, INK)
	O.owal(w - 34, 21, 23, 22, 3, INK) O.owal(w - 32, 23, 19, 18, 3, c(PAL.czer)) O.napisSr("X", w - 22, 32, PAP, 2)
	O.tekst("Pick one skill to learn or upgrade", 337 + 134, 40, cTXT, 1)
	-- nagłówki pul
	for i, q in Um.PULE do
		local x, y = i < 3 and 16 or 337, i % 2 == 1 and 61 or 178
		H.kreska(x, y + 5, 299)
		plakietka(x + 150 - 41, y, 82, 14, barwaPuli(i)) O.napisSr("TOME LV " .. q.n, x + 150, y + 7, PAP, 1)
	end
	for _, s in p.st do
		if s.typ == "zak" then zakladka(s, s.id == p.tab, Um.ileDa(lv, s.id))
		elseif s.typ == "uk" then
			local id = Ks.umie(s)
			local u, zna, co = Um.L[id], Um.zna[id], Um.co(id, lv)
			local mozna, wyb = co == "nowa" or co == "ulepsz", ksi.wyb == id
			local x, y = s.x, s.y
			O.owal(x, y, s.w, s.h, 5, mozna and INK or SYL)
			O.owal(x + 2, y + 2, s.w - 4, s.h - 4, 3, function(a, b) return wyb and ((a + b) % 4 == 0 and cZOL or c(PAL.blyskj)) or mozna and (b > s.h - 28 and (a + b) % 4 == 0 and KROP or PAP) or (a + b) % 6 == 0 and PUSK or PUSTE end)
			-- u góry: co ta księga może z tym zrobić
			if co == "ulepsz" then plakietka(x + 4, y + 4, s.w - 8, 16, PAL.zlotoc) O.napisSr("UPGRADE", x + s.w // 2 + 7, y + 12, PAP, 1)
			elseif co == "nowa" then plakietka(x + 4, y + 4, s.w - 8, 16, PAL.ziel) O.napisSr("LEARN", x + s.w // 2 + 6, y + 12, PAP, 1) O.pkt(x + 21, y + 11, 9, 3, PAP) O.pkt(x + 24, y + 8, 3, 9, PAP)
			elseif co == "ma" then O.napisSr("ALREADY LV " .. zna, x + s.w // 2, y + 12, KREM, 1)
			else klodka(x + 13, y + 12, KREM, cSZ) O.napisSr(`NEEDS LV {u.od}`, x + s.w // 2 + 8, y + 12, KREM, 1) end
			local ik = Rz.ik("u_" .. id)
			if co == "za" then O.ikonaDuch(ik, x + s.w // 2, y + 43) elseif co == "ma" then O.ikonaSr(O.przygas(ik), x + s.w // 2, y + 43) else O.ikonaSr(ik, x + s.w // 2, y + 43) end
			nazwaK(u, x + s.w // 2, y + 74, s.w - 2, mozna and PAP or KREM)
			if co == "ulepsz" then
				local a, b = "LV " .. zna, tostring(lv)
				local sz_ = O.dlN(a, 1) + O.dlN(b, 1) + 15
				local X_ = x + s.w // 2 - sz_ // 2
				O.napisSr(a, X_, y + 89, PAP, 1, true) X_ += O.dlN(a, 1) + 2
				Ks.wPrawo(X_, y + 88, INK) X_ += 12
				O.napisSr(b, X_, y + 89, cZOL, 1, true)
			elseif co == "nowa" then O.napisSr(u.pas and "PASSIVE  LV " .. lv or "LV " .. lv, x + s.w // 2, y + 89, cZLJ, 1)
			elseif u.pas then O.napisSr("PASSIVE", x + s.w // 2, y + 89, PUSTE, 1) end
		elseif s.typ == "ok" then
			local id = ksi.wyb
			local co = id and Um.co(id, lv)
			local ile = Um.ileDa(lv, p.tab)
			plakietka(s.x, s.y, s.w, s.h, co == "ulepsz" and PAL.zlotoc or co and PAL.ziel or PAL.szaryj)
			O.napisSr(co == "ulepsz" and "UPGRADE TO LV " .. lv or co and "LEARN" or ile > 0 and "PICK A SKILL" or "NOTHING NEW HERE", s.x + s.w // 2, s.y + s.h // 2 - 1, co and PAP or KREM, 2)
		end
	end
	local id = ksi.wyb
	O.tekst(id and `{Um.L[id].n}: {Um.co(id, lv) == "ulepsz" and "LV " .. Um.zna[id] .. " becomes" or "new skill,"} LV {lv}` or X.dotyk and "Tap a skill for details" or "Point at a skill for details", 16 + 150, 310, id and cZIE or cSZ, 1)
end

-- ---------- czytanie ----------
local loty = {} -- ikony w locie: { ik, x0, y0, cel(), t, dl, luk, kon() }
local function lec(ik, x, y, cel, dl, luk, kol, kon) table.insert(loty, { ik = ik, x = x, y = y, cel = cel, dl = dl, luk = luk, kol = kol, kon = kon, t = 0 }) end
local function nadKotkiem() return X.kot.sx, X.kot.sy - 46 end
local pasek = nil -- błysk na pasku, gdy nowa umiejętność wskakuje na miejsce
function Ks.menu(s) menu = s and { s = s, w = 92, h = 30 } or nil if s then X.dzwiek("klik") end end
function Ks.maMenu() return menu ~= nil end
local function miejsceMenu()
	local p = PAN.um
	local x, y = p.x + menu.s.x + 24 - menu.w // 2, p.y + menu.s.y - menu.h + 8
	return min(max(p.x + 4, x), p.x + p.w - menu.w - 4), max(p.y + 4, y)
end
-- dla nauki: miejsce przycisku OPEN i wybrana umiejętność
function Ks.wsk() if menu then local x, y = miejsceMenu() return x + menu.w // 2, y end return nil end
function Ks.wybrana() return ksi and ksi.wyb, ksi and ksi.lv, ksi and ksi.etap end
function Ks.otworz(nr)
	local lv = Um.tomy[nr]
	menu = nil
	if not lv or ksi then return end
	if lv > Po.lvl then X.dzwiek("nie") H.blad("REQUIRES LEVEL " .. lv) return end
	-- księga staje po prawej, a gdy kamera nie może już tak daleko odjechać (brzeg planszy), po lewej
	local st = 0
	if szeroko() then st = (X.kot.kxf or 0) + 340 <= O.MW - O.FW / 2 and 1 or -1 end
	if not X.czytaj("start", lv, st) then H.blad("NOT NOW") return end
	local tab = Um.bron() or PAN.um.tab
	if Um.ileDa(lv, tab) == 0 then for _, b in Um.BRON do if Um.ileDa(lv, b.id) > 0 then tab = b.id break end end end
	local ten = { nr = nr, lv = lv, t = 0, etap = "leci", strona = st }
	ksi = ten
	PAN.tom.tab = tab
	local s = PAN.um.st[1]
	for _, q in PAN.um.st do if q.typ == "tom" and q.id == nr then s = q end end
	local x, y = PAN.um.x + s.x + 24, PAN.um.y + s.y + 24
	for _, q in PAN do q.otw = false end
	H.ulozone()
	X.dzwiek("wez") X.dzwiek("rzut", .6, .8)
	lec(Rz.ik("tom" .. lv), x, y, nadKotkiem, .5, 70, barwaPuli(Um.pula(lv)), function() if ksi == ten then X.czytaj("lap") ten.lap = ten.t end end)
end
-- zamknięcie bez wyboru: tom zostaje na półce
function Ks.zamknij()
	if not ksi or ksi.etap == "nauka" then return end
	PAN.tom.otw = false ksi = nil
	X.czytaj("stop") X.dzwiek("zamknij") X.napis("TOME KEPT", PAP)
end
local function koniec(id)
	-- wraca okno umiejętności, żeby można było od razu zobaczyć efekt i wziąć następny tom
	ksi = nil
	PAN.um.tab = Um.L[id].bron PAN.um.otw = true PAN.um.blysk = { id = id, w = 0 }
	H.ulozone() X.dzwiek("otworz", .7)
end
local function ucz()
	local id, lv = ksi.wyb, ksi.lv
	if not id then X.dzwiek("nie") H.blad("PICK A SKILL FIRST") return end
	-- umiejętność innej broni niż ta w łapie: najpierw ostrzeżenie, nauka dopiero po drugim kliknięciu
	if Um.bron() and Um.L[id].bron ~= Um.bron() and ksi.potw ~= id then
		ksi.potw = id
		local br for _, b in Um.BRON do if b.id == Um.L[id].bron then br = b.n end end
		X.dzwiek("nie") H.blad(`ONLY WORKS WITH A {br}! CLICK AGAIN`)
		return
	end
	local p = PAN.tom
	local s for _, q in p.st do if q.typ == "uk" and Ks.umie(q) == id then s = q end end
	local co, _, j = Um.ucz(ksi.nr, id)
	if co then require(script.Parent.Questy).zdarzenie("tom") end
	if not co then X.dzwiek("nie") return end
	ksi.etap = "nauka" p.otw = false
	X.dzwiek("zaciska") X.dzwiek("kartka")
	local z = Um.ZYW[Um.L[id].el]
	local kol, ik = z and z.c or PAL.zloto, Rz.ik("u_" .. id)
	ksi.slot = co == "nowa" and Um.bron() == Um.L[id].bron and j or nil -- nowa pojawi się na pasku dopiero wtedy, gdy doleci
	lec(ik, p.x + s.x + s.w // 2, p.y + s.y + 43, nadKotkiem, .5, 60, kol, function()
		X.czytaj("umie", id, co, lv)
		if j and Um.bron() == Um.L[id].bron and Ks.miejscePaska then
			ksi.dalej = { t = .55, f = function() local x, y = nadKotkiem() lec(ik, x, y, function() return Ks.miejscePaska(j) end, .5, 40, kol, function() X.dzwiek("zaloz") X.dzwiek("wezel", .8) pasek = { j = j, t = 0 } ksi.slot = nil ksi.dalej = { t = .45, f = function() koniec(id) end } end) end }
		else ksi.dalej = { t = 1.1, f = function() koniec(id) end } end
	end)
end
-- kliknięcie, zanim zajmą się nim okna; true = załatwione
function Ks.wcisk(n, s, x, y, prawy)
	if menu then
		local a, b = miejsceMenu()
		if x >= a and x < a + menu.w and y >= b and y < b + menu.h then Ks.otworz(menu.s.id) return true end
		local ten = s and s.typ == "tom" and s.id == menu.s.id
		menu = nil
		if ten then return true end
	end
	if not ksi then return false end
	if ksi.etap ~= "okno" then return true end
	if n == "menu" then Ks.zamknij() return false end
	if n ~= "tom" or not s or prawy then return true end
	if s.typ == "x" then Ks.zamknij()
	elseif s.typ == "zak" then if PAN.tom.tab ~= s.id then PAN.tom.tab = s.id ksi.wyb = nil X.dzwiek("kartka") X.dzwiek("klik") end
	elseif s.typ == "ok" then ucz()
	elseif s.typ == "uk" then
		local id = Ks.umie(s)
		local co = Um.co(id, ksi.lv)
		ksi.dot = s
		if co ~= "nowa" and co ~= "ulepsz" then X.dzwiek("nie") H.blad(co == "ma" and "ALREADY LV " .. Um.zna[id] or `NEEDS TOME LV {Um.L[id].od}`)
		elseif ksi.wyb == id then ucz()
		else ksi.wyb = id X.dzwiek("klik") end
	end
	return true
end
function Ks.wDrodze() return ksi and ksi.slot end -- miejsce na pasku, do którego ikona jeszcze leci
function Ks.krok(dt)
	if not ksi then return end
	ksi.t += dt
	if ksi.etap == "leci" and ksi.lap and ksi.t - ksi.lap > 1.15 then ksi.etap = "okno" PAN.tom.otw = true X.dzwiek("otworz", 1, .85) if Um.pula(ksi.lv) > 2 then X.dzwiek("lup" .. Um.pula(ksi.lv), .6, .9) end end
	local q = ksi.dalej
	if q then q.t -= dt if q.t <= 0 then ksi.dalej = nil q.f() end end
	if ksi and ksi.etap ~= "nauka" and X.kot.anim ~= "czyta" then PAN.tom.otw = false ksi = nil end -- kotek przestał czytać z innego powodu
end

-- ---------- rysowane co klatkę ----------
-- skrzydła najpotężniejszych ksiąg, machają powoli po obu stronach okna: pięć zagiętych piór, najdłuższe u góry
local function skrzydla(p, czas, e)
	if not ksi or ksi.lv < 9 or O.FW < 760 then return end
	local a, b = R.farba(PAL.stalj), R.farba(PAL.papier)
	local m = .42 + sin(czas * 2.6) * .12
	for q = -1, 1, 2 do
		local x0 = floor(p.x + p.w / 2 + q * (p.w / 2 - 4) * e)
		for i = 4, 0, -1 do
			local dl, y0, f = floor((70 - i * 10) * min(1, e * 1.2)), p.y + 62 + i * 17, i % 2 == 0 and b or a
			for faza = 1, 2 do for u = 0, dl do
				local v = u / dl
				local g = floor(15 * (1 - v ^ 4) + 1.5) // 2 * 2
				local y = floor(y0 - u * m * (1 - i * .13) - v * v * 10 - g / 2)
				if faza == 1 then O.pkt(x0 + q * u - 2, y - 2, 5, g + 4, INK)
				else O.pkt(x0 + q * u, y, 1, g, f[2]) O.pkt(x0 + q * u, y, 1, min(3, g), PAP) if g > 6 then O.pkt(x0 + q * u, y + g - 4, 1, 4, f[4]) end end
			end end
		end
	end
end
-- korona nad wstążką tomu LV 10
local function korona(x, y)
	for faza = 1, 2 do
		local o, k = faza == 1 and 2 or 0, faza == 1 and INK or cZOL
		O.pkt(x - 16 - o, y + 8 - o, 33 + 2 * o, 5 + 2 * o, k)
		for q = -1, 1 do for r = 0, 8 do O.pkt(x + q * 13 - r // 2 - o, y + r - (q == 0 and 3 or 0) - o, r // 2 * 2 + 1 + 2 * o, 2 + o, k) end end
	end
	O.pkt(x - 16, y + 11, 33, 2, cZLC)
	for q = -1, 1 do local k = R.farba(({ PAL.ogien, PAL.zimno, PAL.blysk })[q + 2]) O.pkt(x + q * 11 - 2, y + 8, 4, 4, INK) O.pkt(x + q * 11 - 1, y + 9, 2, 2, k[1]) end
end
-- okno księgi rozwija się od grzbietu na boki
function Ks.okno(p, klucz, czas)
	local e = 1 - (1 - p.a) ^ 3
	skrzydla(p, czas, e)
	local sr = p.x + p.w // 2
	local pol = floor(p.w / 2 * e)
	local kl = p.a < 1 and { sr - pol, 0, sr + pol, O.FH } or nil
	-- przy zamykaniu po wyborze stan księgi już się zmienił, więc zostaje ostatni rysunek
	if ksi and ksi.etap == "okno" then p.kl = `{klucz} {ksi.lv}{p.tab}{ksi.wyb} {Um.wersja}` end
	O.zPamieci("paneltom", p.kl or "", p.w, p.h, p.x, p.y, function() Ks.rysTom(p) end, kl)
	if p.a < 1 and p.a > 0 then
		local f = R.farba(p.okl or PAL.skora)
		for q = -1, 1, 2 do O.pkt(sr + q * pol - 5, p.y + 14, 10, p.h - 14, INK) O.pkt(sr + q * pol - 3, p.y + 16, 6, p.h - 18, f[2]) end
	end
	if ksi then p.okl = Um.OKL[ksi.lv].a end
	if p.a >= 1 and ksi and ksi.lv == 10 then korona(sr, p.y - 9) end
	if p.a < 1 or not ksi or ksi.etap ~= "okno" then return end
	-- co można wybrać, to pulsuje: złoto = ulepszenie, zieleń = nowa umiejętność
	local puls = czas % .8 < .4
	for _, s in p.st do
		if s.typ == "uk" then
			local id = Ks.umie(s)
			local co = Um.co(id, ksi.lv)
			local x, y = p.x + s.x, p.y + s.y
			if co == "ulepsz" then
				O.obrys(x - 2, y - 2, s.w + 4, s.h + 4, 1, INK) O.obrys(x - 1, y - 1, s.w + 2, s.h + 2, 3, puls and cZOL or cZLC)
				wGore(x + 17, y + 6 + floor(abs(sin(czas * 5 + s.id)) * -4), PAP, INK)
			elseif co == "nowa" then O.obrys(x - 2, y - 2, s.w + 4, s.h + 4, 1, INK) O.obrys(x - 1, y - 1, s.w + 2, s.h + 2, 3, puls and cZLJ or c(PAL.ziel)) end
			if ksi.wyb == id then local m = 3 + floor(abs(sin(czas * 6)) * 2) O.obrys(x - m, y - m, s.w + 2 * m, s.h + 2 * m, 3, PAP) O.obrys(x - m - 1, y - m - 1, s.w + 2 * m + 2, s.h + 2 * m + 2, 1, INK) end
		elseif s.typ == "ok" and ksi.wyb then O.obrys(p.x + s.x - 2, p.y + s.y - 2, s.w + 4, s.h + 4, 2, puls and PAP or cZOL) end
	end
	-- iskry na brzegach coraz potężniejszych ksiąg
	local n = Um.pula(ksi.lv) * 4 - 4
	local kol = c(Rz.JAK[Um.PULE[Um.pula(ksi.lv)].jak].c)
	for i = 1, n do
		local u = (czas * .7 + i * .618) % 1
		local ziar = Random.new(i * 31 + floor(czas * .7 + i * .618) * 7)
		local bok = ziar:NextInteger(0, 3)
		local x, y = bok < 2 and ziar:NextInteger(0, p.w) or bok == 2 and 0 or p.w, bok == 0 and 14 or bok == 1 and p.h or ziar:NextInteger(14, p.h)
		local m = floor(sin(u * pi) * 4)
		if m > 0 and not (bok == 0 and abs(x - p.w / 2) < 120) then gwiazdka(p.x + x, p.y + y - floor(u * 6), m, i % 3 == 0 and PAP or kol) end
	end
end
-- co jest pod myszą w otwartej księdze; na telefonie ostatnio dotknięty kafelek
function Ks.podMysza(s)
	local p = PAN.tom
	if not ksi or ksi.etap ~= "okno" or p.a < 1 then return end
	if X.dotyk then s = ksi.dot end
	if not s then return end
	if s.typ == "zak" or s.typ == "ok" or s.typ == "x" then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP) return end
	if s.typ ~= "uk" then return end
	O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP)
	local y = p.y + s.y - 30
	-- karta stoi obok okna, a gdy brak miejsca, na przeciwnej kartce
	if ksi.strona > 0 then Ks.kartaUm(Ks.umie(s), "uk", { pr = p.x - 8 - (ksi.lv > 8 and 58 or 0) }, y, ksi.lv)
	elseif ksi.strona < 0 then Ks.kartaUm(Ks.umie(s), "uk", p.x + p.w + 8 + (ksi.lv > 8 and 58 or 0), y, ksi.lv)
	elseif s.x < p.w // 2 then Ks.kartaUm(Ks.umie(s), "uk", p.x + p.w // 2 + 14, { y = y, dol = p.y + 294 }, ksi.lv) -- nie może zasłonić przycisku na dole
	else Ks.kartaUm(Ks.umie(s), "uk", { pr = p.x + p.w // 2 - 14 }, y, ksi.lv) end
end
-- na samym wierzchu: przycisk OPEN, lecące ikony i błysk na pasku
function Ks.wierzch(dt, czas, mx, my)
	if menu and not PAN.um.otw then menu = nil end
	if menu then
		local x, y = miejsceMenu()
		local nad = mx >= x and mx < x + menu.w and my >= y and my < y + menu.h
		O.obrys(PAN.um.x + menu.s.x - 1, PAN.um.y + menu.s.y - 1, menu.s.w + 2, menu.s.h + 2, 3, czas % .5 < .25 and PAP or cZOL)
		O.zPamieci("menutom", tostring(nad), menu.w, menu.h + 7, x, y, function()
			local f = R.farba(nad and PAL.zlotoc or PAL.guzik)
			for i = 0, 6 do O.pkt(menu.w // 2 - 7 + i, menu.h - 1 + i, 15 - 2 * i, 1, i > 5 and INK or f[4]) O.pkt(menu.w // 2 - 8 + i, menu.h - 1 + i, 2, 1, INK) O.pkt(menu.w // 2 + 7 - i, menu.h - 1 + i, 2, 1, INK) end
			O.owal(0, 0, menu.w, menu.h, 5, PAP) O.owal(1, 1, menu.w - 2, menu.h - 2, 5, INK) O.owal(3, 3, menu.w - 6, menu.h - 6, 3, function(_, r) return r < 2 and f[1] or r > menu.h - 11 and f[4] or f[2] end)
			lapka(18, 13, PAP, INK) O.napisSr("OPEN", menu.w // 2 + 10, menu.h // 2, PAP, 2)
		end)
	end
	for i = #loty, 1, -1 do
		local q = loty[i]
		q.t += dt
		local e = min(1, q.t / q.dl)
		e = e * e * (3 - 2 * e)
		local x1, y1 = q.cel()
		local function gdzie(u) return floor(q.x + (x1 - q.x) * u), floor(q.y + (y1 - q.y) * u - sin(u * pi) * q.luk) end
		local f = R.farba(q.kol)
		for j = 5, 1, -1 do local u = e - j * .07 if u > 0 then local x, y = gdzie(u) gwiazdka(x + (j * 7 + floor(czas * 30)) % 9 - 4, y + (j * 5) % 7 - 3, 5 - j // 2, j % 2 == 0 and f[1] or f[2]) end end
		local x, y = gdzie(e)
		O.ikonaSr(q.ik, x, y)
		if q.t >= q.dl then table.remove(loty, i) q.kon() end
	end
	if pasek then
		pasek.t += dt
		if pasek.t > .5 then pasek = nil
		elseif Ks.miejscePaska then local x, y = Ks.miejscePaska(pasek.j) local m = 27 + floor(pasek.t * 50) O.obrys(x - m, y - m, 2 * m, 2 * m, 4, pasek.t % .12 < .06 and PAP or cZOL) end
	end
end
return Ks
