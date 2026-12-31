--!native
--!optimize 2
-- Tła okna mapy: nocne miasto, nocny las i pustynia po zachodzie słońca, po których idzie szlak. Każde rysuje się raz do pamięci (Mapa.luau), a potem ruszają się na nim tylko drobiazgi: świetliki, ognisko, gwiazdy.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local floor, max, min, abs, sin, cos, pi, sqrt = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi, math.sqrt
local ru32, wu32 = buffer.readu32, buffer.writeu32
local Tm = {}
local c = O.c
local INK, PAP = R.INK, R.PAP
local MROK, MROKC = R.hx(PAL.mrok), R.hx(PAL.mrokc)
local ZIE = R.mix(MROKC, R.hx(PAL.drzewo7), .3) -- noc w lesie
local function mie(a, b, t) return R.u32(R.mix(R.hx(a), R.hx(b), t)) end

-- ---------- przygaszanie ----------
-- światła (okna, latarnie, księżyc) zostają jasne, reszta tonie w barwie nocy; t = jak mocno
local JAS = {}
for _, h in { PAL.swiatlo, PAL.blyskj, PAL.zloto } do local f = R.farba(h) for i = 1, 3 do JAS[f[i]] = true end end
local function noc(s, barwa, t)
	local n = s.w * s.h
	local b, zam = buffer.create(n * 4), {}
	for i = 0, n - 1 do
		local p = ru32(s.col, i * 4)
		if p ~= 0 then
			local q = zam[p]
			if not q then
				local k = { bit32.band(p, 255), bit32.extract(p, 8, 8), bit32.extract(p, 16, 8) }
				q = p == INK and R.u32(R.mix(k, barwa, t * .35)) or R.u32(R.mix(k, barwa, JAS[p] and t * .22 or t))
				zam[p] = q
			end
			wu32(b, i * 4, q)
		end
	end
	return { col = b, w = s.w, h = s.h, ox = s.ox, oy = s.oy }
end
local SUR, GOT = {}, {} -- surowe obrazki i ich przygaszone wersje
local STP = 5 -- ile stopni przygaszenia od horyzontu do dołu
local MA = 1 -- skala domów i drzew: na telefonie są mniejsze
local function obr(klucz, f, barwa, e)
	local st = math.clamp(floor(e * STP), 0, STP - 1)
	klucz ..= MA
	local k = klucz .. st
	if not GOT[k] then
		if not SUR[klucz] then SUR[klucz] = f() end
		GOT[k] = noc(SUR[klucz], barwa, .64 - .28 * st / (STP - 1))
	end
	return GOT[k]
end
local function wal(o, x, y, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z, q[1] * r, q[2] * r, h, k) end end
local function mo(k, f, prog) return function() local o = R.model(0, k * MA) f(o) return R.duszek(o, { prog = (prog or .5) * MA, cien = false }) end end

-- ---------- wspólne kawałki ----------
local function romb(X, Y, rx, ry, k) for r = -floor(ry), floor(ry) do local s = floor(rx * (1 - abs(r) / (ry + .5))) O.pkt(X - s, Y + r, 2 * s + 1, 1, k) end end
local function elipsa(X, Y, rx, ry, k, co) -- co = 1 pełna, 2 co drugi piksel, 4 co czwarty
	for r = -floor(ry), floor(ry) do
		local s = floor(rx * sqrt(max(0, 1 - (r / ry) ^ 2)))
		if not co or co == 1 then O.pkt(X - s, Y + r, 2 * s + 1, 1, k)
		elseif co == 2 or r % 2 == 0 then for x = X - s, X + s do if (x + (co == 2 and r + Y or (r // 2 + Y // 2) * 2)) % co == 0 then O.pkt(x, Y + r, 1, 1, k) end end end
	end
end
-- droga: spłaszczone koła wzdłuż punktów; d = poszarpanie brzegu
local function wstega(pts, r, k, d)
	for i = 1, #pts do
		local p = pts[i]
		local q = r + (d and (sin(i * .31) + sin(i * .13 + 2)) * d or 0)
		local ry = floor(q * .62)
		for y = -ry, ry do local s = floor(q * sqrt(1 - (y / (ry + .6)) ^ 2)) O.pkt(floor(p[1]) - s, floor(p[2]) + y, 2 * s + 1, 1, k) end
	end
end
local function przejscie(w, y0, y1, k) -- pionowe przejście barw rastrem
	for y = y0, y1 - 1 do
		local e = min(#k - 1.001, (y - y0) / (y1 - y0) * (#k - 1))
		local i, u = floor(e) + 1, e % 1
		O.pkt(0, y, w, 1, k[i])
		if u > .35 then local co = u > .7 and 2 or 4 for x = (y % 2) * co // 2, w - 1, co do O.pkt(x, y, 1, 1, k[i + 1]) end end
	end
end
-- księżyc z kocimi uszami, w poświacie z kropek
local function ksiezyc(mx, my, r, k, kk)
	elipsa(mx, my, r * 2.3, r * 2.3, kk, 4) elipsa(mx, my, r * 1.6, r * 1.6, kk, 2)
	for q = -1, 1, 2 do for i = 0, r do local v = i // 2 O.pkt(mx + q * floor(r * .58) - v // 2, my - floor(r * 1.45) + i, max(2, v), 1, k) end end
	for y = -r, r do local s = floor(sqrt(r * r - y * y)) O.pkt(mx - s, my + y, 2 * s, 1, k) if y > -r // 2 then O.pkt(mx + s - (y + r // 2) // 3, my + y, (y + r // 2) // 3, 1, c(PAL.swiatlo)) end end
	for _, q in { { -.4, .1, .22 }, { .15, -.35, .16 }, { .1, .45, .18 } } do elipsa(mx + floor(q[1] * r), my + floor(q[2] * r), r * q[3], r * q[3], c(PAL.swiatlo)) end
end
-- ciemniejsze brzegi: ukośne kreski jak w starej rycinie
local function brzegi(w, h, k)
	for y = 0, h - 1 do for x = 0, w - 1 do
		local b = min(x, w - 1 - x, (h - 1 - y) * 1.2)
		if b < 34 then local p = b < 8 and 2 or b < 18 and 3 or 6 if (x + y) % p == 0 then O.pkt(x, y, 1, 1, k) end elseif x % 97 == 0 then continue end
		if b >= 34 and x < w - 34 then break end
	end
	for x = max(34, w - 34), w - 1 do local b = w - 1 - x local p = b < 8 and 2 or b < 18 and 3 or 6 if (x + y) % p == 0 then O.pkt(x, y, 1, 1, k) end end end
end
-- czy w prostokącie nie ma drogi (l = listy punktów)
local function pusto(l, x0, y0, x1, y1)
	for _, pts in l do for i = 1, #pts, 2 do local p = pts[i] if p[1] > x0 and p[1] < x1 and p[2] > y0 and p[2] < y1 then return false end end end
	return true
end

-- ---------- miasto ----------
local MUR = { PAL.cegla, PAL.tynk, PAL.ceglac, PAL.beton, PAL.tynkc, PAL.kosz }
-- pi_ = ile pięter, w = odmiana
local function dom(pi_, w)
	return mo(.5, function(o)
		local g = Random.new(w * 17 + pi_)
		local k, h = MUR[(w * 5 + pi_) % #MUR + 1], pi_ * 1.8 + .9
		o:box(0, 0, 0, 5, 5, h, k)
		o:box(0, 0, h, 5.4, 5.4, .4, PAL.gzyms) o:box(0, 0, h + .4, 4.5, 4.5, .06, PAL.asfalt)
		for p = 0, pi_ - 1 do for i = -1, 1 do
			local z = .7 + p * 1.8
			if p == 0 and i == 0 then o:box(0, -2.5, 0, 1.1, .2, 1.7, PAL.skrzynia)
			elseif p == 0 and w % 2 == 0 then o:box(i * 1.5, -2.5, .5, 1.2, .2, 1.2, PAL.swiatlo)
			else o:box(i * 1.5, -2.5, z, .85, .2, 1.1, g:NextNumber() < .38 and PAL.swiatlo or PAL.szyba) end
			o:box(2.5, i * 1.5, z, .2, .85, 1.1, g:NextNumber() < .3 and PAL.swiatlo or PAL.szyba)
		end end
		if w % 2 == 0 then o:box(0, -3, 1.8, 4.8, 1, .4, w % 4 == 0 and PAL.guzik or PAL.czerc) end
		local d = (w + pi_) % 5
		if d == 0 then -- zbiornik na wodę
			for x = -1, 1, 2 do for y = -1, 1, 2 do o:box(x * .7, y * .7 + .4, h + .4, .2, .2, 1.4, PAL.latarnia) end end wal(o, 0, .4, h + 1.8, 2.3, 1.8, PAL.skrzynia) wal(o, 0, .4, h + 3.6, 1.6, .5, PAL.wieko)
		elseif d == 1 then o:box(-1, 1, h + .4, 1.8, 1.4, 1, PAL.szaryj) o:box(1.2, -.8, h + .4, 1.2, 1.2, .8, PAL.skala)
		elseif d == 2 then o:box(-1.4, 1.4, h + .4, 1, 1, 1.8, PAL.ceglac) o:box(-1.4, 1.4, h + 2.2, 1.2, 1.2, .3, PAL.gzyms) o:box(1, 0, h + .4, 2, 1.6, .4, PAL.swiatlo)
		elseif d == 3 then for q = -1, 1 do o:box(q * 1.3, 1, h + .4, 1, 1.8, .9, q == 0 and PAL.drzewo3 or PAL.drzewo5) end
		elseif pi_ > 2 then -- świecący szyld z kocią głową
			o:box(0, -1.9, h + .4, 3.8, .3, .5, PAL.latarnia) o:box(0, -1.9, h + .9, 3.6, .4, 2.9, PAL.mapa)
			o:box(0, -2.12, h + 1.3, 2, .1, 1.5, PAL.swiatlo) for i = -1, 1, 2 do o:box(i * .7, -2.12, h + 2.8, .6, .1, .6, PAL.swiatlo) o:box(i * .5, -2.2, h + 2, .35, .1, .4, PAL.tusz) end
		else o:box(.6, .8, h + .4, .15, .15, 3, PAL.latarnia) o:box(.6, .8, h + 3.4, .35, .35, .35, PAL.czer) o:box(-1.2, -.6, h + .4, 1.6, 1.6, .7, PAL.szaryj) end
	end, .45)
end
local MIA = {}
for p = 1, 5 do MIA[p] = {} for w = 1, 4 do MIA[p][w] = dom(p, w) end end
local SKWER = mo(.5, function(o) o:box(0, 0, 0, 5, 5, .25, PAL.trawac) for _, q in { { -1.2, 1.3, 1 }, { 1.4, .6, .8 }, { -.8, -1.4, .7 } } do o:box(q[1], q[2], .2, .4, .4, 1.2, PAL.pien) wal(o, q[1], q[2], 1.2, 2.5 * q[3], 1.1, PAL.drzewo5) wal(o, q[1], q[2], 2.3, 1.7 * q[3], .9, PAL.drzewo3) end o:box(1.4, -1.6, .2, 1.7, .5, .5, PAL.wieko) end)
local PARKING = mo(.5, function(o) o:box(0, 0, 0, 5, 5, .15, PAL.asfaltc) for i = -1, 1 do o:box(i * 1.6 + .8, 0, .15, .1, 4.4, .04, PAL.papier) end for _, q in { { -1.6, .9, PAL.czerc }, { 1.6, -.7, PAL.niebc } } do o:box(q[1], q[2], .3, 1.1, 2.2, .6, q[3]) o:box(q[1], q[2] + .1, .9, .95, 1.2, .45, PAL.szybaj) end end)
local LAMPA = mo(.5, function(o) o:box(0, 0, 0, .7, .7, .4, PAL.latarnia) o:box(0, 0, 0, .28, .28, 4.4, PAL.latarnia) o:box(.35, -.35, 4.3, 1, 1, .55, PAL.swiatlo) o:box(.35, -.35, 4.85, 1.2, 1.2, .25, PAL.latarnia) end)
local function autko(k, pion) return mo(.5, function(o) local a = o:at(0, 0, 0, pion and 90 or 0) a:box(0, 0, .25, 2.4, 1.2, .65, k) a:box(-.1, 0, .9, 1.3, 1.05, .5, PAL.szybaj) a:box(1.2, -.35, .45, .1, .3, .25, PAL.blyskj) a:box(1.2, .35, .45, .1, .3, .25, PAL.blyskj) end) end
local AUTA = { autko(PAL.czerc, false), autko(PAL.lakier, false), autko(PAL.niebc, true), autko(PAL.papier, true) }

local function miasto(w, h, q)
	local g = Random.new(12)
	local hz = q.hz
	przejscie(w, 0, hz + 30, { c(PAL.mapac), c(PAL.mapa), c(PAL.mapaj), c(PAL.fioletc) })
	for _ = 1, w * hz // 900 do local x, y = g:NextInteger(0, w), g:NextInteger(0, hz) O.pkt(x, y, g:NextNumber() < .3 and 2 or 1, g:NextNumber() < .3 and 2 or 1, g:NextNumber() < .4 and PAP or c(PAL.fioletj)) end
	ksiezyc(q.mx, q.my, q.mr, c(PAL.blyskj), c(PAL.fioletj))
	-- dalekie wieżowce, dwa rzędy
	for rz = 0, 1 do
		local x = -6
		local k, kj, sw = mie(PAL.mrok, PAL.fioletc, .5 - rz * .28), mie(PAL.mrok, PAL.fioletc, .68 - rz * .28), mie(PAL.fioletc, PAL.swiatlo, .4 + rz * .25)
		while x < w do
			local s, v = g:NextInteger(18, 44), g:NextInteger(14, 44) - rz * 12
			local y = hz + 8 - v
			O.pkt(x, y, s, v + 40, k) O.pkt(x, y, s, 2, kj) O.pkt(x, y, 2, v + 40, kj)
			if g:NextNumber() < .3 then O.pkt(x + s // 2, y - 10, 1, 10, k) O.pkt(x + s // 2 - 1, y - 11, 3, 2, c(PAL.czer)) end
			for yy = y + 6, hz + 20, 7 do for xx = x + 5, x + s - 5, 6 do if g:NextNumber() < .3 then O.pkt(xx, yy, 2, 3, sw) end end end
			x += s
		end
	end
	-- ulice i kwartały w tym samym rzucie co gra
	local jez, slab, slabj, kres = mie(PAL.asfaltc, PAL.mrokc, .62), mie(PAL.chodnikc, PAL.mrok, .66), mie(PAL.chodnik, PAL.mrok, .5), mie(PAL.krem, PAL.mrok, .5)
	O.pkt(0, hz + 14, w, h - hz - 14, jez)
	local SX, SY = 54 * MA, 32.4 * MA
	local l = {}
	local n = floor(h / SY) + 2
	for d = 0, 2 * n do for a = -1, floor(w / SX) + 1 do
		if (a + d) % 2 == 0 then
			local X, Y = floor(a * SX), floor(hz + 26 * MA + d * SY)
			if Y < h + 110 then table.insert(l, { X, Y, a, d }) end
		end
	end end
	for _, e in l do
		local X, Y = e[1], e[2]
		local rx = floor(43 * MA)
		romb(X, Y, rx + 2, rx * .6 + 1, INK) romb(X, Y, rx, rx * .6, slab)
		for i = 0, rx - 1 do O.pkt(X - rx + i, Y - floor(i * .6), 1, 1, slabj) O.pkt(X + rx - i, Y - floor(i * .6), 1, 1, slabj) end
		-- przerywana linia na jezdniach po obu stronach kwartału
		for t = -3, 3 do if t % 2 == 0 then for i = 0, 5 do local v = (t * 7 + i) * MA O.pkt(floor(X + SX / 2 + v), floor(Y + SY / 2 - v * .6), 1, 1, kres) O.pkt(floor(X - SX / 2 + v), floor(Y + SY / 2 + v * .6), 1, 1, kres) end end end
	end
	-- główna ulica, którą prowadzi szlak
	for _, p in q.drogi do wstega(p, 21, INK) end
	for _, p in q.drogi do wstega(p, 19, slabj) end
	for _, p in q.drogi do wstega(p, 15, INK) end
	for _, p in q.drogi do wstega(p, 14, mie(PAL.asfalt, PAL.mrok, .42)) end
	-- domy od najdalszych; tam, gdzie zasłoniłyby szlak albo księżyc, stają niższe albo skwer
	local lini = { q.kmx } for _, p in q.drogi do table.insert(lini, p) end
	for _, e in l do
		local X, Y = e[1], e[2]
		local u = math.clamp((Y - hz) / (h - hz), 0, 1)
		local w_ = g:NextInteger(1, 4)
		local chce = g:NextInteger(2, 5)
		if u > .8 then chce = min(chce, 3) end
		if e[4] < 3 then chce = min(chce, e[4] + 1) end -- przy horyzoncie niskie, żeby było widać niebo
		local s = nil
		for p = chce, 1, -1 do
			local z = obr(`d{p}{w_}`, MIA[p][w_], MROK, u)
			if pusto(lini, X + z.ox - 8, Y + z.oy + 14, X + z.ox + z.w + 8, Y + z.oy + z.h + 10) then s = z break end
		end
		if not s then
			for _, r in { { "skw", SKWER }, { "par", PARKING } } do local z = obr(r[1], r[2], MROK, u) if (X + Y) % 2 == 0 or r[1] == "par" then if pusto(q.drogi, X - 46 * MA, Y - 24 * MA, X + 46 * MA, Y + 28 * MA) then s = z break end end end
		end
		if s then O.plat(s, X + s.ox, Y + s.oy) end
		-- auta i latarnie na skrzyżowaniach
		if g:NextNumber() < .3 and pusto(q.drogi, X + 6, Y - 6, X + 50, Y + 38) then local i = g:NextInteger(1, 2) local z = obr("au" .. i + 2, AUTA[i + 2], MROK, u) O.plat(z, X + SX / 2 + z.ox, Y + SY / 2 + z.oy) end
		if g:NextNumber() < .3 and pusto(q.drogi, X - 50, Y - 6, X - 6, Y + 38) then local i = g:NextInteger(1, 2) local z = obr("au" .. i, AUTA[i], MROK, u) O.plat(z, X - SX / 2 + z.ox, Y + SY / 2 + z.oy) end
	end
	-- latarnie wzdłuż szlaku ze światłem na jezdni
	for _, p in q.drogi do
		for i = 14, #p - 8, 30 do
			local X, Y = floor(p[i][1]), floor(p[i][2])
			elipsa(X, Y + 2, 26, 12, c(PAL.swiatlo), 4)
			local s = obr("lam", LAMPA, MROK, .99)
			O.plat(s, X - 14 + s.ox, Y - 12 + s.oy)
		end
	end
end

-- ---------- las ----------
local function lisc(k1, k2, k3) return function(o) o:box(0, 0, 0, .8, .8, 1.8, PAL.pien) wal(o, 0, 0, 1.5, 3.6, 1.2, k1) wal(o, .1, 0, 2.7, 4, 1.3, k2) wal(o, 0, .1, 4, 3.2, 1, k2) wal(o, -.1, .1, 5, 1.9, .7, k3) end end
local function swierk(k1, k2) return function(o) o:box(0, 0, 0, .7, .7, 1.2, PAL.pien) for i = 0, 5 do wal(o, 0, 0, 1 + i * 1.05, 3.7 - i * .6, 1.05, i % 2 == 0 and k1 or k2) end end end
local LASY = {
	mo(.62, lisc(PAL.drzewo5, PAL.drzewo3, PAL.drzewo1)), mo(.62, lisc(PAL.drzewo7, PAL.drzewo8, PAL.drzewo6)), mo(.62, lisc(PAL.drzewo8, PAL.drzewo4, PAL.drzewo2)),
	mo(.62, swierk(PAL.drzewo7, PAL.drzewo5)), mo(.62, swierk(PAL.drzewo8, PAL.drzewo6)), mo(.8, swierk(PAL.drzewo7, PAL.drzewo8)), mo(.76, lisc(PAL.drzewo7, PAL.drzewo5, PAL.drzewo4)),
}
local DROB = {
	mo(.62, function(o) wal(o, 0, 0, 0, 1.9, .9, PAL.drzewo5) wal(o, .2, 0, .9, 1.2, .6, PAL.drzewo3) end), -- krzak
	mo(.62, function(o) o:box(0, 0, 0, 1.6, 1.3, .9, PAL.skala) o:box(.2, .1, .9, 1, .8, .4, PAL.skalaj) o:box(-1.1, -.4, 0, .8, .7, .5, PAL.skala) end), -- głaz
	mo(.62, function(o) for _, q in { { 0, 0, 1 }, { 1, -.4, .7 } } do o:box(q[1], q[2], 0, .4, .4, .8 * q[3], PAL.krem) wal(o, q[1], q[2], .8 * q[3], 1.3 * q[3], .5, PAL.czerj) end end), -- grzyby
	mo(.62, function(o) wal(o, 0, 0, 0, 1.5, .9, PAL.pien) wal(o, 0, 0, .9, 1.2, .08, PAL.karton) end), -- pieniek
	mo(.62, function(o) for i = 0, 4 do o:box(cos(i * 1.3) * .8, sin(i * 1.3) * .8, 0, .16, .16, .8, PAL.drzewo2) o:box(cos(i * 1.3) * .8, sin(i * 1.3) * .8, .8, .4, .4, .3, i % 2 == 0 and PAL.papier or PAL.fioletj) end end), -- kwiaty
}
local OGN = {}
-- ognisko: f = klatka płomienia 0..3
function Tm.ognisko(f, ma)
	local kl = f + ma * 100
	if not OGN[kl] then
		local o = R.model(20, .8 * ma)
		for i = 0, 7 do local a = i * pi / 4 o:box(cos(a) * 1.3, sin(a) * 1.3, 0, .7, .7, .45, i % 2 == 0 and PAL.skala or PAL.skalaj) end
		for i = 0, 2 do local p = o:at(0, 0, .2, i * 60) p:box(0, 0, 0, 2, .35, .35, PAL.skrzynia) end
		local w = ({ 0, .25, .1, -.2 })[f + 1]
		o:box(0, 0, .5, 1.1, 1.1, .8, PAL.ogien) o:box(w * .5, 0, 1.3, .8, .8, .7 + f % 2 * .3, PAL.zloto) o:box(w, 0, 2 + f % 2 * .3, .4, .4, .5, PAL.blyskj)
		OGN[kl] = R.duszek(o, { prog = .5 * ma, cien = false })
	end
	return OGN[kl]
end
local LAWKA = mo(.8, function(o) o:box(0, 0, 0, 2.6, .8, .7, PAL.skrzynia) o:box(1.3, 0, .1, .1, .6, .5, PAL.karton) end)

local function las(w, h, q)
	local g = Random.new(5)
	local hz = q.hz
	przejscie(w, 0, hz + 24, { c(PAL.mapac), c(PAL.mapa), mie(PAL.mapaj, PAL.guzik, .25), mie(PAL.guzik, PAL.mapaj, .3), mie(PAL.oslonac, PAL.zielj, .3) })
	for _ = 1, w * hz // 900 do local x, y = g:NextInteger(0, w), g:NextInteger(0, floor(hz * .8)) O.pkt(x, y, g:NextNumber() < .3 and 2 or 1, g:NextNumber() < .3 and 2 or 1, g:NextNumber() < .4 and PAP or c(PAL.zimnoj)) end
	ksiezyc(q.mx, q.my, q.mr, c(PAL.blyskj), c(PAL.zielj))
	-- trzy rzędy dalekich świerków, coraz ciemniejsze
	for rz = 0, 2 do
		local k = mie(PAL.guzik, PAL.mrokc, .3 + rz * .22)
		local x = -8
		while x < w + 8 do
			local v = g:NextInteger(16, 38) - rz * 5
			local y = hz + rz * 7
			for i = 0, v do local s = floor((i % 9) * .55 + i * .24) O.pkt(x - s, y - v + i, 2 * s + 1, 1, k) end
			O.pkt(x - 12, y, 26, 14, k)
			x += g:NextInteger(7, 14)
		end
	end
	-- runo: plamy ciemniejszej i jaśniejszej trawy rastrem
	local z1, z2, z3 = mie(PAL.drzewo5, PAL.mrokc, .56), mie(PAL.drzewo5, PAL.mrokc, .42), mie(PAL.drzewo2, PAL.mrokc, .34)
	for y = hz + 10, h - 1 do
		O.pkt(0, y, w, 1, z1)
		for x = y % 2, w - 1, 2 do
			local f = sin(x * .021 + 1) + sin(y * .043 + x * .009) + sin((x - y) * .017 + 2)
			if f > .9 then O.pkt(x, y, f > 1.6 and 2 or 1, 1, z2) end
		end
	end
	for _ = 1, w * h // 420 do local x, y = g:NextInteger(0, w), g:NextInteger(hz + 16, h) O.pkt(x, y - 2, 1, 3, z3) O.pkt(x + 2, y - 1, 1, 2, z3) end
	-- polany pod wyspami
	for _, p in q.plac do for e = 0, 1 do
		local rx, ry = p[3] + 26 - e * 8, p[4] + 20 - e * 7
		for r = max(-ry, hz + 26 - p[2]) // 1, ry do local s = floor(rx * sqrt(max(0, 1 - (r / ry) ^ 2))) if e == 0 then O.pkt(floor(p[1]) - s, floor(p[2] + r), 2 * s + 1, 1, z2) else for x = floor(p[1]) - s, floor(p[1]) + s do if (x + floor(p[2] + r)) % 2 == 0 then O.pkt(x, floor(p[2] + r), 1, 1, z3) end end end end
	end end
	-- strumyk przecina las z góry na dół
	local str = {}
	for i = 0, 220 do local u = i / 220 str[i + 1] = { q.sx + (q.sx1 - q.sx) * u + (sin(u * 9) * 18 + sin(u * 19) * 6) * MA, hz + 12 + (h - hz) * u } end
	wstega(str, 19 * MA, INK) wstega(str, 17 * MA, mie(PAL.zimnoj, PAL.mrokc, .45)) wstega(str, 14.5 * MA, mie(PAL.woda, PAL.mrokc, .3))
	for i = 6, #str, 9 do local p = str[i] local v = g:NextInteger(-7, 3) O.pkt(floor(p[1]) + v, floor(p[2]), g:NextInteger(4, 9), 1, mie(PAL.zimnoj, PAL.mrokc, .2)) end
	-- leśna ścieżka
	for _, p in q.drogi do wstega(p, 17, INK, 1.4) end
	for _, p in q.drogi do wstega(p, 15, mie(PAL.piasekc, PAL.mrokc, .42), 1.4) end
	for _, p in q.drogi do wstega(p, 11, mie(PAL.piasek, PAL.mrokc, .4), 1.4) end
	-- kładka w miejscu, gdzie ścieżka przechodzi przez strumyk
	for _, p in q.drogi do
		local lep, li = 1e9, 0
		for i = 6, #p - 6 do for j = 1, #str, 3 do local d = (p[i][1] - str[j][1]) ^ 2 + ((p[i][2] - str[j][2]) * 1.6) ^ 2 if d < lep then lep, li = d, i end end end
		if lep < 160 then
			local X, Y, ax, ay = p[li][1], p[li][2], p[li + 5][1] - p[li - 5][1], p[li + 5][2] - p[li - 5][2]
			local dl = max(1, sqrt(ax * ax + ay * ay)) ax /= dl ay /= dl
			for faza = 1, 2 do for t = -26, 26 do for s = -13, 13 do
				local x, y = floor(X + ax * t - ay * s * 1), floor(Y + ay * t + ax * s * .62)
				if faza == 1 then O.pkt(x - 1, y - 1, 3, 4, INK) else O.pkt(x, y, 1, 1, (t + 26) % 7 == 0 and INK or abs(s) > 11 and mie(PAL.karton, PAL.mrokc, .3) or (t + 26) // 7 % 2 == 0 and mie(PAL.wieko, PAL.mrokc, .32) or mie(PAL.skrzynia, PAL.mrokc, .25)) end
			end end end
		end
	end
	local lini = { str, q.kmx } for _, p in q.drogi do table.insert(lini, p) end
	-- drzewa od najdalszych
	local l = {}
	for y = hz + 14, h + 46, floor(17 * MA) do for x = -10 + (y // floor(17 * MA) % 2) * 17, w + 20, floor(33 * MA) do table.insert(l, { x + g:NextInteger(-9, 9), y + g:NextInteger(-6, 6), g:NextNumber(), g:NextInteger(1, #LASY), g:NextInteger(1, #DROB) }) end end
	table.sort(l, function(a, b) return a[2] < b[2] end)
	for _, e in l do
		local X, Y = e[1], e[2]
		local u = math.clamp((Y - hz) / (h - hz), 0, 1)
		local ok = true
		for _, p in q.plac do if ((X - p[1]) / (p[3] + 22)) ^ 2 + ((Y - p[2]) / (p[4] + 18)) ^ 2 < 1 then ok = false break end end
		if ok and q.og and (X - q.og[1]) ^ 2 + ((Y - q.og[2]) * 1.5) ^ 2 < 1500 then ok = false end
		if ok then
			local nr = Y < hz + 50 and (e[4] - 1) % 5 + 1 or e[4] -- największe drzewa nie stoją przy horyzoncie
			local s = e[3] < .86 and obr("dr" .. nr, LASY[nr], ZIE, u) or nil
			if s and not pusto(lini, X + s.ox - 5, Y + s.oy + 6, X + s.ox + s.w + 5, Y + s.oy + s.h + 12) then s = nil end
			if not s and pusto(lini, X - 20, Y - 14, X + 20, Y + 14) then s = obr("db" .. e[5], DROB[e[5]], ZIE, min(.99, u + .3)) end
			if s then O.plat(s, X + s.ox, Y + s.oy) end
		end
	end
	if q.og then
		local X, Y = q.og[1], q.og[2]
		elipsa(X, Y, 40 * MA, 20 * MA, z3) elipsa(X, Y, 32 * MA, 16 * MA, c(PAL.zloto), 4) elipsa(X, Y, 20 * MA, 10 * MA, c(PAL.zloto), 2)
		for _, e in { { floor(-26 * MA), -4 }, { floor(24 * MA), 6 } } do local s = obr("law", LAWKA, ZIE, .99) O.plat(s, X + e[1] + s.ox, Y + e[2] + s.oy) end
	end
end

-- ---------- pustynia ----------
local PUS = R.mix(MROK, R.hx(PAL.pterakc), .3) -- noc na piachu: cieplejsza niż w mieście
local function palma(kr) return function(o)
	for i = 0, 5 do o:box(kr * i * i * .07, 0, i * 1.05, .75 - i * .05, .75 - i * .05, 1.1, i % 2 == 0 and PAL.pien or PAL.skrzynia) end
	local x = kr * 1.9
	for i = 0, 5 do local a = o:at(x, 0, 6.2, i * 60 + 15) a:box(1, 0, .35, 1.6, .7, .3, PAL.drzewo3) a:box(2.2, 0, .1, 1.3, .6, .3, PAL.drzewo5) a:box(3, 0, -.5, .7, .45, .5, PAL.drzewo7) end
	wal(o, x, 0, 6.4, 1.1, .5, PAL.drzewo2) o:box(x + .4, -.5, 5.9, .5, .5, .5, PAL.pien)
end end
local function kaktus(w) return function(o)
	o:box(0, 0, 0, 1.1, 1.1, 4 + w, PAL.drzewo5) o:box(-.2, -.56, .3, .18, .1, 3.4 + w, PAL.drzewo2) o:box(.25, -.56, .3, .18, .1, 3.4 + w, PAL.drzewo2)
	o:box(1.1, 0, 1.6, 1.3, .8, .8, PAL.drzewo5) o:box(1.5, 0, 2.3, .8, .8, 1.3, PAL.drzewo5) if w > 0 then o:box(-1.1, 0, 2.4, 1.3, .8, .8, PAL.drzewo5) o:box(-1.5, 0, 3.1, .8, .8, 1.2, PAL.drzewo5) end
	o:box(0, 0, 4 + w, .6, .6, .4, PAL.czerj)
end end
local PIASKI = {
	mo(.62, palma(1)), mo(.62, palma(-1)), mo(.62, kaktus(0)), mo(.62, kaktus(1)),
	mo(.62, function(o) o:box(0, 0, 0, 3.6, 2.8, 1.8, PAL.pskala) o:box(.3, .2, 1.8, 2.6, 2, 1.2, PAL.pskalaj) o:box(.1, .3, 3, 1.5, 1.3, .8, PAL.pskala) o:box(-2, -.8, 0, 1.2, 1.1, .8, PAL.pskalac) end), -- skałki
	mo(.62, function(o) o:box(0, 0, 0, 2.4, 2.4, .6, PAL.pskalac) for i = 0, 3 do o:box(0, 0, .6 + i * 1.2, 1.7, 1.7, 1.1, i % 2 == 0 and PAL.pskalaj or PAL.pskala) end o:box(.3, 0, 5.4, 1.1, 1.6, .5, PAL.pskala) o:box(2.4, -1, 0, 1.3, 1.3, .9, PAL.pskala) end), -- ułamana kolumna
	mo(.62, function(o) o:box(0, 0, 0, 2.4, 2.4, .7, PAL.pskalac) for i = 0, 4 do o:box(0, 0, .7 + i * 1.4, 1.6 - i * .15, 1.6 - i * .15, 1.4, PAL.pskala) end o:box(0, 0, 7.7, .8, .8, .7, PAL.zloto) for i = 0, 2 do o:box(0, -.75 + i * .06, 1.6 + i * 1.6, .6, .12, .6, PAL.pskalac) end end), -- obelisk
}
local PDROB = {
	mo(.62, function(o) for i = 0, 5 do local a = o:at(0, 0, 0, i * 60) a:box(.6, 0, 0, .9, .15, .6, PAL.ksucha) a:box(1, 0, .5, .3, .15, .6, PAL.ksucha) end end), -- suchy krzak
	mo(.62, function(o) o:box(0, 0, 0, 1.5, 1.2, .8, PAL.pskala) o:box(-.9, -.5, 0, .7, .7, .5, PAL.pskalaj) end), -- kamień
	mo(.62, function(o) for i = -1, 1 do for q = -1, 1, 2 do o:box(i * 1.1, q * .9, 0, .3, .3, 1.5, PAL.p1kosc) o:box(i * 1.1, q * .55, 1.4, .3, .6, .3, PAL.p1kosc) end end o:box(0, 0, 1.6, 3.4, .35, .3, PAL.p1koscc) end), -- żebra
	mo(.62, function(o) wal(o, 0, 0, 0, 1.3, .9, PAL.pterak) wal(o, 0, 0, .9, .8, .4, PAL.pterakj) wal(o, 0, 0, 1.3, 1, .25, PAL.pterakc) end), -- dzban
	mo(.62, function(o) for i = 0, 3 do o:box(cos(i * 1.6) * .5, sin(i * 1.6) * .5, 0, .2, .2, 1 + i % 2 * .5, PAL.drzewo2) end end), -- kępka trawy
}

-- piramida: bok w świetle i bok w cieniu, warstwy co kilka pikseli
local function piramida(x, y, v, ks, kc, kl)
	for i = 0, v do
		local s = floor(i * 1.25)
		O.pkt(x - s, y - v + i, s + floor(s * .3) + 1, 1, i % 5 == 4 and kl or ks) O.pkt(x + floor(s * .3), y - v + i, s - floor(s * .3) + 1, 1, kc)
	end
end
local function pustynia(w, h, q)
	local g = Random.new(9)
	local hz = q.hz
	przejscie(w, 0, hz + 22, { c(PAL.mapac), c(PAL.mapa), mie(PAL.mapaj, PAL.pterakc, .35), mie(PAL.pterak, PAL.mapaj, .35), mie(PAL.pterakj, PAL.ppiasekj, .25) })
	for _ = 1, w * hz // 800 do local x, y = g:NextInteger(0, w), g:NextInteger(0, floor(hz * .75)) O.pkt(x, y, g:NextNumber() < .3 and 2 or 1, g:NextNumber() < .3 and 2 or 1, g:NextNumber() < .5 and PAP or c(PAL.ppiasekj)) end
	ksiezyc(q.mx, q.my, q.mr, c(PAL.blyskj), c(PAL.pterakj))
	-- piramidy na horyzoncie, za nimi dalekie wydmy
	local dal = mie(PAL.pterak, PAL.mrok, .5)
	for x = 0, w - 1 do local v = floor(8 + sin(x * .017 + 1) * 6 + sin(x * .043) * 3) O.pkt(x, hz + 6 - v, 1, v + 30, dal) end
	for _, e in { { .13, 1, 0 }, { .22, .62, 2 }, { .87, 1.1, 0 }, { .78, .55, 2 }, { .47, .7, 1 } } do
		piramida(floor(w * e[1]), hz + 12, floor(hz * .52 * e[2]), mie(PAL.pskala, PAL.mrok, .3 + e[3] * .1), mie(PAL.pskalac, PAL.mrok, .55 + e[3] * .06), mie(PAL.pskalac, PAL.mrok, .36 + e[3] * .1))
	end
	-- wydmy od horyzontu do dołu: jasny stok, ostry grzbiet i cień po drugiej stronie
	local nr = 0
	local Y = hz + 14
	while Y < h + 40 do
		local u = math.clamp((Y - hz) / (h - hz), 0, 1)
		local ks, kg, kc, kf = mie(PAL.ppiasek, PAL.mrok, .44 - u * .2), mie(PAL.ppiasekj, PAL.mrok, .22 - u * .14), mie(PAL.p1cien, PAL.mrok, .66 - u * .2), mie(PAL.ppiasekc, PAL.mrok, .5 - u * .18)
		local dl, am = (120 + u * 190) * MA, (9 + u * 17) * MA
		local f0 = g:NextInteger(0, floor(dl))
		local kr = floor((20 + u * 34) * MA)
		for x = 0, w - 1 do
			local e = ((x + f0 + sin(x * .011 + nr) * 22) % dl) / dl
			-- grzbiet narasta łagodnie, a spada stromo
			local v = e < .68 and (1 - cos(e / .68 * pi)) / 2 or (1 + cos((e - .68) / .32 * pi)) / 2
			local y = floor(Y - v * am)
			O.pkt(x, y, 1, kr + am + 24, ks)
			O.pkt(x, y, 1, e < .72 and 2 or 1, e < .72 and kg or kc)
			if e >= .68 then
				local d = floor((1 - abs(e - .8) / .2) * am * 1.15)
				if d > 0 then O.pkt(x, y + 1, 1, d, kc) for i = 0, 5 do if (x + y + i) % 2 == 0 then O.pkt(x, y + d + i, 1, 1, kc) end end end
			end
			-- zmarszczki od wiatru
			for r = 1, 3 do local yy = y + floor(am * .5) + r * floor(7 * MA) + floor(sin(x * .06 + r * 2 + nr) * 2) if e < .6 and sin(x * .023 + r * 1.7 + nr * 2) > .25 then O.pkt(x, yy, 1, 1, kf) end end
		end
		Y += kr nr += 1
	end
	-- ubite place pod wyspami
	local z2, z3 = mie(PAL.ppiasekj, PAL.mrok, .3), mie(PAL.ppiasekj, PAL.mrok, .2)
	for _, p in q.plac do for e = 0, 1 do
		local rx, ry = p[3] + 24 - e * 8, p[4] + 18 - e * 7
		for r = max(-ry, hz + 30 - p[2]) // 1, ry do local s = floor(rx * sqrt(max(0, 1 - (r / ry) ^ 2))) if e == 0 then O.pkt(floor(p[1]) - s, floor(p[2] + r), 2 * s + 1, 1, z2) else for x = floor(p[1]) - s, floor(p[1]) + s do if (x + floor(p[2] + r)) % 2 == 0 then O.pkt(x, floor(p[2] + r), 1, 1, z3) end end end end
	end end
	-- szlak karawany: ubita droga z dwiema koleinami od kół
	for _, p in q.drogi do wstega(p, 17, INK, 1.2) end
	for _, p in q.drogi do wstega(p, 15, mie(PAL.ppiasekc, PAL.mrok, .34), 1.2) end
	for _, p in q.drogi do wstega(p, 12, mie(PAL.kdroga, PAL.mrok, .22), 1.2) end
	local kol = mie(PAL.kkolej, PAL.mrok, .45)
	for _, p in q.drogi do for i = 4, #p - 4 do
		local ax, ay = p[i + 3][1] - p[i - 3][1], p[i + 3][2] - p[i - 3][2]
		local dl = max(.5, sqrt(ax * ax + ay * ay))
		for s = -1, 1, 2 do O.pkt(floor(p[i][1] - ay / dl * 6 * s), floor(p[i][2] + ax / dl * 4 * s), 2, 2, kol) end
	end end
	local lini = { q.kmx } for _, p in q.drogi do table.insert(lini, p) end
	-- palmy, kaktusy i ruiny od najdalszych; rzadziej niż drzewa w lesie
	local l = {}
	for y = hz + 26, h + 40, floor(24 * MA) do for x = -10 + (y // floor(24 * MA) % 2) * 26, w + 20, floor(52 * MA) do table.insert(l, { x + g:NextInteger(-16, 16), y + g:NextInteger(-8, 8), g:NextNumber(), g:NextInteger(1, #PIASKI), g:NextInteger(1, #PDROB) }) end end
	table.sort(l, function(a, b) return a[2] < b[2] end)
	for _, e in l do
		local X, Y2 = e[1], e[2]
		local u = math.clamp((Y2 - hz) / (h - hz), 0, 1)
		local ok = e[3] < .44
		for _, p in q.plac do if ((X - p[1]) / (p[3] + 22)) ^ 2 + ((Y2 - p[2]) / (p[4] + 18)) ^ 2 < 1 then ok = false break end end
		if ok and q.og and (X - q.og[1]) ^ 2 + ((Y2 - q.og[2]) * 1.5) ^ 2 < 1500 then ok = false end
		if ok then
			local s = e[3] < .2 and Y2 > hz + 40 and obr("pi" .. e[4], PIASKI[e[4]], PUS, u) or nil
			if s and not pusto(lini, X + s.ox - 5, Y2 + s.oy + 6, X + s.ox + s.w + 5, Y2 + s.oy + s.h + 12) then s = nil end
			if not s and pusto(lini, X - 20, Y2 - 14, X + 20, Y2 + 14) then s = obr("pd" .. e[5], PDROB[e[5]], PUS, min(.99, u + .3)) end
			if s then O.plat(s, X + s.ox, Y2 + s.oy) end
		end
	end
	if q.og then
		local X, Y2 = q.og[1], q.og[2]
		elipsa(X, Y2, 40 * MA, 20 * MA, z3) elipsa(X, Y2, 32 * MA, 16 * MA, c(PAL.zloto), 4) elipsa(X, Y2, 20 * MA, 10 * MA, c(PAL.zloto), 2)
		for _, e in { { floor(-26 * MA), -4 }, { floor(24 * MA), 6 } } do local s = obr("law", LAWKA, PUS, .99) O.plat(s, X + e[1] + s.ox, Y2 + e[2] + s.oy) end
	end
end

-- rodz = "miasto" | "las" | "pustynia"; q = { drogi = listy punktów szlaku, plac = { x, y, rx, ry } pod wyspami, hz = wysokość nieba, mx, my, mr = księżyc, sx, sx1 = góra i dół strumyka, og = ognisko, ma = skala domów i drzew }
function Tm.rys(rodz, w, h, q)
	MA = q.ma or 1
	q.kmx = {} for i = -2, 2 do for j = -2, 2 do local e = { q.mx + i * q.mr * .7, q.my + j * q.mr * .7 } table.insert(q.kmx, e) table.insert(q.kmx, e) end end -- księżyca nic nie zasłania
	local b = buffer.create(w * h * 4)
	O.naBuforze(b, w, h, function()
		if type(rodz) == "function" then rodz(w, h, q, { mie = mie, wal = wal, mo = mo, romb = romb, elipsa = elipsa, wstega = wstega, przejscie = przejscie, ksiezyc = ksiezyc, pusto = pusto, obr = obr, ma = MA }) -- tło narysowane w pliku strefy (Sre, Azt, Pie)
		elseif rodz == "las" then las(w, h, q) elseif rodz == "pustynia" then pustynia(w, h, q) else miasto(w, h, q) end
		brzegi(w, h, c(PAL.mapac))
	end)
	return b
end
-- co policzyć zawczasu, żeby pierwsze otwarcie mapy nie przycięło gry
function Tm.zadania(l)
	local function dodaj(k, f, barwa) table.insert(l, function() MA = O.FH < 515 and .76 or 1 for st = 0, STP - 1 do obr(k, f, barwa, (st + .5) / STP) end end) end
	for p, d in MIA do for w, f in d do dodaj(`d{p}{w}`, f, MROK) end end
	for i, f in LASY do dodaj("dr" .. i, f, ZIE) end
	for i, f in DROB do dodaj("db" .. i, f, ZIE) end
	if require(script.Parent.Strefy).L[3] then for i, f in PIASKI do dodaj("pi" .. i, f, PUS) end for i, f in PDROB do dodaj("pd" .. i, f, PUS) end end
end
-- ślad kociej łapki
local function lapka(x, y, k)
	O.owal(x - 4, y - 1, 8, 6, 3, k) O.pkt(x - 5, y - 4, 2, 3, k) O.pkt(x - 1, y - 6, 2, 3, k) O.pkt(x + 3, y - 4, 2, 3, k)
end
local function kolo(x, y, r, k) for i = -r, r do local s = floor(sqrt(r * r - i * i) + .4) O.pkt(x - s, y + i, 2 * s + 1, 1, k) end end
-- złoty medal z łapką: boss tej krainy jest pokonany
local cZOL, cZJ, cZC = c(PAL.zloto), c(PAL.blyskj), c(PAL.zlotoc)
local function medal(x, y)
	for q = -1, 1, 2 do for i = 0, 11 do O.pkt(x + q * 6 - 4, y + 9 + i, 9, 1, INK) O.pkt(x + q * 6 - 3, y + 8 + i, 7, 1, q < 0 and c(PAL.nieb) or c(PAL.niebc)) end end
	kolo(x, y, 14, PAP) kolo(x, y, 13, INK) kolo(x, y, 11, cZC) kolo(x, y - 1, 10, cZOL) O.pkt(x - 5, y - 10, 8, 1, cZJ) O.pkt(x - 8, y - 7, 3, 1, cZJ)
	lapka(x, y + 1, INK)
end
Tm.lapka, Tm.medal = lapka, medal
return Tm
