--!native
--!optimize 2
-- DRAGON'S CRAG, część trzecia: wygląd SCORCHIBALDA (stary smok z monoklem, wąsami i szlafmycą), jego balist, kółek z dymu i złota. Walka jest w Sre4b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre4n)
local M = { POC = {}, ILE = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZC, ZJ = PAL.tusz, PAL.papier, PAL.s4zlo, PAL.s4zloc, PAL.s4zloj
local A, C, J, BR, BC, BL, BD, KO = PAL.s4smo, PAL.s4smoc, PAL.s4smoj, PAL.s4brz, PAL.s4brzc, PAL.s4blo, PAL.s4bloc, PAL.s4kos
local kr, tar, walec, iks, reka, lina, chod, dus = H.kr, H.tar, H.walec, H.iks, H.reka, H.lina, H.chod, H.d

-- skrzydło: sk = podniesienie, zg = zgięcie w łokciu; błona wisi pasami pod kością
local function skrzydlo(b, q, sk, zg, wz)
	local w = b:at(q * .56, .34, 1.24, 0, 1, wz or 0, -q * sk) w:m(q * 6, 0, 0, 13, 2.4, 2.4, C) w:m(q * 12.4, 0, .4, 2.6, 2.8, 3, A) w:m(q * 12.6, -1, 2.8, 1.2, 1.4, 2.4, KO)
	for i = 0, 3 do local dl = 8 + i * 1.4 w:m(q * (1.8 + i * 3), .5, .4 - dl, 3.1, .9, dl, i % 2 == 0 and BL or BD) end
	local z = w:at(q * 1.26, 0, .1, 0, 1, 0, q * zg) z:m(q * 6.4, 0, 0, 13, 1.9, 1.9, C) for i = 0, 3 do local dl = 11.6 - i * 2.5 z:m(q * (1.6 + i * 3), .5, .4 - dl, 3.1, .9, dl, i % 2 == 0 and BL or BD) z:m(q * (3 + i * 3), .2, -dl * .9, .8, 1.2, dl * .9, C) end z:m(q * 13.4, 0, -.6, 2, 1.4, 1.6, KO)
end
local function zlozone(b, q, k) local w = b:at(q * .66, .5, 1.16, 0, 1, 14, q * (10 + (k or 0))) w:m(q * .6, 0, -7, 2.2, 2.6, 17, C) w:m(q * .8, 0, 9.4, 2.8, 3, 2.6, A) w:m(q * .8, -.8, 11.6, 1.2, 1.4, 2.4, KO) for i = 0, 2 do w:m(q * .8, 2.6 + i * 2.4, -8 + i * 1.6, 1.3, 2.5, 15 - i * 3.6, i % 2 == 0 and BL or BD) end end
-- ogon z krzywej; na końcu grot
local function ogon(b, p) local n = 16 for i = 0, n do local e = i / n local q = 1 - e local function w(k) return q * q * q * p[1][k] + 3 * q * q * e * p[2][k] + 3 * q * e * e * p[3][k] + e * e * e * p[4][k] end local x, y, z = w(1), w(2), w(3) local s = 8.4 - e * 5.6 b:m(x, y, z - s / 2, s, s, s, i % 4 == 3 and C or A) if i % 2 == 0 and i < n then b:m(x, y, z + s / 2 - .4, 1.4, 1.8, 2.6 - e * 1.2, KO) end if i == n then b:m(x, y, z - .8, 6.4, 6.4, 1.8, C) b:m(x, y, z - .6, 3, 9, 1.6, C) end end end

-- sterta złota pod śpiącym
local function sterta(o, f, k) kr(o, 0, 0, 0, 34 * k, 2.4, ZC) kr(o, 0, 0, 2.2, 28 * k, 2.4, ZL) kr(o, 0, 1, 4.4, 20 * k, 2, ZL) for i = 0, 15 do local a = i * 2.4 local r = (8 + i * .7) * k o:m(cos(a) * r, sin(a) * r, 4 - i * .16, 2.4, 2.2, .8, i % 3 == 0 and ZJ or ZL) end o:m(-12 * k, -6 * k, 2, 3.4, 3.4, 4, PAL.srgraj) o:m(12 * k, -5 * k, 2.4, 3, 3, 3.4, PAL.s4law) kr(o, 9 * k, -9 * k, 2.4, 4.4, 1, ZJ) kr(o, 9 * k, -9 * k, 3.2, 2, 3, ZL) kr(o, 9 * k, -9 * k, 6, 4.6, 2, ZL) end

-- an: stoi 4, idzie 8, gryz 4, skrz 3 (prawe skrzydło w bok), ogo 3 (ogonem za siebie), lot 4, lezy 2 (na grzbiecie), zieje 4 (0 nabiera), wieje 4 (dmie skrzydłami), zgarnia 3, dym 3 (puszcza kółka), spi 2, budzi 2, krzyk 4, chora 2 (kaszle)
function M.smok(rot, an, f)
	local o = R.model(rot, 2.35)
	local s, bob, prze, s1, s2, gl, gs, pysk, l, p = 0, 0, -4, 14, 16, 0, 0, 0, -44, -44
	local sk, oczy, czapka, noga, war = nil, 0, false, 0, 0 -- oczy: 0 spokojne, 1 wściekłe, 2 zamknięte, 3 krzyżyki, 4 wielkie
	local Og = { { 0, 7, 3 }, { 2, 21, -2 }, { 16, 24, 0 }, { 24, 12, 4 } }
	if an == "gryz" then prze = ({ -22, 26, 24, 6 })[f + 1] s1 = ({ -14, 44, 40, 20 })[f + 1] s2 = ({ -8, 30, 26, 18 })[f + 1] gl = ({ 6, -46, -44, -20 })[f + 1] pysk = ({ 34, 30, 0, 0 })[f + 1] oczy = 1 l = f == 0 and -110 or -60 p = l bob = f == 0 and 1 or 0
	elseif an == "skrz" then sk = ({ { 62, 10 }, { 4, -8 }, { -16, -4 } })[f + 1] prze = 4 gs = ({ -30, -50, -40 })[f + 1] oczy = 1 pysk = f == 1 and 20 or 0
	elseif an == "ogo" then gs = ({ 20, 70, 50 })[f + 1] prze = 10 oczy = 1 Og = ({ { { 0, 7, 3 }, { -2, 22, 4 }, { -22, 22, 12 }, { -30, 6, 14 } }, { { 0, 7, 2 }, { 2, 24, -1 }, { 0, 36, -1 }, { -2, 50, 0 } }, { { 0, 7, 3 }, { 4, 22, -1 }, { 24, 30, 0 }, { 38, 24, 2 } } })[f + 1]
	elseif an == "lot" then prze = 58 s1, s2, gl = -20, -18, -14 local u = ({ 46, 14, -26, 6 })[f + 1] sk = { u, u * .7 } bob = ({ 6, 8, 11, 8 })[f + 1] l, p = 16, 16 noga = 1 oczy = 1 pysk = 14 Og = { { 0, 7, 3 }, { 0, 12, -10 }, { f - 1.5, 14, -22 }, { 1.5 - f, 10, -32 } }
	elseif an == "lezy" then prze = -84 s1, s2, gl = 10, -20, -20 bob = 4 noga = 2 oczy = 3 pysk = 24 l, p = -150 + f * 16, -150 - f * 16 Og = { { 0, 7, 3 }, { 4, 10, -8 }, { 14, 8, -14 }, { 22, 2 + f, -10 } }
	elseif an == "zieje" then prze = ({ -24, 10, 12, 10 })[f + 1] s1 = ({ -20, 30, 32, 30 })[f + 1] s2 = ({ -14, 22, 24, 22 })[f + 1] gl = ({ 20, -34, -36, -34 })[f + 1] pysk = f == 0 and 8 or 34 + f oczy = f == 0 and 2 or 1 war = f == 0 and 1 or 0
	elseif an == "wieje" then local u = ({ 66, 30, -10, 26 })[f + 1] sk = { u, u * .6 + 6 } prze = ({ -14, -4, 10, 0 })[f + 1] oczy = 1 bob = f == 2 and 1.4 or 0 l, p = -70, -70
	elseif an == "zgarnia" then prze = ({ -14, 24, 16 })[f + 1] s1, s2, gl = 10, 14, -14 l = ({ -140, -66, -84 })[f + 1] p = l oczy = 1 pysk = f == 1 and 22 or 0
	elseif an == "dym" then prze = ({ -16, 2, 0 })[f + 1] s1 = ({ -8, 20, 18 })[f + 1] gl = ({ 6, -16, -14 })[f + 1] pysk = ({ 0, 16, 12 })[f + 1] oczy = f == 0 and 2 or 0 l = -100 p = -30
	elseif an == "spi" then prze = 34 s1, s2, gl = 40, 34, -70 oczy = 2 czapka = true noga = 3 bob = 2 + f * .6 l, p = -84, -84 pysk = f * 6
	elseif an == "budzi" then prze = 16 s1, s2, gl = 20, 14, -34 oczy = f == 0 and 5 or 4 czapka = true noga = 3 bob = 2 l, p = -70, f == 1 and -150 or -70
	elseif an == "krzyk" then prze = -16 s1, s2, gl = -6, -4, 8 pysk = 34 + f % 2 * 5 oczy = 1 sk = { 40 + f % 2 * 8, 20 } l, p = -120 - f % 2 * 10, -120 + f % 2 * 10 bob = f % 2 * .5
	elseif an == "chora" then prze = 14 + f * 8 s1, s2, gl = 24, 20, -30 oczy = 3 pysk = f * 22 l, p = -20, -100
	else s, bob = chod(an, f, .6, 1.6) l, p = l + s * 18, p - s * 18 if an == "idzie" then prze = 2 gs = s * 4 Og[4][1] += s * 5 Og[3][1] += s * 3 else gl = -bob * 2 end end
	if an == "spi" or an == "budzi" then sterta(o, f, 1) o = o:at(0, .1, .5) end
	-- nogi
	if noga == 0 then for q = -1, 1, 2 do local u, z = -s * q * 3.6, max(0, s * q) * 3.4 o:m(q * 6, u + 1, z + 2, 6.4, 8, 7.4, A) o:m(q * 6.2, u - 1.6, z, 6.6, 9.6, 2.8, C) for i = -1, 1 do o:m(q * 6.2 + i * 2.1, u - 6.8, z, 1.5, 2, 1.7, KO) end o:m(q * 8.4, u + 1, z + 4.4, 2, 5, 4, J) end end
	local b = o:at(0, 0, (4 + bob) * .1, 0, 1, prze, an == "idzie" and s * 3 or 0)
	if noga == 1 or noga == 2 then for q = -1, 1, 2 do local a = b:at(q * .56, noga == 1 and .1 or -.2, .12, 0, 1, noga == 1 and 20 or -40 + q * 8) a:m(0, 0, -8, 5.4, 5.6, 8.4, A) a:m(0, -1, -10.4, 5.8, 7.6, 2.8, C) for i = -1, 1 do a:m(i * 1.9, -5, -10.4, 1.3, 1.6, 1.6, KO) end end elseif noga == 3 then for q = -1, 1, 2 do o:m(q * 9, -2, 0, 6, 10, 4.6, A) o:m(q * 9, -7.6, 0, 6, 4, 2.6, C) end end
	-- brzuch jak gruszka, na nim pasy
	kr(b, 0, .4, 0, 17, 4, A) kr(b, 0, .2, 3.6, 18.4, 5, A) kr(b, 0, .4, 8.4, 15.6, 4, A) kr(b, 0, .6, 12, 11.6, 2.6, A)
	b:m(0, -7.6, .8, 11, 3, 11.6, war == 1 and PAL.s4lawj or BR) b:m(0, -9, 2, 8.4, 1.4, 8, war == 1 and PAL.s4law or BR) for i = 0, 3 do b:m(0, -8.6, 1.8 + i * 2.7, 10, 1.6, .6, BC) end
	for i = 0, 4 do b:m(0, 8 - i * 1.2, 2.4 + i * 2.9, 1.8, 3, 3, KO) end for i = 0, 5 do b:m(({ -8, 8.2, -7.6, 7.8, -8.6, 8.4 })[i + 1], ({ 1, 2, 4, -2, -2, 5 })[i + 1], 3 + i * 1.5, 1.2, 2, 2, i % 2 == 0 and C or J) end
	if sk and an == "skrz" then zlozone(b, -1) skrzydlo(b, 1, sk[1], sk[2], ({ 0, -30, -46 })[f + 1]) elseif sk then for q = -1, 1, 2 do skrzydlo(b, q, sk[1], sk[2], an == "wieje" and ({ 20, 0, -34, -10 })[f + 1] or 0) end elseif an == "lezy" then for q = -1, 1, 2 do skrzydlo(b, q, 8 - f * 6, -14) end else for q = -1, 1, 2 do zlozone(b, q, an == "spi" and 16 or 0) end end
	ogon(b, Og)
	for q = -1, 1, 2 do local d = reka(b, q, 7.4, 11, q > 0 and p or l, 12, A, C, 3, 4.6) for i = -1, 1 do d:m(i * 1.1, -.6, -2.6, .8, 1, 1.8, KO) end end
	-- szyja
	local k1 = b:at(0, -.16, 1.36, 0, 1, s1) k1:m(0, 0, -1, 9.4, 9, 6, A) k1:m(0, -4.2, -.6, 6.4, 1.6, 5.4, BR) k1:m(0, 5, 1.4, 1.6, 2, 2.6, KO)
	local k2 = k1:at(0, 0, .46, 0, 1, s2) k2:m(0, 0, -.6, 8, 7.8, 5.8, A) k2:m(0, -3.8, -.4, 5.6, 1.4, 5, BR) k2:m(0, 4.4, 1.2, 1.6, 2, 2.4, KO)
	-- głowa: rogi, brwi, wąsy, bródka, monokl
	local h = k2:at(0, -.08, .5, gs, 1, gl - (an == "stoi" and 26 or an == "idzie" and 28 or 0))
	h:m(0, .4, 0, 11, 10, 8, A) h:m(0, .8, 7.6, 8.4, 7.4, 1.4, A) h:m(0, -7.4, 1.4, 8.4, 7.6, 4.6, A) h:m(0, -10.6, 3, 7.4, 2, 3.4, J) for q = -1, 1, 2 do h:m(q * 2, -11.7, 4.6, 1.5, .5, 1.3, INK) end
	local z = h:at(0, -.2, .12, 0, 1, pysk) z:m(0, -4.6, -2, 7.8, 9.4, 2.4, C) z:m(0, -6, -.2, 6, 6.4, .7, PAL.srher) for q = -1, 1, 2 do z:m(q * 3, -8.6, .2, 1, 1, 1.5, PAP) end z:m(0, -8.4, -4.8, 3.4, 1.8, 3.4, PAP) z:m(0, -8.4, -6.8, 1.6, 1.4, 2.4, PAP)
	for q = -1, 1, 2 do
		h:m(q * 2.4, -11.4, .9, 4.4, 1.6, 1.9, PAP) h:m(q * 5.2, -11, -.9, 1.9, 1.5, 3, PAP) h:m(q * 6.4, -10.8, -2.4, 1.3, 1.3, 2.4, PAP) -- wąsy
		local r = h:at(q * .4, .36, .8, 0, 1, -34, q * 16) r:m(0, 0, 0, 2.6, 2.8, 4.6, KO) r:at(0, 0, .42, 0, 1, 26):m(0, 0, 0, 1.8, 2, 4.4, PAL.s4kosc) h:at(q * .56, .2, .4, 0, 1, 0, q * 70):m(0, 0, 0, 1.2, 4, 4.2, BL)
		local ex = q * 3 if oczy == 3 then iks(h, ex, -5.2, 7.4, 3.4) elseif oczy == 2 or oczy == 5 and q < 0 then h:m(ex, -5, 5.8, 3.4, .6, .9, INK) h:m(ex, -5, 6.6, 3.4, .5, 1.8, C) else local w = oczy == 4 and 4.2 or 3.4 h:m(ex, -4.8, 5.4, w, .8, w, PAP) h:m(ex - q * .5, -5.3, 5.6, 1.6, .5, 2.4, INK) h:m(ex - q * .8, -5.6, 7.1, .7, .3, .8, PAP) end
		h:at(ex * .1, -.46, .96 + (oczy == 4 and .14 or 0), 0, 1, 0, oczy == 1 and -q * 20 or q * 8):m(0, 0, -.6, 4.8, 1.8, 1.8, PAP) h:m(q * 5.8, -4.2, 7.6, 1.6, 1.4, 2.8, PAP)
	end
	if not czapka and oczy ~= 3 then tar(h, 3, -6.2, 7.2, 5.6, .5, ZL) tar(h, 3, -6.4, 7.2, 4.4, .4, PAL.srnie4) h:m(3 - .6, -6.8, 5.8, 1.6, .3, 2.6, INK) h:m(1.9, -7, 7.6, 1, .3, 1, PAP) lina(h, 5.6, -5.6, 6, 6.4, -1, -2, 1, 5, .6, ZL) end
	if czapka then kr(h, 0, .8, 8, 9.4, 1.8, PAP) kr(h, 0, 1, 9.6, 8, 2.4, PAL.srgra) local t = h:at(0, .1, 1.18, 0, 1, 0, 34) kr(t, 0, 0, 0, 6, 3, PAL.srgraj) t = t:at(0, 0, .28, 0, 1, 0, 40) kr(t, 0, 0, 0, 4.4, 3.4, PAL.srgra) t = t:at(0, 0, .32, 0, 1, 0, 40) kr(t, 0, 0, 0, 3, 3, PAL.srgraj) H.kula(t, 0, 0, 2.6, 3, PAP, PAP) end
	return dus(o, { prog = .55 })
end

-- ---------- balista: f 0 pod plandeką, 1 naładowana, 2 naładowana i mruga, 3 po strzale ----------
function M.balista(r, f)
	local o = R.model(r * 45, 1.75) for q = -1, 1, 2 do tar(o:at(q * .5, .1, 0, 90), 0, 0, 3, 6, 1.4, PAL.srdrec) tar(o:at(q * .5, .1, 0, 90), 0, -.3, 3, 2, 1.4, PAL.srzelj) o:m(q * 2.4, 2, 2, 1.6, 12, 1.6, PAL.srdre) end o:m(0, 2, 3, 9, 2, 1.6, PAL.srdrec) o:m(0, 0, 3.4, 3, 3, 5, PAL.srdre)
	if f == 0 then o:m(0, 0, 5.6, 12, 14, 2.2, PAL.srtyn) o:m(0, 0, 7.6, 7, 13, 1.8, PAL.srtync) for i = -1, 1, 2 do o:m(i * 5.6, 0, 3, 1, 13.4, 3, PAL.srtync) end lina(o, -6, -3, 7, 6, -3, 7, -1.6, 8, .8, PAL.srdre) return R.duszek(o, { prog = .5, hatch = true }) end
	local b = o:at(0, 0, .86, 0, 1, -14) b:m(0, 0, 0, 2.6, 16, 1.8, PAL.srdrej) b:m(0, 7, 1, 3.4, 2, 2.4, PAL.srzel)
	for q = -1, 1, 2 do local a = b:at(q * .1, -.66, .06, q * (f == 3 and 14 or 26)) a:m(q * 4.4, 0, 0, 8.4, 1.8, 1.8, PAL.srdre) a:m(q * 8.4, 0, -.2, 1.4, 2.2, 2.2, PAL.srzelj) end
	if f == 3 then lina(b, -8, -4, 1, 8, -4, 1, 0, 9, .7, PAL.srtyn) else lina(b, -8, -3, 1, 0, 5, 1.6, 0, 6, .7, PAL.srtyn) lina(b, 8, -3, 1, 0, 5, 1.6, 0, 6, .7, PAL.srtyn) b:m(0, -2, 1.8, 1.3, 17, 1.3, PAL.srdrej) b:m(0, -11, 1.4, 2.4, 3, 2.2, f == 2 and PAP or PAL.srzelj) b:m(0, -13, 1.8, 1.2, 2, 1.4, f == 2 and PAP or PAL.srzelj) b:m(0, 5.4, 1.6, 3.4, 2.6, 1.8, PAL.srher) end
	if f == 2 then b:m(0, -.6, 5.6, 1.8, 1.8, 5, ZJ) b:m(0, -.6, 3.4, 1.8, 1.8, 1.4, ZJ) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- wielki bełt w locie, r z 16 kierunków
function M.beltW(r) local o = R.model(r * 22.5, 1.9) local b = o:at(0, 0, .3, 0, 1, -18) b:m(0, 0, 0, 1.4, 17, 1.4, PAL.srdrej) b:m(0, -9.4, -.4, 2.6, 3.4, 2.2, PAL.srzelj) b:m(0, 7.4, -.6, 3.6, 3, 2.6, PAL.srher) lina(b, 0, 9, .6, 0, 20, -2, 2, 8, 1, PAL.srzelj, PAL.srzel) return R.duszek(o, { prog = .45, hatch = false }) end
-- kółko z dymu: f rośnie
function M.kolko(f) local o = R.model(45, 1.5 + f * .42) for i = 0, 13 do local a = i * pi / 7 + f * .2 local k = 2.6 + (i + f) % 3 * .5 o:m(cos(a) * 7.6, sin(a) * 7.6, 0, k, k, k * .8, (i + f) % 3 == 0 and PAP or PAL.s4par) end return R.duszek(o, { prog = .7, hatch = false }) end
-- płonąca kępa, którą popycha wiatr
function M.plon(f) local o = R.model(45, 2.1) kr(o, 0, 0, 0, 7.6, .8, PAL.s4wegc) for i = 0, 4 do local a = i * 1.257 + f * .7 local w = 2.6 + (i + f) % 3 * .5 local z = 3 + (i * 2 + f) % 4 * 1.3 o:m(cos(a) * 2.2, sin(a) * 2.2, .4, w, w, z, PAL.s4law) o:m(cos(a) * 1.8, sin(a) * 1.8 - .3, .4, w * .6, w * .7, z * .7, PAL.s4lawj) end o:m(0, 0, .4, 3, 3, 6.4 + f % 2 * 1.4, PAL.s4lawj) o:m(0, -.6, .4, 1.6, 2, 4, PAP) return R.duszek(o, { prog = .7, hatch = false }) end
-- fala złota: grzebień z monet, r z 16 kierunków
function M.falaZ(r, f) local o = R.model(r * 22.5, 1.7) for i = -2, 2 do local z = 3.4 + (i + f) % 3 * 1.4 - abs(i) * .5 o:m(i * 3, abs(i) * 1.6, 0, 3.4, 4.6, z, (i + f) % 2 == 0 and ZL or ZC) o:m(i * 3, abs(i) * 1.6 - 1.6, z, 2.4, 2.4, .9, ZJ) end o:m(-3 + f * 2, -2, 6 + f % 2, 2, 1, 2, ZJ) o:m(4 - f * 2, 0, 5 + f % 2 * 1.6, 1.8, 1, 1.8, ZL) return R.duszek(o, { prog = .5, hatch = false }) end
-- roztopione złoto: 0-1 płynie, 2 zastyga
function M.stop(f) local o = R.model(f * 40, 1.7) kr(o, 0, 0, 0, 13, f == 2 and 1.2 or .8, ZC) kr(o, 0, 0, .7, 10, .5, f == 2 and ZL or PAL.s4lawj) if f < 2 then o:m(2, -1, 1, 3, 3, 1.2 + f, ZJ) o:m(-2.6, 1.6, 1, 2.2, 2.2, 1.8 - f, PAP) else o:m(1, 0, 1.6, 5, 1.2, .3, ZJ) end return R.duszek(o, { prog = .7, hatch = false, cien = false }) end
function M.dukat(f) local o = R.model(45 + f * 45, 2) tar(o, 0, 0, 1.8, 3.6, .8, ZL) tar(o, 0, -.4, 1.8, 2, .5, ZJ) return R.duszek(o, { prog = .4, hatch = false }) end
function M.zet(f) local o = R.model(45, 1.3) local k = 1 + f * .35 o:m(0, 0, 0, 5 * k, 1, 1.2 * k, PAP) o:m(0, 0, 4 * k, 5 * k, 1, 1.2 * k, PAP) for i = 0, 2 do o:m((-1.4 + i * 1.4) * k, 0, (1 + i) * k, 1.6 * k, 1, 1.2 * k, PAP) end return R.duszek(o, { prog = .9, hatch = false, cien = false }) end
function M.monokl(f) local o = R.model(45, 1.8) local b = o:at(0, 0, .3, 0, 1, f * 45) tar(b, 0, 0, 0, 5.4, .6, ZL) tar(b, 0, -.2, 0, 4.2, .5, PAL.srnie4) b:m(.4, -.6, -1.4, .5, .3, 3, INK) return R.duszek(o, { prog = .5, hatch = false }) end

M.POC = { s4kolko = M.kolko, s4plon = M.plon, s4stop = M.stop, s4dukat = M.dukat, s4zet = M.zet, s4monokl = M.monokl }
M.ILE = { s4kolko = 6, s4plon = 4, s4stop = 3, s4dukat = 8, s4zet = 3, s4monokl = 8 }
for r = 0, 15 do M.POC["s4beW" .. r] = function() return M.beltW(r) end M.ILE["s4beW" .. r] = 1 M.POC["s4faZ" .. r] = function(f) return M.falaZ(r, f % 3) end M.ILE["s4faZ" .. r] = 3 end
for r = 0, 7 do M.POC["s4bal" .. r] = function(f) return M.balista(r, f) end M.ILE["s4bal" .. r] = 1 end
M.WYG = {
	s4smok = { f = M.smok, n = { stoi = 4, idzie = 8, gryz = 4, skrz = 3, ogo = 3, lot = 4, lezy = 2, zieje = 4, wieje = 4, zgarnia = 3, dym = 3, spi = 2, budzi = 2, krzyk = 4, chora = 2 }, osiem = { idzie = true, lezy = true, zieje = true, wieje = true, dym = true, spi = true, budzi = true, krzyk = true, chora = true, stoi = true, skrz = true, ogo = true }, nie = { budzi = true, chora = true } },
	s4balw = { f = function(rot, _, f) return M.balista(floor(rot / 45 + .5) % 8, 1 + f) end, n = { stoi = 2 }, osiem = true },
}
return M
