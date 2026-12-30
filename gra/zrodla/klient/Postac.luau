-- Postać gracza: co nosi, co ma w plecaku, wykupione umiejętności i wyliczone z tego statystyki.
local PAL = require(script.Parent.Paleta)
local Rz = require(script.Parent.Rzeczy)
local Po = { eq = {}, plecak = {}, inne = {}, STR = 18, ILE = 90, kup = {}, punkty = 0, lvl = 1, wersja = 0, wersjaD = 0 }
-- strony plecaka: ile ich jest razem i ile już odblokowanych (kolejne dokupuje się w Sklepie); rz = rzeczy, in = zakładka Others
Po.STRONY, Po.otw = { rz = 5, ["in"] = 2 }, { rz = 1, ["in"] = 1 }
Po.slot5 = false -- piąte miejsce na umiejętność ze Sklepu
local NAPIS = { bron = { "bron1", "bron2" }, pier = { "pier1", "pier2" } }

-- ---------- drzewko ----------
-- układ i premie są w Drzewo.luau. Klasę (główny heks przy kotku) wybiera się raz; do innej krainy trzeba dojść heksami.
local Dr = require(script.Parent.Drzewo)
Po.WEZ, Po.LACZ, Po.KLASY, Po.KLASA, Po.POGR = Dr.W, Dr.LACZ, Dr.KLASY, Dr.KLASA, Dr.POGR
Po.NAZWY = Dr.NAZWY
Po.klasa = nil
-- najkrótsze drogi od wykupionych heksów do wszystkich pozostałych; liczone od nowa po każdej zmianie
local dr = { w = -1, od = {}, ile = {} }
local function drogi()
	if dr.w == Po.wersjaD then return end
	local od, ile, kol = {}, {}, {}
	if Po.klasa then for i in Po.kup do ile[i] = 0 table.insert(kol, i) end end
	local n = 1
	while kol[n] do
		local a = kol[n]
		n += 1
		for _, b in Po.WEZ[a].obok do
			if b ~= 0 and not ile[b] and not Po.WEZ[b].kl then ile[b], od[b] = ile[a] + 1, a table.insert(kol, b) end
		end
	end
	dr = { w = Po.wersjaD, od = od, ile = ile }
end
-- lista heksów do wykupienia, żeby dojść do i (razem z nim); druga wartość to heks, od którego droga się zaczyna
function Po.droga(i)
	drogi()
	if not dr.ile[i] or dr.ile[i] == 0 then return nil end
	local l = {}
	while dr.od[i] do table.insert(l, 1, i) i = dr.od[i] end
	return l, i
end
function Po.dostepny(i)
	if Po.WEZ[i].kl then return Po.klasa == nil end
	drogi()
	return dr.ile[i] == 1
end
function Po.zamkniety(i) return Po.WEZ[i].kl ~= nil and Po.klasa ~= nil and Po.klasa ~= Po.WEZ[i].kl end
-- wykupuje heks razem z całą drogą do niego; zwraca listę nowych heksów
function Po.kupuj(i)
	local e = Po.WEZ[i]
	if e.kl then
		if Po.klasa then return nil end
		Po.klasa = e.kl
		Po.kup[i] = true Po.wersjaD += 1 Po.licz()
		return { i }
	end
	local l = Po.droga(i)
	if not l or #l > Po.punkty then return nil end
	for _, j in l do Po.kup[j] = true end
	Po.punkty -= #l Po.wersjaD += 1 Po.licz()
	return l
end
-- zwrot punktów; klasa zostaje na zawsze
function Po.cofnij()
	local n = 0
	for i in Po.kup do if not Po.WEZ[i].kl then n += 1 end end
	Po.kup = Po.klasa and { [Po.KLASA[Po.klasa]] = true } or {}
	Po.punkty += n Po.wersjaD += 1 Po.licz()
	return n
end

-- ---------- statystyki ----------
function Po.licz()
	local s, zr = {}, {}
	for k in Rz.NAZ do s[k] = 0 zr[k] = { rzeczy = 0, drzewo = 0 } end
	local function dod(k, v, skad) s[k] += v zr[k][skad] += v end
	for _, it in Po.eq do
		local d = it.d
		if d.armor then dod("armor", d.armor, "rzeczy") end
		if d.blok then dod("blok", d.blok, "rzeczy") end
		for _, b in d.st or {} do dod(b[1], b[2], "rzeczy") end
		for _, b in Rz.wszystkie(it) do dod(b[1], b[2], "rzeczy") end
	end
	local spec = {}
	for i in Po.kup do
		local w = Po.WEZ[i]
		for _, b in w.st do dod(b[1], b[2], "drzewo") end
		-- premie z bronią działają tylko wtedy, gdy ta broń jest w łapie
		if w.bst and Po.eq.bron1 and Po.eq.bron1.d.typ == w.br then for _, b in w.bst do dod(b[1], b[2], "drzewo") end end
		if w.d and w.d.spec then spec[w.d.spec] = true end
	end
	if spec.zwinny and s.szyb > 0 then dod("tempo", math.floor(s.szyb / 2), "drzewo") end
	if spec.runy and s.czar > 0 then dod("atk", math.floor(s.czar / 2), "drzewo") end
	local l = Po.lvl - 1
	local b1, b2 = Po.eq.bron1, Po.eq.bron2
	local lo, hi = 4, 6 -- gołe łapy
	if b1 then lo, hi = b1.d.dmg[1], b1.d.dmg[2] end
	if b2 and b2.d.dmg then lo += b2.d.dmg[1] * .35 hi += b2.d.dmg[2] * .35 end -- drugi miecz dokłada jedną trzecią
	local ma, mc = 1 + .08 * l + s.atk / 100, 1 + .08 * l + s.czar / 100
	local cl, ch = 6, 9 -- bez różdżki czary są słabe
	if b1 and b1.d.cdmg then cl, ch = b1.d.cdmg[1], b1.d.cdmg[2] end
	local tarcza = b2 ~= nil and b2.d.tarcza == true
	Po.zr = zr
	Po.S = {
		mhp = math.max(20, math.floor((100 + 10 * l + s.hp) * (spec.olbrzym and 1.25 or 1))), mos = s.os, mmp = math.max(20, 60 + 4 * l + s.mp), amin = lo * ma, amax = hi * ma, cmin = cl * mc, cmax = ch * mc,
		kryt = 10 + s.kryt, krytm = 200 + s.krytm, tempo = math.max(.4, 1 + s.tempo / 100), szyb = math.max(.4, 1 + s.szyb / 100),
		armor = math.max(-30, s.armor), red = math.max(-30, s.armor) / (math.max(-30, s.armor) + 70), tarcza = tarcza, blok = tarcza and math.min(90, s.blok) or 0,
		hpr = s.hpr, mpr = 4 + s.mpr, zas = b1 and b1.d.zas or 0, dlugi = b1 ~= nil and b1.d.dwu == true and b1.d.typ == "miecz", typ = b1 and b1.d.typ or "miecz",
		unik = math.clamp(5 + s.unik, 0, 60), luck = s.luck, sloty = Po.slot5 and 5 or 4, spec = spec,
		el = { ogien = s.ogien + s.el, zimno = s.zimno + s.el, blysk = s.blysk + s.el },
		-- ez: żywioł z rzeczy i drzewka, dokładany do każdego ciosu; ell: ogólna premia, za każdym razem w inny żywioł
		ez = { ogien = s.ogien, zimno = s.zimno, blysk = s.blysk }, ell = s.el, chaos = s.chaos, wyb = s.wyb, krad = s.krad, kolc = s.kolc, umd = s.umd, odn = s.odn, podp = s.podp, roz = s.roz, por = s.por, zl = s.zl, prz = s.prz, prza = s.prza, nak = { ogien = s.nogien, zimno = s.nzimno, blysk = s.nblysk }, cud = math.min(75, s.cud),
		res = { ogien = math.min(75, s.rogien + s.res), zimno = math.min(75, s.rzimno + s.res), blysk = math.min(75, s.rblysk + s.res) },
	}
	-- żywioł, którego jest najwięcej, barwi cięcia i strzały
	local dom, ile = nil, 0
	for _, k in { "ogien", "zimno", "blysk" } do if s[k] > ile then dom, ile = k, s[k] end end
	Po.S.dom = dom
	Po.S.ch = {} for _, k in { "chaos", "wyb", "cud" } do if s[k] ~= 0 then table.insert(Po.S.ch, k) end end
	-- wygląd kotka
	local e = Po.eq
	Po.wyglad = { prawa = b1 and b1.d, lewa = b2 and b2.d, helm = e.helm and e.helm.d, zbroja = e.zbroja and e.zbroja.d, spodnie = e.spodnie and e.spodnie.d, rece = e.rece and e.rece.d, buty = e.buty and e.buty.d, amulet = e.amulet and e.amulet.d }
	Po.wersja += 1
	if Po.poZmianie then Po.poZmianie() end
end

-- ---------- zakładanie i przekładanie ----------
local function wolny()
	for i = 1, Po.otw.rz * Po.STR do if not Po.plecak[i] then return i end end
	return nil
end
Po.wolny = wolny
-- czy podnoszona rzecz znajdzie miejsce (ze stosu wystarczy, że wejdzie część)
function Po.zmiesci(it)
	if not it.ile then return wolny() ~= nil end
	for j = 1, Po.otw["in"] * Po.STR do local q = Po.inne[j] if not q or q.id == it.id and q.ile < q.d.stos then return true end end
	return false
end
function Po.dodaj(it)
	-- rzeczy do kraftowania leżą w zakładce Others: jeden rodzaj to jeden stos, więc nie zabierają miejsca przedmiotom
	if it.ile then
		-- stos ma limit (it.d.stos): najpierw dopełniają się zaczęte, potem zajmuje się puste miejsce; reszta zostaje na ziemi
		local n = Po.otw["in"] * Po.STR
		for j = 1, n do local q = Po.inne[j] if q and q.id == it.id and it.ile > 0 then Po.przeloz(it, q) end end
		if it.ile < 1 then return true end
		for j = 1, n do if not Po.inne[j] then Po.inne[j] = it Po.wersja += 1 return true end end
		return false
	end
	local i = wolny()
	if not i then return false end
	Po.plecak[i] = it Po.wersja += 1
	return true
end
-- czy przedmiot może trafić w to miejsce
function Po.pasuje(d, slot)
	if d.gdzie == "bron" then return slot == "bron1" or slot == "bron2" and (d.tarcza or d.typ == "miecz" and not d.dwu) or slot == "bron2" and d.dwu end
	if d.gdzie == "pier" then return slot == "pier1" or slot == "pier2" end
	return d.gdzie == slot
end
function Po.miejsce(d, slot)
	local e = Po.eq
	if d.gdzie == "bron" then
		if d.dwu then return "bron1" elseif d.tarcza then return "bron2" end
		if slot == "bron2" and e.bron1 and not e.bron1.d.dwu and d.typ == "miecz" and e.bron1.d.typ == "miecz" then return "bron2" end
		return "bron1"
	elseif d.gdzie == "pier" then return slot or (e.pier1 and not e.pier2 and "pier2") or "pier1" end
	return d.gdzie
end
function Po.zaloz(i, slot)
	local it = Po.plecak[i]
	if not it then return false end
	local d, e = it.d, Po.eq
	if slot and not Po.pasuje(d, slot) then return false, "WRONG SLOT" end
	local cel = Po.miejsce(d, slot)
	local schodzi = {}
	if e[cel] then table.insert(schodzi, cel) end
	if e.bron2 and (d.dwu or cel == "bron1" and d.typ ~= "miecz" and not e.bron2.d.tarcza) then table.insert(schodzi, "bron2") end
	if cel == "bron2" and e.bron1 and e.bron1.d.dwu then table.insert(schodzi, "bron1") end
	local n = 1
	for j = 1, Po.otw.rz * Po.STR do if not Po.plecak[j] then n += 1 end end
	if #schodzi > n then return false, "BAG FULL" end
	Po.plecak[i] = nil
	for q, s in schodzi do
		local j = q == 1 and i or wolny()
		Po.plecak[j] = e[s] e[s] = nil
	end
	e[cel] = it
	Po.licz()
	return true
end
function Po.zdejmij(slot, j)
	local e = Po.eq
	local it = e[slot]
	if not it then return false end
	if j and Po.plecak[j] then
		if Po.pasuje(Po.plecak[j].d, slot) then return Po.zaloz(j, slot) end
		j = nil
	end
	j = j or wolny()
	if not j then return false, "BAG FULL" end
	Po.plecak[j] = it e[slot] = nil
	Po.licz()
	return true
end
-- ---------- skrytka w zaułku ----------
-- zakładki po STRS miejsc, na rzeczy każdego rodzaju; otwS = ile zakładek jest odblokowanych
Po.skrytka, Po.STRS, Po.ZAKS, Po.otwS = {}, 84, 8, 4
-- wkłada rzecz na zakładkę t: najpierw do zaczętych stosów, potem na miejsce j albo na pierwsze wolne; zwraca numer miejsca (0 = weszła w stosy) albo nil, gdy coś zostało
function Po.schowaj(it, t, j)
	local od = (t - 1) * Po.STRS
	if j and Po.skrytka[j] then j = nil end
	if it.ile and not j then
		for i = od + 1, od + Po.STRS do local q = Po.skrytka[i] if q and q.id == it.id and it.ile > 0 then Po.przeloz(it, q) end end
		if it.ile < 1 then return 0 end
	end
	if not j then for i = od + 1, od + Po.STRS do if not Po.skrytka[i] then j = i break end end end
	if not j then return nil end
	Po.skrytka[j] = it Po.wersja += 1
	return j
end
-- dosypuje ze stosu a do stosu b, ile się zmieści
function Po.przeloz(a, b)
	local n = math.min(a.ile, b.d.stos - b.ile)
	a.ile -= n b.ile += n Po.wersja += 1
	return n
end
-- gdzie = Po.plecak albo Po.inne
function Po.zamien(gdzie, a, b)
	-- dwa stosy tego samego rodzaju łączą się w jeden
	local x, y = gdzie[a], gdzie[b]
	if x and y and x.ile and x.id == y.id and y.ile < y.d.stos then Po.przeloz(x, y) if x.ile < 1 then gdzie[a] = nil end return true end
	gdzie[a], gdzie[b] = gdzie[b], gdzie[a]
	Po.wersja += 1
	return true
end
-- zabiera n kłębków ze stosu; pusty stos znika
function Po.zuzyj(it, n)
	it.ile -= n
	if it.ile < 1 then for i = 1, Po.ILE do if Po.inne[i] == it then Po.inne[i] = nil end end end
	Po.wersja += 1
end
-- między założonymi: pierścienie albo dwa miecze
function Po.zamienZal(a, b)
	local e = Po.eq
	local x, y = e[a], e[b]
	local para = (a == "pier1" or a == "pier2") and (b == "pier1" or b == "pier2")
	if (a == "bron1" or a == "bron2") and (b == "bron1" or b == "bron2") then para = x and y and x.d.dmg and y.d.dmg and x.d.typ == "miecz" and y.d.typ == "miecz" and not x.d.dwu and not y.d.dwu end
	if not para then return false, "WRONG SLOT" end
	e[a], e[b] = y, x
	Po.licz()
	return true
end
return Po
