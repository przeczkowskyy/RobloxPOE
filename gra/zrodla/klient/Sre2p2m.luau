--!native
--!optimize 2
-- QUASIMEOWDO: wygląd. Garbaty kot dzwonnik w wystrzępionym kapturze, z długimi łapami, jednym wielkim okiem i sercem dzwonu na sznurze; do tego dzwony. Walka jest w Sre2p2b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = { POC = {}, ILE = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO, ZLC = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc
local FU, FC, FJ, DY, DC, DJ, PE, PC, RJ = PAL.s2kot, PAL.s2kotc, PAL.s2kotj, PAL.s2dyw, PAL.s2dywc, PAL.s2dywj, PAL.s2perg, PAL.s2pergc, PAL.s2rozj
local BR, BB, BJ, ZE, ZJ, DE, DEC, DEJ = PAL.s2braz, PAL.s2brazc, PAL.s2brazj, PAL.s2zel, PAL.s2zelj, PAL.s2deska, PAL.s2deskac, PAL.s2deskaj
local kr, tar, kula = H.kr, H.tar, H.kula

-- dzwon: z = dół wieńca, k = wielkość, c = barwy, pek = pęknięcie, b = odchylenie serca
local function dzwon(o, z, k, c, pek, b)
	local A, C, J = c and c[1] or BR, c and c[2] or BB, c and c[3] or BJ
	kr(o, 0, 0, z, 14.6 * k, 1.6 * k, C) kr(o, 0, 0, z + 1.4 * k, 13 * k, 2 * k, A) kr(o, 0, 0, z + 3.2 * k, 11.2 * k, 3 * k, A) kr(o, 0, 0, z + 5.9 * k, 10 * k, 1 * k, J) kr(o, 0, 0, z + 6.7 * k, 9.4 * k, 3 * k, A) kr(o, 0, 0, z + 9.4 * k, 7.4 * k, 1.6 * k, A) kr(o, 0, 0, z + 10.8 * k, 4 * k, 1.2 * k, C)
	tar(o:at(0, 0, 0, 90), 0, 0, z + 12.8 * k, 3 * k, 1.4 * k, C) o:m(-3 * k, -4.6 * k, z + 3.4 * k, 1.4 * k, 1 * k, 5 * k, J)
	if b then o:m((b or 0) * 1.6 * k, 0, z - 1.6 * k, 2.6 * k, 2.6 * k, 2.4 * k, ZE) end
	if pek then for i = 0, 3 do o:m((2.6 + (i % 2) * 1.1) * k, -5.4 * k, z + (1.2 + i * 1.5) * k, .8 * k, 1.6 * k, 1.6 * k, INK) end end
end
M.dzwon = dzwon
-- serce dzwonu na sznurze: h = uchwyt, sznur na dl w dół
local function serce(h, dl) for i = 0, floor(dl / 1.6) do h:m(0, 0, -i * 1.6, .9, .9, 1.7, i % 2 == 0 and PC or PE) end kula(h, 0, 0, -dl - 5, 5.4, ZE, ZJ) h:m(0, 0, -dl - 6, 2, 2, 1.6, ZE) end

local POZ = {
	stoi = function(f) local b = ({ 0, .5, .9, .5 })[f + 1] return { bob = b, prze = 22, l = 0, lb = 14 + b * 2, p = -34, pb = 14, ser = 2 } end,
	idzie = function(f) local s = sin(f / 8 * 2 * pi) return { s = s * 1.2, bob = abs(cos(f / 8 * 2 * pi)) * 1.6, prze = 34, l = -20 + s * 34, lb = 10, p = -20 - s * 34, pb = 10, bok = s * 7 } end,
	-- 0 ciągnie sznur z góry, 1 szarpie w dół (DING), 2 odchyla się, 3 wypuszcza daleko (DONG), 4 kręci nad głową
	ser = function(f) return ({ { prze = -16, l = -170, lb = -8, p = -170, pb = -8, gl = -20, szn = true, s = .3 }, { prze = 34, l = -50, lb = -10, p = -50, pb = -10, s = -.6, usm = true, zly = true }, { prze = -26, sk = -30, l = -60, lb = 30, p = 40, pb = 20, s = .9, zly = true }, { prze = 30, sk = 26, l = 10, lb = 40, p = -96, pb = 0, s = -.9, usm = true, zly = true }, { prze = 0, l = -30, lb = 40, p = -176, pb = 20, usm = true, zly = true } })[f + 1] end,
	wola = function(f) return ({ { prze = -14, l = -174, lb = -6, p = -160, pb = -6, gl = -26, szn = true }, { prze = 26, l = -70, lb = -8, p = -96, pb = -8, gl = -10, szn = true, bob = -1.4, s = .6, zly = true }, { prze = -10, l = -150, lb = -6, p = -174, pb = -6, gl = -26, szn = true, usm = true } })[f + 1] end,
	wisi = function(f) local s = ({ -1, -.4, 1, .4 })[f + 1] return { wis = true, prze = s * 16, l = -176, lb = -10, p = -176, pb = -10, szn = true, s = s, usm = true, gl = -8 } end,
	tryka = function(f) return ({ { prze = -20, l = 30, lb = 30, p = 30, pb = 30, gl = -10, s = .7, zly = true }, { prze = 62, l = 60, lb = 24, p = 60, pb = 24, gl = 24, s = -.8, zly = true, mruz = true }, { prze = 24, l = -10, lb = 40, p = -10, pb = 40, gl = -4, iks = true } })[f + 1] end,
	lina = function(f) local s = sin(f / 4 * 2 * pi) return { s = s * 1.5, bob = abs(cos(f / 4 * 2 * pi)) * 2.2, prze = 40, l = -150, lb = -16, p = -160, pb = -20, jez = true, lin = true } end,
	gra = function(f) local s = ({ 1, 0, -1, 0 })[f + 1] return { prze = -4, bok = s * 8, l = -120 - s * 46, lb = 26, p = -120 + s * 46, pb = 26, szn = true, dwa = true, usm = true, gl = -10, s = s * .5 } end,
	ryczy = function(f) local b = f % 2 return { prze = -6, bob = b, gl = -20, l = -130, lb = 44 + b * 10, p = -130, pb = 44 + b * 10, usm = true, zly = true } end,
	oglusz = function(f) local s = f % 2 * 2 - 1 return { prze = 10, bok = s * 5, l = -150, lb = -24, p = -150, pb = -24, iks = true, fale = f, usm = true } end,
	dyszy = function(f) local b = f % 2 return { sie = true, prze = 10 + b * 6, gl = -12 + b * 6, l = 14, lb = 30, p = 14, pb = 30, jez = true, usm = true, pot = f } end,
}
-- an: stoi 4, idzie 8, ser 5, wola 3, wisi 4, tryka 3, lina 4, gra 4, ryczy 4, oglusz 4, dyszy 4
function M.dzwonnik(rot, an, f)
	local o = R.model(rot, 2.45) local p = POZ[an](f) local s, bob = p.s or 0, p.bob or 0 local b
	if p.sie then for q = -1, 1, 2 do o:m(q * 3.4, -5, 0, 3.8, 6.4, 3, DC) o:m(q * 3.6, -8.8, 0, 4, 2.6, 4.4, FU) end b = o:at(0, 0, .1, 0, 1, p.prze)
	elseif p.wis then b = o:at(0, 0, .55, 0, 1, p.prze) for q = -1, 1, 2 do local n = b:at(q * .3, 0, .06, 0, 1, -s * 30 + q * 12, q * 6) n:m(0, 0, -4.4, 3, 3, 5, DC) n:m(0, 0, -6.6, 2.6, 2.6, 2.6, FU) n:m(0, -1, -8, 3.6, 5, 1.8, FC) end
	else for q = -1, 1, 2 do local u, z = -s * q * 2.8, max(0, s * q) * 2 o:m(q * 3, u - 1.2, z, 4, 6.4, 1.8, FU) for i = -1, 1 do o:m(q * 3 + i * 1.2, u - 4.6, z, .9, .8, 1.2, PAP) end o:m(q * 3, u, z + 1.6, 2.8, 2.8, 2.6, DC) end b = o:at(0, 0, (3.4 + bob) * .1, p.sk or 0, 1, p.prze, p.bok or 0) end
	-- tunika w strzępach, sznur, garb
	for i = -3, 3 do b:m(i * 1.8, -4.8, -1.8 + (i * i) % 3 * .7, 1.7, .9, 3, i % 2 == 0 and DY or DC) b:m(i * 1.8, 4.8, -1.4 + (i * i) % 2 * .8, 1.7, .9, 3, i % 2 == 0 and DC or DY) end
	b:m(0, 0, 0, 12.6, 9.6, 5, DY) b:m(0, 0, 4.4, 13.6, 10, 5, DY) b:m(0, .4, 9, 12, 9, 2, DC) for i = 0, 2 do b:m(2.8, -5.1, 5.4 + i * 1.5, 2.6, .5, .6, DC) end b:m(-3, -5.2, 1.2, 3.4, .5, 3, DJ) for i = 0, 1 do b:m(-4.6 + i * 3.2, -5.4, 2.4, .8, .4, .8, PE) end
	kr(b, 0, 0, 3.4, 14.2, 1.3, PC) b:m(-4.6, -5.6, -.6, 1, .9, 4, PC) b:m(-4.6, -5.6, -1.6, 1.8, 1.4, 1.4, PE)
	kula(b, 2.6, 5, 4.4, 9.6, DY, DC) b:m(2.4, 9, 7.6, 3, 1, 2.6, DJ) for i = -1, 1 do b:m(2.4 + i, 9.6, 7.2 + (i + 1) * 1.2, .5, .5, .9, PE) end
	-- ogon
	if not p.sie then for i = 0, 6 do b:m(-2 - sin(i * .8 + (an == "stoi" and f * .5 or s)) * i * .5, 5.4 + i * 1.1, 1 + i * i * .22, 2.4, 2, 2.2, i % 2 == 0 and FU or FC) end end
	-- głowa w kapturze
	local h = b:at(-.06, -.36, .86, 0, 1, (p.gl or 0) - p.prze * .75, p.mruz and 0 or -4)
	h:m(0, 0, 0, 11.4, 9.6, 8.6, FU) h:m(0, .8, .8, 13, 9.4, 9, DY) h:m(0, .8, 9.4, 11, 8.6, 1.6, DY) h:m(0, 1.6, 10.6, 8, 6.4, 1.4, DC) h:m(0, 5, 8.6, 5, 3.4, 3.4, DY) h:m(0, 7, 7.4, 3, 2.6, 2.6, DC)
	h:m(0, -4.4, 8.6, 12.2, 2, 1.6, DJ) for q = -1, 1, 2 do h:m(q * 6, -4.4, .8, 1.4, 1.8, 8.4, DJ) h:m(q * 4.6, .4, 10.4, 3.6, 2.6, 3, DY) h:m(q * 4.8, -.8, 10.8, 2.2, .8, 2.2, RJ) h:m(q * 5, .4, 12.8, 2, 1.8, 1.6, FC) end
	h:m(0, -5.6, .2, 6.4, 1.8, 3.2, FJ) h:m(0, -6.6, 2.6, 2, .8, 1.3, RJ) for q = -1, 1, 2 do for i = 0, 1 do h:m(q * (4.6 + i), -6, .9 + i * 1.2, 2.8, .3, .4, PAP) end end
	if p.usm then h:m(0, -5.8, -1.2, 5, 2, 1.8, INK) h:m(1.6, -6.6, -.6, 1.2, .6, 1.4, PAP) else h:m(0, -6.4, -.2, 4.4, .6, .7, INK) end h:m(-1.6, -6.7, p.usm and -1 or -.2, 1.4, .6, 2, PAP)
	if p.jez then h:m(1, -7, -2.2, 2.4, 1, 2.4, PAL.s2szcz) end
	-- oczy: wielkie i małe
	if p.iks then H.iks(h, -2.6, -5, 5.6, 3) H.iks(h, 2.8, -5, 5.6, 2.4) elseif p.mruz then for q = -1, 1, 2 do h:m(q * 2.7, -5, 5, 3, .5, .9, INK) end else tar(h, -2.6, -4.9, 5.8, 4.8, .6, PAL.s2szzi) h:m(-2.6, -5.4, 4.3, 1.5, .4, 3, INK) h:m(-3.2, -5.6, 6.2, .9, .3, .9, PAP) if an == "stoi" and f == 3 then h:m(-2.6, -5.7, 3.6, 5, .4, 4.6, FC) end h:m(2.8, -4.9, 4.4, 2.4, .5, 2, PAP) h:m(2.8, -5.3, 4.5, 1.1, .4, 1.4, INK) h:m(2.8, -5.3, 6, 3.2, .6, 1.2, FC) end
	h:at(-.26, -.54, .86, 0, 1, 0, p.zly and 20 or -10):m(0, 0, 0, 5, .9, 1.3, FC)
	kr(h, 0, -.4, -1.4, 11, 1.4, PC) kula(h, 0, -6, -3.4, 3.2, ZLO, ZLC)
	-- długie łapy
	for q = -1, 1, 2 do local r, bo = q < 0 and p.l or p.p, q < 0 and p.lb or p.pb local a = b:at(q * .66, -.1, .86, 0, 1, r, -q * bo) a:m(0, 0, -4, 4.4, 4.4, 5, DY) for i = -1, 1 do a:m(i * 1.4, 0, -5, 1.3, 4.6, 1.6, i == 0 and DC or DY) end a:m(0, 0, -9.4, 3.2, 3.2, 6, FU) a:m(0, 0, -8, 3.8, 3.8, 1.2, PC) a:m(0, 0, -12.4, 4.6, 4.6, 3.6, FU) for i = -1, 1 do a:m(i * 1.5, -2, -13.2, 1.1, 1.4, 1.6, i == 0 and FJ or PAP) end
		if p.szn and (p.dwa or q > 0) then local d = a:at(p.dwa and 0 or -q * .1, 0, -1.1, 0, 1, -r - p.prze, 0) for i = -2, 8 do d:m(0, 0, i * 1.7, 1.1, 1.1, 1.75, i % 2 == 0 and PC or PE) end d:m(0, 0, -5, 1.8, 1.8, 2, DC) end
		if p.ser and q > 0 then serce(a:at(0, 0, -1.1, 0, 1, -r - p.prze), 1.4) end
	end
	if p.lin then for i = 0, 7 do o:m(sin(i * 1.2) * .4, 2 + i * 2, 17 - i * 1 + bob, 1.3, 2.1, 1.3, i % 2 == 0 and PC or PE) end end
	if p.fale then for i = 0, 2 do local e = (p.fale + i) % 4 for q = -1, 1, 2 do h:m(q * (8.4 + e * 1.4), 0, 3 - e * .6, .9, .9, 4 + e * 1.6, i % 2 == 0 and ZLO or PAP) end end end
	if p.pot then for i = 0, 2 do local e = (p.pot + i * 1.4) % 4 h:m((i - 1) * 6, -2, 11 + e * 1.4, 1.2, 1.2, 1.8, PAL.s2dachj) end end
	return H.d(o, { prog = .55 })
end
-- dzwon z nogami: tak odchodzi po walce; f = 0..3 krok
function M.dzwnog(rot, f) local o = R.model(rot, 2.45) local s = sin(f / 4 * 2 * pi) for q = -1, 1, 2 do o:m(q * 2.8, -s * q * 2.6 - 1, max(0, s * q) * 2, 4, 6, 1.8, FU) o:m(q * 2.8, -s * q * 2.6, 1.6 + max(0, s * q) * 2, 2.6, 2.6, 4, FU) end dzwon(o:at(0, 0, .46 + abs(s) * .06, 0, 1, 0, s * 7), 0, 1.16, nil, true) for i = 0, 5 do o:m(sin(i * .8 + s) * i * .3, 7 + i * 1.1, 1.4 + i * i * .2, 2.2, 1.8, 2, i % 2 == 0 and FU or FC) end return H.d(o, { prog = .55 }) end

-- ---------- dzwony ----------
-- dzwon na arenie (potwór s2bell): an stoi 1, dyn 4
function M.bell(rot, an, f) local o = R.model(45, 2.05) kr(o, 0, 0, 0, 17, .7, PAL.s2trawac) local s = an == "dyn" and ({ 14, -10, 8, -4 })[f + 1] or 0 dzwon(o:at(0, 0, .06, 0, 1, 0, s), 0, 1, an == "dyn" and { BJ, BR, PAP } or nil, true) if an == "dyn" then for q = -1, 1, 2 do for i = 0, 1 do o:m(q * (9 + i * 2 + f % 2), -2, 5 - i, .9, .9, 5 + i * 2, i == 0 and ZLO or PAP) end end end return H.d(o, { prog = .55 }) end
local POC, ILE = M.POC, M.ILE
function POC.s2dzsp(f) local o = R.model(45, 2.05) dzwon(o, 0, 1, nil, true, ({ -1, 0, 1, 0 })[f % 4 + 1]) return H.d(o, { prog = .55 }) end ILE.s2dzsp = 4
-- dzwon, pod którym siedzi kotek: buja się i ktoś z niego wygląda
function M.pulapka(f) local o = R.model(45, 2.05) local s = ({ 0, 9, 0, -9 })[f % 4 + 1] dzwon(o:at(0, 0, abs(s) * .012, 0, 1, 0, s), 0, 1, nil, true) if s ~= 0 then for q = -1, 1, 2 do o:m((s > 0 and -4 or 4) + q * 1.2, -6.4, .4, 1.3, .6, 1.4, PAP) end end return H.d(o, { prog = .55 }) end
POC.s2dzk = M.pulapka ILE.s2dzk = 4
-- kuranty: cztery dzwony na ramach, każdy innej barwy; f 0 cisza, 1 i 2 dzwoni
M.KU = { { PAL.s2szcz, DC, PAL.s2rozj }, { PAL.s2szni, PAL.s2dachc, PAL.s2dachj }, { PAL.s2szzl, BR, PAL.s2wosk }, { PAL.s2szzi, PAL.s2cis, PAL.s2trawaj } }
for k = 1, 4 do POC["s2ku" .. k] = function(f) local o = R.model(45, 2.2) for q = -1, 1, 2 do o:m(q * 9, 0, 0, 3, 5, 1.6, PAL.s2murc) o:m(q * 9, 0, 1.4, 1.8, 1.8, 19, DE) o:m(q * 7.2, 0, 16, 3, 1.4, 1.4, DEC) end o:m(0, 0, 19.6, 21, 2.2, 2, DEJ) o:m(0, 0, 21.4, 23, 5, 1, PAL.s2dach) o:m(0, 0, 22.2, 19, 3, 1, PAL.s2dachj)
	local s = ({ 0, 18, -18 })[f % 3 + 1] dzwon(o:at(0, 0, 1.96, 0, 1, 0, s), -13.6, .92, M.KU[k], false, s / 14) if f % 3 > 0 then for i = 0, 5 do local a = i * pi / 3 + f o:m(cos(a) * 9, -4, 11 + sin(a) * 9, 1.4, 1, 1.4, i % 2 == 0 and PAP or M.KU[k][3]) end end return H.d(o, { prog = .55 }) end ILE["s2ku" .. k] = 3 end
-- serce dzwonu w locie, ogniwo sznura, słupek z krążkiem
function POC.s2serce(f) local o = R.model(45, 2.6) kula(o, 0, 0, 0, 8.4, ZE, ZJ) o:m(0, 0, 8, 2.4, 2.4, 3, ZE) tar(o, 0, 0, 12, 3, 1, BR) o:m(-2, -3.8, 4.4, 1.6, .6, 1.8, PAP) return R.duszek(o, { prog = .5 }) end ILE.s2serce = 1
function M.sznur(f) local o = R.model(45, 1.5) o:m(0, 0, 0, 2.2, 2.2, 2.2, f % 2 == 0 and PC or PE) o:m(0, 0, .6, 2.6, 2.6, .8, PAL.s2deskac) return R.duszek(o, { prog = .5, cien = false }) end
function POC.s2pal(f) local o = R.model(45, 2.2) kr(o, 0, 0, 0, 7, 1.2, PAL.s2murc) o:m(0, 0, .8, 3, 3, 14, DE) o:m(0, 0, 4, 3.4, 3.4, 1.4, ZE) o:m(0, 0, 14, 4.4, 4.4, 1.4, DEC) for i = 0, 2 do kr(o, 0, 0, 6 + i * 1.5, 5, 1.4, i % 2 == 0 and PC or PE) end return H.d(o, { prog = .55 }) end ILE.s2pal = 1

-- nuta nad dzwonem, uderzenie dzwonu o ziemię, dzwon na nogach
for k = 1, 4 do POC["s2nut" .. k] = function(f) local o = R.model(45, 2.6) local c = M.KU[k] o:m(-2.4, 0, 0, 4, 1.4, 3, c[1]) o:m(3, 0, 1, 4, 1.4, 3, c[1]) o:m(-1, -.1, 1.6, 1.2, 1.2, 8, c[2]) o:m(4.4, -.1, 2.6, 1.2, 1.2, 8, c[2]) o:m(1.7, -.2, 9, 6.6, 1.3, 2, c[1]) o:m(-3, -.9, 1.4, 1.2, .4, 1, PAP) if f % 2 == 1 then for i = 0, 3 do local a = i * pi / 2 + .7 o:m(1 + cos(a) * 8, 0, 5 + sin(a) * 8, 1.2, .8, 1.2, PAP) end end return R.duszek(o, { prog = .5, cien = false }) end ILE["s2nut" .. k] = 2 end
function POC.s2bum(f) local o = R.model(45, 2) for i = 0, 9 do local a, d = i * .628, 5 + f % 4 * 2.6 o:m(cos(a) * d, sin(a) * d, 0, 2.4 - f % 4 * .4, 2.4 - f % 4 * .4, 1.2 + (f % 4) * .3, i % 2 == 0 and PAL.s2trawac or PAL.s2trawaj) end return R.duszek(o, { prog = .5, cien = false }) end ILE.s2bum = 4
function POC.s2dzn(f) return M.dzwnog(0, f % 4) end ILE.s2dzn = 4

M.WYG = {
	s2dzw = { f = M.dzwonnik, n = { stoi = 4, idzie = 8, ser = 5, wola = 3, wisi = 4, tryka = 3, lina = 4, gra = 4, ryczy = 4, oglusz = 4, dyszy = 4 }, osiem = { ser = true, wola = true, wisi = true, tryka = true, lina = true, gra = true, ryczy = true, oglusz = true, dyszy = true } },
	s2bell = { f = M.bell, n = { stoi = 1, dyn = 4 }, osiem = true, st = { s2ding = { "dyn", 4, tempo = 12 } } },
	s2nagrob = require(script.Parent.Sre2m).WYG.s2nagrob,
}
return M
