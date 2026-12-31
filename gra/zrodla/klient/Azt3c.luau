--!native
--!optimize 2
-- Miasto z boiskiem, rzeczy krainy: skrzynie, krata, rupiecie, schowki i teren za ścianami (dzielnice ze schodkowych platform). Resztę daje strefa (Azt.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local kr = require(script.Parent.Azt1n).kr
local C = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZC, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.krem
local KM, KMC, KMJ, TY, TC, TU, TUJ, ZO, RO, PA = PAL.a3kam, PAL.a3kamc, PAL.a3kamj, PAL.a3tyk, PAL.a3tykc, PAL.a3tur, PAL.a3turj, PAL.a3zol, PAL.a3roz, PAL.a3pap
-- skrzynia: kamienny sześcian z malowanym pasem i pokrywą jak szczyt świątyni; uk = szara i popękana, zl = po bossie (złota, z pióropuszem)
function C.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.75 or 1.3)
	local a, b, c = uk and KMC or zl and ZL or PAL.a3kre, uk and KM or zl and TY or TY, uk and PAL.a3kamm or zl and ZC or TU
	o:m(0, 0, 0, 17, 11.6, 1.6, KM) o:m(0, 0, 1.4, 15.4, 10, 6.6, a) o:m(0, 0, 2.6, 16, 10.6, 2, b) for i = -2, 2 do o:m(i * 3, -5.4, 3, 1.5, .5, 1.2, i % 2 == 0 and ZO or KRE) end for q = -1, 1, 2 do o:m(q * 7.6, 0, 1.4, 1.6, 11, 7, c) end
	if e > 0 then o:m(0, 0, 7.6, 13, 8, .5, INK) o:m(0, 0, 8, 12, 7, .8, ZL) for i = 0, 3 do o:m(-3.8 + i * 2.6, i % 2 * 3 - 1.5, 8.6, 2, 2, 1.1, i % 2 == 0 and PAL.blyskj or ZC) end end
	local w = o:at(0, .52, .82, 0, 1, e * -24)
	w:m(0, -5.2, 0, 17, 11.6, 1.6, KMJ) w:m(0, -5.2, 1.5, 13.4, 8.8, 1.8, b) w:m(0, -5.2, 3.2, 9.6, 6, 1.5, a) w:m(0, -5.2, 4.6, 6, 3.6, 1, c) w:m(0, -11.2, -1.6, 4, .9, 3.6, uk and KMC or ZL) kr(w, 0, -11.6, -1, 2.2, 2.2, zl and RO or uk and INK or PA)
	if zl then for i = -3, 3 do w:at(i * .12, -.4, .5, 0, 1, -10, i * 14):m(0, 0, 0, 1.7, 1, 5 - abs(i) * .5, ({ TU, RO, ZO })[abs(i) % 3 + 1]) end elseif uk then w:m(-3, -4, 4, 4, 3, .8, PAL.a3lis) w:m(4, -8, 1.6, 3, 2, .7, PAL.a3lisj) end
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę: z podłogi wysuwają się trzy malowane słupy z pióropuszami; e = wysokość 0..6
function C.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.8, 10.4, .8, KMC) for i = -1, 1 do o:m(0, i * 3.2, .8, 3, 2.4, .4, TC) end
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	for i = -1, 1 do local h = e * 3.4 + (i == 0 and 2 or 0) o:m(0, i * 3.2, 1, 2.8, 2.6, h, KM) for z = 0, floor(h / 4) do o:m(0, i * 3.2, 1.6 + z * 4, 3.1, 2.9, 1.5, ({ TY, TU, TY })[i + 2]) o:m(1.5, i * 3.2, 1.9 + z * 4, .4, 1.4, .8, ZO) end o:m(0, i * 3.2, h + .8, 3.6, 3, .9, ZO) for q = -1, 1 do o:m(0, i * 3.2 + q * .9, h + 1.6, 1.2, .9, 3 - abs(q), ({ RO, TUJ, RO })[q + 2]) end end
	return R.duszek(o, { prog = .5 })
end
-- co pęka pod kotkiem: 1 = garnek kakao, 2 = kosz papryki, 3 = stos placków kukurydzianych
C.RUP = { 1, 2, 3, 1, 2 }
C.RUPKOL = { { TY, PAL.a3kak, ZO }, { PA, PAL.a3drej, PAL.a3lisj }, { PAL.a3kuk, KRE, PAL.a3kukj } }
function C.rupiec(typ, f)
	local o = R.model(f * 37, 1.1)
	if typ == 1 then local c = ({ TY, TU, PAL.a3nie })[f] or TY kr(o, 0, 0, 0, 6, 1.2, TC) kr(o, 0, 0, 1, 10, 6, c) kr(o, 0, 0, 2.8, 10.4, 1.4, ZO) for i = 0, 5 do local a = i * pi / 3 o:m(cos(a) * 5, sin(a) * 5, 4.8, 1.2, 1.2, 1.2, KRE) end kr(o, 0, 0, 6.8, 8.6, 1.4, KRE) kr(o, 0, 0, 8.1, 6.4, .4, PAL.a3kak) o:m(-1, -.6, 8.4, 1.8, 1.8, 1, PAP) o:m(1.4, .8, 8.4, 1.5, 1.5, .9, PAP)
	elseif typ == 2 then kr(o, 0, 0, 0, 9, 4.6, PAL.a3drej) for z = 0, 1 do kr(o, 0, 0, .8 + z * 2.2, 9.5, .7, PAL.a3dre) end for i = 0, 5 do local a = o:at(cos(i * 1.05) * .22, sin(i * 1.05) * .22, .42, i * 60, 1, 60) a:m(0, 0, 0, 1.6, 1.5, 3.8, (i + f) % 3 == 0 and ZO or PA) a:m(0, 0, 3.6, 1.1, 1.1, .8, PAL.a3lisj) end o:m(0, 0, 4.4, 3, 3, 1.6, PA)
	else o:m(0, 0, 0, 10, 8, 1.2, PAL.a3dre) for i = 0, 4 + f do kr(o, (i % 3 - 1) * .5, (i % 2) * .5, 1.2 + i * 1, 8.4, 1, i % 2 == 0 and PAL.a3kuk or PAL.a3kukj) end o:m(0, 0, 6.2 + f, 2, 2, .8, PAL.a3mas or PAL.a3kukj) end
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: rys(e), e = 0 zamknięty, 1 otwarty
local function pilka(o, x, y, z, r) kr(o, x, y, z, r * .66, r * .2, PAL.a3gum) kr(o, x, y, z + r * .16, r * .92, r * .22, PAL.a3gum) kr(o, x, y, z + r * .34, r, r * .34, PAL.a3gum) kr(o, x, y, z + r * .64, r * .9, r * .2, PAL.a3gum) kr(o, x, y, z + r * .8, r * .6, r * .16, PAL.a3gumj) end
C.SCHOWKI = {
	{ n = "LOST BALL", dz = "g_p1balon", rys = function(e)
		local o = R.model(24, 1.35) for i = 0, 4 do local a = i * 1.26 o:at(cos(a) * .6, sin(a) * .6, 0, math.deg(a), 1, 0, 24):m(0, 0, 0, 1.4, 3, 2.6, i % 2 == 0 and PAL.a3lis or PAL.a3lisj) end
		if e == 0 then pilka(o, 0, 0, 0, 11) for q = -1, 1, 2 do o:at(q * .14, -.54, .46, 0, 1, 0, q * 40):m(0, 0, 0, 1, .6, 3, PAP) end else kr(o, 0, 0, 0, 8, 2, PAL.a3gum) kr(o, 0, 0, 1.8, 10, 2.4, PAL.a3gum) kr(o, 0, 0, 4, 8, .4, INK) kr(o, 0, 0, 4.2, 6, 1, ZL) o:m(1, -1, 5, 2, 2, 1.4, PAL.blyskj) o:at(-.7, .2, 0, 0, 1, 0, -50):m(0, 0, 0, 2, 7, 5, PAL.a3gumj) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "COACH'S PLAYBOOK", dz = "szmata", rys = function(e)
		local o = R.model(-20, 1.35) o:m(0, 1, 0, 12, 7, 1.4, KM) local t = o:at(0, .2, .14, 0, 1, e == 1 and -70 or -14) t:m(0, 0, 0, 11, 1.6, 9.6, KMJ) t:m(0, -.9, .8, 9.4, .4, 7.8, TC) for i, p in { { -3, 6 }, { 2.6, 6.4 }, { 0, 2 } } do t:at(p[1] * .1, -.12, p[2] * .1, 0, 1, 0, 45):m(0, 0, -1, .6, .4, 2.2, i == 3 and ZO or PAP) t:at(p[1] * .1, -.12, p[2] * .1, 0, 1, 0, -45):m(0, 0, -1, .6, .4, 2.2, i == 3 and ZO or PAP) end t:m(-1.4, -1.2, 4, 2.4, .4, .6, PAP) t:m(1.4, -1.2, 4.4, .6, .4, 2, PAP)
		if e == 1 then o:m(-2, -4, .2, 2, 2, 1, ZL) o:m(1, -5, .2, 2, 2, 1, ZL) o:m(3, -3.6, .2, 1.8, 1.8, 1.4, PAL.blyskj) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "HALFTIME SNACKS", dz = "g_p3mlask", rys = function(e)
		local o = R.model(14, 1.3) o:m(0, 0, 0, 13, 9, 5, PAL.a3drej) for i = -1, 1 do o:m(i * 4, -4.7, .4, .9, .5, 4.4, PAL.a3dre) end if e == 1 then o:m(0, 0, 4.8, 11, 7, .3, INK) for i = 0, 2 do o:at(-.36 + i * .36, 0, .5, i * 30, 1, 14):m(0, 0, 0, 2, 2, 5, PAL.a3kuk) o:m(-3.6 + i * 3.6, 1.6, 4.8, 2.8, .8, 3.4, PAL.a3lisj) end o:m(2, -2.4, 5, 2, 2, 1.2, ZL) else o:m(0, 0, 5, 14, 10, 1, KRE) for i = -1, 1 do o:m(i * 4, 0, 5.3, 2, 10.2, .8, PA) end o:m(0, 0, 6, 3, 1.4, 1.4, PAL.a3dre) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "COCOA. DO NOT TOUCH", dz = "g_p1chlup", rys = function(e)
		local o = R.model(30, 1.3) kr(o, 0, 0, 0, 10, 1.4, KMC) local b = e == 1 and o:at(.1, 0, .5, 0, 1, 0, 78) or o:at(0, 0, .12) kr(b, 0, 0, 0, 6, 1, TC) kr(b, 0, 0, .9, 9.4, 5.6, TY) kr(b, 0, 0, 2.6, 9.8, 1.2, ZO) kr(b, 0, 0, 6.4, 8, 1.2, TC) kr(b, 0, 0, 7.4, 6.4, .3, PAL.a3kak)
		if e == 1 then kr(o, 7, 0, 0, 7, .5, PAL.a3kak) o:m(7, -2, .5, 2, 2, 1, ZL) o:m(9, 1, .5, 1.8, 1.8, 1, ZL) else o:m(5.4, -4, 0, 5, 1, 4, PAP) o:m(5.4, -4.6, 1.6, 3.2, .3, .8, PA) for i = 0, 1 do o:m(i * 2 - 1, 0, 10 + i * 1.6, 1.2, 1, 1.6, PAP) end end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "LOOSE TILE", dz = "g_p5stuk", rys = function(e)
		local o = R.model(0, 1.3) o:m(0, 0, 0, 13, 13, .6, KMC) o:m(0, 0, .5, 9.6, 9.6, .2, INK) if e == 1 then for i = 0, 3 do o:m(-2 + i * 1.4, i % 2 * 2.4 - 1.2, .6, 2, 2, 1.1, i % 2 == 0 and ZL or PAL.blyskj) end end
		local t = e == 1 and o:at(.2, .56, .1, 0, 1, -64) or o:at(0, .02, .06, 8, 1, 4) t:m(0, 0, 0, 9.4, 9.4, 1.4, KMJ) kr(t, 0, 0, 1.3, 7, .3, TY) kr(t, 0, 0, 1.5, 3, .3, ZO) for q = -1, 1, 2 do t:m(q * 1.6, 1, 1.5, 1, 1, .4, INK) end
		return R.duszek(o, { prog = .5 })
	end },
}
-- ---------- teren: dzielnice ze schodkowych platform, między nimi place i ogrody ----------
local Kr = require(script.Parent.Krance)
local szum, los, glad = Kr.szum, Kr.los, Kr.gl
local function szach(fx, fy) return (floor(fx) + floor(fy)) % 2 end
C.TEREN = {
	mrok = TC, zasieg = 34, lip = 5, drzewa = { "azt3" },
	grunt = {
		{ b = { KM, KMC, KMJ }, g = function(fx, fy, w, px, py) if fx < .07 or fy < .07 then return 2 end return szach(fx, fy) == 0 and w % 3 == 0 and 3 or 1 end },
		{ b = { PAL.a3kre, PAL.a3krec, TY }, g = function(fx, fy, w, px, py) if fx < .07 or fy < .07 then return 2 end return w == 5 and 3 or 1 end },
		{ b = { PAL.a3lis, PAL.a3lisc, PAL.a3lisj }, g = function(fx, fy, w, px, py) return (px * 7 + py * 13) % 41 == 0 and 3 or szach(fx, fy) == 0 and 1 or 2 end },
		{ b = { PAL.a3ziej, PAL.a3zie, RO }, g = function(fx, fy, w, px, py) return (px * 5 + py * 11) % 53 == 0 and 3 or szach(fx, fy) == 0 and 1 or 2 end },
	},
	s = { { TY, 8 }, { PAL.a3kre, 7 }, { KM, 6 } },
	h = function(a, b, d)
		-- co drugie oczko siatki 15 × 15 to platforma: im bliżej środka, tym wyżej, a na szczycie jasny tynk
		local ka, kb = floor(a / 15), floor(b / 15) if los(ka, kb, 3) < .62 and d > 2 then
			local x, y = abs(a - ka * 15 - 7), abs(b - kb * 15 - 7) local p = floor(max(x, y)) local w = 3 + floor(los(ka, kb, 4) * 3.9)
			if p <= w then local s = floor((w - p) / 1.6) + 1 return s * 2, s % 2 == 0 and 1 or 2 end
		end
		local n = szum(a / 8, b / 8, 3) return n > .62 and .5 or 0, n > .62 and 3 or szum(a / 5, b / 5, 9) > .5 and 4 or 1
	end,
	r = function(a, b, d, z, g, cap, ile) if g < 3 or cap < 8 or los(a, b, 21) > (g == 3 and .3 or .07) then return nil end return floor(los(a, b, 22) * ile) + 1, floor((los(a, b, 23) - .5) * 26), floor((los(a, b, 24) - .5) * 14) end,
}
return C
