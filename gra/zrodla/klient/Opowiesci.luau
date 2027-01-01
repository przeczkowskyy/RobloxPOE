--!native
--!optimize 2
-- Opowieści do komiksu (silnik jest w Komiks.luau): „las” po T-Reksie, „pustynia” po Królu Lasu, „brama” po Sfinksie. Teksty i obrazki każdego kadru.
-- W kadrze (0, 0) to lewy górny róg; P.w i P.h = rozmiar, P.t = sekundy od otwarcia, P.k = skala postaci.
local PAL = require(script.Parent.Paleta)
local R, O, K = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Kotek)
local Ms, Ob, Tl, Po = require(script.Parent.Miasto), require(script.Parent.Oboz), require(script.Parent.Tlo), require(script.Parent.Postac)
local Kx, Sf = require(script.Parent.Komiks), require(script.Parent.Strefy)
local Pu, Ps = require(script.Parent.Pustynia), require(script.Parent.Piesek)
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
	local k = c(PAL.blyskj) blask(x, y, r, r * 1.9, mie(PAL.fioletc, PAL.blyskj, .35))
	for q = -1, 1, 2 do Kx.pole({ { x + q * r * .16, y - r * .9 }, { x + q * r * .8, y - r * 1.42 }, { x + q * r * .98, y - r * .3 } }, k) Kx.pole({ { x + q * r * .42, y - r * .92 }, { x + q * r * .74, y - r * 1.18 }, { x + q * r * .82, y - r * .6 } }, c(PAL.swiatlo)) end
	tarcza(x, y, r, k)
	for _, q in { { -.5, -.28, .15 }, { .42, .34, .2 }, { -.2, .56, .1 }, { .12, -.6, .08 } } do tarcza(x + q[1] * r, y + q[2] * r, q[3] * r, c(PAL.swiatlo)) end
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
	O.ikonaSk(L, floor(P.w * .02 + L.w * k / 2 + 14), floor(L.h * k / 2 + max(12, P.rog)), k)
	-- znaczek z numerem i ceną
	local x, y = floor(P.w - (P.tel and 60 or 84)), P.tel and 48 or 66
	local r = P.tel and 36 or 50
	O.wz(x - r - 8, y - r - 8, 2 * r + 16, 2 * r + 16, function(a, b) local u, v = a - r - 8, b - r - 8 local d, m = sqrt(u * u + v * v), r * (1 + .1 * abs(math.atan2(v, u) / pi * 9 % 2 - 1)) return d < m - 4 and c(PAL.czer) or d < m and INK or nil end)
	O.napisSr("NO. " .. nr, x, y - 12, PAP, P.tel and 2 or 3) O.napisSr("1 FISH", x, y + 12, c(PAL.blyskj), 2)
	local ty = floor(P.h * (P.tel and .87 or .885))
	O.wz(0, ty - (P.tel and 30 or 40), P.w, P.tel and 74 or 104, function(q, b) local h = P.tel and 74 or 104 local s = (P.w - q) * 14 // P.w return b >= s and b < h - 14 + s and (b < s + 4 or b >= h - 18 + s) and INK or b >= s and b < h - 14 + s and c(PAL.mapa) or nil end)
	tytul(tyt, P.w // 2, ty - 2, P.tel and 5 or 6) O.napisSr(pod, P.w // 2, ty + (P.tel and 22 or 34), PAP, 2)
end

-- mag, pies i złota smycz (Great Yarn) między nimi
local function zao(P, k) return floor(k * P.k * 20 + .5) / 20 end
local function grim(P, rot, k, an, f) k = zao(P, k) return raz(`grim {rot} {k} {an} {f % 4}`, function() return Pu.grimalkin(rot, an, f, k) end) end
-- PICKLE: st = stopień przemiany, k w tej samej skali co mag
local function pies(P, st, rot, k, an, f) k = zao(P, k / 1.85) return raz(`pies {st} {rot} {k} {an} {f % 4}`, function() return Ps.rys(rot, an, f, st, true, k) end) end
-- duszek powiększony k razy, stoi w (x, y); na zbliżenia, które nie mieszczą się w brudnopisie
local function dajSk(s, x, y, k) O.ikonaSk(s, floor(x + (s.ox + s.w / 2) * k), floor(y + (s.oy + s.h / 2) * k), k) end
-- luz = o ile zwisa, t = biegnące światło, m = grubość, kol = barwa zwykłej smyczy (bez niej złota)
local function smycz(x0, y0, x1, y1, luz, t, m, kol)
	m = m or 3 local j, k = c(kol or PAL.blyskj), c(kol or PAL.zloto)
	local n = max(1, floor(max(abs(x1 - x0), abs(y1 - y0), abs(luz) * 1.5)))
	for f = 1, 2 do for i = 0, n do
		local e = i / n local x, y = floor(x0 + (x1 - x0) * e), floor(y0 + (y1 - y0) * e + sin(e * pi) * luz)
		if f == 1 then O.pkt(x - m // 2 - 2, y - m // 2 - 2, m + 4, m + 4, INK) else O.pkt(x - m // 2, y - m // 2, m, m, (i - floor((t or 0) * 30)) % 14 < 5 and j or k) end
	end end
end
-- punkt świata (x, y, z w kaflach) postaci, która stoi w miejscu (a, b) kadru
local function punkt(a, b, x, y, z) return a + R.KX * (x + y), b + R.KY * (x - y) - R.KZ * z end
-- gdzie pies s = { x, y, obrót, poza } ma obrożę
local function kark(P, k, st, s, f) return punkt(s[1], s[2], Ps.obroza(s[3], s[4], floor(f) % 4, st, zao(P, k / 1.85))) end
-- mag prowadzi psa: g i s = { x, y, obrót, poza }, smycz biegnie od łapy do obroży
local function para(P, k, st, g, s, f, luz, kol)
	f = floor(f) % 4
	local a, b = punkt(g[1], g[2], Ps.reka(g[3], g[4], f, zao(P, k)))
	local x, y = kark(P, k, st, s, f)
	local function mag() daj(grim(P, g[3], k, g[4], f), g[1], g[2]) end
	local function sm() smycz(a, b, x, y, luz or 8, f / 4, P.k > .9 and 3 or 2, kol) end
	local przod = s[3] > 0 and s[3] < 50 -- pies pyskiem do nas: smycz idzie zza jego głowy
	if g[2] < s[2] then mag() end if przod then sm() end daj(pies(P, st, s[3], k, s[4], f), s[1], s[2]) if g[2] >= s[2] then mag() end if not przod then sm() end
end
-- świecący ślad łapki: kocia jest okrągła i zielona od magii, psia większa, z pazurami i złota od smyczy; a = dokąd idzie
local LAPA = {
	[false] = { { 0, 0, .56 }, { -.2, .34, .4 }, { -.2, -.34, .4 }, { .74, .88, .26 }, { 1.22, .34, .28 }, { 1.22, -.34, .28 }, { .74, -.88, .26 } },
	[true] = { { .05, 0, .54 }, { -.28, .38, .44 }, { -.28, -.38, .44 }, { .74, .98, .3 }, { 1.32, .38, .33 }, { 1.32, -.38, .33 }, { .74, -.98, .3 }, { 1.22, 1.28, .13 }, { 1.92, .46, .14 }, { 1.92, -.46, .14 }, { 1.22, -1.28, .13 } },
}
local function slad(x, y, r, psi, a, kol)
	local L, k, kc = LAPA[psi], kol and c(kol) or c(psi and PAL.zloto or PAL.pgrimb), psi and mie(PAL.zlotoc, PAL.mapac, .25) or mie(PAL.ziel, PAL.mapac, .1)
	local ca, sa, n = cos(a), sin(a), floor(r * 2.3)
	O.wz(floor(x) - n, floor(y - n * .74), 2 * n, floor(n * 1.48), function(q, s)
		local X, Y = (q - n + .5) / r, (s - n * .74 + .5) / r / .72
		local u, v, b = X * ca + Y * sa, Y * ca - X * sa, false
		for _, o in L do
			local d = (u - o[1]) ^ 2 + (v - o[2]) ^ 2
			if d < o[3] * o[3] then return k end
			if d < (o[3] + .24) ^ 2 then b = true end
		end
		return b and not kol and (q + s) % 2 == 0 and kc or nil
	end)
end
-- trop: n śladów, raz lewy, raz prawy, po łuku z (x0, y0) do (x1, y1); r0..r1 = wielkość, luk = o ile wygięty w dół
local function trop(x0, y0, x1, y1, n, r0, r1, psi, luk, kol)
	luk = luk or 0
	for i = 0, n - 1 do
		local e = (i / (n - 1)) ^ (r1 < r0 and .8 or 1.25)
		local a, r = math.atan2((y1 - y0 + cos(e * pi) * pi * luk) / .72, x1 - x0), r0 + (r1 - r0) * e
		local b = (i % 2 * 2 - 1) * r * (psi and 1 or .8)
		slad(x0 + (x1 - x0) * e - sin(a) * b, y0 + (y1 - y0) * e + sin(e * pi) * luk + cos(a) * b * .72, r, psi, a, kol)
	end
end
-- latarnia z kocimi uszami, taka sama jak w pierwszym komiksie; y = ziemia, h = wysokość, s = grubość
local function latarnia(x, y, h, pali, s)
	local L, LJ = c(PAL.latarnia), c(PAL.mapaw)
	local g = y - h
	local function pas_(a, b, w, k) O.pkt(floor(x - w * s / 2), floor(a), floor(w * s), floor(b), k) end
	pas_(g + 30 * s, h - 30 * s, 8, INK) pas_(g + 30 * s, h - 30 * s, 4, L) O.pkt(floor(x - 2 * s), floor(g + 30 * s), max(1, floor(s)), floor(h - 30 * s), LJ)
	pas_(y - 9 * s, 9 * s, 22, INK) pas_(y - 7 * s, 5 * s, 16, L) for _, e in { .4, .72 } do pas_(y - h * e, 6 * s, 14, INK) pas_(y - h * e + 2 * s, 2 * s, 10, LJ) end
	for f = 1, 2 do local d = f == 1 and 3 * s or 0 Kx.pole({ { x - 12 * s - d, g + 11 * s - d * .6 }, { x + 12 * s + d, g + 11 * s - d * .6 }, { x + 7 * s + d, g + 33 * s + d }, { x - 7 * s - d, g + 33 * s + d } }, f == 1 and INK or c(pali and PAL.blyskj or PAL.mapac)) end
	if pali then tarcza(x, g + 23 * s, 4 * s, PAP) end
	for q = -1, 1, 2 do Kx.pole({ { x + q * 9 * s - 7 * s, g + 5 * s }, { x + q * 13 * s, g - 11 * s }, { x + q * 9 * s + 7 * s, g + 5 * s } }, INK) Kx.pole({ { x + q * 9 * s - 3 * s, g + 5 * s }, { x + q * 12 * s, g - 5 * s }, { x + q * 9 * s + 4 * s, g + 5 * s } }, L) end
	pas_(g + 2 * s, 9 * s, 34, INK) pas_(g + 4 * s, 5 * s, 28, L) O.pkt(floor(x - 14 * s), floor(g + 4 * s), floor(28 * s), max(1, floor(s)), LJ)
end

-- ==================== MIASTO -> LAS ====================
-- domy, w których pogasły światła
local function zgaszone(s, n) return raz("zgas las" .. n, function()
	local o, m = { col = buffer.create(s.w * s.h * 4), w = s.w, h = s.h }, R.hx(PAL.mapac)
	for i = 0, s.w * s.h - 1 do
		local v = buffer.readu32(s.col, i * 4)
		if v ~= 0 and v ~= INK then
			local r, g, b = v % 256, v // 256 % 256, v // 65536 % 256
			if r > 175 and g > 120 and r > b + 30 then r, g, b = m[1], m[2], m[3] end
			v = R.u32({ r * .42 + m[1] * .5, g * .42 + m[2] * .5, b * .42 + m[3] * .58 })
		end
		buffer.writeu32(o.col, i * 4, v)
	end
	return o
end) end
local function ulica(P, y, ciemno) -- nocne miasto za plecami; ciemno = bez świateł, bo Wielka Włóczka wraca dopiero na końcu
	dyw(P, 0, y, ciemno and { PAL.tusz, PAL.mapac, PAL.mapa, PAL.mapaj } or { PAL.mapac, PAL.mapa, PAL.mapaj, PAL.fioletc }) gwiazdy(P, 26, y * .5)
	local dal, bli = Tl.domy()
	if ciemno then dal, bli = zgaszone(dal, 1), zgaszone(bli, 2) end
	pas(P, dal, 260, y - dal.h * .72) pas(P, bli, 120, y - bli.h * .74)
end
-- sam cień króla lasu: tylko obrys i czerwone oczy; (X, Y) = gdzie stoi, ot = jak szeroko otwarte oczy (0..1)
local function krolCien(P, X, Y, ot)
	local D = require(script.Parent.Las5d)
	local f = floor(P.t * 2) % 4
	local s = raz("krolc" .. f, function() local q = D.drapak(28, "stoi", f) local o = { col = buffer.create(q.w * q.h * 4), w = q.w, h = q.h, ox = q.ox, oy = q.oy } O.naBuforze(o.col, q.w, q.h, function() O.wz(0, 0, q.w, q.h, function(x, y) local v = buffer.readu32(q.col, (y * q.w + x) * 4) return v ~= 0 and (v == INK and c(PAL.fiolet) or INK) or nil end) end) return o end)
	daj(s, X, Y)
	-- oczy
	ot = P.t % 3 < .15 and 0 or ot or 1
	for q = -1, 1, 2 do local x, y = floor(X - 6 + q * 13), floor(Y - 82) if ot > .9 then O.owal(x - 7, y - 5, 14, 11, 3, c(PAL.czer)) O.pkt(x - 3, y - 2, 6, 5, c(PAL.blyskj)) elseif ot > 0 then O.pkt(x - 7, y, 14, 6, c(PAL.czer)) O.pkt(x - 3, y, 6, 4, c(PAL.blyskj)) else O.pkt(x - 6, y + 2, 12, 3, c(PAL.czerc)) end end
end
-- sala w muzeum nocą: kolumny i wysokie okna
local function muzeum(P, y)
	y = floor(y) O.pkt(0, 0, P.w, y, mie(PAL.mapa, PAL.fioletc, .35))
	local n = max(3, floor(P.w / 170)) local s = P.w / n
	for i = 0, n - 1 do -- okna
		local x, h = (i + .5) * s, y * .52 for f = 1, 2 do local d, k = f == 1 and 4 or 0, f == 1 and INK or mie(PAL.pindygo, PAL.fioletj, .35) tarcza(x, y * .24, s * .15 + d, k) O.pkt(floor(x - s * .15 - d), floor(y * .24), floor(s * .3 + 2 * d), floor(h + d), k) end
		O.pkt(floor(x) - 2, floor(y * .24 - s * .15), 4, floor(h + s * .15), INK) for q = 1, 2 do O.pkt(floor(x - s * .15), floor(y * .24 + h * q / 3), floor(s * .3), 4, INK) end
	end
	for i = 0, n do -- kolumny
		local x, w = floor(i * s), 17 O.pkt(x - w - 3, 0, 2 * w + 6, y, INK) O.pkt(x - w, 0, 2 * w, y, mie(PAL.fiolet, PAL.mapaj, .4)) for q = -1, 1 do O.pkt(x + q * 10 - 2, 0, 3, y, mie(PAL.fioletc, PAL.mapa, .4)) end
		O.pkt(x - w - 9, y - 16, 2 * w + 18, 16, INK) O.pkt(x - w - 6, y - 13, 2 * w + 12, 10, mie(PAL.fiolet, PAL.mapaj, .2))
	end
	-- posadzka w szachownicę
	O.pkt(0, y, P.w, P.h, mie(PAL.fioletc, PAL.mapa, .3)) O.pkt(0, y, P.w, 3, INK)
	local v, r = y + 3, 0 while v < P.h do local h = 12 + r * 7 for q = -1, P.w // 44 + 1 do if (q + r) % 2 == 0 then O.pkt(q * 44, v, 44, h, mie(PAL.fioletc, PAL.mapa, .65)) end end v += h r += 1 end
end
local LAS = {
	tyt = "INTO THE WILDWOOD", strony = {
		{
			{ tlo = function(P)
				promienie(P, P.w * .5, P.h * .55, 22, PAL.l5lisj, PAL.l5kwiat, .02) blask(P.w * .5, P.h * .5, P.h * .2, P.h * .62, c(PAL.blyskj), 10)
				drzewa(P, "las3", 0, { .06, .2, .33, .68, .8, .95 }, P.h * .74, mie(PAL.mapac, PAL.fioletc, .4)) drzewa(P, "oboz", 1, { -.01, .12, .9, 1 }, P.h * .86)
				O.pkt(0, floor(P.h * .72), P.w, P.h, c(PAL.drzewo1)) O.pkt(0, floor(P.h * .72), P.w, 3, INK) for i = 0, 60 do O.pkt(i * 83 % P.w, floor(P.h * .74) + i * 37 % floor(P.h * .3), 3, 6, c(PAL.drzewo2)) end
				trop(P.w * .99, P.h * .77, P.w * .56, P.h * .76, 9, 8, 7, false, 6, PAL.papier)
				daj(kot(P, "dziad", 60, 2.4, "macha"), P.w * .3, P.h * .8) daj(kot(P, "sklep", 0, 2.1, "stoi"), P.w * .72, P.h * .79) daj(kot(P, "maly", 10, 1.5, "rece", 2), P.w * .62, P.h * .75)
				daj(pudlo(P, 1.8, 1), P.w * .83, P.h * .8) daj(pudlo(P, 1.5, 3), P.w * .83, P.h * .8 - 78) daj(kot(P, "zaklinacz", 40, 2, "stoi"), P.w * .17, P.h * .78) daj(kot(P, "ja", 22, 2.6, "gotowy"), P.w * .48, P.h * .81)
				okladka(P, 2, "INTO THE WILDWOOD", "ONE TAXI. NINE CATS. NO SEAT BELTS.")
			end },
		},
		{
			{ -- muzeum: kości leżą, mag już w drzwiach
				tlo = function(P)
					local y = P.h * .7 muzeum(P, y)
					-- drzwi na ulicę, a w nich księżyc
					local x, w = floor(P.w * .8), floor(P.h * .25) for f = 1, 2 do local d, k = f == 1 and 6 or 0, f == 1 and INK or c(PAL.pindygo) tarcza(x, y - P.h * .32, w + d, k) O.pkt(x - w - d, floor(y - P.h * .32), 2 * (w + d), floor(P.h * .32), k) end
					tarcza(x + w * .1, y - P.h * .34, w * .5, c(PAL.blyskj)) blask(x + w * .1, y - P.h * .34, w * .5, w * .86, c(PAL.blyskj), 6)
					Kx.pole({ { x - w, y }, { x + w, y }, { x + w * .4, P.h + 4 }, { x - w * 2.2, P.h + 4 } }, mie(PAL.fiolet, PAL.blyskj, .25))
				end,
				rys = function(P)
					local s = raz("wrak" .. floor(P.t * 2) % 2, function() return require(script.Parent.Rex2).wrak(20, "oglusz", floor(P.t * 2) % 2) end)
					dajSk(s, P.w * .27, P.h * .93, max(.62, P.k * .92))
					local e = min(1, P.t / .6) para(P, 1.9, 1, { P.w * (.6 + .17 * e), P.h * .84, 75, "ciagnie" }, { P.w * (.45 + .17 * e), P.h * .92, 75, P.t < .7 and "idzie" or "stoi" }, P.t * 8, -2)
					-- zerwany kawałek smyczy
					local a, b = P.w * .5, P.h * (.66 + .22 * min(1, max(0, P.t - .3) / .5)) for i = 0, 2 do local u = i * 2.1 + .4 smycz(a - 15 + i * 9, b + sin(u) * 5, a - 4 + i * 9, b + sin(u + 2) * 6, 3, P.t, 3) end O.gwiazdka(floor(a + 24), floor(b - 14), 5 + floor(sin(P.t * 7) * 2), c(PAL.blyskj))
				end,
				pod = { { "The T-Rex is down! But Grimalkin is already at the door.", "gl", mw = 250 } }, dym = { { "RUN, PICKLE! RUN!", .58, .2, .77, .42, od = .5, r = "zly", mw = 190 } }, zz = { { "SNAP!", .46, .58, 4, PAL.zloto, od = .35 } }, dz = { { "rozpad", .7, .7 }, { "g_trzask", 1, 1.1, .35 }, { "g_smiechM", .8, .9, .7 } },
			},
			{ -- jedna latarnia
				sam = true, tlo = function(P)
					local function rys(ciemno)
						ulica(P, P.h * .76, ciemno) local a, b = ciemno and mie(PAL.guzik, PAL.mapac, .62) or mie(PAL.guzik, PAL.swiatlo, .18), ciemno and mie(PAL.guzik, PAL.mapac, .8) or c(PAL.pasek)
						O.pkt(0, floor(P.h * .76), P.w, P.h, a) O.pkt(0, floor(P.h * .76), P.w, 3, INK) for x = 0, P.w, 64 do O.pkt(x, floor(P.h * .76), 2, P.h, b) end
					end
					P.jas = Kx.obraz(P.w, P.h, function() rys(false) blask(P.w * .52, P.h * .34, P.h * .1, P.h * .6, c(PAL.blyskj), 8) end) rys(true)
				end,
				rys = function(P)
					local x, y, pali = P.w * .52, P.h * .86, P.t > .55
					-- jasno jest tylko tam, dokąd sięga latarnia
					if pali then local r = P.h * .98 * min(1, (P.t - .55) / .18) local r2, r3 = r * r, (r * .86) ^ 2 O.wz(0, 0, P.w, P.h, function(q, s) local d = (q - x) ^ 2 + ((s - P.h * .5) * 1.1) ^ 2 return (d < r3 or d < r2 and (q // 3 + s // 3) % 2 == 0) and buffer.readu32(P.jas.col, (s * P.w + q) * 4) or nil end) end
					local s = max(1, 1.5 * P.k) latarnia(x, y, P.h * .7, pali, s)
					-- kokarda z Wielkiej Włóczki
					local v = y - P.h * .29 for i = 0, 2 do smycz(x - 7 * s, v + i * 6 * s, x + 7 * s, v + i * 6 * s - 3 * s, 3, P.t, 4) end for q = -1, 1, 2 do smycz(x, v + 4 * s, x + q * 24 * s, v - 8 * s, -7, P.t, 4) smycz(x + q * 24 * s, v - 8 * s, x, v + 7 * s, 9, P.t, 4) smycz(x, v + 7 * s, x + q * 13 * s, v + 34 * s + sin(P.t * 3 + q) * 3, 4, P.t, 4) end
					daj(kot(P, "dziad", 20, 2.1, pali and "macha" or "rece", P.t * 4), P.w * .33, P.h * .96) daj(kot(P, "ja", -30, 1.9, "gotowy", P.t * 3), P.w * .7, P.h * .97)
					for i, q in { { "sklep", .08, 50 }, { "maly", .19, 45 }, { "zaklinacz", .84, -45 }, { "hydraulik", .95, -50 } } do daj(kot(P, q[1], q[3], i == 2 and 1.1 or 1.55, pali and "rece" or "stoi", P.t * 8 + i * 3), P.w * q[2], P.h * .93 - (pali and abs(sin(P.t * 7 + i)) * 9 or 0)) end
				end,
				pod = { { "He lost a piece of the leash. Grandpa tied it to a lamp.", "gl", mw = 260 } }, zz = { { "CLICK!", .67, .2, 5, PAL.zloto, od = .55 } }, dym = { { "It is only a piece. He has the rest.", .25, .36, .32, .56, od = 1, mw = 170 }, { "The fridge works!", .86, .42, .84, .64, od = 1.7, mw = 120 } }, dz = { { "klik", 1, .7, .55 }, { "poziom", .5, 1.1, .6 } },
			},
			{ -- dwa rzędy śladów
				tlo = function(P)
					ulica(P, P.h * .46, true) O.pkt(0, floor(P.h * .46), P.w, P.h, mie(PAL.asfalt, PAL.mapac, .62)) O.pkt(0, floor(P.h * .46), P.w, 3, INK)
					for i = 0, 30 do O.pkt(i * 97 % P.w, floor(P.h * .5) + i * 41 % floor(P.h * .5), 9 + i % 3 * 5, 2, mie(PAL.asfalt, PAL.mapac, .8)) end
					blask(P.w * .55, P.h * .8, 10, P.h * .5, mie(PAL.asfalt, PAL.mapac, .45), 7)
					trop(P.w * .3, P.h * .9, P.w * 1.02, P.h * .58, 9, 13 * P.k, 8, false, -8) trop(P.w * .46, P.h * .96, P.w * 1.06, P.h * .7, 7, 18 * P.k, 11, true, -8)
				end,
				rys = function(P)
					daj(kot(P, "zaklinacz", 50, 2, "wskazuje", P.t * 2), P.w * .15, P.h * .98) daj(kot(P, "maly", 40, 1.3, "stoi", P.t * 3), P.w * .31, P.h * .86)
					O.gwiazdka(floor(P.w * .6), floor(P.h * .7), 4 + floor(sin(P.t * 6) * 2), PAP)
				end,
				dym = { { "Cat paws. Dog paws.", .24, .13, .15, .5, mw = 190 }, { "Were the dog paws this big yesterday?", .66, .36, .36, .6, od = 1, mw = 180 } }, dz = { { "g_sowa", .4, 1 } },
			},
			{ -- drogowskaz za miastem
				tlo = function(P)
					dyw(P, 0, P.h * .74, { PAL.mapac, PAL.mapa, PAL.l3sw or PAL.mapaj }) gwiazdy(P, 30, P.h * .4) ksiezyc(P.w * .3, P.h * .3, P.h * .1)
					drzewa(P, "las3", 0, { .5, .6, .71, .82, .92, 1 }, P.h * .76, mie(PAL.mapac, PAL.l3swj or PAL.mapaj, .4)) drzewa(P, "oboz", 1, { .94, 1.04 }, P.h * .8, c(PAL.mapac))
					O.pkt(0, floor(P.h * .74), P.w, P.h, mie(PAL.drzewo1, PAL.mapac, .45)) O.pkt(0, floor(P.h * .74), P.w, 3, INK)
					trop(P.w * .2, P.h * .97, P.w * 1.03, P.h * .79, 10, 10 * P.k, 8, false, 4) trop(P.w * .4, P.h * .98, P.w * 1.06, P.h * .88, 7, 14 * P.k, 11, true, 4)
				end,
				rys = function(P)
					-- słup i dwie strzałki
					local k = P.w > 520 and 3 or 2 local x, w = floor(P.w * .64), 0 for _, t in { "WILDWOOD 2 MILES", "MONSTERS 1 MILE" } do w = max(w, O.dlN(t, k)) end
					local g, dl = floor(P.h * (P.tel and .19 or .24)), floor(P.h * (P.tel and .7 or .66)) O.pkt(x - 10, g, 20, dl, INK) O.pkt(x - 7, g + 3, 14, dl - 6, c(PAL.pien)) O.pkt(x - 7, g + 3, 4, dl - 6, c(PAL.wieko))
					for i, t in { "WILDWOOD 2 MILES", "MONSTERS 1 MILE" } do
						local y, h, d = P.h * (P.tel and .27 + (i - 1) * .16 or .34 + (i - 1) * .2), k * 7, (i * 2 - 3) * 2 local a, b = x - w / 2 - 8, x + w / 2 + 6
						for f = 1, 2 do local o = f == 1 and 4 or 0 Kx.pole({ { a - o, y - h - o + d }, { b + o * .4, y - h - o - d }, { b + h * 1.1 + o * 1.3, y - d }, { b + o * .4, y + h + o - d }, { a - o, y + h + o + d } }, f == 1 and INK or c(i == 1 and PAL.wieko or PAL.czer)) end
						O.napisSr(t, x, floor(y), PAP, k)
					end
					daj(kot(P, "ja", 60, 1.8, "gotowy", P.t * 3), P.w * .11, P.h * .93) daj(kot(P, "maly", 60, 1.15, "stoi", P.t * 3), P.w * .28, P.h * .92)
				end,
				pod = { { "The paw prints left the city.", "gl" } }, dym = { { "Can we do the woods first?", .2, .58, .28, .74, od = .8, mw = 140 } }, dz = { { "g_wiatr", .4, .9 } },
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
				dym = { { "He has our yarn. He has our dog.", .62, .17, .53, .34, mw = 170 }, { "Who will chase us at six o'clock?", .2, .44, .13, .62, od = 1, mw = 190 }, { "Are there fish in the woods?", .85, .4, .78, .6, od = 1.7, mw = 170 } }, dz = { { "g_miech", .4, 1 } },
			},
			{ -- powaga
				tlo = function(P) promienie(P, P.w * .32, P.h * .55, 20, PAL.mapa, PAL.fioletc, .02) blask(P.w * .3, P.h * .5, 40, P.h * .7, mie(PAL.fioletc, PAL.zloto, .55), 8) end,
				rys = function(P)
					if not P.tel then local s = 1.1 * P.k local x, y = P.w * .88, P.h * 1.02 latarnia(x, y, P.h * .5, true, s) for i = 0, 1 do smycz(x - 7 * s, y - P.h * .2 + i * 7, x + 7 * s, y - P.h * .2 + i * 7 - 3, 3, P.t, 4) end for q = -1, 1, 2 do smycz(x, y - P.h * .19, x + q * 20 * s, y - P.h * .25, -6, P.t, 4) end end
					daj(kot(P, "dziad", 35, 3.3, "stoi", P.t * 2), P.w * .27, P.h * 1.06)
				end,
				dym = { { "One piece lights one street. We need the whole GREAT YARN.", .64, .2, .4, .4, mw = 210 }, { "And I just learned to use the toaster.", .6, .56, .42, .5, od = 1.3, r = "cicho", mw = 160 } },
			},
			{ -- przysięga
				tlo = function(P) promienie(P, P.w * .5, P.h * .6, 18, PAL.czerj, PAL.czer) kreski(P, P.w * .5, P.h * .6, P.h * .66, PAL.blyskj, 5) end,
				rys = function(P)
					local d = P.t < .5 and sin(P.t * 60) * 3 or 0
					daj(kot(P, "ja", 20, 3, "gotowy", P.t * 3), P.w * .48 + d, P.h * 1.02) daj(kot(P, "maly", -25, 1.5, "rece", P.t * 9), P.w * .84, P.h * .98 - abs(sin(P.t * 8)) * 10)
				end,
				dym = { { "SO WE GO AND GET THEM!", .38, .17, .46, .42, r = "krzyk" }, { "Yeah! Even the dog?", .82, .42, .83, .62, od = .9, mw = 120 } }, dz = { { "wiwat", .7, 1.1 } },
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
				sam = true, tlo = function(P) ulica(P, P.h * .7, true) O.pkt(0, floor(P.h * .7), P.w, P.h, c(PAL.asfalt)) O.pkt(0, floor(P.h * .7), P.w, 3, INK) blask(P.w * .4, P.h * .85, 40, P.h * .5, mie(PAL.asfalt, PAL.swiatlo, .4), 7) end,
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
					ulica(P, P.h * .7, true) O.pkt(0, floor(P.h * .7), P.w, P.h, mie(PAL.asfalt, PAL.mapac, .3)) O.pkt(0, floor(P.h * .7), P.w, 3, INK)
				end,
				rys = function(P)
					local w, h = P.w, P.h
					for i = 0, 5 do local x = (i * 176 + 60 - floor(P.t * 420)) % (w + 176) - 80 slad(x, h * .78 + i % 2 * 9, 8, false, 0) slad(x + 88, h * .815 + i % 2 * 13, 11, true, 0) end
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
			{ -- ostatnia latarnia: zgasła, drogę pokazują ślady
				sam = true, tlo = function(P)
					dyw(P, 0, P.h * .8, { PAL.mapac, PAL.mapa, PAL.l3sw or PAL.mapaj }) gwiazdy(P, 30, P.h * .5) ksiezyc(P.w * .74, P.h * .24, P.h * .11)
					drzewa(P, "las3", 0, { .32, .45, .58, .72, .85, .98 }, P.h * .78, mie(PAL.mapac, PAL.l3swj or PAL.mapaj, .45)) drzewa(P, "oboz", 1, { .4, .64, .93 }, P.h * .82, c(PAL.mapac))
					O.pkt(0, floor(P.h * .8), P.w, P.h, mie(PAL.drzewo1, PAL.mapac, .25)) O.pkt(0, floor(P.h * .8), P.w, 3, INK)
					latarnia(P.w * .1, P.h * .86, P.h * .62, false, max(1, 1.3 * P.k))
					trop(-6, P.h * .87, P.w * 1.02, P.h * .84, 17, 8, 7, false) trop(-20, P.h * .95, P.w * 1.03, P.h * .91, 12, 11, 10, true)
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
				dym = { { "What was that growl?", .28, .15, .4, .58, r = "cicho", mw = 150 }, { "My tummy. Sorry.", .76, .33, .53, .72, od = 1, mw = 150 } }, zz = { { "GRRRL", .84, .56, 3, PAL.fioletj, od = .3 } }, dz = { { "g_brzuch", .8, .9, .3 } },
			},
			{ -- potwór z krzaków
				tlo = function(P) promienie(P, P.w * .66, P.h * .6, 20, PAL.l5kwiat, PAL.l5lisj, .02) kreski(P, P.w * .6, P.h * .6, P.h * .72, PAL.papier, 7) end,
				rys = function(P)
					local s = raz("zajac" .. floor(P.t * 6) % 4, function() return require(script.Parent.Las1).zajac(-30, "idzie", floor(P.t * 6) % 4) end)
					local k = 2 * P.k cien(P.w * .72, P.h * .92, 46 * P.k) O.ikonaSk(s, floor(P.w * .72), floor(P.h * .92 - s.h * k * .42 - abs(sin(P.t * 5)) * 8), k)
					local d = floor(sin(P.t * 50) * 2) daj(kot(P, "ja", 60, 2, "boi"), P.w * .3 + d, P.h * .99) daj(kot(P, "hydraulik", 60, 1.8, "boi"), P.w * .13 - d, P.h * .96)
				end,
				dym = { { "AAAAH! A MONSTER!", .3, .2, .29, .62, r = "krzyk", mw = 170 }, { "Boo.", .86, .36, .78, .55, od = 1 } }, dz = { { "g_liscie", 1, 1 }, { "g_piskK", .9, .9, .15 } },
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
				dym = { { "Hold the pole!", .2, .13, .16, .64, mw = 150 }, { "I AM the pole!", .72, .28, .53, .66, od = .8, mw = 160 } }, dz = { { "szmata", 1, .8 }, { "drewno", .8, 1.1, .5 } },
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
				pod = { { "...they made a new home: THE CAMPSITE.", "gl" } }, dym = { { "Smells like adventure. And wet dog.", .34, .34, .31, .6 }, { "Can we keep it?", .84, .53, .72, .68, od = 1.1, mw = 130 } }, dz = { { "ogien", .8, .8 } },
			},
			{ -- Grimalkin budzi króla
				sam = true, tlo = function(P)
					dyw(P, 0, P.h, { PAL.mapac, PAL.tusz, PAL.mapac }) gwiazdy(P, 30, P.h * .3, 7) blask(P.w * .78, P.h * .55, 20, P.h * .95, mie(PAL.mapac, PAL.fioletc, .8), 9) blask(P.w * .1, P.h * .8, 6, P.h * .34, c(PAL.zlotoc), 6)
					for x = 0, P.w - 1, 2 do local v = floor((P.h * .86 + sin(x * .013) * 6) / 2) * 2 O.pkt(x, v, 2, P.h, mie(PAL.tusz, PAL.mapac, .5)) O.pkt(x, v, 2, 3, mie(PAL.mapac, PAL.fioletc, .5)) end
					trop(P.w * .2, P.h * .9, P.w * .46, P.h * .93, 7, 7, 9, false, 4) trop(P.w * .17, P.h * .94, P.w * .36, P.h * .97, 5, 9, 13, true, 3)
				end,
				rys = function(P)
					-- małe ognisko w dali, wielki cień, a między nimi mag z psem
					tarcza(P.w * .1, P.h * .8, 8 + floor(sin(P.t * 9) * 2), c(PAL.zloto)) tarcza(P.w * .1, P.h * .81, 4, c(PAL.blyskj)) Kx.pole({ { P.w * .15, P.h * .7 }, { P.w * .18, P.h * .84 }, { P.w * .12, P.h * .84 } }, INK)
					krolCien(P, P.w * .8, P.h * 1.02, P.t > 1.3 and .5 or 0)
					drzewa(P, "las3", 0, { .26, .97 }, P.h * 1.04, INK)
					para(P, 2.6, 2, { P.w * .56, P.h * .95, 72, "mowi" }, { P.w * .42, P.h * .93, 62, "stoi" }, P.t * 4, 10)
				end,
				pod = { { "But that night they were not alone.", "gl" } }, dym = { { "Wake up, Your Majesty. Somebody is scratching your trees.", .44, .27, .54, .5, r = "zly", od = .4, mw = 230 }, { "Five more minutes...", .9, .2, .8, .6, r = "cicho", od = 1.5, mw = 130 } }, zz = { { "CREEEAK", .71, .88, 4, PAL.fioletj, od = 1.3 } }, dz = { { "g_smiechM", .4, 1.1, .5 }, { "drewno", 1, .5, 1.3 }, { "wielkie", .6, .5, 1.3 } },
			},
		},
	},
}
Kx.O.las = LAS

-- ==================== LAS -> PUSTYNIA ====================
if Sf.pustynia then
	local Wo = require(script.Parent.Woz)
	-- cień ogara o trzech głowach, taki sam jak w pierwszym komiksie: (x, y) = środek środkowej głowy, r = wielkość, oczy = nie śpi, m = jak szeroko otwarte pyski
	local function cerber(P, x, y, r, k, oczy, m)
		local h = floor(r * 3.6) m = floor(m / 2) * 2
		local s = raz(`cerber {h} {k} {oczy} {m}`, function()
			local w, r = floor(h * 1.7), h * .15
			local X, ok, pole, kr = w / 2, c(PAL.czer), Kx.pole, c(PAL.popielb)
			local s = Kx.obraz(w, h, function()
				pole({ { X - h * .3, h * .5 }, { X + h * .3, h * .5 }, { X + h * .44, h }, { X - h * .44, h } }, k)
				for q = -1, 1 do
					local a, b = X + q * h * .43, h * (q == 0 and .24 or .36)
					pole({ { a - r * .8, b }, { a + r * .8, b }, { X + q * h * .17 + r * 1.3, h * .66 }, { X + q * h * .17 - r * 1.3, h * .66 } }, k)
					if q ~= 0 then for i = 0, 3 do local e = i / 3 local u, v = a + (X + q * h * .17 - a) * e - q * r * (.7 + e * .5), b + (h * .62 - b) * e pole({ { u, v - r * .34 }, { u - q * r * .7, v - r * .5 }, { u, v + r * .3 } }, k) end end
					tarcza(a, b, r, k)
					if q == 0 then
						for e = -1, 1, 2 do pole({ { a + e * r * .15, b - r * .7 }, { a + e * r * 1.05, b - r * 1.6 }, { a + e * r * .98, b - r * .1 } }, k) end
						pole({ { a - r * .62, b + r * .3 }, { a + r * .62, b + r * .3 }, { a + r * .5, b + r * 1.5 + m }, { a - r * .5, b + r * 1.5 + m } }, k)
						if oczy then pole({ { a - r * .42, b + r * .7 }, { a + r * .42, b + r * .7 }, { a + r * .34, b + r * .95 + m }, { a - r * .34, b + r * .95 + m } }, ok) for i = -2, 2 do pole({ { a + i * r * .17 - r * .09, b + r * .66 }, { a + i * r * .17 + r * .09, b + r * .66 }, { a + i * r * .17, b + r * .95 } }, k) end end
						for e = -1, 1, 2 do if oczy then pole({ { a + e * r * .2, b - r * .02 }, { a + e * r * .68, b - r * .36 }, { a + e * r * .62, b + r * .06 } }, ok) O.pkt(floor(a + e * r * .5) - 2, floor(b - r * .14), 4, 4, c(PAL.blyskj)) else O.pkt(floor(a + e * r * .44 - r * .2), floor(b), floor(r * .4), max(2, floor(r * .08)), kr) end end
					else
						local d = oczy and m or -r * .12 -- we śnie pyski są zamknięte
						pole({ { a + q * r * .1, b - r * .8 }, { a + q * r * 1.1, b - r * .42 }, { a + q * r * 2.25, b - r * .22 }, { a + q * r * 2.2, b + r * .2 }, { a, b + r * .42 } }, k) tarcza(a + q * r * 2.1, b - r * .16, r * .2, k)
						pole({ { a, b + r * .3 }, { a + q * r * 1.9, b + r * .62 + d }, { a + q * r * 1.5, b + r * .92 + d }, { a, b + r * 1.1 } }, k)
						for i = 0, 3 do local u = a + q * r * (.95 + i * .32) pole({ { u - r * .12, b + r * .2 }, { u + r * .12, b + r * .2 }, { u, b + r * .54 } }, k) end
						pole({ { a - q * r * .2, b - r * .6 }, { a - q * r * .95, b - r * 1.75 }, { a + q * r * .5, b - r * .75 } }, k) pole({ { a + q * r * .2, b - r * .7 }, { a - q * r * .1, b - r * 1.6 }, { a + q * r * .75, b - r * .6 } }, k)
						if oczy then pole({ { a + q * r * .25, b - r * .34 }, { a + q * r * .78, b - r * .1 }, { a + q * r * .34, b + r * .02 } }, ok) else O.pkt(floor(a + q * r * .55 - r * .2), floor(b - r * .1), floor(r * .4), max(2, floor(r * .08)), kr) end
					end
				end
			end)
			s.ox, s.oy = -w // 2, -floor(h * .24)
			return s
		end)
		daj(s, x, y)
	end
	-- prawdziwy Cerberus, ten z ostatniej walki (Pie5bm.luau): et = która głowa rządzi
	local function pogromca(rot, et, an, f) return raz(`cer5 {rot} {et} {an} {f}`, function() return require(script.Parent.Pie5bm).pies(rot, et, an, f) end) end
	local function piramida(x, y, r, a, b) for i = 0, floor(r) do O.pkt(floor(x - i * 1.15), floor(y - r + i), floor(i * 1.15), 1, c(a)) O.pkt(floor(x), floor(y - r + i), floor(i * 1.15), 1, c(b)) end for i = 1, 6 do local v = floor(r * i / 7) O.pkt(floor(x - v * 1.15), floor(y - r + v), floor(v * 1.15), 1, c(b)) end end
	-- kamienna tabliczka z bramą
	local function tablica(P, k, f) return raz(`tabl {k} {f} {P.k}`, function() return poza(24, k * P.k, function(o)
		o:m(0, 0, 0, 13, 2.6, 15, PAL.pskala) o:m(0, 0, 15, 9, 2.6, 2, PAL.pskala) o:m(0, -1.4, 1, 11, .4, 13, PAL.pskalaj)
		local z = f % 2 == 0 and PAL.pturkusj or PAL.oslonaj o:m(-3, -1.7, 2, 1.6, .4, 9, z) o:m(3, -1.7, 2, 1.6, .4, 9, z) o:m(0, -1.7, 10.4, 7.6, .4, 1.6, z) o:m(0, -1.7, 4, 2.4, .4, 4, z) o:m(0, -1.7, 12.6, 1.4, .4, 1.4, PAL.zloto)
	end) end) end
	-- wir w bramie czasu
	local function wir(P, x, y, r, t) O.wz(floor(x - r), floor(y - r), floor(2 * r), floor(2 * r), function(q, s) local a, b = q - r, s - r local d = sqrt(a * a + b * b) if d > r then return nil end if d > r - 5 then return INK end local v = floor((math.atan2(b, a) / pi * 3 + d / r * 4 - t * 1.6)) % 3 return v == 0 and c(PAL.pturkusj) or v == 1 and c(PAL.pturkus) or c(PAL.pindygo) end) tarcza(x, y, r * .16, PAP) end
	-- postać jednym kolorem, jak malunek na skale
	local function sylw(s, x, y, k, sk) sk = sk or 1 O.wz(floor(x + s.ox * sk), floor(y + s.oy * sk), floor(s.w * sk), floor(s.h * sk), function(q, r) local v = buffer.readu32(s.col, (min(s.h - 1, floor(r / sk)) * s.w + min(s.w - 1, floor(q / sk))) * 4) if v == 0 then return nil end local j = v % 256 + v // 256 % 256 + v // 65536 % 256 return j < 190 and k or j > 560 and c(PAL.pterakj) or c(PAL.pterak) end) end
	-- ściana ze starym malowidłem: pasy znaków u góry i na dole
	local function skala(P)
		dyw(P, 0, P.h, { PAL.pskalaj, PAL.pskala, PAL.pskalaj }, 10)
		for _, y in { 0, P.h - 26 } do O.pkt(0, floor(y), P.w, 26, c(PAL.pskalac)) for i = 0, P.w // 30 do local x = i * 30 + 8 local v = i * 7 % 4
			if v == 0 then tarcza(x + 7, y + 13, 6, c(PAL.pskalaj)) elseif v == 1 then Kx.pole({ { x + 7, y + 6 }, { x + 15, y + 20 }, { x, y + 20 } }, c(PAL.pskalaj)) elseif v == 2 then for q = 0, 2 do O.pkt(x, floor(y) + 7 + q * 5, 14, 2, c(PAL.pskalaj)) end else O.pkt(x - 2, floor(y) + 12, 17, 2, c(PAL.pskalaj)) for q = 0, 2 do O.pkt(x + 3 + q * 4, floor(y) + 9 + q // 2, 2, 8 - q // 2 * 2, c(PAL.pskalaj)) end O.pkt(x - 3, floor(y) + 10, 4, 6, c(PAL.pskalaj)) end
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
					trop(P.w * .58, P.h * .765, P.w * .99, P.h * .74, 8, 10, 7, true, 3, PAL.kskalac)
					para(P, 2.6, 3, { P.w * .76, P.h * .82, 20, "smieje" }, { P.w * .885, P.h * .79, 30, "warczy" }, 1, 8) daj(kot(P, "dziad", 60, 2.2, "macha"), P.w * .25, P.h * .8) daj(kot(P, "ja", 22, 2.6, "gotowy"), P.w * .46, P.h * .81)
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
						daj(kot(P, "maly", 60, 1.5, e < 1 and "boi" or "wskazuje", P.t * 3), P.w * .12, P.h * .96) daj(kot(P, "ja", -40, 2, "stoi", P.t * 3), P.w * .84, P.h * .97)
					end,
					dym = { { "He had a STONE in his tummy?", .17, .48, .13, .7, od = .9, mw = 140 } }, pod = { { "The king of the woods is beaten. His old stump cracks open...", "gl" } }, zz = { { "KRAKK!", .8, .3, 6, PAL.zloto, od = .25 } }, dz = { { "rozpad", 1, .7, .25 }, { "g_drzewopada", .8, 1.1, .1 } },
				},
				{ -- kamień pokazuje drogę
					sam = true, tlo = function(P) dyw(P, 0, P.h, { PAL.mapac, PAL.mapa, PAL.fioletc }) drzewa(P, "oboz", 0, { .05, .3, .6, .9 }, P.h * .72, mie(PAL.mapac, PAL.fioletc, .3)) O.pkt(0, floor(P.h * .72), P.w, P.h, c(PAL.drzewo1)) O.pkt(0, floor(P.h * .72), P.w, 3, INK) blask(P.w * .57, P.h * .62, 10, P.h * .7, mie(PAL.drzewo1, PAL.pturkusj, .7), 7) end,
					rys = function(P)
						daj(kot(P, "dziad", 62, 2.8, "wskazuje", P.t * 2), P.w * .23, P.h * .97) daj(tablica(P, 3.6, floor(P.t * 4)), P.w * .55, P.h * .91 + sin(P.t * 3) * 3) daj(kot(P, "ja", -30, 2.2, "stoi", P.t * 3), P.w * .83, P.h * .98)
						for i = 0, 4 do local a = i * 1.26 + P.t O.gwiazdka(floor(P.w * .55 + cos(a) * 74 * P.k), floor(P.h * .68 + sin(a) * 66 * P.k), 3 + i % 2 * 2, c(PAL.oslonaj)) end
					end,
					dym = { { "So THAT is why he ran through the woods! This stone leads to THE GATE OF TIME. It sleeps under the desert.", .5, .2, .31, .42, mw = 290 }, { "Gates can sleep?", .85, .48, .83, .64, od = 1.6, mw = 120 } }, dz = { { "g_gong", .5, 1.2 } },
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
						local sk = P.h * .84 / 150
						sylw(pogromca(20, 1, "spi", floor(P.t * 1.5) % 2), P.w * .76, P.h * .84, c(PAL.pterakc), sk)
						for i = 0, 5 do local e = (P.t * .5 + i / 6) % 1 O.napisSr("Z", floor(P.w * (.66 + i % 3 * .12) + sin(e * 6) * 10), floor(P.h * (.36 - e * .26)), c(PAL.pindygo), 3 + i % 2) end
						for i = 0, 5 do sylw(kot(P, "maly", 40, 1.5, i % 2 == 0 and "rece" or "macha", floor(P.t * 3) + i), P.w * (.06 + i * .08), P.h * (.86 + i % 2 * .05) - abs(sin(P.t * 3 + i)) * 5, c(PAL.pterakc)) end
						-- nutki kołysanki płyną do psa
						for i = 0, 4 do local e = (P.t * .25 + i / 5) % 1 local x, y = floor(P.w * (.16 + e * .44)), floor(P.h * (.5 - sin(e * pi) * .1) + sin(e * 14 + i) * 9) for f = 1, 2 do local d, k = f == 1 and 2 or 0, f == 1 and c(PAL.pterakc) or c(PAL.zloto) tarcza(x, y, 5 + d, k) O.pkt(x + 3 - d, y - 20 - d, 3 + 2 * d, 20 + d, k) O.pkt(x + 3 - d, y - 20 - d, 9 + 2 * d, 4 + 2 * d, k) end end
					end,
					pod = { { "It took all the cats of the world and nine nights to sing CERBERUS to sleep.", "gl", mw = 340 } }, dym = { { "Sleep, big doggy, sleep...", .17, .42, .13, .62, od = .6, mw = 190 }, { "All three of you.", .45, .54, .4, .7, od = 1.4, r = "cicho", mw = 130 } }, dz = { { "g_dzwon", .4, 1.4 } },
				},
				{ -- Grimalkin woli bez kołysanki
					tlo = function(P)
						promienie(P, P.w * .34, P.h * .5, 16, PAL.pgrim, PAL.ppurpura) tarcza(P.w * .32, P.h * .46, P.h * .36, c(PAL.pgrimb)) blask(P.w * .32, P.h * .46, P.h * .36, P.h * .54, c(PAL.pgrimb), 8)
						wydmy(P, P.h * .84, P.h * .05, PAL.pnoc, PAL.pgrimj, 2)
					end,
					rys = function(P)
						if P.t % 1.7 < .12 or P.t < .1 then O.lamana({ { P.w * .9, 0 }, { P.w * .84, P.h * .2 }, { P.w * .91, P.h * .3 }, { P.w * .83, P.h * .62 } }, c(PAL.pgrimb), 5) end
						para(P, 3.3, 3, { P.w * .3, P.h * .97, 20, "smieje" }, { P.w * .74, P.h * .97, -62, "zapiera" }, P.t * 6, 16)
					end,
					pod = { { "Grimalkin never liked how that story ends.", "gp", mw = 240 } }, dym = { { "NO MORE LULLABIES!", .74, .42, .42, .48, r = "zly", od = .4, mw = 150 } }, dz = { { "grom", 1, .9 }, { "g_smiechM", 1, .8, .4 } },
				},
				{ -- plan
					tlo = function(P)
						dyw(P, 0, P.h, { PAL.tusz, PAL.ogienc, PAL.czerc, PAL.czer }) kreski(P, P.w * .5, P.h * .55, P.h * .72, PAL.tusz, 8)
					end,
					rys = function(P)
						local dr = P.t < 1 and sin(P.t * 60) * 3 or 0
						cerber(P, P.w * .5 + dr, P.h * .42 + sin(P.t * 1.6) * 4, P.h * .21, INK, true, 4 + sin(P.t * 3) * 6)
						for i = 0, 1 do tarcza(P.w * .5, P.h * .9, P.h * (.2 - i * .02), i == 0 and INK or c(PAL.ogienj)) end
						-- moc spływa z trzech głów do jednego psa
						for q = -1, 1 do for i = 0, 9 do local e = (P.t * .7 + i / 10 + q * .3) % 1 local s = 3 + i % 3 O.pkt(floor(P.w * .5 + q * P.h * .33 * (1 - e) ^ .6), floor(P.h * (.5 + abs(q) * .1) + P.h * .22 * e), s, s, c(i % 2 == 0 and PAL.pgrimb or PAL.pgrimj)) end end
						daj(pies(P, 3, 28, 2.5, "siedzi", floor(P.t * 4)), P.w * .5, P.h * .97)
						pylki(P, 16, PAL.ogienj, 24, 3)
					end,
					pod = { { "His plan: go back to the days when CERBERUS was awake, and pour all that power into PICKLE.", "gl", mw = 320 } }, dym = { { "Arf?", .74, .84, .58, .88, od = .9 } }, zz = { { "GRRRR", .84, .66, 4, PAL.blyskj, od = .45 } }, dz = { { "g_lew", 1.2, .6, .45 }, { "g_wilk", .4, 1.8, .9 } },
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
					pod = { { "There was no time to lose.", "gl" } }, zz = { { "BANG!", .22, .42, 5, PAL.czer, od = .2 }, { "BANG!", .5, .2, 5, PAL.czer, od = .5 } }, dym = { { "The bathtub again?!", .82, .34, .85, .58, od = .9 } }, dz = { { "drewno", 1, .8, .2 }, { "drewno", 1, .95, .5 } },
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
						trop(P.w * .8, P.h * .795, P.w * 1.01, P.h * .745, 7, 5 * P.k, 4 * P.k, false) trop(P.w * .79, P.h * .87, P.w * 1.01, P.h * .8, 6, 7 * P.k, 6 * P.k, true)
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
						daj(kot(P, "zaklinacz", 40, 2.6, "siedzi", P.t), P.w * .24, P.h * .97) daj(kot(P, "sklep", -35, 2.5, "siedzim", P.t * 6), P.w * .77, P.h * .98)
						for i = 0, 5 do local e = (P.t * .9 + i / 6) % 1 local x = P.w * (i % 2 == 0 and .24 or .77) + (i - 2.5) * 17 tarcza(x, P.h * .56 + e * P.h * .3, 4, INK) tarcza(x, P.h * .56 + e * P.h * .3, 2, c(PAL.niebj)) end
						-- lody: rożek do góry dnem i kałuża
						local x, y, r = P.w * .5, P.h * .88, 42 * P.k
						for f = 1, 2 do local d, k = f == 1 and 3 or 0, f == 1 and INK or c(PAL.roz) for _, q in { { 0, 0, 1.5 }, { -1.3, .1, .8 }, { 1.4, .16, .7 } } do local a, b = floor(q[3] * r + d), floor(q[3] * r * .3 + d) O.wz(floor(x + q[1] * r) - a, floor(y + q[2] * r) - b, 2 * a, 2 * b, function(u, v) return ((u + .5) / a - 1) ^ 2 + ((v + .5) / b - 1) ^ 2 < 1 and k or nil end) end tarcza(x, y - r * .3, r * .62 + d, k) end
						O.pkt(floor(x - r * .3), floor(y - r * .62), floor(r * .2), floor(r * .2), PAP)
						Kx.pole({ { x - r * .6 - 5, y - r * .56 + 3 }, { x + r * .6 + 5, y - r * .56 + 3 }, { x + r * .24, y - r * 2.1 - 10 } }, INK) Kx.pole({ { x - r * .6, y - r * .56 }, { x + r * .6, y - r * .56 }, { x + r * .24, y - r * 2.1 } }, c(PAL.zloto))
						for i = 0, 3 do local e = i / 4 local u, v, w = x - r * .6 + r * .84 * e, y - r * (.56 + 1.54 * e), r * 1.2 * (1 - e) O.pkt(floor(u), floor(v) - 3, floor(w), 3, c(PAL.zlotoc)) for q = 1, 2 do O.pkt(floor(u + w * q / 3), floor(v - r * .36), 2, floor(r * .34), c(PAL.zlotoc)) end end
					end,
					pod = { { "Day five.", "gl" } }, dym = { { "I am melting.", .32, .4, .27, .56, od = .3, mw = 130 }, { "That is your ice cream.", .7, .19, .74, .48, od = 1.1, mw = 140 } }, dz = { { "g_plusk", .5, 1.4, .8 } },
				},
				{ -- miraż
					tlo = function(P) dyw(P, 0, P.h * .7, { PAL.ppurpuraj, PAL.czerj, PAL.blyskj }) wydmy(P, P.h * .66, P.h * .05, PAL.kpiasek, PAL.kskalaj, 4) end,
					rys = function(P)
						-- ryba, której nie ma: faluje jak gorące powietrze nad skałą
						local x, y, r = P.w * .68, P.h * .5, min(P.h * .19, P.w * .13)
						for f = 1, 2 do local d, k = f == 1 and 4 or 0, f == 1 and INK or c(PAL.kskalac) Kx.pole({ { x - r * 1.5 - d, y + r * .3 }, { x - r * .8, y - r * .7 - d }, { x + r * .5, y - r * .9 - d }, { x + r * 1.5, y + r * .05 - d * .6 }, { x + r * 2, y - r * .55 - d }, { x + r * 2.3 + d, y + r * 1.15 + d }, { x - r * 1.6 - d, y + r * 1.15 + d } }, k) end
						Kx.pole({ { x - r * 1.5, y + r * .3 }, { x - r * .8, y - r * .7 }, { x + r * .5, y - r * .9 }, { x - r * .3, y + r * .1 } }, c(PAL.kskala)) for i = 0, 2 do O.pkt(floor(x + r * (.2 + i * .6)), floor(y + r * (.5 + i % 2 * .3)), floor(r * .34), 3, INK) end
						for v = -floor(r), floor(r), 2 do
							local d = sin(v * .16 + P.t * 6) * 5 local s = sqrt(r * r - v * v) * 1.5 local yy = floor(y + v)
							O.pkt(floor(x - s + d), yy, floor(2 * s), 1, c(PAL.pturkusj)) O.pkt(floor(x + r * 1.3 + d), yy, floor(abs(v) * .9) + 8, 1, c(PAL.pturkus))
						end
						tarcza(x - r * .8, y - r * .2, 7, INK) tarcza(x - r * .8, y - r * .25, 3, PAP)
						daj(kot(P, "rybak", 50, 2.1, "biegnie", P.t * 9), P.w * .22, P.h * .97) daj(kot(P, "dziad", 40, 1.4, "wskazuje", P.t), P.w * .44, P.h * .99)
					end,
					pod = { { "Day seven.", "gl" } }, dym = { { "A GIANT FISH!", .36, .2, .26, .56, od = .3, r = "krzyk", mw = 150 }, { "That is a rock.", .82, .79, .52, .88, od = 1.1, mw = 140 } }, dz = { { "g_wiatr", .6, 1.1 } },
				},
				{ -- ślady
					tlo = function(P)
						dyw(P, 0, P.h * .4, { PAL.pindygo, PAL.ppurpura, PAL.ppurpuraj }) wydmy(P, P.h * .4, P.h * .04, PAL.kpiasek, PAL.kskalaj, 2)
						-- kocie ślady te same co w mieście, psie już dwa razy większe
						trop(P.w * .5, P.h * .93, P.w * .98, P.h * .46, 8, 11 * P.k, 5 * P.k, false, 6) trop(P.w * .3, P.h * .8, P.w * .84, P.h * .44, 6, 21 * P.k, 9 * P.k, true, 6)
					end,
					rys = function(P)
						daj(kot(P, "dziad", 70, 1.9, "wskazuje", P.t * 2), P.w * .12, P.h * .92) daj(kot(P, "ja", 60, 2.1, "stoi", P.t * 2), P.w * .27, P.h * 1.01) for i = 0, 2 do O.gwiazdka(floor(P.w * (.5 + i * .17)), floor(P.h * (.72 - i * .1)), 4 + floor(sin(P.t * 6 + i * 2) * 2), PAP) end
					end,
					pod = { { "And then, on day nine...", "gl" } }, dym = { { "The cat paws are the same.", .31, .255, .13, .58, od = .4, mw = 150 }, { "The dog paws are not.", .7, .42, .33, .66, od = 1.3, mw = 230 } }, dz = { { "werbel", .6, .8, .4 }, { "g_wilk", .3, 1.5, 1.5 } },
				},
			},
			{
				{ -- Grimalkin przed nimi
					sam = true, tlo = function(P)
						dyw(P, 0, P.h * .84, { PAL.pnoc, PAL.pgrim, PAL.ppurpura }) gwiazdy(P, 50, P.h * .5, 8) piramida(P.w * .84, P.h * .8, P.h * .5, PAL.kskalac, PAL.pnoc) blask(P.w * .84, P.h * .3, 4, P.h * .2, c(PAL.pturkusj), 6)
						tarcza(P.w * .43, P.h * .46, P.h * .34, c(PAL.pgrimb)) wydmy(P, P.h * .82, P.h * .05, PAL.pnoc, PAL.pgrimj, 2)
						trop(-6, P.h * .9, P.w * .2, P.h * .9, 7, 7 * P.k, 8 * P.k, false) trop(P.w * .25, P.h * .9, P.w * .39, P.h * .92, 5, 8 * P.k, 8 * P.k, false)
					end,
					rys = function(P)
						para(P, 3.2, 3, { P.w * .43, P.h * .93, 62, "ciagnie" }, { P.w * .22, P.h * .93, 34, "siedzi" }, P.t * 6, 6)
					end,
					pod = { { "Someone was already ahead of them.", "gl" } }, dym = { { "Faster, PICKLE! Soon you will have THREE heads!", .64, .3, .48, .5, r = "zly", od = .5, mw = 230 }, { "Three dinners?", .1, .36, .2, .54, od = 1.6, r = "mysl", mw = 130 } }, dz = { { "g_wiatr", .7, .8 }, { "g_smiechM", .9, .9, .5 }, { "g_wilk", .4, 1.8, 1.6 } },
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
						daj(kot(P, "ja", 20, 2.9, "gotowy", P.t * 3), P.w * .45, P.h * 1.02) daj(kot(P, "spioch", 5, 1.7, "spi", P.t), P.w * .84, P.h * .98)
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
					para(P, 2.6, 3, { P.w * .74, P.h * .82, 20, "smieje" }, { P.w * .875, P.h * .8, -24, "siedzi" }, 1, 8) daj(kot(P, "dziad", 60, 2.2, "wskazuje"), P.w * .2, P.h * .81) daj(kot(P, "maly", 40, 1.4, "rece", 2), P.w * .32, P.h * .81) daj(kot(P, "ja", 22, 2.6, "gotowy"), P.w * .49, P.h * .82)
					okladka(P, 4, "THROUGH THE GATE", LAT and "MIND THE STEP. IT IS 800 YEARS DEEP." or "MIND THE STEP. IT IS 3000 YEARS DEEP.")
				end },
			},
			{
				{ -- brama otwarta
					tlo = function(P) mur(P, P.h * .8, PAL.kskala, PAL.kskalac) O.pkt(0, floor(P.h * .8), P.w, P.h, c(PAL.kpiasekd)) O.pkt(0, floor(P.h * .8), P.w, 3, INK) blask(P.w * .5, P.h * .48, P.h * .3, P.h * .8, c(PAL.pturkusj), 9) end,
					rys = function(P) wir(P, P.w * .5, P.h * .48, P.h * .34, P.t) for i = 0, 11 do local a = i * pi / 6 + P.t * .1 local x, y = P.w * .5 + cos(a) * P.h * .39, P.h * .48 + sin(a) * P.h * .39 tarcza(x, y, 10, INK) tarcza(x, y, 7, c(i % 3 == 0 and PAL.czer or PAL.zloto)) end daj(kot(P, "ja", 200, 2, "stoi", P.t * 3), P.w * .5, P.h * .99) end,
					dym = { { "It is so shiny...", .28, .5, .46, .74, od = .9, mw = 140 } }, pod = { { "The Sphinx sleeps again. Behind her, the GATE OF TIME is wide open.", "gl" } }, zz = { { "VWOOOM", .67, .67, 5, PAL.pturkusj, od = .3 } }, dz = { { "g_portal", 1, .8 } },
				},
				{ -- za późno
					tlo = function(P) dyw(P, 0, P.h, { PAL.pindygo, PAL.pturkus, PAL.pindygo }) kreski(P, P.w * .55, P.h * .5, P.h * .5, PAL.pturkusj, 6) end,
					rys = function(P) wir(P, P.w * .5, P.h * .45, P.h * .42, P.t * 1.5) para(P, 3.3 - .5 * floor(min(1, P.t / 6) * 4) / 4, 3, { P.w * .44, P.h * .95, 30, "ciagnie" }, { P.w * .77, P.h * .97, -62, "zapiera" }, P.t * 7, 8) end,
					dym = { { LAT and "Too late, kittens! Eight hundred years too late!" or "Too late, kittens! Three thousand years too late!", .22, .2, .41, .56, r = "zly", mw = 190 }, { "STOP HIM!", .16, .57, -.02, .8, od = 1.1, r = "krzyk", mw = 130 } }, dz = { { "g_smiechM", 1, .75 } },
				},
				{ -- piesek się ogląda
					tlo = function(P) dyw(P, 0, P.h, { PAL.pindygo, PAL.pturkus, PAL.pturkusj }) blask(P.w * .5, P.h * .6, 40, P.h * .7, PAP, 8) end,
					rys = function(P)
						local s, f = { P.w * .4, P.h * .97, -52, "stoi" }, P.t * 3 local x, y = kark(P, 4.4, 3, s, f) smycz(x, y, P.w * 1.04, P.h * .5, 14, P.t / 3, 4) daj(pies(P, 3, s[3], 4.4, s[4], floor(f)), s[1], s[2])
						pylki(P, 14, PAL.papier, 30, 4)
					end,
					pod = { { "He looked back. Just once. His tail almost wagged.", "gl", mw = 260 } }, dym = { { "Those are my cats.", .8, .34, .58, .46, od = .8, r = "mysl", mw = 150 } }, dz = { { "g_wilk", .4, 1.8, .5 } },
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
					dym = { { "Is it safe?", .5, .17, .43, .6, od = .2, mw = 130 }, { "Let us ask a fish.", .22, .34, .2, .56, od = .9, mw = 130 } }, zz = { { "FLOP!", .79, .5, 5, PAL.zloto, od = 1.1 } }, dz = { { "rzut", 1, 1, .3 }, { "g_plusk", 1, 1.2, 1.1 } },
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
						daj(kot(P, "rybak", 40, 1.9, "boi"), P.w * .17, P.h * .99) daj(kot(P, "ja", 2, 1.9, "stoi", P.t * 3), P.w * .84, P.h * .99)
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
					dym = { { "If he wakes CERBERUS in that dog, there will be no PICKLE left.", .36, .12, .34, .7, od = .2, mw = 282 }, { "So we go after them.", .72, .62, .56, .74, od = 1.4, mw = 150 } }, dz = { { "g_portal", .6, .8 } },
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
			nitka = nitka, pylki = pylki, chmura = chmura, mur = mur, okladka = okladka, ulica = ulica, grim = grim, pies = pies, para = para, kark = kark, smycz = smycz, dajSk = dajSk, trop = trop, latarnia = latarnia, pogromca = pogromca, cerber = cerber, wir = wir, sylw = sylw, skala = skala, rybka = rybka, pas = pas,
		})
	end
end
require(script.Parent.Opowiesci3)(Kx, { POZY = POZY, mie = mie, dyw = dyw, promienie = promienie, kreski = kreski, tarcza = tarcza, blask = blask, gwiazdy = gwiazdy, ksiezyc = ksiezyc, pas = pas, raz = raz, kot = kot, daj = daj, cien = cien, poza = poza, pudlo = pudlo, chmura = chmura, mur = mur, okladka = okladka }) -- „poczatek”: pierwszy komiks
return Kx
