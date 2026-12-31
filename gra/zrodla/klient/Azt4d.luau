--!native
--!optimize 2
-- Wygląd głównego bossa SMOKING MOUNTAIN (POPOCATEPURR) i rzeczy z jego walki. Ruch i ataki są w Azt4b.luau.
-- Wulkan, który okazał się kotem: leży jak bochenek, krater ma na grzbiecie, wąsy z liści agawy, na obroży manometr, a na bokach kaktusy, schodki i maleńką świątynię, bo ludzie od tysiąca lat myślą, że to góra.
local PAL = require(script.Parent.Paleta)
local R, A = require(script.Parent.Rysik), require(script.Parent.Azt4m)
local M = { SK = 2.55, POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local LA, LJ, LB, LC, LR = PAL.a4law, PAL.a4lawj, PAL.a4lawb, PAL.a4lawc, PAL.a4lawr
local BA, BC, BJ, PO, PC, PJ = PAL.a4baz, PAL.a4bazc, PAL.a4bazj, PAL.a4pop, PAL.a4popc, PAL.a4popj
local KA, KC, KJ, AG, AGJ, AGC, SC, SCC, PA = PAL.a4kak, PAL.a4kakc, PAL.a4kakj, PAL.a4aga, PAL.a4agaj, PAL.a4agac, PAL.a4sc, PAL.a4scc, PAL.a4par
local CY, KU, RO = PAL.aztcyn, PAL.aztkuk, PAL.aztroz
local kr, kula = A.kr, A.kula

-- ---------- pozy: L, P = łapy { uniesienie, w bok }; gl, gb, tw = głowa; ust, oko ----------
local POZ = {
	stoi = function(f) return { z = ({ 0, .5, .9, .5 })[f + 1], og = f, gl = -2 + f % 2 * 2, dym = f } end,
	spi = function(f) return { z = ({ 0, .6, 1.2, .6 })[f + 1], gd = -4.6, gl = 3, oko = "spi", og = f, dym = f, ziel = true } end,
	-- zamach łapą: 0 unosi i odwodzi, 1 tnie, 2 po drugiej stronie
	lapaL = function(f) return ({ { L = { 74, -52 }, gb = 8, gl = -4, oko = "zlosc", ust = "zeby" }, { L = { 40, 8 }, gb = -4, oko = "zlosc", ust = "ryk" }, { L = { 14, 54 }, gb = -10, gl = 4, oko = "zlosc", ust = "zeby" } })[f + 1] end,
	lapaP = function(f) return ({ { P = { 74, 52 }, gb = -8, gl = -4, oko = "zlosc", ust = "zeby" }, { P = { 40, -8 }, gb = 4, oko = "zlosc", ust = "ryk" }, { P = { 14, -54 }, gb = 10, gl = 4, oko = "zlosc", ust = "zeby" } })[f + 1] end,
	obie = function(f) return ({ { L = { 96, -10 }, P = { 96, 10 }, gl = -18, z = 1.6, oko = "zlosc", ust = "ryk" }, { L = { 4, 0 }, P = { 4, 0 }, gl = 8, z = -.6, oko = "zlosc", ust = "ryk" }, { L = { 0, 0 }, P = { 0, 0 }, gl = 2, ust = "zeby" } })[f + 1] end,
	-- ugniata ciasto
	ugniata = function(f) return { L = { f == 0 and 60 or 6, 0 }, P = { f == 0 and 6 or 60, 0 }, gb = f == 0 and -8 or 8, gl = 6, oko = "blogo", ust = "smiech", og = f * 2 } end,
	mruczy = function(f) return { z = f % 2 * .7, gl = -10, oko = "blogo", ust = "smiech", og = f, drzy = f % 2 * 2 - 1, dym = f } end,
	-- pręży się, w kraterze bulgocze
	prezy = function(f) return { z = 1 + f % 2 * .5, gl = -14, oko = "zlosc", ust = "zeby", og = f * 2, drzy = f % 2 * 2 - 1, dym = f } end,
	ryk = function(f) return { z = 1, gl = -20 - f * 4, oko = "zlosc", ust = "ryk", og = f * 3, dym = f } end,
	erup = function(f) return { z = f % 2, gl = -24, oko = "wielkie", ust = "ryk", fon = f, og = f * 2 } end,
	-- 0 zbiera mu się na kichnięcie, 1 kicha, 2 pociąga nosem
	kicha = function(f) return ({ { gl = -26, oko = "spi", ust = "o", z = 1.4, dym = 0 }, { gl = 9, oko = "spi", ust = "ryk", z = -.6, psik = true }, { gl = 4, oko = "wielkie", ust = "o" } })[f + 1] end,
	-- 0 krztusi się, 1 garbi, 2 wypluwa kłaczek
	klak = function(f) return ({ { z = 1.6, gl = 12, oko = "wielkie", ust = "o", og = 1 }, { z = -.4, gl = 22, oko = "spi", ust = "jezyk", og = 2 }, { gl = -6, oko = "wielkie", ust = "ryk", og = 3 } })[f + 1] end,
	okno = function(f) return { gl = 12 + f % 2 * 2, gb = ({ -10, 0, 10, 0 })[f + 1], oko = "wir", ust = "jezyk", og = f, dym = f, gw = f, zgasl = true } end,
	-- koniec: 0-1 ziewa, 2-4 śpi i zarasta
	pada = function(f) return f < 2 and { gl = -16 - f * 8, oko = "spi", ust = "ziew", z = 1, zgasl = true } or { gd = -4.6, gl = 3, oko = "spi", ziel = true, kwi = f - 1, zgasl = true, og = 0 } end,
}
local function kaktus(o, x, y, z, k) o:m(x, y, z, 1.3 * k, 1.3 * k, 4 * k, KA) o:m(x - 1.4 * k, y, z + 1.4 * k, 1.6 * k, .9 * k, .9 * k, KA) o:m(x - 1.9 * k, y, z + 1.6 * k, .9 * k, .9 * k, 1.8 * k, KJ) o:m(x, y, z + 4 * k, .8 * k, .8 * k, .7 * k, RO) end
local function agawa(o, x, y, z, k) for i = 0, 5 do local a = i * 1.05 o:at((x + cos(a) * .7 * k) * .1, (y + sin(a) * .7 * k) * .1, z * .1, math.deg(a) - 90, 1, 38):m(0, 0, 0, .9 * k, .7 * k, 2.8 * k, i % 2 == 0 and AG or AGJ) end end
local function glowa(h, p, cis)
	local K = BJ
	h:m(0, 0, 0, 14, 8.4, 10, BA) h:m(0, -.6, 1, 13, 8.4, 8, K) h:m(0, .4, 9.4, 11, 7, 1.6, BA)
	for q = -1, 1, 2 do h:m(q * 6.4, -.4, .4, 2.6, 7, 4.6, BC) end
	-- uszy: skaliste zęby z żarem w środku
	for q = -1, 1, 2 do h:m(q * 4.8, .6, 9.6, 4.4, 4, 2.4, BA) h:m(q * 5.1, .7, 12, 3.2, 3.2, 1.8, BA) h:m(q * 5.4, .8, 13.6, 1.8, 2, 1.6, BC) h:m(q * 4.8, -1.4, 10.2, 2, .5, 2.2, p.zgasl and LC or LA) end
	-- pysk
	h:m(0, -5, 0, 7.4, 2.4, 4, PJ) h:m(0, -6.3, 2.6, 2.6, .8, 1.5, LR)
	for q = -1, 1, 2 do for i = 0, 1 do h:at(q * .4, -.56, .18 + i * .11, 0, 1, 0, q * (82 - i * 16)):m(0, 0, 0, .7, .6, 6.6, i == 0 and AG or AGJ) end end
	local u = p.ust
	if u == "ryk" then h:m(0, -5.4, -3.2, 6.4, 2, 4, BC) h:m(0, -6.3, -2.6, 5.2, .6, 3.8, INK) h:m(0, -6.6, -2.4, 3.6, .5, 1.8, LA) h:m(0, -6.7, -2.2, 2, .5, .8, LJ) for q = -1, 1, 2 do h:m(q * 1.9, -6.8, -.4, .9, .5, 1.7, PAP) h:m(q * 1.6, -6.8, -2.6, .8, .5, 1.1, PAP) end
	elseif u == "ziew" then h:m(0, -5.4, -4.6, 6, 2, 5, BC) h:m(0, -6.3, -4, 4.8, .6, 5.2, INK) h:m(0, -6.6, -4, 3, .5, 2, LR) for q = -1, 1, 2 do h:m(q * 1.7, -6.8, -.2, .9, .5, 1.4, PAP) end
	elseif u == "zeby" then h:m(0, -6.3, -.4, 6, .5, 1.6, PAP) for i = -2, 2 do h:m(i * 1.15, -6.5, -.4, .35, .4, 1.6, INK) end
	elseif u == "o" then h:m(0, -6.3, -.4, 2, .5, 1.9, INK)
	elseif u == "jezyk" then h:m(0, -6.3, .4, 4, .5, .6, INK) h:m(1, -6.5, -2, 1.9, .8, 2.8, LR)
	elseif u == "smiech" then h:m(0, -6.3, .8, 1, .4, 1.4, INK) for q = -1, 1, 2 do h:m(q * 1.5, -6.3, .2, 2.4, .4, .7, INK) h:m(q * 2.9, -6.2, .7, .7, .4, 1, INK) end
	else h:m(0, -6.3, .9, .6, .4, 1.4, INK) for q = -1, 1, 2 do h:m(q * 1.2, -6.3, .5, 1.9, .4, .6, INK) end end
	-- oczy jak dwa jeziorka lawy ze źrenicą na szparkę
	local e = p.oko or "patrzy"
	for q = -1, 1, 2 do
		local x = q * 3.7
		if e == "spi" then h:m(x, -4.9, 5, 3.6, .5, .8, INK) h:m(x + q * 1.9, -4.9, 5.4, .7, .5, .8, INK)
		elseif e == "blogo" then h:m(x, -4.9, 6, 2, .5, .8, INK) for s = -1, 1, 2 do h:m(x + s * 1.5, -4.9, 5.2, 1.2, .5, .9, INK) end
		elseif e == "wir" then h:m(x, -4.9, 4, 3.8, .5, 3.8, LB) for i = 0, 1 do h:at(x * .1, -.53, .59, 0, 1, 0, (p.gw or 0) * 45 + i * 90 + q * 20):m(0, 0, -1.6, .8, .4, 3.2, LC) end
		else
			local w = e == "wielkie" and 1.1 or 0
			h:m(x, -4.9, 3.8 - w * .4, 4.2, .5, 3.8 + w, LJ) h:m(x, -5.2, 4.2 - w * .4, 2.8, .4, 3 + w, LB) h:m(x, -5.4, 4 - w * .4, e == "wielkie" and 1.7 or .9, .4, 3.4 + w, INK) h:m(x - 1, -5.6, 6.4, .7, .3, .7, PAP)
			if e ~= "wielkie" then h:at(x * .1, -.5, .74, 0, 1, 0, e == "zlosc" and -q * 20 or q * 5):m(0, 0, 0, 5, 1.2, e == "zlosc" and 1.9 or 1.5, BC) end
		end
	end
end
-- cis = 0..4, ile żaru doszło do krateru
local function gora(o, p, f, cis)
	local dz = p.z or 0 local zg = p.zgasl
	-- rumowisko u podnóża
	for i = 0, 13 do local a = i * pi / 7 + .2 local r = 15.4 + i % 3 * .8 o:m(cos(a) * r, sin(a) * r * .96 + 1, 0, 3 + i % 2 * 1.4, 3, 1.6 + i % 3, i % 3 == 0 and BJ or i % 3 == 1 and BC or PC) end
	local b = o:at((p.drzy or 0) * .02, .1, 0)
	-- stożek, każde piętro trochę oddycha
	b:m(0, 0, 0, 26, 24, 5, BC) b:m(0, 0, 1, 24, 26, 4.6, BC) b:m(0, 0, 5, 23.4, 21.6, 4.6 + dz * .3, BA) b:m(0, 0, 5.4, 21.6, 23.4, 4 + dz * .3, BA)
	b:m(0, 0, 9.4 + dz * .3, 19, 18, 4.4, BJ) b:m(0, 0, 9.4 + dz * .3, 17, 20, 4, BJ) b:m(0, .6, 13.4 + dz * .6, 14.4, 14, 3.8, PC)
	local kz = 17 + dz * .8
	for _, q in { { 0, -4.6, 11, 2 }, { 0, 5.6, 11, 2 }, { -4.8, .5, 2, 9 }, { 4.8, .5, 2, 9 } } do b:m(q[1], q[2], kz, q[3], q[4], 2.4, PO) end for i, q in { { -4.8, -4 }, { 4.2, 5 }, { 4.8, -3 } } do b:m(q[1], q[2], kz + 2.2, 2.4, 2, 1 + i % 2, PJ) end
	b:m(0, .5, kz - .4, 8, 8.4, zg and .6 or 1 + cis * .35, zg and LC or LA) if not zg then b:m(0, .5, kz + .5 + cis * .35, 5, 5, .7, LJ) if cis > 2 then for i = 0, 2 do local a = i * 2.1 + f b:m(cos(a) * 3, .5 + sin(a) * 3, kz + 1.6 + cis * .3, 1.8, 1.8, 1.6, i % 2 == 0 and LB or LJ) end end end
	-- żyły: im większe ciśnienie, tym wyżej sięga żar
	for q = 0, 3 do local s = b:at(0, 0, 0, q * 90) local ile = zg and 0 or cis
		for i, e in { { -13.2, 1, 4.6 }, { -11.8, 5.4, 4.6 }, { -10.2, 9.6, 4.2 }, { -7.3, 13.6, 3.8 } } do
			if i <= ile then local k = i == ile and f % 2 == 0 and LJ or LA for v = -1, 1, 2 do local x = v * (6.4 - i * 1.1) s:m(x, e[1], e[2], 1.5, 1.2, e[3], k) s:m(x - v * .5, e[1] + .9, e[2] + e[3] - .4, 2, 2.4, .9, LA) s:m(x + v * 1.4, e[1], e[2] + e[3] * .5, 1.8, 1, 1, LA) end end
		end
	end
	-- co ludzie na nim postawili
	kaktus(b, 9, 6, 9.6, 1.1) kaktus(b, -10, -2, 9.4, .8) agawa(b, 9.4, -4, 9.8, 1.2) agawa(b, -8, 8, 9.8, 1.4) for i = 0, 4 do b:m(-1.5, 12.6 - i * 1.7, i * 3, 3.6, 2, 3, i % 2 == 0 and SC or SCC) end
	b:m(-7.6, 3.6, 9.4, 4.4, 4.4, 1.6, SC) b:m(-7.6, 3.6, 11, 3, 3, 1.4, SCC) b:m(-7.6, 3.6, 12.4, 1.8, 1.8, 1.4, SC) b:m(-7.6, 3.6, 13.8, 2.4, 2.4, .6, LC)
	if p.ziel then for i = 0, 6 do local a = i * .9 + .4 agawa(b, cos(a) * 10.4, sin(a) * 9.6, 9.6, 1) end end
	if p.kwi then for i = 0, p.kwi * 12 do local a = i * 2.4 local r = 5 + i % 4 * 2.6 local z = r > 9.6 and 9.6 or r > 7 and 13.6 or 17 b:m(cos(a) * r, sin(a) * r, z, .5, .5, 2.2, KC) b:m(cos(a) * r, sin(a) * r, z + 2, 1.6, 1.6, 1, ({ RO, KU, PAP, CY })[i % 4 + 1]) b:m(cos(a) * r, sin(a) * r, z + 2.9, .7, .7, .5, ZLO) end end
	-- ogon: łańcuch głazów owinięty dookoła, na końcu żar
	local og = sin((p.og or 0) * 1.57) for i = 0, 6 do local a = 1.2 - i * .34 local r = 15 + (i > 4 and og * .8 or 0) b:m(cos(a) * r, sin(a) * r, i > 4 and (i - 4) * 1.4 + og or 0, 5.2 - i * .34, 5.2 - i * .34, 4.6 - i * .3, i % 2 == 0 and BJ or BA) end
	do local a = 1.2 - 7 * .34 local r = 15 + og b:m(cos(a) * r, sin(a) * r, 4.6 + og, 2.6, 2.6, 2.6, zg and LC or LA) b:m(cos(a) * r, sin(a) * r, 7 + og, 1.4, 1.4, 1.8, zg and LC or LJ) end
	-- łapy
	for q = -1, 1, 2 do
		local l = q < 0 and p.L or q > 0 and p.P
		if l then
			local s = b:at(q * .8, -.9, .7, l[2], 1, -l[1]) s:m(0, -4, -2.6, 5, 10, 5, BA) s:m(0, -9.4, -2.2, 4.6, 5, 4.4, BJ) s:m(0, -13, -2.6, 7, 6, 5.4, PO) for i = -1, 1 do s:m(i * 2.1, -16.6, -2.2, 1.3, 2.2, 1.6, LJ) end s:m(0, -12.6, -3, 3.4, 3.4, .7, LR)
			if l[1] > 30 then for i = 0, 2 do s:m((i - 1) * 2.4, -11 + i * 2, -4.4 - (i + f) % 3, 1, 1, 1.3, i == 1 and LJ or LA) end end
		else b:m(q * 5.4, -13.4, 0, 6.4, 6, 4, PO) b:m(q * 5.4, -13, 3.6, 5, 4.6, 1.2, PJ) for i = -1, 1 do b:m(q * 5.4 + i * 1.9, -16.5, .2, .8, .8, 1.6, INK) end end
	end
	-- obroża i manometr
	b:m(0, -12, 6, 13, 3, 2, LC) for i = -2, 2 do b:m(i * 2.7, -13.6, 6.5, .9, .5, .9, ZLO) end
	local g = b:at(0, -1.46, .5) A.kr(g, 0, 0, -1.4, .01, .01, ZLO) for _, q in { { 1, .5 }, { .5, 1 }, { .82, .82 } } do g:m(0, -.6, .6 - q[2] * 3, 6 * q[1], 1.4, 6 * q[2], ZLO) g:m(0, -1, .6 - q[2] * 2.4, 4.8 * q[1], 1.4, 4.8 * q[2], PAP) end
	for i = 0, 4 do local a = pi * (1 - i / 4) g:m(cos(a) * 1.9, -1.9, .6 + sin(a) * 1.9 - .4, .9, .4, .9, ({ KA, KJ, LJ, LR, LA })[i + 1]) end g:at(0, -.2, .03, 0, 1, 0, -80 + cis * 40):m(0, 0, 0, .7, .5, 2.1, INK)
	-- głowa
	glowa(b:at(0, -1.24, .9 + ((p.gd or 0) + dz * .4) * .1, 0, 1, p.gl or 0, p.gb or 0), p, cis)
	-- dym albo fontanna z krateru
	if p.fon then for i = 0, 3 do kr(b, 0, .5, kz + 1 + i * 4, 6.6 - i * .9 + (i + f) % 2, 4.2, ({ LA, LJ, LA, LB })[i + 1]) end for i = 0, 7 do local a = i * .8 + f * .5 b:m(cos(a) * (6 + (i + f) % 3 * 1.6), .5 + sin(a) * (6 + (i + f) % 3 * 1.6), kz + 8 + (i * 5 + f * 3) % 9, 1.8, 1.8, 1.8, i % 2 == 0 and LJ or LA) end
	elseif p.dym then for i = 0, 2 do local z = (i * 3.4 + p.dym * .85) % 10 kr(b, sin(z * .7 + i) * 1.6, .5 + cos(z) * .6, kz + 2.4 + z, 3 + z * .3, 2.6, zg and PJ or i % 2 == 0 and PA or PJ) end end
	if p.psik then for i = 0, 5 do local x = (i % 3 - 1) * 3 b:m(x, -21 - i * 1.7, 5 + i % 2 * 3, 3, 3, 3, i % 2 == 0 and PA or PJ) end end
end
function M.popo(rot, an, f, cis) local o = R.model(rot, M.SK) gora(o, POZ[an](f), f, cis or 0) return R.duszek(o, { prog = .7, hatch = true }) end

-- ---------- rzeczy z walki ----------
-- zawór: kominek z kocią łapką i kurkiem. stan 0 stoi, 1 gwiżdże (ciśnienie wysokie), 2 odetkany i dmucha parą
function M.komin(stan, f)
	local o = R.model(45, 2) kr(o, 0, 0, 0, 13, 2, BC) kr(o, 0, 0, 2, 10, 3, BA) kr(o, 0, 0, 5, 8, 3, BJ) kr(o, 0, 0, 8, 6.4, 2, PO) kr(o, 0, 0, 5.6, 8.6, .8, ZLO)
	for i = 0, 5 do local a = i * 1.05 o:m(cos(a) * 6.4, sin(a) * 6.4, 1.4, 2.4, 2.4, 1.6, i % 2 == 0 and PC or BJ) end
	if stan < 2 then
		local z = stan == 1 and f % 2 * .5 or 0 kr(o, 0, 0, 10 + z, 5, 1.6, LC) kr(o, 0, 0, 11.6 + z, 3, 1, LA) o:m(0, -4.4, 5.8, 3, .8, 3, LJ) o:m(0, -5, 6.4, 1.6, .5, 1.6, INK) -- korek i tarczka: tu bić
		for q = -1, 1, 2 do if stan == 1 then for i = 0, 1 do o:m(q * (3.4 + i * 1.8 + f % 2), 0, 10 + i * 1.6, 1.8, 1.8, 1.5, PA) end end end
	else for i = 0, 3 do kr(o, sin(f + i * 1.3) * .8, 0, 9.6 + i * 4, 4 + i * 1.3 + (i + f) % 2, 4.2, i % 2 == 0 and PA or PJ) end o:at(.6, -.7, 0, 30, 1, 60):m(0, 0, 0, 4, 1.4, 4, LC) end
	return R.duszek(o, { prog = .5 })
end
function M.POC.a4pbomba(f) local o = R.model(f * 45, 1.8) kula(o, 0, 0, 4.6, 7.4, BA, BJ) for i = 0, 3 do local a = i * 1.57 + f * .5 o:m(cos(a) * 3.4, sin(a) * 3.4, 3 + i % 2 * 2.4, 1.6, 1.6, 1.8, i % 2 == 0 and LJ or LA) end o:m(0, 0, 8.4, 2.6, 2.6, 1.6, LA) o:m(0, 0, 10, 1.4, 1.4, 1.6, LJ) return R.duszek(o, { prog = .5, cien = false }) end
-- kłaczek: potargana kula futra z żarem i zaplątaną ością; 3 rozmiary
local function klak(k) return function(f) local o = R.model(f * 45, k) kula(o, 0, 0, 5, 9, PC, PO) for i = 0, 11 do local a = i * 2.4 + f * .3 local z = 1 + i % 5 * 1.9 o:at(cos(a) * .38, sin(a) * .38, z * .1, math.deg(a) + 90, 1, 0, i * 40 % 80 - 40):m(0, 0, 0, .8, .8, 3, ({ BC, PJ, LA })[i % 3 + 1]) end o:at(.2, -.44, .5, 0, 1, 0, 60) :m(0, 0, 0, .7, .5, 4.6, PAP) return R.duszek(o, { prog = .5, cien = false }) end end
M.POC.a4pklaka, M.POC.a4pklakb, M.POC.a4pklakc = klak(2.4), klak(1.7), klak(1.15)
-- wielka skalna łapa, która spada przy ugniataniu
function M.POC.a4plapa(f) local o = R.model(45, 2.2) o:m(0, 0, 0, 14, 13, 4, PO) o:m(0, 0, 0, 12, 15, 3.6, PO) for i = -1, 1 do o:m(i * 4.4, -8.4 + abs(i), 0, 4, 4, 3.4, PJ) o:m(i * 4.4, -10.8 + abs(i), .4, 1.6, 1.6, 1.4, LJ) end o:m(0, 0, 4, 12, 12, 7, BJ) o:m(0, 0, 11, 11, 11, 8, BA) o:m(0, 0, 19, 10, 10, 8, BC) o:m(0, 0, 27, 9, 9, 7, BA) for i = 0, 3 do o:m(({ 5.6, -5.6, 0, 0 })[i + 1], ({ 0, 0, 5.6, -5.6 })[i + 1], 7 + i * 5, 1, 1, 6, LA) end return R.duszek(o, { prog = .6, cien = false }) end
-- zastygła lawa w korycie: 0-1 stygnie, 2 skorupa, 3-4 pęka od żaru
function M.POC.a4pskor(f) local o = R.model(0, 1.6) local h = ({ .8, 1.4, 2, 2.4, 2.8 })[f + 1] o:m(0, 0, 0, 15, 15, h, f < 1 and LC or BC) for i = 0, 3 do o:m(i % 2 * 7 - 3.5, floor(i / 2) * 7 - 3.5, h, 6, 6, .8 + i % 2 * .5, f < 1 and BC or i % 3 == 0 and BJ or BA) end if f > 2 then o:m(0, 0, h, 1.4, 14, 1.2, f > 3 and LJ or LA) o:m(0, 0, h, 14, 1.4, 1.2, f > 3 and LJ or LA) end return R.duszek(o, { prog = .4, cien = false }) end
function M.POC.a4pkolec(f) local o = R.model(45 + f * 45, 1.7) local h = ({ .4, 1, 1, .8, .5, .3, .2, .1 })[f + 1] for i, q in { { 0, 0, 9 }, { -2.6, 1.4, 6 }, { 2.4, -1.6, 6.6 }, { 1.6, 2.6, 5 }, { -1.8, -2.6, 5.4 } } do o:m(q[1], q[2], 0, 2.8, 2.8, q[3] * h * .6, i % 2 == 0 and BA or BC) o:m(q[1], q[2], q[3] * h * .6, 1.7, 1.7, q[3] * h * .5, LA) end return R.duszek(o, { prog = .5 }) end
return M
