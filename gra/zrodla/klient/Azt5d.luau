--!native
--!optimize 2
-- Wygląd głównego bossa strefy (GRIMALKIN i GRIMALKIN, EATER OF THE SUN) i rzeczy z jego walki. Ruch i ataki są w Azt5b.luau.
-- Pierwszy to ten sam kot mag co w komiksach (Pu.grimalkin): szata w zębach, wysoki kołnierz, krzywy kapelusz z księżycem i laska z głową psa. Drugi to on po zjedzeniu słońca: olbrzym z cienia, w brzuchu świeci mu przestraszone słońce, a za głową ma koronę z zaćmienia.
local PAL = require(script.Parent.Paleta)
local R, A = require(script.Parent.Rysik), require(script.Parent.Azt5m)
local Ps = require(script.Parent.Piesek)
local M = { SK = 2.85, PSK = 1.1, SB = 2.72, POC = {} } -- SK = wielkość maga, PSK = mnożnik psa (stopień 5)
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local F, FJ, FC, Z, ZC, S_, SC, OK, BIA, NOS = PAL.pgrim, PAL.pgrimj, PAL.pnoc, PAL.zloto, PAL.zlotoc, PAL.popiel, PAL.popielp, PAL.pgrimb, PAL.bialyb, PAL.roz
local PIES, PIESJ, PIEN, OKP, CY = PAL.czarnyp, PAL.czarny, PAL.ppien, PAL.czerj, PAL.aztcyn
local C, CJ, CB, FI, KO, KJ, RU, RJ, RO, TU, TJ, PER = PAL.a5cie, PAL.a5ciej, PAL.a5cieb, PAL.a5fij, PAL.a5kor, PAL.a5korj, PAL.a5rub, PAL.a5rubj, PAL.aztroz, PAL.a5tu, PAL.a5tuj, PAL.a5per
local kr, tar = A.kr, A.tar

-- ---------- części maga ----------
-- krzywy kapelusz z księżycem na czubku
local function kapelusz(k)
	k:m(0, 0, 0, 9.4, 5, .8, F) k:m(0, 0, 0, 6.2, 7.4, .8, F) k:m(0, 0, .8, 5.4, 5, 1.3, Z) k:m(0, 0, 2.1, 5, 4.6, 2.2, F) k:m(.3, .3, 4.3, 4, 3.6, 2.4, F) k:m(1, .8, 6.5, 3.2, 2.8, 2, F) k:m(2, 1.2, 8.1, 2.4, 2, 1.5, F) k:m(3.6, 1.4, 8.2, 2, 1.4, 1.2, FJ) k:m(4.8, 1.4, 6.6, 1.5, 1.5, 1.9, Z)
	k:m(0, -2.7, .7, 1.9, .5, 1.9, OK) k:m(-1.4, -2.4, 3, .8, .4, .8, Z) k:m(1.2, -1.8, 5.2, .8, .4, .8, Z)
end
-- laska z głową psa; stoi od z = 0 w górę
local function laska(l, swieci)
	l:m(0, 0, 0, 1.2, 1.2, 18, PIEN) l:m(0, 0, 5, 1.5, 1.5, .7, ZC) l:m(0, 0, 17.4, 2.2, 2.2, 1.3, Z) l:m(0, 0, 18.6, 3, 3.2, 3, PIES) l:m(0, -2.3, 18.7, 1.8, 2, 1.7, PIES) l:m(0, -3.3, 19.6, .8, .4, .7, INK)
	for q = -1, 1, 2 do l:m(q * 1.2, .6, 21.4, 1, 1, 2, PIES) l:m(q * .8, -1.7, 20.3, .8, .4, .8, swieci and OK or OKP) end
end
local function reka(b, q, g, s, bez)
	local r = b:at(q * .4, -.02, 1.22, 0, 1, -g, -q * s)
	r:m(0, 0, -4.4, 2.8, 2.8, 5, F) r:m(0, 0, -5.8, 3.8, 3.8, 2.2, FJ) if bez then r:m(0, 0, -6, 3, 3, .5, INK) else r:m(0, 0, -7.2, 2, 2, 1.7, S_) for i = -1, 1 do r:m(i * .7, -.2, -8.4, .5, .7, 1.4, i == 0 and PAP or SC) end end
	return r
end
-- dół szaty: zęby, spódnica, fartuch ze złotymi guzami, gwiazdki
local function szata(b, f, ruch)
	for i = 0, 7 do local a = i * pi / 4 + .2 b:m(cos(a) * 4.6, sin(a) * 4, ruch and (i + f) % 2 * .7 or 0, 3.4, 3.2, 2.6, i % 2 == 0 and F or FC) end
	kr(b, 0, 0, 1, 10.8, 2.6, F) kr(b, 0, 0, 3.4, 8.8, 3, F) kr(b, 0, 0, 6.2, 7.2, 3, F) b:m(0, -4.3, 1.2, 2.6, 1.2, 8, FC) for i = 0, 2 do b:m(0, -5, 2.4 + i * 2.4, 1, .4, 1, Z) end
	for i, q in { { -3.7, -3.5, 1.8 }, { 3.9, -3.2, 3 }, { -2.7, -3.5, 4.6 }, { 5.1, 1, 1.8 }, { -5.1, .6, 2.4 }, { 2, 4.7, 2 }, { -2.6, 4, 4 }, { 3.6, 1.6, 5 } } do b:m(q[1], q[2], q[3], .9, .9, .9, i % 2 == 0 and Z or OK) end
	kr(b, 0, 0, 8.4, 7.6, 1.4, Z)
end
local function tors(b)
	b:m(0, -3.9, 8.2, 2.4, .8, 2, OK) kr(b, 0, 0, 9.8, 6.8, 3.4, F) b:m(0, -3.1, 9.8, 3, .7, 3, S_)
	for q = -1, 1, 2 do b:at(q * .34, .12, 1.2, q * 12, 1, 0, q * 22):m(0, 0, 0, 1.2, 5.6, 6, FJ) b:at(q * .3, .1, 1.2, q * 12, 1, 0, q * 22):m(0, 0, 0, .6, 4.8, 5.4, F) end
	b:m(0, 3, 12, 7, 1.2, 6.4, FJ) b:m(0, 2.4, 12, 6, .5, 5.6, F)
end
local function ogon(b, v) local og = b:at(.1, .36, .24, 0, 1, -30) og:m(0, 1.4, 0, 1.4, 3.6, 1.4, SC) og:m(sin(v) * .8, 4, .6, 1.2, 3, 1.2, SC) og:m(sin(v) * 1.8, 6, 1.4, 1.1, 2.2, 1.1, S_) end
-- oczy: nil, zmruz, zly, wielkie, wir, zamk, swieca; usta: nil, smiech, o, zeby, paszcza, jezyk
local function glowa(h, oczy, usta, f, mokry)
	h:m(0, 0, 0, 7.4, 5.4, 6.4, S_) h:m(0, -.1, 1, 8.4, 5.4, 3.4, S_) h:m(0, -3, .2, 3.6, 1.6, 2.2, BIA) h:m(0, -3.9, 1.6, 1.2, .5, .9, NOS)
	h:m(0, -3.2, -2.4, 1.6, 1, 2.8, BIA) h:m(0, -3.2, -3.6, .8, .8, 1.4, BIA)
	for q = -1, 1, 2 do
		local x = q * 2.2
		if oczy == "wir" then h:m(x, -2.8, 2, 3.2, .5, 3.2, PAP) h:m(x, -3.1, 2.8, 1.6, .4, 1.6, INK) h:m(x + (f % 2 * 2 - 1) * 1, -3.1, 2.2 + f // 2 * 2.2, .8, .4, .7, INK)
		elseif oczy == "wielkie" then h:m(x, -2.8, 1.8, 3.4, .5, 3.6, PAP) h:m(x, -3.1, 2.8, 1.1, .4, 1.4, INK)
		elseif oczy == "zamk" then h:m(x, -2.9, 2.8, 2.8, .5, .6, INK) h:m(x - q * 1.2, -2.9, 3.3, .7, .5, .6, INK)
		else h:m(x, -2.8, 2.3, 3, .5, 2.7, INK) h:m(q * 2.1, -3.1, 2.6, 2.2, .4, oczy == "zmruz" and .8 or 1.9, oczy == "swieca" and KO or OK) if oczy ~= "zmruz" and oczy ~= "swieca" then h:m(q * 1.8, -3.4, 2.6, .6, .3, 1.9, INK) end end
		h:at(q * .23, -.31, oczy == "wielkie" and .58 or .46, 0, 1, 0, q * (oczy == "wielkie" and -14 or oczy == "wir" and -8 or 22)):m(0, 0, 0, 3.6, .6, .9, SC)
		h:at(q * .2, -.34, .1, 0, 1, 0, q * (mokry and 40 or 14)):m(q * 1.9, 0, 0, 3.8, .3, .4, BIA)
		local u = h:at(q * .36, -.02, mokry and .46 or .52, 0, 1, 0, q * (mokry and 78 or 24)) u:m(0, 0, 0, 3.2, 1.8, 2.6, S_) u:m(q * .3, 0, 2.6, 2, 1.8, 1.8, S_) u:m(q * .4, 0, 4.4, 1, 1.6, 1, SC) u:m(0, -1, .4, 1.8, .4, 2.6, NOS)
	end
	if usta == "smiech" then h:m(0, -3.9, -.9, 3.6, .5, 1.9, INK) for q = -1, 1, 2 do h:m(q * 1.1, -4.2, .3, .6, .3, .7, PAP) end h:m(0, -4.2, -.8, 1.6, .3, .7, CY)
	elseif usta == "o" then h:m(0, -3.9, -.6, 1.7, .5, 1.6, INK)
	elseif usta == "zeby" then h:m(0, -3.9, -.7, 4, .5, 1.5, INK) for i = -1, 1 do h:m(i * 1.2, -4.2, -.5, .8, .3, 1, PAP) end
	elseif usta == "paszcza" then h:m(0, -4, -2.4, 5.4, .8, 4.6, INK) h:m(0, -4.4, -2.2, 2.8, .4, 1.6, CY) for q = -1, 1, 2 do h:m(q * 1.8, -4.4, 1.1, .8, .4, 1.1, PAP) h:m(q * 1.6, -4.4, -2.4, .7, .4, .9, PAP) end
	elseif usta == "jezyk" then h:m(0, -3.9, -.4, 2.2, .5, .8, INK) h:m(.5, -4.2, -1.7, 1.2, .4, 1.9, CY) end
end

-- ---------- pozy maga ----------
-- R, L = łapy { do przodu w górę, na bok }; las = laska: reka, gora, ramie, wbita, nil; kap = nie: bez kapelusza
local POZ = {
	stoi = function(f, v) return { z = sin(v) * .2, R = { 34 + sin(v) * 2, 6 }, L = { 14 + sin(v) * 2, 8 }, las = "reka", og = v } end,
	idzie = function(f, v) return { prze = 7, z = abs(sin(f * pi / 4)) * .5, R = { 40, 6 }, L = { 18 + sin(f * pi / 4) * 16, 10 }, las = "reka", ruch = true, og = f * pi / 4 } end,
	mowi = function(f, v) return { R = { 34, 6 }, L = { 86 - sin(v) * 24, 24 }, gz = sin(v) * 8, las = "reka", usta = f % 2 == 0 and "o" or nil, og = v } end,
	smieje = function(f, v) return { prze = -9, z = f % 2 * .5, gx = -20 - f % 2 * 6, R = { 40, 8 }, L = { 62, 40 }, las = "reka", oczy = "zmruz", usta = "smiech", og = v } end,
	czaruje = function(f, v) return { R = { 158, 8 }, L = { 124, 20 }, las = "gora", oczy = "zly", usta = "zeby", isk = f, og = v } end,
	-- smagnięcie: 0 zamach zza głowy, 1 laska wyciągnięta (resztę rysuje walka), 2 ściąga ją z powrotem
	laska = function(f) return ({ { prze = -10, tw = -24, R = { 168, 22 }, L = { 60, 30 }, las = "ramie", oczy = "zly", usta = "zeby" }, { prze = 15, tw = 14, R = { 92, -4 }, L = { -20, 30 }, oczy = "zly", usta = "smiech", ruch = true }, { prze = 5, tw = 20, R = { 56, 26 }, L = { 10, 20 }, las = "ramie", oczy = "zmruz" } })[f + 1] end,
	-- lewa łapa siedzi po łokieć w pierścieniu
	siega = function(f) return { prze = f % 2 * 4, bok = -5 - f % 2 * 4, z = f % 2 * .3, R = { 46, 10 }, L = { 40, 84 }, bezL = true, las = "reka", oczy = "zmruz", usta = f < 2 and "smiech" or "zeby", gz = -6, og = f } end,
	-- kapelusz: 0 gmera w nim, 1 wyciąga, 2-3 trzęsie nim
	kap = function(f) return f < 2 and { L = { 74, -4 }, R = f == 0 and { 84, -16 } or { 140, 4 }, kap = "reka", las = "wbita", oczy = f == 0 and "zmruz" or "wielkie", usta = f == 0 and "jezyk" or "o", gx = 8 - f * 12 } or { z = f % 2 * .5, prze = -4, L = { 104 + f % 2 * 16, -6 }, R = { 104 + f % 2 * 16, -6 }, kap = "reka", las = "wbita", oczy = "zly", usta = "zeby" } end,
	-- teatr cieni: łapki złożone w ptaka, krokodyla, psa
	cien = function(f) return { prze = 4, R = { 92, f == 0 and -14 or -18 }, L = { f == 1 and 74 or 92, f == 0 and -14 or -18 }, las = "wbita", swi = true, oczy = "zmruz", usta = "smiech", pal = f } end,
	aport = function(f) return f == 0 and { prze = -6, R = { 150, 16 }, L = { 88, 0 }, las = "ramie", usta = "o" } or { prze = 16, R = { 84, -8 }, L = { 20, 30 }, usta = "smiech", oczy = "zmruz", ruch = true } end,
	-- pies ciągnie go na brzuchu
	lina = function(f) return { lezy = 84, z = 4 + f, R = { 172, 4 }, L = { 172, 4 }, gx = -70, oczy = "wielkie", usta = "paszcza", lec = f, ruch = true, og = f * 2 } end,
	oglusz = function(f, v) return { z = -1.6, prze = -8, gy = sin(v) * 9, gx = 6, R = { 14, 30 }, L = { 14, 30 }, oczy = "wir", usta = "jezyk", krzywo = true, gwi = f, og = v } end,
	-- przemiana: 0-1 na kolanach, bez kapelusza
	kleczy = function(f) return { z = -2.4, prze = 20 + f * 3, gx = -8, R = { 58, 8 }, L = { 30, 6 }, las = "reka", kap = "nie", oczy = f == 0 and "zamk" or "zly", usta = "zeby" } end,
	-- 0-1 otwiera paszczę do nieba, 2 połyka, 3 oblizuje się
	lyka = function(f) return ({ { prze = -14, gx = -50, R = { 130, 40 }, L = { 130, 40 }, usta = "paszcza", oczy = "wielkie" }, { prze = -16, gx = -58, R = { 146, 34 }, L = { 146, 34 }, usta = "paszcza", oczy = "swieca", z = .6 }, { prze = 6, gx = 10, R = { 30, 50 }, L = { 30, 50 }, oczy = "zamk", pol = true, brz = 1 }, { R = { 30, 40 }, L = { 110, -30 }, oczy = "zmruz", usta = "jezyk", brz = 1 } })[f + 1] end,
	swieci = function(f) return { z = 1 + f, prze = -8 - f % 2 * 4, gx = -14, R = { 60, 76 }, L = { 60, 76 }, oczy = "swieca", usta = f % 2 == 0 and "paszcza" or "zeby", brz = 2, kap = "nie", ruch = true } end,
	-- koniec: 0 leci na pyszczek, 1-2 leży na plecach
	pada = function(f) return f == 0 and { lezy = 40, z = 3, R = { 150, 30 }, L = { 150, 30 }, kap = "nie", oczy = "wielkie", usta = "paszcza", gx = -30 } or { lezy = -86, z = 3.4, R = { 60, 80 }, L = { 60, 80 }, kap = "nie", oczy = "wir", usta = "jezyk", gx = 20, gwi = f, og = f } end,
}
M.POZ = POZ
-- bez = bez kapelusza
function M.grim(rot, an, f, bez)
	local o = R.model(rot, M.SK) local v = f * pi / 2
	local p = POZ[an](f, v)
	local b = o:at(0, p.lezy and p.lezy > 60 and .7 or p.lezy and -.7 or 0, .02 + (p.z or 0) * .1, p.tw or 0, 1, p.lezy or p.prze or 0, p.bok or 0)
	szata(b, f, p.ruch) tors(b) ogon(b, p.og or 0)
	-- połknięte słońce prześwieca przez szatę
	if p.brz then local r = p.brz == 2 and 7.4 or 5.4 tar(b, 0, -4.4, 5.4, r, 1.6, KO) tar(b, 0, -5.2, 5.4, r * .66, .8, KJ) for i = 0, 7 do local a = i * pi / 4 + f * .3 b:at(cos(a) * r * .07, -.42, .54 + sin(a) * r * .07, 0, 1, 0, 90 - math.deg(a)):m(0, 0, 0, 1, 1, 1.6 + p.brz * .6, KO) end end
	local h = b:at(0, -.04, 1.3, p.gz or 0, 1, p.gx or 0, p.gy or 0)
	glowa(h, p.oczy, p.usta, f)
	if p.pol then for q = -1, 1, 2 do h:m(q * 4, -1, .4, 2.6, 4, 3.6, S_) h:m(q * 3.4, -3.1, 1, 1.6, .5, 1.2, NOS) end end
	if p.kap == nil and not bez then kapelusz(p.lec and h:at(0, .5, .8 + p.lec * .2, 0, 1, -34, -20) or p.krzywo and h:at(-.1, -.1, .5, 0, 1, 22, 20) or h:at(0, .16, .62, 0, 1, 0, -13)) end
	if p.pal then -- palce rzucające cień
		local x = b:at(0, -.94, 1.2, 0, 1, 0)
		if p.pal == 0 then for q = -1, 1, 2 do for i = 0, 3 do x:at(q * .1, 0, .1, 0, 1, -20, q * (30 + i * 24)):m(0, 0, 0, .8, .8, 4.4, S_) end end
		elseif p.pal == 1 then for i = -1, 1 do x:m(i * 1, -2, 1.6, .8, 4.6, .8, S_) x:m(i * 1, -2, -1.4, .8, 4.6, .8, S_) end
		else for i = -1, 1 do x:m(i * 1, -2, 0, .8, 4, .8, S_) end x:m(-.6, 0, 1, .8, .8, 3.4, S_) x:m(.6, 0, 1, .8, .8, 3.4, S_) x:m(0, -1.6, -2, .8, 3, .8, S_) end
	end
	local r = reka(b, 1, p.R[1], p.R[2]) reka(b, -1, p.L[1], p.L[2], p.bezL)
	local g = math.rad(p.R[1])
	if p.las == "reka" then laska(b:at(.52, -(sin(g) * .72 + .02), 1.22 - cos(g) * .72 - .7, 0, 1, -(p.prze or 0)))
	elseif p.las == "gora" then laska(b:at(.5, -.3, 1.5, 0, 1, -8), true)
	elseif p.las == "ramie" then laska(r:at(0, 0, -.5, 0, 1, 180 - 40))
	elseif p.las == "wbita" then laska(o:at(.98, .1, 0, 0, 1, 0, 6), p.swi) end
	if p.kap == "reka" then local k = b:at(-.12, -1.02, .86, 0, 1, 180, 8) kapelusz(k) k:m(0, 0, -.1, 5.4, 5.2, .3, INK) end
	if p.isk then for i = 0, 5 do local a = i * pi / 3 + p.isk * .4 b:at(.5 + cos(a) * .5, -.4 + sin(a) * .5, 3.5 + sin(a * 2 + f) * .2, f * 20):m(0, 0, 0, 1.4, 1.4, 1.4, i % 2 == 0 and OK or FJ) end end
	if p.gwi then for i = 0, 3 do local a = i * pi / 2 + p.gwi * .4 h:m(cos(a) * 6.4, sin(a) * 6.4, 8, 1.7, 1.7, 1.7, i % 2 == 0 and Z or OK) end end
	return R.duszek(o, { prog = .6 })
end
-- gdzie jest jego lewa łapa, ta od smyczy: x, y, z w kaflach, licząc od miejsca maga
function M.lapa(rot, an, f)
	local p = POZ[an](f, f * pi / 2)
	local b = R.model(rot, M.SK):at(0, p.lezy and p.lezy > 60 and .7 or p.lezy and -.7 or 0, .02 + (p.z or 0) * .1, p.tw or 0, 1, p.lezy or p.prze or 0, p.bok or 0)
	local q = b:at(-.4, -.02, 1.22, 0, 1, -p.L[1], p.L[2]):at(0, 0, -.74).cf.Position return q.X, q.Y, q.Z
end
-- utknął: z pierścienia wystaje tylna połowa. Pod szatą ma gacie w rybki
function M.tyl(rot, f)
	local o = R.model(rot, M.SK) local w = f % 2 == 0 and 1 or -1
	local b = o:at(0, .96, 1.28 + f % 2 * .05, w * 5, 1, 84)
	szata(b, f, true) kr(b, 0, 0, .4, 8.4, .8, FC)
	b:m(0, 0, -1.6, 6.4, 5.2, 2.6, RO) for i = -1, 1 do b:m(i * 2, -2.7, -1 + i % 2 * .8, 1.2, .4, .7, PAP) end
	for q = -1, 1, 2 do local l = b:at(q * .2, 0, -.1, 0, 1, q * w * 26, q * 6) l:m(0, 0, -3.4, 2.6, 2.6, 2.4, RO) l:m(0, 0, -6.4, 2, 2, 3.4, S_) l:m(0, -.7, -7.6, 2.6, 3.8, 1.6, SC) for i = -1, 1 do l:m(i * .8, -1.2, -8, .6, 1.4, .5, NOS) end end
	local og = b:at(0, .3, .2, 0, 1, 96, w * 26) og:m(0, 0, 1, 1.4, 1.4, 4, SC) og:m(w, 0, 4.6, 1.2, 1.2, 3, SC) og:m(w * 2, 0, 7, 1.1, 1.1, 2, S_)
	return R.duszek(o, { prog = .6 })
end
-- i przednia połowa, po drugiej stronie areny
function M.przod(rot, f)
	local o = R.model(rot, M.SK) local w = f % 2 == 0 and 1 or -1
	local b = o:at(0, .84, 1.42, w * 4, 1, 74) tors(b) kr(b, 0, 0, 8.4, 7.6, 1.4, Z)
	local h = b:at(0, -.04, 1.3, w * 10, 1, -70) glowa(h, "wielkie", f < 2 and "paszcza" or "o", f) kapelusz(h:at(.1, .1, .6, 0, 1, 10, 16))
	reka(b, 1, 120 + w * 34, 30) reka(b, -1, 120 - w * 34, 30)
	return R.duszek(o, { prog = .6 })
end
-- kapelusz: sam na ziemi albo na wielkiej głowie psa, wciśnięty aż na oczy
function M.kappies(f, kto)
	if kto then return Ps.rys(45, "siedzi", f, 5, true, M.PSK, function(h) kapelusz(h:at(.03, -.06, .47 + f % 2 * .03, 0, .92, -5, f % 2 * 3 - 7)) end) end
	local o = R.model(45, M.SK) kapelusz(o:at(0, 0, 0, 0, 1, 0, 4))
	return R.duszek(o, { prog = .6 })
end
function M.kaplec(f) local o = R.model(45, M.SK) kapelusz(o:at(0, 0, .5, 0, 1, f * 45, 14)) return R.duszek(o, { prog = .6 }) end
-- wanna: spada pusta, a potem siedzi w niej mokry mag z kaczką na głowie
function M.wanna(f, kto)
	local o = R.model(45, M.SK)
	for q = -1, 1, 2 do for p = -1, 1, 2 do o:m(q * 4.6, p * 2.8, 0, 1.6, 1.6, 1.6, Z) end end
	local b = o:at(0, 0, .12) b:m(0, 0, 0, 13, 8, 2, PAP) b:m(0, 0, 1.6, 15, 9.4, 5, PAP) b:m(0, 0, 6.4, 16.4, 10.8, 1.1, PER) b:m(0, 0, 7.1, 14, 8.6, .6, TJ) b:m(0, -4.9, 3, 7, .3, .8, TU) for i = -1, 1 do b:m(i * 2.6, -4.9, 4.4, 1, .3, 1, i == 0 and RO or TU) end
	b:m(7.2, 0, 7, 1.2, 1.2, 3, Z) b:m(6, 0, 9.4, 2.6, 1, 1, Z)
	for i = 0, 8 do local a = i * .7 + f * .1 local r = kto and 5.6 or 4 b:m(cos(a) * r, sin(a) * r * .55, 7.3, 2.4, 2, 1.4 + (i + f) % 3 * .4, PAP) end
	if kto then
		local h = b:at(-.06, 0, .82 + (f % 2) * .03, sin(f * pi / 2) * 6, 1, 4) h:m(0, 0, -1.6, 6, 4.8, 2.4, F) glowa(h:at(0, 0, .06), "zamk", f < 2 and "zeby" or "o", f, true)
		local k = h:at(0, .02, .7 + (f % 2) * .04, -20) k:m(0, 0, 0, 3.4, 4.6, 2.2, KO) k:m(0, -1.4, 2, 2.4, 2.4, 2.2, KO) k:m(0, -3, 2.4, 1.6, 1.2, .8, RU) for q = -1, 1, 2 do k:m(q * 1, -2.4, 3, .5, .6, .7, INK) end k:m(0, 2.6, 1.4, 1.6, 1, 1.2, KO)
		for q = -1, 1, 2 do h:m(q * 5, -2.4 + q, -1, 2.4, 2.4, 1.8, S_) end
	else local k = b:at(.2, 0, .8, f * 20) k:m(0, 0, 0, 3, 4, 2, KO) k:m(0, -1.4, 1.8, 2, 2, 2, KO) k:m(0, -2.8, 2.2, 1.4, 1, .7, RU) end
	return R.duszek(o, { prog = .6 })
end

-- ---------- rzeczy maga ----------
-- pierścień przejścia: f 0-2 otwiera się, 3-6 kręci, 7-8 zamyka; zl = pierścień maga (złoty), zwykły jest fioletowy
function M.port(r, f, zl)
	local o = R.model(r * 22.5, 1.36) local s = ({ .3, .66, 1.06, 1, 1, 1, 1, .62, .26 })[f + 1]
	local b = o:at(0, 0, .1 + 1.72 * s + (f > 2 and f < 7 and f % 2 * .04 or 0), 0, s)
	for i = -7, 7 do local x = i * 1.7 local h = math.sqrt(max(0, 1 - (x / 13.4) ^ 2)) * 17 b:m(x, .4, -h, 1.8, .6, h * 2, C) end
	for w = 0, 2 do for i = 0, 8 do local a = w * 2.094 + i * .3 + f * .55 local e = 1 - i / 9 b:m(cos(a) * 11 * e, -.1, sin(a) * 14.4 * e, 3 * e + .8, .8, 3 * e + .8, i % 2 == 0 and (zl and KO or FJ) or CB) end end
	for i = 0, 15 do local a = (i + f * .5) * pi / 8 b:at(cos(a) * 1.3, 0, sin(a) * 1.68, 0, 1, 0, -math.deg(math.atan2(sin(a) * 13, cos(a) * 16.8))):m(0, 0, -3.4, i % 2 == 0 and 2.6 or 1.9, 2.6, 6.8, i % 4 == 0 and (zl and KJ or OK) or zl and Z or FJ) end
	return R.duszek(o, { prog = .8 })
end
-- łapa w rękawie wystająca z pierścienia; n 0-2 = jak daleko sięga. dz = łapa z cienia (drugi etap)
function M.ramie(rot, n, dz)
	local o = R.model(rot, dz and 1.75 or 1.6) local dl = ({ 14, 32, 54 })[n + 1] local a, b, c = dz and CJ or F, dz and C or FC, dz and CB or S_
	local il = floor(dl / 6) for i = 0, il do local y = -i * 6 local z = 11 - i * 6 / dl * 6 o:m(0, y, z, 6 - (i % 2) * .7, 6.4, 6 - (i % 2) * .7, i % 2 == 0 and a or b) end
	local p = o:at(0, -(il * 6 + 3) * .1, .52) p:m(0, 0, -.6, 7.4, 2.6, 7.4, dz and FJ or FJ) p:m(0, -4, 0, 6.6, 6.6, 5, c) p:m(0, -7.4, -.2, 6, 2, 3.6, c)
	for i = -1, 1 do p:m(i * 2.1, -8, .4, 1.8, 2.4, 2.8, dz and FI or BIA) p:m(i * 2.1, -9.8, .4, .7, 2, 1, dz and KJ or PAP) end
	return R.duszek(o, { prog = .7 })
end
-- laska, która pełznie jak wąż: deska i głowa psa (f 1 = paszcza otwarta)
function M.seg(r, zl) local o = R.model(r * 22.5, 1.5) o:m(0, 0, 0, 2.6, 7.4, 2.4, PIEN) o:m(0, 0, 2.2, 1, 6.6, .5, ZC) if zl then o:m(0, 0, -.2, 3.4, 1.8, 3.2, Z) end return R.duszek(o, { prog = .7 }) end
function M.psia(r, f)
	local o = R.model(r * 22.5, 1.9) o:m(0, 3, 0, 3, 3, 3, Z) o:m(0, -.6, .4, 5.4, 5, 4.6, PIES) for q = -1, 1, 2 do o:at(q * .22, .06, .46, 0, 1, 14, q * 14):m(0, 0, 0, 1.6, 1.4, 3.4, PIES) o:m(q * 1.5, -3.2, 3, 1.4, .4, 1.2, OK) o:m(q * 1.5, -3.4, 3, .5, .3, 1.2, INK) end
	local g = o:at(0, -.28, .24, 0, 1, f == 1 and -26 or 0) g:m(0, -2, 0, 3.8, 4.6, 2, PIES) g:m(0, -4.4, 1.2, 1.4, .8, 1, INK) for q = -1, 1, 2 do g:m(q * 1.4, -3.6, -.9, .7, .7, 1, PAP) end
	local d = o:at(0, -.28, .14, 0, 1, f == 1 and 24 or 0) d:m(0, -1.8, -.8, 3.4, 4, 1.2, PIESJ) if f == 1 then d:m(0, -1.8, .4, 2, 3.4, .5, CY) end
	return R.duszek(o, { prog = .6 })
end
-- pudełko z rękawicą: f 0-1 trzęsie się, 2 otwarte
function M.pudlo(f)
	local o = R.model(45 + (f == 1 and 6 or f == 0 and -6 or 0), 1.6) o:m(0, 0, 0, 9, 9, 8, F) for q = -1, 1, 2 do o:m(q * 4, 0, .1, 1.2, 9.4, 8.1, Z) o:m(0, q * 4, .1, 9.4, 1.2, 8.1, Z) end o:m(0, -4.7, 2.6, 2.8, .4, 2.8, OK) o:m(4.7, 0, 2.6, .4, 2.8, 2.8, OK) o:m(-4.7, 0, 2.6, .4, 2.8, 2.8, OK)
	if f < 2 then o:m(0, 0, 8, 9.8, 9.8, 1.6, FJ) o:m(0, 0, 9.4, 3, 3, 1.4, Z) else o:m(0, 0, 7.8, 7, 7, .5, INK) o:at(0, .5, .8, 0, 1, -70):m(0, 0, 0, 9.8, 1.6, 9.8, FJ) end
	return R.duszek(o, { prog = .6 })
end
function M.piesc(rot, n)
	local o = R.model(rot, 1.5) local dl = ({ 8, 20, 30 })[n + 1]
	for i = 0, floor(dl / 2.6) do o:m((i % 2 * 2 - 1) * .9, -3 - i * 2.6, 4 + i % 2, 3.4, 1, 1, PAL.stalj) end
	local p = o:at(0, -(dl + 5) * .1, .2) p:m(0, 1.4, .6, 4.6, 2, 4.6, PAP) p:m(0, -2, 0, 6.4, 6, 6, CY) p:m(0, -4.6, .6, 5.4, 2, 4.8, CY) p:m(-3.6, -1.4, 2.4, 2.4, 4, 2.6, RU) p:m(1.4, -3, 5.8, 1.8, 2, .5, RJ)
	return R.duszek(o, { prog = .6 })
end
-- królik, który ma dość siedzenia w kapeluszu
function M.krolik(rot, f)
	local o = R.model(rot, 1.75) local s = ({ 0, 1, 1.4, .4 })[f + 1] local b = o:at(0, 0, .14 + s * .06, 0, 1, f == 1 and -16 or f == 3 and 10 or 0)
	for q = -1, 1, 2 do o:at(q * .2, .1, .04, 0, 1, f == 1 and 30 or 0):m(0, -1, 0, 2, 5, 1.4, PER) b:m(q * 1.8, -2.6, .2, 1.4, 1.6, 2.4, PAP) end
	b:m(0, .6, 0, 6.4, 6.6, 5, PAP) b:m(0, .2, 4, 5.4, 5, 1.4, PAP) b:m(0, 4, 1.6, 2, 1.6, 2, PAP)
	local h = b:at(0, -.16, .5) h:m(0, 0, 0, 5.8, 5, 4.8, PAP) h:m(0, -2.6, .6, 2.6, .8, 1.6, PER) h:m(0, -3, 1.8, 1, .4, .8, NOS) h:m(0, -3, -.2, 1.4, .4, 1.1, PAP) h:m(-2.2, -2.8, -.9, 2, .8, 1.5, RU) h:m(2.2, -2.8, -.9, 2, .8, 1.5, RU) h:m(0, -3, -.7, 1, .8, 1, CY)
	for q = -1, 1, 2 do h:m(q * 1.5, -2.7, 2.2, 1.4, .4, 1.4, RU) h:m(q * 1.4, -2.9, 2.4, .6, .3, .8, INK) h:at(q * .16, -.28, .38, 0, 1, 0, q * 24):m(0, 0, 0, 2.2, .5, .7, SC) local u = h:at(q * .14, .06, .46, 0, 1, f * -12, q * 9) u:m(0, 0, 0, 1.8, 1.2, 7, PAP) u:m(0, -.7, .8, 1, .3, 5.4, NOS) end
	return R.duszek(o, { prog = .55 })
end
function M.kij(f) local o = R.model(f * 45, M.SK) local l = o:at(0, .95, .3, 0, 1, 90) laska(l) return R.duszek(o, { prog = .6 }) end
function M.kijst() local o = R.model(45, M.SK) laska(o:at(0, 0, -.2, 0, 1, 10, 8)) return R.duszek(o, { prog = .6 }) end
function M.pies(rot, an, f, k) return Ps.rys(rot, an, f, 5, true, k or M.PSK) end

-- ---------- olbrzym z cienia ----------
-- słońce z miną: k = skala, bez = bez promieni; mina: 0 zaspana, 1 przestraszona, 2 uśmiech
function M.slonce(f, k, mina)
	local o = R.model(45, k) local b = o:at(0, 0, .95)
	for i = 0, 11 do local a = i * pi / 6 + f * pi / 24 local d = i % 2 == 0 and 3.4 or 2.2 b:at(cos(a) * .72, .06, sin(a) * .72, 0, 1, 0, 90 - math.deg(a)):m(0, 0, 0, i % 2 == 0 and 2.4 or 1.8, 1.4, d, i % 2 == 0 and KO or Z) end
	tar(b, 0, .2, 0, 14, 4, KO) tar(b, 0, -1.6, 0, 11.4, 1.4, KJ)
	for q = -1, 1, 2 do if mina == 0 then b:m(q * 2.6, -2.6, .6, 2.4, .5, .6, INK) elseif mina == 1 then b:m(q * 2.6, -2.6, -.2, 2.4, .5, 2.8, PAP) b:m(q * 2.6, -2.9, .4, 1, .4, 1.4, INK) else b:m(q * 2.6, -2.6, .6, 2, .5, 1.2, INK) b:m(q * 2.6, -2.8, .4, 1, .4, .8, KJ) end b:m(q * 4.4, -2.5, -1.8, 1.4, .4, .9, RJ) end
	if mina == 1 then b:m(0, -2.6, -3.4, 2.2, .5, 1.6, INK) else b:m(0, -2.6, -2.8, 3, .5, .6, INK) for q = -1, 1, 2 do b:m(q * 1.8, -2.6, -2.4, .7, .5, .7, INK) end end
	return R.duszek(o, { prog = .6 })
end
function M.pestka(f) local o = R.model(45, 1.15) local b = o:at(0, 0, .6) for i = 0, 7 do local a = i * pi / 4 + f * pi / 16 b:at(cos(a) * .34, .04, sin(a) * .34, 0, 1, 0, 90 - math.deg(a)):m(0, 0, 0, 1.5, 1, 2, i % 2 == 0 and KO or Z) end tar(b, 0, 0, 0, 7, 3, KO) tar(b, 0, -1.7, 0, 5, .8, KJ) for q = -1, 1, 2 do b:m(q * 1.2, -2.3, 0, .8, .4, 1.2, INK) end return R.duszek(o, { prog = .6 }) end
local function reka2(b, q, g, s, uc)
	local r = b:at(q * .62, -.1, 1.4, 0, 1, -g, -q * s)
	r:m(0, 0, -5, 5.6, 5.6, 6.4, CJ) r:m(0, 0, -9.4, 4.8, 4.8, 5, C) r:m(0, 0, -10.4, 6.6, 6.6, 1.8, FJ)
	if uc then return end
	r:m(0, -.4, -15, 7, 7.2, 5, CJ) for i = -1, 1 do r:m(i * 2.2, -1.6, -16.4, 2, 4, 2, CB) r:m(i * 2.2, -2.4, -18.6, .9, 1.2, 2.6, KJ) end
end
local POD = {
	stoi = function(f, v) return { z = sin(v) * .5, R = { 24 + sin(v) * 4, 30 }, L = { 24 - sin(v) * 4, 30 } } end,
	lapaL = function(f) return ({ { tw = 16, prze = -6, L = { 150, 50 }, R = { 20, 34 }, usta = "krzyk" }, { tw = -14, prze = 12, L = { 78, -14 }, R = { 0, 40 }, usta = "krzyk" }, { tw = -20, prze = 6, L = { 44, -40 }, R = { 10, 40 } } })[f + 1] end,
	lapaP = function(f) return ({ { tw = -16, prze = -6, R = { 150, 50 }, L = { 20, 34 }, usta = "krzyk" }, { tw = 14, prze = 12, R = { 78, -14 }, L = { 0, 40 }, usta = "krzyk" }, { tw = 20, prze = 6, R = { 44, -40 }, L = { 10, 40 } } })[f + 1] end,
	obie = function(f) return ({ { prze = -10, z = 1.4, R = { 160, 30 }, L = { 160, 30 }, usta = "krzyk", gx = -10 }, { prze = 16, z = -.8, R = { 74, 0 }, L = { 74, 0 }, usta = "krzyk" }, { prze = 8, R = { 40, 10 }, L = { 40, 10 } } })[f + 1] end,
	czaruje = function(f, v) return { z = 1 + sin(v) * .6, gx = -6, R = { 140, 46 }, L = { 140, 46 }, usta = "smiech", wir = f } end,
	-- czkawka: 0 zbiera się, 1 hik!, 2 zasłania pyszczek
	hik = function(f) return ({ { z = -1.2, prze = 4, R = { 40, 20 }, L = { 40, 20 }, oczy = "wielkie", pol = true, usta = "mina" }, { z = 2.2, prze = -8, gx = -12, R = { 60, 66 }, L = { 60, 66 }, oczy = "wielkie", usta = "o", pod = 3 }, { R = { 30, 30 }, L = { 128, -34 }, oczy = "zamk", usta = "mina" } })[f + 1] end,
	siega = function(f) return { z = -1 + f % 2 * .6, prze = 8, R = { 22, 58 }, L = { 22, 58 }, uc = true, usta = "smiech" } end,
	rzut = function(f) return ({ { prze = -6, R = { 172, 4 }, L = { 30, 40 }, usta = "zeby" }, { prze = 12, tw = 12, R = { 86, -6 }, L = { 10, 40 }, usta = "krzyk", bezk = true }, { R = { 30, 30 }, L = { 60, 40 }, bezk = true, usta = "smiech" } })[f + 1] end,
	wciaga = function(f) return { z = f * .5, prze = 6, gx = -4, R = { 40, 74 }, L = { 40, 74 }, usta = "paszcza", oczy = "zly" } end,
	krztusi = function(f) return { z = f * 1.2, prze = -4 + f * 8, R = { 122, -30 }, L = { 122, -30 }, oczy = "wielkie", usta = "o", pol = true } end,
	okno = function(f, v) return { z = -1, prze = -9, gx = 10, gy = sin(v) * 7, R = { 10, 52 }, L = { 10, 52 }, oczy = "wir", usta = "jezyk", jasny = true } end,
	puchnie = function(f) return { z = f * .8, prze = -4, R = { 70, 80 }, L = { 70, 80 }, oczy = "wielkie", usta = "mina", pol = true, jasny = true, gruby = 1 + f * .12 } end,
	bek = function(f) return { z = 1 + f, prze = -14, gx = -44, R = { 40, 70 }, L = { 40, 70 }, oczy = "zamk", usta = "paszcza", pusty = true } end,
	ryk = function(f) return { z = 1 + f % 2, prze = -6, gx = -16, R = { 130, 60 }, L = { 130, 60 }, usta = "paszcza", oczy = "zly", wir = f } end,
}
M.POD = POD
-- ok: 1 = oczy złote (rani światło), 2 = błękitne (rani cień); k = ile z pełnego wzrostu
function M.olbrzym(rot, an, f, ok, k)
	local o = R.model(rot, M.SB * (k or 1)) local v = f * pi / 2 local p = POD[an](f, v)
	local EY, EJ = ok == 2 and TU or KO, ok == 2 and TJ or KJ
	-- nogi rozlane w smugi cienia
	for i = 0, 9 do local a = i * pi / 5 + f * .1 local r = 9.4 + (i % 2) * 1.6 + sin(v + i) * .5 o:at(cos(a) * r * .1, sin(a) * r * .09, 0, math.deg(a) + 90):m(0, 0, 0, 5, i % 2 == 0 and 7 or 5, 1.2 + (i + f) % 3 * .4, i % 2 == 0 and C or CJ) end
	kr(o, 0, 0, .4, 18, 2.6, C)
	local gr = p.gruby or 1
	local b = o:at(0, 0, .22 + (p.z or 0) * .1, p.tw or 0, 1, p.prze or 0)
	kr(b, 0, 0, 0, 16 * gr, 5, CJ) kr(b, 0, 0, 4.6, 14.4 * gr, 5, CJ) kr(b, 0, 0, 9.4, 12, 4.4, CJ) for q = -1, 1, 2 do for i = 0, 2 do b:m(q * (7.6 - i * .8) * gr, .6, 2.4 + i * 3.4, .8, 5 - i, 1.2, CB) end end
	-- słońce w brzuchu: patrzy przez skórę i nie jest zadowolone
	if p.pusty then tar(b, 0, -6.6, 6.4, 7, 1, C)
	else
		local r = (p.jasny and 10.6 or 9) * gr for i = 0, 7 do local a = i * pi / 4 + f * .2 b:at(cos(a) * r * .058, -.66 * gr, .64 + sin(a) * r * .058, 0, 1, 0, 90 - math.deg(a)):m(0, 0, 0, 1.4, 1, p.jasny and 3.4 or 2.2, KO) end
		tar(b, 0, -6.7 * gr, 6.4, r, 1.4, KO) tar(b, 0, -7.6 * gr, 6.4, r * .76, .8, KJ)
		for q = -1, 1, 2 do b:m(q * 1.7, -8.2 * gr, 6.4, 1.5, .4, 2, INK) b:m(q * 1.5, -8.5 * gr, 7.4, .5, .3, .6, PAP) end b:m(0, -8.2 * gr, 4, 1.6, .4, p.jasny and 1.6 or .8, INK)
	end
	-- ogon z żarzącym się końcem
	local og = b:at(.2, .6, .1, 24 + sin(v) * 8, 1, -34) og:m(0, 3, 0, 4, 7, 4, C) og:m(1, 8.4, 1, 3.4, 5, 3.4, CJ) og:m(2.4, 12, 3, 3, 3.4, 4, C) og:m(3, 13, 6.4, 2.6, 2.6, 3.4, FJ) og:m(3, 13, 9.4, 1.6, 1.6, 1.6, EJ)
	-- resztki czarodzieja: kołnierz i kamień
	for q = -1, 1, 2 do b:at(q * .52, .1, 1.36, q * 12, 1, 0, q * 30):m(0, 0, 0, 1.4, 9, 7, FJ) b:at(q * .47, .06, 1.36, q * 12, 1, 0, q * 30):m(0, 0, 0, .7, 8, 6.2, F) end kr(b, 0, 0, 13.2, 9.4, 1.6, Z) b:m(0, -5, 12.6, 2.8, .8, 2.6, OK)
	reka2(b, 1, p.R[1], p.R[2], p.uc) reka2(b, -1, p.L[1], p.L[2], p.uc)
	local h = b:at(0, -.1, 1.52, 0, 1, p.gx or 0, p.gy or 0)
	-- korona z zaćmienia stoi za głową
	if not p.bezk then
		local k = h:at(0, .34, .84) for i = 0, 11 do local a = i * pi / 6 + (p.wir or 0) * pi / 12 local d = i % 2 == 0 k:at(cos(a) * .92, 0, sin(a) * .92, 0, 1, 0, 90 - math.deg(a)):m(0, 0, 0, d and 2.6 or 1.8, 1, d and 5 or 2.6, d and KO or KJ) end
		tar(k, 0, .1, 0, 21, 1.4, KO) tar(k, 0, -.7, 0, 18, .8, C)
	end
	h:m(0, 0, 0, 14, 10, 9.4, CJ) h:m(0, -.2, 1, 16.6, 9.4, 5.4, CJ) for q = -1, 1, 2 do h:m(q * 8.2, 0, .4, 2, 6, 3.4, C) h:m(q * 8.6, .4, -.8, 1.4, 4, 2, CB) end
	h:m(0, -5.2, .6, 7, 1.6, 3.8, CB) h:m(0, -6.2, 3.4, 2.2, .8, 1.4, NOS)
	for q = -1, 1, 2 do
		local x = q * 3.9
		if p.oczy == "wir" then h:m(x, -5, 3.8, 4.8, .5, 4.4, EJ) h:m(x, -5.4, 5, 2.2, .4, 2, INK) h:m(x + (f % 2 * 2 - 1) * 1.5, -5.4, 4.2 + f // 2 * 2.8, 1, .4, 1, INK)
		elseif p.oczy == "wielkie" then h:m(x, -5, 3.4, 5, .5, 5.2, EJ) h:m(x, -5.4, 5, 1.4, .4, 2, INK)
		elseif p.oczy == "zamk" then h:m(x, -5.1, 5.2, 4.8, .5, 1, EY) h:m(x - q * 2, -5.1, 6, 1.2, .5, 1, EY)
		else h:m(x, -4.8, 3.6, 5.6, .5, 4.2, INK) h:m(x, -5.1, 4, 4.8, .5, 3.4, EY) h:m(x, -5.4, 4.4, 3.4, .4, 2.6, EJ) h:m(x - q * .4, -5.7, 4, 1.1, .4, 3.4, INK) h:at(q * .36, -.52, .72, 0, 1, 0, q * 20):m(0, 0, 0, 6.6, .8, 1.5, C) end
		for i = 0, 1 do h:at(q * .34, -.56, .2 + i * .1, 0, 1, 0, q * (6 - i * 16)):m(q * 4.4, 0, 0, 8, .4, .6, FI) end
		local u = h:at(q * .52, .02, .86, 0, 1, 0, q * 16) u:m(0, 0, 0, 5.4, 3, 3.4, CJ) u:m(q * .4, 0, 3.4, 3.6, 2.8, 2.6, CJ) u:m(q * .7, 0, 6, 1.8, 2.4, 2, C) u:m(0, -1.6, .4, 3, .4, 3.6, FJ)
		if p.pol then h:m(q * 7, -2.4, -.6, 4.6, 6.6, 6, CB) end
	end
	h:m(8.6, -.6, 7.4, 1, 2, 2, Z)
	local us = p.usta or "smiech"
	if us == "smiech" then h:m(0, -5.9, -1.4, 10, .8, 2.4, INK) for i = -4, 4 do h:m(i * 1.05, -6.3, i % 2 == 0 and -.2 or -1.2, .9, .4, 1.1, PAP) end for q = -1, 1, 2 do h:m(q * 5.2, -5.8, .4, 1.2, .8, 1.4, INK) end
	elseif us == "krzyk" or us == "zeby" then local e = us == "krzyk" and 4.4 or 2.6 h:m(0, -5.9, .8 - e, 8.4, .8, e, INK) for i = -3, 3 do h:m(i * 1.15, -6.3, -.4, .9, .4, 1.2, PAP) if us == "krzyk" then h:m(i * 1.15, -6.3, .8 - e, .8, .4, .9, PAP) end end if us == "krzyk" then h:m(0, -6.3, 1.7 - e, 4, .4, 1, CY) end
	elseif us == "paszcza" then h:m(0, -6, -6, 11.6, .9, 8.8, INK) h:m(0, -6.4, -5.4, 6, .4, 2.6, CY) for i = -4, 4 do h:m(i * 1.2, -6.4, 1.2, .9, .4, i % 2 == 0 and 2 or 1.4, PAP) h:m(i * 1.2, -6.4, -6, .9, .4, i % 2 == 0 and 1 or 1.6, PAP) end
	elseif us == "o" then h:m(0, -5.9, -2.6, 4.4, .8, 3.8, INK) h:m(0, -6.3, -2.4, 2.4, .4, 1.2, CY)
	elseif us == "jezyk" then h:m(0, -5.9, -.8, 6, .8, 1.4, INK) h:m(1.6, -6.4, -3.6, 2.4, .6, 3.6, CY)
	else h:m(0, -5.9, 0, 3.4, .8, .8, INK) end
	-- kapelusz urósł za mało: siedzi na jednym uchu
	kapelusz(h:at(.62, -.04, 1.16 + (p.pod or 0) * .1, 0, .8, 0, 16))
	return R.duszek(o, { prog = .8 })
end
-- kolec korony, która lata po arenie; rzeczy wciągane do paszczy; łuk pazurów
function M.kolec(r, f) local o = R.model(r * 22.5, 1.7) o:m(0, 0, f, 7, 3, 2.4, C) o:m(0, -.2, f + 2, 7, 3.2, 1, KO) o:m(0, 0, f + 3, 2.6, 2, 3 + f, KO) o:m(0, 0, f + 6 + f, 1.4, 1.4, 1.4, KJ) return R.duszek(o, { prog = .6 }) end
function M.smiec(n, f)
	local o = R.model(f * 45 + 20, 1.7) local b = o:at(0, 0, .5, 0, 1, f * 45)
	if n == 0 then kr(b, 0, 0, -4, 4, 2, PAL.aztglin) kr(b, 0, 0, -2, 7, 5, PAL.aztglin) kr(b, 0, 0, 3, 4, 2, TU) kr(b, 0, 0, 5, 5, 1, PAL.aztglin)
	elseif n == 1 then b:m(0, 0, 0, 7, 7, 1.4, RU) for q = -1, 1, 2 do for p = -1, 1, 2 do b:m(q * 2.8, p * 2.8, -4, 1.2, 1.2, 4, PIEN) end end b:m(0, 3, 1.4, 7, 1.2, 6, PIEN) b:m(0, 2.4, 3, 4.4, .6, 3, RJ)
	elseif n == 2 then b:m(0, 0, -1.6, 3, 9, 4, TJ) b:m(0, -4.4, -1, 2.4, 2, 2.8, TJ) b:m(0, 5.4, -2.4, 1, 3, 5.4, TU) for q = -1, 1, 2 do b:m(q * 1.4, -4, .4, .5, 1.2, 1.2, INK) end b:m(0, 0, 2.2, 1, 4, 1.6, TU)
	else b:m(0, 0, -2, 5, 7, 3.6, KO) b:m(0, -2.4, 1, 3.6, 3.6, 3.4, KO) b:m(0, -5, 1.8, 2.4, 1.8, 1.2, RU) for q = -1, 1, 2 do b:m(q * 1.6, -3.6, 2.8, .6, 1, 1, INK) b:m(q * 2.7, .6, -1, .8, 4, 2.4, Z) end end
	return R.duszek(o, { prog = .6 })
end
-- ciastko z kremem
function M.tort(f) local o = R.model(f * 45, 1.5) local b = o:at(0, 0, .3, 0, 1, f * 45) kr(b, 0, 0, -2, 7, 1.4, PAL.karton) kr(b, 0, 0, -.8, 6.2, 2, PAP) b:m(0, 0, 1, 2, 2, 1.4, RU) return R.duszek(o, { prog = .6 }) end

M.POC = {
	a5grek = function(f) return M.ramie(f // 3 * 22.5, f % 3) end, a5greka = function(f) return M.ramie(f // 3 * 22.5, f % 3, true) end,
	a5gkij = M.kij, a5gkijst = M.kijst, a5gpud = function(f) return M.pudlo(min(2, f)) end, a5gpie = function(f) return M.piesc(f // 3 * 22.5, f % 3) end,
	a5gkro = function(f) return M.krolik(f // 4 * 22.5, f % 4) end, a5gtort = M.tort, a5gwan = function(f) return M.wanna(f, false) end, a5gkap = M.kaplec,
	a5gprz = function(f) return M.przod(f // 4 * 22.5, f % 4) end, a5gslo = function(f) return M.pestka(f) end, a5gsloz = function(f) return M.slonce(f, 2.2, 2) end,
	a5gport = function(f) return M.port(f // 9, f % 9) end, a5gportz = function(f) return M.port(f // 9, f % 9, true) end,
	a5gsm0 = function(f) return M.smiec(0, f) end, a5gsm1 = function(f) return M.smiec(1, f) end, a5gsm2 = function(f) return M.smiec(2, f) end, a5gsm3 = function(f) return M.smiec(3, f) end,
	a5gnic = function() local o = R.model(0, .1) o:m(0, 0, -20, .1, .1, .1, INK) return R.duszek(o) end,
}
return M
