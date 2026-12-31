--!native
--!optimize 2
-- Szepcząca dżungla, rzeczy krainy: skrzynie, krata, ukryty mur, rupiecie, strzeżona skrzynia, ołtarz, schowki, drogowskaz, teren za ścianami, widok w podróży i koty z zadaniami. Dokłada je Azt1.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local kr = require(script.Parent.Azt1n).kr
local C = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZC, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.krem
local KA, KC, KJ, MCH, TU, TJ, MA, MJ = PAL.a1kam, PAL.a1kamc, PAL.a1kamj, PAL.a1mch, PAL.a1tur, PAL.a1turj, PAL.a1mag, PAL.a1magj
local LI, LC, LJ, LM = PAL.a1lis, PAL.a1lisc, PAL.a1lisj, PAL.a1lim
local function lisc(o, x, y, z, rot, dl, c, c2, op) local a = o:at(x * .1, y * .1, z * .1, rot, 1, op or 0) a:m(0, -dl * .3, 0, dl * .34, dl * .6, .8, c) a:m(0, -dl * .74, 0, dl * .26, dl * .4, .7, c) a:m(0, -dl, 0, dl * .12, dl * .2, .7, c2 or c) a:m(0, -dl * .45, .6, .7, dl * .9, .5, c2 or LM) end
local function kwiat(o, x, y, z, k, c, cj) for i = 0, 4 do local a = i * 1.257 o:m(x + cos(a) * 1.5 * k, y + sin(a) * 1.5 * k, z, 1.6 * k, 1.6 * k, .8 * k, i % 2 == 0 and c or cj or c) end o:m(x, y, z + .3 * k, 1.3 * k, 1.3 * k, 1 * k, ZL) end
local function monety(o) o:m(0, 0, 6.4, 12.6, 8, .9, ZL) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 7, 2, 2, 1, i % 2 == 0 and PAL.blyskj or ZC) end end
-- skrzynia z bambusa pod liściem bananowca; e = uchylenie 0..4, uk = ukryta (kamienna, w mchu), zl = po bossie (malowany pysk jak totem)
function C.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.7 or 1.25)
	if zl then
		o:m(0, 0, 0, 16, 11, 1.4, KC) o:m(0, 0, 1.2, 15, 10, 5.8, PAL.a1gli) o:m(0, -5.2, 1.6, 9, .6, 3.4, KRE) for i = -2, 2 do o:m(i * 1.7, -5.6, 3.4, 1.1, .4, 1.4, PAP) end o:m(0, -5.5, 2, 7.6, .4, 1.4, INK) for q = -1, 1, 2 do o:m(q * 7.2, 0, 1.2, 1.4, 10.6, 5.8, TU) end
	elseif uk then o:m(0, 0, 0, 16, 11, 7, KA) o:m(0, 0, 0, 16.6, 11.6, 1.6, KC) o:m(0, -5.8, 2.6, 5, .5, 3, TU) o:m(0, -6, 3.4, 2.4, .5, 1.4, TJ) o:m(-5.6, -5.7, 1, 4, .7, 4, MCH) o:m(6, -5.7, 3, 3, .7, 4, MCH)
	else for i = 0, 5 do o:m(-6.2 + i * 2.5, 0, .4, 2.3, 9.8, 6.4, i % 2 == 0 and PAL.l1zboze or PAL.l1siano) end for _, z in { 1.2, 5.2 } do o:m(0, 0, z, 15.6, 10.4, .9, PAL.a1pien) end end
	if e > 0 then monety(o) end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	if zl then
		w:m(0, -5, 0, 16, 11, 2.6, PAL.a1gli) w:m(0, -5, 2.4, 13, 8, 1.6, TU) for q = -1, 1, 2 do w:m(q * 3.6, -10.6, .4, 3.4, .6, 1.8, PAP) w:m(q * 3.2, -10.9, .6, 1.4, .5, 1.4, INK) w:m(q * 5, -5, 4, 3, 3, 2.6, PAL.a1gli) w:m(q * 5, -6.6, 4.4, 1.6, .5, 1.6, MA) end w:m(0, -10.8, -1.4, 2.4, .9, 2.8, ZL)
		for i = -1, 1 do w:at(i * .2, -.4, .38, 0, 1, 0, i * 18):m(0, 0, 0, 1.8, 1, 6 - abs(i) * 1.4, i == 0 and ZL or PAL.a1czr) end
	elseif uk then w:m(0, -5, 0, 16.4, 11.4, 2, KJ) w:m(0, -5, 1.8, 13, 8, 1.4, KA) w:m(-2, -4, 3.1, 9, 6, .8, MCH) w:m(0, -10.8, -1.6, 3.4, .9, 3.4, TJ) kwiat(w, 4, -6, 3.2, 1, MA, MJ)
	else for i = 0, 5 do w:m(-6.2 + i * 2.5, -5, 0, 2.3, 10.4, 1.4, i % 2 == 0 and PAL.l1siano or PAL.l1zboze) end lisc(w, -2, 0, 1.6, 0, 11, LJ, LM, -4) lisc(w, 3, 1, 1.9, -24, 9, LI, LM, -4) w:m(0, -10.6, -1.6, 3, .9, 3.4, ZL) w:m(0, -11.1, -.8, 1, .4, 1.4, INK) kwiat(w, -4.4, -2, 2.4, .9, MA, MJ) end
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę zarasta liany z kolcami i kwiatami; e = wysokość 0..6
function C.krata(e, pion, sr)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.6, 10, .8, KC) o:m(0, 0, .8, 3.4, 9, .4, MCH)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4.2
	for i = -1, 1 do for z = 0, h, 3.4 do local n = z // 3.4 o:m(sin(n * 1.3 + i * 2) * 1.2, i * 3.2 + cos(n * 1.1 + i) * .8, 1 + z, 2, 2.2, 3.9, (n + i) % 2 == 0 and LC or LI) if (n + i) % 3 == 0 then o:m(2.2, i * 3.2, 2 + z, 1.4, .8, .8, LM) end end o:m(0, i * 3.2, h + 3, 1.2, 1.2, 2, LJ) end
	for z = 5, h, 6 do local q = floor(z) % 2 == 0 and 1 or -1 lisc(o, q * 1.4, (z % 7) - 3, z, q > 0 and 90 or -90, 5, LJ, LM, 24) end
	if e > 3 then for i = -1, 1 do local a = o:at(.16, i * .3, (h * .5 + 2 + i * 2) * .1, 0, 1, 0, 90) kwiat(a, 0, 0, 0, sr ~= false and i == 0 and 1.5 or 1, i == 0 and MA or MJ, i == 0 and MJ or MA) end end
	return R.duszek(o, { prog = .5 })
end
-- ukryte przejście: kamienna ściana z płaskorzeźbą kota, cała w liściach; u = ile razy oberwała
function C.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 2 do for i = 0, 2 do if not (u == 1 and w == 2 and i ~= 1) and not (u > 1 and w > 0 and i ~= 2) then
		local y, z = -13 + i * 13, w * 7.6 o:m((w + i) % 2 - .5, y, z, 11, 12.8, 7.6, (w + i) % 2 == 0 and KA or KC) for s = -1, 1, 2 do o:m(s * 5.8 + (w + i) % 2 - .5, y, z + 1.4, .6, 9, 4.8, KJ) o:m(s * 6.2 + (w + i) % 2 - .5, y, z + 2.6, .5, i == 1 and 5 or 2.6, 2.4, (w + i) % 2 == 0 and TU or KC) end
		if w == 2 or u > 0 then o:m(0, y + 1, z + 7.6, 9, 8, 1, MCH) end
	end end end
	if u < 1 then for _, q in { { -14, 20 }, { -3, 21 }, { 9, 19 } } do for s = -1, 1, 2 do for i = 0, 3 do o:m(s * 6.4, q[1] + sin(i) * .8, q[2] - i * 3.6, .9, 1, 3.8, i % 2 == 0 and LC or LJ) end o:m(s * 6.8, q[1], q[2] - 12, 1, 2, 2, MA) end end end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- co pęka pod kotkiem: 1 = rosiczka-doniczka, 2 = stos kokosów, 3 = dzban z twarzą
C.RUP = { 1, 2, 3, 1, 2 }
C.RUPKOL = { { MA, LJ, LI }, { PAL.a1pienc, PAL.a1pienj, PAP }, { PAL.a1gli, PAL.a1glij, TU } }
function C.rupiec(typ, f)
	local o = R.model(f * 37, 1.05)
	if typ == 1 then
		for i = 0, 5 do lisc(o, 0, 0, 1, i * 60, 8, i % 2 == 0 and LI or LJ, LM, 18) end o:m(0, 0, 0, 1.4, 1.4, 7, LJ) local c, cj = f == 2 and PAL.a1fio or MA, f == 2 and PAL.a1fioj or MJ for i = 0, 4 do local a = i * 1.257 o:at(cos(a) * .2, sin(a) * .2, .7, math.deg(a) + 90, 1, 34):m(0, 0, 0, 3.4, 1.2, 4.6, i % 2 == 0 and c or cj) end kr(o, 0, 0, 7, 3, 2.2, ZL)
	elseif typ == 2 then
		for i, q in { { -3, -1.6, 0 }, { 3, -2, 0 }, { 0, 3, 0 }, { .4, -.4, 4 } } do if i ~= f + 1 or i == 4 then kr(o, q[1], q[2], q[3], 5.4, 4.6, i % 2 == 0 and PAL.a1pienj or PAL.a1pien) kr(o, q[1], q[2], q[3] + 4.4, 3, .6, PAL.a1pienc) o:m(q[1] - .7, q[2] - 2.6, q[3] + 2.6, .7, .5, .8, INK) o:m(q[1] + .7, q[2] - 2.6, q[3] + 2.6, .7, .5, .8, INK) else kr(o, q[1], q[2], 0, 5.4, 2.2, PAL.a1pienc) kr(o, q[1], q[2], 2.1, 4.4, .4, PAP) end end
	else
		local c = ({ PAL.a1gli, TU, PAL.a1czr })[f] kr(o, 0, 0, 0, 6, 1.4, PAL.a1glic) kr(o, 0, 0, 1.2, 10, 6, c) kr(o, 0, 0, 7, 7, 1.4, c) kr(o, 0, 0, 8.2, 8.6, 1.4, PAL.a1glij) kr(o, 0, 0, 9.4, 5.6, .4, INK) o:m(0, -5, 2.4, 5, .8, 1.2, INK) for i = -1, 1 do o:m(i * 1.6, -5.4, 2.7, .8, .4, .8, PAP) end for q = -1, 1, 2 do o:m(q * 2, -5, 4.6, 1.8, .8, 1.4, PAP) o:m(q * 1.8, -5.4, 4.7, .8, .4, 1, INK) o:m(q * 5.6, 0, 3.6, 1.4, 2.4, 2.6, PAL.a1glij) end
	end
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia: kamienna głowa z zamkniętą paszczą. stan 0 = śpi, 1 = walka (oczy płoną), 2..5 = paszcza się otwiera, w środku skarb
function C.strongbox(stan, f)
	local o = R.model(45, 1.75)
	local w1, ot = stan == 1, max(0, stan - 1) * 2.1
	kr(o, 0, 0, 0, 21, 1.2, KC) for i = 0, 4 do local a = i * 1.26 + .4 o:m(cos(a) * 9.6, sin(a) * 9, .6, 3, 3, 2 + i % 2, MCH) end
	o:m(0, 0, 1, 15, 12, 5, KA) o:m(0, -5.6, 1.6, 11, 1.6, 3.6, KJ) if stan > 1 then o:m(0, -.6, 5.8, 12, 9, 1, ZL) for i = 0, 4 do o:m(-4.4 + i * 2.2, -3 + i % 2 * 3, 6.6, 2, 2, 1.2, i % 2 == 0 and PAL.blyskj or ZC) end end
	for i = -2, 2 do o:m(i * 2.1, -5.8, 5, 1.5, 1.2, 1.6, PAP) end
	local h = o:at(0, .5, .62 + ot * .02, 0, 1, -ot * 7)
	h:m(0, -5, 0, 15, 12, 7, KA) h:m(0, -11.2, .4, 11, 1.4, 2.6, KJ) for i = -2, 2 do h:m(i * 2.1 + (i < 0 and .9 or i > 0 and -.9 or 0), -11.6, -.8, 1.3, 1, 1.4, PAP) end h:m(0, -12, 2, 3, 1, 1.8, PAL.a1gli)
	for q = -1, 1, 2 do h:m(q * 4, -11.2, 3.4, 3.8, .8, w1 and 2.8 or 1.6, INK) h:m(q * 4, -11.6, 3.6, 3, .5, w1 and 2.2 or .7, w1 and (f % 2 == 0 and PAL.czer or ZL) or PAL.a1glif) h:at(q * .4, -1.14, w1 and .62 or .5, 0, 1, 0, q * (w1 and -20 or 0)):m(0, 0, 0, 5, 1.4, 1.2, KJ) h:m(q * 5, -6, 7, 4, 3.4, 3, KA) h:m(q * 5, -7.8, 7.6, 2, .5, 1.8, PAL.a1gli) end
	h:m(0, -5, 6.4, 16, 12.6, 1.6, PAL.a1gli) for i = -2, 2 do h:m(i * 2.9, -11.5, 6.5, 2, .5, 1.4, i % 2 == 0 and TU or ZL) end h:m(1, -4, 8, 8, 6, .8, MCH) kwiat(h, 2, -4, 8.8, 1.2, MA, MJ)
	if w1 then for q = -1, 1, 2 do o:m(q * 9.4, -3, 9 + (f + q) % 3 * 1.2, 1.6, 1.6, 2, PAL.a1mgla) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- koci ołtarz: płyta z ością, posążek jaguarka i dwie misy; stan 0 = czeka, 1 = płonie, 2 = zgasł
function C.oltarz(stan, f)
	local o = R.model(0, 1.7)
	o:m(0, 0, 0, 21, 15, 2, KC) o:m(0, 0, 2, 18, 12.6, 2.4, KA) o:m(0, 0, 4.4, 20, 14, 2.4, KJ) for i = -3, 3 do o:m(i * 2.8, -7.2, 4.8, 1.8, .5, 1.6, i % 2 == 0 and TU or PAL.a1gli) end o:m(-7, 4, 6.8, 5, 4, .6, MCH)
	for q = -1, 1, 2 do kr(o, q * 8, 1, 6.8, 2.4, 2.4, KC) kr(o, q * 8, 1, 9, 4.6, 1.4, KA) if stan < 2 then local c = stan == 1 and PAL.czer or PAL.a1glif kr(o, q * 8, 1, 10.2, 3, .8, c) o:m(q * 8, 1, 10.8, 1.8, 1.8, 2 + (f + (q > 0 and 1 or 0)) % 2 * .9, stan == 1 and ZL or TJ) o:m(q * 8, 1, 12.6 + (f + (q > 0 and 1 or 0)) % 2, .9, .9, 1.4, PAP) else kr(o, q * 8, 1, 10.2, 3, .4, INK) end end
	lisc(o, 0, 3, 6.8, 4, 9, LJ, LM, 0) o:m(0, -2.6, 7.4, 8.6, 1, 1, PAP) for i = -2, 2 do o:m(i * 1.6, -2.6, 7.4, .7, 4.4 - abs(i) * .6, .8, PAP) end o:m(-4.8, -2.6, 7.4, 2.6, 2.6, 1.6, PAP) o:m(-5.2, -4, 8.1, .7, .3, .7, INK) o:m(4.8, -2.6, 7.4, 1, 3.8, 1, PAP)
	local s, e = stan == 1 and PAL.a1glic or PAL.a1gli, stan == 1 and (f % 2 == 0 and ZL or PAL.czerj) or stan == 0 and PAL.a1glif or INK
	o:m(0, 4.2, 6.8, 6, 4.6, 6, s) o:m(0, 3.6, 12.6, 7.6, 5.8, 5.2, s) o:m(0, .5, 12.9, 4, .6, 2, KRE) o:m(0, .1, 14.4, 1.2, .5, .9, INK) for q = -1, 1, 2 do o:m(q * 2.7, 3.6, 17.8, 2.2, 2, 2.4, s) o:m(q * 1.9, .5, 15.2, 1.7, .5, 1.6, e) o:m(q * 1.8, 1.4, 6.8, 1.9, 2.2, 1.8, KRE) o:m(q * 3.8, 3.4, 13.6, .5, 1.8, 1.8, INK) end o:m(0, 1.4, 17.4, 8, 5, .9, TU) for i = -1, 1 do o:at(i * .2, .4, 1.78, 0, 1, 0, i * 20):m(0, 0, 0, 1.5, .9, 5 - abs(i), i == 0 and MA or ZL) end
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do ruin: kamienna łapa i tabliczka z liścia
function C.powrot()
	local o = R.model(20, 1.3)
	kr(o, 0, 0, 0, 8, 1.6, KC) o:m(0, 0, 0, 2.8, 2.8, 16, PAL.a1pien) o:m(0, 0, 15.6, 3.6, 3.6, 1, ZL) o:m(0, 0, 16.6, 4.6, 4, 4, PAL.a1gli) for q = -1, 1, 2 do o:m(q * 1.6, 0, 20.4, 1.6, 1.6, 1.6, PAL.a1gli) o:m(q * 1.1, -2.1, 18.4, 1.1, .4, 1.2, PAP) o:m(q * 1, -2.4, 18.5, .5, .3, .9, INK) end o:m(0, -2.2, 17, 1.8, .5, .9, KRE)
	o:m(1, -1.8, 8.6, 14, 1.2, 5, LJ) o:m(8.6, -1.8, 9.6, 2.6, 1.2, 3, LJ) o:m(1, -2.2, 10.8, 15, .7, .6, LM) for i = -1, 1 do o:m(-1 + i * 1.5, -2.6, 12, 1, .5, 1, KRE) end o:m(-1, -2.6, 9.4, 3, .5, 1.6, KRE) kwiat(o, -4, -2.4, 0, 1.2, MA, MJ) lisc(o, 3, -2, 0, 40, 5, LI, LM, 10)
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: rys(e), e = 0 zamknięty, 1 otwarty
C.SCHOWKI = {
	{ n = "BANANA STASH", dz = "szmata", rys = function(e)
		local o = R.model(-14, 1.25)
		kr(o, 0, 0, 0, 12, 1.4, PAL.a1glic)
		if e == 0 then for i = 0, 4 do o:at((i - 2) * .16, -.1, .1, (i - 2) * 16, 1, -14):m(0, -1, 0, 2.6, 3, 9 - abs(i - 2), i % 2 == 0 and ZL or PAL.l1zboze) end o:m(0, 0, 8.6, 3, 3, 3, PAL.a1pien) lisc(o, 0, 2, 3, 150, 9, LJ, LM, 10) lisc(o, 2, 2, 3, 220, 8, LI, LM, 10)
		else for i = 0, 3 do o:at((i - 1.5) * .42, -.5 - i % 2 * .3, .08, i * 50, 1, 80):m(0, 0, 0, 2.4, 2, 6, ZL) end o:m(0, 2, 1, 5, 4, 1, ZC) o:m(-.6, 2, 2, 2, 2, .8, PAL.blyskj) lisc(o, 0, 3, 1, 150, 9, LJ, LM, 4) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "HOLLOW FIG ROOT", dz = "drewno", rys = function(e)
		local o = R.model(10, 1.3)
		for i = -2, 2 do o:at(i * .28, .1, 0, i * -14, 1, 0, i * 16):m(0, 0, 0, 2.6, 4, 13 - abs(i) * 1.6, i % 2 == 0 and PAL.a1pien or PAL.a1pienj) end kr(o, 0, 1.4, 11, 8, 2.6, PAL.a1pien) o:m(0, -2.4, .4, 5, 1, 6.6, INK) o:m(-4, -1, 11, 4, 3, 1.4, MCH)
		if e == 0 then lisc(o, -.6, -2, 6.6, 0, 5.4, LJ, LM, 74) lisc(o, 1.4, -2, 6.4, 10, 5, LI, LM, 78) for q = -1, 1, 2 do o:m(q * 1.1, -3.4, 7.2, .9, .4, 1.1, PAL.a1glif) end else o:m(0, -3.4, .4, 4, 2, 1.2, ZL) o:m(-.4, -4.2, 1.4, 1.6, 1.6, 1, PAL.blyskj) o:m(2.8, -5, 0, 1.8, 1.8, .6, ZC) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "GRUMPY STONE FACE", dz = "g_kamien", rys = function(e)
		local o = R.model(24, 1.3)
		o:m(0, 0, 0, 11, 8, 2, KC) o:m(0, 0, 1.6, 10, 7.4, 8, KA) o:m(0, 0, 9, 10.6, 8, 1.6, PAL.a1gli) o:m(-1, .6, 10.4, 6, 5, .8, MCH) for q = -1, 1, 2 do o:m(q * 2.4, -3.8, 6, 2.4, .6, 1.4, INK) o:m(q * 2.4, -4, 6.1, 1.4, .4, 1, e == 1 and TJ or KJ) o:at(q * .24, -.4, .76, 0, 1, 0, q * -16):m(0, 0, 0, 3.6, .8, .9, KJ) o:m(q * 5.4, 0, 4, 1.4, 2.6, 2.6, TU) end o:m(0, -4.2, 4.2, 2, 1.2, 2, KJ)
		o:m(0, -3.8, 1.8, 6, .7, e == 1 and 2.6 or 1, INK) if e == 1 then o:m(0, -5.4, 1.4, 4.6, 4, .6, MA) o:m(-.8, -5.4, 2, 1.8, 1.8, .8, ZL) o:m(1.2, -6, 2, 1.4, 1.4, .8, PAL.blyskj) else for i = -1, 1 do o:m(i * 1.8, -4.1, 2.2, 1.1, .4, .8, PAP) end end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "PARROT'S SAVINGS", dz = "g_p2ptak", rys = function(e)
		local o = R.model(0, 1.25)
		o:m(0, 0, 0, 2.4, 2.4, 8, PAL.a1pien) kr(o, 0, 0, 0, 6, 1.2, PAL.a1pienc) kr(o, 0, 0, 8, 11, 1.4, PAL.a1pienj) kr(o, 0, 0, 9.2, 11.6, 1.2, PAL.l1siano) kr(o, 0, 0, 10.2, 8, .3, INK)
		if e == 0 then local b = o:at(0, 0, 1.02) b:m(0, 0, 0, 5, 5, 5.4, PAL.a1czr) b:m(0, 0, 5, 4.6, 4.6, 3.6, PAL.a1czr) b:m(0, -2.5, 5.4, 3.6, .5, 2.4, PAP) b:m(0, -3.2, 5, 1.6, 1.6, 2, INK) for q = -1, 1, 2 do b:m(q * 1.4, -2.8, 6.4, .8, .4, 1, INK) b:m(q * 2.7, .4, .6, .9, 3.6, 4.4, TU) b:m(q * 2.8, 1.4, 0, .8, 2, 1.4, ZL) end b:m(0, 1, 8.4, 1, 2, 2, ZL)
		else for i = 0, 4 do local a = i * 1.26 o:m(cos(a) * 2.4, sin(a) * 2.4, 10.2, 1.8, 1.8, 1, i % 2 == 0 and ZL or PAL.blyskj) end o:m(-6, -4, 0, 1.6, .6, .4, PAL.a1czr) o:m(5, -5, 0, 1.6, .6, .4, TU) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "ANT LOST LUGGAGE", dz = "karton", rys = function(e)
		local o = R.model(-20, 1.3)
		o:m(0, 0, 0, 12, 6, 7, PAL.a1mroj) for q = -1, 1, 2 do o:m(q * 4, 0, 0, 1.4, 6.6, 7.2, PAL.a1mroc) end o:m(1.4, -3.2, 2, 2.6, .4, 1.8, LM) o:m(-1.6, -3.2, 3.6, 2, .4, 2, TJ)
		if e == 0 then o:m(0, 0, 7, 12.4, 6.4, 1.4, PAL.a1mro) for q = -1, 1, 2 do o:m(q * 1.8, 0, 8.4, .9, 1, 1.4, INK) end o:m(0, 0, 9.4, 4.4, 1, .8, INK) o:m(0, -3.5, 6.4, 1.6, .6, 1.8, ZL) else o:at(0, .32, .7, 0, 1, -100):m(0, -3.2, 0, 12.4, 6.4, 1.4, PAL.a1mro) o:m(0, 0, 7, 10, 4.4, .6, INK) o:m(-2, 0, 7.4, 3, 3, 1, LJ) o:m(2, 0, 7.4, 3, 3, 1.2, ZL) o:m(2.4, -.4, 8.6, 1.2, 1.2, .6, PAL.blyskj) end
		return R.duszek(o, { prog = .5 })
	end },
}

-- ---------- teren za ścianami: pagórki dżungli, między nimi rzeka i mgła ----------
local Kr = require(script.Parent.Krance)
local szum, los, glad = Kr.szum, Kr.los, Kr.gl
local function szach(fx, fy) return (floor(fx) + floor(fy)) % 2 end
C.TEREN = {
	mrok = PAL.a1spodc, zasieg = 34, lip = 5, drzewa = { "azt1" },
	grunt = {
		{ b = { PAL.a1traw, PAL.a1trawc, PAL.a1lim }, g = function(fx, fy, w, px, py) return szach(fx, fy) == 0 and 1 or w == 3 and (px * 7 + py * 13) % 41 == 0 and 3 or 2 end },
		{ b = { PAL.a1spod, PAL.a1spodc, PAL.a1mch }, g = function(fx, fy, w, px, py) return w == 5 and (px * 7 + py * 13) % 29 == 0 and 3 or szach(fx, fy) == 0 and 1 or 2 end },
		{ b = { PAL.a1wod, PAL.a1tur, PAL.a1wodj }, g = function(fx, fy, w, px, py) if w < 5 and py == 10 + w * 3 and px > 12 + w * 3 and px < 30 + w * 2 then return 3 end return w % 5 == 4 and 2 or 1 end },
		{ b = { PAL.a1kam, PAL.a1kamc, PAL.a1mch }, g = function(fx, fy, w) if (fx < .08 or fy < .08) then return 2 end return w % 4 == 0 and szach(fx, fy) == 0 and 3 or 1 end },
	},
	s = { { PAL.a1gli, 8 }, { PAL.a1glic, 7 }, { PAL.a1kamc, 6 } },
	h = function(a, b, d)
		local rz = abs(szum(a / 16, b / 16, 5) - .5) -- rzeka wije się między wzgórzami
		if rz < .035 and d > 4 then return -1.5, 3 end
		local n = szum(a / 7, b / 7, 3) * glad(1, 10, d)
		local z = floor(n * 6) * 1
		local s = szum(a / 9 + 50, b / 9, 6) if d > 7 and s > .74 then return 2 + floor((s - .74) * 24) * 1.5, 4 end -- zarośnięte schodki dawnych budowli
		return z, szum(a / 5, b / 5, 9) > .5 and 2 or 1
	end,
	r = function(a, b, d, z, g, cap, ile) if g == 3 or cap < 8 or los(a, b, 21) > (g == 4 and .05 or .3) then return nil end return floor(los(a, b, 22) * ile) + 1, floor((los(a, b, 23) - .5) * 26), floor((los(a, b, 24) - .5) * 14) end,
}
return C
