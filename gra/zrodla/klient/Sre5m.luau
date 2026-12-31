--!native
--!optimize 2
-- CASTLE GRIMHOLD: wygląd zwykłych potworów. Zachowanie jest w Sre5.luau i Sre5p2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre5n)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, KRE = PAL.tusz, PAL.papier, PAL.krem
local ZL, ZC, ZJ, DY, DC, DJ = PAL.s5zlo, PAL.s5zloc, PAL.s5zloj, PAL.s5dyw, PAL.s5dywc, PAL.s5dywj
local ST, SC, SJ, DR, DRC, DRJ = PAL.s5zel, PAL.s5zelc, PAL.s5zelj, PAL.s5dre, PAL.s5drec, PAL.s5drej
local OG, OJ, SW, NI, NC, NJ = PAL.s5ogi, PAL.s5ogj, PAL.s5swi, PAL.s5dac, PAL.s5dacc, PAL.s5dacj
local kr, tar, walec, oko, iks, nogi, reka, chod, dus = H.kr, H.tar, H.walec, H.oko, H.iks, H.nogi, H.reka, H.chod, H.d
-- płomyk: k = wielkość, f = klatka
local function plomyk(o, x, y, z, k, f) local e = ({ 0, .5, 0, -.5 })[f % 4 + 1] * k kr(o, x, y, z, 2.2 * k, 1.4 * k, OG) o:m(x + e * .4, y - .1, z + .3 * k, 1.5 * k, 1.6 * k, 2.2 * k, OJ) o:m(x + e, y, z + 2.2 * k, .8 * k, .8 * k, 1.4 * k, OJ) end
-- korona: r = średnica
local function korona(o, x, y, z, r, k, kj) kr(o, x, y, z, r, r * .34, k or ZL) for i = 0, 4 do local a = i * 1.257 - pi / 2 o:m(x + cos(a) * r * .4, y + sin(a) * r * .4, z + r * .32, r * .2, r * .2, r * .3, kj or ZJ) end o:m(x, y - r * .5, z + r * .06, r * .18, .4, r * .2, OG) end
M.plomyk, M.korona = plomyk, korona
local function gwiazdki(h, z, f, r) for i = 0, 2 do local a = i * 2.09 + f * .5 h:m(cos(a) * r, sin(a) * r * .8, z + i % 2 * .6, 1.1, 1.1, 1.1, ZJ) end end
M.gwiazdki = gwiazdki

-- mysz goniec: liberia w dwóch barwach, za duża czapka z piórem i zwój większy niż on. an: stoi 4, idzie 8, dzga 3 (zwojem jak kopią), kleks 3 (macha piórem z atramentem), potyk 4 (leży na nosie)
function M.paz(rot, an, f)
	local o = R.model(rot, 1.4)
	local s, bob, prze, zw, wys, pio = 0, 0, 0, -70, 0, 0
	if an == "dzga" then prze = ({ -10, 16, 10 })[f + 1] zw = -88 wys = ({ 3, -7, -4 })[f + 1] elseif an == "kleks" then prze = ({ -8, 10, 6 })[f + 1] pio = ({ -170, -60, -40 })[f + 1] elseif an == "potyk" then prze = 0 else s, bob = chod(an, f, .4, 1.4) prze = an == "idzie" and 14 or 0 end
	local MY, MC = PAL.s5mys, PAL.s5mysc
	if an == "potyk" then o = o:at(0, .3, .28, 0, 1, 84) bob = f % 2 * .3 for q = -1, 1, 2 do o:m(q * 1.4, 0, -1.6, 1.3, 1.3, 3.2, PAP) o:m(q * 1.4, -.8 + (f + q) % 2, -2.6, 1.5, 2.4, 1, DC) end
	else nogi(o, 1.4, s, 1.3, 2.6, PAP, DC, 2.8) end
	local b = o:at(0, 0, (2.4 + bob) * .1, 0, 1, prze)
	b:m(-1.5, 0, 0, 3, 5, 4.6, DY) b:m(1.5, 0, 0, 3, 5, 4.6, NI) b:m(0, 0, -.4, 6.6, 5.6, 1, ZL) b:m(0, 0, 4, 5.4, 4.6, .8, PAP) for i = 0, 1 do b:m(0, -2.6, 1.2 + i * 1.5, .8, .3, .8, ZJ) end
	local og = b:at(0, .26, .1, s * 26) for i = 0, 4 do og:m(0, i * 1.7, max(-1.4, -i * .7), .8, 1.9, .8, PAL.s5roz) end
	local h = b:at(0, -.04, .46, 0, 1, -prze * .6)
	h:m(0, 0, 0, 6.4, 5.4, 4.4, MY) h:m(0, .2, 4.2, 5, 4.4, .7, MY) h:m(0, -3.2, .2, 3.4, 2, 2.2, PAL.s5kap) h:m(0, -4.4, 1.6, 1.1, .6, .9, PAL.s5rozc) for q = -1, 1, 2 do h:m(q * 2.2, -3.6, .7, 2.2, .3, .3, MC) tar(h, q * 3.8, .8, 4.2, 3.8, 1, MY) tar(h, q * 3.8, .3, 4.2, 2.4, .5, PAL.s5roz) if an == "potyk" then iks(h, q * 1.6, -2.9, 3, 1.6) else oko(h, q * 1.6, -2.8, 1.9, 1.6, 2, an == "stoi" and f == 3) end end
	h:m(0, -4, .3, .9, .4, .8, PAP)
	-- beret z piórem spada na jedno oko
	local c = h:at(.05, .02, .46, 0, 1, 0, 9) kr(c, 0, 0, 0, 7.4, 1, DC) kr(c, .3, .2, .8, 6.4, 1.5, DY) c:m(-2.6, 0, 1.6, .9, .9, 2, PAP) c:m(-3.2, .4, 3.2, 1, 1, 2, PAP) c:m(-4.2, .8, 4.6, 1.4, 1, 1.4, ZJ)
	if an == "potyk" then gwiazdki(h, 7.5, f, 3.6) end
	-- zwój z wiszącą pieczęcią
	if an ~= "potyk" then
		local a = reka(b, 1, 3, 3.4, zw, 6, NI, PAL.s5mys, 1.5, 2.4) local z = a:at(0, wys * .1, 0, 0, 1, -zw - prze + (an == "dzga" and 0 or -14)) for _, q in { { 0, 14, 2.6, SW }, { -7, 1.2, 3.2, ZC }, { 7, 1.2, 3.2, ZC }, { 0, 1.4, 2.9, DY } } do z:m(0, q[1] - 2, -.6, q[3], q[2], q[3] * .6, q[4]) z:m(0, q[1] - 2, -.6 - q[3] * .2, q[3] * .6, q[2], q[3], q[4]) end z:m(1.5, -2, -2, .4, 1.2, 1.6, OG)
		local p = reka(b, -1, 3, 3.4, an == "kleks" and pio or s * 30 - 10, 8, DY, PAL.s5mys, 1.5, 2.4) if an == "kleks" then p:m(0, -1, -.6, .6, 4, .6, PAP) p:m(0, -3.2, -.8, 1.6, 2.4, .5, PAP) p:m(0, 1.2, -.6, .7, 1, .7, INK) end
	else o:at(.7, -.4, .1, 70):m(0, 0, -.8, 2.4, 12, 2.4, SW) o:at(.7, -.4, .1, 70):m(0, 0, -.9, 2.8, 1.4, 2.8, DY) end
	return dus(o, { prog = .42 })
end

-- buldog na nocnej zmianie: kolczuga, szlafmyca z gwiazdką, miś za pasem, halabarda. an: stoi 4, idzie 8, zamach 3, ciach 3 (młynek), mierzy 2, dzga 3, spi 4
function M.straznik(rot, an, f)
	local o = R.model(rot, 1.66)
	local s, bob, prze, sk, p, l, broW, zam = 0, 0, 0, 0, -58, -20, nil, an == "stoi" and f > 1
	if an == "zamach" then sk = ({ 30, 55, 70 })[f + 1] prze = -6 p, l = -80, -70 broW = 0
	elseif an == "ciach" then sk = ({ 0, -60, -75 })[f + 1] prze = 10 p, l = -84, -70 broW = 0
	elseif an == "mierzy" then prze = ({ -6, -10 })[f + 1] p, l = -80, -60 broW = 0 elseif an == "dzga" then prze = ({ 20, 16, 8 })[f + 1] p, l = -88, -70 broW = 0
	elseif an == "spi" then prze = ({ 8, 10, 11, 10 })[f + 1] zam = true p, l = -64, 6 else s, bob = chod(an, f, .4, 1) prze = an == "idzie" and 8 or 3 end
	local F, FC, FJ = PAL.s5chl, PAL.s5chlc, SW
	nogi(o, 2.2, s, 2.4, 2.8, F, SC, 4) for q = -1, 1, 2 do o:m(q * 2.2, -s * q * 2 - 1.6, max(0, s * q) * 1.6 + .3, 2.8, 1.6, 1.4, SJ) end
	local b = o:at(0, 0, (3 + bob) * .1, sk * .5, 1, prze)
	kr(b, 0, 0, 0, 9.4, 6.2, ST) for i = 0, 2 do kr(b, 0, 0, .8 + i * 1.7, 9.7, .5, SC) end b:m(0, -1.6, .8, 6.4, 6.4, 5, DY) b:m(0, 3.4, .8, 6.4, 1.6, 5, DC) b:m(0, -4.9, 2.6, 3, .3, 2.2, ZL) for i = -1, 1 do b:m(i * 1.1, -4.9, 4.6, .7, .3, .8, ZL) end b:m(0, 0, .2, 8.6, 8.2, 1.2, DRC) b:m(0, -4.4, .1, 1.8, .6, 1.4, ZL)
	-- miś za pasem
	local m = b:at(-.42, -.3, .06, 20, 1, 0, 12) m:m(0, -.6, 0, 2, 1.4, 2, DRJ) m:m(0, -.7, 1.9, 1.8, 1.5, 1.6, DRJ) for q = -1, 1, 2 do m:m(q * .8, -.6, 3.2, .8, .7, .8, DR) m:m(q * .4, -1.5, 2.6, .3, .2, .4, INK) end
	for q = -1, 1, 2 do kr(b, q * 4.6, 0, 4.2, 4.2, 2, SJ) end
	local h = b:at(0, -.1, .6, -sk * .5, 1, -prze * .5 + (an == "spi" and 2 or 0), an == "spi" and 14 or 0)
	h:m(0, 0, 0, 8, 6.4, 5, F) h:m(0, .3, 4.8, 6.6, 5.2, .9, F) h:m(0, -3.8, -.4, 6, 2.4, 2.8, FJ) for q = -1, 1, 2 do h:m(q * 2.6, -3.9, -1.2, 2.2, 2.2, 3, FJ) h:m(q * 1.4, -5, -.3, .9, .5, 1.2, PAP) h:m(q * 4.3, .4, 2.6, 1.4, 2.6, 2.6, FC) h:m(q * 2, -3.4, 1.8, 2.6, .4, .8, FC) oko(h, q * 2, -3.2, 2.4, 2, zam and 1.4 or 1.8, zam) end h:m(0, -5.1, 1.8, 2, .8, 1.3, INK) h:m(0, -5, -.6, 2.6, .3, .5, INK)
	-- szlafmyca
	kr(h, 0, .2, 5, 7.6, 1.2, PAP) kr(h, 0, .3, 6, 6.6, 1.6, NI) kr(h, .4, .6, 7.4, 4.8, 1.4, NC) kr(h, 1.2, 1, 8.6, 3.2, 1.2, NI) local bu = an == "idzie" and s * 1.2 or 0 h:m(3.4, 1.2, 8.2, 3.2, 1.8, 1.5, NC) h:m(5.2, 1.2, 6.4 + bu, 1.5, 1.5, 2.6, NI) h:m(5.3, 1.2, 5 + bu, 2, 2, 1.8, PAP) h:m(0, -2.9, 6.4, 1.2, .5, 1.2, ZJ)
	if an == "spi" then local e = ({ 1.4, 2.2, 3, 2.2 })[f + 1] kr(h, 1.6, -5.4, .9, e, e, PAL.s5noc) h:m(1.2, -5.8, 1.5 + e * .3, .5, .5, .5, PAP) for i = 0, 1 do local z = 9 + i * 3 + f * .5 local w = 1.6 + i * .7 h:m(-2.4 - i * 1.6, -1, z, w, .4, .5, PAP) h:m(-2.4 - i * 1.6, -1, z + w * .5, w * .4, .4, .6, PAP) h:m(-2.4 - i * 1.6, -1, z + w, w, .4, .5, PAP) end end
	-- halabarda
	local KO, DL = ST, F
	local a = reka(b, 1, 4.8, 4.8, p, 6, KO, DL, 2.2, 3.4) reka(b, -1, 4.8, 4.8, l, 6, KO, DL, 2.2, 3.4)
	local w = a:at(0, 0, 0, 0, 1, -p - prze + (broW or (an == "spi" and -96 or -80)))
	if an == "dzga" then w = w:at(0, ({ -.9, -.7, -.3 })[f + 1], 0) end
	w:m(0, -3, -.5, 1.1, 20, 1.1, DR) w:m(0, -14.2, -.5, .8, 3.4, .9, SJ) w:m(0, -11.4, -.4, 5.4, 2.8, .7, SJ) w:m(2.2, -11.4, -.4, 2, 4.4, .7, SJ) w:m(-2.6, -11.4, -.4, 1.6, 1.4, .7, SC) w:m(0, -9.4, -.6, 1.6, .8, 1.4, ZL) w:m(.6, -8.6, -1.6, .5, .5, 2, DY)
	return dus(o, { prog = .48 })
end

-- naburmuszony świecznik: ramiona ze świecami, brwi z wosku. an: stoi 4, idzie 8 (skacze), rzut 3 (pluje płomieniem ze świecy), ciemno 4 (zgasł i się boi), pali 3 (zapałka)
function M.swiecznik(rot, an, f)
	local o = R.model(rot, 1.62)
	local s, bob, prze, ramL, ramP, plo = 0, 0, 0, 12, 12, true
	if an == "rzut" then prze = ({ -14, 22, 10 })[f + 1] ramL, ramP = 26, 26 elseif an == "ciemno" then plo = false prze = 0 bob = f % 2 * .3 ramL, ramP = -40, -40 elseif an == "pali" then plo = f == 2 ramL = 46 prze = -4 elseif an == "idzie" then local q = f / 8 * 2 * pi bob = max(0, sin(q)) * 3.4 prze = cos(q) * 10 else bob = ({ 0, .3, .6, .3 })[f % 4 + 1] end
	local b0 = o:at(0, 0, bob * .1) kr(b0, 0, 0, 0, 7, 1, ZC) kr(b0, 0, 0, .9, 5.4, .9, ZL) for i = 0, 2 do local a = i * 2.09 + .5 b0:m(cos(a) * 3, sin(a) * 3, -.2, 1.6, 1.6, 1, ZJ) end
	local b = b0:at(0, 0, .16, 0, 1, prze) kr(b, 0, 0, 0, 2.4, 2.6, ZL) kr(b, 0, 0, 2, 4, 1, ZJ) kr(b, 0, 0, 2.8, 6.6, 5, ZL) kr(b, 0, 0, 3.4, 7.2, 3.6, ZL) kr(b, 0, 0, 7.6, 4.4, 1, ZC)
	-- twarz: krzywa mina
	for q = -1, 1, 2 do oko(b, q * 1.6, -3.6, 4.8, 1.8, an == "ciemno" and 2.4 or 1.8, an == "stoi" and f == 3) if an ~= "ciemno" then b:at(q * .16, -.4, .68, 0, 1, 0, q * 18):m(0, 0, -.4, 2.4, .5, .8, ZC) end end b:m(0, -3.9, an == "ciemno" and 3.4 or 3.8, an == "rzut" and 2 or 2.6, .4, an == "rzut" and 1.6 or .5, INK) if an ~= "rzut" and an ~= "ciemno" then for q = -1, 1, 2 do b:m(q * 1.4, -3.9, 3.4, .5, .4, .6, INK) end end
	-- środkowa świeca jak czub
	local function swieca(u, z, wys, lit, ff) kr(u, 0, 0, z, 3.4, .7, ZJ) kr(u, 0, 0, z + .5, 2.2, wys, SW) u:m(1, -.2, z + wys - 1, .7, .9, 1.4, SW) u:m(-.8, -.6, z + wys - 1.8, .6, .6, 2, PAP) u:m(0, 0, z + wys + .5, .4, .4, .7, INK) if lit then plomyk(u, 0, 0, z + wys + .9, 1, ff) else u:m(.2, 0, z + wys + 1.6 + f % 2 * .4, .7, .7, 1, PAL.s5kap) u:m(-.2, 0, z + wys + 3 + f % 2 * .5, .9, .9, 1, PAL.s5kap) end end
	swieca(b, 8.4, 3.2, plo and not (an == "rzut" and f > 0), f)
	for q = -1, 1, 2 do local r = q < 0 and ramL or ramP local a = b:at(q * .3, 0, .4, 0, 1, 0, -q * r) a:m(q * 1.6, 0, -.6, 3.4, 1.2, 1.2, ZL) a:m(q * 3.4, 0, -.4, 1.3, 1.3, 3, ZL) local u = a:at(q * .34, 0, .24, 0, 1, 0, q * r) swieca(u, 0, 2.6, plo, f + q + 1) if an == "pali" and q < 0 and f < 2 then u:m(.4, -1.4, 3.6, .5, 3, .5, DRJ) plomyk(u, .4, -3, 3.8, .7, f) end end
	if an == "rzut" and f == 1 then plomyk(b, 0, -5.4, 8.6, 1.2, f) end
	return dus(o, { prog = .42 })
end

-- stół na dwanaście osób: galopuje jak źrebak, obrus z frędzlami, z przodu szuflada pełna sztućców zamiast zębów. an: stoi 4, idzie 8, wierzga 3, bryka 4 (podrzuca zastawę), tupie 2
function M.stolik(rot, an, f)
	local o = R.model(rot, 1.7)
	local prze, z, s, dz = 0, 0, 0, .4
	if an == "wierzga" then prze = ({ 14, 30, 16 })[f + 1] z = ({ 0, 1.6, .6 })[f + 1] elseif an == "bryka" then prze = ({ -16, 0, 14, 0 })[f + 1] z = ({ 1, 3, 1.4, 0 })[f + 1] dz = 2.2 elseif an == "tupie" then prze = -8 z = 0 dz = f == 0 and 1 or 2 elseif an == "idzie" then s = f / 8 * 2 * pi prze = sin(s) * 9 z = abs(cos(s)) * 1.6 dz = 1 + sin(s) * .6 else z = ({ 0, .3, .6, .3 })[f % 4 + 1] end
	local b = o:at(0, 0, .5 + z * .1, 0, 1, prze)
	-- nogi toczone, z kopytkami
	for q = -1, 1, 2 do for p = -1, 1, 2 do local r = an == "idzie" and sin(s + (p > 0 and pi or 0) + q * .5) * 34 or an == "wierzga" and p > 0 and ({ -10, 70, 40 })[f + 1] or an == "bryka" and -p * 24 or an == "tupie" and p < 0 and q < 0 and ({ -40, 0 })[f + 1] or 0 local n = b:at(q * .38, p * .56, 0, 0, 1, r - prze * .6) n:m(0, 0, -2.4, 2, 2, 2.8, DR) kr(n, 0, 0, -3, 2.4, .8, DRJ) n:m(0, 0, -4.2, 1.4, 1.4, 1.6, DR) n:m(0, -.2, -5.2, 2.2, 2.4, 1.2, DRC) end end
	b:m(0, 0, 0, 10.4, 15, 2.6, DRJ) b:m(0, 0, 2.4, 11.4, 16, .9, SW) b:m(0, 0, 2.5, 4.4, 16.3, .9, DY)
	for p = -1, 1, 2 do for i = 0, 5 do b:m(p * 5.8, -6.6 + i * 2.65, .2 + (i % 2) * .5, .5, 2.4, 2.6, i % 2 == 0 and SW or PAP) end for i = 0, 3 do b:m(-4 + i * 2.66, p * 8.1, p < 0 and 1.8 or .3, 2.4, .5, p < 0 and 1 or 2.4, i % 2 == 0 and SW or PAP) end end
	-- pysk: oczy na obrusie, w szufladzie widelce
	for q = -1, 1, 2 do oko(b, q * 2.6, -8.2, 1.7, 2.4, 2.4, an == "stoi" and f == 3) b:at(q * .26, -.86, .46, 0, 1, 0, q * 14):m(0, 0, 0, 3, .6, .9, DRC) end
	b:m(0, -7.8 - dz * .4, -1.6, 7, 1.4 + dz, 1.8, DR) b:m(0, -8.6 - dz * .8, -1.8, 7.6, .8, 2.2, DRJ) b:m(0, -9.1 - dz * .8, -1, 1.4, .5, .7, ZL) for i = -2, 2 do b:m(i * 1.2, -8 - dz * .5, 0, .5, .5, 1 + (i % 2) * .4, SJ) end
	-- zastawa: kurczak, tort, świeczka, kubki z mlekiem; przy bryknięciu leci w górę
	local u = an == "bryka" and ({ 1, 3.6, 5, 2 })[f + 1] or an == "wierzga" and ({ .6, 2, 1 })[f + 1] or an == "idzie" and abs(sin(s)) * .8 or 0
	local t = b:at(0, 0, .33 + u * .1)
	kr(t, 0, -1, 0, 6, .6, ZL) t:m(0, -1, .5, 4, 4.4, 2.6, PAL.s5chlc) t:m(0, -1.4, 2.8, 3, 3, .7, PAL.s5chl) for q = -1, 1, 2 do t:m(q * 2.1, -2.8, 1, 1.2, 2.8, 1.3, PAL.s5chl) t:m(q * 2.1, -4.4, 1.2, .8, 1, .8, PAP) end
	kr(t, 0, 4.6, 0, 5, .5, PAL.s5kap) kr(t, 0, 4.6, .4, 4.2, 1.7, PAL.s5roz) kr(t, 0, 4.6, 2, 4.4, .5, PAP) kr(t, 0, 4.6, 2.4, 2.8, 1.4, PAL.s5roz) t:m(0, 4.6, 3.8, .5, .5, 1.2, PAL.s5noc) plomyk(t, 0, 4.6, 5, .5, f)
	for q = -1, 1, 2 do local e = u * (.4 + .3 * q) kr(t, q * 4, -5 + q, e, 2.6, .5, PAL.s5kap) t:m(q * 4, -5 + q, e + .4, 1.2, 1.2, .7, q < 0 and PAL.s5ziej or PAL.s5szy) kr(t, q * 4.1, 1.6, e, 1.7, 2, NJ) t:m(q * 4.1 + q * 1.1, 1.6, e + .5, .5, .5, 1, NJ) kr(t, q * 4.1, 1.6, e + 1.8, 1.3, .3, PAP) end
	return dus(o, { prog = .48 })
end

-- gniazdo: zamek dla lalek na kluczyk. f = 0..3 otwieranie bramy, z = 2 gdy nadgryziony
function M.zamek(f, z)
	local o = R.model(45, 2)
	kr(o, 0, 0, 0, 15, .8, DRC) o:m(0, 0, .6, 11.6, 9.6, 6.4, PAL.s5roz) o:m(0, 0, 6.8, 12.4, 10.4, .8, PAL.s5swi) for i = 0, 3 do for q = -1, 1, 2 do o:m(-4.8 + i * 3.2, q * 4.7, 7.5, 1.7, 1.2, 1.5, PAL.s5roz) end end
	for i = 0, 4 do for j = 0, 2 do if (i + j * 2) % 3 ~= 0 then o:m(-4.4 + i * 2.2, -4.9, 1.4 + j * 1.8, 1.5, .3, 1, PAL.s5rozc) o:m(5.9, -3.6 + i * 1.8, 1.4 + j * 1.8, .3, 1.3, 1, PAL.s5rozc) end end end
	-- wieżyczki
	for i, q in { { -5.6, -4.4, 11, NI, NC }, { 5.6, -4.4, 11, PAL.s5fio, PAL.s5fioc }, { 0, 3.4, 15, DY, DC } } do local w = z == 2 and i == 2 and o:at(q[1] * .1, q[2] * .1, 0, 0, 1, 0, 13) or o:at(q[1] * .1, q[2] * .1, 0) local h = q[3]
		kr(w, 0, 0, 0, 4.8, h - 3, PAL.s5swi) kr(w, 0, 0, h - 3.4, 5.8, .8, PAL.s5rozc) for j = 0, 3 do kr(w, 0, 0, h - 2.6 + j * 1.3, 5.6 - j * 1.4, 1.4, j % 2 == 0 and q[4] or q[5]) end w:m(0, 0, h + 2.4, .4, .4, 2, ZL) w:m(1, 0, h + 3.2, 1.8, .4, 1.1, ZJ) w:m(0, -2.5, h - 6, 1.4, .4, 2, PAL.s5okn) w:m(0, -2.6, h - 6.4, 2, .6, .5, ZL) end
	-- brama opada jak język, w środku oczka
	o:m(0, -5, .6, 5, .5, 5, ZL) o:m(0, -5.2, .7, 4, .4, 4.4, INK) for q = -1, 1, 2 do o:m(q * .9, -5.4, 2.6 + f * .2, 1, .3, f == 3 and .4 or 1.2, OJ) end o:at(0, -.52, .06, 0, 1, 8 + f * 26):m(0, 0, 0, 4, .7, 4.4, DRJ)
	-- kluczyk z boku kręci się, gdy ktoś wychodzi
	local k = o:at(.62, .1, .42, 0, 1, f * 45) k:m(1, 0, -.4, 2.4, .8, .8, ZC) k:m(2.6, 0, -2.6, .8, 2.2, 5.2, ZL) k:m(2.7, 0, -1.6, .8, .9, 1, INK) k:m(2.7, 0, .8, .8, .9, 1, INK)
	if z == 2 then for i = 0, 2 do o:m(-3 + i * 3, -5.1, 4.8 + i % 2, .5, .4, 2, INK) o:m(-4 + i * 4, 1, 7.4, 1.6, 1.6, .3, PAL.s5rozc) end o:m(-4.6, -7.4, 0, 1.6, 1.4, 1, PAL.s5roz) o:m(3.6, -8, 0, 1.4, 1.6, .9, PAL.s5swi) end
	return dus(o, { prog = .42, gora = true })
end
-- blaszany rycerzyk na sprężynę. an: stoi 4, idzie 8, tnie 2, zwis 4 (sprężyna się skończyła)
function M.zabawka(rot, an, f)
	local o = R.model(rot, 1.35)
	local s, bob, prze, p, kl = 0, 0, 0, -50, f * 45
	if an == "tnie" then prze = f == 0 and -8 or 16 p = f == 0 and -160 or -50 elseif an == "zwis" then prze = 26 p = 0 kl = 0 else s, bob = chod(an, f, .3, 1.2) end
	local k = an == "idzie" and s * 9 or 0
	local b0 = o:at(0, 0, bob * .1, 0, 1, 0, k) for q = -1, 1, 2 do b0:m(q * 1.6, -s * q * 1.6, max(0, s * q), 2.2, 3, 1.4, SC) b0:m(q * 1.6, -s * q, 1, 1.4, 1.4, 1.6, SJ) end
	local b = b0:at(0, 0, .24, 0, 1, prze * .4) b:m(0, 0, 0, 5.6, 4.6, 4.2, SJ) b:m(0, -2.4, .8, 3, .4, 2.6, DY) b:m(0, -2.6, 1.4, 1, .3, 1.4, ZJ) b:m(0, 0, -.2, 6, 5, .8, ZL)
	local w = b:at(0, .24, .22, 0, 1, 0, kl) w:m(0, .8, -.4, .8, 1.8, .8, ZC) w:m(-1.4, 2, -.8, 2.2, .7, 1.6, ZL) w:m(1.4, 2, -.8, 2.2, .7, 1.6, ZL)
	local h = b:at(0, 0, .42, 0, 1, prze) h:m(0, 0, 0, 5, 4.6, 4.2, SJ) h:m(0, 0, 4, 3.8, 3.6, .8, ST) h:m(0, -2.4, 1.8, 4.2, .4, 1.4, INK) for q = -1, 1, 2 do h:m(q * 1, -2.7, 2.1, .9, .3, an == "zwis" and .4 or .9, an == "zwis" and SJ or OJ) end h:m(0, .4, 4.6, .9, 3, 1.6, DJ) h:m(0, 1.8, 5.2, .9, 1.4, 1.8, DY)
	reka(b, -1, 2.8, 3.4, an == "zwis" and 4 or -40, 6, ST, SC, 1.3, 1.6):m(0, -.6, -1.6, 3, .6, 3.2, NI)
	local a = reka(b, 1, 2.8, 3.4, p, 6, ST, SC, 1.3, 1.6) local u = a:at(0, 0, 0, 0, 1, an == "zwis" and 0 or -30) u:m(0, -2.8, -.3, .9, 5, .6, SW) u:m(0, -.6, -.4, 2.4, .7, .8, ZL)
	return dus(o, { prog = .4 })
end

-- krzew przystrzyżony w kota: kwiatek za uchem, nożyce wciąż w grzbiecie. an: stoi 4, idzie 8, czai 2 (kuli się), skok 3, laduje 3, otrzep 4 (gubi liście)
function M.krzak(rot, an, f)
	local o = R.model(rot, 1.7)
	local A, C, J = PAL.s5tra, PAL.s5trac, PAL.s5traj
	local z, prze, s, kul, trz = 0, 0, 0, 0, 0
	if an == "czai" then kul = 1.4 + f * .6 prze = 4 elseif an == "skok" then prze = ({ -26, 0, 24 })[f + 1] z = 2 elseif an == "laduje" then kul = ({ 2.4, 1.4, .4 })[f + 1] prze = 6 elseif an == "otrzep" then trz = (f % 2 == 0 and 1 or -1) * 12 elseif an == "idzie" then s = sin(f / 8 * 2 * pi) z = abs(cos(f / 8 * 2 * pi)) * .8 else z = ({ 0, .2, .4, .2 })[f % 4 + 1] end
	local b = o:at(0, 0, (3 + z - kul) * .1, trz, 1, prze)
	for q = -1, 1, 2 do for p = -1, 1, 2 do local r = an == "idzie" and s * q * p * 34 or an == "skok" and p * -40 or 0 local n = b:at(q * .3, p * .4 - .04, .1, 0, 1, r) n:m(0, 0, -3 + kul, 2.6, 2.8, 3.8 - kul, p < 0 and A or C) n:m(0, -.6, -3.2 + kul, 2.8, 3.4, 1.2, J) for i = -1, 1 do n:m(i * .8, -2.4, -3.1 + kul, .4, .7, .6, PAP) end end end
	b:m(0, 0, 0, 8, 11, 6, A) b:m(0, .2, 5.8, 7, 9.6, .8, J) b:m(0, -5.3, .4, 6.4, .6, 5, J)
	for i = 0, 9 do b:m(-4.1 + i % 2 * 8.2, -4.4 + (i // 2) * 2.1, .8 + (i * 7 % 5) * .9, .5, 1.4, 1.2, i % 3 == 0 and J or C) b:m(-2.8 + (i % 5) * 1.4, -3.6 + (i * 3 % 7) * 1.2, 6.4, 1.1, 1.1, .5, i % 2 == 0 and A or C) end
	b:m(-4.3, -1, 3, .5, 1.2, 1.2, PAL.s5roz) b:m(4.3, 2, 2.2, .5, 1.2, 1.2, DJ) b:m(2.4, 3, 6.6, 1.2, 1.2, .8, PAL.s5roz)
	-- nożyce w grzbiecie, ogrodnik uciekł
	local n = b:at(-.1, .2, .62, 30, 1, -30) for q = -1, 1, 2 do n:at(0, 0, 0, 0, 1, 0, q * 14):m(0, 0, 0, .9, .6, 4.4, SJ) n:at(0, 0, 0, 0, 1, 0, q * 14):m(0, 0, 4.2, 1.2, 1, 2.4, DY) end
	local og = b:at(0, .52, .4, s * 14) for i = 0, 4 do og:m(0, i * 1.2, i * i * .32, 2.2 - i * .1, 1.8, 2, i % 2 == 0 and A or C) end kr(og, 0, 5.6, 6.6, 3.2, 2.6, J)
	local h = b:at(0, -.56, .44, 0, 1, -prze * .5 + (an == "czai" and 8 or 0), trz * -.8)
	h:m(0, 0, 0, 7.8, 6, 5.6, A) h:m(0, .1, 5.4, 6.6, 5, .8, J) for i = 0, 5 do h:m(-3 + i * 1.2, .4 - i % 2 * 1.6, 5.9, 1, 1, .6, i % 2 == 0 and C or A) end for q = -1, 1, 2 do h:m(q * 2.6, .2, 5.8, 2.4, 1.8, 2.2, A) h:m(q * 2.6, .2, 7.8, 1.3, 1.2, 1.1, J) h:m(q * 2.6, -.8, 6, 1.2, .4, 1.4, PAL.s5roz) h:m(q * 1.9, -3.1, 2.4, 2, .5, 1.9, INK) h:m(q * 1.9 - .1, -3.4, an == "stoi" and f == 3 and 2.6 or 2.8, .9, .4, 1, OJ) h:m(q * 3, -3.2, .8, 2, .3, .3, PAP) end
	h:m(0, -3.6, 1.6, 1.4, .9, 1, PAL.s5rozc) h:m(0, -3.2, .4, an == "skok" and 3 or 1.8, .5, an == "skok" and 1.6 or .5, INK) if an == "skok" then for q = -1, 1, 2 do h:m(q * .9, -3.5, 1.4, .5, .3, .7, PAP) end end
	h:m(3.9, -1, 5.6, 1.6, 1.6, 1.4, DJ) h:m(3.9, -1.6, 6, .7, .7, .7, ZJ)
	if an == "otrzep" then for i = 0, 7 do local a = i * .785 + f * .3 o:m(cos(a) * (6 + f), sin(a) * (6 + f), 3 + (i * 5 + f * 2) % 7, 1, .8, .5, i % 2 == 0 and J or C) end end
	return dus(o, { prog = .46 })
end

-- czapla herold: długa szyja, liberia, trąba z proporcem. an: stoi 4, idzie 8, nabiera 3, trabi 3, kaszle 4 (połknął nutę), czyta 3 (rozwija zwój, używa go król)
function M.herold(rot, an, f)
	local o = R.model(rot, 1.7)
	local s, bob, prze, tr, sz, pol = 0, 0, 0, nil, 0, 0
	if an == "nabiera" then prze = ({ -4, -8, -10 })[f + 1] pol = f + 1 tr = -100 elseif an == "trabi" then prze = ({ 12, 9, 12 })[f + 1] tr = -86 pol = 1 elseif an == "kaszle" then prze = f % 2 == 0 and 26 or 14 sz = 20 elseif an == "czyta" then prze = -4 else s, bob = chod(an, f, .4, 1.2) prze = an == "idzie" and 6 or 0 end
	local PI, PC, PJ = PAL.s5kap, PAL.s5zelj, PAP
	for q = -1, 1, 2 do local u = -s * q * 2.6 local g_ = max(0, s * q) * 2.4 o:m(q * 1.4, u * .5, 2 + g_, .9, .9, 5, ZC) o:m(q * 1.4, u, g_, .9, .9, 2.4, ZC) o:m(q * 1.4, u - 1, g_, 2, 3, .7, ZL) end
	local b = o:at(0, 0, (6.4 + bob) * .1, 0, 1, prze)
	b:m(0, .4, 0, 6, 7, 5, PI) b:m(0, 4.2, .8, 4, 2, 3, PC) b:m(0, 5.4, 1.4, 3, 2, 1.6, PJ) b:m(0, -.4, 4.8, 4.6, 5, .8, PI)
	-- tabard w pasy z koroną
	b:m(-1.6, -3.3, -1.6, 3.2, .5, 6.2, DY) b:m(1.6, -3.3, -1.6, 3.2, .5, 6.2, ZL) b:m(0, -3.6, 1.2, 2.6, .3, 1.4, ZJ) for i = -1, 1 do b:m(i * .9, -3.6, 2.4, .6, .3, .8, ZJ) end for q = -1, 1, 2 do b:m(q * 3.2, -.4, .4, .6, 5.4, 4, q < 0 and DY or ZL) end
	-- szyja w esa i łeb z dziobem
	local n = b:at(0, -.22, .48, 0, 1, sz - prze * .5) for i = 0, 4 do n:m(0, ({ 0, .7, 1, .6, 0 })[i + 1], i * 1.5, 2.1, 2.1, 1.8, i == 1 and pol > 1 and PJ or PI) end if pol > 0 then kr(n, 0, .4, .8, 2.4 + pol * .8, 2.4, PJ) end kr(n, 0, .2, -.2, 3.8, .9, PAL.s5paw)
	local h = n:at(0, 0, .74) h:m(0, 0, 0, 3.8, 4, 3.4, PJ) h:m(0, .2, 3.2, 2.8, 3, .7, INK) for i = 0, 2 do h:m(0, 2.4 + i * 1.5, 2.8 - i * .5, .9, 1.8, .8, INK) end
	for q = -1, 1, 2 do if an == "kaszle" then iks(h, q * 1.2, -2.3, 1.8, 1.4) else oko(h, q * 1.2, -2.1, 1.3, 1.3, 1.6, an == "stoi" and f == 3 or an == "trabi") end end
	h:m(0, -3.6, .5, 1.5, 4, 1.1, ZL) h:m(0, -6, .5, .9, 2, .8, ZC) if an == "kaszle" or an == "czyta" and f % 2 == 0 then h:m(0, -3.4, -.5, 1.2, 3.2, .7, ZC) end
	if an == "kaszle" then for i = 0, 2 do local e = (f + i * 1.3) % 4 h:m(sin(i * 2) * 1.6, -7 - e * 1.4, 1 + i % 2 + e * .4, 1.4, 1.2, 1.2, PAL.s5noc) end end
	-- trąba z proporcem albo zwój
	if an == "czyta" then
		local g_ = ({ 2, 5, 8 })[f + 1] for q = -1, 1, 2 do reka(b, q, 3, 3.8, -64, q * -4, PC, PI, 1.6, 3.4) end local z = b:at(0, -.66, .3) z:m(0, 0, 1.6, 7, 1.4, 1.4, SW) for q = -1, 1, 2 do z:m(q * 3.8, 0, 1.4, .8, 1.9, 1.9, ZL) end z:m(0, .2, 1.8 - g_, 6, .4, g_, PAP) z:m(0, .2, 1.2 - g_, 6.4, 1.1, 1.1, SW) for i = 0, floor(g_ / 2) - 1 do z:m(-.4, -.1, .4 - i * 1.5, 4.2 - i % 2, .3, .5, PAL.s5murg) end
	else
		reka(b, -1, 3, 3.8, tr and -70 or -10 + s * 24, 6, PC, PI, 1.6, 2.6) local a = reka(b, 1, 3, 3.8, tr and -84 or -40, 4, PC, PI, 1.6, 2.6)
		local t = tr and n:at(0, -.36, .8, 0, 1, sz - prze * .4 + (an == "nabiera" and -14 or 0)) or a:at(0, 0, 0, 0, 1, 118)
		t:m(0, -6, -.4, 1, 13, 1, ZL) for i = 0, 2 do tar(t, 0, -11.4 - i * .8, .1, 2 + i * 1.3, 1, i == 1 and ZJ or ZL) end t:m(0, 0, -.6, 1.4, .8, 1.4, ZC) local fa = an == "trabi" and f % 2 or 0 t:m(0, -6, -5.2 + fa * .4, .4, 5.6, 4.6, DY) t:m(0, -6, -3.8 + fa * .4, .6, 2, 1.4, ZJ) for i = -1, 1 do t:m(0, -6 + i * 1.8, -6.2 + fa * .5 + abs(i) * .3, .4, 1.4, 1.2, ZL) end
	end
	return dus(o, { prog = .44 })
end

-- ---------- pociski ----------
function M.talerz(f) local o = R.model(45 + f * 30, 1.6) local b = o:at(0, 0, .3, f * 45, 1, 14) kr(b, 0, 0, 0, 5.6, .7, PAL.s5kap) kr(b, 0, 0, .6, 3.6, .4, PAP) for i = 0, 3 do local a = i * 1.57 b:m(cos(a) * 2.4, sin(a) * 2.4, .6, .8, .8, .3, NJ) end return dus(o, { prog = .5, hatch = false }) end
function M.ogienek(f) local o = R.model(45, 1.7) plomyk(o, 0, 0, 0, 1.5, f) for i = 0, 1 do o:m((f % 2 - .5) * 1.4, 2 + i * 1.6, 1 + i * .8, 1 - i * .3, 1, 1 - i * .3, OG) end return dus(o, { prog = .5, hatch = false }) end
function M.atrament(f) local o = R.model(45, 1.3) local e = f % 2 * .4 kr(o, 0, 0, 0, 2.6 + e, 2.4, INK) o:m(-.6, -1, 1.6, .7, .3, .7, PAL.s5dacj) o:m(1.6, .6, .4 + e, 1, 1, 1, INK) return dus(o, { prog = .5, hatch = false }) end
function M.lisc(f) local o = R.model(45 + f * 45, 1.4) o:at(0, 0, .2, 0, 1, f * 45):m(0, 0, 0, 2.6, 1.6, .5, f % 2 == 0 and PAL.s5traj or PAL.s5tra) return dus(o, { prog = .5, hatch = false }) end
function M.nuta(f) local o = R.model(45, 1.6) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] kr(o, 0, 0, z, 2.6, 1.8, f < 4 and DY or ZL) o:m(1.1, 0, z + 1, .6, .6, 4.4, INK) o:m(2, 0, z + 4.4, 2, .6, 1, INK) return dus(o, { prog = .5, hatch = false }) end
M.POC = { s5talerz = M.talerz, s5ogienek = M.ogienek, s5atrament = M.atrament, s5lisc = M.lisc, s5nuta = M.nuta }
M.ILE = { s5talerz = 8, s5ogienek = 4, s5atrament = 2, s5lisc = 8, s5nuta = 8 }

M.WYG = {
	s5paz = { f = M.paz, n = { stoi = 4, idzie = 8, dzga = 3, kleks = 3, potyk = 4 }, osiem = { potyk = true }, st = { s5dzga = function(w) return "dzga", w.t < .34 and 0 or w.t < .5 and 1 or 2 end, s5kleks = function(w) return "kleks", w.t < .4 and 0 or w.t < .56 and 1 or 2 end, s5potyk = { "potyk", 4, tempo = 6 } } },
	s5straz = { f = M.straznik, n = { stoi = 4, idzie = 8, zamach = 3, ciach = 3, mierzy = 2, dzga = 3, spi = 4 }, osiem = { spi = true }, st = { s5zamach = { "zamach", 3, .16 }, s5ciach = { "ciach", 3, .09 }, s5mierzy = { "mierzy", 2, .2 }, s5pchniecie = { "dzga", 3, .14 }, s5spi = { "spi", 4, tempo = 3 } } },
	s5swiecz = { f = M.swiecznik, n = { stoi = 4, idzie = 8, rzut = 3, ciemno = 4, pali = 3 }, osiem = { ciemno = true, pali = true }, st = { s5rzut = function(w) local t = w.t % .46 return "rzut", t < .26 and 0 or t < .36 and 1 or 2 end, s5ciemno = { "ciemno", 4, tempo = 9 }, s5pali = { "pali", 3, .22 } } },
	s5stol = { f = M.stolik, n = { stoi = 4, idzie = 8, wierzga = 3, bryka = 4, tupie = 2 }, st = { s5wierzga = function(w) return "wierzga", w.t < .5 and 0 or w.t < .78 and 1 or 2 end, s5bryka = { "bryka", 4, .11 }, s5tupie = { "tupie", 2, tempo = 7 }, s5galop = { "idzie", 8, tempo = 16 } } },
	s5gniaz = { f = M.zamek, gniazdo = true, n = {} },
	s5zabaw = { f = M.zabawka, n = { stoi = 4, idzie = 8, tnie = 2, zwis = 4 }, st = { s5tnie = function(w) return "tnie", w.t < .36 and 0 or 1 end, s5zwis = { "zwis", 4, tempo = 3 } } },
}
M.WYG2 = { s5krzak = { f = M.krzak, n = { stoi = 4, idzie = 8, czai = 2, skok = 3, laduje = 3, otrzep = 4 }, osiem = { otrzep = true }, st = { s5czai = { "czai", 2, .24 }, s5skok = { "skok", 3, .18 }, s5laduje = { "laduje", 3, .14 }, s5otrzep = { "otrzep", 4, tempo = 11 } } } }
M.WYG3 = { s5herold = { f = M.herold, n = { stoi = 4, idzie = 8, nabiera = 3, trabi = 3, kaszle = 4, czyta = 3 }, osiem = { kaszle = true, czyta = true }, st = { s5nabiera = { "nabiera", 3, .16 }, s5trabi = { "trabi", 3, tempo = 9 }, s5kaszle = { "kaszle", 4, tempo = 7 }, s5czyta = { "czyta", 3, .3 } } } }
return M
