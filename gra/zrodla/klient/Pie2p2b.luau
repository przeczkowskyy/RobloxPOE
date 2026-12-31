--!native
--!optimize 2
-- Boss: SMITHY SMOG. Kowal o brzuchu z prawdziwego pieca: ma w nim drzwiczki, ruszt i ogień, na głowie rurę od piecyka, a wąsy i brodę z dymu.
-- Zwykły atak: ciska młotem w kowadło obok kotka i dopiero kowadło sypie iskrami. Jego pomysł: na oczach kotka wykuwa broń, którą zaraz uderzy, więc kształt mówi, gdzie nie stać. Kuta broń pęka na kowadle, więc warto za nim stanąć.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local M = { SK = 2.25 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local BL, BLC, BLJ, BLK, ZE, ZEC, ZEJ = PAL.i2bl, PAL.i2blc, PAL.i2blj, PAL.i2blk, PAL.i2zel, PAL.i2zelc, PAL.i2zelj
local LA, LAJ, LAC, ZR, ZRJ = PAL.i2law, PAL.i2lawj, PAL.i2lawc, PAL.i2zar, PAL.i2zarj
local PT, PTC, PTJ, MO, MOC = PAL.i2pat, PAL.i2patc, PAL.i2patj, PAL.i2mos, PAL.i2mosc
local SK, SKC, RO, PR, PRC, WE, WO, WOJ = PAL.i2sko, PAL.i2skoc, PAL.i2roz, PAL.i2par, PAL.i2parc, PAL.i2weg, PAL.i2wod, PAL.i2wodj
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function tarcza(o, x, y, z, r, g, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], g, r * q[2], k) end end

-- ---------- broń prosto z kowadła: 1 miecz, 2 sierp, 3 młot, 4 włócznia. Części { x, z od dłoni, szer, gł, dł, barwa } ----------
local BRON = {
	{ { 0, -2, 1.6, 1.6, 4, SKC }, { 0, 2, 7, 2, 1.6, MO }, { 0, 3.6, 3.8, 1.3, 4.4, LAJ }, { 0, 8, 3.8, 1.3, 4, LAJ }, { 0, 12, 3.8, 1.3, 3.4, LAJ }, { 0, 15.4, 2.6, 1.3, 1.6, LAJ }, { 0, 17, 1.2, 1.3, 1.2, LAJ }, { 0, 3.8, 1.3, 1.9, 12, ZR } },
	{ { 0, -2, 1.7, 1.7, 5, SKC }, { 0, 2.6, 3, 2.2, 1.4, MO } },
	{ { 0, -2, 1.7, 1.7, 6, SKC }, { 0, 4, 1.7, 1.7, 6, SKC }, { 0, 9, 12, 6.4, 6.4, LAJ }, { 0, 9.6, 13.4, 5, 5, LA }, { 0, 10, 8, 6.9, 4.2, ZR }, { 0, 15, 3, 3, 1.2, MO } },
	{ { 0, -9, 1.5, 1.5, 9, SKC }, { 0, 0, 1.5, 1.5, 10, SKC }, { 0, 9.4, 3.2, 2.2, 1.4, MO }, { 0, 10.8, 4.6, 1.4, 2.6, LAJ }, { 0, 13.4, 3.2, 1.4, 2.4, LAJ }, { 0, 15.8, 1.6, 1.4, 2.2, LAJ }, { 0, 11, 1.4, 2, 5.4, ZR } },
}
for i = 0, 9 do local a = math.rad(200 - i * 24) table.insert(BRON[2], { 4.6 + cos(a) * 5.4, 8.6 + sin(a) * 6 - 1.4, 3.4 - i * .14, 1.4, 3.2 - i * .16, i % 2 == 0 and LAJ or ZR }) end
-- c = zaczep w dłoni, broń rośnie w dół osi z (gora: w górę); ile = jaka część już wykuta, pekl = ułamana
local function bron(c, n, ile, gora, zimna)
	local l = BRON[n] local k = floor(#l * (ile or 1) + .5)
	for i = 1, k do local q = l[i] local kol = q[6] if zimna then kol = kol == LAJ and BLJ or kol == ZR and BLK or kol == LA and BL or kol end c:m(q[1], 0, gora and q[2] or -q[2] - q[5], q[3], q[4], q[5], kol) end
end

-- ---------- pozy ----------
-- pr = prawa łapa (z młotem), le = lewa: { pochylenie (minus = do przodu), w bok, zgięcie }; ml = trzyma młot, br = numer broni w dłoni, drz = drzwiczki otwarte (0-1), gr = grubość brzucha, ogn = siła ognia, nogi = "wiadro"
local POZ = {
	stoi = function(f) local s = ({ 0, .5, 1, .5 })[f + 1] return { z = s * .4, pr = { -14, 26 + s * 2, -40 }, le = { -6, 30 + s * 3, -26 }, ml = true, dym = f, gr = 1 + s * .02 } end,
	idzie = function(f) local a = f / 8 * 2 * pi local s = sin(a) return { s = s, z = abs(cos(a)) * 1, chyl = 4, bok = s * 7, pr = { s * 26 - 10, 28, -34 }, le = { -s * 26, 30, -28 }, ml = true, dym = floor(f / 2) } end,
	-- rzut młotem: 0 zamach, 1 puszcza, 2 czeka z wyciągniętą łapą
	rzut = function(f) return ({ { chyl = -12, tul = 26, pr = { -176, 26, -30 }, le = { -50, 30, -30 }, ml = true, oko = "zly" }, { chyl = 18, tul = -18, pr = { -88, 4, 0 }, le = { 24, 40, -30 }, oko = "zly", ust = true }, { chyl = 0, pr = { -112, 30, -6 }, le = { -10, 40, -60 }, oko = "zwykle", ust = true, dym = 2 } })[f + 1] end,
	-- kuje: 0 młot w górze, 1 bum
	kuje = function(f) return f == 0 and { chyl = -10, pr = { -170, 14, -20 }, le = { -64, -4, -10 }, ml = true, oko = "zly", dym = 1, kleszcze = true } or { chyl = 24, z = -.6, pr = { -62, -8, -10 }, le = { -64, -4, -10 }, ml = true, oko = "zly", ust = true, dym = 3, kleszcze = true, ogn = 1 } end,
	b1 = function(f) return f == 0 and { chyl = -10, tul = 14, pr = { -160, 12, -34 }, le = { -150, -10, -30 }, br = 1, oko = "zly" } or { chyl = 22, z = -.6, pr = { -92, -4, 0 }, le = { -88, -10, 0 }, br = 1, oko = "zly", ust = true, ogn = 1 } end,
	b2 = function(f) return f == 0 and { chyl = 0, tul = 70, bok = -6, pr = { -88, 40, -14 }, le = { -40, 50, -40 }, br = 2, oko = "zly" } or { chyl = 10, tul = -60, bok = 6, pr = { -88, -10, 0 }, le = { 10, 60, -20 }, br = 2, oko = "zly", ust = true, ogn = 1 } end,
	b3 = function(f) return f == 0 and { chyl = -18, pr = { -172, 4, -16 }, le = { -166, -12, -16 }, br = 3, oko = "zly", z = .8 } or { chyl = 30, z = -1, pr = { -80, -8, 0 }, le = { -76, -12, 0 }, br = 3, oko = "zly", ust = true, ogn = 1 } end,
	b4 = function(f) return f == 0 and { chyl = -8, tul = 40, pr = { -200, 40, 118 }, le = { -90, 20, 0 }, br = 4, oko = "zly" } or { chyl = 22, tul = -24, pr = { -92, 0, 0 }, le = { 20, 50, -20 }, oko = "zly", ust = true, ogn = 1 } end,
	-- miechy: łokciami pompuje własny brzuch, drzwiczki otwarte
	miechy = function(f) return f == 0 and { chyl = -8, gr = 1.16, pr = { -30, 84, -96 }, le = { -30, 84, -96 }, drz = 1, oko = "zly", nad = true, ogn = 0 } or { chyl = 8, gr = .94, z = -.6, pr = { -20, 14, -100 }, le = { -20, 14, -100 }, drz = 1, oko = "zly", ust = true, ogn = 2, dym = 3 } end,
	-- w wiadrze z zimną wodą: nogi do góry, para spod spodu
	wiadro = function(f) return { nogi = "wiadro", chyl = -14, bok = ({ -6, 0, 6, 0 })[f + 1], z = 2.6, pr = { -150, 40 + f % 2 * 16, -20 }, le = { -150, 40 + (f + 1) % 2 * 16, -20 }, oko = "wielkie", ust = true, dym = f, ogn = 0, f = f } end,
	gniew = function(f) return { chyl = f == 0 and -14 or 6, gr = f == 0 and 1.1 or 1, z = f == 0 and .8 or -.8, pr = { -150, 54 - f * 20, -30 }, le = { -150, 54 - f * 20, -30 }, ml = true, oko = "zly", ust = true, ogn = 2, dym = f * 2, roz = true } end,
	-- broń pękła: ogląda ułamany trzonek
	pekl = function(f) return { chyl = 10, bok = ({ -5, 0, 5, 0 })[f + 1], z = -1, gl = 12, gb = ({ 10, 0, -10, 0 })[f + 1], pr = { -76, 6, -46 }, le = { -10, 14, -20 }, trzon = true, oko = "wielkie", ust = true, ogn = 0, dym = 9, gwi = f } end,
	-- wejście: tyłem do widowni wykuwa coś wielkiego, a pokazuje łyżeczkę
	lyzka = function(f) return { chyl = -4, z = f * .4, pr = { -150, 34, -16 }, le = { -10, 60, -90 }, lyzka = true, oko = "wielkie", dym = f * 2 } end,
	-- koniec: 0 ogień gaśnie, 1 zagląda do brzucha, 2 ma łyżeczkę i ziemniaka, 3 żuje
	zgasl = function(f) return f == 0 and { chyl = -6, pr = { -40, 60, -60 }, le = { -40, 60, -60 }, oko = "wielkie", ust = true, ogn = -1, dym = 9 } or f == 1 and { chyl = 20, gl = 26, pr = { -30, 30, -50 }, le = { -50, 10, -40 }, drz = 1, ogn = -1, oko = "wielkie", dym = 9, zie = true } or { nogi = "siedzi", z = -2.6, chyl = -4, pr = { -100, -16, f == 2 and -40 or -62 }, le = { -20, 20, -40 }, drz = 1, ogn = -1, lyzka = true, zie = f == 2, wzie = f == 2, oko = "blogo", ust = f == 2, dym = 9, gl = f == 2 and 0 or 6 } end,
}
local function klab(o, x, y, z, r, k) kr(o, x, y, z, r, r * .7, k or PR) o:m(x, y, z - r * .16, r * .66, r * .66, r, k or PR) end
function M.kowal(rot, an, f)
	local o = R.model(rot, M.SK)
	local p = POZ[an](f)
	local s, ogn, g = p.s or 0, p.ogn or 0, p.gr or 1
	local b0 = o:at(0, 0, (p.z or 0) * .1, p.tul or 0)
	if p.nogi == "wiadro" then
		-- wielkie wiadro z wodą, spod którego bucha para
		kr(o, 0, 0, 1, 11, 2, SKC) kr(o, 0, 0, 2.6, 12.4, 3, SK) kr(o, 0, 0, 3.4, 13, 1.1, MO) kr(o, 0, 0, 5.4, 13.4, 1.6, SK) kr(o, 0, 0, 6.6, 13.8, .8, WOJ) for i = 0, 5 do local a = i * pi / 3 + p.f * .5 klab(o, cos(a) * 6.4, sin(a) * 6.4, 0, 3.6 - (i + p.f) % 3 * .7, i % 2 == 0 and PR or PRC) end
		for q = -1, 1, 2 do local n = b0:at(q * .34, -.5, .5, 0, 1, -118) n:m(0, 0, -4, 3, 3, 4.6, PTC) n:m(0, -.6, -5.4, 3.8, 5, 2, WE) end
	elseif p.nogi == "siedzi" then for q = -1, 1, 2 do o:m(q * 3.6, -6, 0, 3.4, 6, 3, PTC) o:m(q * 3.6, -9.4, 0, 3.8, 2.4, 4.6, WE) o:m(q * 3.6, -10.6, .6, 3, .6, 3.2, ZEJ) end
	else for q = -1, 1, 2 do local k = -s * q * 2.8 local u = max(0, s * q) * 1.8 b0:m(q * 3, k - .8, u - (p.z or 0), 4.6, 6, 2, WE) b0:m(q * 3, k - 3, u + .4 - (p.z or 0), 4.2, 1.8, 1.8, BL) b0:m(q * 3, k * .5, 1.8 + u, 3.4, 3.4, 2.6, PTC) end end
	local b = b0:at(0, 0, .36, 0, 1, p.chyl or 0, p.bok or 0)
	-- ---------- piec w brzuchu ----------
	kr(b, 0, 0, 0, 10 * g, 1.6, ZEC) kr(b, 0, 0, 1.2, 12.6 * g, 2, ZE) kr(b, 0, 0, 3, 14 * g, 4, ZE) kr(b, 0, 0, 6.8, 12.8 * g, 1.8, ZE) kr(b, 0, 0, 8.2, 10.6 * g, 1.4, ZEC) kr(b, 0, 0, 2.6, 14.5 * g, .9, MOC) kr(b, 0, 0, 6.6, 13.9 * g, .9, MO)
	for i = 0, 7 do local a = i * pi / 4 + .39 b:m(cos(a) * 7.1 * g, sin(a) * 7.1 * g, 6.7, .9, .9, .8, ZR) end
	local y = -7 * g
	if ogn >= 0 then tarcza(b, 0, y + .2, 4.7, 7.4, .9, ogn > 0 and ZR or LA) tarcza(b, 0, y - .2, 4.5, 5.4, .8, ogn > 0 and ZRJ or LAJ) tarcza(b, 0, y - .5, 4.2, 3.2, .8, ogn > 0 and PR or ZR) else tarcza(b, 0, y + .2, 4.7, 7.4, .9, INK) if p.zie then b:m(0, y - 1, 2.6, 4, 2, 2.6, MOC) b:m(.6, y - 1.6, 4, 1.4, 1, .8, ZRJ) end end
	if ogn > 1 then for i = -1, 1 do local e = b:at(i * .3, y * .1, .46, 0, 1, -96, i * 10) e:m(0, 0, 0, 2.6, 2.6, 0, LA) kr(e, 0, 0, .4, 4 - abs(i), 3, LA) kr(e, 0, 0, 3, 3 - abs(i) * .6, 2.6, ZR) e:m(0, 0, 5.4, 1.2, 1.2, 2, ZRJ) end end
	for i = 0, 7 do local a = i * pi / 4 b:m(cos(a) * 3.9, y - .1, 4.2 + sin(a) * 3.9, 1.8, 1.2, 1.8, MO) end
	if p.drz then local d = b:at(-.4, y * .1 - .02, .47, 112) tarcza(d, 3.4, 0, 0, 6.6, .8, ZEJ) for i = -1, 1 do d:m(3.4 + i * 1.7, -.5, -2, .8, .5, 4, INK) end d:m(6, -.6, -.5, 1, 1, 1, MO)
	else for i = -1, 1 do b:m(i * 1.8, y - .8, 2, .8, .5, 5.2, INK) end b:m(0, y - .8, 4.2, 6, .5, .7, INK) b:m(3.4, y - 1.1, 4, 1, .8, 1.4, ZR) end
	b:m(0, y * .9, .2, 5, 1.4, 1, BLC) -- popielnik
	b:at(0, .6, .2, 0, 1, -50 - s * 6, sin((p.dym or 0) * 1.5) * 10):m(0, 0, 0, 1.4, 1.4, 6, PT) local og = b:at(0, .6, .2, 0, 1, -50 - s * 6, sin((p.dym or 0) * 1.5) * 10) og:m(0, 0, 5.8, 3.6, 1.4, 1.6, PTC) og:m(0, 0, 7.2, 1.8, 1.3, 1.4, PTC)
	-- bary i skórzane szelki
	b:m(0, .2, 8.8, 14.6, 7, 3, PT) b:m(0, 0, 9.6, 12, 7.8, 2.6, PT) for q = -1, 1, 2 do b:m(q * 3.8, -.2, 7.8, 1.8, 8.8, 4.6, SK) b:m(q * 3.8, -4.7, 8.6, 1.4, .5, 1.4, MO) b:m(q * 6.4, .2, 9.6, 3.4, 6, 2.6, PTJ) end
	local function reka(q, r)
		local a = b:at(q * .8, 0, 1.06, 0, 1, r[1], -q * r[2]) a:m(0, 0, -4.4, 4.2, 4.4, 5.4, PT) a:m(0, 0, -.4, 4.8, 4.8, 1.6, PTJ)
		local e = a:at(0, 0, -.42, 0, 1, r[3]) e:m(0, 0, -3.4, 3.8, 3.8, 3.8, PT) e:m(0, 0, -5, 5, 5, 3, SK) e:m(0, 0, -5.4, 5.4, 5.4, .8, SKC) e:m(0, 0, -7.8, 4.6, 4.4, 3, SK) e:m(-q * 2.2, -1.4, -7, 1.4, 1.6, 2, SK) return e
	end
	local P, L = reka(-1, p.pr), reka(1, p.le)
	if p.ml then local c = P:at(0, 0, -.66, 0, 1, 84) c:m(0, 0, -8.6, 1.5, 1.5, 11.4, SKC) c:m(0, 0, -12, 4.6, 8.4, 4.4, BL) c:m(0, -4.6, -12.4, 5.2, 1.6, 5.2, BLK) c:m(0, 4.4, -12, 3.6, 2, 3.6, BLC) c:m(0, 0, -12.6, 2, 2, 5.6, MO) end
	if p.br then local c = P:at(0, 0, -.66) bron(c, p.br) end
	if p.trzon then local c = P:at(0, 0, -.66, 0, 1, 96) c:m(0, 0, -5, 1.6, 1.6, 8, SKC) c:m(0, 0, -6, 4, 2, 1.4, MO) c:m(.6, 0, -7.4, 2.2, 1.3, 1.6, BLJ) c:m(-.4, 0, -8.4, 1, 1.3, 1.2, BLJ) end
	if p.kleszcze then local c = L:at(0, 0, -.66) for q = -1, 1, 2 do c:at(q * .06, 0, 0, 0, 1, 0, q * 7):m(0, 0, -7, .8, 1, 8, BLC) end c:m(0, 0, -8.6, 3.4, 2, 2, LAJ) c:m(0, 0, -9.2, 2, 2.4, 1.6, ZR) end
	if p.lyzka then local c = P:at(0, 0, -.76, 0, 1.5, p.nogi and 150 or 178) c:m(0, 0, 0, .9, .8, 4.4, BLK) kr(c, 0, 0, 4, 2.8, 1, BLK) c:m(0, 0, 4.8, 1.6, 1.4, 1, p.wzie and MOC or BLJ) if not p.nogi then for q = -1, 1, 2 do c:m(q * 3, 0, 5, 1.4, .5, .5, ZR) end c:m(0, 0, 7.2, .5, .5, 1.4, ZR) end end
	-- ---------- głowa bez szyi ----------
	local h = b:at(0, -.16, 1.1, 0, 1, (p.gl or 0) - (p.chyl or 0) * .5, p.gb or 0)
	h:m(0, 0, 0, 8.6, 7, 6, PT) h:m(0, -.2, .8, 9.4, 6.4, 3, PT) h:m(0, .2, 5.6, 7, 5.8, 1.2, PT)
	for q = -1, 1, 2 do
		h:m(q * 5, .6, 2, 1.6, 1.8, 2, PT) h:m(q * 6.2, .8, 2.8, 1.4, 1.2, 1.4, PTJ)
		local r = h:at(q * .34, 0, .56, 0, 1, -6, q * 22) r:m(0, 0, 0, 2.4, 2.4, 1.8, PAP) if q > 0 then r:m(.3, 0, 1.6, 1.7, 1.7, 1.8, PRC) r:m(.8, 0, 3.2, 1, 1, 1.4, PRC) else r:m(0, 0, 1.6, 1.6, 1.8, .6, PRC) end -- lewy róg cały, prawy dawno ukruszony
		local ok = p.oko or "zwykle"
		if ok == "wielkie" then h:m(q * 2, -3.7, 3, 2.8, .5, 2.8, PAP) h:m(q * 2, -3.9, 3.8, 1, .4, 1.1, INK) elseif ok == "blogo" then h:m(q * 2, -3.7, 3.6, 2.4, .5, .7, INK) h:m(q * 2.9, -3.7, 3.1, .7, .5, .7, INK) h:m(q * 1.1, -3.7, 3.1, .7, .5, .7, INK) else h:m(q * 2.1, -3.7, 2.7, 2.8, .6, 2.4, ZR) h:m(q * 1.7, -4, 2.8, 1.2, .5, 1.8, INK) end
		-- brwi z dymu
		if (p.dym or 0) ~= 9 then local e = h:at(q * .23, -.4, .52, 0, 1, 0, q * (ok == "zly" and -22 or ok == "wielkie" and 14 or -4)) e:m(0, 0, 0, 3.4, 1.4, 1.2, PRC) e:m(q * .6, 0, .6, 1.6, 1.2, 1.1, PR) end
	end
	h:m(0, -4.4, 1.8, 2.8, 2.4, 2.2, PTJ) h:m(0, -5.4, 2.6, 1.4, .6, .8, PAP)
	-- wąsy i broda z dymu; po zgaśnięciu pieca nie ma ani jednego, ani drugiego
	if (p.dym or 0) ~= 9 then
		local d = p.dym or 0 local w = sin(d * 1.57) * .3
		h:m(0, -3.6, -1.8, 5.4, 2.4, 2.6, PRC) for q = -1, 1, 2 do klab(h, q * 1.9, -4.7, .2 + w * q, 2.8, PR) klab(h, q * 4, -4.4, -.3 - w * q, 2.8, PR) klab(h, q * 5.8, -3.8, .8 + w, 2.1, PRC) klab(h, q * 6.8, -3.2, 2.2 + w, 1.5, PR) end klab(h, 0, -4.2, -2.6 + w, 3.4, PR) klab(h, w * 2, -4, -4.2, 2.2, PRC)
		if p.ust then h:m(0, -5.9, -.5, 3, .5, 1.6, LAC) h:m(0, -6.1, -.5, 1.8, .4, .6, RO) end
	else h:m(0, -3.7, .2, p.ust and 2.4 or 3.4, .5, p.ust and 1.6 or .6, INK) if p.nogi and not p.ust then for q = -1, 1, 2 do h:m(q * 3.8, -3, .6, 2.4, 1.6, 2.2, PTJ) end end end
	-- rura od piecyka jako cylinder, na czole gogle
	h:m(0, -3.2, 6.2, 7.6, .8, 1.2, SKC) for q = -1, 1, 2 do tarcza(h, q * 2, -3.8, 7.5, 3, 1, MO) tarcza(h, q * 2, -4.2, 7.4, 1.8, .6, WOJ) end
	local c = h:at(0, .1, .66, 0, 1, -4, 4) kr(c, 0, 0, 0, 7.8, 1, ZEC) kr(c, 0, 0, .8, 5, 5.4, ZE) kr(c, 0, 0, 1.4, 5.4, 1, MO) kr(c, 0, 0, 5.6, 6.2, 1.2, ZEJ) kr(c, 0, 0, 6.4, 4, .6, INK)
	if (p.dym or 0) ~= 9 then local d = (p.dym or 0) % 4 klab(c, d * .5 - .6, 0, 7 + d * .7, 2.4 + d * .5, PR) if ogn > 0 or p.roz then klab(c, 1.8 - d * .4, .6, 9.6 + d * .4, 3.6, PRC) klab(c, -1.6, .4, 9 + d * .3, 2.6, PR) end end
	if p.gwi then for i = 0, 2 do local a = p.gwi * pi / 2 + i * 2.1 c:m(cos(a) * 6, sin(a) * 6, 5, 1.4, 1.4, 1.4, i == 0 and ZR or PAP) end end
	return R.duszek(o, { prog = .7 })
end
-- kowadło na pniu: 0 zimne, 1 rozgrzane
function M.kow(f)
	local o = R.model(30, 2.1) kr(o, 0, 0, 0, 8.4, 4, SK) kr(o, 0, 0, 3.4, 8.8, .9, MOC) kr(o, 0, 0, .8, 8.8, .9, MOC)
	local A, C, D = f == 1 and LAJ or BL, f == 1 and LA or BLC, f == 1 and ZR or BLK
	o:m(0, 0, 4.2, 7, 4.6, 1.4, C) o:m(0, 0, 5.4, 4, 3.2, 1.8, C) o:m(.4, 0, 7, 9.4, 4.4, 2.4, A) o:m(.6, 0, 9.2, 8.8, 3.8, .5, D) o:m(-5.4, 0, 7.6, 2.6, 3, 1.6, A) o:m(-7.2, 0, 8, 1.6, 1.8, 1, A) o:m(4, 0, 9.4, .9, .9, .4, INK)
	return R.duszek(o, { prog = .6 })
end

-- ---------- obrazki pocisków ----------
function B.POC.i2mlot(f) local o = R.model(45, 2) local c = o:at(0, 0, .5, 0, 1, f * 45) c:m(0, 0, -7, 1.5, 1.5, 11, SKC) c:m(0, 0, 3.4, 4.6, 8.4, 4.4, BL) c:m(0, -4.6, 3, 5.2, 1.6, 5.2, BLK) c:m(0, 4.4, 3.4, 3.6, 2, 3.6, BLC) return R.duszek(o, { prog = .5 }) end
function B.POC.i2iskra(f) local o = R.model(45, 1.5) local e = f % 2 kr(o, 0, 0, 1, 3.4 + e * .6, 2.6, LAJ) o:m(0, 0, .6, 2, 2, 3.6, ZR) o:m(0, 0, 1.6, 1.4, 1.4, 1.4, ZRJ) for i = 0, 2 do local a = i * 2.1 + f o:m(cos(a) * 3, sin(a) * 3, 1.6 + i % 2, .9, .9, .9, ZR) end return R.duszek(o, { prog = .4, hatch = false }) end
-- kształt rosnący nad kowadłem: 0 zarys, 1 połowa, 2 gotowy
for n = 1, 4 do B.POC["i2wz" .. n] = function(f) local o = R.model(45, 2.3) local c = o:at(0, 0, .5) bron(c, n, ({ .34, .67, 1 })[f + 1], true) for i = 0, 3 do local a = i * pi / 2 + f o:m(cos(a) * 6, sin(a) * 2, 4 + i * 3.4, .9, .9, .9, i % 2 == 0 and ZR or ZRJ) end return R.duszek(o, { prog = .5, hatch = false, cien = false }) end end
-- miecz z hartowni: stoi ostrzem w górę, potem leży w powietrzu ostrzem w swoją stronę (16 kierunków)
function B.POC.i2mieg(f) local o = R.model(45, 1.7) local c = o:at(0, 0, .5 + (f == 2 and .1 or 0)) bron(c, 1, f == 0 and .5 or 1, true, f == 1) kr(o, 0, 0, 0, 5, .5, LA) return R.duszek(o, { prog = .5 }) end
for k = 0, 15 do B.POC["i2mie" .. k] = function(f) local o = R.model(k * 22.5, 1.8) local c = o:at(0, .5, .9, 0, 1, -90) bron(c, 1) if f % 2 == 1 then for q = -1, 1, 2 do o:m(q * 2.6, 6, 8, .8, 3, .8, ZR) end end return R.duszek(o, { prog = .5 }) end B.POC["i2wlo" .. k] = function() local o = R.model(k * 22.5, 2.4) local c = o:at(0, .4, .9, 0, 1, -90) bron(c, 4) return R.duszek(o, { prog = .5 }) end end
-- kłąb pary i kałuża, z której wystrzeli
function B.POC.i2pary(f) local o = R.model(45, 1.9) if f == 0 then kr(o, 0, 0, 0, 7, .5, WO) kr(o, 1, .4, .3, 3.6, .4, WOJ) else local e = f - 1 for i = 0, 3 do klab(o, sin(i * 2.2 + e) * 1.6, cos(i * 1.7) * 1.2, i * 3.2 + e * 2, 5.6 - i * .8 - e * .8, i % 2 == 0 and PR or PRC) end end return R.duszek(o, { prog = .4, hatch = f == 0, cien = false }) end

-- ---------- lista ----------
B.T = { i2kowal = { n = "SMITHY SMOG", hp = 420000, bije = 4, exp = 370, zl = { 1020, 1360 }, r = 1.9, wys = 5.4, pas = 7.6, prog = 40, hoj = 6, od = 40, odr = 0, panc = 30, zyw = 25, boss = true, dud = true, kol = { ZE, PT, MO, PR, LAJ } } }
B.STANY = { "i2iskry", "i2kuje", "i2miechy", "i2wiadro", "i2miecze", "i2pekl", "i2gniewk", "i2lyzka", "i2zgasl", "i2robi", "i2bieg", "i2bij1", "i2bij2", "i2bij3", "i2bij4" }
local ISK, ZEL, PAR = { ZR, LAJ, ZRJ }, { BLJ, ZEJ, MO }, { PR, PRC, WOJ }
local SILA = { 1, 1.1, 1.22 }
local G_, K_, Be_ = nil, nil, nil
-- trzy kowadła dookoła areny, zawsze w tych samych miejscach
local KOW, RK = { 135, 255, 15 }, 8.6
local function kowad(w, i) local a = math.rad(KOW[i]) return w.dx + cos(a) * RK, w.dy + sin(a) * RK end
local function klot(r) return floor((r + 720) / 22.5 + .5) % 16 end
local ZAM = { 1, .9, .78 } -- ile trwa zamach wykutą bronią

function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	G_, K_, Be_ = G, N.kot, Be
	local cZR, cBL, cWO, cLA = O.c(ZR), O.c(BLK), O.c(WOJ), O.c(LAJ)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0 } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.z = 0 w.odp = odp or ({ .7, .5, .35 })[w.fazaB or 1] end
	local function blisko(w, X, Y) local n, b, ile = 1, 1e9, 0 for i = 1, 3 do local x, y = kowad(w, i) ile = (x - X) ^ 2 + (y - Y) ^ 2 if ile < b then n, b = i, ile end end return n end
	-- krok do miejsca: true, gdy już na nim stoi
	local function dojdz(w, X, Y, v, dt, bl) local a, b = X - w.x, Y - w.y local l = sqrt(a * a + b * b) if l < (bl or .6) then return true end obrot(w, G.kat(a, b), 700 * dt) w.faza = (w.faza or 0) + dt * 14 G.rusz(w, a / l * min(l, v * dt), b / l * min(l, v * dt)) return false end
	local S = {}

	-- SPARKS FLY: młot leci w kowadło najbliżej kotka, a wachlarz iskier wylatuje z kowadła; w dalszych fazach odbija się na następne
	function S.i2iskry(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum = true q.kol, q.ile, q.kiedy, q.px, q.py = {}, 0, .5, w.x, w.y local n = blisko(w, w.x + dx, w.y + dy) for i = 0, fa - 1 do table.insert(q.kol, (n - 1 + i * q.wk) % 3 + 1) end q.wk = 3 - q.wk G.dzwiek("g_p3smig", .8, .7) q.lin = nil end
		local i = q.ile + 1 local n = q.kol[i]
		if n then
			local X, Y = kowad(w, n) local l = max(.6, sqrt((X - q.px) ^ 2 + (Y - q.py) ^ 2)) local lot = l / 24
			if i == 1 then obrot(w, G.kat(X - w.x, Y - w.y), 600 * dt) end
			-- wachlarz widać na ziemi, zanim młot doleci
			if not q.lin then q.lin = { x = X, y = Y, a = G.kat(w.x + dx - X, w.y + dy - Y) } local ile = fa == 1 and 2 or 1 for k = -ile, ile do Be.pas(X, Y, q.lin.a + k * 24, 9.5, .34, max(.2, q.kiedy + lot - w.t), 0, w, nil, { od = 1.4, kolor = cZR }) end end
			if not q.leci and w.t >= q.kiedy then q.leci = true G.dzwiek("rzut", 1, .7) table.insert(poc, { typ = "i2mlot", x = q.px, y = q.py, z = i == 1 and 2 or 1.4, vx = (X - q.px) / lot, vy = (Y - q.py) / lot, t = 0, dl = lot, dmg = sila(w, 15, 20), kto = w, r = 1, przez = true, fr = function(p) return floor(p.t * 26) % 8 end }) end
			if q.leci and w.t >= q.kiedy + lot then
				q.leci, q.ile, q.px, q.py, q.kiedy = nil, i, X, Y, w.t + (fa == 3 and .2 or .3)
				G.dzwiek("g_dzwon", 1, 1.3 + i * .15) G.dzwiek("g_kamien", .9, 1.6) G.wstrzas(5) G.krag(X, Y, 2.6, .3, cZR) sypnij(X, Y, 1, 24, ISK, 9)
				local ile = fa == 1 and 2 or 1 for k = -ile, ile do local a, b = G.kier(q.lin.a + k * 24) table.insert(poc, { typ = "i2iskra", x = X + a, y = Y + b, z = 1, vx = a * 11, vy = b * 11, t = 0, dl = 1.15, dmg = sila(w, 15, 20), kto = w, r = .7, ef = k == 0 and "ogien" or nil, fr = function(p) return floor(p.t * 16) % 4 end }) end
				q.lin = nil
			end
		elseif not q.wra then q.wra = true local l = max(.6, sqrt((w.x - q.px) ^ 2 + (w.y - q.py) ^ 2)) local lot = l / 20 q.kon = w.t + lot + .16 table.insert(poc, { typ = "i2mlot", x = q.px, y = q.py, z = 1.4, vx = (w.x - q.px) / lot, vy = (w.y - q.py) / lot, t = 0, dl = lot, dmg = sila(w, 12, 16), kto = w, r = .9, przez = true, fr = function(p) return floor(p.t * 22) % 8 end })
		elseif w.t > q.kon then q.wra = nil G.dzwiek("g_kamien", .6, 1.2) wolny(w) end
	end

	-- które kowadło stoi na drodze ciosu (n = broń, T = cel młota)
	local function stoiNa(w, n, rot, TX, TY)
		local a, b = G.kier(rot)
		for i = 1, 3 do
			local x, y = kowad(w, i) local X, Y = x - w.x, y - w.y local l = sqrt(X * X + Y * Y) local u, v = X * a + Y * b, abs(X * b - Y * a)
			if l > 3 then
				if (n == 1 and u > 0 and u < 15 or n == 4 and u > 0) and v < 1.5 then return i, u end
				if n == 2 and l < 8.6 and u > 0 and v < l * .62 then return i, l end
				if n == 3 and (x - TX) ^ 2 + (y - TY) ^ 2 < 10 then return i, l end
			end
		end
		return nil, 0
	end
	-- FORGED TO ORDER: podbiega do kowadła, wykuwa kształt po kształcie, a potem uderza każdym po kolei
	local TEM = { .3, .24, .2 }
	function S.i2kuje(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum = true q.et, q.et0, q.n, q.br = "bieg", 0, blisko(w, w.x, w.y), {} local wor = { 1, 2, 3, 4 } if q.ost then table.remove(wor, q.ost) end for i = 1, fa do table.insert(q.br, table.remove(wor, floor(los(1, #wor + .99)))) end q.ost = q.br[#q.br]
			q.i, q.bic, q.nn, q.z = 1, 0, 0, 0
		end
		q.z += dt local KX, KY = kowad(w, q.n) local et = q.z - q.et0
		local function dalej(s, st) q.et, q.et0 = s, q.z w.stan, w.t = st or "i2kuje", 0 end
		if q.et == "bieg" then
			if dojdz(w, KX - (KX - w.dx) / RK * 2.5, KY - (KY - w.dy) / RK * 2.5, 13, dt) or et > 1.4 then dalej("kuje") end
		elseif q.et == "kuje" then
			w.kx, w.ky = 0, 0 obrot(w, G.kat(KX - w.x, KY - w.y), 900 * dt)
			local tem, n = TEM[fa], #q.br
			if q.bic < n * 3 and et > .16 + q.bic * tem then
				local i, k = floor(q.bic / 3) + 1, q.bic % 3 q.bic += 1 q.bt = q.z
				if k == 0 then local s = (i - (n + 1) / 2) * 3 local p = { typ = "i2wz" .. q.br[i], x = KX + s * .7071, y = KY + s * .7071, z = 1.5, t = 0, dl = 30, stoi = true, kto = w, lz = w, fr = function(p) return p.t < tem and 0 or p.t < tem * 2 and 1 or 2 end } table.insert(poc, p) q.br[-i] = p end
				G.dzwiek("g_dzwon", .9, .9 + k * .25) G.dzwiek("g_kamien", .7, 1.6) G.wstrzas(2 + k) sypnij(KX, KY, .8, 10 + k * 6, ISK, 7)
			end
			if et > .5 + n * 3 * tem then dalej("goni", "i2bieg") end
		elseif q.et == "goni" then
			local n = q.br[q.i] if not n then wolny(w, .6) return end
			local zas = n == 1 and 11 or n == 2 and 6 or n == 3 and 8 or 99
			obrot(w, G.cel(w, dx, dy), 900 * dt)
			if d > zas and et < .7 then N.gonKota(w, dx, dy, 14, dt) return end
			local p = q.br[-q.i] if p then p.dl = 0 end
			-- cel ustalony; kowadło na drodze skraca cios i dostaje niebieską obwódkę
			w.rot = G.cel(w, dx, dy) local rot, X, Y = w.rot, w.x, w.y local a, b = G.kier(rot) local l = min(d, 8.5) local TX, TY = X + a * l, Y + b * l
			local kow, u = stoiNa(w, n, rot, TX, TY) local cz = ZAM[fa] q.nn = n q.kow = kow
			if kow then local x, y = kowad(w, kow) Be.strefa(x, y, 1.9, cz, 0, w, nil, cBL) end
			G.dzwiek("zryw", .8, .7) if n == 4 then G.dzwiek("g_p5wlocz", .7, .8) end
			local function po(x, y, il) if w.hp <= 0 then return end G.wstrzas(6) G.dzwiek("wielkie", .9, 1) sypnij(x, y, 2, il, ISK, 9) end
			if n == 1 then local dl = kow and max(3, u - .6) or 15 Be.pas(X, Y, rot, dl, 1.35, cz, sila(w, 27, 33), w, function() for i = 1, floor(dl / 2.4) do sypnij(X + a * i * 2.4, Y + b * i * 2.4, .7, 5, ISK, 6) end po(X + a * dl, Y + b * dl, 10) G.dzwiek("ciecie1", 1, .7) end, { od = 1, kolor = cZR })
			elseif n == 2 then Be.stozek(X, Y, rot, 90, 8.6, cz, sila(w, 26, 32), w, function() for i = -4, 4 do local e, f = G.kier(rot + i * 21) sypnij(X + e * 6, Y + f * 6, .9, 5, ISK, 7) end po(X, Y, 4) G.dzwiek("ciecie2", 1, .6) end, { od = 2.6, kolor = cZR })
			elseif n == 3 then Be.strefa(TX, TY, 4.6, cz + .1, sila(w, 31, 38), w, function(x, y) po(x, y, 40) G.dzwiek("g_goliat", .8, .8) Be.fala(x, y, 4.6, 10.5, 9, sila(w, 15, 20), w, { ef = "podrzut" }) end, cZR)
			else local dl = kow and max(3, u - .6) or 34 local k = klot(rot) Be.pas(X, Y, rot, dl, 1.5, cz, sila(w, 26, 32), w, function() if w.hp <= 0 then return end G.wstrzas(4) G.dzwiek("rzut", 1.2, .6) table.insert(poc, { typ = "i2wlo" .. k, x = X, y = Y, z = .9, vx = a * 52, vy = b * 52, t = 0, dl = dl / 52, kto = w, przez = true, dmg = 0, r = .1, fr = function() return 0 end }) for i = 1, floor(min(dl, 24) / 3) do sypnij(X + a * i * 3, Y + b * i * 3, .5, 4, ISK, 5) end end, { od = 1, kolor = cZR }) end
			dalej("bije", "i2bij" .. n) q.cz = cz + (n == 3 and .1 or 0)
		elseif q.et == "bije" then
			w.kx, w.ky = 0, 0
			if et > q.cz and q.kow then
				local x, y = kowad(w, q.kow) G.dzwiek("g_dzwon", 1.2, .6) G.dzwiek("rozbicie", 1, .7) G.dzwiek("g_kamien", 1, 1.4) G.wstrzas(8) sypnij(x, y, 1.6, 40, { LAJ, ZR, BLK }, 11)
				for i = 1, 4 do local p = q.br[-i] if p then p.dl = 0 end end w.hp = max(w.mhp * .02, w.hp - w.mhp * .02) stan(w, "i2pekl") return
			end
			if et > q.cz + (fa == 3 and .28 or .4) then q.i += 1 dalej("goni", "i2bieg") end
		end
	end
	S.i2bieg = S.i2kuje for i = 1, 4 do S["i2bij" .. i] = S.i2kuje end
	function S.i2pekl(w, dt) w.kx, w.ky, w.z = 0, 0, 0 if not w.bum then w.bum = true end if floor(w.t / .8) ~= floor((w.t - dt) / .8) then G.dzwiek("g_babelki", .5, .8) end if w.t > 4.2 then wolny(w, .4) end end

	-- FULL BLAST: staje na środku i pompuje brzuch łokciami; podmuchy pchają kotka w rozżarzony brzeg sali
	function S.i2miechy(w, dt, dx, dy, d, q, fa)
		if not w.bum then if not dojdz(w, w.dx, w.dy, 14, dt) and w.t < 1.4 then return end w.bum = true q.t0, q.pom = w.t, 0 local n = fa + 2 q.np = n Be.stozek(w.dx, w.dy, 0, 180, 18.6, 1 + n * .85, sila(w, 30, 37), w, function() G.dzwiek("wybuch", 1, .7) G.wstrzas(8) for i = 0, 15 do local a = i * pi / 8 sypnij(w.dx + cos(a) * 14.6, w.dy + sin(a) * 14.6, 1.8, 7, ISK, 9) end end, { od = 11.4, kolor = cLA, ef = "ogien" }) G.dzwiek("g_p5wieko", .9, .8) end
		w.kx, w.ky = 0, 0 local u = w.t - q.t0 obrot(w, G.cel(w, dx, dy), 200 * dt)
		if q.pom < q.np and u > .7 + q.pom * .85 then
			q.pom += 1 q.pt = w.t G.dzwiek("g_miech", 1.1, .8 + q.pom * .08) G.dzwiek("ogien", .8, .8) G.wstrzas(3) Be.ciag(w.x, w.y, 22, -(8.5 + fa), .5, w) G.krag(w.x, w.y, 5, .3, cZR) G.krag(w.x, w.y, 9, .45, cZR)
			local n = 5 + fa local a0 = los(0, 360) for i = 0, n - 1 do local a, b = G.kier(a0 + i * 360 / n) table.insert(poc, { typ = "i2iskra", x = w.x + a * 2, y = w.y + b * 2, z = 1, vx = a * 6.6, vy = b * 6.6, t = 0, dl = 1.7, dmg = sila(w, 13, 17), kto = w, r = .65, fr = function(p) return floor(p.t * 14) % 4 end }) end
		end
		if u > 1.4 + q.np * .85 then wolny(w, .5) end
	end

	-- STEAM BATH: rozchlapuje wodę w ósemkę, siada do wiadra i jedzie po niej na parze; za nim strzelają gejzery
	local function osemka(w, q, s) local a, b = G.kier(q.kr) local A, C = sin(s) * 12.4, sin(s * 2) * 6.8 return w.dx + a * A - b * C, w.dy + b * A + a * C end
	function S.i2wiadro(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			if not dojdz(w, w.dx, w.dy, 14, dt) and w.t < 1.4 then return end
			w.bum = true q.t0, q.kr, q.cj, q.i = w.t, G.kat(dx, dy) + 90, ({ 3, 2.7, 2.3 })[fa], 0 G.dzwiek("g_p2chlup", 1.1, .8)
			local n = 30 for i = 1, n do local s = i / n * 2 * pi local x, y = osemka(w, q, s) local cz = 1.1 + i / n * q.cj
				table.insert(poc, { typ = "i2pary", x = x, y = y, z = 0, t = -i * .012, dl = cz + .4, stoi = true, kto = w, lz = w, fr = function(p) return p.t < cz and 0 or p.t < cz + .2 and 1 or 2 end })
				Be.strefa(x, y, 1.45, cz, sila(w, 21, 27), w, function(X, Y) if i % 2 == 0 then G.dzwiek("g_p2deszcz", .3, 1.6) end sypnij(X, Y, .8, 6, PAR, 8) end, cWO, "podrzut") end
		end
		local u = w.t - q.t0 - 1.1
		if u < 0 then w.kx, w.ky = 0, 0 w.rot = (w.rot + dt * 500) % 360 return end
		if not q.jed then q.jed = true G.dzwiek("g_p5wieko", 1.1, 1.4) G.dzwiek("g_smiechM", .9, 1) end
		local e = min(1, u / q.cj) local x, y = osemka(w, q, e * 2 * pi) w.x, w.y = x, y w.rot = (w.rot + dt * 620) % 360 w.z = .2 w.kx, w.ky = 0, 0
		if e >= 1 then q.jed = nil w.z = 0 G.wstrzas(4) G.dzwiek("g_p2chlup", 1, .7) sypnij(w.x, w.y, 2, 24, PAR, 8) wolny(w, .7) end
	end

	-- OPEN DAY AT THE ARMOURY: miecze z hartowni stają dookoła sali i na każde uderzenie młota rusza następny
	function S.i2miecze(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum = true q.n = blisko(w, w.x, w.y) q.et0 = nil q.mi, q.pusc = {}, 0 local n = fa == 2 and 7 or 9 local a0 = los(0, 360)
			for i = 1, n do local a, b = G.kier(a0 + i * 360 / n) local p = { typ = "i2mieg", x = w.dx + a * 14.6, y = w.dy + b * 14.6, z = 0, t = -i * .05, dl = 30, stoi = true, kto = w, lz = w, fr = function(p) return p.t < .25 and 0 or p.t % .5 < .25 and 1 or 2 end } table.insert(poc, p) table.insert(q.mi, p) end
			G.dzwiek("g_p3zamek", 1, .8) G.dzwiek("rzmetal", .8, 1.4)
		end
		local KX, KY = kowad(w, q.n)
		if not q.et0 then if dojdz(w, KX - (KX - w.dx) / RK * 2.5, KY - (KY - w.dy) / RK * 2.5, 13, dt) or w.t > 1.3 then q.et0 = w.t end return end
		w.kx, w.ky = 0, 0 obrot(w, G.kat(KX - w.x, KY - w.y), 900 * dt)
		local tem, u = fa == 2 and .46 or .36, w.t - q.et0 local n = #q.mi
		if q.pusc < n and u > .35 + q.pusc * tem then
			-- losowo co drugi, żeby nie szły po kolei jak wskazówki zegara
			q.pusc += 1 q.bt = w.t local i = (q.pusc * 4) % n + 1 local p = q.mi[i] p.dl = 0
			local rot = G.kat(w.x + dx - p.x, w.y + dy - p.y) local a, b = G.kier(rot) local k, x, y = klot(rot), p.x, p.y
			G.dzwiek("g_dzwon", .8, 1 + q.pusc * .06) sypnij(KX, KY, .8, 10, ISK, 7) G.wstrzas(1.5)
			table.insert(poc, { typ = "i2mie" .. k, x = x, y = y, z = .1, t = 0, dl = .62, stoi = true, kto = w, lz = w, fr = function(p) return floor(p.t * 12) % 2 end })
			Be.pas(x, y, rot, 29, .7, .62, 0, w, function() if w.hp <= 0 then return end G.dzwiek("rzut", .8, 1.3) table.insert(poc, { typ = "i2mie" .. k, x = x, y = y, z = .1, vx = a * 29, vy = b * 29, t = 0, dl = 1, dmg = sila(w, 20, 26), kto = w, r = .95, przez = true, fr = function(p) return floor(p.t * 14) % 2 end }) end, { od = 1, kolor = cBL })
		end
		if u > .35 + n * tem + 1 then wolny(w, .5) end
	end
	local function kasuj(w) for _, p in poc do if p.lz == w then p.dl = 0 end end for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end end
	function S.i2gniewk(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, w.pod, q.sp, q.nr, q.ile, w.z = true, true, 0, 1, 0, 0 q.lin, q.leci, q.wra, q.jed = nil, nil, nil, nil kasuj(w) Be.ciag(w.x, w.y, 11, -11, .6, w) end
		if q.ile < 3 and w.t > .2 + q.ile * .42 then q.ile += 1 G.dzwiek("g_miech", 1.2, 1.1 - q.ile * .15) G.dzwiek("ogien", 1, .8) G.wstrzas(3 + q.ile * 2) G.krag(w.x, w.y, 4 + q.ile * 3.4, .5, cZR) sypnij(w.x, w.y, 3 + q.ile, 26, q.ile % 2 == 0 and PAR or ISK, 9) end
		if w.t > 1.65 then w.pod = nil wolny(w, .2) end
	end
	local POPIS = { { "i2kuje", "i2wiadro", "i2miechy" }, { "i2miecze", "i2kuje", "i2miechy", "i2kuje", "i2wiadro" }, { "i2kuje", "i2miechy", "i2miecze", "i2kuje", "i2wiadro" } }
	function RU.i2kowal(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa, q = w.fazaB or 1, mozg(w) q.wk = q.wk or 1
		if w.stan ~= "i2gniewk" and not w.pod and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "i2gniewk") return end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		w.z = 0
		if not gon then w.stan = "stoi" return true end
		w.odp = max(0, (w.odp or .8) - dt) obrot(w, G.cel(w, dx, dy), 260 * dt)
		if d > 4.6 then w.stan = "idzie" N.gonKota(w, dx, dy, 5, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if w.odp > 0 then return end
		q.nr += 1
		if q.nr % 2 == 1 then q.lin, q.leci, q.wra = nil, nil, nil stan(w, "i2iskry") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
end

-- ---------- napisy i kowadła, każdy u siebie ----------
local function szukaj() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "i2kowal" then return w end end return nil end
local st_, mj, ost_ = nil, nil, 0
function B.krok(dt)
	local w = szukaj() local st = w and w.hp > 0 and not w.czeka and w.stan or nil
	if w then mj = mj or { dx = w.dx, dy = w.dy } end
	if st ~= st_ then st_ = st
		local Ka = require(script.Parent.Kampania)
		if st == "i2kuje" then ost_ += 1 if ost_ % 3 == 1 then pcall(function() Ka.baner("FORGED TO ORDER!", "a forged weapon snaps on an anvil", O.c(ZR)) end) end
		elseif st == "i2pekl" then pcall(function() Ka.napis("SNAPPED IN HALF!", O.c(WOJ)) end)
		elseif st == "i2miechy" then pcall(function() Ka.napis("STAY OFF THE HOT RIM!", O.c(LAJ)) end) end
	end
	-- przez kowadło się nie przechodzi
	if mj and K_ and K_.hp > 0 and G_ then for i = 1, 3 do local x, y = kowad(mj, i) local a, b = K_.x - x, K_.y - y local l = a * a + b * b if l < 1.7 and l > .0001 then l = sqrt(l) G_.rusz(K_, a / l * (1.31 - l), b / l * (1.31 - l)) end end end
end
function B.czysc() st_, mj, ost_ = nil, nil, 0 end

-- ---------- scenki ----------
-- Stoi tyłem i wali młotem, aż iskry lecą. Będzie coś wielkiego! Odwraca się i z dumą pokazuje łyżeczkę do herbaty.
B.SCENKI.i2kowal = { dl = 6, im = 4.1, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol, w.z = 1, nil, 0 w.x, w.y = w.dx, w.dy
	if t < 2.2 then
		w.stan, w.t, w.rot = "i2robi", t, 225 local i = floor(t / .36) if t % .36 > .18 and N.raz("k" .. i) then G.dzwiek("g_dzwon", 1, .8 + i * .1) G.dzwiek("g_kamien", .8, 1.5) G.wstrzas(2 + i) N.pyl(w.x - 1.4, w.y + 1.4, 1, 10 + i * 5, ISK, 6 + i, 2) end
	elseif t < 4 then w.rot = 45 w.stan, w.t = "i2lyzka", t if N.raz("l") then G.dzwiek("g_p5znak", 1, 1.6) N.pyl(w.x, w.y, 1, 10, { ZRJ, ZR }, 4, 4) end if t > 3.2 and N.raz("c") then G.dzwiek("g_p5klap", .5, 1) end
	elseif t < 5.4 then w.rot = 45 N.ryk(w, "ryk", .7) if N.raz("gn") then G.dzwiek("g_goliat", 1.1, .7) G.dzwiek("ogien", 1.2, .7) G.wstrzas(6) N.pyl(w.x, w.y, 4, 30, ISK, 9, 3) end
	else w.stan, w.t = "stoi", t end
end }
-- Ogień gaśnie, wąsy odlatują z dymem. Kowal zagląda do brzucha, a tam upiekł się ziemniak. Siada, wyjmuje łyżeczkę i je.
B.SMIERC = { i2kowal = { dl = 6, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.z, w.pod = 0, nil w.x, w.y, w.stan, w.t, w.rot = w.sx, w.sy, "i2zgasl", t, 45
	if N.raz("psst") then G.dzwiek("g_p2deszcz", 1.2, 1.3) G.dzwiek("g_p5wieko", 1, .6) G.wstrzas(5) N.pyl(w.x, w.y, 2.4, 60, PAR, 8, 5) end
	if t > 1.5 and N.raz("dz") then G.dzwiek("g_p5wieko", .9, 1) end if t > 2 and N.raz("z") then G.dzwiek("g_p5znak", 1, 1.4) end
	if t > 2.9 and N.raz("s") then G.dzwiek("g_kamien", .8, .7) G.wstrzas(3) N.pyl(w.x, w.y, 2, 14, ZEL, 5, 1) end
	if t > 3.4 and N.raz("m" .. floor(t / .5)) then G.dzwiek("g_p5klap", .35, .7) end
	w.gl = min(1, max(0, t - 5) / .9)
end } }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza) % 8
	elseif st == "i2iskry" then return "rzut", t < .5 and 0 or t < .72 and 1 or 2
	elseif st == "i2kuje" then
		if q and q.et == "bieg" then return "idzie", floor(czas * 14) % 8 end return "kuje", q and q.z and (q.bt and q.z - q.bt < .12 and 1 or 0) or floor(czas * 6) % 2
	elseif st == "i2bieg" then return "idzie", floor(czas * 14) % 8
	elseif st:sub(1, 5) == "i2bij" then local n = tonumber(st:sub(6)) return "b" .. n, t < ZAM[w.fazaB or 1] + (n == 3 and .1 or 0) and 0 or 1
	elseif st == "i2miecze" then if q and not q.et0 then return "idzie", floor(czas * 14) % 8 end return "kuje", q and (q.bt and t - q.bt < .14 and 1 or 0) or floor(czas * 5) % 2
	elseif st == "i2robi" then return "kuje", t % .36 > .18 and 1 or 0
	elseif st == "i2miechy" then if q and not w.bum then return "idzie", floor(czas * 14) % 8 end return "miechy", q and (q.pt and t - q.pt < .3 and 1 or 0) or floor(czas * 2.4) % 2
	elseif st == "i2wiadro" then if q and not w.bum then return "idzie", floor(czas * 14) % 8 end return "wiadro", floor(czas * 10) % 4
	elseif st == "i2pekl" or st == "oglusz" then return "pekl", floor(czas * 5) % 4
	elseif st == "i2gniewk" or st == "ryczy" then return "gniew", (t < .3 or floor(t * 5) % 2 == 0) and 0 or 1
	elseif st == "i2lyzka" then return "lyzka", floor(czas * 3) % 2 elseif st == "i2zgasl" then return "zgasl", t < 1.4 and 0 or t < 2.8 and 1 or floor(t / .5) % 2 == 0 and 2 or 3 end
	return "stoi", floor(czas * 3) % 4
end
local OSIEM = { miechy = true, wiadro = true, gniew = true, pekl = true, kuje = true }
function B.rysuj(w, duszek, czas, r)
	local an, f = B.poza(w, czas) if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i2ko{an}{r}/{f}`, M.kowal, r * 22.5, an, f)
end
function B.zadania(d)
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, rzut = 3, b1 = 2, b2 = 2, b3 = 2, b4 = 2 } do for f = 0, n - 1 do d(`i2ko{an}{r}/{f}`, M.kowal, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { miechy = 2, wiadro = 4, gniew = 2, pekl = 4, kuje = 2 } do for f = 0, n - 1 do d(`i2ko{an}{r}/{f}`, M.kowal, r * 22.5, an, f) end end end
	end
	for f = 0, 1 do d(`i2kolyzka2/{f}`, M.kowal, 45, "lyzka", f) d("i2kow_" .. f, M.kow, f) end for f = 0, 3 do d(`i2kozgasl2/{f}`, M.kowal, 45, "zgasl", f) end
end
function B.podloga() end
-- kowadła stoją zawsze; to, w które leci młot albo na którym powstaje broń, świeci
function B.duszki(dodaj, duszek, czas)
	if not mj then return end
	local w = szukaj() local gor = {}
	if w and w.hp > 0 then for _, p in Be_.poc do if p.typ:sub(1, 4) == "i2wz" or p.typ == "i2mlot" then for i = 1, 3 do local x, y = kowad(mj, i) if (p.x - x) ^ 2 + (p.y - y) ^ 2 < 12 then gor[i] = true end end end end if w.stan == "i2miecze" then for i = 1, 3 do local x, y = kowad(mj, i) if (w.x - x) ^ 2 + (w.y - y) ^ 2 < 14 then gor[i] = true end end end end
	for i = 1, 3 do local x, y = kowad(mj, i) if (K_.x - x) ^ 2 + (K_.y - y) ^ 2 < 900 then local f = gor[i] and 1 or 0 dodaj(duszek("i2kow_" .. f, M.kow, f), { x = x, y = y }, 0) end end
end
B.M = M
return B
