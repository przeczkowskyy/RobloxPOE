--!native
--!optimize 2
-- SMOKING MOUNTAIN: to, co stoi dookoła plansz i mija kotka w podróży (OTOCZ), brama krainy i teren za ścianami, osobny dla każdego poziomu:
-- 1 = tarasy agawy na zboczu, 2 = pola czarnego szkła z jeziorami lawy, 3 = krater, czyli bazaltowe stopnie schodzące do lawy.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local A = require(script.Parent.Azt)
local cos, sin, pi, floor, max, min, abs = math.cos, math.sin, math.pi, math.floor, math.max, math.min, math.abs
local BA, BC, BJ, OB, OJ, OK, LA, LJ, LB = PAL.a4baz, PAL.a4bazc, PAL.a4bazj, PAL.a4obs, PAL.a4obsj, PAL.a4obsb, PAL.a4law, PAL.a4lawj, PAL.a4lawb
local AG, AC, AJ, SI, INK, PAP = PAL.a4aga, PAL.a4agac, PAL.a4agaj, PAL.a4sia, PAL.tusz, PAL.papier
local M = {}
local function mo(rot, f, prog) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = prog or .4, hatch = true }) end end
local function wal(o, x, y, z, w, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z, w * q[1], w * q[2], h, k) end end
local function agawa(o, x, y, k) for i = 0, 7 do o:at(x, y, 0, i * 45 + 9, 1, -54):box(0, 0, 0, .5 * k, .24, 2 * k, i % 2 == 0 and AG or AC) end for i = 0, 5 do o:at(x, y, .2, i * 60, 1, -28):box(0, 0, 0, .46 * k, .24, 1.8 * k, i % 2 == 0 and AJ or AG) end end
local function slupy(o, x, y, h) for i, q in { { 0, 0, 1 }, { 1.1, .4, .7 }, { -1, .5, .85 }, { .5, -1, .5 }, { -.6, -.9, .62 }, { 1.6, -.7, .3 } } do wal(o, x + q[1], y + q[2], 0, 1.2, h * q[3], i % 3 == 0 and BJ or i % 3 == 1 and BA or BC) o:box(x + q[1], y + q[2], h * q[3], .7, .7, .1, PAL.a4popj) end end
local function iglica(o, x, y, h, bok) local b = o:at(x, y, 0, 25, 1, 0, bok) for i = 0, 3 do local w = 1.1 - i * .24 b:box(0, 0, i * h / 4, w, w * .7, h / 4 + .05, i % 2 == 0 and OJ or OB) b:box(w * .28, -w * .36, i * h / 4, w * .26, .06, h / 4, OK) end end
local function komin(o, x, y, k) for i = 0, 3 do wal(o, x, y, i * .6 * k, (3.2 - i * .5) * k, .65 * k, i % 2 == 0 and BC or BA) end for i = 0, 4 do local a = i * 1.256 o:box(x + cos(a) * .6 * k, y + sin(a) * .6 * k, 2.3 * k, .5 * k, .5 * k, .4 * k, SI) end o:box(x, y, 2.4 * k, .8 * k, .8 * k, .2, LJ) end
local function dym(o, x, y, z) for i, q in { { 0, 0, 1 }, { .4, .8, 1.3 }, { -.2, 1.7, 1.1 }, { .3, 2.4, .7 } } do wal(o, x + q[1], y, z + q[2], 1.2 * q[3], .8, i % 2 == 0 and PAL.a4par or PAP) end end
local function swieca(o, x, y, h) o:box(x, y, 0, .9, .9, h, PAL.a4kakc) for q = -1, 1, 2 do o:box(x + q * .3, y, 0, .18, .96, h - .1, PAL.a4kak) o:box(x + q * .85, y, h * (.42 + q * .08), 1, .5, .5, PAL.a4kakc) o:box(x + q * 1.2, y, h * (.42 + q * .08), .6, .6, 1.4, PAL.a4kak) end o:box(x, y, h, .4, .4, .3, PAL.aztroz) end
local function glaz(o, x, y, k) o:box(x, y, 0, 2.2 * k, 1.7 * k, k, BC) o:box(x, y, 0, 1.7 * k, 2.2 * k, 1.1 * k, BA) o:box(x + .2, y, k, 1.4 * k, 1.4 * k, .7 * k, BJ) o:box(x - .2, y - 1.12 * k, .2 * k, .9 * k, .06, .18 * k, LA) o:box(x + .2, y - 1.13 * k, .34 * k, .2 * k, .07, .5 * k, LJ) end
local function kot(o, x, y, k) -- bożek góry z ogniem na głowie
	o:box(x, y, 0, 3.6 * k, 3 * k, .6 * k, BC) o:box(x, y, .6 * k, 2.8 * k, 2.4 * k, 2.2 * k, BA) o:box(x, y - .1, 2.8 * k, 3.2 * k, 2.6 * k, 2.3 * k, BA) o:box(x, y - 1.5 * k, 3 * k, 1.2 * k, .5 * k, .8 * k, BJ)
	for q = -1, 1, 2 do o:box(x + q * 1.1 * k, y, 5 * k, .8 * k, .8 * k, .8 * k, BJ) o:box(x + q * .8 * k, y - 1.45 * k, 3.9 * k, .7 * k, .2, .5 * k, LJ) o:box(x + q * .8 * k, y - 1.5 * k, 3.9 * k, .16 * k, .2, .5 * k, INK) o:box(x + q * .9 * k, y - 1.2 * k, .6 * k, .8 * k, .9 * k, .7 * k, BJ) end
	wal(o, x, y, 5.1 * k, 1.6 * k, .5 * k, BC) wal(o, x, y, 5.5 * k, 1.1 * k, .5 * k, LA) wal(o, x, y, 5.9 * k, .7 * k, .6 * k, LJ)
end
local DRZ = {
	mo(20, function(o) komin(o, 0, 0, 1.25) dym(o, 0, 0, 3.3) end),
	mo(45, function(o) slupy(o, 0, 0, 5.4) glaz(o, 2.4, -1.6, .7) end),
	mo(0, function(o) iglica(o, 0, 0, 5, 4) iglica(o, -1.1, .3, 3.2, -14) iglica(o, 1.2, -.2, 2.6, 16) end),
	mo(30, function(o) kot(o, 0, 0, 1) agawa(o, 2.6, -1.8, .7) end),
	mo(0, function(o) swieca(o, 0, 0, 5) agawa(o, 1.8, -1.2, .8) end),
	mo(10, function(o) agawa(o, 0, 0, 1.2) o:box(0, 0, .4, .3, .3, 4.6, PAL.a4kakj) for i = 0, 4 do local a = i * 2.2 local r = 1.2 - i * .16 o:box(cos(a) * r * .5, sin(a) * r * .5, 2.6 + i * .55, abs(cos(a)) * r + .2, abs(sin(a)) * r + .2, .14, PAL.a4kak) wal(o, cos(a) * r, sin(a) * r, 2.7 + i * .55, .9, .4, SI) end end),
}
local NIS = { mo(12, function(o) glaz(o, 0, 0, 1) end), mo(0, function(o) agawa(o, 0, 0, 1) agawa(o, 1.9, -1, .7) end), mo(30, function(o) iglica(o, 0, 0, 1.6, 8) iglica(o, .9, -.5, 1.1, -14) iglica(o, -.9, -.2, .9, -20) end) }
local rz = table.clone(DRZ) for _, q in NIS do table.insert(rz, q) end
local function mie(a, b, t) return R.u32(R.mix(R.hx(a), R.hx(b), t)) end
M.OTOCZ = { drz = 6, nis = 3, barwa = AG, rz = rz,
	brama = function() -- dwie kamienne łapy góry, między nimi paszcza z ogniem
		local o = R.model(45, 1)
		o:box(0, 1.6, 0, 6.2, .3, 5.6, INK)
		for q = -1, 1, 2 do kot(o, q * 4.2, 0, .95) iglica(o, q * 6.8, -.6, 2.6, q * 12) agawa(o, q * 6, -2, .6) end
		o:box(0, 0, 5.2, 6.6, 1.5, 1.2, BA) o:box(0, -.1, 5.2, 6.4, 1.5, .3, PAL.aztcyn) o:box(0, -.1, 6.2, 6.8, 1.6, .3, BJ) for i = -2, 2 do o:box(i * 1.2, -.86, 5.6, .7, .1, .44, i % 2 == 0 and LJ or LA) end
		for i = -2, 2 do o:box(i * 1.1, -.4, 4.5 - i % 2 * .3, .5, .4, .8 + i % 2 * .3, OJ) o:box(i * 1.1 + .1, -.62, 4.5 - i % 2 * .3, .12, .06, .7, OK) end
		wal(o, 0, 0, 6.5, 2.4, .5, BC) wal(o, 0, 0, 7, 1.7, .5, LA) wal(o, 0, 0, 7.4, 1.1, .7, LJ) wal(o, 0, 0, 8, .5, .5, LB)
		return R.duszek(o, { prog = .4 })
	end,
	niebo = { PAL.a4spodc, PAL.a4obsj, PAL.a4lawc, PAL.a4lawr }, sl = LJ, dal = PAL.a4spod, sr = PAL.a4spod, tr = PAL.a4popc, trc = PAL.a4spod, sc = PAL.a4sc, scc = PAL.a4scc, py = { LJ, LA },
	daleko = function(SZ, hh)
		-- góra jest coraz bliżej: wielki stożek z żarzącym się kraterem, obok dwa mniejsze i grzbiet z iglic
		A.wulkan(floor(SZ * .5), hh - 34, 620, 214, mie(PAL.a4bazc, PAL.a4lawc, .22), mie(LA, PAL.a4lawc, .3), O.c(LJ), mie(PAL.a4popj, PAL.a4lawc, .3))
		A.wulkan(floor(SZ * .13), hh - 40, 260, 90, mie(PAL.a4spod, PAL.a4lawc, .3), mie(PAL.a4lawr, PAL.a4lawc, .3), O.c(LJ), mie(PAL.a4pop, PAL.a4lawc, .4))
		A.wulkan(floor(SZ * .84), hh - 40, 300, 110, mie(PAL.a4spod, PAL.a4lawc, .3), mie(PAL.a4lawr, PAL.a4lawc, .3), O.c(LJ), mie(PAL.a4pop, PAL.a4lawc, .4))
		local m1, m2 = mie(PAL.a4spod, PAL.a4lawc, .12), mie(PAL.a4obsb, PAL.a4lawc, .3)
		for x = 0, SZ - 1, 2 do local v = x / SZ * 2 * pi local h = floor((10 * sin(v * 4 + 1) + 6 * sin(v * 9)) / 2) * 2 O.pkt(x, hh - 40 - h, 2, 90, m1) end
		for x = 8, SZ, 38 do local e = 16 + (x * 7) % 23 for v = 0, e do local s = floor((1 - v / e) * 6) + 1 O.pkt(x - s, hh - 40 - v, 2 * s, 1, m1) if v < e - 3 then O.pkt(x + s - 2, hh - 40 - v, 1, 1, m2) end end end
	end,
}

-- ---------- teren za ścianami ----------
local Kr = nil
local function kr_() Kr = Kr or require(script.Parent.Krance) return Kr end
local function szach(fx, fy) return (floor(fx) + floor(fy)) % 2 end
local function lawa(fx, fy, w, px, py) if w < 6 and py == 10 + w * 3 and px > 10 + w * 3 and px < 30 + w * 2 then return 3 end return (floor(fx * 2 + w) + floor(fy * 2)) % 5 == 0 and 2 or 1 end
local function szklo(fx, fy, w, px, py) local q = (fx + fy * .6 + w * .37) % 1.3 return q < .12 and 3 or q < .5 and 2 or 1 end
local GR = { -- pierwszy grunt mają też nieodkryte sale
	{ b = { PAL.a4pop, PAL.a4popc, PAL.a4popj }, g = function(fx, fy, w, px, py) return szach(fx, fy) == 0 and 1 or w == 3 and (px * 7 + py * 13) % 37 == 0 and 3 or 2 end },
	{ b = { AG, PAL.a4ziec, AJ }, g = function(fx, fy, w) local q = fy % 1 return q < .34 and 2 or (fx * 2 + w * .5) % 1 < .3 and 3 or 1 end }, -- rzędy agawy
	{ b = { OB, PAL.a4obsc, OJ }, g = szklo },
	{ b = { LA, PAL.a4lawr, LJ }, g = lawa },
	{ b = { BA, BC, BJ }, g = function(fx, fy, w) if fx < .08 or fy < .08 then return 2 end return w == 5 and szach(fx, fy) == 0 and 3 or 1 end },
	{ b = { PAL.a4zie, PAL.a4ziec, PAL.a4ziej }, g = function(fx, fy, w, px, py) return fy % 1 < .3 and 2 or w == 3 and (px * 7 + py * 13) % 37 == 0 and 3 or 1 end },
}
-- co rośnie: { [grunt] = { numery rzeczy od, do, jak często } }; numery z listy rz niżej
local ROS = {
	{ [2] = { 1, 3, .16 }, [6] = { 1, 3, .22 }, [5] = { 4, 4, .3 } },
	{ [3] = { 5, 6, .15 }, [5] = { 4, 7, .2 }, [1] = { 7, 7, .1 } },
	{ [5] = { 7, 8, .1 }, [1] = { 4, 4, .14 } },
}
local H = {
	function(a, b, d) -- tarasy pól schodzą w dół zbocza, gdzieniegdzie czarna skała
		local k = kr_() local n = k.szum(a / 11, b / 11, 3) local t = floor((a - b) / 6 + n * 2.4)
		if k.szum(a / 5, b / 5, 8) > .86 and d > 3 then return (n + .6) * 3 * k.gl(1, 6, d), 5 end
		return (t % 3 - 1 + floor(n * 3)) * 1.1 * k.gl(0, 6, d), t % 5 == 0 and 6 or 2
	end,
	function(a, b, d) -- czarne szkło, w dolinach jeziora lawy
		local k = kr_() local n = k.szum(a / 8, b / 8, 3)
		if n < .34 and d > 1 then return -1.4, 4, floor(k.los(a, b, 4) * 16) end
		return floor((n - .34) * 9) * 1.3 * k.gl(0, 5, d), k.szum(a / 4, b / 4, 9) > .7 and 1 or n > .74 and 5 or 3
	end,
	function(a, b, d) -- krater: im dalej od szlaku, tym niżej; na dnie lawa, z której wystają słupy
		local k = kr_() local n = k.szum(a / 7, b / 7, 3) local st = floor(max(0, d - 1) / 3.4 + n * 1.4)
		if st >= 3 then if n > .7 then return -2.4, 5 end return -6.4, 4, floor(k.los(a, b, 4) * 16) end
		return .6 - st * 2.1, n > .55 and 1 or 5
	end,
}
-- silnik ma jeden przepis na krainę, więc o tym, który to poziom, decyduje ostatnio złożona plansza
local function poziom() return O.zlozona("azt4p1") and 1 or O.zlozona("azt4p2") and 2 or 3 end
M.TEREN = { mrok = PAL.a4spodc, zasieg = 32, moc = .78, lip = 4, prog = 2, gleb = 14, grunt = GR, s = { { BA, 11 }, { BC, 3 }, { PAL.a4zie, 5 }, { BC, 3 } },
	h = function(a, b, d) return H[poziom()](a, b, d) end,
	rz = function() return { DRZ[6], DRZ[5], NIS[2], DRZ[2], DRZ[3], NIS[3], NIS[1], DRZ[1] } end, rzile = 8,
	r = function(a, b, d, z, g, cap) local q = ROS[poziom()][g] if not q or cap < 5 or kr_().los(a, b, 21) > q[3] then return nil end return floor(q[1] + Kr.los(a, b, 22) * (q[2] - q[1] + 1)), floor((Kr.los(a, b, 23) - .5) * 26), floor((Kr.los(a, b, 24) - .5) * 14) end,
}
-- tło okna mapy: czarne skały, kominki i agawa
M.MINI = { k = PAL.a4bazc, g = .82, t = .4, r = {
	function(o) slupy(o, 0, 0, 3.6) end,
	function(o) iglica(o, 0, 0, 4, 6) iglica(o, 1, -.4, 2.4, -10) end,
	function(o) komin(o, 0, 0, 1) end,
	function(o) agawa(o, 0, 0, 1.2) end,
	function(o) glaz(o, 0, 0, 1.1) end,
	function(o) swieca(o, 0, 0, 3.6) end,
} }
return M
