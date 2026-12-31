--!native
--!optimize 2
-- Druga postać króla lasu: THE ROYAL CAT TREE. Z pękniętej kory jelenia wstaje to, czym był w środku od tysiąca lat: wielki koci drapak na sześciu korzeniach.
-- Budka z kocimi uszami to jego głowa, słupki ma owinięte sizalem, w łapie pompon na linie, pod budką świeci serce, a na samej górze siedzi ptaszek w koronie.
-- Pierwsza postać (jeleń) i wspólne drobiazgi: Las5b.luau. Tutaj model, ataki, przemiana i ostatnia scena.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local D = { POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, KOR, KORJ, BL = PAL.tusz, PAL.papier, PAL.l5kora, PAL.l5koraj, PAL.blyskj
local KWI, FJ, ZIE = PAL.l5kwiat, PAL.fioletj, PAL.drzewo2
local KW = { KWI, FJ, ZIE, PAL.chaosj }
local g = Random.new()
D.SK = 2.4
-- obrazki rekwizytów liczy się raz (n = ile różnych klatek), a zawczasu robi to B.grzej z Las5b, żeby gra nie szarpnęła przy pierwszym użyciu
function D.pam(n, f) local m = {} return function(k) k %= n local s = m[k] if not s then s = f(k) m[k] = s end return s end end
local function kr(o, z, r, h, k) for _, q in { { 1, .55 }, { .55, 1 }, { .82, .82 } } do o:m(0, 0, z, q[1] * r, q[2] * r, h, k) end end
local function kepa(o, x, y, z, w, k) o:m(x, y, z, w, w * .72, w * .62, k) o:m(x, y, z + w * .06, w * .72, w, w * .5, k) o:m(x, y, z + w * .6, w * .55, w * .55, w * .16, k) end
-- belka od punktu A do B; oddaje układ, w którym z biegnie wzdłuż niej, i jej długość
local function belka(o, a, b, w, k)
	local x, y, z = b[1] - a[1], b[2] - a[2], b[3] - a[3] local l = max(.1, sqrt(x * x + y * y + z * z))
	local q = o:at(a[1] * .1, a[2] * .1, a[3] * .1, math.deg(math.atan2(x, -y)), 1, math.deg(math.acos(z / l)))
	if k then q:m(0, 0, 0, w, w, l, k) end
	return q, l
end
-- słupek owinięty sizalem: n zwojów
local function zwoje(q, od, l, w, n) for i = 0, n - 1 do local e = i % 2 == 0 and 0 or .4 q:m(0, 0, od + i * l / n, w + e, w + e, l / n + .05, i % 2 == 0 and PAL.kartonc or PAL.karton) end end
-- półka obita dywanikiem: r = szerokość, z frędzlami
local function polka(o, z, r, k, kc) kr(o, z, r, 1, PAL.wieko) kr(o, z + 1, r + .3, 1.2, k) kr(o, z + 2.2, r - 3, .4, kc) for i = 0, 7 do local a = i * pi / 4 + .4 o:m(cos(a) * r * .47, sin(a) * r * .47, z - .9, 1.2, 1.2, 1.1, i % 2 == 0 and kc or KWI) end end
local function pompon(o, x, y, z, k) local q = o:at(x * .1, y * .1, z * .1, 0, k or 1) q:m(0, 0, -3, 5, 5, 6, PAL.fiolet) q:m(0, 0, -2, 7, 5, 4, PAL.fiolet) q:m(0, 0, -2, 5, 7, 4, PAL.fiolet) q:m(0, 0, 2.6, 3.4, 3.4, .8, FJ) for i = 0, 3 do local a = i * pi / 2 + .5 q:m(cos(a) * 3.2, sin(a) * 3.2, -.6 + i % 2, 1.4, 1.4, 1.4, FJ) end end
local function ptak(o, x, y, z, m) -- ptaszek w koronie
	local w = o:at(x * .1, y * .1, z * .1)
	w:m(0, 0, 0, 2.8, 3.2, 2.6, PAL.niebj) w:m(0, -.6, 2.2, 2.4, 2.4, 2, PAL.niebj) w:m(0, -2, 2.8, .9, 1, .8, PAL.zloto) w:m(0, -.6, 4.2, 2, 2, .7, PAL.zloto)
	for q = -1, 1, 2 do w:m(q * .7, -1.9, 3.3, .5, .3, m and .3 or .7, INK) w:m(q * 1.5, .3, .6, .5, 2.2, 1.4, PAL.nieb) end for q = -1, 1 do w:m(q * .7, -1.3, 4.9, .5, .5, .8, PAL.zloto) end
end
local NOGI = { { 0, 0 }, { 60, 1 }, { 120, 0 }, { 180, 1 }, { 240, 0 }, { 300, 1 } } -- kąt korzenia i do której trójki należy
-- drapak. an: stoi 4, idzie 6, pac 2 (0 pompon w górze, 1 na ziemi), mlyn 1 (pompon w bok), nogi 2 (na zmianę podnosi trzy korzenie), lina 2 (0 rzuca, 1 ciągnie), rzuca 4 (0 trzyma karton nad głową, 1 rzucił, 2 trzyma woreczek kocimiętki, 3 rzucił), serce 2, ryczy 2, tuli 1, oglusz 2, rosnie 7 (0 samo serce ... 6 całość), pada 5 (jak rosnie, ale smutny)
function D.drapak(rot, an, f)
	local o = R.model(rot, D.SK)
	local bob, tul, bok, sk, n = 0, 0, 0, 0, 6
	local oczy, usta = 1, 0 -- oczy: 0 zamknięte, 1 zwykłe, 2 światło w całej budce, 3 wytrzeszczone
	local L, P = { { -13, -3, 12 }, { -15, -8, 17 } }, { { 13, -3, 13 }, { 14, -9, 19 } } -- łapy: łokieć i dłoń
	local kula = { 14.6, -10, 9 } -- gdzie wisi pompon
	local trz, wys = nil, 0 -- która trójka korzeni w górze i jak wysoko
	if an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] kula[1] += ({ 0, .8, 0, -.8 })[f + 1]
	elseif an == "idzie" then local a = f / 6 * 2 * pi bob = abs(cos(a)) * .8 bok = sin(a) * 3 tul = 4 kula = { 14.6 + sin(a) * 1.6, -10 + cos(a) * 2, 9.4 }
	elseif an == "pac" then if f == 0 then tul, sk = -7, -10 P = { { 14, 2, 22 }, { 12, 1, 33 } } kula = { 9, 7, 40 } usta = 1 else tul, sk, bob = 13, 8, -1 P = { { 12, -8, 17 }, { 6, -15, 13 } } kula = { 0, -22, 3 } end
	elseif an == "mlyn" then tul, sk = 4, 0 P = { { 10, -8, 15 }, { 5, -15, 15 } } kula = { 0, -25, 7 } L = { { -10, 7, 16 }, { -7, 14, 18 } } usta = 1
	elseif an == "nogi" then trz, wys = f, 7 bob = 1.4 bok = f == 0 and 3 or -3
	elseif an == "lina" then if f == 0 then tul = 10 L, P = { { -10, -9, 15 }, { -4, -17, 15 } }, { { 10, -9, 15 }, { 4, -17, 15 } } else tul, bob = -13, -1 L, P = { { -14, 3, 13 }, { -8, -6, 15 } }, { { 14, 3, 13 }, { 8, -6, 15 } } usta = 1 end kula = { 12, 8, 6 }
	elseif an == "rzuca" then
		if f % 2 == 0 then tul, usta = -9, 1 L, P = { { -15, -7, 21 }, { -7, -17, 27 } }, { { 15, -7, 21 }, { 7, -17, 27 } } else tul, usta, bob = 12, 2, -.8 L, P = { { -13, -10, 15 }, { -9, -19, 13 } }, { { 13, -10, 15 }, { 9, -19, 13 } } end
		kula = nil
	elseif an == "serce" then oczy, tul = 2, -4 L, P = { { -14, 0, 18 }, { -17, -5, 25 + f } }, { { 14, 0, 18 }, { 17, -5, 25 + f } } kula = { 17, -6, 16 }
	elseif an == "ryczy" then tul, usta = -9 - f * 2, 2 L, P = { { -14, 1, 20 }, { -16, -3, 29 + f * 2 } }, { { 14, 1, 20 }, { 16, -3, 29 + f * 2 } } kula = { 18, -2, 18 + f * 3 }
	elseif an == "tuli" then tul, usta = 9, 1 L, P = { { -15, -6, 17 }, { -15, -17, 19 } }, { { 15, -6, 17 }, { 15, -17, 19 } } kula = { 15, -18, 9 }
	elseif an == "oglusz" then bob, tul, bok, oczy = -4, 9, f * 6 - 3, 0 L, P = { { -12, -5, 9 }, { -13, -11, 4 } }, { { 12, -5, 9 }, { 13, -11, 4 } } kula = { 17, -14, 3.4 }
	elseif an == "rosnie" then n = f oczy = f < 6 and 0 or 3 kula = f >= 6 and kula or nil
	elseif an == "pada" then n = f oczy, tul, bok, kula = 0, 5, f % 2 * 6 - 3, nil end
	-- sześć korzeni jak u pająka
	for i, q in NOGI do
		local a = math.rad(q[1]) local c, s = cos(a), sin(a)
		local dy, z, ro = 0, 0, n == 0 and 9 or 13
		if an == "idzie" then local fz = f / 6 * 2 * pi + q[2] * pi dy, z = -cos(fz) * 3, max(0, sin(fz)) * 4 elseif trz == q[2] then z, ro = wys, 14.5 end
		local ko = { c * 8.4, s * 8.4 + dy * .5, 10.4 + bob * .5 + z * .8 - (n == 0 and 4 or 0) }
		belka(o, { c * 2, s * 2, 7 + bob - (n == 0 and 3 or 0) }, ko, 3, KOR) local st, l = belka(o, ko, { c * ro, s * ro + dy, z + .6 }, 2.6, KORJ)
		zwoje(st, l * .3, l * .4, 3, 3) o:m(c * ro, s * ro + dy, z, 3.6, 3.6, 1.6, KOR) o:m(ko[1], ko[2], ko[3] - 1, 3.2, 3.2, 2.4, KOR) if i % 2 == 0 then kepa(o, ko[1], ko[2], ko[3] + 1.2, 2.8, KW[i // 2]) end
	end
	-- pień, a w pęknięciu bije złote serce
	local b = o:at(0, 0, (8 + bob - (n == 0 and 4 or 0)) * .1, 0, 1, tul, bok)
	b:m(0, 0, -1, 8.4, 7, 8, KOR) b:m(0, 0, 0, 7, 8.6, 7, KOR) b:m(0, -4.3, .4, 5.4, .6, 5.6, INK)
	local gor = an == "serce" or an == "rosnie" and n < 6 or an == "pada" and n < 2
	for _, q in { { -1.1, 3.4, 2.4, 2.2 }, { 1.1, 3.4, 2.4, 2.2 }, { 0, 2.2, 3.2, 2.2 }, { 0, 1.2, 1.6, 1.4 } } do b:m(q[1], gor and -5 or -4.6, q[2], q[3] * (gor and 1.2 or 1), .8, q[4], gor and (f % 2 == 0 and BL or PAP) or PAL.swiatlo) end
	if gor then for i = 0, 4 do local a = -.2 + i * .85 b:m(cos(a) * 5.4, -5.2, 2.8 + sin(a) * 3.6, 1.1, .5, 1.1, PAL.zloto) end end
	local t = b:at(0, 0, 0, sk) -- wszystko od szerokiej półki w górę skręca się w pasie
	if n >= 1 then polka(t, 7, 20, PAL.fiolet, FJ) kepa(t, -7, -5, 9.4, 3, KWI) kepa(t, 7.4, 4, 9.4, 3.4, ZIE) end
	if n >= 2 then zwoje(t, 8, 3, 6, 3)
		-- budka: kocia głowa z wejściem zamiast pyska
		t:m(0, 0, 10.4, 14, 11.6, 10, PAL.krem) t:m(0, 0, 11.6, 14.8, 10.4, 7.4, PAL.krem) t:m(0, 0, 20.2, 12.4, 10.2, 1.2, PAL.fiolet) t:m(0, 0, 9.8, 14.8, 12.4, 1.2, PAL.wieko)
		for q = -1, 1, 2 do t:m(q * 5, -3.4, 20.4, 5.2, 3, 2.6, PAL.krem) t:m(q * 5.6, -3.4, 23, 3.8, 2.8, 2, PAL.krem) t:m(q * 6.2, -3.4, 25, 2.2, 2.4, 1.8, PAL.krem) t:m(q * 5.4, -5.1, 20.9, 2.8, .5, 2.6, KWI) t:m(q * 5.8, -5, 23.5, 1.5, .5, 1.4, KWI) for w = 0, 1 do t:m(q * 7.8, -4.6, 13.4 + w * 1.8, 3.4, .5, .6, KOR) end end
		local wn = oczy == 2 and (f % 2 == 0 and BL or PAP) or INK
		t:m(0, -5.9, 11.4, 9.6, .5, 6.6, wn) t:m(0, -5.9, 11.8, 11, .5, 5, wn) t:m(0, -5.9, 17.6, 7, .5, 1, wn)
		if oczy == 2 then for q = -1, 1, 2 do t:m(q * 2.6, -6.3, 14.6, 2.2, .4, 2.2, INK) end t:m(0, -6.3, 12.2, 3, .4, 1.2, INK)
		else
			for q = -1, 1, 2 do
				if oczy == 0 then t:m(q * 2.6, -6.3, 14.8, 2.8, .4, .7, PAL.zloto) else local h = oczy == 3 and 3.4 or 2.6 t:m(q * 2.6, -6.3, 14.2, oczy == 3 and 3 or 2.8, .4, h, oczy == 3 and PAP or PAL.zloto) t:m(q * 2.4, -6.6, 14.4, oczy == 3 and 1.2 or .8, .4, h - .5, INK) end
				if oczy == 1 then t:at(q * .27, -.64, 1.7, 0, 1, 0, q * -20):m(0, 0, 0, 3.8, .9, .9, KORJ) end
			end
			for i = -1, 1, 2 do t:m(i * (usta > 0 and 2.4 or 1.4), -6.3, 11.4, 1.1, .4, usta > 0 and 2 or 1.2, PAP) if usta > 1 then t:m(i * .9, -6.3, 11.4, 1, .4, 1.3, PAP) end end
		end
	end
	if n >= 3 then zwoje(t, 21, 7, 5, 5) end
	if n >= 4 then -- średnia półka wystaje w bok, a z niej zwisa hamak
		local h = t:at(-.42, .34, 0) polka(h, 24.6, 11, KWI, PAP) h:m(-2.4, -1.6, 27, 3.4, 2.6, 1.6, PAL.niebj) for q = -1, 1, 2 do h:m(q * 3.4, 3.6, 20, .5, .5, 5, INK) end h:m(0, 3.6, 19, 8, 4, 1.4, FJ)
	end
	if n >= 5 then
		polka(t, 28, 13, PAL.fiolet, FJ) kr(t, 30.2, 10.4, 1.6, PAL.fioletc) kr(t, 31, 7, 1, PAL.krem)
		-- korona z gałęzi w kwiatach
		for q = -1, 1, 2 do
			local r, l = belka(t, { q * 4.6, 2, 30 }, { q * 10, 2.4, 37 }, 1.9, KORJ) belka(t, { q * 7.4, 2.2, 33.6 }, { q * 6.4, 1.6, 39 }, 1.5, KOR) belka(t, { q * 8.4, 2.2, 35 }, { q * 14, .6, 36.4 }, 1.5, KOR)
			kepa(t, q * 10.4, 2.4, 36.4, 5.2, KWI) kepa(t, q * 6.2, 1.6, 38, 4, q > 0 and FJ or PAL.chaosj) kepa(t, q * 14, .6, 35.4, 4.4, q > 0 and PAL.chaosj or ZIE) kepa(t, q * 8, 3.4, 33.4, 3.2, ZIE)
		end
	end
	if n >= 6 then ptak(t, 0, 0, 32 + (an == "stoi" and f % 2 * .5 or 0), oczy == 0) end
	if an == "rzuca" and f == 0 then t:m(0, -19, 18, 11, 9, 8, PAL.karton) t:m(0, -19, 20.6, 11.4, 9.4, 1.4, PAL.kartonc) t:m(0, -19, 26, 9.6, 7.6, .6, INK) for q = -1, 1, 2 do t:at(q * .55, -1.9, 2.6, 0, 1, 0, q * 40):m(0, 0, 0, .9, 8.6, 4, PAL.karton) end
	elseif an == "rzuca" and f == 2 then t:m(0, -18.4, 18, 7.4, 6.4, 6, PAL.krem) t:m(0, -18.4, 18, 6, 7.6, 5.4, PAL.krem) t:m(0, -18.4, 24, 4, 4, 1.2, KWI) t:m(0, -18.4, 25.2, 6, 5.4, 2, ZIE) t:m(0, -22.4, 19.6, 3, .5, 2.6, PAL.zielj) end
	-- łapy: słupki z sizalu, lewa kończy się poduszką z pazurami, na prawej wisi pompon
	if n >= 6 then
		for q = -1, 1, 2 do
			local r = q < 0 and L or P local a, e, k = { q * 6.6, -.6, 8.6 }, r[1], r[2] e = { e[1], e[2], e[3] - 7 } k = { k[1], k[2], k[3] - 8 }
			belka(t, a, e, 3, KOR) local s, l = belka(t, e, k, 2.8, KORJ) zwoje(s, l * .15, l * .7, 3.6, 4) t:m(e[1], e[2], e[3] - 1.6, 3.6, 3.6, 3.4, KOR) kepa(t, e[1], e[2], e[3] + 1.4, 2.8, q < 0 and KWI or ZIE)
			t:m(k[1], k[2], k[3] - 2, 5, 5, 4.4, PAL.krem) t:m(k[1], k[2] - 2.6, k[3] - 1.4, 2, .5, 1.6, KWI) for i = -1, 1 do t:m(k[1] + i * 1.5, k[2] - 2.6, k[3] + 1, 1, .8, 1.2, KWI) end
			if q > 0 and kula then belka(t, k, { kula[1], kula[2], kula[3] - 6 }, .7, PAL.kartonc) pompon(t, kula[1], kula[2], kula[3] - 8, 1.05) end
		end
	end
	if an == "oglusz" then for i = 0, 3 do local a = i * pi / 2 + f * .5 o:m(cos(a) * 9, -4 + sin(a) * 9, 33 + i % 2 * 1.4, 1.8, 1.8, 1.8, i % 2 == 0 and PAL.zloto or BL) end end
	return R.duszek(o, { prog = .8 })
end
-- ostatni obrazek: w miejscu króla wyrasta kwitnące drzewo ze śpiącą, uśmiechniętą buzią. f: 0 pęd, 1 drzewko, 2 większe, 3 całe, 4 całe z ptaszkiem, 5 lekko się kołysze
function D.kwiat(f)
	local e = ({ .34, .58, .82, 1, 1, 1 })[f + 1]
	local o = R.model(45, 2.5 * e) local bu = f == 5 and 2 or 0
	for i = 0, 6 do local a = i * .9 + .2 o:at(cos(a) * .55, sin(a) * .55, 0, i * 51):m(0, 0, 0, 7, 3, 1.8 + i % 2, KOR) if f > 1 then local c, s = cos(a + .4) * 10, sin(a + .4) * 10 o:m(c, s, 0, 2.4, 2.4, 1, ZIE) o:m(c, s, 1, 1.6, 1.6, .8, KW[i % 4 + 1]) end end
	o:m(0, 0, 0, 10, 8.6, 15, KOR) o:m(0, 0, 0, 8.4, 10.2, 13.6, KOR) for i = 0, 2 do o:m(-3 + i * 3, -5.2, 1 + i % 2, 1, .5, 3, KORJ) end
	local t = o:at(0, 0, 1.3, 0, 1, 0, bu) t:m(0, 0, 0, 8, 7.6, 7, KOR)
	-- buzia: zamknięte oczy, uśmiech, rumieńce, pod nią serce, już spokojne
	if f > 0 then for q = -1, 1, 2 do o:m(q * 2.6, -5.3, 10, 2.8, .5, .7, INK) o:m(q * 3.8, -5.3, 10.6, .7, .5, .7, INK) o:m(q * 1.4, -5.3, 10.6, .7, .5, .7, INK) o:m(q * 3.6, -5.3, 8.2, 1.7, .5, 1, PAL.chaosj) o:m(q * 1.7, -5.3, 7.4, .8, .5, .8, INK) end o:m(0, -5.3, 6.8, 2.8, .5, .7, INK) end
	if f > 2 then for _, q in { { -.8, 4.2, 1.7, 1.5 }, { .8, 4.2, 1.7, 1.5 }, { 0, 3.4, 2.2, 1.4 }, { 0, 2.8, 1, .8 } } do o:m(q[1], -5.5, q[2], q[3], .6, q[4], PAL.swiatlo) end end
	for i, q in { { 0, 2, 5, 13, KWI }, { -8, 0, 4, 9.4, FJ }, { 8.4, 0, 4.4, 9.4, KWI }, { -4.6, -6, 5, 8.4, PAL.chaosj }, { 5, -6, 4.6, 8, FJ }, { 0, 0, 11, 11, KWI }, { -7, 2, 10, 7.6, PAL.chaosj }, { 7, 3, 10.6, 7.6, KWI }, { -11.6, -2, 3, 5.4, ZIE }, { 12, -2.4, 3.4, 5, ZIE }, { 1, -7.6, 9.4, 5, KWI }, { 0, 0, 17, 7, PAL.chaosj } } do kepa(t, q[1], q[2], q[3], q[4], q[5]) end
	if f > 1 then local l = t:at(-.86, -.3, .2) l:m(0, 0, -5, .5, .5, 6, INK) pompon(l, 0, 0, -7, .55) end
	if f > 3 then kr(t:at(0, 0, 2.18), 0, 6.4, 1.2, PAL.fiolet) ptak(t, 0, 0, 22.8, true) end
	return R.duszek(o, { prog = .7 })
end

-- ---------- pociski ----------
-- kłębek włóczki toczy się i odbija od skał; półka leci jak talerz; zwój sizalu leży tam, gdzie spadła lina; pąk, który zaraz strzeli płatkami
function D.POC.l5klebek(f) local o = R.model(45, 2.1) local b = o:at(0, 0, .56, f * 45, 1, f * 45) b:m(0, 0, -5, 7, 7, 10, KWI) b:m(0, 0, -3.6, 10, 7, 7.2, KWI) b:m(0, 0, -3.6, 7, 10, 7.2, KWI) for i = -1, 1 do b:m(i * 2.2, 0, -5.3, .9, 7.6, 10.6, PAL.chaos) b:m(0, i * 2.4, -3, 10.5, .9, 6, PAL.chaos) end return R.duszek(o, { prog = .5 }) end
function D.POC.l5polka(f) local o = R.model(f * 45, 2.4) local b = o:at(0, 0, .3, 0, 1, f % 2 * 10 - 5, 6) kr(b, 0, 11, 1.2, PAL.wieko) kr(b, 1.2, 11.4, 1.4, f % 2 == 0 and KWI or PAL.fiolet) kr(b, 2.6, 7, .5, PAP) for i = 0, 5 do local a = i * pi / 3 b:m(cos(a) * 5.4, sin(a) * 5.4, -.6, 1.4, 1.4, 1, FJ) end return R.duszek(o, { prog = .5 }) end
function D.POC.l5zwoj(f) local o = R.model(20, 1.7) kr(o, 0, 8, 1.4, PAL.kartonc) kr(o, 1.4, 7, 1.4, PAL.karton) kr(o, 2.8, 3, .4, INK) o:at(.5, .1, 0, 30):m(0, 0, 0, 6, 1.4, 1.2, PAL.karton) return R.duszek(o, { prog = .45 }) end
function D.POC.l5pak(f)
	local o = R.model(45, 1.8) o:m(0, 0, 0, 1.4, 1.4, 5, PAL.drzewo4) for q = -1, 1, 2 do o:at(q * .1, 0, .1, 0, 1, 0, q * 50):m(0, 0, 0, 1.6, 2, 3.6, ZIE) end
	if f == 0 then o:m(0, 0, 4.6, 3.6, 3.6, 4, KWI) o:m(0, 0, 8.4, 2, 2, 1.4, PAL.chaosj) else for i = 0, 5 do local a = i * pi / 3 o:m(cos(a) * 3, sin(a) * 3, 5, 3, 3, 1.6, i % 2 == 0 and KWI or PAL.chaosj) end o:m(0, 0, 5.4, 3, 3, 2.4, PAL.zloto) end
	return R.duszek(o, { prog = .45 })
end
-- karton z dziurą z jednej strony; numer w nazwie = kierunek dziury co 45 stopni, ten sam kierunek pokazuje strzałka na klapach. f: 1 = w dziurze świecą oczy
local function pudlo(r)
	return D.pam(2, function(f)
		local o = R.model(r * 45 + (f == 1 and 4 or 0), 2.1)
		o:m(0, 0, 0, 13, 12, 10.6, PAL.karton) o:m(0, 0, 3.4, 13.4, 12.4, 1.2, PAL.kartonc) for q = -1, 1, 2 do o:m(q * 6.3, -5.8, 0, 1, 1, 10.7, PAL.kartonc) o:m(q * 6.3, 5.8, 0, 1, 1, 10.7, PAL.kartonc) end
		o:m(0, -6.1, 1.6, 7.4, .6, 5.6, INK) o:m(0, -6.1, 1, 5.4, .6, 7, INK) for q = -1, 1, 2 do o:m(q * 4.6, -6.2, 6.6, 1.6, .5, .9, PAL.krem) if f == 1 then o:m(q * 1.7, -6.5, 4, 1.9, .5, 1.9, PAL.blyskj) o:m(q * 1.6, -6.8, 4.1, .7, .4, 1.6, INK) end end
		-- klapy i różowa strzałka z łapką
		o:m(0, 0, 10.6, 13, 12, .7, PAL.karton) o:m(0, 0, 11.3, .6, 12, .2, PAL.kartonc) o:m(0, 1.6, 11.3, 2.4, 6, .7, KWI) for i = 0, 3 do o:m(0, -1.4 - i * 1.1, 11.3, 7.4 - i * 2, 1.2, .7, KWI) end
		o:at(0, -.6, 1.06, 0, 1, 30):m(0, -1.6, 0, 11, 3.6, .7, PAL.karton)
		return R.duszek(o, { prog = .45 })
	end)
end
-- wielka łapa, która wyskakuje z dziury w kartonie i pacą
local function lapa(r)
	return D.pam(1, function()
		local o = R.model(r * 45, 2.1)
		for i = 0, 5 do o:m(0, -7.4 - i * 2.8, 1.6 + (i % 2) * .2, 5.4 + i * .16, 3, 5, i % 2 == 0 and PAL.krem or PAP) end
		o:m(0, -25, 1, 9.4, 6.6, 6.2, PAL.krem) o:m(0, -25, 1.6, 7.6, 8.6, 5, PAL.krem) o:m(0, -26, 7, 3.4, 3, .7, KWI)
		for i = -1, 1 do o:m(i * 3, -29.4 + abs(i) * .8, 1, 2.9, 3, 4.4, PAL.krem) o:m(i * 3, -29 + abs(i) * .8, 5.3, 1.5, 1.6, .6, KWI) o:m(i * 3, -31.6 + abs(i) * .8, 1.4, 1, 1.8, 1.4, INK) end
		for i = 0, 5 do local a = i * pi / 5 + pi o:m(cos(a) * 7, -26 + sin(a) * 6, 0, 2, 2, 1 + i % 2 * 1.4, i % 2 == 0 and PAL.l5sciol or PAL.krem) end
		return R.duszek(o, { prog = .5 })
	end)
end
D.GRP = { l5worek = 8, l5chmura = 3 } -- co policzyć zawczasu: nazwa = ile klatek
for r = 0, 7 do D.POC["l5pud" .. r], D.POC["l5lap" .. r] = pudlo(r), lapa(r) D.GRP["l5pud" .. r], D.GRP["l5lap" .. r] = 2, 1 end
-- woreczek kocimiętki w locie i chmura, która z niego zostaje: kłęby dookoła, środek pusty, żeby było widać kotka; f = 0..2 kłębi się
D.POC.l5worek = D.pam(8, function(f) local o = R.model(45, 1.8) local b = o:at(0, 0, .5, f * 45, 1, f * 45) b:m(0, 0, -3, 7, 6, 6, PAL.krem) b:m(0, 0, -3, 5.6, 7.2, 5.4, PAL.krem) b:m(0, 0, 3, 3.6, 3.6, 1.2, KWI) b:m(0, 0, 4.2, 5.4, 4.8, 2, ZIE) b:m(0, -3.8, -1.4, 3, .5, 2.6, PAL.zielj) return R.duszek(o, { prog = .45 }) end)
D.POC.l5chmura = D.pam(3, function(f)
	local o = R.model(45, 2.2)
	for i = 0, 8 do local a = i * 2 * pi / 9 + f * .12 local r, w = 9.6 + (i + f) % 3 * .7, 5.4 + (i * 5 + f * 2) % 4 * .7 kepa(o, cos(a) * r, sin(a) * r, .3 + (i + f) % 3 * .9, w, ({ PAL.zielj, ZIE, PAL.zielj, PAP })[(i + f) % 4 + 1]) end
	for i = 0, 4 do local a = i * 1.26 + f * .5 local q = o:at(cos(a) * .62, sin(a) * .62, .7 + (i + f) % 3 * .5, i * 80 + f * 40, 1, 24) q:m(0, 0, 0, 2.4, 3.6, .6, PAL.ziel) q:m(0, 0, .5, .6, 3.6, .3, PAL.zielj) end
	return R.duszek(o, { prog = .5, cien = false })
end)

-- ---------- walka ----------
D.STANY = { "l5pacnij", "l5nogi", "l5mlyn", "l5klebki", "l5lina", "l5pudla", "l5uscisk", "l5tuli", "l5mieta", "l5laka", "l5oglusz", "l5rosnie", "l5koniec" }
local PAC = { { .75, .55, 2.5 }, { 1.2, .4, 2.5 }, { 2.3, .7, 3.4 } } -- uderzenia pomponem: chwila, ile wcześniej widać koło, promień; trzecie każe na siebie czekać
local MLYN, KROK = .85, .15 -- kiedy pompon rusza w koło i ile sekund trwa ósma część obrotu
local PUD = { { 4, .74, .66, 4 }, { 5, .52, .54, 7 } } -- kartony: ile spada, co ile sekund paca kolejna łapa, ile wcześniej widać jej pas, ile pacnięć razem
-- serce na łące (w klockach, na ekranie stoi prosto): 16 pąków na obrysie i 9 w środku
local SERCE = { {}, {} }
do
	local function pkt(t, k) return 16 * sin(t) ^ 3 * k, (13 * cos(t) - 5 * cos(2 * t) - 2 * cos(3 * t) - cos(4 * t) + 2) * k end
	local dl, lx, ly = {}, pkt(0, .62) local suma = 0
	for i = 1, 240 do local x, y = pkt(i / 240 * 2 * pi, .62) suma += sqrt((x - lx) ^ 2 + (y - ly) ^ 2) dl[i] = suma lx, ly = x, y end
	local n = 0 for i = 1, 240 do if dl[i] >= suma * n / 16 and n < 16 then n += 1 local x, y = pkt((i - 1) / 240 * 2 * pi, .62) SERCE[1][n] = { x, y } end end
	for _, q in { { -5, 5.6 }, { 5, 5.6 }, { -5.6, 1.6 }, { 0, 3 }, { 5.6, 1.6 }, { -2.8, -1.4 }, { 2.8, -1.4 }, { 0, -5 }, { 0, .2 } } do table.insert(SERCE[2], q) end
	for _, l in SERCE do for _, q in l do q[1], q[2] = (q[1] - q[2]) * .7071, (q[1] + q[2]) * .7071 end end -- z ekranu na ziemię
end
function D.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.los, N.sypnij
	local function sila(w, a, b) return N.sila(w, a, b) * (w.fazaB == 2 and 1.8 or 1.65) end
	local cROZ, cSIZ, cMIE = R.u32(R.hx(PAL.chaos)), R.u32(R.hx(PAL.kartonc)), R.u32(R.hx(PAL.zielj))
	local ODL, SIZ = { KWI, FJ, PAL.chaosj, PAL.zloto }, { PAL.karton, PAL.kartonc, PAL.krem }
	local function pyl(x, y, ro, n, v, k) sypnij(x, y, ro, n, k or ODL, v) end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0, sek = {} } w.wol = q end return q end
	local function wolny(w, odp) w.bum = nil nowyStan(w, "stoi") w.odp = odp or (w.fazaB == 2 and .3 or .5) end
	local function okno(w, dl) w.bum = nil mozg(w).okno = dl nowyStan(w, "l5oglusz") end
	local function nast(w) w.bum = nil local s = table.remove(mozg(w).sek, 1) if s then nowyStan(w, s) else wolny(w) end end
	local function przed(w, r, bok) local x, y = G.kier(w.rot + (bok or 0)) return w.x + x * r, w.y + y * r end
	local S = {} -- S[stan](w, dt, dx, dy, d, q, zly)
	function S.l5oglusz(w, dt, dx, dy, d, q) if w.t > (q.okno or 1.5) then nast(w) end end
	-- pompon na linie, jak wędka dla kota: pac, pac i... PAC. Spada zawsze w to samo miejsce przed drapakiem, więc przy samym pniu jest bezpiecznie
	function S.l5pacnij(w, dt, dx, dy, d, q)
		if not w.bum then w.bum, q.ile = true, 0 end
		local p = PAC[q.ile + 1]
		if p and w.t < p[1] - p[2] then obrot(w, G.cel(w, dx, dy), 420 * dt)
		elseif p then
			q.ile += 1 local X, Y = przed(w, 5.6) local duzy = q.ile == 3
			Be.strefa(X, Y, p[3], p[2], duzy and sila(w, 31, 37) or sila(w, 17, 22), w, function(x, y) pyl(x, y, p[3] * .7, duzy and 26 or 9, duzy and 8 or 5, { PAL.fiolet, FJ, KORJ }) G.wstrzas(duzy and 7 or 2.5) G.dzwiek(duzy and "wielkie" or "uderzenie", duzy and 1 or .7, duzy and 1.1 or 1.4) end)
		end
		if w.t > 3.15 then nast(w) end
	end
	-- korzenie dźgają ziemię dookoła pnia: raz jedna trójka, raz druga. Bezpiecznie jest między nimi albo dalej
	function S.l5nogi(w, dt, dx, dy, d, q, zly)
		if not w.bum then w.bum, q.ile = true, 0 end
		local n = zly and 4 or 3
		if q.ile < n and w.t > .1 + q.ile * .55 then
			local a0 = w.rot + (q.ile % 2 == 0 and -30 or 30) q.ile += 1
			for i = 0, 2 do local x, y = G.kier(a0 + i * 120) Be.strefa(w.x + x * 3.4, w.y + y * 3.4, 2, .52, sila(w, 16, 21), w, function(X, Y) pyl(X, Y, 1.2, 6, 5, { KOR, KORJ, PAL.l5sciol }) if i == 0 then G.wstrzas(3) G.dzwiek("drewno", 1, .6) end end) end
		end
		if w.t > .1 + n * .55 + .3 then nast(w) end
	end
	-- cały drapak wiruje, a pompon zatacza koło: trzeba wejść pod półki, odskoczyć albo przeturlać się pod liną. Wściekły zawraca
	function S.l5mlyn(w, dt, dx, dy, d, q, zly)
		if not w.bum then
			w.bum, q.str = true, g:NextInteger(0, 1) * 2 - 1 q.kat = G.cel(w, dx, dy) - q.str * 70 q.ile = 0
			G.dzwiek("drewno", 1, .5)
		end
		local n = zly and 18 or 11
		while q.ile < n and w.t > q.ile * KROK do
			local i = q.ile q.ile += 1
			local kr_ = i < 11 and i or 20 - i -- po pełnym kole wraca tą samą drogą
			Be.stozek(w.x, w.y, q.kat + q.str * kr_ * 45, 24, 8.8, MLYN + (i >= 11 and .5 or 0), sila(w, 21, 26), w, function(x, y) local a, b = G.kier(q.kat + q.str * kr_ * 45) pyl(x + a * 6.4, y + b * 6.4, .8, 3, 5) if i % 2 == 0 then G.dzwiek("przewrot", .7, 1.1) end end, { od = 3.7 })
		end
		local e = (w.t - MLYN) / KROK
		if e < 0 then obrot(w, q.kat, 500 * dt) elseif e < 10.5 then w.rot = q.kat + q.str * e * 45 elseif zly then e = max(10, e - .5 / KROK) w.rot = q.kat + q.str * (e < 11 and 10 or 20 - min(e, 17)) * 45 end
		if w.t > MLYN + n * KROK + (zly and .8 or .3) then nast(w) end
	end
	-- trzy kłębki włóczki odbijają się po polanie, a on w tym czasie walczy dalej
	function S.l5klebki(w, dt, dx, dy, d, q, zly)
		q.ile = w.bum and q.ile or 0 w.bum = true obrot(w, G.cel(w, dx, dy), 200 * dt)
		if q.ile < 3 and w.t > .6 + q.ile * .3 then
			q.ile += 1 local a = G.cel(w, dx, dy) + ({ 0, 50, -50 })[q.ile] local x, y = G.kier(a) local X, Y = G.wolne(w.x + x * 2.8, w.y + y * 2.8)
			table.insert(poc, { typ = "l5klebek", x = X, y = Y, z = 0, vx = x * 8, vy = y * 8, t = 0, dl = zly and 9 or 7, dmg = sila(w, 15, 19), kto = w, odb = true, r = 1.4 }) G.dzwiek("rzut", 1, .6) pyl(X, Y, 1, 6, 4)
		end
		if w.t > 1.8 then wolny(w, .1) end
	end
	-- odwija z siebie sizal: trzy liny w stronę kotka, lepią się do futra. Potem szarpie wszystko do siebie i zatrzaskuje się półkami
	function S.l5lina(w, dt, dx, dy, d, q, zly)
		q.ile = w.bum and q.ile or 0 w.bum = true
		if w.t < 1.7 then obrot(w, G.cel(w, dx, dy), 260 * dt) end
		if q.ile < 3 and w.t > .35 + q.ile * .5 then
			q.ile += 1 local rot = w.rot
			Be.pas(w.x, w.y, rot, 17, .95, .55, sila(w, 14, 18), w, function(x, y) local a, b = G.kier(rot) for i = 1, 4 do local X, Y = x + a * i * 3.8, y + b * i * 3.8 if not G.wysokie(X, Y) then table.insert(poc, { typ = "l5zwoj", x = X, y = Y, z = 0, t = 0, dl = 1.7, stoi = true, fr = function() return 0 end }) pyl(X, Y, .6, 3, 4, SIZ) end end G.dzwiek("rzut", .9, .7) end, { od = 2.4, kolor = cSIZ, ef = "lep" })
		end
		if q.ile == 3 and w.t > 2.2 then
			q.ile = 4 Be.ciag(w.x, w.y, 24, 6.4, 1.15, w) G.dzwiek("zryw", 1, .5)
			Be.strefa(w.x, w.y, 5, 1.3, sila(w, 32, 38), w, function(x, y) G.wstrzas(8) G.dzwiek("wielkie", 1, .8) G.dzwiek("drewno", 1, .5) pyl(x, y, 3.4, 30, 8, SIZ) end)
		end
		if w.t > 3.75 then okno(w, zly and 1.4 or 1.8) end
	end
	-- KARTONY: spadają dookoła kotka, każdy ma dziurę z jednej strony (pokazuje ją też strzałka na klapach). Potem z każdego po kolei wyskakuje łapa i pacą w tę stronę
	function S.l5pudla(w, dt, dx, dy, d, q, zly)
		local P = PUD[zly and 2 or 1]
		if not w.bum then w.bum, q.ile, q.pud = true, 0, nil end
		if w.t < .4 then obrot(w, G.cel(w, dx, dy), 300 * dt)
		elseif not q.pud then
			q.pud = {} G.dzwiek("rzut", 1, .6)
			local a0, X0, Y0 = los(0, 2 * pi), kot.x, kot.y
			for i = 1, P[1] do
				local a = a0 + i * 2 * pi / P[1] local X, Y = G.wolne(X0 + cos(a) * 4.7, Y0 + sin(a) * 4.7) local dl = .8 + i * .12
				local r = floor(G.kat(X0 - X, Y0 - Y) / 45 + .5 + g:NextInteger(-1, 1) * .5) % 8 -- dziura mniej więcej w stronę kotka
				q.pud[i] = { X, Y, r }
				table.insert(poc, { typ = "l5pud" .. r, x = X, y = Y, z = 15, X0 = X, Y0 = Y, X = X, Y = Y, t = 0, dl = dl, spad = 15, kto = w })
				local stoi = .8 + P[1] * .12 - dl + .3 + P[4] * P[2] + P[3] + .25 -- wszystkie znikają razem, po ostatniej łapie
				Be.strefa(X, Y, 1.7, dl, sila(w, 17, 22), w, function(x, y)
					G.wstrzas(2.5) G.dzwiek("karton", 1, .8) pyl(x, y, 1.2, 8, 5, { PAL.karton, PAL.kartonc, PAL.krem })
					table.insert(poc, { typ = "l5pud" .. r, x = x, y = y, z = 0, t = 0, dl = stoi, stoi = true, kto = w, fr = function(p) return p.kiwa and p.t < p.kiwa and floor(p.t * 14) % 2 or 0 end }) q.pud[i][4] = poc[#poc]
				end)
			end
		else
			local n, od = q.ile, .4 + .8 + P[1] * .12 + .3
			if n < P[4] and w.t > od + n * P[2] then
				q.ile += 1 local k = q.pud[n % P[1] + 1] local X, Y, r = k[1], k[2], k[3] local x, y = G.kier(r * 45)
				if k[4] then k[4].kiwa = k[4].t + P[3] end
				Be.pas(X, Y, r * 45, 6.9, 1.35, P[3], sila(w, 20, 25), w, function()
					table.insert(poc, { typ = "l5lap" .. r, x = X, y = Y, z = 0, t = 0, dl = .3, stoi = true, kto = w, fr = function() return 0 end })
					G.wstrzas(2.5) G.dzwiek("przewrot", .8, 1.3) G.dzwiek("uderzenie", .8, 1.3) pyl(X + x * 5.6, Y + y * 5.6, 1, 9, 6, { PAL.l5sciol, PAL.krem, PAL.kartonc })
				end, { od = 1.3 })
			end
			obrot(w, G.cel(w, dx, dy), 140 * dt)
			if w.t > od + P[4] * P[2] + P[3] + .3 then q.pud = nil okno(w, 1.3) end
		end
	end
	-- Król chce się przytulić: rozkłada łapy i biegnie. Kto się przeturla, ma czas na bicie
	function S.l5uscisk(w, dt, dx, dy, d, q)
		if w.t < .75 then obrot(w, G.cel(w, dx, dy), 320 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 19, 3, .45, 0, w, nil, { kolor = cROZ }) end
		if w.t > 1.2 then w.bum = nil nowyStan(w, "l5tuli") q.sx, q.sy = G.kier(w.rot) q.traf = false G.dzwiek("przewrot", 1, .6) end
	end
	function S.l5tuli(w, dt, dx, dy, d, q, zly)
		G.rusz(w, q.sx * 26 * dt, q.sy * 26 * dt) w.faza += dt * 18
		if not q.traf and d < w.r + 1.7 then q.traf = true G.boli(sila(w, 33, 39), q.sx, q.sy, 18, w, "oglusz") pyl(kot.x, kot.y, 1, 16, 6) end
		if w.t > .68 then
			q.ile = (q.ile or 1) - 1
			if q.ile > 0 and not q.traf then w.bum = nil nowyStan(w, "l5uscisk") w.t = .2 else q.ile = nil okno(w, q.traf and 1 or 2.4) end
		end
	end
	-- KOCIMIĘTKA: rzuca woreczki, a z każdego zostaje zielona chmura. Kto w nią wejdzie, przez chwilę chodzi na odwrót. Chmury leżą, a on walczy dalej
	function S.l5mieta(w, dt, dx, dy, d, q, zly)
		if w.t < .45 then obrot(w, G.cel(w, dx, dy), 300 * dt)
		elseif not w.bum then
			w.bum = true G.dzwiek("rzut", 1, .8) local n, a0 = zly and 5 or 4, los(0, 2 * pi)
			for i = 1, n do
				local a, r = a0 + i * 2 * pi / (n - 1), i == 1 and 0 or los(5, 6.5) local X, Y = G.wolne(kot.x + G.zx(w, i == 1 and .65 or 0) + cos(a) * r, kot.y + G.zy(w, i == 1 and .65 or 0) + sin(a) * r) local dl = .85 + i * .1 local x, y = przed(w, 2)
				table.insert(poc, { typ = "l5worek", x = x, y = y, z = 5, X0 = x, Y0 = y, X = X, Y = Y, t = 0, dl = dl, kto = w })
				Be.strefa(X, Y, 2.6, dl, sila(w, 8, 11), w, function(u, v)
					G.dzwiek("mikstura", .7, .8) pyl(u, v, 1.8, 10, 5, { PAL.zielj, ZIE, PAL.ziel })
					local k = Be.kaluza(u, v, 2.7, 6.5, { dmg = sila(w, 3, 4), ef = "mieta", kolor = cMIE }) k.kto = w
					table.insert(poc, { typ = "l5chmura", x = u, y = v, z = 0, t = 0, dl = 6.4, stoi = true, kto = w, fr = function(p) return floor(p.t * 2.5) % 3 end })
				end, cMIE, "mieta")
			end
		end
		if w.t > 1.5 then wolny(w, .2) end
	end
	-- ŁĄKA SERCE: pąki wyrastają w kształcie serca. Najpierw strzela obrys (wtedy bezpiecznie jest w środku), potem środek (wtedy trzeba wybiec). Wściekły na koniec strzela obrysem jeszcze raz
	function S.l5laka(w, dt, dx, dy, d, q, zly)
		local od, co = zly and 1.45 or 1.75, zly and 1 or 1.2 -- kiedy strzela obrys i ile później następna część
		if not w.bum then
			w.bum, q.ile = true, 0 local X, Y = kot.x - w.dx, kot.y - w.dy local e = sqrt(X * X + Y * Y) if e > 6 then X, Y = X / e * 6, Y / e * 6 end q.lx, q.ly = w.dx + X, w.dy + Y
		end
		obrot(w, G.cel(w, dx, dy), 120 * dt)
		local n = zly and 3 or 2
		if q.ile < n and w.t > .2 + (q.ile > 0 and od + (q.ile - 1) * co - .3 or 0) then
			q.ile += 1 local k = q.ile local dl = k == 1 and od or co + .3
			for i, p in SERCE[k == 2 and 2 or 1] do
				local X, Y = q.lx + p[1], q.ly + p[2]
				if not G.wysokie(X, Y) then
					local T = dl + (k ~= 2 and i * .02 or 0)
					table.insert(poc, { typ = "l5pak", x = X, y = Y, z = 0, t = 0, dl = T + .05, stoi = true, fr = function(b) return b.t > T - .25 and 1 or 0 end })
					Be.strefa(X, Y, k == 2 and 2.6 or 1.9, T, sila(w, 22, 27), w, function(u, v) pyl(u, v, 1.6, 8, 7) if i % 4 == 0 then G.dzwiek("pyk", .9, k == 2 and .7 or 1 + i * .03) G.wstrzas(k == 2 and 5 or 2.5) end end, k ~= 2 and cROZ or nil)
				end
			end
			G.dzwiek("g_liscie", .7, 1.2)
		end
		if w.t > .2 + od + (n - 1) * co + .4 then okno(w, 1.3) end
	end
	-- popisowe ataki po kolei; pierwszy raz zawsze w tej samej kolejności, żeby dało się ich nauczyć
	local POPIS = { "l5pudla", "l5klebki", "l5uscisk", "l5laka", "l5lina", "l5mieta" }
	local SERIE = { { { "l5pacnij" }, { "l5mlyn" }, { "l5nogi", "l5pacnij" } }, { { "l5nogi", "l5pacnij" }, { "l5mlyn", "l5nogi" }, { "l5pacnij", "l5mlyn" } } }
	return function(w, dt, dx, dy, d, gon)
		w.t += dt
		local q = mozg(w)
		w.fazaB = w.hp < w.mhp * .4 and 2 or 1
		local zly = w.fazaB == 2
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, zly) return end
		if not gon then return true end
		w.odp = max(0, (w.odp or .8) - dt)
		local r = obrot(w, G.cel(w, dx, dy), (zly and 320 or 260) * dt)
		if w.odp <= 0 then
			q.nr += 1 w.bum = nil
			if q.nr % 2 == 1 and d < 9.5 then
				if abs(r) > 80 then q.nr -= 1 return end
				q.se = (q.se or 0) + 1 q.sek = table.clone(SERIE[w.fazaB][(q.se - 1) % 3 + 1])
				if d < 3.2 and q.sek[1] ~= "l5nogi" then table.insert(q.sek, 1, "l5nogi") end -- kto stoi pod półkami, temu najpierw depczą po ogonie
				nast(w) return
			end
			q.sp += 1 local s = POPIS[(q.sp - 1) % #POPIS + 1]
			if s == "l5uscisk" then q.ile = zly and 2 or 1 end
			nowyStan(w, s) return
		end
		if d > 5 then w.stan = "idzie" gonKota(w, dx, dy, zly and 6.4 or 5.4, dt) else w.stan = "stoi" end
	end
end

-- ---------- sceny ----------
local KORA = { KOR, KORJ, PAL.l5kam, PAP }
-- jeleń klęka, z pęknięć w korze bije złoto, pancerz odpada, a z korzeni wstaje piętro po piętrze koci drapak
D.PRZEM = { dl = 6, zm = 2.5, im = 4.5, pod = "the heart of the forest is wide open", f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.rot, w.z = w.sx, w.sy, 45, 0
	if t < 2.5 then
		w.stan, w.t, w.rot = "l5peka", t, 0 -- bokiem, żeby było widać pęknięcia
		if N.raz("k") then G.dzwiek("rozpad", 1, .5) G.wstrzas(6) N.pyl(w.x, w.y, 3, 24, KORA, 6) end
		for i = 1, 3 do if t > .3 + i * .5 and N.raz("p" .. i) then G.dzwiek("g_gong", .5 + i * .15, .7 + i * .12) G.dzwiek("g_trzask", 1, .6 + i * .15) G.wstrzas(2 + i * 2) G.krag(w.x, w.y, 3 + i, .5) N.pyl(w.x, w.y, 2.4, 8 + i * 5, { PAL.zloto, BL, KOR }, 5 + i, 2) end end
	else
		w.stan, w.t = "l5rosnie", t - 2.5
		if N.raz("bum") then G.dzwiek("wielkie", 1, .6) G.dzwiek("g_drzewopada", 1.2, .8) G.wstrzas(14) for i = 0, 2 do G.krag(w.x, w.y, 8 - i * 2, .5 + i * .15) end N.pyl(w.x, w.y, 3, 70, KORA, 11, 2) N.pyl(w.x, w.y, 2, 24, { PAL.zloto, BL }, 9, 2) end
		local n = D.pietro(w.t)
		if n > 0 and n < 6 and N.raz("n" .. n) then G.dzwiek("drewno", 1, .5 + n * .12) G.dzwiek("uderzenie", .7, .7 + n * .12) G.wstrzas(3 + n * .5) N.pyl(w.x, w.y, 2.4, 14, n > 3 and KW or KORA, 6, 1 + n * 1.4) end
		if n == 6 and N.raz("r") then G.dzwiek("g_goliat", 1.4, .7) G.dzwiek("wielkie", 1, .9) G.wstrzas(11) G.krag(w.x, w.y, 7, .6) G.krag(w.x, w.y, 4, .45) N.pyl(w.x, w.y, 4, 50, KW, 10, 6) end
	end
end }
function D.pietro(t) return t < .5 and 0 or min(6, 1 + floor((t - .5) / .27)) end -- ile pięter już stoi w scenie przemiany
-- koniec: piętra spadają jedno po drugim, zostaje samo serce, a z niego wyrasta kwitnące drzewo. Król śpi i się uśmiecha, ptaszek siada na czubku, wiatr rozwiewa płatki
D.SMIERC = { dl = 5, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.rot, w.gl = w.sx, w.sy, 0, 45, nil
	w.stan, w.t = "l5koniec", t
	if t < .8 then if N.raz("c" .. floor(t / .25)) then G.dzwiek("drewno", .9, .6 + t * .4) G.wstrzas(3) N.pyl(w.x, w.y, 2, 8, KW, 5, 5) end
	elseif t < 1.9 then
		local n = floor((t - .8) / .22)
		if N.raz("n" .. n) then
			G.dzwiek("uderzenie", .9, 1.3 - n * .12) G.dzwiek("drewno", 1, 1 - n * .08) G.wstrzas(4) N.pyl(w.x, w.y, 2.2, 14, n < 3 and KW or KORA, 7, 7 - n)
			if n < 4 then local a = n * 2.3 + .6 table.insert(G.poc(), { wy = true, typ = "l5polka", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = w.x + cos(a) * 6, Y = w.y + sin(a) * 6, t = 0, dl = .35, po = function(x, y) N.pyl(x, y, 1, 8, KW, 5) end }) end
		end
	elseif t < 2.7 then local n = floor((t - 1.9) / .4) if N.raz("s" .. n) then G.dzwiek("g_gong", .7, 1 + n * .15) G.krag(w.x, w.y, 4 + n * 2, .3) N.pyl(w.x, w.y, .8, 10, { PAL.zloto, BL }, 5, 2) end
	elseif t < 3.5 then local n = floor((t - 2.7) / .2) if N.raz("d" .. n) then G.dzwiek("g_drzewo", 1, .7 + n * .15) G.wstrzas(4 + n) G.krag(w.x, w.y, 3 + n * 2, .25, nil) N.pyl(w.x, w.y, 2 + n * .5, 18, KW, 7, 2 + n * 2) end
	else
		if N.raz("p") then G.dzwiek("pisk", .6, 1.8) G.dzwiek("g_liscie", 1.1, .8) end
		if g:NextNumber() < .5 then N.pyl(w.x, w.y, 4, 1, KW, 2, 8) end
		if t > 4.88 and N.raz("w") then G.dzwiek("g_wiatr", 1.1, 1) G.dzwiek("papier", 1, .6) for i = 1, 3 do G.krag(w.x, w.y, i * 3, .3 + i * .1) N.pyl(w.x, w.y, 3.4, 45, KW, 6 + i * 2, i * 2.6) end end
	end
end }

-- ---------- który obrazek ----------
function D.poza(w, czas)
	local st, t = w.stan, w.t
	local f2, f4, f6 = floor(czas * 5) % 2, floor(czas * 3 + w.faza) % 4, floor(w.faza * .75) % 6
	if st == "idzie" then return "idzie", f6
	elseif st == "l5pacnij" then for _, p in PAC do if t < p[1] then return t > p[1] - p[2] - .15 and "pac" or "stoi", 0 elseif t < p[1] + (p[3] > 3 and .7 or .16) then return "pac", 1 end end return "stoi", f4
	elseif st == "l5nogi" then local k = (t - .1) / .55 if k < 0 or k % 1 > .94 then return "stoi", 0 end return "nogi", floor(k) % 2
	elseif st == "l5mlyn" then return "mlyn", 0
	elseif st == "l5klebki" or st == "ryczy" then return "ryczy", f2
	elseif st == "l5laka" then return "ryczy", floor(czas * 3) % 2
	elseif st == "l5lina" then return "lina", t < 2.1 and 0 or 1
	elseif st == "l5pudla" then return t < .75 and "rzuca" or "ryczy", t < .4 and 0 or t < .75 and 1 or floor(czas * 3) % 2
	elseif st == "l5mieta" then return t < .85 and "rzuca" or "stoi", t < .45 and 2 or t < .85 and 3 or f4
	elseif st == "l5uscisk" then return "serce", f2
	elseif st == "l5tuli" then return "tuli", 0
	elseif st == "l5oglusz" then return "oglusz", floor(czas * 2.4) % 2
	elseif st == "l5rosnie" then local n = D.pietro(t) if n < 6 then return "rosnie", n end return t < 2 and "rosnie" or "ryczy", t < 2 and 6 or f2
	elseif st == "l5koniec" then
		if t < .8 then return "oglusz", floor(t * 9) % 2 elseif t < 1.9 then return "pada", max(1, 5 - floor((t - .8) / .22)) elseif t < 2.7 then return "rosnie", 0 elseif t < 3.5 then return "kwiat", min(3, floor((t - 2.7) / .2)) end
		return "kwiat", t < 3.9 and 3 or 4 + floor(t * 2.5) % 2
	end
	return "stoi", f4
end
D.OSIEM = { ryczy = true, serce = true, oglusz = true, rzuca = true, lina = true, tuli = true, nogi = true, rosnie = true, pada = true } -- te pozy starczy mieć w ośmiu kierunkach
D.GRZ = { { "idzie", 6 }, { "pac", 2 }, { "stoi", 4 }, { "mlyn", 1 }, { "rzuca", 4 } }
return D
