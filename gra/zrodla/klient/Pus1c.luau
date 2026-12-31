--!native
--!optimize 2
-- Wygląd THE GREAT GRUMBLE: czerw piaskowy z krzaczastymi brwiami i wąsem. Pierścienie ciała, głowa, ogon (także przebrany za głowę), paszcza na ziemi, supeł i wszystko, co wypluwa.
-- Ciało jest za długie na jeden obrazek: łuk, pierścień, tunele i wypad składa się z osobnych pierścieni (Bo.cialo), głowa wynurzona z piasku to jeden obrazek.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = { POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt, rad = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.rad
local INK, PAP = PAL.tusz, PAL.papier
local P, PC, PJ, BR, BC = PAL.p1plat, PAL.p1platc, PAL.p1platj, PAL.p1brzuch, PAL.p1brzuchc
local KO, KC, DZ, GA = PAL.p1kosc, PAL.p1koscc, PAL.p1dziaslo, PAL.p1gardlo
local PIA, PIJ, PIC = PAL.p1wydma, PAL.p1wydmaj, PAL.p1wydmac
W.K = 2.3 -- skala całego czerwia
local OSM = { { 1, .5 }, { .5, 1 }, { .8, .8 } }

-- ---------- części: oś wzdłuż +z, grzbiet od strony +y ----------
-- pierścień ciała: r = promień, h = długość, nr = który (barwy na zmianę)
local function pier(t, r, h, nr)
	local c = nr % 2 == 0 and P or PC
	for _, q in OSM do t:m(0, 0, 0, r * 2 * q[1], r * 2 * q[2], h, c) end
	t:m(0, -r * .56, .5, r * 1.16, r * .98, h - 1, BR) t:m(0, -r * .42, .7, r * 1.68, r * .82, h - 1.4, BR) t:m(0, -r * .6, h * .42, r * 1.2, r * .94, .8, BC)
	t:m(0, r * .72, .8, r * 1.02, r * .68, h - 1.8, PJ) t:m(0, r * 1.1, h * .26, r * .3, r * .3, h * .42, KC)
	for q = -1, 1, 2 do t:m(q * r * .86, r * .28, h * .3, r * .34, r * .42, h * .36, PJ) end
end
-- głowa: o = jak szeroko otwarta (0..1), br = kąt brwi, oczy: 0 patrzy, 1 zamknięte, 2 krzyżyki, 3 wytrzeszcz; pol = wypchane policzki, je = język
local function glowa(t, o, br, oczy, pol, je)
	pier(t, 8.2, 5, 0)
	for _, q in OSM do t:m(0, 0, 4.2, 17.4 * q[1], 17.4 * q[2], 1.6, PJ) end
	for _, q in OSM do t:m(0, .4, 5.6, 15 * q[1], 14 * q[2], 2.6, o > .15 and GA or P) end
	if pol then for q = -1, 1, 2 do t:m(q * 8, -1, 4.6, 5.4, 7.4, 7, P) t:m(q * 8.6, -2, 5.4, 5.2, 5, 5.2, PJ) end end
	-- górna szczęka z dziobem
	local g = t:at(0, .24, .6, 0, 1, -o * 34)
	g:m(0, 2.6, 0, 15, 6.6, 8, P) g:m(0, 2.2, 7.4, 12.4, 5.6, 4.2, P) g:m(0, 2, 11, 8.6, 4.6, 2.6, PJ) g:m(0, 5.4, 1, 7, 1.4, 9, PJ) g:m(0, 3.4, 13, 3.6, 3, 1.8, KO)
	g:m(0, -1, .4, 12.6, 1.2, 10, DZ)
	for i = -2, 2 do g:m(i * 2.5, -2.2, 9.4 - abs(i) * .9, 1.6, 2.8, 1.7, PAP) end for q = -1, 1, 2 do for i = 0, 1 do g:m(q * 6, -2, 2.4 + i * 3, 1.6, 2.6, 1.7, PAP) end end
	for q = -1, 1, 2 do
		-- wąs jak dwie miotły i ucho z kości
		local v = g:at(q * .3, -.02, 1.16, q * (o * 18 - 16)) v:m(q * 2.6, -.2, 0, 6, 2.8, 2.2, KO) v:m(q * 5.6, -1.6, -.2, 3, 4.6, 2, KO) v:m(q * 6.4, -4.4, -.4, 2, 3.4, 1.7, KC)
		-- oczy na wypustkach, brwi groźne
		g:m(q * 4.4, 6.4, .6, 5.6, 4.6, 5, PJ)
		if oczy == 1 then g:m(q * 4.4, 6.7, 5.2, 4.6, 1, .8, INK)
		elseif oczy == 2 then g:m(q * 4.4, 6.8, 5, 5, 4.4, 1, PAP) for k = -1, 1, 2 do g:at(q * .44, .68, .6, k * 45):m(0, 0, 0, 5, 1.2, .5, INK) end
		else local s = oczy == 3 and 1.3 or 1 g:m(q * 4.4, 6.8, 5, 4.8 * s, 4.4 * s, 1.2, PAP) g:m(q * 4 , 6.4, 6, oczy == 3 and 1.4 or 2.2, oczy == 3 and 1.4 or 2.8, .8, INK) end
		g:at(q * .46, .98, .44, q * br):m(0, 0, 0, 7.4, 2.8, 3.4, KO)
		g:at(q * .46, 1.12, .2, q * br):m(0, 0, 0, 5.6, 1.6, 3, KC)
	end
	-- dolna szczęka
	local d = t:at(0, -.34, .56, 0, 1, o * 46)
	d:m(0, -1.6, 0, 13.4, 5, 8, BR) d:m(0, -1.4, 7.6, 10, 4.2, 3, BR) d:m(0, -3.6, 1, 9, 1.4, 6.4, BC) d:m(0, 1.1, .6, 11, .9, 8, DZ)
	for i = -1, 1 do d:m(i * 3, 2.2, 8.4 - abs(i) * .6, 1.6, 2.4, 1.6, PAP) end for q = -1, 1, 2 do d:m(q * 5.4, 2, 4.4, 1.6, 2.4, 1.7, PAP) end
	if je then d:m(1.4, 1.9, 2, 4.4, 1.2, 10, PAL.czerj) d:at(.14, .16, 1.2, 0, 1, 60):m(0, 0, 0, 4.2, 1.2, 5, PAL.czerj) end
end
-- wianek piasku, z którego coś wystaje
local function wianek(o, r, n, z)
	for i = 0, n - 1 do local a = i / n * 2 * pi + .2 local h = 1.6 + (i * 7 % 5) * .5 o:m(cos(a) * r, sin(a) * r, 0, r * .62, r * .62, h + (z or 0), i % 3 == 0 and PIJ or i % 3 == 1 and PIA or PIC) end
	for _, q in OSM do o:m(0, 0, 0, r * 2 * q[1], r * 2 * q[2], 1, PIC) end
end
-- łańcuch pierścieni w górę: l = { zgięcia w przód }, b = zgięcia w bok, r0..r1 grubość; oddaje układ końca
local function lancuch(o, l, b, r0, r1, gr)
	local t, n = o:at(0, 0, 0, 0, 1, l[1], b and b[1] or 0), #l
	for i = 1, n do
		pier(t, (r0 + (r1 - r0) * (i - 1) / max(1, n - 1)) * (gr and gr[i] or 1), 6.8, i)
		if i < n then t = t:at(0, 0, .6, 0, 1, l[i + 1], b and b[i + 1] or 0) end
	end
	return t:at(0, 0, .6)
end

-- ---------- głowa wynurzona z piasku ----------
-- pozy: l = zgięcia pierścieni w przód, b = w bok, gl = zgięcie głowy, o = paszcza, br = brwi, oc = oczy
local function poza(an, f)
	local Z = { l = { -12, 2, 8, 16, 20 }, b = { 0, 0, 0, 0, 0 }, gl = 24, gb = 0, o = 0, br = 20, oc = 0 }
	local q = ({ 0, 1, 0, -1 })[f % 4 + 1]
	if an == "stoi" then Z.b = { q * 2, q * 3, 0, -q * 3, -q * 3 } Z.gl = 24 + abs(q) * 3 Z.br = 20 + abs(q) * 3 Z.oc = f == 6 and 1 or 0
	elseif an == "klap" then -- wyskakuje pionowo z rozwartą paszczą i kłapie
		if f == 0 then Z.l, Z.gl, Z.o, Z.oc = {}, 0, 1, 3 elseif f == 1 then Z.l, Z.gl, Z.o, Z.oc = { 0 }, 0, 1, 3 elseif f == 2 then Z.l, Z.gl, Z.o = { 0, 0 }, 0, .5
		else Z.l, Z.gl, Z.o, Z.pol, Z.oc = { -4, 10 }, 40 + f % 2 * 5, 0, true, 1 Z.gb = f % 2 * 10 - 5 end
	elseif an == "pluje" then -- 0-1 nabiera piachu w policzki, 2 pluje
		if f < 2 then Z.l, Z.gl, Z.pol, Z.oc = { -16, -6, 10 + f * 3, 18 }, 26, true, 1 else Z.l, Z.gl, Z.o, Z.oc = { -4, 14, 28, 24 }, 14, .7, 3 end
	elseif an == "wdech" then Z.l, Z.gl, Z.o, Z.br, Z.gr = { -22, -8, 12, 22 }, 44, .8 + f % 2 * .2, 28, { 1.1, 1.28 + f % 2 * .08, 1.34, 1.16 } Z.b = { f % 2 * 2 - 1, 0, 0, 0 }
	elseif an == "dmucha" then Z.l, Z.gl, Z.o, Z.oc, Z.br = { 2, 18, 26, 26 }, 14 + f % 2 * 4, 1, 1, 30 Z.gr = { 1, .94, .88, .92 }
	elseif an == "ryczy" then Z.l, Z.gl, Z.o, Z.br = { -10, 2, 8, 12 }, 30, 1, 30 Z.b = { q * 3, q * 4, -q * 5, -q * 6 } Z.gb = q * 8
	elseif an == "oglusz" then Z.l, Z.gl, Z.o, Z.oc, Z.br, Z.je = { 6, 14, 18, 20 }, 22 + q * 4, .34, 2, -16, true Z.b = { q * 5, q * 6, q * 5, 0 } Z.gb = -q * 12
	elseif an == "nurek" then -- głowa wraca w piach własnym łukiem
		if f == 0 then Z.l, Z.gl = { -6, 28, 40, 38 }, 30 elseif f == 1 then Z.l, Z.gl = { 0, 40, 50, 48 }, 40 else Z.l, Z.gl, Z.bez = { 6, 48, 56, 54 }, 30, true end
	elseif an == "czka" then -- połknął wybuchowy kaktus: brzuch puchnie, dym z nosa
		local k = f % 2 Z.l, Z.gl, Z.o, Z.oc, Z.br, Z.je = { 0, 10, 24, 34 }, 34 - k * 14, k == 0 and .15 or .8, 2, -20, k == 1 Z.gr = k == 0 and { 1.1, 1.5, 1.3, 1 } or { 1.2, 1.1, 1.4, 1.1 } Z.pol, Z.dym = k == 0, true
	elseif an == "gryzie" then -- ugryzł własny ogon
		Z.l, Z.gl, Z.o, Z.oc, Z.br, Z.ogon = { -4, 14, 28, 34 }, 24, .5, f % 2 == 0 and 3 or 2, -22, true Z.b = { q * 2, q * 3, 0, -q * 4 }
	elseif an == "wola" then Z.l, Z.gl, Z.o = { -8, 6, 14, 16 }, 30, f % 2 * .7
	end
	return Z
end
function W.czerw(rot, an, f)
	local o = R.model(rot, W.K)
	local Z = poza(an, f)
	wianek(o, 10.5, 11)
	local t = #Z.l > 0 and lancuch(o, Z.l, Z.b, 8, 7.2, Z.gr) or o:at(0, 0, -.2)
	if not Z.bez then
		local h = t:at(0, 0, 0, 0, 1, Z.gl, Z.gb)
		glowa(h, Z.o, Z.br, Z.oc, Z.pol, Z.je)
		if Z.ogon then local v = h:at(0, .02, 1, 0, 1, 70) for i = 0, 3 do pier(v, 4.4 - i * .5, 4.6, i) v = v:at(0, 0, .42, 0, 1, 10) end for i = 0, 2 do v:m(0, 0, i * 1.5, 5 - i, 5 - i, 1.2, i % 2 == 0 and KO or KC) end end
		if Z.dym then for i = 0, 4 do local a = i * 1.3 + f h:m(cos(a) * 5, sin(a) * 4, 15 + i * 2.4 + f % 2, 3.4 - i * .3, 3.4 - i * .3, 3, i % 2 == 0 and PAL.latarnia or PAL.stal) end end
	end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- grzechotka na końcu ogona
local function grzech(t) for i = 0, 3 do local s = 7 - i * 1.3 for _, q in OSM do t:m(0, 0, i * 2, s * q[1], s * q[2], 1.7, i % 2 == 0 and KO or KC) end end t:m(0, 0, 8, 1.6, 1.6, 1.6, KO) end
-- ogon stoi w piasku. an: macha 4 (utknął i wierzga), bije 6 (0-1 bierze zamach w lewo, 2 trzask, 3-4 zamach w prawo, 5 trzask), gora 2 (raz-raz-raz-DWA: wysoko), lezy 2 (padł zmęczony), udaje 4 (przebrany za głowę), klepie 1
function W.ogon(rot, an, f)
	local o = R.model(rot, W.K)
	wianek(o, 9.6, 10)
	local l, b, q = { 0, 0, 0, 0, 0, 0 }, { 0, 0, 0, 0, 0, 0 }, ({ 0, 1, 0, -1 })[f % 4 + 1]
	if an == "macha" then for i = 1, 6 do b[i] = sin(f * pi / 2 + i * .9) * 17 l[i] = cos(f * pi / 2 + i) * 6 end
	elseif an == "bije" then
		local s = f < 3 and -1 or 1 local k = f % 3
		if k == 2 then b = { s * 8, s * 20, s * 22, s * 20, s * 14, s * 6 } else b = { -s * 6, -s * 10, -s * (12 + k * 3), -s * 14, -s * 14, -s * 14 } end
	elseif an == "gora" then for i = 1, 6 do l[i] = -7 b[i] = f % 2 * 3 - 1.5 end
	elseif an == "klepie" then l = { 6, 18, 24, 24, 18, 8 }
	elseif an == "lezy" then l = { 10, 24, 28, 22, 8, 0 } b = { 0, q * 3, 0, 0, 6, 10 + q * 6 }
	elseif an == "udaje" then l = { -8, 6, 14, 14, 8, 4 } b = { q * 3, q * 3, -q * 3, -q * 3, 0, 0 } end
	local t = o:at(0, 0, 0, 0, 1, l[1], b[1])
	for i = 1, 6 do pier(t, 7.6 - i * .75, 5.8, i) if i < 6 then t = t:at(0, 0, .5, 0, 1, l[i + 1], b[i + 1]) end end
	grzech(t:at(0, 0, .56))
	if an == "udaje" then
		-- deska z namalowaną twarzą, przywiązana sznurkiem: jedno oko większe, brwi z miotły
		local m = t:at(0, -.42, -.35, f % 2 * 6 - 3, 1, -18)
		m:m(0, 0, 0, 15, 1.6, 13.4, PAL.wieko) m:m(0, -.6, .8, 13.2, 1, 11.8, PJ) m:m(0, 1.4, 5, 9.4, 6, 1, PAL.skoraj)
		for q_ = -1, 1, 2 do local s = q_ < 0 and 4.6 or 3.2 m:m(q_ * 3.5, -1.3, 6.2, s, .5, s, PAP) m:m(q_ * 3.2 + .6, -1.7, 6.8, 1.6, .4, 1.8, INK) m:at(q_ * .35, -.18, 1.12, 0, 1, 0, -q_ * 18):m(0, 0, 0, 5.6, 1.4, 1.7, KO) end
		m:m(0, -1.4, 1.6, 9.4, .5, 3.4, INK) for i = -2, 2 do m:m(i * 1.8, -1.7, i % 2 == 0 and 3.4 or 1.7, 1.3, .4, 1.5, PAP) end
		for q_ = -1, 1, 2 do m:m(q_ * 5.6, -1.5, 3.4, 4, 1.2, 1.8, KO) m:m(q_ * 7.6, -1.5, 1.6, 1.6, 1.2, 3, KC) end
	end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- paszcza leży na środku areny jak studnia: dwa wieńce zębów kręcą się w przeciwne strony; f = 0..7
function W.wir(f)
	local o = R.model(45, W.K)
	for i = 0, 15 do local a = i * pi / 8 o:at(cos(a) * 1.78, sin(a) * 1.78, 0, i * 22.5):m(0, 0, 0, 4.4, 7.4, 1.5 + i % 3 * .5, i % 2 == 0 and PIA or PIC) end
	for i = 0, 15 do local a = i * pi / 8 local b = o:at(cos(a) * 1.44, sin(a) * 1.44, 0, i * 22.5) b:m(0, 0, 0, 4, 6.2, 3.4 + i % 2 * .5, i % 2 == 0 and P or PC) b:m(-1.3, 0, 3, 1.8, 5, .9, PJ) end
	for _, q in OSM do o:m(0, 0, 0, 25.4 * q[1], 25.4 * q[2], 1.6, DZ) o:m(0, 0, 1.4, 18 * q[1], 18 * q[2], .6, GA) o:m(0, 0, 1.8, 10 * q[1], 10 * q[2], .5, INK) end
	for i = 0, 11 do local a = (i + f / 4) * pi / 6 local b = o:at(cos(a) * 1.16, sin(a) * 1.16, .1, (i + f / 4) * 30, 1, 0, -28) b:m(0, 0, 0, 2, 2.2, 4, PAP) end
	for i = 0, 7 do local a = (i - f / 4) * pi / 4 local b = o:at(cos(a) * .76, sin(a) * .76, .14, (i - f / 4) * 45, 1, 0, -20) b:m(0, 0, 0, 1.8, 2, 2.6, KO) end
	-- oczy i brwi patrzą zza krawędzi
	for q = -1, 1, 2 do local b = o:at(q * .52, 1.5, .2) b:m(0, 0, 0, 5.6, 4.6, 6, PJ) b:m(0, -2.5, 1.4, 4.4, .6, 3.6, PAP) b:m(-q * .4, -2.9, 1.8, 2, .5, 2, INK) b:at(0, -.18, .56, 0, 1, 0, -q * 24):m(0, 0, 0, 7, 3, 2.6, KO) end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- zaplątany w supeł: dwie pętle z własnego ciała, na wierzchu głowa z językiem
function W.wezel(f)
	local o = R.model(45, W.K * .92)
	local q = ({ 0, 1, 0, -1 })[f % 4 + 1]
	wianek(o, 15, 14)
	for i = 0, 11 do local a = i * 30 local z = ({ 3, 5, 9, 11, 9, 5 })[i % 6 + 1] local r = 1.16 + (i % 6 == 3 and -.16 or 0) pier(o:at(cos(rad(a)) * r, sin(rad(a)) * r, z * .1, a, 1, 90 + (i % 6 < 3 and -16 or 16)):at(0, 0, -.35), 6.4, 7, i) end
	local t = o:at(.1, -.1, 1, 20 + q * 6, 1, 12, q * 4) pier(t, 6.8, 6, 1)
	glowa(t:at(0, 0, .56, 0, 1, 52, q * 7), .3, -20, 2, nil, true)
	local v = o:at(-1.2, .9, 1.5, 60, 1, 30, q * 12) pier(v, 4.4, 5, 0) grzech(v:at(0, 0, .5, 0, 1, 14, q * 14))
	return R.duszek(o, { prog = .8, hatch = true })
end

-- ---------- kawałki ciała, które rysuje gra ----------
-- pierścień w locie: rot = kierunek, k = 0..4 pochylenie (0 prawie pionowo w górę, 2 poziomo, 4 w dół)
local POCH = { 14, 50, 90, 130, 166 }
function W.lot(rot, k, nr) local o = R.model(rot, W.K) pier(o:at(0, 0, 0, 0, 1, POCH[k + 1]):at(0, 0, -.36), 7.4, 7.2, nr) return R.duszek(o, { prog = .8, hatch = true, cien = false }) end
function W.lotg(rot, k, ot) local o = R.model(rot, W.K) glowa(o:at(0, 0, 0, 0, 1, POCH[k + 1]):at(0, 0, -.6), ot, 22, ot > .5 and 3 or 0) return R.duszek(o, { prog = .8, hatch = true, cien = false }) end
function W.lotk(rot, k) local o = R.model(rot, W.K) local t = o:at(0, 0, 0, 0, 1, POCH[k + 1] + 180):at(0, 0, -.4) pier(t, 5.6, 5, 0) pier(t:at(0, 0, .46), 4.4, 4.6, 1) grzech(t:at(0, 0, .9)) return R.duszek(o, { prog = .8, hatch = true, cien = false }) end
-- grzbiet: połowa pierścienia nad piaskiem; k = grubość 0..2 (ogon cieńszy)
function W.garb(rot, k, nr)
	local o = R.model(rot, W.K) local r = ({ 7.6, 5.8, 4 })[k + 1] local c = nr % 2 == 0 and P or PC
	for q = -1, 1, 2 do o:m(q * (r + .6), 0, 0, 3, 7.4, 1.4 + nr % 2 * .6, nr % 2 == 0 and PIA or PIC) end
	o:m(0, 0, 0, r * 2, 6.8, r * .5, c) o:m(0, 0, 0, r * 1.6, 6.8, r * .8, c) o:m(0, 0, 0, r, 6.8, r, c)
	o:m(0, 0, r * .8, r * .92, 5, r * .38, PJ) o:m(0, 0, r * 1.1, r * .32, 3, r * .34, KC) for q = -1, 1, 2 do o:m(q * r * .84, 0, r * .36, r * .34, 3, r * .3, PJ) end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- koniec ogona na ziemi
function W.kon(rot) local o = R.model(rot, W.K) o:m(0, 0, 0, 5.6, 5, 2.6, P) o:m(0, 0, 0, 3.4, 5, 3.6, PC) grzech(o:at(0, .3, .2, 0, 1, -74)) return R.duszek(o, { prog = .8, hatch = true }) end
-- głowa leżąca na piasku, gdy ciało tworzy pierścień; ot = otwarta
function W.lezg(rot, ot) local o = R.model(rot, W.K) for i = 0, 6 do local a = i * .9 o:m(cos(a) * 9, sin(a) * 7, 0, 5, 5, 1.8, i % 2 == 0 and PIA or PIC) end glowa(o:at(0, .5, .52, 0, 1, 84), ot, 26, ot > .5 and 3 or 0) return R.duszek(o, { prog = .8, hatch = true }) end
-- garb piasku, który jedzie po arenie; z wierzchu widać kolce
function W.kopa(f)
	local o = R.model(f * 90, 1.9)
	for i = 0, 8 do local a = i * .698 + f * .3 o:m(cos(a) * 9.4, sin(a) * 9.4, 0, 6.4, 6.4, 2 + (i + f) % 3 * .9, i % 2 == 0 and PIA or PIC) end
	for _, q in OSM do o:m(0, 0, 0, 17 * q[1], 17 * q[2], 4.4 + f % 2 * .6, PIC) o:m(0, 0, 4.4, 11.4 * q[1], 11.4 * q[2], 2.4 + f % 2, PIA) end o:m(0, 0, 6.6, 5.6, 5.6, 1.6 + f % 2, PIJ)
	for i = -1, 1 do o:m(i * 4, i * 1.2, 6 + (i == 0 and 2 or 0), 1.7, 1.7, 3, KC) end
	return R.duszek(o, { prog = .7, hatch = true })
end
-- wał spulchnionej ziemi po tunelu
function W.wal(f) local o = R.model(f * 33, 1.6) for i = 0, 5 do local a = i * 1.05 + f o:m(cos(a) * 4.6, sin(a) * 4.6, 0, 5, 5, 1.6 + (i + f) % 3 * .7, i % 2 == 0 and PIA or PIC) end o:m(0, 0, 0, 7, 7, 3.4, PAL.p1cien) o:m(.6, .4, 3.2, 4, 4, .9, PIJ) return R.duszek(o, { prog = .7 }) end
-- krąg wzburzonego piasku tam, gdzie ciało wchodzi w ziemię i wychodzi
function W.lej(f) local o = R.model(f * 20, 2.3) for i = 0, 10 do local a = i * .571 o:m(cos(a) * 8.6, sin(a) * 8.6, 0, 5.4, 5.4, 2.2 + (i * 5 + f * 3) % 7 * .5, i % 3 == 0 and PIJ or i % 3 == 1 and PIA or PIC) end return R.duszek(o, { prog = .7, hatch = true }) end

-- ---------- co lata i co zostaje ----------
local PO_ = W.POC
-- te cztery to tylko znaczniki w miejscu, gdzie coś wychodzi z ziemi: resztę ciała dokłada Bo.cialo
local function dol(f) local o = R.model(f * 40, 1.3) for i = 0, 6 do local a = i * .9 o:m(cos(a) * 6, sin(a) * 6, 0, 4, 4, 1 + (i + f) % 3 * .5, i % 2 == 0 and PIA or PIC) end return R.duszek(o, { prog = .7 }) end
PO_.p1luk, PO_.p1krag, PO_.p1tunel, PO_.p1wypad, PO_.p1udaje = dol, dol, dol, dol, dol
-- kula mokrego piasku
function PO_.p1kula(f) local o = R.model(f * 45, 2) local b = o:at(0, 0, .55, f * 20, 1, f * 45, f * 20) for _, q in OSM do b:m(0, 0, -4, 9 * q[1], 9 * q[2], 8, PIC) end b:m(0, 0, -4.8, 5, 5, 9.6, PIA) b:m(3.6, 1, 0, 2, 2.4, 2, PIJ) b:m(-2, -3.6, 1, 2.2, 1.4, 2, PAL.p1cien) return R.duszek(o, { prog = .7, hatch = true }) end
-- kopczyk, za którym można się schować
function PO_.p1kopiec(f)
	local o = R.model(18, 2.1)
	for i = 0, 7 do local a = i * .785 o:m(cos(a) * 7, sin(a) * 7, 0, 5.4, 5.4, 2 + i % 3 * .7, i % 2 == 0 and PIA or PIC) end
	for _, q in OSM do o:m(0, 0, 0, 14 * q[1], 14 * q[2], 5, PIC) o:m(0, 0, 5, 10.4 * q[1], 10.4 * q[2], 4, PIA) o:m(.4, .3, 9, 6.4 * q[1], 6.4 * q[2], 2.6, PIA) end o:m(.6, .4, 11.4, 3, 3, 1, PIJ)
	o:at(-.3, -.4, 1.1, 0, 1, 14, -14):m(0, 0, 0, .7, .7, 5, PAL.ppien) o:m(-3.9, -3.2, 13.6, 4, .5, 2.6, PAL.pturkus) -- ktoś wetknął chorągiewkę
	return R.duszek(o, { prog = .7, hatch = true })
end
-- to, co czerw miał w brzuchu: kość, koło od wozu, but
function PO_.p1gnat(f)
	local o = R.model(f * 45, 1.7) local b = o:at(0, 0, .5, 0, 1, f * 45)
	b:m(0, 0, -.9, 1.9, 7, 1.9, KO) for q = -1, 1, 2 do for e = -1, 1, 2 do b:m(e * 1.3, q * 4, -1.1, 2.3, 2.3, 2.3, KO) end end
	return R.duszek(o, { prog = .7 })
end
function PO_.p1kolo(f)
	local o = R.model(35, 1.9) local b = o:at(0, 0, .8, 0, 1, f * 45)
	for i = 0, 7 do local c = b:at(0, 0, 0, 0, 1, i * 45) c:m(0, 0, 5.4, 2, 5.4, 1.7, PAL.wieko) if i % 2 == 0 then c:m(0, 0, 0, 1.2, 1.2, 6, PAL.skrzynia) end end b:m(0, 0, -1.4, 2.6, 2.8, 2.8, PAL.pskalac)
	return R.duszek(o, { prog = .7 })
end
-- wybuchowy kaktus leci do paszczy
local function bumk(o, z, f, zly)
	local b = o:at(0, 0, z, 0, 1, f)
	for _, q in OSM do b:m(0, 0, 0, 9 * q[1], 9 * q[2], 9, PAL.p1kaktus) b:m(0, 0, 9, 6 * q[1], 6 * q[2], 1.4, PAL.p1kaktusj) end
	for i = 0, 7 do local a = i * .785 b:m(cos(a) * 4.7, sin(a) * 4.7, 2 + i % 2 * 3, .9, .9, .9, KO) end
	b:m(0, -4.6, 3, 5, .6, 3.4, PAP) b:m(0, -5, 3.6, 1.2, .4, 1.4, INK) b:m(0, -5, 5.2, 1.2, .4, .7, INK) -- kartka z wykrzyknikiem
	b:m(0, 0, 10.2, 3.4, 1.6, 1.4, PAL.p1kwiat) b:m(0, 0, 10.2, 1.6, 3.4, 1.4, PAL.p1kwiat) b:m(.4, 0, 11.4, .7, .7, 2.4, PAL.skoraj) b:m(.4, 0, 13.6, zly and 2.4 or 1.4, zly and 2.4 or 1.4, zly and 2.2 or 1.3, zly and PAL.blyskj or PAL.czerj)
end
function PO_.p1kakt(f) local o = R.model(20, 1.7) bumk(o, .2, f * 45, true) return R.duszek(o, { prog = .7 }) end
function W.bum(f) local o = R.model(20, 1.7) for i = 0, 5 do local a = i * 1.05 o:m(cos(a) * 5, sin(a) * 5, 0, 3.6, 3.6, 1.2, i % 2 == 0 and PIA or PIC) end bumk(o, f % 2 * .06, f % 2 * 4 - 2, f % 2 == 0) return R.duszek(o, { prog = .6 }) end

-- ---------- pokonany: f = 0..7 składa się jak harmonijka ----------
function W.pada(rot, f)
	local o = R.model(rot, W.K)
	wianek(o, 11 + f * .5, 12)
	local n = max(1, 5 - floor(f / 2 + .5)) local h = ({ 6.8, 5, 4.2, 3.6, 3, 2.6, 2.4, 2.4 })[f + 1]
	local t = o:at(0, 0, 0, 0, 1, f % 2 == 0 and -6 or 5, f % 2 * 10 - 5)
	for i = 1, n do pier(t, 8 + f * .35, h, i) t = t:at(0, 0, h * .09, 0, 1, f % 2 == 0 and 7 or -3, (i + f) % 2 * 10 - 5) end
	glowa(t:at(0, -.02 * f, 0, f * 4, 1, 30 + f * 7, f % 2 * 10 - 5), f == 3 and 1 or f > 5 and .12 or .4, f > 5 and -24 or -14, f > 5 and 1 or 2, f == 1 or f == 2, f > 3)
	return R.duszek(o, { prog = .8, hatch = true })
end
return W
