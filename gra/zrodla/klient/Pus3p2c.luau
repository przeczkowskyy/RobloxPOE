--!native
--!optimize 2
-- Wygląd COYOTE CALA: chudy kojot muzykant z długim pyskiem, wielkimi uszami, w kapeluszu z zagiętym rondem, kamizelce i czerwonej chustce, z banjo na pasku.
-- Tu są też: skały z namalowanym tunelem, skrzynia ACME na gumce, gramofony, nuty, dziura, kowadło i JACKALOPE (zwykły potwór).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = { POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZLC, CZ, CZJ = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.czer, PAL.czerj
local KO, KOC, KOJ = PAL.p3koj, PAL.p3kojc, PAL.p3kojj
local DW, DWC, DWJ, ST, STJ = PAL.p3drew, PAL.p3drewc, PAL.p3drewj, PAL.stal, PAL.stalj
local TU, TUC, IN = PAL.pturkus, PAL.pterakc, PAL.pindygo
W.K = 2.6
local OSM = { { 1, .5 }, { .5, 1 }, { .8, .8 } }
local function kr(o, x, y, z, r, h, k) for _, q in OSM do o:m(x, y, z, r * q[1], r * q[2], h, k) end end

-- ---------- banjo: bęben z naciągiem i długi gryf; środek bębna w (0,0,0), gryf w stronę +x, strony patrzą w -y ----------
local function banjo(o, drga)
	for _, q in OSM do o:m(0, 0, -3 * q[2], 6 * q[1], 1.8, 6 * q[2], DWJ) o:m(0, -.6, -2.6 * q[2], 5.2 * q[1], 1.4, 5.2 * q[2], PAP) end
	for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 2.9, -.8, sin(a) * 2.9 - .3, .7, .8, .7, ZL) end
	o:m(6, 0, -.7, 9, 1.2, 1.5, DW) o:m(6, -.7, -.4, 8.6, .4, .9, INK) o:m(11.4, 0, -1.2, 2.6, 1.3, 2.5, DWC) for q = -1, 1, 2 do for i = 0, 1 do o:m(10.8 + i * 1.3, -.2, q * 1.6 - .3, .6, .6, .7, ZL) end end
	for i = -1, 1 do o:m(4.6, -1.3 - (drga and abs(i) * .1 or 0), i * .5 + (drga and (i % 2) * .4 or 0), 11, .25, .25, STJ) end o:m(-1.4, -1.5, -1, .7, .6, 2, DWC)
end
W.banjo_ = banjo

-- ---------- kojot ----------
local function kapelusz(h, z, b)
	local c = h:at(0, .12, z, b or 0, 1, -12) local k, kj = PAL.p3krem, PAL.p3afisz
	c:m(0, 0, 0, 10.4, 6, .8, k) c:m(0, 0, 0, 7, 8.6, .8, k) for q = -1, 1, 2 do c:m(q * 5.2, 0, .4, 1.1, 5.4, 1.5, kj) end
	c:m(0, .3, .8, 5.8, 5, 1.1, CZ) c:m(0, .3, 1.9, 5.4, 4.6, 1.7, k) for q = -1, 1, 2 do c:m(q * 1.6, .3, 3.5, 2.1, 4, .8, kj) end c:m(2, -2.5, .8, 1.3, .5, 1.1, ZL)
end
-- p: us = pysk 0..1.4, oc = 0 zwykłe, 1 zamknięte, 2 krzyżyki, 3 wielkie, uch = położenie uszu, sad = osmalony
local function glowa(h, p)
	local us, oc = p.us or 0, p.oc or 0
	local k, kc, kj = KO, KOC, KOJ if p.sad then k, kc, kj = PAL.p3kop, INK, PAL.p3kopj end
	h:m(0, 0, 0, 6, 5.6, 5.4, k) h:m(0, -.2, .6, 7, 4.6, 3.6, k) for q = -1, 1, 2 do h:m(q * 3.4, .4, -.6, 1.4, 3.4, 3.2, kj) h:m(q * 3.6, .8, -1.6, 1, 2, 1.4, kj) end
	-- długi pysk z wielkim nosem
	local g = h:at(0, -.26, .16, 0, 1, us * 12) g:m(0, -2.6, .2, 3.4, 5.4, 1.9, k) g:m(0, -2.4, .1, 3.8, 4.6, 1, kj) g:m(0, -5.6, 1, 2, 1.6, 1.7, INK) g:m(-.4, -6.3, 2, .6, .4, .4, PAP)
	local d = h:at(0, -.26, .14, 0, 1, -us * 26) d:m(0, -2.2, -1.1, 2.8, 4.6, 1.2, kj) if us > 0 then d:m(0, -2.4, 0, 2.2, 4, .4, CZ) d:m(0, -4, .1, 1.6, 1.6, .5, PAL.roz) end
	for q = -1, 1, 2 do g:m(q * 1.4, -4.4, -.5, .6, .6, .8, PAP)
		if oc == 2 then for e = -1, 1, 2 do h:at(q * .15, -.3, .42, 0, 1, 0, e * 45):m(0, 0, -1.2, .6, .5, 2.4, p.sad and PAP or INK) end
		elseif oc == 1 then h:m(q * 1.5, -3, 3.9, 2, .5, .6, INK)
		else local w = oc == 3 and 2.6 or 2 h:m(q * 1.5, -2.9, 3.1, w, .5, w, PAP) h:m(q * 1.2 + (p.pat or 0), -3.2, 3.4, .9, .4, oc == 3 and .9 or 1.3, INK) if oc == 0 then h:m(q * 1.5, -3.2, 4.4, 2.2, .5, .8, kc) end end
		h:at(q * .16, -.3, .56, 0, 1, 0, -q * (p.brw or 10)):m(0, 0, 0, 2.4, .8, .8, kc)
		-- uszy
		local u = h:at(q * .24, .06, .46, q * 10, 1, p.uch or 0, q * (p.ub or 18)) u:m(0, 0, 0, 2.8, 1.4, 4, k) u:m(0, 0, 3.8, 2, 1.2, 2, k) u:m(0, 0, 5.6, 1.1, 1, 1.4, kc) u:m(0, -.6, .8, 1.5, .4, 3.4, PAL.roz)
	end
	if not p.bezk then kapelusz(h, (p.kz or 0) + .54, p.kb) end
end
local function reka(t, q, a, b, f, k, kc) local r = t:at(q * .38, -.02, .74, 0, 1, -a, -q * b) r:m(0, 0, -3.6, 2.2, 2.2, 4, k) r:m(0, 0, -7, 1.9, 1.9, 3.8, k) r:m(0, 0, -8.6, 2.7, 2.6, 2, kc) if f then f(r:at(0, 0, -.8)) end end
-- p: t, b = pochył, n = krok, rl, rp = ręce, h = głowa, ban = gdzie banjo: 0 na brzuchu, 1 na plecach, false = brak
local function kojot(o, p)
	local s = p.t0 and o:at(0, 0, p.z0 or 0, 0, 1, p.t0, p.b0 or 0) or o
	s = s:at(0, 0, (p.z or 0) * .1)
	local n, k, kc = p.n or { 0, 0 }, p.sad and PAL.p3kop or KO, p.sad and INK or KOC
	for q = -1, 1, 2 do local e = q < 0 and n[1] or n[2] local u = max(0, e)
		local g = s:at(q * .19, 0, .56, 0, 1, -e * 40 - (p.kuc or 0), -q * (p.roz or 4)) g:m(0, .1, -2.8, 2.4, 2.6, 3.2, k) local d = g:at(0, 0, -.26, 0, 1, u * 34 + (p.kuc or 0) * .9) d:m(0, .2, -2.6, 1.8, 1.8, 2.8, k) d:m(0, -.9, -3.1, 2.4, 4, 1.2, kc) d:m(0, -2.6, -3, 2, .8, .7, KOJ) end
	local t = s:at(0, 0, .5, 0, 1, p.t or 0, p.b or 0)
	kr(t, 0, .1, -.6, 4.8, 2.4, k) t:m(0, 0, 1.6, 4.6, 3.8, 3, k) kr(t, 0, 0, 4.2, 6, 3.4, k) t:m(0, -2, 1.4, 2.8, 1.2, 5.6, KOJ)
	for q = -1, 1, 2 do t:m(q * 2.1, -.2, 2, 1.7, 5.6, 5.4, p.sad and PAL.p3kopc or TU) t:m(q * 1.5, -2.8, 2.2, .5, .5, 4.8, ZL) end t:m(0, 2.6, 2, 5, .8, 5.4, p.sad and PAL.p3kopc or TU) t:m(0, 0, .8, 5.4, 4.8, 1, DWC) t:m(0, -2.5, .6, 1.6, .5, 1.4, ZL)
	kr(t, 0, 0, 7.2, 4.8, 1.2, CZ) t:m(0, -2.4, 5.6, 2.2, .8, 2, CZ) for q = -1, 1 do t:m(q * 1.2, -2.6, 7.3, .5, .4, .5, PAP) end
	-- puszysty ogon
	local e = t:at(0, .22, .1, 0, 1, 52 + (p.og or 0), p.ob or 0) e:m(0, 0, -3, 1.4, 1.4, 3.2, k) kr(e, 0, 0, -6.4, 3.2, 3.8, k) kr(e, 0, 0, -8.6, 2.6, 2.4, KOJ)
	if p.ban == 0 then banjo(t:at(-.06, -.4, .3, 0, .74, 0, -22), p.dr) elseif p.ban == 1 then banjo(t:at(-.1, .42, .3, 180, .74, 0, -50)) end
	local a, b = p.rl or { 14, 12 }, p.rp or { 14, 12 }
	reka(t, -1, a[1], a[2], p.fl, k, kc) reka(t, 1, b[1], b[2], p.fp, k, kc)
	local h = p.h or { 0, 0, 0 }
	glowa(t:at(0, -.1, .86, h[1], 1, h[2], h[3]), p)
	-- tabliczka trzymana nad głową
	if p.tab then s:m(-4.4, -1.4, 13, 1, 1, 8, DWJ) s:m(0, -2, 19.6, 17, 1, 7, CZ) s:m(0, -2.5, 20.1, 16, .5, 6, PAP) for _, q in { { -6.9, 24.6, 0.95 }, { -5.0, 24.6, 0.95 }, { -6.9, 23.65, 0.95 }, { -5.0, 23.65, 0.95 }, { -5.95, 22.7, 2.85 }, { -6.9, 21.75, 0.95 }, { -5.0, 21.75, 0.95 }, { -6.9, 20.8, 0.95 }, { -5.0, 20.8, 0.95 }, { -2.35, 24.6, 2.85 }, { -3.3, 23.65, 0.95 }, { -2.83, 22.7, 1.9 }, { -3.3, 21.75, 0.95 }, { -2.35, 20.8, 2.85 }, { 0.3, 24.6, 0.95 }, { 0.3, 23.65, 0.95 }, { 0.3, 22.7, 0.95 }, { 0.3, 21.75, 0.95 }, { 1.25, 20.8, 2.85 }, { 4.85, 24.6, 2.85 }, { 3.9, 23.65, 0.95 }, { 5.8, 23.65, 0.95 }, { 4.85, 22.7, 2.85 }, { 3.9, 21.75, 0.95 }, { 3.9, 20.8, 0.95 } } do s:m(q[1], -2.9, q[2] - .6, q[3], .3, 1, INK) end s:m(7.5, -2.9, 22.1, 1, .3, 2.9, CZ) s:m(7.5, -2.9, 20.2, 1, .3, 1, CZ) end
	return s, t
end
W.kojot = kojot
local POZA = {}
function POZA.stoi(f) local e = sin(f * pi / 2) return { b = e * 2.5, t = 6, ban = 0, dr = f % 2 == 1, rl = { 52 + e * 8, -26 }, rp = { 58, 12 + e * 4 }, h = { e * 6, 0, -e * 5 }, pat = f == 3 and .4 or 0, oc = f == 4 and 1 or 0, ob = e * 16, ub = 18 + e * 4 } end
function POZA.idzie(f) local e = sin(f * pi / 4) return { n = { e, -e }, z = abs(e) * 1.4, t = 16, b = e * 3, ban = 1, rl = { 20 + e * 44, 10 }, rp = { 20 - e * 44, 10 }, h = { 0, -8, 0 }, og = 14, ob = e * 20, uch = 18 } end
-- struna: 0 ręka w górze, 1 szarpnięcie, 2 skręca się po szarpnięciu
function POZA.struna(f) return f == 0 and { t = -8, b = -8, ban = 0, rl = { 60, -26 }, rp = { 172, 6 }, h = { 0, -10, 8 }, brw = 18, us = .3, oc = 0 } or f == 1 and { t = 20, b = 8, n = { .4, -.4 }, ban = 0, dr = true, rl = { 60, -26 }, rp = { 34, -14 }, h = { 0, -6, -8 }, brw = 18, us = .8, oc = 1 } or { t = 12, b = 4, ban = 0, dr = true, rl = { 60, -26 }, rp = { 20, 60 }, h = { 14, -8, 0 }, brw = -10, us = .3 } end
-- jodłuje: 0 nabiera powietrza, 1-2 woła z ręką przy pysku, 3 słucha z łapą przy uchu
function POZA.jodluje(f)
	if f == 0 then return { t = -14, ban = 1, rl = { -20, 50 }, rp = { -20, 50 }, h = { 0, -16, 0 }, oc = 1, brw = -12, ub = 30 } end
	if f == 3 then return { t = 10, b = 10, ban = 1, rl = { 14, 16 }, rp = { 146, 0 }, h = { -24, 0, 12 }, oc = 3, pat = .5, brw = -14, ub = -8 } end
	local e = f - 1 return { t = -8 + e * 3, z = e * .5, ban = 1, rl = { 126, -20 + e * 6 }, rp = { 126, -20 + e * 6 }, h = { 0, -34, e * 6 - 3 }, us = 1.2, oc = 1, brw = -18, ub = 26 + e * 10, uch = 14, ob = e * 20 }
end
-- proca: 0 naciąga gumkę ze skrzynią, 1 puszcza
local function skrz(o, k) o:m(0, 0, -3 * k, 7 * k, 7 * k, 6.4 * k, CZ) o:m(0, 0, 2.6 * k, 7.4 * k, 7.4 * k, .9 * k, DWJ) o:m(0, 0, -3.2 * k, 7.4 * k, 7.4 * k, .9 * k, DWJ) o:m(0, -3.6 * k, -1.4 * k, 5.6 * k, .5, 2.8 * k, PAP) for i = -1, 1 do o:m(i * 1.7 * k, -4 * k, -.7 * k, 1 * k, .4, 1.4 * k, INK) end o:m(1 * k, .6 * k, 3.4 * k, .5 * k, .5 * k, 1.6 * k, PAP) o:m(1 * k, .6 * k, 4.8 * k, 1 * k, 1 * k, 1 * k, PAL.ogienj) end
function POZA.proca(f) return f == 0 and { t = -16, b = 4, n = { .5, -.5 }, ban = 1, rl = { 88, 8 }, rp = { 150, 26 }, h = { 0, 4, 0 }, brw = 18, us = .4, fl = function(c) c:m(0, 0, -1.4, 1, 1, 3, DWC) for q = -1, 1, 2 do c:m(q * 1.2, 0, -3.6, .9, .9, 2.6, DWC) end end, fp = function(c) skrz(c:at(0, .1, -.3, 0, 1, 180), .8) end } or { t = 24, n = { .8, -.6 }, ban = 1, rl = { 88, 8 }, rp = { 80, -10 }, h = { 0, -12, 0 }, brw = 18, us = 1, fl = function(c) c:m(0, 0, -1.4, 1, 1, 3, DWC) for q = -1, 1, 2 do c:m(q * 1.2, 0, -3.6, .9, .9, 2.6, DWC) end end } end
-- osmalony po wybuchu: stoi sztywno i mruga
function POZA.osmal(f) local e = f % 2 return { sad = true, t = e * 4 - 2, b = sin(f * pi / 2) * 5, ban = false, rl = { 6, 34 }, rp = { 6, 34 }, h = { 0, 6, sin(f * pi / 2) * 8 }, oc = f < 2 and 3 or 1, brw = -20, bezk = true, ub = 42, uch = 30, us = .2, ob = e * 10 } end
-- pędzi na dwóch łapach pochylony w przód, nogi jak koło
function POZA.pedzi(f) local e, u = sin(f * pi / 2), cos(f * pi / 2) return { t = 38, z = abs(u) * 1.6, n = { e * 1.7, -e * 1.7 }, ban = 1, rl = { -70 + e * 10, 26 }, rp = { -70 - e * 10, 26 }, h = { 0, -34, 0 }, brw = 18, us = .7, uch = 50, og = 30, ob = e * 10 } end
-- maluje: macha pędzlem
function POZA.maluje(f) local e = f % 2 return { t = 6, b = e * 10 - 5, ban = 1, rl = { 24, 24 }, rp = { 120 + e * 40, -20 + e * 40 }, h = { 0, -6, 0 }, us = .3, brw = -6, fl = function(c) kr(c, 0, 0, -3, 3, 2.6, STJ) kr(c, 0, 0, -.6, 2.4, .4, INK) end, fp = function(c) c:m(0, 0, -3.4, .8, .8, 4, DWJ) c:m(0, 0, -4.8, 2.6, 1.2, 1.8, INK) end } end
-- rozpłaszczony na skale: widać plecy, ręce i nogi na boki; 1 zsuwa się
function POZA.plask(f) return { t = -4, z = f == 0 and 7 or 1, roz = 40, ban = false, rl = { 90, 86 }, rp = { 90, 86 }, h = { 0, -10, 0 }, oc = 2, brw = -20, ub = 60, bezk = f == 0, ob = 30, og = 20 } end
function POZA.oglusz(f) local e = sin(f * pi / 2) return { t = 8, b = e * 9, ban = 1, rl = { 6, 8 }, rp = { 6, 8 }, h = { e * 20, 10, e * 14 }, us = .5, oc = 2, brw = -18, kb = 14, ub = 34, uch = 24 } end
-- solo: na kolanach, banjo pionowo, głowa w tył
function POZA.solo(f) local e = sin(f * pi / 2) return { t = -16 + e * 5, b = e * 5, z = -2.6, kuc = 62, roz = 14, ban = 0, dr = true, rl = { 60, -28 }, rp = { 46 + (f % 2) * 24, -6 }, h = { e * 14, -18, 0 }, us = 1, oc = 1, brw = -18, ub = 30 + e * 10, ob = e * 26 } end
function POZA.ryczy(f) local e = f % 2 return { t = -12, z = .5, ban = 1, rl = { 120 + e * 14, 40 }, rp = { 120 + e * 14, 40 }, h = { 0, -36, 0 }, us = 1.4, oc = 1, brw = 16, ub = 30 + e * 10, uch = 10, ob = e * 20 } end
-- wisi w powietrzu nad dziurą: 0 jeszcze nie wie, 1 patrzy w dół, 2 podnosi tabliczkę
function POZA.wisi(f) return { z = 6 + (f == 2 and 1 or 0), n = f == 0 and { .6, -.6 } or { .2, -.2 }, t = f == 1 and 14 or 0, ban = 1, rl = { f == 2 and 150 or 20, 20 }, rp = { 20, 30 }, h = { 0, f == 1 and 30 or 0, 0 }, oc = 3, brw = -22, ub = f == 0 and 18 or -10, us = f == 1 and .5 or 0, tab = f == 2 } end
function W.cal(rot, an, f) local o = R.model(rot, W.K) kojot(o, POZA[an](f)) return R.duszek(o, { prog = .5, hatch = true }) end

-- ---------- rzeczy z walki ----------
-- skała z namalowanym tunelem: f 0..2 wyrasta z ziemi, 3 cała, 4 świeża farba ścieka
function W.tunel(rot, f)
	local o = R.model(rot, 2.3) local h = ({ .3, .7, 1.08, 1, 1 })[f + 1]
	local function b(x, y, z, w, d, e, k) o:m(x, y, z * h, w, d, e * h, k) end
	b(0, .6, 0, 15, 4, 5, PAL.p3skala) b(-.4, .8, 5, 13.4, 3.6, 4.4, PAL.p3skalaj) b(.3, .7, 9.2, 13.8, 3.4, 1.3, PAL.p3krem) b(0, .9, 10.4, 11.4, 3, 3.4, PAL.p3skala) b(.8, 1, 13.6, 7.4, 2.6, 1.6, PAL.p3skalaj)
	-- farba: czarny łuk, biały brzeg, droga z przerywaną linią
	b(0, -1.6, 0, 9.4, .5, 7.2, PAP) b(0, -1.6, 7.2, 7.4, .5, 1.6, PAP) b(0, -1.6, 8.8, 4.4, .5, 1, PAP) b(0, -1.9, 0, 8, .5, 7, INK) b(0, -1.9, 7, 6, .5, 1.4, INK) b(0, -1.9, 8.4, 3, .5, .8, INK)
	b(0, -2.2, 0, 4.4, .3, 1.4, PAL.p3fioj) b(0, -2.2, 1.4, 2.8, .3, 1.4, PAL.p3fioj) b(0, -2.2, 2.8, 1.4, .3, 1.2, PAL.p3fioj) b(0, -2.5, .3, .7, .2, .8, PAP) b(0, -2.5, 1.7, .5, .2, .7, PAP)
	if f == 4 then for _, q in { { -4, 3 }, { -1.6, 2 }, { 2.4, 3.6 }, { 4.2, 1.8 } } do b(q[1], -2, 8 - q[2] - abs(q[1]) * .5, .9, .4, q[2], INK) end end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- skrzynia ACME z lontem; f 0..3 podskakuje
function W.acme(f) local o = R.model(30 + f * 20, 1.8) skrz(o:at(0, 0, .34, 0, 1, f % 2 * 6, (f - 1.5) * 5), 1.15) return R.duszek(o, { prog = .6 }) end
function W.gumka() local o = R.model(45, 1.6) kr(o, 0, 0, 0, 2.2, 1.6, CZJ) return R.duszek(o, { prog = .8, cien = false }) end
-- gramofon: skrzynka, korba, wielka tuba; f 0..1 gra
function W.gramofon(rot, f)
	local o = R.model(rot, 1.9) o:m(0, 0, 0, 8, 8, 4.4, DW) o:m(0, 0, 4.2, 8.6, 8.6, .8, DWJ) kr(o, 0, 0, 5, 6.6, .6, INK) kr(o, 0, 0, 5.6, 2.4, .3, CZ) o:m(4.8, 0, 2, 1.8, .6, .6, STJ) o:m(5.6, 0, 1, .6, .6, 1.6, STJ)
	local t = o:at(0, .3, .56, 0, f == 1 and 1.12 or 1, 34) for i, q in { { 1.4, 2.4, ZLC }, { 2.2, 2, ZL }, { 4, 1.6, ZL }, { 6.4, 1.4, ZL }, { 9, 1.2, ZLC }, { 11, .8, ZL } } do kr(t, 0, 0, (i - 1) * 1.7, q[1], q[2], q[3]) end kr(t, 0, 0, 9, 8, .6, INK)
	return R.duszek(o, { prog = .55 })
end
-- czarna dziura na ziemi, płaska; f 0..2 rośnie
function W.dziura(f) local o = R.model(0, 2.4) local r = ({ 5, 9, 12 })[f + 1] kr(o, 0, 0, 0, r + 1.6, .2, PAL.p3fio) kr(o, 0, 0, .2, r, .2, INK) return R.duszek(o, { prog = .9, cien = false }) end
-- kowadło spadające na koniec
function W.kowadlo() local o = R.model(20, 2.2) o:m(0, 0, 0, 6, 4.4, 1.6, ST) o:m(0, 0, 1.6, 3.4, 3, 2.4, ST) o:m(0, 0, 4, 9, 4.6, 2.8, STJ) o:m(-5.4, 0, 4.8, 3, 2.8, 1.8, STJ) o:m(0, -2.4, 4.6, 4, .4, 1.4, INK) return R.duszek(o, { prog = .55 }) end
-- biała flaga wystająca z dziury
function W.flaga(f) local o = R.model(45, 2.4) local e = f % 2 kr(o, 0, 0, 0, 13, .2, INK) local r = o:at(0, 0, 0, 0, 1, 0, e * 14 - 7) r:m(0, 0, 0, 2.2, 2.2, 4, KO) r:m(0, 0, 3.6, 2.8, 2.8, 2, KOC) r:m(0, 0, 4, .8, .8, 9, DWJ) r:m(3.2, 0, 8.6 + e * .4, 6, .6, 4, PAP) return R.duszek(o, { prog = .55, cien = false }) end

-- ---------- pociski i znaczniki ----------
local PO = W.POC
function PO.p3znak2() local o = R.model(0, 1) o:m(0, 0, 0, 1, 1, .4, PAL.p3scc) return R.duszek(o, { cien = false }) end
-- nuty: n0 ósemka, n1 dwie złączone, n2 złota
local function nuta(f, k, kj, dw)
	local o = R.model(45, 1.9) local e = f % 2 * .5
	kr(o, -1.6, 0, 1 + e, 3.6, 2.4, k) o:m(-2, -1.6, 2.4 + e, 1, .4, .7, kj) o:m(0, 0, 2 + e, .9, .9, 7, k)
	if dw then kr(o, 4, 0, 1.6 + e, 3.6, 2.4, k) o:m(5.6, 0, 2.6 + e, .9, .9, 7, k) o:m(2.8, 0, 8.6 + e, 6.4, 1, 1.6, k) else o:m(1.3, 0, 7.4 + e, 2.2, .9, 1.6, k) o:m(2.4, 0, 5.8 + e, 1, .9, 2, k) end
	return R.duszek(o, { prog = .6 })
end
function PO.p3nuta0(f) return nuta(f, IN, PAP) end
function PO.p3nuta1(f) return nuta(f, CZ, PAP, true) end
function PO.p3dym2(f) local o = R.model(0, 2) kr(o, 0, 0, 0, 4 + f, 3 + f, PAL.p3kopj) kr(o, 1.4, 0, 1.6, 3 + f, 3, PAL.p3kop) return R.duszek(o, { prog = .8, cien = false }) end

-- ---------- JACKALOPE: zając z porożem, w chustce rozbójnika ----------
-- f 0-3 kica, 4 tupie nogą, 5-6 susy, 7 poroże wbite w ziemię, 8 szarpie się
function W.rogacz(rot, f)
	local o = R.model(rot, 1.9) local s = o
	local k, kj, kc = PAL.p3surc, PAL.p3surj, PAL.p3kojc
	local z = ({ 0, 2.4, 3.6, 1.4, 0, 3, 1.4, 0, 0 })[f + 1] local t = ({ 0, -14, 6, 12, -6, -12, 14, 64, 56 })[f + 1]
	s = o:at(0, 0, z * .1) local b = s:at(0, .1, .3, 0, 1, t)
	kr(b, 0, .6, -1, 5, 4.6, k) b:m(0, -.6, 2, 4, 4, 3.4, k) b:m(0, -2.2, .2, 2.6, 1, 3.4, kj) kr(b, 0, 3.4, .4, 2.6, 2.4, kj)
	for q = -1, 1, 2 do local e = f == 4 and q > 0 and 1 or 0 b:m(q * 2.2, .8 + ((f == 1 or f == 5) and 2.4 or 0), -2.6 + e * 1.6, 1.8, 4.8, 1.8, k) b:m(q * 1.4, -2.2, -1.4, 1.2, 1.4, 2.6, k) end
	kr(b, 0, -.6, 4.4, 4.4, 1, CZ)
	local h = b:at(0, -.12, .54, 0, 1, f >= 7 and 34 or -t * .7) kr(h, 0, 0, 0, 4.8, 4, k) h:m(0, -2.2, .3, 2.6, 1.4, 1.8, kj) h:m(0, -3, 1.4, .9, .5, .7, PAL.roz) h:m(0, -2.9, -.2, 1.4, .4, .8, PAP) h:m(0, -1.8, 1, 5, 2.6, 1.1, CZ)
	for q = -1, 1, 2 do h:m(q * 1.2, -2.3, 2.3, 1, .4, f >= 7 and .4 or 1.2, INK) h:at(q * .12, -.24, .37, 0, 1, 0, q * 16):m(0, 0, 0, 1.6, .5, .5, kc)
		local u = h:at(q * .1, .1, .36, 0, 1, f == 5 and 50 or 22, q * 8) u:m(0, 0, 0, 1.6, 1, 5.4, k) u:m(0, -.5, .6, .8, .3, 4, PAL.roz)
		-- poroże
		local r = h:at(q * .16, -.06, .36, 0, 1, -14, q * 30) r:m(0, 0, 0, 1.1, 1.1, 4.6, PAL.p3rogj) r:m(q * 1, 0, 2, 2, .9, .9, PAL.p3rogj) r:m(q * 1.8, 0, 2.4, .9, .9, 2.2, PAL.p3rogj) r:m(-q * .8, 0, 3.6, 1.6, .9, .9, PAL.p3rogj) r:m(-q * 1.3, 0, 4, .8, .8, 1.8, PAL.p3rogj) r:m(0, 0, 4.4, .8, .8, 1.6, KOJ) end
	return R.duszek(o, { prog = .55 })
end
-- zgubiony kamerton: rzecz z zadania
function W.kamerton(f) local o = R.model(30, 1.9) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] kr(o, 0, 0, 0, 9, .6, PAL.p3skalac) local b = o:at(0, 0, .1 + z * .05, 0, 1, 0, 14) b:m(0, 0, 0, 1.2, 1.2, 4, STJ) b:m(0, 0, 3.8, 5, 1.2, 1.2, STJ) for q = -1, 1, 2 do b:m(q * 2, 0, 4.8, 1.2, 1.2, 7, STJ) b:m(q * 2, -.7, 5.4, .4, .3, 5.6, PAP) end kr(b, 0, 0, -.4, 1.8, 1, ZL) return R.duszek(o, { prog = .6 }) end
return W
