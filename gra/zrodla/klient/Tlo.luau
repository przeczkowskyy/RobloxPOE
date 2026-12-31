--!native
--!optimize 2
-- Tła: przygaszone otoczenie krain zamiast pustki wokół pomieszczeń, nocne miasto, przez które jedzie taksówka, i leśna ścieżka, którą kotek biegnie z obozu do krainy.
-- Otoczenie wpisuje się w planszę raz, przy jej wczytaniu, więc w czasie gry nic nie kosztuje. Pomieszczenia zapalają się na nim tak jak dawniej.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Ms, Sf, Sl = require(script.Parent.Miasto), require(script.Parent.Strefy), require(script.Parent.Skladak)
local floor, max, min, abs, sin, cos, pi = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi
local ru32, wu32, ru8, copy = buffer.readu32, buffer.writeu32, buffer.readu8, buffer.copy
local T = {}
local c = O.c
local INK, PAP = R.INK, R.PAP
local MROK = R.hx(PAL.mrok)
local cMROK, cMROKC = c(PAL.mrok), c(PAL.mrokc)
local function mie(a, b, t) return R.u32(R.mix(R.hx(a), R.hx(b), t)) end

-- ---------- rzeczy stojące w ciemności ----------
local function wal(o, x, y, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z, q[1] * r, q[2] * r, h, k) end end
-- rura leżąca wzdłuż y: ośmiokąt z klocków
local function rura(o, x, z, r, dl, k, kk)
	for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, 0, z + r * (1 - q[2]) / 2, q[1] * r, dl, q[2] * r, k) end
	for _, y in { -dl * .32, dl * .32 } do for _, q in { { 1.2, .6 }, { .6, 1.2 }, { .95, .95 } } do o:box(x, y, z + r * (1 - q[2]) / 2, q[1] * r, .5, q[2] * r, kk) end end
end
local function auto(nr, w) return function() return Ms.auto(nr, w, 0) end end
local function mo(rot, f, prog) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = prog or .4 }) end end
local function skrzynki(o)
	for _, q in { { 0, 0, 0, 2 }, { 1.9, .5, 0, 1.6 }, { .4, .2, 2, 1.5 } } do
		o:box(q[1], q[2], q[3], q[4], q[4], q[4], PAL.skrzynia) for _, z in { 0, q[4] - .3 } do o:box(q[1], q[2], q[3] + z, q[4] + .14, q[4] + .14, .32, PAL.wieko) end
	end
end
local function kratownica(o) o:box(0, 0, 0, 4, 4, .3, PAL.kmur) for i = -1, 1 do o:box(i * 1.1, 0, .3, .5, 3, .06, PAL.tusz) end end
local function filar(o, k, kk, h) o:box(0, 0, 0, 2.6, 2.6, .6, k) wal(o, 0, 0, .6, 1.9, h, kk) o:box(0, 0, .6 + h, 2.6, 2.6, .6, k) end
local function kostkaZlomu(o, x, y, z, i)
	local k = ({ PAL.rdza, PAL.nieb, PAL.lakier, PAL.szaryj, PAL.kosz, PAL.czerc })[i % 6 + 1]
	o:box(x, y, z, 1.9, 1.9, 1.5, k) o:box(x + .3, y, z + .5, 1.5, 1.96, .3, PAL.latarnia) o:box(x, y - .3, z + 1, 1.96, .9, .25, PAL.stal)
end
local function opony(o, ile) for i = 0, ile - 1 do wal(o, (i * ile % 3 - 1) * .12, (i % 3 - 1) * .12, i * .62, 2.1, .58, PAL.latarnia) end wal(o, 0, 0, ile * .62, .9, .04, PAL.tusz) end
local RZE = {
	kanal = {
		mo(0, function(o) rura(o, 0, .3, 2.4, 9, PAL.kanal, PAL.kmur) end), mo(90, function(o) rura(o, 0, .3, 2.4, 9, PAL.kanal, PAL.kmur) end),
		mo(0, function(o) rura(o, -1, .1, 1.2, 8, PAL.guzik, PAL.latarnia) rura(o, .9, .1, 1.2, 8, PAL.kanal, PAL.latarnia) end),
		mo(90, function(o) rura(o, 0, .2, 1.7, 7, PAL.guzik, PAL.latarnia) wal(o, 0, 0, 1.8, 1, 1, PAL.latarnia) o:box(0, 0, 2.8, 2, .3, .3, PAL.czer) o:box(0, 0, 2.8, .3, 2, .3, PAL.czer) end),
		mo(0, function(o) filar(o, PAL.kmurj, PAL.kmur, 5) end), mo(0, kratownica), mo(0, skrzynki),
		mo(0, function(o) for _, q in { { 0, 0 }, { 1.7, .4 }, { .7, -1.5 } } do wal(o, q[1], q[2], 0, 1.6, 2, PAL.kosz) wal(o, q[1], q[2], .5, 1.7, .25, PAL.latarnia) end end),
	},
	zlom = {
		auto(1, true), auto(2, false), auto(6, true), auto(4, false),
		mo(0, function(o) for i, q in { { -2, 0, 0 }, { 0, 0, 0 }, { 2, 0, 0 }, { -1, 2, 0 }, { 1, 2, 0 }, { -1, .4, 1.5 }, { 1, .6, 1.5 }, { 0, .8, 3 } } do kostkaZlomu(o, q[1], q[2], q[3], i * 5) end end),
		mo(0, function(o) for i, q in { { 0, -1, 0 }, { 0, 1, 0 }, { 2, 0, 0 }, { .3, 0, 1.5 } } do kostkaZlomu(o, q[1], q[2], q[3], i * 7 + 2) end end),
		mo(0, function(o) opony(o, 6) end), mo(0, function(o) opony(o, 3) end),
		mo(0, function(o) for i = 0, 6 do local p = o:at(0, 0, i * .22, i * 53) p:box(0, 0, 0, 3.6 - i * .2, .7, .24, i % 2 == 0 and PAL.rdza or PAL.stal) end end),
	},
	muzeum = {
		mo(0, function(o) filar(o, PAL.mur, PAL.posadzka, 6) end), mo(0, function(o) filar(o, PAL.mur, PAL.posadzka, 2.2) end), mo(0, skrzynki),
		-- popiersie kota
		mo(0, function(o) o:box(0, 0, 0, 2, 2, .4, PAL.skala) o:box(0, 0, .4, 1.5, 1.5, 1.6, PAL.skalaj) o:box(0, 0, 2, 1.9, 1.9, .3, PAL.skala) o:box(0, 0, 2.3, 1, .8, .5, PAL.krem) o:box(0, 0, 2.8, 1.6, 1.4, 1.3, PAL.papier) for q = -1, 1, 2 do o:box(q * .55, 0, 4.1, .45, .4, .5, PAL.papier) end end),
		-- waza
		mo(0, function(o) o:box(0, 0, 0, 2, 2, 1, PAL.skala) for _, q in { { 1, 1, .3 }, { 1.3, 1.7, .5 }, { 1.8, 2, .6 }, { 2.3, 1.5, .4 }, { 2.7, .9, .4 }, { 3.1, 1.3, .2 } } do wal(o, 0, 0, q[1], q[2], q[3], q[1] == 1.8 and PAL.zloto or PAL.niebj) end end),
		-- gablota
		mo(0, function(o) o:box(0, 0, 0, 3, 2, 1.2, PAL.skrzynia) o:box(0, 0, 1.2, 2.8, 1.8, 1.8, PAL.szybaj) o:box(0, 0, 3, 3, 2, .25, PAL.wieko) end),
		-- żebra dinozaura
		mo(45, function(o) o:box(0, 0, 0, 5.6, 2.4, .3, PAL.skala) o:box(0, 0, 2.3, 5.2, .4, .4, PAL.krem) for i = -2, 2 do for q = -1, 1, 2 do o:box(i, q * .8, .9, .26, .26, 1.5, PAL.krem) o:box(i, q * .45, 2.2, .26, .9, .26, PAL.krem) end end o:box(-3.1, 0, 2.2, 1.5, 1, .9, PAL.krem) end),
	},
}
-- ---------- las: rzeczy, które stoją dookoła krain leśnych i obozu oraz wzdłuż ścieżki, którą biegnie kotek ----------
-- drzewo liściaste: h = wysokość pnia, d = szerokość korony; świerk: ile pięter
local function lisc(o, x, y, h, d, a, b, p) o:box(x, y, 0, .9, .9, h + .5, p) wal(o, x, y, h, d * .8, .9, b) wal(o, x, y, h + .9, d, 1.5, a) wal(o, x, y, h + 2.4, d * .72, 1.1, a) wal(o, x, y, h + 3.5, d * .4, .8, b) end
local function swierk(o, x, y, ile, d, a, b, p) o:box(x, y, 0, .8, .8, 1.4, p) for i = 0, ile - 1 do wal(o, x, y, 1 + i * 1.4, d * (1 - i / (ile + .6)), 1.35, i % 2 == 0 and b or a) end end
local function pien(o, d, h, k, kk) wal(o, 0, 0, 0, d, h, k) wal(o, 0, 0, h, d * .8, .1, kk) for i = 0, 3 do local a = i * pi / 2 + .5 o:box(cos(a) * d * .5, sin(a) * d * .5, 0, .8, .8, .7, k) end end
local function krzak(o, k, kk, d) wal(o, 0, 0, 0, d, .9, kk) wal(o, .1, .1, .8, d * .78, .7, k) wal(o, .2, .2, 1.4, d * .4, .4, k) end
local function grzyb(o, x, y, h, d, tr, k, kr) wal(o, x, y, 0, d * .34, h, tr) wal(o, x, y, h - .2, d, .8, k) wal(o, x, y, h + .6, d * .8, .8, k) wal(o, x, y, h + 1.4, d * .45, .5, k) for i = 0, 4 do local a = i * 1.26 + d o:box(x + cos(a) * d * .3, y + sin(a) * d * .3, h + 1.36, .6, .6, .14, kr) o:box(x + cos(a + .6) * d * .47, y + sin(a + .6) * d * .47, h - .1, .42, .42, .5, kr) end end
local function krysztal(o, x, y, h, k, kat) local w = o:at(x, y, 0, kat * 40, 1, kat) w:box(0, 0, 0, 1, 1, h, k) w:box(0, 0, h, .6, .6, .7, PAL.oslonaj) end
-- pierwsze DRZ[k] rzeczy to drzewa (stoją też w głębi), ostatnie NIS[k] są niskie (przemykają z przodu)
local DRZ, NIS = { las1 = 3, las2 = 3, las3 = 4, las4 = 3, las5 = 3, oboz = 4 }, { las1 = 2, las2 = 2, las3 = 2, las4 = 2, las5 = 2, oboz = 2 }
RZE.las1 = {
	mo(0, function(o) lisc(o, 0, 0, 2.6, 4.4, PAL.drzewo2, PAL.drzewo1, PAL.pien) for _, q in { { -1.4, -1.6, 3.8 }, { 1, -2.1, 4.4 }, { 2.1, -.4, 3.6 }, { -.2, -1.7, 5.2 }, { -2.2, .2, 4.4 } } do o:box(q[1], q[2], q[3], .55, .55, .55, PAL.czer) end end),
	mo(0, function(o) o:box(0, 0, 0, .7, .7, 2, PAL.pien) for i = 0, 5 do wal(o, 0, 0, 1.4 + i * 1.5, 2.5 - abs(i - 1.6) * .36, 1.45, i % 2 == 0 and PAL.drzewo1 or PAL.drzewo2) end end),
	mo(0, function(o) lisc(o, 0, 0, 3.4, 5, PAL.l1laka, PAL.l1lakac, PAL.pien) end),
	-- wiatrak
	mo(30, function(o)
		for i = 0, 4 do wal(o, 0, 0, i * 1.3, 4 - i * .42, 1.3, i % 2 == 0 and PAL.krem or PAL.papier) end wal(o, 0, 0, 6.5, 2.9, .6, PAL.czerc) wal(o, 0, 0, 7.1, 1.9, .7, PAL.czer) wal(o, 0, 0, 7.8, .8, .5, PAL.czer)
		o:box(0, -2, 0, 1, .3, 1.7, PAL.skora) o:box(0, -1.6, 3.4, .8, .3, .8, PAL.szyba)
		for i = 0, 3 do local w = o:at(0, -1.9, 6.2, 0, 1, 0, i * 90 + 24) w:box(0, 0, 0, .24, .24, 3.7, PAL.pien) w:box(.5, 0, 1, .9, .1, 2.6, PAL.papier) end
	end),
	-- snop i bela siana
	mo(20, function(o) rura(o, 0, 0, 2.7, 3, PAL.l1siano, PAL.l1zbozec) o:box(0, -1.54, .8, 1.2, .08, 1.2, PAL.l1zbozec) end),
	mo(0, function(o) for _, q in { { -1.2, 0 }, { 1, .5 }, { .2, -1.3 } } do o:box(q[1], q[2], 0, .9, .9, 1.5, PAL.l1zboze) o:box(q[1], q[2], 1, 1.1, 1.1, .3, PAL.czerc) o:box(q[1], q[2], 1.5, 1.5, 1.5, .9, PAL.l1siano) end end),
	-- słoneczniki
	mo(45, function(o) for i, q in { { -1.6, 0, 3.2 }, { 0, .5, 4.2 }, { 1.5, -.2, 2.8 } } do o:box(q[1], q[2], 0, .26, .26, q[3], PAL.drzewo5) o:box(q[1] + .5, q[2], q[3] * .4, 1, .4, .2, PAL.drzewo2) o:box(q[1] - .5, q[2], q[3] * .6, 1, .4, .2, PAL.drzewo2) o:box(q[1], q[2] - .2, q[3] - .3, 1.7, .3, 1.1, PAL.zloto) o:box(q[1], q[2] - .2, q[3] - .6, 1.1, .3, 1.7, PAL.zloto) o:box(q[1], q[2] - .4, q[3] - .15, .8, .2, .8, PAL.buryp) end end),
	-- ule
	mo(45, function(o) for q = -1, 1, 2 do for _, y in { -.6, .6 } do o:box(q * .8, y, 0, .25, .25, .8, PAL.pien) end end for i, q in { 1.9, 2.3, 2.1, 1.5 } do wal(o, 0, 0, .7 + (i - 1) * .7, q, .7, i % 2 == 0 and PAL.zloto or PAL.zlotoc) end o:box(0, -1.1, 1.1, .7, .2, .6, PAL.tusz) end),
	mo(45, function(o) for q = -2, 2, 2 do o:box(q, 0, 0, .4, .4, 1.9, PAL.wieko) end for _, z in { .6, 1.3 } do o:box(0, -.2, z, 5.4, .2, .35, PAL.skrzynia) end for i, q in { -1.4, .7, 2.2 } do o:box(q, -.5, 0, .2, .2, .9, PAL.drzewo5) o:box(q, -.5, .9, .6, .6, .4, ({ PAL.czerj, PAL.papier, PAL.zloto })[i]) end end),
	mo(0, function(o) krzak(o, PAL.drzewo2, PAL.drzewo1, 2.8) for _, q in { { -.7, -1, 1.1 }, { .9, -.8, .9 }, { .2, -.5, 1.8 } } do o:box(q[1], q[2], q[3], .4, .4, .4, PAL.papier) end end),
}
RZE.las2 = {
	-- wierzba z opadającymi witkami
	mo(0, function(o) o:box(0, 0, 0, 1.3, 1.3, 3.8, PAL.l2kora) wal(o, 0, 0, 3.4, 4.6, 1.2, PAL.l2liscc) wal(o, 0, 0, 4.6, 3.6, 1.1, PAL.l2lisc) wal(o, 0, 0, 5.7, 1.8, .6, PAL.l2lisc) for i = 0, 11 do local a = i * pi / 6 o:box(cos(a) * 2.2, sin(a) * 2.2, 1 + i * 5 % 3 * .5, .6, .6, 3.2 - i * 5 % 3 * .5, i % 2 == 0 and PAL.l2lisc or PAL.l2liscc) end end),
	-- martwe drzewo
	mo(20, function(o) for i = 0, 4 do o:box((i % 2) * .3, 0, i * 1.3, 1.3 - i * .2, 1.3 - i * .2, 1.4, PAL.l2kora) end for _, q in { { 30, 3.6, 52, 2.8 }, { 170, 4.6, 48, 2.4 }, { 280, 2.8, 58, 2 } } do o:at(0, 0, q[2], q[1], 1, q[3]):box(0, 0, 0, .5, .5, q[4], PAL.l2kora) end for i = 0, 2 do o:box(-1.2 + i * 1.4, -1 + i * .4, 3.4 - i * .3, .3, .3, 1.4, PAL.l2lisc) end end),
	mo(0, function(o) swierk(o, 0, 0, 5, 3.4, PAL.l2lisc, PAL.l2liscc, PAL.l2kora) end),
	-- chatka na palach
	mo(25, function(o)
		for _, x in { -1.6, 1.6 } do for _, y in { -1.4, 1.4 } do o:box(x, y, 0, .4, .4, 2.6, PAL.l2kora) end end o:box(0, 0, 2.4, 4.6, 4.2, .3, PAL.skrzynia) o:box(0, .3, 2.7, 3.6, 3, 2.3, PAL.wieko)
		for i = 0, 3 do o:box(0, .3, 5 + i * .5, 4.6 - i * 1.1, 3.8 - i * .3, .5, i % 2 == 0 and PAL.l2liscc or PAL.l2lisc) end o:box(-.8, -1.3, 2.7, 1, .2, 1.7, PAL.mrokc) o:box(.9, -1.3, 3.4, .8, .2, .8, PAL.swiatlo) for i = 0, 2 do o:box(-.8, -2.5, .5 + i * .7, 1, .2, .2, PAL.pien) end
	end),
	mo(0, function(o) pien(o, 2.6, 1.6, PAL.l2kora, PAL.kartonj) for i, q in { { 1.4, -.6, .6 }, { 1.5, .2, 1 }, { -.6, -1.5, .7 } } do o:box(q[1], q[2], q[3], .9, .9, .25, i == 2 and PAL.czerj or PAL.l2sluz) end end),
	-- łódka
	mo(-20, function(o) o:box(0, 0, 0, 2, 4.6, .9, PAL.skrzynia) o:box(0, 0, .9, 1.4, 3.8, .04, PAL.l2blotoc) for _, y in { -2.3, 2.3 } do o:box(0, y, .2, 1.3, .7, 1.1, PAL.skrzynia) end o:box(0, .4, .9, 2, .6, .2, PAL.wieko) o:at(1, 0, .9, 20, 1, 50):box(0, 0, 0, .2, .2, 3, PAL.wieko) end),
	mo(0, function(o) for i = 0, 6 do local x, y, h = (i * 5 % 7 - 3) * .5, (i * 3 % 5 - 2) * .5, 2 + i * 4 % 5 * .4 o:box(x, y, 0, .2, .2, h, PAL.l2lisc) o:box(x, y, h - .2, .44, .44, 1, PAL.buryp) end end),
	mo(0, function(o) krzak(o, PAL.l2lisc, PAL.l2liscc, 3) end),
}
RZE.las3 = {
	mo(0, function(o) swierk(o, 0, 0, 7, 4.2, PAL.l3swj, PAL.l3sw, PAL.l3kora) end), mo(0, function(o) swierk(o, 0, 0, 5, 3.6, PAL.l3swj, PAL.l3sw, PAL.l3kora) end),
	mo(0, function(o) swierk(o, -1.2, .8, 6, 3.4, PAL.l3sw, PAL.l3swj, PAL.l3kora) swierk(o, 1.5, -.8, 4, 2.8, PAL.l3swj, PAL.l3sw, PAL.l3kora) end),
	-- stary dąb z dziuplą, z której coś patrzy
	mo(45, function(o) o:box(0, 0, 0, 2.2, 2, 4.4, PAL.l3kora) for q = -1, 1, 2 do o:box(q * 1.2, -.3, 0, 1, 1.4, .9, PAL.l3kora) o:at(q * .8, 0, 3.4, 0, 1, 0, q * 44):box(0, 0, 0, .8, .8, 2.4, PAL.l3kora) end o:box(0, -1.02, 1.9, 1.3, .1, 1.4, PAL.tusz) for q = -1, 1, 2 do o:box(q * .3, -1.1, 2.5, .3, .1, .3, PAL.l3lampa) end wal(o, 0, 0, 4.2, 5.8, 1.4, PAL.l3dab) wal(o, 0, 0, 5.6, 4.4, 1.3, PAL.l3dabj) wal(o, 0, 0, 6.9, 2.4, .8, PAL.l3dabj) end),
	-- stojący głaz z łapą
	mo(45, function(o) wal(o, 0, 0, 0, 3, .6, PAL.skala) o:box(0, 0, .5, 2, 1.2, 3.8, PAL.skala) o:box(.1, 0, 4.3, 1.4, 1.1, .5, PAL.skalaj) o:box(0, -.62, 2, .8, .06, .7, PAL.l3lampa) for i = -1, 1 do o:box(i * .42, -.62, 2.9, .3, .06, .4, PAL.l3lampa) end o:box(-.6, 0, 4.2, .9, 1.3, .3, PAL.l3dabj) end),
	-- zwalony pień
	mo(70, function(o) rura(o, 0, 0, 1.9, 6.4, PAL.l3kora, PAL.l3kora) o:box(0, -3.24, .3, 1.2, .1, 1.2, PAL.kartonc) o:box(0, .4, 1.9, 1.5, 3, .25, PAL.l3dabj) o:at(.6, 1.6, 1.4, 0, 1, 0, 40):box(0, 0, 0, .5, .5, 1.8, PAL.l3kora) end),
	-- latarnia na krzywym słupie
	mo(45, function(o) o:box(0, 0, 0, .4, .4, 4, PAL.l3kora) o:box(.6, 0, 3.8, 1.6, .3, .3, PAL.l3kora) o:box(1.2, 0, 2.5, .9, .9, 1, PAL.l3lampa) o:box(1.2, 0, 3.5, 1.2, 1.2, .3, PAL.latarnia) o:box(1.2, 0, 2.3, 1.1, 1.1, .2, PAL.latarnia) end),
	mo(0, function(o) krzak(o, PAL.l3dab, PAL.l3sw, 2.8) for i = 0, 4 do local a = i * 1.26 o:at(cos(a) * .8, sin(a) * .8, .8, math.deg(a) + 90, 1, -38):box(0, 0, 0, .2, .2, 1.1, PAL.krem) end end),
	mo(0, function(o) for i = 0, 5 do o:at(0, 0, .2, i * 60, 1, 56):box(0, 0, 0, .7, .2, 2.4, i % 2 == 0 and PAL.l3trawc or PAL.l3dabj) end end),
}
RZE.las4 = {
	mo(0, function(o) grzyb(o, 0, 0, 5.4, 5.4, PAL.l4trz, PAL.l4kap, PAL.l4blaskf) end), mo(0, function(o) grzyb(o, 0, 0, 4, 4.4, PAL.l4trz, PAL.l4mag, PAL.papier) end),
	mo(0, function(o) grzyb(o, -1.2, .6, 6.4, 3.6, PAL.l4trz, PAL.l4turc, PAL.l4blask) grzyb(o, 1.6, -.8, 3, 3, PAL.l4trz, PAL.l4tur, PAL.l4blask) end),
	mo(0, function(o) krysztal(o, 0, 0, 3.4, PAL.l4blask, 0) krysztal(o, -.9, .3, 2.2, PAL.oslona, 18) krysztal(o, .9, -.3, 1.7, PAL.l4blaskf, -20) o:box(0, 0, 0, 3, 2.4, .4, PAL.l4las) end),
	-- domek w grzybie
	mo(45, function(o) wal(o, 0, 0, 0, 3.4, 3, PAL.l4trz) wal(o, 0, 0, 2.8, 5.6, .9, PAL.l4mag) wal(o, 0, 0, 3.7, 4.6, 1, PAL.l4mag) wal(o, 0, 0, 4.7, 2.6, .7, PAL.l4mag) for _, q in { { -1.4, -1.6 }, { 1.2, -1.8 }, { .1, -2.1 } } do o:box(q[1], q[2], 3.9, .7, .5, .6, PAL.papier) end o:box(-.4, -1.7, 0, 1.1, .2, 1.8, PAL.skora) o:box(.95, -1.55, 1.2, .8, .4, .8, PAL.swiatlo) o:box(1.3, .6, 5, .7, .7, 1.3, PAL.skala) end),
	mo(0, function(o) for i = 0, 5 do o:at(0, 0, .2, i * 60, 1, 50):box(0, 0, 0, .8, .2, 2.6, i % 2 == 0 and PAL.l4tur or PAL.l4turc) end o:box(0, 0, 0, .3, .3, 2.6, PAL.l4turc) o:box(0, 0, 2.6, .7, .7, .7, PAL.l4blask) end),
	mo(0, function(o) for i, q in { { -1, 0, 1.6, 1.7 }, { .7, .6, 2.4, 1.9 }, { .6, -1, 1, 1.4 } } do grzyb(o, q[1], q[2], q[3], q[4], PAL.l4trz, i == 2 and PAL.l4mag or PAL.l4kap, PAL.l4blask) end end),
	mo(0, function(o) krzak(o, PAL.l4tur, PAL.l4turc, 2.8) for _, q in { { -.7, -1, 1.1 }, { .9, -.8, .9 }, { .2, -.5, 1.8 } } do o:box(q[1], q[2], q[3], .4, .4, .4, PAL.l4blask) end end),
}
RZE.las5 = {
	mo(0, function(o) o:box(0, 0, 0, 1.8, 1.8, 4.2, PAL.l5kora) for i = 0, 3 do local a = i * pi / 2 + .7 o:at(cos(a) * .7, sin(a) * .7, .1, math.deg(a) + 90, 1, -62):box(0, 0, 0, .7, .7, 2, PAL.l5kora) end wal(o, 0, 0, 3.8, 5.6, 1.4, PAL.l5lis) wal(o, 0, 0, 5.2, 4.6, 1.3, PAL.l5lisj) wal(o, 0, 0, 6.5, 2.8, 1, PAL.l5lisj) end),
	mo(0, function(o) lisc(o, 0, 0, 3, 4.6, PAL.l5zlo, PAL.zlotoc, PAL.l5kora) end), mo(0, function(o) lisc(o, 0, 0, 3.8, 4.2, PAL.l5lisj, PAL.l5lis, PAL.l5koraj) end),
	-- zarośnięty koci posąg
	mo(45, function(o) o:box(0, 0, 0, 3.4, 2.8, .8, PAL.l5kam) o:box(0, .1, .8, 2.2, 1.8, 2.2, PAL.l5kam) o:box(0, 0, 3, 2.8, 2.3, 2, PAL.l5kam) for q = -1, 1, 2 do o:box(q * .95, 0, 5, .8, .7, .8, PAL.l5kam) o:box(q * .65, -1.18, 3.8, .5, .06, .7, PAL.l5zlo) o:box(q * .8, -1.2, .8, .7, .8, .5, PAL.l5kam) end o:box(0, -1.18, 3.4, .4, .06, .24, PAL.roz) o:box(-.8, .2, 5, 1.4, 1.9, .3, PAL.l5lisj) o:box(1.3, -.5, 3.2, .5, 1.2, 1.6, PAL.l5lis) end),
	-- kamień z runą
	mo(45, function(o) o:box(0, 0, 0, 2.6, 1.6, .5, PAL.l5kam) o:box(0, 0, .5, 1.8, 1.1, 4.2, PAL.l5kam) o:box(-.3, 0, 4.7, 1.1, 1, .6, PAL.l5kam) for _, q in { { 0, 2, .8, .7 }, { -.5, 3, .3, .4 }, { 0, 3.2, .3, .4 }, { .5, 3, .3, .4 }, { 0, 1.2, 1, .2 } } do o:box(q[1], -.58, q[2], q[3], .06, q[4], PAL.l5zlo) end end),
	-- łuk z korzeni
	mo(45, function(o) for q = -1, 1, 2 do for i = 0, 4 do o:box(q * (2.2 - i * i * .12), 0, i * .9, 1 - i * .08, 1, 1, PAL.l5kora) end o:box(q * 2.7, .2, 0, 1.2, 1.6, .5, PAL.l5kora) end o:box(0, 0, 4.1, 1.6, .9, .8, PAL.l5koraj) for i = -1, 1 do o:box(i * .9, -.3, 3 + abs(i) * .3, .2, .2, 1.1, PAL.l5lis) end end),
	mo(0, function(o) krzak(o, PAL.l5lisj, PAL.l5lis, 2.8) for _, q in { { -.7, -1, 1.1 }, { .9, -.8, .9 }, { .2, -.5, 1.8 } } do o:box(q[1], q[2], q[3], .45, .45, .4, PAL.l5kwiat) end end),
	mo(0, function(o) for i = 0, 5 do o:box((i * 5 % 7 - 3) * .5, (i * 3 % 5 - 2) * .5, 0, .2, .2, 1 + i % 3 * .5, PAL.l5sciolc) o:box((i * 5 % 7 - 3) * .5, (i * 3 % 5 - 2) * .5, 1 + i % 3 * .5, .6, .6, .4, i % 2 == 0 and PAL.l5kwiat or PAL.l5zlo) end end),
}
RZE.oboz = {
	mo(0, function(o) swierk(o, 0, 0, 6, 3.8, PAL.drzewo5, PAL.drzewo7, PAL.pien) end), mo(0, function(o) lisc(o, 0, 0, 3, 4.8, PAL.drzewo2, PAL.drzewo1, PAL.pien) end),
	mo(0, function(o) swierk(o, -1.2, .8, 5, 3.2, PAL.drzewo7, PAL.drzewo5, PAL.pien) swierk(o, 1.5, -.8, 4, 2.6, PAL.drzewo5, PAL.drzewo7, PAL.pien) end), mo(0, function(o) lisc(o, 0, 0, 3.6, 4.4, PAL.drzewo4, PAL.drzewo3, PAL.pien) end),
	mo(90, function(o) for r = 0, 2 do for i = 0, 2 - r do o:box((i - (2 - r) / 2) * 1.05, 0, r * .85, 1, 3.6, .9, PAL.pien) o:box((i - (2 - r) / 2) * 1.05, -1.84, r * .85 + .15, .66, .06, .6, PAL.kartonj) end end end),
	mo(0, function(o) pien(o, 2.2, 1.2, PAL.pien, PAL.kartonj) o:at(.2, 0, 1.2, 30, 1, 0, 24):box(0, 0, 0, .2, .2, 2, PAL.wieko) o:at(.2, 0, 1.2, 30, 1, 0, 24):box(0, 0, 0, 1, .3, .7, PAL.stal) end),
	mo(0, function(o) krzak(o, PAL.drzewo4, PAL.drzewo5, 3) end),
	mo(0, function(o) for i = 0, 5 do o:at(0, 0, .2, i * 60, 1, 56):box(0, 0, 0, .7, .2, 2.4, i % 2 == 0 and PAL.drzewo3 or PAL.drzewo2) end end),
}
-- odc = odcinki pełnych pikseli, od razu w przygaszonych barwach
local GOT = {}
local JASNO = { kanal = .52, zlom = .42, muzeum = .5, ziemia = .4 } -- ile zostaje z pełnej barwy (w lasach .6)
local function przygas(s, kol, ile)
	local w, h, b, o = s.w, s.h, buffer.create(s.w * s.h * 4), {}
	local zam = {}
	for r = 0, h - 1 do
		local od = nil
		for x = 0, w do
			local p = x < w and ru32(s.col, (r * w + x) * 4) or 0
			if p ~= 0 then
				local q = zam[p]
				if not q then
					q = p == INK and cMROKC or R.u32(R.mix(MROK, R.mix({ bit32.band(p, 255), bit32.extract(p, 8, 8), bit32.extract(p, 16, 8) }, kol, .12), ile or .6))
					zam[p] = q
				end
				wu32(b, (r * w + x) * 4, q)
				od = od or x
			elseif od then table.insert(o, { r, od, x }) od = nil end
		end
	end
	return { b = b, w = w, h = h, ox = s.ox, oy = s.oy, o = o, sh = s.sh, sw = s.sw, shh = s.shh, sx = s.sx, sy = s.sy }
end
local BARWA = { kanal = PAL.guzik, zlom = PAL.rdza, muzeum = PAL.fiolet, oboz = PAL.ziel, ziemia = PAL.fiolet, las1 = PAL.l1laka, las2 = PAL.l2wodaj, las3 = PAL.l3swj, las4 = PAL.l4tur, las5 = PAL.l5lisj }
local function rodzaj(n) return DRZ[n] and n or n:match("^kanal") or n:match("^zlom") or n:match("^muzeum") end
function T.jest(n) return rodzaj(n) ~= nil end
-- leśne rzeczy zostają też w pełnych barwach, bo stoją wzdłuż ścieżki
local SUR = {}
local function surowe(k, i)
	SUR[k] = SUR[k] or {}
	if not SUR[k][i] then SUR[k][i] = RZE[k][i]() end
	return SUR[k][i]
end
local function rzecz(k, i)
	GOT[k] = GOT[k] or {}
	if not GOT[k][i] then GOT[k][i] = przygas(DRZ[k] and surowe(k, i) or RZE[k][i](), R.hx(BARWA[k])) end
	return GOT[k][i]
end
local function rzeczy(k) for i = 1, #RZE[k] do rzecz(k, i) end return GOT[k] end
-- ---------- miasto i podziemia: dachy, mury i sterty, które szczelnie wypełniają wszystko dookoła pomieszczeń ----------
-- każdy klocek stoi na polu 4 na 4, więc razem nie zostawiają żadnej szpary; h = wysokość
local function mur(o, h, k, kk, cegly)
	o:box(0, 0, 0, 4, 4, h, k) o:box(0, 0, h, 4, 4, .3, kk)
	for z = .6, h - .5, .8 do for i = 0, 2 do
		local x = -1.5 + (i * 1.3 + (z // .8 % 2) * .6) % 3.2
		if (i * 5 + floor(z * 7)) % 3 > 0 then o:box(x, -2, z, .8, .06, .34, cegly) end
		if (i * 3 + floor(z * 5)) % 3 > 0 then o:box(2, x, z, .06, .8, .34, cegly) end
	end end
end
local function dachP(o, h, k, kk) -- płaski dach z murkiem dookoła
	o:box(0, 0, 0, 4, 4, h, k)
	for q = -1, 1, 2 do o:box(q * 1.8, 0, h, .4, 4, .5, kk) o:box(0, q * 1.8, h, 4, .4, .5, kk) end
end
local WYP = {
	kanal = {
		function(o) mur(o, 2.4, PAL.kmur, PAL.kmurj, PAL.kanal) end, function(o) mur(o, 3.6, PAL.kmur, PAL.kmurj, PAL.kanal) end, function(o) mur(o, 1.4, PAL.kanal, PAL.kmur, PAL.kmur) end,
		-- rury na wierzchu
		function(o) mur(o, 1.8, PAL.kmur, PAL.kmurj, PAL.kanal) for _, x in { -.8, .9 } do for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, 0, 2.1 + .6 * (1 - q[2]), q[1] * 1.2, 4, q[2] * 1.2, PAL.guzik) end o:box(x, 0, 2.05, 1.4, .5, 1.4, PAL.latarnia) end end,
		function(o) mur(o, 1.8, PAL.kmur, PAL.kmurj, PAL.kanal) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(0, 0, 2.1 + .8 * (1 - q[2]), 4, q[1] * 1.6, q[2] * 1.6, PAL.kosz) end o:box(-.9, 0, 2.05, .5, 1.9, 1.9, PAL.latarnia) o:box(.4, 0, 3.7, .3, .3, .6, PAL.latarnia) o:box(.4, 0, 4.3, 1.3, 1.3, .2, PAL.czer) end,
		-- krata i wywietrznik
		function(o) mur(o, 2.2, PAL.kmur, PAL.kmurj, PAL.kanal) o:box(0, 0, 2.5, 2.6, 2.6, .1, PAL.tusz) for i = -2, 2 do o:box(i * .55, 0, 2.6, .24, 2.6, .1, PAL.stal) end end,
		function(o) mur(o, 2.8, PAL.kanal, PAL.kmur, PAL.kmur) wal(o, 0, 0, 3.1, 2, 1.4, PAL.stal) wal(o, 0, 0, 4.5, 2.6, .4, PAL.latarnia) end,
	},
	zlom = {
		-- sterty zgniecionych aut
		function(o) for z = 0, 2 do for i = 0, 3 do kostkaZlomu(o, i % 2 * 2 - 1, i // 2 * 2 - 1, z * 1.5, i * 5 + z * 3) end end end,
		function(o) for z = 0, 1 do for i = 0, 3 do kostkaZlomu(o, i % 2 * 2 - 1, i // 2 * 2 - 1, z * 1.5, i * 3 + z * 7 + 1) end end end,
		function(o) for z = 0, 1 do for i = 0, 3 do kostkaZlomu(o, i % 2 * 2 - 1, i // 2 * 2 - 1, z * 1.5, i * 7 + z + 2) end end kostkaZlomu(o, -1, 1, 3, 4) kostkaZlomu(o, 1, 1, 3, 9) end,
		function(o) for z = 0, 3 do for i = 0, 3 do kostkaZlomu(o, i % 2 * 2 - 1, i // 2 * 2 - 1, z * 1.5, i * 11 + z * 5 + 3) end end end,
		-- kontener
		function(o) o:box(0, 0, 0, 4, 4, 3, PAL.guzik) for i = -4, 4 do o:box(i * .44, -2, .3, .2, .08, 2.4, PAL.kanal) o:box(2, i * .44, .3, .08, .2, 2.4, PAL.kanal) end for i = -2, 2 do o:box(0, i * .8, 3, 3.6, .3, .1, PAL.kanal) end end,
		function(o) o:box(0, 0, 0, 4, 4, 3, PAL.rdza) for i = -4, 4 do o:box(i * .44, -2, .3, .2, .08, 2.4, PAL.czerc) o:box(2, i * .44, .3, .08, .2, 2.4, PAL.czerc) end for i = -2, 2 do o:box(i * .8, 0, 3, .3, 3.6, .1, PAL.czerc) end end,
		-- opony na stercie blach
		function(o) for i = 0, 3 do kostkaZlomu(o, i % 2 * 2 - 1, i // 2 * 2 - 1, 0, i * 5 + 4) end for _, q in { { -.9, .9, 3 }, { .9, .7, 2 }, { .1, -.9, 4 } } do for i = 0, q[3] - 1 do wal(o, q[1], q[2], 1.5 + i * .55, 1.8, .5, PAL.latarnia) end wal(o, q[1], q[2], 1.5 + q[3] * .55, .8, .04, PAL.tusz) end end,
	},
	muzeum = {
		-- dachy sal: blacha, świetliki i gzymsy
		function(o) dachP(o, 2.4, PAL.posadzka, PAL.mur) end, function(o) dachP(o, 3.6, PAL.posadzka, PAL.mur) end,
		function(o) dachP(o, 2.8, PAL.posadzka, PAL.mur) for i = 0, 2 do o:box(0, 0, 2.8 + i * .45, 2.7 - i * .8, 2.7 - i * .8, .45, i == 1 and PAL.szybaj or PAL.szyba) end end,
		function(o) dachP(o, 3, PAL.posadzka, PAL.mur) o:box(.6, .6, 3, 1, 1, 1.8, PAL.skala) o:box(.6, .6, 4.8, 1.3, 1.3, .3, PAL.skalaj) end,
		function(o) dachP(o, 2, PAL.posadzka, PAL.mur) o:box(0, 0, 2, 2.6, 2.6, .3, PAL.fiolet) o:box(0, 0, 2.3, 1.8, 1.8, .06, PAL.fioletc) end,
		-- kopułka
		function(o) dachP(o, 2.6, PAL.posadzka, PAL.mur) wal(o, 0, 0, 2.6, 3, .6, PAL.mur) wal(o, 0, 0, 3.2, 2.6, .7, PAL.guzik) wal(o, 0, 0, 3.9, 1.8, .6, PAL.guzik) wal(o, 0, 0, 4.5, .8, .5, PAL.zloto) end,
	},
	-- lita skała dookoła podziemi
	ziemia = {
		function(o) o:box(0, 0, 0, 4, 4, 1.4, PAL.skala) o:box(-.6, .5, 1.4, 2.4, 2.2, .8, PAL.skala) end, function(o) o:box(0, 0, 0, 4, 4, 2.4, PAL.skala) o:box(.5, .4, 2.4, 2.6, 2.6, .7, PAL.skalaj) end,
		function(o) o:box(0, 0, 0, 4, 4, .9, PAL.skala) o:box(.8, -.7, .9, 1.4, 1.6, .7, PAL.skala) o:box(-1, .9, .9, 1.2, 1.2, .5, PAL.skalaj) end, function(o) o:box(0, 0, 0, 4, 4, 3.2, PAL.skala) o:box(-.3, 0, 3.2, 3, 2.8, .7, PAL.skala) o:box(-.3, .4, 3.9, 1.6, 1.4, .5, PAL.skalaj) end,
	},
}
local GOTW = {}
local function wypelniacz(k, i)
	GOTW[k] = GOTW[k] or {}
	if not GOTW[k][i] then local o = R.model(0, 1) WYP[k][i](o) GOTW[k][i] = przygas(R.duszek(o, { prog = .35 }), R.hx(BARWA[k]), JASNO[k]) end
	return GOTW[k][i]
end
-- Kafel otoczenia: bez szwu na bokach, większy od ekranu, więc powtórzeń nie widać. W pamięci zostaje tylko ostatni.
local PW, PH = 1440, 864
local kaf = nil -- { k, b }
-- pas = która część: -1 wystaje nad kafel, 0 w środku, 1 pod nim
local function wklej(b, s, X, Y, pas)
	X += s.ox Y += s.oy
	if pas < 0 and Y >= 0 or pas > 0 and Y + s.h <= PH then return end
	for _, o in s.o do
		if (Y + o[1]) // PH ~= pas then continue end
		local r, a, e = ((Y + o[1]) % PH) * PW, X + o[2], X + o[3]
		local od = o[1] * s.w
		-- odcinek przechodzi przez brzeg kafla: reszta trafia na drugą stronę
		local x = a % PW
		local n = e - a
		local n1 = min(n, PW - x)
		copy(b, (r + x) * 4, s.b, (od + o[2]) * 4, n1 * 4)
		if n > n1 then copy(b, r * 4, s.b, (od + o[2] + n1) * 4, (n - n1) * 4) end
	end
end
-- w lesie dookoła stoją te same drzewa, co na mapie, a przy obozie drzewa z dwóch najbliższych krain
local function korony(k)
	local l = {}
	for _, n in k == "oboz" and { "las1", "las3" } or { k } do if n:sub(1, 3) == "las" then for _, s in Sl.sztuki(n, "drzewo") do table.insert(l, przygas(s, R.hx(BARWA[k]), .66)) end end end
	return #l > 0 and l or nil
end
local function kafel(k)
	if kaf and kaf.k == k then return kaf.b end
	local b = buffer.create(PW * PH * 4)
	for x = 0, PW - 1 do wu32(b, x * 4, cMROKC) end
	for r = 1, PH - 1 do copy(b, r * PW * 4, b, 0, PW * 4) end
	local g, l = Random.new(#k * 31 + k:byte(-1)), {}
	if WYP[k] then
		-- pola 4 na 4 klocki, ułożone w skos jak dachy w mieście
		local ile, ost = #WYP[k], 0
		for j = 0, PH // 36 - 1 do for i = 0, PW // 120 - 1 do
			local q = g:NextInteger(1, ile) if q == ost then q = q % ile + 1 end ost = q
			table.insert(l, { wypelniacz(k, q), i * 120 + j % 2 * 60, j * 36 })
		end end
	else
		-- korony drzew zachodzą na siebie; co jakiś czas wystaje z nich coś innego
		local rz = korony(k)
		local ile, BX, BY = rz and #rz or DRZ[k], k == "las2" and 120 or 96, 36
		rz = rz or rzeczy(k)
		for j = 0, PH // BY - 1 do for i = 0, PW // BX - 1 do
			table.insert(l, { rz[g:NextInteger(1, ile)], floor((i + j % 2 * .5) * BX + g:NextNumber(-13, 13)), floor(j * BY + g:NextNumber(-9, 9)) })
		end end
	end
	table.sort(l, function(p, q) return p[3] < q[3] or p[3] == q[3] and p[2] < q[2] end)
	-- od najdalszych; to, co wystaje dołem, wraca na górę pod spód, a to, co wystaje górą, zakrywa dół
	for pas = 1, -1, -1 do for _, e in l do wklej(b, e[1], e[2], e[3], pas) end end
	kaf = { k = k, b = b }
	return b
end
-- wypełnia obraz w * h otoczeniem krainy; dol = podziemie; zwraca false, gdy ta plansza nie ma pustych miejsc
function T.kraina(n, ma, w, h, dol)
	local k = dol and "ziemia" or rodzaj(n)
	if not k then return false end
	local p = kafel(k)
	for r = 0, min(PH, h) - 1 do for x = 0, w - 1, PW do copy(ma, (r * w + x) * 4, p, r * PW * 4, min(PW, w - x) * 4) end end
	for r = PH, h - 1, PH do copy(ma, r * w * 4, ma, 0, min(PH, h - r) * w * 4) end
	return true
end
O.tlo = T.kraina

-- kopia obrazka z barwami przesuniętymi w stronę kol; m = jak mocno (1 = sama sylwetka)
local function zabarw(s, kol, m)
	local b, w, zam = buffer.create(s.w * s.h * 4), R.hx(kol), {}
	for i = 0, s.w * s.h * 4 - 4, 4 do
		local p = ru32(s.col, i)
		if p ~= 0 then
			local q = zam[p]
			if not q then q = R.u32(R.mix({ bit32.band(p, 255), bit32.extract(p, 8, 8), bit32.extract(p, 16, 8) }, w, m)) zam[p] = q end
			wu32(b, i, q)
		end
	end
	return { col = b, w = s.w, h = s.h, ox = s.ox, oy = s.oy }
end

-- ---------- nocne miasto za szybą ----------
local SZ = 1536 -- co tyle pikseli ulica się powtarza
local NOC = { mur = {}, }
for i, k in { PAL.cegla, PAL.tynk, PAL.ceglac, PAL.kosz, PAL.beton, PAL.fioletc } do NOC.mur[i] = { mie(k, PAL.mrok, .5), mie(k, PAL.mrok, .66), mie(k, PAL.mrok, .3) } end
local cSW, cSWJ, cSZY = c(PAL.swiatlo), c(PAL.blyskj), mie(PAL.szyba, PAL.mrok, .55)
local function pasek(w, h, f) local s = { col = buffer.create(w * h * 4), w = w, h = h } O.naBuforze(s.col, w, h, f) return s end
local function dalekie(h)
	return pasek(SZ, h, function()
		local g, x = Random.new(3), 0
		local k, kj, sw = mie(PAL.mrok, PAL.fioletc, .45), mie(PAL.mrok, PAL.fioletc, .62), mie(PAL.fioletc, PAL.swiatlo, .55)
		while x < SZ do
			local w = min(SZ - x, g:NextInteger(6, 14) * 8)
			if SZ - x - w < 40 then w = SZ - x end
			local v = floor(h * g:NextNumber(.62, .96))
			O.pkt(x, h - v, w, v, k) O.pkt(x, h - v, w, 2, kj) O.pkt(x, h - v, 2, v, kj)
			if g:NextNumber() < .5 then O.pkt(x + w // 2, h - v - 18, 2, 18, k) O.pkt(x + w // 2 - 1, h - v - 20, 4, 4, c(PAL.czer)) end
			for yy = h - v + 10, h - 8, 12 do for xx = x + 8, x + w - 9, 10 do if g:NextNumber() < .28 then O.pkt(xx, yy, 4, 5, sw) end end end
			x += w
		end
	end)
end
local function oknoM(x, y, w, h, sw, g)
	O.pkt(x - 3, y - 3, w + 6, h + 6, INK) O.pkt(x, y, w, h, sw and cSW or cSZY)
	if sw then O.pkt(x, y, w, 4, cSWJ) if g:NextNumber() < .4 then O.pkt(x + 2, y + h // 3, w // 3, h - h // 3, mie(PAL.swiatlo, PAL.czerc, .55)) end
	else for i = 0, h // 2 do O.pkt(x + min(w - 2, 3 + i // 2), y + h - 3 - i, 2, 1, mie(PAL.szybaj, PAL.mrok, .4)) end end
	O.pkt(x + w // 2 - 1, y, 2, h, INK) O.pkt(x, y + h // 2 - 1, w, 2, INK)
	O.pkt(x - 5, y + h + 3, w + 10, 5, INK) O.pkt(x - 4, y + h + 3, w + 8, 3, mie(PAL.gzyms, PAL.mrok, .35))
end
-- fronty domów: mur, okna, na dole sklepy z markizami
local function blisko(h)
	return pasek(SZ, h, function()
		local g, x, nr = Random.new(11), 0, 0
		for _, w in { 232, 184, 280, 208, 248, 176, 208 } do
			nr += 1
			local f = NOC.mur[(nr - 1) % #NOC.mur + 1]
			local v = min(h - 12, floor(h * ({ .9, .62, .8, .5, .92, .66, .84 })[nr]))
			local y = h - v
			O.pkt(x, y, w, v, INK) O.pkt(x + 2, y + 2, w - 4, v - 2, f[1])
			-- cegły i cień przy prawym brzegu
			for r = y + 14, h - 1, 8 do for q = x + 6 + (r // 8 % 2) * 10, x + w - 14, 20 do if g:NextNumber() < .34 then O.pkt(q, r, 9, 1, f[2]) end end end
			O.pkt(x + w - 10, y + 2, 8, v - 2, f[2])
			O.pkt(x - 4, y - 4, w + 8, 14, INK) O.pkt(x - 2, y - 2, w + 4, 8, f[3])
			local dol = h - 78
			local ile = (w - 24) // 48
			local od = (w - ile * 48) // 2
			for r = y + 26, dol - 56, 66 do for i = 0, ile - 1 do oknoM(x + od + 11 + i * 48, r, 26, 36, g:NextNumber() < .42, g) end end
			-- parter
			O.pkt(x + 2, dol, w - 4, 78, f[2])
			local sk = nr % 2 == 1
			O.pkt(x + 16, dol + 18, w - 76, 50, INK) O.pkt(x + 19, dol + 21, w - 82, 44, sk and cSW or cSZY)
			if sk then O.pkt(x + 19, dol + 21, w - 82, 6, cSWJ) for q = x + 28, x + w - 80, 26 do O.pkt(q, dol + 48, 14, 17, mie(PAL.czerc, PAL.mrok, .25)) O.pkt(q + 3, dol + 42, 8, 6, mie(PAL.niebc, PAL.mrok, .2)) end end
			O.pkt(x + w - 50, dol + 14, 34, 64, INK) O.pkt(x + w - 47, dol + 17, 28, 61, mie(PAL.skrzynia, PAL.mrok, .4)) O.pkt(x + w - 42, dol + 22, 18, 20, sk and cSW or cSZY) O.pkt(x + w - 25, dol + 48, 3, 5, c(PAL.zloto))
			-- markiza w paski
			local ma = nr % 3 == 0 and PAL.guzik or PAL.czer
			O.pkt(x + 8, dol - 2, w - 60, 22, INK)
			for i = 0, (w - 64) // 12 - 1 do local k = i % 2 == 0 and mie(ma, PAL.mrok, .25) or mie(PAL.papier, PAL.mrok, .25) O.pkt(x + 10 + i * 12, dol, 12, 16, k) O.pkt(x + 12 + i * 12, dol + 16, 8, 3, k) end
			x += w
		end
	end)
end
local LAT = nil
local function lampa()
	LAT = LAT or pasek(48, 172, function()
		O.pkt(8, 8, 8, 164, INK) O.pkt(10, 10, 4, 160, c(PAL.latarnia)) O.pkt(4, 158, 16, 14, INK) O.pkt(6, 160, 12, 10, c(PAL.latarnia))
		O.pkt(8, 4, 34, 8, INK) O.pkt(10, 6, 30, 4, c(PAL.latarnia)) O.pkt(26, 8, 20, 14, INK) O.pkt(28, 11, 16, 8, cSW) O.pkt(28, 11, 16, 3, cSWJ)
	end)
	return LAT
end
-- to, przed czym taksówka się zatrzymuje; W = gdzie wskakuje kotek (piksele od środka, w górę)
local WEJ = {}
local BRAMY = {} -- krainy pustyni mają własne bramy (OTOCZ w ich plikach)
local bramaLasu
local function wejscie(k)
	if not WEJ[k] and DRZ[k] and k ~= "oboz" then WEJ[k] = (BRAMY[k] or bramaLasu)(k) end
	if not WEJ[k] then
		local o = R.model(45, 1)
		if k == "zlom" then
			for q = -1, 1, 2 do for i = 0, 4 do wal(o, q * 3.6, 0, i * .8, 2.3, .76, PAL.latarnia) end end
			o:box(0, 0, 4, 9, .5, 1.5, PAL.skrzynia) o:box(0, 0, 3.9, 9.3, .7, .25, PAL.wieko) o:box(0, 0, 5.4, 9.3, .7, .25, PAL.wieko)
			for i = -2, 2 do o:box(i * 1.5, -.3, 4.4, .8, .1, .7, i % 2 == 0 and PAL.lakier or PAL.stalj) end
			o:box(0, 1, 0, 5, .2, 3.8, PAL.mrokc)
		elseif k == "muzeum" then
			for i = 0, 2 do o:box(0, -i * .5 + 1, 0, 11 - i * 0, 2.6, .9 - i * .3, PAL.mur) end
			o:box(0, 1.4, .9, 10, 1, 5, PAL.tynkc) o:box(0, .8, .9, 2.4, .2, 3.6, PAL.mrokc)
			for _, x in { -4.2, -2.1, 2.1, 4.2 } do wal(o, x, .4, .9, .9, 4.4, PAL.posadzka) o:box(x, .4, 5.3, 1.2, 1.2, .3, PAL.mur) end
			o:box(0, .8, 5.6, 11, 2.2, .6, PAL.mur) for i = 0, 3 do o:box(0, .8, 6.2 + i * .45, 9 - i * 2.4, 1.6, .45, PAL.posadzka) end
		elseif k == "oboz" then
			-- skraj lasu: łuk z dwóch pni i deska z kocią łapą
			o:box(0, 1.4, 0, 6, .3, 5, PAL.tusz)
			for q = -1, 1, 2 do for i = 0, 5 do o:box(q * (3.8 - i * i * .04), 0, i * .95, 1.1, 1, 1, PAL.pien) end o:box(q * 4, 0, 0, 1.8, 1.6, .5, PAL.pien) swierk(o, q * 6.2, .8, 5, 3.4, PAL.drzewo5, PAL.drzewo7, PAL.pien) wal(o, q * 3, .2, 5.6, 3.2, 1.1, PAL.drzewo3) o:box(q * 3.4, -.9, 2.7, .7, .7, .8, PAL.swiatlo) o:box(q * 3.4, -.9, 3.5, 1, 1, .25, PAL.latarnia) end
			o:box(0, 0, 5.4, 6.4, .8, .8, PAL.pien) o:box(0, -.4, 3.9, 4.2, .3, 1.5, PAL.skrzynia) o:box(0, -.4, 3.8, 4.4, .4, .2, PAL.wieko) o:box(0, -.4, 5.3, 4.4, .4, .2, PAL.wieko)
			o:box(0, -.6, 4.15, .9, .1, .55, PAL.papier) for i = -1, 1 do o:box(i * .42, -.6, 4.8, .3, .1, .35, PAL.papier) end
		elseif k == "zaulek" then
			-- wylot zaułka: dwa ceglane słupy, szyld i lampa
			o:box(0, 1.4, 0, 6, .3, 5.4, PAL.tusz)
			for q = -1, 1, 2 do o:box(q * 4.2, .4, 0, 2.4, 1.8, 6.4, PAL.cegla) o:box(q * 4.2, .4, 6.4, 2.8, 2.2, .5, PAL.gzyms) o:box(q * 4.2, .4, 0, 2.7, 2.1, .7, PAL.ceglac) for i = 0, 5 do o:box(q * (4 + i % 2 * .5), -.52, 1.1 + i * .85, .9, .06, .3, PAL.ceglac) end end
			o:box(0, -.2, 4.6, 6.2, .4, 1.7, PAL.skrzynia) o:box(0, -.2, 4.5, 6.4, .5, .2, PAL.wieko) o:box(0, -.2, 6.2, 6.4, .5, .2, PAL.wieko)
			for i = 0, 2 do o:box(0, -.45, 5.3 + i * .22, 1.9 - i * .6, .08, .22, PAL.czer) end o:box(0, -.45, 4.8, 1.4, .08, .5, PAL.papier) o:box(0, -.5, 4.8, .4, .08, .4, PAL.skora)
			o:box(-5.6, -1.4, 0, .3, .3, 3.6, PAL.latarnia) o:box(-5.6, -1.4, 3.6, .8, .8, .8, PAL.swiatlo) o:box(-5.6, -1.4, 4.4, 1, 1, .2, PAL.latarnia)
		else
			-- otwarty właz: krąg z cegieł, ciemna dziura, odsunięta pokrywa i zapora
			wal(o, 0, 0, 0, 4.2, .35, PAL.kmurj) wal(o, 0, 0, .35, 3.1, .04, PAL.tusz)
			wal(o, 3.6, .4, 0, 3, .3, PAL.latarnia) for i = -1, 1 do o:box(3.6 + i * .6, .4, .3, .25, 1.8, .06, PAL.stal) end
			for q = -1, 1, 2 do o:box(-3.6, q * 1.1, 0, .3, .3, 2, PAL.pien) end o:box(-3.6, 0, 1.2, .3, 3, .7, PAL.czer) for i = -1, 1 do o:box(-3.62, i, 1.2, .34, .45, .72, PAL.papier) end
		end
		WEJ[k] = R.duszek(o, { prog = .35 })
	end
	return WEJ[k]
end
local TAXI = {}
local function taxi(f) if not TAXI[f] then TAXI[f] = Ms.auto(5, 135, f) end return TAXI[f] end
-- co policzyć zawczasu, żeby przejazd nie przycinał
function T.zadania(l)
	for f = 0, 1 do table.insert(l, function() taxi(f) end) end
	for k in RZE do if not DRZ[k] then table.insert(l, function() wejscie(k) end) end end
	for k in WYP do for i = 1, #WYP[k] do table.insert(l, function() wypelniacz(k, i) end) end end
	table.insert(l, function() wejscie("oboz") end) for i = 1, DRZ.oboz do table.insert(l, function() surowe("oboz", i) end) end
end
-- krajobrazy leśne liczą się dopiero po pierwszym wejściu do obozu
-- baza = z której bazy będzie się jeździć: obóz liczy las, karawana pustynię
function T.zadaniaLasu(l, baza)
	table.insert(l, function() wejscie("zaulek") end)
	for k in DRZ do if Sf.strefa(k) ~= Sf.strefa(baza or "oboz") then continue end for i = 1, #RZE[k] do table.insert(l, function() surowe(k, i) end) end if k ~= "oboz" then table.insert(l, function() wejscie(k) end) end end
end

local obr, W0, H0, niebo, dal, bli = nil, 0, 0, nil, nil, nil
local function przygotuj()
	local w, h = O.FW, O.FH
	if W0 == w and H0 == h then return end
	W0, H0 = w, h
	obr, niebo = buffer.create(w * h * 4), buffer.create(w * h * 4)
	O.naBuforze(niebo, w, h, function()
		-- noc jaśnieje ku dachom; przejścia barw rastrem
		local k = { c(PAL.mapac), c(PAL.mapa), c(PAL.mapaj), c(PAL.fioletc) }
		local dol = h * .52
		for y = 0, h - 1 do
			local e = min(2.999, y / dol * 3)
			local i, u = floor(e) + 1, e % 1
			O.pkt(0, y, w, 1, k[i])
			if u > .5 then local co = u > .85 and 2 or 4 for x = (y % 2) * co // 2, w - 1, co do O.pkt(x, y, 1, 1, k[i + 1]) end end
		end
		local g = Random.new(8)
		for _ = 1, w * h // 5200 do local x, y = g:NextInteger(0, w), g:NextInteger(0, floor(dol * .8)) O.pkt(x, y, 2, 2, g:NextNumber() < .3 and PAP or c(PAL.fioletj)) end
		-- księżyc z kocimi uszami
		local r = floor(min(w, h) * .06) local mx, my = floor(w * .76), floor(h * .115)
		for q = -1, 1, 2 do for i = 0, r do local v = i // 2 O.pkt(mx + q * floor(r * .58) - v // 2, my - floor(r * 1.45) + i, max(2, v), 1, cSWJ) end end
		for y = -r, r do local s = floor(math.sqrt(r * r - y * y)) O.pkt(mx - s, my + y, 2 * s, 1, cSWJ) if y > 0 then O.pkt(mx + s - y // 2, my + y, y // 2, 1, cSW) end end
	end)
	dal, bli = dalekie(floor(h * .56)), blisko(min(470, floor(h * .52)))
end
local function wkolo(s, x, y) x = -(floor(x) % SZ) while x < O.FW do O.plat(s, x, y) x += SZ end end
local JAZDA, HAM, POSTOJ, SKOK = 1.5, .8, .25, .55
T.CZAS = JAZDA + HAM + POSTOJ + SKOK
local V = 420 -- pikseli na sekundę
-- droga przejechana do chwili t: równo, potem łagodnie do zera
local function droga(t) if t < JAZDA then return V * t end local e = min(1, (t - JAZDA) / HAM) return V * JAZDA + V * HAM * (e - e * e / 2) end
-- to samo miasto i te same drzewa bierze komiks (Opowiesci.luau): paski dalekich i bliskich domów oraz pojedyncza rzecz z krainy k
function T.domy() przygotuj() return dal, bli end
function T.sztuka(k, i) return surowe(k, i) end
-- obraz ulicy w chwili t; bez celu (n = nil) samo miasto, bez taksówki. kotek(rot) daje obrazek kotka
function T.miasto(t, n, kotek)
	przygotuj()
	copy(obr, 0, niebo, 0, W0 * H0 * 4)
	O.naBuforze(obr, W0, H0, function()
		local w, h = W0, H0
		local d = n and droga(t) or 0
		local chod, jez = floor(h * .58), floor(h * .66) -- gdzie zaczyna się chodnik i jezdnia
		wkolo(dal, d * .2 + 300, chod - dal.h) wkolo(bli, d, chod - bli.h)
		O.pkt(0, chod, w, jez - chod, mie(PAL.chodnik, PAL.mrok, .45)) O.pkt(0, chod, w, 2, INK) O.pkt(0, jez - 8, w, 8, mie(PAL.gzyms, PAL.mrok, .3)) O.pkt(0, jez - 9, w, 1, INK) O.pkt(0, jez, w, 2, INK)
		for x = -(floor(d) % 64), w, 64 do O.pkt(x, chod + 2, 2, jez - chod - 11, mie(PAL.chodnikc, PAL.mrok, .62)) end
		local dj = min(h, jez + floor(h * .25))
		O.pkt(0, jez + 2, w, dj - jez - 2, mie(PAL.asfalt, PAL.mrok, .5))
		for x = -(floor(d) % 128), w, 128 do O.pkt(x, jez + (dj - jez) * 2 // 3, 66, 5, mie(PAL.krem, PAL.mrok, .25)) end
		-- drobinki asfaltu
		for i = 0, 40 do O.pkt((i * 97 - floor(d)) % (w + 8) - 4, jez + 8 + i * 53 % max(1, dj - jez - 14), 5, 1, mie(PAL.asfaltc, PAL.mrok, .7)) end
		O.pkt(0, dj, w, 2, INK) O.pkt(0, dj + 2, w, 7, mie(PAL.gzyms, PAL.mrok, .3)) O.pkt(0, dj + 9, w, h - dj - 9, mie(PAL.chodnik, PAL.mrok, .58))
		for x = -(floor(d) % 64), w, 64 do O.pkt(x, dj + 9, 2, h - dj - 9, mie(PAL.chodnikc, PAL.mrok, .72)) end
		local L = lampa()
		-- plama światła pod lampą
		for x = -(floor(d) % 384) - 384, w, 384 do
			for r = 0, 13 do local s = floor(46 * math.sqrt(1 - ((r - 7) / 7.5) ^ 2)) for q = -s + r % 2, s, 2 do O.pkt(x + 236 + q, jez - 26 + r, 1, 1, cSW) end end
			O.plat(L, x + 200, jez - 12 - L.h)
		end
		if not n then return end
		local cx, ty = floor(w * .4), jez + floor((dj - jez) * .36)
		local k = n == "zaulek" and n or rodzaj(n) or "kanal"
		local s = k ~= "" and (RZE[k] or k == "zaulek") and n ~= "proba" and wejscie(k) or nil
		local konc = droga(JAZDA + HAM)
		local wx, wy = cx + 240 + floor(konc - d), jez - 22
		local function znak()
			if DRZ[k] then
				-- miasto się kończy, zaczyna się las (albo pustynia): dwa rzędy drzew, z tyłu ciemniejsze
				local dz = Sf.strefa(n) == 3 and "karawan" or "oboz"
				if not T.noc or T.noc.k ~= dz then T.noc = { k = dz } end
				for r = 0, 1 do for i = 0, 13 do
					local x, z = wx - 250 + r * 34 + i * 68, (i * 3 + r) % DRZ[dz] + 1
					if x < w + 80 then local q = T.noc[r * 8 + z] or zabarw(surowe(dz, z), PAL.mrok, r == 0 and .62 or .4) T.noc[r * 8 + z] = q O.plat(q, x + q.ox, chod + 6 + r * 12 + i % 2 * 4 + q.oy) end
				end end
			end
			if s then
				O.plat(s, wx + s.ox, wy + s.oy)
				-- wnętrze włazu: górne ścianki klocków są zawsze jaśniejsze, więc ciemność domalowuje się osobno
				if k == "kanal" then for r = -13, 13 do local q = floor(31 * math.sqrt(1 - (r / 14) ^ 2)) O.pkt(wx - q, wy - 7 + r, 2 * q, 1, INK) end end
			else local q = T.drog or Ms.drogowskaz() T.drog = q O.plat(q, wx + q.ox, wy + q.oy) end
		end
		znak()
		-- taksówka: podskakuje na nierównościach, przy hamowaniu przysiada
		local jedzie = t < JAZDA + HAM
		local a = taxi(jedzie and floor(d / 16) % 2 or 0)
		local by = jedzie and (floor(d / 34) % 3 == 0 and 1 or 0) or 0
		for r = 0, 16 do local sz = floor(98 * math.sqrt(1 - ((r - 8) / 9) ^ 2)) O.pkt(cx - sz, ty - 4 + r, 2 * sz, 1, mie(PAL.asfaltc, PAL.mrokc, .75)) end
		-- światła na jezdni
		for i = 0, 110, 2 do local q = 4 + i // 8 for r = -q, q do if (i // 2 + r) % 3 == 0 then O.pkt(cx + 92 + i, ty - 6 + r, 1, 1, cSW) end end end
		O.plat(a, cx + a.ox, ty + a.oy + by)
		if jedzie then for i = 0, 3 do local e = (t * 2.2 + i / 4) % 1 local r = floor(3 + e * 7) O.wz(cx - 100 - floor(e * 70) - r, ty - 12 - floor(e * 18) - r, 2 * r, 2 * r, function(q, y) return (q - r + .5) ^ 2 + (y - r + .5) ^ 2 < r * r and (q + y) % 2 == 0 and PAP or nil end) end end
		-- kotek wyskakuje i leci do wejścia
		local e = (t - JAZDA - HAM - POSTOJ) / SKOK
		if e > 0 and e < 1 and kotek then
			local q = kotek(135)
			if q then O.plat(q, floor(cx + 10 + (wx - cx - 10) * e) + q.ox, floor(ty - 30 + (wy - 4 - ty + 30) * e - sin(e * pi) * 78) + q.oy) end
		end
	end)
	return obr
end
-- ---------- bieg leśną ścieżką z obozu do krainy ----------
-- niebo = od góry do ziemi, sl = słońce albo księżyc, dal i sr = barwa oddalenia, tr i trc = trawa, sc i scc = ścieżka, py = to, co lata w powietrzu
local SCEN = {
	las1 = { niebo = { PAL.nieb, PAL.niebj, PAL.tlomag, PAL.krem }, sl = PAL.blyskj, dal = mie(PAL.niebj, PAL.l1lakac, .5), sr = PAL.tlomag, tr = PAL.l1laka, trc = PAL.l1lakac, sc = PAL.piasek, scc = PAL.piasekc, py = { PAL.papier, PAL.zloto } },
	las2 = { niebo = { PAL.l2woda, PAL.l2wodaj, PAL.l2skorj, PAL.l2sluz }, sl = PAL.l2sluz, dal = mie(PAL.l2wodaj, PAL.l2liscc, .5), sr = PAL.l2wodaj, tr = PAL.l2trawa, trc = PAL.l2trawac, sc = PAL.l2bloto, scc = PAL.l2blotoc, py = { PAL.l2sluz, PAL.zielj } },
	las3 = { niebo = { PAL.mapac, PAL.l3sw, PAL.l3swj, PAL.l3trawc }, sl = PAL.l3lampa, dal = mie(PAL.l3swj, PAL.l3sw, .45), sr = PAL.l3swj, tr = PAL.l3trawc, trc = PAL.l3dabj, sc = PAL.l3igly, scc = PAL.l3iglyc, py = { PAL.l3lampa, PAL.l3smuga } },
	las4 = { niebo = { PAL.mapac, PAL.mapaj, PAL.l4las, PAL.l4kap }, sl = PAL.l4blask, dal = mie(PAL.l4las, PAL.l4kap, .5), sr = PAL.l4las, tr = PAL.l4zie, trc = PAL.l4ziec, sc = PAL.l4sci, scc = PAL.l4las, py = { PAL.l4blask, PAL.l4blaskf } },
	las5 = { niebo = { PAL.fioletc, PAL.l5lis, PAL.l5lisj, PAL.l5kwiat }, sl = PAL.blyskj, dal = mie(PAL.l5lisj, PAL.l5sciolc, .6), sr = PAL.l5kwiat, tr = PAL.l5sciol, trc = PAL.l5sciolc, sc = PAL.l5sciez, scc = PAL.l5ziemc, py = { PAL.l5lisj, PAL.l5zlo } },
}
-- brama krainy: dwa słupy w jej stylu, ciemne wnętrze i belka, pod którą wisi tabliczka z nazwą
function bramaLasu(k)
	local o = R.model(45, 1)
	o:box(0, 1.6, 0, 6.2, .3, 5.6, PAL.tusz)
	if k == "las1" then
		for q = -1, 1, 2 do o:box(q * 3.5, 0, 0, .9, .9, 6, PAL.wieko) o:box(q * 3.5, 0, 6, 1.2, 1.2, .3, PAL.skrzynia) o:box(q * 4.8, .4, 0, 1.5, 1.5, 2.2, PAL.l1siano) o:box(q * 4.8, .4, .9, 1.7, 1.7, .4, PAL.czerc) for i = 0, 2 do o:box(q * (6.2 + i * 1.1), .6, 0, .3, .3, 1.7, PAL.wieko) end o:box(q * 7.2, .4, .9, 3.2, .2, .4, PAL.skrzynia) end
		o:box(0, 0, 5.2, 8.4, .8, .8, PAL.skrzynia) for i = -3, 3 do o:box(i * 1.1, -.3, 5.9, .7, .7, .9 + i % 2 * .4, i % 2 == 0 and PAL.l1siano or PAL.zloto) end
	elseif k == "las2" then
		for q = -1, 1, 2 do for i = 0, 6 do o:box(q * (3.7 - i * i * .05 + i % 2 * .16), 0, i * .9, 1.2 - i * .07, 1.1, 1, PAL.l2kora) end o:box(q * 4.4, .2, 0, 1.6, 1.8, .6, PAL.l2kora) o:box(q * 5.8, -.4, 0, 1.8, 1.8, 1.2, PAL.l2liscc) end
		o:box(0, 0, 5.7, 5.4, 1, .9, PAL.l2kora) for i = -4, 4 do o:box(i * .7, -.3, 5.6 - 1.4 - i * i % 3 * .5, .3, .3, 1.6 + i * i % 3 * .5, i % 2 == 0 and PAL.l2lisc or PAL.l2sluz) end wal(o, -2, .2, 6.4, 3.4, 1, PAL.l2lisc) wal(o, 2.2, .2, 6.4, 3, .8, PAL.l2liscc)
	elseif k == "las3" then
		for q = -1, 1, 2 do o:box(q * 3.6, 0, 0, 1.4, 1.3, 6.4, PAL.l3kora) o:box(q * 4.1, -.2, 0, 1.6, 1.4, .8, PAL.l3kora) swierk(o, q * 6, .6, 5, 3.4, PAL.l3swj, PAL.l3sw, PAL.l3kora) o:box(q * 3.6, -1, 3.2, .8, .7, .9, PAL.l3lampa) o:box(q * 3.6, -1, 4.1, 1.1, 1, .3, PAL.latarnia) end
		o:box(0, 0, 5.6, 6.4, 1, .9, PAL.l3kora) wal(o, 0, .2, 6.4, 5, 1.1, PAL.l3dab) wal(o, .4, .2, 7.4, 3, .8, PAL.l3dabj) for i = -2, 2 do o:at(i * 1.2, -.3, 5.6, 0, 1, 0, i % 2 * 40 + 160):box(0, 0, 0, .24, .24, 1.1, PAL.krem) end
	elseif k == "las4" then
		grzyb(o, -4, .2, 5.6, 4.4, PAL.l4trz, PAL.l4kap, PAL.l4blaskf) grzyb(o, 4, .2, 5, 4.6, PAL.l4trz, PAL.l4mag, PAL.papier) o:box(0, .2, 5, 6, .6, .6, PAL.l4trz)
		for q = -1, 1, 2 do krysztal(o, q * 5.9, -.6, 1.8, PAL.l4blask, q * -14) end for i = -2, 2 do o:box(i * 1.1, 0, 5 - .8 - i % 2 * .5, .16, .16, .9 + i % 2 * .5, PAL.l4trz) o:box(i * 1.1, 0, 3.9 - i % 2 * .5, .44, .44, .44, PAL.l4blask) end
	else
		for q = -1, 1, 2 do for i = 0, 6 do o:box(q * (4 - i * i * .06), i % 2 * .2, i * .95, 1.6 - i * .1, 1.4, 1.05, PAL.l5kora) end o:at(q * 4.4, 0, 0, 0, 1, 0, q * 58):box(0, 0, 0, .9, .9, 2.4, PAL.l5koraj) o:box(q * 6.4, 0, 0, 1.6, 1.1, 3.4, PAL.l5kam) o:box(q * 6.4, -.58, 1.2, .7, .06, .6, PAL.l5zlo) for i = -1, 1 do o:box(q * 6.4 + i * .42, -.58, 2.1 - abs(i) * .15, .26, .06, .34, PAL.l5zlo) end end
		o:box(0, 0, 6, 5.6, 1.1, 1, PAL.l5kora) wal(o, -1.8, .2, 6.8, 4.4, 1.2, PAL.l5lis) wal(o, 1.9, .2, 6.8, 4, 1, PAL.l5lisj) wal(o, 0, .2, 7.8, 3.4, 1, PAL.l5lisj)
	end
	return R.duszek(o, { prog = .4 })
end
-- pustynia: otoczenie, niebo i bramy krain są w ich plikach (pole OTOCZ), a karawany w Woz.luau
if Sf.pustynia then
	local Las, dom = require(script.Parent.Las), require(script.Parent.Woz).OTOCZ
	local function dodaj(n, q)
		RZE[n], DRZ[n], NIS[n], BARWA[n], BRAMY[n] = q.rz, q.drz, q.nis, q.barwa, q.brama
		SCEN[n] = { niebo = q.niebo, sl = q.sl, dal = c(q.dal), sr = q.sr, tr = q.tr, trc = q.trc, sc = q.sc, scc = q.scc, py = q.py }
	end
	dodaj("karawan", dom)
	for _, n in Las.N do if Sf.strefa(n) == 3 then dodaj(n, Las.L[n].OTOCZ or dom) end end
end
local cSKA, cSKC = c(PAL.skalaj), c(PAL.skala)
local function szes(k) return ("%02x%02x%02x"):format(bit32.band(k, 255), bit32.extract(k, 8, 8), bit32.extract(k, 16, 8)) end
local lasy = {} -- pasy krajobrazu tylko dla ostatniej krainy
-- lista kawałków pracy: brakujące rzeczy, a potem niebo i cztery pasy; robi się je po jednym na klatkę, zanim kotek dobiegnie do lasu
function T.przygotujLas(n)
	przygotuj()
	local k = SCEN[n] and n or Sf.pustynia and "karawan" or "las1"
	if lasy.k == k and lasy.w == W0 and lasy.h == H0 then return {} end
	lasy = { k = k, w = W0, h = H0, g = {} }
	local S, w, h, l, me = SCEN[k], W0, H0, {}, lasy
	local chod = floor(h * .58)
	for i = 1, #RZE[k] do if not (SUR[k] and SUR[k][i]) then table.insert(l, function() surowe(k, i) end) end end
	table.insert(l, function() wejscie(k) end)
	-- rząd drzew albo krzaków na całej długości pasa
	local function rzad(g, wys, od, ile, k0, k1, gleb, f)
		local x, ost = 0, 0
		while x < SZ do
			local i = g:NextInteger(od, od + ile - 1) if i == ost and ile > 1 then i = od + (i - od + 1) % ile end ost = i
			local s = f(i)
			local X, Y = x + s.ox, wys - g:NextInteger(0, gleb) + s.oy
			O.plat(s, X, Y) O.plat(s, X + SZ, Y) if X + s.w > SZ then O.plat(s, X - SZ, Y) end
			x += g:NextInteger(k0, k1)
		end
	end
	table.insert(l, function()
		me.niebo = buffer.create(w * h * 4)
		O.naBuforze(me.niebo, w, h, function()
			local q = {} for i, p in S.niebo do q[i] = c(p) end
			for y = 0, h - 1 do
				local e = min(2.999, y / chod * 3)
				local i, u = floor(e) + 1, e % 1
				O.pkt(0, y, w, 1, q[i])
				if u > .35 then local co = u > .8 and 2 or 4 for x = (y % 2) * co // 2, w - 1, co do O.pkt(x, y, 1, 1, q[i + 1]) end end
			end
			local r, mx, my = floor(min(w, h) * .075), floor(w * .74), floor(h * .15)
			for y = -r, r do local s = floor(math.sqrt(r * r - y * y)) O.pkt(mx - s, my + y, 2 * s, 1, c(S.sl)) end
			for y = -r - 9, r + 9 do local s = floor(math.sqrt((r + 9) ^ 2 - y * y)) for x = -s + (y % 2), s, 2 do if x * x + y * y > r * r then O.pkt(mx + x, my + y, 1, 1, c(S.sl)) end end end
			local g = Random.new(5)
			if k == "las1" then
				-- chmury
				for i = 0, 6 do local x, y = g:NextInteger(0, w), g:NextInteger(floor(h * .06), floor(h * .3)) for j, q in { { 4, 30 }, { -6, 58 }, { 3, 92 }, { -4, 70 } } do O.pkt(x + q[1] - q[2] // 2, y + j * 7 - 7, q[2], 7, PAP) end end
			elseif k ~= "las5" and not BRAMY[k] or k == "karawan" then for _ = 1, w * h // 9000 do O.pkt(g:NextInteger(0, w), g:NextInteger(0, floor(chod * .7)), 2, 2, c(S.py[g:NextInteger(1, 2)])) end end
		end)
	end)
	table.insert(l, function()
		-- daleki las: same sylwetki
		local hh = 270
		me.dal = pasek(SZ, hh, function()
			local kol = szes(S.dal)
			local got = {}
			-- na pustyni w oddali falują wydmy z piramidą; gdzie indziej widać sylwetki drzew
			if k == "karawan" or Sf.strefa(k) == 3 then
				local grz = mie(kol, S.sr, .35)
				for i, a in { SZ * .22, SZ * .7 } do local h = i == 1 and 150 or 104 for r = 0, h do local s = floor((h - r) * 1.15) local y = hh - 60 - r O.pkt(floor(a) - s, y, s, 1, S.dal) O.pkt(floor(a), y, s, 1, grz) end end
				for x = 0, SZ - 1, 2 do
					local v = x / SZ * 2 * math.pi
					local h = 74 + 22 * math.sin(v * 3 + 1) + 13 * math.abs(math.sin(v * 5)) + 7 * math.sin(v * 8 + 2)
					h = floor(h / 2) * 2
					O.pkt(x, hh - h, 2, h, S.dal) O.pkt(x, hh - h, 2, 4, grz)
				end
				return
			end
			rzad(Random.new(3), hh - 40, 1, DRZ[k], 34, 62, 26, function(i) got[i] = got[i] or zabarw(SUR[k][i], kol, 1) return got[i] end)
			O.pkt(0, hh - 46, SZ, 46, S.dal)
		end)
	end)
	table.insert(l, function()
		local hh = 236
		me.sr = pasek(SZ, hh, function()
			local got = {}
			local pu = k == "karawan" or Sf.strefa(k) == 3 -- na pustyni skały stoją rzadziej, widać wydmy
			rzad(Random.new(9), hh - 6, 1, DRZ[k], pu and 150 or 66, pu and 330 or 112, 8, function(i) got[i] = got[i] or zabarw(SUR[k][i], S.sr, .42) return got[i] end)
			O.pkt(0, hh - 8, SZ, 8, mie(S.trc, S.sr, .42))
		end)
	end)
	table.insert(l, function() me.bli = pasek(SZ, 236, function() rzad(Random.new(14), 222, 1, #RZE[k], 118, 190, 10, function(i) return SUR[k][i] end) end) end)
	table.insert(l, function() me.prz = pasek(SZ, 120, function() local got = {} rzad(Random.new(6), 104, #RZE[k] - NIS[k] + 1, NIS[k], 170, 340, 6, function(i) got[i] = got[i] or zabarw(SUR[k][i], szes(mie(S.trc, PAL.mrokc, .5)), .72) return got[i] end) end) end)
	me.l = l
	return l
end
local BIEG, ZWOL, SKRET = 1.8, .5, .75
T.CZASL = BIEG + ZWOL + SKRET
local BIEGW, ZWOLW, DRZW, SKRETW = 2, .75, .35, .8 -- to samo dla wozu: jedzie, hamuje, otwiera drzwi, kotek biegnie do bramy
T.CZASW = BIEGW + ZWOLW + DRZW + SKRETW
local VL = 400
local function drogaL(t, woz) local B, Z = woz and BIEGW or BIEG, woz and ZWOLW or ZWOL if t < B then return VL * t end local e = min(1, (t - B) / Z) return VL * B + VL * Z * (e - e * e / 2) end
-- tabliczka z nazwą, wisi na dwóch sznurkach
local function tabliczka(t, x, y)
	local k = O.FH < 515 and 2 or 3
	local w, h = O.dlN(t, k) + 26, 9 * k + 13
	x -= w // 2
	for _, q in { x + 14, x + w - 16 } do O.pkt(q - 1, y - 12, 4, 14, INK) O.pkt(q, y - 12, 2, 14, c(PAL.skoraj)) end
	O.owal(x, y, w, h, 5, INK) O.owal(x + 2, y + 2, w - 4, h - 4, 3, function(_, r) return r < 2 and c(PAL.karton) or r % 9 == 7 and c(PAL.pien) or c(PAL.skrzynia) end)
	O.napisSr(t, x + w // 2, y + h // 2, PAP, k)
end
-- obraz ścieżki w chwili t (0 = zanim kotek wbiegnie, po T.CZASL już go nie ma); kotek(rot) daje obrazek kotka, nazwa = tabliczka na bramie; woz(t, d, x, y, jedzie, drzwi) = kotek jedzie karawaną (wtedy do T.CZASW)
function T.las(t, n, kotek, nazwa, woz)
	for _, f in T.przygotujLas(n) do f() end
	if lasy.l and lasy.l[1] and not lasy.prz then for _, f in lasy.l do f() end end
	local me = lasy
	local k = me.k
	local S = SCEN[k]
	copy(obr, 0, me.niebo, 0, W0 * H0 * 4)
	O.naBuforze(obr, W0, H0, function()
		local w, h = W0, H0
		local d = drogaL(max(0, t), woz)
		local chod, od = floor(h * .58), floor(h * .665)
		local dj = min(h, od + floor(h * .17))
		wkolo(me.dal, d * .14 + 200, chod + 8 - me.dal.h) wkolo(me.sr, d * .42 + 700, chod + 6 - me.sr.h)
		-- trawa i ścieżka
		O.pkt(0, chod + 4, w, h - chod - 4, c(S.tr)) O.pkt(0, chod + 4, w, 3, c(S.trc))
		O.pkt(0, od, w, dj - od, c(S.sc)) O.pkt(0, od - 2, w, 2, INK) O.pkt(0, od, w, 5, c(S.scc)) O.pkt(0, dj, w, 2, INK)
		for i = 0, 46 do
			local x = (i * 97 - floor(d)) % (w + 24) - 12
			local y = od + 9 + i * 53 % max(1, dj - od - 16)
			O.pkt(x, y, 6 + i % 3 * 3, 2, c(S.scc))
			-- kępki trawy po obu stronach
			local ty = i % 2 == 0 and chod + 12 + i * 31 % max(1, od - chod - 18) or dj + 8 + i * 37 % max(1, h - dj - 6)
			O.pkt(x, ty, 2, 4, c(S.trc)) O.pkt(x + 3, ty - 2, 2, 6, c(S.trc)) O.pkt(x + 6, ty, 2, 4, c(S.trc))
			if i % 3 == 0 then
				-- kwiatek
				local k1 = c(S.py[i // 3 % 2 + 1])
				O.pkt(x + 13, ty - 6, 2, 10, c(S.trc)) O.pkt(x + 9, ty - 11, 10, 8, INK) O.pkt(x + 11, ty - 13, 6, 12, INK) O.pkt(x + 11, ty - 11, 6, 8, k1) O.pkt(x + 10, ty - 9, 8, 4, k1) O.pkt(x + 13, ty - 8, 2, 2, INK)
			elseif i % 7 == 1 then O.pkt(x, y + 3, 11, 5, INK) O.pkt(x + 1, y + 1, 8, 6, INK) O.pkt(x + 2, y + 2, 6, 3, cSKA) O.pkt(x + 1, y + 4, 9, 3, cSKC) end -- kamyk
			-- ząbki trawy zachodzą na ścieżkę
			local z = (i * 41 - floor(d)) % (w + 24) - 12
			local sz = 9 + i * 7 % 12
			O.pkt(z - 2, od - 1, sz + 4, 4, INK) O.pkt(z, od - 4, sz, 5, c(S.tr))
			O.pkt(sz * 9 + z, dj - 3, sz + 4, 4, INK) O.pkt(sz * 9 + z + 2, dj - 1, sz, 5, c(S.tr))
		end
		wkolo(me.bli, d, od - 4 - me.bli.h + 14)
		local cx, ty = floor(w * (woz and .27 or .4)), od + floor((dj - od) * .62)
		local konc = drogaL(woz and BIEGW + ZWOLW or BIEG + ZWOL, woz)
		local wx, wy = cx + (woz and 390 or 210) + floor(konc - d), od + 2
		local b = wejscie(woz and not SCEN[n] and (n == "zaulek" and n or rodzaj(n)) or k) -- karawana wozi też z powrotem do lasu i do miasta
		if wx + b.ox < w then
			O.pkt(wx - 62, wy - 34, 124, 34, INK) O.plat(b, wx + b.ox, wy + b.oy)
			-- wydeptane przejście od ścieżki do bramy
			for r = -5, 9 do O.pkt(wx - 46 + abs(r), wy + r, 92 - 2 * abs(r), 1, c(r < -2 and S.scc or S.sc)) end
			if nazwa then tabliczka(nazwa, wx, wy - 118) end
		end
		if woz then woz(t, d, cx, ty, t > 0 and t < BIEGW + ZWOLW, math.clamp((t - BIEGW - ZWOLW) / DRZW, 0, 1)) end
		-- kotek: wbiega z lewej, biegnie, na końcu skręca w bramę i znika w ciemności; z wozu wyskakuje dopiero po otwarciu drzwi
		if t > (woz and BIEGW + ZWOLW + DRZW * .7 or 0) and kotek then
			local e = woz and math.clamp((t - BIEGW - ZWOLW - DRZW * .7) / SKRETW, 0, 1) or math.clamp((t - BIEG - ZWOL * .55) / (SKRET + ZWOL * .25), 0, 1)
			local x0 = woz and cx or cx - floor((cx + 50) * (1 - min(1, t / .75)) ^ 2)
			local x, y, rot = x0 + (wx - x0) * (1 - (1 - e) ^ 2), ty + (wy - 6 - ty) * e * e, 135
			if e > 0 then local a, v = 2 * (1 - e) * (wx - x0) / R.KX, 2 * e * (wy - 6 - ty) / R.KY rot = math.deg(math.atan2(a + v, v - a)) end
			if e < 1 then
				for r = -5, 5 do local s = floor(17 * math.sqrt(1 - (r / 6) ^ 2)) O.pkt(floor(x) - s, floor(y) + r, 2 * s, 1, c(S.scc)) end
				local q = kotek(rot)
				if q then if e > .7 then q = zabarw(q, PAL.tusz, min(1, (e - .7) / .26)) end O.plat(q, floor(x) + q.ox, floor(y) + q.oy) end
				-- kurz spod łap
				if e < .5 then for i = 0, 3 do local u = (t * 2.6 + i / 4) % 1 local r = floor(2 + u * 6) O.wz(floor(x) - 16 - floor(u * 54) - r, floor(y) - 2 - floor(u * 12) - r, 2 * r, 2 * r, function(a, v) return (a - r + .5) ^ 2 + (v - r + .5) ^ 2 < r * r and (a + v) % 2 == 0 and (u < .6 or a % 2 == 0) and PAP or nil end) end end
			end
		end
		-- pyłki, świetliki, zarodniki albo liście
		for i = 0, 33 do
			local v = .6 + i % 4 * .25
			local x = (i * 149 - d * v - t * 22) % (w + 20) - 10
			local y = (i * 83 + t * (k == "las5" and 60 or 14) * (1 + i % 3 * .4) + sin(t * 2 + i) * 9) % (h * .8)
			local m = k == "las5" and 5 or i % 3 == 0 and 3 or 2
			O.pkt(floor(x), floor(y), m, k == "las5" and 3 or m, c(S.py[i % 2 + 1]))
		end
		wkolo(me.prz, d * 1.4, h + 26 - me.prz.h)
	end)
	return obr
end
-- otoczenie krainy jako tło przejścia między jej poziomami
local kr = {}
function T.zaKolem(n)
	przygotuj()
	local k = rodzaj(n)
	if not k then return T.miasto(0) end
	if kr.k ~= k or kr.w ~= W0 or kr.h ~= H0 then kr = { k = k, w = W0, h = H0, b = buffer.create(W0 * H0 * 4) } T.kraina(DRZ[k] and k or k .. "1", kr.b, W0, H0) end
	return kr.b
end
return T
