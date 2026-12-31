--!native
--!optimize 2
-- Kraina leśna 4: grzybowy jar. Wieczny zmierzch, świecące grzyby i wiedźma Madame Morel, która akurat gotuje zupę.
-- Tu są: wygląd i zachowanie potworów. Wiedźma mieszka w Las4b.luau, a rzeczy krainy i kot z zadaniem w Las4c.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Wi = require(script.Parent.Las4b)
local Rz = require(script.Parent.Las4c)
local L = { RU = {}, T = {}, POC = {}, SCENKI = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, TRZ, BL, BF, MAG, KAP = PAL.tusz, PAL.papier, PAL.l4trz, PAL.l4blask, PAL.l4blaskf, PAL.l4mag, PAL.l4kap
local g = Random.new()
L.N, L.MO, L.MAPA = "GLOWCAP GULLY", 3.45, "l4zie"

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- okrągły krążek z trzech klocków
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
-- kapelusz: świecące blaszki, trzy piętra, białe kropki
local function kap(o, x, y, z, r, h, c, cj, gl)
	kr(o, x, y, z - .5, r * .8, .6, gl or BF) kr(o, x, y, z, r, h * .42, c) kr(o, x, y, z + h * .4, r * .82, h * .34, c) kr(o, x, y, z + h * .72, r * .5, h * .28, cj or c)
	for i = 0, 4 do local a = i * 1.26 + .5 o:m(x + cos(a) * r * .33, y + sin(a) * r * .33, z + h * .6, r * .15, r * .15, h * .2, PAP) end
	o:m(x + r * .08, y - r * .06, z + h, r * .16, r * .16, h * .08, PAP)
end
-- purchawka: 0-3 stoi, 4-11 biegnie kołysząc się, 12-17 puchnie i zielenieje
function L.pufek(rot, f)
	local o = R.model(rot, 1.25)
	local s, bob, p, puch = 0, 0, 1, f > 11
	if f < 4 then bob = ({ 0, .3, .5, .3 })[f + 1] elseif not puch then s = sin((f - 4) / 8 * 2 * pi) bob = abs(s) * 1.8 else p = 1 + (f - 11) * .1 bob = f % 2 * .5 end
	for q = -1, 1, 2 do o:m(q * 1.9, -s * q * 1.9 - .3, max(0, s * q) * 1.4, 2.3, 3.2, 1.7, PAL.fioletc) end
	local b = o:at(0, 0, (1.5 + bob) * .1, s * 5, 1, 0, s * 8)
	local W, z = 8.4 * p, 0
	local c, d = puch and f > 13 and PAL.szlamj or PAP, puch and f > 13 and PAL.szlam or PAL.fioletj
	kr(b, 0, 0, 0, W * .78, 1.5 * p, d) kr(b, 0, 0, 1.3 * p, W, 3.6 * p, c) kr(b, 0, 0, 4.7 * p, W * .78, 1.5 * p, c) z = 6.1 * p
	-- otwór, z którego lecą zarodniki
	kr(b, 0, .3, z, 3.8 * p, .9, d) kr(b, 0, .3, z + .8, 2.2 * p, .3, puch and PAL.zielj or INK)
	for _, q in { { -2.6, 1.6, 5.6 }, { 2.7, 1, 5.5 }, { 1.4, 2.8, 5.4 } } do b:m(q[1] * p, q[2] * p, q[3] * p, 1.5, 1.5, .7, d) end
	local y = -W * .5
	for q = -1, 1, 2 do
		b:m(q * 1.7 * p, y, 2.4 * p, 1.5, .6, puch and 2.2 or 1.9, INK) b:m(q * 1.7 * p - .3, y - .2, 3.3 * p, .7, .3, .7, PAP)
		b:m(q * 2.9 * p, y + .4, 1.5 * p, 1.3, .5, .8, PAL.roz)
	end
	b:m(0, y, 1.3 * p, puch and 2 or 1, .6, puch and 1.6 or .7, INK)
	return R.duszek(o, { prog = .5 })
end
-- nornica w za dużym kapeluszu: 0-3 stoi, 4-11 biegnie, 12-14 chowa się pod kapelusz, 15-18 kręci się jak bąk
function L.nornica(rot, f)
	local o = R.model(rot, 1.35)
	local C, CJ, CB = PAL.bury, PAL.buryb, PAL.buryp
	if f > 14 then
		-- sam wirujący kapelusz i pył
		local a = (f - 15) * 22.5
		local b = o:at(0, 0, .16, a, 1, 7) kap(b, 0, 0, 1.6, 12.6, 5, PAL.czerc, PAL.czerc, PAP) b:m(0, 0, -.8, 2.6, 2.6, 2.6, CB)
		for i = 0, 3 do local e = i * pi / 2 + f o:m(cos(e) * 6, sin(e) * 6, i % 2 * 1.4, 1.8, 1.8, 1.2, i % 2 == 0 and PAL.l4sci or PAP) end
		return R.duszek(o, { prog = .5 })
	end
	local s, bob, sk, og = 0, 0, 0, 0
	if f < 4 then bob = ({ 0, .3, .5, .3 })[f + 1] og = ({ -8, 0, 8, 0 })[f + 1] elseif f < 12 then local fa = (f - 4) / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * 1.1 og = s * 20 else sk = ({ 1.2, 2.6, 3.6 })[f - 11] end
	for q = -1, 1, 2 do o:m(q * 1.6, -s * q * 2 - .4, max(0, s * q) * 1.4, 1.9, 3.2, 1.4, PAL.ogon) end
	local b = o:at(0, 0, (1.2 + bob) * .1, 0, 1, f > 3 and f < 12 and 8 or 0)
	b:m(0, .3, 0, 5, 4.4, 5 - sk * .6, C) b:m(0, -1.9, .4, 3.4, .7, 3.6 - sk * .6, CJ) b:m(0, 0, 3.4 - sk * .6, 5.4, 4.7, 1, PAL.czerc) b:m(1.6, -2.2, 2 - sk * .4, 1.4, .8, 1.8, PAL.czerc) -- szalik
	-- łapki i patykowa włócznia
	for q = -1, 1, 2 do local r = b:at(q * .28, -.06, .3, 0, 1, -30 + s * q * 26) r:m(0, 0, -2.6, 1.3, 1.4, 2.8, C) r:m(0, 0, -3.2, 1.4, 1.5, 1, PAL.ogon) end
	local t = b:at(0, .24, .06, og) for i = 0, 3 do t:m(0, 1, 0, 1 - i * .1, 2.2, 1 - i * .1, PAL.ogon) t = t:at(0, .19, .02, og * .7, 1, i == 0 and 14 or 6) end
	local h = b:at(0, -.12, (4.4 - sk) * .1)
	h:m(0, -.2, 0, 5.2, 4.6, 4, C) h:m(0, -2.7, .2, 3, 1.6, 2, CJ) h:m(0, -3.6, 1.1, 1.1, .6, .9, PAL.roz) for q = -1, 1, 2 do h:m(q * .5, -3.5, -.6, .7, .4, 1, PAP) h:m(q * 1.7, -2.4, 1.3, 1.4, .5, 1.8, INK) h:m(q * 1.7 - .25, -2.7, 2.2, .6, .3, .7, PAP) h:m(q * 2.6, .4, 1.4, .9, 1.8, 2, PAL.roz) end
	kap(h:at(0, .2, .4 - sk * .03, 0, 1, -24 + sk * 6), 0, 0, 0, 8.8 + sk * .4, 4.2, PAL.czerc, PAL.czerc, PAP)
	return R.duszek(o, { prog = .5 })
end
-- plujka: grzyb jak trąbka na trzech korzonkach. 0-3 stoi, 4-11 idzie, 12-15 nabiera i mierzy, 16-17 pluje
function L.plujka(rot, f)
	local o = R.model(rot, 1.4)
	local C, J, D = PAL.oslonac, PAL.oslona, PAL.guzik
	local s, bob, prze, dm = 0, 0, 0, 0
	if f < 4 then bob = ({ 0, .3, .6, .3 })[f + 1] prze = ({ 0, 2, 4, 2 })[f + 1] elseif f < 12 then s = sin((f - 4) / 8 * 2 * pi) bob = abs(s) prze = 6 + s * 5 elseif f < 16 then prze = ({ -8, -14, -18, -20 })[f - 11] dm = ({ .4, .9, 1.4, 1.8 })[f - 11] else prze = ({ 40, 26 })[f - 15] end
	for i = 0, 2 do local a = i * 2.09 + 1.57 local k = i == 0 and s or i == 1 and -s or s * .5 o:m(cos(a) * 3, sin(a) * 2.6 - k * 1.4, max(0, k) * 1.2, 2.1, 2.1, 2.2, D) o:m(cos(a) * 1.8, sin(a) * 1.6 - k * .7, 1.4, 2, 2, 1.8, D) end
	local b = o:at(0, 0, (2.6 + bob) * .1, 0, 1, prze * .5)
	kr(b, 0, 0, 0, 4.6 + dm, 2.4, TRZ) kr(b, 0, 0, 2.2, 4 + dm * 1.6, 3.2, TRZ) b:m(0, 0, 4.4, 4.8 + dm, 4.8 + dm, .8, PAL.fioletj)
	for q = -1, 1, 2 do b:m(q * 1.1, -2.1 - dm * .7, 2.7, 1.2, .5, 1.6, INK) b:m(q * 1.1 - .2, -2.3 - dm * .7, 3.5, .5, .3, .6, PAP) b:m(q * 1.2, -2.2 - dm * .7, 4.1, 1.7, .5, .5, D) b:m(q * (3 + dm), -.4, 1.6, 1.4, 2, 1, D) end
	-- trąbka: rozszerza się ku górze, w środku świeci
	local t = b:at(0, 0, .52, 0, 1, prze)
	kr(t, 0, 0, 0, 5, 1.6, C) kr(t, 0, 0, 1.4, 6.6, 1.6, C) kr(t, 0, 0, 2.8, 8.6, 1.6, C) kr(t, 0, 0, 4.2, 10.8, 1.3, J) kr(t, 0, 0, 5.4, 8.4, .3, D) kr(t, 0, 0, 5.6, 6, .3, f > 11 and f < 16 and f % 2 == 0 and PAP or BL)
	for i = 0, 5 do local a = i * pi / 3 + .3 t:m(cos(a) * 5, sin(a) * 5, 4.6, 2.6, 2.6, 1.8, J) end
	return R.duszek(o, { prog = .5 })
end
-- kret w kasku z kapelusza. an: stoi 4, idzie 8, kopie 4 (drapie ziemię), hop 2 (wyskakuje), oglusz 2 (nic nie widzi w świetle)
function L.kret(rot, an, f)
	local o = R.model(rot, 1.5)
	local C, CJ, LA = PAL.latarnia, PAL.mrokj, PAL.pazur
	local s, bob, prze, l, p = 0, 0, 0, -20, -20
	if an == "stoi" then bob = ({ 0, .2, .5, .2 })[f + 1] elseif an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) l, p, prze = -30 + s * 34, -30 - s * 34, 10
	elseif an == "kopie" then l, p, prze = f % 2 == 0 and -100 or -20, f % 2 == 0 and -20 or -100, 24 bob = -1 elseif an == "hop" then l, p, prze, bob = -165, -165, -8, 1 else l, p, prze, bob = -120, -120, 6 + f * 4, -.4 end
	for q = -1, 1, 2 do o:m(q * 2.3, -s * q * 2 - .6, max(0, s * q) * 1.4, 2.8, 4, 1.7, PAL.ogon) end
	local b = o:at(0, 0, (1.4 + bob) * .1, 0, 1, prze)
	b:m(0, 0, 0, 7.4, 6.4, 3, C) b:m(0, 0, 2.6, 8, 6.8, 3.4, C) b:m(0, .2, 5.8, 6.8, 5.8, 1.8, C) b:m(0, -3.4, .8, 5, .7, 4.4, CJ) b:m(0, 3.4, .6, 1.6, 2.4, 1.2, PAL.ogon)
	for q = -1, 1, 2 do b:m(q * 2.6, -3.5, 1.6, 1, .6, 4.6, PAL.zlotoc) end b:m(0, -3.6, 1.4, 6, .6, 1.2, PAL.zlotoc) -- szelki
	local h = b:at(0, -.18, .7)
	h:m(0, 0, 0, 6.4, 5.4, 4, C) h:m(0, -3.4, .2, 3.6, 2.6, 2.4, CJ) h:m(0, -5, .7, 2, 1, 1.6, PAL.roz) for i = 0, 3 do local a = i * pi / 2 + .78 h:m(cos(a) * 1.4, -5.2, 1.2 + sin(a) * 1.2, .9, .6, .9, PAL.roz) end
	for q = -1, 1, 2 do if an == "oglusz" then h:m(q * 1.8, -2.9, 2.2, 1.7, .5, .6, INK) else h:m(q * 1.8, -2.7, 1.9, 1.9, .6, 1.8, PAL.stalj) h:m(q * 1.8, -3, 2.2, 1.2, .4, 1.2, INK) end h:m(q * .6, -4.6, -.6, .8, .5, 1, PAP) end
	local k = h:at(0, .1, .42, 0, 1, -14) kap(k, 0, 0, 0, 9.4, 3.8, PAL.zloto, PAL.zlotoc, BF) k:m(0, -4.6, .4, 2.6, 1.4, 2.4, PAL.latarnia) k:m(0, -5.4, .8, 1.8, .5, 1.7, PAL.blyskj)
	for q = -1, 1, 2 do
		local r = b:at(q * .44, -.06, .46, 0, 1, q > 0 and p or l, q * 8)
		r:m(0, 0, -3.8, 2.4, 2.6, 4.4, C) r:m(0, -.3, -5.4, 3.8, 2.6, 2.4, PAL.roz) for i = -1, 1 do r:m(i * 1.3, -.9, -7.2, 1, 1.3, 2.4, LA) end
	end
	return R.duszek(o, { prog = .55 })
end
-- kopczyk, pod którym jedzie kret: z ziemi wystaje sam kask
function L.kopczyk(f)
	local o = R.model(f * 40, 1.15)
	for i = 0, 5 do local a = i * pi / 3 + f o:m(cos(a) * 5.4, sin(a) * 5.4, 0, 4.4, 4.4, 1.8 + (i + f) % 3, i % 2 == 0 and PAL.wrog or PAL.buryp) end o:m(0, 0, 0, 8, 8, 3 + f % 2, PAL.wrogj) kap(o, 0, 0, 3.6 + f % 2, 6.4, 2.6, PAL.zloto, PAL.zlotoc, BF)
	return R.duszek(o, { prog = .5 })
end
-- muszla: ślimak zwinięty na boku, z grzybami na grzbiecie
local function muszla(b, k)
	local A, B_, C = MAG, PAL.chaosj, PAL.chaosc
	for i, q in { { 11.6, 8.4 }, { 8.4, 11.6 }, { 10.6, 10.6 } } do b:m(0, 0, 5.8 - q[2] / 2, 6.4 - i * .01, q[1], q[2], A) end
	for s = -1, 1, 2 do
		b:m(s * 3.6, 0, 1.4, 1.4, 8.6, 8.6, B_) b:m(s * 4.4, 0, 2.6, 1.2, 6, 6, A) b:m(s * 5, .2, 3.8, 1.2, 3.6, 3.6, B_) b:m(s * 5.6, .2, 4.8, .8, 1.6, 1.6, C)
	end
	for i = 0, 7 do local a = i * pi / 4 b:m(0, cos(a) * 5.7, 5.8 + sin(a) * 5.7 - .7, 2.2, 1.6, 1.6, C) end
	if k then kap(b, -.6, 1.6, 13, 5.6, 2.6, PAL.oslonac, PAL.oslona, BL) b:m(-.6, 1.6, 11, 1.6, 1.6, 2.2, TRZ) kap(b, 1.6, -2.6, 11.8, 3.6, 1.8, PAL.oslonac, PAL.oslona, BL) b:m(1.6, -2.6, 10, 1.1, 1.1, 2, TRZ) end
end
-- ślimak. an: stoi 4, idzie 8, chowa 3, toczy 8, oglusz 2 (leży na plecach)
function L.slimak(rot, an, f)
	local o = R.model(rot, 1.6)
	local C, J = PAL.krem, PAL.buryb
	if an == "toczy" then local b = o:at(0, 0, .62, 0, 1, -f * 45) local m = b:at(0, 0, -.58) muszla(m, false) return R.duszek(o, { prog = .7, hatch = true }) end
	if an == "oglusz" then
		local b = o:at(0, 0, .5, 0, 1, 0, 78 + f * 8) muszla(b:at(0, 0, -.5), true) local c = o:at(0, -.5, .3, 0, 1, -50 + f * 14) c:m(0, -2, 0, 4.4, 5, 3.4, C) for q = -1, 1, 2 do c:m(q * 1.4, -4.4, 1 + f, .9, 3, .9, C) c:m(q * 1.4, -6, .8 + f, 1.7, 1.4, 1.7, PAP) c:m(q * 1.4, -6.8, 1.2 + f, .9, .3, .9, INK) end
		return R.duszek(o, { prog = .7, hatch = true })
	end
	local s, wy = 0, 1
	if an == "idzie" then s = sin(f / 8 * 2 * pi) elseif an == "stoi" then s = ({ 0, .3, .5, .3 })[f + 1] else wy = ({ .7, .35, .1 })[f + 1] end
	-- noga faluje, za nią błyszczy ślad
	for i = 0, 3 do local e = sin(i * 1.4 + f * .8) * .3 o:m(0, 6 - i * 3.4, 0, 6.4 - abs(i - 1.6) * .8, 3.6, 2 + e, i % 2 == 0 and C or J) end
	muszla(o:at(0, .1, .16, 0, 1, s * 3), true)
	if wy > .2 then
		local h = o:at(0, -.66 * wy - .1, .1, 0, 1, s * 4)
		h:m(0, 0, 0, 5.2, 4.6, 5.4 * wy, C) h:m(0, -1.6, 4.6 * wy, 4.6, 3.4, 2.6, C) h:m(0, -3.4, 4.8 * wy, 3, .5, .7, INK) for q = -1, 1, 2 do h:m(q * 2.2, -3, 5 * wy, 1, .8, .8, PAL.roz) end
		for q = -1, 1, 2 do local e = h:at(q * .14, -.12, (4.6 * wy + 2.4) * .1, 0, 1, 12 + s * q * 10, q * 14) e:m(0, 0, 0, 1, 1, 3.6 * wy, C) e:m(0, -.2, 3.4 * wy, 2.2, 2.2, 2.2, PAP) e:m(q * -.2, -1.4, 3.9 * wy, 1.1, .4, 1.3, INK) end
	end
	return R.duszek(o, { prog = .7, hatch = true })
end
-- ćma w futrzanym kołnierzu. 0-3 macha, 4-5 zbiera pył (skrzydła w górę), 6-7 dmucha, 8-9 kołysze do snu (leczy)
function L.cma(rot, f)
	local o = R.model(rot, 1.7)
	local A, B_, C = PAL.fioletj, PAL.fioletc, PAL.krem
	local kat = f < 4 and ({ 44, 10, -28, 8 })[f + 1] or f < 6 and 62 + (f - 4) * 6 or f < 8 and ({ -34, -14 })[f - 5] or ({ 20, 30 })[f - 7]
	local lecz = f > 7
	local b = o:at(0, 0, .3, 0, 1, f > 3 and f < 6 and -20 or 8)
	b:m(0, 2.6, 0, 3, 5, 2.8, C) for i = 0, 2 do b:m(0, 1.6 + i * 1.6, -.1, 3.2, .7, 3, PAL.skoraj) end b:m(0, -.8, -.3, 4.4, 3, 3.8, PAL.fioletc)
	b:m(0, -1.8, 0, 5.4, 2.2, 3.6, PAP) b:m(0, -1.6, 2.4, 4, 2.4, 2, PAP) -- futerko
	local h = b:at(0, -.3, .1) h:m(0, 0, 0, 4, 3.2, 3.4, C) for q = -1, 1, 2 do h:m(q * 1.3, -1.6, 1, 1.6, .5, 1.8, INK) h:m(q * 1.3 - .2, -1.8, 1.9, .6, .3, .7, lecz and BL or PAP) local a = h:at(q * .1, -.06, .32, q * -10, 1, 34, q * 24) for i = 0, 2 do a:m(0, 0, i * 1.5, .7, .7, 1.7, PAL.fioletc) a:m(0, 0, i * 1.5 + .4, 2.6 - i * .5, .4, .7, PAL.fioletc) end end
	for q = -1, 1, 2 do
		local w = b:at(q * .16, -.04, .3, q * -8, 1, 0, -q * kat)
		w:m(q * 4.2, -1.4, 0, 8, 5.6, .7, A) w:m(q * 5.2, -3.8, 0, 6, 2, .7, A) w:m(q * 8.2, -2, 0, 1.4, 5, .8, B_) w:m(q * 4.6, -2, .5, 3.4, 3.4, .5, lecz and BL or PAL.zloto) w:m(q * 4.6, -2, .9, 1.6, 1.6, .4, INK) w:m(q * 4.6, -2, -.4, 3.2, 3.2, .5, lecz and BL or PAL.zloto)
		w:m(q * 3.2, 3.2, -.1, 5.4, 4.4, .6, A) w:m(q * 3.4, 5.4, -.1, 3.4, 1.6, .7, B_) w:m(q * 3.4, 3, .4, 1.8, 1.8, .4, MAG)
	end
	return R.duszek(o, { prog = .45 })
end
-- gniazdo purchawek: spróchniały pień, z którego pączkują; f = drży, z = 1 całe, 2 rozwalane
function L.grzybnia(f, z)
	local o = R.model(0, 1.5) local d = ({ 0, .5, 0, -.5 })[f % 4 + 1]
	kr(o, 0, 0, 0, 22, 1.4, PAL.wrog) for i = 0, 5 do local a = i * pi / 3 + .4 o:m(cos(a) * 9, sin(a) * 9, 0, 5, 5, 2.6, PAL.wrog) end
	kr(o, 0, 0, 1, 15, z == 2 and 5 or 9, PAL.buryp) if z == 1 then o:m(-5, 3, 9, 3, 4, 5, PAL.buryp) o:m(4, 5, 9, 4, 3, 3, PAL.buryp) end
	kr(o, 0, 0, z == 2 and 6 or 10, 11, .4, INK) o:m(0, -7.4, 2.6, 5, 1, 4, INK) for q = -1, 1, 2 do o:m(q * 1.1 + d * .4, -8, 3.8, 1, .4, 1.3, BL) end
	for i, q in { { 0, -.6, 5.6 }, { -4, -3, 4.4 }, { 4, -2.4, 4 }, { .6, 4, 4.4 } } do if z == 1 or i < 3 then local Z = z == 2 and 5.6 or 9.6 local r = q[3] + (i == 1 and abs(d) or 0) kr(o, q[1] + d * (i % 2 * 2 - 1) * .5, q[2], Z, r * 1.4, r, PAP) kr(o, q[1], q[2], Z + r, r * .7, .8, PAL.fioletj) o:m(q[1], q[2], Z + r + .6, r * .34, r * .34, .3, INK) end end
	for i, q in { { 8.4, -5 }, { -9, -3.4 }, { -7, 7 }, { 9, 4 } } do o:m(q[1], q[2], 1, 1.2, 1.2, 3 + i % 2, TRZ) kap(o, q[1], q[2], 4.4 + i % 2, 4.6, 2.2, i % 2 == 0 and MAG or PAL.oslonac, i % 2 == 0 and PAL.chaosj or PAL.oslona, i % 2 == 0 and BF or BL) end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- pociski: samonaprowadzający zarodnik z oczkami, iskra leczenia, kłębek usypiającego pyłu
function L.POC.l4zarodnik(f) local o = R.model(f * 45, 1.15) local b = o:at(0, 0, .45 + f % 2 * .06) kr(b, 0, 0, -2.4, 5.4, 4.6, MAG) kr(b, 0, 0, 2, 3.6, 1.2, PAL.chaosj) for i = 0, 5 do local a = i * pi / 3 b:m(cos(a) * 3.4, sin(a) * 3.4, -.6 + i % 2, 1.5, 1.5, 1.5, BF) end b:m(0, 0, 3, 1.2, 1.2, 1.6, PAP) return R.duszek(o, { prog = .55 }) end
function L.POC.l4iskra(f) local o = R.model(f * 45, 1) local q = 1 + f % 2 * .3 o:m(0, 0, 2 - q, 1.4, 1.4, 4 * q, BL) o:m(0, 0, 3 - q * .6, 4 * q, 1.4, 1.4, BL) o:m(0, 0, 2.6, 2, 2, 2, PAP) return R.duszek(o, { prog = .4 }) end

-- ---------- lista ----------
L.T = {
	l4pufek = { n = "PUFFLING", hp = 44, exp = 26, zl = { 7, 12 }, r = .65, wys = 1.4, pas = 2, prog = 6, hoj = 1, od = 20, go = 34, re = .2, glos = { "pyk", .5, .7 }, kol = { PAP, PAL.fioletj, PAL.szlamj } },
	l4nornica = { n = "TOP-HAT VOLE", hp = 84, exp = 33, zl = { 9, 15 }, r = .7, wys = 1.8, pas = 2.6, prog = 7, hoj = 1, od = 20, go = 36, re = .25, glos = { "pisk", .5, 1.3 }, odr = .8, zyw = 5, kol = { PAL.bury, PAL.czerc, PAP } },
	l4plujka = { n = "SPORE SPITTER", hp = 92, exp = 40, zl = { 10, 16 }, r = .75, wys = 2, pas = 2.9, prog = 7, hoj = 1, od = 22, go = 32, re = .4, glos = { "mikstura", .4, 1.6 }, odr = .8, zyw = 15, kol = { PAL.oslonac, TRZ, BL } },
	l4kret = { n = "HARD-HAT MOLE", hp = 215, exp = 60, zl = { 15, 25 }, r = 1, wys = 2.2, pas = 3.2, prog = 10, hoj = 2, od = 18, go = 40, re = .35, glos = { "grzeb", .8, .7 }, odr = .3, panc = 25, dud = true, kol = { PAL.latarnia, PAL.zloto, PAL.roz, PAL.wrog } },
	l4slimak = { n = "SHELLSHOCK SNAIL", hp = 330, exp = 74, zl = { 18, 29 }, r = 1.1, wys = 2.4, pas = 3.4, prog = 12, hoj = 2, od = 17, go = 34, re = .5, glos = { "szmata", .8, .6 }, odr = .1, panc = 40, zyw = 5, dud = true, tar = true, kol = { MAG, PAL.krem, PAL.chaosc } },
	l4cma = { n = "LULLABY MOTH", hp = 110, exp = 48, zl = { 12, 19 }, r = .8, wys = 2.6, pas = 3.4, prog = 7, hoj = 1, od = 22, go = 36, re = .35, glos = { "zryw", .4, 1.7 }, odr = .7, zyw = 20, kol = { PAL.fioletj, PAP, PAL.zloto } },
	l4grzybnia = { n = "PUFFLING PATCH", hp = 540, exp = 96, zl = { 27, 42 }, r = 1.5, wys = 2, pas = 3, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "l4pufek", kon = "NO MORE PUFFS", kol = { PAP, PAL.buryp, PAL.fioletj, MAG } },
}
L.KTO = { r = "l4pufek l4pufek l4pufek", p = "l4nornica l4nornica l4nornica", b = "l4kret l4nornica l4nornica", g = "l4kret l4kret", o = "l4plujka l4plujka", s = "l4slimak l4pufek l4pufek", e = "l4cma l4plujka l4nornica", f = "l4cma l4slimak", N = "l4grzybnia" }
L.STANY = { "l4puch", "l4kapel", "l4bak", "l4ocena", "l4nabiera", "l4pluje", "l4drapie", "l4wkop", "l4tunel", "l4hop", "l4muszla", "l4toczy", "l4wylazi", "l4zbiera", "l4dmucha", "l4leczy" }

-- ---------- ruch: N = narzędzia z Bestii ----------
local RU = L.RU
local widz = nil -- kotek tego gracza
local ZIEM = { PAL.wrog, PAL.wrogj, PAL.buryp }
local ZAR = { PAL.szlamj, PAL.szlam, PAP }
function L.start(N)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij
	local cJAD, cPYL, cLEP = O.c(PAL.szlamj), O.c(PAL.zloto), O.c(PAL.krem)
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	-- w połowie czasu ciosu cel jest już ustalony, więc uskok w ostatniej chwili działa
	local function odpocznij(w, dt, o) w.odp = max(0, (w.odp or o or 0) - dt) return w.odp <= 0 end

	-- purchawka: dobiega, puchnie i pęka chmurą trucizny; zabita wcześniej pęka bez szkody
	function RU.l4pufek(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l4puch" then
			if w.t < .28 then idz(w, dx, dy, 5, dt) end
			if w.kro == 0 and w.t > .28 then
				w.kro = 1
				Be.strefa(w.x, w.y, 2.6, .62, sila(w, 18, 24), w, function(X, Y)
					Be.kaluza(X, Y, 2.1, 3.2, { dmg = sila(w, 4, 5), ef = "jad", kolor = cJAD, moc = w.mo })
					sypnij(X, Y, 2.2, 20, ZAR, 7) G.dzwiek("wybuch", .5, 1.6) G.dzwiek("pyk", .8, .6) G.wstrzas(2.5)
					if w.hp > 0 then if G.znikl then G.znikl(w) end w.hp, w.umar, w.t = 0, true, 0 end
				end, cJAD, "jad")
			end
			if w.t > 1.6 then stan(w, "stoi") end
		elseif gon then
			if d < 2.5 then stan(w, "l4puch") G.dzwiek("mikstura", .5, 1.8) return end
			obrot(w, G.cel(w, dx, dy), 420 * dt) w.stan = "idzie"
			local a = sin(G.czas() * 3 + w.dx * 2) * .4 gonKota(w, dx - dy * a, dy + dx * a, 6.6, dt)
		else return true end
	end
	-- nornica: chowa się pod kapelusz i wiruje trzema zygzakami, potem kręci jej się w głowie
	function RU.l4nornica(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l4kapel" then
			local prz = w.ile == 3 and .5 or .34
			if w.kro == 0 then
				w.kro = 1 local a = G.cel(w, dx, dy) + (w.ile == 3 and 26 or w.ile == 2 and -26 or 0) * (w.stro or 1)
				w.rot = a w.sx, w.sy = G.kier(a) Be.pas(w.x, w.y, a, 4.8, .8, prz, 0, w) if w.ile == 3 then G.dzwiek("pisk", .5, 1.5) end
			end
			if w.t > prz then stan(w, "l4bak") w.traf = false G.dzwiek("zryw", .5, 1.5) end
		elseif w.stan == "l4bak" then
			G.rusz(w, w.sx * 15 * dt, w.sy * 15 * dt)
			if not w.traf and d < 1.5 then w.traf = true G.boli(sila(w, 11, 15), w.sx, w.sy, 7, w) end
			if w.t > .32 then w.ile = (w.ile or 1) - 1 if w.ile > 0 then stan(w, "l4kapel") else stan(w, "l4ocena") end end
		elseif w.stan == "l4ocena" then if w.t > .95 then stan(w, "stoi") w.odp = los(.7, 1.4) end
		elseif gon then
			local got = odpocznij(w, dt, .2) obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d < 5.4 and got then stan(w, "l4kapel") w.ile, w.stro = 3, los(0, 1) < .5 and -1 or 1 return end
			if d > 3.6 then w.stan = "idzie" gonKota(w, dx, dy, 6.4, dt) else w.stan = "idzie" local q = w.stro or 1 gonKota(w, -dy * q - dx * .5, dx * q - dy * .5, 4.4, dt) end
		else return true end
	end
	-- plujka: trzyma się z daleka i pluje wachlarzem powolnych zarodników, które same skręcają za kotkiem
	function RU.l4plujka(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l4nabiera" then
			if w.t < .7 then obrot(w, G.cel(w, dx, dy), 260 * dt) end
			if w.t > .85 then
				stan(w, "l4pluje") G.dzwiek("rzut", .6, .7) G.dzwiek("mikstura", .5, 1.5)
				for i = -1, 1 do local x, y = G.kier(w.rot + i * 34) table.insert(N.poc, { typ = "l4zarodnik", x = w.x + x, y = w.y + y, z = 1.5, vx = x * 5.8, vy = y * 5.8, t = 0, dl = 3, dmg = sila(w, 11, 15), kto = w, r = .8, goni = 62 }) end
			end
		elseif w.stan == "l4pluje" then
			-- odrzut: odskakuje do tyłu
			if w.t < .22 then local x, y = G.kier(w.rot) G.rusz(w, -x * 9 * dt, -y * 9 * dt) end
			if w.t > .5 then stan(w, "stoi") w.odp = los(1.7, 2.5) end
		elseif gon then
			local got = odpocznij(w, dt, .5)
			if d < 4.6 then w.rot = G.kat(-dx, -dy) w.stan = "idzie" gonKota(w, -dx, -dy, 4.8, dt) if got and w.t > 1.2 then w.rot = G.cel(w, dx, dy) stan(w, "l4nabiera") end
			elseif d > 11.5 then obrot(w, G.cel(w, dx, dy), 400 * dt) w.stan = "idzie" gonKota(w, dx, dy, 4.8, dt)
			else obrot(w, G.cel(w, dx, dy), 400 * dt) if got then stan(w, "l4nabiera") elseif w.stan ~= "stoi" then stan(w, "stoi") end end
		else return true end
	end
	-- kret: z bliska drapie, z daleka kopie tunel, nad którym po kolei wybucha ziemia; po wyskoku oślepia go światło
	local function widac(x, y) return require(script.Parent.Kampania).widziane(x, y) end
	function RU.l4kret(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l4drapie" then
			if w.kro == 0 then w.kro = 1 Be.stozek(w.x, w.y, w.rot, 58, 3.4, .55, sila(w, 17, 23), w, function() G.dzwiek("ciecie2", .7, .7) end) end
			if w.t > 1 then stan(w, "stoi") w.odp = .7 end
		elseif w.stan == "l4wkop" then
			w.gl = min(1, w.t / .5) if los(0, 1) < dt * 30 then sypnij(w.x, w.y, 1.2, 1, ZIEM) end
			if w.t > .5 then
				stan(w, "l4tunel") w.pod = true G.dzwiek("grzeb", .8, .6)
				-- tunel sięga trochę za kotka i kończy się przed ścianą albo przed nieodkrytą polaną (tam potwory śpią, więc kret by utknął)
				local ka = G.cel(w, dx, dy) w.rot = ka w.sx, w.sy = G.kier(ka)
				local ile, n = math.clamp(d + 2.5, 5, 13), 0 while n < ile and not G.zajete(w.x + w.sx * (n + .8), w.y + w.sy * (n + .8)) and widac(w.x + w.sx * (n + .8), w.y + w.sy * (n + .8)) do n += .5 end
				w.dal, w.prz = n, 0
				local m = max(1, floor(n / 2.2))
				for i = 1, m do Be.strefa(w.x + w.sx * n * i / m, w.y + w.sy * n * i / m, i == m and 2.5 or 1.5, .55 + i * n / m / 11, i == m and sila(w, 26, 32) or sila(w, 14, 19), w, function(X, Y) sypnij(X, Y, 1.2, i == m and 16 or 7, ZIEM, 7) G.dzwiek("grzeb", .5, .9) if i == m then G.wstrzas(3) G.dzwiek("uderzenie", .8, .8) end end) end
			end
		elseif w.stan == "l4tunel" then
			w.gl = 1 local e = math.clamp((w.t - .45) * 11, 0, w.dal or 0)
			local k = e - (w.prz or e) w.prz = e w.x += w.sx * k w.y += w.sy * k
			if w.t > .55 + (w.dal or 0) / 11 then w.pod = nil stan(w, "l4hop") end
		elseif w.stan == "l4hop" then w.gl = max(0, 1 - w.t / .12) w.z = sin(min(1, w.t / .45) * pi) * 1.8 if w.t > .45 then w.z, w.gl = 0, 0 stan(w, "oglusz") end
		elseif w.stan == "oglusz" then if w.t > 1.6 then stan(w, "stoi") w.odp, w.kop = .3, los(2.6, 4) end
		elseif gon then
			w.kop = (w.kop or los(.2, 1.4)) - dt
			local got, r = odpocznij(w, dt), obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.kop <= 0 and d > 2 then stan(w, "l4wkop") G.dzwiek("rozpad", .4, 1.1) return end
			if d < 3 and got and abs(r) < 40 then stan(w, "l4drapie") return end
			if d > 2.4 then w.stan = "idzie" gonKota(w, dx, dy, 4.4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- ślimak: z przodu chroni go głowa z tarczą śluzu; zwija się i toczy, zostawiając lepki ślad, a po uderzeniu w ścianę leży na plecach
	function RU.l4slimak(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l4muszla" then
			w.tar = true
			if w.t < .5 then obrot(w, G.cel(w, dx, dy), 300 * dt) elseif w.kro == 0 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 15, 1.3, .5, 0, w) end
			if w.t > 1 then stan(w, "l4toczy") w.sx, w.sy = G.kier(w.rot) w.traf, w.sl = false, 0 G.dzwiek("przewrot", .9, .6) end
		elseif w.stan == "l4toczy" then
			w.tar = nil local x, y = w.x, w.y
			G.rusz(w, w.sx * 14 * dt, w.sy * 14 * dt) w.faza += dt * 22
			w.sl = (w.sl or 0) - dt if w.sl <= 0 then w.sl = .13 Be.kaluza(w.x, w.y, 1.3, 4, { dmg = sila(w, 1, 2), ef = "lep", kolor = cLEP }) end
			if not w.traf and d < w.r + 1 then w.traf = true G.boli(sila(w, 25, 32), w.sx, w.sy, 16, w) end
			local mur = abs(w.x - x) + abs(w.y - y) < 14 * dt * .4 or not widac(w.x + w.sx * 1.2, w.y + w.sy * 1.2) -- nieodkryta polana zatrzymuje go jak ściana
			if mur then G.wstrzas(4) G.dzwiek("uderzenie", .9, .7) sypnij(w.x, w.y, 1.4, 10, ZIEM, 6) stan(w, "oglusz") elseif w.t > 1.1 then stan(w, "l4wylazi") end
		elseif w.stan == "oglusz" then w.tar = nil if w.t > 2.3 then stan(w, "stoi") w.odp = 1.2 end
		elseif w.stan == "l4wylazi" then w.tar = nil if w.t > .8 then stan(w, "stoi") w.odp = los(1.4, 2.2) end
		else
			w.tar = true
			if not gon then return true end
			local got = odpocznij(w, dt, .4) obrot(w, G.cel(w, dx, dy), 130 * dt) -- odwraca się powoli, więc da się go obiec
			if got and d < 12 then stan(w, "l4muszla") G.dzwiek("szmata", .6, .5) return end
			if d > 2.6 then w.stan = "idzie" gonKota(w, dx, dy, 2.8, dt) else w.stan = "stoi" end
		end
	end
	-- ćma: krąży z daleka, leczy poranionych sąsiadów i dmucha usypiającym pyłem
	local function ranny(w)
		local naj, kto = .85, nil
		for _, v in G.wrogowie do if v ~= w and v.bt and v.hp > 0 and v.typ ~= "l4cma" and not v.pod and not v.bt.boss and not v.bt.stoi and (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < 100 and v.hp / v.mhp < naj then naj, kto = v.hp / v.mhp, v end end
		return kto
	end
	function RU.l4cma(w, dt, dx, dy, d, gon)
		w.t += dt w.z += (1.2 + sin(G.czas() * 2.4 + w.dx) * .25 - w.z) * min(1, dt * 5)
		if w.stan == "l4zbiera" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 300 * dt) elseif w.kro == 0 then w.kro = 1 Be.stozek(w.x, w.y, w.rot, 30, 7, .85, sila(w, 6, 9), w, function() local x, y = G.kier(w.rot) for i = 1, 5 do sypnij(w.x + x * i * 1.3, w.y + y * i * 1.3, .3 + i * .5, 5, { PAL.zloto, PAL.fioletj, PAP }, 4) end G.dzwiek("rzut", .7, .5) end, { kolor = cPYL, ef = "oglusz" }) end
			if w.t > 1.15 then stan(w, "l4dmucha") end
		elseif w.stan == "l4dmucha" then if w.t > .5 then stan(w, "idzie") w.odp = los(1.6, 2.6) end
		elseif w.stan == "l4leczy" then
			-- trzy pulsy: iskry lecą do rannych; ogłuszona albo zabita ćma przestaje
			if w.t > .35 + w.kro * .5 and w.kro < 3 then
				w.kro += 1 G.krag(w.x, w.y, 8, .45, O.c(BL)) G.dzwiek("wezel", .45, 1.5)
				for _, v in G.wrogowie do if v ~= w and v.bt and v.typ ~= "l4cma" and v.hp > 0 and v.hp < v.mhp and not v.bt.boss and not v.bt.stoi and not v.pod and (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < 72 then
					v.hp = min(v.mhp, v.hp + v.mhp * .09) table.insert(N.poc, { typ = "l4iskra", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = v.x, Y = v.y, t = 0, dl = .45 })
				end end
			end
			if w.t > 1.8 then stan(w, "idzie") w.lek_ = los(3.5, 5) end
		elseif gon then
			w.lek_ = (w.lek_ or 1) - dt
			local got = odpocznij(w, dt, .8)
			obrot(w, G.cel(w, dx, dy), 300 * dt) w.stan = "idzie"
			if w.lek_ <= 0 then if ranny(w) then stan(w, "l4leczy") return end w.lek_ = .5 end
			if got and d < 6.5 then stan(w, "l4zbiera") G.dzwiek("zryw", .5, 1.3) return end
			local q = w.dx > w.dy and 1 or -1
			if d > 6 then gonKota(w, dx, dy, 5.4, dt) elseif d < 4 then gonKota(w, -dx - dy * q * .6, -dy + dx * q * .6, 5, dt) else gonKota(w, -dy * q, dx * q, 3.4, dt) end
		else return true end
	end
	RU.l4grzybnia = N.gniazdo
	Wi.start(N, RU)
	widz = N.kot
end

-- ---------- rysowanie ----------
function L.rysuj(w, duszek, czas, r)
	local ty, st = w.typ, w.stan
	if ty == "l4morel" or ty == "l4sobowtor" or ty == "l4czapa" or ty == "l4czarci" then return Wi.rysuj(w, duszek, czas, r) end
	local stoi, bieg = floor(czas * 5 + w.faza) % 4, floor(w.faza) % 8
	if ty == "l4pufek" then
		local f = st == "l4puch" and 12 + min(5, floor(w.t / .15)) or st == "idzie" and 4 + bieg or stoi
		return duszek(`l4pufek{r}{f}`, L.pufek, r * 22.5, f)
	elseif ty == "l4nornica" then
		local f = st == "l4kapel" and 12 + min(2, floor(w.t / .1)) or st == "l4bak" and 15 + floor(czas * 26) % 4 or st == "l4ocena" and 12 + floor(czas * 7) % 3 or st == "idzie" and 4 + bieg or stoi
		return duszek(`l4nornica{r}{f}`, L.nornica, r * 22.5, f)
	elseif ty == "l4plujka" then
		local f = st == "l4nabiera" and 12 + min(3, floor(w.t / .2)) or st == "l4pluje" and (w.t < .12 and 16 or w.t < .3 and 17 or 0) or st == "idzie" and 4 + bieg or stoi
		return duszek(`l4plujka{r}{f}`, L.plujka, r * 22.5, f)
	elseif ty == "l4cma" then
		local f = st == "l4zbiera" and 4 + floor(czas * 9) % 2 or st == "l4dmucha" and 6 + min(1, floor(w.t / .15)) or st == "l4leczy" and 8 + floor(czas * 6) % 2 or floor(czas * 11 + w.faza) % 4
		return duszek(`l4cma{r}{f}`, L.cma, r * 22.5, f)
	elseif ty == "l4grzybnia" then
		local f, z = w.drzy and w.drzy > 0 and floor(czas * 16) % 4 or floor(czas * 3) % 2 * 2, w.hp < w.mhp * .5 and 2 or 1
		return duszek(`l4grzybnia{f}{z}`, L.grzybnia, f, z)
	elseif ty == "l4kret" then
		if w.pod then local f = floor(czas * 10) % 4 return duszek("l4kopczyk" .. f, L.kopczyk, f) end
		local an, f = "stoi", stoi
		if st == "idzie" then an, f = "idzie", bieg elseif st == "l4wkop" then an, f = "kopie", floor(czas * 14) % 4 elseif st == "l4drapie" then an, f = w.t < .55 and "hop" or "kopie", w.t < .55 and 0 or min(3, floor((w.t - .55) / .1)) elseif st == "l4hop" then an, f = "hop", w.t < .3 and 0 or 1 elseif st == "oglusz" then an, f = "oglusz", floor(czas * 5) % 2 end
		return duszek(`l4kret{an}{r}{f}`, L.kret, r * 22.5, an, f)
	end
	local an, f = "stoi", floor(czas * 3 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", bieg elseif st == "l4muszla" then an, f = w.t > .75 and "toczy" or "chowa", w.t > .75 and floor(czas * 24) % 8 or min(2, floor(w.t / .15)) elseif st == "l4toczy" then an, f = "toczy", bieg elseif st == "l4wylazi" then an, f = "chowa", max(0, 2 - floor(w.t / .27)) elseif st == "oglusz" then an, f = "oglusz", floor(czas * 6) % 2 end
	return duszek(`l4slimak{an}{r}{f}`, L.slimak, r * 22.5, an, f)
end
-- w powietrzu dryfują świecące zarodniki: po jednym na kawałek jaru wokół kotka, każdy ma swoje miejsce, więc nie chodzą za nim
local function swiatelko(f) local o = R.model(0, 1) local q = ({ 1, 1.4, 1.8, 1.4 })[f % 4 + 1] o:m(0, 0, 0, q, q, q, f > 3 and BL or BF) return R.duszek(o, { prog = .9 }) end
function L.duszki(dodaj, duszek, czas)
	if not widz then return end
	local a0, b0 = floor(widz.x / 9 + .5), floor(widz.y / 9 + .5)
	for a = a0 - 1, a0 + 1 do for b = b0 - 1, b0 + 1 do
		local h = (a * 37 + b * 91) % 17
		local t = czas * (.25 + h * .012) + h
		dodaj(duszek("l4sw" .. (floor(czas * 3 + h) % 4 + (h % 2) * 4), swiatelko, floor(czas * 3 + h) % 4 + (h % 2) * 4), { x = a * 9 + sin(t) * 3 + h % 5 - 2, y = b * 9 + cos(t * .8) * 3 + h % 3 }, 2.2 + sin(t * 1.7) * 1.2)
	end end
end
-- co policzyć zawczasu, gdy kotek wchodzi do jaru; wiedźma na końcu, bo do niej jest najdalej
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for r = 0, 15 do for f = 0, 17 do d(`l4pufek{r}{f}`, L.pufek, r * 22.5, f) end for f = 0, 18 do d(`l4nornica{r}{f}`, L.nornica, r * 22.5, f) end end
	for r = 0, 15 do for f = 0, 17 do d(`l4plujka{r}{f}`, L.plujka, r * 22.5, f) end for f = 0, 9 do d(`l4cma{r}{f}`, L.cma, r * 22.5, f) end end
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, kopie = 2, hop = 2, oglusz = 2 } do for f = 0, n - 1 do d(`l4kret{an}{r}{f}`, L.kret, r * 22.5, an, f) end end for an, n in { stoi = 4, idzie = 8, chowa = 3, toczy = 8, oglusz = 2 } do for f = 0, n - 1 do d(`l4slimak{an}{r}{f}`, L.slimak, r * 22.5, an, f) end end end
	for f = 0, 3 do d("l4kopczyk" .. f, L.kopczyk, f) d(`l4grzybnia{f}1`, L.grzybnia, f, 1) end
	Wi.zadania(d)
end

-- ---------- wiedźma ----------
L.BOSS, L.WEJ = "l4morel", "soup of the day: kitten"
L.RADA = "Dodge the pepper: every sneeze throws you back. Smash her hat. Only the real Madame keeps her eyes open."
for k, t in Wi.T do L.T[k] = t end
for k, f in Wi.POC do L.POC[k] = f end
for k, q in Wi.SCENKI do L.SCENKI[k] = q end
L.SMIERC = Wi.SMIERC
for _, s in Wi.STANY do table.insert(L.STANY, s) end
for k, q in Rz do L[k] = q end -- skrzynie, krata, murek, rupiecie, schowki, kot z zadaniem
return L
