--!native
--!optimize 2
-- Ruiny: baza strefy Azteków i Majów. Kto gdzie siedzi i co mówi, wygląd kotów, świecące wrota Grimalkina, ogień, lampiony, motyle i plac treningowy na boisku.
-- To, co stoi na stałe (piramida, targ, ołtarz, brama, cenote, boisko), jest namalowane na planszy: narzedzia/las/mapa_ruiny.py. Okna, rozmowy i podróże prowadzi Miejsca.luau tak samo jak w obozie.
local PAL = require(script.Parent.Paleta)
local R, O, Ms = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Miasto)
local Qu, Ob = require(script.Parent.Questy), require(script.Parent.Oboz)
local MO = require(script.Parent.Rzeczy).model
local floor, max, min, abs, sin, cos, pi = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi
local Ru = {}
local c = O.c
local INK, PAP = R.INK, R.PAP
local G, kot = nil, nil -- kot, dzwiek, kostka (to samo, co dostają Miejsca)
local P = nil -- z Samouczka: wrogowie i kulka(x, y)

-- ---------- miejsca ----------
Ru.START = { -24.8, -15.6 }
Ru.PORTAL = { -19.4, -13.2 }
Ru.WROTA = { -26, -6.8 } -- świecące wrota: kotek podbiega od y - 3 i wskakuje w sam środek
Ru.CWICZ = { 27, -15.4 }
Ru.SZLAK = { { 18, 12.4 }, { 18, 27 } } -- pod bramą i dalej w puszczę
Ru.POWROT = { 18, 18.6, 18, 11.6 }
Ru.BAZA = { ogn = { 0, -4 }, lada = { 3.6, 8.6 }, brama = { x0 = 14, x1 = 22, y0 = 12, y1 = 13.6 } }
Ru.taxi = false
local PLAC, KULKI = { 31, -17, 9 }, { { 26.6, -12.4 }, { 35.6, -14.6 }, { 29.4, -22.6 } }
O.mgla.ruiny = { kol = 28, wier = 21, bok = 4, odk = {}, krok = { O.STOP, O.STOP, O.STOP, O.STOP, O.STOP } }

-- ---------- koty ----------
local function fut(n) return { a = PAL[n], p = PAL[n .. "p"], b = PAL[n .. "b"] } end
-- opaska z piórami: n piór w wachlarzu, h = najdłuższe
local function piora(hd, op, n, h, kol)
	hd:m(0, .1, 9, 15.2, 13.2, 2, op) hd:m(0, -6.8, 9.2, 3, .6, 1.8, PAL.zloto)
	for i = 1, n do local a = (i - (n + 1) / 2) * 17 hd:at(0, .12, .98, 0, 1, 0, a):m(0, 0, 0, 2.3, 1, h - abs(a) * .05, kol[i % #kol + 1]) hd:at(0, .1, .98, 0, 1, 0, a):m(0, 0, h - 1.8 - abs(a) * .05, 1.3, 1.2, 1.4, PAL.zloto) end
end
-- poncho w pasy
local function poncho(b, k) b:m(0, .3, -.6, 10.8, 7.2, 7, k[1]) for i = 0, 2 do b:m(0, .3, .1 + i * 2.2, 11.1, 7.5, .9, k[i % 2 + 2]) end for q = -4, 4, 2 do b:m(q, -3.4, -1.5, .8, .4, 1.2, k[3]) end end
function MO.kolba(w) w:m(0, 0, -2, 1.1, 1.1, 11, PAL.pien) w:m(0, 0, 8, 2.8, 2.8, 6, PAL.zloto) w:m(0, -1.3, 9, 2.2, .5, 1, PAL.zlotoc) w:m(0, -1.3, 11.4, 2.2, .5, 1, PAL.zlotoc) w:m(0, 0, 7.2, 3.4, 3.4, 1.4, PAL.aztlisj) end
function MO.maczeta(w) w:m(0, 0, -2, 1.3, 1.6, 4, PAL.pien) w:m(0, 0, 2, 1, 2.8, 1, PAL.zlotoc) w:m(0, 0, 3, .7, 2.4, 9, PAL.szaryj) w:m(0, .5, 12, .7, 1.6, 1.6, PAL.papier) end
function MO.kakao(w) w:m(0, -1, -.6, 3.4, 3.4, 3.8, PAL.aztglin) w:m(0, -1, .8, 3.7, 3.7, .8, PAL.aztjad) w:m(0, -1, 3.2, 2.6, 2.6, .3, PAL.skora) w:m(.4, -1, 3.4, 1.2, 1.2, 1, PAL.papier) end
-- okaryna w kształcie ptaka
local function okaryna(b) local w = b:at(0, -.52, .34) w:m(0, 0, 0, 5.4, 2.6, 3, PAL.aztglin) w:m(0, 0, 3, 2.4, 2, 1.2, PAL.aztglin) w:m(3.4, 0, .6, 2, 1.4, 1.4, PAL.aztkuk) w:m(-3.2, 0, 1, 2, 1.4, 2.4, PAL.aztjad) for q = -1, 1 do w:m(q * 1.4, -1.4, 1.2, .7, .3, .7, PAL.tusz) end end
local KO = Ms.KOTY
KO.r_zaklinacz = { fut = fut("czarny"), stroj = { t = PAL.aztjadc, n = PAL.aztcync, b = PAL.zlotoc, szal = PAL.aztkuk }, tulow = function(b) b:m(0, -3, 0, 2, .5, 6, PAL.zloto) for q = -1, 1, 2 do b:m(q * 3, -2.9, 1, 1, .5, 4, PAL.aztjadj) end okaryna(b) end, glowa = function(h) piora(h, PAL.aztcyn, 7, 11, { PAL.aztjad, PAL.aztjadj, PAL.aztlis }) end }
KO.r_skaut = { fut = KO.o_skaut.fut, stroj = KO.o_skaut.stroj, prawa = { m = "kolba" }, tulow = KO.o_skaut.tulow, glowa = function(h) KO.o_skaut.glowa(h) h:at(.6, .2, 1.16, 0, 1, 0, 18):m(0, 0, 0, 1.8, .8, 7, PAL.aztjad) h:at(.72, .2, 1.1, 0, 1, 0, 34):m(0, 0, 0, 1.6, .8, 5.4, PAL.aztroz) end }
-- zmarzluch: raz mu za zimno, raz za gorąco, a koc z dziurą na głowę jest w sam raz
KO.r_koc = { fut = KO.o_koc.fut, stroj = { t = PAL.aztroz, n = PAL.krem, b = PAL.skora, szal = PAL.aztkuk }, prawa = { m = "kakao" }, tulow = function(b) poncho(b, { PAL.aztcyn, PAL.aztkuk, PAL.krem, PAL.aztjad }) end,
	glowa = function(h) h:m(0, .3, 10.2, 21, 19, 1, PAL.krem) h:m(0, .3, 11.2, 20, 18, .7, PAL.aztkuk) h:m(0, .3, 11.2, 10.6, 9.4, 3.4, PAL.krem) h:m(0, .3, 11.6, 11, 9.8, 1.2, PAL.aztcyn) h:m(0, .3, 14.6, 6, 5.4, 1, PAL.aztkuk) for i = -3, 3 do h:m(i * 3, -9.4, 9.4, 1, .6, 1.2, i % 2 == 0 and PAL.aztcyn or PAL.aztjad) end end }
KO.r_szlak = { fut = KO.o_szlak.fut, stroj = { t = PAL.aztlis, n = PAL.buryp, b = PAL.skora, szal = PAL.aztcyn }, prawa = { m = "maczeta" }, tulow = KO.o_szlak.tulow, glowa = function(h) h:m(0, .1, 10.2, 18, 16.4, 1.2, PAL.skoraj) h:m(0, .2, 11.4, 12, 10.6, 3.6, PAL.skoraj) h:m(0, .2, 11.4, 12.4, 11, 1.2, PAL.aztcync) h:m(-6.2, 1, 12, 1, 2.4, 6, PAL.aztjad) h:m(-5.6, 2.8, 12, 1, 2, 4.6, PAL.aztjadj) h:m(5, -5, 11.2, 2.2, 1, 2.2, PAL.aztroz) end }
KO.r_ryby = { fut = KO.o_ryby.fut, stroj = { t = PAL.krem, n = PAL.niebc, b = PAL.zielc, szal = PAL.aztroz }, prawa = { m = "wedka" }, tulow = KO.o_ryby.tulow, glowa = function(h) KO.o_ryby.glowa(h) h:m(-4, -5.6, 11.6, 2.4, 1.4, 2.4, PAL.aztroz) h:m(-4, -6.2, 12.4, 1, .6, 1, PAL.aztkuk) end }
KO.r_gwiazdy = { fut = fut("popiel"), stroj = { t = PAL.aztnoc, n = PAL.aztjadc, b = PAL.latarnia, szal = PAL.aztkuk }, prawa = { m = "karta" }, tulow = KO.k_gwiazdy and KO.k_gwiazdy.tulow,
	glowa = function(h) h:m(0, .1, 9, 15.2, 13.2, 2.2, PAL.aztnoc) h:m(0, -6.9, 8.8, 4, .6, 2.8, PAL.zloto) h:m(0, -7.2, 9.4, 2, .5, 1.6, PAL.aztcyn) for i = -2, 2 do h:at(0, .1, .98, 0, 1, 0, i * 20):m(0, 0, 0, 2.2, 1, 7.4 - abs(i), i % 2 == 0 and PAL.aztnieb or PAL.aztjadj) end for q = -1, 1, 2 do h:m(q * 3.2, -6.9, 4.4, 3.8, .5, 3.4, PAL.zlotoc) h:m(q * 3.2, -7.1, 5, 2.6, .5, 2.2, PAL.szybaj) end end }
KO.r_maly = { fut = KO.o_maly.fut, stroj = { t = PAL.aztkuk, n = PAL.skora, b = PAL.buryp, szal = PAL.aztcyn }, tulow = function(b) for _, q in { { -2.6, 3.6 }, { 1.6, 4.6 }, { 2.8, 1.4 }, { -1, .8 } } do b:m(q[1], -3, q[2], 1.4, .5, 1.4, PAL.skora) end end,
	-- kaptur jaguara
	glowa = function(h) h:m(0, .3, 9.4, 15.2, 13, 3, PAL.aztkuk) h:m(0, .5, 12.4, 11, 9, 1.4, PAL.aztkuk) for _, q in { { -4, -3 }, { 3, -4 }, { 5, 2 }, { -2, 3 } } do h:m(q[1], q[2], 13.4, 2, 2, .6, PAL.skora) end for q = -1, 1, 2 do h:m(q * 5, 0, 12.4, 3.4, 2.4, 3, PAL.aztkuk) h:m(q * 5, -1.3, 12.8, 1.8, .4, 1.8, PAL.aztroz) h:m(q * 3, -6.6, 10, 1.4, .5, 1.6, PAL.tusz) h:m(q * 2.4, -6.7, 8.4, 1, .6, 1.4, PAL.papier) end end }

-- ---------- co stoi w ruinach ----------
local DZ = 7.75 -- wysokość szczytu piramidy
Ru.DZIAD = { x = -5.9, y = -4.6, z = .86, rot = 72, st = { -7.6, -7.4 }, wz = 5.3 }
Ru.OB = {
	{ id = "r_stash", x = -12.4, y = -9.4, z = 0, st = { -10.2, -10 }, tab = "STASH", ik = "karton", kol = PAL.karton, wz = 2.4, okno = "skryt", karton = true, stoi = true, blok = true },
	{ id = "r_sklep", kot = "sklep", x = 3.6, y = 10.95, z = 0, rot = 28, st = { 3.6, 5.8 }, tab = "SHOPKEEPER", ik = "zl", kol = PAL.guzik, wz = 3.7, sklep = "sklep", mowi = { "Same dumpster,\nmuch older neighbours.", "They paid with cocoa beans here.\nI ate the till.", "Genuine ancient sword!\nIt was new when I got it." } },
	{ id = "r_zaklinacz", kot = "r_zaklinacz", x = -20.6, y = 1.5, z = .98, rot = 24, st = { -20.4, -2.6 }, siedzi = true, gra = true, tab = "ENCHANTER", ik = "czar", kol = PAL.fiolet, wz = 4.4, sklep = "zaklinacz", mowi = { "This altar asks for a gift.\nIt likes gold. So do I.", "I play, the stones hum along.\nThey are slightly flat.", "Real feathers, real magic.\nThe bird wants them back." } },
	{ id = "r_brama", x = 18, y = 14.2, z = 4.4, st = { 18, 12.6 }, szyld = { 14.05, 21.95, 4.4, 6.4 }, okno = "mapa" },
	{ id = "r_quest", kot = "quest", x = 12.2, y = 10.9, z = 0, rot = 34, st = { 11.6, 8.6 }, tab = "QUESTS", ik = "zadanie", kol = PAL.zlotoc, wz = 3.9, okno = "quest", mowi = Qu.mowi },
	{ id = "r_skaut", kot = "r_skaut", x = -3.6, y = -.2, z = .86, rot = 45, st = { -5.6, -1.6 }, siedzi = true, mowi = { "Corn on a stick.\nFinally, a stick that works.", "The map says YOU ARE HERE.\nThe map is a thousand years old.", "New badge: DID NOT TOUCH\nTHE CURSED THING. Almost." } },
	{ id = "r_koc", kot = "r_koc", x = 5.7, y = -2.3, z = .86, rot = 0, st = { 5.4, -5.2 }, siedzi = true, mowi = { "A blanket with a hole for my head.\nI have nothing to complain about.", "Hot chocolate was invented here.\nI may never leave.", "Not too hot. Not too cold.\nI don't trust it." } },
	{ id = "r_szlak", kot = "r_szlak", x = 22.8, y = 9.4, z = 0, rot = 24, st = { 20.8, 8.4 }, mowi = { "The jungle grows back overnight.\nSo do the things in it.", "Up ahead there is a mountain\nthat purrs. Do not pet it.", "Five lands. The last one is\na temple with HIM on top." } },
	{ id = "r_spioch", kot = "o_spioch", x = -14.4, y = -16.4, z = 1.34, rot = 45, st = { -12.8, -18.8 }, siedzi = true, spi = true, mowi = { "Zzz... swing... swing...", "Zzz... big stone face...\nstop staring...", "Zzz... wake me before\nthe sun goes out..." } },
	{ id = "r_ryby", kot = "r_ryby", x = -9.4, y = -21.6, z = .48, rot = 0, st = { -8.8, -19 }, siedzi = true, mowi = { "This pool has no bottom.\nMy line has no hope.", "They threw gold in here once.\nI am fishing for lunch money.", "Something down there\nis fishing for me." } },
	{ id = "r_gwiazdy", kot = "r_gwiazdy", x = -11.6, y = 13.4, z = DZ, rot = 20, st = { -13, 4.6 }, mowi = { "They counted the days right here.\nThe count is almost over.", "The sun is smaller today.\nAs if somebody took a bite.", "I can see his temple from here.\nHe waved. I did not." } },
	{ id = "r_maly", kot = "r_maly", x = 6, y = -10.4, z = 0, rot = 0, biega = { 5.4, -10.6, 3 }, k = .72, mowi = { "I'm a jaguar! RAWR!", "I threw a ball through the ring!\nWith my face!", "Is Grimalkin a grown-up?\nHe needs a nap!" } },
}

-- ---------- obrazki ----------
-- x, y = środek przedniej ściany deski, z = środek liter, wielkość pisma, barwa
local NAPISY = { { "ADVENTURE", 17.9, 14.06, 5.42, 3, PAP }, { "TRAINING", 25.6, -6.42, 2.25, 2, PAP }, { "SHOP", 3.55, 7.5, .74, 3, c(PAL.aztcyn) } }
local SZN = { { -4.4, 5.4, 6.5, -.6, 9.5, 5.6, 3 }, { 7.8, 9.5, 5.6, 9.6, 4.6, 6.5, 3 }, { -4.4, 5.4, 6.5, 9.6, 4.6, 6.5, 7 } }
-- powierzchnia wrót: spirala czaru w kamiennej ramie; f = 0..7, w kółko
local WRO, W0, W1 = {}, 2.7, 6
local cW = { PAL.chaosc, PAL.fioletc, PAL.chaos, PAL.fiolet, PAL.chaosj, PAL.papier }
local function wrota(f)
	if WRO[f] then return WRO[f] end
	local o = R.model(0, 1)
	for i = -6, 6 do
		for j = 0, 13 do
			local x, z = i * .42, .42 + j * .42
			local dx, dz = x, z - 3.1
			local r = math.sqrt(dx * dx + dz * dz)
			local a = math.atan2(dz, dx)
			local s = sin(a * 2 + r * 2.1 - f * pi / 4)
			local k = r < .5 and 6 or s > .72 and 5 or s > .3 and 4 or s > -.2 and 3 or s > -.7 and 2 or 1
			if r < 1 and k < 5 then k += 1 end
			o:box(x, .1 - .16 * s - .3 * max(0, 1 - r / 3), z, .43, .2, .43, cW[k])
		end
	end
	WRO[f] = R.duszek(o, { prog = 9, hatch = false })
	return WRO[f]
end
function Ru.zadania(l)
	for f = 0, 7 do table.insert(l, function() Ob.ogien(f) end) table.insert(l, function() wrota(f) end) end
	for i = 1, #SZN do for f = 0, 5 do table.insert(l, function() Ob.lampki(50 + i, f, SZN[i]) end) end end
end

-- ---------- życie bazy ----------
local g = Random.new(25)
local MOT = {} -- motyle: środek, faza, tempo, barwa
for i = 1, 16 do MOT[i] = { g:NextNumber(-30, 34), g:NextNumber(-26, 12), g:NextNumber(0, 6), g:NextNumber(.7, 1.3) } end
function Ru.start(x) G, kot = x, x.kot end
function Ru.gra(p) P = p end
-- co dziadek mówi w ruinach na pytanie, dokąd iść: i = numer krainy, n = jej nazwa
local DOKAD = {
	"Everything there is green. Even the things with teeth.", "They play ball with rubber and bad manners.", "The city of masks. Somebody behind one of them is not a cat.", "The mountain smokes. Do not tell it to quit. I tried.", "He is up there, right under the sun. End this, kitten.\nAnd wear something that does not burn.",
}
function Ru.dokad(i, n) return `Go through the jaguar gate and follow the white road.\nIt leads to {n}.\n{DOKAD[i]}` end
function Ru.wszedl() end
local sprawdz = 0
function Ru.krok(dt)
	sprawdz -= dt
	if sprawdz <= 0 and P then
		-- kłębki na boisku zawsze są trzy, także u gościa, któremu gospodarz wyczyścił listę stworów
		sprawdz = .6
		for _, q in KULKI do
			local jest = false
			for _, w in P.wrogowie do if w.typ == "kulka" and abs(w.dx - q[1]) + abs(w.dy - q[2]) < .1 then jest = true break end end
			if not jest then P.kulka(q[1], q[2]) end
		end
	end
	if (kot.x - PLAC[1]) ^ 2 + (kot.y - PLAC[2]) ^ 2 < PLAC[3] ^ 2 then kot.mp = min(kot.mmp, kot.mp + kot.mmp * .12 * dt) end
	-- iskry czaru sypią się z wrót
	if g:NextNumber() < dt * 5 and (kot.x - Ru.WROTA[1]) ^ 2 + (kot.y - Ru.WROTA[2]) ^ 2 < 900 then G.kostka(Ru.WROTA[1] + g:NextNumber(-2.4, 2.4), Ru.WROTA[2] - .6, g:NextNumber(1, 5), ({ PAL.chaosj, PAL.fioletj, PAL.chaos })[g:NextInteger(1, 3)], 1.4) end
end
function Ru.duszki(dodaj, _, czas)
	dodaj(Ob.ogien(floor(czas * 9) % 8), { x = Ru.BAZA.ogn[1], y = Ru.BAZA.ogn[2] }, 0)
	dodaj(wrota(floor(czas * 8) % 8), { x = Ru.WROTA[1], y = Ru.WROTA[2] + .3 }, .2)
	for _, q in NAPISY do local s = Ob.deska(q[1], q[5], q[6]) dodaj(s, { x = q[2], y = q[3] }, q[4] - s.pol) end
	for i, q in SZN do dodaj(Ob.lampki(50 + i, floor(czas * 2.4 + i * 1.7) % 6, q), { x = q[1], y = q[2] }, 0) end
end
local cMOT = { { c(PAL.aztnieb), c(PAL.aztnoc) }, { c(PAL.aztslo), c(PAL.aztcync) }, { c(PAL.papier), c(PAL.aztroz) } }
function Ru.napisy(ekran, czas)
	Ob.dym(ekran, czas, Ru.BAZA.ogn[1], Ru.BAZA.ogn[2])
	Ob.nutki(ekran, czas, -20.6, 1.5)
	for i, q in MOT do
		local t = czas * q[4]
		local x, y = ekran(q[1] + sin(t * .5 + q[3]) * 3 + sin(t * 1.7) * .5, q[2] + cos(t * .37 + q[3] * 2) * 2.6)
		x, y = floor(x - O.cx), floor(y - O.cy - (2.2 + sin(t * 1.3 + i) * .9) * R.KZ)
		if x > -6 and y > -6 and x < O.FW + 6 and y < O.FH + 6 then
			local k = cMOT[i % 3 + 1]
			local s = floor(t * 9 + i) % 2 == 0 and 3 or 1
			O.pkt(x - s - 1, y - 2, 2 * s + 3, 5, INK) O.pkt(x - s, y - 1, s, 3, k[1]) O.pkt(x + 1, y - 1, s, 3, k[1]) if s > 1 then O.pkt(x - s, y + 1, 1, 1, k[2]) O.pkt(x + s, y + 1, 1, 1, k[2]) end O.pkt(x, y - 1, 1, 4, INK)
		end
	end
end
return Ru
