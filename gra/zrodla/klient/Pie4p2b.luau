--!native
--!optimize 2
-- Boss: MADAME JINX, pani pecha. Diablica w sukni z odłamków lustra, z parasolem otwartym na złość i podkową do góry nogami na głowie.
-- Zwykły atak: wachlarz z siedmiu odłamków, rozłożony od lewej i składany od prawej. Jej pomysł: arena to pęknięte lustro z ośmiu kawałków, a nad nim krąży wielka koniczyna. Wybucha wszystko poza kawałkiem, na który opadnie, a kto ją złapie, oddaje pecha właścicielce.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Pie4n)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local M = { SK = 2.35 }
B.M = M
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, kr, tar, kula, oko = PAL.tusz, PAL.papier, Na.kr, Na.tar, Na.kula, Na.oko
local KAR, KARC, KARJ, KRE, TU, TUJ, TUC = PAL.i4kar, PAL.i4karc, PAL.i4karj, PAL.i4kre, PAL.i4tur, PAL.i4turj, PAL.i4turc
local ZL, ZLC, ZA, WA, GR, GRJ, ME, MEC, MEJ, SZ = PAL.i4zlo, PAL.i4zloc, PAL.i4zar, PAL.i4wat, PAL.i4gra, PAL.i4graj, PAL.i4met, PAL.i4metc, PAL.i4metj, PAL.i4watb
local SK, SKC, FI, FIC, FIJ, SU, SUC, DEJ, DE = PAL.i4ski, PAL.i4skic, PAL.i4fio, PAL.i4fioc, PAL.i4fioj, PAL.i4suk, PAL.i4sukc, PAL.i4futj, PAL.i4fut
local POLA, RU1 = 8, 15.8 -- jak w Pie4p2.luau: tam jest namalowane lustro

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
local SZKLO = { SZ, MEJ, TUJ }
-- odłamek lustra: ostry u dołu, z białym odblaskiem; o = układ z górą odłamka w 0, wisi w dół
local function odlam(o, sz, wy, n) local k = SZKLO[n % 3 + 1] o:m(0, 0, -wy * .45, sz, .7, wy * .5, k) o:m(sz * .08, 0, -wy * .75, sz * .66, .7, wy * .34, k) o:m(sz * .14, 0, -wy, sz * .3, .7, wy * .3, k) o:m(-sz * .22, -.4, -wy * .5, sz * .16, .4, wy * .42, PAP) end
M.odlam = odlam
-- koniczyna leżąca płasko: n listków, k = wielkość listka
local function konicz(o, x, y, z, k, n, c, j) for i = 0, n - 1 do local a = (i + .5) * 2 * pi / n local l = o:at((x + cos(a) * k * .78) * .1, (y + sin(a) * k * .78) * .1, z * .1, math.deg(a) + 90) for q = -1, 1, 2 do l:m(q * k * .24, -k * .14, 0, k * .52, k * .62, k * .26, c) end l:m(0, k * .16, 0, k * .7, k * .6, k * .26, c) l:m(0, 0, k * .24, k * .16, k * .7, .4, j) end end
M.konicz = konicz
-- parasol: rączka wzdłuż z, czasza u góry; otw 0 = złożony, 1 = otwarty
local function parasol(o, otw, dl) o:m(0, 0, 0, .8, .8, dl, MEJ) o:m(0, .9, -.6, .9, 2.4, .9, DE) o:m(0, 1.8, -.2, .9, .8, 1.6, DE)
	if otw == 0 then for i = 0, 3 do kr(o, 0, 0, dl * .34 + i * dl * .16, 3.4 - i * .7, dl * .17, i % 2 == 0 and FI or SU) end o:m(0, 0, dl, .9, .9, 1.6, ZL) return end
	for i = 0, 3 do local r = 7.6 - i * 1.9 for j = 0, 9 do local a = j * pi / 5 local c = o:at(cos(a) * (r - .8) * .1, sin(a) * (r - .8) * .1, (dl - 3.6 + i * 1.3) * .1, j * 36 + 90) c:m(0, 0, i == 0 and j % 2 == 0 and -.7 or 0, 2 * r * .325 + .3, 2, i == 0 and j % 2 == 0 and 2 or 1.4, j % 2 == 0 and FI or SU) end end
	kr(o, 0, 0, dl + 1.4, 2.4, .9, KAR) o:m(0, 0, dl + 2, .9, .9, 2, ZL)
end
M.parasol = parasol
-- p: bob, prze, bok, la/ra, lb/rb, zg (zgięcie), s kołysanie spódnicy, wach = odłamki w prawej łapie, me = mina (0 uśmiech, 1 śmiech, 2 zawrót, 3 złość), oba = odłamki w obu, rozp = o ile rozkłada się suknia, par = parasol w lewej: 1 na ramieniu, 2 w górze, 3 złożony
local function postac(o, p, f)
	local s, ro = p.s or 0, p.rozp or 0
	local g = o:at(0, 0, (p.z or 0) * .1, p.obr or 0, 1, p.lez or 0)
	-- suknia: halka z koniczyn i dwa piętra odłamków
	kr(g, 0, 0, .4, 9.4, 9, FIC) kr(g, 0, 0, .4, 11.6, 1.6, FI) for i = 0, 6 do local a = i * 2 * pi / 7 + s * .1 g:at(cos(a) * .6, sin(a) * .6, .16, math.deg(a) + 90):m(0, 0, 0, 1.8, .6, 1.8, i % 2 == 0 and SU or TU) end
	for i = 0, 9 do local a = i * pi / 5 + s * .12 local c = g:at(cos(a) * .42, sin(a) * .42, .98, math.deg(a) + 90, 1, -24 - ro - sin(a * 2 + s) * 5) odlam(c, 4.8, i % 2 == 0 and 9.4 or 7.8, i) end
	for i = 0, 6 do local a = i * 2 * pi / 7 + pi / 2 - s * .1 local c = g:at(cos(a) * .34, sin(a) * .34, 1.22, math.deg(a) + 90, 1, -36 - ro * .7 - cos(a * 2 + s) * 4) odlam(c, 4, 6, i + 1) end
	-- ogon z listkiem koniczyny na końcu
	for i = 0, 4 do g:m(sin(i * .8 + f * .7) * 1.2, 6.6 + i * 1.5, 7 + i * 1.6, 1.3, 1.8, 1.8, SKC) end konicz(g:at(sin(4 * .8 + f * .7) * .12, 1.4, 1.6, 0, 1, 90), 0, 0, 0, 2.2, 3, SU, TUJ)
	local b = g:at(0, 0, 1.12 + (p.bob or 0) * .1, 0, 1, p.prze or 0, p.bok or 0)
	b:m(0, 0, 0, 5.4, 4.6, 2, FIC) b:m(0, 0, 1.8, 6.6, 5, 4.6, FIC) b:m(0, -.6, 1.8, 3, 4.8, 4.4, FI) for i = 0, 2 do b:m(0, -3.1, 2 + i * 1.3, .7, .4, .7, MEJ) end for q = -1, 1, 2 do b:at(q * .28, -.24, .7, q * 14, 1, 6, q * 10):m(0, 0, -5, 1.8, .7, 5.4, q < 0 and SZ or MEJ) end b:m(0, 0, 6.2, 3, 3, 1.4, SK) b:m(0, 0, 0, 6.2, 5.2, 1, TU)
	-- broszka z trzynastką
	b:m(0, -3.1, 5.6, 3, .8, 2.2, ZL) b:m(-.8, -3.6, 6, .5, .4, 1.4, INK) for i = 0, 2 do b:m(.6, -3.6, 6 + i * .55, .9, .4, .3, INK) end b:m(1, -3.6, 6, .35, .4, 1.4, INK)
	local pr, le
	for q = -1, 1, 2 do
		local a, w = q < 0 and (p.ra or -20) or (p.la or -20), q < 0 and (p.rb or 24) or (p.lb or 24)
		local u = b:at(q * .38, 0, .6, 0, 1, a, q * -w) u:m(0, 0, -2.2, 3, 3, 2.6, FI) u:m(0, 0, -3.4, 2, 2.2, 2.6, SK)
		local v = u:at(0, 0, -.38, 0, 1, p.zg or -40) v:m(0, 0, -3.6, 1.8, 1.8, 3.8, FI) v:m(0, 0, -5, 2.2, 2.2, 1.8, FI) v:m(0, 0, -1, 2.2, 2.2, .7, TU) if q < 0 then pr = v else le = v end
	end
	if p.wach then for _, v in p.oba and { pr, le } or { pr } do for i = -2, 2 do local c = v:at(0, -.08, -.5, 0, 1, -100, i * 20 + 180) c:m(0, 0, 0, .1, .1, .1, PAP) odlam(c, 3, 6.4, i + 3) end end end
	if p.par == 1 then parasol(b:at(.5, .2, .5, 0, 1, -34, 26), 1, 13) elseif p.par then parasol(le:at(0, 0, -.42, 0, 1, p.par == 3 and 150 or 174), p.par == 3 and 0 or 1, 12) end
	-- głowa: długi potargany warkocz, rogi, a między rogami podkowa do góry nogami, z której kapie resztka szczęścia
	local h = b:at(0, -.04, .74, p.glo or 0, 1.28, p.gl or 0, p.glb or 0)
	h:m(0, 0, 0, 7, 6.2, 5.8, SK) h:m(0, 0, .8, 7.8, 5.6, 4, SK) h:m(0, -3.3, .6, 2.6, .9, 1.6, SK) h:m(0, -3.9, 1.7, 1, .5, .7, INK)
	h:m(0, .8, 3.6, 8.6, 6.4, 3, FIC) h:m(0, 2.6, -.6, 8.4, 2.6, 5, FIC) h:m(-2.2, -3, 4, 3.6, 1.2, 1.8, FIC) h:m(-3.9, -2.4, 2.4, 1.3, 1.8, 3, FIC) h:m(1.6, .4, 6.4, 3, 3, .8, FI) h:m(-3.4, 1, 6.2, 1.8, 2, 1.4, FI) for i = 0, 2 do h:m(3.6 + i * .5, 2.4, -1.4 - i * 2, 2 - i * .3, 2, 2.2, i % 2 == 0 and FIC or FI) end h:m(4.8, 2.4, -6.4, 1.8, 1, 1.2, KAR)
	local u = h:at(-.06, .04, .62, 0, 1, -8, -7) for q = -1, 1, 2 do u:m(q * 2.1, 0, 0, 1.6, 1.4, 3, ME) u:m(q * 1.8, 0, 2.6, 1.6, 1.4, 1.6, MEJ) u:m(q * 2.1, -.7, 1.4, .6, .4, .7, INK) end u:m(0, 0, 3.6, 3.4, 1.4, 1.5, MEJ) u:m(0, -.7, 4, .6, .4, .7, INK) u:m(-2.1, 0, -.9 + (f % 2) * .4, .8, .8, .8, ZA)
	for q = -1, 1, 2 do
		local r = h:at(q * .36, 0, .6, 0, 1, 0, q * 34) r:m(0, 0, 0, 1.8, 1.8, 2, GRJ) r:at(0, 0, .18, 0, 1, 0, q * -34):m(0, 0, 0, 1.3, 1.3, 2.2, SKC)
		h:m(q * 4.4, 0, 2.2, 1.4, 1.6, 1.8, SKC) h:at(q * .45, -.02, .14, 0, 1, 0, q * 10):m(0, 0, -1.6, 1.1, .6, 3, q < 0 and SZ or TUJ)
		if p.me == 2 then for _, k in { 45, -45 } do h:at(q * .2, -.33, .36, 0, 1, 0, k):m(0, 0, -1.2, .7, .5, 2.4, INK) end
		elseif p.me == 1 then h:at(q * .2, -.33, .32, 0, 1, 0, q * 24):m(0, 0, 0, 2.2, .5, .8, INK) else oko(h, q * 1.9, -3.1, 2.4, 1.6, 1.9, PAP, SUC) h:at(q * .2, -.35, .43, 0, 1, 0, q * (p.me == 3 and -26 or 14)):m(q * .2, 0, 0, 2.2, .5, .7, FIC) end
		h:m(q * 1.3, -3.6, .9, 1, .4, .7, SKC)
	end
	h:at(-.3, -.33, .13, 0, 1, 0, 20):m(0, 0, 0, 1.8, .4, .7, PAP) -- plaster
	if p.me == 1 then h:m(0, -3.9, .1, 2.6, .5, 1.3, KARC) h:m(0, -4.1, .9, 2, .4, .5, PAP) elseif p.me == 2 then h:m(0, -3.9, .2, 1.2, .5, 1, INK) else h:m(.2, -3.9, .5, 2, .5, .7, KARC) h:m(1.3, -3.9, .9, .6, .5, .5, KARC) end
	return b, h, pr, le
end
function M.dama(rot, an, f)
	local o = R.model(rot, M.SK)
	local p = { me = 0 }
	if an == "stoi" then p = { bob = ({ 0, .3, .5, .3 })[f + 1], s = sin(f * pi / 2) * .5, la = -40, ra = -30, lb = 6, rb = 40, zg = -96, me = 0, par = 1 }
	elseif an == "idzie" then local a = f / 8 * 2 * pi p = { s = sin(a) * 1.4, bob = abs(cos(a)) * .8, prze = 7, la = -40, ra = -30 - sin(a) * 24, me = 0, rozp = 4, par = 1 }
	elseif an == "wach" then local e = ({ 0, 1, 2, 3 })[f + 1] p = { ra = -84, rb = 66 - e * 44, zg = -6, la = 24, lb = 34, obr = 24 - e * 16, wach = true, me = 3, prze = 8, rozp = 6 }
	elseif an == "kula" then p = { ra = -150, rb = 10 + (f % 2) * 24, zg = -30, la = -30, lb = 60, me = 1, bob = f % 2 * .6, s = f % 2 == 0 and .8 or -.8, gl = -10 }
	elseif an == "kicha" then p = f == 0 and { ra = -110, la = -110, rb = 10, lb = 10, zg = -70, me = 2, gl = -24, prze = -10, bob = .8 } or { ra = 30, la = 30, rb = 40, lb = 40, zg = -10, me = 1, gl = 8, prze = 16, bob = -1, rozp = 14 }
	elseif an == "wajcha" then p = f == 0 and { ra = -165, rb = 24, zg = -8, me = 0, gl = -12, par = 3, la = 10 } or { ra = -88, rb = -6, zg = -8, me = 1, prze = 10, bob = -.4, par = 3, la = 10 }
	elseif an == "pcha" then p = { ra = f == 0 and -40 or -88, la = f == 0 and -40 or -88, zg = f == 0 and -90 or -4, lb = 4, rb = 4, prze = f == 0 and -8 or 18, me = 3, rozp = f * 8 }
	elseif an == "wola" then p = { la = -160, lb = 20, ra = -120 + (f % 2) * 50, rb = 40, zg = -10, me = 1, bob = f % 2 * .5, s = f % 2 == 0 and .6 or -.6, par = 2 }
	elseif an == "bank" then p = { la = -140, ra = -140, lb = 52, rb = 52, zg = -10, me = 1, bob = f * .8, gl = -14, rozp = 10 + f * 6, s = f == 0 and .5 or -.5 }
	elseif an == "oglusz" then p = { la = 6, ra = 6, lb = 30, rb = 30, zg = -8, prze = 6, bok = ({ -9, 0, 9, 0 })[f + 1], glb = ({ 14, 0, -14, 0 })[f + 1], gl = 14, me = 2, rozp = 16, bob = -1.4 }
	elseif an == "ryczy" then p = { la = -160, ra = -100, lb = 30, rb = 70, zg = -20, me = 3, wach = true, rozp = 14 + f * 6, bob = f * .6, prze = -6, par = 2 }
	elseif an == "uklon" then p = { la = -30, lb = 60, ra = -90, rb = -30, zg = -40, prze = f == 0 and 10 or 20, gl = f == 0 and 0 or 4, me = 0, rozp = 8 } end
	local b, h, pr, le = postac(o, p, f)
	if an == "kula" then konicz(pr:at(0, 0, -.9, 0, 1, 90), 0, 0, 0, 3.4, 4, SU, TUJ)
	elseif an == "oglusz" then Na.gwiazdki(h, 10.4, 6, f)
	elseif an == "bank" then for i = 0, 7 do local a = i * pi / 4 + f * .4 odlam(o:at(cos(a) * 1.3, sin(a) * 1.3, 2.7 + (i % 3) * .3, i * 40, 1, 30), 2.4, 4, i) end end
	return R.duszek(o, { prog = .65 })
end
function M.nic() local o = R.model(0, 1) o:m(0, 0, 0, .2, .2, .2, INK) return R.duszek(o, { prog = .9 }) end
-- odłamek leżący na ziemi, obrócony o f * 22,5 stopnia; +16 = ciemną stroną do góry
function B.POC.i4odl(f) local o = R.model((f % 16) * 22.5, 2.1) local k = f >= 16 and FI or SZKLO[f % 3 + 1] o:m(0, 2.4, .5, 5, 4, .8, k) o:m(.4, -.8, .5, 3.8, 4, .8, k) o:m(.8, -4, .5, 1.8, 3.4, .8, k) if f < 16 then o:m(-1, .6, 1.2, .9, 5, .3, PAP) o:m(.8, 1.4, 1.2, .5, 3, .3, PAP) else o:m(.4, 0, 1.2, 1.6, 4, .3, FIC) end return R.duszek(o, { prog = .4 }) end
-- odłamek, który leci i się kręci
function B.POC.i4rzut(f) local o = R.model(45, 1.9) local c = o:at(0, 0, .5, f * 45, 1, 70, f % 2 * 10) odlam(c:at(0, 0, .3), 4, 7.4, f) return R.duszek(o, { prog = .4 }) end
-- wielka czterolistna koniczyna: 0-7 krąży i się obraca, 8-9 leży i mruga
function B.POC.i4konicz(f) local o = R.model(45, 2.7) local g = o:at(0, 0, .1, f < 8 and f * 11.25 or 0) konicz(g, 0, 0, 0, 6, 4, f == 9 and TU or SU, TUJ) g:m(0, 0, 1, 2, 2, 1.2, TUJ) for i = 0, 3 do g:m(1.4 + i * .9, -6.4 - i * 1.3, 0, 1.2, 1.7, 1, SUC) end if f >= 8 then for i = 0, 3 do local a = i * pi / 2 + f * .8 o:m(cos(a) * 7, sin(a) * 7, 3 + (f - 8) * 2, 1, 1, 1.4, ZA) end end return R.duszek(o, { prog = .5 }) end
-- podkowa spadająca z nieba (zawsze wraca końcami w dół)
function B.POC.i4podk(f) local o = R.model(45 + f * 45, 1.9) for i = 0, 6 do local a = math.rad(-30 + i * 40) o:m(cos(a) * 3.2, 0, 3.4 + sin(a) * 3.4, 2.2, 1.8, 2, i % 2 == 0 and MEJ or ME) if i % 2 == 0 then o:m(cos(a) * 3.2, -1, 4 + sin(a) * 3.4, .6, .4, .6, INK) end end return R.duszek(o, { prog = .4 }) end
-- drabina: f = kierunek (0-7) * 5 + pochylenie 0..4
function M.drabina(f)
	local k, e = floor(f / 5), f % 5 local o = R.model(k * 45, 2.2) local t = o:at(0, 0, 0, 0, 1, ({ 0, 8, 26, 54, 84 })[e + 1])
	for q = -1, 1, 2 do for i = 0, 6 do t:m(q * 3.2, 0, i * 4.1, 1.3, 1.4, 4.2, i % 2 == 0 and DEJ or DE) end t:m(q * 3.2, 0, 28.6, 1.6, 1.7, .8, KAR) end for i = 0, 6 do t:m(0, 0, 2 + i * 3.9, 5.6, 1, 1.1, ZL) end
	if e < 3 then t:m(0, -.8, 25, 3.4, 3, 3, MEJ) t:m(0, -.8, 27.8, 3.6, 3.2, .6, SU) end
	return R.duszek(o, { prog = .5 })
end
B.POC.i4drab = M.drabina
-- lustro wróżące: s = 0 mgła, 1 parasol, 2 podkowa, 3 trzynastka, 4 solniczka, 5 pęknięte (jej własne odbicie); f = migocze
function M.lustro(s, f)
	local o = R.model(45, 2.6)
	o:m(0, 0, 0, 13, 6, 2, FIC) o:m(0, 0, 2, 10, 4.6, 1.4, FI) for q = -1, 1, 2 do kr(o, q * 6.6, 0, 0, 2.6, 19, FI) kr(o, q * 6.6, 0, 19, 3.4, 1.4, ZL) o:m(q * 6.6, 0, 20.2, 1.4, 1.4, 2.4, GRJ) for i = 0, 3 do o:m(q * 6.6, -1.3, 4 + i * 4, 1, .8, 1, (i + f) % 2 == 0 and ZA or TU) end end
	o:m(0, .4, 3.4, 11, 2, 16, FIC) o:m(0, .4, 19.4, 8, 2, 2, FI) o:m(0, .4, 21.4, 4, 2, 1.6, ZL) o:m(0, -.8, 21.4, 1.4, .8, 1.2, KAR)
	o:m(0, -.8, 4.2, 10, .8, 14.6, s == 5 and FIC or GRJ) o:m(0, -.8, 18.8, 6.4, .8, 1.2, GRJ)
	local y = -1.5
	if s == 0 then for i = 0, 6 do local x = sin(i * 1.3 + f * .8) * 2.6 o:m(x, y, 5.2 + i * 1.9, 4.6 - abs(i - 3) * .5, .5, 1.1, (i + f) % 2 == 0 and FIJ or FI) end
	elseif s == 1 then o:m(0, y, 7, .7, .5, 6, MEJ) o:m(.9, y, 6.4, 1.8, .5, .7, MEJ) for i = 0, 2 do o:m(0, y, 12 + i * 1.4, 8 - i * 2.2, .5, 1.5, i == 1 and KRE or KAR) end o:m(0, y, 16.2, .8, .5, 1.2, ZL)
	elseif s == 2 then for q = -1, 1, 2 do o:m(q * 2.6, y, 7, 1.8, .5, 6, MEJ) o:m(q * 2, y, 12.4, 1.8, .5, 1.8, MEJ) for i = 0, 1 do o:m(q * 2.6, y - .4, 8.4 + i * 2.4, .6, .3, .8, INK) end end o:m(0, y, 13.4, 4, .5, 1.8, MEJ)
	elseif s == 3 then o:m(-2.8, y, 7, 1.5, .5, 9, ZA) o:m(-3.8, y, 14, 1, .5, 1.2, ZA) for i = 0, 2 do o:m(1.6, y, 7 + i * 3.8, 3.8, .5, 1.4, ZA) end for i = 0, 1 do o:m(3, y, 8.2 + i * 3.8, 1.4, .5, 2.8, ZA) end
	elseif s == 4 then local g = o:at(0, 0, 1.4, 0, 1, 0, 130) g:m(0, y, -3, 4.4, .5, 5, SZ) g:m(0, y, 2, 3.6, .5, 1.6, ME) for i = 0, 5 do o:m(1.6 + (i % 3) * .9, y, 5 + i * .9, .7, .5, .7, PAP) end
	else o:m(0, y, 8, 5, .5, 5, SK) for q = -1, 1, 2 do o:m(q * 2, y, 13, 1, .5, 1.8, GRJ) for _, k in { 45, -45 } do o:at(q * .12, y * .1 - .03, 1.1, 0, 1, 0, k):m(0, 0, -.8, .5, .3, 1.6, INK) end end o:m(0, y - .3, 8.8, 1.2, .3, 1, INK)
		for i = 0, 6 do local a = i * 2 * pi / 7 + .3 for j = 1, 3 do o:m(cos(a) * j * 1.7 + sin(j * 3 + i) * .3, y - .5, 11.4 + sin(a) * j * 2.3, .7, .3, 1.3, PAP) end end end
	if s > 0 and s < 5 then o:m(-3.9, y, 5.4 + f % 2, .7, .4, 4, FIJ) end
	return R.duszek(o, { prog = .5 })
end
function B.POC.i4lustr(f) return M.lustro(floor(f / 10), f % 10) end
-- parasol spada z nieba powoli, otwarty: 0-3 obraca się; solniczka w locie; czarny kot biegnie: f = kierunek (0-7) * 4 + klatka
function B.POC.i4spad(f) local o = R.model(45, 1.9) parasol(o:at(0, 0, 0, f * 9, 1, sin(f * pi / 2) * 8, cos(f * pi / 2) * 8), 1, 11) return R.duszek(o, { prog = .5 }) end
function B.POC.i4soln(f) local o = R.model(45, 1.9) local c = o:at(0, 0, .5, 0, 1, f * 45) c:m(0, 0, -3, 3.8, 3.8, 5, SZ) c:m(0, 0, -2, 4.2, 3, 3, SZ) c:m(0, -2, -1.6, 2, .4, 1.8, KAR) c:m(0, 0, 2, 3.4, 3.4, 1.4, ME) c:m(0, 0, 3.4, 2.4, 2.4, .8, MEC) return R.duszek(o, { prog = .4 }) end
function B.POC.i4czkot(f)
	local k, e = floor(f / 4), f % 4 local o = R.model(k * 45, 1.9) local g = o:at(0, 0, .28 + (e % 2) * .12, 0, 1, ({ -10, 0, 10, 0 })[e + 1])
	g:m(0, 1, 0, 3.4, 8, 3.2, GR) g:m(0, -3.6, 1.6, 4.4, 3.6, 3.6, GR) g:m(0, -5.4, 2, 2, .8, 1.2, GRJ) for q = -1, 1, 2 do g:m(q * 1.4, -3.4, 5, 1.2, 1.2, 1.5, GR) g:m(q * 1.1, -5.4, 3.2, 1.1, .5, 1.3, ZA) local a = e == 0 and 50 or e == 2 and -30 or 10 g:at(q * .12, -.2, .04, 0, 1, -a):m(0, 0, -3, 1.1, 1.3, 3.2, GR) g:at(q * .12, .44, .04, 0, 1, a):m(0, 0, -3, 1.1, 1.3, 3.2, GR) end
	g:m(0, -1.8, 1, 3.8, .9, 2.8, FI) for i = 0, 3 do g:m(sin(i + e) * .6, 5.4 + i * 1.4, 2.6 + i * 1, 1.1, 1.7, 1.2, GR) end return R.duszek(o, { prog = .45 })
end

-- ---------- lista ----------
B.T = { i4jinx = { n = "MADAME JINX", hp = 385000, bije = 3.6, exp = 350, zl = { 1600, 2050 }, r = 1.7, wys = 6.6, pas = 8.8, prog = 40, hoj = 6, od = 40, odr = 0, panc = 30, zyw = 15, boss = true, dud = true, kol = { SZ, FI, SU, MEJ, FIC } } }
B.STANY = { "i4wach", "i4szukaj", "i4wrozy", "i4drabiny", "i4koty", "i4zycz", "i4uklon" }
local ODL, LIS, ISK, SOL = { SZ, MEJ, TUJ, PAP }, { SU, TU, SUC, TUJ }, { ZA, TUJ, PAP }, { PAP, MEJ, PAP }
local G_, Be_ = nil, nil
-- kawałek lustra pod punktem (0..7)
local function pole(w, x, y) return floor(math.atan2(y - w.dy, x - w.dx) / (2 * pi) * POLA + 16) % POLA end
B.pole = pole

function B.start(N, RU)
	local G, Be, los, sypnij, poc, obrot = N.G, N.Be, N.los, N.sypnij, N.poc, N.obrot
	G_, Be_ = G, Be
	local cZA, cKR, cFI, cTU = O.c(ZA), O.c(KRE), O.c(FIJ), O.c(TUJ)
	local S = {}
	local U = Na.boss({ N = N, S = S, ZA = "i4wach", SILA = { 1, 1.1, 1.2 }, odp = { .7, .5, .35 },
		POPIS = { { "i4szukaj", "i4wrozy", "i4drabiny" }, { "i4koty", "i4szukaj", "i4drabiny", "i4wrozy" }, { "i4zycz", "i4koty", "i4wrozy", "i4drabiny" } },
		gniew = function(w, fa) G.dzwiek("wielkie", 1, 1.1) G.dzwiek("g_smiechK", 1.1, .8) G.dzwiek("g_p4szklo", 1, .9) G.wstrzas(8) sypnij(w.x, w.y, 3, 44, ODL, 11) if fa == 3 then Na.nap("TOUGH LUCK!", TUJ) end end,
		idz = function(w, dt, dx, dy, d) obrot(w, G.cel(w, dx, dy), 260 * dt) if d > 7 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end end })
	local stan, wolny, oglusz, sila = U.stan, U.wolny, U.oglusz, U.sila
	-- SHARP FAN: siedem odłamków od lewej do prawej, a potem z powrotem
	function S.i4wach(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.a, q.str = true, G.cel(w, dx, dy), 1 w.rot = q.a G.dzwiek("g_p4szklo", .8, 1.4)
			local function rozdaj(od, wst)
				for j = 0, 6 do
					local i = wst and 6 - j or j local a = q.a + (i - 3) * 17 local c, s = G.kier(a) local r16 = floor(((a + 360) % 360) / 22.5 + .5) % 16
					Be.pas(w.x, w.y, a, 10.4, .92, od + j * .085, sila(w, 17, 22), w, function()
						if j % 2 == 0 then G.dzwiek("g_p4szklo", .6, 1.1 + j * .08) end sypnij(w.x + c * 6, w.y + s * 6, 1, 4, ODL, 4)
						if wst then for k = 1, 2 do Na.obraz(N, w, "i4odl", 0, 0, .3, .22, function(p, e) local r = (2.4 + k * 3.4) * (1 - e) p.x, p.y = w.x + c * r, w.y + s * r return r16 + 16 end) end
						else for k = 1, 2 do Na.obraz(N, w, "i4odl", 0, 0, .1, .62 + (6 - j) * .17, function(p) local r = (2.4 + k * 3.4) * min(1, p.t / .14) p.x, p.y = w.x + c * r, w.y + s * r p.z = max(.1, .8 - p.t * 4) return r16 end) end end
					end, { od = 1.4, kolor = wst and cFI or cTU })
				end
			end
			rozdaj(.62, false) q.dr = function() rozdaj(.5, true) end
		end
		if q.dr and w.t > 1.05 then q.dr() q.dr = nil G.dzwiek("g_p4szklo", .8, 1) end
		if w.t > 2.35 then wolny(w) end
	end
	-- lustro pęka kawałek po kawałku, od przeciwnej strony; bez = kawałek z koniczyną (zostaje cały)
	local function pekaj(w, bez, dl)
		for i = 0, POLA - 1 do if i ~= bez then local a = (i + .5) / POLA * 2 * pi local kx, ky = cos(a), sin(a) local da = abs((i - bez + POLA / 2) % POLA - POLA / 2)
			Be.stozek(w.dx, w.dy, G.kat(kx, ky), 180 / POLA, 17.8, dl + (4 - da) * .07, sila(w, 28, 34), w, function() for _, r in { 4, 8.6, 13.4 } do sypnij(w.dx + kx * r, w.dy + ky * r, 1.8, 6, ODL, 9) end G.dzwiek("g_p4szklo", .7, .8 + da * .1) end, { kolor = i % 2 == 0 and cFI or cKR }) end end
	end
	-- FIND THE CLOVER: koniczyna krąży nad lustrem, zwalnia i opada na jeden kawałek
	local function szuka(w, dt, dx, dy, q, fa, zycz)
		w.kx, w.ky = 0, 0
		if not w.bum then
			w.bum = true q.bez, q.kon, q.skok, q.zla = nil, nil, 0, nil q.dl = 2.9 local cel = floor(los(0, POLA - .01)) q.a1 = (cel + .5) / POLA * 2 * pi q.str = los(0, 1) < .5 and 1 or -1 q.obr_ = 2 * pi * 2.6 * q.str q.rz = 0
			G.dzwiek("g_p5czar", .9, 1.4) G.dzwiek("rzut", .8, 1) Na.baner(zycz and "MAKE A WISH!" or "FIND THE CLOVER!", zycz and "hold on. her nose tickles" or "stand where it lands", TUJ)
			q.kulp = Na.obraz(N, w, "i4konicz", w.x, w.y, 5, 30, function(p) return q.bez and not q.lec and 8 + floor(p.t * 5) % 2 or floor(p.t * 9) % 8 end)
		end
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		local k = q.kulp
		if not q.bez then
			-- kąt dochodzi do celu coraz wolniej, a pod koniec koniczyna opada kołysząc się jak liść
			local e = min(1, w.t / q.dl) local z = (1 - e) ^ 2 local a = q.a1 - q.obr_ * z local r = 11.6 - 1.2 * e k.x, k.y, k.z = w.dx + cos(a) * r, w.dy + sin(a) * r, .1 + 3.4 * (1 - Na.gl((e - .7) / .3)) + sin(w.t * 5) * .3 * (1 - e)
			q.teraz = pole(w, k.x, k.y) if q.teraz ~= q.ost then q.ost = q.teraz G.dzwiek("g_p4tik", .7, 1.6 - e * .7) end
			q.rz += dt if q.rz > (zycz and .3 or .62) and e < .9 then q.rz = 0
				if zycz then local x, y = G.za(w, .5) x, y = Na.przytnij(w, x + los(-3.4, 3.4), y + los(-3.4, 3.4), 16) Na.obraz(N, w, "i4podk", x, y, 12, .7, function(p, e2) p.z = 12 * (1 - e2 * e2) return floor(p.t * 16) % 8 end) Be.strefa(x, y, 1.4, .7, sila(w, 15, 20), w, function(a_, b_) G.dzwiek("rzmetal", .5, los(1, 1.4)) sypnij(a_, b_, 1, 6, { ME, MEJ, ZA }, 6) end, cTU)
				else local x, y = G.kier(G.cel(w, dx, dy) + los(-8, 8)) G.dzwiek("g_p4szklo", .5, 1.6) table.insert(poc, { typ = "i4rzut", x = w.x + x * 2, y = w.y + y * 2, z = .8, vx = x * 10, vy = y * 10, t = 0, dl = 1.8, dmg = sila(w, 14, 19), kto = w, r = .8 }) end end
			if e >= 1 then q.bez = q.teraz q.od_ = w.t G.dzwiek("g_pop", .9, .8) G.dzwiek("g_p5znak", .9, 1.3) sypnij(k.x, k.y, 1.6, 14, LIS, 6) if not zycz then pekaj(w, q.bez, 1.75) end q.czek = zycz and .9 or 2.03 end
		else
			local t = w.t - q.od_
			if zycz and q.skok == 0 and t > .9 then -- kichnęła, i koniczynę zdmuchnęło na sąsiedni kawałek
				q.skok = 1 q.stare = q.bez q.bez = (q.bez + q.str) % POLA q.od_ = w.t q.czek = 1.83 Na.nap("ACHOO!", PAP) G.dzwiek("g_p5kaszel", 1.1, 1.5) G.dzwiek("g_wiatr", .9, 1.4) sypnij(w.x, w.y, 2, 24, LIS, 10) pekaj(w, q.bez, 1.55) t = 0
			end
			local a = (q.bez + .5) / POLA * 2 * pi q.lec = false if q.skok == 1 then local e = min(1, t / .45) q.lec = e < 1 local a0 = (q.stare + .5) / POLA * 2 * pi a = a0 + q.str * e * 2 * pi / POLA k.z = .1 + sin(e * pi) * 3 else k.z = .1 end
			k.x, k.y = w.dx + cos(a) * 10.4, w.dy + sin(a) * 10.4
			if not q.kon and t > q.czek and (not zycz or q.skok == 1) then
				q.kon = w.t G.dzwiek("rozbicie", 1.2, .8) G.dzwiek("wybuch", .9, 1.1) G.wstrzas(9)
				if G.kot.hp > 0 and (G.kot.x - k.x) ^ 2 + (G.kot.y - k.y) ^ 2 < 2.5 ^ 2 then
					q.zla = true Na.baner("WHAT LUCK!", "her bad luck comes back to her", TUJ) G.dzwiek("poziom", 1, 1.2) G.dzwiek("wiwat", .9, 1.1) sypnij(k.x, k.y, 2, 30, LIS, 9) k.t = 99
					for i = 1, 9 do local x, y = w.x + los(-3, 3), w.y + los(-3, 3) local h = los(9, 15) Na.obraz(N, w, i % 3 == 0 and "i4soln" or "i4podk", x, y, h, .9 + i * .05, function(p, e2) p.z = h * max(0, 1 - e2 * e2 * 1.3) return floor(p.t * 16 + i) % 8 end) end
				else G.dzwiek("g_smiechK", .8, 1.1) k.t = 99 sypnij(k.x, k.y, 1.4, 10, LIS, 5) end
			end
			if q.kon and w.t > q.kon + (q.zla and .3 or .55) then local jest = q.zla q.bez, q.ost = nil, nil if jest then G.dzwiek("rzmetal", 1, .8) oglusz(w, 4) else wolny(w) end end
		end
	end
	function S.i4szukaj(w, dt, dx, dy, d, q, fa) szuka(w, dt, dx, dy, q, fa, false) end
	function S.i4zycz(w, dt, dx, dy, d, q, fa) szuka(w, dt, dx, dy, q, fa, true) end
	-- MIRROR, MIRROR: lustro pokazuje po kolei trzy złe znaki i każdy zaraz się spełnia; co trzeci raz zamiast ostatniego znaku widzi siebie i pęka
	function S.i4wrozy(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then
			w.bum, q.ile, q.wid, q.psuje = true, 0, 0, nil q.los_ = (q.los_ or 0) + 1 local s = { 1, 2, 3, 4 } for i = 4, 2, -1 do local j = floor(los(1, i + .99)) s[i], s[j] = s[j], s[i] end if q.los_ % 3 == 2 then s[3] = 5 end q.sy = s
			local ku = G.cel(w, dx, dy) + (los(0, 1) < .5 and 80 or -80) local x, y = G.kier(ku) q.mx, q.my = Na.przytnij(w, w.x + x * 5, w.y + y * 5, 14) G.dzwiek("g_p5czar", .9, .9) G.wstrzas(3) sypnij(q.mx, q.my, 2, 20, ODL, 6) Na.nap("MIRROR, MIRROR...", FIJ)
			local ox, oy = q.mx, q.my q.masz = Na.obraz(N, w, "i4lustr", ox, oy, 0, 12, function(p) p.z = p.t < .25 and (1 - p.t / .25) * 5 or 0 if q.psuje then p.x, p.y = ox + sin(p.t * 60) * .12, oy end return q.wid * 10 + floor(p.t * 6) % 2 end)
		end
		w.rot = G.kat(q.mx - w.x, q.my - w.y)
		if q.ile < 3 and w.t > 1.1 + q.ile * .8 then
			q.ile += 1 local s = q.sy[q.ile] q.wid = s G.dzwiek("g_p5znak", 1, .8 + q.ile * .12) G.wstrzas(2)
			if s == 1 then -- parasole: spadają otwarte, powoli i z obrotem
				for i = 1, 3 + fa do local x, y = G.za(w, .3) x, y = Na.przytnij(w, x + (i == 1 and 0 or los(-4.6, 4.6)), y + (i == 1 and 0 or los(-4.6, 4.6)), 17) local dl = .85 + i * .1 Na.obraz(N, w, "i4spad", x, y, 9, dl, function(p, e) p.z = 9 * (1 - e) return floor(p.t * 9) % 4 end) Be.strefa(x, y, 1.9, dl, sila(w, 20, 26), w, function(a, b) sypnij(a, b, 1.5, 12, { FI, SU, PAP }, 7) G.dzwiek("g_pop", .9, .7) end, cFI) end
			elseif s == 2 then -- podkowa: dwie fale w jej kształcie, przerwa z jednej strony jest bezpieczna
				local ku = G.kat(G.kot.x - q.mx, G.kot.y - q.my) + (los(0, 1) < .5 and 105 or -105) G.dzwiek("g_dzwon", .9, 1.1) for i = 0, 1 do Be.fala(q.mx, q.my, -i * 3.6, 19, 8.6, sila(w, 17, 22), w, { kolor = cTU, rot = ku + 180 + i * 40, luk = 150 }) end
			elseif s == 3 then -- trzynastka wypisana na ziemi: jedynka to pas, trójka to dwa łuki
				local x, y = G.za(w, .3) local function bum() G.dzwiek("grom", .5, 1.4) G.wstrzas(3) end local function dol(a, b) return x + (a + b) * .7071, y + (a - b) * .7071 end -- a w prawo ekranu, b w dół
				local ax, ay = dol(-2.7, -4.4) Be.pas(ax, ay, 45, 8.8, 1.3, .95, sila(w, 24, 29), w, bum, { kolor = cZA }) for i = -1, 1, 2 do local bx, by = dol(1.4, i * 2.2) Be.stozek(bx, by, 135, 118, 2.9, 1.05, sila(w, 24, 29), w, bum, { od = 1, kolor = cZA }) end
			elseif s == 4 then -- sól: solniczki lecą łukiem, a w rozsypanej soli grzęzną łapy
				for i = 0, 2 + fa do local x, y = G.kot.x + los(-6, 6), G.kot.y + los(-6, 6) if i == 0 then x, y = G.za(w, .35) end x, y = Na.przytnij(w, x, y, 16) table.insert(poc, { typ = "i4soln", x = q.mx, y = q.my, z = 4, X0 = q.mx, Y0 = q.my, X = x, Y = y, t = 0, dl = .7, po = function(a, b) sypnij(a, b, 1.4, 10, SOL, 5) Be.kaluza(a, b, 1.9, 4.5, { dmg = sila(w, 7, 10), ef = "lep", kolor = cKR }) G.dzwiek("szur", .7, 1.3) end }) end
			else q.psuje = w.t Na.baner("SEVEN YEARS OF BAD LUCK!", "the mirror saw her face", TUJ) G.dzwiek("g_piskK", 1, .8) G.dzwiek("g_p5peka", .9, 1) end
		end
		if q.psuje and w.t > q.psuje + .8 then
			q.psuje, q.masz.t = nil, 99 G.dzwiek("rozbicie", 1.2, .8) G.dzwiek("rozpad", 1, 1) G.wstrzas(7) sypnij(q.mx, q.my, 2.6, 44, ODL, 10) G.dzwiek("g_smiechK", .3, .5)
			for i = 1, 9 do local a = i * .7 local x, y = q.mx, q.my Na.obraz(N, w, "i4rzut", x, y, 4, .5 + i * .03, function(p, e2) p.x, p.y = x + (w.x - x) * e2 + cos(a) * 1.4 * e2, y + (w.y - y) * e2 + sin(a) * 1.4 * e2 p.z = 4 + sin(e2 * pi) * 3 - e2 * 2 return floor(p.t * 16 + i) % 8 end) end oglusz(w, 3.6) return
		end
		if q.ile >= 3 and not q.psuje and w.t > 3.7 then q.masz.t = 99 sypnij(q.mx, q.my, 1.6, 14, ODL, 6) wolny(w) end
	end
	-- LADDERS: drabiny wyrastają dookoła kotka i przewracają się na niego jedna po drugiej
	function S.i4drabiny(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if not w.bum then w.bum, q.wi, q.a0 = true, {}, los(0, 2 * pi) G.dzwiek("drewno", 1, .8)
			local n = 2 + fa for i = 1, n do local a = q.a0 + i * 2 * pi / n local x, y = Na.przytnij(w, G.kot.x + cos(a) * 7, G.kot.y + sin(a) * 7, 16.6) local v = { x = x, y = y, od = .85 + (i - 1) * .5, ust = nil } q.wi[i] = v v.k8 = floor(((G.kat(G.kot.x - x, G.kot.y - y) + 360) % 360) / 45 + .5) % 8
				v.p = Na.obraz(N, w, "i4drab", x, y, 0, 9, function(p) if p.t < .4 then p.z = -4 * (1 - p.t / .4) end local e = 0 if v.pad then local s = p.t - v.pad e = s < .15 and 1 or s < .27 and 2 or s < .36 and 3 or 4 end return v.k8 * 5 + e end) sypnij(x, y, 1.4, 8, { DE, DEJ, ZL }, 4) end end
		local kon = true
		for i, v in q.wi do
			if not v.ust and w.t > v.od then v.ust = true local x, y = G.zx(w, .25) + G.kot.x, G.zy(w, .25) + G.kot.y v.a = G.kat(x - v.x, y - v.y) v.k8 = floor(((v.a + 360) % 360) / 45 + .5) % 8 v.a = v.k8 * 45 v.pad = w.t + .28 v.p.t = w.t G.dzwiek("g_trzask", .6, 1.2)
				Be.pas(v.x, v.y, v.a, 9.4, 1.6, .66, sila(w, 25, 31), w, function() local c, s = G.kier(v.a) for r = 1, 4 do sypnij(v.x + c * r * 2.2, v.y + s * r * 2.2, 1, 6, { DE, DEJ, ZL }, 7) end sypnij(v.x + c * 9, v.y + s * 9, 1.6, 12, { SU, TUJ, SU }, 6) G.wstrzas(5) G.dzwiek("drewno", 1, .7) G.dzwiek("puszka", .7, 1) v.p.t = 99 end) end
			if not v.ust or w.t < v.od + 1 then kon = false end
		end
		if kon then wolny(w) end
	end
	-- BLACK CATS CROSSING: czarne koty przebiegają drogę na przemian z lewej i z prawej
	function S.i4koty(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.a = true, 0, floor(los(0, 3.99)) * 45 G.dzwiek("g_piskK", .9, 1.3) Na.nap("BLACK CATS CROSSING!", ZA) end
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		local n = fa == 3 and 5 or 4
		if q.ile < n and w.t > .3 + q.ile * .82 then
			local par = q.ile % 2 q.ile += 1 local ka = q.a + (par == 1 and 180 or 0) local c, s = G.kier(ka) local px, py = G.kier(q.a + 90) local dl = q.ile == 1 and 1.05 or .85 local k8 = floor(ka / 45 + .5) % 8
			for i = -7, 7 do if (i + 20) % 2 == par then local o_ = i * 2.7 local pl = sqrt(max(0, 20.5 ^ 2 - o_ * o_)) if pl > 4 then local x, y = w.dx + px * o_ - c * pl, w.dy + py * o_ - s * pl local op = (i * 7 % 5) * .02
				Be.pas(x - c * 5, y - s * 5, G.kat(c, s), pl * 2 + 10, 1.12, dl, sila(w, 24, 30), w, nil, { kolor = par == 0 and cZA or cFI })
				Na.obraz(N, w, "i4czkot", x, y, -9, dl + .3, function(p) local e = (p.t - (dl - .26) - op) / .5 if e < 0 then p.z = -9 return k8 * 4 end local r = pl * 2 * min(1, e) p.x, p.y, p.z = x + c * r, y + s * r, 0 return k8 * 4 + floor(p.t * 18) % 4 end) end end end
			U.zaraz(w, dl - .2, function() G.dzwiek("g_kroki", 1, 1.6 + par * .2) G.dzwiek("g_piskK", .5, 1.5 + par * .2) end) U.zaraz(w, dl, function() G.wstrzas(3) end)
		end
		if w.t > .3 + n * .82 + .75 then wolny(w, .5) end
	end
	RU.i4jinx = U.mysl
end

-- ---------- scenki ----------
-- Czarny kot obiega lustro coraz ciaśniej i przebiega pod drabiną, która stoi na samym środku; z podłogi tryska słup odłamków, a z niego wychodzi Madame Jinx, prosto pod drabiną. Drabina pada, ona nawet nie mruga.
B.SCENKI.i4jinx = { dl = 5.2, im = 3.5, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol, w.rot, w.x, w.y, w.z = 1, nil, 45, w.dx, w.dy, 0
	if N.raz("ku") then
		local function gdzie(tt) local e = min(1, tt / 1.7) local a, r = e * 2 * pi * (2 - e * .3), 15.4 * (1 - e * e) return w.dx + cos(a) * r, w.dy + sin(a) * r end
		table.insert(G.poc(), { wy = true, typ = "i4czkot", x = w.dx + 16, y = w.dy, z = 0, t = 0, dl = 1.75, stoi = true, fr = function(p) p.x, p.y = gdzie(p.t) local x, y = gdzie(p.t + .03) p.z = 0 return floor(((G.kat(x - p.x, y - p.y) + 360) % 360) / 45 + .5) % 8 * 4 + floor(p.t * 16) % 4 end }) G.dzwiek("g_kroki", 1, 1.5)
		table.insert(G.poc(), { wy = true, typ = "i4drab", x = w.dx - 1.3, y = w.dy + 1.3, z = 0, t = 0, dl = 4.7, stoi = true, fr = function(p) local e = p.t < 3.95 and 0 or p.t < 4.05 and 1 or p.t < 4.15 and 2 or p.t < 4.24 and 3 or 4 return 25 + e end })
	end
	if t < 1.75 then w.pod, w.stan, w.t = true, "i4niema", t if N.raz("kl" .. floor(t * 5)) then G.dzwiek("g_kroki", .7, 1.4) end if N.raz("mi" .. floor(t * 1.4)) then G.dzwiek("g_piskK", .6, 1.5) end
	elseif t < 2.9 then w.pod, w.stan, w.t = true, "i4niema", t
		if N.raz("br") then G.dzwiek("rozbicie", 1.1, .8) G.dzwiek("g_p4szklo", 1, .8) G.wstrzas(5)
			for i = 0, 25 do table.insert(G.poc(), { wy = true, typ = "i4rzut", x = w.dx, y = w.dy, z = 0, t = -i * .03, dl = 1.3, stoi = true, fr = function(p) if p.t < 0 then p.z = -9 return 0 end local a = i * .9 + p.t * 9 local r = 1.4 + min(1, p.t * 2) * 1.2 + (p.t > 1 and (p.t - 1) * 22 or 0) p.x, p.y, p.z = w.dx + cos(a) * r, w.dy + sin(a) * r, (i / 25) * 6.4 * min(1, p.t * 3) return floor(p.t * 14 + i) % 8 end }) end end
		if N.raz("sz" .. floor(t / .16)) then G.dzwiek("g_p4szklo", .5, 1 + t * .2) end
	elseif t < 3.9 then w.pod = nil w.stan, w.t = "stoi", t - 2.9 if N.raz("wy") then G.dzwiek("g_p5czar", 1, 1.1) G.wstrzas(5) N.pyl(w.x, w.y, 2.4, 40, ODL, 11, 2) end
	elseif t < 4.5 then w.stan, w.t = "stoi", t if t > 4.2 and N.raz("dr") then G.dzwiek("drewno", 1.2, .7) G.dzwiek("puszka", .8, 1) G.wstrzas(5) N.pyl(w.x - 5, w.y - 5, 2, 20, { DE, DEJ, SU }, 6, 1) end
	else N.ryk(w, "ryk", 1.3) if N.raz("sm") then G.dzwiek("g_smiechK", 1.2, .85) N.pyl(w.x, w.y, 4, 36, LIS, 10, 3) end end
end }
-- Suknia rozsypuje się na odłamki, a ona sama kłania się i znika we własnym lusterku: spada kołysząc się, kładzie na podłodze i jeszcze ze środka macha.
B.SMIERC = { i4jinx = { dl = 5, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G w.rot, w.pod, w.x, w.y, w.z = 45, nil, w.sx, w.sy, 0
	if t < 1.2 then w.stan, w.t = "oglusz", t if N.raz("a") then G.dzwiek("g_smiechK", .7, .6) end if N.raz("k" .. floor(t / .12)) then N.pyl(w.x, w.y, 2, 4, ODL, 7, 2) end
	elseif t < 2 then w.stan, w.t = "i4uklon", t if N.raz("uk") then G.dzwiek("werbel", .9, 1.2) end
	else
		w.stan, w.t = "i4niema", t
		if N.raz("bu") then G.dzwiek("g_p5czar", 1.2, .9) G.dzwiek("rozbicie", 1.1, 1) G.dzwiek("wiwat", .9, 1) G.wstrzas(7) N.pyl(w.sx, w.sy, 3, 50, ODL, 11, 3)
			for i = 0, 27 do local a, v, h = i * .77, 4 + i % 5 * 1.7, 5 + i % 4 * 2.2 table.insert(G.poc(), { wy = true, typ = i % 4 == 3 and "i4podk" or "i4rzut", x = w.sx, y = w.sy, z = 3, t = 0, dl = 2.9, stoi = true, fr = function(p) local tt = p.t p.x, p.y, p.z = w.sx + cos(a) * v * min(1.6, tt), w.sy + sin(a) * v * min(1.6, tt), max(.1, 3 + h * tt - 7.5 * tt * tt) return p.z > .15 and floor(tt * 12 + i) % 8 or i % 8 end }) end
			table.insert(G.poc(), { wy = true, typ = "i4lusterko", x = w.sx, y = w.sy, z = 7, t = 0, dl = 4, stoi = true, fr = function(p) p.z = max(.1, 7 - p.t * 3.6) p.x = w.sx + (p.z > .2 and sin(p.t * 5) * .9 or 0) return p.z > .2 and floor(p.t * 9) % 8 or 8 + floor(p.t * 3) % 2 end }) end
		if t > 4 and N.raz("pl") then G.dzwiek("klik", 1, .7) G.dzwiek("g_smiechK", .4, 1.6) end
	end
end } }
-- ręczne lusterko z nią w środku: 0-7 kołysze się w locie, 8-9 leży, a ona macha
function B.POC.i4lusterko(f)
	local o = R.model(45, 2.8) local c = f >= 8 and o:at(0, 0, .3, 20, 1, -78) or o:at(0, 0, .5, sin(f * pi / 4) * 40, 1, sin(f * pi / 4) * 30, cos(f * pi / 4) * 24)
	c:m(0, 0, -5.4, 1.8, 1.6, 6, FIC) c:m(0, 0, -6.2, 2.4, 2, 1.2, ZL) tar(c, 0, 0, 4, 10, 1.6, FI) tar(c, 0, -.5, 4, 8, 1.4, SZ) c:m(0, 0, 8.6, 2, 1.8, 1.2, ZL)
	c:m(0, -1.4, 1.8, 4.2, .5, 3.4, SK) for q = -1, 1, 2 do c:m(q * 1.6, -1.4, 5, .9, .5, 1.2, GRJ) c:m(q * .9, -1.8, 3.6, .9, .4, .9, INK) end c:m(0, -1.8, 2.3, 1.8, .4, .6, KARC) c:m(0, -1.5, 5, 2.2, .5, .7, FIC) if f >= 8 then c:m(3, -1.6, f == 8 and 3 or 4, 1.2, .5, 1.6, FI) end c:m(-2.4, -1.4, 5, .6, .4, 1.6, PAP)
	return R.duszek(o, { prog = .5 })
end

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza) % 8
	elseif st == "i4wach" then local e = t < 1.1 and t - .35 or 1.75 - t return "wach", math.clamp(floor(e / .17), 0, 3)
	elseif st == "i4szukaj" or st == "i4zycz" then
		if st == "i4zycz" and q and q.bez and not q.kon then if q.skok == 0 then return "kicha", 0 elseif w.t - (q.od_ or 0) < .6 then return "kicha", 1 end end
		return t < .5 and "kula" or "bank", floor(czas * 6) % 2
	elseif st == "i4wrozy" then return "wajcha", t < .8 and 0 or floor(czas * 3) % 2
	elseif st == "i4drabiny" then return "pcha", t % .5 < .24 and 0 or 1
	elseif st == "i4koty" then return "wola", floor(czas * 8) % 2 elseif st == "oglusz" then return "oglusz", floor(czas * 5) % 4 elseif st == "ryczy" then return "ryczy", floor(czas * 9) % 2 elseif st == "i4uklon" then return "uklon", floor(czas * 3) % 2 end
	return "stoi", floor(czas * 4) % 4
end
local OSIEM = { kula = 2, wajcha = 2, pcha = 2, wola = 2, bank = 2, kicha = 2, oglusz = 4, ryczy = 2 }
function B.rysuj(w, duszek, czas, r)
	if w.stan == "i4niema" then return duszek("i4nic", M.nic) end
	local an, f = B.poza(w, czas) if an == "uklon" then r = 2 elseif OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i4ji{an}{r}/{f}`, M.dama, r * 22.5, an, f)
end
function B.zadania(d)
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, wach = 4 } do for f = 0, n - 1 do d(`i4ji{an}{r}/{f}`, M.dama, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in OSIEM do for f = 0, n - 1 do d(`i4ji{an}{r}/{f}`, M.dama, r * 22.5, an, f) end end end end
	for f = 0, 1 do d(`i4jiuklon2/{f}`, M.dama, 45, "uklon", f) end for f = 0, 39 do d("bei4drab" .. f, M.drabina, f) end for f = 0, 31 do d("bei4odl" .. f, B.POC.i4odl, f) d("bei4czkot" .. f, B.POC.i4czkot, f) end for f = 0, 9 do d("bei4konicz" .. f, B.POC.i4konicz, f) end for f = 0, 3 do d("bei4spad" .. f, B.POC.i4spad, f) end
end
-- kawałek lustra pod koniczyną: jasna ramka; gdy koniczyna już leży, mruga
function B.podloga(ekran)
	Na.napisy(ekran)
	local w = Na.szukaj(G_, "i4jinx") if not w or w.hp <= 0 or w.stan ~= "i4szukaj" and w.stan ~= "i4zycz" then return end
	local q = type(w.wol) == "table" and w.wol or nil if not q or not q.kulp then return end
	local n = q.bez or q.teraz if not n or q.kon then return end
	local X, Y = ekran(w.dx, w.dy) local a = (n + .5) / POLA * 2 * pi
	O.luk(X, Y, G_.kat(cos(a), sin(a)), 180 / POLA - .6, 0, RU1, q.bez and (floor(w.t * 8) % 2 == 0 and .9 or .4) or 0, O.c(TUJ))
end
return B
