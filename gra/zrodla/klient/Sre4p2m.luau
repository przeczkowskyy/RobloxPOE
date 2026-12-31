--!native
--!optimize 2
-- STONEFEATHER GULCH, część druga: wygląd BASILA (pół kogut, pół wąż, cały w okularach przeciwsłonecznych) i jego kamiennych piór. Walka jest w Sre4p2b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre4n)
local M = { POC = {}, ILE = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, OKO = PAL.tusz, PAL.papier, PAL.s4oko
local kr, tar, iks, lina, chod, dus = H.kr, H.tar, H.iks, H.lina, H.chod, H.d
-- barwy żywego i skamieniałego: a łuska, c ciemna, j jasna, z kryza, y ciemna kryza, h czerwień, g jasna czerwień, l nogi, d dziób
local ZY = { a = PAL.s4baz, c = PAL.s4bazc, j = PAL.s4bazj, z = PAL.s4szy, y = PAL.s4szyc, h = PAL.srher, g = PAL.srherj, l = PAL.s4szyc, d = PAL.s4brz, o = PAP, i = INK, s = PAL.s4sad }
local KA = { a = PAL.s4gla, c = PAL.s4glac, j = PAL.s4glaj, z = PAL.s4glaj, y = PAL.s4glac, h = PAL.s4glac, g = PAL.s4gla, l = PAL.s4glac, d = PAL.s4glaj, o = PAL.s4glaj, i = PAL.s4skac, s = PAL.s4skac }

-- krzywa ogona: cztery punkty w 0,1 klocka
local function bez(p, e) local q = 1 - e local a, b, c, d = q * q * q, 3 * q * q * e, 3 * q * e * e, e * e * e return a * p[1][1] + b * p[2][1] + c * p[3][1] + d * p[4][1], a * p[1][2] + b * p[2][2] + c * p[3][2] + d * p[4][2], a * p[1][3] + b * p[2][3] + c * p[3][3] + d * p[4][3] end
-- główka na końcu ogona: mały wąż, też w okularach; o = gotowy uchwyt patrzący na -y
local function glowka(h, C, pysk, szkla, jezyk)
	h:m(0, 0, 0, 5, 5.4, 3, C.a) h:m(0, -2.6, .2, 4, 3, 2.2, C.a) h:m(0, .6, 2.8, 3.8, 3.6, .8, C.a) h:m(0, .4, 3.2, 1.2, 3, .7, C.c)
	h:at(0, -.1, .02, 0, 1, pysk or 0):m(0, -2, -1.2, 4, 4.4, 1.2, C.j)
	if pysk and pysk > 10 then h:m(0, -2.4, -.8, 3, 3.4, .9, C.h) for q = -1, 1, 2 do h:m(q * 1.2, -3.8, -1.2, .7, .6, 1.4, C.o) end end
	if szkla then h:m(0, -3.1, 1.6, 5.2, 1.6, 1.5, C.i) for q = -1, 1, 2 do h:m(q * 1.4 - .4, -4, 2.3, .8, .3, .5, C.o) end
	else for q = -1, 1, 2 do h:m(q * 1.6, -2.6, 1.4, 1.8, 1.7, 1.9, C == ZY and OKO or C.o) h:m(q * 1.6, -3.5, 1.5, .6, .3, 1.7, C.i) end end
	if jezyk then h:m(0, -5.4, -.2, .7, 2.8, .4, C.g) for q = -1, 1, 2 do h:m(q * .7, -7, -.2, .6, 1, .4, C.g) end end
end

-- an: stoi 4, idzie 8, dziob 5 (0 zamach, 1 dziób w ziemi, 2 ogon górą, 3 ogon w ziemi, 4 wraca), okulary 2, wzrok 4, piora 4, pieje 3, waz 4 (0-1 zwija, 2 kąsa, 3 wraca), dol 2 (patrzy w ziemię), kamien 2, zdziw 1 (widzi się w lustrze), pada 3
function M.basil(rot, an, f)
	local o = R.model(rot, 2.15)
	local s, bob, prze, szy, gl, sk, cof = 0, 0, 0, 0, 0, 8, 0
	local C, okul, oczy, pysk, noga = ZY, 0, false, 0, 0
	local Og, hr, hp, jez, opy = { { 0, 6, 4 }, { 0, 19, -2 }, { 15, 21, 16 }, { 9, 3, 23 } }, 0, 0, false, nil
	if an == "dziob" then
		prze = ({ -16, 34, 30, 16, 4 })[f + 1] szy = ({ -22, 40, 26, 0, 0 })[f + 1] pysk = f == 0 and 16 or 0 sk = ({ 34, 10, 16, 40, 20 })[f + 1] bob = ({ 1, -1, 0, 0, 0 })[f + 1]
		if f == 2 then Og = { { 0, 6, 5 }, { 0, 20, 26 }, { 0, 2, 48 }, { 0, -18, 34 } } hr, hp = 0, 50 opy = 24 elseif f == 3 then Og = { { 0, 6, 5 }, { 0, 12, 40 }, { 0, -22, 46 }, { 0, -31, 2 } } hp = 76 opy = 20 elseif f == 4 then Og = { { 0, 6, 4 }, { 0, 20, 14 }, { 6, 14, 36 }, { 8, -4, 28 } } hp = 20 end
	elseif an == "okulary" then okul = f == 0 and .4 or 1 oczy = f == 1 sk = 14 prze = -6
	elseif an == "wzrok" then okul, oczy = 1, true prze = 10 szy = 8 cof = f % 2 * .4 sk = 18 + f * 3
	elseif an == "piora" then sk = ({ 78, 30, -16, 40 })[f + 1] prze = ({ -8, 4, 8, 0 })[f + 1] bob = ({ 0, 1.2, 2, 1 })[f + 1] pysk = 16
	elseif an == "pieje" then prze, szy = -24, -26 gl = -26 pysk = 26 + f * 4 sk = 40 + f * 10 bob = f * .6 + 1 Og = { { 0, 6, 4 }, { 0, 18, 6 }, { 0, 24, 26 }, { 2 - f * 2, 12, 36 } } hp = -30
	elseif an == "waz" then
		prze = ({ 16, 20, 8, 12 })[f + 1] gl = 10 sk = 12
		if f < 2 then Og = { { 0, 6, 5 }, { 0, 22, 12 }, { f * 2, 20, 36 }, { 0, 5 + f * 2, 31 } } hp = -4 opy = f == 1 and 26 or nil jez = f == 0
		elseif f == 2 then Og = { { 0, 6, 6 }, { 0, 14, 38 }, { 0, -16, 34 }, { 0, -46, 6 } } hp = 12 opy = 34 else Og = { { 0, 6, 5 }, { 0, 20, 26 }, { 0, 4, 40 }, { 0, -12, 28 } } hp = 10 end
	elseif an == "dol" then okul, oczy = 1, true prze, szy, gl = 14, 26, 26 sk = 20 + f * 8
	elseif an == "kamien" then C = KA okul = 1 prze = -10 pysk = 22 sk = 26 noga = 1
	elseif an == "zdziw" then okul, oczy = 1, true prze = -16 pysk = 26 sk = 46 noga = 1
	elseif an == "pada" then C = KA okul = 1 prze = -10 pysk = 22 sk = 26 noga = 1
	else s, bob = chod(an, f, .6, 1) if an == "idzie" then cof = ({ -1.8, -.6, .8, 2, -1.8, -.6, .8, 2 })[f + 1] prze = 4 Og[3][1] += s * 4 Og[4][1] += s * 4 else local e = ({ 0, 1, 2, 1 })[f % 4 + 1] Og[4][1] += e * .8 Og[4][3] += e * .6 jez = f == 1 end end
	-- kurze nogi z ostrogami
	if not (an == "pada" and f == 2) then for q = -1, 1, 2 do
		local u, z = -s * q * 3.4, max(0, s * q) * 3.6 if noga == 1 and q == 1 then z, u = 4, -2 end
		o:m(q * 3.4, u + .6, z + 1.2, 1.9, 1.9, 7.4, C.l) o:m(q * 3.4, u + .6, z + 5, 3.8, 4, 3, C.a) for i = 0, 1 do o:m(q * 3.4, u - .2, z + 2.2 + i * 1.8, 2.1, 2, .5, C.s) end
		for i = -1, 1 do o:at((q * 3.4) * .1, u * .1, z * .1, i * 30):m(0, -2.2, 0, 1.4, 4.6, 1.3, C.l) o:at((q * 3.4) * .1, u * .1, z * .1, i * 30):m(0, -4.8, 0, 1, 1.2, 1, C.s) end o:m(q * 3.4, u + 2.6, z + 1, 1.1, 2.4, 1.1, C.d)
	end end
	if an == "pada" and f == 2 then for i = 0, 8 do local a = i * 2.4 o:at(cos(a) * (.3 + i * .09), sin(a) * (.3 + i * .09), 0, i * 50):m(0, 0, 0, 5 + i % 3, 4, 2.6 + i % 2 * 1.6, i % 2 == 0 and C.a or C.c) end o = o:at(0, 0, -.62) end
	local b = o:at(0, 0, (7.4 + bob) * .1, 0, 1, prze)
	-- tułów: jajo z łuski, pierś z piór
	kr(b, 0, .4, 0, 11, 2.6, C.a) kr(b, 0, .4, 2.4, 13.6, 5, C.a) kr(b, 0, 0, 7.2, 11.4, 2.6, C.a) b:m(0, 5.4, 2.4, 7.6, 4, 6, C.a) kr(b, 0, 1, 9.6, 7, 1.2, C.c)
	b:m(0, -5.6, 1, 7.6, 3.4, 7.4, C.j) b:m(0, -7, 2.2, 5.4, 1.4, 5, C.j) for i = 0, 5 do b:m(-2 + i % 3 * 2, -7.8, 2.4 + floor(i / 3) * 2.4, 1.3, .4, 1.2, C.a) end
	for i = 0, 4 do b:m(({ -4.4, 4.6, -5.4, 5.2, 3 })[i + 1], ({ -3.6, -3, 2, 3, 5.6 })[i + 1], 3 + i % 3 * 1.6, 1.8, 1.8, 1.8, C.c) end
	-- skrzydła: pióra na zmianę, kamienne końcówki
	for q = -1, 1, 2 do
		local w = b:at(q * .58, .02, .82, 0, 1, 0, -q * sk)
		if sk > 28 then for i = 0, 3 do local dl = 7.4 - i * 1.1 w:m(q * (1.8 + i * 2.7), 1 + i * .3, 1 - dl, 2.9, 2.4, dl, i % 2 == 0 and C.z or C.y) w:m(q * (1.8 + i * 2.7), 1 + i * .3, -.6 - dl, 2.3, 2, 2, PAL.s4gla) end w:m(q * 5, -.2, .6, 11, 3.2, 2.2, C.a) w:m(q * 10.6, -.2, .4, 1.8, 2.6, 2.6, C.j)
		else w:m(q * .8, .6, -6.4, 1.8, 9, 6.6, C.z) w:m(q * 1.2, 2.4, -7.6, 1.6, 8, 3, C.y) for i = 0, 2 do w:m(q * 1.9, 1.4 + i * 2.6, -8.6 + i * .6, 1, 2, 3.4, PAL.s4gla) end w:m(q * 1.4, -2.8, -3.4, 1.6, 4, 3.6, C.a) end
	end
	-- ogon z główką węża; gruby u nasady, z jasnym brzuchem i ciemnymi pasami
	local n = (an == "waz" or an == "dziob") and 26 or 17 local lx, ly, lz
	for i = 0, n do local e = i / n local x, y, z = bez(Og, e) local w = 5.8 - e * 2.6 if i < n then b:m(x, y, z - w / 2, w, w, w, i % 4 == 3 and C.c or C.a) if i % 4 == 1 then b:m(x, y, z - w / 2 - .3, w * .6, w * .7, .8, C.j) end end lx, ly, lz = x, y, z end
	glowka(b:at(lx * .1, ly * .1, (lz - 1.4) * .1, 0, 1.12, hp - prze * .6, hr), C, opy, not (an == "wzrok" and M.oba) , jez)
	-- kryza i szyja
	local k = b:at(0, (-3.4 + cof * .5) * .1, .82, 0, 1, szy - prze * .5)
	kr(k, 0, 0, -.6, 10.4, 2.4, C.y) for i = 0, 7 do local a = i * pi / 4 + .3 k:m(cos(a) * 4.8, sin(a) * 4.8, -2.2, 2.2, 2.2, 2.8, i % 2 == 0 and C.z or C.y) end kr(k, 0, -.1, 1.4, 8.4, 2.6, C.z) kr(k, 0, -.3, 3.8, 6.8, 2.4, C.z) for i = 0, 5 do local a = i * pi / 3 k:m(cos(a) * 3.6, sin(a) * 3.6 - .2, 2, 1.7, 1.7, 2.2, i % 2 == 0 and C.y or C.d) end
	-- głowa: grzebień jak korona, dziób, korale
	local h = k:at(0, (-.4 - cof) * .1, .58, 0, 1, gl - szy * .5 - prze * .2)
	h:m(0, 0, 0, 7.4, 6.8, 6.4, C.z) h:m(0, .2, 6, 6, 5.4, 1, C.z) h:m(0, -3.2, .8, 6.6, 1, 4.4, C.g)
	for i = 0, 4 do h:m(0, -2.6 + i * 1.7, 6.6, 1.6, 1.8, ({ 2.6, 4.2, 5, 3.8, 2.4 })[i + 1], C.h) end h:m(0, .8, 6.4, 1.8, 7.6, 1.6, C.h)
	h:m(0, -5.2, 1.4, 2.8, 4.4, 1.9, C.d) h:m(0, -7.2, 1.2, 2.2, 1.4, 1.8, C.d) h:at(0, -.3, .14, 0, 1, pysk):m(0, -2, -1, 2.8, 4.2, 1.2, C.y) if pysk > 10 then h:m(0, -4, .7, 2.2, 3, 1, C.h) end
	for q = -1, 1, 2 do h:m(q * 1.1, -3.6, -2.6, 1.7, 1.4, 3.2, C.h) h:m(q * 3.5, .2, 1.6, 1.4, 2.4, 2.4, C.g) end
	-- oczy: świecące, z pionową źrenicą; okulary na dziobie albo na czole
	if oczy or C == KA or okul >= 1 then for q = -1, 1, 2 do if oczy then h:m(q * 2.9, -3.7, 1.5, 4.9, 1, 5.6, C.i) h:m(q * 2.9, -4, 1.9, 4.2, 1, 4.9, OKO) h:m(q * 3, -4.6, 2.1, 1.1 + (an == "wzrok" and f % 2 * .6 or 0), .4, 4.5, C.i) h:m(q * 3.9, -2.6, 2.6, .8, 2.4, 3, OKO) else h:m(q * 2, -3.6, 2.2, 3.2, .9, 3.6, C.o) h:m(q * 1.8, -4, 2.8, 1.2, .4, 1.8, C.i) end end end
	local oz = okul >= 1 and 7.4 or okul > 0 and 4.4 or 2.4 local oh = h:at(0, -.36, oz * .1, 0, 1, okul >= 1 and -28 or 0) oh:m(0, 0, 0, 8.4, 1.3, 2.9, C.i) oh:m(0, -.3, -.4, 2, 1, 1, C.i) for q = -1, 1, 2 do oh:m(q * 2.1, -.5, -.6, 3.4, 1.1, 3.4, C.i) oh:m(q * 2.1 - .7, -1.1, 1.2, 1, .3, 1, C.o) oh:m(q * 2.1 + .2, -1.1, .3, .7, .3, .7, PAL.s4bazj) if okul < 1 then h:m(q * 3.9, -1.4, 3.4, .6, 4.6, .9, C.i) end end
	if C == ZY and an ~= "wzrok" and an ~= "dol" and okul == 0 then for q = -1, 1, 2 do h:at(q * .22, -.4, .6, 0, 1, 0, -q * 16):m(0, 0, -.2, 3, .7, .8, C.y) end end
	if an == "kamien" and f == 1 or an == "pada" then for i = 0, 5 do b:m(({ -4, 3, 0, 5, -5, 2 })[i + 1], ({ -5, -6.4, -7.6, -1, 1, -4 })[i + 1], 2 + i % 4 * 1.7, .7, .7, 3, C.i) end end
	return dus(o, { prog = .52 })
end

-- ---------- pociski i ozdoby ----------
-- pióro w pionie lub w locie: ok. 3 klocki
local function piorko(b, z) b:m(0, 0, 0, .7, .7, 13, PAL.s4glac) b:m(-1.1, 0, 3, 1.8, .7, 8, z and PAL.s4szy or PAL.s4gla) b:m(1.1, 0, 2.4, 1.8, .7, 7.4, z and PAL.s4szyc or PAL.s4glaj) b:m(0, 0, 10.4, 2.4, .8, 2, z and PAL.s4szy or PAL.s4glaj) b:m(0, 0, 12.2, 1.2, .7, 1.4, PAL.s4glaj) end
function M.pioroL(r, f) local o = R.model(r * 22.5, 1.5) piorko(o:at(0, .7, .5, 0, 1, 90):at(0, 0, 0, f * 45), f % 2 == 0) return R.duszek(o, { prog = .4, hatch = false }) end
-- wbite w ziemię: 0 stoi, 1-2 dzwoni (drga i świeci), 3 wyrasta
function M.pioroS(f) local o = R.model(30, f == 3 and 1.3 or 1.75) kr(o, 0, 0, 0, 4.6, .8, PAL.s4glac) o:m(1.6, -.8, 0, 1.6, 1.4, 1.4, PAL.s4gla) piorko(o:at(0, 0, 0, 0, 1, -6, f == 1 and 9 or f == 2 and -9 or 0)) if f == 1 or f == 2 then o:m(0, -.5, 4, .6, .5, 5, OKO) o:m(.8, -.5, 7, .5, .5, 2.4, OKO) end return R.duszek(o, { prog = .5, hatch = true }) end
-- wypolerowana tarcza na stojaku, r = dokąd patrzy: 0 zwykła, 1 błysk, 2 odbija, 3 pęknięta
function M.lustroP(r, f)
	local o = R.model(r * 45, 2.1) for q = -1, 1, 2 do o:at(q * .5, .26, 0, 0, 1, 14):m(0, 0, 0, 1.3, 1.3, 11, PAL.srdre) o:m(q * 5, 1.8, 0, 2, 5.4, 1.2, PAL.srdrec) end o:m(0, 1.6, 3.4, 11, 1.2, 1.2, PAL.srdrec)
	local b = o:at(0, 0, .82, 0, 1, -7) tar(b, 0, 0, 0, 15.4, 1.4, PAL.srzelc) tar(b, 0, -.5, 0, 13.4, 1.2, f == 2 and OKO or PAL.srzelj) tar(b, 0, -.8, 0, 10.6, 1, f == 2 and PAP or f == 3 and PAL.srzel or PAL.srnie4)
	if f == 3 then for i = 0, 4 do b:at(0, -.16, 0, 0, 1, 0, i * 72 + 10):m(0, 0, .6, .8, .4, 5, INK) end else for i = 0, 2 do b:at((-.2 + i * .16 + (f == 1 and .2 or 0)), -.15, (.1 - i * .06), 0, 1, 0, 38):m(0, 0, -2.6, i == 1 and .7 or 1.3, .4, 5.4, PAP) end end
	for i = 0, 7 do local a = i * pi / 4 b:m(cos(a) * 6.9, -1, sin(a) * 6.9 - .5, 1, .6, 1, PAL.s4zlo) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- płyta własnego śladu: 0 szara, 1 pęka, 2 świeci tuż przed wybuchem
function M.plyta(f) local o = R.model(0, 1.8) o:m(0, 0, 0, 8.6, 8.6, 1.2 + (f == 2 and .8 or 0), PAL.s4glac) o:m(0, 0, 1 + (f == 2 and .8 or 0), 7.6, 7.6, .7, f == 2 and PAL.s4glaj or PAL.s4gla) if f > 0 then for i = 0, 3 do o:at(0, 0, .17 + (f == 2 and .08 or 0), i * 90 + 24):m(0, -2, 0, .9, 3.8, .4, f == 2 and OKO or INK) end end for i = 0, 2 do o:m(4.6 - i * 4, -4.8, 0, 1.6, 1.4, 1.2 + i % 2 * .6, PAL.s4gla) end return R.duszek(o, { prog = .55, hatch = true }) end
-- skorupa na zagapionym kotku i oko, które nad nim otwiera się, gdy patrzy w złą stronę (0 zamknięte, 1 mruży, 2-3 szeroko)
function M.skorupa(f) local o = R.model(45, 1.7) for i = 0, 8 do local a = i * 2 * pi / 9 o:at(cos(a) * .4, sin(a) * .4, 0, i * 40):m(0, 0, 0, 3, 3, 6 + i % 3 * 2 - f, i % 2 == 0 and PAL.s4gla or PAL.s4glac) end return R.duszek(o, { prog = .5, hatch = true }) end
function M.oczko(f) local o = R.model(45, 1.35) if f == 0 then o:m(0, 0, 2, 6.4, .8, 1, INK) for i = -1, 1 do o:m(i * 2.2, 0, 1, .7, .6, 1.2, INK) end else local w = f == 1 and 2.6 or 5 o:m(0, .2, 2.6 - w / 2, 8.4, .8, w + 1.2, INK) o:m(0, 0, 3 - w / 2, 7.2, 1, w, f == 1 and PAP or OKO) o:m(0, -.5, 3 - w / 2, f == 3 and 2.6 or 1.6, .6, w, INK) end return R.duszek(o, { prog = .9, hatch = false, cien = false }) end
-- fala wzroku: hipnotyczna obręcz lecąca przed siebie
function M.obrecz(r, f) local o = R.model(r * 22.5, 1.4 + f * .35) for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 5, 0, 6 + sin(a) * 5, 1.5, .8, 1.5, i % 3 == f % 3 and PAP or OKO) end return R.duszek(o, { prog = .9, hatch = false, cien = false }) end
-- odłamek kamienia
function M.odlam(f) local o = R.model(45 + f * 45, 1.4) local b = o:at(0, 0, .3, 0, 1, f * 45) b:m(0, 0, -.8, 1.6, 1.2, 3.6, PAL.s4gla) b:m(.7, 0, -.4, 1.1, 1, 2, PAL.s4glaj) return R.duszek(o, { prog = .4, hatch = false }) end
-- gołąb ze scenek: 0-1 leci, 2-3 grucha, 4 z kamienia
function M.golP(f)
	local o = R.model(225, 1.6) local k = f == 4 local A, C, J, B_ = k and PAL.s4gla or PAL.s4szr, k and PAL.s4glac or PAL.s4szrc, k and PAL.s4glaj or PAL.srzelj, k and PAL.s4glac or PAL.srher
	if f > 1 then for q = -1, 1, 2 do o:m(q * 1.5, -.4, 0, 1.4, 2.4, 2, k and C or PAL.srherj) end end
	local b = o:at(0, 0, .18, 0, 1, -12) kr(b, 0, .4, 0, 7.4, 5, A) b:m(0, -2.2, .6, 6, 4.4, 4, J) b:m(0, 5, 1.4, 3.6, 5, 1.2, C)
	for q = -1, 1, 2 do if f < 2 then local w = b:at(q * .34, .02, .42, 0, 1, 0, -q * (f == 0 and 46 or -30)) w:m(q * 3.6, .2, -.4, 6.6, 5, 1, C) else b:m(q * 3.8, .8, 1, 1.2, 6, 3.4, C) end end
	local n = b:at(0, (-1.6 - (f == 3 and .8 or 0)) * .1, .48) kr(n, 0, 0, 0, 4.6, 2, k and C or PAL.s4baz) n:m(0, 0, 1.8, 4.4, 4.4, 3.4, A) n:m(0, -3, 2.4, 1.4, 2.2, 1.1, C) for q = -1, 1, 2 do n:m(q * 1.5, -2.3, 3, 1.3, .5, 1.6, PAP) n:m(q * 1.4, -2.6, 3.2, .7, .3, .9, INK) end kr(n, .5, .2, 5, 6.4, 1.2, B_) kr(n, .7, .3, 6, 4.4, .8, B_) n:m(.7, .3, 6.7, .7, .7, 1, B_)
	return R.duszek(o, { prog = .5, hatch = true })
end
M.POC.s4golP, M.ILE.s4golP = M.golP, 5
M.POC.s4pioroS, M.ILE.s4pioroS = M.pioroS, 4
M.POC.s4plyta, M.ILE.s4plyta = M.plyta, 3
M.POC.s4skor, M.ILE.s4skor = M.skorupa, 2
M.POC.s4oczko, M.ILE.s4oczko = M.oczko, 4
M.POC.s4odlam, M.ILE.s4odlam = M.odlam, 8
for r = 0, 15 do M.POC["s4pioroL" .. r] = function(f) return M.pioroL(r, f) end M.ILE["s4pioroL" .. r] = 4 M.POC["s4obr" .. r] = function(f) return M.obrecz(r, f) end M.ILE["s4obr" .. r] = 3 end
for r = 0, 7 do M.POC["s4lus" .. r] = function(f) return M.lustroP(r, f) end M.ILE["s4lus" .. r] = 4 end

M.WYG = {
	s4basil = { f = M.basil, n = { stoi = 4, idzie = 8, dziob = 5, okulary = 2, wzrok = 4, piora = 4, pieje = 3, waz = 4, dol = 2, kamien = 2, zdziw = 1, pada = 3 }, osiem = { okulary = true, piora = true, pieje = true, kamien = true, zdziw = true, pada = true, dol = true }, nie = { pada = true } },
}
return M
