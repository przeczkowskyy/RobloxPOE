--!native
--!optimize 2
-- Popielna brama, część trzecia: rzeczy krainy (kratę z kolejkowych słupków, rupiecie, ołtarzyk-recepcję, schowki, znajdźki) i trzy koty z zadaniami, po jednym na poziom. Dokładają je Pie1.luau, Pie1p1.luau i Pie1p2.luau.
-- Skrzynie, ukryty mur, kocia kasa i drogowskazy są wspólne dla całego piekła (Pie.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local C = {}
local sin, cos, abs, pi, max, min = math.sin, math.cos, math.abs, math.pi, math.max, math.min
local INK, PAP = PAL.tusz, PAL.papier
local ZL, ZLC, BO, BOC, MA, MAC = PAL.i1zl, PAL.i1zlc, PAL.i1bord, PAL.i1bordc, PAL.i1mar, PAL.i1marc
local WO, WOC, PL, RO, CZ = PAL.i1wosk, PAL.i1woskc, PAL.i1plom, PAL.i1roz, PAL.i1czer
local DR, DRJ, DU, DUC, WDJ, WD = PAL.i1drz, PAL.i1drzj, PAL.i1duch, PAL.i1duchc, PAL.i1duszj, PAL.i1dusz
local GR, GRJ, AT, POJ, ZA = PAL.i1gran, PAL.i1granj, PAL.i1atr, PAL.i1popj, PAL.i1zar
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function swieca(o, x, y, z, h, f, g) o:m(x, y, z, 2.6, 2.6, h, WO) o:m(x + .9, y - .9, z, 1, 1, h * .6, WOC) o:m(x, y, z + h, .5, .5, .8, INK) if not g then o:m(x, y, z + h + .6, 1.4, 1.4, 1.4 + f % 2 * .6, PL) o:m(x, y, z + h + 1.8 + f % 2 * .5, .8, .8, 1.2, RO) end end
-- odcisk łapki na ściance patrzącej na -y
local function lapka(o, x, y, z, s, k) o:m(x, y, z, 2 * s, .4, 1.5 * s, k) for i = -1, 1 do o:m(x + i * s, y, z + (i == 0 and 2 or 1.6) * s, .7 * s, .4, .8 * s, k) end end

-- krata: trzy złote słupki ze sznurem, w środku tabliczka z łapą „stać”; e = wysokość 0..6
function C.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.4, 10, .7, BOC) o:m(0, 0, .7, 2.6, 9.6, .2, BO)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 3.4
	for i = -1, 1 do o:m(0, i * 3.4, .8, 2.6, 2.6, 1, ZLC) o:m(0, i * 3.4, 1.6, 1.4, 1.4, h, ZL) o:m(0, i * 3.4, h + 1.4, 2.2, 2.2, 1.6, ZL) o:m(0, i * 3.4, h + 3, 1.2, 1.2, .8, PL) end
	if h > 7 then for q = -1, 1, 2 do for i = 0, 2 do o:m(0, q * (.9 + i * .8), h * .7 - (i == 1 and 1.2 or .4), 1.4, 1, 1.6, CZ) o:m(0, q * (.9 + i * .8), h * .34 - (i == 1 and 1.2 or .4), 1.4, 1, 1.6, CZ) end end end
	if h > 12 then local t = o:at(.14, 0, h * .05 - .1, 90) t:m(0, 0, 0, 6.4, .9, 6.4, AT) t:m(0, -.5, .6, 5.2, .4, 5.2, CZ) lapka(t, 0, -.8, 1.6, 1.1, PAP) local s = o:at(-.14, 0, h * .05 - .1, -90) s:m(0, -.2, .6, 5.2, .4, 5.2, BO) end
	return R.duszek(o, { prog = .5 })
end
-- co pęka pod kotkiem: 1 = kępka świec, 2 = sterta druczków, 3 = słoik z ogryzkiem duszka, 4 = zgubiony parasol w koszu
C.RUP = { 1, 2, 3, 1, 2, 4 }
C.RUPKOL = { { WO, WOC, PL }, { PAP, WO, CZ }, { DU, WDJ, ZL }, { DRJ, PAL.i1dia, GRJ } }
function C.rupiec(typ, f)
	local o = R.model(f * 23 - 30, 1.05)
	if typ == 1 then
		kr(o, 0, 0, 0, 12, 1.2, WOC) kr(o, 0, 0, 1, 9, 1, WO) for i, q in { { 0, .6, 7 }, { -3.4, -1.4, 4 }, { 3, -2.4, 5 }, { 2.6, 3, 3.4 } } do swieca(o, q[1], q[2], 1.4, q[3] + (i + f) % 3, i + f, (i + f) % 4 == 0) end
	elseif typ == 2 then
		for i = 0, 6 do o:at(0, 0, i * .13 + .02, (i * 37 + f * 20) % 24 - 12):m(0, 0, 0, 10, 7.4, 1.2, i % 3 == 2 and WOC or i % 2 == 0 and PAP or WO) end o:at(0, 0, .94, 8):m(-1, -.4, 0, 6, .8, .2, INK) o:at(0, 0, .94, 8):m(-.4, 1.2, 0, 7, .8, .2, INK) o:at(0, 0, .94, 8):m(2.6, -2.2, 0, 2.4, 2, .25, CZ)
		o:at(.7, -.5, 0, f * 30):m(0, 0, 0, 4.4, 3.2, .5, PAP) o:m(-2.6, 2, 9.4, 2.4, 2.4, 2, DR) o:m(-2.6, 2, 11.2, 1.4, 1.4, 2, DRJ)
	elseif typ == 3 then
		kr(o, 0, 0, 0, 9, 1.4, ZLC) kr(o, 0, 0, 1.4, 9.4, 8.4, DUC) kr(o, 0, 0, 9.6, 7.4, 1, WDJ) kr(o, 0, 0, 10.4, 8.6, 1.8, ({ CZ, ZL, GRJ })[f]) o:m(0, 0, 12, 2.2, 2.2, 1.2, ZL) local z = 3 + f % 2 o:m(0, -4.6, z, 5, .5, 4, DU) o:m(0, -4.6, z + 4, 3.4, .5, 1, DU) for q = -1, 1, 2 do o:m(q * 1.7, -4.7, z + 4.4, 1.3, .5, 1.4, DU) o:m(q * 1.2, -5, z + 1.8, .9, .3, 1.3, INK) end
	else
		kr(o, 0, 0, 0, 9, 1.2, DR) for i = 0, 9 do local a = i * pi / 5 o:m(cos(a) * 4, sin(a) * 4, 1, 1.4, 1.4, 6.6, i % 2 == 0 and DRJ or DR) end kr(o, 0, 0, 3.6, 9.6, 1, ZLC) for i, k in { PAL.i1dia, GRJ, CZ } do local a = i * 2.1 + f local s = o:at(cos(a) * .16, sin(a) * .16, .3, i * 50 + f * 20, 1, 12, 9) s:m(0, 0, 0, 2.6, 2.6, 9, k) s:m(0, 0, 9, 1.4, 1.4, 1.2, k) s:m(0, 0, 10, .7, .7, 2.6, DR) s:m(.8, 0, 12, 2.2, .7, .8, DR) end
	end
	return R.duszek(o, { prog = .5 })
end
-- ołtarzyk: marmurowa lada recepcji, za nią posążek kota w muszce. stan 0 = czeka, 1 = płonie (fale), 2 = zgasł
function C.oltarz(stan, f)
	local o = R.model(0, 1.7)
	kr(o, 0, 0, 0, 22, 1.6, MAC) o:m(0, -1, 1.6, 18, 10, 8, MA) for i = -2, 2 do o:m(i * 3.7, -6.2, 2.4, 2.4, .6, 6, i % 2 == 0 and BO or BOC) end o:m(0, -1, 9.4, 19.4, 11.4, 1.6, stan == 1 and BO or ZL) o:m(0, -1, 10.8, 18, 10, .6, stan == 2 and ZA or AT)
	for q = -1, 1, 2 do o:m(q * 7, -1, 11.4, 3.4, 3.4, .6, ZLC) swieca(o, q * 7, -1, 12, 4, f + (q > 0 and 1 or 0), stan == 2) end
	-- ość na talerzu i dzwonek na ladzie
	kr(o, -1, -3.6, 11.4, 7.4, .7, MA) o:m(-1, -3.6, 12.1, 6.2, .8, .8, PAP) for i = -2, 2 do o:m(-1 + i * 1.1, -3.6, 12.1, .5, 3.2 - abs(i) * .5, .6, PAP) end o:m(-4.2, -3.6, 12.1, 1.8, 1.8, 1.2, PAP) o:m(2.4, -3.6, 12.1, .7, 2.6, .7, PAP) kr(o, 5, -4.4, 11.4, 2.8, 1.4, ZL) o:m(5, -4.4, 12.8, .8, .8, .7, ZLC)
	local s, e = stan == 1 and BOC or ZA, stan == 1 and (f % 2 == 0 and PL or CZ) or stan == 0 and WDJ or INK
	o:m(0, 3, 11.4, 6.4, 4.4, 5.4, s) o:m(0, 2.4, 16.4, 7.6, 5.6, 5, s) for q = -1, 1, 2 do o:m(q * 2.8, 1.6, 21.4, 2.2, 2, 1.8, s) o:m(q * 3, 1.6, 23, 1.3, 1.4, 1.4, s) o:m(q * 2.8, .5, 21.8, 1, .3, 1.2, RO) o:m(q * 1.7, -.6, 18.4, 1.7, .5, 1.6, e) o:m(q * 1.1, .5, 15.4, 1.7, .7, 1.5, CZ) end o:m(0, .4, 15.6, .9, .8, 1, PL) o:m(0, -.6, 17.4, 1, .5, .7, RO) kr(o, 0, 3.4, 21.2, 3.2, 1.8, CZ)
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: rys(e), e = 0 zamknięty, 1 otwarty
C.SCHOWKI = {
	{ n = "LOST PROPERTY BOX", dz = "karton", rys = function(e)
		local o = R.model(-16, 1.3)
		o:m(0, 0, 0, 14, 10, 8, DRJ) o:m(0, 0, 0, 14.6, 10.6, 1.2, DR) o:m(0, 0, 7, 14.8, 10.8, 1.4, DR) o:m(0, -5.2, 2, 8, .5, 4, WO) o:m(-1.8, -5.6, 3, .9, .3, 2, INK) o:m(-1, -5.6, 3, 1.4, .3, .8, INK) o:m(1, -5.6, 3, .9, .3, 2, INK) o:m(2, -5.6, 3, .9, .3, .8, INK) o:m(2, -5.6, 4.2, .9, .3, .8, INK)
		if e == 0 then o:m(0, 0, 8.4, 15, 11, 1.2, DRJ) for q = -1, 1, 2 do o:m(q * 4, 0, 9.4, 2, 11.2, .5, BO) end o:at(.2, .1, .96, 20):m(0, 0, 0, 5, 3, 1.2, CZ) -- zapomniana rękawiczka
		else o:m(0, 0, 7.6, 12, 8, .9, INK) for i, k in { PAL.i1dia, WDJ, PL, GRJ } do local a = i * 1.6 o:at(cos(a) * .4, sin(a) * .2, .7, i * 40, 1, 20):m(0, 0, 0, 2.4, 2, 4 + i % 2 * 2, k) end kr(o, 0, 0, 13.6, 7, .9, PL) kr(o, 0, 0, 13.7, 4.4, 1, WO) -- czyjaś aureola
			o:at(-.9, .2, 0, 0, 1, 0, -64):m(0, 0, 0, 13, 10, 1.2, DR) o:m(4, -7.4, 0, 2.6, 2.6, .8, ZL) o:m(-2, -8, 0, 2, 2, .7, ZLC) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "NUMBER DRUM", dz = "puszka", rys = function(e)
		local o = R.model(20, 1.3)
		for q = -1, 1, 2 do o:m(q * 7, 0, 0, 1.8, 7, 1.2, ZLC) o:m(q * 7, 0, 1, 1.6, 1.8, 7.6, ZL) end
		local b = o:at(0, 0, .72, 0, 1, e * 40) for _, q in { { 10.4, 5 }, { 5, 10.4 }, { 8.6, 8.6 } } do b:m(0, 0, -q[2] / 2, 11.4, q[1], q[2], CZ) for s = -1, 1, 2 do b:m(s * 5.8, 0, -q[2] / 2 * 1.06, 1, q[1] * 1.06, q[2] * 1.06, ZL) end b:m(0, 0, -q[2] / 2 * 1.02, 3, q[1] * 1.02, q[2] * 1.02, PAP) end
		if e == 1 then b:m(0, -5, -2.6, 6, 1, 5, INK) for i = 0, 7 do o:at(-.5 + i % 4 * .36, -.9 - i % 3 * .3, 0, i * 47):m(0, 0, 0, 2.6, 1.6, .6, i % 3 == 0 and PL or PAP) end o:m(4, -9, 0, 2.6, 2.6, .8, ZL) else b:m(0, -5.2, -2, 4.4, .5, 4, BO) b:m(0, -5.5, -.4, 1, .4, 1.4, ZL) end
		o:m(8.4, 0, 6.6, 2, 1.2, 1.2, ZLC) o:m(9.2, 0, 3.4, 1, 1, 4, ZLC) o:m(10, 0, 3, 2.4, 1.6, 1.6, CZ)
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "LOST HARP", dz = "g_dzwon", rys = function(e)
		local o = R.model(28, 1.3)
		o:m(0, 0, 0, 13, 5, 1.6, ZLC) o:m(0, 0, 1.4, 11, 4, 1, ZL) o:m(-4.6, 0, 2, 2, 2.4, 15, ZL) o:at(.46, 0, .2, 0, 1, 0, -18):m(0, 0, 0, 2.6, 3, 10, ZL) for i = 0, 5 do o:m(-3.4 + i * 1.7, 0, 16.4 - sin(i * .6) * 1.6 - i * .5, 2, 2.4, 1.8, ZL) end kr(o, -4.8, 0, 17, 3.6, 1.6, PL)
		if e == 0 then for i = 0, 3 do o:m(-2.8 + i * 1.7, 0, 2.4, .5, .5, 13.6 - i * 1.2, PAP) end o:at(.1, -.36, .3, 0, 1, 0, 8):m(0, 0, 0, 4, .4, 3, WO) o:m(.6, -4, 4, 2.6, .3, .6, CZ)
		else for i = 0, 3 do local s = o:at(-.28 + i * .17, 0, .24, 0, 1, i * 20 - 30, i * 16 - 20) s:m(0, 0, 0, .5, .5, 5 + i, PAP) s:m(.8, 0, 5 + i, 1.8, .5, .5, PAP) end o:m(-3, -5, 0, 2.6, 2.6, .8, ZL) o:m(1, -6, 0, 2, 2, .7, ZLC) o:m(4.6, -4.4, 0, 2.6, 2.6, .8, ZL) o:m(4.4, -4.6, .8, 1.4, 1.4, 1.4, RO) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "COMPLAINTS BOX", dz = "drewno", rys = function(e)
		local o = R.model(14, 1.3)
		o:m(0, 0, 0, 9, 7, 1.2, AT) o:m(0, 0, 1, 2.4, 2.4, 5, GR) o:m(0, 0, 6, 11, 8, 9.4, GRJ) o:m(0, 0, 6, 11.8, 8.8, 1.2, GR) o:m(0, 0, 14.6, 11.8, 8.8, 1.2, GR) o:m(0, -4.3, 12, 7, .5, 1.2, INK) o:m(0, -4.3, 7.8, 6.4, .5, 3, WO) for q = -1, 1, 2 do o:m(q * 1.6, -4.7, 9.4, .8, .3, .9, INK) end o:m(0, -4.7, 8.3, 2.4, .3, .5, INK) o:m(0, -4.7, 8.6, 1.4, .3, .5, INK)
		if e == 0 then for i = -1, 1 do o:at(i * .18, -.46, 1.2, 0, 1, 24 + i * 6, i * 14):m(0, 0, 0, 3, .6, 3.4, i == 0 and PAP or WO) end for i = 0, 3 do o:at(-.7 + i * .5, -.7 - i % 2 * .3, 0, i * 50):m(0, 0, 0, 3.4, 2.4, .5, PAP) end
		else o:at(0, .4, 1.56, 0, 1, -70):m(0, -4.4, 0, 11.8, 8.8, 1.2, GR) for i = 0, 9 do local a = i * .7 local z = 15 + i % 4 * 2.4 o:at(cos(a) * (.2 + i % 3 * .16), sin(a) * .3, z * .1, i * 36, 1, i * 20):m(0, 0, 0, 3, .5, 2.2, i % 4 == 0 and CZ or PAP) end o:m(4, -7, 0, 2.6, 2.6, .8, ZL) o:m(-4, -7.4, 0, 2, 2, .7, ZLC) o:m(0, -9, 0, 2.4, 2.4, .8, ZL) end
		return R.duszek(o, { prog = .5 })
	end },
}

-- ---------- znajdźki: po jednej na poziom ----------
-- list w butelce z rzeki dusz
C.BUTELKA = { n = "LETTER IN A BOTTLE", rys = function(f)
	local o = R.model(45, 1.35) for i = 0, 7 do local a = i * pi / 4 + f * .3 o:m(cos(a) * 6, sin(a) * 6, 0, 3, 3, .8 + (i + f) % 2 * .6, i % 2 == 0 and WD or WDJ) end
	local b = o:at(-.1, 0, .16 + (f % 4 < 2 and f % 2 * .05 or .05 - f % 2 * .05), 0, 1, 0, 24) kr(b, 0, 0, 0, 7, 9, DUC) kr(b, 0, 0, .8, 6, 1, WDJ) b:m(0, -3.4, 1.6, 4, .5, 6, WO) b:m(0, -3.7, 5.6, 2.6, .3, .6, INK) b:m(0, -3.7, 4, 2.6, .3, .6, INK) b:m(.8, -3.7, 2.2, 1.4, .3, 1, CZ) kr(b, 0, 0, 9, 4.6, 1.4, DUC) kr(b, 0, 0, 10.4, 3, 3, DU) b:m(0, 0, 13.2, 2.2, 2.2, 2, PAL.i1szn) b:m(-2.4, -2.6, 2, .8, .5, 5, PAP)
	return R.duszek(o, { prog = .5 })
end }
-- numerek 1: wszyscy na niego czekają
C.NUMEREK = { n = "TICKET NUMBER ONE", rys = function(f)
	local o = R.model(45, 1.35) kr(o, 0, 0, 0, 9, 1, BOC) kr(o, 0, 0, .8, 7, .9, CZ)
	local b = o:at(0, 0, .34 + (f % 4 < 2 and f % 2 * .06 or .06 - f % 2 * .06), f * 12 - 18) b:m(0, 0, 0, 9.4, 1.2, 12, PL) for i = 0, 4 do for q = -1, 1, 2 do b:m(q * 4.8, 0, i * 2.6, 1, 1.3, 1.2, INK) end end b:m(0, -.7, 1, 7.6, .4, 10, WO) b:m(.2, -1, 2.6, 1.8, .4, 6.6, CZ) b:m(-1, -1, 7.4, 1.4, .4, 1.2, CZ) b:m(.2, -1, 2, 4.4, .4, 1.2, CZ)
	for i = 0, 2 do local e = f * pi / 2 + i * 2.1 o:m(cos(e) * 7, sin(e) * 7, 6 + sin(e * 2) * 3, 1, 1, 1.8, i == 0 and PAP or PL) end
	return R.duszek(o, { prog = .5 })
end }
-- złoty młotek sędziego w wersji kieszonkowej
C.MLOTEK = { n = "POCKET GAVEL", rys = function(f)
	local o = R.model(45, 1.35) kr(o, 0, 0, 0, 10, 1.4, BOC) kr(o, 0, 0, 1.4, 8, 1, BO)
	local b = o:at(.1, 0, .4 + (f % 4 < 2 and f % 2 * .06 or .06 - f % 2 * .06), 0, 1, 0, -28 + f % 2 * 6) b:m(0, 0, -1, 1.8, 1.8, 11, ZLC) b:m(0, 0, -1.6, 2.6, 2.6, 1.6, ZL) for _, q in { { 5.4, 2.8 }, { 2.8, 5.4 }, { 4.6, 4.6 } } do b:m(0, 0, 11.6 - q[2] / 2, 9, q[1], q[2], ZL) for s = -1, 1, 2 do b:m(s * 4.8, 0, 11.6 - q[2] * .54, 1.4, q[1] * 1.08, q[2] * 1.08, PL) end end b:m(0, -2.9, 10.8, 2, .4, 2, CZ)
	for i = 0, 2 do local e = f * pi / 2 + i * 2.1 o:m(cos(e) * 7, sin(e) * 7, 7 + sin(e * 2) * 3, 1, 1, 1.8, i == 0 and PAP or PL) end
	return R.duszek(o, { prog = .5 })
end }

-- ---------- koty z zadaniami ----------
local function st(k) return function() return require(script.Parent.Kampania).st[k] and 1 or 0 end end
-- rzeka: majtek, któremu odpłynęła kaczka
local function kaczka(f)
	local o = R.model(35, 1.5) local b = o:at(0, 0, f % 2 * .05, 0) for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 6.4, sin(a) * 6.4, 0, 3, 3, .6, i % 2 == 0 and WD or WDJ) end
	kr(b, 0, 1.4, .4, 10.4, 2.6, PL) b:m(0, 1.6, 2.8, 8, 9, 1.6, PL) b:m(0, 6.4, 3, 4.4, 3, 2.2, PL) b:m(0, 7.8, 4.6, 3, 2, 1.8, PL) for q = -1, 1, 2 do b:m(q * 4.6, 2, 2.6, 1.6, 5, 2.4, ZL) end
	kr(b, 0, -1.6, 4, 4.4, 2, PL) b:m(0, -2, 5.6, 6, 5.4, 5, PL) b:m(0, -5.6, 6.2, 3.6, 2.6, .8, CZ) b:m(0, -5.4, 7, 3, 2.2, .9, RO) for q = -1, 1, 2 do b:m(q * 2, -4.8, 8, 1.3, .4, 1.7, INK) b:m(q * 2 - .3, -5, 9, .5, .3, .6, PAP) end
	-- marynarska czapeczka
	kr(b, 0, -1.8, 10.6, 5.4, 1.2, PAP) kr(b, 0, -1.8, 11.8, 3.4, .9, PAP) b:m(0, -4.5, 10.8, 1.6, .5, .8, GRJ)
	return R.duszek(o, { prog = .5 })
end
C.P1 = {
	MOWA = { kot = "i1majtek", n = "DECKHAND DRIP",
		nowe = "The ferry is late.\nThree hundred years late!\nAnd my DUCK drifted off.", ma = "Yellow. Squeaky. Brave.\nShe washed up somewhere\naway from the jetties.", gotowe = "QUACKSWORTH! My captain!\nHere, take this.\nWe float at dawn.", koniec = "She says the river\nis far too serious.",
		ile = st("i1kaczka"), trzeba = 1, zl = 5600, exp = 5000, rzecz = { k = "i1kaczka", tab = "CAPTAIN QUACKSWORTH", n = "DUCK RESCUED", m = kaczka }, nag = "butys", jak = 4 },
	RADAK = "The duck washed up on dry ash, off the plank roads. Listen for squeaking.",
	KOT = { "i1majtek", function(fut) return { fut = fut("bialy"), stroj = { t = GRJ, n = GR, b = AT, szal = CZ },
		tulow = function(b) for i = 0, 2 do b:m(0, -2.9, .8 + i * 2, 7, .5, .9, PAP) end b:m(0, -3.3, 5.2, 4, .6, 1.4, CZ) b:m(0, -3.5, 3.4, 1.4, .5, 2, CZ) kr(b, 0, 0, -.6, 12, 3, PAP) for q = -1, 1, 2 do b:m(q * 5, 0, -.7, 2.4, 3, 3.3, CZ) end end, -- koło ratunkowe
		glowa = function(h) kr(h, 0, .4, 9.4, 11, 1.8, PAP) kr(h, 0, .4, 11, 9, 1.6, PAP) kr(h, 0, .4, 9.4, 11.6, .9, GRJ) h:m(0, -5.2, 10.4, 2.4, .5, 1.6, ZL) h:m(4.4, 4.6, 6, 1.4, .8, 4, GRJ) h:m(5.6, 4.8, 5, 1.4, .8, 4, GRJ) end,
	} end },
}
-- pola oczekiwania: babcia z numerkiem 7
local function bilet7(f)
	local o = R.model(35, 1.5) kr(o, 0, 1, 0, 14, .5, PAL.i1popc) local b = o:at(0, 0, .1, 0, 1, -14 + f % 2 * 3)
	b:m(0, 0, 0, 9, 1.2, 12, WO) for i = 0, 3 do b:m(-3.4 + i * 2.3, 0, 12, 1.2, 1.2, .8, WO) end b:m(0, -.8, 9.4, 7, .4, 1.2, CZ) b:m(0, -.8, 7, 4.4, .4, 1.3, INK) b:m(1.6, -.8, 5, 1.4, .4, 2.4, INK) b:m(.6, -.8, 2.4, 1.4, .4, 2.8, INK) b:m(-3.6, -.8, .4, 1.2, .4, 1.2, RO) o:m(6, -3, .4, 2, 2, .8, PL) o:m(-6, -4, .4, 1.6, 1.6, .7, RO)
	return R.duszek(o, { prog = .5 })
end
C.P2 = {
	MOWA = { kot = "i1babcia", n = "GRANNY NEXT",
		nowe = "I am next, dearie!\nI was next in 1804 too.\nBut my TICKET blew away.", ma = "Number SEVEN. It hides\namong the candles,\nlike everything here.", gotowe = "Seven! My own seven!\nHave a present, dearie.\nNo peeking in line!", koniec = "They now serve\nnumber three.\nIt is moving FAST!",
		ile = st("i1bil7"), trzeba = 1, zl = 5900, exp = 5200, rzecz = { k = "i1bil7", tab = "TICKET NUMBER 7", n = "TICKET FOUND", m = bilet7 }, nag = "reces", jak = 4 },
	RADAK = "The ticket flew into the candle fields, far from the queue.",
	KOT = { "i1babcia", function(fut) return { fut = fut("popiel"), stroj = { t = PAL.i1diac, n = BO, b = BOC, szal = PAL.i1dia },
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 2.8, -2.9, .4, 1.6, .7, 6, PAL.i1dia) for i = 0, 2 do b:m(q * 2.8, -3.2, .8 + i * 2, .8, .4, .8, WO) end end -- chusta z frędzlami i robótka
			local r = b:at(0, -.46, .2) r:m(0, 0, 0, 4.4, 1.2, 2.4, WDJ) r:m(1, -.2, -2.4, 3, 1, 2.6, WDJ) for q = -1, 1, 2 do r:at(q * .16, 0, .16, 0, 1, 0, q * 34):m(0, -.4, 0, .5, .5, 5, ZL) end b:m(4, -4.8, -3, 3, 3, 2.6, WDJ) end,
		glowa = function(h) kr(h, 0, 2.6, 9, 7.6, 3.4, MA) kr(h, 0, 2.6, 12, 4.4, 1.6, MA) h:at(0, .26, 1.1, 0, 1, 0, 70):m(0, 0, -5, .7, .7, 11, ZL) -- kok z drutem, okulary na łańcuszku
			for q = -1, 1, 2 do h:m(q * 3.4, -6.6, 3.4, 4.2, .5, 3.6, ZL) h:m(q * 3.4, -6.9, 4, 3, .4, 2.4, DU) h:m(q * 5.8, -3, 2.4, .5, 6, .6, ZL) end h:m(0, -6.6, 5, 2, .5, .6, ZL) end,
	} end },
}
-- brama: odźwierny bez klucza
local function klucz(f)
	local o = R.model(35, 1.5) kr(o, 0, 1, 0, 15, .5, PAL.i1zar) local b = o:at(0, 0, .5 + (f % 2) * .05, 0, 1, 0, 58)
	b:m(0, 0, -6, 2.2, 2.2, 14, ZL) for i = 0, 7 do local a = i * pi / 4 b:m(cos(a) * 3.6, 0, 11 + sin(a) * 3.6, 2.4, 2, 2.4, i % 2 == 0 and PL or ZL) end b:m(0, -.6, 10.6, 2, 1.6, 2, CZ) for i = 0, 1 do b:m(2.2, 0, -5.4 + i * 3, 3.4, 2, 1.8, ZL) end b:m(3.6, 0, -4.4, 1.4, 2, 2.4, ZL) b:m(0, 0, 6.6, 3.4, 3.4, 1.2, ZLC)
	o:m(6, -5, .5, 4.4, 2.8, .6, WO) o:m(6, -5, 1.1, 2.6, .6, .2, INK)
	return R.duszek(o, { prog = .5 })
end
C.P3 = {
	MOWA = { kot = "i1odzwierny", n = "DOORMAN LATCH",
		nowe = "The gate KEY is gone!\nNow nobody gets in.\nNobody complains, too.", ma = "Big, gold, shaped like\na key. The ash hides it\nfar off the red carpet.", gotowe = "Click! Oh, lovely sound.\nThis fell off someone\nimportant. Keep it.", koniec = "Do wipe your paws.\nWe just had it ashed.",
		ile = st("i1klucz"), trzeba = 1, zl = 6300, exp = 5600, rzecz = { k = "i1klucz", tab = "KEY TO THE GATES", n = "GATE KEY FOUND", m = klucz }, nag = "zbrojas", jak = 4 },
	RADAK = "The gate key lies in the ash, well away from the red carpet.",
	KOT = { "i1odzwierny", function(fut) return { fut = fut("czarny"), stroj = { t = BO, n = BOC, b = INK, szal = ZL },
		tulow = function(b) for q = -1, 1, 2 do for i = 0, 2 do b:m(q * 1.6, -3.1, .8 + i * 2, 1, .5, 1, PL) end b:m(q * 4.4, -.2, 5.6, 2.4, 4.4, 1.2, ZL) for i = -1, 1 do b:m(q * 5.4, i * 1.4, 4.6, .7, .7, 1.2, ZL) end end b:m(0, -3, -.4, 7.4, .5, 1.1, ZL) for i = 0, 2 do b:at(.38, -.32, .06, 0, 1, 0, i * 24 - 24):m(0, 0, -3.4, .7, .5, 3.4, i == 1 and ZL or ZLC) end end, -- pęk zapasowych kluczy
		glowa = function(h) kr(h, 0, .4, 9.4, 11, 4.2, BO) kr(h, 0, .4, 13.4, 12, 1, BOC) kr(h, 0, .4, 9.4, 11.6, 1.2, ZL) h:m(0, -6.6, 9.2, 7.4, 2.4, .8, INK) h:m(0, -5.6, 11, 2.6, .5, 2, PL) h:at(0, -.66, .2, 0, 1, 0, 0):m(0, 0, 0, 6.4, .7, .9, MA) for q = -1, 1, 2 do h:m(q * 3.8, -6.6, 2.4, 1.4, .7, 1.4, MA) end end, -- liberyjna czapka i wąsy
	} end },
}
return C
