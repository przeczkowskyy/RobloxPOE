--!native
--!optimize 2
-- Wygląd sułtana z pustyni 4 (THE SUNDIAL SULTAN) i wszystkiego, co należy do jego walki. Ruch i ataki są w Pus4b.luau.
-- Suknia-kopuła stoi w miejscu, a tors z czterema rękami obraca się na niej jak na tarczy: berło, gong, klepsydra i młotek. Twarz to zegar, a wąsy to wskazówki.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = { SK = 2.15 }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local MO, MOC, MOJ = PAL.p4mos, PAL.p4mosc, PAL.p4mosj
local SZ, SZJ, SZC, BL, ZB, KSI = PAL.p4szk, PAL.p4szkj, PAL.p4szkc, PAL.p4blask, PAL.p4zlb, PAL.p4ksi
local GR, GRJ, FIO, FIOJ, KOP, KOPJ = PAL.p4gra, PAL.p4graj, PAL.p4fio, PAL.p4fioj, PAL.p4kop, PAL.p4kopj
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
-- okrągła tarcza stojąca przodem do -y, środek na wysokości z
local function tarcza(o, x, y, z, r, gr, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], gr, r * q[2], k) end end
-- koło zębate stojące przodem do -y; f = obrót o ćwierć zęba
local function tryb(o, x, y, z, r, gr, n, f, k, k2)
	tarcza(o, x, y, z, r, gr, k) tarcza(o, x, y - .3, z, r * .62, gr, k2) tarcza(o, x, y - .6, z, r * .3, gr, k)
	for i = 0, n - 1 do o:at(x * .1, y * .1, z * .1, 0, 1, 0, i * 360 / n + f * 90 / n):m(0, 0, r * .46, r * .2, gr * .9, r * .16, k) end
end
-- kukułka ze sprężyny: f = 0 dziób zamknięty, 1 woła
function M.kukulka(c, f)
	c:m(0, 0, 0, 3.4, 4, 3, PAL.niebj) c:m(0, -1.4, .2, 2.4, 1.6, 2, PAP) c:m(0, -.8, 2.6, 3, 3, 2.6, PAL.niebj) c:m(0, .4, 5, 1, 2.2, 1.2, PAL.czer) c:m(0, 1, 5.8, .8, 1.6, .9, PAL.czer)
	c:m(0, -3, 3.6, 1.2, 1.8, .8, ZLO) c:m(0, -2.8, f % 2 == 1 and 2.4 or 3, 1.1, 1.4, .7, PAL.zlotoc)
	for q = -1, 1, 2 do c:m(q * .95, -2.4, 4, .8, .4, 1.1, PAP) c:m(q * .95, -2.6, 4, .45, .4, .8, INK) c:at(q * .17, .03, .2, 0, 1, 0, q * (f % 2 == 1 and -50 or 6)):m(q * .3, 0, -1.6, .8, 3, 2.4, PAL.nieb) end c:m(0, 2.6, .8, 1.6, 2.6, .8, PAL.nieb)
end

-- ---------- rzeczy w rękach (uchwyt w zerze, z do góry) ----------
local RZECZ = {
	function(h, p) -- berło ze słońcem
		h:m(0, 0, -5, 1.3, 1.3, 16, MOC) h:m(0, 0, -5.6, 2, 2, 1.4, ZLO) h:m(0, 0, 9.6, 2.4, 2.4, 1.2, ZLO)
		local ja = p.slo tarcza(h, 0, 0, 14.4, 6.6, 1.6, ja and ZB or ZLO) tarcza(h, 0, -.3, 14.4, 4, 1.8, ja and PAP or ZB)
		for i = 0, 7 do h:at(0, 0, 1.44, 0, 1, 0, i * 45 + (p.f or 0) * 22):m(0, 0, 3.8, 1.1, 1, i % 2 == 0 and 2.6 or 1.6, ja and PAP or ZLO) end
	end,
	function(h, p) -- gong na łańcuszku
		h:m(0, 0, -1, 1, 1, 3, MOC) local w = h:at(0, 0, 0, 0, 1, p.gon or 0) w:m(-2, 0, -2.6, .6, .6, 3, MOJ) w:m(2, 0, -2.6, .6, .6, 3, MOJ)
		tarcza(w, 0, 0, -7.4, 11, 1.2, MOC) tarcza(w, 0, -.3, -7.4, 9.4, 1.3, ZLO) tarcza(w, 0, -.7, -7.4, 6, 1.2, MOJ) tarcza(w, 0, -1, -7.4, 3, 1.4, (p.gon or 0) ~= 0 and PAP or ZLO)
	end,
	function(h, p) -- klepsydra na dłoni
		local b = h:at(0, 0, .5, 0, 1, 0, p.obr or 0) for _, z in { -5.4, 4.2 } do b:m(0, 0, z, 6, 5.4, 1.2, MOC) b:m(0, 0, z + (z < 0 and 1 or -.6), 5.2, 4.6, .6, MOJ) end for q = -1, 1, 2 do b:m(q * 2.4, -1.8, -4.4, .7, .7, 8.8, MO) b:m(q * 2.4, 1.8, -4.4, .7, .7, 8.8, MO) end
		kr(b, 0, 0, -3.8, 4.4, 2.6, p.ja and ZB or ZLO) kr(b, 0, 0, -1.2, 1.6, 2.4, SZJ) kr(b, 0, 0, 1.2, 4.4, 3, SZJ)
	end,
	function(h, p) -- młotek do gongu
		h:m(0, 0, -3, 1.2, 1.2, 11, MOC) h:m(0, 0, 7, 4, 7, 4, PAL.czerc) h:m(0, 0, 7.4, 4.4, 4.6, 3.2, PAL.czer) for q = -1, 1, 2 do h:m(0, q * 3.6, 7.2, 4.3, .8, 3.6, ZLO) end
	end,
}
-- ręka: q = strona, (x, z) = bark, b1 i b2 = o ile stopni unosi się na bok ramię i przedramię, ti = pochylenie całej ręki do przodu
local function reka(b, i, q, x, z, b1, b2, ti, p)
	local a = b:at(q * x * .1, 0, z * .1, 0, 1, ti) a = a:at(0, 0, 0, 0, 1, 0, -q * b1)
	a:m(0, 0, -2, 4.2, 4.6, 4, i < 3 and MOJ or MO) a:m(0, 0, -7.6, 3, 3.2, 6, FIO) a:m(0, 0, -7.8, 3.5, 3.7, 1, ZLO)
	local e = a:at(0, 0, -.74, 0, 1, 0, -q * b2)
	e:m(0, 0, -1.2, 2.8, 2.8, 2.2, MOC) e:m(0, 0, -6.2, 2.2, 2.2, 5.4, MO) e:m(0, 0, -6.6, 3, 3, 1.1, MOJ)
	local h = e:at(0, 0, -.8, 0, 1, 0, q * (b1 + b2)) h:m(0, 0, -1.6, 3, 3, 3.2, PAP) h:m(0, -1.4, -1.2, 2.4, 1, 2.2, KSI)
	RZECZ[i](h, p)
end
-- ---------- pozy ----------
-- r = cztery ręce { b1, b2, pochylenie } w kolejności: berło (prawa górna), gong (lewa górna), klepsydra (prawa dolna), młotek (lewa dolna)
local SPO = { { 78, 40, 0 }, { 104, 10, 0 }, { 44, 48, 0 }, { 22, 34, 0 } }
local POZ = {
	stoi = function(f) local s = ({ 0, .5, 1, .5 })[f + 1] return { z = s * .5, r = { { 78 + s * 5, 40, 0 }, { 104 - s * 4, 10, 0 }, { 44 + s * 4, 48, 0 }, { 22 + s * 5, 34, 0 } }, was = s * 3, gb = 0 } end,
	-- tyka: berło w górze (0) i w dół na godzinę (1)
	tyka = function(f) return f == 0 and { chyl = -7, gl = -4, r = { { 130, 45, 0 }, { 108, 14, 0 }, { 40, 60, 0 }, { 24, 40, 0 } }, was = 18, brew = 1 } or { chyl = 15, gl = 8, z = -.6, r = { { 128, 48, 84 }, { 110, 20, -10 }, { 30, 40, 0 }, { 26, 40, -10 } }, was = -22, brew = 1, slo = true } end,
	-- południe: berło pionowo nad głową, reszta rąk szeroko
	niebo = function(f) return { gl = -16, z = f, r = { { 150, 28, 0 }, { 124, 20, 0 }, { 70, 40, 0 }, { 40, 30, 0 } }, was = 40, brew = 0, slo = true, f = f, oko = "slonce", ust = 1 } end,
	wiruje = function(f) return { z = .4, r = { { 92, 0, 0 }, { 108, -8, 0 }, { 80, 0, 0 }, { 46, 20, 0 } }, gb = f * 8 - 4, was = f * 90, brew = 1, slo = true, zeb = f * 2 } end,
	stop = function(f) return { chyl = -3, r = { { 126, 40, 40 + f * 4 }, { 124, 30, 20 }, { 96, 50, 26 }, { 34, 40, 0 } }, was = 0, brew = 1, oko = "stop", ust = 1 } end,
	-- gong: młotek odwiedziony (0), uderzenie (1)
	gong = function(f) return f == 0 and { gb = 6, r = { { 60, 40, 0 }, { 104, 4, 0 }, { 40, 40, 0 }, { 30, 30, -20 } }, was = 30, brew = 0 } or { gb = -8, z = -.5, r = { { 66, 40, 0 }, { 100, 4, 0 }, { 40, 44, 0 }, { 84, 20, 6 } }, was = -10, gon = 14, ust = 1, brew = 0 } end,
	sypie = function(f) return { gb = 10, gl = -6, r = { { 60, 40, 0 }, { 104, 10, 0 }, { 128, 44, 10 }, { 24, 40, 0 } }, obr = f * 90, ja = true, was = 60, brew = 0, ust = 1 } end,
	-- cofa czas: wszystko w nim kręci się do tyłu
	cofa = function(f) return { z = 1, gb = f * 14 - 7, gl = -8, r = { { 118 - f * 12, 60, 0 }, { 112 + f * 12, 30, 0 }, { 60 + f * 12, 70, 0 }, { 40 - f * 12, 50, 0 } }, was = -f * 70 - 30, oko = "cofa", brew = 1, ust = 1, zeb = -f, obr = 180 } end,
	-- zaciął się: ręce zwisają, z turbanu wyskakuje sprężyna, a z brzucha kukułka
	okno = function(f) return { chyl = -5 - f % 2 * 2, bok = 4, gl = 4, gb = 15, z = -4, r = { { 26 + f % 2 * 4, 12, 0 }, { 30, 16, 6 }, { 18, 20, 10 }, { 20 - f % 2 * 4, 16, 4 } }, was = 150, oko = "okno", kuk = ({ .4, 1, 1, .8 })[f + 1], fk = f, spr = f % 2, brew = 0 } end,
}
-- narodziny (rosnie 0-5) i koniec (pada 0-5) opisuje sultan() osobno
function M.sultan(rot, an, f)
	local o = R.model(rot, M.SK)
	local p = nil
	local dz, bez, leb, kop = 0, {}, true, 1
	if an == "rosnie" then
		p = f < 3 and { r = SPO, oko = "spi", was = 180 } or f < 5 and POZ.stoi(0) or POZ.niebo(0) dz = ({ -40, -25, -14, -3, 0, 0 })[f + 1] if f < 3 then bez = { true, true, true, true } elseif f == 3 then bez = { false, false, true, true } p.r = { { 30, 20, 0 }, { 30, 20, 0 }, { 20, 20, 0 }, { 20, 20, 0 } } p.oko = "spi" end
	elseif an == "pada" then
		p = POZ.okno(f % 4) p.was = f * 130 p.gb = f % 2 * 24 - 12 p.kuk = f > 0 and 0 or .5
		if f == 1 then bez = { true, false, false, true } elseif f > 1 then bez = { true, true, true, true } end
		dz = ({ 0, 0, -3, -9, -40, -40 })[f + 1] p.bok = ({ 6, -8, 14, 20, 0, 0 })[f + 1] kop = ({ 1, 1, 1, .8, .55, .55 })[f + 1] leb = f < 4
	else p = POZ[an](f) end
	-- ---------- suknia-kopuła: nie obraca się razem z torsem ----------
	local d = o:at(0, 0, 0, -rot)
	local W = 24 + (1 - kop) * 8
	for i = 0, 11 do d:at(0, 0, 0, i * 30 + (p.zeb or 0) * 7):m(0, -W * .47, 0, 3.6, 3, 1.8, MOC) end
	kr(d, 0, 0, 0, W, 2, MOC) kr(d, 0, 0, 1.8, W - 1.4, .8, MOJ) kr(d, 0, 0, 2.6, W - 2.6, 4 * kop, GR) kr(d, 0, 0, 2.6 + 4 * kop, W - 4, .8, ZLO) kr(d, 0, 0, 3.4 + 4 * kop, W - 5.6, 2.8 * kop, GRJ) kr(d, 0, 0, 3.4 + 6.8 * kop, W - 9, 1.8 * kop, GR) if kop == 1 then kr(d, 0, 0, 12, 13, 1, MOJ) end
	for i = 0, 3 do local s = d:at(0, 0, 0, i * 90) local y = -(W - 2.6) / 2 for q = -1, 1 do s:m(q * 3.4, y - .1 + abs(q) * .02, 3, 1.9, .5, 2.6 * kop, ZB) s:m(q * 3.4, y - .1, 3 + 2.6 * kop, 1, .5, .7, ZB) end for q = -1, 1, 2 do s:m(q * 7.4, -(W - 2.6) * .4 - .1, 3, 1.7, .5, 2.6 * kop, an == "pada" and f > 2 and SZC or BL) end end
	if an == "pada" and f > 0 then -- co już odpadło, leży dookoła
		local function lezy(i, x, y, r) local h = d:at(x * .1, y * .1, .16, r, 1, 88) h:m(0, 0, -4, 2.6, 2.6, 4, FIO) h:m(0, 0, -1.6, 3, 3, 3.2, PAP) RZECZ[i](h, {}) end
		lezy(1, -13, -9, 60) lezy(4, 12, -10, -30) if f > 1 then lezy(3, -9, -14, 160) lezy(2, 14, 2, -100) end
		for i = 0, f do local a = i * 2.4 kr(d, cos(a) * 14.5, sin(a) * 14.5, 0, 3.4, 1, i % 2 == 0 and MO or MOJ) end
	end
	if an == "pada" and f > 3 then -- kupa piasku i trybów, na niej turban, a na turbanie kukułka
		kr(d, 0, 0, 7, 15, 2.4, PAL.ppiasekc) kr(d, 0, 0, 9, 11, 2, PAL.ppiasek) kr(d, 0, 0, 10.8, 7, 1.4, PAL.ppiasekj) tryb(d:at(-.7, -.4, .95, 20, 1, -40), 0, 0, 3, 8, 1.4, 10, 0, MO, MOC)
		local g = d:at(.46, -.6, 1, 30, 1, -56) tarcza(g, 0, 0, 3, 9, 3, ZLO) tarcza(g, 0, -1.8, 3, 7.4, 1, KSI) for q = -1, 1, 2 do g:m(q * 1.6, -2.5, 3.6, 2, .4, .6, INK) end g:m(0, -2.7, 2, 1.4, .8, 1.4, ZLO)
		local t = d:at(-.1, .3, 1.2, 0, 1, 0, 6) kr(t, 0, 0, 0, 11, 2.4, KOP) kr(t, 0, 0, 2.2, 12.6, 2.8, KOPJ) kr(t, 0, 0, 5, 9.6, 2, KOP) kr(t, 0, 0, 7, 5.4, 1.4, KOPJ)
		M.kukulka(t:at(0, 0, .84 + f % 2 * .06), f) return R.duszek(o, { prog = .7 })
	end
	-- ---------- tors ----------
	local b = o:at(0, 0, 1.28 + ((p.z or 0) + dz) * .1, 0, 1, p.chyl or 0, p.bok or 0)
	if dz < -30 then return R.duszek(o, { prog = .7 }) end -- jeszcze siedzi w swojej kopule
	if dz > -20 then
	kr(b, 0, 0, 0, 11.6, 2.4, PAL.czerc) b:m(0, -5.8, .2, 3.6, .8, 2, ZLO) b:m(0, 0, 2.2, 12.6, 9, 10, FIO) b:m(0, 0, 3.4, 14, 7.8, 8.6, FIO)
	b:m(0, 0, 11.4, 16, 8, 2.4, MO) b:m(0, 0, 12, 14.6, 8.8, 1, MOJ) b:m(0, 0, 13.6, 10, 7, 1.2, MOJ) for q = -1, 1, 2 do b:m(q * 8, 0, 11.6, 3.4, 5.4, 2.6, ZLO) b:m(q * 5.3, -4.3, 2.2, 2.2, 1, 9.4, GR) b:m(q * 4, -4.5, 2.2, .8, .9, 9.4, ZLO) end
	-- drzwiczki kukułki
	b:m(0, -4.4, 2.8, 6.6, .8, 8, MOC) b:m(0, -4.4, 10.6, 4, .8, 1, MOC)
	if (p.kuk or 0) > 0 or an == "pada" then
		b:m(0, -4.7, 3.4, 5.2, .5, 6.8, INK) for q = -1, 1, 2 do b:at(q * .3, -.5, .34, q * 105):m(-q * 1.3, 0, 0, 2.6, .6, 6.8, PAL.pterakc) end
		local k = p.kuk or 0 if k > 0 then for i = 0, floor(k * 4) do b:m(0, -5.2 - i * 1.6, 5.6 - i % 2 * .5, 1.8, .7, 1.8, MOJ) end M.kukulka(b:at(0, -.66 - k * .6, .5, 0, 1.5), p.fk or 0) end
	else for q = -1, 1, 2 do b:m(q * 1.35, -4.8, 3.4, 2.5, .5, 6.8, PAL.pterakc) b:m(q * .8, -5.1, 6.6, 1, .3, 1.4, INK) b:m(q * .5, -5.2, 5, .5, .4, .8, ZLO) end end
	-- mechanizm na plecach i klucz
	tryb(b, 0, 5, 7.4, 9.4, 1.4, 10, (p.zeb or 0) + (an == "stoi" and f or 0), MO, MOC) tryb(b, -5.6, 4.6, 3.6, 5, 1, 8, -(p.zeb or 0) - (an == "stoi" and f or 0), MOJ, MOC) b:m(0, 7, 6.4, 1.4, 4, 1.6, ZLO) for q = -1, 1, 2 do b:m(q * 2, 9, 5.4, 3, 1.2, 3.6, ZLO) b:m(q * 2, 9, 6.4, 1.2, 1.5, 1.6, INK) end
	local XX, ZZ = { 8.6, 8.6, 7, 7 }, { 12, 12, 6.4, 6.4 }
	for i = 1, 4 do local q = i % 2 == 0 and 1 or -1 if not bez[i] then local r = p.r[i] reka(b, i, q, XX[i], ZZ[i], r[1], r[2], r[3], p) end end
	end
	-- ---------- głowa: bęben zegara ----------
	if leb then
		local h = b:at(0, -.06, 1.62, 0, 1, p.gl or 0, p.gb or 0)
		h:m(0, 0, -2.4, 5, 5, 4.4, MOC) tarcza(h, 0, 0, 7, 12.4, 7.4, ZLO) tarcza(h, 0, .2, 7, 11.4, 8.4, MO) tarcza(h, 0, -3.9, 7, 10.6, .8, KSI)
		for i = 0, 11 do local a = i * pi / 6 h:m(sin(a) * 4.5, -4.4, 6.8 + cos(a) * 4.5, i % 3 == 0 and 1 or .6, .3, i % 3 == 0 and 1 or .6, i % 3 == 0 and MOC or GR) end
		local ok = p.oko or "zwykle"
		for q = -1, 1, 2 do
			h:m(q * 2.3, -4.5, 6.8, 3.4, .4, 3.4, INK)
			if ok == "spi" then h:m(q * 2.3, -4.8, 7, 2.8, .5, 2.8, FIO) h:m(q * 2.3, -5, 6.8, 2.8, .5, .6, INK)
			elseif ok == "okno" then h:at(q * .23, -.49, .84, 0, 1, 0, 45):m(0, 0, -1.5, .7, .4, 3, PAP) h:at(q * .23, -.49, .84, 0, 1, 0, -45):m(0, 0, -1.5, .7, .4, 3, PAP)
			else
				local k = ok == "slonce" and ZB or ok == "cofa" and FIOJ or ok == "stop" and PAP or BL h:m(q * 2.3, -4.8, 7.1, 2.6, .5, 2.8, k) h:m(q * 1.9, -5.1, 7.4, ok == "stop" and .7 or 1.2, .4, ok == "stop" and 1 or 1.8, INK) if ok ~= "stop" then h:m(q * 2.3, -5, 9.2, 3.2, .6, 1, FIO) end
			end
			h:at(q * .22, -.5, 1.06, 0, 1, 0, q * ((p.brew or 0) > 0 and 20 or -10)):m(0, 0, 0, 3.8, .9, 1, INK)
			-- wąsy: dwie wskazówki, zwykle za dziesięć druga
			local w = h:at(0, -.56, .5, 0, 1, 0, q * 62 + (p.was or 0) * (an == "wiruje" and 1 or q)) w:m(0, 0, 0, 1.1, .7, 6.4, INK) w:m(0, 0, 4.2, 2.4, .8, 1.2, INK) w:m(0, 0, 5.4, 1.4, .7, 1.6, INK)
			h:m(q * 6.6, -.6, 3.4, 1, 1, 2.6, ZLO) h:m(q * 6.6, -.6, 1.8, 1.8, 1.6, 1.8, BL)
		end
		h:m(0, -6, 4.2, 2, 1.2, 2, ZLO) if p.ust then h:m(0, -4.7, 1.8, 2.8, .5, 1.6, INK) h:m(0, -4.9, 1.8, 1.6, .5, .7, PAL.czer) else h:m(0, -4.7, 2.6, 2.4, .5, .7, INK) end
		-- broda ze sprężyny
		for i = 0, 2 do h:m(0, -3.6 + i * .3, -1 - i * 1.5, 4.4 - i, 3.2 - i * .4, .9, i % 2 == 0 and ZLO or MOC) h:m(0, -3.6 + i * .3, -.4 - i * 1.5, 3.6 - i, 2.6 - i * .4, .7, MOC) end
		-- turban z klejnotem i piórem
		local t = h:at(0, .1, 1.26 + (p.spr and .16 or 0), 0, 1, p.spr and -8 or 0)
		kr(t, 0, 0, 0, 12.6, 2.4, KOP) t:m(0, -4.6, .2, 7, 1.6, 1.8, KOPJ) kr(t, 0, 0, 2.2, 15, 3, KOPJ) kr(t, 0, 0, 5, 13.4, 2.4, KOP) kr(t, 0, 0, 7.2, 10.4, 2, KOPJ) for i = 0, 3 do t:at(0, 0, .3, i * 90 + 45):m(0, -6.6, 0, 1.6, 1, 2.2, KOP) t:at(0, 0, .74, i * 90):m(0, -4.7, 0, 1.6, 1.2, 1.6, KOP) end
		t:m(0, -7.6, 2, 4, .8, 3.8, ZLO) t:m(0, -8, 2.6, 2.4, .8, 2.6, PAL.czer) t:m(-.5, -8.3, 3.8, .7, .4, .8, PAP)
		local n = t:at(0, -.72, .56, 0, 1, -10) n:m(0, 0, 0, 1.8, .9, 4, PAP) n:m(0, .2, 3.4, 2.6, .9, 2.2, SZJ) n:m(0, .8, 5, 1.8, .9, 1.4, SZ)
		if p.spr then for i = 0, 4 do local e = p.spr == 1 and 1.3 or .9 t:m(sin(i) * .8, 0, 9 + i * e, 3.4 - i % 2, 3.4 - i % 2, .7, i % 2 == 0 and MOJ or MOC) end t:m(.6, 0, 9 + 5 * (p.spr == 1 and 1.3 or .9), 3, 3, 1.6, ZLO)
		else kr(t, 0, 0, 9, 6.4, 1.4, KOP) kr(t, 0, 0, 10.2, 3, 1, ZLO) t:m(0, 0, 11, 1, 1, 1.6, ZLO) end
	end
	return R.duszek(o, { prog = .7 })
end
-- ---------- klepsydra na arenie ----------
-- wysoka, z przerażoną miną; f = 0..3 ile piasku już spadło, z = 1 cała, 2 popękana
function M.czas(f, z)
	local o = R.model(45, 2.3)
	kr(o, 0, 0, 0, 11, 1.6, MOC) kr(o, 0, 0, 1.4, 9.6, .8, MOJ) kr(o, 0, 0, 14.8, 9.6, .8, MOJ) kr(o, 0, 0, 15.4, 11, 1.6, MOC) kr(o, 0, 0, 17, 5, 1, ZLO)
	for i = 0, 3 do local a = i * pi / 2 + pi / 4 o:m(cos(a) * 5, sin(a) * 5, 1.6, 1.1, 1.1, 13.6, MO) o:m(cos(a) * 5, sin(a) * 5, 7.6, 1.7, 1.7, 1.2, ZLO) end
	kr(o, 0, 0, 2.2, 8, 4, SZ) kr(o, 0, 0, 6, 5, 1.4, SZ) kr(o, 0, 0, 7.2, 2.4, 2, SZJ) kr(o, 0, 0, 9, 5, 1.4, SZJ) kr(o, 0, 0, 10.2, 8, 4.6, SZJ)
	kr(o, 0, 0, 2.2, 8.4, .8 + f * .9, ZLO) if f < 3 then kr(o, 0, 0, 10.2, 8.4 - f * .8, 2.8 - f * .8, ZB) end o:m(0, 0, 3, .9, .9, 7, ZB)
	for q = -1, 1, 2 do o:m(q * 2, -4.1, 10.8, 3.4, .5, 3.6, INK) o:m(q * 2, -4.4, 11.1, 2.8, .5, 3, PAP) o:m(q * 1.8, -4.7, 11.4 - f % 2 * .2, 1.2, .4, 1.6, INK) o:at(q * .22, -.44, 1.46, 0, 1, 0, q * 16):m(0, 0, 0, 3, .7, .8, MOC) o:m(q * 4.3, -2.6, 12.4 - f, .9, .9, 1.6, BL) end o:m(0, -4.4, 8.4, 2.4, .6, 1.2 + f % 2 * .5, INK)
	if z == 2 then for _, q in { { -2.4, 4, 3, .5 }, { -1.4, 2.6, .5, 2 }, { 2.4, 5.2, .5, 2.4 }, { 1.4, 13, 3, .5 } } do o:m(q[1], -4.4, q[2], q[3], .4, q[4], INK) end end
	return R.duszek(o, { prog = .5 })
end
-- ---------- pociski ----------
M.POC = {}
-- tryb wyrzucony przez sułtana: 0-7 wiruje
function M.POC.p4tryb(f) local o = R.model(45, 1.5) local b = o:at(0, 0, .55, f * 15) kr(b, 0, 0, -.8, 7, 1.6, MO) kr(b, 0, 0, .7, 4.6, .6, MOJ) kr(b, 0, 0, 1.2, 2, .5, MOC) for i = 0, 5 do b:at(0, 0, 0, i * 60):m(0, -3.8, -.7, 2, 1.8, 1.4, MOJ) end return R.duszek(o, { prog = .5 }) end
-- ten sam tryb zatrzymany w czasie: oblany błękitem
function M.POC.p4stoi(f) local o = R.model(45, 1.5) local b = o:at(0, 0, .55, 20) kr(b, 0, 0, -.8, 7, 1.6, SZ) kr(b, 0, 0, .7, 4.6, .6, SZJ) kr(b, 0, 0, 1.2, 2, .5, PAP) for i = 0, 5 do b:at(0, 0, 0, i * 60):m(0, -3.8, -.7, 2, 1.8, 1.4, SZJ) end if f % 2 == 1 then o:m(0, 0, 9, 1, 1, 3, PAP) o:m(0, 0, 10, 3, 1, 1, PAP) end return R.duszek(o, { prog = .4 }) end
-- słońce południa, wisi nad turbanem
function M.POC.p4slonce(f) local o = R.model(45, 2.4) local b = o:at(0, 0, .9) tarcza(b, 0, 0, 0, 9.4, 1.4, ZLO) tarcza(b, 0, -.4, 0, 7.6, 1.4, ZB) tarcza(b, 0, -.8, 0, 4.6, 1.4, PAP) for i = 0, 7 do b:at(0, 0, 0, 0, 1, 0, i * 45 + f % 4 * 11):m(0, 0, 5.4, 1.5, 1.2, (i + f) % 2 == 0 and 3.6 or 2.2, i % 2 == 0 and ZB or ZLO) end for q = -1, 1, 2 do b:m(q * 1.4, -1.6, .2, .8, .4, 1.4, INK) end b:m(0, -1.6, -1.6, 2.2, .4, .7, INK) return R.duszek(o, { prog = .3 }) end
return M
