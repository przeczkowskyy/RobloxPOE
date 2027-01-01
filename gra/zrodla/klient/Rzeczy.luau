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
-- wersja broni z żywiołem (d.zyw, patrz Rz.WER): ten sam model, inna jest tylko krawędź ostrza i czubek; k = krawędź, j = jaśniejszy czubek
local ZK = { ogien = { k = PAL.ogien, j = PAL.ogienj }, zimno = { k = PAL.zimno, j = PAL.zimnoj }, blysk = { k = PAL.blysk, j = PAL.blyskj } }
local BEZ = {}
local function zk(d) return d and ZK[d.zyw] or BEZ end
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
			local z = zk(d)
			w:m(0, 0, 3.4, 2, 1.1, 14.6, PAP) w:m(-.8, 0, 3.4, .7, 1.4, 14.6, z.k or STJ) w:m(0, 0, 18, 1.1, 1, 2.4, z.j or PAP)
			return
		end
		w:m(0, 0, 2.2, 6.2, 2.1, 1.7, o.j) for q = -1, 1, 2 do w:m(q * 3.3, 0, k == "ogien" and 2.6 or 1.9, 1.4, 2.3, k == "ogien" and 3 or 2.3, o.g) end
		ostrze(w, k, 3.8, 3.8, 14.6)
		return
	end
	w:m(0, 0, -2.6, 1.2, 1.2, 5, BR) w:m(0, 0, -3.6, 2, 2, 1.4, YE) w:m(0, 0, 2.2, 6.2, 2.1, 1.7, YE)
	local z = zk(d)
	w:m(0, 0, 3.8, 3.8, 1.2, 14, PAP) w:m(-1.4, 0, 3.8, 1.1, 1.4, 14, z.k or PAL.niebj) w:m(0, 0, 17.8, 2.4, 1.2, 1.5, PAP) w:m(0, 0, 19.3, 1.2, 1.2, 1.2, z.j or PAP)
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
			local z = zk(d)
			w:m(0, 0, 5, 3.4, 1.2, 21.5, PAP) w:m(0, 0, 5, 1, 1.8, 15, z.k or PAL.ziel) w:m(0, 0, 26.5, 1.8, 1.2, 2.6, z.j or PAP)
			return
		end
		w:m(0, 0, 3, 9.4, 2.3, 2, o.j) for q = -1, 1, 2 do w:m(q * 4.8, 0, k == "ogien" and 3.6 or 2.4, 1.7, 2.6, k == "ogien" and 4 or 3.2, o.g) end
		ostrze(w, k, 5, 4.8, 23.5)
		return
	end
	w:m(0, 0, -5.4, 1.5, 1.5, 8.6, RE) w:m(0, 0, -7, 2.6, 2.6, 1.8, YE) w:m(0, 0, 3, 9.4, 2.3, 2, YE)
	for q = -1, 1, 2 do w:m(q * 4.6, 0, 2.4, 1.7, 2.6, 3.2, PAL.zlotoc) end
	local z = zk(d)
	w:m(0, 0, 5, 5.2, 1.3, 20.5, STJ) w:m(-2, 0, 5, 1.2, 1.5, 20.5, z.k or PAL.niebj) w:m(0, 0, 5, 1.3, 1.9, 16, PAL.niebc)
	w:m(0, 0, 25.5, 3.6, 1.3, 1.8, STJ) w:m(0, 0, 27.3, 1.8, 1.3, 1.6, z.j or PAP)
end
-- katana: długa rękojeść z oplotem, okrągły jelec, wąskie ostrze lekko wygięte ku tyłowi
function MO.katana(w, d)
	local z = zk(d)
	w:m(0, 0, -6, 1.5, 1.5, 9, INK) for i = 0, 3 do w:m(0, 0, -5.2 + i * 2.2, 1.9, 1.9, 1, RE) end w:m(0, 0, -7, 2, 2, 1.2, YE)
	w:m(0, 0, 3, 5, 4, 1.1, YE) w:m(0, 0, 4.1, 2.6, 1.7, 1.2, PAL.zlotoc)
	local o = w:at(-.05, 0, .53)
	for i = 0, 4 do
		o:m(0, 0, 0, 2.8, 1.1, 4.8, i == 4 and PAP or STJ) o:m(-1.1, 0, 0, 1, 1.4, 4.8, z.k or PAP)
		o = o:at(0, 0, .45, 0, 1, 0, 3.6)
	end
	o:m(.3, 0, 0, 2.2, 1.1, 1.5, z.j or PAP) o:m(.7, 0, 1.5, 1.2, 1.1, 1.3, z.j or PAP)
end
-- włócznia: długi drzewiec, pod grotem czerwony chwost
function MO.wlocznia(w, d)
	local z = zk(d)
	w:m(0, 0, -11, 1.5, 1.5, 32, BR) w:m(0, 0, -12, 2, 2, 1.6, ST) for i = 0, 2 do w:m(0, 0, -2.4 + i * 1.7, 1.9, 1.9, .8, SKJ) end
	w:m(0, 0, 17.4, 3.2, 3.2, 2.4, RE) w:m(0, 0, 19.8, 2.4, 2.2, 1.7, YE)
	w:m(0, 0, 21.4, 3, 1.3, 2, STJ) w:m(0, 0, 23.2, 4.8, 1.2, 4, STJ) w:m(-1.9, 0, 23.2, 1.1, 1.5, 4, z.k or PAP) w:m(0, 0, 22, 1, 1.8, 7, z.k or PAL.niebj)
	w:m(0, 0, 27.2, 3.2, 1.2, 2.2, PAP) w:m(0, 0, 29.4, 1.6, 1.2, 2, z.j or PAP)
end
-- u = uchwyt, a = ramiona, k = okucia na końcach, p = lotki albo kolce na grzbiecie, gr = grot
local LUK = {
	lekki = { u = TE, a = STJ, k = PAL.ziel, p = PAP }, ogien = { u = INK, a = PAL.ogien, k = PAL.ogienj, p = PAL.ogienj, gr = PAL.ogien },
	zimno = { u = PAL.niebc, a = PAL.zimno, k = PAP, p = PAL.zimnoj, gr = PAL.zimnoj }, blysk = { u = PAL.blysk, a = PAL.fioletc, k = PAL.blysk, p = PAL.blysk, gr = PAL.blysk },
}
local LUKZ = { u = RE, a = SKO, k = YE }
-- kształty: b = dolna część ramienia, c = górna, kb i kc = o ile stopni się odginają, s = grubość
local KSZT = {
	krotki = { b = 4.4, c = 4, kb = 14, kc = 22, s = 1 },
	-- długi łuk: wysoki i prawie prosty, z białym oplotem na uchwycie
	dlugi = { u = PAL.zielc, a = PAL.wieko, k = SKJ, b = 6.6, c = 6.4, kb = 9, kc = 15, s = 1, o = PAP },
	-- łuk kompozytowy: krótkie grube ramiona z rogu i stali, końce odgięte w drugą stronę
	komp = { u = INK, a = PAL.czerc, k = YE, b = 5, c = 4.4, kb = 34, kc = -34, s = 1.35, p = STJ },
	-- ciężki łuk: grube ramiona z ciemnego drewna okute stalą
	ciezki = { u = INK, a = PAL.pien, k = STJ, b = 6, c = 5.4, kb = 13, kc = 18, s = 1.75, p = ST, o = PAP },
}
-- łuk: uchwyt w zerze, ramiona w górę i w dół, strzała leci w stronę -y; n = naciąg cięciwy 0..1
function MO.luk(w, d, n)
	n = n or 0
	local F = d and KSZT[d.kszt] or KSZT.krotki
	local L = d and LUK[d.ksz] or F.u and F or LUKZ
	local z, tyl, G = zk(d), 0, F.s -- tyl = gdzie jest środek cięciwy, za uchwytem
	w:m(0, 0, -2, 1 + G, 1.2 + G, 4, L.u) if F.o then for q = -1, 1, 2 do w:m(0, 0, q * 1.5 - .4, 1.3 + G, 1.5 + G, .8, F.o) end end
	for q = -1, 1, 2 do
		local r = w:at(0, 0, .2 * q, 0, 1, -q * (F.kb + 9 * n)) -- ramiona gną się ku strzelcowi (+y), uchwyt jest najbliżej celu
		r:m(0, 0, q > 0 and 0 or -F.b, 1.7 * G, 1.8 * G, F.b, L.a)
		local t = r:at(0, 0, (F.b - .2) * .1 * q, 0, 1, -q * (F.kc + 12 * n))
		t:m(0, 0, q > 0 and 0 or -F.c, 1.4 * G, 1.5 * G, F.c, L.a) t:m(0, 0, q > 0 and F.c - .4 or -F.c - .8, 1.9, 2, 1.2, z.k or L.k)
		if z.j then r:m(0, 0, q > 0 and F.b * .45 or -F.b * .45 - 1, 1.9 * G, 2 * G, 1, z.j) end
		if L.p then r:m(0, -1.5, q > 0 and 2 or -3.8, 1.1, 1.8, 1.8, L.p) t:m(0, -1.4, q > 0 and .9 or -2.6, 1.1, 2, 1.7, L.p) end
		-- cięciwa: od końca ramienia do dłoni
		local z = w.cf:PointToObjectSpace((t.cf * CFrame.new(0, 0, (F.c + .2) * .1 * q * t.k)).Position) / w.k
		tyl = z.Y + .62 * n -- puszczona cięciwa jest prosta, napięta cofa się razem z łapą
		local a = Vector3.new(0, tyl, 0)
		local v = z - a
		w:at(a.X, a.Y, a.Z, 0, 1, math.deg(math.atan2(-v.Y, v.Z))):m(0, 0, 0, .55, .55, v.Magnitude * 10, PAP)
	end
	if n > .05 then MO.strzala(w:at(0, tyl - 1.1, 0), z.k or L.gr) end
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
-- berło: gruby kij i duża kula w złotej obręczy
function MO.berlo(w, d)
	local z = zk(d)
	w:m(0, 0, -4.6, 1.7, 1.7, 13, PAL.fioletc) w:m(0, 0, -5.6, 2.4, 2.4, 1.6, YE) w:m(0, 0, 1.8, 2.3, 2.3, 1, YE) w:m(0, 0, 7.6, 3, 3, 1.4, YE)
	w:m(0, 0, 9, 4.6, 4.6, 5.4, z.k or PAL.wodaj) w:m(0, 0, 9.9, 5.6, 5.6, 3.6, z.k or PAL.wodaj) w:m(-1.2, -1.6, 11.2, 1.8, 2.8, 2, z.j or PAP)
	w:m(0, 0, 11, 6.6, 2, 1.3, YE) for q = -1, 1, 2 do w:m(q * 3.1, 0, 8.6, 1.2, 2, 5, YE) end w:m(0, 0, 14.4, 2, 2, 1.8, YE)
end
function MO.rozdzka(w, d)
	local k = d and d.ksz
	local Q = ROZ[k] or ROZZ
	w:m(0, 0, -3, 1.3, 1.3, 12, Q.a) w:m(0, 0, -3.4, 1.9, 1.9, 1.2, Q.o) w:m(0, 0, 1.6, 1.8, 1.8, 1, Q.o)
	if k == "gwiazda" then
		-- pięć ramion gwiazdy dookoła jasnego środka
		w:m(0, 0, 8.6, 2.2, 2, 1, STJ)
		for i = 0, 4 do local r = w:at(0, 0, 1.26, 0, 1, 0, i * 72) r:m(0, 0, 0, 2.6, 1.5, 3, YE) r:m(0, 0, 3, 1.3, 1.3, 1.9, YE) end
		w:m(0, 0, 11.4, 2.2, 2.1, 2.4, zk(d).k or PAP) if d.zyw then for q = -1, 1, 2 do w:m(q * 1.6, 0, 12, 1, 2.1, 1.2, zk(d).j) end end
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
	else local z = zk(d) w:at(0, 0, 1.24, 45):m(0, 0, -1.8, 2.7, 2.7, 4, z.k or Q.k) w:at(0, 0, 1.24, 45):m(0, 0, 2, 1.5, 1.5, 1.4, z.j or Q.j) end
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
local Ru = require(script.Parent.Runy) -- runy: lista, miejsca, szanse i modele
Rz.Ru = Ru
Ru.modele(MO)
require(script.Parent.Zbrojownia)(MO, zk) -- nowsze bazy: maczeta, szabla, topór, kusza, kostury, tarcze, kołczany...

-- sztylet, tasak z kuchni i młot z puszki po karmie na kiju
function MO.sztylet(w, d)
	local z = zk(d)
	w:m(0, 0, -2.4, 1.2, 1.2, 4.4, PAL.fioletc) w:m(0, 0, -3.4, 1.8, 1.8, 1.3, YE) w:m(0, 0, 2, 4.6, 1.8, 1.3, YE)
	w:m(0, 0, 3.2, 3.4, 1.1, 5, PAP) w:m(-1.2, 0, 3.2, 1, 1.3, 5, z.k or STJ) w:m(0, 0, 8.2, 2.4, 1.1, 1.8, PAP) w:m(0, 0, 10, 1.2, 1.1, 1.4, z.j or PAP) w:m(0, 0, 3.6, .8, 1.5, 4, PAL.czer)
end
function MO.tasak(w, d)
	local z = zk(d)
	w:m(0, 0, -2.8, 1.5, 1.4, 6, BR) w:m(0, 0, -3.6, 2, 1.8, 1.2, SKJ) w:m(0, 0, 3, 2.2, 1.6, 1.2, STJ)
	w:m(1.4, 0, 4, 5.8, 1, 10.4, STJ) w:m(3.9, 0, 4, 1, 1.2, 10.4, z.k or PAP) w:m(-1.2, 0, 4, .8, 1.3, 10.4, ST) w:m(-.2, 0, 12, 1.2, 1.2, 1.2, INK)
end
function MO.mlot(w, d)
	local z = zk(d)
	w:m(0, 0, -5.6, 1.5, 1.5, 22, BR) w:m(0, 0, -6.6, 2.2, 2.2, 1.4, YE) for i = 0, 2 do w:m(0, 0, -3.4 + i * 1.9, 1.9, 1.9, .9, SKJ) end
	w:m(0, 0, 14.6, 11.4, 6.6, 7, STJ) w:m(0, 0, 15.4, 8.4, 7.2, 5.4, RE) w:m(0, 0, 15, 4.4, 8, 1, STJ) w:m(0, 0, 17, 5, 7.5, 2.4, PAP) w:m(2.9, 0, 16.6, 1.2, 7.5, 3.2, PAP)
	for q = -1, 1, 2 do w:m(q * 5.6, 0, 14.2, 1, 7.4, 7.8, z.k or ST) end
end
-- ruchomy żywioł na broni w łapie: płomyki, szron albo przeskakujące iskry; od z0 do z1 wzdłuż ostrza, s = jak daleko od środka, t = czas
local OST = { xdlugi2 = { 8, 26, 3 }, xluk1 = { -8, 8, 1.6 }, miecz = { 5, 18, 2 }, dlugi = { 7, 26, 2.6 }, katana = { 7, 27, 1.6 }, wlocznia = { 22, 30, 2.2 }, sztylet = { 4, 10, 1.6 }, tasak = { 5, 14, 3 }, mlot = { 15, 21, 5 }, rozdzka = { 9, 15, 1.8 }, berlo = { 9, 15, 3 }, luk = { -8, 8, 1 },
	maczeta = { 5, 16, 3 }, szabla = { 5, 20, 2 }, gladius = { 5, 16, 3 }, mlotw = { 14, 21, 5.4 }, claymore = { 8, 26, 4.4 }, topor = { 13, 23, 6 }, kostur = { 11, 17, 2.4 }, lapka = { 9, 15, 2.6 } }
function MO.zywiol(w, d, t)
	local q, z = OST[d.m], ZK[d.zyw]
	if not q or not z then return end
	local a, l, s = q[1], q[2] - q[1], q[3]
	if d.zyw == "ogien" then
		for i = 0, 3 do local f = (t * 1.7 + i * .27) % 1 w:m((i % 2 * 2 - 1) * (s * .5 + f * 1.6), (i % 3 - 1) * .8, a + l * ((i * .31 + .1) % 1) + f * 2.4, 2.1 - 1.5 * f, 2.1 - 1.5 * f, 2.6 - 1.6 * f, f < .45 and z.j or z.k) end
	elseif d.zyw == "zimno" then
		for i = 0, 3 do local f = math.abs(math.sin(t * 2.2 + i * 1.7)) w:m((i % 2 * 2 - 1) * (s * .7 + .3), 0, a + l * (.12 + i * .25), .5 + 1.2 * f, 1.7, .5 + 1.2 * f, f > .7 and PAP or z.j) end
	else
		-- iskra zmienia miejsce kilkanaście razy na sekundę i co chwilę gaśnie
		local n = math.floor(t * 13)
		if n % 5 > 2 then return end
		local x, od = (n * 7 % 3 - 1) * s * .6, a + l * (n * 37 % 11) / 14
		for i = 0, 2 do local y = x + (i % 2 * 2 - 1) * (.8 + s * .25) w:m(y, 0, od + i * 1.5, 1.1, 2, 1.8, i == 1 and PAP or z.k) end
	end
end

-- ---------- lista ----------
-- as = ciosy na sekundę samej broni; ulepszenia "Attack Speed" liczą się od niej w procentach
-- pre = prefiks: baza ma go zawsze, a jego wartość losuje się z przedziału. Włóczki dokładają do niego sufiksy (it.bon)
-- st: liczby stałe, takie same w każdym egzemplarzu; tu siedzą wady (kary za ciężar)
-- cios = numer ruchu w Kotek.CIOSY zamiast zwykłego machnięcia: 4 = walnięcie w ziemię, 5 = pchnięcie (wąsko, ale daleko)
-- trz = "dwie": trzymana przed sobą w obu łapach; strz = co z niej leci (łuki: zamiast strzały, kostury: Czary.LOT i Modele.czar); para = do jakiej broni pasuje rzecz w drugiej łapie
local B = {
	miecz = { n = "SHORT SWORD", rodz = "One-Handed Sword", gdzie = "bron", typ = "miecz", m = "miecz", dmg = { 12, 16 }, as = 3.3, pre = { "atk", 5, 20 } },
	dlugi = { n = "LONG SWORD", rodz = "Two-Handed Sword", gdzie = "bron", typ = "miecz", dwu = true, m = "dlugi", dmg = { 27, 37 }, as = 2.4, zas = .75, pre = { "atk", 8, 30 }, st = { { "szyb", -12 } } },
	luk = { n = "SHORTBOW", rodz = "Bow", gdzie = "bron", typ = "luk", dwu = true, m = "luk", dmg = { 13, 18 }, as = 2.3, pre = { "atk", 6, 24 } },
	rozdzka = { n = "WOODEN STAFF", rodz = "Staff", gdzie = "bron", typ = "rozdzka", m = "kostur", kst = "drewno", strz = "lisc", dmg = { 3, 5 }, cdmg = { 17, 23 }, as = 2.6, pre = { "czar", 6, 24 } },
	tarczad = { n = "WOODEN SHIELD", rodz = "Shield", gdzie = "bron", tarcza = true, m = "tarcza", a = SKO, b = SKJ, armor = 6, blok = 50, pre = { "blok", 3, 14 } },
	tarczaz = { n = "IRON SHIELD", rodz = "Shield", gdzie = "bron", tarcza = true, m = "tarcza", a = NB, b = ST, armor = 14, blok = 65, pre = { "armor", 4, 18 }, st = { { "szyb", -4 } } },
	kolczan = { n = "LEATHER QUIVER", rodz = "Quiver", gdzie = "bron", para = "luk", m = "kolczan", kt = "skora", a = SKO, b = SKJ, p = { RE, PAP }, pre = { "atk", 4, 15 } },
	fokus = { n = "CRYSTAL BALL", rodz = "Focus", gdzie = "bron", para = "rozdzka", m = "kula", lz = .06, pre = { "czar", 4, 15 } },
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
-- bazy należące do jednego rodzaju; d.r = rodzaj. Ceny i szanse liczą się od rodzaju, więc liczba baz nic w nich nie zmienia
Rz.CIOSY = { miecz = 3.3, luk = 2.3, rozdzka = 2.6 } -- zwykłe ciosy na sekundę dla rodzaju broni: tyle trwają animacje przy tempie 1
Rz.ODM = {}
for id, d in B do d.r = id Rz.ODM[id] = { id } end
-- uni = archiwum przyszłych unikatów: zostaje w grze (stare zapisy muszą się wczytać), ale nie wypada, nie ma go w sklepie ani w kartonach
local function odmiana(r, q, n, pre, zm, uni)
	local d = table.clone(B[r])
	d.n, d.pre = n, pre
	for k, v in zm do d[k] = v end
	if zm.st == false then d.st = nil end
	B[r .. q] = d
	d.uni = uni
	if not uni then table.insert(Rz.ODM[r], r .. q) end
end
-- Zasada równowagi: w jednej grupie zwykłe obrażenia na sekundę są prawie takie same (jednoręczne ok. 46, dwuręczne ok. 77, łuki ok. 36, kostury ok. 51, a te z żywiołem 45), różni je rytm, zasięg, prefiks i wada
-- jednoręczne: razem z SHORT SWORD sześć
odmiana("miecz", "m", "MACHETE", { "krwaw", 10, 30 }, { m = "maczeta", rodz = "One-Handed Blade", dmg = { 13, 18 }, as = 2.8 })
odmiana("miecz", "l", "RAPIER", { "kryt", 4, 14 }, { ksz = "lekki", dmg = { 10, 14 }, as = 3.8 })
odmiana("miecz", "k", "SABRE", { "krytm", 20, 60 }, { m = "szabla", dmg = { 12, 17 }, as = 3.2 })
odmiana("miecz", "s", "DAGGER", { "tempo", 4, 16 }, { m = "sztylet", rodz = "Dagger", dmg = { 8, 11 }, as = 4.7, zas = -.2, op = "Short reach" })
odmiana("miecz", "g", "GLADIUS", { "prza", 8, 25 }, { m = "gladius", dmg = { 14, 18 }, as = 2.9 })
-- dwuręczne: razem z LONG SWORD sześć
odmiana("dlugi", "p", "SPEAR", { "kryt", 6, 20 }, { m = "wlocznia", rodz = "Two-Handed Spear", dmg = { 29, 39 }, as = 2.2, zas = 1.5, cios = 5, op = "Stabs far ahead in a line", st = { { "szyb", -10 } } })
odmiana("dlugi", "h", "WAR HAMMER", { "slam", 40, 90 }, { m = "mlotw", rodz = "Two-Handed Hammer", dmg = { 42, 57 }, as = 1.6, cios = 4, op = "Every hit slams the ground", st = { { "szyb", -20 } } })
odmiana("dlugi", "k", "KATANA", { "tempo", 6, 20 }, { m = "katana", dmg = { 20, 27 }, as = 3.3, zas = .45, st = { { "szyb", -8 } } })
odmiana("dlugi", "c", "CLAYMORE", { "krytm", 30, 90 }, { m = "claymore", dmg = { 40, 54 }, as = 1.65, zas = .8, st = { { "szyb", -18 } } })
odmiana("dlugi", "t", "BATTLE AXE", { "krwaw", 15, 40 }, { m = "topor", rodz = "Two-Handed Axe", dmg = { 33, 45 }, as = 1.9, zas = .6, st = { { "szyb", -15 } } })
-- łuki: razem z SHORTBOW sześć
odmiana("luk", "k", "COMPOSITE BOW", { "kryt", 5, 18 }, { kszt = "komp", dmg = { 14, 19 }, as = 2.2 })
odmiana("luk", "h", "HEAVY BOW", { "krytm", 30, 80 }, { kszt = "ciezki", dmg = { 25, 34 }, as = 1.25, st = { { "szyb", -8 } } })
odmiana("luk", "l", "SWIFT BOW", { "tempo", 6, 20 }, { ksz = "lekki", dmg = { 11, 15 }, as = 2.8 })
odmiana("luk", "s", "CROSSBOW", { "prza", 12, 35 }, { m = "kusza", rodz = "Crossbow", trz = "dwie", strz = "belt", dmg = { 27, 37 }, as = 1.15, op = "Bolts fly faster and farther", st = { { "szyb", -6 } } })
odmiana("luk", "a", "HAND CANNON", { "wybt", 40, 90 }, { m = "dzialko", rodz = "Cannon", trz = "dwie", strz = "kulad", dmg = { 30, 42 }, as = .95, op = "Cannonballs explode on hit", st = { { "szyb", -14 } } })
-- kostury i różdżka: razem z WOODEN STAFF sześć; zywk = kostur strzela samym żywiołem. Te biją trochę słabiej, bo podpalają, mrożą i rażą, a do tego mają wadę
odmiana("rozdzka", "g", "GEM STAFF", { "odn", 8, 24 }, { kst = "klejnot", strz = "klejnot", cdmg = { 21, 28 }, as = 2.1 })
odmiana("rozdzka", "e", "STORM STAFF", { "blysk", 12, 35 }, { kst = "blysk", strz = "iskra", zywk = "blysk", op = "Shoots pure lightning", cdmg = { 14, 19 }, as = 2.9, st = { { "mp", -10 } } })
odmiana("rozdzka", "f", "FIRE STAFF", { "ogien", 12, 35 }, { kst = "ogien", strz = "plomien", zywk = "ogien", op = "Shoots pure fire", cdmg = { 20, 28 }, as = 2, st = { { "rzimno", -10 } } })
odmiana("rozdzka", "z", "ICE STAFF", { "zimno", 12, 35 }, { kst = "zimno", strz = "sniezka", zywk = "zimno", op = "Shoots pure ice", cdmg = { 16, 23 }, as = 2.5, st = { { "rogien", -10 } } })
odmiana("rozdzka", "p", "CAT PAW WAND", { "kryc", 6, 22 }, { m = "lapka", rodz = "Wand", strz = "lapa", cdmg = { 14, 19 }, as = 3.1 })
-- tarcze: razem z WOODEN i IRON sześć
odmiana("tarczad", "m", "BUCKLER", { "unik", 3, 10 }, { m = "puklerz", armor = 4, blok = 40 })
odmiana("tarczad", "s", "MIRROR SHIELD", { "res", 5, 16 }, { m = "lustro", lz = .95, armor = 3, blok = 50 })
odmiana("tarczaz", "w", "TOWER SHIELD", { "hp", 15, 60 }, { m = "wielka", lz = .9, armor = 24, blok = 80, st = { { "szyb", -12 }, { "tempo", -8 } } })
odmiana("tarczaz", "k", "SPIKED SHIELD", { "kolc", 6, 25 }, { m = "kolczasta", lz = .95, armor = 10, blok = 55, st = { { "szyb", -4 } } })
-- kołczany: drugie miejsce przy łuku, kuszy i armatce
odmiana("kolczan", "f", "FEATHER QUIVER", { "tempo", 4, 14 }, { kt = "piora", a = TE, b = PAP, p = { PAP, PAL.wodaj } })
odmiana("kolczan", "o", "FISHBONE QUIVER", { "kryt", 3, 11 }, { kt = "osci", a = PAL.krem, b = PAL.piasekc, p = { PAP, STJ } })
odmiana("kolczan", "k", "BARBED QUIVER", { "krwaw", 8, 25 }, { kt = "kolce", a = PAL.czerc, b = ST, p = { STJ, RE } })
odmiana("kolczan", "z", "SCOUT QUIVER", { "szyb", 4, 12 }, { kt = "zwiad", a = PAL.zielc, b = SKJ, p = { PAL.zielj, PAP } })
odmiana("kolczan", "r", "RUNE QUIVER", { "el", 5, 16 }, { kt = "runy", a = PAL.fioletc, b = YE, p = { PAL.fioletj, YE } })
-- rzeczy w drugą łapę do kosturów i różdżki
odmiana("fokus", "k", "SPELLBOOK", { "mp", 12, 45 }, { m = "ksiazka", lz = .1 })
odmiana("fokus", "d", "SILVER BELL", { "tempo", 4, 14 }, { m = "dzwonek", lz = .65 })
odmiana("fokus", "c", "FISH SKULL", { "kryc", 4, 14 }, { m = "czaszka", lz = .5 })
odmiana("fokus", "l", "SPIRIT LANTERN", { "el", 5, 16 }, { m = "lampa", lz = .78 })
odmiana("fokus", "h", "HOURGLASS", { "odn", 5, 16 }, { m = "klepsydra", lz = .54 })
-- ---------- archiwum przyszłych unikatów: własny wygląd już jest, w grze jeszcze nie wypadają ----------
odmiana("miecz", "t", "CLEAVER", { "prza", 3, 15 }, { m = "tasak", rodz = "One-Handed Axe", dmg = { 17, 23 }, as = 2.4 }, true)
odmiana("dlugi", "l", "WINGED LONG SWORD", { "tempo", 1, 20 }, { ksz = "lekki", dmg = { 25, 34 }, as = 2.6 }, true)
odmiana("dlugi", "m", "CAN HAMMER", { "slam", 40, 90 }, { m = "mlot", rodz = "Two-Handed Hammer", dmg = { 42, 57 }, as = 1.6, cios = 4, op = "Every hit slams the ground", st = { { "szyb", -20 } } }, true)
odmiana("luk", "d", "LONGBOW", { "krytm", 8, 35 }, { kszt = "dlugi", dmg = { 23, 31 }, as = 1.35 }, true)
odmiana("rozdzka", "m", "MAGIC WAND", { "czar", 3, 15 }, { m = "rozdzka", rodz = "Wand", strz = "gwiazda" }, true)
odmiana("rozdzka", "l", "STAR WAND", { "kryt", 1, 20 }, { m = "rozdzka", rodz = "Wand", ksz = "gwiazda", strz = "gwiazda", cdmg = { 16, 21 }, as = 3 }, true)
odmiana("rozdzka", "k", "SCEPTER", { "czar", 3, 15 }, { m = "berlo", rodz = "Wand", strz = "gwiazda", cdmg = { 28, 38 }, as = 1.6 }, true)
odmiana("tarczad", "l", "HUNTER SHIELD", { "unik", 1, 6 }, { a = PAL.zielc, b = SKO }, true)
odmiana("tarczaz", "r", "KNIGHT SHIELD", { "res", 3, 12 }, { a = PAL.czerc, b = YE }, true)
-- bronie z żywiołem w całym ostrzu (żywioł na zwykłej broni dają wersje, Rz.WER)
for q, z in { o = { "FIRE", "ogien" }, i = { "ICE", "zimno" }, b = { "STORM", "blysk" } } do
	odmiana("miecz", q, z[1] .. " SWORD", { z[2], 5, 30 }, { ksz = z[2], dmg = { 11, 15 } }, true)
	odmiana("dlugi", q, z[1] .. " LONG SWORD", { z[2], 5, 30 }, { ksz = z[2], dmg = { 25, 34 } }, true)
	odmiana("luk", q, z[1] .. " BOW", { z[2], 5, 30 }, { ksz = z[2], dmg = { 12, 16 } }, true)
	odmiana("rozdzka", q, z[1] .. " WAND", { z[2], 5, 30 }, { m = "rozdzka", rodz = "Wand", strz = "gwiazda", ksz = z[2], cdmg = { 16, 21 } }, true)
end
-- unikaty: opisy i liczby w Unikaty.luau, wygląd w UniModele.luau, a co robią ich moce, w Moce.luau
require(script.Parent.Unikaty)(Rz, B)
require(script.Parent.UniModele)(MO, zk, B)
-- do którego mistrzostwa z drzewka należy broń: dwuręczna z młotem albo toporem, inna dwuręczna, sztylet, inna jednoręczna; łuki, kusza, armatka; różdżki, kostury żywiołów i zwykłe
local MZ = { ogien = "zar", zimno = "lod", blysk = "burza" }
function Rz.mistrz(d)
	local r = d.rodz or ""
	if d.typ == "miecz" then return d.dwu and ((r:find("Hammer") or r:find("Axe")) and "ciezka" or "dluga") or r == "Dagger" and "sztylet" or "krotka"
	elseif d.typ == "luk" then return r == "Crossbow" and "kusza" or r == "Cannon" and "armata" or "luki"
	elseif d.typ == "rozdzka" then return MZ[d.zywk] or r == "Wand" and "rozdzki" or "kostury" end
	return nil
end
-- czy dwie rzeczy mogą być razem w łapach: tarcza z jednoręczną bronią albo kosturem, kołczan z łukiem, kula czy księga z kosturem, a miecz z mieczem
function Rz.razem(a, b)
	if b.para then return a.typ == b.para end
	if a.dwu then return false end
	return b.tarcza == true or a.typ == "miecz" and b.typ == "miecz" and not b.dwu
end
-- strój myśliwego: uniki; strój rycerza: odporność na żywioły
local MYS, RYC = { a = PAL.zielc, b = SKJ, pio = true }, { a = PAL.czerc, b = YE, kita = PAP }
for r, q in { helm = { "CAP", "HELMET", 1, 6, 3, 10 }, zbroja = { "VEST", "PLATE", 2, 8, 4, 14 }, spodnie = { "PANTS", "GREAVES", 1, 6, 3, 10 }, rece = { "GLOVES", "GAUNTLETS", 1, 5, 2, 8 }, buty = { "BOOTS", "BOOTS", 1, 5, 2, 8 } } do
	odmiana(r .. "s", "l", "HUNTER " .. q[1], { "unik", q[3], q[4] }, MYS)
	odmiana(r .. "z", "r", "KNIGHT " .. q[2], { "res", q[5], q[6] }, RYC)
end
-- wersje z żywiołem: broń zachowuje swój prefiks i dostaje drugi, z obrażeniami od żywiołu, ale tyle samo traci ze zwykłych obrażeń. sz = szansa na tę wersję
-- jaka część całości to żywioł (od Rz.UDZ[1] do Rz.UDZ[2] procent), losuje się dla każdego egzemplarza. Kostury, które same są z żywiołu, wersji nie mają
Rz.WER = { pyro = { n = "OF PYROMANCY", el = "ogien", sz = .14 }, frost = { n = "OF FROST", el = "zimno", sz = .14 }, thunder = { n = "OF THUNDER", el = "blysk", sz = .14 } }
local WERL = { "pyro", "frost", "thunder" }
local ZYWN = { ogien = true, zimno = true, blysk = true }
Rz.UDZ = { 20, 60 }
-- wymagany poziom kotka: za rzadkość + za rodzaj + za wersję. Świeżo znaleziona rzecz nigdy nie wymaga dużo więcej, niż gracz ma teraz (Rz.zapas), a towar w sklepie najwyżej o "sklep" więcej
Rz.POZ = { rzad = { 1, 4, 8, 12, [15] = 14 }, rodz = { dlugi = 2, tarczaz = 2, helmz = 2, zbrojaz = 3, spodniez = 2, recez = 2, butyz = 2, amur = 1, amus = 1 }, wersja = 1, sklep = 3 }
function Rz.zapas(lv) return math.clamp((lv - 2) // 2, 0, 3) end
Rz.poz = 1 -- poziom kotka, wpisuje go Postac.licz
function Rz.poziom(it) return Rz.POZ.rzad[it.jak] + (Rz.POZ.rodz[it.d.r] or 0) + (it.wers and Rz.POZ.wersja or 0) end
-- wymagane cechy: jaka część pełnego wymagania (8 + 2 na poziom przedmiotu) przypada na którą cechę. Najpierw rodzaj rzeczy, niżej wyjątki dla pojedynczych odmian
-- rzecz na 1. poziom i biżuteria nie wymagają niczego. Liczby to nasza propozycja
local OBA = .65
local WY = {
	miecz = { str = 1 }, dlugi = { str = 1 }, luk = { dex = 1 }, rozdzka = { int = 1 }, tarczad = { str = OBA, int = OBA }, tarczaz = { str = 1 }, kolczan = { dex = 1 }, fokus = { int = 1 },
	helms = { int = .8 }, zbrojas = { int = .8 }, spodnies = { int = .8 }, reces = { int = .8 }, butys = { dex = .8 }, helmz = { str = 1 }, zbrojaz = { str = 1 }, spodniez = { str = 1 }, recez = { str = 1 }, butyz = { str = 1 },
}
local WYO = {
	mieczl = { dex = 1 }, mieczs = { dex = 1 }, mieczk = { str = OBA, dex = OBA }, dlugip = { str = OBA, dex = OBA }, dlugik = { str = OBA, dex = OBA }, luks = { str = OBA, dex = OBA }, luka = { str = OBA, dex = OBA },
	tarczadm = { dex = 1 }, tarczads = { int = 1 }, xmiecz1 = { dex = 1 },
}
for _, r in { "helm", "zbroja", "spodnie", "rece", "buty" } do WYO[r .. "sl"] = { dex = 1 } WYO[r .. "zr"] = { str = OBA, int = OBA } end -- strój myśliwego i rycerza
Rz.CECHY = { "str", "dex", "int" }
Rz.CNAZ = { str = "STRENGTH", dex = "DEXTERITY", int = "INTELLIGENCE" }
-- lista { cecha, ile }; it.wym mają rzeczy zrobione, odkąd są cechy: starsze z zapisów gracz nosi bez wymagań
function Rz.wymaga(it)
	local w = {}
	local q = it.wym and (it.lv or 1) > 1 and (WYO[it.id] or WY[it.d.r])
	if q then for _, k in Rz.CECHY do if q[k] then table.insert(w, { k, math.floor((8 + 2 * it.lv) * q[k] + .5) }) end end end
	return w
end
for _, l in Rz.ODM do table.sort(l) end -- stała kolejność, żeby towar z ziarna był u każdego ten sam
Rz.B = B
Rz.NAZ = {
	hp = "Health", mp = "Mana", atk = "% Attack Damage", czar = "% Spell Damage", kryt = "% Crit Chance", krytm = "% Crit Damage", tempo = "% Attack Speed", szyb = "% Movement Speed",
	armor = " Armor", blok = "% Block", os = " Energy Shield", hpr = " Health / sec", mpr = " Mana / sec", unik = "% Dodge Chance", luck = "% Luck",
	el = "% Elemental Damage", ogien = "% Fire Damage", zimno = "% Cold Damage", blysk = "% Lightning Damage",
	-- to samo, ale dodaje liczbę, a nie procent (Rz.PLUS)
	atkp = " Attack Damage", czarp = " Spell Damage", ogienp = " Fire Damage", zimnop = " Cold Damage", blyskp = " Lightning Damage",
	res = "% to all Resistances", rogien = "% Fire Resistance", rzimno = "% Cold Resistance", rblysk = "% Lightning Resistance",
	-- tylko z drzewka
	umd = "% Skill Damage", odn = "% Cooldown Speed", podp = "% Burning Damage", roz = "% Shatter Damage", por = "% Shock Damage", zl = "% Gold Found", prz = "% Elemental Penetration", prza = "% Armor Penetration", nogien = "% Ignite Buildup", nzimno = "% Freeze Buildup", nblysk = "% Shock Buildup",
	-- z włóczki chaosu
	-- prefiksy broni: krwawienie, krytyki czarów, wstrząs młota i wybuch kuli z armatki
	-- cechy (każda daje coś sama i wymagają ich przedmioty) oraz celność zwykłych ciosów
	str = " Strength", dex = " Dexterity", int = " Intelligence", cel = "% Accuracy",
	krwaw = "% Bleed Chance", kryc = "% Spell Crit Chance", slam = "% Ground Slam Damage", wybt = "% Explosion Damage",
	chaos = "% Chaos Damage", wyb = "% Death Explosion", krad = "% Life Steal", kolc = " Thorns", cud = "% to Cheat Death",
}
-- dodawane obrażenia są przedziałem, a nie stałą liczbą: z wylosowanej wartości v wychodzi od i do, średnio dalej v. ROZ = od jakiej części v zaczyna się przedział; prąd ma największy rozrzut, zimno najmniejszy
Rz.ROZ = { atkp = .7, czarp = .7, ogienp = .6, zimnop = .8, blyskp = .25 }
function Rz.widly(k, v) local lo = math.max(1, math.floor(v * Rz.ROZ[k])) return lo, math.max(lo + 1, 2 * v - lo) end
function Rz.opis(k, v)
	local n = Rz.NAZ[k]
	if Rz.ROZ[k] then local a, b = Rz.widly(k, v) return `+{a}-{b}{n}` end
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
	-- włóczki stylów (kolejność jak w Rz.STYL)
	{ n = "Style", c = PAL.ogienj, tlo = PAL.tlozw, ram = PAL.ogien, pas = PAL.ogienc }, { n = "Style", c = PAL.zimnoj, tlo = PAL.tlomag, ram = PAL.zimno, pas = PAL.zimnoc }, { n = "Style", c = PAL.blyskj, tlo = PAL.tlorz, ram = PAL.blysk, pas = PAL.blyskc },
	{ n = "Style", c = PAL.zielj, tlo = PAL.tlozw, ram = PAL.ziel, pas = PAL.zielc }, { n = "Style", c = PAL.wodaj, tlo = PAL.tlozw, ram = PAL.rzad5, pas = PAL.pasekc }, { n = "Style", c = PAL.stalj, tlo = PAL.tlomag, ram = PAL.stal, pas = PAL.sarmor },
	-- unikaty (Unikaty.luau): gotowe rzeczy z własną mocą, bez ulepszania
	{ n = "Unique", c = PAL.unikj, tlo = PAL.uniktlo, ram = PAL.unik, pas = PAL.unikc },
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
	str = { 3, 15 }, dex = { 3, 15 }, int = { 3, 15 },
	atkp = { 1, 3 }, czarp = { 1, 3 }, ogienp = { 1, 3 }, zimnop = { 1, 3 }, blyskp = { 1, 3 },
}
-- ulepszenia, które dodają liczbę: klucz = to samo w procentach (wspólna barwa napisu, ikonka ma plusik)
Rz.PLUS = { atkp = "atk", czarp = "czar", ogienp = "ogien", zimnop = "zimno", blyskp = "blysk" }
-- czy to ulepszenie należy do samej broni: podnosi jej własne obrażenia, co widać na karcie. Na kołczanie, kuli czy pierścieniu działa na cały cios kotka
function Rz.wlasna(d, n)
	if not d.typ then return false end
	if n == "atk" or n == "atkp" then return d.cdmg == nil elseif n == "czar" or n == "czarp" then return d.cdmg ~= nil end
	return Rz.PLUS[n] ~= nil
end
-- przedział, z którego losuje się ulepszenie n na tej rzeczy. Dodawana liczba zależy od siły broni: claymore dostaje więcej niż sztylet
function Rz.zakres(d, n)
	if not Rz.wlasna(d, n) then return Rz.ZAK[n] end
	if not Rz.PLUS[n] then return { 6, 24 } end
	local b = d.cdmg or d.dmg
	local s = (b[1] + b[2]) / 2
	return { math.max(1, math.floor(.05 * s + .5)), math.max(3, math.ceil(.24 * s)) }
end
-- cechy (str, dex, int) mogą wypaść na wszystkim; poza nimi broń dostaje tylko obrażenia, zbroja i tarcza tylko obronę, buty także szybkość ruchu, pierścienie i amulety wszystko
local BRON = { "kryt", "krytm", "tempo", "el", "ogien", "zimno", "blysk", "ogienp", "zimnop", "blyskp", "str", "dex", "int" }
local PANC = { "hp", "armor", "os", "unik", "hpr", "res", "rogien", "rzimno", "rblysk", "str", "dex", "int" }
-- broń i to, co się do niej dokłada (kołczan, kula...): dostają te same ulepszenia
function Rz.zBroni(d) return d.typ ~= nil or d.para ~= nil end
function Rz.pula(d)
	local l
	if Rz.zBroni(d) then l = table.clone(BRON) local n = (d.typ or d.para) == "rozdzka" and "czar" or "atk" table.insert(l, n) table.insert(l, n .. "p")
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
	local q = Rz.zakres(it.d, n)
	local a, z = q[1], q[2]
	return { n, math.min(z, a + math.floor((z - a + 1) * (od + (1 - od) * g:NextNumber() ^ 1.5))) }
end
-- prefiks: { statystyka, wartość, od, do }; niskie wartości wypadają częściej, tak jak w sufiksach
local function losPre(p) return { p[1], math.min(p[3], p[2] + math.floor((p[3] - p[2] + 1) * g:NextNumber() ^ 1.5)), p[2], p[3] } end
-- dowolna odmiana tego rodzaju rzeczy
function Rz.odmiana(r) local l = Rz.ODM[r] return l and l[g:NextInteger(1, #l)] or r end
-- żywioł wersji tej broni ("ogien", "zimno", "blysk") albo nic
function Rz.wersEl(it) local w = Rz.WER[it.wers] return w and w.el end
-- z broni robi podaną wersję; jaka część obrażeń jest żywiołem, zapisuje się w drugim prefiksie (it.pre2) jako procent zwykłych obrażeń (tak samo liczą się zwykłe ulepszenia żywiołu)
local function proc(u) return math.floor(100 * u / (100 - u) + .5) end
function Rz.wersja(it, w) it.wers, it.pre2 = w, { Rz.WER[w].el, proc(g:NextInteger(Rz.UDZ[1], Rz.UDZ[2])), proc(Rz.UDZ[1]), proc(Rz.UDZ[2]) } end
local function losWer(it)
	if ZYWN[it.d.pre[1]] then return end
	local r = g:NextNumber()
	for _, w in WERL do r -= Rz.WER[w].sz if r < 0 then Rz.wersja(it, w) return end end
end
-- jaki procent wszystkich obrażeń broni to żywioł, p = procent zwykłych obrażeń
function Rz.udzial(p) return math.floor(100 * p / (100 + p) + .5) end
-- suma wszystkich ulepszeń jednego rodzaju na tej rzeczy
function Rz.suma(it, n) local v = 0 for _, b in Rz.wszystkie(it) do if b[1] == n then v += b[2] end end return v end
-- to samo dla dodawanych obrażeń (n = "ogienp" i podobne): od, do
function Rz.sumaP(it, n) local lo, hi = 0, 0 for _, b in Rz.wszystkie(it) do if b[1] == n then local a, z = Rz.widly(n, b[2]) lo += a hi += z end end return lo, hi end
-- dodawane obrażenia rzeczy, która sama nie zadaje ciosów (pierścień, kołczan...): { { "ogienp", od, do }, ... }
function Rz.plusy(it) local l = {} for _, n in { "atkp", "czarp", "ogienp", "zimnop", "blyskp" } do local a, z = Rz.sumaP(it, n) if z > 0 then table.insert(l, { n, a, z }) end end return l end
-- obrażenia tego egzemplarza { od, do } razem z jego własnymi ulepszeniami: najpierw dodawane liczby, potem procenty; k = "dmg" albo "cdmg" (czary kostura)
function Rz.sila(it, k)
	local d = it.d
	local b = d[k]
	if not b then return nil end
	local m = Rz.wersEl(it) and 1 / (1 + it.pre2[2] / 100) or 1 -- wersja z żywiołem oddaje mu część zwykłych obrażeń
	local plus, plusD = 0, 0 -- do dolnej i do górnej granicy
	if (k == "cdmg") == (d.cdmg ~= nil) then
		local n = k == "cdmg" and "czar" or "atk"
		plus, plusD = Rz.sumaP(it, n .. "p")
		if d.zywk then local a, z = Rz.sumaP(it, d.zywk .. "p") plus += a plusD += z end -- kostur z żywiołem strzela tylko nim, więc jego liczby wchodzą od razu tutaj
		m *= 1 + Rz.suma(it, n) / 100
	end
	return { math.max(1, math.floor((b[1] + plus) * m + .5)), math.max(1, math.floor((b[2] + plusD) * m + .5)) }
end
local function razy(q, p, a, z) return { math.max(1, math.floor(q[1] * p + a + .5)), math.max(1, math.floor(q[2] * p + z + .5)) } end
-- co ta broń zadaje jednym ciosem (na kartę i do porównań): gl = główne obrażenia, zy = { { żywioł, od, do }, ... }, ns = razem na sekundę
function Rz.cios(it)
	local d, zy = it.d, {}
	local gl = Rz.sila(it, d.cdmg and "cdmg" or "dmg")
	if d.zywk then gl = razy(gl, 1 + (Rz.suma(it, d.zywk) + Rz.suma(it, "el")) / 100, 0, 0) end
	local s = gl[1] + gl[2]
	for _, e in { "ogien", "zimno", "blysk", "el", "chaos" } do
		if e ~= d.zywk and not (d.zywk and e == "el") then
			local p = Rz.suma(it, e) + (Rz.wersEl(it) == e and it.pre2[2] or 0)
			local a, z = 0, 0
			if Rz.ROZ[e .. "p"] then a, z = Rz.sumaP(it, e .. "p") end
			if p > 0 or z > 0 then local q = razy(gl, p / 100, a, z) table.insert(zy, { e, q[1], q[2] }) s += q[1] + q[2] end
		end
	end
	local as = d.as * math.max(.4, 1 + Rz.suma(it, "tempo") / 100)
	return { gl = gl, zy = zy, as = as, ns = s / 2 * as * (d.razy or 1) }
end
local function zmiana(it) it.jak = it.d.unik and Rz.UNI or Rz.jakosc(#it.bon) it.wer = (it.wer or 0) + 1 end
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
	local gm, gx = Ru.maks(it.d)
	t = t or r < .13 and "gniazdo" or r < .35 and "slot" or r < .5 and "moc" or r < .65 and "mieszanka" or r < .85 and "klatwa" or "pieczec"
	if t == "gniazdo" and gx <= gm then t = "slot" end -- dodatkowe miejsce na runę tylko tam, gdzie chaos może je dać
	if #it.bon == 0 and (t == "moc" or t == "mieszanka") then t = "slot" end
	local rodz = Rz.zBroni(it.d) and "bron" or (it.d.gdzie == "pier" or it.d.gdzie == "amulet") and "bizu" or "panc"
	local b
	if t == "slot" then local l = CHP[rodz] local n = l[g:NextInteger(1, #l)] b = { n, g:NextInteger(Rz.CH[n][1], Rz.CH[n][2]) }
	elseif t == "klatwa" then local q = KLA[rodz][g:NextInteger(1, #KLA[rodz])] b = { q[1], -g:NextInteger(q[2], q[3]) }
	elseif t == "moc" then b = it.bon[g:NextInteger(1, #it.bon)] b[2] *= 2 b.x2 = true
	elseif t == "mieszanka" then local n = #it.bon it.bon = {} for _ = 1, n do Rz.ulepsz(it) end end
	it.chaos = { t = t, b = (t == "slot" or t == "klatwa") and b or nil }
	if t == "gniazdo" then Ru.gniazdo(it) end
	zmiana(it)
	return t, b
end
local PRE = { slot = "CHAOTIC ", gniazdo = "CHAOTIC ", klatwa = "CURSED ", pieczec = "SEALED " }
-- dwa = końcówka wersji w drugim wierszu (na karcie)
function Rz.nazwa(it, dwa) local w = Rz.WER[it.wers] return (it.chaos and PRE[it.chaos.t] or "") .. it.d.n .. (w and (dwa and "\n" or " ") .. w.n or "") end
-- runa wchodzi w przedmiot (nr = miejsce, gdy wszystkie zajęte) albo otwieracz robi na nią miejsce
function Rz.runa(it, id, nr) local b = Ru.wloz(it, id, nr) zmiana(it) return b end
function Rz.gniazdo(it) local n = Ru.gniazdo(it) zmiana(it) return n end
-- prefiks i wszystkie sufiksy razem z tęczowym, chaosem i runami (do liczenia statystyk); żywioł wersji (it.pre2) liczy osobno Postac.licz, bo należy do samej broni
function Rz.wszystkie(it) local l = table.clone(it.bon) table.insert(l, it.pre) table.insert(l, it.tecz) if it.chaos then table.insert(l, it.chaos.b) end for _, b in Ru.premie(it) do table.insert(l, b) end return l end
-- włóczki: wlo = kolor rzadkości, którą tworzą; każda dokłada dokładnie jedno ulepszenie
local W = {}
for i, n in { [2] = "BLUE YARN", [3] = "PURPLE YARN", [4] = "GOLDEN YARN" } do W["wl" .. i] = { n = n, rodz = "Yarn", m = "klebek", kr = "wlo", jak = i, wlo = i, a = PAL["rzad" .. i], b = ({ [2] = PAL.niebj, [3] = PAL.fioletj, [4] = PAL.zlotoc })[i] } end
-- kr = co robi rzecz do kraftowania
W.igla = { n = "NEEDLE", rodz = "Tool", m = "igla", kr = "igla", jak = 6 }
W.kosc = { n = "LUCKY DICE", rodz = "Tool", m = "kosc", kr = "kosc", jak = 6 }
W.wlt = { n = "RAINBOW YARN", rodz = "Yarn", m = "klebek", kr = "tecza", jak = 7, a = PAL.papier, b = PAL.papier }
W.wlc = { n = "CHAOS YARN", rodz = "Yarn", m = "klebek", kr = "chaos", jak = 8, a = PAL.chaosc, b = PAL.chaos }
-- włóczki stylów: gracz wie, co dostanie. Pasują na każdym kroku ulepszania i podnoszą rzadkość jak zwykłe, ale na przedmiot wchodzą najwyżej dwie
-- bron / panc / bizu = z czego dają ulepszenie (pierwsze, którego przedmiot jeszcze nie ma)
Rz.STYL = { "wso", "wsz", "wsb", "wsl", "wsw", "wst" }
Rz.MAKSST = 2
for i, q in {
	{ "EMBER YARN", "ogien", "ogienj", { "ogien" }, { "rogien" }, { "ogien", "rogien" } }, { "FROST YARN", "zimno", "zimnoj", { "zimno" }, { "rzimno" }, { "zimno", "rzimno" } }, { "STORM YARN", "blysk", "blyskj", { "blysk" }, { "rblysk" }, { "blysk", "rblysk" } },
	{ "LUCKY YARN", "ziel", "zielj", { "luck" }, { "luck" }, { "luck" } }, { "SWIFT YARN", "rzad5", "wodaj", { "tempo", "kryt" }, { "unik" }, { "tempo", "szyb" } }, { "IRON YARN", "stal", "papier", { "atk", "krytm" }, { "armor", "hp" }, { "hp", "armor" } },
} do W[Rz.STYL[i]] = { n = q[1], rodz = "Style yarn", m = "klebek", kr = "styl", jak = 8 + i, a = PAL[q[2]], b = PAL[q[3]], bron = q[4], panc = q[5], bizu = q[6] } end
Ru.wpisz(W)
Rz.W = W
-- ile sztuk mieści się w jednym miejscu: włóczek 21, bo zwija się je po trzy, reszty 20
for i, d in W do d.id = i d.stos = (d.m == "klebek" or d.kr == "runa") and 21 or 20 end
-- w co zwijają się trzy takie same włóczki albo runy; ładnie = "Claw Charm II" zamiast wielkich liter
function Rz.lepsza(d) return d.lep or d.wlo and d.wlo < 4 and "wl" .. d.wlo + 1 or nil end
function Rz.ladnie(t) return (t:lower():gsub("%f[%a]%a", string.upper):gsub(" Iii$", " III"):gsub(" Ii$", " II")) end
-- której włóczki potrzebuje przedmiot z n ulepszeniami: niebieska, dwie fioletowe, dwie złote
Rz.KOLEJ = { 2, 3, 3, 4, 4 }
function Rz.pieczec(it) return it.chaos ~= nil and it.chaos.t == "pieczec" end
function Rz.potrzeba(it) return not it.d.unik and not Rz.pieczec(it) and Rz.KOLEJ[#it.bon + 1] or nil end
-- jakie ulepszenie da ta włóczka stylu temu przedmiotowi (nil = już je ma)
function Rz.stylCo(it, d)
	local r = it.d
	local l = Rz.zBroni(r) and d.bron or (r.gdzie == "pier" or r.gdzie == "amulet") and d.bizu or d.panc
	if r.gdzie == "buty" and d == W.wsw then l = { "szyb", "unik" } end
	for _, n in l do
		if n == "atk" and (r.typ or r.para) == "rozdzka" then n = "czar" end
		local ma = it.tecz and it.tecz[1] == n
		for _, b in it.bon do ma = ma or b[1] == n end
		if not ma then return n end
	end
	return nil
end
function Rz.ileStyl(it) local n = 0 for _, b in it.bon do if b.styl then n += 1 end end return n end
-- dopisuje pewne ulepszenie; najsłabsze wartości nie wypadają, bo ta włóczka jest rzadka
function Rz.styl(it, d)
	local n = Rz.stylCo(it, d)
	local q = Rz.zakres(it.d, n)
	local a, z = q[1], q[2]
	local b = { n, math.min(z, a + math.floor((z - a + 1) * (.3 + .7 * g:NextNumber() ^ 1.3))), styl = true }
	table.insert(it.bon, b) zmiana(it)
	return b
end
-- czy rzecz do kraftowania w zadziała na przedmiot it; jeśli nie, to dlaczego
function Rz.moze(it, w)
	local k = w.d.kr
	if it.d.kr then return false end
	if k == "runa" or k == "gniazdo" then return Ru.moze(it, w) end
	if it.d.unik then return false, "UNIQUES CANNOT BE UPGRADED" end
	if Rz.pieczec(it) then return false, "SEALED BY CHAOS" end
	if k == "wlo" then local t = Rz.potrzeba(it) return t == w.d.wlo, t and "NEEDS " .. W["wl" .. t].n or "FULLY UPGRADED"
	elseif k == "styl" then
		if not Rz.potrzeba(it) then return false, "FULLY UPGRADED" end
		if Rz.ileStyl(it) >= Rz.MAKSST then return false, "ONLY 2 STYLE UPGRADES" end
		return Rz.stylCo(it, w.d) ~= nil, "ALREADY HAS IT"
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
-- jak = rzadkość, a dla włóczki liczba kłębków; bez niej przedmiot jest całkiem zwykły (broń na start), z nią broń może być jedną z wersji
function Rz.nowy(id, jak)
	nr += 1
	if W[id] then return { nr = nr, id = id, d = W[id], jak = W[id].jak, bon = {}, ile = jak or 1 } end
	local it = { nr = nr, id = id, d = B[id], jak = 1, wym = true, bon = {}, pre = losPre(B[id].pre) }
	if it.d.unik then
		-- unikat: stały zestaw statystyk, losuje się tylko ich siła
		for i = 2, #it.d.sta do it.bon[i - 1] = losPre(it.d.sta[i]) end
		it.jak = Rz.UNI it.lv = math.min(Rz.poziom(it), Rz.poz + Rz.zapas(Rz.poz))
		return it
	end
	for _ = 1, jak == 4 and (g:NextNumber() < .3 and 5 or 4) or jak == 3 and (g:NextNumber() < .4 and 3 or 2) or jak == 2 and 1 or 0 do Rz.ulepsz(it) end
	if jak and it.d.typ and not it.d.uni then losWer(it) end
	if jak then Ru.losGn(g, it) end
	it.lv = math.min(Rz.poziom(it), Rz.poz + Rz.zapas(Rz.poz)) -- zapisane w przedmiocie: późniejsze ulepszenia włóczką nie podnoszą wymagania
	return it
end
-- losowy unikat; nie = te, których teraz nie chcemy (np. już leżą w sklepie)
function Rz.losUnik(nie)
	local l = {}
	for _, id in Rz.UNIL do if not (nie and nie[id]) then table.insert(l, id) end end
	return Rz.nowy(l[g:NextInteger(1, #l)])
end
-- egzemplarz na pokaz: zamiast wylosowanego prefiksu karta pokaże cały przedział
function Rz.wzor(id) local it = Rz.nowy(id, 1) it.pre, it.pre2, it.wers, it.lv, it.gn = nil, nil, nil, nil, nil return it end
-- przedmiot z podanymi ulepszeniami
function Rz.zrob(id, bon) local it = Rz.nowy(id) it.bon = bon it.jak = Rz.jakosc(#bon) return it end
-- szanse na łup z jednego potwora: rzecz ze słabego i z silnego, dodatkowa rzecz z talentu TREASURE, tom ze słabego i z silnego
-- na całą mapę (80-100 potworów) wychodzi kilka rzeczy, kilka włóczek i jeden albo dwa tomy, do tego boss i skarby (propozycja)
Rz.SZ = { slaby = .025, silny = .06, skarb = .08, tomL = .008, tomS = .02 }
-- łup: każdy rodzaj wypada po kolei w losowej kolejności, żeby szybko zapełnić wszystkie miejsca
local worek = {}
-- k = jak hojny jest przeciwnik (królik 1, golem 2, duży golem 6); luck gracza podnosi szansę na lepsze rzeczy
function Rz.los(k, luck)
	if #worek == 0 then for id in Rz.ODM do table.insert(worek, id) end g:Shuffle(worek) end
	k *= 1 + (luck or 0) / 100
	local r = g:NextNumber()
	return Rz.nowy(Rz.odmiana(table.remove(worek)), r < .01 * k and 4 or r < .065 * k and 3 or r < .36 * math.min(k, 2.4) and 2 or 1)
end
-- włóczki i narzędzia z pokonanego przeciwnika: ile sztuk średnio daje królik, golem i duży golem
-- ostatnia liczba to dowolna włóczka stylu: wypada parę razy rzadziej niż losowa
local CO = { "wl2", "wl3", "wl4", "igla", "kosc", "wlc", "wlt", "styl" }
local WLK = { [1] = { .012, .003, .0005, .0012, .0008, .0005, 0, .0006 }, [2] = { .03, .012, .003, .006, .004, .003, .0006, .004 }, [6] = { .7, .35, .12, .15, .1, .12, .03, .2 } }
-- pewna runa (wielki skarb)
function Rz.losRuna(k) return Rz.nowy(Ru.los(g, k, Rz.poz), 1) end
function Rz.losWlo(k, luck)
	local l = {}
	for i, sz in WLK[k] or WLK[k >= 5 and 6 or k >= 2 and 2 or 1] do
		sz *= 1 + (luck or 0) / 100
		for _ = 1, math.floor(sz) + (g:NextNumber() < sz % 1 and 1 or 0) do table.insert(l, CO[i] == "styl" and Rz.STYL[g:NextInteger(1, #Rz.STYL)] or CO[i]) end
	end
	for _, id in Ru.lup(g, k >= 5 and 3 or k >= 2 and 2 or 1, luck, Rz.poz) do table.insert(l, id) end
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
-- wersja z żywiołem: opis z d.zyw, żeby modele wiedziały, jaką barwę dać krawędzi (zwykła broń = jej opis)
local WY = {}
local function zEl(id, d, el)
	if not el then return d end
	local k = id .. ":" .. el
	if not WY[k] then WY[k] = table.clone(d) WY[k].zyw = el end
	return WY[k]
end
-- barwa cięcia (Rysik: PASY): żywioł broni, a gdy go nie ma, własna barwa tej broni; zwykły miecz tnie na szaro
local SMUGA = { dlugi = "dlugi", dlugil = "dlugi", mieczm = "maczeta", mieczl = "rapier", mieczk = "szabla", mieczs = "sztylet", mieczg = "gladius", mieczt = "tasak", dlugik = "katana", dlugic = "claymore", dlugit = "topor", xmiecz1 = "srebro", xmiecz2 = "tasak" }
for id, k in SMUGA do B[id].sm = k end
function Rz.smuga(d) return d and (d.zyw or (d.ksz == "ogien" or d.ksz == "zimno" or d.ksz == "blysk") and d.ksz or d.sm) or "zwykle" end
-- broń z zawieszonymi runami: opis z d.runy, rysuje je Kotek
local function zRun(id, el, d, s)
	local l = s and Ru.zLiter(s)
	if not l then return d end
	local k = `{id}:{el or ""}:{s}`
	if not WY[k] then WY[k] = table.clone(d) WY[k].runy = l end
	return WY[k]
end
function Rz.wyglad(it) local el = Rz.wersEl(it) return zRun(it.id, el, zEl(it.id, it.d, el), Ru.litery(it)) end
-- wspólna gra: wygląd rzeczy idzie do innych graczy jako „id” albo „id:żywioł”
function Rz.wNapis(it) local el, s = Rz.wersEl(it), Ru.litery(it) return s and `{it.id}:{el or ""}:{s}` or el and it.id .. ":" .. el or it.id end
function Rz.zNapisu(n)
	local q = tostring(n):split(":")
	local d = B[q[1]]
	local el = (q[2] == "ogien" or q[2] == "zimno" or q[2] == "blysk") and q[2] or nil
	return d and zRun(q[1], el, zEl(q[1], d, el), d.typ and q[3] or nil)
end
-- ikonka takiej wersji: ten sam rysunek, tylko krawędź jasnego metalu (a u różdżek kryształ) dostaje barwę żywiołu
local IKZ = {}
local function ikonaZ(s, it, el)
	local k = it.id .. el .. s.h
	if IKZ[k] then return IKZ[k] end
	local d = { col = buffer.create(s.w * s.h * 4), w = s.w, h = s.h }
	buffer.copy(d.col, 0, s.col)
	local roz = it.d.typ == "rozdzka"
	local J, K_ = R.hx(ZK[el].j), R.hx(ZK[el].k)
	-- jasność piksela, jeśli to metal albo papier (u różdżek także kolorowy kryształ), inaczej nic
	local function metal(x, y)
		if x < 0 or y < 0 then return nil end
		local i = (y * s.w + x) * 4
		local r, g_, b, a = buffer.readu8(s.col, i), buffer.readu8(s.col, i + 1), buffer.readu8(s.col, i + 2), buffer.readu8(s.col, i + 3)
		local mi, ma = math.min(r, g_, b), math.max(r, g_, b)
		if a == 0 or mi < 95 or not (ma - mi < 45 or roz and b >= r) then return nil end
		return (r + g_ + b) / 765
	end
	for y = 0, roz and s.h // 2 or s.h - 1 do
		for x = 0, s.w - 1 do
			local l = metal(x, y)
			if l and (roz or not metal(x - 3, y) or not metal(x, y - 3)) then buffer.writeu32(d.col, (y * s.w + x) * 4, R.u32(R.mix(K_, J, math.clamp(l * 2.6 - 1.7, 0, 1)))) end
		end
	end
	IKZ[k] = d
	return d
end
function Rz.ikona(it, duza)
	local s, el = duza and IKD[it.id] or IK[it.id], Rz.wersEl(it)
	return el and s and ikonaZ(s, it, el) or s
end
-- ikona po nazwie: "u_" umiejętność, "tom1".."tom10" księga, "z_" znak; Rz.znak = mały znak statystyki
function Rz.ik(n) return IK[n] end
function Rz.znak(n) return IKM[n] end
-- ten sam przedmiot leżący na ziemi; od rzadkich w górę z obwódką w kolorze rzadkości, a legendarne i tęczowe mienią się (f = 0 albo 1)
local ZI, ZO = {}, {}
local OBW = { [2] = 1, [3] = 2, [4] = 2, [7] = 2, [8] = 2, [15] = 2 }
function Rz.naZiemi(it, f)
	local id = it.id .. (Rz.wersEl(it) or "")
	local k = id
	if not ZI[k] then
		local d = Rz.wyglad(it)
		local bron = d.typ ~= nil
		local o = R.model(bron and 0 or 30, d.m == "tom" and 1.15 or .8)
		if d.trz then MO[d.m](o:at(0, 0, .55, 62), d)
		elseif bron then MO[d.m](o:at(-.6, 0, d.typ == "luk" and .3 or .12, 70, 1, d.typ == "luk" and 0 or 88, d.typ == "luk" and 88 or 0), d)
		elseif d.para == "luk" then MO[d.m](o:at(.3, 0, .24, 50, 1, 86), d)
		else MO[d.m](o:at(0, 0, d.lz or d.tarcza and .8 or d.m == "amulet" and .2 or 0, 0, 1, d.tarcza and -20 or 0), d) end
		ZI[k] = R.duszek(o, { prog = .26, r0 = 100, r1 = 300 })
	end
	local n = OBW[it.jak]
	if not n then return ZI[k] end
	local J = Rz.JAK[it.jak]
	f = (it.jak == 4 or it.jak == Rz.UNI or J.tecza) and f or 0
	k ..= it.jak .. f
	if not ZO[k] then ZO[k] = R.obwodka(ZI[id], R.u32(R.hx(f == 0 and J.ram or J.tecza and PAL.nieb or PAL.papier)), n) end
	return ZO[k]
end
return Rz
