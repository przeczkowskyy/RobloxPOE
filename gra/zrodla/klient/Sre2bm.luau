--!native
--!optimize 2
-- DUKE GLASSWHISKER: wygląd. Książę kot z witraża, cały ze szkiełek w ołowianych ramkach, więc może się rozsypać i złożyć; za głową nosi rozetę. Do tego okna, gołębie i pióra ze szkła. Walka jest w Sre2b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = { POC = {}, ILE = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO, ZLC = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc
local CZ, NI, ZL, ZI, FI, WO, PE, RJ, DJ = PAL.s2szcz, PAL.s2szni, PAL.s2szzl, PAL.s2szzi, PAL.s2szfi, PAL.s2wosk, PAL.s2perg, PAL.s2rozj, PAL.s2dachj
local tar = H.tar
local SZ = { CZ, NI, ZL, ZI, FI }
M.SZ = SZ
local function lo(n) return (sin(n * 12.9898) * 43758.5453) % 1 end

-- jedno szkiełko w ołowianej ramce; e = jak bardzo rozsypane, nr = numer (stąd stały rozrzut)
local function szk(b, e, nr, x, y, z, w, g, h, k)
	if e > 0 then
		local u, v, t = lo(nr) - .5, lo(nr + 7.3) - .5, lo(nr + 3.1) - .5
		b = b:at((x + (x * .9 + u * 12) * e) * .1, (y + v * 14 * e) * .1, (z + ((z - 12) * .7 + t * 12) * e) * .1, u * 90 * e, 1, v * 120 * min(1, e), t * 120 * min(1, e)) x, y, z = 0, 0, -h / 2 if e > 1.5 then w, h = w * .75, h * .75 end
	end
	b:m(x, y, z, w, g, h, INK) b:m(x, y, z + .28, w - .56, g + .7, h - .56, k)
end
M.szk = szk
local function reka(b, e, q, r, bo, k1, k2, kula)
	local a = b:at(q * .62, -.05, 1.62, 0, 1, r, -q * bo) local n = q > 0 and 60 or 80 szk(a, e, n, 0, 0, -3.4, 4.2, 3.6, 4.4, k1) szk(a, e, n + 1, 0, 0, -6.8, 5, 4.2, 3.6, k2) szk(a, e, n + 2, 0, 0, -9.6, 2.8, 2.8, 3, WO)
	if kula and e == 0 then local d = a:at(0, 0, -1.5) H.kula(d, 0, 0, -3, 6, kula, PAP) for i = 0, 5 do local u = i * pi / 3 d:m(cos(u) * 5, 0, sin(u) * 5 - .5, 1.1, 1, 1.1, PAP) end end
end
-- rozeta za głową: koło szkiełek w złotej obręczy
local function rozeta(a, e, k) for i = 0, 15 do local u = i / 16 * 2 * pi local r = 9.4 * (1 + e) a:m(cos(u) * r, 0, sin(u) * r - 1, 3.2, 1.3, 3.2, i % 4 == 0 and ZLC or ZLO) end for i = 0, 7 do local u = i / 8 * 2 * pi + (k or 0) local r = 6.6 * (1 + e) a:m(cos(u) * r, .2, sin(u) * r - 1.4, 4, 1, 4, INK) a:m(cos(u) * r, .2, sin(u) * r - 1.1, 3.4, 1.3, 3.4, SZ[i % 5 + 1]) end end
M.rozeta = rozeta
local POZ = {
	stoi = function(f) local b = ({ 0, .6, 1.1, .6 })[f + 1] return { bob = b, l = -58, lb = -34, p = -18, pb = 26 + b * 3, zam = f == 3 } end,
	idzie = function(f) local s = sin(f / 8 * 2 * pi) return { bob = 1 + s * .8, prze = 14, l = -40 + s * 6, lb = 40, p = -40 - s * 6, pb = 40, bok = s * 4 } end,
	-- 0 zbiera skrzydła, 1 zamach w lewo, 2 zamach w prawo, 3 puste skrzydła
	skrz = function(f) return ({ { l = -30, lb = 76, p = -30, pb = 76, sk = 0, skr = 7, bob = 2 }, { l = -80, lb = 30, p = -40, pb = 80, sk = 34, skr = 5, prze = 8, usm = true }, { l = -40, lb = 80, p = -80, pb = 30, sk = -34, skr = 3, prze = 8, usm = true }, { l = -50, lb = 30, p = -50, pb = 30, skr = 0, prze = 12 } })[f + 1] end,
	-- f = barwa kuli w łapie: 0 czerwona, 1 niebieska, 2 żółta; 3 = opuszcza rękę, błysk
	kolor = function(f) if f == 3 then return { l = -90, lb = 60, p = -90, pb = 60, prze = 10, usm = true, bly = true, bob = 1 } end return { l = -58, lb = -34, p = -168, pb = 16, kula = ({ CZ, NI, ZL })[f + 1], bob = 1, usm = true } end,
	-- 0 pęka, 1 rozsuwa się, 2 rozsypany, 3 pył
	rozpad = function(f) return { e = ({ .06, .4, 1.1, 2 })[f + 1], l = -60, lb = 40, p = -60, pb = 40, bez = f > 1 } end,
	-- 0 zdejmuje rozetę, 1 rzuca, 2 czeka bez niej
	rozeta = function(f) return ({ { l = -58, lb = -34, p = -186, pb = -6, bob = 1, auR = true }, { l = -60, lb = 40, p = -90, pb = 10, prze = 20, sk = 20, bez = true, usm = true }, { l = -60, lb = 50, p = -60, pb = 50, bez = true, bob = .6 } })[f + 1] end,
	promien = function(f) return { l = -80, lb = 80, p = -80, pb = 80, prze = -10, ser = f + 1, usm = true, bob = 2 + f * .5, skr = 7 } end,
	golab = function(f) return { l = -20, lb = 100 + f * 16, p = -20, pb = 100 + f * 16, prze = -6, usm = true, bob = 1 + f } end,
	ryczy = function(f) local b = f % 2 return { l = -130, lb = 50 + b * 10, p = -130, pb = 50 + b * 10, usm = true, zly = true, skr = 7, bob = 1.4 + b } end,
	oglusz = function(f) local s = sin(f / 4 * 2 * pi) return { siad = true, bok = s * 9, l = 6, lb = 30 + s * 10, p = 6, pb = 30 - s * 10, iks = true, krzy = true, pek = true } end,
}
-- barwy płaszcza: kolumna od środka, wiersz
local function szata(c, i) if c == 0 then return i % 2 == 0 and ZL or WO elseif c == 1 then return i % 3 == 0 and RJ or CZ end return (i + c) % 2 == 0 and NI or i % 4 == 1 and FI or DJ end
-- an: stoi 4, idzie 8, skrz 4, kolor 4, rozpad 4, rozeta 3, promien 2, golab 2, ryczy 4, oglusz 4
function M.ksiaze(rot, an, f)
	local o = R.model(rot, 2.5) local p = POZ[an](f) local e = p.e or 0
	local b = o:at(0, 0, (p.siad and 0 or 3 + (p.bob or 0)) * .1, p.sk or 0, 1, p.prze or 0, p.bok or 0)
	-- skrzydła: pióra ze szkła wachlarzem
	if p.skr and p.skr > 0 then for q = -1, 1, 2 do for i = 0, p.skr - 1 do local w = b:at(q * .34, .3, 1.5, 0, 1, 0, q * (28 + i * 17)) local d = 14 - abs(i - 2) * .9 for j = 0, 3 do w:m(0, 0, 4 + j * d / 4, 2.8 - j * .3, 1.1, d / 4 + .05, INK) w:m(0, 0, 4.2 + j * d / 4, 2.2 - j * .3, 1.7, d / 4 - .35, SZ[(i + j) % 5 + 1]) end end end end
	-- płaszcz, rząd po rzędzie
	for i = 0, 7 do local w = 13.4 - i * .62 - (i == 7 and 2 or 0) local n = i < 2 and 7 or 5 local s = w / n for c = 0, n - 1 do local m = abs(c - (n - 1) / 2) szk(b, e, i * 9 + c, -w / 2 + (c + .5) * s, 0, i * 2.15, s + .05, 5.4 - (m > 1 and .8 or 0), 2.2, szata(floor(m + .5), i)) end end
	if p.pek or an == "rozpad" and f == 0 then for i, q in { { -3, 4 }, { -2, 6 }, { -2.6, 8 }, { -1, 10 }, { 2, 3 }, { 3, 5 }, { 2.4, 7 }, { 4, 12 }, { 3, 13.6 } } do b:m(q[1], -3.3, q[2], .7, .5, 2.4, PAP) end end
	if p.ser then for i = 0, 7 do local a = i * pi / 4 + p.ser * .4 b:m(cos(a) * 3.6, -3.6, 11 + sin(a) * 3.6, 1.2, .8, 1.2, PAP) end tar(b, 0, -3.4, 11, 4.6, .8, PAP) end
	-- głowa
	local h = b:at(0, 0, 1.72, 0, 1, -(p.prze or 0) * .5 + (p.siad and 14 or 0), 0)
	szk(h, e, 101, 0, 0, 0, 5, 4.6, 3, WO) for q = -1, 1, 2 do szk(h, e, 102 + q, q * 3.6, 0, .4, 2.8, 5, 3, PE) szk(h, e, 106 + q, q * 2.4, 0, 3.2, 4.8, 5.6, 3.6, q > 0 and WO or PE) szk(h, e, 110 + q, q * 2.6, 0, 6.6, 4.4, 5, 2, q > 0 and CZ or NI) szk(h, e, 114 + q, q * 3.7, .2, 8.4, 2.8, 3.2, 2.6, q > 0 and NI or CZ) szk(h, e, 118 + q, q * 4, .2, 10.8, 1.5, 2.2, 1.8, ZL) end szk(h, e, 121, 0, 0, 6.6, 1.6, 5.4, 3.4, ZL)
	if e < .3 then
		h:m(0, -3, .8, 3.8, 1, 2.2, PAP) h:m(0, -3.6, 2.3, 1.4, .5, .9, RJ) h:m(0, -3.7, p.usm and .2 or .9, p.usm and 2 or 1.8, .4, p.usm and 1.4 or .4, INK)
		for q = -1, 1, 2 do for i = 0, 2 do h:at(q * .26, -.34, .14 + i * .05, 0, 1, 0, q * (12 - i * 12)):m(q * 2.8, 0, 0, 5.4, .35, .4, INK) end
			if p.iks then H.iks(h, q * 2.3, -3.1, 4.8, 2.6) elseif p.zam then h:m(q * 2.3, -3.1, 4.2, 2.6, .5, .6, INK) else h:m(q * 2.3, -3, 3.7, 2.5, .6, 2, p.zly and ZL or PAP) h:m(q * 2.1, -3.4, 3.8, 1.1, .4, 1.6, INK) end
			h:at(q * .24, -.31, .62, 0, 1, 0, q * (p.zly and -22 or 12)):m(0, 0, 0, 2.8, .5, .6, INK) end
		-- monokl
		if not p.iks then for i = 0, 7 do local u = i * pi / 4 h:m(2.3 + cos(u) * 2, -3.6, 4.4 + sin(u) * 2, .8, .4, .8, ZLO) end h:m(4.2, -3.5, .8, .5, .4, 3, ZLO) end
	end
	if not p.bez then rozeta(p.auR and h:at(.2, -.1, 1.7, 0, 1, 40) or h:at(p.krzy and .3 or 0, .36, p.krzy and .5 or .46, 0, 1, 0, p.krzy and 24 or 0), e) end
	reka(b, e, -1, p.l, p.lb, FI, ZI) reka(b, e, 1, p.p, p.pb, FI, ZI, p.kula)
	if p.bly then for i = 0, 9 do local a = i * .628 b:m(cos(a) * 12, -2, 10 + sin(a) * 12, 1.6, 1, 1.6, i % 2 == 0 and PAP or ZL) end end
	return H.d(o, { prog = .55, cien = e < 1 })
end

-- ---------- pociski i rzeczy na arenie ----------
local POC, ILE = M.POC, M.ILE
-- pióro ze szkła w locie, r = 0..15
for r = 0, 15 do POC["s2pi" .. r] = function(f) local o = R.model(r * 22.5, 1.9) for i = 0, 3 do o:m(0, 5 - i * 3, 0, 3.4 - abs(i - 1) * .7, 3.05, 1.2, INK) o:m(0, 5 - i * 3, .3, 2.6 - abs(i - 1) * .7, 2.5, 1.3, SZ[(r + i) % 5 + 1]) end o:m(0, -5.8, .2, 1.2, 1.8, 1, PAP) return R.duszek(o, { prog = .5 }) end ILE["s2pi" .. r] = 1 end
-- odłamek
function POC.s2odl(f) local o = R.model(f * 45, 1.7) local b = o:at(0, 0, .2, 0, 1, f * 40, f * 25) b:m(0, 0, 0, 3.4, 4.6, 1, INK) b:m(0, 0, .3, 2.6, 3.8, 1.1, SZ[f % 5 + 1]) return R.duszek(o, { prog = .5 }) end
-- okna, w których się składa: s2okn ciemne, s2oknj świeci
local function okno(f) local o = R.model(45, 2.6) o:m(0, 0, 0, 13, 4, 1.6, PAL.s2murc) for q = -1, 1, 2 do o:m(q * 6, 0, 1, 2, 3, 15, PAL.s2mur) o:m(q * 6, 0, 16, 2.6, 3.4, 1.2, PAL.s2murj) o:m(q * 4, 0, 17, 3, 3, 2.4, PAL.s2mur) end o:m(0, 0, 18.6, 6.4, 3, 2.2, PAL.s2mur) o:m(0, 0, 20.6, 2, 2, 2, ZLO) for i = 0, 6 do local w = i < 5 and 10 or i == 5 and 8 or 5 local n = i < 6 and 4 or 2 o:m(0, .2, 1.6 + i * 2.4, w, 1.4, 2.45, INK) for c = 0, n - 1 do o:m(-w / 2 + (c + .5) * w / n, -.2, 1.9 + i * 2.4, w / n - .5, 1.6, 1.9, f == 1 and ((i + c) % 3 == 0 and PAP or SZ[(i * 2 + c) % 5 + 1]) or (i + c) % 2 == 0 and PAL.s2atrj or PAL.s2atr) end end if f == 1 then for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 9.5, -2, 10 + sin(a) * 12, 1.5, 1, 1.5, i % 2 == 0 and PAP or ZL) end end return H.d(o, { prog = .55 }) end
function POC.s2okn() return okno(0) end function POC.s2oknj() return okno(1) end ILE.s2okn, ILE.s2oknj = 1, 1
-- kula wołanego koloru nad głową: 1 czerwona, 2 niebieska, 3 żółta; s2nk = przekreślona ("nie ten")
local function kula(k, nie) local o = R.model(45, 2.3) H.kula(o, 0, 0, 0, 9, SZ[k], PAP) o:m(-2, -4.2, 5, 1.8, .6, 2, PAP) if nie then for q = -1, 1, 2 do o:at(0, -.55, .45, 0, 1, 0, q * 45):m(0, 0, -7, 2, .8, 14, INK) o:at(0, -.6, .45, 0, 1, 0, q * 45):m(0, 0, -6.4, 1, .8, 12.8, CZ) end end return R.duszek(o, { prog = .5, cien = false }) end
for k = 1, 3 do POC["s2wk" .. k] = function() return kula(k) end POC["s2nk" .. k] = function() return kula(k, true) end ILE["s2wk" .. k], ILE["s2nk" .. k] = 1, 1 end
-- znacznik plamy światła (sama plama rysuje się na ziemi)
for k = 1, 3 do POC["s2pw" .. k] = function(f) local o = R.model(45, 1.3) for i = 0, 3 do local a = i * pi / 2 + f * .4 o:m(cos(a) * 4, sin(a) * 4, 1 + (f + i) % 3, 1.2, 1.2, 1.2, i % 2 == 0 and SZ[k] or PAP) end return R.duszek(o, { prog = .5, cien = false }) end ILE["s2pw" .. k] = 4 end
-- szklany gołąb: siedzi (s2gos) i leci, r = 0..7
local function golab(rot, f, siedzi) local o = R.model(rot, 1.8) local m = siedzi and -70 or ({ 40, 10, -30, 10 })[f % 4 + 1] o:m(0, 0, 0, 3.6, 6, 3.4, INK) o:m(0, 0, .3, 4, 5.4, 2.8, WO) o:m(0, -3, 2, 3, 3, 3, INK) o:m(0, -3, 2.3, 3.4, 2.6, 2.4, NI) o:m(0, -4.8, 3, 1, 1.4, .8, ZLO) for q = -1, 1, 2 do o:m(q * 1.5, -3.8, 3.6, .7, .7, .8, INK) local w = o:at(q * .18, 0, .26, 0, 1, 0, -q * m) for i = 0, 2 do w:m(q * (1.4 + i * 2), .2 + i * .3, 0, 2.1, 4 - i * .7, .9, INK) w:m(q * (1.4 + i * 2), .2 + i * .3, .2, 1.6, 3.4 - i * .7, .9, SZ[(i + (q > 0 and 1 or 3)) % 5 + 1]) end end o:m(0, 3.8, .6, 2.6, 2.6, .8, FI) return R.duszek(o, { prog = .5 }) end
function POC.s2gos(f) return golab(45 + (f % 2) * 20 - 10, 0, true) end ILE.s2gos = 2
for r = 0, 7 do POC["s2go" .. r] = function(f) return golab(r * 45, f % 4) end ILE["s2go" .. r] = 4 end
-- rozeta toczy się i kładzie (po walce); f 0..3 toczy się, 4..7 kręci się jak moneta, 8 leży
function M.kolo(f) local o = R.model(45, 2.5) local t = f < 4 and 0 or f < 8 and ({ 40, 58, 72, 82 })[f - 3] or 90 rozeta(o:at(0, 0, f < 4 and 1.12 or .12 + cos(math.rad(t)) * .95, f < 4 and 60 or f * 50, 1, t), 0, f * .4) return H.d(o, { prog = .55 }) end

M.WYG = { s2wit = { f = M.ksiaze, n = { stoi = 4, idzie = 8, skrz = 4, kolor = 4, rozpad = 4, rozeta = 3, promien = 2, golab = 2, ryczy = 4, oglusz = 4 }, osiem = { skrz = true, kolor = true, rozpad = true, rozeta = true, promien = true, golab = true, ryczy = true, oglusz = true } } }
return M
