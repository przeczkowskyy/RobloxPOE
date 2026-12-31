--!native
--!optimize 2
-- Wygląd unikatów: modele w łapie, na ziemi i na kotku. Lista rzeczy jest w Unikaty.luau, ikonki w narzedzia/ikony2d.py. Kształty to nasza propozycja.
-- Jednostka = 0,1 klocka, przód patrzy na -y, broń stoi w górę (+z), a uchwyt jest w zerze (tak samo jak w Zbrojownia.luau).
-- Ubrania mają własne klocki na kotku (Kotek.luau): nos = główny rysunek (hełm: w układzie głowy, napierśnik: tułowia, spodnie i buty: każda noga osobno, rękawice: każda łapa),
-- bark = naramiennik napierśnika, pas = góra spodni na tułowiu; q = -1 lewa, 1 prawa strona
local PAL = require(script.Parent.Paleta)
local PAP, INK, YE, RE, BR, ST, STJ, SKJ, LAT, NB = PAL.papier, PAL.tusz, PAL.zloto, PAL.czer, PAL.skora, PAL.stal, PAL.stalj, PAL.piasek, PAL.latarnia, PAL.nieb
local KR, ZLC, CZA, CZP = PAL.krem, PAL.zlotoc, PAL.czarny, PAL.czarnyp
return function(MO, _, B)
	local function kolo(w, r, y, g, c) w:m(0, y, -r, r * 1.1, g, r * 2, c) w:m(0, y, -r * .82, r * 1.64, g, r * 1.64, c) w:m(0, y, -r * .54, r * 2, g, r * 1.08, c) end
	-- wygląd rzeczy: barwy i rysunki na kotku
	local function daj(id, q) for k, v in q do B[id][k] = v end end

	-- ---------- jednoręczne ----------
	-- trzy wygięte srebrne pazury wyrastają z kociej łapy
	function MO.xmiecz1(w)
		w:m(0, 0, -2.6, 1.5, 1.5, 5, CZP) w:m(0, 0, -3.8, 2.4, 2.4, 1.6, STJ) for i = 0, 1 do w:m(0, 0, -1.6 + i * 2, 1.9, 1.9, .8, RE) end
		w:m(0, 0, 2.2, 7.4, 4, 2.6, CZA) for i = -1, 1 do w:m(i * 2.9, 0, 4, 2.7, 4.2, 2, CZA) for q = -1, 1, 2 do w:m(i * 2.9, q * 2.1, 4.3, 1.4, .5, 1.3, PAL.roz) end end
		for i = -1, 1 do
			local o = w:at(i * .29, 0, .56, 0, 1, 0, i * 13 - 9)
			for s = 0, 3 do o:m(0, 0, 0, 2.3 - s * .4, 1.3, 3.7, STJ) o:m(-.9 + s * .14, 0, 0, .8, 1.5, 3.7, PAP) o = o:at(0, 0, .34, 0, 1, 0, 11) end
			o:m(0, 0, 0, .8, 1.1, 1.3, PAP)
		end
	end
	-- ciemny tasak, który patrzy i ma zęby zamiast ostrza
	function MO.xmiecz2(w)
		w:m(0, 0, -2.8, 1.6, 1.6, 6, PAL.czerc) w:m(0, 0, -4.2, 2.6, 2.2, 1.6, ZLC) for i = 0, 1 do w:m(0, 0, -1.8 + i * 2.2, 2, 2, .8, YE) end w:m(0, 0, 3, 3, 2.2, 1.4, LAT)
		w:m(1.8, 0, 4.4, 7.6, 1.1, 12.6, PAL.asfaltc) w:m(-1.6, 0, 4.4, 1.1, 1.4, 13.4, LAT) w:m(.6, 0, 17, 4.6, 1.1, 1.4, PAL.asfaltc) w:m(5.4, 0, 4.4, 1.2, 1.3, 12.6, PAL.czerc)
		for i = 0, 3 do w:m(7, 0, 4.6 + i * 3.3, 2.6, 1.2, 2.2, PAP) end
		for q = -1, 1, 2 do w:m(1.4, q * .75, 9.6, 4.4, .5, 4.4, YE) w:m(2.2, q * 1.05, 10.4, 1.7, .4, 2.8, INK) w:m(1, q * .85, 13.6, 5.2, .6, 1.3, INK) end
	end

	-- ---------- dwuręczne ----------
	-- wielka puszka sardynek na kiju: wieczko zwinięte, z góry sterczy ogon
	function MO.xdlugi1(w)
		w:m(0, 0, -5.6, 1.7, 1.7, 20, BR) w:m(0, 0, -6.8, 2.6, 2.6, 1.6, YE) for i = 0, 3 do w:m(0, 0, -4 + i * 1.9, 2.1, 2.1, 1, PAL.niebj) end
		w:m(0, 0, 13.2, 15, 7.4, 1.5, YE) w:m(0, 0, 14.4, 14, 6.6, 6.6, STJ) w:m(0, 0, 14.4, 12, 7.8, 6.6, STJ) w:m(0, 0, 20.4, 15, 7.4, 1.3, YE) w:m(-.4, 0, 21.4, 11, 5, .4, INK)
		w:m(0, 0, 15.2, 14.5, 5, 4.6, NB) w:m(0, 0, 15.2, 9, 8.2, 4.6, NB) w:m(-.6, 0, 16.5, 4.4, 8.6, 2, PAP) w:m(2.6, 0, 16, 1.3, 8.6, 3, PAP) for q = -1, 1, 2 do w:m(-1.8, q * 4.2, 17.6, .7, .5, .7, INK) end
		w:m(6.2, 0, 21.4, 2.8, 7.2, 2.4, ST) w:m(6.2, 0, 21.9, 1.2, 7.6, 1.2, LAT)
		local r = w:at(-.26, 0, 2.12, 0, 1, 0, -16)
		r:m(0, 0, 0, 4.4, 3.2, 4.6, PAL.szybaj) r:m(-1.9, 0, 0, 1, 3.4, 4.2, PAL.kaluzaj) r:m(0, 0, 4.4, 2.6, 2.2, 1.8, PAL.szybaj) for q = -1, 1, 2 do r:at(0, 0, .56, 0, 1, 0, q * 34):m(0, 0, 0, 2.6, 1.5, 4.4, PAL.szyba) end
	end
	-- olbrzymi lodowy kieł w białym futrze
	function MO.xdlugi2(w)
		w:m(0, 0, -6, 1.6, 1.6, 9, PAL.niebc) for i = 0, 2 do w:m(0, 0, -5 + i * 2.4, 2, 2, 1, STJ) end w:m(0, 0, -7.6, 2.4, 2.4, 2, PAL.zimno) w:m(0, 0, -8.8, 1.2, 1.2, 1.4, PAP)
		w:m(0, 0, 2.4, 9, 4.2, 2.8, PAP) w:m(0, 0, 1.6, 6, 3.4, 1.4, PAP) for q = -1, 1, 2 do w:m(q * 4.6, 0, 2, 2, 3.4, 2.4, PAL.wodaj) w:at(q * .44, 0, .22, 0, 1, 0, q * 160):m(0, 0, 0, 1.4, 1.4, 3, PAL.zimno) end
		local o = w:at(-.06, 0, .5, 0, 1, 0, -10)
		for i, s in { 7.6, 7, 5.9, 4.5, 2.9 } do
			o:m(0, 0, 0, s, 1.6, 4.6, PAL.zimno) o:m(-s * .2, 0, 0, s * .46, 2.1, 4.6, PAL.zimnoj) o:m(-s / 2 + .4, 0, 0, 1, 1.8, 4.6, PAP)
			if i < 4 then o:at(s * .044, 0, .1, 0, 1, 0, 48):m(0, 0, 0, 1.7, 1.4, 4.2 - i * .6, PAL.zimnoj) end -- odpryski z tyłu
			o = o:at(0, 0, .43, 0, 1, 0, 6.5)
		end
		o:m(0, 0, 0, 1.4, 1.4, 1.8, PAP)
	end

	-- ---------- łuki: jak MO.luk, ale z własną cięciwą, ramionami i strzałą ----------
	local function luk(w, n, F)
		n = n or 0
		local tyl, G = 0, F.s
		w:m(0, 0, -2.2, 1.2 + G, 1.4 + G, 4.4, F.u)
		for q = -1, 1, 2 do
			local r = w:at(0, 0, .2 * q, 0, 1, -q * (F.kb + 9 * n))
			r:m(0, 0, q > 0 and 0 or -F.b, 1.7 * G, 1.8 * G, F.b, F.a)
			local t = r:at(0, 0, (F.b - .2) * .1 * q, 0, 1, -q * (F.kc + 12 * n))
			t:m(0, 0, q > 0 and 0 or -F.c, 1.4 * G, 1.5 * G, F.c, F.a)
			F.ram(r, t, q)
			local z = w.cf:PointToObjectSpace((t.cf * CFrame.new(0, 0, (F.c + .2) * .1 * q * t.k)).Position) / w.k
			tyl = z.Y + .62 * n
			local v = z - Vector3.new(0, tyl, 0)
			local c, l = w:at(0, tyl, 0, 0, 1, math.deg(math.atan2(-v.Y, v.Z))), v.Magnitude * 10
			if F.zyg then for i = 0, 3 do c:m((i % 2 * 2 - 1) * .8, 0, i * l / 4, 1, 1, l / 4 + .4, i % 2 == 0 and F.cz or F.zyg) end else c:m(0, 0, 0, .8, .8, l, F.cz) end
		end
		if n > .05 then F.strz(w:at(0, tyl - 1.1, 0)) end
	end
	-- burzowa chmura w łapach, a zamiast cięciwy piorun
	local CH, CHJ = PAL.szybaj, PAL.kaluzaj
	local BURZA = { u = PAL.niebc, a = PAL.szyba, s = 1.35, b = 5, c = 4.4, kb = 16, kc = 22, cz = PAL.blysk, zyg = PAL.blyskj, strz = function(o) MO.strzala(o, PAL.blysk) end, ram = function(r, t, q)
		r:m(0, -.6, q > 0 and 1 or -4.6, 4.2, 4, 3.6, CH) r:m(1.4, -.8, q > 0 and 3 or -5.4, 2.8, 3.4, 2.6, CHJ) r:m(-1.6, -1.2, q > 0 and .6 or -3, 2.4, 3, 2.4, CHJ)
		t:m(0, -.6, q > 0 and 1 or -3.2, 3.2, 3.2, 2.4, CH)
		local e = t:at(0, 0, q * .42, 0, 1, q * 24) e:m(.5, 0, q > 0 and 0 or -2.4, 1.6, 1.8, 2.4, PAL.blysk) e:m(-.4, 0, q > 0 and 2 or -4.2, 1.4, 1.5, 2.2, PAL.blyskj)
	end }
	function MO.xluk1(w, _, n) luk(w, n, BURZA) end
	-- wygięta igła krawiecka, w uchwycie szpulka, cięciwa z czerwonej nitki
	local IGLA = { u = RE, a = STJ, s = .95, b = 6.2, c = 6, kb = 11, kc = 20, cz = RE, strz = function(o) MO.iglas(o) end, ram = function(r, t, q)
		r:m(0, 0, q > 0 and -.2 or -.9, 4.4, 4.4, 1.1, SKJ) -- krążki szpulki
		r:m(0, 0, q > 0 and 1.6 or -3, 2.2, 2.3, 1.4, RE)
		if q > 0 then t:m(0, 0, 4, 2.9, 1.7, 5, STJ) t:m(0, 0, 5, 1.1, 2, 3, INK) t:m(0, 0, 9, 1.8, 1.4, 1, STJ) else t:m(0, 0, -8, 1, 1, 2.4, PAP) end -- u góry ucho, na dole czubek
	end }
	function MO.xluk2(w, _, n)
		luk(w, n, IGLA)
		w:m(0, 0, -1.8, 3.6, 3.6, 3.6, RE) for i = 0, 1 do w:m(0, 0, -1.2 + i * 1.6, 3.9, 3.9, .7, PAL.czerc) end
	end
	-- to, co z niego leci: igła z nitką (MO.igla to przedmiot do zaklinania, dlatego inna nazwa)
	function MO.iglas(w, gr)
		w:m(0, 0, -.6, 1.3, 17, 1.2, STJ) w:m(0, -9.4, -.4, .8, 3.4, .8, gr or PAP) w:m(0, 7, -.8, 2.8, 5, 1.6, STJ) w:m(0, 7, -.95, 1, 3, 1.9, INK)
		w:m(.6, 10, -.4, .9, 4, .9, RE) w:m(-.6, 13, -.4, .9, 3.4, .9, RE) w:m(.5, 15.6, -.4, .9, 2.8, .9, RE)
	end

	-- ---------- różdżki ----------
	-- wielkie oko z powiekami i rzęsami: patrzy do przodu, a źrenicę widać też z góry i z dołu
	function MO.xrozdzka1(w)
		w:m(0, 0, -5, 1.6, 1.6, 12, PAL.fioletc) w:m(0, 0, -6, 2.4, 2.4, 1.6, YE) for i = 0, 1 do w:m(0, 0, .2 + i * 1.9, 2, 2, .9, YE) end w:m(0, 0, 6.4, 4.4, 4.4, 1.6, YE)
		w:m(0, 0, 7.6, 6.4, 6.4, 8, PAP) w:m(0, 0, 8.6, 7.6, 7.6, 6, PAP)
		for q = -1, 1, 2 do
			w:m(0, q * 3.8, 9.4, 4.4, .8, 4.4, PAL.ziel) w:m(0, q * 4.1, 9.7, 1.7, .8, 3.8, INK) w:m(-1.5, q * 4.3, 12.2, 1.2, .5, 1.2, PAP)
			w:m(q * 4, 0, 8, 1.7, 7.2, 7, PAL.fioletc) for i = -1, 1 do w:at(q * .46, i * .24, 1.42, 0, 1, 0, q * 52):m(0, 0, 0, 1.1, 1.2, 2.7, INK) end
		end
		w:m(0, 0, 15.4, 4.4, 4.4, .8, PAL.ziel) w:m(0, 0, 15.8, 1.7, 3.8, .8, INK) w:m(-1.4, -1.2, 16, 1.2, 1.2, .5, PAP)
	end
	-- gwiazda spada ukosem, a za nią ciągnie się jasny ogon owinięty o patyk
	function MO.xrozdzka2(w)
		w:m(0, 0, -5, 1.5, 1.5, 15, PAL.mrok) w:m(0, 0, -6, 2.2, 2.2, 1.5, STJ) for i = 0, 3 do w:m(i % 2 - .5, -.4 + i % 2 * .8, -3 + i * 2.3, 1, 1.4, 1, PAL.blyskj) end
		for i, q in { { -62, 10.4, PAL.niebj, 2.2 }, { -38, 8.4, PAP, 1.4 }, { -86, 8, PAP, 1.4 } } do w:at(.16, i == 1 and 0 or (i - 2.5) * .12, 1.16, 0, 1, 0, q[1]):m(0, 0, 1.6, q[4], 1.3, q[2], q[3]) end
		local s = w:at(.24, 0, 1.1, 0, 1, 0, 30)
		for i = 0, 4 do local r = s:at(0, 0, 0, 0, 1, 0, i * 72) r:m(0, 0, 0, 3.4, 1.8, 3, YE) r:m(0, 0, 2.8, 1.9, 1.7, 1.8, YE) r:m(0, 0, 4.4, .9, 1.4, 1.6, ZLC) end
		s:m(0, 0, -1.3, 2.6, 2.5, 2.6, PAP)
	end

	-- ---------- tarcze ----------
	-- pokrywa od śmietnika z uchwytem, na brzegu wisi ość
	function MO.xtarcza1(w)
		kolo(w, 8, .5, 1.2, LAT) kolo(w, 7, .1, 1.5, ST) kolo(w, 5.2, -.4, 1.6, STJ) kolo(w, 3.6, -.9, 1.6, ST)
		for q = -1, 1, 2 do w:m(q * 2.3, -2.4, -.8, 1.2, 2.2, 1.6, LAT) end w:m(0, -3.6, -.8, 5.8, 1.1, 1.6, LAT)
		w:m(-4, -.9, -4.6, 1.8, .6, .9, LAT) w:m(-5, -.9, -3.6, .9, .6, 1.6, LAT)
		local r = w:at(.3, -.2, .2, 0, 1, 0, 42) r:m(0, 0, 0, .9, .8, 7, PAP) for i = 0, 2 do r:m(0, 0, 1 + i * 1.7, 3.6 - i * .5, .8, .8, PAP) end r:m(0, 0, 6.4, 2.8, 1, 2.6, PAP) r:m(.6, -.5, 7.4, .8, .4, .8, INK) r:m(0, 0, -1.4, 3, .8, 1.6, PAP)
	end
	-- materac z poduszką i kocem
	function MO.xtarcza2(w)
		w:m(0, .2, -9, 13, 2.6, 18.6, PAP) w:m(0, .2, -8, 14.4, 2.2, 16.6, PAP) for i = -2, 2 do w:m(i * 2.9, -.1, -8.8, 1.1, 2.6, 18.2, PAL.wodaj) end
		w:m(0, -1, -9.4, 14.8, 1.6, 9.4, PAL.fioletc) w:m(0, -1.2, -1.2, 15, 1.8, 2, PAL.fioletj) for q = -1, 1, 2 do for i = 0, 1 do w:m(q * 3.4, -1.9, -7.6 + i * 3.4, 1.6, .4, 1.6, PAL.fioletj) end end
		w:m(0, -1.6, 2.8, 10.6, 2.6, 5, KR) w:m(0, -1.6, 3.6, 12, 2.2, 3.4, KR) for q = -1, 1, 2 do w:m(q * 5.6, -1.7, 2.4, 1.3, 1.4, 1.3, RE) w:m(q * 5.6, -1.7, 6.9, 1.3, 1.4, 1.3, RE) end
	end

	-- ---------- kołczany: wiszą na plecach, zero to górny brzeg ----------
	local function lotki(w, x, y, z, a, b) w:m(x, y, 0, .8, .8, z, SKJ) for s = 0, 1 do w:m(x, y, z - 2 + s * 1.5, 2.2, .8, 1.4, s == 0 and b or a) w:m(x, y, z - 2 + s * 1.5, .8, 2.2, 1.4, s == 0 and b or a) end end
	-- puszka po karmie, wieczko odgięte, w środku bez dna
	function MO.xkolczan1(w)
		w:m(0, 0, -11.4, 6.6, 4.8, 11, STJ) w:m(0, 0, -11.4, 5, 6.2, 11, STJ) for i = 0, 2 do w:m(0, 0, -11.8 + i * 5.3, 7, 5.2, 1.1, ST) w:m(0, 0, -11.8 + i * 5.3, 5.4, 6.6, 1.1, ST) end
		w:m(0, 0, -9.8, 6.9, 5, 3.4, RE) w:m(0, 0, -9.8, 5.2, 6.4, 3.4, RE) w:m(0, 3.2, -8.8, 2.4, .5, 1.4, PAP) w:m(1.8, 3.2, -9.1, .8, .5, 2, PAP)
		w:m(0, 0, -.2, 5, 4, .4, INK) w:m(0, 0, 0, 2.4, 2, .4, PAL.fioletc)
		local r = w:at(0, .3, .02, 0, 1, -38) r:m(0, 0, 0, 4.4, .8, 5.6, STJ) r:m(0, 0, .8, 5.8, .8, 3.8, STJ) r:m(0, .5, 1.6, 2.4, .5, 2.4, ST)
		lotki(w, -1.6, .3, 5, PAP, RE) lotki(w, .2, -1, 6.6, PAP, NB) lotki(w, 1.7, .4, 5.4, PAP, RE)
	end
	-- jeżozwierz: pyszczek pod brzegiem, dookoła kolce, a strzały to też kolce
	function MO.xkolczan2(w)
		w:m(0, 0, -11.4, 5, 4.2, 12, PAL.buryp) w:m(0, .2, -10, 6, 4.8, 8.6, PAL.buryp) w:m(0, 2.4, -4.4, 4, 1.6, 3.6, PAL.buryb) w:m(0, 3.4, -4, 1.8, 1.4, 1.6, PAL.buryb) w:m(0, 4.2, -3.2, 1.1, .7, .9, INK) for q = -1, 1, 2 do w:m(q * 1.3, 3.3, -2.2, .8, .4, 1.1, INK) w:m(q * 2.3, 1.6, -.8, 1.4, 1.2, 1.4, PAL.bury) end
		for i = 0, 2 do for q = -1, 1, 2 do local r = w:at(q * .26, .06, -.95 + i * .27, 0, 1, 0, q * (64 - i * 9)) r:m(0, 0, 0, 1.1, 1.1, 3.4, KR) r:m(0, 0, 3.4, .8, .8, 1.8, INK) end end
		for i = 0, 1 do for q = -1, 1 do local r = w:at(q * .17, .24, -.98 + i * .28, 0, 1, -58 + i * 8, q * 16) r:m(0, 0, 0, 1.1, 1.1, 3, KR) r:m(0, 0, 3, .8, .8, 1.7, INK) end end
		for _, q in { { -1.7, 0, 5.4, -10 }, { 0, -.8, 7, 0 }, { 1.7, 0, 6, 10 } } do local r = w:at(q[1] * .1, q[2] * .1, 0, 0, 1, 0, q[4]) r:m(0, 0, 0, 1.2, 1.2, q[3], KR) r:m(0, 0, q[3] * .45, 1.3, 1.3, 1.2, PAL.buryp) r:m(0, 0, q[3], .9, .9, 2, INK) end
	end

	-- ---------- w drugą łapę do różdżek ----------
	-- czarna kula z uszami i jednym kocim okiem
	function MO.xfokus1(w)
		w:m(0, 0, -.8, 3.4, 3.4, 1.4, YE) for q = -1, 1, 2 do w:m(q * 2.6, 0, .2, 1.4, 2, 2, YE) end
		w:m(0, 0, .8, 5.4, 5.4, 7.6, CZP) w:m(0, 0, 1.8, 7.6, 5.4, 5.6, CZP) w:m(0, 0, 1.8, 5.4, 7, 5.6, CZP)
		for q = -1, 1, 2 do w:m(q * 2.3, 0, 8, 2.6, 2, 1.6, CZP) w:m(q * 2.6, 0, 9.4, 1.3, 1.8, 1.5, CZP) w:m(0, q * 3.5, 2.6, 5, .7, 3.8, PAL.blysk) w:m(0, q * 3.6, 3.4, 6, .5, 2.2, PAL.blysk) w:m(0, q * 3.9, 2.4, 1.3, .5, 4.2, INK) w:m(-1.5, q * 4, 5.2, 1, .4, 1, PAP) end
	end
	-- akwarium na złotej nóżce, z wody wyskakuje duch rybki
	function MO.xfokus2(w)
		w = w:at(0, 0, -.04, 0, .82)
		w:m(0, 0, -.8, 5, 5, 1.2, YE) w:m(0, 0, .3, 6, 6, 1.2, PAL.oslona) w:m(0, 0, 1.2, 8.4, 6.4, 3.6, PAL.oslona) w:m(0, 0, 1.2, 6.4, 8.4, 3.6, PAL.oslona)
		w:m(0, 0, 4.6, 8.4, 6.4, 2.2, PAL.zimnoj) w:m(0, 0, 4.6, 6.4, 8.4, 2.2, PAL.zimnoj) w:m(0, 0, 6.7, 7.4, 6, 1, STJ) w:m(0, 0, 6.7, 6, 7.4, 1, STJ) w:m(-2.4, -4.2, 4, 1, .4, 2.4, PAP) for i = 0, 1 do w:m(1.4 + i, -4.2, 2 + i * 1.4, .9, .4, .9, PAP) end
		local r = w:at(0, 0, .98, 0, 1, 0, 22) r:m(0, 0, -1.6, 1.6, 1.4, 2, PAL.oslona) r:m(0, 0, 0, 3.4, 2.4, 3, PAL.oslonaj) r:m(.4, 0, 2.8, 2.4, 2, 1.6, PAL.oslonaj) r:m(-2, 0, .6, 1.4, 1, 1.6, PAL.oslona) r:m(0, 0, 1.6, 1.2, 2.9, 1.2, INK)
	end

	-- ---------- hełmy: f(o) rysuje rzecz od zera w górę ----------
	-- korona z grzanek, okruchy lecą na boki
	local GRZ, SKO = PAL.kartonj, PAL.kartonc
	local function korona(o)
		o:m(0, 0, 0, 15, 13, 2.6, GRZ) o:m(0, 0, -.5, 15.4, 13.4, 1.1, SKO) o:m(0, -.1, 1, 12, 13.8, .8, YE)
		for _, y in { -6, 6 } do for i = -1, 1 do o:m(i * 5.2, y, 2.4, 3.6, 1.7, 2.6 + (1 - math.abs(i)) * 1.4, GRZ) o:m(i * 5.2, y, 4.8 + (1 - math.abs(i)) * 1.4, 4.4, 2, 1.6, SKO) end end
		for q = -1, 1, 2 do o:m(q * 6.9, 0, 2.4, 1.7, 3.4, 2.6, GRZ) o:m(q * 6.9, 0, 4.8, 2, 4.2, 1.5, SKO) end
		o:m(0, -7, 3, 1.6, .6, 1.6, RE)
	end
	function MO.xhelm1(o) korona(o:at(0, 0, .06)) for _, q in { { 9, -3 }, { -8.6, -6 }, { 7, -9 }, { -3, -9.6 } } do o:m(q[1], q[2], 0, 1.3, 1.3, 1, SKO) end end
	daj("xhelm1", { a = GRZ, b = SKO, nos = function(h) korona(h:at(0, 0, .93)) h:m(4.4, -6.6, 8.2, 1.1, .5, 1, GRZ) end })
	-- skórzana opaska z zapaloną żarówką i drutami
	local function pomysl(o)
		o:m(0, 0, 0, 15, 13, 2.2, PAL.fioletc) for q = -1, 1, 2 do o:m(q * 7.5, 0, -.8, 1.6, 4.6, 3.8, LAT) o:m(q * 8.1, 0, .2, .8, 2.2, 1.8, YE) end o:m(0, -6.6, .4, 2.4, .8, 1.5, YE)
		o:m(0, 0, 1.8, 6, 6, 1.6, LAT) o:m(0, 0, 3.2, 3.4, 3.4, 2.6, ST) o:m(0, 0, 3.9, 3.8, 3.8, .7, LAT)
		o:m(0, 0, 5.6, 5, 5, 6, PAL.blyskj) o:m(0, 0, 6.6, 6.8, 5.4, 4, PAL.blyskj) o:m(0, 0, 6.6, 5.4, 6.8, 4, PAL.blyskj) o:m(0, 0, 11.4, 3, 3, .9, PAP)
		for q = -1, 1, 2 do o:m(0, q * 3.5, 7.4, 1, .5, 2.4, PAL.blyskc) o:m(q * 1.2, q * 3.5, 8.8, 1, .5, 1.4, PAL.blyskc) o:at(q * .62, 0, 1.02, 0, 1, 0, q * 58):m(0, 0, 0, 1.1, 1.1, 2, PAL.blysk) end o:m(0, 0, 13.6, 1.1, 1.1, 1.9, PAL.blysk)
	end
	function MO.xhelm2(o) pomysl(o:at(0, 0, .08)) end
	daj("xhelm2", { a = PAL.fioletc, b = PAL.blyskj, nos = function(h) pomysl(h:at(0, 0, .96)) end })
	-- akwarium na głowie: metalowy kołnierz, woda pod brodą, z tyłu szkło
	function MO.xhelm3(o)
		o:m(0, 0, 0, 13, 13, 1.8, YE) o:m(0, 0, 1.6, 12, 12, 1.4, PAL.oslona) o:m(0, 0, 2.6, 15, 12, 3, PAL.oslona) o:m(0, 0, 2.6, 12, 15, 3, PAL.oslona) o:m(0, 0, 5.4, 15, 12, 5, PAL.zimnoj) o:m(0, 0, 5.4, 12, 15, 5, PAL.zimnoj) o:m(0, 0, 10.2, 12, 12, 1.4, PAL.zimnoj) o:m(0, 0, 11.4, 9.6, 9.6, 1.4, STJ) o:m(0, 0, 12.7, 7, 7, .3, INK)
		o:m(-4, -7.6, 5, 1.3, .4, 4.4, PAP) o:m(-2, -7.6, 8, 1.1, .4, 1.4, PAP) o:m(2, -7.6, 3.2, 1.1, .4, 1.1, PAP) o:m(4, -7.6, 4.8, 1.3, .4, 1.3, PAP)
	end
	daj("xhelm3", { a = PAL.zimnoj, b = PAL.oslona, nos = function(h, p)
		h:m(0, 0, -.9, 15.6, 13.8, 1.7, YE) h:m(0, 0, .7, 16, 14.2, 1.5, PAL.oslona) -- kołnierz i woda
		h:m(0, 6.8, 2, 16.4, .8, 13.6, PAL.zimnoj) h:m(0, 6.8, 15, 12.6, .8, 1.8, PAL.zimnoj) h:m(0, 3.4, 16.4, 11.6, 6, .9, STJ) -- tylna ściana i brzeg u góry
		for q = -1, 1, 2 do h:m(q * 8.2, 4, 2, .8, 5, 13, PAL.zimnoj) h:m(q * 8.2, -6.8, 2, .8, .8, 11, PAP) end
		h:m(0, -6.9, 12.6, 16.4, .7, .9, PAP) h:m(-6.4, -7, 9.4, 1.1, .5, 2.4, PAP)
		local f = (p and p.t or 0) * .5 for i = 0, 1 do local e = (f + i * .5) % 1 h:m(6 - i, -7.2, 2 + 9 * e, 1.2, .5, 1.2, PAL.oslonaj) end
	end })

	-- ---------- napierśniki ----------
	-- płaszcz po ośmiu właścicielach: dziewięć łat i dziewięć żyć
	local LATY = { RE, KR, PAL.ziel, YE, PAL.fioletj, PAL.zielj, PAL.roz, STJ, PAL.zlotoc }
	function MO.xzbroja1(o)
		o:m(0, 0, 0, 13, 7.4, 2, NB) o:m(0, 0, 1.6, 11.6, 6.8, 3.6, PAL.niebc) o:m(0, 0, 5, 10.6, 6.4, 6.4, PAL.niebc) for q = -1, 1, 2 do o:m(q * 6.6, 0, 3.4, 3.4, 5.6, 7.4, PAL.niebc) o:m(q * 6.6, 0, 2.8, 4, 6.2, 1.6, KR) end
		o:m(0, 0, 11, 9.6, 7.4, 2.2, KR) o:m(0, 0, 13, 5, 4.6, .3, INK) o:m(0, -3.7, 1, .9, .5, 10, INK)
		for i, k in LATY do local c, r = (i - 1) % 3, (i - 1) // 3 o:m((c - 1) * 3.7 + (r % 2 - .5) * .8, -3.8 + (r == 0 and -.2 or 0), 1.4 + r * 3.3, 2.5, .6, 2.4, k) end
	end
	daj("xzbroja1", { a = PAL.niebc, b = KR, nos = function(b)
		b:m(0, .1, -2.4, 9.8, 6.8, 2.8, PAL.niebc) b:m(0, .1, -2.6, 10.2, 7.2, .9, NB) -- poły płaszcza
		for i, k in { RE, YE, PAL.zielj, PAL.fioletj, PAL.roz, RE } do b:m(({ -2.7, 2.7, -2.9, 0, 2.9, .2 })[i], i < 3 and -3.1 or i < 6 and -3.6 or -3.3, i < 3 and 4 or i < 6 and -1.8 or 1.7, 2, .6, 1.8, k) end
		b:m(0, -.1, 6.1, 9.8, 7.2, 1.1, KR)
	end, bark = function(l, q) l:m(q * .1, 0, -1.4, 3.6, 3.7, 2, NB) l:m(q * .8, -1.7, -1, 1.7, .5, 1.6, q > 0 and PAL.zielj or RE) l:m(0, 0, -3.4, 3.4, 3.5, .9, KR) end })
	-- sweter z kaktusa: żebra, kolce i jeden kwiat
	local KZ, KJ, KC = PAL.ziel, PAL.zielj, PAL.zielc
	local function kolec(o, x, y, z, rot, tilt, l) local r = o:at(x * .1, y * .1, z * .1, rot, 1, tilt) r:m(0, 0, 0, .9, .9, l or 2.4, PAP) end
	function MO.xzbroja2(o)
		o:m(0, 0, 0, 10.6, 6.6, 2, KC) o:m(0, 0, 1.6, 10, 6.2, 3, KZ) o:m(0, 0, 4.4, 11, 6.8, 6, KZ) for i = -1, 1 do o:m(i * 3.4, 0, 1.8, 1.2, 7.4, 8.4, KJ) end
		for q = -1, 1, 2 do o:m(q * 7, 0, 4, 4, 5.8, 5.6, KZ) o:m(q * 7, 0, 8.4, 4.4, 6, 2, KJ) o:m(q * 7, 0, 3, 4.4, 6.2, 1.4, KC) for i = 0, 2 do kolec(o, q * 9, -1 + i, 4.6 + i * 2.4, q * 90, 70) end end
		o:m(0, 0, 10, 7, 5.6, 2, KJ) o:m(0, 0, 11.9, 4.4, 3.8, .3, INK) for i = 0, 5 do kolec(o, (i % 3 - 1) * 3.4, -3.6, 3 + i // 3 * 4, 0, 74) end
		o:m(6.4, -1, 10.6, 3.4, 3.4, 1.4, PAL.roz) o:m(6.4, -1, 11.6, 1.6, 1.6, 1.1, YE)
	end
	daj("xzbroja2", { a = KZ, b = KJ, nos = function(b)
		for i = -1, 1, 2 do b:m(i * 2.9, 0, 1.4, 1.1, 6.2, 5, KJ) end b:m(0, -2.9, 1.6, 3.6, .8, 4.4, KJ) for i = 0, 3 do kolec(b, (i % 2 * 2 - 1) * 1.8, -3.2, 2.2 + i // 2 * 2.4, 0, 70, 2.2) end
	end, bark = function(l, q)
		l:m(q * .2, 0, -1.6, 4, 4, 2.4, KJ) for i = 0, 2 do local r = l:at(q * .18, (i - 1) * .1, -.12 - i * .12, 0, 1, (1 - i) * 26, q * (52 + i * 12)) r:m(0, 0, 0, 1, 1, 3, PAP) end
		if q > 0 then l:m(.4, -.4, .8, 3, 3, 1.2, PAL.roz) l:m(.4, -.4, 1.8, 1.4, 1.4, .9, YE) end
	end })
	-- szklana kurtka: ostre odłamki na barkach, rysa i nalepka FRAGILE
	local SZ, SZJ = PAL.wodaj, PAL.zimnoj
	function MO.xzbroja3(o)
		o:m(0, 0, 0, 9.4, 5.8, 4, SZJ) o:m(0, 0, 3.6, 11, 6.4, 6.4, SZJ) o:m(0, 0, 9.8, 5, 5, 1, INK) o:m(-4.6, 0, 1, .9, 6.9, 8, PAP) o:m(3, 0, 4, 1.4, 6.9, 5, SZ)
		for q = -1, 1, 2 do o:m(q * 6.6, 0, 5, 3.6, 5.4, 4.6, SZJ) for i = 0, 2 do o:at(q * .66, (i - 1) * .2, .92, 0, 1, 0, q * (18 + i * 16)):m(0, 0, 0, 1.6, 1.5, 4.4 - i * .8, i % 2 == 0 and PAP or SZ) end end
		for i, q in { { -.6, 8.4 }, { .4, 7.2 }, { -.4, 6 }, { .8, 4.9 } } do o:m(q[1], -3.4, q[2], 1.1, .4, 1.4, INK) end o:m(2.6, -3.5, 1, 3.6, .5, 2.2, RE) o:m(2.6, -3.8, 1.8, 2.6, .3, .7, PAP)
	end
	daj("xzbroja3", { a = SZJ, b = PAP, nos = function(b)
		b:m(-3.4, -2.8, 1.4, 1, .5, 5, PAP) b:m(3, -2.8, 1.6, 1.2, .5, 4.6, SZ) for i = 0, 3 do b:m((i % 2 - .5) * 1.1, -3.1, 5.4 - i * 1.1, 1, .4, 1.3, INK) end b:m(2.6, -3.2, 1.6, 2.4, .5, 1.6, RE)
	end, bark = function(l, q) l:m(q * .1, 0, -1.4, 3.4, 3.5, 2, SZ) for i = 0, 2 do l:at(q * .08, (i - 1) * .13, .04, 0, 1, 0, q * (16 + i * 20)):m(0, 0, 0, 1.4, 1.3, 4 - i * .7, i % 2 == 0 and PAP or SZJ) end end })

	-- ---------- spodnie ----------
	local function skrzydlo(w, q, x, z, s) for i = 0, 2 do w:at(x * .1, .06, z * .1 + i * .06 * s, 0, s, 0, q * (92 - i * 22)):m(0, 0, 0, 1.2, 1.3, 5.2 - i, i == 1 and STJ or PAP) end end
	-- uciekają same: białe lampasy i skrzydełka przy kostkach
	function MO.xspodnie1(o)
		o:m(0, 0, 9, 10.4, 6.4, 3, PAL.kamizelka) o:m(0, 0, 11.4, 11, 7, 1.8, PAP) o:m(-.9, -3.7, 9.4, .8, .5, 3, RE) o:m(.9, -3.7, 10, .8, .5, 2.4, RE)
		for q = -1, 1, 2 do local w = o:at(q * .3, 0, 0, 0, 1, q * 14) w:m(0, 0, 0, 4.4, 6, 9.6, PAL.kamizelka) w:m(q * 1.9, 0, 0, 1.2, 6.4, 9.6, PAP) w:m(0, 0, -.2, 4.9, 6.4, 1.6, RE) skrzydlo(w, q, q * 2.4, 2.4, 1) end
	end
	daj("xspodnie1", { a = PAL.kamizelka, b = PAP, nos = function(l, q) l:m(q * 1.4, .2, -3.4, .8, 3.7, 3.7, PAP) l:m(0, .2, -3.4, 3.4, 3.7, .8, RE) skrzydlo(l, q, q * 1.7, -2.6, .78) end, pas = function(b) b:m(0, -.2, -.9, 8.6, 6, 1.3, PAP) end })
	-- kanapa na nogach: pikowany plusz, poduszka w pasie i przekąska w kieszeni
	local KA, KAC, KAJ = PAL.kosz, PAL.koszc, PAL.obplotno
	function MO.xspodnie2(o)
		o:m(0, 0, 9, 13.4, 7.4, 3, KA) o:m(0, 0, 11.6, 14.6, 8.6, 2.4, KAJ) for i = -1, 1 do o:m(i * 4.4, -4.2, 12.2, 1.2, .5, 1.2, YE) end
		for q = -1, 1, 2 do local w = o:at(q * .42, 0, 0, 0, 1, 0, q * -4) w:m(0, 0, 0, 5.8, 7.2, 9.4, KA) w:m(0, 0, -.2, 6.6, 8, 2.4, KAJ) w:m(0, 0, 5.4, 6.2, 7.6, .8, KAC) w:m(0, -3.8, 6.8, 1.3, .5, 1.3, YE) w:m(0, -3.8, 3.4, 1.3, .5, 1.3, YE) end
		o:m(7.6, -1, 4.6, 2.6, 5, 4.6, RE) o:m(7.6, -1, 5.8, 3, 5.2, 1.4, PAP) for i = 0, 2 do o:m(7.6 + (i % 2) * .8, -2.6 + i * 1.6, 9 + i % 2 * .6, 1.8, 1.8, 1.6, KR) end
	end
	daj("xspodnie2", { a = KA, b = KAJ, nos = function(l, q) l:m(q * .4, .2, -3.4, 4.2, 4.6, 3.6, KA) l:m(q * .4, .2, -3.6, 4.6, 5, 1.1, KAC) l:m(q * .4, -2.2, -1.7, 1.1, .5, 1.1, YE) end, pas = function(b)
		b:m(0, 0, -1.2, 9.6, 7.4, 2.4, KAJ) b:m(5, -.6, -2.4, 1.8, 3, 3, RE) for i = 0, 1 do b:m(5, -1.2 + i * 1.3, .5, 1.4, 1.3, 1.1, KR) end
	end })
	-- spodnie z paszczą zamiast paska
	local GL, GLJ = PAL.fioletc, PAL.fiolet
	function MO.xspodnie3(o)
		o:m(0, 0, 7.4, 11, 7, 5.6, GL) for q = -1, 1, 2 do o:m(q * 3, 0, 0, 4.6, 6, 8, GL) o:m(q * 3, 0, 0, 5, 6.4, 1.4, GLJ) o:m(q * 3, -3, 3, 2.4, .6, 2.4, GLJ) o:m(q * 3.2, -3.4, 12.6, 3, 2.4, 2.4, PAP) o:m(q * 3.2, -4.7, 13, 1.2, .4, 1.4, INK) end
		o:m(0, -3.5, 8, 9.6, .6, 4.4, PAL.czerc) for i = 0, 3 do o:m(-3.6 + i * 2.4, -3.9, 11, 1.5, .6, 1.7, PAP) o:m(-3.6 + i * 2.4, -3.9, 7.7, 1.5, .6, 1.4, PAP) end o:m(1.6, -4.4, 5.6, 2.6, .9, 3.6, PAL.czerj)
	end
	daj("xspodnie3", { a = GL, b = GLJ, nos = function(l) l:m(0, .2, -3.6, 3.4, 3.7, .9, GLJ) l:m(0, -1.6, -2.2, 1.6, .5, 1.5, GLJ) end, pas = function(b)
		b:m(0, 0, -1.6, 8.8, 6.4, 3.2, GL) b:m(0, -3.2, -1.1, 7.4, .6, 2.2, PAL.czerc) for i = 0, 3 do b:m(-2.7 + i * 1.8, -3.6, .3, 1.1, .5, 1.1, PAP) end for i = 0, 2 do b:m(-1.8 + i * 1.8, -3.6, -1.4, 1.1, .5, 1, PAP) end
		for q = -1, 1, 2 do b:m(q * 2.6, -3.1, 1.5, 1.9, .9, 1.6, PAP) b:m(q * 2.6, -3.6, 1.7, .8, .4, .9, INK) end
	end })

	-- ---------- buty ----------
	local function para(o, f) for q = -1, 1, 2 do f(o:at(q * .38, q * .14, 0, q * 8), q) end end
	-- rozgrzane do czerwoności, z pięty bucha ogień
	function MO.xbuty1(o)
		para(o, function(w)
			w:m(0, -.8, 0, 5.4, 8.4, 3, PAL.ogienc) w:m(0, 1, 2.6, 4.8, 4.8, 5, PAL.ogienc) w:m(0, 1, 6.8, 5.6, 5.6, 1.6, PAL.ogien) w:m(0, -.9, -.8, 5.8, 9, 1.2, PAL.ogienj) for i = -1, 1 do w:m(i * 1.7, -5, .4, 1.2, 1, 1.6, INK) end
			for i, h in { 3.4, 5, 3 } do w:at((i - 2) * .16, .34, .74, 0, 1, -16):m(0, 0, 0, 1.6, 1.6, h, i == 2 and PAL.ogienj or PAL.ogien) end w:m(0, -5.1, 1.6, 2.6, .5, 1, PAL.ogien)
		end)
	end
	daj("xbuty1", { a = PAL.ogienc, b = PAL.ogien, nos = function(l, q, p)
		l:m(0, -.3, -4.3, 3.8, 5.2, 1.6, PAL.ogienc) l:m(0, -.3, -4.9, 4.1, 5.6, .8, PAL.ogienj) l:m(0, .2, -3, 3.7, 4, 1, PAL.ogien)
		local t = (p and p.t or 0) * 9 for i = -1, 1 do l:at(i * .12, .2, -.28, 0, 1, -28):m(0, 0, 0, 1.2, 1.2, 2.4 + 1.1 * math.sin(t + i * 2 + q), i == 0 and PAL.ogienj or PAL.ogien) end
	end })
	-- łyżwy: białe buty z niebieskim futerkiem na stalowych płozach
	function MO.xbuty2(o)
		para(o, function(w)
			w:m(0, -.4, 0, 1.2, 10.4, 1.4, STJ) w:m(0, -5.4, .8, 1.2, 1.4, 1.6, STJ) for _, y in { -3, 2.4 } do w:m(0, y, 1.2, 1.6, 1.6, 1.8, ST) end
			w:m(0, -.6, 2.8, 5, 8, 2.8, PAP) w:m(0, 1, 5.4, 4.6, 4.6, 5.4, PAP) w:m(0, 1, 10.2, 6, 6, 2, PAL.zimno) w:m(0, -.6, 2.6, 5.4, 8.4, .9, PAL.niebc) for i = 0, 2 do w:m(0, -1.6, 5.8 + i * 1.6, 3, .5, .7, NB) end
		end)
	end
	daj("xbuty2", { a = PAP, b = PAL.zimno, nos = function(l)
		l:m(0, -.6, -5, .9, 6.8, 1, STJ) l:m(0, -3.8, -4.6, .9, .9, 1, STJ) for _, y in { -2.2, 1.2 } do l:m(0, y, -4.3, 1.4, 1.2, .8, LAT) end
		l:m(0, -.3, -3.7, 3.5, 4.8, 1.7, PAP) l:m(0, .2, -2.5, 4.2, 4.5, 1.3, PAL.zimno)
	end })
	-- skarpety w paski aż po kolana, w lewej dziura
	local PAS = { PAP, PAL.fioletc }
	function MO.xbuty3(o)
		para(o, function(w, q)
			for i = 0, 5 do w:m(0, 1.2, 2 + i * 2, 4.4, 4.4, 2.1, PAS[i % 2 + 1]) end w:m(0, 1.2, 13.6, 5, 5, 1.6, RE)
			w:m(0, 1, 0, 4.6, 4.8, 2.6, RE) w:m(0, -1.8, 0, 4.6, 2.4, 2.6, PAP) w:m(0, -4.2, 0, 4.4, 2.6, 2.4, PAL.fioletc) if q < 0 then w:m(-.6, -5.5, .6, 2.2, .6, 1.5, INK) w:m(-.6, -5.9, .8, 1.4, .8, 1.1, PAL.roz) end
		end)
	end
	daj("xbuty3", { a = PAL.fioletc, b = PAP, nos = function(l, q)
		for i = 0, 2 do l:m(0, .2, -4.2 + i * 1.1, 3.6, 3.9, 1.2, PAS[(i + 1) % 2 + 1]) end l:m(0, .2, -1, 3.9, 4.2, 1.1, RE)
		l:m(0, -.2, -4.8, 3.5, 4.2, 1.3, PAP) l:m(0, -2.1, -4.8, 3.3, 1.5, 1.4, RE) if q < 0 then l:m(-.3, -2.9, -4.5, 1.3, .5, .9, PAL.roz) end
	end })

	-- ---------- rękawice ----------
	-- bokserskie
	function MO.xrece1(o)
		para(o, function(w, q)
			w:m(0, 0, 0, 4.8, 4.6, 3.4, PAP) w:m(0, 0, 1, 5.2, 5, 1, YE) w:m(0, -.2, 3.2, 6.6, 6.4, 6, RE) w:m(0, -.2, 4.2, 7.6, 5.6, 4, RE) w:m(0, -.2, 9, 5, 5, .9, RE) w:m(-q * 3.6, -1.6, 4, 2.4, 3.4, 3.6, PAL.czerc) w:m(1.6, -3.5, 7, 1.7, .4, 1.4, PAP)
		end)
	end
	daj("xrece1", { a = RE, b = PAP, nos = function(l) l:m(0, 0, -3.7, 3.4, 3.5, 1.2, PAP) l:m(0, -.1, -7.2, 4.2, 4.6, 3.7, RE) l:m(0, -.1, -6.7, 4.8, 4, 2.6, RE) l:m(.9, -2.4, -5.2, 1, .4, .9, PAP) end })
	-- włamywacza: czarne, mankiety w paski, do palców przykleiła się moneta
	function MO.xrece2(o)
		para(o, function(w, q)
			for i = 0, 2 do w:m(0, 0, i * 1.4, 5, 4.6, 1.5, i % 2 == 0 and CZP or PAP) end w:m(0, 0, 4.2, 5.4, 4.6, 3.8, CZA)
			for i = -1, 1 do w:m(i * 1.9, 0, 7.8, 1.4, 3.4, 3 - math.abs(i) * .8, CZA) w:m(i * 1.9, 0, 10 - math.abs(i) * .8, 1.6, 3.6, .9, PAL.ogienj) end w:m(-q * 3.4, -.6, 5.2, 1.8, 2.4, 3, CZA)
			if q > 0 then w:m(.4, -2.7, 5, 3.6, .8, 3.6, YE) w:m(.4, -3.1, 5.9, 1.3, .4, 1.8, ZLC) else w:m(-1.2, -2.6, 5.4, 2.6, .7, 2.6, YE) end
		end)
	end
	daj("xrece2", { a = CZA, b = PAP, nos = function(l, q) l:m(0, 0, -6, 2.8, 3, 2.9, CZA) l:m(0, 0, -3.7, 3.2, 3.4, .8, PAP) l:m(0, 0, -4.7, 3.2, 3.4, .7, PAP) if q > 0 then l:m(.6, -1.8, -6, 2, .6, 2, YE) else l:m(-1.6, -.6, -5.8, .6, 1.8, 1.8, YE) end end })
	-- kuchenne: grube, w kratkę, z przypalonym brzegiem
	local MI, MIJ = PAL.zielc, PAL.zielj
	function MO.xrece3(o)
		para(o, function(w, q)
			w:m(0, 0, 0, 6.4, 4.8, 2.2, KR) w:m(0, 0, 1.8, 6, 4.4, 6, MI) w:m(0, 0, 7.4, 5, 4, 2.6, MI) w:m(0, 0, 9.6, 3.4, 3.2, 1.2, INK) w:at(-q * .28, 0, .4, 0, 1, 0, -q * 38):m(0, 0, 0, 2.4, 3.6, 4.4, MI)
			for x = -1, 1 do for z = 0, 1 do w:m(x * 1.9, -2.3, 2.6 + z * 3 + x % 2 * 1.5, 1.5, .5, 1.4, MIJ) end end w:m(1.4, -2.4, 8, 1.6, .5, 1.6, PAL.ogien) w:m(q * 3.2, 0, .4, 1.2, 1, 1.4, KR)
		end)
	end
	daj("xrece3", { a = MI, b = KR, nos = function(l, q) l:m(0, 0, -3.8, 3.8, 3.9, 1.2, KR) l:m(0, 0, -7, 3.8, 3.7, 3.4, MI) l:m(0, 0, -7.6, 2.8, 2.9, .9, INK) l:m(-q * 1.9, -.7, -5.8, 1.6, 2.2, 1.9, MI) for i = 0, 1 do l:m(i * 1.6 - .8, -2, -6.4 + i * 1.3, 1.1, .4, 1.1, MIJ) end end })

	-- ---------- amulety ----------
	local function lancuch(o, z, k, j) for q = -1, 1, 2 do for i = 0, 4 do o:m(q * (1 + i * 1.25), 0, z + i * 1.9, 1.7, 1.5, 1.9, i % 2 == 0 and k or j) end end o:m(0, 0, z + 9.4, 11, 1.5, 1.5, k) end
	-- burzowy dzwonek
	function MO.xamulet1(o)
		lancuch(o, 10, YE, ZLC) o:m(0, 0, 0, 2, 2, 1.8, ZLC) o:m(0, 0, 1.4, 9, 6, 1.6, PAL.niebc) o:m(0, 0, 2.8, 7.4, 5.4, 4, PAL.niebj) o:m(0, 0, 6.6, 5, 4, 2, PAL.niebj) o:m(0, 0, 8.4, 2, 2, 1.8, YE)
		o:m(-.8, -2.9, 5.2, 1.5, .5, 2, PAL.blysk) o:m(0, -2.9, 4.2, 2.6, .5, 1.2, PAL.blysk) o:m(.8, -2.9, 2.6, 1.3, .5, 1.8, PAL.blysk)
		for q = -1, 1, 2 do o:m(q * 5.8, 0, 4 + q, 1, 1, 2.4, PAL.blysk) o:m(q * 6.8, 0, 2.6 + q, 1, 1, 2, PAL.blyskj) end
	end
	daj("xamulet1", { b = PAL.blysk })
	-- serce z włóczki
	function MO.xamulet2(o)
		lancuch(o, 9.4, RE, PAL.czerc) o:m(0, 0, 0, 2, 3, 1.6, RE) o:m(0, 0, 1.2, 4.6, 4, 1.8, RE) o:m(0, 0, 2.6, 7.4, 4.6, 2, RE) o:m(0, 0, 4.2, 9.4, 5, 3, RE) for q = -1, 1, 2 do o:m(q * 2.6, 0, 7, 3.8, 4.4, 2, RE) end
		for i = -1, 1 do o:at(i * .24, -.26, .3 + math.abs(i) * .1, 0, 1, 0, 24):m(0, 0, 0, .8, .5, 4.4, PAL.czerj) o:at(i * .24, -.28, .62, 0, 1, 0, 66):m(0, 0, -1.6, .7, .4, 3, PAL.czerc) end
		o:m(4.4, -1, 0, 5, 1, 1, RE) o:m(7, -2.6, 0, 1, 3.4, 1, RE)
	end
	daj("xamulet2", { b = RE })
	-- kieł w srebrnej oprawie, na końcu kropla
	function MO.xamulet3(o)
		lancuch(o, 10.6, LAT, ST) o:m(0, 0, 8.6, 6, 4, 2.4, ST) o:m(0, -2, 9, 1.9, .7, 1.7, RE) o:m(0, 0, 6.6, 4.6, 3.4, 2.2, KR) o:m(.4, 0, 4.4, 3.8, 3, 2.4, KR) o:m(1, 0, 2.4, 2.7, 2.4, 2.2, PAP) o:m(1.7, 0, .8, 1.5, 1.6, 1.8, RE) o:m(1.7, 0, 0, 2, 2, 1, PAL.czerc)
	end
	daj("xamulet3", { b = PAP })

	-- ---------- pierścienie ----------
	local function obracz(o, k, x, r, s) x, r, s = x or 0, r or .44, s or 3.2 for i = 0, 9 do local a = math.rad(i * 36) o:at(x + math.sin(a) * r, 0, r - math.cos(a) * r, 0, 1, 0, i * 36):m(0, 0, -1, s, 2.6, 2, k) end end
	-- czarny kot: uszy i żółte ślepia
	function MO.xpier1(o)
		obracz(o, CZP) o:m(0, 0, 8.4, 6.4, 4.4, 4.4, CZP) for q = -1, 1, 2 do o:m(q * 2.2, 0, 12.6, 2, 2.4, 1.3, CZP) o:m(q * 2.5, 0, 13.8, 1, 2, 1, CZP) o:m(q * 1.6, -2.3, 10, 1.7, .4, 1.5, PAL.blysk) o:m(q * 1.6, -2.5, 10, .6, .4, 1.5, INK) end o:m(0, -2.4, 9.2, .9, .4, .7, PAL.roz)
	end
	daj("xpier1", { a = CZP, b = PAL.blysk })
	-- dwa takie same pierścienie splecione ze sobą
	function MO.xpier2(o)
		for q = -1, 1, 2 do local w = o:at(q * .27, q * .1, 0, q * 24) obracz(w, q < 0 and ST or PAL.niebj, 0, .4, 2.9) w:m(0, 0, 8.4, 3.4, 3.2, 1.2, q < 0 and ST or PAL.niebj) w:m(0, 0, 9.4, 3.8, 3.6, 2.6, PAL.fiolet) w:m(0, 0, 11.9, 2.2, 2, 1, PAL.fioletj) end
	end
	daj("xpier2", { a = ST, b = PAL.fiolet })
	-- wielki ząb na małej obrączce
	function MO.xpier3(o)
		obracz(o, ZLC, 0, .4) o:m(0, 0, 8, 6, 4.6, 1.6, YE) for q = -1, 1, 2 do o:m(q * 2.3, 0, 9.2, 2.6, 4, 2.2, PAL.pazur) o:m(q * 2.6, 0, 15.4, 2.8, 4.6, 1.5, PAP) end o:m(0, 0, 10.8, 8, 5.2, 5, PAP) o:m(2.8, -2.7, 11.4, 1.3, .4, 3, PAL.pazur) o:m(-1.8, -2.7, 12.6, .7, .4, 2.6, INK)
	end
	daj("xpier3", { a = ZLC, b = PAP })
	-- kamień w trzech barwach naraz
	function MO.xpier4(o)
		obracz(o, STJ) o:m(0, 0, 8.6, 9, 6, 1.4, ST) for i, k in { PAL.ogien, PAL.blysk, PAL.zimno } do o:m((i - 2) * 2.7, 0, 9.8, 2.8, i == 2 and 5.4 or 4.2, i == 2 and 4 or 3, k) end o:m(-.6, -1, 13.6, 1.4, 1.6, .5, PAP)
	end
	daj("xpier4", { a = STJ, b = PAL.blysk })

	-- ---------- na ziemi: lz = jak wysoko nad nią leży środek ----------
	daj("xfokus1", { lz = .1 }) daj("xfokus2", { lz = .1 }) daj("xtarcza1", { lz = .85 }) daj("xtarcza2", { lz = .95 })
end
