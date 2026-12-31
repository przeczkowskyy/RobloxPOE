--!native
--!optimize 2
-- Boss pierwszego poziomu starego lasu: WOLFGANG AND THE PACK, wilk dyrygent w peruce i granatowym fraku. Batutą prowadzi wilczy chór: wyje na głosy, gra pięciolinią po ziemi i puszcza watahę tropem kotka.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Lasp)
local Bo = { T = {}, RU = {}, POC = {} }
local kr, reka = W.kr, W.reka
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local SI, SC, SJ = PAL.l3pwilk, PAL.l3pwilkc, PAL.l3pwilkj -- sierść
local FR, FC, ZL = PAL.l3pfrak, PAL.l3pfrakc, PAL.zloto -- granatowy frak ze złotem
local CZ = PAL.czer -- ostrzeżenia
local g = W.g

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
local function poza(an, f)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	-- z = wysokość bioder, pr = pochylenie, tu = obrót tułowia, no = kołysanie, gt = głowa w przód, gb = na bok, us = pysk, oc = oczy (0 otwarte, 1 zmrużone, 2 krzyżyki, 3 wielkie, 4 zamknięte z rozkoszą), kd = kąt batuty, na4 = na czterech łapach
	local P = { z = 4.4 + s4 * .2, pr = -6, tu = 0, no = 0, gt = 4, gb = 0, us = .15, oc = 0, r = { 40, 14, 60 }, l = { 10, 24, 50 }, nr = 0, nl = 0, ogon = s4 * 12, og = -20, kd = 0 }
	if an == "stoi" then P.r = { 44 + s4 * 8, 14, 60 } P.kd = s4 * 14
	elseif an == "idzie" then local a = f / 8 * 2 * pi P.nr, P.nl = sin(a) * 2.6, -sin(a) * 2.6 P.z = 4.4 + abs(cos(a)) * .7 P.no = sin(a) * 4 P.ogon = cos(a) * 18 P.r, P.l = { 60 + sin(a) * 20, 20, 50 }, { -sin(a) * 34, 16, 30 } P.gt = -4 P.gb = -sin(a) * 5
	elseif an == "bieg" then local a = f / 4 * 2 * pi P.na4 = true P.z = 3.6 + abs(sin(a)) * 1.2 P.pr = 64 + sin(a) * 6 P.gt = -58 - sin(a) * 6 P.r, P.l = { 64 + sin(a) * 40, 4, 6 }, { 64 + sin(a + .7) * 40, 4, 6 } P.nr, P.nl = cos(a) * 3, cos(a + .7) * 3 P.us = .7 P.oc = 1 P.og = -50 P.ogon = s4 * 6
	elseif an == "czai" then P.na4 = true P.z = 2.6 P.pr = 58 P.gt = -50 P.r, P.l = { 74, 20, 10 }, { 74, 20, 10 } P.nr, P.nl = .8, -.8 P.us = .5 P.oc = 1 P.og = -70 P.ogon = f % 2 * 24 - 12
	elseif an == "klap" then -- 0 rozdziawia pysk, 1 kłapie
		P.pr = f == 0 and -18 or 34 P.gt = f == 0 and -26 or -14 P.us = f == 0 and 1.5 or 0 P.oc = f == 0 and 3 or 1 P.r, P.l = { 30, 60, 60 }, { 30, 60, 60 } if f == 1 then P.r, P.l = { -20, 50, 30 }, { -20, 50, 30 } P.nr, P.nl = 2.4, -2 end
	elseif an == "dyryguj" then -- osiem taktów: ręce krzyżują się i rozlatują
		local a = f / 8 * 2 * pi P.r = { 100 + sin(a) * 34, 30 + cos(a) * 34, 20 } P.l = { 100 - sin(a) * 34, 30 + cos(a) * 34, 20 } P.oc = f % 4 == 1 and 0 or 4 P.gt = -6 + sin(a) * 10 P.gb = cos(a) * 12 P.no = cos(a) * 5 P.z = 4.4 + abs(sin(a)) * .8 P.kd = -30 + sin(a) * 40 P.ogon = -cos(a) * 26 P.us = .3
	elseif an == "wskazuje" then P.r = { 88 + f * 3, 4, 0 } P.l = { 20, 50, 100 } P.pr = 10 P.gt = -10 P.us = 1 P.oc = 3 P.kd = -84
	elseif an == "rzuca" then if f == 0 then P.r = { -120, 20, 40 } P.pr = -20 P.gt = 10 P.us = .3 P.oc = 1 else P.r = { 80, 10, 6 } P.pr = 24 P.gt = -20 P.us = .9 P.oc = 3 end P.l = { 40, 40, 20 }
	elseif an == "uklon" then P.pr = f == 0 and 26 or 46 P.gt = f == 0 and 0 or 10 P.r = { 60, -30, 60 } P.l = { -60, 30, 10 } P.oc = 4 P.us = 0 P.og = 20
	elseif an == "ryczy" then P.pr = -20 P.gt = -52 + s4 * 5 P.us = 1.1 + abs(s4) * .3 P.oc = 4 P.r, P.l = { 20, 84 + s4 * 10, 10 }, { 20, 84 - s4 * 10, 10 } P.z = 5 + abs(s4) * .4 P.og = -40
	elseif an == "oglusz" then P.z = 3 P.pr = 8 P.no = f == 0 and 10 or -10 P.gb = f == 0 and -20 or 20 P.gt = 10 P.oc = 2 P.us = .7 P.jez = true P.r, P.l = { 6, 26, 0 }, { 6, 26, 0 } P.og = 30 P.skr = true
	elseif an == "wstyd" then P.r, P.l = { 150, -14, 60 }, { 150, -14, 60 } P.oc = f % 2 == 0 and 3 or 1 P.us = .5 P.pr = 8 P.z = 3.6 + s4 * .3 P.lys = true end
	return P
end
-- bez = batuta poza łapą; fa 3 = peruka potargana, frak podarty
function Bo.wolf(rot, an, f, fa, bez)
	local o = R.model(rot, 2.3)
	local P = poza(an, f)
	-- nogi: białe pończochy, czarne spodnie do kolan
	for q = -1, 1, 2 do
		local n = q > 0 and P.nr or P.nl local z = max(0, n * .45) local ty = P.na4 and 2.6 or 0
		o:m(q * 2, ty - n * .5, z * .6 + 2, 2.8, 3, P.z - 1, INK) o:m(q * 2, ty - n, z, 1.9, 2.1, 2.8, PAP) o:m(q * 2, ty - n - .9, z, 2.6, 4, 1.1, SC) o:m(q * 2, ty - n - 2.5, z, 2.4, .9, .8, SJ) o:m(q * 2, ty - n * .6, z * .6 + 2, 3, 3.2, .6, ZL)
	end
	local b = o:at(0, P.na4 and .26 or 0, P.z * .1, P.tu, 1, P.pr, P.no)
	-- ogon i poły fraka
	local og = b:at(0, .3, .1, P.ogon, 1, P.og) og:m(0, 1.4, -.6, 2, 3, 2, SC) og:m(0, 4.2, -1.2, 3.4, 4, 3.4, SI) og:m(0, 7, -.8, 2.6, 2.4, 2.6, SJ)
	for q = -1, 1, 2 do local u = b:at(q * .22, .28, .1, q * 8, 1, P.na4 and -30 or -14 - abs(P.ogon) * .4) u:m(0, .5, -3.6, 3.2, 1, 4.4, FR) u:m(0, .5, -5.4, 2, 1, 2, FC) u:m(0, 1.1, -3.4, .5, .4, 3.6, ZL) if fa > 2 and q > 0 then u:m(-.8, .5, -5.6, .9, 1.2, 1.4, INK) end end
	-- tułów: frak, kamizelka, żabot
	kr(b, 0, 0, 0, 7, 2, FC, 5.4) kr(b, 0, 0, 1.6, 7.6, 3.4, FR, 5.8) kr(b, 0, 0, 4.8, 8.4, 2.2, FR, 6) b:m(0, -2.9, .2, 3.6, .8, 6.2, PAL.krem) for i = 0, 2 do b:m(-1, -3.4, .8 + i * 1.7, .7, .4, .7, ZL) end
	for q = -1, 1, 2 do b:m(q * 2.6, -2.9, .2, 1.4, 1, 6.6, FR) b:m(q * 2, -3.3, .2, .4, .5, 6.4, ZL) b:m(q * 3.6, 0, 6.4, 2.6, 5, .8, ZL) b:m(q * 4.6, 0, 6, .8, 4, 1, ZL) end
	b:m(0, -3.6, 5, 2.4, 1, 1.4, PAP) b:m(0, -3.9, 3.9, 3.2, 1, 1.4, PAP) b:m(0, -4.1, 2.8, 2.2, .9, 1.3, PAP) b:m(0, -4.5, 5.2, 1, .5, .9, PAL.unik) kr(b, 0, 0, 6.8, 5, 1.2, PAP)
	-- łapy: szerokie mankiety z koronką, w prawej batuta
	for q = -1, 1, 2 do
		local c = q > 0 and P.r or P.l local d = reka(b, q, .4, -.02, .62, c[1], c[2], c[3], 3, 2.8, 2.2, FR, FR)
		d:m(0, 0, -.6, 2.9, 2.9, 1.2, FC) d:m(0, 0, -.9, 3.1, 3.1, .5, ZL) d:m(0, 0, -1.5, 2.5, 2.5, .8, PAP) d:m(0, -.2, -3.2, 2.2, 2.4, 2, SI) d:m(0, -1, -3.4, 2, .9, .8, SJ)
		if q > 0 and not bez and not P.na4 then local k = d:at(0, -.04, -.26, 0, 1, 90 + P.kd) k:m(0, 0, -1.6, 1.1, 1.1, 1.8, PAL.pien) k:m(0, 0, 0, .7, .7, 6.6, PAP) k:m(0, 0, 6.4, .9, .9, .9, ZL) end
	end
	-- głowa: długi pysk, brwi, uszy wystające z peruki
	local h = b:at(0, P.na4 and -.1 or -.04, .74, P.tu * -.4, 1, P.gt, P.gb)
	h:m(0, -.4, 0, 5.8, 5.4, 5, SI) h:m(0, -3.2, .2, 5, 1.4, 3.6, SI) for q = -1, 1, 2 do h:m(q * 3, -1.4, -.4, 1.4, 3, 3.6, SJ) h:m(q * 3.6, -1, -1, .9, 2, 2.4, SJ) end
	h:m(0, -5.4, 1, 3.2, 4.4, 2, SJ) h:m(0, -5, 2.6, 1.8, 4, .7, SI) h:m(0, -7.9, 1.8, 2, 1, 1.5, INK) h:m(.4, -8.3, 2.7, .6, .3, .4, PAP)
	local s = h:at(0, -.3, .1, 0, 1, P.us * 26) s:m(0, -2, -1, 2.8, 4.4, 1.2, SJ) if P.us > .25 then s:m(0, -1.9, .1, 2, 3.6, .4, PAL.czerj) if P.jez then s:m(.6, -4.6, -.4, 1.6, 2.4, .6, PAL.czerj) end for q = -1, 1, 2 do s:m(q * 1, -3.6, .1, .6, .6, 1, PAP) end end
	for q = -1, 1, 2 do
		h:m(q * 1.2, -7, .2, .6, .6, 1.1, PAP) if P.us > .25 then h:m(q * 1.3, -4.8, .3, .5, .5, .9, PAP) end
		local x, y = q * 1.7, -4
		if P.oc == 2 then for i = -1, 1, 2 do h:at(x * .1, y * .1, .36, 0, 1, 0, i * 45):m(0, 0, -1.2, .6, .5, 2.4, INK) end
		elseif P.oc == 4 then h:m(x, y, 3.4, 1.9, .5, .6, INK) h:m(x + q * .9, y, 3, .6, .5, .6, INK)
		else local r = P.oc == 3 and 2.5 or 2 h:m(x, y, 2.6, r, .5, P.oc == 1 and 1.2 or r, INK) h:m(x, y - .2, 2.8, r - .6, .4, P.oc == 1 and .7 or r - .6, PAL.blyskj) h:m(x - q * .2, y - .4, 2.9, .7, .3, P.oc == 1 and .6 or .9, INK) end
		-- krzaczaste brwi
		h:at(x * .1, y * .1 - .02, P.oc == 3 and .56 or P.oc == 4 and .5 or .46, 0, 1, 0, q * (P.oc == 4 and -14 or 20)):m(0, 0, 0, 2.6, 1.1, 1, P.lys and SC or PAL.pustka)
		local u = h:at(q * .24, .02, .44, 0, 1, P.skr and 30 or P.oc == 1 and -34 or -6, q * (P.skr and 60 or 16)) u:m(0, 0, 0, 2.2, 1.5, 3, SC) u:m(0, 0, 2.8, 1.3, 1.2, 1.7, SC) u:m(0, -.7, .4, 1.1, .4, 2.6, PAL.roz)
	end
	if P.lys then h:m(0, .4, 4.8, 3.4, 3, .5, SJ) for i = -1, 1 do h:at(i * .05, .04, .5, 0, 1, 0, i * 26):m(0, 0, 0, .5, .5, 2, SC) end
	else -- pudrowana peruka: wałki po bokach i warkoczyk z kokardą
		local z = fa > 2 and 1 or 0
		h:m(0, 1.2, .4, 6.2, 4.4, 4.6, PAP) kr(h, 0, .4, 4.6, 6.6, 1.8, PAP, 6) kr(h, 0, -.6, 6, 5, 1.5, PAP, 4.4) h:m(0, -2.6, 5, 4, 1.4, 1.8, PAP) h:m(0, .4, 7.4, 3, 2.4, .7, PAP)
		for i = 0, 2 do for q = -1, 1, 2 do h:m(q * (3.5 + i % 2 * .2) + (z > 0 and i == 1 and q or 0), 1.2 + i * .3, 3.4 - i * 1.8, 1.7, 3.6, 1.7, PAP) h:m(q * (4.3 + i % 2 * .2) + (z > 0 and i == 1 and q or 0), 1.2 + i * .3, 3.8 - i * 1.8, .4, 1.6, .8, PAL.pustka) end end
		for i = -1, 1 do h:m(i * 1.6, -1.6, 6.6 + (i == 0 and .8 or 0), .4, 3.4, .5, PAL.pustka) end
		local w = h:at(0, .36, .2, 0, 1, P.na4 and -50 or -20) w:m(0, .2, -3.6, 1.7, 1.7, 4, PAP) w:m(0, .2, -4.8, 1.2, 1.2, 1.4, PAL.pustka) w:m(0, .4, -.6, 4.4, .9, 1.7, INK) w:m(0, .6, -.6, 1.2, 1, 1.7, ZL)
		if z > 0 then for i = 0, 3 do h:at(-.2 + i * .14, .1, .74, 0, 1, -20 + i * 14, -40 + i * 28):m(0, 0, 0, .5, .5, 2.4, PAP) end end
	end
	if an == "oglusz" then for i = 0, 3 do local a = i * pi / 2 + f * .7 h:m(cos(a) * 6.4, sin(a) * 6 - 1, 8 + i % 2, 1.4, 1.4, 1.4, i % 2 == 0 and PAL.blyskj or PAP) end end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- wilk z chóru: czarna muszka i biały kołnierzyk; bieg 0-3, siad 0-1, wdech, wyje 0-1, lize 0-1
function Bo.chor(rot, an, f, k)
	local o = R.model(rot, k or 1.7)
	local a = f / 4 * 2 * pi
	local bieg = an == "bieg"
	local pr, z, gt, us = bieg and sin(a) * 9 or -46, bieg and 4.8 + abs(sin(a)) * 1.4 or 3, bieg and 4 - sin(a) * 8 or 34, bieg and .7 or 0
	if an == "wdech" then gt, us = 50, 0 elseif an == "wyje" then gt, us = -30 - f * 7, 1 + f * .4 elseif an == "lize" then pr, z, gt, us = -10, 4.4, 30 + f * 12, .6 end
	if bieg or an == "lize" then
		for i = 1, 4 do local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1 local r = bieg and sin(a + (i < 3 and 0 or 2.2) + (q > 0 and .6 or 0)) * 2.6 or 0 local u = max(0, r) * .5 o:m(q * 1.7, p * 3.4 - r * .6, 2.4 + u * .5, 2, 2.4, z - 1.2, p < 0 and SI or SC) o:m(q * 1.7, p * 3.4 - r, u, 1.5, 1.6, 3.2, SJ) o:m(q * 1.7, p * 3.4 - r - .5, u, 1.8, 2.6, 1, PAL.pustka) end
	else
		for q = -1, 1, 2 do o:m(q * 1.5, -3.4, 0, 1.6, 1.7, 5, SJ) o:m(q * 1.5, -4, 0, 1.9, 2.8, 1, PAL.pustka) o:m(q * 2.6, 1.6, 0, 2, 4.4, 3, SC) o:m(q * 2.8, -.8, 0, 1.8, 3.4, 1, PAL.pustka) end
	end
	local b = o:at(0, 0, z * .1, 0, 1, pr)
	b:m(0, 2.4, 0, 4.6, 5, 4.4, SI) b:m(0, -1.4, -.4, 5.2, 5.6, 5.2, SI) b:m(0, .4, 4, 2.6, 8.4, 1, SC) b:m(0, -3.6, -.6, 5.6, 2.2, 5, SJ)
	local t = b:at(0, .46, .3, bieg and sin(a) * 14 or f % 2 * 30 - 15, 1, bieg and -12 or 40) t:m(0, 1.6, -.8, 2, 3.6, 2, SC) t:m(0, 4.6, -1.2, 2.8, 3.8, 2.8, SI) t:m(0, 6.8, -.8, 1.8, 1.8, 1.8, SJ)
	local h = b:at(0, -.46, .44, 0, 1, gt)
	-- kołnierzyk i muszka
	h:m(0, -.6, -1.2, 5, 4.4, 1.2, PAP) h:m(0, -3, -1.6, 1.2, .9, 1.4, FC) for q = -1, 1, 2 do h:m(q * 1.5, -3, -2, 1.8, .8, 2.2, INK) end
	h:m(0, -1.6, 0, 5, 4.2, 4.2, SI) h:m(0, -4.8, .7, 2.6, 4, 1.8, SJ) h:m(0, -6.8, 1.5, 1.5, .9, 1.2, INK)
	local s = h:at(0, -.28, .08, 0, 1, us * 24) s:m(0, -1.9, -1, 2.2, 3.6, 1.1, SJ) if us > .3 then s:m(0, -1.8, .1, 1.5, 2.8, .4, PAL.czerj) if an == "lize" or bieg then s:m(.4, -4, -.3 - f % 2 * .3, 1.3, 2, .5, PAL.czerj) end end
	for q = -1, 1, 2 do
		h:m(q * 2.7, -1.2, -.4, 1, 2.4, 3.2, SJ) h:m(q * 1.4, -3.8, 2.3, 1.5, .5, an == "wyje" and .5 or 1.5, INK) if an ~= "wyje" then h:m(q * 1.3, -4.1, 2.6, .9, .3, .9, PAL.blyskj) end
		local u = h:at(q * .17, .02, .38, 0, 1, bieg and -40 or -6, q * 10) u:m(0, 0, 0, 1.8, 1.3, 2.4, SC) u:m(0, 0, 2.2, 1, 1, 1.3, SC) u:m(0, -.6, .3, .8, .4, 1.8, PAL.roz)
	end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- kłębek: wataha zaplątana we własny trop, same łapy, ogony i gwiazdki
function Bo.klebek(f)
	local o = R.model(f * 45 + 20, 2.1)
	kr(o, 0, 0, .8, 7, 5.4, SC) kr(o, 0, 0, 2.2, 8, 2.6, SI) kr(o, 0, 0, 6, 4.6, 1.6, SI)
	for i = 0, 3 do
		-- głowa z krzyżykami zamiast oczu, nad nią cudza łapa
		local h = o:at(0, 0, .3 + i % 2 * .16, i * 90, 1, 0, i % 2 * 40 - 20) h:m(0, -4.4, 0, 4.8, 3.4, 4, SI) h:m(0, -6.8, .2, 2.4, 2.8, 1.8, SJ) h:m(0, -8.3, 1, 1.4, .8, 1.1, INK) h:m(.8, -7.6, -1, 1.2, 1.6, .6, PAL.czerj)
		for q = -1, 1, 2 do for e = -1, 1, 2 do h:at(q * .13, -.62, .3, 0, 1, 0, e * 45):m(0, 0, -.9, .5, .4, 1.8, INK) end h:m(q * 1.7, -4, 3.8, 1.5, 1.2, 2.2, SC) end
		local l = o:at(0, 0, .46, i * 90 + 45, 1, 34 - i % 2 * 60) l:m(0, -5, -.8, 1.7, 3.6, 1.7, SJ) l:m(0, -7, -.9, 2, 1.4, 2, PAL.pustka)
		local t = o:at(0, 0, .5, i * 90 + 20, 1, -40) t:m(0, -4.6, 0, 2.4, 3.6, 2.4, SC) t:m(0, -6.8, 0, 1.6, 1.6, 1.6, PAP)
	end
	for i = 0, 3 do local a = i * pi / 2 + .4 o:m(cos(a) * 5, sin(a) * 5, 9 + i % 2, 1.2, 1.2, 1.2, PAL.blyskj) end
	return R.duszek(o, { prog = .7, hatch = true })
end
-- pokonany: 0, 1 chwieje się; 2, 3 bez peruki łapie się za łysinę; 4 leży na brzuchu
function Bo.padl(rot, f)
	if f < 2 then return Bo.wolf(rot, "oglusz", f, 3, true) elseif f < 4 then return Bo.wolf(rot, "wstyd", f, 3, true) end
	local o = R.model(rot, 2.3)
	kr(o, 0, 2, 0, 8.4, 3.4, FR, 8) o:m(0, 1.6, 3.2, 5, 5, .9, FC) for q = -1, 1, 2 do o:m(q * 1.9, 7, 0, 2.6, 4, 2, INK) o:m(q * 2, 9.8, 0, 2, 2.4, 1.8, PAP) o:m(q * 2, 11, 0, 2.4, 1.2, 2.8, SC) local a = o:at(q * .46, -.1, 0, q * 34) a:m(0, -2, 0, 2.2, 5, 2, FR) a:m(0, -4.8, 0, 2.6, 1, 2.4, PAP) a:m(0, -6.2, 0, 2.2, 2, 1.6, SI) end
	local t = o:at(0, .56, .3, 0, 1, -50) t:m(0, 1.4, -1, 2, 3, 2, SC) t:m(0, 4, -1.2, 3.2, 3.6, 3.2, SI) t:m(0, 6.4, -.8, 2.2, 2, 2.2, SJ)
	local h = o:at(0, -.34, 0) h:m(0, -.6, 0, 5.8, 5.2, 4.4, SI) h:m(0, -4.4, 0, 3.4, 4, 2, SJ) h:m(0, -6.6, .8, 2, .9, 1.4, INK) h:m(0, -.2, 4.3, 3.2, 2.8, .5, SJ) for i = -1, 1 do h:at(i * .05, 0, .46, 0, 1, 0, i * 26):m(0, 0, 0, .5, .5, 2, SC) end h:m(1.6, -5.6, -.1, 1.6, 3, .5, PAL.czerj)
	for q = -1, 1, 2 do for i = -1, 1, 2 do h:at(q * .17, -.34, .3, 0, 1, 0, i * 45):m(0, 0, -1.1, .6, .5, 2.2, INK) end h:at(q * .28, .02, .3, 0, 1, 0, q * 70):m(0, 0, 0, 2, 1.4, 3.4, SC) end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- RAT-A-TAIL: wiewiórka dobosz z bębnem na brzuchu. f 0-3 stoi, 4-7 maszeruje, 8 pałki w górze, 9, 10 bije lewą, prawą, 11 oba naraz, 12 rzuca
function Bo.dobosz(rot, f)
	local o = R.model(rot, 1.75)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	local C, CJ, CC = PAL.szczur, PAL.krem, PAL.szczurc
	local mar = f > 3 and f < 8
	for q = -1, 1, 2 do local u = mar and max(0, s4 * q) or 0 o:m(q * 1.6, -.6 - u * 1.4, u * 1.4, 1.9, 3, 1.4, CC) o:m(q * 1.6, 0, .8 + u * 1.2, 2, 2.2, 1.6, C) end
	local b = o:at(0, 0, .2 + (mar and abs(s4) * .06 or 0), 0, 1, f == 11 and 14 or f == 8 and -12 or -4, mar and s4 * 6 or 0)
	-- ogon jak wielki pióropusz w paski
	local t = b:at(0, .24, .1, 0, 1, -22 + s4 * 3) for i = 0, 4 do t:m(0, 1.6 + sin(i * .8) * 1.4, i * 2.1, 3.4 + (i == 3 and 1.4 or i == 2 and .8 or 0), 3, 2.3, i % 2 == 0 and CC or CJ) end t:m(0, .2, 10.2, 3.4, 3.4, 1.6, CC)
	kr(b, 0, 0, 0, 5, 4.6, C, 4.4) b:m(0, -.2, 4.2, 4.2, 3.8, 1, PAL.nieb) for q = -1, 1, 2 do b:m(q * 1.6, -2, 1.6, .7, .7, 3.4, PAP) end
	-- bęben z czerwonym zygzakiem
	kr(b, 0, -4, .4, 5.4, 3, PAL.l3ppod) kr(b, 0, -4, .1, 5.8, .7, ZL) kr(b, 0, -4, 3, 5.8, .7, ZL) kr(b, 0, -4, 3.6, 5, .3, PAP) for i = -1, 1 do b:at(i * .16, -.68, .1, 0, 1, 0, i % 2 == 0 and 30 or -30):m(0, 0, .8, .4, .3, 2.6, PAP) end
	-- łapki z pałkami
	for q = -1, 1, 2 do
		local w = (f == 8 or f == 12 and q > 0) and 150 or (f == 11 or f == 9 and q < 0 or f == 10 and q > 0 or f == 12) and 66 or 104 + s4 * q * 10
		local d = reka(b, q, .24, -.04, .4, w, 8, f == 8 and -10 or 14, 1.6, 1.4, 1.4, PAL.nieb, C) d:m(0, -.1, -1.4, 1.2, 1.2, 1, C) if f ~= 12 or q < 0 then local p = d:at(0, 0, -.12, 0, 1, f == 8 and -20 or 20) p:m(0, 0, -4, .6, .6, 4, PAL.skoraj) kr(p, 0, 0, -5.2, 1.5, 1.4, PAP) end
	end
	local h = b:at(0, -.04, .5, 0, 1, f == 8 and -16 or f == 11 and 8 or 0, mar and -s4 * 8 or 0)
	kr(h, 0, -.2, 0, 5, 3.8, C, 4.6) h:m(0, -2.6, .3, 3.2, 1.4, 1.7, CJ) h:m(0, -3.4, 1.4, 1, .6, .8, INK) h:m(0, -3.2, -.3, 1.1, .4, .9, PAP) for q = -1, 1, 2 do h:m(q * 1.4, -2.4, 1.7, 1.2, .5, 1.6, INK) h:m(q * 1.3, -2.7, 2.4, .5, .3, .5, PAP) h:at(q * .19, .04, .32, 0, 1, 0, q * 14):m(0, 0, 0, 1.4, 1, 2, CC) h:m(q * 2.3, -1.4, .6, .6, 1.4, 1.2, CJ) end
	-- czako z kitą
	kr(h, 0, 0, 3.4, 3.4, 2.8, PAL.nieb) kr(h, 0, 0, 3.4, 3.7, .6, ZL) h:m(0, -1.9, 3.3, 2.8, 1.2, .5, INK) h:m(0, -1.9, 4.4, 1.1, .4, 1.1, ZL) kr(h, 0, 0, 6.1, 3.8, .6, INK) h:m(0, -1, 6.6, 1, 1, 2.2, PAL.czer)
	return R.duszek(o, { prog = .6, hatch = true })
end
-- ---------- obrazki tego, co lata ----------
function Bo.POC.l3pwilk(f) return Bo.chor((f // 4) * 22.5, "bieg", f % 4) end -- 16 kierunków po 4 klatki
function Bo.POC.l3pbatuta(f) local o = R.model(35, 2.1) local b = f < 8 and o:at(0, 0, .3, 0, 1, f * 45) or o:at(0, 0, .1, 0, 1, 14 + f % 2 * 6) b:m(0, 0, -3, 1.3, 1.3, 1.9, PAL.pien) b:m(0, 0, -1.2, .8, .8, 6.6, PAP) b:m(0, 0, 5.2, 1, 1, 1, ZL) return R.duszek(o, { prog = .5 }) end -- 0-7 wiruje, 8, 9 tkwi w ziemi
function Bo.POC.l3pzoladz(f) local o = R.model(f * 90 + 30, 1.7) local b = o:at(0, 0, .2, 0, 1, f * 30) kr(b, 0, 0, -1.6, 2.4, 2.6, PAL.skoraj) kr(b, 0, 0, .8, 3, 1.2, PAL.pien) b:m(0, 0, 2, .6, .6, 1, PAL.buryp) return R.duszek(o, { prog = .4 }) end
-- nuta: 0-1 ósemka, 2-3 dwie ósemki pod belką; druga klatka przechylona
function Bo.nuta(f) local o = R.model(45, 1.9) local b = o:at(0, 0, 0, 0, 1, 0, f % 2 * 16 - 8) if f < 2 then kr(b, -.6, 0, 0, 2.8, 1.9, INK, 1.6) b:m(.6, 0, 1, .7, .7, 6, INK) b:m(1.6, 0, 5.4, 2, .7, 1.6, INK) b:m(-.9, -.9, .9, .8, .3, .5, PAP) else for q = -1, 1, 2 do kr(b, q * 1.9 - .5, 0, 0, 2.6, 1.8, PAL.l3ppodc, 1.6) b:m(q * 1.9 + .6, 0, 1, .7, .7, 5.4, PAL.l3ppodc) b:m(q * 1.9 - .8, -.9, .8, .7, .3, .5, PAP) end b:m(.6, 0, 5.8, 4.6, .8, 1.4, PAL.l3ppodc) end return R.duszek(o, { prog = .4 }) end
Bo.POC.l3pnuta = Bo.nuta
Bo.POC.l3pperuka = function(f) local o = R.model(45 + f * 30, 2.3) local b = o:at(0, 0, .1, 0, 1, f % 2 * 24 - 12) kr(b, 0, 0, 0, 6.4, 3, PAP, 6) kr(b, 0, 0, 2.8, 4.8, 1.6, PAP) for i = 0, 1 do for q = -1, 1, 2 do b:m(q * 3.6, .4, .2 + i * 1.8, 1.6, 3.4, 1.6, PAP) b:m(q * 4.4, .4, .6 + i * 1.8, .4, 1.5, .7, PAL.pustka) end end b:m(0, 3.4, .4, 4, 1, 1.6, INK) for i = -1, 1 do b:m(i * 1.5, -1.4, 4.3, .5, 3, .4, PAL.pustka) b:m(i * 1.7, -3.1, 1, .5, .3, 2, PAL.pustka) end return R.duszek(o, { prog = .5, hatch = true }) end
-- ---------- liczby ----------
Bo.T = {
	l3pwolf = { n = "WOLFGANG AND THE PACK", hp = 72000, bije = 2.4, exp = 135, zl = { 195, 255 }, r = 1.6, wys = 5.6, pas = 8, prog = 32, hoj = 5, od = 30, odr = .02, panc = 25, zyw = 15, boss = true, kol = { SI, FR, PAP, ZL } },
	l3pdobosz = { n = "RAT-A-TAIL", hp = 180, exp = 36, zl = { 10, 16 }, r = .75, wys = 2.4, pas = 3.6, prog = 8, hoj = 1, od = 20, go = 36, re = .3, odr = .55, glos = { "pisk", .6, 1.6 }, kol = { PAL.szczur, PAL.czer, ZL } },
}
Bo.STANY = { "l3pklap", "l3ptrop", "l3pwycie", "l3pbat", "l3pnuty", "l3puklon", "l3pbis", "l3pbeb", "l3pzol" }
local u32 = function(k) return R.u32(R.hx(k)) end
local SLAD, SDL, SPOZ, SILE, SOD = 1.7, 7.6, .32, { 3, 4, 5 }, .95 -- trop: po ilu sekundach biegną, ile trwa, odstęp w stadzie, ile wilków, z jak bliska gryzą
local TOCZY = .75 -- ile leci kłębek
-- wycie na głosy: { kiedy, który wilk, jak szeroko }; ostatni wyje cały chór
local WYC = {
	{ { 1.1, 1, 44 }, { 1.85, 2, 44 }, { 2.6, 3, 44 }, { 3.75, 1, 30 }, { 3.75, 2, 30 }, { 3.75, 3, 30 } },
	{ { 1, 1, 46 }, { 1.65, 2, 46 }, { 2.3, 3, 46 }, { 3.2, 3, 46 }, { 3.65, 2, 46 }, { 4.1, 1, 46 }, { 5.1, 1, 30 }, { 5.1, 2, 30 }, { 5.1, 3, 30 } },
	{ { 1, 1, 42 }, { 1.45, 3, 42 }, { 1.9, 2, 42 }, { 2.35, 4, 42 }, { 3.2, 4, 42 }, { 3.55, 2, 42 }, { 3.9, 3, 42 }, { 4.25, 1, 42 }, { 5.2, 1, 24 }, { 5.2, 2, 24 }, { 5.2, 3, 24 }, { 5.2, 4, 24 } },
}
local NOD, NDL, NV, NCO = .9, 4.6, 8.5, 3.4 -- pięciolinia: od kiedy, jak długo, szybkość nut, odstęp nut
-- gdzie siedzi i-ty wilk z chóru: liczy się z numeru, więc u każdego gracza tak samo
local function chorzysta(w, i, n) local a = (floor(w.faza) % 8) * 45 + (i - 1) * 360 / n local r = math.rad(a) return w.dx + sin(r) * 10.5, w.dy - cos(r) * 10.5, (a + 180) % 360 end
-- odchylenie i-tej linii (−2..2) w odległości s od dyrygenta
local function linia(i, s, t) return i * (.7 + min(1, s / 6) * 1.75) + sin(s * .42 - t * 2.3) * 1.1 * min(1, s / 5) end

-- ---------- trop: ślad kotka z zegarem; wataha odtwarza go z opóźnieniem ----------
local function trop() return { s = {}, t = 0 } end
local function przeciecie(a, b, x, y, X, Y) -- odcinki a-b i (x,y)-(X,Y)
	local rx, ry, sx, sy = b.x - a.x, b.y - a.y, X - x, Y - y
	local m = rx * sy - ry * sx if abs(m) < 1e-5 then return false end
	local t, u = ((x - a.x) * sy - (y - a.y) * sx) / m, ((x - a.x) * ry - (y - a.y) * rx) / m
	return t >= 0 and t <= 1 and u >= 0 and u <= 1
end
local function dopisz(T, x, y, dt)
	T.t += dt
	local n = #T.s local q = T.s[n]
	if q and (q.x - x) ^ 2 + (q.y - y) ^ 2 < .1 then q.do_ = T.t return end
	-- pętla: ślad przeciął sam siebie; przewodnik dobiegnie tam drugi raz po SLAD sekundach i wszyscy się zaplączą
	if q and not T.k and T.t > .5 then for i = 1, n - 14 do if przeciecie(T.s[i], T.s[i + 1], q.x, q.y, x, y) then T.k = { x = x, y = y, t = T.t + SLAD } break end end end
	T.s[n + 1] = { x = x, y = y, od = T.t, do_ = T.t }
end
local function gdzie(T, t) -- miejsce kotka w chwili t
	local s = T.s
	local i = 1
	while s[i + 1] and s[i + 1].od <= t do i += 1 end
	local a, b = s[i], s[i + 1]
	if not a then return nil end
	if not b or t <= a.do_ then return a.x, a.y end
	local e = max(0, min(1, (t - a.do_) / max(.01, b.od - a.do_))) return a.x + (b.x - a.x) * e, a.y + (b.y - a.y) * e
end

-- ---------- ruch ----------
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local Z = W.nar(N)
	local w2, dojdzie, dalej = Z.w2, Z.dojdzie, Z.dalej
	local KUR, PUD = { PAL.l3igly, PAL.l3iglyc, PAL.l3smuga }, { PAP, PAL.pustka, ZL }
	local A = {}
	Bo.G, Bo.kot, Bo.Be, Bo.sila, Bo.sypnij = G, kot, Be, sila, sypnij
	local BIS = { l3pwycie = true, l3pbat = true, l3pnuty = true }
	-- koniec numeru; od 33% życia czasem bisuje
	local function koniec(w, ile)
		if (w.fazaB or 1) > 2 and BIS[w.ost] and not w.bis and los(0, 1) < .4 then w.bis = w.ost nowyStan(w, "l3pbis") w.p, w.bum = {}, nil return end
		w.bis = nil Z.odpocznij(w, ile)
	end
	-- zwykły atak: na czterech łapach obiega kotka łukiem i kłapie z boku, potem z drugiego boku
	function A.l3pklap(w, dt, dx, dy, d, fa, p)
		p.n = p.n or 1
		if not p.et then
			if w.t < (p.n == 1 and .3 or .12) then obrot(w, G.cel(w, dx, dy), 500 * dt) return end
			p.et, p.t0 = 1, w.t p.q = p.n == 1 and (los(0, 1) < .5 and -1 or 1) or -p.q p.a = G.kat(-dx, -dy) p.r = d p.dl = p.n == 1 and .5 or .42 G.dzwiek("zryw", .8, .8)
		end
		local e = min(1, (w.t - p.t0) / p.dl)
		if p.et == 1 then
			-- łuk 125 stopni dookoła kotka, promień schodzi do trzech klocków
			local x, y = w2(kot.x, kot.y, p.a + p.q * 125 * e, p.r + (3.1 - p.r) * min(1, e * 1.3))
			local ux, uy = x - w.x, y - w.y local u = sqrt(ux * ux + uy * uy)
			if u > .02 then local v = min(u, 21 * dt) w.rot = G.kat(ux, uy) G.rusz(w, ux / u * v, uy / u * v) end
			if g:NextNumber() < dt * 24 then G.kostka(w.x, w.y, .2, KUR[g:NextInteger(1, 3)], 3) end
			if e >= 1 then p.et, p.t0 = 2, w.t w.rot = G.kat(kot.x - w.x + G.zx(w, .15), kot.y - w.y + G.zy(w, .15)) local o = fa > 2 and .36 or .44 Be.stozek(w.x, w.y, w.rot, 44, 4.3, o, sila(w, 22, 28), w, function() G.dzwiek("g_trzask", .9, .8) G.dzwiek("bron", .7, .7) G.wstrzas(3) end) G.dzwiek("g_wilk", .6, 1.2) p.o = o end
		elseif w.t > p.t0 + p.o then
			if not p.sk then p.sk = true p.k = w.t end
			if w.t < p.k + .12 then local u, v = G.kier(w.rot) G.rusz(w, u * 9 * dt, v * 9 * dt) end
			if w.t > p.k + .24 then p.n += 1 p.sk, p.et = nil, nil if p.n <= (fa > 1 and 3 or 2) then dalej(w, "l3pklap") else koniec(w, .3) end end
		end
	end
	-- THE HUNT: ślady kotka świecą, a po chwili wataha biegnie dokładnie jego drogą; kto zrobi pętlę, ten zaplącze ją w kłębek
	function A.l3ptrop(w, dt, dx, dy, d, fa, p)
		if not p.T then p.T = trop() G.dzwiek("g_wycie", 1, 1) end
		obrot(w, G.cel(w, dx, dy), 260 * dt)
		dopisz(p.T, kot.x, kot.y, dt)
		local k = p.T.k
		if k and p.T.t > k.t + TOCZY then G.dzwiek("wielkie", 1, 1) G.wstrzas(8) sypnij(w.x, w.y, 2, 30, { SI, SJ, SC }, 9) Z.ogl(w, 3.8) return end
		if not k and p.T.t > SDL or p.T.t > SDL + SLAD + 1 then dalej(w, "l3puklon") end
	end
	-- ukłon po numerze: publiczność milczy, można bić
	function A.l3puklon(w, dt, dx, dy, d, fa, p) if not p.g and w.t > .3 then p.g = true G.dzwiek("g_liscie", .6, 1.4) end if w.t > 1.7 then Z.odpocznij(w) end end
	-- wycie na głosy: chór siada dookoła i wyje po kolei, na końcu wszyscy razem
	function A.l3pwycie(w, dt, dx, dy, d, fa, p)
		if not p.g then p.g = true w.faza = g:NextInteger(0, 7) p.i = 0 G.dzwiek("drewno", .7, 1.8) end
		local l, n = WYC[fa], fa > 2 and 4 or 3
		local q = l[p.i + 1]
		while q and w.t > q[1] do
			p.i += 1 local x, y, a = chorzysta(w, q[2], n)
			Be.fala(x, y, 1.2, 20, 9.5, sila(w, 20, 25), w, { rot = a, luk = q[3], kolor = u32(SJ) })
			G.dzwiek("g_wycie", .7, ({ .9, 1.12, 1.34, 1.5 })[q[2]]) q = l[p.i + 1]
		end
		local c = l[min(p.i + 1, #l)] local x, y = chorzysta(w, c[2], n) obrot(w, G.kat(x - w.x, y - w.y), 480 * dt)
		if w.t > l[#l][1] + 1.7 then koniec(w, .5) end
	end
	-- FETCH: rzuca batutę jak patyk; wilk leci po nią z drugiego końca polany i odnosi mu ją najkrótszą drogą
	function A.l3pbat(w, dt, dx, dy, d, fa, p)
		p.n = p.n or 1
		if w.t < .42 then obrot(w, G.cel(w, dx, dy), 420 * dt) return end
		if not w.bum then
			w.bum = true w.rot = G.cel(w, dx, dy) G.dzwiek("rzut", .9, 1.2)
			local x, y = dojdzie(w.x, w.y, kot.x + G.zx(w, .35), kot.y + G.zy(w, .35))
			local lot = .6
			Z.poc({ typ = "l3pbatuta", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = x, Y = y, dl = lot, dmg = 0, po = function() Z.poc({ typ = "l3pbatuta", x = x, y = y, dl = .95, stoi = true, kto = w }) end })
			Be.strefa(x, y, 1.6, lot, sila(w, 18, 22), w, function() G.dzwiek("drewno", .8, 1.6) sypnij(x, y, .8, 6, KUR, 5) end)
			-- skąd biegnie: z boku, żeby droga do batuty i droga do pana były dwiema różnymi liniami
			for i = 1, fa > 1 and 2 or 1 do
				local s = i == 1 and (los(0, 1) < .5 and -1 or 1) or -p.s p.s = s
				local a = G.kat(x - w.x, y - w.y) + s * los(70, 110) local l = max(4, Z.brzeg(x, y, a, 13)) local X, Y = w2(x, y, a, l) local b = G.kat(x - X, y - Y)
				Be.pas(X, Y, b, l + 1, 1.05, lot + .35, 0, w, function() local u, v = G.kier(b) G.dzwiek("g_wilk", .7, 1.3) Z.poc({ typ = "l3pwilk", x = X, y = Y, z = 0, vx = u * 20, vy = v * 20, dl = l / 20, r = 1.15, dmg = sila(w, 24, 29), kto = w, przez = true }) end)
				if i == 1 then
					local dw = sqrt((w.x - x) ^ 2 + (w.y - y) ^ 2) local c = G.kat(w.x - x, w.y - y)
					Be.pas(x, y, c, dw, 1.05, lot + .4 + l / 20, 0, w, function() local u, v = G.kier(c) Z.poc({ typ = "l3pwilk", x = x, y = y, z = 0, vx = u * 20, vy = v * 20, dl = max(.1, (dw - 1) / 20), r = 1.15, dmg = sila(w, 24, 29), kto = w, przez = true, po = function() G.dzwiek("klik", .8, .9) end }) end) p.k = lot + .4 + (l + dw) / 20
				end
			end
		end
		if w.t > .42 + p.k + .15 then p.n += 1 if p.n <= (fa > 2 and 3 or 2) then dalej(w, "l3pbat") p.k = nil else koniec(w, .4) end end
	end
	-- SERENADA: pięć falujących linii biegnie przez polanę, po nich lecą nuty; stoi się między liniami (liczy to u siebie każdy gracz, Bo.krok)
	function A.l3pnuty(w, dt, dx, dy, d, fa, p)
		if w.t < .3 then w.rot = G.cel(w, dx, dy) end
		if not p.g then p.g = true G.dzwiek("g_skrzypce", .9, 1) end
		if w.t > NOD and floor((w.t - NOD) / .55) ~= p.b then p.b = floor((w.t - NOD) / .55) G.dzwiek("g_skrzypce", .5, ({ 1, 1.12, 1.26, 1.5, 1.26, 1.12 })[p.b % 6 + 1]) end
		if w.t > NOD + NDL + .5 then koniec(w, .5) end
	end
	function A.l3pbis(w, dt, dx, dy, d, fa, p) if w.t > 1 then local n = w.bis Z.zacznij(w, n) end end
	Bo.RU.l3pwolf = Z.boss({
		A = A, v = 5, stop = 4.4, krok = function(w) G.dzwiek("g_kroki", .4, 1.2) sypnij(w.x, w.y, .6, 2, KUR, 3) end, nie = { oglusz = true, l3ptrop = true },
		po = { [2] = "l3pnuty", [3] = "l3ptrop" }, ryk = function(w) G.dzwiek("g_wycie", 1.3, .7) w.bis = nil end,
		L = { { "l3pklap", 0, 12, 6 }, { "l3ptrop", 0, 40, 9, 1, 25, 5 }, { "l3pwycie", 0, 40, 5, 1, 15, 2 }, { "l3pbat", 4, 40, 5 }, { "l3pnuty", 0, 40, 6, 2, 13 } },
	})
	-- dobosz: maszeruje w rytm, z bliska wali w bęben, aż dmucha, z daleka rzuca trzy żołędzie: ra, ta, ta
	function Bo.RU.l3pdobosz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l3pbeb" then
			if w.t < .5 then obrot(w, G.cel(w, dx, dy), 260 * dt) end
			local k = floor(w.t / .16) if k ~= w.bi and w.t < .5 then w.bi = k G.dzwiek("werbel", .4, 1.4 + k * .1) end
			if w.t > .5 and not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 40, 4.6, .32, sila(w, 18, 23), w, function() G.dzwiek("werbel", .9, .7) G.dzwiek("wielkie", .4, 1.8) local u, v = G.kier(w.rot) sypnij(w.x + u * 2, w.y + v * 2, 1, 6, KUR, 6) end) end
			if w.t > 1.15 then w.bum = nil nowyStan(w, "stoi") w.odp = los(.6, 1.2) end
		elseif w.stan == "l3pzol" then
			obrot(w, G.cel(w, dx, dy), 200 * dt) w.ile = w.ile or 0
			if w.ile < 3 and w.t > .3 + w.ile * .28 then
				w.ile += 1 local e = ({ .55, .85, 1.12 })[w.ile] local x, y = G.wolne(w.x + dx * e + G.zx(w, .2), w.y + dy * e + G.zy(w, .2)) G.dzwiek("werbel", .5, 1.2 + w.ile * .15)
				table.insert(poc, { typ = "l3pzoladz", x = w.x, y = w.y, z = 1.5, X0 = w.x, Y0 = w.y, X = x, Y = y, t = 0, dl = .62, dmg = 0 }) Be.strefa(x, y, 1.35, .62, sila(w, 15, 20), w, function(X, Y) G.dzwiek("drewno", .5, 1.5) sypnij(X, Y, .7, 5, { PAL.skoraj, PAL.pien, PAL.buryp }, 6) end)
			end
			if w.t > 1.5 then w.ile = nil nowyStan(w, "stoi") w.odp = los(1.1, 1.9) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1)) - dt) obrot(w, G.cel(w, dx, dy), 340 * dt)
			if d < 3.6 and w.odp <= 0 then w.bum, w.bi = nil, nil nowyStan(w, "l3pbeb") return end
			if d > 4.2 and d < 9.5 and w.odp <= 0 then w.ile = nil nowyStan(w, "l3pzol") return end
			if d > 7 or d > 3 and w.odp < .5 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) local k = floor(w.faza / 2) if k ~= w.kro then w.kro = k if g:NextNumber() < .3 then G.dzwiek("werbel", .18, 1.6) end end else w.stan = "stoi" end
		else return true end
	end
end

-- ---------- który obrazek ----------
function Bo.rysuj(w, duszek, czas, r)
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	if w.typ == "l3pdobosz" then
		local f = st == "idzie" and 4 + floor(w.faza) % 4 or st == "l3pbeb" and (t < .5 and 9 + floor(t / .08) % 2 or t < .78 and 8 or 11) or st == "l3pzol" and (t > .25 and t < 1.1 and floor((t - .3) / .14) % 2 == 0 and 12 or 9 + floor(t * 8) % 2) or floor(czas * 3 + w.x) % 4
		return duszek(`l3pdob{r}{f}`, Bo.dobosz, r * 22.5, f)
	end
	fa = fa > 2 and 3 or 1
	local an, f, bez = "stoi", floor(czas * 3) % 4, nil
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8
	elseif st == "scena" then an, f, bez = w.an or "stoi", w.fr or f, w.bez or nil if an == "pada" then return duszek(`l3pwolfpada{r}{f}`, Bo.padl, r * 22.5, f) end
	elseif st == "l3pklap" then
		local p = w.p local et = p and p.et
		if not p then an, f = "bieg", floor(czas * 14) % 4 elseif et == 1 then an, f = "bieg", floor(t * 14) % 4 elseif et == 2 then an, f = "klap", p.sk and 1 or 0 else an, f = "czai", floor(t * 9) % 2 end
	elseif st == "l3ptrop" then an, f = "dyryguj", floor(t * 9) % 8 if t < 1.5 then an, f = "wskazuje", floor(t * 8) % 2 end
	elseif st == "l3pwycie" or st == "l3pnuty" then an, f = "dyryguj", floor(t * 8) % 8
	elseif st == "l3pbat" then an, f = "rzuca", t < .42 and 0 or 1 bez = t > .42 or nil if t > .9 then an, f = "stoi", 1 end
	elseif st == "l3puklon" or st == "l3pbis" then an, f = "uklon", (t < .15 or t > (st == "l3pbis" and .7 or 1.4)) and 0 or 1
	elseif st == "ryczy" then an, f = "ryczy", floor(czas * 8) % 4
	elseif st == "oglusz" then an, f = "oglusz", floor(t * 5) % 2 end
	return duszek(`l3pwolf{an}{r}{f}{fa}{bez and 1 or 0}`, Bo.wolf, r * 22.5, an, f, fa, bez)
end
-- ---------- u każdego gracza: wataha na tropie, chór i pięciolinia ----------
local pat, T, gry = W.patrz("l3pwolf"), nil, 0 -- T = trop mojego kotka
function Bo.czysc() Bo.w, T = nil, nil end
-- ile wilków biegnie i gdzie jest i-ty (0 = przewodnik); przed startem wyskakują zza dyrygenta
local function wilk(w, i)
	local t = T.t - SLAD - i * SPOZ
	if t < -1 then return nil end
	if t < 0 then local s = T.s[1] if not s then return nil end local e = t + 1 return w.x + (s.x - w.x) * e, w.y + (s.y - w.y) * e, Bo.G.kat(s.x - w.x, s.y - w.y), sin(e * pi) * 1.2 end
	local x, y = gdzie(T, t) if not x then return nil end
	local X, Y = gdzie(T, t + .1) local a = Bo.G.kat(X - x, Y - y) if (X - x) ^ 2 + (Y - y) ^ 2 < .001 then a = Bo.G.kat(Bo.kot.x - x, Bo.kot.y - y) end
	return x, y, a, 0
end
function Bo.krok(wrogowie, G, dt)
	local s = pat(wrogowie) local w, kot = s.w, Bo.kot
	Bo.w = w gry = max(0, gry - dt)
	if not w or w.hp <= 0 then T = nil return end
	if s.nowy then
		if s.st == "l3ptrop" then T, gry = trop(), 0 W.baner("THE HUNT IS ON!", "cross your own trail to tie the pack in a knot", CZ)
		elseif s.st == "l3pbis" then W.baner("ENCORE!", "once more, with teeth", ZL) end
		if s.st ~= "l3ptrop" then T = nil end
	end
	if T then
		if not (T.k and T.t > T.k.t) then
			if T.t < SDL - .6 or T.k then dopisz(T, kot.x, kot.y, dt) else T.t += dt end
			if T.k and not T.kd then T.kd = true G.dzwiek("wezel", .9, 1.6) end
			for i = 0, SILE[w.fazaB or 1] - 1 do
				local x, y = wilk(w, i)
				if x and T.t - SLAD - i * SPOZ > 0 and gry <= 0 and kot.hp > 0 and kot.niet <= 0 and kot.anim ~= "zryw" and (kot.x - x) ^ 2 + (kot.y - y) ^ 2 < SOD ^ 2 then
					gry = .8 local a, b = kot.x - x, kot.y - y local d = max(.1, sqrt(a * a + b * b)) G.boli(Bo.sila(w, 21, 26), a / d, b / d, 7, w) G.dzwiek("g_trzask", .7, 1.1)
				end
			end
			if T.t > SLAD and floor(T.t / .24) ~= T.lap then T.lap = floor(T.t / .24) G.dzwiek("g_kroki", .3, 1.7) end
		else
			T.t += dt
			if not T.wez then T.wez = true G.dzwiek("g_piskK", 1.1, .7) G.dzwiek("wielkie", .7, 1.4) G.wstrzas(5) Bo.sypnij(T.k.x, T.k.y, 1.6, 24, { SI, SJ, PAL.blyskj }, 9) end
		end
	end
	if s.st == "l3pnuty" and s.t > NOD and s.t < NOD + NDL and gry <= 0 and kot.hp > 0 and kot.niet <= 0 and kot.anim ~= "zryw" then
		local ux, uy = G.kier(w.rot)
		local a, b = kot.x - w.x, kot.y - w.y
		for q = 1, (w.fazaB or 1) > 2 and -1 or 1, -2 do
			local l, m = (a * ux + b * uy) * q, (-a * uy + b * ux) * q
			if l > 1 and l < 20 then
				for i = -2, 2 do
					if abs(m - linia(i, l, s.t)) < .55 and l < (s.t - NOD) * NV then
						local u = ((s.t - NOD) * NV - l - (i % 2) * NCO * .5) % NCO if u > NCO * .5 then u -= NCO end
						if abs(u) < .75 then gry = .55 G.boli(Bo.sila(w, 15, 19), ux * q, uy * q, 5, w) G.dzwiek("g_skrzypce", .5, .6) return end
					end
				end
			end
		end
	end
end
function Bo.duszki(dodaj, duszek, czas)
	local w = Bo.w
	if not w or w.hp <= 0 then return end
	local st, t = w.stan, w.t
	if T then
		local ko = T.k and T.t - T.k.t or -1
		if ko < 0 then
			for i = 0, SILE[w.fazaB or 1] - 1 do local x, y, a, z = wilk(w, i) if x then local f = floor(a / 22.5 + .5) % 16 * 4 + floor(czas * 13 + i) % 4 dodaj(duszek("bel3pwilk" .. f, Bo.POC.l3pwilk, f), { x = x, y = y }, z or 0) end end
		else local e = min(1, ko / TOCZY) local f = floor(ko * 16) % 8 dodaj(duszek("l3pkleb" .. f, Bo.klebek, f), { x = T.k.x + (w.x - T.k.x) * e, y = T.k.y + (w.y - T.k.y) * e }, abs(sin(e * pi * 2)) * 1.4) end
	elseif st == "l3pwycie" then
		local fa = w.fazaB or 1 local l, n = WYC[fa], fa > 2 and 4 or 3
		for i = 1, n do
			local x, y, a = chorzysta(w, i, n) local an, f = "siad", floor(czas * 4 + i) % 2
			for _, q in l do if q[2] == i then if t > q[1] - .45 and t < q[1] then an, f = "wdech", 0 elseif t >= q[1] and t < q[1] + .6 then an, f = "wyje", floor(t * 12) % 2 end end end
			local e = min(1, t / .5) local r = floor(a / 22.5 + .5) % 16
			if e < 1 then local b = (r + 8) % 16 * 4 + floor(t * 14) % 4 dodaj(duszek("bel3pwilk" .. b, Bo.POC.l3pwilk, b), { x = w.x + (x - w.x) * e, y = w.y + (y - w.y) * e }, 0) else dodaj(duszek(`l3pchor{an}{r}{f}`, Bo.chor, r * 22.5, an, f), { x = x, y = y }, 0) end
		end
	elseif st == "l3pnuty" and t > NOD then
		local a = math.rad(w.rot) local ux, uy = sin(a), -cos(a) local dl, s = t - NOD, max(0, t - NOD - NDL + 1.6)
		for q = 1, (w.fazaB or 1) > 2 and -1 or 1, -2 do
			for i = -2, 2 do
				for n = 0, 6 do
					local l = (dl * NV - (i % 2) * NCO * .5) - (floor((dl * NV - (i % 2) * NCO * .5) / NCO) - n) * NCO
					if l > 1 and l < 20 and l <= dl * NV and l > s * NV - 4 then local m = linia(i, l, t) local f = i % 2 * 2 + floor(t * 5 + n) % 2 dodaj(duszek("bel3pnuta" .. f, Bo.nuta, f), { x = w.x + (ux * l - uy * m) * q, y = w.y + (uy * l + ux * m) * q }, .5) end
				end
			end
		end
	end
end
function Bo.podloga(ekran, O)
	local w = Bo.w
	if not w or w.hp <= 0 then return end
	local st, t = w.stan, w.t
	if T then
		local od = T.t - SLAD - (SILE[w.fazaB or 1] - 1) * SPOZ
		local c1, c2 = O.c(PAL.blyskj), O.c(PAL.czerc)
		for i, q in T.s do
			if q.do_ > od and i > 1 then
				local a = T.s[i - 1] local dx, dy = q.x - a.x, q.y - a.y local d = max(.1, sqrt(dx * dx + dy * dy)) local b = (i % 2 * 2 - 1) * .26
				local X, Y = ekran(q.x - dy / d * b, q.y + dx / d * b) O.krag(X, Y, .36, 1, c2) O.krag(X, Y, .24, 1, c1)
			end
		end
		if T.k then local X, Y = ekran(T.k.x, T.k.y) local e = .5 + .5 * sin(T.t * 16) O.krag(X, Y, 1.2 + e * .3, 0, O.c(CZ)) O.krag(X, Y, .7, 1, O.c(e > .5 and CZ or PAL.blyskj)) end
	elseif st == "l3pwycie" then
		local fa = w.fazaB or 1
		for _, q in WYC[fa] do if t > q[1] - .6 and t < q[1] then local x, y, a = chorzysta(w, q[2], fa > 2 and 4 or 3) local X, Y = ekran(x, y) O.luk(X, Y, a, q[3], .6, 20, 0, O.c(CZ)) O.luk(X, Y, a, q[3], .6, .8 + 4 * (1 - (q[1] - t) / .6), 1, O.c(PAL.czerj)) end end
	elseif st == "l3pnuty" and t > .3 then
		local a = math.rad(w.rot) local ux, uy = sin(a), -cos(a) local dl = min(20, (t - .3) * 34) local gas = t > NOD + NDL
		for q = 1, (w.fazaB or 1) > 2 and -1 or 1, -2 do
			for i = -2, 2 do
				local X0, Y0
				for l = 1, floor(dl), 1 do
					local m = linia(i, l, t) local X, Y = ekran(w.x + (ux * l - uy * m) * q, w.y + (uy * l + ux * m) * q)
					if X0 then O.rysa(X0, Y0, X, Y, gas and 1 or 2, O.c(t < NOD and CZ or INK)) end X0, Y0 = X, Y
				end
			end
		end
	end
end
Bo.POCISKI = { "l3pwilk", "l3pbatuta", "l3pzoladz", "l3pnuta", "l3pperuka" }
function Bo.pocisk(p)
	if p.typ == "l3pwilk" then p.fr = function(q) return floor((math.deg(math.atan2(q.vx or 0, -(q.vy or 0))) % 360) / 22.5 + .5) % 16 * 4 + floor(q.t * 14) % 4 end
	elseif p.typ == "l3pbatuta" then p.fr = function(q) return q.stoi and 8 + floor(q.t * 12) % 2 or floor(q.t * 16) % 8 end
	elseif p.typ == "l3pperuka" then p.fr = function(q) return floor(q.t * 8) % 8 end
	else p.fr = function(q) return floor(q.t * 10) % 4 end end
end

-- ---------- wejście na arenę ----------
-- chór wbiega i siada w rzędzie, maestro wychodzi z boku, kłania się, stuka batutą i wszyscy wyją
Bo.SCENKA = { dl = 5, im = 3.2, f = function(w, t, N)
	local G = N.G
	w.rot, w.stan, w.bez = 45, "scena", nil
	local e = max(0, min(1, (t - .7) / 1)) e = e * (2 - e)
	w.x, w.y = w.dx + (1 - e) * 5, w.dy - (1 - e) * 5
	if N.raz("chor") then
		G.dzwiek("g_kroki", .8, 1.5)
		for i = 0, 3 do
			local X, Y = w.dx + (i - 1.5) * 2.4 - 2, w.dy + (i - 1.5) * 2.4 + 2
			table.insert(G.poc(), { wy = true, typ = "l3pwilk", x = X - 7, y = Y + 5, z = 0, X0 = X - 7, Y0 = Y + 5, X = X, Y = Y, t = 0, dl = .7 + i * .08, fr = function(q) return 5 * 4 + floor(q.t * 14) % 4 end, po = function(x, y)
				table.insert(G.poc(), { wy = true, typ = "l3psiad", x = x, y = y, z = 0, t = 0, dl = 5 - .7 - i * .08, stoi = true, fr = function(q) return q.t > 2.5 and 2 + floor(q.t * 9 + i) % 2 or q.t > 2.2 and 4 or floor(q.t * 4 + i) % 2 end })
			end })
		end
	end
	if t < 1.7 then w.an, w.fr = "idzie", floor(t * 10) % 8 if t < .7 then w.an, w.fr = "stoi", 0 end w.ukr = t < .7 or nil w.rot = 225 if t >= .7 then w.rot = 315 end
	elseif t < 2.4 then w.ukr = nil w.an, w.fr = "uklon", (t < 1.85 or t > 2.25) and 0 or 1
	elseif t < 3.1 then w.an, w.fr = "wskazuje", floor(t * 9) % 2 for i = 0, 2 do if t > 2.45 + i * .2 and N.raz("stuk" .. i) then G.dzwiek("drewno", .8, 1.9) end end
	else w.an, w.fr = "ryczy", floor(t * 9) % 4 if N.raz("ryk") then G.dzwiek("g_wycie", 1.4, .8) G.dzwiek("g_wycie", .9, 1.2) G.wstrzas(8) G.krag(w.x, w.y, 8, .7) N.pyl(w.x, w.y, 2.4, 24, { PAP, ZL, PAL.l3smuga }, 9) end end
end }
Bo.POC.l3psiad = function(f) return Bo.chor(45, ({ [0] = "siad", "siad", "wyje", "wyje", "wdech" })[f], f % 2) end
-- ---------- pokonany ----------
-- peruka spada, pod nią łysina; maestro zakrywa ją łapami, a szczeniak porywa perukę i ucieka
Bo.PADA = { dl = 4.6, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y, w.an, w.ukr = "scena", 45, 0, w.sx, w.sy, "pada", nil
	w.fr = t < .9 and floor(t * 6) % 2 or t < 3 and 2 + floor(t * 5) % 2 or 4
	local X, Y = w.x + 2.6, w.y - 3
	if t > .8 and N.raz("per") then G.dzwiek("g_pop", 1, 1.2) G.dzwiek("g_piskK", .9, .8) table.insert(G.poc(), { wy = true, typ = "l3pperuka", x = w.x, y = w.y, z = 4.6, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .7, fr = function(q) return floor(q.t * 10) % 8 end, po = function(x, y) G.dzwiek("szmata", .8, 1.2) table.insert(G.poc(), { wy = true, typ = "l3pperuka", x = x, y = y, z = 0, t = 0, dl = .75, stoi = true, fr = function() return 0 end }) end }) end
	if t > 1.7 and N.raz("pies") then G.dzwiek("g_wilk", .7, 1.7) table.insert(G.poc(), { wy = true, typ = "l3pwilk", x = X + 7, y = Y + 1, z = 0, X0 = X + 7, Y0 = Y + 1, X = X, Y = Y, t = 0, dl = .55, fr = function(q) return 48 + floor(q.t * 14) % 4 end, po = function(x, y)
		G.dzwiek("klik", .8, .8) for _, k in { { "l3pwilk", 0 }, { "l3pperuka", 1.3 } } do table.insert(G.poc(), { wy = true, typ = k[1], x = x, y = y, z = k[2], t = 0, vx = -9, vy = -5, dl = 1.3, dmg = 0, przez = true, r = 0, fr = function(q) return k[2] == 0 and 13 * 4 + floor(q.t * 14) % 4 or 0 end }) end
	end }) end
	if t > 3 and N.raz("pad") then G.dzwiek("cialo", 1, .8) G.wstrzas(6) N.pyl(w.x, w.y, 2.2, 24, { PAP, FR, SI }, 7) end
	if t > 3.4 and N.raz("ork") then G.dzwiek("g_skrzypce", .8, .5) end
end }
return Bo
