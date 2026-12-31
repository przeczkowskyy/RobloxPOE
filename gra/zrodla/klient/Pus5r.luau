--!native
--!optimize 2
-- TOMB OF THE FIRST CAT: rzeczy krainy (skrzynie, krata, mur, ołtarzyk, schowki, rupiecie, zejście i wyjście, znajdźka), kot z zadaniem i to, co widać dookoła planszy. Resztę krainy trzyma Pus5.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local MU, MUJ, MUC = PAL.p5mur, PAL.p5murj, PAL.p5murc
local ZL, ZC, BL, NOC, IND, INJ, TUR, TUJ, TER = PAL.zloto, PAL.zlotoc, PAL.blyskj, PAL.pnoc, PAL.pindygo, PAL.pindygoj, PAL.pturkus, PAL.pturkusj, PAL.pterak
local PIA, PIJ, PIC = PAL.ppiasek, PAL.ppiasekj, PAL.ppiasekc
local OSM = { { 1, .5 }, { .5, 1 }, { .8, .8 } }
local function kr(o, x, y, z, r, h, k) for _, q in OSM do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end
-- złote drobiazgi i piach dookoła podstawy
local function sypka(o, r, n) for i = 0, n - 1 do local a = i / n * 2 * pi + .4 o:m(cos(a) * r, sin(a) * r, 0, 2.4 + i % 3, 2.2 + i % 2, i % 3 == 0 and 1.2 or .7, i % 3 == 0 and ZL or i % 3 == 1 and PIA or PIC) end end
-- kocia głowa z klocków, przód na -y; s = szerokość
local function kot(o, x, y, z, s, k, u, oko) o:m(x, y, z, s, s * .8, s * .78, k) for q = -1, 1, 2 do o:m(x + q * s * .32, y, z + s * .78, s * .28, s * .3, s * .26, k) o:m(x + q * s * .34, y, z + s, s * .16, s * .24, s * .16, k) o:m(x + q * s * .22, y - s * .42, z + s * .36, s * .2, .5, s * .2, oko) end o:m(x, y - s * .42, z + s * .2, s * .16, .6, s * .12, u) end

-- skrzynia: mały sarkofag; ukryta jest z alabastru, a po bossie wielka i złota, z kryształami. e = uchylenie wieka 0..4
function M.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.75 or 1.2)
	local a, b, c = zl and ZL or uk and PAL.p5tynk or TER, zl and IND or uk and TUR or IND, zl and ZC or ZL
	sypka(o, 9.4, 9)
	o:m(0, 0, 0, 15.6, 10.6, 1.6, c) o:m(0, 0, 1.6, 14.6, 9.6, 6, a) for i = -2, 2 do o:m(i * 2.8, 0, 2.4, 1.2, 10, 3.6, b) end o:m(0, 0, 6.4, 15.2, 10.2, 1.2, c)
	if zl then for i = -1, 1 do o:m(i * 4.6, -5.4, 2.2, 2.4, .8, 3.4, ({ PAL.czer, PAL.nieb, PAL.ziel })[i + 2]) o:m(i * 4.6 - .5, -5.9, 4, .8, .4, 1, ({ PAL.czerj, PAL.niebj, PAL.zielj })[i + 2]) end end
	if e > 0 then o:m(0, 0, 7, 12.8, 8, .9, ZL) for i = 0, 4 do o:m(-5 + i * 2.5, i % 2 * 3 - 1.5, 7.6, 2, 2, 1.2, i % 2 == 0 and BL or i == 1 and PAL.czerj or ZC) end end
	local w = o:at(0, .5, .76, 0, 1, e * -27)
	w:m(0, -5, 0, 15.2, 10.2, 1.6, a) w:m(0, -5, 1.6, 13, 8, 1.4, a) for i = -2, 2 do if i ~= 0 then w:m(i * 2.8, -5, .2, 1.2, 10.4, 2, b) end end w:m(0, -5, 0, 15.6, 1.2, 1.9, c)
	kot(w, 0, -5.4, 2.6, zl and 6.4 or 5.4, zl and ZC or uk and PAP or ZL, INK, zl and PAL.oslonaj or INK) w:m(0, -10.4, -1.4, 2.6, .8, 2.8, c)
	return R.duszek(o, { prog = .5 })
end
-- krata: rząd złotych włóczni wysuwa się z progu; e = wysokość 0..6
function M.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.4, 10, 1.2, MUC) o:m(0, 0, 1.2, 3.2, 10, .5, ZC)
	if e > 0 then for i = -1, 1 do local h = e * 3.7 - abs(i) * .6 o:m(0, i * 3.3, .8, 1.5, 1.5, h, i == 0 and ZL or ZC) o:m(0, i * 3.3, h + .8, 2.3, 2.3, 1.4, TUR) o:m(0, i * 3.3, h + 2.2, 1.5, 1.5, 1.6, PAP) o:m(0, i * 3.3, h + 3.8, .7, .7, 1.2, PAP) end if e > 2 then o:m(0, 0, e * 1.6, 1.2, 10, 1.4, IND) o:m(.7, 0, e * 1.6 - .4, .6, 2.6, 2.2, ZL) end end
	return R.duszek(o, { prog = .5 })
end
-- spękany mur: malowidło z kotem, zza pęknięć prześwieca złoto. u = ile razy oberwał
function M.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 2 do for i = 0, 3 - w % 2 do
		if not (u == 1 and w == 2 and i ~= 0) and not (u > 1 and w > 0 and i ~= 2) then
			local x, y = (w + i) % 2 - .5, -15 + i * 10 + (w % 2) * 5
			o:m(x, y, w * 7.2, 13, 9.6, 6.4, MU) o:m(x, y, w * 7.2 + 6.4, 12.4, 9.2, .8, MUC) o:m(x + .2, y, w * 7.2 + 1.2, 13.1, 6.4, 3.6, i % 2 == 0 and MUJ or PAL.p5tynk)
			if (w * 2 + i) % 3 == 0 then o:m(6.9, y, w * 7.2 + 1.6, .5, 3.2, 2.4, IND) o:m(6.9, y - 1.2, w * 7.2 + 4, .5, .9, 1, IND) o:m(6.9, y + 1.2, w * 7.2 + 4, .5, .9, 1, IND) end
		end
	end end
	for i, q in { { -13, 6 }, { -3, 12 }, { 5, 4 }, { 12, 10 } } do o:m(7, q[1], q[2], .5, 1, 6, INK) o:m(7, q[1] + 1.4, q[2] - 1, .5, 2.4, 1, INK) if i % 2 == 0 then o:m(7.2, q[1], q[2] + 1.4, .4, .6, 2.6, BL) end end
	for i = 0, 4 do o:m(6 + i % 2, -16 + i * 8, 0, 6, 6.4, 1.6 + i % 3, i % 2 == 0 and MU or MUC) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- rupiecie: 1 malowana waza, 2 urna kanopska z kocim łbem, 3 kosz zwojów, 4 kupka złota
M.RUP = { 1, 2, 1, 3, 4 }
M.RUPKOL = { { TER, PAL.pterakj, IND }, { PAL.pkosc, TUR, ZL }, { PAP, PAL.wieko, PAL.p5tynk }, { ZL, BL, ZC } }
function M.rupiec(typ, f)
	local o = R.model(f * 13 - 20, 1.05)
	if typ == 1 then
		local a, b = ({ TER, PAL.pkosc, IND })[f], ({ IND, TER, ZL })[f]
		kr(o, 0, 0, 0, 6, 1.4, a) kr(o, 0, 0, 1.4, 10, 3, a) kr(o, 0, 0, 4.4, 12.6, 5, a) kr(o, 0, 0, 5.6, 13, 1, b) kr(o, 0, 0, 7.8, 13, .8, b) for i = -1, 1 do o:m(i * 3, -6.4, 6.7, 1.4, .5, 1, b) end kr(o, 0, 0, 9.4, 9, 1.8, a) kr(o, 0, 0, 11.2, 5, 3, a) kr(o, 0, 0, 14.2, 7.6, 1.3, b) kr(o, 0, 0, 15.5, 5, .2, INK) for q = -1, 1, 2 do o:m(q * 4.4, 0, 11, 1, 1.4, 4, b) o:m(q * 3.4, 0, 14, 2, 1.4, 1, b) end
	elseif typ == 2 then
		local a = ({ PAL.pkosc, TUR, TER })[f]
		kr(o, 0, 0, 0, 8, 2, a) kr(o, 0, 0, 2, 10, 5, a) kr(o, 0, 0, 7, 8.4, 1.6, a) kr(o, 0, 0, 3.4, 10.4, 1.4, ZL) o:m(0, -5.1, 5, 3, .5, 1.6, NOC) kot(o, 0, 0, 8.6, 7, f == 3 and PAL.pkosc or ZL, TER, INK) o:m(0, 0, 8.4, 8.6, 7.4, 1, IND)
	elseif typ == 3 then
		kr(o, 0, 0, 0, 9, 6, PAL.wieko) kr(o, 0, 0, 6, 10, 1.2, PAL.ppien) kr(o, 0, 0, 2.4, 9.4, 1, PAL.ppien)
		for i = 0, 4 do local s = o:at(cos(i * 1.3 + f) * .24, sin(i * 1.3 + f) * .24, .5, 0, 1, sin(i * 2.1) * 16, cos(i * 1.7) * 16) s:m(0, 0, 0, 2.2, 2.2, 8 + i % 3, i % 2 == 0 and PAP or PAL.p5tynk) s:m(0, 0, 8 + i % 3, 2.6, 2.6, .8, i % 2 == 0 and TER or ZL) end if f == 2 then o:m(7, -4, 0, 7, 2.2, 2, PAP) end
	else
		o:m(0, 0, 0, 13, 9, 1.6, ZC) o:m(0, 0, 0, 9, 12, 1.6, ZL) o:m(0, 0, 1.6, 9, 8, 2, ZL) o:m(.6, 0, 3.6, 5.4, 5, 1.6, BL) for i = 0, 7 do local a = i * .8 + f o:m(cos(a) * 4.6, sin(a) * 4.6, 1.6 + i % 3 * .6, 1.8, 1.8, 1, i % 2 == 0 and BL or ZC) end
		if f == 1 then o:m(2, -3, 3, 2.4, 2.4, 2.8, PAL.czer) o:m(1.6, -4.3, 4.6, .8, .4, .8, PAP) elseif f == 2 then kr(o, -2, -1, 4.4, 3, 3, ZC) kr(o, -2, -1, 7.4, 4.6, 1.2, ZL) else kot(o, 1, 0, 4.4, 4, ZC, INK, TUR) end
	end
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia: czarny kufer z wielkim okiem na froncie; stan 0 = oko zamknięte, 1 = trwa walka (patrzy), 2..5 = otwiera się
function M.strongbox(stan, f)
	local o = R.model(0, 1.9) local on = stan == 1
	sypka(o, 12.4, 11)
	o:m(0, 0, 0, 20, 14, 1.8, ZC) o:m(0, 0, 1.8, 17, 11.4, 8, NOC) o:m(0, 0, 8.4, 18, 12.4, 1.4, ZL) for q = -1, 1, 2 do o:m(q * 7.8, 0, 1.8, 2, 12.2, 6.8, ZL) o:m(q * 7.8, -6.3, 4, 1.2, .5, 2.4, TUR) end
	o:m(0, -5.9, 3, 9.6, .7, 4.4, on and PAP or IND) o:m(0, -6.1, 7.2, 11, .8, 1, ZL) o:m(0, -6.1, 2.4, 8, .8, .8, ZL) o:m(-3, -6.2, .6, 1, .6, 2, ZL) o:m(3.4, -6.2, 1, 3, .6, .9, ZL)
	if on then local x = ({ -1.6, 0, 1.6, 0 })[f % 4 + 1] o:m(x, -6.5, 3.2, 3.6, .5, 4, PAL.czer) o:m(x, -6.8, 3.8, 1.4, .5, 2.8, INK) else o:m(0, -6.4, 4.8, 9, .5, .9, ZC) end
	local w = o:at(0, .57, .98, 0, 1, max(0, stan - 1) * -24)
	w:m(0, -5.8, 0, 17.6, 12, 2.4, NOC) w:m(0, -5.8, 2.4, 13.6, 8.6, 1.6, IND) for q = -1, 1, 2 do w:m(q * 7.8, -5.8, 0, 2.2, 12.5, 2.8, ZL) end
	w:m(0, -3.6, 4, 5, 9, 3, NOC) w:m(0, 1, 4, 6, 4, 4, NOC) kot(w, 0, -9, 4.6, 4.8, NOC, TER, on and (f % 2 == 0 and PAL.czerj or BL) or ZL) w:m(0, -7, 4.4, 5.4, 1.2, 1.6, ZL) -- leży na nim czarny kot
	if stan > 1 then o:m(0, 0, 9.6, 13, 8.4, .9, ZL) for i = 0, 3 do o:m(-4 + i * 2.7, i % 2 * 3 - 1.5, 10.4, 2, 2, 1.2, ({ PAL.czer, BL, PAL.ziel, PAL.nieb })[i + 1]) end end
	return R.duszek(o, { prog = .5 })
end
-- ołtarzyk: pusta miska Pierwszego Kota na postumencie, nad nią złota ryba; stan 0 = czeka, 1 = płonie (fale), 2 = zgasł
function M.oltarz(stan, f)
	local o = R.model(0, 1.7)
	sypka(o, 12, 10)
	kr(o, 0, 0, 0, 21, 2, MUC) kr(o, 0, 0, 2, 16, 1.6, MU) o:m(0, 0, 3.6, 8.6, 8.6, 8, MU) for i = 0, 2 do o:m(0, 0, 4.4 + i * 2.4, 9, 9, 1, i == 1 and ZL or IND) end kr(o, 0, 0, 11.6, 13, 1.6, MUJ)
	kr(o, 0, 0, 13.2, 8, 1.4, ZC) kr(o, 0, 0, 14.6, 12, 2.4, ZL) kr(o, 0, 0, 17, 10, .3, INK) for i = -1, 1 do o:m(i * 3, -6.1, 15.1, 1.4, .5, 1.3, TER) end
	for q = -1, 1, 2 do
		local k = o:at(q * .76, .1, .2) k:m(0, 0, 0, 3.4, 5, 5, NOC) k:m(0, -1.4, 5, 3, 3.4, 3.6, NOC) kot(k, 0, -1.8, 8, 4, NOC, TER, stan == 1 and (f % 2 == 0 and PAL.czerj or BL) or stan == 0 and TUJ or INK) k:m(0, -1.4, 7, 3.8, 4, 1.1, ZL)
	end
	if stan < 2 then
		local h = 21 + ({ 0, .5, .9, .5 })[f % 4 + 1] local c = stan == 1 and PAL.czerj or ZL
		o:m(-.8, 0, h, 7, 2, 3.6, c) o:m(-.8, 0, h - .8, 4.6, 2, 5.2, c) o:m(4, 0, h - .2, 1.4, 1.6, 4, c) o:m(3, 0, h + .8, 1.4, 1.8, 2, c) o:m(-3, -1.1, h + 2, 1, .4, 1, INK) o:m(-.4, -1.2, h + 1, 2.4, .4, .7, BL)
		for i = 0, 5 do local a = i * pi / 3 + f * .3 o:m(cos(a) * 7.4, sin(a) * 4, h + 1.6 + sin(a * 2) * 2, 1, 1, 1, stan == 1 and PAL.czer or BL) end
	else o:at(0, 0, 1.74):m(0, 0, 0, 6, .9, .7, PAP) for i = -1, 1 do o:m(i * 1.6, 0, 17.4, .7, 3.4, .7, PAP) end end
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do karawanu: tablica z wielbłądem wbita w szczelinę posadzki, obok zapasowa pochodnia
function M.powrot()
	local o = R.model(20, 1.3)
	sypka(o, 6, 7) o:m(0, 0, 0, 5, 5, 1.6, MUC) o:m(0, 0, 0, 2.4, 2.4, 22, PAL.ppien)
	o:m(1.4, -1.6, 13, 15, 1.4, 6, PAL.wieko) o:m(9.8, -1.6, 14.4, 2.8, 1.4, 3.2, PAL.wieko) for q = 0, 1 do o:m(1.4, -2.4, 12.8 + q * 5.8, 15.4, .4, .7, ZC) end
	o:m(0, -2.6, 14.4, 5, .5, 1.6, PAL.p5tynk) for q = -1, 1, 2 do o:m(q * 1.3, -2.6, 16, 1.4, .5, 1.2, PAL.p5tynk) o:m(q * 1.9, -2.6, 13.5, .7, .5, 1.2, PAL.p5tynk) end o:m(-3.4, -2.6, 15.4, .9, .5, 2.4, PAL.p5tynk) o:m(-4, -2.6, 17.2, 1.8, .5, 1, PAL.p5tynk) o:m(5.6, -2.6, 15.4, 3, .5, 1, PAP) o:m(7.4, -2.6, 14.9, 1, .5, 2, PAP)
	local p = o:at(-.34, .1, 1.4, 0, 1, 0, -26) p:m(0, 0, 0, 1.5, 1.5, 8, PAL.ppien) p:m(0, 0, 8, 2.6, 2.6, 1.6, ZC) p:m(0, 0, 9.6, 2.8, 2.8, 2.6, PAL.czerj) p:m(0, 0, 11, 1.7, 1.7, 3, BL)
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia (e = 0 zamknięty, 1 otwarty)
M.SCHOWKI = {
	{ n = "MUMMY BASKET", dz = "szmata", rys = function(e)
		local o = R.model(16, 1.2)
		kr(o, 0, 0, 0, 12, 5, PAL.wieko) kr(o, 0, 0, 1.4, 12.5, 1, PAL.ppien) kr(o, 0, 0, 5, 13.4, 1.6, PAL.ppien)
		if e == 0 then -- śpi w nim kocia mumia
			o:m(0, 1, 5.6, 9, 7, 3.4, PAP) for i = 0, 2 do o:m(0, 1, 6.2 + i * 1.1, 9.4, 7.4, .4, PAL.pkosc) end kot(o, -1.4, -2.6, 6.4, 5, PAP, TER, INK) o:m(-1.4, -4.8, 9, 5.4, .6, .5, PAL.pkosc) o:at(.5, 0, .8, 0, 1, 0, 40):m(0, 0, 0, 1.3, 1.3, 5, PAP)
		else kr(o, 0, 0, 6.6, 9, .3, INK) o:m(-1, 1, 6, 5, 4, 1.8, ZL) o:m(1.6, -1.4, 6, 2.4, 2.4, 2.4, BL) for i = 0, 3 do o:m(8 + i * 1.6, -6 + i * 1.8, 0, 3.6, 1.2, .5, PAP) end end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "LOOSE TILE", dz = "g_kamien", rys = function(e)
		local o = R.model(0, 1.25)
		o:m(0, 0, 0, 16, 16, .6, MUC) o:m(0, 0, .6, 13, 13, .2, INK) if e == 1 then o:m(0, 0, .6, 9, 8, 1.6, ZL) o:m(-1.6, 1, 2.2, 4, 4, 1.2, BL) o:m(3, -2, 2, 2.4, 2.4, 2, PAL.czer) end
		local w = o:at(0, .66, .1, e * 12, 1, e * -62) w:m(0, -6.6, 0, 13.4, 13.4, 2, MUJ) w:m(0, -6.6, 2, 11, 11, .4, PAL.p5tynk) w:m(0, -7.6, 2.4, 4.4, 3.6, .3, IND) for i = -1, 1 do w:m(i * 2.4, -4.4, 2.4, 1.6, 1.8, .3, IND) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "SCARY VASE", dz = "rozpad", rys = function(e)
		local o = R.model(-10, 1.25)
		if e == 0 then kr(o, 0, 0, 0, 7, 1.6, TER) kr(o, 0, 0, 1.6, 12, 3, TER) kr(o, 0, 0, 4.6, 14, 6, TER) kr(o, 0, 0, 10.6, 10, 2, TER) kr(o, 0, 0, 12.6, 6, 2, PAL.pterakc) kr(o, 0, 0, 14.6, 8.6, 1.4, IND) kr(o, 0, 0, 16, 6, .2, INK) for q = -1, 1, 2 do o:m(q * 3, -7, 7.4, 2.6, .5, 2, INK) o:m(q * 3 + .5, -7.3, 8, .9, .4, .9, PAP) end o:m(0, -7, 5, 6, .5, 1.4, INK) for i = -1, 1 do o:m(i * 1.8, -7.3, 5.6, .9, .4, .9, PAP) end
		else kr(o, 0, 0, 0, 11, 2, TER) kr(o, 0, 0, 2, 9, .3, INK) o:m(0, 0, 2, 6, 5, 1.8, ZL) o:m(1, 0, 3.8, 3, 3, 1, BL) o:m(-7, -5, 0, 4, 4, 3, TER) o:m(7, -5, 0, 5, 3, 2, PAL.pterakc) o:m(7, 5, 0, 3, 4, 4, TER) o:m(-6.6, -7.2, 1, 1, .4, 1, PAP) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "PHARAOH'S LITTER BOX", dz = "szur", rys = function(e)
		local o = R.model(8, 1.25)
		o:m(0, 0, 0, 17, 12, 1.4, ZC) for q = -1, 1, 2 do o:m(q * 8, 0, 0, 1.6, 12.6, 4.6, ZL) o:m(0, q * 5.6, 0, 17, 1.6, 4.6, ZL) o:m(q * 8, -6, 4.6, 2.2, 1.6, 1.4, TUR) end for i = -2, 2 do o:m(i * 3, -6.6, 1.4, 1.4, .5, 1.8, IND) end
		o:m(0, 0, 1.4, 14.6, 10, 2, PIA)
		if e == 0 then o:m(-2, 1, 3.4, 6, 5, 1.6, PIJ) o:m(-2, 1, 5, 3, 2.6, 1, PIJ) o:m(4, -1.6, 3.4, 3, 3, .8, PIC) o:at(.5, .2, .34, 0, 1, 20, 24):m(0, 0, 0, 1.2, 1.2, 8, ZC) -- wbita złota łopatka
		else o:m(-2, 1, 3.2, 5, 4, .6, PIC) o:m(-2, 1, 3.6, 3.4, 3, 1.8, ZL) o:m(-2, 1, 5.4, 2, 2, 1, BL) o:m(4, 1, 3.4, 5, 4, 2, PIJ) o:m(11, -4, 0, 6, 1.2, .8, ZC) o:m(14, -4, 0, 3, 3, .8, ZL) end
		return R.duszek(o, { prog = .5 })
	end },
}
-- dziura: zapadnięta posadzka, w dole błyszczy złoto, w bok schodzi drabina ze złotych szczebli
function M.dziura(f)
	local o = R.model(0, 1)
	for i = 0, 13 do local a = i * pi / 7 o:at(cos(a) * 1.8, sin(a) * 1.8, 0, i * 37):m(0, 0, 0, 7.4, 6.4, 1.4 + i * 7 % 5 * .7, ({ MU, MUJ, MUC })[i % 3 + 1]) end
	kr(o, 0, 0, .2, 31, .1, PAL.p5murc) kr(o, 0, 0, .3, 26, .1, PAL.p5gora) kr(o, 0, 0, .4, 21, .1, PAL.p5spod)
	o:m(1, -2, .5, 9, 6, .1, ZC) o:m(1, -2, .6, 5, 8, .1, ZL) for i = 0, 7 do local a = i * 2.4 + 1 local r = 2 + i % 3 * 2.4 o:m(cos(a) * r, sin(a) * r - 1, .7, 1.4, 1.4, .2, (i + f) % 4 == 0 and PAP or i % 2 == 0 and BL or ZL) end
	for q = -1, 1, 2 do o:at(q * .3, 1.3, 0, 0, 1, 18):m(0, 0, 0, 1.3, 1.3, 13, PAL.ppien) end for i = 0, 3 do o:m(0, 12.6 - i * .9, 2 + i * 3, 7.4, 1, 1, i % 2 == 0 and ZL or ZC) end
	return R.duszek(o, { prog = .5 })
end
-- wyjście: drabina w słupie światła
function M.wyjscie(f)
	local o = R.model(0, 1)
	sypka(o, 13, 12) kr(o, 0, 0, 0, 22, .6, MUJ) kr(o, 0, 0, .6, 15, .4, PAL.p5tynk)
	for q = -1, 1, 2 do o:m(q * 3.6, 2, 0, 1.6, 1.6, 64, PAL.ppien) end for i = 0, 11 do o:m(0, 2, 3 + i * 5.2, 7.6, 1.2, 1.2, i % 2 == 0 and ZL or ZC) end
	for i = 0, 8 do local a = i * 2.4 o:m(cos(a) * (4 + i % 3 * 2), sin(a) * (4 + i % 3 * 2) + 2, (i * 13 - f * 6) % 60, .9, .9, 1.4, i % 2 == 0 and BL or PIJ) end
	return R.duszek(o, { prog = .5 })
end
-- znajdźka: obróżka Pierwszego Kota na poduszce
M.ZNAJ = { n = "FIRST CAT'S COLLAR", rys = function(f)
	local o = R.model(20, 1.35)
	o:m(0, 0, 0, 13, 10, 2.4, PAL.czer) o:m(0, 0, 2.4, 11, 8, 1, PAL.czerj) for q = -1, 1, 2 do for p = -1, 1, 2 do o:m(q * 6.4, p * 4.8, .8, 1.8, 1.8, 1.8, ZL) end end
	local b = o:at(0, 0, .42 + ({ 0, .05, .1, .05 })[f % 4 + 1], 0, 1, 14)
	for i = 0, 15 do local a = i * pi / 8 b:at(cos(a) * .5, 0, .5 + sin(a) * .42, 0, 1, 0, 0):m(0, 0, 0, 2.2, 3.4, 2, i % 4 == 0 and ZL or i % 2 == 0 and TUR or IND) end
	b:m(0, -2, -1.6, 3.6, 3, 3.4, ZL) b:m(0, -3.4, -1.2, 1, .5, 1.6, INK) b:m(0, -2, 1.6, 1.6, 1.6, 1.2, ZC)
	for i = 0, 5 do local a = i * pi / 3 + f * .3 o:m(cos(a) * 9.4, sin(a) * 7, 4 + (i * 3 + f) % 5 * 1.7, .9, .9, .9, i % 2 == 0 and BL or PAP) end
	return R.duszek(o, { prog = .5 })
end }

-- ---------- kot z zadaniem ----------
-- królewski mop: złoty kij, frędzle w barwach faraona, korona
function M.mop(f)
	local o = R.model(25, 1.7)
	sypka(o, 6.4, 7)
	local b = o:at(0, .1, .1 + ({ 0, .05, .1, .05 })[f % 4 + 1], 0, 1, 8, 12)
	for i = 0, 8 do local a = i * 2 * pi / 9 b:at(cos(a) * .12, sin(a) * .12, .5, 0, 1, sin(a) * 34, cos(a) * 34):m(0, 0, -5, 1.8, 1.8, 6, i % 3 == 0 and PAP or i % 3 == 1 and TUJ or INJ) end
	b:m(0, 0, 4, 5.4, 4, 2, ZC) b:m(0, 0, 6, 1.5, 1.5, 15, ZL) for i = 0, 3 do b:m(0, 0, 8 + i * 3, 1.9, 1.9, .9, IND) end
	b:m(0, 0, 21, 3.4, 3.4, 1.2, ZC) for i = -1, 1 do b:m(i * 1.3, 0, 22.2, .9, 3, i == 0 and 2.2 or 1.4, ZL) end b:m(0, -1.8, 21.2, 1, .5, .9, PAL.czer)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 8.6, sin(a) * 8.6, 4 + (i + f) % 4 * 1.8, .9, .9, .9, BL) end
	return R.duszek(o, { prog = .5 })
end
M.MOWA = {
	kot = "p5sprzatacz", n = "TUTANKHAMOP",
	nowe = "Three thousand years\nof dust, and somebody\ntook my Royal Mop!", ma = "It is in the vault\nbelow. I would go, but\nI just did the stairs.", gotowe = "My moppy! The First\nCat was buried with it.\nHe really hated dust.", koniec = "Wipe your paws before\nyou fight the big one.\nI just did that floor.",
	ile = function() return require(script.Parent.Kampania).st.p5mop and 1 or 0 end, trzeba = 1, zl = 6480, exp = 4680,
	rzecz = { k = "p5mop", tab = "THE ROYAL MOP", n = "ROYAL MOP FOUND", m = M.mop }, nag = "helmz", jak = 4,
}
M.RADAK = "The Royal Mop is in the buried vault. Look for a hole in the floor by the milk pool."
M.KOT = { "p5sprzatacz", function(fut)
	return { fut = fut("bialy"), stroj = { t = PAL.pkosc, n = PAL.pkosc, b = TER, szal = TUR },
		-- bandaże, fartuch z kieszenią, a w kieszeni szczotka
		tulow = function(b) for i = 0, 3 do b:m(0, 0, .6 + i * 2.2, 8.6, 6.6, .6, PAP) end b:m(0, -3.6, 0, 6, .8, 6, TUR) b:m(0, -4.1, .8, 3.4, .5, 2.4, IND) b:m(.8, -4.2, 2.4, 1.2, .5, 3, PAL.wieko) b:m(.8, -4.2, 5.2, 2.2, .6, 1.2, PAP) b:m(0, -3.6, 6, 7, .9, .8, ZL) end,
		-- chusta faraona w pasy, a na niej zmiotka zamiast kobry; jeden bandaż się odwinął
		glowa = function(h) h:m(0, .6, 10, 14, 11.6, 3, IND) h:m(0, .8, 13, 11, 9, 1.4, IND) for i = -2, 2 do h:m(i * 2.8, .6, 10, 1.2, 12, 3.2, ZL) end h:m(0, -5.3, 9.8, 14.2, .8, 1.2, ZC) for q = -1, 1, 2 do h:m(q * 7.2, 1, 1, 2.4, 7, 10, IND) for i = 0, 2 do h:m(q * 7.2, 1, 2 + i * 3, 2.7, 7.3, 1.2, ZL) end end h:m(0, -5.8, 11, 1, .8, 3, PAL.wieko) h:m(0, -5.8, 14, 3, .9, 2, PAL.czer) h:m(3.6, -5.8, 7.4, 4, .5, 1, PAP) h:at(.6, -.56, .76, 0, 1, 0, 24):m(0, 0, -4, 1, .5, 4.4, PAP) end }
end }

-- ---------- otoczenie planszy: dolina piramid o zmierzchu ----------
local function mo(rot, f) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = .4 }) end end
local function wydma(o, x, y, r, h) local n = max(3, floor(h * 3)) for i = 0, n do local e = i / n local s = r * math.sqrt(1 - e * e * .93) for _, q in { { 2, .6 }, { 1.7, 1 }, { 1.2, 1.3 } } do o:box(x + e * r * .3, y, e * h, s * q[1], s * q[2], h / n + .05, i == n and PIJ or i % 3 == 2 and PIC or PIA) end end end
local function piramida(o, x, y, w, n, cz) for i = 0, n - 1 do local s = w * (1 - i / n) o:box(x, y, i * w * .62 / n, s, s, w * .62 / n + .03, i % 3 == 0 and MUJ or i % 3 == 1 and MU or MUC) end if cz then o:box(x, y, w * .62, w / n * .8, w / n * .8, .5, ZL) o:box(x, y, w * .62 + .5, w / n * .4, w / n * .4, .4, BL) end end
local function siedzi(o, x, y, s, k, zl) o:box(x, y, 0, 1.9 * s, 2.4 * s, 1.2 * s, k) o:box(x, y - .3 * s, 1.2 * s, 1.5 * s, 1.5 * s, 1.5 * s, k) o:box(x, y - .4 * s, 2.7 * s, 1.5 * s, 1.3 * s, 1.2 * s, k) for q = -1, 1, 2 do o:box(x + q * .5 * s, y - .3 * s, 3.9 * s, .4 * s, .4 * s, .6 * s, k) o:box(x + q * .34 * s, y - 1.08 * s, 3.2 * s, .3 * s, .1, .28 * s, zl) o:box(x + q * .5 * s, y - 1.1 * s, 0, .6 * s, .7 * s, 1.3 * s, k) end o:box(x, y - .35 * s, 2.4 * s, 1.7 * s, 1.6 * s, .34 * s, zl) end
M.OTOCZ = { drz = 5, nis = 3, barwa = PAL.p5gora,
	rz = {
		mo(20, function(o) piramida(o, 0, 0, 7.4, 9, true) wydma(o, 3, -2, 1.8, .9) end),
		mo(20, function(o) piramida(o, 0, 0, 4.6, 7) piramida(o, 3.6, -.8, 2.6, 5) end),
		mo(15, function(o) o:box(0, 0, 0, 2.2, 2.2, .7, MUC) for i = 0, 6 do o:box(0, 0, .7 + i, 1.3 - i * .1, 1.3 - i * .1, 1.03, i % 2 == 0 and MU or MUJ) end o:box(0, 0, 7.7, .6, .6, .5, ZL) o:box(0, 0, 8.2, .3, .3, .4, BL) for i = 0, 4 do o:box(-.15 + i % 2 * .3, -.68 + i * .05, 1.4 + i * 1.1, .4, .1, .5, IND) end wydma(o, 1, -.6, 1.2, .5) end),
		mo(10, function(o) o:box(0, 0, 0, 3.2, 3.4, .8, MUC) o:box(0, 0, .8, 2.8, 3, .3, ZL) siedzi(o:at(0, 0, 1.1), 0, 0, 1.1, NOC, ZL) end),
		-- przewrócony kocur bez ucha
		mo(-14, function(o) wydma(o, 0, .6, 2.4, .8) local b = o:at(0, 0, .6, 0, 1, 0, 24) siedzi(b, 0, 0, 1.2, MU, TUR) end),
		mo(20, function(o) o:box(0, 0, 0, .5, .5, 4.2, PAL.ppien) o:box(.1, 0, 4.2, .42, .42, 1.2, PAL.ppien) for i = 0, 6 do local a = i * pi / 3.5 o:at(.1 + cos(a) * .3, sin(a) * .3, 5.2, 0, 1, sin(a) * 58, cos(a) * 58):box(0, 0, 0, .5, .3, 2.1, i % 2 == 0 and PAL.ppalma or PAL.ppalmac) end wydma(o, 0, 0, 1.3, .4) end),
		mo(0, function(o) wydma(o, 0, 0, 2.4, 1.6) o:box(.8, -1.2, .4, .8, .6, .6, ZL) o:box(1.6, -1.4, .2, .5, .5, .4, BL) end),
		-- misa z ogniem
		mo(0, function(o) o:box(0, 0, 0, 1.2, 1.2, .4, MUC) o:box(0, 0, .4, .6, .6, 1.4, MU) o:box(0, 0, 1.8, 1.7, 1.7, .5, ZC) o:box(0, 0, 2.3, 1.2, 1.2, .8, PAL.czerj) o:box(0, 0, 2.6, .7, .7, 1.1, BL) end),
		mo(0, function(o) for i, q in { { 0, 0, 1 }, { 1.4, .3, .7 }, { -1.2, .2, .5 } } do o:box(q[1], q[2], 0, 1.4 * q[3] + .3, 1.2 * q[3] + .2, q[3], i % 2 == 0 and MU or MUJ) o:box(q[1], q[2], q[3], q[3], .9 * q[3], .14, PIJ) end end),
		mo(24, function(o) o:box(0, 0, 0, 1.5, 3.2, .9, TER) o:box(0, 0, .9, 1.7, 3.4, .3, ZL) o:box(0, -.9, 1.2, 1.1, 1, .5, ZL) for i = 0, 2 do o:box(0, .2 + i * .5, 1.2, 1.2, .2, .1, IND) end wydma(o, .9, .8, 1, .5) end),
	},
	-- brama: wejście do piramidy w paszczy kamiennego kota
	brama = function()
		local o = R.model(45, 1)
		o:box(0, 1.6, 0, 6.2, .3, 5.6, INK)
		for i = 0, 7 do local s = 13 - i * 1.3 if i < 5 then for q = -1, 1, 2 do local w = (s - 5.6) / 2 if w > .3 then o:box(q * (2.8 + w / 2), .6, i * 1.12, w, 2.4, 1.14, i % 2 == 0 and MU or MUJ) end end else o:box(0, .6, i * 1.12, s, 2.4, 1.14, i % 2 == 0 and MU or MUJ) end end
		for q = -1, 1, 2 do o:box(q * 3.1, -.5, 0, 1.3, 1, 5.6, NOC) for i = 0, 3 do o:box(q * 3.1, -.6, .8 + i * 1.3, 1.4, 1, .3, i % 2 == 0 and ZL or TUR) end o:box(q * 2.1, -.4, 4.3, .5, .5, 1.3, PAP) end
		o:box(0, -.5, 5.6, 7.6, 1.2, 1, NOC) o:box(0, -.6, 6.4, 6.6, 1, 2, NOC) for q = -1, 1, 2 do o:box(q * 2.5, -.6, 8.4, 1.4, .9, 1, NOC) o:box(q * 2.6, -.6, 9.4, .8, .8, .8, NOC) o:box(q * 1.6, -1.16, 6.9, 1.5, .2, .8, ZL) o:box(q * 1.6, -1.3, 6.9, .5, .2, .8, INK) end o:box(0, -1.16, 6.2, .8, .3, .5, TER) o:box(0, -.7, 5.5, 7.8, 1.1, .3, ZL)
		for q = -1, 1, 2 do o:box(q * 5, -1.2, 0, .5, .5, 2, ZC) o:box(q * 5, -1.2, 2, 1.2, 1.2, .4, ZL) o:box(q * 5, -1.2, 2.4, .8, .8, .8, PAL.czerj) o:box(q * 5, -1.2, 2.7, .5, .5, .9, BL) end
		return R.duszek(o, { prog = .4 })
	end,
	niebo = { PAL.p5spod, PAL.p5gora, PAL.pterakj, PAL.ppiasekj }, sl = PAL.blyskj, dal = PAL.p5gora, sr = PAL.p5murc, tr = PAL.ppiasek, trc = PAL.ppiasekc, sc = PAL.p5szlak, scc = PAL.p5murj, py = { PAL.papier, PAL.ppiasekj } }
return M
