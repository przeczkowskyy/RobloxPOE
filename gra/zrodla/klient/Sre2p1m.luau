--!native
--!optimize 2
-- BROTHER INKWELL: wygląd. Borsuk skryba w wielkich okularach, z gęsim piórem dłuższym od siebie; do tego jego rysunki z marginesu, gumka i ozdobne litery. Walka jest w Sre2p1b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = { POC = {}, ILE = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local HA, HC, HJ, BO, PE, PC, WO = PAL.s2hab, PAL.s2habc, PAL.s2habj, PAL.s2bor, PAL.s2perg, PAL.s2pergc, PAL.s2wosk
local AT, AJ, CZ, RJ, NI, BR, BB, BJ, DY, MJ, DE, DEC, DEJ = PAL.s2atr, PAL.s2atrj, PAL.s2szcz, PAL.s2rozj, PAL.s2szni, PAL.s2braz, PAL.s2brazc, PAL.s2brazj, PAL.s2dyw, PAL.s2murj, PAL.s2deska, PAL.s2deskac, PAL.s2deskaj
local kr, tar, kula, oko, chod, lina = H.kr, H.tar, H.kula, H.oko, H.chod, H.lina

-- pióro: uchwyt w zerze, stalówka na -y, lotka na +y
local function pioro(h, dl) dl = dl or 9
	for i = 0, 2 do h:m(0, 2 - (i + .5) * dl / 3, -.6, 1.3 - i * .15, dl / 3 + .05, 1.3 - i * .15, i % 2 == 0 and PC or PE) end h:m(0, 1.2 - dl, -.8, 1.8, 2.4, 1.8, BR) h:m(0, -.6 - dl, -.6, 1.5, 1.8, 1.3, PAL.s2zelj) h:m(0, -1.8 - dl, -.4, .8, 1.4, .8, INK)
	for i = 0, 8 do local s = ({ 2.6, 4.6, 6.2, 7.2, 7.6, 7, 5.8, 4.2, 2.2 })[i + 1] local x = i * i * .05 h:m(x + .4, 2.8 + i * 1.7, -.4, s, 1.75, .9, i % 3 == 1 and MJ or WO) h:m(x, 2.8 + i * 1.7, -.65, .9, 1.75, 1.4, PC) if i > 5 then h:m(x + .5, 2.8 + i * 1.7, -.5, s * .8, 1.75, 1.05, AJ) end end
end
-- gumka: klocek w papierowej opasce
local function gumka(o) o:m(0, 0, 0, 17, 7, 9, RJ) o:m(0, 0, 0, 17.4, 7.4, 1.4, PAL.s2dywj) o:m(0, 0, 3, 17.6, 7.6, 3.6, NI) o:m(0, -3.9, 3.6, 12, .4, 2.4, PAP) for i = 0, 5 do o:m(-5 + i * 2, -4.2, 4, 1.2, .3, 1.6, i % 2 == 0 and INK or NI) end o:m(-7, 0, 8, 3.6, 7.2, 1.4, MJ) end
M.gumka = gumka

local POZ = {
	stoi = function(f) local b = ({ 0, .5, .9, .5 })[f + 1] return { bob = b, l = -30 - b * 4, lb = 12, p = -62, pb = 12, pio = 90 } end,
	idzie = function(f) local s = sin(f / 8 * 2 * pi) return { s = s, bob = abs(cos(f / 8 * 2 * pi)) * 1.4, prze = 8, l = -20 + s * 30, lb = 10, p = -62 - s * 8, pb = 14, pio = 74, bok = s * 6 } end,
	-- 0 zamach, 1 cięcie w lewo, 2 cięcie w prawo, 3 kropka
	pisze = function(f) return ({ { sk = -36, prze = -8, l = -60, lb = 26, p = -150, pb = 24, pio = -40, s = .6, zly = true }, { sk = 46, prze = 20, l = -20, lb = 44, p = -78, pb = -34, pio = 62, s = -.8, zly = true, usm = true }, { sk = -44, prze = 20, l = -40, lb = 30, p = -72, pb = 46, pio = 62, s = .8, zly = true, usm = true }, { prze = 26, l = -84, lb = -16, p = -88, pb = -12, pio = 92, pz = 3, s = .4, zly = true, usm = true, gl = 6 } })[f + 1] end,
	rysuje = function(f) return { kle = true, sk = f == 0 and 14 or -14, prze = 26, l = -40, lb = 34, p = -74, pb = f == 0 and -6 or 20, pio = 64, jez = true, gl = 4 } end,
	chlapie = function(f) return ({ { sk = -24, prze = -16, l = -100, lb = 20, p = -176, pb = 10, pio = -110, s = .8, zly = true }, { sk = 20, prze = 24, l = 20, lb = 30, p = -96, pb = -6, pio = 2, s = -.9, usm = true }, { sk = 30, prze = 14, l = 0, lb = 30, p = -50, pb = -20, pio = 40, s = -.5, usm = true } })[f + 1] end,
	gumka = function(f) local s = f == 0 and 1 or -1 return { s = s * 1.1, prze = 30, l = -96, lb = -4, p = -96, pb = -4, gum = true, zly = true, bob = f } end,
	litera = function(f) return { prze = -8, l = -140, lb = 34 + f * 14, p = -150, pb = 30 - f * 16, pio = -60, usm = true, gl = -10, bob = f * .8 } end,
	podpis = function(f) local s = sin(f / 4 * 2 * pi) return { s = s * 1.4, bob = abs(cos(f / 4 * 2 * pi)) * 2, prze = 30, sk = 16, l = -110 + s * 20, lb = 20, p = 40, pb = 20, pio = 128, jez = true } end,
	ryczy = function(f) local b = f % 2 return { prze = -12, bob = b, gl = -16, l = -130, lb = 40 + b * 10, p = -140, pb = 34 + b * 10, pio = -70, usm = true, zly = true } end,
	oglusz = function(f) local s = sin(f / 4 * 2 * pi) return { sie = true, bok = s * 8, gl = s * 8, l = 10, lb = 30 + s * 8, p = 10, pb = 30 - s * 8, iks = true, krz = true } end,
	placze = function(f) local b = f % 2 return { sie = true, prze = 16 + b * 5, gl = 18 + b * 6, l = -128, lb = -26, p = -128, pb = -26, lzy = f + 1, usm = true } end,
}
-- an: stoi 4, idzie 8, pisze 4, rysuje 2, chlapie 3, gumka 2, litera 2, podpis 4, ryczy 4, oglusz 4, placze 4
function M.skryba(rot, an, f)
	local o = R.model(rot, 2.35) local p = POZ[an](f) local s, bob = p.s or 0, p.bob or 0 local b
	if p.sie or p.kle then for q = -1, 1, 2 do if p.kle and q > 0 then o:m(3, -3, 0, 4, 5, 5, HC) o:m(3, -5, 0, 3.4, 5, 1.4, INK) else o:m(q * 3.6, p.kle and 3 or -5, 0, 4, 6.4, 3, HC) o:m(q * 3.6, p.kle and 6 or -8.6, 0, 3.6, 3, 3.6, INK) end end b = o:at(0, 0, p.kle and .34 or .1, p.sk or 0, 1, p.prze or 0, p.bok or 0)
	else for q = -1, 1, 2 do local u, z = -s * q * 2.6, max(0, s * q) * 2 o:m(q * 2.9, u - 1, z, 3.6, 5.6, 1.8, INK) o:m(q * 2.9, u - .6, z + 1.4, 3.8, 1.4, .8, BB) o:m(q * 2.9, u, z + 1.6, 2.8, 2.8, 3, BO) end b = o:at(0, 0, (3.6 + bob) * .1, p.sk or 0, 1, p.prze or 0, p.bok or 0) end
	-- habit, zapaska w plamach, sznur z kałamarzem, zwoje na plecach
	kr(b, 0, 0, 0, 13.6, 2, HC) kr(b, 0, 0, 1.8, 12.8, 5, HA) kr(b, 0, 0, 6.6, 11.6, 4, HA) kr(b, 0, 0, 10.4, 10, 2.6, HA)
	b:m(0, -6, .6, 7.4, 1, 9.4, PE) b:m(0, -6.2, .6, 7.8, .9, .9, PC) for i, q in { { -2, 5.4, 1.8 }, { 1.8, 3, 2.2 }, { 2.4, 7.4, 1.2 }, { -1.2, 1.8, 1.2 }, { -2.6, 8.4, 1 } } do b:m(q[1], -6.6, q[2], q[3], .4, q[3] * .9, i == 2 and AJ or AT) end
	kr(b, 0, 0, 5, 13.2, 1.2, PC) b:m(4.6, -6, 1.6, .8, .7, 3.6, PC) kr(b, 6, -3.6, 1.4, 4.2, 3, AT) kr(b, 6, -3.6, 4.2, 2.8, 1.2, BR) b:m(6, -5.7, 2, 1.8, .4, 1.4, PE)
	for i = -1, 1 do local z = b:at(i * .3, .62, .34, 0, 1, 0, i * 14 + 8) z:m(0, 0, 0, 2.4, 2.4, 9.4 + i, i == 0 and WO or PE) z:m(0, 0, 3.6, 2.7, 2.7, 1.2, i == 0 and CZ or NI) z:m(0, 0, 9.4 + i, 1.2, 1.2, .3, PC) end b:m(0, 6, 3, 8, 3.4, 1.2, DEC)
	kr(b, 0, 1, 12.4, 10.6, 2, HJ) b:m(0, 5, 10, 7, 2.4, 4.4, HC)
	-- głowa borsuka: białe pyszczysko, dwa czarne pasy, okulary jak denka
	local h = b:at(0, -.2, 1.36, 0, 1, (p.gl or 0) - (p.prze or 0) * .6)
	h:m(0, .4, 0, 11, 9.4, 8, PAP) h:m(0, 1, 7.6, 9, 7.6, 1.2, PAP) h:m(0, 4.4, .6, 10.4, 2, 7, BO) h:m(0, -5.6, .2, 6.4, 4.6, 4, PAP) h:m(0, -8, 1, 4.6, 1.8, 2.6, PAP) h:m(0, -9, 2.4, 2.8, 1.2, 1.8, INK) h:m(-.6, -9.7, 3.3, .8, .3, .6, PAP)
	for q = -1, 1, 2 do h:m(q * 3.1, -.2, 1.4, 2.6, 9.9, 7.6, AT) h:m(q * 3.1, 1, 8.4, 2.6, 7.4, .9, AT) h:m(q * 3, -4.5, 1.8, 2.4, 1.4, 5, AT) h:m(q * 5, 1.6, 6.8, 2.8, 2, 3, BO) h:m(q * 5.2, 1.4, 9.2, 2, 1.6, 1.2, PAP) h:m(q * 5.6, 0, .2, .8, 6, 3.6, MJ) for i = 0, 1 do h:m(q * (4 + i), -7, 1.2 + i * 1.2, 2.6, .3, .3, MJ) end end
	-- czapeczka skryby z plamą
	kr(h, 0, 1, 8.6, 8.4, 1, PAL.s2dywc) kr(h, 0, 1, 9.5, 7.2, 1.6, DY) kr(h, 0, 1, 11, 3, .8, PAL.s2dywj) h:m(1.6, -1.6, 10.9, 1.8, 1.6, .4, AT) H.lina(h, 1.4, 1, 11.6, 5.4, -1.4, 8.4, -.6, 5, .7, ZLO)
	if p.usm then h:m(0, -6.2, -1, 4.6, 3, 1.4, INK) h:m(0, -7.4, -.4, 3, .6, .8, PAP) else h:m(0, -7.6, .2, 3.6, 1, .6, INK) end if p.jez then h:m(1.6, -8.4, -.6, 1.8, 2.4, 1.2, CZ) end
	local ok = h:at(0, p.lzy and -.1 or 0, p.lzy and .2 or 0, 0, 1, 0, p.krz and 18 or 0)
	for q = -1, 1, 2 do tar(ok, q * 3, -5.5, 5, 6, .9, BR) tar(ok, q * 3, -5.9, 5, 4.6, .6, PAL.s2wosk) if p.iks then H.iks(ok, q * 3, -6.4, 5, 3) elseif p.lzy then ok:m(q * 3, -6.4, 4.8, 3.2, .4, .7, INK) for i = 0, 1 do h:m(q * (3.4 + i * .8), -7 - i, 3 - ((p.lzy + i) % 3) * 1.6, 1.2, .8, 1.8, PAL.s2dachj) end else ok:m(q * 3 - q * .5, -6.4, 3.9, 1.9, .4, 2.4, INK) ok:m(q * 3 - q * .5 - .5, -6.7, 5.2, .8, .3, .8, PAP) if an == "stoi" and f == 3 then ok:m(q * 3, -6.7, 3.6, 4, .4, 3, BO) end end ok:m(q * 5.7, -2, 4.8, .7, 6, .7, BR)
		ok:at(q * .3, -.62, .82, 0, 1, 0, q * (p.zly and -24 or p.lzy and 26 or -4)):m(0, 0, 0, 4, .8, 1, INK) end ok:m(0, -5.8, 5.2, 1.4, .7, .8, BR)
	-- ręce z szerokimi rękawami
	for q = -1, 1, 2 do local r, bo = q < 0 and p.l or p.p, q < 0 and p.lb or p.pb local a = b:at(q * .56, 0, 1.18, 0, 1, r, -q * bo) a:m(0, 0, -3.4, 4, 4, 4.6, HA) a:m(0, 0, -6.4, 5, 5, 3.4, HA) a:m(0, 0, -6.8, 5.4, 5.4, .9, HC) a:m(0, 0, -8, 2.6, 2.6, 1.8, BO) a:m(0, 0, -9.8, 3, 3, 2.4, q > 0 and AT or INK) for i = -1, 1 do a:m(i * 1, -.8, -10.6, .7, .8, 1.2, PAP) end
		if q > 0 and p.pio then local d = a:at(0, 0, -.9, 0, 1, p.pio - r - (p.prze or 0)) pioro(d:at(0, 0, 0), p.pz and 7 or 9) end end
	if p.gum then gumka(o:at(0, -1.35, .02)) end
	if p.krz then for i = 0, 2 do local a = f * .8 + i * 2.1 h:m(cos(a) * 7, sin(a) * 7, 12, 1.8, 1.8, 2, i == 0 and AT or i == 1 and ZLO or AJ) end end
	return H.d(o, { prog = .55 })
end
-- po walce: płaski rysunek na stronie (kontur tuszem, krzyżyki zamiast oczu)
function M.plaski(f)
	local o = R.model(45, 2.5) local b = o:at(0, 0, .02, 0, 1, 0) local function l(x, y, w, g_, k) b:m(x, y, k == PAP and 0 or .12, w, g_, .3, k or INK) end
	l(0, 0, 15, 15, PAP) l(0, 9, 13, 10, PAP) for q = -1, 1, 2 do l(q * 7.4, 0, 1, 15) l(q * 6.4, 9.6, 1, 10) l(q * 3, 9.6, 2.4, 9.6, INK) l(q * 8.8, 2, 4, 1) l(q * 10.8, 2.6, 1, 2.4) l(q * 3.4, -8.4, 3.6, 1.6) for i = -1, 1, 2 do b:at(q * .3, 1.02, .16, i * 45):m(0, 0, 0, .8, 3.4, .3, i > 0 and CZ or CZ) end l(q * 5, 14.6, 2.6, 2.6) end l(0, 7.8, 15, 1) l(0, -7.4, 15, 1) l(0, 14.2, 12, 1) l(0, 0, 15, .8, AJ) l(2, -3, .8, 6, AJ) l(0, 6.2, 5, .8) l(0, 4.8, 2.4, 1.6)
	if f % 2 == 0 then l(0, 3.4, 1.6, 2, CZ) end
	return R.duszek(o, { prog = .5, cien = false })
end

-- ---------- rysunki z marginesu: pergamin, tusz i jeden kolor ----------
-- SIR ESCARGOT: rycerz na ślimaku. an: stoi 4, idzie 8, pcha 3
function M.slim(rot, an, f)
	local o = R.model(rot, 1.7) local s, bob = chod(an, f, .4, .6) local pc = an == "pcha" and f or -1 local e = an == "idzie" and sin(f / 8 * 2 * pi) * 1.4 or 0
	o:m(0, -1, 0, 5, 13 + e, 2.2, PE) o:m(0, -6.4 - e * .6, .4, 4.4, 4, 4.4, PE) for q = -1, 1, 2 do local r = o:at(q * .13, -.72 - e * .06, .46, 0, 1, 14, q * 14) r:m(0, 0, 0, .9, .9, 4, INK) r:m(0, 0, 3.6, 1.8, 1.8, 1.8, PAP) r:m(0, -.9, 3.9, .9, .4, 1, INK) end o:m(0, -8.6 - e * .6, 1.6, 2.4, .4, .6, INK)
	local m = o:at(0, .24, .2) for i, q in { { 11, 3.4 }, { 11.6, 4.8 }, { 8.6, 5.8 } } do tar(m:at(0, 0, .52, 90), 0, 0, 0, q[1], q[2], i == 2 and CZ or PE) end for q = -1, 1, 2 do local w = m:at(q * .29, 0, .52, 90) tar(w, 0, 0, 0, 8, .5, PAP) for i = 0, 9 do local a, r = i * .78, 3.6 - i * .34 w:m(cos(a) * r, -q * .3, sin(a) * r - .6, 1.3, .6, 1.2, INK) end end
	-- jeździec
	local b = o:at(0, .1, (11 + bob) * .1, 0, 1, pc == 0 and -14 or pc == 1 and 24 or 4) b:m(0, 0, 0, 4.6, 3.6, 4.6, PAP) b:m(0, -1.9, .6, 3, .4, 3.4, CZ) b:m(0, -2.2, 1.2, .7, .3, 2.2, PAP) b:m(0, 0, 4.4, 5, 4.6, 4.8, MJ) b:m(0, -2.4, 6.4, 4.2, .4, .9, INK) b:m(0, 0, 9, 1.4, 1.4, 1.6, CZ) for i = 0, 2 do b:m(0, i * 1.4, 10 + 1.4 - i * .8, 1.4, 1.6, 1.8, CZ) end for q = -1, 1, 2 do b:m(q * 2.4, -2, -1.4, 1.6, 4, 1.6, PAP) end
	local r = b:at(.3, 0, .3, 0, 1, pc == 0 and -60 or pc == 1 and -78 or -66) r:m(0, 0, -3.6, 1.6, 1.6, 4, PAP) local k = r:at(0, 0, -.36, 0, 1, (pc == 1 and 56 or pc == 0 and 60 or 34)) k:m(0, pc == 1 and -8 or pc == 0 and -2 or -5, -.5, 1.2, 15, 1.2, PC) k:m(0, pc == 1 and -16 or pc == 0 and -10 or -13, -.6, 1.4, 2, 1.4, INK) k:m(0, -1.6, -1.2, 3, 1.2, 3, CZ)
	return H.d(o, { prog = .5 })
end
-- HORN HARE: zając z trąbą. an: stoi 4, idzie 8 (kica), trabi 3
function M.zaj(rot, an, f)
	local o = R.model(rot, 1.7) local z, prze, tr = 0, 6, an == "trabi" and f or -1 local s = 0 if an == "idzie" then s = sin(f / 8 * 2 * pi) z = max(0, s) * 4 prze = 14 else z = 0 end
	for q = -1, 1, 2 do o:m(q * 2, -1.4, z * .8, 2.2, 6, 1.4, PAP) o:m(q * 2.3, 1, 1 + z * .8, 2.4, 3.6, 3, PE) end
	local b = o:at(0, 0, (2.6 + z) * .1, 0, 1, tr == 0 and -16 or tr == 1 and 14 or prze) b:m(0, 0, 0, 5.4, 4.8, 6.6, PAP) b:m(0, -2.6, .6, 4, .4, 5, NI) b:m(0, -2.9, 2.4, 1.4, .3, 1.4, ZLO) b:m(0, 2.6, 0, 2.4, 1.6, 2.4, PAP)
	local h = b:at(0, -.04, .66, 0, 1, tr == 1 and -20 or -4) h:m(0, 0, 0, 5.2, 5, 4.6, PAP) h:m(0, -2.8, .4, 3, 1, 2, PE) for q = -1, 1, 2 do h:m(q * 1.4, -2.6, 2.2, 1, .4, 1.4, INK) local u = h:at(q * .14, .06, .44, 0, 1, tr == 1 and -50 or -8 - s * 14, q * 10) u:m(0, 0, 0, 1.7, 1.2, 7, PAP) u:m(0, -.6, .8, .9, .3, 5.4, RJ) end if tr == 0 then for q = -1, 1, 2 do h:m(q * 2.8, -1.6, .6, 2, 2, 2, RJ) end end
	local t = h:at(0, -.3, .1, 0, 1, tr == 0 and -26 or tr >= 0 and 0 or 30) t:m(0, -3.4, 0, 1.2, 7, 1.2, ZLO) for i, r in { 2.4, 3.8, 5.6 } do t:m(0, -6.8 - i * 1, .6 - r / 2, r, 1.1, r, i == 3 and PAL.zlotoc or ZLO) end t:m(0, -10.5, -1.4, 4, .4, 4, INK) t:m(0, -3.8, -3, .5, 4, 3.2, CZ) for q = -1, 1, 2 do b:at(q * .3, -.1, .56, 0, 1, -80, -q * -12):m(0, 0, -4, 1.5, 1.5, 4.4, PE) end
	return H.d(o, { prog = .5 })
end
-- LEGGY COD: ryba na ludzkich nogach. an: stoi 4, idzie 8, skok 3
function M.ryb(rot, an, f)
	local o = R.model(rot, 1.65) local s, bob = chod(an, f, .5, 1.2) local sk = an == "skok" and f or -1 local t = sk == 1 and 60 or sk == 2 and 84 or sk == 0 and -20 or 0
	for q = -1, 1, 2 do if t > 50 then o:at(q * .17, .5, .24, 0, 1, -60 + q * 16):m(0, 0, -5, 1.4, 1.4, 5, PE) else o:m(q * 1.7, -s * q * 2.4 - 1, max(0, s * q) * 1.8, 2, 4, 1.2, CZ) o:m(q * 1.7, -s * q * 2, 1 + max(0, s * q) * 1.4, 1.3, 1.3, 4, PE) end end
	local b = o:at(0, t > 50 and .2 or 0, (t > 50 and 3 or 4.4 + bob) * .1, 0, 1, t, an == "idzie" and s * 8 or 0)
	for i, q in { { 4.4, 3 }, { 6.2, 3.8 }, { 6.8, 4.2 }, { 6.4, 4 }, { 5, 3.4 }, { 3, 2.6 } } do b:m(0, 0, (i - 1) * 2, q[1], q[2], 2.05, i % 2 == 0 and PAL.s2dachj or PAP) end
	b:m(0, 0, -2.6, 1.6, 6, 2.8, NI) b:m(0, 3, 4, 1, 2.4, 5, NI) for q = -1, 1, 2 do oko(b, q * 1.9, -2.2, 7.6, 2, 2.2, an == "stoi" and f == 3) b:at(q * .36, 0, .5, 0, 1, 0, -q * (30 + s * 20 * q + (sk >= 0 and 40 or 0))):m(0, 0, -3.4, .8, 2, 4, NI) end b:m(0, -2.2, 10.6, 2.6, 1.4, sk == 1 and 2 or 1, CZ) b:m(0, -2.4, 10.8, 1.4, 1.4, sk == 1 and 1.4 or .5, INK)
	for i = 0, 2 do b:m((i - 1) * 1.8, -2.2, 3 + i % 2 * 1.6, 1, .3, .8, AJ) end
	return H.d(o, { prog = .5 })
end

-- ---------- pociski i rzeczy na arenie ----------
local POC, ILE = M.POC, M.ILE
function POC.s2kap(f) local o = R.model(45, 2.1) local s = f % 2 * .6 kula(o, 0, 0, 0, 6 + s, AT, AJ) o:m(0, 0, 5.4, 2, 2, 2, AT) o:m(0, 0, 7, 1, 1, 1.6, AT) o:m(-1.4, -2.8, 3, 1.2, .5, 1.4, PAP) return R.duszek(o, { prog = .5 }) end ILE.s2kap = 2
function POC.s2okr(f) local o = R.model(f * 45, 1.5) o:m(0, 0, 0, 1.8, 3, 1, f % 2 == 0 and RJ or PAL.s2dywj) return R.duszek(o, { prog = .4, cien = false }) end ILE.s2okr = 4
-- plama na ekranie: r = 0..2, f = 0..3 (chlapnięcie, cała, spływa, znika)
local function plama(r, f) local o = R.model(45, 3) local k = ({ .6, 1, .9, .55 })[f + 1] for i = 0, 6 do local a, d = i * .9 + r * 2.1, (3 + (i * 7 + r * 3) % 4) * k H.tar(o, cos(a) * d, 0, 12 + sin(a) * d, (5 - i % 3) * k, .6, AT) end H.tar(o, 0, 0, 12, 10 * k, .6, AT) for i = 0, 2 do local l = (f == 2 and 7 or f == 3 and 4 or 2) + (i * 5 + r) % 3 o:m((i - 1) * 3 * k, 0, 12 - 3 * k - l, 1.6 * k, .6, l + 1, AT) end o:m(-2.4 * k, -.6, 14 * 1, 2 * k, .3, 1.4 * k, AJ) return R.duszek(o, { prog = 1, hatch = false, cien = false }) end
for r = 0, 2 do POC["s2plm" .. r] = function(f) return plama(r, f % 4) end ILE["s2plm" .. r] = 4 end
-- ozdobne litery: tabliczka z inicjałem
local LIT = { A = { ".#.", "#.#", "###", "#.#", "#.#" }, B = { "##.", "#.#", "##.", "#.#", "##." }, C = { ".##", "#..", "#..", "#..", ".##" }, D = { "##.", "#.#", "#.#", "#.#", "##." }, E = { "###", "#..", "##.", "#..", "###" }, F = { "###", "#..", "##.", "#..", "#.." }, G = { ".##", "#..", "#.#", "#.#", ".##" } }
M.KOL = { "A", "B", "C", "D", "E", "F", "G" }
local function litera(z, f) -- f: 0 i 1 stoi (buja się), 2 świeci się
	local nr = table.find(M.KOL, z) local k = ({ CZ, NI, PAL.s2szzi, PAL.s2szfi })[nr % 4 + 1] local o = R.model(45, 3) kr(o, 0, 0, 0, 9, .8, AT) local b = o:at(0, 0, .06, 0, 1, 0, f == 1 and 3 or f == 0 and -3 or 0)
	b:m(0, 0, 0, 12, 2, 13.6, ZLO) b:m(0, -.5, .8, 10.6, 1.8, 12, f == 2 and WO or k) for q = -1, 1, 2 do for u = 0, 1 do b:m(q * 5.6, -.8, u * 12, 2, 2, 2, PAL.zlotoc) end end for i, w in LIT[z] do for j = 1, 3 do if w:sub(j, j) == "#" then b:m((j - 2) * 2.7, -1.8, 11 - i * 2.05, 2.75, .8, 2.1, f == 2 and CZ or PAP) end end end
	return R.duszek(o, { prog = .55 })
end
for _, z in M.KOL do POC["s2li" .. z] = function(f) return litera(z, f % 3) end ILE["s2li" .. z] = 3 end
-- szkic, który zaraz ożyje: r = 1 ślimak, 2 zając, 3 ryba; f = 0..3 ile narysowane
local function szkic(r, f) local o = R.model(45, 2) local P = ({ { { 0, 0, 9 }, { 0, 0, 5 }, { -7, -3, 4 } }, { { 0, -2, 7 }, { 0, 4, 6 }, { -1.6, 9, 2 }, { 1.6, 9, 2 } }, { { 0, 0, 8 }, { 0, -6, 3 }, { 0, 6, 4 } } })[r] for i, q in P do for j = 0, floor(12 * min(1, max(0, (f + 1) - (i - 1) * .8))) do local a = j / 12 * 2 * pi o:m(q[1] + cos(a) * q[3], q[2] + sin(a) * q[3], 0, 1.5, 1.5, .4, j % 4 == 0 and CZ or INK) end end return R.duszek(o, { prog = 1, hatch = false, cien = false }) end
for r = 1, 3 do POC["s2szk" .. r] = function(f) return szkic(r, f % 4) end ILE["s2szk" .. r] = 4 end
-- pulpit z księgą ze sceny wejścia; f 0 cała strona, 1 kleks
function POC.s2pulp(f) local o = R.model(45, 2.5) o:m(0, 0, 0, 12, 9, 1.4, DEC) for q = -1, 1, 2 do o:m(q * 5, 0, 1, 1.6, 7, 11, DE) end o:m(0, 0, 9, 12, 7, 2, DE) local b = o:at(0, 0, 1.2, 0, 1, -24) b:m(0, 0, 0, 14, 10, 1.4, DEJ) b:m(0, 0, 1.2, 12.4, 8.6, .8, DY) for q = -1, 1, 2 do b:m(q * 3, 0, 1.8, 5.8, 7.8, .8, PE) for i = -1, 1 do b:m(q * 3, i * 2, 2.5, 4, .6, .3, AJ) end end b:m(-4.4, 2.2, 2.6, 1.6, 1.8, .3, CZ) if f % 2 == 1 then kr(b, 2.8, -.6, 2.6, 6, .4, AT) kr(b, 5, 1.6, 2.6, 2.4, .4, AT) end kr(o, 5.4, -2.4, 13.4, 3, 2.4, AT) kr(o, 5.4, -2.4, 15.6, 2, .8, BR) return R.duszek(o, { prog = .55 }) end ILE.s2pulp = 2
-- zgnieciona kartka
function POC.s2kulk(f) local o = R.model(f * 45, 1.8) local b = o:at(0, 0, .3, 0, 1, f * 30) kula(b, 0, 0, -3, 6, PE, WO) b:m(1.6, -1, .4, 2.6, 2.2, 2, PC) b:m(-1, -2.6, -1, 2, .6, .6, AJ) return R.duszek(o, { prog = .5 }) end

M.WYG = {
	s2skr = { f = M.skryba, n = { stoi = 4, idzie = 8, pisze = 4, rysuje = 2, chlapie = 3, gumka = 2, litera = 2, podpis = 4, ryczy = 4, oglusz = 4, placze = 4 }, osiem = { pisze = true, rysuje = true, chlapie = true, gumka = true, litera = true, podpis = true, ryczy = true, oglusz = true, placze = true } },
	s2slim = { f = M.slim, n = { stoi = 4, idzie = 8, pcha = 3 }, osiem = { pcha = true }, st = { s2pcha = function(w) return "pcha", w.t < .5 and 0 or w.t < .8 and 1 or 2 end } },
	s2zaj = { f = M.zaj, n = { stoi = 4, idzie = 8, trabi = 3 }, osiem = { trabi = true }, st = { s2trabi = function(w) return "trabi", w.t < .5 and 0 or w.t < 1.5 and 1 or 2 end } },
	s2ryb = { f = M.ryb, n = { stoi = 4, idzie = 8, skok = 3 }, osiem = { skok = true }, st = { s2rskok = function(w) return "skok", w.t < .25 and 0 or w.t < .8 and 1 or 2 end } },
}
return M
