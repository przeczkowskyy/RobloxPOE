--!native
--!optimize 2
-- Kraina leśna 5, wygląd: duchy z liści, chodzące pnie, posągi, korzenie, kamienny strażnik oraz rzeczy krainy (skrzynie, krata, ołtarzyk, schowki). Główny boss jest w Las5b.luau, zachowania w Las5.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, KOR, KORJ, LIS, LISJ, ZLO, KAM, BL = PAL.tusz, PAL.papier, PAL.l5kora, PAL.l5koraj, PAL.l5lis, PAL.l5lisj, PAL.l5zlo, PAL.l5kam, PAL.blyskj
local BAR = { LIS, LISJ, ZLO, PAL.zloto, PAL.fiolet } -- barwy jesiennych liści
local function kr(o, z, r, h, k) for _, q in { { 1, .55 }, { .55, 1 }, { .82, .82 } } do o:m(0, 0, z, q[1] * r, q[2] * r, h, k) end end
M.kr = kr
-- wspólny rytm czterech nóg: nr klatki 0..7 -> wychylenie nogi i (1, 2 = przód, 3, 4 = tył)
local function krok4(f, i) return sin(f / 8 * 2 * pi + ({ 0, pi, pi, 0 })[i]) end

-- ---------- potwory (0,1 klocka, przód patrzy na -y) ----------
-- duch z liści w drewnianej kociej masce. f: 0-3 unosi się, 4 zamach, 5 cios, 6-7 rozsypuje się i znika
function M.duch(rot, f)
	local o = R.model(rot, 1.45)
	local zn, bob = f - 5, ({ 0, .8, 1.4, .8 })[f % 4 + 1]
	if f > 5 then -- same liście na wietrze, w środku mruga maska
		for i = 0, 11 do local a, r = i * 2.4 + f, 2 + (i * 7 % 5) * (zn > 1 and 1.3 or .8) o:at(cos(a) * r * .1, sin(a) * r * .1, .15 + i * .13, i * 40, 1, i * 25):m(0, 0, 0, 2.6, 1.8, .6, BAR[i % 5 + 1]) end
		if zn == 1 then o:m(0, -1, 9, 4, 1.4, 4, PAP) for q = -1, 1, 2 do o:m(q * 1, -1.9, 10.6, 1, .4, 1.4, INK) end end
		return R.duszek(o, { prog = .4 })
	end
	local prze = f == 4 and -26 or f == 5 and 44 or 8
	-- ogon z liści zwija się ku ziemi
	for i = 0, 4 do local w = 1.6 + i * .95 local a = f * .9 - i * .7 o:at(cos(a) * (4 - i) * .035, .05 * (4 - i) + sin(a) * (4 - i) * .03, .12 + i * .13 + bob * .1, a * 40, 1):m(0, 0, 0, w, w * .8, 1.6, i % 2 == 0 and LIS or LISJ) end
	local b = o:at(0, 0, .72 + bob * .1, 0, 1, prze)
	kr(b, 0, 7.4, 3.4, LIS) kr(b, 3, 6, 2.4, LISJ)
	for i = 0, 5 do local a = i * pi / 3 + f * .3 b:at(cos(a) * .36, sin(a) * .34, .02 + i % 2 * .14, a * 57, 1, 0, 30):m(0, 0, 0, 2.6, 1.9, .7, BAR[(i + 2) % 5 + 1]) end
	-- grzywa z liści dookoła drewnianej maski
	local h = b:at(0, -.04, .52, 0, 1.12, -prze * .6)
	h:m(0, .6, .4, 5.4, 3.6, 5, LIS) h:m(0, 2.4, 1.2, 3.6, 2, 3.6, LISJ)
	for i = 0, 8 do local a = i * 2 * pi / 9 + .35 + f % 2 * .12 h:at(sin(a) * .34, i % 2 * .08 - .06, .28 + cos(a) * .33, 0, 1, 0, a * 57.3):m(0, 0, -1, 2.6, 1.4, i % 2 == 0 and 3.8 or 3, BAR[i % 5 + 1]) end
	h:m(0, -2.2, .2, 5.6, 1, 5, PAP) h:m(0, -2.2, -.5, 3.6, 1, 1, PAP) h:m(0, -2.9, .2, 2.6, .5, 1.4, PAL.krem) h:m(0, -3.2, 1.1, 1, .4, .7, LIS)
	for q = -1, 1, 2 do
		h:m(q * 1.9, -2.3, 5, 1.9, 1.1, 2.6, PAP) h:m(q * 1.9, -2.9, 5.2, .9, .3, 1.5, LISJ) h:at(q * .14, -.28, .23, 0, 1, 0, q * -16):m(0, 0, 0, 1.9, .3, 1.7, INK) h:m(q * 1.3, -3.1, 2.7, .8, .3, .9, f > 3 and PAL.slepia or BL) h:m(q * 2.1, -2.9, .9, 1, .3, .5, LISJ)
		-- rękawy i szpony z gałązek
		local r = b:at(q * .36, -.05, .36, 0, 1, f == 4 and -150 or f == 5 and -74 or -30 + bob * 8, q * (f == 4 and -24 or -26))
		r:m(0, 0, -4.6, 2.6, 2.4, 5, LISJ) r:m(0, 0, -5.4, 3.2, 2.9, 1.4, LIS) for i = -1, 1 do r:m(i * 1, 0, -7.4, .6, .6, 2.4, KOR) end
	end
	return R.duszek(o, { prog = .42 })
end
-- pusty pień na korzeniach strzela żołędziami jak moździerz. an: stoi 4, idzie 8, mierzy 3 (0-1 celuje w górę, 2 odrzut)
function M.dzialo(rot, an, f)
	local o = R.model(rot, 1.5)
	local bob, tul = 0, 0
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] elseif an == "idzie" then bob = abs(krok4(f, 1)) * 1.2 tul = krok4(f, 1) * 5 end
	for i = 1, 4 do
		local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1
		local r = an == "idzie" and krok4(f, i) or 0
		o:at(q * .4, p * .36 - r * .2, max(0, r) * .12 + .3, q * p * -30, 1, 0, q * 26):m(0, 0, -3, 2, 2, 5, KOR) o:m(q * 5, p * 4.4 - r * 2, max(0, r) * 1.2, 2.6, 2.8, 1.4, KORJ)
	end
	local kat = an == "mierzy" and ({ -38, -44, -30 })[f + 1] or -14
	local b = o:at(0, an == "mierzy" and f == 2 and .22 or 0, .52 + bob * .1, 0, 1, kat, tul)
	-- lufa: ośmiokątna kłoda z korą i wydrążonym środkiem
	for _, q in { { 8.4, 5.2 }, { 5.2, 8.4 }, { 7.2, 7.2 } } do b:m(0, 0, 3.4 - q[2] / 2, q[1], 13, q[2], KOR) b:m(0, -6.6, 3.4 - q[2] / 2, q[1] * 1.08, 1.6, q[2] * 1.06, KORJ) b:m(0, 6, 3.4 - q[2] / 2, q[1] * .9, 1.6, q[2] * .9, KORJ) end
	b:m(0, -7.5, .8, 5.4, .3, 5.4, INK) b:m(0, -7.7, .8, 3.4, .3, 3, an == "mierzy" and f < 2 and PAL.wieko or INK) b:m(0, -7.8, 3.2, 3.8, .4, 1.4, an == "mierzy" and f < 2 and PAL.skrzynia or INK)
	b:m(0, 1, 7, 6.4, 7, 1, LIS) b:m(1, 3, 7.8, 4, 3.6, 1, ZLO) b:m(-2, -2, 7.6, 2.6, 2.4, .8, LISJ)
	for q = -1, 1, 2 do -- oczy po bokach wylotu, brwi z kory, gałązka z liściem
		b:m(q * 3.4, -5.4, 6.2, 2.8, 2.4, 2.8, PAP) b:m(q * 3.4, -6.7, 6.9, 1.4, .4, 1.6, INK) b:at(q * .34, -.58, .9, 0, 1, 0, q * -24):m(0, 0, 0, 3.4, 2.4, .9, KORJ)
		b:at(q * .3, .5, .7, q * 20, 1, -20, q * 40):m(0, 0, 0, .9, .9, 4.4, KORJ) b:at(q * .3, .5, .7, q * 20, 1, -20, q * 40):m(0, 0, 4, 2.6, 2.2, 1.6, q > 0 and ZLO or LISJ)
	end
	if an == "mierzy" and f == 2 then b:m(0, -9.4, 1.4, 5, 2.4, 4.4, PAP) b:m(0, -11.4, 2, 3.4, 2, 3, BL) end
	return R.duszek(o, { prog = .5 })
end
-- stary drzewiec. an: stoi 4, idzie 8, celuje 2 (kołysze się w tył), pada 3, lezy 2 (macha nogami), bije 5 (0-2 zamach konarem, 3-4 cios)
function M.drzewiec(rot, an, f)
	local o = R.model(rot, 1.75)
	local s, bob, prze, l, p, tul = 0, 0, 2, -10, -10, 0
	if an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] elseif an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(s) * 1.2 prze = 6 tul = s * 7 l, p = -14 + s * 26, -14 - s * 26
	elseif an == "celuje" then prze, l, p = -13 - f * 4, -168, -168 tul = f * 6 - 3 elseif an == "pada" then prze, l, p = ({ 24, 58, 84 })[f + 1], -170, -170 elseif an == "lezy" then prze, l, p = 88, -160 + f * 24, -160 - f * 24
	elseif an == "bije" then p = ({ -90, -130, -160, -50, -20 })[f + 1] prze = ({ -4, -8, -10, 16, 18 })[f + 1] l = 20 end
	local lezy = an == "lezy" or an == "pada" and f == 2
	for q = -1, 1, 2 do
		local z = lezy and 2.4 + (an == "lezy" and (f == 0) == (q > 0) and 2.6 or 0) or max(0, s * q) * 2
		o:m(q * 2.4, .4 - s * q * 2.4, z, 3.2, 3.4, 4.6, KOR) o:m(q * 2.6, -.8 - s * q * 2.4, z, 3.8, 5, 1.6, KORJ) for i = -1, 1 do o:m(q * 2.6 + i * 1.3, -3.6 - s * q * 2.4, z, 1, 1.4, 1, KOR) end
	end
	local b = o:at(0, 0, (lezy and 2.6 or 4) * .1 + bob * .1, 0, 1, prze, tul)
	b:m(0, 0, 0, 7.4, 6, 13, KOR) b:m(0, 0, .4, 6, 7.2, 11.6, KOR) b:m(0, .2, 13, 6, 5, 6, KOR)
	for _, q in { { -2.6, 1.6, 7 }, { 2.7, 5, 7.6 }, { -1, 9.4, 3 }, { 1.2, .6, 3.4 } } do b:m(q[1], -3.5, q[2], .9, .6, q[3], KORJ) end
	-- twarz w dziupli: świecące oczy, szczerbaty uśmiech
	b:m(0, -3.6, 5.6, 5.4, .5, 2.6, INK) for i = -1, 1 do b:m(i * 1.7, -3.9, i == 0 and 5.6 or 7, 1, .3, 1.2, PAL.krem) end
	for q = -1, 1, 2 do b:m(q * 1.7, -3.6, 9.2, 2, .5, 2.2, INK) b:m(q * 1.6, -3.9, 9.6, 1.1, .3, 1.2, lezy and INK or BL) b:at(q * .18, -.36, 1.18, 0, 1, 0, q * -26):m(0, 0, 0, 2.8, .9, 1, KORJ) end
	b:m(0, -4, 8.4, 1.2, 1.2, 1.6, KORJ) -- sękaty nos
	-- korona: warstwy liści i gniazdko
	for i, q in { { 0, .6, 16.4, 10, 5, LIS }, { -4.6, -1.6, 17.4, 6.4, 4.6, LISJ }, { 4.8, -2, 16.8, 6, 5, ZLO }, { .4, -4, 18, 6.6, 4.4, LIS }, { 4, 3.4, 18, 6.4, 4.4, LISJ }, { -3.6, 3.8, 18.4, 6.4, 4.4, ZLO }, { -.6, .2, 21, 7.4, 3.6, LISJ }, { 1.4, -.6, 23.8, 4.6, 2.6, PAL.zloto } } do
		b:m(q[1], q[2], q[3], q[4], q[4] * .74, q[5], q[6]) b:m(q[1], q[2], q[3] + .4, q[4] * .74, q[4], q[5] - .8, q[6]) if i > 1 and i < 7 then b:m(q[1], q[2], q[3] + q[5], q[4] * .55, q[4] * .55, .9, q[6]) end
	end
	b:m(-1.4, -2.6, 23.4, 3.6, 3, 1.2, PAL.wieko) b:m(-1.4, -2.6, 24.6, 1.8, 1.8, 1.7, PAL.niebj) b:m(-1.4, -3.7, 25.2, .7, .6, .5, PAL.zloto) -- gniazdko z ptaszkiem
	for q = -1, 1, 2 do
		local r = b:at(q * .44, -.02, 1.3, 0, 1, q > 0 and p or l, q * (an == "celuje" and 14 or -16))
		r:m(0, 0, -5.4, 2.2, 2.2, 6, KOR) r:m(q * .3, -.2, -9.8, 2.8, 2.8, 5, KORJ) for i = -1, 1 do r:m(i * 1.1 + q * .3, 0, -12.4, .8, .9, 3, KOR) end r:m(q * 1.6, .4, -4, 2.6, 2.4, 2, q > 0 and LISJ or ZLO)
	end
	return R.duszek(o, { prog = .55 })
end
-- kamienny kot z tarczą, rusza się tylko, gdy nikt nie patrzy. an: stoi 1, idzie 8, bije 5 (0-2 cofa tarczę, 3-4 uderza)
function M.posag(rot, an, f)
	local o = R.model(rot, 1.6)
	local C, CJ = KAM, PAL.skalaj
	local s, bob, prze, t = 0, 0, 0, 0
	if an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(s) * 2 prze = 20 elseif an == "bije" then t = ({ 1.6, 2.4, 2.8, -4.4, -3.6 })[f + 1] prze = ({ -8, -12, -14, 20, 16 })[f + 1] end
	for q = -1, 1, 2 do local z = max(0, s * q) * 2.6 o:m(q * 2, -.4 - s * q * 3, z, 2.8, 3.4, 4.4 + min(0, bob), C) o:m(q * 2, -1.2 - s * q * 3, z, 3, 4.6, 1.4, CJ) end
	local b = o:at(0, 0, (3.8 + bob * .6) * .1, 0, 1, prze)
	b:m(0, 0, 0, 7, 5.6, 7.4, C) b:m(0, 0, 6.6, 7.8, 6.2, 1.4, CJ) b:m(1.6, 1, 8, 4, 3.6, .5, LIS) b:m(-2.4, -2.9, 1, .6, .5, 4, INK) b:m(-1.6, -2.9, 3.6, 1.6, .5, .6, INK) -- mech i pęknięcia
	b:at(0, .3, .12, 0, 1, -34 - s * 8):m(0, 0, 0, 1.6, 1.6, 7, C)
	local h = b:at(0, -.05, .8, 0, 1, -prze * .7)
	h:m(0, 0, 0, 7.4, 6, 5.8, C) h:m(0, -3.2, .3, 4, 1.2, 2.2, CJ) h:m(0, -3.9, 1.7, 1.2, .4, .8, INK) h:m(-1.6, .4, 5.8, 3.4, 3.6, .6, ZLO) h:m(2.4, -2.6, 3.8, .5, .8, 2, INK)
	for q = -1, 1, 2 do h:m(q * 1.8, -3, 2.4, 1.7, .5, 1.8, INK) h:m(q * 1.7, -3.2, 2.6, 1, .4, 1.2, an == "stoi" and PAL.skala or PAL.slepia) h:m(q * 2.5, .2, 5.6, 2.2, 1.8, 2.4, C) h:m(q * 2.5, -.8, 5.8, 1.1, .3, 1.3, CJ) end
	-- tarcza z łapką
	local w = b:at(-.12, (-4.2 + t) * .1, .14)
	w:m(0, 0, -1.6, 7.8, 1.2, 8, PAL.skala) w:m(0, 0, -3, 5.4, 1.2, 1.6, PAL.skala) w:m(0, -.6, -.6, 5.8, .5, 6, CJ) w:m(0, -.9, .4, 2.6, .5, 2.2, BL) for i = -1, 1 do w:m(i * 1.5, -.9, i == 0 and 3.4 or 2.9, 1, .5, 1.2, BL) end
	b:at(-.36, -.1, .6, 0, 1, -70):m(0, 0, -3.6, 2, 2.2, 4, C) b:at(.4, 0, .64, 0, 1, an == "bije" and 30 or 10 + s * 30):m(0, 0, -5, 2.2, 2.4, 5.4, C)
	return R.duszek(o, { prog = .5, hatch = true })
end
-- dłoń z korzeni. f: 0-3 kiwa palcami, 4-5 wyrasta, 6 zaciska się na kimś, 7 unosi pięść, 8 wali pięścią
function M.korzen(rot, f)
	local o = R.model(rot, 1.6)
	for i = 0, 6 do local a = i * .9 + .3 o:m(cos(a) * 5.4, sin(a) * 5, 0, 4, 3.8, 1.4 + i % 3 * .7, i % 2 == 0 and PAL.l5sciol or PAL.l5sciolc) end o:m(0, 0, 0, 8, 7.6, 1.4, PAL.l5sciol)
	local h = f == 4 and -7.4 or f == 5 and -3.4 or f == 7 and 2 or f == 8 and -5 or 0
	local ku = f > 5 -- zaciśnięta
	local b = o:at(0, 0, h * .1, 0, 1, f == 7 and -24 or f == 8 and 62 or 6)
	b:m(0, 0, -2, 4.6, 4.2, 9, KOR) b:m(.6, .3, -2, 3.4, 5, 8, KORJ) b:m(0, 0, 6.6, 7.4, 4, 5.4, KOR) b:m(0, -.2, 7.4, 8.2, 3.2, 3.6, KOR) b:m(-3.4, 1.4, 4, 2, 2, 1.6, LISJ) b:m(2.4, 2.2, 2.4, 2, 2, 1.4, ZLO)
	-- oko na środku dłoni
	b:m(0, -2.4, 7.4, 4.4, .6, 3.4, INK) b:m(0, -2.8, 7.8, 3.4, .4, 2.6, BL) b:m(0, -3.1, 8, .9, .3, 2.2, INK) b:m(0, -3, 10.6, 5, 1.2, 1, KORJ)
	for i = 0, 3 do
		local x = -3 + i * 2 local kiw = ku and 0 or sin(f * pi / 2 + i * .9) * 10
		local p = b:at(x * .1, 0, 1.16, 0, 1, ku and 62 or 12 + kiw, x * (ku and 1 or 4))
		p:m(0, 0, 0, 1.7, 1.8, 4, KORJ) local q = p:at(0, 0, .38, 0, 1, ku and 80 or 26 + kiw) q:m(0, 0, 0, 1.4, 1.5, 3.4, KOR) q:at(0, 0, .32, 0, 1, ku and 40 or 30):m(0, 0, 0, 1, 1.1, 2.2, PAL.krem)
	end
	local k = b:at(.38, -.04, .8, 0, 1, ku and 60 or 10, ku and -20 or 52) k:m(0, 0, 0, 1.9, 1.9, 3.8, KORJ) k:at(0, 0, .36, 0, 1, 30, ku and -50 or -30):m(0, 0, 0, 1.4, 1.5, 3, KOR)
	return R.duszek(o, { prog = .45 })
end
-- ziemia rusza się tam, gdzie pod spodem pełznie korzeń
function M.kopczyk(f) local o = R.model(f * 40, 1.15) for i = 0, 5 do local a = i * pi / 3 + f o:m(cos(a) * 5, sin(a) * 5, 0, 4.6, 4.4, 1.4 + (i + f) % 3, i % 2 == 0 and PAL.l5sciol or PAL.l5sciolc) end o:m(0, 0, 0, 7.6, 7.4, 3.2 + f % 2, PAL.l5sciol) o:at(0, 0, .3, f * 30, 1, 40):m(0, 0, 0, 1.6, 1.6, 4, KORJ) o:m(2.4, -2, 3, 2.4, 1.8, .6, BAR[f % 5 + 1]) return R.duszek(o, { prog = .5 }) end
-- duch jelenia. an: stoi 4, idzie 8, celuje 2 (poroże w dół, grzebie kopytem), skok 1
function M.jelen(rot, an, f)
	local o = R.model(rot, 1.55)
	local C, CJ, A = PAL.niebj, PAL.oslonaj, PAL.krem
	local bob, gl, tul = 0, 0, 0
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] gl = ({ 0, 3, 6, 3 })[f + 1] elseif an == "idzie" then bob = abs(krok4(f, 1)) * 2 tul = krok4(f, 1) * 7 gl = 14 elseif an == "celuje" then gl, tul = 74, 8 else tul, bob, gl = -20, 1, 20 end
	for i = 1, 4 do
		local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1
		local r = an == "idzie" and krok4(f, i) or an == "celuje" and i == 1 and (f == 0 and 1 or -.6) or an == "skok" and -p * 1.4 or 0
		local n = o:at(q * .2, p * .46, .62 + bob * .1, 0, 1, r * 34) n:m(0, 0, -6, 1.7, 1.8, 6.6, C) n:m(0, -.1, -6.4, 1.9, 2.2, 1.4, PAL.fioletc)
	end
	local b = o:at(0, 0, .6 + bob * .1, 0, 1, tul)
	b:m(0, .4, 0, 5.4, 11, 5, C) b:m(0, .4, 4.6, 4.2, 9.6, 1, CJ) b:m(0, -.4, -.4, 4, 8, 1, CJ) b:m(0, 6.4, 3, 1.8, 1.6, 2.8, PAP) for i = 0, 3 do b:m(i % 2 * 2 - 1, -3 + i * 2.4, 5.5, .9, .9, .3, PAP) end
	-- mgła zamiast ogona i grzywa z liści
	for i = 0, 2 do b:m(0, 7.4 + i * 1.8, 2 - i + sin(f + i) * .6, 2.6 - i * .6, 2, 2.2 - i * .4, CJ) end
	local s = b:at(0, -.42, .4, 0, 1, 26 + gl * .5) s:m(0, 0, 0, 3.2, 3.4, 6.4, C) s:m(0, 1.8, .6, 1.8, 1, 5.4, LISJ) s:m(0, 1.8, 3.6, 2.4, 1.2, 2, ZLO)
	local h = s:at(0, -.02, .62, 0, 1, -26 + gl * .4)
	h:m(0, -.6, 0, 4, 4.4, 3.8, C) h:m(0, -3.6, -.2, 2.6, 3, 2.4, CJ) h:m(0, -5.2, 1, 1.4, .5, 1, PAL.fioletc)
	for q = -1, 1, 2 do
		h:m(q * 1.9, -1.8, 1.6, .5, 1.5, 1.5, BL) h:at(q * .2, .1, .3, 0, 1, 0, q * 50):m(0, 0, 0, 1.2, .8, 3, C)
		-- świecące poroże
		local r = h:at(q * .13, .04, .36, 0, 1, -14, q * 24) r:m(0, 0, 0, 1, 1, 5.4, A) r:at(0, 0, .3, 0, 1, 40):m(0, 0, 0, .8, .8, 3.6, A) local r2 = r:at(0, 0, .5, 0, 1, -10, q * -26) r2:m(0, 0, 0, .9, .9, 5, A) r2:m(0, 0, 4.6, 1.3, 1.3, 1.3, BL) r2:at(0, 0, .2, 0, 1, 0, q * 58):m(0, 0, 0, .8, .8, 3.4, A) r2:at(0, 0, .2, 0, 1, 0, q * 58):m(0, 0, 3.2, 1.2, 1.2, 1.2, BL)
	end
	return R.duszek(o, { prog = .45 })
end
-- szepczący totem: trzy kocie głowy jedna na drugiej. f = drży, z = 2 rozwalany; kol = barwa blasku (totemy króla są inne)
function M.l5totem(f, z, kol)
	local o = R.model(45, 1.7) kol = kol or BL
	local d = ({ 0, .6, 0, -.6 })[f % 4 + 1]
	kr(o, 0, 15, 2, PAL.skala) for i = 0, 4 do local a = i * 1.26 o:m(cos(a) * 6.4, sin(a) * 6, 0, 3, 3, 1 + i % 2, LIS) end
	for i = 0, z == 2 and 1 or 2 do
		local b = o:at(d * (i % 2 == 0 and .1 or -.1), 0, .2 + i * .92, z == 2 and i == 1 and 14 or 0, 1 - i * .07, 0, z == 2 and i == 1 and 9 or 0)
		local c, a = i == 1 and KOR or KORJ, ({ LIS, PAL.fiolet, ZLO })[i + 1]
		b:m(0, 0, 0, 9.4, 8.6, 8.8, c) b:m(0, 0, 7.6, 10.2, 9.4, 1.2, a) b:m(0, -4.5, 0, 6, .8, 3.4, PAL.krem) b:m(0, -5, 2.4, 1.6, .5, 1, INK) b:m(0, -5.1, .7, f % 2 == 1 and 3 or 2, .3, f % 2 == 1 and 1.6 or .7, INK)
		for q = -1, 1, 2 do b:m(q * 2.4, -4.5, 4.2, 2.6, .6, 2.4, INK) b:m(q * 2.4, -4.8, 4.6, i == 2 and 1.8 or 1.6, .4, 1.5, kol) b:at(q * .24, -.46, .68, 0, 1, 0, q * -20):m(0, 0, 0, 3, .8, .9, a) for w = 0, 1 do b:m(q * 4.8, -2.6, 1.2 + w * 1.4, .4, 3, .6, PAL.krem) end b:at(q * .5, .1, .3, 0, 1, 0, q * 62):m(0, 0, 0, 3, 2.4, 3.4, c) end
	end
	if z == 2 then o:m(-1, 1, 19.6, 6, 5, 1, INK) o:m(6.6, -4, 0, 4, 4, 3.4, KOR) o:m(-7, 4, 0, 3.4, 3, 2.4, KORJ) else for q = -1, 1, 2 do o:m(q * 2.7 + d, 0, 28.4, 2.4, 2.4, 2.8, KORJ) o:m(q * 2.7 + d, -.9, 28.6, 1.1, .7, 1.4, LISJ) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- co zostaje po strażniku: głowa zsuwa się na stos, potem już tylko kopczyk z dzwonkiem i kwiatkiem
function M.kopiecS(f)
	local o = R.model(45, 2.75) local C, CJ, CC = KAM, PAL.skalaj, PAL.skala
	for i, q in { { -4, -2, 4.6 }, { 4, -3, 4 }, { 3.6, 3.4, 5 }, { -3.4, 4, 4.4 }, { 0, -5, 3.6 }, { -6.4, 1, 2.6 }, { 6.6, 0, 2.8 }, { .6, 6.4, 3 } } do o:at(q[1] * .1 * (1 + f * .16), q[2] * .1 * (1 + f * .16), 0, i * 33, 1, 0, i % 3 * 5 - 5):m(0, 0, 0, q[3] + 1, q[3], q[3] * (.95 - f * .12), i % 3 == 0 and CJ or i % 2 == 0 and C or CC) end
	o:at(0, .4, 0, 12):m(0, 0, 0, 6.4, 6, 5.4 - f, C) o:at(.1, .2, .5 - f * .1, 40):m(0, 0, 0, 4, 3.6, 2.6, CJ) o:m(-2.6, 2.4, 4.6 - f, 3, 2.4, .6, LIS) o:m(3.4, 3, 4.6 - f * .7, 2, 2, .6, ZLO)
	-- głowa śpi do końca
	local h = o:at(({ 0, -.06, -.12 })[f + 1], ({ -.2, -.42, -.5 })[f + 1], ({ .52, .2, 0 })[f + 1], 0, 1, ({ 6, 14, 4 })[f + 1], ({ 0, 10, 16 })[f + 1])
	h:m(0, 0, 0, 9, 7, 7, C) h:m(0, -.2, 1, 10, 6, 4.6, C) h:m(0, -3.8, .4, 5, 1.6, 2.8, CJ) h:m(0, -4.7, 2.2, 1.6, .5, 1, PAL.roz) h:m(1.6, .6, 7, 4.6, 4.4, .6, LIS)
	for q = -1, 1, 2 do h:m(q * 2.4, -3.6, 3.2, 2.8, .5, .8, INK) h:m(q * 3.2, .2, 6.6, 3, 2.4, 2, C) h:m(q * 3.4, .2, 8.4, 1.8, 1.8, 1.8, C) h:m(q * 3.2, -1.1, 6.9, 1.6, .3, 2, CJ) for i = 0, 1 do h:m(q * 5.4, -2.4, 1.2 + i * 1.2, 2.6, .4, .4, PAL.krem) end end
	if f > 0 then o:m(5, -5.4, 0, 2.8, 2.6, 2.8, PAL.zloto) o:m(5, -6.8, .3, .7, .4, 1.2, INK) end
	if f > 1 then h:m(-1.6, .4, 7.4, .6, .6, 3, PAL.drzewo4) for i = 0, 3 do local a = i * pi / 2 h:m(-1.6 + cos(a) * 1.1, .4 + sin(a) * 1.1, 10.2, 1.3, 1.3, .8, PAL.l5kwiat) end h:m(-1.6, .4, 10.4, 1.1, 1.1, 1.1, PAL.zloto) end
	return R.duszek(o, { prog = .7, hatch = true })
end
-- Old Stonepaw, kamienny kot strażnik. an: spi 2 (bochenek), stoi 4, idzie 8, bije 8 (0-1 zamach lewą, 2 pac, 3-4 zamach prawą, 5 pac, 6 obie w górę, 7 PAC), sklad 2 (kręci zadkiem), skok 1, laser 2, oglusz 2, kopiec 3 (rozsypuje się w stos kamieni)
function M.straz(rot, an, f, pek)
	if an == "kopiec" then return M.kopiecS(f) end
	local o = R.model(rot, 2.75)
	local C, CJ, CC = KAM, PAL.skalaj, PAL.skala
	local bob, gl, tul, og, bok = 0, 0, 0, 24, 0
	local lp = { 0, 0 } -- lewa, prawa przednia łapa: kąt zamachu
	if an == "spi" then bob, gl = -4 + f * .4, 12 elseif an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] og = 20 + f % 2 * 10 elseif an == "idzie" then bob = abs(krok4(f, 1)) * .8 bok = krok4(f, 1) * 4 gl = 6 og = 24 + krok4(f, 1) * 12
	elseif an == "bije" then lp = ({ { -70, 0 }, { -110, 0 }, { -30, 0 }, { 0, -70 }, { 0, -110 }, { 0, -30 }, { -130, -130 }, { -34, -34 } })[f + 1] tul = ({ -4, -8, 8, -4, -8, 8, -26, 10 })[f + 1] bok = ({ 6, 9, -4, -6, -9, 4, 0, 0 })[f + 1]
	elseif an == "sklad" then tul, bob, gl, og, bok = 15, -1, -6, 50, f * 14 - 7 elseif an == "skok" then tul, og, lp = -16, 4, { -80, -80 } elseif an == "laser" then tul, gl, og = -18, 14 + f * 2, 40 else tul, bob, gl, og = 8, -3, 20 + f * 6, 4 end
	local spi = an == "spi" or an == "oglusz"
	for i = 3, 4 do local q = i % 2 == 0 and 1 or -1 local r = an == "idzie" and krok4(f, i) or an == "skok" and 1.6 or 0 if not spi then o:m(q * 2.7, 4 - r * 2, max(0, r) * 1, 2.8, 3, 4.4, CC) end o:m(q * 2.9, (spi and 3.4 or 2.6) - r * 2, max(0, r) * 1, 3, 4.4, 1.4, CJ) end
	local b = o:at(0, 0, (4 + bob) * .1, 0, 1, tul, bok)
	b:m(0, .6, 0, 8, 10.6, 6, C) b:m(0, .8, .8, 8.8, 9, 4.4, C) b:m(0, 1, 5.8, 6.4, 8.4, 1, CJ) b:m(-1.4, 2, 6.6, 4.4, 5, .5, LIS) b:m(1.8, 3.6, 6.7, 2.4, 2.4, .6, ZLO) b:m(2.4, .4, 6.6, 1.6, 2, .5, LISJ)
	for _, q in { { 4.45, -1, 1.4, 3.2 }, { 4.45, 1, 3.4, .8 }, { -4.45, 2.6, 1, 3.6 }, { -4.45, 1, 3.6, .8 } } do b:m(q[1], q[2], q[3], .3, abs(q[4]) < 1 and 2.6 or .6, q[4], INK) end -- pęknięcia
	-- ogon zakończony dzwonem ziemi
	local t = b:at(0, .56, .4, 0, 1, og) for i = 0, 2 do t:m(0, 1.4, -1.2, 2.4 - i * .2, 3.4, 2.4 - i * .2, i % 2 == 0 and C or CC) t = t:at(0, .3, 0, 0, 1, 24) end t:m(0, 1, -1.8, 3.4, 3, 3.4, CJ)
	for q = -1, 1, 2 do
		local k = lp[q < 0 and 1 or 2]
		local r = an == "idzie" and krok4(f, q < 0 and 1 or 2) or 0
		if spi then b:m(q * 2.2, -5.4, -4 - bob + 0, 3.2, 3.6, 2, CJ) else
			local n = b:at(q * .3, -.4 - r * .16, .16 + max(0, r) * .06, 0, 1, k ~= 0 and k or -tul + r * 14)
			n:m(0, 0, -5.4, 3.2, 3.2, 6.6, C) n:m(0, -.6, -6, 3.8, 4.4, 2.2, CJ) for i = -1, 1 do n:m(i * 1.2, -3, -6, .8, .6, 1.2, k < -60 and PAL.pazur or CC) end n:m(0, -1.7, -1.4, 2, .3, .7, BL)
		end
	end
	-- obroża z dzwonkiem i głowa
	b:m(0, -4, 4.4, 6.8, 3.4, 1.8, PAL.fioletc) b:m(0, -6, 3.2, 2.4, 1.6, 2.4, PAL.zloto) b:m(0, -6.9, 3.4, .6, .3, 1, INK)
	local h = b:at(0, -.44, .58, 0, 1, gl - tul * .8, -bok * .6)
	h:m(0, 0, 0, 9, 7, 7, C) h:m(0, -.2, 1, 10, 6, 4.6, C) h:m(0, -3.8, .4, 5, 1.6, 2.8, CJ) h:m(0, -4.7, 2.2, 1.6, .5, 1, PAL.roz) h:m(0, -4.6, .9, .4, .4, 1.4, INK) h:m(1.6, .6, 7, 4.6, 4.4, .6, LIS) h:m(-2.4, 1, 7, 2.4, 2.6, .5, ZLO)
	local oko = an == "laser" and PAL.czer or spi and INK or BL
	for q = -1, 1, 2 do
		h:m(q * 2.4, -3.5, 2.8, 2.8, .5, an == "spi" and .8 or 2.4, INK) if an ~= "spi" then h:m(q * 2.4, -3.8, 3.1, 2, .4, 1.8, oko) if not spi then h:m(q * 2.2, -4, 3.1, .7, .3, 1.8, INK) end h:at(q * .24, -.38, .52, 0, 1, 0, q * -16):m(0, 0, 0, 3.4, 1, 1, CC) end
		h:m(q * 3.2, .2, 6.6, 3, 2.4, 2, C) h:m(q * 3.4, .2, 8.4, 1.8, 1.8, 1.8, C) h:m(q * 3.2, -1.1, 6.9, 1.6, .3, 2, CJ) for i = 0, 1 do h:m(q * 5.4, -2.4, 1.2 + i * 1.2, 2.6, .4, .4, PAL.krem) end
	end
	if pek then h:m(3.4, -3.6, 4.6, .5, .6, 2.6, INK) h:m(2.6, -3.7, 5.8, 2, .5, .5, INK) b:m(-3, -5.8, 1, .5, .4, 3, INK) end
	if an == "oglusz" then for i = 0, 2 do local a = i * 2.1 + f o:m(cos(a) * 7, -4 + sin(a) * 6, 16, 1.4, 1.4, 1.4, PAL.zloto) end end
	return R.duszek(o, { prog = .7, hatch = true })
end
-- ---------- pociski ----------
-- żołądź z łupiną
function M.l5zoladz(f) local o = R.model(f * 45, 1.5) local b = o:at(0, 0, .5, 0, 1, f * 45, f * 25) kr(b, -3, 5, 4.4, PAL.wieko) b:m(0, 0, -4, 1.6, 1.6, 1.2, PAL.krem) kr(b, 1.2, 6.4, 2.2, PAL.skrzynia) b:m(0, 0, 3.2, 1, 1, 2, PAL.pien) return R.duszek(o, { prog = .5 }) end

-- kamienny kłębek strażnika, toczy się i odbija od skał
function M.l5kulaK(f) local o = R.model(45, 2.2) local b = o:at(0, 0, .5, f * 45, 1, f * 45) b:m(0, 0, -4.6, 6.4, 6.4, 9.2, KAM) b:m(0, 0, -3.2, 9.2, 6.4, 6.4, KAM) b:m(0, 0, -3.2, 6.4, 9.2, 6.4, KAM) for i = -1, 1 do b:m(i * 2, 0, -4.8, .8, 6.8, 9.6, PAL.skala) b:m(0, i * 2.2, -2.8, 9.6, .8, 5.6, PAL.skala) end b:m(1, 1, 4.5, 3, 2.6, .5, LIS) return R.duszek(o, { prog = .5, hatch = true }) end

-- ---------- rzeczy krainy ----------
local function lisc(o, x, y, z, w, k, rot) o:at(x * .1, y * .1, z * .1, rot or 0):m(0, 0, 0, w, w * .66, .5, k) end
-- łapka z czterech klocków, na ścianie (przód) albo na płasko
local function lapka(o, x, y, z, k, c) o:m(x, y, z, 2.4 * k, .5, 1.8 * k, c) for i, q in { -1.5, -.5, .5, 1.5 } do o:m(x + q * k, y, z + (abs(q) > 1 and 1.7 or 2.3) * k, .8 * k, .5, 1 * k, c) end end
M.lapka = lapka
-- rupiecie: 1 kopiec liści, 2 stos kamyków z runą, 3 urna na kociej łapie, 4 pieniek z purchawkami
M.RUP = { 1, 2, 1, 3, 4 }
M.RUPKOL = { { LIS, ZLO, LISJ }, { KAM, PAL.skalaj, BL }, { PAL.fiolet, PAL.fioletj, PAP }, { KOR, KORJ, PAL.fioletj } }
function M.rupiec(typ, f)
	local o = R.model(f * 23 - 40, 1.1)
	if typ == 1 then
		for i = 0, 6 do local a = i * .9 + f o:at(cos(a) * .5, sin(a) * .5, 0, i * 50):m(0, 0, 0, 7, 5.4, 2.4 + (i * f) % 3, BAR[(i + f) % 4 + 1]) end kr(o, 2, 8.4, 3.4, BAR[f]) kr(o, 5.4, 5, 2, BAR[f % 3 + 1]) lisc(o, 1, -1, 7.4, 4, PAL.zloto, 30) lisc(o, -3, 2, 6, 3.4, PAL.fiolet, 70)
	elseif typ == 2 then
		o:m(0, 0, 0, 13, 11, 4.4, PAL.skala) o:m(.6, 0, 4.4, 9.6, 8.4, 3.8, KAM) o:m(-.4, .4, 8.2, 6.4, 5.6, 3, PAL.skalaj) o:m(0, -5.6, 1.4, 4, .4, .7, BL) o:m(0, -4.4, 5.8, 2, .5, .8, BL) if f > 1 then o:m(-.4, .4, 11.2, 3.6, 3.2, 1.8, KAM) end lisc(o, 2, 1, 8.3, 3.4, LIS, 20)
	elseif typ == 3 then
		local a, b = ({ PAL.fiolet, LIS, KAM })[f], ({ PAL.fioletj, ZLO, PAL.skalaj })[f]
		for q = -1, 1, 2 do o:m(q * 2.6, -1, 0, 2.4, 3.4, 1.6, b) o:m(q * 2.6, 2.6, 0, 2.4, 2.4, 1.6, b) end kr(o, 1.4, 9, 2, a) kr(o, 3.2, 12, 5, a) kr(o, 5, 12.4, 1.4, b) kr(o, 8.2, 9, 1.8, a) kr(o, 10, 5.4, 1.6, a) kr(o, 11.6, 8, 1.2, b) for q = -1, 1, 2 do o:m(q * 2, -6.4, 7, 1.4, .4, 1, INK) end
	else
		kr(o, 0, 12, 5 + f, KOR) kr(o, 5 + f, 10.6, .5, PAL.karton) kr(o, 5.5 + f, 5.6, .3, PAL.wieko) for i = 0, 3 do local a = i * 1.7 + f local z = 1.6 + i % 2 * 2 o:m(cos(a) * 6, sin(a) * 6, z, 1.4, 1.4, 1.6, PAL.krem) o:m(cos(a) * 6.4, sin(a) * 6.4, z + 1.6, 4, 3.6, 1.4, i % 2 == 0 and PAL.fiolet or PAL.fioletj) end
	end
	return R.duszek(o, { prog = .5 })
end
-- wejście na polanę króla zarasta korzeniami; e = 0..6, sr = środkowy kawałek z kocią twarzą
function M.krata(e, pion, sr)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.6, 10, .8, PAL.l5sciol) o:m(0, 0, .8, 3, 9, .4, KOR)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4.4
	for i = -1, 1 do for z = 0, h, 3.6 do local k = (z // 3.6 + i) % 4 o:m(sin(z * .5 + i * 2) * 1.4, i * 3.2 + cos(z * .4 + i) * .8, .8 + z, 2.6, 2.8, 4, k == 0 and KORJ or KOR) if k == 2 then o:m(1.8, i * 3.2, 2 + z, 1, 1, 1.4, PAL.krem) end end o:m(0, i * 3.2, h + 2.6, 1.8, 1.8, 2.4, KORJ) o:m(0, i * 3.2, h + 5, .9, .9, 1.4, PAL.krem) end
	for z = 7, h, 8 do o:m(1.9, 0, z, 1.4, 10, 1.6, KORJ) end
	if h > 12 then o:m(1.4, -2.6, h - 1, 3.4, 3, 2.4, LIS) o:m(-1, 3, h + 1, 3, 3, 2, ZLO) end
	if sr and h > 14 then o:m(2.8, 0, h * .5, .6, 6, 5.4, KAM) for q = -1, 1, 2 do o:m(3.1, q * 1.4, h * .5 + 2.6, .5, 1.5, 1.4, BL) o:m(2.8, q * 2.2, h * .5 + 5.2, .7, 1.7, 1.8, KAM) end o:m(3.1, 0, h * .5 + 1, .5, 2, .6, INK) end
	return R.duszek(o, { prog = .5 })
end
-- ukryty mur: splątane korzenie i kamienie, przez szpary bije złote światło; u = ile razy oberwał
function M.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 2 do for i = 0, 3 - w % 2 do
		if not (u == 1 and w == 2 and i ~= 0) and not (u > 1 and w > 0 and i ~= 2) then
			local y, x = -15 + i * 10 + (w % 2) * 5, (w * 2 + i) % 3 - 1
			if (w + i) % 2 == 0 then o:m(x, y, w * 7, 12, 9.8, 7.2, (w + i) % 3 == 0 and PAL.skalaj or KAM) o:m(x, y, w * 7 + 7.2, 8, 6, .6, i % 2 == 0 and LIS or ZLO) else o:m(x, y, w * 7, 11, 10.4, 7.2, KOR) o:m(x + 5.4, y - 2, w * 7, 1.2, 2, 7.6, KORJ) o:m(x + 5.4, y + 2.6, w * 7, 1.2, 1.6, 7.4, KORJ) end
		end
	end end
	for i = 0, 2 do o:at(.55, -1.2 + i * 1.1, .1, 0, 1, i % 2 == 0 and 34 or -30):m(0, 0, 0, 1.8, 2, u == 0 and 20 or u == 1 and 14 or 6, KORJ) end
	if u < 2 then for _, q in { { -10, 7 }, { 0, 7.2 }, { 10, 6.6 } } do o:m(6.7, q[1], q[2], .6, 1.4, 3, BL) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- skrzynia: wydrążony pień okuty złotem; ukryta jest z kamienia, a po królu wielka, z porożem i koroną
function M.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.8 or 1.25)
	local a, b, m = zl and PAL.fioletc or uk and PAL.skala or KOR, zl and PAL.korona or uk and KAM or KORJ, zl and PAP or uk and BL or PAL.zloto
	o:m(0, 0, 0, 15.6, 10.6, 1.4, b) o:m(0, 0, 1.2, 14.6, 9.8, 5.8, a) for q = -1, 1 do o:m(q * 6.4, 0, 0, 2.2, 11, 7.2, b) end for q = -1, 1, 2 do o:m(q * 3.4, -5, 2, 2.4, .5, 3.6, b) end
	for i, q in { { -7.4, -5 }, { 7.4, -4.4 }, { 7, 5 } } do o:at(q[1] * .1, q[2] * .1, 0, i * 50):m(0, 0, 0, 4.6, 1.8, 1.6, zl and PAL.zlotoc or KORJ) end
	if e > 0 then o:m(0, 0, 6.6, 12.8, 8.2, .9, PAL.zloto) for i = 0, 4 do o:m(-4.6 + i * 2.3, (i % 2) * 3 - 1.5, 7.2, 2, 2, 1.1, i % 2 == 0 and BL or PAL.zlotoc) end end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	w:m(0, -5, 0, 15.4, 10.6, 1.8, a) w:m(0, -5, 1.8, 13.6, 8.6, 1.5, a) w:m(0, -5, 3.2, 10.6, 5.6, .9, b) for q = -1, 1 do w:m(q * 6.3, -5, 0, 2.3, 11, 2.7, b) end
	if zl then
		for q = -1, 1, 2 do local r = w:at(q * .5, -.5, .3, 0, 1, 0, q * 26) r:m(0, 0, 0, 1.6, 1.6, 6, KORJ) r:at(0, 0, .3, 0, 1, 0, q * 46):m(0, 0, 0, 1.2, 1.2, 4, KORJ) r:m(0, 0, 5.4, 3, 2.6, 2, LIS) end
		kr(w:at(0, -.5, 0), 4, 5, 1.4, PAL.zloto) for q = -1, 1 do w:m(q * 1.8, -7, 5.2, 1.1, 1.1, 1.8, PAL.zloto) end w:m(0, -7.6, 5.4, 1, .5, 1, LISJ)
	elseif not uk then lisc(w, -3, -7, 4.2, 4, LIS, 20) lisc(w, 3.4, -3, 4.2, 3.6, ZLO, 60) for q = -1, 1, 2 do w:m(q * 4.4, -5, 3, 2.4, 1.8, 2, KORJ) end
	else w:m(0, -5, 4.1, 5, 3.4, .5, BL) end
	w:m(0, -10.6, -1.8, 3.2, .9, 3.6, m) w:m(0, -11, -.9, 1, .4, 1.6, INK)
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia: kamienna kocia głowa, która otwiera czaszkę jak wieko; pilnują jej cztery korzenie
function M.strongbox(stan, f)
	local o = R.model(0, 1.9)
	o:m(0, 0, 0, 20, 15, 1.4, PAL.skala) for i, q in { { -9, -6 }, { 9, -6 }, { -9, 6 }, { 9, 6 } } do local r = o:at(q[1] * .1, q[2] * .1, .1, 0, 1, 0, q[1] > 0 and -20 or 20) r:m(0, 0, 0, 2.6, 2.6, 7, KOR) r:m(0, 0, 7, 1.8, 1.8, 2.6, stan == 1 and (i + f) % 2 == 0 and BL or KORJ) end
	o:m(0, 0, 1.4, 16, 11, 8, KAM) o:m(0, -5.8, 1.8, 6, 1, 3.4, PAL.skalaj) o:m(0, -6.4, 3.8, 1.8, .5, 1.2, INK) for i = 0, 2 do o:m(-2 + i * 2, -6.4, 1.8, 1, .5, 1.2, PAP) end
	for q = -1, 1, 2 do o:m(q * 4.6, -5.6, 5, 4, .6, 3, INK) o:m(q * 4.6, -5.9, 5.4, 2.6, .5, 2.2, stan == 1 and (f % 2 == 0 and PAL.slepia or PAL.zloto) or stan > 1 and BL or PAL.skala) for i = 0, 1 do o:m(q * 8.6, -4, 2.4 + i * 1.6, 3, .5, .5, PAL.krem) end end
	if stan > 1 then o:m(0, 0, 9, 13, 8, .9, PAL.zloto) for i = 0, 4 do o:m(-5 + i * 2.5, i % 2 * 3 - 1.5, 9.8, 2, 2, 1.2, i % 2 == 0 and BL or PAL.zlotoc) end end
	local w = o:at(0, .55, .94, 0, 1, max(0, stan - 1) * -24)
	w:m(0, -5.5, 0, 16.6, 11.6, 3, KAM) w:m(0, -5.5, 3, 13, 8.6, 1.4, KAM) w:m(-2, -4, 4.4, 6, 5, .5, LIS) w:m(3, -6.6, 4.4, 3, 2.6, .5, ZLO) w:m(0, -11.4, .6, 1, .5, 2, INK)
	for q = -1, 1, 2 do w:m(q * 5.6, -5.4, 2.8, 4.4, 3.4, 3, KAM) w:m(q * 5.8, -5.4, 5.8, 2.6, 2.4, 2.2, KAM) w:m(q * 5.6, -7.2, 3.4, 2.2, .4, 2.6, PAL.fiolet) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- ołtarzyk: pień z rybą na talerzu, za nim kamienny kot z porożem, z boku świece; stan 0 = czeka, 1 = płonie, 2 = zgasł
function M.oltarz(stan, f)
	local o = R.model(0, 1.7)
	kr(o, 0, 21, 1.6, PAL.skala) for i = 0, 7 do local a = i * .785 o:at(cos(a) * .86, sin(a) * .82, .1, i * 45):m(0, 0, 0, 4.4, 2, 1.6 + i % 2, KORJ) end kr(o, 1.6, 15, 6, KOR) kr(o, 7.6, 14, .6, PAL.karton) kr(o, 8.2, 8, .3, PAL.wieko)
	o:m(0, -2.4, 8.4, 10.4, 5.4, .8, PAL.fioletj) o:m(0, -2.4, 9.2, 8.6, 1, .9, PAP) for i = -2, 2 do o:m(i * 1.6, -2.4, 9.2, .7, 4.4 - abs(i) * .6, .8, PAP) end o:m(-4.8, -2.4, 9.2, 2.4, 2.6, 1.6, PAP) o:m(-5.4, -3.2, 10.2, .7, .7, .7, INK) o:m(4.8, -2.4, 9.2, 1, 3.8, 1, PAP)
	for q = -1, 1, 2 do local x = q * 8.4 o:m(x, -4.6, 1.6, 3.6, 3.6, 2, PAL.skala) o:m(x, -4.6, 3.6, 2, 2, 4.4, PAP) o:m(x + .8, -5.4, 5.6, .7, .7, 2.4, PAP) if stan < 2 then o:m(x, -4.6, 8, 1, 1, 1.4 + f % 2 * .8, stan == 1 and PAL.slepia or PAL.zloto) end end
	local t = stan == 1 and PAL.slepia or stan == 0 and BL or INK
	o:m(0, 4.6, 8, 7, 5, 7, KAM) o:m(0, 4, 14.6, 7.8, 6, 5.6, KAM) o:m(0, .8, 14.8, 4, .8, 2, PAL.skalaj) o:m(0, .4, 16.2, 1.2, .4, .8, INK) lisc(o, 2, 4, 20.2, 4, LIS, 20)
	for q = -1, 1, 2 do o:m(q * 1.9, .8, 17, 1.7, .5, 1.7, t) o:m(q * 2.7, 4.2, 20, 2.1, 1.8, 2.2, KAM) local r = o:at(q * .22, .52, 2.02, 0, 1, 0, q * 30) r:m(0, 0, 0, 1.1, 1.1, 6, KORJ) r:at(0, 0, .3, 0, 1, 0, q * 46):m(0, 0, 0, .9, .9, 3.4, KORJ) r:m(0, 0, 5.4, 2.2, 2, 1.6, stan == 1 and PAL.slepia or ZLO) end
	if stan == 1 then for i = 0, 5 do local a = i * 1.05 + f * .5 o:m(cos(a) * 7, 3 + sin(a) * 6, 18 + (i * 2 + f) % 6, .9, .9, 1.4, i % 2 == 0 and PAL.czerj or PAL.zloto) end end
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do obozu: korzeń z lampionem i deską z łapką
function M.powrot()
	local o = R.model(20, 1.35)
	for i = 0, 5 do o:at(cos(i * 1.05) * .4, sin(i * 1.05) * .4, 0, i * 60):m(0, 0, 0, 5, 2, 1.8, KORJ) end o:m(0, 0, 0, 3.2, 3.2, 14, KOR) o:at(0, 0, 1.3, 0, 1, 0, 10):m(0, 0, 0, 2.6, 2.6, 11, KOR) o:at(.18, 0, 2.3, 0, 1, 0, -70):m(0, 0, 0, 1.6, 1.6, 7, KORJ)
	o:m(1, -2, 12, 15, 1.4, 5.4, PAL.wieko) o:m(9, -2, 13, 2.8, 1.4, 3.4, PAL.wieko) lapka(o, -.4, -2.9, 12.8, 1.2, PAL.krem)
	o:m(-5.6, 0, 20.6, .3, .3, 3, INK) o:m(-5.6, 0, 16.6, 3.4, 3.4, 4, PAL.swiatlo) o:m(-5.6, 0, 20.4, 4.2, 4.2, 1, PAL.fioletc) o:m(-5.6, 0, 15.8, 4, 4, .9, PAL.fioletc) o:m(1.6, 0, 23.4, 6, 5, 3, LIS) o:m(2.6, -1, 26, 4, 3.4, 2, ZLO)
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia
M.SCHOWKI = {
	{ n = "HOLLOW ROOT", dz = "drewno", rys = function(e)
		local o = R.model(22, 1.3)
		for i = 0, 5 do local z = sin(i / 5 * pi) * 5 o:m(-8 + i * 3.2, 0, z, 3.8, 6 - abs(i - 2.5) * .6, 5.4, i % 2 == 0 and KOR or KORJ) end o:m(-1.6, -3.2, 3.6, 5.6, .5, 4.4, e == 1 and PAL.zloto or INK) if e == 0 then for q = -1, 1, 2 do o:m(-1.6 + q * 1.2, -3.5, 5.2, 1, .3, 1.2, BL) end else o:m(-1, -5.4, 0, 4, 3, 1.4, PAL.zloto) o:m(1.4, -6, 0, 2, 2, .9, BL) end lisc(o, 2, 0, 11, 5, LIS, 20) lisc(o, -3, 0, 10.6, 4, ZLO, 60)
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "ROYAL NEST", dz = "osc", rys = function(e)
		local o = R.model(0, 1.4)
		for i = 0, 11 do local a = i * .524 o:at(cos(a) * .7, sin(a) * .7, 0, i * 30):m(0, 0, 0, 2.6, 4.8, 3 + i % 2 * 1.2, i % 3 == 0 and KOR or i % 3 == 1 and KORJ or PAL.wieko) end kr(o, 0, 11, 1.4, PAL.pien) kr(o, 1.4, 9.4, .7, PAL.fioletc)
		if e == 0 then for _, q in { { -2.2, 1 }, { 2.2, 1.2 }, { 0, -2.2 } } do o:m(q[1], q[2], 2, 3.4, 3.4, 3.2, PAL.niebj) o:m(q[1], q[2], 5.2, 2.2, 2.2, 1.1, PAL.niebj) end o:m(0, -2.2, 6.3, 2.2, 2.2, 1, PAL.zloto) else o:m(0, 0, 2, 7, 6, .8, PAL.zloto) for q = -1, 1, 2 do o:m(q * 2.4, 1, 2.6, 3, 3, 1.4, PAL.niebj) end o:m(.4, -2, 2.8, 2, 2, 1, BL) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "OFFERING BOWL", dz = "puszka", rys = function(e)
		local o = R.model(10, 1.35)
		o:m(0, 0, 0, 9, 9, 1.4, PAL.skala) kr(o, 1.4, 5, 3, KAM) kr(o, 4.4, 10, 1.6, KAM) kr(o, 6, 12.6, 2.4, PAL.skalaj) lapka(o, 0, -6.4, 6, .7, BL)
		if e == 0 then kr(o, 8.2, 10.4, .4, PAL.fioletc) o:at(-.2, 0, .86, 24):m(0, 0, 0, 8, 2.4, 2, PAL.niebj) o:at(-.2, 0, .86, 24):m(5, 0, 0, 1.6, 4, 1.8, PAL.nieb) o:at(-.2, 0, .86, 24):m(-2.8, -1.3, 1, .8, .4, .8, INK) else kr(o, 8.2, 10.4, .9, PAL.zloto) o:m(1, -1, 9.1, 2.4, 2.4, 1, BL) o:m(-2, 1.4, 9.1, 5, .8, .8, PAP) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "BIG LEAF PILE", dz = "szur", rys = function(e)
		local o = R.model(-12, 1.4)
		for i = 0, 8 do local a = i * .7 o:at(cos(a) * .66, sin(a) * .62, 0, i * 44):m(0, 0, 0, 7, 5, e == 0 and 3.4 + i % 3 or 2 + i % 2, BAR[i % 5 + 1]) end
		if e == 0 then kr(o, 3, 11, 3.6, LIS) kr(o, 6.6, 7.4, 2.4, ZLO) kr(o, 9, 4, 1.4, LISJ) for q = -1, 1, 2 do o:m(q * 1.7, -4, 5.4, 1.4, .5, 1.4, BL) end o:at(.5, .4, .7, 0, 1, -30, 20):m(0, 0, 0, 1.4, 1.4, 7, PAL.czarnyp) else kr(o, 1.6, 7, 1.4, PAL.zloto) o:m(1, -1.4, 3, 2.4, 2.4, 1, BL) end -- ze stosu wystaje czyjś ogon
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "TINY SHRINE", dz = "kartonz", rys = function(e)
		local o = R.model(14, 1.3)
		o:m(0, 0, 0, 13, 11, 1.8, PAL.skala) for q = -1, 1, 2 do o:m(q * 4.6, 0, 1.8, 2, 8, 9, KOR) end o:m(0, 3.4, 1.8, 9, 1.4, 9, PAL.fioletc) o:m(0, 0, 10.8, 15, 12, 1.6, LIS) o:m(0, 0, 12.4, 11.6, 9, 1.6, LIS) o:m(0, 0, 14, 7, 5.4, 1.4, LISJ) o:m(0, 0, 15.4, 2, 2, 1.8, PAL.zloto)
		if e == 0 then o:m(0, -3.8, 1.8, 7.4, .8, 9, KORJ) lapka(o, 0, -4.4, 4.4, 1, BL) else o:m(-4, -6.6, 1.8, .8, 6, 9, KORJ) o:m(0, 0, 1.8, 7, 5.4, 1, PAL.zloto) o:m(0, 1, 2.8, 3, 2.4, 3.4, PAL.zloto) o:m(0, .8, 6.2, 3.4, 2.8, 2.4, BL) end
		return R.duszek(o, { prog = .5 })
	end },
}
-- złote nożyce ogrodnika, kręcą się i błyszczą
function M.nozyce(f)
	local o = R.model(25, 1.4)
	local b = o:at(0, 0, .2 + ({ 0, .05, .1, .05 })[f % 4 + 1], 0, 1, -8)
	for q = -1, 1, 2 do local r = b:at(0, 0, .7, 0, 1, 0, q * (10 + f % 4 // 2 * 8)) r:m(0, q * .5, 0, 1.8, .9, 10, PAL.zloto) r:m(0, q * .5, 10, 1.1, .8, 1.6, PAP) r:m(q * -1.4, q * .5, -6.4, 1.2, 1.1, 5.4, PAL.czer) r:m(q * -3, q * .5, -7.4, 4, 1.1, 1.3, PAL.czer) r:m(q * -4.4, q * .5, -6.6, 1.2, 1.1, 4.4, PAL.czer) r:m(q * -2.8, q * .5, -2.4, 3.6, 1.1, 1.2, PAL.czer) end
	b:m(0, 0, 6.6, 2, 2.4, 2, PAL.zlotoc)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 8, sin(a) * 8, 4 + (i + f) % 4 * 2, .9, .9, .9, BL) end
	return R.duszek(o, { prog = .5 })
end
return M
