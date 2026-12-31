--!native
--!optimize 2
-- Strefa średniowieczna (THE OLD KINGDOM): wspólny wygląd skrzyń, krat, rupieci, ołtarza, schowków i drogowskazów, teren za ścianami, widok w podróży, tło minimapy i okna mapy oraz muzyka bazy.
-- Krainy sre1..sre5 biorą stąd wszystko, czego nie mają u siebie (Las.luau). Baza: Wioska.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Sr = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZLC = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc
local KA, KJ, KC, DR, DJ, DC = PAL.srkam, PAL.srkamj, PAL.srkamc, PAL.srdre, PAL.srdrej, PAL.srdrec
local HE, HC, HJ, GR, GC, GJ, ZE, ZJ, ZC = PAL.srher, PAL.srherc, PAL.srherj, PAL.srgra, PAL.srgrac, PAL.srgraj, PAL.srzel, PAL.srzelj, PAL.srzelc
local SL, SC, SJ = PAL.srslo, PAL.srsloc, PAL.srsloj

-- ---------- klocki, z których korzystają też krainy ----------
-- okrągły krążek z trzech klocków (r = średnica)
local function kr(o, x, y, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end
Sr.kr = kr
-- walec leżący w poprzek (oś x), środek na wysokości z
function Sr.walec(o, x, y, z, r, dl, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, dl, q[1] * r, q[2] * r, k) end end
-- tarcza herbowa: a = barwa pola, b = barwa znaku; znak: "lapa", "korona", "ryba" albo nic
function Sr.herb(o, x, y, z, k, a, b, znak)
	local h = o:at(x * .1, y * .1, z * .1, 0, k)
	h:m(0, 0, 3, 8, .7, 6.4, b) h:m(0, 0, 1.4, 6.4, .7, 2, b) h:m(0, 0, 0, 3.6, .7, 1.6, b)
	h:m(0, -.3, 3.4, 6.6, .7, 5.4, a) h:m(0, -.3, 2, 5, .7, 1.6, a) h:m(0, -.3, .8, 2.4, .7, 1.4, a)
	if znak == "lapa" then h:m(0, -.7, 3.2, 3, .5, 2.2, b) for i = -1, 1 do h:m(i * 1.6, -.7, 5.8 + (i == 0 and .5 or 0), 1.1, .5, 1.3, b) end
	elseif znak == "korona" then h:m(0, -.7, 3.4, 4.4, .5, 1.5, b) for i = -1, 1 do h:m(i * 1.7, -.7, 4.8, 1, .5, 1.5 + (i == 0 and .8 or 0), b) end
	elseif znak == "ryba" then h:m(.4, -.7, 4, 3.4, .5, 2, b) h:m(-1.9, -.7, 3.6, 1, .5, 2.8, b) h:m(1.2, -1, 4.9, .7, .3, .7, INK) end
end
-- chorągiew wisząca w dół z ząbkami: szerokość w, długość h
function Sr.chorag(o, x, y, z, w, h, a, b, znak)
	o:m(x, y, z, w + 2.4, .9, .9, DC) o:m(x, y - .3, z - h, w, .6, h, a) for q = -1, 1, 2 do o:m(x + q * w * .42, y - .5, z - h, w * .12, .5, h, b) o:m(x + q * w * .34, y - .3, z - h - w * .22, w * .3, .6, w * .24, a) end
	if znak then Sr.herb(o, x, y - .8, z - h * .5 - 4 * w / 12, w / 12, b, a, znak) end
end

-- ---------- wygląd domyślny ----------
local D = {}
Sr.DOM = D
-- skrzynia: dębowy kufer w żelaznych obręczach z tarczą zamiast zamka; e = uchylenie wieka 0..4, uk = ukryta (omszały, z zardzewiałą kłódką), zl = po bossie (królewski, z koroną)
function D.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.7 or 1.2)
	local a, b, d = zl and GR or uk and PAL.srziec or DR, zl and ZL or uk and ZC or ZE, zl and GC or uk and PAL.srzie or DJ
	o:m(0, 0, 0, 15, 10, 7, a) for i = 0, 2 do o:m(0, -5, .8 + i * 2.1, 14.4, .4, .5, zl and GC or DC) end
	for q = -1, 1 do o:m(q * 6.2, 0, 0, 2, 10.8, 7.2, b) for i = 0, 1 do o:m(q * 6.2, -5.5, 1.6 + i * 3.2, .9, .5, .9, zl and PAP or ZJ) end end
	o:m(0, 0, 0, 15.8, 10.8, 1.2, b) for q = -1, 1, 2 do for p = -1, 1, 2 do o:m(q * 6.6, p * 4.2, -.2, 2.6, 2.6, 1.6, b) end end
	if e > 0 then o:m(0, 0, 6.4, 12.6, 8, .9, ZL) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 7, 2, 2, 1, i % 2 == 0 and PAL.blyskj or ZLC) end end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	w:m(0, -5, 0, 15.2, 10.2, 1.8, a) w:m(0, -5, 1.8, 14.4, 8.4, 1.4, a) w:m(0, -5, 3.2, 13.6, 5.6, 1, d) for q = -1, 1 do w:m(q * 6.2, -5, 0, 2.1, 10.9, 2.2, b) w:m(q * 6.2, -5, 1.8, 2.1, 9, 1.8, b) w:m(q * 6.2, -5, 3.4, 2.1, 6, 1.2, b) end
	Sr.herb(w, 0, -10.6, -3.6, .62, zl and HE or uk and ZC or HE, ZL, zl and "korona" or "lapa")
	if zl then w:m(0, -5, 4.2, 4.4, 4.4, 1.6, ZL) for i = 0, 3 do local q = i * pi / 2 + .78 w:m(cos(q) * 2, sin(q) * 2 - 5, 5.8, 1.2, 1.2, 1.4, ZL) end w:m(0, -5, 5.4, 2.6, 2.6, 1.2, HE) elseif uk then w:m(3, -4, 4.2, 5, 4, .7, PAL.srzie) w:m(-4, -6, 3.4, 3, 3, .7, PAL.srtra) end
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę: z bruku wyrasta żelazna brona z grotami; e = wysokość 0..6
function D.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.6, 10, .7, KC) o:m(0, 0, .7, 3, 10, .4, ZC)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4.2
	for i = -1, 1 do
		o:m(0, i * 3.3, .7, 1.7, 1.7, h, ZE) o:m(-.5, i * 3.3 - .3, .7, .8, .8, h, ZJ)
		o:m(0, i * 3.3, .7 + h, 2.5, 2.5, 1, ZC) o:m(0, i * 3.3, 1.7 + h, 1.5, 1.5, 1.6, ZJ) o:m(0, i * 3.3, 3.3 + h, .8, .8, 1.2, PAP)
	end
	for z = 5, h - 1, 7 do o:m(0, 0, z, 1.1, 10, 1.4, ZC) for i = -1, 1 do o:m(.7, i * 3.3, z - .2, .7, 1.3, 1.8, ZJ) end end
	return R.duszek(o, { prog = .5 })
end
-- pęknięty kamienny mur z bluszczem zasłania ukryte przejście; u = ile razy oberwał
function D.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 2 do for i = 0, 3 - w % 2 do
		if not (u == 1 and w == 2) and not (u > 1 and w > 0 and i ~= 2) then
			local y = -15 + i * 10 + (w % 2) * 5
			o:m((w + i) % 2 * .8 - .4, y, w * 7.4, 13, 9.6, 7, (w + i) % 3 == 0 and KJ or (w * 3 + i) % 4 == 1 and KC or KA)
			if (w * 2 + i) % 3 == 0 then o:m(6.6, y + 2, w * 7.4 + 1, .8, 3, 6.4, PAL.srzie) o:m(7, y + .4, w * 7.4 + 3, .8, 2.4, 2.4, PAL.srtra) end
			if w == 2 or u > 0 and w == 1 then o:m(0, y, w * 7.4 + 7, 8, 6, .8, (i % 2 == 0) and PAL.srzie or PAL.srziec) end
		end
	end end
	for _, q in { { -13, 6 }, { -3, 12 }, { 5, 4 }, { 12, 10 } } do o:m(6.8, q[1], q[2], .5, 1, 6, INK) o:m(6.8, q[1] + 1, q[2] - 2, .5, 1, 3, INK) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- rupiecie, które pękają pod kotkiem: 1 beczułka, 2 snopek, 3 skrzynka rzepy, 4 garniec, 5 kosz jabłek
D.RUP = { 1, 2, 3, 4, 5 }
D.RUPKOL = { { DR, DJ, ZE }, { SL, SC, SJ }, { DJ, PAP, PAL.fioletj }, { PAL.srblo, PAL.srtync, PAL.srbloc }, { DJ, PAL.czer, PAL.srtra } }
function D.rupiec(typ, f)
	local o = R.model(f * 13 - 20, 1.05)
	if typ == 1 then
		if f == 2 then -- leży na boku
			o:m(0, 0, 0, 3, 14, 1, DC) Sr.walec(o, 0, 0, 6, 11, 15, DR) for q = -1, 1, 2 do Sr.walec(o, q * 4.6, 0, 6, 11.8, 1.6, ZE) Sr.walec(o, q * 7.4, 0, 6, 8, .6, DJ) end Sr.walec(o, 0, 0, 6, 12, 3, DR)
		else
			kr(o, 0, 0, 0, 10, 3, DR) kr(o, 0, 0, 3, 11.8, 7, DR) kr(o, 0, 0, 10, 10, 3, DR) kr(o, 0, 0, 1.6, 11.4, 1.5, ZE) kr(o, 0, 0, 10, 11.4, 1.5, ZE) for i = -1, 1 do o:m(i * 3, -5.8, 3, .5, .4, 7, DC) end
			kr(o, 0, 0, 13, 8, .3, f == 1 and DJ or PAL.srgraj) if f == 3 then o:m(2, 1, 13, 1, 1, 6, DJ) o:m(2, 1, 12.6, 2.4, 2.4, 1, DJ) end
		end
	elseif typ == 2 then
		for i = 0, 6 do local a = i * .9 + f o:m(cos(a) * 3, sin(a) * 3, 0, 4, 4, 12 + (i * f) % 3 * 1.4, i % 3 == 0 and SJ or i % 3 == 1 and SL or SC) end kr(o, 0, 0, 5, 11, 1.8, f == 2 and HE or DJ)
		for i = 0, 5 do local a = i * 1.05 o:m(cos(a) * 4.6, sin(a) * 4.6, 12 + i % 2, 2, 2, 3, SJ) end
	elseif typ == 3 then
		o:m(0, 0, 0, 13, 9, 1.4, DC) for q = -1, 1, 2 do o:m(0, q * 4.4, 1, 13.4, 1, 3, DJ) o:m(0, q * 4.4, 4.8, 13.4, 1, 2.6, DR) o:m(q * 6.4, 0, 1, 1, 9.4, 6.4, DJ) end
		for i = 0, 4 do local x, y = -4.4 + i * 2.2, (i % 2) * 3 - 1.4 local k = ({ PAL.fioletj, SJ, PAL.srherj })[(i + f) % 3 + 1] o:m(x, y, 5, 3.4, 3.4, 3.4, k) o:m(x, y, 8.4, 1.4, 1.4, 1.6, PAL.srzie) o:m(x + .8, y, 9.4, 1, 1, 2, PAL.srtra) end
	elseif typ == 4 then
		local a = ({ PAL.srblo, KA, GJ })[f]
		kr(o, 0, 0, 0, 7, 1.4, a) kr(o, 0, 0, 1.4, 11, 7, a) kr(o, 0, 0, 3.6, 11.5, 1.6, PAL.srtyn) kr(o, 0, 0, 8.4, 8, 1.6, a) kr(o, 0, 0, 10, 9.6, 1.4, PAL.srtyn) kr(o, 0, 0, 11.4, 6, .2, INK) o:m(6.4, 0, 4, 1.4, 1.6, 4.4, a) o:m(5.6, 0, 8, 2.4, 1.6, 1.2, a)
	else
		kr(o, 0, 0, 0, 10, 3, DJ) kr(o, 0, 0, 3, 12, 3.4, SC) kr(o, 0, 0, 6, 13, 1.4, DJ) for i = 0, 6 do o:m(cos(i * 2.4) * i * .75, sin(i * 2.4) * i * .75, 6.8, 2.8, 2.8, 2 + i % 2, ({ PAL.czer, PAL.srtra, PAL.srherj })[(i + f) % 3 + 1]) end o:m(0, 0, 9, .6, .6, 1.4, DC)
		o:m(-6, 0, 6, 1.1, 1.4, 6, DC) o:m(6, 0, 6, 1.1, 1.4, 6, DC) o:m(0, 0, 11.6, 13, 1.4, 1.1, DC)
	end
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia: kufer z rycerskim hełmem na froncie; stan 0 = zamknięta, 1 = trwa walka (ślepia w przyłbicy), 2..5 = otwiera się; f = klatka 0..3
function D.strongbox(stan, f)
	local o = R.model(0, 1.9)
	o:m(0, 0, 0, 20, 14, 1.6, KC) o:m(0, 0, 0, 21, 12, 1, KA) o:m(0, 0, 1.6, 17, 11, 8, ZE) for q = -1, 1, 2 do o:m(q * 7.6, 0, 1.6, 2.4, 12, 8.4, ZLC) for i = 0, 2 do o:m(q * 7.6, -6, 2.6 + i * 2.6, 1, .6, 1, PAP) end end
	-- hełm z pióropuszem
	o:m(0, -6, 2, 8.4, 2, 7, ZJ) o:m(0, -7, 2, 6, 1.4, 6.4, ZJ) o:m(0, -7.5, 5, 7, 1, 2, INK) o:m(0, -8, 1.6, 1.3, 1, 4.6, PAP) o:m(0, -7.8, 7, 7.4, .8, 1.2, PAP)
	for q = -1, 1, 2 do o:m(q * 1.9, -7.9, 5.4, 1.7, .5, 1.2, stan == 1 and (f % 2 == 0 and PAL.blyskj or PAL.czerj) or stan == 0 and ZLC or INK) for i = 0, 1 do o:m(q * (1.8 + i * 1.2), -7.8, 2.6, .5, .4, 1.8, INK) end end
	local w = o:at(0, .55, .96, 0, 1, max(0, stan - 1) * -24)
	w:m(0, -5.6, 0, 17.4, 11.6, 2.8, ZE) w:m(0, -5.6, 2.8, 15, 8.6, 1.6, ZC) for q = -1, 1, 2 do w:m(q * 7.6, -5.6, 0, 2.5, 12.2, 3.2, ZLC) w:m(q * 7.6, -5.6, 2.8, 2.5, 9, 2, ZLC) end
	for i = 0, 3 do w:m(0, -9 + i * 2.6, 4.4, 2.4, 2.8, 3 + ({ 1, 2.4, 2, .6 })[i + 1] + (stan == 1 and (f + i) % 2 * .6 or 0), i % 2 == 0 and HE or HJ) end
	if stan > 1 then o:m(0, 0, 9, 13, 8, .9, ZL) for i = 0, 3 do o:m(-4 + i * 2.7, i % 2 * 3 - 1.5, 9.8, 2, 2, 1, PAL.blyskj) end end
	return R.duszek(o, { prog = .5 })
end
-- koci ołtarzyk z ośćmi: miecz w kamieniu, tyle że zamiast miecza tkwi w nim rybi szkielet; stan 0 = czeka, 1 = płonie (fale), 2 = zgasł
function D.oltarz(stan, f)
	local o = R.model(0, 1.7)
	kr(o, 0, 0, 0, 23, 1.8, KC) kr(o, 0, 0, 1.8, 18, 1.6, KA)
	o:m(0, 1, 3.4, 12, 10, 4, KA) o:m(-.6, 1.4, 7.4, 9.4, 8, 2.6, KJ) o:m(.6, 1.6, 10, 6, 5, 1.4, KA) o:m(-5, -2.6, 3.4, 5, 4, 2.4, KC) o:m(5.6, -1, 3.4, 4, 5, 3, KJ) o:m(-3, -3.2, 7.4, 3.4, 1, 1, PAL.srzie) o:m(3, 4.6, 7.6, 4, 2, 1, PAL.srzie)
	-- rybi miecz: głowa w kamieniu, ości jak jelec, ogon jak głowica
	local e = stan == 1 and (f % 2 == 0 and PAL.czerj or PAL.blyskj) or stan == 0 and PAP or ZJ
	local z = stan == 1 and f % 2 * .4 or 0
	o:m(.4, 1.4, 11 + z, 1.4, 1.2, 14, e) for i = 0, 2 do o:m(.4, 1.4, 13.6 + i * 2.8 + z, 5.2 + i * 1.2, .9, 1, e) end o:m(.4, 1.4, 21.8 + z, 9, 1.4, 1.6, ZLC) o:m(.4, 1.4, 25 + z, 4.4, 1.2, 1.4, e) for q = -1, 1, 2 do o:m(.4 + q * 2.2, 1.4, 26.2 + z, 1.8, 1.2, 2.2, e) end
	-- świece dookoła
	for i = 0, 4 do
		local a = ({ -2.75, -2.05, -1.1, -.4, .5 })[i + 1] local x, y, h = cos(a) * 9, sin(a) * 9, 2.4 + i * 7 % 4
		o:m(x, y, 1.8, 3, 3, .8, ZLC) o:m(x, y, 2.6, 1.8, 1.8, h, PAL.krem) if stan < 2 then o:m(x, y, 2.6 + h, 1.1, 1.1, stan == 1 and 2 + (f + i) % 3 or 1.4 + (f + i) % 2 * .5, stan == 1 and PAL.czerj or PAL.ogienj) o:m(x, y, 2.6 + h, .6, 1.3, .9, PAL.blyskj) else o:m(x, y, 2.6 + h, .5, .5, .6, INK) end
	end
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do wioski, staje na arenie po pokonaniu bossa
function D.powrot()
	local o = R.model(20, 1.3)
	kr(o, 0, 0, 0, 8, 1.8, KA) o:m(2.4, -2, 1.8, 3, 2.4, 1, PAL.srzie) o:m(0, 0, 0, 2.2, 2.2, 27, DR) o:m(-.5, -.6, 1, .8, 1.4, 25, DJ) kr(o, 0, 0, 9, 3.4, 1.2, ZE)
	o:m(1, -1.6, 13, 15, 1.4, 5.4, DJ) o:m(9, -1.6, 14, 2.6, 1.4, 3.4, DJ) o:m(10.6, -1.6, 15, 1.4, 1.4, 1.6, DJ) o:m(1, -2.2, 13, 15, .4, .7, DC) o:m(1, -2.2, 17.7, 15, .4, .7, DC)
	-- chatka na desce
	o:m(-.6, -2.6, 14, 4.4, .5, 2, PAL.srtyn) o:m(-.6, -2.7, 16, 5.6, .5, .8, SL) o:m(-.6, -2.7, 16.6, 3.4, .5, .8, SL) o:m(-.6, -3, 14, 1, .3, 1.3, INK) o:m(4.6, -2.6, 14.4, .7, .5, 2.4, PAL.srzie) o:m(4.6, -2.6, 15, 2.2, .5, 2, PAL.srzie)
	-- lampion i proporzec
	o:m(-3.6, 0, 23.4, 6, .9, .9, DC) o:m(-5.6, 0, 19.2, 2.8, 2.8, 3.4, PAL.swiatlo) o:m(-5.6, 0, 22.6, 3.4, 3.4, .8, ZC) o:m(-5.6, 0, 18.6, 3.2, 3.2, .7, ZC)
	o:m(3.8, 0, 22.6, 6, .7, 3.8, HE) o:m(7.4, 0, 23.4, 1.8, .7, 2.2, HE) o:m(3.4, -.5, 24, 2, .4, 1.4, ZL) o:m(0, 0, 27, 3, 3, 1.6, ZL)
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz na następny poziom: kopia z czerwonym proporcem i tyloma pazurami, który to poziom
function D.naprzod(nr)
	local o = R.model(-24, 1.35)
	kr(o, 0, 0, 0, 8, 1.8, KA) o:m(-2, -2.4, 1.8, 2.4, 2, .9, PAL.srzie) o:m(0, 0, 0, 2.2, 2.2, 26, PAP) for i = 0, 5 do o:m(0, 0, 2 + i * 4, 2.4, 2.4, 2, HE) end
	o:m(-1, -1.6, 13, 16, 1.4, 7.4, HE) o:m(-9.8, -1.6, 14.2, 2.4, 1.4, 5, HE) o:m(-11.6, -1.6, 15.4, 1.8, 1.4, 2.6, HE) o:m(-13, -1.6, 16.2, 1.4, 1.4, 1, HE) o:m(-1, -2.2, 13, 16, .4, .8, ZLC) o:m(-1, -2.2, 19.6, 16, .4, .8, ZLC)
	for i = 1, nr do local x = (i - (nr + 1) / 2) * 4 o:m(x, -2.5, 14.8, 1.4, .5, 3.8, PAP) o:m(x + .5, -2.5, 14.2, 1, .5, 1, PAP) end
	kr(o, 0, 0, 26, 3.6, 1, ZLC) o:m(0, 0, 27, 2.2, 1.2, 2.6, ZJ) o:m(0, 0, 29.6, 1.2, 1, 1.8, PAP)
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: n = napis, rys(e) = obrazek (e = 0 zamknięty, 1 otwarty), dz = dźwięk otwarcia
D.SCHOWKI = {
	{ n = "HAYSTACK", dz = "szmata", rys = function(e)
		local o = R.model(-12, 1.2)
		if e == 0 then
			for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 6, sin(a) * 5.4, 0, 5, 5, 4 + i % 3, i % 2 == 0 and SC or SL) end
			kr(o, 0, 0, 0, 16, 6, SL) kr(o, 0, 0, 6, 13, 4, SJ) kr(o, .6, 0, 10, 9, 3, SL) kr(o, .4, 0, 13, 4.4, 2, SJ)
			local w = o:at(.7, -.7, .2, 0, 1, 8, 24) w:m(0, 0, 0, 1, 1, 17, DJ) for i = -1, 1 do w:m(i * 1.3, 0, 17, .7, .7, 4, ZJ) end w:m(0, 0, 16.4, 3.6, .9, .9, ZE) -- widły i czyjaś łapa wystają
			o:m(-3.4, -8.6, .6, 3.4, 4.4, 2.4, PAL.popiel) o:m(-3.4, -11, .4, 4, 1.6, 2.8, PAL.popielb) for i = -1, 1 do o:m(-3.4 + i * 1.2, -12, .8, .8, .5, 1, PAL.popielp) end
		else
			for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * (8 + i % 3 * 2), sin(a) * (7 + i % 2 * 2), 0, 5, 4, 2 + i % 3, i % 2 == 0 and SC or SL) end
			kr(o, 0, 0, 0, 10, 1.6, SC) o:m(0, 0, 1.6, 6, 4.4, 2.6, DR) o:m(0, 0, 4.2, 5, 3.4, .8, ZL) o:m(1, -.4, 5, 1.6, 1.6, 1, PAL.blyskj)
		end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "RUSTY ARMOR", dz = "rzmetal", rys = function(e)
		local o = R.model(22, 1.2)
		kr(o, 0, 0, 0, 12, 2, KC) for q = -1, 1, 2 do o:m(q * 2.2, -.6, 2, 3, 4.4, 1.6, ZE) o:m(q * 2.2, 0, 3.4, 2.6, 2.8, 5, ZJ) o:m(q * 2.2, -.3, 5.6, 3, 3.2, 1.2, PAL.rdza) end
		o:m(0, 0, 8.4, 7, 4.4, 2.4, ZE) o:m(0, 0, 10.8, 8, 5, 5.4, ZJ) o:m(0, -2.6, 11, 2, .8, 5, PAP) o:m(2.6, -2.7, 11.4, 1.6, .5, 1.6, PAL.rdza)
		for q = -1, 1, 2 do o:m(q * 5.4, 0, 13.4, 3.8, 4, 3, ZE) o:m(q * 5.6, -.2, 9, 2.4, 2.6, 4.6, ZJ) o:m(q * 5.6, -.4, 7.2, 2.8, 3, 2, ZE) end
		if e == 0 then o:m(0, 0, 16.4, 5.4, 5.2, 5.6, ZJ) o:m(0, -2.8, 18.4, 4.8, .6, 1.2, INK) o:m(0, -2.9, 16.4, 1.2, .8, 5, PAP) for i = 0, 2 do o:m(0, -1 + i * 2.2, 22, 1.8, 2.4, 2.4 - i * .4, HE) end
		else o:m(0, 0, 16.2, 4.4, 3.6, .4, INK) o:m(0, 0, 16.4, 3, 2.4, .7, ZL) local h = o:at(-1.1, -.5, 0, 40) h:m(0, 0, 0, 5.4, 5.2, 5, ZJ) h:m(0, -2.8, 2, 4.8, .6, 1.2, INK) h:m(0, 0, 5, 1.8, 4, 1.4, HE) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "APPLE BARREL", dz = "drewno", rys = function(e)
		local o = R.model(14, 1.3)
		for q = -1, 1, 2 do o:m(q * 5, 0, 0, 2.4, 12, 3, DC) o:m(q * 5, -4.6, 2.4, 2.4, 2.6, 2.4, DC) o:m(q * 5, 4.6, 2.4, 2.4, 2.6, 2.4, DC) end
		Sr.walec(o, 0, 0, 9, 13, 16, DR) Sr.walec(o, 0, 0, 9, 14, 8, DR) for q = -1, 1, 2 do Sr.walec(o, q * 5, 0, 9, 14.2, 1.6, ZE) end
		local b = o:at(0, 0, 0, 90) -- dno ze szpuntem patrzy w bok
		for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(8.3, 0, 9 - q[2] * 5.4, .5, q[1] * 10.8, q[2] * 10.8, e == 0 and DJ or INK) end
		local function jab(x, y, z, k) o:m(x, y, z, 3.4 * k, 3.4 * k, 2.8 * k, HE) o:m(x, y - 1.8 * k, z + 1 * k, 1 * k, .3, 1 * k, PAL.srherj) o:m(x, y, z + 2.7 * k, .5, .5, 1.1, DC) o:m(x + .9 * k, y, z + 3 * k, 1.4 * k, 1, .5, PAL.srzie) end -- jabłka
		if e == 0 then jab(-4, 0, 15.4, .9) jab(.4, .6, 15.6, 1.05) jab(4.4, -.4, 15.2, .85) o:m(8.7, 0, 6.4, .4, 5.4, 4.6, HE) o:m(8.7, 0, 5.6, .4, 3.6, 6, HE) o:m(8.9, 1.4, 9, .4, 1.2, 1.2, PAL.srherj) o:m(8.8, 0, 11.2, .4, .8, 2, DC) o:m(8.8, -1.4, 12, .4, 2, 1, PAL.srzie) else for i = 0, 5 do jab(9 + i % 2 * 3.4, -5 + i * 1.9, i == 3 and 2.6 or 0, .95) end for i = 0, 3 do o:m(8.8 + i % 2 * 3.8, -3.4 + i * 2.2, 0, 2.2, 2.2, .9, i % 2 == 0 and ZL or PAL.blyskj) end o:m(12, -8, 0, 1.2, 8, 7, DJ) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "DOVECOTE", dz = "g_lopot", rys = function(e)
		local o = R.model(-20, 1.2)
		kr(o, 0, 0, 0, 7, 1.6, KA) o:m(0, 0, 0, 2.2, 2.2, 12, DR) o:m(0, 0, 11, 10, 10, 1.4, DC) o:m(0, 0, 12.4, 8.4, 8.4, 7.6, PAL.srtyn) for q = -1, 1, 2 do for p = -1, 1, 2 do o:m(q * 4, p * 4, 12.4, 1, 1, 7.6, DR) end end
		for q = -1, 1, 2 do o:m(q * 1.9, -4.4, 14, 2, .5, 2.6, INK) o:m(q * 1.9, -5, 13.4, 2.4, 1.4, .6, DJ) o:m(4.4, q * 1.9, 14, .5, 2, 2.6, INK) end
		for i = 0, 3 do o:m(0, 0, 20 + i * 1.5, 11.6 - i * 2.8, 11.6 - i * 2.8, 1.6, i % 2 == 0 and SL or SC) end o:m(0, 0, 26, 1, 1, 2.4, ZL)
		if e == 0 then o:m(-1.9, -5.4, 14, 1.8, 2.4, 1.6, PAP) o:m(-1.9, -6.4, 15.2, 1.3, 1.3, 1.3, PAP) o:m(-1.9, -7.2, 15.6, .5, .5, .5, ZL) o:m(-2.3, -6.9, 15.9, .4, .4, .4, INK)
		else o:m(1.9, -5.2, 14, 1.6, 1.4, 1.4, ZL) for i = 0, 3 do o:m(-6 + i * 4, -8 - i % 2 * 3, .2 + i % 2 * 9, 1, 2.4, .4, PAP) end end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "KNIGHT'S SADDLEBAG", dz = "rzskora", rys = function(e)
		local o = R.model(18, 1.25)
		o:m(0, 0, 0, 15, 9, 1, HC) o:m(0, 0, 1, 14, 8, 7, HE) for q = -1, 1, 2 do o:m(q * 4.4, 0, .8, 1.6, 8.8, 7.4, DR) o:m(q * 4.4, -4.6, 3, 2.2, .7, 2.2, ZL) end o:m(-9.4, 0, 0, 5, 6, 5, DJ) Sr.walec(o, 0, 5.4, 9, 4.4, 16, GJ) for q = -1, 1, 2 do Sr.walec(o, q * 5, 5.4, 9, 4.8, 1.2, ZLC) end
		local w = o:at(0, .4, .8, 0, 1, e * -74) w:m(0, -4.2, 0, 14.6, 9, 1.4, HE) w:m(0, -4.2, 1.4, 12, 6, .5, HJ) if e == 0 then Sr.herb(w, 0, -8.8, -4.4, .6, PAP, GR, "ryba") else o:m(0, 0, 8, 11, 6, .5, INK) o:m(-2, 0, 8.2, 3, 3, 1.2, ZL) o:m(2.4, .6, 8.2, 2, 2, 1.6, PAL.blyskj) end
		return R.duszek(o, { prog = .5 })
	end },
}
-- dziura do podziemi: studnia bez daszku, w środku drabinka; f = klatka 0..3
function D.dziura(f)
	local o = R.model(0, 1)
	for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 17, sin(a) * 17, 0, 9, 9, 3 + i * 7 % 5 * .5, ({ KA, KJ, KC })[i % 3 + 1]) end
	for _, q in { { 30, 14 }, { 14, 30 }, { 24, 24 } } do o:m(0, 0, .2, q[1], q[2], .1, INK) end for _, q in { { 18, 8 }, { 8, 18 }, { 13, 13 } } do o:m(0, 0, .35, q[1] - f % 2, q[2] - f % 2, .1, GC) end
	for q = -1, 1, 2 do o:m(q * 4, 12, 0, 1.4, 1.4, 16, DR) end for i = 0, 2 do o:m(0, 12, 3 + i * 4, 8, 1.2, 1.2, DJ) end o:m(-13, -11, 3.4, 5, 4, 1, PAL.srzie)
	return R.duszek(o, { prog = .5 })
end
-- wyjście z podziemi: drabina w słupie światła
function D.wyjscie(f)
	local o = R.model(0, 1)
	for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 13, sin(a) * 13, 0, 3, 3, .6, i % 2 == 0 and KJ or KA) end kr(o, 0, 0, 0, 20 + f % 2, .2, SJ)
	for q = -1, 1, 2 do o:m(q * 4.4, 2, 0, 1.6, 1.6, 62, DR) end for i = 0, 9 do o:m(0, 2, 4 + i * 6, 8.8, 1.4, 1.4, DJ) end
	return R.duszek(o, { prog = .5 })
end
-- znajdźka, gdy kraina nie ma własnej: lakowa pieczęć na zwoju
D.ZNAJ = { n = "ROYAL SEAL", rys = function(f)
	local o = R.model(24, 1.3)
	Sr.walec(o, 0, 1.4, 2.6, 4.6, 15, PAL.srtyn) for q = -1, 1, 2 do Sr.walec(o, q * 8, 1.4, 2.6, 3, 1.6, ZLC) Sr.walec(o, q * 6.4, 1.4, 2.6, 5, .7, PAL.srtync) end
	for _, q in { { 8, 4 }, { 4, 8 }, { 6.6, 6.6 } } do o:m(0, -1.6, 4.6 - q[2] / 2, q[1], 1.6, q[2], f % 2 == 0 and HE or HJ) end o:m(0, -2.6, 2.8, 2.8, .5, 2.2, ZL) for i = -1, 1 do o:m(i * 1.8, -2.6, 5.6, 1.2, .5, 1.3, ZL) end for q = -1, 1, 2 do o:m(q * 1.6, -1.6, -.4, 1.8, .8, 2.4, HC) end
	return R.duszek(o, { prog = .5 })
end }

-- ---------- teren za ścianami: pola w pasach, miedze i zagajniki ----------
local function szach(fx, fy) return (floor(fx) + floor(fy)) % 2 end
local function kropki(px, py, n) return (px * 7 + py * 13) % n == 0 end
local function los(a, b, z) local n = sin(a * 127.1 + b * 311.7 + z * 74.7) * 43758.5453 return n - floor(n) end
local function trawa(fx, fy, w, px, py) return szach(fx, fy) == 0 and 1 or w == 3 and kropki(px, py, 37) and 3 or 2 end
local function dzialka(a, b) local la = floor(a / 11) local lb = floor((b + la % 2 * 4) / 8) return la * 128 + lb, a - la * 11, b + la % 2 * 4 - lb * 8 end
Sr.TEREN = {
	mrok = PAL.mrokc, zasieg = 33, lip = 5, prog = 1.5, rzile = 12,
	grunt = {
		{ b = { PAL.srtra, PAL.srtrac, PAL.srtraj }, g = trawa },
		{ b = { SL, SC, SJ }, g = function(fx, fy) return fx % .5 < .16 and 2 or fx % 1 < .5 and 3 or 1 end },
		{ b = { PAL.srblo, PAL.srbloc, PAL.srtync }, g = function(fx, fy) return fy % .5 < .2 and 2 or 1 end },
		{ b = { PAL.srtraj, PAL.srtra, PAP }, g = trawa },
		{ b = { PAL.srzie, PAL.srziec, PAL.srtra }, g = function(fx, fy, w, px, py) return kropki(px, py, 5) and 2 or kropki(px + 3, py, 11) and 3 or 1 end },
	},
	s = { { PAL.srbloc, 11 }, { DC, 3 }, { KC, 8 }, { ZC, 2 } },
	h = function(a, b, d)
		local n, x, y = dzialka(a, b)
		if (x == 0 or y == 0) and d > 1 then return .9, 5 end -- żywopłot
		return floor(los(n, 1, 4) * 3) * .5, ({ 1, 2, 4, 3, 1, 4 })[floor(los(n, 2, 4) * 6) + 1]
	end,
	r = function(a, b, d, z, g, cap, ile)
		if g ~= 1 and g ~= 4 or cap < 8 or los(a, b, 21) > .2 then return nil end
		return floor(los(a, b, 22) * ile) + 1, floor((los(a, b, 23) - .5) * 26), floor((los(a, b, 24) - .5) * 14)
	end,
	rz = function() local r, l = Sr.RZECZY, {} for i, k in { 1, 2, 1, 1, 2, 5, 1, 2, 3, 1, 6, 4 } do l[i] = r[k] end return l end, -- głównie drzewa, z rzadka chata, wieża albo wiatrak
}

-- ---------- widok w podróży ----------
local function mo(rot, f) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = .4 }) end end
local function kb(o, x, y, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z, q[1] * r, q[2] * r, h, k) end end
local function dab(o, x, y, h, k) o:box(x, y, 0, 1.1 * k, 1.1 * k, h, DR) o:box(x + .7 * k, y, 0, .8, .8, .6, DR) kb(o, x, y, h - .6, 4.4 * k, 1.4, PAL.srziec) kb(o, x + .3, y, h + .8, 5.2 * k, 1.5, PAL.srzie) kb(o, x - .2, y, h + 2.3, 4 * k, 1.3, PAL.srtrac) kb(o, x + .2, y - .2, h + 3.6, 2.2 * k, .9, PAL.srtra) end
local function topola(o, x, y, h) o:box(x, y, 0, .7, .7, 1.4, DR) for i = 0, 4 do kb(o, x, y, 1.2 + i * h / 5, ({ 1.5, 2.2, 2.3, 1.8, 1 })[i + 1], h / 5 + .1, i % 2 == 0 and PAL.srziec or PAL.srzie) end end
local function krzak(o, x, y, k) kb(o, x, y, 0, 2.6 * k, .9 * k, PAL.srziec) kb(o, x + .2 * k, y, .9 * k, 1.8 * k, .7 * k, PAL.srzie) end
local function blanki(o, x, y, z, w, k) for i = -1, 1 do for p = -1, 1, 2 do o:box(x + i * w * .4, y + p * w * .4, z, w * .22, w * .22, .7, k) o:box(x + p * w * .4, y + i * w * .4, z, w * .22, w * .22, .7, k) end end end
Sr.blanki = blanki
Sr.OTOCZ = { drz = 5, nis = 3,
	rz = {
		mo(0, function(o) dab(o, 0, 0, 3.4, 1.1) krzak(o, 2.4, -.6, .7) end),
		mo(0, function(o) topola(o, -1.2, 0, 8.4) topola(o, 1.2, .4, 6.8) o:box(0, -1, 0, 1.4, 1.1, .8, KA) end),
		-- kamienna strażnica z proporcem
		mo(28, function(o)
			o:box(0, 0, 0, 4, 4, .8, KC) o:box(0, 0, .8, 3.3, 3.3, 6, KA) for i = 0, 8 do o:box((i * 5 % 7 - 3) * .4, -1.68, 1.2 + i * .6, .7, .1, .34, i % 2 == 0 and KJ or KC) o:box(1.68, (i * 3 % 7 - 3) * .4, 1.1 + i * .6, .1, .7, .34, i % 2 == 0 and KC or KJ) end
			o:box(0, -1.7, .8, 1.1, .14, 1.9, DC) o:box(0, -1.7, 4.2, .5, .14, 1.2, PAL.swiatlo) o:box(0, 0, 6.8, 4, 4, .5, KJ) blanki(o, 0, 0, 7.3, 4, KJ) o:box(.6, .6, 7.3, .2, .2, 4, DR) o:box(1.7, .6, 9.8, 2, .14, 1.3, HE) o:box(2.9, .6, 10.1, .6, .14, .7, HE)
		end),
		-- wiatrak
		mo(24, function(o)
			kb(o, 0, 0, 0, 4.4, 1, KC) kb(o, 0, 0, 1, 3.6, 2.2, PAL.srtyn) kb(o, 0, 0, 3.2, 3, 2.2, PAL.srtyn) o:box(0, -1.76, 1, .9, .16, 1.7, DR) o:box(0, -1.5, 3.8, .7, .16, .8, PAL.swiatlo) for i = 0, 3 do kb(o, 0, 0, 5.4 + i * .5, 3.6 - i * .9, .52, i % 2 == 0 and SL or SC) end
			for i = 0, 3 do local a = o:at(0, -2, 5.6, 0, 1, 0, i * 90 + 24) a:box(0, 0, 0, .2, .2, 4, DC) a:box(.5, 0, .8, .8, .1, 3.1, PAL.srtyn) for z = 0, 3 do a:box(.5, -.08, 1 + z * .85, .9, .1, .14, DJ) end end o:box(0, -2, 5.4, .6, .5, .6, DC)
		end),
		-- chata pod strzechą
		mo(16, function(o)
			o:box(0, 0, 0, 5, 3.4, .5, KC) o:box(0, 0, .5, 4.6, 3, 2, PAL.srtyn) for q = -1, 1 do o:box(q * 2.2, -1.52, .5, .24, .12, 2, DR) end o:box(0, -1.52, 2.3, 4.6, .12, .24, DR) o:box(-1, -1.56, .5, .9, .14, 1.5, DR) o:box(1.1, -1.56, 1.1, .9, .14, .8, PAL.swiatlo) o:box(1.1, -1.62, 1.1, .1, .1, .8, DR)
			for i = 0, 4 do o:box(0, 0, 2.5 + i * .56, 5.8 - i * .3, 4.4 - i * .9, .6, i % 2 == 0 and SL or SC) end o:box(0, 0, 5.2, 4.8, .5, .3, SJ) o:box(1.4, .4, 4, .8, .8, 2, KA) krzak(o, -3.2, -.8, .7)
		end),
		mo(0, function(o) kb(o, 0, 0, 0, 3.8, 1.8, SL) kb(o, 0, 0, 1.8, 2.8, 1, SJ) kb(o, .1, 0, 2.8, 1.5, .7, SL) o:at(1.3, -1.2, 0, 0, 1, 10, 14):box(0, 0, 0, .18, .18, 3.8, DJ) end),
		-- płot z tarczą
		mo(0, function(o) for i = -2, 2 do o:box(i * 1.1, 0, 0, .3, .3, 1.7 + i % 2 * .2, DR) end for _, z in { .5, 1.15 } do o:box(0, 0, z, 5, .18, .26, DJ) end local h = o:at(.5, -.3, .2) h:box(0, 0, .7, 1.3, .16, 1.1, ZL) h:box(0, 0, .2, .8, .16, .5, ZL) h:box(0, -.08, .8, 1, .16, .9, GR) h:box(0, -.08, .35, .5, .16, .5, GR) h:box(0, -.18, .4, .2, .1, 1.3, PAP) krzak(o, -2.6, -.4, .6) end),
		mo(0, function(o) krzak(o, 0, 0, 1) krzak(o, 1.5, -.3, .7) for i = 0, 3 do o:box(-1 + i * .7, -1.3 + i % 2 * .2, .7 + i % 2 * .4, .3, .3, .3, i % 2 == 0 and HJ or PAP) end end),
		mo(0, function(o) o:box(0, 0, 0, 1.9, 1.5, .9, KA) o:box(.2, .1, .9, 1.2, 1, .5, KJ) o:box(-1.2, -.4, 0, .8, .7, .5, KC) o:box(.3, 0, 1.4, .8, .7, .14, PAL.srzie) end),
		-- słup milowy z łapką
		mo(0, function(o) o:box(0, 0, 0, 1.6, 1.2, .4, KC) o:box(0, 0, .4, 1.1, .8, 1.7, KJ) o:box(0, 0, 2.1, .8, .6, .3, KJ) o:box(0, -.44, 1, .42, .08, .3, INK) for i = -1, 1 do o:box(i * .24, -.44, 1.4, .16, .08, .2, INK) end krzak(o, 1.2, .2, .4) end),
	},
	-- przed bazą: drewniana brama z ostrokołu, nad nią tarcza i dwa proporce
	brama = function()
		local o = R.model(45, 1)
		o:box(0, 1.6, 0, 6.2, .3, 4.6, INK) o:box(0, 1.4, 0, 2.4, .2, 1.2, ZL) o:box(0, 1.35, 0, 1.2, .2, 2, PAL.blyskj)
		for q = -1, 1, 2 do
			for i = 0, 3 do o:box(q * (5.4 + i * 1.05), .4, 0, 1, 1, 4 + i % 2 * .4, i % 2 == 0 and DR or DJ) o:box(q * (5.4 + i * 1.05), .4, 4 + i % 2 * .4, .5, .5, .6, DJ) end o:box(q * 7, -.2, 2.4, 4.4, .24, .4, DC)
			o:box(q * 3.9, 0, 0, 1.9, 1.9, 1, KC) o:box(q * 3.9, 0, 1, 1.6, 1.6, 5.4, KA) for z = 0, 3 do o:box(q * 3.9 + (z % 2 - .5) * .5, -.84, 1.4 + z * 1.2, .7, .1, .4, KJ) end o:box(q * 3.9, 0, 6.4, 2.1, 2.1, .5, KJ) o:box(q * 3.9, -1.2, 4.2, .7, .7, .9, PAL.swiatlo) o:box(q * 3.9, -1.2, 5.1, .9, .9, .2, ZC)
			o:box(q * 3.9, 0, 6.9, .2, .2, 3.2, DR) o:box(q * 3.9 + .95, 0, 8.8, 1.7, .14, 1.1, q < 0 and HE or GR) o:box(q * 3.9 + 2, 0, 9.1, .5, .14, .5, q < 0 and HE or GR)
		end
		o:box(0, 0, 5.4, 6.2, 1.1, .9, DR) o:box(0, -.6, 5.3, 6.2, .16, .2, DC) for i = -2, 2 do o:box(i * 1.2, -.58, 5.6, .24, .14, .5, DJ) end Sr.herb(o, 0, -8.4, 42, 2.4, HE, ZL, "lapa")
		return R.duszek(o, { prog = .4 })
	end,
	niebo = { PAL.srnie1, PAL.srnie2, PAL.srnie3, PAL.srnie4 }, sl = PAL.blyskj, dal = PAL.srgor, sr = PAL.srgorc, tr = PAL.srtra, trc = PAL.srtrac, sc = PAL.srblo, scc = PAL.srbloc, py = { PAP, PAL.srsad },
}
local U32 = {}
local function c(h) local q = U32[h] if not q then q = R.u32(R.hx(h)) U32[h] = q end return q end
local function mie(a, b, t) return R.u32(R.mix(R.hx(a), R.hx(b), t)) end
-- zamek na horyzoncie: mury i wieże jako sylwetka, w oknach światło; x = środek, y = dół, k = skala, a = barwa, b = jasny brzeg, o = okna
function Sr.sylwetka(O, x, y, k, a, b, o)
	local function p(X, Y, w, h, kol) O.pkt(floor(x + X * k), floor(y - (Y + h) * k), max(1, floor(w * k)), max(1, floor(h * k)), kol) end
	local function wieza(X, w, h, st)
		p(X - w / 2, 0, w, h, a) p(X - w / 2, 0, 2, h, b) p(X - w / 2 - 2, h, w + 4, 5, a) p(X - w / 2 - 2, h + 4, w + 4, 1, b) for i = 0, 2 do p(X - w / 2 - 2 + i * (w + 4 - 4) / 2, h + 5, 4, 4, a) end
		if st then for i = 0, w do local s = (w - i) * .55 p(X - s, h + 5 + i * 1.7, s * 2, 2, a) end p(X, h + 5 + w * 1.7, 1, 9, a) p(X, h + 10 + w * 1.7, 7, 4, b) end
		for i = 0, floor(h / 26) do p(X - 1 + (i % 2) * 3, 12 + i * 22, 3, 5, o) end
	end
	p(-86, 0, 172, 34, a) for i = 0, 17 do p(-86 + i * 10, 34, 5, 5, a) end p(-86, 33, 172, 1, b)
	wieza(-84, 20, 52, true) wieza(84, 22, 46, false) wieza(-40, 18, 70, true) wieza(44, 20, 78, true) p(-26, 0, 54, 74, a) for i = 0, 5 do p(-26 + i * 10, 74, 5, 5, a) end p(-26, 73, 54, 1, b) wieza(2, 24, 104, true)
	for i = 0, 3 do p(-18 + i * 12, 46, 4, 8, o) end p(-7, 0, 15, 20, b) p(-5, 0, 11, 18, a)
end
-- na poboczu w podróży: drzewa częściej niż chaty, wieże i wiatraki
Sr.RZECZY = Sr.OTOCZ.rz
Sr.OTOCZ.rz, Sr.OTOCZ.drz = {}, 9
for i, k in { 1, 2, 1, 5, 2, 1, 3, 1, 4 } do Sr.OTOCZ.rz[i] = Sr.RZECZY[k] end for k = 6, #Sr.RZECZY do table.insert(Sr.OTOCZ.rz, Sr.RZECZY[k]) end
Sr.OTOCZ.daleko = function(SZ, hh, S)
	local O = require(script.Parent.Obraz)
	local dal, sr, mgl = S.dal, mie(PAL.srgor, PAL.srgorc, .55), mie(PAL.srgor, PAL.srnie4, .4)
	for x = 0, SZ - 1, 2 do
		local v = x / SZ * 2 * pi
		local h = floor((118 + 30 * sin(v * 2 + .6) + 18 * abs(sin(v * 5 + 1)) + 8 * sin(v * 11)) / 2) * 2
		O.pkt(x, hh - h, 2, h, mgl)
	end
	Sr.sylwetka(O, floor(SZ * .3), hh - 74, 1.15, dal, mie(PAL.srgor, PAL.srnie4, .3), c(PAL.swiatlo))
	for x = 0, SZ - 1, 2 do
		local v = x / SZ * 2 * pi
		local h = floor((72 + 16 * sin(v * 3 + 2) + 9 * sin(v * 7)) / 2) * 2
		O.pkt(x, hh - h, 2, h, dal) O.pkt(x, hh - h, 2, 3, mgl) if x % 14 < 2 then O.pkt(x, hh - h - 6, 4, 8, dal) O.pkt(x + 1, hh - h - 9, 2, 4, dal) end
		local h2 = floor((40 + 10 * sin(v * 4) + 6 * sin(v * 9 + 1)) / 2) * 2 O.pkt(x, hh - h2, 2, h2, sr)
	end
end

-- ---------- tło minimapy ----------
Sr.MINI = { k = PAL.srtrac, g = .74, t = .42, r = {
	function(o) o:box(0, 0, 0, .9, .9, 1.8, PAL.pien) kb(o, 0, 0, 1.4, 3.8, 1.4, PAL.srziec) kb(o, 0, 0, 2.8, 4.1, 1.3, PAL.srzie) kb(o, 0, 0, 4.1, 2.8, 1.1, PAL.srtra) end,
	function(o) o:box(0, 0, 0, 3.8, 2.6, 1.6, PAL.srtyn) o:box(-.8, -1.34, 0, .8, .1, 1.1, DR) for i = 0, 2 do o:box(0, 0, 1.6 + i * .7, 4.4 - i * .3, 3.4 - i * 1.1, .72, i % 2 == 0 and SL or SC) end end,
	function(o) o:box(0, 0, 0, 2.6, 2.6, 4.4, KA) o:box(0, -1.34, 2.4, .5, .1, 1, PAL.swiatlo) o:box(0, 0, 4.4, 3.1, 3.1, .5, KJ) blanki(o, 0, 0, 4.9, 3.1, KJ) o:box(0, 0, 4.9, .2, .2, 2.6, DR) o:box(.8, 0, 6.4, 1.4, .1, 1, HE) end,
	function(o) for i = -1, 1 do o:box(i * 1.5, 0, 0, 1, 4, .7, i == 0 and SJ or SL) end end,
	function(o) o:box(0, 0, 0, .9, .9, 1.4, PAL.pien) for i = 0, 3 do kb(o, 0, 0, 1 + i * 1.3, 2 - i * .3, 1.4, i % 2 == 0 and PAL.srziec or PAL.srzie) end end,
	function(o) kb(o, 0, 0, 0, 3, 1.4, SL) kb(o, 0, 0, 1.4, 2, 1, SJ) end,
} }

-- ---------- tło okna mapy: królestwo nocą, na wzgórzu zamek ----------
function Sr.MAPA(w, h, q, N)
	local O = require(script.Parent.Obraz)
	local g = Random.new(23)
	local hz, MA = q.hz, N.ma
	local NOC = R.mix(R.hx(PAL.mrok), R.hx(PAL.srgrac), .4)
	N.przejscie(w, 0, hz + 24, { c(PAL.mapac), N.mie(PAL.mapa, PAL.srgrac, .4), N.mie(PAL.srnie1, PAL.mrok, .25), N.mie(PAL.srnie2, PAL.mrok, .35), N.mie(PAL.srsad, PAL.mrok, .3) })
	for _ = 1, w * hz // 800 do O.pkt(g:NextInteger(0, w), g:NextInteger(0, floor(hz * .75)), g:NextNumber() < .3 and 2 or 1, g:NextNumber() < .3 and 2 or 1, g:NextNumber() < .6 and R.PAP or c(PAL.srnie4)) end
	N.ksiezyc(q.mx, q.my, q.mr, c(PAL.blyskj), c(PAL.srsloc))
	-- góry, za nimi zamek na skale
	local g1, g2 = N.mie(PAL.srgorc, PAL.mrok, .45), N.mie(PAL.srgorc, PAL.mrok, .6)
	for x = 0, w - 1 do local v = floor(16 + abs(sin(x * .013 + 1)) * 26 + abs(sin(x * .037)) * 9) O.pkt(x, hz + 10 - v, 1, v + 24, g1) if v > 38 and x % 3 > 0 then O.pkt(x, hz + 10 - v, 1, 3, N.mie(PAL.srgorc, PAP, .2)) end end
	local zx, zs = floor(w * .28), max(.5, hz / 190)
	for i = 0, 30 do local s = floor(150 * zs * (1 - (i / 34) ^ 1.6)) O.pkt(zx - s, hz + 14 - i, 2 * s, 1, g2) end
	Sr.sylwetka(O, zx, hz - 14, zs * 1.05, N.mie(PAL.srgorc, PAL.mrok, .72), N.mie(PAL.srkam, PAL.mrok, .55), c(PAL.swiatlo))
	-- wzgórza w pasach pól: każde ma grzbiet w świetle księżyca i bruzdy
	local nr, Y = 0, hz + 14
	local POLA = { PAL.srtra, SL, PAL.srzie, PAL.srblo, PAL.srtraj }
	while Y < h + 40 do
		local u = math.clamp((Y - hz) / (h - hz), 0, 1)
		local kr_ = floor((22 + u * 30) * MA)
		local dl = (170 + u * 150) * MA
		local f0 = g:NextInteger(0, 400)
		local cm, cb = N.mie(PAL.srziec, PAL.mrok, .55 - u * .2), N.mie(PAL.srtraj, PAL.mrok, .5 - u * .2)
		for x = 0, w - 1 do
			local e = (x + f0) / dl
			local y = floor(Y + sin(x * .012 + nr * 1.7) * 7 * MA + sin(x * .031 + nr) * 3)
			local i = floor(e) local fa = e - i
			local bar = POLA[floor(los(i, nr, 3) * #POLA) + 1]
			local kA, kB = N.mie(bar, PAL.mrok, .5 - u * .16), N.mie(bar, PAL.mrok, .58 - u * .16)
			O.pkt(x, y, 1, kr_ + 44, kA) for r = 1, 5 do local d = floor(r * kr_ / 4 + (fa - .5) * 10 * (i % 2 == 0 and 1 or -1)) if (x // 2) % 5 ~= r % 5 then O.pkt(x, y + d, 1, 1, kB) end end
			O.pkt(x, y, 1, 2, cb) if fa < 6 / dl then O.pkt(x, y, 1, kr_ + 44, cm) end
		end
		-- żywopłot na miedzy
		for x = 0, w - 1, 9 do local y = floor(Y + sin(x * .012 + nr * 1.7) * 7 * MA + sin(x * .031 + nr) * 3) if los(x, nr, 9) > .35 then O.pkt(x, y - 3, 7, 5, cm) O.pkt(x + 1, y - 5, 4, 3, cm) O.pkt(x + 1, y - 5, 3, 1, cb) end end
		Y += kr_ nr += 1
	end
	-- ubite place pod wyspami i gościniec
	local z2, z3 = N.mie(PAL.srblo, PAL.mrok, .3), N.mie(PAL.srtync, PAL.mrok, .34)
	for _, p in q.plac do for e = 0, 1 do
		local rx, ry = p[3] + 24 - e * 8, p[4] + 18 - e * 7
		for r = max(-ry, hz + 30 - p[2]) // 1, ry do local s = floor(rx * sqrt(max(0, 1 - (r / ry) ^ 2))) if e == 0 then O.pkt(floor(p[1]) - s, floor(p[2] + r), 2 * s + 1, 1, z2) else for x = floor(p[1]) - s, floor(p[1]) + s do if (x + floor(p[2] + r)) % 2 == 0 then O.pkt(x, floor(p[2] + r), 1, 1, z3) end end end end
	end end
	for _, p in q.drogi do N.wstega(p, 17, INK and R.INK, 1.2) end
	for _, p in q.drogi do N.wstega(p, 15, N.mie(PAL.srbloc, PAL.mrok, .3), 1.2) end
	for _, p in q.drogi do N.wstega(p, 12, N.mie(PAL.srblo, PAL.mrok, .16), 1.2) end
	for _, p in q.drogi do for i = 3, #p - 3, 3 do local s = (i // 3) % 3 - 1 O.pkt(floor(p[i][1] + s * 5), floor(p[i][2] + (i % 2) * 4 - 2), 4, 2, z3) end end
	local lini = { q.kmx } for _, p in q.drogi do table.insert(lini, p) end
	-- drzewa, chaty, wiatraki i kopki od najdalszych
	local DUZE = {
		N.mo(.62, function(o) dab(o, 0, 0, 3, 1) end), N.mo(.62, function(o) topola(o, 0, 0, 8) end), N.mo(.62, function(o) dab(o, 0, 0, 2.4, .8) krzak(o, 2, -.6, .7) end),
		N.mo(.62, function(o) o:box(0, 0, 0, 4.6, 3, 2, PAL.srtyn) for p = -1, 1 do o:box(p * 2.2, -1.52, 0, .24, .12, 2, DR) end o:box(-1, -1.56, 0, .9, .14, 1.4, DR) o:box(1.1, -1.56, .6, .9, .14, .8, PAL.swiatlo) for i = 0, 4 do o:box(0, 0, 2 + i * .56, 5.8 - i * .3, 4.4 - i * .9, .6, i % 2 == 0 and SL or SC) end o:box(1.4, .4, 3.6, .8, .8, 1.9, KA) end),
		N.mo(.62, function(o) kb(o, 0, 0, 0, 3.6, 3, PAL.srtyn) kb(o, 0, 0, 3, 3, 2, PAL.srtyn) o:box(0, -1.76, 0, .9, .16, 1.5, DR) o:box(0, -1.5, 3.4, .7, .16, .8, PAL.swiatlo) for i = 0, 3 do kb(o, 0, 0, 5 + i * .5, 3.6 - i * .9, .52, i % 2 == 0 and HE or HC) end for i = 0, 3 do local a = o:at(0, -2, 5.2, 0, 1, 0, i * 90 + 24) a:box(.5, 0, .5, 1, .12, 3.4, PAL.srtyn) a:box(0, 0, 0, .24, .2, 4, DC) end end),
		N.mo(.62, function(o) o:box(0, 0, 0, 3, 3, 5.6, KA) o:box(0, -1.54, 3.2, .5, .1, 1, PAL.swiatlo) o:box(0, 0, 5.6, 3.6, 3.6, .5, KJ) blanki(o, 0, 0, 6.1, 3.6, KJ) o:box(0, 0, 6.1, .2, .2, 3.4, DR) o:box(1, 0, 8.2, 1.7, .12, 1.2, HE) end),
	}
	local DROB = {
		N.mo(.62, function(o) krzak(o, 0, 0, .8) end), N.mo(.62, function(o) kb(o, 0, 0, 0, 2.4, 1.2, SL) kb(o, 0, 0, 1.2, 1.5, .8, SJ) end), N.mo(.62, function(o) o:box(0, 0, 0, 1.5, 1.2, .8, KA) o:box(-.9, -.5, 0, .7, .7, .5, KJ) end),
		N.mo(.62, function(o) for i = -1, 1 do o:box(i * 1.1, 0, 0, .3, .3, 1.3, DR) end o:box(0, 0, .7, 3, .2, .3, DJ) end), N.mo(.62, function(o) for i = 0, 3 do o:box(cos(i * 1.6) * .6, sin(i * 1.6) * .6, 0, .16, .16, .8, PAL.srzie) o:box(cos(i * 1.6) * .6, sin(i * 1.6) * .6, .8, .4, .4, .3, i % 2 == 0 and HJ or PAP) end end),
	}
	local l, CZE = {}, { 1, 1, 1, 2, 2, 3, 3, 4, 4, 4, 5, 6 } -- co jak często
	for y = hz + 26, h + 40, floor(24 * MA) do for x = -10 + (y // floor(24 * MA) % 2) * 26, w + 20, floor(52 * MA) do table.insert(l, { x + g:NextInteger(-16, 16), y + g:NextInteger(-8, 8), g:NextNumber(), CZE[g:NextInteger(1, #CZE)], g:NextInteger(1, #DROB) }) end end
	table.sort(l, function(a, b) return a[2] < b[2] end)
	for _, e in l do
		local X, Y2 = e[1], e[2]
		local u = math.clamp((Y2 - hz) / (h - hz), 0, 1)
		local ok = e[3] < .62
		for _, p in q.plac do if ((X - p[1]) / (p[3] + 22)) ^ 2 + ((Y2 - p[2]) / (p[4] + 18)) ^ 2 < 1 then ok = false break end end
		if ok and q.og and (X - q.og[1]) ^ 2 + ((Y2 - q.og[2]) * 1.5) ^ 2 < 1500 then ok = false end
		if ok then
			local s = e[3] < .4 and Y2 > hz + 34 and N.obr("sr" .. e[4], DUZE[e[4]], NOC, u) or nil
			if s and not N.pusto(lini, X + s.ox - 5, Y2 + s.oy + 6, X + s.ox + s.w + 5, Y2 + s.oy + s.h + 12) then s = nil end
			if not s and N.pusto(lini, X - 20, Y2 - 14, X + 20, Y2 + 14) then s = N.obr("sd" .. e[5], DROB[e[5]], NOC, min(.99, u + .3)) end
			if s then O.plat(s, X + s.ox, Y2 + s.oy) end
		end
	end
	if q.og then N.elipsa(q.og[1], q.og[2], 40 * MA, 20 * MA, z3) N.elipsa(q.og[1], q.og[2], 32 * MA, 16 * MA, c(ZL), 4) N.elipsa(q.og[1], q.og[2], 20 * MA, 10 * MA, c(ZL), 2) end
end

-- ---------- dźwięk bazy ----------
Sr.MUZYKA = { { 1839843882, .18 }, { 1837211641, .17 }, { 9045573146, .18 } } -- spokojne utwory z obozu i starego lasu
Sr.PETLE = { wioska = { 9112764823, .22 } } -- świerszcze
return Sr
