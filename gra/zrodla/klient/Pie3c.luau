--!native
--!optimize 2
-- Lodowe dno, część trzecia: rzeczy krainy (krata z brył lodu, rupiecie, ołtarzyk-kominek, schowki, znajdźki) i trzy koty z zadaniami, po jednym na poziom. Dokładają je Pie3.luau, Pie3p1.luau i Pie3p2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local C = {}
local sin, cos, abs, pi, max, min = math.sin, math.cos, math.abs, math.pi, math.max, math.min
local INK, PAP = PAL.tusz, PAL.papier
local SN, SNC, SNJ, LO, LOC, LOJ, LOK = PAL.i3sni, PAL.i3snic, PAL.i3snij, PAL.i3lod, PAL.i3lodc, PAL.i3lodj, PAL.i3lodk
local GL, GLC, GLJ, WD, WDJ, SKA, SKC, SKJ = PAL.i3gle, PAL.i3glec, PAL.i3glej, PAL.i3wod, PAL.i3wodj, PAL.i3ska, PAL.i3skac, PAL.i3skaj
local ZO, ZOJ, ZF, ZFJ = PAL.i3zor, PAL.i3zorj, PAL.i3zof, PAL.i3zofj
local DR, DRC, DRJ, CZ, CZC, CZJ, ZL, ZLC = PAL.i3drz, PAL.i3drzc, PAL.i3drzj, PAL.i3czer, PAL.i3czec, PAL.i3czej, PAL.i3zlo, PAL.i3zloc
local GR, GRJ, RO, CH, CHC, CHJ, ME, MEJ, KO = PAL.i3gra, PAL.i3graj, PAL.i3roz, PAL.i3cho, PAL.i3choc, PAL.i3choj, PAL.i3met, PAL.i3metj, PAL.i3kos
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function tarcza(o, x, y, z, r, g, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], g, r * q[2], k) end end
local function plomyk(h, x, y, z, k, f) local e = (f or 0) % 2 kr(h, x, y, z, 2.6 * k, 1.4 * k, LOC) kr(h, x + (e - .5) * .3 * k, y, z + 1.2 * k, 2 * k, 1.6 * k, ZO) h:m(x + (.5 - e) * .6 * k, y, z + 2.6 * k, .9 * k, .9 * k, (1.2 + e * .8) * k, ZOJ) end

-- krata: trzy bryły lodu wyrastają z progu, na nich tabliczka ze śnieżynką; e = wysokość 0..6
function C.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 5, 10, .8, SN) o:m(0, 0, .7, 2.4, 9.6, .3, LOC)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 3.2
	for i = -1, 1 do
		local H = h * (i == 0 and 1 or .84) o:m(0, i * 3.3, .8, 3, 3.1, H * .5, i == 0 and LO or LOC) o:m(0, i * 3.3, .8 + H * .5, 2.4, 2.6, H * .32, LO) o:m(0, i * 3.3, .8 + H * .82, 1.5, 1.7, H * .18, LOJ) o:m(0, i * 3.3, .8 + H, .8, .9, H * .12, LOK)
		for q = -1, 1, 2 do o:m(q * 1.55, i * 3.3 - .8, 1.4, .3, .7, H * .4, LOK) end
	end
	if h > 12 then for q = -1, 1, 2 do local t = o:at(q * .18, 0, h * .05 - .1, q * 90) t:m(0, 0, 0, 6.6, .9, 6.6, DR) t:m(0, -.5, .6, 5.4, .4, 5.4, q > 0 and CZ or DRJ) if q > 0 then t:m(0, -.8, 2.9, 4, .4, .8, SNJ) t:m(0, -.8, 1.3, .8, .4, 4, SNJ) for a = -1, 1, 2 do for b = -1, 1, 2 do t:m(a * 1.2, -.8, 2.9 + b * 1.2, .9, .4, .9, SNJ) end end end t:m(0, 0, 6.4, 7, 1.4, .8, SNJ) end end
	return R.duszek(o, { prog = .5 })
end
-- co pęka pod kotkiem: 1 = piramidka śnieżek, 2 = skrzynka lodu w kostkach, 3 = kubek kakao na pieńku, 4 = zgubiony but w zaspie
C.RUP = { 1, 2, 3, 1, 2, 4 }
C.RUPKOL = { { SNJ, SN, LOJ }, { DR, LO, LOK }, { CZ, DRC, SNJ }, { CZ, SNJ, ZL } }
function C.rupiec(typ, f)
	local o = R.model(f * 23 - 30, 1.05)
	if typ == 1 then
		kr(o, 0, 0, 0, 14, .8, SNC) for i = 0, 3 do local a = i * pi / 2 + .78 kr(o, cos(a) * 3.4, sin(a) * 3.4, .4, 6, 4.6, i % 2 == 0 and SNJ or SN) kr(o, cos(a) * 3.4, sin(a) * 3.4, 1.4, 6.6, 2.4, i % 2 == 0 and SNJ or SN) end kr(o, 0, 0, 4.6, 6, 4.6, SNJ) kr(o, 0, 0, 5.6, 6.6, 2.4, SNJ)
		if f % 2 == 0 then for q = -1, 1, 2 do o:m(q * 1.2, -3.3, 7, .9, .4, 1.1, INK) end o:m(0, -3.8, 6.4, .8, 1.4, .8, ZL) else o:m(5.6, -3, .6, 2.4, 3, 1.4, CZ) o:m(4.4, -3.6, .6, 1, 1.2, 1.2, CZ) end
	elseif typ == 2 then
		o:m(0, 0, 0, 12, 9, 6, DR) for _, z in { 0, 2.6, 5.2 } do o:m(0, 0, z, 12.6, 9.6, .9, DRC) end o:m(0, 0, 5.8, 10, 7, .5, GLC)
		for i = 0, 5 do local s = o:at(-.32 + i % 3 * .32, (i // 3) * .3 - .15, .52, (i * 40 + f * 25) % 60 - 30, 1, i % 2 * 16 - 8) s:m(0, 0, 0, 3, 3, 2.8, ({ LO, LOJ, LOK })[(i + f) % 3 + 1]) s:m(-.7, -1.55, .8, .7, .3, 1.4, LOK) end o:m(0, -4.9, 2, 4.4, .4, 2.6, KO) o:m(0, -5.2, 2.9, 2.8, .3, .6, CZ)
	elseif typ == 3 then
		kr(o, 0, 0, 0, 10, 5, DRC) kr(o, 0, 0, 4.8, 9, .8, DRJ) kr(o, 0, 0, 5.5, 5, .3, DR) kr(o, .6, 0, 5.8, 5.6, 5, CZ) o:m(.6, -2.9, 7.2, 2, .4, 2, SNJ) o:m(4.4, 0, 7, 1.6, 1.2, 2.8, CZ) kr(o, .6, 0, 10.6, 4.6, .4, DRC) for i = 0, 2 do o:m(sin(i * 2 + f) * 1.4 + .6, cos(i * 2 + f) * 1.2, 10.9, 1.4, 1.4, 1, i == 1 and CZJ or SNJ) end for i = 0, 1 do o:m(.6 + (i % 2 - .5) * 1.4, .4, 13 + i * 2 + f % 2 * .6, 1.4, 1, 1.3, SNJ) end kr(o, -3.4, -2.4, 5.6, 3, .8, KO)
	else
		kr(o, 0, 0, 0, 14, 1.6, SNC) kr(o, 0, .6, 1.4, 10, 1.6, SN) local b = o:at(0, 0, .16, f * 40, 1, -24) b:m(0, 1, 0, 4.4, 4, 7, CZ) b:m(0, -2, 0, 4.4, 5, 3, CZ) b:m(0, -1, -.8, 4.8, 8, 1, GR) b:m(0, 1, 6.6, 5.4, 5, 1.8, SNJ) b:m(0, -1.6, 3, 2.6, .6, .8, ZL) b:m(0, 1, 8.2, 3.4, 3, .4, GR) if f % 2 == 1 then b:m(0, 1, 8.6, 1.8, 1.8, 1.4, GR) for q = -1, 1, 2 do b:m(q * .5, 0, 9, .5, .3, .5, PAP) end end
	end
	return R.duszek(o, { prog = .5 })
end
-- ołtarzyk: lodowy kominek z kocim pyszczkiem, na blacie kakao. stan 0 = czeka, 1 = płonie (fale), 2 = zgasł
function C.oltarz(stan, f)
	local o = R.model(0, 1.7)
	kr(o, 0, 0, 0, 23, 1.6, SN) kr(o, 0, .6, 1.4, 20, .6, SNJ) o:m(0, 1.6, 1.6, 17, 8, 9, LOC) for i = 0, 2 do for j = -2, 2 do o:m(j * 3.3 + (i % 2 - .5) * 1.4, -2.5, 2 + i * 2.9, 2.8, .3, 2.4, (i + j) % 2 == 0 and LO or LOJ) end end o:m(0, 1.6, 10.4, 18.4, 9.4, 1.2, DR) o:m(0, 1.6, 11.5, 18, 9, .7, SNJ)
	local e, g = stan == 1 and (f % 2 == 0 and ZO or ZOJ) or stan == 0 and ZL or INK, stan == 2
	-- pyszczek z lodu na kominie
	o:m(0, 2.4, 12, 9.4, 6, 8, stan == 1 and GLJ or LOC) o:m(0, 2.4, 19.6, 10.4, 7, 1.2, SNJ) for q = -1, 1, 2 do o:m(q * 3.6, 2.4, 20.6, 3, 2.6, 2.4, LO) o:m(q * 3.8, 2.4, 22.8, 1.6, 1.8, 1.8, LOJ) o:m(q * 3.6, 1, 21, 1.4, .4, 1.4, CZJ) o:m(q * 2.3, -.8, 15.6, 2.3, .5, 2.2, e) if stan < 2 then o:m(q * 2.1, -1.1, 15.8, .8, .4, 1.8, INK) end for i = 0, 1 do o:m(q * 5, .4, 14 + i * 1.6, 2, .4, .4, SNJ) end end o:m(0, -.8, 14.6, 1.4, .5, 1, RO) o:m(0, -.8, 13, 3.4, .5, .6, INK)
	-- palenisko
	o:m(0, -2.8, 1.8, 8, .6, 6.4, GR) o:m(0, -3, 2.2, 6.6, .5, 5.2, GLC) if not g then plomyk(o, -1.8, -3.4, 2.4, 1 + f % 2 * .2, f) plomyk(o, 1.6, -3.4, 2.4, 1.2, f + 1) else for q = -1, 1, 2 do o:m(q * 1.6, -3.4, 2.4, 1.6, .6, 1, LOJ) end end o:m(0, -3.8, 1.8, 6, 1.4, 1, DRC) for i = -3, 3 do o:m(i * 1.2, -3.2, 7 - abs(i) % 2 * .6, .6, .5, 1.4 + abs(i) % 2 * .6, LOK) end
	-- na blacie kubek i skarpety
	for i, k in { CZ, CH, ZF } do o:m(-8.4 + i * 1.6, -3.2, 7, 1.3, .7, 3.6, k) o:m(-8.1 + i * 1.6, -3.4, 6.6, 1.8, .8, 1.2, k) o:m(-8.4 + i * 1.6, -3.3, 9.8, 1.5, .8, .8, SNJ) end kr(o, 6.6, -1, 12, 3.6, 3, CZ) o:m(8.8, -1, 12.8, 1, .8, 1.6, CZ) kr(o, 6.6, -1, 14.8, 2.8, .4, DRC) if stan == 1 then for i = 0, 1 do o:m(6.6 + (i - .5) * 1.2, -1, 16 + i * 1.8 + f % 2, 1.2, .8, 1.2, SNJ) end end
	if stan == 1 then plomyk(o, -6.4, 2, 12, 1.8, f) elseif stan == 0 then plomyk(o, -6.4, 2, 12, 1, f) else o:m(-6.4, 2, 12, 2.4, 2, .8, LOC) o:m(-6.4 + f % 2 * .6, 2, 13.4, 1.4, 1.2, 1.4, SNC) end
	return R.duszek(o, { prog = .5 })
end
local function monety(o, l) for i, q in l do o:m(q[1], q[2], 0, 2.6 - i % 2 * .5, 2.6 - i % 2 * .5, .8, i % 2 == 0 and ZLC or ZL) end end
-- schowki do kliknięcia: rys(e), e = 0 zamknięty, 1 otwarty
C.SCHOWKI = {
	{ n = "MINI FRIDGE", dz = "g_p1siorb", rys = function(e)
		local o = R.model(-16, 1.3)
		kr(o, 0, 0, 0, 15, .8, SN) o:m(0, 0, .8, 10, 8, 13, CHJ) o:m(0, 0, .8, 10.4, 8.4, 1, CHC) o:m(0, 0, 13.4, 10.4, 8.4, 1, CHC) o:m(1, 0, 14.2, 7, 6, .8, SNJ)
		if e == 0 then o:m(0, -4.2, 2, 9, .6, 11, CHJ) o:m(0, -4.5, 9, 9, .3, .5, CHC) o:m(-3.4, -4.8, 5, .8, .8, 3, MEJ) o:m(-3.4, -4.8, 10, .8, .8, 1.8, MEJ) o:m(1, -4.7, 4.4, 2.6, .3, 2, ZL) o:m(3, -4.7, 7, 1.4, .3, 1.4, CZ) o:m(.4, -4.7, 10.4, 3, .3, 1.6, PAP)
		else o:m(0, -4.1, 2, 8.4, .5, 11, LOK) for _, z in { 5, 8.6 } do o:m(0, -4.4, z, 8.4, .6, .5, ME) end o:m(-2, -4.7, 5.6, 2, .8, 2.4, CZ) o:m(1.4, -4.7, 5.6, 3, .8, 1.2, ZL) o:m(-1, -4.7, 9.2, 4, .8, 1.2, MEJ) o:m(2, -4.7, 2, 2.6, .8, 2.2, CH) o:at(.46, -.44, .2, -112):m(-4.5, 0, 0, 9, .8, 11, CHJ) monety(o, { { -4, -8 }, { 0, -9 }, { -7, -6 } }) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "BOX OF MITTENS", dz = "szmata", rys = function(e)
		local o = R.model(18, 1.3)
		o:m(0, 0, 0, 14, 10, 7, DRJ) for _, z in { 0, 5.8 } do o:m(0, 0, z, 14.6, 10.6, 1.2, DR) end o:m(0, -5.2, 2, 6, .4, 3, KO) o:m(-.6, -5.5, 2.5, 1.6, .3, 1.8, CZ) o:m(.8, -5.5, 2.5, .8, .3, .9, CZ)
		if e == 0 then o:m(0, 0, 7, 13, 9, 1, DRC) o:at(.3, .1, .78, 20):m(0, 0, 0, 5, 4, 1.4, CZ) o:at(.3, .1, .78, 20):m(-3, -.8, 0, 1.6, 2, 1.2, CZ) o:at(.3, .1, .78, 20):m(0, 2.6, 0, 5.2, 1.6, 1.6, SNJ)
		else o:m(0, 0, 6.6, 12, 8, .6, GR) for i, k in { CZ, CH, ZF, ZL, CZJ } do local s = o:at(-.6 + i * .2, (i % 2 - .5) * .3, .66, i * 34, 1, i % 2 * 30 - 15) s:m(0, 0, 0, 3.4, 1.6, 3.4, k) s:m(-2, 0, .4, 1.2, 1.4, 1.8, k) s:m(0, 0, -.6, 3.6, 1.8, 1, SNJ) end o:at(.9, -.3, 0, 30, 1, 0, 60):m(0, 0, 0, 1, 9, 13, DRC) monety(o, { { -4, -8 }, { 1, -9 }, { -8, -7 } }) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "HOLLOW SNOWMAN", dz = "g_pop", rys = function(e)
		local o = R.model(20, 1.3)
		kr(o, 0, 0, 0, 14, .8, SNC) kr(o, 0, 0, .6, 12, 4.4, SN) kr(o, 0, 0, 1.6, 13, 2.4, SN) kr(o, 0, 0, 5, 9.4, 4.6, SNJ) kr(o, 0, 0, 9.4, 7.4, 1.2, CZ) for i = 0, 1 do o:m(0, -4.8, 6 + i * 1.6, .9, .4, .9, INK) end for q = -1, 1, 2 do o:at(q * .46, 0, .8, 0, 1, 0, q * 60):m(0, 0, 0, .9, .9, 5, DRC) end
		local h = e == 0 and o:at(0, 0, 1.04) or o:at(.8, -.5, 0, 40, 1, 20) kr(h, 0, 0, 0, 7, 5.6, SNJ) kr(h, 0, 0, 1.2, 7.8, 3, SNJ) for q = -1, 1, 2 do h:m(q * 1.6, -3.8, 3, 1.3, .4, 1.4, INK) h:m(q * 2.4, .4, 5.2, 1.4, 1.4, 2, CZ) end h:m(0, -4.8, 2, 1.1, 2.6, 1.1, ZL) h:m(0, -3.8, 1, e == 0 and 2.4 or 1.2, .4, e == 0 and .5 or 1.2, INK)
		if e == 1 then kr(o, 0, 0, 10.2, 5.6, .5, GR) o:m(-1, 0, 10.4, 3, 2, 2.4, ZF) o:m(1.6, .6, 10.4, 1.4, 1.4, 3, ZL) monety(o, { { -4, -8 }, { 0, -10 }, { -7, -6 } }) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "BAIT BOX", dz = "puszka", rys = function(e)
		local o = R.model(-14, 1.3)
		o:m(0, 0, 0, 15, 8, 5.4, CHC) o:m(0, 0, 0, 15.4, 8.4, 1, GR) o:m(0, 0, 4.8, 15.6, 8.6, .9, MEJ) o:m(0, -4.3, 2.6, 2.6, .6, 2.8, ZL) for q = -1, 1, 2 do o:m(q * 4.6, -4.2, 1.6, 3, .3, 1.4, CHJ) o:m(q * 6.4, -4.3, 1.6, 1, .3, 1.8, CHJ) end
		if e == 0 then o:m(0, 0, 5.6, 15, 7.6, 1.8, CHC) o:m(0, 0, 7.2, 12, 5, 1, CH) for q = -1, 1, 2 do o:m(q * 2.6, 0, 8, 1, 1.4, 1.6, GR) end o:m(0, 0, 9.4, 6.4, 1.4, 1, GR) o:m(4.4, .4, 8, 3, 3, 1, SNJ)
		else o:m(0, 0, 5.4, 13, 6.6, .6, GR) for q = 0, 1 do local w = o:at(0, .1 + q * .34, .7 + q * .34) w:m(0, 0, 0, 14, 3.4, 1.2, CHJ) for i = -2, 2 do w:m(i * 2.6, 0, 1, 1.6, 1.6, 1.2 + (i + q) % 2, ({ CZ, ZL, ZF, ZO })[(i + q * 2) % 4 + 1]) end end o:at(0, .42, .6, 0, 1, 24):m(0, 0, 0, 15, 1, 7, CHC) o:m(-3, -2, 6, 5, 1.6, 1.4, MEJ) o:m(-6, -2, 5.8, 1.4, 1.6, 2, MEJ) monety(o, { { 5, -8 }, { -4, -8.4 }, { 1, -9 } }) end
		return R.duszek(o, { prog = .5 })
	end },
}

-- ---------- znajdźki: po jednej na poziom ----------
local function pod(o, f) for i = 0, 2 do local e = f * pi / 2 + i * 2.1 o:m(cos(e) * 7, sin(e) * 7, 7 + sin(e * 2) * 3, 1, 1, 1.8, i == 0 and PAP or ZOJ) end end
local function buja(f) return f % 4 < 2 and f % 2 * .06 or .06 - f % 2 * .06 end
-- złota łyżwa, tylko jedna i tylko lewa
C.Z1 = { n = "THE GOLDEN SKATE", rys = function(f)
	local o = R.model(45, 1.35) kr(o, 0, 0, 0, 10, 1.2, LOC) kr(o, 0, 0, 1, 8, .8, LOJ)
	local b = o:at(0, 0, .3 + buja(f), f * 12 + 40) b:m(0, 0, 0, .9, 10.4, 1.4, MEJ) b:m(0, -5.2, .8, .9, 1.4, 1.4, SNJ) for _, y in { -2.6, 2.6 } do b:m(0, y, 1.2, 1.2, 1.4, 1.4, ME) end b:m(0, 0, 2.4, 4, 9.6, 1.2, ZLC) b:m(0, -1, 3.4, 4, 7.6, 2.8, ZL) b:m(0, 2.4, 3.4, 4, 4.4, 7, ZL) b:m(0, 2.4, 9.8, 4.8, 5.2, 1.6, SNJ) for i = 0, 2 do b:m(0, -1.2 + i * .8, 5.6 + i * 1.5, 3, .6, .6, CZJ) end b:m(2.1, 1.6, 5, .3, 1.6, 1.6, SNJ)
	pod(o, f) return R.duszek(o, { prog = .5 })
end }
-- jeden paluszek rybny; ryba go nie widziała
C.Z2 = { n = "THE LAST FISH STICK", rys = function(f)
	local o = R.model(45, 1.35) kr(o, 0, 0, 0, 10, 1.4, GLJ) kr(o, 0, 0, 1.4, 8.6, .6, SNJ)
	local b = o:at(0, 0, .36 + buja(f), f * 12 - 18, 1, 0, 18) b:m(0, 0, 0, 3.8, 3.2, 9.4, ZLC) b:m(0, 0, .5, 4.2, 2.8, 8.4, ZL) for i = 0, 6 do b:m((i % 2 * 2 - 1) * 1.2, -1.7, .8 + i * 1.2, .9, .4, .8, i % 3 == 0 and KO or ZLC) end b:m(0, 0, 9, 2.6, 2.2, .6, PAP) for q = -1, 1, 2 do b:m(q * .9, -1.8, 5.8, .8, .4, 1.1, INK) end b:m(0, -1.8, 4.6, 1.4, .4, .5, INK) for i = 0, 1 do b:m(-3 + i * 6, 0, 6 + i * 2, 1, .6, 1, LOK) end
	pod(o, f) return R.duszek(o, { prog = .5 })
end }
-- ostatnia pianka na całym dnie, jeszcze ciepła
C.Z3 = { n = "THE LAST MARSHMALLOW", rys = function(f)
	local o = R.model(45, 1.35) kr(o, 0, 0, 0, 10, 1.4, DRC) kr(o, 0, 0, 1.2, 8.4, .8, DR)
	local b = o:at(0, 0, .28 + buja(f), 0, 1, 0, 16) b:m(0, 0, -.8, 1, 1, 5, DRJ) kr(b, 0, 0, 3, 7.4, 6.4, SNJ) kr(b, 0, 0, 3.8, 8, 4.6, SNJ) kr(b, 0, 0, 9, 6, .8, KO) b:m(-1.4, -3.9, 7, 2.4, .4, 1.4, KO) for q = -1, 1, 2 do b:m(q * 1.4, -4.1, 5.4, .9, .4, 1.3, INK) b:m(q * 2.6, -4, 4.4, 1.2, .4, .8, RO) end b:m(0, -4.1, 4.6, 1, .4, .5, INK) for i = 0, 1 do b:m(-1 + i * 2, 0, 11 + i * 1.6 + f % 2 * .5, 1.2, .8, 1.2, PAP) end
	pod(o, f) return R.duszek(o, { prog = .5 })
end }
-- ---------- koty z zadaniami ----------
local function st(k) return function() return require(script.Parent.Kampania).st[k] and 1 or 0 end end
-- lodowisko: mała łyżwiarka, która sama sobie wystawiła dziesiątkę
local function dziesiatka(f)
	local o = R.model(35, 1.5) kr(o, 0, 1, 0, 15, .5, SNC) local b = o:at(0, 0, .1 + f % 2 * .04, 0, 1, -10) b:m(0, .4, 0, 1.4, 1, 5, DRJ) b:m(0, 0, 4, 11, 1.2, 9, ZL) b:m(0, -.7, 4.8, 9.6, .4, 7.4, PAP) b:m(-2.6, -1, 5.8, 1.4, .4, 5.4, CZ) b:m(-3.4, -1, 9.8, 1.2, .4, 1.2, CZ) for q = -1, 1, 2 do b:m(1.6 + q * 1.6, -1, 5.8, 1.3, .4, 5.4, CZ) b:m(1.6, -1, q < 0 and 5.7 or 10, 3.4, .4, 1.3, CZ) end for i = 0, 2 do b:m(-4.4 + i * 4.4, -1, 12.4 + i % 2 * .8, 1.2, .4, 1.2, ({ ZF, ZO, CZJ })[i + 1]) end
	return R.duszek(o, { prog = .5 })
end
C.P1 = {
	MOWA = { kot = "i3lutz", n = "LITTLE LUTZ",
		nowe = "The judges never give me\na ten. So I painted one!\nThe wind took my TEN.", ma = "It says 10 in red.\nThere are stars on it.\nI earned that ten!", gotowe = "My ten! Watch me spin!\n...Did you see it?\nYou get a ten too.", koniec = "I only fell twice!\nThat was on purpose.\nBoth times.",
		ile = st("i3dzies"), trzeba = 1, zl = 7400, exp = 6900, rzecz = { k = "i3dzies", tab = "LUTZ'S PERFECT TEN", n = "PERFECT TEN FOUND", m = dziesiatka }, nag = "butys", jak = 4 },
	RADAK = "The card with the ten landed in a snowdrift, away from the skating track.",
	KOT = { "i3lutz", function(fut) return { fut = fut("bialy"), stroj = { t = CZJ, n = SNJ, b = SNJ, szal = ZF },
		tulow = function(b) kr(b, 0, 0, -.6, 10.6, 1, CZJ) kr(b, 0, 0, .2, 9.4, .9, RO) b:m(0, -2.9, 2, 2.2, .5, 2.2, ZL) b:m(0, -3.2, 2.6, 1.2, .3, 1.2, SNJ) for q = -1, 1, 2 do b:m(q * 1.9, -.6, -6.4, .7, 5.4, 1, MEJ) end end, -- spódniczka i łyżwy
		glowa = function(h) for q = -1, 1, 2 do kr(h, q * 6.6, .4, 3.4, 4, 3.6, ZF) h:m(q * 6.4, .4, 6, 1, 1.4, 4.6, GRJ) end h:m(0, .4, 10.2, 13, 1.4, 1, GRJ) h:m(3, -.6, 9.8, 2.4, 1.6, 2.2, CZ) h:m(-.2, -.6, 9.8, 2.4, 1.6, 2.2, CZ) h:m(1.4, -.8, 10.2, 1.2, 1.6, 1.3, ZL) h:m(2.8, -6.6, 1.6, 2, .3, 1, KO) h:m(2.8, -6.8, 1.9, .8, .3, .4, CZJ) end, -- nauszniki, kokarda, plaster na policzku
	} end },
}
-- jezioro: wędkarz, od którego odszedł robak
local function robak(f)
	local o = R.model(35, 1.5) kr(o, 0, 1, 0, 15, .5, SNC) for i = 0, 5 do local z = max(0, sin(i * 1.1 + f * pi / 2)) * 2 o:m(4.4 - i * 1.9, i % 2 * .5, z, 2.8, 3, 2.8, i % 2 == 0 and CZJ or RO) end local h = o:at(-.62, -.1, .16 + f % 2 * .05) h:m(0, 0, 0, 4.4, 4, 4, CZJ) for q = -1, 1, 2 do h:m(q * 1, -2.2, 1.6, 1.3, .4, 1.6, PAP) h:m(q * .9, -2.4, 1.7, .6, .3, 1, INK) end h:m(0, -2.2, .6, 1.4, .4, .5, INK) kr(h, 0, 0, -.8, 5, 1.4, CH) h:m(1.4, -2.4, -2.6, 1.4, .6, 2.4, CH) kr(h, 0, 0, 3.8, 4.4, .8, CZ) kr(h, 0, 0, 4.4, 3, 1.2, CZ) kr(h, 0, 0, 5.6, 1.6, 1.2, SNJ)
	o:m(6.4, -2, 0, 2.6, 1.4, 2.4, DR) o:m(6.4, -2, 2.2, 1.2, .8, .8, ZL) -- walizeczka
	return R.duszek(o, { prog = .5 })
end
C.P2 = {
	MOWA = { kot = "i3cierp", n = "PATIENT PERCH",
		nowe = "Forty years, not one bite.\nToday even my worm quit!\nPlease find WIGGLES.", ma = "He is pink and shy.\nHe took his suitcase\nand his little hat.", gotowe = "Wiggles! You came back!\nHe wants a day off.\nFair. Take these, friend.", koniec = "Shhh. Wiggles is asleep.\nWe fish without a hook.\nEverybody is happier.",
		ile = st("i3robak"), trzeba = 1, zl = 7700, exp = 7200, rzecz = { k = "i3robak", tab = "WIGGLES THE WORM", n = "WIGGLES FOUND", m = robak }, nag = "reces", jak = 4 },
	RADAK = "Wiggles left with a suitcase. Look for him in the snow, far from the ice holes.",
	KOT = { "i3cierp", function(fut) return { fut = fut("popiel"), stroj = { t = CH, n = GR, b = ZL, szal = CZ },
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 2.4, -2.9, .6, 2.4, .5, 5, CHC) end b:m(0, -3.1, .4, .7, .4, 6, ZL) b:m(-2.4, -3.3, 2, 2, .5, 1.8, DR) b:m(-2.4, -3.6, 3.2, .5, .5, 1.6, MEJ) local r = b:at(.5, -.2, .1, 0, 1, -30) for i = 0, 5 do r:m(0, 0, i * 2.6, .8 - i * .06, .8 - i * .06, 2.7, i % 2 == 0 and DR or DRJ) end end, -- kamizelka i wędka
		glowa = function(h) kr(h, 0, .4, 9.2, 15, .9, CHC) kr(h, 0, .4, 10, 10, 3, CH) kr(h, 0, .4, 10, 10.4, 1, ZL) h:m(4, -4.4, 11, 1.4, .5, 2, CZ) h:m(-3, -4.6, 11, 2.4, .5, 1, MEJ) h:m(0, 0, 13, 5, 5, .5, SNJ) for i = -1, 1 do h:m(i * 1.6, -6.8, -.6 - abs(i) * .1, .6, .5, 1.6, LOJ) end end, -- kapelusz z haczykami, sople na brodzie
	} end },
}
-- legowisko: maluch, któremu zabrano skarpetkową pacynkę
local function skarpeta(f)
	local o = R.model(35, 1.5) kr(o, 0, 1, 0, 15, .5, SNC) local b = o:at(0, 0, .06, 0, 1, 0, f % 2 * 10 - 5) for i = 0, 3 do kr(b, 0, 0, i * 2, 5.4, 2.1, i % 2 == 0 and CZ or SNJ) end local h = b:at(0, -.1, .8, 0, 1, f % 2 * 10) h:m(0, -1.4, 1.8, 6, 8, 2.6, CZ) h:m(0, -1.8, -.4 - f % 2, 5.4, 7, 2, CZ) h:m(0, -2, 1.4 - f % 2 * .6, 4.6, 6.6, .8, CZC) h:m(0, -4.6, 1.2 - f % 2 * .6, 2, 2.4, .5, RO) h:m(0, 1.6, 0, 5.6, 3.4, 4.4, CZ) tarcza(h, -1.5, -1, 5.4, 2.6, 1, KO) tarcza(h, 1.5, -1, 5.4, 2.2, 1, ZL) for q = -1, 1, 2 do h:m(q * 1.5, -1.7, 5, .8, .4, .8, INK) end for i = -1, 1 do h:m(i * 1.6, 1.4, 4.4, .8, .8, 2.4, ZF) end
	return R.duszek(o, { prog = .5 })
end
C.P3 = {
	MOWA = { kot = "i3miten", n = "TINY MITTENS",
		nowe = "That big grump took every\ntoy. I just want one!\nHis name is MISTER SOCK.", ma = "Mister Sock has stripes\nand two button eyes.\nHe talks if you help him.", gotowe = "Mister Sock says thanks!\nHe says you are brave.\nHe never says that.", koniec = "Mister Sock wants a hug.\nNo, that was me.\nIt was me.",
		ile = st("i3skarp"), trzeba = 1, zl = 8000, exp = 7600, rzecz = { k = "i3skarp", tab = "MISTER SOCK", n = "MISTER SOCK FOUND", m = skarpeta }, nag = "zbrojas", jak = 4 },
	RADAK = "Mister Sock fell out of the sack. He is lying in the snow, off the icy path.",
	KOT = { "i3miten", function(fut) return { fut = fut("bury"), stroj = { t = ZL, n = GLJ, b = CZ, szal = CZJ },
		tulow = function(b) b:m(0, 0, -.6, 8.4, 6.4, 1.6, SNJ) b:m(0, -3, 0, .8, .4, 6, SNJ) for i = 0, 1 do b:m(1.2, -3.2, 1.4 + i * 2.4, 1, .5, 1.6, DR) end for q = -1, 1, 2 do b:m(q * 4.4, -1.4, -1.8, 3, 3, 3.4, CZ) b:m(q * 4.4, -1.4, 1.2, 3.2, 3.2, .9, SNJ) end end, -- kożuszek i ogromne rękawice
		glowa = function(h) kr(h, 0, .4, 8.6, 13.4, 1.8, SNJ) kr(h, 0, .4, 10.2, 11, 2.4, CZJ) kr(h, 0, .4, 12.4, 8, 1.6, CZJ) kr(h, 0, .4, 13.8, 4, 3, SNJ) for i = 0, 5 do local a = i * pi / 3 h:m(cos(a) * 5.2, .4 + sin(a) * 5.2, 10.6, 1.4, 1.4, 1.2, SNJ) end for q = -1, 1, 2 do h:m(q * 6.4, .4, 2, 1.6, 4, 6.6, CZJ) h:m(q * 6.4, .4, -1.6, 1, 1, 3.8, SNJ) end h:m(0, -7, 2.4, 1.6, .4, .8, CZ) end, -- czapa z pomponem, nauszniki, czerwony nosek
	} end },
}
return C
