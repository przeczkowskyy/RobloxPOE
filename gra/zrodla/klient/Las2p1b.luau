--!native
--!optimize 2
-- Boss pierwszego poziomu bagien: BARON VON CROAK, żaba z rodowodem, w cylindrze i z monoklem. Skacze po liściach lilii, bije językiem jak batem, a kto się zagapi, ten ląduje u niego w brzuchu.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Lasp)
local Bo = { T = {}, RU = {}, POC = {} }
local kr, reka = W.kr, W.reka
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local ZA, ZC, BRZ = PAL.l2pzab, PAL.l2pzabc, PAL.l2pbrzu -- skóra, plamy i brzuch
local FR, FC = PAL.l2pfrak, PAL.l2pfrakc -- frak
local g = W.g

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
local function cylinder(k) kr(k, 0, 0, 0, 7, .9, INK) kr(k, 0, 0, .9, 4.6, 5.6, INK) kr(k, 0, 0, 1, 4.9, 1.3, PAL.czer) kr(k, 0, 0, 6.2, 5, .8, INK) k:m(-1.2, -2.3, 2.6, .8, .4, 3, PAL.mrokj) k:m(1.6, -2.5, 1.2, 1.2, .5, 1.2, PAL.zloto) end
local function laska(d) d:m(0, 0, -7, .8, .8, 9.6, PAL.pien) d:m(0, 0, -8, 1.1, 1.1, 1.2, PAL.zloto) d:m(0, 0, 2.4, 2, 2, 1.8, PAL.zloto) d:m(0, 0, 3.8, 1.2, 1.2, .8, PAL.blyskj) end
local function poza(an, f)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	-- z = wysokość bioder, pr = pochylenie, us = otwarty pysk 0..1, br = brzuch, ga = worek pod brodą, po = powieki (0 szeroko, 1 z wyższością, 2 zamknięte), nr/nl = nogi { w przód, uniesienie }
	local P = { z = 3 + s4 * .2, pr = -3, tu = 0, no = 0, us = 0, br = 1, ga = 0, po = 1, gt = -12, gr = 0, r = { 12, 22, 20 }, l = { -20, 24, 70 }, ku = 1, nr = { 0, 0 }, nl = { 0, 0 }, la = true, mon = true }
	if an == "stoi" then P.ga = s4 * .3 + .2 P.gr = s4 * 4
	elseif an == "idzie" then local a = f / 8 * 2 * pi P.nr, P.nl = { sin(a) * 2.6, max(0, cos(a)) * 1.6 }, { -sin(a) * 2.6, max(0, -cos(a)) * 1.6 } P.z = 3.2 + abs(sin(a)) * .8 P.no = sin(a) * 5 P.r = { 20 + sin(a) * 24, 22, 16 } P.gt = -16
	elseif an == "bicz" then -- 0, 2 zamach w lewo i w prawo, 1, 3 trzaska językiem
		local q = f < 2 and -1 or 1 P.po = 0
		if f % 2 == 0 then P.tu = q * -34 P.us = .15 P.ga = 1.2 P.gt = -4 P.pr = 6 P.pol = q else P.tu = q * 26 P.us = 1 P.gt = -20 P.pr = -10 P.po = 0 end P.r, P.l = { 20, 60, 20 }, { 20, 60, 20 }
	elseif an == "polyka" then P.r, P.l = { 30, 60, 40 }, { 30, 60, 40 } P.po = 0 if f == 0 then P.us = .5 P.pr = 12 P.gt = -4 P.z = 2.2 elseif f == 1 then P.us = 1.3 P.pr = -14 P.gt = -22 else P.us = 1.1 P.pr = 8 P.gt = -16 P.po = 2 end
	elseif an == "brzuch" then P.br = 1.5 P.bul = f P.po = f % 2 == 0 and 2 or 1 P.ga = 1 P.r, P.l = { 40, 30, 80 }, { 40, 30, 80 } P.la = false P.z = 2.6 P.pr = -8 P.no = (f % 2 * 2 - 1) * 3 P.gt = -20
	elseif an == "pluje" then if f == 0 then P.br = 1.3 P.pr = 16 P.ga = 2 P.us = .1 P.po = 2 else P.us = 1.5 P.pr = -16 P.po = 0 P.gt = -20 P.br = .9 end P.r, P.l = { -30, 40, 10 }, { -30, 40, 10 }
	elseif an == "skok" then if f == 0 then P.z = 1.4 P.pr = -14 P.ku = .8 P.r, P.l = { -40, 30, 20 }, { -40, 30, 20 } elseif f == 1 then P.z = 6 P.pr = -20 P.nr, P.nl = { 3.4, 0 }, { 3.4, 0 } P.roz = true P.r, P.l = { 140, 30, 10 }, { 140, 30, 10 } P.po = 0 P.kap = 2.4 P.us = .3 else P.z = 1 P.pr = -8 P.ku = .8 P.r, P.l = { 40, 60, 20 }, { 40, 60, 20 } P.ga = 1 P.kap = -.3 end
	elseif an == "monokl" then P.l = { 78, -14, 24 } P.lupa = true P.mon = false P.r = { -10, 30, 20 } P.pr = -8 P.po = f % 2 == 0 and 0 or .4 P.gt = -16
	elseif an == "herbata" then P.r = { 82, 14, 10 } P.czaj = f P.la = false P.l = { 40, 20, 90 } P.fil = true P.po = 1.4 P.gt = -20 P.pr = -2 P.z = 3.4
	elseif an == "uklon" then P.pr = f == 0 and 26 or -4 P.gt = f == 0 and 4 or -14 P.r = { 60, 50, 20 } P.l = { 30, 10, 90 } P.zdj = true P.la = false P.po = f == 0 and 2 or 1
	elseif an == "poprawia" then P.l = { 70, -10, 116 } P.po = f % 2 == 0 and 1 or 0 P.gr = 8
	elseif an == "ryczy" then P.ga = 3.6 + s4 * .8 P.us = .9 + abs(s4) * .3 P.po = 0 P.pr = 6 P.gt = -26 P.r, P.l = { 30, 70 + s4 * 8, 10 }, { 30, 70 - s4 * 8, 10 } P.kap = 1.6 + s4
	elseif an == "oglusz" then P.z = 1.4 P.pr = -4 P.no = f == 0 and 7 or -7 P.gt = -6 P.r, P.l = { 6, 30, 4 }, { 6, 30, 4 } P.po = 3 P.us = .35 P.jez = true P.kap = .4 P.prz = f == 0 and 14 or -8 P.la = false P.mon = false P.wisi = true
	elseif an == "puchnie" then P.br = 1.3 + f * .22 P.ga = 2 + f * .6 P.us = 0 P.po = 0 P.r, P.l = { 20, 84, 0 }, { 20, 84, 0 } P.la = false P.z = 3 + f * .5 P.kap = 1 + f P.gt = -14 end
	return P
end
-- cała żaba; k = o ile mniejsza (gdy uchodzi z niej powietrze)
function Bo.baron(rot, an, f, fa, k)
	local o = R.model(rot, 2.35 * (k or 1))
	local P = poza(an, f)
	local br = P.br
	for q = -1, 1, 2 do
		local n = q > 0 and P.nr or P.nl
		if P.roz then -- w skoku nogi ciągną się z tyłu
			local a = o:at(q * .36, .3, P.z * .1, 0, 1, 34, -q * 8) a:m(0, 0, -4.4, 2.8, 2.8, 5, PAL.krem) a:m(0, 0, -7.6, 2, 2, 3.6, ZA) a:m(0, .4, -9.2, 3.4, 4.6, 1.2, ZA)
		else
			local y = -n[1] local z = n[2]
			o:m(q * 4.3, y - 1.8, z, 3.2, 4.6, 1, ZA) for i = -1, 1 do o:m(q * 4.3 + i * 1.3, y - 4.4, z, .9, 1.6, .9, ZA) end o:m(q * 4.3, y + .2, z + .8, 2.4, 2.6, P.z * .6, PAP) o:m(q * 4.3, y + .2, z + .6, 2.7, 2.9, .8, INK)
			o:m(q * 4.1, y * .5 + .5, z + P.z * .6, 4, 4.8, 2.8, PAL.krem) for i = -1, 1 do o:m(q * 4.1 + i * 1.3, y * .5 - 2, z + P.z * .6, .5, .5, 2.8, PAL.skala) end
		end
	end
	local b = o:at(0, 0, P.z * .1 + .12, P.tu, 1, P.pr, P.no)
	-- brzuch we fraku, kamizelka, łańcuszek
	kr(b, 0, 0, 0, 8.4 * br, 2.4, FR, 7.6 * br) kr(b, 0, 0, 2.2, 9.6 * br, 3.4, FR, 8.6 * br) kr(b, 0, 0, 5.4, 8.6 * (br * .5 + .5), 2.8, FR, 7.4 * (br * .5 + .5))
	local y = -4.3 * br b:m(0, y + .4, .2, 5 * br, 1, 5.6, PAL.zlotoc) b:m(0, y + .1, .6, 3.8 * br, .9, 4.6, PAL.zloto) b:m(0, y + .4, 5.4, 4, 1.4, 2.6, PAP)
	for i = 0, 2 do b:m(0, y - .4, .9 + i * 1.5, .8, .4, .8, PAL.zlotoc) end b:m(1.6 * br, y - .3, 2, 2.4, .4, .5, PAL.blyskj)
	for q = -1, 1, 2 do b:at(q * .3, (y - .1) * .1, .36, 0, 1, 0, q * 14):m(0, 0, 0, 1.6, 1, 4.6, FC) b:m(q * 2.4, 4.6, -2.6, 2.8, 1, 5, FR) b:m(q * 2.4, 4.7, -3, 2.4, .8, 1, FC) b:m(q * 1.4, y - .1, 7, 1.8, 1, 1.4, PAL.czer) end b:m(0, y - .4, 7, 1, 1, 1.4, PAL.czerc)
	if P.bul then local q = ({ 1, -1, 0, 1 })[P.bul % 4 + 1] kr(b, q * 3.4 * br, y + 2, 2 + P.bul % 2 * 1.4, 4.4, 3.6, FC) b:m(q * 3.4 * br, y - .4, 3 + P.bul % 2 * 1.4, 1, .6, 1.4, PAP) end -- ktoś w środku kopie
	-- ręce w białych rękawiczkach
	for q = -1, 1, 2 do
		local c = q > 0 and P.r or P.l
		local d, u = reka(b, q, .42 * (br * .4 + .6), .02, .66, c[1], c[2], c[3], 3.2, 3.2, 2, FR, FR)
		d:m(0, 0, .3, 2.2, 2.2, .8, PAP) d:m(0, 0, -1.6, 2.2, 2.2, 2, PAP) for i = -1, 1 do d:m(i * .8, -.2, -2.4, .6, 1, 1.2, PAP) end
		if q > 0 and P.la then laska(d:at(0, -.06, -.04, 0, 1, c[1] - c[3] * -1 - P.pr * -1)) end
		if q > 0 and P.zdj then cylinder(d:at(0, -.1, -.3, 0, 1, 120)) end
		if q > 0 and P.czaj then -- porcelanowy czajnik, leje się z dzióbka
			local t = b:at(.5, -.98, .62, 0, 1, P.czaj > 0 and 30 or -6) kr(t, 0, 0, 0, 5, 1, PAP) kr(t, 0, 0, 1, 6.6, 2.6, PAL.niebj) kr(t, 0, 0, 1.9, 6.9, .8, PAP) kr(t, 0, 0, 3.6, 4.6, .9, PAP) t:m(0, 0, 4.4, 1.4, 1.4, 1.2, PAL.zloto) t:at(0, -.3, .14, 0, 1, 44):m(0, 0, 0, 1.5, 1.5, 3.8, PAL.niebj) t:at(0, -.3, .14, 0, 1, 44):m(0, 0, 3.6, 1.9, 1.9, .7, PAL.zloto)
			t:m(0, 3.8, .8, 1, 1.6, .9, PAL.zloto) t:m(0, 4.6, .8, 1, .9, 3, PAL.zloto) t:m(0, 3.6, 3.2, 1, 2, .9, PAL.zloto)
		elseif q < 0 and P.fil then d:m(0, -1.8, -2.6, 3.8, 3.8, .5, PAP) d:m(0, -1.8, -2.1, 2.4, 2.4, 1.8, PAP) d:m(0, -1.8, -.6, 1.8, 1.8, .4, PAL.fiolet) d:m(1.4, 0, -3.6, .6, .6, 1.8, PAP)
		elseif q < 0 and P.lupa then -- monokl trzymany jak lupa
			local t = b:at(-.16, -1.02, .98, 0, 1, -14) for i = 0, 11 do local a = i * pi / 6 t:m(cos(a) * 2.8, 0, sin(a) * 2.8 - .6, 1.3, 1, 1.3, PAL.zloto) end t:m(0, .1, -1.9, 4, .5, 3.8, f % 2 == 0 and PAL.blyskj or PAL.oslonaj) t:m(0, .1, -2.6, 2.4, .5, 5.2, f % 2 == 0 and PAL.blyskj or PAL.oslonaj) t:m(-.8, -.3, .6, 1.2, .4, 1, PAP) t:m(0, 0, -5.2, .9, .9, 2, PAL.zlotoc) end
	end
	-- worek pod brodą
	if P.ga > 0 then local r = 4.4 + P.ga * 1.3 kr(b, 0, -3.2 - P.ga * .5, 7.6 - P.ga * .4, r, 1.4 + P.ga * .7, BRZ) b:m(-r * .2, -3.4 - P.ga * .5 - r * .45, 8, r * .24, .5, .8 + P.ga * .2, PAP) end
	-- głowa szeroka jak półmisek
	local h = b:at(0, -.08, .86, P.gr, 1.08 * P.ku ^ .5, P.gt)
	local us = P.us * 3.2
	h:m(0, .2, 0, 11.2, 6.6, 2.2, ZA) h:m(0, -.6, 0, 9.4, 7.4, 1.9, BRZ) h:m(0, .8, -.3, 8, 5, .8, ZA)
	if us > 0 then h:m(0, .2, 2, 10, 5.8, us, PAL.czerc) h:m(0, -.6, 2.1, 6, 6, .8, PAL.czerj) if P.us > .8 then h:m(0, 1.6, 2.2, 8, 2, us, INK) end end
	local g2 = h:at(0, .2, .22 + us * .1, 0, 1, us * 5) -- górna szczęka uchyla się do tyłu
	g2:m(0, -2, 0, 11.6, 7, 2.4, ZA) g2:m(0, -2, 2.2, 9.6, 6, 1, ZA) if us == 0 then g2:m(0, -5.6, -.2, 9.6, .4, .5, INK) for q = -1, 1, 2 do g2:m(q * 5, -5.2, .2, .8, .9, .6, INK) end end
	for q = -1, 1, 2 do g2:m(q * .8, -5.6, 1.5, .5, .3, .5, ZC) g2:m(q * 4.4, -.6, 2.3, 1.8, 2.2, .4, ZC) if P.pol == -q then g2:m(q * 5.4, -3.4, -1.4, 2.6, 4, 3, ZA) end end
	g2:m(2.2, .4, 3.1, 1.6, 1.6, .3, ZC)
	-- oczy na czubku, monokl na prawym
	for q = -1, 1, 2 do
		local e = g2:at(q * .34, -.3, .24)
		kr(e, 0, 0, 0, 4.2, 3, ZA) kr(e, 0, .4, 2.6, 3.4, 1, ZA)
		if P.po >= 3 then e:m(0, -2.1, .2, 3, .5, 2.6, PAP) for i = -1, 1, 2 do e:at(0, -.25, .15, 0, 1, 0, i * 45):m(0, 0, -1.5, .6, .4, 3, INK) end
		elseif P.po >= 2 then e:m(0, -2.2, 1.1, 3, .4, .6, INK)
		else e:m(0, -2.1, .1, 3.2, .6, 2.8, PAL.blyskj) e:m(P.gr * .02, -2.4, .7, 2, .4, 1.2, INK) if P.po > 0 then e:m(0, -2.3, 2.9 - P.po * 1.1, 3.7, .7, P.po * 1.1 + .3, ZC) end end
		if q > 0 and P.mon then for i = 0, 9 do local a = i * pi / 5 e:m(cos(a) * 2.1, -2.7, 1.3 + sin(a) * 2, .9, .6, .9, PAL.zloto) end e:m(2.4, -2.6, -2.4, .4, .4, 2.6, PAL.zlotoc)
		elseif q > 0 and P.wisi then for i = 0, 7 do local a = i * pi / 4 b:m(3.4 + cos(a) * 1.5, y - .8, 1.4 + sin(a) * 1.5, .8, .5, .8, PAL.zloto) end end
	end
	if P.jez then h:m(1.4, -4.6, .8, 2.6, 2, 1, PAL.czerj) h:m(1.4, -5.4, -3, 2.6, .9, 4.2, PAL.czerj) end
	-- cylinder siedzi z tyłu, między oczami
	if not P.zdj then cylinder(g2:at(0, .1, .3 + (P.kap or 0) * .1, 0, 1, 12, (P.prz or 0) + 6)) end
	if an == "oglusz" then for i = 0, 3 do local a = i * pi / 2 + f * .7 g2:m(cos(a) * 7, sin(a) * 6, 7 + i % 2, 1.4, 1.4, 1.4, i % 2 == 0 and PAL.zloto or PAP) end end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- sam cylinder na wodzie; f 0, 1 leży, 2 unosi się, spod ronda patrzą oczy
function Bo.kapelusz(rot, f)
	local o = R.model(rot, 2.55)
	if f == 2 then for q = -1, 1, 2 do kr(o, q * 3.2, -1, 0, 4, 2.6, ZA) o:m(q * 3.2, -3, .2, 3, .6, 2, PAL.blyskj) o:m(q * 3.2, -3.3, .6, 1.8, .4, 1, INK) end end
	cylinder(o:at(0, .1, f == 2 and .24 or .02, f * 8, 1, 0, f == 1 and 4 or 0))
	return R.duszek(o, { prog = .8, hatch = true })
end
-- pusta żaba: skóra rozlana jak naleśnik; f 0, 1 trzepie się, 2, 3 przykryta cylindrem
function Bo.flak(rot, f)
	local o = R.model(rot, 2.35)
	kr(o, 0, 0, 0, 15, .8, ZA) kr(o, 0, 0, .7, 10, .7, FR) o:m(0, -2, 1.3, 4, 5, .4, PAL.zloto) o:m(0, -.4, 1.5, 3, 2, .4, PAP)
	for q = -1, 1, 2 do o:m(q * 7, 4, 0, 3, 7, .7, PAL.krem) o:m(q * 7.6, 8, 0, 4, 3, .6, ZA) o:m(q * 8, -3.4, 0, 6, 2, .7, FR) o:m(q * 11, -3.6, 0, 2.4, 2.6, .8, PAP) end
	o:m(0, -7, .2, 9, 4, .9, ZA) o:m(0, -9, .3, 7, .4, .5, INK) o:m(.6, -10.6, .1, 2.4, 4, .5, PAL.czerj)
	if f < 2 then for q = -1, 1, 2 do kr(o, q * 2.8, -6 - f * .4, 1, 3.2, 1.2 + f * .6, ZA) o:m(q * 2.8, -7.6 - f * .4, 1.2, 2.2, .4, .9, PAP) o:m(q * 2.8, -7.9 - f * .4, 1.3, .7, .3, .8, INK) end else cylinder(o:at(0, -.46, .1 + (f == 3 and .16 or 0), 0, 1.12, f == 3 and 10 or 0)) if f == 3 then for q = -1, 1, 2 do o:m(q * 1.8, -8.4, .9, 1.4, .4, 1.2, PAL.blyskj) o:m(q * 1.8, -8.7, 1.1, .6, .3, .7, INK) end end end
	for i = 0, 7 do local a = i * pi / 4 o:m(6 + cos(a) * 1.5, -9 + sin(a) * 1.5, 0, .9, .9, .5, PAL.zloto) end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- ---------- obrazki tego, co lata ----------
-- język: 0 kawałek, 1 koniec z lepką kulką
function Bo.POC.l2pjez(f) local o = R.model(45, 1.8) if f == 0 then o:m(0, 0, 0, 2.6, 2.6, 2, PAL.czerj) o:m(0, -.2, 1.9, 1.6, 1.6, .5, PAL.roz) else kr(o, 0, 0, 0, 4.8, 3.6, PAL.czerj) o:m(-.7, -1, 3.2, 2, 1.8, .8, PAP) o:m(0, 0, -.4, 3, 3, .8, PAL.czerc) end return R.duszek(o, { prog = .4 }) end
-- plamka światła z monokla: słoneczko na ziemi
function Bo.POC.l2pswia(f) local o = R.model(f * 11, 1.8) kr(o, 0, 0, 0, 9, .5, PAL.blyskj) kr(o, 0, 0, .4, 5, .5, PAP) for i = 0, 7 do o:at(0, 0, 0, i * 45):m(0, -6.4 - (i + f) % 2, 0, 1.2, 2.2, .5, PAL.zloto) end return R.duszek(o, { prog = .4 }) end
-- ---------- liczby ----------
Bo.T = {
	l2pbaron = { n = "BARON VON CROAK", hp = 74000, bije = 3.3, exp = 115, zl = { 170, 220 }, r = 1.8, wys = 5.6, pas = 7.6, prog = 32, hoj = 5, od = 30, odr = .01, panc = 20, zyw = 20, boss = true, kol = { ZA, FR, PAL.zloto, BRZ } },
}
Bo.STANY = { "l2pbicz", "l2pbicp", "l2ppolk", "l2ppudl", "l2pbrzuch", "l2pkaszl", "l2pplucie", "l2pskok", "l2plad", "l2pmono", "l2pherb" }
local u32 = function(k) return R.u32(R.hx(k)) end
local WODA = u32(PAL.l2woda)
-- liście lilii na arenie (od jej środka); gra maluje je na podłodze, baron po nich skacze
local RL = 3.9
Bo.LIS = { { 0, 0 } } for i = 0, 5 do table.insert(Bo.LIS, { cos(i * pi / 3 + pi / 6) * 11.6, sin(i * pi / 3 + pi / 6) * 11.6 }) end
Bo.RL = RL
local BT, BN = { .62, .55, .48 }, { 2, 3, 3 } -- jak długo zbiera się do każdego trzaśnięcia językiem i ile ich jest
local ZASJ, TP = 11.5, .85 -- dokąd sięga język i ile trwa celowanie
local BRZUCH = 3.3 -- tyle najwyżej siedzi się w brzuchu

-- ---------- ruch ----------
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, sila, los, sypnij = N.obrot, N.sila, N.los, N.sypnij
	local Z = W.nar(N)
	local w2, dojdzie, dalej, odpocznij = Z.w2, Z.dojdzie, Z.dalej, Z.odpocznij
	local PLU, SLI = { PAL.l2wodaj, PAL.oslonaj, PAL.l2woda }, { PAL.l2sluz, PAL.szlamj, PAL.czerj }
	local A = {}
	Bo.G, Bo.kot, Bo.Be, Bo.sila, Bo.Z, Bo.sypnij = G, kot, Be, sila, Z, sypnij
	-- zwykły atak: język jak bat, raz zamiata wszystko z lewej, raz z prawej
	local function bicz(q, nast)
		return function(w, dt, dx, dy, d, fa, p)
			local T = BT[fa]
			if w.t < T * .45 then obrot(w, G.cel(w, dx, dy), 520 * dt)
			elseif not w.bum then
				w.bum = true w.rot = G.cel(w, dx, dy) G.dzwiek("g_wdech", .5, 1.5)
				Be.stozek(w.x, w.y, w.rot + q * 56, 60, 7.4, T, sila(w, 24, 30), w, function(X, Y) G.dzwiek("rzut", 1, 1.3) G.dzwiek("g_slina", 1, 1.2) G.dzwiek("bron", .8, .8) G.wstrzas(3) for i = 0, 4 do local x, y = w2(X, Y, w.rot + q * (8 + i * 24), 6.2) sypnij(x, y, .6, 3, SLI, 6) end end)
			end
			if w.t > T * 1.45 + .24 then p.n = (p.n or 1) + 1 if p.n <= BN[fa] then dalej(w, nast) else odpocznij(w, .3) end end
		end
	end
	A.l2pbicz, A.l2pbicp = bicz(-1, "l2pbicp"), bicz(1, "l2pbicz")
	-- POŁYKA: język na wprost; kogo złapie, ten siedzi w brzuchu, dopóki się nie wybije albo baron nie wypluje go tam, gdzie patrzy
	function A.l2ppolk(w, dt, dx, dy, d, fa, p)
		if not p.a then
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.t > .3 then p.a = G.cel(w, dx, dy) w.rot = p.a w.t = 0 p.n = Z.brzeg(w.x, w.y, p.a, ZASJ) G.dzwiek("g_brzuch", 1, 1.2) Be.pas(w.x, w.y, p.a, p.n, 1.15, TP, 0, w, nil, { od = 1.4, ef = nil }) end
			w.t = min(w.t, .31) return
		end
		if w.t > TP then
			local u, v = G.kier(p.a) local wz, bk = dx * u + dy * v, abs(dx * v - dy * u)
			G.dzwiek("g_slina", 1.2, .9) G.dzwiek("rzut", 1, .8)
			if wz > 0 and wz < p.n + .6 and bk < 1.5 and kot.hp > 0 and kot.anim ~= "zryw" and kot.niet <= 0 and kot.zz < 1.2 then p.hp, p.ile, p.od, p.q = w.hp, 0, 0, los(0, 1) < .5 and -1 or 1 dalej(w, "l2pbrzuch") G.dzwiek("g_pop", 1.2, .6)
			else local x, y = w2(w.x, w.y, p.a, p.n) sypnij(x, y, .8, 10, SLI, 6) G.dzwiek("uderzenie", .8, 1.2) dalej(w, "l2ppudl") end
		end
	end
	-- pudło: język przykleił się do ziemi
	function A.l2ppudl(w, dt, dx, dy, d, fa, p) if w.t > 1.9 then G.dzwiek("g_pop", .9, 1.2) odpocznij(w, .2) end end
	-- kotek w środku nie przepycha go po arenie
	local function stoj(w, p) p.sx, p.sy = p.sx or w.x, p.sy or w.y w.x, w.y, w.kx, w.ky = p.sx, p.sy, 0, 0 end
	function A.l2pbrzuch(w, dt, dx, dy, d, fa, p)
		stoj(w, p)
		w.rot += (p.q or 1) * 80 * dt p.od -= dt
		-- każdy cios od środka to jedno podskoczenie brzucha
		if w.hp < p.hp - 1 and p.od <= 0 then p.ile += 1 p.od = .2 w.faza += 1 G.dzwiek("cialo", .8, 1.4) G.dzwiek("g_zaba", .7, 1.4) sypnij(w.x, w.y, 1, 6, SLI, 5) end p.hp = w.hp
		if p.ile >= 5 then G.dzwiek("g_pop", 1.3, .8) dalej(w, "l2pkaszl")
		elseif w.t > BRZUCH then dalej(w, "l2pplucie") end
	end
	function A.l2pkaszl(w, dt, dx, dy, d, fa, p) stoj(w, p) if w.t > .55 then G.wstrzas(6) sypnij(w.x, w.y, 2, 24, SLI, 9) Z.ogl(w, 3.4) end end
	function A.l2pplucie(w, dt, dx, dy, d, fa, p)
		stoj(w, p)
		if w.t > .5 and not w.bum then
			w.bum = true G.dzwiek("g_brzuch", 1.4, .8) G.dzwiek("g_pop", 1.2, .5) G.wstrzas(5) local x, y = w2(w.x, w.y, w.rot, 2) sypnij(x, y, 1, 18, SLI, 8)
			if fa > 2 then for i = -1, 1, 2 do local v = N.przywolaj(w, 1, "l2kijanka") if v then v.x, v.y = dojdzie(w.x, w.y, w2(w.x, w.y, w.rot + i * 40, 4)) end end end -- przy okazji wypluwa, co jeszcze miał w środku
		end
		if w.t > 1.5 then odpocznij(w, .2) end
	end
	-- skacze z liścia na liść; ten, z którego skoczył, tonie, a od lądowania idzie fala
	function A.l2pskok(w, dt, dx, dy, d, fa, p)
		if not p.cx then
			local B, n = 1e9, nil
			local lx, ly = kot.x + G.zx(w, .6), kot.y + G.zy(w, .6)
			for _, q in Bo.LIS do local x, y = w.dx + q[1], w.dy + q[2] local e = (x - lx) ^ 2 + (y - ly) ^ 2 if e < B and (x - w.x) ^ 2 + (y - w.y) ^ 2 > 9 then B, n = e, q end end
			Z.start(w, G.wolne(w.dx + n[1], w.dy + n[2])) p.rot = G.kat(p.cx - w.x, p.cy - w.y)
			Be.strefa(p.cx, p.cy, RL, .98, sila(w, 26, 32), w, function(X, Y) G.dzwiek("wielkie", 1, .8) G.dzwiek("g_plusk", 1.2, .7) G.wstrzas(7) sypnij(X, Y, 3, 26, PLU, 9) Be.fala(X, Y, RL - .4, 9, 8.5, sila(w, 15, 19), w, { kolor = WODA }) end)
		end
		if w.t < .34 then obrot(w, p.rot, 700 * dt)
		else
			w.rot = p.rot
			if not p.ton then
				p.ton = true G.dzwiek("g_zaba", 1, .8) G.dzwiek("zryw", .9, .6) sypnij(w.x, w.y, 1.4, 12, PLU, 6)
				for _, q in Bo.LIS do local x, y = w.dx + q[1], w.dy + q[2] if (x - p.x0) ^ 2 + (y - p.y0) ^ 2 < 9 then Be.kaluza(x, y, RL, 8, { dmg = sila(w, 3, 4), ef = "lep", kolor = WODA, moc = w.mo }) G.dzwiek("g_babelki", .8, .7) end end
			end
			if Z.lec(w, (w.t - .34) / .64, 5) >= 1 then w.z = 0 p.i = (p.i or 1) + 1 local i = p.i w.p = { i = i } dalej(w, "l2plad") end
		end
	end
	function A.l2plad(w, dt, dx, dy, d, fa, p) if w.t > (p.i <= fa and .3 or .75) then if p.i <= fa then w.p = { i = p.i } dalej(w, "l2pskok") else odpocznij(w) end end end
	-- monokl jak lupa: słoneczna plamka goni kotka i zostawia przypalone ślady
	function A.l2pmono(w, dt, dx, dy, d, fa, p)
		obrot(w, G.cel(w, dx, dy), 260 * dt)
		if not p.x then if w.t < .7 then return end p.x, p.y = w2(w.x, w.y, w.rot, 3) p.od, p.sl = 0, 0 G.dzwiek("wezel", 1, 1.7) end
		local V = ({ 6.2, 6.8, 7.4 })[fa]
		local x, y = kot.x - p.x, kot.y - p.y local e = max(.1, sqrt(x * x + y * y))
		-- nie skręca w miejscu: ma swój rozpęd, więc zwrot go myli
		p.vx, p.vy = p.vx or 0, p.vy or 0 local h = 1 - math.exp(-3.2 * dt) p.vx += (x / e * V - p.vx) * h p.vy += (y / e * V - p.vy) * h
		local nx, ny = p.x + p.vx * dt, p.y + p.vy * dt if not G.wysokie(nx, ny) then p.x, p.y = nx, ny else p.vx, p.vy = -p.vx, -p.vy end
		p.od -= dt p.sl -= dt
		if p.od <= 0 then p.od = .13 Z.poc({ typ = "l2pswia", x = p.x, y = p.y, dl = .17, stoi = true, kto = w }) Be.strefa(p.x, p.y, 1.35, .3, sila(w, 16, 20), w, nil, u32(PAL.zloto)) end
		if p.sl <= 0 then p.sl = .3 Be.kaluza(p.x, p.y, 1.1, 1.5 + fa * .5, { dmg = sila(w, 5, 7), ef = "ogien", kolor = u32(PAL.czer), moc = w.mo }) G.dzwiek("ogien", .3, 1.6) sypnij(p.x, p.y, .4, 2, { PAL.blyskj, PAL.zloto, PAP }, 4) end
		if w.t > 4.4 then odpocznij(w, .3) end
	end
	-- pora na herbatkę: leje gorącą herbatą z jagód łukiem przez pół areny, po strumieniu zostają parujące kałuże
	function A.l2pherb(w, dt, dx, dy, d, fa, p)
		if not p.a then
			obrot(w, G.cel(w, dx, dy), 500 * dt) if w.t < .3 then return end
			p.a, p.q = G.cel(w, dx, dy), los(0, 1) < .5 and -1 or 1 w.t = .3 G.dzwiek("g_babelki", 1, 1.4) p.k = 0
			Be.promien({ x = w.x, y = w.y, a = math.rad(p.a - p.q * 78 - 90), da = p.q * math.rad(156) / 1.25, od = 1.8, za = 9.6, uprz = .75, dl = 1.25, sz = .8, dmg = sila(w, 26, 32), kto = w, ef = "ogien", kol = 3 })
			w.rot = p.a - p.q * 78
		end
		local e = (w.t - 1.05) / 1.25
		if e > 0 and e <= 1 then
			w.rot = p.a + p.q * (-78 + 156 * e)
			if e > p.k / 7 and p.k < 7 then p.k += 1 local r = p.k % 2 == 0 and 8.4 or 5 local x, y = dojdzie(w.x, w.y, w2(w.x, w.y, w.rot, r)) Be.kaluza(x, y, 1.6, 4.5, { dmg = sila(w, 6, 8), ef = "ogien", kolor = u32(PAL.fiolet), moc = w.mo }) G.dzwiek("g_plusk", .5, 1.5) sypnij(x, y, .8, 5, { PAL.fioletj, PAL.fiolet, PAP }, 5) end
		end
		if w.t > 2.75 then odpocznij(w, .3) end
	end
	Bo.RU.l2pbaron = Z.boss({
		A = A, v = 4.8, stop = 4.4, krok = function(w) G.dzwiek("krok", .6, .5) end, nie = { oglusz = true, l2pbrzuch = true, l2pplucie = true, l2pkaszl = true, l2pskok = true, l2plad = true },
		po = { [2] = "l2pherb", [3] = "l2pskok" }, ryk = function(w) G.dzwiek("g_zaba", 1.6, .5) end,
		L = { { "l2pbicz", 0, 8, 4 }, { "l2pbicp", 0, 8, 3 }, { "l2ppolk", 2.5, 13, 9, 1, 14, 3 }, { "l2pskok", 0, 40, 5, 1, 7, 0 }, { "l2pmono", 3, 40, 4, 1, 12, 5 }, { "l2pherb", 0, 9, 5, 2, 11 } },
	})
end

-- ---------- który obrazek ----------
function Bo.rysuj(w, duszek, czas, r)
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	local an, f = "stoi", floor(czas * 3) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8
	elseif st == "scena" then
		an, f = w.an or "stoi", w.fr or f
		if an == "kapel" then return duszek(`l2pbaronkap{r}{f}`, Bo.kapelusz, r * 22.5, f) end
		if an == "flak" then return duszek(`l2pbaronfl{r}{f}`, Bo.flak, r * 22.5, f) end
		if w.ma then return duszek(`l2pbaronma{r}{f}{w.ma}`, Bo.baron, r * 22.5, an, f, 1, w.ma) end
	elseif st == "l2pbicz" or st == "l2pbicp" then local T = BT[fa] an = "bicz" f = (st == "l2pbicz" and 0 or 2) + (t > T * 1.45 - .06 and 1 or 0)
	elseif st == "l2ppolk" then an, f = "polyka", 0
	elseif st == "l2ppudl" then an, f = "polyka", 1
	elseif st == "l2pbrzuch" then an, f = "brzuch", floor(w.faza) % 4 if t < .35 then an, f = "polyka", 2 end
	elseif st == "l2pkaszl" then an, f = "pluje", floor(t * 14) % 2
	elseif st == "l2pplucie" then an, f = "pluje", t < .5 and 0 or 1 if t > 1 then an, f = "poprawia", floor(t * 6) % 2 end
	elseif st == "l2pskok" then an, f = "skok", t < .34 and 0 or 1
	elseif st == "l2plad" then an, f = "skok", 2
	elseif st == "l2pmono" then an, f = "monokl", floor(t * 6) % 2 if t < .3 then an = "poprawia" end
	elseif st == "l2pherb" then an, f = "herbata", t > 1 and t < 2.35 and 1 or 0
	elseif st == "ryczy" then an, f = "ryczy", floor(czas * 8) % 4
	elseif st == "oglusz" then an, f = "oglusz", floor(t * 5) % 2 end
	return duszek(`l2pbaron{an}{r}{f}`, Bo.baron, r * 22.5, an, f, fa)
end
-- ---------- u każdego gracza: język, brzuch i lot z powrotem ----------
local pat, ja = W.patrz("l2pbaron"), nil -- ja = co się teraz dzieje z kotkiem tego gracza: { w brzuchu } albo { leci }
local function wolny() if ja then ja = nil local kot = Bo.kot if kot.scena and kot.scena.l2p then kot.scena, kot.zz = nil, 0 end end end
function Bo.czysc() Bo.w = nil wolny() end
function Bo.krok(wrogowie, G, dt)
	local s = pat(wrogowie) local w, kot = s.w, Bo.kot
	Bo.w = w
	local zyje = w and w.hp > 0
	if s.nowy and zyje then
		if s.st == "l2pbrzuch" and not ja and kot.hp > 0 and not kot.scena then
			-- czy to mnie złapał język
			local u, v = G.kier(w.rot) local x, y = kot.x - w.x, kot.y - w.y local wz, bk = x * u + y * v, abs(x * v - y * u)
			if wz > -.5 and wz < ZASJ + 1.6 and bk < 2.4 then ja = { x0 = kot.x, y0 = kot.y, t = 0 } kot.scena = { v = 0, l2p = true } W.baner("SWALLOWED!", "hit him to get out", PAL.czerj) end
		elseif s.st == "l2pkaszl" and ja then W.baner("BURP!", "he feels sick, get him", PAL.zloto)
		elseif s.st == "l2ppudl" then W.baner("STUCK TONGUE!", nil, PAL.roz) end
	end
	if not ja then return end
	if kot.hp <= 0 or kot.scena and not kot.scena.l2p then wolny() return end
	ja.t += dt
	if ja.leci then
		local e = min(1, ja.t / .8)
		kot.x, kot.y, kot.zz = ja.x0 + (ja.X - ja.x0) * e, ja.y0 + (ja.Y - ja.y0) * e, 1.6 * (1 - e) + sin(e * pi) * 3.4 kot.niet = max(kot.niet, .1)
		if e >= 1 then
			local mocno, x, y = ja.mocno, ja.X - ja.x0, ja.Y - ja.y0 wolny() kot.niet = 0
			Bo.sypnij(kot.x, kot.y, .8, 12, { PAL.l2sluz, PAL.szlamj, PAL.l2wodaj }, 6) G.dzwiek("g_plusk", .9, 1.1)
			if mocno and zyje then local l = max(.1, sqrt(x * x + y * y)) G.boli(Bo.sila(w, 28, 34), x / l, y / l, 6, w) else kot.niet = max(kot.niet, 1) end
		end
		return
	end
	kot.niet = max(kot.niet, .2)
	if zyje and (s.st == "l2pbrzuch" or s.st == "l2pkaszl" and s.t < .5 or s.st == "l2pplucie" and s.t < .5) then
		if ja.t < .22 then local e = ja.t / .22 kot.x, kot.y, kot.zz = ja.x0 + (w.x - ja.x0) * e, ja.y0 + (w.y - ja.y0) * e, 2.4 * e -- jedzie na języku
		else
			-- w środku można bić, więc to nie jest scena: kotek stoi tuż za brzuchem i zasłania go cały baron
			if kot.scena then kot.scena, kot.zz, kot.anim, kot.t = nil, 0, "stoi", 0 end
			kot.x, kot.y, kot.vx, kot.vy, kot.kx, kot.ky = w.x - .62, w.y + .62, 0, 0, 0, 0
		end
	else
		-- wylatuje: sam się wybił = krótko i bez szkody, wypluty = daleko
		local dal = s.st == "l2pplucie" kot.scena, kot.anim, kot.t = { v = 0, l2p = true }, "stoi", 0 ja.leci, ja.t, ja.mocno = true, 0, dal
		local a = w and w.rot or 0 local x, y = w and w.x or kot.x, w and w.y or kot.y
		ja.x0, ja.y0 = x, y ja.X, ja.Y = Bo.Z.dojdzie(x, y, Bo.Z.w2(x, y, a, dal and 10 or 4.4))
	end
end
-- język rysuje każdy u siebie: kawałki od pyska do końca
function Bo.duszki(dodaj, duszek, czas)
	local w = Bo.w
	if not w or w.hp <= 0 then return end
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	local a, l, z1 = nil, 0, .3
	if st == "l2pbicz" or st == "l2pbicp" then
		local T = BT[fa] * 1.45 local q = st == "l2pbicz" and -1 or 1
		if t > T - .1 and t < T + .2 then local e = max(0, min(1, (t - T + .1) / .2)) a, l = w.rot + q * (116 - 120 * e), 7.2 * min(1, (T + .2 - t) / .08) end
	elseif st == "l2ppudl" then a, l = w.rot, 1 l = ZASJ * (t < 1.7 and 1 or max(0, (1.9 - t) / .2)) z1 = .1
	elseif st == "l2pbrzuch" and t < .22 then a, l = w.rot, ZASJ * (1 - t / .22)
	elseif st == "l2ppolk" and t > TP - .06 and t < 1 then a, l = w.rot, ZASJ * min(1, (t - TP + .06) / .06) end
	if not a or l < 1 then return end
	if st ~= "l2pbicz" and st ~= "l2pbicp" then l = min(l, Bo.Z.brzeg(w.x, w.y, a, ZASJ)) end
	local u, v = Bo.G.kier(a) local n = floor(l / .75)
	for i = 2, n do local e = i / n dodaj(duszek("bel2pjez" .. (i == n and 1 or 0), Bo.POC.l2pjez, i == n and 1 or 0), { x = w.x + u * l * e, y = w.y + v * l * e }, 3.6 + (z1 - 3.6) * e + sin(e * pi) * .5) end
end
-- na ziemi: kręgi na tonącym liściu i strzałka, w którą stronę wypluje
function Bo.podloga(ekran, O)
	local w = Bo.w
	if not w then return end
	for _, q in Bo.Be.kal do if q.kolor == WODA and q.ro > 3 then local X, Y = ekran(q.x, q.y) O.krag(X, Y, q.ro * (.3 + .6 * (q.t * .8 % 1)), 0, O.c(PAL.oslonaj)) O.krag(X, Y, q.ro * .8, 1, WODA) end end
	if w.hp > 0 and (w.stan == "l2pbrzuch" or w.stan == "l2pplucie" and w.t < .5) then
		local X, Y = ekran(w.x, w.y) local k = O.c(PAL.czerj)
		for i = 0, 4 do O.tor(X, Y, w.rot, 2.6 + i * 1.5, 3.5 + i * 1.5, .3, 1, k) end
		local u, v = Bo.G.kier(w.rot) local A, B = ekran(w.x + u * 10, w.y + v * 10) O.krag(A, B, 1.4, 1, k)
	end
end
Bo.POCISKI = { "l2pswia" }
function Bo.pocisk(p) p.fr = function() return floor(p.t * 20) % 2 end end

-- ---------- wejście na arenę ----------
-- na wodzie pływa sam cylinder; wynurza się spod niego żaba, kłania się, poprawia monokl i rechocze
Bo.SCENKA = { dl = 4.4, im = 2.7, f = function(w, t, N)
	local G = N.G
	w.rot, w.stan, w.x, w.y, w.ma = 45, "scena", w.dx, w.dy, nil
	if t < .7 then w.an, w.fr = "kapel", floor(t * 5) % 2 if N.raz("bul") then G.dzwiek("g_babelki", .9, .9) end
	elseif t < 1.1 then w.an, w.fr = "kapel", 2 if N.raz("oczy") then G.dzwiek("g_plusk", .7, 1.4) N.pyl(w.x, w.y, 1.6, 10, { PAL.l2wodaj, PAL.oslonaj }, 5) end
	elseif t < 1.35 then w.an, w.fr = "skok", 1 w.z = sin((t - 1.1) / .25 * pi) * 2 if N.raz("hop") then G.dzwiek("g_plusk", 1.2, .8) G.wstrzas(3) N.pyl(w.x, w.y, 2.6, 26, { PAL.l2wodaj, PAL.oslonaj, PAL.l2woda }, 9) end
	elseif t < 2.05 then w.z = 0 w.an, w.fr = "uklon", t < 1.85 and 0 or 1 if N.raz("uklon") then G.dzwiek("szmata", .8, 1) end
	elseif t < 2.6 then w.an, w.fr = "poprawia", floor(t * 7) % 2 if N.raz("mon") then G.dzwiek("wezel", .9, 1.7) end
	else w.an, w.fr = "ryczy", floor(t * 9) % 4 if N.raz("ryk") then G.dzwiek("g_zaba", 1.6, .45) G.dzwiek("g_brzuch", 1, .8) G.wstrzas(8) G.krag(w.x, w.y, 8, .7) G.krag(w.x, w.y, 5, .5) N.pyl(w.x, w.y, 3, 24, { PAL.l2wodaj, PAL.oslonaj, ZA }, 9) end end
end }
-- ---------- pokonany ----------
-- nadyma się ze złości za bardzo, uchodzi z niego powietrze i lata po arenie jak puszczony balonik, aż spada pusta skóra; cylinder nakrywa ją z góry
Bo.PADA = { dl = 4.6, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y, w.ma = "scena", 45, 0, w.sx, w.sy, nil
	if t < 1 then w.an, w.fr = "puchnie", min(3, floor(t * 4)) if N.raz("p" .. w.fr) then G.dzwiek("g_wdech", 1, 1 + w.fr * .2) end if t > .75 then w.x += sin(t * 70) * .08 end
	elseif t < 2.5 then
		local e = (t - 1) / 1.5 w.an, w.fr = "puchnie", 3 - floor(e * 3.9) w.ma = floor((1 - e * .5) * 10) / 10
		local a = e * 15 w.x, w.y = w.sx + sin(a) * 4.4 * sin(e * pi), w.sy + cos(a * .8) * 4.4 * sin(e * pi) w.z = sin(min(1, e * 1.1) * pi) * 3.6 + abs(sin(a * 2)) * .8 w.rot = a * 57
		if N.raz("prr" .. floor(t * 6)) then G.dzwiek("g_brzuch", 1, 1 + e) N.pyl(w.x, w.y, .5, 4, { PAP, PAL.l2sluz, PAL.krem }, 5, w.z + 1) end
	else
		w.an, w.fr = "flak", t < 3.1 and floor(t * 9) % 2 or t < 3.8 and 2 or 3
		if N.raz("plask") then G.dzwiek("g_plusk", 1, .7) G.dzwiek("cialo", 1, .8) G.wstrzas(5) N.pyl(w.x, w.y, 2, 20, { ZA, PAL.l2wodaj, FR }, 7) end
		if t > 3.1 and N.raz("kap") then G.dzwiek("uderzenie", .7, .8) G.dzwiek("szmata", .7, .8) G.wstrzas(2) end
		if t > 3.8 and N.raz("rech") then G.dzwiek("g_zaba", .7, 1.8) end
	end
end }
return Bo
