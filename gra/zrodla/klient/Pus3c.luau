--!native
--!optimize 2
-- Mama Roc, strażniczka kanionu grzmotów (pustynia 3): wygląd. Olbrzymi ptak burzy, jajka, pisklęta, żelazne pióra, pioruny. Walka jest w Pus3d.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local function kr(o, x, y, z, r, h, k) for _, q in { { 1, .56 }, { .56, 1 }, { .84, .84 } } do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end

-- ---------- Mama Roc (0,1 klocka × 2,5; przód patrzy na -y) ----------
-- pozy: bob = wysokość tułowia, prz = pochylenie, szy = szyja, gl = głowa, dz = otwarcie dzioba, sk = skrzydła (nil = złożone, albo { ramię, przedramię, zamach w przód }), nog = nogi, og = ogon, oczy
local POZY = {
	stoi = function(f) local e = ({ 0, .3, .6, .3 })[f + 1] return { bob = e, gl = e * 6, szy = e * 3 } end,
	idzie = function(f) local a = f / 8 * 2 * pi local s = sin(a) return { bob = abs(cos(a)) * 1, prz = 6, szy = 8 + s * 9, gl = -6 - s * 6, s = s, og = s * 8, bok = s * 4 } end,
	dziob = function(f) return ({ { prz = -12, szy = -24, gl = 6, bob = .6, dz = 14, sk = { -16, -30, 20 } }, { prz = 14, szy = 40, gl = -14, dz = 22, sk = { 4, -14, 26 } }, { prz = 25, szy = 66, gl = -38, bob = -1.6, dz = 0, sk = { 14, -4, 30 } } })[f + 1] end,
	utkw = function(f) return { prz = 25, szy = 66, gl = -38, bob = -1.6 + f * .5, dz = 0, sk = f == 0 and { 30, 24, 0 } or { -4, -20, 16 }, oczy = "x", og = f * 12 } end,
	krzyk = function(f) return { prz = -12, szy = -12, gl = -22, dz = 34 + f * 6, sk = { 26 + f * 8, 14 + f * 12, 8 }, bob = .4 + f * .3 } end,
	piora = function(f) return ({ { prz = -14, szy = -8, gl = -6, sk = { 62, 40, -8 }, bob = .8 }, { prz = 4, szy = 8, gl = -4, dz = 20, sk = { 16, -8, 30 } }, { prz = 14, szy = 14, gl = -8, dz = 24, sk = { -14, -30, 46 }, bob = -.8 } })[f + 1] end,
	leci = function(f) return { prz = 40, szy = 18, gl = -34, og = -26, bob = ({ 0, .6, 1, .4 })[f + 1], sk = ({ { 34, 20, 0 }, { 8, 14, 4 }, { -20, -8, 8 }, { 6, -20, 4 } })[f + 1], nog = "luz" } end,
	szpony = function(f) return { prz = -30, szy = 34, gl = 10, dz = 26, og = 30, bob = 1, sk = f == 0 and { 44, 26, 14 } or { 30, 40, 22 }, nog = "szpon" } end,
	siada = function(f) return { bob = -3.6 - f * .4, szy = -6, gl = -10 + f * 8, sk = { -8 - f * 6, -34, 6 }, nog = "brak", oczy = "mruzy", dz = f * 10 } end,
	oglusz = function(f) local e = ({ 0, 1, 0, -1 })[f + 1] return { bob = -3.4, prz = 12, szy = 52, gl = -30, bok = e * 5, krec = e * 12, sk = { -20, -20, 0 }, nog = "brak", oczy = "x", dz = 18, jez = true } end,
	zadysz = function(f) return { bob = -1.2 + f * .6, prz = 14, szy = 26, gl = -8, dz = 16 + f * 12, sk = { -22, -26, 4 }, jez = true, oczy = "mruzy" } end,
	prad = function(f) return { bob = .8, prz = -6, szy = -16, gl = -20, dz = 40, sk = { 34, 30, 0 }, og = 20, prad = f } end,
	tuli = function(f) return { bob = -3.6, prz = 8, szy = 34, gl = 16 + f * 6, sk = { -30, -10, 74 }, nog = "brak", oczy = "blogi" } end,
	lezy = function(f) return { bob = -4.4, prz = 20, szy = 62, gl = -40, krec = 14 + f * 6, sk = { -26, 2, 4 }, nog = "brak", oczy = "x", dz = 10, jez = true } end,
}
M.POZY = POZY
function M.roc(rot, an, f, zla)
	local p = POZY[an](f)
	local m = R.model(rot, 2.5)
	local pr = p.prad
	local A, AC, AJ, AK, ST, STJ, ZL, ZLC = PAL.p3pio, PAL.p3pioc, PAL.p3pioj, PAL.p3piok, PAL.stal, PAL.stalj, PAL.zloto, PAL.zlotoc
	if pr then local a, b = pr == 0 and PAL.p3gromj or INK, pr == 0 and PAL.p3prad or PAL.p3dol A, AC, AJ, AK, ST, STJ, ZL, ZLC = b, a, b, a, a, a, a, b end -- w piorunie: na zmianę jasna i czarna
	local bob, prz, s = p.bob or 0, p.prz or 0, p.s or 0
	-- nogi ze szponami
	local z0 = 5.4 + bob
	if p.nog ~= "brak" then
		for q = -1, 1, 2 do
			local L = p.nog == "szpon" and m:at(q * .34, -.3, .7 + bob * .1, 0, 1, -52) or p.nog == "luz" and m:at(q * .3, .3, .62 + bob * .1, 0, 1, 54) or m:at(q * .34, -s * q * .3, max(0, s * q) * .22)
			local g0 = p.nog and -5 or 0
			L:m(0, 0, g0 + 1, 2.2, 2.4, 5.6 + min(0, bob), ZLC) L:m(0, 0, g0 + 4.6, 3.6, 3.8, 2.6, A)
			for i = -1, 1 do local t = L:at(i * .1, -.1, g0 * .1, i * 24) t:m(0, -1.8, 0, 1.4, 4.4, 1.5, ZL) t:m(0, -4.2, 0, 1.1, 1.4, 1.9, INK) end L:m(0, 2.2, g0, 1.3, 2.6, 1.4, ZL) L:m(0, 3.6, g0, 1, 1, 1.7, INK)
		end
	else for q = -1, 1, 2 do for i = -1, 1 do m:m(q * 3.4 + i * 1.3, -6.6, 0, 1.2, 2.6, 1.4, ZL) m:m(q * 3.4 + i * 1.3, -8, 0, 1, 1, 1.5, INK) end end end
	local b = m:at(0, 0, z0 * .1, p.krec or 0, 1, prz, p.bok or 0)
	-- tułów: wielka gruszka, jasna pierś z łuskami
	b:m(0, .6, -.6, 11.6, 11, 2, AC) b:m(0, .4, 1, 14.4, 11.4, 7, A) b:m(0, .4, 1, 11.4, 14.4, 7, A) b:m(0, 0, 8, 12.4, 10.4, 3, A) b:m(0, 0, 8, 10, 12, 3, A) b:m(0, -.6, 11, 9.4, 8.6, 1.8, AC)
	b:m(0, -6.7, .4, 8.4, 1.4, 6.6, AK) b:m(0, -6, 7, 7.4, 1.4, 3.4, AK) for r = 0, 2 do for i = -1, 1 do b:m(i * 2.6 + (r % 2) * 1.3 - .6, -7.55, 1.2 + r * 2, 1.5, .4, .9, AJ) end end
	-- ogon: wachlarz ze stalowymi końcami
	local t = b:at(0, .62, .34, 0, 1, (p.og or 0) + 12)
	for i = -2, 2 do local w = t:at(i * .16, 0, -abs(i) * .03, i * -15) w:m(0, 3.2, 0, 2.6, 7.4, 1.2, i % 2 == 0 and A or AJ) w:m(0, 7.4, .1, 2.6, 1.4, 1.2, PAL.p3prad) w:m(0, 9, .1, 2.2, 2.2, 1.1, ST) end
	-- skrzydła
	for q = -1, 1, 2 do
		if not p.sk then
			local w = b:at(q * .66, -.24, .96, q * 3, 1, 14, q * 5)
			w:m(q * .7, 1.6, -3, 2.4, 7, 4.4, AJ) w:m(q * .9, 3.4, -5.4, 2.2, 9.4, 4, A) w:m(q * 1, 6, -7.4, 1.8, 9, 3, AC) for i = 0, 3 do w:m(q * 1.2, 5.4 + i * 2.2, -8.8 + i * .3, 1.4, 1.9, 3.6 - i * .3, i % 2 == 0 and ST or STJ) end w:m(q * 1.6, 1.2, -1, 1.6, 4.4, 1.6, PAL.p3prad)
		else
			local a1, a2, zam = p.sk[1], p.sk[2], p.sk[3] or 0
			local w = b:at(q * .56, -.1, .9, q * -zam, 1, 0, -q * a1)
			w:m(q * 5.4, 0, -1, 12, 3.8, 2.4, A) w:m(q * 5.4, -1.8, -.6, 12, 1.4, 1.9, AJ) w:m(q * 5.6, 3.2, -.8, 11, 4.4, 1.6, AJ) for i = 0, 3 do w:m(q * (1.6 + i * 2.8), 6.6, -.7, 2.5, 4.4, 1.2, i % 2 == 0 and A or AC) end
			local v = w:at(q * 1.1, 0, .02, q * -10, 1, 0, -q * (a2 - a1))
			v:m(q * 4.6, 0, -.8, 10, 3, 2, A) v:m(q * 4.6, -1.4, -.5, 10, 1.2, 1.6, AJ) v:m(q * 4.4, 2.6, -.6, 9.6, 3.6, 1.3, AJ) v:m(q * 1, -.2, -1.2, 2.4, 2.4, 2.6, PAL.p3prad)
			for i = 0, 5 do local u = v:at(q * (.12 + i * .17), .36, -.01, q * -(4 + i * 11)) u:m(0, 2.2, -.3, 1.6, 4.4, 1, i % 2 == 0 and AC or A) u:m(0, 5.4, -.3, 1.5, 2.8, .9, i % 2 == 0 and ST or STJ) u:m(0, 7, -.3, .9, .8, .9, STJ) end
		end
	end
	-- szyja i perły
	local n = b:at(0, -.34, 1.06, 0, 1, p.szy or 0)
	n:m(0, 0, -1.6, 7.4, 7, 3, A) n:m(0, 0, 1, 6, 5.8, 5.6, A) n:m(0, -2.9, -.4, 4.4, .8, 6.4, AK)
	for i = 0, 9 do local a = i * pi / 5 n:m(cos(a) * 4, sin(a) * 3.9, .4 - sin(a) * .5, 1.7, 1.7, 1.7, i % 5 == 0 and ZL or PAP) end n:m(0, -4.8, -1.6, 2.2, 1, 2.4, PAL.pturkus)
	-- głowa
	local h = n:at(0, -.02, .62, 0, 1, (p.gl or 0) - (p.szy or 0) * .55 - prz * .4)
	h:m(0, 0, 0, 9, 7.4, 7.4, A) h:m(0, 0, .8, 7.4, 9, 5.8, A) h:m(0, .2, 7.2, 6.8, 6.2, 1.3, AC) h:m(0, -4.4, 1, 6.4, .8, 4, AK)
	-- dziób: górna połowa z hakiem, dolna na zawiasie
	local d = p.dz or 0
	local u = h:at(0, -.42, .16, 0, 1, -d * .5) u:m(0, -2.2, 0, 4.2, 5, 2.4, ZL) u:m(0, -1.6, 2.2, 3, 3.6, .8, ZL) u:m(0, -5, -.4, 3.2, 1.8, 2.4, ZL) u:m(0, -5.9, -1.6, 2.1, 1.5, 2.4, ZLC) for q = -1, 1, 2 do u:m(q * 1, -3.8, 2.1, .7, 1, .5, INK) end
	local l = h:at(0, -.4, .13, 0, 1, d) l:m(0, -2, -1.3, 3.6, 4.4, 1.3, ZLC) if d > 8 then l:m(0, -2, .1, 3, 4, .3, PAL.czerc) l:m(0, -2.6, .4, 1.8, 3.4, .6, PAL.roz) if p.jez then l:m(.6, -5.6, .2, 1.8, 3.4, .6, PAL.roz) end end
	-- oczy: gniewne, na iks, zmrużone albo błogie
	for q = -1, 1, 2 do
		local oc = p.oczy
		if oc == "x" then for e = -1, 1, 2 do h:at(q * .3, -.52, .54, 0, 1, 0, e * 45):m(0, 0, -1.6, .8, .5, 3.2, INK) end
		elseif oc == "mruzy" then h:m(q * 3, -4.7, 4.4, 2.8, .5, .8, INK) h:m(q * 3, -4.7, 5.6, 3, .7, 1, AC)
		elseif oc == "blogi" then h:m(q * 3, -4.7, 5.2, 2, .5, .7, INK) h:m(q * 4.1, -4.7, 4.5, .7, .5, .9, INK) h:m(q * 1.9, -4.7, 4.5, .7, .5, .9, INK) h:m(q * 3.4, -4.7, 2.6, 1.6, .5, .9, PAL.roz)
		else h:m(q * 3, -5, 3.4, 3.4, 1.2, 3.8, PAP) h:m(q * 2.9, -5.7, 3.5, 2.6, .5, 3.2, zla and PAL.czerj or ZL) h:m(q * 2.5, -6, 4, 1.3, .4, 2.2, INK) h:at(q * .31, -.53, .74, 0, 1, 0, q * 18):m(0, 0, 0, 4.2, 1.8, 1.3, AC) h:m(q * 4.8, -4, 3.8, .5, 2.4, 3, zla and PAL.czerj or ZL) h:m(q * 5, -4.3, 4.2, .4, 1.1, 2, INK) end
		-- loki nad uszami (mama ma wałki)
		h:m(q * 4.6, .8, 5.6, 2.4, 3, 2.4, PAL.pturkus) h:m(q * 5.9, .8, 6, .5, 2.2, 1.6, PAL.pturkusj)
	end
	-- czub z błyskawic: łamane pióra
	for i = -1, 1 do local c = h:at(i * .2, .06 + abs(i) * .08, .8, 0, 1, -14 - abs(i) * 14, i * 18) local k, k2 = i == 0 and PAL.blysk or PAL.p3prad, i == 0 and PAL.p3gromj or PAL.blysk c:m(0, 0, 0, 1.6, 1.5, 3, k) c:m(i == 0 and .9 or i * .8, 0, 2.4, 2.8, 1.5, 1.3, k2) c:m(i == 0 and 1.4 or i * 1.4, 0, 3.4, 1.4, 1.4, 3 - abs(i), k) if zla then c:m(i == 0 and .5 or i * .6, 0, 5.8 - abs(i), 2.4, 1.3, 1.1, k2) end end
	return R.duszek(m, { prog = .5, hatch = true })
end
-- jajko: 0..3 kiwa się, 4..7 pęka i świeci od środka
function M.jajo(f)
	local o = R.model(20, 1.9)
	local a = ({ 0, 6, 0, -6 })[f % 4 + 1] * (f > 3 and 1.8 or 1)
	o:m(0, 0, 0, 9, 8, .8, PAL.p3drew) for i = 0, 6 do o:at(cos(i * .9) * .42, sin(i * .9) * .4, .05, i * 52 + 80):m(0, 0, 0, 5, 1, 1, i % 2 == 0 and PAL.p3drewj or PAL.p3drewc) end
	local b = o:at(0, 0, .06, 0, 1, 0, a)
	kr(b, 0, 0, 0, 6.6, 1.2, PAL.p3jajoc) kr(b, 0, 0, 1.1, 9, 4.2, PAL.p3jajo) kr(b, 0, 0, 5.2, 8, 1.8, PAL.p3jajo) kr(b, 0, 0, 7, 6.4, 1.5, PAL.p3jajo) kr(b, 0, 0, 8.5, 4.2, 1.1, PAL.p3jajo)
	for i, q in { { -2, -4.2, 2.4 }, { 2.2, -4, 4.2 }, { .2, -4.55, 5.4 }, { 4.55, -.6, 2.6 }, { 4.2, 1.6, 4.6 }, { -.6, -3.3, 7.2 } } do b:m(q[1], q[2], q[3], (i < 4 or i == 6) and 1.6 or .5, (i < 4 or i == 6) and .5 or 1.6, 1.4, PAL.p3fioj) end
	if f > 3 then for i = -2, 2 do b:m(i * 1.6, -4.55, 4 + i % 2 * 1.4, 1.2, .5, 1, f % 2 == 0 and PAL.blysk or INK) b:m(4.5, i * 1.5, 4 + (i + 1) % 2 * 1.4, .5, 1.2, 1, f % 2 == 0 and PAL.blysk or INK) end end
	return R.duszek(o, { prog = .5 })
end
function M.jajolot(f) local o = R.model(f * 45, 1.8) local b = o:at(0, 0, .5, 0, 1, f * 45) kr(b, 0, 0, -4, 6, 1.4, PAL.p3jajo) kr(b, 0, 0, -2.8, 8, 4.6, PAL.p3jajo) kr(b, 0, 0, 1.8, 6, 2, PAP) b:m(1.6, -3.8, -1, 1.4, .5, 1.3, PAL.p3fioj) b:m(-1.8, 3.6, 0, 1.4, .5, 1.3, PAL.p3fioj) return R.duszek(o, { prog = .5 }) end
function M.zoltko(f) -- rozbite jajko: śliskie żółtko, skorupki
	local o = R.model(30, 1.7)
	local r = f == 0 and .8 or 1
	kr(o, 0, 0, 0, 21 * r, .5, PAP) kr(o, 1, 0, .4, 11 * r, .8, PAL.zloto) kr(o, .6, -.4, 1.1, 7 * r, .6, PAL.blyskj) if f > 0 then for _, q in { { -7, 4 }, { 6, -6 }, { -4, -7 }, { 8, 3 } } do o:at(q[1] * .1, q[2] * .1, .04, q[1] * 30, 1, 24):m(0, 0, 0, 3.4, 2.6, 1.2, PAL.p3jajo) end end
	return R.duszek(o, { prog = .4 })
end
-- pisklę: puchata kula z wielkim dziobem i skorupką na głowie; biega 4, wola 2 (drze się)
function M.piskle(rot, an, f)
	local m = R.model(rot, 1.6)
	local bob, dz = an == "biega" and f % 2 * 1.2 or f * .4, an == "wola" and 26 + f * 12 or 6
	for q = -1, 1, 2 do m:m(q * 1.7, -.8 + (an == "biega" and (f - 1.5) * q * .8 or 0), 0, 1.8, 2.8, .7, PAL.zloto) m:m(q * 1.7, .2, .5, .9, .9, 1.6, PAL.zlotoc) end
	local b = m:at(0, 0, .18 + bob * .1, 0, 1, an == "wola" and -8 or 4)
	kr(b, 0, 0, 0, 8.4, 6, PAL.blyskj) kr(b, 0, 0, 5.6, 6.4, 1.6, PAL.blyskj) b:m(0, -4, .6, 4, .6, 3.4, PAL.p3piok) for q = -1, 1, 2 do b:at(q * .42, 0, .34, 0, 1, 0, q * (an == "wola" and 100 or 30 + f * 14)):m(0, 0, -3.4, 1.1, 2.8, 3.8, PAL.zloto) end
	for q = -1, 1, 2 do b:m(q * 2.1, -3.8, 3.8, 2, .6, 2.2, PAP) b:m(q * 1.8, -4.1, 4, .9, .4, 1.4, INK) end
	b:at(0, -.4, .34, 0, 1, -dz * .5):m(0, -1.2, 0, 2.8, 2.8, 1.2, PAL.zloto) b:at(0, -.4, .3, 0, 1, dz):m(0, -1.1, -.8, 2.4, 2.4, .9, PAL.zlotoc) if an == "wola" then b:m(0, -4.6, 2.4, 1.6, .8, 1.4, PAL.czerc) end
	local s = b:at(0, .02, .7, 0, 1, 8) kr(s, 0, 0, 0, 6.6, 1.6, PAL.p3jajo) kr(s, 0, 0, 1.6, 4.6, 1.2, PAP) for i = 0, 3 do s:m(cos(i * 1.57 + .4) * 2.8, sin(i * 1.57 + .4) * 2.8, -.9, 1.3, 1.3, 1, PAL.p3jajo) end
	return R.duszek(m, { prog = .4 })
end
-- żelazne pióro: 0..7 leci, 8 wbite, 9..12 naładowane (iskrzy), 13 stopione
function M.pioro(f)
	local o = R.model(f < 8 and f * 45 or 30, 1.8)
	local b = f < 8 and o:at(0, 0, .7, 0, 1, f * 45, 18) or o:at(0, 0, 0, 0, 1, 6, -9)
	local z = f < 8 and -7 or -1
	local a, c = f > 8 and f < 13 and PAL.p3gromj or f == 13 and PAL.p3kop or PAL.stal, f > 8 and f < 13 and PAL.p3prad or f == 13 and PAL.p3kopj or PAL.stalj
	b:m(0, 0, z, 1.2, 1.2, 17, c) for i = 0, 4 do local w = ({ 2.6, 3.8, 4, 3.4, 2.2 })[i + 1] b:m(-w / 2, 0, z + 5 + i * 2.2, w, .9, 2, i % 2 == 0 and a or c) b:m(w / 2, 0, z + 5.6 + i * 2.2, w, .9, 2, i % 2 == 0 and c or a) end b:m(0, 0, z + 16.4, 1.8, .9, 2, c)
	if f >= 8 then for i = 0, 5 do local e = i * 1.05 o:m(cos(e) * 3, sin(e) * 3, 0, 2.6, 2.4, 1 + i % 3 * .5, i % 2 == 0 and PAL.p3skala or PAL.p3skalaj) end end
	if f > 8 and f < 13 then for i = 0, 2 do local e = (f - 9) * 1.6 + i * 2.1 o:m(cos(e) * 5, sin(e) * 3, 4 + (f + i) % 4 * 3.4, 1.2, 1.2, 2.6, PAL.blysk) o:m(cos(e) * 5 + 1, sin(e) * 3, 6 + (f + i) % 4 * 3.4, 2, 1, 1, PAP) end end
	return R.duszek(o, { prog = .4 })
end
-- piorun: łamany słup od ziemi do nieba; f = 0..2 kształty, 3 gaśnie
function M.piorun(f)
	local o = R.model(45, 1)
	local g = Random.new(31 + f * 7)
	local x, z, n = 0, 0, 0
	while z < 122 do
		local h = g:NextInteger(12, 20) local d = (n % 2 == 0 and 1 or -1) * g:NextInteger(5, 12) local w = f == 3 and 3 or 6 - n * .3
		local s = 6 for i = 0, s - 1 do o:m(x + d * i / s, 0, z + h * i / s, w, w * .8, h / s + .6, f == 3 and PAL.p3prad or PAL.blysk) if f < 3 then o:m(x + d * i / s - .4, -w * .42, z + h * i / s, w * .5, .5, h / s + .4, PAP) end end
		if n == 2 or n == 4 then for i = 0, 4 do o:m(x - d * i * .5, 0, z + i * 3.4, w * .5, w * .5, 4, f == 3 and PAL.p3prad or PAL.blyskj) end end
		x += d z += h n += 1
	end
	if f < 3 then kr(o, 0, 0, 0, 26 - f * 4, 1.2, PAL.blyskj) kr(o, 0, 0, 1.2, 17 - f * 3, 1.6, PAP) for i = 0, 7 do local a = i * pi / 4 + f o:m(cos(a) * 15, sin(a) * 15, 1, 3, 3, 3 + (i + f) % 3 * 2, i % 2 == 0 and PAL.p3prad or PAL.p3skalaj) end end
	return R.duszek(o, { prog = .3, cien = false })
end
-- burzowa chmurka nad miejscem, w które zaraz uderzy; f = 0..3
function M.chmurka(f)
	local o = R.model(20, 1.5)
	local a, b = f == 3 and PAL.p3burzaj or PAL.p3burza, f == 3 and PAL.p3prad or PAL.p3burzaj
	kr(o, 0, 0, 0, 20, 4, a) kr(o, -5, 2, 2, 11, 5, a) kr(o, 5, -1, 2.4, 12, 6, a) kr(o, 0, 1, 4, 13, 6, b) kr(o, 1, 2, 9, 7, 2, b) for i = 0, 2 do o:m(-5 + i * 5, -4 + i % 2 * 5, -3 - (f + i) % 3, 1.3, 1.3, 3, (f + i) % 2 == 0 and PAL.blysk or PAL.p3prad) end
	return R.duszek(o, { prog = .5 })
end
-- szpon orzący ziemię: łapa większa od kotka; f = rot co 45 stopni
function M.szpon(rot)
	local o = R.model(rot, 2.7)
	o:m(0, 3, 6, 4, 4.4, 9, PAL.zlotoc) for i = 0, 3 do o:m(0, 3 + i * .5, 14 + i * 5, 6 + i * 1.3, 6 + i * 1.4, 5.2, i % 2 == 0 and PAL.p3pio or PAL.p3pioj) end kr(o, 0, 4.6, 33, 21, 4, PAL.p3burza) kr(o, -3, 3, 36, 14, 4, PAL.p3burzaj) kr(o, 4, 5, 35.6, 12, 5.4, PAL.p3burza) o:m(0, 1, 2.4, 6, 7, 4.4, PAL.zloto)
	for i = -1, 1 do local t = o:at(i * .24, -.2, .1, i * 20, 1, 12) t:m(0, -2.6, 0, 2.2, 6, 2.6, PAL.zloto) t:m(0, -6, -1.4, 1.8, 2.4, 3.6, INK) end o:m(0, 6, 1, 2, 4, 2.4, PAL.zloto) o:m(0, 8.4, 0, 1.6, 1.8, 3, INK)
	for i = 0, 5 do o:m(-6 + i * 2.4, 5 + i % 2 * 3, 0, 3, 3, 2 + i % 3 * 1.6, i % 2 == 0 and PAL.p3skala or PAL.p3pyl) end
	local s = R.duszek(o, { prog = .5, cien = false })
	-- cień tylko od łapy i dołu nogi: od całej nogi wychodziłby poza kratkę duszka i był ucięty
	local c = R.model(rot, 2.7) c:m(0, 3, 0, 4, 4.4, 15, INK) c:m(0, 1, 2.4, 6, 7, 4.4, INK) for i = -1, 1 do c:at(i * .24, -.2, .1, i * 20, 1, 12):m(0, -3.6, 0, 2.2, 7, 2.6, INK) end
	c = R.duszek(c) s.sh, s.sw, s.shh, s.sx, s.sy = c.sh, c.sw, c.shh, c.sx, c.sy
	return s
end
-- ściana gniazda: kawał plecionki z gałęzi, wypukły bok patrzy na zewnątrz; f: 0 cała, 1 nadłamana, 2 zgnieciona (sam wianek na ziemi)
local DR = { PAL.p3drew, PAL.p3drewc, PAL.p3drewj }
function M.galaz(rot, f)
	local o = R.model(rot, 2)
	local w = Random.new(5 + f)
	for p = 0, ({ 5, 3, 1 })[f + 1] do
		for i = -1, 1 do
			local t = o:at(i * .52, abs(i) * .14 + (p % 2 - .5) * .14, .05 + p * .2, i * 22 + w:NextNumber(-9, 9), 1, 0, w:NextNumber(-9, 9))
			t:m(0, 0, 0, 8.4, 2, 2, DR[(p + i) % 3 + 1]) t:m(({ -4.6, 4.6 })[p % 2 + 1], 0, .2, 1, 1.5, 1.5, PAL.p3krem)
		end
	end
	for i = 0, ({ 6, 5, 4 })[f + 1] do o:at((i - 2.5) * .26, w:NextNumber(-.2, .2), f == 2 and .1 or .3, w:NextNumber(0, 360), 1, 0, w:NextNumber(34, 62) * (i % 2 * 2 - 1)):m(0, 0, 0, .9, .9, f == 2 and 6 or 13 - f * 3 - i % 3 * 2, DR[i % 3 + 1]) end
	o:at(.3, -.2, f == 2 and .3 or .8, 60, 1, 0, 50):m(0, 0, 0, 2.2, .7, 6, PAL.p3piok)
	return R.duszek(o, { prog = .4, hatch = true })
end
-- wiązka gałęzi w locie, koziołkuje
function M.wiazka(f)
	local o = R.model(f * 45, 1.9)
	local b = o:at(0, 0, .6, 0, 1, f * 45, 20)
	for i = 0, 5 do local a = i * 1.05 b:at(cos(a) * .2, 0, sin(a) * .2, i % 3 * 9 - 9, 1, 0, i % 2 * 12 - 6):m(0, 0, -1, 12 - i % 3 * 2, 1.9, 1.9, DR[i % 3 + 1]) end b:m(0, 0, -3.2, 2, 6, 6, PAL.p3krem)
	return R.duszek(o, { prog = .4 })
end
-- pióra fruwające po ciosach i przy wejściu
function M.piorko(f) local o = R.model(f * 45, 1.6) local b = o:at(0, 0, .2, 0, 1, f % 2 == 0 and 24 or -20, f * 12 - 40) b:m(0, 0, 0, .7, 6.4, .6, PAL.p3piok) b:m(1, .4, 0, 1.6, 4.4, .5, PAL.p3pioj) b:m(-1, .6, 0, 1.6, 4, .5, PAL.p3pio) return R.duszek(o, { prog = .4 }) end
return M
