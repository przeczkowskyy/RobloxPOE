--!native
--!optimize 2
-- DRAGON'S CRAG, część druga: wygląd zwykłych potworów. Zachowanie jest w Sre4.luau (krytyk w Sre4p2.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre4n)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, KRE = PAL.tusz, PAL.papier, PAL.krem
local ZL, ZC, ZJ, LA, LJ, SAD = PAL.s4zlo, PAL.s4zloc, PAL.s4zloj, PAL.s4law, PAL.s4lawj, PAL.s4sad
local ST, SC, SJ, DR, DC, DJ = PAL.srzel, PAL.srzelc, PAL.srzelj, PAL.srdre, PAL.srdrec, PAL.srdrej
local kr, tar, walec, oko, iks, nogi, reka, lina, chod, dus = H.kr, H.tar, H.walec, H.oko, H.iks, H.nogi, H.reka, H.lina, H.chod, H.d
-- płomyk: k = wielkość, f = klatka
local function plomyk(o, x, y, z, k, f) local e = ({ 0, .5, 0, -.5 })[f % 4 + 1] * k kr(o, x, y, z, 2.6 * k, 1.6 * k, LA) o:m(x + e * .4, y, z + .4 * k, 1.8 * k, 1.8 * k, 2.4 * k, LJ) o:m(x + e, y, z + 2.4 * k, .9 * k, .9 * k, 1.4 * k, LJ) end
M.plomyk = plomyk

-- pisklę smoka z czkawką. an: stoi 4, idzie 8, wdech 4 (rosną policzki), hik 3 (odskakuje od własnego ognia), siad 4 (usiadł z wrażenia)
function M.smyk(rot, an, f)
	local o = R.model(rot, 1.45)
	local A, C, J, BR = PAL.s4mal, PAL.s4malc, PAL.s4malj, PAL.s4brz
	local s, bob, prze, pol, zz, sk, og, zam = 0, 0, 0, 0, 0, 12, 0, false
	if an == "wdech" then pol = ({ .3, .7, 1, 1.2 })[f + 1] prze = ({ -4, -8, -12, -14 })[f + 1] sk = ({ 10, 24, 40, 46 })[f + 1] bob = f * .4 zam = f > 1
	elseif an == "hik" then prze = ({ 26, 12, 2 })[f + 1] zz = ({ 2.6, 1.6, 0 })[f + 1] sk = ({ 78, 52, 20 })[f + 1] zam = f < 2
	elseif an == "siad" then prze, bob, sk, og = -8, -1 + f % 2 * .3, -20, f * 6 else s, bob = chod(an, f, .5, 1.1) prze = an == "idzie" and 9 or 0 sk = 14 + bob * 26 og = s * 22 end
	if an == "siad" then for q = -1, 1, 2 do o:m(q * 2.6, -3.4, 0, 2.4, 3.6, 2.2, A) o:m(q * 2.6, -5.2, .4, 2, .6, 1.6, BR) end else nogi(o, 1.9, s, 2, 1.8 + zz, A, C, 3.2) end
	local b = o:at(0, 0, (1.8 + bob + zz) * .1, 0, 1, prze)
	kr(b, 0, .3, 0, 8, 5.6, A) b:m(0, .3, 5, 5, 4.6, 1, A) b:m(0, -3.6, .3, 4.4, .8, 4.8, BR) for i = 0, 2 do b:m(0, -4.1, .9 + i * 1.5, 3.6, .3, .4, PAL.s4brzc) end
	local t = b:at(0, .34, .12, og) for i = 0, 4 do t:m(0, 1 + i * 1.7, max(-.6, .4 - i * .3) + (i > 2 and (i - 2) * .8 or 0), 2.8 - i * .4, 2, 2.4 - i * .3, i % 2 == 0 and A or C) end t:m(0, 9.8, 1.4, 2.4, 1, 1.6, LA) t:m(0, 10.4, 1.7, 1.2, 1, 1, LJ)
	for i = 0, 2 do b:m(0, 4.1, 1 + i * 1.7, .9, .9, 1.2, J) end
	for q = -1, 1, 2 do local w = b:at(q * .34, .16, .4, 0, 1, 0, -q * sk) w:m(q * .4, .4, 0, .9, .9, 3, C) w:m(q * 1.8, .5, 1, 2.8, .5, 2.2, J) w:m(q * 1.5, .5, .2, 1.8, .5, 1, J) end
	for q = -1, 1, 2 do b:m(q * 2.6, -3.5, 2.6 - (an == "hik" and 1 or 0), 1.3, 2, 1.3, C) end
	local h = b:at(0, -.08, .54, 0, 1, an == "wdech" and -6 * pol or an == "hik" and 6 or -prze * .5)
	kr(h, 0, 0, 0, 9, 1.2, A) h:m(0, 0, .8, 8, 6.4, 4.4, A) h:m(0, .3, 5, 6, 4.8, .9, A) h:m(0, -3.9, .5, 4.8, 2.4, 2.5, J) for q = -1, 1, 2 do h:m(q * 1.2, -5.2, 2, .7, .3, .6, INK) h:m(q * 2.2, .9, 5.4, 1.3, 1.3, 1.4, BR) h:m(q * 2.3, 1.2, 6.6, .8, .8, 1, KRE) h:m(q * 4.6, .8, 2, 1, 2, 2.2, C) end
	h:m(0, .6, 5.8, .9, 1.4, 1.4, J) h:m(0, 2.6, 4.6, .9, 1, 1.4, J)
	for q = -1, 1, 2 do h:m(q * (3.3 + pol * 1.1), -2.6, .4, 1.6 + 2.6 * pol, 2.6 + 1.6 * pol, 1.7 + 1.8 * pol, pol > .6 and PAL.srherj or PAL.s4koz) oko(h, q * 2.1, -3.2, 2.9, 1.9, 2.3, zam) end
	if an == "siad" then for i = 0, 2 do local a = i * 2.09 + f * .5 h:m(cos(a) * 5.4, sin(a) * 4, 8 + i % 2 * .6, 1.1, 1.1, 1.1, ZL) end h:m(0, -5.2, .8, 1.4, .4, .9, INK) for i = 0, 1 do h:m(i * .8 + f * .3, -5.6 - i, 3.6 + i * 1.6 + f * .5, 1.4 + i * .6, 1.2, 1.2, PAL.s4par) end
	elseif an == "hik" then h:m(0, -5.2, .4, 3.4, .5, 2, INK) if f < 2 then plomyk(h, 0, -7.4, .2, 1.4 - f * .4, f) if f == 0 then plomyk(h, .4, -10.4, .4, 1, 1) end end
	else h:m(0, -5.2, .9, pol > 0 and 1 or 2.6, .3, pol > 0 and .9 or .5, INK) if pol == 0 then h:m(-1, -5.2, .2, .7, .3, .8, PAP) end end
	return dus(o, { prog = .42 })
end

-- upieczony rycerz: w zbroi, a pod nią złocisty kurczak w gaciach w serduszka. an: stoi 4, idzie 8, mierzy 3, pchnij 3, trzask 2 (zbroja pęcznieje), goly 6, wraca 3
function M.kurczak(rot, an, f)
	local o = R.model(rot, 1.6)
	local s, bob, prze, p, l, wid = 0, 0, 0, -62, -34, 0
	local goly = an == "goly" or an == "wraca" and f < 1
	if an == "mierzy" then prze = ({ -4, -8, -10 })[f + 1] p = ({ -72, -80, -84 })[f + 1] wid = ({ 2, 4, 5 })[f + 1] l = -20
	elseif an == "pchnij" then prze = ({ 16, 12, 6 })[f + 1] p, wid = -88, ({ -9, -7, -3 })[f + 1] l = 30
	elseif an == "trzask" then bob, p, l = f * .6, -30, -30 elseif an == "goly" then s = f > 1 and sin(f * pi / 2) * .5 or 0 bob = abs(s) p, l = 18, 18 prze = 6 else s, bob = chod(an, f, .4, 1) prze = an == "idzie" and 7 or 0 end
	local BR, BC, BJ = PAL.p5kor or PAL.srdrej, PAL.srdre, PAL.s4szy
	if goly then for q = -1, 1, 2 do local u = -s * q * 2 o:m(q * 1.9, u, 1 + max(0, s * q) * 1.6, 1.5, 1.5, 2.6, PAL.s4brz) o:m(q * 1.9, u, max(0, s * q) * 1.6, 2.4, 2.8, 1.2, PAP) o:m(q * 1.9, u, 2.6, 2.6, 2.8, 1.6, PAL.s4szyc) end
	else nogi(o, 1.9, s, 2.3, 3, ST, SC, 3.8) for q = -1, 1, 2 do o:m(q * 1.9, -s * q * 1.6 - 1, 2.2 + max(0, s * q), 2.5, 2.2, 1, SJ) end end
	local b = o:at(0, 0, (3 + bob) * .1, 0, 1, prze)
	if goly then
		kr(b, 0, .2, .4, 7.6, 5.4, PAL.s4szyc) b:m(0, -.4, 1.6, 6, 6.2, 3.4, PAL.s4szy) b:m(0, -3.4, 2.2, 3, .6, 2, PAL.s4brz) b:m(0, 0, -.2, 7.4, 6.6, 2.4, PAP) for i = 0, 2 do b:m(-2.2 + i * 2.2, -3.4, .5, 1.1, .4, 1, LA) b:m(3.8, -1.8 + i * 1.8, .5, .4, 1.1, 1, LA) end
	else
		local k = an == "trzask" and 1 + f * .12 or 1 kr(b, 0, 0, .4, 8 * k, 5.4, ST) b:m(0, -3, 1.4, 5.4 * k, 1.6, 3.8, SJ) b:m(0, -3.8, 2, .8, .5, 3, SC) b:m(0, 0, -.4, 6.6, 5.8, 1.6, SC) b:m(0, -3, -1, 3, .5, 2, PAL.srgra) b:m(0, 0, .3, 7, 6.2, .5, LA) for q = -1, 1, 2 do b:m(q * 2, -3.9, 2.4 + (q > 0 and 1 or 0), .5, .3, 1.6, LA) b:m(q * 4.1, 0, 4, 2.8, 4, 2.4, SJ) b:m(q * 4.1, 0, 3.6, 2.9, 4.2, .6, LA) end
	end
	-- hełm z dymiącą szparą i przypaloną kitą
	local h = b:at(0, 0, .58, 0, 1, -prze * .6 + (an == "goly" and 6 or 0)) kr(h, 0, 0, 0, 6.6, 1.2, SC) h:m(0, 0, .8, 6, 5.6, 4.6, ST) h:m(0, .2, 5.2, 4.8, 4.6, .9, ST) h:m(0, -2.9, 1, 4.4, .8, 1.8, SJ) for i = -1, 1 do h:m(i * 1.2, -3.4, 1.3, .5, .3, 1.2, INK) end h:m(0, -3, 2.9, 5, .6, 1.7, INK)
	for q = -1, 1, 2 do if an == "goly" then h:m(q * 1.3, -3.3, 2.9, 1.5, .4, 1.6, PAP) h:m(q * 1.2, -3.6, 3 + f % 2 * .3, .7, .3, .7, INK) else h:m(q * 1.3, -3.3, 3.2, 1.2, .4, 1, LJ) end end
	h:m(0, .6, 6, 1, 3.4, 1.8, PAL.srher) h:m(0, 2.4, 5.4, 1, 1.8, 2.4, SAD) h:m(0, 1.4, 7.6, .8, 1.4, 1, SAD)
	if not goly then for i = 0, 1 do local e = (f % 4) * .5 h:m(-2 + i * 3.6 + e * .4, .6, 7 + i * 1.4 + e, 1.5, 1.4, 1.3, PAL.s4par) end end
	-- ręce; widelec do pieczenia z kiełbaską
	local KO, DL = goly and PAL.s4szyc or ST, goly and PAL.s4brz or SC
	if an == "goly" then for q = -1, 1, 2 do local a = b:at(q * .36, -.1, .4, 0, 1, -36, q * 28) a:m(0, 0, -4, 1.8, 1.8, 4.4, KO) a:m(0, 0, -5, 1.2, 1.2, 1.2, PAP) end o:at(.62, .2, 0, 30):m(0, 0, 0, 1, 14, 1, DC) o:at(.62, .2, 0, 30):m(0, -8, 0, 3, 1, 1, SJ)
	elseif not goly then
		reka(b, -1, 4, 4.8, l, 10, KO, DL, 2, 3.6)
		local a = reka(b, 1, 4, 4.8, p, 4, KO, DL, 2, 3.6) local w = a:at(0, wid * .1, 0, 0, 1, -p - prze + (({ mierzy = ({ -44, -16, -4 })[f + 1], pchnij = 0, idzie = -52 })[an] or -74)) w:m(0, -3, -.5, 1, 15, 1, DR) w:m(0, -10.8, -.8, 4.2, 1, 1.5, SC) for i = -1, 1 do w:m(i * 1.6, -13, -.4, .7, 3.8, .8, SJ) end walec(w, 0, -13.6, 0, 2, 6.4, PAL.srherc) w:m(-1.6, -13.8, .9, .7, 1.4, .3, PAL.srherj) w:m(1.4, -13.8, .9, .7, 1.4, .3, PAL.srherj)
	end
	return dus(o, { prog = .48 })
end
-- kawałek zbroi w locie: f / 2 = który, f % 2 = obrót
function M.blacha(f)
	local o = R.model(45 + f * 40, 1.5) local b = o:at(0, 0, .2, 0, 1, f % 2 * 50) local k = floor(f / 2) % 4
	if k == 0 then b:m(0, 0, 0, 5.4, 1.4, 4, SJ) b:m(0, -.6, 1, .8, .6, 2.6, SC) elseif k == 1 then kr(b, 0, 0, 0, 3.4, 2, SJ) b:m(0, 0, -.4, 3.4, 3.4, .6, LA) elseif k == 2 then b:m(0, 0, 0, 2.6, 2.6, 3.6, ST) b:m(0, -1.4, 0, 2.6, 2, 1, SC) else b:m(0, 0, 0, 4.4, 1.2, 2.2, ST) b:m(0, -.5, .6, 4, .5, .6, LA) end
	return R.duszek(o, { prog = .4 })
end

-- bracia z kuszą: mniejszy siedzi na barana i celuje. an: stoi 4, idzie 8, mierzy 3, strzal 3, kreci 4 (naciąga korbą), kloca 4 (górny okłada dolnego)
function M.bracia(rot, an, f)
	local o = R.model(rot, 1.4)
	local FU, FJ, FC, RO = PAL.szczur, PAL.szczurj, PAL.szczurc, PAL.roz
	local s, bob, prze, ku, gl, gg, cof = 0, 0, 0, 0, 0, 0, 0
	if an == "mierzy" then gg = -4 + f * 2 elseif an == "strzal" then prze, cof = ({ -20, -12, -5 })[f + 1], ({ 2.4, 1.6, .6 })[f + 1] gg = prze elseif an == "kloca" then gl = ({ 0, 14, 4, 0 })[f + 1] elseif an == "kreci" then bob = f % 2 * .4 else s, bob = chod(an, f, .4, 1) prze = an == "idzie" and 8 or 0 end
	nogi(o, 2.1, s, 2.3, 2.4, FC, RO, 3.8)
	lina(o, 0, 2.6, 3, s * 4, 9, 2.4 + bob, 1.6, 6, 1, RO)
	-- dolny: gruby, w pasiastych gaciach, z hełmem za małym o trzy numery
	local b = o:at(0, cof * .05, (2.4 + bob) * .1, 0, 1, prze * .6)
	kr(b, 0, 0, 0, 8, 5, FC) b:m(0, -3.4, .6, 4.6, .8, 3.6, FJ) for i = 0, 2 do b:m(0, 0, i * .9, 8.2 - i * .1, 6.2, .46, i % 2 == 0 and PAL.srher or PAP) end
	local h = b:at(0, -.12, .48, 0, 1, gl) h:m(0, 0, 0, 6.4, 5.6, 4.2, FC) h:m(0, -3.4, .2, 3.4, 2.6, 2.2, FJ) h:m(0, -5, 1.4, 1.4, .8, 1.1, RO) h:m(0, -4.6, -.2, 1.1, .4, .8, PAP)
	for q = -1, 1, 2 do if an == "kloca" and (f == 1 or f == 2) then iks(h, q * 1.8, -3, 2.8, 1.5) else oko(h, q * 1.8, -2.9, 2, 1.4, 1.7) end tar(h, q * 3.8, .6, 3.2, 3, .8, FC) tar(h, q * 3.8, .2, 3.2, 1.8, .8, RO) end
	h:m(0, .4, 4, 4, 3.8, 1.2, ST) h:m(0, .4, 5, 2.4, 2.4, .7, SJ)
	-- górny
	local cx = an == "idzie" and s * 3 or 0
	local g = b:at(cx * .02, .14, .92, 0, 1, gg, cx) for q = -1, 1, 2 do g:m(q * 2.6, -2, -2.6, 1.7, 2, 3.6, FU) g:m(q * 2.6, -3, -3, 1.8, 2.6, .9, RO) end g:m(0, 0, 0, 5, 4.2, 4.4, PAL.srgra) g:m(0, -2.2, .6, 3, .5, 3, FJ) g:m(0, 0, 0, 5.3, 4.5, .8, DC)
	local e = g:at(0, -.04, .44, 0, 1, an == "mierzy" and 8 or 0) e:m(0, 0, 0, 5.2, 4.6, 3.6, FU) e:m(0, -3, .2, 2.4, 2.2, 1.8, FJ) e:m(0, -4.2, 1.2, 1.1, .7, .9, RO) for q = -1, 1, 2 do oko(e, q * 1.4, -2.4, 1.6, 1.2, 1.5, an == "mierzy" and q < 0 or an == "strzal") tar(e, q * 3.1, .6, 2.8, 2.6, .8, FU) tar(e, q * 3.1, .2, 2.8, 1.5, .8, RO) end
	e:m(0, .3, 3.4, 5.6, 5, 1, PAL.srgrac) e:m(0, .3, 4.2, 4.2, 3.8, 1, PAL.srgra) e:m(2.2, 1, 4.6, .7, 2.2, 1.8, PAL.srher)
	-- kusza większa od nich obu
	local k = g:at(0, (-.3 + (an == "strzal" and .14 or 0)), an == "kloca" and .1 or .24, 0, 1, an == "kreci" and 50 or an == "kloca" and 40 or 0) k:m(0, -3.6, 0, 1.7, 11, 1.5, DR) k:m(0, -4, 1.4, .8, 9, .4, DC) k:m(0, 2.2, -.8, 2, 2.6, 2.2, DC)
	for q = -1, 1, 2 do for i = 0, 3 do k:m(q * (1 + i * 1.7), -8.2 + i * i * .28, .1, 2, 1.1 - i * .1, 1.3, i % 2 == 0 and DJ or DR) end local nap = an ~= "strzal" and an ~= "kreci" for i = 0, 4 do k:m(q * (6 - i * 1.3), nap and -6 + i * 1.3 or -6.2 + i * .2, .7, 1.5, .4, .3, PAP) end end
	if an ~= "strzal" and an ~= "kreci" then k:m(0, -5, 1.7, .8, 10.4, .8, DJ) k:m(0, -11, 1.4, 1.6, 1.8, 1.4, SJ) for q = -1, 1, 2 do k:m(q * .6, .2, 1.8, .4, 1.8, .9, PAL.srher) end end
	if an == "kreci" then local w = k:at(.12, .3, .06, 0, 1, f * 90) w:m(1.4, 0, -2, .7, .8, 4, SC) w:m(2.2, 0, 1.2, 1.8, .9, .9, DJ) end
	for q = -1, 1, 2 do local a = g:at(q * .27, -.04, .34, 0, 1, an == "kloca" and q > 0 and ({ -150, -40, -90, -160 })[f + 1] or -72, -q * 8) a:m(0, 0, -3.8, 1.4, 1.4, 4, PAL.srgraj) a:m(0, 0, -4.6, 1.5, 1.5, 1, FU) if an == "kloca" and q > 0 then a:m(0, -.6, -5.2, 1.2, 5.4, 1.2, DJ) end end
	for q = -1, 1, 2 do reka(b, q, 4, 4.2, an == "kloca" and -150 or -26, 12, FC, RO, 1.8, 3) end
	return dus(o, { prog = .48 })
end
-- bełt w locie
function M.belt(r, f) local o = R.model(r * 22.5, 1.5) o:m(0, 0, 1, 1, 12, 1, DJ) o:m(0, -7, .7, 2, 2.4, 1.6, SJ) o:m(0, -8.6, 1, 1, 1.2, 1, SJ) for q = -1, 1, 2 do o:m(q * .8, 5, 1.1, .5, 2.8, .9, PAL.srher) end o:m(0, 5, 1.8, .5, 2.8, 1, PAP) for i = 0, 2 do o:m((i - 1) * 1.8, 9 + (i + f) % 3 * 1.6, 1.2, .4, 3, .4, PAP) end return R.duszek(o, { prog = .4 }) end

-- troll mytnik z mostem na plecach. an: stoi 4, idzie 8, zamach 3 (most nad głową), bum 3 (most leży przed nim), lapa 2 (dawaj monetę), klaps 3, foch 2
local function most(o, x, y, z, pio) -- kamienny mostek; pio = stoi pionowo na plecach
	local SK, SKC, SKJ = PAL.s4skaj, PAL.s4ska, PAL.srkamj
	local b = o:at(x * .1, y * .1, z * .1, 0, 1, pio or 0)
	for i = -3, 3 do local h = 2.2 - i * i * .2 b:m(0, i * 2.9, h, 8.6, 3, 1.7, i % 2 == 0 and SK or SKC) for q = -1, 1, 2 do b:m(q * 4, i * 2.9, h + 1.5, 1.4, 2.7, 1.9, i % 2 == 0 and SKJ or SK) end end
	for q = -1, 1, 2 do b:m(0, q * 9.4, -.9, 8.8, 2.4, 3, SKC) b:m(0, q * 6, .2, 6.4, 1, 1.8, PAL.s4skac) end b:m(1.6, 2, 4, 3, 2.4, .4, PAL.s4mch) b:m(-4, -4, 4.6, 1.6, 2.4, .4, PAL.s4mch)
end
M.most = most
function M.troll(rot, an, f)
	local o = R.model(rot, 1.75)
	local A, C, J = PAL.s4tro, PAL.s4troc, PAL.s4troj
	local s, bob, prze, l, p, gl = 0, 0, 5, -16, -16, 0
	if an == "zamach" then prze = ({ -4, -10, -14 })[f + 1] l = ({ -120, -160, -172 })[f + 1] p = l bob = f * .4 elseif an == "bum" then prze = ({ 30, 26, 16 })[f + 1] l = ({ -62, -56, -50 })[f + 1] p = l bob = -1
	elseif an == "lapa" then prze, p, l, gl = 8, -84 + f * 5, 14, f * 6 elseif an == "klaps" then prze = ({ -6, 16, 10 })[f + 1] p = ({ -150, -60, -40 })[f + 1] l = ({ -130, -64, -44 })[f + 1] elseif an == "foch" then prze, gl, l, p = -4, 4 + f * 3, -58, -58 else s, bob = chod(an, f, .6, 1.2) l, p = l + s * 22, p - s * 22 if an == "idzie" then prze = 10 end end
	nogi(o, 2.8, s, 3.4, 2.6, C, A, 5.4) for q = -1, 1, 2 do for i = -1, 1 do o:m(q * 2.8 + i * 1.1, -s * q * 2.2 - 3.3, max(0, s * q) * 1.8, .8, .7, .8, KRE) end end
	local b = o:at(0, 0, (2.6 + bob) * .1, 0, 1, prze)
	kr(b, 0, 0, 0, 11.4, 6.6, A) kr(b, 0, .2, 6, 9.6, 2.4, A) b:m(0, -4.7, .8, 6.6, 1.2, 4.6, J) b:m(0, -5.4, 2, .9, .3, .8, C) b:m(0, 0, -.3, 9.4, 8, 1.8, DR) b:m(0, -4.4, -1.6, 4, .7, 2.6, DJ) b:m(-2.6, -4.7, .4, 2, .9, 2.2, PAL.srdre) b:m(-2.6, -5.2, 1.2, .8, .3, .8, ZL)
	for q = -1, 1, 2 do b:m(q * 3.4, .6, 7.6, 1.8, 6, .8, DC) end
	if an ~= "zamach" and an ~= "bum" then most(b, 0, 6.6, 6.4, 82) end
	-- łeb: nos jak ogórek, dwa kły, czapka kasjera
	local h = b:at(0, -.34, .66, 0, 1, -prze * .6 + gl, an == "lapa" and 6 or 0)
	h:m(0, 0, 0, 7.4, 6.4, 5.2, A) h:m(0, .2, 4.8, 6, 5.2, 1, A) h:m(0, -2.6, -.4, 6.4, 3, 2, C) h:m(0, -5.2, 1.6, 2.6, 4.4, 2.4, J) h:m(0, -7.4, 1.4, 3, 1.4, 2.4, PAL.s4koz) h:m(1, -7.4, 3.6, .8, .8, .8, J)
	for q = -1, 1, 2 do oko(h, q * 2.2, -3.2, 3, 1.4, 1.5, an == "foch") h:m(q * 2.2, -3.5, 4.5 + (an == "lapa" and q > 0 and .7 or 0), 2.2, .6, .7, SAD) h:m(q * 2.2, -4.2, 0, .9, .9, 1.8, PAP) h:at(q * .4, .06, .3, 0, 1, 0, q * 62):m(0, 0, 0, 1.6, 2.4, 4, A) h:m(q * 1, -4.2, 1.1, .5, .4, .4, INK) end
	h:m(0, .4, 5.4, 6, 5.4, 1.4, PAL.srgrac) h:m(0, -2.8, 5.4, 5, 2.4, .5, INK) h:m(0, .4, 6.6, 6.6, 6, .8, PAL.srgra) h:m(0, -2.7, 5.9, 1.6, .5, 1.6, ZL)
	for q = -1, 1, 2 do
		local r = q > 0 and p or l local a = b:at(q * .56, -.04, .66, 0, 1, r, an == "foch" and q * 34 or an == "zamach" and q * 6 or -q * 7) a:m(0, 0, -6, 2.9, 3, 7, A) a:m(0, -.1, -8.4, 3.6, 3.8, 2.9, J)
		if an == "lapa" and q > 0 then a:m(0, -1.6, -11, 3.8, 1.4, 3, J) for i = -1, 1 do a:m(i * 1.3, -1.6, -12.8, 1, 1.2, 2, J) end end
	end
	if an == "zamach" then most(b, 0, -1 - f, 17.6 + f * .5, -6) elseif an == "bum" then most(o, 0, -15, ({ .4, 0, 0 })[f + 1], 0) end
	if an == "foch" then for q = -1, 1, 2 do h:m(q * 5 + f, 1, 7.4 + f, 1.6, 1.4, 1.2, PAL.s4par) end end
	return dus(o, { prog = .55 })
end

-- gniazdo: komin z zamku, który już nie istnieje; w palenisku oczy, z góry lezie sadza
function M.komin(f, z)
	local o = R.model(0, 1.35) local d = ({ 0, .5, 0, -.5 })[f % 4 + 1] local n = z == 2 and 4 or 6
	kr(o, 0, 0, 0, 26, 1.2, PAL.s4wegc) o:m(0, 0, 0, 17, 14, 8, PAL.s4skac) o:m(0, 0, 7.4, 18.6, 15.6, 1.8, PAL.s4skaj)
	for i = 0, 7 do o:m(-6.4 + i % 4 * 4.2, -7.2, .6 + floor(i / 4) * 3.6 + .2, 3.4, .5, 2.8, i % 3 == 0 and PAL.s4skaj or PAL.s4ska) end
	o:m(0, -7.4, .6, 8.4, 1, 6.4, SAD) o:m(0, -7.8, .4, 6.6, .6, 1.8 + d * .6, LA) o:m(d, -8, .4, 3.4, .6, 2.6, LJ) for q = -1, 1, 2 do o:m(q * 1.9 + d * .4, -8.1, 3.8, 1.6, .4, 1.6, PAP) o:m(q * 1.8 + d * .5, -8.4, 4, .8, .3, .8, INK) end
	for i = 0, n - 1 do local w = 10.4 - i * .5 o:m(d * i * .12, .8, 9 + i * 3, w, w * .9, 3.1, i % 2 == 0 and PAL.s4ska or PAL.s4skac) o:m(d * i * .12 + (i % 2 * 4 - 2), .8 - w * .45, 9.5 + i * 3, 3.4, .5, 2, PAL.s4skaj) o:m(d * i * .12 + w * .5, .8 + (i % 2 * 3 - 1.5), 9.5 + i * 3, .5, 3, 2, PAL.s4skac) end
	local t = 9 + n * 3 o:m(d * .8, .8, t, 10.4, 9.6, 1.6, PAL.s4skaj) o:m(d * .8, .8, t + 1.5, 6, 5.4, .4, SAD) o:m(d * .8 - 3.4, 2.6, t + 1.4, 3, 3, 2.4, PAL.s4ska)
	for i = 0, 2 do local e = (f + i * 1.3) % 4 kr(o, d * .8 + i * .8 - .6, .8, t + 2 + e * 1.8, 5 + e * .8, 2, SAD) end
	for q = -1, 1, 2 do o:m(d * .8 + q * 1.5, -1.8, t + 1.8, 1.2, .5, 1.3, PAP) o:m(d * .8 + q * 1.5, -2.1, t + 2, .6, .4, .6, INK) end
	o:m(9.6, -5, 0, 4, 3.6, 3, PAL.s4skac) o:m(-9, -6, 0, 3, 3, 2, PAL.s4ska) o:at(1.05, .1, 0, 0, 1, 0, 16):m(0, 0, 0, 1, 1, 16, DR) o:at(1.05, .1, 0, 0, 1, 0, 16):m(0, 0, 14.6, 4.6, 4.6, 2.6, SAD)
	return R.duszek(o, { prog = .55, hatch = true })
end
-- kłębek sadzy: f 0-7 podskakuje, 8-9 pęcznieje przed wybuchem
function M.sadza(rot, f)
	local o = R.model(rot, 1.25) local skok = f < 8 and abs(sin(f / 8 * pi)) or 0 local z, k = skok * 5, f == 8 and 1.16 or f == 9 and 1.34 or f == 0 and .86 or 1
	local w = f == 0 and 1.16 or 1 kr(o, 0, 0, z, 7 * w * k, 5.2 * k, SAD) o:m(0, 0, z + .8 * k, 5.6 * w * k, 5.6 * w * k, 5.2 * k, SAD) for i = 0, 7 do local a = i * pi / 4 + f * .2 o:m(cos(a) * 3.9 * w * k, sin(a) * 3.9 * w * k, z + 1 + i % 3 * 1.4, 1.2, 1.2, 1.2, PAL.s4wegc) end
	for q = -1, 1, 2 do oko(o, q * 1.6, -3.7 * w * k, z + 2.4 * k, 1.8, f > 7 and 2.6 or 2.2) o:m(q * 2.6, .4, z + 5.6 * k, 1, 1, 1.6, PAL.s4wegc) o:m(q * 1.8, -1, max(0, z - .8), 1.3, 1.6, .9, PAL.s4weg) end if f > 7 then o:m(0, -3.8 * k, z + 1, 1.4, .4, 1, LA) end
	return R.duszek(o, { prog = .42 })
end

-- pustelnik ze skarbca: krab w cudzym pucharze. an: stoi 4, idzie 8, szczypie 3, chowa 3, kreci 4, zawrot 4
function M.pustelnik(rot, an, f)
	local o = R.model(an == "kreci" and rot + f * 22 or rot, 1.5)
	local A, C, J = PAL.srherj, PAL.srher, PAL.s4koz
	local s, bob, ch, prze, l, p = 0, 0, 0, 0, -50, -50
	if an == "chowa" then ch = ({ .4, .8, 1 })[f + 1] elseif an == "kreci" then ch = 1 elseif an == "szczypie" then l = ({ -120, -84, -60 })[f + 1] p = l prze = ({ -8, 12, 6 })[f + 1] else s, bob = chod(an, f, .4, .8) end
	if an == "zawrot" then prze, l, p = 0, -140 - f % 2 * 20, -140 - (f + 1) % 2 * 20 end
	if ch < .9 then for q = -1, 1, 2 do for i = 0, 2 do local u = sin(f / 8 * 2 * pi + i * 2 + (q > 0 and pi or 0)) * (an == "idzie" and 1 or 0) local a = o:at(q * (.36 - ch * .2), (i - 1) * .24 + .04, .3, 0, 1, u * 16, -q * (54 - max(0, u) * 14)) a:m(0, 0, -5, 1.3, 1.3, 5, i % 2 == 0 and A or C) a:m(0, 0, -7, .9, .9, 2.4, J) end end end
	-- puchar leży na grzbiecie, otworem do przodu; schowany stoi na wieczku
	if ch < .9 then
		local b = o:at(0, 0, (3 + bob - ch * 2) * .1, 0, 1, prze) kr(b, 0, -1, 0, 7.4 - ch * 2, 3.8, A) b:m(0, -4, 1, 4.4, 1, 1.8, J) b:m(0, -4.6, 1.2, 2.4, .4, .6, INK)
		for q = -1, 1, 2 do b:m(q * 1.6, -3.4, 3.4 - ch * 2, .8, .8, 2.6, C) if an == "zawrot" then iks(b, q * 1.6, -4, 6.8, 1.8) else oko(b, q * 1.6, -3.8, 5.6 - ch * 2, 1.7, 1.7) end
			local a = b:at(q * .4, -.3, .24, 0, 1, q > 0 and p or l, -q * 24) a:m(0, 0, -4.4, 1.6, 1.6, 5, C) local k = q > 0 and 1.3 or 1 a:m(-1 * k, 0, -7.6 * k, 1.5 * k, 2 * k, 3.6 * k, A) a:m(1.1 * k, 0, -7.2 * k, 1.2 * k, 1.8 * k, 3 * k, J) end
		local g = b:at(0, .16, .26, 0, 1, -58 + ch * 30) kr(g, 0, 0, 0, 7.6, 1.2, ZJ) kr(g, 0, 0, 1, 8.8, 4.4, ZL) kr(g, 0, 0, 5.2, 6, 1.4, ZC) kr(g, 0, 0, 6.4, 2.6, 3, ZL) kr(g, 0, 0, 9, 6.2, 1.2, ZL) kr(g, 0, 0, 10, 4.4, .5, ZJ) for i = 0, 3 do local a = i * pi / 2 g:m(cos(a) * 4.3, sin(a) * 4.3, 2.4, 1.6, 1.6, 1.8, i % 2 == 0 and LA or PAL.srgraj) end
	else
		-- wirujący bączek: puchar do góry dnem
		local k = an == "kreci" and ({ 0, 6, 0, -6 })[f % 4 + 1] or 0 local g = o:at(0, 0, .04, 0, 1, 0, k) kr(g, 0, 0, 0, 10, 1.4, ZJ) kr(g, 0, 0, 1.2, 9.2, 4.6, ZL) kr(g, 0, 0, 5.6, 6.4, 1.6, ZC) kr(g, 0, 0, 7, 2.8, 3.2, ZL) kr(g, 0, 0, 10, 6.6, 1.3, ZL) kr(g, 0, 0, 11.2, 4.6, .5, ZJ)
		for i = 0, 3 do local a = i * pi / 2 g:m(cos(a) * 4.4, sin(a) * 4.4, 2.6, 1.7, 1.7, 1.9, i % 2 == 0 and LA or PAL.srgraj) end for q = -1, 1, 2 do g:m(q * 1.5, -4.8, 3.4, 1.4, .4, 1.4, INK) g:m(q * 1.5, -5.1, 3.6, 1, .3, 1, PAP) g:m(q * 1.5 + .1, -5.3, 3.7, .5, .3, .6, INK) end
	end
	if an == "zawrot" then for i = 0, 2 do local a = i * 2.09 + f * .5 o:m(cos(a) * 5, sin(a) * 4 - 2, 12 + i % 2, 1.2, 1.2, 1.2, LJ) end end
	return dus(o, { prog = .46 })
end
-- moneta w locie, obraca się
function M.monetka(f) local o = R.model(45 + f * 45, 1.5) tar(o, 0, 0, 1.6, 3, .8, ZL) tar(o, 0, -.4, 1.6, 1.6, .5, ZJ) return R.duszek(o, { prog = .4, hatch = false }) end

-- gołąb krytyk: beret, apaszka i bardzo wypięta pierś. an: stoi 4, idzie 8 (głowa zostaje w tyle i dogania), nadyma 3, leci 4, laduje 2, dziobie 3
function M.golab(rot, an, f)
	local o = R.model(rot, 1.5)
	local A, C, J = PAL.s4szr, PAL.s4szrc, PAL.srzelj
	local s, bob, prze, gx, sk, pi_, gl = 0, 0, -14, 0, 0, 1, 0
	if an == "nadyma" then pi_ = ({ 1.1, 1.24, 1.36 })[f + 1] prze = -20 gl = -10 elseif an == "leci" then sk = ({ 70, 20, -40, 10 })[f + 1] prze = 10 bob = ({ 0, 1, 1.4, .6 })[f + 1] elseif an == "laduje" then sk = 60 - f * 40 prze = -24 bob = -1 elseif an == "dziobie" then prze = ({ -24, 26, 8 })[f + 1] gx = ({ 1, -3, -1 })[f + 1] else s, bob = chod(an, f, .3, .6) if an == "idzie" then gx = ({ -1.6, -.6, .6, 1.6, -1.6, -.6, .6, 1.6 })[f + 1] end end
	if an ~= "leci" then for q = -1, 1, 2 do local u = -s * q * 2 o:m(q * 1.6, u, max(0, s * q) * 1.4 + .6, .9, .9, 3, PAL.srherj) o:m(q * 1.6, u - .7, max(0, s * q) * 1.4, 2.2, 2.8, .7, PAL.srherj) end end
	local b = o:at(0, 0, (3.2 + bob) * .1, 0, 1, prze)
	kr(b, 0, .4, 0, 8 * pi_, 5.6, A) b:m(0, -1.6, .8, 6.6 * pi_, 5.4 * pi_, 4.4, J) b:m(0, -4 * pi_, 1.4, 4.4 * pi_, 1, 3, PAP) b:m(0, 5.4, 1.6, 4, 5.4, 1.4, C) b:m(0, 7.4, 1.2, 5, 2.4, 1, SAD)
	for q = -1, 1, 2 do if an == "leci" or an == "laduje" then local w = b:at(q * .36, .02, .46, 0, 1, 0, -q * sk) w:m(q * 2.6, .2, -.5, 5.4, 5, 1, C) w:m(q * 6.6, .8, -.4, 3.4, 4, .8, SAD) else b:m(q * 4.1 * pi_, .8, 1.4, 1.2, 6, 3.6, C) b:m(q * 4.3 * pi_, 2, 1.8, 1.2, 1, 2.8, SAD) b:m(q * 4.3 * pi_, 4, 2, 1, 1, 2.2, SAD) end end
	-- opalizująca szyja, apaszka
	local n = b:at(0, (-1.4 + gx) * .1, .52, 0, 1, -prze * .7 + gl) kr(n, 0, 0, 0, 5, 1.8, PAL.s4baz) kr(n, 0, 0, 1.7, 4.6, 1.4, PAL.s4malj) kr(n, 0, 0, .9, 5.6, 1, PAL.srher) n:m(1.4, -2.8, -.8, 1.4, .8, 2, PAL.srher)
	n:m(0, -.2, 3, 4.6, 4.8, 3.6, A) n:m(0, -3.2, 3.6, 1.6, 2.4, 1.2, SAD) n:m(0, -2.6, 4.6, 2, 1, .8, PAP) for q = -1, 1, 2 do n:m(q * 1.9, -1.6, 4.2, 1.4, 2.6, 2, PAL.s4szy) n:m(q * 2, -2.3, 4.5, 1, 1.6, 1.1, INK) n:m(q * 1.9, -1.8, 5.9, 1.7, 2.8, .7, C) end
	kr(n, .6, .3, 6.4, 7, 1.3, PAL.srherc) kr(n, .8, .4, 7.5, 5, .8, PAL.srherc) n:m(.8, .4, 8.2, .7, .7, 1.2, PAL.srherc)
	return dus(o, { prog = .44 })
end
-- recenzja: biały kleks w locie
function M.kleks(f) local o = R.model(0, 1.4) kr(o, 0, 0, 1, 3 + f % 2 * .4, 2.6 - f % 2 * .4, PAP) o:m(0, 0, 3.2, 1.2, 1.2, 1.6, PAP) o:m(.6, -1.2, 1.6, .8, .6, .8, PAL.s4baz) return R.duszek(o, { prog = .4 }) end

-- ---------- pozy ----------
M.POC = { s4blacha = M.blacha, s4monetka = M.monetka, s4kleks = M.kleks }
for r = 0, 15 do M.POC["s4belt" .. r] = function(f) return M.belt(r, f % 3) end end
M.ILE = { s4blacha = 8, s4monetka = 8, s4kleks = 2 } for r = 0, 15 do M.ILE["s4belt" .. r] = 3 end
M.WYG = {
	s4smyk = { f = M.smyk, n = { stoi = 4, idzie = 8, wdech = 4, hik = 3, siad = 4 }, osiem = { siad = true }, st = { s4wdech = { "wdech", 4, .12 }, s4hik = { "hik", 3, .13 }, s4siad = { "siad", 4, tempo = 7 }, oglusz = { "siad", 4, tempo = 7 } } },
	s4kurcz = { f = M.kurczak, n = { stoi = 4, idzie = 8, mierzy = 3, pchnij = 3, trzask = 2, goly = 6, wraca = 3 }, osiem = { goly = true, wraca = true, trzask = true }, st = { s4mierzy = { "mierzy", 3, .16 }, s4pchnij = { "pchnij", 3, .12 }, s4trzask = { "trzask", 2, tempo = 14 }, s4goly = { "goly", 6, tempo = 9 }, s4wraca = { "wraca", 3, .16 } } },
	s4bracia = { f = M.bracia, n = { stoi = 4, idzie = 8, mierzy = 3, strzal = 3, kreci = 4, kloca = 4 }, osiem = { kreci = true, kloca = true }, st = { s4celuje = { "mierzy", 3, .2 }, s4strzal = { "strzal", 3, .14 }, s4kreci = { "kreci", 4, tempo = 11 }, s4kloca = { "kloca", 4, tempo = 9 } } },
	s4troll = { f = M.troll, n = { stoi = 4, idzie = 8, zamach = 3, bum = 3, lapa = 2, klaps = 3, foch = 2 }, osiem = { foch = true, lapa = true }, st = { s4most = function(w) local t = w.t if t < .85 then return "zamach", t < .2 and 0 or t < .4 and 1 or 2 end return "bum", t < .95 and 0 or t < 1.6 and 1 or 2 end, s4lapa = { "lapa", 2, tempo = 4 }, s4klaps = function(w) return "klaps", w.t < .42 and 0 or w.t < .6 and 1 or 2 end, s4foch = { "foch", 2, tempo = 3 } } },
	s4sadza = { f = function(rot, _, f) return M.sadza(rot, f) end, n = { stoi = 8, pek = 2 }, nie = { pek = true }, st = { s4peka = function(w) return "stoi", w.t < .25 and 8 or 9 end, idzie = function(w) return "stoi", floor(w.faza) % 8 end } },
	s4komin = { f = M.komin, gniazdo = true, n = {} },
}
M.WYG2 = { s4golab = { f = M.golab, n = { stoi = 4, idzie = 8, nadyma = 3, leci = 4, laduje = 2, dziobie = 3 }, st = { s4nadyma = { "nadyma", 3, .12 }, s4leci = { "leci", 4, tempo = 13 }, s4laduje = { "laduje", 2, .16 }, s4dziobie = function(w) return "dziobie", w.t < .32 and 0 or w.t < .5 and 1 or 2 end } } }
M.WYG3 = { s4pust = { f = M.pustelnik, n = { stoi = 4, idzie = 8, szczypie = 3, chowa = 3, kreci = 4, zawrot = 4 }, osiem = { zawrot = true }, st = { s4szczyp = function(w) return "szczypie", w.t < .32 and 0 or w.t < .5 and 1 or 2 end, s4chowa = { "chowa", 3, .12 }, s4krec = { "kreci", 4, tempo = 18 }, s4zawrot = { "zawrot", 4, tempo = 7 } } } }
return M
