--!native
--!optimize 2
-- Jak wygląda CERBERUS (0,1 klocka, przód patrzy na -y). Trzy głowy, każda ma swoją obrożę, uszy i charakter: SPIKE z lewej strony ekranu, DROOLER w środku, OLD GROWL z prawej. Walka: Pie5b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Na = require(script.Parent.Pie4n)
local M = { SK = 2.3 }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZLC, kr, kula = PAL.tusz, PAL.papier, PAL.i5zlo, PAL.i5zloc, Na.kr, Na.kula
local F, FC, FJ, FB, CZ, CZC, CZJ, ISK = PAL.i5psi, PAL.i5psic, PAL.i5psij, PAL.i5psib, PAL.i0law, PAL.i0lawc, PAL.i0lawj, PAL.i0iskr
local SL, SLJ, SLC, FI, FIC, FIJ, LA, LAJ, LAC, ROZ, ROZC = PAL.i5sli, PAL.i5slij, PAL.i5slic, PAL.i5fio, PAL.i5fioc, PAL.i5fioj, PAL.i5lan, PAL.i5lanj, PAL.i5lanc or PAL.i5murc, PAL.i5roz, PAL.i5rozc
local DU, DUJ, SZA, SZAJ = PAL.i0dusz, PAL.i0duszj, PAL.i5plac, PAL.i5pla
M.OB = { { CZ, CZC, ISK }, { SL, SLC, SLJ }, { FI, FIC, FIJ } } -- obroże: czerwona, zielona, fioletowa

-- oko: st = 0 otwarte, 1 przymknięte, 2 śpi, 3 zakręcone; k = barwa tęczówki, zx = w którą stronę patrzy
local function oko(h, q, x, y, z, w, wy, k, st, zx)
	if st == 3 then for _, a in { 45, -45 } do h:at(x * .1, y * .1 - .03, z * .1 + wy * .05, 0, 1, 0, a):m(0, 0, -1.5, .9, .5, 3, INK) end return end
	if st == 2 then h:m(x, y - .2, z + .4, w + .6, .5, .8, INK) h:m(x + q * w * .4, y - .2, z + .9, .8, .5, .8, INK) return end
	local v = st == 1 and wy * .5 or wy h:m(x, y, z, w, .5, v, k) h:m(x + (zx or 0), y - .3, z + .1, w * .42, .4, v * .8, INK) h:m(x + (zx or 0) - w * .24, y - .5, z + v * .55, .6, .3, .6, PAP) if st == 1 then h:m(x, y - .2, z + v, w + .5, .8, .9, FC) end
end
-- głowa: kto = 1 SPIKE, 2 DROOLER, 3 OLD GROWL; p.st = oczy, p.pa = o ile stopni otwarta paszcza, p.je = język: 0 schowany, 1 wisi z boku (śpi), 2 na wierzchu; f = klatka
local function leb(h, kto, p, f)
	local st, pa, je = p.st or 0, p.pa or 0, p.je
	-- czaszka
	h:m(0, 0, -.4, 9, 7.4, 7.6, F) h:m(0, .2, .8, 10, 6.8, 5.2, F) h:m(0, .8, 6.8, 5, 4.6, 1, FC)
	local d = h:at(0, -.26, .02, 0, 1, pa) -- żuchwa
	if kto == 1 then
		-- buldog: szeroka szczęka, kły sterczą z dołu do góry, brwi zjechały na nos
		d:m(0, -2.8, -2.6, 8.6, 6, 2.8, FJ) d:m(0, -3, .1, 7, 5, .5, CZC) for q = -1, 1, 2 do d:m(q * 3.2, -5.4, 0, 1.5, 1.3, 3, PAP) d:m(q * 1.2, -5.5, 0, .9, .8, 1.3, PAP) end
		if je == 2 then local t = d:at(.2, -.56, .04, 0, 1, 0, 18) t:m(0, -.4, 0, 3.4, 3.6, 1, ROZ) t:m(0, -2, -4.6, 3.4, 1, 5.2, ROZ) t:m(0, -2, -5.6, 2.2, 1, 1.4, ROZ) t:m(0, -2.6, -4, .6, .3, 4.2, ROZC) end
		h:m(0, -5, .2, 8, 4.4, 3.6, FJ) h:m(0, -7.3, 2, 3, 1, 1.8, INK) h:m(0, -7.1, .4, .8, .6, 1.8, FC) for q = -1, 1, 2 do h:m(q * 3.4, -6.9, .6, .5, .5, .5, FC) h:m(q * 2.4, -7, 1.4, .5, .5, .5, FC) end
		for q = -1, 1, 2 do
			local u = h:at(q * .36, .08, .66, 0, 1, 6, q * 16) u:m(0, 0, 0, 2.8, 2, 2.4, F) u:m(0, 0, 2.2, 1.8, 1.6, 2.2, F) u:m(0, 0, 4.2, .9, 1, 1.4, FC) u:m(0, -1.1, .4, 1.4, .4, 2.6, CZ)
			oko(h, q, q * 2.5, -3.6, 3.8, 2.6, 1.9, ISK, st) if st < 2 then h:at(q * .27, -.37, .56, 0, 1, 0, q * -26):m(0, 0, 0, 4, 1.2, 1.5, FC) end
		end
		h:at(.36, -.38, .2, 0, 1, 0, 34):m(0, 0, 0, .7, .4, 3.4, FB) -- blizna
		if pa > 14 then for q = -1, 1, 2 do h:m(q * 3, -6.6, -.6, 1.1, 1, 1.3, PAP) end end
	elseif kto == 2 then
		-- długi pysk, obwisłe policzki, uszy jak ścierki, każde oko patrzy gdzie indziej
		d:m(0, -3.4, -1.8, 5, 8, 1.8, FB) d:m(0, -3.4, -.1, 4, 6.8, .5, ROZC)
		h:m(0, -6, -.2, 5.4, 6.4, 3.8, FB) h:m(0, -9, 2.2, 3.2, 1.6, 2, INK) h:m(-.8, -9.9, 3.4, .8, .3, .6, PAP) for q = -1, 1, 2 do h:m(q * 2.9, -5.6, -2.2, 1.7, 5, 4.4, FB) h:m(q * 1.4, -9.1, .5, .4, .4, .4, FC) end
		for q = -1, 1, 2 do
			local u = h:at(q * .47, .08, .6, 0, 1, p.uszy and -40 or 0, q * (p.uszy and -70 or -12)) u:m(q * .4, 0, -1, 2.6, 3.8, 1.8, FC) u:m(q * .7, 0, -6.6, 2, 4.4, 6, FC) u:m(q * .9, 0, -9.2, 1.7, 3.4, 3, FC) u:m(q * 1.4, -.2, -6.4, .8, 3, 4.6, FJ)
			oko(h, q, q * 2.4, -3.6, q < 0 and 3.8 or 4.2, q < 0 and 3.6 or 3, q < 0 and 3.8 or 3.2, PAP, st, q < 0 and -.7 or .5)
		end
		h:m(0, .4, 7.6, 1.6, 1.6, 2.2, F) h:m(.9, .4, 8.8, 1.2, 1.2, 1.8, FJ)
		if je ~= 0 then -- język zawsze mu się nie mieści
			local t = d:at(je == 1 and .22 or .06, -.6, .02, 0, 1, je == 1 and 0 or -10 - (f % 2) * 6, je == 1 and 24 or 0) t:m(0, -.6, -.2, 3.2, 3, 1, ROZ) t:m(0, -1.8, -5.4, 3.2, 1, 6, ROZ) t:m(0, -1.8, -7, 2.4, 1, 2, ROZ) t:m(0, -2.4, -4.8, .6, .3, 5, ROZC) t:m(-.8, -1.8, -8.4 - f % 2 * 1.2, 1, 1, 1.6, SL)
		end
		h:m(3.2, -7, -3.8 - f % 2, 1, 1, 2.6 + f % 2, SL) h:m(3.2, -7, -5 - f % 2 * 1.4, 1.5, 1.5, 1.5, SLJ)
	else
		-- siwy pysk, krzaczaste brwi, bródka i naderwane ucho
		d:m(0, -3, -2, 5.6, 6.6, 2, SZA) d:m(0, -3, -.1, 4.4, 5.4, .5, FIC) d:m(0, -4.8, -4.8, 3.4, 2, 3.2, PAP) d:m(.3, -4.9, -6.4, 1.8, 1.4, 2, SZAJ) if je == 2 or je == 1 then d:m(je == 1 and 1.6 or 0, -5.6, je == 1 and -2.4 or .3, 2.2, je == 1 and 1 or 4, je == 1 and 3 or .8, ROZ) end
		h:m(0, -5, 0, 6, 5.4, 3.6, SZA) h:m(0, -6.2, 1, 7, 2.6, 1.8, SZAJ) h:m(0, -7.8, 2.2, 2.8, 1, 1.7, INK) for q = -1, 1, 2 do h:m(q * 2.6, -7.2, -.8, 2.2, 1.2, 2.2, PAP) for i = 0, 1 do h:m(q * (5 + i * .4), -5, .6 + i * 1.3, 2.6, .4, .4, SZAJ) end end
		for q = -1, 1, 2 do
			local u = h:at(q * .4, .08, .64, 0, 1, 0, q * (q > 0 and 58 or 24)) u:m(0, 0, 0, 3, 2.2, 2.6, F) u:m(0, 0, 2.4, 2, 1.8, 2.4, F) if q < 0 then u:m(0, 0, 4.6, 1, 1, 1.4, FC) end u:m(0, -1.2, .4, 1.5, .4, 3, FIC)
			oko(h, q, q * 2.4, -3.6, 3.6, 2.6, 2.2, p.zar and DUJ or DU, st) local e = p.zly and -18 or 16 local b = h:at(q * .27, -.4, .6 - (st == 1 and .06 or 0), 0, 1, 0, q * e) b:m(0, 0, 0, 4.4, 1.6, 1.5, PAP) b:m(q * 1.9, -.2, -1, 1.2, 1.2, 1.6, SZAJ) b:m(q * .4, -.8, -.6, 1, .5, 1, SZAJ)
		end
		h:m(0, 1.4, 7, 6, 3, .9, SZA) for i = -1, 1 do h:m(i * 1.6, -3.9, 6.4 - abs(i) * .3, 1, .4, .5, FC) end
	end
	-- zęby na górze
	if pa > 8 then for q = -1, 1, 2 do h:m(q * 1.9, kto == 2 and -8.4 or -6.4, -1.4, 1, .9, 1.6, PAP) end end
end
-- p: bob, z, prze (przód w dół +, w górę -), obr, s = krok, siad, plask (brzuchem na ziemi, łapy na boki), kop = przednie łapy kopią (faza), og = ogon (+ wesoły), gl = { głowa1, głowa2, głowa3 }: np = szyja w przód/w dół, sk = w bok, ob = obrót głowy, pr = pochylenie głowy, dl = wydłużenie szyi, i pola z leb()
local function postac(o, p, f)
	local s = p.s or 0
	local g = o:at(0, 0, (p.z or 0) * .1, p.obr or 0, 1, p.lez or 0, p.kol or 0)
	local pr = p.siad and -34 or p.prze or 0
	local b = g:at(0, .3, (p.plask and .52 or p.siad and .82 or 1.18) + (p.bob or 0) * .1, 0, 1, pr)
	-- tułów
	b:m(0, 1, -3.4, 9.6, 13, 7.8, F) b:m(0, -5.2, -4.4, 12.4, 7.4, 9.8, F) b:m(0, -5.4, -3, 13.2, 6, 6.6, F) b:m(0, 6.6, -3, 9, 4, 6.6, F) b:m(0, -8.8, -4, 8.4, 1, 7.4, FB) b:m(0, -4.8, -5, 8, 6.8, 1, FB) b:m(0, 1, -3.9, 6.6, 10, .8, FB)
	for q = -1, 1, 2 do for i = 0, 2 do b:m(q * 4.8, -.4 + i * 2.2, -1.6, .6, 1, 4.6, FC) end b:m(q * 6.3, -5.6, -.4, .7, 3.6, 3.6, FJ) end
	for i = 0, 5 do b:m(0, -6 + i * 2.5, i < 2 and 5.2 or 4.2, 3 - i * .2, 1.6, 2.2 - i * .24, FC) b:m(0, -6 + i * 2.5, i < 2 and 7 or 6 - i * .2, 1.4, 1, 1, i % 2 == 0 and CZ or FC) end
	-- łapy
	for q = -1, 1, 2 do
		local t if p.plask then t = b:at(q * .42, .6, -.1, q * -40, 1, 0, q * -76) elseif p.siad then t = nil else t = g:at(q * .4, .84, 1.12 + (p.bob or 0) * .05, 0, 1, s * q * 30) end
		if t then t:m(0, 0, -5, 4.4, 5.6, 6.4, F) t:m(0, .6, -8.4, 3.2, 3.4, 4.6, F) t:m(0, -.4, -11.2, 4.6, 6, 2.6, FJ) for i = -1, 1 do t:m(i * 1.5, -3.6, -11.2, .9, 1, 1.3, PAP) end
		else g:m(q * 4.4, 5.4, 0, 4.6, 8.4, 6.6, F) g:m(q * 4.8, -.2, 0, 4.4, 5, 2.4, FJ) for i = -1, 1 do g:m(q * 4.8 + i * 1.4, -3, 0, .9, 1, 1.2, PAP) end end
		local a = p.plask and -70 or p.kop and sin(p.kop + (q > 0 and pi or 0)) * 46 - 14 or p.lap and q == p.lapq and p.lap or -s * q * 30 local l = b:at(q * .5, -.6, -.06, p.plask and q * 34 or 0, 1, a - (p.plask and 0 or pr), p.plask and q * -30 or 0) l:m(0, 0, -5.6, 4.8, 5.4, 6.6, F) l:m(0, .2, -9, 3.6, 3.8, 4.4, F) l:m(0, -.8, -11.6, 5.2, 6.4, 2.8, FJ) l:m(0, .2, -7.4, 4, 4.2, .9, LA) for i = -1, 1 do l:m(i * 1.6, -4.2, -11.6, 1, 1.2, 1.5, PAP) end
	end
	-- ogon: przy każdej szczęśliwej głowie macha
	local wag = sin(f * (p.og and pi / 2 or .8)) * (p.og and 34 or 9) local e = b:at(0, .84, .2, wag * .4, 1, p.siad and 74 or p.og and -8 or 34) for i = 0, 3 do e = e:at(0, 0, i == 0 and 0 or .26, 0, 1, i == 0 and 0 or -14, wag * .5) e:m(0, 0, 0, 2.6 - i * .4, 2.6 - i * .4, 3, i % 2 == 0 and F or FC) end e:m(0, 0, 2.6, 2.6, 1, 1.4, CZ) e:m(0, 0, 3.8, 1.4, .9, 1.4, CZ)
	-- trzy szyje i trzy głowy
	local gl = {}
	for _, kto in { 2, 1, 3 } do
		local q, c, t = kto - 2, M.OB[kto], p.gl and p.gl[kto] or {}
		local np = (kto == 2 and 14 or 44) + (t.np or 0) local n = b:at(q * .46, kto == 2 and -.5 or -.62, kto == 2 and .44 or .26, q * 46 + (t.sk or 0), 1, np - pr) local dl = (kto == 2 and 9 or 7) + (t.dl or 0)
		n:m(0, 0, -1, 5.8, 5.4, dl + 1.6, F) n:m(0, 1.6, 0, 3, 3, dl, FC)
		kr(n, 0, -.1, dl * .42, 7.6, 2.4, c[1]) for i = 0, 7 do local a = i * pi / 4 + .39 n:m(cos(a) * 3.8, sin(a) * 3.8 - .1, dl * .42 + .6, 1.1, 1.1, 1.1, kto == 1 and PAP or c[3]) end
		if kto == 2 then n:m(0, -4.4, dl * .42 - 1, 2.4, 1.6, 2.2, ZL) n:m(0, -5, dl * .42 - .8, .7, .6, .9, INK) elseif kto == 3 then n:m(0, -4.2, dl * .42 - .6, 2.6, .9, 2.6, ZL) n:m(0, -4.7, dl * .42 + .1, 1.2, .4, 1.2, FIJ) end
		local h = n:at(0, -.12, dl * .1, (t.ob or 0) - q * 34, kto == 2 and .94 or .9, (t.pr or 0) - np, t.rl or 0) leb(h, kto, t, f) gl[kto] = h
	end
	return b, gl, g
end
-- co robią głowy, które akurat nie walczą
local function reszta(et, f, p)
	local w = {}
	w[1] = et > 1 and { st = 2, je = 2, pa = 18, np = 40 + (f % 2) * 3, pr = 6, ob = 18, rl = -8 } or { st = 0, zly = true, np = 4 }
	w[2] = et > 2 and { st = 2, je = 1, pa = 12, np = 66 + (f % 2) * 3, dl = -1, pr = 4, rl = 16 } or et == 2 and { st = 0, je = 2, pa = 12 } or { st = 0, je = 2, pa = 8, ob = -18, rl = 10 }
	w[3] = et == 3 and { st = 0, zly = true, zar = true } or { st = 1, np = 10, pr = 6 + (f % 2) * 2, ob = 10 }
	-- głowa, która rządzi, wyciąga szyję wyżej
	local d1 = et == 3 and { np = -12, sk = -20, dl = 3 } or et == 1 and { np = -4, sk = -4, dl = 1.4 } or { np = 0, sk = 0, dl = .6 }
	for i, t in p or {} do for k, v in t do w[i][k] = v end if i == et then for k, v in d1 do w[i][k] = (t[k] or 0) + v end end end
	return w
end
-- et = która głowa rządzi (1, 2, 3; 4 = wszystkie śpią); an = poza, f = klatka
function M.pies(rot, et, an, f)
	local o = R.model(rot, M.SK) local a = f / 8 * 2 * pi local p = {} local g = {} local e = min(et, 3)
	if an == "stoi" then p = { bob = ({ 0, .3, .5, .3 })[f + 1], og = et == 2 } g[e] = { np = ({ 0, 1, 2, 1 })[f + 1] }
	elseif an == "idzie" then p = { s = sin(a), bob = abs(cos(a)) * 1, prze = sin(a * 2) * 3, og = et == 2 } g[e] = { np = sin(a * 2) * 5, uszy = et == 2 and f % 4 < 2 }
	elseif an == "klap" then -- 0 cofa głowę, 1 rzuca się, 2 zatrzasnął
		p = f == 0 and { prze = -12, bob = -.6, lap = -30, lapq = 1 } or f == 1 and { prze = 12, bob = -1, s = .7 } or { prze = 8, bob = -.6, s = .5 } g[e] = f == 0 and { np = -44, pa = 30, pr = -14 } or f == 1 and { np = 34, dl = 5, pa = 44, pr = -26 } or { np = 30, dl = 4, pa = 2, pr = -4 }
	elseif an == "trzep" then p = { prze = -4, s = .4, bob = f % 2 * .6 } g[e] = { np = 4, dl = 1, pa = 22, ob = ({ -46, 10, 46, -10 })[f + 1], rl = ({ 24, 0, -24, 0 })[f + 1] }
	elseif an == "zieje" then p = { prze = 5, bob = -.6, s = .35 } g[e] = { np = 20, dl = 2, pa = 46 + f * 6, pr = -24, zar = true, uszy = true }
	elseif an == "nadyma" then p = { prze = -8 } g[e] = { np = -26, pa = 6 + f * 6, pr = -20, uszy = false }
	elseif an == "tup" then p = { prze = -6, bob = .4, lap = -70, lapq = f == 0 and -1 or 1 } g[e] = { np = -6, pa = 18 }
	elseif an == "kopie" then p = { prze = 22, bob = -1.6, kop = f * pi / 2, og = true } g[e] = { np = 26, pr = 16, pa = 10 }
	elseif an == "siad" then p = { siad = true, og = et == 2 or et == 4, bob = f % 2 * .2 }
	elseif an == "wyje" then p = { siad = true, bob = f % 2 * .3 } g[e] = { np = -34, dl = 2.4, pr = -64, pa = 26 + f % 2 * 8, st = 2, zar = true }
	elseif an == "szczek" then p = f == 0 and { prze = -8, bob = .4 } or { prze = 6, bob = -.6, s = .3 } g[e] = f == 0 and { np = -20, pa = 6, pr = 2, zar = true } or { np = 22, dl = 2.6, pa = 48, pr = -22, zar = true }
	elseif an == "lize" then p = { prze = 4, bob = -.4, s = .3, og = true } g[e] = f == 0 and { np = -30, pa = 26, pr = 2, je = 0 } or { np = 26, dl = 2.4, pa = 40, pr = -18, je = 0, uszy = true }
	elseif an == "smigla" then p = { bob = f % 2 * .8, s = f % 2 == 0 and .3 or -.3, og = true } g[e] = { np = -8, pa = 40, pr = -16, je = 0, uszy = true, ob = f * 90 % 60 - 30 }
	elseif an == "slizg" then p = { plask = true, obr = f * 90, og = true } g[e] = { np = 14, pa = 30, uszy = true, pr = -14 }
	elseif an == "oglusz" then p = { plask = true } g[e] = { np = 26, st = 3, pa = 18, je = 2, rl = ({ -14, 0, 14, 0 })[f + 1], pr = ({ 6, 12, 6, 0 })[f + 1] }
	elseif an == "ryczy" then p = { prze = -10, bob = f * .8, s = .3 } g[e] = { np = 4, dl = 2, pa = 44 + f * 6, pr = -34, zar = true, uszy = true }
	elseif an == "chrapie" then p = { siad = true, bob = f % 2 * .4 } g[e] = { np = 4, zly = false, st = 1 }
	elseif an == "ziewa" then p = { bob = .4 } g[e] = { np = -14, pa = 40, pr = -30, st = 2, je = 2 }
	elseif an == "spi" then p = { plask = true, bob = f % 2 * .5 } for i = 1, 3 do g[i] = { st = 2, np = i == 2 and 74 or 44, dl = i == 2 and 0 or -2, pr = 2, je = i == 2 and 1 or 2, pa = 12, rl = (i - 2) * 20 } end end
	if et >= 4 and an ~= "spi" then g[3] = { st = 2, je = 1, pa = 10, np = 40, pr = 6, rl = 20 } end
	p.gl = reszta(e, f, g)
	local b, gl, gg = postac(o, p, f)
	if an == "zieje" and e == 1 or an == "trzep" or an == "ryczy" and e == 1 then Na.plomyk(gl[1], 0, -8.4, -1.4, .8, f) elseif an == "oglusz" then Na.gwiazdki(gl[e], 12, 6, f, ZL) end
	return R.duszek(o, { prog = .7 })
end
return M
