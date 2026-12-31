--!native
--!optimize 2
-- Bagno: rzeczy, które stoją na planszy (0,1 klocka): rupiecie, krata z korzeni, tama bobrów, skrzynie, kamienna ropucha ze skarbem, ołtarzyk, schowki, drogowskaz, chochla i strój kucharza.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local E = {}
local sin, cos, pi, max = math.sin, math.cos, math.pi, math.max
local INK, PAP, SL = PAL.tusz, PAL.papier, PAL.l2sluz
local KO, MECH, MJ, BL, BC = PAL.l2kora, PAL.mech, PAL.mechj, PAL.l2bloto, PAL.l2blotoc
local function owal(o, x, y, z, w, d, h, c) o:m(x, y, z, w, d * .52, h, c) o:m(x, y, z, w * .56, d, h, c) o:m(x, y, z, w * .84, d * .84, h, c) end
local function palka(o, x, y, h, k) o:m(x, y, 0, .8, .8, h, MECH) o:m(x, y, h * .6, 1.7, 1.7, h * .3, k or PAL.skrzynia) end -- pałka wodna
local function osc(o, x, y, z, k) o:m(x, y, z, 9 * k, 1, 1, PAP) for i = -2, 2 do o:m(x + i * 1.6 * k, y, z, .7, (4.8 - math.abs(i) * .7) * k, .8, PAP) end o:m(x - 5 * k, y, z, 2.6 * k, 2.8 * k, 1.6, PAP) o:m(x + 5 * k, y, z, 1, 4 * k, 1, PAP) o:m(x - 5.4 * k, y - .8 * k, z + 1.5, .7, .7, .3, INK) end

-- ---------- skrzynie: rybacka skrzynka z liną; ukryta = oblepiona błotem; po bossie = olbrzymia małża ----------
function E.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.8 or 1.25)
	if zl then
		owal(o, 0, 0, 0, 19, 14, 2, BC) owal(o, 0, 0, 1.6, 17, 13, 3, PAL.fioletc) owal(o, 0, -.4, 4.2, 15.4, 11.6, 1.6, PAL.roz) for i = -3, 3 do o:m(i * 2.4, -6.6 + math.abs(i) * .7, 1.6, 1.5, 1.6, 4.4, i % 2 == 0 and PAL.fioletj or PAL.fiolet) end
		if e > 0 then owal(o, 0, 0, 5.4, 6, 6, 5, PAP) o:m(-1.2, -1, 10.2, 2, 2, .7, PAL.blyskj) for i = 0, 5 do local a = i * pi / 3 o:m(cos(a) * 5, sin(a) * 3.6, 5.6, 2, 2, 1.2, i % 2 == 0 and PAL.zloto or PAL.blyskj) end end
		local w = o:at(0, .58, .56, 0, 1, e * -24) owal(w, 0, -5.8, 0, 17, 13, 2.6, PAL.fioletc) owal(w, 0, -5.4, 2.4, 14, 10.4, 2, PAL.fiolet) owal(w, 0, -4.8, 4.2, 9.6, 6.6, 1.4, PAL.fioletj) for i = -3, 3 do w:m(i * 2.4, -12 + math.abs(i) * .7, -.4, 1.5, 1.8, 3.2, i % 2 == 0 and PAL.fioletj or PAL.fiolet) end
		w:m(4, -6, 4, 3.6, 3, 1, MJ) w:m(-5, -3, 4, 2.6, 2.6, .8, MECH)
		return R.duszek(o, { prog = .5, hatch = true })
	end
	local a, b = uk and BC or PAL.drzewo7, uk and BL or PAL.drzewo5
	if uk then owal(o, 0, 0, 0, 22, 17, 1.6, BC) owal(o, 0, 0, 1.2, 19, 14, .8, BL) end
	o:m(0, 0, 0, 15, 10, 7, a) for i = 0, 1 do o:m(0, 0, 1.2 + i * 3, 15.5, 10.5, 1.2, b) end for q = -1, 1, 2 do o:m(q * 6.6, 0, 0, 1.6, 11, 7.2, KO) o:m(q * 8, 0, 3.4, 1.2, 5, 1.2, PAL.krem) end
	if e > 0 then o:m(0, 0, 6.4, 12.6, 8, .9, PAL.zloto) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 7, 2, 2, 1, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	w:m(0, -5, 0, 15.6, 10.8, 1.8, a) w:m(0, -5, 1.6, 13.8, 8.6, 1.2, a) for q = -1, 1, 2 do w:m(q * 6.6, -5, 0, 1.7, 11.3, 2.6, KO) end
	owal(w, uk and 3 or -2.6, -5, 2.7, 6, 5.4, .7, uk and MECH or PAL.zielj) w:m(uk and 3 or -2.6, -5, 3.3, 1.8, 1.8, .9, uk and PAL.fiolet or PAL.roz) w:m(3.6, -8.4, 2.6, 4, 2.4, .7, MJ)
	-- pływak zamiast zamka
	w:m(0, -10.8, -2.2, 2.6, 1.2, 2.2, PAL.czer) w:m(0, -10.8, -.1, 2.6, 1.2, 1.6, PAP)
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę zarasta korzeniami mangrowca; e = wysokość 0..6
function E.krata(e, pion, sr)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 5, 10, .9, BC) o:m(.6, 1.4, .8, 3.4, 6, .5, BL)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4
	for i = -1, 1 do
		-- każdy korzeń krzywi się po swojemu i kończy szpicem
		local n = h // 4
		for k = 0, n do local x = sin(k * 1.3 + i * 2) * 1.1 o:m(x, i * 3.3 + cos(k * 1.1 + i) * .7, .8 + k * 4, 2.7 - k * .2, 2.7 - k * .2, 4.3, (k + i) % 3 == 0 and PAL.wrogj or KO) end
		local x, y = sin(n * 1.3 + i * 2) * 1.1, i * 3.3 + cos(n * 1.1 + i) * .7
		o:m(x, y, 4.6 + n * 4, 1.4, 1.4, 1.6, PAL.kartonj) o:m(x, y, 6 + n * 4, .7, .7, 1.2, PAL.krem)
	end
	if e > 2 then for i = 0, 1 do o:at(0, 0, .5 + i * .9, 0, 1, i == 0 and 14 or -18):m(1.2 - i * 2.2, 0, 0, 1.2, 10.4, 1.4, KO) end o:m(1.9, -2.6, 9, .8, 2.4, 5, MJ) o:m(-1.9, 3, 12, .8, 2, 4, MECH) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- tama bobrów zasłania ukryte przejście; u = ile razy oberwała
function E.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 15, 40, u > 1 and 3 or 5, BC) if u < 2 then o:m(0, 0, 4.6, 12, 38, 5, BL) end
	for w = 0, 3 do for i = 0, 4 do
		if not (u == 1 and w > 2) and not (u > 1 and w > 0) then
			local s = o:at(((w + i) % 2 * 2 - 1) * .22 * (3.4 - w), -1.5 + i * .74 + w % 2 * .2, .34 + w * .5, (i * 37 + w * 61) % 50 - 25 + 90, 1, (i + w) % 3 * 7 - 7)
			s:m(0, 0, 0, 14, 3, 3, ({ KO, PAL.wrogj, PAL.pien })[(i + w * 2) % 3 + 1]) for q = -1, 1, 2 do s:m(q * 7.2, 0, .3, .7, 2.3, 2.3, PAL.kartonj) end
		end
	end end
	for _, q in { { 5, -9, 9 }, { -4, 6, 14 }, { 5, 12, 7 } } do if u == 0 or q[3] < 8 then o:m(q[1], q[2], q[3], 4, 5, 2.4, q[3] > 10 and MJ or MECH) end end
	-- szczeliny, przez które widać, że z tyłu coś jest
	for _, q in { { -11, 5 }, { -2, 9 }, { 8, 4 } } do o:m(7.6, q[1], q[2], .5, 1.1, 5, INK) end
	palka(o, 3, -18, 15) palka(o, -3, 17, 17)
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- rupiecie: 1 pałki wodne, 2 grzyb, 3 spróchniały pniak, 4 gliniany garnek z lilią ----------
E.RUP = { 1, 1, 2, 3, 4 }
E.RUPKOL = { { MECH, PAL.skrzynia, MJ }, { PAL.fiolet, PAL.krem, PAL.fioletj }, { KO, MJ, PAL.kartonj }, { PAL.murc, PAL.zielj, PAL.l2wodaj } }
function E.rupiec(typ, f)
	local o = R.model(f * 11 - 20, 1.1)
	if typ == 1 then
		o:m(0, 0, 0, 8, 7, 1.4, BC) for i = 0, 5 do local a = i * pi / 3 + f palka(o, cos(a) * 3.4, sin(a) * 3, 8 + (i * f) % 4 * 2.2) end for i = 0, 3 do local a = i * pi / 2 + f o:at(cos(a) * .3, sin(a) * .3, 0, math.deg(a) + 90, 1, -22):m(0, 0, 0, 1.4, .7, 8 + i, i % 2 == 0 and MJ or PAL.l2lisc) end
	elseif typ == 2 then
		local K, J = ({ PAL.fiolet, PAL.guzik, PAL.fioletc })[f], ({ PAL.fioletj, PAL.zielj, PAL.fiolet })[f]
		owal(o, 0, 0, 0, 4.6, 4.6, 7, PAL.krem) owal(o, 0, 0, 6.2, 13, 13, 2.2, K) owal(o, 0, 0, 8.3, 9.6, 9.6, 1.8, K) owal(o, 0, 0, 10, 5, 5, 1, J) for _, q in { { -3.4, -3.2 }, { 3.4, -1 }, { 0, 3.4 } } do o:m(q[1], q[2], 10, 1.8, 1.8, .4, SL) end
		o:m(5.6, -3.4, 0, 1.6, 1.6, 3, PAL.krem) owal(o, 5.6, -3.4, 2.8, 5, 5, 1.4, K)
	elseif typ == 3 then
		owal(o, 0, 0, 0, 14, 14, 3, KO) owal(o, 0, 0, 2.6, 11.6, 11.6, 4 + f, KO) owal(o, 0, 0, 6.4 + f, 8.4, 8.4, .5, PAL.kartonj) owal(o, 0, 0, 6.7 + f, 5, 5, .4, INK) for i = 0, 2 do o:m(-5 + i, -4.6 + i * 1.4, 2 + i * 2, 4, 3.4, .9, i % 2 == 0 and PAL.krem or MJ) end o:m(4, 3.6, 6 + f, 4, 4, 1.4, MJ) o:m(4.6, -4.4, 1, 3, 2, 4, MECH)
	else
		owal(o, 0, 0, 0, 9, 9, 2, PAL.murc) owal(o, 0, 0, 1.8, 12.6, 12.6, 5.4, PAL.mur) owal(o, 0, 0, 3.4, 12.9, 12.9, 1.4, f == 2 and PAL.nieb or PAL.guzik) owal(o, 0, 0, 7, 9, 9, 1, PAL.murc) owal(o, 0, 0, 7.8, 10.6, 10.6, 1.4, PAL.mur) owal(o, 0, 0, 9.1, 8, 8, .3, PAL.l2woda) owal(o, -.8, 0, 9.4, 5, 4.6, .5, PAL.zielj) o:m(-.8, 0, 9.8, 2, 2, 1.2, PAL.roz)
	end
	return R.duszek(o, { prog = .5 })
end

-- ---------- strzeżona skrzynia: kamienna ropucha z kocimi uszami, która połknęła skarb; stan 1 = patrzy na czerwono, 2..5 = otwiera pysk ----------
function E.strongbox(stan, f)
	local o = R.model(0, 2.1)
	local A, J = PAL.skala, PAL.skalaj
	owal(o, 0, 0, 0, 20, 17, 1.8, BC) o:m(0, .4, 1.4, 17, 13.4, 1.4, PAL.kanalc)
	for q = -1, 1, 2 do o:m(q * 7.2, 1.6, 2.4, 4, 7.4, 5, A) o:m(q * 7, -4.6, 2.4, 3.6, 4, 2.4, J) for i = -1, 1 do o:m(q * 7 + i * 1.2, -6.8, 2.4, .8, 1, 1.6, A) end end
	o:m(0, .4, 2.6, 12.6, 11.4, 5, A) o:m(0, -5.6, 3.2, 10, 1, 3, J)
	local roz = max(0, stan - 1)
	if roz > 0 then o:m(0, 0, 7.6, 11, 9.4, .8, INK) o:m(0, -.4, 8, 9.6, 8, .8 + roz * .3, PAL.zloto) for i = 0, 4 do o:m(-3.6 + i * 1.8, (i % 2) * 3 - 2.6, 8.8 + roz * .3, 1.6, 1.6, .9, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	local w = o:at(0, .58, .78, 0, 1, roz * -17)
	w:m(0, -5.6, 0, 13.4, 12, 2.6, A) w:m(0, -5.2, 2.6, 11, 9.6, 1.6, A) w:m(0, -11.7, .2, 11.6, .6, .8, INK) for i = -2, 2 do w:m(i * 2.4, -11.6, -.9, .9, .7, 1.1, PAP) end
	for q = -1, 1, 2 do
		w:m(q * 3.8, -7.6, 3.4, 3.8, 4, 3.4, A) w:m(q * 3.8, -9.8, 4.2, 2.6, .5, 2, stan == 1 and (f % 2 == 0 and PAL.czer or PAL.czerj) or stan == 0 and INK or PAL.zloto) if stan == 1 then w:m(q * 3.8, -10.1, 4.2, .8, .3, 2, INK) elseif stan == 0 then w:m(q * 3.8, -10, 4.9, 2.6, .3, .6, J) end
		w:m(q * 3.8, -6.4, 6.6, 2.6, 2, 1.8, J) w:m(q * 3.8, -6.4, 8.2, 1.3, 1.4, 1.2, J) -- kocie uszy
	end
	w:m(-2, -3, 4.1, 5, 4.4, .8, MJ) w:m(4.6, -2, 2.6, 3, 5, 2, MECH) o:m(-8.6, 3, 5, 1.6, 4, 3, MECH) w:m(0, -12, -.4, 2.6, .7, 2.6, PAL.zloto) w:m(0, -12.4, .2, .9, .4, 1.2, INK)
	for q = -1, 1, 2 do palka(o, q * 9.4, 5.6 + q, 13) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- ---------- koci ołtarzyk: pień z ością na liściu lilii, omszały kot i słoiki ze świetlikami; 0 = czeka, 1 = fale, 2 = zgasł ----------
function E.oltarz(stan, f)
	local o = R.model(0, 1.8)
	owal(o, 0, 0, 0, 22, 20, 1.8, BC) for i = 0, 5 do local a = i * pi / 3 + .4 o:at(cos(a) * .8, sin(a) * .74, 0, math.deg(a)):m(0, 0, 0, 5.4, 2.6, 2.6, KO) end owal(o, 0, 0, 1.4, 15, 14, 7, KO) owal(o, 0, 0, 8.2, 15.6, 14.6, 1.2, PAL.kartonj) owal(o, 0, 0, 9.3, 11, 10, .3, PAL.karton)
	for _, q in { { -5.6, -5.4, 4 }, { 6, -4.6, 5 }, { 7, 2, 3 } } do o:m(q[1], q[2], q[3], 2.4, 1.6, 4, MJ) end
	owal(o, 0, -2, 9.6, 10.4, 7.4, .7, PAL.zielj) o:m(3.6, 1, 9.6, 2, 2, .8, PAL.zielj) osc(o, -.2, -2.2, 10.2, .9)
	-- słoiki: świetliki latają, w walce czerwienieją
	for q = -1, 1, 2 do
		o:m(q * 7.4, 1.6, 9.4, 3, 3, 4, PAL.oslonaj) o:m(q * 7.4, 1.6, 13.2, 2.4, 2.4, .9, PAL.pien) local s = stan == 1 and PAL.czer or stan == 0 and SL or PAL.latarnia
		o:m(q * 7.4 - .7, -.1, 10.2 + (f + (q > 0 and 1 or 0)) % 2 * 1.2, 1, .4, 1, s) o:m(q * 7.4 + .7, -.1, 11.6 - (f + (q > 0 and 1 or 0)) % 2 * 1.2, 1, .4, 1, s)
	end
	local K, O_ = stan == 1 and PAL.mrokj or PAL.skala, stan == 1 and PAL.czer or stan == 0 and PAL.zloto or PAL.latarnia
	o:m(0, 5.4, 9.4, 7, 5, 8, K) o:m(0, 2.6, 9.4, 5.6, 2, 2, K) o:m(0, 4.8, 17, 8.4, 6.4, 5.6, K) for q = -1, 1, 2 do o:m(q * 2.9, 5, 22.4, 2.6, 2.2, 1.6, K) o:m(q * 3.1, 5, 23.8, 1.4, 1.4, 1.4, K) o:m(q * 2, 1.5, 19.2, 1.6, .5, 1.6, O_) end o:m(0, 1.4, 18, 1, .5, .7, PAL.roz)
	o:m(-2, 5.4, 22.5, 3, 4, .8, MJ) o:m(3.4, 6, 13, 1.6, 4, 4.4, MECH) for q = -1, 1, 2 do o:m(q * 4.6, 1.4, 18.4, 2, .4, .4, PAP) end
	palka(o, -8.6, 6, 16) palka(o, 8.8, 6.6, 13)
	return R.duszek(o, { prog = .5, hatch = stan ~= 0 })
end
-- ---------- drogowskaz do obozu ----------
function E.powrot()
	local o = R.model(20, 1.35)
	owal(o, 0, 0, 0, 9, 8, 1.8, BC) palka(o, -3.4, 2.4, 11) palka(o, -4.6, .6, 8)
	local p = o:at(0, 0, .1, 0, 1, 0, 5) p:m(0, 0, 0, 2.8, 2.8, 23, KO) p:m(0, 0, 4, 3.3, 3.3, 1.2, PAL.krem) p:m(0, 0, 6, 3.3, 3.3, 1.2, PAL.krem)
	p:m(1.4, -1.8, 13.4, 16, 1.4, 5.4, PAL.wieko) p:m(10, -1.8, 14.4, 2.8, 1.4, 3.4, PAL.wieko) p:m(1.4, -1.7, 13, 16.6, 1, .7, PAL.skrzynia) p:m(-5, -2, 17.6, 4, 1.9, 1.2, MJ)
	p:m(-.6, -2.7, 14.4, 3.2, .5, 2.2, PAL.krem) for i = -1, 1 do p:m(-.6 + i * 1.6, -2.7, 16.9, 1.1, .5, 1.1, PAL.krem) end
	-- latarnia na wysięgniku
	p:m(-3.6, 0, 21.6, 8, 1.2, 1.2, KO) p:m(-7, 0, 19.8, .5, .5, 2, INK) p:m(-7, 0, 15.6, 3, 3, 3.6, PAL.swiatlo) p:m(-7, 0, 19, 3.8, 3.8, 1, PAL.latarnia) p:m(-7, 0, 14.8, 3.6, 3.6, .9, PAL.latarnia)
	return R.duszek(o, { prog = .5 })
end

-- ---------- schowki: wygląd nie mówi, jak dobry jest łup ----------
local function zlotko(o, x, y, z) o:m(x, y, z, 2, 2, .9, PAL.zloto) o:m(x + 1.6, y + .8, z + .2, 1.6, 1.6, .8, PAL.blyskj) end
E.SCHOWKI = {
	{ n = "HOLLOW STUMP", dz = "drewno", rys = function(e)
		local o = R.model(18, 1.25)
		owal(o, 0, 0, 0, 16, 15, 2.6, KO) owal(o, 0, 0, 2, 12.6, 12, 8.6, KO) owal(o, 0, 0, 10.4, 10, 9.6, .5, PAL.kartonj) owal(o, 0, 0, 10.7, 7, 6.6, .4, INK) o:m(0, -6, 3, 5, .6, 5, INK) for q = -1, 1, 2 do o:m(q * 2.9, -6.2, 2.6, 1, .8, 5.6, PAL.wrogj) end
		for i, q in { { -5.4, -3.4, 5 }, { -5.8, -2.2, 7 }, { 5.8, 1, 6 } } do o:m(q[1], q[2], q[3], 4, 3.6, .9, i % 2 == 0 and PAL.fioletj or PAL.fiolet) end o:m(2.6, 4, 9.6, 6, 4.6, 1.8, MJ)
		if e == 1 then zlotko(o, 0, -8, 0) zlotko(o, -.4, 0, 11) else for q = -1, 1, 2 do o:m(q * 1.2, -6.4, 5.4, .9, .3, .9, PAL.blysk) end end -- ktoś tam siedzi i patrzy
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "TACKLE BOX", dz = "puszka", rys = function(e)
		local o = R.model(-16, 1.3)
		o:m(0, 0, 0, 14, 8.6, 6, PAL.nieb) o:m(0, 0, 0, 14.6, 9.2, 1.2, PAL.niebc) o:m(0, 0, 5, 14.5, 9.1, 1, PAL.stalj)
		if e == 1 then for i = 0, 1 do o:m(0, 1.6 - i * 3.4, 6 + i * 1.6, 13, 3.6, 1.4, PAL.niebj) for k = -1, 1 do o:m(k * 3.8, 1.6 - i * 3.4, 7.4 + i * 1.6, 1.8, 1.6, .9, ({ PAL.czer, PAL.zloto, SL })[k + 2]) end end zlotko(o, 6, -6.6, 0) end
		local w = o:at(0, .43, .6, 0, 1, e * -100) w:m(0, -4.3, 0, 14.4, 9, 2.4, PAL.nieb) w:m(0, -4.3, 2.4, 6, 1.4, 1.6, PAL.stal) w:m(0, -8.9, -1, 2.4, .8, 2, PAL.zloto) w:m(4, -4.3, 2.4, 3.4, 4.4, .5, PAP) w:m(4, -4.3, 2.8, 2, 1, .3, PAL.niebc)
		-- wędka oparta o skrzynkę
		local p = o:at(.86, .1, 0, 0, 1, -8, 16) p:m(0, 0, 0, 1.2, 1.2, 6, PAL.skora) p:m(0, 0, 6, .7, .7, 14, PAL.wieko) p:m(.9, -.6, 5, 1.6, 1.6, 1.8, PAL.stal)
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "SOGGY BOOT", dz = "szmata", rys = function(e)
		local o = R.model(30, 1.5)
		owal(o, 0, -1, 0, 14, 14, 1, PAL.l2wodaj) local b = e == 1 and o:at(.1, .1, .3, 10, 1, 0, 74) or o:at(0, 0, .06, 0, 1, 0, -6)
		b:m(0, 2, 0, 6.4, 6.6, 1.2, INK) b:m(0, -4, 0, 6.6, 7, 1.2, INK) b:m(0, 2, 1.2, 6, 6, 9.6, PAL.czerc) b:m(0, -3.6, 1.2, 6.2, 6.4, 4, PAL.czerc) b:m(0, -6.6, 1.2, 5, 1.6, 3, PAL.czer) b:m(0, 2, 10.4, 6.8, 6.8, 1.6, PAL.krem) b:m(0, 2, 11.9, 4.6, 4.6, .3, INK) b:m(2, -2.4, 5.2, 2.6, 3, .8, MJ) for i = 0, 1 do b:m(0, -1.2, 5.6 + i * 2.2, 4, .6, .8, PAP) end
		if e == 1 then zlotko(o, -7, -5, 0) zlotko(o, -8.6, -1, 0) o:m(-9, 3, 0, 3.4, 1.4, 1.2, PAL.niebj) o:m(-11, 3, 0, 1, 2.4, 1.4, PAL.niebj) else b:m(1.6, 1, 11.6, 1.6, 1.6, 1.8, PAL.zielj) for q = -1, 1, 2 do b:m(1.6 + q * .5, .2, 12.6, .5, .3, .6, INK) end end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "HERON NEST", dz = "szur", rys = function(e)
		local o = R.model(0, 1.3)
		for q = -1, 1, 2 do o:at(q * .4, 0, 0, 0, 1, 0, q * -9):m(0, 0, 0, 1.2, 1.2, 8, KO) end o:m(0, 4, 0, 1.2, 1.2, 8, KO)
		for i = 0, 11 do local a = i * pi / 6 o:at(cos(a) * .6, sin(a) * .56, .7 + i % 2 * .14, i * 30 + 82, 1, (i % 3 - 1) * 9):m(0, 0, 0, 7, 1.4, 1.6, ({ PAL.wieko, KO, PAL.kartonj })[i % 3 + 1]) end owal(o, 0, 0, 7, 12, 11, 1.6, PAL.skora) owal(o, 0, 0, 8.4, 9, 8, .4, PAL.sylw)
		if e == 1 then zlotko(o, -1, -1, 8.8) zlotko(o, 1.4, 1.6, 8.8) o:m(6.4, -6.4, 0, 2.6, 2.6, 1.4, PAL.oslonaj) else for i, q in { { -2.2, -.6 }, { 1.8, -1.4 }, { .2, 2 } } do owal(o, q[1], q[2], 8.6, 3.6, 3.6, 3, PAL.oslonaj) o:m(q[1] + .4, q[2] - 1.9, 9.6 + i % 2, .8, .3, .8, PAL.guzik) end end
		o:at(-.5, .3, 1, 30, 1, 0, -28):m(0, 0, 0, 1.4, .5, 5, PAL.skalaj)
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "SUNKEN BARREL", dz = "karton", rys = function(e)
		local o = R.model(-24, 1.35)
		owal(o, 0, 0, 0, 17, 15, 1, PAL.l2wodaj) owal(o, 0, 0, .6, 14, 13, .8, BC)
		local b = o:at(0, 0, .06, 0, 1, 12, 8) owal(b, 0, 0, 0, 11, 11, 10.4, PAL.skrzynia) owal(b, 0, 0, 2.4, 11.6, 11.6, 1.4, PAL.kanalc) owal(b, 0, 0, 7.4, 11.6, 11.6, 1.4, PAL.kanalc)
		if e == 1 then owal(b, 0, 0, 10.4, 9, 9, .4, INK) zlotko(b, -1, -1, 10.8) o:at(.9, -.6, .06, 20, 1, 0, 14):m(0, 0, 0, 8, 7.4, 1, PAL.wieko) else owal(b, 0, 0, 10.4, 9.8, 9.8, .8, PAL.wieko) b:m(0, 0, 11.2, 1.6, 8, .5, PAL.skrzynia) b:m(2.4, 1.4, 11.2, 4, 4.4, .9, MJ) end
		b:m(-3, -5.6, 3.8, 3, .6, 3, MJ) palka(o, 6.6, 5.4, 11) palka(o, 7.8, 3.8, 8)
		return R.duszek(o, { prog = .5 })
	end },
}

-- ---------- złota chochla i kucharz Gumbo ----------
function E.chochla(f)
	local o = R.model(35, 1.5)
	owal(o, 0, 0, 0, 9, 8, .7, PAL.zielj) local b = o:at(0, 0, .3 + f * .08, 0, 1, 16)
	owal(b, 0, -2, 0, 6.6, 6, 3, PAL.zloto) owal(b, 0, -2, 2.9, 4.8, 4.2, .3, PAL.zlotoc) b:m(0, 1.6, 2, 1.5, 3.4, 1.4, PAL.zlotoc) b:m(0, 3.4, 2.4, 1.3, 1.3, 11, PAL.zloto) b:m(0, 2.6, 13, 1.3, 3, 1.3, PAL.zloto) b:m(0, 1.2, 12, 1.3, 1.1, 1.8, PAL.zlotoc) if f == 0 then b:m(-1.6, -4.6, 2.4, 1, 1, 1, PAL.blyskj) b:m(.4, 3.4, 9, 1.6, .5, 1.6, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
E.KOT = { "kucharz", function(fut)
	return { fut = fut("bialy"), stroj = { t = PAL.papier, n = PAL.nieb, b = PAL.latarnia, szal = PAL.kosz },
		-- poplamiony fartuch z kieszenią na łyżki
		tulow = function(b) b:m(0, -3, -1, 6.6, .5, 7, PAL.zielj) b:m(0, -3.3, .4, 3.8, .4, 2.2, PAL.ziel) b:m(-1, -3.5, 1.8, .6, .4, 2.6, PAL.stalj) b:m(.4, -3.5, 1.8, .8, .4, 2, PAL.wieko) b:m(2.2, -3.4, 3.4, 1.4, .3, 1.2, PAL.mech) b:m(-2.4, -3.4, 4.4, 1, .3, 1, PAL.czerc) end,
		-- wysoka czapka kucharza, z której wystaje rybi ogon, i zielony wąs po zupie
		glowa = function(h)
			local k = h:at(0, .06, 1.1, 0, 1, 6, 5) k:m(0, 0, 0, 11.4, 10, 2.8, PAL.papier) k:m(0, 0, .3, 11.8, 10.4, .9, PAL.kosz) k:m(0, 0, 2.8, 13.4, 11.8, 4.4, PAL.papier) k:m(0, 0, 7, 10.6, 9.4, 1.8, PAL.papier) k:m(-3.6, -4, 5, 5.4, 5, 3.2, PAL.papier) k:m(4, 3, 5.4, 5.6, 5, 3.6, PAL.papier) k:m(2.6, -1, 8.6, 1.6, 1.4, 3.2, PAL.niebj) k:m(2.6, -1, 11.4, 4.4, 1.2, 1.6, PAL.niebj) k:m(2.6, -1, 11.4, 1.4, 1.4, .9, PAL.nieb)
			for q = -1, 1, 2 do h:m(q * 2.3, -7, 1.4, 3.6, .7, 1.2, PAL.ziel) end
		end }
end }
return E
