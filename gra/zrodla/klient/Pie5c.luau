--!native
--!optimize 2
-- Ostatnia brama, część trzecia: rzeczy krainy (krata z kłódką, rupiecie, ołtarzyk dziewięciu świec, schowki, znajdźki) i trzy koty z zadaniami, po jednym na poziom. Dokładają je Pie5.luau, Pie5p1.luau i Pie5p2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Na = require(script.Parent.Pie4n)
local C = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, kr, tar, kula, plomyk = PAL.tusz, PAL.papier, Na.kr, Na.tar, Na.kula, Na.plomyk
local CZ, CZC, CZJ, ISK, KO, KOC = PAL.i0law, PAL.i0lawc, PAL.i0lawj, PAL.i0iskr, PAL.i0kosc, PAL.i0koscc
local MU, MUC, MUJ, PL, PLC, ZL, ZLC, LA, LAC, LAJ = PAL.i5mur, PAL.i5murc, PAL.i5murj, PAL.i5pla, PAL.i5plac, PAL.i5zlo, PAL.i5zloc, PAL.i5lan, PAL.i5lanc, PAL.i5lanj
local FI, FIC, FIJ, DR, DRC, DRJ, OT, SL, SLC, SLJ, DU, DUJ = PAL.i5fio, PAL.i5fioc, PAL.i5fioj, PAL.i0dre, PAL.i0drec, PAL.i0drej, PAL.i5otch, PAL.i5sli, PAL.i5slic, PAL.i5slij, PAL.i0dusz, PAL.i0duszj
-- mała łapa z klocków na przedniej ścianie
local function lapka(o, x, y, z, k, c) o:m(x, y, z, 2.4 * k, .5, 1.8 * k, c) for i, q in { -1.5, -.5, .5, 1.5 } do o:m(x + q * k, y, z + (abs(q) > 1 and 1.9 or 2.6) * k, .8 * k, .5, 1.1 * k, c) end end
local function klodka(o, x, y, z, k, c) o:m(x, y, z, 5 * k, 2 * k, 4 * k, c or ZL) o:m(x, y - 1.1 * k, z + 1.6 * k, 1.2 * k, .5, 1.2 * k, INK) o:m(x, y - 1.1 * k, z + .7 * k, .7 * k, .5, 1.2 * k, INK) for q = -1, 1, 2 do o:m(x + q * 1.6 * k, y, z + 4 * k, .9 * k, .9 * k, 2.4 * k, LA) end o:m(x, y, z + 6 * k, 4.1 * k, .9 * k, .9 * k, LAJ) end

-- krata: żelazne pręty z kocimi uszami spięte łańcuchem, wyrastają z ziemi; e = wysokość 0..6
function C.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.4, 10, .8, MUC) o:m(0, 0, .8, 2.8, 9.6, .3, INK)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4
	for i = -2, 2 do local z = h - abs(i) % 2 * 1.6 o:m(0, i * 2, .8, 1.2, 1.1, z, i % 2 == 0 and LA or LAC) o:m(0, i * 2, z + .8, 1.8, 1.6, 1.1, ZL) for q = -1, 1, 2 do o:m(0, i * 2 + q * .5, z + 1.9, 1.1, .6, .9, ZL) end end
	for _, z in { .22, .72 } do o:m(0, 0, h * z + .8, 1.7, 9.8, 1.1, LAC) end
	if h > 12 then for i = 0, 4 do o:m(i % 2 * .5 + 1, -4 + i * 2, h * .5 + abs(i - 2) * .8, .9, 1.9, 1.3, i % 2 == 0 and LAJ or LA) end for q = -1, 1, 2 do klodka(o:at(q * .14, 0, h * .042, q * 90), 0, 0, 0, .9) end end
	return R.duszek(o, { prog = .5 })
end
-- co pęka pod kotkiem: 1 = urna z łapą, 2 = stos rybich ości, 3 = kryształy w donicy, 4 = skrzynka psich ciastek
C.RUP = { 1, 2, 4, 3, 1, 4 }
C.RUPKOL = { { MU, MUJ, FI }, { KO, KOC, PAP }, { FI, FIJ, MUC }, { DR, KO, DRJ } }
function C.rupiec(typ, f)
	local o = R.model(f * 23 - 30, 1.05)
	if typ == 1 then
		kr(o, 0, 0, 0, 5, 1.2, MUC) kr(o, 0, 0, 1, 7.6, 2.4, MU) kr(o, 0, 0, 3.2, 9.4, 3.8, MU) kr(o, 0, 0, 6.8, 7.4, 1.8, MU) kr(o, 0, 0, 8.4, 5, 1.2, ZL) kr(o, 0, 0, 9.4, 6.6, 1.2, MUJ) lapka(o, 0, -4.8, 3.4, 1, f % 2 == 0 and ZL or FIJ) for q = -1, 1, 2 do o:m(q * 5.2, 0, 4.6, 1.4, 1.4, 3, MUJ) o:m(q * 1.9, 0, 10.4, 2, 1.6, 1.8, MU) end
	elseif typ == 2 then
		for i = 0, 4 do local b = o:at(sin(i * 2.2 + f) * .28, cos(i * 1.9 + f) * .24, i * .16, i * 67 + f * 20, 1, 0, i % 2 * 14 - 7) b:m(0, 0, 0, 8, .8, .9, KO) for j = -2, 2 do b:m(j * 1.4, 0, -.8, .6, .8, 2.6 - abs(j) * .4, KOC) end b:m(-5, 0, -.8, 2.8, 1.4, 2.6, KO) b:m(-5.4, -.8, .4, .7, .3, .7, INK) for q = 0, 1 do b:m(4.8, 0, -1.2 + q * 1.8, 1.8, .7, 1.2, KO) end end
	elseif typ == 3 then
		kr(o, 0, 0, 0, 6.6, 4, MUC) kr(o, 0, 0, 3.6, 8, 1.4, MUJ) for i, q in { { 0, 0, 9, 2.6 }, { -2.2, .6, 6, 2 }, { 2.2, -.4, 6.6, 2 }, { .4, -2.4, 4.4, 1.8 }, { -.6, 2.4, 5.4, 1.8 } } do local b = o:at(q[1] * .1, q[2] * .1, .5, 0, 1, -q[2] * 5, q[1] * 6) b:m(0, 0, 0, q[4], q[4], q[3] * .7, i % 2 == 0 and FI or FIJ) b:m(0, 0, q[3] * .7, q[4] * .6, q[4] * .6, q[3] * .34, i == 1 and PAP or FIJ) end
	else
		o:m(0, 0, 0, 10, 8, 6, DR) for i = -1, 1 do o:m(i * 3.2, -4.1, .4, .5, .4, 5.4, DRC) end for q = -1, 1, 2 do o:m(q * 4.8, 0, 0, 1.2, 8.6, 6.6, DRC) end o:m(0, -4.4, 2.2, 5, .5, 1.4, KO) for q = -1, 1, 2 do o:m(q * 2.7, -4.4, 1.7, 1.4, .5, 2.4, KO) end
		for i = 0, 5 do local b = o:at((i % 3 - 1) * .3, (floor(i / 3) - .5) * .3, .62 + i % 2 * .12, i * 50 + f * 20, 1, 12) b:m(0, 0, 0, 3, 1.1, 1.1, KO) for q = -1, 1, 2 do b:m(q * 1.7, 0, -.4, 1.2, 1.9, 1.8, KO) end end
	end
	return R.duszek(o, { prog = .5 })
end
-- ołtarzyk: kot z kamienia i dziewięć świec, po jednej na życie. stan 0 = czeka, 1 = płoną wszystkie, 2 = zgasły
function C.oltarz(stan, f)
	local o = R.model(0, 1.7)
	kr(o, 0, 0, 0, 17, 1.6, MUC) kr(o, 0, 0, 1.6, 14, 1.4, PLC) kr(o, 0, .6, 3, 7, 2, PL)
	o:m(0, 1.4, 5, 5.6, 5, 4, MU) o:m(0, 1, 8.6, 4.6, 4, 2.6, MU) for q = -1, 1, 2 do o:m(q * 1.3, -1.4, 5, 1.7, 2, 4.6, MUJ) end o:m(0, .4, 10.8, 4.4, 3.4, .8, ZL)
	o:m(0, .2, 11.4, 6, 5, 4.6, MU) o:m(0, -2.4, 11.6, 3, .8, 1.8, MUJ) o:m(0, -2.9, 12.8, 1, .4, .7, INK) for q = -1, 1, 2 do o:m(q * 1.9, .2, 15.8, 2, 1.8, 1.4, MU) o:m(q * 2, .2, 17, 1.2, 1.2, 1.2, MU) o:m(q * 1.5, -2.5, 13.4, 1.4, .5, stan == 1 and 1.5 or .6, stan == 1 and DUJ or stan == 2 and INK or ISK) end
	for i = 0, 8 do local a = i * 2 * pi / 9 + pi / 2 local x, y = cos(a) * 6, sin(a) * 6 local h = 2 + i % 3 * .7 kr(o, x, y, 3, 1.8, h, PAP) o:m(x, y, 3 + h, .4, .4, .6, INK) if stan == 1 or stan == 0 and i % 3 == 0 then o:m(x, y, 3.4 + h, 1.3, 1.3, 1.6 + (i + f) % 2 * .6, stan == 1 and DU or CZJ) o:m(x, y, 4.6 + h, .7, .7, 1.2 + (i + f) % 2 * .7, stan == 1 and DUJ or ISK) elseif stan == 2 then o:m(x + f % 2 * .4, y, 4.4 + h, .7, .7, 1.4, MUJ) end end
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: rys(e), e = 0 zamknięty, 1 otwarty
C.SCHOWKI = {
	{ n = "DOGGY TREAT JAR", dz = "g_p4szklo", rys = function(e)
		local o = R.model(14, 1.3) local SZ = PAL.i5niej kr(o, 0, 0, 0, 10, 1.4, MUC)
		if e == 0 then kr(o, 0, 0, 1.4, 11, 9.4, SZ) for i = 0, 8 do local a = i * 2.4 o:m(cos(a) * 4.6, sin(a) * 4.6, 2 + i % 4 * 2, 2.6, 1.6, 1.2, i % 2 == 0 and KO or DRJ) end o:m(0, -5.8, 4, 7, .6, 3.6, PAP) o:m(0, -6.2, 5.2, 3.4, .4, 1, CZ) for q = -1, 1, 2 do o:m(q * 1.9, -6.2, 4.8, 1, .4, 1.8, CZ) end kr(o, 0, 0, 10.6, 9, 1.6, CZ) kr(o, 0, 0, 12, 4, 1.4, CZC) for q = -1, 1, 2 do o:m(q * 1.6, 0, 13.2, 1.6, 1.2, 1.4, CZC) end
		else for i = 0, 5 do local a = i * pi / 3 o:at(cos(a) * .5, sin(a) * .5, .14, i * 60, 1, 12):m(0, 0, 0, 3, .7, 3 + i % 3 * 2, SZ) end for i = 0, 11 do local a = i * 2.4 o:at(cos(a) * (.3 + i % 4 * .22), sin(a) * (.3 + i % 3 * .24) - .2, .1, i * 40):m(0, 0, 0, 3, 1.2, 1.1, i % 2 == 0 and KO or DRJ) end o:at(.8, .5, 0, 20, 1, 0, 24):m(0, 0, 0, 8, 8, 1.4, CZ) for i = 0, 2 do o:m(-3 + i * 3, -8, .4, 2.2, 2.2, .8, ZL) end end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "HOLLOW ARMOR", dz = "rzmetal", rys = function(e)
		local o = R.model(-12, 1.3) o:m(0, 0, 0, 9, 8, 1.4, DRC)
		if e == 0 then for q = -1, 1, 2 do o:m(q * 1.9, 0, 1.4, 2.6, 2.8, 5.4, LA) o:m(q * 1.9, -.8, 1.4, 2.9, 4, 1.4, LAC) o:m(q * 5, 0, 8, 2.2, 2.4, 5.6, LAC) kr(o, q * 4.8, 0, 12, 3.8, 1.8, LAJ) end o:m(0, 0, 6.4, 7.8, 5.4, 7, LA) o:m(0, -2.9, 7.6, 5, .6, 4.6, LAJ) lapka(o, 0, -3.3, 8.4, .8, ZL) o:m(0, 0, 13.6, 6.4, 5.4, 4.6, LA) o:m(0, -2.8, 15, 4.6, .4, 1.2, INK) for q = -1, 1, 2 do o:m(q * 1, -3, 15.2, .8, .4, .8, ISK) o:m(q * 2.2, 0, 18, 1.8, 1.6, 1.8, LA) end for i = 0, 2 do o:m(0, -1 + i * 1.6, 18.2 + (1 - abs(i - 1)), 1.4, 1.8, 2.2, CZ) end
		else for q = -1, 1, 2 do o:m(q * 1.9, 0, 1.4, 2.6, 2.8, 4.4, LA) o:m(q * 1.9, -.8, 1.4, 2.9, 4, 1.4, LAC) end o:at(-.7, -.2, .1, 30, 1, 0, 80):m(0, 0, 0, 7.6, 5.4, 6.6, LA) local h = o:at(.8, -.6, 0, -30, 1, 0, 20) h:m(0, 0, 0, 6.4, 5.4, 4.6, LA) h:m(0, -2.8, 1.4, 4.6, .4, 1.2, INK) for q = -1, 1, 2 do h:m(q * 2.2, 0, 4.4, 1.8, 1.6, 1.8, LA) end o:m(0, 0, 5.6, 2.6, 2.2, 2, MUJ) for q = -1, 1, 2 do o:m(q * .8, 0, 7.4, .8, .8, .8, MUJ) o:m(q * .6, -1.2, 6.6, .4, .3, .5, INK) end for i = 0, 4 do o:m(-6 + i * 2.8, -8 + i % 2 * 1.4, 0, 2.2, 2.2, .8, i % 2 == 0 and ZL or ZLC) end end -- w środku mieszkała mysz
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "LITTER BOX OF DOOM", dz = "grzeb", rys = function(e)
		local o = R.model(18, 1.3) o:m(0, 0, 0, 15, 11, 3.4, FIC) o:m(0, 0, 2.6, 16, 12, 1.2, FI) o:m(0, 0, 3.6, 14, 10, .4, PLC) for i = 0, 7 do o:m(sin(i * 2.4) * 5.4, cos(i * 1.7) * 3.6, 3.8, 1.4, 1.2, .4 + i % 2 * .3, i % 2 == 0 and PL or MUJ) end for q = -1, 1, 2 do o:m(q * 5, -5.8, .8, 1.6, .5, 1.6, ISK) o:m(q * 5, -6.1, 1, .6, .3, 1.2, INK) end for i = -2, 2 do o:m(i * 1.4, -5.8, .4 + i % 2 * .3, 1, .5, 1.2, PAP) end
		if e == 0 then local l = o:at(.4, 0, .38, 30, 1, 0, 24) l:m(0, 0, 0, 1, 1, 8, ZL) l:m(0, 0, -.4, 3.4, 3, 1, ZLC) kr(o, -3, 1, 3.8, 5, 1.6, PL) kr(o, -3, 1, 5.2, 3, 1.2, PL)
		else kr(o, -2, 0, 3.9, 6.4, .3, INK) for i = 0, 8 do local a = i * .7 o:m(cos(a) * 9, sin(a) * 7, 0, 1.6, 1.6, .7, PL) end for i = 0, 3 do o:m(-4 + i * 2, i % 2 * 1.6 - 1, 4 + i % 2 * .6, 2.2, 2.2, .8, i % 2 == 0 and ZL or ZLC) end o:at(.9, -.7, 0, 60, 1, 86):m(0, 0, 0, 1, 1, 8, ZL) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "BIG DOG'S TOY CHEST", dz = "drewno", rys = function(e)
		local o = R.model(-20, 1.3) o:m(0, 0, 0, 15, 9, 7, DR) for _, x in { -6.4, 0, 6.4 } do o:m(x, 0, 0, 1.6, 9.4, 7.2, ZLC) end for i, k in { CZ, SL, FI } do lapka(o, (i - 2) * 3.4, -4.8, 2, .8, k) end
		if e == 0 then o:m(0, 0, 7, 15.6, 9.6, 1.8, DRC) o:m(0, 0, 8.8, 13, 7, 1.4, DR) o:m(0, -5, 6, 3, .7, 2.4, ZL)
		else o:at(0, .4, .7, 0, 1, -72):m(0, 4.6, 0, 15.6, 9.6, 1.8, DRC) o:m(0, 0, 6.6, 13, 7, .7, INK) kula(o, -4, 0, 6.6, 5, SL, SLC) o:m(1, -.6, 7, 6, 1.4, 1.4, KO) for q = -1, 1, 2 do o:m(1 + q * 3.2, -.6, 6.4, 1.6, 2.4, 2.4, KO) end o:at(.5, .1, .7, 20, 1, 0, 20):m(0, 0, 0, 1.2, 1.2, 6, CZ) kula(o, 5, 1, 9, 3, CZ, CZC) for i = 0, 3 do o:m(-5 + i * 3.2, -7.4 - i % 2, 0, 2.4, 2.4, .8, i % 2 == 0 and ZL or ZLC) end end
		return R.duszek(o, { prog = .5 })
	end },
}

-- ---------- znajdźki: po jednej na poziom ----------
local function podest(o, k, kc) kr(o, 0, 0, 0, 10, 1.4, kc) kr(o, 0, 0, 1.4, 8, 1, k) end
local function iskry(o, f) for i = 0, 2 do local e = f * pi / 2 + i * 2.1 o:m(cos(e) * 7, sin(e) * 7, 7 + sin(e * 2) * 3, 1, 1, 1.8, i == 0 and PAP or ISK) end end
C.KLODKA = { n = "THE LOVERS' PADLOCK", rys = function(f) -- serce z dwoma imionami, klucz wrzucili w przepaść
	local o = R.model(45, 1.35) podest(o, MUJ, MUC) local b = o:at(0, 0, .34 + f % 2 * .05, 0, 1, 0, f % 4 < 2 and 5 or -5) for q = -1, 1, 2 do b:m(q * 2, 0, 3.4, 3.8, 2.4, 3.2, q < 0 and CZ or PAL.i5ton) b:m(q * 1.6, 0, 6.6, 1, 1, 2.6, LA) end b:m(0, 0, 1.4, 6.4, 2.4, 2.6, ZL) b:m(0, 0, .2, 3.6, 2.4, 1.4, ZL) b:m(0, 0, 9, 4.2, 1, 1, LAJ) b:m(0, -1.4, 2.4, 1.2, .4, 1.2, INK) b:m(0, -1.4, 1.4, .7, .4, 1.2, INK) iskry(o, f) return R.duszek(o, { prog = .5 })
end }
C.ZYCIE = { n = "SOMEBODY'S SEVENTH LIFE", rys = function(f) -- czyjeś życie w słoiku
	local o = R.model(45, 1.35) podest(o, FI, FIC) kr(o, 0, 0, 2.6, 7.6, 1, LAC) kr(o, 0, 0, 9.8, 6, 1.4, ZL) for i = 0, 3 do local a = i * pi / 2 + .78 o:m(cos(a) * 4.6, sin(a) * 4.6, 3.4, .6, .6, 6.4, PAL.i5niej) end local b = o:at(sin(f * pi / 2) * .06, 0, .42 + f % 2 * .07) b:m(0, 0, 0, 3.8, 3.2, 3.4, DU) b:m(0, 0, .6, 4.4, 2.8, 2, DUJ) for q = -1, 1, 2 do b:m(q * 1.3, 0, 3.2, 1.3, 1.1, 1.4, DU) b:m(q * .9, -1.7, 1.4, .8, .4, f % 4 == 3 and .3 or 1, INK) end b:m(0, 0, -1.2, 2, 2, 1.4, DU) iskry(o, f) return R.duszek(o, { prog = .5 })
end }
C.OBROZA = { n = "THE FIRST COLLAR", rys = function(f) -- obroża szczeniaka, trzy imiona na jednej blaszce
	local o = R.model(45, 1.35) podest(o, CZ, CZC) local b = o:at(0, 0, .4 + f % 2 * .05, 0, 1, 24) for i = 0, 11 do local a = i * pi / 6 b:m(cos(a) * 4.6, sin(a) * 4, 1, 2.6, 2.4, 1.8, ({ CZ, SL, FI })[floor(i / 4) + 1]) if i % 2 == 0 then b:m(cos(a) * 5.6, sin(a) * 5, 1.5, 1, 1, 1, ZL) end end tar(b, 0, -5.4, -1, 3.6, 1, ZL) for i = -1, 1 do b:m(i * .9, -6, -1.4, .6, .4, 1, ({ CZ, SLC, FI })[i + 2]) end iskry(o, f) return R.duszek(o, { prog = .5 })
end }

-- ---------- koty z zadaniami ----------
local function st(k) return function() return require(script.Parent.Kampania).st[k] and 1 or 0 end end
-- mosty: latarniczka, która bez latarni boi się ciemności pod mostem
local function latarnia(f)
	local o = R.model(30, 1.5) kr(o, 0, 0, 0, 14, .5, PAL.i5zie) local b = o:at(0, 0, .06, 0, 1, 0, f % 2 * 3 - 2) kr(b, 0, 0, 0, 7, 1.4, ZLC) for _, x in { -2.6, 2.6 } do for _, y in { -2.6, 2.6 } do b:m(x, y, 1.4, .8, .8, 6, ZL) end end plomyk(b, 0, 0, 1.6, 1.3, f) kr(b, 0, 0, 7.4, 7.4, 1.2, ZL) kr(b, 0, 0, 8.6, 4.6, 1.4, ZLC) for q = -1, 1, 2 do b:m(q * 1.6, 0, 9.8, 1.5, 1.3, 1.5, ZL) b:m(q * 1.8, 0, 11, .7, .7, 2, LAC) end b:m(0, 0, 12.8, 4.2, .7, .7, LAC) return R.duszek(o, { prog = .5 })
end
C.P1 = {
	MOWA = { kot = "i5most", n = "BRIDGET",
		nowe = "I keep the bridges.\nI hear hissing below.\nAnd I lost my LANTERN!", ma = "Brass, warm, with ears.\nIt rolled off when\nthe bridge hissed back.", gotowe = "Light! Now I can see\nwhat hisses down there.\n...Take this. Go faster.", koniec = "Mind the gap.\nThe gap minds you.",
		ile = st("i5p1lamp"), trzeba = 1, zl = 8500, exp = 7500, rzecz = { k = "i5p1lamp", tab = "BRIDGET'S LANTERN", n = "LANTERN FOUND", m = latarnia }, nag = "zbrojas", jak = 4 },
	RADAK = "The lantern still burns. Look for a warm light off the marble road.",
	KOT = { "i5most", function(fut) return { fut = fut("bury"), stroj = { t = PAL.i5tonc, n = MUC, b = DRC, szal = ZL },
		tulow = function(b) b:m(0, -3, 0, 7, .5, 2, PAL.i5ton) for q = -1, 1, 2 do b:m(q * 3, -3.1, 2.4, 1.2, .6, 4, LAJ) end b:m(0, -3.2, 3.6, 2, .6, 2, ZL) local l = b:at(.62, -.2, .2) for i = 0, 6 do kr(l, 0, 0, -1 + i * .5, 3.4 - i % 2 * .5, .5, i % 2 == 0 and KO or KOC) end end, -- zwój liny przy pasie
		glowa = function(h) kr(h, 0, .4, 9.2, 12, 1.2, LAC) kr(h, 0, .4, 10.2, 9, 2.6, LA) kr(h, 0, .4, 12.6, 5, 1, LAJ) h:m(0, -4.6, 10.6, 2.6, .8, 2, ZL) h:m(0, -5.2, 11, 1.2, .5, 1.2, ISK) for q = -1, 1, 2 do h:m(q * 5.2, 1, 3, 1.4, 2.4, 6, DRJ) end end, -- hełm z lampką i warkocze
	} end },
}
-- sale: kot na dziewiątym życiu, który spisał, czego już nie zdąży zepsuć
local function lista(f)
	local o = R.model(35, 1.5) kr(o, 0, 0, 0, 13, .5, PAL.i5zie) local b = o:at(0, .1, .1, 0, 1, -24 + f % 2 * 3) b:m(0, 0, 0, 8, .7, 11, PAP) b:m(0, -.6, 10.4, 9, 1.8, 1.6, PAL.karton) b:m(0, -.6, -.4, 9, 1.8, 1.4, PAL.karton) for i = 0, 7 do b:m(-.4 + i % 2 * .4, -.5, 9 - i * 1.1, i % 2 == 0 and 4.6 or 3.8, .4, .5, INK) b:m(-3, -.5, 8.9 - i * 1.1, .8, .4, .8, i < 7 and SLC or CZ) end return R.duszek(o, { prog = .5 })
end
C.P2 = {
	MOWA = { kot = "i5dzien", n = "NEARLY NINE NED",
		nowe = "Eight lives gone.\nI made a TO-DO LIST\nfor the last one.", ma = "Number one on the list:\nDO NOT LOSE THE LIST.\nWell. Too late.", gotowe = "My list! Let's see...\n'Help a stranger.'\nHere! Done! Next!", koniec = "Next on the list:\n'Do not pet the dog.'\nWhich head, though?",
		ile = st("i5p2lista"), trzeba = 1, zl = 8900, exp = 7800, rzecz = { k = "i5p2lista", tab = "NED'S TO-DO LIST", n = "TO-DO LIST FOUND", m = lista }, nag = "helms", jak = 4 },
	RADAK = "A long scroll with eight green ticks. It is somewhere away from the red carpet.",
	KOT = { "i5dzien", function(fut) return { fut = fut("popiel"), stroj = { t = PAL.i5sztc, n = MUC, b = INK, szal = PAP },
		tulow = function(b) b:m(0, -3, 0, 7.4, .5, 7, PAL.i5psi) for i = 0, 2 do b:m(0, -3.4, 1 + i * 2, 1, .5, 1, ZL) end for i, q in { { -2.2, 5 }, { 2, 2.4 }, { -1.8, 1 } } do b:at(q[1] * .1, -.34, q[2] * .1, 0, 1, 0, i * 40):m(0, 0, -1, 2.8, .4, .9, PAP) end end, -- szlafrok w plastrach
		glowa = function(h) for i = 0, 8 do local a = i * 2 * pi / 9 h:m(cos(a) * 5.6, sin(a) * 5, 11.6, 1.4, 1.4, 1.4, i < 8 and MUC or ISK) end h:at(.3, -.6, .7, 0, 1, 0, 40):m(0, 0, -1.4, 3.4, .5, 1, PAP) h:at(.3, -.61, .7, 0, 1, 0, -50):m(0, 0, -1.4, 3.4, .5, 1, PAP) h:m(-2.6, -6.4, 1.4, 1.6, .5, .5, INK) end, -- nad głową licznik żyć: osiem zgasło
	} end },
}
-- przed bramą: niania Cerberusa, jedyna, która pamięta kołysankę
local function nuty(f)
	local o = R.model(30, 1.5) kr(o, 0, 0, 0, 13, .5, PAL.i5zie) local b = o:at(0, 0, .12 + f % 2 * .04, 0, 1, -30, f % 2 * 4 - 2) b:m(0, 0, 0, 9, .6, 10, PAP) for i = 0, 2 do for j = 0, 2 do b:m(0, -.5, 7.4 - i * 2.8 + j * .7, 7.6, .3, .25, MUJ) end for j = 0, 2 do local x = -2.6 + j * 2.4 b:m(x, -.7, 7.3 - i * 2.8 + (i + j) % 2 * .6, 1, .4, .8, ({ CZ, SLC, FI })[i + 1]) b:m(x + .4, -.7, 7.8 - i * 2.8 + (i + j) % 2 * .6, .3, .4, 1.6, ({ CZ, SLC, FI })[i + 1]) end end
	for i = 0, 1 do local z = o:at((i * 2 - 1) * .6, -.4, 1.1 + (f + i) % 3 * .14) z:m(0, 0, 0, 1.4, .6, 1.1, FIJ) z:m(.5, 0, .8, .4, .5, 2.2, FIJ) end return R.duszek(o, { prog = .5 })
end
C.P3 = {
	MOWA = { kot = "i5niania", n = "NANNY LULLA",
		nowe = "He was such a good\npuppy. All three of him.\nI sang him to sleep.", ma = "Three verses, one per\nhead. But my SHEET MUSIC\nblew away in a howl!", gotowe = "Yes! La la, big doggy...\nSing it to him, dear.\nAnd wear something warm.", koniec = "Left head is hungry,\nmiddle one is sticky,\nright one is just sad.",
		ile = st("i5p3nuty"), trzeba = 1, zl = 9500, exp = 8400, rzecz = { k = "i5p3nuty", tab = "THE OLD LULLABY", n = "LULLABY FOUND", m = nuty }, nag = "reces", jak = 4 },
	RADAK = "The page has red, green and purple notes. The wind likes to hide it behind things.",
	KOT = { "i5niania", function(fut) return { fut = fut("bialy"), stroj = { t = FI, n = FIC, b = FIC, szal = PAL.i5roz },
		tulow = function(b) b:m(0, -3, -.6, 6, .6, 6.6, PAP) for q = -1, 1, 2 do b:m(q * 2, -3.1, 5.6, 1.2, .5, 2.2, PAP) end lapka(b, 0, -3.4, 1.2, .8, PAL.i5roz) local k = b:at(-.6, -.3, .16) kr(k, 0, 0, -2, 4, 2.4, DRJ) k:m(0, 0, .4, 2, 1, 1, KO) end, -- fartuch i koszyk z ciastkami
		glowa = function(h) kr(h, 0, .8, 9, 9, 1.6, PAP) kr(h, 0, 1.4, 10.4, 6, 3, MUJ) kr(h, 0, 1.4, 13, 3.4, 1.4, MUJ) for q = -1, 1, 2 do tar(h, q * 2.6, -6.4, 3.6, 3.4, .5, ZL) tar(h, q * 2.6, -6.7, 3.6, 2.2, .4, PAL.i5niej) end h:m(0, -6.5, 3.8, 2, .4, .5, ZL) end, -- czepek, kok i okulary
	} end },
}
return C
