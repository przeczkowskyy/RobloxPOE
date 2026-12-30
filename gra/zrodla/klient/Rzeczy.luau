--!native
--!optimize 2
-- Przedmioty: opis, liczby i klockowy wygląd. Ten sam model służy za ikonę, łup na ziemi i to, co nosi kotek.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Rz = {}
Rz.TECZA = { PAL.czer, PAL.zloto, PAL.ziel, PAL.nieb, PAL.rzad3 } -- barwy tęczowej włóczki
local g = Random.new()
local PAP, INK, YE, RE, BR, TE, NB = PAL.papier, PAL.tusz, PAL.zloto, PAL.czer, PAL.skora, PAL.kamizelka, PAL.nieb
local ST, STJ, SKO, SKJ = PAL.stal, PAL.stalj, PAL.skora, PAL.piasek -- stal i skóra, ciemniejsza i jaśniejsza

-- ---------- modele (jednostka = 0,1 klocka, przód patrzy na -y) ----------
local MO = {}
-- odmiany broni (d.ksz): "lekki" = smukła i szybka, "gwiazda" = różdżka z gwiazdą, "ogien", "zimno", "blysk" = z żywiołem od razu w ostrzu
-- r = rękojeść, j = jelec, g = głowica
local OPR = {
	lekki = { r = TE, j = YE, g = YE }, ogien = { r = PAL.czerc, j = PAL.ogienc, g = PAL.ogienj },
	zimno = { r = PAL.niebc, j = STJ, g = PAL.zimno }, blysk = { r = PAL.fioletc, j = PAL.mapaj, g = PAL.blysk },
}
-- ostrze z żywiołu: od wysokości z0, szerokie na s, długie na l
local function ostrze(w, ksz, z0, s, l)
	if ksz == "ogien" then
		w:m(0, 0, z0, s, 1.2, l * .86, PAL.ogien) w:m(0, 0, z0, s * .42, 1.7, l * .7, PAL.ogienj)
		for i = 0, 3 do local q = i % 2 * 2 - 1 w:m(q * (s / 2 + .3), 0, z0 + l * (.06 + .2 * i), 1.5, 1.1, l * .15, i < 2 and PAL.ogien or PAL.ogienj) end
		w:m(.5, 0, z0 + l * .86, s * .56, 1.2, l * .1, PAL.ogien) w:m(0, 0, z0 + l * .96, s * .3, 1.2, l * .08, PAL.ogienj)
	elseif ksz == "zimno" then
		w:m(0, 0, z0, s + 1, 1.2, l * .4, PAL.zimno) w:m(-s * .2, 0, z0, s * .5, 1.6, l * .72, PAL.zimnoj) w:m(0, 0, z0 + l * .4, s - .5, 1.2, l * .34, PAL.zimno)
		w:m(0, 0, z0 + l * .74, s * .56, 1.2, l * .16, PAL.zimnoj) w:m(0, 0, z0 + l * .9, s * .28, 1.2, l * .12, PAP)
		for q = -1, 1, 2 do w:at(q * s * .06, 0, z0 / 10, 0, 1, 0, q * 34):m(0, 0, 0, 1.5, 1.2, 5.4, PAL.zimnoj) end
	else
		local n = l > 17 and 5 or 3
		for i = 0, n - 1 do local q = i % 2 * 2 - 1 w:m(q * .9, 0, z0 + i * l * .86 / n, s * .86, 1.2, l * .86 / n + .5, PAL.blysk) w:m(q * .9, 0, z0 + i * l * .86 / n, s * .34, 1.6, l * .86 / n + .3, PAL.blyskj) end
		w:m(-.2, 0, z0 + l * .86, s * .42, 1.2, l * .14, PAL.blyskj)
	end
end
function MO.miecz(w, d)
	local k = d and d.ksz
	local o = OPR[k]
	if o then
		w:m(0, 0, -2.6, 1.2, 1.2, 5, o.r) w:m(0, 0, -3.6, 2, 2, 1.4, o.g)
		if k == "lekki" then
			-- rapier: cienkie ostrze, kosz nad łapą i kabłąk
			w:m(0, 0, 2.2, 5.6, 4, 1.2, YE) w:m(0, 0, 1.4, 3.8, 3, 1, PAL.zlotoc) w:m(2.6, 0, -2.6, .9, 1.2, 5, YE) w:m(1.4, 0, -3.2, 2.6, 1.2, .9, YE)
			w:m(0, 0, 3.4, 2, 1.1, 14.6, PAP) w:m(-.8, 0, 3.4, .7, 1.4, 14.6, STJ) w:m(0, 0, 18, 1.1, 1, 2.4, PAP)
			return
		end
		w:m(0, 0, 2.2, 6.2, 2.1, 1.7, o.j) for q = -1, 1, 2 do w:m(q * 3.3, 0, k == "ogien" and 2.6 or 1.9, 1.4, 2.3, k == "ogien" and 3 or 2.3, o.g) end
		ostrze(w, k, 3.8, 3.8, 14.6)
		return
	end
	w:m(0, 0, -2.6, 1.2, 1.2, 5, BR) w:m(0, 0, -3.6, 2, 2, 1.4, YE) w:m(0, 0, 2.2, 6.2, 2.1, 1.7, YE)
	w:m(0, 0, 3.8, 3.8, 1.2, 14, PAP) w:m(-1.4, 0, 3.8, 1.1, 1.4, 14, PAL.niebj) w:m(0, 0, 17.8, 2.4, 1.2, 1.5, PAP) w:m(0, 0, 19.3, 1.2, 1.2, 1.2, PAP)
	for i, q in { RE, PAL.niebj, PAL.zielj } do w:m(0, 0, 1.6 + i * 3.4, 2.1, 2.5, 2, q) end
end
function MO.dlugi(w, d)
	local k = d and d.ksz
	local o = OPR[k]
	if o then
		w:m(0, 0, -5.4, 1.5, 1.5, 8.6, o.r) w:m(0, 0, -7, 2.6, 2.6, 1.8, o.g)
		if k == "lekki" then
			-- jelec z białych skrzydeł, wąskie ostrze z zielonym zbroczem
			w:m(0, 0, 2.8, 3, 2.6, 2.4, YE)
			for q = -1, 1, 2 do for i = 0, 2 do w:at(q * .12, 0, .3 + i * .1, 0, 1, 0, q * (64 - i * 20)):m(0, 0, 0, 1.5, 1.4, 6.4 - i * 1.1, i == 0 and STJ or PAP) end end
			w:m(0, 0, 5, 3.4, 1.2, 21.5, PAP) w:m(0, 0, 5, 1, 1.8, 15, PAL.ziel) w:m(0, 0, 26.5, 1.8, 1.2, 2.6, PAP)
			return
		end
		w:m(0, 0, 3, 9.4, 2.3, 2, o.j) for q = -1, 1, 2 do w:m(q * 4.8, 0, k == "ogien" and 3.6 or 2.4, 1.7, 2.6, k == "ogien" and 4 or 3.2, o.g) end
		ostrze(w, k, 5, 4.8, 23.5)
		return
	end
	w:m(0, 0, -5.4, 1.5, 1.5, 8.6, RE) w:m(0, 0, -7, 2.6, 2.6, 1.8, YE) w:m(0, 0, 3, 9.4, 2.3, 2, YE)
	for q = -1, 1, 2 do w:m(q * 4.6, 0, 2.4, 1.7, 2.6, 3.2, PAL.zlotoc) end
	w:m(0, 0, 5, 5.2, 1.3, 20.5, STJ) w:m(-2, 0, 5, 1.2, 1.5, 20.5, PAL.niebj) w:m(0, 0, 5, 1.3, 1.9, 16, PAL.niebc)
	w:m(0, 0, 25.5, 3.6, 1.3, 1.8, STJ) w:m(0, 0, 27.3, 1.8, 1.3, 1.6, PAP)
end
-- u = uchwyt, a = ramiona, k = okucia na końcach, p = lotki albo kolce na grzbiecie, gr = grot
local LUK = {
	lekki = { u = TE, a = STJ, k = PAL.ziel, p = PAP }, ogien = { u = INK, a = PAL.ogien, k = PAL.ogienj, p = PAL.ogienj, gr = PAL.ogien },
	zimno = { u = PAL.niebc, a = PAL.zimno, k = PAP, p = PAL.zimnoj, gr = PAL.zimnoj }, blysk = { u = PAL.blysk, a = PAL.fioletc, k = PAL.blysk, p = PAL.blysk, gr = PAL.blysk },
}
local LUKZ = { u = RE, a = SKO, k = YE }
-- łuk: uchwyt w zerze, ramiona w górę i w dół, strzała leci w stronę -y; n = naciąg cięciwy 0..1
function MO.luk(w, d, n)
	n = n or 0
	local L = d and LUK[d.ksz] or LUKZ
	local tyl = 1.4 + 6.4 * n
	w:m(0, 0, -2, 2, 2.2, 4, L.u)
	for q = -1, 1, 2 do
		local r = w:at(0, 0, .2 * q, 0, 1, q * (14 + 9 * n))
		r:m(0, 0, q > 0 and 0 or -4.4, 1.7, 1.8, 4.4, L.a)
		local t = r:at(0, 0, .42 * q, 0, 1, q * (22 + 12 * n))
		t:m(0, 0, q > 0 and 0 or -4, 1.4, 1.5, 4, L.a) t:m(0, 0, q > 0 and 3.6 or -4.8, 1.9, 2, 1.2, L.k)
		if L.p then r:m(0, -1.5, q > 0 and 2 or -3.8, 1.1, 1.8, 1.8, L.p) t:m(0, -1.4, q > 0 and .9 or -2.6, 1.1, 2, 1.7, L.p) end
		-- cięciwa: od końca ramienia do dłoni
		local z = w.cf:PointToObjectSpace((t.cf * CFrame.new(0, 0, .42 * q * t.k)).Position) / w.k
		local a = Vector3.new(0, tyl * .1, 0)
		local v = z - a
		w:at(a.X, a.Y, a.Z, 0, 1, math.deg(math.atan2(-v.Y, v.Z))):m(0, 0, 0, .55, .55, v.Magnitude * 10, PAP)
	end
	if n > .05 then MO.strzala(w:at(0, tyl * .1 - 1.1, 0), L.gr) end
end
-- strzała leżąca wzdłuż -y, środek w zerze
function MO.strzala(w, gr)
	w:m(0, 1, -.4, .8, 19, .8, SKJ)
	-- grot: szeroka podstawa i ostry czubek
	w:m(0, -8.4, -.5, 3.6, 1.3, 1, gr or STJ) w:m(0, -9.8, -.5, 2.4, 1.5, 1, gr or STJ) w:m(0, -11.2, -.4, 1, 1.5, .8, gr or STJ)
	-- trzy pary lotek
	for q = 0, 2 do w:m(0, 6.4 + q * 2.1, -.4, 3.4, 1.2, .8, q == 1 and PAP or RE) w:m(0, 6.4 + q * 2.1, -1.7, .8, 1.2, 3.4, q == 1 and PAP or RE) end
end
-- a = kij, o = okucia, r = ramiona trzymające kryształ, k = kryształ, j = jego jasny czubek
local ROZ = {
	gwiazda = { a = PAL.niebc, o = STJ }, ogien = { a = PAL.czerc, o = PAL.ogienj, r = PAL.ogienc, k = PAL.ogien, j = PAL.ogienj },
	zimno = { a = PAL.niebj, o = PAP, k = PAL.zimno, j = PAL.zimnoj }, blysk = { a = PAL.latarnia, o = PAL.blysk, r = PAL.fioletc, k = PAL.blysk, j = PAL.blyskj },
}
local ROZZ = { a = SKO, o = YE, r = PAL.zlotoc, k = PAL.fiolet, j = PAL.fioletj }
function MO.rozdzka(w, d)
	local k = d and d.ksz
	local Q = ROZ[k] or ROZZ
	w:m(0, 0, -3, 1.3, 1.3, 12, Q.a) w:m(0, 0, -3.4, 1.9, 1.9, 1.2, Q.o) w:m(0, 0, 1.6, 1.8, 1.8, 1, Q.o)
	if k == "gwiazda" then
		-- pięć ramion gwiazdy dookoła jasnego środka
		w:m(0, 0, 8.6, 2.2, 2, 1, STJ)
		for i = 0, 4 do local r = w:at(0, 0, 1.26, 0, 1, 0, i * 72) r:m(0, 0, 0, 2.6, 1.5, 3, YE) r:m(0, 0, 3, 1.3, 1.3, 1.9, YE) end
		w:m(0, 0, 11.4, 2.2, 2.1, 2.4, PAP)
		return
	end
	if k == "zimno" then
		-- trzy sople
		for q = -1, 1, 2 do local r = w:at(q * .06, 0, .84, 0, 1, 0, q * 34) r:m(0, 0, 0, 1.9, 1.8, 4.4, Q.k) r:m(0, 0, 4.4, 1, 1, 1.4, Q.j) end
		w:m(0, 0, 8.6, 2.4, 2.4, 5.4, Q.j) w:m(0, 0, 14, 1.3, 1.3, 2.4, PAP)
		return
	end
	for q = -1, 1, 2 do w:at(q * .1, 0, .84, 0, 1, 0, q * 28):m(0, 0, 0, 1.1, 1.4, 4.4, Q.r) end
	if k == "ogien" then w:m(0, 0, 9.6, 3.4, 3, 3.4, Q.k) w:m(0, -.4, 9.8, 1.8, 2.8, 2.6, Q.j) w:m(.4, 0, 13, 2.2, 2, 2, Q.k) w:m(-.2, 0, 15, 1.2, 1.2, 1.8, Q.j)
	elseif k == "blysk" then w:m(-.7, 0, 9.4, 1.9, 1.8, 3, Q.k) w:m(.2, 0, 11.6, 3.8, 1.8, 1.6, Q.j) w:m(1, 0, 13, 1.9, 1.8, 3.4, Q.k)
	else w:at(0, 0, 1.24, 45):m(0, 0, -1.8, 2.7, 2.7, 4, Q.k) w:at(0, 0, 1.24, 45):m(0, 0, 2, 1.5, 1.5, 1.4, Q.j) end
end
-- księga leży okładką do góry, na okładce kocia łapka (palce ku +y). Im wyższy poziom (d.lv), tym bogatsza: okucia od 4, zapięcie od 5, klejnoty od 7, uszy od 8, skrzydła od 9, korona na 10
local PALCE = { { -2.5, .7 }, { -.9, 2.4 }, { 1.1, 2.4 }, { 2.7, .7 } }
local function klejnot(lv, i) return (lv == 7 or lv == 8 or lv == 10) and ({ PAL.ogien, PAL.zimno, PAL.blysk, PAL.zielj })[i] or nil end
function MO.tom(o, d)
	local lv = d.lv
	o:m(0, 0, 0, 10.6, 13, 1, d.a) o:m(.4, 0, 1, 9.6, 12, 2.2, PAL.krem) o:m(0, 0, 3.2, 10.6, 13, 1, d.a) o:m(-5, 0, 0, 1.4, 13, 4.2, d.a)
	if lv >= 9 then o:m(.5, .2, 4, 7.6, 8.4, .3, lv == 10 and RE or YE) end
	o:m(.6, -1.7, 4, 4, 3.2, .8, d.b)
	for i, q in PALCE do o:m(.5 + q[1], q[2] + .2, 4, 1.5, 1.9, .8, klejnot(lv, i) or d.b) end
	if d.o then for q = -1, 1, 2 do for i = -1, 1, 2 do o:m(q * 4.5, i * 5.7, 3.4, 2.2, 2.2, 1.1, d.o) end end end
	if lv >= 5 then o:m(5.3, 0, .8, 1.3, 3.2, 3.8, d.o) end
	if lv >= 8 then for q = -1, 1, 2 do o:m(q * 3.6, 6.9, 2.6, 2.6, 1.8, 1.6, lv == 10 and YE or d.o) o:m(q * 3.8, 8.2, 2.8, 1.3, 1.4, 1.2, PAL.roz) end end
	if lv >= 9 then for q = -1, 1, 2 do o:m(q * 6.8, 1.4, 2.2, 3.2, 6.4, 1, STJ) o:m(q * 8.6, 2.8, 2.2, 2.6, 5, .9, PAP) o:m(q * 10, 4.2, 2.2, 1.8, 3.4, .8, STJ) end end
	if lv == 10 then o:m(0, 8, 2.6, 4, 1.6, 1.4, PAP) for q = -1, 1 do o:m(q * 1.5, 9.2, 2.6, 1, 1.4, 1.2, PAP) end end
end
-- ta sama księga otwarta w łapach, kartkami do góry; o = rozchylenie 0..1, k = lot przewracanej kartki 0..1 (nil = żadna nie leci)
function MO.otwarta(w, d, o, k)
	local kat, lv = 88 - 78 * o, d.lv
	w:m(0, 0, -.7, 1.8, 10, 1, d.a)
	for q = -1, 1, 2 do
		local r = w:at(0, 0, 0, 0, 1, 0, -q * kat)
		r:m(q * 3.8, 0, -.5, 7.2, 10, .9, d.a) r:m(q * 3.3, 0, .4, 6, 8.8, 1, PAL.krem)
		-- na kartkach: linijki pisma, a na jednej obrazek z łapką
		if q < 0 then for i = 0, 3 do r:m(-3.4, 2.7 - i * 1.8, 1.4, i == 3 and 2.6 or 4.2, .6, .14, PAL.szary) end
		else r:m(3.4, -1.2, 1.4, 2.4, 1.9, .16, d.lv >= 9 and RE or d.a) for i, e in PALCE do r:m(3.4 + e[1] * .62, .4 + e[2] * .5, 1.4, .9, 1.1, .16, klejnot(lv, i) or d.lv >= 9 and RE or d.a) end end
		if d.o then for i = -1, 1, 2 do r:m(q * 6.6, i * 4.2, -.7, 1.9, 2, 1.5, d.o) end end
		if lv >= 8 then r:m(q * 4.4, 5.6, -.4, 2.4, 1.6, 1, lv == 10 and YE or d.o) end
		if lv >= 9 then r:m(q * 8.6, .6, -.3, 3, 6, .8, STJ) r:m(q * 10.4, 1.8, -.3, 2.4, 4.4, .7, PAP) end
	end
	if k then w:at(0, 0, .14, 0, 1, 0, -(14 + 152 * k)):m(3.1, 0, 0, 5.8, 8.6, .3, PAP) end
end
local function tarcza(w, a, b)
	w:m(0, 0, -6, 12, 1.7, 13, a) w:m(0, 0, -8, 8, 1.7, 2, a) w:m(0, -.3, 6.4, 13.4, 2.1, 1.7, b) w:m(0, -.3, -9.2, 6, 2.1, 1.7, b)
	for q = -1, 1, 2 do w:m(q * 6, -.3, -6, 1.7, 2.1, 12.6, b) w:m(q * 4, -.3, -8, 2.6, 2.1, 1.9, b) end
	w:m(0, -.9, -6, 1.6, 1.3, 12.4, b) w:m(0, -1.6, -1.8, 4.6, 1.8, 4.6, YE) w:m(0, -2.6, -.6, 2, .9, 2, RE)
end
function MO.tarcza(w, d) tarcza(w, d.a, d.b) end
function MO.helm(o, d)
	o:m(0, 0, 0, 13, 12, 9, d.a) o:m(0, 0, 8.6, 11, 10, 1.6, d.a) o:m(0, -6.1, 0, 8.6, .6, 5.6, INK) o:m(0, -6.4, 0, 1.6, .8, 6, d.b)
	o:m(0, -.1, 5.8, 13.8, 12.8, 1.7, d.b) if d.pio then o:at(.66, .1, .62, 0, 1, 24, 16):m(0, 0, 0, 1, 2.6, 8.4, PAP) else o:m(0, 0, 10.2, 2, 9, 2.4, d.kita or RE) end
end
function MO.zbroja(o, d)
	o:m(0, 0, 0, 9.4, 6, 4, d.a) o:m(0, 0, 3.6, 11, 6.8, 6.4, d.a) o:m(0, 0, -.2, 10, 6.6, 1.5, d.b)
	for q = -1, 1, 2 do o:m(q * 6.4, 0, 7, 4.2, 7, 3.6, d.b) o:m(q * 6.8, 0, 4.4, 3, 5.6, 2.8, d.a) end
	o:m(0, -3.6, 4.6, 3.4, .6, 3.4, YE) o:m(0, 0, 9.8, 5, 5, 1, INK)
end
function MO.spodnie(o, d)
	o:m(0, 0, 9, 10.4, 6.4, 3, d.a) o:m(0, 0, 11.4, 11, 7, 1.8, d.b) o:m(0, -3.6, 11.3, 2.4, .6, 2, YE)
	for q = -1, 1, 2 do o:m(q * 2.9, 0, 0, 4.6, 6, 9.2, d.a) o:m(q * 2.9, -.2, 3.4, 4.9, 6.4, 1.8, d.b) end
end
function MO.rece(o, d)
	for q = -1, 1, 2 do
		local w = o:at(q * .42, q * .1, 0, q * -12)
		w:m(0, 0, 0, 5.4, 5, 4.4, d.b) w:m(0, 0, 4.2, 6, 5.4, 5.2, d.a) w:m(-q * 3.3, -.4, 4.8, 2, 2.6, 2.8, d.a) w:m(0, -2.7, 1.2, 3, .5, 1.6, YE)
	end
end
function MO.buty(o, d)
	for q = -1, 1, 2 do
		local w = o:at(q * .36, q * .14, 0, q * 8)
		w:m(0, -.8, 0, 5, 8, 2.8, d.a) w:m(0, 1, 2.6, 4.6, 4.6, 6, d.a) w:m(0, 1, 7.6, 5.4, 5.4, 1.8, d.b) w:m(0, -.9, -.8, 5.4, 8.6, 1.2, INK) w:m(0, -3, 2.6, 3, 1.6, .7, YE)
	end
end
function MO.pierscien(o, d)
	for i = 0, 9 do
		local a = i * 36
		o:at(math.sin(math.rad(a)) * .44, 0, .44 - math.cos(math.rad(a)) * .44, 0, 1, 0, a):m(0, 0, -1, 3.2, 2.6, 2, d.a)
	end
	o:m(0, 0, 9, 3.6, 3.4, 1.4, d.a) o:m(0, 0, 10.2, 4.4, 4, 3, d.b) o:m(0, 0, 13, 2.6, 2.4, 1.2, d.b)
end
function MO.amulet(o, d)
	for q = -1, 1, 2 do for i = 0, 4 do o:m(q * (1 + i * 1.25), 0, 6 + i * 2.1, 1.7, 1.5, 2, i % 2 == 0 and YE or PAL.zlotoc) end end
	o:m(0, 0, 16.4, 11, 1.5, 1.6, YE) o:m(0, 0, 0, 6.4, 2.4, 6.4, YE) o:m(0, -1, 1.2, 4, 1.8, 4, d.b) o:m(0, 0, -1.8, 2.6, 2, 2, YE)
end
-- kłębek: warstwy udające kulę, na wierzchu zwoje w dwóch odcieniach i luźna nitka na ziemi
function MO.klebek(o, d)
	if d.kr == "tecza" then
		-- każda warstwa w innej barwie
		for i, q in { { 0, 6.4, 1.6 }, { 1.6, 9.2, 2 }, { 3.6, 10.8, 3.6 }, { 7.2, 9.2, 2 }, { 9.2, 6.4, 1.6 } } do o:m(0, 0, q[1], q[2], q[2], q[3], Rz.TECZA[6 - i]) end
	else for _, q in { { 0, 6.4, 1.6 }, { 1.6, 9.2, 2 }, { 3.6, 10.8, 3.6 }, { 7.2, 9.2, 2 }, { 9.2, 6.4, 1.6 } } do o:m(0, 0, q[1], q[2], q[2], q[3], d.a) end end
	if d.kr ~= "tecza" then for i = -1, 1 do o:m(i * 3.1, 0, 3.4, 1.1, 11.4, 4, d.b) o:m(0, i * 2.6, 9.4, 6.8, 1, 1.8, d.b) o:m(0, i * 3.1, 3.4 + i, 11.4, 1.1, 1.2, d.b) end end
	o:m(6.4, -3, 0, 5, 1.4, 1.2, d.a) o:m(8.6, -4.6, 0, 1.4, 4, 1.2, d.a) o:m(10.4, -6.2, 0, 4.4, 1.4, 1.2, d.a)
end
-- igła leżąca na ziemi i kostka do gry z oczkami; n = oczka na wierzchu
function MO.igla(o)
	local w = o:at(0, 0, .12, 40, 1, 86)
	w:m(0, 0, -9, 1.6, 1.6, 14, STJ) w:m(0, 0, -11.4, .9, .9, 2.6, PAP) w:m(0, 0, 5, 2.6, 1.7, 5, ST) w:m(0, -.5, 6.2, 1, 1.6, 2.6, INK)
	for i, q in { { 6, 7 }, { 8, 5 }, { 9, 2 }, { 7, 0 } } do o:m(q[1], q[2], 0, 2.4, 2.4, 1.2, i % 2 == 0 and PAL.niebj or NB) end
end
local OCZ = { { { 0, 0 } }, { { -1, -1 }, { 1, 1 } }, { { -1, -1 }, { 0, 0 }, { 1, 1 } }, { { -1, -1 }, { 1, 1 }, { -1, 1 }, { 1, -1 } }, { { -1, -1 }, { 1, 1 }, { -1, 1 }, { 1, -1 }, { 0, 0 } }, { { -1, -1 }, { -1, 0 }, { -1, 1 }, { 1, -1 }, { 1, 0 }, { 1, 1 } } }
function MO.kosc(o, _, n)
	n = n or 1
	local a = n % 3 + 1 if a == n or a == 7 - n then a = a % 3 + 1 end -- przód: nie to samo co góra i dół
	local c = 6 - n - a if c < 1 or c == n or c == a or c == 7 - n or c == 7 - a then for q = 1, 6 do if q ~= n and q ~= 7 - n and q ~= a and q ~= 7 - a then c = q break end end end
	o:m(0, 0, 0, 13, 13, 13, PAP)
	local function oczka(ile, f) for _, q in OCZ[ile] do f(q[1] * 3.7, q[2] * 3.7, ile == 1 and 4.2 or 2.8, ile == 1 and RE or INK) end end
	oczka(n, function(x, y, r, k) o:m(x, y, 13, r, r, .2, k) end) oczka(7 - n, function(x, y, r, k) o:m(x, y, -.2, r, r, .2, k) end)
	for q = -1, 1, 2 do
		oczka(q < 0 and a or 7 - a, function(x, y, r, k) o:m(x, q * 6.6, 6.5 + y - r / 2, r, .2, r, k) end)
		oczka(q < 0 and c or 7 - c, function(x, y, r, k) o:m(q * 6.6, x, 6.5 + y - r / 2, .2, r, r, k) end)
	end
end
Rz.model = MO

-- ---------- lista ----------
-- pre = prefiks: baza, którą ta odmiana ma zawsze, i przedział, z którego losuje się jej wartość. Włóczki dokładają do niego sufiksy (it.bon)
-- st: liczby stałe, takie same w każdym egzemplarzu (kary za ciężar)
local B = {
	miecz = { n = "SHORT SWORD", rodz = "One-Handed Sword", gdzie = "bron", typ = "miecz", m = "miecz", dmg = { 12, 16 }, pre = { "tempo", 1, 20 } },
	dlugi = { n = "LONG SWORD", rodz = "Two-Handed Sword", gdzie = "bron", typ = "miecz", dwu = true, m = "dlugi", dmg = { 27, 37 }, zas = .75, pre = { "kryt", 1, 20 }, st = { { "tempo", -28 }, { "szyb", -18 } } },
	luk = { n = "HUNTING BOW", rodz = "Bow", gdzie = "bron", typ = "luk", dwu = true, m = "luk", dmg = { 13, 18 }, pre = { "kryt", 1, 20 } },
	rozdzka = { n = "MAGIC WAND", rodz = "Wand", gdzie = "bron", typ = "rozdzka", m = "rozdzka", dmg = { 3, 5 }, cdmg = { 17, 23 }, pre = { "el", 2, 12 } },
	tarczad = { n = "WOODEN SHIELD", rodz = "Shield", gdzie = "bron", tarcza = true, m = "tarcza", a = SKO, b = SKJ, armor = 6, blok = 50, pre = { "blok", 2, 12 } },
	tarczaz = { n = "IRON SHIELD", rodz = "Shield", gdzie = "bron", tarcza = true, m = "tarcza", a = NB, b = ST, armor = 14, blok = 70, pre = { "armor", 3, 15 }, st = { { "szyb", -5 } } },
	helms = { n = "LEATHER CAP", rodz = "Helmet", gdzie = "helm", m = "helm", a = SKO, b = SKJ, armor = 4, pre = { "os", 4, 14 } },
	helmz = { n = "IRON HELMET", rodz = "Helmet", gdzie = "helm", m = "helm", a = ST, b = STJ, armor = 10, pre = { "hp", 5, 20 }, st = { { "szyb", -3 } } },
	zbrojas = { n = "LEATHER VEST", rodz = "Chestplate", gdzie = "zbroja", m = "zbroja", a = SKO, b = SKJ, armor = 8, pre = { "os", 8, 24 } },
	zbrojaz = { n = "IRON CHESTPLATE", rodz = "Chestplate", gdzie = "zbroja", m = "zbroja", a = ST, b = STJ, armor = 18, pre = { "hp", 10, 40 }, st = { { "szyb", -6 } } },
	spodnies = { n = "LEATHER PANTS", rodz = "Pants", gdzie = "spodnie", m = "spodnie", a = SKO, b = SKJ, armor = 5, pre = { "os", 5, 16 } },
	spodniez = { n = "IRON GREAVES", rodz = "Pants", gdzie = "spodnie", m = "spodnie", a = ST, b = STJ, armor = 12, pre = { "hp", 6, 25 }, st = { { "szyb", -4 } } },
	reces = { n = "LEATHER GLOVES", rodz = "Gloves", gdzie = "rece", m = "rece", a = SKO, b = SKJ, armor = 3, pre = { "os", 3, 12 } },
	recez = { n = "IRON GAUNTLETS", rodz = "Gloves", gdzie = "rece", m = "rece", a = ST, b = STJ, armor = 8, pre = { "hp", 4, 18 } },
	butys = { n = "LEATHER BOOTS", rodz = "Boots", gdzie = "buty", m = "buty", a = SKO, b = SKJ, armor = 3, pre = { "szyb", 3, 12 } },
	butyz = { n = "IRON BOOTS", rodz = "Boots", gdzie = "buty", m = "buty", a = ST, b = STJ, armor = 9, pre = { "hp", 4, 18 } },
	pierr = { n = "RUBY RING", rodz = "Ring", gdzie = "pier", m = "pierscien", a = YE, b = RE, pre = { "atk", 3, 12 } },
	piers = { n = "SAPPHIRE RING", rodz = "Ring", gdzie = "pier", m = "pierscien", a = ST, b = NB, pre = { "mp", 6, 24 } },
	piere = { n = "EMERALD RING", rodz = "Ring", gdzie = "pier", m = "pierscien", a = YE, b = PAL.ziel, pre = { "luck", 4, 18 } },
	amur = { n = "RUBY AMULET", rodz = "Amulet", gdzie = "amulet", m = "amulet", b = RE, pre = { "krytm", 8, 30 } },
	amus = { n = "SAPPHIRE AMULET", rodz = "Amulet", gdzie = "amulet", m = "amulet", b = NB, pre = { "czar", 5, 20 } },
}
-- odmiany: ten sam rodzaj rzeczy z innym wyglądem i innym prefiksem. d.r = rodzaj, do którego należy; ceny i szanse liczą się od rodzaju, więc odmiany nic w nich nie zmieniają
Rz.ODM = {}
for id, d in B do d.r = id Rz.ODM[id] = { id } end
local function odmiana(r, q, n, pre, zm)
	local d = table.clone(B[r])
	d.n, d.pre = n, pre
	for k, v in zm do d[k] = v end
	B[r .. q] = d
	table.insert(Rz.ODM[r], r .. q)
end
odmiana("miecz", "l", "RAPIER", { "kryt", 1, 20 }, { ksz = "lekki", dmg = { 11, 15 } })
odmiana("dlugi", "l", "WINGED LONG SWORD", { "tempo", 1, 20 }, { ksz = "lekki", dmg = { 25, 34 } })
odmiana("luk", "l", "SWIFT BOW", { "tempo", 1, 20 }, { ksz = "lekki", dmg = { 12, 16 } })
odmiana("rozdzka", "l", "STAR WAND", { "kryt", 1, 20 }, { ksz = "gwiazda", cdmg = { 16, 21 } })
-- żywioł od razu w broni: trochę słabszy sam cios, za to co najmniej kilka procent obrażeń żywiołem
for q, z in { o = { "FIRE", "ogien" }, i = { "ICE", "zimno" }, b = { "STORM", "blysk" } } do
	odmiana("miecz", q, z[1] .. " SWORD", { z[2], 5, 30 }, { ksz = z[2], dmg = { 11, 15 } })
	odmiana("dlugi", q, z[1] .. " LONG SWORD", { z[2], 5, 30 }, { ksz = z[2], dmg = { 25, 34 } })
	odmiana("luk", q, z[1] .. " BOW", { z[2], 5, 30 }, { ksz = z[2], dmg = { 12, 16 } })
	odmiana("rozdzka", q, z[1] .. " WAND", { z[2], 5, 30 }, { ksz = z[2], cdmg = { 16, 21 } })
end
-- strój myśliwego: uniki; strój rycerza: odporność na żywioły
local MYS, RYC = { a = PAL.zielc, b = SKJ, pio = true }, { a = PAL.czerc, b = YE, kita = PAP }
for r, q in { helm = { "CAP", "HELMET", 1, 6, 3, 10 }, zbroja = { "VEST", "PLATE", 2, 8, 4, 14 }, spodnie = { "PANTS", "GREAVES", 1, 6, 3, 10 }, rece = { "GLOVES", "GAUNTLETS", 1, 5, 2, 8 }, buty = { "BOOTS", "BOOTS", 1, 5, 2, 8 } } do
	odmiana(r .. "s", "l", "HUNTER " .. q[1], { "unik", q[3], q[4] }, MYS)
	odmiana(r .. "z", "r", "KNIGHT " .. q[2], { "res", q[5], q[6] }, RYC)
end
odmiana("tarczad", "l", "HUNTER SHIELD", { "unik", 1, 6 }, { a = PAL.zielc, b = SKO })
odmiana("tarczaz", "r", "KNIGHT SHIELD", { "res", 3, 12 }, { a = PAL.czerc, b = YE })
for _, l in Rz.ODM do table.sort(l) end -- stała kolejność, żeby towar z ziarna był u każdego ten sam
Rz.B = B
Rz.NAZ = {
	hp = "Health", mp = "Mana", atk = "% Attack Damage", czar = "% Spell Damage", kryt = "% Crit Chance", krytm = "% Crit Damage", tempo = "% Attack Speed", szyb = "% Movement Speed",
	armor = " Armor", blok = "% Block", os = " Energy Shield", hpr = " Health / sec", mpr = " Mana / sec", unik = "% Dodge Chance", luck = "% Luck",
	el = "% Elemental Damage", ogien = "% Fire Damage", zimno = "% Cold Damage", blysk = "% Lightning Damage",
	res = "% to all Resistances", rogien = "% Fire Resistance", rzimno = "% Cold Resistance", rblysk = "% Lightning Resistance",
	-- tylko z drzewka
	umd = "% Skill Damage", odn = "% Cooldown Speed", podp = "% Burning Damage", roz = "% Shatter Damage", por = "% Shock Damage", zl = "% Gold Found", prz = "% Elemental Penetration", prza = "% Armor Penetration", nogien = "% Ignite Buildup", nzimno = "% Freeze Buildup", nblysk = "% Shock Buildup",
	-- z włóczki chaosu
	chaos = "% Chaos Damage", wyb = "% Death Explosion", krad = "% Life Steal", kolc = " Thorns", cud = "% to Cheat Death",
}
function Rz.opis(k, v)
	local n = Rz.NAZ[k]
	return (v < 0 and "-" or "+") .. math.abs(v) .. (n:sub(1, 1) == "%" and n or " " .. n:gsub("^ ", ""))
end
-- stała liczba przedmiotu, bez plusa: "Dodge Chance  3%"
function Rz.podst(k, v)
	local n = Rz.NAZ[k]
	return n:sub(1, 1) == "%" and `{n:sub(3)}  {v}%` or `{n:gsub("^ ", "")}  {v}`
end
Rz.JAK = {
	{ n = "Common", c = PAL.papier, tlo = PAL.tlozw, ram = PAL.rzad1, pas = PAL.skora }, { n = "Rare", c = PAL.niebj, tlo = PAL.tlomag, ram = PAL.rzad2, pas = PAL.rzad2 },
	{ n = "Epic", c = PAL.fioletj, tlo = PAL.tloep, ram = PAL.rzad3, pas = PAL.rzad3 }, { n = "Legendary", c = PAL.zloto, tlo = PAL.tlorz, ram = PAL.rzad4, pas = PAL.zlotoc },
	{ n = "Skill", c = PAL.wodaj, tlo = PAL.tlozw, ram = PAL.rzad5, pas = PAL.rzad5 },
	-- rzeczy do kraftowania: narzędzia, tęczowa włóczka, włóczka chaosu
	{ n = "Tool", c = PAL.stalj, tlo = PAL.tlozw, ram = PAL.stal, pas = PAL.latarnia }, { n = "Rainbow", c = PAL.papier, tlo = PAL.tlozw, ram = PAL.zloto, pas = "tecza", tecza = true },
	{ n = "Chaos", c = PAL.chaosj, tlo = PAL.tloep, ram = PAL.chaos, pas = PAL.chaosc },
}

-- ---------- ulepszenia ----------
-- rzadkość wynika z liczby ulepszeń: common 0, rare 1, epic 2-3, legendary 4-5
Rz.MAKS = 5
function Rz.jakosc(n) return n == 0 and 1 or n == 1 and 2 or n <= 3 and 3 or 4 end
-- przedziały, z których losuje się wartość; niskie wypadają częściej niż najwyższe
Rz.ZAK = {
	atk = { 3, 20 }, czar = { 3, 20 }, kryt = { 1, 8 }, krytm = { 5, 35 }, tempo = { 2, 20 }, el = { 3, 12 }, ogien = { 4, 25 }, zimno = { 4, 25 }, blysk = { 4, 25 },
	hp = { 5, 40 }, armor = { 3, 20 }, os = { 5, 30 }, unik = { 1, 6 }, blok = { 2, 10 }, hpr = { 1, 3 }, res = { 2, 10 }, rogien = { 4, 20 }, rzimno = { 4, 20 }, rblysk = { 4, 20 },
	mp = { 5, 30 }, mpr = { 1, 3 }, szyb = { 3, 15 }, luck = { 3, 20 },
}
-- broń dostaje tylko obrażenia, zbroja i tarcza tylko obronę, buty także szybkość ruchu, pierścienie i amulety wszystko
local BRON = { "kryt", "krytm", "tempo", "el", "ogien", "zimno", "blysk" }
local PANC = { "hp", "armor", "os", "unik", "hpr", "res", "rogien", "rzimno", "rblysk" }
function Rz.pula(d)
	local l
	if d.typ then l = table.clone(BRON) table.insert(l, d.typ == "rozdzka" and "czar" or "atk")
	elseif d.gdzie == "pier" or d.gdzie == "amulet" then l = {} for q in Rz.ZAK do if q ~= "blok" then table.insert(l, q) end end
	else l = table.clone(PANC) if d.tarcza then table.insert(l, "blok") elseif d.gdzie == "buty" then table.insert(l, "szyb") end end
	return l
end
-- losuje jedno ulepszenie, którego przedmiot jeszcze nie ma; od = od jakiej części przedziału (0 cały, .5 górna połowa)
local function losuj(it, od)
	local l = Rz.pula(it.d)
	for _, b in it.bon do local i = table.find(l, b[1]) if i then table.remove(l, i) end end
	if it.tecz then local i = table.find(l, it.tecz[1]) if i then table.remove(l, i) end end
	if #l == 0 then return nil end
	local n = l[g:NextInteger(1, #l)]
	if it.d.gdzie == "buty" and table.find(l, "szyb") and g:NextNumber() < .3 then n = "szyb" end -- na butach szybkość ruchu wypada najczęściej
	local a, z = Rz.ZAK[n][1], Rz.ZAK[n][2]
	return { n, math.min(z, a + math.floor((z - a + 1) * (od + (1 - od) * g:NextNumber() ^ 1.5))) }
end
-- prefiks: { statystyka, wartość, od, do }; niskie wartości wypadają częściej, tak jak w sufiksach
local function losPre(p) return { p[1], math.min(p[3], p[2] + math.floor((p[3] - p[2] + 1) * g:NextNumber() ^ 1.5)), p[2], p[3] } end
-- dowolna odmiana tego rodzaju rzeczy
function Rz.odmiana(r) local l = Rz.ODM[r] return l and l[g:NextInteger(1, #l)] or r end
-- ile obrażeń żywiołem daje sam prefiks broni: { żywioł, od, do } albo nic
function Rz.zywiol(it)
	local p, d = it.pre, it.d
	if not (p and d.typ and (p[1] == "ogien" or p[1] == "zimno" or p[1] == "blysk")) then return nil end
	local b = d.cdmg or d.dmg
	return p[1], math.max(1, math.floor(b[1] * p[2] / 100 + .5)), math.max(1, math.floor(b[2] * p[2] / 100 + .5))
end
local function zmiana(it) it.jak = Rz.jakosc(#it.bon) it.wer = (it.wer or 0) + 1 end
-- dopisuje jedno losowe ulepszenie (każda statystyka najwyżej raz) i zwraca je
function Rz.ulepsz(it, od)
	if #it.bon >= Rz.MAKS then return nil end
	local b = losuj(it, od or 0)
	if not b then return nil end
	table.insert(it.bon, b) zmiana(it)
	return b
end
-- igła: wypruwa wskazane ulepszenie
function Rz.wypruj(it, i) local b = table.remove(it.bon, i) zmiana(it) return b end
-- kostka: wyrzucone oczka to liczba nowych ulepszeń, a szóstka daje pięć mocnych; wysokie wyniki są rzadkie
function Rz.oczka() local r = g:NextNumber() return r < .3 and 1 or r < .55 and 2 or r < .77 and 3 or r < .9 and 4 or r < .97 and 5 or 6 end
function Rz.rzut(it, n) it.bon = {} for _ = 1, math.min(n, 5) do Rz.ulepsz(it, n == 6 and .6 or 0) end return it.bon end
-- tęczowa włóczka: jedno ulepszenie ponad limit, zawsze z górnej połowy przedziału; raz na przedmiot
function Rz.tecza(it) it.tecz = losuj(it, .5) zmiana(it) return it.tecz end
-- włóczka chaosu, raz na przedmiot: moc chaosu, podwojenie, przetasowanie, klątwa albo pieczęć na zawsze
Rz.CH = { chaos = { 15, 40 }, wyb = { 20, 50 }, krad = { 2, 6 }, kolc = { 8, 30 }, cud = { 20, 50 } }
local CHP = { bron = { "chaos", "wyb", "krad" }, panc = { "kolc", "cud" }, bizu = { "chaos", "wyb", "krad", "kolc", "cud" } }
local KLA = { bron = { { "tempo", 8, 18 }, { "szyb", 5, 12 }, { "hp", 10, 25 } }, panc = { { "szyb", 5, 12 }, { "hp", 10, 25 }, { "unik", 2, 5 } }, bizu = { { "hp", 10, 25 }, { "mp", 8, 20 }, { "szyb", 5, 12 }, { "luck", 10, 25 } } }
function Rz.chaos(it, t)
	local r = g:NextNumber()
	t = t or r < .35 and "slot" or r < .5 and "moc" or r < .65 and "mieszanka" or r < .85 and "klatwa" or "pieczec"
	if #it.bon == 0 and (t == "moc" or t == "mieszanka") then t = "slot" end
	local rodz = it.d.typ and "bron" or (it.d.gdzie == "pier" or it.d.gdzie == "amulet") and "bizu" or "panc"
	local b
	if t == "slot" then local l = CHP[rodz] local n = l[g:NextInteger(1, #l)] b = { n, g:NextInteger(Rz.CH[n][1], Rz.CH[n][2]) }
	elseif t == "klatwa" then local q = KLA[rodz][g:NextInteger(1, #KLA[rodz])] b = { q[1], -g:NextInteger(q[2], q[3]) }
	elseif t == "moc" then b = it.bon[g:NextInteger(1, #it.bon)] b[2] *= 2 b.x2 = true
	elseif t == "mieszanka" then local n = #it.bon it.bon = {} for _ = 1, n do Rz.ulepsz(it) end end
	it.chaos = { t = t, b = (t == "slot" or t == "klatwa") and b or nil }
	zmiana(it)
	return t, b
end
local PRE = { slot = "CHAOTIC ", klatwa = "CURSED ", pieczec = "SEALED " }
function Rz.nazwa(it) return (it.chaos and PRE[it.chaos.t] or "") .. it.d.n end
-- prefiks i wszystkie sufiksy razem z tęczowym i chaosem (do liczenia statystyk)
function Rz.wszystkie(it) local l = table.clone(it.bon) table.insert(l, it.pre) table.insert(l, it.tecz) if it.chaos then table.insert(l, it.chaos.b) end return l end
-- włóczki: wlo = kolor rzadkości, którą tworzą; każda dokłada dokładnie jedno ulepszenie
local W = {}
for i, n in { [2] = "BLUE YARN", [3] = "PURPLE YARN", [4] = "GOLDEN YARN" } do W["wl" .. i] = { n = n, rodz = "Yarn", m = "klebek", kr = "wlo", jak = i, wlo = i, a = PAL["rzad" .. i], b = ({ [2] = PAL.niebj, [3] = PAL.fioletj, [4] = PAL.zlotoc })[i] } end
-- kr = co robi rzecz do kraftowania
W.igla = { n = "NEEDLE", rodz = "Tool", m = "igla", kr = "igla", jak = 6 }
W.kosc = { n = "LUCKY DICE", rodz = "Tool", m = "kosc", kr = "kosc", jak = 6 }
W.wlt = { n = "RAINBOW YARN", rodz = "Yarn", m = "klebek", kr = "tecza", jak = 7, a = PAL.papier, b = PAL.papier }
W.wlc = { n = "CHAOS YARN", rodz = "Yarn", m = "klebek", kr = "chaos", jak = 8, a = PAL.chaosc, b = PAL.chaos }
Rz.W = W
-- ile sztuk mieści się w jednym miejscu: włóczek 21, bo zwija się je po trzy, reszty 20
for _, d in W do d.stos = d.m == "klebek" and 21 or 20 end
-- której włóczki potrzebuje przedmiot z n ulepszeniami: niebieska, dwie fioletowe, dwie złote
Rz.KOLEJ = { 2, 3, 3, 4, 4 }
function Rz.pieczec(it) return it.chaos ~= nil and it.chaos.t == "pieczec" end
function Rz.potrzeba(it) return not Rz.pieczec(it) and Rz.KOLEJ[#it.bon + 1] or nil end
-- czy rzecz do kraftowania w zadziała na przedmiot it; jeśli nie, to dlaczego
function Rz.moze(it, w)
	local k = w.d.kr
	if it.d.kr then return false end
	if Rz.pieczec(it) then return false, "SEALED BY CHAOS" end
	if k == "wlo" then local t = Rz.potrzeba(it) return t == w.d.wlo, t and "NEEDS " .. W["wl" .. t].n or "FULLY UPGRADED"
	elseif k == "igla" then return #it.bon > 0, "NO UPGRADES YET"
	elseif k == "tecza" then return not it.tecz, "ALREADY HAS RAINBOW"
	elseif k == "chaos" then return not it.chaos, "ALREADY CHAOTIC" end
	return true
end

-- to samo ziarno losuje zawsze to samo (towar w sklepach)
function Rz.zZiarna(z, f)
	local byl = g
	g = Random.new(z)
	local ok, w = pcall(f, g)
	g = byl
	return assert(ok, w) and w
end
local nr = 0
-- jak = rzadkość, a dla włóczki liczba kłębków
function Rz.nowy(id, jak)
	nr += 1
	if W[id] then return { nr = nr, id = id, d = W[id], jak = W[id].jak, bon = {}, ile = jak or 1 } end
	local it = { nr = nr, id = id, d = B[id], jak = 1, bon = {}, pre = losPre(B[id].pre) }
	for _ = 1, jak == 4 and (g:NextNumber() < .3 and 5 or 4) or jak == 3 and (g:NextNumber() < .4 and 3 or 2) or jak == 2 and 1 or 0 do Rz.ulepsz(it) end
	return it
end
-- egzemplarz na pokaz: zamiast wylosowanego prefiksu karta pokaże cały przedział
function Rz.wzor(id) local it = Rz.nowy(id, 1) it.pre = nil return it end
-- przedmiot z podanymi ulepszeniami
function Rz.zrob(id, bon) local it = Rz.nowy(id) it.bon = bon it.jak = Rz.jakosc(#bon) return it end
-- łup: każdy rodzaj wypada po kolei w losowej kolejności, żeby szybko zapełnić wszystkie miejsca
local worek = {}
-- k = jak hojny jest przeciwnik (królik 1, golem 2, duży golem 6); luck gracza podnosi szansę na lepsze rzeczy
function Rz.los(k, luck)
	if #worek == 0 then for id in Rz.ODM do table.insert(worek, id) end g:Shuffle(worek) end
	k *= 1 + (luck or 0) / 100
	local r = g:NextNumber()
	return Rz.nowy(Rz.odmiana(table.remove(worek)), r < .008 * k and 4 or r < .05 * k and 3 or r < .3 * math.min(k, 2.4) and 2 or 1)
end
-- włóczki i narzędzia z pokonanego przeciwnika: ile sztuk średnio daje królik, golem i duży golem
local CO = { "wl2", "wl3", "wl4", "igla", "kosc", "wlc", "wlt" }
local WLK = { [1] = { .16, .03, .004, .012, .006, .006, .001 }, [2] = { .5, .2, .03, .08, .05, .05, .01 }, [6] = { 2, 1.2, .4, .6, .4, .5, .15 } }
function Rz.losWlo(k, luck)
	local l = {}
	for i, sz in WLK[k] do
		sz *= 1 + (luck or 0) / 100
		for _ = 1, math.floor(sz) + (g:NextNumber() < sz % 1 and 1 or 0) do table.insert(l, CO[i]) end
	end
	return l
end

-- ---------- ikony ----------
-- w oknach płaskie ikonki 2D (rysuje je narzedzia/ikony2d.py); modele 3D są na postaci i jako łup na ziemi
local dane = require(script.Parent.dane)
local IK, IKD, IKM = {}, {}, {}
function Rz.wczytajIkony(b)
	local p = 0
	for i, l in { dane.rzeczy, dane.duze, dane.male } do
		local w, h = i == 3 and 26 or 44, i == 1 and 44 or i == 2 and 134 or 26
		for _, id in l do
			local s = { col = buffer.create(w * h * 4), w = w, h = h }
			buffer.copy(s.col, 0, b, p, w * h * 4)
			p += w * h * 4
			if i == 1 then IK[id] = s elseif i == 2 then IKD[id] = s else IKM[id] = s end
		end
	end
end
function Rz.ikona(it, duza) return duza and IKD[it.id] or IK[it.id] end
-- ikona po nazwie: "u_" umiejętność, "tom1".."tom10" księga, "z_" znak; Rz.znak = mały znak statystyki
function Rz.ik(n) return IK[n] end
function Rz.znak(n) return IKM[n] end
-- ten sam przedmiot leżący na ziemi; od rzadkich w górę z obwódką w kolorze rzadkości, a legendarne i tęczowe mienią się (f = 0 albo 1)
local ZI, ZO = {}, {}
local OBW = { [2] = 1, [3] = 2, [4] = 2, [7] = 2, [8] = 2 }
function Rz.naZiemi(it, f)
	local k = it.id
	if not ZI[k] then
		local d = it.d
		local bron = d.typ ~= nil
		local o = R.model(bron and 0 or 30, d.m == "tom" and 1.15 or .8)
		if bron then MO[d.m](o:at(-.6, 0, d.typ == "luk" and .3 or .12, 70, 1, d.typ == "luk" and 0 or 88, d.typ == "luk" and 88 or 0), d) else MO[d.m](o:at(0, 0, d.tarcza and .8 or d.m == "amulet" and .2 or 0, 0, 1, d.tarcza and -20 or 0), d) end
		ZI[k] = R.duszek(o, { prog = .26, r0 = 100, r1 = 300 })
	end
	local n = OBW[it.jak]
	if not n then return ZI[k] end
	local J = Rz.JAK[it.jak]
	f = (it.jak == 4 or J.tecza) and f or 0
	k ..= it.jak .. f
	if not ZO[k] then ZO[k] = R.obwodka(ZI[it.id], R.u32(R.hx(f == 0 and J.ram or J.tecza and PAL.nieb or PAL.papier)), n) end
	return ZO[k]
end
return Rz
