--!native
--!optimize 2
-- Podziemia: wspólne rzeczy strefy THE UNDERWORLD (Pie1..Pie5 i baza Przystan.luau): wygląd skrzyń, krat, murów, schowków, drogowskazów i ołtarza, teren za ścianami, krajobraz w podróży, minimapa, tło okna mapy i muzyka bazy.
-- Czyta to Las.luau (Las.STREFA.pie), dalej biorą Tlo, TloTerenu, TloMapy i Miejsca. Czego tu nie ma, bierze się z Pustynia.luau. Kraina może mieć własne pole i wtedy ono wygrywa.
-- Ogień i lawa: czerwień, róż i żółć. Pomarańczowy należy do kotka gracza.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Pi = {}
local D = {}
Pi.DOM = D
local cos, sin, pi, max, min, floor, abs = math.cos, math.sin, math.pi, math.max, math.min, math.floor, math.abs
local INK, PAP, ZL = PAL.tusz, PAL.papier, PAL.zloto
local LAW, LAJ, LAC, ISK, KOS, KOC = PAL.i0law, PAL.i0lawj, PAL.i0lawc, PAL.i0iskr, PAL.i0kosc, PAL.i0koscc
local SKA, SKC, SKJ, SKD = PAL.i0ska, PAL.i0skac, PAL.i0skaj, PAL.i0skad
local ZEL, ZEJ, ZEC, DRE, DRC, DRJ, ROG = PAL.i0zel, PAL.i0zelj, PAL.i0zelc, PAL.i0dre, PAL.i0drec, PAL.i0drej, PAL.i0rog
local PUR, PUJ, PUC, DU, DUJ, DUC = PAL.i0pur, PAL.i0purj, PAL.i0purc, PAL.i0dusz, PAL.i0duszj, PAL.i0duszc
local function kr(o, x, y, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end
Pi.kr = kr
-- płomyk: x, y, z = podstawa, k = wielkość, f = klatka; zimny = ogień dusz
function Pi.plomien(o, x, y, z, k, f, zimny)
	local a, b, d = zimny and DUC or LAW, zimny and DU or LAJ, zimny and DUJ or ISK
	local v = f % 4
	kr(o, x, y, z, 3.4 * k, 2.4 * k, a) o:m(x + (v == 1 and .5 or v == 3 and -.5 or 0) * k, y, z + 2.2 * k, 2.2 * k, 2 * k, (1.8 + v % 2 * .7) * k, a) o:m(x + (v < 2 and .6 or -.6) * k, y, z + (3.8 + v % 2 * .7) * k, 1.1 * k, 1 * k, 1.3 * k, b)
	o:m(x, y - .9 * k, z, 2.2 * k, 2 * k, 1.8 * k, b) o:m(x, y - 1.2 * k, z, 1.2 * k, 1.8 * k, 1.1 * k, d)
end
local plo = Pi.plomien
-- czaszka kotka: k = wielkość, dol = czy ma żuchwę; oczy w podanej barwie
function Pi.czaszka(b, k, oczy)
	b = b:at(0, 0, 0, 0, k)
	b:m(0, .4, 1.6, 7, 6, 4.6, KOS) b:m(0, .2, 2.2, 8, 5, 2.8, KOS) b:m(0, -2.8, .6, 4.4, 2.4, 2.4, KOS) b:m(0, -2.6, 0, 3.6, 2, .8, KOC) b:m(0, -4.1, 2, 1, .5, .8, INK)
	for q = -1, 1, 2 do b:m(q * 1.9, -2.7, 2.6, 2.2, .6, 2.2, INK) if oczy then b:m(q * 1.9, -3, 3.1, 1, .5, 1.1, oczy) end b:m(q * 2.7, .4, 6, 1.9, 1.6, 1.8, KOS) b:m(q * 2.9, .4, 7.6, 1, 1.4, .9, KOC) b:m(q * 1.1, -4, .2, .6, .4, .9, PAP) end
end

-- ---------- wygląd domyślny ----------
-- skrzynia: osmalony kufer z różkami i złotym językiem zamka; e = uchylenie wieka 0..4, uk = ukryta (kamienna, świecą w niej dusze), zl = po bossie (karmin i złoto, ze skrzydłami)
function D.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.7 or 1.2)
	local a, b, w_ = zl and LAC or uk and SKC or DRE, zl and ZL or uk and SKJ or ZEL, zl and LAW or uk and SKA or DRJ
	o:m(0, 0, 0, 15, 10, 7, a) for q = -1, 1 do o:m(q * 6.4, 0, 0, 2, 10.8, 7.2, b) end o:m(0, 0, 0, 15.6, 10.6, 1.4, b)
	for q = -1, 1, 2 do o:m(q * 3.2, -5.1, 2.4, 3, .5, 2.6, w_) o:m(q * 3.2, -5.4, 3, 1.4, .4, 1.4, uk and DU or ISK) end -- zmrużone oczy
	if e > 0 then o:m(0, 0, 6.4, 12.6, 8, .9, uk and DUC or ZL) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 7, 2, 2, 1, i % 2 == 0 and (uk and DUJ or PAL.blyskj) or (uk and DU or PAL.zlotoc)) end end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	w:m(0, -5, 0, 15.4, 10.4, 2, a) w:m(0, -5, 2, 13.6, 8.6, 1.4, w_) w:m(0, -5, 3.4, 9, 5, .9, a) for q = -1, 1 do w:m(q * 6.4, -5, 0, 2.1, 11, 2.8, b) end
	for i = -2, 2 do w:m(i * 2.6, -10.2, -.9, 1, .6, 1.1, PAP) end -- ząbki pod wiekiem
	for q = -1, 1, 2 do local r = w:at(q * .5, -.5, .28, 0, 1, 0, q * 26) r:m(0, 0, 0, 2.2, 2.2, 1.8, zl and ZL or ROG) r:m(q * .3, 0, 1.6, 1.5, 1.5, 1.6, zl and PAL.blyskj or ROG) r:m(q * .2, 0, 3, .8, .8, 1.2, PAP) end
	w:m(0, -10.5, -2.4, 2.8, .9, 3.6, zl and PAP or ZL) w:m(0, -10.8, -2.2, 1, .6, 1.4, INK)
	if zl then for q = -1, 1, 2 do local s = o:at(q * .8, .1, .5, 0, 1, 0, q * (24 + e * 5)) s:m(q * 1.6, 0, 0, 3.4, 1, 3, ZL) s:m(q * 3.6, 0, 1.6, 3, 1, 2.6, ZL) s:m(q * 5.4, 0, 3.4, 2.2, 1, 2.2, PAL.blyskj) end end
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę: ze szczeliny z żarem wyrastają widły; e = wysokość 0..6
function D.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.4, 10, .7, SKC) o:m(0, 0, .7, 2, 9.6, .2, LAW) o:m(0, 0, .9, .9, 8, .1, ISK)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4
	for i = -1, 1 do o:m(0, i * 3.2, .8, 1.5, 1.5, h, ZEL) o:m(0, i * 3.2, h + .6, 1.1, 1.1, 2.6, ZEJ) o:m(0, i * 3.2, h + 3, .6, .6, 1.2, PAP) end
	o:m(0, 0, h - .6, 1.8, 9.4, 1.4, ZEC) if h > 9 then o:m(0, 0, h * .42, 1.8, 10, 1.4, ZEC) for q = -1, 1, 2 do o:m(0, q * 1.6, h * .42 + 2, 1.2, .8, 3, ZEJ) end kr(o, 1.4, 0, h * .42 - .8, 3, 2.6, KOS) o:m(3, -.7, h * .42 + .2, .4, .6, .8, INK) o:m(3, .7, h * .42 + .2, .4, .6, .8, INK) end
	return R.duszek(o, { prog = .5 })
end
-- popękana skała, w szparach widać żar; u = ile razy oberwała
function D.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, .2, 9, 34, u > 0 and 14 or 10, LAW)
	for w = 0, 2 do for i = 0, 3 - w % 2 do
		if not (u == 1 and w == 2) and not (u > 1 and w > 0 and i ~= 2) then
			o:m((w + i) % 2 - .5, -15 + i * 10 + (w % 2) * 5, w * 7.4, 13, 9.4, 7, (w + i) % 3 == 0 and SKJ or (w + i) % 3 == 1 and SKA or SKC)
			if (w * 2 + i) % 3 == 0 then o:m(6.6, -15 + i * 10 + (w % 2) * 5, w * 7.4 + 2, .5, 4, 3, LAC) o:m(6.9, -15 + i * 10 + (w % 2) * 5, w * 7.4 + 3, .4, 2, 1, LAJ) end
		end
	end end
	for _, q in { { -13, 6 }, { -3, 12 }, { 5, 4 }, { 12, 10 } } do o:m(6.8, q[1], q[2], .5, 1, 6, u > 0 and LAW or INK) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- rupiecie: 1 urna z popiołem i różkami, 2 czaszka ze świeczką, 3 słój z zagubioną duszą, 4 kosz samotnych skarpet
D.RUP = { 1, 2, 3, 1, 4 }
D.RUPKOL = { { PUR, PUC, PAL.i0popj }, { KOS, KOC, ISK }, { DU, DUJ, ZEL }, { DRE, PAL.czerj, PAL.fioletj } }
function D.rupiec(typ, f)
	local o = R.model(f * 13 - 20, 1.05)
	if typ == 1 then
		local a, b = ({ PUR, SKJ, LAC })[f], ({ ZL, LAW, KOS })[f]
		kr(o, 0, 0, 0, 7, 1.6, a) kr(o, 0, 0, 1.6, 11.4, 3, a) kr(o, 0, 0, 4.6, 13.4, 4, a) kr(o, 0, 0, 5.8, 13.8, 1.2, b) kr(o, 0, 0, 8.6, 9.6, 2, a) kr(o, 0, 0, 10.6, 6.4, 1.6, b) kr(o, 0, 0, 12.2, 9, 1.4, a) kr(o, 0, 0, 13.6, 6.4, .8, PAL.i0popj)
		for q = -1, 1, 2 do local r = o:at(q * .56, 0, .74, 0, 1, 0, q * 34) r:m(0, 0, 0, 2.4, 2.2, 2.4, ROG) r:m(q * .4, 0, 2.2, 1.4, 1.4, 2.2, ROG) o:m(q * 2.2, -6.7, 5.6, 1.8, .6, 1.4, INK) end o:m(0, -6.7, 3.6, 3.6, .6, .7, INK)
	elseif typ == 2 then
		Pi.czaszka(o, 1.35, f == 2 and LAJ or nil) o:m(0, .4, 8.4, 3, 3, 2 + f, PAP) o:m(1.5, .4, 8.6, 1, 1, 1.6 + f * .6, KOC) o:m(0, .4, 10.4 + f, .5, .5, .8, INK) o:m(0, .4, 11 + f, 1.2, 1.2, 1.8, ISK) o:m(0, .4, 12.6 + f, .7, .7, 1, LAJ)
	elseif typ == 3 then
		kr(o, 0, 0, 0, 11, 1.6, ZEL) kr(o, 0, 0, 1.6, 10, 8, DUC) kr(o, 0, 0, 9.6, 8, 1, ZEJ) kr(o, 0, 0, 10.6, 9.4, 1.8, ZEL) o:m(0, 0, 12.4, 2.4, 2.4, 1.4, ZEJ)
		o:m(0, -5.2, 3.4, 5.4, .6, 5, DU) o:m(0, -5.3, 2.4, 1.6, .5, 1.2, DU) o:m(-2.2, -5.3, 2.4, 1, .5, 1.2, DU) o:m(2.2, -5.3, 2.4, 1, .5, 1.2, DU) for q = -1, 1, 2 do o:m(q * 1.4, -5.7, 5.6, 1.1, .4, 1.7, INK) o:m(q * 1.9, -5.4, 8, 1.4, .5, 1.3, DU) end o:m(0, -5.7, 4.2, .9, .4, f == 2 and 1 or .5, INK)
	else
		kr(o, 0, 0, 0, 12, 5.6, DRE) kr(o, 0, 0, 1.8, 12.6, 1.1, DRJ) kr(o, 0, 0, 4.8, 13.4, 1.2, DRC)
		for i, k in { PAL.czerj, PAP, PAL.fioletj, DU, ZL } do local a = i * 1.3 + f o:at(cos(a) * .28, sin(a) * .28, .56, i * 40, 1, 18):m(0, 0, 0, 2.2, 2, 3 + (i + f) % 3, k) end
		local s = o:at(.62, -.3, .5, 0, 1, 0, 24) s:m(0, 0, -4, 2.2, 1.8, 5, ({ PAL.czerj, DU, ZL })[f]) s:m(.6, -.2, -5.4, 3.4, 1.8, 1.8, ({ PAL.czerj, DU, ZL })[f]) s:m(0, -.1, -2, 2.4, 2, .8, PAP) -- jedna wisi przez brzeg
	end
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia: sejf z pyskiem diabełka; stan 0 = zamknięty, 1 = trwa walka (świeci), 2..5 = otwiera się; f = klatka 0..3
function D.strongbox(stan, f)
	local o = R.model(0, 1.9)
	o:m(0, 0, 0, 20, 14, 1.6, SKC) o:m(0, 0, 1.6, 17, 11, 8, LAC) for q = -1, 1, 2 do o:m(q * 7.4, 0, 1.6, 2.4, 12, 8.2, ZEL) o:m(q * 7.4, -6.1, 5, 1.2, .4, 1.2, ZL) end
	-- pysk: nos, wąsy, kły i oczy
	local ok = stan == 1 and (f % 2 == 0 and PAL.blyskj or LAJ) or ISK
	o:m(0, -5.8, 2.2, 10, 1, 6.8, LAW) o:m(0, -6.6, 2.4, 6, 1.2, 2.6, LAJ) o:m(0, -7.3, 4.4, 1.6, .5, 1, INK) o:m(0, -7.3, 2.6, 4, .4, .6, INK) for q = -1, 1, 2 do o:m(q * 1.5, -7.5, 1.7, .9, .4, 1.4, PAP) o:m(q * 2.6, -6.5, 5.4, 2.4, .5, stan == 1 and 2 or .8, stan == 1 and ok or INK) o:at(q * .26, -.67, .8, 0, 1, 0, q * 22):m(0, 0, 0, 3, .5, .8, LAC) end
	local w = o:at(0, .55, .96, 0, 1, max(0, stan - 1) * -24)
	w:m(0, -5.6, 0, 17.4, 11.6, 2.8, LAC) w:m(0, -5.6, 2.8, 14, 8.6, 1.6, LAW) for q = -1, 1, 2 do w:m(q * 7.4, -5.6, 0, 2.5, 12.2, 3.4, ZEL) end
	-- rogi i uszy
	for q = -1, 1, 2 do w:m(q * 3.2, -7.4, 4.4, 2.6, 2, 2.4, LAC) w:m(q * 3.2, -7.4, 6.8, 1.3, 1.6, 1.4, LAC) local r = w:at(q * .64, -.5, .4, 0, 1, 0, q * 20) r:m(0, 0, 0, 3, 3, 2.4, ROG) r:m(q * .4, 0, 2.2, 2.2, 2.2, 2.4, ROG) r:m(q * .2, 0, 4.4, 1.4, 1.4, 2, KOS) end
	w:m(0, -5.6, 4.4, 2.6, 2.6, 1.4, ZL)
	if stan > 1 then o:m(0, 0, 9, 13, 8, .9, ZL) for i = 0, 2 do o:m(-4 + i * 4, i % 2 * 2 - 1, 9.8, 2, 2, 1, PAL.blyskj) end end
	return R.duszek(o, { prog = .5 })
end
-- ołtarzyk z ośćmi: stan 0 = czeka, 1 = płonie (fale), 2 = zgasł. Posążek kotka z różkami i krzywą aureolą
function D.oltarz(stan, f)
	local o = R.model(0, 1.7)
	o:m(0, 0, 0, 21, 21, 2, SKC) o:m(0, 0, 2, 16, 16, 6.4, SKA) for i = -1, 1 do o:m(i * 4.4, -8.2, 3.2, 2, .6, 3.6, stan == 1 and (i + f) % 2 == 0 and ISK or LAW) o:m(8.2, i * 4.4, 3.2, .6, 2, 3.6, stan == 1 and (i + f) % 2 == 0 and LAJ or LAC) end o:m(0, 0, 8.4, 19, 19, 2, SKJ)
	for q = -1, 1, 2 do
		o:m(q * 7, -3, 10.4, 2.2, 2.2, 1.2, ZEC) kr(o, q * 7, -3, 11.6, 4.6, 1.4, ZEL)
		if stan < 2 then plo(o, q * 7, -3, 13, stan == 1 and 1.1 or .62, f + q + 1, stan == 0) else o:m(q * 7, -3, 13, 2, 2, .4, INK) end
	end
	-- ryba na tacy: sama ość
	o:m(0, -3.4, 10.4, 10, 6, .8, ZL) o:m(0, -3.4, 11.2, 8, 1, 1, PAP) for i = -1, 2 do o:m(i * 1.6 - .4, -3.4, 11.2, .7, 4.4 - abs(i) * .5, .8, PAP) end o:m(-4.4, -3.4, 11.2, 2.4, 2.6, 1.6, PAP) o:m(-4.8, -4.8, 12, .7, .3, .7, INK) o:m(4.2, -3.4, 11.2, 1, 3.6, 1, PAP)
	local e = stan == 1 and (f % 2 == 0 and LAJ or PAL.blyskj) or stan == 0 and DU or INK
	o:m(0, 4.6, 10.4, 6.4, 5.4, 8, PAL.czarnyp) o:m(0, 1.8, 11, 2.4, .8, 5, PAL.czarny) o:m(0, 1.9, 15.6, 5, .8, 1.2, LAW) o:m(0, 4, 18.4, 7.4, 5.8, 5.4, PAL.czarnyp) o:m(0, .9, 19, 2.4, .8, 1.6, PAL.czarny)
	for q = -1, 1, 2 do o:m(q * 2.5, 4.4, 23.8, 2.2, 2, 2.6, PAL.czarnyp) o:m(q * 1.8, .9, 20.8, 1.7, .5, 1.5, e) local r = o:at(q * .1, .36, 2.38, 0, 1, 0, q * 14) r:m(q * .2, 0, 0, 1.2, 1.2, 1.4, ROG) r:m(q * .4, 0, 1.4, .7, .7, 1, KOS) end
	local a = o:at(.1, .44, 2.86, 0, 1, 0, 14) for i = 0, 7 do local v = i * pi / 4 a:m(cos(v) * 3, sin(v) * 2.4, 0, 1.6, 1.4, .8, stan == 2 and ZEJ or (i + f) % 4 == 0 and PAP or ZL) end
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do przystani, staje na arenie po bossie: deska z rybą i spokojna niebieska lampka
function D.powrot()
	local o = R.model(20, 1.3)
	o:m(0, 0, 0, 7, 6, 2, SKA) o:m(-2.6, -1.4, 0, 3, 3, 1.4, SKJ) o:m(0, 0, 0, 2.6, 2.6, 23, DRE) o:m(1, -1.6, 13.6, 15, 1.4, 5.8, DUC) o:m(9, -1.6, 14.8, 2.6, 1.4, 3.4, DUC) o:m(1, -2.4, 13.6, 15, .4, .8, DRC)
	-- rybka z oczkiem
	o:m(0, -2.5, 15.4, 6, .5, 2.4, PAP) o:m(0, -2.5, 14.9, 4, .5, 3.4, PAP) o:m(-4, -2.5, 15, 1.2, .5, 3.2, PAP) o:m(1.8, -2.8, 16.6, .8, .4, .8, INK)
	o:m(0, 0, 23, 4.4, 4.4, 1, ZEL) o:m(0, 0, 24, 3.4, 3.4, 3.4, DUJ) o:m(0, 0, 27.4, 4.4, 4.4, 1, ZEL) o:m(0, 0, 28.4, 2, 2, 1.2, ZEJ)
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz na następny poziom: czerwona strzałka z widełkami i czaszką na czubku
function D.naprzod(nr)
	local o = R.model(-24, 1.35)
	o:m(0, 0, 0, 7, 6, 2, SKA) o:m(2.8, -1.6, 0, 2.6, 2.6, 1.2, SKJ) o:m(0, 0, 0, 2.6, 2.6, 23, ZEL)
	o:m(-1, -1.6, 13, 16, 1.4, 7, LAW) o:m(-9.6, -1.6, 14.2, 2.4, 1.4, 4.6, LAW) o:m(-11.4, -1.6, 15.4, 1.8, 1.4, 2.2, LAW) o:m(-1, -2.4, 13, 16, .3, 1, LAC) o:m(-1, -2.4, 19, 16, .3, .9, LAC)
	for i = 1, nr do local x = (i - (nr + 1) / 2) * 4 o:m(x, -2.5, 14.8, 1.4, .5, 3.6, PAP) o:m(x + .5, -2.5, 14.2, 1, .5, 1, PAP) end
	Pi.czaszka(o:at(0, 0, 2.28), .95, ISK) for q = -1, 1, 2 do local r = o:at(q * .3, 0, 2.86, 0, 1, 0, q * 40) r:m(0, 0, 0, 1.4, 1.4, 2, ROG) r:m(0, 0, 1.8, .8, .8, 1.4, ROG) end
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: n = napis, rys(e) = obrazek (0 zamknięty, 1 otwarty), dz = dźwięk otwarcia
D.SCHOWKI = {
	-- kociołek z bulgoczącym sosem; po otwarciu wywrócony, a w środku łup
	{ n = "BUBBLING CAULDRON", dz = "puszka", rys = function(e)
		local o = R.model(12, 1.2)
		if e == 0 then
			for i = 0, 2 do local a = i * 2.1 + .5 o:m(cos(a) * 5, sin(a) * 5, 0, 1.8, 1.8, 3, ZEC) end for i = 0, 3 do local a = i * pi / 2 + .3 o:m(cos(a) * 3, sin(a) * 3, 0, 4, 1.6, 1.4, DRE) end
			kr(o, 0, 0, 2.4, 10, 2.4, ZEL) kr(o, 0, 0, 4.6, 14, 5.4, ZEL) kr(o, 0, 0, 10, 12, 1, ZEC) kr(o, 0, 0, 11, 14, 1.6, ZEJ) kr(o, 0, 0, 12.4, 11.6, .4, PUJ) for _, q in { { -2, 1, 3 }, { 2.4, -1.4, 2.2 }, { .6, 2.6, 1.6 } } do o:m(q[1], q[2], 12.8, q[3], q[3], q[3] * .6, PAL.chaosj) end
			for q = -1, 1, 2 do o:m(q * 7.4, 0, 7, 1.2, 2.6, 3.4, ZEC) end o:at(.3, .2, 1.1, 0, 1, 0, 24):m(0, 0, 0, 1.2, 1.2, 9, DRJ)
		else local b = o:at(0, .1, .62, 0, 1, 80) kr(b, 0, 0, -5, 10, 2.4, ZEL) kr(b, 0, 0, -2.6, 14, 5.4, ZEL) kr(b, 0, 0, 3, 14, 1.6, ZEJ) kr(b, 0, 0, 4.4, 11, .4, INK) o:m(0, -9, 0, 13, 7, .5, PUJ) o:m(-3, -13, 0, 7, 4, .4, PUJ) o:m(1, -9, .5, 3, 3, 1.4, ZL) end
		return R.duszek(o, { prog = .5 })
	end },
	-- szafka z aktami grzeszków; po otwarciu wysunięta szuflada i papiery
	{ n = "CABINET OF SINS", dz = "papier", rys = function(e)
		local o = R.model(-10, 1.2)
		o:m(0, 0, 0, 10.6, 9, 19, ZEL) o:m(0, 0, 19, 11.4, 9.8, 1, ZEJ)
		for i = 0, 2 do local wy = e == 1 and i == 1 and -5 or 0 o:m(0, -4.6 + wy / 2, 1 + i * 6, 9, .8 - wy, 5, ZEJ) o:m(0, -5.2 + wy, 3 + i * 6, 3, .6, 1, ZL) o:m(0, -5.1 + wy, 4.6 + i * 6, 4, .4, .9, PAP) if wy < 0 then for j = 0, 3 do o:m(0, -5 - j * 1.1 + 1, 11.4, 7, .4, 2.6 - j % 2, j == 1 and PAL.czerj or PAP) end end end
		if e == 1 then for _, q in { { -5, -10, 20 }, { 4, -12, -30 }, { 7, -7, 60 } } do o:at(q[1] * .1, q[2] * .1, 0, q[3]):m(0, 0, 0, 4, 3, .3, PAP) end else o:m(2, 1, 20, 5, 4, 1, PAP) o:m(1.6, 1.2, 21, 5, 4, .8, KOS) kr(o, -3, 0, 20, 3, 2.4, PAL.czerj) end
		return R.duszek(o, { prog = .5 })
	end },
	-- kosz, do którego trafiają wszystkie skarpetki zgubione w praniu
	{ n = "WHERE SOCKS GO", dz = "szmata", rys = function(e)
		local o = R.model(18, 1.2)
		local K = { PAL.czerj, PAP, PAL.fioletj, DU, ZL, PAL.roz }
		if e == 0 then kr(o, 0, 0, 0, 13, 8, DRE) for i = 0, 2 do kr(o, 0, 0, 1 + i * 2.6, 13.6, .8, i % 2 == 0 and DRJ or DRC) end kr(o, 0, 0, 8, 14.6, 1.4, DRC) for i = 0, 7 do local a = i * 2.4 o:at(cos(a) * i * .06, sin(a) * i * .06, .88 + (7 - i) * .03, i * 50, 1, 20):m(0, 0, 0, 3, 2.4, 3.4, K[i % 6 + 1]) end
		else local b = o:at(0, .2, .66, 0, 1, 84) kr(b, 0, 0, -4, 13, 8, DRE) kr(b, 0, 0, 4, 14.6, 1.4, DRC) kr(b, 0, 0, 5.4, 11, .3, INK) for i = 0, 8 do o:at(-.9 + i * .22, -1.1 + (i * 7 % 5) * .16, 0, i * 47):m(0, 0, 0, 4, 1.8, 1, K[i % 6 + 1]) end end
		return R.duszek(o, { prog = .5 })
	end },
	-- grill z kiełbaskami; po otwarciu pokrywa odrzucona
	{ n = "ETERNAL BARBECUE", dz = "puszka", rys = function(e)
		local o = R.model(-14, 1.25)
		for i = 0, 2 do local a = i * 2.1 + .4 o:at(cos(a) * .4, sin(a) * .4, 0, 0, 1, -sin(a) * 10, cos(a) * 10):m(0, 0, 0, 1.2, 1.2, 8, ZEC) end
		kr(o, 0, 0, 6.6, 9, 1.8, LAC) kr(o, 0, 0, 8.4, 13, 2.6, LAW) kr(o, 0, 0, 11, 13.6, .8, ZEJ)
		if e == 0 then kr(o, 0, 0, 11.8, 13, 2.6, LAW) kr(o, 0, 0, 14.4, 10, 1.8, LAC) kr(o, 0, 0, 16.2, 5, .8, LAC) o:m(0, 0, 17, 3, 1.4, 1.6, DRJ) for i = 0, 1 do o:m(3 + i, -1, 17 + i * 2.6, 2 - i * .4, 1.6, 1.8, PAL.i0popj) end
		else kr(o, 0, 0, 11.6, 11, .4, INK) for i = -1, 1 do o:m(i * 3, 0, 12, 1.8, 6, 1.6, i == 0 and PAL.czerj or DRJ) end plo(o, 3.6, 2, 12, .7, 1) local b = o:at(.5, -1.3, 0, 0, 1, 0) kr(b, 0, 0, 0, 13, 1.6, LAC) kr(b, 0, 0, 1.6, 9, 1.4, LAW) b:m(0, 0, 3, 3, 1.4, 1.4, DRJ) end
		return R.duszek(o, { prog = .5 })
	end },
	-- gargulec, który śpi na baczność
	{ n = "SLEEPY GARGOYLE", dz = "g_kamien", rys = function(e)
		local o = R.model(8, 1.25)
		o:m(0, 0, 0, 12, 11, 2.4, SKC) o:m(0, 0, 2.4, 10, 9, 1.4, SKA) o:m(0, .8, 3.8, 7, 6, 6, SKJ) for q = -1, 1, 2 do o:m(q * 2.4, -2.8, 3.8, 2.4, 3, 2, SKJ) o:m(q * 2.4, -2.2, 5, 2, 2, 4, SKA) local s = o:at(q * .34, .3, .8, q * -20, 1, 0, q * (e == 1 and 62 or 16)) s:m(q * 1, 0, 0, 1.2, 1, 6, SKC) s:m(q * 3, 0, 2, 3, .8, 4.6, SKA) s:m(q * 5, 0, 3.6, 2, .8, 3.6, SKA) end
		local h = o:at(0, -.1, .98 - (e == 1 and 0 or .06), 0, 1, e == 1 and -10 or 12) h:m(0, 0, 0, 7.6, 6, 5.6, SKJ) h:m(0, -3.2, .4, 3.6, 1.2, 2, SKA) for q = -1, 1, 2 do h:m(q * 2.6, .4, 5.4, 2.2, 2, 2.4, SKJ) h:m(q * 1.9, -3.1, 2.8, 2, .5, e == 1 and 1.7 or .5, e == 1 and ISK or INK) local r = h:at(q * .12, 0, .56, 0, 1, 0, q * 12) r:m(0, 0, 0, 1.2, 1.2, 2.4, ROG) end
		if e == 1 then h:m(0, -3.9, -.6, 2.4, .6, 1.4, INK) o:m(0, -5.8, 2.4, 6, 2, 1.4, ZL) o:m(1.4, -6.4, 3.8, 1.8, 1.4, .8, PAL.blyskj) end
		return R.duszek(o, { prog = .5 })
	end },
}
-- dziura w dół: szczelina z poświatą i łańcuchową drabinką; f = klatka 0..3
function D.dziura(f)
	local o = R.model(0, 1)
	for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 17, sin(a) * 17, 0, 8, 8, 1.6 + i * 7 % 5 * .8, ({ SKA, SKJ, SKC })[i % 3 + 1]) end
	for _, q in { { 30, 14, .1, SKD }, { 14, 30, .1, SKD }, { 24, 24, .1, SKD }, { 20, 9, .25, LAC }, { 9, 20, .25, LAC }, { 15, 15, .25, LAC }, { 12 - f % 2, 6, .4, LAW }, { 6, 12 - f % 2, .4, LAW } } do o:m(0, 0, q[3], q[1], q[2], .1, q[4]) end
	for q = -1, 1, 2 do for i = 0, 3 do o:m(q * 4, 12, i * 3.4, i % 2 == 0 and 1.8 or 1, i % 2 == 0 and 1 or 1.8, 3.2, ZEJ) end end for i = 0, 2 do o:m(0, 12, 3 + i * 4, 8, 1.2, 1.2, DRJ) end
	return R.duszek(o, { prog = .5 })
end
-- wyjście w górę: łańcuchowa drabina w słupie dziennego światła
function D.wyjscie(f)
	local o = R.model(0, 1)
	for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 13, sin(a) * 13, 0, 3, 3, .5, i % 2 == 0 and DU or DUC) end
	kr(o, 0, 0, 0, 20 + f % 2, .2, DUJ)
	for q = -1, 1, 2 do for i = 0, 15 do o:m(q * 4.4, 2, i * 4, i % 2 == 0 and 2.2 or 1.2, i % 2 == 0 and 1.2 or 2.2, 3.8, ZEJ) end end for i = 0, 9 do o:m(0, 2, 4 + i * 6, 8.8, 1.4, 1.4, DRJ) end
	return R.duszek(o, { prog = .5 })
end
-- znajdźka, gdy kraina nie ma własnej: bilet powrotny z pieczątką
D.ZNAJ = { n = "RETURN TICKET", rys = function(f)
	local o = R.model(24, 1.3)
	o:m(0, 0, 0, 11, 8, 1.2, SKA) local b = o:at(0, 0, .3 + (f % 2) * .05, 0, 1, -8) b:m(0, 0, 0, 10, .8, 6, f % 2 == 0 and ISK or PAL.blyskj) for i = 0, 2 do b:m(-5, 0, .8 + i * 1.9, .8, 1, .9, SKA) b:m(5, 0, .8 + i * 1.9, .8, 1, .9, SKA) end
	b:m(-1.6, -.6, 1.4, 3.6, .3, .6, LAC) b:m(-1.6, -.6, 2.6, 4.4, .3, .6, LAC) b:m(-1.6, -.6, 4, 4.4, .3, .8, LAW) b:m(2.8, -.6, 1.8, 2, .3, 1.5, PUR) for i = -1, 1 do b:m(2.8 + i * .9, -.6, 3.6, .6, .3, .7, PUR) end
	return R.duszek(o, { prog = .5 })
end }

-- ---------- teren za ścianami ----------
-- skalne tarasy, między nimi rzeki lawy i pojedyncze iglice; w dali wszystko ginie w fioletowej ciemności
Pi.TEREN = {
	mrok = PAL.i0noc, zasieg = 32, moc = .7, lip = 5, prog = 1,
	grunt = {
		{ b = { SKA, SKC, SKJ }, g = function(fx, fy, w, px, py) if (fx < .08 or fy < .08) and w % 3 == 0 then return 2 end return (px * 7 + py * 13) % 71 == 0 and 3 or 1 end },
		{ b = { PAL.i0popc, SKC, PAL.i0pop }, g = function(fx, fy, w, px, py) return (floor(fx) + floor(fy)) % 2 == 0 and 1 or w == 3 and (px * 7 + py * 13) % 41 == 0 and 3 or 2 end },
		{ b = { LAW, LAC, LAJ, ISK }, g = function(fx, fy, w, px, py) if w < 5 and py == 11 + w * 3 and px > 13 + w * 3 and px < 34 + w * 2 then return 4 end if (px + w * 5) % 23 < 5 and (py + w * 3) % 11 < 2 then return 3 end return w % 5 == 4 and 2 or 1 end },
	},
	s = { { SKC, 11 }, { SKA, 3 }, { SKC, 9 }, { LAC, 1 } },
	h = function(a, b, d)
		local Kr = require(script.Parent.Krance)
		local n, l = Kr.szum(a / 7, b / 7, 3), abs(Kr.szum(a / 9 + 20, b / 9, 5) - .5)
		if l < .055 and d > 2 then return -1.5, 3 end
		local ig = Kr.los(a // 2, b // 2, 9)
		if ig > .93 and d > 7 then return 5 + floor(ig * 80 % 5) * 1.5, 1 end -- iglica
		return floor(n * 5.4) * 1.5 * Kr.gl(1, 6, d) - (l < .09 and .5 or 0), Kr.szum(a / 4, b / 4, 9) > .58 and 2 or 1
	end,
}

-- ---------- krajobraz w podróży ----------
local function mo(rot, f, prog) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = prog or .4 }) end end
local function wal(o, x, y, z, w, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z, w * q[1], w * q[2], h, k) end end
-- skalna iglica z pierścieniami
local function iglica(o, x, y, h, w, bok) local b = o:at(x, y, 0, 0, 1, 0, bok or 0) local n = floor(h / 1.1) for i = 0, n do local r = w * (1 - i / (n + 1.4)) b:box((i * 3 % 4 - 1.5) * .07, 0, i * 1.1, r, r * .86, 1.15, ({ SKA, SKJ, SKC })[i % 3 + 1]) end end
local function ognik(o, x, y, z, k) wal(o, x, y, z, 1 * k, .7 * k, LAW) o:box(x, y - .1, z + .1, .5 * k, .6 * k, .5 * k, ISK) o:box(x + .1 * k, y, z + .7 * k, .5 * k, .4 * k, .6 * k, LAW) o:box(x + .2 * k, y, z + 1.2 * k, .25 * k, .25 * k, .4 * k, LAJ) end
local function pochodnia(o, x, y, h) o:box(x, y, 0, .5, .5, .3, ZEC) o:box(x, y, .3, .26, .26, h, ZEL) wal(o, x, y, h + .3, .9, .4, ZEJ) ognik(o, x, y, h + .7, 1) end
local function kosci(o, x, y, k) for i = 0, 2 do local z = o:at(x + (i - 1) * .9 * k, y, 0) for q = -1, 1, 2 do z:at(0, q * .7 * k, 0, 0, 1, q * -16):box(0, 0, 0, .3 * k, .3 * k, (2.2 - abs(i - 1) * .4) * k, KOS) end end o:box(x, y, 1.9 * k, 3 * k, .4 * k, .36 * k, KOC) end
local function drzewo(o, x, y, h, s) -- martwe, powykręcane drzewo z oczami w dziupli
	for i = 0, 4 do o:box(x + sin(i * 1.4) * .18 * s, y, i * h * .15, .95 - i * .12, .95 - i * .12, h * .16, i % 2 == 0 and DRC or DRE) end
	for i, q in { { -1, .5, 46 }, { 1, .62, -40 }, { -1, .74, 28 }, { 1, .42, -58 } } do local b = o:at(x, y, h * q[2], 0, 1, 0, q[3] * -1 * s) b:box(0, 0, 0, .34, .34, h * .34, DRC) b:at(0, 0, h * .32, 0, 1, 0, 34 * (i % 2 * 2 - 1)):box(0, 0, 0, .22, .22, h * .16, DRC) end
	for q = -1, 1, 2 do o:box(x + q * .17, y - .48, h * .3, .2, .1, .26, ISK) end
end
local function domek(o, x, y, w, h) -- domek diabełka: krzywe ściany, dach z rogami
	local b = o:at(x, y, 0, 0, 1, 0, 4) b:box(0, 0, 0, w, w * .8, h, PUC) b:box(0, -w * .41, .1, w * .3, .1, h * .5, INK) for q = -1, 1, 2 do b:box(q * w * .3, -w * .42, h * .5, w * .2, .1, h * .26, ISK) end
	for i = 0, 2 do b:box(0, 0, h + i * .55, w * (1.2 - i * .34), w * (1 - i * .28), .6, i % 2 == 0 and LAC or LAW) end for q = -1, 1, 2 do local r = b:at(q * w * .42, 0, h + .5, 0, 1, 0, q * 24) r:box(0, 0, 0, .46, .46, .9, ROG) r:box(q * .06, 0, .8, .28, .28, .7, KOS) end b:box(w * .22, w * .2, h + 1.2, .4, .4, 1.3, SKA)
end
Pi.OTOCZ = {
	drz = 5, nis = 3, barwa = PAL.i0lawj,
	rz = {
		mo(0, function(o) iglica(o, 0, 0, 7.4, 2.6) iglica(o, 1.9, -.4, 4, 1.6, 6) iglica(o, -1.7, .4, 3, 1.4, -6) end),
		mo(0, function(o) drzewo(o, 0, 0, 6.4, 1) o:box(1.2, -.6, 0, 1, .8, .5, SKA) end),
		-- skała jak głowa kota, z oczu bije żar
		mo(38, function(o) wal(o, 0, 0, 0, 5.4, 1.6, SKC) wal(o, 0, 0, 1.6, 5, 2.4, SKA) wal(o, 0, 0, 4, 4.2, .7, SKJ) for q = -1, 1, 2 do o:box(q * 1.4, .1, 4.5, 1.2, 1.1, 1, SKA) o:box(q * 1.5, .1, 5.5, .6, .8, .7, SKJ) o:box(q * 1, -2.1, 2.5, 1, .3, .7, LAW) o:box(q * 1, -2.24, 2.6, .5, .1, .4, ISK) end o:box(0, -2.3, 1.2, 2.2, .5, .5, LAC) o:box(0, -2.4, 1.9, .5, .4, .4, INK) end),
		mo(34, function(o) domek(o, -.8, 0, 2.8, 2.6) domek(o, 1.9, .5, 1.9, 1.8) pochodnia(o, 3.3, -.6, 1.8) end),
		mo(0, function(o) drzewo(o, -.6, .2, 5, -1) iglica(o, 1.6, 0, 3.4, 1.5, 4) end),
		-- żebra wielkiego stwora i czaszka
		mo(0, function(o) kosci(o, .6, 0, 1.6) Pi.czaszka(o:at(-2.7, -.3, 0, -40), 2.3, LAJ) end),
		-- wulkanik
		mo(0, function(o) for i = 0, 4 do wal(o, 0, 0, i * .7, 5.4 - i * .9, .72, i % 2 == 0 and SKC or SKA) end wal(o, 0, 0, 3.5, 1.4, .3, LAW) ognik(o, 0, 0, 3.7, 1.1) for _, q in { { -.4, -.9, 2.8, .9 }, { -.6, -1.4, 1.9, 1 }, { -.5, -1.9, 1, 1.1 }, { .8, -1.1, 2.4, .8 } } do o:box(q[1], q[2], q[3], .5, .8, q[4], LAW) end end),
		mo(0, function(o) pochodnia(o, 0, 0, 3) o:box(.9, -.4, 0, 1.1, .9, .6, SKA) end),
		mo(0, function(o) Pi.czaszka(o:at(0, 0, 0, 30), 1.9) o:box(1.5, -.3, 0, 1.4, .3, .3, KOS) end),
		mo(0, function(o) o:box(0, 0, 0, 2.6, 1.8, .9, SKA) o:box(.3, .1, .9, 1.5, 1.2, .7, SKJ) o:box(-1.7, -.5, 0, 1, .8, .5, SKC) o:box(1.6, -.6, 0, .7, .5, .16, LAW) end),
	},
	-- przed przystanią: łuk ze skały jak kocie uszy, dwa lampiony i niebieska poświata w środku
	brama = function()
		local o = R.model(45, 1)
		o:box(0, 1.6, 0, 6.4, .3, 5, SKD) o:box(0, 1.4, 0, 4, .2, 3.4, DUC) o:box(0, 1.3, 0, 2.6, .2, 2.4, DU) o:box(0, 1.2, 0, 1.4, .2, 1.4, DUJ)
		for q = -1, 1, 2 do for i = 0, 5 do o:box(q * (4 - i * i * .05), i % 2 * .2, i * .95, 2 - i * .12, 1.7, 1, ({ SKC, SKA, SKJ })[i % 3 + 1]) end o:box(q * 2.5, 0, 6.8, 1.7, 1.4, 1.1, SKA) o:box(q * 2.7, 0, 7.8, .9, 1.1, .9, SKJ) o:box(q * 5.8, -.4, 0, .8, .8, .4, ZEC) o:box(q * 5.8, -.4, .4, .3, .3, 2.8, ZEL) o:box(q * 5.8, -.4, 3.2, 1, 1, 1, DUJ) o:box(q * 5.8, -.4, 4.2, 1.3, 1.3, .3, ZEL) o:box(q * 5.8, -.4, 4.5, .5, .5, .4, ZEJ) end
		o:box(0, 0, 5.4, 7.4, 1.6, 1.4, SKC) o:box(0, -.2, 5.7, 5.2, 1.5, .8, SKA) for i = -1, 1 do o:box(i * 1.3, -1, 5.3 - i % 2 * .3, .3, .3, .8 + i % 2 * .4, SKJ) end
		o:box(0, -1, 6, 1.4, .1, .7, ZL) for i = -1, 1 do o:box(i * .5, -1, 6.8, .34, .1, .36, ZL) end -- złota łapka
		return R.duszek(o, { prog = .4 })
	end,
	niebo = { PAL.i0noc, SKD, PUC, LAC }, sl = DUJ, dal = SKD, sr = SKC, tr = PAL.i0popc, trc = SKC, sc = PAL.i0pop, scc = SKA, py = { LAJ, ISK },
}
-- horyzont: strop jaskini z soplami, lawospady i skalne miasto diabełków z tysiącem okienek
function Pi.OTOCZ.daleko(SZ, hh, S)
	local O = require(script.Parent.Obraz)
	local c, g = O.c, Random.new(4)
	local function mie(a, b, t) return R.u32(R.mix(R.hx(a), R.hx(b), t)) end
	local t1, t2, zar = mie(SKD, LAC, .35), S.dal, c(LAC)
	-- wielkie skalne kły, coraz cieńsze ku górze
	for i = 0, 8 do
		local x, w, od = floor(SZ * (i + .3) / 9) + g:NextInteger(-40, 40), g:NextInteger(30, 58), g:NextInteger(8, 110)
		for y = od, hh do local e = (y - od) / (hh - od) local s = floor(1 + w * e ^ 1.5) + (y // 9 + i) % 3 O.pkt(x - s, y, 2 * s, 1, t1) if y % 9 < 3 then O.pkt(x - s, y, floor(s * .5), 1, t2) end end
	end
	-- skały wiszące w powietrzu, a z nich leci lawa
	for i, q in { { .1, 66, 30 }, { .39, 52, 96 }, { .66, 74, 12 }, { .9, 46, 70 } } do
		local x, w, y0 = floor(SZ * q[1]), q[2], q[3]
		for y = 0, 34 do local s = floor(w * (1 - (y / 35) ^ 1.6) * (y < 4 and .8 + y * .05 or 1)) + (y // 5) % 2 * 2 O.pkt(x - s, y0 + y, 2 * s, 1, t2) if y < 3 then O.pkt(x - s, y0 + y, 2 * s, 1, mie(SKD, SKJ, .4)) end end
		local X = x + (i % 2 * 2 - 1) * floor(w * .45)
		for y = y0 + 2, hh - 30 do local s = 4 + (y // 11 + i) % 2 O.pkt(X - s, y, 2 * s, 1, zar) if (y + i * 5) % 13 < 6 then O.pkt(X - 2, y, 3, 1, c(LAW)) end if (y * 3 + i) % 29 == 0 then O.pkt(X - 1, y, 2, 3, c(ISK)) end end
	end
	-- skalne miasto
	local x = 0
	while x < SZ do
		local w, h = g:NextInteger(24, 62), g:NextInteger(60, 150)
		local y = hh - h
		O.pkt(x, y, w, h, t2)
		if g:NextNumber() < .5 then for i = 0, 9 do O.pkt(x + 1 + i // 2, y - 10 + i, 1 + i // 3, 1, t2) O.pkt(x + w - 2 - i // 2 - i // 3, y - 10 + i, 1 + i // 3, 1, t2) end -- rogate wieże
		elseif g:NextNumber() < .5 then for i = 0, w // 2 do O.pkt(x + i, y - i, w - 2 * i, 1, t2) end end
		for _ = 1, w * h // 420 do O.pkt(x + g:NextInteger(4, w - 6), y + g:NextInteger(6, h - 8), 2, 3, g:NextNumber() < .6 and c(ISK) or c(LAJ)) end
		x += w + g:NextInteger(-4, 26)
	end
end

-- ---------- tło minimapy ----------
Pi.MINI = { k = SKC, g = .7, t = .44, r = {
	function(o) for i = 0, 3 do o:box(0, 0, i * 1.6, 2.8 - i * .6, 2.6 - i * .55, 1.6, i % 2 == 0 and SKA or SKJ) end o:box(1.6, -.6, 0, 1.2, 1.1, 2, SKA) end,
	function(o) wal(o, 0, 0, 0, 4.8, .3, LAC) wal(o, -.3, .2, .3, 3.2, .1, LAW) o:box(.6, -.5, .4, .9, .7, .1, ISK) end,
	function(o) o:box(0, 0, 0, .9, .9, 3, DRC) for i, q in { -44, 38, -14 } do o:at(0, 0, 1.4 + i * .5, 0, 1, 0, q):box(0, 0, 0, .5, .5, 2.6, DRC) end end,
	function(o) o:box(0, 0, 0, 2.6, 2.2, 1.6, KOS) o:box(-.5, -1.15, .7, .6, .1, .6, INK) o:box(.5, -1.15, .7, .6, .1, .6, INK) for q = -1, 1, 2 do o:box(q * .9, 0, 1.6, .7, .7, .7, KOS) end end,
	function(o) o:box(0, 0, 0, 2.8, 2.2, 1.4, SKA) o:box(.3, .1, 1.4, 1.8, 1.4, .7, SKJ) end,
	function(o) o:box(0, 0, 0, 2.8, 2.4, 2.4, PUC) o:box(-.6, -1.24, 1, .6, .1, .7, ISK) o:box(.6, -1.24, 1, .6, .1, .7, ISK) for i = 0, 1 do o:box(0, 0, 2.4 + i * .8, 3.4 - i * 1.4, 3 - i * 1.2, .8, i == 0 and LAC or LAW) end end,
} }

-- ---------- tło okna mapy ----------
-- wielka jaskinia: u góry strop z soplami i jedna dziura, przez którą widać nocne niebo, na dole tarasy i rzeki lawy, a między krainami kamienny szlak z kości
function Pi.MAPA(w, h, q, T)
	local O = require(script.Parent.Obraz)
	local c, g, mie, mo, wal, MA = O.c, Random.new(13), T.mie, T.mo, T.wal, T.ma
	local hz, NOCB = q.hz, R.mix(R.hx(PAL.i0noc), R.hx(PUC), .35)
	T.przejscie(w, 0, hz + 22, { c(PAL.i0noc), c(SKD), mie(SKD, PUC, .6), mie(PUC, LAC, .5), mie(LAC, LAW, .35) })
	-- skalne miasto na horyzoncie
	local x = 0
	while x < w do local sz, wy = g:NextInteger(14, 34), g:NextInteger(floor(hz * .12), floor(hz * .5)) local k = mie(SKD, PUC, .25 + g:NextNumber() * .25) O.pkt(x, hz + 12 - wy, sz, wy + 20, k) for i = 0, 4 do O.pkt(x + i // 2, hz + 7 - wy + i, 1 + i // 2, 1, k) O.pkt(x + sz - 1 - i // 2 - i // 2, hz + 7 - wy + i, 1 + i // 2, 1, k) end for _ = 1, sz * wy // 150 do O.pkt(x + g:NextInteger(2, sz - 4), hz + 14 - wy + g:NextInteger(0, max(1, wy - 6)), 1, 2, c(g:NextNumber() < .6 and ISK or LAJ)) end x += sz + g:NextInteger(-3, 12) end
	-- otwór w stropie: kawałek kociego nieba i słupy światła
	local mx, my, r = q.mx, q.my, q.mr
	for y = my, hz + 34 do local s = floor(r * (1 + (y - my) / hz * 1.6)) for i = mx - s, mx + s do if (i + y * 2) % 5 == 0 or (abs(i - mx) < s * .5 and (i + y) % 4 == 0) then O.pkt(i, y, 1, 1, c(DU)) end end end
	T.elipsa(mx, my, r * 1.9, r * 1.35, c(PAL.i0noc)) T.elipsa(mx, my, r * 1.6, r * 1.1, c(PAL.mapa)) T.elipsa(mx, my, r * 1.6, r * 1.1, c(PAL.mapaj), 4) for i = 0, 8 do O.pkt(mx + floor(cos(i * 2.4) * r * 1.2 * (i % 3 + 1) / 3), my + floor(sin(i * 2.4) * r * .8 * (i % 3 + 1) / 3), i % 3 == 0 and 2 or 1, i % 3 == 0 and 2 or 1, R.PAP) end
	-- sople stropu
	for x = 0, w - 1 do local v = floor(7 + abs(sin(x * .021)) * 9 + max(0, sin(x * .19 + sin(x * .013) * 4)) ^ 3 * hz * .3) if abs(x - mx) < r * 2.1 then v = min(v, max(3, floor(my - r * 1.2))) end O.pkt(x, 0, 1, v, c(PAL.i0noc)) O.pkt(x, v, 1, 2, mie(SKD, SKA, .4)) end
	-- tarasy: im niżej, tym jaśniejsza skała; każdy ma jasny brzeg i ciemną ściankę w kreski
	local Y, nr = hz + 12, 0
	while Y < h + 30 do
		local u = math.clamp((Y - hz) / (h - hz), 0, 1)
		local ks, kg, kc = mie(SKA, PAL.i0noc, .56 - u * .22), mie(SKJ, PAL.i0noc, .34 - u * .16), mie(SKC, PAL.i0noc, .56 - u * .16)
		local krok = floor((26 + u * 36) * MA)
		for x = 0, w - 1 do
			local v = floor(sin(x * .013 + nr * 1.7) * 7 + sin(x * .037 + nr * 3) * 4 + floor(sin(x * .009 + nr * 2.3) * 2) * 6)
			O.pkt(x, Y + v, 1, krok + 60, ks) O.pkt(x, Y + v, 1, 2, kg) local gl = 5 + floor(u * 5) for i = 0, gl do if (x + i * 2) % 4 < 2 then O.pkt(x, Y + v - gl - 1 + i, 1, 1, kc) end end
			if (x * 7 + nr * 13) % 37 == 0 then O.pkt(x, Y + v + 9 + (x * 5) % max(4, krok - 6), 3, 1, kc) end
		end
		Y += krok nr += 1
	end
	-- rzeka lawy między wyspami, z boku dopływy
	local rz = {}
	for i = 0, 60 do local e = i / 60 rz[i + 1] = { q.sx + (q.sx1 - q.sx) * e + sin(e * 9) * 16, hz + 16 + (h + 20 - hz - 16) * e } end
	local rz2, rz3 = {}, {}
	for i = 0, 40 do local e = i / 40 rz2[i + 1] = { w * (.02 + e * .22) + sin(e * 7) * 10, h * (.98 - e * .3) + sin(e * 5) * 8 } rz3[i + 1] = { w * (1 - e * .16), h * (.62 + e * .4) + sin(e * 6) * 8 } end
	for _, p in { rz, rz2, rz3 } do for _, e in { { 15, mie(SKD, PAL.i0noc, .3) }, { 12, c(LAC) }, { 9, c(LAW) } } do T.wstega(p, e[1] * MA, e[2], 2) end for i = 2, #p, 3 do local X, Y2 = floor(p[i][1]), floor(p[i][2]) O.pkt(X - 5 + i % 7, Y2, 5 + i % 4, 1, c(LAJ)) if i % 2 == 0 then O.pkt(X + i % 5, Y2 + 2, 3, 1, c(ISK)) end end end
	-- place pod wyspami
	local z2, z3 = mie(PAL.i0pop, PAL.i0noc, .3), mie(PAL.i0popj, PAL.i0noc, .2)
	for _, p in q.plac do for e = 0, 1 do local rx, ry = p[3] + 24 - e * 8, p[4] + 18 - e * 7 for r_ = max(-ry, hz + 30 - p[2]) // 1, ry do local s = floor(rx * math.sqrt(max(0, 1 - (r_ / ry) ^ 2))) if e == 0 then O.pkt(floor(p[1]) - s, floor(p[2] + r_), 2 * s + 1, 1, z2) else for i = floor(p[1]) - s, floor(p[1]) + s do if (i + floor(p[2] + r_)) % 2 == 0 then O.pkt(i, floor(p[2] + r_), 1, 1, z3) end end end end end end
	-- szlak z płaskich kamieni, w poprzek leżą kości
	for _, p in q.drogi do T.wstega(p, 15, R.INK, 1.2) end for _, p in q.drogi do T.wstega(p, 13, mie(SKC, PAL.i0noc, .2), 1.2) end for _, p in q.drogi do T.wstega(p, 10, mie(PAL.i0pop, PAL.i0noc, .12), 1.2) end
	for _, p in q.drogi do for i = 5, #p - 5, 7 do local ax, ay = p[i + 3][1] - p[i - 3][1], p[i + 3][2] - p[i - 3][2] local dl = max(.5, math.sqrt(ax * ax + ay * ay)) for s = -5, 5 do O.pkt(floor(p[i][1] - ay / dl * s), floor(p[i][2] + ax / dl * s * .7), 2, abs(s) == 5 and 3 or 2, abs(s) == 5 and R.PAP or c(KOC)) end end end
	-- co tu stoi: od najdalszych
	local lini = { q.kmx, rz, rz2, rz3 } for _, p in q.drogi do table.insert(lini, p) end
	local DU_ = {
		mo(.62, function(o) for i = 0, 5 do o:box((i * 3 % 4 - 1.5) * .08, 0, i * 1.2, 2.6 - i * .4, 2.3 - i * .36, 1.25, ({ SKA, SKJ, SKC })[i % 3 + 1]) end o:box(1.7, -.5, 0, 1.2, 1.1, 1.6, SKA) end),
		mo(.62, function(o) drzewo(o, 0, 0, 6, 1) end), mo(.62, function(o) drzewo(o, 0, 0, 5.2, -1) end),
		mo(.62, function(o) domek(o, 0, 0, 3, 2.8) end), mo(.62, function(o) pochodnia(o, 0, 0, 3.2) o:box(.9, -.4, 0, 1.1, .9, .6, SKA) end),
		mo(.62, function(o) kosci(o, 0, 0, 1.7) end), mo(.62, function(o) domek(o, -.7, 0, 2.4, 3.6) pochodnia(o, 1.7, -.4, 1.6) end),
	}
	local MA_ = {
		mo(.62, function(o) Pi.czaszka(o:at(0, 0, 0, 25), 1.6) end), mo(.62, function(o) o:box(0, 0, 0, 1.7, 1.3, .8, SKJ) o:box(-.9, -.5, 0, .7, .7, .5, SKA) end),
		mo(.62, function(o) o:box(0, 0, 0, 2.2, .4, .4, KOS) for a = -1, 1, 2 do for b = -1, 1, 2 do o:box(a * 1.1, b * .25, 0, .5, .4, .5, KOS) end end end), mo(.62, function(o) ognik(o, 0, 0, 0, 1.2) o:box(.8, -.3, 0, .6, .5, .3, SKA) end),
		mo(.62, function(o) for i = 0, 2 do o:box((i - 1) * .7, i % 2 * .4, 0, .4, .4, .9 + i % 2 * .4, KOS) wal(o, (i - 1) * .7, i % 2 * .4, .9 + i % 2 * .4, 1.2, .4, i == 1 and LAW or PUJ) end end),
	}
	local l = {}
	for y = hz + 24, h + 40, floor(23 * MA) do for x = -10 + (y // floor(23 * MA) % 2) * 24, w + 20, floor(48 * MA) do table.insert(l, { x + g:NextInteger(-15, 15), y + g:NextInteger(-8, 8), g:NextNumber(), g:NextInteger(1, #DU_), g:NextInteger(1, #MA_) }) end end
	table.sort(l, function(a, b) return a[2] < b[2] end)
	for _, e in l do
		local X, Y2, ok = e[1], e[2], e[3] < .62
		local u = math.clamp((Y2 - hz) / (h - hz), 0, 1)
		for _, p in q.plac do if ((X - p[1]) / (p[3] + 22)) ^ 2 + ((Y2 - p[2]) / (p[4] + 18)) ^ 2 < 1 then ok = false break end end
		if ok and q.og and (X - q.og[1]) ^ 2 + ((Y2 - q.og[2]) * 1.5) ^ 2 < 1500 then ok = false end
		if ok then
			local s = e[3] < .36 and Y2 > hz + 34 and T.obr("ie" .. e[4], DU_[e[4]], NOCB, u) or nil
			if s and not T.pusto(lini, X + s.ox - 5, Y2 + s.oy + 6, X + s.ox + s.w + 5, Y2 + s.oy + s.h + 12) then s = nil end
			if not s and T.pusto(lini, X - 20, Y2 - 14, X + 20, Y2 + 14) then s = T.obr("im" .. e[5], MA_[e[5]], NOCB, min(.99, u + .3)) end
			if s then O.plat(s, X + s.ox, Y2 + s.oy) end
		end
	end
	if q.og then local X, Y2 = q.og[1], q.og[2] T.elipsa(X, Y2, 40 * MA, 20 * MA, z3) T.elipsa(X, Y2, 32 * MA, 16 * MA, c(DUC), 4) T.elipsa(X, Y2, 20 * MA, 10 * MA, c(DU), 2) end
end

-- ---------- dźwięk bazy ----------
Pi.MUZYKA = { { 9048011189, .24 }, { 9042641625, .16 } }
Pi.PETLE = { przystan = { 9120500646, .12 } }
return Pi
