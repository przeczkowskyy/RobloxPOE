--!native
--!optimize 2
-- Miasto ze szkła, część trzecia: rzeczy krainy (skrzynie, kratę, ukryty mur, kocią kasę, ołtarzyk, schowki, dziurę do warsztatu, znajdźkę) i kot z zadaniem. Dokłada je Pus4.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local C4 = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local MO, MOC, MOJ = PAL.p4mos, PAL.p4mosc, PAL.p4mosj
local MU, MUC, MUJ = PAL.p4mur, PAL.p4murc, PAL.p4murj
local SZ, SZJ, SZC, BL, ZB = PAL.p4szk, PAL.p4szkj, PAL.p4szkc, PAL.p4blask, PAL.p4zlb
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
-- kopułka ze złotym szpicem
local function kop(o, x, y, z, r, c, cj) kr(o, x, y, z, r * 1.08, 1, MOJ) kr(o, x, y, z + .9, r, r * .2, c) kr(o, x, y, z + .8 + r * .2, r * .84, r * .16, c) kr(o, x, y, z + .7 + r * .36, r * .54, r * .13, cj) o:m(x, y, z + .6 + r * .48, r * .16, r * .16, r * .16, ZLO) end
-- koło zębate: leżące (płasko) i stojące przodem do -y
local function tryb(o, x, y, z, r, h, c) kr(o, x, y, z, r * 1.7, h, c) for i = 0, 7 do local a = i * pi / 4 o:m(x + cos(a) * r, y + sin(a) * r, z, r * .44, r * .44, h, c) end kr(o, x, y, z + h, r * .8, .4, MOC) end
local function trybS(o, x, y, z, r, k, c) for i = 0, 9 do local a = i * pi / 5 + k o:m(x + cos(a) * r, y, z + sin(a) * r - r * .2, r * .42, 1.4, r * .42, c) end for _, q in { { 1.7, .9 }, { .9, 1.7 }, { 1.36, 1.36 } } do o:m(x, y, z - q[2] * r / 2, q[1] * r, 1.6, q[2] * r, c) end o:m(x, y - .3, z - r * .4, r * .8, 1.6, r * .8, MOC) o:m(x, y - .6, z - r * .18, r * .36, 1.6, r * .36, ZLO) end
-- tarcza zegara patrząca na -y; g, m = kąty wskazówek w stopniach
local function tarcza(o, x, y, z, r, g_, m_, ram)
	for _, q in { { 2, 1 }, { 1, 2 }, { 1.6, 1.6 } } do o:m(x, y, z - q[2] * r / 2, q[1] * r, .8, q[2] * r, ram or ZLO) o:m(x, y - .4, z - q[2] * r * .4, q[1] * r * .8, .7, q[2] * r * .8, PAL.p4ksi) end
	for i = 0, 3 do local a = i * pi / 2 o:m(x + cos(a) * r * .64, y - .8, z + sin(a) * r * .64 - r * .06, r * .13, .3, r * .13, PAL.p4gra) end
	o:at(x * .1, (y - .9) * .1, z * .1, 0, 1, 0, g_):m(0, 0, 0, r * .16, .4, r * .44, INK) o:at(x * .1, (y - 1) * .1, z * .1, 0, 1, 0, m_):m(0, 0, 0, r * .12, .4, r * .66, PAL.czerc) o:m(x, y - 1.2, z - r * .09, r * .18, .4, r * .18, ZLO)
end

-- skrzynia jak mały pałac: kopuła jest wiekiem. e = uchylenie 0..4, uk = ukryta (fioletowe szkło), zl = po sułtanie
function C4.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.7 or 1.25)
	local a, b, c, cj = zl and PAL.p4gra or uk and PAL.p4fio or MU, zl and ZLO or uk and SZ or MOJ, zl and PAL.czerc or uk and PAL.p4szkc or PAL.p4kop, zl and PAL.p4zlb or uk and SZJ or PAL.p4kopj
	o:m(0, 0, 0, 15, 10.4, 7, a) o:m(0, 0, 0, 16, 11.4, 1.4, b) o:m(0, 0, 5.8, 15.6, 11, 1.2, b) for q = -1, 1, 2 do o:m(q * 7, 0, 0, 2, 11, 8, b) o:m(q * 4.2, -5.2, 2, 2.4, .5, 3.4, uk and BL or PAL.p4zlb) o:m(q * 4.2, -5.2, 5, 1.2, .5, .8, uk and BL or PAL.p4zlb) end
	if e > 0 then o:m(0, 0, 6.6, 12.6, 8, .9, ZLO) for i = 0, 3 do o:m(-4 + i * 2.7, i % 2 * 3 - 1.5, 7.2, 2, 2, 1, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	local w = o:at(0, .52, .72, 0, 1, e * -27)
	w:m(0, -5.2, 0, 16, 11.6, 1, b) w:m(0, -5.2, 1, 14.4, 10, 2.2, c) w:m(0, -5.2, 3.2, 11.4, 7.6, 1.6, c) w:m(0, -5.2, 4.8, 7, 4.8, 1.1, cj) w:m(0, -5.2, 5.8, 1.6, 1.6, 1.6, ZLO)
	for q = -1, 1, 2 do w:m(q * 3.6, -5.2, 1, 1, 10.4, 2.4, b) end
	if zl then tarcza(w, 0, -11, 1, 3, 40, -60) else w:m(0, -11, -1.6, 3, .9, 3.6, uk and SZJ or ZLO) w:m(0, -11.5, -.6, 1, .4, 1.4, INK) end
	return R.duszek(o, { prog = .5 })
end
-- wejście na tarczę zegara: z ziemi wyrastają mosiężne wskazówki, między nimi kręci się tryb; e = wysokość 0..6
function C4.krata(e, pion, sr)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.6, 10, .7, MOC) o:m(0, 0, .7, 3.4, 9.4, .4, MO)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4.2
	for i = -1, 1 do local H = h + (i == 0 and 3 or 0) o:m(0, i * 3.3, .8, 1.8, 1.8, H * .72, i == 0 and MOJ or MO) o:m(0, i * 3.3, .8 + H * .72, 2.4, 3, 1.6, MOC) o:m(0, i * 3.3, 2.2 + H * .72, 1.8, 2.2, H * .12 + 1, SZ) o:m(0, i * 3.3, 3.2 + H * .84, 1, 1.2, H * .1 + 1, SZJ) end
	if h > 8 then local b = o:at(.12, 0, 0, 90) trybS(b, 0, 0, h * .44, 3, e * .3, MOJ) o:m(0, 0, h * .7, 2.2, 10.2, 1.2, MOC) end
	return R.duszek(o, { prog = .5 })
end
-- ukryte przejście: ściana z desek i zegarów, przez szpary świeci; u = ile razy oberwała
function C4.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for i = 0, 3 do
		local y, H = -15 + i * 10, u == 0 and 23 or u == 1 and (i % 2 == 0 and 15 or 21) or (i == 1 and 13 or 4)
		o:m(i % 2 - .5, y, 0, 11, 9.4, H, i % 2 == 0 and PAL.p4warj or PAL.p4war) o:m(i % 2 - .5, y, 0, 12, 9.8, 2, MOC) if H > 12 then o:m(i % 2 - .5, y, 11, 12, 9.8, 1.6, MOC) end
		for s = -1, 1, 2 do if H > 18 or i == 1 then local b = o:at(s * .6, y * .1, 0, s * 90) if i % 2 == 1 then tarcza(b, 0, -.4, 6.6, 3.4, 60 + u * 80, 200) else trybS(b, 0, -.2, 7, 2.6, u * .4, MO) end end end
	end
	for _, q in { { -10, 3 }, { 0, 14 }, { 10, 4 } } do for s = -1, 1, 2 do o:m(s * 6.2, q[1], q[2], .5, 1.2, 5.6, INK) o:m(s * 6.4, q[1], q[2] + .8, .4, .6, 4, ZB) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- co pęka pod kotkiem: 1 = gliniany dzban, 2 = szklane flaszki, 3 = mała klepsydra
C4.RUP = { 1, 2, 2, 3, 1 }
C4.RUPKOL = { { PAL.pterak, PAL.p4gra, MOJ }, { SZ, SZJ, PAL.p4fioj }, { ZLO, SZJ, MOC } }
function C4.rupiec(typ, f)
	local o = R.model(f * 37, 1.05)
	if typ == 1 then
		local a = ({ PAL.pterak, PAL.p4gra, PAL.p4kop })[f] kr(o, 0, 0, 0, 6.6, 1.4, a) kr(o, 0, 0, 1.4, 10.6, 3, a) kr(o, 0, 0, 4.2, 12.6, 3.6, a) kr(o, 0, 0, 5, 13, 1.4, MOJ) kr(o, 0, 0, 7.6, 8.6, 1.8, a) kr(o, 0, 0, 9.2, 5, 2.6, a) kr(o, 0, 0, 11.6, 7.4, 1.2, MOJ) kr(o, 0, 0, 12.7, 4.6, .3, INK) for q = -1, 1, 2 do o:m(q * 4.4, 0, 8, 1.2, 1.4, 3.6, a) end
	elseif typ == 2 then
		for i, q in { { 0, 0, 8, SZ, SZJ }, { 5.6, -1.6, 5.4, PAL.p4fioj, PAP }, { -4.6, 3.4, 6, PAL.p4kopj, SZJ }, { -3.6, -4.4, 4.4, PAL.p4fio, PAL.p4fioj } } do local w = q[3] kr(o, q[1], q[2], 0, w, w * .7, q[4]) kr(o, q[1], q[2], w * .7, w * .6, w * .2, q[4]) o:m(q[1], q[2], w * .88, w * .26, w * .26, w * (.4 + (i + f) % 3 * .14), q[5]) o:m(q[1], q[2], w * (1.26 + (i + f) % 3 * .14), w * .4, w * .4, 1, MOJ) o:m(q[1] - w * .24, q[2] - w * .4, w * .3, w * .14, .5, w * .24, PAP) end
	else
		o:m(0, 0, 0, 10, 9, 1.4, MOC) o:m(0, 0, 12.6, 10, 9, 1.4, MOC) for q = -1, 1, 2 do for p = -1, 1, 2 do o:m(q * 4, p * 3.4, 1.4, 1, 1, 11.4, MO) end end
		kr(o, 0, 0, 1.4, 6.8, 3.6, SZJ) kr(o, 0, 0, 4.8, 3.6, 1.4, SZJ) kr(o, 0, 0, 6.2, 1.8, 1.6, SZJ) kr(o, 0, 0, 7.8, 3.6, 1.4, SZJ) kr(o, 0, 0, 9, 6.8, 3.6, SZJ) kr(o, 0, 0, 1.6, 7, 1.4 + f * .5, ZLO) kr(o, 0, 0, 9, 7, 2.4 - f * .4, ZLO)
	end
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia: wielki zegar-kasa z kocimi uszami. stan 0 = drzemie, 1 = trwa walka (wskazówki szaleją), 2..5 = otwiera się; f = klatka 0..3
function C4.strongbox(stan, f)
	local o = R.model(0, 1.8)
	local w1, d = stan == 1, stan == 1 and (f % 2 - .5) * .8 or 0
	for q = -1, 1, 2 do for p = -1, 1, 2 do o:m(q * 6.4, p * 4.4, 0, 3.4, 3.4, 2.4, MOC) end end
	o:m(d, 0, 2, 16.4, 12, 13, PAL.p4gra) o:m(d, 0, 2, 17.4, 13, 1.8, MOJ) o:m(d, 0, 13.6, 17.4, 13, 1.8, MOJ) for q = -1, 1, 2 do o:m(d + q * 7.8, -.2, 2, 1.8, 12.8, 13, MO) trybS(o:at((d + q * 8.6) * .1, 0, 0, q * 90), 0, 0, 8.6, 3.4, w1 and f * .5 or .2, MOJ) end
	-- wieko z uszami, gałką i brzękiem monet
	o:m(d, 0, 15.2, 14.6, 10.6, 1.8, PAL.p4gra) for q = -1, 1, 2 do o:m(d + q * 5.4, 1, 16.4, 3.8, 3, 3.4, PAL.p4gra) o:m(d + q * 5.4, 1, 19.4, 2, 2, 1.8, PAL.p4gra) o:m(d + q * 5.4, -.6, 17, 1.8, .4, 2, PAL.roz) end o:m(d, 1, 16.8, 3.4, 3.4, 1.6, ZLO)
	if stan < 2 then
		tarcza(o, d, -6.4, 8.6, 5.4, w1 and f * 90 or -40, w1 and -f * 90 + 30 or 50)
		-- zaspane oczy na tarczy; w walce szeroko otwarte
		for q = -1, 1, 2 do if w1 then o:m(d + q * 2, -7.8, 8.8, 2, .5, 2.2, f % 2 == 0 and PAL.czer or PAL.czerj) o:m(d + q * 2, -8.1, 9.4, .8, .4, 1, PAP) else o:m(d + q * 2, -7.8, 9.4, 1.9, .5, .6, INK) end end
	else
		-- drzwi z tarczą odjeżdżają na bok, w środku skarb
		o:m(0, -6, 3.8, 11.6, .6, 9.6, INK) o:m(0, -6.3, 3.8, 10, .6, 2.2, ZLO) for i = 0, 4 do o:m(-4 + i * 2, -6.7, 5.4 + i % 2 * 1.2, 1.9, .8, 1.6, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end if stan > 3 then o:m(1.4, -6.7, 7.4, 2.4, .8, 3, SZ) o:m(-2, -6.7, 7.8, 2, .8, 2, PAL.czer) end
		local dr = o:at(-.62, -.64, 0, -(stan - 1) * 27) dr:m(5.8, 0, 3.4, 11.8, 1.4, 10.4, MO) tarcza(dr, 5.8, -.9, 8.6, 4.8, 120, 30)
	end
	return R.duszek(o, { prog = .5 })
end
-- koci ołtarzyk z ośćmi: tarcza zegara słonecznego, a wskazówką jest posążek kota. stan 0 = czeka, 1 = płonie (fale), 2 = zgasł
function C4.oltarz(stan, f)
	local o = R.model(0, 1.7)
	kr(o, 0, 0, 0, 20, 1.8, MUC) kr(o, 0, 0, 1.8, 13, 6, MU) for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 6, sin(a) * 6, 1.8, 1.6, 1.6, 6, i % 2 == 0 and PAL.p4kop or MUJ) end
	kr(o, 0, 0, 7.6, 20.4, 1.4, MOJ) kr(o, 0, 0, 9, 19, .8, stan == 1 and PAL.p4fio or PAL.p4gra)
	for i = 0, 11 do local a = i * pi / 6 local c = stan == 2 and MUC or stan == 1 and (i + f) % 3 == 0 and PAL.czerj or i % 3 == 0 and ZLO or MOJ o:m(cos(a) * 8, sin(a) * 8, 9.8, 1.2, 1.2, .5, c) end
	-- lampki oliwne po bokach
	for q = -1, 1, 2 do o:m(q * 6.6, -4, 9.8, 3, 2.2, 1.6, MO) o:m(q * 6.6, -5.4, 10.4, 1.2, 1.4, .9, MOJ) if stan < 2 then local e = (f + (q > 0 and 1 or 0)) % 2 o:m(q * 6.6, -5.6, 11.4, 1.4, 1.2, 2 + e, stan == 1 and PAL.czer or BL) o:m(q * 6.6, -5.6, 11.4, .8, .8, 1.2 + e, stan == 1 and ZB or PAP) end end
	-- rybia ość na talerzu
	kr(o, 0, -4.4, 9.8, 8.6, .7, SZJ) o:m(0, -4.4, 10.5, 7.4, .9, .9, PAP) for i = -2, 2 do o:m(i * 1.3, -4.4, 10.5, .6, 3.8 - abs(i) * .5, .7, PAP) end o:m(-4.2, -4.4, 10.5, 2.2, 2.2, 1.4, PAP) o:m(-4.5, -5.6, 11, .6, .3, .6, INK) o:m(4.2, -4.4, 10.5, .8, 3.2, .8, PAP)
	-- posążek z trójkątnym ogonem-gnomonem
	local s, e = stan == 1 and PAL.p4fio or PAL.p4mos, stan == 1 and (f % 2 == 0 and PAL.blyskj or PAL.czerj) or stan == 0 and BL or INK
	o:m(0, 3.4, 9.8, 5.6, 4.4, 5.6, s) o:m(0, 2.8, 15, 7, 5.4, 4.8, s) for q = -1, 1, 2 do o:m(q * 2.5, 2.8, 19.8, 1.9, 1.8, 2.6, s) o:m(q * 1.6, -.1, 16.8, 1.6, .5, 1.6, e) o:m(q * 1.6, 1, 9.8, 1.7, 2, 1.6, s) end o:m(0, -.1, 15.8, 1, .4, .7, PAL.roz) o:m(0, 2.6, 19.6, 2, 1, 1, ZLO)
	for i = 0, 4 do o:m(0, 6 + i * .5, 9.8 + i * 2.2, 1.2, 3 - i * .5, 2.3, MOJ) end
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do karawanu: latarnia z półksiężycem i deska z kołem od wozu
function C4.powrot()
	local o = R.model(20, 1.3)
	kr(o, 0, 0, 0, 8, 1.6, MUC) o:m(0, 0, 1.4, 2, 2, 20, MO) kr(o, 0, 0, 6, 3.4, 1, MOJ) o:m(1, -1.7, 12, 15, 1.4, 5.6, PAL.p4warj) o:m(9, -1.7, 13, 2.6, 1.4, 3.6, PAL.p4warj) o:m(1, -1.8, 17.2, 13, 1.6, .8, PAL.p4kop)
	for i = 0, 7 do local a = i * pi / 4 o:m(-1 + cos(a) * 1.9, -2.7, 14.5 + sin(a) * 1.9, .9, .5, .9, PAL.pkosc) end o:m(-1, -2.7, 14.3, 1.2, .5, 1.2, PAL.pkosc)
	o:m(0, 0, 21.2, 4.6, 4.6, 1, MOJ) o:m(0, 0, 22.2, 3.6, 3.6, 4, ZB) for q = -1, 1, 2 do for p = -1, 1, 2 do o:m(q * 2, p * 2, 22.2, .7, .7, 4, MO) end end o:m(0, 0, 26.2, 5, 5, 1.2, PAL.p4gra) o:m(0, 0, 27.4, 3, 3, 1, PAL.p4gra) o:m(0, 0, 28.6, 3, .8, .8, ZLO) for q = -1, 1, 2 do o:m(q * 1.5, 0, 29.2, .8, .8, 1.6, ZLO) end
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: rys(e), e = 0 zamknięty, 1 otwarty
C4.SCHOWKI = {
	{ n = "DUSTY OLD LAMP", dz = "puszka", rys = function(e)
		local o = R.model(-20, 1.3)
		kr(o, 0, 0, 0, 12, 1.4, PAL.p4fio) kr(o, 0, 0, 1.4, 10, .8, PAL.p4fioj) for _, q in { { -5.6, -3 }, { 5.6, -3 }, { -5, 4 }, { 5, 4 } } do o:m(q[1], q[2], 0, 1.4, 1.4, 1, ZLO) end
		kr(o, 0, 0, 2.2, 5, 1, MO) kr(o, 0, 0, 3.2, 9.6, 2.6, ZLO) kr(o, 0, 0, 5.6, 7, 1.4, ZLO) for i = 0, 3 do o:m(5 + i * 1.3, 0, 3.8 + i * .9, 1.8, 2 - i * .3, 1.6, ZLO) end for _, q in { { -5.6, 4, 2.6, 1 }, { -6.6, 4.4, 1, 3 }, { -5.6, 6.8, 2.4, 1 } } do o:m(q[1], 0, q[2], q[3], 1.2, q[4], MOJ) end
		if e == 0 then kr(o, 0, 0, 7, 4, 1.2, MOJ) o:m(0, 0, 8.2, 1.2, 1.2, 1.4, PAL.czer)
		else -- dżin jest na urlopie: dym i tabliczka
			o:m(-4, -5, 0, 3, 3, 1, MOJ) for i, q in { { 9.6, 8, 3 }, { 10.4, 11, 4 }, { 9, 14.6, 5 }, { 10.6, 18.6, 3.6 } } do kr(o, q[1], 0, q[2], q[3] * 1.2, 2.6, i % 2 == 0 and PAL.p4fioj or PAP) end o:at(.2, -.5, .22, 10, 1, -14):m(0, 0, 0, 6, .6, 3.6, PAL.karton) o:m(1.8, -5.9, 3.6, 3.4, .4, .6, INK) o:m(2, -5.7, 5, 2.4, .4, .6, INK) o:m(-2, -7, 0, 2.2, 2.2, .7, ZLO)
		end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "ROLLED UP RUG", dz = "szmata", rys = function(e)
		local o = R.model(-32, 1.3)
		if e == 0 then for _, q in { { 6, 3 }, { 3, 6 }, { 5, 5 } } do o:m(0, 0, 3 - q[2] / 2, 18, q[1], q[2], PAL.p4gra) for p = -1, 1, 2 do o:m(p * 7, 0, 3 - q[2] * .53, 1.6, q[1] * 1.06, q[2] * 1.06, ZLO) o:m(p * 9.1, 0, 3 - q[2] * .3, .5, q[1] * .6, q[2] * .6, PAL.czerc) end end o:m(0, 0, -.1, 1.2, 6.6, 6.4, PAL.czerc) o:m(0, -3.4, 4, 3, 1.2, 1.4, PAL.czerc)
		else o:m(0, -2, 0, 17, 13, .6, PAL.p4gra) o:m(0, -2, .6, 14, 10, .2, ZLO) o:m(0, -2, .8, 12.6, 8.6, .2, PAL.czerc) o:m(0, -2, 1, 5, 4, .2, ZLO) for i = -3, 3 do o:m(i * 2.4, -9.2, 0, 1, 1.6, .5, ZLO) end o:m(0, 5.4, .4, 17.4, 3, 2.8, PAL.p4gra) o:m(3, -3, 1, 2.6, 2.6, .8, PAL.blyskj) o:m(-3, -1, 1, 2, 2, .7, ZLO) o:m(-1, -5, 1, 1.6, 1.6, 1.4, SZ) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "BROKEN CUCKOO CLOCK", dz = "drewno", rys = function(e)
		local o = R.model(12, 1.3)
		kr(o, 0, 0, 0, 12, 1.4, PAL.p4wyd) local b = o:at(0, 0, .1, 0, 1, -8, 8)
		b:m(0, 0, 0, 11, 6.4, 11, PAL.p4warj) b:m(0, 0, 0, 12, 7.4, 1.6, MOC) for i = 0, 3 do b:m(0, 0, 10.6 + i * 1.5, 14 - i * 3.6, 8, 1.7, i % 2 == 0 and PAL.czerc or PAL.p4mosc) end tarcza(b, 0, -3.4, 4.4, 2.8, 130, -20)
		b:m(0, -3.4, 8, 3.8, .6, 3.4, e == 1 and INK or PAL.p4mosc)
		if e == 1 then -- kukułka wyskakuje na sprężynie
			for i = 0, 3 do b:m(0, -4 - i * 1, 9.2 + i % 2 * .4, 1.2, .7, .9, PAL.stalj) end b:m(0, -9, 8.8, 2.8, 2.8, 2.6, PAL.p4kopj) b:m(0, -10.8, 9.6, 1, 1.4, .8, ZLO) for q = -1, 1, 2 do b:m(q * .9, -10.4, 10.4, .6, .3, .7, INK) end o:m(3.6, -7, 0, 2.4, 2.4, .8, ZLO) o:m(-3.4, -6.4, 0, 2, 2, .7, PAL.zlotoc)
		else b:m(.8, -3.9, 9.2, .7, .4, .7, ZLO) end
		for q = -1, 1, 2 do o:m(q * 2.4, -4.6, 0, 1.6, 1.6, 2, MOJ) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "GIANT SLIPPER", dz = "szmata", rys = function(e)
		local o = R.model(e == 1 and 30 or -40, 1.3)
		local b = e == 0 and o or o:at(0, .2, .3, 0, 1, 0, 62)
		b:m(0, 1, 0, 7, 15, 1.4, MOC) b:m(0, 4.6, 1.4, 6.6, 7.4, 4.6, PAL.p4fio) b:m(0, 4.8, 5.6, 5, 5.6, .6, INK) b:m(0, -2.6, 1.4, 7, 8, 3.8, PAL.p4fio) b:m(0, -7, 1.2, 4.6, 3, 3, PAL.p4fio) b:m(0, -9, 2.6, 2.6, 2.4, 2.6, PAL.p4fio) b:m(0, -9.8, 4.8, 1.8, 1.8, 2.6, PAL.p4fioj) b:m(0, -8.8, 7, 2.2, 2.2, 2, ZLO)
		b:m(0, 1, 5, 7.4, 1, 1.2, ZLO) b:m(0, 4.8, 5.4, 7.2, 8, .5, ZLO) b:m(0, 4.8, 5.8, 5.2, 5.8, .3, INK) kr(b, 0, -3, 5, 3.4, .8, ZLO) b:m(0, -3, 5.6, 1.4, 1.4, .7, BL) for q = -1, 1, 2 do b:m(q * 3.5, -1, 2.6, .4, 2, 1.4, ZLO) end
		if e == 1 then o:m(-5, -4, 0, 2.4, 2.4, .8, ZLO) o:m(-2.4, -7, 0, 2, 2, .7, PAL.zlotoc) o:m(-6.4, .4, 0, 2.6, 2, 2, PAL.p4warj) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "JAR OF YESTERDAY", dz = "puszka", rys = function(e)
		local o = R.model(16, 1.3)
		kr(o, 0, 0, 0, 9, 1.2, MO) if e == 0 then kr(o, 0, 0, 1.2, 10.4, 9, SZJ) kr(o, 0, 0, 1.4, 10.6, 3.6, ZLO) kr(o, 0, 0, 5, 7, 1, ZB) kr(o, 0, 0, 10, 7.4, 1.4, SZJ) kr(o, 0, 0, 11.4, 8.6, 1.8, PAL.czerc) o:m(0, 0, 13, 2, 2, 1, MOJ) o:m(-2, -5, 6, 1, .5, 3.4, PAP)
		else kr(o, 0, 0, 1.2, 10.4, 3, SZJ) kr(o, 0, 0, 1.4, 10.6, 1.4, ZLO) for i = 0, 5 do local a = i * 1.05 o:m(cos(a) * 4.6, sin(a) * 4.6, 4, 2, 1.4, 1.6 + i % 3 * 1.4, SZJ) end kr(o, -1, -6.4, 0, 8, .8, ZLO) o:m(-1, -6.4, .8, 3.4, 3, 1, ZB) o:m(6.4, -4, 0, 5, 5, 1.6, PAL.czerc) o:m(2, -8, .8, 1.8, 1.8, 1.4, SZ) end
		o:m(0, -5.3, 3.4, 5, .4, 3, PAL.krem) o:m(0, -5.6, 5, 3.4, .3, .5, INK) o:m(-.4, -5.6, 4, 2.6, .3, .5, INK)
		return R.duszek(o, { prog = .5 })
	end },
}
-- dziura do warsztatu: mozaikowa cembrowina, w środku kręcone mosiężne schody i światło
function C4.dziura(f)
	local o = R.model(0, 1)
	for i = 0, 15 do local a = i * pi / 8 o:m(cos(a) * 18, sin(a) * 18, 0, 7.4, 7.4, 2 + i % 2 * .5, ({ PAL.p4kop, MUJ, PAL.p4gra, MU })[i % 4 + 1]) end
	kr(o, 0, 0, .2, 31, .1, INK) kr(o, 0, 0, .35, 21, .1, PAL.p4warc) kr(o, 0, 0, .5, 13 - f % 2, .1, PAL.p4mosc) kr(o, 0, 0, .65, 7 - f % 2, .1, ZB)
	for i = 0, 6 do local a = i * .52 + 1.2 o:m(cos(a) * 11, sin(a) * 11, .7, 6, 4, max(.3, 5.4 - i * .8), i % 2 == 0 and MO or MOJ) end
	-- poręcz i trybik, który się obraca
	for i = 0, 3 do local a = i * .8 + 1.2 o:m(cos(a) * 14.6, sin(a) * 14.6, 2, 1.2, 1.2, 9, MO) o:m(cos(a) * 14.6, sin(a) * 14.6, 11, 1.8, 1.8, 1.4, ZLO) end trybS(o:at(-1.3, 1.2, 0, -30), 0, 0, 6.4, 4, f * .16, MOJ)
	return R.duszek(o, { prog = .5 })
end
-- wyjście z warsztatu: mosiężna drabina w słupie księżycowego światła
function C4.wyjscie(f)
	local o = R.model(0, 1)
	kr(o, 0, 0, 0, 26, .3, PAL.p4mosc) kr(o, 0, 0, .3, 22 + f % 2, .2, PAL.p4ksi) for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 13, sin(a) * 13, 0, 3, 3, .9, i % 3 == 0 and ZLO or MO) end
	for q = -1, 1, 2 do o:m(q * 4.6, 2, 0, 1.6, 1.6, 64, MO) for i = 0, 3 do o:m(q * 4.6, 2, 6 + i * 16, 2.2, 2.2, 1.4, MOJ) end end for i = 0, 9 do o:m(0, 2, 4 + i * 6, 9, 1.4, 1.4, (i + f) % 5 == 0 and PAL.p4zlb or MOJ) end
	o:m(0, 2, 63, 14, 3, 1.6, MOC) for i = 0, 2 do o:m(cos(i * 2.1 + f) * 8, sin(i * 2.1 + f) * 6, 8 + (i * 17 + f * 6) % 44, 1, 1, 1.6, PAP) end
	return R.duszek(o, { prog = .5 })
end
-- znajdźka: serce ze szkła
C4.ZNAJ = { n = "GLASS HEART", rys = function(f)
	local o = R.model(45, 1.35)
	kr(o, 0, 0, 0, 11, 1, MO) kr(o, 0, 0, 1, 8, .8, MOJ) o:m(0, 0, 1.6, 1.4, 1.4, 2.4, MO)
	local b = o:at(0, 0, .42 + (f % 4 < 2 and f % 2 * .06 or .06 - f % 2 * .06), 0)
	for i, w in { 2, 4.6, 7.2, 9.4, 10.6, 10.6 } do b:m(0, 0, (i - 1) * 1.5, w, 3.6, 1.6, i % 2 == 0 and SZ or PAL.p4fioj) b:m(0, 0, (i - 1) * 1.5, w * .7, 4.4, 1.6, SZJ) end for q = -1, 1, 2 do b:m(q * 2.8, 0, 9, 4.6, 3.8, 1.8, SZ) b:m(q * 2.8, 0, 10.6, 2.8, 3, 1, SZJ) end
	b:m(0, -2.4, 4, 3.4, .5, 3.4, f % 2 == 0 and PAL.czerj or PAL.roz) b:m(-3, -2.4, 7.4, 1.8, .5, 1.8, PAP) local a = f * pi / 2 for i = 0, 2 do local e = a + i * 2.1 o:m(cos(e) * 7, sin(e) * 7, 7 + sin(e * 2) * 3, 1, 1, 2, i == 0 and PAP or BL) end
	return R.duszek(o, { prog = .5 })
end }

-- ---------- kot z zadaniem ----------
-- cień kota, który zwiał i uciął sobie drzemkę
local function cien(f)
	local o = R.model(35, 1.5) local C, J, b = PAL.p4gra, PAL.pnoc, f * .5
	o:m(0, 0, 0, 15, 11, .3, J) o:m(.6, .4, .3, 11, 8, 2.6 + b, C) o:m(1.4, .8, 2.8 + b, 8, 5.6, 1.2, C) o:m(-5, -2, .3, 6.6, 6, 4.4, C) for q = -1, 1, 2 do o:m(-5 + q * 2.2, -1.2, 4.6, 1.8, 1.6, 2, C) o:m(-5 + q * 1.5, -5.1, 2.4, 1.6, .4, .5, SZJ) end o:m(-5, -5.1, 1.4, .8, .4, .5, SZJ)
	for i = 0, 4 do o:m(6.4 - i * 1.4, -4.6 - (i == 2 and .5 or 0), .3, 2, 2, 1.6, C) end
	for i = 0, 1 do o:m(-1 + i * 3, -1, 8 + i * 3.4 + b * 1.4, 2 + i * .8, .6, .6, PAP) o:m(-1 + i * 3, -1, 10 + i * 3.8 + b * 1.4, 2 + i * .8, .6, .6, PAP) o:m(-.8 + i * 3.1, -1, 9 + i * 3.6 + b * 1.4, .8, .6, .8, PAP) end
	return R.duszek(o, { prog = .5 })
end
C4.cien = cien
C4.MOWA = {
	kot = "p4cienisty", n = "SHADY SAM",
	nowe = "I sell the finest shade.\nLast noon my own SHADOW\nquit. No notice. Nothing.", ma = "It naps under glass trees,\nfar south west, past\nthe mirrors. Lazy thing!", gotowe = "There you are! Bad shadow!\nPsst: in the clock cellar\none shelf sounds hollow.", koniec = "Together again.\nWe even dress the same.",
	ile = function() return require(script.Parent.Kampania).st.p4cien and 1 or 0 end, trzeba = 1, zl = 4600, exp = 4000,
	rzecz = { k = "p4cien", tab = "SAM'S SHADOW", n = "SHADOW CAUGHT", m = cien }, nag = "helms", jak = 4,
}
C4.RADAK = "Sam's shadow naps in the glass orchard, in the far south west corner of the city."
-- biały kot w ciemnych okularach, z parasolem zamiast kapelusza
C4.KOT = { "p4cienisty", function(fut) return {
	fut = fut("bialy"), stroj = { t = PAL.p4gra, n = PAL.p4fio, b = PAL.czerc, szal = ZLO },
	tulow = function(b) b:m(0, -2.95, -.4, 6.8, .5, 7, PAL.p4gra) b:m(0, -3.2, -.6, 1.4, .4, 7.2, ZLO) for q = -1, 1, 2 do b:m(q * 2.6, -3.3, .6, 1.8, .4, 2.4, PAL.p4kopj) b:m(q * 2.6, -3.5, 1.4, 1, .3, 1, INK) end end,
	glowa = function(h)
		-- okulary przeciwsłoneczne w środku nocy
		h:m(0, -6.5, 5.4, 11.4, .5, 1, ZLO) for q = -1, 1, 2 do h:m(q * 3.5, -6.7, 3.4, 5, .5, 3.4, INK) h:m(q * 3.5 - .8, -7, 5.2, 1.4, .3, .9, PAL.p4kopj) end
		-- parasol na głowie: pasiasty, z frędzlami i złotą gałką
		h:m(0, .4, 10, 1.6, 1.6, 6.4, MO) for i = 0, 7 do local a = i * pi / 4 local x, y = cos(a), sin(a) h:m(x * 8.4, .4 + y * 8.4, 13.4, 5, 5, 1.6, i % 2 == 0 and PAL.czerc or PAP) h:m(x * 9.8, .4 + y * 9.8, 12.2, 1, 1, 1.8, ZLO) end
		kr(h, 0, .4, 14.6, 18, 1.8, PAL.czerc) kr(h, 0, .4, 16.2, 12, 1.6, PAP) kr(h, 0, .4, 17.6, 6.6, 1.4, PAL.czerc) h:m(0, .4, 18.8, 1.8, 1.8, 2.2, ZLO)
	end,
} end }
return C4
