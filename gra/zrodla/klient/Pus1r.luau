--!native
--!optimize 2
-- WHISPERING DUNES: rzeczy krainy (skrzynie, żebrowa krata, mur, ołtarzyk, schowki, rupiecie, znajdźka), kot z zadaniem i otoczenie planszy. Resztę krainy trzyma Pus1.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local PIA, PIJ, PIC, CIE, CIC = PAL.p1wydma, PAL.p1wydmaj, PAL.p1wydmac, PAL.p1cien, PAL.p1cienc
local KO, KC, KD = PAL.p1kosc, PAL.p1koscc, PAL.p1koscd
local SK, SKJ, SKC = PAL.pskala, PAL.pskalaj, PAL.pskalac
local PL, PLC, PLJ = PAL.p1plat, PAL.p1platc, PAL.p1platj
local ZL, ZLC, BL = PAL.zloto, PAL.zlotoc, PAL.blyskj
local OSM = { { 1, .5 }, { .5, 1 }, { .8, .8 } }
local function kr(o, x, y, z, r, h, k) for _, q in OSM do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end
local function kopa(o, r, n, f) for i = 0, n - 1 do local a = i / n * 2 * pi + .3 o:m(cos(a) * r, sin(a) * r, 0, r * .6, r * .6, 1 + (i * 3 + (f or 0)) % 4 * .5, i % 2 == 0 and PIA or PIC) end end

-- skrzynia: kupiecki kufer w pasiastym płótnie; ukryta jest z kości, a po bossie ma jego zęby. e = uchylenie wieka 0..4
function M.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.7 or 1.2)
	local a, b, c = zl and PAL.p1brzuchc or uk and KC or PL, zl and PAL.p1brzuch or uk and KO or PLJ, uk and KD or ZLC
	kopa(o, 8.6, 8)
	o:m(0, 0, 0, 15, 10, 7, a) for i = -1, 1 do o:m(i * 4.4, 0, 0, 2.2, 10.5, 7.1, b) end for q = -1, 1, 2 do o:m(q * 7, 0, 0, 1.8, 10.9, 7.2, c) end o:m(0, 0, 0, 15.6, 10.6, 1.4, c)
	if e > 0 then o:m(0, 0, 6.4, 12.6, 8, .9, ZL) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 7, 2, 2, 1, i % 2 == 0 and BL or ZLC) end end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	w:m(0, -5, 0, 15.4, 10.4, 2, a) w:m(0, -5, 2, 13.8, 8.4, 1.5, a) w:m(0, -5, 3.5, 11, 5, .9, b) for i = -1, 1 do w:m(i * 4.4, -5, 0, 2.2, 10.7, 2.2, b) end for q = -1, 1, 2 do w:m(q * 7, -5, 0, 1.9, 11, 2.8, c) end
	if zl then
		for i = -3, 3 do w:m(i * 2, -10.2, -1.8, 1.3, 1, 2, PAP) o:m(i * 2 + 1, -5.3, 5.2, 1.2, .8, 1.8, PAP) end
		for q = -1, 1, 2 do w:m(q * 3.6, -9.4, 3, 3, 1.2, 2.4, PAP) w:m(q * 3.4, -10, 3.2, 1.2, .4, 1.5, INK) w:at(q * .36, -.98, .52, 0, 1, 0, q * 16):m(0, 0, 0, 4, 1.4, 1.3, KD) end -- brwi czerwia
	elseif uk then w:m(0, -10.2, -2, 3.6, .8, 3.6, KO) for q = -1, 1, 2 do w:m(q * .8, -10.7, -.4, 1, .3, 1.1, INK) end
	else w:m(0, -10.4, -1.6, 3, .9, 3.4, ZL) o:m(4.6, -5.4, 1.4, 3, .5, 3.4, PAL.czer) w:m(-3, -5, 4, 5, 3.4, 1.2, PAP) w:m(-3, -5, 5.2, .8, 3.6, .3, PAL.czer) end
	return R.duszek(o, { prog = .5 })
end
-- krata: z piasku wyrastają na krzyż żebra; e = wysokość 0..6
function M.krata(e, pion, sr)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 5, 10, .8, PIC) o:m(-.8, 0, .8, 3, 9.4, .7, PIA)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	for i = 0, 1 do
		local q = i * 2 - 1
		local s = o:at(q * .14, q * .25, 0, 0, 1, 0, -q * 16)
		for k = 0, e - 1 do local g = 3.2 - k * .34 s:m(0, 0, 0, g, g + .3, 4.4, k == 0 and KD or k % 2 == 0 and KC or KO) s = s:at(0, 0, .42, 0, 1, 0, q * (k < 2 and 2 or 9)) end
		s:m(0, 0, 0, 1, 1, 2, PAP)
	end
	if e > 3 then o:m(0, 0, 9, 2, 10, 1.2, PAL.skoraj) o:m(1.2, 1.6, 6.4, .5, 2, 3, PLJ) end
	return R.duszek(o, { prog = .5 })
end
-- spękany mur z piaskowca, pół w piasku; z tyłu widać kość. u = ile razy oberwał
function M.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 2 do for i = 0, 3 - w % 2 do
		if not (u == 1 and w == 2 and i ~= 0) and not (u > 1 and w > 0 and i ~= 2) then
			local x, y = (w + i) % 2 - .5, -15 + i * 10 + (w % 2) * 5
			o:m(x, y, w * 7.2, 13, 9.6, 3.6, SK) o:m(x, y, w * 7.2 + 3.6, 12.6, 9.4, 1.4, SKC) o:m(x, y, w * 7.2 + 5, 13, 9.6, 2, SKJ)
			if (w * 2 + i) % 3 == 0 then o:m(6.6, y, w * 7.2 + 1, .5, 3, 3, KO) end
		end
	end end
	for _, q in { { -13, 6 }, { -3, 12 }, { 5, 4 }, { 12, 10 } } do o:m(6.8, q[1], q[2], .5, 1, 6, INK) o:m(6.8, q[1] + 1.4, q[2] - 1, .5, 2.4, 1, INK) end
	for i = 0, 4 do o:m(6 + i % 2, -16 + i * 8, 0, 6, 7, 1.6 + i % 3, i % 2 == 0 and PIA or PIC) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- rupiecie: 1 gliniany dzban, 2 skrzynka z wozu, 3 suchy krzaczek, 4 czaszka wołu
M.RUP = { 1, 2, 1, 3, 4 }
M.RUPKOL = { { PAL.pterak, PAL.pterakj, PAL.pkosc }, { PAL.ppien, PAL.wieko, PL }, { PAL.ppien, CIC, SK }, { KO, KC, PAP } }
function M.rupiec(typ, f)
	local o = R.model(f * 13 - 20, 1.05)
	if typ == 1 then
		local a, b = ({ PAL.pterak, SK, PL })[f], ({ PAL.pkosc, PAL.pturkus, PIJ })[f]
		kr(o, 0, 0, 0, 7, 1.6, a) kr(o, 0, 0, 1.6, 11, 3, a) kr(o, 0, 0, 4.6, 13, 4, a) kr(o, 0, 0, 5.6, 13.4, 1.4, b) for i = -1, 1 do o:m(i * 3, -6.4, 7.2, 1.6, .5, 1, b) end kr(o, 0, 0, 8.6, 9.6, 2, a) kr(o, 0, 0, 10.6, 5.4, 2.4, a) kr(o, 0, 0, 13, 8, 1.4, b) kr(o, 0, 0, 14.4, 5, .2, INK)
	elseif typ == 2 then
		o:m(0, 0, 0, 13, 11, 9, PAL.ppien) for i = 0, 2 do o:m(0, -5.6, .6 + i * 3, 12.6, .5, 2.2, PAL.wieko) end for q = -1, 1, 2 do o:m(q * 5.8, 0, 0, 1.8, 11.8, 9.4, PAL.pien) end
		if f == 1 then for i = 0, 4 do o:m(i * 2.4 - 4.8, i % 2 * 3 - 1.5, 9, 3, 3, 2.4, i % 2 == 0 and PAL.czerj or PAL.zielj) end elseif f == 2 then o:m(0, 0, 9, 11, 9, 1, PL) o:m(0, 0, 10, 5, 4, 1.6, PLJ) else o:m(0, 0, 9, 11, 9, .4, INK) for i = 0, 2 do o:at(i * .3 - .3, 0, .7, 0, 1, i * 14 - 10, i * 12 - 12):m(0, 0, 0, 1.8, 1.8, 8, ({ PAL.pturkus, PAP, PAL.pindygoj })[i + 1]) end end
	elseif typ == 3 then
		for i = 0, 8 do local a = i * .7 + f o:at(cos(a) * .2, sin(a) * .2, 0, 0, 1, -sin(a) * -44, cos(a) * 44):m(0, 0, 0, 1.2, 1.2, 9 + i * f % 3, i % 2 == 0 and PAL.ppien or CIC) end o:m(0, 0, 1, 7, 7, 5, CIC) o:m(1, -1, 4, 6, 5, 3, PAL.ppien) if f == 2 then o:m(-2, -3, 7, 2, 2, 2, PAL.p1kwiat) end
	else
		o:m(0, 1, 0, 9, 9, 6, KO) o:m(0, -4.6, 0, 6, 6, 3.6, KO) o:m(0, 0, 6, 6, 6, .8, PAP) for q = -1, 1, 2 do o:m(q * 2.4, -3.8, 3.4, 2.2, .8, 2, INK) local w = o:at(q * .4, .1, .5, 0, 1, 0, q * 58) w:m(0, 0, 0, 1.8, 1.8, 5 + f, KD) w:m(q * .6, 0, 5 + f, 1.4, 1.4, 3, PAP) end o:m(0, -7.7, 1.6, 2.6, .5, 1, INK)
	end
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia: kamienny kufer ze skamieniałą muszlą na froncie; stan 0 = zamknięta, 1 = trwa walka (spirala świeci), 2..5 = otwiera się
function M.strongbox(stan, f)
	local o = R.model(0, 1.9)
	kopa(o, 11.4, 10)
	o:m(0, 0, 0, 20, 14, 1.8, SKC) o:m(0, 0, 1.8, 17, 11.4, 8, SK) o:m(0, 0, 4.6, 17.4, 11.8, 1.6, SKJ) for q = -1, 1, 2 do o:m(q * 7.6, 0, 1.8, 2.4, 12.4, 8.2, ZLC) end
	-- amonit: spirala z klocków na ciemnej płycie
	local on = stan == 1
	o:m(0, -5.9, 2.2, 12.4, .6, 7.4, CIC) o:m(0, -6.1, 2.2, 10, .6, 7.4, INK)
	for i = 0, 15 do local a, r = i * .56 + .6, 4.5 - i * .27 o:m(cos(a) * r, -6.6 - i * .04, 5 + sin(a) * r * .74, 1.9 - i * .06, 1, 1.7 - i * .05, on and (i + f * 3) % 4 == 0 and PAL.pturkusj or i % 3 == 0 and KC or KO) end
	o:m(0, -7.4, 5.2, 1.4, .6, 1.4, on and (f % 2 == 0 and BL or PAL.pturkusj) or PAL.pturkus)
	local w = o:at(0, .57, .98, 0, 1, max(0, stan - 1) * -24)
	w:m(0, -5.8, 0, 17.6, 12, 2.8, SK) w:m(0, -5.8, 2.8, 14, 9, 1.8, SKJ) w:m(0, -5.8, 4.6, 9, 5.4, 1.2, SK) for q = -1, 1, 2 do w:m(q * 7.6, -5.8, 0, 2.5, 12.6, 3.4, ZLC) w:m(q * 5, -5.6, 4.4, 3.4, 3, 2.6, KO) w:m(q * 5.4, -5.6, 7, 1.8, 1.8, 1.6, PAP) end
	w:m(0, -5.8, 5.8, 3, 3, 1.2, PAL.pturkus)
	if stan > 1 then o:m(0, 0, 9.2, 13, 8.4, .9, ZL) end
	return R.duszek(o, { prog = .5 })
end
-- ołtarzyk: zegar słoneczny z kocimi uszami i talerzem ości; stan 0 = czeka, 1 = płonie (fale), 2 = zgasł
function M.oltarz(stan, f)
	local o = R.model(0, 1.7)
	kopa(o, 11, 10)
	kr(o, 0, 0, 0, 21, 2.2, SKC) kr(o, 0, 0, 2.2, 14, 6, SK) kr(o, 0, 0, 5, 14.6, 1.4, KO) kr(o, 0, 0, 8.2, 20, 2, SKJ)
	for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 8.4, sin(a) * 8.4, 10.2, i % 3 == 0 and 2 or 1.2, i % 3 == 0 and 2 or 1.2, .6, stan == 1 and (i + f * 3) % 4 == 0 and PAL.czerj or i % 3 == 0 and ZL or SKC) end
	-- wskazówka: smukły kot z uszami; jego oczy pokazują, co się dzieje
	local e = stan == 1 and (f % 2 == 0 and PAL.czerj or BL) or stan == 0 and PAL.pturkusj or INK
	o:m(0, 4.6, 10.2, 6.4, 4.4, 5, PLC) o:m(0, 4.4, 15.2, 5, 3.8, 5, PL) o:m(0, 2.2, 15.4, 5.2, .8, 1.4, ZL) o:m(0, 4, 20, 6.8, 5, 4.8, PLC) for q = -1, 1, 2 do o:m(q * 2.3, 4.4, 24.8, 2, 1.8, 3.2, PLC) o:m(q * 1.7, 1.3, 21.8, 1.6, .5, 1.5, e) end o:m(0, 4, 24.8, 1.8, 1.8, 1.6, ZL)
	for q = -1, 1, 2 do
		kr(o, q * 6.4, -3.6, 10.2, 4, 1.8, KO)
		if stan < 2 then local h = stan == 1 and 3 + (f + q + 1) % 3 or 1.6 + f % 2 * .4 o:m(q * 6.4, -3.6, 12, 2.2, 2.2, h, stan == 1 and PAL.czerj or PAL.ogienj) o:m(q * 6.4, -3.6, 12, 1.3, 2.6, h * .5, BL) else o:m(q * 6.4, -3.6, 12, 1.8, 1.8, .4, INK) end
	end
	o:m(0, -4, 10.2, 8, 5.4, .8, PAL.pturkusj) o:m(0, -4, 11, 6.6, .9, .9, PAP) for i = -1, 1 do o:m(i * 1.6 - .2, -4, 11, .7, 4 - abs(i) * .7, .8, PAP) end o:m(-3.4, -4, 11, 2.2, 2.4, 1.5, PAP) o:m(3.6, -4, 11, .9, 3.2, .9, PAP)
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do karawanu: złamany maszt wozu z tablicą i czerwoną szmatą
function M.powrot()
	local o = R.model(20, 1.3)
	kopa(o, 5.6, 7) o:m(0, 0, 0, 2.6, 2.6, 24, PAL.ppien) o:at(0, 0, 2.4, 0, 1, 0, 24):m(0, 0, 0, 2, 2, 5, PAL.ppien)
	o:m(1.4, -1.6, 13, 16, 1.4, 5.4, PAL.wieko) o:m(10, -1.6, 14.2, 2.8, 1.4, 3, PAL.wieko) for i = 0, 1 do o:m(1.4, -2.4, 14 + i * 2.6, 14, .3, .4, PAL.pien) end
	for i = 0, 7 do local a = i * pi / 4 o:m(-2 + cos(a) * 1.9, -2.7, 15.7 + sin(a) * 1.9, .9, .5, .9, PAP) end o:m(-2, -2.7, 15.2, 1, .5, 1, PAP) o:m(4.4, -2.7, 15, 4, .5, 1.2, PAP) o:m(6.6, -2.7, 14.4, 1, .5, 2.4, PAP)
	for i = 0, 2 do o:m(3 + i * 3, i * .5, 20 - i * .5, 3.4, .9, 3.6 - i * .8, i % 2 == 0 and PAL.czer or PAL.czerj) end
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia (e = 0 zamknięty, 1 otwarty)
M.SCHOWKI = {
	{ n = "SAND CASTLE", dz = "szur", rys = function(e)
		local o = R.model(16, 1.2)
		kopa(o, 8, 9)
		if e == 0 then
			o:m(0, 0, 0, 13, 11, 5, PIC) o:m(0, 0, 5, 7, 6, 4, PIA) for i = -1, 1 do o:m(i * 2.6, 0, 9, 1.6, 6.4, 1.4, PIJ) end
			for q = -1, 1, 2 do for p = -1, 1, 2 do kr(o, q * 6, p * 5, 0, 5, 7.4, PIA) kr(o, q * 6, p * 5, 7.4, 5.6, 1.4, PIJ) end end
			o:m(0, -5.8, 0, 3.4, .6, 3.4, INK) o:m(0, 0, 10, .7, .7, 6, PAL.ppien) o:m(1.8, 0, 13, 3, .5, 2.4, PAL.czer)
		else o:m(0, 0, 0, 13, 11, 2, PIC) for q = -1, 1, 2 do kr(o, q * 6, 5, 0, 5, 4, PIA) kr(o, q * 6, -5, 0, 6, 1.8, PIJ) end o:m(0, 0, 2, 6, 5, 1.4, ZL) o:m(-1, 1, 3.4, 2, 2, 1, BL) o:at(.7, -.7, .1, 30, 1, 0, 70):m(0, 0, 0, .7, .7, 6, PAL.ppien) o:m(11, -8, 0, 3, 2, .6, PAL.czer) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "SADDLE BAG", dz = "szmata", rys = function(e)
		local o = R.model(-16, 1.2)
		o:m(0, 0, 0, 14, 9, 8, PAL.pterakc) for i = -1, 1 do o:m(i * 4.4, 0, 0, 1.4, 9.6, 8.2, PLJ) end o:m(0, -4.8, 1, 5.4, .8, 4.6, PAL.skoraj) for i = -2, 2 do o:m(i * 3, -5.1, 0, 1, .6, 2, ZL) end
		for q = -1, 1, 2 do o:m(q * 7.6, 0, 2, 1.4, 5, 4, PAL.pterak) end
		local w = o:at(0, .45, .8, 0, 1, e * -74) w:m(0, -4.6, 0, 14.4, 9.6, 1.6, PAL.pterak) w:m(0, -4.6, 1.6, 9, 6, .8, PL) w:m(0, -9, -2.4, 3, .8, 3, ZLC) if e == 1 then o:m(0, 0, 8, 11, 6, .4, INK) o:m(2, 0, 8, 3, 3, 1.4, ZL) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "SMILING SKULL", dz = "drewno", rys = function(e)
		local o = R.model(24, 1.3)
		kopa(o, 7, 8)
		o:m(0, 1.6, 1, 11, 10, 7, KO) o:m(0, 1.6, 8, 8, 7.4, 1.4, PAP) o:m(0, -4.6, 1, 8, 5, 4, KO) for q = -1, 1, 2 do o:m(q * 2.8, -4, 4.6, 2.8, .8, 3, INK) if e == 1 then o:m(q * 2.8, -4.4, 5.4, 1, .4, 1.2, ZL) end end o:m(0, -7.2, 3.4, 1.6, .4, 1.2, INK)
		local s = o:at(0, 0, .1, 0, 1, e * 30) s:m(0, -5.4, e == 1 and -1.4 or -.6, 7, 4.4, 1.4, KC) for i = -2, 2 do o:m(i * 1.5, -7, .8, 1, .6, 1.4, PAP) end if e == 1 then o:m(0, -7.6, 0, 5, 3, 1.4, ZL) o:m(3, -9.4, 0, 2, 2, .8, BL) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "WATER BARREL", dz = "pluski", rys = function(e)
		local o = R.model(10, 1.2)
		for z = 0, 3 do kr(o, 0, 0, z * 3.2, z % 3 == 0 and 11 or 12.4, 3.2, PAL.wieko) end for _, z in { 1.6, 9.4 } do kr(o, 0, 0, z, 12.8, 1.3, PAL.latarnia) end
		if e == 0 then kr(o, 0, 0, 12.8, 9.6, .8, PAL.ppien) o:m(0, 0, 13.6, 3, 3, 1.6, PAL.pien) else kr(o, 0, 0, 12.8, 9.4, .3, PAL.nieb) o:m(-1, 1, 13, 3, 2, .3, PAL.niebj) o:m(2, -1, 12.8, 2.4, 2.4, 1.4, ZL) kr(o, 9, -7, 0, 9, 1.2, PAL.ppien) o:m(9, -7, 1.2, 3, 3, 1.4, PAL.pien) end
		o:m(0, -6.6, 4, 2, 1.8, 1.4, ZLC) o:m(0, -7.4, 1.4, .8, .8, 2.4, PAL.niebj)
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "BURIED JAR", dz = "rozpad", rys = function(e)
		local o = R.model(-8, 1.25)
		kopa(o, 7.6, 9)
		if e == 0 then local b = o:at(0, 0, -.1, 0, 1, 14, 12) kr(b, 0, 0, 0, 12, 5, PAL.pterak) kr(b, 0, 0, 3, 12.5, 1.3, KO) kr(b, 0, 0, 5, 9, 2, PAL.pterak) kr(b, 0, 0, 7, 5.4, 2, PAL.pterakc) kr(b, 0, 0, 9, 7, 1.4, KO) kr(b, 0, 0, 10.4, 4.6, 1.6, PL)
		else kr(o, 0, 0, 0, 11, 2, PAL.pterak) kr(o, 0, 0, 2, 9, .3, INK) o:m(0, 0, 2, 5, 4, 1.6, ZL) o:m(-6, -4, 0, 4, 4, 3, PAL.pterak) o:m(6, -5, 0, 5, 3, 2, PAL.pterak) o:m(7, 5, 0, 3, 4, 4, PAL.pterakc) o:m(-8, 5, 0, 3, 3, 1.4, KO) end
		return R.duszek(o, { prog = .5 })
	end },
}
-- dziura: lej w wydmie, na dnie świecą kryształki soli, z brzegu zwisa lina z węzłami
function M.dziura(f)
	local o = R.model(0, 1)
	for i = 0, 13 do local a = i * pi / 7 o:m(cos(a) * 18, sin(a) * 18, 0, 8.4, 8.4, 2 + i * 7 % 5 * .8, ({ PIA, PIJ, PIC })[i % 3 + 1]) end
	kr(o, 0, 0, .2, 31, .1, CIC) kr(o, 0, 0, .3, 25, .1, PAL.p1jamac) kr(o, 0, 0, .4, 19, .1, PAL.p1jamad)
	for i = 0, 6 do local a = i * 2.4 + 1 local r = 2 + i % 3 * 2.6 o:m(cos(a) * r, sin(a) * r, .5, 1.6, 1.6, .2, (i + f) % 4 == 0 and PAL.p1solj or i % 3 == 0 and PAL.p1solr or PAL.p1sol) end
	for i = 0, 2 do o:at(-1.2 + i * 1.2, 1.5, 0, 0, 1, 16, i * 30 - 30):m(0, 0, 0, 2.2, 2.2, 8 + i % 2 * 3, i == 1 and KO or KC) end
	o:m(9, 14, 0, 2.6, 2.6, 9, PAL.ppien) o:m(9, 14, 9, 3.4, 3.4, 1, PAL.wieko) for i = 0, 6 do o:m(8.4 - i * .7, 12.6 - i * 2, 6.6 - i, 1.1, 2, 1.1, i % 3 == 2 and PAL.wieko or PAL.skoraj) end
	return R.duszek(o, { prog = .5 })
end
-- wyjście: lina z węzłami w słupie słońca, dookoła sypie się piasek
function M.wyjscie(f)
	local o = R.model(0, 1)
	kopa(o, 14, 12, f) kr(o, 0, 0, 0, 21 + f % 2, 1, PIA) kr(o, 0, 0, 1, 14, .6, PIJ)
	o:m(0, 2, 0, 1.6, 1.6, 64, PAL.skoraj) for i = 0, 7 do kr(o, 0, 2, 5 + i * 8, 3.8, 2.4, PAL.wieko) end
	for i = 0, 8 do local a = i * 2.4 o:m(cos(a) * (3 + i % 3 * 2), sin(a) * (3 + i % 3 * 2) + 2, (i * 13 - f * 6) % 60, 1, 1, 2.6, i % 2 == 0 and PIJ or PIA) end
	for i = 0, 5 do local a = i * pi / 3 + .5 o:m(cos(a) * 15, sin(a) * 15, 1, 1.6, 1.6, 3 + i % 3 * 2, i % 2 == 0 and PAL.p1sol or PAL.p1solj) end
	return R.duszek(o, { prog = .5 })
end
-- znajdźka: odłamek słońca, który spadł w piasek
M.ZNAJ = { n = "SUN SHARD", rys = function(f)
	local o = R.model(24, 1.35)
	kopa(o, 6, 7) kr(o, 0, 0, 0, 8, 1.4, CIC)
	local b = o:at(0, 0, .16 + ({ 0, .06, .12, .06 })[f % 4 + 1], f * 6, 1, 8)
	b:m(0, 0, 0, 3, 3, 2, ZLC) b:m(0, 0, 2, 5.6, 5, 3, ZL) b:m(0, 0, 5, 6.4, 5.4, 4, BL) b:m(0, 0, 9, 4.6, 4, 3, ZL) b:m(0, 0, 12, 2.6, 2.4, 2, BL) b:m(-1.4, -2.9, 5.4, 1.6, .5, 4, PAP)
	for i = 0, 7 do local a = i * pi / 4 + f * .2 b:m(cos(a) * (6.4 + f % 2), 0, 7 + sin(a) * (6.4 + f % 2), 1.2, .8, 1.2, i % 2 == 0 and BL or ZL) end
	return R.duszek(o, { prog = .5 })
end }

-- ---------- kot z zadaniem ----------
-- zgubiony lewy klapek w kwiatki, wbity w piasek
function M.klapek(f)
	local o = R.model(25, 1.75)
	local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	kopa(o, 6.4, 8)
	local b = o:at(0, .3, .7 + z * .1, 14, 1, 42, 0)
	b:m(0, 0, 0, 8, 6, 1.6, PAL.p1kwiat) b:m(0, -6, 0, 9.4, 7, 1.6, PAL.p1kwiat) b:m(0, 5.4, 0, 9, 6, 1.6, PAL.p1kwiat) b:m(0, 0, 1.6, 6.4, 5, .5, PAP) b:m(0, -6, 1.6, 7.8, 6, .5, PAP) b:m(0, 5.4, 1.6, 7.4, 5, .5, PAP)
	for q = -1, 1, 2 do b:at(0, -.76, .2, q * -34):m(0, 4, 0, 1.6, 8, 1.7, PAL.pturkus) end b:m(0, -7.6, 1.6, 1.6, 1.6, 2.8, PAL.pturkus) b:m(0, -7.4, 4, 3.8, 3.8, 1, PAP) b:m(0, -7.4, 5, 1.6, 1.6, .8, ZL) for i = 0, 2 do b:m(0, 3.6 + i * 1.8, 2.1, 5, .7, .2, PLJ) end
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 9, sin(a) * 9, 3 + (i + f) % 4 * 1.6, .9, .9, .9, ZL) end
	return R.duszek(o, { prog = .5 })
end
M.MOWA = {
	kot = "p1odkrywca", n = "MARCO PAWLO",
	nowe = "Ow! Hot! Ow! Hot!\nThe wind stole my left\nflip-flop. Send help!", ma = "It flew to the market\nup north. A bird waved\nat me with it. Rude!", gotowe = "Both feet! At last!\nPsst: a cracked wall\nhides something shiny.", koniec = "I mapped the desert.\nIt is mostly sand.\nYou're welcome!",
	ile = function() return require(script.Parent.Kampania).st.p1klapek and 1 or 0 end, trzeba = 1, zl = 4140, exp = 2990,
	rzecz = { k = "p1klapek", tab = "LEFT FLIP-FLOP", n = "FLIP-FLOP FOUND", m = M.klapek }, nag = "butyz", jak = 4,
}
M.RADAK = "The flip-flop lies in the forgotten market in the far north."
M.KOT = { "p1odkrywca", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAL.karton, n = PAL.kartonc, b = PAL.skora, szal = PAL.czer },
		-- kamizelka z kieszeniami, pas z manierką i zwinięta mapa na plecach
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 2.8, -3.4, 1, 2.4, .7, 7, PAL.karton) b:m(q * 2.8, -3.9, 4.4, 1.8, .5, 1.8, PAL.wieko) end b:m(0, -3.4, 0, 7.4, .8, 1.4, PAL.skora) b:m(0, -4, .1, 1.6, .4, 1.2, ZL) b:m(3.9, -1.4, -.6, 2, 2.6, 3.4, PAL.pturkus) b:m(3.9, -1.4, 2.8, 1, 1, .9, PAP) local m = b:at(0, .42, .1, 0, 1, 0, 34) m:m(0, 0, 0, 2.6, 2.6, 11, PAP) m:m(0, 0, 3, 2.9, 2.9, 1, PAL.czer) m:m(0, 0, 11, 1.4, 1.4, .3, INK) end,
		-- hełm odkrywcy z wiatraczkiem na czubku i spalony nos
		glowa = function(h) h:m(0, 0, 9.2, 17, 13.4, 1.2, PAP) h:m(0, 0, 9.2, 13, 16.6, 1.2, PAP) h:m(0, .2, 10.4, 12.4, 11, 1.6, PAL.czer) h:m(0, .2, 12, 12, 10.6, 3, PAL.krem) h:m(0, .2, 15, 9.4, 8.4, 1.8, PAL.krem) h:m(0, .2, 16.8, 5, 4.6, 1, PAP) h:m(0, .2, 17.8, .9, .9, 2.4, PAL.stal) h:m(0, .2, 20, 7, 1.4, .7, PAL.pturkus) h:m(0, .2, 20, 1.4, 5, .7, PAL.czerj) h:m(0, -6, 11, 3, .8, 3, ZL) h:m(0, -6.6, 11.8, 1.4, .4, 1.4, PAL.pturkusj) end }
end }

-- ---------- otoczenie planszy i jazda karawanem ----------
local function mo(rot, f) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = .4 }) end end
local function wal(o, x, y, z, d, h, k) for _, q in OSM do o:box(x, y, z, d * q[1], d * q[2], h, k) end end
-- wydma: niskie, obłe plastry wydłużone z wiatrem; grzbiet przesunięty i zagięty jak fala, bok zawietrzny ciemny
local function wydma(o, x, y, r, h)
	local n = max(4, floor(h * 3.2))
	for i = 0, n do
		local e = i / n
		local s = r * math.sqrt(1 - e * e * .93) * (1 - e * .22)
		local px, py = x + e * e * r * .42, y + e * r * .1
		local k = i == n and PIJ or i % 3 == 2 and PIC or i > n * .6 and PIJ or PIA
		for _, q in { { 2, .55 }, { 1.7, .95 }, { 1.2, 1.2 } } do o:box(px, py, e * h, s * q[1], s * q[2], h / n + .05, k) end
		o:box(px + s * .72, py - s * .1, e * h, s * .5, s * .74, h / n + .03, i % 2 == 0 and CIE or PIC)
	end
end
local function kaktus(o, x, y, h, k) o:box(x, y, 0, k, k, h, PAL.p1kaktus) o:box(x - k * .3, y - k * .51, .1, k * .16, .06, h - .2, PAL.p1kaktusj) o:box(x + k * .2, y - k * .51, .1, k * .16, .06, h - .2, PAL.p1kaktusc) o:box(x, y, h, k * .7, k * .7, .16, PAL.p1kaktusj) for q = -1, 1, 2 do local z = h * (q < 0 and .36 or .5) o:box(x + q * k * .95, y, z, k * .9, k * .62, k * .62, PAL.p1kaktus) o:box(x + q * k * 1.3, y, z, k * .62, k * .62, h * .3, PAL.p1kaktus) o:box(x + q * k * 1.3, y, z + h * .3, k * .5, k * .5, .16, PAL.p1kwiat) end end
local function zebro(o, x, y, q, h, gr) local s = o:at(x, y, 0, 0, 1, 0, q * 24) for k = 0, 5 do local g_ = gr * (1 - k * .13) s:box(0, 0, 0, g_, g_, h / 6 + .05, k % 2 == 0 and KC or KO) s = s:at(0, 0, h / 6, 0, 1, 0, -q * 15) end s:box(0, 0, 0, gr * .24, gr * .24, .3, PAP) end
local function lupek(o, x, y, w, h) for i = 0, 5 do o:box(x + (i % 2 - .5) * .24, y, h * i / 6, w * (1 - i * .07), w * .8 * (1 - i * .07), h / 6 + .02, ({ SKC, SK, PIC, SKJ, SK, SKJ })[i + 1]) end o:box(x + .2, y, h, w * .5, w * .4, .3, PIJ) end
M.OTOCZ = { drz = 4, nis = 3, barwa = PAL.p1cien,
	rz = {
		mo(0, function(o) wydma(o, 0, 0, 3.6, 3.4) wydma(o, 3, -.8, 1.9, 1.5) end),
		-- żebra olbrzyma
		mo(18, function(o) for i = -1, 1 do for q = -1, 1, 2 do zebro(o, q * 2.2, i * 2.1, q, 5.6 - abs(i) * .8, .74) end end for i = -2, 2 do o:box(0, i * 1.5, 0, .9, 1, .5, KC) end wydma(o, 2.8, 2.6, 1.5, .9) end),
		mo(0, function(o) lupek(o, 0, 0, 3.4, 7.2) lupek(o, 2.4, -.7, 2, 4) wydma(o, -2.4, -.8, 1.8, 1) end),
		mo(0, function(o) kaktus(o, -.5, 0, 5.4, 1.2) kaktus(o, 2, -.6, 2.6, .8) wydma(o, .6, 1.2, 1.6, .7) end),
		-- wrak kupieckiego wozu
		mo(20, function(o) o:at(0, 0, .3, 0, 1, 0, 10):box(0, 0, 0, 4.8, 2.2, 1, PAL.ppien) for i = -1, 1 do o:box(i * 1.8, -1, 1, .2, .2, 2.2 + i * .3, KO) o:box(i * 1.8, 1, 1, .2, .2, 2.4, KO) o:box(i * 1.8, 0, 3.1 + i * .15, .2, 2.1, .2, KO) end o:box(-1, 0, 3.2, 2, 2.2, .12, PL) o:box(-1.9, -1.1, 1.9, .9, .1, 1.3, PLJ) for i = 0, 7 do o:at(1.7, -1.4, .9, 0, 1, 12, i * 45):box(0, 0, .62, .74, .24, .22, PAL.pien) end wydma(o, 2.4, .8, 1.6, .8) end),
		-- wiatrowskaz z gałganami
		mo(20, function(o) o:box(0, 0, 0, .3, .3, 5.4, PAL.ppien) o:box(0, 0, 5.4, .5, .5, .4, ZLC) for i = 0, 3 do o:box(.5 + i * .62, 0, 4.4 - i * .1, .64, .14, .9 - i * .16, i % 2 == 0 and PAL.czer or PAP) end for i = 0, 2 do o:box(.4 + i * .5, 0, 2.9 - i * .14, .52, .12, .7 - i * .14, i % 2 == 0 and PL or PLJ) end wydma(o, .2, 0, 1.3, .5) end),
		-- czaszka wołu
		mo(0, function(o) o:box(0, 0, 0, 1.9, 1.7, 1.3, KO) o:box(0, -1, 0, 1.3, .8, .8, KO) o:box(0, 0, 1.3, 1.3, 1.2, .16, PAP) for q = -1, 1, 2 do o:box(q * .5, -.88, .7, .45, .1, .45, INK) o:box(q * 1.4, 0, .9, 1, .36, .36, KC) o:box(q * 1.9, 0, .9, .34, .34, 1.1, KO) o:box(q * 1.9, 0, 2, .2, .2, .3, PAP) end end),
		mo(0, function(o) wydma(o, 0, 0, 1.9, .9) end),
		mo(0, function(o) kaktus(o, 0, 0, 1.5, .7) o:box(-1.2, -.3, 0, .8, .7, .7, PAL.p1kaktusc) o:box(-1.2, -.3, .7, .3, .3, .2, PAL.p1kwiat) end),
		mo(0, function(o) for i, q in { { 0, 0, 1 }, { 1.3, .3, .7 }, { -1.1, .2, .5 } } do o:box(q[1], q[2], 0, 1.3 * q[3] + .3, 1.1 * q[3] + .2, q[3], i % 2 == 0 and SK or SKJ) o:box(q[1], q[2], q[3], q[3], .8 * q[3], .16, PIJ) end end),
	},
	-- brama: szczęki czerwia sterczą z piasku, między nimi ciemno; na kłach wisi szyld „nie budzić”
	brama = function()
		local o = R.model(45, 1)
		o:box(0, 1.6, 0, 6.2, .3, 5.6, INK)
		for q = -1, 1, 2 do
			for i = 0, 6 do o:box(q * (3.5 + (i < 2 and .3 or i > 4 and -.3 * (i - 4) or 0)), .1, i * .9, 1.7 - i * .1, 1.5, .94, i % 2 == 0 and PAL.p1brzuchc or PAL.p1brzuch) if i > 0 then o:box(q * (2.5 + (i > 4 and -.3 * (i - 4) or 0)), -.3, i * .9 + .1, .7, .5, .6, PAP) end end
			o:box(q * 4.6, -.3, 0, 2.4, 2.2, .9, PIA) o:box(q * 5.8, .2, 0, 2.6, 2, .5, PIC) o:box(q * 4.4, -.5, .9, 1.5, 1.3, .4, PIJ) o:box(q * 1.7, -.3, 4.4, .5, .5, 1.3, PAP)
		end
		o:box(0, .1, 5.7, 6.8, 1.7, 1, PAL.p1brzuch) o:box(0, .1, 6.7, 5, 1.4, .7, PAL.p1brzuchc) o:box(0, -.6, 5.6, 5.8, .3, .4, PAL.p1dziaslo) for i = -2, 2 do o:box(i * 1.05, -.7, 4.9, .55, .4, .8, PAP) end
		for q = -1, 1, 2 do o:box(q * 1.4, -.9, 6.3, 1.1, .4, 1, PAP) o:box(q * 1.25, -1.14, 6.4, .45, .1, .6, INK) o:at(q * 1.4, -1.1, 7.2, 0, 1, 0, q * 15):box(0, 0, 0, 1.7, .5, .4, KD) end
		for q = -1, 1, 2 do o:box(q * .8, -1, 3.9, .1, .1, 1.2, PAL.skoraj) end o:box(0, -1, 3, 2.4, .2, 1.1, PAL.wieko) for i = 0, 2 do o:box(i * .5 - .5, -1.14, 3.4 + i % 2 * .16, .3, .1, .4, INK) end
		return R.duszek(o, { prog = .4 })
	end,
	niebo = { PAL.nieb, PAL.pturkusj, PAL.ppiasekj, PAL.krem }, sl = PAL.blyskj, dal = PAL.p1wydmac, sr = PAL.p1wydmaj, tr = PAL.p1wydma, trc = PAL.p1wydmac, sc = PAL.p1ubite, scc = PAL.p1wydmaj, py = { PAL.papier, PAL.p1wydmaj } }
return M
