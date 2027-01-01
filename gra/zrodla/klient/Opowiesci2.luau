--!native
--!optimize 2
-- Dalsze opowieści do komiksu: koniec „bramy” (lądowanie w średniowieczu), „ruiny” (do cesarstwa słońca), „pieklo” (Cerberus się budzi) i „koniec”.
-- Pędzle i postacie (H) przychodzą z Opowiesci.luau; kadry opisuje się tak samo jak tam.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Ob, Ms, Tl = require(script.Parent.Oboz), require(script.Parent.Miasto), require(script.Parent.Tlo)
local floor, max, min, sin, cos, pi, abs = math.floor, math.max, math.min, math.sin, math.cos, math.pi, math.abs
local c = O.c
local INK, PAP = R.INK, R.PAP
return function(Kx, H)
	local mie, dyw, promienie, kreski, tarcza, blask, gwiazdy, raz, kot, daj, poza, pudlo = H.mie, H.dyw, H.promienie, H.kreski, H.tarcza, H.blask, H.gwiazdy, H.raz, H.kot, H.daj, H.poza, H.pudlo
	local klebek, nitka, pylki, chmura, mur, okladka, grim, pies, cerber, wir, sylw, skala, rybka = H.klebek, H.nitka, H.pylki, H.chmura, H.mur, H.okladka, H.grim, H.pies, H.cerber, H.wir, H.sylw, H.skala, H.rybka
	local para, kark, smycz, dajSk, latarnia, pogromca, ulica = H.para, H.kark, H.smycz, H.dajSk, H.latarnia, H.pogromca, H.ulica
	local pole = Kx.pole

	-- ---------- rzeczy ze średniowiecza ----------
	local function wieza(x, y, w, h, k, kc, dach, z)
		x, y, w, h = floor(x), floor(y), floor(w), floor(h)
		O.pkt(x - w // 2 - 3, y - h - 3, w + 6, h + 3, INK) O.pkt(x - w // 2, y - h, w, h, k) O.pkt(x + w // 6, y - h, w // 2 - w // 6, h, kc)
		if dach then
			local a = floor(w * 1.15)
			pole({ { x, y - h - a - 6 }, { x + w * .68 + 5, y - h + 3 }, { x - w * .68 - 5, y - h + 3 } }, INK) pole({ { x, y - h - a }, { x + w * .68, y - h - 1 }, { x - w * .68, y - h - 1 } }, dach) pole({ { x, y - h - a }, { x + w * .68, y - h - 1 }, { x + w * .1, y - h - 1 } }, mie(PAL.kzflag, PAL.mapac, .45))
			local f = floor(y - h - a) O.pkt(x - 1, f - 18, 3, 18, INK) local m = floor(sin((z or 0) * 5 + x) * 3) pole({ { x + 2, f - 18 }, { x + 20, f - 12 + m }, { x + 2, f - 6 } }, c(PAL.kzflag))
		else
			local n = max(2, w // 14) local s = w / (n * 2 - 1)
			for i = 0, n - 1 do local q = floor(x - w / 2 + i * 2 * s) O.pkt(q - 3, y - h - 13, floor(s) + 6, 13, INK) O.pkt(q, y - h - 10, floor(s), 11, i * 2 >= n and kc or k) end
		end
		if w > 18 then for i = 0, max(0, floor(h / 60) - 1) do local v = y - h + 18 + i * 44 O.pkt(x - 4, v, 8, 15, INK) O.pkt(x - 2, v + 2, 4, 11, c(PAL.blyskj)) end end
	end
	-- zamek na wzgórzu; s = wysokość najwyższej wieży
	local function zamek(x, y, s, z)
		local k, kc, d = c(PAL.kzmur), c(PAL.kzmurc), c(PAL.kzflag)
		wieza(x - s * .1, y, s * .3, s * .86, k, kc, d, z) wieza(x + s * .3, y, s * .2, s * .68, k, kc, d, z) wieza(x - s * .52, y, s * .2, s * .56, k, kc, d, z)
		wieza(x, y, s * 1.3, s * .34, k, kc) wieza(x - s * .72, y, s * .24, s * .46, k, kc) wieza(x + s * .72, y, s * .24, s * .46, k, kc)
		local b = s * .13 tarcza(x, y - s * .15, b + 3, INK) O.pkt(floor(x - b - 3), floor(y - s * .15), floor(2 * b + 6), floor(s * .15), INK) tarcza(x, y - s * .15, b, c(PAL.kzbel)) O.pkt(floor(x - b), floor(y - s * .15), floor(2 * b), floor(s * .15), c(PAL.kzbel))
		for i = -1, 1 do O.pkt(floor(x + i * b * .55), floor(y - s * .26), 2, floor(s * .26), INK) end
	end
	local function wzgorza(P, h, a, k, kj, f)
		for x = 0, P.w - 1, 2 do local y = floor(h - a * (.5 + .5 * sin(x / P.w * 7 + f))) O.pkt(x, y, 2, P.h - y, c(k)) O.pkt(x, y - 3, 2, 3, INK) O.pkt(x, y, 2, 5, c(kj)) if x % 14 == 0 then O.pkt(x, y + 14 + x * 7 % 40, 2, 6, c(kj)) end end
	end
	-- chata ze strzechą
	local function chata(x, y, s)
		x, y = floor(x), floor(y)
		O.pkt(floor(x - s * .5) - 3, floor(y - s * .5) - 3, floor(s) + 6, floor(s * .5) + 3, INK) O.pkt(floor(x - s * .5), floor(y - s * .5), floor(s), floor(s * .5), c(PAL.kzbiel))
		for i = 0, 3 do O.pkt(floor(x - s * .5 + i * s * .32), floor(y - s * .5), 5, floor(s * .5), c(PAL.kzbel)) end O.pkt(floor(x - s * .5), floor(y - s * .28), floor(s), 4, c(PAL.kzbel))
		O.pkt(floor(x - s * .36), floor(y - s * .24), floor(s * .17), floor(s * .24), INK) O.pkt(floor(x + s * .2), floor(y - s * .44), floor(s * .16), floor(s * .13), INK) O.pkt(floor(x + s * .2) + 3, floor(y - s * .44) + 3, floor(s * .16) - 6, floor(s * .13) - 6, c(PAL.blyskj))
		pole({ { x - s * .3, y - s * 1.04 }, { x + s * .3, y - s * 1.04 }, { x + s * .7, y - s * .42 }, { x - s * .7, y - s * .42 } }, INK) pole({ { x - s * .29, y - s * 1.04 + 4 }, { x + s * .29, y - s * 1.04 + 4 }, { x + s * .67, y - s * .42 - 3 }, { x - s * .67, y - s * .42 - 3 } }, c(PAL.kzslom))
		for r = 1, 4 do for i = -5, 5 do local v = s * (.3 + r * .085) O.pkt(floor(x + i * v / 5.6), floor(y - s * 1.02 + r * s * .125), 3, floor(s * .07), c(PAL.kzslomc)) end end
	end
	-- król Mewlric: gruby kołnierz z gronostajów i korona na bakier
	Ms.KOTY.krol = { fut = { a = PAL.popiel, p = PAL.popielp, b = PAL.popielb }, stroj = { t = PAL.kzflag, n = PAL.kzflag, b = PAL.zlotoc, szal = PAL.papier },
		tulow = function(b) b:m(0, -.2, 5, 9.6, 8, 1.8, PAL.papier) for i = 0, 5 do local a = i * pi / 3 b:m(cos(a) * 4.4, sin(a) * 3.8, 5.6, .8, .8, .9, PAL.tusz) end b:m(0, -3.4, 2, 2.4, .5, 2.4, PAL.zloto) end,
		glowa = function(h) local k = h:at(.1, 0, 1.06, 0, 1, 6) k:m(0, .4, 0, 11.4, 10.4, 2.6, PAL.zloto) k:m(0, .4, .5, 11.8, 10.8, 1, PAL.zlotoc) for i = 0, 7 do local a = i * pi / 4 + pi / 8 k:m(cos(a) * 4.7, .4 + sin(a) * 4.2, 2.4, 2, 2, i % 2 == 0 and 3.2 or 2.2, PAL.zloto) end k:m(0, -5, .5, 1.8, .6, 1.8, PAL.czer) for q = -1, 1, 2 do k:m(q * 3.6, -4.9, .6, 1.4, .6, 1.4, PAL.pturkusj) end end }

	-- ---------- cesarstwo słońca ----------
	local function slonce(x, y, r, z, mina)
		for i = 0, 15 do local a = i * pi / 8 + z * .12 local d = i % 2 == 0 and 1.62 or 1.38 for f = 1, 2 do local w, k = f == 1 and .19 or .13, f == 1 and INK or c(i % 2 == 0 and PAL.zloto or PAL.blyskj) pole({ { x + cos(a) * r * (d + (f == 1 and .05 or 0)), y + sin(a) * r * (d + (f == 1 and .05 or 0)) }, { x + cos(a + w) * r, y + sin(a + w) * r }, { x + cos(a - w) * r, y + sin(a - w) * r } }, k) end end
		for f = 1, 2 do local d, k = f == 1 and 4 or 0, f == 1 and INK or c(PAL.zloto) for q = -1, 1, 2 do pole({ { x + q * r * .82, y - r * 1.16 - d * 1.5 }, { x + q * r * .5 + r * .42 + d, y - r * .5 }, { x + q * r * .5 - r * .42 - d, y - r * .5 } }, k) end tarcza(x, y, r + d, k) end
		tarcza(x, y, r * .84, c(PAL.blyskj))
		local m = max(2, floor(r * .06))
		for q = -1, 1, 2 do
			if mina == "boi" then tarcza(x + q * r * .32, y - r * .1, r * .16, INK) tarcza(x + q * r * .32, y - r * .1, r * .1, PAP) O.pkt(floor(x + q * r * .32) - 2, floor(y - r * .1) - 2, 5, 5, INK)
			else O.wz(floor(x + q * r * .32 - r * .17), floor(y - r * .2), floor(r * .34), floor(r * .2), function(a, b) local u = (a / (r * .17) - 1) return abs(b - u * u * r * .13) < m and INK or nil end) end
			for i = 0, 1 do O.pkt(floor(x + (q > 0 and r * .5 or -r * .82)), floor(y + r * (.16 + i * .14)), floor(r * .32), m, c(PAL.zlotoc)) end
		end
		pole({ { x - r * .08, y + r * .12 }, { x + r * .08, y + r * .12 }, { x, y + r * .2 } }, c(PAL.czer)) if mina == "boi" then tarcza(x, y + r * .4, r * .12, INK) else for q = -1, 1, 2 do O.wz(floor(x + q * r * .13 - r * .13), floor(y + r * .2), floor(r * .26), floor(r * .16), function(a, b) local u = (a / (r * .13) - 1) return abs(b - (1 - u * u) * r * .11) < m * .8 and INK or nil end) end end
	end
	-- schodkowa piramida; w = pół szerokości dołu
	local function schody(x, y, w, h, n, dal)
		local k, kc, kj = c(PAL.kzkam), c(PAL.kzkamc), c(PAL.kzkamj)
		if dal then k, kc, kj = mie(PAL.kzkam, dal, .55), mie(PAL.kzkamc, dal, .55), mie(PAL.kzkamj, dal, .55) end
		for i = 0, n - 1 do
			local a, s = floor(w * (1 - i / n * .74)), floor(h / n) local v = floor(y - (i + 1) * s)
			O.pkt(floor(x - a) - 3, v - 3, 2 * a + 6, s + 3, INK) O.pkt(floor(x - a), v, 2 * a, s, k) O.pkt(floor(x + a * .45), v, floor(a * .55), s, kc) O.pkt(floor(x - a), v, 2 * a, 4, kj)
			for q = -3, 3 do if abs(q) > 1 then O.pkt(floor(x + q * a * .27), v + s // 2, floor(a * .12), 3, kc) end end
		end
		local b = floor(w * .13) O.pkt(floor(x) - b - 3, floor(y - h), 2 * b + 6, floor(h), INK) for r = 0, floor(h / 7) do O.pkt(floor(x) - b, floor(y - h + r * 7), 2 * b, 4, r % 2 == 0 and kj or k) end
		-- świątynka na szczycie
		local a, t = floor(w * .2), floor(y - h) O.pkt(floor(x) - a - 3, floor(t - h * .2) - 3, 2 * a + 6, floor(h * .2) + 3, INK) O.pkt(floor(x) - a, floor(t - h * .2), 2 * a, floor(h * .2), k) O.pkt(floor(x) - a - 5, floor(t - h * .24) - 2, 2 * a + 10, floor(h * .06) + 4, INK) O.pkt(floor(x) - a - 3, floor(t - h * .24), 2 * a + 6, floor(h * .06), kj) O.pkt(floor(x) - a // 3, floor(t - h * .13), a // 3 * 2, floor(h * .13), INK)
	end
	-- ściana drzew: kłęby liści i liany
	local function gaszcz(P, y, k, kj, f, lian)
		for i = -1, P.w // 46 do local x = i * 46 + f * 17 % 46 local r = 34 + (i * 13 + f * 7) % 5 * 7 tarcza(x, y + (i * 29 + f) % 4 * 7, r + 3, INK) end
		for i = -1, P.w // 46 do local x = i * 46 + f * 17 % 46 local r = 34 + (i * 13 + f * 7) % 5 * 7 local v = y + (i * 29 + f) % 4 * 7 tarcza(x, v, r, c(k)) for q = 0, 4 do O.pkt(floor(x - r * .6 + q * r * .26), floor(v - r * .5 + (q * 5 + i) % 3 * 7), 8, 4, c(kj)) end end
		O.pkt(0, floor(y + 20), P.w, P.h, c(k))
		if lian then for i = 0, P.w // 90 do local x = i * 90 + 30 O.pkt(x - 1, 0, 6, 30 + i * 37 % 60, INK) O.pkt(x, 0, 4, 28 + i * 37 % 60, c(kj)) end end
	end
	-- wielki liść z rogu kadru
	local function lisc(x, y, dl, a, k, kj) local u, v = cos(a), sin(a) for f = 1, 2 do local s, m = f == 1 and dl * .2 + 4 or dl * .2, f == 1 and INK or c(k) pole({ { x, y }, { x + u * dl * .4 + v * s, y + v * dl * .4 - u * s }, { x + u * (dl + (f == 1 and 6 or 0)), y + v * (dl + (f == 1 and 6 or 0)) }, { x + u * dl * .4 - v * s, y + v * dl * .4 + u * s } }, m) end for i = 0, floor(dl / 3) do O.pkt(floor(x + u * i * 2.8), floor(y + v * i * 2.8), 3, 3, c(kj)) end end
	local function dzungla(P, y) dyw(P, 0, y, { PAL.pturkus, PAL.pturkusj, PAL.krem, PAL.kzrano }) slonce(P.w * .74, P.h * .26, P.h * .1, 0) schody(P.w * .42, y + 8, P.h * .5, P.h * .42, 6, PAL.pturkusj) schody(P.w * .88, y + 8, P.h * .3, P.h * .24, 5, PAL.pturkusj) gaszcz(P, y - 6, PAL.kzdz1, PAL.kzdz2, 3) O.pkt(0, floor(y + 26), P.w, P.h, c(PAL.kzdz2)) O.pkt(0, floor(y + 26), P.w, 3, INK) for i = 0, 40 do O.pkt(i * 71 % P.w, floor(y + 36) + i * 31 % max(8, floor(P.h - y - 40)), 3, 7, c(PAL.kzdz3)) end end

	-- ---------- podziemia ----------
	local function pieczara(P, y)
		dyw(P, 0, P.h, { PAL.kzp1, PAL.kzp2, PAL.kzp3, PAL.kzp4 })
		for i = 0, P.w // 40 do local x, h = i * 40 + 20, P.h * (.08 + i * 37 % 11 / 60) for f = 1, 2 do local d = f == 1 and 3 or 0 pole({ { x - 24 - d, -2 }, { x + 24 + d, -2 }, { x + (i % 3 - 1) * 6, h + d * 2 } }, f == 1 and INK or c(PAL.kzp1)) end end
		if y then for x = 0, P.w - 1, 2 do local v = floor(y + sin(x * .05) * 4 + sin(x * .013) * 6) O.pkt(x, v - 3, 2, 3, INK) O.pkt(x, v, 2, P.h - v, c(PAL.kzp1)) O.pkt(x, v, 2, 5, c(PAL.kzp3)) end end
	end
	-- brama do kociego świata: wielkie drzwi z kocimi uszami; o = jak szeroko otwarte (0..1)
	local function wrota(x, y, s, o, z)
		for f = 1, 3 do
			local d, k = f == 1 and 5 or f == 2 and 0 or -s * .07, f == 1 and INK or f == 2 and c(PAL.kzp2) or INK
			for q = -1, 1, 2 do pole({ { x + q * s * .42, y - s * 1.42 - d }, { x + q * s * .42 + s * .2 + d, y - s * .85 }, { x + q * s * .42 - s * .2 - d, y - s * .85 } }, k) end
			tarcza(x, y - s * .62, s * .62 + d, k) O.pkt(floor(x - s * .62 - d), floor(y - s * .62), floor(2 * (s * .62 + d)), floor(s * .62), k)
		end
		-- środek: światło i ślepia demonów
		local w = s * .53 * o
		if o > 0 then pole({ { x - w, y - s * (1.12 - .5 * o * .4) }, { x + w, y - s * (1.12 - .5 * o * .4) }, { x + w, y }, { x - w, y } }, c(PAL.kzlaw)) for i = 0, 6 do local a, b = x + (i % 3 - 1) * w * .56, y - s * (.2 + i * .13) if (z + i * .7) % 2.6 > .2 then for q = -1, 1, 2 do pole({ { a + q * s * .055 - s * .035, b - s * .02 * q }, { a + q * s * .055 + s * .035, b + s * .02 * q }, { a + q * s * .055, b + s * .045 } }, c(PAL.czer)) end end end end
		-- dwa skrzydła
		for q = -1, 1, 2 do for r = 0, 5 do local a = x + q * w O.pkt(floor(q > 0 and a or x - s * .53), floor(y - s * (1.02 - r * .17)), floor(max(0, s * .53 - w)), floor(s * .15), c(r % 2 == 0 and PAL.kzp2 or PAL.kzp3)) end end
	end
	-- demoni kot: ciemny kociak z rogami i świecącymi ślepiami
	local function demon(P, x, y, k, poza_, f, rot)
		local s = kot(P, "maly", rot or 15, k, poza_, f)
		O.wz(floor(x) + s.ox, floor(y) + s.oy, s.w, s.h, function(q, r) local v = buffer.readu32(s.col, (r * s.w + q) * 4) if v == 0 then return nil end
			if v == INK then -- grube plamy tuszu to oczy, cienkie to obrys
				for a = -1, 1 do for b = -1, 1 do local x_, y_ = q + a, r + b if x_ < 0 or y_ < 0 or x_ >= s.w or y_ >= s.h or buffer.readu32(s.col, (y_ * s.w + x_) * 4) ~= INK then return INK end end end
				return c(PAL.kzlaw)
			end
			local j = v % 256 + v // 256 % 256 + v // 65536 % 256 return j > 640 and c(PAL.kzp4) or j > 520 and c(PAL.kzp3) or c(PAL.kzp2)
		end)
		local g, m = floor(y) + s.oy, s.w * .16
		for q = -1, 1, 2 do for h = 1, 2 do local d = h == 1 and 2 or 0 pole({ { x + q * m * 1.5, g - m * .9 - d * 2 }, { x + q * m * .9 + m * .3 + d, g + m * .5 }, { x + q * m * .9 - m * .3 - d, g + m * .5 } }, h == 1 and INK or c(PAL.krem)) end end
	end
	local function ogien(P, x, y, s) local o = Ob.ogien(floor(P.t * 9) % 8) O.ikonaSk(o, floor(x), floor(y - o.h * s * P.k * .42), s * P.k) end
	local function drga(P, od, do_) return P.t > od and P.t < do_ and sin(P.t * 60) * 3 or 0 end
	local function iskry(P, x, y, w, h, k, n) for i = 0, n do local e = (P.t * .5 + i / n) % 1 O.pkt(floor(x + sin(e * 7 + i * 2.1) * w), floor(y - e * h), 3, 3, c(i % 2 == 0 and k or PAL.blyskj)) end end
	-- wanna, a w niej koty
	local function wanna(P, x, y, k, kto, f) for i, q in kto do daj(kot(P, q, 60 - i * 20, k * .62, i % 2 == 0 and "rece" or "macha", f + i * 3), x + (i - (#kto + 1) / 2) * 30 * k * P.k, y - 13 * k * P.k) end daj(pudlo(P, k, 4), x, y) end

	-- rybia ość leży na ziemi; r = pół długości
	local function osc(x, y, r) for f = 1, 2 do local d, k = f == 1 and 3 or 0, f == 1 and INK or PAP O.pkt(floor(x - r - d), floor(y - r * .05 - d), floor(1.9 * r + 2 * d), floor(r * .12) + 2 * d, k) for i = 0, 3 do local h = r * (.42 - i * .06) O.pkt(floor(x - r * .3 + i * r * .27 - d), floor(y - h - d), max(2, floor(r * .1)) + 2 * d, floor(2 * h) + 2 * d, k) end tarcza(x - r * .9, y, r * .34 + d, k) pole({ { x + r * .7 - d, y }, { x + r * 1.25 + d, y - r * .42 - d }, { x + r * 1.25 + d, y + r * .42 + d } }, k) end tarcza(x - r, y - r * .06, max(2, r * .09), INK) end

	-- ---------- miasto jak w pierwszym komiksie (te same rysunki co w Opowiesci3.luau) ----------
	local function wieczor(P, y, prz)
		dyw(P, 0, y * .8, { PAL.pindygo, PAL.ppurpura, PAL.ppurpuraj, PAL.czerj, PAL.blyskj }, 8) O.pkt(0, floor(y * .8), P.w, floor(y * .2) + 1, c(PAL.blyskj)) gwiazdy(P, 10, y * .25, 6)
		local dal, bli = Tl.domy() H.pas(P, dal, 260 + prz * .3, y - dal.h * .42) H.pas(P, bli, 120 + prz, y - bli.h * .52)
	end
	local JASNY, JASNYC, CIEM, CIEMC = mie(PAL.chodnik, PAL.ppurpuraj, .42), mie(PAL.chodnikc, PAL.ppurpura, .56), mie(PAL.fioletc, PAL.mapac, .45), mie(PAL.fioletc, PAL.mapac, .7)
	local function chodnik(P, y, a, b)
		y = floor(y) O.pkt(0, y, P.w, P.h, a) O.pkt(0, y, P.w, 3, INK) O.pkt(0, y + 3, P.w, 4, mie(PAL.papier, PAL.fiolet, .4))
		local v, s, n = y + 12, 14, 0 while v < P.h do O.pkt(0, floor(v), P.w, 2, b) for x = -1, P.w // (s * 4) + 1 do O.pkt(floor((x + n % 2 * .5) * s * 4), floor(v), 2, floor(s), b) end v += s s *= 1.3 n += 1 end
	end
	local function miska(x, y, r)
		pole({ { x - r - 3, y - r * .62 }, { x + r + 3, y - r * .62 }, { x + r * .8 + 3, y + 3 }, { x - r * .8 - 3, y + 3 } }, INK) O.wz(floor(x - r - 3), floor(y - r * .84), floor(2 * r + 6), floor(r * .46), function(a, b) local d = ((a - r - 3) / (r + 3)) ^ 2 + ((b - r * .23) / (r * .23)) ^ 2 return d < .8 and c(PAL.skora) or d < 1 and INK or nil end)
		pole({ { x - r, y - r * .5 }, { x + r, y - r * .5 }, { x + r * .8, y }, { x - r * .8, y } }, c(PAL.czer)) O.pkt(floor(x - r * .95), floor(y - r * .5), floor(r * 1.9), 3, c(PAL.czerj))
	end
	local function wielka(r) r = floor(r) return raz("wielka2" .. r, function() -- Wielka Włóczka
		local k = { c(PAL.zloto), c(PAL.zloto), c(PAL.blyskj), c(PAL.zloto), c(PAL.zlotoc) }
		local s = Kx.obraz(2 * r + 8, 2 * r + 8, function() O.wz(0, 0, 2 * r + 8, 2 * r + 8, function(q, v)
			local a, b = (q - r - 4) / r, (v - r - 4) / r local d = a * a + b * b
			if d > (1 + 4 / r) ^ 2 then return nil elseif d > 1 then return INK end
			for i, kat in { .5, 2.5, 1.5 } do
				local u, w = a * cos(kat) + b * sin(kat), b * cos(kat) - a * sin(kat)
				local m = w - (.22 - i * .1) + .34 * u * u
				if i == 3 or abs(m) < .36 then
					if i < 3 and abs(m) > .36 - 3 / r then return INK end
					local n = m * r / 7 if n % 1 < .2 then return c(PAL.zlotoc) end
					return d > .8 and k[floor(n) % 2 * 4 + 1] or k[floor(n) % 5 + 1]
				end
			end
			return k[1]
		end) end)
		s.ox, s.oy = -r - 4, -r - 4 return s
	end) end
	local function luna(P, x, y, r) r = floor(r) local s = raz("luna" .. r, function() return Kx.obraz(2 * r, 2 * r, function() blask(r, r, 12, r, c(PAL.blyskj), 6) end) end) O.plat(s, floor(x) - r, floor(y) - r) end

	-- ==================== BRAMA: LĄDOWANIE W ŚREDNIOWIECZU ====================
	local B = Kx.O.brama.strony
	B[3][1] = { -- czarnoksiężnik w zupie
		sam = true, tlo = function(P)
			mur(P, P.h, PAL.kzmur, PAL.kzmurc) for i = 0, 3 do local x = floor(P.w * (.12 + i * .26)) O.pkt(x - 25, -2, 50, floor(P.h * .4), INK) O.pkt(x - 22, 0, 44, floor(P.h * .4) - 3, c(PAL.kzflag)) pole({ { x - 22, P.h * .4 - 24 }, { x + 22, P.h * .4 - 24 }, { x, P.h * .4 - 44 } }, INK) tarcza(x, P.h * .17, 11, c(PAL.zloto)) end
			blask(P.w * .5, P.h * .5, 30, P.h * .8, mie(PAL.kzmur, PAL.swiatlo, .6), 8)
		end,
		rys = function(P)
			local x, y = P.w * .46, P.h * .9 local d = drga(P, 0, .6)
			daj(kot(P, "krol", 4, 2.3, "boi", P.t * 2), P.w * .82, P.h * .82)
			para(P, 3, 4, { x + d, y - P.h * .04, 15, "stoi" }, { P.w * .19, y - P.h * .11, 26, "siedzi" }, P.t * 4, 6)
			-- stół, a na nim misa z zupą i z czarnoksiężnikiem
			O.pkt(0, floor(y - P.h * .13), P.w, floor(P.h * .3), INK) O.pkt(0, floor(y - P.h * .13) + 4, P.w, floor(P.h * .3), c(PAL.kzbel)) for i = 0, 5 do O.pkt(floor(i * P.w / 5), floor(y - P.h * .13) + 4, 3, 80, INK) end
			local r = P.h * .24 for f = 1, 2 do local a = f == 1 and 4 or 0 pole({ { x - r * 1.25 - a, y - P.h * .2 - a }, { x + r * 1.25 + a, y - P.h * .2 - a }, { x + r * .8 + a, y + P.h * .02 + a }, { x - r * .8 - a, y + P.h * .02 + a } }, f == 1 and INK or c(PAL.zloto)) end O.pkt(floor(x - r * 1.2), floor(y - P.h * .2), floor(r * 2.4), 7, c(PAL.czerj))
			for i = 0, 8 do local e = min(1, P.t * 1.1 - i * .02) if e > 0 and e < 1 then tarcza(x + (i - 4) * P.w * .07 * e, y - P.h * .2 - sin(e * pi) * P.h * (.3 + i % 3 * .12), 6 + i % 3 * 2, c(PAL.czerj)) end end
		end,
		pod = { { "Eight hundred years earlier, a wizard fell into a king's soup.", "gl" }, { "The dog had grown on the way down.", "dl", od = 1.9 } }, zz = { { "SPLOSH!", .6, .28, 6, PAL.czerj, od = .15 } }, dz = { { "g_plusk", 1.2, .8, .1 }, { "g_smiechM", .7, .8, .9 } },
		dym = { { "Guards! There is a cat in my soup!", .8, .16, .8, .4, od = .8, mw = 170 }, { "Lovely castle. I will take it.", .33, .34, .43, .5, od = 1.6, r = "zly", mw = 170 } },
	}
	B[4][2] = { -- skok
		tlo = function(P) promienie(P, P.w * .5, P.h * .5, 20, PAL.pturkus, PAL.pindygo) kreski(P, P.w * .5, P.h * .5, P.h * .7, PAL.pturkusj, 11) end,
		rys = function(P)
			wir(P, P.w * .5, P.h * .5, P.h * .4, P.t * 1.6)
			for i, q in { "dziad", "zaklinacz", "rybak", "maly", "sklep" } do local a = i * 1.26 + P.t * .5 daj(kot(P, q, i * 70 + floor(P.t * 6) * 45, q == "maly" and .9 or 1.25, "boi", 0), P.w * .5 + cos(a) * P.w * .34, P.h * .56 + sin(a) * P.h * .3) end
			daj(kot(P, "ja", 20, 1.8, "gotowy", P.t * 3), P.w * .5, P.h * .66 + sin(P.t * 4) * 5)
		end,
		dym = { { "NOBODY SAID JUMP YET!", .36, .14, .3, .34, r = "krzyk", mw = 200 }, { "NOT THE BATHTUB!", .72, .88, .84, .7, od = .9, r = "krzyk", mw = 190 } }, dz = { { "g_portal", 1, 1 }, { "g_piskK", .8, .8, .3 } },
	}
	B[5] = {
		{ -- stóg siana
			sam = true, tlo = function(P) dyw(P, 0, P.h * .72, { PAL.nieb, PAL.niebj, PAL.krem, PAL.kzrano }) zamek(P.w * .76, P.h * .6, P.h * .38, 0) wzgorza(P, P.h * .66, P.h * .08, PAL.kzlakac, PAL.kzlaka, 1.4) wzgorza(P, P.h * .84, P.h * .08, PAL.kzlaka, PAL.kzslom, 4) end,
			rys = function(P)
				local x, y, r = P.w * .33, P.h * .97, P.h * .3
				wir(P, x, P.h * .16, P.h * .13, P.t * 1.6)
				for i, q in { { "rybak", -.7, 20 }, { "dziad", .1, 200 }, { "zaklinacz", .75, 40 } } do daj(kot(P, q[1], q[3], 1.35, i == 2 and "macha" or "rece", P.t * 8 + i * 2), x + q[2] * r, y - r * (i == 2 and .72 or .45)) end
				-- stóg
				for f = 1, 2 do local d = f == 1 and 4 or 0 pole({ { x - r * .7 - d, y - r * .62 - d }, { x + r * .7 + d, y - r * .62 - d }, { x + r * 1.25 + d, y + 6 }, { x - r * 1.25 - d, y + 6 } }, f == 1 and INK or c(PAL.kzslom)) end for i = 0, 40 do O.pkt(floor(x + (i * 37 % 100 / 50 - 1) * r * .9), floor(y - r * .55 + i * 23 % 100 / 100 * r * .5), 3, 10, c(PAL.kzslomc)) end
				daj(kot(P, "ja", 30, 1.7, "gotowy", P.t * 3), P.w * .55, P.h * .97)
				local e = min(1, P.t / .5) if e < 1 then daj(kot(P, "maly", floor(P.t * 14) * 45, 1, "boi", 0), x, P.h * (.16 + e * .5)) else daj(kot(P, "maly", 20, 1, "rece", P.t * 8), x - r * .3, y - r * .66) end
				pylki(P, 10, PAL.kzslom, 40, 4)
			end,
			pod = { { "The cats landed a little further down the hill.", "gl" } }, zz = { { "FLUMP!", .5, .42, 6, PAL.zloto, od = .5 } }, dym = { { "A castle! I bet they have a big kitchen.", .82, .74, .6, .82, od = 1.2, mw = 200 } }, dz = { { "g_sloma", 1, .8, .5 }, { "g_miech", .6, 1, 1 } },
		},
		{ -- wanna i wieśniacy
			tlo = function(P) dyw(P, 0, P.h * .8, { PAL.niebj, PAL.krem, PAL.kzrano }) chata(P.w * .2, P.h * .74, P.h * .4) chata(P.w * .84, P.h * .72, P.h * .34) O.pkt(0, floor(P.h * .73), P.w, P.h, c(PAL.kzlaka)) O.pkt(0, floor(P.h * .73), P.w, 3, INK) for i = 0, 30 do O.pkt(i * 83 % P.w, floor(P.h * .76) + i * 37 % floor(P.h * .22), 3, 6, c(PAL.kzlakac)) end end,
			rys = function(P)
				daj(kot(P, "hydraulik", -20, 1.8, "wskazuje", P.t * 3), P.w * .64, P.h * .9) daj(pudlo(P, 2.3, 4), P.w * .43, P.h * .95)
				for i, q in { { .1, 1.35 }, { .22, 1.2 }, { .92, 1.3 } } do daj(kot(P, i == 2 and "k_maly" or i == 3 and "otis" or "quest", i == 3 and -40 or 50, q[2], "boi", P.t * 3 + i), P.w * q[1], P.h * (.93 + i % 2 * .03)) end
			end,
			dym = { { "WITCHCRAFT!", .22, .3, .14, .68, r = "krzyk", mw = 170 }, { "No. Plumbing.", .7, .46, .65, .6, od = 1, mw = 140 } }, dz = { { "g_piskK", .8, 1.1 }, { "g_miech", .4, .8, 1 } },
		},
		{ -- wioska
			tlo = function(P) dyw(P, 0, P.h * .8, { PAL.pnoc, PAL.pindygo, PAL.fioletj, PAL.kzrano }) gwiazdy(P, 50, P.h * .4, 6) zamek(P.w * .7, P.h * .58, P.h * .34, 0) wzgorza(P, P.h * .64, P.h * .07, PAL.fioletc, PAL.fiolet, 2) chata(P.w * .14, P.h * .82, P.h * .4) chata(P.w * .9, P.h * .82, P.h * .36) O.pkt(0, floor(P.h * .81), P.w, P.h, c(PAL.kzlakac)) O.pkt(0, floor(P.h * .81), P.w, 3, INK) blask(P.w * .5, P.h * .9, 30, P.h * .5, mie(PAL.kzlakac, PAL.ogienj, .45), 7) end,
			rys = function(P) ogien(P, P.w * .5, P.h * .94, 1.5) daj(kot(P, "dziad", 60, 2, "siedzi", P.t * 2), P.w * .28, P.h * .97) daj(kot(P, "ja", -40, 1.8, "siedzi", P.t * 2), P.w * .72, P.h * .98) end,
			pod = { { "...a new home: THE VILLAGE.", "gp" } }, dym = { { "He is up in that castle, kitten. And he never pays for soup.", .36, .34, .3, .6, mw = 210 } }, dz = { { "ogien", .8, .8 } },
		},
	}

	-- ==================== ŚREDNIOWIECZE -> CESARSTWO SŁOŃCA ====================
	Kx.O.ruiny = {
		tyt = "THE SUN THIEF", strony = {
			{
				{ tlo = function(P)
					promienie(P, P.w * .5, P.h * .3, 26, PAL.blyskj, PAL.zloto, .02) blask(P.w * .5, P.h * .3, P.h * .2, P.h * .7, PAP, 10) slonce(P.w * .5, P.h * .27, P.h * .17, 0, "boi")
					schody(P.w * .5, P.h * .8, P.h * .72, P.h * .26, 5) gaszcz(P, P.h * .8, PAL.kzdz1, PAL.kzdz2, 2) O.pkt(0, floor(P.h * .78), P.w, P.h, c(PAL.kzdz2)) O.pkt(0, floor(P.h * .78), P.w, 3, INK)
					para(P, 2.4, 4, { P.w * .64, P.h * .83, 20, "czaruje" }, { P.w * .83, P.h * .82, 24, "siedzi" }, 1, 8) daj(kot(P, "dziad", 60, 2.1, "wskazuje"), P.w * .17, P.h * .82) daj(kot(P, "maly", 40, 1.3, "rece", 2), P.w * .28, P.h * .82) daj(kot(P, "ja", 22, 2.6, "gotowy"), P.w * .42, P.h * .83)
					lisc(-6, P.h * .1, P.h * .4, .7, PAL.kzdz1, PAL.kzdz3) lisc(P.w + 6, P.h * .34, P.h * .34, pi - .5, PAL.kzdz1, PAL.kzdz3)
					okladka(P, 5, "THE SUN THIEF", "BRING A HAT. WHILE THE SUN LASTS.")
				end },
			},
			{ u = "3b",
				{ -- zamek w gruzach
					tlo = function(P) dyw(P, 0, P.h, { PAL.kzdal, PAL.kzrano, PAL.krem }) wieza(P.w * .16, P.h * .8, P.w * .16, P.h * .5, c(PAL.kzmur), c(PAL.kzmurc)) wieza(P.w * .88, P.h * .8, P.w * .14, P.h * .36, c(PAL.kzmur), c(PAL.kzmurc)) blask(P.w * .5, P.h * .7, 40, P.h * .6, c(PAL.krem), 9) O.pkt(0, floor(P.h * .8), P.w, P.h, c(PAL.kzmurc)) O.pkt(0, floor(P.h * .8), P.w, 3, INK) end,
					rys = function(P)
						local d = drga(P, 0, .7)
						local g = Random.new(4)
						daj(kot(P, "krol", 15, 2, "macha", P.t * 3), P.w * .5 + d, P.h * .92)
						for i = 1, 22 do local a, y, s = (i * 47 % 100 / 100 - .5) * P.w * .8, i * 31 % 100 / 100, g:NextInteger(16, 34) local e = max(0, 1 - P.t / (.3 + i % 4 * .12)) local x, v = floor(P.w * .5 + a), floor(P.h * (.86 + y * .12) - e * P.h * .7) O.pkt(x - 3, v - 3, s + 6, floor(s * .7) + 6, INK) O.pkt(x, v, s, floor(s * .7), c(i % 3 == 0 and PAL.kzmurj or PAL.kzmur)) O.pkt(x, v + floor(s * .5), s, floor(s * .2), c(PAL.kzmurc)) end
						chmura(P.w * .14, P.h * (.9 - min(.1, P.t * .06)), P.h * .09, c(PAL.krem)) chmura(P.w * .9, P.h * (.92 - min(.12, P.t * .05)), P.h * .08, c(PAL.krem))
					end,
					pod = { { "The castle fell down. The king was still in charge of it.", "gl", mw = 300 } }, zz = { { "KRRASH!", .7, .34, 6, PAL.kzflag, od = .15 } }, dym = { { "Is my crown straight?", .22, .46, .42, .66, od = 1, mw = 140 } }, dz = { { "rozpad", 1, .6 }, { "g_kamien", 1, .7, .2 }, { "g_drzewopada", .8, .7, .3 } },
				},
				{ -- Grimalkin ucieka
					tlo = function(P) dyw(P, 0, P.h, { PAL.pnoc, PAL.pgrim, PAL.fiolet }) kreski(P, P.w * .6, P.h * .45, P.h * .5, PAL.pgrimj, 6) wieza(P.w * .69, P.h * 1.02, P.w * .66, P.h * .24, c(PAL.kzmur), c(PAL.kzmurc)) end,
					rys = function(P) wir(P, P.w * .66, P.h * .42, P.h * .3, P.t * 1.5) para(P, 2.5, 4, { P.w * .55, P.h * .8, 30, "ciagnie" }, { P.w * .84, P.h * .78, -62, "zapiera" }, P.t * 7, 5) daj(kot(P, "ja", 60, 2.1, "gotowy", P.t * 3), P.w * .15, P.h * .97) end,
					dym = { { "You again?! Do you cats never sleep?", .32, .18, .51, .42, r = "zly", mw = 190 }, { "SIXTEEN HOURS A DAY!", .2, .5, .16, .72, od = 1.2, r = "krzyk", mw = 120 } }, dz = { { "g_portal", 1, .8 }, { "g_smiechM", .8, .8, .3 } },
				},
				{ -- kto tu kogo prowadzi
					sam = true, tlo = function(P) mur(P, P.h * .82, PAL.kzmur, PAL.kzmurc) O.pkt(0, floor(P.h * .82), P.w, P.h, c(PAL.kzmurc)) O.pkt(0, floor(P.h * .82), P.w, 3, INK) blask(P.w * .62, P.h * .4, P.h * .2, P.h * .9, c(PAL.kzmurj), 8) end,
					rys = function(P)
						cerber(P, P.w * .71, P.h * .36 + sin(P.t * 1.6) * 4, P.h * .21, mie(PAL.kzmurc, PAL.mapac, .55), P.t % 3 > 2.7, 3)
						-- mag jedzie na butach: smugi i kurz
						for i = 0, 3 do O.pkt(floor(P.w * (.12 + i * .035)), floor(P.h * (.93 + i % 2 * .03)), floor(P.w * .1), 3, INK) end
						for i = 0, 3 do local e = (P.t * 1.3 + i / 4) % 1 chmura(P.w * .29 - (16 + e * 60) * P.k, P.h * .95 - e * 16, (4 + e * 8) * P.k, c(PAL.kzmurj)) end
						para(P, 2.9, 4, { P.w * .33, P.h * .96, 74, "idzie" }, { P.w * .6, P.h * .97, 66, "idzie" }, P.t * 7, 3)
					end,
					pod = { { "Now it was hard to say who was walking whom.", "gl", mw = 440 } }, dym = { { "Heel! HEEL!", .16, .42, .29, .56, od = .5, r = "zly", mw = 140 }, { "I have the strangest dreams.", .92, .2, .71, .5, od = 1.3, r = "mysl", mw = 170 } }, dz = { { "g_kroki", .7, .8, .2 }, { "g_wilk", .4, 1.4, .6 }, { "g_lew", .4, .5, 1.2 } },
				},
			},
			{
				{ -- legenda o słońcu
					sam = true, tlo = function(P) skala(P) end,
					rys = function(P)
						local x, y, r = P.w * .5, P.h * .44, P.h * .15 for i = 0, 11 do local a = i * pi / 6 + P.t * .1 pole({ { x + cos(a) * r * 1.6, y + sin(a) * r * 1.6 }, { x + cos(a + .14) * r * 1.16, y + sin(a + .14) * r * 1.16 }, { x + cos(a - .14) * r * 1.16, y + sin(a - .14) * r * 1.16 } }, c(PAL.pterakc)) end
						for q = -1, 1, 2 do pole({ { x + q * r * .8, y - r * 1.2 }, { x + q * r * .9, y - r * .3 }, { x + q * r * .1, y - r * .8 } }, c(PAL.zloto)) end tarcza(x, y, r, c(PAL.zloto)) for q = -1, 1, 2 do O.pkt(floor(x + q * r * .36) - 4, floor(y - r * .1), 8, 8, c(PAL.pterakc)) end O.pkt(floor(x) - 4, floor(y + r * .3), 8, 4, c(PAL.pterakc))
						for i = 0, 5 do pole({ { P.w * .5 - (i + 2) * P.w * .045, P.h * (.68 + i * .045) }, { P.w * .5 + (i + 2) * P.w * .045, P.h * (.68 + i * .045) }, { P.w * .5 + (i + 2) * P.w * .045, P.h * (.68 + i * .045) + 9 }, { P.w * .5 - (i + 2) * P.w * .045, P.h * (.68 + i * .045) + 9 } }, c(PAL.pterak)) end
						for i = 0, 7 do local q = i < 4 and .05 + i * .07 or .7 + (i - 4) * .07 sylw(kot(P, "maly", i < 4 and 45 or -45, 1.3, "rece", floor(P.t * 4) + i), P.w * q, P.h * .9 - abs(sin(P.t * 3 + i)) * 6, c(PAL.pterakc)) end
					end,
					pod = { { "Long before kings there was the SUN EMPIRE. Climb up to the sun, and it grants you one wish.", "gl", mw = 370 } }, dym = { { "A nap!", .16, .56, .12, .72, od = .8, mw = 110 }, { "A bigger nap!", .84, .5, .86, .72, od = 1.5, mw = 130 } }, dz = { { "g_gong", .5, 1 } },
				},
				{ -- życzenie
					tlo = function(P) promienie(P, P.w * .66, P.h * .3, 22, PAL.zloto, PAL.blyskj) blask(P.w * .7, P.h * .3, 30, P.h * .6, PAP, 9) end,
					rys = function(P) slonce(P.w * .76, P.h * .3, P.h * .14, P.t, "boi") daj(grim(P, 45, 3.1, floor(P.t) % 2 == 0 and "czaruje" or "smieje", floor(P.t * 5)), P.w * .38, P.h * 1.02) end,
					dym = { { "I wish for EVERYTHING.", .3, .2, .36, .36, r = "zly", mw = 180 }, { "That is not how it works.", .76, .59, .78, .44, od = 1.1, mw = 160 } }, dz = { { "g_smiechM", 1, .75 } },
				},
				{ -- trzymajcie się
					tlo = function(P) dyw(P, 0, P.h, { PAL.pindygo, PAL.pturkus, PAL.pindygo }) kreski(P, P.w * .85, P.h * .4, P.h * .5, PAL.pturkusj, 9) end,
					rys = function(P)
						wir(P, P.w * .93, P.h * .36, P.h * .26, P.t * 1.6)
						for i, q in { "rybak", "hydraulik", "zaklinacz", "dziad", "ja" } do local e = i / 5 daj(kot(P, q, 60, 1.35, i == 5 and "gotowy" or "biegnie", P.t * 9 + i * 2), P.w * (.02 + e * .74), P.h * (1 - e * .4) + sin(P.t * 6 + i) * 6) end
					end,
					dym = { { "Everybody hold on to somebody!", .5, .16, .72, .4, mw = 200 }, { "Who is holding Kevin?", .4, .92, .2, .82, od = 1.1, mw = 190 } }, dz = { { "g_portal", 1, 1 }, { "wiwat", .5, 1.1, .3 } },
				},
			},
			{
				{ -- dżungla
					sam = true, tlo = function(P) dzungla(P, P.h * .62) lisc(-8, P.h * .4, P.h * .44, .6, PAL.kzdz1, PAL.kzdz3) lisc(-8, P.h * .8, P.h * .34, -.3, PAL.kzdz2, PAL.kzdz3) lisc(P.w + 8, P.h * .6, P.h * .4, pi + .5, PAL.kzdz1, PAL.kzdz3) end,
					rys = function(P)
						for i, q in { { "maly", 1 }, { "zaklinacz", 1.5 }, { "rybak", 1.5 }, { "dziad", 1.6 }, { "ja", 1.8 } } do local x = P.w * (.2 + i * .115) + min(1, P.t / 3) * P.w * .03 daj(kot(P, q[1], 60, q[2], "idzie", P.t * 9 + i * 2), x, P.h * .95 - abs(sin(P.t * 6 + i)) * 4) end
						pylki(P, 12, PAL.kzlaw, 20, 3)
					end,
					pod = { { "Older than the castle. Older than the pyramids. Much, much more humid.", "gl", mw = 330 } }, dym = { { "My hat is growing moss.", .32, .48, .43, .64, od = .8, mw = 160 }, { "That is not your hat.", .78, .54, .68, .72, od = 1.5, mw = 160 } }, dz = { { "g_ptero", .5, 1.3 }, { "g_zaba", .5, 1, .8 } },
				},
				{ -- żaba w kapeluszu? pomnik ziewa
					tlo = function(P) dyw(P, 0, P.h, { PAL.kzdzc, PAL.kzdz1, PAL.kzdz2 }) gaszcz(P, P.h * .4, PAL.kzdzc, PAL.kzdz1, 5, true) O.pkt(0, floor(P.h * .82), P.w, P.h, c(PAL.kzdz1)) O.pkt(0, floor(P.h * .82), P.w, 3, INK) end,
					rys = function(P)
						local x, y, r = P.w * .62, P.h * .84, P.h * .3 -- kamienna głowa
						for f = 1, 2 do local d, k = f == 1 and 4 or 0, f == 1 and INK or c(PAL.kzkam) O.pkt(floor(x - r - d), floor(y - r * 1.5 - d), floor(2 * (r + d)), floor(r * 1.5 + d), k) for q = -1, 1, 2 do pole({ { x + q * r * .7, y - r * 2 - d }, { x + q * r * .7 + r * .32 + d, y - r * 1.45 }, { x + q * r * .7 - r * .32 - d, y - r * 1.45 } }, k) end end
						O.pkt(floor(x + r * .5), floor(y - r * 1.5), floor(r * .5), floor(r * 1.5), c(PAL.kzkamc)) O.pkt(floor(x - r), floor(y - r * 1.5), floor(r * 2), 6, c(PAL.kzkamj))
						for q = -1, 1, 2 do O.pkt(floor(x + q * r * .45 - r * .2), floor(y - r * 1.05), floor(r * .4), floor(r * .3), INK) if P.t > .9 then O.pkt(floor(x + q * r * .45 - r * .1), floor(y - r * 1), floor(r * .2), floor(r * .2), c(PAL.pturkusj)) end end O.pkt(floor(x - r * .5), floor(y - r * .45), floor(r), floor(r * .22), INK) for i = 0, 3 do O.pkt(floor(x - r * .42 + i * r * .24), floor(y - r * .45), floor(r * .14), floor(r * .12), PAP) end
						daj(kot(P, "sklep", 45, 1.7, "wskazuje", P.t * 3), P.w * .2, P.h * .96)
					end,
					dym = { { "Nice statue. How much?", .3, .38, .22, .62, mw = 170 }, { "I am not for sale.", .72, .14, .66, .34, od = 1.1, mw = 150 } }, dz = { { "g_kamien", .7, .6, 1 } },
				},
				{ -- ruiny: nowy dom
					tlo = function(P) dyw(P, 0, P.h * .8, { PAL.pnoc, PAL.pindygo, PAL.ppurpura, PAL.kzrano }) gwiazdy(P, 46, P.h * .4, 8) schody(P.w * .72, P.h * .74, P.h * .4, P.h * .36, 6, PAL.pindygo) gaszcz(P, P.h * .72, PAL.kzdzc, PAL.kzdz1, 4) O.pkt(0, floor(P.h * .82), P.w, P.h, c(PAL.kzkamc)) O.pkt(0, floor(P.h * .82), P.w, 3, INK) for q = 0, 1 do local x = floor(P.w * (.08 + q * .82)) O.pkt(x - 3, floor(P.h * .46), 36, floor(P.h * .4), INK) O.pkt(x, floor(P.h * .46) + 3, 30, floor(P.h * .4) - 6, c(PAL.kzkam)) O.pkt(x + 18, floor(P.h * .46) + 3, 12, floor(P.h * .4) - 6, c(PAL.kzkamc)) end blask(P.w * .5, P.h * .9, 30, P.h * .5, mie(PAL.kzkamc, PAL.ogienj, .5), 7) end,
					rys = function(P) ogien(P, P.w * .5, P.h * .94, 1.5) daj(kot(P, "dziad", 60, 2, "siedzi", P.t * 2), P.w * .29, P.h * .97) daj(kot(P, "ja", -40, 1.8, "siedzi", P.t * 2), P.w * .72, P.h * .98) end,
					pod = { { "...a new home: THE RUINS.", "gp" } }, dym = { { "No roof. No walls. No rent. I like it.", .36, .4, .31, .62, mw = 200 } }, dz = { { "ogien", .8, .8 } },
				},
			},
		},
	}

	-- ==================== CESARSTWO SŁOŃCA -> PODZIEMIA ====================
	Kx.O.pieklo = {
		tyt = "BAD DOG", strony = {
			{
				{ tlo = function(P)
					promienie(P, P.w * .5, P.h * .45, 24, PAL.kzp3, PAL.kzp2, .02) blask(P.w * .5, P.h * .42, P.h * .2, P.h * .75, c(PAL.kzp4), 10) cerber(P, P.w * .5, P.h * .2, P.h * .23, INK, true, 12)
					for x = 0, P.w - 1, 2 do local v = floor(P.h * .77 + sin(x * .02) * 6) O.pkt(x, v - 3, 2, 3, INK) O.pkt(x, v, 2, P.h - v, c(PAL.kzp1)) O.pkt(x, v, 2, 5, c(PAL.kzp4)) end
					daj(grim(P, 20, 1.5, "stoi", 1), P.w * .82, P.h * .82) daj(kot(P, "dziad", 60, 2.1, "stoi"), P.w * .18, P.h * .82) daj(kot(P, "maly", 40, 1.3, "boi", 2), P.w * .3, P.h * .82) daj(kot(P, "ja", 22, 2.6, "gotowy"), P.w * .5, P.h * .83)
					okladka(P, 6, "BAD DOG", "THREE HEADS. ZERO MANNERS.")
				end },
			},
			{ u = "3b",
				{ -- oddaje słońce
					tlo = function(P) promienie(P, P.w * .4, P.h * .7, 22, PAL.ppurpura, PAL.pgrim) blask(P.w * .72, P.h * .3, 20, P.h * .6, c(PAL.zloto), 8) end,
					rys = function(P) local e = min(1, P.t / .5) daj(grim(P, 35, 2.4, "smieje", floor(P.t * 4)), P.w * .3 + drga(P, 0, .5), P.h * .98) slonce(P.w * (.36 + e * .36), P.h * (.62 - e * .28), P.h * (.03 + e * .12), P.t, "boi") iskry(P, P.w * .6, P.h * .8, P.w * .3, P.h * .7, PAL.zloto, 14) end,
					pod = { { "Grimalkin gave the sun back. Not politely.", "gl" } }, zz = { { "BUUURP!", .36, .5, 6, PAL.zloto, od = .1 } }, dym = { { "I need a bath.", .8, .74, .74, .52, od = 1, mw = 130 } }, dz = { { "g_brzuch", 1.2, .7, .05 }, { "poziom", .5, 1.2, .8 } },
				},
				{ -- mały i pokonany
					tlo = function(P) dyw(P, 0, P.h * .8, { PAL.pturkusj, PAL.krem, PAL.kzrano }) O.pkt(0, floor(P.h * .78), P.w, P.h, c(PAL.kzkam)) O.pkt(0, floor(P.h * .78), P.w, 3, INK) for i = 0, P.w // 60 do O.pkt(i * 60, floor(P.h * .78), 2, P.h, c(PAL.kzkamc)) end end,
					rys = function(P) daj(grim(P, 24, 2.3, "stoi", floor(P.t * 2)), P.w * .25, P.h * .96) osc(P.w * .46, P.h * .93, 26 * P.k) daj(kot(P, "dziad", 2, 2.5, "stoi", P.t * 2), P.w * .76, P.h * .98) end,
					dym = { { "I only wanted more than one fish bone.", .34, .13, .27, .42, r = "zly", mw = 190 }, { "You could have just come to dinner.", .7, .37, .75, .53, od = 1.2, mw = 190 } }, dz = { { "g_wdech", .6, .8 } },
				},
				{ -- smycz pęka
					sam = true, tlo = function(P) dyw(P, 0, P.h, { PAL.kzp1, PAL.kzp2, PAL.kzp3 }) kreski(P, P.w * .5, P.h * .55, P.h * .55, PAL.kzp4, 7) blask(P.w * .5, P.h * .6, 30, P.h * .7, c(PAL.kzp4), 8) end,
					rys = function(P)
						local f, e, po = floor(P.t * 6), min(1, P.t / 2.2), P.t > .5
						local k = 2.5 + floor(e * 4) * .2 local s = { P.w * (P.tel and .42 or .47) + drga(P, .3, 2.4), P.h * (P.tel and .66 or .71), 38, po and "warczy" or "stoi" }
						local x, y = kark(P, k, 5, s, f)
						-- złota smycz: cała, a po chwili dwa końce
						if po then
							local u = min(1, (P.t - .5) * 3)
							smycz(-6, P.h * .5, P.w * (.33 - .15 * u), P.h * (.52 + .2 * u), 26 * u, P.t, 4) smycz(P.w * (.33 - .15 * u), P.h * (.52 + .2 * u), P.w * (.35 - .13 * u), P.h * (.5 + .1 * u), 10, P.t, 4)
							for i = 0, 17 do local a, r = i * 2.4, (.3 + i % 5 * .17) * min(1, (P.t - .5) * 2.4) * P.h * .5 local a_, b_ = P.w * .29 + cos(a) * r * 1.3, P.h * .5 + sin(a) * r * .8 if i % 3 == 0 then O.gwiazdka(floor(a_), floor(b_), 5 + floor(sin(P.t * 8 + i) * 2), c(PAL.blyskj)) else O.pkt(floor(a_) - 4, floor(b_) - 3, 9, 6, INK) O.pkt(floor(a_) - 2, floor(b_) - 1, 5, 3, c(PAL.zloto)) end end
						else smycz(-6, P.h * .5, x, y, 4, P.t, 4) end
						daj(pies(P, 5, s[3], k, s[4], f), s[1], s[2])
						if po then local a, b = x - 62 * P.k, y - (30 + sin(P.t * 9) * 5) * P.k smycz(x, y, a, b, -12 * P.k, P.t, 4) smycz(a, b, a - 12 * P.k, b + 16 * P.k, 0, P.t, 4) end
						-- głęboko w środku: okienko do PICKLE, ze światłem z jego piersi
						if P.t > 1.2 then
							local u = min(1, (P.t - 1.2) / .3) local a, b, r = P.w * .76, P.h * .42, P.h * .27 * u
							local p0, p1 = s[1] + 18 * P.k, s[2] - P.h * .26
							pole({ { p0, p1 - 5 }, { p0, p1 + 5 }, { a, b + r * .9 }, { a, b - r * .9 } }, mie(PAL.kzp4, PAL.blyskj, .55)) tarcza(p0, p1, 9 * P.k, INK) tarcza(p0, p1, 6 * P.k, c(PAL.blyskj))
							tarcza(a, b, r + 5, INK) tarcza(a, b, r, c(PAL.zloto)) tarcza(a, b, r * .84, c(PAL.blyskj)) tarcza(a, b, r * .5, PAP)
							if u >= 1 then daj(pies(P, 0, 38, 3.1, "stoi", floor(P.t * 9)), a, b + r * .62) end
						end
					end,
					pod = { { "The leash was too thin.", "gl" }, { "There was not much PICKLE left in him. Just a little bit, deep inside. Wagging.", "dp", od = 1.5, mw = 360 } }, zz = { { "SNAP!", .26, .26, 7, PAL.blyskj, od = .5 } }, dz = { { "g_trzask", 1.2, .8, .5 }, { "g_trzask", 1.2, .7, .75 }, { "g_lew", .9, .6, 1 }, { "g_wilk", .4, 1.9, 1.9 } },
				},
			},
			{
				{ -- Cerberus
					sam = true, tlo = function(P) dyw(P, 0, P.h, { PAL.kzp1, PAL.kzp2, PAL.kzp3, PAL.kzp4 }) promienie(P, P.w * .5, P.h * .4, 18, PAL.kzp2, PAL.kzp3) blask(P.w * .5, P.h * .5, P.h * .3, P.h * .95, c(PAL.kzp4), 10) end,
					rys = function(P)
						iskry(P, P.w * .5, P.h, P.w * .5, P.h, PAL.kzp4, 24)
						-- rządzi ta głowa, która akurat mówi; na koniec ryczą wszystkie
						local et = P.t < .6 and 4 or P.t < 1.3 and 1 or P.t < 2 and 2 or P.t < 3 and 3 or 2
						dajSk(pogromca(45, et, P.t > 3 and "ryczy" or "stoi", floor(P.t * 3) % 4), P.w * .5 + drga(P, 0, .7), P.h * .97, P.h * (P.tel and .76 or .88) / 150)
						daj(grim(P, 160, 1.3, "stoi", 0), P.w * .15, P.h * .98)
					end,
					pod = { { "It took nine nights to sing CERBERUS to sleep. It took one bad day to wake him.", "gl", mw = 350 } }, dym = { { "WHO PUT A LEASH ON US?!", .18, .4, .37, .54, od = .6, r = "zly", mw = 150 }, { "Is it dinner?", .74, .2, .56, .3, od = 1.3, r = "zly", mw = 150 }, { "Hush. We have a door to open.", .85, .48, .64, .56, od = 2, r = "zly", mw = 150 } }, dz = { { "g_lew", 1.2, .5 }, { "wielkie", 1, .5, .2 } },
				},
				{ -- kopie dziurę
					tlo = function(P) dyw(P, 0, P.h * .7, { PAL.pturkusj, PAL.krem, PAL.kzrano }) O.pkt(0, floor(P.h * .7), P.w, P.h, c(PAL.kzkam)) O.pkt(0, floor(P.h * .7), P.w, 3, INK) blask(P.w * .5, P.h * .76, 20, P.h * .45, c(PAL.kzp4), 7) O.wz(floor(P.w * .5 - P.h * .36), floor(P.h * .7), floor(P.h * .72), floor(P.h * .18), function(q, r) return (q / (P.h * .36) - 1) ^ 2 + (r / (P.h * .09) - 1) ^ 2 < 1 and INK or nil end) end,
					rys = function(P)
						-- z dziury wystają trzy ogony i leci ziemia
						for q = -1, 1 do local a = sin(P.t * 11 + q) * 12 pole({ { P.w * .5 + q * 30 - 9, P.h * .78 }, { P.w * .5 + q * 34 + a - 5, P.h * .48 }, { P.w * .5 + q * 34 + a + 5, P.h * .48 }, { P.w * .5 + q * 30 + 9, P.h * .78 } }, INK) end
						for i = 0, 15 do local e = (P.t * 1.4 + i / 16) % 1 local x = P.w * .5 + (i % 2 == 0 and 1 or -1) * e * P.w * (.2 + i % 4 * .08) O.pkt(floor(x) - 7, floor(P.h * .74 - sin(e * pi) * P.h * (.3 + i % 3 * .14)), 14 - i % 3 * 3, 12 - i % 3 * 3, INK) O.pkt(floor(x) - 5, floor(P.h * .74 - sin(e * pi) * P.h * (.3 + i % 3 * .14)) + 2, 10 - i % 3 * 3, 8 - i % 3 * 3, c(PAL.kzkamc)) end
						daj(kot(P, "archeo", 45, 1.6, "rece", P.t * 8), P.w * .13, P.h * .96)
					end,
					zz = { { "DIG", .28, .3, 4, PAL.kzp4, od = .1 }, { "DIG", .5, .2, 5, PAL.kzp4, od = .4 }, { "DIG!", .74, .3, 6, PAL.kzp4, od = .7 } }, dym = { { "Beautiful technique!", .32, .56, .18, .74, od = 1.2, mw = 160 } }, dz = { { "g_kroki", 1, .7 }, { "g_kamien", .8, .9, .4 }, { "g_kamien", .8, .8, .8 } },
				},
				{ -- drzwi
					tlo = function(P) pieczara(P, P.h * .86) end,
					rys = function(P) wrota(P.w * .5, P.h * .88, P.h * .56, .16 + abs(sin(P.t * 1.3)) * .1, P.t) for i, q in { { .1, 1.3 }, { .9, 1.3 } } do demon(P, P.w * q[1], P.h * .97, q[2], "rece", P.t * 6 + i * 4, i == 1 and 40 or 5) end end,
					pod = { { "Under the world there is a DOOR. Behind it wait the demon cats.", "gl", mw = 300 } }, dym = { { "Let us out! We only want to push things off tables!", .5, .38, .5, .56, od = .8, r = "zly", mw = 210 } }, dz = { { "g_drzewo", 1, .5, .2 }, { "g_smiechK", .7, .7, .8 } },
				},
			},
			{
				{ -- latarnia
					tlo = function(P) dyw(P, 0, P.h, { PAL.pgrim, PAL.ppurpura, PAL.kzrano }) blask(P.w * .5, P.h * .7, 20, P.h * .6, c(PAL.kzlaw), 7) end,
					rys = function(P)
						daj(grim(P, 62, 3, "mowi", floor(P.t * 2)), P.w * .34, P.h * .97) daj(kot(P, "ja", 0, 2.9, "stoi", P.t * 3), P.w * .68, P.h * .98)
						local x, y, e = floor(P.w * .5), floor(P.h * .62 + sin(P.t * 2) * 3), P.tel and 1.2 or 1.7 local function pk(a, b, w, h, k) O.pkt(floor(x + (a - x) * e), floor(y + (b - y) * e), floor(w * e), floor(h * e), k) end pk(x - 13, y - 3, 26, 34, INK) pk(x - 10, y, 20, 28, c(PAL.zloto)) pk(x - 6, y + 4, 12, 20, c(PAL.kzlaw)) pk(x - 3, y + 8 + floor(P.t * 6) % 2, 6, 12, PAP) pk(x - 16, y + 28, 32, 6, INK) pk(x - 8, y - 12, 16, 3, INK) pk(x - 8, y - 12, 3, 10, INK) pk(x + 5, y - 12, 3, 10, INK)
					end,
					dym = { { "Take my lantern. It is dark down there.", .5, .15, .37, .42, r = "zly", mw = 190 }, { "And tell him... he was a good dog.", .16, .38, .3, .54, od = 1.4, r = "cicho", mw = 180 } }, dz = { { "g_dzwon", .4, 1.2, .6 } },
				},
				{ -- wanna
					tlo = function(P) dyw(P, 0, P.h, { PAL.kzkamc, PAL.kzp3, PAL.kzp2, PAL.kzp1 }) kreski(P, P.w * .5, P.h * 1.1, P.h * .8, PAL.kzp4, 9) end,
					rys = function(P)
						for i = 0, 13 do O.pkt(floor(P.w * (i * 37 % 100 / 100)), floor((i * 61 - P.t * 700) % (P.h + 120)) - 60, 3, 50 + i * 17 % 40, c(i % 2 == 0 and PAL.kzp4 or PAL.kzlaw)) end
						wanna(P, P.w * .5 + sin(P.t * 5) * 8, P.h * .88 + cos(P.t * 7) * 5, 3, { "rybak", "ja", "dziad" }, P.t * 8)
					end,
					dym = { { "FINE. THE BATHTUB!", .5, .16, .66, .42, r = "krzyk", mw = 220 } }, dz = { { "g_piskK", 1, .8 }, { "g_wiatr", 1, .9 }, { "g_smiechK", .6, 1, .6 } },
				},
				{ -- przystań
					sam = true, tlo = function(P)
						dyw(P, 0, P.h * .7, { PAL.kzp1, PAL.pnoc, PAL.fioletc, PAL.fiolet }) blask(P.w * .8, P.h * .5, 20, P.h * .5, c(PAL.kzp4), 7) wrota(P.w * .8, P.h * .64, P.h * .3, .12, 1)
						for i = 0, P.w // 40 do local x, h = i * 40 + 20, P.h * (.08 + i * 37 % 11 / 60) for f = 1, 2 do local d = f == 1 and 3 or 0 pole({ { x - 24 - d, -2 }, { x + 24 + d, -2 }, { x + (i % 3 - 1) * 6, h + d * 2 } }, f == 1 and INK or c(PAL.pnoc)) end end
						O.pkt(0, floor(P.h * .62), P.w, P.h, c(PAL.pturkus)) O.pkt(0, floor(P.h * .62), P.w, 3, INK) for i = 0, 40 do O.pkt(i * 97 % P.w, floor(P.h * .65) + i * 29 % floor(P.h * .3), 24 + i % 4 * 10, 3, c(PAL.pturkusj)) end
						-- świecące kryształy na brzegu
						for i, q in { .52, .6, .97, .03 } do for a = -1, 1 do local x, y, h = P.w * q + a * 13, P.h * .645, P.h * (.16 - abs(a) * .06) for f = 1, 2 do local d = f == 1 and 3 or 0 pole({ { x + a * 9, y - h - d * 2 }, { x + 8 + d, y }, { x - 8 - d, y } }, f == 1 and INK or c(a == 0 and PAL.pturkusj or PAL.pturkus)) end end end
						-- pomost
						for i = 0, 7 do local x = floor(P.w * .04 + i * P.w * .075) O.pkt(x, floor(P.h * .84), 9, P.h, INK) end O.pkt(0, floor(P.h * .8), floor(P.w * .64), floor(P.h * .09), INK) O.pkt(0, floor(P.h * .8) + 4, floor(P.w * .64) - 4, floor(P.h * .09) - 8, c(PAL.kzbel)) for i = 0, 12 do O.pkt(floor(i * P.w * .05), floor(P.h * .8), 3, floor(P.h * .09), INK) end
					end,
					rys = function(P)
						daj(kot(P, "dziad", 45, 1.8, "stoi", P.t * 2), P.w * .2, P.h * .87) daj(kot(P, "ja", 40, 1.7, "stoi", P.t * 3), P.w * .36, P.h * .87) daj(kot(P, "maly", 40, 1, "rece", P.t * 8), P.w * .47, P.h * .87)
						daj(pudlo(P, 1.8, 4), P.w * .74 + sin(P.t) * 6, P.h * .9 + sin(P.t * 2) * 3) iskry(P, P.w * .7, P.h, P.w * .4, P.h * .8, PAL.pturkusj, 16)
					end,
					pod = { { "...a new home, sort of: THE SAFE HAVEN.", "gl" } }, dym = { { "Nice view. Terrible neighbours.", .3, .42, .24, .62, od = .5, mw = 210 }, { "Can we keep one?", .58, .5, .49, .7, od = 1.4, mw = 140 } }, dz = { { "g_plusk", .5, .7 }, { "g_wiatr", .5, .7, .5 } },
				},
			},
		},
	}

	-- ==================== PO CERBERZE ====================
	Kx.O.koniec = {
		tyt = "NINE LIVES LATER", strony = {
			{
				{ tlo = function(P)
					promienie(P, P.w * .5, P.h * .5, 26, PAL.blyskj, PAL.kzrano, .02) blask(P.w * .5, P.h * .45, P.h * .2, P.h * .8, PAP, 10) slonce(P.w * .5, P.h * .22, P.h * .12, 0)
					O.pkt(0, floor(P.h * .75), P.w, P.h, c(PAL.kzlaka)) O.pkt(0, floor(P.h * .75), P.w, 3, INK) for i, q in { "zaklinacz", "hydraulik", "sklep", "quest", "brama", "archeo", "straznik", "rybak" } do daj(kot(P, q, 30 - i * 7, 1.6, i % 2 == 0 and "rece" or "macha", i), P.w * (.02 + i * .108), P.h * (.74 + i % 2 * .01)) end
					daj(grim(P, 12, 2.5, "stoi", 1), P.w * .83, P.h * .84) daj(pies(P, 0, 26, 3, "siedzi", 1), P.w * .6, P.h * .82) daj(kot(P, "dziad", 50, 2.2, "macha"), P.w * .22, P.h * .84) daj(kot(P, "ja", 20, 2.6, "rece", 2), P.w * .43, P.h * .84)
					okladka(P, 7, "NINE LIVES LATER", "THE LAST ISSUE. WASH YOUR PAWS.")
				end },
			},
			{
				{ -- drzwi się zamykają
					sam = true, tlo = function(P) pieczara(P, P.h * .86) blask(P.w * .5, P.h * .5, P.h * .2, P.h * .7, c(PAL.kzp4), 9) end,
					rys = function(P)
						local e = max(0, 1 - P.t / .6) wrota(P.w * .5 + drga(P, .6, 1.1), P.h * .88, P.h * .6, .7 * e, P.t)
						for i, q in { { .12, 50 }, { .24, 45 } } do daj(kot(P, i == 1 and "hydraulik" or "ja", q[2], 1.9, i == 1 and "rece" or "gotowy", P.t * 5 + i), P.w * q[1], P.h * .97) end daj(kot(P, "dziad", -45, 1.9, "wskazuje", P.t * 3), P.w * .84, P.h * .97)
					end,
					pod = { { "The last gate is shut. This time from the right side.", "gl" } }, zz = { { "BOOOM!", .5, .3, 8, PAL.blyskj, od = .55 } }, dym = { { "Sorry! We are closed!", .84, .32, .84, .62, od = 1.2, mw = 170 } }, dz = { { "g_goliat", 1.2, .6, .55 }, { "g_dzwon", .6, .7, .8 } },
				},
				{ -- kołysanka
					tlo = function(P) dyw(P, 0, P.h, { PAL.kzp1, PAL.fioletc, PAL.fiolet }) gwiazdy(P, 30, P.h * .5, 4) end,
					rys = function(P)
						dajSk(pogromca(20, 1, "spi", floor(P.t * 1.5) % 2), P.w * .64, P.h * .9, P.h * .76 / 150) for i = 0, 5 do local e = (P.t * .4 + i / 6) % 1 O.napisSr("Z", floor(P.w * (.48 + i % 3 * .17) + sin(e * 6) * 10), floor(P.h * (.34 - e * .28)), c(PAL.fioletj), 3 + i % 2) end
						daj(kot(P, "dziad", 60, 1.8, "siedzim", P.t * 2), P.w * .15, P.h * .97) daj(kot(P, "maly", 45, 1.1, "spi", P.t), P.w * .32, P.h * .98)
					end,
					dym = { { "Sleep, big doggy, sleep...", .24, .3, .16, .62, mw = 170 }, { "All three of you.", .36, .6, .31, .8, od = 1.2, r = "cicho", mw = 140 } }, dz = { { "g_dzwon", .4, 1.4 } },
				},
				{ -- dobry pies
					tlo = function(P) promienie(P, P.w * .5, P.h * .6, 20, PAL.krem, PAL.kzrano) blask(P.w * .5, P.h * .6, 30, P.h * .6, PAP, 8) end,
					rys = function(P) daj(pies(P, 0, -28, 3, "siedzi", floor(P.t * 9)), P.w * .66, P.h * .96 - abs(sin(P.t * 6)) * 5) daj(grim(P, 50, 2.7, "stoi", floor(P.t * 2)), P.w * .27, P.h * .97) end,
					pod = { { "And when he woke up, he was PICKLE again. Very small. Very loud.", "gl", mw = 290 } }, dym = { { "Who is a good boy?", .47, .36, .33, .52, od = .3, r = "zly", mw = 150 }, { "ARF!", .87, .54, .74, .72, od = 1, r = "krzyk", mw = 120 } }, dz = { { "g_wilk", .6, 1.9, 1 } },
				},
			},
			{ u = "3b",
				{ -- Kevin
					tlo = function(P) mur(P, P.h * .8, PAL.kskala, PAL.kskalac) O.pkt(0, floor(P.h * .8), P.w, P.h, c(PAL.kpiasekd)) O.pkt(0, floor(P.h * .8), P.w, 3, INK) blask(P.w * .8, P.h * .5, P.h * .2, P.h * .6, c(PAL.pturkusj), 8) end,
					rys = function(P) wir(P, P.w * .82, P.h * .5, P.h * .3, -P.t) local e = min(1, P.t / .6) rybka(P.w * (.82 - .4 * e), P.h * (.5 - sin(e * pi) * .2 + e * .06) - (e >= 1 and abs(sin(P.t * 8)) * 14 or 0), 13 + 6 * e, PAL.niebj) daj(kot(P, "rybak", 45, 2.2, "rece", P.t * 8), P.w * .22, P.h * .98) end,
					pod = { { "On the way home the gate gave something back.", "gl" } }, dym = { { "KEVIN!!", .3, .4, .24, .6, od = .7, r = "krzyk", mw = 140 } }, dz = { { "g_plusk", 1, 1.3, .2 }, { "wiwat", .6, 1.1, .7 } },
				},
				{ -- król dostał zupę
					tlo = function(P) dyw(P, 0, P.h, { PAL.niebj, PAL.krem }) zamek(P.w * .72, P.h * .7, P.h * .36, 0) O.pkt(0, floor(P.h * .7), P.w, P.h, c(PAL.kzlaka)) O.pkt(0, floor(P.h * .7), P.w, 3, INK) end,
					rys = function(P) daj(pudlo(P, 3, 4), P.w * .5, P.h * .96) daj(kot(P, "krol", 20, 1.5, "siedzim", P.t * 3), P.w * .47, P.h * .87) iskry(P, P.w * .5, P.h * .78, P.w * .14, P.h * .3, PAL.papier, 10) end,
					pod = { { "The king got the bathtub.", "gl" } }, dym = { { "Best. Throne. Ever.", .74, .3, .53, .56, od = .6, mw = 150 } }, dz = { { "g_babelki", 1, 1.1 } },
				},
				{ -- światła wracają
					sam = true, tlo = function(P) ulica(P, P.h * .76) H.ksiezyc(P.w * .69, P.h * .26, P.h * .09) chodnik(P, P.h * .76, CIEM, CIEMC) end,
					rys = function(P)
						-- lampy i okna zapalają się od lewej, aż świeci całe miasto
						local xs, n = { .07, .23, .39, .61, .77, .93 }, min(6, floor(max(0, P.t - .2) / .32)) local x0 = n == 6 and P.w or n == 0 and 0 or floor(P.w * (xs[n] + .08))
						if n < 6 then O.platW(raz(`zgasle {P.w} {P.h}`, function() return Kx.obraz(P.w, P.h, function() ulica(P, P.h * .76, true) chodnik(P, P.h * .76, c(PAL.mapac), c(PAL.tusz)) end) end), 0, 0, x0, 0, P.w, P.h) end
						local y, r = P.h * .22, P.h * .24
						luna(P, P.w * .5, P.h * .62, P.h * .5)
						for i, q in xs do if i <= n then luna(P, P.w * q, P.h * .3, P.h * .26) end end
						for i = 1, 5 do if i ~= 3 then smycz(P.w * xs[i], y, P.w * xs[i + 1], y, P.h * .1, P.t, 3) end end for q = 3, 4 do smycz(P.w * xs[q], y, P.w * (.5 + (q - 3.5) * .12), P.h * .5, P.h * .04, q == 3 and P.t or -P.t, 3) end
						for i, q in xs do latarnia(P.w * q, P.h * .86, P.h * .68, i <= n, 1.1 * P.k) end
						for i, q in { { "zaklinacz", .03, 1.5 }, { "hydraulik", .12, 1.6 }, { "sklep", .19, 1.5 }, { "straznik", .81, 1.5 }, { "archeo", .885, 1.6 }, { "brama", .965, 1.5 } } do daj(kot(P, q[1], i < 4 and 50 or 5, q[3], "rece", P.t * 8 + i * 3), P.w * q[2], P.h * .96 - abs(sin(P.t * 6 + i)) * 10) end
						daj(wielka(r), P.w * .5, P.h * .66) iskry(P, P.w * .5, P.h * .9, P.w * .12, P.h * .8, PAL.zloto, 12)
						daj(kot(P, "dziad", 55, 2.1, "stoi", P.t * 2), P.w * .33, P.h * .99) daj(kot(P, "maly", 45, 1.3, "rece", P.t * 8), P.w * .265, P.h * .985) daj(kot(P, "ja", 0, 2.1, "gotowy", P.t * 3), P.w * .68, P.h * .99)
					end,
					pod = { { "The Great Yarn is whole again. So is the city.", "gl", mw = 330 } }, dym = { { "You did it, kitten. All nine lives of it.", .27, .47, .33, .6, od = 1.9, mw = 190 }, { "AND THE TOASTER WORKS!", .8, .48, .81, .66, od = 2.5, r = "krzyk", mw = 190 } }, zz = { { "CLICK!", .31, .27, 4, PAL.papier, od = .5 }, { "CLICK!", .5, .2, 4, PAL.papier, od = 1.1 }, { "CLICK!", .855, .21, 4, PAL.papier, od = 1.8 } }, dz = { { "klik", 1.2, .8, .5 }, { "klik", 1.2, .9, .82 }, { "klik", 1.2, 1, 1.14 }, { "klik", 1.2, 1.1, 1.46 }, { "klik", 1.2, 1.2, 1.78 }, { "wiwat", .8, 1, 2.1 } },
				},
			},
			{ u = "3b",
				{ -- miejsce przy stole
					tlo = function(P) ulica(P, P.h * .7) chodnik(P, P.h * .7, CIEM, CIEMC) blask(P.w * .52, P.h * .6, P.h * .2, P.h * .95, mie(PAL.fiolet, PAL.swiatlo, .6), 8) end,
					rys = function(P)
						local y = P.h * .84
						for i, q in { { "rybak", .08, 60 }, { "hydraulik", .9, 5 }, { "maly", .2, 50 } } do daj(kot(P, q[1], q[3], i == 3 and 1.4 or 1.8, "stoi", P.t * 2 + i * 2), P.w * q[2], y - P.h * .02) end
						daj(grim(P, 2, 2.9, "stoi", floor(P.t * 2)), P.w * .75, y) daj(kot(P, "dziad", 66, 2.5, "daje", P.t * 2), P.w * .38, y - P.h * .03)
						-- stół i miski
						O.pkt(0, floor(y - P.h * .04), P.w, P.h, INK) O.pkt(0, floor(y - P.h * .04) + 4, P.w, floor(P.h * .05), c(PAL.kzslom)) O.pkt(0, floor(y + P.h * .02) + 4, P.w, P.h, c(PAL.kzbel)) for i = 0, 7 do O.pkt(floor(i * P.w / 7), floor(y + P.h * .02) + 4, 3, P.h, INK) end
						local r = P.h * .18 rybka(P.w * .58, y - r * .72, r * .4, PAL.niebj) miska(P.w * .58, y + P.h * .06, r)
						miska(P.w * .16, y + P.h * .01, r * .5) miska(P.w * .88, y + P.h * .01, r * .5)
						for i = 0, 2 do local a = (P.t * .5 + i / 3) % 1 O.pkt(floor(P.w * .58 + (i - 1) * 16 * P.k + sin(a * 7 + i) * 4), floor(y - r * 1.3 - a * P.h * .16), 3, 7, PAP) end
					end,
					dym = { { "Rule one: everybody eats.", .34, .1, .4, .34, od = .2, mw = 190 }, { "...Everybody?", .87, .29, .77, .42, od = 1.2, r = "cicho", mw = 150 } }, dz = { { "g_dzwon", .3, 1.5, .2 }, { "g_miech", .3, .8, 1.2 } },
				},
				{ -- nowa praca
					tlo = function(P) wieczor(P, P.h * .66, 420) chodnik(P, P.h * .66, JASNY, JASNYC) end,
					rys = function(P)
						latarnia(P.w * .56, P.h * .74, P.h * .56, true, 1.1 * P.k)
						for i = 0, 4 do O.pkt(floor(P.w * .02 + i % 2 * 20), floor(P.h * (.5 + i * .08)), floor(P.w * (.1 - i % 3 * .02)), 2, PAP) end
						for i = 0, 3 do local e = (P.t * 1.5 + i / 4) % 1 chmura(P.w * .29 - e * 50 * P.k, P.h * .83 - e * 14, (3 + e * 7) * P.k, c(PAL.krem)) end
						para(P, 2.7, 0, { P.w * .34, P.h * .84, 80, "idzie" }, { P.w * .77, P.h * .83 - abs(sin(P.t * 9)) * 9, 90, "idzie" }, P.t * 9, 2, PAL.czer)
					end,
					pod = { { "He got a job, too. He walks the dog.", "gl", mw = 210 }, { "Mostly the dog walks him.", "dp", od = 1 } }, dym = { { "Heel. Please?", .16, .3, .29, .4, od = 1.6, r = "zly", mw = 130 } }, dz = { { "g_wilk", .5, 1.9, .4 }, { "g_kroki", .6, 1.2, .2 } },
				},
				{ -- jak na początku
					sam = true, tlo = function() end,
					rys = function(P)
						local v = P.t * 260 wieczor(P, P.h * .6, v) chodnik(P, P.h * .6, JASNY, JASNYC)
						-- tym razem świecą wszystkie latarnie
						local d = P.w / 4 for f = 1, 3 do for i = 0, 5 do local x = i * d - v * 1.2 % d if f == 1 then luna(P, x, P.h * .24, P.h * .2) elseif f == 2 then smycz(x, P.h * .18, x + d, P.h * .18, P.h * .08, 0, 3) else latarnia(x, P.h * .68, P.h * .54, true, P.k) end end end
						for i = 0, 11 do O.pkt(floor((i * 211 - v * 3) % (P.w + 200) - 160), floor(P.h * (.06 + i * 23 % 88 / 100)), 60 + i * 17 % 90, 2, PAP) end
						local L = { { "rybak", .49, .84, 1.75, 96 }, { "plotka1", .6, .82, 1.75, 100 }, { "hydraulik", .74, .83, 1.75, 96 }, { "brama", .95, .84, 1.75, 100 }, { "ja", .385, .96, 1.9, 92 }, { "sklep", .49, .99, 1.9, 96 }, { "maly", .575, .98, 1.35, 92 }, { "dziad", .67, .99, 1.95, 92 } }
						for i, q in L do for n = 0, 1 do local e = (P.t * 1.9 + n / 2 + i * .3) % 1 chmura(P.w * q[2] - (16 + e * 34) * P.k, P.h * q[3] - 4 - e * 14, (3 + e * 6) * P.k, c(PAL.krem)) end end
						for i, q in L do daj(kot(P, q[1], q[5], q[4], "panika", P.t * 13 + i * 3), P.w * q[2] + sin(P.t * 2.3 + i * 2) * 6, P.h * q[3] - abs(sin(P.t * 11 + i)) * 11 * P.k) if i == 4 then daj(grim(P, 92, 2, "ciagnie", floor(P.t * 13)), P.w * .84 + sin(P.t * 2) * 6, P.h * .95 - abs(sin(P.t * 11)) * 10) end end
						local x, y = P.w * .17 + sin(P.t * 3) * 12, P.h * .93 H.cien(x, y, 24 * P.k) daj(pies(P, 0, 92, 2.5, "idzie", floor(P.t * 12)), x, y - abs(sin(P.t * 9)) * 16)
					end,
					pod = { { "Six o'clock in the evening.", "gl" } }, dym = { { "IT'S PICKLE! RUN!", .8, .3, .75, .52, od = .7, r = "krzyk", mw = 190 } }, zz = { { "ARF!", .17, .46, 6, PAL.papier, od = .2 }, { "THE END", .47, .27, 7, PAL.zloto, od = 1.8 } }, dz = { { "g_wilk", .8, 1.8, .15 }, { "g_piskK", .8, 1, .6 }, { "g_wilk", .8, 1.9, .9 }, { "poziom", .7, 1, 1.8 } },
				},
			},
		},
	}
end
