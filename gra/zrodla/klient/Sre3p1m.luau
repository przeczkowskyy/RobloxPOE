--!native
--!optimize 2
-- PROFESSOR FIZZWICK: wygląd. Szczur alchemik w wielkich goglach i fartuchu, z rozwianymi włosami i miedzianym kociołkiem pary na plecach; do tego kolby, probówki i jego kocioł na nóżkach. Walka jest w Sre3p1b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = { POC = {}, ILE = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local FU, FJ, FC, SK, TJ, TC, TY = PAL.s3sier, PAL.s3sierj, PAL.s3sierc, PAL.s3skora, PAL.s3tynkj, PAL.s3tynkc, PAL.s3tynk
local MI, MJ, MC, ZE, ZJ, BE, BJ = PAL.s3mied, PAL.s3miedj, PAL.s3miedc, PAL.s3zel, PAL.s3zelj, PAL.s3bel, PAL.s3belj
local RE, RD, AJ, SS, ST, LEN = PAL.s3dact, PAL.s3dactc, PAL.s3alaj, PAL.s3staj, PAL.s3sta, PAL.s3len
local KOL = { PAL.s3cze, PAL.s3nie, PAL.s3zol, PAL.s3fio, PAL.s3zii, PAL.s3okno } -- czerwony, niebieski, żółty; skutki: fiolet (wybuch), zieleń (mróz), złoto (ogień)
M.KOL = KOL
local kr, tar, kula = H.kr, H.tar, H.kula

-- kolba z płynem: k = wielkość, c = barwa
local function kolba(o, x, y, z, k, c) kr(o, x, y, z, 3.6 * k, 1 * k, c) kr(o, x, y, z + .9 * k, 4.6 * k, 1.8 * k, c) kr(o, x, y, z + 2.6 * k, 3.6 * k, .9 * k, SS) kr(o, x, y, z + 3.4 * k, 1.7 * k, 2 * k, SS) kr(o, x, y, z + 5.2 * k, 2.3 * k, .6 * k, LEN) o:m(x - 1.1 * k, y - 2.1 * k, z + 1.2 * k, .8 * k, .4 * k, 1.1 * k, PAP) end
M.kolba = kolba

local POZ = {
	stoi = function(f) local b = ({ 0, .4, .8, .4 })[f + 1] return { bob = b, prze = 8, l = -64, lb = 0, p = -96 - b * 6, pb = 4, kp = 1, wlo = f % 2 } end,
	idzie = function(f) local s = sin(f / 8 * 2 * pi) return { s = s, bob = abs(cos(f / 8 * 2 * pi)) * 1.4, prze = 14, l = -40 + s * 34, lb = 8, p = -80 - s * 12, pb = 4, bok = s * 5, kp = 1, wlo = f % 2 } end,
	-- 0 zamach zza głowy, 1 wyrzut, 2 patrzy, dokąd skacze
	rzuca = function(f) return ({ { prze = -18, p = -200, pb = 6, l = -50, lb = 20, kp = 1, s = .7 }, { prze = 28, p = -74, pb = -4, l = 30, lb = 20, s = -.8, usm = true }, { prze = 12, p = -40, pb = 12, l = -150, lb = -14, s = -.4, usm = true } })[f + 1] end,
	-- potrząsa dwiema kolbami na zmianę
	miesza = function(f) local s = ({ 1, 0, -1, 0 })[f + 1] return { prze = -4, bok = s * 7, l = -120 - s * 40, lb = 14, p = -120 + s * 40, pb = 14, kl = 2, kp = 1, usm = true, bob = abs(s), wlo = f % 2 } end,
	-- 0 odchyla głowę i pije, 1 bulgocze i puchnie, 2 czka parą
	pije = function(f) return ({ { prze = -14, gl = -26, p = -150, pb = -26, l = 10, lb = 20, kp = 4 }, { prze = 6, gl = 4, l = -20, lb = 60, p = -20, pb = 60, pol = 2, s = .4 }, { prze = -8, gl = -20, l = 0, lb = 40, p = 0, pb = 40, usm = true, dym = true } })[f + 1] end,
	-- olbrzym: 0 w górze z kolanami pod brodą, 1 łup, 2 ryczy
	tupie = function(f) return ({ { prze = 10, bob = 1, l = -160, lb = 40, p = -160, pb = 40, usm = true, zly = true, kol = true }, { prze = 26, bob = -1.4, l = 20, lb = 50, p = 20, pb = 50, s = 0, zly = true }, { prze = -6, l = -120, lb = 40, p = -120, pb = 40, usm = true, zly = true, s = .4 } })[f + 1] end,
	ucieka = function(f) local s = sin(f / 8 * 2 * pi) return { s = s * 1.3, bob = abs(cos(f / 8 * 2 * pi)) * 2, prze = 26, l = -170, lb = -14 + s * 14, p = -170, pb = -14 - s * 14, usm = true, strach = true } end,
	-- wielki finał: podnosi kolbę, barwa f: 0 fiolet, 1 zieleń, 2 złoto, 3 tęcza
	koktajl = function(f) return { prze = -8, gl = -14, p = -176, pb = -6, l = -20, lb = 50, kp = f < 3 and f + 4 or 1, wie = true, usm = true, bar = KOL[f < 3 and f + 4 or 1], bob = f % 2 } end,
	stuka = function(f) return ({ { prze = -6, p = -120, pb = -20, l = -20, lb = 30, s = .2 }, { prze = 24, p = -84, pb = -14, l = 20, lb = 40, usm = true, s = -.5 } })[f + 1] end,
	ryczy = function(f) local b = f % 2 return { prze = -8, bob = b, gl = -18 + b * 6, l = -140, lb = 40 + b * 10, p = -140, pb = 40 + b * 10, kl = 5, kp = 4, usm = true, wlo = b } end,
	oglusz = function(f) local s = f % 2 * 2 - 1 return { prze = 12, bok = s * 6, l = -10, lb = 36, p = -10, pb = 36, iks = true, sadza = true, usm = true, dym = true, fale = f } end,
	-- wejście: czarny od sadzy, kaszle; 1 przeciera gogle
	kaszle = function(f) return ({ { prze = 26, l = -100, lb = -20, p = -20, pb = 20, sadza = true, mruz = true, dym = true }, { prze = 0, l = -140, lb = -30, p = -140, pb = -30, sadza = true, mruz = true }, { prze = -2, l = 0, lb = 30, p = 0, pb = 30, sadza = true } })[f + 1] end,
}
-- an: stoi 4, idzie 8, rzuca 3, miesza 4, pije 3, tupie 3, ucieka 8, koktajl 4, stuka 2, ryczy 4, oglusz 4, kaszle 3; sk = wielkość
function M.prof(rot, an, f, sk)
	local q = POZ[an](f) local o = R.model(rot, sk or 2.3)
	local F, J, W, T, B = FU, FJ, TJ, TJ, TY
	if q.sadza then F, J, W, T, B = FC, FU, ZE, ZJ, ZE end
	local s = q.s or 0
	for i = -1, 1, 2 do local u = -s * i o:m(i * 2.2, u * 2.4 - 1, max(0, s * i) * 1.6 + (q.kol and 2 or 0), 3, 5, 1.3, SK) for p = -1, 1 do o:m(i * 2.2 + p, u * 2.4 - 3.6, max(0, s * i) * 1.6 + (q.kol and 2 or 0), .7, 1, .8, PAP) end o:m(i * 2.2, u * 1.6, 1 + max(0, s * i) * 1.6 + (q.kol and 1.6 or 0), 2, 2.4, 2.4, F) end
	local b = o:at(0, 0, (2.8 + (q.bob or 0)) * .1, 0, 1, q.prze or 0, q.bok or 0)
	-- fartuch z plamami, pas z buteleczkami, kołnierz
	kr(b, 0, 0, 0, 9.4, 1.4, W) kr(b, 0, 0, 1.2, 8.8, 3.6, W) kr(b, 0, 0, 4.6, 8, 2.8, W) b:m(0, -4.5, .2, .5, .4, 7, B) for i, u in { { -2.6, .8, 1 }, { 1.8, 1.6, 2 }, { 2.8, 5, 3 }, { -1.6, 3.4, 5 } } do b:m(u[1], -4.1 - (abs(u[1]) < 2 and .5 or 0), u[2], 1.4, .5, 1, q.sadza and INK or KOL[u[3]]) end
	kr(b, 0, 0, 2.6, 9.2, 1, BE) b:m(0, -4.7, 2.5, 1.6, .5, 1.2, ZLO) for i = -1, 1, 2 do b:m(i * 2.6, -4.6, 1.4, 1.2, .8, 1.6, KOL[i + 2]) b:m(i * 2.6, -4.6, 3, .8, .7, .7, SS) b:at(i * .16, -.42, .5, 0, 1, 0, i * 24):m(0, 0, 0, 1.8, .6, 3, T) end kr(b, 0, 0, 7, 6.6, .8, RE)
	-- kocioł pary na plecach z manometrem i rurką
	local t = b:at(0, .52, .12) kr(t, 0, 0, 0, 5, 1, MC) kr(t, 0, 0, .9, 5.8, 4.6, MI) kr(t, 0, 0, 5.4, 4.6, 1, MJ) kr(t, 0, 0, 2.4, 6.1, .7, MJ) t:m(1.8, .4, 6.2, 1.2, 1.2, 4, MI) t:m(1.8, .4, 10, 1.8, 1.8, .8, MJ) tar(t, 0, 3, 3.6, 2.6, .6, PAP) t:at(0, .34, .36, 0, 1, 0, f * 40):m(0, 0, 0, .4, .3, 1.1, PAL.s3cze) for i = 0, 1 do local e = (f + i * 2) % 4 kula(t, 1.8 + sin(e + i) * .8, .6 + e * .5, 11 + e * 1.6, 1.6 + e * .5, LEN, PAP) end
	-- ogon jak bat
	for i = 0, 7 do b:m(sin(i * .7 + f * .8) * 2.4, 5 + i * 1.3, max(-2, -.6 - i * .3 + (i > 4 and (i - 4) * .9 or 0)), 1.5 - i * .1, 1.7, 1.4 - i * .1, i % 2 == 0 and SK or PAL.s3kwi) end
	-- głowa: długi pysk, wielkie uszy, włosy na wszystkie strony, gogle
	local h = b:at(0, -.08, .74, 0, 1, (q.gl or 0) - (q.prze or 0) * .5) h:m(0, 0, 0, 7.8, 6.8, 6, F) h:m(0, .2, 5.6, 6.2, 5.6, 1, F) h:m(0, -3.8, .3, 5, 3, 3, J) h:m(0, -5.6, .5, 3.4, 1.8, 2.2, J) h:m(0, -6.7, 1.6, 1.8, 1, 1.4, PAL.s3kwi)
	for i = -1, 1, 2 do h:m(i * 4.8, .6, 4.4, 3.8, 1.2, 4, F) h:m(i * 4.9, -.1, 4.8, 2.6, .5, 2.9, SK) for p = 0, 1 do h:m(i * 3.2, -5.2, .8 + p * .9, 3, .3, .3, PAP) end if q.pol then h:m(i * 3, -3.6, .2, 1.6 + q.pol * .6, 2 + q.pol, 1.6 + q.pol, J) end
		for p = 0, 3 do h:at(i * (.34 - p * .06), .04 + p * .06, .54 + p * .05, 0, 1, -p * 10, i * (72 - p * 26 + (q.wlo or 0) * 6)):m(0, 0, 0, 1.6, 1.8, 4.2 - p * .3, p % 2 == 0 and PAP or LEN) end end
	h:m(0, -5.9, -.7, 1.7, .5, 1.5, PAP) h:m(0, -6.1, -.7, .3, .3, 1.5, FC) if q.usm then h:m(0, -4.8, -1.2, 3.6, 2.4, 1.3, INK) h:m(0, -5.2, -1.3, 2, 1.4, .5, PAL.s3cze) end
	h:m(0, -3.2, 3.2, 8.4, 1, 1.6, BE) h:m(0, .2, 3.2, 8.2, 7.4, 1.6, BE)
	for i = -1, 1, 2 do tar(h, i * 2, -3.9, 4.2, 4.4, 1.6, MI) tar(h, i * 2, -4.8, 4.2, 3.6, .5, q.sadza and an == "kaszle" and f < 2 and ZJ or q.strach and PAP or AJ) if q.iks then H.iks(h, i * 2, -5.2, 4.2, 2.4) elseif q.mruz then h:m(i * 2, -5.2, 4, 2.4, .3, .5, INK) else h:m(i * 2 + (q.strach and 0 or -i * .5), -5.2, q.strach and 3.8 or 3.4, q.strach and .8 or 1.3, .3, q.strach and .9 or 1.7, INK) h:m(i * 2 - .8, -5.4, 4.8, .8, .3, .8, PAP) end if q.zly then h:at(i * .2, -.5, .62, 0, 1, 0, i * -22):m(0, 0, 0, 4, .8, .9, BE) end end
	if q.dym then for i = 0, 2 do local e = (f + i * 1.3) % 4 kula(h, (i - 1) * 2, 0, 7 + e * 1.8, 2 + e * .5, i % 2 == 0 and ZJ or LEN, PAP) end end
	if q.fale then for i = 0, 2 do local a = q.fale * pi / 2 + i * 2.1 h:m(cos(a) * 6, sin(a) * 6, 9.6, 1.4, 1.4, 1.4, KOL[i + 1]) end end
	-- rękawy, gumowe rękawice, kolby
	local a1, a2 = H.reka(b, -1, 4.4, 7, q.l or 0, q.lb or 10, W, RE, 2.6, 4), H.reka(b, 1, 4.4, 7, q.p or 0, q.pb or 10, W, RE, 2.6, 4)
	if q.kl then kolba(a1:at(0, 0, -.1, 0, 1, -(q.l or 0) - (q.prze or 0)), 0, 0, 1, .85, KOL[q.kl]) end if q.kp then kolba(a2:at(0, 0, -.1, 0, 1, -(q.p or 0) - (q.prze or 0)), 0, 0, 1, q.wie and 1.5 or .85, KOL[q.kp]) end
	if q.bar then for i = 0, 7 do local a = i * pi / 4 + f o:m(cos(a) * 9, sin(a) * 9, 1 + (i * 5 + f * 3) % 12, 1.6, 1.6, 1.6, i % 2 == 0 and q.bar or PAP) end end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- kocioł na nóżkach; w = szczur w środku (0 nie, 1 wygląda, 2 schowany), f = 0..3 kołysanie, prz = przewrócony
function M.kocio(f, w, prz)
	local o = R.model(45, 2.3) local b = o:at(0, 0, prz and .5 or .3, 0, 1, prz and 100 or ({ 0, 6, 0, -6 })[f + 1], prz and 0 or ({ 8, 0, -8, 0 })[f + 1])
	if not prz then for i = -1, 1, 2 do o:m(i * 4, f % 2 * i, 0, 3, 4.4, 1.4, ZE) o:m(i * 4, f % 2 * i + .4, 1.2, 1.8, 1.8, 2.6, ZJ) end end
	kr(b, 0, 0, 0, 12, 1.6, ZE) kr(b, 0, 0, 1.4, 15.6, 3, ZE) kr(b, 0, 0, 4.2, 16.4, 4, ZE) kr(b, 0, 0, 8, 14.6, 1, ZE) kr(b, 0, 0, 8.8, 16.6, 1.4, ZJ) kr(b, 0, 0, 10, 13.4, .5, KOL[5]) for i = -1, 1, 2 do b:m(i * 8.6, 0, 5.4, 1.4, 3.4, 3.4, ZJ) b:m(i * 3.4, -7.9, 4.6, 2.6, .8, 2.6, KOL[6]) b:m(i * 3, -8.3, 4.8, 1.2, .5, 1.6, INK) end b:m(0, -8.3, 2, 6, .6, 1.4, INK) for i = -1, 1 do b:m(i * 1.8, -8.6, 2.6, 1, .4, .8, PAP) end
	if prz then kr(o, 0, -13, 0, 11, .5, KOL[5]) kr(o, 6, -16, 0, 5, .5, KOL[5]) for i = -1, 1, 2 do b:at(i * .2, 0, 1.1, 0, 1, f % 2 * i * 24):m(0, 0, 0, 1.8, 1.8, 5, SK) b:at(i * .2, 0, 1.1, 0, 1, f % 2 * i * 24):m(0, -.6, 4.6, 2.4, 4, 1.4, SK) end
	else
		for i = 0, 3 do local e = (f + i) % 4 kr(b, cos(i * 1.7) * 4, sin(i * 1.7) * 4, 10.4 + e * .3, 1.4 + e * .7, 1 + e * .3, i % 2 == 0 and KOL[5] or PAL.s3ziej) end
		if w == 1 then local h = b:at(0, 0, .9) h:m(0, 0, 0, 7.8, 6.8, 6, FU) h:m(0, -4.6, .3, 4, 3.6, 2.6, FJ) h:m(0, -6.7, 1.6, 1.8, 1, 1.4, PAL.s3kwi) h:m(0, -4.8, -.4, 3.6, 2.4, .9, INK) for i = -1, 1, 2 do h:m(i * 4.8, .6, 4.4, 3.8, 1.2, 4, FU) h:m(i * 4.9, -.1, 4.8, 2.6, .5, 2.9, SK) tar(h, i * 2, -3.9, 4.2, 4.4, 1.6, MI) tar(h, i * 2, -4.8, 4.2, 3.6, .5, AJ) h:m(i * 1.6, -5.2, 3.4, 1.3, .3, 1.7, INK) for p = 0, 2 do h:at(i * .3, .1, .56 + p * .05, 0, 1, 0, i * (70 - p * 26)):m(0, 0, 0, 1.6, 1.8, 4, PAP) end h:m(i * 6, -3, -1, 3, 3.4, 2.4, RE) end end
	end
	return R.duszek(o, { prog = .55, hatch = true })
end
M.ILE = {}
local function poc(k, n, f) M.POC[k] = f M.ILE[k] = n end
for i = 1, 3 do
	-- s3ko: lecąca kolba, s3pl: znacznik kałuży (sama plama leży na ziemi, tu bąble), s3pr: stojąca probówka
	poc("s3ko" .. i, 8, function(f) local o = R.model(45 + f * 45, 1.9) local b = o:at(0, 0, .4, 0, 1, f * 45) kolba(b, 0, 0, -2.6, 1.1, KOL[i]) return R.duszek(o, { prog = .5 }) end)
	poc("s3pl" .. i, 4, function(f) local o = R.model(45, 1.6) for p = 0, 3 do local e = (f + p) % 4 local w = ({ 1.2, 2.2, 3, 0 })[e + 1] if w > 0 then kr(o, cos(p * 1.9 + i) * 6, sin(p * 1.9 + i) * 6, 0, w, w * .6, KOL[i]) o:m(cos(p * 1.9 + i) * 6 - .4, sin(p * 1.9 + i) * 6 - w * .4, w * .4, .6, .4, .6, PAP) end end return R.duszek(o, { prog = .45, hatch = false, cien = false }) end)
	poc("s3pr" .. i, 4, function(f) local o = R.model(45, 1.7) local b = o:at(0, 0, 0, 0, 1, 0, ({ 0, 3, 0, -3 })[f + 1]) kr(b, 0, 0, 0, 5.4, 1, BE) kr(b, 0, 0, .9, 3.6, 6, KOL[i]) kr(b, 0, 0, 6.8, 3.6, 3, SS) kr(b, 0, 0, 9.6, 4.6, .8, LEN) b:m(-1, -2, 2, .7, .4, 6, PAP) return R.duszek(o, { prog = .5 }) end)
	poc("s3pd" .. i, 3, function(f) local o = R.model(45, 1.7) local b = o:at(0, 0, .1, 0, 1, ({ 30, 66, 86 })[min(2, f) + 1]) kr(b, 0, 0, 0, 5.4, 1, BE) kr(b, 0, 0, .9, 3.6, 6, KOL[i]) kr(b, 0, 0, 6.8, 3.6, 3, SS) kr(b, 0, 0, 9.6, 4.6, .8, LEN) return R.duszek(o, { prog = .5 }) end)
	-- s3re: reakcja kipi: 1 fiolet, 2 zieleń, 3 złoto
	poc("s3re" .. i, 4, function(f) local o = R.model(45, 2) for p = 0, 5 do local a = p * 1.05 + f * .5 local e = (f + p) % 4 kula(o, cos(a) * 5, sin(a) * 5, e * 2.4, 2.4 + e * .5, KOL[i + 3], PAP) end kula(o, 0, 0, 2 + f % 2, 7, KOL[i + 3], PAP) return R.duszek(o, { prog = .5 }) end)
end
-- żywy ogień, który goni
poc("s3ogi", 4, function(f) local o = R.model(45, 1.9) local s = ({ 0, .8, 0, -.8 })[f + 1] kr(o, 0, 0, 0, 7, 2.4, PAL.s3okno) kr(o, s * .4, 0, 2.2, 6.2, 2.6, PAL.s3okno) kr(o, s, 0, 4.6, 4.2, 2.2, PAL.s3zol) kr(o, s * 1.5, 0, 6.6, 2.4, 2, PAL.s3cze) o:m(s * 1.8, 0, 8.4, 1.2, 1.2, 1.6, PAL.s3cze) for i = -1, 1, 2 do o:m(i * 1.6, -3.2, 2.2, 1.5, .5, 2, INK) o:m(i * 1.6 - .3, -3.5, 3.2, .6, .3, .7, PAP) kr(o, i * 3.4, 0, 1 + f % 2 * 1.4, 2, 1.6, PAL.s3zol) end o:m(0, -3.3, 1, 2, .4, .8, INK) return R.duszek(o, { prog = .45, hatch = false }) end)
poc("s3kieszen", 1, function() local o = R.model(45, 2) for i = -1, 1, 2 do tar(o, i * 2, 0, 1.4, 4.4, 1.6, MI) tar(o, i * 2, -1, 1.4, 3.4, .4, AJ) o:m(i * 2 - .8, -1.3, 2, .8, .3, .8, PAP) end o:m(0, 1, .6, 9, 1, 1.4, BE) return R.duszek(o, { prog = .5 }) end) -- same gogle, zostają po nim
local function w_(k) return function(rot, an, f) return M.prof(rot, an, f, k) end end
M.WYG = { s3fiz = { f = function(rot, an, f)
	local m, a = an:match("^(%a+)_(%a+)$")
	if m == "w" then return M.prof(rot, a, f, 3.7) elseif m == "m" then return M.prof(rot, a, f, 1.15) elseif m == "k" then return M.kocio(f, tonumber(a) or 1, false) elseif an == "kociol" then return M.kocio(f, 1) elseif an == "przew" then return M.kocio(f, 2, true) end
	return M.prof(rot, an, f)
end, n = { stoi = 4, idzie = 8, rzuca = 3, miesza = 4, pije = 3, w_tupie = 3, w_idzie = 8, m_ucieka = 8, m_oglusz = 4, koktajl = 4, stuka = 2, ryczy = 4, oglusz = 4, kaszle = 3, kociol = 4, przew = 2 }, osiem = { rzuca = true, stuka = true, m_ucieka = true, w_idzie = true } } }
return M
