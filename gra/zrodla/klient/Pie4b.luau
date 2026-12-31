--!native
--!optimize 2
-- Boss krainy: RINGMASTER RAZZLE. Dyrektor piekielnego cyrku: cylinder większy od głowy, zakręcone wąsy, bat i laska.
-- Zwykły atak: strzela batem ZA plecami kotka, żeby wypchnąć go do przodu, prosto pod laskę. Jego pomysł: cyrk na trzech arenach. W każdym kręgu trwa inny numer, a reflektor zdradza, który zaraz wybuchnie; na końcu światło razi jego samego.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Pie4n)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local M = { SK = 2.3 }
B.M = M
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, kr, tar, kula, oko, gwiazda = PAL.tusz, PAL.papier, Na.kr, Na.tar, Na.kula, Na.oko, Na.gwiazda
local KAR, KARC, KARJ, KRE, KREC, TU, TUC, TUJ = PAL.i4kar, PAL.i4karc, PAL.i4karj, PAL.i4kre, PAL.i4krec, PAL.i4tur, PAL.i4turc, PAL.i4turj
local ZL, ZLC, ZA, WA, GR, GRJ, ME, MEC, MEJ = PAL.i4zlo, PAL.i4zloc, PAL.i4zar, PAL.i4wat, PAL.i4gra, PAL.i4graj, PAL.i4met, PAL.i4metc, PAL.i4metj
local SK, SKC, FI, FIC, FIJ = PAL.i4ski, PAL.i4skic, PAL.i4fio, PAL.i4fioc, PAL.i4fioj
local KREGI, KRO = { { -6.4, -6.4 }, { 8.7, -2.3 }, { -2.3, 8.7 } }, 6.2 -- jak w Pie4.luau: tam są namalowane

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
local function cylinder(o, x, y, z, k) kr(o, x, y, z, 11.4 * k, 1.2 * k, GR) kr(o, x, y, z + 1.1 * k, 8.4 * k, 9 * k, GR) kr(o, x, y, z + 1.4 * k, 8.9 * k, 2 * k, KAR) kr(o, x, y, z + 10 * k, 9.4 * k, 1.1 * k, GR) o:m(x, y - 4.6 * k, z + 1.5 * k, 2.6 * k, .7 * k, 2 * k, ZL) o:m(x - 2.4 * k, y - 3.6 * k, z + 4 * k, 1 * k, .8 * k, 5 * k, GRJ) end
M.cylinder = cylinder
-- p: bob, prze, bok, la/ra, lb/rb, zga/zgb zgięcia, s krok, gl/glb głowa, cyl = o ile uniesiony cylinder (nil = na głowie, false = brak), me = mina (0 duma, 1 krzyk, 2 zawrót, 3 zachwyt, 4 oślepiony), bat, laska
local function postac(o, p, f)
	local s = p.s or 0
	local g = o:at(0, 0, (p.z or 0) * .1, p.obr or 0, 1, p.lez or 0)
	for q = -1, 1, 2 do
		local up = max(0, s * q) * 2 local l = g:at(q * .2, 0, .98, 0, 1, s * q * 30 + (p.nogi and p.nogi * q or 0) + (p.siad and -80 or 0), p.siad and q * 14 or p.roz and q * p.roz or 0)
		l:m(0, 0, -4.4, 3, 3.2, 4.8, KRE) local d = l:at(0, 0, -.44, 0, 1, max(0, -s * q) * 40 + (p.kol or 0)) d:m(0, 0, -4.2, 3, 3.2, 4.4, GR) d:m(0, 0, -.7, 3.4, 3.6, 1, GRJ) d:m(0, -.8, -5.4 + up * .1, 3.2, 4.8, 1.6, GR)
	end
	local b = g:at(0, 0, (p.siad and .34 or .94) + (p.bob or 0) * .1, 0, 1, p.prze or 0, p.bok or 0)
	b:m(0, 0, 0, 6.6, 5, 3, KRE) b:m(0, 0, 2, 8.4, 5.8, 7, KAR) b:m(0, -.5, 2.4, 4, 5.8, 6.4, KRE) for i = 0, 2 do for q = -1, 1, 2 do b:m(q * 1, -3.5, 3 + i * 1.9, .8, .4, .8, ZL) end end
	for q = -1, 1, 2 do b:m(q * 2.7, -2.7, 2.6, 1.6, .8, 6.4, FIC) b:m(q * 4.6, 0, 8, 3.4, 4.6, 1.4, ZL) for i = -1, 1 do b:m(q * 5.8, i * 1.4, 6.8, .7, .9, 1.4, ZLC) end end
	b:m(0, 0, 1.6, 8.8, 6.2, 1.2, ZL) b:m(0, -3.2, 1.7, 2, .6, 1.2, ZA)
	for q = -1, 1, 2 do local t = b:at(q * .2, .28, .22, 0, 1, 16 + abs(s) * 16 + (p.pol or 0), q * 5) t:m(0, 0, -7.4, 3.4, .9, 7.6, KAR) t:m(0, .5, -7.6, 3.6, .6, 1.2, ZL) end -- dwie poły fraka
	-- ogonek
	for i = 0, 3 do b:m(sin(i * .9 + f * .8) * 1.1, 3.4 + i * 1.5, .6 - i * .5, 1.1, 1.8, 1.2, SKC) end b:m(sin(3.6 + f * .8) * 1.1, 9.4, -1.6, 2.4, 1.6, 2.4, SK)
	local pr, le
	for q = -1, 1, 2 do
		local a, w, z = q < 0 and (p.ra or -14) or (p.la or -14), q < 0 and (p.rb or 16) or (p.lb or 16), q < 0 and (p.zga or -30) or (p.zgb or -30)
		local u = b:at(q * .5, 0, .84, 0, 1, a - s * q * 24, q * -w) u:m(0, 0, -3.8, 2.6, 2.8, 4.4, KAR) local v = u:at(0, 0, -.38, 0, 1, z) v:m(0, 0, -3.6, 2.4, 2.6, 3.8, KAR) v:m(0, 0, -3.8, 2.9, 3.1, 1.1, ZL) v:m(0, 0, -5.4, 2.6, 2.8, 1.8, PAP) if q < 0 then pr = v else le = v end
	end
	if p.laska ~= false then local c = le:at(0, 0, -.46, 0, 1, p.laska or 60) c:m(0, 0, -8, 1.1, 1.1, 12, GR) c:m(0, 0, -8.6, 1.4, 1.4, 1.4, ZL) kula(c, 0, 0, 3.6, 2.6, ZL, ZLC) end
	if p.bat ~= false then local c = pr:at(0, 0, -.46, 0, 1, p.bat or 80) c:m(0, 0, -1.2, 1.2, 1.2, 4.6, KARC) c:m(0, 0, -1.6, 1.6, 1.6, .9, ZL) if not p.lina then for i = 0, 5 do local a_ = i * 1.05 c:m(sin(a_) * 2, cos(a_) * 2, 3.2, 1.1, 1.1, 1.1, FIC) end end end
	-- głowa: szpiczasty podbródek, wąsy, monokl
	local h = b:at(0, -.04, .98, p.glo or 0, 1.12, p.gl or 0, p.glb or 0)
	h:m(0, 0, 0, 7, 6.2, 6.4, SK) h:m(0, 0, .8, 7.8, 5.6, 4.6, SK) h:m(0, -2, -1.4, 3, 2.4, 1.8, SK) h:m(0, -2.6, -2.4, 1.8, 1.6, 1.4, GR) h:m(0, -3.6, 1.8, 2, 1.6, 1.8, SKC)
	local wz = p.me == 1 and 1.4 or p.me == 2 and -1.2 or 0
	for q = -1, 1, 2 do
		h:m(q * 1.4, -3.9, .9, 2.4, .9, 1.2, GR) h:m(q * 3.4, -3.9, 1.4 + wz * .3, 2.2, .9, 1, GR) h:m(q * 4.8, -3.9, 2 + wz * .6, 1.2, .9, 1.6, GR) h:m(q * 4.3, -3.9, 3.2 + wz * .8, 1.2, .9, 1, GR)
		h:at(q * .4, 0, .3, 0, 1, 0, q * 50):m(0, 0, 0, 1.6, 1.4, 2.6, SKC)
		if p.me == 2 then for _, k in { 45, -45 } do h:at(q * .19, -.32, .42, 0, 1, 0, k):m(0, 0, -1.1, .7, .5, 2.2, INK) end
		elseif p.me == 3 then h:m(q * 1.4, -3.2, 4.2, .9, .5, 1.1, KAR) h:m(q * 2.4, -3.2, 4.2, .9, .5, 1.1, KAR) h:m(q * 1.9, -3.2, 3.5, 1.1, .5, 1.1, KAR)
		elseif p.me == 4 then h:m(q * 1.9, -3.2, 4, 2.2, .5, .5, INK) else oko(h, q * 1.9, -3, 3, 1.6, p.me == 1 and 2.2 or 1.8, PAP) h:at(q * .19, -.33, .5, 0, 1, 0, q * (p.me == 1 and -20 or 12)):m(0, 0, 0, 2.4, .6, .8, GR) end
	end
	if p.me ~= 2 and p.me ~= 4 then tar(h, 1.9, -3.7, 4, 3, .4, ZL) tar(h, 1.9, -3.8, 4, 2, .5, PAP) h:m(2.1, -4.2, 3.8, .8, .4, 1.1, INK) h:m(3.2, -3.7, 1.6, .4, .4, 1.6, ZLC) end
	if p.me == 1 or p.me == 3 then h:m(0, -3.8, -.6, 2.6, .7, 1.7, INK) h:m(0, -4, -.5, 1.8, .5, .7, KAR) elseif p.me ~= 2 then h:m(0, -3.8, .1, 1.8, .5, .6, INK) end
	if p.cyl ~= false then local k = h:at(0, .06, .62 + (p.cyl or 0) * .1, 0, 1, p.ck or -20, p.cb or 7) cylinder(k, 0, 0, 0, 1) else h:m(0, 0, 6.2, 5.4, 4.8, .9, SK) for i = -1, 1 do h:m(i * 1.6, .2, 7, .7, 3.6, .8, GR) end end
	return b, h, pr, le
end
function M.razzle(rot, an, f)
	local o = R.model(rot, M.SK)
	local p = { me = 0 }
	if an == "stoi" then p = { bob = ({ 0, .3, .5, .3 })[f + 1], la = -20, lb = 26, zgb = -40, laska = 60, ra = -96, rb = -10, zga = -70, me = 0, bat = false } -- podkręca wąsa
	elseif an == "idzie" then local a = f / 8 * 2 * pi p = { s = sin(a), bob = abs(cos(a)) * 1, prze = 6, me = 0 }
	elseif an == "bat" then p = f == 0 and { ra = -150, rb = 30, zga = -60, bat = 60, prze = -10, me = 1, gl = -8, lina = true } or f == 1 and { ra = -120, rb = 16, zga = -10, bat = 100, prze = 4, me = 1, lina = true } or { ra = -70, rb = 0, zga = 0, bat = 130, prze = 16, me = 1, lina = true, pol = 20 }
	elseif an == "laska" then p = f == 0 and { la = 40, lb = 10, zgb = -80, laska = 80, prze = -6, me = 0 } or { la = -90, lb = -4, zgb = 0, laska = 178, prze = 24, me = 1, s = .8, pol = 26 }
	elseif an == "wskaz" then p = { la = -160, lb = 20, zgb = -6, laska = 176, ra = -40, rb = 60, me = 1, bob = f * .5, cyl = f * 1.4, bat = false, gl = -10 }
	elseif an == "kapelusz" then p = { cyl = false, ra = f == 0 and -60 or -96, rb = 6, zga = -40, la = f == 0 and -70 or -130, lb = f == 0 and -20 or 20, zgb = -30, prze = f == 0 and 14 or -8, me = f == 0 and 0 or 1, bat = false, laska = false }
	elseif an == "noz" then p = f == 0 and { ra = -150, la = -150, rb = 40, lb = 40, zga = -40, zgb = -40, prze = -10, me = 1, bat = false, laska = false } or { ra = -70, la = -70, rb = 10, lb = 10, zga = 0, zgb = 0, prze = 18, me = 1, bat = false, laska = false }
	elseif an == "uklon" then p = { cyl = false, ra = f == 0 and -70 or -30, rb = 50, zga = -30, la = -30, lb = -26, zgb = -70, prze = f == 0 and 20 or 42, gl = f == 0 and 4 or 16, me = 0, bat = false, laska = false }
	elseif an == "kocha" then p = { ra = -70, la = -70, rb = -24, lb = -24, zga = -60, zgb = -60, me = 3, bob = f * .7, bat = false, laska = false, bok = f == 0 and 6 or -6, gl = -10 }
	elseif an == "wisi" then p = { ra = 176, la = 176, rb = 20, lb = 20, zga = 0, zgb = 0, me = 1, cyl = 2, cb = 20, s = f == 0 and .5 or -.5, lez = f == 0 and 24 or -24, bat = false, laska = false, pol = 40, z = 4 }
	elseif an == "oslep" then p = { ra = -116, la = -116, rb = -12, lb = -12, zga = -50, zgb = -50, me = 4, prze = -14, bob = f * .4, s = f == 0 and .4 or -.4, bat = false, laska = false, cyl = 1, cb = -14 }
	elseif an == "oglusz" then p = { siad = true, bok = ({ -7, 0, 7, 0 })[f + 1], glb = ({ 12, 0, -12, 0 })[f + 1], gl = 8, me = 2, ra = 6, la = 6, rb = 30, lb = 30, bat = false, laska = false, cb = 24, ck = 10 }
	elseif an == "ryczy" then p = { ra = -150 + f * 30, la = -120 - f * 30, rb = 40, lb = 40, zga = -20, zgb = -20, me = 1, prze = -12, bob = f * .8, cyl = 2 + f * 2, lina = true, laska = 150, gl = -12 } end
	local b, h, pr, le = postac(o, p, f)
	if an == "kapelusz" then local k = pr:at(0, -.1, -.5, 0, 1, 180 + (f == 0 and 60 or 90)) cylinder(k, 0, 0, -10, .9) if f == 1 then for i = 0, 5 do le:m(sin(i * 2) * 2, cos(i * 2) * 2, -7 - i, 1, 1, 1, i % 2 == 0 and ZA or PAP) end end
	elseif an == "uklon" then cylinder(pr:at(0, 0, -.9, 0, 1, 40), 0, 0, 0, .9)
	elseif an == "noz" and f == 0 then for _, v in { pr, le } do for i = -1, 1 do local n = v:at(0, 0, -.5, 0, 1, 180, i * 26) n:m(0, 0, .6, 1.4, .5, 4.6, MEJ) n:m(0, 0, 0, 1, .8, 1.2, KAR) end end
	elseif an == "kocha" then for i = 0, 2 do local x, z = (i - 1) * 5, 14 + (i + f) % 2 * 2.4 + (i == 1 and 5 or 0) for q = -1, 1, 2 do h:m(x + q * .8, 0, z + 1, 1.6, 1, 1.4, WA) end h:m(x, 0, z, 2, 1, 1.6, WA) h:m(x, 0, z - .8, 1, 1, 1, WA) end
	elseif an == "wisi" then for q = -1, 1, 2 do o:m(q * 5.2, 0, 37, .6, .6, 40, KRE) end o:at(0, 0, 0):m(0, 0, 36, 14, 1.2, 1.2, ZL)
	elseif an == "oglusz" then Na.gwiazdki(h, 18, 7.4, f) end
	return R.duszek(o, { prog = .65 })
end
function M.nic() local o = R.model(0, 1) o:m(0, 0, 0, .2, .2, .2, INK) return R.duszek(o, { prog = .9 }) end
-- słoń w czapeczce na jednej nodze na podeście: f = kierunek 0-7 * 4 + pochylenie 0..3 (3 = leży)
function M.slon(f)
	local k, e = floor(f / 4), f % 4 local o = R.model(k * 45, 2.5)
	if e < 3 then kr(o, 0, 0, 0, 14, 3, KAR) kr(o, 0, 0, 2.8, 12, 1.2, ZL) for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 6.4, sin(a) * 6.4, .4, 1.8, 1.8, 2, KRE) end end
	local g = o:at(0, 0, e < 3 and .4 or .1, 0, 1, ({ -4, 8, 30, 84 })[e + 1]) local MB = PAL.i4watb
	g:m(0, 0, 0, 5, 5, 8, MB) g:m(0, -2.6, 0, 4, .7, 1.4, PAP) -- noga, na której stoi
	for _, q in { { -3.4, -2, 20 }, { 3.4, -2, -20 }, { 3, 3, -26 } } do local l = g:at(q[1] * .1, q[2] * .1, .9, 0, 1, -40, -q[3]) l:m(0, 0, -5.6, 4.4, 4.4, 6, MB) l:m(0, 0, -6, 4.6, 4.6, 1.2, PAP) end
	g:m(0, 0, 7.4, 13, 12, 10, MB) g:m(0, 0, 8.6, 14.6, 10.4, 7.4, MB) g:m(0, 0, 16, 10, 8, 2, KAR) g:m(0, 0, 9, 14.9, 8, 5, KAR) for q = -1, 1, 2 do gwiazda(g:at(q * .76, 0, 1.2, q * 90), 0, 0, 0, 2.2, ZL, .5) end
	local h = g:at(0, -.66, 1.2, 0, 1, e == 1 and 6 or -6) h:m(0, 0, 0, 9, 7, 8.6, MB) for q = -1, 1, 2 do local u = h:at(q * .44, .1, .46, q * -24, 1, 0, q * (e % 2 == 0 and 8 or 24)) u:m(q * 3, 0, -4, 6.4, 1.2, 8.4, MB) u:m(q * 3, -.6, -3, 4.2, .6, 6, WA) oko(h, q * 2.4, -3.6, 4.4, 1.6, 2, PAP) h:m(q * 2.4, -4.4, 0, 1.2, 3, 1.2, PAP) end
	for i = 0, 4 do h:m(0, -4 - i * .9 - (i > 2 and 1 or 0), 1.6 - i * 1.5 + (i > 3 and 3 or 0), 3 - i * .3, 2.6, 2.2, MB) end
	kr(h, 0, 0, 8.4, 5, 1.2, ZL) kr(h, 0, 0, 9.4, 3.8, 2, KAR) kr(h, 0, 0, 11.2, 2.4, 2, KAR) o:m(0, 0, 0, .1, .1, .1, KAR) h:m(0, 0, 13, 1.4, 1.4, 1.4, ZA)
	return R.duszek(o, { prog = .5 })
end
B.POC.i4slon = M.slon
-- obręcz ognia przodem w stronę k * 45; f % 2 miga
function B.POC.i4obr(f) local o = R.model(floor(f / 2) * 45, 2.2) o:m(0, 0, 0, 5, 4, 1.4, GR) o:m(0, 0, 1, 1.4, 1.4, 4, ZL) for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 7, 0, 12 + sin(a) * 7, 2.4, 1.6, 2.4, i % 2 == 0 and ZL or KAR) local r = 8.8 + (i + f) % 2 * 1.2 o:m(cos(a) * r, 0, 12 + sin(a) * r, 2, 1.2, 2, (i + f) % 2 == 0 and ZA or KARJ) end return R.duszek(o, { prog = .5 }) end
-- huśtawka: f = 0 lewa strona w dole, 1 prawa
function B.POC.i4hus(f) local o = R.model(0, 2.2) kr(o, 0, 0, 0, 5, 3.6, TU) kr(o, 0, 0, 3.4, 3.4, 1, ZL) local d = o:at(0, 0, .46, 0, 1, 0, f == 0 and -16 or 16) d:m(0, 0, 0, 22, 4.6, 1.2, KRE) for q = -1, 1, 2 do d:m(q * 9, 0, 1, 4, 4.8, .7, KAR) end return R.duszek(o, { prog = .5 }) end
-- tygrys na piłce: różowo-kremowy, bo pomarańczowy jest tylko dla kotka; f = kierunek 0-7 * 2 + krok
function M.tygr(f)
	local k, e = floor(f / 2), f % 2 local o = R.model(k * 45, 2)
	for i, q in { .55, .85, 1, 1, .85, .55 } do kr(o, 0, 0, (i - 1) * 2.1, 13 * q, 2.2, (i + e) % 2 == 0 and TU or KRE) end gwiazda(o, 0, -6.6, 7, 2.4, ZL, .5)
	local g = o:at(0, 0, 1.24 + e * .04) local T1, T2 = WA, KARC
	for q = -1, 1, 2 do g:at(q * .24, -.3, .3, 0, 1, e == 0 and q * 24 or -q * 24):m(0, 0, -3, 2.2, 2.4, 3.4, T1) g:at(q * .24, .36, .3, 0, 1, e == 0 and -q * 24 or q * 24):m(0, 0, -3, 2.2, 2.4, 3.4, T1) end
	g:m(0, 0, 2.4, 7, 11, 5.4, T1) for i = -1, 1 do g:m(0, i * 3 + 1, 2.6, 7.4, 1.2, 5.6, T2) end g:m(0, -.6, 1.8, 4, 9, 1, PAP)
	local h = g:at(0, -.66, .56) h:m(0, 0, 0, 7.4, 5.6, 6, T1) h:m(0, -3.2, .2, 4, 1.4, 2.4, PAP) h:m(0, -4, 1.8, 1.4, .6, .9, KAR) h:m(0, 0, 5.4, 2, 5.8, .9, T2) for q = -1, 1, 2 do oko(h, q * 1.9, -2.7, 2.8, 1.4, 1.8, PAP) h:m(q * 2.8, .4, 5.8, 2, 1.6, 1.8, T1) h:m(q * 3.6, -.4, 2, .6, 3, .9, T2) h:m(q * 1.1, -4, -.2, .7, .5, .9, PAP) end
	kr(h, 0, .4, 6.4, 3.4, 1, ZL) for i = 0, 4 do g:m(sin(i + e * 3) * 1, 6 + i * 1.2, 5 + i * 1.4, 1.4, 1.6, 1.8, i % 2 == 0 and T1 or T2) end
	return R.duszek(o, { prog = .5 })
end
B.POC.i4tygr = M.tygr
function B.POC.i4noz(f) local o = R.model(45, 1.8) local n = f == 8 and o:at(0, 0, .5, 0, 1, 196) or o:at(0, 0, .5, 0, 1, f * 45) n:m(0, 0, 0, 1.8, .6, 5.4, MEJ) n:m(0, 0, 5, 1, .6, 1.2, PAP) n:m(0, 0, -.8, 3, 1.2, 1, ZL) n:m(0, 0, -3.4, 1.2, 1.2, 2.8, KAR) return R.duszek(o, { prog = .5 }) end
function B.POC.i4pomid(f) local o = R.model(45 + f * 45, 1.8) kula(o, 0, 0, .3, 5.6, KAR, KARC) o:m(-1.4, -2, 3.6, 1.2, .8, 1.2, PAP) for i = 0, 3 do local a = i * pi / 2 o:m(cos(a) * 1.4, sin(a) * 1.4, 5.8, 1.8, 1.8, .7, PAL.i4suk) end o:m(0, 0, 6, .9, .9, 1.4, PAL.i4sukc) return R.duszek(o, { prog = .4 }) end
function B.POC.i4ogni(f) local o = R.model(45, 1.5) kr(o, 0, 0, .2, f == 1 and 2 or 2.8, f == 1 and 1.6 or 2.2, f == 1 and ZA or FIC) return R.duszek(o, { prog = .4 }) end
-- autko klaunów: f = kierunek (16 stron) * 2 + podskok
function M.auto(f)
	local k, e = floor(f / 2), f % 2 local o = R.model(k * 22.5, 2.1) local g = o:at(0, 0, .12 + e * .06) local w = k % 2 == 0 and KAR or TU
	for q = -1, 1, 2 do for _, y in { -4, 4 } do o:m(q * 4.4, y, 0, 1.8, 3.6, 3.6, GR) o:m(q * 5.2, y, 1.2, .6, 1.4, 1.4, ZL) end end
	g:m(0, 0, 1, 8, 13, 3.4, ZL) g:m(0, 0, 3.6, 8.6, 11, 2.2, w) g:m(0, -5.8, 2, 7, 1.6, 2.6, PAP) for q = -1, 1, 2 do g:m(q * 2.8, -6.8, 3, 1.8, .8, 1.8, ZA) end
	for i, x in { -2.2, 2.2, 0 } do local y = i == 3 and 2.6 or -.6 local z = 5.4 + (i == 3 and 2 or 0) + (i + e) % 2 * .8 g:m(x, y, z, 3.6, 3.4, 3.6, PAP) g:m(x, y - 1.9, z + 1.2, 1.2, .7, 1.2, KAR) for q = -1, 1, 2 do g:m(x + q * .9, y - 1.8, z + 2.2, .6, .4, .8, INK) g:m(x + q * 2, y, z + 1.4, 1.2, 2.4, 2, ({ FI, TU, WA })[i]) end end
	return R.duszek(o, { prog = .5 })
end
B.POC.i4auto = M.auto
-- sam cylinder: 0/1 podskakuje, 2 leży do góry dnem
function B.POC.i4cyli(f) local o = R.model(45, M.SK) if f == 2 then cylinder(o:at(0, 0, 1.1, 0, 1, 180), 0, 0, 0, 1) else cylinder(o:at(0, 0, 0, 0, 1, f == 1 and 5 or 0, f == 1 and 6 or 0), 0, 0, 0, 1.1) end return R.duszek(o, { prog = .6 }) end
-- kurtyna: f = 0 otwarta (dwa zwinięte pasy) .. 4 zamknięta
function B.POC.i4kurt(f)
	local o = R.model(45, 2.9) local s = 3 + f * 1.5 for q = -1, 1, 2 do for i = 0, floor(s) - 1 do o:m(q * (9.4 - i * 1.25), (i % 2) * .8, 0, 1.5, 1.6, 21, i % 2 == 0 and KAR or KARC) end o:m(q * (9.4 - s * .6), -.4, 9, s * 1.2, 1.6, 1.2, ZL) end
	o:m(0, 0, 20, 21, 2.6, 3, KARC) for i = -5, 5 do o:m(i * 1.9, -1.2, 18.6, 1.7, .8, 2, i % 2 == 0 and ZL or KAR) end
	return R.duszek(o, { prog = .6 })
end

-- ---------- lista ----------
B.T = { i4razzle = { n = "RINGMASTER RAZZLE", hp = 470000, bije = 3.7, exp = 420, zl = { 2100, 2700 }, r = 1.6, wys = 6.8, pas = 9.4, prog = 44, hoj = 7, od = 44, odr = 0, panc = 32, zyw = 15, boss = true, dud = true, kol = { KAR, GR, ZL, PAP, SK } } }
B.STANY = { "i4bat", "i4cyrk", "i4slonie", "i4noze", "i4brawa", "i4trapez", "i4auta", "i4kocha", "i4uklonr" }
local KONF, ISK, DYM, ZOL = { KAR, ZL, TU, WA, KRE }, { ZA, KARJ, PAP }, { PAP, MEJ, ME }, { ZL, ZA, PAP }
local G_ = nil

function B.start(N, RU)
	local G, Be, los, sypnij, poc, obrot = N.G, N.Be, N.los, N.sypnij, N.poc, N.obrot
	G_ = G
	local cZA, cKR, cFI, cTU, cKJ = O.c(ZA), O.c(KRE), O.c(FIJ), O.c(TUJ), O.c(KARJ)
	local S = {}
	local U = Na.boss({ N = N, S = S, ZA = "i4bat", SILA = { 1, 1.1, 1.2 }, odp = { .65, .45, .3 },
		POPIS = { { "i4cyrk", "i4noze", "i4slonie", "i4brawa" }, { "i4trapez", "i4cyrk", "i4slonie", "i4brawa", "i4noze" }, { "i4auta", "i4cyrk", "i4trapez", "i4noze", "i4brawa", "i4slonie" } },
		gniew = function(w, fa) G.dzwiek("werbel", 1.1, 1) G.dzwiek("wielkie", 1, 1) G.dzwiek("g_smiechM", 1.1, .8) G.wstrzas(8) sypnij(w.x, w.y, 3, 50, KONF, 12) Na.baner(fa == 2 and "HIGHER! FASTER!" or "SEND IN THE CLOWNS!", fa == 2 and "the trapeze is open" or "all of them. at once.", ZA) end,
		idz = function(w, dt, dx, dy, d) obrot(w, G.cel(w, dx, dy), 280 * dt) if d > 6.4 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.8, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end end })
	local stan, wolny, oglusz, sila = U.stan, U.wolny, U.oglusz, U.sila
	-- BEHIND YOU!: bat strzela za kotkiem i wypycha go do przodu, a z przodu czeka laska
	local function bat(w, X, Y, dl)
		G.dzwiek("rzut", .8, 1.5)
		for i = 1, 11 do Na.obraz(N, w, "i4ogni", w.x, w.y, 4, dl + .16, function(p) local e = min(1, p.t / dl) local s = i / 11 local r = s * min(1, e * 1.6) p.x, p.y = w.x + (X - w.x) * r, w.y + (Y - w.y) * r p.z = 4.6 * (1 - s) + sin(s * pi * 2 - e * 7) * 1.5 * (1 - e * .6) + .4 return i == 11 and 1 or 0 end) end
		Be.strefa(X, Y, 2.3, dl, sila(w, 15, 20), w, function(a, b) G.dzwiek("grom", .7, 1.9) G.dzwiek("klik", 1, .6) sypnij(a, b, .8, 14, ISK, 8) G.krag(a, b, 3, .25, cZA) end, cZA)
	end
	function S.i4bat(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile = true, 0 w.rot = G.cel(w, dx, dy) end
		if q.ile == 0 and w.t > .3 then q.ile = 1 local a = math.rad(G.cel(w, dx, dy)) local kx, ky = G.kier(G.cel(w, dx, dy)) bat(w, G.kot.x + G.zx(w, .3) + kx * 2, G.kot.y + G.zy(w, .3) + ky * 2, .55) if fa == 3 then for _, k in { 70, -70 } do local x, y = G.kier(G.cel(w, dx, dy) + k) bat(w, G.kot.x + x * 3.4, G.kot.y + y * 3.4, .75) end end end
		if q.ile == 1 and w.t > .82 then q.ile = 2 q.a = G.cel(w, dx, dy) w.rot = q.a Be.pas(w.x, w.y, q.a, 8.4, 1.15, .42, sila(w, 22, 27), w, function() local c, s = G.kier(q.a) sypnij(w.x + c * 7, w.y + s * 7, .8, 12, ZOL, 8) G.dzwiek("uderzenie", .9, 1.3) end, { od = 1, kolor = cKR }) end
		if fa >= 2 and q.ile == 2 and w.t > 1.35 then q.ile = 3 q.a = G.cel(w, dx, dy) w.rot = q.a Be.pas(w.x, w.y, q.a, 8.4, 1.15, .36, sila(w, 22, 27), w, function() G.dzwiek("uderzenie", .9, 1.5) end, { od = 1, kolor = cKR }) end
		if w.t > (fa >= 2 and 1.95 or 1.5) then wolny(w) end
	end
	-- THREE RINGS
	function S.i4cyrk(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then
			w.bum, q.ob, q.nr_, q.tik = true, {}, 0, 0 q.kol = { 1, 2, 3 } for i = 3, 2, -1 do local j = floor(los(1, i + .99)) q.kol[i], q.kol[j] = q.kol[j], q.kol[i] end if fa == 3 then table.insert(q.kol, q.kol[1]) end
			q.rx, q.ry = w.dx, w.dy G.dzwiek("g_smiechM", .8, 1) G.dzwiek("werbel", 1, 1) Na.baner("THREE RINGS!", "the spotlight picks the next one", ZA)
			local K = {} for i, k in KREGI do K[i] = { w.dx + k[1], w.dy + k[2] } sypnij(K[i][1], K[i][2], 3, 16, KONF, 7) end
			for i = 0, 2 do table.insert(q.ob, Na.obraz(N, w, "i4obr", K[1][1], K[1][2], 0, 30, function(p) local a = p.t * 1.1 + i * 2 * pi / 3 p.x, p.y = K[1][1] + cos(a) * 3.8, K[1][2] + sin(a) * 3.8 p.og = true return floor((math.deg(a) % 360) / 45 + .5) % 8 * 2 + floor(p.t * 9) % 2 end)) end
			q.hus = Na.obraz(N, w, "i4hus", K[2][1], K[2][2], 0, 30, function(p) return floor(p.t / 1.1) % 2 end) table.insert(q.ob, q.hus)
			table.insert(q.ob, Na.obraz(N, w, "i4tygr", K[3][1], K[3][2], 0, 30, function(p) local a = -p.t * 1.5 p.x, p.y = K[3][1] + cos(a) * 3.6, K[3][2] + sin(a) * 3.6 p.og = true return floor(((G.kat(sin(a), -cos(a)) + 360) % 360) / 45 + .5) % 8 * 2 + floor(p.t * 7) % 2 end))
			q.K, q.od_ = K, .9
		end
		-- dotknięcie obręczy albo piłki tygrysa też boli; huśtawka wystrzeliwuje klauna w kotka
		for _, p in q.ob do if p.og and (p.x - G.kot.x) ^ 2 + (p.y - G.kot.y) ^ 2 < 2.2 and w.t > .8 and w.t > (q.zd or 0) then q.zd = w.t + 1 local a, b = G.kot.x - p.x, G.kot.y - p.y local s = max(.1, sqrt(a * a + b * b)) G.boli(sila(w, 13, 17), a / s, b / s, 8, w, p.typ == "i4obr" and "ogien" or nil) end end
		local n = floor(w.t / 1.1) if n ~= q.tik and n > 0 then q.tik = n G.dzwiek("g_pop", .8, .7) local x, y = G.za(w, .4) x, y = Na.przytnij(w, x + los(-1.5, 1.5), y + los(-1.5, 1.5), 17) table.insert(poc, { typ = "i4pilk", x = q.K[2][1], y = q.K[2][2], z = 1, X0 = q.K[2][1], Y0 = q.K[2][2], X = x, Y = y, t = 0, dl = .95 }) Be.strefa(x, y, 1.6, .95, sila(w, 15, 19), w, function(a, b) sypnij(a, b, 1.2, 10, KONF, 6) G.dzwiek("g_pop", .7, 1.1) end, cTU) end
		-- reflektor jedzie do kręgu, staje i krąg wybucha
		if q.nr_ < #q.kol then
			local cel_ = q.K[q.kol[q.nr_ + 1]] local h = 1 - math.exp(-5 * dt) q.rx += (cel_[1] - q.rx) * h q.ry += (cel_[2] - q.ry) * h w.rot = G.kat(q.rx - w.x, q.ry - w.y)
			if w.t > q.od_ then
				q.nr_ += 1 q.od_ = w.t + (fa == 3 and 1.15 or 1.4) q.stoi_ = q.od_ G.dzwiek("g_p5blask", .8, 1.2)
				Be.strefa(cel_[1], cel_[2], KRO, fa == 3 and 1.05 or 1.3, sila(w, 33, 40), w, function(a, b) G.dzwiek("wybuch", 1.2, .85) G.wstrzas(8) for i = 0, 7 do sypnij(a + cos(i * .785) * 4, b + sin(i * .785) * 4, 1.6, 6, i % 2 == 0 and KONF or ISK, 10) end end, cKR)
			end
		elseif w.t > q.od_ then -- koniec numeru: reflektor wraca do dyrektora i go oślepia
			local h = 1 - math.exp(-7 * dt) q.rx += (w.x - q.rx) * h q.ry += (w.y - q.ry) * h
			if w.t > q.od_ + .6 then for _, p in q.ob do p.t = 99 sypnij(p.x, p.y, 1, 8, KONF, 6) end q.ob, q.rx = {}, nil G.dzwiek("g_p5blask", 1.1, .9) G.dzwiek("g_smiechK", .9, .9) Na.nap("STAR OF THE SHOW!", ZA) oglusz(w, 3.2) q.slepy = true end
		end
	end
	-- THE ELEPHANT ACT: z cylindra wychodzi słoń, chwieje się na jednej nodze i pada całym pasem
	function S.i4slonie(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.sl = true, 0, nil w.rot = G.cel(w, dx, dy) end
		if not q.sl and w.t > .45 then
			q.ile += 1 q.cz = w.t local x, y = G.kier(w.rot) local X, Y = Na.przytnij(w, w.x + x * 4.4, w.y + y * 4.4, 13) if G.zajete(X, Y) then X, Y = w.dx, w.dy end q.k8, q.pad = 0, nil G.dzwiek("g_goliat", 1.1, 1.5) G.dzwiek("g_pop", 1, .5) G.wstrzas(5) sypnij(X, Y, 2.4, 26, KONF, 8)
			q.sl = Na.obraz(N, w, "i4slon", X, Y, 0, 12, function(p) p.z = p.t < .3 and (1 - p.t / .3) * 6 or 0 local e = 0 if q.pad then local s = p.t - q.pad e = s < .1 and 1 or s < .22 and 2 or 3 else e = floor(p.t * 5) % 2 end return q.k8 * 4 + e end)
		elseif q.sl then
			local t, v = w.t - q.cz, q.sl
			if not q.usta then local a = G.kat(G.kot.x + G.zx(w, .2) - v.x, G.kot.y + G.zy(w, .2) - v.y) q.k8 = floor(((a + 360) % 360) / 45 + .5) % 8 if floor(t * 5) ~= floor((t - dt) * 5) then G.dzwiek("krok", .5, .6) end
				if t > 1.15 then q.usta = t Be.pas(v.x, v.y, q.k8 * 45, 10.4, 2.7, .85, sila(w, 35, 43), w, function() local c, s = G.kier(q.k8 * 45) G.wstrzas(11) G.dzwiek("wielkie", 1.2, .6) G.dzwiek("g_goliat", .9, 1.7) for r = 1, 4 do sypnij(v.x + c * r * 2.4, v.y + s * r * 2.4, 2, 12, DYM, 8) end Be.fala(v.x + c * 5, v.y + s * 5, 2.6, 13, 10, sila(w, 16, 20), w) end, { kolor = cKJ }) end
			elseif t > q.usta + .63 and not q.pad then q.pad = v.t
			elseif t > q.usta + 1.75 then v.t = 99 sypnij(v.x, v.y, 2.4, 24, KONF, 8) G.dzwiek("g_pop", 1, .6) q.sl, q.usta, q.pad = nil, nil, nil if q.ile < (fa >= 2 and 2 or 1) then w.t = .2 w.rot = G.cel(w, dx, dy) else wolny(w, .4) end end
		end
	end
	-- KNIFE THROWER: noże wbijają się w kółko dookoła kotka, potem jeden wielki w sam środek; na koniec wracają do rąk
	function S.i4noze(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.ob = true, 0, {} G.dzwiek("werbel", .7, 1.3) end
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		local n = fa >= 2 and 2 or 1
		if q.ile < n and w.t > .4 + q.ile * 1.9 then
			q.ile += 1 local X, Y = G.za(w, .35) X, Y = Na.przytnij(w, X, Y, 14) local m = 10 local a0 = los(0, 1)
			for i = 0, m - 1 do local a = a0 + i * 2 * pi / m local x, y = X + cos(a) * 3.5, Y + sin(a) * 3.5 local od = .45 + i * .06
				Na.obraz(N, w, "i4noz", w.x, w.y, 4, od + 1.75, function(p) local e = min(1, max(0, p.t - od + .35) / .35) p.x, p.y, p.z = w.x + (x - w.x) * e, w.y + (y - w.y) * e, e < 1 and 4 * (1 - e) + sin(e * pi) * 2 or 0 return e < 1 and floor(p.t * 20) % 8 or 8 end)
				Be.strefa(x, y, .95, od, sila(w, 16, 21), w, function(a_, b_) if i % 2 == 0 then G.dzwiek("bron", .6, 1.3 + i * .03) end sypnij(a_, b_, .4, 4, DYM, 4) end, cKR)
				U.zaraz(w, od + 1.62, function() local u, v = w.x - x, w.y - y local s = max(.1, sqrt(u * u + v * v)) table.insert(poc, { typ = "i4noz", x = x, y = y, z = .8, vx = u / s * 15, vy = v / s * 15, t = 0, dl = s / 15, dmg = sila(w, 15, 19), kto = w, r = .7 }) if i == 0 then G.dzwiek("g_wdech", .6, 1.5) end end)
			end
			Be.strefa(X, Y, 2.5, 1.55, sila(w, 30, 37), w, function(a, b) G.dzwiek("bron", 1.1, .7) G.dzwiek("grom", .7, 1.3) G.wstrzas(5) sypnij(a, b, 2, 24, ISK, 9) end, cKJ)
		end
		if w.t > .4 + n * 1.9 + .75 then wolny(w) end
	end
	-- APPLAUSE, PLEASE: publiczność bije brawo za każdy cios. Dość ciosów = rozanielony, za mało = leci warzywo
	function S.i4brawa(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.hp0, q.br, q.et = true, w.hp, 0, 0 G.dzwiek("g_p5brawo", 1, 1) Na.baner("APPLAUSE, PLEASE!", "hit him to fill the meter", ZA) w.rot = G.cel(w, dx, dy) end
		local T = 3.6
		if q.et == 0 then
			q.br = math.clamp((q.hp0 - w.hp) / (w.mhp * .018), 0, 1) if q.br >= 1 then q.et = 1 G.dzwiek("wiwat", 1.2, 1) G.dzwiek("poziom", .9, 1.2) sypnij(w.x, w.y, 3, 40, KONF, 11) Na.nap("BRAVO!", WA) w.stan, w.t, w.bum = "i4kocha", 0, true return end
			if floor(w.t / .6) ~= floor((w.t - dt) / .6) then G.dzwiek("g_p5klaps", .5, 1) end
			if w.t > T then q.et = 2 q.rz, q.ile = 0, 0 G.dzwiek("g_smiechM", 1, .7) Na.nap("BOOO!", KARJ) end
		else
			q.rz -= dt if q.rz < 0 and q.ile < 12 + fa * 3 then q.rz = .11 q.ile += 1 local x, y = G.kot.x + los(-5, 5), G.kot.y + los(-5, 5) if q.ile % 4 == 1 then x, y = G.za(w, .5) end x, y = Na.przytnij(w, x, y, 17) local a = los(0, 6.28)
				table.insert(poc, { typ = "i4pomid", x = x, y = y, z = 6, X0 = w.dx + cos(a) * 21, Y0 = w.dy + sin(a) * 21, X = x, Y = y, t = 0, dl = .8 }) Be.strefa(x, y, 1.7, .8, sila(w, 18, 23), w, function(a_, b_) sypnij(a_, b_, 1.3, 10, { KAR, KARJ, KARC }, 6) G.dzwiek("g_plusk", .6, 1) end, cKJ) end
			if w.t > T + 3 then wolny(w) end
		end
	end
	function S.i4kocha(w) w.kx, w.ky = 0, 0 if w.t > 3.8 then wolny(w, .4) end end
	-- FLYING TRAPEZE: wahadło przez środek areny, za każdym razem w inną stronę, a na koniec puszcza drążek
	function S.i4trapez(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		local n, T = fa == 3 and 5 or 4, .95
		if not w.bum then w.bum, q.ile, q.et, q.et_ = true, 0, "hop", 0 q.ox, q.oy = w.x, w.y G.dzwiek("zryw", 1, .7) q.a = math.rad(G.kat(G.kot.x - w.dx, G.kot.y - w.dy)) + pi / 2 q.a = floor(q.a / (pi / 8)) * pi / 8 end
		q.et_ += dt
		if q.et == "hop" then -- wskakuje na drążek przy brzegu
			local e = min(1, q.et_ / .7) local k, s = G.kier(math.deg(q.a)) local X, Y = w.dx - k * 12, w.dy - s * 12 w.x, w.y, w.z = q.ox + (X - q.ox) * e, q.oy + (Y - q.oy) * e, 6 * e + sin(e * pi) * 3 w.pod = true w.rot = math.deg(q.a) if e >= 1 then q.et, q.et_ = "pas", 0 q.str = 1 end
		elseif q.et == "pas" then
			w.pod = true if not q.dal then q.dal = true local k = q.ile == 0 and 1 or .8 local a = math.deg(q.a) + (q.str > 0 and 0 or 180) local c, s = G.kier(a) Be.pas(w.dx - c * 15, w.dy - s * 15, a, 30, 1.9, .62 + (q.ile == 0 and .25 or 0), sila(w, 27, 33), w, function() G.dzwiek("g_lopot", .9, .8) end, { kolor = cTU }) q.cz = .4 + (q.ile == 0 and .25 or 0) end
			if q.et_ > q.cz then q.et, q.et_ = "buja", 0 G.dzwiek("g_wiatr", .8, 1.3) end
		elseif q.et == "buja" then
			local e = min(1, q.et_ / .62) local f_ = -cos(e * pi) local k, s = G.kier(math.deg(q.a)) w.x, w.y, w.z = w.dx + k * 12 * f_ * q.str, w.dy + s * 12 * f_ * q.str, .6 + f_ * f_ * 5.4 w.rot = math.deg(q.a) + (q.str > 0 and 0 or 180) w.pod = abs(f_) > .5 or nil
			if e >= 1 then q.ile += 1 q.dal = nil if q.ile >= n then q.et, q.et_, q.ox, q.oy = "spada", 0, w.x, w.y local X, Y = G.za(w, .3) q.lx, q.ly = Na.przytnij(w, X, Y, 14.5) Be.strefa(q.lx, q.ly, 3.7, .8, sila(w, 31, 38), w, function(a, b) G.wstrzas(9) G.dzwiek("wielkie", 1, .8) sypnij(a, b, 3, 30, KONF, 10) Be.fala(a, b, 3.2, 12, 9.5, sila(w, 15, 19), w) end, cZA)
				else q.str = -q.str q.a += (los(0, 1) < .5 and 1 or -1) * pi / 7 q.et, q.et_ = "obrot", 0 q.ox, q.oy = w.x, w.y end end
		elseif q.et == "obrot" then w.pod = true local e = min(1, q.et_ / .22) local k, s = G.kier(math.deg(q.a)) local X, Y = w.dx - k * 12 * q.str, w.dy - s * 12 * q.str w.x, w.y, w.z = q.ox + (X - q.ox) * e, q.oy + (Y - q.oy) * e, 6 if e >= 1 then q.et, q.et_ = "pas", 0 end
		elseif q.et == "spada" then local e = min(1, q.et_ / .8) w.x, w.y, w.z = q.ox + (q.lx - q.ox) * e, q.oy + (q.ly - q.oy) * e, 6 * (1 - e) + sin(e * pi) * 4 if e >= 1 then w.pod = nil oglusz(w, 1.4) end end
	end
	-- CLOWN CARS: sznur autek jedzie wężykiem przez całą arenę
	function S.i4auta(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile = true, 0 G.dzwiek("g_smiechK", 1, 1.3) q.wez = {} end
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if q.ile < 2 and w.t > .2 + q.ile * 2.1 then
			q.ile += 1 local kat_ = los(0, 2 * pi) if q.ile == 2 then kat_ = q.ka + pi / 2 end q.ka = kat_ local c, s = cos(kat_), sin(kat_) local faz, am = los(0, 6.28), 5.4
			local function tor(u) local b = sin(u * pi * 3 + faz) * am local l = -19 + 38 * u return w.dx + c * l - s * b, w.dy + s * l + c * b end
			table.insert(q.wez, { tor = tor, od = w.t }) G.dzwiek("g_ptero", .6, 1.8)
			for i = 0, 6 do U.zaraz(w, .95 + i * .27, function()
				if i % 2 == 0 then G.dzwiek("g_kroki", .5, 1.6) G.dzwiek("g_pop", .4, 1.8) end local x, y = tor(0)
				table.insert(poc, { typ = "i4auto", x = x, y = y, z = 0, vx = 0, vy = 0, t = 0, dl = 2.6, dmg = sila(w, 21, 26), kto = w, r = 1.35, przez = true, po = function(a, b) if Na.wArenie(w, a, b, 17) then sypnij(a, b, 1.4, 18, KONF, 8) G.dzwiek("rozbicie", .8, 1.2) G.wstrzas(3) end end,
					fr = function(p) local u = p.t / 2.6 local x1, y1 = tor(u) local x2, y2 = tor(u + .02) p.vx, p.vy = (x2 - p.x) / .052 * .9, (y2 - p.y) / .052 * .9 p.x += (x1 - p.x) * .25 p.y += (y1 - p.y) * .25 return floor(((G.kat(x2 - x1, y2 - y1) + 360) % 360) / 22.5 + .5) % 16 * 2 + floor(p.t * 10) % 2 end }) end) end
		end
		if w.t > 6.4 then wolny(w, .4) end
	end
	RU.i4razzle = U.mysl
end
function B.POC.i4pilk(f) local o = R.model(45, 1.7) kula(o, 0, 0, 0, 6, KRE, KREC) o:m(0, -2.9, 2.2, 1.6, .8, 1.6, KAR) for q = -1, 1, 2 do o:m(q * 1.3, -2.8, 3.6, .8, .6, 1.1, INK) o:m(q * 3, 0, 2.6, 1.8, 3, 2.6, f % 2 == 0 and TU or WA) end return R.duszek(o, { prog = .4 }) end -- głowa klauna-pocisku

-- ---------- scenki ----------
-- Gasną światła, reflektory biegają po arenie i schodzą się na zwykłym cylindrze. Cylinder podskakuje, a spod niego wyrasta dyrektor.
B.SCENKI.i4razzle = { dl = 5.6, im = 3.6, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol, w.rot, w.x, w.y = 1, nil, 45, w.dx, w.dy
	B.swiatla = t < 5 and { t = t, x = w.dx, y = w.dy } or nil
	if t < 2.6 then w.pod, w.z = true, 0
		if t > .9 and N.raz("cy") then table.insert(G.poc(), { wy = true, typ = "i4cyli", x = w.dx, y = w.dy, z = 9, t = 0, dl = 1.72, stoi = true, fr = function(p) p.z = p.t < .4 and 9 * (1 - (p.t / .4) ^ 2) or p.t > 1 and abs(sin((p.t - 1) * 12)) * 1.1 or 0 return p.t > 1 and floor(p.t * 14) % 2 or 0 end }) end
		w.stan, w.t = "i4niema", t
		if N.raz("we" .. floor(t / .45)) then G.dzwiek("werbel", .6 + t * .15, .9 + t * .1) end if t > 1.3 and N.raz("pu") then G.dzwiek("g_pop", .8, .6) G.wstrzas(2) end
	elseif t < 3.2 then w.pod = nil local e = min(1, (t - 2.6) / .45) w.z = sin(e * pi) * 3.4 w.stan, w.t = "ryczy", t if N.raz("wy") then G.dzwiek("wybuch", .9, 1.3) G.dzwiek("wiwat", 1.1, 1) G.wstrzas(6) N.pyl(w.x, w.y, 2.6, 60, KONF, 12, 2) end
	elseif t < 4 then w.z = 0 w.stan, w.t = "i4wskaz", t if N.raz("la") then G.dzwiek("g_smiechM", 1, .9) end
	elseif t < 4.8 then w.stan, w.t = "i4uklonr", t if N.raz("br") then G.dzwiek("g_p5brawo", 1.1, 1) end
	else N.ryk(w, "ryk", 1.1) if N.raz("bi") then G.dzwiek("grom", .8, 1.7) N.pyl(w.x, w.y, 4, 40, KONF, 11, 3) end end
end }
-- Ostatni ukłon. Kurtyna zasuwa się z obu stron, opada razem z nim, a na desce zostaje sam cylinder, do którego ktoś wrzuca monetę.
B.SMIERC = { i4razzle = { dl = 5.8, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G w.rot, w.pod, w.x, w.y, w.z = 45, nil, w.sx, w.sy, 0
	B.czasS = t B.swiatla = t < 5.4 and { t = 9, x = w.sx, y = w.sy } or nil
	if t < 1 then w.stan, w.t = "oglusz", t if N.raz("a") then G.dzwiek("g_smiechM", .7, .6) end
	elseif t < 3 then w.stan, w.t = "i4uklonr", t if N.raz("uk") then G.dzwiek("wiwat", 1.1, .95) G.dzwiek("g_p5brawo", 1.2, 1) N.pyl(w.x, w.y, 4, 50, KONF, 11, 4) end
		if t > 1.5 and N.raz("ku") then G.dzwiek("szmata", 1.2, .7) table.insert(G.poc(), { wy = true, typ = "i4kurt", x = w.sx + 1.8, y = w.sy - 1.8, z = 0, t = 0, dl = 9, stoi = true, fr = function(p) local s = (B.czasS or 9) - 1.5 p.z = s < .3 and (1 - s / .3) * 9 or s > 2 and -(s - 2) * 26 or 0 if s > 2.8 then p.t = 99 end return math.clamp(floor((s - .4) / .25), 0, 4) end }) end
	else w.stan, w.t = "i4niema", t
		if t > 3.8 and N.raz("cy") then G.dzwiek("g_p5klap", 1, .8) G.wstrzas(5) N.pyl(w.sx, w.sy, 3, 30, DYM, 7) table.insert(G.poc(), { wy = true, typ = "i4cyli", x = w.sx, y = w.sy, z = 0, t = 0, dl = 4, stoi = true, fr = function() return 2 end }) end
		if t > 4.3 and N.raz("mo") then table.insert(G.poc(), { wy = true, typ = "i4moneta", x = w.sx + 5, y = w.sy - 5, z = 2, t = 0, dl = .55, stoi = true, fr = function(p) local e = min(1, p.t / .5) p.x, p.y, p.z = w.sx + 5 * (1 - e), w.sy - 5 * (1 - e), 2 + sin(e * pi) * 4 return floor(p.t * 18) % 8 end }) G.dzwiek("rzut", .5, 1.4) end
		if t > 4.8 and N.raz("br") then G.dzwiek("g_p2monety", 1, 1.3) N.pyl(w.sx, w.sy, .6, 8, ZOL, 5, 2) end end
end } }
function B.POC.i4moneta(f) local o = R.model(45, 2) local w = ({ 6, 4.6, 2.4, .9, 2.4, 4.6, 6, 5 })[f + 1] o:m(0, 0, .8, w, 1.4, 3, ZL) o:m(0, 0, 0, w * .7, 1.4, 4.8, ZL) o:m(0, -.6, 1.4, w * .4, .6, 2, ZLC) return R.duszek(o, { prog = .4 }) end

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza) % 8
	elseif st == "i4bat" then if t < .3 then return "bat", 0 elseif t < .82 then return "bat", t < .62 and 1 or 2 end local e = t < 1.35 and t - .82 or t - 1.35 return "laska", e < .36 and 0 or 1
	elseif st == "i4cyrk" or st == "i4wskaz" then return "wskaz", floor(czas * 5) % 2
	elseif st == "i4slonie" then return "kapelusz", t < .45 and 0 or 1
	elseif st == "i4noze" then return "noz", (t - .4) % 1.9 < .7 and t > .4 and 1 or 0
	elseif st == "i4brawa" then return q and q.et == 2 and "oslep" or "uklon", floor(czas * 2.6) % 2 elseif st == "i4uklonr" then return "uklon", floor(czas * 2.6) % 2
	elseif st == "i4kocha" then return "kocha", floor(czas * 5) % 2
	elseif st == "i4trapez" then local e = q and q.et or "buja" return e == "spada" and "ryczy" or "wisi", e == "spada" and 1 or floor(czas * 4) % 2
	elseif st == "i4auta" then return "wskaz", floor(czas * 7) % 2
	elseif st == "oglusz" then if q and q.slepy and t < 1.6 then return "oslep", floor(czas * 8) % 2 end return "oglusz", floor(czas * 5) % 4
	elseif st == "ryczy" then return "ryczy", floor(czas * 9) % 2 end
	if q then q.slepy = nil end
	return "stoi", floor(czas * 4) % 4
end
local OSIEM = { wskaz = true, kapelusz = true, noz = true, uklon = true, kocha = true, wisi = true, oslep = true, oglusz = true, ryczy = true }
function B.rysuj(w, duszek, czas, r)
	if w.stan == "i4niema" then return duszek("i4nic", M.nic) end
	local an, f = B.poza(w, czas) if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i4ra{an}{r}/{f}`, M.razzle, r * 22.5, an, f)
end
function B.zadania(d)
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, bat = 3, laska = 2 } do for f = 0, n - 1 do d(`i4ra{an}{r}/{f}`, M.razzle, r * 22.5, an, f) end end
		for an, n in { wskaz = 2, kapelusz = 2, noz = 2, uklon = 2, kocha = 2, wisi = 2, oslep = 2, oglusz = 4, ryczy = 2 } do if r % 2 == 0 then for f = 0, n - 1 do d(`i4ra{an}{r}/{f}`, M.razzle, r * 22.5, an, f) end end end end
	for f = 0, 31 do d("bei4slon" .. f, M.slon, f) d("bei4auto" .. f, M.auto, f) end for f = 0, 15 do d("bei4tygr" .. f, M.tygr, f) d("bei4obr" .. f, B.POC.i4obr, f) end
end
-- krąg światła reflektora: jasny środek i obwódka
local function swiatlo(ekran, x, y, r, k) local X, Y = ekran(x, y) O.krag(X, Y, r, .92, O.c(k or KRE)) O.krag(X, Y, r + .3, 0, O.c(ZA)) end
function B.podloga(ekran)
	Na.napisy(ekran)
	local s = B.swiatla if s then if s.t < 1.4 then for i = 0, 2 do local a = s.t * 3.4 + i * 2.1 local r = 13 * (1 - Na.gl(s.t / 1.4)) swiatlo(ekran, s.x + cos(a) * r, s.y + sin(a * 1.3) * r, 2.6, ({ KRE, WA, TUJ })[i + 1]) end else swiatlo(ekran, s.x, s.y, 3.2) end end
	local w = Na.szukaj(G_, "i4razzle") if not w or w.hp <= 0 or type(w.wol) ~= "table" then return end
	local q = w.wol
	if w.stan == "i4cyrk" and q.rx then swiatlo(ekran, q.rx, q.ry, q.nr_ >= #q.kol and w.t > q.od_ and 2.6 or 3.4)
	elseif w.stan == "oglusz" and q.slepy then swiatlo(ekran, w.x, w.y, 3)
	elseif w.stan == "i4auta" then for _, v in q.wez or {} do local e = w.t - v.od if e < 3.4 then for i = 1, 26 do if i / 26 < e * 1.6 then local x, y = v.tor(i / 27) local X, Y = ekran(x, y) O.krag(X, Y, .42, 1, O.c((i + floor(w.t * 8)) % 2 == 0 and ZA or KARJ)) end end end end
	elseif w.stan == "i4brawa" and q.et == 0 then -- miernik braw: łuk z dziesięciu lampek
		for i = 0, 9 do local a = math.rad(-100 + i * 200 / 9 - 45) local X, Y = ekran(w.x + cos(a) * 4, w.y + sin(a) * 4) O.krag(X, Y, .62, 1, O.c(q.br * 10 > i and (i > 7 and KAR or ZA) or GRJ)) O.krag(X, Y, .7, 0, O.c(KRE)) end end
end
function B.czysc() B.swiatla = nil end
return B
