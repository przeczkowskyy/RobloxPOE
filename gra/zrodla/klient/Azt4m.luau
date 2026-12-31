--!native
--!optimize 2
-- SMOKING MOUNTAIN: wygląd potworów wszystkich trzech poziomów (0,1 klocka, przód patrzy na -y). Zachowanie jest w Azt4.luau, Azt4p2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = { POC = {} }
local sin, cos, abs, pi, max, min = math.sin, math.cos, math.abs, math.pi, math.max, math.min
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local LA, LJ, LB, LC, LR = PAL.a4law, PAL.a4lawj, PAL.a4lawb, PAL.a4lawc, PAL.a4lawr
local BA, BC, BJ, OB, OC, OJ, OK = PAL.a4baz, PAL.a4bazc, PAL.a4bazj, PAL.a4obs, PAL.a4obsc, PAL.a4obsj, PAL.a4obsb
local KA, KC, KJ = PAL.a4kak, PAL.a4kakc, PAL.a4kakj
-- okrągły krążek z trzech klocków, r = średnica
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
-- kula: r = średnica, środek na wysokości z, j = jaśniejszy czubek
local function kula(o, x, y, z, r, k, j) kr(o, x, y, z - r * .5, r * .62, r * .2, k) kr(o, x, y, z - r * .34, r * .9, r * .2, k) kr(o, x, y, z - r * .18, r, r * .36, k) kr(o, x, y, z + r * .16, r * .88, r * .18, j or k) kr(o, x, y, z + r * .32, r * .56, r * .16, j or k) end
local function oko(h, x, y, z, w, wys, k, zr) h:m(x, y, z, w, .5, wys, k or PAP) h:m(x + (zr or 0), y - .3, z + wys * .12, w * .5, .4, wys * .66, INK) end
local function brew(h, x, y, z, w, kat, k) h:at(x * .1, y * .1, z * .1, 0, 1, 0, kat):m(0, 0, 0, w, .6, .9, k or INK) end
local function plomien(o, x, y, z, w, f) local q = 1 + f % 2 * .3 o:m(x, y, z, w, w, w * .9 * q, LA) o:m(x, y, z + w * .6, w * .66, w * .66, w * .8 * q, LJ) o:m(x + (f % 2 - .5) * w * .2, y, z + w * 1.2 * q, w * .34, w * .34, w * .6, LB) end
M.kr, M.kula, M.oko, M.brew, M.plomien = kr, kula, oko, brew, plomien
local function krok(f) local a = f / 8 * 2 * pi return sin(a), abs(cos(a)) end
local ODD = { 0, .3, .5, .3 }

-- papryczka, która nie znosi ostrego. an: stoi 4, idzie 8, gryzie 3 (odgryza sobie bok), zieje 2, panika 8 (łapy w górę, język na wierzchu)
function M.chili(rot, an, f)
	local o = R.model(rot, 1.55)
	local s, bob, prze, r1, r2 = 0, 0, 0, 24, 24
	if an == "stoi" then bob = ODD[f + 1] elseif an == "idzie" then s, bob = krok(f) prze = 7 r1, r2 = 30 + s * 30, 30 - s * 30 elseif an == "gryzie" then prze, r1, r2 = -8, 150 - f * 14, 30 bob = f * .2 elseif an == "zieje" then prze, r1, r2 = 24, -40, -40 bob = f * .3 else s, bob = krok(f) s *= 1.5 bob *= 1.6 prze = -10 r1, r2 = 164 + s * 14, 164 - s * 14 end
	for q = -1, 1, 2 do o:m(q * 1.9, -s * q * 2.3 - .5, max(0, s * q) * 2, 2.6, 3.6, 1.5, PAP) o:m(q * 1.9, -s * q * 2.3 - .5, max(0, s * q) * 2, 2.7, 3.7, .6, LC) o:m(q * 1.9, -s * q * 1.3, 1.3 + max(0, s * q), 1.1, 1.1, 2.2, LC) end
	local b = o:at(0, 0, (2.8 + bob) * .1, 0, 1, prze)
	-- ogonek papryki zwija się z tyłu
	for i, q in { { 3, 1, 3.4 }, { 5, .6, 2.8 }, { 6.8, .9, 2.2 }, { 8, 2, 1.6 }, { 8.4, 3.2, 1.1 } } do b:m(0, q[1], q[2], q[3], q[3], q[3], i % 2 == 0 and LC or LA) end
	kr(b, 0, 0, 0, 5.6, 1.6, LC) kr(b, 0, 0, 1.4, 7.2, 3, LA) kr(b, 0, 0, 4.2, 8, 4.4, LA) kr(b, 0, 0, 8.4, 7.4, 2.4, LA) kr(b, 0, 0, 10.6, 5.6, 1, LR)
	b:m(-2.6, -3.2, 6.6, 1.2, .8, 3.4, LR) b:m(-3.4, -1.4, 5.6, .8, 1.2, 4.6, LR)
	-- zielona czapeczka z ogonkiem
	kr(b, 0, 0, 11, 6.2, .9, KC) for i = 0, 4 do local a = i * 1.256 b:m(cos(a) * 3, sin(a) * 3, 10.2, 1.6, 1.6, 1.4, KA) end b:m(0, 0, 11.6, 1.8, 1.8, 2.2, KA) b:m(0, .8, 13.4, 1.4, 2, 1.2, KJ) b:m(0, 2, 14, 1.2, 1.2, 1.4, KJ)
	local pan = an == "panika"
	for q = -1, 1, 2 do
		if pan then oko(b, q * 1.9, -3.9, 6.2, 2.6, 3.2) b:m(q * 1.9, -4.3, 7.2, .7, .4, .8, PAP) else oko(b, q * 1.9, -3.9, 6.4, 2.4, 2.4) brew(b, q * 1.9, -4.4, 8.6, 3, an == "gryzie" and q * 12 or -q * 18, LC) end
		local r = b:at(q * .38, -.02, .6, 0, 1, -(q < 0 and r1 or r2), q * -22) r:m(q * .4, 0, -4, 1.4, 1.4, 4.2, LA) r:m(q * .4, 0, -5, 2, 2, 1.8, PAP)
	end
	if an == "gryzie" then b:m(0, -4, 4.2, 4.6, .8, 1.4, INK) for q = -1, 1 do b:m(q * 1.4, -4.3, 4.9, 1.1, .5, .7, PAP) end for q = -1, 1, 2 do b:m(q * 3.4, -3.2, 4, 1.8, 1.2, 1.8, LR) end if f == 2 then b:m(3.4, -2, 8.6, 2, 2, 2, PAP) end
	elseif an == "zieje" or pan then
		b:m(0, -4, 2.6, 4.4, 1, 3.2, INK) b:m(0, -4.3, 2.6, 3, .9, 1.2, LR)
		if pan then local j = b:at(0, -.46, .28, 0, 1, 40 + f % 2 * 16) j:m(0, 0, -2.6, 1.8, .7, 3, LR) for q = -1, 1, 2 do b:m(q * 4.4, 0, 7.4 + f % 3 * .8, 1.6, 1.6, 1.4, PAL.a4par) b:m(q * 5.4, .4, 8.8 + f % 3 * .8, 1.1, 1.1, 1.1, PAP) end plomien(b, 0, 1.4, 14.6, 1.8, f)
		else b:m(0, -6.4, 2.6, 3.6, 4, 3.2, LA) b:m(0, -8.6, 2.8, 5 + f, 3.4, 3.8, LA) b:m(0, -8, 3.4, 3, 5, 2, LJ) b:m(0, -7, 3.8, 1.6, 4, 1.1, LB) end
	else b:m(0, -4, 4.2, 3.2, .5, .7, INK) b:m(1.2, -4.1, 4.4, .8, .5, 1, PAP) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- chochlik górnik, za duży kask. an: stoi 4, idzie 8, rzuca 4 (podpala lont zębami i rzuca), kilof 4, glosuje 2 (zatyka uszy)
function M.gornik(rot, an, f)
	local o = R.model(rot, 1.5)
	local s, bob, prze, r1, r2 = 0, 0, 0, 16, 16
	if an == "stoi" then bob = ODD[f + 1] elseif an == "idzie" then s, bob = krok(f) prze = 8 r1, r2 = 16 + s * 34, 40 elseif an == "rzuca" then r1 = ({ 60, 170, 200, 40 })[f + 1] prze = ({ 0, -8, -14, 20 })[f + 1] elseif an == "kilof" then r1 = ({ 110, 190, 60, 10 })[f + 1] r2 = r1 prze = ({ -6, -14, 18, 30 })[f + 1] else r1, r2, prze, bob = 168, 168, 12, -.4 end
	for q = -1, 1, 2 do o:m(q * 1.8, -s * q * 2.2 - .6, max(0, s * q) * 1.8, 2.6, 3.8, 1.8, BC) o:m(q * 1.8, -s * q * 1.2, 1.6 + max(0, s * q), 1.8, 1.8, 2.2, PAL.a4lus) end
	local b = o:at(0, 0, (3.4 + bob) * .1, 0, 1, prze)
	b:m(0, 0, 0, 5.8, 4.4, 5, PAL.a4lus) b:m(0, -.2, 2.4, 6, 4.6, 2.8, PAL.a4weg) for q = -1, 1, 2 do b:m(q * 1.7, -2.4, .4, 1, .5, 4.8, PAL.a4lusj) b:m(q * 1.7, -2.6, 3.4, 1.1, .5, 1, ZLO) end b:m(0, -2.4, .6, 2, .5, 1.6, BC)
	b:m(0, 3, 2, 1, 1.6, 1, PAL.a4weg) b:m(0, 4.4, 1.6, .9, 2, .9, PAL.a4weg) b:m(0, 5.6, 1.8, 1.8, 1.2, 1.8, LC)
	local h = b:at(0, -.1, .52, 0, 1, -12)
	h:m(0, 0, 0, 6.6, 5.4, 4.6, PAL.a4weg) h:m(0, -.4, .2, 5.4, 5.2, 2.2, BC)
	for q = -1, 1, 2 do h:at(q * .34, .04, .16, 0, 1, 0, q * 64):m(0, 0, 0, 2.2, 1, 3.4, PAL.a4weg) if an == "glosuje" then h:m(q * 1.6, -2.8, 2.2, 2, .5, .6, LJ) else oko(h, q * 1.6, -2.8, 1.5, 2.6, 2.8, LJ) end end
	h:m(0, -3, .4, 3.4, .5, .9, INK) for q = -1, 1, 2 do h:m(q * 1, -3.2, .6, .7, .4, .7, PAP) end h:m(0, -3.2, 1.6, 1.4, 1, 1, BC)
	local c = h:at(0, .12, .44, 0, 1, -10) kr(c, 0, 0, 0, 8, .9, PAL.a4siac) kr(c, 0, .2, .8, 6.8, 1.8, PAL.a4sia) kr(c, 0, .2, 2.4, 4.6, 1, ZLO) c:m(0, -3.4, .8, 2.8, 1.4, 2.4, BJ) c:m(0, -4.2, 1.1, 2, .5, 1.8, LB) c:m(0, .4, 1.2, 1, 7, 2.4, PAL.a4siac)
	for q = -1, 1, 2 do
		local r = b:at(q * .32, -.04, .44, 0, 1, -(q > 0 and r1 or r2), q * -(an == "glosuje" and -14 or 14)) r:m(q * .5, 0, -3.8, 1.5, 1.5, 4, PAL.a4weg) r:m(q * .5, 0, -4.8, 2, 2, 1.8, PAL.skora)
		if q > 0 and an == "rzuca" and f < 3 then for i = -1, 1 do r:m(.5 + i * 1.1, -.6, -8.4, 1, 1, 4.4, i == 0 and LR or LA) end r:m(.5, -.6, -6.8, 3.6, 1.4, 1, PAP) r:m(.5, -.6, -9.6, .5, .5, 1.4, INK) r:m(.5, -.6, -11, 1.4, 1.4, 1.4, f % 2 == 0 and LJ or LB)
		elseif q > 0 and an ~= "glosuje" and an ~= "rzuca" then local k = r:at(.05, 0, -.42, 0, 1, 90) k:m(0, 0, -3, .9, .9, 10, PAL.wieko) k:m(0, -.2, 6, 1.2, 1.6, 1.4, BJ) for p = -1, 1, 2 do k:at(0, p * .06, .66, 0, 1, p * 16):m(0, p * 2.2, 0, 1, 4.4, 1, OK) k:m(0, p * 5, 5.4, .8, 1.4, 1, PAP) end end
	end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- kaktus, który bardzo chce się przytulić. an: stoi 4, idzie 8, tuli 4 (rozkłada łapy i zamyka), rumieni 2 (napina igły), smutny 2 (przytula sam siebie)
function M.kaktus(rot, an, f)
	local o = R.model(rot, 1.7)
	local s, bob, prze, roz, wys = 0, 0, 0, 66, 40
	if an == "stoi" then bob = ODD[f + 1] roz = 66 + bob * 12 elseif an == "idzie" then s, bob = krok(f) prze = 5 + s * 3 roz, wys = 76 + s * 8, 60 elseif an == "tuli" then roz, wys, prze = ({ 96, 108, 34, -8 })[f + 1], ({ 70, 74, 84, 86 })[f + 1], ({ -10, -14, 14, 18 })[f + 1] elseif an == "rumieni" then roz, wys, bob = 30, 86, f * .5 else roz, wys, prze = -16, 80, 12 bob = -.4 end
	for q = -1, 1, 2 do o:m(q * 2.2, -s * q * 1.8 - .5, max(0, s * q) * 1.6, 3, 3.6, 1.8, PAL.aztglin) o:m(q * 2.2, -s * q * 1.8 - .5, max(0, s * q) * 1.6 + 1.4, 3.3, 3.9, .7, PAL.aztglinj) o:m(q * 2, -s * q, 2 + max(0, s * q), 1.8, 1.8, 2, KC) end
	local b = o:at(0, 0, (3.6 + bob) * .1, 0, 1, prze)
	kr(b, 0, 0, 0, 6.6, 1.4, KC) kr(b, 0, 0, 1.2, 8, 12, KA) kr(b, 0, 0, 13, 6.4, 1.2, KA) kr(b, 0, 0, 14, 3.8, .7, KJ)
	for i = 0, 7 do local a = i * pi / 4 + pi / 8 b:m(cos(a) * 3.8, sin(a) * 3.8, 1.4, .7, .7, 11.4, KC) end
	for i = 0, 11 do local a = i * 2.4 local z = 1.8 + i % 6 * 2 b:m(cos(a) * 4.3, sin(a) * 4.3, z, an == "rumieni" and 1.4 or .7, an == "rumieni" and 1.4 or .7, .5, PAP) end
	-- kwiat na głowie
	for i = 0, 4 do local a = i * 1.256 b:m(1.4 + cos(a) * 1.3, -.4 + sin(a) * 1.3, 14.4, 1.4, 1.4, .9, PAL.aztroz) end b:m(1.4, -.4, 14.8, 1.2, 1.2, 1, LJ)
	for q = -1, 1, 2 do
		if an == "smutny" then oko(b, q * 1.7, -4, 8.6, 1.9, 1.7) brew(b, q * 1.7, -4.3, 10.8, 2.6, q * 24, KC) b:m(q * 2.4, -4.4, 6.8 - f * .8, .8, .5, 1.4, PAL.niebj) elseif an == "rumieni" then b:m(q * 1.7, -4.1, 9.2, 2.2, .6, .7, INK) b:m(q * 1.7, -4.2, 9.8, .9, .5, .7, INK) else oko(b, q * 1.7, -4, 8.4, 2.2, 2.6) b:m(q * 1.4, -4.4, 10, .7, .3, .7, PAP) end
		b:m(q * 3, -3.7, 7, 1.7, .6, 1.1, an == "rumieni" and LR or PAL.aztroz)
	end
	if an == "smutny" then b:m(0, -4.1, 6.4, 2, .5, .6, INK) for q = -1, 1, 2 do b:m(q * 1.2, -4.1, 5.9, .7, .5, .7, INK) end else b:m(0, -4.1, 6.4, 2.8, .5, .7, INK) for q = -1, 1, 2 do b:m(q * 1.6, -4.1, 6.9, .7, .5, .8, INK) end end
	-- tabliczka na sznurku: serce i dwie kreski udają napis
	if an ~= "rumieni" and an ~= "smutny" then
		for q = -1, 1, 2 do b:at(q * .3, -.42, .3, 0, 1, 0, q * 20):m(0, 0, 0, .4, .4, 3.2, INK) end
		b:m(0, -4.7, 1, 7, .7, 4.2, PAL.karton) b:m(0, -5, 1.4, 6.4, .4, 3.4, PAP) b:m(-1.6, -5.2, 2.6, 1, .4, 1.2, LA) b:m(-.6, -5.2, 2.6, 1, .4, 1.2, LA) b:m(-1.1, -5.2, 1.9, 1.2, .4, 1.2, LA) for i = 0, 1 do b:m(1.5, -5.2, 2 + i * 1.3, 2, .4, .6, INK) end
	end
	for q = -1, 1, 2 do
		local r = b:at(q * .36, -.06, .72, q * roz, 1, 0, q * (s * 6)) -- ramię wychodzi w przód albo w bok
		r:m(0, -2.4, 0, 2.4, 4.6, 2.4, KC) r:m(0, -4.6, -.2, 2.8, 2.6, 2.8, KA) local d = r:at(0, -.5, .1, 0, 1, 0, 0) d:m(0, 0, 0, 2.6, 2.6, an == "tuli" and 3 or 4.6, KA) d:m(0, 0, an == "tuli" and 3 or 4.6, 1.8, 1.8, .7, KJ) for i = 0, 2 do d:m(i % 2 == 0 and 1.5 or -1.5, -.6, .8 + i * 1.2, .8, .6, .5, PAP) end
	end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- salamandra z magmy, płaska jak jaszczurka. an: stoi 4, idzie 8, pluje 3, nurkuje 4 (0 cała … 3 sam ogon), skok 3 (wyskakuje pyskiem do góry)
function M.salam(rot, an, f)
	local o = R.model(rot, 1.75)
	local s, bob, gl, wij = 0, 0, 0, 0
	if an == "stoi" then bob = ODD[f + 1] * .6 wij = ({ -5, 0, 5, 0 })[f + 1] elseif an == "idzie" then s, bob = krok(f) wij = s * 13 elseif an == "pluje" then gl = ({ -22, -30, 14 })[f + 1] end
	local b, prze, z0 = o, 0, 0
	if an == "nurkuje" then b = o:at(0, -.1 * f, -.2 * f, 0, 1, 14 + f * 18) elseif an == "skok" then b = o:at(0, .1, ({ -.5, .5, .9 })[f + 1], 0, 1, ({ -66, -50, -24 })[f + 1]) end
	for q = -1, 1, 2 do for p = -1, 1, 2 do local k = s * q * p b:m(q * 3.9, p * 3 - k * 1.6, max(0, k) * 1.4 + .2, 3, 1.5, 1.5, BA) b:m(q * 5.4, p * 3 - k * 1.6 - .7, max(0, k) * 1.4, 1.9, 2.4, .9, LJ) end end
	b:m(0, 0, .8 + bob, 5.4, 9.4, 2.4, BC) b:m(0, 0, 1.4 + bob, 6, 8, 2.2, BA) b:m(0, 0, 3.4 + bob, 4, 7.4, 1, BJ)
	-- żar w szparach i grzebień z ognia
	for i = -1, 1 do b:m(0, i * 2.8 + .6, 3.6 + bob, 4.4, .7, 1.1, LA) b:m(0, i * 2.8 - .8, 4.3 + bob, 1.4, 1.6, 1.3 + (f + i) % 2 * .6, LJ) end for q = -1, 1, 2 do b:m(q * 3, .4, 2 + bob, .5, 4.4, .6, LA) end
	-- ogon w trzech odcinkach, na końcu płomyk
	local t = b:at(0, .44, .12, -wij) t:m(0, 1.6, 0, 3.6, 3.6, 2, BA) t:m(0, 1.6, 1.8, 1, 2.6, .8, LA) t = t:at(0, .32, 0, -wij) t:m(0, 1.4, .1, 2.6, 3.2, 1.6, BC) t:m(0, 1.4, 1.5, .9, 2, .6, LJ) t = t:at(0, .28, 0, -wij, 1, 24) t:m(0, 1.2, 0, 1.7, 2.8, 1.3, BA) plomien(t, 0, 2.8, 0, 2, f)
	local h = b:at(0, -.44, (1.4 + bob) * .1, wij, 1, gl)
	h:m(0, -1.4, 0, 6.6, 4.8, 2, BC) h:m(0, -1.6, 1.8, 6.2, 5, 1.8, BA) h:m(0, -4, .4, 4.8, 1.4, 2.4, BA) h:m(0, -1, 3.4, 3, 2.6, .7, BJ)
	if an == "pluje" and f == 2 or an == "skok" then h:m(0, -4.7, .4, 4.2, .6, 1.8, INK) h:m(0, -5, .6, 3, .8, 1.2, LJ) else h:m(0, -4.8, 1, 4.4, .5, .6, LJ) end
	if an == "pluje" and f < 2 then for q = -1, 1, 2 do h:m(q * 3.4, -2.6, .2, 1.8, 2.4, 2.2, LA) end end
	for q = -1, 1, 2 do h:m(q * 2.4, -2, 3, 2.2, 2.2, 2.2, BA) oko(h, q * 2.5, -3.3, 3.2, 1.8, 1.8, LJ) h:m(q * 3.3, -1.6, 3.3, .6, 1.4, 1.5, LJ) h:m(q * 1, -4.9, 2.2, .5, .4, .5, INK) end
	return R.duszek(o, { prog = .45, hatch = true })
end
-- gniazdo: mały wulkan, któremu się odbija. f = 0..3 rośnie bąbel w kraterze, z = 1 cały, 2 popękany
function M.kopiec(f, z)
	local o = R.model(45, 1.6)
	for i, q in { { 21, BC }, { 18, BA }, { 15, BJ }, { 12.4, BA }, { 10, BC } } do kr(o, 0, 0, (i - 1) * 2.4, q[1], 2.6, q[2]) end
	for i, q in { { -5.6, -6, 5, .5 }, { 5, -6.4, 7, 1 }, { 7.6, 1, 6, .4 } } do o:m(q[1], q[2], 0, 2, 2, q[3] * (z == 2 and 1.3 or 1), LA) o:m(q[1] - .2, q[2] - .8, .4, .8, .8, q[3] * .8, LJ) end
	-- buzia: mruży oczy i nadyma policzki
	o:m(0, -7.6, 3.4, 9.4, 2, 5.6, BA)
	for q = -1, 1, 2 do if f > 1 then o:m(q * 2.6, -8.8, 6.4, 2.6, .6, .8, INK) brew(o, q * 2.6, -9, 7.8, 3.4, -q * 18, OC) else oko(o, q * 2.6, -8.7, 5.6, 2.8, 3) end o:m(q * 4.8, -8.4, 3.4, 2.4 + f * .5, 1.8, 2 + f * .4, z == 2 and LC or LR) end
	o:m(0, -8.8, 3.4, f == 3 and 3.2 or 2.2, .6, f == 3 and 2.4 or .9, INK) if f == 3 then o:m(0, -9.1, 3.5, 2, .5, 1.1, LJ) end
	for i = 0, 6 do local a = i * .9 o:m(cos(a) * 4.2, sin(a) * 4.2, 11.4, 2.6, 2.6, 1.4 + i % 2 * .8, i % 3 == 0 and PAL.a4sia or BA) end
	kr(o, 0, 0, 11.6, 7.4, .9, LA) local r = ({ 2.4, 3.8, 5.2, 6.6 })[f % 4 + 1] kr(o, 0, 0, 12.2, r, r * .4, LR) kr(o, 0, 0, 12.2 + r * .3, r * .8, r * .34, LJ) o:m(-r * .2, -r * .24, 12.2 + r * .5, r * .24, r * .24, r * .26, LB)
	if z == 2 then for _, q in { { -2, -8, 2, 6 }, { 6.4, -4, 1, 5 }, { -7, -3, 1, 6 } } do o:m(q[1], q[2], q[3], .8, .8, q[4], LJ) end end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- iskierka z wulkanu: 0-7 podskakuje, 8-9 rozpala się przed skokiem
function M.iskra(rot, f)
	local o = R.model(rot, 1.35)
	local sk = f < 8 and abs(sin(f / 8 * pi)) or 0 local w, h, z = 1 - sk * .14, 1 + sk * .26, sk * 3 if f > 7 then w, h, z = 1.2 + (f - 8) * .12, .8, 0 end
	for q = -1, 1, 2 do o:m(q * 1.5 * w, -.8, z, 1.5, 2.2, .9, LC) end
	local b = o:at(0, 0, (z + .8) * .1)
	kr(b, 0, 0, 0, 6 * w, 2 * h, LA) kr(b, 0, 0, 1.8 * h, 6.6 * w, 2.4 * h, LA) kr(b, 0, 0, 4 * h, 5 * w, 1.6 * h, LJ) kr(b, 0, .3, 5.4 * h, 3.2 * w, 1.8 * h, LJ) b:m(f % 2 * .8 - .4, .5, 7 * h, 1.4, 1.4, 1.8 * h, LB) b:m(0, -.6, 1.2 * h, 4 * w, 5.6 * w, 2 * h, LJ)
	for q = -1, 1, 2 do oko(b, q * 1.3 * w, -3.3 * w, 2.2 * h, 1.5, 1.9) b:m(q * 2.4 * w, -3 * w, 1.4 * h, .9, .5, .7, LR) end b:m(0, -3.4 * w, 1.2 * h, f > 7 and 1.8 or 1.1, .5, f > 7 and 1.2 or .5, INK)
	return R.duszek(o, { prog = .9 })
end
-- wojownik z czarnego szkła, bardzo mroczny. an: stoi 4, idzie 8, zamach 3, tnie 3, poza 2 (odwraca się i zarzuca grzywą)
function M.ostrze(rot, an, f)
	local o = R.model(rot, 1.6)
	local s, bob, prze, r1, sk, gl = 0, 0, 0, 30, 0, 0
	if an == "stoi" then bob = ODD[f + 1] elseif an == "idzie" then s, bob = krok(f) prze = 13 r1 = -30 elseif an == "zamach" then r1, sk, prze = ({ 120, 165, 190 })[f + 1], ({ 14, 26, 34 })[f + 1], -8 elseif an == "tnie" then r1, sk, prze = ({ 80, 40, 16 })[f + 1], ({ -10, -36, -46 })[f + 1], 20 else gl, r1, prze = 30 + f * 10, 12, -10 end
	for q = -1, 1, 2 do o:m(q * 2, -s * q * 2.6 - .5, max(0, s * q) * 1.6, 2.6, 3.6, 1.4, OB) o:m(q * 2, -s * q * 1.5, 1.2 + max(0, s * q), 1.9, 2.1, 4, OJ) o:m(q * 2, -s * q * 1.5 - 1.1, 3 + max(0, s * q), 2.1, .6, 1.4, OK) end
	local b = o:at(0, 0, (4.8 + bob) * .1, sk, 1, prze)
	b:m(0, 0, 0, 5.6, 4, 1.6, PAL.aztcync) b:m(0, -2.2, -2.4, 2.4, .6, 3.4, PAL.aztcyn) b:m(0, 0, 1.4, 6.4, 4.2, 4.6, OB) b:m(0, -.4, 2, 5, 4.2, 3, OJ) b:m(0, -2.6, 3, 2, .5, 2, PAL.a4lawj) b:m(0, -2.9, 3.4, .9, .4, 1.2, INK)
	b:m(0, 2.4, -3.4, 7.4, .8, 9.6, OC) b:m(0, 2.6, -4.6, 5.4, .7, 2, OC) -- peleryna w strzępach
	for q = -1, 1, 2 do b:at(q * .38, 0, .54, 0, 1, 0, q * 24):m(0, 0, 0, 2.8, 4.4, 1.4, OJ) b:at(q * .46, 0, .58, 0, 1, 0, q * 38):m(0, 0, 0, 1, 1.6, 3.2, OK) end
	local h = b:at(0, -.04, .62, gl)
	h:m(0, 0, 0, 5.4, 4.8, 4.4, OB) h:m(0, -2.3, .4, 3.6, .8, 1.8, OJ) for q = -1, 1, 2 do h:m(q * 2, .2, 4.2, 1.5, 1.2, 1.8, OB) if q > 0 or an == "poza" then h:m(q * 1.3, -2.6, 2.1, 1.7, .5, 1, LJ) h:m(q * 1.3, -2.8, 2.1, .7, .4, 1, INK) end end
	-- grzywka zasłania jedno oko
	h:m(-1.4, -2.7, 1.8, 2.8, .7, 3, OC) h:m(-1.9, -2.8, .8, 1.6, .7, 1.4, OC) h:m(.4, -2.6, 3.6, 4, .7, 1.4, OC) h:m(0, .6, 4.2, 5.8, 4.4, 1.2, OC) h:m(0, 2.6, 1, 5, 1.2, 4, OC) h:m(0, -2.9, .8, 1.6, .4, .5, INK) h:m(2, 1.6, 4.8, .8, .8, 3.4, LA) h:m(2, 1.8, 7.8, 1, 1, 1.4, LJ)
	for q = -1, 1, 2 do
		local r = b:at(q * .38, 0, .52, 0, 1, -(q > 0 and r1 or 20 - s * 30), q * (an == "poza" and -40 or -10)) r:m(q * .4, 0, -4.2, 1.6, 1.6, 4.4, OJ) r:m(q * .4, 0, -5.2, 2, 2, 1.6, OB)
		if q > 0 then local m = r:at(.04, 0, -.46, 0, 1, an == "poza" and 150 or 86) m:m(0, 0, -2, 1, 1, 4.4, PAL.wieko) m:m(0, 0, 2.2, 3, 1.2, 9.4, PAL.skora) m:m(0, 0, 11.4, 2.2, 1.2, .8, PAL.wieko) for i = 0, 3 do for p = -1, 1, 2 do m:m(p * 2, 0, 2.6 + i * 2.3, 1.4, .8, 1.7, i % 2 == 0 and OK or OB) end end end
	end
	return R.duszek(o, { prog = .45, hatch = true })
end
-- szybkowar na nóżkach; cis = ciśnienie 0..3 (wskazówka, czerwień i skaczące wieko). an: idzie 8, stoi 4, gwizdze 4 (zaraz wybuchnie), pusty 3 (wieko obok, kręci mu się w głowie)
function M.gar(rot, an, f, cis)
	local o = R.model(rot, 1.75)
	local s, bob, prze, w = 0, 0, 0, 0
	if an == "stoi" then bob = ODD[f + 1] elseif an == "idzie" then s, bob = krok(f) prze = s * 4 elseif an == "gwizdze" then w = f % 2 * .7 bob = f % 2 * .6 else prze = ({ -7, 0, 7 })[f + 1] end
	local K, KK = cis > 2 and LA or cis > 1 and LR or PAL.a4pop, cis > 2 and LC or PAL.a4popc
	for q = -1, 1, 2 do o:m(q * 2.6, -s * q * 2 - .5, max(0, s * q) * 1.4, 2.8, 3.6, 1.4, BC) o:m(q * 2.6, -s * q * 1.2, 1.2 + max(0, s * q), 1.3, 1.3, 2, BA) end
	local b = o:at(0, 0, (2.8 + bob) * .1, 0, 1, 0, prze)
	kr(b, 0, 0, 0, 8.6 + w, 1.4, KK) kr(b, 0, 0, 1.2, 10.4 + w, 6.4, K) kr(b, 0, 0, 7.4, 11 + w, 1, BJ) for q = -1, 1, 2 do b:m(q * 5.9, 0, 4.8, 1.8, 3, 1.2, BC) b:m(q * 6.6, 0, 4.8, .8, 3, 2, BC) end
	-- zegar ciśnienia na brzuchu
	b:m(0, -5.3, 1.2, 3.4, .7, 3.4, PAP) b:m(0, -5.3, 1.8, 4.2, .6, 2.2, PAP) b:m(1.1, -5.7, 1.4, 1, .4, 2.4, LA) b:at(0, -.6, .28, 0, 1, 0, -70 + cis * 48):m(0, 0, 0, .6, .5, 1.8, INK)
	for q = -1, 1, 2 do
		if an == "pusty" then b:m(q * 2.2, -5.2, 5.6, 2, .5, .6, INK) b:m(q * 2.2, -5.2, 5, .6, .5, 1.8, INK) else oko(b, q * 2.2, -5.1, 5, 2.2, an == "gwizdze" and 2.8 or 2) brew(b, q * 2.2, -5.4, 7.4, 2.8, cis > 1 and -q * 20 or q * 14, BC) end
		for i = 0, 2 do if cis > 1 then b:m(q * 3.6, -4.3, 3 + i, 1.2, .5, .5, LC) end end
	end
	if an == "pusty" then
		kr(b, 0, 0, 7.8, 8.6, .8, INK) for i = 0, 2 do local a = i * 2.1 + f b:m(cos(a) * 4, sin(a) * 4, 11 + i, 1.2, 1.2, 1.2, LJ) end local l = o:at(-.8, .4, 0, 20, 1, -58) kr(l, 0, 0, 0, 10, 1.2, BJ) kr(l, 0, 0, 1, 7, 1, BJ) l:m(0, 0, 2, 2, 2, 1.4, BC)
	else
		local l = b:at(0, 0, (8.2 + (cis > 0 and f % 2 * cis * .5 or 0) + (an == "gwizdze" and 1 or 0)) * .1, 0, 1, 0, (f % 2 - .5) * cis * 5) kr(l, 0, 0, 0, 10.4, 1.2, BJ) kr(l, 0, 0, 1, 7.6, 1.2, BJ) kr(l, 0, 0, 2, 4, .8, BA) l:m(0, 0, 2.6, 1.4, 1.4, 1.6, BC) l:m(0, 0, 4, 2.8, 2.8, 1.4, LA)
		if cis > 1 or an == "gwizdze" then for q = -1, 1, 2 do local d = 1 + f % 4 * .7 b:m(q * (5 + d), 0, 8.4 + d, 1.8, 1.8, 1.6, PAL.a4par) b:m(q * (6.6 + d), .4, 9.8 + d, 1.3, 1.3, 1.3, PAP) end if an == "gwizdze" then for i = 0, 2 do l:m(0, 0, 5.6 + i * 1.7 + f % 2 * .5, 1.4 + i * .8, 1.4 + i * .8, 1.6, i % 2 == 0 and PAP or PAL.a4par) end end end
	end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- pociski ----------
function M.POC.a4dyn(f) -- laski dynamitu: leżą i syczą
	local o = R.model(30, 1.3) local b = f < 8 and o:at(0, 0, .3, 0, 1, f * 45) or o
	for i = -1, 1 do b:m(i * 1.7, 0, i == 0 and 1 or 0, 1.6, 6.4, 1.6, i == 0 and LR or LA) b:m(i * 1.7, -3.2, i == 0 and 1 or 0, 1.7, .5, 1.7, PAL.aztglinj) end b:m(0, 0, -.1, 5.6, 1.4, 2.9, PAP) b:m(0, 3.6, 1.6, .6, 1.4, .6, INK)
	return R.duszek(o, { prog = .5 })
end
function M.POC.a4plwo(f) local o = R.model(f * 45, 1.2) kula(o, 0, 0, 4, 5, LA, LJ) o:m(-1, -2, 5, 1.2, 1, 1.2, LB) o:m(1.4, 1.6, 1 - f % 2, 1.4, 1.4, 2, LR) return R.duszek(o, { prog = .9 }) end
return M
