--!native
--!optimize 2
-- Jak wyglądają HISS & HERS: bliźniacze kocie demonice, jedna z ognia, druga z lodu (0,1 klocka, przód patrzy na -y). Walka: Pie5p1b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Na = require(script.Parent.Pie4n)
local M = { SK = 2, POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZLC, kr, oko, kula = PAL.tusz, PAL.papier, PAL.i5zlo, PAL.i5zloc, Na.kr, Na.oko, Na.kula
-- k = futro, c = cień, j = jasne, s = suknia, i = iskry
local KTO = {
	{ k = PAL.i0law, c = PAL.i0lawc, j = PAL.i0lawj, s = PAL.i5psic, sj = PAL.i5sztc, i = PAL.i0iskr, str = 1 },
	{ k = PAL.i5ton, c = PAL.i5tonc, j = PAL.i5tonj, s = PAL.i5nin, sj = PAL.i5tonc, i = PAP, str = -1 },
}
M.KTO = KTO
-- grzywa: u HISS płomienie w górę, u HERS sople w dół
local function grzywa(h, q, f)
	if q.str > 0 then for i = 0, 4 do local a = (i - 2) * .9 h:at(a * .16, .14, .6, 0, 1, 14, a * 13):m(0, 0, 0, 2.4, 2.4, 3.6 + (i + f) % 2 * 1.4 + (2 - abs(i - 2)) * .9, i % 2 == 0 and q.k or q.j) end h:m(0, 1.6, 9.4 + f % 2, 1.4, 1.4, 2.2, q.i)
	else h:m(0, 1.6, 5.4, 8, 5.6, 2, q.c) for i = 0, 4 do h:m((i - 2) * 1.8, 3.4, -4.6 - (i % 2) * 1.6 + (2 - abs(i - 2)) * -.8, 1.8, 1.8, 10.6, i % 2 == 0 and q.j or q.c) end end
end
-- p: bob, prze, bok, obr, z, lez, s = krok, la/ra łapy do przodu, lb/rb w bok, zg = zgięcie łokci, gl/glb głowa, me = mina (0 dumna, 1 krzyczy, 2 zawrót głowy, 3 oczko), noga = podniesiona noga
local function postac(o, q, p, f)
	local s = p.s or 0
	local g = o:at(0, 0, (p.z or 0) * .1, p.obr or 0, 1, p.lez or 0, p.kol or 0)
	for d = -1, 1, 2 do local l = g:at(d * .13, 0, .56, 0, 1, s * d * 32 + (d == q.str and (p.noga or 0) or 0)) l:m(0, 0, -5, 1.7, 1.7, 5.4, q.k) l:m(0, -.5, -5.8, 2, 2.8, 1.2, INK) l:m(0, .9, -5.8, .7, .7, 1.6, INK) end
	local b = g:at(0, 0, .5 + (p.bob or 0) * .1, 0, 1, p.prze or 0, p.bok or 0)
	-- suknia z rozcięciem, złoty pas, serce na piersi
	kr(b, 0, 0, -2, 6.4, 2, q.sj) kr(b, 0, 0, -.2, 5.4, 2, q.s) b:m(0, 0, 1.6, 4, 3, 1.6, q.s) b:m(0, 0, 1.9, 4.3, 3.3, .8, ZL) b:m(0, 0, 3, 4.6, 3.4, 3.6, q.s) b:m(0, 0, 6.2, 3, 2.4, 1, q.k) b:m(0, -1.7, 4.6, 1.8, .5, 1, q.i) b:m(0, -1.7, 4, .9, .5, .8, q.i) b:m(q.str * 2.2, -1.2, -2.4, 1.6, 1.6, 2.6, q.k)
	for i = 0, 5 do b:m(q.str * -(.6 + sin(i * .8 + f) * 1.2), 2 + i * 1.1, .4 + i * i * .28, 1.1, 1.5, 1.1, i > 3 and q.i or q.k) end
	local pr = {}
	for d = -1, 1, 2 do
		local a, w = d < 0 and (p.ra or -12) or (p.la or -12), d < 0 and (p.rb or 16) or (p.lb or 16)
		local u = b:at(d * .25, 0, .6, 0, 1, a - s * d * 24, d * -w) u:m(0, 0, -3, 1.4, 1.4, 3.4, q.k) local v = u:at(0, 0, -.3, 0, 1, p.zg or -20) v:m(0, 0, -3, 1.6, 1.6, 3.2, q.s) v:m(0, 0, -.6, 2, 2, .7, ZL) v:m(0, 0, -4.2, 2, 2, 1.5, q.k)
		if p.paz then for i = -1, 1 do v:m(i * .7, -.4, -5.8, .5, .5, 1.9, PAP) end end pr[d] = v
	end
	local h = b:at(0, -.03, .7, p.glo or 0, 1, p.gl or 0, p.glb or 0)
	grzywa(h, q, f)
	h:m(0, 0, 0, 7, 5.8, 5.4, q.k) h:m(0, 0, .8, 7.8, 5.2, 3.8, q.k) h:m(0, -3, .3, 3.4, .8, 2, q.j) h:m(0, -3.5, 1.7, 1, .5, .7, INK)
	for d = -1, 1, 2 do
		local u = h:at(d * .25, .02, .5, 0, 1, 0, d * 12) u:m(0, 0, 0, 2.7, 1.9, 1.8, q.k) u:m(0, 0, 1.6, 1.6, 1.4, 1.6, q.k) u:m(0, -1, .3, 1.3, .4, 1.8, q.j) local r = h:at(d * .1, -.14, .52, 0, 1, -10, d * 24) r:m(0, 0, 0, 1.1, 1.1, 1.6, PAL.i0rog) r:m(0, 0, 1.5, .7, .7, 1.2, PAL.i0kosc)
		if p.me == 2 then for _, a in { 45, -45 } do h:at(d * .18, -.29, .32, 0, 1, 0, a):m(0, 0, -1.1, .7, .5, 2.2, INK) end
		elseif p.me == 3 and d == q.str then h:m(d * 1.8, -2.9, 2.8, 2, .5, .6, INK) else oko(h, d * 1.8, -2.7, 2.2, 1.7, p.me == 1 and 2.3 or 1.8, q.i, INK) h:at(d * .19, -.31, .42, 0, 1, 0, d * -24):m(0, 0, 0, 2.5, .5, .7, q.c) end
		h:m(d * 3, -2.9, 4, .9, .4, .5, INK) h:m(d * 4, -.2, .4, .8, .8, 1.4, ZL)
	end
	if p.me == 1 then h:m(0, -3.3, -1, 2.8, .8, 1.8, INK) h:m(0, -3.6, -.8, 1.6, .5, .8, q.j) for d = -1, 1, 2 do h:m(d, -3.7, .2, .5, .4, .7, PAP) end elseif p.me == 2 then h:m(.5, -3.5, -.8, 1.4, .5, 1.6, q.j) else h:m(q.str * .3, -3.5, .4, 2, .4, .5, INK) h:m(q.str * 1.1, -3.6, -.1, .5, .4, .7, PAP) end
	return b, h, pr
end
-- kto = 1 HISS, 2 HERS
function M.siostra(rot, kto, an, f)
	local o, q = R.model(rot, M.SK), KTO[kto] local a = f / 8 * 2 * pi local p = {}
	if an == "stoi" then p = { bob = ({ 0, .3, .5, .3 })[f + 1], ra = q.str > 0 and -30 or 10, la = q.str > 0 and 10 or -30, rb = q.str > 0 and 60 or 20, lb = q.str > 0 and 20 or 60, zg = -70, bok = q.str * 5 }
	elseif an == "idzie" then p = { s = sin(a), bob = abs(cos(a)) * .8, prze = 8, bok = sin(a) * 6 }
	elseif an == "drapie" then p = ({ { ra = -150, la = 20, rb = 40, zg = -30, prze = -10, obr = 24, me = 1, paz = true }, { ra = -80, la = 30, rb = -24, zg = -6, prze = 20, obr = -20, me = 1, paz = true }, { ra = -34, la = 34, rb = -40, zg = -6, prze = 24, obr = -44, me = 0, paz = true } })[f + 1]
	elseif an == "nic" then p = { ra = -84, la = -84, rb = 4, lb = 4, zg = -8, prze = -14 - f * 5, me = f == 1 and 1 or 0, noga = -14 }
	elseif an == "tango" then p = { ra = -90, la = -120, rb = 50, lb = 30, zg = -10, bok = sin(a) * 14, noga = f % 4 < 2 and 60 or -30, bob = abs(sin(a)) * .8, gl = -10, me = 3 }
	elseif an == "spiew" then p = { ra = -110, la = -60, rb = 30, lb = 50, zg = -80, prze = -8 - f * 6, gl = -14, me = 1, bob = f * .4 }
	elseif an == "podnosi" then p = { ra = -165, la = -165, rb = 14, lb = 14, zg = -20, bob = f * .6, me = 1, gl = -20 }
	elseif an == "lezy" then p = { lez = 84, z = 3, ra = -150, la = -150, rb = 50, lb = 50, zg = 0, noga = -30, me = 2, gl = -30 + f * 8 }
	elseif an == "oglusz" then p = { bok = ({ -9, 0, 9, 0 })[f + 1], ra = 10, la = 10, rb = 30, lb = 30, prze = 14, me = 2, glb = ({ 14, 0, -14, 0 })[f + 1] }
	elseif an == "ryczy" then p = { ra = -130, la = -130, rb = 60, lb = 60, zg = -40, prze = -12, bob = f * .7, me = 1, gl = -16, paz = true }
	elseif an == "calus" then p = { ra = f == 0 and -120 or -86, rb = -6, zg = f == 0 and -110 or -10, la = 12, lb = 70, me = 3, bok = q.str * 6 } end
	local b, h, pr = postac(o, q, p, f)
	if an == "nic" then for d = -1, 1, 2 do kr(pr[d], 0, 0, -6, 2.6, 1.6, q.i) end elseif an == "oglusz" or an == "lezy" then Na.gwiazdki(h, 10, 5, f, q.i)
	elseif an == "podnosi" then local v = pr[-1] kula(v, 0, 0, -11, 5.6 + f, q.k, q.j) for i = 0, 4 do local k = i * 1.257 + f v:m(cos(k) * 3.4, sin(k) * 3.4, -9 + i % 2 * 2, 1.2, 1.2, 1.8, i % 2 == 0 and q.j or PAP) end end
	return R.duszek(o, { prog = .55 })
end
-- obłok po zniknięciu, serce rzucone całusem, nuta z duetu (kto = 0..1)
function M.POC.i5obl(f) local o = R.model(45, 1.6) local r = ({ 3, 5, 6, 5 })[f % 4 + 1] local q = KTO[f < 4 and 1 or 2] for i = 0, 6 do local a = i * .9 + f o:m(cos(a) * r, sin(a) * r, 2 + i * 1.7, 5 - f % 4, 5 - f % 4, 4 - f % 4 * .7, ({ q.k, q.j, PAP })[i % 3 + 1]) end return R.duszek(o, { prog = .5 }) end
function M.POC.i5serce(f) local o = R.model(45, 1.4) local q = KTO[f % 2 + 1] local b = o:at(0, 0, .5, 0, 1 + (f % 4 > 1 and .12 or 0)) for d = -1, 1, 2 do b:m(d * 1.6, 0, 1.6, 3, 2, 2.6, q.k) end b:m(0, 0, .2, 5.4, 2, 2, q.k) b:m(0, 0, -1.4, 3.2, 2, 1.8, q.k) b:m(0, 0, -2.6, 1.4, 2, 1.4, q.c) b:m(-1.6, -1.2, 2.6, 1, .5, 1, PAP) return R.duszek(o, { prog = .5 }) end
return M
