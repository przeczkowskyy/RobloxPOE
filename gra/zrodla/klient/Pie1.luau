--!native
--!optimize 2
-- Piekło 1: popielne równiny przed bramą (ASHEN GATES). Wszyscy tu na coś czekają: na łódź, na numerek, na wyrok. Kolejka stoi od wieków.
-- Tu są: wygląd i zachowanie potworów krainy i krajobraz trzeciego poziomu (sąd przed bramą). Sędzia mieszka w Pie1b.luau, rzeczy krainy i kot z zadaniem w Pie1c.luau, głosy w Pie1g.luau, rzeka dusz w Pie1p1.luau, poczekalnia w Pie1p2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Bo = require(script.Parent.Pie1b)
local L = { RU = {}, T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZLC = PAL.tusz, PAL.papier, PAL.i1zl, PAL.i1zlc
local DI, DIC, GR, GRJ = PAL.i1dia, PAL.i1diac, PAL.i1gran, PAL.i1granj
local DU, DUC, BO, BOC, CZ = PAL.i1duch, PAL.i1duchc, PAL.i1bord, PAL.i1bordc, PAL.i1czer
local WO, WOC, PL, RO = PAL.i1wosk, PAL.i1woskc, PAL.i1plom, PAL.i1roz
local ZA, SP, SZ, SZC, DR = PAL.i1zar, PAL.i1spal, PAL.i1szn, PAL.i1sznc, PAL.i1drz
L.N, L.MO, L.MAPA, L.WAGA = "ASHEN GATES", 8.2, "i1spal", { 8.4, 5.6 }

-- ---------- krajobraz ----------
L.LOSUJ = { gr = { r = 5, p = 3, b = 3, o = 3, s = 2, e = 3, f = 3, g = 3, y = 4 }, ile = 35, N = 3, boss = "M", duze = "EAE", staw = 1 }
L.ODC = { PAL.i1bord, .08, 1 }
-- popiół w spokojnych łatach, gdzieniegdzie spalony do skały
function L.popiol(q) if q.s > .46 then return q.k == 1 and "i1popj" or "i1pop", 0 elseif q.s < -.58 then return q.k == 1 and "i1zar" or "i1popc", 0 end return q.k == 1 and "i1pop" or "i1popc", 0 end
L.KRAJ = {
	rozstaw = 4.3, prog = 5.4,
	zie = function(x, y, q)
		if q.r then
			-- arena sędziego: dwie szale wagi i złota belka między nimi
			local u, v = (q.dx + q.dy) * .7071, (q.dy - q.dx) * .7071
			local e = sqrt((abs(u) - 9.9) ^ 2 + v * v)
			if e < 8.8 then if e > 7.7 then return "i1zlc", 1 end return u < 0 and (q.k == 1 and "i1mar" or "i1marc") or u >= 0 and (q.k == 1 and "i1bruj" or "i1bru"), 1 end
			if abs(v) < .8 or q.r < 2.6 then return "i1zlc", 1 end
			return q.r < 20.5 and "i1bruc" or q.k == 1 and "i1pop" or "i1popc", q.r < 20.5 and 1 or 0
		end
		if q.sz < .85 then return "i1bord", 1 elseif q.sz < 2 then return q.k == 1 and "i1mar" or "i1marc", 1 end -- czerwony dywan do bramy
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.4) then return "i1bruj", 1 end
		return L.popiol(q)
	end,
	spod = function(_, _, q) return q.k == 1 and "i1zar" or "i1spal" end,
	woda = { "i1dusz", "i1dusz", "i1duszc", "i1duszj" }, brzeg = { "szuwar", .3, "trawka", .2 }, naWodzie = { { "lampion", .07 }, { "duszaw", .05 } },
	sciany = { { "glaz", 12, 6 }, { "kolumna", 14, 8 }, { "swiece", 10, 10 }, { "lampa", 13, 13 }, { "plotX", 7, 10 }, { "plotY", 7, 10 }, { "urna", 9, 8 }, { "zwoje", 6, 12 }, { "tablica", 6, 16 } },
	luz = { { "trawka", 90, 1.5 }, { "bilety", 60, 2 }, { "iskry", 34, 2.4 }, { "rybka", 16, 5 } },
	jezioro = {},
	arena = { tron = true, mur = { { "lawa", 2 }, { "waga", 2 }, { "szafka", 4 }, { "kolumna", 3 }, { "lampa", 2 } }, luz = { { "bilety", 10 } } },
	duza = { tyl = { "posag" }, mur = { { "swiece", 3 }, { "lampa", 2 }, { "urna", 2 } }, luz = { { "bilety", 8 } } },
	tematy = {
		{ tyl = { "brama" }, mur = { { "kolumna", 3 }, { "lampa", 2 } }, luz = { { "iskry", 6 } } }, -- skrzydło bramy, zawsze zamknięte
		{ mur = { { "szafka", 7 }, { "zwoje", 5 } }, luz = { { "bilety", 26 } } }, -- archiwum pod gołym niebem
		{ tyl = { "waga" }, mur = { { "lawa", 2 }, { "zwoje", 2 } }, luz = { { "bilety", 6 } } }, -- sąd grodzki
		{ mur = { { "kolumna", 5 }, { "kolumnaL", 2 }, { "urna", 2 } }, luz = { { "trawka", 12 } } },
		{ tyl = { "posag" }, mur = { { "plotX", 2 }, { "plotY", 2 }, { "lampa", 1 } } },
		{ mur = { { "okienko", 1 }, { "sznurX", 2 }, { "sznurY", 2 }, { "kolejka", 2 }, { "automat", 1 } }, luz = { { "bilety", 14 } } },
		{ mur = { { "swiece", 5 }, { "swieczki", 5 } }, luz = { { "iskry", 8 } } },
	},
}

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function oko(h, x, y, z, w, wys, k, zr) h:m(x, y, z, w, .5, wys, k or PAP) h:m(x, y - .3, z + wys * .12, w * .5, .4, wys * .62, zr or INK) end
local function plomyk(h, x, y, z, k, f) local e = (f or 0) % 2 kr(h, x, y, z, 2.6 * k, 1.4 * k, RO) kr(h, x + (e - .5) * .3 * k, y, z + 1.2 * k, 2 * k, 1.6 * k, PL) h:m(x + (.5 - e) * .6 * k, y, z + 2.6 * k, .9 * k, .9 * k, (1.2 + e * .8) * k, PL) end
L.kr, L.oko, L.plomyk = kr, oko, plomyk

-- chochlik, który wciska się bez kolejki. an: stoi 4, idzie 8, tupie 2, znika 4 (kłąb popiołu), kluje 4
function L.diab(rot, an, f)
	local o = R.model(rot, 1.5)
	local s, bob, prze, wid, kl, ram = 0, 0, 3, 24, 0, 16
	if an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] elseif an == "idzie" then local a = f / 8 * 2 * pi s = sin(a) bob = abs(cos(a)) * 1.3 prze = 10
	elseif an == "tupie" then bob = f * 1.6 prze = -8 wid = 4 ram = 60 elseif an == "kluje" then kl = ({ 3, 4.6, -6, -3 })[f + 1] prze = ({ -8, -12, 20, 10 })[f + 1] wid = 78 end
	if an == "znika" then
		local e = f + 1 for i = 0, 5 do local a = i * 1.05 + f * .5 kr(o, cos(a) * e * 1.7, sin(a) * e * 1.7, i % 3 * e * .9, 5.6 - e * .7, 3.6 - e * .4, i % 2 == 0 and PAL.i1popj or PAL.i1pop) end
		if f < 3 then local h = o:at(0, 0, .5 - f * .16, 0, 1 - f * .2) h:m(0, 0, 0, 6.6, 5.4, 5, DI) for q = -1, 1, 2 do h:m(q * 2.6, 0, 4.8, 1.8, 1.6, 2.4, DI) oko(h, q * 1.6, -2.8, 1.8, 1.8, 2.2, PL) end end
		for i = 0, 2 do o:m(sin(i * 2 + f) * 5, cos(i * 2 + f) * 5, 4 + i * 2 + f, 1, 1, 1, CZ) end
		return R.duszek(o, { prog = .5 })
	end
	for q = -1, 1, 2 do local k = -s * q * 2.2 o:m(q * 1.7, k - .3, max(0, s * q) * 1.7 + (an == "tupie" and q > 0 and f * 1.4 or 0), 2.2, 3, 1.4, GR) o:m(q * 1.7, k * .5, 1.2 + max(0, s * q), 1.5, 1.6, 2.6, DIC) end
	local b = o:at(0, 0, (3.4 + bob) * .1, 0, 1, prze)
	b:m(0, 0, 0, 5.4, 4, 4.6, DI) b:m(0, -.3, .3, 3.8, 3.9, 3.4, RO) b:m(0, 0, -.2, 5.6, 4.2, 1.1, GR) -- gatki
	-- ogonek ze strzałką
	local t = b:at(0, .2, .1, 0, 1, -34 - s * 8) t:m(0, 1, 0, .9, 1, 4.6, DIC) t:m(0, 1, 4.4, 2.6, 1, 1.2, DIC) t:m(0, 1, 5.4, 1.4, 1, 1, DIC)
	-- numerek na piersi: zawsze „1”, sam go sobie napisał
	b:at(-.08, -.23, .1, 0, 1, 0, -6):m(0, 0, 0, 2.6, .4, 2.4, PAP) b:m(-.8, -2.6, 1.5, .5, .3, 1.5, CZ)
	local h = b:at(0, -.05, .46, 0, 1, an == "tupie" and -6 or 0, an == "tupie" and f * 10 - 5 or 0)
	h:m(0, 0, 0, 7, 5.6, 5.2, DI) h:m(0, 0, .8, 7.6, 5, 3.2, DI) h:m(0, -2.7, .4, 3.6, .8, 1.6, RO)
	for q = -1, 1, 2 do
		h:at(q * .3, 0, .46, 0, 1, 0, q * 26):m(0, 0, 0, 2.4, 1.6, 3.4, DI) h:at(q * .3, -.07, .5, 0, 1, 0, q * 26):m(0, 0, 0, 1.2, .5, 2, DIC)
		local r = h:at(q * .14, -.1, .5, 0, 1, -8, q * 14) r:m(0, 0, 0, 1.4, 1.4, 1.6, WO) r:m(q * .3, 0, 1.4, .9, .9, 1.4, WOC)
		oko(h, q * 1.8, -2.9, 1.9, 2.1, 2.2, PL) h:at(q * .18, -.31, .42, 0, 1, 0, q * (an == "stoi" and -8 or -20)):m(0, 0, 0, 2.6, .5, .8, INK)
	end
	h:m(0, -3.1, .9, .9, .4, .5, INK) if an == "tupie" or an == "kluje" then h:m(0, -3.1, -.1, 2.4, .5, 1, INK) else h:m(.3, -3.1, .1, 2, .5, .5, INK) end h:m(1, -3.2, -.3, .6, .4, .8, PAP)
	-- widły w prawej łapie, lewa na biodrze
	b:at(.28, 0, .34, 0, 1, s * 24, -ram):m(.5, 0, -3.4, 1.3, 1.3, 3.8, DI)
	local r = b:at(-.3, -.04, .36, 0, 1, an == "kluje" and -30 or -wid * .6 - s * 12, ram * .5) r:m(-.4, 0, -3.2, 1.3, 1.3, 3.6, DI) r:m(-.4, -.2, -3.8, 1.8, 1.8, 1.4, DIC)
	local w = an == "kluje" and b:at(-.36, kl * .1 - .3, .12, 0, 1, 84) or b:at(-.46, -.16, .02, 0, 1, wid - 24)
	w:m(0, 0, -6, .9, .9, 13, DR) w:m(0, 0, 6.6, 3.8, .9, .9, ZL) for q = -1, 1 do w:m(q * 1.5, 0, 7.2, .8, .8, q == 0 and 3.6 or 2.8, ZL) end
	return R.duszek(o, { prog = .45 })
end
-- duch podróżnik z walizką. an: leci 8, zamach 2, bez 8 (bez walizki)
function L.waliz(rot, an, f)
	local o = R.model(rot, 1.5)
	local a = f / 8 * 2 * pi local bob, prze = 3.4 + sin(a) * .8, 6
	if an == "zamach" then prze = f == 0 and -18 or 22 bob = 3.6 end
	local b = o:at(0, 0, bob * .1, 0, 1, prze)
	-- kołdra z falującym brzegiem
	for i = 0, 7 do local q = i * pi / 4 + a * .3 b:m(cos(q) * 2.5, sin(q) * 2.2, -1.6 - (i + f) % 2 * .7, 1.9, 1.9, 2.8, DUC) end
	kr(b, 0, 0, 0, 7.4, 3, DU) kr(b, 0, 0, 2.6, 6.8, 3.4, DU) b:m(0, -3.3, 3.6, 3, .8, 1.6, SZ) b:m(0, -3.6, 4.6, 1, .6, 1, CZ) for q = -1, 1, 2 do b:m(q * 1.5, -3.5, 4.6, 2, .7, 1.4, CZ) end -- muszka podróżna
	local h = b:at(0, -.03, .58, 0, 1, 0, sin(a) * 4)
	h:m(0, 0, 0, 7.4, 6, 5, DU) h:m(0, 0, .8, 8, 5.4, 3.2, DU) for q = -1, 1, 2 do oko(h, q * 1.8, -3.1, 1.6, 2.2, 2.4, PAP) h:m(q * 1.8, -3.4, 3.4, 2.6, .5, .8, DUC) h:m(q * 3, -3, .8, 1.2, .5, .8, RO) end h:m(0, -3.2, .5, 1.4, .5, an == "bez" and 1.4 or .7, INK)
	-- kapelusz z naklejkami i biletem za wstążką
	h:m(0, 0, 4.6, 10, 8.4, .9, BO) h:m(0, 0, 5.4, 6.6, 5.6, 3.2, BO) h:m(0, 0, 5.4, 6.9, 5.9, 1.1, ZL) h:at(.24, -.28, .56, 0, 1, 0, 16):m(0, 0, 0, 1.8, .5, 2.8, PAP) for q = -1, 1, 2 do h:m(q * 2.6, .4, 8.4, 1.8, 1.6, 2, DU) end
	local function wal(x) x:m(0, 0, -6, 6.6, 3.2, 5, SZC) for q = -1, 1, 2 do x:m(q * 2.2, 0, -6.1, .9, 3.5, 5.2, DR) end x:m(0, 0, -1.1, 2.6, 1, .9, DR) x:m(-.4, -1.8, -4.2, 1.8, .3, 1.6, RO) x:m(.9, -1.8, -5.2, 1.2, .3, 1.2, PAL.i1duszj) end
	local z = an == "zamach"
	for q = -1, 1, 2 do
		local r = b:at(q * .34, 0, .5, 0, 1, z and (f == 0 and 150 or -96) or -18 + sin(a) * 8, z and 0 or q * -18) r:m(0, 0, -3.6, 1.5, 1.5, 3.8, DU) r:m(0, 0, -4.4, 1.9, 1.9, 1.3, DUC)
	end
	if an == "leci" then wal(b:at(-.44, -.12, .08, 90 + sin(a) * 8, .9)) elseif z and f == 0 then wal(b:at(0, .3, 1.7, 0, 1.05, 170)) end
	return R.duszek(o, { prog = .5 })
end
-- jedna walizka: 0 leży, 1 podskakuje, 2 leży, 3 rozdziawiona: w środku zęby z zamka i skarpetki; 4-7 wiruje w locie
function L.POC.i1kufer(f)
	local o = R.model(f > 3 and 45 or 20, 1.45)
	local function pol(x, k) x:m(0, 0, 0, 8.4, 5.6, 2.4, k) for q = -1, 1, 2 do x:m(q * 2.8, 0, -.1, 1.1, 6, 2.6, DR) end end
	if f > 3 then local b = o:at(0, 0, .6, 0, 1, f * 90) pol(b, SZC) pol(b:at(0, 0, .26), SZ) b:m(0, -3.2, 1.8, 2.6, .8, 1, DR) return R.duszek(o, { prog = .5 }) end
	local e = f == 1 and .6 or 0 pol(o, SZC)
	if f < 3 then local w = o:at(0, 0, .25 + e * .06, 0, 1, -e * 5) pol(w, SZ) o:m(0, -3, 1.8, 2.8, .8, 1.2, ZL) w:m(0, 0, 2.4, 2.6, 1, 1, DR) for q = -1, 1, 2 do o:m(q * 1.7, -3, 2.8 + e, 1.3, .4, .8, PL) end
	else
		o:m(0, 0, 2.2, 7.4, 4.6, .5, BOC) local w = o:at(0, .28, .26, 0, 1, -76) w:m(0, -2.8, 0, 8.4, 5.6, 2.4, SZ) w:m(0, -2.8, -.3, 7.4, 4.6, .5, BOC) for i = -3, 3 do o:m(i * 1.2, -2.6, 2.4, .7, .7, 1.3, PAP) w:m(i * 1.2, -5.2, -1.3, .7, .7, 1.3, PAP) end for q = -1, 1, 2 do w:m(q * 2, -5.7, .6, 1.8, .5, 1.6, PL) w:m(q * 2, -5.9, .8, .8, .5, 1.1, INK) end
		o:m(-1.6, -3.6, 2.6, 1.6, 3.4, .8, CZ) o:m(-1.6, -5, 2, 2.4, 1.4, .8, CZ) o:m(2, .2, 2.6, 2, 2, 1.4, PAL.i1duszj)
	end
	return R.duszek(o, { prog = .5 })
end
-- trójgłowy szczeniak, każda głowa innego zdania. an: stoi 4, idzie 8, szczek 6 (głowa * 2 + czy szczeka), kloca 4 (głowy się kłócą)
function L.cerb(rot, an, f)
	local o, BR = R.model(rot, 1.85), PAL.i1bru
	local BAR = { { PAL.i1diac, DI, BOC }, { PAL.i1bruj, PAL.i1popj, PAL.i1bruc }, { GRJ, PAL.i1pop, GR } }
	local s, bob, gl, ot = 0, 0, -1, false
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] elseif an == "idzie" then s = sin(f / 8 * 2 * pi) bob = abs(s) * .8 elseif an == "szczek" then gl, ot = f // 2, f % 2 == 1 bob = ot and .6 or -.4 else bob = f % 2 * .5 end
	for q = -1, 1, 2 do for p = -1, 1, 2 do local k = s * q * p o:m(q * 2.7, p * 2.8 - k * 1.6, max(0, k) * 1.3, 2.4, 2.8, 3.4, BR) o:m(q * 2.7, p * 2.8 - k * 1.6 - .6, max(0, k) * 1.3, 2.7, 3, 1.2, ZA) end end
	local b = o:at(0, 0, (2.8 + bob) * .1)
	b:m(0, .3, 0, 7, 8.6, 4.8, BR) b:m(0, .3, .8, 7.8, 7.6, 3.2, BR) b:m(0, -.4, -.3, 4.8, 6, 1, PAL.i1bruj) b:m(0, 1, 4.6, 3, 5.6, .7, ZA) for i = 0, 2 do b:m(0, -1 + i * 2.2, 5, 1, 1.2, 1.4 - i * .3, ZA) end
	local t = b:at(0, .44, .4, sin(f * 1.6) * 24, 1, 36) t:m(0, 0, 0, 1.3, 1.3, 3.8, BR) t:m(0, 0, 3.6, 1.8, 1.8, 1.2, RO) -- ogon z żarem na końcu
	for i = 0, 2 do
		local q = i - 1
		local a, w, K = gl == i, an == "kloca", BAR[i + 1]
		local h = b:at(q * .36, -.36 - (i == 1 and .12 or 0), .34 + (i == 1 and .22 or 0), q * -26 + (w and ({ 34, sin(f * 1.6) * 30, -34 })[i + 1] or 0), 1, a and (ot and -14 or 12) or w and (f + i) % 2 * 10 - 4 or 0, q * 5)
		h:m(0, .6, -1.4, 3, 2.6, 2.6, BR) h:m(0, .7, -.4, 3.6, 3, .9, ({ CZ, ZL, PAL.i1duszj })[i + 1]) h:m(0, .1, .4, 1.1, .5, 1, ZL) -- obroże, każda inna
		h:m(0, 0, 0, 4.6, 4, 3.8, K[1]) h:m(0, -2.4, .3, 2.6, 2, 1.6, K[2]) h:m(0, -3.4, 1.4, 1.2, .6, .8, INK)
		for p = -1, 1, 2 do local u = h:at(p * .19, .04, .32, 0, 1, 0, p * (i == 2 and 52 or 14)) u:m(0, 0, 0, 1.5, 1.4, 2.6, K[3]) u:m(0, -.6, .3, .7, .4, 1.4, RO) end
		if a and ot or w and (f + i) % 2 == 0 then h:m(0, -2.4, -1, 2.4, 2, 1.2, BOC) h:m(0, -2.6, -1.4, 1.4, 2, .6, RO) for p = -1, 1, 2 do h:m(p * .8, -3.2, -.2, .5, .4, .7, PAP) end elseif i == 2 then h:m(.5, -3, -.7, .9, .8, 1.3, RO) end
		-- lewa wściekła, środkowa zaspana, prawa wesoła
		for p = -1, 1, 2 do if i == 1 and not a and not w then h:m(p * 1.2, -2.1, 2.1, 1.4, .4, .5, PL) else oko(h, p * 1.2, -2.1, 1.7, 1.4, 1.5, PL) end if i == 0 or w then h:at(p * .12, -.23, .33, 0, 1, 0, p * -22):m(0, 0, 0, 1.8, .4, .6, INK) end end
	end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- świeca na nóżkach. an: stoi 4, idzie 8, klania 3, ciemny 8 (bez płomienia, dymi), zapala 2
function L.swiec(rot, an, f)
	local o = R.model(rot, 1.5)
	local s, bob, prze, pal = 0, 0, 2, true
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] elseif an == "idzie" or an == "ciemny" then local a = f / 8 * 2 * pi s = sin(a) bob = abs(cos(a)) * 1.2 prze = 8 pal = an == "idzie" elseif an == "klania" then prze = ({ -16, 44, 60 })[f + 1] pal = f == 0 else bob = f * 1.4 prze = -6 end
	for q = -1, 1, 2 do o:m(q * 1.7, -s * q * 2 - .4, max(0, s * q) * 1.5, 2.2, 3.2, 1.3, ZLC) o:m(q * 1.7, -s * q, 1.2 + max(0, s * q), 1.1, 1.1, 1.8, DR) end
	local b = o:at(0, 0, (2.6 + bob) * .1, 0, 1, prze * .5)
	-- mosiężna podstawka jak spódniczka, z uchem
	kr(b, 0, 0, 0, 10.4, 1, ZLC) kr(b, 0, 0, .9, 9.2, .8, ZL) b:m(5.6, .4, .4, 2.4, 1, .8, ZL) b:m(6.4, .4, 1, .9, 1, 1.8, ZL)
	kr(b, 0, 0, 1.6, 6.4, 4.4, WO)
	local g = b:at(0, 0, .58, 0, 1, prze * .7) kr(g, 0, 0, 0, 6.2, 5.6, WO) kr(g, 0, 0, 5.2, 6.8, .9, WOC)
	for i, q in { { -2.6, -1.6, 3.4 }, { 2.7, -1.4, 2.4 }, { -.4, 3, 4 }, { 2, 2, 2.8 }, { -3, .8, 2 } } do g:m(q[1], q[2], 5.4 - q[3], 1.2, 1.2, q[3] + .4, i % 2 == 0 and WO or WOC) end
	-- zgorzkniała mina i kapiący nos
	for q = -1, 1, 2 do oko(g, q * 1.4, -3, 2.3, 1.6, 1.8, PAP) g:at(q * .14, -.32, .44, 0, 1, 0, q * (pal and -14 or 16)):m(0, 0, 0, 2.2, .5, .7, INK) end g:m(0, -3.3, 1.2, 1, .9, 1.6, WOC) g:m(0, -3.1, .2, pal and 1.8 or 1, .4, pal and .5 or 1, INK)
	for q = -1, 1, 2 do local r = b:at(q * .33, -.04, .72, 0, 1, an == "klania" and -70 or an == "zapala" and -140 or s * q * 30 - 14, -q * 24) r:m(0, 0, -3.4, 1.3, 1.3, 3.8, WO) r:m(0, 0, -4.2, 1.7, 1.7, 1.2, WOC) end
	g:m(0, 0, 6, .7, .7, 1.4, INK)
	if pal then plomyk(g, 0, 0, 6.8, an == "zapala" and 1.8 or an == "klania" and 1.5 or 1.15, f) else for i = 0, 2 do g:m(sin(i * 1.4 + f * .8) * .9, 0, 7.6 + i * 1.9, 1.3 + i * .4, 1.3, 1.3, PAL.i1popj) end end
	return R.duszek(o, { prog = .5 })
end
-- gniazdo: automat z numerkami. f = 0..3 bilet wychodzi z paszczy coraz dalej, z = 1 cały, 2 rozbity
function L.auto(f, z)
	local o = R.model(45, 1.7)
	kr(o, 0, 0, 0, 16, 1.4, PAL.i1bruc) for q = -1, 1, 2 do o:m(q * 4, -2.6, 1.2, 3, 3.4, 1.4, GR) o:m(q * 4, 2.6, 1.2, 3, 3.4, 1.4, GR) end
	local b = o:at(0, 0, .24, 0, 1, z == 2 and -4 or 0, z == 2 and 5 or f % 2 * 2 - 1)
	b:m(0, 0, 0, 10.4, 8.4, 11.4, CZ) b:m(0, 0, 0, 11, 9, 1.4, BO) b:m(0, 0, 10.6, 11.2, 9.2, 1.6, BO) b:m(0, .4, 12, 8.6, 6.6, 1.6, CZ) for q = -1, 1, 2 do b:m(q * 3.2, .6, 13.4, 2.8, 2.4, 2, CZ) b:m(q * 3.2, .6, 15.2, 1.5, 1.6, 1.2, CZ) b:m(q * 3.2, -.7, 13.6, 1.3, .4, 1.5, RO) b:m(q * 5.3, 0, 3, .6, 5.4, 5.6, BO) end
	-- wyświetlacz z oczami, dziewiątki na liczniku
	b:m(0, -4.3, 6.4, 8.8, .6, 3.6, GR) for q = -1, 1, 2 do if z == 1 then b:m(q * 2.2, -4.7, 7, 2.6, .4, 2.4, PL) b:m(q * 2.2, -4.9, 7 + (f > 1 and .2 or .9), 1.2, .4, 1.4, CZ) else b:at(q * .22, -.47, .82, 0, 1, 0, 45):m(0, 0, -1.3, .7, .4, 2.6, PL) b:at(q * .22, -.48, .82, 0, 1, 0, -45):m(0, 0, -1.3, .7, .4, 2.6, PL) end b:at(q * .22, -.49, .98, 0, 1, 0, q * -16):m(0, 0, 0, 3.2, .5, .8, INK) end
	-- paszcza z biletem
	b:m(0, -4.4, 1.8, 7, .8, 3, INK) for i = -2, 2 do b:m(i * 1.4, -4.8, 4, .7, .5, .9, PAP) end
	for i = 0, f do b:m(0, -4.6 - i * 1.5, 2.6 - i * i * .16, 4.6, 1.7, .5, i % 2 == 0 and PAP or WO) end if f > 1 then b:m(0, -4.7 - f * 1.5, 2.9 - f * f * .16, 2, .8, .3, CZ) end
	b:m(4.3, -4.5, 4.2, 1.2, .8, 1.2, f % 2 == 0 and PL or RO)
	if z == 2 then for i = 0, 3 do b:m(-3.4 + i % 2 * .6, -.4, 13.4 + i * 1, 2 - i % 2 * .6, 2, .7, PAL.i1marc) end b:m(2, -4.8, 9.6, 2.6, .4, .6, INK) b:m(3, -4.8, 8.8, .6, .4, 1.4, INK) end
	for i, q in { { -7.4, -3 }, { 6.8, -5 }, { -5, -7 }, { 7.6, 3 } } do o:at(q[1] * .1, q[2] * .1, .14, i * 40):m(0, 0, 0, 2.6, 1.6, .3, PAP) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- bilet, który tnie: 0-7 trzepocze jak ćma, 8-10 złożony w strzałkę
function L.bilet(rot, f)
	local o = R.model(rot, 1.3)
	if f > 7 then local b = o:at(0, 0, .7, 0, 1, 0, f * 30) for i = 0, 5 do b:m(0, -4 + i * 1.5, -.2, .8 + i * 1.1, 1.6, .7, i % 2 == 0 and PAP or WO) end b:m(0, 2.6, .4, .8, 4.4, 1.6, CZ) for q = -1, 1, 2 do b:m(q * .9, -1.6, .4, .8, .9, .7, INK) end return R.duszek(o, { prog = .4 }) end
	local a = sin(f / 8 * 2 * pi) local b = o:at(0, 0, .8 + a * .1, 0, 1, 14)
	b:m(0, 0, -2.4, 1.4, 1, 6, WO)
	for q = -1, 1, 2 do local s = b:at(0, 0, 0, q * a * 46) s:m(q * 2.4, 0, -2.4, 3.8, .7, 6, PAP) s:m(q * 4.4, 0, -1.6, .6, .7, 1, PAP) s:m(q * 4.4, 0, .4, .6, .7, 1, PAP) s:m(q * 4.4, 0, 2.2, .6, .7, 1, PAP) s:m(q * 2.2, -.4, 1, 2, .4, 2, PL) s:m(q * 2, -.6, 1.2, 1, .4, 1.4, INK) s:at(q * .22, -.06, .3, 0, 1, 0, q * 20):m(0, 0, 0, 2.4, .4, .6, CZ) s:m(q * 2.4, -.4, -1.6, 2.6, .3, .6, CZ) end
	b:m(0, -.6, -.6, 1.4, .5, 1, INK)
	return R.duszek(o, { prog = .4 })
end
function L.POC.i1ognik(f) local o = R.model(45, 1.3) plomyk(o:at(0, 0, .1), 0, 0, 0, 1.5 + f % 2 * .2, f) return R.duszek(o, { prog = .4 }) end

-- adwokat diabła: gładko uczesany, teczka pełna paragrafów. an: stoi 4, idzie 8, sprzeciw 3 (wyciąga palec), tasma 2 (rzuca rolkę)
function L.adw(rot, an, f)
	local o = R.model(rot, 1.6)
	local s, bob, chyl, pr, le = 0, 0, 3, { -10, 14, -20 }, { -8, 14, -10 }
	if an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] pr = { -96 + f % 2 * 14, 6, -40 } elseif an == "idzie" then local a = f / 8 * 2 * pi s = sin(a) bob = abs(cos(a)) * 1.2 chyl = 8 pr = { s * 34, 12, -20 }
	elseif an == "sprzeciw" then pr = ({ { -150, 20, -40 }, { -94, 0, 0 }, { -84, 0, 0 } })[f + 1] chyl = ({ -12, 18, 12 })[f + 1] else pr = f == 0 and { 30, 24, -30 } or { -100, 0, 0 } chyl = f == 0 and -8 or 20 end
	for q = -1, 1, 2 do local k = -s * q * 2.2 o:m(q * 1.7, k - .4, max(0, s * q) * 1.7, 2.3, 3.4, 1.4, INK) o:m(q * 1.7, k * .5, 1.2 + max(0, s * q), 1.9, 2, 2.8, SP) end
	local b = o:at(0, 0, (3.6 + bob) * .1, 0, 1, chyl)
	b:m(0, 0, 0, 5.8, 4.2, 5.4, SP) b:m(0, 0, 4.6, 6.6, 4.4, 1.4, SP) b:m(0, -2.3, .8, 2, .5, 5, WO) for q = -1, 1, 2 do b:at(q * .16, -.24, .1, 0, 1, 0, q * 10):m(0, 0, 0, 1.3, .5, 5, ZA) end b:m(0, -2.6, 1.6, 1, .4, 3.6, CZ) b:m(0, -2.6, 5, 1.5, .5, 1, CZ) b:m(1.9, -2.6, 4, 1, .3, .9, PAP)
	local t = b:at(0, .2, .1, 0, 1, -36 - s * 8) t:m(0, 1, 0, .9, 1, 4.6, DIC) t:m(0, 1, 4.4, 2.6, 1, 1.2, DIC) t:m(0, 1, 5.4, 1.4, 1, 1, DIC)
	local function reka(q, r) local a = b:at(q * .35, 0, .52, 0, 1, r[1], -q * r[2]) a:m(0, 0, -2.6, 2, 2, 3, SP) local e = a:at(0, 0, -.24, 0, 1, r[3]) e:m(0, 0, -2, 1.8, 1.8, 2.2, SP) e:m(0, 0, -2.3, 2, 2, .7, WO) e:m(0, 0, -3.8, 1.9, 1.9, 1.7, DI) return e end
	local P, Q = reka(-1, pr), reka(1, le)
	if an == "sprzeciw" then P:m(0, -.2, -5.6, .9, .9, 2, DI) elseif an == "tasma" and f == 0 then local c = P:at(0, 0, -.5) kr(c, 0, 0, -2, 4.4, 1.8, CZ) kr(c, 0, 0, -.4, 1.6, .4, BOC) end
	-- teczka
	local c = Q:at(0, 0, -.4) c:m(0, 0, -5.4, 2, 6.4, 4.4, BO) c:m(0, 0, -5.4, 2.2, 6.6, 1, BOC) c:m(0, 0, -1.2, 1, 2.2, .8, INK) c:m(-1.1, 0, -2.6, .4, 1.4, 1.2, ZL) c:m(.2, -2, -1.1, 1.4, 1, 1, PAP)
	local h = b:at(0, -.05, .58, 0, 1, an == "sprzeciw" and -6 or 0)
	h:m(0, 0, 0, 6.8, 5.6, 5, DI) h:m(0, 0, .8, 7.4, 5, 3.2, DI) h:m(0, -2.7, .4, 3.4, .8, 1.5, RO)
	h:m(0, .3, 4.6, 7, 5.6, 1.4, INK) h:m(-1.6, -2.4, 4, 3.4, .8, 1.2, INK) h:m(2, -2.4, 4.4, 2.4, .6, .8, INK) h:m(0, 2.8, 1.6, 6.8, .7, 3.4, INK) -- fryzura z przedziałkiem
	for q = -1, 1, 2 do h:at(q * .3, 0, .5, 0, 1, 0, q * 26):m(0, 0, 0, 2.2, 1.6, 2.8, DI) local r = h:at(q * .15, -.12, .56, 0, 1, -8, q * 14) r:m(0, 0, 0, 1.3, 1.3, 1.6, WO) r:m(q * .3, 0, 1.4, .8, .8, 1.2, WOC) oko(h, q * 1.7, -2.9, 1.9, 1.9, 1.7, PAP) for i = -1, 1, 2 do h:m(q * 1.7 + i * 1.1, -3.3, 1.8, .4, .4, 2, ZL) h:m(q * 1.7, -3.3, 2.7 + i * 1, 2.4, .4, .4, ZL) end h:at(q * .17, -.32, .42, 0, 1, 0, q * (an == "sprzeciw" and -22 or -6)):m(0, 0, 0, 2.4, .5, .7, INK) end h:m(0, -3.3, 2.7, 1, .4, .4, ZL)
	h:m(0, -3.1, .9, .9, .4, .5, INK) if an == "sprzeciw" and f > 0 then h:m(0, -3.1, -.8, 2.6, .5, 1.7, INK) h:m(0, -3.3, -.8, 1.4, .4, .7, CZ) else h:m(.4, -3.1, .1, 1.8, .5, .5, INK) end
	return R.duszek(o, { prog = .45 })
end
-- rolka czerwonej taśmy toczy się po ziemi
function L.POC.i1rolka(f) local o = R.model(45, 1.5) local b = o:at(0, 0, .42, 0, 1, f * 45) for _, q in { { 6.4, 3.2 }, { 3.2, 6.4 }, { 5.2, 5.2 } } do b:m(0, 0, -q[2] / 2, 2.4, q[1], q[2], CZ) b:m(0, 0, -q[2] * .25, 2.7, q[1] * .5, q[2] * .5, f % 2 == 0 and BO or BOC) end return R.duszek(o, { prog = .4 }) end

-- ---------- lista (opis pól w Bestiach) ----------
L.T = {
	i1diab = { n = "LINE CUTTER", hp = 118, exp = 64, zl = { 30, 47 }, r = .8, wys = 2.5, pas = 3.5, prog = 8, hoj = 1, od = 21, go = 40, re = .25, glos = { "g_smiechK", .5, 1.3 }, odr = .7, kol = { DI, RO, CZ, PAL.i1popj } },
	i1waliz = { n = "EXCESS BAGGAGE", hp = 150, exp = 82, zl = { 38, 59 }, r = .85, wys = 2.9, pas = 3.9, prog = 9, hoj = 1, od = 23, go = 40, re = .35, glos = { "g_upior", .4, 1.4 }, odr = .5, zyw = 15, kol = { DU, DUC, SZC, BO } },
	i1cerb = { n = "THREE'S A CROWD", hp = 390, exp = 134, zl = { 60, 92 }, r = 1.25, wys = 2.9, pas = 4.1, prog = 13, hoj = 2, od = 21, go = 40, re = .4, glos = { "g_p5skom", .6, .7 }, odr = .1, panc = 20, zyw = 15, dud = true, kol = { ZA, SP, RO, ZL } },
	i1swiec = { n = "WICKED WAX", hp = 165, exp = 92, zl = { 42, 65 }, r = .8, wys = 2.9, pas = 4, prog = 9, hoj = 1, od = 23, go = 40, re = .35, glos = { "ogien", .4, 1.4 }, odr = .5, zyw = 25, kol = { WO, WOC, PL, RO } },
	i1auto = { n = "TAKE A NUMBER", hp = 600, exp = 172, zl = { 80, 124 }, r = 1.4, wys = 3.2, pas = 4.5, prog = 99, hoj = 2, od = 19, go = 21, re = 0, odr = 0, stoi = true, dud = true, rodzi = "i1bilet", kon = "OUT OF ORDER", kol = { CZ, BO, PAP, GR } },
	i1adw = { n = "DEVIL'S ADVOCATE", hp = 180, exp = 104, zl = { 46, 72 }, r = .8, wys = 2.8, pas = 3.8, prog = 9, hoj = 1, od = 23, go = 40, re = .35, glos = { "g_smiechM", .4, 1.5 }, odr = .5, kol = { SP, DI, CZ, PAP } },
	i1bilet = { n = "PAPERCUT", hp = 38, exp = 13, zl = { 5, 11 }, r = .55, wys = 1.5, pas = 2.2, prog = 5, hoj = 0, od = 24, go = 42, re = .1, glos = { "papier", .4, 1.6 }, kol = { PAP, WO, CZ } },
}
L.KTO = {
	r = "i1diab i1diab i1diab", p = "i1waliz i1waliz", b = "i1cerb i1diab i1diab", o = "i1swiec i1diab i1diab", s = "i1swiec i1waliz", e = "i1cerb i1swiec", f = "i1diab i1waliz i1swiec", g = "i1cerb i1waliz", y = "i1adw i1diab i1diab", N = "i1auto",
}
L.STANY = { "i1tupie", "i1znika", "i1kluje", "i1zamach", "i1bez", "i1szczek", "i1kloca", "i1klania", "i1ciemny", "i1zapala", "i1sklad", "i1tnie", "i1papier", "i1czyta", "i1sprzeciw", "i1tasma" }

-- ---------- ruch: N = narzędzia z Bestii ----------
local RU = L.RU
local widz, G_, Be_ = nil, nil, nil -- kotek tego gracza i narzędzia dla haków
local POP = { PAL.i1popj, PAL.i1pop, PAL.i1popc }
local ISK = { PL, RO, CZ }
L.POP, L.ISK = POP, ISK
function L.start(N)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij
	G_, Be_, widz = G, Be, N.kot
	local cRO, cWO, cPA = O.c(RO), O.c(WO), O.c(PAP)
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	local function odpocznij(w, dt, o) w.odp = max(0, (w.odp or o or 0) - dt) return w.odp <= 0 end
	local function widac(x, y) return require(script.Parent.Kampania).widziane(x, y) end

	-- chochlik: tupie z niecierpliwości, znika w popiele i wychodzi z drugiej strony kotka, już z widłami; po dwóch pchnięciach łapie oddech
	function RU.i1diab(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i1tupie" then
			obrot(w, G.cel(w, dx, dy), 400 * dt)
			if w.t > .5 then stan(w, "i1znika") w.pod = true sypnij(w.x, w.y, .9, 12, POP, 5) G.dzwiek("g_pop", .7, 1.1) end
		elseif st == "i1znika" then
			w.kx, w.ky = 0, 0
			if w.kro == 0 and w.t > .22 then
				w.kro = 1 local kx, ky = w.x + dx, w.y + dy
				local a = math.atan2(dy, dx) -- za plecami kotka, a gdy tam ciasno, to z boku
				for _, q in { 0, .9, -.9, 1.8, -1.8, pi } do local X, Y = kx + cos(a + q) * 2.9, ky + sin(a + q) * 2.9 if not G.zajete(X, Y) and widac(X, Y) then w.x, w.y = X, Y break end end
				w.z = 0 Be.strefa(w.x, w.y, 1.1, .3, 0, w, nil, cPA)
			end
			if w.t > .5 then w.pod = nil stan(w, "i1kluje") w.ile = 2 w.nowy = true sypnij(w.x, w.y, .9, 10, POP, 5) end
		elseif st == "i1kluje" then
			if w.nowy then w.nowy = nil w.rot = G.cel(w, dx, dy) end
			if w.t < .14 then obrot(w, G.cel(w, dx, dy), 500 * dt) elseif w.kro == 0 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 4.4, .75, .36, sila(w, 13, 18), w, function() G.dzwiek("rzut", .6, 1.4) end, { od = .3 }) end
			if w.t > .5 and w.t < .62 then local x, y = G.kier(w.rot) G.rusz(w, x * 10 * dt, y * 10 * dt) end
			if w.t > .82 then w.ile = (w.ile or 1) - 1 if w.ile > 0 then stan(w, "i1kluje") else stan(w, "stoi") w.odp = los(1.4, 2.2) end end
		elseif gon then
			local got = odpocznij(w, dt, .4) obrot(w, G.cel(w, dx, dy), 400 * dt)
			if got and d < 8 then stan(w, "i1tupie") G.dzwiek("g_smiechK", .6, 1.5) return end
			if d > 3.4 then w.stan = "idzie" gonKota(w, dx, dy, 6, dt) elseif d < 2.4 then w.stan = "idzie" gonKota(w, -dx, -dy, 4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	-- duch z walizką: rzuca nią łukiem, a ona zostaje i czeka z otwartą paszczą; póki jej nie odzyska, tylko lata dookoła
	function RU.i1waliz(w, dt, dx, dy, d, gon)
		w.t += dt w.z += (.25 + sin(G.czas() * 2.2 + w.dx) * .15 - w.z) * min(1, dt * 5)
		local st = w.stan
		if st == "i1zamach" then
			obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.kro == 0 and w.t > .5 then
				w.kro = 1 local X, Y = G.za(w, .45) if G.zajete(X, Y) then X, Y = w.x + dx, w.y + dy end
				w.bx, w.by, w.bt_ = X, Y, G.czas() + .75 w.pasz = nil
				table.insert(N.poc, { typ = "i1kufer", x = w.x, y = w.y, z = 2.4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .75, fr = function(p) return 4 + floor(p.t * 12) % 4 end })
				Be.strefa(X, Y, 1.7, .75, sila(w, 16, 22), w, function(a, b)
					sypnij(a, b, 1.2, 10, POP, 5) G.dzwiek("karton", .9, .7) G.wstrzas(1.5) if w.hp <= 0 then return end
					w.kuf = { typ = "i1kufer", x = X, y = Y, z = 0, t = 0, dl = 6, stoi = true, kto = w, fr = function(p) return w.pasz and (p.t < w.pasz and 1 or 3) or floor(p.t * 3) % 5 == 4 and 1 or 0 end } table.insert(N.poc, w.kuf)
				end)
				G.dzwiek("rzut", .8, .7)
			end
			if w.t > .9 then stan(w, "i1bez") end
		elseif st == "i1bez" then
			-- walizka kłapie, gdy kotek przejdzie obok; potem duch musi po nią wrócić
			local k = w.kuf
			if k and not w.pasz and (w.x + dx - w.bx) ^ 2 + (w.y + dy - w.by) ^ 2 < 6.2 and k.t > .5 then w.pasz = k.t + .5 Be.strefa(w.bx, w.by, 2.1, .5, sila(w, 18, 24), w, function(a, b) G.dzwiek("g_p5klap", .8, 1.3) sypnij(a, b, 1.3, 12, { SZC, CZ, PAP }, 6) end, cRO) end
			if w.t > (w.pasz and 1 or 3.6) and k and (not w.pasz or k.t > w.pasz + .5) then
				local ax, ay = w.bx - w.x, w.by - w.y obrot(w, G.kat(ax, ay), 500 * dt) idz(w, ax, ay, 6.4, dt)
				if ax * ax + ay * ay < 1.4 or w.t > 6 then k.dl = 0 w.kuf, w.pasz = nil, nil stan(w, "stoi") w.odp = los(1, 1.8) G.dzwiek("kartonz", .6, 1.2) end
			else obrot(w, G.cel(w, dx, dy), 300 * dt) if d < 6 then gonKota(w, -dx, -dy, 4.4, dt) end if not k and w.t > 2 then stan(w, "stoi") end end
		elseif gon then
			local got = odpocznij(w, dt, .6) obrot(w, G.cel(w, dx, dy), 340 * dt)
			if got and d < 11 then stan(w, "i1zamach") return end
			local q = sin(G.czas() * 1.1 + w.dx * 3) w.stan = "idzie"
			if d > 8.5 then gonKota(w, dx, dy, 5.4, dt) elseif d < 5 then gonKota(w, -dx, -dy, 4.8, dt) else gonKota(w, -dy * q, dx * q, 3, dt) end
		else return true end
	end
	-- trzy głowy szczekają po kolei, każda w swoją stronę; potem długo ustalają, czyj był pomysł
	function RU.i1cerb(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i1szczek" then
			local tem = .5
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 200 * dt) end
			if w.kro < 3 and w.t > .3 + w.kro * tem then
				local i = (w.kto + w.kro * w.str) % 3 w.gl_, w.szT = i, w.t w.kro += 1
				Be.stozek(w.x, w.y, w.rot + (i - 1) * -40, 21, 7.4, .62, sila(w, 20, 26), w, function(X, Y) w.szB = w.t local a, b = G.kier(w.rot + (i - 1) * -40) sypnij(X + a * 4, Y + b * 4, 2, 9, ISK, 7) G.dzwiek("g_p5kap", .7, ({ .8, .6, 1.2 })[i + 1]) G.wstrzas(1.6) end, { od = .8, ef = i == 1 and "ogien" or nil })
			end
			if w.t > .3 + 3 * tem + .5 then stan(w, "i1kloca") G.dzwiek("g_p5skom", .9, .9) end
		elseif st == "i1kloca" then if w.t > 1.7 then stan(w, "stoi") w.odp = los(.7, 1.3) end
		elseif gon then
			local got, r = odpocznij(w, dt, .4), obrot(w, G.cel(w, dx, dy), 190 * dt)
			if got and d < 6 and abs(r) < 40 then stan(w, "i1szczek") w.kto, w.str = floor(los(0, 2.99)), los(0, 1) < .5 and 1 or 2 w.gl_, w.szB = w.kto, nil return end
			if d > 3 then w.stan = "idzie" gonKota(w, dx, dy, 4.6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- świeca: kłania się i strzepuje płomień; zanim zapali się na nowo, ucieka i chlapie woskiem
	function RU.i1swiec(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i1klania" then
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.kro == 0 and w.t > .45 then
				w.kro = 1 local X, Y = G.za(w, .5) if G.wysokie(X, Y) then X, Y = w.x + dx, w.y + dy end
				table.insert(N.poc, { typ = "i1ognik", x = w.x, y = w.y, z = 2.2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .8 }) G.dzwiek("ogien", .7, 1.3)
				Be.strefa(X, Y, 1.9, .8, sila(w, 17, 23), w, function(a, b) sypnij(a, b, 1.4, 14, ISK, 6) G.dzwiek("wybuch", .45, 1.6) Be.kaluza(a, b, 1.6, 2.6, { dmg = sila(w, 4, 6), ef = "ogien", kolor = cRO }) end, nil, "ogien")
			end
			if w.t > .85 then stan(w, "i1ciemny") w.wo = .2 end
		elseif st == "i1ciemny" then
			w.wo -= dt local a = sin(G.czas() * 2 + w.dy) * .8
			w.rot = G.kat(-dx, -dy) if d < 11 then gonKota(w, -dx - dy * a, -dy + dx * a, 5.6, dt) end
			if w.wo < 0 then w.wo = .55 Be.kaluza(w.x, w.y, 1.15, 3, { dmg = sila(w, 1, 2), ef = "lep", kolor = cWO }) G.dzwiek("g_slina", .3, 1.3) end
			if w.t > 2.5 then stan(w, "i1zapala") end
		elseif st == "i1zapala" then
			if w.kro == 0 then w.kro = 1 Be.strefa(w.x, w.y, 2.5, .6, sila(w, 13, 18), w, function(a, b) sypnij(a, b, 1.8, 16, ISK, 7) G.dzwiek("ogien", .8, 1) end, cRO, "ogien") end
			if w.t > .9 then stan(w, "stoi") w.odp = los(.9, 1.5) end
		elseif gon then
			local got = odpocznij(w, dt, .5) obrot(w, G.cel(w, dx, dy), 360 * dt)
			if got and d < 11.5 then stan(w, "i1klania") return end
			if d > 8.5 then w.stan = "idzie" gonKota(w, dx, dy, 5.2, dt) elseif d < 4 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.6, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	RU.i1auto = N.gniazdo
	-- adwokat diabła: SPRZECIW leci falą przed nim, a rolka czerwonej taśmy zostawia za sobą lepką papierologię
	function RU.i1adw(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "i1sprzeciw" then
			if w.t < .35 then obrot(w, G.cel(w, dx, dy), 400 * dt) end
			if w.kro == 0 and w.t > .1 then w.kro = 1 G.dzwiek("g_smiechM", .7, 1.5) end
			if w.kro == 1 and w.t > .35 then w.kro = 2 w.rot = G.cel(w, dx, dy) local r = w.rot Be.stozek(w.x, w.y, r, 26, 4, .42, sila(w, 14, 19), w, function(X, Y) G.dzwiek("grom", .5, 1.6) G.wstrzas(2) Be.fala(X, Y, 3, 11, 11, sila(w, 12, 16), w, { rot = r, luk = 26, kolor = cPA }) end, { kolor = cPA }) end
			if w.t > 1.3 then stan(w, "stoi") w.odp = los(1, 1.7) end
		elseif w.stan == "i1tasma" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 500 * dt) end
			if w.kro == 0 and w.t > .3 then
				w.kro = 1 w.rot = G.cel(w, dx, dy) local r = w.rot local u, v = G.kier(r) local X, Y = w.x, w.y
				Be.pas(X, Y, r, 10, .8, .45, 0, w, function()
					G.dzwiek("g_turla", .7, 1.4) table.insert(Be.poc, { typ = "i1rolka", x = X + u, y = Y + v, z = 0, vx = u * 14, vy = v * 14, t = 0, dl = .72, dmg = sila(w, 13, 17), kto = w, r = .9, fr = function(p) return floor(p.t * 20) % 8 end })
					for i = 1, 4 do local x, y = X + u * (i * 2.4 - .4), Y + v * (i * 2.4 - .4) if not G.zajete(x, y) then Be.kaluza(x, y, 1, 2.4, { dmg = sila(w, 5, 7), ef = "lep", kolor = O.c(CZ) }) end end
				end, { od = .5, kolor = O.c(CZ) })
			end
			if w.t > 1.2 then stan(w, "stoi") w.odp = los(.9, 1.5) end
		elseif gon then
			local got = odpocznij(w, dt, .3) obrot(w, G.cel(w, dx, dy), 400 * dt)
			if got and d < 9 then w.co_ = not w.co_ stan(w, w.co_ and "i1sprzeciw" or "i1tasma") return end
			if d > 6.4 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) elseif d < 3.6 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.6, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	-- bilet: trzepocze zakosami, składa się w strzałkę i przecina na wylot
	function RU.i1bilet(w, dt, dx, dy, d, gon)
		w.t += dt w.z += (.5 + sin(G.czas() * 5 + w.dx * 3) * .3 - w.z) * min(1, dt * 6)
		if w.stan == "i1sklad" then
			obrot(w, G.cel(w, dx, dy), (w.t < .2 and 700 or 0) * dt)
			if w.kro == 0 and w.t > .2 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 6.4, .55, .3, sila(w, 8, 12), w, nil, { od = .2 }) end
			if w.t > .5 then stan(w, "i1tnie") w.sx, w.sy = G.kier(w.rot) G.dzwiek("rzut", .5, 1.8) end
		elseif w.stan == "i1tnie" then G.rusz(w, w.sx * 24 * dt, w.sy * 24 * dt) if w.t > .26 then stan(w, "stoi") w.odp = los(1, 1.8) end
		elseif gon then
			local got = odpocznij(w, dt, .3)
			if got and d < 5 then stan(w, "i1sklad") return end
			obrot(w, G.cel(w, dx, dy), 400 * dt) w.stan = "idzie" local a = sin(G.czas() * 4 + w.dx * 5) * 1.1 gonKota(w, dx - dy * a, dy + dx * a, 6, dt)
		else return true end
	end
	Bo.start(N, RU)
end

-- ---------- rysowanie ----------
function L.rysuj(w, duszek, czas, r)
	local ty, st = w.typ, w.stan
	if Bo.T[ty] then return Bo.rysuj(w, duszek, czas, r) end
	local stoi, bieg = floor(czas * 5 + w.faza) % 4, floor(w.faza) % 8
	local an, f = "stoi", stoi
	if st == "idzie" then an, f = "idzie", bieg end
	if ty == "i1diab" then
		if st == "i1tupie" then an, f = "tupie", floor(w.t * 14) % 2 elseif st == "i1znika" then an, f = "znika", w.t < .22 and min(3, floor(w.t / .055)) or max(0, 3 - floor((w.t - .22) / .07)) elseif st == "i1kluje" then an, f = "kluje", w.t < .3 and 0 or w.t < .5 and 1 or w.t < .64 and 2 or 3 end
		return duszek(`i1diab{an}{r}{f}`, L.diab, r * 22.5, an, f)
	elseif ty == "i1waliz" then
		f = floor(czas * 7 + w.faza) % 8 an = "leci" if st == "i1zamach" then an, f = "zamach", w.t < .46 and 0 or 1 elseif st == "i1bez" then an = "bez" end
		return duszek(`i1waliz{an}{r}{f}`, L.waliz, r * 22.5, an, f)
	elseif ty == "i1cerb" then
		if st == "i1szczek" then an, f = "szczek", (w.gl_ or 0) * 2 + (w.szB and w.t - w.szB < .3 and 1 or 0) elseif st == "i1kloca" or st == "oglusz" then an, f = "kloca", floor(czas * 6) % 4 end
		return duszek(`i1cerb{an}{r}{f}`, L.cerb, r * 22.5, an, f)
	elseif ty == "i1swiec" then
		if st == "i1klania" then an, f = "klania", w.t < .4 and 0 or w.t < .52 and 1 or 2 elseif st == "i1ciemny" then an, f = "ciemny", bieg elseif st == "i1zapala" then an, f = w.t < .55 and "ciemny" or "zapala", w.t < .55 and 0 or floor(czas * 10) % 2 end
		return duszek(`i1swiec{an}{r}{f}`, L.swiec, r * 22.5, an, f)
	elseif ty == "i1auto" then
		local z = w.hp < w.mhp * .5 and 2 or 1 f = max(0, floor(min(3.9, w.t / (w.co or 2.4) * 4))) return duszek(`i1auto{f}{z}`, L.auto, f, z)
	elseif ty == "i1adw" then
		if st == "i1sprzeciw" then an, f = "sprzeciw", w.t < .7 and 0 or w.t < .95 and 1 or 2 elseif st == "i1tasma" then an, f = "tasma", w.t < .7 and 0 or 1 end
		return duszek(`i1adw{an}{r}{f}`, L.adw, r * 22.5, an, f)
	end
	f = (st == "i1sklad" or st == "i1tnie") and 8 + floor(czas * 14) % 3 or floor(czas * 14 + w.faza) % 8
	return duszek(`i1bilet{r}{f}`, L.bilet, r * 22.5, f)
end
-- co policzyć zawczasu; boss na końcu
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	local LI = {
		{ "i1diab", L.diab, { stoi = 4, idzie = 8, tupie = 2, znika = 4, kluje = 4 } }, { "i1waliz", L.waliz, { leci = 8, zamach = 2, bez = 8 } }, { "i1swiec", L.swiec, { stoi = 4, idzie = 8, klania = 3, ciemny = 8, zapala = 2 } }, { "i1cerb", L.cerb, { stoi = 4, idzie = 8, szczek = 6, kloca = 4 } },
	}
	if O.gdzie == "pie1" then Bo.zadania(d) table.insert(LI, { "i1adw", L.adw, { stoi = 4, idzie = 8, sprzeciw = 3, tasma = 2 } }) end
	for _, q in LI do for r = 0, 15 do for an, n in q[3] do for f = 0, n - 1 do d(`{q[1]}{an}{r}{f}`, q[2], r * 22.5, an, f) end end end end
	for r = 0, 15 do for f = 0, 10 do d(`i1bilet{r}{f}`, L.bilet, r * 22.5, f) end end
	for f = 0, 3 do d(`i1auto{f}1`, L.auto, f, 1) end
end
-- w powietrzu płatki popiołu, co któryś z iskrą
local function platek(f) local o = R.model(45, 1) if f < 4 then o:at(0, 0, .1, 0, 1, f * 40):m(0, 0, 0, 1.5 - f % 2 * .5, .5, 1, f % 2 == 0 and PAL.i1popj or PAL.i1pop) else o:m(0, 0, 0, .8, .8, .8 + f % 2 * .5, f % 2 == 0 and RO or PL) end return R.duszek(o, { prog = .95 }) end
function L.pyl(dodaj, duszek, czas)
	if not widz then return end
	local a0, b0 = floor(widz.x / 8 + .5), floor(widz.y / 8 + .5)
	for a = a0 - 1, a0 + 1 do for b = b0 - 1, b0 + 1 do
		local h = (a * 53 + b * 97) % 19 local t = czas * (.14 + h * .008) + h
		local f = h % 5 == 0 and 4 + floor(czas * 5 + h) % 2 or floor(czas * 2 + h) % 4
		dodaj(duszek("i1pyl" .. f, platek, f), { x = a * 8 + sin(t * 1.3) * 2.8 + h % 5 - 2, y = b * 8 + cos(t) * 2.4 + h % 3 }, h % 5 == 0 and .4 + (t * 1.4) % 4 or 4.6 - (t * 1.1) % 4.4)
	end end
end

-- ---------- rzeczy krainy, głosy, tło ----------
local Rz = require(script.Parent.Pie1c)
for _, k in { "krata", "RUP", "RUPKOL", "rupiec", "oltarz", "SCHOWKI" } do L[k] = Rz[k] end
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P3.MOWA, Rz.P3.KOT, Rz.P3.RADAK, Rz.MLOTEK
L.GLOSY = require(script.Parent.Pie1g)
-- ---------- sędzia ----------
for k, t in Bo.T do L.T[k] = t end
for k, f in Bo.POC do L.POC[k] = f end
L.SCENKI, L.SMIERC = Bo.SCENKI, Bo.SMIERC
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.krok, L.podloga, L.czysc = Bo.krok, Bo.podloga, Bo.czysc
function L.duszki(dodaj, duszek, czas) L.pyl(dodaj, duszek, czas) Bo.duszki(dodaj, duszek, czas) end
L.BOSS, L.WEJ = "i1sedzia", "his wig is asleep. please keep your voice down"
L.RADA = "He throws the weights where you stand. Drop all three on one side, then wait on the other."
return L
