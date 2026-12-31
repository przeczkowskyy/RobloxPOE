--!native
--!optimize 2
-- BLACKBRIAR ABBEY, część druga: wygląd potworów opactwa. Zachowanie jest w Sre2.luau, wspólne kształty w Sre1n.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local MU, MC, MJ, WO, PL, PE, PC = PAL.s2mur, PAL.s2murc, PAL.s2murj, PAL.s2wosk, PAL.s2plom, PAL.s2perg, PAL.s2pergc
local HA, HC, HJ, BR, BB, BJ, AT, AJ = PAL.s2hab, PAL.s2habc, PAL.s2habj, PAL.s2braz, PAL.s2brazc, PAL.s2brazj, PAL.s2atr, PAL.s2atrj
local CZ, RJ, DY, DC, DJ, ZE, ZJ = PAL.s2szcz, PAL.s2rozj, PAL.s2dyw, PAL.s2dywc, PAL.s2dywj, PAL.s2zel, PAL.s2zelj
local kr, tar, oko, nogi, reka, chod, dus, kula = H.kr, H.tar, H.oko, H.nogi, H.reka, H.chod, H.d, H.kula

-- płomień: f = klatka
local function plomien(b, x, y, z, k, f) local s = ({ 0, .4, -.2, -.5 })[f % 4 + 1] * k kr(b, x, y, z, 3 * k, 1.4 * k, PL) kr(b, x + s * .4, y, z + 1.2 * k, 2.4 * k, 1.6 * k, PL) kr(b, x + s, y, z + 2.6 * k, 1.4 * k, 1.4 * k, CZ) b:m(x, y - 1.3 * k, z + .3 * k, 1.2 * k, .5 * k, 1.6 * k, WO) b:m(x + s * 1.6, y, z + 3.8 * k, .8 * k, .8 * k, 1.2 * k, RJ) end
M.plomien = plomien
-- LITTLE WICK: świeczka w lichtarzyku. an: stoi 4, idzie 8, dmucha 3 (wdech, plucie, wydech), zgasl 4 (dymi się)
function M.knot(rot, an, f)
	local o = R.model(rot, 1.5)
	local bob, prze, bok, sq = 0, 0, 0, 0
	if an == "idzie" then bob = abs(sin(f / 8 * 2 * pi)) * 3 bok = sin(f / 8 * 2 * pi) * 9 prze = 6 elseif an == "dmucha" then prze = ({ -18, 24, 6 })[f + 1] sq = ({ .8, -.6, 0 })[f + 1] elseif an == "zgasl" then bok = sin(f / 4 * 2 * pi) * 12 sq = -.6 else bob = ({ 0, .3, .6, .3 })[f + 1] end
	for q = -1, 1, 2 do o:m(q * 1.4, an == "idzie" and q * sin(f / 8 * 2 * pi) * 1.4 - .4 or -.4, 0, 1.8, 2.8, 1, BB) end
	local b = o:at(0, 0, (1 + bob) * .1, 0, 1, prze, bok)
	kr(b, 0, 0, 0, 8.6, .9, BR) kr(b, 0, 0, .8, 9.4, .7, BJ) tar(b:at(.52, 0, 0, 90), 0, 0, 1, 3.4, .8, BB) kr(b, 0, 0, 1.2, 5.6, 1.4, BR)
	kr(b, 0, 0, 2.2, 4.8, 5 + sq, WO) kr(b, 0, 0, 7 + sq, 4.2, .9, WO) for i, q in { { 2, -1.4, 3 }, { -1.8, -1.6, 2.2 }, { 1.4, 1.8, 3 }, { -2, 1.2, 4 } } do b:m(q[1], q[2], 6.6 + sq - q[3], 1.3, 1.3, q[3] + .8, i % 2 == 0 and PC or WO) end
	for q = -1, 1, 2 do oko(b, q * 1.1, -2.5, 4.2 + sq * .5, 1.2, 1.6, an == "stoi" and f == 3 or an == "zgasl") b:at(q * .11, -.27, .64 + sq * .05, 0, 1, 0, q * -20):m(0, 0, 0, 1.5, .4, .5, HC) b:m(q * 2, -2.3, 3.6, .8, .4, .6, RJ) end
	b:m(0, -2.6, 3 + sq * .4, an == "dmucha" and 1.6 or 1, .4, an == "dmucha" and 1.2 or .5, INK)
	b:m(0, 0, 7.8 + sq, .6, .6, 1.2, INK)
	if an == "zgasl" then for i = 0, 2 do local e = (f + i * 1.3) % 4 b:m(sin(e * 1.4) * 1.2, 0, 9.4 + e * 1.5, 1.2 + e * .3, 1.2 + e * .3, 1.1, i % 2 == 0 and MJ or MU) end else plomien(b, 0, 0, 8.6 + sq, an == "dmucha" and f == 1 and .7 or an == "dmucha" and f == 0 and 1.25 or 1, f) end
	for q = -1, 1, 2 do b:at(q * .26, 0, .48, 0, 1, an == "dmucha" and -70 or -20, -q * (an == "zgasl" and 80 + f % 2 * 20 or 30)):m(0, 0, -2.4, .9, .9, 2.6, HC) end
	return dus(o, { prog = .45 })
end
-- OLD MUMBLE: kret zielarz z dymiącym garnkiem na łańcuchu. an: stoi 4, idzie 8, kreci 8 (garnek dookoła), rzuca 3 (zamach, rzut, ciągnie z powrotem)
local function kadz(b, x, y, z, f) kr(b, x, y, z, 2.6, .8, BB) kr(b, x, y, z + .7, 3.6, 1.6, BR) kr(b, x, y, z + 2.2, 3, .6, BJ) kr(b, x, y, z + 2.7, 2.4, 1.2, BR) b:m(x, y, z + 3.8, 1, 1, .8, BJ) b:m(x, y - 1.8, z + 1, 1.2, .4, .8, CZ) for i = 0, 2 do local e = (f + i) % 3 b:m(x + (i - 1) * 1.2, y + .6, z + 4.4 + e * 1.4, 1.6, 1.4, 1.3, i % 2 == 0 and MJ or PAL.s2szfi) end end
function M.kret(rot, an, f)
	local o = R.model(rot, 1.6)
	local s, bob = chod(an, f, .7) local prze, l, p, lb, pb = an == "idzie" and 8 or 4, -46, -40, 0, 8
	local ox, oy, oz
	if an == "kreci" then local a = f / 8 * 2 * pi prze = -4 l, p, lb, pb = -120, -150, 6, 10 ox, oy, oz = cos(a) * 9, sin(a) * 9, 5 elseif an == "rzuca" then prze = ({ -14, 24, 6 })[f + 1] p = ({ -190, -84, -60 })[f + 1] l = ({ -30, 20, -50 })[f + 1] ox, oy, oz = 3, ({ 6, -12, -7 })[f + 1], ({ 12, 2.6, 1 })[f + 1] else ox, oy, oz = 4.6 + s, -3.2, .8 + bob * .5 end
	for q = -1, 1, 2 do o:m(q * 1.9, -s * q * 2 - 1.2, max(0, s * q) * 1.4, 2.6, 4.2, 1.2, RJ) end
	local b = o:at(0, 0, (1 + bob) * .1, 0, 1, prze, an == "idzie" and s * 7 or 0)
	-- habit jak dzwon, sznur, kaptur na plecach
	kr(b, 0, 0, 0, 8.6, 1.6, HC) kr(b, 0, 0, 1.4, 8, 3.4, HA) kr(b, 0, 0, 4.6, 7, 3, HA) kr(b, 0, 0, 3.8, 7.6, .9, PE) b:m(1.4, -3.9, .6, .8, .6, 3.4, PE) b:m(1.4, -4, .2, 1.3, .8, .9, PC) kr(b, 0, .2, 7.2, 6.4, 1.2, HJ) b:m(0, 3, 6.4, 5, 1.6, 2.6, HC)
	local h = b:at(0, -.06, .8, 0, 1, an == "kreci" and -10 or 0) h:m(0, .2, 0, 6.4, 5.8, 5, PAL.s2jezc) h:m(0, .4, 4.6, 5, 4.6, .9, PAL.s2jezc) h:m(0, -3.4, .6, 3.4, 2.4, 2.4, PAL.s2jez) h:m(0, -5, 1.2, 2.2, 1.4, 1.8, RJ) for q = -1, 1, 2 do for i = 0, 1 do h:m(q * (2 + i * .4), -4.2, 1 + i * .8, 1.6, .3, .3, PAP) end h:m(q * 1.6, -2.9, 3, 1.5, .4, .4, INK) h:m(q * 1.6, -3, 3.6, 1.7, .6, .6, MJ) end
	-- kapelusik z ziołem i mamroczące usta
	kr(h, 0, .4, 4.4, 8, .9, HC) kr(h, 0, .4, 5.2, 5, 1.6, HA) kr(h, 0, .4, 5.4, 5.4, .7, PAL.s2cisj) h:m(2, -1.6, 6, 1, 1, 3, PAL.s2trawaj) h:m(2.6, -1.6, 8, 1.4, 1, 1.4, PAL.s2szfi) h:m(0, -4.2, .1, 1.6, .8, an == "stoi" and f % 2 == 0 and .3 or .8, INK)
	local a1, a2 = reka(b, -1, 3.2, 6.4, l, lb, HA, RJ, 2.2, 3), reka(b, 1, 3.2, 6.4, p, pb, HA, RJ, 2.2, 3)
	-- łańcuch i garnek (w układzie ciała, bez pochylenia)
	local hx, hy, hz = 3, an == "kreci" and 0 or an == "rzuca" and ({ 3, -5, -4 })[f + 1] or -3.4, an == "kreci" and 13 or an == "rzuca" and ({ 12, 6, 5 })[f + 1] or 5
	H.lina(o, hx, hy, hz + bob, ox, oy, oz + 4, an == "stoi" and .3 or 1, an == "stoi" and 4 or 8, .7, BJ, BB) kadz(o, ox, oy, oz, f)
	return dus(o, { prog = .5 })
end
-- BAD BOOK: latająca księga z zębami. an: stoi 4 i idzie 8 (macha okładkami), klapie 3 (rozdziawia się, kłap!, zamknięta), lezy 2
function M.ksieg(rot, an, f)
	local o = R.model(rot, 1.7)
	local a, z, prze = 0, 9, 0
	if an == "stoi" then a = ({ 24, 6, -14, 6 })[f + 1] z = 9 + ({ 0, .8, 1.4, .8 })[f + 1] elseif an == "idzie" then a = sin(f / 8 * 2 * pi) * 34 + 8 z = 9 - sin(f / 8 * 2 * pi) prze = 14 elseif an == "klapie" then a = ({ -28, 74, 86 })[f + 1] z = ({ 12, 6, 4 })[f + 1] prze = ({ -34, 20, 10 })[f + 1] else a = 88 z = 1.4 prze = 0 end
	local b = o:at(0, 0, z * .1, 0, 1, prze) if an == "lezy" then b = o:at(0, 0, .24, 0, 1, 0, 90) end
	b:m(0, 0, -.8, 1.8, 8.6, 1.4, DC) for i = -1, 1 do b:m(0, i * 2.8, -1, 2.2, .7, 1.7, ZLO) end
	for q = -1, 1, 2 do
		local k = b:at(q * .06, 0, 0, 0, 1, 0, -q * a) -- skrzydło okładki
		k:m(q * 3.2, 0, -.5, 6.4, 9, .9, DY) k:m(q * 6.1, 0, -.6, .8, 9.2, 1.1, ZLO) for p = -1, 1, 2 do k:m(q * 5.6, p * 4, -.7, 1.6, 1.6, 1.3, ZLO) end
		k:m(q * 2.9, 0, .4, 5.4, 8, 1.2, PE) k:m(q * 2.8, 0, 1.5, 5, 7.6, .4, WO) for i = -1, 1 do k:m(q * 2.8, i * 1.8 + .4, 1.8, 3.4, .4, .2, AJ) end
		-- zęby na brzegach kartek
		for i = 0, 3 do k:m(q * (1.2 + i * 1.3), -4.4, 1, .9, .8, 1.5, PAP) end
		if an ~= "lezy" or f == 0 then k:m(q * 3, -4.6, -.6, 2, .5, 1.8, PAP) k:m(q * 2.8, -4.9, -.4, 1, .4, 1.2, INK) k:at(q * .3, -.46, .14, 0, 1, 0, q * -20):m(0, 0, 0, 2.6, .6, .7, DC) end
	end
	b:at(0, -.44, -.02, 0, 1, 50 + sin(f * 1.6) * 14):m(0, 0, -5, 1.2, .5, 5.4, CZ) -- zakładka jak język
	return dus(o, { prog = .5 })
end
-- GUTTERMOUTH: kamienny rzygacz. an: stoi 2 (udaje posąg), idzie 8, pluje 3 (nadyma policzki, leje, kaszle), skok 3
function M.gar(rot, an, f)
	local o = R.model(rot, 1.85)
	local s, bob, prze, gl, sk = 0, 0, 10, 0, 20 local pol = 0
	if an == "idzie" then s, bob = chod(an, f, 1, 1.4) prze = 16 sk = 34 elseif an == "pluje" then prze = ({ -4, 20, 14 })[f + 1] gl = ({ -26, -8, 10 })[f + 1] pol = ({ 1.8, .4, 0 })[f + 1] sk = 50 elseif an == "skok" then bob = ({ -1, 2, -1.4 })[f + 1] prze = ({ 24, -6, 26 })[f + 1] sk = ({ 10, 96, 40 })[f + 1] end
	for q = -1, 1, 2 do o:m(q * 3, 1.4 + s * q * 2, max(0, -s * q) * 1.6, 3.4, 5, 2.4, MC) o:m(q * 3, -1.6 + s * q * 2, max(0, -s * q) * 1.6, 3.6, 2, 1.4, MJ) end
	local b = o:at(0, 0, (2.2 + bob) * .1, 0, 1, prze) b:m(0, 1, 0, 8, 7.4, 6, MU) b:m(0, 0, 4, 9, 6.6, 4.4, MU) b:m(0, -2.8, .8, 5.6, 1, 6, MJ) for i = 0, 2 do b:m(0, -3.4, 1.4 + i * 1.8, 5, .4, .5, MC) end b:m(3, 1.4, 6, 2.4, 3, 2.6, PAL.s2cisj) b:m(-3.6, .6, 1, 1.6, 2, 1.4, PAL.s2cis)
	for q = -1, 1, 2 do -- skrzydła z kamienia i przednie łapy
		local w = b:at(q * .3, .3, .7, q * -24, 1, 0, q * sk) for i = 0, 3 do w:m(q * (1.4 + i * 1.7), .6, i * .8 - 1, 1.8, 1, 6.4 - i * 1.1, i % 2 == 0 and MC or MU) end w:m(q * 3.6, .4, 5, 7, 1.2, 1.2, MJ)
		b:at(q * .38, -.2, .4, 0, 1, -prze - s * q * 20):m(0, 0, -5.4 - bob, 2.6, 2.6, 6.4, MU) b:at(q * .38, -.2, .4, 0, 1, -prze - s * q * 20):m(0, -.8, -6 - bob, 3.2, 3.8, 1.4, MJ)
	end
	local h = b:at(0, -.3, .74, 0, 1, gl - prze * .6) h:m(0, 0, 0, 7.4, 6.4, 5.4, MU) h:m(0, -3.6, .4, 5, 2.6, 2.8, MJ) h:m(0, -5, 1, 3.4, 1, 1.6, MC) for q = -1, 1, 2 do
		h:m(q * (3 + pol * .6), -2, .2, 1.6 + pol, 2.6 + pol, 2.4 + pol, MJ) h:m(q * 2.8, 0, 5.2, 1.8, 2, 2.6, MU) h:m(q * 3.2, 0, 7.4, 1.2, 1.4, 1.6, MC) h:m(q * 1.8, -3.3, 3.2, 1.9, .5, 1.7, an == "stoi" and MC or PL) if an ~= "stoi" then h:m(q * 1.6, -3.6, 3.3, .8, .4, 1.1, INK) end h:at(q * .18, -.34, .5, 0, 1, 0, q * -22):m(0, 0, 0, 2.8, .9, 1, MC) h:m(q * 1.4, -4.9, .2, .9, .6, 1.3, PAP) end
	h:m(0, -4.6, .4, an == "pluje" and 3 or 3.6, 1.2, an == "pluje" and 2 or .6, INK)
	if an == "pluje" and f == 1 then h:m(0, -6, .6, 2, 2.4, 1.6, PAL.s2dachj) h:m(0, -8, .8, 1.6, 2, 1.2, PAP) elseif an == "pluje" and f == 2 then h:m(0, -5, -1, .8, .8, 1.2, PAL.s2dachj) end
	kr(o, 0, 2.6, 0, 3, .6, MC) return dus(o, { prog = .55 })
end
-- BLOT: skaczący kleks. an: stoi 4, idzie 8 (skacze), chlap 3
function M.kleks(rot, an, f)
	local o = R.model(rot, 1.5) local w, h, z = 1, 1, 0
	if an == "idzie" then local e = f / 8 z = max(0, sin(e * 2 * pi)) * 4 h = 1 + sin(e * 2 * pi) * .25 w = 1 - sin(e * 2 * pi) * .16 elseif an == "chlap" then w, h = ({ .8, 1.5, 1.2 })[f + 1], ({ 1.35, .45, .8 })[f + 1] else w, h = 1 + ({ 0, .05, .1, .05 })[f + 1], 1 - ({ 0, .05, .1, .05 })[f + 1] end
	local b = o:at(0, 0, z * .1) kr(b, 0, 0, 0, 6.6 * w, 1.4 * h, AT) kr(b, 0, 0, 1.2 * h, 6 * w, 2.6 * h, AT) kr(b, 0, 0, 3.6 * h, 4.4 * w, 1.2 * h, AT) b:m(.2, 0, 4.6 * h, 1.8 * w, 1.8 * w, 1.4 * h, AT) b:m(-1.6 * w, -1.8 * w, 3.4 * h, 1.4, .8, 1, AJ) b:m(-1.6 * w, -2.6 * w, 2.4 * h, .7, .4, .9, PAP)
	for q = -1, 1, 2 do oko(b, q * 1.2, -3.1 * w, 1.6 * h, 1.4, an == "chlap" and f == 1 and .6 or 1.8, an == "stoi" and f == 3) end b:m(0, -3.2 * w, .5, 1.6, .4, .6, CZ)
	if z < 1 then for i = 0, 3 do o:m(cos(i * 1.7) * 4 * w, sin(i * 1.7) * 4 * w, 0, 1.4, 1.4, .5, AT) end end
	return dus(o, { prog = .45 })
end
-- gniazdo: przewrócony kałamarz. f = 0..3 bulgocze, z = 1 cały, 2 pęknięty
function M.kalam(f, z)
	local o = R.model(45, 1.85) kr(o, 0, -1, 0, 17, .5, AT) for i = 0, 5 do local a = i * 1.05 + .3 kr(o, cos(a) * 9, sin(a) * 9 - 1, 0, 4 - i % 3, .5, AT) end o:m(-3, -7, .5, 3, 1, .3, AJ)
	for i, q in { { 12, 1.6 }, { 13.4, 3 }, { 13.4, 3 }, { 11, 1.6 }, { 7.6, 1.4 } } do kr(o, 0, 0, ({ .3, 1.6, 4.4, 7.2, 8.6 })[i], q[1], q[2], i % 2 == 0 and PAL.s2dach or PAL.s2dachj) end kr(o, 0, 0, 9.8, 8.8, 1.4, BR) kr(o, 0, 0, 11, 7, .4, AT)
	o:m(-3.6, -5.6, 3, 1.4, .8, 5, PAP) o:m(0, -6.8, 3.2, 6, .6, 3.6, PE) o:m(-.6, -7.1, 4.4, 3.4, .3, .5, AT) o:m(.4, -7.1, 5.4, 2.4, .3, .5, AT)
	kr(o, 0, 0, 10.6 + ({ 0, .6, 1.4, .2 })[f + 1], ({ 4, 5, 5.6, 6.4 })[f + 1], 1.6, AT) if f > 1 then for q = -1, 1, 2 do o:m(q * 1.2, -2.6, 12, 1.2, .5, 1.4, PAP) o:m(q * 1.1, -2.9, 12.1, .6, .4, .9, INK) end end
	local p = o:at(.3, .2, 1.1, 0, 1, -16, 24) p:m(0, 0, 0, .9, .9, 7, PC) for i = 0, 6 do p:m(.5, 0, 5 + i * 1.6, 3.4 - abs(i - 2) * .5, .8, 1.7, i % 2 == 0 and WO or MJ) end
	for i = 0, 2 do local a = i * 2.2 + f * .4 o:m(5.2 + i * .5, -3 + i * 2.6, 2 + (3 - (f + i) % 4) * 2, 1.6, 1.6, 2.4, AT) end
	if z == 2 then for i = 0, 4 do o:m(3 + i % 2 * 1.2, -6.4, 2.4 + i * 1.4, 1, .6, 1.5, INK) end end
	return dus(o)
end
-- GRAVE MISTAKE: nagrobek na nóżkach. an: udaje 1, stoi 4, idzie 8, pada 3 (odchyla się, leci, leży), wstaje 2
function M.nagrob(rot, an, f)
	local o = R.model(rot, 1.85) local s, bob, t, z = 0, 0, 0, 1.6
	if an == "udaje" then z = -.6 elseif an == "pada" then t = ({ -20, 40, 84 })[f + 1] z = ({ 1.6, 2.6, 2.2 })[f + 1] elseif an == "wstaje" then t = 84 z = 2.4 + f * .8 else s, bob = chod(an, f, .4, .8) t = an == "idzie" and 5 or 0 end
	if an ~= "udaje" then for q = -1, 1, 2 do if t > 60 then o:at(q * .22, .5, .2, 0, 1, -70 - (an == "wstaje" and (f == 0 and q or -q) * 26 or 0)):m(0, 0, -5, 1.6, 1.6, 5, MC) else o:m(q * 2.4, -s * q * 2 - .4, max(0, s * q) * 1.4, 2.6, 3.8, 1, MC) o:m(q * 2.4, -s * q * 2, .8, 1.4, 1.4, 2, MC) end end end
	local b = o:at(0, t > 60 and .4 or 0, (z + bob) * .1, 0, 1, t, an == "idzie" and s * 9 or 0)
	b:m(0, 0, 0, 9.4, 4, 1.6, MC) b:m(0, 0, 1.4, 8, 2.8, 9.6, MU) b:m(0, 0, 11, 6.6, 2.8, 1.3, MU) b:m(0, 0, 12.2, 4, 2.8, .9, MJ) for q = -1, 1, 2 do b:m(q * 3.6, -1.5, 2, .5, .4, 8.6, MJ) end
	b:m(2.6, -.4, 1, 3, 3, 1.4, PAL.s2cis) b:m(-3, .2, 11, 2.2, 3, 1.4, PAL.s2cisj) b:m(0, 1.6, 4, 5, .6, 3, PAL.s2cisc)
	if an == "udaje" then for i = 0, 2 do b:m(0, -1.5, 8.4 - i * 1.8, ({ 4.6, 3, 5 })[i + 1], .3, .7, MC) end
	else
		for q = -1, 1, 2 do if t > 60 then H.iks(b, q * 1.8, -1.6, 7.8, 2) else oko(b, q * 1.8, -1.5, 6.4, 2, 2.4, an == "stoi" and f == 3) end b:at(q * .18, -.17, .93, 0, 1, 0, q * -18):m(0, 0, 0, 2.6, .5, .7, MC) end b:m(0, -1.6, 3.4, 4, .4, an == "pada" and 2 or 1, INK) if an == "pada" then b:m(0, -1.8, 4.6, 3, .4, .6, PAP) end
		for q = -1, 1, 2 do local a = b:at(q * .42, 0, .7, 0, 1, an == "pada" and -150 or -20 - s * q * 24, -q * 24) a:m(0, 0, -3.4, 1.3, 1.3, 3.8, MC) a:m(0, 0, -4.4, 2, 2, 1.4, MJ) end
	end
	if an ~= "udaje" then b:m(-1.4, 0, 13, 2.4, 2.4, .7, PC) b:m(-1.4, 0, 13.6, 1.4, 1.4, 1.6, WO) if t < 60 then plomien(b, -1.4, 0, 15.2, .5, f) end end
	return dus(o, { prog = .55 })
end
-- PANE IN THE TAIL: kot z witrażowych szybek. an: stoi 4, idzie 8, blyska 3 (zbiera światło, błysk, gaśnie)
local SZ = { PAL.s2szcz, PAL.s2szni, PAL.s2szzl, PAL.s2szzi, PAL.s2szfi }
-- płytka z szybek w ołowianej ramce, przodem do -y
function M.szyby(b, x, y, z, w, h, nx, nz, nr, gr) b:m(x, y, z, w, gr or 1.4, h, INK) for i = 0, nx - 1 do for j = 0, nz - 1 do b:m(x - w / 2 + (i + .5) * w / nx, y, z + .3 + j * (h - .3) / nz, w / nx - .4, (gr or 1.4) + .5, (h - .3) / nz - .35, SZ[(i * 2 + j * 3 + nr) % 5 + 1]) end end end
function M.szyba(rot, an, f)
	local o = R.model(rot, 1.7) local s, bob = chod(an, f, .5) local gl, sw = 0, 0 if an == "blyska" then gl = ({ -20, 10, 14 })[f + 1] sw = f == 1 and 1 or 0 end
	for q = -1, 1, 2 do for p = -1, 1, 2 do local u = s * q * p * 2 M.szyby(o, q * 2.2, p * 2.4 + u, max(0, s * q * p) * 1.2, 1.7, 3.6, 1, 2, q + p + 3, 1.4) end end
	local b = o:at(0, 0, (3.2 + bob) * .1, 0, 1, 0) b:m(0, .4, 0, 5.4, 8.4, 4.8, INK)
	for q = -1, 1, 2 do for i = 0, 2 do for j = 0, 1 do b:m(q * 2.6, -2.4 + i * 2.7, .4 + j * 2.2, .9, 2.3, 1.8, SZ[(i + j * 2 + (q > 0 and 1 or 3)) % 5 + 1]) end end end for i = 0, 2 do for q = 0, 1 do b:m(-1.3 + q * 2.6, -2.4 + i * 2.7, 4.5, 2.2, 2.3, .7, SZ[(i * 2 + q * 3) % 5 + 1]) end end
	for i = 0, 4 do b:m(sin(f * 1.5 + i * .7) * i * .4, 4.8 + i * .5, 3 + i * 1.7, 1.4, 1.4, 1.5, SZ[i % 5 + 1]) end
	local h = b:at(0, -.36, .34, 0, 1, gl) h:m(0, 0, 0, 7, 5, 6, INK) for q = -1, 1, 2 do h:m(q * 1.75, -2.4, .4, 2.9, .8, 2.2, SZ[q > 0 and 1 or 2]) h:m(q * 1.75, -2.4, 3, 2.9, .8, 2.4, SZ[q > 0 and 5 or 4]) h:m(q * 3.3, -.4, .6, .8, 3.6, 4.6, SZ[q > 0 and 3 or 1]) h:m(q * 2.4, 0, 5.8, 2, 2, 2.4, SZ[q > 0 and 2 or 3]) h:m(q * 1.6, -3, 2.6, 1.6, .5, sw > 0 and 2.4 or 1.8, PAP) if sw == 0 then h:m(q * 1.6, -3.3, 2.7, .7, .4, 1.2, INK) end end h:m(0, -2, 5.8, 3, 2.8, .8, SZ[3]) h:m(0, -3, 1.6, 1, .6, .7, RJ)
	if sw > 0 or an == "blyska" and f == 0 then for i = 0, 5 do local a = i * pi / 3 + f h:m(cos(a) * 6, -3, 3 + sin(a) * 6, 1.2, 1, 1.2, i % 2 == 0 and PAP or PL) end end
	return dus(o, { prog = .55 })
end
-- ---------- pociski ----------
M.POC = {}
function M.POC.s2wosk_(f) local o = R.model(45, 1.5) kula(o, 0, 0, 0, 4 + f % 2 * .5, WO, PL) return R.duszek(o, { prog = .5 }) end
function M.POC.s2dymek(f) local o = R.model(45, 1.8) local w = 6 + f % 4 * 1.2 kula(o, 0, 0, 0, w, MU, MJ) kula(o, w * .5, .6, .8, w * .6, PAL.s2szfi, MJ) kula(o, -w * .5, -.4, .4, w * .6, MU, MJ) return R.duszek(o, { prog = .6 }) end
function M.POC.s2strona(f) local o = R.model(f * 45, 1.5) local b = o:at(0, 0, .3, 0, 1, f * 30) b:m(0, 0, 0, 5, 6.4, .5, PE) for i = -1, 1 do b:m(0, i * 1.6, .4, 3.4, .5, .2, AJ) end return R.duszek(o, { prog = .4 }) end
M.WYG = {
	s2knot = { f = M.knot, n = { stoi = 4, idzie = 8, dmucha = 3, zgasl = 4 }, osiem = { dmucha = true, zgasl = true }, st = { s2dmuch = function(w) return "dmucha", w.t < .5 and 0 or w.t < .72 and 1 or 2 end, s2zgasl = { "zgasl", 4, tempo = 7 } } },
	s2kret = { f = M.kret, n = { stoi = 4, idzie = 8, kreci = 8, rzuca = 3 }, osiem = { kreci = true, rzuca = true }, st = { s2kreci = { "kreci", 8, tempo = 13 }, s2rzuca = function(w) return "rzuca", w.t < .5 and 0 or w.t < .8 and 1 or 2 end } },
	s2ksieg = { f = M.ksieg, n = { stoi = 4, idzie = 8, klapie = 3, lezy = 2 }, osiem = { klapie = true, lezy = true }, st = { s2nurk = function(w) return "klapie", w.t < .5 and 0 or w.t < .78 and 1 or 2 end, s2zam = { "lezy", 2, tempo = 4 } } },
	s2gar = { f = M.gar, n = { stoi = 2, idzie = 8, pluje = 3, skok = 3 }, osiem = { stoi = true, pluje = true, skok = true }, st = { s2leje = function(w) local e = w.t % .85 return "pluje", w.t > 2.55 and 2 or e < .5 and 0 or 1 end, s2spada = function(w) return "skok", w.t < .3 and 0 or w.t < .85 and 1 or 2 end } },
	s2kleks = { f = M.kleks, n = { stoi = 4, idzie = 8, chlap = 3 }, osiem = true, st = { s2chlap = function(w) return "chlap", w.t < .3 and 0 or w.t < .5 and 1 or 2 end } },
	s2kalam = { f = M.kalam, gniazdo = true },
	s2nagrob = { f = M.nagrob, n = { udaje = 1, stoi = 4, idzie = 8, pada = 3, wstaje = 2 }, osiem = { udaje = true, pada = true, wstaje = true }, st = { s2udaje = { "udaje", 1, 1 }, s2pada = function(w) return "pada", w.t < .55 and 0 or w.t < .66 and 1 or 2 end, s2wstaje = { "wstaje", 2, tempo = 6 } } },
	s2szyba = { f = M.szyba, n = { stoi = 4, idzie = 8, blyska = 3 }, osiem = { blyska = true }, st = { s2zbiera = { "blyska", 1, 9 }, s2blysk = function(w) return "blyska", w.t < .5 and 1 or 2 end } },
}
return M
