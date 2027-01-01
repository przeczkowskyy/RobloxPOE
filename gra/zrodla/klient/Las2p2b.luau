--!native
--!optimize 2
-- Boss drugiego poziomu bagien: LANTERN JACK, bagienna żabnica w żółtym sztormiaku. Latarnia na wędce to jego oko, wabik i kiścień; gdy ją wypuszcza, bagno zasnuwa trująca mgła i bezpiecznie jest tylko w świetle.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Lasp)
local Bo = { T = {}, RU = {}, POC = {} }
local kr, reka = W.kr, W.reka
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local SK, SC, SJ = PAL.l2pryb, PAL.l2prybc, PAL.l2prybj -- skóra
local ZO, ZC = PAL.zloto, PAL.zlotoc -- sztormiak
local g = W.g

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- latarnia; j = 0 zgaszona, 1 świeci, 2 mruga i szczerzy zęby (fałszywa)
local function latarnia(o, j)
	o:m(0, 0, 0, 3.8, 3.8, .8, PAL.latarnia) o:m(0, 0, .8, 3, 3, 3.4, j == 1 and PAL.swiatlo or j == 2 and PAL.l2sluz or PAL.mrokj) if j == 1 then o:m(0, 0, 1.3, 3.2, 3.2, 2.2, PAL.blyskj) end
	if j == 2 then for q = -1, 1, 2 do o:m(q * .8, -1.6, 2.8, .7, .4, .8, INK) end o:m(0, -1.6, 1.4, 2, .4, .8, INK) for i = -1, 1 do o:m(i * .6, -1.8, 1.7, .3, .3, .5, PAP) end end
	for x = -1, 1, 2 do for y = -1, 1, 2 do o:m(x * 1.6, y * 1.6, .8, .6, .6, 3.4, PAL.latarnia) end end
	kr(o, 0, 0, 4.2, 4.6, .8, ZC) kr(o, 0, 0, 5, 2.6, .9, PAL.latarnia) o:m(0, 0, 5.9, 1.4, .5, 1, PAL.stal)
end
local function poza(an, f)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	-- z = wysokość, pr = pochylenie, us = otwarta paszcza, wa = pochylenie wędki w przód, wb = w bok, ln = długość łańcucha, ko = pochylenie łańcucha, oc = oczy (0 normalne, 1 zmrużone, 2 krzyżyki, 3 wielkie)
	local P = { z = 2.4 + s4 * .25, pr = -8, tu = 0, no = 0, us = .3, wa = 16, wb = 26, ln = 2, ko = 0, oc = 0, r = { 14, 34, 30 }, l = { 14, 34, 30 }, nr = 0, nl = 0, ogon = s4 * 10 }
	if an == "stoi" then P.wb = 26 + s4 * 4 P.ko = s4 * 6
	elseif an == "idzie" then local a = f / 8 * 2 * pi P.nr, P.nl = sin(a) * 2.4, -sin(a) * 2.4 P.z = 2.4 + abs(cos(a)) * .8 P.no = sin(a) * 7 P.wb = 24 - sin(a) * 12 P.ko = cos(a) * 14 P.r, P.l = { sin(a) * 30, 34, 20 }, { -sin(a) * 30, 34, 20 }
	elseif an == "kis" then -- 0 lewy zamach, 1 prawy, 2 nad głową, 3 uderzenie
		P.us = .7 P.oc = 1
		if f == 3 then P.wa = 62 P.pr = 16 P.ln = 5 P.ko = -34 P.us = 1 else P.wa = -44 P.wb = f == 0 and -50 or f == 1 and 50 or 0 P.pr = -20 P.tu = f == 0 and -20 or f == 1 and 20 or 0 P.ln = 3 P.ko = 40 end P.r, P.l = { -20, 60, 10 }, { -20, 60, 10 }
	elseif an == "wypuszcza" then P.wa = -30 + f * 24 P.us = .9 P.oc = 3 P.pr = -22 P.r, P.l = { 130, 40, 0 }, { 130, 40, 0 } P.z = 3
	elseif an == "czai" then P.oc = 3 P.us = .15 + abs(s4) * .5 P.pr = 6 P.r, P.l = { 70, -4, 80 }, { 70, -4, 80 } P.wa = -20 P.z = 1.8
	elseif an == "zarzuca" then if f == 0 then P.wa = -58 P.pr = -20 P.ln = 1 P.us = .2 else P.wa = 52 P.pr = 12 P.us = .8 P.ln = 1 end P.oc = 1 P.r, P.l = f == 0 and { 120, 20, 40 } or { 60, 10, 10 }, { 20, 50, 20 }
	elseif an == "zwija" then P.wa = 34 + s4 * 6 P.pr = -24 P.us = .6 + abs(s4) * .3 P.r = { 70 + s4 * 14, 0, 60 + s4 * 14 } P.l = { 80, -10, 50 } P.oc = 1 P.ln = 1
	elseif an == "blysk" then P.wa = 24 + f * 6 P.ln = 1 P.pr = -14 P.r, P.l = { 104, 6, 30 }, { 104, 6, 30 } P.oc = f % 2 == 0 and 1 or 3 P.us = f == 3 and 1 or .5 P.jas = true
	elseif an == "kreci" then local a = f / 4 * 2 * pi P.r = { 60 + sin(a) * 24, 10, 50 + cos(a) * 24 } P.l = { 30, 40, 20 } P.pr = 12 P.wa = -30 P.oc = 1 P.no = s4 * 4
	elseif an == "gwizd" then P.r = { 96, -26, 60 } P.us = .15 P.oc = f % 2 P.l = { -10, 40, 10 } P.pr = -14
	elseif an == "ryczy" then P.us = 1.3 P.oc = 3 P.pr = -26 P.wa = -10 + s4 * 14 P.wb = s4 * 24 P.ko = s4 * 30 P.r, P.l = { 60, 80 + s4 * 10, 0 }, { 60, 80 - s4 * 10, 0 } P.z = 3 + abs(s4) * .6
	elseif an == "wola" then P.wa = 40 P.us = 0 P.oc = f % 2 == 0 and 3 or 0 P.r, P.l = { 80, -20, 40 }, { 80, -20, 40 }
	elseif an == "oglusz" then P.z = 1 P.oc = 2 P.us = .6 P.pr = 6 P.no = f == 0 and 9 or -8 P.wa = 34 P.wb = f == 0 and 20 or -20 P.ko = f == 0 and 24 or -24 P.r, P.l = { 0, 44, 0 }, { 0, 44, 0 } P.jez = true end
	return P
end
-- bez = latarnia poza wędką; fa 3 = pęknięte szkło i podarty sztormiak
function Bo.jack(rot, an, f, fa, bez)
	local o = R.model(rot, 2.3)
	local P = poza(an, f)
	for q = -1, 1, 2 do
		local y = q > 0 and -P.nr or -P.nl local z = max(0, (q > 0 and P.nr or P.nl) * .5)
		o:m(q * 2.8, y, z + .6, 2.8, 2.8, P.z + 1.4, PAL.l2skor) o:m(q * 2.8, y - .8, z, 3.2, 4.6, 1.4, PAL.l2skor) o:m(q * 2.8, y - .8, z, 3.4, 4.8, .6, INK) o:m(q * 2.8, y, z + P.z + 1, 3.3, 3.3, .9, PAL.l2skorj)
	end
	local b = o:at(0, 0, P.z * .1 + .1, P.tu, 1, P.pr, P.no)
	-- ogon rybi z tyłu
	local og = b:at(0, .42, .2, P.ogon, 1, -20) og:m(0, 1.6, 0, 2.6, 4, 2.6, SK) og:m(0, 4.4, -1.4, 1, 3, 5.4, SC) og:m(0, 5.4, 2.6, .9, 2.4, 2, SC) og:m(0, 5.4, -2.6, .9, 2.4, 2, SC)
	-- tułów, czyli sama głowa: żuchwa z zębami wysunięta przed wszystko
	kr(b, 0, .6, 0, 9.4, 2, SC, 8.4) kr(b, 0, .6, 1.6, 11, 3, SK, 9.4)
	b:m(0, -2.6, .4, 10, 6, 2.6, SJ) b:m(0, -3.4, 1.2, 9.4, 6, 2, SK) b:m(0, -2, -.2, 7, 4.6, 1, SJ)
	local us = .8 + P.us * 3
	b:m(0, -1, 3, 9.4, 6.6, us + .4, PAL.czerc) b:m(0, 1.6, 3, 9.8, 4, us + .6, INK) if P.us > .5 then b:m(0, -2.4, 3.1, 4, 4, .7, PAL.czerj) end
	for i = -3, 3 do local h = i % 2 == 0 and 2.2 or 1.4 b:m(i * 1.4, -6 + abs(i) * .12, 3, .8, .8, h, PAP) if i % 2 == 0 then b:m(i * 1.4, -6 + abs(i) * .12, 3 + h, .5, .5, .5, PAP) end end
	for q = -1, 1, 2 do for i = 0, 1 do b:m(q * 4.8, -4 + i * 2.2, 3, .8, .8, 1.5, PAP) end end
	if P.jez then b:m(1.6, -6.4, 2.6, 2.4, 2.4, .8, PAL.czerj) b:m(1.6, -7.4, .2, 2.4, .7, 2.8, PAL.czerj) end
	-- górna połowa z oczami
	local h = b:at(0, .3, .32 + us * .1, 0, 1, P.us * 14)
	h:m(0, -2.6, 0, 10.6, 9, 2.4, SK) kr(h, 0, -2.4, 2.2, 10, 2.4, SK, 8.6) h:m(0, -6.9, .1, 9.4, .5, .6, SC) for i = -3, 3 do h:m(i * 1.3 + .3, -6.6, -.9, .6, .6, 1, PAP) end
	for q = -1, 1, 2 do
		local x, y = q * 3.1, -6.9
		if P.oc == 2 then for i = -1, 1, 2 do h:at(x * .1, y * .1 - .02, .24, 0, 1, 0, i * 45):m(0, 0, -1.5, .7, .5, 3, PAP) end
		else local r = P.oc == 3 and 3.6 or 3 h:m(x, y, 1, r, .7, r, INK) h:m(x, y - .3, 1.3, r - .8, .6, r - .8, P.oc == 1 and PAL.czerj or PAL.blyskj) h:m(x - q * .4, y - .6, 1.7, P.oc == 3 and .7 or 1, .4, P.oc == 3 and .7 or 1.2, INK) if P.oc < 2 then h:at(x * .1, y * .1 - .05, P.oc == 1 and .33 or .38, 0, 1, 0, q * 16):m(0, 0, 0, 3.8, .8, 1, SC) end end
		h:m(q * 5.3, -3, .6, .4, 1, 1, SC) h:m(q * 5.3, -1, 1.4, .4, .8, .8, SC)
		h:m(q * .7, -7, .9, .5, .4, .4, INK)
	end
	-- sztormiak: peleryna na plecach, kołnierz i kapelusz z długim tylnym rondem
	kr(b, 0, 2.2, .4, 11.4, 3.6, ZO, 7.6) b:m(0, 5.4, -1.2, 9.6, 1.6, 6.4, ZO) for q = -1, 1, 2 do b:m(q * 5.4, .6, -.6, 1.2, 6, 5.4, ZO) b:m(q * 5.8, -1.8, 1.2, .6, 1, 1, ZC) end b:m(0, 6.2, -1.2, 9.8, .6, 1, ZC) if fa > 2 then b:m(-3, 6.1, -.6, 2, .8, 2, SC) b:m(5.9, 2, 0, .6, 1.6, 2, SC) end
	kr(h, 0, -1.2, 4.4, 11.4, .9, ZO, 9.6) h:m(0, 4.4, 3.6, 8.4, 3.4, .9, ZO) h:m(0, 5.8, 2.6, 7.4, 1.6, 1.2, ZC) kr(h, 0, -1, 5.2, 7.8, 2, ZO) kr(h, 0, -1, 7, 5.6, 1, ZO) kr(h, 0, -1, 5.2, 8.1, .8, ZC)
	-- płetwy zamiast rąk, w rękawach
	for q = -1, 1, 2 do local c = q > 0 and P.r or P.l local d = reka(b, q, .56, -.06, .34, c[1], c[2], c[3], 2.6, 2.6, 2.4, ZO, ZO) d:m(0, 0, -.6, 2.8, 2.8, .9, ZC) d:m(0, 0, -2.8, 2, 3, 2.4, SK) for i = -1, 1 do d:m(0, i * 1.1, -4, 1.2, .8, 1.6, SJ) end end
	-- wędka z czoła: pięć kawałków, każdy bardziej wygięty, na końcu łańcuch i latarnia
	local w = h:at(0, -.42, .5, 0, 1, P.wa * .5, P.wb * .5)
	for i = 1, 5 do w:m(0, 0, 0, 1.3 - i * .12, 1.3 - i * .12, 3.4, i % 2 == 0 and SC or SK) w = w:at(0, 0, .31, 0, 1, P.wa * .36 + 13, P.wb * .2) end
	w:m(0, 0, -.2, 1.4, 1.4, 1.2, SJ)
	-- łańcuch zwisa: odkręcamy przechył wędki, żeby latarnia wisiała prosto
	local razem = P.wa * .5 + (P.wa * .36 + 13) * 5 + P.pr + P.us * 14
	local c = w:at(0, 0, .04, 0, 1, -razem + P.ko, -P.wb * 1.5 - P.no)
	if not bez then
		for i = 1, floor(P.ln * 1.4) do c:m(0, 0, -i * 1.1, i % 2 == 0 and .5 or 1, i % 2 == 0 and 1 or .5, 1, PAL.stal) end
		local l = c:at(0, 0, -(P.ln * 1.5 + 6.4) * .1, 0, P.jas and 1.25 or 1.05) latarnia(l, 1) if fa > 2 then l:m(.6, -1.8, 1.4, .3, .3, 2, INK) l:m(1, -1.8, 2.6, 1.4, .3, .3, INK) end
		if P.jas then for i = 0, 7 do local a = i * pi / 4 l:at(0, -.2, .24, 0, 1, 0, i * 45):m(0, 0, 3.4 + f % 2, .8, .5, 1.8, i % 2 == 0 and PAL.blyskj or PAP) end end
	end
	if an == "oglusz" then for i = 0, 3 do local a = i * pi / 2 + f * .7 h:m(cos(a) * 6.6, sin(a) * 6 - 1, 9 + i % 2, 1.4, 1.4, 1.4, i % 2 == 0 and PAL.blyskj or PAP) end end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- pokonany: f 0-2 kurczy się i blednie, 3 leży zwinięty w sztormiaku, z kapelusza wystaje mała rybka (4), macha płetwą
function Bo.padl(rot, f)
	if f < 3 then return Bo.jack(rot, "oglusz", f % 2, 3, true) end
	local o = R.model(rot, 2.3)
	kr(o, 0, 0, 0, 12.4, 1.2, ZO, 10.4) kr(o, .4, .4, 1.1, 9, .9, ZC, 7) o:m(-5.6, 2, 0, 5, 2.6, 1.1, ZO) o:m(6, 1, 0, 5, 2.6, 1.1, ZO) for q = -1, 1, 2 do o:at(q * .36, .62, 0, q * 24):m(0, 0, 0, 3, 4.8, 1.8, PAL.l2skor) end
	local h = o:at(0, -.1, .2, 0, 1, f == 4 and -10 or 0) kr(h, 0, 0, 0, 11.4, .9, ZO, 9.6) kr(h, 0, .2, .8, 7.8, 2.2, ZO) kr(h, 0, .2, 2.8, 5.6, 1, ZO) kr(h, 0, .2, .8, 8.1, .8, ZC)
	if f == 4 then -- cały ten potwór był w środku taki mały
		local r = o:at(0, -.66, .1) kr(r, 0, 0, 0, 4, 2.6, SK) r:m(0, -1.6, .4, 3.2, 1.4, .8, SJ) for i = -1, 1 do r:m(i * .9, -2.2, 1, .5, .4, .7, PAP) end for q = -1, 1, 2 do r:m(q * 1, -2, 1.6, 1.2, .4, 1.1, PAP) r:m(q * .9, -2.3, 1.7, .6, .3, .7, INK) r:m(q * 2.4, .2, 1, 1.4, .8, 1.4, SC) end r:m(0, -.4, 2.6, .5, .5, 2, SC) r:m(0, -1.4, 4, .5, 2, .5, SC) r:m(0, -2.2, 3.2, 1.1, 1.1, 1.1, PAL.blyskj)
	end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- LAMP CRAB: krab pustelnik w latarni zamiast muszli. f 0-3 stoi, 4-7 drepcze bokiem, 8, 9 szczypie, 10, 11 schowany, latarnia się rozpala
function Bo.krab(rot, f)
	local o = R.model(rot, 1.75)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	local chod, szcz, ukr = f > 3 and f < 8, f == 8 or f == 9, f > 9
	if not ukr then
		for q = -1, 1, 2 do
			for i = 0, 2 do local k = chod and ({ .8, 0, -.8, 0 })[(f + i) % 4 + 1] or 0 o:at(q * .26, -.1 + i * .16, .2, q * (20 - i * 24)):m(q * 1.6, 0, max(0, k), 3.4, .9, .9, PAL.czerj) o:at(q * .26, -.1 + i * .16, 0, q * (20 - i * 24)):m(q * 3.4, 0, max(0, k), .9, .9, 2.4, PAL.czer) end
			-- szczypce
			local a = szcz and (f == 8 and -1.4 or 2) or 0 o:m(q * 2.6, -3.4 - a * .5, 1.4, 1.2, 2.4, 1.2, PAL.czerj) o:m(q * 2.8, -5.4 - a, 1.2, 2.6, 2.6, 2, PAL.czer) o:m(q * 2.2, -7.2 - a, 1.4, .9, 1.6, 1.4, PAL.czerj) o:m(q * (szcz and f == 8 and 3.8 or 3.3), -7.2 - a, 1.4, .9, 1.6, 1.4, PAL.czerj)
			-- oczy na słupkach
			o:m(q * 1.3, -3.4, 3, .7, .7, 1.8 + s4 * .3, PAL.czer) o:m(q * 1.3, -3.6, 4.4 + s4 * .3, 2.1, 1.4, 2.1, INK) o:m(q * 1.3, -4.2, 4.7 + s4 * .3, 1.5, .5, 1.5, PAP) o:m(q * 1.1, -4.5, 5 + s4 * .3, .7, .3, .9, INK)
		end
		o:m(0, -2.2, .8, 4.6, 3, 2.6, PAL.czerj) o:m(0, -3.8, 1.6, 2, .4, .6, INK)
	end
	local l = o:at(0, ukr and 0 or .22, ukr and 0 or .14 + (chod and f % 2 * .06 or 0), 0, ukr and 1.6 or 1.5, ukr and 0 or -8, chod and s4 * 5 or 0) latarnia(l, 1)
	if ukr then for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * (6 + f % 2 * 1.4), sin(a) * (6 + f % 2 * 1.4), 3, 1.2, 1.2, 1.2, i % 2 == 0 and PAL.blyskj or PAL.zloto) end end
	return R.duszek(o, { prog = .6, hatch = true })
end
-- ---------- obrazki tego, co lata ----------
function Bo.POC.l2plat(f) local o = R.model(30, 2.1) latarnia(o:at(0, 0, 0, 0, 1, 0, ({ 6, 0, -6, 0 })[f % 4 + 1]), ({ 1, 0, 2 })[f // 4 + 1]) return R.duszek(o, { prog = .6, hatch = true }) end -- 0-3 świeci, 4-7 zgasła, 8-11 fałszywa pokazuje zęby
function Bo.POC.l2pisk(f) local o = R.model(45, 1.7 + f % 2 * .3) o:m(0, 0, 0, 2.6, 2.6, 2.6, PAL.blyskj) o:m(0, 0, .5, 3.6, 1.6, 1.6, ZO) o:m(0, 0, .5, 1.6, 3.6, 1.6, ZO) o:m(0, 0, 1.2, 1.4, 1.4, 2.4, PAP) return R.duszek(o, { prog = .3 }) end
-- przynęta: stary kalosz na haku; f = kierunek 0..15
function Bo.POC.l2phacz(f) local o = R.model(f * 22.5, 1.8) o:m(0, 1.4, 0, 3, 5.4, 1.6, PAL.czerj) o:m(0, 3, 1.4, 3, 2.6, 4, PAL.czer) o:m(0, 3, 5, 3.4, 3, .9, PAP) o:m(0, 1.4, -.1, 3.2, 5.6, .6, INK) o:m(0, -2.4, 1, .8, 2.4, .8, PAL.stalj) o:m(0, -3.4, 1, .8, .8, 2.6, PAL.stalj) return R.duszek(o, { prog = .5 }) end
-- ---------- liczby ----------
Bo.T = {
	l2pjack = { n = "LANTERN JACK", hp = 74000, bije = 2, exp = 125, zl = { 180, 235 }, r = 1.9, wys = 5.4, pas = 7.4, prog = 32, hoj = 5, od = 30, odr = .01, panc = 25, zyw = 20, boss = true, kol = { SK, ZO, PAL.blyskj, SC } },
	l2pkrab = { n = "LAMP CRAB", hp = 165, exp = 36, zl = { 9, 14 }, r = .85, wys = 2.2, pas = 3.2, prog = 9, hoj = 1, od = 18, go = 34, re = .3, odr = .5, panc = 20, zyw = 5, glos = { "puszka", .5, 1.4 }, kol = { PAL.czer, PAL.czerj, PAL.blyskj } },
}
Bo.STANY = { "l2pkis", "l2pmgla", "l2phak", "l2pblys", "l2pmors", "l2pgwiz", "l2pszcz", "l2pzar" }
local u32 = function(k) return R.u32(R.hx(k)) end
local KT = { { .8 }, { .76, .6 }, { .7, .54, .72 } } -- zamachy kiścieniem w kolejnych fazach
local MG, MSTART, ILEL = 6.2, 1.3, { 2, 3, 4 } -- jak długo trwa mgła, po ilu sekundach truje, ile jest świateł
local RS = 3 -- promień światła
local TBL, TB2 = 1.15, .75 -- kiedy błyska pierwszy raz i co ile następny

-- gdzie jest w tej chwili światło nr i (1 = prawdziwe): liczy się z numeru tańca, więc u każdego gracza wychodzi tak samo
local function swiatlo(w, i, n, t)
	local s = floor(w.faza) % 8
	local a = s * .785 + (i - 1) * 2 * pi / n + (s % 2 * 2 - 1) * t * .34 + .5 * sin(t * .8 + i * 2)
	local r = 7 + 3.4 * sin(t * .62 + i * 1.9 + s)
	r *= min(1, .2 + t / MSTART * .8)
	return w.dx + cos(a) * r, w.dy + sin(a) * r
end
-- fałszywe światło co chwilę mruga; ta sama chwila u każdego
local function mruga(i, t) return i > 1 and (t + i * .37) % 1.15 < .24 end

-- ---------- ruch ----------
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local Z = W.nar(N)
	local w2, dojdzie, dalej, odpocznij = Z.w2, Z.dojdzie, Z.dalej, Z.odpocznij
	local ISK, BLO = { PAL.blyskj, PAL.zloto, PAP }, { PAL.l2bloto, PAL.l2blotoc, PAL.l2wodaj }
	local A = {}
	Bo.G, Bo.kot, Bo.Be, Bo.sila, Bo.sypnij = G, kot, Be, sila, sypnij
	-- zwykły atak: wali latarnią jak kiścieniem w jedno miejsce, a iskry lecą stamtąd dalej
	function A.l2pkis(w, dt, dx, dy, d, fa, p)
		p.n = p.n or 1
		local T = KT[fa][p.n]
		if w.t < T * .35 then obrot(w, G.cel(w, dx, dy), 420 * dt)
		elseif not w.bum then
			w.bum = true local a = G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)) w.rot = a G.dzwiek("rzut", .9, .5) G.dzwiek("rzmetal", .5, .7)
			local wal = p.n == 3
			local x, y = w2(w.x, w.y, a, wal and 5 or max(2.6, min(6.4, d)))
			Be.strefa(x, y, wal and 3.4 or 2.4, T * .65, sila(w, wal and 30 or 24, wal and 36 or 30), w, function(X, Y)
				G.dzwiek("rzmetal", 1, .8) G.dzwiek("wielkie", .7, 1.3) G.dzwiek("g_trzask", .7, 1.4) G.wstrzas(wal and 6 or 4) sypnij(X, Y, 1.6, 12, ISK, 8)
				local n = wal and 7 or 2 + fa
				for i = 1, n do local b = a + (i - (n + 1) / 2) * (wal and 40 or 24) local u, v = G.kier(b) Z.poc({ typ = "l2pisk", x = X + u * .6, y = Y + v * .6, z = .6, vx = u * 11, vy = v * 11, dl = .85, r = .8, dmg = sila(w, 13, 17), kto = w, ef = "ogien" }) end
				if fa > 2 then Be.kaluza(X, Y, 1.5, 2.6, { dmg = sila(w, 6, 8), ef = "ogien", kolor = u32(PAL.czer), moc = w.mo }) end
			end)
		end
		if w.t > T + .38 then p.n += 1 if KT[fa][p.n] then dalej(w, "l2pkis") else odpocznij(w, .25) end end
	end
	-- TRUJĄCA MGŁA: wypuszcza latarnię, bagno zasnuwa mgła. Bezpiecznie jest tylko w jej świetle; błędne ogniki udają to samo, ale mrugają
	function A.l2pmgla(w, dt, dx, dy, d, fa, p)
		if not p.g then p.g = true w.faza = g:NextInteger(0, 7) w.bez = true G.dzwiek("g_wiatr", 1, .6) G.dzwiek("g_upior", .8, .8) end
		w.rot += sin(w.t * 1.3) * 60 * dt
		if g:NextNumber() < dt * 6 then G.kostka(w.x, w.y, 1, PAL.szlam, 2) end
		-- latarnia wraca i trafia go prosto w czoło
		if w.t > MG then w.bez = nil G.dzwiek("rzmetal", 1.2, 1.2) G.dzwiek("puszka", 1, .8) G.wstrzas(5) sypnij(w.x, w.y, 1.6, 20, ISK, 8) Z.ogl(w, 3.3) end
	end
	-- zarzuca wędkę za kotka: kalosz na haku ląduje, a potem wraca po linii prosto do niego
	function A.l2phak(w, dt, dx, dy, d, fa, p)
		if w.t < .45 then obrot(w, G.cel(w, dx, dy), 420 * dt) return end
		if not w.bum then
			w.bum = true w.rot = G.cel(w, dx, dy) G.dzwiek("rzut", 1, .8) G.dzwiek("g_turla", .5, 1.6)
			local n = fa
			for i = 1, n do
				local a = w.rot + (i - (n + 1) / 2) * 27 local l = Z.brzeg(w.x, w.y, a, max(8, min(14, d + 4.5))) local x, y = w2(w.x, w.y, a, l)
				local za = .55 + (i - 1) * .22
				Be.strefa(x, y, 1.5, .5, sila(w, 16, 20), w, function(X, Y)
					G.dzwiek("g_plusk", .7, 1.3) sypnij(X, Y, .9, 8, BLO, 5)
					Z.poc({ typ = "l2phacz", x = X, y = Y, dl = za, stoi = true, kto = w })
					Be.pas(w.x, w.y, a, l, 1.05, za, 0, w, function()
						local u, v = G.kier(a) G.dzwiek("zryw", .8, 1.4) G.dzwiek("g_turla", .8, 2)
						Z.poc({ typ = "l2phacz", x = X, y = Y, z = .3, vx = -u * 19, vy = -v * 19, dl = max(.2, (l - 1.6) / 19), r = 1.25, dmg = sila(w, 25, 31), kto = w, ef = "lep", przez = true })
					end, { od = 1.4 })
				end)
			end
		end
		if w.t > 1.75 + fa * .2 then odpocznij(w, .4) end
	end
	-- błysk: kto patrzy w latarnię, tego oślepia; trzeba się odwrócić plecami (liczy to u siebie każdy gracz, Bo.krok)
	function A.l2pblys(w, dt, dx, dy, d, fa, p)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if w.t > TBL + (fa > 1 and TB2 or 0) + .6 then odpocznij(w, .3) end
	end
	-- latarnia morska: wbija latarnię w ziemię i kręci korbą, snop światła goni kotka dookoła, w połowie zawraca
	function A.l2pmors(w, dt, dx, dy, d, fa, p)
		if not p.x then
			obrot(w, G.cel(w, dx, dy), 500 * dt) if w.t < .35 then return end
			w.bez = true p.a = G.cel(w, dx, dy) + 180 p.q = los(0, 1) < .5 and -1 or 1 p.x, p.y = dojdzie(w.x, w.y, w2(w.x, w.y, w.rot, 2.4)) p.k = 0
			G.dzwiek("wielkie", .8, 1.2) G.wstrzas(4) sypnij(p.x, p.y, 1, 12, BLO, 6) Z.poc({ typ = "l2plat", x = p.x, y = p.y, dl = 5.1, stoi = true, kto = w }) Be.strefa(p.x, p.y, 1.8, .35, sila(w, 18, 22), w)
		end
		local V, D1, D2 = ({ 1.25, 1.25, 1.5 })[fa], 2.1, 1.9
		if p.k == 0 and w.t > .5 then p.k = 1 p.d = math.rad(p.a - 90) Be.promien({ x = p.x, y = p.y, a = p.d, da = p.q * V, od = 1, za = 20, uprz = .8, dl = D1, sz = .85, dmg = sila(w, 26, 32), kto = w, ef = "ogien", kol = 1 }) G.dzwiek("g_prad", .7, .8)
		elseif p.k == 1 and w.t > .5 + D1 then p.k = 2 Be.promien({ x = p.x, y = p.y, a = p.d + p.q * V * D1, da = -p.q * V * 1.15, od = 1, za = 20, uprz = .8, dl = D2, sz = .85, dmg = sila(w, 26, 32), kto = w, ef = "ogien", kol = 1 }) end
		local a = G.kat(p.x - w.x, p.y - w.y) obrot(w, a, 300 * dt)
		if g:NextNumber() < dt * 3 then G.dzwiek("g_zebatka", .4, 1.3) end
		if w.t > 5.3 then w.bez = nil odpocznij(w, .5) end
	end
	-- gwiżdże na kraby
	function A.l2pgwiz(w, dt, dx, dy, d, fa, p)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if w.t > .5 and not w.bum then
			w.bum = true G.dzwiek("g_piskK", 1.2, 1.5)
			for i = 1, max(1, 1 + fa - #Z.slugi(w)) do local v = N.przywolaj(w, 1, "l2pkrab") if v then v.x, v.y = dojdzie(w.x, w.y, w2(w.x, w.y, los(0, 360), los(5, 8))) sypnij(v.x, v.y, .8, 10, BLO, 6) end end
		end
		if w.t > 1.1 then odpocznij(w) end
	end
	Bo.RU.l2pjack = Z.boss({
		A = A, v = 4.6, stop = 5, krok = function(w) G.dzwiek("g_kroki", .5, .8) sypnij(w.x, w.y, .7, 2, BLO, 3) end, nie = { oglusz = true, l2pmgla = true },
		sprz = function(w) w.bez = nil end,
		po = { [2] = "l2pmors", [3] = "l2pmgla" }, ryk = function(w) G.dzwiek("g_upior", 1.3, .6) end,
		L = { { "l2pkis", 0, 8.5, 6 }, { "l2pmgla", 0, 40, 9, 1, 24, 6 }, { "l2phak", 4, 40, 5 }, { "l2pblys", 0, 13, 4, 1, 10, 3 }, { "l2pmors", 0, 40, 5, 2, 17 }, { "l2pgwiz", 0, 40, 3, 1, 26, 12 } },
	})
	-- krab: chodzi tylko bokiem, z bliska szczypie, a co jakiś czas chowa się i rozpala latarnię; wtedy nic mu nie zrobisz, ale zaraz pęka z niej krąg iskier
	function Bo.RU.l2pkrab(w, dt, dx, dy, d, gon)
		w.t += dt w.zarT = max(0, (w.zarT or los(1, 4)) - dt)
		if w.stan == "l2pszcz" then
			if not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 42, 3.1, .5, sila(w, 17, 22), w, function() G.dzwiek("bron", .6, 1.6) end) end
			if w.t > .85 then w.bum = nil nowyStan(w, "stoi") w.odp = los(.3, .8) end
		elseif w.stan == "l2pzar" then
			if w.t < .1 then w.pod = true end
			if w.t > .95 and not w.bum then w.bum = true w.pod = nil G.dzwiek("ogien", .6, 1.4) sypnij(w.x, w.y, .8, 8, ISK, 6) local a0 = los(0, 60) for i = 0, 5 do local u, v = G.kier(a0 + i * 60) table.insert(poc, { typ = "l2pisk", x = w.x + u, y = w.y + v, z = .6, vx = u * 8, vy = v * 8, t = 0, dl = .8, r = .75, dmg = sila(w, 12, 16), kto = w, ef = "ogien" }) end end
			if w.t > 1.5 then w.bum = nil nowyStan(w, "stoi") w.zarT = los(4, 6) w.odp = .4 end
		elseif gon then
			w.pod = nil w.odp = max(0, (w.odp or los(.1, .7)) - dt)
			obrot(w, G.cel(w, dx, dy), 340 * dt)
			if w.zarT <= 0 and d < 5.5 then w.bum = nil nowyStan(w, "l2pzar") G.dzwiek("puszka", .6, .8) return end
			if d < 2.9 and w.odp <= 0 then w.bum = nil nowyStan(w, "l2pszcz") return end
			-- bokiem po łuku, coraz bliżej
			w.bok = w.bok or (los(0, 1) < .5 and -1 or 1) if g:NextNumber() < dt * .5 then w.bok = -w.bok end
			w.stan = "idzie" local k = d > 7 and .7 or d > 2.6 and .55 or -.2 gonKota(w, dx * k - dy * w.bok * .8, dy * k + dx * w.bok * .8, 5.4, dt)
		else return true end
	end
end

-- ---------- który obrazek ----------
function Bo.rysuj(w, duszek, czas, r)
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	if w.typ == "l2pkrab" then
		local f = st == "idzie" and 4 + floor(w.faza) % 4 or st == "l2pszcz" and (t < .48 and 8 or 9) or st == "l2pzar" and t < 1 and 10 + floor(t * 12) % 2 or floor(czas * 3 + w.x) % 4
		return duszek(`l2pkrab{r}{f}`, Bo.krab, r * 22.5, f)
	end
	local an, f, bez = "stoi", floor(czas * 3) % 4, w.bez and true or nil
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8
	elseif st == "scena" then an, f = w.an or "stoi", w.fr or f if an == "pada" then return duszek(`l2pjackpada{r}{f}`, Bo.padl, r * 22.5, f) end
	elseif st == "l2pkis" then
		local n = w.p and w.p.n or 1 local T = KT[fa][min(n, #KT[fa])]
		an, f = "kis", t < T - .05 and (n - 1) % 3 or 3 if t > T + .25 then an, f = "stoi", 0 end
	elseif st == "l2pmgla" then an, f = "czai", floor(t * 5) % 4 if t < .55 then an, f = "wypuszcza", t < .3 and 0 or 1 bez = t > .3 or nil end
	elseif st == "l2phak" then an, f = "zarzuca", t < .45 and 0 or 1 if t > 1 then an, f = "zwija", floor(t * 14) % 4 end bez = t > .5 or nil
	elseif st == "l2pblys" then
		local e = t - TBL an, f = "blysk", floor(t * 10) % 3 if e > 0 and e < .16 or fa > 1 and e > TB2 and e < TB2 + .16 then f = 3 end
	elseif st == "l2pmors" then an, f = "kreci", floor(t * 9) % 4 if t < .35 then an, f, bez = "kis", 2, nil end
	elseif st == "l2pgwiz" then an, f = "gwizd", floor(t * 6) % 2
	elseif st == "ryczy" then an, f = "ryczy", floor(czas * 8) % 4
	elseif st == "oglusz" then an, f = "oglusz", floor(t * 5) % 2 end
	return duszek(`l2pjack{an}{r}{f}{fa}{bez and 1 or 0}`, Bo.jack, r * 22.5, an, f, fa, bez)
end
-- ---------- u każdego gracza: mgła, fałszywe światła i błysk ----------
local pat, mgla, tru, zga = W.patrz("l2pjack"), nil, 0, {} -- mgla = ile już trwa (własny zegar), zga[i] = fałszywe światło już zgasło
function Bo.czysc() Bo.w, mgla = nil, nil end
function Bo.krok(wrogowie, G, dt)
	local s = pat(wrogowie) local w, kot = s.w, Bo.kot
	Bo.w = w
	if not w or w.hp <= 0 then mgla = nil return end
	if s.nowy then
		if s.st == "l2pmgla" then mgla, tru = 0, 0 table.clear(zga) W.baner("POISON FOG!", "find the light that does not blink", PAL.l2sluz)
		else mgla = nil end
		if s.st == "l2pblys" then W.baner("LOOK AWAY!", "turn your back to the lantern", PAL.zloto) Bo.blT = 0 end
	end
	if mgla then
		mgla += dt tru = max(0, tru - dt)
		local n = ILEL[w.fazaB or 1]
		if mgla > MSTART and mgla < MG and kot.hp > 0 then
			local ok = false
			for i = 1, n do
				if not zga[i] then
					local x, y = swiatlo(w, i, n, mgla) local d2 = (kot.x - x) ^ 2 + (kot.y - y) ^ 2
					if i == 1 then ok = ok or d2 < (RS + .3) ^ 2
					elseif d2 < (RS * .6) ^ 2 and kot.niet <= 0 and kot.anim ~= "zryw" then
						-- błędny ognik: śmieje się i pęka
						zga[i] = true Bo.sypnij(x, y, 1.4, 14, { PAL.l2sluz, PAL.szlamj, PAP }, 7) G.dzwiek("g_smiechK", .9, 1.4) G.dzwiek("g_pop", .8, .8)
						local d = max(.1, sqrt(d2)) G.boli(Bo.sila(w, 22, 27), (kot.x - x) / d, (kot.y - y) / d, 9, w, "jad")
					end
				end
			end
			if not ok and tru <= 0 and kot.niet <= 0 then tru = .55 G.boli(Bo.sila(w, 9, 11), 0, 0, 0, w, "jad") end
		end
	end
	if s.st == "l2pblys" then
		local k = (s.t > TBL and 1 or 0) + ((w.fazaB or 1) > 1 and s.t > TBL + TB2 and 1 or 0)
		if k > (Bo.blT or 0) then
			Bo.blT = k G.dzwiek("g_prad", 1.1, 1.5) G.dzwiek("rzrozdzka", .9, .7) G.wstrzas(3) for i = 0, 2 do G.krag(w.x, w.y, 5 + i * 5, .3 + i * .08, u32(PAL.blyskj)) end
			local x, y = w.x - kot.x, w.y - kot.y local d = sqrt(x * x + y * y)
			if Bo.Be.wSali(kot.x, kot.y) and kot.hp > 0 and kot.niet <= 0 and Bo.patrzy(w) then G.boli(Bo.sila(w, 24, 29), -x / max(d, .1), -y / max(d, .1), 6, w, "oglusz") end
		end
	end
end
-- czy kotek patrzy w stronę latarni
function Bo.patrzy(w) local kot = Bo.kot return abs((Bo.G.kat(w.x - kot.x, w.y - kot.y) - (kot.cel or 0) + 180) % 360 - 180) < 88 end
function Bo.duszki(dodaj, duszek, czas)
	local w = Bo.w
	if not w or not mgla then return end
	local n = ILEL[w.fazaB or 1]
	for i = 1, n do
		if not zga[i] then
			local x, y = swiatlo(w, i, n, mgla) local f = floor(czas * 5 + i) % 4 if mruga(i, mgla) then f += 8 end
			dodaj(duszek("bel2plat" .. f, Bo.POC.l2plat, f), { x = x, y = y }, 1.6 + sin(czas * 3 + i) * .3)
		end
	end
end
function Bo.podloga(ekran, O)
	local w = Bo.w
	if not w or w.hp <= 0 then return end
	if mgla then
		local e = max(0, min(1, mgla / MSTART)) * max(0, min(1, (MG - mgla) / .4))
		local X, Y = ekran(w.dx, w.dy) O.noc(X, Y, (1 - e) * 26 + .1, .5, O.c(PAL.szlam))
		local n = ILEL[w.fazaB or 1]
		for i = 1, n do if not zga[i] and not mruga(i, mgla) then local x, y = swiatlo(w, i, n, mgla) local A, B = ekran(x, y) O.krag(A, B, RS, 1, O.c(PAL.blyskj)) O.krag(A, B, RS + .25, 0, O.c(PAL.zloto)) end end
	elseif w.stan == "l2pblys" and w.t < TBL + ((w.fazaB or 1) > 1 and TB2 or 0) then
		-- przy łapkach kotka: dokąd patrzy; czerwono, gdy w latarnię
		local kot = Bo.kot local X, Y = ekran(kot.x, kot.y) local zle = Bo.patrzy(w)
		O.luk(X, Y, kot.cel or 0, 44, 1, 2.6, 1, O.c(zle and PAL.czer or PAL.zielj)) local A, B = ekran(w.x, w.y) O.krag(A, B, 28 * min(1, w.t / TBL), 0, O.c(PAL.blyskj))
	elseif w.stan == "l2phak" then
		-- żyłka od wędki do każdego kalosza
		local A, B = ekran(w.x, w.y) for _, p in Bo.Be.poc do if p.typ == "l2phacz" and p.kto == w then local X, Y = ekran(p.x, p.y) O.rysa(A, B, X, Y, 1, O.c(PAP)) end end
	end
end
Bo.POCISKI = { "l2plat", "l2pisk", "l2phacz" }
function Bo.pocisk(p)
	if p.typ == "l2phacz" then p.fr = function(q) if q.stoi then return 2 end return floor((math.deg(math.atan2(-(q.vy or 0), -(q.vx or 0))) + 90) % 360 / 22.5 + .5) % 16 end
	elseif p.typ == "l2plat" then p.fr = function(q) return floor(q.t * 5) % 4 end
	else p.fr = function(q) return floor(q.t * 16) % 2 end end
end

-- ---------- wejście na arenę ----------
-- w ciemności wisi samotne światełko, za nim zapalają się oczy, a potem wyłania się cała reszta
Bo.SCENKA = { dl = 4.4, im = 2.7, f = function(w, t, N)
	local G = N.G
	w.rot, w.stan, w.x, w.y = 45, "scena", w.dx, w.dy
	if t < 1.5 then
		w.ukr, w.an, w.fr = true, "czai", 0
		if N.raz("swi") then G.dzwiek("g_wiatr", .8, .7) table.insert(G.poc(), { wy = true, typ = "l2plat", x = w.x + .9, y = w.y - .9, z = 2.2, t = 0, dl = 1.5, stoi = true, fr = function(q) return q.t > .7 and q.t < .82 and 4 or floor(q.t * 5) % 4 end }) end
		if t > .7 and N.raz("mrug") then G.dzwiek("g_prad", .5, 1.6) end
	elseif t < 2.6 then w.ukr = nil w.an, w.fr = t < 1.9 and "czai" or "blysk", floor(t * 5) % 3 if N.raz("jest") then G.dzwiek("g_upior", .8, .8) G.dzwiek("g_plusk", 1, .7) G.wstrzas(4) N.pyl(w.x, w.y, 2.4, 24, { PAL.l2bloto, PAL.l2blotoc, PAL.l2wodaj }, 8) end
	else w.an, w.fr = "ryczy", floor(t * 9) % 4 if N.raz("ryk") then G.dzwiek("g_upior", 1.4, .55) G.dzwiek("g_aligator", 1.2, .7) G.wstrzas(8) G.krag(w.x, w.y, 8, .7) N.pyl(w.x, w.y, 2.4, 24, { PAL.blyskj, PAL.zloto, PAL.l2wodaj }, 9) end end
end }
-- ---------- pokonany ----------
-- chwieje się, latarnia gaśnie, sztormiak opada pusty, a z kapelusza wychodzi maleńka rybka z maleńkim światełkiem
Bo.PADA = { dl = 4.2, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y, w.an, w.ukr = "scena", 45, 0, w.sx, w.sy, "pada", nil
	w.fr = t < 1.3 and floor(t * 6) % 2 or t < 2.8 and 3 or 4
	if N.raz("au") then G.dzwiek("g_upior", 1.2, .9) G.dzwiek("rzmetal", 1, .8) table.insert(G.poc(), { wy = true, typ = "l2plat", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = w.x + 3.4, Y = w.y - 1.4, t = 0, dl = .8, fr = function(q) return floor(q.t * 12) % 4 end, po = function(x, y) G.dzwiek("puszka", 1, .8) table.insert(G.poc(), { wy = true, typ = "l2plat", x = x, y = y, z = 0, t = 0, dl = 9, stoi = true, fr = function(q) return q.t < .9 and floor(q.t * 9) % 2 * 4 + 1 or 5 end }) end }) end
	if t < 1.3 then w.x += sin(t * 40) * .06 end
	if t > 1.3 and N.raz("opad") then G.dzwiek("szmata", 1, .6) G.dzwiek("g_plusk", 1, .8) G.wstrzas(5) N.pyl(w.x, w.y, 2.2, 24, { ZO, PAL.l2wodaj, SK }, 7) end
	if t > 2.8 and N.raz("ryba") then G.dzwiek("g_pop", .9, 1.6) end
	if t > 3.2 and N.raz("pisk") then G.dzwiek("g_piskK", .8, 1.6) end
end }
return Bo
