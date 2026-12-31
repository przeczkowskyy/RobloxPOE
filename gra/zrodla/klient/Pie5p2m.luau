--!native
--!optimize 2
-- Jak wyglądają NINE LIVES i jego poprzednie życia (0,1 klocka, przód patrzy na -y). Im mniej żyć, tym mniejszy kot, większe oczy i mniej ogonów. Walka: Pie5p2b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Na = require(script.Parent.Pie4n)
local M = { POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZLC, kr, kula = PAL.tusz, PAL.papier, PAL.i5zlo, PAL.i5zloc, Na.kr, Na.kula
local CIA = { n = PAL.i5nin, j = PAL.i5ninj, jj = PAL.i5futj, o = PAL.i5slo, k = PAL.i5slo, u = PAL.i5rozc, r = PAL.i0rog }
local DUCH = { n = PAL.i0dusz, j = PAL.i0duszj, jj = PAL.i0duszj, o = PAL.i5tonc, k = PAP, u = PAL.i0duszc, r = PAL.i0duszj }
function M.skala(z) return 1.45 + (z - 1) * .22 end
-- ogony: lewe i prawe osobno, bo po nich widać, z której strony spadnie łapa
local function ogony(b, c, lw, pr, f, naj)
	for s = -1, 1, 2 do local n = s < 0 and lw or pr
		for i = 0, n - 1 do
			local u = b:at(s * .05, .1, .3, s * -(6 + i * 7), 1, -(naj and 8 or 34) + i * 3, s * (12 + i * 19)) local w = sin(f * 1.6 + i * 1.3 + s) * 7
			u:m(0, 0, 0, 1.9, 1.9, 4, c.n) local v = u:at(0, 0, .36, 0, 1, -8, w) v:m(0, 0, 0, 2.1, 2.1, 4, i % 2 == 0 and c.j or c.n) local t = v:at(0, 0, .36, 0, 1, 14, w - s * 10) t:m(0, 0, 0, 2.3, 2.3, 3, c.n) t:m(0, 0, 2.6, 2, 2, 1.8, c.k) t:m(0, 0, 4.2, 1.1, 1.1, 1.2, c.k)
		end
	end
end
-- p: bob, z, prze, obr, kol (przewrót na grzbiet), s = krok, pl/pp = lewa i prawa przednia łapa (stopnie), pb = o ile w bok, gl, glb, glo, me (0 dumny, 1 paszcza, 2 nieprzytomny, 3 wielkie oczy, 4 śpi), siad, bez = bez nóg, luk = koci grzbiet
local function postac(o, c, zyc, lw, pr, p, f)
	local s, mal = p.s or 0, (9 - zyc) / 8
	local g = o:at(0, 0, (p.z or 0) * .1, p.obr or 0, 1, p.lez or 0, p.kol or 0)
	if p.siad then for q = -1, 1, 2 do g:m(q * 2.8, 2.6, 0, 2.8, 5.4, 4.4, c.n) g:m(q * 2.8, -.8, 0, 2.6, 2.6, 1.4, c.j) end
	elseif not p.bez then for q = -1, 1, 2 do local l = g:at(q * .24, .36, .5, 0, 1, p.sztyw and 26 or s * q * 32) l:m(0, .2, -2.6, 2.8, 3.4, 3.6, c.n) l:m(0, .2, -4.4, 2, 2.2, 2.4, c.n) l:m(0, -.6, -5, 2.6, 3.6, 1.4, c.j) end end
	local pz = p.siad and -40 or p.prze or 0 local b = g:at(0, .4, (p.siad and .26 or .52) + (p.bob or 0) * .1, 0, 1, pz)
	b:m(0, -3.6, -.4, 5.6, 10, 4.8, c.n) b:m(0, -7, -.4, 6.4, 4.8, 5.6, c.n) b:m(0, -7.4, -1, 4, 4, 1, c.jj) for i = 0, 2 do b:m(0, -1 - i * 2.4, 4.2, 6 - i * .2, .9, .5, c.j) end if p.luk then b:m(0, -3.6, 4, 4.4, 6, 2.4, c.n) for i = -2, 2 do b:m(0, -3.6 + i * 1.3, 6 - abs(i) * .4, 1, .8, 1.8, c.j) end end
	if not p.bez then for q = -1, 1, 2 do
		local a = q < 0 and (p.pp or -s * q * 32) or (p.pl or -s * q * 32) local l = b:at(q * .23, -.8, .12, 0, 1, a - pz, q < 0 and (p.pb or 0) or -(p.pb or 0)) l:m(0, 0, -3.4, 2.4, 2.6, 4.4, c.n) l:m(0, 0, -5.4, 2, 2, 2.6, c.n) l:m(0, -.5, -6.2, 2.9, 3.2, 1.7, c.j)
		if q < 0 and p.pp and p.paz or q > 0 and p.pl and p.paz then for i = -1, 1 do l:m(i * .9, -1.8, -7.6, .6, .6, 2, PAP) end end
	end end
	ogony(b, c, lw, pr, f, p.najez)
	kr(b, 0, -9, .8, 5.4, 4.4, ZL) b:m(0, -11.4, .8, 2, .8, 2, ZLC)
	-- głowa: im mniej żyć, tym większa względem ciała
	local h = b:at(0, -1, .44, p.glo or 0, 1 + mal * .42, (p.gl or 0) - pz, p.glb or 0)
	h:m(0, 0, 0, 7.4, 6, 5.6, c.n) h:m(0, 0, .8, 8.4, 5.4, 4, c.n) h:m(0, -3.2, .3, 3.8, 1, 2, c.jj) h:m(0, -3.8, 1.8, 1.1, .5, .8, c.u)
	for q = -1, 1, 2 do
		local u = h:at(q * .27, .02, .52, 0, 1, p.uszy and 30 or 0, q * (p.uszy and 50 or 12)) u:m(0, 0, 0, 2.9, 2, 2, c.n) u:m(0, 0, 1.8, 1.8, 1.5, 1.8, c.n) u:m(0, 0, 3.4, .9, .9, 1, c.n) u:m(0, -1.05, .3, 1.4, .4, 2.2, c.u) h:m(q * 4.8, -2.5, 1.2, 2, .3, .3, c.j) h:m(q * 4.8, -2.5, 2.2, 2, .3, .3, c.j)
		if zyc > 1 then local r = h:at(q * .13, -.06, .54, 0, 1, -14, q * 22) r:m(0, 0, 0, 1.4, 1.4, 1.2 + zyc * .16, c.r) r:m(0, 0, 1 + zyc * .16, .8, .8, .5 + zyc * .16, PAL.i0kosc) end
		local w, wy = 1.9 + mal * .5, p.me == 1 and 2.6 or 2 + mal * .9
		if p.me == 2 then for _, a in { 45, -45 } do h:at(q * .19, -.3, .34, 0, 1, 0, a):m(0, 0, -1.2, .7, .5, 2.4, c.o) end elseif p.me == 4 then h:m(q * 1.9, -3, 3, 2.2, .5, .6, c.o)
		elseif p.me == 3 then h:m(q * 2, -2.9, 1.6, 3.4, .6, 3.8, PAP) h:m(q * 2, -3.2, 1.7, 2.6, .5, 3.2, INK) h:m(q * 2 - .6, -3.5, 3.6, 1, .4, 1, PAP) h:m(q * 2 + .6, -3.5, 2.2, .7, .4, .7, PAP) else h:m(q * 1.9, -2.9, 2.3, w, .6, wy, c.o) h:m(q * 1.9, -3.2, 2.4, .7, .4, wy - .2, INK) if mal < .8 then h:at(q * .2, -.33, .46, 0, 1, 0, q * -24):m(0, 0, 0, 2.7, .5, .9, c.n) end end
	end
	if p.me == 1 then h:m(0, -3.5, -1.2, 3.2, .8, 2, INK) h:m(0, -3.8, -1, 1.8, .5, .9, c.u) for q = -1, 1, 2 do h:m(q * 1.1, -3.9, .1, .7, .4, 1, PAP) end elseif p.me == 2 then h:m(.6, -3.7, -.9, 1.5, .5, 1.6, c.u) elseif p.me ~= 3 then h:m(0, -3.8, .5, 2, .4, .4, INK) end
	return b, h
end
local function podziel(zyc, bok) if bok == 0 then return floor(zyc / 2), zyc - floor(zyc / 2) end local m = floor(zyc / 4) if bok < 0 then return m, zyc - m end return zyc - m, m end
M.podziel = podziel
-- bok: -1 = łapa bije po jego prawej (tam jest mniej ogonów), 1 = po lewej, 0 = ogony równo
function M.nine(rot, zyc, an, f, bok, duch)
	local o = R.model(rot, M.skala(zyc) * (duch and .62 or 1)) bok = bok or 0 local lw, pr = podziel(zyc, bok) local a = f / 8 * 2 * pi local p = {}
	if an == "stoi" then p = { bob = f % 2 * .3 } elseif an == "idzie" then p = { s = sin(a), bob = abs(cos(a)) * .6, gl = sin(a * 2) * 3 }
	elseif an == "zamach" then p = { pp = bok < 0 and -120 or nil, pl = bok > 0 and -120 or nil, pb = -40, paz = true, prze = -8, glb = bok * 10, me = 0, bob = .4 } elseif an == "bije" then p = { pp = bok < 0 and -66 or nil, pl = bok > 0 and -66 or nil, pb = f == 0 and -50 or 30, paz = true, prze = 10, obr = bok * (f == 0 and 14 or -14), me = 1 }
	elseif an == "siad" then p = { siad = true, bob = f % 2 * .3, glb = f == 2 and 12 or f == 3 and -12 or 0 } elseif an == "kaszle" then p = { siad = true, gl = f % 2 == 0 and -16 or 26, me = f % 2 == 0 and 0 or 1 }
	elseif an == "skok" then p = { sztyw = true, luk = true, najez = true, uszy = true, me = 3, pp = -28, pl = -28, prze = -4, bob = f * .4 } elseif an == "bochen" then p = { bez = true, z = -4.6 + f % 2 * .3, me = 4, gl = 6 }
	elseif an == "wir" then p = { obr = f * 90, bez = true, z = -2.5, me = 1, najez = true, prze = -6 } elseif an == "lezy" then p = { kol = 180, z = 9.6, me = 2, pp = 14, pl = -14, s = .5, gl = -20 }
	elseif an == "oglusz" then p = { siad = true, me = 2, glb = ({ 14, 0, -14, 0 })[f + 1], gl = 8 } elseif an == "oczy" then p = { siad = true, me = 3, bob = f % 2 * .4, glb = f % 4 < 2 and 8 or -8 } elseif an == "ryczy" then p = { prze = -14, gl = -10, me = 1, luk = true, najez = true, bob = f % 2 * .6, pp = -20, pl = -20 } end
	local b, h = postac(o, duch and DUCH or CIA, zyc, lw, pr, p, f)
	if an == "oglusz" then Na.gwiazdki(h, 10, 5, f, ZL) elseif an == "wir" then for i = 0, 7 do local k = i * pi / 4 + f * .6 o:m(cos(k) * 8, sin(k) * 8, 1 + i % 4 * 2.6, 2.6, 2.6, .9, i % 2 == 0 and CIA.j or PAP) end end
	return R.duszek(o, { prog = duch and .7 or .6 })
end
-- siedzi pośrodku areny i rozkłada n ogonów (scenka wejścia)
function M.rosnie(n) local o = R.model(45, M.skala(9)) postac(o, CIA, 9, floor(n / 2), n - floor(n / 2), { siad = true, me = n < 9 and 0 or 1, gl = n % 2 * -4 }, n) return R.duszek(o, { prog = .6 }) end
-- duch poprzedniego życia z aureolką; f = 0..3
function M.duch(zyc, f)
	local o = R.model(45, M.skala(zyc) * .6) local lw, pr = podziel(zyc, 0) local g = o:at(0, 0, .3 + sin(f * pi / 2) * .06) local _, h = postac(g, DUCH, zyc, lw, pr, { siad = true, me = f == 3 and 4 or 0, glb = ({ 0, 6, 0, -6 })[f + 1] }, f)
	for i = 0, 7 do local a = i * pi / 4 h:m(cos(a) * 3, sin(a) * 2.6, 10.4, 1.5, 1.4, .8, ZL) end return R.duszek(o, { prog = .7 })
end
-- pociski: kłak, wazon, skorupa, kłębek wełny, pazur, ogórek
function M.POC.i5klak(f) local o = R.model(45, 1.5) kula(o, 0, 0, 0, 8 + f % 2, CIA.j, CIA.n) for i = 0, 7 do local a = i * pi / 4 + f * .5 o:at(cos(a) * .36, sin(a) * .36, .3 + i % 3 * .16, i * 45, 1, 40):m(0, 0, 0, .7, .7, 3, i % 2 == 0 and CIA.jj or CIA.n) end for q = -1, 1, 2 do o:m(q * 1.6, -4.2, 4, 1.4, .5, 1.6, PAL.i5sli) o:m(q * 1.6, -4.5, 4.2, .6, .4, 1, INK) end return R.duszek(o, { prog = .5 }) end
function M.POC.i5wazon(f) local o = R.model(45, 1.4) local b = o:at(0, 0, .5, f * 20, 1, f * 45) kr(b, 0, 0, -5, 4, 1.2, PAL.i5tonc) kr(b, 0, 0, -4, 7, 5, PAP) kr(b, 0, 0, -2.4, 7.4, 1.4, PAL.i5ton) kr(b, 0, 0, 1, 4, 2, PAP) kr(b, 0, 0, 2.6, 5.6, 1, PAL.i5tonc) for i = -1, 1 do b:m(i * 1.4, 0, 3.4, .5, .5, 3.4, PAL.i5trac) kr(b, i * 1.8, 0, 6.4, 2.2, 1.4, i == 0 and PAL.i5roz or ZL) end return R.duszek(o, { prog = .5 }) end
function M.POC.i5skor(f) local o = R.model(45, 1.4) o:at(0, 0, .3, f * 45, 1, f * 50, 30):m(0, 0, -1, 3, .9, 2.8, f % 2 == 0 and PAP or PAL.i5ton) return R.duszek(o, { prog = .5 }) end
function M.POC.i5kleb(f) local o = R.model(45, 1.5) kula(o, 0, 0, 0, 7, PAL.i0law, PAL.i0lawc) for i = 0, 2 do local b = o:at(0, 0, .35, i * 60 + f * 20, 1, f * 30) b:m(0, 0, -.4, 7.4, .7, .8, PAL.i0lawj) end return R.duszek(o, { prog = .5 }) end
function M.POC.i5paz(f) local o = R.model(45, 1.5) local b = o:at(0, 0, .4, f * 45) for i = -1, 1 do b:m(i * 1.6, 0, 0, .9, 4 - abs(i), .8, PAP) b:m(i * 1.6, -2.4 + abs(i) * .5, 0, .6, 1.4, .6, ZL) end return R.duszek(o, { prog = .5 }) end
function M.POC.i5ogor(f) local o = R.model(45, 1.6) local b = o:at(0, 0, .16, 60, 1, 0, f % 2 * 8 - 4) for i = -2, 2 do kr(b:at(0, i * .2, 0, 0, 1, 90), 0, 0, 0, 2.6 - abs(i) * .3, 2.1, PAL.i5tra) b:m(0, i * 2, 1.2, .5, 1, .5, PAL.i5trac) end b:m(0, 5.4, -.2, .7, 1.2, .7, PAL.i5trac) return R.duszek(o, { prog = .5 }) end
return M
