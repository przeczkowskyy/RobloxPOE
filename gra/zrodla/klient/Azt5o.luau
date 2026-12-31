--!native
--!optimize 2
-- TEMPLE OF THE SUN: to, co stoi dookoła plansz i mija kotka w podróży (OTOCZ), brama krainy i teren za ścianami, osobny dla każdego poziomu:
-- 1 = wiszące ogrody na tarasach piramidy, 2 = środek piramidy: lity kamień z żyłami turkusu i złotem w szczelinach, 3 = szczyt pod zaćmieniem, stopnie schodzą w fioletową noc.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local A = require(script.Parent.Azt)
local cos, sin, pi, floor, max, min, abs, sqrt = math.cos, math.sin, math.pi, math.floor, math.max, math.min, math.abs, math.sqrt
local K, KC, KJ, CY, CC = PAL.aztkam, PAL.aztkamc, PAL.aztkamj, PAL.aztcyn, PAL.aztcync
local ZL, ZC, ZJ, TU, TC, TJ = PAL.a5zl, PAL.a5zlc, PAL.a5zlj, PAL.a5tu, PAL.a5tuc, PAL.a5tuj
local LI, LC, LJ, RO, KU, INK, PER = PAL.aztlis, PAL.aztlisc, PAL.aztlisj, PAL.aztroz, PAL.aztkuk, PAL.tusz, PAL.a5per
local M = {}
local function mo(rot, f, prog) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = prog or .4, hatch = true }) end end
local wal = A.wal
local function ogien(o, x, y, z, k) wal(o, x, y, z, 1.5 * k, .4 * k, ZC) wal(o, x, y, z + .35 * k, 1.7 * k, .2 * k, ZL) o:box(x, y, z + .5 * k, .9 * k, .9 * k, .6 * k, PAL.ogien) o:box(x, y, z + .9 * k, .6 * k, .6 * k, .7 * k, PAL.ogienj) o:box(x, y, z + 1.5 * k, .3 * k, .3 * k, .4 * k, PAL.zloto) end
-- stojące słońce z kocim pyszczkiem, z = środek
local function slonce(o, x, y, z, r)
	for i = 0, 11 do local a = i * pi / 6 local q = r * (i % 2 == 0 and 1.16 or 1.3) o:box(x + cos(a) * q, y + .1, z + sin(a) * q - r * .13, r * .3, .24, r * .3, i % 2 == 0 and ZC or ZL) end
	for i, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z - r * q[2], 2 * r * q[1], .3, 2 * r * q[2], ZL) o:box(x, y - .1, z - r * .7 * q[2], 1.4 * r * q[1], .3, 1.4 * r * q[2], ZJ) end
	for q = -1, 1, 2 do o:box(x + q * r * .3, y - .3, z, r * .18, .1, r * .3, INK) o:box(x + q * r * .44, y - .26, z + r * .5, r * .32, .2, r * .3, ZL) end o:box(x, y - .3, z - r * .2, r * .2, .1, r * .14, CY) o:box(x, y - .3, z - r * .36, r * .44, .1, r * .08, INK)
end
local function taras(o, w, n, h, ziel) -- schodkowy blok, na stopniach zieleń
	for i = 0, n - 1 do local s = w * (1 - i / (n + .7)) o:box(0, 0, i * h, s, s, h, i % 2 == 0 and K or KC) o:box(0, 0, i * h + h - .16, s + .1, s + .1, .18, KJ) o:box(0, 0, i * h, s + .06, s + .06, .26, CC)
		if ziel then local e = s / 2 - .2 for q = -1, 1 do o:box(q * s * .3, -e, i * h + h, .9, .5, .4, q == 0 and RO or LJ) o:box(e, q * s * .3, i * h + h, .5, .9, .4, q == 0 and KU or LI) o:box(q * s * .3 + .3, -s / 2 - .06, i * h + h * .3, .3, .16, h * .6, LI) end end
	end return n * h
end
local function donica(o, x, y, k) o:box(x, y, 0, 1.6 * k, 1.6 * k, .8 * k, KC) o:box(x, y, .7 * k, 1.8 * k, 1.8 * k, .24 * k, CY) for i = 0, 6 do o:at(x, y, .8 * k, i * 51, k, -38):box(0, 0, 0, .5, .24, 1.7, i % 2 == 0 and LJ or LI) end for i = 0, 3 do local a = i * 1.57 + .4 wal(o, x + cos(a) * .6 * k, y + sin(a) * .6 * k, 1.6 * k + i % 2 * .4, .6 * k, .4 * k, ({ RO, KU, CY, PER })[i + 1]) end end
local function krzak(o, x, y, k) wal(o, x, y, 0, 2.4 * k, .8 * k, LC) wal(o, x, y, .7 * k, 2.2 * k, .8 * k, LI) wal(o, x, y, 1.4 * k, 1.4 * k, .5 * k, LJ) for i = 0, 4 do local a = i * 1.256 o:box(x + cos(a) * .9 * k, y + sin(a) * .9 * k, 1.2 * k, .4 * k, .4 * k, .4 * k, i % 2 == 0 and RO or KU) end end
local function posag(o, x, y, k, a, b) o:box(x, y, 0, 2.8 * k, 2.8 * k, .6 * k, KC) o:box(x, y, .6 * k, 1.8 * k, 1.6 * k, 1.8 * k, a) o:box(x, y - .3 * k, .6 * k, 1.5 * k, 1.3 * k, 1.2 * k, b) o:box(x, y - .2 * k, 2.2 * k, 2 * k, 1.7 * k, 1.4 * k, a)
	for q = -1, 1, 2 do o:box(x + q * .7 * k, y - .1 * k, 3.6 * k, .5 * k, .5 * k, .5 * k, a) o:box(x + q * .45 * k, y - 1.06 * k, 2.7 * k, .4 * k, .1, .4 * k, TC) end for i = -2, 2 do o:at(x, y + .1 * k, 3.5 * k, 0, 1, 0, i * 22):box(0, 0, 0, .34 * k, .2 * k, (1.7 - abs(i) * .15) * k, ({ CY, TU, KU })[abs(i) + 1]) end end
local function zloto(o, x, y, k) wal(o, x, y, 0, 2.6 * k, .5 * k, ZC) wal(o, x, y, .4 * k, 2 * k, .5 * k, ZL) wal(o, x, y, .8 * k, 1.2 * k, .5 * k, ZJ) o:box(x + .6 * k, y - .5 * k, .7 * k, .4 * k, .4 * k, .4 * k, PAL.a5rub) o:box(x - .7 * k, y - .3 * k, .7 * k, .36 * k, .36 * k, .4 * k, TJ) end
local function filar(o, x, y, h, k) o:box(x, y, 0, 1.7, 1.7, .5, KC) o:box(x, y, .5, 1.2, 1.2, h - 1.2, K) for i = 0, floor(h / 1.2) - 2 do o:box(x, y, .8 + i * 1.2, 1.3, 1.3, .4, i % 2 == 0 and k or KU) end o:box(x, y, h - .7, 1.5, 1.5, .3, ZL) o:box(x, y, h - .4, 1.9, 1.9, .5, KJ) end
local DRZ = {
	mo(0, function(o) local z = taras(o, 5.4, 3, 1.5, true) krzak(o:at(0, 0, z), 0, 0, .9) end),
	mo(45, function(o) A.piramida(o, 0, 0, 7, 5, 1.05, K, KC, true) donica(o, -3.6, -3, .6) end),
	mo(0, function(o) A.palma(o, -.4, .3, 5.4, 1) donica(o, 1.4, -1, .8) end),
	mo(30, function(o) posag(o, 0, 0, 1.3, ZL, ZJ) end),
	mo(20, function(o) o:box(0, .3, 0, 3.4, 1.4, .6, KC) o:box(0, .3, .6, 2.6, 1, .5, K) slonce(o, 0, 0, 3, 1.7) end),
	mo(0, function(o) filar(o, 0, 0, 5.4, TU) donica(o, 1.7, -1.1, .6) end),
}
local NIS = { mo(0, function(o) krzak(o, 0, 0, 1) donica(o, 1.9, -.8, .7) end), mo(20, function(o) o:box(0, 0, 0, 2.4, 1.8, 1, K) o:box(-.3, .2, 1, 1.5, 1.2, .8, KJ) o:box(1.7, -.7, 0, 1.1, 1, .7, KC) o:box(-.2, -.95, .3, .6, .1, .5, CY) end), mo(30, function(o) zloto(o, 0, 0, .9) end) }
local rz = table.clone(DRZ) for _, q in NIS do table.insert(rz, q) end
local function mie(a, b, t) return R.u32(R.mix(R.hx(a), R.hx(b), t)) end
M.OTOCZ = { drz = 6, nis = 3, barwa = LI, rz = rz,
	brama = function() -- wrota szczytu: dwa złote koty na schodkowych cokołach, nad nimi wielkie słońce
		local o = R.model(45, 1)
		o:box(0, 1.6, 0, 6.2, .3, 5.6, INK)
		for q = -1, 1, 2 do
			o:box(q * 4.4, .2, 0, 3.6, 2.8, .8, KC) for i = 0, 3 do o:box(q * (4.4 - i * .12), .2, .8 + i * 1.2, 3 - i * .1, 2.3, 1.2, i % 2 == 0 and K or KJ) end
			o:box(q * 4.4, -1, 1.2, 1.6, .2, 3.4, TU) for i = 0, 2 do o:box(q * 4.4, -1.14, 1.5 + i * 1.05, .9, .1, .7, i % 2 == 0 and ZJ or CY) end
			posag(o, q * 7, -.6, .8, ZL, ZJ) ogien(o, q * 2.6, -2, 0, .8)
			for i = 0, 1 do o:box(q * (2.7 - i * .7), .2, 4 + i * .8, 1, 2.3, .82, i == 0 and KJ or K) end
		end
		o:box(0, .2, 5.6, 11, 2.7, .8, KJ) for i = -4, 4 do o:box(i * 1.15, -1.2, 5.75, .7, .1, .5, i % 2 == 0 and CY or TU) end o:box(0, .2, 6.4, 7.4, 2.2, .6, K) o:box(0, .2, 7, 4.6, 1.8, .5, KC)
		slonce(o, 0, -.6, 8.6, 1.9) for q = -1, 1, 2 do ogien(o, q * 4.6, .2, 6.4, .9) end
		return R.duszek(o, { prog = .4 })
	end,
	niebo = { PAL.a5fic, PAL.a5fi, PAL.aztroz, ZJ }, sl = PAL.a5korj, dal = PAL.a5spod, sr = PAL.aztlisc, tr = PAL.aztzie, trc = LI, sc = PAL.aztsc, scc = PAL.aztscc, py = { ZJ, RO },
	daleko = function(SZ, hh)
		-- świątynia zajmuje całe niebo: olbrzymie schody, na szczycie słońce z uszami
		local X = floor(SZ * .5)
		local c = mie(PAL.aztroz, ZJ, .7) for v = -46, 46 do local s = floor(sqrt(46 * 46 - v * v)) O.pkt(X - s, hh - 232 + v, 2 * s, 1, v % 6 < 2 and v > 0 and mie(PAL.aztroz, ZJ, .55) or c) end
		for q = -1, 1, 2 do for v = 0, 20 do O.pkt(X + q * 32 - (20 - v) // 2 - 3, hh - 284 + (20 - v) * -1 + 20, 26 - v, 2, c) end end
		A.schodki(X, hh - 44, 620, 9, 18, mie(KJ, PAL.aztroz, .25), mie(K, PAL.a5fi, .4), mie(PER, PAL.aztroz, .2))
		for i, q in { { .1, 230, 6, 13 }, { .88, 250, 6, 13 } } do A.schodki(floor(SZ * q[1]), hh - 44, q[2], q[3], q[4], mie(KJ, PAL.a5fi, .4), mie(K, PAL.a5fi, .6), mie(PER, PAL.a5fi, .35)) end
		local m1, m2 = mie(LC, PAL.a5fi, .35), mie(LC, PAL.a5fic, .2)
		for r = 0, 1 do for x = -10, SZ + 10, 26 do local e = 14 + (x * 7 + r * 5) % 11 local a, b = x + r * 13, hh - 40 + r * 22 - (x * 3) % 13 for v = -e, e do local s = floor(sqrt(e * e - v * v) * 1.25) O.pkt(a - s, b + v, 2 * s, 1, r == 0 and m1 or m2) end end O.pkt(0, hh - 36 + r * 22, SZ, 60, r == 0 and m1 or m2) end
	end,
}

-- ---------- teren za ścianami ----------
local Kr = nil
local function kr_() Kr = Kr or require(script.Parent.Krance) return Kr end
local function szach(fx, fy) return (floor(fx) + floor(fy)) % 2 end
local function krop(px, py, n) return (px * 7 + py * 13) % n == 0 end
local GR = {
	{ b = { K, KC, KJ }, g = function(fx, fy, w, px, py) if fx < .07 or fy < .07 then return 2 end return (w * 5 + floor(fx) * 3) % 11 == 0 and 3 or krop(px, py, 97) and 2 or 1 end }, -- płyty tarasu; ten grunt mają też nieodkryte sale
	{ b = { PAL.aztzie, PAL.aztziec, LJ }, g = function(fx, fy, w, px, py) return krop(px, py, 23) and 3 or krop(px + w, py, 31) and 2 or 1 end }, -- ogród
	{ b = { LI, LC, RO }, g = function(fx, fy, w, px, py) return krop(px + w * 3, py, 29) and 3 or (floor(fx * 3) + floor(fy * 3) + w) % 3 == 0 and 2 or 1 end }, -- kwitnący żywopłot
	{ b = { TC, PAL.aztnoc, TU }, g = function(fx, fy, w) local q = (fx * .8 + fy + w * .21) % 1.7 return q < .16 and 3 or szach(fx * 1.5, fy * 1.5) == 0 and 2 or 1 end }, -- turkusowa żyła
	{ b = { ZL, ZC, ZJ }, g = function(fx, fy, w, px, py) return krop(px, py, 11) and 3 or krop(px + 3, py, 7) and 2 or 1 end }, -- złoto
	{ b = { PAL.a5fi, PAL.a5fic, PAL.a5fij }, g = function(fx, fy, w) if fx < .08 or fy < .08 then return 2 end return w % 7 == 0 and 3 or 1 end }, -- stopnie w cieniu
	{ b = { PAL.a5ob, PAL.a5obc, PAL.a5cieb }, g = function(fx, fy, w, px, py) return krop(px, py, 61) and 3 or krop(px, py, 17) and 2 or 1 end }, -- noc na dole
	{ b = { PAL.aztwoda, PAL.aztwoda, PAL.aztwodaj }, g = function(fx, fy, w, px, py) return (py + w) % 9 == 0 and px % 7 < 4 and 3 or 1 end },
}
local ROS = {
	{ [2] = { 1, 3, .16 }, [3] = { 7, 7, .08 }, [1] = { 4, 6, .07 } },
	{ [5] = { 9, 9, .3 }, [1] = { 4, 6, .06 } },
	{ [6] = { 4, 6, .06 } },
}
local H = {
	function(a, b, d) -- tarasy schodzą w dół wielkimi stopniami, na każdym ogród albo basen
		local k = kr_() local n = k.szum(a / 9, b / 9, 3) local e = max(0, d - 1 + n * 3 - 1.5) local st = floor(e / 5)
		local z = .8 - st * 2.4 local kraw = e % 5
		if kraw > 3.9 then return z + .5, 1 end -- murek na brzegu stopnia
		if n > .78 and kraw > 1.2 and kraw < 3.2 then return z - .4, 8 end
		return z, kraw < .9 and 1 or k.szum(a / 3.4, b / 3.4, 8) > .64 and 3 or 2
	end,
	function(a, b, d) -- lita bryła wyższa od sal, a w niej szczeliny ze złotem
		local k = kr_() local n = k.szum(a / 6, b / 6, 3)
		if d > 1.5 and n < .24 then return -1.2, 5 end
		return 2.6 + floor(min(3, d / 4) + n * 1.5) * 1.6, k.szum(a / 4, b / 4, 9) > .68 and 4 or 1
	end,
	function(a, b, d) -- szczyt: strome stopnie gubią się w fioletowej nocy
		local st = floor(max(0, d - 1) / 3.6) if st >= 5 then return -15, 7 end
		return .6 - st * 2.8, d < 2 and 1 or 6
	end,
}
local function poziom() return O.zlozona("azt5p1") and 1 or O.zlozona("azt5p2") and 2 or 3 end
M.TEREN = { mrok = PAL.a5spodc, zasieg = 30, moc = .8, lip = 4, prog = 2, gleb = 14, grunt = GR, s = { { KJ, 2 }, { K, 9 }, { CC, 3 }, { KC, 11 }, { CC, 3 } },
	h = function(a, b, d) return H[poziom()](a, b, d) end,
	rz = function() return { DRZ[1], DRZ[3], NIS[1], DRZ[4], DRZ[5], DRZ[6], NIS[1], NIS[2], NIS[3] } end, rzile = 9,
	r = function(a, b, d, z, g, cap) local q = ROS[poziom()][g] if not q or cap < 5 or kr_().los(a, b, 21) > q[3] then return nil end return floor(q[1] + Kr.los(a, b, 22) * (q[2] - q[1] + 1)), floor((Kr.los(a, b, 23) - .5) * 20), floor((Kr.los(a, b, 24) - .5) * 10) end,
}
-- tło okna mapy: stopnie, słońca i donice
M.MINI = { k = KC, g = .82, t = .4, r = {
	function(o) taras(o, 3.6, 3, 1.1, true) end,
	function(o) o:box(0, .3, 0, 2.6, 1.2, .5, KC) slonce(o, 0, 0, 2.1, 1.3) end,
	function(o) donica(o, 0, 0, 1.1) end,
	function(o) filar(o, 0, 0, 3.8, TU) end,
	function(o) posag(o, 0, 0, .9, ZL, ZJ) end,
	function(o) zloto(o, 0, 0, 1) end,
} }
M.slonce, M.wal = slonce, wal
return M
