--!native
--!optimize 2
-- Boss drugiego poziomu grzybowego wąwozu: PUFF & CHAMP, dwaj bracia zapaśnicy z jednym wspólnym życiem. Gruby Puff to purchawka: odpycha brzuchem, kładzie się jako trampolina i ucieka z niego powietrze. Chudy Champ to pieczarka z wąsem: kopie z półobrotu i skacze po bracie.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Lasp)
local Bo = { T = {}, RU = {}, POC = {} }
local kr, reka = W.kr, W.reka
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local KR, ST, MA, MC, KA, KD, ZL, BL = PAL.krem, PAL.l4trz, PAL.l4mag, PAL.l4ppodc, PAL.l4psuk, PAL.l4psukc, PAL.zloto, PAL.l4blask -- Puff, Champ, strój drużyny, kapelusz, pas, blask
local g = W.g

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- oko: oc 0 otwarte, 1 zmrużone, 2 krzyżyk, 3 wielkie, 4 szczęśliwe
local function oko(h, x, y, z, q, oc, d)
	if oc == 2 then for i = -1, 1, 2 do h:at(x * .1, y * .1, z * .1 + .1, 0, 1, 0, i * 45):m(0, 0, -1.2, .6, .5, 2.4, INK) end
	elseif oc == 4 then for i = -1, 1, 2 do h:at((x + i * .5) * .1, y * .1, z * .1 + .1, 0, 1, 0, i * 40):m(0, 0, -.7, .6, .5, 1.5, INK) end
	else local e = oc == 3 and d * 1.35 or d h:m(x, y, z, e, .6, oc == 1 and e * .55 or e, INK) h:m(x - q * .3, y - .35, z + (oc == 1 and .2 or e * .45), e * .4, .3, e * (oc == 1 and .3 or .4), PAP) end
end
local KULA = { { .62, 1.5 }, { .86, 1.7 }, { .97, 1.9 }, { 1, 2.2 }, { .96, 2 }, { .84, 1.7 }, { .6, 1.3 } }
-- PUFF: u = ile ma powietrza (szerokość), v = wysokość, po = policzki, n = krok nóg
local function puffW(o, P)
	local u, v, n = P.u or 1, P.v or 1, P.n or 0
	if not P.beznog then for q = -1, 1, 2 do local k = n * q o:m(q * 3, k * 2, max(0, k) * 1.4, 3, 4, 1.7, PAP) o:m(q * 3, k * 2 - .1, max(0, k) * 1.4, 3.2, 4.2, .6, MA) o:m(q * 3, k * 1.4 + .3, max(0, k) * 1.4 + 1.6, 2.4, 2.4, 1.6, KR) end end
	local b = o:at(0, 0, (P.z or 2.2) * .1, P.tu or 0, 1, P.pr or 0, P.no or 0)
	local z, S = 0, {}
	for i, q in KULA do local d = 13.4 * u * q[1] S[i] = z kr(b, 0, 0, z, d, q[2] * v + .1, i < 4 and (i == 1 and MC or MA) or KR) z += q[2] * v end
	-- trykot na ramiączkach i złota gwiazda na brzuchu
	for q = -1, 1, 2 do b:m(q * 3.6 * u, -5.6 * u, S[4], 1.3, 1.2, 3.4 * v, MA) b:m(q * 3.6 * u, 5.4 * u, S[4], 1.3, 1.6, 4 * v, MA) end
	b:m(0, -6.7 * u, S[2] + .5 * v, 1.1, .5, 3.2 * v, ZL) b:m(0, -6.7 * u, S[2] + 1.7 * v, 3.4 * u, .5, 1, ZL) b:m(0, -6.7 * u, S[2] + 1.2 * v, 2.2 * u, .5, 2 * v, ZL)
	-- plamki i czubek
	for i = 0, 6 do local a = i * .9 + .5 b:m(cos(a) * 5 * u, sin(a) * 5 * u, S[6] + (i % 2) * .7, 1.5, 1.5, 1, PAL.l4blaskf) end kr(b, 0, 0, z, 4 * u, 1, PAL.l4blaskf) kr(b, 0, 0, z + .9, 2 * u, 1.1, MA)
	-- buzia
	local y, h, po = -6.5 * u, S[4] + .5 * v, P.po or 1
	for q = -1, 1, 2 do
		oko(b, q * 1.9 * u, y, h + 1.3 * v, q, P.oc or 0, 1.7) if (P.oc or 0) < 2 then b:at(q * .19 * u, y * .1 - .03, (h + 3.3 * v) * .1, 0, 1, 0, q * 16):m(0, 0, 0, 2.2, .5, .7, INK) end
		b:m(q * 4.3 * u, y + 1.1, h - .4, 2.6 * po, 1.6 * po, 2.2 * po, PAL.unikj)
	end
	local us = P.us or .3 b:m(0, y, h - us * 1.3, us > 1 and 1.8 or 1.7, .5, .5 + us * 1.5, us < 0 and KR or INK) if us > .5 then b:m(0, y - .1, h - us * 1.3, 1.2, .5, .6, MA) end
	-- krótkie łapki w złotych opaskach
	for q = -1, 1, 2 do local a = q > 0 and P.r or P.l local d = reka(b, q, .58 * u, -.06, .72 * v, a[1], a[2], a[3], 1.9, 2, 2, KR) d:m(0, 0, -1.2, 2.2, 2.2, .8, ZL) kr(d, 0, 0, -3.2, 2.7, 2.2, PAP) end
	return b
end
-- leży na plecach jako trampolina, buty pokazują, dokąd wybije brata: gł = jak głęboko wgnieciony (-1 .. 1), sw = brzuch świeci
local function lezyW(o, gl, sw, oc)
	local r = 14.6 + gl * 1.6 local h = 3 - gl * 1.4
	kr(o, 0, 0, 0, r, 1.8, KR) kr(o, 0, 0, 1.6, r * 1.06, 1.6, MA) kr(o, 0, 0, 3.1, r * .9, max(.5, h - 1.6), sw and BL or MA) kr(o, 0, 0, 3 + max(.5, h - 1.6), r * .72, max(.4, h * .6), MA)
	local z = 3 + max(.5, h - 1.6) + max(.4, h * .6) - .1 o:m(0, 0, z, 1.6, 6, .5, sw and PAP or ZL) o:m(0, .6, z, 6, 1.6, .5, sw and PAP or ZL) o:m(0, 0, z, 3.6, 3.6, .4, sw and PAP or ZL)
	for q = -1, 1, 2 do local b = o:at(q * .4, -.76, .3, q * 8) b:m(0, -1, 0, 2.6, 3, 2.6, KR) b:m(0, -3, -.4, 3.2, 1.8, 4.6, PAP) b:m(0, -4, -.4, 3.4, .6, 4.8, MA) local a = o:at(q * .78, .3, .2, q * -30) a:m(q * 1.4, 0, 0, 3.6, 2.2, 2, KR) a:m(q * 3.6, 0, -.1, 2.4, 2.8, 2.4, PAP) a:m(q * 2.4, 0, -.05, .8, 2.4, 2.2, ZL) end
	local h2 = o:at(0, .72, .32, 0, 1, -46) kr(h2, 0, 0, 0, 8, 3.6, KR) kr(h2, 0, 0, 3.5, 5, 1, PAL.l4blaskf) for q = -1, 1, 2 do oko(h2, q * 1.6, -3.9, 1.6, q, oc or 0, 1.5) h2:m(q * 3.2, -3.4, .4, 1.8, 1, 1.5, PAL.unikj) end h2:m(0, -3.9, .5, 1.4, .5, gl > .3 and 1.2 or .5, INK)
end
local function pozaP(an, f)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	local P = { z = 2.2, pr = 0, no = 0, u = 1 + s4 * .015, v = 1 - s4 * .02, oc = 0, us = .2, po = 1, n = 0, r = { 24, 34, 50 }, l = { 24, 34, 50 } }
	if an == "idzie" then P.n = s4 P.no = s4 * 7 P.z = 2.2 + abs(s4) * .7 P.r, P.l = { 20 + s4 * 26, 40, 40 }, { 20 - s4 * 26, 40, 40 }
	elseif an == "wdech" then P.u = 1.06 + f * .1 P.v = 1.04 + f * .05 P.po = 1.4 + f * .3 P.oc = f > 0 and 3 or 1 P.us = -.1 P.pr = -8 - f * 4 P.r, P.l = { 10, 60 + f * 14, 0 }, { 10, 60 + f * 14, 0 } P.z = 2.4
	elseif an == "brzuch" then P.u = 1.34 P.v = 1.02 P.pr = -26 P.po = 1.1 P.oc = 1 P.us = 1 P.z = 3.4 P.r, P.l = { -30, 70, 0 }, { -30, 70, 0 }
	elseif an == "odbija" then P.oc = f == 0 and 3 or 1 P.us = .8 P.r = f == 0 and { 172, 10, 0 } or { 84, 0, 10 } P.l = { 60, 50, 20 } P.pr = f == 0 and -10 or 14 P.z = f == 0 and 2.8 or 2.2
	elseif an == "ciagnie" then P.pr = -20 - f * 6 P.oc = 1 P.us = f == 0 and .1 or .8 P.po = 1.4 P.r, P.l = { 92, -6, 0 }, { 92, -6, 0 } P.no = f == 0 and -3 or 3 P.z = 2
	elseif an == "leci" then local i = f // 2 P.beznog = true P.u, P.v = 1.12 - i * .13, 1.06 - i * .13 P.pr = -52 P.no = f % 2 == 0 and 14 or -14 P.oc = 3 P.us = 1.5 P.po = 1.6 - i * .25 P.z = 8 P.r, P.l = { 20, 80, 0 }, { 20, 80, 0 }
	elseif an == "rosnie" then P.v = .35 + f * .2 P.u = 1.16 - f * .04 P.oc = f < 2 and 2 or 3 P.us = .5 P.po = .6 + f * .3 P.r, P.l = { 0, 74, 0 }, { 0, 74, 0 } P.z = 1.8
	elseif an == "ryczy" then P.us = 1.3 P.oc = 1 P.r, P.l = { 140, 50 + s4 * 10, 20 }, { 140, 50 - s4 * 10, 20 } P.pr = -10 P.po = 1.2 P.u = 1.06 + s4 * .03
	elseif an == "gapi" then P.oc = 3 P.us = .6 P.pr = -22 P.r, P.l = { 120, 30, 60 }, { 20, 30, 50 }
	elseif an == "oglusz" then P.oc = 2 P.us = .7 P.no = f == 0 and 12 or -12 P.pr = -8 P.v = .92 P.u = 1.05 P.r, P.l = { 0, 24, 0 }, { 0, 24, 0 } end
	return P
end
local function gwiazdki(o, f, z, r) for i = 0, 3 do local a = i * pi / 2 + f * .7 o:m(cos(a) * r, sin(a) * r, z + i % 2, 1.4, 1.4, 1.4, i % 2 == 0 and PAL.blyskj or PAP) end end
function Bo.puff(rot, an, f)
	local o = R.model(rot, 2.2)
	if an == "lezy" then lezyW(o, ({ 0, 1, -.8, 0, .3 })[f + 1], f > 2, f == 1 and 3 or f > 2 and 1 or 0) -- 0 spokojnie, 1 wgnieciony, 2 wybity, 3-4 brzuch świeci
	elseif an == "flak" then
		-- pusty: leży płasko jak dywanik
		kr(o, 0, 0, 0, 16, .8, KR) kr(o, 0, 1, .8, 12.6, .6, MA) o:m(0, 1, 1.4, 4, 1.2, .3, ZL) o:m(0, 1, 1.4, 1.2, 4, .3, ZL)
		for q = -1, 1, 2 do o:m(q * (9 + f * .6), 1, .1, 5, 2, .8, KR) o:m(q * (11.4 + f * .6), 1, .1, 2.2, 2.6, 1.2, PAP) o:m(q * 3.2, 9, 0, 3, 3.6, 1.4, PAP) end
		local h = o:at(0, -.5, .1, 0, 1, -58) kr(h, 0, 0, 0, 7.4, 1.8, KR) for q = -1, 1, 2 do oko(h, q * 1.7, -3.7, .4, q, 2, 1.4) end h:m(0, -3.8, -.6, 1.2, .5, .6, INK) if f == 0 then h:m(0, -4, -1.6, 1, .4, 1.4, MA) end
	else puffW(o, pozaP(an, f)) if an == "oglusz" then gwiazdki(o, f, 17, 6) end if an == "leci" then for i = 0, 2 do local a = f * 1.3 + i * 2 o:m(cos(a) * 2, -9 - i * 2, 9 + sin(a) * 2, 1.8 - i * .3, 1.8 - i * .3, 1.8 - i * .3, i % 2 == 0 and PAP or PAL.l4blaskf) end end end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- CHAMP: nr, nl = nogi { w przód, na bok, zgięcie w tył }, r, l = ręce; bezp = pas zdjęty
local function champW(o, P)
	local b = o:at(0, 0, (P.z or 0) * .1, P.tu or 0, 1, P.pr or 0, P.no or 0)
	for q = -1, 1, 2 do local a = q > 0 and P.nr or P.nl local d = reka(b, q, .15, 0, .72, a[1], a[2], -a[3], 3, 3, 2.1, MA, MA) d:m(0, .1, .3, 2.1, 2.1, .7, PAP) d:m(0, -.7, -4.6, 2.5, 3.9, 1.9, PAP) d:m(0, -.7, -4.8, 2.7, 4.1, .6, KA) end
	kr(b, 0, 0, 6.4, 4.8, 1.8, MA, 4) if not P.bezp then kr(b, 0, 0, 7.9, 5.2, 1.2, ZL, 4.4) b:m(0, -2.4, 7.3, 3.2, .7, 2.3, ZL) b:m(0, -2.8, 7.8, 1.4, .4, 1.3, BL) end
	kr(b, 0, 0, 9, 5.4, 3.6, ST, 4.2) kr(b, 0, 0, 10.8, 6.6, 1.8, ST, 4.4) for q = -1, 1, 2 do b:m(q * 1.4, -2.2, 10.4, 2.3, .6, 1.8, PAP) b:m(q * .8, -2.1, 9.2, 1.2, .5, .5, PAL.oslonaj) end
	for q = -1, 1, 2 do local a = q > 0 and P.r or P.l local d = reka(b, q, .37, 0, 1.17, a[1], a[2], a[3], 3, 2.9, 2, ST) d:m(0, 0, -1, 2.2, 2.2, 1, ZL) kr(d, 0, 0, -4.2, 2.7, 2.4, PAP) end
	-- głowa: kapelusz z kropkami, brwi i zakręcony wąs
	local h = b:at(0, -.04, 1.26, -(P.tu or 0) * (P.tg or .4), 1, (P.gt or 0) - 20, P.gb or 0)
	kr(h, 0, 0, 0, 5, 5.4, ST, 4.6) for q = -1, 1, 2 do oko(h, q * 1.4, -2.5, 2, q, P.oc or 0, 1.4) if (P.oc or 0) < 2 then h:at(q * .14, -.28, .37, 0, 1, 0, q * (P.zly and -20 or 8)):m(0, 0, 0, 2, .5, .7, KD) end end
	h:m(0, -2.8, .9, 1.8, .7, .9, KD) for q = -1, 1, 2 do h:m(q * 1.6, -2.8, 1, 1.8, .6, .8, KD) h:m(q * 2.6, -2.8, 1.5, .8, .6, 1, KD) end if (P.us or 0) > .3 then h:m(0, -2.6, -.4, 1.8, .5, 1.2, INK) h:m(0, -2.7, .4, 1.4, .4, .5, PAP) end
	kr(h, 0, .3, 5, 6.6, .7, PAP) kr(h, 0, .3, 5.6, 9.8, 1.8, KD) kr(h, 0, .3, 6.8, 9.2, 1.6, KA) kr(h, 0, .3, 8.2, 7, 1.5, KA) kr(h, 0, .3, 9.5, 4, .9, PAL.l4psukj)
	for i = 0, 5 do local a = i * 1.05 + .3 h:m(cos(a) * 4.3, sin(a) * 4.3 + .3, 6.6 + i % 2 * .5, 1.7, 1.7, 1.2, PAP) if i % 2 == 0 then h:m(cos(a + .5) * 2.8, sin(a + .5) * 2.8 + .3, 8.8, 1.5, 1.5, 1.1, PAP) end end
	return h
end
local function pozaC(an, f)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	local P = { z = abs(s4) * .5, pr = 6, r = { 64, 24, 100 }, l = { 84, 14, 90 }, nr = { 16, 8, 24 }, nl = { -8, 8, 20 }, oc = 0, zly = true }
	if an == "idzie" then P.pr = 16 P.nr, P.nl = { s4 * 44, 2, 20 + max(0, -s4) * 40 }, { -s4 * 44, 2, 20 + max(0, s4) * 40 } P.r, P.l = { -s4 * 46, 16, 80 }, { s4 * 46, 16, 80 } P.z = abs(s4)
	elseif an == "goni" then P.pr = 10 P.nr, P.nl = { s4 * 48, 2, 20 + max(0, -s4) * 50 }, { -s4 * 48, 2, 20 + max(0, s4) * 50 } P.r, P.l = { 165 + s4 * 14, 24, 20 }, { 165 - s4 * 14, 24, 20 } P.oc = 3 P.us = 1 P.z = abs(s4)
	elseif an == "kop" then -- 0 zamach, 1-4 półobrót z nogą w poziomie, 5 stoi po ciosie
		if f == 0 then P.tu = 70 P.z = -1 P.nr = { 60, 20, 110 } P.nl = { 10, 4, 30 } P.r, P.l = { 40, 50, 90 }, { 90, 20, 60 } P.pr = 12 P.oc = 1
		elseif f < 5 then P.tu = 70 - f * 90 P.nr = { 6, 88, 0 } P.nl = { 0, -4, 0 } P.no = -14 P.r, P.l = { 20, 80, 20 }, { 20, 70, 40 } P.us = 1 P.oc = 1 P.z = 1 P.tg = .1
		else P.tu = 20 P.nr = { 40, 14, 50 } P.nl = { -24, 6, 10 } P.r, P.l = { -20, 60, 20 }, { 70, 30, 60 } P.z = -.8 P.oc = 1 end
	elseif an == "salto" then P.nr, P.nl = { 110, 8, 120 }, { 110, 8, 120 } P.r, P.l = { 70, 10, 40 }, { 70, 10, 40 } P.oc = 4 P.gt = 20
	elseif an == "wbija" then P.nr, P.nl = { 10, 6, 0 }, { 10, 6, 0 } P.r, P.l = { 170, 30, 0 }, { 170, 30, 0 } P.us = 1 P.oc = 1 P.gt = 14 -- leci stopami w dół
	elseif an == "lad" then P.z = -2.4 P.nr, P.nl = { 74, 26, 120 }, { 74, 26, 120 } P.r, P.l = { 40, 40, 20 }, { 40, 40, 20 } P.pr = 18 P.oc = 1 P.us = .6
	elseif an == "chwieje" then P.no = f == 0 and 14 or -14 P.oc = 3 P.us = .5 P.zly = false P.nr, P.nl = { f == 0 and 24 or -14, 12, 30 }, { f == 0 and -14 or 24, 12, 30 } P.r, P.l = { 20, 86, 0 }, { 20, 86, 0 } P.gb = f == 0 and -12 or 12 P.z = -.6
	elseif an == "odbija" then P.r = f == 0 and { 175, 14, 0 } or { 70, 4, 0 } P.l = { 90, 30, 30 } P.pr = f == 0 and -12 or 22 P.us = .8 P.z = f == 0 and 2 or 0 P.nr, P.nl = { -20, 8, 40 }, { 20, 8, 10 } P.oc = 1
	elseif an == "ciagnie" then P.bezp = true P.pr = -24 - f * 6 P.r, P.l = { 96, -8, 0 }, { 96, -8, 0 } P.nr, P.nl = { 42, 8, 10 }, { 20, 8, 30 } P.oc = 1 P.us = f P.no = f == 0 and 3 or -3
	elseif an == "dmucha" then P.pr = 58 P.nr, P.nl = { -30, 10, 10 }, { -50, 10, 10 } P.r, P.l = { 60, 20, 60 }, { 60, 20, 60 } P.oc = f == 0 and 1 or 3 P.us = f == 0 and 0 or 1 P.gt = f == 0 and -20 or 0 P.z = 1
	elseif an == "ryczy" then P.r, P.l = { 30, 96 + s4 * 4, 110 }, { 30, 96 - s4 * 4, 110 } P.us = 1 P.oc = 1 P.nr, P.nl = { 4, 18, 10 }, { 4, 18, 10 } P.pr = -6 P.tu = s4 * 14 P.gt = -8 P.z = 0
	elseif an == "oglusz" then P.z = -5.6 P.nr, P.nl = { 84, 20, 0 }, { 88, 16, 8 } P.r, P.l = { 0, 26, 0 }, { 0, 26, 0 } P.pr = -12 P.oc = 2 P.us = .8 P.gb = f == 0 and 14 or -14 P.zly = false P.no = f == 0 and 4 or -4 end
	return P
end
function Bo.champ(rot, an, f)
	local o = R.model(rot, 2.2)
	if an == "salto" then champW(o:at(0, 0, 1.1, 0, 1, f * 90):at(0, 0, -1.1), pozaC(an, f))
	elseif an == "lezy" then champW(o:at(0, -.9, .5 + f * .14, 0, 1, -84), { nr = { 0, 22, 0 }, nl = { 6, 24, 0 }, r = { 0, 100 + f * 8, 0 }, l = { 0, 90 - f * 8, 0 }, oc = 2, us = .7 }) -- na plecach na brzuchu brata
	else champW(o, pozaC(an, f)) if an == "oglusz" then gwiazdki(o, f, 17, 7) end end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- wieża z braci, która fika naprzód: q 0-6 = od leżącej z tyłu do leżącej z przodu, dol 0 = na dole Puff, 1 = na dole Champ
local POCH = { -84, -52, -20, 0, 22, 54, 84 }
function Bo.wieza(rot, q, dol)
	local o = R.model(rot, 2.2)
	local a = POCH[q + 1] local b = o:at(0, 0, .1 + abs(sin(math.rad(a))) * .55, 0, 1, a)
	local pp = { z = 2.2, u = 1.02, v = .96, oc = q > 3 and 3 or 1, us = q > 3 and 1.2 or .3, r = { 150, 24, 0 }, l = { 150, 24, 0 }, po = 1.2 }
	local pc = { nr = { 0, 10, 6 }, nl = { 0, 10, 6 }, r = { 168, 14, 0 }, l = { 168, 14, 0 }, oc = q > 3 and 3 or 1, us = q > 3 and 1 or 0, zly = q < 4 }
	if dol == 0 then puffW(b, pp) champW(b:at(0, 0, 1.56), pc) else champW(b, pc) pp.n = .4 puffW(b:at(0, 0, 2.1), pp) end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- SLUGGER: ślimak bez skorupy, bokser. Rękawice nosi na czułkach. f 0-3 stoi, 4-7 sunie, 8 zamach, 9 lewy, 10 prawy, 11 garda, 12 hak z dołu
function Bo.slug(rot, f)
	local o = R.model(rot, 1.75)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1] if f > 7 then s4 = 0 end
	local C, D = PAL.l4pluna, PAL.l4plunac
	local cz = f > 3 and f < 8 and (f % 2) * .8 or 0
	kr(o, 0, 6 + cz, 0, 2.4, 1.4, D) kr(o, 0, 3.6 + cz * .5, 0, 3.8, 2.4, C) kr(o, 0, .8, 0, 5, 3.2, C) for i = 0, 2 do o:m(0, 5.4 - i * 2.2 + cz * .5, 1.6 + i * .8, 1.4, 1.2, .9, D) end
	local b = o:at(0, -.12, .2, f == 9 and -16 or f == 10 and 16 or 0, 1, f == 8 and -14 or (f == 9 or f == 10) and 14 or f == 12 and -20 or f == 11 and 8 or 4, s4 * 4)
	kr(b, 0, 0, -.6, 5, 2, MA) kr(b, 0, 0, 1.2, 5.2, .9, PAP) kr(b, 0, 0, 2, 4.6, 4, C) b:m(0, -2.2, 2.2, 2.8, .5, 3, PAP)
	local h = b:at(0, -.02, .58, 0, 1, f == 11 and 10 or 0)
	kr(h, 0, 0, 0, 5, 3.6, C) kr(h, 0, 0, 2.4, 5.2, .9, MA) for q = -1, 1, 2 do oko(h, q * 1.3, -2.5, .9, q, f == 11 and 1 or f == 12 and 3 or 0, 1.4) h:m(q * 1.9, -2.4, .3, .9, .4, .6, PAL.unikj) end h:m(0, -2.6, .1, f > 7 and 2 or 1.3, .4, f > 7 and .8 or .4, f > 7 and PAP or INK)
	for q = -1, 1, 2 do
		local v = { 140, 22, -46, 2.4, 2.2 } v[1] += s4 * q * 6
		if f == 8 then v = q < 0 and { 200, 30, -30, 2.2, 2 } or { 130, 20, -50, 2.2, 2 } elseif f == 9 then v = q < 0 and { 92, -4, 0, 5.4, 5.4 } or { 190, 26, -40, 2.2, 2 } elseif f == 10 then v = q > 0 and { 92, -4, 0, 5.4, 5.4 } or { 190, 26, -40, 2.2, 2 } elseif f == 11 then v = { 112, -10, -44, 2.4, 2 } elseif f == 12 then v = { 150, 8, 0, 3.4, 3.6 } end
		local d = reka(h, q, .15, -.06, .32, v[1], v[2], v[3], v[4], v[5], 1.2, C) d:m(0, 0, -v[5] + .2, 1.9, 1.9, .9, PAP) kr(d, 0, 0, -v[5] - 2.6, 3.7, 2.9, MA) d:m(0, 0, -v[5] - 3, 2.4, 2.4, .6, MC) d:m(q * -1.7, 0, -v[5] - 1.6, 1.2, 1.6, 1.6, MA)
	end
	return R.duszek(o, { prog = .6, hatch = true })
end
-- ---------- obrazki tego, co lata ----------
-- piłka plażowa z zarodników
function Bo.POC.l4ppyk(f) local o = R.model(45, 2) local b = o:at(0, 0, .3, 0, 1, f * 45) for i, q in { { 3, -3 }, { 5, -2.2 }, { 6, -.9 }, { 5, .5 }, { 3, 1.9 } } do kr(b, 0, 0, q[2], q[1], 1.4, i % 2 == 1 and PAP or MA) end b:m(0, -2.8, -1, 1.6, 1, 2, BL) b:m(0, 2.8, -1, 1.6, 1, 2, BL) return R.duszek(o, { prog = .5 }) end
function Bo.POC.l4pzar(f) local o = R.model(45, 1.8) kr(o, 0, 0, 0, 3 + f % 2, 2.4, f % 2 == 0 and MA or PAL.unikj) o:m(0, 0, .8, 1.4, 1.4, 2.2, PAP) return R.duszek(o, { prog = .4 }) end
-- pas mistrza: 0, 1 ogniwo, 2, 3 klamra
function Bo.POC.l4ppas(f) local o = R.model(45, 2) if f < 2 then kr(o, 0, 0, 0, 2.6, 1.4 + f * .3, ZL) o:m(0, 0, 1.2, 1.2, 1.2, .5, MA) else kr(o, 0, 0, 0, 5, 1.8, ZL) kr(o, 0, 0, 1.7, 3.4, .6, PAL.zlotoc) o:m(0, 0, 2.2, 1.8, 1.8, .8, f == 2 and BL or PAP) end return R.duszek(o, { prog = .4 }) end
-- biały ręcznik: 0-3 leci, 4 leży na głowie
function Bo.POC.l4precz(f) local o = R.model(f * 40, 2) if f < 4 then o:m(0, 0, 0, 6, 4, .8, PAP) o:m(-3.4, 0, f % 2, 1.6, 4, .8, PAP) o:m(3.4, 0, 1 - f % 2, 1.6, 4, .8, PAP) o:m(1.6, 0, .1, .8, 4.1, .8, MA) else kr(o, 0, 0, 0, 5, 1.2, PAP) o:m(0, 0, .9, .9, 5, .5, MA) end return R.duszek(o, { prog = .4 }) end
-- ---------- liczby ----------
local FUT = { KR, MA, PAP, KA }
Bo.T = {
	l4ppuff = { n = "PUFF & CHAMP", hp = 116000, bije = 3.2, exp = 155, zl = { 210, 278 }, r = 1.9, wys = 5, pas = 7.4, prog = 32, hoj = 5, od = 30, odr = .02, panc = 20, zyw = 25, boss = true, kol = FUT },
	-- Champ ma to samo życie co Puff: co ktoś zabierze jemu, schodzi z bossa (tik w Bo.start)
	l4pchamp = { n = "CHAMP", hp = 116000, bije = 3.2, exp = 0, zl = { 0, 0 }, r = 1.2, wys = 5.4, pas = 7, prog = 99, hoj = 0, od = 30, go = 60, re = 0, odr = 0, panc = 20, zyw = 25, kol = { ST, KA, MA, PAP } },
	l4pslug = { n = "SLUGGER", hp = 250, exp = 47, zl = { 12, 18 }, r = .9, wys = 2.6, pas = 3.6, prog = 11, hoj = 1, od = 20, go = 36, re = .35, odr = .35, zyw = 10, glos = { "g_slina", .5, 1.5 }, kol = { PAL.l4pluna, PAL.l4plunac, MA } },
}
Bo.STANY = { "l4pkomb", "l4ppad", "l4ptram", "l4pboin", "l4ppilk", "l4psmec", "l4pklot", "l4pslin", "l4pbalo", "l4pflak", "l4pckop", "l4pcsko", "l4pcwbi", "l4pcchw", "l4pcodb", "l4pccia", "l4pcdmu", "l4pcgon", "l4pcnic", "l4pbox", "l4pgard", "l4phak" }
local u32 = function(k) return R.u32(R.hx(k)) end
local TK, KOPN = .95, { 1, 2, 2 } -- kombinacja: kiedy Champ staje do kopniaka i ile razy kopie
local TJ, LOTT, RLAD = 2.4, 1.42, 3 -- trampolina: jeden skok, kiedy ląduje, jak szeroko
local TP, PODAN = .85, { 4, 5, 6 } -- piłka: czas podania i ile podań
local TS, KS, DS = 1, { 4, 4, 5 }, 7.6 -- wieża: czas na jeden fikołek, ile ich jest, długość wieży
local TPAS = 3.2 -- kłótnia: kiedy pęka pas
local function boisko(w, x, y) return (x - w.dx) ^ 2 + (y - w.dy) ^ 2 < 225 end

-- ---------- ruch ----------
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, idz, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.idz, N.nowyStan, N.sila, N.los, N.sypnij
	local Z = W.nar(N)
	local w2, dojdzie, dalej, odpocznij = Z.w2, Z.dojdzie, Z.dalej, Z.odpocznij
	local PYL = { MA, PAL.unikj, PAP }
	local A = {}
	Bo.G, Bo.kot, Bo.Be, Bo.sila, Bo.sypnij = G, kot, Be, sila, sypnij
	-- ---------- Champ ----------
	local function cs(c, s) if c and c.stan ~= s then nowyStan(c, s) end end
	local function bieg(c, X, Y, v, dt, stan) local x, y = X - c.x, Y - c.y local e = sqrt(x * x + y * y) if e < .35 then return false end cs(c, stan or "idzie") c.rot = G.kat(x, y) idz(c, x, y, min(v, e / dt), dt) c.stan = stan or "idzie" return true end
	local function patrzyC(c, x, y, ile) obrot(c, G.kat(x - c.x, y - c.y), ile) end
	-- po drugiej stronie kotka niż Puff
	local function zaKotem(w, r) local a = G.kat(kot.x - w.x, kot.y - w.y) return dojdzie(kot.x, kot.y, w2(kot.x, kot.y, a, r)) end
	local function tik(w, dt, dx, dy, d, fa)
		local c = w.l4c
		if c and not table.find(G.wrogowie, c) then c = nil end
		if c and c.l4h then
			-- Champ bez życia: albo padł razem z bossem, albo boss poszedł spać i odwołał brata (wtedy ma znów pełne życie)
			if c.hp <= 0 then if w.hp <= c.l4h and w.hp < w.mhp * .5 then w.hp = 0 G.smierc(w) return end c = nil
			elseif c.hp < c.l4h and c.stan ~= "l4pcnic" then w.hp = max(0, w.hp - c.l4h + c.hp) w.pasek = 4 if w.hp <= 0 then G.smierc(w) return end end
		end
		if not c then c = N.przywolaj(w, 1, "l4pchamp") w.l4c = c if not c then return end c.x, c.y = dojdzie(w.x, w.y, w.x - 4, w.y + .5) c.rot = 45 end
		c.mhp, c.hp, c.l4h, c.dx, c.dy, c.pasek = w.mhp, w.hp, w.hp, w.dx, w.dy, 0
		if c.stun or c.lod then return end
		if w.stan == "stoi" or w.stan == "idzie" then
			c.z = 0 local X, Y = zaKotem(w, 3.6)
			if (X - c.x) ^ 2 + (Y - c.y) ^ 2 < 2 or not bieg(c, X, Y, 6.4, dt) then cs(c, "stoi") patrzyC(c, kot.x, kot.y, 400 * dt) end
		elseif w.stan == "ryczy" or w.stan == "oglusz" then c.z = 0 cs(c, w.stan) end
	end
	-- zwykły atak: Puff nadyma się i odpycha brzuchem, a po drugiej stronie Champ czeka z półobrotem
	function A.l4pkomb(w, dt, dx, dy, d, fa, p)
		local c = w.l4c if not c then return end
		if w.t < .3 then obrot(w, G.cel(w, dx, dy), 500 * dt) if d > 2.8 then local u, v = G.kier(w.rot) G.rusz(w, u * 11 * dt, v * 11 * dt) end end
		local function brzuch() Be.strefa(w.x, w.y, 3.7, .55, sila(w, 20, 25), w, function(X, Y) G.dzwiek("g_pop", 1.3, .55) G.dzwiek("g_babelki", .7, .7) G.wstrzas(5) Be.ciag(X, Y, 7, -17, .3, w) sypnij(X, Y, 2.4, 18, PYL, 9) end) end
		if w.t >= .3 and not p.b1 then p.b1 = true G.dzwiek("g_wdech", 1, .8) brzuch() end
		if fa > 2 and w.t >= 1.85 and not p.b2 then p.b2 = true G.dzwiek("g_wdech", 1, .9) brzuch() end
		c.z = 0
		if w.t < TK then local X, Y = zaKotem(w, 3.4) if not bieg(c, X, Y, 15, dt) then cs(c, "stoi") patrzyC(c, kot.x, kot.y, 900 * dt) end return end
		local i = p.k or 0
		if i < KOPN[fa] and w.t >= TK + i * .85 then
			p.k = i + 1 c.rot = G.kat(kot.x + G.zx(w, .2) - c.x, kot.y + G.zy(w, .2) - c.y) nowyStan(c, "l4pckop") local e = min(2.2, max(0, sqrt((kot.x - c.x) ^ 2 + (kot.y - c.y) ^ 2) - 2)) local x, y = dojdzie(c.x, c.y, w2(c.x, c.y, c.rot, e)) c.x, c.y = x, y
			Be.stozek(c.x, c.y, c.rot, 100, 4.7, .58, sila(w, 24, 29), w, function(X, Y) G.dzwiek("g_wiatr", .8, 1.6) G.dzwiek("uderzenie", .9, .9) G.wstrzas(3) sypnij(X, Y, 2, 10, { PAP, KA }, 9) end)
		end
		if w.t > TK + KOPN[fa] * .85 + .15 then odpocznij(w) end
	end
	-- TRAMPOLINA: Champ skacze po leżącym bracie; ląduje tam, dokąd pokazują buty Puffa. Gdy po lądowaniu brzuch świeci, można na niego wskoczyć i spaść Champowi na głowę
	function A.l4ppad(w, dt, dx, dy, d, fa, p)
		local c = w.l4c if not c then return end
		if not p.g then p.g = true G.dzwiek("g_wdech", .9, .7) end
		if w.t > .3 and not p.b then p.b = true G.dzwiek("cialo", 1.2, .7) G.wstrzas(4) sypnij(w.x, w.y, 2.4, 14, PYL, 6) end
		patrzyC(c, w.x, w.y, 600 * dt) if w.t > .6 then p.k = 0 dalej(w, "l4ptram") end
	end
	function A.l4ptram(w, dt, dx, dy, d, fa, p)
		local c = w.l4c if not c then return end
		local t = w.t
		if not p.j then p.j = true p.x0, p.y0, p.X = c.x, c.y, nil cs(c, "l4pcsko") c.rot = G.kat(w.x - c.x, w.y - c.y) G.dzwiek("zryw", .7, 1.2) end
		if t < .8 then obrot(w, G.cel(w, dx, dy), 300 * dt) p.od = max(3.2, min(12, d)) end
		if t < .4 then local e = t / .4 c.x, c.y, c.z = p.x0 + (w.x - p.x0) * e, p.y0 + (w.y - p.y0) * e, sin(e * pi) * 3 + e
		elseif t < .54 then c.x, c.y, c.z = w.x, w.y, .7 if not p.s then p.s = true G.dzwiek("g_pop", 1.3, .45) end
		elseif t < LOTT then
			if p.s then p.s = nil G.dzwiek("g_babelki", 1, 1.5) G.dzwiek("rzut", .9, .8) sypnij(w.x, w.y, 2, 10, PYL, 8) end
			if t >= .8 and not p.X then p.X, p.Y = dojdzie(w.x, w.y, w2(w.x, w.y, w.rot, p.od)) Be.strefa(p.X, p.Y, RLAD, LOTT - t, sila(w, 28, 34), w, function(X, Y) G.dzwiek("wielkie", 1, 1.1) G.wstrzas(6) sypnij(X, Y, 2, 18, PYL, 9) if fa > 1 then Be.fala(X, Y, 1, fa > 2 and 9 or 7, 8.5, sila(w, 17, 21), w, { kolor = u32(MA) }) end end) end
			local e = (t - .54) / (LOTT - .54) cs(c, e < .55 and "l4pcsko" or "l4pcwbi") c.z = .7 + sin(e * pi) * 8
			if p.X then local q = max(0, (t - .8) / (LOTT - .8)) c.x, c.y = w.x + (p.X - w.x) * q, w.y + (p.Y - w.y) * q c.rot = w.rot end
		else
			c.z, c.x, c.y = 0, p.X, p.Y cs(c, "l4pcchw")
			if t < TJ - .1 and d < w.r + 1.5 then dalej(w, "l4pboin") return end
			if t > TJ then p.k += 1 p.j = nil if p.k < (fa > 2 and 4 or 3) then dalej(w, "l4ptram") else cs(c, "stoi") odpocznij(w, .4) end end
		end
	end
	-- kotek wybity z brzucha leci prosto na głowę Champa (swój lot każdy gracz liczy u siebie, Bo.krok)
	function A.l4pboin(w, dt, dx, dy, d, fa, p)
		local c = w.l4c if not c then return end
		if w.t > .72 then G.dzwiek("g_patelnia", 1.2, .8) G.dzwiek("cialo", 1.2, .8) G.wstrzas(8) sypnij(c.x, c.y, 1.6, 24, { PAL.blyskj, PAP, KA }, 9) nowyStan(c, "oglusz") Z.ogl(w, 4) end
	end
	-- PIŁKA: bracia podają ją sobie nad kotkiem, sypią się z niej zarodniki; na koniec ścinają prosto w niego
	function A.l4ppilk(w, dt, dx, dy, d, fa, p)
		local c = w.l4c if not c then return end
		c.z = 0
		if not p.g then p.g = true p.a, p.k = G.kat(w.x - kot.x, w.y - kot.y), 0 G.dzwiek("g_smiechM", .8, 1.3) end
		local n, u = PODAN[fa], w.t - .75
		-- cały czas trzymają kotka pośrodku
		p.a += 14 * dt
		local X, Y = dojdzie(kot.x, kot.y, w2(kot.x, kot.y, p.a, 6.6)) local x, y = X - w.x, Y - w.y local e = sqrt(x * x + y * y)
		local v = u < 0 and 15 or 6.5
		if e > .3 then G.rusz(w, x / e * min(v, e / dt) * dt, y / e * min(v, e / dt) * dt) end obrot(w, G.kat(dx, dy), 700 * dt)
		if c.stan == "l4pcodb" and c.t < .3 then patrzyC(c, kot.x, kot.y, 900 * dt) else X, Y = dojdzie(kot.x, kot.y, w2(kot.x, kot.y, p.a + 180, 6.6)) if not bieg(c, X, Y, v, dt) then cs(c, "stoi") end patrzyC(c, kot.x, kot.y, 900 * dt) end
		if u >= p.k * TP and p.k < n then
			local od, cel = p.k % 2 == 0 and w or c, p.k % 2 == 0 and c or w p.k += 1
			if od == c then nowyStan(c, "l4pcodb") end G.dzwiek("g_pop", 1, .8 + p.k * .06) G.dzwiek("rzut", .7, 1)
			local ox, oy, cx, cy = od.x, od.y, cel.x, cel.y
			Z.poc({ typ = "l4ppyk", x = ox, y = oy, z = 4, X0 = ox, Y0 = oy, X = cx, Y = cy, dl = TP })
			for i = 1, 3 do local q = i * .25 local X, Y = ox + (cx - ox) * q + los(-.5, .5), oy + (cy - oy) * q + los(-.5, .5) Be.strefa(X, Y, 1.75, q * TP + .5, sila(w, 17, 21), w, function(X, Y) G.dzwiek("g_babelki", .5, 1.3) sypnij(X, Y, 1.2, 7, PYL, 6) end, u32(MA)) end
		elseif p.k >= n and u >= n * TP then p.kto = n % 2 == 0 and w or c dalej(w, "l4psmec") end
	end
	function A.l4psmec(w, dt, dx, dy, d, fa, p)
		local c = w.l4c if not c then return end
		local o = p.kto
		if not p.s then p.s = true if o == c then nowyStan(c, "l4pcodb") else cs(c, "stoi") end p.X, p.Y = kot.x + G.zx(w, .35), kot.y + G.zy(w, .35)
			Be.strefa(p.X, p.Y, 3.6, .8, sila(w, 27, 33), w, function(X, Y) G.dzwiek("g_pop", 1.4, .5) G.wstrzas(6) sypnij(X, Y, 2.6, 30, PYL, 10) Be.kaluza(X, Y, 2.6, 4, { dmg = sila(w, 3, 4), ef = "jad", kolor = u32(MA), moc = w.mo }) for i = 0, 4 + fa do local u, v = G.kier(i * 360 / (5 + fa) + 10) Z.poc({ typ = "l4pzar", x = X + u * 2, y = Y + v * 2, z = .7, vx = u * 9, vy = v * 9, dl = .9, r = .8, dmg = sila(w, 15, 19), kto = w }) end end)
		end
		if w.t > .42 and not p.l then p.l = true G.dzwiek("wielkie", .9, 1.3) Z.poc({ typ = "l4ppyk", x = o.x, y = o.y, z = 5, X0 = o.x, Y0 = o.y, X = p.X, Y = p.Y, dl = .38 }) end
		if w.t > 1.5 then odpocznij(w, .2) end
	end
	-- KŁÓTNIA o pas: ciągną go każdy w swoją stronę, aż pęknie. Do tej chwili nikt nie pilnuje kotka
	function A.l4pklot(w, dt, dx, dy, d, fa, p)
		local c = w.l4c if not c then return end
		if not p.g then p.g = true p.x, p.y = dojdzie(w.x, w.y, (w.x + c.x) / 2, (w.y + c.y) / 2) if (p.x - w.x) ^ 2 + (p.y - w.y) ^ 2 < 4 then p.x, p.y = w.x + 2.6, w.y end end
		c.z = 0
		if w.t < .7 then
			local x, y = p.x - w.x, p.y - w.y local e = sqrt(x * x + y * y) if e > 3 then G.rusz(w, x / e * 9 * dt, y / e * 9 * dt) elseif e < 2.6 then G.rusz(w, -x / max(e, .1) * 6 * dt, -y / max(e, .1) * 6 * dt) end obrot(w, G.kat(x, y), 700 * dt)
			local X, Y = p.x * 2 - w.x, p.y * 2 - w.y if not bieg(c, X, Y, 14, dt) then cs(c, "stoi") end return
		end
		if w.t < TPAS then
			cs(c, "l4pccia") w.rot = G.kat(c.x - w.x, c.y - w.y) c.rot = w.rot + 180
			-- raz jeden, raz drugi przeciąga
			local u, v = G.kier(w.rot) local s = sin(w.t * 5) * 1.3 * dt G.rusz(w, u * s, v * s) G.rusz(c, u * s, v * s)
			local i = floor(w.t / .42) if i ~= p.i then p.i = i G.dzwiek(i % 2 == 0 and "g_miech" or "szmata", .7, .8 + i * .05) if i % 3 == 0 then G.dzwiek("g_smiechM", .7, 1.6) end end
			return
		end
		if not p.pek then
			p.pek = true local X, Y = (w.x + c.x) / 2, (w.y + c.y) / 2 G.dzwiek("g_trzask", 1.3, .8) G.dzwiek("rzmetal", 1, 1.1) G.wstrzas(7) sypnij(X, Y, 1.6, 30, { ZL, PAL.blyskj, MA }, 11)
			Be.fala(X, Y, .6, 11, 10, sila(w, 20, 25), w, { kolor = u32(ZL) }) if fa > 2 then for i = 0, 7 do local u, v = G.kier(i * 45 + w.rot + 22) Z.poc({ typ = "l4ppas", x = X + u, y = Y + v, z = 1, vx = u * 10, vy = v * 10, dl = 1.2, r = .8, dmg = sila(w, 16, 20), kto = w }) end end
			nowyStan(c, "oglusz")
		end
		local e = w.t - TPAS if e < .3 then local u, v = G.kier(w.rot) G.rusz(w, -u * 9 * dt, -v * 9 * dt) G.rusz(c, u * 9 * dt, v * 9 * dt) end
		if e > 1.3 then odpocznij(w, .1) end
	end
	-- WIEŻA: stają jeden na drugim i fikają naprzód jak sprężyna: kto upadł na górze, zostaje na dole
	function A.l4pslin(w, dt, dx, dy, d, fa, p)
		local c = w.l4c if not c then return end
		if not p.g then p.g, p.k = true, -1 G.dzwiek("g_smiechM", .9, 1) w.x, w.y = c.x + (w.x - c.x), c.y + (w.y - c.y) sypnij(c.x, c.y, 1, 8, PYL, 6) end
		cs(c, "l4pcnic") c.x, c.y, c.z = w.x, w.y, 0
		local u = w.t - .45 if u < 0 then obrot(w, G.cel(w, dx, dy), 500 * dt) return end
		local k = floor(u / TS) local q = u - k * TS
		if k >= KS[fa] then c.x, c.y = dojdzie(w.x, w.y, w2(w.x, w.y, w.rot + 90, 2.6)) nowyStan(c, "oglusz") G.dzwiek("cialo", 1, .7) Z.ogl(w, 1.7) return end
		if k ~= p.k then
			p.k, p.pad = k, nil local a = G.kat(dx + G.zx(w, .3), dy + G.zy(w, .3))
			if Z.brzeg(w.x, w.y, a, DS + 1) < DS or not boisko(w, w2(w.x, w.y, a, DS - 1)) then a = G.kat(w.dx - w.x, w.dy - w.y) end
			p.n = a G.dzwiek("g_drzewo", .8, 1.1)
			Be.pas(w.x, w.y, a, DS + .8, 1.75, .8, sila(w, 26, 32), w, function(X, Y) G.dzwiek("wielkie", 1, .9) G.dzwiek("cialo", 1, .8) G.wstrzas(7) for i = 1, 4 do local x, y = w2(X, Y, a, i * 2) sypnij(x, y, 1.2, 6, PYL, 8) end end)
		end
		if q > .28 then w.rot = p.n end
		if q > .96 and not p.pad and k < KS[fa] - 1 then p.pad = true w.x, w.y = dojdzie(w.x, w.y, w2(w.x, w.y, p.n, DS)) w.rot = p.n end
	end
	-- BALON: Champ wyciąga bratu korek, Puff lata z sykiem po całym ringu, aż zostanie z niego dywanik; Champ musi go nadmuchać
	function A.l4pbalo(w, dt, dx, dy, d, fa, p)
		local c = w.l4c if not c then return end
		c.z = 0
		if not p.g then
			p.g = true G.dzwiek("g_pop", 1.2, 1.5) G.dzwiek("g_syk", 1.2, 1.2) G.dzwiek("g_piskK", .9, .9)
			-- trasa: przez kotka, na drugą stronę ringu i jeszcze raz przez kotka, zakosami
			local x, y, a, s, a0 = w.x, w.y, G.cel(w, dx, dy), los(0, 1) < .5 and -1 or 1, G.kat(kot.x - w.dx, kot.y - w.dy) p.l = { { x, y } }
			local cel, j = { { kot.x, kot.y }, { w2(w.dx, w.dy, a0 + s * 140, 10) }, { kot.x, kot.y }, { w2(w.dx, w.dy, a0 - s * 110, 11) }, { w.dx, w.dy } }, 1
			for i = 1, 32 do
				local X, Y = cel[j][1] - x, cel[j][2] - y if X * X + Y * Y < 5 and j < #cel then j += 1 X, Y = cel[j][1] - x, cel[j][2] - y end
				a += math.clamp((G.kat(X, Y) - a + 180) % 360 - 180, -34, 34) + s * 17 * sin(i * .8) * (i > 4 and 1 or 0)
				X, Y = w2(x, y, a, 1.35) if G.wysokie(X, Y) then a = G.kat(w.dx - x, w.dy - y) X, Y = w2(x, y, a, 1.35) end
				x, y = X, Y p.l[#p.l + 1] = { x, y } Be.strefa(x, y, 1.5, .85 + i * .085, sila(w, 24, 29), w, function(X, Y) sypnij(X, Y, .8, 3, PYL, 6) end, i % 2 == 0 and u32(MA) or nil)
			end
		end
		cs(c, "l4pcgon")
		local u = (w.t - .85) / .085
		if u < 0 then obrot(w, G.kat(p.l[2][1] - w.x, p.l[2][2] - w.y), 700 * dt) w.z = min(1, w.t * 1.4) patrzyC(c, w.x, w.y, 900 * dt) return end
		local i = floor(u) local a, b = p.l[i + 1], p.l[i + 2]
		if floor(u / 4) ~= p.sy then p.sy = floor(u / 4) G.dzwiek("g_syk", .9, .9 + p.sy * .12) end
		if not b then w.z = 0 G.dzwiek("g_pop", .8, .5) G.dzwiek("szmata", 1, .8) sypnij(w.x, w.y, 1.6, 12, PYL, 6) dalej(w, "l4pflak") return end
		local e = u - i w.x, w.y = a[1] + (b[1] - a[1]) * e, a[2] + (b[2] - a[2]) * e w.z = 1 + sin(u * .7) * .5 obrot(w, G.kat(b[1] - a[1], b[2] - a[2]), 1200 * dt)
		-- brat biegnie za nim z rękami w górze
		bieg(c, w.x, w.y, 8, dt, "l4pcgon")
	end
	function A.l4pflak(w, dt, dx, dy, d, fa, p)
		local c = w.l4c if not c then return end
		if not p.dm then if (c.x - w.x) ^ 2 + (c.y - w.y) ^ 2 < 7 or not bieg(c, w.x, w.y, 9, dt, "l4pcgon") or w.t > 2.2 then p.dm = true w.t = max(w.t, 1.2) end return end
		cs(c, "l4pcdmu") patrzyC(c, w.x, w.y, 900 * dt)
		if w.t > 1.6 then local i = floor((w.t - 1.6) / .5) if i ~= p.i and i < 5 then p.i = i G.dzwiek("g_wdech", 1, .8 + i * .15) G.dzwiek("g_babelki", .6, .7 + i * .15) end end
		if w.t > 3.9 and not p.b then p.b = true Be.strefa(w.x, w.y, 4.2, .6, sila(w, 20, 25), w, function(X, Y) G.dzwiek("g_pop", 1.4, .5) G.wstrzas(6) Be.ciag(X, Y, 7, -15, .3, w) sypnij(X, Y, 2.6, 24, PYL, 10) end) end
		if w.t > 4.7 then cs(c, "stoi") odpocznij(w, .1) end
	end
	Bo.RU.l4ppuff = Z.boss({
		A = A, v = 4.4, stop = 4, ob = 280, tik = tik, krok = function(w) G.dzwiek("g_kroki", .4, 1.1) end,
		nie = { oglusz = true, l4ppad = true, l4ptram = true, l4pboin = true, l4pslin = true, l4pbalo = true, l4pflak = true, l4psmec = true, l4pklot = true },
		po = { [2] = "l4pslin", [3] = "l4pbalo" }, ryk = function(w) G.dzwiek("g_smiechM", 1.1, 1.1) G.dzwiek("g_dzwon", .8, 1.3) end,
		L = { { "l4pkomb", 0, 13, 6 }, { "l4ppad", 0, 40, 9, 1, 24, 6 }, { "l4ppilk", 0, 40, 5, 1, 17, 3 }, { "l4pklot", 0, 40, 5, 1, 26, 13 }, { "l4pslin", 0, 40, 6, 2, 15 }, { "l4pbalo", 0, 40, 7, 3, 20 } },
	})
	function Bo.RU.l4pchamp(w, dt) w.t += dt if not w.pan or w.pan.hp <= 0 or w.pan.umar then Z.usun(w) end end
	-- SLUGGER: lewy, prawy; trafiony chowa się za rękawicami i oddaje hakiem z dołu
	function Bo.RU.l4pslug(w, dt, dx, dy, d, gon)
		w.t += dt w.tar = w.stan == "l4pgard" or nil
		if w.stan == "l4pbox" then
			if not w.bum then
				w.bum = true w.rot = G.kat(dx + G.zx(w, .25), dy + G.zy(w, .25))
				for i = -1, 1, 2 do local x, y = w2(w.x, w.y, w.rot + 90, i * .5) Be.pas(x, y, w.rot, 5, .7, i < 0 and .5 or .95, sila(w, 15, 19), w, function() G.dzwiek("uderzenie", .7, 1.4) end) end
			end
			if w.t > 1.35 then w.bum = nil nowyStan(w, "stoi") w.odp = los(.6, 1.2) end
		elseif w.stan == "l4pgard" then
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.t > 1 then w.bum = nil nowyStan(w, "l4phak") end
		elseif w.stan == "l4phak" then
			if not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 55, 3.8, .5, sila(w, 20, 25), w, function() G.dzwiek("uderzenie", .9, 1) G.dzwiek("zryw", .5, 1.4) end) end
			if w.t > .5 and w.t < .62 then local x, y = G.kier(w.rot) G.rusz(w, x * 9 * dt, y * 9 * dt) end
			if w.t > 1.1 then w.bum = nil nowyStan(w, "stoi") w.odp = los(.7, 1.3) end
		else
			if not gon then w.l4h = w.hp return true end
			w.odp = max(0, (w.odp or los(.2, .8)) - dt) obrot(w, G.cel(w, dx, dy), 320 * dt)
			if w.l4h and w.hp < w.l4h - w.mhp * .3 and d < 5 then w.l4h = w.hp w.bum = nil nowyStan(w, "l4pgard") G.dzwiek("rzskora", .6, 1.3) return end
			if not w.l4h then w.l4h = w.hp end
			if d < 4.6 and w.odp <= 0 then w.bum = nil nowyStan(w, "l4pbox") return end
			if d > 2.8 then w.stan = "idzie" gonKota(w, dx, dy, 4.6, dt) else w.stan = "stoi" end
		end
	end
end

-- ---------- który obrazek ----------
local function rysP(duszek, r, an, f) return duszek(`l4ppuff{an}{r}{f}`, Bo.puff, r * 22.5, an, f) end
local function rysC(duszek, r, an, f) return duszek(`l4pchamp{an}{r}{f}`, Bo.champ, r * 22.5, an, f) end
function Bo.nic() local o = R.model(0, 1) o:m(0, 0, 0, .4, .4, .4, INK) return R.duszek(o, { prog = 0 }) end
function Bo.rysuj(w, duszek, czas, r)
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	local s4 = floor(czas * 4) % 4
	if w.typ == "l4pslug" then
		local f = st == "idzie" and 4 + floor(w.faza) % 4 or st == "l4pbox" and (t < .4 and 8 or t < .72 and 9 or t < .86 and 8 or t < 1.15 and 10 or 0) or st == "l4pgard" and 11 or st == "l4phak" and (t < .46 and 8 or t < .9 and 12 or 0) or floor(czas * 4 + w.x) % 4
		return duszek(`l4pslug{r}{f}`, Bo.slug, r * 22.5, f)
	end
	if w.typ == "l4pchamp" then
		if w.hp <= 0 or st == "l4pcnic" then return duszek("l4pnic", Bo.nic) end
		if st == "idzie" then return rysC(duszek, r, "idzie", floor(czas * 11) % 4) elseif st == "l4pcgon" then return rysC(duszek, r, "goni", floor(czas * 12) % 4)
		elseif st == "l4pckop" then return rysC(duszek, r, "kop", t < .46 and 0 or t < .7 and 1 + min(3, floor((t - .46) / .06)) or 5)
		elseif st == "l4pcsko" then return rysC(duszek, r, "salto", floor(t * 11) % 4) elseif st == "l4pcwbi" then return rysC(duszek, r, "wbija", 0)
		elseif st == "l4pcchw" then return t < .16 and rysC(duszek, r, "lad", 0) or rysC(duszek, r, "chwieje", floor(t * 6) % 2)
		elseif st == "l4pcodb" then local o = w.pan and w.pan.stan == "l4psmec" and .42 or .12 return rysC(duszek, r, "odbija", t < o and 0 or 1)
		elseif st == "l4pccia" then return rysC(duszek, r, "ciagnie", floor(t * 5) % 2) elseif st == "l4pcdmu" then return rysC(duszek, r, "dmucha", floor(t * 4) % 2)
		elseif st == "ryczy" then return rysC(duszek, r, "ryczy", floor(czas * 6) % 4) elseif st == "oglusz" then return rysC(duszek, r, "oglusz", floor(czas * 5) % 2) end
		return rysC(duszek, r, "stoi", floor(czas * 6) % 4)
	end
	if st == "scena" then return rysP(duszek, r, w.an or "stoi", w.fr or s4)
	elseif st == "idzie" then return rysP(duszek, r, "idzie", floor(czas * 9) % 4)
	elseif st == "l4pkomb" then local b = t < .3 and "idzie" or (t < .85 or fa > 2 and t > 1.85 and t < 2.4) and "wdech" or (t < 1.15 or fa > 2 and t >= 2.4 and t < 2.7) and "brzuch" or "stoi" return rysP(duszek, r, b, b == "wdech" and min(2, floor((t > 1.8 and t - 1.85 or t - .3) / .18)) or b == "brzuch" and 0 or b == "idzie" and floor(t * 16) % 4 or s4)
	elseif st == "l4ppad" then return t < .3 and rysP(duszek, r, "gapi", 0) or rysP(duszek, r, "lezy", t < .42 and 1 or 0)
	elseif st == "l4ptram" then return rysP(duszek, r, "lezy", t < .4 and 0 or t < .54 and 1 or t < .72 and 2 or t < LOTT and 0 or t < TJ - .1 and 3 + floor(t * 9) % 2 or 0)
	elseif st == "l4pboin" then return rysP(duszek, r, "lezy", t < .08 and 1 or t < .3 and 2 or 0)
	elseif st == "l4ppilk" then local u = t - .75 local k = floor(u / TP) return u > 0 and k % 2 == 0 and u - k * TP < .3 and rysP(duszek, r, "odbija", 1) or u > 0 and k % 2 == 1 and u - k * TP > .55 and rysP(duszek, r, "odbija", 0) or rysP(duszek, r, t < .75 and "idzie" or "stoi", floor(czas * 9) % 4)
	elseif st == "l4psmec" then if PODAN[fa] % 2 == 0 then return rysP(duszek, r, "odbija", t < .42 and 0 or 1) end return rysP(duszek, r, "ryczy", s4)
	elseif st == "l4pklot" then return t < .7 and rysP(duszek, r, "idzie", floor(czas * 11) % 4) or t < TPAS and rysP(duszek, r, "ciagnie", floor(t * 5 + 1) % 2) or rysP(duszek, r, "oglusz", floor(t * 5) % 2)
	elseif st == "l4pslin" then
		local u = t - .45 if u < 0 then return duszek(`l4pwie{r}30`, Bo.wieza, r * 22.5, 3, 0) end
		local k = floor(u / TS) local q = u - k * TS local dol = k % 2
		local i = k == 0 and q < .28 and 3 or q < .06 and 0 or q < .14 and 1 or q < .24 and 2 or q < .5 and 3 or q < .64 and 4 or q < .76 and 5 or 6
		return duszek(`l4pwie{r}{i}{dol}`, Bo.wieza, r * 22.5, i, dol)
	elseif st == "l4pbalo" then return t < .85 and rysP(duszek, r, "wdech", 2) or rysP(duszek, r, "leci", min(3, floor((t - .85) / .64)) * 2 + floor(t * 11) % 2)
	elseif st == "l4pflak" then return t < 2.1 and rysP(duszek, r, "flak", floor(t * 4) % 2) or rysP(duszek, r, "rosnie", min(3, floor((t - 2.1) / .5)))
	elseif st == "ryczy" then return rysP(duszek, r, "ryczy", floor(czas * 8) % 4)
	elseif st == "oglusz" then return rysP(duszek, r, "oglusz", floor(t * 5) % 2) end
	return rysP(duszek, r, "stoi", s4)
end
-- ---------- u każdego gracza: lot z brzucha, pas i Champ w scenkach ----------
local pat = W.patrz("l4ppuff")
local ja, CH -- mój lot: { x0, y0, X, Y, t }; Champ w tej chwili
local function wolny() if ja then ja = nil local k = Bo.kot if k.scena and k.scena.l4p then k.scena, k.zz = nil, 0 end end end
function Bo.czysc() Bo.w, Bo.sc, CH = nil, nil, nil wolny() end
function Bo.krok(wrogowie, G, dt)
	local s = pat(wrogowie) local w, kot = s.w, Bo.kot
	Bo.w = w CH = nil for _, v in wrogowie do if v.typ == "l4pchamp" and v.hp > 0 then CH = v end end
	if not w or w.stan ~= "scena" then Bo.sc = nil end
	if s.nowy and w and w.hp > 0 then
		if s.st == "l4ppad" then W.baner("TRAMPOLINE!", "hop on the glowing belly", PAL.l4blask)
		elseif s.st == "l4pklot" then W.baner("WHOSE BELT IS IT?", "hit them while they argue", PAL.zloto)
		elseif s.st == "l4pbalo" then W.baner("PFFFFFFT!", nil, PAL.unikj)
		elseif s.st == "l4pboin" and CH and kot.hp > 0 and not kot.scena and (kot.x - w.x) ^ 2 + (kot.y - w.y) ^ 2 < (w.r + 1.9) ^ 2 then
			ja = { x0 = kot.x, y0 = kot.y, X = CH.x, Y = CH.y, t = 0 } kot.scena, kot.anim, kot.t = { v = 0, l4p = true }, "stoi", 0
			G.dzwiek("g_pop", 1.4, .5) G.dzwiek("g_babelki", 1, 1.6) Bo.sypnij(w.x, w.y, 2, 14, { PAL.l4blask, PAP, PAL.unikj }, 9) W.baner("BOING!", nil, PAL.l4blask)
		end
	end
	if not ja then return end
	if kot.hp <= 0 or kot.scena and not kot.scena.l4p then wolny() return end
	ja.t += dt local e = min(1, ja.t / .74)
	kot.x, kot.y, kot.zz, kot.niet = ja.x0 + (ja.X - ja.x0) * e, ja.y0 + (ja.Y - ja.y0) * e, sin(e * pi) * 5.4 + e * 2.4, max(kot.niet, .2)
	if e >= 1 then local x, y = G.wolne(ja.X + .8, ja.Y - 1.8) wolny() kot.x, kot.y, kot.niet = x, y, .8 end
end
function Bo.duszki(dodaj, duszek, czas)
	local q = Bo.sc
	if q then dodaj(rysC(duszek, floor(q.rot / 22.5 + .5) % 16, q.an, q.fr or 0), { x = q.x, y = q.y }, q.z or 0) end
	local w = Bo.w
	if not w or w.hp <= 0 then return end
	-- pas rozciągnięty między braćmi
	if w.stan == "l4pklot" and w.t > .7 and w.t < TPAS and CH then
		local n = 9 for i = 1, n - 1 do local e = i / n local sr = i == 4 or i == 5 if i ~= 5 then local x, y = w.x + (CH.x - w.x) * (.14 + e * .72), w.y + (CH.y - w.y) * (.14 + e * .72) local f = i == 4 and 2 + floor(czas * 8) % 2 or i % 2 if sr then x, y = w.x + (CH.x - w.x) * .5, w.y + (CH.y - w.y) * .5 end dodaj(duszek("bel4ppas" .. f, Bo.POC.l4ppas, f), { x = x, y = y }, 1.7 + sin(czas * 22 + i) * .12) end end
	end
end
-- strzałka od butów Puffa: tam wybije brata; świecący brzuch: tam można wskoczyć
function Bo.podloga(ekran, O)
	local w = Bo.w
	if not w or w.hp <= 0 or w.stan ~= "l4ptram" then return end
	if w.t < .85 then
		local u, v = Bo.G.kier(w.rot) local c = O.c(PAP)
		for i = 0, 4 do local X, Y = ekran(w.x + u * (3 + i * 1.1), w.y + v * (3 + i * 1.1)) O.krag(X, Y, .2 + (floor(w.t * 14) % 5 == i and .16 or 0), 1, c) end
		for q = -1, 1, 2 do for i = 1, 2 do local X, Y = ekran(w.x + u * (7.9 - i * .55) - v * q * i * .55, w.y + v * (7.9 - i * .55) + u * q * i * .55) O.krag(X, Y, .24, 1, c) end end
	elseif w.t > LOTT and w.t < TJ - .1 then
		local X, Y = ekran(w.x, w.y) local e = (w.t * 2.6) % 1 O.krag(X, Y, 2.4 + e * 1.4, 0, O.c(BL)) O.krag(X, Y, 2.4 + (e + .5) % 1 * 1.4, 0, O.c(PAP))
	end
end
Bo.POCISKI = { "l4ppyk", "l4pzar", "l4ppas" }
function Bo.pocisk(p)
	if p.typ == "l4ppyk" then p.fr = function(q) return floor(q.t * 14) % 8 end elseif p.typ == "l4ppas" then p.fr = function(q) return floor(q.t * 12) % 4 end else p.fr = function(q) return floor(q.t * 12) % 2 end end
end

-- ---------- wejście na arenę ----------
-- gong; Puff wtacza się na ring, kładzie się i patrzy w górę: brat spada mu z nieba na brzuch, odbija się saltem i ląduje obok
Bo.SCENKA = { dl = 5, im = 3.1, f = function(w, t, N)
	local G = N.G
	local X, Y = w.dx + 2, w.dy - .4
	w.stan, w.rot, w.z, w.ukr = "scena", 45, 0, nil
	local sc = { x = w.dx - 3, y = w.dy + 1.2, z = 0, rot = 45, an = "ryczy", fr = floor(t * 6) % 4 }
	if N.raz("gong") then G.dzwiek("g_dzwon", 1.2, 1.3) end
	if t < 1 then w.x, w.y = X + (1 - t) * 6, Y - (1 - t) * 3 w.rot = 292 w.an, w.fr = "idzie", floor(t * 11) % 4 if N.raz("kr" .. floor(t * 4)) then G.dzwiek("g_kroki", .7, .9) G.wstrzas(2) end sc = nil
	elseif t < 1.5 then w.x, w.y = X, Y w.an, w.fr = "gapi", 0 sc = nil if N.raz("lec") then G.dzwiek("g_wiatr", .8, 1.3) end
	else
		w.x, w.y = X, Y
		if t < 2 then w.an, w.fr = "lezy", 0 local e = (t - 1.5) / .5 sc.x, sc.y, sc.z, sc.an, sc.fr = X, Y, 12 - 11.2 * e * e, "wbija", 0 if N.raz("kladz") then G.dzwiek("cialo", 1, .8) end
		elseif t < 2.12 then w.an, w.fr = "lezy", 1 sc.x, sc.y, sc.z, sc.an, sc.fr = X, Y, .6, "lad", 0 if N.raz("bum") then G.dzwiek("g_pop", 1.4, .45) G.wstrzas(7) N.pyl(X, Y, 2.4, 22, { MA, PAP, KR }, 9) end
		elseif t < 2.9 then w.an, w.fr = "lezy", t < 2.3 and 2 or 0 local e = (t - 2.12) / .78 sc.x, sc.y, sc.z, sc.an, sc.fr = X + (sc.x - X) * e, Y + (sc.y - Y) * e, .6 + sin(e * pi) * 5, "salto", floor(t * 13) % 4 if N.raz("boing") then G.dzwiek("g_babelki", 1, 1.6) end
		elseif t < 3.1 then sc.an, sc.fr = "lad", 0 w.an, w.fr = "stoi", 0 if N.raz("lad") then G.dzwiek("wielkie", .9, 1.2) G.wstrzas(4) N.pyl(sc.x, sc.y, 1.4, 12, { PAP, KA }, 7) end
		else w.an, w.fr = "ryczy", floor(t * 8) % 4 if N.raz("ryk") then G.dzwiek("g_smiechM", 1.2, 1.1) G.dzwiek("g_dzwon", 1, 1.5) G.wstrzas(5) G.krag(w.x - 2, w.y, 8, .7) end end
	end
	Bo.sc = t < 4.95 and sc or nil
end }
-- ---------- pokonani ----------
-- zderzają się głowami, Puff pada na plecy, Champ odbija się od niego i zostaje na brzuchu; ktoś z trybun rzuca biały ręcznik
Bo.PADA = { dl = 5.2, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y, w.ukr = "scena", 45, 0, w.sx, w.sy, nil
	local X, Y = w.sx, w.sy local sc = { x = X - 3.4, y = Y + 1.4, z = 0, rot = 45, an = "chwieje", fr = floor(t * 6) % 2 }
	if t < 1 then w.an, w.fr = "oglusz", floor(t * 6) % 2 local e = t * t sc.x, sc.y = X - 3.4 + 1.8 * e, Y + 1.4 - .7 * e sc.rot = 112
	elseif t < 1.35 then w.an, w.fr = "oglusz", 1 sc.x, sc.y = X - 1.6 - (t - 1) * 3, Y + .7 if N.raz("bonk") then G.dzwiek("g_patelnia", 1.3, .7) G.wstrzas(6) N.pyl(X - .8, Y + .4, 1, 18, { PAL.blyskj, PAP }, 9) end
	else
		w.an, w.fr = "lezy", 4 if N.raz("bec") then G.dzwiek("cialo", 1.2, .6) G.wstrzas(5) N.pyl(X, Y, 2.4, 16, { MA, KR }, 7) end
		if t < 2.1 then local e = (t - 1.35) / .75 sc.x, sc.y, sc.z, sc.an, sc.fr = X - 2.6 * (1 - e), Y + .7 * (1 - e), sin(e * pi) * 4 + e * 1.1, "salto", floor(t * 11) % 4
		elseif t < 2.8 then local e = (t - 2.1) / .7 w.fr = e < .2 and 1 or 2 sc.rot, sc.x, sc.y, sc.z, sc.an, sc.fr = 135, X, Y, 1.1 + sin(e * pi) * 2.2, "lezy", floor(t * 8) % 2 if N.raz("boing") then G.dzwiek("g_pop", 1.2, .5) G.dzwiek("g_babelki", .9, 1.4) end
		else sc.rot, sc.x, sc.y, sc.z, sc.an, sc.fr = 135, X, Y, 1.1, "lezy", floor(t * 1.5) % 2 if N.raz("bec2") then G.dzwiek("g_pop", .8, .6) end end
	end
	if t > 2.9 and N.raz("recz") then G.dzwiek("rzut", .7, 1.2) table.insert(G.poc(), { wy = true, typ = "l4precz", x = X + 7, y = Y - 5, z = 4, X0 = X + 7, Y0 = Y - 5, X = X - .9, Y = Y + .9, t = 0, dl = .8, fr = function(q) return floor(q.t * 12) % 4 end, po = function(x, y) G.dzwiek("szmata", 1, 1.1) table.insert(G.poc(), { wy = true, typ = "l4precz", x = X - .2, y = Y - .2, z = 2.9, t = 0, dl = 8, stoi = true, fr = function() return 4 end }) end }) end
	if t > 3.8 and N.raz("gong") then G.dzwiek("g_dzwon", 1.1, 1.2) end
	-- po scenie Champ zostaje na brzuchu brata
	if t > 4.9 then sc = nil if N.raz("zost") then table.insert(G.poc(), { wy = true, typ = "l4plez", x = X, y = Y, z = 1.1, t = 0, dl = 7, stoi = true, fr = function(q) return floor(q.t * 1.5) % 2 end }) end end
	Bo.sc = sc
end }
Bo.POC.l4plez = function(f) return Bo.champ(135, "lezy", f) end
return Bo
