--!native
--!optimize 2
-- Strefa Azteków i Majów (THE SUN EMPIRE): wspólny wygląd pięciu krain (Azt1..Azt5) i bazy Ruiny: skrzynie, kraty, rupiecie, ołtarz, schowki, drogowskazy, teren za ścianami, widok w podróży, minimapa, tło okna mapy i muzyka bazy.
-- Kraina bierze stąd wszystko, czego nie ma u siebie. Pola opisuje umowa w Las.luau (Las.STREFA).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local A = { DOM = {} }
local D = A.DOM
local cos, sin, pi, max, min, floor, abs, sqrt = math.cos, math.sin, math.pi, math.max, math.min, math.floor, math.abs, math.sqrt
local INK, PAP, ZL, ZC, BL = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.blyskj
local K, KC, KJ = PAL.aztkam, PAL.aztkamc, PAL.aztkamj -- wapień
local JA, JC, JJ = PAL.aztjad, PAL.aztjadc, PAL.aztjadj -- jadeit
local CY, CC, RO, SL = PAL.aztcyn, PAL.aztcync, PAL.aztroz, PAL.aztslo -- cynober, hibiskus, słońce
local ME, MC, MJ = PAL.aztmech, PAL.aztmechc, PAL.aztmechj
local LI, LC, LJ = PAL.aztlis, PAL.aztlisc, PAL.aztlisj
local GL, GJ, PI = PAL.aztglin, PAL.aztglinj, PAL.aztpien
-- okrągła warstwa z trzech klocków: kr w 0,1 klocka, wal w klockach
local function kr(o, x, y, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end
local function wal(o, x, y, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z, q[1] * r, q[2] * r, h, k) end end
-- meander schodkowy na przedniej ścianie (y): n powtórzeń po 4 kratki, w = kratka
local function greka(o, x, y, z, n, w, k) for i = 0, n - 1 do local X = x + (i - (n - 1) / 2) * 4 * w o:m(X - w * 1.5, y, z, w, .5, w, k) o:m(X - w * .5, y, z, w, .5, 2 * w, k) o:m(X + w * .5, y, z, w, .5, 3 * w, k) o:m(X + w * .5, y - .02, z + 2 * w, 2 * w, .5, w, k) end end
-- twarz kota rzeźbiona w kamieniu, przód na y; s = wielkość (1 = 10 szerokości), e = barwa oczu
local function twarz(o, x, y, z, s, k, kj, e, zly)
	o:m(x, y, z, 10 * s, 1.2 * s, 8 * s, k) o:m(x, y - .8 * s, z + .8 * s, 5 * s, 1.2 * s, 3 * s, kj) o:m(x, y - 1.6 * s, z + 2.8 * s, 1.8 * s, .6 * s, 1.2 * s, CY)
	for q = -1, 1, 2 do o:m(x + q * 2.7 * s, y - .8 * s, z + 4 * s, 2.4 * s, .5, (zly and 1.4 or 2) * s, e) o:m(x + q * 2.7 * s, y - 1 * s, z + 4 * s, .8 * s, .5, (zly and 1.4 or 2) * s, INK) o:at((x + q * 2.7 * s) * .1, (y - 1 * s) * .1, (z + 6.2 * s) * .1, 0, 1, 0, q * (zly and 20 or 6)):m(0, 0, 0, 3.6 * s, .6, 1 * s, kj) o:m(x + q * 1.1 * s, y - 1.5 * s, z + .2 * s, .8 * s, .5, 1.2 * s, PAP) end
end
A.kr, A.wal, A.greka, A.twarz = kr, wal, greka, twarz

-- ---------- wygląd domyślny ----------
-- skrzynia: kamienny kuferek z mozaiką z jadeitu i wiekiem jak mała piramida; e = uchylenie wieka 0..4, uk = ukryta (cała w mchu), zl = po bossie (malowana na czerwono, ze słońcem)
function D.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.7 or 1.2)
	local a, b, m = zl and CY or uk and KC or K, zl and ZL or uk and ME or JA, zl and SL or uk and MJ or JJ
	o:m(0, 0, 0, 16, 11, 1.6, zl and ZC or KC) o:m(0, 0, 1.4, 14.6, 9.8, 5.6, a)
	greka(o, 0, -4.9, 2.4, 3, 1.05, b) for i = -1, 1 do o:m(7.3, i * 3, 2.6, .5, 1.8, 2.6, b) end
	if e > 0 then o:m(0, 0, 6.4, 12.6, 8, .9, ZL) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 7, 2, 2, 1, i % 2 == 0 and BL or ZC) end end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	w:m(0, -5, 0, 15.6, 10.8, 1.6, zl and ZL or KJ) w:m(0, -5, 1.6, 12.2, 8, 1.5, a) w:m(0, -5, 3.1, 8.6, 5.4, 1.4, uk and ME or a) w:m(0, -5, 4.5, 4.8, 3, 1.1, b)
	-- klamra: łapka z jadeitu
	w:m(0, -10.6, -1.7, 3.4, .9, 3.4, m) w:m(0, -11.1, -1, 1.4, .4, 1.2, INK)
	if uk then w:m(-4.6, -7, 1.6, 4, 3, .8, ME) o:m(5, -5.2, 0, 4, 1, 2, ME) end
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę: spod płyt wysuwają się trzy malowane totemy z kocimi głowami; e = wysokość 0..6
function D.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.6, 10, .8, KC) o:m(0, 0, .8, 3.4, 9, .3, INK)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	for i = -1, 1 do
		local h = e * 3.4 + (i == 0 and 2 or 0)
		o:m(0, i * 3.2, .8, 2.6, 2.8, h * .5, i == 0 and CY or JA) o:m(0, i * 3.2, .8 + h * .24, 3, 3, 1.2, KJ) o:m(0, i * 3.2, .8 + h * .5, 2.4, 2.6, h * .2, i == 0 and JA or CY)
		-- głowa patrzy w stronę, z której przychodzi kotek
		local z = .8 + h * .7 o:m(0, i * 3.2, z, 3.2, 3, 3.6, KJ) for q = -1, 1, 2 do o:m(0, i * 3.2 + q * 1, z + 3.6, 1.6, 1, 1.2, KJ) o:m(1.7, i * 3.2 + q * .7, z + 1.5, .5, .7, 1.1, INK) end o:m(1.8, i * 3.2, z + .3, .6, 1.4, .7, CC)
	end
	return R.duszek(o, { prog = .5 })
end
-- zarośnięta ściana z rzeźbioną kocią twarzą zasłaniająca ukryte przejście; u = ile razy oberwała
function D.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 2 do for i = 0, 3 - w % 2 do
		if not (u == 1 and w == 2) and not (u > 1 and w > 0 and i ~= 2) then
			local y = -15 + i * 10 + (w % 2) * 5
			o:m((w + i) % 2 - .5, y, w * 7.4, 13, 9.6, 7.2, (w + i) % 3 == 0 and KJ or K)
			if (w * 2 + i) % 3 == 0 then o:m((w + i) % 2 - .5, y, w * 7.4 + 7.2, 9, 7, .9, ME) o:m(6.7, y + 2, w * 7.4 + 3, .6, 1.6, 4.2, MC) end
		end
	end end
	if u < 2 then for q = -1, 1, 2 do o:m(6.9, q * 5, 9.4, .8, 4.4, 3, INK) o:m(7.1, q * 5, 10, .8, 2, 1.8, JA) end o:m(7, 0, 5.6, 1.6, 3, 2.4, KJ) end
	for _, q in { { -13, 6 }, { -3, 14 }, { 5, 2 }, { 13, 10 } } do o:m(6.9, q[1], q[2], .5, 1, 5, INK) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- rupiecie, które pękają pod kotkiem: 1 malowana misa na trzech łapkach, 2 kosz kukurydzy, 3 gliniany kotek
D.RUP = { 1, 1, 2, 3, 1 }
D.RUPKOL = { { GL, GJ, PAL.krem }, { PAL.aztkuk, LJ, PAL.karton }, { GJ, GL, JA } }
function D.rupiec(typ, f)
	local o = R.model(f * 13 - 20, 1.05)
	if typ == 1 then
		local a, b = ({ GL, PAL.krem, CC })[f], ({ PAL.krem, CY, SL })[f]
		for i = 0, 2 do local q = i * 2.1 + .5 o:m(cos(q) * 4, sin(q) * 4, 0, 2.4, 2.4, 3.4, a) end
		kr(o, 0, 0, 2.6, 10, 2, a) kr(o, 0, 0, 4.6, 13, 3.4, a) kr(o, 0, 0, 5.6, 13.4, 1.3, b) kr(o, 0, 0, 8, 11.6, 1.6, a) kr(o, 0, 0, 9.6, 8.4, 2.6, a) kr(o, 0, 0, 12.2, 10.4, 1.2, b) kr(o, 0, 0, 13.4, 7.6, .2, INK)
	elseif typ == 2 then
		kr(o, 0, 0, 0, 12, 6.4, PAL.karton) for i = 0, 2 do kr(o, 0, 0, .6 + i * 2.2, 12.6, .9, i == 1 and CY or PAL.kartonc) end kr(o, 0, 0, 6.4, 10.6, .3, INK)
		for i = 0, 4 do local q = i * 1.26 + f local c = o:at(cos(q) * .26, sin(q) * .26, .58, 0, 1, sin(q) * 24, cos(q) * 24) c:m(0, 0, 0, 2.6, 2.6, 5, PAL.aztkuk) c:m(0, 0, 4.6, 1.8, 1.8, 1.6, BL) c:m(0, 0, 0, 3.2, 3.2, 1.8, i % 2 == 0 and LJ or LI) end
	else
		local a = ({ GJ, JA, K })[f] local b = ({ GL, JC, KC })[f]
		o:m(0, 1, 0, 8.4, 7.4, 5, a) o:m(0, -2.6, 0, 6, 2, 3, a) for q = -1, 1, 2 do o:m(q * 2, -4, 0, 2.2, 1.6, 1.6, b) end o:m(0, -.6, 5, 8, 6, 5.4, a) for q = -1, 1, 2 do o:m(q * 2.6, -.4, 10.4, 2.2, 2, 2.4, a) o:m(q * 2, -3.8, 7.4, 1.6, .5, 1.8, INK) o:m(q * 4.4, -.6, 6.4, 1.2, 2, 2.6, ZL) end o:m(0, -3.8, 5.8, 1.6, .6, 1, b) o:m(0, -.6, 9.6, 8.4, 6.4, .9, b)
	end
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia: kamienna głowa jaguara pod schodkowym wiekiem; stan 0 = zamknięta, 1 = trwa walka (świeci), 2..5 = otwiera się; f = klatka 0..3
function D.strongbox(stan, f)
	local o = R.model(0, 1.9)
	o:m(0, 0, 0, 21, 15, 1.6, KC) o:m(0, 0, 1.6, 17.4, 11.6, 8, K) for q = -1, 1, 2 do o:m(q * 8.2, 0, 1.6, 2, 12.4, 8.2, JA) for i = 0, 1 do o:m(q * 8.2, -6.4, 2.6 + i * 3.4, 1.2, .4, 1.6, JJ) end end
	twarz(o, 0, -6, 1.8, .95, GJ, PAL.krem, stan == 1 and (f % 2 == 0 and BL or JJ) or KJ, true) for _, q in { { -3.8, 7 }, { 3.6, 8 }, { 0, 7.6 } } do o:m(q[1], -6.8, q[2], 1.3, .5, 1, CC) end
	local w = o:at(0, .57, .96, 0, 1, max(0, stan - 1) * -24)
	w:m(0, -5.8, 0, 18.4, 12.6, 1.8, KJ) w:m(0, -5.8, 1.8, 14.6, 9.6, 1.8, K) w:m(0, -5.8, 3.6, 10.6, 6.6, 1.7, CY) w:m(0, -5.8, 5.3, 6, 3.6, 1.6, K)
	for q = -1, 1, 2 do w:m(q * 5.6, -9.4, 1.6, 3.4, 2, 3.2, GJ) w:m(q * 5.6, -10.4, 1.8, 1.8, .4, 2, CC) end
	w:m(0, -5.8, 6.9, 2.6, 2.6, 1.4, ZL)
	if stan > 1 then o:m(0, 0, 9, 13.6, 8.6, .9, ZL) end
	return R.duszek(o, { prog = .5 })
end
-- ołtarzyk: kamienny kot leży na plecach i trzyma na brzuchu talerz z ośćmi; stan 0 = czeka, 1 = płonie (fale), 2 = zgasł
function D.oltarz(stan, f)
	local o = R.model(0, 1.7)
	o:m(0, 0, 0, 23, 17, 2, KC) o:m(0, 0, 2, 20, 14, 3, K) greka(o, 0, -7, 2.3, 4, 1, CY)
	local e = stan == 1 and (f % 2 == 0 and PAL.czerj or BL) or stan == 0 and JJ or INK
	-- kot: podkulone łapy z lewej, głowa z prawej, patrzy na widza
	o:m(-5.6, 0, 5, 4.4, 8.4, 6, KJ) o:m(-7.6, 0, 5, 3, 8, 3, KJ) o:m(0, 0, 5, 9, 7.6, 3.6, KJ) o:m(5.4, .4, 5, 4.6, 8.4, 7.6, KJ) o:m(5.4, .2, 6.8, 5, 8.8, 1.2, JA)
	local h = o:at(.6, .04, 1.26, 12) h:m(0, 0, 0, 7.4, 6, 6, KJ) h:m(0, -3, .5, 4, 1, 2.2, PAL.krem) h:m(0, -3.6, 1.9, 1.4, .5, 1, CY) for q = -1, 1, 2 do h:m(q * 2.6, .2, 6, 2.2, 2, 2.6, KJ) h:m(q * 1.9, -3.2, 3, 1.8, .5, 1.6, e) h:m(q * 4.2, 0, 1.6, 1.2, 2.4, 3, JA) end h:m(0, 0, 5.2, 7.8, 6.4, 1.2, CY)
	-- talerz z rybią ością
	kr(o, -.8, -.6, 8.6, 9.4, 1, JA) o:m(-.8, -.8, 9.6, 6.6, .9, .9, PAP) for i = -1, 1 do o:m(-.8 + i * 1.7, -.8, 9.6, .7, 3.8 - abs(i) * .7, .8, PAP) end o:m(-4, -.8, 9.6, 2, 2.2, 1.4, PAP) o:m(2.6, -.8, 9.6, .9, 2.8, .9, PAP)
	for q = -1, 1, 2 do
		o:m(q * 9.6, -5.4, 2, 3.4, 3.4, 4, GL) o:m(q * 9.6, -5.4, 6, 4.4, 4.4, 1, GJ)
		if stan < 2 then local h_ = stan == 1 and 3 + (f + q + 1) % 3 or 1.6 + f % 2 * .4 o:m(q * 9.6, -5.4, 7, 2.4, 2.4, h_, stan == 1 and PAL.czerj or SL) o:m(q * 9.6, -5.4, 7, 1.4, 2.8, h_ * .5, BL) else o:m(q * 9.6, -5.4, 7, 2, 2, .4, INK) end
	end
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do obozu w ruinach, staje na arenie po pokonaniu bossa: kij z deską, na desce piramidka, pióra na czubku
function D.powrot()
	local o = R.model(20, 1.3)
	o:m(0, 0, 0, 8, 7, 1.6, KC) o:m(0, 0, 1.6, 5.4, 4.8, 1.4, K) o:m(0, 0, 0, 2.4, 2.4, 25, PI) o:m(1, -1.6, 14, 15, 1.4, 5.4, PAL.wieko) o:m(9, -1.6, 15.2, 2.6, 1.4, 3, PAL.wieko)
	for i = 0, 2 do o:m(-1, -2.5, 14.8 + i * 1.3, 6 - i * 2, .5, 1.3, i == 1 and CY or PAL.krem) end
	o:m(0, 0, 25, 3.4, 3.4, 1.4, ZL) for i = -1, 1 do o:at(i * .08, 0, 2.62, 0, 1, 0, i * 32):m(0, 0, 0, 1.5, .9, 6 - abs(i), ({ JA, RO, SL })[i + 2]) end
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz na następny poziom krainy: kamienna stela z czerwoną strzałą z piórami i tyloma pazurami, który to poziom
function D.naprzod(nr)
	local o = R.model(-24, 1.35)
	o:m(0, 0, 0, 10, 7, 1.8, KC) o:m(0, 0, 1.8, 6.4, 3.4, 20, K) o:m(0, 0, 21.8, 7.4, 4.2, 1.6, KJ) o:m(0, 0, 23.4, 4.4, 2.8, 1.4, JA)
	o:m(-1, -2.4, 11.6, 16, 1.4, 7, PAL.czer) o:m(-9.6, -2.4, 12.8, 2.4, 1.4, 4.6, PAL.czer) o:m(-11.4, -2.4, 14, 1.8, 1.4, 2.2, PAL.czer) o:m(-1, -3.2, 11.6, 16, .3, 1, PAL.czerc)
	for i = 1, nr do local x = (i - (nr + 1) / 2) * 4 o:m(x, -3.3, 13.4, 1.4, .5, 3.6, PAP) o:m(x + .5, -3.3, 12.8, 1, .5, 1, PAP) end
	for i = 0, 2 do o:at(.7, -.24, 1.26 + i * .22, 0, 1, 0, 62 + i * 18):m(0, 0, 0, 1.6, .8, 4.6, ({ JA, SL, RO })[i + 1]) end
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: n = napis, rys(e) = obrazek (e = 0 zamknięty, 1 otwarty), dz = dźwięk otwarcia
D.SCHOWKI = {
	{ n = "BIG STONE HEAD", dz = "g_kamien", rys = function(e)
		local o = R.model(16, 1.25)
		o:m(0, 0, 0, 13, 11, 2, KC) if e == 1 then o:m(0, -4.6, 2, 7, 1, 3.4, INK) o:m(0, -5.4, 2, 4, 1, 1.4, ZL) end
		o:m(0, .4, 2, 12, 9.6, e == 1 and 1 or 4, K) for q = -1, 1, 2 do o:m(q * 5, .4, 2, 2, 9.6, 4, K) end
		local g = o:at(0, 0, e == 1 and .56 or .5) g:m(0, .4, 0, 12, 10, 7, K) g:m(0, -5, .4, 4.4, 1.4, 2.4, KJ) g:m(0, -5.8, 1.6, 1.8, .6, 1.2, CC) for q = -1, 1, 2 do g:m(q * 3, -4.8, 3, 2.6, .6, 1.6, INK) g:m(q * 3, -5.1, 3.2, 1, .5, 1.1, JJ) g:m(q * 3, -4.9, 5, 3.6, .9, .9, KJ) g:m(q * 6.6, .6, 1.4, 1.6, 3, 4, JA) g:m(q * 4, .4, 8.4, 2.8, 2.4, 2.4, K) end
		g:m(0, .4, 6.6, 12.6, 10.6, 1.8, KJ) g:m(0, -5, 6.8, 3, .4, 1.4, CY) g:m(-3.4, 1, 8.4, 4, 5, 1, ME) g:m(5.8, -4.6, 0, 1.4, 1, 5, MC)
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "FEATHERED DRUM", dz = "drewno", rys = function(e)
		local o = R.model(-12, 1.2)
		for i = 0, 2 do local q = i * 2.1 - .5 o:m(cos(q) * 4.4, sin(q) * 4.4, 0, 2.6, 2.6, 3, PI) end
		kr(o, 0, 0, 2.4, 12, 9, CY) kr(o, 0, 0, 3.4, 12.6, 1.2, SL) kr(o, 0, 0, 9.4, 12.8, 1.2, JA) for i = -1, 1 do o:m(i * 3, -5.4 + abs(i) * .8, 5.4, 1.6, .6, 3, SL) end
		if e == 0 then kr(o, 0, 0, 11.4, 12.2, 1, PAL.krem) kr(o, 0, 0, 12.4, 6, .2, GJ) for i = 0, 3 do o:at(.5, .3, 1.06, i * 24 - 30, 1, 0, 34 + i * 12):m(0, 0, 0, 1.4, .8, 6, ({ JA, RO, SL, LJ })[i + 1]) end
		else kr(o, 0, 0, 11.4, 10.4, .3, INK) kr(o, 0, 0, 10.8, 5, 1.4, ZL) kr(o:at(1.1, .1, .5, 0, 1, 0, 64), 0, 0, 0, 12, 1.2, PAL.krem) for i = 0, 2 do o:m(-9 + i * 2.4, -7 + i, 0, 1.4, 3.4, .5, ({ JA, RO, SL })[i + 1]) end end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "SUN CALENDAR", dz = "g_kamien", rys = function(e)
		local o = R.model(20, 1.25)
		o:m(0, 1.6, 0, 15, 5, 2.4, KC)
		local w = e == 0 and o:at(0, .16, .24, 0, 1, 8) or o:at(.34, .1, .24, 0, 1, 8)
		for _, q in { { 15, 7 }, { 7, 15 }, { 12, 12 } } do w:m(0, 0, 7.5 - q[2] / 2, q[1], 2.4, q[2], K) end for _, q in { { 10, 5 }, { 5, 10 }, { 8, 8 } } do w:m(0, -1.3, 7.5 - q[2] / 2, q[1], .8, q[2], JA) end
		w:m(0, -2, 5, 5, .8, 5, ZL) for q = -1, 1, 2 do w:m(q * 1.2, -2.5, 7.4, .9, .4, 1.1, INK) w:m(q * 1.7, -2, 9.8, 1.4, .8, 1.3, ZL) end w:m(0, -2.6, 6.2, 1, .4, .7, CY)
		for i = 0, 7 do local a = i * pi / 4 w:m(cos(a) * 6, -1.4, 7 + sin(a) * 6, 1.4, .6, 1.4, i % 2 == 0 and CY or KJ) end
		if e == 1 then o:m(-5, 1.4, 2.4, 6, 3, 6.6, INK) o:m(-5, .2, 2.4, 4, 1.4, 1.8, ZL) o:m(-4, -.4, 4, 1.6, 1.2, 1.2, BL) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "CACAO SACK", dz = "szmata", rys = function(e)
		local o = R.model(-20, 1.2)
		o:m(0, 0, 0, 13, 9.6, 6, PAL.skoraj) o:m(0, 0, 1, 14, 8.4, 4, PAL.skoraj) o:m(0, -4.9, 1.6, 6, .5, 3, CY) o:m(0, -5.2, 2.4, 2.4, .4, 1.4, PAL.krem)
		if e == 0 then o:m(0, 0, 6, 10, 7, 2.6, PAL.skoraj) o:m(0, 0, 8.6, 5, 4, 1.4, PAL.kartonc) o:m(0, 0, 9.8, 7, 5, 1.6, PAL.skoraj) else o:m(0, 0, 6, 12, 8.6, 1.6, PAL.kartonj) o:m(0, 0, 7.2, 9.6, 6.4, .6, PI) o:m(-1.6, -1, 7.6, 2.6, 2.6, .8, ZL) end
		for i = 0, 3 do local c = o:at(({ .9, -.84, 1.1, -.5 })[i + 1], ({ -.4, -.5, .3, -.8 })[i + 1], 0, i * 50) c:m(0, 0, 0, 4.6, 2.4, 2.2, i % 2 == 0 and GL or CC) c:m(0, 0, .4, 5.8, 1.4, 1.4, i % 2 == 0 and GL or CC) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "INCENSE CAT", dz = "puszka", rys = function(e)
		local o = R.model(8, 1.25)
		kr(o, 0, 0, 0, 11, 2, GL) kr(o, 0, 0, 2, 7, 2.4, GL) kr(o, 0, 0, 4.4, 12, 4, GJ) kr(o, 0, 0, 5.4, 12.4, 1.2, CY)
		if e == 0 then kr(o, 0, 0, 8.4, 11, 3.4, GJ) kr(o, 0, 0, 11.8, 7, 2, GJ) for q = -1, 1, 2 do o:m(q * 3, 0, 12.4, 2.4, 2, 3, GJ) o:m(q * 2.2, -5, 9, 1.6, .8, 1.6, INK) end o:m(0, -5.4, 8, 1.4, .8, .9, CY) for i = 0, 2 do o:m(2.6 + sin(i * 2) * 1.2, 1, 15 + i * 2.6, 2 - i * .3, 2 - i * .3, 1.8, PAP) end
		else kr(o, 0, 0, 8.4, 9.6, .3, INK) kr(o, 0, 0, 7.6, 5, 1.6, ZL) local h = o:at(-1, -.5, 0, 0, 1, 0, -70) kr(h, 0, 0, 0, 11, 3.4, GJ) kr(h, 0, 0, 3.4, 7, 2, GJ) end
		return R.duszek(o, { prog = .5 })
	end },
}
-- dziura do podziemi: zapadnięte płyty, w środku ciemna woda studni i drabina z pnączy; f = klatka 0..3
function D.dziura(f)
	local o = R.model(0, 1)
	for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 17, sin(a) * 17, 0, 8, 8, 1.6 + i * 7 % 5 * .7, ({ K, KJ, KC })[i % 3 + 1]) if i % 3 == 1 then o:m(cos(a) * 17, sin(a) * 17, 1.6 + i * 7 % 5 * .7, 6, 6, .8, ME) end end
	for _, q in { { 30, 14 }, { 14, 30 }, { 24, 24 } } do o:m(0, 0, .2, q[1], q[2], .1, INK) end
	for _, q in { { 18, 8 }, { 8, 18 }, { 13, 13 } } do o:m(0, 0, .35, q[1] - f % 2, q[2] - f % 2, .1, PAL.aztmrok) end
	for q = -1, 1, 2 do o:m(q * 4, 12, 0, 1.4, 1.4, 15, PI) o:m(q * 4, 12, 6 + q * 2, 2.2, 2.2, 2, LI) end for i = 0, 2 do o:m(0, 12, 3 + i * 4, 8, 1.2, 1.2, PAL.wieko) end
	return R.duszek(o, { prog = .5 })
end
-- wyjście z podziemi: drabina w słupie światła, oplatana liśćmi
function D.wyjscie(f)
	local o = R.model(0, 1)
	for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 13, sin(a) * 13, 0, 3, 3, .5, i % 2 == 0 and JA or JJ) end
	kr(o, 0, 0, 0, 20 + f % 2, .2, BL)
	for q = -1, 1, 2 do o:m(q * 4.4, 2, 0, 1.6, 1.6, 62, PI) for i = 0, 3 do o:m(q * 4.4, 1, 8 + i * 15 + q * 4, 3, 2.4, 2.4, i % 2 == 0 and LI or LJ) end end for i = 0, 9 do o:m(0, 2, 4 + i * 6, 8.8, 1.4, 1.4, PAL.wieko) end
	return R.duszek(o, { prog = .5 })
end
-- znajdźka, gdy kraina nie ma własnej: myszka z jadeitu
D.ZNAJ = { n = "JADE MOUSE", rys = function(f)
	local o = R.model(24, 1.3)
	o:m(0, 0, 0, 11, 9, 1.4, K) o:m(0, .8, 1.4, 5.4, 6.4, 4, JA) o:m(0, -2.6, 1.6, 4, 3, 3, JA) o:m(0, -4.4, 2.2, 1.4, .8, 1.2, RO) for q = -1, 1, 2 do kr(o, q * 2.4, -.8, 4.6, 3, 2.6, f % 2 == 0 and JJ or PAP) o:m(q * 1.2, -4, 3.4, .8, .5, 1, INK) end o:m(2.6, 4, 1.6, 1.2, 3.4, 1, JC) o:m(4, 5, 1.6, 2.4, 1.2, 1, JC)
	return R.duszek(o, { prog = .5 })
end }

-- ---------- widok w podróży (wymiary w klockach) ----------
local function mo(rot, f, prog) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = prog or .4 }) end end
-- piramida schodkowa ze świątynią na szczycie; w = bok, n = ile stopni, k = barwy stopni na przemian
local function piramida(o, x, y, w, n, h, k, kj, sw)
	for i = 0, n - 1 do local s = w * (1 - i / (n + .8)) o:box(x, y, i * h, s, s, h, i % 2 == 0 and k or kj) o:box(x, y, i * h + h - .14, s + .12, s + .12, .16, KJ) end
	local z, s = n * h, w * (1 - n / (n + .8))
	for i = 0, n * 2 - 1 do o:box(x, y - w / 2 + (i + .5) * (w - s) / 2 / (n * 2) - .12, i * h / 2, w * .2, .5, h / 2 + .1, i % 2 == 0 and KJ or PAL.krem) end
	if sw then o:box(x, y, z, s * .9, s * .8, h * 1.1, CY) o:box(x, y - s * .4, z, s * .3, .1, h * .8, INK) o:box(x, y, z + h * 1.1, s * 1.05, s, .25, KJ) o:box(x, y, z + h * 1.1 + .25, s * .6, s * .5, h * .5, JA) end
end
A.piramida = piramida
-- drzewo z puszczy: korzenie jak płetwy, korona piętrami, zwisające pnącza
local function drzewo(o, x, y, h, a, b, d)
	for i = 0, 3 do local q = i * pi / 2 + .5 o:box(x + cos(q) * .7, y + sin(q) * .7, 0, .5, .5, 1.1, PI) end o:box(x, y, 0, .9, .9, h, PI)
	wal(o, x, y, h - .4, 4.6, 1, a) wal(o, x - .5, y + .2, h + .5, 5, 1, b) wal(o, x + .3, y, h + 1.4, 3.8, .9, a) wal(o, x, y, h + 2.2, 2.2, .7, d)
	for i = 0, 4 do local q = i * 1.256 + h o:box(x + cos(q) * 1.9, y + sin(q) * 1.9, h - 1.6 - i % 2 * .6, .16, .16, 1.6 + i % 2 * .6, LC) end
end
local function palma(o, x, y, h, kr_) for i = 0, 4 do o:box(x + i * i * .06 * kr_, y, i * h / 5, .7 - i * .04, .7 - i * .04, h / 5 + .05, i % 2 == 0 and PI or PAL.ppien) end for i = 0, 6 do local a = o:at(x + kr_ * 1, y, h, i * 51 + 9) a:box(.9, 0, .15, 1.6, .7, .28, i % 2 == 0 and LI or LJ) a:box(2.1, 0, -.15, 1.2, .55, .26, LI) a:box(2.9, 0, -.7, .7, .4, .6, LC) end end
local function banan(o, x, y, k) for i = 0, 6 do local a = o:at(x, y, 0, i * 51 + k * 9, k, 0, 0) a:box(.35, 0, .3, .5, .7, 1.5, i % 2 == 0 and LI or LJ) a:box(.95, 0, 1.6, 1, .8, .3, i % 2 == 0 and LJ or LI) a:box(1.7, 0, 1.2, .7, .6, .5, LI) end end
local function kwiat(o, x, y, z, k) o:box(x, y, z, .7, .28, .28, k) o:box(x, y, z, .28, .7, .28, k) o:box(x, y, z + .1, .28, .28, .28, SL) end
local function mech(o, x, y, w) wal(o, x, y, 0, w, .5, MC) wal(o, x, y, .5, w * .6, .3, ME) end
-- wielka kocia głowa z kamienia, do połowy w ziemi
local function glowa(o, x, y, k, s)
	o:box(x, y, 0, 3.4 * s, 3 * s, 3 * s, k) o:box(x, y - 1.6 * s, .3 * s, 1.5 * s, .5 * s, .9 * s, KJ) o:box(x, y - 1.9 * s, .9 * s, .6 * s, .2 * s, .4 * s, CC)
	for q = -1, 1, 2 do o:box(x + q * .95 * s, y - 1.55 * s, 1.6 * s, .9 * s, .2 * s, .5 * s, INK) o:box(x + q * .95 * s, y - 1.6 * s, 2.15 * s, 1.2 * s, .3 * s, .3 * s, KJ) o:box(x + q * 1.1 * s, y, 3 * s, .9 * s, .8 * s, .8 * s, k) o:box(x + q * 1.95 * s, y, .8 * s, .5 * s, 1 * s, 1.2 * s, JA) end
	o:box(x, y, 2.6 * s, 3.6 * s, 3.2 * s, .5 * s, KJ) o:box(x, y - 1.65 * s, 2.7 * s, .8 * s, .1, .34 * s, CY)
end
A.drzewo, A.palma, A.banan, A.glowa = drzewo, palma, banan, glowa
local RZ_totem = function(o) o:box(0, 0, 0, 2.2, 2.2, .6, KC) for i = 0, 2 do local k = ({ JA, CY, SL })[i + 1] o:box(0, 0, .6 + i * 1.9, 1.7, 1.6, 1.8, k) for q = -1, 1, 2 do o:box(q * .4, -.84, 1.5 + i * 1.9, .42, .1, .4, PAP) o:box(q * .4, -.9, 1.5 + i * 1.9, .16, .1, .4, INK) o:box(q * 1.1, 0, 1.2 + i * 1.9, .5, .6, .8, i == 1 and SL or KJ) end o:box(0, -.9, 1 + i * 1.9, .8, .2, .24, INK) end for i = -1, 1 do o:at(i * .3, 0, 6.2, 0, 1, 0, i * 30):box(0, 0, 0, .4, .2, 1.5, ({ JA, RO, LJ })[i + 2]) end end
local RZ = {
	mo(20, function(o) drzewo(o, 0, 0, 4.6, LC, LI, LJ) kwiat(o, 1.6, -1.6, 5.4, RO) kwiat(o, -1.4, -1.9, 6.2, RO) mech(o, 1.6, -1, 1.6) end),
	mo(45, function(o) piramida(o, 0, 0, 7, 5, 1.05, K, KC, true) mech(o, -3.2, -3, 2.2) end),
	mo(0, function(o) palma(o, -.6, .3, 5.4, 1) palma(o, 1, -.4, 3.8, -1) banan(o, .8, -1.2, .7) end),
	mo(30, function(o) drzewo(o, 0, 0, 3.6, LI, LJ, MJ) banan(o, 1.9, -1.2, .8) end),
	-- totem z trzech kocich głów
	mo(24, RZ_totem),
	mo(20, function(o) glowa(o, 0, 0, K, 1.1) mech(o, 2, -1.4, 2) mech(o, -1.9, -1.2, 1.4) o:box(-.7, .3, 3.4, 1.6, 1.8, .3, ME) o:box(1.4, -1.7, 1.6, .2, .1, 2, LC) end),
	-- stela ze znakami
	mo(16, function(o) o:box(0, 0, 0, 2.6, 1.8, .5, KC) o:box(0, 0, .5, 1.9, .9, 4, K) o:box(0, 0, 4.5, 2.2, 1.2, .5, KJ) for i = 0, 2 do o:box(-.42, -.5, .9 + i * 1.2, .7, .1, .8, i % 2 == 0 and CY or JA) o:box(.42, -.5, .9 + i * 1.2, .7, .1, .8, i % 2 == 0 and JA or CY) o:box(-.42, -.56, 1.1 + i * 1.2, .3, .1, .4, KJ) o:box(.42, -.56, 1.1 + i * 1.2, .3, .1, .4, KJ) end mech(o, 1.2, -.6, 1.4) end),
	-- nisko: bananowiec, omszałe bloki, agawa z kwiatem, kamienna misa z ogniem
	mo(0, function(o) banan(o, 0, 0, 1.1) kwiat(o, .6, -1.2, .4, RO) kwiat(o, -1.3, -.6, .3, SL) end),
	mo(28, function(o) o:box(0, 0, 0, 2.4, 1.8, 1, K) o:box(-.3, .2, 1, 1.5, 1.2, .8, KJ) o:box(1.7, -.7, 0, 1.1, 1, .7, KC) o:box(0, -.1, 1, 2.2, 1.6, .16, ME) o:box(-.2, -.95, .3, .6, .1, .5, CY) end),
	mo(0, function(o) for i = 0, 7 do o:at(0, 0, 0, i * 45, 1, -52):box(0, 0, 0, .5, .3, 2.1, i % 2 == 0 and JA or PAL.pturkus) end o:box(0, 0, 0, .3, .3, 3, LJ) for i = 0, 2 do wal(o, 0, 0, 2.1 + i * .5, 1.5 - i * .4, .3, SL) end end),
}
A.OTOCZ = { drz = 5, nis = 3, barwa = LI, rz = RZ,
	-- brama: kamienny łuk schodkowy, nad nim maska kota z jadeitowymi uszami
	brama = function()
		local o = R.model(45, 1)
		o:box(0, 1.6, 0, 6.2, .3, 5.6, INK)
		for q = -1, 1, 2 do
			o:box(q * 4.4, .2, 0, 3.4, 2.6, .8, KC) for i = 0, 3 do o:box(q * (4.4 - i * .12), .2, .8 + i * 1.2, 2.9 - i * .1, 2.2, 1.2, i % 2 == 0 and K or KJ) end
			o:box(q * 4.4, -.96, 1.2, 1.4, .2, 3.6, CY) for i = 0, 2 do o:box(q * 4.4, -1.1, 1.5 + i * 1.1, .8, .1, .7, i % 2 == 0 and SL or JA) end
			for i = 0, 2 do o:box(q * (2.7 - i * .7), .2, 4 + i * .7, 1, 2.2, .72, i % 2 == 0 and KJ or K) end
			o:box(q * 6.2, -1.4, 0, .9, .9, 1.4, GL) o:box(q * 6.2, -1.4, 1.4, 1.3, 1.3, .3, GJ) o:box(q * 6.2, -1.4, 1.7, .8, .8, .8, PAL.czerj) o:box(q * 6.2, -1.4, 2, .5, .5, .9, BL)
			banan(o, q * 7, .4, .8) o:box(q * 3.2, -.95, 3.4, .24, .14, 2.6, LC) o:box(q * 5.4, -.95, 2.4, .24, .14, 3.2, LI)
		end
		o:box(0, .2, 5.6, 11, 2.6, .7, KJ) for i = -4, 4 do o:box(i * 1.15, -1.14, 5.7, .7, .1, .46, i % 2 == 0 and CY or JA) end o:box(0, .2, 6.3, 7, 2.2, .5, K)
		o:box(0, -.2, 6.6, 4, 2.2, 2.6, KJ) o:box(0, -1.4, 6.8, 1.7, .5, .8, PAL.krem) o:box(0, -1.7, 7.3, .7, .2, .4, CY) for q = -1, 1, 2 do o:box(q * 1.1, -1.34, 7.8, 1, .2, .7, ZL) o:box(q * 1.1, -1.46, 7.8, .36, .1, .7, INK) o:box(q * 1.4, -.2, 9.2, 1.1, 1, 1, KJ) o:box(q * 2.4, -.2, 7, .9, 1, 1.4, JA) end o:box(0, -.3, 8.9, 4.3, 2.3, .4, CY) o:box(0, -1.5, 8.95, .7, .1, .3, SL)
		for q = -1, 1, 2 do mech(o:at(q * 3.8, 0, 6.3), 0, 0, 1.8) end
		return R.duszek(o, { prog = .4 })
	end,
	niebo = { PAL.aztnoc, PAL.aztnieb, PAL.aztzorz, BL }, sl = PAP, dal = PAL.aztjadc, sr = PAL.aztlisc, tr = PAL.aztzie, trc = PAL.aztlis, sc = PAL.aztsc, scc = PAL.aztscc, py = { BL, RO },
}
-- daleki plan: mgła nad puszczą, piramidy i wulkan, który dymi
local function mie(a, b, t) return R.u32(R.mix(R.hx(a), R.hx(b), t)) end
local function schodki(x, y, w, n, h, ks, kc, ko) -- piramida z boku: n stopni po h pikseli; ks = w świetle, kc = w cieniu, ko = krawędź
	for i = 0, n - 1 do local s = floor(w / 2 * (1 - i / (n + .6))) O.pkt(x - s, y - (i + 1) * h, floor(s * 1.35), h, ks) O.pkt(x - s + floor(s * 1.35), y - (i + 1) * h, 2 * s - floor(s * 1.35), h, kc) O.pkt(x - s, y - (i + 1) * h, 2 * s, 1, ko) end
	local s, z = floor(w / 2 * (1 - n / (n + .6)) * .9), y - n * h O.pkt(x - s, z - h, 2 * s, h, ks) O.pkt(x - s - 2, z - h - 3, 2 * s + 4, 3, ko) O.pkt(x - floor(w * .07), y - n * h, floor(w * .14), n * h, ko)
	for i = 0, n * h - 1, 3 do O.pkt(x - floor(w * .07), y - i, floor(w * .14), 1, kc) end
end
A.schodki = schodki
local function wulkan(x, y, w, h, k, kj, zar, dym) -- stożek z obciętym czubkiem i kłębami dymu
	for i = 0, h - 1 do local s = floor(w * .09 + (w * .41) * (i / h) ^ 1.35) O.pkt(x - s, y - h + i, 2 * s, 1, k) O.pkt(x - s, y - h + i, max(2, s // 2), 1, kj) end
	O.pkt(x - floor(w * .09), y - h - 2, floor(w * .18), 4, zar)
	for i = 0, 5 do local r = 7 + i * 3 local X, Y = x + floor(i * i * 2.6) - 3, y - h - 9 - i * 9 for v = -r, r do local s = floor(sqrt(r * r - v * v) * 1.5) O.pkt(X - s, Y + v, 2 * s, 1, dym) end end
end
A.wulkan = wulkan
function A.OTOCZ.daleko(SZ, hh)
	local m1, m2, m3 = mie(PAL.aztjadj, PAL.aztnieb, .55), mie(PAL.aztjad, PAL.aztnieb, .5), mie(PAL.aztjadc, PAL.aztjad, .35)
	wulkan(floor(SZ * .5), hh - 60, 380, 128, mie(PAL.aztnoc, PAL.aztnieb, .55), mie(PAL.aztzorz, PAL.aztnieb, .6), O.c(PAL.czerj), mie(PAP, PAL.aztnieb, .4))
	for x = 0, SZ - 1, 2 do local v = x / SZ * 2 * pi O.pkt(x, hh - 74 - floor((14 * sin(v * 3 + 1) + 7 * sin(v * 7)) / 2) * 2, 2, 140, m1) end
	for i, q in { { .14, 210, 7, 13 }, { .27, 130, 6, 10 }, { .74, 240, 8, 13 }, { .9, 140, 6, 10 } } do schodki(floor(SZ * q[1]), hh - 50, q[2], q[3], q[4], mie(PAL.aztkamj, PAL.aztnieb, .34), mie(PAL.aztkam, PAL.aztnieb, .55), mie(PAP, PAL.aztnieb, .3)) end
	-- korony drzew: rzędy kęp
	for r = 0, 1 do for x = -10, SZ + 10, 26 do local e = 16 + (x * 7 + r * 5) % 11 local X, Y = x + r * 13, hh - 44 + r * 24 - (x * 3) % 13 for v = -e, e do local s = floor(sqrt(e * e - v * v) * 1.25) O.pkt(X - s, Y + v, 2 * s, 1, r == 0 and m2 or m3) end end O.pkt(0, hh - 40 + r * 24, SZ, 60, r == 0 and m2 or m3) end
end

-- ---------- teren za ścianami ----------
-- puszcza na wzgórzach, z której wystają stopnie zarośniętych piramid; w dolinach zielona woda
local Kr = nil
local function kr_() Kr = Kr or require(script.Parent.Krance) return Kr end
local function bud(a, b) -- piramida w oczku 13 na 13 pól: wysokość stopnia albo nil
	local la, lb = floor(a / 13), floor(b / 13)
	if kr_().los(la, lb, 31) > .52 then return nil end
	local cx, cy, r = la * 13 + 6 + floor(Kr.los(la, lb, 32) * 3), lb * 13 + 6 + floor(Kr.los(la, lb, 33) * 3), 4 + floor(Kr.los(la, lb, 34) * 2)
	local q = max(abs(a - cx), abs(b - cy)) if q > r then return nil end
	return (r - q + 1), q, a - cx, b - cy
end
A.TEREN = {
	mrok = PAL.aztmrok, zasieg = 32, moc = .68, lip = 5, prog = 2, gleb = 12,
	grunt = {
		{ b = { LC, LI, LJ }, g = function(fx, fy, w, px, py) local q = (fx * 2.5 + w * .3) % 1 + (fy * 2.5) % 1 return q < .55 and 3 or q < 1.25 and 2 or 1 end }, -- korony
		{ b = { K, KC, ME }, g = function(fx, fy, w, px, py) if fx < .1 or fy < .1 then return 2 end return w % 4 == 0 and (px * 7 + py * 13) % 9 < 4 and 3 or 1 end }, -- stopnie
		{ b = { PAL.aztwoda, JC, PAL.aztwodaj }, g = function(fx, fy, w, px, py) if w < 5 and py == 12 + w * 3 and px > 14 + w * 3 and px < 32 + w * 2 then return 3 end return w % 5 == 4 and 2 or 1 end },
		{ b = { KJ, KC, PAL.krem }, g = function(fx, fy, w) return (w % 2 == 0 and fy or fx) % .5 < .14 and 2 or 1 end }, -- schody
		{ b = { MC, LC, ME }, g = function(fx, fy) return (floor(fx) + floor(fy)) % 2 == 0 and 1 or 2 end }, -- mech
	},
	s = { { KC, 13 }, { PAL.aztmechc, 3 } },
	h = function(a, b, d)
		local k = kr_() local n = k.szum(a / 7, b / 7, 3)
		local st, q, x, y = bud(a, b)
		if st and d > 4 then return min(7.5, st * 1.5) * k.gl(3, 8, d), abs(x) < 1 and y < 0 and 4 or abs(y) < 1 and x > 0 and 4 or k.los(a, b, 7) < .22 and 5 or 2, abs(x) < 1 and y < 0 and 0 or 1 end
		if n < .3 and d > 3 then return -1.5, 3 end
		return floor((n - .3) * 5) * 1.5 * k.gl(0, 6, d), k.szum(a / 3, b / 3, 9) > .62 and 5 or 1
	end,
	rz = function() return { RZ[1], RZ[4], RZ[3], RZ[8] } end, rzile = 4,
	r = function(a, b, d, z, g, cap, ile) if g ~= 1 or cap < 6 or kr_().los(a, b, 21) > .3 then return nil end return floor(Kr.los(a, b, 22) * ile) + 1, floor((Kr.los(a, b, 23) - .5) * 26), floor((Kr.los(a, b, 24) - .5) * 14) end,
}

-- ---------- minimapa: tło okna mapy w krainie ----------
A.MINI = { k = LC, g = .82, t = .4, r = {
	function(o) o:box(0, 0, 0, .8, .8, 2, PI) wal(o, 0, 0, 1.6, 4, 1.3, LC) wal(o, .3, 0, 2.9, 3.6, 1.1, LI) wal(o, 0, 0, 4, 2.2, .8, LJ) end,
	function(o) palma(o, -.5, 0, 4, 1) end,
	function(o) piramida(o, 0, 0, 5, 4, .9, K, KC, true) end,
	function(o) wal(o, 0, 0, 0, 3.4, 1.2, LC) wal(o, .3, 0, 1.2, 2.2, .9, LJ) o:box(.4, -.9, 1.5, .5, .5, .5, RO) end,
	function(o) banan(o, 0, 0, 1.2) end,
	function(o) glowa(o, 0, 0, K, .9) end,
} }

-- ---------- tło okna mapy: noc nad puszczą ----------
-- piramidy i dymiący wulkan pod księżycem, niżej korony drzew, rzeka ze świecącą studnią i ruiny przy szlaku (pola q opisane w TloMapy.luau)
local NOC = nil -- barwa nocy w puszczy
local DRZ_, DRO = nil, nil
function A.MAPA(w, h, q, t)
	NOC = NOC or R.mix(R.hx(PAL.mrok), R.hx(PAL.aztmrok), .6)
	local ma, c, hz = q.ma, O.c, q.hz
	local g = Random.new(23)
	DRZ_ = DRZ_ or { t.mo(.6, function(o) drzewo(o, 0, 0, 4, LC, LI, LJ) end), t.mo(.6, function(o) drzewo(o, 0, 0, 3.2, LI, LJ, MJ) end), t.mo(.6, function(o) palma(o, 0, 0, 5, 1) end), t.mo(.6, function(o) palma(o, 0, 0, 4.2, -1) banan(o, .9, -.8, .7) end),
		t.mo(.62, function(o) piramida(o, 0, 0, 5.4, 4, .95, K, KC, true) mech(o, -2.4, -2, 1.6) end), t.mo(.62, function(o) glowa(o, 0, 0, K, 1) mech(o, 1.8, -1.2, 1.7) end), t.mo(.6, RZ_totem) }
	DRO = DRO or { t.mo(.6, function(o) banan(o, 0, 0, .9) end), t.mo(.6, function(o) mech(o, 0, 0, 2.4) kwiat(o, .4, -.8, .5, RO) end), t.mo(.6, function(o) o:box(0, 0, 0, 1.6, 1.3, .8, K) o:box(-.3, .1, .8, 1, .8, .5, KJ) o:box(1.1, -.5, 0, .7, .7, .4, KC) end), t.mo(.6, function(o) for i = 0, 5 do o:at(0, 0, 0, i * 60, 1, -46):box(0, 0, 0, .3, .2, 1.4, i % 2 == 0 and LJ or LI) end end), t.mo(.6, function(o) o:box(0, 0, 0, 1.4, 1, .4, KC) o:box(0, 0, .4, 1, .6, 2, K) o:box(0, -.34, .8, .5, .1, .5, CY) o:box(0, -.34, 1.5, .5, .1, .5, JA) end) }
	t.przejscie(w, 0, hz + 22, { c(PAL.mapac), c(PAL.mapa), t.mie(PAL.mapaj, PAL.aztnoc, .6), t.mie(PAL.aztnieb, PAL.mapaj, .45), t.mie(PAL.aztroz, PAL.aztnieb, .4) })
	for _ = 1, w * hz // 700 do local x, y = g:NextInteger(0, w), g:NextInteger(0, floor(hz * .75)) O.pkt(x, y, g:NextNumber() < .3 and 2 or 1, g:NextNumber() < .3 and 2 or 1, g:NextNumber() < .5 and R.PAP or c(PAL.aztwodaj)) end
	t.ksiezyc(q.mx, q.my, q.mr, c(BL), c(PAL.aztwodaj))
	local m = PAL.mrok
	-- horyzont: wulkan i piramidy
	wulkan(floor(w * .34), hz + 10, floor(hz * 1.6), floor(hz * .55), t.mie(PAL.aztnoc, m, .35), t.mie(PAL.aztnieb, m, .5), c(PAL.czerj), t.mie(PAL.mapaw, PAL.aztnoc, .4))
	for x = 0, w - 1 do local v = floor(9 + sin(x * .015 + 2) * 6 + sin(x * .05) * 2) O.pkt(x, hz + 8 - v, 1, v + 26, t.mie(PAL.aztjadc, m, .5)) end
	for _, e in { { .12, 1, 6 }, { .55, .62, 5 }, { .88, 1.1, 7 } } do schodki(floor(w * e[1]), hz + 14, floor(hz * 1.35 * e[2]), e[3], max(3, floor(hz * .075)), t.mie(K, m, .4), t.mie(KC, m, .55), t.mie(KJ, m, .3)) end
	-- korony od horyzontu do dołu: rzędy okrągłych kęp, im bliżej, tym większe i jaśniejsze
	local Y, nr = hz + 14, 0
	while Y < h + 46 do
		local u = math.clamp((Y - hz) / (h - hz), 0, 1)
		local e = floor((15 + u * 17) * ma)
		local a, b, d = t.mie(LC, m, .62 - u * .16), t.mie(LI, m, .6 - u * .2), t.mie(PAL.aztmrok, m, .5 - u * .1)
		for x = -e + (nr % 2) * e, w + e, floor(e * 1.7) do
			local X, y, r = x + g:NextInteger(-5, 5), Y + g:NextInteger(-3, 3), e + g:NextInteger(-3, 3)
			t.elipsa(X, y + 3, r + 2, r * .8, d) t.elipsa(X, y, r, r * .74, a) t.elipsa(X - r * .16, y - r * .16, r * .66, r * .42, b, 2)
		end
		O.pkt(0, floor(Y + e * .7), w, e, a)
		Y += floor(e * .82) nr += 1
	end
	-- polany pod wyspami i rzeka
	local z1, z2, z3 = t.mie(PAL.aztzie, m, .46), t.mie(PAL.aztzie, m, .34), t.mie(PAL.aztzie, m, .22)
	local rz = {} for y = hz + 8, h + 20, 2 do local e = (y - hz) / (h - hz) table.insert(rz, { q.sx + (q.sx1 - q.sx) * e + sin(y * .03) * 16 * ma, y }) end
	for i, k in { { 13, R.INK }, { 11, t.mie(PAL.aztwoda, m, .4) }, { 5, t.mie(PAL.aztwoda, m, .16) } } do t.wstega(rz, k[1] * ma, k[2], i < 3 and 1.4 or 1) end
	for i = 6, #rz - 6, 9 do O.pkt(floor(rz[i][1]) - 4 + i % 5, floor(rz[i][2]), 7, 1, c(PAL.aztwodaj)) end
	for _, p in q.plac do for e = 0, 1 do local rx, ry = p[3] + 26 - e * 9, p[4] + 20 - e * 8 for r = max(-ry, hz + 26 - p[2]) // 1, ry do local s = floor(rx * sqrt(max(0, 1 - (r / ry) ^ 2))) if e == 0 then O.pkt(floor(p[1]) - s, floor(p[2] + r), 2 * s + 1, 1, z1) else for x = floor(p[1]) - s, floor(p[1]) + s do if (x + floor(p[2] + r)) % 2 == 0 then O.pkt(x, floor(p[2] + r), 1, 1, z2) end end end end end end
	-- szlak: biała droga Majów z kamiennych płyt
	for _, p in q.drogi do t.wstega(p, 16, R.INK, 1) end
	for _, p in q.drogi do t.wstega(p, 14, t.mie(KC, m, .34), 1) end
	for _, p in q.drogi do t.wstega(p, 11, t.mie(KJ, m, .3), .8) end
	local fu = t.mie(KC, m, .42) for _, p in q.drogi do for i = 4, #p - 4, 5 do local ax, ay = p[i + 3][1] - p[i - 3][1], p[i + 3][2] - p[i - 3][2] local dl = max(.5, sqrt(ax * ax + ay * ay)) for s = -8, 8 do O.pkt(floor(p[i][1] - ay / dl * s), floor(p[i][2] + ax / dl * s * .7), 1, 1, fu) end end end
	-- drzewa i ruiny od najdalszych
	local lini = { q.kmx, rz } for _, p in q.drogi do table.insert(lini, p) end
	local l, kr1, kr2 = {}, floor(22 * ma), floor(44 * ma)
	for y = hz + 24, h + 44, kr1 do for x = -10 + (y // kr1 % 2) * 22, w + 20, kr2 do table.insert(l, { x + g:NextInteger(-13, 13), y + g:NextInteger(-7, 7), g:NextNumber(), g:NextNumber(), g:NextInteger(1, #DRO) }) end end
	table.sort(l, function(a, b) return a[2] < b[2] end)
	for _, e in l do
		local X, Y2, ok = e[1], e[2], e[3] < .62
		local u = math.clamp((Y2 - hz) / (h - hz), 0, 1)
		for _, p in q.plac do if ((X - p[1]) / (p[3] + 22)) ^ 2 + ((Y2 - p[2]) / (p[4] + 18)) ^ 2 < 1 then ok = false break end end
		if ok and q.og and (X - q.og[1]) ^ 2 + ((Y2 - q.og[2]) * 1.5) ^ 2 < 1500 then ok = false end
		if ok then
			local nr_ = e[4] < .76 and floor(e[4] / .76 * 4) + 1 or e[4] < .86 and 5 or e[4] < .96 and 6 or 7
			local s = e[3] < .44 and Y2 > hz + 34 and t.obr("azt" .. nr_, DRZ_[nr_], NOC, u) or nil
			if s and not t.pusto(lini, X + s.ox - 4, Y2 + s.oy + 6, X + s.ox + s.w + 4, Y2 + s.oy + s.h + 12) then s = nil end
			if not s and t.pusto(lini, X - 20, Y2 - 14, X + 20, Y2 + 14) then s = t.obr("aztd" .. e[5], DRO[e[5]], NOC, min(.99, u + .3)) end
			if s then O.plat(s, X + s.ox, Y2 + s.oy) end
		end
	end
	if q.og then
		local X, Y2 = q.og[1], q.og[2]
		t.elipsa(X, Y2, 38 * ma, 19 * ma, z3) t.elipsa(X, Y2, 30 * ma, 15 * ma, c(ZL), 4) t.elipsa(X, Y2, 20 * ma, 10 * ma, c(ZL), 2)
	end
end

-- ---------- muzyka i odgłosy bazy (utwory, które gra już ma) ----------
A.MUZYKA = { { 9042752056, .2 }, { 1840002098, .18 } }
A.PETLE = { ruiny = { 9114894498, .24 } }
return A
