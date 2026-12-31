--!native
--!optimize 2
-- DOCTOR CORVUS i mieszkańcy QUARANTINE LANE: wygląd. Kruk lekarz w masce z wielkim dziobem, szerokim kapeluszu i płaszczu z piór; do tego pijawki ze słoja, MEASLY WEASEL, tabletki, kruki i łyżka syropu. Walka jest w Sre3p2b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = { POC = {}, ILE = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local CZ, CJ, CC, DZ, DC, SK, SJ = PAL.s3czr, PAL.s3czrj, PAL.s3czrc, PAL.s3dzi, PAL.s3dzic, PAL.s3ska, PAL.s3skaj
local ZI, ZJ, ZC, ZZ, FI, FJ, AJ = PAL.s3zie, PAL.s3ziej, PAL.s3ziec, PAL.s3zii, PAL.s3dach, PAL.s3dachj, PAL.s3alaj
local BE, BJ, ST, SS, LEN, RO = PAL.s3bel, PAL.s3belj, PAL.s3sta, PAL.s3staj, PAL.s3len, PAL.s3skora
local kr, tar, kula, oko, reka, dus = H.kr, H.tar, H.kula, H.oko, H.reka, H.d

-- laska z dzwonkiem i główką kruka; wzdłuż -y, gdy ręka wyciągnięta
local function laska(o, dl) o:m(0, 0, -dl, 1.3, 1.3, dl + 3, SK) o:m(0, 0, -dl - .8, 1.6, 1.6, 1, ST) kr(o, 0, 0, 3, 3, 2.2, CZ) o:m(0, -2, 3.4, 1, 2.6, 1, DZ) o:m(0, -1.6, 4.4, .6, .5, .6, ZZ) o:m(0, 0, 2.6, 2, 2, .6, ZLO) end
-- łyżka syropu
local function lyzka(o) o:m(0, 0, -1, 1.5, 1.5, 11, ST) kr(o, 0, 0, 10, 7, 1.4, ST) kr(o, 0, 0, 11, 8.4, 1.4, SS) kr(o, 0, 0, 12.2, 6.8, .8, ZZ) kr(o, 0, 0, 12.8, 3.6, 1, ZJ) end
-- kadzielnica na łańcuszku
local function kadz(o, w, f) local b = o:at(0, 0, 0, 0, 1, w) for i = 0, 5 do b:m(0, 0, -1.4 - i * 1.4, .6, .6, .9, i % 2 == 0 and SS or ST) end kr(b, 0, 0, -13, 4.6, 1.2, PAL.s3mied) kr(b, 0, 0, -12, 5.6, 2.2, PAL.s3mied) kr(b, 0, 0, -10, 4, 1.2, PAL.s3miedj) for i = 0, 2 do b:m(cos(i * 2.1) * 2.6, sin(i * 2.1) * 2.6, -11.4, 1, 1, 1.2, ZZ) end for i = 0, 2 do local e = (f + i * 1.3) % 4 kula(b, sin(i * 2 + f) * 1.6, 1 + e, -8 + e * 1.8, 1.8 + e * .6, ZJ, PAP) end end
-- słój z pijawkami; ile siedzi w środku, otw = bez pokrywki
local function sloj(o, x, y, z, k, ile, otw) kr(o, x, y, z, 5.2 * k, .8 * k, ST) kr(o, x, y, z + .7 * k, 5 * k, 4.6 * k, AJ) kr(o, x, y, z + 5.2 * k, 4 * k, .8 * k, SS) if not otw then kr(o, x, y, z + 5.9 * k, 4.6 * k, 1.1 * k, SK) end for i = 0, ile - 1 do o:m(x + (i % 2 * 2 - 1) * 1.1 * k, y - 2.5 * k, z + (1 + i * 1.3) * k, 1.6 * k, .6 * k, 1 * k, ZI) o:m(x + (i % 2 * 2 - 1) * 1.4 * k, y - 2.8 * k, z + (1.4 + i * 1.3) * k, .5 * k, .3 * k, .5 * k, PAP) end end

local POZ = {
	stoi = function(f) local b = ({ 0, .4, .8, .4 })[f + 1] return { bob = b, prze = 6, l = -26, lb = 6, p = -58, pb = 6, br = "laska", gl = ({ 4, 4, -2, -2 })[f + 1], prz = ({ 0, 0, 8, 8 })[f + 1], mr = f == 3 } end,
	idzie = function(f) local s = sin(f / 8 * 2 * pi) return { s = s, bob = abs(cos(f / 8 * 2 * pi)) * 1.2, prze = 12, l = -20 + s * 30, lb = 6, p = -62 - s * 14, pb = 6, br = "laska", bok = s * 4, pol = s } end,
	-- 0 cofa głowę, 1 dziobie laską jak dziobem, 2 prostuje się
	dziobie = function(f) return ({ { prze = -16, gl = -10, p = -150, pb = 0, l = 20, lb = 20, br = "laska", s = .6 }, { prze = 32, gl = 10, bob = -1.2, p = -92, pb = -6, l = 60, lb = 30, br = "laska", s = -1, kra = true }, { prze = 16, gl = 6, p = -70, pb = 0, l = 20, lb = 14, br = "laska", s = -.4 } })[f + 1] end,
	-- odskok: płaszcz jak skrzydła
	skok = function(f) return ({ { prze = 20, bob = -1.6, skrz = 20, l = 10, lb = 60, p = 10, pb = 60 }, { prze = -14, bob = 1, skrz = 84, l = 0, lb = 100, p = 0, pb = 100, kol = true } })[f + 1] end,
	-- słój w obu łapach: 0 potrząsa, 1 otwiera, 2, 3 wysypuje
	sloj = function(f) return ({ { prze = 0, l = -84, lb = -16, p = -84, pb = -16, br = "sloj", ile = 3, prz = -8 }, { prze = 0, l = -84, lb = -16, p = -84, pb = -16, br = "sloj", ile = 3, prz = 8 }, { prze = 26, l = -70, lb = -16, p = -70, pb = -16, br = "sloj", ile = 2, wys = true, kra = true }, { prze = 30, l = -66, lb = -16, p = -66, pb = -16, br = "sloj", ile = 1, wys = true, kra = true } })[f + 1] end,
	-- kołysze kadzielnicą
	kadzi = function(f) local s = ({ 1, 0, -1, 0 })[f + 1] return { prze = 4, bok = -s * 5, p = -130, pb = 14, l = -10, lb = 40, br = "kadz", wah = s * 44, bob = abs(s) * .8, gl = -8, prz = s * 10 } end,
	-- pisze receptę
	pisze = function(f) return { prze = 14, gl = 18, l = -78, lb = -20, p = -76 + (f % 2) * 8, pb = -26 + f % 2 * 6, br = "recepta", nr = f, mr = f == 3 } end,
	-- dyryguje stadem
	stado = function(f) local b = f % 2 return { prze = -10, gl = -16, l = -20, lb = 96 + b * 24, p = -20, pb = 96 + b * 24, skrz = 78 + b * 24, kra = b == 0, bob = b } end,
	goni = function(f) local s = sin(f / 8 * 2 * pi) return { s = s * 1.3, bob = abs(cos(f / 8 * 2 * pi)) * 1.8, prze = 22, l = -110, lb = 24, p = -118 + s * 8, pb = 8, br = "lyzka", kra = true, skrz = 30 + s * 10, bok = s * 5, zly = true } end,
	-- karmi: 0 zamach, 1 w dół
	karmi = function(f) return ({ { prze = -16, p = -176, pb = 0, l = -60, lb = 30, br = "lyzka", kra = true, s = .6, zly = true }, { prze = 34, p = -70, pb = -6, l = 40, lb = 30, br = "lyzka", kra = true, s = -.9, bob = -1 } })[f + 1] end,
	-- jabłko! zasłania się łapami i odchyla
	boi = function(f) local b = f % 2 return { prze = -26, gl = -10, l = -100 - b * 10, lb = -6, p = -100 - b * 10, pb = -6, skrz = 40, wyt = true, kra = true, s = .5, bok = b * 6 - 3 } end,
	ryczy = function(f) local b = f % 2 return { prze = -8, bob = b, gl = -20 + b * 6, l = 0, lb = 84 + b * 14, p = 0, pb = 84 + b * 14, skrz = 70 + b * 14, kra = true, zly = true } end,
	oglusz = function(f) local s = f % 2 * 2 - 1 return { prze = 14, bok = s * 6, l = -6, lb = 24, p = -6, pb = 24, iks = true, prz = s * 14, fale = f, term = true } end,
	-- scenki: 0 kłania się kapeluszem, 1 bada sobie puls, 2 wdech, 3 KICHA
	klania = function(f) return ({ { prze = 30, gl = 10, p = -60, pb = 70, l = -30, lb = -10, zdj = true }, { prze = 2, gl = 16, l = -80, lb = -24, p = -70, pb = -26 }, { prze = -20, gl = -30, l = -100, lb = 30, p = -100, pb = 30, mr = true }, { prze = 38, gl = 24, l = 40, lb = 50, p = 40, pb = 50, mr = true, kra = true, skrz = 60 } })[f + 1] end,
}
-- an: stoi 4, idzie 8, dziobie 3, skok 2, sloj 4, kadzi 4, pisze 4, stado 4, goni 8, karmi 2, boi 2, ryczy 4, oglusz 4, klania 4
function M.dok(rot, an, f)
	local q = POZ[an](f) local o = R.model(rot, 2.35) local s = q.s or 0
	-- ptasie nogi w bucikach
	for i = -1, 1, 2 do local u = -s * i local z = max(0, s * i) * 2 + (q.kol and 2.4 or 0) o:m(i * 2, u * 2.4 - .6, z, 2.8, 4.4, 1.6, SK) o:m(i * 2, u * 2.4 - 2.4, z, 2.2, 1, 1, SJ) o:m(i * 2, u * 1.6, z + 1.5, 1.2, 1.2, 3.4, PAL.s3zolm) end
	local b = o:at(0, 0, (4 + (q.bob or 0)) * .1, 0, 1, q.prze or 0, q.bok or 0)
	-- długi płaszcz: dół z piór, poły, fioletowa podszewka, pasy
	for i = 0, 11 do local a = i * pi / 6 b:at(cos(a) * .44, sin(a) * .42, .24, math.deg(a) + 90, 1, -8 - abs(s) * 4):m(0, 0, -4.6 - i % 2 * .8, 2.7, 1.2, 5.6, i % 2 == 0 and CZ or CC) end
	kr(b, 0, 0, -.4, 9.4, 3.2, CZ) kr(b, 0, 0, 2.6, 8.6, 3.2, CZ) kr(b, 0, 0, 5.6, 8, 3.4, CZ) b:m(0, -4.4, -2.6, 2.2, .7, 11, FI) for i = 0, 4 do b:m(0, -4.8, -.4 + i * 1.9, .9, .4, .9, ZLO) end
	kr(b, 0, 0, 2.4, 9.3, 1.1, SK) b:m(0, -4.8, 2.2, 1.8, .5, 1.5, SS) b:at(0, -.42, .3, 0, 1, 0, 38):m(0, -.2, -2.4, 1.1, .8, 9.4, SJ) b:at(0, .43, .3, 0, 1, 0, -38):m(0, .2, -2.4, 1.1, .8, 9.4, SJ)
	-- torba z ziołami i słoik na pasie
	b:m(-4.6, -1.2, .2, 1.8, 3.6, 3, SJ) b:m(-4.8, -1.2, 2.6, 1.9, 3.8, .9, SK) for i = 0, 2 do b:m(-4.6, -2.2 + i * 1, 3.4, .8, .8, 1.4 + i % 2, i % 2 == 0 and ZJ or ZI) end if q.br ~= "sloj" then sloj(b, 4.5, -1.4, .2, .62, 2) end
	-- peleryna z piór na ramionach i kołnierz
	for r = 0, 1 do for i = 0, 11 do local a = (i + r * .5) * pi / 6 b:at(cos(a) * (.42 - r * .06), sin(a) * (.4 - r * .06), .9 + r * .12, math.deg(a) + 90, 1, -26):m(0, 0, -3.2, 2.5, .9, 3.8, (i + r) % 2 == 0 and CJ or CZ) end end kr(b, 0, 0, 9, 6.6, 1.4, FJ)
	-- ogon i skrzydła (gdy rozkłada płaszcz)
	for i = -2, 2 do b:at(i * .1, .4, 0, i * 12, 1, -52 - (q.skrz and 10 or 0)):m(0, 0, -6.6 + abs(i) * .7, 1.9, .9, 7.4 - abs(i) * .7, i % 2 == 0 and CJ or CZ) end
	if q.skrz then for i = -1, 1, 2 do for p = 0, 5 do b:at(i * .34, .16, .86, 0, 1, 6, -i * (q.skrz - p * 13)):m(0, p * .14, -12.6 + p * .9, 2.7, .8, 12.4 - p * .9, p % 2 == 0 and CZ or CJ) end end end
	-- głowa w masce: długi zakrzywiony dziób, szkła, paski, kapelusz
	local h = b:at(0, -.1, 1.02, q.prz or 0, 1, (q.gl or 0) - (q.prze or 0) * .55) local ka = q.kra and 1 or 0
	h:m(0, .2, 0, 6.4, 5.8, 5.6, SK) h:m(0, -2.8, .4, 5.8, 1.2, 5, DZ) h:m(0, -4, .9 + ka * .3, 4.2, 2, 3.4, DZ) h:m(0, -5.8, .8 + ka * .5, 3.4, 2.4, 2.8, DZ) h:m(0, -7.9, .5 + ka * .7, 2.6, 2.2, 2.3, DZ) h:m(0, -9.7, -.3 + ka * .9, 1.9, 1.8, 2, DZ) h:m(0, -10.8, -1.3 + ka * .9, 1.2, 1, 1.8, DC)
	h:m(0, -5.4, 0 - ka * 1.1, 2.8, 4.8, 1, DC) h:m(0, -8.2, -.2 - ka * 1.4, 1.8, 2, .8, DC) if q.kra then h:m(0, -5.2, -.1, 2.2, 4, .9, PAL.s3cze) end for i = 0, 2 do for p = -1, 1, 2 do h:m(p * (1.9 - i * .35), -4.6 - i * 1.7, 2.8 - i * .4, .4, .7, .7, SK) end end h:m(0, -6.2, 3.4, 1, 2.2, .5, SJ)
	for i = -1, 1, 2 do tar(h, i * 2.2, -3.6, 3.1, 4.4, 1.3, PAL.s3mied) tar(h, i * 2.2, -4.5, 3.1, 3.4, .5, q.wyt and PAP or AJ) if q.iks then H.iks(h, i * 2.2, -4.9, 3.1, 2.4) elseif q.mr then h:m(i * 2.2, -4.8, 2.9, 2.4, .3, .5, INK) else h:m(i * 2, -4.8, q.wyt and 2.8 or 2.2, q.wyt and .8 or 1.3, .3, q.wyt and .8 or 1.8, INK) h:m(i * 2.2 - .7, -5, 3.6, .8, .3, .8, PAP) end if q.zly then h:at(i * .22, -.46, .47, 0, 1, 0, i * -24):m(0, 0, 0, 4, .8, .8, SK) end h:m(i * 3.3, .2, 2.6, .5, 5.4, 1, SJ) end
	if q.term then h:at(.12, -.86, .16, -30, 1, -70):m(0, 0, 0, .8, .8, 4, PAP) h:at(.12, -.86, .16, -30, 1, -70):m(0, 0, 3.8, 1, 1, 1, PAL.s3cze) end
	local ka2 = q.zdj and b:at(.9, -.5, 1.1, 0, 1, 40, 50) or h:at(0, .1, .56, 0, 1, q.iks and -4 or -13, q.iks and 14 or 0) kr(ka2, 0, 0, 0, 11.4, .9, CZ) kr(ka2, 0, 0, .5, 10, .7, CZ) kr(ka2, 0, 0, 1, 6.8, 4, CZ) kr(ka2, 0, 0, 1.1, 7.2, 1.3, PAL.s3dacr) kr(ka2, 0, 0, 4.8, 6, .8, CJ) ka2:m(0, -3.6, 1, 1.8, .5, 1.6, ZLO) ka2:at(.34, .1, .16, 0, 1, 14, 28):m(0, 0, 0, 1.1, 1.6, 6, ZJ) ka2:at(.34, .1, .16, 0, 1, 14, 28):m(0, 0, 0, .4, 1.8, 6.4, ZI)
	if q.zdj then for i = -1, 1 do h:at(i * .12, .1, .54, 0, 1, -20, i * 24):m(0, 0, 0, 1.2, 1.4, 3, CJ) end end
	if q.fale then for i = 0, 2 do local a = q.fale * pi / 2 + i * 2.1 h:m(cos(a) * 7, sin(a) * 7, 11, 1.4, 1.4, 1.4, i == 0 and ZJ or PAP) end end
	-- rękawy z piórami i skórzane rękawice
	local a1, a2 = reka(b, -1, 4, 8.6, q.l or 0, q.lb or 8, CZ, SJ, 2.5, 4.4), reka(b, 1, 4, 8.6, q.p or 0, q.pb or 8, CZ, SJ, 2.5, 4.4)
	for _, a in { a1, a2 } do for i = -1, 1 do a:m(i * .9, .9, 1 + abs(i) * .4, 1, .9, 2.6, CJ) end end
	local wy = -(q.p or 0) - (q.prze or 0)
	if q.br == "laska" then laska(an == "dziobie" and f == 1 and a2:at(0, -.1, 0, 0, 1, 0) or a2:at(0, 0, 0, 0, 1, an == "dziobie" and 60 or wy), an == "dziobie" and 13 or 11)
	elseif q.br == "lyzka" then lyzka(a2:at(0, 0, 0, 0, 1, an == "karmi" and f == 1 and 150 or an == "karmi" and 170 or wy - 14))
	elseif q.br == "kadz" then kadz(a2:at(0, 0, 0, 0, 1, wy, -(q.bok or 0)), q.wah or 0, f)
	elseif q.br == "sloj" then local d = b:at(0, -.78, .66, 0, 1, q.wys and 74 or -(q.prze or 0), q.prz and q.prz or 0) sloj(d, 0, 0, 0, 1.3, q.ile, q.wys) if q.wys then for i = 0, 1 do d:m(i * 2 - 1, 0, 8 + i * 2 + f, 1.8, 1.8, 2.6, i == 0 and ZI or ZJ) end end
	elseif q.br == "recepta" then local n = a1:at(.06, -.1, .1, 0, 1, 50) n:m(0, 0, 0, 5.4, .6, 7, BE) n:m(0, -.5, .4, 4.6, .4, 6, PAP) for i = 0, 3 do n:m(-.4 + i % 2 * .6, -.8, 1.4 + i * 1.2, 2.8 - i % 2, .2, .4, i <= q.nr and INK or LEN) end n:m(0, -.6, 6.4, 2.4, .8, 1, ST) local p = a2:at(0, -.1, 0, 0, 1, 40, 20) p:m(0, 0, -2, .7, .7, 7, ZJ) p:m(0, 0, 4, 1.4, 1, 3, PAP) end
	return R.duszek(o, { prog = .55, hatch = true })
end

-- ---------- pijawki ----------
-- pijawka: an stoi 4, idzie 4 (pełza), ssie 4, syta 4 (gruba, toczy się do doktora)
function M.pij(rot, an, f)
	local o = R.model(rot, 1.95) local g = an == "syta" local e = ({ 0, 1, 2, 1 })[f % 4 + 1]
	if an == "ssie" then local b = o:at(0, 0, .1, 0, 1, 0, ({ -8, 0, 8, 0 })[f + 1]) kr(b, 0, 0, 0, 2.6, .8, RO) kr(b, 0, 0, .7, 3 + e * .4, 1.8, ZI) kr(b, 0, 0, 2.4, 3.8 + e * .5, 2.2, ZJ) kr(b, 0, 0, 4.4, 3.4, 1.6, ZI) kr(b, 0, 0, 5.8, 2, 1, ZC) for i = -1, 1, 2 do oko(b, i * 1, -2.2, 2.8, 1, 1.3, true) end return dus(o, { prog = .45 }) end
	local gr = g and 1.7 or 1
	-- ciało z pierścieni, gąsienicą
	for i = 0, 3 do local w = ({ 3, 3.6, 3.2, 2.2 })[i + 1] * gr local z = (i == 1 or i == 2) and an ~= "stoi" and e * .8 or 0 kr(o, 0, i * (g and 2.6 or 2.5 - e * .3) - 2, z, w, w * .8, i % 2 == 0 and ZI or ZJ) end
	if g then kula(o, 0, .6, 0, 8.6 + e * .3, ZI, ZJ) o:m(0, -3.6, 1.4, 4, .6, 3, ZZ) for i = 0, 1 do o:m(-1.2 + i * 2.4, -4, 2.6, 1.2, .4, 1, PAL.s3kwi) end o:m(0, -4, 1.8, 2, .4, 1, PAL.s3kwi) end
	local h = o:at(0, g and -.36 or -.3, g and .5 or .16 + (an == "stoi" and e * .05 or 0), 0, 1, an == "stoi" and -14 or 0) kr(h, 0, 0, 0, 3.8, 1.2, ZJ) kr(h, 0, 0, 1, 4.2, 1.8, ZJ) kr(h, 0, 0, 2.6, 3, .8, ZJ) for i = -1, 1, 2 do oko(h, i * 1, -2.1, 1.3, 1.2, 1.6, g or f == 3) h:m(i * 1.1, -.2, 3.1, .5, .5, 1.6, ZI) h:m(i * 1.1, -.2, 4.5, .9, .9, .8, PAL.s3kwi) end tar(h, 0, -2.2, .8, 1.5, .5, RO) h:m(0, -2.6, .5, .6, .3, .6, INK)
	return dus(o, { prog = .45 })
end

-- ---------- MEASLY WEASEL ----------
-- an: stoi 4 (dygocze), idzie 8, kicha 3, lezy 4 (poleciała od własnego kichnięcia)
function M.lasic(rot, an, f)
	local o = R.model(rot, 2) local s, bob = H.chod(an, f, .4) local prze, gl, l, p, lb, pb = 6, -6, -34, -52, 4, 6 local SI, SJ, KR = PAL.s3chlj, PAL.s3tynkj, PAL.s3cze
	if an == "kicha" then prze = ({ -22, 34, 20 })[f + 1] gl = ({ -34, 14, 6 })[f + 1] l = ({ -120, 20, -60 })[f + 1] p = l lb = ({ 20, 40, -10 })[f + 1] pb = lb bob = f == 1 and -1 or 0 elseif an == "stoi" then gl = f % 2 * 4 end
	local lez = an == "lezy" if lez then prze = -84 gl = 20 l = -150 + f % 2 * 40 p = -150 + (f + 1) % 2 * 40 lb, pb = 40, 40 bob = -2 end
	if not lez then for q = -1, 1, 2 do o:m(q * 1.5, -s * q * 2.2 - .6, max(0, s * q) * 1.2, 2, 3, 1, SI) o:m(q * 1.5, -s * q * 2, .9, 1.7, 1.8, 2, SI) end end
	local b = o:at(0, lez and .3 or 0, (2.6 + bob) * .1, 0, 1, prze, an == "stoi" and (f % 2 * 2 - 1) * 1.6 or 0)
	if lez then for q = -1, 1, 2 do b:at(q * .15, 0, 0, 0, 1, f % 2 == (q + 1) / 2 and -50 or -20):m(0, 0, -3, 1.7, 1.8, 3.4, SI) end end
	-- długie giętkie ciało, kocyk na ramionach, ogon
	b:m(0, 0, 0, 4.2, 3.6, 3.6, SI) b:m(0, -.2, 3.4, 4, 3.4, 4, SI) b:m(0, -1.9, .4, 2.6, .4, 6.4, SJ)
	b:m(0, .6, 3.2, 6, 3.6, 4, PAL.s3niem) b:m(0, 1.6, .6, 5.4, 1.6, 3, PAL.s3niem) for i = -1, 1 do b:m(i * 1.9, 2.5, .6, .6, .3, 6.6, PAL.s3tynkn) end for q = -1, 1, 2 do b:m(q * 2.6, -1, 3, 1, 1.6, 4, PAL.s3niem) end for i = 0, 4 do b:m(sin(i * .8 + f * .8) * .8, 2.4 + i * 1.1, .4 + i * .3, 1.7 - i * .1, 1.5, 1.6 - i * .1, i == 4 and SK or SI) end
	-- szalik, głowa: czerwony nos, kropki, okład z lodem, termometr
	kr(b, 0, 0, 6.9, 5, 1.6, PAL.s3szal) b:m(1.6, -2.4, 4, 1.4, .8, 3.4, PAL.s3szal)
	local h = b:at(0, -.06, .82, an == "stoi" and (f % 2 * 2 - 1) * 5 or 0, 1, gl - (lez and 0 or prze * .6)) h:m(0, 0, 0, 5, 4.4, 3.8, SI) h:m(0, -2.8, .3, 2.8, 2, 1.8, SJ) tar(h, 0, -4, 1.6, 1.8, .8, KR) h:m(-.3, -4.5, 1.8, .5, .3, .5, PAP) for i, u in { { -2.1, .5 }, { 2.1, .9 } } do h:m(u[1], -2.3, u[2], .8, .3, .8, PAL.s3kwi) end
	for q = -1, 1, 2 do if lez then H.iks(h, q * 1.3, -2.4, 2.3, 1.4) else oko(h, q * 1.35, -2.3, 1.9, 1.5, 1.5, an == "kicha") end h:m(q * 2.4, .4, 3.2, 1.8, 1, 1.8, SI) h:m(q * 2.2, 0, 3.6, .9, .3, .9, RO) end
	kr(h, 0, .2, 3.8, 3.8, 1.3, PAL.s3tynkn) kr(h, 0, .2, 5, 2.8, .7, PAL.s3nie) h:m(0, .2, 5.6, 1.2, 1.2, .8, ST)
	if an == "kicha" and f == 1 then h:m(0, -3.4, -.9, 2.2, 1.8, 1.2, INK) else h:at(.06, -.36, .06, -24, 1, -76):m(0, 0, 0, .6, .6, 3.4, PAP) h:at(.06, -.36, .06, -24, 1, -76):m(0, 0, 3.2, .8, .8, .8, KR) end
	reka(b, -1, 2.4, 5.8, l, lb, SI, SI, 1.6, 2.4) local a = reka(b, 1, 2.4, 5.8, p, pb, SI, SI, 1.6, 2.4) if not lez then a:at(0, 0, 0, 0, 1, -p - prze):m(0, 0, -2.4, 2.6, .5, 3, PAP) end
	if lez then for i = 0, 2 do local e = f * pi / 2 + i * 2.1 o:m(cos(e) * 5, -9 + sin(e) * 4, 7, 1.2, 1.2, 1.2, i == 0 and PAL.s3zol or PAP) end end
	return dus(o, { prog = .5 })
end

-- ---------- pociski i rzeczy na arenie ----------
local function poc(k, n, f) M.POC[k] = f M.ILE[k] = n end
-- lecący kruk; k = kierunek lotu co 45 stopni
local function kruk(rot, f, k) local o = R.model(rot, k or 1.6) local w = ({ 34, 8, -26, 8 })[f % 4 + 1] kr(o, 0, 0, 1, 3.6, 2.4, CZ) o:m(0, 1, 1, 3, 5, 2.2, CZ) for i = -1, 1 do o:m(i * 1, 4.4, 1.4, 1, 3, .8, i == 0 and CJ or CZ) end o:m(0, -2.8, 1.8, 2.8, 2.6, 2.6, CZ) o:m(0, -4.8, 2.2, 1.2, 2, 1, PAL.s3zolm) for i = -1, 1, 2 do o:m(i * 1.3, -3.4, 3, .5, .9, .9, PAP) o:m(i * 1.5, -3.6, 3, .3, .5, .6, INK) local a = o:at(i * .14, 0, .28, 0, 1, 0, -i * w) for p = 0, 3 do a:m(i * (1.2 + p * 1.5), .4 + p * .3, 0, 1.6, 4.4 - p * .6, .7, p % 2 == 0 and CZ or CJ) end end return dus(o, { prog = .45 }) end
M.kruk = kruk
for i = 0, 7 do poc("s3kr" .. i, 4, function(f) return kruk(i * 45, f) end) end
-- mały spóźniony kruczek
poc("s3krm", 4, function(f) return kruk(45, f, 1.05) end)
-- tabletki 1, 2, 3 (kropki mówią, która kolejna)
for i = 1, 3 do local k, j = ({ PAL.s3cze, PAL.s3nie, PAL.s3zol })[i], ({ PAL.s3skora, PAL.s3wodaj, PAL.s3oknoj })[i]
	poc("s3tab" .. i, 4, function(f) local o = R.model(45, 1.9) local b = o:at(0, 0, .2 + ({ 0, .1, .2, .1 })[f + 1], 0, 1, -16) tar(b, -1.9, 0, 3.4, 6, 3, k) tar(b, 1.9, 0, 3.4, 6, 3, PAP) b:m(0, 0, .4, 3.8, 3, 6, PAP) b:m(-1, 0, .4, 2, 3.1, 6, k) for p = 1, i do b:m((p - (i + 1) / 2) * 1.9, -1.8, 2.8, 1.2, .5, 1.6, INK) end b:m(-2, -1.8, 5, 2, .4, .7, j) return R.duszek(o, { prog = .5, hatch = false }) end)
end
poc("s3jab", 4, function(f) local o = R.model(45, 1.9) local b = o:at(0, 0, ({ .1, .2, .3, .2 })[f + 1]) kr(b, 0, 0, 0, 4, 1, PAL.s3dacr) kr(b, 0, 0, .9, 5.6, 3, PAL.s3cze) kr(b, 0, 0, 3.8, 4.4, .8, PAL.s3cze) b:m(-1.2, -2.8, 2.2, 1, .4, 1.4, PAP) b:m(0, 0, 4.4, .7, .7, 1.8, SK) b:at(.05, 0, .54, 0, 1, 0, 50):m(0, 0, 0, 1.4, .7, 2.6, ZJ) return R.duszek(o, { prog = .45, hatch = false }) end)
-- słoiczek ziół rzucany łukiem, obłok dymu, serduszko
poc("s3ziol", 8, function(f) local o = R.model(45 + f * 45, 1.6) local b = o:at(0, 0, .3, 0, 1, f * 45) kr(b, 0, 0, -2, 3.6, 3.4, AJ) kr(b, 0, 0, 1.2, 2.8, 1, SK) b:m(0, -1.8, -1.4, 1.6, .4, 2, ZJ) return dus(o, { prog = .45 }) end)
poc("s3obl", 4, function(f) local o = R.model(45, 1.8) local e = f * .7 for i = 0, 3 do local a = i * 1.6 + f * .4 kula(o, cos(a) * (2.4 + e), sin(a) * (2.4 + e), i % 2 * 1.6 + e, 4 - f * .5, i % 2 == 0 and ZJ or ZI, PAL.s3tynkz) end return R.duszek(o, { prog = .4, hatch = true, cien = false }) end)
poc("s3serd", 4, function(f) local o = R.model(45, 1.5) local b = o:at(0, 0, ({ 0, .1, .2, .1 })[f + 1]) for i = -1, 1, 2 do b:m(i * 1.1, 0, 2.2, 2.2, 1.6, 2, ZZ) end b:m(0, 0, 1.2, 3.4, 1.6, 1.6, ZZ) b:m(0, 0, 0, 1.6, 1.6, 1.4, ZZ) b:m(-1.2, -1, 3, .8, .4, .7, PAP) return R.duszek(o, { prog = .45, hatch = false, cien = false }) end)
-- słupek kwarantanny z chorągiewką
poc("s3slu", 2, function(f) local o = R.model(45, 1.8) kr(o, 0, 0, 0, 4, 1, PAL.s3kamc) o:m(0, 0, .8, 1.4, 1.4, 9, BJ) kr(o, 0, 0, 9.6, 2.4, 1.2, ZLO) o:m(0, -.3, 5.4, 1.9, 1.9, .9, PAL.s3zol) for i = 0, 2 do o:m(1.4 + i * 1.2, 0, 7.6 - i * .4 + (i + f) % 2 * .4, 1.3, .5, 2.4 - i * .5, i % 2 == 0 and PAL.s3zol or INK) end return dus(o, { prog = .5 }) end)
-- piórko i oskubany doktor w bokserkach (scena śmierci): 0, 1 zasłania się, 2.. biegnie
poc("s3pior", 4, function(f) local o = R.model(45, 1.5) local b = o:at(0, 0, .2, 0, 1, 0, ({ -40, -10, 40, 10 })[f + 1]) b:m(0, 0, 0, 1.5, .6, 5, CJ) b:m(0, -.2, -.8, .4, .5, 6.6, PAP) return R.duszek(o, { prog = .4, hatch = false }) end)
function M.goly(rot, f)
	local o = R.model(rot, 2.3) local s = f > 1 and sin(f * pi / 2) or 0 for i = -1, 1, 2 do o:m(i * 1.8, -s * i * 2.4 - .8, max(0, s * i) * 2, 2.6, 3.4, .8, PAL.s3zolm) o:m(i * 1.8, -s * i * 2, max(0, s * i) * 2 + .7, .9, .9, 3.2, PAL.s3zolm) end
	local b = o:at(0, 0, .36 + abs(s) * .08, 0, 1, f > 1 and 16 or 6) kr(b, 0, 0, 0, 6.4, 3, PAP) for i = 0, 5 do local a = i * 1.05 b:m(cos(a) * 3, sin(a) * 3, .6 + i % 2 * 1.1, .9, .9, .9, PAL.s3cze) end kr(b, 0, 0, 2.8, 6, 3.4, RO) kr(b, 0, 0, 6, 4.4, 1.4, RO) for i = 0, 4 do b:m(cos(i * 1.4) * 2.8, sin(i * 1.4) * 2.8, 3.4 + i % 3, .5, .5, .5, PAL.s3mied) end b:at(.1, .28, .1, 0, 1, -50):m(0, 0, 0, .9, .5, 4, CJ)
	local h = b:at(0, -.06, .7, 0, 1, f > 1 and -10 or 0) kr(h, 0, 0, 0, 5, 4.4, RO) h:m(0, -3.4, .6, 2.6, 2.6, 1.6, PAL.s3zolm) h:m(0, -5.2, .2, 1.6, 1.4, 1.5, PAL.s3zolm) for i = -1, 1, 2 do oko(h, i * 1.3, -2.4, 2, 1.8, 2, false) h:m(i * 2, -2.7, .8, 1.2, .3, .7, PAL.s3kwi) end h:at(0, 0, .42, 0, 1, 10, 14):m(0, 0, 0, .8, .6, 3, CJ)
	for i = -1, 1, 2 do reka(b, i, 3, 5.4, f > 1 and -160 or -64, f > 1 and 20 or -34, RO, RO, 1.5, 3) end
	return dus(o, { prog = .5 })
end
M.WYG = {
	s3dok = { f = M.dok, n = { stoi = 4, idzie = 8, dziobie = 3, skok = 2, sloj = 4, kadzi = 4, pisze = 4, stado = 4, goni = 8, karmi = 2, boi = 2, ryczy = 4, oglusz = 4, klania = 4 }, osiem = { dziobie = true, karmi = true, skok = true, goni = true, sloj = true, pisze = true } },
	s3pij = { f = M.pij, n = { stoi = 4, idzie = 4, ssie = 4, syta = 4 }, osiem = true, st = { s3ssie = { "ssie", 4, tempo = 7 }, s3syta = { "syta", 4, tempo = 6 } } },
	s3lasic = { f = M.lasic, n = { stoi = 4, idzie = 8, kicha = 3, lezy = 4 }, osiem = { kicha = true, lezy = true }, st = { s3kicha = function(w) return "kicha", w.t < .62 and 0 or w.t < .95 and 1 or 2 end, s3upada = { "lezy", 4, tempo = 7 } } },
}
return M
