--!native
--!optimize 2
-- Wygląd HAGGLEBEARDA: gruby baran, kupiec dywanów. Turban z klejnotem, zakręcone rogi, granatowa broda w loki do kolan, haftowana kamizelka, bufiaste spodnie i trzepaczka do dywanów, a na plecach zawsze trzy rolki na zapas.
-- Tu są też: poduszki, rolka i fałda dywanu, oferty z ceną w sercach, loki-sprężyny i CARPET MOTH (zwykły potwór).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = { POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZLC = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc
local TW, TWJ = PAL.p2twarz, PAL.p2twarzj
local WE, WEC = PAL.p2wel, PAL.p2welc
local BR, BRJ, BRC = PAL.p2brod, PAL.p2brodj, PAL.p2brodc
local RG, RGC = PAL.p2rog, PAL.p2rogc
local FI, TU, TUJ, IN, CZ = PAL.ppurpura, PAL.pturkus, PAL.pturkusj, PAL.pindygo, PAL.czer
W.K = 2.65
local OSM = { { 1, .5 }, { .5, 1 }, { .8, .8 } }
local function kr(o, x, y, z, r, h, k) for _, q in OSM do o:m(x, y, z, r * q[1], r * q[2], h, k) end end
-- trzy barwy każdego dywanu: brzeg, środek, wzór
W.WZD = { { FI, IN, ZL }, { CZ, PAP, TU }, { TU, FI, ZL }, { IN, CZ, PAP } }
-- zwinięty dywan wzdłuż x, środek na osi
local function rolka(o, dl, r, w, z)
	local n = 5
	for i = 0, n - 1 do local x = (i - (n - 1) / 2) * dl / n local k = i % 4 == 0 and w[1] or i % 2 == 1 and w[3] or w[2] o:m(x, 0, (z or 0) - r * .5, dl / n + .1, r, r * .62 + r * .19, k) o:m(x, 0, (z or 0) - r * .4, dl / n + .1, r * .8, r * .8, k) o:m(x, 0, (z or 0) - r * .28, dl / n + .1, r * 1.02, r * .56, k) end
	for q = -1, 1, 2 do o:m(q * (dl * .5 + .1), 0, (z or 0) - r * .34, .6, r * .74, r * .68, PAP) o:m(q * (dl * .5 + .4), 0, (z or 0) - r * .16, .5, r * .3, r * .32, w[1]) end
end
W.rolka = rolka
-- trzepaczka z wikliny; idzie w górę osi
local function trzep(c)
	c:m(0, 0, -3, 1.3, 1.3, 10, PAL.pien) c:m(0, 0, -3, 1.7, 1.7, 2.6, CZ) c:m(0, 0, 6.4, 1.6, 1.6, 1.2, ZL)
	for i = 0, 11 do local a = i * pi / 6 c:m(sin(a) * 4.4, 0, 12 - cos(a) * 5 - .8, 1.7, 1.2, 1.7, i % 2 == 0 and PAL.skora or PAL.skoraj) end
	for q = -1, 1, 2 do local d = c:at(0, 0, 1.2, 0, 1, 0, q * 42) d:m(0, 0, -4.6, 1, 1, 9.2, PAL.skora) end c:m(0, 0, 7.6, 1, 1, 9, PAL.skoraj)
end

-- ---------- części kupca ----------
local function glowa(h, p)
	local us, oc, f = p.us or 0, p.oc or 0, p.f or 0
	h:m(0, .2, 0, 6.4, 6.4, 6.6, TW) h:m(0, .8, .4, 8, 5.4, 5.4, WE) h:m(0, -4, .4, 4.4, 3.2, 3.2, TW) h:m(0, -5.4, 1.4, 3.8, 1.2, 2.2, TWJ) for q = -1, 1, 2 do h:m(q * .9, -6.1, 2.2, .8, .3, .8, INK) end
	if us > 0 then h:m(0, -5.2, .3 - us * 1.8, 3.4, 1.8, us * 1.8 + .3, INK) h:m(.8, -6, .1, .9, .5, .8, ZL) h:m(-.6, -6, .1, .9, .5, .7, PAP) end
	for q = -1, 1, 2 do
		if oc == 2 then for e = -1, 1, 2 do h:at(q * .17, -.32, .44, 0, 1, 0, e * 45):m(0, 0, -1.3, .6, .5, 2.6, INK) end
		elseif oc == 1 then h:m(q * 1.7, -3.2, 4, 2, .5, .7, INK) h:m(q * 1.7, -3.2, 4.6, 2.2, .5, .5, TWJ)
		else h:m(q * 1.7, -3.1, 3.3, 2, .5, 2.1, PAP) h:m(q * 1.7 + (p.pat or 0), -3.4, 3.5, 1, .4, oc == 3 and 1 or 1.3, INK) if oc == 0 then h:m(q * 1.7, -3.4, 4.6, 2.3, .6, .9, TWJ) end end
		h:at(q * .17, -.36, .58, 0, 1, 0, q * (p.brw or -14)):m(0, 0, 0, 2.8, .8, 1, BR)
		-- wąs podkręcony w ślimak
		h:m(q * 1.9, -6.2, .9, 3, 1.2, 1.3, BR) h:m(q * 3.7, -6.1, 1.4, 1.5, 1.2, 1.8, BRJ) h:m(q * 3.2, -6.2, 2.9, 1.4, 1, 1, BR)
		-- rogi: spirala po bokach głowy
		for i = 0, 9 do local a, r = -1.9 + i * .72, 4.4 - i * .32 local s = 3 - i * .16 h:m(q * (4.4 + i * .16), 1.4 - cos(a) * r, 4.2 - sin(a) * r - s * .5 + .6, s * .9, s, s, i % 2 == 0 and RG or RGC) end
		h:m(q * 5.4, -.4, 1.2, 1, 2.2, 1.4, WEC)
	end
	-- broda: pięć rzędów loków, każdy zakończony złotym pierścieniem
	local bb = h:at(0, -.4, .06, 0, 1, p.br or -4, p.bb or 0)
	for i = -2, 2 do local n = 6 - abs(i) for j = 0, n - 1 do local e = sin(j * 1.9 + i + f * 1.57) * .35 kr(bb, i * 1.75 + e, -1.3 - (2 - abs(i)) * .3, -2.1 * (p.bd or 1) * j - 1.7, 2.7 - j * .12, 1.9 * (p.bd or 1), (i + j) % 2 == 0 and BR or BRJ) end bb:m(i * 1.75, -1.4 - (2 - abs(i)) * .3, -2.1 * (p.bd or 1) * n - .8, 1.6, 1.6, 1.1, ZL) end
	-- turban: zwoje na przemian, klejnot, pióro i metka z ceną
	if p.tur ~= false then
		local t = p.tb and h:at(p.tb * .16, .1, .62, 0, 1, 6, p.tb * 16) or h:at(0, .1, .62, 0, 1, -8)
		kr(t, 0, .4, 0, 8.4, 1.7, PAP) kr(t, 0, .4, 1.5, 9.8, 1.9, TU) kr(t, 0, .4, 3.2, 9.2, 1.8, PAP) kr(t, 0, .4, 4.7, 7.4, 1.7, TU) kr(t, 0, .4, 6.1, 4.6, 1.4, PAP) kr(t, 0, .4, 7.3, 2.2, 1.2, ZL)
		t:m(0, -4.8, 1.4, 3, 1, 2.8, ZL) t:m(0, -5.4, 2, 1.6, .5, 1.6, CZ)
		local q = t:at(0, -.46, .42, 0, 1, 6) for i = 0, 3 do q:m(0, 0, i * 1.7, 2.2 - i * .3, .8, 1.8, i % 2 == 0 and TUJ or PAL.p2lotos) end
		t:m(5.6, -1.6, -2.4, .4, .4, 3, INK) t:m(5.8, -1.8, -5.2, .7, 2.8, 3, PAP) t:m(6.2, -1.8, -4.3, .3, 1.6, .7, CZ) t:m(6.2, -1.8, -3.1, .3, 1, .6, CZ)
	end
end
local function reka(t, q, a, b, f) local r = t:at(q * .5, -.04, .74, 0, 1, -a, -q * b) kr(r, 0, 0, -3.6, 4.4, 4.2, WE) r:m(0, 0, -6.6, 2.6, 2.6, 3.4, TW) r:m(0, 0, -5, 3, 3, .9, ZL) r:m(0, 0, -8.4, 3, 3, 2.2, TWJ) if f then f(r:at(0, 0, -.76)) end return r end
-- cały kupiec. p: z, t, b = pochył, n = { noga l, noga p } krok, rl, rp = ręce { w przód, w bok }, h = { obrót, w przód, w bok }, trz = trzepaczka w prawej (true) albo "l" w obu, tob = rolki na plecach
local function kupiec(o, p)
	local s = p.t0 and o:at(0, 0, 0, 0, 1, p.t0, p.b0 or 0) or o
	s = s:at(0, 0, (p.z or 0) * .1)
	local n = p.n or { 0, 0 }
	for q = -1, 1, 2 do local e = q < 0 and n[1] or n[2] local u = max(0, e) * 1.4
		s:m(q * 2.9, -1 - e * 2.4, u, 3.4, 5.8, 1.9, CZ) s:m(q * 2.9, -4.2 - e * 2.4, 1 + u, 2, 1.8, 1.8, CZ) s:m(q * 2.9, -4.9 - e * 2.4, 2.4 + u, 1.3, 1.3, 1.2, ZL)
		kr(s, q * 2.8, -e * 1.4, 1.7 + u * .6, 4, 1, ZL) kr(s, q * 2.8, -e, 2.5 + u * .4, 5.6, 3.6, TU) end
	local t = s:at(0, 0, .58, 0, 1, p.t or 0, p.b or 0)
	kr(t, 0, 0, -.6, 10.4, 1.8, TU) kr(t, 0, 0, .8, 10.8, 1.7, CZ) for i = 0, 7 do local a = i * .785 t:m(cos(a) * 5.1, sin(a) * 5.1, 1.1, 1.3, 1.3, 1, ZL) end
	kr(t, 0, 0, 2.2, 10.4, 3.6, WE) kr(t, 0, 0, 5.6, 9, 3, WE)
	for q = -1, 1, 2 do t:m(q * 4.2, -.2, 2.2, 3.6, 9.8, 6.2, FI) t:m(q * 2.7, -4.9, 2.3, .9, .9, 6, ZL) t:m(q * 4.4, -4.9, 4, 1.4, .6, 1.6, ZL) t:m(q * 6, 0, 4, .4, 2.4, 2.4, ZL) t:m(q * 6.1, 0, 4.6, .5, 1.2, 1.2, CZ) end t:m(0, 4.8, 2.2, 9, 1.2, 6.2, FI) kr(t, 0, 0, 8.2, 7.4, 1.4, WEC)
	if p.tob ~= false then
		for i, q in { { 6.8, 2.6, 1 }, { 6.8, 6.2, 2 }, { 9.6, 4.2, 3 } } do rolka(t:at(0, q[1] * .1, q[2] * .1), 15 - i, 3.6, W.WZD[q[3]]) end
		for q = -1, 1, 2 do t:m(q * 3.4, 8, .4, 1, 7, .8, PAL.skora) t:m(q * 3.4, 8.2, 8, 1, 6, .8, PAL.skora) t:m(q * 3.4, 11.6, .6, 1, .8, 8, PAL.skora) end
	end
	local a, b = p.rl or { 14, 16 }, p.rp or { 14, 16 }
	reka(t, -1, a[1], a[2], p.fl) reka(t, 1, b[1], b[2], p.fp or p.trz and function(c) trzep(c:at(0, 0, 0, p.tz or 0, 1, p.tk or 200)) end or nil)
	local g = p.h or { 0, 0, 0 }
	glowa(t:at(0, -.16, .94, g[1], 1, g[2] - 14, g[3]), p)
	return s, t
end
W.kupiec = kupiec
local POZA = {}
function POZA.stoi(f) local e = sin(f * pi / 2) return { f = f, trz = true, tk = 176, rp = { 40 + e * 4, 22 }, rl = { 20 - e * 4, 24 }, b = e * 1.5, h = { e * 5, 0, 0 }, pat = f == 3 and .3 or 0, oc = f == 4 and 1 or 0 } end
function POZA.idzie(f) local e = sin(f * pi / 4) return { f = f, trz = true, tk = 176, n = { e, -e }, z = abs(e) * .8, b = e * 5, rp = { 40 - e * 20, 22 }, rl = { 20 + e * 30, 24 }, h = { 0, 2, -e * 5 }, bb = -e * 8 } end
-- trzepaczka: 0-1 wielki zamach zza głowy, 2-3 cios przez całą szerokość, 4 mały zamach od lewej, 5 mały cios
function POZA.zamach(f)
	if f < 2 then return { f = f, trz = true, tk = 200, rp = { 196 + f * 12, 26 }, rl = { 60, 30 }, t = -8 - f * 3, h = { 14, -8, 0 }, us = .3, brw = 14, oc = 3 }
	elseif f < 4 then return { f = f, trz = true, tk = 150 + (f - 2) * 20, tz = 40, rp = { 82, f == 2 and 30 or -44 }, rl = { -30, 40 }, t = 14, b = f == 2 and 6 or -8, n = { 1, -1 }, h = { f == 2 and 0 or -16, 6, 0 }, us = 1, brw = 16, br = 18, bb = f == 2 and 12 or -14, oc = 3 }
	elseif f == 4 then return { f = f, trz = true, tk = 190, rp = { 96, -60 }, rl = { 20, 40 }, t = -2, b = -6, h = { -20, 0, 0 }, brw = 14 } end
	return { f = f, trz = true, tk = 160, rp = { 84, 34 }, rl = { -20, 36 }, t = 10, b = 7, h = { 10, 6, 0 }, us = .6, br = 12, bb = 10, brw = 14 }
end
-- dywan: 0 rolka nad głową, 1 rzut; 2-3 ciągnie za brzeg zaparty nogami
function POZA.dywan(f)
	if f == 0 then return { f = f, tob = false, t = -10, rl = { 176, -6 }, rp = { 176, -6 }, us = .6, oc = 3, fl = function(c) rolka(c:at(.5, 0, -.24, 0, 1, 0, -6), 18, 4.6, W.WZD[1]) end }
	elseif f == 1 then return { f = f, tob = false, t = 22, z = -.4, n = { 1, -1 }, rl = { 70, -8 }, rp = { 70, -8 }, us = 1, br = 26, oc = 3 } end
	local e = f % 2 return { f = f, tob = false, t = -18 - e * 5, y = 0, n = { .8, .8 }, rl = { 74, -16 }, rp = { 78 + e * 6, -16 }, h = { 0, 12, 0 }, us = .7, oc = 1, brw = 16, br = -10, fl = function(c) c:m(4, 0, -1, 9, 3, 2, W.WZD[1][1]) c:m(4, 0, -.4, 9.4, 3.3, .8, ZL) end }
end
-- poduszki: 0 sięga za plecy, 1 podrzuca
function POZA.rzuca(f) return f == 0 and { f = f, t = 8, rl = { -60, 40 }, rp = { -60, 40 }, h = { 0, -6, 0 } } or { f = f, t = -10, rl = { 168, 20 }, rp = { 168, 20 }, us = .8, h = { 0, -14, 0 }, oc = 3 } end
-- targuje się: zaciera ręce i szczerzy złoty ząb; f 0..3
function POZA.targ(f) local e = f % 2 return { f = f, t = 6, z = e * .3, rl = { 76 + e * 8, -26 }, rp = { 84 - e * 8, -26 }, us = .7, h = { 0, -4, f < 2 and 7 or -7 }, pat = e * .6 - .3, brw = -22 } end
-- rozpacz: ktoś wziął najtańsze
function POZA.rozpacz(f) local e = f % 2 return { f = f, trz = false, t = 8 + e * 3, rl = { 158, 16 }, rp = { 158, 16 }, h = { e * 16 - 8, 14, 0 }, us = 1, oc = 1, brw = -26, tb = .6, br = 6 } end
-- fałda: 0-1 chwyta brzeg podłogi, 2 szarpie w górę
function POZA.falda(f) return f < 2 and { f = f, t = 34, z = -.6 - f * .4, rl = { 34, 10 }, rp = { 34, 10 }, h = { 0, -20, 0 }, oc = 3, br = 30 } or { f = f, t = -14, z = 1, rl = { 150, 14 }, rp = { 150, 14 }, us = 1, oc = 1, brw = 16, br = -8 } end
-- loki: 0-1 napina brodę, 2 wystrzeliła (broda krótka, bo reszta poleciała), 3 wraca
function POZA.loki(f) return f < 2 and { f = f, t = -12 - f * 3, bd = .62 - f * .1, rl = { 30, 60 }, rp = { 30, 60 }, h = { 0, -14, 0 }, oc = 1, us = 0, brw = 16 } or { f = f, t = 14, bd = f == 2 and .4 or .8, br = 30, rl = { -10, 80 }, rp = { -10, 80 }, h = { 0, 0, 0 }, us = 1, oc = 3, brw = 16 } end
function POZA.oglusz(f) local e = sin(f * pi / 2) return { f = f, b = e * 6, rl = { 10, 10 }, rp = { 10, 10 }, h = { e * 14, 8, e * 12 }, us = .4, oc = 2, tb = e * .6, bb = e * -14, brw = -20 } end
function POZA.ryczy(f) local e = f % 2 return { f = f, trz = true, tk = 180, t = -10, z = .4, rl = { 150 + e * 16, 40 }, rp = { 150 + e * 16, 40 }, h = { 0, -14, 0 }, us = 1, oc = 1, brw = 18, bb = e * 14 - 7 } end
-- powitanie: ręce szeroko, ukłon
function POZA.wita(f) return f == 0 and { f = f, t = -6, rl = { 60, 90 }, rp = { 60, 90 }, us = .8, h = { 0, -6, 0 }, brw = -24 } or { f = f, t = 30, rl = { 30, 70 }, rp = { 70, -30 }, h = { 0, 14, 0 }, oc = 1, br = 26 } end
function W.kup(rot, an, f) local o = R.model(rot, W.K) kupiec(o, POZA[an](f)) return R.duszek(o, { prog = .5, hatch = true }) end

-- ---------- poduszki ----------
local PODB = { { PAL.p2lotos, PAL.p2flamj }, { TU, TUJ }, { ZL, PAP }, { FI, PAL.p2dymj } }
local function podusia(o, x, y, z, i, r) local b = PODB[i % 4 + 1] local s = r or 1 o:m(x, y, z, 8 * s, 8 * s, 2.6 * s, b[1]) o:m(x, y, z + .5 * s, 6.4 * s, 9 * s, 1.8 * s, b[1]) o:m(x, y, z + .5 * s, 9 * s, 6.4 * s, 1.8 * s, b[1]) o:m(x, y, z + 2.2 * s, 5 * s, 5 * s, 1 * s, b[2]) o:m(x, y, z + 3 * s, 1.4 * s, 1.4 * s, .7 * s, ZL) for a = -1, 1, 2 do for c = -1, 1, 2 do o:m(x + a * 4.4 * s, y + c * 4.4 * s, z + .9 * s, 1.2 * s, 1.2 * s, 1.2 * s, ZL) end end end
W.podusia = podusia
for i = 0, 3 do W.POC["p2pod" .. i] = function(f) local o = R.model(f * 45, 1.7) podusia(o:at(0, 0, .3, 0, 1, f * 45), 0, 0, -1.4, i) return R.duszek(o, { prog = .7 }) end end
-- sterta, która zostaje na arenie; s = 0 cała, 1 zgarnięta
function W.stos(f) local o = R.model(20, 1.9) podusia(o, -5, 0, 0, 0) podusia(o, 5, 1, 0, 1) podusia(o, 0, -5, 0, 2) podusia(o:at(0, 0, 0, 24), 0, 0, 2.7, 3) podusia(o:at(.05, 0, 0, -10), 0, 0, 5.6 + f % 2 * .2, 0, .9) return R.duszek(o, { prog = .55 }) end
W.POC.p2stos = function(f) return W.stos(0) end
-- wieża z poduszek: n = ile już leży, b = przechył w stopniach (przewraca się w stronę rot)
function W.wieza(rot, n, b)
	local o = R.model(rot, 1.9) local c = o
	for i = 0, n - 1 do podusia(c:at(sin(i * 2.1) * .06, 0, 0, i * 17), 0, 0, 0, i, 1.05 - i * .02) c = c:at(0, 0, .3, 0, 1, b or 0) end
	return R.duszek(o, { prog = .55 })
end
-- zasypany własnym towarem: z kopca wystaje głowa i jedna noga; f 0..3
function W.zasypany(rot, f)
	local o = R.model(rot, W.K) local e = sin(f * pi / 2)
	for i = 0, 7 do local a = i * .785 podusia(o:at(cos(a) * .86, sin(a) * .86, i % 2 * .06, i * 40), 0, 0, 0, i, .72) end for i = 0, 4 do local a = i * 1.257 + .4 podusia(o:at(cos(a) * .52, sin(a) * .52, .24, i * 50), 0, 0, 0, i + 1, .72) end
	rolka(o:at(.2, .5, .5, 24, 1, 0, 16), 17, 3.6, W.WZD[2]) rolka(o:at(-.4, -.7, .36, -14, 1, 0, -10), 15, 3.4, W.WZD[3])
	local n = o:at(.7, -.6, .4, 0, 1, -30 + e * 14, 30) n:m(0, 0, 0, 3, 3, 4, TU) n:m(0, -1, 3.8, 3, 5.4, 1.8, CZ)
	glowa(o:at(0, -.1, .5, e * 14, 1, 4, e * 9), { f = f, oc = 2, us = .4, tb = .8 + e * .3, brw = -20, bd = .5 })
	return R.duszek(o, { prog = .5, hatch = true })
end
-- wejście i śmierć: zawinięty w dywan. f 0-3 toczy się, 4 leży, 5 leży z metką
function W.zawiniety(rot, f)
	local o = R.model(rot, W.K)
	local k = f < 4 and f * 90 or 0
	local c = o:at(0, 0, .5)
	rolka(c, 19, 9, W.WZD[1])
	local h = c:at(1.02, 0, 0, 90, .86, 0) local g = h:at(0, 0, 0, 0, 1, -k + 0, 0)
	glowa(o:at(1.1, -.06, .34, 90, .8, f > 3 and 20 or 0, f < 4 and k or 0), { f = f, oc = f > 3 and 2 or 1, us = f > 3 and .3 or 1, tur = f < 4 and nil or false, bd = .4, brw = -20 })
	for q = -1, 1, 2 do local n = o:at(-1.05, q * .2, .5, -90, 1, 0, f < 4 and k or q * 10) n:m(0, 0, -1, 3, 4, 3, TU) n:m(0, -2.6, -1, 3, 1.9, 5, CZ) end
	if f > 3 then local t = o:at(1.9, -.5, 0, 30) kr(t, 0, .4, 0, 9.6, 1.9, PAP) kr(t, 0, .4, 1.6, 10.6, 1.9, TU) kr(t, 0, .4, 3.2, 9.8, 1.8, PAP) kr(t, 0, .4, 4.7, 7.6, 1.7, TU) kr(t, 0, .4, 6.1, 4.6, 1.4, PAP) kr(t, 0, .4, 7.3, 2.2, 1.2, ZL) end
	if f == 5 then local t = o:at(-.1, -.5, .52, 0, 1, 14) t:m(0, 0, 0, 7.4, .6, 5, PAP) t:m(0, -.3, 3.2, 5.8, .4, .9, CZ) t:m(0, -.3, 1.2, 4.2, .4, .9, CZ) t:m(0, 0, 5, .6, .6, 2, INK) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- rolka na końcu rozwijanego dywanu: g = grubość 0..2
function W.koniec(rot, g, f) local o = R.model(rot, 1.9) local r = 4.4 + g * 2.6 rolka(o:at(0, 0, r * .05), 20.6, r, W.WZD[(f // 4) % 4 + 1]) for i = 0, 2 do local a = (f % 4) * 1.57 + i * 2.1 o:m((i - 1) * 6, sin(a) * r * .5, r * .5 + cos(a) * r * .42, 3, 1, 1, ZL) end return R.duszek(o, { prog = .7 }) end
-- oferta: dywanik z ceną; k = ile serc kosztuje, s = 1 uciekł czas
function W.oferta(k, f)
	local o = R.model(45, 1.9) local w = W.WZD[k]
	o:m(0, 0, 0, 24, 24, .5, w[1]) o:m(0, 0, .2, 21, 21, .5, ZL) o:m(0, 0, .4, 19, 19, .5, w[2]) for q = 0, 45, 45 do o:at(0, 0, 0, q):m(0, 0, .6, 10, 10, .5, w[1]) end o:at(0, 0, 0, 45):m(0, 0, .8, 7, 7, .5, w[3]) o:m(0, 0, 1, 3, 3, .5, w[1]) for i = -5, 5 do o:m(i * 2.1, -12.4, 0, .9, 1.4, .3, PAP) o:m(i * 2.1, 12.4, 0, .9, 1.4, .3, PAP) end
	-- tabliczka z sercami
	local t = o:at(0, .98, 0) t:m(0, 0, 0, 1.4, 1.4, 9, PAL.pien) t:m(0, -.6, 6, 5.4 * k + 3, 1.2, 6.6, PAP) t:m(0, -.2, 5.6, 5.4 * k + 4, 1, 7.4, k == 1 and PAL.zdro or k == 2 and ZL or CZ)
	for i = 0, k - 1 do local x = (i - (k - 1) / 2) * 5.2 local z = 7.2 + (f + i) % 2 * .4 for q = -1, 1, 2 do t:m(x + q * 1.1, -1.5, z + 1.6, 2, .8, 2, CZ) end t:m(x, -1.5, z + .8, 3, .8, 1.8, CZ) t:m(x, -1.5, z, 1.4, .8, 1, CZ) t:m(x - 1.2, -1.9, z + 2.5, .8, .4, .7, PAP) end
	return R.duszek(o, { prog = .6 })
end
-- fałda na podłodze: kawałek garbu
function W.falda(rot, f) local o = R.model(rot, 1.9) for i = 0, 4 do local z = ({ 2, 5, 7, 5, 2 })[i + 1] + f % 2 * .5 o:m(0, (i - 2) * 2.4, 0, 12.4, 2.5, z, i % 2 == 0 and FI or IN) o:m(0, (i - 2) * 2.4, z, 12.4, 2.5, .6, i == 2 and ZL or FI) end return R.duszek(o, { prog = .8 }) end
-- lok jak sprężyna: ogniwo i koniec
function W.lok(f) local o = R.model(f * 45, 1.8) kr(o, 0, 0, 1, 6.4, 1.6, f % 2 == 0 and BR or BRJ) kr(o, 0, 0, 2.4, 5, 1.4, BRJ) kr(o, 0, 0, 1.2, 3, 2.8, BRC) return R.duszek(o, { prog = .6 }) end
function W.lokK() local o = R.model(30, 1.9) kr(o, 0, 0, .6, 7, 3.4, ZL) kr(o, 0, 0, 3.6, 5, 1.6, BR) kr(o, 0, 0, 0, 5, 1, ZLC) return R.duszek(o, { prog = .6 }) end
function W.POC.p2znak() local o = R.model(0, 1) o:m(0, 0, 0, 1, 1, .4, PAL.ppiasekj) return R.duszek(o, { cien = false }) end
function W.POC.p2kurz(f) local o = R.model(f * 45, 1.6) kr(o, 0, 0, 1, 6 + f % 2, 5, PAL.p2pias) kr(o, 1.4, 1, 3, 4.4, 3.4, PAL.ppiasekj) o:m(-2, -1, 2, 3, 3, 3, PAL.p2piasc) return R.duszek(o, { prog = .8 }) end

-- ---------- CARPET MOTH: mól z dywanem zamiast skrzydeł ----------
-- f 0-3 leci (skrzydła góra-dół), 4-5 trzepie nad kotkiem, 6 opadł i kicha
function W.mol(rot, f)
	local o = R.model(rot, 1.75) local w = W.WZD[1]
	local a = f < 4 and ({ 34, 6, -20, 6 })[f + 1] or f < 6 and (f == 4 and 58 or -30) or -6
	local b = o:at(0, 0, f == 6 and .12 or .4, 0, 1, f > 3 and f < 6 and -24 or 8)
	b:m(0, 1.8, 0, 3.4, 6, 3.4, WEC) b:m(0, 4.8, .3, 2.6, 2.2, 2.6, WE) b:m(0, 1.8, 3, 2.4, 5, .8, WE) kr(b, 0, -1.6, 0, 5, 4, WE)
	local h = b:at(0, -.36, .12, 0, 1, f == 6 and 10 or 0) h:m(0, 0, 0, 5, 4.2, 4.6, WEC) h:m(0, -.6, 4.2, 4, 3, .8, WE)
	for q = -1, 1, 2 do
		h:m(q * 1.6, -2.1, 1.4, 2.4, .8, 2.6, PAP) if f == 6 then h:m(q * 1.6, -2.6, 2.4, 2.2, .4, .7, INK) else h:m(q * 1.4, -2.6, 1.7, 1.1, .4, 1.5, INK) end
		-- pierzaste czułki
		local c = h:at(q * .12, -.1, .44, 0, 1, 24, q * 30) for i = 0, 3 do c:m(0, 0, i * 1.3, 2.4 - i * .4, .7, .9, PAL.pien) end
		-- skrzydło: kawałek dywanu z frędzlami
		local s = b:at(q * .16, .06, .26, 0, 1, 0, q * (90 - a)) s:m(0, 0, 0, 1, 9, 9.4, w[1]) s:m(0, 0, .8, 1.3, 7.4, 7.8, w[3]) s:m(0, 0, 1.6, 1.6, 5.8, 6.2, w[2]) s:m(0, 0, 3.1, 1.9, 3, 3, w[3]) s:m(0, 0, 3.9, 2.2, 1.4, 1.4, w[1]) for i = -2, 2 do s:m(0, i * 1.9, 9.2, .8, .8, 1.3, PAP) end
		b:m(q * 1.2, -.6, -1.4, .7, .7, 1.6, INK) b:m(q * 1.2, 1.6, -1.4, .7, .7, 1.6, INK)
	end
	if f == 6 then h:m(0, -2.8, .2, 1.4, .6, 1.2, INK) end
	return R.duszek(o, { prog = .5 })
end
-- zgubiony paragon
function W.paragon(f) local o = R.model(30, 1.9) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] kr(o, 0, 0, 0, 10, .6, PAL.p2piasc) local b = o:at(0, 0, .1 + z * .05, 0, 1, -30, 6) b:m(0, 0, 0, 5.6, .7, 10, PAP) b:m(0, -.6, 9.4, 5.6, 1.6, .8, PAP) for i = 0, 4 do b:m(i == 4 and 0 or -.4, -.5, 7.6 - i * 1.5, i == 4 and 4 or 3.2 - i % 2, .3, .6, i == 4 and CZ or INK) end b:m(0, .8, -.6, 5.6, 1.6, .8, PAP) return R.duszek(o, { prog = .5 }) end
return W
