--!native
--!optimize 2
-- Wygląd balsamisty z pustyni 5, poziom 1 (ANU-PAWS THE EMBALMER), i wszystkiego, co należy do jego walki. Ruch i ataki są w Pus5p1b.luau.
-- Wysoki czarny szakal w białym fartuchu i turkusowych rękawiczkach: na czole złota tarcza jak lusterko lekarza, za uchem pędzel, na szyi miarka, u pasa fiolki.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local D = require(script.Parent.Pus4p1d)
local M = { SK = 2.1, POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, KRE, ZLO, ZLC, ZLJ = PAL.tusz, PAL.papier, PAL.krem, PAL.zloto, PAL.zlotoc, PAL.blyskj
local FU, FUC, FUJ = PAL.czarny, PAL.czarnyp, PAL.popielp
local IND, INJ, TUR, TUJ, TUC = PAL.pindygo, PAL.pindygoj, PAL.pturkus, PAL.pturkusj, PAL.p5ryba
local TER, TEC, KOSC, ROZ, CZ, CZJ, CZC = PAL.pterak, PAL.pterakc, PAL.pkosc, PAL.roz, PAL.czer, PAL.czerj, PAL.czerc
local BR, BRJ = PAL.zlotoc, PAL.zloto -- mosiądz haka
local kr, tarcza, kula, odc = D.kr, D.tarcza, D.kula, D.odc
-- bandaż od punktu do punktu: jasna taśma z cieniem w poprzek
local function banda(o, a, b, w) local f, l = odc(o, a, b) f:m(0, 0, -l, w, 1, l + .4, KRE) for i = 0, floor(l / 2.4) do f:m(0, 0, -l + i * 2.4, w + .2, 1.2, .5, PAL.latarnia and KOSC) end end
-- hak na bandażu; w układzie f ostrze patrzy na -z
local function hak(f, s)
	f = f:at(0, 0, 0, 0, s or 1)
	f:m(0, 0, -1.4, 2.6, 2.6, 2.8, KRE) f:m(0, 0, -5.4, 1.7, 1.7, 4.4, BR) f:m(0, 0, -8, 1.9, 1.9, 3, BRJ) f:m(2, 0, -9.4, 4.4, 1.9, 1.9, BR) f:m(4.8, 0, -8.8, 1.9, 1.9, 3, BRJ) f:m(5.4, 0, -6.4, 1.4, 1.4, 3, ZLJ)
end
M.hak = hak
-- wielki pędzel do olejku: a = koniec trzonka, b = włosie
local function pedzel(o, a, b) local f, l = odc(o, a, b) f:m(0, 0, -l, 1.4, 1.4, l, TER) f:m(0, 0, -l * .3, 1.8, 1.8, .9, ZLO) f:m(0, 0, -l - .6, 2.6, 2.6, 2, ZLC) f:m(0, 0, -l - 3.6, 3.6, 3, 3.4, KOSC) f:m(0, 0, -l - 6, 3, 2.6, 2.8, ZLO) f:m(0, 0, -l - 7.4, 1.6, 1.6, 1.8, ZLJ) end
-- solniczka z dziurkami; f patrzy sitkiem na -z
local function solnica(f) kr(f, 0, 0, -1, 7.4, 7, PAP) kr(f, 0, 0, 1.4, 7.8, 1.4, TUR) kr(f, 0, 0, 5.6, 5.6, 1.4, KOSC) kr(f, 0, 0, -3.6, 8, 2.8, BR) kr(f, 0, 0, -4.4, 6.4, 1, BRJ) for i = 0, 5 do local a = i * pi / 3 f:m(cos(a) * 2, sin(a) * 2, -4.8, .9, .9, .6, INK) end f:m(0, 0, -4.8, .9, .9, .6, INK) end
-- ręka: czarny bark, złota bransoleta, turkusowa rękawiczka po łokieć
local function reka(o, q, a, b, e)
	local s = { (a[1] + b[1]) / 2 + q * (e or 2.4), (a[2] + b[2]) / 2 + .8, (a[3] + b[3]) / 2 - 1.6 }
	local f, l = odc(o, a, s) f:m(0, 0, -l, 2.6, 2.8, l + 1.2, FU) f:m(0, 0, -l * .5, 3.1, 3.3, 1.2, ZLO)
	f, l = odc(o, s, b) f:m(0, 0, -l + .4, 2.3, 2.3, l, TUR) f:m(0, 0, -1.6, 3, 3, 1.2, TUJ)
	kula(o, b[1], b[2], b[3], 3.7, TUR, TUJ)
end
-- rolka bandaża; oś wzdłuż x
local function rolka(o, r, w) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(0, 0, r * .5 - q[2] * r / 2, w, r * q[1], r * q[2], KRE) end for s = -1, 1, 2 do o:m(s * w * .5, 0, r * .5 - r * .3, .5, r * .6, r * .6, KOSC) o:m(s * (w * .5 + .1), 0, r * .5 - r * .15, .6, r * .3, r * .3, TER) end end
M.rolka_ = rolka

-- ---------- pozy ----------
local POZ = {
	-- kręci hakiem na bandażu, jak kieszonkowiec zegarkiem
	stoi = function(f) local s = ({ 0, .3, .5, .3 })[f + 1] return { z = s, rp = { -8.6, -5, 7 + s }, rl = { 7.6, -3, 4.4 + s }, dynda = f, oko = f == 3 and "zamk" or "zwykle", og = f * .6 } end,
	idzie = function(f) local a = f / 8 * 2 * pi return { z = abs(cos(a)) * 1.1, bok = sin(a) * 3, kr = sin(a), rp = { -8, -4 - sin(a) * 3, 6.6 }, rl = { 7, -3 + sin(a) * 3, 4.6 }, dynda = f % 4, og = a } end,
	-- rzuca hak: 0-1 kręci nim nad głową, 2 puszcza
	rzuca = function(f) return f < 2 and { chyl = -6, gl = -4, kr = -.4, rp = { -6, -2, 21 }, rl = { 7, -8, 10 }, lasso = f, oko = "zlosc", ust = "zab", og = f } or { chyl = 16, gl = -6, kr = .7, tw = 14, rp = { -4, -15, 11 }, rl = { 8, 2, 6 }, tasma = { -5, -30, 6 }, oko = "zlosc", ust = "krzyk", og = 2 } end,
	-- ciągnie bandaż w bok, aż się przechyla: 0 w lewo, 1 w prawo
	szarpie = function(f) local q = f == 0 and -1 or 1 return { chyl = -4, bok = q * 16, tw = q * 24, kr = q * .5, rp = { -5 + q * 6, -9, 9 }, rl = { 2 + q * 6, -10, 12 }, tasma = { -q * 4, -28, 5 }, oko = "zlosc", ust = "zacisk", og = f * 2 } end,
	-- wonny olejek: 0 macza pędzel, 1 ciska flakonem, 2 patrzy spod łapy
	olej = function(f) return f == 0 and { chyl = 8, gl = 12, rp = { -5, -9, 11 }, rl = { 4, -10, 5 }, pedz = { { -6, -8, 19 }, { 3, -10.6, 8 } }, flak = { 4, -11, 3 }, oko = "zmruz", ust = "usm" } or f == 1 and { chyl = 14, gl = -6, kr = .6, rp = { -10, -2, 12 }, rl = { 4, -14, 14 }, pedz = { { -12, 0, 6 }, { -16, -6, 24 } }, oko = "duze", ust = "krzyk", og = 1 } or { chyl = 6, gl = -2, rp = { -10, -3, 5 }, rl = { 4.4, -9.6, 17.6 }, pedz = { { -9, -2, 13 }, { -13, -7, -4 } }, oko = "zmruz", ust = "usm", og = 2 } end,
	-- soli z góry wielką solniczką, na zmianę w lewo i w prawo
	soli = function(f) local q = f % 2 * 2 - 1 return { gl = 10, bok = q * 5, z = f % 2 * .8, rp = { -4, -9, 21 }, rl = { 4, -9, 21 }, soln = q * 16, sypie = f, oko = "zamk", ust = "usm", og = f } end,
	-- mierzy: 0 wyciąga miarkę i mruży oko, 1 klap, 2 kiwa głową
	mierzy = function(f) return f == 0 and { chyl = 10, gl = -4, kr = .4, rp = { -3, -13, 12 }, rl = { 6, -4, 10 }, miar = 1, oko = "jedno", ust = "jez", og = 0 } or f == 1 and { chyl = -4, gl = -8, rp = { -6, -9, 16 }, rl = { 5, -8, 12 }, miar = 0, oko = "duze", ust = "zab", og = 1 } or { gl = 12, rp = { -6, -8, 8 }, rl = { 6, -8, 8 }, miar = 0, oko = "zamk", ust = "usm", og = 2 } end,
	-- miarka wróciła z rozpędu i trafiła w nos
	nos = function(f) return { siad = true, chyl = 6, gl = 8 + f % 2 * 4, bok = f % 2 * 5 - 2.5, rp = { -2.4, -11.6, 14 }, rl = { 2.4, -11.6, 14 }, nos = f, oko = "boli", ust = "krzyk", pot = f, og = f } end,
	-- rozwija rolki: 0 zamach oburącz, 1-2 ciągnie wszystkie końce naraz
	rolki = function(f) return f == 0 and { chyl = -12, gl = -10, rp = { -9, -1, 20 }, rl = { 9, -1, 20 }, rol = true, oko = "zlosc", ust = "krzyk" } or { chyl = -14, gl = 4, kr = .5, z = -1, rp = { -3 + f, -10, 10 }, rl = { 2 + f, -11, 12.6 }, tasma = { -12, -26, 0 }, tasma2 = { 12, -26, 0 }, oko = "zlosc", ust = "zacisk", pot = f, og = f } end,
	-- zaplątał się we własny bandaż
	zapl = function(f) local q = f % 2 * 2 - 1 return { siad = true, bok = q * 7, gl = -4, gb = -q * 8, rp = { -6.4, -4, 5 }, rl = { 6.4, -4, 5 }, zw = f, oko = f < 2 and "wir" or "duze", ust = "zacisk", pot = f, og = f } end,
	-- puder: 0 zamach puszkiem, 1 pac, 2 kicha
	puder = function(f) return f == 0 and { chyl = -8, gl = -8, rp = { -8, -3, 20 }, rl = { 6, -8, 6 }, pusz = 0, oko = "zmruz", ust = "usm" } or f == 1 and { chyl = 20, gl = -12, kr = .5, rp = { -4, -13, 5 }, rl = { 8, -2, 8 }, pusz = 1, oko = "zamk", ust = "o" } or { chyl = 24, gl = 14, rp = { -7, -7, 6 }, rl = { 3, -11, 15 }, pusz = 2, oko = "zamk", ust = "krzyk" } end,
	-- ktoś stłukł urnę
	szok = function(f) return { chyl = -4, gl = f % 2 * 4 - 4, bok = f % 2 * 4 - 2, rp = { -6.6, -4, 20.6 }, rl = { 6.6, -4, 20.6 }, ust = "szczeka", oko = "duze", uf = f, og = f * 2, pot = f, e = 5 } end,
	-- otwiera wszystkie wieka naraz
	ryk = function(f) return { chyl = -10, gl = -14, z = f, rp = { -13, -4, 21 + f }, rl = { 13, -4, 21 + f }, oko = "blysk", ust = "krzyk", uf = f, og = f * 2 } end,
	-- kręci się jak wrzeciono, a bandaż spada z niego zwojami
	kreci = function(f) return { rp = { -11, 0, 12 }, rl = { 11, 0, 12 }, spir = f, oko = "wir", ust = "o", og = f * 2 } end,
	-- wejście: ziewa po spaniu w bandażach, potem zapisuje rozmiar kotka
	ziewa = function(f) return { chyl = -8, gl = -16, rp = { -10, 1, 22 }, rl = { 10, 1, 22 }, oko = "zamk", ust = "szeroko", og = f } end,
	pisze = function(f) return { gl = 12, rp = { -2 + f % 2 * 1.6, -9.4, 11 }, rl = { 3, -8.6, 8 }, kart = f, oko = "zmruz", ust = f > 1 and "usm" or "jez", og = f } end,
	-- śmierć: owija się coraz ciaśniej
	owija = function(f) return { bok = ({ -5, 6, -4, 0 })[f + 1], kr = 0, rp = { -6.4, -3, 5 }, rl = { 6.4, -3, 5 }, mum = f + 1, oko = f < 3 and "duze" or "zmruz", ust = f < 3 and "krzyk" or "nic", og = f } end,
}
-- ---------- balsamista ----------
local function postac(o, an, f)
	local p = POZ[an](f)
	local z, kk, mum = p.z or 0, p.kr or 0, p.mum or 0
	local dol = p.siad and 3 or 8
	-- długie łapy z obręczami
	for q = -1, 1, 2 do
		local k = kk * q local un = max(0, k) * 2
		if p.siad then o:m(q * 4, -4.4, 0, 3.2, 8.4, 3, FU) o:m(q * 4.2, -8.6, 0, 3, 2.4, 4.4, FUC) o:m(q * 4, -6.4, -.1, 3.6, 1, 3.4, ZLO)
		else o:m(q * 2.7, -k * 4.4 - 1.4, un, 3.1, 5.6, 1.7, FU) for j = -1, 1 do o:m(q * 2.7 + j, -k * 4.4 - 4.2, un, .7, .8, .9, PAP) end o:m(q * 2.7, -k * 3.6, un + 1.5, 2, 2.2, 3.6, FUC) o:m(q * 2.7, -k * 3.2, un + 2.4, 2.7, 2.9, .9, ZLO) o:m(q * 2.7, -k * 1.8, un + 4.8, 2.9, 3.4, 3.8, FU) end
	end
	local b = o:at(0, 0, (dol + z) * .1, p.tw or 0, 1, p.chyl or 0, p.bok or 0)
	-- spódniczka w plisy i długi biały fartuch z kieszenią i kleksem
	b:m(0, 0, -3, 8.8, 6.6, 5, IND) for i = -1, 1, 2 do b:m(i * 2.6, 0, -3, .9, 6.9, 4.8, INJ) b:m(i * 4.2, 0, -3, .6, 5, 4.8, INJ) end b:m(0, 0, -3.4, 9.2, 7, .9, ZLO)
	b:m(0, -3.7, p.siad and -2 or -5.6, 6.4, .7, p.siad and 7 or 10.6, PAP) b:m(0, -4, -2.6, 3.8, .5, 2.6, KRE) b:m(1, -4.2, -1.4, .8, .5, 2.8, BR) b:m(-.6, -4.2, -1.2, .8, .5, 2.2, TER) b:m(2, -4.05, p.siad and 0 or -4.4, 1.2, .3, 1, TUJ)
	-- pas z fiolkami
	b:m(0, 0, 1.6, 8, 6.2, 1.4, ZLC) for i, c in { CZ, TUR, PAL.ziel } do local x = ({ -4.3, 4.3, 4.3 })[i] local y = ({ -1, -1.6, 1 })[i] b:m(x, y, -.6, 1.7, 1.7, 2.4, c) b:m(x, y, 1.8, 1, 1, 1, KOSC) end
	-- wąska pierś, napierśnik fartucha, kołnierz w pasy
	b:m(0, 0, 2.8, 6.4, 4.8, 4, FU) b:m(0, 0, 6.2, 9, 5.6, 4.6, FU) b:m(0, -2.9, 2.6, 5.4, .8, 7.4, PAP) b:m(0, -2.9, 9.2, 7.4, .9, 1, PAP)
	b:m(0, 0, 9.6, 10.6, 6.6, 1.3, TUR) b:m(0, 0, 10.6, 9, 5.8, 1, CZ) b:m(0, 0, 11.4, 7.4, 5, .9, ZLO)
	-- miarka na szyi
	if p.miar == nil then for q = -1, 1, 2 do b:m(q * 2.8, -3.6, q > 0 and 2.6 or 4.4, 1.5, .5, q > 0 and 7.6 or 5.8, ZLO) for i = 0, 3 do b:m(q * 2.8 - .3, -3.9, 4.8 + i * 1.5 + (q > 0 and -.8 or 0), .9, .3, .4, INK) end end end
	-- puszysty ogon
	for i = 0, 6 do local a = i * .5 + (p.og or 0) b:m(sin(a) * (.6 + i * .3), 3.4 + i * 1.2, -.6 - i * .5 + (i > 3 and (i - 3) * 1.5 or 0), 2 + (i > 1 and i < 6 and 1.2 or 0), 2.2, 2.2 + (i > 1 and i < 6 and .8 or 0), i == 6 and FUJ or FU) end
	-- ręce i to, co trzyma
	if mum < 2 then reka(b, -1, { -5, -.2, 9 }, p.rp, p.e) reka(b, 1, { 5, -.2, 9 }, p.rl, p.e) end
	if p.dynda then local w = b:at(p.rp[1] * .1, p.rp[2] * .1, p.rp[3] * .1, 0, 1, ({ -14, 0, 14, 0 })[p.dynda + 1], ({ 0, 16, 0, -16 })[p.dynda + 1]) w:m(0, 0, -6, 1.6, .8, 5.6, KRE) hak(w:at(0, 0, -.56), .62) b:m(p.rp[1], p.rp[2], p.rp[3] + 1.6, 4, 3.4, 1.8, KRE) end
	if p.lasso then local a = p.lasso * pi + .6 local x, y = p.rp[1] + cos(a) * 14, p.rp[2] + sin(a) * 14 banda(b, p.rp, { x, y, p.rp[3] + 4 }, 1.7) local w = odc(b, p.rp, { x, y, p.rp[3] + 4 }) hak(w:at(0, 0, -1.44), .9) end
	if p.tasma then banda(b, p.rp, p.tasma, 1.9) end if p.tasma2 then banda(b, p.rl, p.tasma2, 1.9) end
	if p.pedz then pedzel(b, p.pedz[1], p.pedz[2]) end
	if p.flak then M.flakon(b:at(p.flak[1] * .1, p.flak[2] * .1, p.flak[3] * .1)) end
	if p.soln then local s = b:at(p.soln * .012, -1, 2.36, 0, 1, 180 - 180 + 4, p.soln) solnica(s) for i = 0, 7 do s:m(sin(i * 2.4 + f) * 3, cos(i * 1.7 + f * 2) * 2.6, -6 - (i * 1.9 + f * 2) % 11, 1.1, 1.1, 1.1, PAP) end end
	if p.miar then local h_ = p.rp kr(b, h_[1], h_[2], h_[3] - 1, 4.4, 2.4, CZ) kr(b, h_[1], h_[2], h_[3] - .4, 4.7, 1.2, ZLO) if p.miar == 1 then local w, l = odc(b, h_, { 2, -34, 6 }) w:m(0, 0, -l, 2, .6, l, ZLO) for i = 1, floor(l / 2.4) do w:m(-.4, -.4, -i * 2.4, 1.2, .4, .5, INK) end w:m(0, 0, -l - .4, 2.6, 1.4, 1.2, ZLC) end end
	if p.rol then for q = -1, 1, 2 do rolka(b:at(q * .9, -.1, 2.1, 0, 1, 0, q * 14), 8, 5) end end
	if p.pusz then local h_ = p.rp local w = p.pusz == 1 and { -3, -16, 1 } or { h_[1] - 2, h_[2] - 3, h_[3] + 3 } kula(b, w[1], w[2], w[3], 7.4, PAL.czerj, ROZ) b:m(w[1], w[2] + 1, w[3] + 2.6, 2, 2, 2, ZLO) if p.pusz > 0 then for i = 0, 8 do local a = i * .7 + f kula(b, w[1] + cos(a) * (6 + i % 3 * 2), w[2] + sin(a) * (6 + i % 2 * 3), w[3] + 1 + i % 3 * 2, 2.6 + i % 2, PAP, i % 2 == 0 and ROZ or PAP) end end end
	if p.kart then b:m(3, -10.4, 6.4, 6, .7, 7.4, KRE) b:m(3, -10.8, 8.4, 4.4, .4, .6, INK) b:m(2.4, -10.8, 10, 3, .4, .6, INK) if f > 1 then b:m(3, -10.8, 11.6, 4, .4, .9, CZ) end local w = odc(b, p.rp, { p.rp[1] - 5, p.rp[2] + 1, p.rp[3] + 9 }) w:m(0, 0, -7, .8, .8, 7, KOSC) w:m(0, 0, -10, 2.4, .7, 6, TUR) end
	if p.zw then for i = 0, 3 do b:at(0, 0, (i * 2.6 - .4) * .1, 0, 1, (i % 2 * 2 - 1) * 10, (i + f) % 2 * 16 - 8):m(0, 0, 0, 13.6 - i * .8, 8.6, 1.5, i % 2 == 0 and KRE or PAP) end banda(b, { 6, -2, 9 }, { 13 + f % 2 * 2, -5, 16 }, 1.8) banda(b, { -6, -2, 2 }, { -13, -8 + f % 2 * 2, -2 }, 1.8) end
	if p.spir then for i = 0, 5 do local a = f * 1.57 + i * .9 local r = 9 + i % 3 * 2.6 for j = 0, 4 do local c = a + j * .32 b:at(cos(c) * r * .1, sin(c) * r * .1, (i * 4 - 6 + j * .6) * .1, math.deg(c) + 90):m(0, 0, 0, 3.8, 1, 2, j % 2 == 0 and KRE or PAP) end end end
	-- ---------- głowa ----------
	local h = b:at(0, -.06, 1.2, 0, 1, p.gl or 0, p.gb or 0)
	local sz = p.ust == "szeroko"
	h:m(0, .6, 0, 8.6, 7.4, 6.6, FU) h:m(0, 0, .8, 9.4, 6.4, 4.6, FU)
	-- długi pysk; zakręcony nos po uderzeniu miarką
	h:m(0, -5.4, 1.6, 4.4, 5, 2.8, FU) h:m(0, -8.4, 2, 3.6, 3, 2.4, FU) h:m(0, -9.9, 3.2, 2.4, 1.2, 1.6, INK) h:m(-.6, -10.4, 4.1, .8, .5, .5, PAP) h:m(0, -6.6, 4.2, 3, 5, .6, FUJ)
	if p.nos then kula(h, 0, -10.4, 3.6, 4.6 + p.nos % 2 * .8, CZ, CZJ) end
	local u = p.ust or "jez"
	if u == "krzyk" or u == "szczeka" or sz then local d = u == "krzyk" and 1 or 1.8 local w = h:at(0, -.36, .14, 0, 1, u == "szczeka" and 34 or 24) h:m(0, -6, -.2 - d, 3.6, 5, 2 + d, CZC) w:m(0, -3.4, -2.4, 4, 6.4, 1.6, FU) w:m(0, -4, -1, 2, 5 + (p.uf or 0) % 2, .7, CZJ) for q = -1, 1, 2 do w:m(q * 1.5, -5.8, -.9, .8, .8, 1.3, PAP) h:m(q * 1.4, -8.8, .9, .8, .8, 1.3, PAP) end
	else
		h:m(0, -5.8, .4, 3.8, 6, 1.3, FUC)
		if u == "zab" or u == "zacisk" then for i = -1, 1 do h:m(i * 1.2, -9, 1, .8, .5, 1.1, PAP) end for q = -1, 1, 2 do for i = 0, 2 do h:m(q * 2.1, -4.4 - i * 1.7, 1, .5, .8, 1.1, PAP) end end
		elseif u == "jez" then h:m(1.4, -9.2, .2, 1.4, 1.2, .6, CZJ) h:m(1.4, -9.8, -.8, 1.4, .6, 1.4, CZJ)
		elseif u == "usm" then for q = -1, 1, 2 do h:m(q * 2.3, -3.6, 1.6, .5, 1.6, .7, PAP) h:m(q * 2.2, -5.6, 1.2, .5, 3.4, .7, PAP) end
		elseif u == "o" then h:m(0, -9, .2, 1.8, 1.4, 1.4, INK) end
	end
	-- oczy z długą kreską jak na malowidłach
	local ok = p.oko or "zwykle"
	for q = -1, 1, 2 do
		h:m(q * 4.5, -2, 3, .7, 3.4, .7, ZLO)
		if ok == "zamk" or ok == "jedno" and q > 0 then h:m(q * 2.8, -3.6, 3.6, 2.8, .6, .8, ZLJ)
		elseif ok == "boli" then h:at(q * .28, -.36, .4, 0, 1, 0, q * 28):m(0, 0, -.4, 3, .6, .8, PAP) h:at(q * .28, -.36, .34, 0, 1, 0, q * -28):m(0, 0, -.4, 3, .6, .8, PAP)
		elseif ok == "wir" then for i, c in { PAP, INK, PAP } do tarcza(h, q * 2.8, -3.5 - i * .3, 4.4, 4.2 - i * 1.1, .6, c) end
		else local wy = ok == "duze" and 4 or ok == "zmruz" and 1.6 or 3.2 local c = ok == "blysk" and TUJ or ZLJ h:m(q * 2.8, -3.5, 3.2, 3.2, .7, wy, c) if ok ~= "blysk" then h:m(q * 2.5, -3.8, 3.2 + wy * .12, 1.3, .6, wy * .76, INK) end if ok == "zlosc" then h:at(q * .28, -.38, .6, 0, 1, 0, q * 24):m(0, 0, 0, 3.8, .8, 1, FUC) end end
	end
	-- chusta w pasy, opadająca na ramiona
	h:m(0, .9, 6, 10.4, 7.4, 1.4, IND) h:m(0, 1.2, 7, 8.6, 6.4, 1.2, INJ) h:m(0, 4.4, -2.4, 9.6, 1.8, 8.6, IND) for i = 0, 2 do h:m(0, 4.6, -1.6 + i * 2.6, 9.8, 1.8, .9, ZLO) end
	for q = -1, 1, 2 do h:m(q * 5.2, 1, 1.4, 1.6, 5.4, 5, IND) h:m(q * 5.4, -.4, -3.4, 2.4, 3.6, 5.4, IND) for i = 0, 3 do h:m(q * 5.4, -.4, -2.8 + i * 2, 2.7, 3.9, .8, ZLO) end end
	h:m(0, -.2, 6, 10.8, 8, 1, ZLO)
	-- uszy: wysokie, spiczaste, w lewym kolczyki
	for q = -1, 1, 2 do local w = h:at(q * .28, .1, .76, 0, 1, 0, q * (u == "szczeka" and 26 or 9)) w:m(0, 0, 0, 3.4, 2.2, 5, FU) w:m(q * .3, 0, 4.6, 2.6, 2, 3.4, FU) w:m(q * .7, 0, 7.6, 1.6, 1.6, 2.2, FU) w:m(0, -1.1, 1, 1.7, .5, 5.4, TER) if q > 0 then w:m(1.7, 0, 2, .9, 2.6, 1, ZLO) w:m(1.7, 0, 4, .9, 2.4, 1, ZLO) end end
	-- złota tarcza na czole i pędzelek za uchem
	tarcza(h, 0, -3.8, 9.4, 4.8, 1, ZLC) tarcza(h, 0, -4.3, 9.4, 3.6, .8, ZLO) h:m(-.8, -4.8, 9.8, 1, .5, 1, PAP) h:m(0, -4.6, 9, .9, .6, .9, INK)
	if not p.pedz then local w = h:at(.52, -.02, .5, 0, 1, 34) w:m(0, 0, -3, .9, .9, 9, TER) w:m(0, 0, 5.6, 1.5, 1.5, 1.2, ZLC) w:m(0, 0, 6.8, 1.7, 1.7, 2.6, ZLJ) end
	if p.pot then for i = 0, 2 do h:m(({ -7, 7.2, 6 })[i + 1], -2, 6 - (i * 2 + f * 1.6) % 6, 1, 1, 1.7, PAL.zimnoj) end end
	-- coraz więcej bandaża: 1 nogi, 2 pierś, 3 szyja, 4 aż po oczy
	if mum > 0 then for i = 0, mum * 3 do local y = -7.4 + i * 1.9 if y < 11 then o:at(0, 0, (dol + y) * .1, 0, 1, 0, (p.bok or 0) * .5 + (i % 2 * 8 - 4)):m(0, 0, 0, (y < -2 and 9 or 12.4) + i % 2 * .6, y < -2 and 10 or 9.8, 2.1, i % 2 == 0 and KOSC or PAP) end end end
	if mum > 2 then h:m(0, 0, -1, 10.4, 9, 2.4, KRE) end
	if mum > 3 then h:at(0, -.1, .1, 0, 1, 0, 6):m(0, -4, 0, 5.4, 8.4, 2, PAP) h:at(0, -.1, .56, 0, 1, 0, -5):m(0, 0, 0, 11, 9, 1.6, KRE) end
end
function M.anu(rot, an, f) local o = R.model(rot, M.SK) postac(o, an, f) return R.duszek(o, { prog = .7 }) end
M.postac = postac
-- flakon wonnego olejku z kwiatem lotosu zamiast korka
function M.flakon(o) kr(o, 0, 0, 0, 5.4, 1.2, ZLC) kula(o, 0, 0, 3.4, 5.6, ZLO, ZLJ) kr(o, 0, 0, 5.8, 2.6, 1.6, TUR) for i = -1, 1 do o:at(i * .08, 0, .74, 0, 1, 0, i * 26):m(0, 0, 0, 1.4, 1.4, 3, i == 0 and ROZ or PAP) end end

-- ---------- cztery urny ----------
-- k: 1 serce, 2 płuca, 3 żołądek, 4 wątroba. Na brzuchu urny narysowane jest to, co siedzi w środku
local ORG = { { CZ, CZJ }, { ROZ, PAP }, { PAL.ziel, PAL.zielj }, { PAL.ppurpura, PAL.ppurpuraj } }
-- narząd: mały stworek; o = środek podstawy, f = klatka
local function narzad(o, k, f)
	local a, b = ORG[k][1], ORG[k][2] local s = f % 2
	if k == 1 then o = o:at(0, 0, 0, 0, 1 + s * .1) for q = -1, 1, 2 do kula(o, q * 1.9, 0, 5.4, 4.6, a, b) end o:m(0, 0, 2, 6, 3.6, 3, a) o:m(0, 0, .8, 3.4, 2.8, 1.6, a) o:m(0, 0, 0, 1.6, 1.6, 1, a) o:m(1.6, .4, 7.4, 1.6, 1.6, 2.4, CZC) o:m(-1.2, .4, 7.4, 1.4, 1.4, 1.6, INJ)
	elseif k == 2 then local w = 1 + s * .16 for q = -1, 1, 2 do kula(o, q * 2.6 * w, 0, 3.6, 4.8 * w, a, b) o:m(q * 2.6 * w, 0, 5.4, 3 * w, 3 * w, 2.4, a) end o:m(0, .4, 5, 1.6, 1.6, 4.4, TER) o:m(0, .4, 9, 2.6, 2, 1, TER)
	elseif k == 3 then kula(o, 0, 0, 3.6 + s * .3, 7 + s * .5, a, b) o:m(2.4, .3, 6, 2, 2, 3, a) o:m(-3.2, .3, 1.4, 2.4, 2, 1.8, a) o:m(0, -3.6, 1.4, 3.8, .7, 1.8 + s * .6, INK) for i = -1, 1 do o:m(i * 1.2, -4, 2.8, .7, .5, .8, PAP) end
	else o:m(0, 0, 1, 7.6, 4, 4.4, a) o:m(-1.4, 0, 3, 6.4, 3.6, 3.4, a) o:m(-1.6, 0, 6, 4, 2.8, 1, b) o:m(2.8, 0, .6, 2, 3, 2, b) o:m(1, -2.4, 3.4, 5.6, .5, 1.2, KRE) o:m(3.6, -2.2, 4.4, .8, .8, 4, PAP) o:m(3.6, -2.2, 8, 1.4, 1, 1.4, CZ) end
	local y = k == 2 and -2.8 or k == 1 and -2.4 or k == 3 and -3.4 or -2.4 local z = k == 1 and 4 or k == 2 and 3.4 or k == 3 and 4.6 or 5.2
	for q = -1, 1, 2 do o:m(q * 1.6, y - .4, z, 1.6, .7, 1.8, PAP) o:m(q * 1.4, y - .8, z + .2, .7, .5, 1.1, INK) end
	if k ~= 3 then o:m(0, y - .3, z - 1.6, 1.4, .6, .8, INK) end
end
M.narzad = narzad
-- stwór ucieka na krótkich nóżkach: f = narząd (0..3) * 2 + krok
function M.POC.p5aorg(f) local k, s = f // 2 + 1, f % 2 local o = R.model(45, 1.7) for q = -1, 1, 2 do o:m(q * 1.6, q * (s * 2 - 1) * 1.6, q * (s * 2 - 1) > 0 and 1 or 0, 1.4, 2.6, 1.2, INK) o:m(q * 1.6, 0, 1, 1, 1, 2, INK) end narzad(o:at(0, 0, .26 + s * .1), k, s) return R.duszek(o, { prog = .6, hatch = true }) end
-- f: 0-1 czeka, 2-3 działa (wieko uchylone, narząd wygląda)
function M.urna(k, f)
	local o = R.model(45, 1.95) local ot = f > 1 local s = f % 2
	local a, b = ORG[k][1], ORG[k][2]
	kr(o, 0, 0, 0, 12, 1.6, ZLC) kr(o, 0, 0, 1.4, 10, 1.4, KOSC) kr(o, 0, 0, 2.6, 12.6, 3, KOSC) kr(o, 0, 0, 5.4, 14, 5, PAP) kr(o, 0, 0, 10.2, 12.6, 2, KOSC) kr(o, 0, 0, 12, 10, 1.4, ZLO)
	kr(o, 0, 0, 3.8, 13.4, 1, a) kr(o, 0, 0, 10, 13.2, 1, a)
	-- znak na brzuchu: narząd w ramce
	o:m(0, -7, 5, 6.4, .5, 5, a) o:m(0, -7.3, 5.4, 5.4, .5, 4.2, PAP)
	local z = o:at(0, -.76, .56, 0, .5) narzad(z, k, 0)
	local w = o:at(0, 0, 1.34, 0, 1, 0, 0)
	if ot then
		kr(o, 0, 0, 13, 8.4, .8, INK) narzad(o:at(0, -.1, 1.36 + s * .16, 0, 1.06), k, s) w = o:at(.1, .62, 1.7 + s * .1, 0, 1, -38)
		for i = 0, 5 do local e = i * pi / 3 + f * .5 o:m(cos(e) * 7.4, sin(e) * 7.4, 15 + (i * 2.3 + f * 1.4) % 7, 1.4, 1.4, 1.4, i % 2 == 0 and b or PAP) end
	end
	kr(w, 0, 0, 0, 9, 1.4, ZLO)
	local g = w:at(0, 0, .14, 0, 1.12)
	if k == 1 then -- kotka z koroną
		g:m(0, 0, 0, 8, 6.6, 5.6, PAL.p5murj) g:m(0, -.4, .6, 8.6, 5.8, 3.6, PAL.p5murj) for q = -1, 1, 2 do g:m(q * 2.8, 0, 5.4, 2.2, 1.8, 2.4, PAL.p5murj) g:m(q * 2.8, -1, 5.6, 1, .5, 1.4, CZ) g:m(q * 4.4, .6, -.6, 1.4, 5, 5.6, CZ) end g:m(0, 0, 5.2, 6, 5, 1, ZLO) for i = -1, 1 do g:m(i * 2, -1, 6, 1, 1, 2, ZLO) end
	elseif k == 2 then -- pawian z wydętymi policzkami
		g:m(0, .4, 0, 8, 6.4, 6, TER) g:m(0, .8, 1, 10, 6, 4.6, PAL.pterakj) for q = -1, 1, 2 do kula(g, q * 2.6, -3.2, 2, 4.2 + (ot and s or 0), ROZ, PAP) g:m(q * 5, .4, 3, 1.6, 1.4, 2, TER) end g:m(0, -3.8, 1.4, 1.8, 1.6, 1.8, TEC) g:m(0, 0, 5.8, 5, 4.6, 1, TEC)
	elseif k == 3 then -- hipopotam, wiecznie głodny
		g:m(0, .6, 0, 7.6, 6.6, 6, PAL.p5piw) g:m(0, -3.4, .2, 8.6, 5, 3.6, PAL.p5piw) g:m(0, -3.4, 3.4, 7, 4, .8, PAL.p5piwc) for q = -1, 1, 2 do g:m(q * 2.2, -5.8, 2.8, 1.2, .6, .9, INK) g:m(q * 2.4, -6, -.4, 1, .8, 1.6, PAP) g:m(q * 3, .8, 5.6, 1.8, 1.4, 1.6, PAL.p5piw) end g:m(0, -6, 1, 6.4, .4, .6, INK)
	else -- sokół, któremu niedobrze
		g:m(0, 0, 0, 7.4, 6.4, 6.2, IND) g:m(0, -1.6, .4, 6.4, 5, 4.4, PAP) g:m(0, -4.6, 1.6, 2.4, 2.8, 2, ZLO) g:m(0, -5.6, .8, 1.6, 1.4, 1.4, ZLC) for q = -1, 1, 2 do g:m(q * 2, -3.6, .6, 1.2, 1, 2, INJ) end g:m(0, .6, 6, 5, 4.6, 1, INJ) g:m(0, 2.6, 6, 1.6, 2.6, 1.8, IND)
	end
	for q = -1, 1, 2 do local y = k == 3 and -2.9 or k == 4 and -4.2 or -3.5 local zz = k == 3 and 4 or 3.2 if ot then g:m(q * 1.9, y - (k == 3 and .1 or .2), zz, 2, .6, .8, INK) else g:m(q * 1.9, y - (k == 3 and .1 or .2), zz, 2, .6, 1.8, PAP) g:m(q * 1.8, y - .5, zz + .1, .9, .6, 1.4, INK) end end
	return R.duszek(o, { prog = .6, hatch = true })
end

-- ---------- rzeczy na arenie ----------
-- hak w locie i na ziemi: f = kierunek 0..7
function M.POC.p5ahak(f) local o = R.model(f % 8 * 45, 2) hak(o:at(0, 0, .2, 0, 1, 90), 1) return R.duszek(o, { prog = .5 }) end
-- jeden zwój napiętego bandaża: f = kierunek 0..7 * 2 + odcień
function M.POC.p5atas(f) local o = R.model(f // 2 * 22.5, 1.7) o:m(0, 0, 0, 2.6, 6, 1, f % 2 == 0 and KRE or PAP) o:m(0, 0, .2, 2.9, 1, 1, KOSC) return R.duszek(o, { prog = .5 }) end
-- flakon w locie
function M.POC.p5aflak(f) local o = R.model(45, 2) M.flakon(o:at(0, 0, .4, 0, 1, f * 45, f * 20)) return R.duszek(o, { prog = .7 }) end
-- plama olejku z kwiatkami: 0-1 lśni, 2 wsiąka
function M.POC.p5aplama(f)
	local o = R.model(45, 2.2) local k = f == 2 and .7 or 1
	for i, q in { { 0, 0, 17 }, { 9, 3, 9 }, { -8, 5, 10 }, { -5, -9, 8 }, { 6, -8, 7 }, { 13, -4, 3 }, { -13, -3, 3.4 }, { 1, 12, 5 } } do kr(o, q[1] * k, q[2] * k, 0, q[3] * k, .7, i % 2 == 0 and ZLC or ZLO) if q[3] > 6 then o:m((q[1] - 1) * k, (q[2] - 1) * k, .7, q[3] * .3 * k, q[3] * .16 * k, .4, ZLJ) end end
	for i = 0, 3 do local a = i * 1.6 + f * .2 local x, y = cos(a) * 9 * k, sin(a) * 7 * k for j = 0, 3 do local c = j * pi / 2 o:m(x + cos(c) * 1.4, y + sin(c) * 1.4, .8, 1.4, 1.4, .8, i % 2 == 0 and ROZ or PAP) end o:m(x, y, .9, 1.2, 1.2, 1.2, ZLJ) end
	return R.duszek(o, { prog = .3 })
end
-- skarabeusz, który poczuł zapach: f = kierunek 0..7 * 2 + klatka
function M.POC.p5askar(f)
	local o = R.model(f // 2 * 45, 1.7) local s = f % 2
	for q = -1, 1, 2 do o:at(q * .22, .06, .34, 0, 1, -10, q * (s == 0 and 58 or 22)):m(0, .6, 0, 2.6, 4.4, .6, TUJ) for i = -1, 1 do o:m(q * 2.8, i * 1.8, .2 + (i + s) % 2 * .4, 2.6, .7, .7, INK) end o:at(q * .15, .1, .3, 0, 1, -8, q * (s == 0 and 34 or 14)):m(0, 0, 0, 2.6, 5, 1, TUC) end
	o:m(0, .4, .8, 4.6, 5.8, 2.2, TUR) o:m(0, .4, 2.8, 3, 4, .6, TUJ) o:m(0, -3.2, .8, 3.8, 2, 1.9, ZLC) for q = -1, 1, 2 do o:m(q * 1.1, -4.3, 1.6, 1.1, .5, 1.1, PAP) o:m(q * 1, -4.6, 1.7, .5, .4, .7, INK) o:m(q * 1.4, -5, .8, .7, 1.8, .7, ZLO) end
	return R.duszek(o, { prog = .5 })
end
-- kupka soli: 0 ląduje, 1 leży, 2 rozsypana
function M.POC.p5asolp() local o = R.model(45, 1.5) for i = 0, 8 do local a = i * 2.4 local r = i * .5 o:m(cos(a) * r, sin(a) * r, 1 + i % 4 * 2.2, 2.2 - i % 3 * .4, 2.2 - i % 3 * .4, 2, i % 3 == 0 and PAL.p5tynk or PAP) end return R.duszek(o, { prog = .5 }) end
function M.POC.p5asol(f) local o = R.model(45, 1.25) local h = ({ 8, 5.4, 2.4 })[f + 1] for i = 0, 3 do kr(o, 0, 0, i * h / 4, (11 - i * 2.4) * (f == 2 and 1.2 or 1), h / 4 + .2, i % 2 == 0 and PAP or PAL.p5tynk) end for i = 0, 6 do local a = i * .9 + f o:m(cos(a) * (6.4 + i % 3), sin(a) * (6.4 + i % 2 * 2), f == 0 and (i * 1.7) % 6 or 0, 1.2, 1.2, 1.2, i % 2 == 0 and PAP or KRE) end return R.duszek(o, { prog = .4 }) end
-- tocząca się rolka: f = kierunek 0..7 * 4 + klatka
function M.POC.p5arol(f)
	local o = R.model(f // 4 * 45, 2.2) local s = f % 4
	rolka(o, 12, 9) for i = 0, 3 do local a = (i + s / 4) * pi / 2 o:m(0, cos(a) * 5.6, 6 + sin(a) * 5.6 - .5, 9.3, 1.3, 1.3, KOSC) end o:m(0, 6, 0, 8.4, 9, .5, KRE)
	for q = -1, 1, 2 do o:m(q * 2, -6, 6.6, 1.8, .7, 1.4, INK) end o:m(0, -6.1, 4.4, 3, .6, 1, INK)
	return R.duszek(o, { prog = .5 })
end
-- kwas w locie (0-7) i chmura trucizny (8-11)
function M.POC.p5akwas(f) local o = R.model(45, 1.7) kula(o, 0, 0, 4 + f % 2 * .4, 5.4, PAL.ziel, PAL.zielj) o:m(-1.2, -1.6, 6, 1.4, 1, 1, PAP) for i = 0, 2 do local a = f * .8 + i * 2 o:m(cos(a) * 4, sin(a) * 4, 3 + i * 1.4, 1.4, 1.4, 1.4, PAL.zielj) end return R.duszek(o, { prog = .6 }) end
function M.POC.p5achm(f) local o = R.model(45, 2.4) local s = f % 4 for i, q in { { 0, 0, 4, 9 }, { -5, 1, 3.4, 6.4 }, { 5, 0, 3.8, 6.8 }, { 1, 4, 5, 6 }, { -1, -4, 3, 6 }, { 2, 1, 7.4, 5 } } do kula(o, q[1] + sin(i + s * 1.57) * .8, q[2], q[3] + cos(i * 2 + s * 1.57) * .7, q[4], i % 2 == 0 and PAL.ppurpuraj or PAL.ppurpura, i % 2 == 0 and PAL.zielj or PAL.ppurpuraj) end for q = -1, 1, 2 do o:m(q * 2.2, -5.6, 4.4, 2, .7, 2, INK) end o:m(0, -5.7, 2.4, 2, .6, 1.2, INK) return R.duszek(o, { prog = .7 }) end
-- serduszko, które niesie życie: 0-1
function M.POC.p5aser(f) local o = R.model(45, 1.5 + f % 2 * .2) for q = -1, 1, 2 do o:m(q * 1.3, 0, 2, 2.4, 1.6, 2.4, CZ) o:m(q * 1.3, -.9, 3, .9, .4, .9, CZJ) end o:m(0, 0, 1, 3, 1.6, 1.4, CZ) o:m(0, 0, 0, 1.4, 1.4, 1.2, CZ) return R.duszek(o, { prog = .8 }) end
-- zapach nad posmarowanym kotkiem: 0-3
function M.POC.p5awon(f) local o = R.model(45, 1.6) for i = 0, 3 do o:m(sin(i * 1.3 + f * 1.57) * 1.4, 0, i * 1.5, 1.5 - i * .2, 1, 1.5, i % 2 == 0 and ZLO or ROZ) end return R.duszek(o, { prog = .7 }) end

-- ---------- wejście i koniec ----------
-- kłębek: 0-1 śpi, 2 wystają uszy, 3 wystaje nos i ziewa
function M.klebek(f)
	local o = R.model(45, 2.4) local s = f == 1 and .4 or 0
	for i, q in { { -9, 16 }, { -5, 20 }, { 0, 21 }, { 5, 18 }, { 9, 12 } } do kr(o, 0, 0, 9 + q[1], q[2] + s, 4.4, i % 2 == 0 and KRE or PAP) end
	for i = 0, 3 do o:at(0, 0, .9, i * 45, 1, 0, i * 30 - 40):m(0, 0, -1, 21.6 + s, 3, 2, KOSC) end
	banda(o, { 9, -4, 3 }, { 18, -10, .4 }, 2.6) banda(o, { 18, -10, .4 }, { 23, -6, .4 }, 2.6)
	if f > 1 then for q = -1, 1, 2 do local w = o:at(q * .36, 0, 1.7, 0, 1, 0, q * 12) w:m(0, 0, 0, 3.4, 2.2, 5, FU) w:m(q * .3, 0, 4.6, 2.6, 2, 3.4, FU) w:m(q * .7, 0, 7.6, 1.6, 1.6, 2.2, FU) w:m(0, -1.1, 1, 1.7, .5, 5.4, TER) end end
	if f > 2 then o:m(0, -11, 9, 8, 2, 4, FUC) o:m(0, -14, 9.6, 4.4, 6, 2.8, FU) o:m(0, -17.2, 11, 2.4, 1.2, 1.6, INK) for q = -1, 1, 2 do o:m(q * 2.8, -12, 12, 2.8, .7, .8, ZLJ) end o:m(0, -14, 6.4, 3.6, 5, 2.6, CZC) o:m(0, -14, 5.4, 4, 6, 1.4, FU) end
	return R.duszek(o, { prog = .7 })
end
-- sarkofag na jego miarę: 0 otwarty i pusty, 1 on w środku, 2 wieko się domyka, 3-4 zamknięty i macha wywieszką
function M.koniec(f)
	local o = R.model(45, 2.3)
	local g = o:at(0, .3, 0, 0, 1, f > 2 and 0 or -6)
	g:m(0, 2, 0, 15, 9, 26, TEC) g:m(0, 2, 26, 11, 8.4, 5, TEC) g:m(0, 2, 0, 16, 10, 2, ZLC)
	local function wieko(w)
		w:m(0, 0, 2, 14.4, 2.4, 23, IND) w:m(0, 0, 25, 10.6, 2.4, 5.6, IND) for i = 0, 4 do w:m(0, -.3, 4 + i * 3.6, 14.8, 2.4, 1.2, i % 2 == 0 and ZLO or TUR) end
		-- na wieku jego własny portret, bardzo pochlebny
		w:m(0, -1.6, 22, 7, 1.6, 6, FU) w:m(0, -3, 22.6, 3, 2.4, 2.6, FU) w:m(0, -4.3, 24, 1.6, .8, 1, INK) for q = -1, 1, 2 do w:m(q * 2, -2.6, 25, 2, .6, 1.2, ZLJ) w:m(q * 2, -1, 28, 2, 1.4, 5, FU) w:m(q * 4.4, -1.6, 18.6, 2, 1.4, 9, ZLO) end
		for q = -1, 1, 2 do w:at(q * .2, -.18, 1.5, 0, 1, 0, q * 48):m(0, 0, 0, 2.4, 1.6, 6, TUJ) end w:m(0, -2.2, 14, 3, 1.2, 3, ZLO)
	end
	if f < 3 then
		g:m(0, -2.7, 2, 12, .6, 23, INK) g:m(0, -2.7, 24, 8, .6, 5, INK)
		if f > 0 then for i = 0, 9 do g:m(0, -3.4, 3 + i * 2, 8 + sin(i * .34) * 2.6, 2, 2.1, i % 2 == 0 and KRE or PAP) end g:m(0, -4, 22, 7, 4, 5, FU) g:m(0, -6.4, 22.4, 3.6, 4, 2.4, PAP) for q = -1, 1, 2 do g:m(q * 2, -6.2, 25, 2, .5, f == 2 and .7 or 1.8, ZLJ) g:m(q * 2, -3.6, 27, 2, 1.6, 5, FU) end end
		wieko(f == 2 and g:at(.7, -.6, 0, -34) or g:at(1.5, -.1, 0, -76))
	else
		wieko(g:at(.06, -.34, 0, f == 3 and -3 or -7))
		-- z boku wystaje łapa z wywieszką
		if f == 5 then return R.duszek(o, { prog = .7 }) end
		local w = g:at(-.8, -.5, 1.5, 0, 1, 0, f == 3 and 74 or 96) w:m(0, 0, 0, 2.2, 2.2, 6, FU) kula(w, 0, 0, 7.4, 3.8, TUR, TUJ)
		g:m(-15, -5, f == 3 and 9 or 7, 9.4, .8, 6, KRE) g:m(-15, -5.4, f == 3 and 10 or 8, 7, .4, 1, CZ) g:m(-15, -5.4, f == 3 and 12 or 10, 5.4, .4, 1, INK) g:m(-15, -5, f == 3 and 14.6 or 12.6, .6, .6, 2.6, KOSC)
	end
	return R.duszek(o, { prog = .7 })
end

-- ---------- ROLL MODEL: rolka bandaża, która bardzo o siebie dba ----------
-- f: 0-3 stoi i poprawia fryzurę, 4-7 toczy się, 8-9 rozwinięta do tekturki, oszołomiona, 10-11 zwija się z powrotem, 12 napina się przed startem
function M.rolka(rot, f)
	local o = R.model(rot, 1.6)
	local jed = f > 3 and f < 8 local chu = f == 8 or f == 9 local r = chu and 5.4 or f == 10 and 8 or f == 11 and 10.4 or 13
	local s = jed and f - 4 or f % 2
	local b = o:at(0, 0, jed and .1 or .26, 0, 1, f == 12 and -14 or 0, chu and (s * 16 - 8) or f == 12 and 0 or not jed and s * 4 - 2 or 0)
	if not jed then for q = -1, 1, 2 do o:m(q * 2.4, -.8, 0, 2, 3.4, 1.4, INK) o:m(q * 2.4, 0, 1.2, 1, 1, 2.4, INK) end end
	if chu then kr(b, 0, 0, 0, r, 10, TER) for i = 0, 2 do b:at(0, 0, (1 + i * 3.2) * .1, 0, 1, 0, 16):m(0, 0, 0, r + .4, r + .4, .8, PAL.pterakj) end kr(b, 0, 0, 9.8, r * .7, .5, INK)
		for i = 0, 4 do o:m(sin(i * 1.4) * 2, 4 + i * 3, 0, 5, 3.4, .5, i % 2 == 0 and KRE or PAP) end
	elseif jed then
		-- leży na boku i toczy się przed siebie
		rolka(b, r, 10) for i = 0, 3 do local a = (i + s / 4) * pi / 2 b:m(0, cos(a) * r * .48, r * .5 + sin(a) * r * .48 - .5, 10.3, 1.3, 1.3, KOSC) end o:m(0, 7, 0, 8.6, 9, .5, KRE)
		local function na(x, kat, sz, gr, wy, k) local a = kat + s * pi / 2 b:m(x, -cos(a) * r * .5, r * .5 + sin(a) * r * .5 - wy / 2, sz, gr, wy, k) end
		for i = 0, 11 do na(-4, i * pi / 6, 1.6, 2.4, 2.4, ZLO) end na(-4, .5, 2.4, 3, 2.8, TUR)
		for q = -1, 1, 2 do na(q * 2 + 1, .5, 2.4, 1.6, 2.4, PAP) na(q * 2 + 1, .5, 1.3, 2.4, 1.3, TUC) na(q * 2 + 1, .86, 3, 2, .9, INK) end na(1, -.1, 2.6, 1.8, 1.2, CZ)
		b:m(0, 0, r * .5 - 1, 13, 2, 2, TER)
		return R.duszek(o, { prog = .55, hatch = true })
	else for i = 0, 3 do kr(b, 0, 0, i * 2.6, r - i % 2 * .7, 2.7, i % 2 == 0 and KRE or PAP) end kr(b, 0, 0, 10.2, r * .5, .8, TER) kr(b, 0, 0, 10.8, r * .3, .4, INK) b:m(r * .5, -1, 1, 1, 3.4, 6, PAP) end
	-- mina supermodela: długie rzęsy i złota przepaska
	local y = -r * .5
	for q = -1, 1, 2 do
		if chu then for i, c in { PAP, INK, PAP } do tarcza(b, q * 1.6, y - .2 - i * .3, 6.4, 2.8 - i * .8, .5, c) end
		else b:m(q * 2.4, y - .3, 5, 2.6, .7, f == 12 and 1.4 or 2.6, PAP) b:m(q * 2.2, y - .7, 5.1, 1.3, .5, f == 12 and 1.2 or 1.9, TUC) b:m(q * 2.6, y - .8, f == 12 and 6.2 or 7.4, 3.4, .7, .8, INK) b:m(q * 4.2, y - .7, f == 12 and 6.8 or 8, 1, .7, 1, INK) end
	end
	b:m(0, y - .4, chu and 3 or 2.6, chu and 1.6 or 2.6, .8, chu and 1.8 or 1.1, CZ) if not chu then b:m(-3.8, y - .3, 3.6, .8, .5, .8, INK) kr(b, 0, 0, 8.6, r + .5, 1.2, ZLO) b:m(3, y - 1, 8, 2.4, .9, 2.4, TUR) end
	-- rączki: na biodrach albo poprawia lok
	for q = -1, 1, 2 do if chu then b:at(q * .3, 0, .5, 0, 1, 0, q * 60):m(0, 0, -5, .9, .9, 5, INK) elseif q > 0 and f < 4 and f > 1 then b:m(q * 7.6, -1, 6, .9, .9, 5, INK) b:m(q * 6.4, -2, 10.6, 3, .9, .9, INK) else b:m(q * 8, 0, 3, .9, .9, 4, INK) b:m(q * 7, 0, 2.6, 2.4, .9, .9, INK) end end
	if chu then for i = 0, 2 do local a = f * .9 + i * 2.1 b:m(cos(a) * 5.6, sin(a) * 5.6, 13, 1.3, 1.3, 1.3, i == 0 and ZLJ or PAP) end end
	return R.duszek(o, { prog = .55, hatch = true })
end
return M
