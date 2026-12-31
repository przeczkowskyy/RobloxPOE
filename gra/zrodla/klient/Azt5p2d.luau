--!native
--!optimize 2
-- Wygląd bossa z TURQUOISE VAULTS (THE THREE WISE IDOLS) i rzeczy z jego walki. Ruch i ataki są w Azt5p2b.luau.
-- Trzy złote koty na cokołach: pierwszy zasłania oczy, drugi uszy, trzeci pyszczek. W brzuchach mają drzwiczki, a za drzwiczkami siedzą myszy i ciągną za dźwignie.
local PAL = require(script.Parent.Paleta)
local R, A = require(script.Parent.Rysik), require(script.Parent.Azt5m)
local M = { SK = 2.05, POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local ZL, ZC, ZJ, TU, TC, TJ, PER = PAL.a5zl, PAL.a5zlc, PAL.a5zlj, PAL.a5tu, PAL.a5tuc, PAL.a5tuj, PAL.a5per
local K, KC, KJ, CY, CC, RO, KU, JA, JC, JJ, RU = PAL.aztkam, PAL.aztkamc, PAL.aztkamj, PAL.aztcyn, PAL.aztcync, PAL.aztroz, PAL.aztkuk, PAL.aztjad, PAL.aztjadc, PAL.aztjadj, PAL.a5rub
local kr, tar = A.kr, A.tar
local BAR = { { TU, TJ, TC }, { CY, KU, CC }, { JA, JJ, JC } } -- barwa klejnotów i piór: nie widzę, nie słyszę, nie mówię

-- ---------- pozy: ra = łapy { lewa, prawa } jako { obrót w górę, na bok }, zas = czy zasłania to, co zwykle ----------
local POZ = {
	stoi = function(f) return { zas = true, z = f * .15 } end,
	-- własny cios: 0 napina się, 1 uderza, 2 trzyma
	akt = function(f, n) if n == 1 then return ({ { prze = -8, ra = { { 170, -14 }, { 170, -14 } }, oko = "zamk" }, { prze = 14, z = -.4, ra = { { 54, 10 }, { 54, 10 } }, oko = "zamk", ust = "zeby" }, { prze = 9, ra = { { 48, 14 }, { 48, 14 } }, oko = "zamk" } })[f + 1]
		elseif n == 2 then return ({ { gb = -14, ra = { { 90, 40 }, { 150, -26 } }, oko = "zdziw" }, { z = .4, ra = { { 120, 30 }, { 120, 30 } }, oko = "zdziw", ust = "o" }, { gb = 14, ra = { { 150, -26 }, { 90, 40 } }, oko = "zdziw" } })[f + 1] end
		return ({ { prze = -9, zas = true, nad = 1, oko = "wytrz" }, { prze = 10, zas = true, nad = 2, oko = "wytrz", z = .5 }, { prze = 3, zas = true, oko = "wytrz" } })[f + 1] end,
	klask = function(f) return f == 0 and { prze = -7, ra = { { 84, 62 }, { 84, 62 } }, oko = "zlosc" } or { prze = 9, z = .6, ra = { { 84, -16 }, { 84, -16 } }, oko = "zlosc", ust = "zeby" } end,
	hop = function(f) return f == 0 and { z = 1.2, ra = { { 20, 46 }, { 20, 46 } }, oko = "zdziw", ust = "o", prze = -4 } or { z = -.6, ra = { { 8, 20 }, { 8, 20 } }, oko = "zlosc", prze = 6 } end,
	-- pokazuje swój numer: unosi łapę
	numer = function(f) return { z = .8 + f * .4, ra = { { 8, 12 }, { 176, 10 } }, oko = "swieci", ust = "mina" } end,
	otw = function(f) return { z = f * .2, ra = { { 24, 50 + f * 14 }, { 24, 64 - f * 14 } }, oko = "wir", otw = true, mysz = f } end,
	zamk = function(f) return { z = -.2, zas = true, klod = true, oko = "zlosc", szary = true } end,
	-- trzeci nie wytrzymał i gada, reszta zatyka uszy
	mowi = function(f, n) if n == 3 then return { prze = 5, gl = -8 + f * 7, ra = { { 60 + f * 30, 40 }, { 90 - f * 30, 40 } }, oko = "swieci", ust = f == 0 and "krzyk" or "o" } end return { uszy = true, oko = "zamk", ust = "krzywo", gb = f * 6 - 3 } end,
	-- wszystkie zapominają o manierach
	szal = function(f) return { z = f * .7, prze = -4 + f * 6, ra = f == 0 and { { 150, 30 }, { 40, 30 } } or { { 40, 30 }, { 150, 30 } }, oko = "swieci", ust = "krzyk" } end,
	pada = function(f) return f == 0 and { prze = 6, ra = { { 0, 30 }, { 0, 30 } }, oko = "wir", ust = "o" } or { prze = 12, gl = 14, ra = { { 0, 10 }, { 0, 10 } }, oko = "zamk", otw = true, pusto = true } end,
}
local function mysz(b, x, y, z, f) -- mała operatorka przy dźwigni
	b:m(x, y, z, 2.8, 2, 2.6, PAL.popiel) b:m(x, y - .3, z + 2.2, 2.6, 2, 2, PAL.popiel) for q = -1, 1, 2 do b:m(x + q * 1.3, y - .2, z + 3.7, 1.5, .9, 1.5, PAL.popielp) b:m(x + q * 1.3, y - .7, z + 4, .8, .4, .8, RO) b:m(x + q * .6, y - 1.4, z + 3, .6, .4, .9, INK) end b:m(x, y - 1.6, z + 2.5, .6, .6, .5, RO)
	b:at((x + 1.8) * .1, (y - .4) * .1, z * .1, 0, 1, 0, f == 0 and -24 or 24):m(0, 0, 0, .6, .6, 3.4, KC) b:at((x + 1.8) * .1, (y - .4) * .1, z * .1, 0, 1, 0, f == 0 and -24 or 24):m(0, 0, 3.2, 1.3, 1.3, 1.3, CY)
end
function M.bozek(rot, n, an, f)
	local o = R.model(rot, M.SK)
	local p = POZ[an](f, n) local k, j, c = BAR[n][1], BAR[n][2], BAR[n][3]
	local G, GJ, GC = ZL, ZJ, ZC if p.szary then G, GJ, GC = KC, K, PAL.a5spod end
	-- cokół ze znakiem
	o:m(0, 0, 0, 13.4, 13.4, 1.6, KC) o:m(0, 0, 1.4, 12, 12, 2, KJ) o:m(0, 0, 3.2, 12.6, 12.6, .7, G) for q = -1, 1 do o:m(q * 3.6, -6.1, 1.8, 2.2, .4, 1.2, q == 0 and k or c) o:m(6.1, q * 3.6, 1.8, .4, 2.2, 1.2, q == 0 and k or c) end
	local b = o:at(0, 0, .39 + (p.z or 0) * .1, 0, 1, p.prze or 0)
	b:m(0, .8, 0, 9.4, 7.8, 3, G) b:m(0, .6, 2.6, 8.4, 6.8, 5, G) for q = -1, 1, 2 do b:m(q * 3.6, -2.8, 0, 3.4, 5.4, 2.2, G) for u = -1, 1 do b:m(q * 3.6 + u * 1, -5.5, .1, .7, .5, 1.2, GC) end b:m(q * 4.6, .8, 2, .5, 5, 3, GC) end
	-- ogon owinięty wokół cokołu
	b:m(5.4, 2, 0, 1.8, 5, 1.6, G) b:m(5.4, -1.6, 0, 1.8, 2.4, 1.4, GJ)
	if p.otw then
		b:m(0, -2.7, .8, 6.2, .8, 6, INK) if not p.pusto then mysz(b, -.6, -3.2, 1, p.mysz or 0) else b:m(-1, -3.3, 1, .7, .5, 2.6, KC) end
		b:at(-.36, -.3, .08, -72):m(-2.6, 0, 0, 5.4, .8, 6, GJ)
	else b:m(0, -2.8, .7, 6.4, 1.4, 6, GJ) b:m(0, -3.6, 2.4, 3, .5, 3, k) b:m(0, -3.8, 3, 1.6, .5, 1.6, j) b:m(-3, -3.4, 1.4, .6, .6, 1, GC) b:m(-3, -3.4, 5, .6, .6, 1, GC) end
	b:m(0, -.6, 7, 8.8, 7, 1.4, k) for i = -2, 2 do b:m(i * 1.7, -4.2, 6.4 + abs(i) * .3, 1.2, .5, 1.4, i % 2 == 0 and j or GJ) end
	local h = b:at((p.gb or 0) * .003, -.05, .8, p.gb or 0, 1, p.gl or 0)
	h:m(0, 0, 0, 10.6, 8.4, 7.2, G) h:m(0, -.2, .4, 11.2, 7, 4.8, G) h:m(0, -4.2, .4, 5, 1.4, 2.8, GJ) h:m(0, -5, 2.4, 1.6, .6, 1, CY) for q = -1, 1, 2 do h:m(q * 3.9, .4, 7, 2.8, 2.2, 2.6, G) h:m(q * 3.9, -.7, 7.2, 1.5, .4, 1.6, k) h:m(q * 5.8, .2, 1, 1, 2.4, 2.4, j) h:m(q * 5.8, .2, -.8, .7, 1.4, 1.8, k) for i = 0, 1 do h:m(q * 4.2, -4.3, 1 + i * 1.1, 2, .4, .5, GC) end end
	-- pióropusz
	h:m(0, -.2, 6.8, 9.4, 7.4, 1.2, k) h:m(0, -4.1, 6.6, 2, .7, 1.6, RU) for i = -3, 3 do local g = h:at(i * .13, .12, .74, 0, 1, 10, i * 15) g:m(0, 0, 0, 1.6, .8, 6.6 - abs(i) * .7, i % 2 == 0 and k or j) g:m(0, -.2, 4.6 - abs(i) * .7, .9, .8, 1.3, i % 2 == 0 and j or GJ) end
	local e = p.oko or (n == 1 and "zamk" or "spokoj") if n == 3 and p.zas and e == "spokoj" then e = "spokoj" end
	for q = -1, 1, 2 do
		local x = q * 2.5
		if e == "zamk" then h:m(x, -4.2, 3.6, 2.6, .4, .6, INK)
		elseif e == "swieci" then h:m(x, -4.2, 3, 2.6, .5, 2.4, j) h:m(x, -4.4, 3.5, 1.2, .4, 1.4, PAP)
		elseif e == "wir" then h:m(x, -4.2, 2.9, 2.7, .5, 2.7, PAP) h:m(x, -4.5, 3.1, 1.8, .3, .6, INK) h:m(x + q * .6, -4.5, 3.6, .6, .3, 1.6, INK) h:m(x, -4.5, 4.7, 1.4, .3, .6, INK)
		elseif e == "wytrz" then h:m(x, -4.2, 3, 2.7, .5, 2.8, PAP) h:m(x - q * .4, -4.5, 3.6, 1, .4, 1.4, INK) h:m(q * 4.5, -4, 1.6, 1.4, .5, 1, RU)
		else h:m(x, -4.2, 3, 2.5, .5, e == "zdziw" and 2.8 or 2, TC) h:m(x, -4.4, 3.2, 1.1, .4, e == "zdziw" and 2.2 or 1.6, INK) h:m(x - .4, -4.6, 4.2, .5, .3, .5, PAP) if e == "zlosc" then h:at(x * .1, -.45, .52, 0, 1, 0, q * -20):m(0, 0, 0, 3.2, .7, .9, GC) end end
	end
	local u = p.ust or "mina" if u == "krzyk" then h:m(0, -5, -.6, 4.4, .6, 2.6, INK) h:m(0, -5.3, -.6, 2.6, .4, 1, RO) for q = -1, 1, 2 do h:m(q * 1.4, -5.3, 1.4, .8, .4, .8, PAP) end elseif u == "o" then h:m(0, -5, .4, 1.8, .5, 1.7, INK) elseif u == "zeby" then h:m(0, -5, .5, 3.6, .5, 1.2, PAP) h:m(0, -5.2, .9, 3.6, .3, .3, INK) else h:m(0, -5, 1.1, 2.6, .4, .5, INK) end
	-- łapy: albo zasłaniają swoje, albo robią coś w walce
	if p.zas or p.uszy then
		local typ = p.uszy and 2 or n
		for q = -1, 1, 2 do
			if typ == 1 then h:m(q * 2.6, -5.6, 2.3, 4, 1.8, 3.8, GJ) for i = -1, 1 do h:m(q * 2.6 + i * 1.2, -6.6, 4.2, .9, .5, 1.6, G) end b:at(q * .5, -.3, .56, 0, 1, -44, q * 18):m(0, 0, 0, 2.4, 2.4, 6.4, G)
			elseif typ == 2 then h:m(q * 6.6, -.6, 1.4, 1.8, 4.4, 4.2, GJ) for i = -1, 1 do h:m(q * 7.2, -.6 + i * 1.3, 4.4, 1.3, 1, 1.8, G) end b:at(q * .56, -.1, .52, 0, 1, -8, q * 22):m(0, 0, 0, 2.4, 2.4, 6, G)
			else h:m(q * 1.7, -6 - (p.nad or 0) * .2, .1, 3.2, 1.7, 3.2, GJ) for i = -1, 1 do h:m(q * 1.7 + i * 1, -6.9 - (p.nad or 0) * .2, 1.6, .8, .5, 1.4, G) end b:at(q * .5, -.3, .5, 0, 1, -56, q * -8):m(0, 0, 0, 2.4, 2.4, 6, G) end
		end
		if p.nad then for q = -1, 1, 2 do h:m(q * 4.4, -3.6, 0, 2 + p.nad * .8, 2.4 + p.nad * .6, 3 + p.nad * .5, GJ) h:m(q * 4.6, -5 - p.nad * .3, .8, 1.4, .5, 1.4, RO) end end
	else
		local ra = p.ra or { { 10, 14 }, { 10, 14 } }
		for i, q in { -1, 1 } do local l = b:at(q * .5, -.1, .64, 0, 1, -ra[i][1], q * -ra[i][2]) l:m(0, 0, -6, 2.6, 2.6, 6.4, G) l:m(0, 0, -4, 3, 3, 1.2, k) l:m(0, 0, -8, 3.8, 3.8, 3, GJ) for t = -1, 1 do l:m(t * 1.2, -2, -8.2, .9, .6, 1.4, G) end end
	end
	if p.klod then b:m(0, -4.2, 1.6, 4.4, 1.6, 3.6, TC) b:m(0, -5.1, 2.4, 1.2, .5, 1.8, INK) for q = -1, 1, 2 do b:m(q * 1.4, -4.4, 5, .9, .9, 2.2, KJ) end b:m(0, -4.4, 6.8, 3.7, .9, .9, KJ) end
	return R.duszek(o, { prog = .45, hatch = true })
end

-- ---------- rzeczy z walki ----------
-- tabliczka z numerem nad głową: tyle kropek, w jakiej kolejności uderzyć
for n = 1, 3 do M.POC["a5tnr" .. n] = function(f) local o = R.model(45, 1.7) local b = o:at(0, 0, f % 4 * .02) b:m(0, 0, 0, 14, 2, 7, CC) b:m(0, -.6, .7, 12.6, 2, 5.6, PER) for i = 1, n do local x = (i - (n + 1) / 2) * 4 b:m(x, -2, 1.8, 3.3, .7, 3.4, CY) b:m(x, -2.4, 2.6, 1.6, .5, 1.6, f % 4 < 2 and ZJ or ZL) end return R.duszek(o, { prog = .7 }) end end
-- złote wieko wielkiej skrzyni, leży kocim pyszczkiem do góry; pc = pas pod kątem f * 22.5
function M.POC.a5twie(f)
	local o = R.model(f * 22.5, 2.6) o:m(0, 0, 0, 20, 30, 2.4, CC) o:m(0, 0, 2.2, 18, 28, 2, ZL) o:m(0, 0, 4, 13, 24, 1.6, CC) for i = -1, 1 do o:m(0, i * 11, 0, 20.8, 2.4, 4.8, ZJ) o:m(0, i * 11, 4.6, 14, 2.4, 1.4, ZJ) end
	for q = -1, 1, 2 do o:m(q * 2.6, -5.6, 5.4, 2.2, 2.6, .8, TU) o:m(q * 2.6, -5.4, 6, .9, 2, .5, INK) o:m(q * 4.6, 5, 5.4, 3, 3, 1, ZL) end o:m(0, 5, 5.4, 6, 6, .7, ZL) o:m(0, -15.6, .4, 4, 1.6, 4, ZJ) return R.duszek(o, { prog = .5, hatch = true })
end
-- litery tego, co trzeci bożek trzymał w sobie tyle lat
for i, l in { "B", "L", "A" } do M.POC["a5tlit" .. i] = function(f)
	local o = R.model(45, 1.5) local b = o:at(0, 0, .2, 0, 1, 0, ({ -8, 0, 8, 0 })[f % 4 + 1]) local k, c = f % 2 == 0 and JJ or PAP, JC
	local function s(x, z, w, h) b:m(x, .4, z - .3, w + .8, 1.4, h + .8, INK) end local function v(x, z, w, h) b:m(x, -.6, z, w, 1.2, h, k) end
	local L = l == "B" and { { -1.4, 0, 1.2, 6 }, { .3, 0, 2.4, 1.2 }, { .3, 2.4, 2.4, 1.2 }, { .3, 4.8, 2.4, 1.2 }, { 1.7, .9, 1.1, 1.7 }, { 1.7, 3.4, 1.1, 1.6 } } or l == "L" and { { -1.4, 0, 1.2, 6 }, { .6, 0, 3, 1.2 } } or { { -1.5, 0, 1.2, 4.8 }, { 1.5, 0, 1.2, 4.8 }, { 0, 4.8, 2.4, 1.2 }, { 0, 2, 2.2, 1.1 } }
	for _, q in L do s(q[1], q[2], q[3], q[4]) end for _, q in L do v(q[1], q[2], q[3], q[4]) end return R.duszek(o, { prog = .9 }) end end
-- mysz ucieka z walizką
function M.mysz(rot, f) local o = R.model(rot, 1.5) local s = sin(f / 4 * 2 * pi) for q = -1, 1, 2 do o:m(q * 1, -s * q * 1.4, 0, 1.2, 1.8, 1, RO) end local b = o:at(0, 0, .08 + abs(s) * .05, 0, 1, 10) b:m(0, .4, 0, 3.6, 4, 3.4, PAL.popiel) b:m(0, -1.4, 2.6, 3.4, 3, 2.8, PAL.popiel) for q = -1, 1, 2 do b:m(q * 1.7, -.8, 5, 2, .9, 2, PAL.popielp) b:m(q * 1.7, -1.3, 5.3, 1.1, .4, 1.1, RO) b:m(q * .8, -3, 3.8, .7, .4, 1, INK) end b:m(0, -3.2, 3, .8, .6, .6, RO) b:m(0, 3, .6, .6, 3, .6, RO) b:m(3, -.4, -.4, 1.6, 4, 2.8, CC) b:m(3, -.4, 2.4, .6, 1.4, .8, ZL) b:m(3.8, -.4, .6, .3, .9, .9, ZJ) return R.duszek(o, { prog = .7 }) end
return M
