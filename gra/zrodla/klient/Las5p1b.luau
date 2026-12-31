--!native
--!optimize 2
-- Boss pierwszego poziomu serca lasu: OLD STONEFACE, golem poskładany z głazów, z głową jak stary posąg. Zdejmuje głowę i gra nią w kręgle, ustawia domino z menhirów, rozsypuje się i składa gdzie indziej. Nowy potwór: ROCK LOBSTER.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Lasp)
local Bo = { T = {}, RU = {}, POC = {} }
local kr = W.kr
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local KA, SK, SJ, CI, MO, ML, ZN = PAL.l5kam, PAL.skala, PAL.skalaj, PAL.kanal, PAL.l5pmech, PAL.l5pziel, PAL.l4blask -- głazy, ciemne stawy, mech, znaki
local g = W.g

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- głowa jak posąg z wyspy: ciężkie brwi, długi nos, broda z mchu, na czubku trawa z kwiatkiem. oc: 0 zwykłe, 1 zły, 2 krzyżyki, 3 zdziwiony, 4 śpi
local function glowaW(h, oc, us)
	kr(h, 0, 0, 0, 6.6, 2.4, KA, 6.2) h:m(0, .1, 2.2, 6.2, 5.8, 4.6, KA) h:m(0, .2, 6.6, 5.6, 5.4, 1.2, SK)
	h:m(0, -2.9, 5.2, 6.8, 1.3, 1.5, SJ) h:m(0, -3.4, 2.2, 1.7, 1.7, 3.8, SJ) h:m(0, -3.6, 2, 2.4, 1.6, 1.1, SJ)
	for q = -1, 1, 2 do
		h:m(q * 3.4, .2, 1.8, 1, 2.2, 4, SK) h:m(q * 1.9, -2.8, 3.4, 1.8, .5, 1.8, INK)
		if oc == 2 then for i = -1, 1, 2 do h:at(q * .19, -.31, .43, 0, 1, 0, i * 45):m(0, 0, -.9, .5, .4, 1.8, PAP) end elseif oc == 4 then h:m(q * 1.9, -3.1, 3.6, 1.7, .4, .4, SJ) else h:m(q * 1.8, -3.1, oc == 3 and 3.6 or 3.8, oc == 3 and 1.3 or .9, .4, oc == 3 and 1.4 or .8, ZN) end
		if oc == 1 then h:at(q * .19, -.33, .53, 0, 1, 0, q * -18):m(0, 0, -.2, 2.6, .8, .8, SK) end
	end
	h:m(0, -3, .5 - us * .8, 3.6, .7, .6 + us * 1.4, INK) if us > .5 then for i = -1, 1 do h:m(i * 1.1, -3.2, .9 + us * .4, .8, .5, .6, SJ) end end
	-- mech
	for i = -2, 2 do h:m(i * 1.2, -2.8 + abs(i) * .3, -1.4 - (i % 2) * .9 - us * .7, 1.2, 1.3, 2.4 + (i % 2) * .9, i % 2 == 0 and MO or ML) end
	kr(h, 0, .3, 7.6, 5, .8, MO) for i = 0, 5 do local a = i * 1.05 h:m(cos(a) * 1.7, sin(a) * 1.7 + .3, 8.2, .8, .8, 1 + (i * 7 % 3) * .5, i % 2 == 0 and MO or ML) end h:m(.6, .2, 8.4, .4, .4, 2, ML) h:m(.6, .2, 10.2, 1.5, 1.5, .7, PAL.l5kwiat) h:m(.6, .2, 10.7, .7, .7, .4, PAL.blyskj)
end
-- ręka z głazów: q strona, przod, bok, zg; bezd = dłoń odrzucona
local function reka(b, q, v, bezd, sz)
	local a = b:at(q * .7, 0, 1.36, 0, 1, -v[1], -q * v[2])
	kr(a, 0, 0, -2.2, 5, 4.2, SJ) a:m(0, .3, 1.7, 3.6, 3, .7, MO)
	if bezd then return a end
	kr(a, 0, 0, -5, 3.4, 2.6, CI) local c = a:at(0, 0, -.52, 0, 1, -v[3]) kr(c, 0, 0, -4.2, 4.8, 4, KA) c:m(0, -2.3, -3.4, 1.2, .5, 2.2, ZN)
	kr(c, 0, 0, -8, 5.6, 3.6, SJ) for i = -1, 1 do c:m(i * 1.7, -1.6, -9.2, 1.5, 2.2, 1.8, KA) end c:m(q * -2.8, -.6, -7.4, 1.4, 1.8, 2, KA) if sz then c:m(0, 0, -9.4, 5, 5, .5, SJ) end
	return c
end
local function poza(an, f)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	local P = { z = 0, pr = 4, no = 0, tu = 0, gt = 0, gb = 0, gr = 0, us = 0, oc = 0, r = { 14, 16, 26 }, l = { 14, 16, 26 }, nr = 0, nl = 0, gl = true, odd = s4 * .25 }
	if an == "idzie" then P.no = s4 * 7 P.nr, P.nl = max(0, s4) * 2.6, max(0, -s4) * 2.6 P.r, P.l = { 14 - s4 * 24, 16, 30 }, { 14 + s4 * 24, 16, 30 } P.gb = -s4 * 6 P.pr = 8
	elseif an == "zdejmuje" then P.r, P.l = { 150, 4, 40 }, { 150, 4, 40 } P.oc = 3 P.us = .4 P.z = 0 -- łapie się za głowę
	elseif an == "zamach" then P.gl = false P.l = { -64, 12, 0 } P.r = { 50, 30, 50 } P.pr = 20 P.reka = true -- głowa w lewej ręce za plecami
	elseif an == "puszcza" then P.gl = false P.l = { 96, 0, 0 } P.r = { -40, 40, 20 } P.pr = 28 P.nr = 1 P.z = -.6
	elseif an == "maca" then P.gl = false P.r, P.l = { 84 + s4 * 14, 20 + s4 * 16, 10 }, { 84 - s4 * 14, 20 - s4 * 16, 10 } P.no = s4 * 6 P.pr = 12
	elseif an == "tupie" then P.nr = f == 0 and 5 or 0 P.r, P.l = { 60, 60, 20 }, { 60, 60, 20 } P.pr = f == 0 and -14 or 12 P.oc = 1 P.us = f == 0 and .2 or 1 P.no = f == 0 and -10 or 0
	elseif an == "pstryk" then P.r = f == 0 and { 80, 0, 60 } or { 92, 0, 0 } P.l = { 20, 40, 60 } P.oc = 1 P.tu = f == 0 and -14 or 16 P.pr = 10 P.us = .3
	elseif an == "znak" then P.r, P.l = { 150, 40 + s4 * 6, 10 }, { 150, 40 - s4 * 6, 10 } P.oc = 0 P.us = .6 P.gt = -10 P.odd = 1 + s4 * .4
	elseif an == "rzuca" then P.r = f == 0 and { 200, 16, 30 } or { 80, 0, 0 } P.l = { 60, 40, 30 } P.pr = f == 0 and -12 or 22 P.us = 1 P.oc = 1
	elseif an == "ryczy" then P.r, P.l = { 130 + s4 * 8, 50, 40 }, { 130 - s4 * 8, 50, 40 } P.us = 1.3 P.oc = 1 P.gt = -16 P.pr = -8 P.odd = 1.4
	elseif an == "tyl" then P.gr = ({ 180, 120, 50, 0 })[f + 1] P.r, P.l = { 150, 4, 40 }, { 150, 4, 40 } P.oc = 3 if f == 3 then P.r, P.l = { 14, 40, 26 }, { 14, 40, 26 } end
	elseif an == "oglusz" then P.no = f == 0 and 9 or -9 P.gb = f == 0 and -26 or 26 P.gr = f == 0 and 30 or -30 P.oc = 2 P.us = .8 P.r, P.l = { 0, 10, 0 }, { 0, 10, 0 } P.pr = 12 P.odd = -.3 end
	return P
end
-- pek: 1 = popękany (ostatnia faza), br = prawa dłoń biega osobno
function Bo.golem(rot, an, f, pek, br)
	local o = R.model(rot, 2.2)
	if an == "sterta" then -- 0 lekko rozsunięty .. 3 kupka gruzu
		local e = f / 3 local z = function(a, b) return a + (b - a) * e end
		for i, q in { { -4, 1, 0, 4.6, 3, SK }, { 4, -1, 0, 4.4, 2.8, SK }, { 0, 3.6, 0, 5, 3, KA }, { -6.6, -2, z(5, 0), 4.6, 3.4, KA }, { 6.4, 2, z(5, 0), 4.6, 3.4, KA }, { 1, -4, z(3, 0), 5, 3, SK }, { 0, 0, z(6, 1.8), 9.6, 3.6, KA }, { -1, .6, z(10, 4.8), 7.4, 3, KA } } do kr(o, q[1] * (1 + e * .25), q[2] * (1 + e * .25), q[3], q[4], q[5], q[6]) if i % 3 == 0 then o:m(q[1], q[2], q[3] + q[5], q[4] * .5, q[4] * .5, .5, MO) end end
		local h = o:at(e * .1, -.1, z(1.5, .72), e * 24, 1, 0, e * -14) glowaW(h, e > .6 and 4 or 3, e > .6 and 0 or .8)
		return R.duszek(o, { prog = .8, hatch = true })
	end
	local P = poza(an, f)
	for q = -1, 1, 2 do local n = q > 0 and P.nr or P.nl kr(o, q * 3.6, -n * .5, n, 5, 2.8, SJ, 5.6) o:m(q * 3.6, -2.4 - n * .5, n + .2, 3, 1, 1, SJ) kr(o, q * 3.3, -n * .2, 2.9 + n * .8, 3.8, 2.4, CI) end
	local b = o:at(0, 0, P.z * .1, P.tu, 1, P.pr, P.no) local d = P.odd
	kr(b, 0, 0, 5.2, 7, 2.2, CI) kr(b, 0, 0, 7.4 + d * .4, 10, 3.2, KA, 8) kr(b, 0, 0, 10.6 + d * .8, 12.6, 4, KA, 9.4) kr(b, 0, .3, 14.4 + d, 9, 1.4, CI, 7.4)
	-- znaki na piersi, mech na barkach
	for i, w in { 4.4, 2, 4.4 } do b:m(0, -4.8, 9.6 + i * 1.5 + d * .8, w, .5, .8, ZN) end
	for q = -1, 1, 2 do b:m(q * 4.2, .4, 14.4 + d * .8, 3, 4, .7, MO) b:m(q * 5.4, -3.6, 12 + d * .8, 1.4, 1, 2.6, q > 0 and ML or MO) end b:m(-2, -4.5, 7.2 + d * .4, 2.4, .6, 1.2, ML)
	if pek > 0 then for i, q in { { -3, 8, 30 }, { 3.4, 12, -40 }, { 2, 8.4, 60 } } do b:at(q[1] * .1, -.47, q[2] * .1, 0, 1, 0, q[3]):m(0, 0, -1.4, .5, .6, 3, ZN) end end
	reka(b, 1, P.r, br) local l = reka(b, -1, P.l, false)
	if P.reka then glowaW(l:at(0, -.1, -1.75, 180, 1, 180), 3, 1) end
	if P.gl then glowaW(b:at(0, -.08, 1.62 + d * .13, P.gr, 1, P.gt, P.gb), P.oc, P.us) else kr(b, 0, 0, 15.6, 4, .4, INK) end
	if an == "oglusz" then for i = 0, 3 do local a = i * pi / 2 + f * .7 o:m(cos(a) * 7, sin(a) * 7, 26 + i % 2, 1.5, 1.5, 1.5, i % 2 == 0 and PAL.blyskj or PAP) end end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- sama głowa: obr = 0..7 toczy się, 8 = leży i mruga, 9 = unosi się wściekła
function Bo.glowa(rot, f)
	local o = R.model(rot, 2.2)
	if f < 8 then glowaW(o:at(0, 0, .46, 0, 1, f * 45):at(0, 0, -.42), 3, 1) else glowaW(o:at(0, 0, f == 8 and .14 or .5, 0, 1, f == 8 and -8 or 0, f == 8 and 14 or 0), f == 8 and 3 or 1, 1) end
	return R.duszek(o, { prog = .7, hatch = true })
end
-- menhir z domina: q 0-2 wyrasta, 3 stoi, 4-6 przewraca się do przodu; zn = świeci i można go obrócić
function Bo.glaz(rot, q, zn)
	local o = R.model(rot, 2.2)
	local h = q < 3 and ({ .25, .55, .85 })[q + 1] or 1
	local b = o:at(0, 0, .05, 0, 1, ({ 24, 58, 86 })[q - 3] or 0)
	kr(o, 0, 0, 0, 8, 1.2, q < 3 and PAL.l5sciol or SK)
	b:m(0, 0, 0, 6.6, 5, 13 * h, KA) b:m(.3, 0, 13 * h, 5.6, 4.4, 7 * h, KA) b:m(.3, .2, 20 * h, 4, 3.4, 1.4, SK) b:m(-1.4, .3, 19.6 * h, 2.6, 3.6, 1.2, MO) b:m(3.2, -1, 4 * h, 1, 3.4, 5 * h, zn and ZN or MO)
	for i, w in { 3.6, 1.8, 3.6 } do for y = -1, 1, 2 do b:m(0, y * 2.6, (4 + i * 2.6) * h, w, .4, 1, zn and ZN or PAL.blyskj) end end
	if zn then b:m(0, -2.5, 14 * h, 4.4, .5, 3.4, SJ) for e = -1, 1, 2 do b:m(e * 1.1, -2.8, 15.2 * h, .9, .5, 1.3, ZN) end b:m(0, -2.8, 14.2 * h, 1.8, .4, .6, INK) end
	return R.duszek(o, { prog = .7, hatch = true })
end
-- dłoń biegnąca na palcach: f 0-3 biegnie, 4 pięść w górze, 5 pięść na ziemi
function Bo.dlon(rot, f)
	local o = R.model(rot, 2.2)
	if f > 3 then local z = f == 4 and 7 or 0 kr(o, 0, 0, z, 6, 4, SK) kr(o, 0, .6, z + 3.8, 4.4, 2.4, KA) for i = -1, 1 do o:m(i * 1.8, -2.4, z + .4, 1.6, 1.8, 2.6, KA) end o:m(0, 0, z + 6, 3, 3, .6, MO) return R.duszek(o, { prog = .6, hatch = true }) end
	for i = -1, 1 do local s = sin((f / 4 + (i + 1) / 3) * 2 * pi) o:m(i * 1.9, -2 + s * 1.2, max(0, s) * 1.2, 1.5, 1.6, 3.6, KA) end for q = -1, 1, 2 do local s = sin((f / 4 + q * .3) * 2 * pi) o:m(q * 2.8, 1 + s, max(0, s), 1.5, 1.6, 3.4, KA) end
	kr(o, 0, .3, 3.2, 6, 3, SK) kr(o, 0, 1.6, 5.6, 4.2, 2.4, KA) o:m(0, -2.6, 4, 2.6, .5, .9, ZN) o:m(0, 1.6, 7.9, 3, 3, .6, MO)
	return R.duszek(o, { prog = .6, hatch = true })
end
-- ROCK LOBSTER: homar z kamieni. f 0-3 stoi, 4-7 idzie, 8 szczypce szeroko, 9 klaps, 10 skok ogonem w tył
function Bo.homar(rot, f)
	local o = R.model(rot, 1.75)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1] if f > 7 then s4 = 0 end
	local wy = f == 10
	for i = 0, 3 do local y = 1 + i * 2.3 kr(o, 0, y, 1 + (wy and i * -.2 or i * .15 + (i % 2) * .2), 5.2 - i * .7, 2.6 - i * .3, i % 2 == 0 and KA or SK) end
	local t = o:at(0, .96, wy and .02 or .2, 0, 1, wy and -46 or 24) for q = -1, 1 do t:at(q * .06, 0, 0, q * 28):m(0, 2.2, 0, 2.6, 4.6, .9, q == 0 and PAL.l5lisj or PAL.l5lis) end
	kr(o, 0, -1.6, 1.2, 6, 3.2, KA) o:m(.4, -1, 4.2, 3.4, 3, .6, MO) for q = -1, 1, 2 do o:m(q * 1.4, -4, 3.6, 1, 1, 1.8, SK) o:m(q * 1.4, -4.3, 5, 1.3, 1.1, 1.3, PAP) o:m(q * 1.4, -4.9, 5.2, .7, .4, .8, INK) end
	for q = -1, 1, 2 do for i = 0, 2 do local s = f > 3 and f < 8 and sin((f / 4 + i / 3 + (q > 0 and .5 or 0)) * 2 * pi) or 0 o:m(q * 3.8, -1 + i * 2 + s * .7, max(0, s) * .8, 2.4, .9, 1.4, SK) end local a = o:at(q * .1, -.46, .44, 0, 1, 40 + s4 * 6, q * 24) a:m(0, 0, 0, .4, .4, 6, PAL.l5lis) end
	for q = -1, 1, 2 do
		local wz = f == 8 and 62 or f == 9 and -18 or wy and 10 or 24 + s4 * 4
		local a = o:at(q * .3, -.26, .3, q * -wz) a:m(0, -2, -.4, 1.8, 4, 1.8, SK) local c = a:at(0, -.4, 0, q * wz * .55) c:m(0, -2, -1, 4.6, 4.4, 3.4, PAL.l5lis) c:m(q * 1.4, -5.6, -.8, 1.9, 4.2, 3, PAL.l5lis) c:m(q * -1.5, -5, f == 8 and 1 or 0, 1.6, 3.4, 2.2, PAL.l5lisj) c:m(0, -1.8, 2.3, 3, 2.6, .5, MO)
	end
	return R.duszek(o, { prog = .6, hatch = true })
end
-- ---------- obrazki tego, co lata ----------
function Bo.POC.l5pglz(f) local o = R.model(45, 2.2) local b = o:at(0, 0, .26, 0, 1, f * 45) kr(b, 0, 0, -2.6, 4.6, 5.2, CI) kr(b, .3, 0, -1.7, 5.8, 3.2, KA) b:m(-1, 2.3, -.8, 2.8, 1.2, 2.2, MO) b:m(1.4, -2.2, 0, 2.2, 1.4, 1.8, SJ) return R.duszek(o, { prog = .5 }) end
function Bo.POC.l5pkam(f) local o = R.model(45 * f, 1.8) kr(o, 0, 0, .2, 3, 2.4, f % 2 == 0 and KA or SK) o:m(0, 0, 2.4, 1.6, 1.6, .5, SJ) return R.duszek(o, { prog = .4 }) end
-- cztery znaki: łapka, rybka, księżyc, słońce
local function znakW(b, i, k)
	if i == 0 then b:m(0, 0, -1.6, 3.6, .8, 2.6, k) for q, e in { [-1.9] = .6, [-.7] = 1.7, [.7] = 1.7, [1.9] = .6 } do b:m(q, 0, e, 1.1, .8, 1.3, k) end
	elseif i == 1 then b:m(-.6, 0, -1.2, 3.6, .8, 2.4, k) b:m(-2.4, 0, -.7, 1, .8, 1.4, k) b:m(1.8, 0, -.6, 1.2, .8, 1.2, k) b:m(2.8, 0, -1.5, 1.1, .8, 3, k) b:m(-1.6, -.2, .1, .6, .8, .6, INK)
	elseif i == 2 then b:m(-1.2, 0, -2.4, 1.8, .8, 4.8, k) b:m(.2, 0, -3, 2.2, .8, 1.6, k) b:m(.2, 0, 1.4, 2.2, .8, 1.6, k) b:m(1.6, 0, -2.6, 1, .8, .9, k) b:m(1.6, 0, 1.7, 1, .8, .9, k)
	else b:m(0, 0, -1.3, 2.6, .8, 2.6, k) for a = 0, 7 do b:at(0, 0, 0, 0, 1, 0, a * 45):m(0, 0, 2, .8, .8, 1.3, k) end end
end
function Bo.znak(i, f) local o = R.model(45, 2.2) local b = o:at(0, 0, .5) b:m(0, .4, -4.2, 8.4, .7, 8.4, SK) b:m(0, .2, -3.7, 7.4, .7, 7.4, INK) znakW(b:at(0, -.02, 0, 0, 1.15), i, f == 0 and ZN or PAP) return R.duszek(o, { prog = .4 }) end
-- ptaszek, który siada na głowie: 0, 1 leci, 2 siedzi
function Bo.POC.l5pptak(f) local o = R.model(60, 1.8) kr(o, 0, 0, 0, 2.6, 2, PAL.niebj) o:m(0, -1, 1.8, 1.8, 1.8, 1.6, PAL.niebj) o:m(0, -2.1, 2.2, .7, .7, .5, PAL.zloto) o:m(-.5, -1.9, 2.7, .4, .3, .5, INK) o:m(.5, -1.9, 2.7, .4, .3, .5, INK) o:m(0, 1.8, .8, 1, 1.8, .6, PAL.nieb) if f < 2 then for q = -1, 1, 2 do o:m(q * 2.2, 0, f == 0 and 1.8 or .6, 2.4, 1.6, .5, PAL.nieb) end end return R.duszek(o, { prog = .4 }) end
-- ---------- liczby ----------
Bo.T = {
	l5pgolem = { n = "OLD STONEFACE", hp = 104000, bije = 3.3, exp = 165, zl = { 218, 288 }, r = 2.1, wys = 6, pas = 8.6, prog = 32, hoj = 5, od = 30, odr = .01, panc = 35, zyw = 20, boss = true, kol = { KA, SK, SJ, MO } },
	l5pmen = { n = "LOOSE MENHIR", hp = 400000, exp = 0, zl = { 0, 0 }, r = 1.2, wys = 4, pas = 6, prog = 99, hoj = 0, od = 0, go = 0, re = 0, odr = 0, kol = { KA, SK, ZN } },
	l5pdlon = { n = "HELPING HAND", hp = 3000, bije = 3.3, exp = 0, zl = { 2, 5 }, r = 1, wys = 1.8, pas = 3, prog = 12, hoj = 0, od = 40, go = 60, re = 0, odr = .4, panc = 20, kol = { KA, SK, MO } },
	l5phomar = { n = "ROCK LOBSTER", hp = 290, exp = 62, zl = { 15, 23 }, r = 1, wys = 1.8, pas = 3, prog = 12, hoj = 2, od = 20, go = 38, re = .3, odr = .25, panc = 30, glos = { "rozpad", .5, 1.5 }, kol = { KA, SK, PAL.l5lis } },
}
Bo.STANY = { "l5pkula", "l5pdsr", "l5pdomi", "l5pskl", "l5prun", "l5prek", "l5porb", "l5pobr", "l5psci", "l5pszcz", "l5pogon" }
local u32 = function(k) return R.u32(R.hx(k)) end
local VK, POWR = 20, { .9, .75, .6 } -- kula: jak szybko się toczy i jak długo głowa leży, zanim wróci
local ND, RD, KD, RW, STD = 9, 8.6, 5, 4.2, { .44, .38, .33 } -- domino: ile menhirów, promień kręgu, który jest luźny, gdzie stoi ten w środku, co ile pada następny
local RZ, RP, CZR, IR = 8, 2.7, { 2.7, 2.3, 2 }, { 2, 3, 3 } -- znaki: jak daleko płyty, jak duże, czas na dojście, ile razy
local NORB = 7
local PERM = { { 0, 1, 2, 3 }, { 2, 0, 3, 1 }, { 3, 2, 1, 0 }, { 1, 3, 0, 2 }, { 0, 3, 1, 2 }, { 2, 1, 3, 0 }, { 3, 0, 2, 1 }, { 1, 2, 0, 3 } }
local function kat0(w) return (floor(w.faza) % 8) * 45 end
local function punkt(x, y, a, r) local q = math.rad(a) return x + sin(q) * r, y - cos(q) * r end
-- gdzie jest głowa, gdy toczy się jak kula: droga od golema i obrót
local function kula(t, dl, fa) local a, b = .75 + dl / VK, POWR[fa] if t < .75 then return nil elseif t < a then return (t - .75) * VK, 1 elseif t < a + b then return dl, 0 elseif t < a + b + dl / VK then return dl - (t - a - b) * VK, -1 end end

-- ---------- ruch ----------
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, idz, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.idz, N.nowyStan, N.sila, N.los, N.sypnij
	local Z = W.nar(N)
	local w2, dojdzie, dalej, odpocznij = Z.w2, Z.dojdzie, Z.dalej, Z.odpocznij
	local PYL = { KA, SK, SJ }
	local A = {}
	Bo.G, Bo.kot, Bo.Be, Bo.sila, Bo.sypnij, Bo.Z = G, kot, Be, sila, sypnij, Z
	-- zwykły atak: zdejmuje głowę i rzuca nią jak kulą do kręgli; głowa leży, a potem wraca tą samą drogą. Bez głowy golem niczego nie widzi
	function A.l5pkula(w, dt, dx, dy, d, fa, p)
		if w.t < .38 then obrot(w, G.cel(w, dx, dy), 520 * dt) if not p.g then p.g = true G.dzwiek("g_kamien", .9, 1.2) end return end
		if not p.dl then
			w.rot = G.kat(dx + G.zx(w, .3), dy + G.zy(w, .3)) p.dl = max(5, Z.brzeg(w.x, w.y, w.rot, 15))
			for i = 0, floor(p.dl / 3) do local x, y = w2(w.x, w.y, w.rot, 1.4 + i * 3) Be.pas(x, y, w.rot, min(3, p.dl - i * 3), 1.2, .4 + i * 3 / VK, sila(w, 25, 30), w) end
		end
		if w.t > .75 and not p.r then p.r = true G.dzwiek("g_turla", 1.2, .8) G.dzwiek("rzut", 1, .7) G.wstrzas(3) end
		local a, b = .75 + p.dl / VK, POWR[fa]
		if w.t > a and not p.k then p.k = true G.dzwiek("g_kamien", 1.1, .9) G.dzwiek("drewno", .8, 1.3) G.wstrzas(4) local x, y = w2(w.x, w.y, w.rot, p.dl) sypnij(x, y, 1.2, 10, PYL, 7) end
		if w.t > a + b - .5 and not p.w then p.w = true for i = 0, floor(p.dl / 3) do local x, y = w2(w.x, w.y, w.rot, p.dl + 1 - i * 3) Be.pas(x, y, w.rot + 180, 3, 1.2, .5 + i * 3 / VK, sila(w, 25, 30), w) end end
		if w.t > a + b and not p.z then p.z = true G.dzwiek("g_turla", 1.2, 1) end
		if w.t > a + b + p.dl / VK + .25 then G.dzwiek("g_kamien", .8, 1.4) odpocznij(w) end
	end
	-- DOMINO: krąg menhirów wali się jeden na drugi. Luźny (świecący) można uderzyć: obraca się do środka i domino kończy się na golemie
	function A.l5pdsr(w, dt, dx, dy, d, fa, p)
		if not p.x0 then p.x0, p.y0 = w.x, w.y end
		local X, Y = w.dx - w.x, w.dy - w.y local e = sqrt(X * X + Y * Y)
		if e > .4 and w.t < 1.6 then w.rot = G.kat(X, Y) G.rusz(w, X / e * min(11, e / dt) * dt, Y / e * min(11, e / dt) * dt) return end
		w.x, w.y = w.dx, w.dy w.faza = floor(((G.kat(kot.x - w.x, kot.y - w.y) - KD * 40 + 720 + los(-30, 30)) % 360) / 45 + .5) % 8 dalej(w, "l5pdomi")
	end
	function A.l5pdomi(w, dt, dx, dy, d, fa, p)
		local a0, T0 = kat0(w), 1.75 local ST = STD[fa]
		w.x, w.y = w.dx, w.dy
		local function m(i) return punkt(w.dx, w.dy, a0 + i * 360 / ND, RD) end
		if not p.g then
			p.g, p.l = true, {} G.dzwiek("grzeb", 1.3, .6) G.dzwiek("g_kamien", 1.2, .6) G.wstrzas(6)
			for i = 0, ND - 1 do local x, y = m(i) sypnij(x, y, 1.2, 8, PYL, 7) end
			local x, y = m(KD) local v = N.przywolaj(w, 1, "l5pmen") if v then v.x, v.y, v.dx, v.dy = x, y, x, y v.rot = (a0 + KD * 40 + 110) % 360 p.v = v end
		end
		if w.t > .8 and not p.o then
			p.o = true
			for i = 0, ND - 1 do local x, y = m(i) local X, Y = m(i + 1) p.l[i] = Be.pas(x, y, G.kat(X - x, Y - y), 6, 1.35, T0 + i * ST + .24 - w.t, sila(w, 26, 32), w, function(X, Y) G.dzwiek("g_kamien", 1.1, .8 + i * .05) G.wstrzas(4) sypnij(X, Y, 1.4, 7, PYL, 7) end) end
		end
		w.rot = w.t < T0 and (a0 % 360) or w.rot if w.t > T0 then obrot(w, G.cel(w, dx, dy), 200 * dt) end
		if w.t > T0 - .22 and not p.f then p.f = true local x, y = m(0) G.dzwiek("rzut", .9, 1.2) Z.poc({ typ = "l5pkam", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = x, Y = y, dl = .24 }) end
		-- uderzony luźny menhir: reszta kręgu już nie padnie, za to padnie ten w środku
		if p.v and p.v.stan == "l5pobr" and p.o and not p.ob and w.t < T0 + KD * ST then
			p.ob = true for i = KD, ND - 1 do local j = table.find(Be.strefy, p.l[i]) if j then table.remove(Be.strefy, j) end end
			local a = a0 + KD * 40 local x, y = m(KD) local X, Y = punkt(w.dx, w.dy, a, RW) Be.pas(x, y, a + 180, 5, 1.35, T0 + KD * ST + .24 - w.t, sila(w, 26, 32), w) Be.pas(X, Y, a + 180, 4, 1.35, T0 + KD * ST + .24 + ST - w.t, sila(w, 26, 32), w)
		end
		if fa > 1 and w.t > T0 and (p.n or 0) < fa and w.t > T0 + .7 * (p.n or 0) + .5 then p.n = (p.n or 0) + 1 local a = G.kat(dx + G.zx(w, .3), dy + G.zy(w, .3)) G.dzwiek("rzut", .7, 1) for i = -1, 1 do local u, v = G.kier(a + i * 22) Z.poc({ typ = "l5pkam", x = w.x + u * 2, y = w.y + v * 2, z = 1, vx = u * 10, vy = v * 10, dl = 1.4, r = .85, dmg = sila(w, 16, 20), kto = w }) end end
		if p.ob and w.t > T0 + KD * ST + .3 + ST then
			if p.v then Z.usun(p.v) end G.dzwiek("wielkie", 1.3, .7) G.dzwiek("rozpad", 1.2, .8) G.wstrzas(10) sypnij(w.x, w.y, 2.6, 34, PYL, 10) Z.ogl(w, 4.2) return
		end
		if not p.ob and w.t > T0 + (ND - 1) * ST + .5 then
			if p.v then Z.usun(p.v) end G.dzwiek("wielkie", 1.1, .8) G.wstrzas(7) Be.fala(w.dx, w.dy, 2, 13, 11, sila(w, 20, 25), w) odpocznij(w, .9)
		end
	end
	-- SKŁADANKA: rozsypuje się, głazy wskakują dookoła kotka i toczą się do środka; tam golem składa się na nowo
	function A.l5pskl(w, dt, dx, dy, d, fa, p)
		if w.t < .45 then if not p.g then p.g = true G.dzwiek("rozpad", 1.3, .7) G.wstrzas(5) sypnij(w.x, w.y, 2, 18, PYL, 7) end return end
		if not p.X then
			p.X, p.Y = dojdzie(w.x, w.y, kot.x + G.zx(w, .3), kot.y + G.zy(w, .3)) p.a = los(0, 60) p.x0, p.y0 = w.x, w.y
			for i = 0, 5 do
				local a = p.a + i * 60 local x, y = w2(p.X, p.Y, a, 7.4)
				Z.poc({ typ = "l5pglz", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = x, Y = y, dl = .5, po = function(X, Y) sypnij(X, Y, .8, 5, PYL, 5) Z.poc({ typ = "l5pglz", x = X, y = Y, dl = .42, stoi = true, kto = w }) end })
				Be.pas(x, y, a + 180, 7, .95, 1.15, sila(w, 22, 27), w)
			end
			w.x, w.y = p.X, p.Y
		end
		if w.t > 1.36 and not p.t then p.t = true G.dzwiek("g_turla", 1.2, 1.2) for i = 0, 5 do local u, v = G.kier(p.a + i * 60) Z.poc({ typ = "l5pglz", x = p.X + u * 7.4, y = p.Y + v * 7.4, z = .1, vx = -u * 23, vy = -v * 23, dl = .3, r = .1, kto = w }) end end
		if w.t > 1.62 and not p.b then p.b = true G.dzwiek("g_kamien", 1.2, .7) sypnij(p.X, p.Y, 1.6, 14, PYL, 7) Be.strefa(p.X, p.Y, 3.6, .75, sila(w, 27, 33), w, function(X, Y) G.dzwiek("wielkie", 1.1, .9) G.wstrzas(8) sypnij(X, Y, 2.6, 24, PYL, 10) end) end
		if w.t > 2.65 then p.k = (p.k or 0) + 1 if fa > 1 and p.k < fa then p.X, p.t, p.b, p.g = nil, nil, nil, nil dalej(w, "l5pskl") else odpocznij(w, .2) end end
	end
	-- ZNAKI: trzyma nad głową znak; bezpiecznie jest tylko na płycie z takim samym (liczy to u siebie każdy gracz, Bo.krok)
	function A.l5prun(w, dt, dx, dy, d, fa, p)
		if not p.ok then
			local X, Y = w.dx - w.x, w.dy - w.y local e = sqrt(X * X + Y * Y)
			if e > .4 and (p.id or 0) < 1.4 then p.id = (p.id or 0) + dt w.t = 0 w.rot = G.kat(X, Y) G.rusz(w, X / e * min(12, e / dt) * dt, Y / e * min(12, e / dt) * dt) return end
			p.ok, p.k = true, 0 w.faza = g:NextInteger(0, 7) w.t = 0
		end
		obrot(w, 45, 500 * dt)
		if not p.d then p.d = true G.dzwiek("rzrozdzka", 1, .7) G.dzwiek("g_gong", .7, 1.3) end
		if w.t > CZR[fa] and not p.b then p.b = true G.dzwiek("grom", 1, 1.1) G.wstrzas(8) for i = 1, 26 do local x, y = w2(w.dx, w.dy, los(0, 360), los(3, 15)) sypnij(x, y, .8, 3, { ZN, PAP, KA }, 8) end end
		if w.t > CZR[fa] + .55 then p.k += 1 p.d, p.b = nil, nil if p.k < IR[fa] then local s = floor(w.faza) w.faza = (s + g:NextInteger(1, 7)) % 8 dalej(w, "l5prun") else odpocznij(w, .5) end end
	end
	-- DŁOŃ: odrywa sobie rękę i rzuca; ręka biega za kotkiem na palcach i wali pięścią, dopóki ktoś jej nie rozbije
	function A.l5prek(w, dt, dx, dy, d, fa, p)
		if #Z.slugi(w, "l5pdlon") > 0 and not p.r then odpocznij(w) return end
		obrot(w, G.cel(w, dx, dy), 400 * dt)
		if w.t > .5 and not p.r then
			p.r = true G.dzwiek("rzut", 1.1, .7) G.dzwiek("g_kamien", .8, 1.3) local v = N.przywolaj(w, 1, "l5pdlon")
			if v then local a = G.kat(dx, dy) v.x, v.y = dojdzie(w.x, w.y, w2(w.x, w.y, a, max(3, d - 2))) v.dx, v.dy = w.dx, w.dy v.mhp = max(600, w.mhp * .028) v.hp = v.mhp v.odp = .6 sypnij(v.x, v.y, 1, 10, PYL, 7) end
		end
		if w.t > 1.1 then odpocznij(w) end
	end
	-- WIR GŁAZÓW: ciało krąży wokół głowy raz szeroko, raz ciasno, a głowa sunie do kotka (szkodę liczy Bo.krok)
	function A.l5porb(w, dt, dx, dy, d, fa, p)
		if not p.g then p.g = true G.dzwiek("rozpad", 1.2, .9) G.dzwiek("g_wiatr", 1, .8) end
		w.z = min(.6, w.t) obrot(w, G.cel(w, dx, dy), 400 * dt)
		if w.t > .6 and w.t < 5 and d > 1.2 then G.rusz(w, dx / d * 2.6 * dt, dy / d * 2.6 * dt) end
		local i = floor(w.t / .55) if i ~= p.i then p.i = i G.dzwiek("g_turla", .6, 1 + (i % 3) * .1) end
		if w.t > 5 and not p.r then p.r = true G.dzwiek("rzut", 1.1, .8) G.wstrzas(5) for i = 0, NORB - 1 do local u, v = G.kier(w.t * 150 + i * 360 / NORB) Z.poc({ typ = "l5pglz", x = w.x + u * 2.6, y = w.y + v * 2.6, z = .6, vx = u * 11, vy = v * 11, dl = 1.3, r = 1, dmg = sila(w, 20, 25), kto = w }) end end
		if w.t > 5.9 then w.z = 0 G.dzwiek("g_kamien", 1, .9) odpocznij(w, .4) end
	end
	Bo.RU.l5pgolem = Z.boss({
		A = A, v = 3.9, stop = 4.2, ob = 230, krok = function(w) G.dzwiek("g_kroki", .7, .7) G.wstrzas(1.5) end,
		nie = { oglusz = true, l5pkula = true, l5pdsr = true, l5pdomi = true, l5pskl = true, l5prun = true, l5porb = true }, sprz = function(w) w.z = 0 end,
		po = { [2] = "l5prek", [3] = "l5porb" }, ryk = function(w) G.dzwiek("g_goliat", 1.2, .8) end,
		L = { { "l5pkula", 0, 40, 6 }, { "l5pdsr", 0, 40, 9, 1, 25, 5 }, { "l5pskl", 0, 40, 5, 1, 12, 1 }, { "l5prun", 0, 40, 5, 1, 22, 12 }, { "l5prek", 0, 40, 6, 2, 16 }, { "l5porb", 0, 40, 6, 3, 18 } },
	})
	-- luźny menhir: uderzony obraca się do środka; życia nie traci
	function Bo.RU.l5pmen(w, dt)
		w.t += dt w.x, w.y = w.dx, w.dy
		if not w.pan or w.pan.hp <= 0 or w.pan.stan ~= "l5pdomi" and w.t > 1 then Z.usun(w) return end
		if w.hp < w.mhp then w.hp = w.mhp if w.stan ~= "l5pobr" and w.pan.t > .8 then nowyStan(w, "l5pobr") w.rot = G.kat(w.pan.x - w.x, w.pan.y - w.y) G.dzwiek("g_kamien", 1.2, 1.3) G.dzwiek("rzrozdzka", 1, 1.2) G.wstrzas(4) sypnij(w.x, w.y, 1.4, 14, { ZN, SJ, PAP }, 8) end end
		if w.stan ~= "l5pobr" then w.stan = "stoi" end
	end
	-- dłoń: dobiega, staje na nadgarstku i wali pięścią
	function Bo.RU.l5pdlon(w, dt, dx, dy, d)
		w.t += dt w.l5w = (w.l5w or 0) + dt
		if not w.pan or w.pan.hp <= 0 then Z.usun(w) return end
		if w.l5w > 16 then sypnij(w.x, w.y, 1, 12, PYL, 7) Z.usun(w) return end
		if w.stan == "l5psci" then
			if not w.bum then w.bum = true Be.strefa(w.x, w.y, 2.3, .6, sila(w, 20, 25), w, function(X, Y) G.dzwiek("uderzenie", 1, .7) G.wstrzas(4) sypnij(X, Y, 1.6, 10, PYL, 8) end) end
			if w.t > 1.2 then w.bum = nil nowyStan(w, "stoi") w.odp = los(.5, 1) end return
		end
		w.odp = max(0, (w.odp or .5) - dt) obrot(w, G.cel(w, dx, dy), 500 * dt)
		if d < 2 and w.odp <= 0 then w.bum = nil nowyStan(w, "l5psci") return end
		if d > 1.4 then w.stan = "idzie" gonKota(w, dx, dy, 6, dt) local h = floor(w.faza / 2) if h ~= w.hop then w.hop = h G.dzwiek("g_nozki", .4, .8) end else w.stan = "stoi" end
	end
	-- ROCK LOBSTER: klaszcze szczypcami, a gdy ktoś podejdzie za blisko, odskakuje ogonem w tył i pryska kamykami
	function Bo.RU.l5phomar(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l5pszcz" then
			if not w.bum then w.bum = true w.rot = G.kat(dx + G.zx(w, .25), dy + G.zy(w, .25)) local x, y = w2(w.x, w.y, w.rot, 2.7) Be.strefa(x, y, 2, .62, sila(w, 21, 26), w, function(X, Y) G.dzwiek("g_trzask", .8, 1) sypnij(X, Y, .8, 5, PYL, 6) end) end
			if w.t > .5 and w.t < .62 then local x, y = G.kier(w.rot) G.rusz(w, x * 8 * dt, y * 8 * dt) end
			if w.t > 1.1 then w.bum = nil nowyStan(w, "stoi") w.odp = los(.7, 1.3) end
		elseif w.stan == "l5pogon" then
			if not w.bum then w.bum = true w.rot = G.kat(dx, dy) G.dzwiek("zryw", .6, 1.3) for i = -1, 1 do local u, v = G.kier(w.rot + i * 20) table.insert(poc, { typ = "l5pkam", x = w.x + u, y = w.y + v, z = .8, vx = u * 10, vy = v * 10, t = 0, dl = 1, r = .75, dmg = sila(w, 14, 18), kto = w }) end end
			if w.t < .32 then local x, y = G.kier(w.rot) G.rusz(w, -x * 15 * dt, -y * 15 * dt) end
			if w.t > .8 then w.bum = nil nowyStan(w, "stoi") w.odp, w.l5z = los(.4, .9), los(3, 5) end
		else
			if not gon then return true end
			w.odp, w.l5z = max(0, (w.odp or los(.2, .8)) - dt), max(0, (w.l5z or los(.5, 3)) - dt) obrot(w, G.cel(w, dx, dy), 300 * dt)
			if d < 3 and w.l5z <= 0 then w.bum = nil nowyStan(w, "l5pogon") return end
			if d < 4 and w.odp <= 0 then w.bum = nil nowyStan(w, "l5pszcz") return end
			if d > 2.6 then w.stan = "idzie" gonKota(w, dx, dy, 4.8, dt) else w.stan = "stoi" end
		end
	end
end

-- ---------- który obrazek ----------
local WR = {}
function Bo.nic() local o = R.model(0, 1) o:m(0, 0, 0, .4, .4, .4, INK) return R.duszek(o, { prog = 0 }) end
local function rysD(duszek, r, q, zn) return duszek(`l5pgla{r}{q}{zn and 1 or 0}`, Bo.glaz, r * 22.5, q, zn) end
function Bo.rysuj(w, duszek, czas, r)
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	if w.typ == "l5pmen" then local pt = w.pan and w.pan.t or t return rysD(duszek, r, t < .5 and min(2, floor(t / .17)) or st == "l5pobr" and w.pan and w.pan.stan == "l5pdomi" and pt > 1.75 + KD * STD[w.pan.fazaB or 1] and min(6, 4 + floor((pt - 1.75 - KD * STD[w.pan.fazaB or 1]) / .08)) or st ~= "l5pobr" and w.pan and w.pan.stan == "l5pdomi" and pt > 1.75 + KD * STD[w.pan.fazaB or 1] and min(6, 4 + floor((pt - 1.75 - KD * STD[w.pan.fazaB or 1]) / .08)) or 3, true) end
	if w.typ == "l5pdlon" then local f = st == "l5psci" and (t < .56 and 4 or 5) or floor(czas * 12) % 4 return duszek(`l5pdlo{r}{f}`, Bo.dlon, r * 22.5, f) end
	if w.typ == "l5phomar" then
		local f = st == "idzie" and 4 + floor(w.faza) % 4 or st == "l5pszcz" and (t < .56 and 8 or t < .85 and 9 or 0) or st == "l5pogon" and (t < .45 and 10 or 0) or floor(czas * 3 + w.x) % 4
		return duszek(`l5phom{r}{f}`, Bo.homar, r * 22.5, f)
	end
	local pek, br = fa > 2 and 1 or 0, false for _, v in WR do if v.typ == "l5pdlon" and v.hp > 0 then br = true break end end
	local an, f = "stoi", floor(czas * 3) % 4
	if st == "idzie" or st == "l5pdsr" then an, f = "idzie", floor(czas * 6) % 4
	elseif st == "scena" then an, f = w.an or "stoi", w.fr or f if an == "nic" then return duszek("l5pnic", Bo.nic) end
	elseif st == "l5pkula" then local dl = Bo.Z and Bo.Z.brzeg(w.x, w.y, w.rot, 15) or 12 local k = .75 + 2 * max(5, dl) / VK + POWR[fa] an, f = t < .3 and "zdejmuje" or t < .72 and "zamach" or t < 1.1 and "puszcza" or t < k and "maca" or "zdejmuje", t < 1.1 and 0 or t < k and floor(t * 7) % 4 or 0
	elseif st == "l5pdomi" then if t < .3 then an, f = "tupie", 0 elseif t < 1.3 then an, f = "tupie", 1 elseif t < 1.53 then an, f = "pstryk", 0 elseif t < 2.1 then an, f = "pstryk", 1 end
	elseif st == "l5pskl" then if t < .45 then an, f = "sterta", min(3, floor(t / .11)) elseif t < 1.62 then return duszek("l5pnic", Bo.nic) elseif t < 2.1 then an, f = "sterta", max(0, 3 - floor((t - 1.62) / .12)) elseif t < 2.36 then an, f = "tupie", 0 else an, f = "tupie", 1 end
	elseif st == "l5prun" then an, f = "znak", floor(t * 5) % 4
	elseif st == "l5prek" then an, f = "rzuca", t < .46 and 0 or 1
	elseif st == "l5porb" then if t < .5 then an, f = "sterta", min(1, floor(t / .25)) elseif t < 5.45 then local q = floor(t * 4) % 6 == 5 and 8 or 9 return duszek(`l5pglo{r}{q}`, Bo.glowa, r * 22.5, q) else an, f = "sterta", 1 end
	elseif st == "ryczy" then an, f = "ryczy", floor(czas * 8) % 4
	elseif st == "oglusz" then an, f = "oglusz", floor(t * 4) % 2 end
	return duszek(`l5pgol{an}{r}{f}{pek}{br and 1 or 0}`, Bo.golem, r * 22.5, an, f, pek, br)
end
-- ---------- u każdego gracza: znaki, wir głazów, głowa i menhiry ----------
local pat = W.patrz("l5pgolem")
local zn -- { ile czasu, czy już wybuchło, faza }
function Bo.czysc() Bo.w, zn, WR = nil, nil, {} end
local function plyta(w, i) return punkt(w.dx, w.dy, 45 + i * 90, RZ) end
local function ktory(w) return floor(w.faza) % 4 end
function Bo.krok(wrogowie, G, dt)
	local s = pat(wrogowie) local w, kot = s.w, Bo.kot
	Bo.w, WR = w, wrogowie
	if not w or w.hp <= 0 then zn = nil return end
	local st, fa = s.st, w.fazaB or 1
	if s.nowy then
		if st == "l5pdomi" then W.baner("DOMINOES!", "hit the glowing stone to turn it", PAL.l4blask)
		elseif st == "l5prun" then W.baner("STAND ON HIS SIGN!", "match the picture above his head", PAL.l4blask) zn = {}
		elseif st == "l5prek" then W.baner("NEED A HAND?", nil, PAL.l5zlo) end
	end
	if st == "l5prun" then
		zn = zn or {} if zn.t and s.t < zn.t - .5 then zn.b = nil end zn.t = s.t
		if s.t > CZR[fa] and not zn.b then
			zn.b = true local x, y local P = PERM[floor(w.faza) % 8 + 1] for i = 1, 4 do if P[i] == ktory(w) then x, y = plyta(w, i - 1) end end
			local a, b = kot.x - x, kot.y - y
			if a * a + b * b < (RP + .35) ^ 2 then G.dzwiek("rzrozdzka", 1, 1.4) Bo.sypnij(kot.x, kot.y, 1, 10, { ZN, PAP }, 6)
			elseif kot.hp > 0 and kot.niet <= 0 and (kot.x - w.dx) ^ 2 + (kot.y - w.dy) ^ 2 < 420 then G.boli(Bo.sila(w, 28, 34), 0, 0, 0, w) end
		end
	else zn = nil end
	if st == "l5porb" and s.t > .7 and s.t < 5 and kot.hp > 0 and kot.niet <= 0 and kot.anim ~= "zryw" then
		local ro = 2.6 + 3.8 * abs(sin((s.t - .7) * 1.2))
		for i = 0, NORB - 1 do local x, y = punkt(w.x, w.y, s.t * 150 + i * 360 / NORB, ro) local a, b = kot.x - x, kot.y - y local e = a * a + b * b if e < 1.35 then e = max(.1, sqrt(e)) G.boli(Bo.sila(w, 22, 27), a / e, b / e, 5, w) break end end
	end
end
function Bo.duszki(dodaj, duszek, czas)
	local w = Bo.w
	if not w or w.hp <= 0 then return end
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	if st == "l5pkula" then
		local d, k = kula(t, max(5, Bo.Z.brzeg(w.x, w.y, w.rot, 15)), fa)
		if d then local x, y = punkt(w.x, w.y, w.rot, d + 1) local r = floor(w.rot / 22.5 + .5) % 16 local f = k == 0 and 8 or floor(t * 14) % 8 if k < 0 then f = 7 - f end dodaj(duszek(`l5pglo{r}{f}`, Bo.glowa, r * 22.5, f), { x = x, y = y }, k == 0 and 0 or abs(sin(t * 9)) * .35) end
	elseif st == "l5pdomi" then
		local a0, ST = kat0(w), STD[fa] local ob = false for _, v in WR do if v.typ == "l5pmen" and v.stan == "l5pobr" then ob = true end end
		for i = 0, ND do if i ~= KD then
			local x, y = punkt(w.dx, w.dy, a0 + i * 360 / ND, RD) local X, Y = punkt(w.dx, w.dy, a0 + (i + 1) * 360 / ND, RD) local t0 = 1.75 + i * ST local stoi = ob and i > KD
			if i == ND then x, y = punkt(w.dx, w.dy, a0 + KD * 360 / ND, RW) X, Y = w.dx, w.dy t0 = 1.75 + (KD + 1) * ST stoi = not ob end
			local r = floor(Bo.G.kat(X - x, Y - y) / 22.5 + .5) % 16 local q = t < .5 and min(2, floor(t / .17)) or (stoi or t < t0) and 3 or min(6, 4 + floor((t - t0) / .08))
			dodaj(rysD(duszek, r, q, false), { x = x, y = y }, 0)
		end end
	elseif st == "l5prun" then dodaj(duszek("l5pzna" .. ktory(w) .. floor(czas * 6) % 2, Bo.znak, ktory(w), floor(czas * 6) % 2), { x = w.x - .1, y = w.y + .1 }, 5.9 + sin(czas * 5) * .12)
	elseif st == "l5porb" and t > .45 and t < 5 then
		local ro = (t < .7 and (t - .45) * 10 or 2.6 + 3.8 * abs(sin((t - .7) * 1.2)))
		for i = 0, NORB - 1 do local x, y = punkt(w.x, w.y, t * 150 + i * 360 / NORB, ro) local f = floor(t * 9 + i) % 8 dodaj(duszek("bel5pglz" .. f, Bo.POC.l5pglz, f), { x = x, y = y }, .5 + sin(t * 4 + i) * .25) end
	end
end
-- znak narysowany kółkami i kreskami na płycie
local function rysZnak(ekran, O, x, y, i, c, k)
	local function kr_(a, b, r) local X, Y = ekran(x + a * 1.5, y + b * 1.5) O.krag(X, Y, r * 1.5, 1, c) end
	if i == 0 then kr_(.35, .35, .75) kr_(-.75, .3, .34) kr_(-.6, -.6, .34) kr_(.3, -.75, .34) kr_(1.05, -.4, .28)
	elseif i == 1 then kr_(-.5, .5, .62) kr_(0, 0, .72) kr_(.4, -.4, .5) kr_(.95, -.5, .3) kr_(.5, -.95, .3) kr_(1.15, -1.15, .34)
	elseif i == 2 then for q = -3, 3 do local a = math.rad(225 + q * 27) kr_(cos(a) * .95 + .2, sin(a) * .95 + .2, .46 - abs(q) * .08) end
	else kr_(0, 0, .62) for q = 0, 7 do local a = q * pi / 4 kr_(cos(a) * 1.25, sin(a) * 1.25, .24) end end
end
function Bo.podloga(ekran, O)
	local w = Bo.w
	if not w or w.hp <= 0 then return end
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	if st == "l5prun" then
		local T = CZR[fa] local e = min(1, t / T) local X, Y = ekran(w.dx, w.dy)
		if t < T then O.krag(X, Y, 19 * e, .16, O.c(PAL.czer)) O.krag(X, Y, 19, 0, O.c(PAL.czer)) end
		local P = PERM[floor(w.faza) % 8 + 1]
		for i = 0, 3 do local x, y = plyta(w, i) local X, Y = ekran(x, y) local dobra = P[i + 1] == ktory(w) and t > T O.krag(X, Y, RP + .3, 1, O.c(SJ)) O.krag(X, Y, RP, 1, O.c(PAL.kanal)) O.krag(X, Y, RP + .3, 0, O.c(dobra and ZN or PAP)) rysZnak(ekran, O, x, y, P[i + 1], O.c(t > T and not dobra and PAL.kanalj or ZN)) end
	elseif st == "l5pdomi" then
		-- dokąd przewróci się luźny menhir
		for _, v in WR do if v.typ == "l5pmen" and v.hp > 0 and t > .5 and t < 1.75 + KD * STD[fa] then
			local X, Y = ekran(v.x, v.y) local e = (t * 1.6) % 1 O.krag(X, Y, 1.5 + e * 1.3, 0, O.c(ZN))
			for i = 1, 4 do local x, y = punkt(v.x, v.y, v.rot, 1.2 + i * .8) local X, Y = ekran(x, y) O.krag(X, Y, .3 - i * .03, 1, O.c(ZN)) end
		end end
	elseif st == "l5porb" and t > .3 and t < 5 then local X, Y = ekran(w.x, w.y) O.krag(X, Y, 7.3, .08, O.c(PAL.czer)) O.krag(X, Y, 7.3, 0, O.c(PAL.czer)) end
end
Bo.POCISKI = { "l5pglz", "l5pkam" }
function Bo.pocisk(p) if p.typ == "l5pglz" then p.fr = function(q) return q.stoi and 0 or floor(q.t * 12) % 8 end else p.fr = function(q) return floor(q.t * 10) % 4 end end end

-- ---------- wejście na arenę ----------
-- na środku leży zwykła kupka kamieni; głazy wskakują na siebie, głowa siada tyłem naprzód, golem przekręca ją rękami i dopiero wtedy ryczy
Bo.SCENKA = { dl = 5, im = 3.2, f = function(w, t, N)
	local G = N.G
	w.stan, w.x, w.y, w.z, w.rot, w.ukr = "scena", w.dx, w.dy, 0, 45, nil
	if t < 1 then w.an, w.fr = "sterta", 3 if t > .5 and N.raz("chr") then G.dzwiek("g_kamien", .7, 1.4) N.pyl(w.x, w.y, 1.4, 6, { KA, MO }, 4) end
	elseif t < 1.6 then w.an, w.fr = "sterta", max(0, 3 - floor((t - 1) / .15)) if N.raz("s" .. floor(t / .15)) then G.dzwiek("g_kamien", 1, .8 + (t - 1) * .5) G.wstrzas(3) N.pyl(w.x, w.y, 2, 9, { KA, SK, SJ }, 6) end
	elseif t < 2.4 then w.an, w.fr = "tyl", 0 if N.raz("tyl") then G.dzwiek("uderzenie", 1, .7) G.wstrzas(4) end
	elseif t < 3 then w.an, w.fr = "tyl", t < 2.6 and 1 or t < 2.8 and 2 or 3 if N.raz("k" .. floor(t / .2)) then G.dzwiek("grzeb", 1, .7) end
	else w.an, w.fr = "ryczy", floor(t * 8) % 4 if N.raz("ryk") then G.dzwiek("g_goliat", 1.3, .8) G.wstrzas(9) G.krag(w.x, w.y, 8, .7) N.pyl(w.x, w.y, 2.6, 26, { KA, SK, MO }, 9) end end
end }
-- ---------- pokonany ----------
-- rozsypuje się na kupkę, głowa siada na wierzchu, wzdycha i zasypia; na trawie na czubku siada ptaszek
Bo.PADA = { dl = 5, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y, w.ukr = "scena", 45, 0, w.sx, w.sy, nil
	if t < 1.3 then w.an, w.fr = "oglusz", floor(t * 5) % 2 w.x += sin(t * 34) * .06
	else w.an, w.fr = "sterta", min(3, floor((t - 1.3) / .16)) if t < 1.95 and N.raz("p" .. floor(t / .16)) then G.dzwiek("g_kamien", 1.1, .9) G.dzwiek("rozpad", .8, .9) G.wstrzas(5) N.pyl(w.x, w.y, 2.6, 16, { KA, SK, SJ, MO }, 8) end end
	if t > 2.5 and N.raz("ech") then G.dzwiek("g_goliat", .6, .6) end
	if t > 2.8 and N.raz("ptak") then
		G.dzwiek("g_pteroR", .3, 2) local X, Y = w.sx - .15, w.sy + .15
		table.insert(G.poc(), { wy = true, typ = "l5pptak", x = X, y = Y, z = 4.3, t = 0, dl = 9, stoi = true, fr = function(q) if q.t < 1 then q.z, q.x, q.y = 4.3 + (1 - q.t) * 4, X + (1 - q.t) * 5, Y - (1 - q.t) * 5 return floor(q.t * 12) % 2 end q.z, q.x, q.y = 4.3, X, Y return 2 end })
	end
	if t > 4 and N.raz("cwir") then G.dzwiek("g_piskK", .4, 2) end
end }
return Bo
