--!native
--!optimize 2
-- Główny boss strefy leśnej: KING SCRATCHBARK. Prastary jeleń-drzewo, którego koty od tysiąca lat używają jako drapaka: nogi i szyję ma owinięte sizalem, na grzbiecie legowisko, w porożu ptaszka w koronie.
-- To jego pierwsza postać. Zaczyna jesienią, ciężki i powolny, a od połowy życia jest zima: goły, ośnieżony, śliski i mroźny. Gdy padnie, kora pęka i wstaje druga postać, wiosenny koci drapak (Las5d.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local D = require(script.Parent.Las5d)
local B = { RU = {}, SCENKI = {}, POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, KOR, KORJ, LIS, LISJ, ZLO, BL = PAL.tusz, PAL.papier, PAL.l5kora, PAL.l5koraj, PAL.l5lis, PAL.l5lisj, PAL.l5zlo, PAL.blyskj
local g = Random.new()
B.SK = 2.6
-- pory roku: c = kora, cj = jasna kora, lis = to, co rośnie na porożu i grzbiecie, oko = barwa ślepi
local PORA = {
	{ c = KOR, cj = KORJ, lis = { LIS, ZLO, LISJ, PAL.zloto }, oko = BL },
	{ c = PAL.szczurc, cj = PAL.l5kam, lis = { PAP, PAL.zimnoj, PAP, PAL.zimnoj }, oko = PAL.oslona },
}
local function kr(o, z, r, h, k) for _, q in { { 1, .55 }, { .55, 1 }, { .82, .82 } } do o:m(0, 0, z, q[1] * r, q[2] * r, h, k) end end
-- owinięcie liną: n zwojów od z w górę
local function lina(o, x, y, z, w, d, h, n) for i = 0, n - 1 do local e = i % 2 == 0 and 0 or .4 o:m(x, y, z + i * h / n, w + e, d + e, h / n + .05, i % 2 == 0 and PAL.kartonc or PAL.karton) end end
-- kępa liści, śniegu albo kwiatów
local function kepa(o, x, y, z, w, k) o:m(x, y, z, w, w * .72, w * .62, k) o:m(x, y, z + w * .06, w * .72, w, w * .5, k) o:m(x, y, z + w * .6, w * .55, w * .55, w * .16, k) end

-- głowa z porożem; s = miejsce na szyi, gl = pochylenie, otw = otwarty pysk, spi = zamknięte oczy
local function leb(s, fa, gl, gb, otw, spi, f)
	local P = PORA[fa]
	local h = s:at(0, 0, 0, gb, 1, gl)
	h:m(0, -.4, 0, 6.4, 6.4, 5.6, P.c) h:m(0, .6, 5, 5, 4.4, 1.2, P.cj)
	h:m(0, -4.4, .2, 4.4, 4, 2.9, P.cj) h:m(0, -6.6, .7, 3.6, 1, 2.2, P.c) h:m(0, -7.1, 1.6, 2, .5, 1.2, INK)
	h:at(0, -.3, .06, 0, 1, otw and 26 or 4):m(0, -1.8, -1.2, 3.6, 4.4, 1.4, P.c) if otw then h:m(0, -4.8, -.6, 3, 3, 1.2, PAL.czerc) end
	-- broda z liści, sopli albo pnączy
	for i = -1, 1 do for y = 0, 1 do local l = 2.6 - abs(i) * .7 + y * .8 h:m(i * 1.5, -5 + y * 2.4, -1.4 - l, fa == 2 and .9 or 1.7, fa == 2 and .9 or 1.3, l + .6, P.lis[(i + y) % 4 + 1]) end end
	for q = -1, 1, 2 do
		h:m(q * 2.9, -2.2, 2, 1, 2.6, 2.4, INK) h:m(q * 3.3, -2.3, 2.3, .5, 1.7, spi and .5 or 1.7, spi and P.cj or P.oko) h:m(q * 2, -3.7, 2.9, 2.6, .5, 2.6, INK) h:m(q * 2, -4, 3.2, 1.9, .5, spi and .5 or 2, spi and P.cj or P.oko) if not spi then h:m(q * 1.7, -4.3, 3.2, .7, .3, 2, INK) end
		h:at(q * .23, -.36, .56, 0, 1, 6, q * -22):m(0, 0, 0, 3.8, 1.5, 1.2, P.cj) -- ciężkie brwi z kory
		h:at(q * .3, .1, .36, q * 20, 1, 0, q * 68):m(0, 0, 0, 1.6, 1.8, 4.6, P.c)
		-- poroże: konar, a na nim gałęzie
		local r = h:at(q * .2, .12, .54, 0, 1, -14, q * 36)
		r:m(0, 0, 0, 2.3, 2.3, 6.8, P.cj) local t1 = r:at(0, -.04, .34, 0, 1, 42, q * 8) t1:m(0, 0, 0, 1.5, 1.5, 6, P.c)
		local r2 = r:at(0, 0, .62, 0, 1, -2, q * -30) r2:m(0, 0, 0, 1.9, 1.9, 6, P.cj)
		local t2 = r2:at(0, 0, .16, 0, 1, 0, q * 58) t2:m(0, 0, 0, 1.5, 1.5, 6.2, P.c) local t3 = r2:at(0, 0, .4, 0, 1, 24, q * -36) t3:m(0, 0, 0, 1.3, 1.3, 4.4, P.c)
		if fa == 2 then -- śnieg na gałęziach i sople
			for _, k in { { r, 6.6, 2.8 }, { r2, 5.6, 2.6 }, { t1, 5.4, 2.2 }, { t2, 5.6, 2.2 }, { t3, 4, 2 } } do k[1]:m(0, 0, k[2], k[3], k[3], 1.3, PAP) end
			local X = r2:at(0, 0, .3, 0, 1, 6, q * 34) X:m(q * 1.6, 0, -4, 1, 1, 4, PAL.zimno) X:m(q * 3.4, 0, -2.4, .9, .9, 3, PAL.zimnoj)
		else
			kepa(t1, 0, 0, 4.6, 4, P.lis[2]) kepa(r2, 0, 0, 4.4, 5.4, P.lis[1]) kepa(t2, 0, 0, 4.8, 4.6, P.lis[3]) kepa(t3, 0, 0, 3.4, 3, P.lis[4]) kepa(r, q * -.4, .8, 5.6, 3.6, P.lis[q > 0 and 3 or 2])
		end
		if q < 0 then -- zabawka na sznurku, którą ktoś tu kiedyś powiesił
			local X = r2:at(0, 0, .16, 0, 1, -20, 60) X = X:at(-.62, 0, 0, 0, 1, 6, -62) X:m(0, 0, -5, .35, .35, 5, INK) X:m(0, 0, -7.6, 2.8, 2.2, 2.8, PAL.fiolet) X:m(0, 0, -7.4, 2.2, 2.8, 2.4, PAL.fioletj)
		end
	end
	-- gniazdo i ptaszek w koronie, prawdziwy władca tego lasu
	h:m(0, 1, 6, 5.4, 4.4, 1.6, PAL.wieko) h:m(0, 1, 6.2, 4.4, 5.4, 1.6, PAL.skrzynia)
	local w = h:at(0, .1, .74, 0, 1, -gl * .7) local pod = f % 2 * .5
	w:m(0, 0, 0 + pod, 2.8, 3.2, 2.6, PAL.niebj) w:m(0, -.6, 2.2 + pod, 2.4, 2.4, 2, PAL.niebj) w:m(0, -2, 2.8 + pod, .9, 1, .8, PAL.zloto) for q = -1, 1, 2 do w:m(q * .7, -1.9, 3.3 + pod, .5, .3, .7, INK) w:m(q * 1.5, .3, .6 + pod, .5, 2.2, 1.4, PAL.nieb) end w:m(0, -.6, 4.2 + pod, 2, 2, .7, PAL.zloto) for q = -1, 1 do w:m(q * .7, -1.3, 4.9 + pod, .5, .5, .8, PAL.zloto) end
end
local GW = { { 6, 0 }, { -3, 5.6 }, { -5, -4 } }
local function gwiazdki(o, f, z, r) for i = 0, 3 do local a = i * pi / 2 + f * .5 o:m(cos(a) * r, sin(a) * r, z + i % 2 * 1.4, 1.7, 1.7, 1.7, i % 2 == 0 and PAL.zloto or BL) end end

-- jeleń na czterech nogach, fa = 1 jesień, 2 zima. an: stoi 4, idzie 6, grabi 4 (0 bierze zamach, 1 poroże daleko przed nim, 2-3 ciągnie je do siebie), wbity 2, toczy 2 (pcha śnieżkę), gora 1 (łeb w górze), tupie 2, celuje 2, ryczy 2, kleka 2, oglusz 2, zieje 1 (nisko otwarty pysk), peka 4 (klęka, a z pęknięć coraz mocniej świeci)
function B.czworo(rot, fa, an, f)
	local o, P = R.model(rot, B.SK), PORA[fa]
	local bob, tul, bok, gl, gb, prz = 0, 0, 0, 0, 0, 0
	local nog, otw, spi = { 0, 0, 0, 0 }, false, false -- kąty nóg: lewa przednia, prawa przednia, lewa tylna, prawa tylna
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] gl = ({ 0, 2, 4, 2 })[f + 1]
	elseif an == "idzie" then local fz = f / 6 * 2 * pi bob = abs(sin(fz)) * .9 bok = sin(fz) * 3 gl = 8 + cos(fz * 2) * 3 for i = 1, 4 do nog[i] = sin(fz + ({ 0, pi, pi, 0 })[i]) * 24 end
	elseif an == "grabi" then
		gl, tul, prz = ({ -14, 84, 80, 66 })[f + 1], ({ -9, 11, 5, -5 })[f + 1], ({ 2.4, -2.6, .4, 3 })[f + 1] gb = ({ 0, 0, 7, -7 })[f + 1] bob = ({ .6, -1.2, -1, -.4 })[f + 1] otw = f == 0
		nog = ({ { -10, -10, 6, 6 }, { -26, -12, 20, 26 }, { -30, -26, 2, 6 }, { -34, -30, -14, -10 } })[f + 1]
	elseif an == "toczy" then gl, tul, bob, prz = 58, 8, -.8, 1.2 gb = f * 16 - 8 nog = f == 0 and { -24, 10, 22, -6 } or { 10, -24, -6, 22 }
	elseif an == "gora" then gl, tul, otw = -16, -8, true prz = 2.4
	elseif an == "wbity" then gl, tul, bob, gb = 90, 12, -1.4, f * 10 - 5 prz = .6 nog = { -16, -16, 8, 8 }
	elseif an == "tupie" then if f == 0 then prz, tul, gl, nog = 2.4, -17, 6, { -50, -38, 20, 20 } bob = 1.4 otw = true else tul, gl, bob = 5, 16, -.8 end
	elseif an == "celuje" then gl, tul, bob = 62, 7, -.6 nog[1] = f == 0 and -26 or 22 prz = 1.6
	elseif an == "ryczy" then gl, otw, prz = -16 - f * 5, true, 1.6
	elseif an == "zieje" then gl, tul, otw, prz = 34, 7, true, 1.4 nog = { -12, -12, 6, 6 }
	elseif an == "kleka" then gl, tul, bob, spi = 44 + f * 2, 4, -5.6, true
	elseif an == "peka" then gl, tul, bob, spi, bok = 30 - f * 8, 4, -5.6, f < 3, f % 2 * 6 - 3 otw = f > 1
	else gl, bob, tul, spi = 30 + f * 6, -5.2, 0, true gb = f * 12 - 6 end
	local lezy = bob < -4
	prz += 3 -- tułów nieco za środkiem, żeby długi łeb mieścił się w obrazku
	for i = 1, 4 do
		local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1
		if lezy then -- podkulone nogi
			o:m(q * 4.8, p * 4.6 + prz, 0, 3.8, 7, 3.6, P.c) lina(o, q * 4.8, p * 4.6 - 1.2 + prz, .1, 4.1, 3.2, 3.7, 2) o:m(q * 4.8, p * 4.6 - 4.6 + prz, 0, 4.4, 2.6, 2.6, P.cj)
		else
			local n = o:at(q * .37, (p * 5 + prz) * .1, (10 + bob) * .1 - (p < 0 and sin(math.rad(tul)) * .5 or 0), 0, 1, nog[i])
			local dl = nog[i] == 0 and max(0, bob) + (p < 0 and tul < 0 and -tul * .08 or 0) or 0
			n:m(0, 0, -4, 4, 4.4, 6, P.c) lina(n, 0, 0, -8.4, 3.7, 4, 4.8, 4) n:m(0, -.6, -10 - dl, 4.8, 5.6, 2.2 + dl, P.cj) for x = -1, 1 do n:m(x * 1.6, -3.8, -10 - dl, 1.2, 1.6, 1.4, P.c) end
			if fa == 2 then n:m(0, -.4, -7.9 - dl, 4.3, 4.8, .7, PAP) end
		end
	end
	local b = o:at(0, prz * .1, (10 + bob) * .1, 0, 1, tul, bok)
	b:m(0, .4, 0, 9, 15.4, 8, P.c) b:m(0, .4, 1.4, 10.4, 13.4, 5, P.c) b:m(0, -6.6, .4, 8, 2.4, 6.6, P.cj)
	for q = -1, 1, 2 do
		for i = 0, 3 do b:m(q * 5.3, -4.6 + i * 3.2, .8 + i % 2 * 1, .5, 1.1, 4.6, P.cj) end
		for i = 0, 2 do b:at(q * .56, .24 + i * .13, .22, 0, 1, 24):m(0, 0, 0, .3, .5, 4.2, PAL.krem) end -- ślady pazurów
	end
	-- legowisko na grzbiecie i to, co na nim leży
	local L2 = b:at(0, .24, .78) L2:m(0, 0, 0, 9.6, 8.4, 1, PAL.wieko) kr(L2, 1, 9, 1.6, PAL.fioletc) kr(L2, 2.2, 6.6, .8, PAL.fiolet)
	if fa == 1 then kepa(b, -3, -3.6, 7.4, 4.6, LIS) kepa(b, 3, -3, 7.2, 4.2, ZLO) kepa(b, 3.4, 5.6, 6.4, 4.4, LISJ) kepa(b, -3.6, 5.8, 6.2, 4, ZLO)
	else b:m(0, -3.4, 7.8, 8.6, 5, 1.1, PAP) kr(L2, 2.6, 8, .9, PAP) b:m(0, 6.4, 7.6, 7, 3, 1, PAP) for q = -1, 1, 2 do for i = 0, 3 do b:m(q * 4.9, -5 + i * 3, 5.4 - i % 2, .8, .9, 2.4 + i % 2, PAL.zimnoj) end end end
	local og = b:at(0, .78, .6, 0, 1, fa == 1 and -34 or -50) og:m(0, 0, 0, 2, 2, 3, P.c) kepa(og, 0, 0, 2, 3.4, P.lis[1])
	if an == "peka" then -- pęknięcia: najpierw na bokach, potem na piersi i grzbiecie
		for q = -1, 1, 2 do for i = 0, f do b:at(q * .54, -.5 + i * .36, .1, 0, 1, i % 2 * 50 - 25):m(0, 0, 0, .7, 1.2 + f * .4, 6, f > 1 and BL or PAL.zloto) end end
		if f > 0 then b:m(0, -8, 1.4, 2 + f * 1.6, .6, 2 + f * 1.3, PAL.zloto) b:m(0, -8.3, 2, 1 + f, .5, 1 + f, BL) end
		if f > 1 then for i = 0, 3 do b:at((i - 1.5) * .2, -.3 + i * .22, .9, i * 40):m(0, 0, 0, .9, 5, 1.4, BL) end end
	end
	-- szyja: najlepszy drapak w całym lesie
	local s = b:at(0, -.58, .46, 0, 1, 24 + max(-30, gl) * .55)
	s:m(0, 0, -1, 5.6, 6, 3, P.c) lina(s, 0, 0, 1.6, 4.8, 5.2, 5.8, 6) if fa == 1 then for i = -1, 1 do kepa(s, i * 1.8, 2.8, 3 + abs(i), 3, P.lis[i + 2]) end else s:m(0, 2.6, 1, 3.8, 1, 6, PAP) end
	for i = 0, 2 do s:at(-.14 + i * .13, -.29, .3, 0, 1, 0, 14):m(0, 0, 0, .5, .3, 3.4, KOR) end
	leb(s:at(0, -.05, .72), fa, -24 + gl * .45, gb, otw, spi, f)
	if an == "oglusz" then gwiazdki(o:at(0, -.9, 0), f, 21, 6) end
	return R.duszek(o, { prog = .8 })
end
-- ---------- pociski i drobiazgi ----------
local pam = D.pam -- obrazki rekwizytów liczy zawczasu B.grzej
-- kępa, którą poroże ciągnie po ziemi: jesienią liście z patykami, zimą śnieg; f = 0..3 przewala się
local function zagarnia(K)
	return pam(4, function(f)
		local o = R.model(45, 1.9)
		for i = 0, 5 do local a = i * pi / 3 + f * pi / 6 o:at(cos(a) * .42, sin(a) * .36, .06 + (i + f) % 3 * .1, i * 60 + f * 40, 1, 20 + (i + f) % 2 * 24, i % 2 * 24 - 12):m(0, 0, 0, 5, 3.4, 1.5, K[(i + f) % 4 + 1]) end
		kepa(o, 0, 0, .6, 6.4, K[f % 2 + 1]) o:at(-.1, .1, .5, f * 90, 1, 50):m(0, 0, 0, .8, .8, 6, KOR) o:at(.2, -.2, .4, f * 90 + 130, 1, 60):m(0, 0, 0, .7, .7, 5, KORJ)
		return R.duszek(o, { prog = .4 })
	end)
end
-- liściasta trąba: lej z kręgów liści, u góry szeroki, każdy krąg kołysze się trochę później; f = 0..7 = cały obrót
local function traba(f)
	local o = R.model(45, 1.7) local fz = f / 8 * 2 * pi
	for i = 0, 8 do
		local r, z = 1.5 + i * .72, .3 + i * 2.9 local a = fz + i * .75 local b = o:at(cos(a) * (.4 + i * .3) * .1, sin(a) * (.4 + i * .3) * .1, z * .1)
		kr(b, 0, r * 2, 1.7, ({ PAL.l5sciol, LIS, ZLO, LISJ })[i % 4 + 1]) kr(b, 1.7, r * 1.5, 1.3, i == 8 and PAL.l5sciolc or i % 2 == 0 and PAP or PAL.krem)
		for k = 0, 2 do local e = a * -1 + k * 2 * pi / 3 + i * 1.1 b:at(cos(e) * r * .115, sin(e) * r * .115, .02, math.deg(e) + 90, 1, 0, k * 20 - 20):m(0, 0, 0, 2.6 + i * .16, 1.4, 1.2, ({ LIS, ZLO, LISJ })[(i + k) % 3 + 1]) end
	end
	for i = 0, 5 do local a = i * pi / 3 - fz / 6 * 2 o:m(cos(a) * 6, sin(a) * 6, 0, 2, 2, 1 + i % 2, i % 2 == 0 and ZLO or PAL.l5sciol) end
	return R.duszek(o, { prog = .4 })
end
-- śnieżka; w = 1..4 rozmiar, f = 0..3 toczy się: patyki i liście przyklejone po drodze pokazują obrót
local SNR = { .8, 1.15, 1.5, 1.95 } -- promień śnieżki w klockach
local function sniezka(w)
	return pam(4, function(f)
		local r = SNR[w] * 10 local o = R.model(45, 1) local b = o:at(0, 0, r * .1, f * 20, 1, f * 45, f * 20)
		for i = -2, 2 do local h, u = r * .4, 2 * r * ({ .62, .92, 1, .92, .62 })[i + 3] kr(b, i * h - h / 2, u, h + .1, PAP) end
		for i = 0, 3 + w do local a, e = i * 2.4, (i * 37 % 100 / 50 - 1) * .8 local c = sqrt(1 - e * e) b:at(cos(a) * c * r * .098, sin(a) * c * r * .098, e * r * .098, i * 70, 1, i * 50):m(0, 0, -1.4, 3 + w * 1.3, 2.4 + w * .9, 2.8, i % 3 == 0 and LIS or i % 3 == 1 and PAL.zimnoj or PAL.l5kam) end
		b:at(r * .06, r * .06, r * .02, 45, 1, -60):m(0, 0, 0, 1 + w * .3, 1 + w * .3, r * .9, KOR) b:at(-r * .06, -r * .04, r * .04, 120, 1, -70):m(0, 0, 0, 1 + w * .2, 1 + w * .2, r * .8, KORJ)
		return R.duszek(o, { prog = .5 })
	end)
end
-- odłamek pękniętej śnieżki i drzazga, która wyskakuje ze słoja
local function odlamek(f) local o = R.model(f * 90 + 20, 1.7) local b = o:at(0, 0, .3, 0, 1, f * 45, 20) b:m(0, 0, -2.4, 3, 2.6, 4.6, PAL.zimnoj) b:m(0, 0, 1.6, 2, 1.8, 2.4, PAP) b:m(.4, 0, -3.8, 1.8, 1.6, 2, PAL.zimno) return R.duszek(o, { prog = .4 }) end
local function drzazga(f) local o = R.model(f * 45 + 10, 1.7) for i = -1, 1 do local b = o:at(i * .24, 0, 0, i * 14, 1, 10 + abs(i) * 8, i * 14) b:m(0, 0, 0, 2.3, 1.5, 6.4 - abs(i) * 2, PAL.krem) b:m(0, -.9, 0, 2.3, .6, 5.4 - abs(i) * 2, KORJ) b:m(0, 0, 6.2 - abs(i) * 2, 1.1, .9, 1.6, PAL.krem) end o:m(0, 0, 0, 7.4, 4, .9, PAL.l5sciol) return R.duszek(o, { prog = .45 }) end
-- sopel spadający z nieba
function B.l5sopelS(f) local o = R.model(45, 1.9) o:m(0, 0, 5, 4, 4, 3, PAP) o:m(0, 0, 2.6, 3, 3, 3, PAL.zimnoj) o:m(0, 0, .8, 1.9, 1.9, 2.4, PAL.zimno) o:m(0, 0, 0, 1, 1, 1.2, PAL.oslonaj) return R.duszek(o, { prog = .45 }) end
-- olbrzymi żołądź
function B.l5zoladzW(f) local o = R.model(20, 3.4) kr(o, 0, 3, 1.2, PAL.krem) kr(o, 1, 6.4, 4.4, PAL.wieko) kr(o, 5, 7.8, 2.6, PAL.skrzynia) kr(o, 7.4, 5, 1, PAL.pien) o:m(0, 0, 8.2, 1.2, 1.2, 2.2, PAL.pien) return R.duszek(o, { prog = .5 }) end
-- cierń z korzenia wyrasta z ziemi i znika; f = 0 niski, 1 i 2 wysoki
function B.l5ciern(f) local o = R.model(30, 1.5) o:m(0, 0, 0, 7, 6.4, 1.2, PAL.l5sciol) local h = f == 0 and 7 or 5 for i = -1, 1 do local b = o:at(i * .2, i * .1, .06, i * 60, 1, 14, i * 16) b:m(0, 0, 0, 2.4, 2.4, h, KOR) b:m(0, 0, h, 1.6, 1.6, 3, KORJ) b:m(0, 0, h + 3, .8, .8, 1.8, PAL.krem) end return R.duszek(o, { prog = .45 }) end
-- ptaszek w koronie siada tam, gdzie jest bezpiecznie
function B.ptaszek(f)
	local o = R.model(45, 1.9) local z = 1.4 + ({ 0, 1.4, 2, 1.4 })[f % 4 + 1]
	for q = -1, 1, 2 do o:m(q * .8, 0, 0, .5, .5, z, PAL.zloto) o:at(q * .17, 0, (z + 2) * .1, 0, 1, 0, q * (f % 2 == 0 and -30 or 40)):m(q * 1.6, .3, 0, 3.4, 2.8, .7, PAL.nieb) end
	o:m(0, 0, z, 3.6, 4, 3.2, PAL.niebj) o:m(0, -1.6, z + .3, 2.4, 1, 2, PAP) o:m(0, -.8, z + 3, 3, 3, 2.6, PAL.niebj) o:m(0, -2.7, z + 3.6, 1.1, 1.2, 1, PAL.zloto) for q = -1, 1, 2 do o:m(q * .9, -2.4, z + 4.4, .6, .3, .8, INK) end
	o:m(0, -.8, z + 5.6, 2.6, 2.6, .9, PAL.zloto) for q = -1, 1 do o:m(q * .9, -1.8, z + 6.5, .6, .6, 1, PAL.zloto) end
	return R.duszek(o, { prog = .45 })
end
B.POC = { l5sopelS = B.l5sopelS, l5zoladzW = B.l5zoladzW, l5ciern = B.l5ciern, l5grab = zagarnia({ LIS, ZLO, LISJ, PAL.zloto }), l5grabS = zagarnia({ PAP, PAL.zimnoj, PAP, PAL.l5kam }), l5traba = pam(8, traba), l5odlam = pam(4, odlamek), l5sloj = pam(4, drzazga) }
for i = 1, 4 do B.POC["l5snieg" .. i] = sniezka(i) end
for k, f in D.POC do B.POC[k] = f end

-- ---------- walka ----------
B.STANY = { "l5grabi", "l5kopyta", "l5wbity", "l5sloje", "l5korzen", "l5traby", "l5celuje", "l5szarza", "l5oglusz", "l5otrzep", "l5modli", "l5zieje", "l5snieg", "l5zamiec", "l5peka" }
for _, s in D.STANY do if not table.find(B.STANY, s) then table.insert(B.STANY, s) end end
local GRAB = { { .22, .85, .17 }, { .16, .62, .13 } } -- grabienie jesienią i zimą: ile celuje, ile widać pas, co ile sekund biją jego kolejne ćwiartki
local SLOJ = { { 1.2, .85, 2 }, { 1, .66, 3 } } -- słoje: pierwsze uderzenie, odstęp do następnego, ile uderzeń
local MOC = { 1.35, 1.5 } -- o ile mocniej bije w kolejnych porach roku: kto w ogóle nie unika, ma przegrać mimo mikstur
function B.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.los, N.sypnij
	local function sila(w, a, b) return N.sila(w, a, b) * MOC[w.fazaB or 1] end
	local function kol(h) return R.u32(R.hx(h)) end
	local cZIEL, cMROZ, cLIS, cDRE = kol(PAL.zielj), kol(PAL.zimno), kol(PAL.l5zlo), kol(PAL.kartonc)
	local ODL = { { LIS, ZLO, KORJ, PAL.zloto }, { PAP, PAL.zimnoj, PAL.l5kam } }
	local function pyl(w, x, y, ro, n, v) sypnij(x, y, ro, n, ODL[w.fazaB or 1], v) end
	-- pamięć bossa: ozyw i uspokoj zerują w.wol, więc każda walka zaczyna się od nowa. nr = numer ataku, sp = numer popisowego, sek = seria ruchów do zagrania, wed = co samo chodzi po polanie
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0, sek = {}, wed = {} } w.wol = q end return q end
	local function wolny(w, odp) w.bum = nil nowyStan(w, "stoi") w.odp = odp or ({ .7, .4 })[w.fazaB or 1] end
	local function okno(w, dl) w.bum = nil nowyStan(w, "l5oglusz") mozg(w).okno = dl end -- chwila na bicie
	local function nast(w) -- następny ruch serii
		local q = mozg(w) w.bum = nil
		local s = table.remove(q.sek, 1)
		if s then nowyStan(w, s) w.rot += math.clamp((G.kat(kot.x - w.x, kot.y - w.y) - w.rot + 180) % 360 - 180, -80, 80) else wolny(w) end
	end
	local function przed(w, r, bok) local x, y = G.kier(w.rot + (bok or 0)) return w.x + x * r, w.y + y * r end
	local function odKr(w, x, y) return sqrt((x - w.dx) ^ 2 + (y - w.dy) ^ 2) end
	-- miejsce na polanie: nie dalej niż r od środka
	local function naPolanie(w, x, y, r) local d = odKr(w, x, y) if d > r then x, y = w.dx + (x - w.dx) * r / d, w.dy + (y - w.dy) * r / d end return G.wolne(x, y) end
	-- coś spada z góry w zaznaczone koło
	local function spada(w, typ, X, Y, ro, dl, a, b, f, ef) table.insert(poc, { typ = typ, x = X, y = Y, z = 15, X0 = X, Y0 = Y, X = X, Y = Y, t = 0, dl = dl, spad = 15, kto = w }) return Be.strefa(X, Y, ro, dl, sila(w, a, b), w, f, nil, ef) end
	local function cierPoc(X, Y, dl) table.insert(poc, { typ = "l5ciern", x = X, y = Y, z = 0, t = 0, dl = dl or .55, stoi = true, fr = function(p) return p.t < .08 and 1 or 0 end }) end
	local S = {} -- S[stan](w, dt, dx, dy, d, q, fa)
	-- GRABIE (zwykły atak): poroże ląduje daleko przed nim, a potem jedzie do niego i zagarnia pas liści (zimą śniegu), ćwiartka po ćwiartce. Kto dał się zagarnąć, ląduje pod kopytami. Unika się krokiem w bok albo przewrotem przez falę liści. Zimą co drugie grabienie mrozi
	function S.l5grabi(w, dt, dx, dy, d, q, fa)
		local G_ = GRAB[fa]
		if w.t < G_[1] then obrot(w, G.cel(w, dx, dy), 420 * dt) return end
		if not w.bum then
			w.bum, q.ile = true, 0 q.gr = (q.gr or 0) + 1
			local X, Y = przed(w, 12.4) local x, y = G.kier(w.rot + 180) q.gx, q.gy, q.gsx, q.gsy = X, Y, x, y
			for i = 0, 3 do
				Be.pas(X, Y, w.rot + 180, i * 2.5 + 2.5, 3.1, G_[2] + i * G_[3], sila(w, 18, 23), w, function()
					G.wstrzas(1.5 + i * .5) G.dzwiek("przewrot", .8, .5 + i * .08)
					for k = -1, 1 do pyl(w, X + x * (i * 2.5 + 1.2) - y * k * 2, Y + y * (i * 2.5 + 1.2) + x * k * 2, .9, 3, 5) end
					if i < 3 then Be.ciag(X + x * (i * 2.5 + 4.6), Y + y * (i * 2.5 + 4.6), 3.4, 13, G_[3] + .1, w) end -- ciągnie dalej tego, kto jest w pasie
				end, { od = i * 2.5, kolor = fa == 2 and cMROZ or cLIS, ef = fa == 2 and q.gr % 2 == 0 and "mroz" or nil })
			end
			G.dzwiek("drewno", .8, .7)
		end
		if q.ile == 0 and w.t > G_[1] + G_[2] - .08 then
			q.ile = 1 local v = 2.5 / G_[3] G.dzwiek("papier", 1, .5)
			for k = -2, 2 do table.insert(poc, { typ = fa == 2 and "l5grabS" or "l5grab", x = q.gx - q.gsy * k * 1.35, y = q.gy + q.gsx * k * 1.35, z = 0, vx = q.gsx * v, vy = q.gsy * v, t = 0, dl = 9.6 / v, dmg = 0, r = 0, przez = true, kto = w }) end
		end
		if w.t > G_[1] + G_[2] + 3 * G_[3] + .12 then nast(w) end
	end
	-- staje dęba i wali kopytami pod siebie: to kara za tulenie się do szyi. Zimą dwa razy, za drugim szybciej
	function S.l5kopyta(w, dt, dx, dy, d, q, fa)
		q.ile = w.bum and q.ile or 0 w.bum = true
		if q.ile == 0 and w.t < .3 then obrot(w, G.cel(w, dx, dy), 200 * dt) end
		if q.ile < fa and w.t > .3 + q.ile * .75 then
			q.ile += 1 local X, Y = przed(w, 1.6)
			Be.strefa(X, Y, 4.2, q.ile == 1 and .62 or .5, sila(w, 25, 30), w, function(x, y) G.wstrzas(6) G.dzwiek("uderzenie", 1, .5) pyl(w, x, y, 3, 18, 7) end)
		end
		if w.t > .3 + (fa - 1) * .75 + .95 then nast(w) end
	end
	-- po grabieniu poroże czasem zaplątuje się w korzenie: wtedy można bić
	function S.l5wbity(w, dt, dx, dy, d, q, fa) if g:NextNumber() < dt * 9 then local X, Y = przed(w, 4.5) pyl(w, X, Y, 1, 1, 4) end if w.t > (fa == 1 and 1.9 or 1.6) then G.dzwiek("drewno", .9, .7) nast(w) end end
	function S.l5oglusz(w, dt, dx, dy, d, q) if w.t > (q.okno or 1.5) then nast(w) end end
	-- SŁOJE: tupie, a dookoła niego zapalają się słoje drzewa o stałych promieniach. Najpierw biją co drugie, potem pozostałe, więc trzeba przejść o jeden słój tam i z powrotem. Zimą szybciej i trzy razy
	function S.l5sloje(w, dt, dx, dy, d, q, fa)
		local J = SLOJ[fa]
		if not w.bum then w.bum, q.ile = true, 0 q.par = (d < 3.5 and 0 or 1 + floor((d - 3.5) / 2.5)) % 2 G.dzwiek("drewno", 1, .45) end
		if q.ile < J[3] and w.t > .1 + q.ile * J[2] + (q.ile > 0 and J[1] - J[2] or 0) then
			local n = q.ile q.ile += 1 local dl, X, Y = n == 0 and J[1] or J[2], w.x, w.y
			for i = (q.par + n) % 2, 11, 2 do -- słoje sięgają do samych ścian: na brzegu sali też trzeba przechodzić
				local a, b = i == 0 and 0 or 1 + i * 2.5, 3.5 + i * 2.5
				local function buch()
					if i < 2 then G.wstrzas(5) G.dzwiek("rozpad", 1, .6 + n * .12) G.dzwiek("wielkie", .6, .9 + n * .1) end
					local a0, r = los(0, 6), max(1.6, (a + b) / 2) for k = 0, i == 0 and 4 or 7 do local e = a0 + k * 2 * pi / (i == 0 and 5 or 8) local U, V = X + cos(e) * r, Y + sin(e) * r if not G.wysokie(U, V) then table.insert(poc, { typ = "l5sloj", x = U, y = V, z = 0, t = 0, dl = .5, stoi = true, fr = function() return k % 4 end }) end end
				end
				if i == 0 then Be.strefa(X, Y, b, dl, sila(w, 23, 28), w, buch, cDRE) else Be.stozek(X, Y, 0, 180, b, dl, sila(w, 23, 28), w, buch, { od = a, kolor = cDRE }) end
			end
		end
		if w.t > .1 + J[1] + (J[3] - 1) * J[2] + .35 then okno(w, fa == 1 and 1.5 or 1.2) end
	end
	-- korzenie spod łap; kto da się złapać, na tego spada olbrzymi żołądź (jesień) albo bryła lodu (zima)
	function S.l5korzen(w, dt, dx, dy, d, q, fa)
		q.ile = w.bum and q.ile or 0 w.bum = true obrot(w, G.cel(w, dx, dy), 120 * dt)
		local n = 2 + fa
		if q.ile < n and w.t > .45 + q.ile * .62 then
			q.ile += 1 local X, Y = G.wolne(kot.x + G.zx(w, .6), kot.y + G.zy(w, .6))
			Be.strefa(X, Y, 2, .72, sila(w, 9, 12), w, function(x, y) for i = 0, 3 do local a = i * pi / 2 + .5 cierPoc(x + cos(a) * 1.1, y + sin(a) * 1.1, .9) end G.dzwiek("rozpad", .7, 1.1) pyl(w, x, y, 1.4, 6, 5) end, nil, "korzen") G.dzwiek("drewno", .5, .6)
		end
		if q.ile == n and w.t > .45 + n * .62 + .35 then
			q.ile += 1 local X, Y = G.wolne(kot.x, kot.y)
			spada(w, fa == 2 and "l5sopelS" or "l5zoladzW", X, Y, 3.6, 1.15, 31, 37, function(x, y) G.wstrzas(7) G.dzwiek("wielkie", 1, 1.1) pyl(w, x, y, 2.6, 26, 8) end) G.dzwiek("zryw", .9, .6)
		end
		if w.t > .45 + n * .62 + 1.7 then wolny(w, .3) end
	end
	-- rzeczy, które same chodzą po polanie. Drogę wybiera gospodarz i co KROKW sekundy wysyła prosty odcinek jako zwykły pocisk, więc wszyscy widzą to samo i to samo ich rani
	local KROKW = .28
	local function wedruj(w, q, dt)
		for i = #q.wed, 1, -1 do
			local v = q.wed[i] v.t += dt v.co -= dt
			if v.kon then table.remove(q.wed, i)
			elseif v.co <= 0 then
				v.co = KROKW
				if v.t > v.zyje then table.remove(q.wed, i) if v.sn then pyl(w, v.x, v.y, 1.6, 22, 6) G.dzwiek("rozbicie", .6, .8) else pyl(w, v.x, v.y, 1.2, 12, 6) end
				else v.krok(v) end
			end
		end
	end
	-- odcinek drogi wędrowca; sc = długość do skały (nil = wolne)
	local function odcinek(w, v, typ, r, dmg, ef, sc)
		local x, y = G.kier(v.a) local dl = sc and max(.05, sc / v.v) or KROKW
		local p = { typ = typ, x = v.x, y = v.y, z = 0, vx = x * v.v, vy = y * v.v, t = 0, dl = dl + (sc and 0 or .03), dmg = dmg, kto = w, r = r, ef = ef, przez = true }
		local po = v.po if po then p.po = function(X, Y) po(X, Y, p) end end table.insert(poc, p)
		v.x += x * v.v * dl v.y += y * v.v * dl
	end
	-- TRĄBY: trzy liściaste trąby chodzą krętą drogą i wyrzucają w górę każdego, w kogo wejdą. Idą wolniej niż kotek, a on w tym czasie walczy dalej
	function S.l5traby(w, dt, dx, dy, d, q)
		if not w.bum then
			w.bum = true G.dzwiek("papier", 1, .5) G.dzwiek("chaos", .5, .6) local a0 = los(0, 6)
			for i = 0, 2 do
				local a = a0 + i * 2 * pi / 3 local X, Y = naPolanie(w, kot.x + cos(a) * los(6.5, 8.5), kot.y + sin(a) * los(6.5, 8.5), 16)
				Be.strefa(X, Y, 1.7, 1, sila(w, 8, 10), w, function(x, y)
					pyl(w, x, y, 1.2, 12, 7) G.dzwiek("przewrot", .8, .7)
					table.insert(q.wed, { x = x, y = y, a = los(0, 360), v = 5.2, t = 0, co = 0, zyje = 7.4, str = i % 2 * 2 - 1, po = function(X_, Y_, p) if p.t < p.dl then table.insert(poc, { typ = p.typ, x = X_, y = Y_, z = 0, vx = p.vx, vy = p.vy, t = 0, dl = p.dl - p.t, dmg = 0, r = 0, przez = true, kto = w }) end end, krok = function(v)
						-- wije się jak wąż, a gdy odejdzie za daleko od kotka albo od polany, zawraca
						v.a += (sin(v.t * 2.1 + i * 2) * 95 + v.str * 38) * KROKW
						local X_, Y_ = kot.x - v.x, kot.y - v.y local dal = X_ * X_ + Y_ * Y_ > 72 if odKr(w, v.x, v.y) > 15 then X_, Y_, dal = w.dx - v.x, w.dy - v.y, true end
						if dal then v.a += math.clamp((G.kat(X_, Y_) - v.a + 180) % 360 - 180, -62, 62) end
						local x_, y_ = G.kier(v.a) if G.wysokie(v.x + x_ * 2, v.y + y_ * 2) then v.a += 140 end
						v.v = min(6.4, v.v + .06) odcinek(w, v, "l5traba", 1.25, sila(w, 13, 16), "podrzut")
					end })
				end, cLIS, "podrzut")
			end
		end
		obrot(w, G.cel(w, dx, dy), 160 * dt)
		if w.t > 1.5 then wolny(w, .3) end
	end
	-- szarża: jesienią orze porożem bruzdę, z której zaraz strzelają korzenie, zimą ślizga się po lodzie i nie umie zahamować. W skałę wpada z hukiem i długo dochodzi do siebie
	function S.l5celuje(w, dt, dx, dy, d, q, fa)
		local cel, start = fa == 1 and .7 or .4, fa == 1 and 1.3 or .85
		if w.t < cel then obrot(w, G.kat(dx + G.zx(w, .35), dy + G.zy(w, .35)), 360 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 34, 2.5, start - cel, 0, w) G.dzwiek("wielkie", .6, 1.5) end
		if w.t > start then w.bum = nil nowyStan(w, "l5szarza") q.sx, q.sy = G.kier(w.rot) q.traf = false q.slad = .1 G.dzwiek("przewrot", 1, .5) end
	end
	function S.l5szarza(w, dt, dx, dy, d, q, fa)
		local x, y, v = w.x, w.y, fa == 1 and 19 or 23
		G.rusz(w, q.sx * v * dt, q.sy * v * dt) w.faza += dt * 20
		if g:NextNumber() < dt * 40 then pyl(w, w.x, w.y, 1.6, 1, 5) end
		if not q.traf and d < w.r + 1.3 then q.traf = true G.boli(sila(w, 32, 38), q.sx, q.sy, 20, w) end
		q.slad -= dt
		if q.slad <= 0 then
			if fa == 2 then q.slad = .13 local k = Be.kaluza(w.x, w.y, 1.7, 4, { dmg = sila(w, 3, 4), ef = "mroz", kolor = cMROZ }) k.kto = w
			else q.slad = .17 Be.strefa(w.x, w.y, 1.7, .9, sila(w, 17, 22), w, function(X, Y) cierPoc(X, Y, .7) pyl(w, X, Y, 1, 5, 6) G.dzwiek("rozpad", .4, 1.2) end) end
		end
		local mur = w.t > .08 and abs(w.x - x) + abs(w.y - y) < v * dt * .4
		if mur or w.t > 1.7 then
			q.ile = (q.ile or 1) - 1
			if mur then
				G.wstrzas(9) G.dzwiek("wielkie", 1, .7) pyl(w, w.x, w.y, 2.6, 26, 8)
				for i = 1, 4 + fa do local a, r = los(0, 2 * pi), i == 1 and .3 or los(2.5, 7) local X, Y = naPolanie(w, kot.x + cos(a) * r, kot.y + sin(a) * r, 20) spada(w, fa == 2 and "l5sopelS" or "l5zoladz", X, Y, 1.8, .9 + i * .13, 18, 22, function(e, u) pyl(w, e, u, 1.2, 6, 5) G.dzwiek("uderzenie", .5, 1.3) end, fa == 2 and i % 2 == 0 and "mroz" or nil) end
			end
			if q.ile > 0 then nowyStan(w, "l5celuje") else q.ile = nil okno(w, mur and (fa == 1 and 2.6 or 2.3) or 1.4) end
		end
	end
	-- połowa życia: otrząsa się, liście spadają z poroża i przychodzi zima
	function S.l5otrzep(w, dt, dx, dy, d, q)
		if not w.bum then w.bum = true q.sek, q.ile, q.wed = {}, nil, {} G.dzwiek("rozpad", .8, .6) sypnij(w.x, w.y, 3, 30, ODL[1], 9) end
		if w.t > .6 and w.fazaB ~= 2 then w.fazaB = 2 G.dzwiek("rozbicie", 1, .6) G.wstrzas(7) G.krag(w.x, w.y, 6, .5) sypnij(w.x, w.y, 3, 40, ODL[2], 9) end
		if w.t > 1.5 then w.bum = nil q.nr, q.sp = 0, 0 nowyStan(w, "l5modli") end
	end
	-- raz, na początku zimy: modli się za trzema totemami i póki któryś stoi, jest nietykalny. Totemy po kolei plują w kotka mrozem. Rozbite wszystkie = długie ogłuszenie
	function S.l5modli(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum, w.pod, q.nas, q.nas2, q.tot = true, true, 1.8, 3, 0 local a0 = los(0, 6)
			for i = 1, 3 do local a = a0 + i * 2 * pi / 3 local v = N.przywolaj(w, 1, "l5totemk") if v then v.x, v.y = naPolanie(w, w.x + cos(a) * 8.5, w.y + sin(a) * 8.5, 18) v.dx, v.dy, v.el = v.x, v.y, nil pyl(w, v.x, v.y, 1.6, 16, 7) end end G.wstrzas(6) G.dzwiek("wielkie", 1, 1.3)
		end
		if w.t > q.nas then
			q.nas += 1.5 q.tot += 1 local l = {} for _, v in G.wrogowie do if v.pan == w and v.hp > 0 then table.insert(l, v) end end
			local v = l[(q.tot - 1) % max(1, #l) + 1]
			if v then v.drzy = .5 Be.pas(v.x, v.y, G.kat(kot.x - v.x, kot.y - v.y), 20, 1.1, .85, sila(w, 17, 21), w, function() G.dzwiek("rozbicie", .5, 1.3) pyl(w, v.x, v.y, 1, 8, 6) end, { od = 1.4, kolor = cMROZ, ef = "mroz" }) end
		end
		if w.t > q.nas2 then q.nas2 += 3.4 local X, Y = G.wolne(kot.x + G.zx(w, .7), kot.y + G.zy(w, .7)) spada(w, "l5sopelS", X, Y, 2.1, 1, 18, 22, function(x, y) pyl(w, x, y, 1.4, 8, 6) G.dzwiek("rozbicie", .6, 1) end) end
		local n = N.dzieci(w)
		if w.t > .5 and n == 0 then w.pod = nil G.wstrzas(8) G.dzwiek("rozbicie", 1, .7) okno(w, 4)
		elseif w.t > 18 then -- nie zdążyli: totemy zapadają się same
			for _, v in G.wrogowie do if v.pan == w and v.hp > 0 then if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 pyl(w, v.x, v.y, 1, 12, 6) end end w.pod = nil wolny(w)
		end
	end
	-- mroźny oddech: głowa sunie z boku na bok, a za nią kłęby zimna; potem wraca, szybciej. Biegnie się za oddechem albo przechodzi mu pod szyją
	function S.l5zieje(w, dt, dx, dy, d, q)
		if not w.bum then w.bum, q.ile, q.str = true, 0, g:NextInteger(0, 1) * 2 - 1 q.kat = G.cel(w, dx, dy) G.dzwiek("pisk", .5, .5) end
		local function gdzie(i) return q.kat + q.str * (i < 8 and -63 + i * 18 or 63 - (i - 8) * 18) end
		while q.ile < 16 and w.t > (q.ile < 8 and q.ile * .15 or 1.75 + (q.ile - 8) * .09) do
			local i = q.ile q.ile += 1 if i == 8 then q.kat = G.cel(w, dx, dy) end
			Be.stozek(w.x, w.y, gdzie(i), 11, 15, .85, sila(w, 18, 23), w, function(x, y) local a, b = G.kier(gdzie(i)) for k = 1, 4 do pyl(w, x + a * k * 3.4, y + b * k * 3.4, .9, 2, 5) end if i % 3 == 0 then G.dzwiek("rozbicie", .5, .8) end end, { od = 2.8, kolor = cMROZ, ef = i % 3 == 1 and "mroz" or nil })
		end
		obrot(w, gdzie(w.t < 2.3 and math.clamp((w.t - .85) / .15, 0, 7) or math.clamp(8 + (w.t - 2.6) / .09, 8, 15)), 400 * dt)
		if w.t > 3.5 then okno(w, 1.3) end
	end
	-- ŚNIEŻKA: lepi ją porożem i toczy. Rośnie, przyspiesza i coraz ciężej skręca za kotkiem, a na skale pęka na odłamki: najlepiej ją tam zaprowadzić. Pod koniec walki toczy dwie
	function S.l5snieg(w, dt, dx, dy, d, q)
		q.ile = w.bum and q.ile or 0 w.bum = true
		local i, n = floor(w.t / 1.5), w.hp < w.mhp * .25 and 2 or 1
		if i >= n then if w.t > n * 1.5 + .3 then okno(w, 1.2) end return end
		local t = w.t - i * 1.5
		if t < .55 then obrot(w, G.cel(w, dx, dy), 220 * dt) end
		-- kula rośnie mu przed nosem
		if q.ile < i * 4 + 3 and t > ({ .1, .5, .85 })[q.ile - i * 4 + 1] then
			local k = q.ile - i * 4 q.ile += 1 local X, Y = przed(w, 4.4)
			table.insert(poc, { typ = "l5snieg" .. min(2, k + 1), x = X, y = Y, z = 0, t = 0, dl = ({ .42, .37, .37 })[k + 1], stoi = true, kto = w, fr = function(p) return floor(p.t * 9) % 4 end }) pyl(w, X, Y, 1.2, 7, 4) G.dzwiek("szur", .8, .7 + k * .15)
			if k == 1 then Be.pas(X, Y, w.rot, 9, 1.4, .7, 0, w, nil, { kolor = cMROZ }) end
		elseif q.ile == i * 4 + 3 and t > 1.2 then
			q.ile += 1 local X, Y = przed(w, 4.4) G.dzwiek("przewrot", 1, .7) G.dzwiek("g_turla", 1, .9) G.wstrzas(3)
			table.insert(q.wed, { x = X, y = Y, a = w.rot, v = 6.4, t = 0, co = 0, zyje = 6.4, sn = true, krok = function(v)
				local k = min(4, 2 + floor(v.t / 1.1)) v.v = min(12.5, v.v + 1.35 * KROKW)
				v.a += math.clamp((G.kat(kot.x - v.x, kot.y - v.y) - v.a + 180) % 360 - 180, -64 * KROKW, 64 * KROKW)
				local x, y = G.kier(v.a) local sc = nil
				for e = 0, v.v * KROKW, .25 do if G.wysokie(v.x + x * (e + SNR[k] * .8), v.y + y * (e + SNR[k] * .8)) then sc = e break end end
				v.po = function(X_, Y_, p)
					if v.kon then return end
					if p.t <= p.dl then v.kon = true pyl(w, X_, Y_, 1.6, 22, 6) G.dzwiek("rozbicie", .7, .8) -- rozbiła się na kotku
					elseif sc then
						-- skała: huk i odłamki na wszystkie strony
						v.kon = true G.tu(X_, Y_) G.wstrzas(6) G.dzwiek("rozbicie", 1, .6) G.dzwiek("wielkie", .8, 1.1) G.krag(X_, Y_, SNR[k] + 1, .3) pyl(w, X_, Y_, 2, 30, 8) local a0 = los(0, 6)
						for j = 0, 8 do local a = a0 + j * 2 * pi / 9 table.insert(poc, { typ = "l5odlam", x = X_ - x * .8 + cos(a) * .8, y = Y_ - y * .8 + sin(a) * .8, z = .8, vx = cos(a) * 10, vy = sin(a) * 10, t = 0, dl = .9, dmg = sila(w, 15, 19), kto = w, r = .8 }) end G.tu()
					end
				end
				odcinek(w, v, "l5snieg" .. k, SNR[k] + .2, sila(w, 16 + k * 3, 20 + k * 3), nil, sc)
			end })
		end
	end
	-- burza na całą polanę: bezpiecznie jest tylko w jednym kole, a siada w nim ptaszek
	function S.l5zamiec(w, dt, dx, dy, d, q)
		if not w.bum then
			w.bum = true local X, Y = w.dx, w.dy
			for _ = 1, 14 do local a = los(0, 2 * pi) local r = los(6, 10) X, Y = kot.x + cos(a) * r, kot.y + sin(a) * r if odKr(w, X, Y) < 16 and (X - w.x) ^ 2 + (Y - w.y) ^ 2 > 30 then break end end
			X, Y = naPolanie(w, X, Y, 16)
			Be.strefa(X, Y, 3.1, 2.6, 0, w, nil, cZIEL)
			Be.stozek(X, Y, 0, 180, 44, 2.6, sila(w, 38, 44), w, function(x, y) G.wstrzas(8) G.dzwiek("wielkie", 1, 1.4) for _ = 1, 26 do local a, r = los(0, 2 * pi), los(4, 13) pyl(w, x + cos(a) * r, y + sin(a) * r, .6, 2, 8) end end, { od = 3.1, kolor = cMROZ, ef = "mroz" }) G.dzwiek("pisk", .8, 1.9) G.dzwiek("chaos", .8, .6)
		end
		if w.t > 3.1 then okno(w, 1.5) end
	end
	-- popisowe ataki po kolei; pierwszy raz zawsze w tej samej kolejności, żeby dało się ich nauczyć
	local POPIS = { { "l5sloje", "l5korzen", "l5celuje", "l5traby" }, { "l5zieje", "l5celuje", "l5snieg", "l5zamiec", "l5sloje", "l5korzen" } }
	local SERIE = {
		{ { "l5grabi", "l5kopyta" }, { "l5grabi", "l5grabi", "l5wbity" }, { "l5kopyta", "l5grabi", "l5kopyta" } },
		{ { "l5grabi", "l5grabi", "l5kopyta" }, { "l5grabi", "l5kopyta", "l5grabi", "l5wbity" }, { "l5kopyta", "l5grabi", "l5grabi", "l5kopyta" } },
	}
	function B.RU.l5krol(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa, q = w.fazaB or 1, mozg(w)
		wedruj(w, q, dt)
		if fa == 1 and w.stan ~= "l5otrzep" and not w.pod and w.hp < w.mhp * .5 then w.bum = nil nowyStan(w, "l5otrzep") return end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		if not gon then return true end
		w.odp = max(0, (w.odp or .8) - dt)
		local r = obrot(w, G.cel(w, dx, dy), (150 + fa * 50) * dt)
		if w.odp <= 0 then
			q.nr += 1 w.bum = nil
			if q.nr % 2 == 1 and d < 9.5 then
				if abs(r) > 70 then q.nr -= 1 return end
				q.se = (q.se or 0) + 1 q.sek = table.clone(SERIE[fa][(q.se - 1) % 3 + 1]) nast(w) return
			end
			local l = POPIS[fa] q.sp += 1 local s = l[(q.sp - 1) % #l + 1]
			if s == "l5celuje" then q.ile = fa end
			nowyStan(w, s) return
		end
		if d > 5 then w.stan = "idzie" gonKota(w, dx, dy, ({ 3.8, 5 })[fa], dt) else w.stan = "stoi" end
	end
	B.RU.l5krol2 = D.start(N)
end

-- ---------- scenka wejścia ----------
-- Śpiące drzewo, na nim ptaszek. Ktoś (kotek!) ośmielił się podrapać: drzewo otwiera oczy, wstaje, strząsa liście i ryczy.
B.SCENKI.l5krol = { dl = 5, im = 3.1, f = function(w, t, N)
	local G = N.G
	w.rot, w.fazaB = 45, 1
	if t < 1.5 then w.stan, w.t = "l5spi", t if N.raz("a" .. floor(t / .5)) then G.dzwiek("szur", .7, .6) N.pyl(w.x, w.y, 3, 3, { LIS, ZLO }, 3, 6) end
	elseif t < 2.7 then w.stan, w.t = "l5budzi", t - 1.5 if N.raz("b" .. floor((t - 1.5) / .3)) then G.dzwiek("drewno", 1, .5) G.wstrzas(3 + (t - 1.5) * 3) N.pyl(w.x, w.y, 2.6, 12, { LIS, LISJ, ZLO, KORJ }, 6, 5) end
	elseif t < 3.1 then w.stan, w.t = "l5kopyta", .5 if N.raz("c") then G.dzwiek("zryw", 1, .5) end
	else if N.raz("d") then G.wstrzas(12) G.dzwiek("uderzenie", 1, .4) G.dzwiek("rozpad", 1, .6) N.pyl(w.x, w.y, 3.4, 60, { LIS, LISJ, ZLO, PAL.zloto, PAL.fiolet }, 10, 3) end N.ryk(w, "ryk", .5) end
end }
-- pusty pień: sztuczka Grimalkina; f = klatka kołysania 0..3, e = ile z niego zostało
function B.pien(f, e)
	local o = R.model(45, 2.3 * (e or 1)) local b = o:at(0, 0, 0, 0, 1, sin(f * pi / 2) * 5, cos(f * pi / 2) * 4 * (f > 0 and 1 or 0))
	for i = 0, 4 do local a = i * 2 * pi / 5 + .3 b:m(cos(a) * 4.6, sin(a) * 4.6, 0, 3.4, 3.4, 1.8, KOR) end
	kr(b, 0, 10.4, 1.4, KOR) kr(b, 1, 9.4, 1.6, KOR)
	-- ścianki dookoła, a w środku ciemność
	for i = 0, 11 do local a = i * pi / 6 + .26 local h = 5.6 + i * 5 % 3 * .5 b:m(cos(a) * 4.5, sin(a) * 4.5, .6, 2.4, 2.4, h, i % 2 == 0 and KORJ or KOR) b:m(cos(a) * 4.5, sin(a) * 4.5, .6 + h, 2.2, 2.2, .5, PAL.l1jutowy) if sin(a) > -.3 then b:m(cos(a) * 3.1, sin(a) * 3.1, 2.4, 2.2, 1, h - 2.2, INK) end end
	b:m(-4.2, -3.2, 2.4, 2.4, 2.4, 1, PAL.fiolet) b:m(-4.2, -3.2, 1.2, 1, 1, 1.4, PAP) b:m(3.6, -4, 1.6, 2, 2, .9, ZLO) b:m(3.6, -4, .6, .9, .9, 1.2, PAP) b:m(0, -4.7, 2.4, 2, .5, 2.4, INK) b:m(-.2, -4.9, 2.8, .6, .3, .8, PAL.pgrimb)
	return R.duszek(o, { prog = .6, hatch = true })
end
-- Za pierwszym razem budzi go Grimalkin z psem (stopień 2): trzy stuknięcia laską, a gdy drzewo otwiera oczy, ostatnia sztuczka, czyli skok do pustego pnia, którego po chwili też już nie ma. Dalej budzi się tak samo jak zawsze (od TK).
local TK, CZAR = 2, { PAL.pgrimj, PAL.fiolet, PAL.fioletj, PAP }
B.SCENKI.l5krol.pelna = { gdy = function() local st = require(script.Parent.Kampania).st return (st.l5krol or 0) < 1 and not st.mini.las5 end, dl = TK + 5, im = TK + 3.1, f = function(w, t, N)
	local G, T = N.G, t - TK
	local mx, my, sx, sy = w.dx + 5.2, w.dy + 1.6, w.dx + 12.6, w.dy + 4 -- gdzie stoi mag i gdzie czeka pień
	if T < 2.9 then N.kam(w.dx + 3, w.dy - .5) else N.kam() end
	B.SCENKI.l5krol.f(w, max(0, T), N)
	local m, p, luz = { x = mx, y = my, rot = G.kat(w.dx - mx, w.dy - my), an = "stoi", f = t * 5 }, { x = mx + 2.6, y = my + 1.8, rot = 45, an = "siedzi", f = t * 6, st = 2 }, .6
	if t < 1.35 then -- puk, puk, puk
		local u = (t - .15) % .4 m.an = t > .15 and u < .24 and "czaruje" or "stoi" m.f = 0
		for i = 1, 3 do if t > i * .4 and N.raz("puk" .. i) then G.dzwiek("drewno", 1.1, .9 + i * .12) G.wstrzas(2.5) N.pyl(w.dx + 2, w.dy + .6, .8, 9, { KORJ, LIS, ZLO }, 5, 2.4) end end
	elseif t < 2.5 then m.rot, m.an, m.f = 22.5, "mowi", t * 6 if N.raz("smi") then G.dzwiek("g_smiechM", .7, 1.35) end
	elseif t < 3.3 then
		m.an, m.f = "czaruje", t * 10 p.an = "stoi" if N.raz("cza") then G.dzwiek("chaos", .8, 1.4) G.dzwiek("g_portal", .8, .8) G.krag(mx, my, 2.4, .4, R.u32(R.hx(PAL.pgrimj))) end
		for i = 0, 1 do local a = t * 9 + i * pi local r = 3.4 - (t - 2.5) * 1.6 N.pyl(w.dx + cos(a) * r, w.dy + sin(a) * r, .3, 2, CZAR, 2.4, .6 + (t - 2.5) * 6) end
	elseif t < 4.1 then m.rot, m.an, m.f = 45, "smieje", t * 9 p.an = "wyje" if N.raz("ha") then G.dzwiek("g_smiechM", 1, 1.05) end
	elseif t < 4.75 then
		-- hop do pnia: pies za nim, na końcu smyczy
		local function lot(e, x, y) e = max(0, min(1, e)) return x + (sx - x) * e, y + (sy - y) * e, sin(e * pi) * 2.6 + e * 1.5, e > .9 and .5 or e > .72 and .75 or 1 end
		local k, kp m.x, m.y, m.z, k = lot((t - 4.1) / .42, m.x, m.y) p.x, p.y, p.z, kp = lot((t - 4.3) / .42, p.x, p.y)
		m.rot, m.an, m.f, m.k = G.kat(sx - mx, sy - my), "idzie", t * 12, 1.85 * k p.rot, p.an, p.k = m.rot, "idzie", kp luz = .1
		if N.raz("hop") then G.dzwiek("zryw", .9, 1.1) end if t > 4.52 then m = nil if N.raz("plum") then G.dzwiek("g_pop", 1, .8) N.pyl(sx, sy, .7, 14, CZAR, 5, 1.8) end end
	else
		m, p = nil, nil if N.raz("plum2") then G.dzwiek("g_pop", 1, 1.1) N.pyl(sx, sy, .7, 14, CZAR, 5, 1.8) end
	end
	N.para(m, p, luz, t)
	-- pień kiwa się, kurczy i znika jak zła karta
	if t < 5.35 then local kiw, e = t > 4.5 and floor(t * 12) % 4 or 0, t > 5.2 and .5 or t > 5.05 and .8 or 1 N.akt("pien", `l5pien{kiw}{e}`, sx, sy, 0, B.pien, kiw, e)
	elseif N.raz("puf") then G.dzwiek("g_pop", 1, .6) G.dzwiek("szmata", .8, .8) N.pyl(sx, sy, 1.2, 34, { PAL.fiolet, PAL.fioletj, PAL.pgrimj, KORJ }, 6, .8) G.krag(sx, sy, 2.6, .45, R.u32(R.hx(PAL.pgrimj))) end
	if t > .9 and t < 2.5 then N.dymek("Wake up, Your Majesty!\nCats!", mx, my, 5.6, true) elseif t > 3.3 and t < 4.25 then N.dymek("For my last trick...", mx, my, 5.6, true) end
end }
B.PRZEM, B.SMIERC = { l5krol = D.PRZEM }, { l5krol2 = D.SMIERC }

-- ---------- który obrazek ----------
-- obrazki bossa są duże, więc trzyma się tylko te z obecnej postaci: 1 jesień, 2 zima, 3 drapak
local MOJ = {} -- [postać][klucz] = obrazek
local function obraz(fa, k, f, ...) local m = MOJ[fa] if not m then m = {} MOJ[fa] = m if fa > 2 then MOJ[fa - 2] = nil end end local s = m[k] if not s then s = f(...) m[k] = s end return s end
function B.zwolnij(fa) for i = 1, 3 do if i ~= fa then MOJ[i] = nil end end end
-- stan -> poza i klatka
function B.poza(w, czas)
	local st, fa, t = w.stan, w.fazaB or 1, w.t
	local f2, f4, f6 = floor(czas * 5) % 2, floor(czas * 3 + w.faza) % 4, floor(w.faza * .75) % 6
	if st == "idzie" or st == "l5szarza" then return "idzie", f6
	elseif st == "ryczy" or st == "l5korzen" or st == "l5traby" or st == "l5zamiec" or st == "l5otrzep" then return "ryczy", f2
	elseif st == "l5oglusz" then return "oglusz", floor(czas * 2.4) % 2
	elseif st == "l5modli" or st == "l5spi" then return "kleka", floor(czas * 1.2) % 2
	elseif st == "l5budzi" then return "kleka", floor(czas * 14) % 2
	elseif st == "l5peka" then return "peka", min(3, floor(max(0, t - .3) / .5))
	elseif st == "l5grabi" then local q = GRAB[fa] or GRAB[1] local e = t - q[1] - q[2] return "grabi", e < -.5 and 0 or e < 0 and 1 or e < q[3] * 1.8 and 2 or 3
	elseif st == "l5wbity" then return "wbity", floor(czas * 6) % 2
	elseif st == "l5celuje" then return "celuje", f2
	elseif st == "l5kopyta" then return t < .15 and "stoi" or "tupie", (t < .15 or t < .92 or t > 1.12 and t < 1.55 and fa == 2) and 0 or 1
	elseif st == "l5sloje" then
		-- staje dęba przed każdym uderzeniem słojów
		local q = SLOJ[fa] or SLOJ[1] local e = t - .1 - q[1] if e > (q[3] - 1) * q[2] + .3 then return "stoi", f4 end if e > 0 then e = (e + .32) % q[2] - .32 end
		if e < -.75 then return "ryczy", floor(czas * 14) % 2 end return "tupie", e < 0 and 0 or 1
	elseif st == "l5snieg" then if t % 1.5 < 1.2 and t < (w.hp < w.mhp * .25 and 3 or 1.5) then return "toczy", floor(czas * 6) % 2 end return "grabi", 0
	elseif st == "l5zieje" then return t < .8 and "gora" or "zieje", 0 end
	return "stoi", f4
end
local OSIEM = { ryczy = true, kleka = true, oglusz = true, tupie = true, peka = true, toczy = true } -- te pozy starczy mieć w ośmiu kierunkach
function B.klatka(fa, an, f, r)
	if an == "kwiat" then return obraz(3, "kwiat" .. f, D.kwiat, f) end
	if (fa == 3 and D.OSIEM or OSIEM)[an] then r = floor((r + 1) / 2) % 8 * 2 end
	if fa == 3 then return obraz(3, an .. r .. "/" .. f, D.drapak, r * 22.5, an, f) end
	return obraz(fa, an .. r .. "/" .. f, B.czworo, r * 22.5, fa, an, f)
end
function B.rysuj(w, czas, r)
	if w.typ == "l5krol2" then local an, f = D.poza(w, czas) return B.klatka(3, an, f, r) end
	local an, f = B.poza(w, czas) return B.klatka(min(2, w.fazaB or 1), an, f, r)
end
-- co policzyć zawczasu, gdy boss wchodzi na scenę, otrząsa się albo pęka: po jednym obrazku na klatkę gry
local GRZ = { { { "idzie", 6 }, { "grabi", 4 } }, { { "idzie", 6 }, { "grabi", 4 } }, D.GRZ }
local GRP = { { l5grab = 4, l5traba = 8, l5sloj = 4 }, { l5grabS = 4, l5snieg1 = 4, l5snieg2 = 4, l5snieg3 = 4, l5snieg4 = 4, l5odlam = 4 }, D.GRP } -- najpierw rekwizyty: nazwa = ile klatek
for i, q in GRP do local l = {} for n, k in q do for f = 0, k - 1 do table.insert(l, function() B.POC[n](f) end) end end GRP[i] = l end
local gn, gfa, gt = 0, 0, 0
function B.grzej(fa, st)
	if fa ~= gfa then gfa, gn = fa, 0 end
	gt += 1 if st ~= "l5peka" and st ~= "l5rosnie" and st ~= "l5otrzep" and st ~= "l5modli" and st ~= "scena" and gt % 3 > 0 then return end -- w walce tylko co trzecią klatkę
	local od = #GRP[fa]
	if gn < od then gn += 1 GRP[fa][gn]() return end
	for _, q in GRZ[fa] do local n = q[2] * 16 if gn - od < n then B.klatka(fa, q[1], (gn - od) // 16, (gn - od) % 16) gn += 1 return end od += n end
end
return B
