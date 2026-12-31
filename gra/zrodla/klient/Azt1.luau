--!native
--!optimize 2
-- Strefa Azteków, kraina 1: szepcząca dżungla (WHISPERLEAF JUNGLE). Parno, wszystko kwitnie, a kamienne głowy patrzą z krzaków.
-- Tu są: wygląd i zachowanie potworów całej krainy, losowa mapa i trzeci poziom. Totem mieszka w Azt1b.luau, rzeczy krainy w Azt1c.luau, dźwięki w Azt1g.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Azt1n)
local Rz, Bo = require(script.Parent.Azt1c), require(script.Parent.Azt1b)
local L = { RU = {}, T = {}, POC = {}, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZC, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.krem
local LI, LC, LJ, LM = PAL.a1lis, PAL.a1lisc, PAL.a1lisj, PAL.a1lim
local MR, MJ, MC = PAL.a1mro, PAL.a1mroj, PAL.a1mroc
local kr = Na.kr
L.N, L.MO, L.MAPA, L.WAGA = "WHISPERLEAF JUNGLE", 6.9, "a1traw", { 12, 3.8 }

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- liść jak żagiel: q = jak bardzo wygięty
local function zagiel(o, k, q, c)
	o:m(0, 0, 0, .9 * k, .9 * k, 6 * k, LC) -- ogonek
	local a = o:at(0, 0, .5 * k, 0, 1, q or 0)
	a:m(0, 0, 0, 5 * k, .8, 3 * k, c or LJ) a:m(0, .2, 2 * k, 9 * k, .8, 5 * k, c or LJ) a:m(0, .3, 6 * k, 7 * k, .8, 3 * k, c or LI) a:m(0, .4, 8.6 * k, 3.6 * k, .8, 2 * k, LI)
	a:m(0, -.3, 0, .8 * k, .6, 10 * k, LM) for s = -1, 1, 2 do for i = 0, 2 do a:at(s * .05 * k, -.03, (.2 + i * .24) * k, 0, 1, 0, s * 48):m(0, 0, 0, .6 * k, .5, 4 * k, LM) end end
	a:m(3.6 * k, .1, 3 * k, 1.6 * k, 1, 1.4 * k, INK) -- wygryziona dziurka
end
-- mrówka z liściem. 0-3 stoi, 4-11 biegnie, 12-14 szybuje pod liściem, 15-17 gryzie; bez = bez liścia
function L.mrowka(rot, f, bez)
	local o = R.model(rot, 1.4)
	local s, bob, prze, zu, lot = 0, 0, 0, 0, f > 11 and f < 15
	if f < 4 then bob = ({ 0, .2, .4, .2 })[f + 1] elseif f < 12 then s = (f - 4) / 8 * 2 * pi bob = abs(sin(s * 2)) * .5 elseif lot then prze = ({ -16, -6, -12 })[f - 11] bob = 1.6 else prze, zu = ({ -10, 16, 8 })[f - 14], ({ 1.6, 0, .4 })[f - 14] end
	-- sześć nóg, po trzy na stronę, w locie zwisają
	for q = -1, 1, 2 do for i = -1, 1 do
		local a = f > 3 and f < 12 and sin(s + (i * q + (q > 0 and 1 or 0)) * pi) * 1.3 or lot and i * .4 or 0
		if lot then o:m(q * 2.6, i * 1.9, .6 + (f + i) % 2 * .5, .9, .9, 3, MC) else o:m(q * 2.6, i * 2 + a * .4, 1.2, 2.6, .9, .9, MC) o:m(q * 4, i * 2.2 + a, 0, .9, .9, 2, MC) end
	end end
	local b = o:at(0, 0, (1.8 + bob) * .1, 0, 1, prze)
	b:m(0, 3.8, .3, 4.4, 3.2, 3.6, MR) b:m(0, 3.8, .8, 5.2, 4.4, 2.6, MR) b:m(0, 3.9, 3.6, 2.8, 2.4, .7, MJ) b:m(0, 6.3, 1.4, 2.2, .8, 1.4, MC) for i = 0, 1 do b:m(0, 2.7 + i * 1.7, .7, 5.3, .5, 2.9, MJ) end -- odwłok w paski
	b:m(0, .6, .5, 2.8, 2.8, 2.4, MR) b:m(0, 1.8, 1, 1.4, 1, 1.4, MC)
	local h = b:at(0, -.1, .06, 0, 1, -prze * .4)
	h:m(0, -1.6, 0, 5.4, 3.6, 5, MR) h:m(0, -1.6, .9, 6.4, 3.2, 3.2, MR) h:m(0, -1.4, 4.8, 4, 2.8, .6, MJ)
	for q = -1, 1, 2 do
		h:m(q * 1.8, -3.5, 1.7, 2.5, .5, 2.7, PAP) h:m(q * 1.5, -3.8, 1.9, 1.2, .3, 1.7, INK) h:at(q * .18, -.37, .45, 0, 1, 0, q * -18):m(0, 0, 0, 2.8, .5, .7, MC)
		h:m(q * (1 + zu), -4.1, .1, 1, 2, 1, KRE) h:m(q * (.7 + zu), -5.2, .2, .8, .8, .8, KRE) -- żuwaczki
		local a = h:at(q * .14, -.2, .5, 0, 1, 24 + sin(f * 1.3) * 8, q * 26) a:m(0, 0, 0, .7, .7, 3, MC) a:m(0, -.6, 2.8, .7, 1.8, .7, MC) a:m(0, -1.6, 2.7, 1.1, 1.1, 1.1, MJ)
	end
	-- czapka portiera, bo mieszka w hotelu
	h:m(0, -1.2, 5.3, 2.8, 2.6, 1.3, PAL.a1tur) h:m(0, -1.2, 5.2, 3.1, 2.9, .5, ZL)
	if not bez then if lot then zagiel(b:at(0, .1, .36, 0, 1, -62 + (f - 12) * 5), 1.5, 14) else zagiel(b:at(0, .16, .3, 0, 1, f > 14 and -34 or -8 + bob * 4), 1.15, 8) end end
	return R.duszek(o, { prog = .5 })
end
-- tukan. an: stoi 4, idzie 8, zryw 3 (podskok, dziób do góry), wali 2, utknal 2 (dziób w ziemi), rzuca 4 (podrzuca owoc i odbija dziobem)
function L.tukan(rot, an, f)
	local o = R.model(rot, 1.5)
	local C, B, D, DJ = PAL.czarnyp, PAP, ZL, PAL.a1czr
	local s, bob, prze, gl, sk = 0, 0, 0, 0, 12
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] gl = ({ 0, 0, 6, 0 })[f + 1] elseif an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * 1.6 gl = s * 6 prze = 6
	elseif an == "zryw" then prze, gl, sk, bob = -14 - f * 5, -46 - f * 14, 60 + (f % 2) * 24, 1 elseif an == "wali" then prze, gl, sk, bob = 34, 52, -10, -.6 elseif an == "utknal" then prze, gl, sk, bob = 40, 58, 40 - f * 50, -.8 else prze, gl, sk = ({ -4, -10, 12, 4 })[f + 1], ({ -30, -60, 34, 10 })[f + 1], ({ 10, 30, 50, 20 })[f + 1] end
	for q = -1, 1, 2 do o:m(q * 1.4, -s * q * 1.8 + .4, max(0, s * q) * 1.4, .9, .9, 2.6, PAL.a1tur) o:m(q * 1.4, -s * q * 1.8 - .6, max(0, s * q) * 1.4, 2, 2.6, .8, PAL.a1tur) end
	local b = o:at(0, .04, (2.4 + bob) * .1, 0, 1, prze)
	b:m(0, .2, 0, 4.6, 4.8, 1.4, C) b:m(0, .3, 1, 5.6, 5.8, 4, C) b:m(0, -2.3, 2.2, 3.8, 1, 3.6, B) b:m(0, -2.6, 1.4, 2.6, .7, 1, PAL.a1czr) -- biały gors, czerwony brzuszek
	b:at(0, .3, .16, 0, 1, -24):m(0, 1.6, 0, 2.6, 4.6, .9, C) b:at(0, .3, .1, 0, 1, -24):m(0, 1.6, 0, 1.8, 3, .5, PAL.a1czr)
	for q = -1, 1, 2 do local w = b:at(q * .28, .02, .46, 0, 1, 0, q * -sk) w:m(q * .4, .4, -3.8, 1, 4, 4, C) w:m(q * .5, 1.4, -4.8, .9, 2.4, 1.6, PAL.mrok) w:m(q * .8, -.2, -2, .4, 2, 1, PAL.a1tur) end
	local h = b:at(0, -.04, .5, 0, 1, gl)
	h:m(0, 0, 0, 4.2, 4.2, 3.8, C) h:m(0, -.2, 3.4, 3.2, 3, .7, C) h:m(0, -2.1, .2, 3.4, .5, 1.6, B)
	for q = -1, 1, 2 do h:m(q * 2.1, -.7, 1.3, .5, 2.4, 2.2, PAL.a1turj) h:m(q * 2.35, -.8, 1.7, .4, 1.4, 1.4, PAP) h:m(q * 2.55, -.9, 1.9, .3, .8, 1, INK) end
	-- dziób dłuższy od reszty ptaka
	h:m(0, -3.4, .9, 2.4, 3.2, 2.6, D) h:m(0, -5.8, .8, 2.2, 2.6, 2.3, D) h:m(0, -7.8, .3, 1.9, 2.2, 2, D) h:m(0, -9.1, -.4, 1.6, 1.2, 1.8, INK) h:m(0, -5.2, 3, 1.3, 5.6, .6, DJ) h:m(0, -4.6, .5, 2, 5, .7, DJ) h:m(0, -2.2, .7, 2.7, .6, 3, INK) for q = -1, 1, 2 do h:m(q * 1.15, -6.4, 1.6, .3, 1.8, .6, PAL.a1tur) end
	if an == "rzuca" then local z = ({ 3, 7, 3, 20 })[f + 1] if f < 3 then kr(h, 0, f == 2 and -9 or -7, 3 + z * .5, 2.6, 2.2, PAL.a1mag) h:m(0, f == 2 and -9 or -7, 5.2 + z * .5, .6, .6, .8, LJ) end end
	return R.duszek(o, { prog = .5 })
end
-- żabka asasyn z dmuchawką. 0-3 stoi, 4-6 skok, 7-9 nabiera powietrza, 10-11 dmucha, 12-13 pstryka pianą pod siebie
function L.zaba(rot, f)
	local o = R.model(rot, 1.5)
	local A, B, C = PAL.a1fio, ZL, PAL.czarnyp
	local lec, bob, dm, prze = f > 3 and f < 7, 0, 0, 0
	if f < 4 then bob = ({ 0, .2, .4, .2 })[f + 1] elseif lec then prze = ({ -24, 0, 18 })[f - 3] elseif f < 10 then dm = ({ .8, 1.6, 2.4 })[f - 6] prze = -8 - dm * 3 elseif f < 12 then prze = 14 - (f - 10) * 8 else bob = f % 2 * .6 end
	for q = -1, 1, 2 do
		if lec then o:at(q * .22, .3, .5, 0, 1, -40):m(0, 1.8, 0, 1.6, 5, 1.3, A) o:m(q * 2.4, 5.6, 1, 2.6, 2, .8, B)
		else o:m(q * 2.9, 1, 0, 2.2, 4.4, 2.6 + bob, A) o:m(q * 3.2, -1.6, 0, 2.4, 2.4, .8, B) o:m(q * 2.9, 1.6, 2.6 + bob, 1.6, 2, .5, INK) end
	end
	local b = o:at(0, 0, (1.4 + bob) * .1, 0, 1, prze)
	b:m(0, .4, 0, 5, 5.4, 3, A) b:m(0, .8, 2.8, 4, 4, .9, A) b:m(0, -2.2, 0, 4, .8, 2.2, B) for _, q in { { -1.4, 1.6 }, { 1.2, 2.2 }, { 0, .2 } } do b:m(q[1], q[2], 3.4, 1.2, 1.3, .5, INK) end
	kr(b, 0, -2.4, -.2, 2.8 + dm * 1.1, 1.8 + dm * .6, B) -- podgardle
	local h = b:at(0, -.12, .28)
	h:m(0, -.6, 0, 6.2, 4, 2.6, A) h:m(0, -2.6, .2, 5.4, .6, .5, INK)
	-- opaska ninja na oczach, supeł z tyłu
	h:m(0, -.6, 1.3, 6.6, 4.3, 1.3, C) h:m(0, 2, 1.2, 1.4, 1.2, 1.4, C) h:at(.1, .26, .16, 0, 1, -30 + bob * 20):m(0, .6, -2.6, .8, .6, 3, C)
	for q = -1, 1, 2 do h:m(q * 2, -.8, 2.2, 2.6, 2.8, 2.4, A) h:m(q * 2, -2.4, 1.5, 2.1, .5, 2.4, PAP) h:m(q * 1.7, -2.7, 1.7, 1, .3, 1.6, INK) h:at(q * .2, -.27, .38, 0, 1, 0, q * -20):m(0, 0, 0, 2.6, .4, .7, C) end
	-- bambusowa dmuchawka
	if not lec and f < 12 then local d = h:at(0, -.3, .04, 0, 1, f > 9 and -4 or 2) for i = 0, 2 do d:m(0, -1.4 - i * 2.4, 0, 1.2, 2.2, 1.2, i % 2 == 0 and PAL.a1pienj or PAL.wieko) d:m(0, -.4 - i * 2.4, -.1, 1.5, .4, 1.5, LJ) end if f == 10 then d:m(0, -8.4, .2, 2.2, 1.2, .8, PAP) d:m(0, -8.4, -.4, .8, 1.2, 2.2, PAP) end o:m(1.8, -3.6, 1.6, 1.2, 1.2, 1.6, A) end
	return R.duszek(o, { prog = .5 })
end
-- leniwiec z maską do spania na czole. an: stoi 4, idzie 8, ziewa 4 (powolny zamach), tnie 6 (trzy szybkie cięcia), sypie 2 (otrzepuje futro z liści), spi 4 (maska na oczach)
function L.leniwiec(rot, an, f)
	local o = R.model(rot, 1.75)
	local C, J, D, P = PAL.a1pienj, PAL.buryb, PAL.a1pienc, KRE
	local s, bob, prze, l, p, lb, pb, oko, sk = 0, 0, 0, -14, -14, 10, 10, 1, 0
	if an == "stoi" then bob = ({ 0, .2, .3, .2 })[f + 1] elseif an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) l, p, prze = -46 + s * 40, -46 - s * 40, 14 bob = abs(cos(fa)) * .5
	elseif an == "ziewa" then p, l, lb, pb, oko, prze = -40 - f * 34, -30 - f * 30, 24, 24, f < 3 and .4 or 1.8, -f * 4
	elseif an == "tnie" then local q = f // 2 % 2 == 0 and 1 or -1 local e = f % 2 oko, prze, sk = 1.8, 16, q * (e == 0 and 30 or -36) if q > 0 then p, l = e == 0 and -150 or -40, -20 else l, p = e == 0 and -150 or -40, -20 end
	elseif an == "sypie" then l, p, lb, pb, prze, oko = 20, 20, 50, 50, -14 + f * 4, 1.8 elseif an == "spi" then prze, oko, l, p, bob = 10, 0, 0, 0, ({ 0, .3, .6, .3 })[f + 1] - .8 end
	for q = -1, 1, 2 do o:m(q * 2.6, -s * q * 1.4 - .8, 0, 3, 4.6, 2, C) for i = -1, 1 do o:m(q * 2.6 + i, -s * q * 1.4 - 3.6, 0, .7, 1.4, .9, P) end end
	local b = o:at(0, 0, (1.6 + bob) * .1, sk * .3, 1, prze)
	b:m(0, .2, 0, 8, 6.4, 3, C) b:m(0, .3, 2.6, 8.6, 6.8, 4.4, C) b:m(0, .3, 6.6, 7, 5.6, 1.6, C) b:m(-2.4, 2.6, 6.8, 3.6, 2.6, 2, PAL.a1mch) b:m(2.2, 3.4, 3.2, 3, 1.4, 3, PAL.a1mch) -- mech na plecach
	-- jasny brzuch, pasek z liany i kwiat
	b:m(0, -3.1, .6, 5.6, .6, 6, D) b:m(0, -3.3, 1.4, 4, .5, 4.2, J) b:m(0, -3.4, 0, 7.6, .6, .8, LJ) b:m(-2.4, -3.8, -.2, 1.8, .5, 1.4, PAL.a1mag) b:m(-2.4, -4.1, .2, .7, .3, .6, ZL)
	if an == "sypie" then for i = 0, 4 do local a = i * 1.26 + f * .6 b:m(cos(a) * 5.4, sin(a) * 4.8, 3 + (i * 3 + f * 2) % 5, 1.6, .9, .6, i % 2 == 0 and LJ or LM) end end
	local h = b:at(0, -.1, .78, 0, 1, an == "spi" and 22 or -prze * .5 + (an == "stoi" and bob * 10 or 0))
	h:m(0, 0, 0, 6.2, 5, 4.6, C) h:m(0, 0, 4.2, 5, 4, .9, C) h:m(0, -2.5, .5, 5.4, .6, 3.6, J) h:m(0, -3, .7, 2.4, 1.4, 1.8, J) h:m(0, -3.8, 1.7, 1.3, .5, .9, INK) h:m(0, -3.75, .8, 2.2, .3, .4, INK)
	for q = -1, 1, 2 do h:at(q * .16, -.28, .2, 0, 1, 0, q * 22):m(0, 0, 0, 2, .5, 1.6, D) h:m(q * 1.5, -3.1, 2.4, 1.3, .4, max(.4, oko), oko > 0 and PAP or INK) if oko > 0 then h:m(q * 1.4, -3.3, 2.4, .7, .3, max(.4, oko * .6), INK) end end
	-- maska do spania: na czole, a gdy śpi, na oczach
	local mz = an == "spi" and 1.9 or 3.5 h:m(0, 0, 5, 5.4, 4.4, .9, C) h:m(0, -.1, mz + .5, 6.6, 5.6, .7, PAL.a1tur) for q = -1, 1, 2 do h:m(q * 1.5, -3.2, mz, 2.6, .7, 1.8, PAL.a1tur) h:m(q * 1.5, -3.6, mz + .6, 1.5, .3, .5, INK) end
	if an == "ziewa" and f < 3 then h:m(0, -3.8, .3, 1.9, .4, 1 + f * .3, PAL.czer) end
	if an == "spi" then h:m(3, -2.4, 4.4 + f * .8, 1.4, .4, .4, PAP) h:m(3.4, -2.4, 4.9 + f * .8, .5, .4, .5, PAP) h:m(3, -2.4, 5.4 + f * .8, 1.4, .4, .4, PAP) end
	for q = -1, 1, 2 do
		local r = b:at(q * .42, 0, .62, 0, 1, q > 0 and p or l, q * (q > 0 and pb or lb))
		r:m(q * .3, 0, -5, 2.6, 2.8, 5.8, C) r:m(q * .3, -.2, -8.6, 2.4, 2.6, 4.2, C) r:m(q * .3, -.4, -9.4, 2.7, 2.9, 1.2, D) for i = -1, 1 do r:m(q * .3 + i, -.9, -11.8, .7, .9, 2.8, P) end
	end
	return R.duszek(o, { prog = .6, hatch = true })
end
-- gniazdo: ANT HILTON, kopiec z portierem, daszkiem i światłem w oknach. f = drży, z = 1 całe, 2 rozwalane
function L.hotel(f, z)
	local o = R.model(45, 1.7) local d = ({ 0, .5, 0, -.5 })[f % 4 + 1]
	local G1, G2, G3 = PAL.a1gli, PAL.a1glic, PAL.a1glij
	kr(o, 0, 0, 0, 20, 1.6, G2) kr(o, d * .3, 0, 1.4, 17, 4.2, G1) kr(o, d * .5, 0, 5.4, 14, 3.6, G1) if z == 1 then kr(o, d * .7, 0, 8.8, 10.6, 3.4, G1) kr(o, d, 0, 12, 7, 2.4, G3) kr(o, d, 0, 14.2, 3, .5, INK) else for i = 0, 5 do local a = i * 1.05 o:m(cos(a) * 4.6, sin(a) * 4.6, 8.4, 3.4, 3.4, 1.4 + i % 3, i % 2 == 0 and G3 or G2) end kr(o, 0, 0, 8.8, 6, .4, INK) end
	-- drzwi pod daszkiem z liścia, czerwony chodnik
	o:m(0, -8.6, .6, 4.6, 1.4, 5.4, INK) for q = -1, 1, 2 do o:m(q * 2.8, -9, .4, 1.2, 1.8, 5.8, ZL) end o:at(0, -.94, .62, 0, 1, 14):m(0, -1.4, 0, 9, 5, .9, LJ) for i = -1, 1 do o:at(i * .28, -.94, .7, 0, 1, 14):m(0, -1.4, 0, .5, 4.8, .5, LM) end o:m(0, -10.4, 0, 3.6, 4, .4, PAL.a1czr)
	for i, q in { { -4.4, 6.6 }, { 4.4, 6.6 }, { 0, 8.4 }, { -2.8, 10.4 }, { 2.8, 10.4 } } do if z == 1 or i < 3 then local y = i < 3 and -5.6 or i == 3 and -6.4 or -4.6 o:m(q[1] + d * .5, y, q[2], 2, .8, 2.2, (i + f // 2) % 3 ~= 0 and PAL.swiatlo or INK) o:m(q[1] + d * .5, y - .1, q[2] + 2.2, 2.8, 1, .7, G3) end end
	-- szyld
	if z == 1 then local s = o:at(d * .1, -.3, 1.42) for q = -1, 1, 2 do s:m(q * 3, 0, -2, .8, .8, 3, PAL.a1pienc) end s:m(0, 0, 1, 11, 1.2, 4, PAL.a1mroc) s:m(0, -.5, .7, 11.4, 1, .5, ZL) s:m(0, -.5, 4.8, 11.4, 1, .5, ZL) for i = 0, 2 do s:m(-3.4 + i * 3.4, -.9, 1.9, 2, .4, 2, f % 2 == i % 2 and PAL.blyskj or PAP) end end
	return R.duszek(o, { prog = .7, hatch = true })
end
-- maska TIKI na dwóch łapach (poziom 3): z przodu zła, z tyłu smutna. an: stoi 4, idzie 8, tupie 2, obrot 4 (przekręca się na drugą twarz), zieje 2, placze 2; tw = 1 zła do przodu, 2 smutna do przodu
local function gebaZ(m, zi) -- zła twarz
	m:m(0, -1.6, 0, 9, 1, 3, PAL.a1czrc) m:m(0, -1.8, zi and 1 or 1.6, 6.6, .8, zi and 3.2 or 1.8, INK) for i = -2, 2 do m:m(i * 1.3, -2.1, zi and 3.4 or 2.8, .9, .5, 1, PAP) if not zi then m:m(i * 1.3 + .6, -2.1, 1.5, .9, .5, .9, PAP) end end if zi then m:m(0, -2.1, 1, 4, .5, 1.6, ZL) end
	for q = -1, 1, 2 do m:m(q * 2.6, -1.8, 6.4, 3, .6, 2, ZL) m:m(q * 2.2, -2.1, 6.6, 1.2, .5, 1.4, INK) m:at(q * .24, -.2, .88, 0, 1, 0, q * -24):m(0, 0, 0, 4.6, .9, 1.2, PAL.a1mroc) m:m(q * 4, -1.7, 4.4, 1.4, .5, 1.6, PAL.a1tur) end m:m(0, -2.1, 4.4, 1.9, 1.2, 2.6, KRE)
end
local function gebaS(m, pl) -- smutna twarz (patrzy na +y)
	m:m(0, 1.6, 0, 9, 1, 3, PAL.a1tur) m:m(0, 1.8, 1.4, 5, .7, 1, INK) for q = -1, 1, 2 do m:m(q * 2.4, 1.8, .8, 1.2, .7, 1, INK) m:m(q * 2.6, 1.8, 5.8, 2.6, .6, 1.4, PAP) m:m(q * 2.6, 2.1, 5.8, 1.1, .5, .9, INK) m:at(q * .26, .2, .82, 0, 1, 0, q * 22):m(0, 0, 0, 3.8, .8, 1, PAL.a1turj) m:m(q * 2.6, 2.1, pl and 1 or 4, .9, .6, pl and 4.6 or 1.6, PAL.niebj) end m:m(0, 2.1, 3.6, 1.7, 1.2, 2.4, KRE)
end
function L.tiki(rot, an, f, tw)
	local o = R.model(rot, 1.55)
	local s, bob, prze, ob, zi = 0, 0, 0, tw == 2 and 180 or 0, false
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] elseif an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * 1.4 prze = 4 elseif an == "tupie" then bob = f == 0 and 1.6 or -.6 s = f == 0 and 1.2 or 0 elseif an == "obrot" then ob += f * 45 bob = 1 elseif an == "zieje" or an == "placze" then prze = f == 0 and -10 or 12 zi = true end
	for q = -1, 1, 2 do o:m(q * 2.2, -s * q * 1.8, max(0, s * q) * 2, 2, 2, 3.2, PAL.a1pien) o:m(q * 2.2, -s * q * 1.8 - .8, max(0, s * q) * 2, 2.8, 3.6, 1.2, PAL.a1pienj) for i = -1, 1 do o:m(q * 2.2 + i * .9, -s * q * 1.8 - 2.7, max(0, s * q) * 2, .7, .7, .9, KRE) end end
	local m = o:at(0, 0, (3 + bob) * .1, ob, 1, tw == 2 and -prze or prze)
	m:m(0, 0, 0, 9.4, 2.4, 9.6, PAL.a1gli) m:m(0, 0, 1.4, 11, 2.4, 6, PAL.a1gli) m:m(0, 0, 9.4, 7.4, 2.2, 1.4, PAL.a1glic) for q = -1, 1, 2 do m:m(q * 6, 0, 3, 1.4, 1.8, 3, ZL) m:m(q * 6, 0, 1.6, .8, .8, 1.6, PAL.a1czr) end
	gebaZ(m, zi) gebaS(m, zi)
	for i = -2, 2 do local p = m:at(i * .17, 0, 1.04, 0, 1, 0, i * 15) local c = ({ PAL.a1tur, PAL.a1mag, ZL, PAL.a1mag, PAL.a1tur })[i + 3] p:m(0, 0, 0, 1.8, .9, 4.6 - abs(i) * .7, c) p:m(0, 0, 4.4 - abs(i) * .7, 1.2, .8, 1.2, PAP) p:m(0, -.1, .4, .4, .9, 3.6 - abs(i) * .6, PAL.a1mroc) end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- pociski: wielka jagoda, strzałka z dmuchawki, liść z futra, łza
function L.POC.a1jagoda(f) local o = R.model(f * 45, 1.3) local b = o:at(0, 0, .4, 0, 1, f * 45) kr(b, 0, 0, -2, 5, 4, PAL.a1mag) kr(b, 0, 0, 1.6, 3.4, 1, PAL.a1magj) b:m(0, 0, 2.6, 1, 1, 1.2, LJ) b:m(1, 0, 3, 2, .8, .5, LM) return R.duszek(o, { prog = .55 }) end
function L.strzalka(rot) local o = R.model(rot, 1.2) o:m(0, 0, 3, .8, 6, .8, PAL.a1pienj) o:m(0, -3.8, 2.9, 1, 1.8, 1, PAL.szlamj) for q = -1, 1, 2 do o:m(q * .7, 3, 3, .8, 2, .8, PAL.a1mag) end o:m(0, 3, 3.7, .7, 2, .8, PAL.a1mag) return R.duszek(o, { prog = .5 }) end
function L.POC.a1strzala(f) return L.strzalka(f * 45) end
function L.POC.a1listek(f) local o = R.model(f * 45, 1.25) local b = o:at(0, 0, .3, 0, 1, 12, f % 2 * 30 - 15) b:m(0, 0, 0, 2.6, 5, .9, LJ) b:m(0, -2.8, 0, 1.4, 1.6, .9, LJ) b:m(0, 0, .8, .8, 6, .5, LM) b:m(0, 3.2, 0, .8, 1.8, .8, PAL.a1pien) return R.duszek(o, { prog = .5 }) end
function L.POC.a1lza(f) local o = R.model(0, 1.2) local q = f % 2 * .5 kr(o, 0, 0, 2 + q, 3.4, 2.4, PAL.niebj) o:m(0, 0, 4.4 + q, 1.6, 1.6, 1.4, PAL.niebj) o:m(-.6, -.8, 3 + q, .9, .9, 1.2, PAP) return R.duszek(o, { prog = .5 }) end

-- ---------- lista ----------
L.T = {
	a1mrow = { n = "LEAF THIEF", hp = 112, exp = 60, zl = { 26, 43 }, r = .7, wys = 1.8, pas = 3, prog = 7, hoj = 1, od = 21, go = 38, re = .2, glos = { "szur", .6, 1.6 }, odr = .8, kol = { MR, MJ, LJ, LM } },
	a1tukan = { n = "BIG BILL", hp = 170, exp = 86, zl = { 32, 52 }, r = .85, wys = 2.6, pas = 3.8, prog = 9, hoj = 1, od = 22, go = 40, re = .3, glos = { "g_ptero", .5, 1.5 }, odr = .5, zyw = 10, kol = { PAL.czarnyp, ZL, PAL.a1czr, PAP } },
	a1zaba = { n = "CROAK & DAGGER", hp = 124, exp = 78, zl = { 30, 49 }, r = .75, wys = 1.7, pas = 2.6, prog = 8, hoj = 1, od = 24, go = 40, re = .25, glos = { "g_zaba", .6, 1.5 }, odr = .7, zyw = 20, kol = { PAL.a1fio, ZL, PAL.czarnyp } },
	a1len = { n = "SLOW MOTION", hp = 430, exp = 150, zl = { 56, 90 }, r = 1.25, wys = 3.2, pas = 4.6, prog = 13, hoj = 2, od = 17, go = 34, re = .5, glos = { "g_wdech", .6, .8 }, odr = .1, panc = 25, dud = true, kol = { PAL.a1pienj, PAL.a1czr, ZL, PAL.a1mch } },
	a1hotel = { n = "ANT HILTON", hp = 660, exp = 190, zl = { 72, 112 }, r = 1.6, wys = 3, pas = 4.6, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "a1mrow", kon = "HOTEL CLOSED", kol = { PAL.a1gli, PAL.a1glic, ZL, MR } },
	a1tiki = { n = "TIKI TANTRUM", hp = 240, exp = 116, zl = { 42, 68 }, r = 1, wys = 3, pas = 4.4, prog = 11, hoj = 2, od = 21, go = 38, re = .3, glos = { "drewno", .8, .6 }, odr = .25, panc = 20, zyw = 10, tar = true, kol = { PAL.a1gli, PAL.a1tur, ZL, PAL.a1czr } },
}
L.KTO = { r = "a1mrow a1mrow a1mrow", m = "a1mrow a1mrow a1zaba", t = "a1tukan a1tukan", z = "a1zaba a1zaba a1mrow", l = "a1len a1mrow a1mrow", p = "a1tukan a1zaba a1mrow", g = "a1len a1tukan", b = "a1zaba a1zaba a1tukan", i = "a1tiki a1mrow a1mrow", j = "a1tiki a1tiki", x = "a1tiki a1zaba a1tukan", N = "a1hotel" }
L.STANY = { "a1skok", "a1gryz", "a1laduje", "a1zryw", "a1utknal", "a1rzut", "a1hop", "a1nabiera", "a1dmucha", "a1znika", "a1ziewa", "a1tnie", "a1strzep", "a1spi", "a1tupie", "a1zieje", "a1odwraca", "a1placze" }
L.T.a1toto = Bo.T.a1toto for k, f in Bo.POC do L.POC[k] = f end for _, q in Bo.STANY do table.insert(L.STANY, q) end
L.startBossa, L.rysujBossa, L.zadaniaBossa, L.duszki, L.GLOSY = Bo.start, Bo.rysuj, Bo.zadania, Bo.duszki, require(script.Parent.Azt1g)
L.BOSS, L.WEJ = "a1toto", "four heads. zero agreement"
L.RADA = "The bottom head does the fighting. Hit hard and it flies to the top: new head, new tricks!"
function L.podloga(ekran) Na.napisy(ekran, O) end

-- ---------- ruch: N = narzędzia z Bestii ----------
local RU = L.RU
local ZIEM, LISC, SOK = { PAL.a1glic, PAL.a1gli, PAL.a1glij }, { LJ, LI, LM }, { PAL.a1mag, PAL.a1magj, PAL.a1magc }
L.LISC = LISC
function L.start(N)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij, poc = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij, N.poc
	local stan, odp = Na.stan, Na.odp
	local cJA, cMA, cLI, cZL, cNI, cCZ = O.c(PAL.szlamj), O.c(PAL.a1mag), O.c(LM), O.c(ZL), O.c(PAL.niebj), O.c(PAL.a1czr)
	-- mrówka: liść to tarcza i lotnia. Z daleka wzbija się i szybuje na kotka, z bliska gryzie; gdy zostanie jej pół życia, liść się drze, a ona biega dwa razy szybciej
	function RU.a1mrow(w, dt, dx, dy, d, gon)
		w.t += dt
		if not w.bez and w.hp < w.mhp * .5 then w.bez, w.tar = true, nil sypnij(w.x, w.y, 1.2, 12, LISC, 7) G.dzwiek("szmata", .7, 1.5) end
		if w.stan == "a1skok" then
			w.tar = nil
			if w.kro == 0 then w.kro = 1 w.x0, w.y0 = w.x, w.y w.cx, w.cy = G.za(w, .85) local q = min(1, 9 / max(.1, sqrt((w.cx - w.x) ^ 2 + (w.cy - w.y) ^ 2))) w.cx, w.cy = G.wolne(w.x + (w.cx - w.x) * q, w.y + (w.cy - w.y) * q) w.rot = G.kat(w.cx - w.x, w.cy - w.y)
				Be.strefa(w.cx, w.cy, 1.7, .95, sila(w, 17, 22), w, function(X, Y) sypnij(X, Y, 1.4, 9, LISC, 5) G.dzwiek("pyk", .6, .8) end) end
			local e = min(1, w.t / .95) w.x, w.y = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e w.z = min(1, e * 5) * min(1, (1 - e) * 2.6) * 2.4 + sin(w.t * 9) * .15 * (1 - e)
			if e >= 1 then w.z = 0 stan(w, "a1laduje") end
		elseif w.stan == "a1laduje" then if w.t > .75 then stan(w, "stoi") w.odp, w.lot = los(.2, .6), los(2.4, 4) end
		elseif w.stan == "a1gryz" then
			if w.t > .3 and w.kro == 0 then w.kro = 1 w.sx, w.sy = G.kier(w.rot) if d < 1.9 then G.boli(sila(w, 12, 16), w.sx, w.sy, 6, w) end G.dzwiek("rzskora", .5, 1.6) end
			if w.t > .3 and w.t < .44 then G.rusz(w, w.sx * 9 * dt, w.sy * 9 * dt) end
			if w.t > .7 then stan(w, "stoi") w.odp = w.bez and los(.1, .4) or los(.5, .9) end
		elseif gon then
			if not w.bez then w.tar = true end
			local got = odp(w, dt, .3) w.lot = (w.lot or los(.2, 2)) - dt obrot(w, G.cel(w, dx, dy), (w.bez and 480 or 260) * dt)
			if not w.bez and w.lot <= 0 and d > 3.6 and d < 12 then stan(w, "a1skok") G.dzwiek("zryw", .5, 1.6) return end
			if d < 1.9 and got then stan(w, "a1gryz") return end
			if d > 1.5 then w.stan = "idzie" local a = sin(G.czas() * 5 + w.dx * 3) * .3 gonKota(w, dx - dy * a, dy + dx * a, w.bez and 7.4 or 5.2, dt) else w.stan = "stoi" end
		else w.z = 0 return true end
	end
	-- tukan: z bliska wali dziobem (pęka ziemia w linii) i dziób mu grzęźnie; z daleka podrzuca owoc i odbija go jak palantem
	function RU.a1tukan(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a1zryw" then
			if w.t < .4 then obrot(w, G.cel(w, dx, dy), 200 * dt) elseif w.kro == 0 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 6.2, .95, .5, sila(w, 25, 32), w, function() local x, y = G.kier(w.rot) for i = 1, 5 do sypnij(w.x + x * i * 1.15, w.y + y * i * 1.15, .8, 4, ZIEM, 6) end G.wstrzas(3) G.dzwiek("drewno", .9, .6) G.dzwiek("uderzenie", .7, .9) end) end
			w.z = w.t < .9 and sin(min(1, w.t / .9) * pi) * 1.3 or 0
			if w.t > .9 then w.z = 0 stan(w, "a1utknal") end
		elseif w.stan == "a1utknal" then if w.t > 1.2 then G.dzwiek("g_pop", .5, 1.4) stan(w, "stoi") w.odp = los(.6, 1.2) end
		elseif w.stan == "a1rzut" then
			if w.t < .5 then obrot(w, G.cel(w, dx, dy), 260 * dt)
			elseif w.kro == 0 and w.t > .56 then
				w.kro = 1 local X, Y = G.za(w, .8) local x, y = G.kier(w.rot) G.dzwiek("drewno", .7, 1.5) G.dzwiek("rzut", .6, 1.1)
				table.insert(poc, { typ = "a1jagoda", x = w.x, y = w.y, z = 3, X0 = w.x + x * 1.4, Y0 = w.y + y * 1.4, X = X, Y = Y, t = 0, dl = .8, kto = w })
				Be.strefa(X, Y, 1.9, .8, sila(w, 18, 24), w, function(a, b) sypnij(a, b, 1.6, 14, SOK, 6) G.dzwiek("g_plusk", .5, 1.4) Be.kaluza(a, b, 1.8, 3, { dmg = sila(w, 2, 3), ef = "lep", kolor = cMA, moc = w.mo }) end, cMA)
			end
			if w.t > 1.1 then stan(w, "stoi") w.odp = los(1.1, 1.9) end
		elseif gon then
			local got, r = odp(w, dt, .4), obrot(w, G.cel(w, dx, dy), 340 * dt)
			if got and abs(r) < 30 then if d < 4.6 then stan(w, "a1zryw") G.dzwiek("zryw", .5, 1.2) return elseif d < 11 and d > 6 then stan(w, "a1rzut") return end end
			if d > 3.4 then w.stan = "idzie" gonKota(w, dx, dy, 5.4, dt) else w.stan = "stoi" end
		else w.z = 0 return true end
	end
	-- żabka: skacze dookoła kotka bokiem, przysiada, nadyma się i pluje trzema strzałkami; za blisko = odskok i kałuża trucizny
	function RU.a1zaba(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a1hop" then
			local e = min(1, w.t / .36) w.z = sin(e * pi) * 1.7 G.rusz(w, w.sx * 10 * dt, w.sy * 10 * dt)
			if e >= 1 then w.z = 0 G.dzwiek("krok", .5, 1.4) w.hopy = (w.hopy or 1) - 1 if w.hopy <= 0 and d > 3 and d < 12 then stan(w, "a1nabiera") else stan(w, "stoi") w.odp = .12 end end
		elseif w.stan == "a1nabiera" then
			if w.t < .55 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif w.kro == 0 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 9, .45, .3, 0, w, nil, { kolor = cJA }) end
			if w.t > .85 then stan(w, "a1dmucha") w.ile = 0 end
		elseif w.stan == "a1dmucha" then
			if w.ile < 3 and w.t > w.ile * .16 then w.ile += 1 local x, y = G.kier(w.rot + (w.ile - 2) * 5) table.insert(poc, { typ = "a1strzala", x = w.x + x, y = w.y + y, z = 1, vx = x * 15, vy = y * 15, t = 0, dl = .9, dmg = sila(w, 10, 13), kto = w, r = .6, ef = "jad", fr = function(p) return floor(G.kat(p.vx, p.vy) / 45 + .5) % 8 end }) G.dzwiek("rzut", .4, 1.9) end
			if w.t > .9 then stan(w, "stoi") w.odp, w.hopy = los(.5, 1), floor(los(2, 4.9)) end
		elseif w.stan == "a1znika" then
			if w.kro == 0 then w.kro = 1 Be.kaluza(w.x, w.y, 1.6, 3, { dmg = sila(w, 4, 5), ef = "jad", kolor = cJA, moc = w.mo }) sypnij(w.x, w.y, 1, 8, { PAL.szlamj, PAL.szlam }, 5) w.sx, w.sy = G.kier(G.kat(-dx, -dy)) end
			local e = min(1, w.t / .4) w.z = sin(e * pi) * 2.2 G.rusz(w, w.sx * 13 * dt, w.sy * 13 * dt) if e >= 1 then w.z = 0 stan(w, "a1nabiera") end
		elseif gon then
			local got = odp(w, dt, .2) obrot(w, G.cel(w, dx, dy), 500 * dt) w.stan = "stoi" w.uc = max(0, (w.uc or 0) - dt)
			if got then
				if d < 2.8 and w.uc <= 0 then w.uc = 3.4 stan(w, "a1znika") G.dzwiek("g_zaba", .5, 1.3) return end
				local s = w.stro or (los(0, 1) < .5 and -1 or 1) w.stro = los(0, 1) < .2 and -s or s
				local k = d > 9 and 0 or d < 5 and 118 or 78 w.sx, w.sy = G.kier(G.kat(dx, dy) + k * s) if G.zajete(w.x + w.sx * 2.4, w.y + w.sy * 2.4) then w.stro = -s w.sx, w.sy = G.kier(G.kat(dx, dy) - k * s) end stan(w, "a1hop")
			end
		else w.z = 0 return true end
	end
	-- leniwiec: wlecze się, ziewa i zamachuje się w zwolnionym tempie, a potem nagle bardzo szybko tnie; z daleka otrzepuje futro z liści. Po dwóch takich zrywach zasypia i można bić
	function RU.a1len(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a1ziewa" then
			obrot(w, G.cel(w, dx, dy), 120 * dt)
			if w.t > 1.3 then w.zmecz = (w.zmecz or 0) + 1 w.rot = G.cel(w, dx, dy) stan(w, d > 6 and "a1strzep" or "a1tnie") end
		elseif w.stan == "a1tnie" then
			if w.kro < 3 and w.t > w.kro * .46 then w.kro += 1 if w.kro > 1 then w.rot = G.cel(w, dx, dy) end w.sx, w.sy = G.kier(w.rot) Be.stozek(w.x, w.y, w.rot, 50, 4.4, .36, sila(w, 18, 24), w, function() G.dzwiek("ciecie2", .7, .8 + w.kro * .1) end) end
			local e = w.t % .46 if e > .3 and d > 2 and w.kro < 4 and w.t < 1.4 then G.rusz(w, w.sx * 9 * dt, w.sy * 9 * dt) end
			if w.t > 1.9 then w.odp = 1.2 stan(w, w.zmecz > 1 and "a1spi" or "stoi") end
		elseif w.stan == "a1strzep" then
			if w.kro == 0 then w.kro = 1 Be.stozek(w.x, w.y, w.rot, 34, 10, .4, 0, w, nil, { kolor = cZL }) end
			if w.t > .4 and w.kro < 11 and w.t > .4 + (w.kro - 1) * .07 then w.kro += 1 local x, y = G.kier(w.rot + los(-32, 32)) table.insert(poc, { typ = "a1listek", x = w.x + x * 1.4, y = w.y + y * 1.4, z = 1, vx = x * 10.5, vy = y * 10.5, t = 0, dl = 1.05, dmg = sila(w, 13, 17), kto = w, r = .7 }) G.dzwiek("szmata", .4, 1.2 + w.kro * .05) end
			if w.t > 1.7 then w.odp = 1 stan(w, w.zmecz > 1 and "a1spi" or "stoi") end
		elseif w.stan == "a1spi" then w.zmecz = 0 if w.t > 2.4 then stan(w, "stoi") w.odp = .3 end
		elseif gon then
			local got, r = odp(w, dt, .8), obrot(w, G.cel(w, dx, dy), 150 * dt)
			if got and d < 9 and abs(r) < 60 then stan(w, "a1ziewa") return end
			if d > 2.6 then w.stan = "idzie" gonKota(w, dx, dy, 2.2, dt) else w.stan = "stoi" end
		else return true end
	end
	RU.a1hotel = N.gniazdo
	-- maska: zła twarz (tarcza z przodu) tupie dwa razy i zieje żarem, potem przekręca się na smutną: płacze dookoła i przez chwilę nie ma tarczy
	function RU.a1tiki(w, dt, dx, dy, d, gon)
		w.t += dt w.fazaB = w.fazaB or 1
		if w.stan == "a1tupie" then
			w.tar = true
			for i = 0, 1 do if w.kro == i and w.t > .35 + i * .5 then w.kro += 1 G.dzwiek("drewno", .8, .5 + i * .1) G.wstrzas(1.5) Be.fala(w.x, w.y, .8, 4.6, 7.5, sila(w, 14, 19), w, { kolor = cCZ }) sypnij(w.x, w.y, 1.2, 6, ZIEM, 5) end end
			if w.t > 1.4 then stan(w, "a1zieje") end
		elseif w.stan == "a1zieje" then
			if w.t < .35 then obrot(w, G.cel(w, dx, dy), 260 * dt) elseif w.kro == 0 then w.kro = 1 Be.stozek(w.x, w.y, w.rot, 30, 6.4, .6, sila(w, 22, 28), w, function() local x, y = G.kier(w.rot) for i = 1, 6 do sypnij(w.x + x * i, w.y + y * i, .3 + i * .35, 4, { PAL.czer, ZL, PAL.a1magj }, 5) end G.dzwiek("ogien", .8, .8) end, { kolor = cCZ, ef = "ogien" }) end
			if w.t > 1.25 then stan(w, "a1odwraca") G.dzwiek("drewno", .6, 1.3) end
		elseif w.stan == "a1odwraca" then w.tar = nil if w.t > .5 then w.fazaB = w.fazaB == 1 and 2 or 1 if w.fazaB == 2 then stan(w, "a1placze") G.dzwiek("g_wycie", .3, 1.8) else stan(w, "stoi") w.odp = .3 end end
		elseif w.stan == "a1placze" then
			if w.kro < 8 and w.t > .5 + w.kro * .14 then w.kro += 1 local a = (w.kro - 1) * 45 + (w.lza or 0) for s = 0, 1 do local x, y = G.kier(a + s * 180) table.insert(poc, { typ = "a1lza", x = w.x + x, y = w.y + y, z = 1.2, vx = x * 6.4, vy = y * 6.4, t = 0, dl = 1.3, dmg = sila(w, 11, 15), kto = w, r = .7 }) end G.dzwiek("g_babelki", .3, 1.5) end
			if w.t > 2.5 then w.lza = los(0, 45) stan(w, "a1odwraca") end
		else
			w.tar = w.fazaB == 1 or nil
			if not gon then return true end
			local got, r = odp(w, dt, .4), obrot(w, G.cel(w, dx, dy), 200 * dt)
			if got and d < 4.4 and abs(r) < 50 then stan(w, "a1tupie") return end
			if d > 2.8 then w.stan = "idzie" gonKota(w, dx, dy, 4.6, dt) else w.stan = "stoi" end
		end
	end
	if L.startBossa then L.startBossa(N, RU) end
	return RU
end

-- ---------- rysowanie ----------
function L.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	local stoi, bieg = floor(czas * 3 + w.faza) % 4, floor(w.faza * .8) % 8
	if ty == "a1mrow" then
		local f = st == "idzie" and 4 + floor(w.faza * 1.3) % 8 or st == "a1skok" and 12 + (t < .15 and 0 or 1 + floor(t * 6) % 2) or st == "a1gryz" and 15 + (t < .3 and 0 or t < .5 and 1 or 2) or st == "a1laduje" and floor(czas * 5) % 4 or stoi
		return duszek(`a1mrow{r}{f}{w.bez and 1 or 0}`, L.mrowka, r * 22.5, f, w.bez)
	elseif ty == "a1tukan" then
		local an, f = "stoi", stoi
		if st == "idzie" then an, f = "idzie", bieg elseif st == "a1zryw" then an, f = "zryw", min(2, floor(t / .25)) if t > .84 then an, f = "wali", 0 end elseif st == "a1utknal" then an, f = "utknal", t < .12 and 0 or floor(czas * 9) % 2 elseif st == "a1rzut" then an, f = "rzuca", t < .2 and 0 or t < .52 and 1 or t < .7 and 2 or 3 end
		return duszek(`a1tuk{an}{r}{f}`, L.tukan, r * 22.5, an, f)
	elseif ty == "a1zaba" then
		local f = stoi
		if st == "a1hop" or st == "a1znika" then f = 4 + min(2, floor(t / .13)) elseif st == "a1nabiera" then f = 7 + min(2, floor(t / .25)) elseif st == "a1dmucha" then f = t < .5 and 10 + floor(t / .08) % 2 or 12 end
		return duszek(`a1zaba{r}{f}`, L.zaba, r * 22.5, f)
	elseif ty == "a1len" then
		local an, f = "stoi", stoi
		if st == "idzie" then an, f = "idzie", floor(w.faza * .9) % 8 elseif st == "a1ziewa" then an, f = "ziewa", min(3, floor(t / .33)) elseif st == "a1tnie" then an = "tnie" local i = min(2, floor(t / .46)) f = i * 2 + (t % .46 > .33 and 1 or 0) if t > 1.38 then f = 5 end elseif st == "a1strzep" then an, f = "sypie", floor(czas * 12) % 2 elseif st == "a1spi" then an, f = "spi", floor(czas * 2.6) % 4 end
		return duszek(`a1len{an}{r}{f}`, L.leniwiec, r * 22.5, an, f)
	elseif ty == "a1hotel" then
		local f, z = w.drzy and w.drzy > 0 and floor(czas * 16) % 4 or floor(czas * 2) % 2 * 2, w.hp < w.mhp * .5 and 2 or 1
		return duszek(`a1hotel{f}{z}`, L.hotel, f, z)
	elseif ty == "a1tiki" then
		local an, f, tw = "stoi", stoi, w.fazaB == 2 and 2 or 1
		if st == "idzie" then an, f = "idzie", bieg elseif st == "a1tupie" then an, f = "tupie", (t % .5 > .15 and t % .5 < .36 or t < .2) and 0 or 1 elseif st == "a1zieje" then an, f = "zieje", t < .9 and 0 or 1 elseif st == "a1odwraca" then an, f = "obrot", min(3, floor(t / .125)) elseif st == "a1placze" then an, f = "placze", floor(czas * 6) % 2 end
		return duszek(`a1tiki{an}{r}{f}{tw}`, L.tiki, r * 22.5, an, f, tw)
	end
	return L.rysujBossa(w, duszek, czas, r)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for r = 0, 15 do for f = 0, 17 do d(`a1mrow{r}{f}0`, L.mrowka, r * 22.5, f, nil) end for f = 0, 13 do d(`a1zaba{r}{f}`, L.zaba, r * 22.5, f) end for an, n in { stoi = 4, idzie = 8, zryw = 3, wali = 1, utknal = 2, rzuca = 4 } do for f = 0, n - 1 do d(`a1tuk{an}{r}{f}`, L.tukan, r * 22.5, an, f) end end end
	for r = 0, 15 do for f = 4, 17 do if f < 12 or f > 14 then d(`a1mrow{r}{f}1`, L.mrowka, r * 22.5, f, true) end end for an, n in { stoi = 4, idzie = 8, ziewa = 4, tnie = 6, sypie = 2, spi = 4 } do for f = 0, n - 1 do d(`a1len{an}{r}{f}`, L.leniwiec, r * 22.5, an, f) end end end
	for f = 0, 3 do for z = 1, 2 do d(`a1hotel{f}{z}`, L.hotel, f, z) end end
	if O.gdzie == "azt1" then for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, tupie = 2, obrot = 4, zieje = 2 } do for f = 0, n - 1 do d(`a1tiki{an}{r}{f}1`, L.tiki, r * 22.5, an, f, 1) end end for f = 0, 3 do d(`a1tikiobrot{r}{f}2`, L.tiki, r * 22.5, "obrot", f, 2) end for f = 0, 1 do d(`a1tikiplacze{r}{f}2`, L.tiki, r * 22.5, "placze", f, 2) end end end
	if L.zadaniaBossa then L.zadaniaBossa(d) end
end
-- ---------- losowa mapa: o zmierzchu przez zarośnięte miasto, na końcu plac totemów ----------
L.ODC = { PAL.a1fio, .15 }
L.LOSUJ = { gr = { r = 4, m = 3, t = 3, z = 3, l = 3, p = 2, g = 2, b = 3, i = 4, j = 2, x = 3 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 2 }
L.KRAJ = {
	rozstaw = 5.6, prog = 6.4,
	-- ścieżki z płyt, na placu kręgi z gliny i turkusu
	zie = function(x, y, q)
		if q.r then
			local r = q.r
			if r < 3.2 then return r < 1.4 and "a1mch" or "a1gli", 1 end
			if r > 6.2 and r < 7.2 or r > 15.4 and r < 16.4 then return "a1glic", 1 end
			if r < 6.2 then local a = math.deg(math.atan2(q.dy, q.dx)) % 45 return abs(a - 22.5) < 8 and "a1mch" or q.k == 1 and "a1kam" or "a1kamc", 1 end
			if r < 15.4 then return q.s > .5 and "a1mch" or q.k == 1 and "a1kam" or "a1kamc", 1 end
			return q.k == 1 and "a1traw" or "a1trawc", 0
		end
		if q.sz < 1.7 or q.rd and (q.rd < 3 or q.rd > 10.6 and q.rd < 12) then return q.s > .45 and "a1mch" or q.k == 1 and "a1kam" or "a1kamj", 1 end
		if q.dw < 1.6 and q.s > -.2 then return "a1trawc", 0 end
		return q.s > .42 and "a1trawj" or q.s < -.5 and "a1mch" or q.k == 1 and "a1traw" or "a1trawc", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "a1spod" or "a1spodc" end,
	woda = { "a1wod", "a1wodj", "a1wod" }, brzeg = { "papirus", .3, "kamien", .1 }, naWodzie = { { "lilia", .1 } },
	sciany = { { "misa", 14, 12 }, { "skrzydlo", 18, 6 }, { "krzak", 14, 6 }, { "kamien", 10, 7 }, { "bloki", 10, 8 }, { "stela", 5, 14 }, { "helikonia", 8, 8 }, { "kolumna", 5, 13 } },
	luz = { { "kepa", 80, 1.8 }, { "paproc", 40, 2.4 }, { "lisciol", 46, 2 }, { "glif", 16, 5 }, { "orchidea", 16, 3 }, { "grzybek", 12, 3 } },
	jezioro = { "wodospad" },
	arena = { tyl = { "glowaD", "piramidka" }, mur = { { "totem", 3 }, { "misa", 5 }, { "kolumna", 3 }, { "skrzydlo", 4 } }, krag = { { "glif", 10.6, 12 } }, tron = true },
	duza = { tyl = { "piramidka" }, mur = { { "misa", 3 }, { "stela", 2 }, { "kolumna", 2 } }, krag = { { "glif", 7.4, 8 } } },
	tematy = {
		{ tyl = { "glowaD" }, mur = { { "misa", 2 }, { "bloki", 2 }, { "skrzydlo", 2 } }, luz = { { "glif", 3 } } }, -- kamienna głowa
		{ tyl = { "piramidka" }, mur = { { "stela", 2 }, { "misa", 2 }, { "kolumna", 1 } }, luz = { { "lisciol", 8 } } }, -- świątynka
		{ mur = { { "totem", 3 }, { "misa", 2 } }, luz = { { "glif", 5 } } }, -- totemy
		{ tyl = { "wodospad" }, mur = { { "helikonia", 3 }, { "skrzydlo", 3 }, { "kamien", 2 } }, luz = { { "orchidea", 6 } } }, -- wodospad
		{ tyl = { "figD" }, mur = { { "korzen", 3 }, { "krzak", 2 } }, luz = { { "grzybek", 6 }, { "paproc", 6 } } }, -- wielki figowiec
		{ mur = { { "kolumna", 4 }, { "bloki", 3 }, { "glowa", 1 } }, luz = { { "glif", 4 }, { "kepa", 6 } } }, -- ruiny
		{ mur = { { "raflezja", 2 }, { "dzban", 2 }, { "helikonia", 2 } }, luz = { { "platek", 8 } } }, -- kwiaty
	},
}
-- ---------- kot z zadaniem: archeolog bez kapelusza ----------
local function kapelusz(f)
	local o = R.model(35, 1.4) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] local b = o:at(0, 0, .3 + z * .1, 0, 1, 0, -8)
	kr(b, 0, 0, 0, 13, 1, PAL.a1pien) kr(b, 0, 0, 1, 7.6, 4, PAL.a1pien) kr(b, 0, 0, 1.2, 8, 1.4, PAL.a1czr) b:m(0, 0, 5, 5, 2.4, .8, PAL.a1pienc) b:m(0, 0, 5.2, 4.4, .8, .7, PAL.a1pienj) b:m(3, -2.6, 2, 1, 1, 4.6, PAL.a1mag) b:m(3, -2.6, 5.6, 1.2, .9, 1.6, PAL.a1tur)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 8.4, sin(a) * 8.4, 3 + (i + f) % 4 * 1.6, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "a1kot3", n = "ARCHIE OLOGIST",
	nowe = "I found the lost city!\nThen I lost my hat.\nThe city is less warm.", ma = "Brown hat, one feather.\nIt fell off when the\nstatue blinked at me.", gotowe = "My hat! Now I look\nlike I know where\nI am. I do not.", koniec = "Take this. It is ancient.\nI mean dusty.",
	ile = function() return require(script.Parent.Kampania).st.a1kon and 1 or 0 end, trzeba = 1, zl = 10400, exp = 1300,
	rzecz = { k = "a1kon", tab = "LUCKY HAT", n = "HAT FOUND", m = kapelusz }, nag = "helms", jak = 5,
}
L.RADAK = "The lucky hat glitters on one of the side glades."
L.KOT = { "a1kot3", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAL.a1pien, n = PAL.a1pienj, b = PAL.a1czrc, szal = PAL.a1mag },
		tulow = function(b) b:m(0, -3.1, 1, 7.4, .6, 4.6, PAL.l1zboze) b:at(0, -.36, .34, 0, 1, 0, 38):m(0, 0, -3.4, 1.1, .5, 7.4, PAL.a1pienj) b:m(3.6, -3, -.4, 2.6, 2.4, 3, PAL.a1pienc) b:m(3.6, -4.3, .8, 1.2, .4, .8, ZL) b:at(-.42, -.24, .1, 0, 1, 0, 24):m(0, 0, -1, 1.8, 1.8, 6.4, PAL.krem) end,
		-- czubek głowy bez kapelusza: opalenizna z odciskiem i liść w zastępstwie
		glowa = function(h) h:m(0, .4, 9.8, 6, 5, .6, PAL.a1kamj) h:at(.02, -.1, 1.04, 30, 1, -8):m(0, 0, 0, 8.6, 5, .5, PAL.a1lisj) h:at(.02, -.1, 1.04, 30, 1, -8):m(0, 0, .5, 8, .7, .4, PAL.a1lim) for q = -1, 1, 2 do h:m(q * 2.2, -5.3, 4.8, 3, .5, 2.8, INK) h:m(q * 2.2, -5.6, 5.4, 1.8, .4, 1.6, PAL.blyskj) end h:m(0, -5.4, 6, 1.6, .5, .7, INK) end }
end }

for k, q in Rz do L[k] = q end -- skrzynie, krata, murek, rupiecie, schowki, teren, kot z zadaniem
return L
