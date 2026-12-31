--!native
--!optimize 2
-- Przystań: baza strefy THE UNDERWORLD. Kto gdzie siedzi i co mówi, wygląd kotów, ognisko, wir w bramie portalu, snop światła z dziury w stropie, dusze nad rzeką, lampki i plac treningowy.
-- To, co stoi na stałe (namioty, kram, łódki, brama), jest namalowane na planszy: narzedzia/las/mapa_przystan.py. Okna, rozmowy i podróże prowadzi Miejsca.luau tak samo jak w obozie.
local PAL = require(script.Parent.Paleta)
local R, O, Ms = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Miasto)
local Qu, Ob, Pi = require(script.Parent.Questy), require(script.Parent.Oboz), require(script.Parent.Pie)
local MO = require(script.Parent.Rzeczy).model
local floor, max, min, abs, sin, cos, pi = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi
local Py = {}
local c = O.c
local INK, PAP = R.INK, R.PAP
local G, kot = nil, nil -- kot, dzwiek, kostka (to samo, co dostają Miejsca)
local P = nil -- z Samouczka: wrogowie i kulka(x, y)

-- ---------- miejsca ----------
Py.START = { -28, 13 }
Py.PORTAL = { -24, 9.6 }
Py.WROTA = { -29, 22.2 } -- środek wiru, w który wskakuje kotek
Py.CWICZ = { 31, -17.6 }
Py.SZLAK = { { 12, 14.4 }, { 12, 29 } } -- pod kamiennymi kotami i dalej w głąb podziemi
Py.POWROT = { 12, 20.4, 12, 13.6 }
Py.BAZA = { ogn = { 0, -4 }, lada = { -8.4, 9.2 }, brama = { x0 = 6, x1 = 18, y0 = 15, y1 = 17 } }
Py.DZIAD = { x = -5.9, y = -4.6, z = .86, rot = 72, st = { -7.2, -7.4 }, wz = 5.3 }
local PLAC, KULKI = { 32.4, -17.6, 9 }, { { 28.8, -12.6 }, { 37, -16 }, { 30.4, -23 } }
O.mgla.przystan = { kol = 28, wier = 23, bok = 4, odk = {}, krok = { O.STOP, O.STOP, O.STOP, O.STOP, O.STOP } }

-- ---------- koty ----------
local function fut(n) return { a = PAL[n], p = PAL[n .. "p"], b = PAL[n .. "b"] } end
local DUS, DUJ, PUR, PUJ, PUC, ROG = PAL.i0dusz, PAL.i0duszj, PAL.i0pur, PAL.i0purj, PAL.i0purc, PAL.i0rog
-- kaptur: szerokie płótno wokół głowy z dwoma wybrzuszeniami na uszy
local function kaptur(h, k, kj)
	h:m(0, .6, 9.4, 15.6, 13.6, 2.4, k) h:m(0, .8, 11.8, 12, 10.4, 1.8, k) h:m(0, 6.8, 1, 15, 1.4, 10, k)
	for q = -1, 1, 2 do h:m(q * 7.6, .8, 1.4, 1.4, 12, 8.6, k) h:m(q * 4.4, .4, 12.4, 4, 4, 2.4, k) h:m(q * 7.7, -5, 1.4, 1.5, .8, 8.6, kj) end
	h:m(0, -6.7, 9.6, 14.4, .8, 1.4, kj)
end
local function rozki(h, k, z) for q = -1, 1, 2 do h:m(q * 2.6, -2, z, 2.4, 2.4, 1.6, k) h:m(q * 3.2, -2, z + 1.4, 1.7, 1.7, 1.6, k) h:m(q * 3.4, -2, z + 2.8, .9, .9, 1.2, PAL.papier) end end
function MO.widelec(w) w:m(0, 0, -2, 1.1, 1.1, 13, PAL.i0zel) w:m(0, 0, 11, 4.4, 1, 1, PAL.i0zelj) for q = -1, 1 do w:m(q * 1.7, 0, 12, .8, .8, 2.6, PAL.i0zelj) end w:m(0, -.6, 11.4, 2, 2, 5, PAL.czerj) w:m(0, -.6, 16.2, 1.2, 1.2, .8, PAL.czerc) end
function MO.wioslo(w) w:m(0, 0, -7, 1.3, 1.3, 20, PAL.i0drej) w:m(0, 0, 12, 3.6, 1, 6.4, PAL.i0plo) w:m(0, -.1, 13, 1, 1.1, 5, PAL.i0ploc) end
function MO.lupa(w) w:m(0, 0, -2, 1.3, 1.3, 5, PAL.wieko) w:m(0, 0, 3, 4.4, 1, 1, PAL.zloto) w:m(0, 0, 7, 4.4, 1, 1, PAL.zloto) for q = -1, 1, 2 do w:m(q * 2.4, 0, 3.6, 1, 1, 3.8, PAL.zloto) end w:m(0, 0, 4, 3.6, .5, 3, PAL.szybaj) end
-- lira z rogów
local function lira(b)
	local w = b:at(.1, -.48, .3, 0, 1, 0, 14)
	w:m(0, 0, -2, 6, 1.6, 2.4, ROG) w:m(0, -.2, -2.6, 3.4, 1.4, .8, PAL.i0koscc)
	for q = -1, 1, 2 do w:m(q * 3, 0, .2, 1.6, 1.4, 3.4, ROG) w:m(q * 3.6, 0, 3.2, 1.4, 1.3, 3, ROG) w:m(q * 2.8, 0, 5.8, 1.2, 1.2, 2, PAL.papier) end
	w:m(0, 0, 5, 7.4, 1, .9, PAL.zloto) for i = -1, 1 do w:m(i * 1.4, -.5, .2, .3, .3, 5, PAL.papier) end
end
local KO = Ms.KOTY
KO.y_zaklinacz = { fut = fut("czarny"), stroj = { t = PUR, n = PUC, b = PAL.zloto, szal = DUS }, tulow = function(b) b:m(0, -3, 0, 2, .5, 6, PAL.zloto) lira(b) end,
	glowa = function(h) kaptur(h, PUR, PUJ) h:m(0, -7.2, 9.2, 2.4, .8, 2.4, DUS) h:m(0, -7.5, 9.7, 1.2, .6, 1.2, DUJ) end }
-- harcerz pierwszy raz ma ogień bez zapałek: kask górnika ze świeczką i kiełbaska na widelcu
KO.y_skaut = { fut = KO.o_skaut.fut, stroj = { t = PAL.skoraj, n = PAL.i0drec, b = PAL.skora, szal = PAL.czer }, prawa = { m = "widelec" }, tulow = KO.o_skaut.tulow,
	glowa = function(h) h:m(0, .2, 9.8, 16.4, 14.6, 1, PAL.i0zelj) h:m(0, .3, 10.8, 13, 11.4, 2.6, PAL.zloto) h:m(0, .3, 13.4, 9, 7.6, 1.2, PAL.zloto) h:m(0, .3, 10.8, 2, 11.8, 3.9, PAL.zlotoc) h:m(0, -6, 11.4, 3, 1.4, 2.4, PAL.krem) h:m(0, -6.2, 13.8, 1.6, 1.2, 2.2, PAL.papier) h:m(0, -6.2, 16, 1, 1, 1.4, PAL.i0iskr) end }
-- zmarzluch, któremu było za zimno, a potem za gorąco: wreszcie w sam raz, szlafrok i ciemne okulary
KO.y_upal = { fut = KO.o_koc.fut, stroj = { t = PAL.krem, n = PAL.krem, b = PAL.roz, szal = PAL.papier }, prawa = { m = "kubek" }, tulow = function(b) for q = -1, 1, 2 do b:m(q * 1.5, -3, 1, 1.4, .5, 5, PAL.papier) end end,
	glowa = function(h) for q = -1, 1, 2 do h:m(q * 3.2, -6.9, 4, 4.4, .6, 3, PAL.tusz) h:m(q * 3.2 - .8, -7.2, 5.4, 1.2, .3, .8, PAL.szybaj) end h:m(0, -6.9, 5.8, 2.4, .5, .9, PAL.tusz) h:m(0, .3, 10, 13, 11, 1.8, PAL.papier) h:m(.4, .4, 11.8, 9.6, 8, 2.4, PAL.papier) h:m(1, .4, 14.2, 5.4, 5, 2, PAL.papier) h:m(.4, .4, 12.6, 9.9, 8.3, .7, PAL.roz) end }
KO.y_szlak = { fut = KO.o_szlak.fut, stroj = { t = PAL.pturkus, n = PAL.i0noc, b = PAL.latarnia, szal = DUS }, prawa = { m = "latarenka" }, tulow = KO.o_szlak.tulow, glowa = function(h) kaptur(h, PAL.pturkus, PAL.pturkusj) h:m(6.6, 1, 12, 1, 2.4, 5.4, PAL.papier) end }
KO.y_ryby = { fut = KO.o_ryby.fut, stroj = { t = PAL.krem, n = PAL.i0duszc, b = PUC, szal = PAL.roz }, prawa = { m = "wedka" }, tulow = KO.o_ryby.tulow, glowa = KO.o_ryby.glowa }
KO.y_gwiazdy = { fut = fut("popiel"), stroj = { t = PAL.pindygo, n = PUR, b = PAL.latarnia, szal = PAL.zloto }, prawa = { m = "lupa" }, tulow = KO.k_gwiazdy and KO.k_gwiazdy.tulow, glowa = KO.k_gwiazdy and KO.k_gwiazdy.glowa }
-- maluch przebrany za diabełka: rogi z papieru na gumce
KO.y_maly = { fut = KO.o_maly.fut, stroj = { t = PAL.czer, n = PAL.czerc, b = PAL.tusz, szal = PAL.roz }, tulow = function(b) b:m(0, 3.6, .4, 1.2, 1.6, 1.2, PAL.czer) b:m(0, 4.8, 1.4, 1.2, 1.2, 3.4, PAL.czer) b:m(0, 4.8, 4.6, 3, 1, 1, PAL.czerj) b:m(0, 4.8, 5.6, 1.4, 1, 1, PAL.czerj) end,
	glowa = function(h) h:m(0, .2, 9.7, 15, 13, .8, PAL.tusz) rozki(h, PAL.czerj, 10.3) end }
-- właściciel łódek na pomoście
KO.y_flisak = { fut = fut("bury"), stroj = { t = PAL.pindygo, n = PAL.i0lod, b = PAL.zloto, szal = PAL.krem }, prawa = { m = "wioslo" }, tulow = function(b) for i = 0, 2 do b:m(0, -3, .6 + i * 2, 5, .5, .8, PAL.krem) end end,
	glowa = function(h) h:m(0, .2, 10, 14.6, 12.8, 2, PAL.papier) h:m(0, .2, 12, 16.4, 14.6, 1.6, PAL.papier) h:m(0, .2, 9.8, 14.9, 13.1, .9, PAL.pindygo) h:m(0, -6.7, 10.8, 2.4, .6, 2, PAL.zloto) h:m(-3.3, -6.6, 3.6, 4, .6, 3.4, PAL.tusz) h:m(0, -6.4, 7, 14, .4, .8, PAL.tusz) end }

-- ---------- wir w bramie ----------
local WIR = {}
local cW = { PAL.fioletc, PAL.fiolet, PAL.fioletj, PAL.chaosj, PAL.papier }
local function wir(f)
	if WIR[f] then return WIR[f] end
	local o = R.model(0, 1)
	for i = -7, 7 do
		for j = -7, 7 do
			local d = math.sqrt(i * i + j * j)
			if d < 7.5 then
				local s = sin(math.atan2(j, i) * 2 + d * .75 - f * pi / 4)
				local k = d < 1.2 and 5 or s > .55 and 4 or s > -.05 and 3 or s > -.7 and 2 or 1
				o:box(i * .46, .1 - (7.5 - d) * .05, 3.3 + j * .46, .47, .16, .47, cW[k])
			end
		end
	end
	WIR[f] = R.duszek(o, { prog = .3 })
	return WIR[f]
end

-- ---------- co stoi w przystani ----------
Py.OB = {
	{ id = "y_wrota", x = -29, y = 22.2, z = .9, st = { -29, 18 }, tab = "PORTAL", ik = "dom", kol = PAL.fiolet, wz = 9.6, okno = "mapa", rys = function(czas) return wir(floor(czas * 8) % 8) end },
	{ id = "y_stash", x = -11.4, y = -13.4, z = 0, st = { -9.2, -14 }, tab = "STASH", ik = "karton", kol = PAL.karton, wz = 2.4, okno = "skryt", karton = true, stoi = true, blok = true },
	{ id = "y_sklep", kot = "sklep", x = -8.4, y = 11.55, z = 0, rot = 28, st = { -8.4, 6.4 }, tab = "SHOPKEEPER", ik = "zl", kol = PAL.guzik, wz = 3.7, sklep = "sklep", mowi = { "Same dumpster,\nway down under.", "The roof is a boat.\nThe boat was on sale. So is everything.", "No refunds after death.\nHouse rules." } },
	{ id = "y_zaklinacz", kot = "y_zaklinacz", x = -14.6, y = -7.2, z = .86, rot = 40, st = { -11.8, -8.6 }, siedzi = true, gra = true, tab = "ENCHANTER", ik = "czar", kol = PAL.fiolet, wz = 4, sklep = "zaklinacz", mowi = { "They say this harp opens\nany door down here. It does not.", "Seven candles, one wish.\nThe wish was more candles.", "There is an old lullaby.\nIt has three verses. One per head." } },
	{ id = "y_brama", x = 12, y = 18.9, z = 4.4, st = { 12, 16.4 }, szyld = { 8.05, 15.95, 4.4, 6.4 }, okno = "mapa" },
	{ id = "y_quest", kot = "quest", x = 5.6, y = 13, z = 0, rot = 40, st = { 5.2, 10.6 }, tab = "QUESTS", ik = "zadanie", kol = PAL.zlotoc, wz = 3.9, okno = "quest", mowi = Qu.mowi },
	{ id = "y_skaut", kot = "y_skaut", x = -3.6, y = -.2, z = .86, rot = 45, st = { -5.6, -1.8 }, siedzi = true, mowi = { "Free fire. Everywhere.\nI cried a little.", "New badge: WENT UNDERGROUND.\nIt glows in the dark!", "You can toast a sausage\non the floor. I checked." } },
	{ id = "y_upal", kot = "y_upal", x = 5.7, y = -2.3, z = .86, rot = 0, st = { 5.6, -5 }, siedzi = true, mowi = { "The forest: too cold.\nThe desert: too hot.\nThis? Perfect.", "Everyone said I would end up here.\nThey never said it was this cozy.", "Do not tell the others,\nbut I am moving in." } },
	{ id = "y_szlak", kot = "y_szlak", x = 17.4, y = 13.4, z = 0, rot = 24, st = { 15.4, 12 }, mowi = { "Five lands down.\nThe road is easy: always down.", "The stone cats at the gate\nnever blink. We held a contest.", "At the very bottom there is a gate.\nSomething with three heads guards it." } },
	{ id = "y_ryby", kot = "y_ryby", x = -16.8, y = -20.8, z = .5, rot = 0, st = { -16.2, -18.4 }, siedzi = true, mowi = { "Caught a ghost fish.\nIt went right through the pan.", "The river glows.\nI am not drinking it. Again.", "Shhh. They are already dead,\nbut they still spook." } },
	{ id = "y_flisak", kot = "y_flisak", x = -21.6, y = -31.6, z = 0, rot = 40, st = { -21.8, -28.8 }, mowi = { "Rides to the other side: free.\nRides back: sold out.", "Three boats, two oars, one captain.\nWe take turns.", "I name my boats after cats I miss.\nThis one is called DINNER." } },
	{ id = "y_spioch", kot = "o_spioch", x = -14.8, y = -28.6, z = .2, rot = 45, st = { -20.4, -29.2 }, siedzi = true, spi = true, mowi = { "Zzz... row, row...", "Zzz... rest in peace...\nfinally... rest...", "Zzz... five more lives..." } },
	{ id = "y_gwiazdy", kot = "y_gwiazdy", x = 9.8, y = 3.2, z = 0, rot = 20, st = { 9.2, .8 }, mowi = { "One star fits in that hole.\nI named it Gary.", "The light comes from far away.\nFrom home, I think.", "I watered the tree.\nIt is the bravest tree I know." } },
	{ id = "y_maly", kot = "y_maly", x = 9, y = -13, z = 0, rot = 0, biega = { 9, -13, 3.3 }, k = .72, mowi = { "I'm a demon! Bleh!", "The horns are paper.\nDon't tell anyone!", "Can we keep the three-headed dog?\nPlease please please?" } },
}

-- ---------- obrazki ----------
local NAPISY = { { "ADVENTURE", 11.9, 19, 5.42, 3, PAP }, { "TRAINING", 26, -9.2, 2.55, 2, PAP }, { "SHOP", -8.45, 8.04, .63, 3, c(PAL.czerj) } }
local SZN = { { -16.4, 15.4, 6.9, -12.5, 13.3, 6.4, 3 }, { -4.3, 13.3, 6.4, .6, 15.4, 5.1, 3 }, { -14.8, 3.6, 6.9, -12.5, 10, 5.9, 4 }, { 20.6, 12, 6.9, 16.8, 19.2, 9.2, 4 }, { 24, -7.6, 6.7, 37, -6.8, 6.7, 7 } }
-- ognisko z dorzuconą garścią żaru z podziemi: czerwień, róż i żółć
local OGI = {}
local function ogien(f)
	if OGI[f] then return OGI[f] end
	local o, fa = R.model(0, 1), f * pi / 4
	for i = 0, 4 do local a = i * 72 + 20 o:at(cos(math.rad(a)) * .95, sin(math.rad(a)) * .95, 0, a + 90, 1, 38):box(0, 0, 0, .34, .34, 1.7, PAL.i0drec) end
	for i = 0, 5 do
		local a = i * pi / 3 + .3
		local h = 11 + 4 * sin(fa * (i % 2 + 1) + i * 2.1)
		local x, y, u = cos(a) * 7.4, sin(a) * 7.4, 1.4 * sin(fa + i)
		o:m(x, y, .6, 5, 5, h * .5, PAL.i0lawc) o:m(x * .84 + u * .5, y * .84, .6 + h * .5, 3.6, 3.6, h * .36, PAL.i0law) o:m(x * .7 + u, y * .7, .6 + h * .86, 2, 2, h * .26, PAL.i0lawj)
	end
	for i = 0, 2 do
		local a = i * pi * 2 / 3 + .9
		local h = 22 + 5 * sin(fa * (i % 2 + 1) + i * 1.7)
		local x, y, u = cos(a) * 2.6, sin(a) * 2.6, 1.8 * sin(fa * 2 + i * 2)
		o:m(x, y, 2, 6, 6, h * .42, PAL.i0law) o:m(x + u * .5, y, 2 + h * .42, 4.6, 4.6, h * .3, PAL.i0lawj) o:m(x + u, y, 2 + h * .72, 2.8, 2.8, h * .2, PAL.i0iskr) o:m(x + u * 1.5, y, 2 + h * .92, 1.4, 1.4, h * .14, PAL.blyskj)
	end
	o:m(-1, -4.6, 1.4, 5, 4, 8 + 2 * sin(fa * 2), PAL.i0iskr) o:m(-1, -5.6, 1.4, 2.6, 3, 5 + sin(fa * 2), PAL.blyskj)
	OGI[f] = R.duszek(o, { prog = .55 })
	return OGI[f]
end
-- dusza nad rzeką: mały duszek kotka, f = 0..3
local DUSZ = {}
local function dusza(f)
	if DUSZ[f] then return DUSZ[f] end
	local o = R.model(30, 1.4)
	Pi.kr(o, 0, 0, 3, 7, 5, DUJ) o:m(0, 0, 8, 5, 5, 1, DUJ) for q = -1, 1, 2 do o:m(q * 2, 0, 8.6, 1.6, 1.4, 1.8, DUJ) o:m(q * 1.4, -3.5, 5, 1, .5, 1.6, PAL.tusz) end
	for i = 0, 2 do o:m(sin(f * pi / 2 + i) * .9, .6 + i * .9, 2 - i * 1.3, 4.6 - i * 1.3, 4 - i, 1.6, i == 0 and DUJ or DUS) end
	DUSZ[f] = R.duszek(o, { prog = .5 })
	return DUSZ[f]
end
function Py.zadania(l)
	for f = 0, 7 do table.insert(l, function() ogien(f) end) table.insert(l, function() wir(f) end) end
	for f = 0, 3 do table.insert(l, function() dusza(f) end) end
	for i = 1, #SZN do for f = 0, 5 do table.insert(l, function() Ob.lampki(40 + i, f, SZN[i]) end) end end
end

-- ---------- życie bazy ----------
local g = Random.new(66)
local DUCHY = {} -- gdzie krążą dusze: miejsce, faza, tempo, zasięg
for i, q in { { -34, -6 }, { -31, -17 }, { -11, -31 }, { 0, -30 }, { 10, -29 } } do DUCHY[i] = { q[1], q[2], g:NextNumber(0, 6), g:NextNumber(.3, .5), g:NextNumber(1.6, 2.6) } end
local PYL = {} -- drobinki w snopie światła
for i = 1, 18 do PYL[i] = { g:NextNumber(-1, 1), g:NextNumber(0, 1), g:NextNumber(.03, .07), g:NextInteger(0, 1) } end
function Py.start(x) G, kot = x, x.kot end
function Py.gra(p) P = p end
-- co dziadek mówi w przystani na pytanie, dokąd iść: i = numer krainy podziemi, n = jej nazwa
local DOKAD = {
	"Everybody pays the ferryman. Bring small change.", "Hot iron, hot floor, hot temper. Do not lean on anything.", "They froze it because it was too hot. Demons are like that.", "Free rides, free games. Nothing there is free.", "The gate home. And the dog that guards it.\nIt was a good dog once. Remember that.",
}
function Py.dokad(i, n) return `Walk between the stone cats and keep going down.\nIt leads to {n}.\n{DOKAD[i]}` end
-- Obraz.luau (bezPasa) zostawia za brzegiem tylko wodę w słońcu (znak 5), a w rzece jest też woda w cieniu skał i łódek (znak 7) i lilie: wszystko poniżej brzegu wraca tu na planszę
local gotowa = nil
function Py.wszedl()
	local p = O.wczytajPlansze("przystan")
	if not p or p == gotowa then return end
	gotowa = p
	local zn, wy, kol, lut, ma = p.znak, p.wys, p.kol, p.lut, p.mapa
	for i = p.w * 300, p.w * (p.h - 200) - 1 do local t = buffer.readu8(wy, i) if buffer.readu8(zn, i) == 7 or t > 5 and t < 14 then buffer.writeu32(ma, i * 4, buffer.readu32(lut, buffer.readu8(kol, i) * 4)) end end
end
local sprawdz = 0
function Py.krok(dt)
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
	-- iskry z wiru
	if (kot.x - Py.WROTA[1]) ^ 2 + (kot.y - Py.WROTA[2]) ^ 2 < 500 and g:NextNumber() < dt * 6 then local a = g:NextNumber(0, 2 * pi) G.kostka(Py.WROTA[1] + cos(a) * 3, Py.WROTA[2] - .6, 4 + sin(a) * 3, g:NextNumber() < .5 and PAL.chaosj or PAL.fioletj, 2) end
end
function Py.duszki(dodaj, _, czas)
	dodaj(ogien(floor(czas * 9) % 8), { x = Py.BAZA.ogn[1], y = Py.BAZA.ogn[2] }, 0)
	for _, q in NAPISY do local s = Ob.deska(q[1], q[5], q[6]) dodaj(s, { x = q[2], y = q[3] }, q[4] - s.pol) end
	for i, q in SZN do dodaj(Ob.lampki(40 + i, floor(czas * 2.4 + i * 1.7) % 6, q), { x = q[1], y = q[2] }, 0) end
	for i, q in DUCHY do dodaj(dusza(floor(czas * 3 + i) % 4), { x = q[1] + sin(czas * q[4] + q[3]) * q[5], y = q[2] + cos(czas * q[4] * .8 + q[3]) * q[5] * .7 }, .5 + sin(czas * 1.3 + i) * .25) end
end
-- snop światła z dziury w stropie: ukośne smugi z krótkich kresek, u góry gęstsze; x, y = środek plamy, sz = połowa szerokości w pikselach, wys = jak wysoko sięga
local SNOP = nil
local function snop(sz, wys)
	local w, h = 2 * sz + floor(wys * .36) + 2, wys
	local s = { col = buffer.create(w * h * 4), z = buffer.create(w * h), w = w, h = h, ox = -sz, oy = -wys }
	local k = c(PAL.krem)
	for y = 0, h - 1, 2 do
		local u = y / h -- 0 u góry
		local x0, sze = floor((1 - u) * wys * .36), floor(sz * (1.2 + u * .8))
		local lewy = x0 + sz - sze // 2
		for q, p in { { 0, .16 }, { .24, .2 }, { .52, .12 }, { .7, .24 } } do
			local a, b = floor(sze * p[1]), floor(sze * (p[1] + p[2]))
			-- im niżej, tym rzadsze kreski
			if u < .45 or (y // 2 + q) % (u < .75 and 2 or 3) == 0 then
				local kr = (y // 2 * 5 + q * 3) % 7
				for x = a + kr, b - 1, 9 do for i = x, min(b - 1, x + (u < .5 and 5 or 3)) do local X = lewy + i if X >= 0 and X < w then buffer.writeu32(s.col, (y * w + X) * 4, k) end end end
			end
		end
	end
	return s
end
local cPY = { c(PAL.blyskj), c(PAL.papier) }
local function swiatlo(ekran, czas, x, y, sz, wys)
	local X, Y = ekran(x, y)
	X = floor(X - O.cx) Y = floor(Y - O.cy)
	if X < -sz - 80 or X > O.FW + sz or Y < 0 or Y - wys > O.FH then return end
	SNOP = SNOP or snop(sz, wys)
	local s = SNOP
	O.plat(s, X + s.ox, Y + s.oy)
	for i, q in PYL do
		local t = (q[2] + czas * q[3]) % 1
		O.pkt(X + floor(q[1] * sz * .7 + (1 - t) * wys * .36 + sin(czas * .8 + i) * 4), Y - floor((1 - t) * wys), 2, 2, cPY[q[4] + 1])
	end
end
function Py.napisy(ekran, czas)
	swiatlo(ekran, czas, 15.8, 3.6, 72, 300)
	Ob.dym(ekran, czas, Py.BAZA.ogn[1], Py.BAZA.ogn[2])
	Ob.nutki(ekran, czas, -14.6, -7.2)
end
return Py
