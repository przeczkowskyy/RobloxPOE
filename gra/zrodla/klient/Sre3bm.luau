--!native
--!optimize 2
-- BIG CHOP: wygląd. Olbrzymi niedźwiedź drwal i kat w jednym: spiczasty kaptur z dziurami na oczy, uszy na wierzchu, skórzany fartuch na wielkim brzuchu i topór większy od niego. Do tego pień, kłody, cebula, pnie drzew i ostrze. Walka jest w Sre3b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = { POC = {}, ILE = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local NI, NJ, NC, SK, SJ, KA, KC, KJ = PAL.s3nied, PAL.s3niedj, PAL.s3niedc, PAL.s3ska, PAL.s3skaj, PAL.s3dacr, PAL.s3dacrc, PAL.s3dacrj
local ST, SS, SC, BE, BJ, DR, DJ = PAL.s3sta, PAL.s3staj, PAL.s3stac, PAL.s3bel, PAL.s3belj, PAL.s3chl, PAL.s3chlj
local kr, tar, kula, oko, reka = H.kr, H.tar, H.kula, H.oko, H.reka

-- topór: trzonek wzdłuż z, uchwyt w zerze, ostrze u góry na wysokości dl
local function topor(o, dl, bez, sz)
	if sz then o = o:at(0, 0, 0, 90) end -- sz = ostrza w bok, widać je od przodu
	o:m(0, 0, -7, 1.7, 1.7, dl + 8, BE) for i = 0, 3 do o:m(0, 0, -5 + i * 2.2, 2, 2, 1, i % 2 == 0 and SJ or KA) end kr(o, 0, 0, -8, 2.8, 1.4, ST)
	if bez then return end
	for q = -1, 1, 2 do o:m(0, q * 2.6, dl - 3, 1.8, 3.8, 5, SC) o:m(0, q * 4.6, dl - 4, 1.5, 2.2, 7, ST) o:m(0, q * 6.2, dl - 5.2, 1.1, 1.6, 9.4, ST) o:m(0, q * 7.2, dl - 6, .8, .8, 11, SS) o:m(-1, q * 3.4, dl - 1.4, .5, 1.6, 1.6, KA) o:m(1, q * 3.4, dl - 1.4, .5, 1.6, 1.6, KA) end
	o:m(0, 0, dl - 3.6, 2.8, 2.8, 6.4, SC) o:m(0, 0, dl + 2.6, 1.6, 1.6, 2.4, SS)
end
M.topor = topor
local POZ = {
	-- wsparty na toporze
	stoi = function(f) local b = ({ 0, .4, .8, .4 })[f + 1] return { bob = b, prze = 4, l = -20, lb = 16, p = -52, pb = 10, br = "podpora", gl = ({ 4, 4, -2, -2 })[f + 1], mr = f == 3, bz = b } end,
	idzie = function(f) local s = sin(f / 8 * 2 * pi) return { s = s, bob = abs(cos(f / 8 * 2 * pi)) * 1.6, prze = 10, l = -16 + s * 30, lb = 14, p = -128, pb = 4, br = "ramie", bok = s * 6, bz = abs(s) } end,
	-- 0 topór wysoko nad głową, 1 ŁUP w bruk, 2 i 3 szarpie, bo utkwił
	rabie = function(f) return ({ { prze = -18, bob = 1, p = -186, pb = -14, l = -186, lb = -14, br = "gora", gl = -12, usm = true, s = .5 }, { prze = 34, bob = -1.4, p = -84, pb = -16, l = -84, lb = -16, br = "dol", usm = true, s = -.7, gl = 6 }, { prze = 2, bob = -.4, p = -62, pb = -14, l = -62, lb = -14, br = "wbity", s = .6, zac = true }, { prze = -14, bob = .3, p = -70, pb = -14, l = -70, lb = -14, br = "wbity", s = .8, zac = true, pot = true } })[f + 1] end,
	-- cięcie bruku: 0 zamach z dołu, 1 przeciąga topór po ziemi, 2 nad głową po cięciu
	tnie = function(f) return ({ { prze = 18, bok = -14, p = 20, pb = 40, l = -30, lb = -30, br = "bok", gl = -6, s = .7 }, { prze = 30, p = -56, pb = -10, l = -56, lb = -10, br = "dol", s = -.9, usm = true }, { prze = -12, bok = 8, p = -160, pb = 20, l = -130, lb = -20, br = "gora", s = -.4, usm = true } })[f + 1] end,
	-- bączek: topór wyciągnięty przed siebie
	wir = function(f) return { prze = -8, bob = f % 2 * .6, p = -88, pb = -14, l = -88, lb = -14, br = "poziom", s = f % 2 * 1.2 - .6, usm = true, gl = -6 } end,
	-- krótkie, szybkie rąbanie
	szybko = function(f) return ({ { prze = 4, p = -150, pb = -8, l = -150, lb = -8, br = "gora", s = .3, zly = true }, { prze = 26, bob = -.8, p = -84, pb = -12, l = -84, lb = -12, br = "dol", s = -.5, zly = true, usm = true } })[f % 2 + 1] end,
	-- płacze od cebuli
	placze = function(f) local b = f % 2 return { prze = 10, bob = b * .5, p = -140 - b * 8, pb = -24, l = -140 + b * 8, lb = -24, br = "nic", lzy = f, usm = true, mr = true, gl = 10 } end,
	-- woła TIMBER z łapami przy pysku
	wola = function(f) local b = f % 2 return { prze = -10, bob = b * .6, gl = -20, l = -140, lb = -16, p = -30, pb = 30, br = "podpora2", usm = true, zly = true } end,
	ryczy = function(f) local b = f % 2 return { prze = -10, bob = b * .8, gl = -18 + b * 6, p = -172, pb = 24 + b * 8, l = -150, lb = 40 + b * 8, br = "gora", usm = true, zly = true, bz = b } end,
	oglusz = function(f) local s = f % 2 * 2 - 1 return { prze = 12, bok = s * 6, l = -6, lb = 26, p = -10, pb = 26, br = "wlecze", iks = true, usm = true, fale = f, gl = 8 } end,
	-- wpadł po pas w dziurę i macha łapami
	dziura = function(f) local b = f % 2 return { prze = 0, bok = (b * 2 - 1) * 5, l = -160 + b * 30, lb = 40, p = -130 - b * 30, pb = 40, br = "nic", usm = true, wyt = true, zac = true } end,
	-- scenki: 0 ostrzy (iskry), 1 sprawdza ostrze łapą, 2 patrzy na pusty trzonek
	scenka = function(f) return ({ { prze = 26, gl = 14, p = -70, pb = -20, l = -76, lb = -10, br = "poziom", mr = true }, { prze = 0, gl = 6, p = -100, pb = 6, l = -110, lb = -30, br = "pion" }, { prze = 8, gl = 12, p = -96, pb = 0, l = -20, lb = 20, br = "bez", wyt = true } })[f + 1] end,
	-- bez kaptura: papiloty na głowie; 0 zdziwiony, 1 zasłania pysk
	papiloty = function(f) return ({ { prze = 0, l = -10, lb = 30, p = -10, pb = 30, br = "nic", bezk = true, wyt = true, usm = true }, { prze = 14, gl = 14, l = -140, lb = -22, p = -140, pb = -22, br = "nic", bezk = true, mr = true }, { prze = 10, gl = 10, l = -140, lb = -22, p = -140, pb = -22, br = "nic", bezk = true, mr = true, s = .8 }, { prze = 10, gl = 10, l = -140, lb = -22, p = -140, pb = -22, br = "nic", bezk = true, mr = true, s = -.8, bob = .8 } })[f + 1] end,
}
-- an: stoi 4, idzie 8, rabie 4, tnie 3, wir 2, szybko 2, placze 4, wola 2, ryczy 4, oglusz 4, dziura 4, scenka 3, papiloty 4
function M.kat(rot, an, f)
	local q = POZ[an](f) local o = R.model(rot, 2.55) local s, bz = q.s or 0, (q.bz or 0) * .3
	-- buciory z klamrą
	for i = -1, 1, 2 do local u = -s * i local z = max(0, s * i) * 2 o:m(i * 3.2, u * 2.8 - .8, z, 4.4, 6.4, 2, SK) o:m(i * 3.2, u * 2.8 - 3.6, z, 4, 1.4, 1.5, SC) o:m(i * 3.2, u * 1.8, z + 1.8, 4, 4, 3, SK) o:m(i * 3.2, u * 1.8 - 1.9, z + 2.6, 4.2, .6, 1, SJ) o:m(i * 3.2, u * 1.8 - 2.2, z + 2.5, 1.4, .4, 1.2, ZLO) o:m(i * 3, u, z + 4.4, 4, 4.4, 1.8, PAL.s3bel) end
	local b = o:at(0, 0, (5.4 + (q.bob or 0)) * .1, 0, 1, q.prze or 0, q.bok or 0)
	-- brzuch, fartuch z łatami, szelki, pas z ćwiekami
	kr(b, 0, 0, 0, 12.4, 2, BE) kr(b, 0, -.3, 1.6, 14.4 + bz, 3.6, NI) kr(b, 0, -.4, 5, 14.8 + bz, 3, NI) kr(b, 0, 0, 7.8, 13.6, 3, NI) kr(b, 0, 0, 10.6, 11, 1.8, NI)
	b:m(0, -7.5 - bz * .5, -1.6, 9, 1, 9.4, PAL.s3dact) b:m(0, -7.2, 7.4, 7.4, 1.4, 3.6, PAL.s3dact) b:m(0, -8 - bz * .5, -1.8, 9.4, .5, 1, PAL.s3dactc) for i = -1, 1, 2 do b:m(i * 4.4, -7.9 - bz * .5, -1.6, .6, .5, 9, PAL.s3dactc) end b:m(2.2, -8.1 - bz * .5, 3.4, 2.6, .4, 2.4, KJ) b:m(2.2, -8.3 - bz * .5, 4.3, 3, .3, .5, PAP) b:m(-1.6, -8.1 - bz * .5, -.4, 4, .5, 2.6, PAL.s3dactj) b:m(-1.6, -8.4 - bz * .5, 1.6, 4.2, .4, .6, ZLO)
	kr(b, 0, 0, 1.4, 14.7 + bz, 1.4, KC) for i = 0, 9 do local a = i * pi / 5 b:m(cos(a) * 7.3, sin(a) * 7.3, 1.6, 1, 1, 1, ZLO) end for i = -1, 1, 2 do b:at(i * .36, -.6, 1.02, 0, 1, 24):m(0, 0, -1, 1.7, .8, 3.4, SK) b:at(i * .34, .5, .3, 0, 1, 0, -i * 16):m(0, .7, 0, 1.7, .8, 10, SK) b:m(i * 3.4, 0, 12.1, 1.9, 9, .8, SK) end
	-- ogonek i zapas polan na plecach
	kula(b, 0, 7.2, 1, 3.6, NJ, NJ) for i = 0, 2 do b:at((i - 1) * .3, .74, .66 + (i == 1 and .24 or 0), 0, 1, 0, 90):m(0, 0, -4.6, 2.4, 2.4, 9.2, i % 2 == 0 and BJ or DR) end for i = -1, 1, 2 do b:m(i * 2.6, 8.6, 5, .7, .8, 5, SK) end
	-- głowa: kaptur kata ze szwami, pysk na wierzchu
	local h = b:at(0, -.18, 1.16, 0, 1, (q.gl or 0) - (q.prze or 0) * .55)
	if q.bezk then
		h:m(0, 0, 0, 9.4, 8.4, 7.4, NI) h:m(0, .2, 7.2, 7.6, 6.8, .9, NI) for i = -1, 1, 2 do for p = 0, 2 do local w = h:at(i * (.18 + p * .16), -.12 + p * .16, .78 - p * .13, 0, 1, 0, i * (10 + p * 30)) w:m(0, 0, 0, 2.6, 2.2, 2, p % 2 == 0 and PAL.s3kwi or PAL.s3tynkn) w:m(0, 0, 1.8, 1.8, 1.6, .7, NJ) end end h:m(0, -.6, 8, 3.4, 2.6, 1.8, PAL.s3kwi) h:m(0, -.6, 9.6, 2.4, 1.8, .7, NJ) for i = -1, 1, 2 do h:m(i * 3.6, -4.4, 1.6, 1.8, .4, 1, PAL.s3kwi) end
	else
		h:m(0, 0, -.6, 10, 9, 5.4, KA) h:m(0, 0, 4.6, 9.4, 8.6, 3, KA) h:m(0, .4, 7.4, 7.6, 7, 1.6, KA) h:at(0, .1, .88, 0, 1, -22, q.iks and 14 or 6):m(0, 0, 0, 5, 4.8, 2, KA) h:at(0, .22, 1.04, 0, 1, -38, q.iks and 26 or 12):m(0, 0, 0, 3, 2.8, 2.6, KC) h:at(0, .36, 1.22, 0, 1, -60, q.iks and 34 or 16):m(0, 0, 0, 1.7, 1.6, 2.2, KC)
		h:m(0, .4, -1.4, 11.4, 10, 1.6, KC) for i = -2, 2 do h:m(i * 2.2, -4.9, -.9, .7, .4, 1.3, KJ) end h:m(0, -4.6, 5.8, .5, .4, 2.6, KJ) for i = 0, 1 do h:m(0, -4.8, 6.2 + i * 1.1, 1.6, .3, .4, KJ) end
	end
	for i = -1, 1, 2 do h:m(i * 4.2, .8, 6.4, 3, 2, 3, NI) h:m(i * 4.2, -.3, 6.8, 1.8, .4, 1.9, PAL.s3skora) end
	-- pysk z nosem i zębami
	h:m(0, -5.4, .2, 5.6, 3.2, 3, NJ) h:m(0, -7.1, 1.8, 2.4, .8, 1.6, INK) h:m(-.5, -7.5, 2.7, .7, .3, .5, PAP) if q.usm then h:m(0, -5.2, -1.4, 4, 2.6, 1.7, INK) h:m(0, -5.8, -1.5, 2.4, 1.4, .6, PAL.s3cze) for i = -1, 1, 2 do h:m(i * 1.4, -6.4, -.6, .8, .5, .9, PAP) end elseif q.zac then h:m(0, -6.9, .1, 3.8, .4, 1, PAP) for i = -1, 1 do h:m(i * 1.2, -7.1, .1, .3, .3, 1, INK) end else h:m(0, -7, .6, .4, .4, 1, INK) h:m(0, -7, .3, 2.4, .4, .4, INK) end
	-- oczy w dziurach kaptura
	for i = -1, 1, 2 do if not q.bezk then h:m(i * 2.3, -4.6, 3.1, 3, .4, 2.6, INK) end if q.iks then H.iks(h, i * 2.3, -5, 4.4, 2.6) elseif q.mr then h:m(i * 2.3, -5, 4, 2.2, .4, .5, q.bezk and INK or PAP) else h:m(i * 2.3, -4.9, 3.5, 2.2, .4, q.wyt and 2.2 or 1.8, PAP) h:m(i * (q.wyt and 2.3 or 2.1), -5.2, 3.7, q.wyt and .7 or 1.1, .3, q.wyt and .8 or 1.4, INK) end if q.zly then h:at(i * .23, -.52, .58, 0, 1, 0, i * -22):m(0, 0, 0, 3.4, .5, .8, KC) end
		if q.lzy then for p = 0, 2 do local e = (q.lzy + p * 1.4) % 4 h:m(i * (3 + e * 1.1), -5.4 - e * .5, 3 + e * .7 - e * e * .5, 1.2, 1.1, 1.5, PAL.s3wodaj) end end end
	if q.pot then for i = 0, 2 do h:m(-3 + i * 3, -2, 10 + i % 2 * 1.4, 1, 1, 1.4, PAL.s3wodaj) end end
	if q.fale then for i = 0, 2 do local a = q.fale * pi / 2 + i * 2.1 h:m(cos(a) * 7.4, sin(a) * 7.4, 12, 1.5, 1.5, 1.5, i == 0 and PAL.s3zol or PAP) end end
	-- łapska z ćwiekowanymi bransoletami
	local a1, a2 = reka(b, -1, 7.2, 9.6, q.l or 0, q.lb or 10, NI, NJ, 4, 5), reka(b, 1, 7.2, 9.6, q.p or 0, q.pb or 10, NI, NJ, 4, 5)
	for _, a in { a1, a2 } do a:m(0, 0, .8, 4.9, 4.9, 2, SK) for i = -1, 1, 2 do a:m(i * 2.6, 0, 1.3, .6, 1, 1, SS) a:m(0, i * 2.6, 1.3, 1, .6, 1, SS) end end for i = -1, 1, 2 do kula(b, i * 6.6, 0, 8.6, 5, NI, NJ) end
	local wy = -(q.p or 0) - (q.prze or 0) local br = q.br
	if br == "podpora" then topor(o:at(1.02, -.72, 1.62 + (q.bob or 0) * .02, 0, 1, 180), 8, false, true) elseif br == "podpora2" then topor(o:at(1.08, -.2, 1.62, 0, 1, 180), 8, false, true)
	elseif br == "ramie" then topor(a2:at(0, 0, 0, 0, 1, wy - 30), 12, false, true)
	elseif br == "gora" then topor(a2:at(-.4, 0, 0, 0, 1, wy - 24, -10), 11, false, true)
	elseif br == "dol" then topor(a2:at(-.36, 0, 0, 0, 1, wy + 96), 11) elseif br == "wbity" then topor(o:at(.16, -1.62, .9, 0, 1, 112), 6.4)
	elseif br == "bok" then topor(a2:at(0, 0, 0, 0, 1, wy + 150, -30), 11, false, true) elseif br == "poziom" then topor(a2:at(-.4, 0, 0, 0, 1, wy + 90), 13, false, true)
	elseif br == "pion" then topor(a2:at(0, 0, 0, 0, 1, wy), 9, false, true) elseif br == "wlecze" then topor(o:at(1.2, .3, .3, 0, 1, -98), 10, false, true) elseif br == "bez" then topor(a2:at(0, 0, 0, 0, 1, wy), 7, true) end
	return R.duszek(o, { prog = .6, hatch = true })
end

-- ---------- rzeczy na arenie ----------
local function poc(k, n, f) M.POC[k] = f M.ILE[k] = n end
local function d(o, c) return R.duszek(o, { prog = .5, hatch = true, cien = c }) end
-- pień do rąbania; z = 1 cały, 2 z wbitym toporem w środku (szpara)
function M.pien(z) local o = R.model(45, 2.2) for i = 0, 4 do local a = i * 1.257 o:at(cos(a) * .6, sin(a) * .6, 0, math.deg(a) + 90):m(0, 0, 0, 3.4, 3, 2.2, BE) end kr(o, 0, 0, 0, 12.4, 3, BE) kr(o, 0, 0, 2.8, 11.6, 4.4, BJ) kr(o, 0, 0, 7, 11.8, 1, BE) kr(o, 0, 0, 7.8, 10.6, .7, DJ) kr(o, 0, 0, 8.4, 7.2, .3, DR) kr(o, 0, 0, 8.6, 4.6, .3, DJ) kr(o, 0, 0, 8.8, 2, .3, DR) for i = 0, 2 do o:m(-3 + i * 2.6, -5.6 + i % 2 * .3, 3, .7, .7, 3.4, BE) end o:m(3.4, -4.4, 8.6, .6, 3, .4, BE) o:m(-2.4, 2, 8.7, 3.4, .6, .3, BE) o:m(-4.6, -4.4, 0, 2, 1.8, 1.2, PAL.s3zii) if z == 2 then o:m(0, 0, 8.7, 1, 9, .5, INK) end return d(o) end
-- połówka polana toczy się; k = oś (co 45 stopni)
for k = 0, 3 do poc("s3po" .. k, 4, function(f) local o = R.model(k * 45, 2) local b = o:at(0, 0, .34, 0, 1, f * 90) for _, u in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do b:m(0, 0, -3.4 * u[2], 13, 6.8 * u[1], 6.8 * u[2], BJ) b:m(0, 0, -2.9 * u[2], 13.6, 5.8 * u[1], 5.8 * u[2], DJ) b:m(0, 0, -1.6 * u[2], 14, 3.2 * u[1], 3.2 * u[2], DR) end b:m(0, 0, 3, 11, 1.6, .9, BE) b:m(3, 0, -4, 2, 2, 1.4, BE) return d(o) end) end
-- kłoda na sztorc, zaraz pęknie
poc("s3klod", 4, function(f) local o = R.model(45, 2.1) local x = f > 1 and (f - 1) * 1.4 or 0 for i = -1, 1, 2 do local b = o:at(i * x * .1, 0, 0, 0, 1, 0, i * x * 6) b:m(i * 1.8, 0, 0, 3.4, 6.4, 11, BJ) b:m(i * 1.8, 0, 0, 3.6, 3.6, 11, BJ) b:m(i * 1.6, 0, 11, 3, 5.4, .6, DJ) b:m(i * 1.2, 0, 11.4, 1.6, 2.4, .4, DR) end return d(o) end)
-- wielka cebula: f = ile warstw zeszło
poc("s3ceb", 4, function(f) local o = R.model(45, 2.4) local k = 1 - f * .13 kr(o, 0, 0, 0, 5, .8, DJ) kula(o, 0, 0, .6, 13 * k, f % 2 == 0 and PAL.s3dachj or PAL.s3tynkr, PAL.s3tynkj) for i = 0, 5 do local a = i * 1.047 o:m(cos(a) * 6.3 * k, sin(a) * 6.3 * k, 4 * k, .6, .6, 6 * k, PAL.s3tynkj) end o:m(0, 0, 13 * k, 2.4, 2.4, 2.4, PAL.s3zie) for i = -1, 1 do o:at(i * .08, 0, 1.5 * k, 0, 1, 0, i * 26):m(0, 0, 0, 1.4, 1.4, 5, PAL.s3ziej) end return d(o) end)
poc("s3lza", 4, function(f) local o = R.model(45, 1.6) local e = ({ 0, .3, .6, .3 })[f + 1] kr(o, 0, 0, 0, 3 + e, 2, PAL.s3nie) kr(o, 0, 0, 1.8, 2.4, 1.4, PAL.s3wodaj) o:m(0, 0, 3, 1, 1, 1.4, PAL.s3wodaj) o:m(-.7, -1.4, .8, .6, .4, .9, PAP) return R.duszek(o, { prog = .45, hatch = false }) end)
-- odłamek bruku
poc("s3odl", 8, function(f) local o = R.model(f * 45, 1.6) local b = o:at(0, 0, .2, 0, 1, f * 45) b:m(0, 0, -1.4, 3.4, 2.8, 2.8, PAL.s3brukj) b:m(.6, .4, -1, 2.6, 3.2, 1.8, PAL.s3bruk) b:m(-.6, 0, 1.2, 1.8, 1.6, .5, PAL.s3plytj) return d(o) end)
-- kawał pnia padającego drzewa i jego czub
function M.pniak(f) local o = R.model(45 + f * 45, 2) kr(o, 0, 0, 0, 9, 7.4, BJ) kr(o, 0, 0, 7.2, 8, .6, DR) for i = 0, 4 do local a = i * 1.257 o:m(cos(a) * 4.3, sin(a) * 4.3, 1 + i % 2 * 2, .8, .8, 4, BE) end if f == 1 then o:m(5, 0, 3, 3.4, 1.6, 1.6, BE) kula(o, 7, 0, 2, 4.4, PAL.s3zie, PAL.s3ziej) end return d(o) end
-- ten sam pień, gdy już leży: k = oś co 45 stopni, f = 1 z gałązką
function M.belka(k, f) local o = R.model(k * 45, 2) local b = o:at(0, 0, .42) for _, u in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do b:m(0, 0, -4.2 * u[2], 12.6, 8.4 * u[1], 8.4 * u[2], BJ) end b:m(1, 0, 4, 9, 1.6, .5, BE) b:m(-2, -2.6, 3.2, 7, 1.2, .5, BE) if f == 1 then b:m(2, -3, 2.6, 1.6, 3, 1.6, BE) kula(b, 2, -5.4, 2, 4.4, PAL.s3zie, PAL.s3ziej) end return d(o) end
function M.czub(f) local o = R.model(45, 2) local s = f % 2 * .5 kula(o, 0, 0, 0, 15, PAL.s3ziec, PAL.s3zie) kula(o, -5, -3, 2 + s, 9, PAL.s3zie, PAL.s3ziej) kula(o, 5, -2, 1 - s, 10, PAL.s3zie, PAL.s3ziej) kula(o, 0, -4, 6, 9, PAL.s3zie, PAL.s3ziej) return d(o) end
-- samo ostrze (spada z trzonka) i połówki kaptura
function M.ostrze(f) local o = R.model(45, 2.4) local b = o:at(0, 0, .5, 0, 1, 0, f * 45):at(0, 0, 0, 90) for q = -1, 1, 2 do b:m(0, q * 2.6, -2.4, 1.8, 3.8, 5, SC) b:m(0, q * 4.6, -3.4, 1.5, 2.2, 7, ST) b:m(0, q * 6.4, -4.6, 1.1, 1.8, 9.6, SS) end b:m(0, 0, -3, 2.8, 2.8, 6.4, SC) return d(o) end
function M.kaptur(q) local o = R.model(45, 2.55) local b = o:at(0, 0, 0, 0, 1, 0, q * 60) b:m(q * 2.4, 0, 0, 4.6, 8.4, 6.4, KA) b:m(q * 1.8, 0, 6, 3.4, 6.6, 2, KA) b:m(q * 1, 1, 8, 1.6, 2.4, 2.4, KC) b:m(q * 2.6, -4.4, 3, 2.6, .4, 2, INK) return d(o) end
M.WYG = { s3kat = { f = M.kat, n = { stoi = 4, idzie = 8, rabie = 4, tnie = 3, wir = 2, szybko = 2, placze = 4, wola = 2, ryczy = 4, oglusz = 4, dziura = 4, scenka = 3, papiloty = 4 }, osiem = { rabie = true, tnie = true, szybko = true, wola = true, papiloty = true } } }
return M
