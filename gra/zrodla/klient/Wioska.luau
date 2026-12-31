--!native
--!optimize 2
-- Wioska: baza strefy średniowiecznej. Kto gdzie stoi i co mówi, wygląd kotów, świecące wrota, śmigła wiatraka, kury, kaczki, świnka, dymy z kominów i plac treningowy.
-- To, co stoi na stałe (chaty, kuźnia, kram, studnia, namioty kotów, wanna w stogu), jest namalowane na planszy: narzedzia/las/mapa_wioska.py. Okna, rozmowy i podróże prowadzi Miejsca.luau tak samo jak w obozie.
local PAL = require(script.Parent.Paleta)
local R, O, Ms = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Miasto)
local Qu, Ob = require(script.Parent.Questy), require(script.Parent.Oboz)
local MO = require(script.Parent.Rzeczy).model
local floor, max, min, abs, sin, cos, pi, sqrt = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi, math.sqrt
local Wi = {}
local c = O.c
local INK, PAP = R.INK, R.PAP
local G, kot = nil, nil -- kot, dzwiek, kostka (to samo, co dostają Miejsca)
local P = nil -- z Samouczka: wrogowie i kulka(x, y)

-- ---------- miejsca ----------
Wi.START = { -30.4, -8.6 }
Wi.PORTAL = { -26, -7.4 }
Wi.WROTA = { -36, -8 } -- świecąca brama, którą przyleciały koty: tędy wraca się do innych stref
Wi.SZLAK = { { 10, 18.4 }, { 10, 33 } } -- pod bramę z ostrokołu i dalej drogą
Wi.POWROT = { 10, 25.4, 10, 16.4 }
Wi.CWICZ = { 31, -17 }
Wi.DZIAD = { x = -5.9, y = -4.6, z = .86, rot = 72, st = { -7.2, -7.4 }, wz = 5.3 }
Wi.BAZA = { ogn = { 0, -4 }, lada = { -6.4, 10 }, brama = { x0 = 4.6, x1 = 15.4, y0 = 17, y1 = 19 } }
Wi.taxi = false
local PLAC, KULKI = { 32.4, -17, 9 }, { { 28.8, -12 }, { 37, -15.4 }, { 30.4, -22.4 } }
O.mgla.wioska = { kol = 28, wier = 21, bok = 4, odk = {}, krok = { O.STOP, O.STOP, O.STOP, O.STOP, O.STOP } }

-- ---------- koty ----------
local function fut(n) return { a = PAL[n], p = PAL[n .. "p"], b = PAL[n .. "b"] } end
function MO.mlotk(w) w:m(0, 0, -3, 1.3, 1.3, 11, PAL.srdre) w:m(0, 0, 7, 6.4, 3, 3.2, PAL.srzel) w:m(3.4, 0, 7.4, .9, 3.4, 2.4, PAL.srzelj) w:m(-3.4, 0, 7.4, .9, 3.4, 2.4, PAL.srzelj) end
function MO.widly(w) w:m(0, 0, -8, 1.1, 1.1, 21, PAL.srdrej) w:m(0, 0, 12.4, 5, 1, 1, PAL.srzel) for i = -1, 1 do w:m(i * 2, 0, 13, .8, .8, 4.6, PAL.srzelj) end end
function MO.halabarda(w) w:m(0, 0, -8, 1.2, 1.2, 24, PAL.srdre) w:m(0, 0, 16, 1, 1, 4.4, PAL.srzelj) w:m(2.1, 0, 11.6, 3.2, .8, 5, PAL.srzelj) w:m(3.9, 0, 12.4, .8, .8, 3.4, PAL.papier) w:m(-1.7, 0, 13, 2, .8, 1.4, PAL.srzel) w:m(0, 0, 10.4, 1.9, 1.9, 1.4, PAL.srher) end
function MO.wiadro(w) w:m(0, -1, -5, 4.4, 4.4, 4.6, PAL.srdrej) w:m(0, -1, -4, 4.8, 4.8, .8, PAL.srzel) w:m(0, -1, -1.4, 4.8, 4.8, .8, PAL.srzel) w:m(0, -1, -.6, 3.4, 3.4, .3, PAL.niebj) for q = -1, 1, 2 do w:m(q * 2, -1, -.4, .5, .5, 2, PAL.srzelc) end w:m(0, -1, 1.4, 4.4, .5, .5, PAL.srzelc) end
function MO.mieczyk(w) w:m(0, 0, -2, 1.1, 1.1, 3.4, PAL.srdrec) w:m(0, 0, 1.2, 4.6, 1.2, 1.1, PAL.srdre) w:m(0, 0, 2.2, 1.7, .8, 9, PAL.srdrej) w:m(0, 0, 11, .9, .8, 1.2, PAL.srdrej) end
function MO.chochla(w) w:m(0, 0, -3, 1, 1, 15, PAL.srdrej) w:m(0, -.6, 11.6, 3, 2.4, 2.4, PAL.srdre) end
-- lutnia na brzuchu: gruszkowate pudło i odgięta główka
local function lutnia(b)
	local w = b:at(.14, -.46, .16, 0, 1, 0, 24)
	for _, q in { { 4.4, 4, 6 }, { 1.6, 5, 7.2 }, { -1.6, 3, 5 } } do w:m(q[1], 0, -q[3] / 2, q[2], 2.2, q[3], PAL.srdrej) w:m(q[1], .3, -q[3] / 2 - .4, q[2] + .7, 1.6, q[3] + .8, PAL.srdrec) end
	w:m(2, -1.2, -1.2, 2.4, .3, 2.4, PAL.tusz) w:m(-6.6, -.3, -.8, 8, 1.2, 1.6, PAL.srdre) w:m(-10.8, .8, -1.1, 1.8, 3.4, 2.2, PAL.srdrec) for q = -1, 1, 2 do w:m(-10.8, 1, q * 1.7 - .3, 1, 1, .6, PAL.zloto) end
	w:m(-2.4, -1.3, -.4, 13, .2, .25, PAL.papier) w:m(-2.4, -1.3, .2, 13, .2, .25, PAL.papier)
end
local function garnek(h, k, kj) h:m(0, .2, 9.4, 15.4, 13.4, 3, k) h:m(0, .3, 12.4, 12.4, 10.6, 2.2, k) h:m(0, .3, 14.6, 7.6, 6.4, 1.2, k) h:m(0, .2, 9, 18.6, 16.6, 1, kj) h:m(0, -6.8, 10.4, 1.2, .5, 3.6, kj) end
local KO = Ms.KOTY
-- zaklinacz: wiedźmi kapelusz z klamrą, miesza w wielkim kotle
KO.w_zaklinacz = { fut = fut("czarny"), stroj = { t = PAL.srgrac, n = PAL.fioletc, b = PAL.latarnia, szal = PAL.fiolet }, prawa = { m = "lyzka" },
	tulow = function(b) b:m(0, -3, .3, 1.8, .5, 5.4, PAL.srgraj) for i = -1, 1 do b:m(i * 2.6, -3.2, 3.4 - abs(i), 1, .5, 1, PAL.zloto) end end,
	glowa = function(h) local k = h:at(0, .12, 1.12, 0, 1, 13) k:m(0, .6, 0, 19, 16, 1.1, PAL.srgrac) k:m(0, .8, 1.1, 10.8, 9.8, 3.2, PAL.srgra) k:m(0, .8, 1.1, 11.4, 10.4, 1.3, PAL.srher) k:m(0, -4.8, .9, 3, .6, 1.8, PAL.zloto) k:m(.3, 1.5, 4.3, 8, 7.2, 3, PAL.srgra) k:m(1.1, 2.6, 7.3, 5.2, 4.8, 2.6, PAL.srgra) k:m(2.6, 4, 9.4, 3, 3, 2, PAL.srgraj) k:m(-2, -2.6, 5, 1.6, .5, 1.6, PAL.blyskj) k:m(1.4, -1.4, 7.8, 1.2, .5, 1.2, PAL.blyskj) end }
-- kowal: skórzany fartuch, opaska i osmalone wąsy
KO.w_kowal = { fut = fut("bury"), stroj = { t = PAL.srtyn, n = PAL.srdrec, b = PAL.latarnia, szal = PAL.srher }, prawa = { m = "mlotk" },
	tulow = function(b) b:m(0, -3, -2.6, 7.4, .6, 8.6, PAL.skora) b:m(0, -3.4, .4, 4, .4, 2.2, PAL.buryp) for q = -1, 1, 2 do b:m(q * 2.6, -3.1, 5.6, 1.2, .5, 1.8, PAL.skora) b:m(q * 4.4, -.4, 3.4, 2.2, 3.6, 2.4, PAL.srtync) end b:m(-1, -3.8, 1, .7, .4, 3, PAL.srzelj) end,
	glowa = function(h) h:m(0, .1, 8.6, 14.9, 12.9, 1.9, PAL.srher) h:m(7.6, 3.4, 7, 1.4, 1.6, 3, PAL.srher) h:m(7.8, 4.6, 5, 1.2, 1.4, 2.6, PAL.srherc) for q = -1, 1, 2 do h:m(q * 3, -7, .6, 4.6, 1, 1.8, PAL.buryp) h:m(q * 5.4, -6.8, -.4, 1.6, .9, 1.6, PAL.buryp) end h:m(3.4, -6.7, 2.6, 2.4, .3, 1.6, PAL.srzelc) end }
-- młynarz: kiedyś był czarny, teraz jest cały w mące
KO.w_mlynarz = { fut = fut("bialy"), stroj = { t = PAL.papier, n = PAL.srtyn, b = PAL.srdre, szal = PAL.srgraj }, prawa = { m = "chochla" },
	tulow = function(b) b:m(0, -3, -1.4, 6.8, .6, 7, PAL.srtyn) b:m(0, -3.4, 1, 3.6, .4, 2.6, PAL.papier) b:m(0, -.2, -.2, 7.6, 6.4, 1, PAL.srdre) end,
	glowa = function(h) h:m(0, .3, 10, 15, 13, 1.8, PAL.srtyn) h:m(-.6, .6, 11.8, 14, 12, 2.4, PAL.papier) h:m(-3.6, 1, 13, 8, 9, 2, PAL.papier) h:m(-7, 1.4, 11, 4, 6, 2.6, PAL.papier) for q = -1, 1, 2 do h:m(q * 5.6, -6.7, 1, 2.6, .4, 2, PAL.czarny) end end }
-- strażnik bramy: garnek zamiast hełmu, tunika w dwóch barwach
KO.w_straz = { fut = fut("popiel"), stroj = { t = PAL.srher, n = PAL.srzelc, b = PAL.latarnia, szal = PAL.srzel }, prawa = { m = "halabarda" },
	tulow = function(b) b:m(1.8, -.1, -2.4, 3.8, 6.4, 9, PAL.srgra) b:m(-1.8, -.1, -2.4, 3.8, 6.4, 9, PAL.srher) b:m(0, -3.4, 1.6, 3.4, .5, 2.4, PAL.zloto) for i = -1, 1 do b:m(i * 1.3, -3.4, 4.2 + (i == 0 and .4 or 0), .9, .5, 1.2, PAL.zloto) end b:m(0, -.1, .2, 7.8, 6.6, 1, PAL.skora) end,
	glowa = function(h) garnek(h, PAL.srzel, PAL.srzelj) end }
-- przy studni: chusta w grochy i wiadro
KO.w_baba = { fut = fut("bialy"), stroj = { t = PAL.srzie, n = PAL.srgrac, b = PAL.skora, szal = PAL.srtyn }, prawa = { m = "wiadro" },
	tulow = function(b) b:m(0, 0, -3, 9.4, 7.4, 5, PAL.srgra) b:m(0, -3.6, -2.6, 5.4, .6, 7.6, PAL.papier) b:m(0, -4, -.4, 2.6, .4, 2, PAL.srherj) end,
	glowa = function(h) h:m(-3.9, -6.02, 3.3, 5, .3, 6, PAL.srsloc) h:m(0, .3, 9.6, 15.4, 13.6, 2.4, PAL.srher) h:m(0, .8, 12, 13, 11, 1.4, PAL.srher) for q = -1, 1, 2 do h:m(q * 7.5, .8, 1, 1.2, 10, 9, PAL.srher) end h:m(0, 6.8, 1, 13, 1.2, 9, PAL.srher) h:m(0, -6.4, -1.4, 4.4, 1.2, 1.8, PAL.srher) for i = 0, 3 do h:m(-5.4 + i * 3.6, -6.7, 10.2 + i % 2 * .6, 1.1, .3, 1.1, PAL.papier) end for q = -1, 1, 2 do h:m(q * 8.2, -1, 5, .3, 1.4, 1.4, PAL.papier) h:m(q * 8.2, 3, 7.4, .3, 1.4, 1.4, PAL.papier) end end }
-- wieśniak z widłami przyszedł gonić czarownice
KO.w_widly = { fut = fut("bury"), stroj = { t = PAL.srdrej, n = PAL.srzelc, b = PAL.srdrec, szal = PAL.srziec }, prawa = { m = "widly" },
	tulow = function(b) b:m(0, -.1, 0, 7.6, 6.4, .9, PAL.srslo) b:m(2.2, -3.1, -1.8, 2.4, .5, 2.4, PAL.srzie) b:m(-2, -3.1, 3, 1.8, .5, 1.8, PAL.srslo) end,
	glowa = function(h) h:m(0, .4, 10.2, 21, 19, 1, PAL.srsloc) h:m(0, .4, 11.2, 13, 11.6, 2, PAL.srslo) h:m(0, .5, 13.2, 9, 8, 1.6, PAL.srsloc) h:m(0, .4, 11.2, 13.4, 12, .8, PAL.srher) for i = 0, 4 do h:m(-9 + i * 4.4, -8.8 + i % 2, 9.6, 1, 1, 1.2, PAL.srslo) end end }
-- minstrel z lutnią i czapką z piórem
KO.w_bard = { fut = fut("popiel"), stroj = { t = PAL.srher, n = PAL.srgra, b = PAL.srdrec, szal = PAL.zlotoc }, tulow = function(b) b:m(2, 0, -.2, 3.6, 6.3, 7, PAL.srgra) lutnia(b) end,
	glowa = function(h) h:m(0, .2, 9.8, 15.6, 13.6, 1.6, PAL.srherc) h:m(1, .6, 11.4, 14, 12, 1.8, PAL.srher) h:m(3, 1, 13.2, 9, 8.6, 1.2, PAL.srher) h:m(7.4, 2, 11, 1, 3, 4.6, PAL.papier) h:m(8, 4, 14.6, 1, 3, 3.4, PAL.papier) h:m(8.2, 6, 17, .9, 2.4, 1.6, PAL.srgraj) end }
-- w dybach: pasiasta koszula i szlafmyca, bardzo zadowolony
KO.w_dyby = { fut = fut("czarny"), stroj = { t = PAL.papier, n = PAL.srzel, b = PAL.srzelc, szal = PAL.srzel }, tulow = function(b) for i = 0, 3 do b:m(0, 0, .2 + i * 1.8, 7.2, 6, .8, PAL.srzelc) end end,
	glowa = function(h) h:m(0, .2, 9.8, 15.2, 13.2, 1.8, PAL.papier) h:m(.6, .6, 11.6, 12, 10.4, 2, PAL.srgraj) h:m(2.6, 1, 13.6, 8.4, 7.6, 1.8, PAL.srgraj) h:m(6, 1.4, 14.2, 4.6, 5, 1.8, PAL.srgraj) h:m(8.8, 1.6, 12, 2.6, 3, 3, PAL.srgraj) h:m(9.2, 1.6, 9.8, 2.8, 2.8, 2.6, PAL.papier) end }
KO.w_ryby = { fut = KO.o_ryby.fut, stroj = { t = PAL.srzie, n = PAL.srdrec, b = PAL.zielc, szal = PAL.srslo }, prawa = { m = "wedka" }, tulow = KO.o_ryby.tulow,
	glowa = function(h) h:m(0, .3, 9.6, 15.2, 13.2, 2, PAL.srziec) h:m(0, .8, 11.6, 13, 11.6, 1.8, PAL.srziec) h:m(0, 5.4, 6, 14.6, 4, 7, PAL.srziec) h:m(0, 7.6, 10, 5, 3.4, 3, PAL.srzie) h:m(3.4, -6.4, .4, 5, .5, .6, PAL.srslo) end }
-- harcerz z obozu ma już zbroję z rondli
KO.w_skaut = { fut = KO.o_skaut.fut, stroj = { t = PAL.srzel, n = PAL.zielc, b = PAL.srzelc, szal = PAL.czer }, prawa = { m = "patyk" },
	tulow = function(b) b:m(0, -3, 1, 5.6, .6, 5.6, PAL.srzelj) b:m(0, -3.4, 2.4, 3, .5, 3, PAL.srzel) b:m(0, -3.7, 3.4, 1, .4, 1, PAL.srzelc) for q = -1, 1, 2 do b:m(q * 4.4, -.4, 4, 2.6, 4, 2.6, PAL.srzelj) end end, glowa = KO.o_skaut.glowa }
-- kociak w wiadrze na głowie jest rycerzem
KO.w_maly = { fut = KO.o_maly.fut, stroj = { t = PAL.srgra, n = PAL.srdre, b = PAL.buryp, szal = PAL.srher }, prawa = { m = "mieczyk" }, tulow = function(b) b:m(0, 3.6, -3, 8.6, .8, 9.6, PAL.srher) b:m(0, -3.1, 1.6, 2.4, .5, 2.4, PAL.zloto) end,
	glowa = function(h) h:m(0, .2, 8.8, 15.6, 13.6, 4.4, PAL.srdrej) h:m(0, .2, 13.2, 14, 12, .8, PAL.srdre) h:m(0, .2, 9.4, 16.2, 14.2, 1, PAL.srzel) h:m(0, .2, 12.2, 16, 14, .9, PAL.srzel) h:m(0, -5, 13.8, 1, 1, 4, PAL.srher) h:m(0, -3.6, 15.6, 1, 2.4, 2.4, PAL.srherj) end }

-- ---------- obrazki rzeczy ruchomych ----------
local function raz(f) local l = {} return function(...) local k = table.concat({ ... }, " ") if not l[k] then l[k] = f(...) end return l[k] end end
-- wrota: krąg z głazów z runami, w środku wir; f = 0..7 kręci się w kółko
local wrota = raz(function(f)
	local o = R.model(0, 1)
	local zs, ro = 3.9, 3.25
	for q = -1, 1, 2 do o:box(q * 2.5, 0, 0, 2.2, 2, .9, PAL.srkamc) o:box(q * 2.7, 0, .9, 1.6, 1.6, .6, PAL.srkam) end
	-- wir
	for i = -7, 7 do local z = i * .4 local w = 2 * sqrt(max(0, 2.95 ^ 2 - z * z)) if w > .3 then o:box(0, .3, zs + z - .2, w, .2, .42, PAL.chaosc) end end
	for j = 0, 9 do for i = 0, 2 do
		local r = 2.6 - j * .25
		local a = i * 2 * pi / 3 - f * pi / 12 + j * .36
		local s = .95 - j * .055
		o:box(cos(a) * r, .1 - j * .015, zs + sin(a) * r - s / 2, s, .2, s, j < 3 and PAL.chaos or j < 6 and PAL.fioletj or j < 8 and PAL.chaosj or PAL.papier)
	end end
	o:box(0, -.12, zs - .45, .9, .2, .9, PAL.papier) o:box(0, -.12, zs - .3, 1.3, .16, .6, PAL.papier)
	-- głazy; dwa u góry oderwały się i wiszą w powietrzu
	for i = 0, 15 do
		local a = i * pi / 8 + pi / 16
		local od = (i == 2 or i == 5) and .55 + .16 * sin(f * pi / 4 + i) or i == 3 and .28 or 0
		local w = o:at(cos(a) * (ro + od), 0, zs + sin(a) * (ro + od), 0, 1, 0, 90 - a * 180 / pi + (i == 5 and 14 or 0))
		w:box(0, 0, -.5, 1.36, 1.3 + i % 2 * .2, 1.05 + i % 3 * .12, ({ PAL.srkam, PAL.srkamj, PAL.srkamc })[i % 3 + 1])
		if i % 2 == 0 then w:box(0, -.76, -.18, .5, .12, .5, (i / 2 + f) % 8 < 3 and PAL.papier or PAL.chaosj) w:box(0, -.76, .3, .16, .12, .3, PAL.chaosj) end
		if i % 5 == 1 then w:box(.2, 0, .55, .9, 1.1, .16, PAL.srzie) end
	end
	-- okruchy krążą wokół
	for i = 0, 4 do local a = i * 1.257 + f * pi / 20 o:box(cos(a) * 4.5, sin(a) * .6, zs + sin(a) * 3.9 - .2, .34, .34, .34, i % 2 == 0 and PAL.srkamj or PAL.chaosj) end
	return R.duszek(o, { prog = .5 })
end)
-- śmigła wiatraka (oś na wysokości 5.6 modelu); f = 0..11 to ćwierć obrotu
local smigla = raz(function(f)
	local o = R.model(0, 1)
	for i = 0, 3 do
		local a = o:at(0, 0, 5.6, 0, 1, 0, i * 90 + f * 7.5)
		a:box(0, 0, 0, .26, .26, 5.2, PAL.srdre)
		a:box(.62, .06, 1.2, 1.1, .08, 3.8, PAL.srtyn) for z = 0, 4 do a:box(.6, -.04, 1.2 + z * .92, 1.24, .1, .14, PAL.srdrej) end a:box(1.2, -.04, 1.2, .12, .1, 3.8, PAL.srdrej) a:box(.62, 0, 4.5, 1.1, .1, .5, PAL.srher)
	end
	o:box(0, -.2, 5.2, .8, .5, .8, PAL.srdrec) o:box(0, -.5, 5.4, .4, .2, .4, PAL.zloto)
	return R.duszek(o, { prog = .5, cien = false })
end)
-- kura; f: 0 stoi, 1 dziobie, 2-3 biegnie, 4-5 trzepocze
local KUR = { { PAL.papier, PAL.srtync }, { PAL.srdrej, PAL.srdre }, { PAL.srslo, PAL.srsloc } }
local kura = raz(function(r, f, n)
	local o = R.model(r * 45, 1)
	local a, b = KUR[n][1], KUR[n][2]
	for q = -1, 1, 2 do o:m(q * 1.4, f == 2 and q * 1.2 or f == 3 and -q * 1.2 or 0, 0, .7, .7, 2.4, PAL.zlotoc) o:m(q * 1.4, (f == 2 and q * 1.2 or f == 3 and -q * 1.2 or 0) - .6, 0, 1, 1.6, .5, PAL.zlotoc) end
	o:m(0, .4, 2.2, 4.4, 6, 3.6, a) o:m(0, .4, 2.8, 5.2, 4.6, 2.4, a) o:m(0, 3.8, 4.4, 2.6, 2, 2.8, b) o:m(0, 4.6, 6, 1.6, 1.4, 2, b)
	for q = -1, 1, 2 do if f >= 4 then o:m(q * 4.2, .4, f == 4 and 5 or 2.6, 3.4, 3.4, .9, b) else o:m(q * 2.8, .6, 3, .8, 3.4, 2.2, b) end end
	local y, z = f == 1 and -4.6 or -2.8, f == 1 and 1.6 or 6
	o:m(0, y + 1, z - 1.6 + (f == 1 and 1.8 or 0), 2.2, 2.2, 2.6, a) o:m(0, y, z, 2.6, 2.4, 2.4, a) o:m(0, y - 1.7, z + .6, 1, 1.4, .8, PAL.zloto) o:m(0, y, z + 2.4, .8, 1.8, 1.1, PAL.srher) o:m(0, y - 1.4, z - .4, .8, .6, .9, PAL.srher) for q = -1, 1, 2 do o:m(q * 1.3, y - .5, z + 1.2, .3, .7, .7, PAL.tusz) end
	return R.duszek(o, { prog = .5 })
end)
local kaczka = raz(function(r, f)
	local o = R.model(r * 45, 1)
	local a = f % 2 * .3
	o:m(0, .4, a, 4.6, 6.4, 2.4, PAL.srkam) o:m(0, -.2, a + 1, 5.2, 4.6, 1.8, PAL.srkamj) o:m(0, 3.8, a + 1.6, 2.4, 1.8, 1.8, PAL.srkamc) o:m(0, -2.6, a + 1.6, 2.4, 2, 2.6, PAL.papier) o:m(0, -2.9, a + 3.8, 2.8, 2.8, 2.6, PAL.srziec) o:m(0, -5, a + 4.2, 2, 1.8, .8, PAL.zloto) for q = -1, 1, 2 do o:m(q * 1.45, -3.6, a + 5, .3, .7, .7, PAL.papier) end
	for i = 0, 1 do o:m(0, -1 + i * 6 + f % 2, -.2, 7.4 - i * 2, .5, .3, PAL.papier) end
	return R.duszek(o, { prog = .5, cien = false })
end)
-- świnka w hełmie, z peleryną; f: 0-1 oddycha, 2 zamyka oczy, 3 chrumka
local swinka = raz(function(r, f)
	local o = R.model(r * 22.5, 1.5)
	local a, b, d = PAL.srsad, PAL.srherj, f % 2 == 1 and .25 or 0
	for q = -1, 1, 2 do o:m(q * 2.2, -3, 0, 1.6, 1.6, 2, b) o:m(q * 2.2, 3, 0, 1.6, 1.6, 2, b) end
	o:m(0, 0, 1.6, 6.6, 9.4, 5 + d, a) o:m(0, 0, 2.2, 7.4, 8, 3.8 + d, a) o:m(0, 1, 6.4 + d, 7, 6.4, .6, PAL.srgra) for q = -1, 1, 2 do o:m(q * 3.8, 1, 3, .5, 6, 3.8, PAL.srgra) o:m(q * 4, 1, 3, .4, 6, .8, PAL.zloto) end
	o:m(0, 5, 4.4, .8, 1, .8, b) o:m(.8, 5.6, 5, .8, .8, .8, b)
	o:m(0, -5.4, 2.6 + d, 5.4, 3.6, 4.6, a) o:m(0, -7.4, 3 + d + (f == 3 and .4 or 0), 2.8, 1, 2, b) for q = -1, 1, 2 do o:m(q * .7, -8, 3.6 + d, .6, .3, .8, PAL.tusz) o:m(q * 1.9, -7.3, 5.4 + d, .7, .3, f == 2 and .3 or .9, PAL.tusz) o:m(q * 2.6, -5, 6.6 + d, 1.4, 1, 1.4, b) end
	if f == 3 then o:m(0, -7.5, 2.2, 1.6, .6, .8, PAL.srherc) end
	o:m(0, -5, 7 + d, 4.4, 3.6, 1.2, PAL.srzel) o:m(0, -5, 8.2 + d, 3, 2.6, .8, PAL.srzel) o:m(0, -5, 6.9 + d, 5.2, 4.4, .5, PAL.srzelj) o:m(0, -4.6, 9 + d, .8, 2.4, 1.4, PAL.srher)
	return R.duszek(o, { prog = .5 })
end)

-- ---------- co stoi w wiosce ----------
local SWX, SWY = 27.6, .8
Wi.OB = {
	{ id = "w_stash", x = -21.8, y = -12.6, z = 0, st = { -19.8, -13.6 }, tab = "STASH", ik = "karton", kol = PAL.karton, wz = 2.4, okno = "skryt", karton = true, stoi = true, blok = true },
	{ id = "w_sklep", kot = "sklep", x = -6.4, y = 12.35, z = 0, rot = 28, st = { -6.4, 7.2 }, tab = "SHOPKEEPER", ik = "zl", kol = PAL.guzik, wz = 3.7, sklep = "sklep", mowi = { "Same dumpster,\neight hundred years fresher.", "They pay with turnips here.\nI do not take turnips.", "Swords are very in this century.\nBuy two." } },
	{ id = "w_zaklinacz", kot = "w_zaklinacz", x = -12.1, y = -9, z = 1.75, rot = 40, st = { -8, -8.6 }, siedzi = true, miesza = true, tab = "ENCHANTER", ik = "czar", kol = PAL.fiolet, wz = 5.2, sklep = "zaklinacz", mowi = { "They wanted to burn me.\nThen they tried the soup.", "Finally, a cauldron my size.\nThis century gets me.", "Eye of newt? No.\nIt is mostly tuna." } },
	{ id = "w_brama", x = 10, y = 21.6, z = 4.5, st = { 10, 18 }, szyld = { 5.8, 14.2, 4.5, 6.5 }, okno = "mapa" },
	{ id = "w_quest", kot = "quest", x = 5, y = 14.8, z = 0, rot = 40, st = { 4.8, 12.2 }, tab = "QUESTS", ik = "zadanie", kol = PAL.zlotoc, wz = 3.9, okno = "quest", mowi = Qu.mowi },
	{ id = "w_wrota", x = -36, y = -8, z = .3, st = { -35.6, -12.4 }, tab = "THE WAY HOME", ik = "czar", kol = PAL.chaos, wz = 8.8, okno = "mapa", rys = function(czas) return wrota(floor(czas * 10) % 8) end },
	{ id = "w_kowal", kot = "w_kowal", x = -18.6, y = 10.7, z = 0, rot = 30, st = { -16, 7.4 }, mowi = { "Horseshoes, cat shoes.\nBoth come in sets of four.", "I made a suit of armor for a cat.\nThe cat sat on it.", "Hit it while it is hot.\nThen say ow. Then hit it again." } },
	{ id = "w_mlynarz", kot = "w_mlynarz", x = -30.6, y = 2.2, z = 0, rot = 24, st = { -29, -.4 }, mowi = { "I used to be a black cat.\nThen I took this job.", "The wind does all the work.\nI do all the sneezing.", "The king taxes flour, bread\nand the smell of bread." } },
	{ id = "w_straz", kot = "w_straz", x = 15.2, y = 17, z = 0, rot = 24, st = { 13.4, 14.6 }, mowi = { "Halt! Who goes there?\n...Fine. Go there.", "This helmet is a pot.\nDinner is in the other helmet.", "Five lands past this gate.\nThe last one has a mad king in it." } },
	{ id = "w_baba", kot = "w_baba", x = 17.4, y = 3, z = 0, rot = 10, st = { 17.6, .2 }, mowi = { "You smell of the future.\nMostly tuna.", "Drop a coin, make a wish.\nThe well wishes for more coins.", "The king wears his crown\nin the bath. We all heard." } },
	{ id = "w_hydr", kot = "hydraulik", x = -20.6, y = -17.4, z = 0, rot = 36, st = { -18.4, -18.6 }, mowi = { "The bathtub flew eight hundred years.\nNot one leak. Not one!", "Landing gear: hay.\nWorked better than the brakes.", "It needs warm water and courage.\nI only have the wrench." } },
	{ id = "w_widly", kot = "w_widly", x = -5.6, y = -15.4, z = 0, rot = 74, st = { -4, -17.4 }, mowi = { "Witches! All of you!\n...Is that soup?", "I had a torch too.\nI used it to find my pitchfork.", "The angry mob is cancelled.\nIt is bath day." } },
	{ id = "w_bard", kot = "w_bard", x = .7, y = 1.9, z = .86, rot = 12, st = { 3, .4 }, siedzi = true, gra = true, mowi = { "This song has forty verses.\nAll of them about cheese.", "I sang for the king once.\nHe sentenced the lute.", "Requests? I take requests.\nI just do not play them." } },
	{ id = "w_skaut", kot = "w_skaut", x = 5.7, y = -2.3, z = .86, rot = 0, st = { 5.6, -5 }, siedzi = true, mowi = { "I made armor out of our pans.\nBreakfast will be cold.", "New badge: TIME TRAVEL.\nI was sick on the badge.", "Knights sleep outdoors too.\nThey just complain in rhyme." } },
	{ id = "w_dyby", kot = "w_dyby", x = 16.6, y = -7.3, z = .5, rot = 0, st = { 15, -10.8 }, siedzi = true, spi = true, mowi = { "Zzz... they lock it at night...\nZzz... so cozy...", "Zzz... I stole one fish...\nZzz... worth it...", "Zzz... five stars...\nZzz... great neck support..." } },
	{ id = "w_ryby", kot = "w_ryby", x = -9.4, y = -22, z = .7, rot = 0, st = { -8.8, -19.4 }, siedzi = true, mowi = { "I asked the ducks to leave.\nThey asked me first.", "Eight hundred years\nand the fish are still not biting.", "Caught a sword in here once.\nA lady wanted it back." } },
	{ id = "w_swinka", x = SWX, y = SWY, z = 0, rot = 0, st = { 24.6, -4.8 }, tab = "SIR OINKSALOT", ik = "zadanie", kol = PAL.srsad, wz = 2.6, mowi = { "*oinks politely*", "*oinks in Latin*", "*offers you half a turnip*" }, rys = function(czas) local t = czas % 7 return swinka(t < 3.4 and 1 or 2, t % 2.3 < .16 and 2 or t > 5.4 and t < 6.4 and t % .4 < .2 and 3 or floor(czas * 1.4) % 2) end },
	{ id = "w_maly", kot = "w_maly", x = 8, y = -15.4, z = 0, rot = 0, biega = { 8, -15.4, 3.6 }, k = .72, mowi = { "I am SIR FLUFFINGTON!\nThis is my bucket!", "Yield, dragon!\n...You are the dragon.", "The castle has a kitchen\nbigger than our street!" } },
}

-- ---------- napisy i lampki ----------
-- x, y = środek przedniej ściany deski, z = środek liter, wielkość pisma, barwa
local NAPISY = { { "ADVENTURE", 9.9, 21.55, 5.5, 3, PAP }, { "TRAINING", 26, -9.3, 2.55, 2, PAP }, { "SHOP", -6.45, 8.7, .74, 3, c(PAL.srher) } }
local SZN = { { -10.7, 14.3, 6.5, -12.8, 17.4, 7.2, 2 }, { 24, -7.6, 6.7, 37, -6.4, 6.7, 7 } }
function Wi.zadania(l)
	for f = 0, 7 do table.insert(l, function() Ob.ogien(f) end) table.insert(l, function() wrota(f) end) end
	for f = 0, 11 do table.insert(l, function() smigla(f) end) end
	for i = 1, #SZN do for f = 0, 5 do table.insert(l, function() Ob.lampki(30 + i, f, SZN[i]) end) end end
	for r = 0, 7 do table.insert(l, function() for f = 0, 1 do kaczka(r, f) end for n = 1, 3 do for f = 0, 3 do kura(r, f, n) end end end) end
	for f = 0, 3 do table.insert(l, function() swinka(1, f) swinka(2, f) end) end
end

-- ---------- życie bazy ----------
local g = Random.new(29)
local PLAT = {} -- płatki z jabłoni i świetliki
for i = 1, 26 do PLAT[i] = { g:NextNumber(-44, 44), g:NextNumber(-30, 26), g:NextNumber(0, 9), g:NextNumber(.7, 1.4) } end
-- kury: gdzie grzebią (środek i promień), barwa
local KURY = { { 21, 10, 3, 1 }, { 23, 8, 3, 2 }, { -11, 4, 4, 3 }, { -13.4, 2.6, 4, 1 }, { 13, 9.6, 3, 2 } }
for _, k in KURY do k.x, k.y, k.r, k.t, k.f, k.v = k[1], k[2], g:NextInteger(0, 7), g:NextNumber(0, 2), 0, 0 end
function Wi.start(x) G, kot = x, x.kot end
function Wi.gra(p) P = p end
-- co dziadek mówi w wiosce na pytanie, dokąd iść: i = numer krainy, n = jej nazwa
local DOKAD = {
	"Flags, trumpets and big cats in tin cans. Smile and duck.", "The monks there sing at night. The books sing back.", "Mind the ravens. They work for somebody.", "Something large sleeps up there on a pile of gold.\nPlease do not wake it. You are going to wake it.", "The king's own castle. He is mad, and not the fun kind.\nGrimalkin is at his table. Bring an appetite.",
}
function Wi.dokad(i, n) return `Go through the big gate and follow the road.\nIt leads to {n}.\n{DOKAD[i]}` end
local function pole(x, y) return buffer.readu8(O.kolizje, floor((y + 85) * 2) * 340 + floor((x + 85) * 2)) end
local function zajmij(x0, x1, y0, y1) for x = x0, x1, .5 do for y = y0, y1, .5 do buffer.writeu8(O.kolizje, floor((y + 85) * 2) * 340 + floor((x + 85) * 2), 1) end end end
local zajeta = false
function Wi.wszedl()
	if zajeta then return end
	zajeta = true
	-- słupy wrót stoją na planszy, której malarz ich nie widział
	zajmij(-40, -37.4, -9.4, -6.6) zajmij(-34.6, -32, -9.4, -6.6) zajmij(-37.4, -34.6, -7.6, -6.6)
end
local function kurki(dt)
	for _, k in KURY do
		k.t -= dt
		local dx, dy = k.x - kot.x, k.y - kot.y
		if dx * dx + dy * dy < 5 and not k.boi then k.boi, k.t = true, .9 k.a = math.atan2(dy, dx) + g:NextNumber(-.6, .6) G.dzwiek("g_lopot", .3, 1.8) for _ = 1, 4 do G.kostka(k.x, k.y, .6, KUR[k[4]][1], 3) end end
		if k.t <= 0 then
			k.boi = false
			local w = g:NextNumber()
			if w < .45 then k.st, k.t = "dziobie", g:NextNumber(1, 2.4) elseif w < .65 then k.st, k.t = "stoi", g:NextNumber(.6, 1.6)
			else k.st, k.t = "idzie", g:NextNumber(.6, 1.4) local X, Y = k[1] + g:NextNumber(-1, 1) * k[3], k[2] + g:NextNumber(-1, 1) * k[3] k.a = math.atan2(Y - k.y, X - k.x) end
		end
		local v = k.boi and 6 or k.st == "idzie" and 1.5 or 0
		if v > 0 then
			local X, Y = k.x + cos(k.a) * v * dt, k.y + sin(k.a) * v * dt
			if pole(X, Y) == 0 and (X - k[1]) ^ 2 + (Y - k[2]) ^ 2 < 90 then k.x, k.y = X, Y else k.a += 2 end
			k.r = floor((k.a * 180 / pi + 90) / 45 + .5) % 8
		end
	end
end
local sprawdz, isk = 0, 0
function Wi.krok(dt, czas)
	kurki(dt)
	sprawdz -= dt
	if sprawdz <= 0 and P then
		sprawdz = .6
		for _, q in KULKI do
			local jest = false
			for _, w in P.wrogowie do if w.typ == "kulka" and abs(w.dx - q[1]) + abs(w.dy - q[2]) < .1 then jest = true break end end
			if not jest then P.kulka(q[1], q[2]) end
		end
	end
	if (kot.x - PLAC[1]) ^ 2 + (kot.y - PLAC[2]) ^ 2 < PLAC[3] ^ 2 then kot.mp = min(kot.mmp, kot.mp + kot.mmp * .12 * dt) end
	-- iskry z paleniska i z wrót
	isk -= dt
	if isk <= 0 then
		isk = g:NextNumber(.12, .5)
		if (kot.x + 20) ^ 2 + (kot.y - 10) ^ 2 < 900 then G.kostka(-22.4 + g:NextNumber(-.8, .8), 13.6, 2.2, ({ PAL.ogienj, PAL.zloto, PAL.ogien })[g:NextInteger(1, 3)], 3, .16) end
		if (kot.x + 36) ^ 2 + (kot.y + 8) ^ 2 < 900 then local a = g:NextNumber(0, 6.28) G.kostka(-36 + cos(a) * 2.4, -8.6, 4 + sin(a) * 2.4, ({ PAL.chaosj, PAL.fioletj, PAL.papier })[g:NextInteger(1, 3)], 2.4, .2) end
	end
end
function Wi.duszki(dodaj, _, czas)
	dodaj(Ob.ogien(floor(czas * 9) % 8), { x = Wi.BAZA.ogn[1], y = Wi.BAZA.ogn[2] }, 0)
	for _, q in NAPISY do local s = Ob.deska(q[1], q[5], q[6]) dodaj(s, { x = q[2], y = q[3] }, q[4] - s.pol) end
	for i, q in SZN do dodaj(Ob.lampki(30 + i, floor(czas * 2.4 + i * 1.7) % 6, q), { x = q[1], y = q[2] }, 0) end
	dodaj(smigla(floor(czas * 7) % 12), { x = -35, y = 5.1 }, 4.2)
	for _, k in KURY do
		local f = k.boi and 4 + floor(czas * 14) % 2 or k.st == "idzie" and 2 + floor(czas * 8) % 2 or k.st == "dziobie" and (czas * 2.4 + k[1]) % 1 < .5 and 1 or 0
		dodaj(kura(k.r, f, k[4]), k, k.boi and .3 + abs(sin(czas * 12)) * .4 or 0)
	end
	for i = 0, 2 do local a = czas * .28 + i * .5 dodaj(kaczka(floor((a * 180 / pi + 180) / 45 + .5) % 8, floor(czas * 2 + i) % 2), { x = -8.6 + cos(a) * 3.2, y = -26.4 + sin(a) * 1.3 }, -.35) end
end
-- dym z komina: x, y, z = wylot; obłoczki z kratki jak nad ogniskiem
local DYMY = { { -35.9, 18.5, 9.6 }, { -8, 25.5, 9.6 }, { 21.1, 20.9, 9.9 }, { 36.5, 11.9, 9.8 }, { -22.5, 14.7, 9.9 } }
local function dym(ekran, czas, q, n)
	local X, Y = ekran(q[1], q[2])
	X -= O.cx Y -= O.cy + floor(q[3] * R.KZ)
	if X < -60 or X > O.FW + 40 or Y < -10 or Y > O.FH + 100 then return end
	for i = 0, 2 do
		local t = (czas * .16 + i / 3 + n * .21) % 1
		local r = floor(3 + t * 8)
		local x, y = X + floor(t * 26 + sin(t * 6 + i * 2 + n) * 4) - r, Y - floor(t * 64) - r
		O.wz(x, y, 2 * r, 2 * r, function(a, s) return (a - r + .5) ^ 2 + (s - r + .5) ^ 2 < r * r and (x + a + y + s) % 2 == 0 and (t < .4 or (x + a) % 2 == 0) and (t < .7 or (y + s) % 4 == 0) and PAP or nil end)
	end
end
local cPL, cSW, cSJ, cBA = { c(PAL.srsad), PAP }, c(PAL.zloto), c(PAL.blyskj), { c(PAL.zielj), c(PAL.fioletj) }
function Wi.napisy(ekran, czas)
	Ob.dym(ekran, czas, Wi.BAZA.ogn[1], Wi.BAZA.ogn[2])
	for i, q in DYMY do dym(ekran, czas, q, i) end
	Ob.nutki(ekran, czas, .7, 1.9)
	-- bąble nad kotłem
	local X, Y = ekran(-10.6, -10.6)
	X -= O.cx Y -= O.cy + floor(2.9 * R.KZ)
	if X > -30 and X < O.FW + 30 and Y > -10 and Y < O.FH + 60 then
		for i = 0, 4 do
			local t = (czas * .7 + i * .23) % 1
			local x, y, m = X + floor(sin(i * 2.6 + floor(czas * .7 + i * .23) * 1.7) * 12), Y - floor(t * 24), t < .8 and 5 or 7
			O.pkt(x - 1, y, m + 2, m, INK) O.pkt(x, y - 1, m, m + 2, INK) if t < .8 then O.pkt(x, y, m, m, cBA[i % 2 + 1]) O.pkt(x + 1, y + 1, 2, 2, PAP) end
		end
	end
	for i, q in PLAT do
		if i % 2 == 0 then
			-- płatki niesione wiatrem
			local t = (czas * .12 * q[4] + q[3]) % 1
			local x, y = ekran(q[1] + t * 8, q[2] - t * 3)
			x, y = floor(x - O.cx), floor(y - O.cy - (5 - t * 5) * R.KZ)
			if t > .06 and t < .94 and x > -8 and y > -4 and x < O.FW + 4 and y < O.FH + 4 then local m = floor(czas * 5 + i) % 3 O.pkt(x, y, m == 0 and 4 or 3, m == 0 and 2 or 3, cPL[i % 4 == 0 and 2 or 1]) end
		else
			local f = sin(czas * 1.7 * q[4] + q[3])
			if f > -.1 then
				local x, y = ekran(q[1] + sin(czas * .5 * q[4] + q[3]) * 1.6, q[2] + cos(czas * .37 * q[4] + q[3] * 2) * 1.4)
				x, y = floor(x - O.cx), floor(y - O.cy - (1.5 + sin(czas * .8 + i) * .7) * R.KZ)
				if x > -4 and y > -4 and x < O.FW + 4 and y < O.FH + 4 then if f > .45 then O.pkt(x - 1, y, 4, 2, cSW) O.pkt(x, y - 1, 2, 4, cSW) end O.pkt(x, y, 2, 2, cSJ) end
			end
		end
	end
end
return Wi
