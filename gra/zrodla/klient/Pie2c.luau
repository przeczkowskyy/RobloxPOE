--!native
--!optimize 2
-- Kuźnie, część trzecia: rzeczy krainy (krata z tłoków, rupiecie, ołtarzyk-palenisko, schowki, znajdźki) i trzy koty z zadaniami, po jednym na poziom. Dokładają je Pie2.luau, Pie2p1.luau i Pie2p2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local C = {}
local sin, cos, abs, pi, max, min = math.sin, math.cos, math.abs, math.pi, math.max, math.min
local INK, PAP = PAL.tusz, PAL.papier
local BL, BLC, BLJ, BLK, ZE, ZEC, ZEJ = PAL.i2bl, PAL.i2blc, PAL.i2blj, PAL.i2blk, PAL.i2zel, PAL.i2zelc, PAL.i2zelj
local LA, LAJ, LAC, ZR, ZRJ = PAL.i2law, PAL.i2lawj, PAL.i2lawc, PAL.i2zar, PAL.i2zarj
local PT, PTC, PTJ, MO, MOC = PAL.i2pat, PAL.i2patc, PAL.i2patj, PAL.i2mos, PAL.i2mosc
local CE, CEC, CEJ, SK, SKC, PA, PAC, WE, WEJ, RO = PAL.i2ceg, PAL.i2cegc, PAL.i2cegj, PAL.i2sko, PAL.i2skoc, PAL.i2par, PAL.i2parc, PAL.i2weg, PAL.i2wegj, PAL.i2roz
local WD, WDJ = PAL.i2wod, PAL.i2wodj
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function tarcza(o, x, y, z, r, g, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], g, r * q[2], k) end end
local function plomyk(h, x, y, z, k, f) local e = (f or 0) % 2 kr(h, x, y, z, 2.6 * k, 1.4 * k, LA) kr(h, x + (e - .5) * .3 * k, y, z + 1.2 * k, 2 * k, 1.6 * k, ZR) h:m(x + (.5 - e) * .6 * k, y, z + 2.6 * k, .9 * k, .9 * k, (1.2 + e * .8) * k, ZRJ) end

-- krata: trzy tłoki w ostrzegawcze paski, w środku tabliczka z płomykiem; e = wysokość 0..6
function C.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.6, 10, .8, ZEC) o:m(0, 0, .8, 1.6, 9.4, .2, LA)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 3.2
	for i = -1, 1 do
		o:m(0, i * 3.3, .8, 3, 2.9, 1.2, ZEJ) o:m(0, i * 3.3, 1.8, 1.8, 1.8, h, BLJ) for j = 0, e - 1 do if (j + i) % 2 == 0 then o:m(0, i * 3.3, 2 + j * 3.2, 2.2, 2.2, 1.7, ZR) else o:m(0, i * 3.3, 2 + j * 3.2, 2.2, 2.2, 1.7, ZEC) end end
		o:m(0, i * 3.3, h + 1.6, 3, 3, 1.4, ZEJ) o:m(0, i * 3.3, h + 3, 1.6, 1.6, .7, MO)
	end
	if h > 12 then for q = -1, 1, 2 do local t = o:at(q * .15, 0, h * .05 - .1, q * 90) t:m(0, 0, 0, 6.6, .9, 6.6, ZEJ) t:m(0, -.5, .6, 5.4, .4, 5.4, q > 0 and ZR or MOC) if q > 0 then t:m(0, -.8, 1.2, 2.6, .4, 2.2, INK) t:m(0, -.8, 3.2, 1.6, .4, 1.2, INK) t:m(.3, -.8, 4.2, .7, .4, 1, INK) t:m(0, -1, 1.4, 1.1, .3, 1.3, LA) end end end
	return R.duszek(o, { prog = .5 })
end
-- co pęka pod kotkiem: 1 = skrzynka podków, 2 = kupka węgla z kilofem, 3 = czajnik na kamieniach, 4 = beczułka z rybą, która tylko udaje zimną
C.RUP = { 1, 2, 3, 1, 2, 4 }
C.RUPKOL = { { SK, SKC, MO }, { WE, WEJ, ZR }, { PT, PA, PTJ }, { SK, WDJ, LA } }
function C.rupiec(typ, f)
	local o = R.model(f * 23 - 30, 1.05)
	if typ == 1 then
		o:m(0, 0, 0, 12, 9, 6, SK) for _, z in { 0, 2.6, 5.2 } do o:m(0, 0, z, 12.6, 9.6, .9, SKC) end o:m(0, 0, 5.8, 10, 7, .5, INK)
		for i = 0, 3 do local s = o:at(-.36 + i * .24, i % 2 * .2 - .1, .56, (i * 50 + f * 30) % 180, 1, i % 2 * 30 - 15) local k = i == f and MO or i % 2 == 0 and BLJ or BL for q = -1, 1, 2 do s:m(q * 1.4, 0, 0, 1.1, 1.1, 3.4, k) end s:m(0, 0, 3, 3.6, 1.1, 1.2, k) end
	elseif typ == 2 then
		kr(o, 0, 0, 0, 13, 2, WE) kr(o, .4, .3, 1.8, 9.4, 2, WEJ) kr(o, -.2, .2, 3.6, 5.4, 1.8, WE) for i = 0, 6 do local a = i * .9 + f o:m(cos(a) * 4.6, sin(a) * 4.2, 1.4 + i % 3 * .7, 2.4, 2.2, 1.8, i % 2 == 0 and WE or WEJ) end o:m(1, -2.6, 3.4, 2, 1.6, 1.4, LA) o:m(-3, -3, 2, 1.4, 1.2, 1.2, ZR)
		local s = o:at(.3, .1, .4, 40, 1, 0, 24) s:m(0, 0, 0, 1, 1, 9, SK) s:m(0, 0, 8, 8, 1.2, 1.3, BLJ) s:m(-4.4, 0, 7.2, 1.4, 1, 1.3, BLK) s:m(4.4, 0, 7.2, 1.4, 1, 1.3, BLK)
	elseif typ == 3 then
		for i = 0, 5 do local a = i * pi / 3 o:m(cos(a) * 4.6, sin(a) * 4.4, 0, 3, 3, 2, i % 2 == 0 and ZEJ or ZE) end kr(o, 0, 0, 0, 6, 1.4, LA) o:m(0, 0, 1, 3, 3, 1, ZR)
		kr(o, 0, 0, 2.4, 9, 6, PT) kr(o, 0, 0, 3.4, 9.6, 1, MO) kr(o, 0, 0, 8.4, 6, 1, PTJ) o:m(0, 0, 9.4, 1.6, 1.6, 1.4, MO) o:at(.44, 0, .5, 0, 1, 0, 50):m(0, 0, 0, 2, 2, 5, PTC) for q = -1, 1, 2 do o:m(q * 3.4, .6, 8.6, .8, .8, 4, ZEC) end o:m(0, .6, 12.2, 7.6, 1.2, 1, ZEC) for i = 0, 1 do o:m(8.4 + i * 1.2, 0, 9 + i * 2 + f % 2, 2 + i, 1.8, 1.7, i == 0 and PAC or PA) end
	else
		kr(o, 0, 0, 0, 9.4, 8, SK) for _, z in { 1.2, 6 } do kr(o, 0, 0, z, 10, 1, ZEJ) end kr(o, 0, 0, 7.8, 7.6, .5, WD) o:m(1.4, -1, 8, 2, 1, .4, WDJ)
		local s = o:at(-.05, .05, .7, f * 40, 1, 0, 16) s:m(0, 0, 0, 2.4, 1.4, 5, CEJ) s:m(0, 0, 4.6, 4.4, 1.2, 1.6, CEJ) for q = -1, 1, 2 do s:m(q * 1.4, 0, 6, 1.6, 1, 1.4, CE) end o:m(3.4, -3.8, 4, 2.4, .5, 2.4, PA) o:m(3.4, -4.1, 4.6, 1.4, .4, .5, LA)
	end
	return R.duszek(o, { prog = .5 })
end
-- ołtarzyk: palenisko z kocim pyszczkiem i kowadłem. stan 0 = czeka, 1 = płonie (fale), 2 = zgasł
function C.oltarz(stan, f)
	local o = R.model(0, 1.7)
	kr(o, 0, 0, 0, 23, 1.6, ZE) o:m(0, 1.6, 1.6, 17, 8, 9, CE) for i = 0, 3 do o:m(0, 1.6, 3 + i * 2, 17.4, 8.4, .4, CEC) end o:m(0, 1.6, 10.4, 18.4, 9.4, 1.4, ZEJ)
	local e, g = stan == 1 and (f % 2 == 0 and ZR or ZRJ) or stan == 0 and MO or INK, stan == 2
	-- pyszczek na kominie
	o:m(0, 2.4, 11.8, 9.4, 6, 8, stan == 1 and LAC or ZE) o:m(0, 2.4, 19.6, 10.4, 7, 1.2, ZEJ) for q = -1, 1, 2 do o:m(q * 3.6, 2.4, 20.8, 3, 2.6, 2.4, ZEJ) o:m(q * 3.8, 2.4, 23, 1.6, 1.8, 1.6, ZEJ) o:m(q * 3.6, 1, 21.2, 1.4, .4, 1.4, LA) o:m(q * 2.3, -.8, 15.6, 2.3, .5, 2.2, e) if stan < 2 then o:m(q * 2.1, -1.1, 15.8, .8, .4, 1.8, INK) end end o:m(0, -.8, 14.6, 1.4, .5, 1, RO)
	o:m(0, -.8, 12.4, 5, .5, 1.6, INK) for i = -1, 1 do o:m(i * 1.5, -1, 13.2, .9, .4, .8, PAP) end
	-- palenisko
	o:m(0, -2.8, 2.2, 8, .6, 6, ZEC) o:m(0, -3, 2.6, 6.6, .5, 5, g and INK or LA) if not g then o:m(0, -3.2, 2.6, 4.4, .5, 3 + f % 2 * .8, ZR) o:m(0, -3.4, 2.6, 2.2, .4, 1.6, ZRJ) end for i = -1, 1 do o:m(i * 2.2, -3.6, 2.4, .6, .4, 5.6, ZEJ) end
	-- na blacie kowadełko z rybką do wykucia, z boku młotek i woda
	for q = -1, 1, 2 do o:m(q * 7, -4.6, 1.6, 3.4, 3.4, 3, SKC) end o:m(-7, -4.6, 4.6, 3, 2.4, .8, ZEC) o:m(-7, -4.6, 5.4, 2, 1.8, 1, ZE) o:m(-7, -4.6, 6.4, 5, 2.6, 1.6, ZE) o:m(-7, -4.6, 7.9, 5.2, 2.8, .4, BLJ) o:m(-10, -4.6, 6.8, 1.6, 1.4, .9, ZEJ) o:m(-7, -4.6, 8.3, 2.8, 1, .6, g and BL or LA) o:m(-5.2, -4.6, 8.3, .8, 1.8, .6, g and BL or LAJ)
	kr(o, 7, -4.6, 4.6, 4.4, 3, PT) kr(o, 7, -4.6, 7.4, 3.4, .4, WDJ) o:at(.74, -.44, .7, 0, 1, 0, 24):m(0, 0, 0, 1, 1, 6, SK)
	if stan == 1 then plomyk(o, -6.4, 2, 11.8, 1.8, f) plomyk(o, 6.4, 2, 11.8, 1.8, f + 1) elseif stan == 0 then plomyk(o, -6.4, 2, 11.8, 1, f) plomyk(o, 6.4, 2, 11.8, 1, f + 1) else for q = -1, 1, 2 do o:m(q * 6.4, 2, 11.8, 2.4, 2, .8, WE) o:m(q * 6.4 + f % 2 * .6, 2, 13.4, 1.4, 1.2, 1.4, PAC) end end
	return R.duszek(o, { prog = .5 })
end
local function monety(o, l) for i, q in l do o:m(q[1], q[2], 0, 2.6 - i % 2 * .5, 2.6 - i % 2 * .5, .8, i % 2 == 0 and MOC or MO) end end
-- schowki do kliknięcia: rys(e), e = 0 zamknięty, 1 otwarty
C.SCHOWKI = {
	{ n = "TOOLBOX", dz = "puszka", rys = function(e)
		local o = R.model(-16, 1.3)
		o:m(0, 0, 0, 15, 8, 6, LA) o:m(0, 0, 0, 15.4, 8.4, 1, LAC) o:m(0, 0, 5.4, 15.6, 8.6, 1, ZEJ) for q = -1, 1, 2 do o:m(q * 4.4, -4.3, 4, 1.8, .6, 2.6, MO) end o:m(0, -4.2, 1.6, 4.4, .4, 2.2, PA) o:m(-.8, -4.5, 2, .8, .3, 1.4, INK) o:m(.8, -4.5, 2, .8, .3, 1.4, INK)
		if e == 0 then o:m(0, 0, 6.4, 15, 7, 1.6, LA) o:m(0, 0, 7.8, 13, 4.6, 1.4, LA) for q = -1, 1, 2 do o:m(q * 3, 0, 9, 1, 1.4, 2, ZEC) end o:m(0, 0, 10.8, 7.4, 1.6, 1.2, ZEC)
		else o:m(0, 0, 5.6, 13, 6.4, 1, INK) for q = -1, 1, 2 do local w = o:at(0, q * .42, .64, 0, 1, -q * 60) w:m(0, 0, 0, 15, 1, 4.6, LA) end for i, k in { BLJ, MO, SK, PTJ, BLK } do o:at(-.6 + i * .2, (i % 2 - .5) * .2, .6, i * 30, 1, i % 2 * 24 - 12):m(0, 0, 0, 1, 1, 5 + i % 3 * 1.6, k) end o:m(-3, 0, 11, 3, 1.4, 1.6, BLJ) monety(o, { { 5, -8 }, { -4, -8.4 }, { 1, -9 } }) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "FIRE BUCKET", dz = "g_babelki", rys = function(e)
		local o = R.model(20, 1.3)
		o:m(-5.4, 2, 0, 1.6, 1.6, 15, SK) o:m(0, 2, 13.6, 13, 1.4, 1.4, SK) o:m(5.4, 2, 0, 1.6, 1.6, 15, SK) o:m(0, 3, 6, 11, .8, 7, LA) o:m(0, 2.4, 10.4, 7, .4, 1.4, PA) o:m(0, 2.4, 8, 4.4, .4, 1.2, PA)
		if e == 0 then kr(o, 0, -1, 1.6, 7.4, 4, LA) kr(o, 0, -1, 5.4, 8.6, 2.4, LA) kr(o, 0, -1, 7.4, 9.2, .8, ZEJ) kr(o, 0, -1, 7.8, 7.4, .5, WD) o:m(1, -2, 8.2, 2.4, 1.2, .3, WDJ) for q = -1, 1, 2 do o:m(q * 4, -1, 8, .8, .8, 4, ZEJ) end o:m(0, -1, 11.6, 8.4, 1, .8, ZEJ) kr(o, 0, -1, 0, 6, 1.6, ZEC)
		else local b = o:at(.1, -.5, .4, 0, 1, 84) kr(b, 0, 0, -4, 7.4, 4, LA) kr(b, 0, 0, -.2, 8.6, 2.4, LA) kr(b, 0, 0, 2, 9.2, .8, ZEJ) kr(b, 0, 0, 2.3, 7.4, .6, INK) kr(o, 0, -11, 0, 12, .5, WD) kr(o, .6, -10.6, .4, 7, .3, WDJ) o:m(-2.6, -12, .4, 3.4, 1.6, 1.2, ZR) o:m(-4.6, -12, .4, 1.4, 2.4, 1.2, ZR) o:m(-1.4, -12.9, 1, .5, .3, .5, INK) monety(o, { { 5, -9 }, { 3, -13 }, { -6, -8 } }) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "LUNCH FURNACE", dz = "ogien", rys = function(e)
		local o = R.model(18, 1.3)
		for a = -1, 1, 2 do for b = -1, 1, 2 do o:m(a * 4.4, b * 3, 0, 1.4, 1.4, 2, ZEC) end end o:m(0, 0, 1.8, 11.4, 8.4, 9, PT) for _, z in { 1.8, 10 } do o:m(0, 0, z, 12, 9, 1, MO) end o:m(3.4, 1.6, 11, 2.4, 2.4, 4.4, ZEJ) o:m(3.4, 1.6, 15, 3.2, 3.2, .8, MO) for q = -1, 1, 2 do o:m(q * 3.8, 0, 11, 2, 2, 1.4, PT) end tarcza(o, 4, -4.4, 8.6, 2, .5, PA)
		if e == 0 then o:m(-.8, -4.4, 3.4, 7.4, .6, 5.6, ZEJ) o:m(-.8, -4.7, 4.4, 5, .4, 3, LA) o:m(-.8, -4.9, 4.4, 3, .3, 1.6, ZR) for i = -1, 1 do o:m(-.8 + i * 1.6, -5.1, 4.2, .5, .3, 3.4, ZEC) end o:m(3.4, -4.9, 5.4, .8, .8, 2, MO) o:m(3.4, 1.6, 16.4, 2.4, 2, 1.8, PAC)
		else o:m(-.8, -4.2, 3.4, 7.4, .5, 5.6, INK) o:m(-.8, -4.4, 3.4, 6.4, .4, 1.4, LA) o:at(-.45, -.45, .34, 100):m(3.6, 0, 0, 7.2, .8, 5.6, ZEJ) o:m(-.8, -7, 3.2, 6, 5, .5, BLJ) o:m(-1, -7, 3.8, 4, 1.8, 1.2, CEJ) o:m(1.4, -7, 3.8, 1, 2.6, 1.2, CEJ) o:m(-2.4, -7.9, 4.6, .5, .3, .5, INK) for i = 0, 1 do o:m(-1 + i, -7, 5.6 + i * 1.6, 1.4, 1.2, 1.3, PA) end monety(o, { { 5, -8 }, { 2, -11 }, { -5, -10 } }) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "SAFETY LOCKER", dz = "rzmetal", rys = function(e)
		local o = R.model(14, 1.3)
		o:m(0, 0, 0, 9.4, 7, 1, ZEC) o:m(0, 0, .8, 9, 6.6, 16, BL) o:m(0, 0, 16.6, 9.6, 7.2, 1, BLJ)
		if e == 0 then o:m(0, -3.5, 1.6, 7.6, .5, 14.4, BLC) for i = 0, 2 do o:m(0, -3.8, 13.4 - i * 1, 4.6, .3, .4, INK) end o:m(0, -3.9, 6.4, 5, .3, 4, ZR) o:m(0, -4.1, 7, 2.6, .3, 2, INK) o:m(0, -4.1, 8.8, 1.4, .3, 1, INK) o:m(2.8, -4, 5, .8, .7, 1.4, MO) kr(o, 0, 0, 17.6, 6, 1.6, ZR) kr(o, 0, 0, 19, 4, .8, ZR) o:m(0, 0, 17.4, 7.4, 7, .6, ZR)
		else o:m(0, -3.4, 1.6, 7.6, .5, 14.4, INK) o:at(-.4, -.36, .16, -112):m(3.8, 0, 0, 7.6, .7, 14.4, BLC) for i, k in { LA, ZR, PTJ } do o:m(-2 + i % 2 * 3.6 - 1, -3.8, 2 + i * 3, 3, .6, 2.6, k) end o:m(0, -5, 1, 5, 2.4, 2, LA) o:at(.3, -.8, 0, 30):m(0, 0, 0, 4.4, 4, 2, ZR) o:at(.3, -.8, 0, 30):m(0, 0, 1.6, 2.4, 2.2, 1, ZR) monety(o, { { -4, -8 }, { -1, -10 }, { 6, -11 } }) end
		return R.duszek(o, { prog = .5 })
	end },
}

-- ---------- znajdźki: po jednej na poziom ----------
local function pod(o, f) for i = 0, 2 do local e = f * pi / 2 + i * 2.1 o:m(cos(e) * 7, sin(e) * 7, 7 + sin(e * 2) * 3, 1, 1, 1.8, i == 0 and PAP or ZR) end end
local function buja(f) return f % 4 < 2 and f % 2 * .06 or .06 - f % 2 * .06 end
-- jedyne złote ogniwo na całym placu
C.Z1 = { n = "THE GOLDEN LINK", rys = function(f)
	local o = R.model(45, 1.35) kr(o, 0, 0, 0, 10, 1.2, ZE) kr(o, 0, 0, 1, 8, .8, ZEJ)
	local b = o:at(0, 0, .34 + buja(f), f * 12 - 18, 1, 0, 14) for q = -1, 1, 2 do b:m(q * 3.2, 0, 2, 2.4, 2.4, 8, MO) b:m(q * 3.6, -.9, 3, .8, .9, 6, ZR) end b:m(0, 0, 0, 6, 2.4, 2.4, MO) b:m(0, 0, 9.8, 6, 2.4, 2.4, MO) b:m(0, -1.3, 11, 4, .4, .8, ZRJ) b:m(-1, -1.4, .4, 2, .4, .7, MOC) for q = -1, 1, 2 do b:m(q * 1.8, 0, 12, 1.8, 1.8, 1.6, MO) end
	pod(o, f) return R.duszek(o, { prog = .5 })
end }
-- podkowa na szczęście; koń był nieszczęśliwy
C.Z2 = { n = "LUCKY HORSESHOE", rys = function(f)
	local o = R.model(45, 1.35) kr(o, 0, 0, 0, 10, 1.4, SKC) kr(o, 0, 0, 1.4, 8, .8, SK)
	local b = o:at(0, 0, .4 + buja(f), f * 12 - 18) for q = -1, 1, 2 do b:m(q * 3.6, 0, 3, 2.4, 2, 6.4, BLJ) b:m(q * 3, 0, .4, 2.4, 2, 2.8, BLJ) b:m(q * 2.2, 0, 0, 2.2, 2.2, 1.2, BLK) for i = 0, 2 do b:m(q * 3.6, -1.1, 3 + i * 2.2, .8, .4, .8, INK) end end b:m(0, 0, 9, 7.4, 2, 2.2, BLJ) b:m(0, 0, 10.8, 4.6, 2, 1, BLK) b:m(0, -1.1, 9.6, .8, .4, .8, INK) b:m(0, -1.4, -1, 3, .8, 2, LA) for q = -1, 1, 2 do b:m(q * 1.8, -1.4, -1.8, 1.8, .8, 3, LA) end
	pod(o, f) return R.duszek(o, { prog = .5 })
end }
-- śnieżka, która jakimś cudem przetrwała w piekle
C.Z3 = { n = "SNOWBALL IN A JAR", rys = function(f)
	local o = R.model(45, 1.35) kr(o, 0, 0, 0, 10, 1.4, LAC) kr(o, 0, 0, 1.2, 8.4, .8, MO)
	local b = o:at(0, 0, .28 + buja(f)) kr(b, 0, 0, 0, 9, .8, BLJ) kr(b, 0, .6, .8, 5.6, 1.4, PA) kr(b, 0, .4, 1.6, 6.4, 3.2, PAP) kr(b, 0, .4, 4.6, 4.6, 1.4, PAP) for q = -1, 1, 2 do b:m(q * 1.3, -2.9, 3.4, .9, .4, 1.1, INK) b:m(q * 4.1, 0, .8, .7, 3, 6.4, WDJ) end b:m(0, -3.1, 2.8, .8, .8, .7, LA) b:m(0, 4.1, .8, 3, .7, 6.4, WDJ) b:m(-2.8, -3, .8, .7, .7, 6.4, PAP) b:m(2.8, -3, .8, .7, .7, 6.4, WDJ) kr(b, 0, 0, 7.2, 8.4, 1, WDJ) kr(b, 0, 0, 8, 6.6, 1.8, LA) kr(b, 0, 0, 9.8, 3, .8, MO)
	pod(o, f) return R.duszek(o, { prog = .5 })
end }

-- ---------- koty z zadaniami ----------
local function st(k) return function() return require(script.Parent.Kampania).st[k] and 1 or 0 end end
-- plac łańcuchów: nocny stróż bez poduszki
local function poduszka(f)
	local o = R.model(35, 1.5) kr(o, 0, 1, 0, 15, .5, PAL.i2zuzc) local b = o:at(0, 0, .1 + f % 2 * .04, 0, 1, -8)
	b:m(0, 0, 0, 13, 9, 3, RO) b:m(0, 0, .6, 14, 10, 1.8, RO) b:m(0, 0, 2.8, 10.4, 6.8, 1.2, RO) for a = -1, 1, 2 do for c = -1, 1, 2 do b:m(a * 7.2, c * 5, .4, 1.8, 1.8, 2, PAP) end end for i = -1, 1 do b:m(i * 3.6, -.4, 4, 1.4, 1.4, .3, PAP) b:m(i * 3.6, 2, 3.9, 1, 1, .3, PAP) end b:m(0, -5.2, 1, 5, .4, 1.4, PAP) b:m(0, -5.5, 1.4, 3.4, .3, .5, LA)
	for i = 0, 2 do b:m(4 + i * 1.6, 2 - i, 6 + i * 2.4 + f % 2 * .5, 1 + i * .5, .5, .6, PAP) end
	return R.duszek(o, { prog = .5 })
end
C.P1 = {
	MOWA = { kot = "i2stroz", n = "NIGHTWATCH NOD",
		nowe = "Clank. Clank. All night!\nI only had one soft thing.\nSomeone took my PILLOW!", ma = "It is pink and fluffy.\nNothing else here is.\nYou cannot miss it.", gotowe = "My pillow! It is warm.\nEverything here is warm.\nTake this. Good n...", koniec = "Zzz... who goes there?\nZzz... fine, go there.",
		ile = st("i2podus"), trzeba = 1, zl = 6500, exp = 5900, rzecz = { k = "i2podus", tab = "THE ONLY SOFT PILLOW", n = "PILLOW FOUND", m = poduszka }, nag = "helms", jak = 4 },
	RADAK = "The pillow landed in the cinders, away from the rails.",
	KOT = { "i2stroz", function(fut) return { fut = fut("bury"), stroj = { t = PAL.i2fio, n = PAL.i2fioc, b = SKC, szal = PAL.i2fioj },
		tulow = function(b) for i = 0, 2 do for q = -1, 1, 2 do b:m(q * 2.2, -2.9, .8 + i * 2, .9, .4, .9, ZR) end end b:m(3.4, -3.2, -1, 2.6, 2.6, .8, MO) b:m(3.4, -3.2, -.2, 1.8, 1.8, 2.4, ZR) b:m(3.4, -3.2, 2, 2.6, 2.6, .8, MO) end, -- piżama i latarka
		glowa = function(h) kr(h, 0, .4, 9.4, 11.4, 1.8, PAL.i2fioj) kr(h, .4, .8, 11, 9, 2.2, PAL.i2fio) kr(h, 1.6, 1.4, 13, 6.4, 2, PAL.i2fio) h:m(4, 1.8, 13.4, 4.4, 2.6, 2.2, PAL.i2fio) h:m(6.4, 1.8, 10.8, 2.4, 2.4, 3, PAL.i2fio) h:m(6.6, 1.8, 8.6, 2.8, 2.8, 2.4, PAP) for q = -1, 1, 2 do h:m(q * 3.3, -6.4, 2.5, 3, .3, .7, PAL.i2fioc) end end, -- szlafmyca, sińce pod oczami
	} end },
}
-- warsztaty: czeladnik, któremu odpaliło brwi
local function brwi(f)
	local o = R.model(35, 1.5) kr(o, 0, 1, 0, 15, .5, PAL.i2sad) for q = -1, 1, 2 do local b = o:at(q * .4, q * -.1, .12, q * 14, 1, 0, q * (f % 2 * 12 - 2)) for i = -2, 2 do b:m(i * 1.5, 0, (2 - abs(i)) * .7 + (i + f) % 2 * .5, 1.8, 2.4, 2, i % 2 == 0 and SKC or SK) b:m(i * 1.5, -1.4, .2 + (2 - abs(i)) * .7, .5, .5, .6, INK) end b:m(q * 3.6, -.5, 1.6, .4, .4, 1.8, INK) end
	o:m(0, -6.6, .4, 4, 2.6, .5, PAP) o:m(0, -6.6, .9, 2.4, .5, .2, INK)
	return R.duszek(o, { prog = .5 })
end
C.P2 = {
	MOWA = { kot = "i2czelad", n = "APPRENTICE SOOT",
		nowe = "I sneezed into the forge.\nThe forge sneezed back!\nBoth EYEBROWS flew off.", ma = "Two of them. Brown.\nThey crawl a little.\nDo not feed them.", gotowe = "Now I look surprised\nonly when I am. Thanks!\nI made you these.", koniec = "Does this one\nlook straight?\nBe honest.",
		ile = st("i2brwi"), trzeba = 1, zl = 6800, exp = 6200, rzecz = { k = "i2brwi", tab = "SOOT'S EYEBROWS", n = "EYEBROWS FOUND", m = brwi }, nag = "spodnies", jak = 4 },
	RADAK = "The eyebrows landed off the brick road, among the workshops.",
	KOT = { "i2czelad", function(fut) return { fut = fut("popiel"), stroj = { t = CEJ, n = ZE, b = SKC, szal = ZR },
		tulow = function(b) b:m(0, -2.9, -1.6, 7, .7, 8, SK) b:m(0, -3.3, .4, 4, .4, 2.4, SKC) b:m(-1, -3.7, 1.6, .9, .5, 3, BLJ) b:m(.6, -3.7, 1.4, .8, .5, 2.4, MO) for q = -1, 1, 2 do b:m(q * 2.6, -2.8, 6, 1.2, .8, 1.8, SKC) end b:m(1.8, -3.4, 4, 2, .3, 1.6, INK) end,
		glowa = function(h) for q = -1, 1, 2 do tarcza(h, q * 2.8, -5, 10.4, 4.4, 1.4, MO) tarcza(h, q * 2.8, -5.7, 10.4, 3.2, .6, PTJ) h:m(q * 3, -6.7, 7.2, 3, .3, .7, RO) end h:m(0, -.4, 9.6, 12, 10.4, 1.4, SKC) -- gogle na czole, różowe ślady po brwiach, sadza
			h:m(-3.4, -6.7, 1.2, 2.6, .3, 1.4, WE) h:m(4, -6.6, 2, 1.6, .3, 1, WE) h:m(1, -6.8, .6, 1.4, .3, .7, WE) for i = 0, 2 do h:m(-1.6 + i * 1.6, 1, 9.8 + i % 2 * .8, .8, .8, 3, WE) end h:m(0, 1, 13.4, 1.6, 1.4, 1.4, PAC) end,
	} end },
}
-- wielki piec: inspektor BHP bez regulaminu
local function regul(f)
	local o = R.model(35, 1.5) kr(o, 0, 1, 0, 15, .5, PAL.i2sad) local b = o:at(0, 0, .12 + f % 2 * .04, 0, 1, -12)
	b:m(0, 0, 0, 10.4, 3.4, 12.4, ZR) b:m(.6, 0, .6, 10, 2.4, 11.2, PAP) b:m(-4.8, 0, 0, 1.4, 3.8, 12.4, MOC) b:m(.4, -1.9, 7.6, 6.4, .4, 2.6, INK) b:m(.4, -2.1, 8.2, 5, .3, .5, ZR) b:m(.4, -2.1, 9.2, 5, .3, .5, ZR) b:m(.4, -1.9, 2, 4, .4, 3, LA) b:m(.4, -2.1, 3, 2.6, .3, .9, PAP) b:m(3, 0, 12, 1.2, .5, 2, LA) for q = -1, 1, 2 do b:m(q * 2.8 + .4, 0, 12.2, 2, 2, 1.4, ZR) end
	return R.duszek(o, { prog = .5 })
end
C.P3 = {
	MOWA = { kot = "i2inspek", n = "INSPECTOR HARDHAT",
		nowe = "Rule one: never lose\nthe safety RULE BOOK.\nI have lost it.", ma = "Yellow book, big letters.\nIf it is on fire,\nplease finish chapter two.", gotowe = "Rule two: reward heroes!\nThis place breaks all of\nthem. I am so happy.", koniec = "Days without accidents:\nstill zero.\nWe keep trying.",
		ile = st("i2regul"), trzeba = 1, zl = 7200, exp = 6600, rzecz = { k = "i2regul", tab = "SAFETY RULE BOOK", n = "RULE BOOK FOUND", m = regul }, nag = "amus", jak = 4 },
	RADAK = "The rule book lies on the cinders, far from the walkway. Not on fire yet.",
	KOT = { "i2inspek", function(fut) return { fut = fut("bialy"), stroj = { t = PTC, n = ZE, b = INK, szal = ZR },
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 2.6, -2.9, 0, 2.6, .6, 6.8, ZR) b:m(q * 2.6, 2.9, 0, 2.6, .6, 6.8, ZR) end b:m(0, -3.2, 2.6, 8, .3, 1, PA) b:m(0, 3.2, 2.6, 8, .3, 1, PA) local r = b:at(.44, -.42, .1, -14, 1, -20) r:m(0, 0, 0, 3.6, .5, 4.6, SK) r:m(0, -.4, .3, 3, .3, 3.8, PAP) r:m(0, -.6, 3, 2, .3, .4, LA) r:m(0, -.6, 2, 2, .3, .4, INK) r:m(0, -.4, 4, 1.4, .6, .9, BLJ) end, -- kamizelka i notes
		glowa = function(h) kr(h, 0, .4, 9.2, 13.4, 1, ZR) kr(h, 0, .4, 10, 11, 2.6, ZR) kr(h, 0, .4, 12.4, 8, 1.4, ZR) h:m(0, .4, 10, 2.2, 11.4, 4.2, PA) h:m(0, -5.4, 10.6, 2.6, .6, 2, LA) for q = -1, 1, 2 do h:m(q * 2.8, -6.6, 3.4, 3.8, .4, .5, INK) h:m(q * 2.8, -6.6, 6.4, 3.8, .4, .5, INK) h:m(q * 1, -6.6, 3.4, .5, .4, 3.4, INK) h:m(q * 4.6, -6.6, 3.4, .5, .4, 3.4, INK) end h:m(0, -6.6, 5.4, 1.6, .4, .5, INK) end,
	} end },
}
return C
