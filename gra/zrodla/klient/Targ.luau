--!native
--!optimize 2
-- Targ: towar sklepikarza i zaklinacza, poziomy mikstur oraz okno z kupnem. Wszystkie ceny za złoto są tylko tutaj.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Rz, Po, Um = require(script.Parent.Rzeczy), require(script.Parent.Postac), require(script.Parent.Umiejetnosci)
local Ks, Kr = require(script.Parent.Ksiegi), require(script.Parent.Kartony)
local floor, max, min = math.floor, math.max, math.min
local Ta = { kto = "sklep", wersja = 0 }
local c = O.c
local INK, PAP = R.INK, R.PAP
local cSZ, cZIE, cCZE, cCZJ, PUSTE, PUSK = c(PAL.szary), c(PAL.zielc), c(PAL.czerc), c(PAL.czerj), c(PAL.slot), c(PAL.slotc)
local H, X, PAN = nil, nil, nil -- cegiełki z Panele.luau
function Ta.start(h) H = h X = h.X PAN = h.PAN Kr.start(h, Ta.kasa) end
local S = 48

-- ---------- ceny ----------
Ta.CO = 900 -- co ile sekund przychodzi nowy towar
-- przedmiot: rodzaj razy rzadkość (zwykły, rzadki, epicki, legendarny)
local RODZ = { miecz = 1, dlugi = 1.35, luk = 1.2, rozdzka = 1.2, tarczad = .8, tarczaz = 1.2, helms = .7, helmz = 1, zbrojas = .9, zbrojaz = 1.35, spodnies = .8, spodniez = 1.1, reces = .65, recez = .9, butys = .8, butyz = 1.1, pierr = 1, piers = 1, piere = 1.1, amur = 1.3, amus = 1.3 }
local RZAD = { 90, 380, 1600, 6500 }
local TOMY = { 120, 200, 320, 650, 950, 1400, 2400, 3400, 4800, 9500 }
local WLO = { { "wl2", 140 }, { "wl3", 600 }, { "wl4", 2800 }, { "igla", 450 }, { "kosc", 700 }, { "wlc", 1000 }, { "wlt", 7000 } }
-- mikstury: moc = część życia albo many, maks = ładunki, cd = co ile sekund wraca jeden; kupuje się je po kolei i zostają na zawsze
Ta.MIK = {
	hp = { { moc = .4, maks = 3, cd = 12 }, { moc = .5, maks = 3, cd = 11, cena = 400 }, { moc = .6, maks = 4, cd = 10, cena = 1500 }, { moc = .7, maks = 4, cd = 9, cena = 5000 }, { moc = .85, maks = 5, cd = 8, cena = 15000 } },
	mp = { { moc = .5, maks = 3, cd = 10 }, { moc = .6, maks = 3, cd = 9, cena = 300 }, { moc = .7, maks = 4, cd = 8, cena = 1200 }, { moc = .8, maks = 4, cd = 7, cena = 4000 }, { moc = .95, maks = 5, cd = 6, cena = 12000 } },
}
Ta.RZYM = { "I", "II", "III", "IV", "V" }

-- ---------- towar ----------
local function zaokr(v) local k = v < 200 and 5 or v < 1000 and 10 or v < 5000 and 50 or 100 return floor(v / k + .5) * k end
local okres, TOW = -1, nil
-- tab: bron, panc, tomy, biz (pierścienie i naszyjniki); ten sam kwadrans to zawsze ten sam towar, a sprzedane rzeczy wracają dopiero z nowym
function Ta.towar(tab)
	local o = os.time() // Ta.CO
	if o ~= okres then
		okres = o Ta.wersja += 1
		TOW = Rz.zZiarna(o, function(g)
			-- id = rodzaj; konkretna odmiana jest losowa, a cena zależy od rodzaju i rzadkości
			local function rz(id, odm)
				local r = g:NextNumber()
				local it = Rz.nowy(odm or Rz.odmiana(id), r < .07 and 4 or r < .26 and 3 or r < .62 and 2 or 1)
				return { it = it, cena = zaokr(RODZ[id] * RZAD[it.jak] * g:NextNumber(.9, 1.12)) }
			end
			local t = { bron = {}, panc = {}, tomy = {}, biz = {} }
			-- z każdej broni dwie różne odmiany
			for _, id in { "miecz", "dlugi", "luk", "rozdzka" } do
				local l = Rz.ODM[id]
				local a = g:NextInteger(1, #l)
				table.insert(t.bron, rz(id, l[a])) table.insert(t.bron, rz(id, l[(a - 1 + g:NextInteger(1, #l - 1)) % #l + 1]))
			end
			-- z każdej części stroju jedna sztuka, skórzana albo żelazna, i dwie dowolne
			local l = { "helm", "zbroja", "spodnie", "rece", "buty", "tarcza" }
			for i = 1, 8 do
				local n = l[i <= 6 and i or g:NextInteger(1, 6)]
				table.insert(t.panc, rz(n .. (g:NextNumber() < .5 and "z" or n == "tarcza" and "d" or "s")))
			end
			for i, q in { { 1, 2 }, { 1, 3 }, { 2, 4 }, { 3, 5 }, { 4, 6 }, { 5, 7 }, { 6, 9 }, { 7, 10 } } do local lv = g:NextInteger(q[1], q[2]) t.tomy[i] = { tom = lv, cena = zaokr(TOMY[lv] * g:NextNumber(.92, 1.1)) } end
			table.sort(t.tomy, function(a, b) return a.tom < b.tom end)
			-- biżuteria: każdy rodzaj raz, a trzy ostatnie dowolne
			local bi = { "pierr", "piers", "piere", "amur", "amus" }
			for i = 1, 8 do table.insert(t.biz, rz(bi[i <= 5 and i or g:NextInteger(1, 5)])) end
			return t
		end)
	end
	return TOW[tab]
end
local SKL = {
	sklep = { n = "SHOPKEEPER", kol = PAL.guzik, tab = "bron", zak = { { "bron", "WEAPONS" }, { "panc", "ARMOR" }, { "kart", "BOXES" } } },
	zaklinacz = { n = "ENCHANTER", kol = PAL.fioletc, tab = "mik", zak = { { "mik", "POTIONS" }, { "tomy", "TOMES" }, { "wlo", "CRAFTING" }, { "biz", "JEWELRY" } } },
}
function Ta.zakladka() return SKL[Ta.kto].tab end
-- co leży na widocznej zakładce: { cena, it | tom | id | mik + lv, sprz = już kupione, za = najpierw niższy poziom }
function Ta.oferty()
	local tab = Ta.zakladka()
	if tab == "kart" then return {} end
	if tab == "wlo" then local l = {} for i, q in WLO do l[i] = { id = q[1], cena = q[2] } end return l end
	if tab ~= "mik" then return Ta.towar(tab) end
	local l = {}
	for lv = 2, 5 do for _, n in { "hp", "mp" } do local ma = X.mik[n].lv table.insert(l, { mik = n, lv = lv, cena = Ta.MIK[n][lv].cena, sprz = ma >= lv, za = ma < lv - 1 }) end end
	return l
end
local function nazwaMik(q) return `{q.mik == "hp" and "HEALTH" or "MANA"} POTION {Ta.RZYM[q.lv]}` end
local function kup(i)
	local q = Ta.oferty()[i]
	if q.sprz then H.nie(q.mik and "YOU ALREADY HAVE IT" or "SOLD OUT") return end
	if q.za then H.nie(`BUY {Ta.RZYM[q.lv - 1]} FIRST`) return end
	if X.kot.zl < q.cena then H.nie("NOT ENOUGH GOLD") return end
	local it
	if q.mik then
		local m, d = X.mik[q.mik], Ta.MIK[q.mik][q.lv]
		m.lv, m.moc, m.maks, m.cd, m.n, m.t, m.puls = q.lv, d.moc, d.maks, d.cd, d.maks, 0, 1
		H.dobrze(nazwaMik(q) .. "!") X.dzwiek("mikstura")
	elseif q.tom then
		if not Um.znajdz(q.tom) then H.nie("TOME SHELF FULL") return end
		it, q.sprz = Um.rzecz(q.tom), true
	else
		it = q.it or Rz.nowy(q.id, 1)
		if not Po.dodaj(it) then H.nie(q.it and "BAG FULL" or "OTHERS FULL") return end
		q.sprz = q.it and true or nil
	end
	X.kot.zl -= q.cena
	X.dzwiek("kasa")
	Ta.wersja += 1 Po.wersja += 1
	if it then H.wpadlo(it, Rz.nazwa(it), it.jak) end
end

-- ---------- okno ----------
local function kasa(v) local t = tostring(v) if #t > 3 then t = t:sub(1, #t - 3) .. "," .. t:sub(-3) end return t end
Ta.kasa = kasa
function Ta.rozloz(p, g, e)
	local wa = O.FH < 515 or O.FW < 640
	local w1, h1 = wa and min(307, (O.FW - 42) // 2) or 290, wa and 54 or 62
	p.w, p.h = 24 + 2 * w1 + 6, 66 + 4 * (h1 + 5) + 5
	-- obok ekwipunku, a gdy się nie mieszczą, na środku
	p.x = e.x - p.w - 6 > 4 and e.x - p.w - 6 or (O.FW - p.w) // 2
	p.y = e.x - p.w - 6 > 4 and e.y or max(4, O.FH - p.h - 5)
	p.st = { { typ = "x", x = p.w - 27, y = 5, w = 21, h = 21 } }
	local x = 12
	for _, z in SKL[Ta.kto].zak do local w = O.dlN(z[2], 2) + 18 table.insert(p.st, { typ = "tz", id = z[1], n = z[2], x = x, y = 34, w = w, h = 26 }) x += w + 5 end
	p.czasX = x
	if Ta.zakladka() == "kart" then Kr.rozloz(p, 66) return end
	for i in Ta.oferty() do
		local q = { typ = "tow", id = i, x = 12 + (i - 1) % 2 * (w1 + 6), y = 66 + (i - 1) // 2 * (h1 + 5), w = w1, h = h1 }
		table.insert(p.st, { typ = "cena", id = i, x = q.x + w1 - 109, y = q.y + h1 - 31, w = 104, h = 26 })
		table.insert(p.st, q)
	end
end
function Ta.klucz() return `{Ta.kto} {Ta.zakladka()} {Ta.wersja} {Kr.klucz()}` end
-- okno zamknięte w trakcie otwierania kartonu: rzecz i tak trafia do plecaka
function Ta.zamk() Kr.zamknij() end
function Ta.kluczR() return `{floor(X.kot.zl)} {X.mik.hp.lv}{X.mik.mp.lv} {os.time() // Ta.CO}` end
local function rzeczO(q) return q.it or q.tom and Um.rzecz(q.tom) or q.id and { id = q.id, d = Rz.W[q.id], jak = Rz.W[q.id].jak, bon = {} } or nil end
function Ta.rys(p)
	local sk = SKL[Ta.kto]
	H.ramka(p.w, p.h, Kr.trwa() and Kr.BOX[Kr.scena().nr].n or sk.n, sk.kol)
	-- ile złota ma kotek
	local zl = kasa(floor(X.kot.zl))
	local sz = O.dlN(zl, 2)
	O.napisSr(zl, p.w - 36 - sz, 15, PAP, 2, true) O.znak("zl", p.w - 36 - sz - 16, 9)
	if sk.tab == "kart" then Kr.rys(p) end
	local l = Ta.oferty()
	for _, s in p.st do
		if s.typ == "tz" then
			local tu = s.id == sk.tab
			local f = R.farba(sk.kol)
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, tu and f[2] or PUSK)
			O.napisSr(s.n, s.x + s.w // 2, s.y + s.h // 2, PAP, 2)
		elseif s.typ == "tow" then
			local q = l[s.id]
			local it = rzeczO(q)
			local jak = it and it.jak or 1
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, q.sprz and PUSTE or PAP)
			local iy = s.y + (s.h - S) // 2
			H.okienko(s.x + 5, iy, S, S, c(Rz.JAK[jak].tlo), q.sprz and not q.mik, not q.sprz and it and jak or nil)
			if q.mik then O.flaszka("targ" .. s.id, s.x + 5 + (S - O.fmW) // 2, iy + (S - O.fmH) // 2, q.mik, 1, Ta.RZYM[q.lv], true, nil, 0)
			elseif q.sprz then O.ikonaDuch(Rz.ikona(it), s.x + 5 + S // 2, iy + S // 2)
			else O.ikonaSr(Rz.ikona(it), s.x + 5 + S // 2, iy + S // 2) end
			O.tekst(it and Rz.nazwa(it) or nazwaMik(q), s.x + 60, s.y + 8, q.sprz and cSZ or INK)
			local d = q.mik and Ta.MIK[q.mik][q.lv]
			O.tekst(d and `Restores {floor(d.moc * 100 + .5)}%` or q.tom and "Skill tome" or Rz.JAK[jak].n, s.x + 60, s.y + 25, q.sprz and cSZ or it and Rz.JAK[jak].pas ~= "tecza" and jak > 1 and c(Rz.JAK[jak].pas) or cSZ)
		elseif s.typ == "cena" then continue end
	end
	-- przyciski z ceną na wierzchu
	for _, s in p.st do
		if s.typ == "cena" then
			local q = l[s.id]
			if q.sprz then O.napisSr(q.mik and "YOURS" or "SOLD", s.x + s.w // 2 + 14, s.y + s.h // 2, q.mik and c(PAL.zielj) or c(PAL.szaryj), 2)
			else
				local ok = X.kot.zl >= q.cena and not q.za
				local f, t = R.farba(ok and PAL.ziel or PAL.szary), kasa(q.cena)
				O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(_, r) return r < 2 and f[1] or r > s.h - 9 and f[4] or f[2] end)
				local w = O.dlN(t, 2) + 16
				O.znak("zl", s.x + (s.w - w) // 2, s.y + s.h // 2 - 7) O.napisSr(t, s.x + (s.w - w) // 2 + 16, s.y + s.h // 2 - 1, ok and PAP or q.za and c(PAL.szaryj) or cCZJ, 2, true)
			end
		end
	end
end
-- zegar do nowego towaru zmienia się co sekundę, więc rysuje się osobno
function Ta.zywe(p, px, py, czas, dt)
	if Ta.zakladka() == "kart" then Kr.zywe(p, px, py, czas, dt) return end
	if Ta.zakladka() == "mik" or Ta.zakladka() == "wlo" then return end
	local s = Ta.CO - os.time() % Ta.CO
	local t = ("%d:%02d"):format(s // 60, s % 60)
	local x = px + p.w - 14 - O.dlN("00:00", 2)
	O.napisSr(t, x, py + 47, s < 60 and cCZJ or c(PAL.zloto), 2, true)
	for _, n in { "NEW STOCK IN", "NEW IN" } do
		local w = O.dlN(n, 2) + 6
		if x - w - 4 > px + p.czasX then O.napisSr(n, x - w, py + 47, PAP, 2, true) return end
	end
end
function Ta.wcisk(s, prawy)
	if s.typ == "tz" then
		if not prawy and Ta.zakladka() ~= s.id then SKL[Ta.kto].tab = s.id H.odznacz() H.ulozone() X.dzwiek("klik") end
	elseif s.typ == "cena" then if not prawy then H.odznacz() kup(s.id) H.ulozone() end
	elseif s.typ == "tow" then if X.dotyk then H.zaznacz(s) X.dzwiek("klik") end
	else return Kr.wcisk(s, prawy) end
	return true
end
function Ta.kolko(d)
	if Kr.trwa() then return end
	local z = SKL[Ta.kto].zak
	local i = 1
	for j, q in z do if q[1] == Ta.zakladka() then i = j end end
	SKL[Ta.kto].tab = z[(i + d - 1) % #z + 1][1]
	H.odznacz() H.ulozone() X.dzwiek("klik")
end
-- karta pod myszą: ta sama co w ekwipunku, a obok niej to, co kotek ma teraz na sobie
function Ta.karta(s, p)
	if s.typ == "cena" then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP) end
	if s.typ == "tz" then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP) return end
	if s.typ ~= "tow" and s.typ ~= "cena" then if s.typ:sub(1, 1) == "k" then Kr.karta(s, p) end return end
	local q = Ta.oferty()[s.id]
	if not q or q.sprz and not q.mik then return end
	if s.typ == "tow" then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, c(PAL.zloto)) end
	local uw = q.sprz and { "You already have it", cSZ } or q.za and { `Buy tier {Ta.RZYM[q.lv - 1]} first`, cCZE } or X.kot.zl < q.cena and { "Not enough gold", cCZE } or { X.dotyk and "Tap the price to buy" or "Click the price to buy", cZIE }
	-- z lewej strony okna, a gdy brak miejsca, nad drugą kolumną
	local y = p.y + s.y - 24
	local lewa = p.x > 230
	local function gdzie(w) return lewa and p.x - w - 6 or s.id % 2 == 1 and p.x + p.w // 2 + 4 or p.x + p.w // 2 - w - 4 end
	if q.mik then
		local d, t = Ta.MIK[q.mik][q.lv], Ta.MIK[q.mik][X.mik[q.mik].lv]
		local hp = q.mik == "hp"
		local function por(a, b) return a ~= b and not q.sprz and b or nil end
		local w = { "-", { hp and "Restores health" or "Restores mana", INK, `{floor(d.moc * 100 + .5)}%`, cZIE, byla = por(d.moc, t.moc) and `{floor(t.moc * 100 + .5)}%` }, { "Charges", INK, tostring(d.maks), cZIE, byla = por(d.maks, t.maks) and tostring(t.maks) },
			{ "A charge returns every", INK, `{d.cd} s`, cZIE, byla = por(d.cd, t.cd) and `{t.cd} s` }, "-", { "Better potion, yours forever", cSZ }, "-", uw }
		H.karta(1, `tm{q.mik}{q.lv}{t.moc}{uw[1]}`, lewa and { pr = p.x - 6 } or gdzie(262), y, nazwaMik(q), hp and PAL.czer or PAL.nieb, "Potion", `Tier {Ta.RZYM[q.lv]}`, w)
	elseif q.tom then Ks.kartaTomu(q.tom, lewa and { pr = p.x - 6 } or gdzie(262), y, uw)
	else
		local it = rzeczO(q)
		local w = H.szerRzeczy(it, uw)
		local x = gdzie(w)
		H.kartaRzeczy(1, it, false, x, y, false, uw)
		if q.it then
			local ob = Po.eq[Po.miejsce(it.d)]
			if ob and lewa then local w2 = H.szerRzeczy(ob) if x - w2 - 4 > 0 then H.kartaRzeczy(2, ob, true, x - w2 - 4, y, true) end end
		end
	end
end
return Ta
