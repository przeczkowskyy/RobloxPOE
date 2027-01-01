--!native
--!optimize 2
-- Piesek: PICKLE, pies z ulicy, którego Grimalkin prowadzi na złotej smyczy. W każdej strefie jest większy i bardziej podobny do Cerbera, ale to wciąż ten sam pies: łata na lewym oku, klapnięte uszy, złota blaszka i jęzor.
-- st: 0 prolog i koniec, 1 miasto, 2 las, 3 pustynia, 4 średniowiecze, 5 Aztekowie. Opis: Sejf/Gra/Historia.md
-- Tu jest też złota smycz (Great Yarn): Ps.obroza i Ps.reka mówią, gdzie się zaczyna i kończy, Ps.smyczk oddaje obrazek nici między nimi, a Ps.para rysuje maga z psem razem.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Ps = {}
local sin, cos, abs, pi, max, min, floor, ceil, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.ceil, math.sqrt
local INK, PAP, Z, ZC, CZ, BL = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.czer, PAL.blyskj
Ps.WIELK = { [0] = 1.15, 1.27, 1.5, 1.8, 2.35, 3 } -- wielkość na każdym stopniu (kot ma około 1.5, mag 1.85)
-- c futro, j jaśniejsze miejsca (pysk, pierś), u uszy, l łapy, g grzbiet, s siodło na plecach (nic = bez), t łata na oku, o oczy, og koniec ogona
-- ob ile obroży, kol jak długie ma kolce obroża, grz jak wysokie są kolce na grzbiecie; hg głowa, kl pierś, za zad, no grubość łap, dl o ile dłuższe łapy, sz szyja, py długość pyska
local WYG = {
	[0] = { c = PAL.pik0, j = PAL.krem, u = PAL.pik0c, l = PAL.krem, s = PAL.pik0c, t = PAL.pik0c, og = PAL.krem, ob = 1, kol = 0, grz = 0, hg = 1.06, kl = .84, za = .86, no = .9, dl = -.5, sz = .92, py = 0 },
	{ c = PAL.pik1, j = PAL.pik1c, u = PAL.pik1c, l = PAL.pik1c, s = PAL.pik0c, t = PAL.pik0c, o = PAL.pikop, og = PAL.pik1c, ob = 1, kol = 0, grz = 0, hg = 1.04, kl = .88, za = .9, no = .94, dl = -.3, sz = .94, py = 0 },
	{ c = PAL.pik2, j = PAL.pik2c, u = PAL.pik2c, l = PAL.pik2c, g = PAL.pik2c, t = PAL.pik0c, o = CZ, og = PAL.pik2c, ob = 2, kol = .7, grz = .8, hg = 1, kl = .96, za = .96, no = 1, dl = 0, sz = 1, py = .2 },
	{ c = PAL.czarnyp, j = PAL.czarny, u = PAL.mrokc, l = PAL.czarny, g = CZ, t = PAL.pik2, o = CZ, og = CZ, ob = 3, kol = 1.2, grz = 1.4, hg = 1, kl = 1, za = 1, no = 1, dl = 0, sz = 1, py = .2 },
	{ c = PAL.czarnyp, j = PAL.czarny, u = PAL.mrokc, l = PAL.czarny, g = CZ, t = PAL.pik2, o = CZ, og = CZ, ob = 3, kol = 1.3, grz = 3.6, hg = .95, kl = 1.16, za = 1.04, no = 1.16, dl = .8, sz = 1.1, py = .8, guz = true },
	{ c = PAL.pik5, j = PAL.pik5j, u = PAL.pik5c, l = PAL.pik5j, g = PAL.czerj, t = PAL.pik2, o = PAL.czerj, og = PAL.czerj, ob = 3, kol = 1.4, grz = 4, hg = .9, kl = 1.36, za = 1.14, no = 1.4, dl = 1.3, sz = 1.2, py = 1.1, glowy = true },
}
local function stopien(st) return max(0, min(5, floor(st or 3))) end
-- tułów i szyja: wspólne dla obrazka i dla miejsca, w którym zaczepia się smycz
local function szkielet(o, an, f, w)
	local v, za, si = f * pi / 2, an == "zapiera", an == "siedzi" or an == "wyje"
	local b = o:at(0, 0, (si and .2 or za and .3 or .42 + (an == "idzie" and abs(sin(v)) * .04 or 0)) + w.dl * (si and .05 or .1), 0, 1, si and -34 or za and 15 or an == "warczy" and 8 or 0)
	return b, b:at(0, -.4, .44 + (w.kl - 1) * .2, 0, w.sz, si and 20 or za and -30 or an == "warczy" and 26 or -14)
end
-- sam łeb; spi = zamknięte oczy (boczne głowy na stopniu 5)
local function leb(h, w, an, f, spi)
	local zly, C = not spi and (an == "warczy" or an == "zapiera"), w.c
	local py, wesoly = w.py, w.ob == 1 and not zly
	h:m(0, -1.6, -.8, 7.4, 6, 6.6, C) h:m(0, -5.4 - py * .5, -.6, 4.4 + py * .4, 3.4 + py, 3, w.j) h:m(0, -7.1 - py, 1.2, 1.8, .8, 1.3, INK) h:m(0, -1.6, 5.8, 4.6, 4, .6, w.s and C or w.ob > 2 and PAL.czarny or PAL.pik2j)
	if w.s then h:m(0, -3.9, .2, 1.3, 1.6, 6.3, w.ob == 1 and w.j ~= PAL.krem and C or PAL.krem) end -- jasna kreska przez czoło, tylko póki jest mały
	h:m(-2.3, -4.55, 1.6, 2.9, .5, 3.4, w.t)
	for q = -1, 1, 2 do
		if spi then h:m(q * 2, -4.9, 2.2, 2.6, .5, .8, PAL.buryb) h:m(q * 3.1, -4.9, 2.9, .7, .5, .7, PAL.buryb) h:m(q * .9, -4.9, 2.9, .7, .5, .7, PAL.buryb)
		elseif w.o then
			h:m(q * 2, -4.7, 2.4, 2, .5, 2, INK) h:m(q * 2, -5, 2.6, 1.3, .4, zly and .9 or 1.5, w.o) h:m(q * 1.8, -5.3, 2.8, .6, .3, .7, BL)
			if w.ob > 1 or zly then h:at(q * .2, -.49, .48, 0, 1, 0, q * (zly and 22 or -14)):m(0, 0, 0, 2.2, .5, .7, w.ob > 2 and CZ or w.u) end
		else h:m(q * 2, -4.8, 2, 1.9, .5, 2.5, INK) h:m(q * 1.7, -5.1, 3.5, .7, .3, .8, PAP) if zly then h:at(q * .2, -.5, .48, 0, 1, 0, q * 20):m(0, 0, 0, 2.2, .4, .6, w.u) end end
		local u = h:at(q * .34, -.12, .56, 0, 1, an == "zapiera" and 24 + f % 2 * 12 or 0, q * -20) u:m(q * .6, 0, -3.6, 1.6, 3, 4.4, w.u) u:m(q * .6, 0, -.2, 2, 2.6, 1.2, w.ob > 2 and PAL.czarny or w.u)
	end
	h:m(0, -5.4 - py * .5, -1.6, 3.8, 3 + py, 1.1, INK) if w.ob > 1 or zly then for i = -1, 1, 2 do h:m(i * 1.4, -6.9 - py, -1.3, .8, .5, 1.5, PAP) if zly then h:m(i * .5, -7 - py, -1, .5, .4, 1, PAP) end end end
	h:m(0, -5.2 - py * .5, an == "wyje" and not spi and -4 or zly and f % 2 == 0 and -3 or -2.4, 3.4, 2.6 + py, 1, w.j)
	if spi then h:m(-.8, -6.8 - py, -2.8, 1.4, .6, 1.6, PAL.roz) elseif an == "stoi" or an == "idzie" or wesoly and an == "siedzi" then h:m(.6, -7 - py, -2.6 - (wesoly and f % 2 * .4 or 0), 1.4, .6, 1.8, PAL.roz) end
end
-- rot 0 = pysk w stronę widza w lewo-dół. an: "stoi", "idzie", "zapiera" (ciągnięty, hamuje wszystkimi łapami), "warczy", "siedzi", "wyje"; f = klatka 0..3; bez = bez kawałka smyczy przy obroży; k = mnożnik wielkości; na(h) = co dołożyć na wielką głowę (kapelusz)
function Ps.rys(rot, an, f, st, bez, k, na)
	f = f % 4 st = stopien(st)
	local w = WYG[st] local o = R.model(rot, Ps.WIELK[st] * (k or 1))
	local C, J, v, za, si = w.c, w.j, f * pi / 2, an == "zapiera", an == "siedzi" or an == "wyje"
	local b, s = szkielet(o, an, f, w) local kl, zd = w.kl, w.za
	-- tułów: zad, pierś, jasna kamizelka, żebra, a na plecach siodło albo kolce
	b:m(0, 2.6, (1 - zd) * 2.5, 5.6 * zd, 5.6, 5 * zd, C) b:m(0, -2.2, -.3 + (1 - kl) * 3.4, 6.6 * kl, 5.6, 6 * kl, C) b:m(0, -4.6, .4 + (1 - kl) * 3, 5 * kl, 1.2, 4 * kl, J)
	local g1, g2 = -.3 + (1 - kl) * 3.4 + 6 * kl, (1 - zd) * 2.5 + 5 * zd
	if w.s then b:m(0, 1.6, g2 - 1.6, 5.6 * zd + .3, 4, 1.8, w.s) end
	if w.g then for i = 0, 3 do
		local y, z = -3.6 + i * 2.5, i < 2 and g1 or g2
		if w.grz < 2 then b:m(0, y, z, 1.2 + w.grz * .16, 1.4 + w.grz * .16, (1.5 - i * .2) * (.7 + w.grz * .21), w.g)
		else local h = w.grz * (1 - i * .14) b:m(0, y, z, 2, 2, h * .26, C) b:at(0, y * .1, (z + h * .2) * .1, 0, 1, -12):m(0, 0, 0, 1.3, 1.3, h * .46, w.g) b:at(0, y * .1, (z + h * .6) * .1, 0, 1, -18):m(0, .2, 0, .7, .7, h * .44, PAP) end
	end end
	if st > 2 then for q = -1, 1, 2 do for i = 0, 1 do b:m(q * 2.9 * zd, 1.4 + i * 1.8, 1.2, .4, .7, 2.8 * zd, J) end end end
	-- łapy
	local d, n = w.dl, w.no
	for q = -1, 1, 2 do for p = -1, 1, 2 do
		local krok = an == "idzie" and sin(v + (q * p > 0 and 0 or pi)) * 26 or za and (p < 0 and -34 or -22) or 0
		local x = q * .24 * (p < 0 and kl or zd)
		local l = p < 0 and o:at(x, si and -.26 or -.32, .46 + d * .1, 0, 1, krok) or o:at(x, si and .34 or .42, .44 + d * .1, 0, 1, si and -58 or krok)
		l:m(0, 0, -4.4 - d, 2.2 * n, 2.4 * n, 5 + d, C) l:m(0, -.6, -4.6 - d, 2.6 * n, 3.4 * n, 1.5 * (n + 1) / 2, w.l) if st > 1 then for i = -1, 1 do l:m(i * .8 * n, -.6 - 1.8 * n, -4.6 - d, .5 * n, .7, .7, PAP) end end
	end end
	-- ogonek: mały pies macha całym zadem, duży ledwo
	local og = b:at(0, .52, .36, sin(v) * (st < 2 and (an == "zapiera" and 12 or 42) or an == "stoi" and 24 or 8), 1, (an == "warczy" and 60 or si and 20 or 38) + (st < 2 and 14 or 0)) og:m(0, 1.6, 0, 1.4 * n, 3.6, 1.4 * n, C) og:m(0, 4, .1, 1 * n, 2, 1 * n, w.og)
	s:m(0, 1, -1.6, 4.2, 2.6, 4.4, C)
	-- obroże, jedna za drugą; na pierwszej blaszka w kształcie kości
	for i = 0, w.ob - 1 do s:m(0, -i * 1.2, i * .8 - 1, 5 - i * .3, 1.1, 5 - i * .3, i == 1 and Z or CZ) if w.kol > 0 then for q = -1, 1, 2 do s:m(q * 1.4, -i * 1.2 - .1, i * .8 + 3.6 - i * .3, .7, .7, w.kol, PAL.stalj) if w.kol > 1.2 then s:m(q * (2.7 - i * .15), -i * 1.2 - .1, i * .8 + 1, w.kol, .7, .7, PAL.stalj) end end end end
	local bz = s:at(0, -.3 - (kl - .84) * .5, -.3) bz:m(0, 0, 0, 1.3, .6, 1.7, Z) for q = -1, 1, 2 do bz:m(q * .8, 0, 1.1, .9, .6, .8, Z) bz:m(q * .8, 0, -.3, .9, .6, .8, Z) end
	-- boczne głowy: najpierw guzy, potem dwie małe, które jeszcze śpią
	if w.guz then for q = -1, 1, 2 do local z = b:at(q * .38, -.38, .34, q * 34, 1, 14, q * 12) z:m(0, 0, -1.8, 3.6, 3.6, 3.6, C) z:m(0, -.2, -1.2, 4.2, 3, 2.4, C) z:m(0, -.2, 1.8, 2.4, 2.4, .6, J) for e = -1, 1, 2 do z:m(e * 1.5, .2, 1.4, .9, 1.1, 1.3, w.u) end z:m(0, -2, -.6, 1.4, .5, 1, J) end
	elseif w.glowy then for q = -1, 1, 2 do
		local z = b:at(q * .5, -.4, .44, q * 46, 1, (si and 24 or an == "warczy" and -8 or an == "zapiera" and -14 or 0) + sin(v + q) * 1.5, q * 4) z:m(0, .6, -2.2, 3.8, 4.6, 4, C) z:m(0, -1.7, -2.1, 4.2, 1, 4.2, q < 0 and CZ or Z) for e = -1, 1, 2 do z:m(e * 1.2, -1.7, 2, .6, .6, .9, PAL.stalj) end
		leb(z:at(0, -.2, -.1, q * -10, .66, 15 + sin(v + q) * 3, q * 7), w, an, f, true)
	end end
	-- wielka głowa z klapniętymi uszami
	local h = s:at(0, -.5, .16, za and sin(v) * 14 or an == "warczy" and sin(v) * 4 or wesoly and 0 or 0, w.hg, an == "wyje" and -58 or si and 14 or an == "warczy" and -14 or 10) leb(h, w, an, f) if na then na(h) end
	-- kawałek złotej smyczy
	if not bez then for i = 0, za and 3 or 1 do s:m(0, -3 - i * (za and 1.9 or .4), za and 3.4 + i * .9 or -2.6 - i * 1.5, .9, za and 2 or .9, za and .9 or 1.6, (i + f) % 3 == 0 and BL or Z) end end
	return R.duszek(o, { prog = .7, hatch = true })
end

-- ---------- złota smycz ----------
-- gdzie jest kark psa, licząc od miejsca, w którym stoi: x, y, z w kaflach
function Ps.obroza(rot, an, f, st, k)
	st = stopien(st) local _, s = szkielet(R.model(rot, Ps.WIELK[st] * (k or 1)), an, f % 4, WYG[st]) local p = s:at(0, .02, .4).cf.Position return p.X, p.Y, p.Z
end
-- to samo dla lewej łapy maga (Pu.grimalkin); k = jego wielkość
function Ps.reka(rot, an, f, k)
	local v = f % 4 * pi / 2 local o = R.model(rot, k or 1.85)
	local b = o:at(0, 0, .02, 0, 1, an == "ciagnie" and 17 or an == "idzie" and 7 or an == "smieje" and -9 or 0)
	local p = b:at(-.4, -.02, 1.22, 8, 1, an == "mowi" and -86 + sin(v) * 24 or an == "czaruje" and -120 or an == "smieje" and -62 or an == "ciagnie" and 52 or -14 - sin(v) * 2, an == "mowi" and 24 or 8):at(0, 0, -.72).cf.Position
	return p.X, p.Y, p.Z
end
-- nić po kolejnych punktach { x, y, z }; f = klatka 0..3 (światło biegnie od pierwszego do ostatniego)
local function tor(l, f)
	local o = R.model(0, 1)
	for i = 1, #l - 1 do
		local p, q = l[i], l[i + 1] local a, b, c = q[1] - p[1], q[2] - p[2], q[3] - p[3] local h = sqrt(a * a + b * b) local d = sqrt(h * h + c * c)
		o:at(p[1], p[2], p[3], math.deg(math.atan2(-a, b)), 1, math.deg(math.atan2(c, h))):box(0, d / 2, -.07, .15, d + .06, .15, (i - f * 2) % 8 == 0 and PAP or (i - f * 2) % 8 == 1 and BL or Z)
		if i < #l - 1 and (i * 3 - f * 2) % 11 == 0 then o:box(q[1], q[2], q[3] - .2, .07, .07, .46, BL) o:box(q[1], q[2], q[3] - .01, .34, .07, .07, BL) end
	end
	return R.duszek(o, { prog = 9, hatch = false, cien = false })
end
-- nić prosta o długości (dx, dy), z wysokości z0 na z1, środkiem w (0, 0); luz = o ile zwisa
function Ps.nitka(dx, dy, z0, z1, luz, f)
	local n, l = max(3, ceil(sqrt(dx * dx + dy * dy + (z1 - z0) ^ 2) / .34)), {}
	for i = 0, n do local e = i / n l[i + 1] = { dx * (e - .5), dy * (e - .5), max(.07, z0 + (z1 - z0) * e - sin(e * pi) * luz) } end
	return tor(l, f)
end
-- puszczona luzem: z karku psa (a, b, c) spada na ziemię i leży zygzakiem w stronę widza
function Ps.luzna(a, b, c, f)
	local l = {}
	for i = 14, 1, -1 do local s = i * .32 local v = sin(s * 2.1) * .62 * min(1, s) table.insert(l, { a + .5 + s * .34 + v * .8, b - .9 - s * .72 + v * .6, .08 }) end
	for i = 5, 0, -1 do local e = i / 5 table.insert(l, { a + .5 * e, b - .9 * e, max(.08, c * (1 - e * e)) }) end
	return tor(l, f)
end
-- obrazek nici między dwoma punktami świata: klucz, miejsce (x, y, z), funkcja i jej dane. Kilka miejsc na kafel wystarcza, więc obrazków jest mało
function Ps.smyczk(x0, y0, z0, x1, y1, z1, luz, f)
	local function q(v) return floor(v * 5 + .5) / 5 end
	local a, b, c, d, l = q(x1 - x0), q(y1 - y0), q(z0), q(z1), q(luz or 0) f = floor(f) % 4
	return `nitka{a}/{b}/{c}/{d}/{l}/{f}`, (x0 + x1) / 2, (y0 + y1) / 2, 0, Ps.nitka, a, b, c, d, l, f
end
-- to samo dla nici puszczonej luzem; pies stoi w (x, y)
function Ps.luznak(x, y, rot, an, f, st, k, t)
	local a, b, c = Ps.obroza(rot, an, f, st, k) local function q(v) return floor(v * 5 + .5) / 5 end a, b, c, t = q(a), q(b), q(c), floor(t) % 4
	return `luzna{a}/{b}/{c}/{t}`, x, y, 0, Ps.luzna, a, b, c, t
end
-- Grimalkin i pies w jednej chwili sceny, razem ze smyczą. m = mag, p = pies: { x, y, z, rot, an, f, k } (pies ma też st); kogo nie ma, tego się nie rysuje. luz = zwis smyczy (false = bez smyczy)
-- daj(id, klucz, x, y, z, f, ...) pokazuje obrazek f(...) zapamiętany pod kluczem
function Ps.para(daj, m, p, luz, czas)
	local function kat(r) return floor(r / 22.5 + .5) % 16 * 22.5 end
	if m then local r, f = kat(m.rot), floor(m.f) % 4 daj("mag", `grim{m.an}{r}/{f}/{m.k or 0}`, m.x, m.y, m.z or 0, require(script.Parent.Pustynia).grimalkin, r, m.an, f, m.k) end
	if p then local r, f = kat(p.rot), floor(p.f) % 4 daj("pies", `pikl{p.st}{p.an}{r}/{f}/{p.k or 1}`, p.x, p.y, p.z or 0, Ps.rys, r, p.an, f, p.st, true, p.k) end
	if m and p and luz ~= false then
		local a, b, c = Ps.reka(kat(m.rot), m.an, floor(m.f), m.k) local d, e, h = Ps.obroza(kat(p.rot), p.an, floor(p.f), p.st, p.k)
		daj("smycz", Ps.smyczk(m.x + a, m.y + b, c + (m.z or 0), p.x + d, p.y + e, h + (p.z or 0), luz or .6, (czas or 0) * 8))
	end
end
-- zerwany koniec, który jeszcze chwilę świeci
function Ps.strzep(f) local o = R.model(45 + f * 40, 1) for i = 0, 2 do o:at(0, 0, .2 + i * .16, i * 50, 1, 0, 40 - i * 46):box(0, 0, 0, .4, .14, .14, (i + f) % 3 == 0 and PAP or (i + f) % 3 == 1 and BL or Z) end return R.duszek(o, { prog = 9, cien = false }) end
return Ps
