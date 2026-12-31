--!native
--!optimize 2
-- Wygląd bossa z AGAVE HILLS (TEZCATLIPAWKA) i rzeczy z jego walki. Ruch i ataki są w Azt4p1b.luau.
-- Czarny jaguar z obsydianu: cętki w kolorze zmierzchu, żółty pas przez pysk, pióropusz, na czole dymiące lusterko. Zamiast lewej przedniej łapy ma okrągłe lustro, tak jak w starej opowieści.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = { SK = 2.05, POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local OB, OC, OJ, OK, LU, LUJ = PAL.a4obs, PAL.a4obsc, PAL.a4obsj, PAL.a4obsb, PAL.a4lus, PAL.a4lusj
local JA, CY, KU, RO = PAL.aztjad, PAL.aztcyn, PAL.aztkuk, PAL.aztroz
local DY, DJ = PAL.a4pop, PAL.a4par
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function tarcza(o, x, y, z, r, gr, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], gr, r * q[2], k) end end
M.kr, M.tarcza = kr, tarcza
-- cętka: ciemne oczko w jasnej, poszarpanej obwódce; os = 1 na boku, 2 na grzbiecie
local function cetka(o, os, x, y, z, s)
	if os == 1 then for i, q in { { -1.2, .4 }, { 1.2, -.2 }, { .2, 1.3 }, { -.3, -1.2 } } do o:m(x, y + q[1] * s, z + q[2] * s, .7, 1.1 * s, 1.1 * s, i % 2 == 0 and OK or OJ) end o:m(x, y, z, .6, 1 * s, 1 * s, LU)
	else for i, q in { { -1.2, .4 }, { 1.2, -.2 }, { .2, 1.3 }, { -.3, -1.2 } } do o:m(x + q[1] * s, y + q[2] * s, z, 1.1 * s, 1.1 * s, .7, i % 2 == 0 and OK or OJ) end o:m(x, y, z, 1 * s, 1 * s, .6, LU) end
end
-- lustro z obsydianu w mozaikowej ramie, stoi przodem do -y; r = średnica, pek = pęknięte, bl = przesunięcie błysku
local function zwierc(o, x, y, z, r, gr, pek, bl)
	for i = 0, 11 do local a = i * pi / 6 o:at((x + cos(a) * r * .5) * .1, y * .1, (z + sin(a) * r * .5) * .1, 0, 1, 0, 90 - math.deg(a)):m(0, 0, -r * .07, r * .29, gr + .8, r * .16, ({ JA, KU, CY })[i % 3 + 1]) end
	tarcza(o, x, y - .2, z, r * .86, gr + .5, LU) tarcza(o, x, y - .5, z, r * .7, gr + .5, pek and OC or OB)
	if pek then for i = 0, 6 do local a = i * .9 + .4 o:at(x * .1, (y - gr * .5 - .9) * .1, z * .1, 0, 1, 0, math.deg(a)):m(0, 0, r * .04, .5, .4, r * (.2 + i % 3 * .07), LUJ) end
	else local b = o:at((x + ((bl or 0) - .5) * r * .5) * .1, (y - gr * .5 - .9) * .1, z * .1, 0, 1, 0, 32) b:m(0, 0, -r * .26, r * .08, .4, r * .5, LUJ) b:m(r * .13, 0, -r * .16, r * .04, .4, r * .3, LUJ) end
end
M.zwierc = zwierc
local function dymek(o, x, y, z, k, f) for i = 0, 3 do local a = f * .8 + i * 1.7 kr(o, x + sin(a) * (.6 + i * .5) * k, y + cos(a) * .6 * k, z + i * 1.9 * k, (1.6 + (i + f) % 3 * .6) * k, 1.7 * k, i % 2 == 0 and DY or DJ) end end

-- ---------- pozy: nogi = { przednia lewa, przednia prawa, tylna lewa, tylna prawa } (obrót biodra), kol = obrót w kolanie ----------
local POZ = {
	stoi = function(f) local s = ({ 0, .3, .6, .3 })[f + 1] return { z = s, og = ({ -1, 0, 1, 0 })[f + 1], gl = -4 + s * 3 } end,
	idzie = function(f) local a = f / 8 * 2 * pi local s, c = sin(a), cos(a) return { z = abs(c) * .9, n = { s * 28, -s * 28, -s * 26, s * 26 }, k = { max(0, c) * 30, max(0, -c) * 30, max(0, -c) * 26, max(0, c) * 26 }, og = s, gl = 6 + c * 3, chyl = 2 } end,
	-- lustrzana łapa: 0 podnosi i patrzy w nią, 1 zamach, 2 cięcie, 3 po cięciu
	lapa = function(f) return ({ { chyl = -7, n = { 62, 0, 0, 0 }, gl = 14, tw = 16, og = -1 }, { chyl = -13, z = .8, n = { 104, 6, 8, 8 }, gl = -4, og = 1.6, ust = "zeby" }, { chyl = 9, z = -.6, n = { 38, -16, -14, -14 }, gl = 6, ust = "ryk", og = -1.6 }, { chyl = 5, n = { 14, -10, -8, -8 }, gl = 4, ust = "zeby", og = -1 } })[f + 1] end,
	-- skok: 0 przyczajony, 1 w locie, 2 spada pazurami, 3 wylądował
	skok = function(f) return ({ { z = -4, chyl = 7, n = { 34, 34, 30, 30 }, k = { -50, -50, -56, -56 }, gl = -14, og = 1.4, ust = "zeby" }, { z = 2, chyl = -18, n = { 74, 74, -52, -52 }, k = { -14, -14, 0, 0 }, gl = 6, og = .4, ust = "ryk" }, { z = 2, chyl = 24, n = { 44, 44, -60, -60 }, gl = -20, og = -1, ust = "ryk" }, { z = -3.4, chyl = 9, n = { 26, 26, 20, 20 }, k = { -30, -30, -40, -40 }, gl = -10, og = -1.6, ust = "zeby" } })[f + 1] end,
	ryk = function(f) return { chyl = -9, z = f % 2 * .5, n = { 8, 8, 8, 8 }, gl = -20 - f % 2 * 4, ust = "ryk", og = f % 2 * 2 - 1, dym = true } end,
	-- siedzi dostojnie i ogląda się w swojej łapie
	siad = function(f) return { siad = true, n = { 78 + f % 2 * 4, 4, 0, 0 }, gl = 8, tw = 20, og = ({ -1.4, 0, 1.4, 0 })[f + 1], oko = f == 3 and "zamk" or nil } end,
	-- zamach ogonem: rzuca płytkami
	ogon = function(f) return ({ { z = -1.6, chyl = 5, k = { -20, -20, -20, -20 }, n = { 14, 14, 12, 12 }, tw = 24, og = 2.4, ogw = 1, ust = "zeby" }, { chyl = 10, z = 1, tw = -30, n = { -10, 20, -20, 14 }, og = -2.6, ogw = 1, ust = "ryk" }, { chyl = 3, tw = -14, og = -1.4 } })[f + 1] end,
	-- lustro mu pękło: leży oszołomiony, pióropusz na bakier
	okno = function(f) return { lezy = true, gl = 16 + f % 2 * 3, gb = ({ -9, -4, 4, -4 })[f + 1], oko = "wir", ust = "jezyk", og = ({ -.6, 0, .6, 0 })[f + 1], krzywo = true, gw = f, pek = true } end,
	-- rozpływa się w dym: 0 zaczyna … 3 zostały oczy
	mgla = function(f) return { zn = f, z = f * .6, gl = -4, og = 0, oko = "swieci" } end,
	-- koniec: patrzy, jak pęka mu lustro, i sam pęka
	pada = function(f) return f < 3 and { siad = true, n = { 78, 4, 0, 0 }, gl = 8, tw = 20, pek = true, oko = "duze", og = f % 2 * 2 - 1, rysy = f } or { siad = true, n = { 78, 4, 0, 0 }, gl = 4, tw = 0, pek = true, oko = f == 3 and "duze" or "zamk", rysy = f + 1, og = 0, ust = f == 3 and "o" or nil } end,
}
local function noga(b, q, przod, kat, kol, lustro, pek)
	local n = b:at(q * .36, przod and -.8 or .82, .74, 0, 1, -kat)
	if przod then n:m(0, 0, -4.4, 3.6, 4.4, 6.6, OB) n:m(q * 1.7, 0, -2.4, .7, 3, 3.4, OJ) else n:m(0, .4, -4, 4.4, 6.4, 7, OB) n:m(q * 2.1, .4, -2, .7, 4.4, 4, OJ) end
	local d = n:at(0, przod and 0 or .12, -.4, 0, 1, -kol)
	if lustro then -- kość z obsydianu, a na końcu lustro
		d:m(0, 0, -3, 1.8, 1.8, 3.4, ZLO) kr(d, 0, 0, -.6, 3.4, 1, CY)
		local l = d:at(0, 0, -.5, 0, 1, kat > 40 and 74 or 0) zwierc(l, 0, -.6, 0, 7.4, 1.4, pek, .3)
		if kat > 40 and not pek then dymek(l, 0, 0, 4.4, .7, floor(kat)) end
	else
		d:m(0, 0, -4, 2.8, 3, 4.6, OB) d:m(0, -.9, -5, 3.8, 5, 2, OJ) for i = -1, 1 do d:m(i * 1.2, -3.6, -5, .8, 1.2, 1.2, PAP) end d:m(0, 0, -2.6, 3.1, 3.3, .8, ZLO)
	end
end
local function jaguar(o, an, f)
	local p = POZ[an](f)
	local n, k, zn = p.n or { 0, 0, 0, 0 }, p.k or { 0, 0, 0, 0 }, p.zn or 0
	local b
	if p.lezy then b = o:at(0, .1, .02, 0, 1, 0, 8) elseif p.siad then b = o:at(0, .3, .5, 0, 1, -30) else b = o:at(0, 0, .28 + (p.z or 0) * .1, p.tw and p.tw * .4 or 0, 1, p.chyl or 0) end
	-- nogi
	if p.lezy then
		for q = -1, 1, 2 do o:m(q * 6.4, -9, 0, 3.4, 9, 2.6, OB) o:m(q * 7, 7.4, 0, 4, 8, 3, OB) if q > 0 then o:m(6.4, -14, 0, 3.8, 3, 2.2, OJ) end end
		zwierc(o:at(-.66, -1.62, .1, -24, 1, -78), 0, 0, 0, 8, 1.4, true)
	elseif p.siad then
		for q = -1, 1, 2 do o:m(q * 4.6, 5, 0, 4.6, 8.4, 5.4, OB) o:m(q * 5, 0, 0, 3.6, 4.4, 2, OJ) for i = -1, 1 do o:m(q * 5 + i * 1.1, -2.4, 0, .7, 1, 1, PAP) end end
		noga(b:at(0, 0, 0, 0, 1, 26), 1, true, n[2], 0) noga(b:at(0, 0, 0, 0, 1, 26), -1, true, n[1], 0, true, p.pek)
	elseif zn < 2 then
		noga(b, 1, true, n[2], k[2]) noga(b, -1, false, n[3], k[3]) noga(b, 1, false, n[4], k[4]) noga(b, -1, true, n[1], k[1], true, p.pek)
	end
	-- tułów
	if zn < 3 then
		local zz = p.lezy and 0 or 5.4
		b:m(0, 0, zz, 8.4, 20, 6.6, OB) b:m(0, -5.6, zz - .5, 9.8, 9, 8.2, OB) b:m(0, 6.4, zz - .2, 9.2, 7.6, 7.4, OB) b:m(0, .4, zz - .8, 7, 15, 1.2, OC) b:m(0, 0, zz + 6.4, 5.6, 17, .9, OJ)
		for q = -1, 1, 2 do for i, c in { { -7.4, 4.4, 1.1 }, { -3.4, 2.2, .9 }, { .6, 4, 1 }, { 5, 2.6, 1.1 }, { 8, 5, .9 } } do cetka(b, 1, q * (i < 3 and 4.8 or i == 3 and 4.2 or 4.6), c[1], zz + c[2], c[3]) end end
		for i = 0, 3 do cetka(b, 2, i % 2 * 2.6 - 1.3, -5 + i * 4, zz + 7.1, .9) end
		-- obroża z jadeitów i narzuta w schodki
		b:m(0, -9.4, zz + .4, 9, 2.2, 7.8, ZLO) for i = -2, 2 do b:m(i * 1.8, -10.7, zz + 1.4 - abs(i) * -.8, 1.3, .8, 2.2, i % 2 == 0 and JA or CY) end
		b:m(0, 2.4, zz + 7, 6.6, 5.4, .5, CY) for q = -1, 1, 2 do b:m(q * 4.7, 2.4, zz + 3.4, .5, 5.4, 4, CY) for i = 0, 2 do b:m(q * 5, .6 + i * 1.8, zz + 2.6 + i % 2 * .8, .4, 1.2, 1.8, KU) end end
		-- ogon
		local t = b:at(0, .96, (zz + 5.4) * .1, (p.og or 0) * -9, 1, p.siad and 40 or p.lezy and 10 or 26)
		for i = 0, 5 do t:m(0, 1.7, -.9, 2.7 - i * .2, 4, 2.7 - i * .2, i % 2 == 0 and OB or OJ) if i == 5 then kr(t, 0, 4, -1.6, 4.2, 3.6, OC) if p.ogw then for q = 0, 3 do t:at(0, .4, 0, q * 90, 1, -50):m(0, 0, 1, 1, 1, 4, OK) end end end t = t:at(0, .34, 0, (p.og or 0) * -11, 1, (p.lezy and 0 or i < 2 and -8 or 17)) end
	end
	if zn > 0 then for i = 0, 4 + zn * 2 do local a = i * 2.4 kr(b, sin(a) * 6, cos(a) * 10, 1 + (i * 3 + zn * 2) % 10, 3.4 + i % 3 + zn, 3, i % 2 == 0 and DY or OJ) end end
	-- ---------- głowa ----------
	local h = b:at(0, -1.26, p.lezy and .2 or p.siad and 1.16 or 1.04, p.tw or 0, 1, (p.gl or 0) + (p.siad and 30 or 0) - (p.chyl or 0) * .5, p.gb or 0)
	if zn < 3 then
		h:m(0, -1, 0, 9.6, 8, 7.4, OB) h:m(0, -1, .8, 10.6, 7, 5, OB) h:m(0, -5.4, .2, 6, 3.4, 3.8, OJ) h:m(0, -6.6, 2.8, 2.4, 1.2, 1.4, RO)
		-- pasy malowane przez pysk: żółty na oczach, wąski na nosie
		h:m(0, -1.4, 3.2, 10.9, 7.8, 2.3, KU) h:m(0, -5.5, 1.1, 6.3, 3.6, .8, KU)
		for q = -1, 1, 2 do kr(h, q * 3.9, 0, 6.8, 3.4, 1.8, OB) h:m(q * 3.9, -1, 7, 1.6, .6, 1.2, RO) for i = 0, 1 do h:m(q * 4, -6.4, 1.2 + i * 1, 3, .3, .3, PAP) end h:m(q * 5.6, -.4, 2, .8, 1.4, 1.4, JA) h:m(q * 5.8, -.4, .2, .6, 1, 1.8, ZLO) end
		-- usta
		if p.ust == "ryk" then h:m(0, -5.2, -2.6, 5, 3.4, 3, INK) h:m(0, -5.6, -2.4, 3.4, 3.2, 1, CY) h:m(0, -4.8, -3.6, 5.4, 4, 1.3, OJ) for q = -1, 1, 2 do h:m(q * 1.9, -7, -1.4, .9, .7, 1.9, PAP) h:m(q * 1.7, -6.7, -2.6, .7, .6, 1.2, PAP) end
		elseif p.ust == "zeby" then h:m(0, -7.1, -.2, 5, .5, 1.2, INK) for q = -1, 1, 2 do h:m(q * 1.8, -7.4, -.9, .9, .5, 1.7, PAP) h:m(q * .6, -7.4, .1, .7, .5, .8, PAP) end
		elseif p.ust == "jezyk" then h:m(0, -7.1, -.4, 3.4, .5, 1.2, INK) h:m(.6, -7.8, -2.4, 1.9, .8, 2.8, RO) elseif p.ust == "o" then h:m(0, -7.2, -.6, 2, .5, 1.8, INK) else h:m(0, -7.2, .5, 3, .4, .6, INK) end
	end
	for q = -1, 1, 2 do
		if zn > 1 or p.oko == "swieci" then h:m(q * 2.6, -5.4, 3.3, 3, .8, 2, LUJ) h:m(q * 2.4, -5.8, 3.4, 1, .6, 1.7, PAP)
		elseif p.oko == "wir" then tarcza(h, q * 2.7, -5.3, 4.4, 3.2, .8, PAP) tarcza(h, q * 2.7, -5.6, 4.4, 2, .8, INK) tarcza(h, q * 2.7, -5.9, 4.4, .9, .7, PAP)
		elseif p.oko == "zamk" then h:m(q * 2.7, -5.4, 4, 2.8, .6, .7, INK)
		else local e = p.oko == "duze" and 3.4 or 2.3 h:m(q * 2.6, -5.4, 3.2, 3, .6, e, PAP) h:m(q * 2.2, -5.7, 3.3, 1, .5, e - .3, INK) h:at(q * .27, -.55, .32 + e * .1, 0, 1, 0, q * (p.oko == "duze" and -10 or 16)):m(0, 0, 0, 3.6, .8, .9, OC) end
	end
	if zn < 2 then
		-- pióropusz: wachlarz piór z obręczą, na czole dymiące lusterko
		local w = p.krzywo and h:at(.1, .16, .7, 0, 1, 22, 24) or h:at(0, .12, .7, 0, 1, an == "ryk" and 14 or -6)
		for i = -4, 4 do local l = 9.4 - abs(i) * .7 local e = w:at(0, 0, 0, 0, 1, 0, i * 19) local c = ({ JA, KU, CY, RO })[abs(i) % 4 + 1] e:m(0, .4, 2, 2.2, .9, l, c) e:m(0, .2, 3 + l * .5, 1.1, 1, l * .36, i % 2 == 0 and ZLO or PAL.aztjadj) e:m(0, .4, 2 + l, 1.4, .9, 1.4, i % 2 == 0 and PAP or KU) end
		w:m(0, -.6, .4, 10.4, 7, 1.6, ZLO) w:m(0, -.8, .8, 9, 7, .8, CY)
		tarcza(w, 0, -4.6, 2.4, 4, 1, ZLO) tarcza(w, 0, -5, 2.4, 3, 1, p.pek and OC or LU) w:m(-.5, -5.7, 1.8, .5, .3, 1.5, LUJ) if not p.pek then dymek(w, 0, -4.6, 4.6, p.dym and 1.1 or .62, f) end
	end
	if p.gw then for i = 0, 2 do local a = p.gw * .8 + i * 2.1 h:m(cos(a) * 8, sin(a) * 7 - 1, 11, 1.6, 1.6, 1.6, i == 0 and KU or LUJ) end end
	-- pęka jak lustro
	if p.rysy then for i = 0, p.rysy * 3 do local q = i % 2 * 2 - 1 b:at(q * .5, -.9 + (i * .37) % 1.9, 0, 0, 1, (i * 47) % 70 - 35):m(0, 0, 4 + i % 4 * 1.8, .7, .7, 4, LUJ) end for i = 1, p.rysy do h:at((i % 3 - 1) * .3, -.56, .1, 0, 1, 0, i * 40 - 90):m(0, 0, 0, .6, .5, 4.4, LUJ) end end
end
function M.jag(rot, an, f) local o = R.model(rot, M.SK) jaguar(o, an, f) return R.duszek(o, { prog = .7, hatch = true }) end

-- ---------- rzeczy na arenie ----------
-- odbicie kotka gracza: chodzi po drugiej stronie lustra. an: stoi 2, bieg 8, tur 4
function M.odb(rot, an, f)
	local o = R.model(rot, 1.42)
	local s, bob = 0, 0
	if an == "bieg" then s = sin(f / 8 * 2 * pi) bob = abs(cos(f / 8 * 2 * pi)) * 1.2 elseif an == "stoi" then bob = f * .4 end
	if an == "tur" then o = o:at(0, 0, .45, 0, 1, f * 90):at(0, 0, -.45) end
	for q = -1, 1, 2 do o:m(q * 1.4, -s * q * 2 - .3, max(0, s * q) * 1.4, 2, 2.8, 2.4, LU) end
	local b = o:at(0, 0, (2 + bob) * .1) b:m(0, 0, 0, 4.6, 3.8, 3.8, LU) b:m(0, -.1, .6, 4.8, 4, 1.6, OK)
	b:at(0, .2, .1, s * 14, 1, 40):m(0, .4, 0, 1.4, 1.4, 5, OK)
	local h = b:at(0, 0, .36) h:m(0, 0, 0, 7.4, 6.4, 5.8, OK) h:m(0, -.2, 4, 7.6, 6.6, 1, LUJ) for q = -1, 1, 2 do h:m(q * 2.5, .2, 5.6, 2, 1.6, 2, OK) h:m(q * 1.8, -3.4, 1.8, 1.5, .5, 2, LUJ) h:m(q * 1.8, -3.6, 1.9, .7, .4, 1.6, PAP) end h:m(0, -3.5, .8, 1.4, .4, .6, INK)
	return R.duszek(o, { prog = .5 })
end
-- wielkie lustro na środku areny; f = 0..3 wysuwa się z posadzki, 4-5 stoi (przesuwa się błysk), 6 pęknięte
function M.wielkie(f)
	local o = R.model(45, 2)
	local e = f < 4 and ({ -26, -16, -7, 1 })[f + 1] or 0
	o:m(0, 0, 0, 20, 7, 2, OC) o:m(0, 0, 2, 16, 5, 1.4, OJ) for q = -1, 1, 2 do o:m(q * 11, 0, 0, 3.4, 4.6, 5, OB) o:m(q * 11, 0, 5, 2.4, 3, 1, ZLO) end
	local b = o:at(0, 0, .3 + e * .1) if f < 4 then o:m(0, -3.4, 0, 20, 1.6, 2.2, OC) end
	zwierc(b, 0, 0, 13, 25, 2.4, f == 6, f == 5 and .7 or .3) b:m(0, .2, 25.4, 5, 2.6, 2.6, ZLO) b:m(0, 0, 26, 2.6, 3, 1.6, JA)
	-- 7-8: z drugiej strony ktoś patrzy
	if f > 6 then for q = -1, 1, 2 do b:at(q * .34, -.3, 1.36, 0, 1, 0, q * 14):m(0, 0, 0, 4.4, .6, f == 7 and 2.6 or 1.6, PAL.aztkuk) b:m(q * 3.2, -3.4, 13.8, 1, .5, f == 7 and 2.2 or 1.3, INK) end for i = -2, 2 do if i ~= 0 then b:m(i * 1.5, -3, 9.4 + abs(i) * .5, .9, .6, 1.8, PAP) end end end
	if f ~= 6 and f > 2 then dymek(b, -3, 0, 28, 1, f) dymek(b, 3, 0, 27.4, .8, f + 2) end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- to, co zostaje z potężnego jaguara: 0 kupka odłamków z piórami, 1-2 malutki kotek mruga, 3 przerażony, 4-5 ucieka
function M.maly(f)
	local o = R.model(f > 3 and 90 or 45, 1.8)
	local function kupka(k) for i = 0, 8 do local a = i * 2.4 local r = 2 + i * .8 o:at(cos(a) * r * .1, sin(a) * r * .1, 0, a * 50, 1, (i * 31) % 50 - 25):m(0, 0, 0, 3.4, 1, (5 - i * .4) * k, i % 3 == 0 and LU or i % 3 == 1 and OJ or OK) end end
	if f == 0 then kupka(1.2) for i = -2, 2 do o:at(0, 0, .3, 0, 1, 0, i * 24):m(0, 0, 0, 2, .9, 10, ({ JA, KU, CY })[abs(i) + 1]) end return R.duszek(o, { prog = .5 }) end
	local s = f > 3 and (f - 4.5) * 2 or 0
	if f < 4 then kupka(.5) end
	for q = -1, 1, 2 do for p = -1, 1, 2 do o:m(q * 1.5, p * 1.8 - s * q * p * 1.6, 0, 1.5, 1.7, 2, OB) end end
	local b = o:at(0, 0, .16 + (f == 3 and .1 or 0)) b:m(0, 0, 0, 4, 6, 3.4, OB) b:at(0, .3, .2, 0, 1, f == 3 and -10 or 24):m(0, 1.6, 0, 1.2, 1.2, 5, OB)
	local h = b:at(0, -.34, .24) h:m(0, 0, 0, 6, 5, 4.8, OB) for q = -1, 1, 2 do h:m(q * 2, 0, 4.4, 1.8, 1.4, 1.6, OB) local e = f == 3 and 2.6 or f == 2 and .5 or 2 h:m(q * 1.5, -2.7, 1.4, 1.7, .5, e, PAP) if f ~= 2 then h:m(q * 1.3, -2.9, 1.6, .8, .4, e - .6, INK) end end h:m(0, -2.8, .7, 1, .5, .7, RO)
	-- pióropusz sięga mu za uszy i leci na bok
	local w = h:at(0, .1, .44, 0, 1, f > 3 and -40 or -8, f == 3 and 0 or 12) w:m(0, 0, 0, 7.4, 5.6, 1.2, ZLO) for i = -3, 3 do local e = w:at(0, 0, .06, 0, 1, 0, i * 22) e:m(0, .3, 0, 1.9, .9, 8 - abs(i) * .6, ({ JA, KU, CY, RO })[abs(i) + 1]) e:m(0, .3, 8 - abs(i) * .6, 1.2, .9, 1.2, PAP) end
	if f < 4 and f > 0 then o:at(-.8, -.9, 0, -40, 1, 14):m(0, 0, 0, 5, .8, 6, LU) o:at(-.8, -.9, 0, -40, 1, 14):m(-.8, -.5, 1.4, .7, .3, 3, LUJ) end
	return R.duszek(o, { prog = .5 })
end
-- wąska płyta lustra, która staje obok kotka; o_ = 0..3 ustawienie (co 45 stopni), f = 0..2 wysuwa się, 3 stoi, 4-5 pęka
function M.szyba(o_, f)
	local o = R.model(o_ * 45, 1.8)
	local h = ({ 5, 11, 16, 18, 18, 9 })[f + 1]
	o:m(0, 0, 0, 13, 4, 1.4, OC) for q = -1, 1, 2 do o:m(q * 5.8, 0, 0, 1.8, 2.4, h + 1, ZLO) o:m(q * 5.8, 0, h + 1, 2.4, 3, 1.4, q < 0 and JA or CY) end
	for p = -1, 1, 2 do o:m(0, p * .4, 1.2, 10, 1, h, LU) o:m(-2.4, p * .9, 2, 1.2, .5, h - 3, LUJ) o:m(-.6, p * .9, 3.4, .6, .5, max(1, h - 7), LUJ) o:m(3, p * .9, 1.6, 1, .5, h * .3, OK) end o:m(0, 0, h + .8, 11, 2, 1, ZLO)
	if f == 4 then for i = 0, 5 do o:at((i - 2.5) * .16, -.12, h * .05, 0, 1, 0, i * 57):m(0, 0, 0, .5, .4, 6, PAP) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
for i = 0, 3 do M.POC["a4tszyba" .. i] = function(f) return M.szyba(i, min(5, f)) end end
M.POC.a4twielkie = function(f) return M.wielkie(min(6, f)) end
-- płytka obsydianu wiruje jak nóż
function M.POC.a4tnoz(f) local o = R.model(f * 45, 1.5) o:m(0, 0, 3, 2, 8, .9, OJ) o:m(0, -4.6, 3, 1.2, 2, .8, OK) o:m(0, 4.6, 3, 1.2, 2, .8, OK) o:m(0, 0, 3.6, 7, 2, .8, OB) o:m(3.8, 0, 3.6, 1.4, 1.2, .7, LUJ) o:m(-3.8, 0, 3.6, 1.4, 1.2, .7, LUJ) return R.duszek(o, { prog = .5 }) end
function M.POC.a4todl(f) local o = R.model(f * 45, 1.2) local b = o:at(0, 0, .3, 0, 1, f * 45) b:m(0, 0, -.5, 1.6, 5, 1, OK) b:m(0, -2.8, -.4, .9, 1.6, .8, PAP) return R.duszek(o, { prog = .5 }) end
-- kłąb czarnego dymu; f 0..3 rośnie i rzednie, w środku czasem błyska para oczu (4..7)
function M.POC.a4tdym(f) local o = R.model(45, 1.5) local q = f % 4 for i = 0, 3 do local a = i * 1.6 + q kr(o, cos(a) * 2, sin(a) * 2, 1 + i * 1.8, 6 - q + i % 2 * 1.6, 2.4, i % 2 == 0 and OB or OJ) end kr(o, 0, 0, 7.4, 4.4 - q * .6, 2, DY) if f > 3 then for s = -1, 1, 2 do o:at(0, 0, 0, 0):m(s * 1.8, -4.2, 4.2, 1.8, .6, 1.4, LUJ) end end return R.duszek(o, { prog = .8 }) end
return M
