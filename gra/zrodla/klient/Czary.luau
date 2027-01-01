--!native
--!optimize 2
-- Walka z daleka i umiejętności: pociski, wybuchy, lód, błyskawice. Liczby i opisy są w Umiejetnosci.luau.
local PAL = require(script.Parent.Paleta)
local R, O, M = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Modele)
local Po, Um, K = require(script.Parent.Postac), require(script.Parent.Umiejetnosci), require(script.Parent.Kotek)
local Cz = {}
local floor, sin, cos, abs, min, max, pi = math.floor, math.sin, math.cos, math.abs, math.min, math.max, math.pi
local G, kot, g = nil, nil, Random.new() -- G: kot, wrogowie, zran, kostka, dzwiek, krag, zajete, wysokie, wolne, kat, kier, wstrzas
local poc, pola, gromy, kolce, wyb, spada = {}, {}, {}, {}, {}, {}
local cEL = { ogien = O.c(PAL.ogien), zimno = O.c(PAL.zimnoj), blysk = O.c(PAL.blysk), trzy = O.c(PAL.fioletj), fiolet = O.c(PAL.rzad3), swiatlo = O.c(PAL.zloto) }
Cz.cEL = cEL
local CZA = { ogien = { PAL.ogien, PAL.ogienj, PAL.czerc }, zimno = { PAL.zimno, PAL.zimnoj, PAL.papier }, blysk = { PAL.blysk, PAL.blyskj, PAL.papier }, chaos = { PAL.chaos, PAL.chaosj, PAL.chaosc }, fiolet = { PAL.rzad3, PAL.fioletj, PAL.fioletc }, trzy = { PAL.ogien, PAL.zimno, PAL.blysk }, swiatlo = { PAL.zloto, PAL.papier, PAL.blyskj }, wiatr = { PAL.piasek, PAL.papier, PAL.skalaj }, znak = { PAL.ziel, PAL.zielj, PAL.papier } }
local zeg = 0 -- czas czarów
Cz.mn = {} -- chwilowe wzmocnienie rzuconego czaru (ELEMENT FLOW)
function Cz.start(x) G = x kot = x.kot end
-- umiejętność pasywna; kot innego gracza (G.obcy) nie korzysta z moich
local function dzi(id) return not G.obcy and Um.dziala(id) or nil end

local function filtr(l, f) for i = #l, 1, -1 do if not f(l[i]) then table.remove(l, i) end end end
local function pyl(x, y, z, el, sila, k) G.kostka(x, y, z, CZA[el][g:NextInteger(1, 3)], sila, k or .28) end
local function trafiaj(x, y, ro, f)
	for _, w in G.wrogowie do
		local dx, dy = w.x - x, w.y - y
		local d = math.sqrt(dx * dx + dy * dy)
		if w.hp > 0 and d < ro + w.r then f(w, dx / max(d, .1), dy / max(d, .1), d) end
	end
end
-- k = część obrażeń, el = żywioł (przy czarach z trzema trzeba go podać), lk = drobne trafienie z serii (nie zatrzymuje obrazu)
local function ran(w, id, dx, dy, sila, k, el, lk)
	local u = Um.L[id]
	el = el or u.el
	local a, b = Um.obrazenia(id, nil, el)
	local i = g:NextNumber(a, b) * (k or 1) * (Cz.mn[id] or 1)
	G.zran(w, i, dx, dy, sila, el, { um = true, id = id, lk = lk, nak = u.nak, kryt = u.sk.kryt, baza = i / Um.mnoz(id, el) })
end
-- wciąganie: im cięższy przeciwnik, tym słabiej
local function ciagnij(w, dx, dy, sila, dt)
	if G.obcy then return end
	local m = sila * dt * (w.typ == "golem" and (w.k > 1 and .3 or .65) or 1)
	w.kx -= dx * m w.ky -= dy * m
end
local function grom(x0, y0, z0, x1, y1, z1, gr) table.insert(gromy, { x0, y0, z0, x1, y1, z1, t = 0, n = g:NextInteger(1, 9999), gr = gr or 5 }) end
local function zNieba(x, y) grom(x + 1.5, y - 1.5, 11, x, y, .3, 7) for _ = 1, 6 do pyl(x, y, .4, "blysk", 5) end end
local function wybuch(x, y, el, k) table.insert(wyb, { x = x, y = y, el = el, k = k, t = 0 }) for _ = 1, 10 do pyl(x + g:NextNumber(-.6, .6), y + g:NextNumber(-.6, .6), 1, el, 6, .34) end end
local function lod(x, y, k, po) table.insert(kolce, { x = x, y = y, k = k, v = g:NextInteger(0, 3), t = -(po or 0) }) end
Cz.grom, Cz.zNieba, Cz.wybuch, Cz.lod, Cz.pyl = grom, zNieba, wybuch, lod, pyl -- używają ich też stany przeciwników
-- dla mocy unikatów (Moce.luau): płomień, który tylko się pali, i gwiazda spadająca z nieba (f = co robi, gdy spadnie)
function Cz.slad(x, y, dl) table.insert(pola, { typ = "slad", x = x, y = y, t = 0, dl = dl, f = g:NextInteger(0, 7), k = ({ .7, .9, 1.1 })[g:NextInteger(1, 3)] }) end
function Cz.gwiazdaSpada(x, y, f) table.insert(pola, { typ = "gwspada", x = x, y = y, t = 0, dl = .28, f = f }) end
local function pierscien(x, y, ro)
	G.krag(x, y, ro, .4, cEL.zimno)
	for q, n in { [.5] = 5, [.88] = 10 } do for i = 1, n do local a = (i + g:NextNumber(-.2, .2)) * 2 * pi / n lod(x + cos(a) * ro * q, y + sin(a) * ro * q, q < .6 and .8 or 1.05, q * .12) end end
end
-- najbliższy żywy przeciwnik: w promieniu ro od punktu, opcjonalnie w stożku wokół kierunku
local function naj(x, y, ro, bylo, kie, st)
	local nd, nw = ro, nil
	for _, w in G.wrogowie do
		if w.hp > 0 and not (bylo and bylo[w]) then
			local dx, dy = w.x - x, w.y - y
			local d = math.sqrt(dx * dx + dy * dy) - w.r
			if d < nd and (not kie or abs((G.kat(dx, dy) - kie + 180) % 360 - 180) < st) then nd, nw = d, w end
		end
	end
	return nw
end
local function wys(w) return w.typ == "golem" and 3 * w.k + .4 or 1 end
-- co leci z broni, jakim żywiołem i jak jest trzymana; broń innego gracza (G.obcy) widać po jego wyglądzie, a jego mocy z drzewka nie znamy
local ZADNE = {}
local function zBroni()
	if not G.obcy then local s = Po.S return s.strz, s.zywk or s.dom, s.trz, s.spec end
	local d = kot.wyglad and kot.wyglad.prawa
	if not d then return nil, nil, nil, ZADNE end
	return d.strz, d.zywk or d.zyw, d.trz, ZADNE
end
local function leci(p) p.t = 0 if p.typ == "strz" or p.typ == "gwiazda" and not p.mala then p.co = zBroni() end p.bylo = {} p.dx, p.dy = G.kier(p.rot) p.x, p.y = kot.x + p.dx * (p.od or 1.1), kot.y + p.dy * (p.od or 1.1) table.insert(poc, p) return p end

-- pocisk skręca za swoim celem
local function zaCelem(p, dt)
	if p.cel.hp > 0 then p.rot += math.clamp((G.kat(p.cel.x - p.x, p.cel.y - p.y) - p.rot + 180) % 360 - 180, -620 * dt, 620 * dt) p.dx, p.dy = G.kier(p.rot) end
end

Cz.leci, Cz.zaCelem, Cz.pierscien = leci, zaCelem, pierscien

-- ---------- umiejętności pasywne ----------
-- znak na przeciwniku: krew = pazury (miecz), low = celownik (łuk), gw = gwiazda (różdżka)
local ZNAKI = { krew = { "krwznak", 6, "czer" }, low = { "lowznak", 6, "ziel" }, gw = { "gwznak", 6, "rzad3" } }
local lowny = nil -- celownik łowcy jest zawsze tylko na jednym
function Cz.znacz(w, co)
	if w.zn ~= co then w.znS = zeg G.dzwiek("wezel", .5, co == "krew" and .8 or co == "low" and 1.3 or 1.1, .1) end
	w.zn, w.znT = co, ZNAKI[co][2]
	if co == "low" then lowny = w end
end
function Cz.krytZ(w) return w.zn == "krew" and dzi("krwznak") or 0 end
function Cz.obrZ(w) return 1 + (w.zn == "low" and dzi("lowznak") or 0) / 100 end
local loty = {} -- znak przeskakujący na następnego
-- po każdym trafieniu kotka; suma = ile zadało. o.wt = trafienie z umiejętności pasywnej, żeby jedna nie nakręcała drugiej
function Cz.trafil(w, suma, kryt, o)
	if o and o.wt then return end
	local um, lk = o and o.um, o and o.lk
	if dzi("krwznak") then Cz.znacz(w, "krew") end
	if dzi("lowznak") and (w.zn == "low" or not (lowny and lowny.hp > 0 and lowny.zn == "low")) then Cz.znacz(w, "low") end
	local gz = dzi("gwznak")
	if gz then
		if not um then Cz.znacz(w, "gw")
		elseif w.zn == "gw" and g:NextNumber() * 100 < gz then
			-- znak wybucha i rani też sąsiadów
			w.zn = nil
			wybuch(w.x, w.y, "fiolet", w.k > 1 and 1.4 or 1) G.krag(w.x, w.y, 2.4, .35, cEL.fiolet, true) G.dzwiek("wybuch", .6, 1.4, .05)
			local x, y = w.x, w.y
			trafiaj(x, y, 2.4, function(v, dx, dy) G.zran(v, suma * .6, dx, dy, 5, nil, { um = true, wt = true, lk = true }) end)
		end
	end
	if not kryt or lk then return end
	local od = dzi("odpryski")
	if od then
		local bylo = { [w] = true }
		for i = 1, 3 do
			local n = naj(w.x, w.y, 7, bylo)
			if n then bylo[n] = true end
			local p = leci({ typ = "drz", rot = n and G.kat(n.x - w.x, n.y - w.y) or i * 120 + g:NextNumber(0, 60), v = 23, zyc = .34, r = .45, moc = 1, traf = function(p, v) G.zran(v, suma * od / 100, p.dx, p.dy, 3, nil, { um = true, wt = true, lk = true }) end })
			p.x, p.y, p.bylo[w] = w.x, w.y, true
		end
		G.dzwiek("wbita", .7, 1.5, .05)
	end
	local sz = dzi("szybkie")
	if sz and zeg - (kot.szT or -9) > .1 then
		kot.szT = zeg
		for id, t in kot.cd do kot.cd[id] = max(0, t - sz) end
		for i = 0, 5 do G.kostka(kot.x + cos(i) * .5, kot.y + sin(i) * .5, .2 + i * .2, i % 2 == 0 and PAL.zielj or PAL.papier, 2, .2) end
	end
end
-- pokonany z celownikiem oddaje go najbliższemu
function Cz.zginal(w)
	if w.zn ~= "low" or not dzi("lowznak") then return end
	w.zn = nil
	kot.mp = min(kot.mmp, kot.mp + 6) kot.pulsm = max(kot.pulsm, .6)
	local n = naj(w.x, w.y, 10, { [w] = true })
	if n then Cz.znacz(n, "low") table.insert(loty, { x = w.x, y = w.y, w = n, t = 0 }) end
end
-- gwiazdy krążące wokół kotka: każda ma czas od odlotu, po trzech sekundach wraca
local orbita = { 9, 9, 9 }
local function gdzieGw(i) local a = zeg * 2.6 + i * 2 * pi / 3 return kot.x + cos(a) * 1.55, kot.y + sin(a) * 1.55, .5 + .2 * sin(zeg * 3 + i * 2) end
-- tuż przed czarem: przepływ żywiołów i rzut krążącymi gwiazdami
function Cz.przed(id, mp)
	Cz.mn[id] = nil
	local prz = dzi("przeplyw")
	if prz then
		local el = Um.L[id].el or "zaden"
		if kot.ostEl and kot.ostEl ~= el then
			Cz.mn[id] = 1 + prz / 100
			kot.mp = min(kot.mmp, kot.mp + mp * .3) kot.pulsm = max(kot.pulsm, .7)
			G.krag(kot.x, kot.y, 1.7, .4, cEL[el] or cEL.fiolet, true) G.napis("FLOW", cEL[el] or cEL.fiolet)
			for i = 0, 9 do pyl(kot.x + cos(i * .63) * .8, kot.y + sin(i * .63) * .8, .3 + i * .15, cEL[el] and el or "fiolet", 2, .22) end
		end
		kot.ostEl = el
	end
	local gwi = dzi("orbity")
	if gwi then
		local bylo = {}
		for i = 1, 3 do
			local w = orbita[i] >= 3 and (naj(kot.x, kot.y, 11, bylo) or naj(kot.x, kot.y, 11))
			if w then
				bylo[w] = true orbita[i] = 0
				local x, y = gdzieGw(i)
				local p = leci({ typ = "gwiazda", mala = true, rot = G.kat(w.x - x, w.y - y), v = 15, zyc = 1.3, r = .6, moc = 1, cel = w, krok = zaCelem, traf = function(p, v)
					G.zran(v, g:NextNumber(Po.S.cmin, Po.S.cmax) * gwi / 100, p.dx, p.dy, 4, nil, { um = true, wt = true, lk = true })
					for _ = 1, 4 do pyl(p.x, p.y, 1, "swiatlo", 4) end
				end })
				p.x, p.y = x, y
				G.dzwiek("rzut", .6, 1.3 + i * .08, .02)
			end
		end
	end
end
-- po umiejętności mieczem: wstrząs wtórny i żywioł na ostrzu na cztery następne cięcia
local function poUmie(id)
	local u = Um.L[id]
	if not u or u.bron ~= "miecz" then return end
	local wt, na = dzi("wtorny"), dzi("naostrz")
	if wt then
		local a, b = Um.obrazenia(id)
		local cel = id == "niebo"
		-- ziemia pęka tam, gdzie poszedł cios: pod wielkim mieczem albo tuż przed kotkiem (przy wirowaniu wokół niego)
		local dx, dy = G.kier(kot.cel)
		local od = (id == "wir" or id == "duchy") and 0 or 1.7
		table.insert(pola, { typ = "wstrzas", x = cel and kot.px or kot.x + dx * od, y = cel and kot.py or kot.y + dy * od, ro = 3.2, t = 0, po = cel and .95 or .38, el = u.el, n = g:NextInteger(1, 9999), moc = (a + b) / 2 * (u.ile or u.sz or 1) * wt / 100 })
	end
	if na and u.el then kot.nab = { el = u.el, n = 4, p = na } G.krag(kot.x, kot.y, 1.3, .3, cEL[u.el], true) end
end

-- ---------- zwykłe strzały ----------
-- żywioł z broni barwi strzałę i jej smugę
-- moce z drzewka: dwie strzały, trzy gwiazdy, przebicie i rykoszet do następnego przeciwnika
-- kusza: bełt leci szybciej i dalej. Armatka: kula leci wolniej, a przy trafieniu wybucha i rani też tych obok (prefiks Explosion Damage)
-- kostury: każdy ma własny pocisk (Modele.czar). Prędkości są różne, ale zasięg ten sam, ok. 13 klocków; ton = wysokość dźwięku rzutu, py = okruchy, które za sobą gubi
local LOT = {
	belt = { v = 36, zyc = .62 }, kulad = { v = 21, zyc = .72, r = .7 },
	lisc = { v = 17, zyc = .76, ton = 1.1, py = { PAL.ziel, PAL.zielj } }, klejnot = { v = 23, zyc = .56, ton = 1.25, py = { PAL.ziel, PAL.papier } }, iskra = { v = 27, zyc = .48, ton = 1.45 },
	plomien = { v = 15.5, zyc = .84, r = .7, ton = .8 }, sniezka = { v = 18, zyc = .72, ton = 1.2 }, lapa = { v = 20, zyc = .65, py = { PAL.roz, PAL.krem } },
	-- unikaty: igły, oko, gwiazda i ryba-duch
	igla = { v = 31, zyc = .5, r = .4 }, oko = { v = 19, zyc = .7, r = .65, ton = .75, py = { PAL.unikj, PAL.papier } }, spadajaca = { v = 24, zyc = .55, ton = 1.5, py = { PAL.zloto, PAL.papier } }, rybka = { py = { PAL.oslonaj, PAL.papier } },
}
local GWP = { PAL.fioletj, PAL.zloto }
local function pocisk(typ, kat_, k)
	local luk = typ == "strz"
	local strz, el, trz, sp = zBroni()
	local l = LOT[strz] or {}
	local jez = luk and not G.obcy and Po.S.moc.jez -- kołczan THE PORCUPINE: strzała leci przez wszystkich i z każdym trafieniem rośnie
	leci({ typ = typ, el = el, od = trz == "dwie" and 1.9 or nil, rot = kot.cel + kat_, v = l.v or luk and 27 or 18, zyc = l.zyc or luk and .6 or .72, r = l.r or luk and .45 or .6, moc = jez and 99 or sp.przebicie and 2 or 1, traf = function(p, w)
		local s = Po.S
		if luk and G.pudlo(w) then return end
		local ile = g:NextNumber(luk and s.amin or s.cmin, luk and s.amax or s.cmax) * k * (p.odb and .7 or 1)
		if jez then p.nt = (p.nt or 0) + 1 ile *= 1 + .2 * min(5, p.nt - 1) end
		-- kostur z żywiołem: cały strzał jest tym żywiołem, z premią do niego
		if s.zywk then G.zran(w, ile * (1 + s.el[s.zywk] / 100), p.dx, p.dy, 7, s.zywk, { baza = ile, nak = 1 })
		else G.zran(w, ile, p.dx, p.dy, luk and 9 or 7) end
		if luk and strz == "kulad" then
			local x, y = w.x, w.y
			wybuch(x, y, el or "ogien", .8) G.krag(x, y, 2.4, .25, cEL[el or "ogien"]) G.dzwiek("wybuch", .75, 1.25, .05) G.wstrzas(2.5)
			trafiaj(x, y, 2.4, function(v, dx, dy) if v ~= w then G.zran(v, ile * s.wybt / 100, dx, dy, 7, nil, { um = true, wt = true, lk = true }) end end)
		end
		if sp.odbij and not p.odb then
			local n = naj(w.x, w.y, 7, { [w] = true })
			if n then
				local q = leci({ typ = typ, el = p.el, rot = G.kat(n.x - w.x, n.y - w.y), v = p.v, zyc = .5, r = p.r, moc = 1, odb = true, traf = p.traf })
				q.x, q.y, q.bylo[w] = w.x, w.y, true
				G.krag(w.x, w.y, .8, .18, R.PAP)
			end
		end
	end })
end
local function strzala()
	local strz, _, _, sp = zBroni()
	pocisk("strz", sp.dwie and -4 or 0, 1) if sp.dwie then pocisk("strz", 5, .6) end
	if strz == "igla" then pocisk("strz", -9, 1) pocisk("strz", 9, 1) end -- NEEDLE AND THREAD: trzy igły naraz
	if not G.obcy and Po.S.moc.puszka then
		-- BOTTOMLESS TIN: co piąty strzał pięć strzał więcej
		kot.pusz = (kot.pusz or 0) + 1
		if kot.pusz >= 5 then kot.pusz = 0 for i = -2, 2 do pocisk("strz", i * 13 + 2, .7) end G.dzwiek("strzal", 1, 1.3, 0) G.krag(kot.x, kot.y, 1.5, .25, cEL.swiatlo, true) end
	end
	if strz ~= "kulad" then G.dzwiek("strzal", 1, strz == "belt" and .8 or 1) return end
	-- wystrzał: huk, dym z lufy i odrzut
	local dx, dy = G.kier(kot.cel)
	G.dzwiek("wybuch", .8, 1.6, .06) G.wstrzas(2) K.pchnij(kot.st, "odr", 11) if not G.obcy then kot.vx -= dx * 5 kot.vy -= dy * 5 end
	for i = 1, 9 do G.kostka(kot.x + dx * (1.7 + i * .08), kot.y + dy * (1.7 + i * .08), .75 + g:NextNumber(-.2, .3), i % 3 == 0 and PAL.ogienj or i % 2 == 0 and PAL.szaryj or PAL.papier, 3, .34) end
end
local function gwiazda()
	local m = 1
	if not G.obcy then
		local U = Po.S.moc
		if U.slepie and (kot.slep or 0) > 0 then kot.slep -= 1 m = 2 G.krag(kot.x, kot.y, 1.1, .22, cEL.fiolet, true) end -- BLACK CAT'S EYE: trzy podwójne strzały po umiejętności
		if U.oko then
			-- THE THIRD EYE: co piąty strzał osiem kolejnych dookoła
			kot.okoN = (kot.okoN or 0) + 1
			if kot.okoN >= 5 then kot.okoN = 0 for i = 1, 8 do pocisk("gwiazda", i * 45 - 22, .7 * m) end G.krag(kot.x, kot.y, 2, .3, cEL.fiolet, true) G.dzwiek("wezel", .6, 1.2) end
		end
	end
	pocisk("gwiazda", 0, m)
	if not G.obcy and Po.S.spec.gwiazdy then pocisk("gwiazda", -15, .45 * m) pocisk("gwiazda", 15, .45 * m) end
	local l = LOT[zBroni() or ""] G.dzwiek("rzut", 1, l and l.ton or 1)
end

-- ---------- umiejętności: u.puszcza dzieje się w chwili wyrzutu, u.ruch steruje całym ruchem ----------
local C = {}
C._luk = { poza = "luk", t0 = .19, t = .44, ster = .45, puszcza = strzala }
C._dwie = { poza = "luk", t0 = .06, t = .44, ster = .5, puszcza = strzala } -- kusza i armatka są już załadowane: strzelają od razu, a ładują się po strzale
C._roz = { poza = "czar", t0 = .1, t = .38, ster = .5, puszcza = gwiazda }
C.wachlarz = { poza = "luk", t0 = .17, t = .36, ster = .3, puszcza = function(id)
	for i = -2, 2 do leci({ typ = "strz", rot = kot.cel + i * 12, v = 25, zyc = .52, r = .45, moc = 1, traf = function(p, w) ran(w, id, p.dx, p.dy, 8) end }) end
	G.dzwiek("strzal", 1.2, .9)
end }
C.lodowa = { poza = "luk", t0 = .19, t = .4, ster = .3, puszcza = function(id)
	leci({ typ = "strz", el = "zimno", rot = kot.cel, v = 25, zyc = .6, r = .5, moc = 1, koniec = function(p)
		trafiaj(p.x, p.y, 2.3, function(w, dx, dy) ran(w, id, dx, dy, 6) end)
		pierscien(p.x, p.y, 2.2) wybuch(p.x, p.y, "zimno", .7) G.dzwiek("lod") G.wstrzas(2)
	end })
	G.dzwiek("strzal", 1, 1.1)
end }
C.gromstrz = { poza = "luk", t0 = .19, t = .4, ster = .3, puszcza = function(id)
	leci({ typ = "strz", el = "blysk", rot = kot.cel, v = 31, zyc = .56, r = .6, moc = 99, traf = function(p, w)
		ran(w, id, p.dx, p.dy, 6)
		local n = naj(w.x, w.y, 5.5, p.bylo)
		if n then grom(w.x, w.y, wys(w), n.x, n.y, wys(n)) ran(n, id, 0, 0, 0, .5) G.dzwiek("grom", .7, 1.2, .05) end
	end })
	G.dzwiek("strzal", 1, 1.15) G.dzwiek("grom", .6, 1.3)
end }
C.deszcz = { poza = "luk", gora = true, t0 = .2, t = .42, ster = .2, puszcza = function(id)
	table.insert(pola, { typ = "deszcz", id = id, x = kot.px, y = kot.py, ro = 2.9, t = 0, dl = 1.75, nas = .4, n = 0 })
	G.dzwiek("strzal", 1.2, .8) G.dzwiek("ogien", .7)
end }
C.kula = { poza = "czar", t0 = .11, t = .36, ster = .3, puszcza = function(id)
	leci({ typ = "kula", el = "ogien", rot = kot.cel, v = 16, zyc = .85, r = .7, moc = 1, koniec = function(p)
		trafiaj(p.x, p.y, 2.2, function(w, dx, dy) ran(w, id, dx, dy, 9) end)
		wybuch(p.x, p.y, "ogien", 1.15) G.krag(p.x, p.y, 2.2, .3, cEL.ogien) G.dzwiek("wybuch") G.wstrzas(3)
	end })
	G.dzwiek("ogien")
end }
C.nova = { poza = "czar", duzy = true, t0 = .16, t = .46, ster = .1, puszcza = function(id)
	trafiaj(kot.x, kot.y, 4.1, function(w, dx, dy) ran(w, id, dx, dy, 10) end)
	pierscien(kot.x, kot.y, 4) G.dzwiek("lod", 1.2, .85) G.wstrzas(3.5)
end }
C.lancuch = { poza = "czar", t0 = .1, t = .36, ster = .3, puszcza = function(id)
	local bylo, x, y, z = {}, kot.x + sin(math.rad(kot.cel)) * .9, kot.y - cos(math.rad(kot.cel)) * .9, 1.6
	local w = naj(kot.x, kot.y, 10, nil, kot.cel, 40) or naj(kot.x, kot.y, 6)
	G.dzwiek("grom")
	if not w then grom(x, y, z, x + sin(math.rad(kot.cel)) * 5, y - cos(math.rad(kot.cel)) * 5, .4) return end
	for i = 1, 5 do
		grom(x, y, z, w.x, w.y, wys(w), 7 - (i > 2 and 2 or 0))
		for _ = 1, 4 do pyl(w.x, w.y, wys(w), "blysk", 4) end
		ran(w, id, 0, 0, 0, .88 ^ (i - 1)) bylo[w] = true
		x, y, z = w.x, w.y, wys(w)
		w = naj(x, y, 6, bylo)
		if not w then break end
	end
	G.wstrzas(2)
end }
C.meteor = { poza = "czar", duzy = true, t0 = .16, t = .44, ster = .1, puszcza = function(id)
	table.insert(pola, { typ = "meteor", id = id, x = kot.px, y = kot.py, ro = 3.1, t = 0, dl = .8 }) G.dzwiek("ogien", 1.1, .75)
end }
C.fala = { poza = "cios", t0 = .1, t = .32, ster = .3, puszcza = function(id)
	leci({ typ = "fala", el = "ogien", rot = kot.cel, v = 19, zyc = .62, r = 1.5, moc = 99, od = 1.6, traf = function(p, w) ran(w, id, p.dx, p.dy, 11) end })
	G.dzwiek("ogien")
end }
C.wir = { ruch = function(id, dt)
	local S = Po.S
	kot.wirA += dt * 1080 * S.tempo
	if kot.t >= kot.nas then
		kot.nas += .17 / S.tempo G.dzwiek("ciecie" .. g:NextInteger(1, 2), .8, 1, .05)
		trafiaj(kot.x, kot.y, 2.7 + S.zas, function(w, dx, dy) ran(w, id, dx, dy, 4) end)
	end
	if floor(kot.t * 60) % 4 == 0 then G.kostka(kot.x, kot.y, .1, PAL.piasek, 5, .26) end
	if kot.t > 1.05 then return nil end
	return .9, 12
end }
C.szarza = { ruch = function(id)
	local dx, dy = G.kier(kot.cel)
	local v = 36 - 40 * kot.t
	kot.vx, kot.vy = dx * v, dy * v kot.niet = max(kot.niet, .25)
	if floor(kot.t * 60) % 2 == 0 then pyl(kot.x, kot.y, g:NextNumber(.2, 1.8), "blysk", 1.5, .24) end
	trafiaj(kot.x, kot.y, 1.5, function(w)
		if kot.bylo[w] then return end
		kot.bylo[w] = true zNieba(w.x, w.y) ran(w, id, dx, dy, 6) G.dzwiek("grom", .9, 1, .04) G.wstrzas(3)
	end)
	if kot.t > .27 then kot.vx *= .25 kot.vy *= .25 zNieba(kot.x + dx, kot.y + dy) K.pchnij(kot.st, "poch", -260) return nil end
	return 0, 13
end }
C.skok = { ruch = function(id)
	local e = kot.t / kot.dl
	kot.vx, kot.vy = 0, 0
	if e < 1 then
		kot.x, kot.y, kot.zz = kot.x0 + (kot.px - kot.x0) * e, kot.y0 + (kot.py - kot.y0) * e, sin(e * pi) * 2.7
		kot.niet = max(kot.niet, .2)
	elseif not kot.lad then
		kot.lad, kot.zz = true, 0
		kot.x, kot.y = G.wolne(kot.px, kot.py)
		trafiaj(kot.x, kot.y, 3.2, function(w, dx, dy) ran(w, id, dx, dy, 12) end)
		pierscien(kot.x, kot.y, 3.2) G.dzwiek("lod", 1.2, .9) G.dzwiek("uderzenie", .8) G.wstrzas(5)
		K.pchnij(kot.st, "sq", -9)
	end
	if kot.t > kot.dl + .2 then return nil end
	return 0, 13
end }

C.duchy = { poza = "czar", duzy = true, t0 = .12, t = .36, ster = .5, puszcza = function(id)
	filtr(pola, function(p) return p.typ ~= "duchy" end)
	table.insert(pola, { typ = "duchy", id = id, x = kot.x, y = kot.y, t = 0, dl = 8, a = math.rad(kot.cel), nie = {} })
	G.krag(kot.x, kot.y, 2.4, .4, O.c(PAL.oslonaj), true) G.dzwiek("bron", .8, 1.2) G.dzwiek("wezel", .7, .8)
end }
C.niebo = { poza = "czar", duzy = true, t0 = .16, t = .5, ster = .1, puszcza = function(id)
	table.insert(pola, { typ = "niebo", id = id, x = kot.px, y = kot.py, ro = 4.2, t = 0, dl = 3.75, n = 0 }) G.dzwiek("poziom", .35, 1.3) G.dzwiek("zryw", 1, .6)
end }
-- trzy cięcia jedno po drugim, z każdego leci fala innego żywiołu
C.trojca = { ruch = function(id)
	local n, x = kot.trN, kot.t - kot.trT
	local q = K.CIOSY[n]
	if not kot.trP and x > q.traf then
		kot.trP = true
		local dx, dy = G.kier(kot.cel)
		local el = Um.TRZY[n]
		kot.vx += dx * 8 kot.vy += dy * 8
		leci({ typ = "fala", el = el, rot = kot.cel, v = 20, zyc = .62, r = 1.6, moc = 99, od = 1.6, traf = function(p, w) ran(w, id, p.dx, p.dy, 9, nil, el) end })
		G.dzwiek(el == "ogien" and "ogien" or el == "zimno" and "lod" or "grom", 1, 1.05) G.wstrzas(1.5 + n)
	end
	if x > q.t * .9 then
		if n > 2 then return nil end
		kot.trN, kot.trT, kot.trP, kot.cel = n + 1, kot.t, false, G.cel()
		G.dzwiek("ciecie" .. n + 1)
	end
	return .3, 12
end }
C.traba = { poza = "luk", t0 = .19, t = .4, ster = .3, puszcza = function(id)
	local dx, dy = G.kier(kot.cel)
	table.insert(pola, { typ = "traba", id = id, x = kot.x + dx * 1.6, y = kot.y + dy * 1.6, dx = dx, dy = dy, v = 7, t = 0, dl = 4, nas = .15 })
	G.dzwiek("strzal") G.dzwiek("zryw", 1.2, .7)
end }
C.feniks = { poza = "luk", gora = false, t0 = .22, t = .46, ster = .2, puszcza = function(id)
	local dx, dy = G.kier(kot.cel)
	table.insert(pola, { typ = "feniks", id = id, x = kot.x + dx * 1.2, y = kot.y + dy * 1.2, rot = kot.cel, t = 0, zar = .05, bylo = {} })
	G.dzwiek("strzal", 1, .8) G.dzwiek("ogien", 1.3, .8) G.dzwiek("wybuch", .5, 1.3) G.wstrzas(2)
end }
C.burza = { poza = "luk", gora = true, t0 = .2, t = .42, ster = .2, puszcza = function(id)
	table.insert(pola, { typ = "burza", id = id, x = kot.px, y = kot.py, t = 0, dl = 6.2, nas = .45 })
	G.dzwiek("strzal", 1.2, .8) G.dzwiek("grom", .8, .6)
end }
-- wolna kula, która co chwilę wyrzuca sopel w następną stronę
C.orb = { poza = "czar", t0 = .12, t = .38, ster = .3, puszcza = function(id)
	local function sopel(p, a) local q = leci({ typ = "sopel", el = "zimno", rot = a, v = 15, zyc = .42, r = .45, moc = 1, traf = function(q, w) ran(w, id, q.dx, q.dy, 2, nil, nil, true) end }) q.x, q.y = p.x, p.y end
	leci({ typ = "orb", el = "zimno", rot = kot.cel, v = 5.5, zyc = 2.2, r = .9, moc = 99, nas = 0, a = kot.cel, traf = function(p, w) ran(w, id, p.dx, p.dy, 3, 1.5) end, krok = function(p, dt)
		p.nas -= dt
		while p.nas <= 0 do p.nas += .085 p.a += 47 sopel(p, p.a) end
		G.dzwiek("lod", .22, 1.7, .22)
	end, koniec = function(p)
		for i = 0, 11 do sopel(p, i * 30) end
		trafiaj(p.x, p.y, 2.4, function(w, dx, dy) ran(w, id, dx, dy, 6, 2) end)
		pierscien(p.x, p.y, 2) wybuch(p.x, p.y, "zimno", .9) G.dzwiek("rozbicie", .8) G.wstrzas(3)
	end })
	G.dzwiek("lod", 1, .8) G.dzwiek("rzut", 1, .7)
end }
C.dziura = { poza = "czar", duzy = true, t0 = .16, t = .46, ster = .1, puszcza = function(id)
	table.insert(pola, { typ = "dziura", id = id, x = kot.px, y = kot.py, t = 0, dl = 3, nas = .2 }) G.dzwiek("chaos", .7, .8) G.dzwiek("zryw", .8, .5)
end }
-- promień trzech żywiołów: świeci półtorej sekundy i obraca się za myszą, kotek może przy tym powoli iść
C.promien = { ruch = function(id)
	kot.cel = G.cel()
	local dx, dy = G.kier(kot.rotp)
	local d = 1.2
	while d < 11 and not G.wysokie(kot.x + dx * (d + .4), kot.y + dy * (d + .4)) do d += .4 end
	kot.prD = kot.t < .15 and max(1.2, d * kot.t / .15) or d
	if kot.t >= kot.nas and kot.t < 1.5 then
		kot.nas += .165 kot.prN = kot.prN % 3 + 1
		local el = Um.TRZY[kot.prN]
		for _, w in G.wrogowie do
			local wx, wy = w.x - kot.x, w.y - kot.y
			local r = wx * dx + wy * dy
			if w.hp > 0 and r > -.2 and r < kot.prD + w.r and abs(wx * dy - wy * dx) < w.r + .8 then
				ran(w, id, dx, dy, 3, nil, el, true)
				for _ = 1, 3 do pyl(w.x - dx * w.r, w.y - dy * w.r, wys(w), el, 5) end
			end
		end
		for _ = 1, 3 do pyl(kot.x + dx * kot.prD, kot.y + dy * kot.prD, 1, el, 5) end
		G.dzwiek("grom", .45, 1.15 + kot.prN * .1, .05) G.wstrzas(1.3)
	end
	if kot.t > 1.55 then return nil end
	return .35, 12
end }

-- początek: kie = kierunek, px, py = wskazany punkt
function Cz.rzuc(id, kie, px, py)
	if G.rzucil then G.rzucil(id, kie, px, py) end
	kot.anim, kot.sid, kot.t, kot.puscil, kot.zz, kot.lad = "skill", id, 0, false, 0, false
	kot.cel, kot.rot = kie, kot.rotp
	local d = math.sqrt((px - kot.x) ^ 2 + (py - kot.y) ^ 2)
	local z = id == "skok" and 8 or 10.5
	if d > z then px, py = kot.x + (px - kot.x) / d * z, kot.y + (py - kot.y) / d * z d = z end
	kot.px, kot.py = px, py
	if id == "wir" then kot.wirA, kot.nas = kie, .05
	elseif id == "szarza" then kot.bylo, kot.slad = {}, {} G.dzwiek("zryw") G.dzwiek("grom", .5, 1.3)
	elseif id == "skok" then kot.px, kot.py = G.wolne(px, py) kot.x0, kot.y0, kot.dl = kot.x, kot.y, .34 + d * .02 G.dzwiek("zryw", 1, .85)
	elseif id == "trojca" then kot.trN, kot.trT, kot.trP = 1, 0, false G.dzwiek("ciecie1")
	elseif id == "promien" then kot.nas, kot.prN, kot.prD = .1, 0, 0 G.dzwiek("grom", .8, .7) G.dzwiek("poziom", .3, 1.5)
	elseif id == "fala" then G.dzwiek("ciecie1") end
end
-- jeden krok ruchu; zwraca sterowność i tarcie, a nil kończy umiejętność
function Cz.ruch(dt)
	local id = kot.sid
	local u = C[id]
	if u.ruch then
		local a, b = u.ruch(id, dt)
		if not a then poUmie(id) end
		return a, b
	end
	if not kot.puscil and id:sub(1, 1) == "_" then kot.cel = G.cel() end
	if not kot.puscil and kot.t >= u.t0 then
		kot.puscil = true
		local dx, dy = G.kier(kot.cel)
		if u.poza ~= "cios" then kot.vx -= dx * 4 kot.vy -= dy * 4 else kot.vx += dx * 9 kot.vy += dy * 9 end
		u.puszcza(id) poUmie(id)
	end
	if kot.t > u.t then return nil end
	return u.ster, 12
end
-- poza dla kotka, dopisywana do danych ruchu
function Cz.poza(i)
	local id = kot.sid
	local u = C[id]
	if id == "wir" then i.wir = kot.wirA - kot.rotp
	elseif id == "szarza" then i.zryw = true i.v = 1
	elseif id == "skok" then i.skok = kot.t / kot.dl
	elseif id == "trojca" then i.cios, i.tc = kot.trN, kot.t - kot.trT
	elseif id == "promien" then i.czar = .2
	elseif u.poza == "luk" then i.luk = kot.puscil and 0 or min(1, kot.t / (u.t0 * .8)) i.gora = u.gora
	elseif u.poza == "czar" then i.czar = kot.t i.czarG = u.duzy
	elseif u.poza == "cios" then i.cios = 1 end
	return i
end
-- wstęgi za ostrzem
function Cz.wstega(zas, el)
	if kot.sid == "wir" then return R.luk(kot.wirA - 300, kot.wirA, .85, 0, zas, el)
	elseif kot.sid == "fala" and kot.st.p.ostrze then
		local q, x = K.CIOSY[1], kot.t
		if x > q.z and x < q.s + .13 then return R.luk(kot.rotp + q.a0, kot.rotp + kot.st.p.ostrze, .82, max(0, (x - q.s) / .13), zas, "ogien") end
	elseif kot.sid == "trojca" and kot.st.p.ostrze then
		local q, x = K.CIOSY[kot.trN], kot.t - kot.trT
		if x > q.z and x < q.s + .13 then return R.luk(kot.rotp + q.a0, kot.rotp + kot.st.p.ostrze, .82 + (kot.trN == 3 and kot.st.p.z or 0), max(0, (x - q.s) / .13), zas * 1.12, Um.TRZY[kot.trN]) end
	end
	return nil
end

-- ---------- świat ----------
-- czary działające w jednym miejscu albo wędrujące po planszy: POL[typ](p, dt) zwraca, czy trwają dalej
local POL = {}
local cOSJ = O.c(PAL.oslonaj)
function POL.deszcz(p, dt)
	if p.t < p.dl - .3 then
		p.n += dt * 26
		while p.n > 1 do p.n -= 1 local a, q = g:NextNumber(0, 2 * pi), math.sqrt(g:NextNumber()) * p.ro table.insert(spada, { x = p.x + cos(a) * q, y = p.y + sin(a) * q, z = 9 }) end
	end
	if p.t >= p.nas then p.nas += .25 trafiaj(p.x, p.y, p.ro, function(w) ran(w, p.id, 0, 0, 0, nil, nil, true) end) G.dzwiek("wbita", .5, 1, .1) end
	return p.t < p.dl
end
function POL.meteor(p)
	if p.t < p.dl then
		local e = 1 - p.t / p.dl
		for _ = 1, 2 do pyl(p.x - e * 5, p.y + e * 5, e * 13 + 1, "ogien", 1.5, .4) end
		return true
	end
	trafiaj(p.x, p.y, p.ro, function(w, dx, dy) ran(w, p.id, dx, dy, 16) end)
	wybuch(p.x, p.y, "ogien", 1.7) G.krag(p.x, p.y, p.ro, .4, cEL.ogien) G.wstrzas(8) G.dzwiek("wybuch", 1.3, .75) G.dzwiek("wielkie", .8)
	for _ = 1, 22 do G.kostka(p.x + g:NextNumber(-1, 1) * 2, p.y + g:NextNumber(-1, 1) * 2, .4, ({ PAL.ogien, PAL.ogienj, PAL.latarnia, PAL.piasek })[g:NextInteger(1, 4)], 8) end
	return false
end
-- cztery ostrza krążą razem z kotkiem; każde rani tego samego przeciwnika najwyżej co chwilę
local function ostrze(p, i)
	local a = p.a + i * pi / 2
	local ro = 2.35 * min(1, p.t / .3, max(.15, (p.dl - p.t) / .3))
	return p.x + cos(a) * ro, p.y + sin(a) * ro, a
end
function POL.duchy(p, dt)
	if kot.hp <= 0 or Um.bron() ~= "miecz" then return false end
	local tempo = Po.S.tempo
	p.x, p.y = kot.x, kot.y
	p.a += dt * 4.8 * math.clamp(tempo, .8, 1.6)
	for i = 0, 3 do
		local x, y = ostrze(p, i)
		trafiaj(x, y, .8, function(w)
			if p.t < (p.nie[w] or 0) then return end
			p.nie[w] = p.t + .42 / tempo
			local dx, dy = w.x - kot.x, w.y - kot.y
			local d = max(.1, math.sqrt(dx * dx + dy * dy))
			ran(w, p.id, dx / d, dy / d, 3, nil, nil, true) G.dzwiek("ciecie" .. g:NextInteger(1, 2), .45, 1.35, .06)
		end)
	end
	if p.t > p.dl - .1 and not p.kon then p.kon = true for i = 0, 3 do local x, y = ostrze(p, i) for _ = 1, 3 do G.kostka(x, y, 1, PAL.oslonaj, 3, .22) end end end
	return p.t < p.dl
end
-- wielki miecz: zapowiedź na ziemi, uderzenie i trzy fale światła
local NIEBO = .55
function POL.niebo(p)
	if p.t < NIEBO then return true end
	if not p.bum then
		p.bum, p.nas = true, NIEBO + .9
		trafiaj(p.x, p.y, p.ro, function(w, dx, dy) ran(w, p.id, dx, dy, 15) end)
		G.krag(p.x, p.y, p.ro, .5, cEL.swiatlo, true) G.krag(p.x, p.y, p.ro * .6, .4, R.PAP, true)
		G.wstrzas(9) G.dzwiek("wielkie", 1.2) G.dzwiek("blokd", 1.3, .55) G.dzwiek("kryt", 1, .7)
		for _ = 1, 26 do G.kostka(p.x + g:NextNumber(-1.4, 1.4), p.y + g:NextNumber(-1.4, 1.4), .3, ({ PAL.skala, PAL.skalaj, PAL.zloto, PAL.papier })[g:NextInteger(1, 4)], 8) end
	elseif p.n < 3 and p.t >= p.nas then
		p.n += 1 p.nas += .9
		trafiaj(p.x, p.y, p.ro, function(w, dx, dy) ran(w, p.id, dx, dy, 4, .2, nil, true) end)
		G.krag(p.x, p.y, p.ro, .55, cEL.swiatlo, true) G.dzwiek("wezel", 1, .75) G.wstrzas(1.5)
		for i = 0, 11 do pyl(p.x + cos(i * .52) * 1.2, p.y + sin(i * .52) * 1.2, .4, "swiatlo", 5, .26) end
	end
	if p.t >= p.dl then for i = 0, 15 do pyl(p.x + g:NextNumber(-.5, .5), p.y + g:NextNumber(-.5, .5), i * .4, "swiatlo", 2.5, .26) end return false end
	return true
end
function POL.traba(p, dt)
	p.v = max(2, p.v - 6 * dt)
	local x, y = p.x + p.dx * p.v * dt, p.y + p.dy * p.v * dt
	if not G.wysokie(x, y) then p.x, p.y = x, y end
	trafiaj(p.x, p.y, 4.4, function(w, dx, dy, d)
		if d > .5 then ciagnij(w, dx, dy, 34, dt) end
		if d < 1.6 and w.typ == "krolik" and not w.lod then w.rot = (w.rot + 600 * dt) % 360 end
	end)
	if p.t >= p.nas then p.nas += .35 / Po.S.tempo trafiaj(p.x, p.y, 1.6, function(w) ran(w, p.id, 0, 0, 0, nil, nil, true) end) G.dzwiek("zryw", .3, .8, .25) end
	if g:NextNumber() < dt * 30 then local a = g:NextNumber(0, 2 * pi) pyl(p.x + cos(a) * 1.5, p.y + sin(a) * 1.5, g:NextNumber(.1, 2), "wiatr", 3, .24) end
	if p.t >= p.dl then for i = 0, 11 do pyl(p.x, p.y, i * .35, "wiatr", 5, .3) end return false end
	return true
end
-- feniks: leci przed siebie, zawraca łukiem i wraca do kotka; w obie strony rani osobno i zostawia ogień na ziemi
function POL.feniks(p, dt)
	if p.t > .6 then
		if not p.wraca then p.wraca, p.bylo = true, {} G.dzwiek("ogien", 1, .9) end
		local dx, dy = kot.x - p.x, kot.y - p.y
		if dx * dx + dy * dy < 2 or p.t > 3.2 or kot.hp <= 0 then
			for i = 0, 15 do pyl(p.x, p.y, .5 + i * .1, "ogien", 5) end
			G.krag(p.x, p.y, 1.5, .3, cEL.ogien, true)
			return false
		end
		local w = 520 + 1100 * (p.t - .6)
		p.rot += math.clamp((G.kat(dx, dy) - p.rot + 180) % 360 - 180, -w * dt, w * dt)
	end
	local dx, dy = G.kier(p.rot)
	p.x += dx * 17 * dt p.y += dy * 17 * dt
	trafiaj(p.x, p.y, 1.6, function(w)
		if p.bylo[w] then return end
		p.bylo[w] = true
		ran(w, p.id, dx, dy, 9) wybuch(w.x, w.y, "ogien", .7) G.dzwiek("wybuch", .6, 1.3, .05)
	end)
	for _ = 1, 2 do pyl(p.x - dx * g:NextNumber(0, 1.6) + g:NextNumber(-1, 1), p.y - dy * g:NextNumber(0, 1.6) + g:NextNumber(-1, 1), g:NextNumber(.8, 1.8), "ogien", 1.5, .28) end
	p.zar -= dt
	if p.zar <= 0 then
		p.zar = .085
		if not G.zajete(p.x, p.y) then table.insert(pola, { typ = "zar", id = p.id, x = p.x, y = p.y, t = 0, dl = g:NextNumber(1.9, 2.6), f = g:NextInteger(0, 7), k = ({ .7, .9, 1.1 })[g:NextInteger(1, 3)] }) end
	end
	return true
end
function POL.slad(p) return p.t < p.dl end
function POL.gwspada(p)
	if p.t < p.dl then return true end
	p.f()
	return false
end
function POL.zar(p)
	trafiaj(p.x, p.y, .8, function(w) if (w.zarT or 0) < zeg then w.zarT = zeg + .45 ran(w, p.id, 0, 0, 0, .12, nil, true) end end)
	return p.t < p.dl
end
function POL.burza(p, dt)
	-- chmura sunie nad najbliższego przeciwnika i razi losowego spośród tych pod sobą
	local w = naj(p.x, p.y, 14)
	if w then
		local dx, dy = w.x - p.x, w.y - p.y
		local d = math.sqrt(dx * dx + dy * dy)
		if d > .6 then local v = min(5.5, d * 2.5) * dt p.x += dx / d * v p.y += dy / d * v end
	end
	if p.t >= p.nas and p.t < p.dl - .3 then
		p.nas += .26
		local l = {}
		trafiaj(p.x, p.y, 4.4, function(v) l[#l + 1] = v end)
		local c = l[g:NextInteger(1, max(1, #l))]
		local a, r = g:NextNumber(0, 2 * pi), g:NextNumber(.5, 3)
		local x, y = c and c.x or p.x + cos(a) * r, c and c.y or p.y + sin(a) * r
		grom(p.x + g:NextNumber(-1.3, 1.3), p.y + g:NextNumber(-.6, .6), 8.1, x, y, .3, 6)
		for _ = 1, 5 do pyl(x, y, .4, "blysk", 5) end
		if c then ran(c, p.id, 0, 0, 0, nil, nil, true) end
		G.dzwiek("grom", c and .7 or .4, g:NextNumber(.95, 1.25), .05) G.wstrzas(c and 1.8 or .8)
	end
	if p.t >= p.dl then for i = 0, 13 do G.kostka(p.x + cos(i) * 2, p.y + sin(i) * 1.4, 8.4, i % 2 == 0 and PAL.szaryj or PAL.stalj, 3, .4) end return false end
	return true
end
function POL.dziura(p, dt)
	if p.t < p.dl then
		trafiaj(p.x, p.y, 6.2, function(w, dx, dy, d) if d > .35 then ciagnij(w, dx, dy, 46, dt) end end)
		if p.t >= p.nas then p.nas += .25 trafiaj(p.x, p.y, 3.9, function(w) ran(w, p.id, 0, 0, 0, nil, nil, true) end) G.dzwiek("chaos", .16, 1.4, .2) G.wstrzas(1) end
		return true
	end
	trafiaj(p.x, p.y, 4.8, function(w, dx, dy) ran(w, p.id, dx, dy, 18, 5) end)
	wybuch(p.x, p.y, "fiolet", 1.9) G.krag(p.x, p.y, 4.8, .5, cEL.fiolet, true) G.krag(p.x, p.y, 3, .35, R.PAP, true)
	G.wstrzas(9) G.dzwiek("wybuch", 1.3, .7) G.dzwiek("chaos", 1, .9)
	for _ = 1, 24 do pyl(p.x + g:NextNumber(-1, 1), p.y + g:NextNumber(-1, 1), .5, "fiolet", 9, .4) end
	return false
end
-- wstrząs wtórny: ziemia pęka chwilę po umiejętności
function POL.wstrzas(p)
	if p.t < p.po then return true end
	if not p.bum then
		p.bum = true
		trafiaj(p.x, p.y, p.ro, function(w, dx, dy) G.zran(w, p.moc * g:NextNumber(.9, 1.1), dx, dy, 7, p.el == "trzy" and Um.TRZY[g:NextInteger(1, 3)] or p.el, { um = true, wt = true, nak = 1 }) end)
		G.krag(p.x, p.y, p.ro, .4, p.el and cEL[p.el] or cEL.swiatlo, true) G.wstrzas(4) G.dzwiek("uderzenie", .8, .85) G.dzwiek("rozpad", .4, .8)
		for i = 0, 15 do local a = i * pi / 8 G.kostka(p.x + cos(a) * p.ro * (.4 + i % 3 * .25), p.y + sin(a) * p.ro * (.4 + i % 3 * .25), .1, ({ PAL.skala, PAL.piasek, PAL.skalaj })[i % 3 + 1], 3) end
	end
	return p.t < p.po + 1
end

-- przejście do innego miejsca: wszystko, co leciało i leżało, znika
function Cz.czysc() for _, l in { poc, pola, gromy, kolce, wyb, spada, loty } do table.clear(l) end lowny = nil end
function Cz.krok(dt)
	zeg += dt
	for i = 1, 3 do if orbita[i] < 3 then orbita[i] += dt if orbita[i] >= 3 and dzi("orbity") then local x, y, z = gdzieGw(i) for _ = 1, 4 do pyl(x, y, z + .6, "swiatlo", 2, .18) end end end end
	filtr(loty, function(q) q.t += dt return q.t < .28 end)
	filtr(poc, function(p)
		p.t += dt
		if p.krok then p.krok(p, dt) end
		local n = p.v * dt > .5 and 2 or 1
		for _ = 1, n do
			p.x += p.dx * p.v * dt / n p.y += p.dy * p.v * dt / n
			for _, w in G.wrogowie do
				if w.hp > 0 and not p.bylo[w] and (w.x - p.x) ^ 2 + (w.y - p.y) ^ 2 < (w.r + p.r) ^ 2 then
					p.bylo[w] = true p.moc -= 1
					if p.traf then p.traf(p, w) end
					if p.moc <= 0 then if p.koniec then p.koniec(p) end return false end
				end
			end
			if G.wysokie(p.x, p.y) then
				if p.koniec then p.koniec(p) else for _ = 1, 4 do G.kostka(p.x, p.y, 1.1, p.el and CZA[p.el][1] or PAL.skoraj, 4, .24) end if p.typ == "strz" then G.dzwiek("wbita", .7, 1, .05) end end
				return false
			end
		end
		if p.typ == "sopel" then if floor(p.t * 30) % 3 == 0 then pyl(p.x, p.y, 1, "zimno", .8, .16) end
		elseif p.el then pyl(p.x - p.dx * .6, p.y - p.dy * .6, 1.1, p.el, 1.4, p.typ == "kula" and .36 or .24)
		elseif p.typ == "gwiazda" and floor(p.t * 30) % 2 == 0 then local l = LOT[p.co or ""] G.kostka(p.x, p.y, 1.2, (l and l.py or GWP)[g:NextInteger(1, 2)], 1, .26) end
		if p.t > p.zyc then if p.koniec then p.koniec(p) end return false end
		return true
	end)
	filtr(pola, function(p) p.t += dt return POL[p.typ](p, dt) end)
	filtr(spada, function(s) s.z -= 34 * dt if s.z <= 0 then for _ = 1, 2 do pyl(s.x, s.y, .1, "ogien", 2.5, .26) end return false end return true end)
	filtr(gromy, function(q) q.t += dt return q.t < .2 end)
	filtr(kolce, function(q) q.t += dt return q.t < .75 end)
	filtr(wyb, function(q) q.t += dt return q.t < .34 end)
end
-- pęknięcia w ziemi po wstrząsie; zan = ile już zniknęło 0..1
local function pekniecia(X, Y, ro, n, zan)
	local los = Random.new(n)
	for i = 0, 7 do
		local a, x, y = i * pi / 4 + los:NextNumber(-.3, .3), X, Y
		for q = 1, 4 do
			a += los:NextNumber(-.4, .4)
			local r = ro * .25 * los:NextNumber(.8, 1.15)
			local x1, y1 = x + cos(a) * r * 21.21, y + sin(a) * r * 12.73
			local w = floor((5 - q) * (1 - zan) + .5)
			if w > 0 then O.rysa(x, y + 1, x1, y1 + 1, w, R.PAP) O.rysa(x, y, x1, y1, w, R.INK) end
			x, y = x1, y1
		end
	end
end
local WIR = 4 -- promień wiru czarnej dziury
function Cz.podloga(ekran, duszek)
	for _, p in pola do
		local X, Y = ekran(p.x, p.y)
		local typ = p.typ
		if typ == "deszcz" or typ == "meteor" then O.krag(X, Y, p.ro, typ == "meteor" and p.t / p.dl or .999, cEL.ogien)
		elseif typ == "niebo" then if p.t < NIEBO then O.krag(X, Y, p.ro, p.t / NIEBO, cEL.swiatlo) else O.krag(X, Y, p.ro, 0, cEL.swiatlo) end
		elseif typ == "wstrzas" then if p.bum then pekniecia(X, Y, p.ro, p.n, max(0, (p.t - p.po - .35) / .65)) end
		elseif typ == "burza" then O.krag(X, Y, 4.4, 0, cEL.blysk)
		elseif typ == "dziura" then
			local e = min(1, p.t / .3)
			if e < 1 then O.krag(X, Y, WIR * e, .999, cEL.fiolet)
			else local f = floor(p.t * 14) % 8 O.duszek(duszek("wi" .. f, M.wirek, f, WIR), X, Y, 0) end
		end
	end
end
-- mały celownik, pazury albo gwiazda: ile sekund ma znak na przeciwniku
function Cz.znakOd(w) return zeg - (w.znS or -9) end
function Cz.duszki(dodaj, duszek, szes)
	for _, p in poc do
		local r, f = szes(p.rot), floor(p.t * 24)
		if p.typ == "strz" then dodaj(duszek(`st{r}{p.el}{p.co}`, M.strzala, r * 22.5, p.el, nil, p.co), p, 0)
		elseif p.typ == "gwiazda" and M.CZAR[p.co] then
			-- pocisk kostura: jedne kręcą się w miejscu, inne patrzą w stronę lotu
			local q = M.CZAR[p.co]
			local k = floor(p.t * q.s) % q.f
			local kie = q.kier and r or 0
			dodaj(duszek(`cz{p.co}{kie}{k}{p.el}`, M.czar, p.co, k, kie * 22.5, p.el), p, 0)
		elseif p.typ == "gwiazda" then if p.mala then dodaj(duszek("gm" .. f % 8, R.gwiazda, f % 8, .72), p, 0) else dodaj(duszek("gw" .. f % 8, R.gwiazda, f % 8), p, 0) end
		elseif p.typ == "drz" then dodaj(duszek("dz" .. r, M.drzazga, r * 22.5), p, 0)
		elseif p.typ == "sopel" then dodaj(duszek("so" .. r, M.sopel, r * 22.5), p, 0)
		elseif p.typ == "orb" then dodaj(duszek("or" .. floor(p.t * 12) % 8, M.orb, floor(p.t * 12) % 8), p, .1 + .1 * sin(p.t * 5))
		elseif p.typ == "kula" then dodaj(duszek("ku" .. f % 8 .. p.el, M.kula, f % 8, p.el), p, 0)
		else dodaj(duszek(`fa{r}{f % 3}`, R.fala, r * 22.5, f % 3, p.el), p, 0) end
	end
	for _, s in spada do dodaj(duszek("stp", M.strzala, 45, "ogien", true), s, s.z) end
	for _, p in pola do
		local typ = p.typ
		if typ == "meteor" then local e = 1 - p.t / p.dl local f = floor(p.t * 16) % 6 dodaj(duszek("gl" .. f, M.glaz, f), { x = p.x - e * 5, y = p.y + e * 5 }, e * 13)
		elseif typ == "duchy" then
			if p.t < p.dl - 1 or p.t % .12 < .08 then for i = 0, 3 do local x, y, a = ostrze(p, i) local r = szes(G.kat(-sin(a), cos(a))) dodaj(duszek("os" .. r, M.ostrze, r * 22.5), { x = x, y = y }, .12 * sin(p.t * 5 + i * 1.6)) end end
		elseif typ == "niebo" then
			if p.t < NIEBO then local e = p.t / NIEBO dodaj(duszek("wm0", M.wielki, false), p, 21 * (1 - e * e))
			elseif p.t < p.dl - .4 or p.t % .1 < .06 then dodaj(duszek("wm1", M.wielki, true), p, 0) end
		elseif typ == "traba" then if p.t < p.dl - .4 or p.t % .1 < .06 then local f = floor(p.t * 18) % 8 dodaj(duszek("tr" .. f, M.traba, f), p, 0) end
		elseif typ == "feniks" then local r, f = szes(p.rot), floor(p.t * 15) % 6 dodaj(duszek(`fe{r}{f}`, M.feniks, r * 22.5, f), p, .5)
		elseif typ == "gwspada" then local e, f = 1 - p.t / p.dl, floor(p.t * 24) % 8 dodaj(duszek("gw" .. f, R.gwiazda, f), { x = p.x - e * 3, y = p.y + e * 3 }, e * 10)
		elseif typ == "zar" or typ == "slad" then
			local f = (floor(p.t * 12) + p.f) % 8
			local k = p.t > p.dl - .4 and .5 or p.t < .08 and .5 or p.k
			dodaj(duszek(`pl{f}{k}`, M.plomyk, f, k), p, 0)
		elseif typ == "burza" then if p.t < p.dl - .4 or p.t % .1 < .06 then local v = floor(p.t * 3) % 4 dodaj(duszek("ch" .. v, M.chmura, v), p, 8.2 - 2 * max(0, 1 - p.t / .3)) end end
	end
	-- krążące gwiazdy widać cały czas, gdy kotek zna STAR ORBIT i trzyma różdżkę
	if kot.hp > 0 and dzi("orbity") then
		local f = floor(zeg * 14)
		for i = 1, 3 do if orbita[i] >= 3 then local x, y, z = gdzieGw(i) dodaj(duszek("gm" .. (f + i) % 8, R.gwiazda, (f + i) % 8, .72), { x = x, y = y }, z - .4) end end
	end
	for _, q in kolce do
		if q.t > 0 then
			local k = (q.t < .06 and .5 or q.t > .62 and .6 or 1) * q.k
			dodaj(duszek(`ko{q.v}{k}`, M.kolec, q.v, k), q, 0)
		end
	end
	for _, q in wyb do local f = min(6, floor(q.t / .05)) dodaj(duszek(`wy{f}{q.el}{q.k}`, M.wybuch, f, q.el, q.k), q, .2) end
end
function Cz.gora(ekran)
	for _, q in gromy do
		if q.t < .12 or floor(q.t * 60) % 2 == 0 then
			local a, b = ekran(q[1], q[2])
			local c, d = ekran(q[4], q[5])
			O.grom(a, b - q[3] * R.KZ, c, d - q[6] * R.KZ, q.n + floor(q.t / .05), cEL.blysk, q.gr)
		end
	end
	for _, p in pola do
		if p.typ == "dziura" then
			-- drobinki spadają po spirali do środka
			local X, Y = ekran(p.x, p.y)
			X -= O.cx Y -= O.cy
			for i = 0, 25 do
				local u = (p.t * .9 + i * .3819) % 1
				local a, r = i * 2.4 + u * 5 + p.t, 5.2 * (1 - u) + .6
				local x, y = floor(X + cos(a) * r * 21.21), floor(Y + sin(a) * r * 12.73 - 6 * u)
				local s = i % 3 == 0 and 3 or 2
				O.pkt(x - 1, y - 1, s + 2, s + 2, R.INK) O.pkt(x, y, s, s, i % 4 == 0 and R.PAP or i % 2 == 0 and cEL.fiolet or cEL.trzy)
			end
		elseif p.typ == "niebo" and p.t < NIEBO + .25 then local X, Y = ekran(p.x, p.y) O.slup(X, Y, floor(26 * min(1, p.t / .12, (NIEBO + .25 - p.t) / .25)), 420, R.PAP, cEL.swiatlo, p.t * 6) end
	end
	-- celownik przeskakuje łukiem na następnego
	for _, q in loty do
		local e = q.t / .28
		local X, Y = ekran(q.x + (q.w.x - q.x) * e, q.y + (q.w.y - q.y) * e)
		O.znak("zlow", X - O.cx - 6, Y - O.cy - 30 - floor(sin(e * pi) * 26))
	end
	if kot.anim == "skill" and kot.sid == "promien" and kot.hp > 0 then Cz.promien(ekran) end
end
-- trzy barwne wstęgi splecione wokół białego środka, od łapy kotka do końca promienia
local PRO = { cEL.ogien, O.c(PAL.zimno), cEL.blysk }
function Cz.promien(ekran)
	local dx, dy = G.kier(kot.rotp)
	local x0, y0 = ekran(kot.x + dx * .95, kot.y + dy * .95)
	local x1, y1 = ekran(kot.x + dx * kot.prD, kot.y + dy * kot.prD)
	x0 -= O.cx x1 -= O.cx y0 -= O.cy + floor(1.35 * R.KZ) y1 -= O.cy + floor(1.1 * R.KZ)
	local a, b = x1 - x0, y1 - y0
	local poz = abs(a) >= abs(b) -- prążki pionowe albo poziome, zależnie od nachylenia
	local m = max(1, floor(poz and abs(a) or abs(b)))
	local zan = kot.t > 1.4 and max(0, (1.55 - kot.t) / .15) or 1
	local function pr(t, od, w, k)
		local x, y = floor(x0 + a * t / m + .5), floor(y0 + b * t / m + .5)
		if poz then O.pkt(x, y + od - w // 2, 1, w, k) else O.pkt(x + od - w // 2, y, w, 1, k) end
	end
	local W = 5 + floor(sin(kot.t * 50) * 1.2 + .5)
	-- najpierw obwódka z tuszu pod wszystkim, potem wstęgi od dalszej do bliższej, na końcu środek
	for faza = 0, 2 do
		for t = 0, m do
			local nab = min(1, t / 14, (m - t) / 10 + .4) * zan
			for i = 1, faza < 2 and 3 or 1 do
				local od = floor(sin(t * .085 - kot.t * 26 + i * 2.094) * 6 * nab + .5)
				local w = max(1, floor(W * nab + .5))
				if faza == 0 then pr(t, od, w + 4, R.INK) elseif faza == 1 then pr(t, od, w, PRO[i]) else pr(t, 0, max(1, floor((W - 1) * nab)), R.PAP) end
			end
		end
	end
	-- rozbłysk na końcu
	local s = 7 + floor(kot.t * 40) % 3 * 2
	x1 = floor(x1) y1 = floor(y1)
	for i = 0, 1 do
		local d, h = s - i, 3 - i
		O.pkt(x1 - d, y1 - h, 2 * d + 1, 2 * h + 1, i == 0 and R.INK or R.PAP) O.pkt(x1 - h, y1 - d, 2 * h + 1, 2 * d + 1, i == 0 and R.INK or R.PAP)
	end
	O.pkt(x1 - s + 1, y1 - 2, 2 * s - 1, 5, R.PAP)
end
-- światło przy czytaniu tomu: im wyższy poziom, tym więcej run, od siódmego krąg na ziemi, a przy dziesiątym słup światła
-- X, Y = stopy kotka na planszy, sila 0..1 = jak mocno świeci; przod = to, co jest przed kotkiem
local RUNY = { { 14, 17, 31, 17, 17 }, { 4, 10, 17, 10, 4 }, { 31, 4, 14, 4, 4 }, { 21, 14, 4, 14, 21 }, { 17, 10, 4, 4, 4 }, { 10, 0, 31, 14, 4 } }
local PUL = { { O.c(PAL.papier), O.c(PAL.skoraj) }, { O.c(PAL.niebj), O.c(PAL.nieb) }, { O.c(PAL.fioletj), O.c(PAL.rzad3) }, { O.c(PAL.blyskj), O.c(PAL.zloto) } }
function Cz.czytanie(X, Y, t, lv, sila, przod)
	if sila <= 0 then return end
	local pula = Um.pula(lv)
	local J = PUL[pula]
	if not przod then
		if pula > 1 then O.krag(X, Y, 1.7 * sila, pula > 2 and .5 + .2 * sin(t * 4) or 0, J[2]) end
		if pula > 2 then
			O.krag(X, Y, 2.5 * sila, 0, J[1])
			for i = 0, 5 do
				local a = i * pi / 3 + t * .9
				local x, y = floor(X - O.cx + cos(a) * 2.1 * 21.21 * sila), floor(Y - O.cy + sin(a) * 2.1 * 12.73 * sila)
				O.znakiRun(RUNY[i + 1], x - 2, y - 2, J[1])
			end
		end
		if pula > 3 then O.slup(X, Y, floor(20 * sila), 210, J[1], J[2], t) end
		return
	end
	-- runy ulatują znad kartek
	X -= O.cx Y -= O.cy
	for i = 1, 3 + lv do
		local u = (t * .55 + i * .3819) % 1
		if u < .85 or floor(t * 30) % 2 == 0 then
			-- po bokach, żeby nie zasłaniały pyszczka
			local x = X + floor((i % 2 * 2 - 1) * (19 + 13 * sin(u * pi)) + sin(i * 2.3 + t * 1.5) * 5)
			O.znakiRun(RUNY[i % 6 + 1], x - 2, floor(Y - 12 - u * (50 + 3 * lv)), i % 3 == 0 and R.PAP or J[u < .5 and 1 or 2])
		end
	end
end
-- aura awansu: krąg z runami na ziemi, słup światła, smugi i strzałki płynące w górę wokół kotka
-- przod = część przed kotkiem, bez niego część za kotkiem; X, Y = środek kręgu na planszy w pikselach
local AUR = { O.c(PAL.zloto), O.c(PAL.papier), O.c(PAL.fioletj), O.c(PAL.latarnia) }
function Cz.aura(X, Y, t, dl, przod)
	local s = (1 - (1 - math.min(1, t / .3)) ^ 3) * math.min(1, (dl - t) / .45)
	if s <= 0 then return end
	local rx, ry = 2.6 * 21.21 * s, 2.6 * 12.73 * s
	if not przod then
		O.krag(X, Y, 2.6 * s, 0, AUR[1]) O.krag(X, Y, 2.42 * s, 0, AUR[2]) O.krag(X, Y, 2 * s, .8 + .15 * math.sin(t * 9), AUR[3])
	end
	X -= O.cx Y -= O.cy
	X, Y = math.floor(X + .5), math.floor(Y + .5)
	if not przod then
		for i = 0, 7 do
			local a = i * math.pi / 4 + t * 1.6
			local x, y = X + math.floor(math.cos(a) * rx * .88 + .5), Y + math.floor(math.sin(a) * ry * .88 + .5)
			O.pkt(x - 3, y - 1, 7, 3, R.INK) O.pkt(x - 1, y - 3, 3, 7, R.INK) O.pkt(x - 2, y, 5, 1, AUR[2]) O.pkt(x, y - 2, 1, 5, AUR[2]) O.pkt(x - 1, y - 1, 3, 3, AUR[1])
		end
		-- słup światła: gęsty przy ziemi, rzednie ku górze
		local h, faza = math.floor(96 * s), math.floor(t * 45)
		for q = 0, h do
			local u = q / h
			local w = math.floor(rx * .78 * (1 - u * .2))
			for x = -w, w do
				local v = q + faza
				local jest = false
				if u < .3 then jest = (x + q) % 2 == 0 elseif u < .62 then jest = x % 2 == 0 and q % 2 == 0 else jest = x % 4 == 0 and q % 3 == 0 end
				-- jaśniejsze pasma przesuwają się w górę
				-- brzegi słupa są pełne, więc widać go na każdym tle
				local brzeg = math.abs(x) > w - 3 and (u < .5 or u < .8 and q % 2 == 0 or q % 4 == 0)
				if jest or brzeg then O.pkt(X + x, Y - q, 1, 1, ((x // 4 + v // 9) % 4 == 0 or math.abs(x) == w) and AUR[2] or u < .4 and AUR[1] or AUR[4]) end
			end
		end
	end
	for i = 0, 17 do
		local a = i * math.pi / 9 + t * .9
		if (math.sin(a) >= 0) == (przod == true) then
			local p = (t * 1.1 + i * .37) % 1
			local x, y = X + math.floor(math.cos(a) * rx + .5), Y + math.floor(math.sin(a) * ry + .5) - math.floor(p * 66)
			if i % 3 == 0 then
				-- strzałka w górę
				for o = 1, 2 do
					local z = o == 1 and 1 or 0
					local c = o == 1 and R.INK or p > .75 and AUR[2] or AUR[1]
					for q = 0, 4 do O.pkt(x - q - z, y + q - z, 2 * q + 1 + 2 * z, 1 + 2 * z, c) end
					O.pkt(x - 1 - z, y + 5 - z, 3 + 2 * z, 4 + 2 * z, c)
				end
			else
				local d = math.floor((1 - p) * 26 * s) + 3
				for q = 0, d do if q < d * .6 or q % 2 == 0 then O.pkt(x, y + q, q < d * .4 and 3 or 2, 1, q < d * .3 and AUR[2] or AUR[i % 2 == 0 and 1 or 3]) end end
			end
		end
	end
end
return Cz
