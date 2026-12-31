--!native
--!optimize 2
-- Boss pierwszego poziomu grzybowego wąwozu: THE GLOWMOTH DUCHESS, ćma w granatowej sukni balowej. Trzepocze pyłem z każdego skrzydła osobno, prosi do tańca po świecących śladach i nie umie się oprzeć lampom: rozgrzana osmala jej skrzydła.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Lasp)
local Bo = { T = {}, RU = {}, POC = {} }
local kr, reka = W.kr, W.reka
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local LU, LC, SU, SD, SJ, BL = PAL.l4pluna, PAL.l4plunac, PAL.l4psuk, PAL.l4psukc, PAL.l4psukj, PAL.l4blask -- skrzydła, suknia, blask
local FU, ZL = PAL.l4trz, PAL.zloto
local g = W.g

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- skrzydło ćmy księżycowej (na zewnątrz +x, w górę +z): brzeg, pole, oko i ogonek; osm = osmalone
local function skrzydlo(w, q, dol, osm)
	local C, D, K = osm and PAL.kmurc or LU, osm and INK or LC, osm and INK or PAL.l4mag
	if not dol then
		w:m(q * 5, 0, -1, 9, .8, 6.6, C) w:m(q * 8, 0, 2.6, 6, .8, 5.4, C) w:m(q * 3, 0, 3.6, 4, .8, 3, C) w:m(q * 6.2, -.1, 7.4, 10, 1, 1.1, K) w:m(q * 1.6, -.1, 5.8, 3.4, 1, 1.4, K) w:m(q * 11.2, -.1, 2, 1, 1, 6, K) w:m(q * 9.6, -.1, -.6, 1.2, 1, 3, D)
		w:m(q * 6.6, -.5, 1.4, 4, .4, 4, D) w:m(q * 6.6, -.7, 2, 2.8, .4, 2.8, osm and PAL.ogienc or ZL) w:m(q * 6.6, -.9, 2.5, 1.8, .4, 1.8, INK) if not osm then w:m(q * 6.2, -1.1, 3.4, .7, .3, .7, BL) end
		if osm then w:m(q * 9.4, -.5, 5.2, 2, .6, 2, INK) w:m(q * 4, -.5, -.6, 1.6, .6, 1.6, INK) end
	else
		w:m(q * 3.6, 0, -5, 6.4, .8, 6, C) w:m(q * 5, 0, -7, 4.4, .8, 3, C) w:m(q * 5.4, 0, -10, 2.2, .8, 3.6, C) w:m(q * 6, 0, -12.4, 1.6, .8, 3, D) w:m(q * 6.8, -.1, -5, .8, 1, 5, K)
		w:m(q * 4.2, -.5, -4.4, 2.6, .4, 2.6, D) w:m(q * 4.2, -.7, -3.8, 1.4, .4, 1.4, INK)
	end
end
local function poza(an, f)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	-- z = zawis, pr = pochylenie, tu = obrót sukni i ciała, wl, wp = skrzydło lewe i prawe do tyłu (0 rozłożone na boki, 70 złożone), wg = uniesienie, us, oc (0 otwarte, 1 zmrużone, 2 krzyżyki, 3 wielkie, 4 z rozkoszą)
	local P = { z = 5 + s4 * .4, pr = 4, tu = 0, no = 0, gt = -10, gb = 0, us = .2, oc = 0, wl = 24 + s4 * 12, wp = 24 + s4 * 12, wg = 0, r = { 60, 24, 90 }, l = { 20, 44, 40 }, ma = true, roz = 1 }
	if an == "idzie" then P.pr = 14 P.no = s4 * 3 P.wl, P.wp = 30 + s4 * 20, 30 + s4 * 20 P.roz = 1.04
	elseif an == "trzepot" then -- 0 lewe w tył, 1 lewe w przód, 2 prawe w tył, 3 prawe w przód
		local le = f < 2 P.ma = false P.oc = 1 P.us = .8 P.pr = -4 P.tu = le and (f == 0 and -16 or 18) or (f == 2 and 16 or -18) P.wl, P.wp = 30, 30 if le then P.wl = f == 0 and 66 or -52 P.l = { 90, 40, 10 } else P.wp = f == 2 and 66 or -52 P.r = { 90, 40, 10 } end
	elseif an == "wiruje" then P.tu = f * 45 P.roz = 1.22 P.ma = false P.r, P.l = { 170, 14, 0 }, { 90, 60, 0 } P.oc = 4 P.us = .5 P.wl, P.wp = 50, 50 P.z = 5.6
	elseif an == "zaprasza" then P.pr = 16 + s4 * 4 P.l = { 88, 6, 6 } P.r = { 30, 60, 60 } P.oc = 4 P.gb = 12 P.us = .4 P.roz = 1.1 P.ma = false P.wl, P.wp = 58, 58
	elseif an == "leci" then P.pr = 32 P.gt = -26 P.z = 7 P.wl, P.wp = f % 2 == 0 and 10 or 56, f % 2 == 0 and 10 or 56 P.oc = 3 P.us = .9 P.r, P.l = { 120, 10, 0 }, { 120, 10, 0 } P.ma = false P.roz = .9
	elseif an == "gasi" then P.oc = 1 P.us = .9 P.pr = 14 P.ma = false P.r = { 110 + s4 * 40, 0, 20 } P.l = { 110 - s4 * 40, 0, 20 } P.wl, P.wp = 40 + s4 * 20, 40 - s4 * 20
	elseif an == "ryczy" then P.us = 1.3 P.oc = 3 P.pr = -10 P.r, P.l = { 120, 56 + s4 * 8, 10 }, { 120, 56 - s4 * 8, 10 } P.wl, P.wp = -8 + s4 * 20, -8 + s4 * 20 P.z = 6.4 + abs(s4) P.ma = false P.roz = 1.12
	elseif an == "oglusz" then P.z = 2.6 P.oc = 2 P.us = .7 P.no = f == 0 and 9 or -9 P.gb = f == 0 and -16 or 16 P.wl, P.wp = 74, 74 P.wg = -24 P.r, P.l = { 10, 30, 0 }, { 10, 30, 0 } P.ma = false P.osm = true P.roz = .96 end
	return P
end
-- fa 3 = skrzydła już nadpalone, suknia w strzępach
function Bo.ksiezna(rot, an, f, fa)
	local o = R.model(rot, 2.2)
	local P = poza(an, f)
	local b = o:at(0, 0, P.z * .1, P.tu, 1, P.pr, P.no)
	-- skrzydła
	for q = -1, 1, 2 do
		local wa = q > 0 and P.wp or P.wl local osm = P.osm or fa > 2
		skrzydlo(b:at(q * .16, .2, .94, -q * wa, 1, 0, q * P.wg), q, false, P.osm) skrzydlo(b:at(q * .14, .26, .8, -q * (wa + 8), 1, 0, q * P.wg * .6), q, true, osm)
	end
	-- suknia: dzwon z granatowego pyłu, gwiazdki i świecąca falbana
	local r = P.roz
	kr(b, 0, 0, -4.6, 12.4 * r, 1.4, BL) kr(b, 0, 0, -3.8, 12 * r, 1.8, SU) kr(b, 0, 0, -2, 10.6 * r, 1.8, SD) kr(b, 0, 0, -.2, 9 * r, 1.7, SU) kr(b, 0, 0, 1.5, 7.2, 1.6, SD) kr(b, 0, 0, 3.1, 5.4, 1.4, SU)
	for i = 0, 7 do local a = i * pi / 4 + .2 local x, y = cos(a), sin(a) b:m(x * 6 * r, y * 6 * r, -3.2, 1.6, 1.6, 1.2, SJ) b:m(x * 5.4 * r, y * 5.4 * r, -1.4 + i % 2, .9, .9, .9, i % 2 == 0 and BL or PAP) b:m(x * 4.6 * r, y * 4.6 * r, .4, .7, .7, .7, PAP) if fa > 2 and i % 3 == 0 then b:m(x * 6.2 * r, y * 6.2 * r, -4.7, 1.6, 1.6, 2, INK) end end
	-- gorset, puszysty kołnierz, kolia
	kr(b, 0, 0, 4.4, 5, 2.4, SU, 4.2) b:m(0, -2.2, 4.4, 1.6, .5, 2.6, SJ) for i = 0, 1 do b:m(0, -2.6, 4.8 + i * 1.1, .6, .3, .6, PAP) end kr(b, 0, 0, 6.6, 7.4, 1.7, PAP, 5.6) for i = 0, 7 do local a = i * pi / 4 b:m(cos(a) * 3.4, sin(a) * 2.6, 6.2 + i % 2 * .7, 1.8, 1.8, 1.8, i % 2 == 0 and FU or PAP) end b:m(0, -3.2, 5.8, 1, .6, 1, BL)
	-- długie białe rękawiczki; w prawej maska na patyku
	for q = -1, 1, 2 do local v = q > 0 and P.r or P.l local d = reka(b, q, .32, -.04, .66, v[1], v[2], v[3], 2.6, 2.8, 1.7, FU, PAP) d:m(0, 0, .2, 2.1, 2.1, .7, BL) d:m(0, 0, -1.4, 1.8, 1.8, 1.6, PAP) if q > 0 and P.ma then local m = d:at(0, 0, -.1, 0, 1, 100) m:m(0, 0, -.4, .5, .5, 6, ZL) m:m(0, -.2, 5, 6, .7, 2.6, ZL) for e = -1, 1, 2 do m:m(e * 1.5, -.6, 5.6, 1.5, .4, 1.1, INK) m:m(e * 2.8, 0, 7, 1, .6, 1.6, BL) end m:m(0, 0, 7.4, 1, .6, 2, PAL.l4mag) end end
	-- głowa: puchata, wielkie oczy, pierzaste czułki i diadem
	local h = b:at(0, -.06, .82, -P.tu * .3, 1, P.gt, P.gb)
	kr(h, 0, 0, 0, 6.8, 5, FU, 6) kr(h, 0, .2, 4.4, 5.4, 1.2, PAP, 5) for q = -1, 1, 2 do h:m(q * 3.2, -.4, .2, 1.4, 2.6, 2.4, PAP) h:m(q * 2.2, -2.9, .9, 1.2, .5, .8, PAL.l4blaskf) end
	h:m(0, -3.1, .3 - P.us * .2, 1.4, .5, .5 + P.us * 1.2, P.us > .3 and INK or PAL.l4mag) if P.us > .3 then h:m(0, -3.3, .3 - P.us * .3, 1.6, .4, .4, PAL.l4mag) end
	for q = -1, 1, 2 do
		local x, y = q * 1.7, -3
		if P.oc == 2 then for i = -1, 1, 2 do h:at(x * .1, y * .1 - .02, .3, 0, 1, 0, i * 45):m(0, 0, -1.3, .6, .4, 2.6, INK) end
		elseif P.oc == 4 then for i = -1, 1, 2 do h:at((x + i * .6) * .1, y * .1 - .02, .3, 0, 1, 0, i * 40):m(0, 0, -.8, .6, .4, 1.7, INK) end
		else local e = P.oc == 3 and 3.2 or 2.8 h:m(x, y, 1.6, e, .7, P.oc == 1 and 1.7 or e, INK) h:m(x - q * .4, y - .4, P.oc == 1 and 2 or 2.7, 1.1, .4, P.oc == 1 and .8 or 1.2, BL) h:m(x + q * .6, y - .4, 1.9, .5, .3, .5, PAP) h:at(x * .1 + q * .12, y * .1 - .02, P.oc == 1 and .36 or .5, 0, 1, 0, q * (P.oc == 1 and 24 or -16)):m(0, 0, 0, 2.2, .5, .5, INK) end
		-- czułek jak pióro
		local c = h:at(q * .12, -.1, .54, 0, 1, 24, q * (P.osm and 74 or 34)) for i = 0, 4 do c:m(q * i * .3, 0, i * 1.5, .7, .7, 1.7, P.osm and INK or ZL) c:m(q * i * .3, 0, i * 1.5 + .3, 3.4 - i * .5, .5, .8, P.osm and PAL.kmurc or LC) end
	end
	kr(h, 0, -.2, 5.4, 4.6, .6, ZL) for i = -1, 1 do h:m(i * 1.5, -2.3, 5.7, .8, .6, i == 0 and 2.2 or 1.3, ZL) end h:m(0, -2.7, 6.6, .9, .4, .9, BL)
	if an == "oglusz" then for i = 0, 3 do local a = i * pi / 2 + f * .7 h:m(cos(a) * 6, sin(a) * 5.6 - 1, 7 + i % 2, 1.4, 1.4, 1.4, i % 2 == 0 and PAL.blyskj or PAP) end for q = -1, 1, 2 do b:m(q * (4 + f), 5, 12 + f * 1.6, 1.8, 1.8, 1.8, PAL.kanalj) b:m(q * (5 - f), 5.6, 15 + f, 1.2, 1.2, 1.2, PAL.kanalj) end end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- pokonana: 0, 1 oszołomiona; 2-5 suknia rozwiała się w pył: mała ćma w pantalonach z serduszkami frunie do lampy (6 = siedzi zadowolona)
function Bo.padl(rot, f)
	if f < 2 then return Bo.ksiezna(rot, "oglusz", f, 3) end
	local o = R.model(rot, 2.2)
	local m = ({ -30, 20, 50, 20 })[f - 1] or 64
	local b = o:at(0, 0, f > 5 and .2 or .5, 0, 1, f > 5 and -10 or 14)
	for q = -1, 1, 2 do local w = b:at(q * .1, .16, .44, -q * m) w:m(q * 2.8, 0, -1, 5, .7, 4.4, LU) w:m(q * 3, 0, 3.2, 5, .8, .7, PAL.l4mag) w:m(q * 3.2, -.4, .2, 1.6, .4, 1.6, INK) b:m(q * 1.1, 0, -1.4, 1.7, 2.6, 2.6, PAP) b:m(q * 1.1, -1.4, -.6, .7, .4, .7, PAL.unik) b:m(q * 1.1, -.4, -2, 1, 1.4, .8, FU) b:m(q * 2.2, -.8, 2.2, .9, 2.6, .9, FU) end
	kr(b, 0, 0, 1, 3.6, 3, FU) kr(b, 0, 0, 3.6, 4.6, 1.2, PAP)
	local h = b:at(0, -.04, .46, 0, 1, -8) kr(h, 0, 0, 0, 5.4, 4.2, FU) for q = -1, 1, 2 do if f > 5 then h:m(q * 1.3, -2.6, 1.8, 1.6, .5, .6, INK) else h:m(q * 1.3, -2.6, 1.1, 2.1, .6, 2.3, INK) h:m(q * 1.1, -3, 2, .8, .3, .9, BL) end local c = h:at(q * .1, -.08, .4, 0, 1, 20, q * 34) c:m(0, 0, 0, .5, .5, 3.6, ZL) c:m(0, 0, 1.6, 1.8, .5, .7, LC) end h:m(0, -2.8, .5, 1.2, .4, .5, INK)
	return R.duszek(o, { prog = .7, hatch = true })
end
-- CONGA CATERPILLAR: gąsienica lokaj w muszce, każdy człon tańczy osobno. f 0-3 stoi, 4-7 pełznie, 8 zebrana w harmonijkę, 9 wystrzelona, 10 pluje, 11 je lampę
function Bo.gas(rot, f)
	local o = R.model(rot, 1.75)
	local s4 = function(i) return sin((f % 4 + i) / 4 * 2 * pi) end
	local pe, ha, wy = f > 3 and f < 8, f == 8, f == 9
	local krok = ha and 1.9 or wy and 6 or 3.1
	for i = 4, 1, -1 do
		local y = (ha and -2 or wy and -9 or -3) + i * krok local z = ha and i % 2 * 2.6 + (4 - i) * .4 or pe and (s4(i) + 1) * 1.6 or abs(s4(i)) * .5
		local r = ({ 5, 5, 4.6, 3.6 })[i] kr(o, 0, y, z + .6, r, 3.6, i % 2 == 0 and PAL.l4pgas or PAL.l4pgasc) kr(o, 0, y, z + 4, r * .6, .5, PAL.l4blask) for q = -1, 1, 2 do o:m(q * 1.6, y - .3, z, 1, 1.2, 1, INK) end
		if i == 4 then o:m(0, y + 1.8, z + 3, .8, 1.8, .8, PAL.l4mag) end
	end
	local h = o:at(0, (ha and -.2 or wy and -.86 or -.32), ha and .34 or pe and (s4(0) + 1) * .12 + .08 or .12, 0, 1, f == 10 and -18 or wy and 8 or -8)
	kr(h, 0, 0, 0, 5.6, 4.8, PAL.l4pgas) h:m(0, -2.8, -.4, 1, .8, 1, PAL.l4mag) for q = -1, 1, 2 do h:m(q * 1.4, -2.9, -.7, 1.8, .6, 1.6, PAL.l4mag) h:m(q * 1.4, -2.6, 2, 2, .6, 2.2, INK) h:m(q * 1.4, -2.9, 2.2, 1.4, .4, 1.6, PAP) h:m(q * 1.2, -3.1, 2.5, .7, .3, .9, INK) h:m(q * 2.6, -1.4, 1.2, .5, 1.2, .9, PAL.l4blaskf) h:at(q * .12, -.06, .46, 0, 1, 0, q * 26):m(0, 0, 0, .6, .6, 2.4, INK) h:at(q * .12, -.06, .46, 0, 1, 0, q * 26):m(0, 0, 2.2, 1.2, 1.2, 1.2, PAL.l4blask) end
	h:m(0, -2.9, (f == 10 or f == 11) and .4 or 1, 1.6, .5, (f == 10 or f == 11) and 1.3 or .5, INK) kr(h, 0, .2, 4.8, 3, 1.6, INK) kr(h, 0, .2, 4.6, 4.4, .5, INK) kr(h, 0, .2, 5, 3.1, .5, PAL.l4mag)
	return R.duszek(o, { prog = .6, hatch = true })
end
-- lampa: grzyb z kapeluszem jak klosz. st 0 zgaszona, 1 zapalona, 2 gorąca, 3 rozżarzona do białości
function Bo.lampa(st, f)
	local o = R.model(45, 2)
	local s = f % 2
	kr(o, 0, 0, 0, 4, 1, PAL.l4turc) kr(o, 0, 0, .8, 2, 6.4, FU) kr(o, 0, 0, 3, 3, .8, PAP)
	local K = ({ [0] = PAL.l4kap, PAL.l4mag, PAL.unik, PAL.blyskj })[st]
	kr(o, 0, 0, 6, 6.4, .8, st > 0 and PAL.blyskj or PAL.fioletc) kr(o, 0, 0, 6.6, 7.8, 1.4, K) kr(o, 0, 0, 8, 6.2, 1.4, K) kr(o, 0, 0, 9.3, 3.6, 1, st > 2 and PAP or K)
	for i = 0, 4 do local a = i * 1.26 + .4 o:m(cos(a) * 3.2, sin(a) * 3.2, 7.4, 1.3, 1.3, 1, st > 1 and PAL.blyskj or st == 1 and PAL.l4blaskf or PAL.fiolet) end
	if st > 0 then for i = 0, 5 do local a = i * pi / 3 + s * .5 o:m(cos(a) * (5 + s), sin(a) * (5 + s), 4.4 + i % 2, .8 + st * .2, .8 + st * .2, .8 + st * .2, st > 1 and PAL.swiatlo or PAL.blyskj) end end
	if st > 1 then for q = -1, 1, 2 do o:m(q * 1.6, 0, 11 + s * 1.2, .9, .9, st, PAL.kanalj) end end
	return R.duszek(o, { prog = .6, hatch = true })
end
-- ---------- obrazki tego, co lata ----------
function Bo.POC.l4ppyl(f) local o = R.model(45, 1.7 + f % 2 * .25) local k = f > 1 and PAL.l4blaskf or BL kr(o, 0, 0, 0, 3.4, 2.4, k) o:m(0, 0, .6, 1.4, 1.4, 2.4, PAP) for i = 0, 2 do local a = i * 2.1 + f o:m(cos(a) * 2.6, sin(a) * 2.6, 1.4, .8, .8, .8, k) end return R.duszek(o, { prog = .3 }) end
function Bo.POC.l4plisc(f) local o = R.model(f * 45, 1.7) o:m(0, 0, .4, 1.8, 4, .7, PAL.l4pgasc) o:m(0, 0, 1, .5, 4.6, .4, PAL.l4pgas) o:m(1, .4, .4, 1, 2, .6, PAL.l4pgas) return R.duszek(o, { prog = .4 }) end
-- ---------- liczby ----------
Bo.T = {
	l4pcma = { n = "THE GLOWMOTH DUCHESS", hp = 70000, bije = 2.9, exp = 150, zl = { 205, 270 }, r = 1.7, wys = 6.6, pas = 9, prog = 32, hoj = 5, od = 30, odr = .02, panc = 20, zyw = 25, boss = true, kol = { LU, SU, BL, PAP } },
	l4plampa = { n = "LAMPSHROOM", hp = 400000, exp = 0, zl = { 0, 0 }, r = 1.1, wys = 3, pas = 4, prog = 99, hoj = 0, od = 0, go = 0, re = 0, odr = 0, kol = { PAL.l4mag, PAL.blyskj, PAP } },
	l4pgasien = { n = "CONGA CATERPILLAR", hp = 200, exp = 44, zl = { 11, 17 }, r = .85, wys = 2, pas = 3, prog = 9, hoj = 1, od = 20, go = 36, re = .35, odr = .5, zyw = 10, glos = { "szmata", .5, 1.6 }, kol = { PAL.l4pgas, PAL.l4pgasc, BL } },
}
Bo.STANY = { "l4pskrz", "l4plamp", "l4pszuka", "l4pcel", "l4plot", "l4pgasi", "l4psukn", "l4pkrok", "l4ptren", "l4pswie", "l4pharm", "l4pplu", "l4pje" }
local u32 = function(k) return R.u32(R.hx(k)) end
local ILAMP, RLAMP, GOR, SZUKA = 5, 9.4, 1.9, 12 -- ile lamp, jak daleko, po ilu sekundach lampa parzy, ile trwa cała zabawa
local KROK, KN = { 1.2, 1.05, .9 }, { 5, 6, 7 } -- taniec: czas na krok i ile kroków
local function gdzieL(w, i) local a = math.rad((floor(w.faza) % 8) * 45 + i * 360 / ILAMP) return w.dx + sin(a) * RLAMP, w.dy - cos(a) * RLAMP end

-- ---------- ruch ----------
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, idz, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.idz, N.nowyStan, N.sila, N.los, N.sypnij
	local Z = W.nar(N)
	local w2, dojdzie, dalej, odpocznij = Z.w2, Z.dojdzie, Z.dalej, Z.odpocznij
	local PYL, DYM = { BL, PAL.l4blaskf, PAP }, { PAL.kanalj, PAL.kmurc, PAL.swiatlo }
	local A = {}
	Bo.G, Bo.kot, Bo.Be, Bo.sila, Bo.sypnij = G, kot, Be, sila, sypnij
	-- zwykły atak: podmuch pyłu z lewego skrzydła, potem z prawego; pośrodku jest wąska przerwa, od drugiej fazy dmuchają w nią oba naraz
	function A.l4pskrz(w, dt, dx, dy, d, fa, p)
		if w.t < .22 then obrot(w, G.cel(w, dx, dy), 460 * dt) return end
		if not p.a then p.a = G.kat(dx + G.zx(w, .3), dy + G.zy(w, .3)) p.q = los(0, 1) < .5 and -1 or 1 p.i = 0 w.wl = p.q end
		w.rot = p.a
		local l = fa > 1 and { { .22, p.q }, { .6, -p.q }, { 1.05, 0 } } or { { .22, p.q }, { .66, -p.q } }
		local q = l[p.i + 1]
		if q and w.t >= q[1] then
			p.i += 1 local b = p.a + q[2] * 37
			Be.stozek(w.x, w.y, b, q[2] == 0 and 18 or 29, q[2] == 0 and 11 or 8.8, .5, sila(w, q[2] == 0 and 26 or 21, q[2] == 0 and 32 or 26), w, function()
				G.dzwiek("g_skrzydelka", 1, .6) G.dzwiek("g_wiatr", .5, 1.6) for i = 1, 5 do local x, y = w2(w.x, w.y, b + los(-22, 22), i * 1.7) sypnij(x, y, .8, 4, PYL, 6) end
				if fa > 2 then local x, y = w2(w.x, w.y, b, 5.4) Be.kaluza(x, y, 1.7, 2.6, { dmg = sila(w, 6, 8), ef = "jad", kolor = u32(PAL.l4blaskf), moc = w.mo }) end
			end)
		end
		if w.t > l[#l][1] + .85 then odpocznij(w, .25) end
	end
	-- LAMPY: wokół wyrastają grzyby. Uderzony zapala się i grzeje, a ona musi do niego lecieć; zdąży, to go zgasi, nie zdąży, to osmali sobie skrzydła
	local function lampy(w) return Z.slugi(w, "l4plampa") end
	local function koniec(w, ile) for _, v in lampy(w) do sypnij(v.x, v.y, 1, 8, PYL, 6) Z.usun(v) end if ile then odpocznij(w, ile) end end
	function A.l4plamp(w, dt, dx, dy, d, fa, p)
		if not p.g then p.g = true w.faza = g:NextInteger(0, 7) p.i, p.zeg, p.pal = 0, 0, 0 G.dzwiek("g_babelki", .9, 1.3) end
		while p.i < ILAMP and w.t > .2 + p.i * .12 do
			local x, y = gdzieL(w, p.i) p.i += 1 local v = N.przywolaj(w, 1, "l4plampa")
			if v then v.x, v.y, v.dx, v.dy = x, y, x, y sypnij(x, y, 1, 10, PYL, 6) G.dzwiek("g_pop", .6, .7 + p.i * .1) end
		end
		if w.t > 1.2 then
			if fa > 1 then for i = 1, fa - 1 do local v = N.przywolaj(w, 1, "l4pgasien") if v then v.x, v.y = dojdzie(w.dx, w.dy, w2(w.dx, w.dy, los(0, 360), 12)) sypnij(v.x, v.y, .8, 8, PYL, 5) end end end
			dalej(w, "l4pszuka")
		end
	end
	function A.l4pszuka(w, dt, dx, dy, d, fa, p)
		p.zeg += dt obrot(w, G.cel(w, dx, dy), 200 * dt)
		-- krąży wolno po sali
		local a = w.t * .9 + (p.pal or 0) local X, Y = w.dx + sin(a) * 2.6 - w.x, w.dy - cos(a) * 2.6 - w.y local e = sqrt(X * X + Y * Y) if e > .3 then G.rusz(w, X / e * 4 * dt, Y / e * 4 * dt) end
		-- najjaśniejsza, czyli ta, która pali się najdłużej
		local naj for _, v in lampy(w) do if v.stan == "l4pswie" and (not naj or v.t > naj.t) then naj = v end end
		if naj and w.t > .12 then
			p.l = naj p.X, p.Y = naj.x, naj.y p.a = G.kat(naj.x - w.x, naj.y - w.y) p.dl = max(.5, sqrt((naj.x - w.x) ^ 2 + (naj.y - w.y) ^ 2)) G.dzwiek("g_wdech", 1, 1.3)
			Be.pas(w.x, w.y, p.a, p.dl, 1.4, .62, sila(w, 24, 30), w) dalej(w, "l4pcel") return
		end
		if p.zeg > SZUKA or #lampy(w) == 0 then koniec(w, 1) return end
		if floor(w.t / 1.15) ~= (p.rz or 0) then
			p.rz = floor(w.t / 1.15) local b = G.kat(dx + G.zx(w, .3), dy + G.zy(w, .3)) G.dzwiek("g_skrzydelka", .7, 1)
			for i = -1, 1 do local u, v = G.kier(b + i * 20) Z.poc({ typ = "l4ppyl", x = w.x + u * 1.4, y = w.y + v * 1.4, z = .8, vx = u * 9, vy = v * 9, dl = 1.5, r = .85, dmg = sila(w, 14, 18), kto = w }) end
		end
	end
	function A.l4pcel(w, dt, dx, dy, d, fa, p) p.zeg += dt obrot(w, p.a, 800 * dt) if w.t > .62 then p.x0, p.y0 = w.x, w.y dalej(w, "l4plot") G.dzwiek("zryw", 1, 1.1) end end
	function A.l4plot(w, dt, dx, dy, d, fa, p)
		p.zeg += dt local e = min(1, w.t / (p.dl / 26)) w.rot = p.a w.x, w.y, w.z = p.x0 + (p.X - p.x0) * e * .92, p.y0 + (p.Y - p.y0) * e * .92, sin(e * pi) * .8
		if e >= 1 then
			w.z = 0 local v = p.l
			if v.hp > 0 and v.stan == "l4pswie" and v.t > GOR then
				-- gorąca! skrzydła dymią
				G.dzwiek("ogien", 1.2, 1) G.dzwiek("g_syk", 1.1, .8) G.dzwiek("g_piskK", 1.1, .8) G.wstrzas(7) sypnij(w.x, w.y, 2, 28, DYM, 9) koniec(w) Z.ogl(w, 4) return
			end
			dalej(w, "l4pgasi")
		end
	end
	function A.l4pgasi(w, dt, dx, dy, d, fa, p)
		p.zeg += dt
		if not w.bum then w.bum = true Be.strefa(p.X, p.Y, 3.2, .6, sila(w, 20, 25), w, function(X, Y) G.dzwiek("g_wiatr", .7, 1.4) G.dzwiek("szmata", .7, 1.3) sypnij(X, Y, 1.8, 14, PYL, 7) if p.l.hp > 0 then nowyStan(p.l, "stoi") end end) end
		if w.t > .95 then p.pal += 1 p.rz = nil dalej(w, "l4pszuka") end
	end
	-- SUKNIA: wiruje, a suknia pęka na sześć klinów: najpierw co drugi, potem pozostałe
	function A.l4psukn(w, dt, dx, dy, d, fa, p)
		if not p.a then p.a = G.cel(w, dx, dy) + los(-15, 15) p.i = 0 G.dzwiek("g_skrzypce", .8, 1.3) end
		w.rot = (w.rot + 60 * dt) % 360
		local T, C = ({ .85, .72, .6 })[fa], ({ .75, .66, .56 })[fa] local n = fa + 1
		if p.i < n and w.t > .35 + p.i * T then
			p.i += 1 local s = p.i % 2 G.dzwiek("g_skrzydelka", .7, .8 + p.i * .15)
			for i = 0, 2 do Be.stozek(w.x, w.y, p.a + (i * 2 + s) * 60, 30, 11, C, sila(w, 24, 30), w, i == 0 and function() G.dzwiek("rozpad", .7, 1.5) G.dzwiek("g_wiatr", .6, 1.8) G.wstrzas(4) for j = 0, 8 do local x, y = w2(w.x, w.y, p.a + (j % 3 * 2 + s) * 60 + los(-20, 20), 2 + j) sypnij(x, y, .7, 3, PYL, 7) end end or nil, { od = 1 }) end
		end
		if w.t > .35 + (n - 1) * T + C + .3 then odpocznij(w, .4) end
	end
	-- TANIEC: na podłodze zapalają się ślady, trzeba stać na nich w rytm (liczy to u siebie każdy gracz, Bo.krok); bezbłędny taniec wprawia ją w zachwyt
	function A.l4pkrok(w, dt, dx, dy, d, fa, p)
		w.rot = (w.rot + 90 * dt) % 360
		if floor(w.t / (KROK[fa] / 2)) ~= p.b then p.b = floor(w.t / (KROK[fa] / 2)) G.dzwiek("g_skrzypce", p.b % 2 == 0 and .6 or .35, ({ 1, 1.26, 1.26, 1.5 })[p.b % 4 + 1]) end
		if w.t > .9 + KROK[fa] * KN[fa] + .25 then if Bo.tan and Bo.tan.zle == 0 then G.dzwiek("g_smiechK", 1, 1.3) sypnij(w.x, w.y, 2, 24, { PAL.unik, PAP, PAL.unikj }, 8) Z.ogl(w, 2.8) else odpocznij(w, .4) end end
	end
	-- TREN: okrąża kotka coraz ciaśniejszą spiralą, a pył z trenu sukni wybucha za nią po kolei
	function A.l4ptren(w, dt, dx, dy, d, fa, p)
		if not p.g then p.g = true p.a = G.kat(-dx, -dy) p.r = max(6.5, min(9, d)) p.X, p.Y = kot.x, kot.y p.q = los(0, 1) < .5 and -1 or 1 p.i = 0 p.x0, p.y0 = w.x, w.y G.dzwiek("g_smiechK", .8, 1.2) end
		local D, OB = 2.5, fa > 2 and 760 or 620
		if w.t < .4 then local e = w.t / .4 local x, y = w2(p.X, p.Y, p.a, p.r) w.x, w.y = p.x0 + (x - p.x0) * e, p.y0 + (y - p.y0) * e obrot(w, p.a + p.q * 90, 900 * dt) return end
		local e = min(1, (w.t - .4) / D)
		if e < 1 then
			local x, y = w2(p.X, p.Y, p.a + p.q * OB * e, p.r * (1 - e) + .6) w.rot = G.kat(x - w.x, y - w.y) w.x, w.y = G.wolne(x, y) w.z = .8
			if w.t - .4 > p.i * .125 then p.i += 1 Be.strefa(x, y, 1.45, .85, sila(w, 20, 25), w, function(X, Y) G.dzwiek("g_pop", .5, 1.4) sypnij(X, Y, 1, 5, PYL, 7) end, u32(PAL.l4mag)) end
		else w.z = 0 if w.t > .4 + D + .9 then odpocznij(w, .4) end end
	end
	Bo.RU.l4pcma = Z.boss({
		A = A, v = 5, stop = 5, ob = 260, krok = function(w) G.dzwiek("g_skrzydelka", .35, .8) end, nie = { oglusz = true, l4plamp = true, l4pszuka = true, l4pcel = true, l4plot = true, l4pgasi = true, l4ptren = true },
		sprz = function(w) for _, v in lampy(w) do Z.usun(v) end end,
		po = { [2] = "l4ptren", [3] = "l4plamp" }, ryk = function(w) G.dzwiek("g_upior", 1, 1.5) end,
		L = { { "l4pskrz", 0, 11, 6 }, { "l4plamp", 0, 40, 9, 1, 26, 6 }, { "l4psukn", 0, 11, 5, 1, 9, 1 }, { "l4pkrok", 0, 40, 5, 1, 21, 9 }, { "l4ptren", 0, 40, 6, 2, 12 } },
	})
	-- lampa: uderzona zapala się; życia nie traci
	function Bo.RU.l4plampa(w, dt)
		w.t += dt w.x, w.y = w.dx, w.dy
		if w.pan and w.pan.hp <= 0 then Z.usun(w) return end
		if w.hp < w.mhp then w.hp = w.mhp if w.stan ~= "l4pswie" then nowyStan(w, "l4pswie") G.dzwiek("rzrozdzka", .8, 1.2) sypnij(w.x, w.y, 1, 8, { PAL.blyskj, PAL.swiatlo, PAP }, 6) end end
		if w.stan == "l4pswie" then if w.t > 8 then nowyStan(w, "stoi") end elseif w.stan ~= "stoi" then w.stan = "stoi" end
	end
	-- gąsienica: zbiera się w harmonijkę i strzela sobą do przodu, z daleka pluje liśćmi; przywołana przez księżną idzie zjadać zapalone lampy
	function Bo.RU.l4pgasien(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l4pharm" then
			if not w.bum then w.bum = true w.rot = G.kat(dx + G.zx(w, .3), dy + G.zy(w, .3)) Be.pas(w.x, w.y, w.rot, 5.6, .95, .5, sila(w, 20, 26), w, function() G.dzwiek("g_pop", .7, .8) G.dzwiek("rzut", .5, 1.4) end) end
			if w.t > .5 and w.t < .66 then local x, y = G.kier(w.rot) G.rusz(w, x * 17 * dt, y * 17 * dt) end
			if w.t > 1.15 then w.bum = nil nowyStan(w, "stoi") w.odp = los(.5, 1.1) end
		elseif w.stan == "l4pplu" then
			obrot(w, G.cel(w, dx, dy), 240 * dt)
			if w.t > .4 and not w.bum then w.bum = true G.dzwiek("g_slina", .6, 1.3) local a = G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)) for i = -1, 1 do local u, v = G.kier(a + i * 15) table.insert(poc, { typ = "l4plisc", x = w.x + u, y = w.y + v, z = 1, vx = u * 11, vy = v * 11, t = 0, dl = .95, r = .75, dmg = sila(w, 13, 17), kto = w }) end end
			if w.t > .8 then w.bum = nil nowyStan(w, "stoi") w.odp = los(1, 1.7) end
		elseif w.stan == "l4pje" then if w.t > .7 then nowyStan(w, "stoi") end
		else
			if w.pan and w.pan.typ == "l4pcma" then for _, v in G.wrogowie do if v.typ == "l4plampa" and v.stan == "l4pswie" and v.pan == w.pan then
				local x, y = v.x - w.x, v.y - w.y local e = sqrt(x * x + y * y) w.rot = G.kat(x, y) w.stan = "idzie"
				if e < 1.9 then nowyStan(v, "stoi") nowyStan(w, "l4pje") G.dzwiek("g_trzask", .7, 1.4) G.dzwiek("g_brzuch", .5, 1.6) sypnij(v.x, v.y, .8, 8, PYL, 5) else idz(w, x, y, 5.4, dt) end
				return
			end end end
			if not gon then return true end
			w.odp = max(0, (w.odp or los(.2, .9)) - dt) obrot(w, G.cel(w, dx, dy), 340 * dt)
			if d < 4.8 and w.odp <= 0 then w.bum = nil nowyStan(w, "l4pharm") return end
			if d > 5.5 and d < 9.5 and w.odp <= 0 then w.bum = nil nowyStan(w, "l4pplu") return end
			if d > 3 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) else w.stan = "stoi" end
		end
	end
end

-- ---------- który obrazek ----------
function Bo.rysuj(w, duszek, czas, r)
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	if w.typ == "l4plampa" then local s = st == "l4pswie" and (t > GOR + .8 and 3 or t > GOR and 2 or 1) or 0 local f = floor(czas * (4 + s * 3)) % 2 return duszek(`l4plam{s}{f}`, Bo.lampa, s, f) end
	if w.typ == "l4pgasien" then
		local f = st == "idzie" and 4 + floor(w.faza) % 4 or st == "l4pharm" and (t < .5 and 8 or t < .85 and 9 or 0) or st == "l4pplu" and (t < .55 and 10 or 0) or st == "l4pje" and 11 or floor(czas * 3 + w.x) % 4
		return duszek(`l4pgas{r}{f}`, Bo.gas, r * 22.5, f)
	end
	fa = fa > 2 and 3 or 1
	local an, f = "stoi", floor(czas * 4) % 4
	if st == "idzie" or st == "l4pszuka" then an, f = "idzie", floor(czas * 9) % 4
	elseif st == "scena" then an, f = w.an or "stoi", w.fr or f if an == "pada" then return duszek(`l4pcmapada{r}{f}`, Bo.padl, r * 22.5, f) end
	elseif st == "l4pskrz" then
		local T = (w.fazaB or 1) > 1 and { .72, 1.1 } or { .72, 1.16 } local q = (w.wl or -1) * (t < T[1] and 1 or -1) local s = t < T[1] and t > .6 and 1 or t > T[1] and t > T[2] - .05 and 1 or 0
		an, f = "trzepot", (q < 0 and 0 or 2) + s if t > 1.2 then an, f = "ryczy", floor(t * 9) % 4 end
	elseif st == "l4plamp" or st == "l4psukn" then an, f = "wiruje", floor(t * 14) % 8
	elseif st == "l4pkrok" then an, f = "wiruje", floor(t * 6) % 8 if t < .9 then an, f = "zaprasza", floor(t * 4) % 4 end
	elseif st == "l4pcel" then an, f = "ryczy", floor(t * 10) % 4
	elseif st == "l4plot" or st == "l4ptren" then an, f = "leci", floor(t * 11) % 2
	elseif st == "l4pgasi" then an, f = "gasi", floor(t * 12) % 4
	elseif st == "ryczy" then an, f = "ryczy", floor(czas * 8) % 4
	elseif st == "oglusz" then an, f = "oglusz", floor(t * 5) % 2 end
	return duszek(`l4pcma{an}{r}{f}{fa}`, Bo.ksiezna, r * 22.5, an, f, fa)
end
-- ---------- u każdego gracza: ślady do tańca i blask lamp ----------
local pat, WR = W.patrz("l4pcma"), {}
local T -- taniec: { x, y, bok, k = który krok, t = ile trwa, zle }
function Bo.czysc() Bo.w, Bo.tan, T = nil, nil, nil end
-- następny ślad: krok dalej, ale nie w ścianę
local function nastepny(G)
	local kot = Bo.kot
	for i = 1, 14 do local a = (T.a or g:NextNumber(0, 360)) + g:NextNumber(-80, 80) + (i > 5 and i * 40 or 0) local u, v = G.kier(a) local x, y = T.x + u * 3.1, T.y + v * 3.1 if not G.wysokie(x, y) and not G.wysokie(x + u, y + v) and (x - Bo.w.dx) ^ 2 + (y - Bo.w.dy) ^ 2 < 210 then T.x, T.y, T.a = x, y, a return end end
	T.x, T.y = kot.x, kot.y
end
function Bo.krok(wrogowie, G, dt)
	local s = pat(wrogowie) local w, kot = s.w, Bo.kot
	Bo.w, WR = w, wrogowie
	if not w or w.hp <= 0 then T = nil return end
	if s.nowy then
		if s.st == "l4plamp" then W.baner("LIGHT THE LAMPS!", "she cannot resist. a hot lamp burns her wings", PAL.l4blask)
		elseif s.st == "l4pkrok" then W.baner("SHALL WE DANCE?", "stand on the glowing steps in time", PAL.l4blask) T = { x = kot.x, y = kot.y, t = -.9, k = 0, zle = 0 } Bo.tan = T nastepny(G)
		elseif T then T = nil end
	end
	if T and T.k < KN[w.fazaB or 1] then
		T.t += dt
		if T.t >= KROK[w.fazaB or 1] then
			T.t = 0 T.k += 1
			local a, b = kot.x - T.x, kot.y - T.y
			if a * a + b * b < 1.5 then G.dzwiek("rzrozdzka", .7, 1 + T.k * .12) G.krag(T.x, T.y, 1.6, .3, u32(BL)) Bo.sypnij(T.x, T.y, .8, 6, { BL, PAP }, 5)
			else T.zle += 1 G.dzwiek("g_prad", .7, .8) Bo.sypnij(T.x, T.y, .9, 8, { PAL.l4mag, PAL.unikj }, 6) if kot.hp > 0 and kot.niet <= 0 then G.boli(Bo.sila(w, 13, 17), 0, 0, 0, w) end end
			if T.k < KN[w.fazaB or 1] then nastepny(G) end
		end
	end
end
function Bo.duszki() end
local function slad(ekran, O, x, y, a, k, c) -- para pantofelków
	local r = math.rad(a) local ux, uy = sin(r), -cos(r)
	for q = -1, 1, 2 do local X, Y = x - uy * .34 * q + ux * .12 * q, y + ux * .34 * q + uy * .12 * q local A, B = ekran(X + ux * .3, Y + uy * .3) local C, D = ekran(X - ux * .34, Y - uy * .34) O.krag(A, B, .3 * k, 1, c) O.krag(C, D, .18 * k, 1, c) end
end
function Bo.podloga(ekran, O)
	local w = Bo.w
	if not w or w.hp <= 0 then return end
	for _, v in WR do if v.typ == "l4plampa" and v.stan == "l4pswie" and v.hp > 0 then local X, Y = ekran(v.x, v.y) local e = min(1, v.t / GOR) O.krag(X, Y, 1.4 + e * 1.6, .15 + e * .3, O.c(e >= 1 and PAL.czerj or PAL.blyskj)) O.krag(X, Y, 1.4 + e * 1.6, 0, O.c(e >= 1 and PAL.czer or PAL.swiatlo)) end end
	if T and T.k < KN[w.fazaB or 1] then
		local TT = KROK[w.fazaB or 1] local X, Y = ekran(T.x, T.y) local e = max(0, min(1, T.t / TT))
		O.krag(X, Y, 1.22, 1, O.c(PAL.l4psukc)) O.krag(X, Y, 1.22, 0, O.c(BL)) O.krag(X, Y, 1.22 + (1 - e) * 1.9, 0, O.c(PAP)) slad(ekran, O, T.x, T.y, T.a or 0, 1, O.c(BL))
	end
end
Bo.POCISKI = { "l4ppyl", "l4plisc" }
function Bo.pocisk(p)
	if p.typ == "l4ppyl" then p.fr = function(q) return floor(q.t * 12) % 4 end else p.fr = function(q) return floor(q.t * 14) % 8 end end
end

-- ---------- wejście na arenę ----------
-- pył zbiera się w wirującą suknię, księżna rozkłada skrzydła, dyga i zasłania się maską
Bo.SCENKA = { dl = 4.6, im = 2.8, f = function(w, t, N)
	local G = N.G
	w.stan, w.x, w.y, w.z = "scena", w.dx, w.dy, 0
	if t < 1 then
		w.ukr = true w.rot = 45 local k = floor(t / .1) if N.raz("p" .. k) then local a = t * 7 N.pyl(w.x + cos(a) * (3 - t * 2.4), w.y + sin(a) * (3 - t * 2.4), .6, 7, { BL, PAL.l4blaskf, PAP }, 6) end
		if N.raz("szum") then G.dzwiek("g_skrzydelka", .9, .7) end
	elseif t < 2 then w.ukr = nil w.an, w.fr = "wiruje", floor(t * 16) % 8 w.rot = 45 if N.raz("jest") then G.dzwiek("g_babelki", 1, 1.3) G.wstrzas(3) N.pyl(w.x, w.y, 2.4, 26, { BL, SJ, PAP }, 8) end
	elseif t < 3 then w.rot, w.an, w.fr = 45, "zaprasza", floor(t * 3) % 4 if N.raz("dyg") then G.dzwiek("g_skrzypce", .9, 1.2) end
	else w.rot, w.an, w.fr = 45, "ryczy", floor(t * 9) % 4 if N.raz("ryk") then G.dzwiek("g_upior", 1.1, 1.4) G.dzwiek("g_skrzydelka", 1.2, .5) G.wstrzas(7) G.krag(w.x, w.y, 8, .7) N.pyl(w.x, w.y, 2.4, 24, { BL, PAL.l4mag, LU }, 9) end end
end }
-- ---------- pokonana ----------
-- suknia rozwiewa się w pył, zostaje mała ćma w pantalonach w serduszka; frunie do lampy i siada na niej zadowolona
Bo.PADA = { dl = 5, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y, w.an, w.ukr = "scena", 45, 0, w.sx, w.sy, "pada", nil
	if t < 1.2 then w.fr = floor(t * 7) % 2 w.x += sin(t * 40) * .05
	elseif t < 3.4 then w.fr = 2 + floor(t * 9) % 4 local e = max(0, (t - 1.9) / 1.5) e = e * e * (3 - 2 * e) w.x, w.y = w.sx + 2.6 * e, w.sy - 1.6 * e w.z = .6 + sin(t * 5) * .3 + e * 1.8
	else w.fr = 6 w.x, w.y, w.z = w.sx + 2.6, w.sy - 1.6, 2.2 end
	if t > 1.2 and N.raz("pyl") then G.dzwiek("rozpad", 1, 1.3) G.dzwiek("g_babelki", 1, 1.1) G.wstrzas(5) N.pyl(w.x, w.y, 2.6, 40, { SU, SJ, BL }, 9) table.insert(G.poc(), { wy = true, typ = "l4plsc", x = w.sx + 2.75, y = w.sy - 1.75, z = 0, t = 0, dl = 9, stoi = true, fr = function(q) return floor(q.t * 6) % 2 end }) end
	if t > 1.7 and N.raz("wstyd") then G.dzwiek("g_piskK", .8, 1.6) end
	if t > 3.4 and N.raz("mmm") then G.dzwiek("g_brzuch", .6, 1.8) N.pyl(w.x, w.y, 1, 8, { PAL.blyskj, PAL.unikj }, 4) end
end }
Bo.POC.l4plsc = function(f) return Bo.lampa(1, f) end
return Bo
