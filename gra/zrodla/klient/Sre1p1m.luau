--!native
--!optimize 2
-- BULLSEYE BERTIE: wygląd. Jeż łucznik, któremu na grzbiecie zamiast kolców rosną strzały; na brzuchu ma namalowaną tarczę. Walka jest w Sre1p1b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local JE, JC, JJ, CZ, CC, CJ, NI, NJ, ZO, BI = PAL.s1jez, PAL.s1jezc, PAL.s1jezj, PAL.s1czer, PAL.s1czerc, PAL.s1czerj, PAL.s1nieb, PAL.s1niebj, PAL.s1zolt, PAL.s1bial
local ZI, ZD, ZJ, DR, DC, DJ, ST, SJ = PAL.s1zie, PAL.s1ziec, PAL.s1ziej, PAL.s1drew, PAL.s1drewc, PAL.s1drewj, PAL.s1stal, PAL.s1stalj
local kr, tar, oko, nogi, reka = H.kr, H.tar, H.oko, H.nogi, H.reka

-- strzała od zera w górę (z), lotki na końcu
local function kolec(b, x, y, z, a, tilt, dl, k) local s = b:at(x * .1, y * .1, z * .1, a, 1, tilt) s:m(0, 0, 0, 1, 1, dl, DJ) s:m(0, 0, dl - 2.6, 2.4, .6, 2.4, k) s:m(0, 0, dl - 2.6, .6, 2.4, 2.4, k) s:m(0, 0, dl - .3, .8, .8, .7, DC) end
local LOT = { CZ, BI, NI, BI, ZO, BI }
-- łuk w dłoni: cięciwa po stronie +y; nap = jak mocno naciągnięty, st = strzała założona
local function luk(h, nap, st, s)
	s = s or 1
	for i = -6, 6 do local e = i / 6 h:m(0, (-3.4 + e * e * 5.6 + nap * e * e * .16) * s, i * 1.55 * s - .9, 1.2, 1.5, 1.9 * s, abs(i) > 4 and ZLO or abs(i) < 2 and CZ or DR) end
	local ty, tz = (2.2 + nap * .16) * s, 9.4 * s
	for q = -1, 1, 2 do H.lina(h, 0, ty, q * tz, 0, ty + nap, 0, 0, 5, .5, PAP) end
	if st then local y = ty + nap for i = 0, 8 do h:m(0, y - i * 1.6, -.4, .9, 1.65, .9, DJ) end h:m(0, y - 14.6, -.7, 1.6, 2, 1.6, SJ) h:m(0, y - 15.8, -.4, .8, 1, .9, ST) for q = -1, 1, 2 do h:m(q * .8, y - 1, -.3, .9, 2.4, .7, CZ) end h:m(0, y - 1, .5, .7, 2.4, .9, CZ) end
end
M.luk = luk
-- kula kolców: g = obrót, wokół środka
local function kulka(b, gg)
	local o = b:at(0, 0, 0, 0, 1, gg) H.kula(o, 0, 0, -6, 12, JE, JE) o:m(0, -5.4, -1.6, 4, 1.6, 3.4, JJ) o:m(0, -6.2, -.6, 1.6, 1, 1.4, INK)
	for i = 0, 5 do local n = i == 0 and 1 or i == 5 and 1 or i == 1 and 5 or i == 4 and 5 or 7 for j = 0, n - 1 do kolec(o, 0, 0, 0, j * 360 / n + i * 25, i * 36, 11.5, LOT[(i + j) % 6 + 1]) end end
end
M.kulka = kulka

local POZ = {
	stoi = function(f) local b = ({ 0, .6, 1, .6 })[f + 1] return { bob = b, l = -20 - b * 4, lb = 22, p = 6 + b * 5, pb = 26, k = b * 3 } end,
	idzie = function(f) local s = sin(f / 8 * 2 * pi) return { s = s, bob = abs(cos(f / 8 * 2 * pi)) * 1.6, l = -30 + s * 14, lb = 20, p = -s * 30, pb = 18, bok = s * 7, prze = 6 } end,
	-- 0 wyrywa strzałę z grzbietu (auć), 1 zakłada, 2 i 3 naciąga, 4 puścił
	luk = function(f) return ({
		{ kl = 1, prze = 8, l = -60, lb = 6, p = 150, pb = 30, nap = 0, au = true, gl = 10, k = 10 }, { kl = 1, prze = 4, l = -86, lb = 4, p = -70, pb = -8, nap = 0, st = true }, { kl = 1, prze = -2, l = -90, lb = 2, p = -78, pb = 4, nap = 4, st = true, cel = true, lok = 1 }, { kl = 1, prze = -7, l = -92, lb = 2, p = -82, pb = 8, nap = 6.4, st = true, cel = true, lok = 2, k = 6 }, { kl = 1, prze = 9, l = -88, lb = 2, p = 40, pb = 50, nap = -.6, k = -8 },
	})[f + 1] end,
	deszcz = function(f) return ({
		{ prze = -4, l = -100, lb = 6, p = 140, pb = 26, au = true, k = 12 }, { prze = -16, gl = -20, l = -136, lb = 4, p = -120, pb = 2, nap = 3, st = true }, { prze = -24, gl = -26, l = -146, lb = 4, p = -124, pb = 6, nap = 6.4, st = true, cel = true, k = 8 }, { prze = -8, gl = -30, l = -140, lb = 4, p = 30, pb = 60, nap = -.6, k = -10, usm = true },
	})[f + 1] end,
	-- dumny ukłon: trafił w dziesiątkę
	uklon = function(f) local b = ({ 0, 1, 0, .5 })[f + 1] return { prze = 30 + b * 16, gl = -10 - b * 6, l = -40, lb = 70, p = -30, pb = 74, usm = true, k = b * 8, s = .4 } end,
	ryczy = function(f) local b = f % 2 return { prze = -10, bob = b * 1.4, gl = -14, l = -165, lb = 20, p = -40 - b * 50, pb = 34, k = 14 + b * 10, usm = true } end,
	robin = function(f) return ({ { prze = 2, l = -78, lb = 12, p = 160, pb = 24, au = true, s = -.8, k = 8 }, { prze = -8, l = -84, lb = 8, p = -70, pb = 8, nap = 6, st = true, cel = true, s = -.9, bok = -12 }, { prze = 8, l = -80, lb = 8, p = 30, pb = 60, nap = -.6, s = -.6, k = -8, bok = -6 } })[f + 1] end,
	oglusz = function(f) local s = sin(f / 4 * 2 * pi) return { sie = 1, bok = s * 12, gl = s * 10, l = 20, lb = 40 + s * 10, p = 14, pb = 44 - s * 10, iks = true, k = -14 } end,
}
-- an: stoi 4, idzie 8, luk 5, deszcz 4, robin 3, uklon 4, ryczy 4, kula 4, utkn 4, lezy 4, oglusz 4
function M.bertie(rot, an, f)
	local o = R.model(rot, 2.35)
	if an == "kula" then kulka(o:at(0, 0, 1.05), f * 90) return H.d(o, { prog = .55 }) end
	if an == "utkn" then
		-- wbił się kolcami w trawę: leży na plecach i macha łapkami
		local s = sin(f / 4 * 2 * pi) local b = o:at(0, 0, .5, 0, 1, 0, s * 9) H.kula(b, 0, 0, 0, 13, JE, JJ) kr(b, 0, 0, 9, 9.4, 3, JJ) for i, c in { BI, NI, CZ, ZO } do kr(b, 0, 0, 12 + i * .3, 8 - i * 1.7, .4, c) end
		for i = 0, 9 do kolec(b, 0, 0, 5, i * 36, 74 + i % 2 * 26, 11, LOT[i % 6 + 1]) end for i = 0, 5 do o:m(cos(i * 1.05) * 8, sin(i * 1.05) * 8, 0, 2.6, 2.6, 1.2, PAL.s1trawc) end
		for q = -1, 1, 2 do for p = -1, 1, 2 do local a = b:at(q * .36, p * .3, 1.2, 0, 1, -p * (20 + s * q * 30), q * (26 + s * 16)) a:m(0, 0, 0, 2, 2, 4.6, p < 0 and JJ or ZI) a:m(0, 0, 4.4, 2.8, 2.8, 1.6, p < 0 and JE or ZD) end end
		local h = b:at(0, -.5, .5, 180, 1, -72) h:m(0, 0, 0, 6, 5, 5, JJ) h:m(0, -3, 1, 2.6, 2.4, 2.2, JJ) h:m(0, -4.4, 2, 1.8, 1.2, 1.6, INK) for q = -1, 1, 2 do H.iks(h, q * 1.8, -2.8, 4, 1.7) end h:m(0, 0, 4, 6.4, 5.4, 1.2, CZ)
		return H.d(o, { prog = .55 })
	end
	if an == "lezy" then
		-- strzelec wyborowy: leży na brzuchu, łuk trzyma stopami, patrzy przez lunetę. 0-2 celuje, 3 puścił
		local n = f == 3 and -.6 or 7 local b = o:at(0, .2, 0) H.kula(b, 0, 1, 0, 12, JE, JE) b:m(0, -1.4, .4, 8, 8, 5, JJ) for i = 0, 13 do kolec(b, 0, 1.6, 5, i * 26, 24 + i % 3 * 20, 10 + (f == 3 and 1 or 0), LOT[i % 6 + 1]) end
		local h = b:at(0, -.62, .3, 0, 1, f == 3 and -8 or 4) h:m(0, 0, 0, 7.6, 6.6, 6, JJ) h:m(0, .8, 3, 8.4, 6.4, 4, JE) h:m(0, -3.8, .8, 3.4, 2.4, 2.4, JJ) h:m(0, -5.2, 1.6, 2.2, 1.4, 1.8, INK) h:m(0, .2, 5, 8.8, 7.2, 1.3, CZ) for q = -1, 1, 2 do h:m(q * 4, 1.6, 6.4, 2.4, 1.6, 2.2, JE) h:m(q * 4, 1, 6.6, 1.3, .8, 1.3, PAL.s1roza) end
		h:m(-1.8, -3.5, 3, 1.8, .4, .5, INK) local l = h:at(.18, -.32, .38) l:m(0, -1.4, -1, 2.4, 3.4, 2.4, ZLO) l:m(0, -4, -1.3, 3, 3, 3, DR) l:m(0, -5.6, -1.5, 3.4, .8, 3.4, ZLO) l:m(0, -6.1, -1, 2.4, .4, 2.4, NJ)
		for q = -1, 1, 2 do local s = b:at(q * .3, -.7, .1) s:m(0, 0, 0, 2.6, 5, 2, JJ) end
		local lu = b:at(0, -1.7, .42, 0, 1, 0, 90) luk(lu, n, f ~= 3, 1.15) for q = -1, 1, 2 do b:m(q * 3.6, 7, 0, 2.6, 4, 2.4, ZI) end
		return H.d(o, { prog = .55 })
	end
	local p = POZ[an](f) local s, bob, kl, sie = p.s or 0, p.bob or 0, p.kl or 0, p.sie or 0
	local k = p.k or 0
	if sie == 1 then for q = -1, 1, 2 do o:m(q * 3, -4.4, 0, 2.8, 5, 2.8, JJ) o:m(q * 3.2, -7.2, 0, 3.2, 1.8, 4, ZI) end
	elseif kl == 1 then o:m(-2.6, -3, 0, 3.2, 5, 1.4, ZI) o:m(-2.6, -2, 1.2, 2.6, 2.8, 4, JJ) o:m(2.6, 2.6, 0, 2.6, 6, 2.4, JJ) o:m(2.6, 6, 0, 3, 2, 3, ZI)
	else for q = -1, 1, 2 do local u, z = -s * q * 2.4, max(0, s * q) * 1.8 o:m(q * 2.6, u - .9, z, 3.3, 5.4, 1.8, ZI) o:m(q * 2.6, u - 3.8, z + 1, 2, 1.2, 1.8, ZI) o:m(q * 2.6, u - 4.2, z + 2.6, 1, 1, 1, ZLO) o:m(q * 2.6, u, z + 1.6, 2.8, 2.8, 3, JJ) end end
	local b = o:at(0, 0, (sie == 1 and 1 or kl == 1 and 2.8 or 4 + bob) * .1, 0, 1, p.prze or 0, p.bok or 0)
	-- brzuch jak jajko z tarczą, pas z kołczanem na drobiazgi
	kr(b, 0, 0, 0, 9, 1.4, JJ) kr(b, 0, 0, 1.2, 11, 6.4, JJ) kr(b, 0, 0, 7.4, 9.6, 2, JJ) kr(b, 0, 1.8, .8, 11.2, 8, JE) b:m(0, 4.6, 1.4, 8.6, 3.4, 7, JC)
	tar(b, 0, -5.4, 4.6, 7.4, .6, BI) tar(b, 0, -5.8, 4.6, 5.6, .5, NI) tar(b, 0, -6.1, 4.6, 3.8, .5, CZ) tar(b, 0, -6.4, 4.6, 1.8, .5, ZO)
	kr(b, 0, .3, -.2, 11.8, 1.6, DC) b:m(3.6, -5, -.6, 2.6, 1.4, 2.4, DR) b:m(3.6, -5.8, .6, 1, .5, .8, ZLO)
	-- grzbiet ze strzał
	for i = 0, 4 do for j = 0, 4 do if not (i == 0 and (j == 0 or j == 4)) then kolec(b, (j - 2) * 1.5, 3, 2 + i * 1.6, 180 + (j - 2) * -27, 100 - i * 17 - k, 10.4 - abs(j - 2) * .5 + (i == 4 and -1 or 0), LOT[(i * 2 + j) % 6 + 1]) end end end
	-- głowa
	local h = b:at(0, -.06, .86, 0, 1, (p.gl or 0) - (p.prze or 0) * .5)
	h:m(0, 0, 0, 8.4, 7.4, 6.4, JJ) h:m(0, 1, 2.4, 9.4, 7.4, 5, JE) h:m(0, .8, 7, 7.6, 6.4, 1.2, JE) h:m(0, -4.6, .8, 4, 2.6, 2.8, JJ) h:m(0, -6.4, 1.8, 2.6, 1.8, 2.2, INK) h:m(-.5, -7.4, 3, .8, .3, .6, PAP)
	for q = -1, 1, 2 do h:m(q * 4.6, 1, 6.6, 2.8, 1.8, 2.8, JE) h:m(q * 4.6, .3, 7, 1.6, .8, 1.6, PAL.s1roza) h:m(q * 3.6, -3.9, 1, 1.4, .5, 1, PAL.s1roza)
		if p.iks then H.iks(h, q * 2.2, -4, 4.2, 2.2) elseif p.au then h:at(q * .22, -.4, .4, 0, 1, 0, q * 24):m(0, 0, 0, 2.4, .5, .7, INK) elseif p.cel and q < 0 then h:m(q * 2.2, -3.9, 3.9, 2.2, .5, .6, INK) else oko(h, q * 2.2, -3.8, 2.8, 2, 2.6, an == "stoi" and f == 3) h:at(q * .22, -.4, .58, 0, 1, 0, q * -16):m(0, 0, 0, 2.8, .7, .8, JC) end end
	if p.usm then h:m(0, -4.6, .2, 3.6, 1.6, .9, INK) h:m(0, -5, .4, 2.4, 1.2, .5, BI) elseif p.au then h:m(0, -5, -.4, 1.6, 1.2, 1.4, CC) else h:m(0, -5.6, .5, 1.8, .6, .5, INK) end
	h:m(0, .6, 5.4, 9.8, 8.2, 1.7, CZ) h:m(0, -3.7, 5.6, 2, .5, 1.3, ZO) for i = 0, 2 do h:m(3 + i * .5, 5.4 + i * 1.5, 5 - i * .9 + sin(f + i) * .7, 1.8, 1.6, 1.3, i % 2 == 0 and CZ or CC) h:m(1.4 - i * .3, 5.4 + i * 1.4, 4 - i * 1.1 - sin(f + i) * .6, 1.6, 1.6, 1.3, i % 2 == 0 and CC or CZ) end
	-- lewa łapa z łukiem, prawa ze strzałą
	local a = reka(b, -1, 5.2, 7.4, p.l, p.lb, JJ, JE, 2.7, 4.2) a:m(0, 0, -1.4, 3, 3, 1.4, DC)
	luk(a:at(0, -.1, 0, 0, 1, -p.l - (p.prze or 0)), p.nap or 0, p.st, .92)
	a = reka(b, 1, 5.2, 7.4, p.p, p.pb, JJ, JE, 2.7, p.lok == 2 and 2.4 or p.lok and 3.2 or 4.2) if p.au then local q = a:at(0, 0, 0, 0, 1, 180) q:m(0, 0, -7, 1, 1, 9, DJ) q:m(0, 0, -7, 2.4, .6, 2.4, CZ) end
	return H.d(o, { prog = .55 })
end

-- ---------- pociski i rzeczy na arenie ----------
-- strzała w locie, r = 0..15 (kierunek), duz = wielka
local function lot(r, sk, k) local o = R.model(r * 22.5, sk) for i = 0, 7 do o:m(0, 7 - i * 1.8, 0, 1.1, 1.85, 1.1, i % 2 == 0 and DJ or DR) end o:m(0, -7.4, -.5, 2.2, 2.4, 2.1, SJ) o:m(0, -8.8, 0, 1, 1, 1.1, ST) for q = -1, 1, 2 do o:m(q * 1.1, 6.6, 0, 1.3, 3.4, .9, k) end o:m(0, 6.6, .8, .8, 3.4, 1.5, k) return R.duszek(o, { prog = .5 }) end
M.POC, M.ILE = {}, {}
for r = 0, 15 do M.POC["s1st" .. r] = function() return lot(r, 1.5, CZ) end M.POC["s1wst" .. r] = function() return lot(r, 2.7, ZO) end M.ILE["s1st" .. r], M.ILE["s1wst" .. r] = 1, 1 end
function M.POC.s1opad(f) local o = R.model(45, 1.5) for i = 0, 7 do o:m(0, 0, i * 1.8, 1.1, 1.1, 1.85, i % 2 == 0 and DJ or DR) end o:m(0, 0, -1.6, 2, 2, 1.8, SJ) for q = -1, 1, 2 do o:m(q * 1.1, 0, 12.4, 1.3, .8, 3, NI) o:m(0, q * 1.1, 12.4, .8, 1.3, 3, NI) end return R.duszek(o, { prog = .5 }) end -- leci grotem w dół
function M.POC.s1wbita(f) local o = R.model(45, 1.7) local b = o:at(0, 0, 0, 0, 1, (f % 3 - 1) * 4) o:m(0, 0, 0, 4, 4, .8, PAL.s1trawc) for i = 0, 6 do b:m(0, 0, .5 + i * 1.8, 1.2, 1.2, 1.85, i % 2 == 0 and DJ or DR) end for q = -1, 1, 2 do b:m(q * 1.2, 0, 10.6, 1.5, .8, 3.4, CZ) b:m(0, q * 1.2, 10.6, .8, 1.5, 3.4, CZ) end return R.duszek(o, { prog = .5 }) end
M.ILE.s1opad, M.ILE.s1wbita = 1, 3
-- drzazga po rozłupanej strzale
function M.POC.s1drza(f) local o = R.model(f * 45, 1.5) o:m(0, 0, 0, .9, 5, .9, DJ) o:m(0, 2.6, 0, 1.6, 1.6, 1, CZ) return R.duszek(o, { prog = .5 }) end
-- kolec wystrzelony z kuli
function M.POC.s1kolec(f) local o = R.model(f * 45, 1.45) o:m(0, 0, 0, 1, 6, 1, DJ) o:m(0, 3, 0, 2.4, 2, 1, f % 2 == 0 and NI or CZ) o:m(0, -3.4, 0, 1.4, 1.2, 1.2, SJ) return R.duszek(o, { prog = .5 }) end
-- tarcza na kółkach (s1cel) i trafiona (s1celt)
local function cel(f, traf)
	local o = R.model(45, 2.1) for q = -1, 1, 2 do o:m(q * 4, 0, 1.4, 1.4, 6, 1.4, DC) for p = -1, 1, 2 do tar(o:at(q * .4, p * .24, .14, 90), 0, 0, 0, 2.8, 1, DR) end end o:m(0, 0, 2.6, 10, 1.6, 1.4, DR) for q = -1, 1, 2 do o:m(q * 4, .4, 3, 1.4, 1.4, 11, DR) end
	local t = o:at(0, 0, 1.06, 0, 1, traf and f % 2 * 10 - 5 or 0) tar(t, 0, 0, 0, 12.6, 1.8, PAL.s1siano) for i, c in { BI, NI, CZ, ZO } do tar(t, 0, -1 - i * .25, 0, 12.4 - i * 2.6, .5, c) end
	if traf then t:m(0, -5, -.5, 1.1, 8, 1.1, DJ) for q = -1, 1, 2 do t:m(q * 1.1, -8, -.4, 1.3, 2.8, .9, CZ) end t:m(0, -8, .4, .9, 2.8, 1.4, CZ) for i = 0, 4 do t:m(cos(i * 1.26 + f) * 7, -1, sin(i * 1.26 + f) * 7, 1.2, 1, 1.2, i % 2 == 0 and ZLO or PAP) end end
	o:m(0, 0, 17, 1, 1, 2, DC) o:m(1.4, 0, 17.6, 2.6, .6, 1.6, f % 2 == 0 and CZ or CJ) return R.duszek(o, { prog = .5 })
end
function M.POC.s1cel(f) return cel(f % 2, false) end
function M.POC.s1celt(f) return cel(f % 2, true) end
M.ILE.s1cel, M.ILE.s1celt = 2, 2
-- proporzec na maszcie, który pokazuje wiatr: r = 0..7 kierunek, f = 0..3 łopot
function M.wiatr(r, f)
	local o = R.model(0, 1.6) kr(o, 0, 0, 0, 5, 1.4, PAL.s1stalc) o:m(0, 0, 1, 1.5, 1.5, 27, DR) for i = 0, 4 do o:m(0, 0, 3 + i * 5, 1.8, 1.8, 2, i % 2 == 0 and CZ or BI) end kr(o, 0, 0, 27.6, 3, 2, ZLO)
	local b = o:at(0, 0, 2.05, r * 45) for i = 0, 7 do b:m(sin(i * 1.1 + f * 1.57) * (.4 + i * .22), -1.8 - i * 2.4, i * .5, 1.1, 2.45, 7.4 - i * .85, i % 2 == 0 and CZ or ZO) end
	return R.duszek(o, { prog = .5 })
end
M.WYG = { s1jez = { f = M.bertie, n = { stoi = 4, idzie = 8, luk = 5, deszcz = 4, robin = 3, uklon = 4, ryczy = 4, kula = 4, utkn = 4, lezy = 4, oglusz = 4 }, osiem = { luk = true, deszcz = true, robin = true, uklon = true, ryczy = true, kula = true, utkn = true, lezy = true, oglusz = true }, st = {} } }
return M
