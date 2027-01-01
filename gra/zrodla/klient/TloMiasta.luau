--!native
--!optimize 2
-- Krajobrazy krain miasta na ekran podróży (Tlo.luau, T.las z petla): kanały, złomowisko o zachodzie i muzeum nocą. Zapis jak OTOCZ krain, a do tego:
-- tyl(w, h, chod) = co widać zamiast nieba ze słońcem, grunt(w, h, chod, od, dj, d, t) = własna podłoga (od..dj = ścieżka, d = ile już ujechało)
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local floor, max, min, abs, sin, cos, pi, sqrt = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi, math.sqrt
local INK, c = R.INK, O.c
local function mie(a, b, t) return R.u32(R.mix(R.hx(a), R.hx(b), t)) end
local function hex(a, b, t) local k = mie(a, b, t) return ("%02x%02x%02x"):format(bit32.band(k, 255), bit32.extract(k, 8, 8), bit32.extract(k, 16, 8)) end
local function mo(rot, f, prog) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = prog or .4 }) end end
local function wal(o, x, y, z, w, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z, w * q[1], w * q[2], h, k) end end
-- przejście barw z góry na dół, między nimi raster
local function przejscie(w, y0, y1, l)
	local n = #l - 1
	for y = y0, y1 - 1 do
		local e = min(n - .001, (y - y0) / (y1 - y0) * n)
		local i, u = floor(e) + 1, e % 1
		O.pkt(0, y, w, 1, l[i])
		if u > .4 then local co = u > .8 and 2 or 4 for x = (y % 2) * co // 2, w - 1, co do O.pkt(x, y, 1, 1, l[i + 1]) end end
	end
end
local function kolko(x, y, r, k) for q = -r, r do local s = floor(sqrt(r * r - q * q)) O.pkt(x - s, y + q, 2 * s, 1, k) end end
local M = {}

-- ---------- kanały: ceglany tunel z łukami, obok chodnika płynie ściek ----------
local KM, KMC, KMJ = PAL.kmur, PAL.kmurc, PAL.kmurj
M.kanal = {
	drz = 3, nis = 2, dal = mie(KMC, PAL.mrokc, .6), sr = hex(KMC, PAL.mrok, .55), tr = PAL.kanalc, trc = PAL.kmurc, sc = PAL.kanal, scc = PAL.kanalj, py = { PAL.szlamj, PAL.oslonaj },
	rz = {
		-- filar z latarnią
		mo(45, function(o) o:box(0, 0, 0, 2.6, 2.6, .8, KMC) o:box(0, 0, .8, 1.9, 1.9, 6.4, KM) for i = 0, 4 do o:box(i % 2 * .7 - .35, -.98, 1.3 + i * 1.1, .9, .08, .4, KMC) end o:box(0, 0, 7.2, 2.7, 2.7, .7, KMJ) o:box(0, -1.3, 4.9, .3, .8, .3, PAL.latarnia) o:box(0, -1.7, 3.9, .9, .9, 1, PAL.swiatlo) o:box(0, -1.7, 4.9, 1.2, 1.2, .25, PAL.latarnia) end),
		-- rura, z której cieknie szlam
		mo(45, function(o) wal(o, 0, 0, 0, 3.4, .25, PAL.szlam) wal(o, 0, .2, .25, 2, .15, PAL.szlamj) o:box(0, 1.6, 0, 1.5, 1.5, 6.6, KMC) o:box(0, 1.6, 2, 1.9, 1.9, .5, KMJ) o:box(0, 1.6, 5.4, 1.9, 1.9, .5, KMJ) o:box(0, .3, 3.2, 1.6, 1.8, 1.6, KMC) o:box(0, -.6, 3, 2, .5, 2, KMJ) o:box(0, -.9, 3.4, 1.2, .2, 1.2, PAL.tusz) o:box(0, -.8, .3, .8, .4, 3.3, PAL.szlamj) end),
		-- drabina do włazu
		mo(45, function(o) o:box(0, .8, 0, 3.6, .5, 7.4, KM) for q = -1, 1, 2 do o:box(q * .9, .1, 0, .25, .25, 7.2, PAL.stal) end for i = 0, 7 do o:box(0, .1, .5 + i * .85, 1.8, .2, .2, PAL.stalj) end end),
		-- beczki
		mo(20, function(o) for _, q in { { -1.1, .2, PAL.kosz, 2.6 }, { 1.3, -.3, PAL.rdza, 2.4 } } do wal(o, q[1], q[2], 0, 2, q[4], q[3]) for _, z in { .5, 1.7 } do wal(o, q[1], q[2], z, 2.15, .2, PAL.latarnia) end end wal(o, -1.1, .2, 2.6, 1.5, .1, PAL.szlamj) end),
		-- szczurze gniazdo z ogonem
		mo(0, function(o) wal(o, 0, 0, 0, 4, .9, PAL.szczurc) wal(o, 0, .2, .9, 3, .8, PAL.szczur) for i = 0, 6 do local a = i * .9 o:at(cos(a) * 1.5, sin(a) * 1.2, .7, math.deg(a), 1, 30):box(0, 0, 0, .2, .2, 1.3, i % 2 == 0 and PAL.pien or PAL.karton) end o:box(0, -1, .9, 1.3, .4, .9, PAL.tusz) for q = -1, 1, 2 do o:box(q * .3, -1.24, 1.3, .25, .1, .25, PAL.slepia) end end),
		-- skrzynie
		mo(30, function(o) o:box(0, 0, 0, 2.4, 2.4, 2.2, PAL.skrzynia) o:box(0, 0, 2.2, 2.6, 2.6, .3, PAL.wieko) o:box(0, -1.24, .9, 2.5, .1, .4, PAL.wieko) o:box(2.2, -.4, 0, 1.6, 1.6, 1.4, PAL.karton) end),
		-- świecące grzyby i ości
		mo(0, function(o) for _, q in { { -1, 0, 1.3, 1.3 }, { .2, .5, 2, 1.6 }, { 1, -.5, .9, 1 } } do o:box(q[1], q[2], 0, .35, .35, q[3], PAL.krem) wal(o, q[1], q[2], q[3], q[4], .5, PAL.oslona) wal(o, q[1], q[2], q[3] + .5, q[4] * .6, .3, PAL.oslonaj) end end),
		mo(25, function(o) o:box(0, 0, 0, 3.4, .25, .3, PAL.papier) for i = -2, 2 do o:box(i * .55, 0, 0, .2, 1.5 - abs(i) * .2, .3, PAL.papier) end o:box(-2, 0, 0, .8, .9, .6, PAL.papier) o:box(1.9, 0, 0, .3, 1.3, .3, PAL.papier) end),
	},
	tyl = function(w, h, chod)
		local k = { mie(PAL.mrokc, PAL.tusz, .5), c(PAL.mrokc), mie(KMC, PAL.mrokc, .7), mie(KMC, PAL.mrokc, .45) }
		przejscie(w, 0, chod, k)
		local ce, cj = mie(KMC, PAL.mrokc, .78), mie(KM, PAL.mrokc, .62)
		for y = 4, chod, 12 do for x = (y // 12 % 2) * 16 - 16, w, 32 do local z = (x * 7 + y * 13) % 11 if z < 4 then O.pkt(x + 1, y, 29, 10, z == 0 and cj or ce) end end end
		-- rury pod sufitem
		for i, q in { { .045, 15, KMC }, { .1, 9, PAL.rdzac } } do
			local y = floor(h * q[1]) local g = q[2]
			O.pkt(0, y - 2, w, g + 4, INK) O.pkt(0, y, w, g, mie(q[3], PAL.mrok, .35)) O.pkt(0, y + 2, w, 2, mie(q[3], PAL.papier, .25)) O.pkt(0, y + g - 3, w, 3, mie(q[3], PAL.mrokc, .6))
			for x = 60 + i * 50, w, 210 do O.pkt(x - 2, y - 5, 16, g + 10, INK) O.pkt(x, y - 3, 12, g + 6, mie(q[3], PAL.mrok, .15)) end
		end
	end,
	-- łuki: w jednych ciemność i ślepia, z innych leci ściek
	daleko = function(SZ, hh)
		local mur, mc, mj, cm = mie(KM, PAL.mrok, .42), mie(KMC, PAL.mrok, .5), mie(KMJ, PAL.mrok, .25), mie(PAL.mrokc, PAL.tusz, .55)
		local sz, sj = mie(PAL.szlam, PAL.mrok, .25), mie(PAL.szlamj, PAL.mrok, .1)
		local ys = 34
		O.pkt(0, ys, SZ, hh - ys, mur)
		for y = ys + 8, hh, 10 do for x = (y // 10 % 2) * 12, SZ, 24 do if (x * 5 + y * 3) % 7 < 3 then O.pkt(x, y, 20, 8, mc) end end end
		O.pkt(0, ys - 2, SZ, 12, INK) O.pkt(0, ys, SZ, 8, mj)
		for i = 0, 5 do
			local x, r = i * 256 + 128, 78
			local yy = ys + 32 + r
			for q = -r - 12, 0 do local s = floor(sqrt((r + 12) ^ 2 - q * q)) O.pkt(x - s, yy + q, 2 * s, 1, (q // 11) % 2 == 0 and mj or mc) end
			O.pkt(x - r - 12, yy, 2 * r + 24, hh - yy, mj)
			for q = 0, hh - yy, 22 do O.pkt(x - r - 12, yy + q, 2 * r + 24, 2, mc) end
			for q = -r - 2, 0 do local s = floor(sqrt((r + 2) ^ 2 - q * q)) O.pkt(x - s, yy + q, 2 * s, 1, INK) end
			O.pkt(x - r - 2, yy, 2 * r + 4, hh - yy, INK)
			for q = -r, 0 do local s = floor(sqrt(r * r - q * q)) O.pkt(x - s, yy + q, 2 * s, 1, cm) end
			O.pkt(x - r, yy, 2 * r, hh - yy, cm)
			if i % 3 == 0 then
				-- wodospad ze ścieku
				O.pkt(x - 32, yy - 26, 64, hh - yy + 26, sz) for q = -28, 24, 9 do O.pkt(x + q, yy - 26 + q % 5 * 4, 3, hh - yy + 20, sj) end O.pkt(x - 36, yy - 30, 72, 7, INK) O.pkt(x - 34, yy - 28, 68, 3, mj)
			elseif i % 3 == 1 then
				-- krata, a za nią ślepia
				for _, q in { { -30, 20 }, { 14, 42 }, { -8, 60 } } do for b = 0, 1 do O.pkt(x + q[1] + b * 9, yy + q[2], 5, 5, c(PAL.slepia)) O.pkt(x + q[1] + b * 9 + 2, yy + q[2], 1, 5, INK) end end
				for q = -66, 66, 22 do local g = floor(sqrt(max(0, r * r - q * q))) O.pkt(x + q - 3, yy - g, 6, hh - yy + g, INK) O.pkt(x + q - 1, yy - g, 2, hh - yy + g, mc) end
			else
				-- daleki koniec tunelu świeci
				for a = 3, 0, -1 do kolko(x, yy + 8, 14 + a * 9, mie(PAL.swiatlo, PAL.mrokc, .3 + a * .2)) end
			end
			-- lampa na murze między łukami
			local lx = i * 256
			O.pkt(lx + 2, yy - 20, 14, 20, INK) O.pkt(lx + 4, yy - 16, 10, 12, c(PAL.swiatlo)) O.pkt(lx + 4, yy - 16, 10, 4, c(PAL.blyskj))
			for q = 2, 26, 2 do for a = -q, q, 4 do O.pkt(lx + 9 + a, yy + q * 2, 1, 1, c(PAL.swiatlo)) end end
		end
	end,
	grunt = function(w, h, chod, od, dj, d, t)
		local f = mie(PAL.mrokc, PAL.tusz, .2)
		O.pkt(0, chod + 4, w, od - chod - 4, mie(PAL.kanalc, PAL.mrok, .45)) O.pkt(0, chod + 4, w, 3, INK)
		O.pkt(0, od, w, dj - od, mie(PAL.kanal, PAL.mrok, .18)) O.pkt(0, od - 2, w, 2, INK) O.pkt(0, od, w, 5, mie(PAL.kanalj, PAL.papier, .1))
		for x = -(floor(d) % 92), w, 92 do O.pkt(x, od + 5, 2, dj - od - 5, mie(PAL.kmurc, PAL.mrok, .3)) O.pkt(x + 46, chod + 7, 2, od - chod - 9, mie(PAL.kmurc, PAL.mrokc, .5)) end
		local m = od + (dj - od) // 2
		O.pkt(0, m, w, 2, mie(PAL.kmurc, PAL.mrok, .3))
		-- kałuże na płytach
		for i = 0, 5 do local x = (i * 331 - floor(d)) % (w + 160) - 80 local y = od + 14 + i * 37 % max(1, dj - od - 30) for q = 0, 7 do local s = floor(34 * sqrt(1 - ((q - 3.5) / 4) ^ 2)) O.pkt(x - s, y + q, 2 * s, 1, mie(PAL.szlam, PAL.kanal, .45)) end O.pkt(x - 14, y + 2, 16, 1, c(PAL.szlamj)) end
		-- krawężnik i płynący ściek
		O.pkt(0, dj, w, 2, INK) O.pkt(0, dj + 2, w, 8, mie(PAL.kmurj, PAL.mrok, .1)) O.pkt(0, dj + 10, w, 2, INK) O.pkt(0, dj + 12, w, h - dj - 12, mie(PAL.szlam, PAL.mrok, .38)) O.pkt(0, dj + 12, w, 6, f)
		for i = 0, 44 do
			local x = (i * 137 - floor(d * 1.25) - floor(t * 40)) % (w + 120) - 90
			local y = dj + 22 + i * 29 % max(1, h - dj - 24)
			O.pkt(x, y, 26 + i % 4 * 15, 2, i % 3 == 0 and c(PAL.szlamj) or c(PAL.szlam))
		end
	end,
}

-- ---------- złomowisko: góry złomu i dźwig pod zachodzącym słońcem ----------
local function opona(o, x, y, z, w) wal(o, x, y, z, w, .8, PAL.latarnia) wal(o, x, y, z + .8, w * .5, .03, PAL.tusz) end
local function kostka(o, x, y, z, a, b) o:box(x, y, z, 3, 2.6, 1.7, a) o:box(x - .5, y, z + .5, 2.2, 2.7, .3, b) o:box(x + .6, y - .1, z + 1.1, 1.4, 2.6, .25, PAL.stal) end
M.zlom = {
	drz = 4, nis = 2, niebo = { PAL.olej, PAL.rdzac, PAL.rdzaj, PAL.blyskj }, sl = PAL.blyskj, dal = mie(PAL.rdzac, PAL.rdzaj, .3), sr = hex(PAL.rdzac, PAL.olej, .25), tr = PAL.pylc, trc = PAL.rdzac, sc = PAL.pyl, scc = PAL.pylj, py = { PAL.pylj, PAL.blyskj },
	rz = {
		-- sprasowane auta jedno na drugim
		mo(45, function(o) kostka(o, 0, 0, 0, PAL.niebc, PAL.nieb) kostka(o, .2, .1, 1.7, PAL.czerc, PAL.czer) kostka(o, -.2, 0, 3.4, PAL.guzik, PAL.pasek) kostka(o, .1, 0, 5.1, PAL.lakier, PAL.zlotoc) end),
		-- wieża z opon
		mo(0, function(o) for i = 0, 6 do opona(o, sin(i * 2) * .2, cos(i * 3) * .2, i * .82, 2.9) end opona(o, 2.5, -.6, 0, 2.6) opona(o, 2.6, -.5, .82, 2.6) end),
		-- góra gratów z lodówką i rurą
		mo(45, function(o) wal(o, 0, 0, 0, 6.4, 1.2, PAL.rdzac) wal(o, .2, .1, 1.2, 4.8, 1.2, PAL.rdza) wal(o, 0, .2, 2.4, 3, 1, PAL.rdzac) o:at(-.6, 0, 2.8, 20, 1, 0, 14):box(0, 0, 0, 1.7, 1.5, 3, PAL.papier) o:at(-.6, 0, 2.8, 20, 1, 0, 14):box(.5, -.8, 1.2, .2, .1, .8, PAL.stal) o:at(1.5, -.4, 1.8, 0, 1, 0, -38):box(0, 0, 0, .7, .7, 3, PAL.stal) o:box(-2, -1.6, .9, 1, .8, 1, PAL.lakier) o:box(1.2, -2, .9, 1.3, .6, .8, PAL.niebc) end),
		-- słup z reflektorem i kablem
		mo(45, function(o) o:box(0, 0, 0, 1.4, 1.4, .5, PAL.stal) o:box(0, 0, .5, .5, .5, 7, PAL.latarnia) o:box(0, -.5, 7.2, 2.4, 1, 1.1, PAL.latarnia) o:box(0, -1.02, 7.35, 2, .1, .8, PAL.blyskj) for i = 0, 2 do o:box(0, 0, 1.8 + i * 1.7, .9, .9, .25, PAL.lakier) end end),
		-- wrak auta bez kół
		mo(115, function(o) o:box(0, 0, .2, 3.5, 7.4, 1.1, PAL.rdzaj) o:box(0, .5, 1.3, 3, 4, 1.1, PAL.szyba) o:box(0, .5, 2.4, 3.1, 3.8, .25, PAL.rdza) for _, y in { -1.2, .6, 2.4 } do o:box(0, y, 1.3, 3.1, .25, 1.1, PAL.rdza) end for q = -1, 1, 2 do o:box(q * 1.1, -3.74, .6, .6, .1, .4, PAL.krem) end opona(o, 2.7, -1.8, 0, 1.8) end),
		-- beczki i znak
		mo(20, function(o) for _, q in { { -1.2, 0, PAL.czerc }, { 1, .4, PAL.lakier } } do wal(o, q[1], q[2], 0, 2, 2.5, q[3]) for _, z in { .5, 1.7 } do wal(o, q[1], q[2], z, 2.1, .2, PAL.latarnia) end end opona(o, .2, -1.8, 0, 2) end),
		mo(10, function(o) opona(o, 0, 0, 0, 2.6) o:box(1.8, -.3, 0, .9, .7, .6, PAL.stal) end),
		mo(40, function(o) wal(o, 0, 0, 0, 3, .6, PAL.rdzac) o:at(-.4, 0, .4, 0, 1, 0, 30):box(0, 0, 0, .3, .3, 1.9, PAL.stal) o:box(.6, -.3, .6, 1.1, .8, .6, PAL.lakier) o:box(-.9, -.5, .5, .7, .7, .5, PAL.stalj) end),
	},
	daleko = function(SZ, hh)
		local k, kc = mie(PAL.rdzac, PAL.rdzaj, .3), mie(PAL.rdzac, PAL.rdzaj, .1)
		-- poszarpane góry złomu
		for _, q in { { 150, 118, 210 }, { 470, 84, 170 }, { 760, 132, 240 }, { 1080, 96, 190 }, { 1360, 124, 220 } } do
			for x = -q[3], q[3], 6 do
				local v = floor(q[2] * (1 - abs(x) / q[3]) ^ .8 + (x * 7 % 5) * 2.4)
				local X = (q[1] + x) % SZ
				O.pkt(X, hh - 44 - v, 6, v, k) if x % 4 == 0 then O.pkt(X, hh - 44 - v, 4, 4, kc) end
			end
		end
		O.pkt(0, hh - 46, SZ, 46, k)
		-- dwa dźwigi z magnesem
		for _, q in { { 330, 1 }, { 1210, -1 } } do
			local x, s = q[1], q[2]
			O.pkt(x - 6, 40, 12, hh - 80, k) for y = 50, hh - 60, 18 do O.pkt(x - 9, y, 18, 3, k) end
			O.pkt(s > 0 and x - 50 or x - 160, 36, 210, 8, k) O.pkt(s > 0 and x - 60 or x + 30, 32, 30, 26, k)
			for i = 0, 15 do O.pkt(x + s * i * 9, 20 + i, 9, 3, k) end O.pkt(x - 4, 16, 8, 26, k)
			local m = x + s * 130 O.pkt(m - 1, 44, 2, 46, k) O.pkt(m - 16, 90, 32, 9, k) O.pkt(m - 11, 84, 22, 7, k) O.pkt(m - 9, 99, 14, 10, k) O.pkt(m + 1, 99, 9, 16, k)
		end
	end,
}
local Z = M.zlom
Z.grunt = function(w, h, chod, od, dj, d)
	local sl, ol = c(PAL.pylc), mie(PAL.pylc, PAL.olej, .55)
	O.pkt(0, chod + 4, w, h - chod - 4, sl) O.pkt(0, chod + 4, w, 3, mie(PAL.pylc, PAL.rdzac, .5))
	O.pkt(0, od, w, dj - od, c(PAL.pyl)) O.pkt(0, od - 2, w, 2, INK) O.pkt(0, od, w, 5, c(PAL.pylj)) O.pkt(0, dj, w, 2, INK)
	-- ślady kół ciągną się całą drogą
	for _, e in { .36, .82 } do local y = od + floor((dj - od) * e) for x = -(floor(d) % 16) - 16, w, 16 do O.pkt(x, y, 9, 3, sl) O.pkt(x + 5, y + 5, 9, 3, sl) end end
	for i = 0, 46 do
		local x = (i * 97 - floor(d)) % (w + 40) - 20
		local y = i % 2 == 0 and chod + 12 + i * 31 % max(1, od - chod - 18) or dj + 10 + i * 37 % max(1, h - dj - 12)
		if i % 9 == 0 then for q = 0, 8 do local s = floor(26 * sqrt(1 - ((q - 4) / 4.6) ^ 2)) O.pkt(x - s, y + q, 2 * s, 1, ol) end O.pkt(x - 8, y + 2, 9, 1, c(PAL.fiolet)) -- plama oleju
		elseif i % 4 == 1 then O.pkt(x - 1, y - 1, 9, 7, INK) O.pkt(x, y, 7, 5, c(i % 8 == 1 and PAL.stal or PAL.rdzaj)) O.pkt(x + 2, y + 2, 3, 2, INK) -- nakrętka
		else O.pkt(x, y, 7 + i % 3 * 3, 2, c(PAL.pyl)) end
		O.pkt((i * 61 - floor(d)) % (w + 24) - 12, od + 12 + i * 53 % max(1, dj - od - 18), 6, 2, c(PAL.pylj))
	end
end

-- ---------- muzeum nocą: wielka sala, okna z księżycem, obrazy i szkielety ----------
local MU, MUC, MUJ = hex(PAL.fioletc, PAL.mrok, .35), hex(PAL.fioletc, PAL.mrok, .62), PAL.fiolet
local function cokol(o, h, k) o:box(0, 0, 0, 2.6, 2.6, .4, PAL.mur) o:box(0, 0, .4, 2.1, 2.1, h - .8, k or PAL.posadzka) o:box(0, 0, h - .4, 2.6, 2.6, .4, PAL.mur) o:box(0, -1.08, h * .45, 1.1, .08, .5, PAL.zloto) end
M.muzeum = {
	drz = 4, nis = 2, dal = mie(PAL.fioletc, PAL.mrok, .6), sr = hex(PAL.fioletc, PAL.mrok, .5), tr = PAL.posadzkac, trc = PAL.murc, sc = PAL.czer, scc = PAL.czerj, py = { PAL.papier, PAL.tlomag },
	rz = {
		-- kolumna
		mo(45, function(o) o:box(0, 0, 0, 2.8, 2.8, .6, PAL.mur) wal(o, 0, 0, .6, 2.1, 7.2, PAL.posadzka) for q = -1, 1 do o:box(q * .6, -1.06, .8, .16, .08, 6.6, PAL.murc) end wal(o, 0, 0, 7.8, 2.6, .5, PAL.zloto) o:box(0, 0, 8.3, 3, 3, .6, PAL.mur) end),
		-- szkielet dinozaura na podstawie
		mo(115, function(o)
			local K, D = PAL.krem, PAL.kartonj
			o:box(0, 0, 0, 3.4, 8.6, .6, PAL.skrzynia) o:box(0, 0, .6, 3, 8.2, .15, PAL.wieko)
			for q = -1, 1, 2 do o:box(q * .8, 1, .7, .5, .6, 2.4, K) o:box(q * .8, .7, .7, .7, 1.3, .3, D) o:box(q * .55, -1.3, 3, .3, .9, .3, K) end
			for i = 0, 6 do o:box(0, -1.6 + i * .75, 3.5 - max(0, i - 4) * .35, .6, .55, .6, i % 2 == 0 and K or D) end
			for i = 0, 3 do for q = -1, 1, 2 do o:box(q * .75, -1.4 + i * .7, 2.3, .25, .25, 1.3, K) end end
			o:box(0, -2.2, 4, .6, 1, 1, K) o:box(0, -3.1, 4.7, 1.5, 2, .9, K) o:box(0, -3.4, 4.2, 1.2, 1.4, .4, D) for q = -1, 1, 2 do o:box(q * .78, -2.8, 5, .1, .5, .4, PAL.tusz) end for i = 0, 2 do o:box(0, -4.12, 4.45, 1.1 - i * .3, .1, .25, PAL.papier) end
		end),
		-- popiersie kota
		mo(45, function(o) cokol(o, 3.4) o:box(0, 0, 3.4, 1.6, 1.3, .9, PAL.stal) o:box(0, 0, 4.3, 2.2, 1.9, 1.8, PAL.stalj) for q = -1, 1, 2 do o:box(q * .75, 0, 6.1, .6, .6, .6, PAL.stalj) o:box(q * .5, -.98, 5.1, .35, .06, .5, PAL.tusz) end o:box(0, -.98, 4.7, .3, .06, .2, PAL.szary) end),
		-- sarkofag na sztorc
		mo(45, function(o) o:box(0, 0, 0, 3.4, 2.2, .5, PAL.mur) o:box(0, 0, .5, 2.6, 1.5, 5, PAL.zlotoc) o:box(0, 0, 5.5, 1.9, 1.4, .8, PAL.zlotoc) o:box(0, -.78, 4, 1.5, .1, 1.5, PAL.zloto) for q = -1, 1, 2 do o:box(q * .35, -.85, 4.8, .3, .06, .3, PAL.tusz) o:box(q * .95, -.78, 3.9, .4, .1, 1.9, PAL.niebc) end for i = 0, 3 do o:box(0, -.78, .9 + i * .75, 2.2 - (3 - i) * .2, .1, .35, i % 2 == 0 and PAL.niebc or PAL.czer) end end),
		-- zbroja rycerza
		mo(45, function(o) o:box(0, 0, 0, 2.6, 2.2, .5, PAL.skrzynia) for q = -1, 1, 2 do o:box(q * .5, 0, .5, .7, .8, 1.9, PAL.stal) o:box(q * 1.25, 0, 2.5, .6, .7, 1.8, PAL.stal) end o:box(0, 0, 2.3, 1.8, 1.1, 2.1, PAL.stalj) o:box(0, 0, 4.4, 1.4, 1.3, 1.5, PAL.stal) o:box(0, -.68, 5, 1, .06, .25, PAL.tusz) o:box(0, 0, 5.9, .3, .9, .8, PAL.czer) o:box(1.7, -.5, .5, .2, .2, 6, PAL.skora) o:box(1.7, -.5, 6.2, .5, .2, .9, PAL.stalj) end),
		-- gablota z koroną
		mo(45, function(o) cokol(o, 2.4, PAL.skrzynia) o:box(0, 0, 2.4, 1.9, 1.9, 2, PAL.oslonaj) wal(o, 0, -.98, 2.6, .9, .3, PAL.zloto) o:box(0, -1, 2.7, 1.2, .1, .6, PAL.zloto) for q = -1, 1 do o:box(q * .45, -1, 3.3, .25, .1, .4, PAL.zloto) end o:box(0, 0, 4.4, 2.1, 2.1, .25, PAL.mur) end),
		-- słupki ze sznurem i waza
		mo(0, function(o) for q = -1, 1, 2 do wal(o, q * 2, 0, 0, 1, .2, PAL.zlotoc) o:box(q * 2, 0, .2, .25, .25, 1.9, PAL.zloto) o:box(q * 2, 0, 2.1, .5, .5, .4, PAL.zloto) end for i = -3, 3 do o:box(i * .56, 0, 1.35 + i * i * .06, .58, .22, .25, PAL.czer) end end),
		mo(0, function(o) wal(o, 0, 0, 0, 1.3, .4, PAL.niebc) wal(o, 0, 0, .4, 2.2, 1.3, PAL.papier) wal(o, 0, 0, .9, 2.26, .35, PAL.nieb) wal(o, 0, 0, 1.7, 1.2, .5, PAL.papier) wal(o, 0, 0, 2.2, 1.6, .2, PAL.niebc) end),
	},
	tyl = function(w, h, chod)
		przejscie(w, 0, chod, { mie(PAL.mrokc, PAL.tusz, .35), c(PAL.mrokc), c(PAL.mrok), c(MUC) })
		-- sufit w kasetonach
		local a, b = mie(PAL.fioletc, PAL.mrokc, .72), mie(PAL.zlotoc, PAL.mrokc, .6)
		for r = 0, 2 do local y = floor(h * (.02 + r * .045)) for x = (r % 2) * 48 - 48, w, 96 do O.pkt(x + 4, y, 88, floor(h * .034), a) O.pkt(x + 4, y, 88, 2, b) end end
	end,
	-- ściana: na przemian wysokie okno z księżycem i obraz w złotej ramie
	daleko = function(SZ, hh)
		local mu, mc, mj = c(MU), c(MUC), mie(PAL.fiolet, PAL.mrok, .3)
		local zl, zc = mie(PAL.zloto, PAL.mrok, .2), mie(PAL.zlotoc, PAL.mrok, .35)
		local n1, n2, n3 = c(PAL.niebc), mie(PAL.niebc, PAL.nieb, .6), c(PAL.niebj)
		local y0 = 14
		O.pkt(0, y0, SZ, hh - y0, mu)
		for x = 0, SZ, 32 do O.pkt(x, y0, 16, hh - y0, mie(PAL.fioletc, PAL.mrok, .42)) end
		O.pkt(0, y0 - 4, SZ, 16, INK) O.pkt(0, y0 - 2, SZ, 5, zl) O.pkt(0, y0 + 3, SZ, 7, zc)
		O.pkt(0, hh - 66, SZ, 66, mc) O.pkt(0, hh - 68, SZ, 2, INK) O.pkt(0, hh - 66, SZ, 4, zc)
		for i = 0, 7 do
			local x = i * 192 + 96
			if i % 2 == 0 then
				-- okno
				local r, yy = 42, y0 + 74
				for q = -r - 7, 0 do local s = floor(sqrt((r + 7) ^ 2 - q * q)) O.pkt(x - s, yy + q, 2 * s, 1, INK) end O.pkt(x - r - 7, yy, 2 * r + 14, 104, INK)
				for q = -r - 5, 0 do local s = floor(sqrt((r + 5) ^ 2 - q * q)) O.pkt(x - s, yy + q, 2 * s, 1, mj) end O.pkt(x - r - 5, yy, 2 * r + 10, 102, mj)
				for q = -r, 98 do local s = q < 0 and floor(sqrt(r * r - q * q)) or r O.pkt(x - s, yy + q, 2 * s, 1, q < -6 and n1 or q < 50 and ((q % 4 < 2 or q > 20) and n2 or n1) or n2) end
				kolko(x + (i % 4 == 0 and 12 or -14), yy + 2, 15, c(PAL.blyskj))
				for q = 0, 5 do O.pkt(x - 34 + q * 37 % 66, yy - 18 + q * 29 % 70, 2, 2, n3) end
				-- dachy za szybą
				for q = 0, 5 do local v = 18 + q * 13 % 26 O.pkt(x - r + q * 14, yy + 98 - v, 14, v, mie(PAL.mrok, PAL.niebc, .25)) end
				O.pkt(x - 2, yy - r, 4, r + 98, INK) O.pkt(x - r, yy + 18, 2 * r, 3, INK) O.pkt(x - r, yy + 60, 2 * r, 3, INK)
				O.pkt(x - r - 12, yy + 102, 2 * r + 24, 9, INK) O.pkt(x - r - 10, yy + 104, 2 * r + 20, 5, mj)
			else
				local w, h = i % 4 == 1 and 118 or 84, i % 4 == 1 and 84 or 108
				local X, Y = x - w // 2, y0 + 44
				O.pkt(X - 9, Y - 9, w + 18, h + 18, INK) O.pkt(X - 7, Y - 7, w + 14, h + 14, zl) O.pkt(X - 3, Y - 3, w + 6, h + 6, zc) O.pkt(X, Y, w, h, INK)
				O.pkt(X + 2, Y + 2, w - 4, h - 4, i % 4 == 1 and c(PAL.tynkc) or c(PAL.kosz))
				if i % 4 == 1 then
					-- pejzaż z górą i słońcem
					kolko(X + w - 34, Y + 26, 11, c(PAL.krem)) for q = 0, 46 do O.pkt(X + 40 - q, Y + 30 + q, 2 * q, 1, c(PAL.koszc)) if q < 12 then O.pkt(X + 40 - q, Y + 30 + q, 2 * q, 1, c(PAL.papier)) end end O.pkt(X + 2, Y + h - 24, w - 4, 22, c(PAL.kosz))
				else
					-- portret dostojnego kota
					local s = i == 3 and PAL.popiel or PAL.bialy
					O.pkt(x - 24, Y + h - 38, 48, 36, c(PAL.czerc)) O.pkt(x - 10, Y + h - 38, 20, 12, c(PAL.papier)) O.pkt(x - 21, Y + 26, 42, 38, INK) O.pkt(x - 19, Y + 28, 38, 34, c(s)) for q = -1, 1, 2 do O.pkt(x + q * 14 - 6, Y + 17, 12, 12, INK) O.pkt(x + q * 14 - 4, Y + 19, 8, 11, c(s)) O.pkt(x + q * 9 - 3, Y + 40, 6, 8, INK) end O.pkt(x - 3, Y + 50, 6, 3, c(PAL.roz)) O.pkt(x + 3, Y + 36, 13, 2, zl) O.pkt(x + 3, Y + 50, 13, 2, zl) O.pkt(x + 3, Y + 36, 2, 16, zl) O.pkt(x + 14, Y + 36, 2, 16, zl)
				end
				O.pkt(x - 16, Y + h + 14, 32, 9, INK) O.pkt(x - 14, Y + h + 16, 28, 5, zl)
			end
		end
	end,
	grunt = function(w, h, chod, od, dj, d)
		local a, b = mie(PAL.posadzka, PAL.mrok, .42), mie(PAL.posadzkac, PAL.mrok, .56)
		-- szachownica: rzędy ku dołowi coraz wyższe
		local y, r, x0 = chod + 4, 0, floor(d)
		local wy = { 12, 15, 19, 24, 30, 36, 42, 48 }
		while y < h do
			local v = wy[min(#wy, r + 1)]
			O.pkt(0, y, w, v, a)
			for x = -((x0 + r % 2 * 64) % 128), w, 128 do O.pkt(x, y, 64, v, b) end
			y += v r += 1
		end
		O.pkt(0, chod + 4, w, 3, INK)
		-- czerwony dywan ze złotym brzegiem
		O.pkt(0, od - 2, w, dj - od + 4, INK) O.pkt(0, od, w, dj - od, mie(PAL.czer, PAL.mrok, .25)) O.pkt(0, od, w, 4, mie(PAL.czerj, PAL.mrok, .2))
		for _, q in { od + 8, dj - 13 } do O.pkt(0, q, w, 4, c(PAL.zlotoc)) end
		local m = (od + dj) // 2
		for x = -(x0 % 120), w, 120 do for q = 0, 12 do O.pkt(x - q + 60, m - 12 + q, 2 * q, 1, mie(PAL.czerc, PAL.mrok, .2)) O.pkt(x - 12 + q + 60, m + q, 24 - 2 * q, 1, mie(PAL.czerc, PAL.mrok, .2)) end end
		-- smugi księżyca z okien
		for x = -((floor(d * .8)) % 420) - 200, w, 420 do for q = 0, h - chod - 6, 2 do O.pkt(x + 120 - q // 2, chod + 6 + q, 76, 1, mie(PAL.niebj, PAL.mrok, .35)) end end
	end,
}
return M
