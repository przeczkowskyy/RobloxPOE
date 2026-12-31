--!native
--!optimize 2
-- Opowieści do komiksu (silnik jest w Komiks.luau): „las” po T-Reksie, „pustynia” po Królu Lasu, „brama” po Sfinksie. Teksty i obrazki każdego kadru.
-- W kadrze (0, 0) to lewy górny róg; P.w i P.h = rozmiar, P.t = sekundy od otwarcia, P.k = skala postaci.
local PAL = require(script.Parent.Paleta)
local R, O, K = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Kotek)
local Ms, Ob, Tl, Po = require(script.Parent.Miasto), require(script.Parent.Oboz), require(script.Parent.Tlo), require(script.Parent.Postac)
local Kx, Sf = require(script.Parent.Komiks), require(script.Parent.Strefy)
local floor, max, min, sin, cos, pi, abs, sqrt = math.floor, math.max, math.min, math.sin, math.cos, math.pi, math.abs, math.sqrt
local c = O.c
local INK, PAP = R.INK, R.PAP
local function mie(a, b, t) return R.u32(R.mix(R.hx(a), R.hx(b), t)) end

-- ---------- tła ----------
-- barwy od góry do dołu, przejścia z kropek jak w starym druku
local function dyw(P, y0, y1, kol, oczko)
	local k, n, s = {}, #kol, oczko or 8
	for i, q in kol do k[i] = c(q) end
	y0, y1 = floor(y0), floor(y1)
	O.wz(0, y0, P.w, y1 - y0, function(q, r)
		local e = min(n - 1.001, r / (y1 - y0) * (n - 1))
		local i, u = floor(e) + 1, e % 1
		local w = r // s
		local a, b = (q + w % 2 * s // 2) % s - s / 2 + .5, r % s - s / 2 + .5
		return a * a + b * b < u * s * s * .56 and k[i + 1] or k[i]
	end)
end
-- promienie z punktu; obr = obrót
local function promienie(P, cx, cy, n, k1, k2, obr)
	k1, k2 = c(k1), c(k2)
	O.wz(0, 0, P.w, P.h, function(q, r) return floor(((math.atan2(r - cy, q - cx) + pi) / pi + (obr or 0)) * n) % 2 == 0 and k1 or k2 end)
end
-- kreski skupione na punkcie: im bliżej niego, tym mniej
local function kreski(P, cx, cy, ro, k, ziarno)
	local g, l = Random.new(ziarno or 1), {}
	for i = 0, 179 do l[i] = g:NextNumber() < .42 and ro * g:NextNumber(.9, 1.5) or 1e9 end
	k = c(k)
	O.wz(0, 0, P.w, P.h, function(q, r)
		local x, y = q - cx, (r - cy) * 1.3
		local d = sqrt(x * x + y * y)
		local a = (math.atan2(y, x) + pi) / pi * 90
		local m = l[floor(a) % 180]
		if d < m then return nil end
		return abs(a % 1 - .5) < .5 * min(1, (d - m) / (ro * 1.4)) and k or nil
	end)
end
local function tarcza(x, y, r, k) x, y, r = floor(x), floor(y), floor(r) O.wz(x - r, y - r, 2 * r + 1, 2 * r + 1, function(a, b) return (a - r) ^ 2 + (b - r) ^ 2 <= r * r and k or nil end) end
-- kropki wokół tarczy: poświata
local function blask(x, y, r, r2, k, s)
	s = s or 6
	O.wz(floor(x - r2), floor(y - r2), floor(2 * r2), floor(2 * r2), function(a, b)
		local d = sqrt((a - r2) ^ 2 + (b - r2) ^ 2)
		local u = 1 - (d - r) / (r2 - r)
		if u <= 0 then return nil end
		local w = b // s
		return ((a + w % 2 * s // 2) % s - s / 2 + .5) ^ 2 + (b % s - s / 2 + .5) ^ 2 < min(1, u) * s * s * .5 and k or nil
	end)
end
local function gwiazdy(P, n, y1, z) local g = Random.new(z or 5) for _ = 1, n do local x, y = g:NextInteger(4, P.w), g:NextInteger(4, floor(y1)) local m = g:NextInteger(1, 3) O.pkt(x, y, m, m, g:NextNumber() < .3 and c(PAL.blyskj) or PAP) end end
local function ksiezyc(x, y, r)
	-- z kocimi uszami, jak na mapie miasta
	local k = c(PAL.blyskj)
	blask(x, y, r, r * 2.1, mie(PAL.fioletc, PAL.blyskj, .35))
	for q = -1, 1, 2 do Kx.pole({ { x + q * r * .3 - r * .34, y - r * .7 }, { x + q * r * .72, y - r * 1.5 }, { x + q * r * .72 + r * .3, y - r * .45 } }, k) end
	tarcza(x, y, r, k)
	for _, q in { { -.3, -.2, .18 }, { .35, .25, .24 }, { -.1, .5, .12 } } do tarcza(x + q[1] * r, y + q[2] * r, q[3] * r, c(PAL.swiatlo)) end
end
-- pasek krajobrazu na całą szerokość
local function pas(P, s, x, y) x = -(floor(x) % s.w) while x < P.w do O.plat(s, x, floor(y)) x += s.w end end
-- fala wydm: h = wysokość grzbietu od góry, a = jak wysoka fala
local function wydmy(P, h, a, k, kj, f, dol)
	for x = 0, P.w - 1, 2 do
		local v = x / P.w * 2 * pi
		local y = floor((h - a * (.6 * sin(v * 1.3 + f) + .4 * abs(sin(v * 1.9 + f * 2)))) / 2) * 2
		O.pkt(x, y, 2, (dol or P.h) - y, c(k)) O.pkt(x, y - 3, 2, 3, INK) O.pkt(x, y, 2, 4, c(kj))
		if (x // 2) % 3 == 0 then for i = 1, 5 do O.pkt(x, y + i * 9 + x % 7, 2, 2, c(kj)) end end
	end
end

-- ---------- postacie ----------
local ZAP, ileZ = {}, 0
local function raz(kl, f) local s = ZAP[kl] if not s then if ileZ > 260 then ZAP, ileZ = {}, 0 end s = f() ZAP[kl] = s ileZ += 1 end return s end
-- kot: kto = "ja" albo nazwa z Miasto.KOTY; k = wielkość; poza = { v = bieg, siedzi, gest, spi, skok, czar..., p = { pola pozy z Kotek.K.krok } }; f = klatka
local POZY = {
	stoi = {}, siedzi = { siedzi = true }, macha = { gest = true }, siedzim = { siedzi = true, gest = true }, spi = { siedzi = true, spi = true }, biegnie = { v = 1 }, idzie = { v = .55 },
	rece = { czar = .3, czarG = true }, -- obie łapy w górze
	niesie = { czar = .3, czarG = true, v = .5, z0 = true },
	wskazuje = { czar = .2 }, mruzy = { mruga = true }, boi = { p = { gl = 0, poch = -16, lpit = 60, pit = 60, sq = .9 } }, gotowy = { p = { poch = 12, nogaR = 26, lpit = 40, gl = 0 } },
}
local function kot(P, kto, rot, k, poza, f)
	f = floor(f or 0) % 8
	k = floor(min(3.4, k * P.k) * 20 + .5) / 20 -- większy nie mieści się w brudnopisie
	return raz(`{kto} {rot} {k} {poza} {f}`, function()
		local q, s = POZY[poza or "stoi"], K.nowy()
		local i = { v = 0, skret = 0, przysp = 0, glowa = 0 }
		for a, b in q do if a ~= "p" and a ~= "z0" then i[a] = b end end
		s.czas = f * .3 s.faza = f * pi / 4
		s.bieg = i.v
		K.krok(s, .001, i)
		if q.z0 then s.p.z = abs(sin(f * pi / 4)) * .1 end
		for a, b in q.p or {} do s.p[a] = b end
		return K.rysuj(s, rot, kto == "ja" and Po.wyglad or Ms.KOTY[kto] or Ms.KOTY.quest, k, true)
	end)
end
local function daj(s, x, y) O.plat(s, floor(x) + s.ox, floor(y) + s.oy) end
-- cień z kresek pod postacią
local function cien(x, y, r, k) x, y = floor(x), floor(y) for i = -floor(r / 5), floor(r / 5) do local s = floor(r * sqrt(max(0, 1 - (i * 5 / r) ^ 2))) O.pkt(x - s, y + i, 2 * s, 1, k or INK) end end
local function poza(rot, k, f) local o = R.model(rot, k) f(o) return R.duszek(o, { prog = .6, hatch = true }) end
-- karton z napisem i bambetle
local function pudlo(P, k, nr)
	return raz(`pudlo {k} {nr} {P.k}`, function() return poza(({ 20, -25, 45, 8 })[nr], k * P.k, function(o)
		if nr == 3 then -- zwinięty dywan ze sznurkiem
			for _, q in { { 6, 3 }, { 3, 6 }, { 5, 5 } } do o:m(0, 0, 3 - q[2] / 2, 17, q[1], q[2], PAL.ppurpura) end for q = -1, 1, 2 do o:m(q * 5, 0, -.2, 1, 6.4, 6.6, PAL.krem) o:m(q * 8.7, 0, 1.4, .4, 3.4, 3.4, PAL.krem) end
		elseif nr == 4 then -- wanna na lwich łapach
			for q = -1, 1, 2 do for z = -1, 1, 2 do o:m(q * 6, z * 3, 0, 2, 2, 3, PAL.zloto) end end o:m(0, 0, 2.4, 16, 9, 6, PAP and PAL.papier) o:m(0, 0, 7.6, 18, 11, 1.4, PAL.papier) o:m(0, 0, 9, 14.6, 7.6, .2, PAL.niebj) for i = 0, 4 do o:m(-5 + i * 2.6, i % 2 * 2 - 1, 9, 2.4, 2.4, 1.6 + i % 2, PAL.papier) end o:m(7, 0, 9, 1.4, 1.4, 3.4, PAL.stal)
		else
			o:m(0, 0, 0, 13, 10, 9, PAL.karton) o:m(0, 0, 9, 13.2, 2.4, .3, PAL.kartonj) o:m(0, -5.1, 2.6, 6, .3, 3.4, PAL.krem) o:m(0, -5.3, 3.4, 4, .3, .7, INK and PAL.tusz)
			if nr == 2 then o:m(-3, 1, 9, 3, 3, 4.4, PAL.pturkus) o:m(-3, 1, 13.4, 2, 2, 1.6, PAL.krem) o:m(3, -1, 9, 4, 4, 2, PAL.czer) end
		end
	end) end)
end
-- kłębek Wielkiej Włóczki
local function klebek(k, f)
	return raz(`kleb {k} {f}`, function() return poza(f * 22, k, function(o)
		o:m(0, 0, 0, 5, 9, 10, PAL.zloto) o:m(0, 0, .5, 9, 5, 9, PAL.zloto) o:m(0, 0, 1.4, 10, 10, 7, PAL.zloto) o:m(0, 0, 3, 11, 8, 4, PAL.zlotoc) o:m(0, 0, 3.4, 8, 11, 3, PAL.zlotoc)
		for i = -1, 1 do o:at(0, 0, .5, 40 * i, 1, 30):m(0, 0, -3, 10.6, 1.2, 6, PAL.blyskj) end
	end) end)
end
-- złota nitka od (x0, y0) do (x1, y1)
local function nitka(x0, y0, x1, y1, a, n, t, m, do_)
	m = m or 4
	local dl = floor((x1 - x0) * min(1, do_ or 1))
	for faza = 1, 2 do for x = 0, dl do
		local e = x / (x1 - x0)
		local y = floor(y0 + (y1 - y0) * e + sin(e * n * pi + t) * a * sin(e * pi) ^ .5)
		if faza == 1 then O.pkt(floor(x0) + x - 2, y - m // 2 - 2, 4, m + 4, INK) else O.pkt(floor(x0) + x, y - m // 2, 1, m, (x + floor(t * 20)) % 9 < 3 and c(PAL.blyskj) or c(PAL.zloto)) if (x // 3) % 3 == 0 then O.pkt(floor(x0) + x, y + m // 2 - 1, 1, 1, c(PAL.zlotoc)) end end
	end end
	return x0 + dl, floor(y0 + (y1 - y0) * min(1, do_ or 1))
end
local function pylki(P, n, k, v, m) for i = 0, n - 1 do local x, y = (i * 97 + floor(P.t * v * (1 + i % 3 * .4))) % (P.w + 10) - 5, (i * 61 + sin(P.t * 1.4 + i) * 10 + i * i * 13) % P.h O.pkt(floor(x), floor(y), m or 3, m or 3, c(k)) end end
local function chmura(x, y, r, k) x, y = floor(x), floor(y) for _, q in { { 0, 0, 1 }, { -.9, .25, .7 }, { .9, .2, .75 }, { .35, -.45, .7 } } do tarcza(x + q[1] * r, y + q[2] * r, q[3] * r + 2, INK) end for _, q in { { 0, 0, 1 }, { -.9, .25, .7 }, { .9, .2, .75 }, { .35, -.45, .7 } } do tarcza(x + q[1] * r, y + q[2] * r, q[3] * r, k or PAP) end end

-- mur z cegieł na zapleczu
local function mur(P, y1, a, b)
	O.pkt(0, 0, P.w, floor(y1), c(a))
	for r = 0, floor(y1) // 14 do for q = -1, P.w // 34 do local x, y = q * 34 + r % 2 * 17, r * 14 O.pkt(x, y + 12, 34, 2, c(b)) O.pkt(x + 32, y, 2, 14, c(b)) if (q * 7 + r * 3) % 11 == 0 then O.pkt(x + 2, y + 2, 28, 8, mie(a, b, .45)) end end end
end
local function drzewa(P, k, i, xs, y, ciemne) for n, x in xs do local s = Tl.sztuka(k, (n + i) % 3 + 1) if ciemne then O.wz(floor(x * P.w) + s.ox, floor(y + n % 2 * 8) + s.oy, s.w, s.h, function(q, r) return buffer.readu32(s.col, (r * s.w + q) * 4) ~= 0 and ciemne or nil end) else daj(s, x * P.w, y + n % 2 * 8) end end end
-- tytuł na okładce: duże litery z cieniem
local function tytul(t, x, y, k, kol) for q = 5, 0, -1 do O.napisSr(t, x + q, y + q, q == 0 and c(kol or PAL.zloto) or INK, k) end end
local function okladka(P, nr, tyt, pod)
	local L = O.logo(2)
	local k = P.w > 900 and 1 or .62
	O.ikonaSk(L, floor(P.w * .02 + L.w * k / 2 + 14), floor(L.h * k / 2 + 12), k)
	-- znaczek z numerem i ceną
	local x, y = floor(P.w - (P.tel and 60 or 84)), P.tel and 48 or 66
	local r = P.tel and 36 or 50
	O.wz(x - r - 8, y - r - 8, 2 * r + 16, 2 * r + 16, function(a, b) local u, v = a - r - 8, b - r - 8 local d, m = sqrt(u * u + v * v), r * (1 + .1 * abs(math.atan2(v, u) / pi * 9 % 2 - 1)) return d < m - 4 and c(PAL.czer) or d < m and INK or nil end)
	O.napisSr("NO. " .. nr, x, y - 12, PAP, P.tel and 2 or 3) O.napisSr("1 FISH", x, y + 12, c(PAL.blyskj), 2)
	local ty = floor(P.h * (P.tel and .87 or .885))
	O.wz(0, ty - (P.tel and 30 or 40), P.w, P.tel and 74 or 104, function(q, b) local h = P.tel and 74 or 104 local s = (P.w - q) * 14 // P.w return b >= s and b < h - 14 + s and (b < s + 4 or b >= h - 18 + s) and INK or b >= s and b < h - 14 + s and c(PAL.mapa) or nil end)
	tytul(tyt, P.w // 2, ty - 2, P.tel and 5 or 6) O.napisSr(pod, P.w // 2, ty + (P.tel and 22 or 34), PAP, 2)
end

-- ==================== MIASTO -> LAS ====================
local function ulica(P, y) -- nocne miasto za plecami
	dyw(P, 0, y, { PAL.mapac, PAL.mapa, PAL.mapaj, PAL.fioletc }) gwiazdy(P, 26, y * .5)
	local dal, bli = Tl.domy()
	pas(P, dal, 260, y - dal.h * .72) pas(P, bli, 120, y - bli.h * .74)
end
-- sam cień króla lasu: tylko obrys i czerwone oczy; (X, Y) = gdzie stoi
local function krolCien(P, X, Y)
	local D = require(script.Parent.Las5d)
	local f = floor(P.t * 2) % 4
	local s = raz("krolc" .. f, function() local q = D.drapak(28, "stoi", f) local o = { col = buffer.create(q.w * q.h * 4), w = q.w, h = q.h, ox = q.ox, oy = q.oy } O.naBuforze(o.col, q.w, q.h, function() O.wz(0, 0, q.w, q.h, function(x, y) local v = buffer.readu32(q.col, (y * q.w + x) * 4) return v ~= 0 and (v == INK and c(PAL.fiolet) or INK) or nil end) end) return o end)
	daj(s, X, Y)
	-- oczy
	if P.t % 3 > .15 then for q = -1, 1, 2 do local x, y = floor(X - 6 + q * 13), floor(Y - 82) O.owal(x - 7, y - 5, 14, 11, 3, c(PAL.czer)) O.pkt(x - 3, y - 2, 6, 5, c(PAL.blyskj)) end end
end
local LAS = {
	tyt = "INTO THE WILDWOOD", strony = {
		{
			{ tlo = function(P)
				promienie(P, P.w * .5, P.h * .55, 22, PAL.l5lisj, PAL.l5kwiat, .02) blask(P.w * .5, P.h * .5, P.h * .2, P.h * .62, c(PAL.blyskj), 10)
				drzewa(P, "las3", 0, { .06, .2, .33, .68, .8, .95 }, P.h * .74, mie(PAL.mapac, PAL.fioletc, .4)) drzewa(P, "oboz", 1, { -.01, .12, .9, 1 }, P.h * .86)
				O.pkt(0, floor(P.h * .72), P.w, P.h, c(PAL.drzewo1)) O.pkt(0, floor(P.h * .72), P.w, 3, INK) for i = 0, 60 do O.pkt(i * 83 % P.w, floor(P.h * .74) + i * 37 % floor(P.h * .3), 3, 6, c(PAL.drzewo2)) end
				daj(kot(P, "dziad", 60, 2.4, "macha"), P.w * .3, P.h * .8) daj(kot(P, "sklep", 0, 2.1, "stoi"), P.w * .72, P.h * .79) daj(kot(P, "maly", 10, 1.5, "rece", 2), P.w * .62, P.h * .75)
				daj(pudlo(P, 1.8, 1), P.w * .83, P.h * .8) daj(pudlo(P, 1.5, 3), P.w * .83, P.h * .8 - 78) daj(kot(P, "zaklinacz", 40, 2, "stoi"), P.w * .17, P.h * .78) daj(kot(P, "ja", 22, 2.6, "gotowy"), P.w * .48, P.h * .81)
				okladka(P, 2, "INTO THE WILDWOOD", "ONE TAXI. NINE CATS. NO SEAT BELTS.")
			end },
		},
		{
			{ -- światła wracają
				tlo = function(P) ulica(P, P.h) ksiezyc(P.w * .82, P.h * .24, P.h * .1) O.pkt(0, floor(P.h * .84), P.w, P.h, c(PAL.guzik)) O.pkt(0, floor(P.h * .84), P.w, 3, INK) for x = 0, P.w, 64 do O.pkt(x, floor(P.h * .84), 2, P.h, INK) end end,
				rys = function(P)
					-- okna zapalają się falą od lewej
					local e = min(1, P.t / .9)
					for x = floor(P.w * e), P.w, 1 do for y = x % 2, P.h, 2 do O.pkt(x, y, 1, 1, INK) end end
					for i = 0, 8 do local s = kot(P, ({ "sklep", "ja", "zaklinacz", "maly", "brama", "quest", "rybak", "straznik", "hydraulik" })[i + 1], 25 - i * 5, .95, "rece", P.t * 9 + i * 3) daj(s, P.w * (.07 + i * .1), P.h * .96 - abs(sin(P.t * 7 + i)) * 12) end
				end,
				pod = { { "The T-Rex is down! That very night the lights came back on in the whole city.", "gl" } }, dym = { { "The fridge works!", .16, .56, .09, .78, od = 1.3, mw = 120 } }, zz = { { "CLICK!", .4, .5, 4, PAL.zloto, od = .25 }, { "CLICK!", .56, .36, 4, PAL.zloto, od = .5 }, { "HOORAY!", .74, .62, 5, PAL.czerj, od = .85 } }, dz = { { "klik", 1, .7, .25 }, { "klik", 1, .8, .5 }, { "poziom", .5, 1.1, .85 } },
			},
			{ -- dziadek chwali
				tlo = function(P) mur(P, P.h * .7, PAL.fioletc, PAL.mapa) O.pkt(0, floor(P.h * .7), P.w, P.h, c(PAL.guzik)) O.pkt(0, floor(P.h * .7), P.w, 3, INK) blask(P.w * .3, P.h * .4, 30, P.h * .6, mie(PAL.fioletc, PAL.swiatlo, .6), 7) end,
				rys = function(P)
					cien(P.w * .32, P.h * .93, 60 * P.k) cien(P.w * .75, P.h * .95, 50 * P.k)
					daj(kot(P, "dziad", 62, 2.7, "stoi", P.t * 2), P.w * .32, P.h * .92) daj(kot(P, "ja", -20, 2.3, "stoi", P.t * 3), P.w * .75, P.h * .96)
				end,
				dym = { { "You did it, kitten! But look at this thread...", .62, .2, .42, .4 }, { "It is still pulling...", .8, .48, .76, .62, od = 1, mw = 120 } },
			},
			{ -- nitka
				tlo = function(P)
					ulica(P, P.h * .72) O.pkt(0, floor(P.h * .72), P.w, P.h, mie(PAL.asfalt, PAL.mrok, .4)) O.pkt(0, floor(P.h * .72), P.w, 3, INK)
					for i = 0, 9 do local s = Tl.sztuka("las3", i % 4 + 1) O.wz(floor(P.w * (.66 + i % 5 * .09)) + s.ox, floor(P.h * (.76 + i % 3 * .07)) + s.oy, s.w, s.h, function(q, r) return buffer.readu32(s.col, (r * s.w + q) * 4) ~= 0 and (i < 5 and mie(PAL.mapac, PAL.fioletc, .3) or c(PAL.mapac)) or nil end) end
				end,
				rys = function(P)
					nitka(P.w * .16, P.h * .8, P.w * 1.02, P.h * .74, P.h * .1, 5, P.t * 2.4, 6, P.t / .8)
					local f = floor(P.t * 7) % 4 daj(klebek(3.6 * P.k, f), P.w * .14, P.h * .9 - abs(sin(P.t * 5)) * 4)
					O.gwiazdka(floor(P.w * .3), floor(P.h * .66), 5 + floor(sin(P.t * 6) * 2), c(PAL.blyskj)) O.gwiazdka(floor(P.w * .5), floor(P.h * .9), 4 + floor(cos(P.t * 5) * 2), c(PAL.blyskj))
				end,
				dym = { { "Hey! Where is it going?", .3, .46, .02, .62, od = .5, mw = 170 } }, pod = { { "One thread of the Great Yarn did not stop at the last street lamp.", "gl" }, { "It ran straight into the woods.", "dp", od = .8 } },
			},
			{ -- coś w lesie
				tlo = function(P)
					dyw(P, 0, P.h, { PAL.mapac, PAL.tusz, PAL.mapac }) blask(P.w * .6, P.h * .5, 20, P.h * .75, mie(PAL.mapac, PAL.fioletc, .8), 9)
				end,
				rys = function(P)
					krolCien(P, P.w * .62, P.h * .98)
					drzewa(P, "las3", 0, { .02, .97 }, P.h * 1.02, INK)
					nitka(-4, P.h * .86, P.w * .52, P.h * .8, 10, 4, P.t * 9, 5)
					for i, q in { { .14, .5 }, { .24, .62 }, { .9, .56 } } do if (P.t + i) % 2.4 > .2 then for e = 0, 1 do O.pkt(floor(q[1] * P.w) + e * 12, floor(q[2] * P.h), 6, 4, c(PAL.zloto)) end end end
				end,
				pod = { { "And somebody out there was pulling it. Hard.", "gl" } }, zz = { { "CREEEAK", .3, .72, 5, PAL.fioletj, od = .4 } }, dz = { { "drewno", 1, .5, .4 }, { "wielkie", .5, .6, .4 } },
			},
		},
		{
			{ -- narada
				sam = true, tlo = function(P) mur(P, P.h * .62, PAL.fioletc, PAL.mapa) O.pkt(0, floor(P.h * .62), P.w, P.h, c(PAL.guzik)) O.pkt(0, floor(P.h * .62), P.w, 3, INK) blask(P.w * .5, P.h * .5, 30, P.h * .9, mie(PAL.fioletc, PAL.swiatlo, .55), 8) for x = 0, P.w, 72 do O.pkt(x, floor(P.h * .62), 2, P.h, INK) end end,
				rys = function(P)
					daj(pudlo(P, 2.2, 1), P.w * .5, P.h * .92) daj(kot(P, "dziad", 20, 2.1, P.t % 2 < 1 and "macha" or "stoi", P.t * 3), P.w * .5, P.h * .92 - 44 * P.k)
					for i, q in { { "sklep", .12, 50 }, { "zaklinacz", .23, 45 }, { "hydraulik", .34, 40 }, { "ja", .66, -30 }, { "rybak", .77, -40 }, { "brama", .88, -45 } } do daj(kot(P, q[1], q[3], 1.75, "stoi", P.t * 2 + i * 3), P.w * q[2], P.h * (.95 + i % 2 * .04)) end
					daj(kot(P, "maly", 20, 1.2, "rece", P.t * 8), P.w * .59, P.h * 1 - abs(sin(P.t * 6)) * 6)
				end,
				pod = { { "Grandpa called a meeting. Everybody came. Nobody listened.", "gl" } },
				dym = { { "Somebody is pulling our yarn apart!", .62, .17, .53, .34 }, { "Can we sell them scissors?", .2, .44, .13, .62, od = 1, mw = 170 }, { "Are there fish in the woods?", .85, .4, .78, .6, od = 1.7, mw = 170 } }, dz = { { "g_miech", .4, 1 } },
			},
			{ -- powaga
				tlo = function(P) promienie(P, P.w * .32, P.h * .55, 20, PAL.mapa, PAL.fioletc, .02) blask(P.w * .3, P.h * .5, 40, P.h * .7, mie(PAL.fioletc, PAL.zloto, .55), 8) end,
				rys = function(P)
					daj(kot(P, "dziad", 35, 3.3, "stoi", P.t * 2), P.w * .27, P.h * 1.06) nitka(P.w * .5, P.h * .86, P.w * 1.02, P.h * .78, 10, 3, P.t * 3, 6)
				end,
				dym = { { "If we lose that thread, the lights go out again.", .7, .2, .4, .4, mw = 190 }, { "And I just learned to use the toaster.", .72, .56, .42, .5, od = 1.3, r = "cicho", mw = 170 } },
			},
			{ -- przysięga
				tlo = function(P) promienie(P, P.w * .5, P.h * .6, 18, PAL.czerj, PAL.czer) kreski(P, P.w * .5, P.h * .6, P.h * .66, PAL.blyskj, 5) end,
				rys = function(P)
					local d = P.t < .5 and sin(P.t * 60) * 3 or 0
					daj(kot(P, "ja", 20, 3, "gotowy", P.t * 3), P.w * .48 + d, P.h * 1.02) daj(kot(P, "maly", -25, 1.5, "rece", P.t * 9), P.w * .84, P.h * .98 - abs(sin(P.t * 8)) * 10)
				end,
				dym = { { "THEN WE PULL BACK!", .38, .17, .46, .42, r = "krzyk" }, { "Yeah! What are we pulling?", .82, .42, .83, .62, od = .9, mw = 130 } }, dz = { { "wiwat", .7, 1.1 } },
			},
		},
		{ u = "3b",
			{ -- pakowanie
				tlo = function(P) mur(P, P.h * .66, PAL.fioletc, PAL.mapa) O.pkt(0, floor(P.h * .66), P.w, P.h, c(PAL.guzik)) O.pkt(0, floor(P.h * .66), P.w, 3, INK) kreski(P, P.w * .5, P.h * .55, P.h * .62, PAL.mapa, 4) end,
				rys = function(P)
					for i, q in { { .16, .95, 1 }, { .27, .93, 2 }, { .21, .72, 1 }, { .9, .94, 1 }, { .84, .74, 2 } } do daj(pudlo(P, 2.1, q[3]), q[1] * P.w, q[2] * P.h) end
					-- rzeczy lecą w powietrzu z łapy do łapy
					for i = 0, 3 do local e = (P.t * .8 + i / 4) % 1 daj(pudlo(P, 1.5, i % 2 == 0 and 3 or 1), P.w * (.32 + e * .4), P.h * .62 - sin(e * pi) * P.h * .4) end
					daj(kot(P, "sklep", 40, 2.1, "rece", P.t * 8), P.w * .36, P.h * .96) daj(kot(P, "zaklinacz", -30, 2.1, "rece", P.t * 8 + 3), P.w * .7, P.h * .96)
					local x = P.w * .53 daj(pudlo(P, 2.4, 4), x, P.h * .74 - abs(sin(P.t * 9)) * 5) daj(kot(P, "hydraulik", 15, 1.8, "niesie", P.t * 9), x, P.h * 1.02 - abs(sin(P.t * 9)) * 5)
				end,
				dym = { { "PACK EVERYTHING!", .3, .16, .37, .42, r = "krzyk" }, { "Not the bathtub!", .78, .17, .71, .42, od = .7 }, }, dz = { { "karton", 1, 1 }, { "patelnia", 1, 1, .3 }, { "g_patelnia", .8, 1, .7 } },
			},
			{ -- tłok w taksówce
				sam = true, tlo = function(P) ulica(P, P.h * .7) O.pkt(0, floor(P.h * .7), P.w, P.h, c(PAL.asfalt)) O.pkt(0, floor(P.h * .7), P.w, 3, INK) blask(P.w * .4, P.h * .85, 40, P.h * .5, mie(PAL.asfalt, PAL.swiatlo, .4), 7) end,
				rys = function(P)
					local a = raz("taxi0", function() return Ms.auto(5, 135, 0) end)
					local x, y = P.w * .34, P.h * .93 local d = P.t % 1 < .2 and floor(sin(P.t * 70) * 3) or 0
					daj(kot(P, "zaklinacz", 45, 1.1, "rece", P.t * 7), x - 18, y - a.h * .5) daj(kot(P, "rybak", 60, 1.1, "rece", P.t * 7 + 2), x + 30, y - a.h * .52)
					daj(a, x + d, y)
					daj(kot(P, "sklep", -45, 1.7, "stoi", P.t * 2), P.w * .7, P.h * .97) daj(kot(P, "hydraulik", -45, 1.7, "stoi", P.t * 2 + 3), P.w * .83, P.h * .99) daj(kot(P, "dziad", -45, 1.6, "stoi", P.t * 2 + 5), P.w * .95, P.h * .97)
				end,
				dym = { { "The taxi seats four!", .2, .15, .3, .44, mw = 130 }, { "But we are nine.", .84, .4, .73, .62, od = .8, mw = 150 }, { "THEN BREATHE IN!", .56, .15, .41, .46, od = 1.6, r = "krzyk", mw = 170 } }, dz = { { "wozdrzwi", 1, 1.2 }, { "g_piskK", .7, 1, 1.6 } },
			},
			{ -- taksówka
				tlo = function(P)
					ulica(P, P.h * .7) O.pkt(0, floor(P.h * .7), P.w, P.h, c(PAL.asfalt)) O.pkt(0, floor(P.h * .7), P.w, 3, INK)
				end,
				rys = function(P)
					local w, h = P.w, P.h
					for i = 0, 6 do O.pkt((i * 130 - floor(P.t * 420)) % (w + 130) - 90, floor(h * .87), 70, 6, c(PAL.krem)) end
					for i = 0, 13 do O.pkt((i * 211 - floor(P.t * 900)) % (w + 200) - 160, floor(h * (.12 + i * 23 % 60 / 100)), 60 + i * 17 % 70, 2, PAP) end
					local b = floor(abs(sin(P.t * 17)) * 4)
					local x, y = floor(w * .5 + sin(P.t * 2) * 10), floor(h * .9) - b
					local a = raz("taxi" .. floor(P.t * 12) % 2, function() return Ms.auto(5, 135, floor(P.t * 12) % 2) end)
					cien(x, y + b + 2, 90)
					daj(a, x, y)
					local g = y - a.h * .62
					daj(pudlo(P, 1.5, 1), x - 30, g) daj(pudlo(P, 1.5, 2), x + 22, g + 4) daj(pudlo(P, 1.4, 4), x - 6 + sin(P.t * 5) * 3, g - 26 * P.k)
					daj(pudlo(P, 1.2, 3), x + sin(P.t * 5 - .4) * 6, g - 58 * P.k) daj(kot(P, "maly", 60, 1, "rece", P.t * 8), x + sin(P.t * 5 - .8) * 9, g - 72 * P.k)
					for i = 0, 4 do local e = (P.t * 1.6 + i / 5) % 1 chmura(x - a.w * .5 - e * 110, y - 8 - e * 26, 4 + e * 13) end
				end,
				dym = { { "Can you even drive?", .33, .36, .46, .6, od = .5, mw = 150 }, { "I CAN HONK!", .7, .3, .54, .62, od = 1.2, r = "krzyk", mw = 170 } }, pod = { { "One taxi. Nine cats. No seat belts.", "gl" } }, zz = { { "HONK!", .84, .56, 5, PAL.zloto, od = .3 } }, dz = { { "g_p3slon", .8, 1, .3 } },
			},
		},
		{
			{ -- ostatnia latarnia
				sam = true, tlo = function(P)
					dyw(P, 0, P.h * .8, { PAL.mapac, PAL.mapa, PAL.l3sw or PAL.mapaj }) gwiazdy(P, 30, P.h * .5) ksiezyc(P.w * .74, P.h * .24, P.h * .11)
					drzewa(P, "las3", 0, { .32, .45, .58, .72, .85, .98 }, P.h * .78, mie(PAL.mapac, PAL.l3swj or PAL.mapaj, .45)) drzewa(P, "oboz", 1, { .4, .64, .93 }, P.h * .82, c(PAL.mapac))
					O.pkt(0, floor(P.h * .8), P.w, P.h, c(PAL.drzewo1)) O.pkt(0, floor(P.h * .8), P.w, 3, INK)
					-- latarnia i plama światła
					local x = floor(P.w * .13) blask(x + 22, P.h * .34, 10, P.h * .42, mie(PAL.mapa, PAL.swiatlo, .7), 7)
					O.pkt(x - 4, floor(P.h * .24), 8, floor(P.h * .6), INK) O.pkt(x - 2, floor(P.h * .24), 4, floor(P.h * .6), c(PAL.latarnia)) O.pkt(x - 4, floor(P.h * .22), 40, 8, INK) O.pkt(x + 16, floor(P.h * .24) + 2, 24, 14, INK) O.pkt(x + 19, floor(P.h * .24) + 8, 18, 9, c(PAL.blyskj))
				end,
				rys = function(P)
					for i, q in { "ja", "dziad", "sklep", "zaklinacz", "maly" } do
						local x = P.w * (.86 - i * .135) + min(1, P.t / 3) * P.w * .06
						local y = P.h * .95 - abs(sin(P.t * 6 + i)) * 4
						if i % 2 == 1 and i > 1 or i == 4 then daj(pudlo(P, 1.1, i == 3 and 1 or i == 4 and 3 or 2), x, y - 62 * P.k * (q == "maly" and .78 or 1)) end
						daj(kot(P, q, 135, q == "maly" and .95 or 1.35, i > 2 and "niesie" or "idzie", P.t * 9 + i * 2), x, y)
					end
				end,
				pod = { { "Past the last street lamp, where the city ends...", "gp" } }, dym = { { "Are there snacks in the woods?", .3, .3, .22, .64, od = .7, mw = 170 }, { "Only the kind that bites back.", .62, .34, .72, .6, od = 1.5, mw = 190 } }, dz = { { "krok", 1, 1 }, { "krok", 1, .9, .3 }, { "g_sowa", .5, 1, .6 } },
			},
			{ -- oczy w ciemności
				tlo = function(P) dyw(P, 0, P.h, { PAL.mapac, PAL.tusz, PAL.mapac }) drzewa(P, "las3", 0, { .04, .2, .8, .96 }, P.h * .9, mie(PAL.mapac, PAL.fioletc, .25)) blask(P.w * .5, P.h * .82, P.h * .16, P.h * .5, mie(PAL.mapac, PAL.swiatlo, .45), 7) end,
				rys = function(P)
					for i = 0, 10 do if (P.t * .8 + i * .37) % 2.2 > .16 then local x, y = floor(P.w * (.06 + i * 29 % 90 / 100)), floor(P.h * (.36 + i * 17 % 30 / 100)) if abs(x / P.w - .5) > .16 then for e = 0, 1 do O.pkt(x + e * 14 - 1, y - 1, 9, 7, INK) O.pkt(x + e * 14, y, 7, 5, c(i % 3 == 0 and PAL.czerj or PAL.blyskj)) end end end end
					local d = floor(sin(P.t * 34) * 1.6)
					daj(kot(P, "zaklinacz", 50, 1.7, "boi"), P.w * .41 + d, P.h * .96) daj(kot(P, "sklep", -50, 1.7, "boi"), P.w * .6 - d, P.h * .96) daj(kot(P, "maly", 10, 1.3, "mruzy"), P.w * .505, P.h * 1.01)
				end,
				dym = { { "What was that growl?", .28, .16, .4, .58, r = "cicho", mw = 150 }, { "My tummy. Sorry.", .76, .24, .53, .72, od = 1, mw = 150 } }, zz = { { "GRRRL", .84, .56, 3, PAL.fioletj, od = .3 } }, dz = { { "g_brzuch", .8, .9, .3 } },
			},
			{ -- potwór z krzaków
				tlo = function(P) promienie(P, P.w * .66, P.h * .6, 20, PAL.l5kwiat, PAL.l5lisj, .02) kreski(P, P.w * .6, P.h * .6, P.h * .72, PAL.papier, 7) end,
				rys = function(P)
					local s = raz("zajac" .. floor(P.t * 6) % 4, function() return require(script.Parent.Las1).zajac(-30, "idzie", floor(P.t * 6) % 4) end)
					local k = 2 * P.k cien(P.w * .72, P.h * .92, 46 * P.k) O.ikonaSk(s, floor(P.w * .72), floor(P.h * .92 - s.h * k * .42 - abs(sin(P.t * 5)) * 8), k)
					local d = floor(sin(P.t * 50) * 2) daj(kot(P, "ja", 60, 2, "boi"), P.w * .3 + d, P.h * .99) daj(kot(P, "hydraulik", 60, 1.8, "boi"), P.w * .13 - d, P.h * .96)
				end,
				dym = { { "AAAAH! A MONSTER!", .3, .2, .29, .62, r = "krzyk", mw = 170 }, { "Boo.", .84, .22, .76, .52, od = 1 } }, dz = { { "g_liscie", 1, 1 }, { "g_piskK", .9, .9, .15 } },
			},
		},
		{ u = "3b",
			{ -- rozbijanie namiotu
				tlo = function(P) dyw(P, 0, P.h * .72, { PAL.fioletc, PAL.ppurpuraj, PAL.l5kwiat }) drzewa(P, "oboz", 0, { .03, .2, .8, .97 }, P.h * .75) O.pkt(0, floor(P.h * .72), P.w, P.h, c(PAL.drzewo1)) O.pkt(0, floor(P.h * .72), P.w, 3, INK) for i = 0, 40 do O.pkt(i * 83 % P.w, floor(P.h * .75) + i * 37 % floor(P.h * .24), 3, 6, c(PAL.drzewo2)) end end,
				rys = function(P)
					local x, y, r, b = P.w * .5, P.h * .95, P.h * .42, sin(P.t * 4) * 14
					local g = { x + b, y - r * 1.05 }
					Kx.pole({ g, { x + r, y }, { x - r, y } }, INK) Kx.pole({ { g[1], g[2] + 8 }, { x + r - 9, y - 4 }, { x - r + 9, y - 4 } }, c(PAL.czerc)) Kx.pole({ { g[1], g[2] + 8 }, { x + r * .34, y - 4 }, { x - r * .34, y - 4 } }, c(PAL.mapac))
					daj(kot(P, "hydraulik", 20, 1.25, "rece", P.t * 3), x + b * .3, y - 2)
					daj(kot(P, "o_skaut", 60, 1.8, P.t % 1 < .5 and "macha" or "wskazuje", P.t * 5), P.w * .16, P.h * .98) daj(kot(P, "sklep", -50, 1.7, "rece", P.t * 8), P.w * .86, P.h * .98)
				end,
				dym = { { "Hold the pole!", .2, .14, .16, .64, mw = 150 }, { "I AM the pole!", .72, .2, .53, .66, od = .8, mw = 160 } }, dz = { { "szmata", 1, .8 }, { "drewno", .8, 1.1, .5 } },
			},
			{ -- obóz
				tlo = function(P)
					dyw(P, 0, P.h * .72, { PAL.mapac, PAL.mapa, PAL.fioletc }) gwiazdy(P, 40, P.h * .5, 9) drzewa(P, "oboz", 0, { .03, .16, .3, .7, .84, .97 }, P.h * .74, mie(PAL.mapac, PAL.fioletc, .3))
					O.pkt(0, floor(P.h * .72), P.w, P.h, c(PAL.drzewo1)) O.pkt(0, floor(P.h * .72), P.w, 3, INK) blask(P.w * .5, P.h * .82, 40, P.h * .7, c(PAL.zlotoc), 8)
					-- namiot
					local x, y, r = P.w * .8, P.h * .84, P.h * .36
					Kx.pole({ { x, y - r }, { x + r * .9, y }, { x - r * .9, y } }, INK) Kx.pole({ { x, y - r + 8 }, { x + r * .9 - 9, y - 3 }, { x - r * .9 + 9, y - 3 } }, c(PAL.czerc)) Kx.pole({ { x, y - r + 8 }, { x + r * .3, y - 3 }, { x - r * .3, y - 3 } }, c(PAL.mapac))
				end,
				rys = function(P)
					local o = Ob.ogien(floor(P.t * 9) % 8) local x, y = P.w * .5, P.h * .92
					local s = 1.7 * P.k O.ikonaSk(o, floor(x), floor(y - o.h * s * .42), s)
					daj(kot(P, "dziad", 60, 1.9, "siedzi", P.t * 2), P.w * .3, P.h * .95) daj(kot(P, "ja", -40, 1.8, "siedzi", P.t * 2), P.w * .68, P.h * .97) daj(kot(P, "maly", 40, 1.2, "spi", P.t), P.w * .13, P.h * .93)
					for i = 0, 6 do local e = (P.t * .5 + i / 7) % 1 O.pkt(floor(x + sin(e * 7 + i) * 18), floor(y - 60 - e * P.h * .6), 3, 3, c(i % 2 == 0 and PAL.blyskj or PAL.czerj)) end
				end,
				pod = { { "...they made a new home: THE CAMPSITE.", "gl" } }, dym = { { "Smells like adventure. And wet dog.", .34, .33, .31, .56 }, { "Can we keep it?", .8, .36, .7, .62, od = 1.1, mw = 130 } }, dz = { { "ogien", .8, .8 } },
			},
			{ -- król patrzy
				tlo = function(P)
					dyw(P, 0, P.h, { PAL.mapac, PAL.tusz, PAL.mapac }) gwiazdy(P, 30, P.h * .3, 7) blask(P.w * .68, P.h * .55, 20, P.h * .95, mie(PAL.mapac, PAL.fioletc, .8), 9) blask(P.w * .14, P.h * .86, 6, P.h * .36, c(PAL.zlotoc), 6)
				end,
				rys = function(P)
					-- małe ognisko w dali i wielki cień
					tarcza(P.w * .14, P.h * .86, 8 + floor(sin(P.t * 9) * 2), c(PAL.zloto)) tarcza(P.w * .14, P.h * .87, 4, c(PAL.blyskj)) Kx.pole({ { P.w * .19, P.h * .76 }, { P.w * .215, P.h * .9 }, { P.w * .165, P.h * .9 } }, INK)
					krolCien(P, P.w * .7, P.h * 1.02)
					drzewa(P, "las3", 0, { .3, .42, .97 }, P.h * 1.04, INK) nitka(P.w * .17, P.h * .92, P.w * .62, P.h * .84, 8, 4, P.t * 5, 4)
				end,
				pod = { { "But that night they were not alone.", "gl" } }, dym = { { "Who lit a fire... in MY woods?", .46, .3, .63, .5, r = "zly", od = .9, mw = 200 } }, zz = { { "CREEEAK", .87, .3, 5, PAL.fioletj, od = .5 } }, dz = { { "drewno", 1, .5, .5 }, { "wielkie", .6, .5, .5 }, { "g_byk", .7, .6, .9 } },
			},
		},
	},
}
Kx.O.las = LAS

-- ==================== LAS -> PUSTYNIA ====================
if Sf.pustynia then
	local Pu, Wo = require(script.Parent.Pustynia), require(script.Parent.Woz)
	local function grim(P, rot, k, an, f) k = floor(k * P.k * 20) / 20 return raz(`grim {rot} {k} {an} {f % 4}`, function() return Pu.grimalkin(rot, an, f, k) end) end
	local function pies(P, rot, k, an, f) k = floor(k * P.k * 20) / 20 return raz(`pies {rot} {k} {an} {f % 4}`, function() return Pu.pies(rot, an, f, true, k) end) end
	-- łańcuch od łapy do obroży
	local function lancuch(x0, y0, x1, y1, luz) local n = floor(sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2) / 8) for f = 1, 2 do for i = 0, n do local e = i / n local x, y = floor(x0 + (x1 - x0) * e), floor(y0 + (y1 - y0) * e + sin(e * pi) * luz) if f == 1 then O.pkt(x - 5, y - 4, 10, 8, INK) else O.pkt(x - 3, y - 2, 6, 4, i % 2 == 0 and c(PAL.stalj) or c(PAL.stal)) end end end end
	-- trzy psie łby w cieniu, m = jak szeroko otwarte pyski
	local function cerber(P, x, y, r, k, oczy, m)
		for q = -1, 1 do
			local a, b = x + q * r * 1.25, y + abs(q) * r * .35
			Kx.pole({ { a - r * .5, b }, { a + r * .5, b }, { x + q * r * .4 + r * .6, y + r * 2.6 }, { x + q * r * .4 - r * .6, y + r * 2.6 } }, k)
			tarcza(a, b, r * .62, k)
			for e = -1, 1, 2 do Kx.pole({ { a + e * r * .2 - r * .1, b - r * .4 }, { a + e * r * .62, b - r * 1.12 }, { a + e * r * .62 + (e > 0 and 0 or r * .3), b - r * .1 } }, k) end
			-- pysk
			local px = a + q * r * .3
			Kx.pole({ { px - r * .4, b + r * .05 }, { px + r * .4, b + r * .05 }, { px + r * .3, b + r * .62 }, { px - r * .3, b + r * .62 } }, k)
			Kx.pole({ { px - r * .28, b + r * .5 }, { px + r * .28, b + r * .5 }, { px + r * .24, b + r * .8 + m }, { px - r * .24, b + r * .8 + m } }, c(PAL.czerc))
			Kx.pole({ { px - r * .3, b + r * .74 + m }, { px + r * .3, b + r * .74 + m }, { px + r * .2, b + r * .98 + m }, { px - r * .2, b + r * .98 + m } }, k)
			for i = -2, 2 do Kx.pole({ { px + i * r * .11 - r * .05, b + r * .58 }, { px + i * r * .11 + r * .05, b + r * .58 }, { px + i * r * .11, b + r * .76 } }, PAP) end
			if oczy then for e = -1, 1, 2 do local ox, oy = a + e * r * .26, b - r * .12 Kx.pole({ { ox - r * .16, oy - e * r * -.09 }, { ox + r * .16, oy - e * r * .09 }, { ox + r * .1, oy + r * .1 }, { ox - r * .1, oy + r * .1 } }, c(PAL.czer)) O.pkt(floor(ox) - 2, floor(oy) - 1, 4, 4, c(PAL.blyskj)) end end
		end
	end
	local function piramida(x, y, r, a, b) for i = 0, floor(r) do O.pkt(floor(x - i * 1.15), floor(y - r + i), floor(i * 1.15), 1, c(a)) O.pkt(floor(x), floor(y - r + i), floor(i * 1.15), 1, c(b)) end for i = 1, 6 do local v = floor(r * i / 7) O.pkt(floor(x - v * 1.15), floor(y - r + v), floor(v * 1.15), 1, c(b)) end end
	-- kamienna tabliczka z bramą
	local function tablica(P, k, f) return raz(`tabl {k} {f} {P.k}`, function() return poza(24, k * P.k, function(o)
		o:m(0, 0, 0, 13, 2.6, 15, PAL.pskala) o:m(0, 0, 15, 9, 2.6, 2, PAL.pskala) o:m(0, -1.4, 1, 11, .4, 13, PAL.pskalaj)
		local z = f % 2 == 0 and PAL.pturkusj or PAL.oslonaj o:m(-3, -1.7, 2, 1.6, .4, 9, z) o:m(3, -1.7, 2, 1.6, .4, 9, z) o:m(0, -1.7, 10.4, 7.6, .4, 1.6, z) o:m(0, -1.7, 4, 2.4, .4, 4, z) o:m(0, -1.7, 12.6, 1.4, .4, 1.4, PAL.zloto)
	end) end) end
	-- wir w bramie czasu
	local function wir(P, x, y, r, t) O.wz(floor(x - r), floor(y - r), floor(2 * r), floor(2 * r), function(q, s) local a, b = q - r, s - r local d = sqrt(a * a + b * b) if d > r then return nil end if d > r - 5 then return INK end local v = floor((math.atan2(b, a) / pi * 3 + d / r * 4 - t * 1.6)) % 3 return v == 0 and c(PAL.pturkusj) or v == 1 and c(PAL.pturkus) or c(PAL.pindygo) end) tarcza(x, y, r * .16, PAP) end
	-- postać jednym kolorem, jak malunek na skale
	local function sylw(s, x, y, k) O.wz(floor(x) + s.ox, floor(y) + s.oy, s.w, s.h, function(q, r) local v = buffer.readu32(s.col, (r * s.w + q) * 4) if v == 0 then return nil end local j = v % 256 + v // 256 % 256 + v // 65536 % 256 return j < 190 and k or j > 560 and c(PAL.pterakj) or c(PAL.pterak) end) end
	-- ściana ze starym malowidłem: pasy znaków u góry i na dole
	local function skala(P)
		dyw(P, 0, P.h, { PAL.pskalaj, PAL.pskala, PAL.pskalaj }, 10)
		for _, y in { 0, P.h - 26 } do O.pkt(0, floor(y), P.w, 26, c(PAL.pskalac)) for i = 0, P.w // 30 do local x = i * 30 + 8 local v = i * 7 % 4
			if v == 0 then tarcza(x + 7, y + 13, 6, c(PAL.pskalaj)) elseif v == 1 then Kx.pole({ { x + 7, y + 6 }, { x + 15, y + 20 }, { x, y + 20 } }, c(PAL.pskalaj)) elseif v == 2 then for q = 0, 2 do O.pkt(x, floor(y) + 7 + q * 5, 14, 2, c(PAL.pskalaj)) end else O.pkt(x + 5, floor(y) + 5, 4, 16, c(PAL.pskalaj)) O.pkt(x, floor(y) + 9, 14, 4, c(PAL.pskalaj)) end
		end end
		local g = Random.new(3) for _ = 1, 26 do O.pkt(g:NextInteger(0, P.w), g:NextInteger(30, floor(P.h) - 30), g:NextInteger(8, 34), 2, c(PAL.pskala)) end
	end
	local function rybka(x, y, r, k) for f = 1, 2 do local d, b = f == 1 and 3 or 0, f == 1 and INK or c(k) tarcza(x + r * .4, y, r * .8 + d, b) tarcza(x - r * .3, y, r * .7 + d, b) Kx.pole({ { x - r * .7 + d, y }, { x - r * 2 - d, y + r + d }, { x - r * 2 - d, y - r - d } }, b) end O.pkt(floor(x + r * .7), floor(y - 3), 3, 3, INK) end
	Kx.O.pustynia = {
		tyt = "THE LOST SANDS", strony = {
			{
				{ tlo = function(P)
					promienie(P, P.w * .5, P.h * .42, 24, PAL.ppurpuraj, PAL.ppurpura, .03) blask(P.w * .5, P.h * .4, P.h * .26, P.h * .66, c(PAL.blyskj), 10) tarcza(P.w * .5, P.h * .4, P.h * .27, c(PAL.blyskj))
					cerber(P, P.w * .5, P.h * .26, P.h * .18, c(PAL.pnoc), true, 6)
					piramida(P.w * .16, P.h * .76, P.h * .42, PAL.kskalac, PAL.pnoc) piramida(P.w * .86, P.h * .76, P.h * .32, PAL.kskalac, PAL.pnoc)
					wydmy(P, P.h * .76, P.h * .07, PAL.kpiasek, PAL.kskalaj, 1)
					daj(grim(P, 20, 2.6, "smieje", 1), P.w * .76, P.h * .83) daj(pies(P, 30, 1.6, "warczy", 1), P.w * .87, P.h * .81) daj(kot(P, "dziad", 60, 2.2, "macha"), P.w * .25, P.h * .8) daj(kot(P, "ja", 22, 2.6, "gotowy"), P.w * .46, P.h * .81)
					okladka(P, 3, "THE LOST SANDS", "SAND IN EVERY PAW. A DOG IN EVERY SHADOW.")
				end },
			},
			{ u = "3b",
				{ -- pień króla pęka
					tlo = function(P)
						dyw(P, 0, P.h * .7, { PAL.fioletc, PAL.l5lis, PAL.l5lisj, PAL.l5kwiat }) drzewa(P, "las5", 0, { .02, .14, .27, .72, .86, .99 }, P.h * .74, mie(PAL.fioletc, PAL.l5lis, .3))
						O.pkt(0, floor(P.h * .7), P.w, P.h, c(PAL.l5sciol)) O.pkt(0, floor(P.h * .7), P.w, 3, INK) blask(P.w * .5, P.h * .62, 30, P.h * .7, c(PAL.pturkusj), 9)
					end,
					rys = function(P)
						local x, y, r = P.w * .5, P.h * .94, P.h * .34
						local e = min(1, P.t / .5)
						-- dwie połowy pnia rozchylają się, w środku świeci kamienna tabliczka
						for i = 0, 7 do local a = i * pi / 4 + P.t * .5 Kx.pole({ { x, y - r }, { x + cos(a) * P.h, y - r + sin(a) * P.h }, { x + cos(a + .16) * P.h, y - r + sin(a + .16) * P.h } }, c(PAL.oslonaj)) end
						for q = -1, 1, 2 do
							local d = q * (8 + e * r * .5)
							local p = { { x + d - r * .55, y - r * (q < 0 and .8 or 1.05) }, { x + d + r * .55, y - r * (q < 0 and 1.05 or .8) }, { x + d + r * .7, y }, { x + d - r * .7, y } }
							Kx.pole(p, INK) 
							Kx.pole({ { p[1][1] + 4, p[1][2] + 5 }, { p[2][1] - 4, p[2][2] + 5 }, { p[3][1] - 5, y - 4 }, { p[4][1] + 5, y - 4 } }, c(PAL.pien))
							for i = -2, 2 do O.pkt(floor(x + d + i * r * .2), floor(y - r * .6), 4, floor(r * .4 + i % 2 * 12), c(PAL.wieko)) end
						end
						daj(tablica(P, 4, floor(P.t * 4)), x, y - 14 - e * r * .7 - sin(P.t * 3) * 4)
						pylki(P, 14, PAL.l5lisj, 40, 5)
					end,
					dym = { { "He had a STONE in his tummy?", .22, .5, .02, .72, od = .9, mw = 150 } }, pod = { { "The king of the woods is beaten. His old stump cracks open...", "gl" } }, zz = { { "KRAKK!", .8, .3, 6, PAL.zloto, od = .25 } }, dz = { { "rozpad", 1, .7, .25 }, { "g_drzewopada", .8, 1.1, .1 } },
				},
				{ -- mapa
					tlo = function(P) dyw(P, 0, P.h, { PAL.mapac, PAL.mapa, PAL.fioletc }) drzewa(P, "oboz", 0, { .05, .3, .6, .9 }, P.h * .72, mie(PAL.mapac, PAL.fioletc, .3)) O.pkt(0, floor(P.h * .72), P.w, P.h, c(PAL.drzewo1)) O.pkt(0, floor(P.h * .72), P.w, 3, INK) blask(P.w * .5, P.h * .6, 10, P.h * .6, mie(PAL.drzewo1, PAL.pturkusj, .7), 7) end,
					rys = function(P)
						daj(kot(P, "dziad", 62, 2.9, "wskazuje", P.t * 2), P.w * .25, P.h * .97) daj(tablica(P, 2.6, floor(P.t * 4)), P.w * .54, P.h * .86 + sin(P.t * 3) * 3) daj(kot(P, "ja", -30, 2.2, "stoi", P.t * 3), P.w * .8, P.h * .98)
					end,
					dym = { { "Whiskers and fishbones! THE GATE OF TIME is real. It sleeps under the desert!", .6, .2, .34, .42, mw = 210 }, { "Gates can sleep?", .84, .5, .8, .64, od = 1.4, mw = 120 } }, dz = { { "g_gong", .5, 1.2 } },
				},
				{ -- legenda o bramie
					tlo = function(P) skala(P) end,
					rys = function(P)
						local x, y, r = P.w * .5, P.h * .6, P.h * .3
						wir(P, x, y, r, P.t * .5) for i = 0, 11 do local a = i * pi / 6 tarcza(x + cos(a) * r * 1.14, y + sin(a) * r * 1.14, 7, c(PAL.pterakc)) end
						local s = kot(P, "maly", 0, 2.4, "rece", 2) sylw(s, P.w * .33, P.h * .9, c(PAL.pterakc)) Kx.pole({ { P.w * .33 - 22, P.h * .9 - 128 * P.k }, { P.w * .33 + 22, P.h * .9 - 128 * P.k }, { P.w * .33 + 26, P.h * .9 - 144 * P.k }, { P.w * .33 - 26, P.h * .9 - 144 * P.k } }, c(PAL.zloto))
						for i = 0, 5 do sylw(kot(P, "maly", 0, 1.1, "rece", floor(P.t * 4) + i), P.w * (i < 2 and .1 + i * .1 or .5 + i * .085), P.h * .9 - abs(sin(P.t * 5 + i)) * 8, c(PAL.pterakc)) end
					end,
					pod = { { "Long, long ago the FIRST CAT built a gate that opens on any day that ever was.", "gl", mw = 360 } }, dym = { { "IT WORKS!", .2, .42, .29, .58, od = .7, r = "krzyk", mw = 150 }, { "Can we go back to breakfast?", .84, .24, .8, .62, od = 1.4, mw = 190 } }, dz = { { "g_gong", .5, .8 }, { "g_portal", .5, 1.1, .4 } },
				},
			},
			{
				{ -- uśpiony pies
					sam = true, tlo = function(P) skala(P) end,
					rys = function(P)
						local b = sin(P.t * 1.5) * 5
						cerber(P, P.w * .74, P.h * .4 + b, P.h * .2, c(PAL.pterakc), false, 2)
						for i = 0, 5 do local e = (P.t * .5 + i / 6) % 1 O.napisSr("Z", floor(P.w * (.62 + i % 3 * .12) + sin(e * 6) * 10), floor(P.h * (.36 - e * .28)), c(PAL.pindygo), 3 + i % 2) end
						for i = 0, 5 do sylw(kot(P, "maly", 40, 1.3, i % 2 == 0 and "rece" or "macha", floor(P.t * 3) + i), P.w * (.07 + i * .08), P.h * (.88 + i % 2 * .05) - abs(sin(P.t * 3 + i)) * 5, c(PAL.pterakc)) end
					end,
					pod = { { "It took all the cats of the world and nine nights to sing CERBERUS to sleep.", "gl", mw = 340 } }, dym = { { "Sleep, big doggy, sleep...", .2, .46, .16, .68, od = .6, mw = 190 }, { "All three of you.", .46, .54, .42, .7, od = 1.4, r = "cicho", mw = 130 } }, dz = { { "g_dzwon", .4, 1.4 } },
				},
				{ -- Grimalkin
					tlo = function(P)
						dyw(P, 0, P.h * .8, { PAL.pnoc, PAL.pgrim, PAL.ppurpura, PAL.pgrimj }) promienie(P, P.w * .34, P.h * .5, 16, PAL.pgrim, PAL.ppurpura) tarcza(P.w * .32, P.h * .44, P.h * .36, c(PAL.pgrimb)) blask(P.w * .32, P.h * .44, P.h * .36, P.h * .54, c(PAL.pgrimb), 8)
						wydmy(P, P.h * .84, P.h * .05, PAL.pnoc, PAL.pgrimj, 2)
					end,
					rys = function(P)
						if P.t % 1.7 < .12 or P.t < .1 then O.lamana({ { P.w * .86, 0 }, { P.w * .8, P.h * .2 }, { P.w * .87, P.h * .3 }, { P.w * .79, P.h * .62 } }, c(PAL.pgrimb), 5) end
						local f = floor(P.t * 6)
						daj(pies(P, -58, 2.1, "zapiera", f), P.w * .72, P.h * .96) lancuch(P.w * .4, P.h * .72, P.w * .63, P.h * .8, 14)
						daj(grim(P, 20, 3.4, "smieje", f), P.w * .3, P.h * .98)
						
					end,
					pod = { { "But an old enemy of all cats was looking for it too. His name is GRIMALKIN.", "gp", mw = 250 } }, dym = { { "The gate is MINE!", .72, .5, .4, .6, r = "zly", od = .4 } }, dz = { { "grom", 1, .9 }, { "g_smiechM", 1, .8, .4 } },
				},
				{ -- plan
					tlo = function(P)
						dyw(P, 0, P.h, { PAL.tusz, PAL.ogienc, PAL.czerc, PAL.czer }) kreski(P, P.w * .5, P.h * .55, P.h * .72, PAL.tusz, 8)
					end,
					rys = function(P)
						local dr = P.t < 1 and sin(P.t * 60) * 3 or 0
						cerber(P, P.w * .5 + dr, P.h * .42 + sin(P.t * 1.6) * 4, P.h * .235, INK, true, 4 + sin(P.t * 3) * 6)
						for i = 0, 1 do tarcza(P.w * .5, P.h * .9, P.h * (.17 - i * .02), i == 0 and INK or c(PAL.ogienj)) end daj(pies(P, 30, 2, "siedzi", floor(P.t * 4)), P.w * .5, P.h * .98)
						pylki(P, 16, PAL.ogienj, 24, 3)
					end,
					pod = { { "His plan: go back in time and wake CERBERUS, the giant hound of the underworld.", "gl" } }, dym = { { "Woof?", .68, .8, .56, .84, od = .9 } }, zz = { { "GRRRR", .82, .56, 5, PAL.blyskj, od = .45 } }, dz = { { "g_lew", 1.2, .6, .45 }, { "g_wilk", .4, 1.8, .9 } },
				},
			},
			{ u = "3b",
				{ -- budowa wozu
					tlo = function(P) dyw(P, 0, P.h * .72, { PAL.nieb, PAL.niebj, PAL.krem }) drzewa(P, "oboz", 0, { .02, .17, .82, .98 }, P.h * .75) O.pkt(0, floor(P.h * .72), P.w, P.h, c(PAL.drzewo2)) O.pkt(0, floor(P.h * .72), P.w, 3, INK) end,
					rys = function(P)
						local s = Wo.woz(45, 0, 0) local x, y = P.w * .5, P.h * .93
						local d = (P.t % .5 < .08 and 3 or 0) O.plat(s, floor(x) + s.ox + d, floor(y) + s.oy)
						daj(kot(P, "o_skaut", 60, 1.6, "rece", P.t * 9), P.w * .16, P.h * .96) daj(kot(P, "sklep", -30, 1.5, "niesie", P.t * 8), P.w * .86, P.h * .97) daj(pudlo(P, 1.4, 4), P.w * .86, P.h * .97 - 72 * P.k)
						for i = 0, 5 do local a = i * 1.05 + P.t * 3 O.gwiazdka(floor(P.w * .3 + cos(a) * 26), floor(P.h * .5 + sin(a) * 18), 4, c(PAL.zloto)) end
					end,
					pod = { { "There was no time to lose.", "gl" } }, zz = { { "BANG!", .22, .42, 5, PAL.czer, od = .2 }, { "BANG!", .42, .2, 5, PAL.czer, od = .5 } }, dym = { { "The bathtub again?!", .82, .13, .85, .56, od = .9 } }, dz = { { "drewno", 1, .8, .2 }, { "drewno", 1, .95, .5 } },
				},
				{ -- wielbłąd pluje
					tlo = function(P) promienie(P, P.w * .3, P.h * .5, 18, PAL.pturkusj, PAL.pturkus) kreski(P, P.w * .5, P.h * .5, P.h * .75, PAL.papier, 3) end,
					rys = function(P)
						local s = Wo.wielblad(45, P.t % .5 < .25 and -2 or -1) local k = 2.1 * P.k
						O.ikonaSk(s, floor(P.w * .26), floor(P.h * .66), k)
						local e = min(1, max(0, P.t - .5) / .35)
						if e > 0 then local x, y = P.w * (.46 + .34 * e), P.h * (.55 - sin(e * pi) * .16 + e * .16) for i = 0, 4 do tarcza(x - i * 9, y + i % 2 * 7 - 3, 8 - i, INK) tarcza(x - i * 9, y + i % 2 * 7 - 3, 5 - i, c(PAL.pturkusj)) end end
						daj(kot(P, "ja", -30, 2.2, e >= 1 and "boi" or "macha", P.t * 5), P.w * .82, P.h * .98)
						if e >= 1 then for i = 0, 6 do local a = i * .9 tarcza(P.w * .8 + cos(a) * (16 + i * 3), P.h * .7 + sin(a) * 20, 6, INK) tarcza(P.w * .8 + cos(a) * (16 + i * 3), P.h * .7 + sin(a) * 20, 4, c(PAL.pturkusj)) end end
					end,
					dym = { { "Nice camel!", .84, .36, .82, .6, od = .1, mw = 120 } }, pod = { { "This is HUMPHREY. He pulls the wagon. He also spits.", "gl", mw = 230 } }, zz = { { "PTOO!", .6, .24, 6, PAL.pturkusj, od = .5 } }, dz = { { "g_plusk", 1, 1.3, .7 } },
				},
				{ -- ktoś śpi
					tlo = function(P)
						dyw(P, 0, P.h * .66, { PAL.nieb, PAL.niebj, PAL.krem }) tarcza(P.w * .86, P.h * .26, P.h * .11, c(PAL.blyskj)) drzewa(P, "oboz", 0, { .02, .11, .3, .44, .97 }, P.h * .7) O.pkt(0, floor(P.h * .66), P.w, P.h, c(PAL.drzewo2)) O.pkt(0, floor(P.h * .66), P.w, 3, INK)
						Kx.pole({ { P.w * .5, P.h * .78 }, { P.w * 1.02, P.h * .7 }, { P.w * 1.02, P.h * .84 }, { P.w * .5, P.h * .94 } }, c(PAL.kpiasek))
					end,
					rys = function(P)
						daj(pudlo(P, 2, 1), P.w * .2, P.h * .97) daj(kot(P, "spioch", 30, 1.9, "spi", P.t), P.w * .2, P.h * .97 - 40 * P.k)
						for i = 0, 2 do local e = (P.t * .5 + i / 3) % 1 O.napisSr("Z", floor(P.w * .25 + e * 60), floor(P.h * (.56 - e * .3)), PAP, 2 + i) end
						local s = Wo.woz(45, 4, floor(P.t * 9) % 4) local k = .62 local x, y = P.w * .7 + min(60, P.t * 12), P.h * .84
						O.ikonaSk(s, floor(x), floor(y - s.h * k * .4 - abs(sin(P.t * 6)) * 3), k)
						for i = 0, 4 do local e = (P.t * 1.1 + i / 5) % 1 chmura(x - 70 - e * 70, y - 4 - e * 12, 3 + e * 8, c(PAL.krem)) end
					end,
					pod = { { "They packed everything. Almost.", "gl" } }, dym = { { "Did we forget something?", .56, .2, .66, .5, od = .7, mw = 190 }, { "No, no. Drive!", .85, .36, .74, .56, od = 1.5, mw = 150 } }, dz = { { "woz", 1, 1.1 }, { "g_wielblad", .6, 1.1, 1.5 } },
				},
			},
			{
				{ -- jazda przez wydmy
					tlo = function(P)
						dyw(P, 0, P.h * .72, { PAL.pindygo, PAL.ppurpuraj, PAL.czerj, PAL.blyskj }) tarcza(P.w * .72, P.h * .5, P.h * .2, c(PAL.blyskj)) blask(P.w * .72, P.h * .5, P.h * .2, P.h * .36, c(PAL.blyskj), 7)
						wydmy(P, P.h * .62, P.h * .1, PAL.ppurpuraj, PAL.czerj, .4)
					end,
					rys = function(P)
						wydmy(P, P.h * .82, P.h * .03, PAL.kpiasek, PAL.kskalaj, 2 + P.t * .5)
						local d = floor(P.t * 90) local x, y = floor(P.w * .36), floor(P.h * .95)
						local g = floor(abs(sin(P.t * 5)) * 3)
						local w = Wo.wielblad(45, d // 17 % 8) O.plat(w, x + 214 + w.ox, y + w.oy)
						local s = Wo.woz(45, 4, d // 9 % 4) O.plat(s, x + s.ox, y + s.oy - g) O.napisSr("ADVENTURE", x + 1, y - 95 - g, PAP, 2)
						for i = 0, 4 do local e = (P.t * 1.1 + i / 5) % 1 chmura(x - 100 - e * 80, y - 6 - e * 14, 3 + e * 9, c(PAL.krem)) end
					end,
					pod = { { "Day one.", "gl" } }, dym = { { "Are we there yet?", .34, .3, .3, .52, od = .4 }, { "NO.", .8, .3, .78, .5, od = 1 } }, dz = { { "woz", 1, 1 }, { "g_wielblad", .8, 1, .4 } },
				},
				{ -- upał
					tlo = function(P) promienie(P, P.w * .7, P.h * .16, 22, PAL.blyskj, PAL.zloto, .02) tarcza(P.w * .7, P.h * .16, P.h * .14, PAP) wydmy(P, P.h * .7, P.h * .06, PAL.kpiasek, PAL.kskalaj, 1) end,
					rys = function(P)
						daj(kot(P, "zaklinacz", 40, 1.9, "siedzi", P.t), P.w * .27, P.h * .97) daj(kot(P, "sklep", -35, 1.8, "siedzim", P.t * 6), P.w * .72, P.h * .98)
						for i = 0, 5 do local e = (P.t * .9 + i / 6) % 1 local x = P.w * (i % 2 == 0 and .27 or .72) + (i - 2.5) * 13 tarcza(x, P.h * .56 + e * P.h * .3, 4, INK) tarcza(x, P.h * .56 + e * P.h * .3, 2, c(PAL.niebj)) end
					end,
					pod = { { "Day five.", "gl" } }, dym = { { "I am melting.", .32, .34, .29, .58, od = .3, mw = 130 }, { "That is your ice cream.", .74, .3, .72, .56, od = 1.1, mw = 140 } }, dz = { { "g_plusk", .5, 1.4, .8 } },
				},
				{ -- miraż
					tlo = function(P) dyw(P, 0, P.h * .7, { PAL.ppurpuraj, PAL.czerj, PAL.blyskj }) wydmy(P, P.h * .66, P.h * .05, PAL.kpiasek, PAL.kskalaj, 4) end,
					rys = function(P)
						-- ryba, której nie ma: faluje jak gorące powietrze
						local x, y, r = P.w * .7, P.h * .5, P.h * .19
						for v = -floor(r), floor(r), 2 do
							local d = sin(v * .16 + P.t * 6) * 5 local s = sqrt(r * r - v * v) * 1.5 local yy = floor(y + v)
							O.pkt(floor(x - s + d), yy, floor(2 * s), 1, c(PAL.pturkusj)) O.pkt(floor(x + r * 1.3 + d), yy, floor(abs(v) * .9) + 8, 1, c(PAL.pturkus))
						end
						tarcza(x - r * .8, y - r * .2, 7, INK) tarcza(x - r * .8, y - r * .25, 3, PAP)
						daj(kot(P, "rybak", 50, 2.1, "biegnie", P.t * 9), P.w * .22, P.h * .97) daj(kot(P, "dziad", 40, 1.3, "wskazuje", P.t), P.w * .5, P.h * .99)
					end,
					pod = { { "Day seven.", "gl" } }, dym = { { "A GIANT FISH!", .36, .2, .26, .56, od = .3, r = "krzyk", mw = 150 }, { "That is a rock.", .84, .84, .56, .84, od = 1.1, mw = 140 } }, dz = { { "g_wiatr", .6, 1.1 } },
				},
				{ -- ślady
					tlo = function(P)
						dyw(P, 0, P.h * .4, { PAL.pindygo, PAL.ppurpura, PAL.ppurpuraj }) wydmy(P, P.h * .4, P.h * .04, PAL.kpiasek, PAL.kskalaj, 2)
						-- psie łapy w piasku i ślad łańcucha obok
						for i = 0, 6 do
							local x, y, k = P.w * (.96 - i * .13), P.h * (.54 + i * .055) + i % 2 * 16, .75 + i * .09
							tarcza(x, y, 9 * k, c(PAL.kskalac)) for q = -1, 1 do tarcza(x + q * 9 * k, y - (12 - abs(q) * 3) * k, 4 * k, c(PAL.kskalac)) end
							for q = 0, 3 do O.pkt(floor(x - q * 15 * k), floor(y + 30 * k + q * 2), floor(8 * k), 4, c(PAL.kskalac)) end
						end
					end,
					rys = function(P)
						daj(kot(P, "ja", 40, 2.3, "wskazuje", P.t * 2), P.w * .22, P.h * .99) O.gwiazdka(floor(P.w * .6), floor(P.h * .62), 5 + floor(sin(P.t * 6) * 2), PAP)
					end,
					pod = { { "And then, on day nine...", "gl" } }, dym = { { "Paw prints. And a chain. HE is here.", .56, .27, .26, .66, od = .5, mw = 190 } }, dz = { { "werbel", .6, .8, .4 } },
				},
			},
			{
				{ -- Grimalkin przed nimi
					sam = true, tlo = function(P)
						dyw(P, 0, P.h * .84, { PAL.pnoc, PAL.pgrim, PAL.ppurpura }) gwiazdy(P, 50, P.h * .5, 8) piramida(P.w * .84, P.h * .8, P.h * .5, PAL.kskalac, PAL.pnoc) blask(P.w * .84, P.h * .3, 4, P.h * .2, c(PAL.pturkusj), 6)
						tarcza(P.w * .36, P.h * .4, P.h * .27, c(PAL.pgrimb)) wydmy(P, P.h * .82, P.h * .05, PAL.pnoc, PAL.pgrimj, 2)
					end,
					rys = function(P)
						local f = floor(P.t * 6)
						daj(pies(P, -58, 1.7, "zapiera", f), P.w * .24, P.h * .96) lancuch(P.w * .27, P.h * .84, P.w * .4, P.h * .8, 10) daj(grim(P, 40, 2.5, "ciagnie", f), P.w * .42, P.h * .98)
					end,
					pod = { { "Someone was already ahead of them.", "gl" } }, dym = { { "Faster, my little monster! Soon you will have THREE heads!", .6, .26, .45, .62, r = "zly", od = .5, mw = 230 }, { "Three dinners?", .13, .5, .21, .74, od = 1.6, r = "mysl", mw = 130 } }, dz = { { "g_wiatr", .7, .8 }, { "g_smiechM", .9, .9, .5 }, { "g_wilk", .4, 1.8, 1.6 } },
				},
				{ -- nowy obóz
					tlo = function(P)
						dyw(P, 0, P.h * .84, { PAL.pnoc, PAL.pindygo, PAL.ppurpura }) gwiazdy(P, 60, P.h * .55, 4) ksiezyc(P.w * .2, P.h * .3, P.h * .09)
						piramida(P.w * .68, P.h * .74, P.h * .42, PAL.kskalac, PAL.pnoc) blask(P.w * .68, P.h * .32, 4, P.h * .16, c(PAL.pturkusj), 6) tarcza(P.w * .68, P.h * .32, 5, PAP)
						wydmy(P, P.h * .76, P.h * .04, PAL.kpiasekd, PAL.kpiasek, 3) blask(P.w * .5, P.h * .9, 30, P.h * .5, mie(PAL.kpiasek, PAL.ogienj, .4), 7)
					end,
					rys = function(P)
						local o = Ob.ogien(floor(P.t * 9) % 8) local s = 1.5 * P.k O.ikonaSk(o, floor(P.w * .5), floor(P.h * .93 - o.h * s * .42), s)
						daj(kot(P, "dziad", 60, 2.1, "siedzi", P.t * 2), P.w * .27, P.h * .97) daj(kot(P, "ja", -40, 1.9, "siedzi", P.t * 2), P.w * .72, P.h * .98)
					end,
					pod = { { "...a new home: THE CARAVAN.", "gp" } }, dym = { { "The gate is out there, kitten. Find it before he does.", .36, .42, .3, .6, mw = 200 } }, dz = { { "ogien", .8, .8 } },
				},
				{ -- kto pierwszy
					tlo = function(P) promienie(P, P.w * .5, P.h * .55, 20, PAL.pturkus, PAL.pindygo) kreski(P, P.w * .5, P.h * .6, P.h * .7, PAL.pturkusj, 11) end,
					rys = function(P)
						daj(kot(P, "ja", 20, 2.9, "gotowy", P.t * 3), P.w * .45, P.h * 1.02) daj(kot(P, "spioch", -25, 1.6, "spi", P.t), P.w * .84, P.h * .98)
					end,
					dym = { { "Then we have to be FASTER!", .36, .27, .43, .56, r = "krzyk", mw = 200 }, { "Zzz... are we there yet?", .82, .5, .84, .72, od = 1, mw = 130 } }, dz = { { "rzmiecz", .8, 1 }, { "wiwat", .5, 1, .3 } },
				},
			},
		},
	}
	-- ==================== PO SFINKSIE ====================
	local LAT = Sf.L[4] ~= nil -- gdy jest już średniowiecze, brama prowadzi osiemset lat wstecz (dalszy ciąg w Opowiesci2.luau)
	Kx.O.brama = {
		tyt = "THROUGH THE GATE", strony = {
			{
				{ tlo = function(P) -- okładka
					promienie(P, P.w * .5, P.h * .42, 26, PAL.pindygo, PAL.pnoc, .02) blask(P.w * .5, P.h * .42, P.h * .3, P.h * .8, c(PAL.pturkus), 10) wir(P, P.w * .5, P.h * .42, P.h * .36, .2)
					for i = 0, 11 do local a = i * pi / 6 local x, y = P.w * .5 + cos(a) * P.h * .41, P.h * .42 + sin(a) * P.h * .41 tarcza(x, y, 13, INK) tarcza(x, y, 9, c(i % 3 == 0 and PAL.czer or PAL.zloto)) end
					wydmy(P, P.h * .78, P.h * .04, PAL.kpiasekd, PAL.kpiasek, 1)
					daj(grim(P, 30, 2.1, "smieje", 1), P.w * .82, P.h * .82) daj(pies(P, -30, 1.5, "siedzi", 1), P.w * .71, P.h * .82) daj(kot(P, "dziad", 60, 2.2, "wskazuje"), P.w * .2, P.h * .81) daj(kot(P, "maly", 40, 1.4, "rece", 2), P.w * .32, P.h * .81) daj(kot(P, "ja", 22, 2.6, "gotowy"), P.w * .49, P.h * .82)
					okladka(P, 4, "THROUGH THE GATE", LAT and "MIND THE STEP. IT IS 800 YEARS DEEP." or "MIND THE STEP. IT IS 3000 YEARS DEEP.")
				end },
			},
			{
				{ -- brama otwarta
					tlo = function(P) mur(P, P.h * .8, PAL.kskala, PAL.kskalac) O.pkt(0, floor(P.h * .8), P.w, P.h, c(PAL.kpiasekd)) O.pkt(0, floor(P.h * .8), P.w, 3, INK) blask(P.w * .5, P.h * .48, P.h * .3, P.h * .8, c(PAL.pturkusj), 9) end,
					rys = function(P) wir(P, P.w * .5, P.h * .48, P.h * .34, P.t) for i = 0, 11 do local a = i * pi / 6 + P.t * .1 local x, y = P.w * .5 + cos(a) * P.h * .39, P.h * .48 + sin(a) * P.h * .39 tarcza(x, y, 10, INK) tarcza(x, y, 7, c(i % 3 == 0 and PAL.czer or PAL.zloto)) end daj(kot(P, "ja", 200, 2, "stoi", P.t * 3), P.w * .5, P.h * .99) end,
					dym = { { "It is so shiny...", .28, .5, .46, .74, od = .9, mw = 140 } }, pod = { { "The Sphinx sleeps again. Behind her, the GATE OF TIME is wide open.", "gl" } }, zz = { { "VWOOOM", .76, .62, 5, PAL.pturkusj, od = .3 } }, dz = { { "g_portal", 1, .8 } },
				},
				{ -- za późno
					tlo = function(P) dyw(P, 0, P.h, { PAL.pindygo, PAL.pturkus, PAL.pindygo }) kreski(P, P.w * .55, P.h * .5, P.h * .5, PAL.pturkusj, 6) end,
					rys = function(P) local f, q = floor(P.t * 7), min(1, P.t / 6) wir(P, P.w * .52, P.h * .45, P.h * .42, P.t * 1.5) daj(pies(P, -60, 1.6, "zapiera", f), P.w * .74, P.h * .92) lancuch(P.w * .55, P.h * .62, P.w * .69, P.h * .78, 6) daj(grim(P, 30, 3.2 - .8 * floor(q * 4) / 4, "ciagnie", f), P.w * .44, P.h * .96) end,
					dym = { { LAT and "Too late, kittens! Eight hundred years too late!" or "Too late, kittens! Three thousand years too late!", .3, .2, .43, .36, r = "zly", mw = 190 }, { "STOP HIM!", .16, .72, -.02, .9, od = 1.1, r = "krzyk", mw = 130 } }, dz = { { "g_smiechM", 1, .75 } },
				},
				{ -- piesek się ogląda
					tlo = function(P) dyw(P, 0, P.h, { PAL.pindygo, PAL.pturkus, PAL.pturkusj }) blask(P.w * .5, P.h * .6, 40, P.h * .7, PAP, 8) end,
					rys = function(P)
						local f = floor(P.t * 3) daj(pies(P, 25, 3, "siedzi", f), P.w * .46, P.h * .95) lancuch(P.w * .56, P.h * .7, P.w * 1.04, P.h * .56, 12)
						pylki(P, 14, PAL.papier, 30, 4)
					end,
					pod = { { "The little dog looked back. Just once.", "gl" } }, dym = { { "They looked like nice cats.", .68, .3, .5, .56, od = .8, r = "mysl", mw = 170 } }, dz = { { "g_wilk", .4, 1.8, .5 } },
				},
			},
			{
				{ -- przeszłość
					tlo = function(P) dyw(P, 0, P.h, { PAL.tusz, PAL.czerc, PAL.czer, PAL.ogienj }) end,
					rys = function(P) cerber(P, P.w * .5 + (P.t < .8 and sin(P.t * 60) * 3 or 0), P.h * .38, P.h * .27, INK, P.t > .5, 4 + abs(sin(P.t * 2.4)) * 10) wydmy(P, P.h * .92, P.h * .03, PAL.tusz, PAL.czerc, 1) end,
					dym = { { "Which one of us woke up?", .84, .24, .64, .4, od = 1.6, r = "zly", mw = 170 } }, pod = { { "Far, far back in time, something growled. Three times.", "gl" } }, zz = { { "GRR", .16, .7, 5, PAL.blyskj, od = .4 }, { "GRR", .5, .86, 5, PAL.blyskj, od = .7 }, { "GRRR!", .8, .72, 6, PAL.blyskj, od = 1 } }, dz = { { "g_lew", 1, .7, .4 }, { "g_lew", 1, .6, .7 }, { "g_lew", 1.2, .5, 1 } },
				},
				{ -- próba z rybą
					tlo = function(P) mur(P, P.h * .8, PAL.kskala, PAL.kskalac) O.pkt(0, floor(P.h * .8), P.w, P.h, c(PAL.kpiasekd)) O.pkt(0, floor(P.h * .8), P.w, 3, INK) blask(P.w * .82, P.h * .46, P.h * .2, P.h * .6, c(PAL.pturkusj), 8) end,
					rys = function(P)
						wir(P, P.w * .84, P.h * .5, P.h * .3, P.t) daj(kot(P, "rybak", 50, 2.1, P.t < .4 and "wskazuje" or "rece", P.t * 3), P.w * .2, P.h * .98) daj(kot(P, "dziad", 50, 1.6, "stoi", P.t * 2), P.w * .42, P.h * .97)
						local e = min(1, max(0, P.t - .3) / .7) if e < 1 then rybka(P.w * (.26 + .58 * e), P.h * (.6 - sin(e * pi) * .26 - e * .1), 13 * (1 - e * .5), PAL.niebj) end
					end,
					dym = { { "Is it safe?", .5, .17, .43, .6, od = .2, mw = 130 }, { "Let us ask a fish.", .22, .34, .2, .56, od = .9, mw = 130 } }, zz = { { "FLOP!", .84, .5, 5, PAL.zloto, od = 1.1 } }, dz = { { "rzut", 1, 1, .3 }, { "g_plusk", 1, 1.2, 1.1 } },
				},
				{ -- ryba wraca
					tlo = function(P) promienie(P, P.w * .5, P.h * .55, 20, PAL.pturkusj, PAL.krem) kreski(P, P.w * .5, P.h * .5, P.h * .7, PAL.papier, 9) end,
					rys = function(P)
						-- ości ryby sprzed trzech tysięcy lat
						local x, y = P.w * .5, P.h * .5 + sin(P.t * 3) * 5
						for faza = 1, 2 do local d, k = faza == 1 and 4 or 0, faza == 1 and INK or PAP
							O.pkt(floor(x - 60 - d), floor(y - 3 - d), 110 + 2 * d, 7 + 2 * d, k) for i = 0, 4 do local h = 24 - i * 3 O.pkt(floor(x - 22 + i * 14 - d), floor(y - h - d), 6 + 2 * d, 2 * h + 2 * d, k) end
							tarcza(x - 56, y, 24 + d, k) Kx.pole({ { x + 44 - d, y }, { x + 78 + d, y - 28 - d }, { x + 78 + d, y + 28 + d } }, k) end
						tarcza(x - 62, y - 4, 7, INK)
						daj(kot(P, "rybak", 40, 1.9, "boi"), P.w * .17, P.h * .99) daj(kot(P, "ja", -40, 1.9, "stoi", P.t * 3), P.w * .84, P.h * .99)
					end,
					pod = { { LAT and "The fish came back eight hundred years late." or "The fish came back three thousand years late.", "gl" } }, dym = { { "Kevin...", .2, .38, .18, .62, od = .6, mw = 120 }, { "He aged well.", .78, .3, .83, .6, od = 1.3, mw = 140 } }, dz = { { "osc", 1, .8, .1 }, { "g_miech", .4, .8, .6 } },
				},
			},
			{
				{ -- ostatnia narada
					tlo = function(P) mur(P, P.h * .8, PAL.kskala, PAL.kskalac) O.pkt(0, floor(P.h * .8), P.w, P.h, c(PAL.kpiasekd)) O.pkt(0, floor(P.h * .8), P.w, 3, INK) blask(P.w * .5, P.h * .4, P.h * .2, P.h * .6, c(PAL.pturkusj), 9) end,
					rys = function(P)
						wir(P, P.w * .5, P.h * .38, P.h * .25, P.t) for i, q in { { "zaklinacz", .15, 160 }, { "dziad", .33, 170 }, { "ja", .52, 180 }, { "hydraulik", .7, 190 }, { "rybak", .87, 200 } } do daj(kot(P, q[1], q[3], 1.7, "stoi", P.t * 2 + i * 2), P.w * q[2], P.h * (.95 + i % 2 * .03)) end
					end,
					dym = { { "If he wakes that dog, there will be no cats. Not even us.", .36, .12, .34, .7, od = .2, mw = 262 }, { "So we go after him.", .72, .62, .56, .74, od = 1.4, mw = 150 } }, dz = { { "g_portal", .6, .8 } },
				},
				{ -- ciąg dalszy
					tlo = function(P) promienie(P, P.w * .5, P.h * .6, 20, PAL.pturkusj, PAL.krem) blask(P.w * .5, P.h * .6, 20, P.h * .6, PAP, 8) end,
					rys = function(P)
						daj(kot(P, "sklep", 20, 1.7, "stoi", P.t * 2), P.w * .86, P.h * .78) daj(kot(P, "k_maly", 10, 1.1, "rece", P.t * 8), P.w * .16, P.h * .8) daj(kot(P, "dziad", 55, 2.2, "stoi", P.t * 2), P.w * .32, P.h * .82) daj(kot(P, "ja", 20, 2.3, "gotowy", P.t * 3), P.w * .62, P.h * .83)
					end,
					dym = { { "Well, kitten. Start packing. Again.", .42, .16, .36, .4 }, { "NOT THE BATHTUB!", .78, .34, .85, .5, od = 1.1, r = "krzyk", mw = 170 } }, zz = { { "TO BE CONTINUED", .5, .93, 4, PAL.zloto, od = .7 } }, dz = { { "poziom", .6, .8, .7 } },
				},
			},
		},
	}
	-- dalsze strefy: te same pędzle i postacie
	if LAT then
		require(script.Parent.Opowiesci2)(Kx, {
			mie = mie, dyw = dyw, promienie = promienie, kreski = kreski, tarcza = tarcza, blask = blask, gwiazdy = gwiazdy, ksiezyc = ksiezyc, raz = raz, kot = kot, daj = daj, cien = cien, poza = poza, pudlo = pudlo, klebek = klebek,
			nitka = nitka, pylki = pylki, chmura = chmura, mur = mur, okladka = okladka, ulica = ulica, grim = grim, pies = pies, lancuch = lancuch, cerber = cerber, wir = wir, sylw = sylw, skala = skala, rybka = rybka,
		})
	end
end
return Kx
