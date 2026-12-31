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
local RODZ = { miecz = 1, dlugi = 1.35, luk = 1.2, rozdzka = 1.2, tarczad = .8, tarczaz = 1.2, kolczan = .9, fokus = .9, helms = .7, helmz = 1, zbrojas = .9, zbrojaz = 1.35, spodnies = .8, spodniez = 1.1, reces = .65, recez = .9, butys = .8, butyz = 1.1, pierr = 1, piers = 1, piere = 1.1, amur = 1.3, amus = 1.3 }
local RZAD = { 90, 380, 1600, 6500, [15] = 9000 } -- 15 = unikat (tylko do sprzedania)
local TOMY = { 120, 200, 320, 650, 950, 1400, 2400, 3400, 4800, 9500 }
local WLO = { { "wl2", 140 }, { "wl3", 600 }, { "wl4", 2800 }, { "igla", 450 }, { "kosc", 700 }, { "wlc", 1000 }, { "wlt", 7000 } }
-- mikstury: moc = część życia albo many, maks = ładunki, cd = co ile sekund wraca jeden; kupuje się je po kolei i zostają na zawsze
Ta.MIK = {
	hp = { { moc = .4, maks = 3, cd = 12 }, { moc = .5, maks = 3, cd = 11, cena = 400 }, { moc = .6, maks = 4, cd = 10, cena = 1500 }, { moc = .7, maks = 4, cd = 9, cena = 5000 }, { moc = .85, maks = 5, cd = 8, cena = 15000 } },
	mp = { { moc = .5, maks = 3, cd = 10 }, { moc = .6, maks = 3, cd = 9, cena = 300 }, { moc = .7, maks = 4, cd = 8, cena = 1200 }, { moc = .8, maks = 4, cd = 7, cena = 4000 }, { moc = .95, maks = 5, cd = 6, cena = 12000 } },
}
function Ta.ustawMik(m, n, lv) local d = Ta.MIK[n][lv] m.lv, m.moc, m.maks, m.cd, m.n, m.t, m.puls = lv, d.moc, d.maks, d.cd, d.maks, 0, 1 end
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
				it.lv = min(Rz.poziom(it), Po.lvl + Rz.POZ.sklep) -- w sklepie widać też rzeczy na trochę później
				return { it = it, cena = zaokr(RODZ[id] * RZAD[it.jak] * g:NextNumber(.9, 1.12)) }
			end
			local t = { bron = {}, panc = {}, tomy = {}, biz = {} }
			-- z każdej broni dwie różne odmiany
			for _, id in { "miecz", "dlugi", "luk", "rozdzka" } do
				local l = Rz.ODM[id]
				local a = g:NextInteger(1, #l)
				table.insert(t.bron, rz(id, l[a])) table.insert(t.bron, rz(id, l[(a - 1 + g:NextInteger(1, #l - 1)) % #l + 1]))
			end
			-- z każdej części stroju jedna sztuka, skórzana albo żelazna, a na końcu kołczan i coś w drugą łapę do kostura
			local l = { "helm", "zbroja", "spodnie", "rece", "buty", "tarcza" }
			for i = 1, 8 do
				local n = l[i]
				table.insert(t.panc, i > 6 and rz(i == 7 and "kolczan" or "fokus") or rz(n .. (g:NextNumber() < .5 and "z" or n == "tarcza" and "d" or "s")))
			end
			for i, q in { { 1, 2 }, { 1, 3 }, { 2, 4 }, { 3, 5 }, { 4, 6 }, { 5, 7 }, { 6, 9 }, { 7, 10 } } do local lv, naj = g:NextInteger(q[1], q[2]), Po.lvl + Rz.POZ.sklep if lv > naj then lv = naj - (lv - naj - 1) % 3 end t.tomy[i] = { tom = lv, cena = zaokr(TOMY[lv] * g:NextNumber(.92, 1.1)) } end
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
	sklep = { n = "SHOPKEEPER", kol = PAL.guzik, tab = "bron", zak = { { "bron", "WEAPONS" }, { "panc", "ARMOR" }, { "kart", "BOXES" }, { "skup", "SELL" } } },
	zaklinacz = { n = "ENCHANTER", kol = PAL.fioletc, tab = "mik", zak = { { "mik", "POTIONS" }, { "tomy", "TOMES" }, { "wlo", "CRAFTING" }, { "biz", "JEWELRY" } } },
}
function Ta.zakladka() return SKL[Ta.kto].tab end
-- co leży na widocznej zakładce: { cena, it | tom | id | mik + lv, sprz = już kupione, za = najpierw niższy poziom }
function Ta.oferty()
	local tab = Ta.zakladka()
	if tab == "kart" or tab == "skup" then return {} end
	if tab == "wlo" then
		local l = {} for i, q in WLO do l[i] = { id = q[1], cena = q[2] } end
		table.insert(l, { id = Rz.STYL[os.time() // Ta.CO % #Rz.STYL + 1], cena = 1900 }) -- co kwadrans inna włóczka stylu
		return l
	end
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
		Ta.ustawMik(X.mik[q.mik], q.mik, q.lv)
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

-- ---------- skup ----------
-- sklepikarz płaci piątą część tego, za ile sam by sprzedał, i trochę za każde ulepszenie; tyle, żeby nie opłacało się ulepszać rzeczy na sprzedaż
function Ta.wycena(it)
	local r = RODZ[it.d.r] or 1
	return max(5, floor((RZAD[it.jak] * .2 * r + #it.bon * 12) / 5 + .5) * 5)
end
local zazn, sprzedane, strS = {}, nil, 1 -- zaznaczone numery miejsc w plecaku, ostatnia sprzedaż { zl, rzeczy }, strona
-- rzeczy z plecaka od najsłabszych; rzecz w drodze do plecaka jeszcze się nie liczy
local function doSkupu()
	local l = {}
	for i = 1, Po.ILE do local it = Po.plecak[i] if it and not it.leci then table.insert(l, i) end end
	table.sort(l, function(a, b) local x, y = Po.plecak[a], Po.plecak[b] if x.jak ~= y.jak then return x.jak < y.jak end return a < b end)
	return l
end
local function suma() local n, zl = 0, 0 for i, it in zazn do if Po.plecak[i] == it then n += 1 zl += Ta.wycena(it) else zazn[i] = nil end end return n, zl end
local function sprzedaj()
	local n, zl = suma()
	if n < 1 then H.nie("MARK SOMETHING FIRST") return end
	sprzedane = { zl = zl, l = {} }
	for i, it in zazn do table.insert(sprzedane.l, it) Po.plecak[i] = nil end
	table.clear(zazn)
	X.kot.zl += zl X.kot.pulsz = 1
	X.dzwiek("kasa") H.dobrze(`+{zl} GOLD`)
	Po.wersja += 1 Ta.wersja += 1
	if X.sprzedano then X.sprzedano(n) end
end
-- cofnięcie ostatniej sprzedaży: rzeczy wracają, złoto też
local function cofnij()
	local s = sprzedane
	if not s then return end
	local wol = 0
	for i = 1, Po.otw.rz * Po.STR do if not Po.plecak[i] then wol += 1 end end
	if wol < #s.l then H.nie("BAG FULL") return end
	if X.kot.zl < s.zl then H.nie("NOT ENOUGH GOLD") return end
	X.kot.zl -= s.zl
	for _, it in s.l do Po.dodaj(it) end
	sprzedane = nil
	X.dzwiek("wez") H.dobrze("TAKEN BACK")
	Po.wersja += 1 Ta.wersja += 1
end
-- zaznacza albo odznacza wszystko tej rzadkości
local function hurt(jak)
	local l, byly = {}, true
	for _, i in doSkupu() do if Po.plecak[i].jak == jak then table.insert(l, i) if zazn[i] ~= Po.plecak[i] then byly = false end end end
	if #l < 1 then H.nie("NOTHING LIKE THIS") return end
	for _, i in l do zazn[i] = if byly then nil else Po.plecak[i] end
	X.dzwiek("klik", 1, byly and .85 or 1.1) Ta.wersja += 1
end
local HUR = { { 1, "COMMON" }, { 2, "RARE" }, { 3, "EPIC" } }
local function rozlozSkup(p)
	local s, k = 48, 52
	local kol = (p.w - 24 + 4) // k
	local x0 = (p.w - kol * k + 4) // 2
	local wie = max(2, (p.h - 66 - 40) // k)
	local l = doSkupu()
	local na = kol * wie
	local str = max(1, math.ceil(#l / na))
	strS = min(strS, str)
	p.naStr, p.stron = na, str
	for i = 1, na do
		local nr = l[(strS - 1) * na + i]
		table.insert(p.st, { typ = nr and "sku" or "pus", id = nr or 0, x = x0 + (i - 1) % kol * k, y = 66 + (i - 1) // kol * k, w = s, h = s })
	end
	local y = p.h - 38
	local x = 12
	for _, q in HUR do local w = O.dlN(q[2], 2) + 16 table.insert(p.st, { typ = "hurt", id = q[1], n = q[2], x = x, y = y, w = w, h = 28 }) x += w + 5 end
	if str > 1 then table.insert(p.st, { typ = "strs", id = 1, x = x + 2, y = y, w = 46, h = 28 }) x += 53 end
	local w = min(168, p.w - 12 - x - 5)
	table.insert(p.st, { typ = "sprz", id = 1, x = p.w - 12 - w, y = y, w = w, h = 28 })
	if sprzedane and p.w - 12 - w - 5 - 64 > x then table.insert(p.st, { typ = "cof", id = 1, x = p.w - 12 - w - 69, y = y, w = 64, h = 28 }) end
end
local function guz(s, t, f, zn)
	O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(_, r) return r < 2 and f[1] or r > s.h - 9 and f[4] or f[2] end)
	local w = O.dlN(t, 2) + (zn and 16 or 0)
	if zn then O.znak(zn, s.x + s.w - (s.w - w) // 2 - 14, s.y + s.h // 2 - 7) end
	O.napisSr(t, s.x + (s.w - w) // 2, s.y + s.h // 2 - 1, PAP, 2, true)
end
local function rysSkup(p)
	local n, zl = suma()
	for _, s in p.st do
		if s.typ == "sku" then
			local it = Po.plecak[s.id]
			if not it then continue end
			H.miejsce(s, it)
			if zazn[s.id] == it then
				-- zaznaczone: zielona ramka i ptaszek
				O.obrys(s.x, s.y, s.w, s.h, 4, c(PAL.ziel)) O.owal(s.x + s.w - 19, s.y + s.h - 19, 18, 18, 5, INK) O.owal(s.x + s.w - 17, s.y + s.h - 17, 14, 14, 3, c(PAL.ziel))
				for i = 0, 2 do O.pkt(s.x + s.w - 15 + i, s.y + s.h - 11 + i, 2, 3, PAP) end for i = 0, 4 do O.pkt(s.x + s.w - 12 + i, s.y + s.h - 10 - i, 2, 3, PAP) end
			end
		elseif s.typ == "pus" then H.okienko(s.x, s.y, s.w, s.h, PUSTE, true)
		elseif s.typ == "hurt" then guz(s, s.n, R.farba(Rz.JAK[s.id].ram))
		elseif s.typ == "strs" then guz(s, `{strS}/{p.stron}`, R.farba(PAL.guzik))
		elseif s.typ == "cof" then guz(s, "UNDO", R.farba(PAL.zlotoc))
		elseif s.typ == "sprz" then guz(s, n > 0 and `SELL {n}  +{Ta.kasa(zl)}` or "SELL", R.farba(n > 0 and PAL.ziel or PAL.szary), n > 0 and "zl" or nil) end
	end
	if #doSkupu() < 1 then O.napisSr("YOUR BAG IS EMPTY", p.w // 2, 66 + (p.h - 106) // 2, PAP, 3) end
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
	if Ta.zakladka() == "skup" then rozlozSkup(p) return end
	for i in Ta.oferty() do
		local q = { typ = "tow", id = i, x = 12 + (i - 1) % 2 * (w1 + 6), y = 66 + (i - 1) // 2 * (h1 + 5), w = w1, h = h1 }
		table.insert(p.st, { typ = "cena", id = i, x = q.x + w1 - 109, y = q.y + h1 - 31, w = 104, h = 26 })
		table.insert(p.st, q)
	end
end
function Ta.klucz() return `{Ta.kto} {Ta.zakladka()} {Ta.wersja} {Kr.klucz()} {Ta.zakladka() == "skup" and Po.wersja or ""}` end
-- okno zamknięte w trakcie otwierania kartonu: rzecz i tak trafia do plecaka
function Ta.zamk() Kr.zamknij() if next(zazn) then table.clear(zazn) end end
function Ta.kluczR() return `{Po.lvl} {floor(X.kot.zl)} {X.mik.hp.lv}{X.mik.mp.lv} {os.time() // Ta.CO}` end
local function rzeczO(q) return q.it or q.tom and Um.rzecz(q.tom) or q.id and { id = q.id, d = Rz.W[q.id], jak = Rz.W[q.id].jak, bon = {} } or nil end
function Ta.rys(p)
	local sk = SKL[Ta.kto]
	H.ramka(p.w, p.h, Kr.trwa() and Kr.BOX[Kr.scena().nr].n or sk.n, sk.kol)
	-- ile złota ma kotek
	local zl = kasa(floor(X.kot.zl))
	local sz = O.dlN(zl, 2)
	O.napisSr(zl, p.w - 36 - sz, 15, PAP, 2, true) O.znak("zl", p.w - 36 - sz - 16, 9)
	if sk.tab == "kart" then Kr.rys(p) elseif sk.tab == "skup" then rysSkup(p) end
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
			-- broń w jakiejś wersji ma trzy wiersze: nazwa, końcówka w kolorze prefiksu, rzadkość
			local n1, n2 = (it and Rz.nazwa(it, true) or nazwaMik(q)):match("^([^\n]+)\n?(.*)$")
			local tr = n2 ~= ""
			O.tekst(n1, s.x + 60, s.y + (tr and (s.h > 58 and 6 or 5) or 8), q.sprz and cSZ or INK)
			if tr then O.tekst(n2, s.x + 60, s.y + (s.h > 58 and 22 or 20), q.sprz and cSZ or H.kolStat((it.pre2 or it.pre)[1])) end
			local d = q.mik and Ta.MIK[q.mik][q.lv]
			local op, oy = d and `Restores {floor(d.moc * 100 + .5)}%` or q.tom and "Skill tome" or Rz.JAK[jak].n, s.y + (tr and (s.h > 58 and 38 or 35) or 25)
			local lv = it and (it.lv or it.tom)
			if lv and lv > Po.lvl and not q.sprz then O.tekst("LV " .. lv, s.x + s.w - 9, s.y + (tr and (s.h > 58 and 6 or 5) or 8), cCZE, 2) end -- w rogu: wymagany poziom, którego kotek jeszcze nie ma
			O.tekst(op, s.x + 60, oy, q.sprz and cSZ or it and Rz.JAK[jak].pas ~= "tecza" and jak > 1 and c(Rz.JAK[jak].pas) or cSZ)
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
	if Ta.zakladka() == "mik" or Ta.zakladka() == "wlo" or Ta.zakladka() == "skup" then return end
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
	elseif s.typ == "sku" then
		-- pierwsze dotknięcie na telefonie też od razu zaznacza; kartę pokazuje najechanie albo zaznaczenie
		if X.dotyk then H.zaznacz(s) end
		zazn[s.id] = if zazn[s.id] then nil else Po.plecak[s.id]
		X.dzwiek("klik", 1, zazn[s.id] and 1.1 or .85) Ta.wersja += 1
	elseif s.typ == "hurt" then if not prawy then H.odznacz() hurt(s.id) end
	elseif s.typ == "strs" then if not prawy then H.odznacz() strS = strS % PAN.targ.stron + 1 H.ulozone() X.dzwiek("klik") Ta.wersja += 1 end
	elseif s.typ == "sprz" then if not prawy then H.odznacz() sprzedaj() H.ulozone() end
	elseif s.typ == "cof" then if not prawy then H.odznacz() cofnij() H.ulozone() end
	elseif s.typ == "pus" then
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
	if s.typ == "tz" or s.typ == "hurt" or s.typ == "strs" or s.typ == "sprz" or s.typ == "cof" then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP) return end
	if s.typ == "sku" then
		local it = Po.plecak[s.id]
		if not it then return end
		O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP)
		local uw = { `Sells for {kasa(Ta.wycena(it))} gold`, c(PAL.zlotoc) }
		local w = H.szerRzeczy(it, uw)
		H.kartaRzeczy(1, it, false, p.x > 230 and p.x - w - 6 or s.x > p.w // 2 and p.x + s.x - w - 6 or p.x + s.x + s.w + 6, p.y + s.y - 24, false, uw)
		return
	end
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
