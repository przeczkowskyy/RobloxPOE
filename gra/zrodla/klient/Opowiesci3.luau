--!native
--!optimize 2
-- Pierwszy komiks: „poczatek” (NO. 1 THE ALLEY CATS), zaraz po pierwszym PLAY. Kto tu mieszka, skąd wziął się Mog, czemu Grimalkin ukradł psa i włóczkę. Scenariusz: Sejf/Gra/Historia.md
-- Pędzle i postacie (H) przychodzą z Opowiesci.luau; kadry opisuje się tak samo jak tam.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Ms, Tl, Ps, Pu, Be = require(script.Parent.Miasto), require(script.Parent.Tlo), require(script.Parent.Piesek), require(script.Parent.Pustynia), require(script.Parent.Bestie)
local MO = require(script.Parent.Rzeczy).model
local floor, max, min, sin, cos, pi, abs, sqrt = math.floor, math.max, math.min, math.sin, math.cos, math.pi, math.abs, math.sqrt
local c = O.c
local INK, PAP = R.INK, R.PAP
return function(Kx, H)
	local mie, dyw, promienie, kreski, tarcza, blask, gwiazdy, pas = H.mie, H.dyw, H.promienie, H.kreski, H.tarcza, H.blask, H.gwiazdy, H.pas
	local raz, kot, daj, cien, poza, pudlo, chmura, mur, okladka = H.raz, H.kot, H.daj, H.cien, H.poza, H.pudlo, H.chmura, H.mur, H.okladka
	local pole = Kx.pole
	local function pk(x, y, w, h, k) O.pkt(floor(x), floor(y), floor(w), floor(h), k) end -- bez ułamków

	-- ---------- postacie ----------
	for n, q in {
		panika = { v = 1, p = { pit = 166, lpit = 166, yaw = 0, lyaw = 0, ucho = -24 } }, -- ucieka z łapami w górze
		czujny = { p = { ucho = 30, pit = 16, lpit = 16, sq = 1.07 } }, -- uszy do góry
		ciagnie = { p = { poch = -18, pit = 84, lpit = 84, yaw = -16, lyaw = 16, nogaR = -26, glp = 6 } },
		trzyma = { p = { pit = 96, lpit = 96, yaw = -24, lyaw = 24, nogaR = 46, ucho = -20 } }, -- uczepiony latarni
		lezy = { mruga = true, p = { pada = 1, pit = 40, lpit = 40 } },
		daje = { p = { pit = 82, lpit = 82, yaw = -10, lyaw = 10, poch = 8 } },
		uniesiony = { p = { pit = 158, wri = 186, yaw = 14, poch = -3, nogaR = 14, lpit = 20 } }, -- miecz w górze
		siedzid = { siedzi = true, p = { pit = 82, lpit = 82, yaw = -10, lyaw = 10 } },
		patrzy = { p = { poch = -6, pit = 30, lpit = 24, glp = -10, ucho = 14 } }, -- zadarta głowa
	} do H.POZY[n] = q end
	-- kotek gracza, zanim dostał miecz, i Mog z zabandażowanym kolanem
	Ms.KOTY.rudek, Ms.KOTY.rudekm = {}, { prawa = { m = "miecz" } }
	Ms.KOTY.dziadb = table.clone(Ms.KOTY.dziad)
	Ms.KOTY.dziadb.tulow = function(b, p) Ms.KOTY.dziad.tulow(b, p) if p.siad then b:m(2.4, -3.2, -1.7, 4.2, 3.2, 4.2, PAL.papier) b:m(2.4, -2.2, -1.9, 4.5, .7, 4.5, PAL.czerj) b:m(2.4, -4, -1.9, 4.5, .6, 4.5, PAL.pustka) end end
	-- GRIMALKIN przed włożeniem szaty: chudy czarny kot z fioletowym szalikiem; głowa ta sama co w Pustynia.luau. an: "stoi", "idzie", "mowi", "siedzi", "zly" (łapy splecione)
	local function chudy(rot, an, f, k)
		f = f % 4
		local o = R.model(rot, k)
		local S_, SC, OK, F, FJ = PAL.czarny, PAL.czarnyp, PAL.pgrimb, PAL.pgrim, PAL.pgrimj
		local v, si, id = f * pi / 2, an == "siedzi", an == "idzie"
		for q = -1, 1, 2 do
			local l = o:at(q * .17, 0, si and .14 or .56, 0, 1, si and -84 or id and sin(v) * q * 40 or 0)
			l:m(0, 0, -5.4, 1.8, 2, 5.6, S_) l:m(0, -.7, -5.6, 2.3, 3.4, 1.3, SC)
		end
		local b = o:at(0, 0, (si and .06 or .52) + (id and abs(sin(v)) * .06 or 0), 0, 1, id and 14 or an == "zly" and 9 or sin(v) * 1.5)
		b:m(0, 0, 0, 4.8, 3.6, 7.4, S_) b:m(0, -1.8, 2.6, 2.4, .5, 3, PAL.popielp) for i = 0, 1 do b:m(0, -1.9, .6 + i * 1.3, 3, .4, .5, SC) end
		local og = b:at(0, .16, .08, 0, 1, si and 84 or 58)
		for i = 0, 6 do og:m(0, 0, -1.8, 1.3, 1.3, 2, i > 4 and PAL.popielp or S_) og = og:at(0, 0, -.17, 0, 1, 16, sin(v - i * .8) * 14) end
		-- szalik z postrzępionymi końcami
		b:m(0, 0, 6.4, 6.4, 5, 1.7, F) b:m(0, 0, 6.9, 6.7, 5.3, .6, FJ) local z = b:at(.17, -.24, .68, 0, 1, sin(v) * 5, 9) z:m(0, 0, -4.6, 1.8, .7, 4.8, F) z:m(-.5, 0, -5.4, .6, .6, 1, FJ) z:m(.5, 0, -5.8, .6, .6, 1.4, FJ)
		for q = -1, 1, 2 do
			local r = b:at(q * .3, -.02, .62, an == "zly" and q * -38 or 0, 1, an == "mowi" and (q > 0 and -96 + sin(v) * 16 or -30) or an == "zly" and -72 or si and -26 or id and -sin(v) * q * 40 or -6, q * (an == "zly" and 0 or 7))
			r:m(0, 0, -4.4, 1.7, 1.7, 4.8, S_) r:m(0, 0, -5.8, 2.1, 2.1, 1.7, SC)
		end
		local h = b:at(0, -.04, .84, an == "mowi" and sin(v) * 8 or 0, 1, an == "zly" and 4 or 0)
		h:m(0, 0, 0, 7.4, 5.4, 6.4, S_) h:m(0, -.1, 1, 8.4, 5.4, 3.4, S_) h:m(0, -3, .2, 3.6, 1.6, 2.2, PAL.popiel) h:m(0, -3.9, 1.6, 1.2, .5, .9, PAL.roz)
		for q = -1, 1, 2 do
			h:m(q * 2.2, -2.8, 2.3, 3, .5, 2.7, INK and PAL.tusz) h:m(q * 2.1, -3.1, 2.6, 2.2, .4, an == "zly" and 1.3 or 1.9, OK) h:m(q * 1.8, -3.4, 2.6, .6, .3, an == "zly" and 1.3 or 1.9, PAL.tusz)
			h:at(q * .23, -.31, .46, 0, 1, 0, q * (an == "zly" and 30 or 16)):m(0, 0, 0, 3.6, .6, .9, SC)
			h:at(q * .2, -.34, .1, 0, 1, 0, q * 14):m(q * 1.9, 0, 0, 3.8, .3, .4, PAL.bialyb)
			local u = h:at(q * .36, -.02, .52, 0, 1, 0, q * 24) u:m(0, 0, 0, 3.2, 1.8, 2.6, S_) u:m(q * .3, 0, 2.6, 2, 1.8, 1.8, S_) if q > 0 then u:m(.4, 0, 4.4, 1, 1.6, 1, SC) end u:m(0, -1, .4, 1.8, .4, 2.6, PAL.roz)
		end
		if an == "mowi" and f % 2 == 0 then h:m(0, -3.9, -.5, 2.4, .5, 1.3, PAL.tusz) h:m(-.7, -4.2, .3, .5, .3, .6, PAL.papier) end
		return R.duszek(o, { prog = .7, hatch = true })
	end
	local function zao(P, k, naj) return floor(min(naj or 5, k * P.k) * 20 + .5) / 20 end
	local function grimek(P, rot, k, an, f) k = zao(P, k) f = floor(f or 0) % 4 return raz(`gk {rot} {k} {an} {f}`, function() return chudy(rot, an, f, k) end) end
	-- w szacie i kapeluszu; tu jest czarny, jak przed chwilą
	local function grim(P, rot, k, an, f)
		k = zao(P, k) f = floor(f or 0) % 4
		return raz(`gz {rot} {k} {an} {f}`, function()
			local a, b = PAL.popiel, PAL.popielp PAL.popiel, PAL.popielp = PAL.czarny, PAL.czarnyp
			local ok, s = pcall(Pu.grimalkin, rot, an, f, k) PAL.popiel, PAL.popielp = a, b
			return ok and s or Pu.grimalkin(rot, an, f, k)
		end)
	end
	-- PICKLE; k w tej samej skali co koty, st = stopień przemiany
	local function pies(P, rot, k, an, f, st) k = zao(P, k, 9) f = floor(f or 0) % 4 return raz(`pk {rot} {k} {an} {f} {st or 0}`, function() return Ps.rys(rot, an, f, st or 0, true, k / 1.5) end) end
	-- sama sylwetka duszka jednym kolorem; do = do którego rzędu (reszta schowana)
	local function sylw(s, x, y, k) O.wz(floor(x) + s.ox, floor(y) + s.oy, s.w, s.h, function(q, r) return buffer.readu32(s.col, (r * s.w + q) * 4) ~= 0 and k or nil end) end
	local function dajDo(s, x, y, yd) O.wz(floor(x) + s.ox, floor(y) + s.oy, s.w, min(s.h, floor(yd - floor(y) - s.oy)), function(q, r) local v = buffer.readu32(s.col, (r * s.w + q) * 4) return v ~= 0 and v or nil end) end

	-- ---------- rzeczy ----------
	-- latarnia z kocimi uszami; y = ziemia, h = wysokość, s = grubość
	local function latarnia(x, y, h, pali, s, prz)
		x, y, h, s, prz = floor(x), floor(y), floor(h), s or 1, prz or 0
		local L, LJ = c(PAL.latarnia), c(PAL.mapaw)
		local g, n = y - h, floor(y - h + 30 * s)
		local function a(v) return floor(x + prz * ((y - v) / h) ^ 2) end
		for v = n, y do local q = a(v) pk(q - floor(4 * s), v, floor(8 * s), 1, INK) end
		for v = n, y do local q = a(v) pk(q - floor(2 * s), v, floor(4 * s), 1, L) pk(q - floor(2 * s), v, max(1, floor(s)), 1, LJ) end
		pk(floor(x - 11 * s), floor(y - 9 * s), floor(22 * s), floor(9 * s), INK) pk(floor(x - 8 * s), floor(y - 7 * s), floor(16 * s), floor(5 * s), L)
		for _, e in { .4, .72 } do local q = a(y - h * e) pk(floor(q - 7 * s), floor(y - h * e), floor(14 * s), floor(6 * s), INK) pk(floor(q - 5 * s), floor(y - h * e + 2 * s), floor(10 * s), max(1, floor(2 * s)), LJ) end
		x += prz
		pole({ { x - 15 * s, g + 9 * s }, { x + 15 * s, g + 9 * s }, { x + 10 * s, g + 36 * s }, { x - 10 * s, g + 36 * s } }, INK)
		pole({ { x - 11 * s, g + 12 * s }, { x + 11 * s, g + 12 * s }, { x + 7 * s, g + 33 * s }, { x - 7 * s, g + 33 * s } }, pali and c(PAL.blyskj) or c(PAL.mapac))
		if pali then tarcza(x, g + 23 * s, 4 * s, PAP) end
		for q = -1, 1, 2 do pole({ { x + q * 9 * s - 7 * s, g + 5 * s }, { x + q * 13 * s, g - 11 * s }, { x + q * 9 * s + 7 * s, g + 5 * s } }, INK) pole({ { x + q * 9 * s - 3 * s, g + 5 * s }, { x + q * 12 * s, g - 5 * s }, { x + q * 9 * s + 4 * s, g + 5 * s } }, L) end
		pk(floor(x - 17 * s), floor(g + 2 * s), floor(34 * s), floor(9 * s), INK) pk(floor(x - 14 * s), floor(g + 4 * s), floor(28 * s), floor(5 * s), L) pk(floor(x - 14 * s), floor(g + 4 * s), floor(28 * s), max(1, floor(s)), LJ)
	end
	-- złoty sznur, który zwisa między dwoma punktami; m = grubość, do_ = ile już widać
	local function sznur(x0, y0, x1, y1, zwis, m, t, do_)
		m, t = m or 3, t or 0
		local n = max(1, floor(max(abs(x1 - x0), abs(y1 - y0), abs(zwis) * 1.4)))
		for f = 1, 2 do for i = 0, floor(n * (do_ or 1)) do
			local e = i / n
			local x, y = floor(x0 + (x1 - x0) * e), floor(y0 + (y1 - y0) * e + sin(e * pi) * zwis)
			if f == 1 then pk(x - m // 2 - 2, y - m // 2 - 2, m + 4, m + 4, INK) else pk(x - m // 2, y - m // 2, m, m, (i + floor(t * 24)) % 10 < 4 and c(PAL.blyskj) or c(PAL.zloto)) end
		end end
	end
	local function zegar(x, y, r, godz, min_)
		tarcza(x, y, r + 4, INK) tarcza(x, y, r, c(PAL.zlotoc)) tarcza(x, y, r - 4, PAP)
		for i = 0, 11 do local a = i * pi / 6 local m = i % 3 == 0 and 4 or 2 pk(floor(x + sin(a) * (r - 9) - m / 2), floor(y - cos(a) * (r - 9) - m / 2), m, m, INK) end
		for _, q in { { godz * pi / 6, r * .46, 5 }, { min_ * pi / 30, r * .72, 3 } } do for i = -3, floor(q[2]) do pk(floor(x + sin(q[1]) * i - q[3] / 2), floor(y - cos(q[1]) * i - q[3] / 2), q[3], q[3], INK) end end
		tarcza(x, y, 3, c(PAL.czer))
	end
	-- rybia ość: głos w wyborach; kat = obrót
	local function osc(P, k, kat) k = zao(P, k) return raz(`osc {k} {kat}`, function() return poza(45, k, function(o)
		local b = o:at(0, 0, .6, 0, 1, 0, kat) b:m(0, 0, -.6, 11, 1.2, 1.2, PAL.papier) for i = 0, 3 do local h = 6 - i b:m(-2.6 + i * 2.1, 0, -h / 2, 1, 1.1, h, PAL.papier) end
		b:m(-6, 0, -2.2, 3.4, 1.8, 4.4, PAL.papier) b:m(-8, 0, -1.4, 1.4, 1.6, 2.8, PAL.papier) b:m(-6.2, -1, .1, 1.2, .4, 1.3, PAL.tusz) b:m(5.6, 0, -2.6, 1.3, 1.1, 5.2, PAL.papier) b:m(6.8, 0, -3.4, 1, 1.1, 2.2, PAL.papier) b:m(6.8, 0, 1.2, 1, 1.1, 2.2, PAL.papier)
	end) end) end
	local function wloczka(P, k, f, a, b_) k = zao(P, k) f = floor(f) % 4 return raz(`wl {k} {f} {a}`, function() return poza(f * 22, k, function(o)
		for _, q in { { 0, 6.4, 1.6 }, { 1.6, 9.2, 2 }, { 3.6, 10.8, 3.6 }, { 7.2, 9.2, 2 }, { 9.2, 6.4, 1.6 } } do o:m(0, 0, q[1], q[2], q[2], q[3], PAL[a]) end
		for i = -1, 1 do o:m(i * 3.1, 0, 3.4, 1.1, 11.4, 4, PAL[b_]) o:m(0, i * 2.6, 9.4, 6.8, 1, 1.8, PAL[b_]) o:m(0, i * 3.1, 3.4 + i, 11.4, 1.1, 1.2, PAL[b_]) end
	end) end) end
	-- nitka zwykłej włóczki
	local function nic(x0, y0, x1, y1, zwis, k) local n = floor(max(abs(x1 - x0), abs(y1 - y0), 1)) for f = 1, 2 do for i = 0, n do local e = i / n local x, y = floor(x0 + (x1 - x0) * e), floor(y0 + (y1 - y0) * e + sin(e * pi) * zwis) if f == 1 then pk(x - 3, y - 3, 6, 6, INK) else pk(x - 1, y - 1, 3, 3, k) end end end end
	-- świeczka: knot tańczy
	local function swieczka(x, y, h, t, i)
		x, y, h = floor(x), floor(y), floor(h)
		pk(x - 8, y - h - 2, 16, h + 2, INK) pk(x - 6, y - h, 12, h - 2, c(PAL.krem)) pk(x - 6, y - h, 4, h - 2, PAP) pk(x + 2, y - h, 4, floor(h * .4), PAP)
		local b, m = sin(t * 7 + i * 2) * 3, 15 + sin(t * 11 + i) * 3
		for f = 1, 3 do local d = ({ 3, 0, -4 })[f] pole({ { x + b, y - h - m * 1.5 - d * 1.4 }, { x + 6 + d, y - h - 8 }, { x + 3 + d * .6, y - h - 1 + max(0, d) * .3 }, { x - 3 - d * .6, y - h - 1 + max(0, d) * .3 }, { x - 6 - d, y - h - 8 } }, ({ INK, c(PAL.ogienj), c(PAL.blyskj) })[f]) end
	end
	-- cień ogara o trzech głowach: h = wysokość, m = rozwarcie paszczy
	local function ogar(h, m, kol, oko)
		h = floor(h)
		return raz(`ogar {h} {m} {kol} {oko}`, function()
			local w = floor(h * 1.7)
			local s = Kx.obraz(w, h, function()
				local X, k, ok = w / 2, c(PAL[kol]), c(PAL[oko])
				local r = h * .15
				pole({ { X - h * .3, h * .5 }, { X + h * .3, h * .5 }, { X + h * .44, h }, { X - h * .44, h } }, k)
				for q = -1, 1 do
					local a, b = X + q * h * .43, h * (q == 0 and .24 or .36)
					-- szyja z kolcami
					pole({ { a - r * .8, b }, { a + r * .8, b }, { X + q * h * .17 + r * 1.3, h * .66 }, { X + q * h * .17 - r * 1.3, h * .66 } }, k)
					if q ~= 0 then for i = 0, 3 do local e = i / 3 local u, v = a + (X + q * h * .17 - a) * e - q * r * (.7 + e * .5), b + (h * .62 - b) * e pole({ { u, v - r * .34 }, { u - q * r * .7, v - r * .5 }, { u, v + r * .3 } }, k) end end
					tarcza(a, b, r, k)
					if q == 0 then
						-- środkowa głowa patrzy prosto na nas
						for e = -1, 1, 2 do pole({ { a + e * r * .15, b - r * .7 }, { a + e * r * 1.05, b - r * 1.6 }, { a + e * r * .98, b - r * .1 } }, k) end
						pole({ { a - r * .62, b + r * .3 }, { a + r * .62, b + r * .3 }, { a + r * .5, b + r * 1.5 + m }, { a - r * .5, b + r * 1.5 + m } }, k)
						pole({ { a - r * .42, b + r * .7 }, { a + r * .42, b + r * .7 }, { a + r * .34, b + r * .95 + m }, { a - r * .34, b + r * .95 + m } }, ok)
						for i = -2, 2 do pole({ { a + i * r * .17 - r * .09, b + r * .66 }, { a + i * r * .17 + r * .09, b + r * .66 }, { a + i * r * .17, b + r * .95 } }, k) end
						for e = -1, 1, 2 do pole({ { a + e * r * .2, b - r * .02 }, { a + e * r * .68, b - r * .36 }, { a + e * r * .62, b + r * .06 } }, ok) end
					else
						-- boczne kłapią na boki
						pole({ { a + q * r * .1, b - r * .8 }, { a + q * r * 1.1, b - r * .42 }, { a + q * r * 2.25, b - r * .22 }, { a + q * r * 2.2, b + r * .2 }, { a, b + r * .42 } }, k) tarcza(a + q * r * 2.1, b - r * .16, r * .2, k)
						pole({ { a, b + r * .3 }, { a + q * r * 1.9, b + r * .62 + m }, { a + q * r * 1.5, b + r * .92 + m }, { a, b + r * 1.1 } }, k)
						for i = 0, 3 do local u = a + q * r * (.95 + i * .32) pole({ { u - r * .12, b + r * .2 }, { u + r * .12, b + r * .2 }, { u, b + r * .54 } }, k) end
						pole({ { a - q * r * .2, b - r * .6 }, { a - q * r * .95, b - r * 1.75 }, { a + q * r * .5, b - r * .75 } }, k) pole({ { a + q * r * .2, b - r * .7 }, { a - q * r * .1, b - r * 1.6 }, { a + q * r * .75, b - r * .6 } }, k)
						pole({ { a + q * r * .25, b - r * .34 }, { a + q * r * .78, b - r * .1 }, { a + q * r * .34, b + r * .02 } }, ok)
					end
				end
			end)
			s.ox, s.oy = -w // 2, -h
			return s
		end)
	end
	-- cień jednego psa z boku, groźny jak smok; patrzy w lewo
	local function wilczur(h, m, kol)
		h = floor(h)
		return raz(`wilcz {h} {m} {kol}`, function()
			local w, k = floor(h * 1.55), c(PAL[kol])
			local s = Kx.obraz(w, h, function()
				local function p(...) local l = { ... } local o = {} for i = 1, #l, 2 do o[#o + 1] = { l[i] * h, l[i + 1] * h } end pole(o, k) end
				p(.56, .38, 1.24, .43, 1.3, .7, .56, .76) p(.36, .2, .62, .24, .86, .44, .62, .7) -- tułów i kark
				p(.58, .7, .74, .7, .7, 1, .56, 1) p(.78, .66, .9, .66, .88, 1, .76, 1) p(1.08, .62, 1.3, .58, 1.26, 1, 1.14, 1) p(1.24, .56, 1.36, .68, 1.42, 1, 1.3, 1)
				p(1.2, .45, 1.42, .1, 1.5, .14, 1.32, .56)
				tarcza(.44 * h, .27 * h, .13 * h, k) p(.44, .15, .08, .2, .05, .3, .42, .33) tarcza(.08 * h, .23 * h, .035 * h, k) p(.46, .28, .12, .42 + m, .16, .48 + m, .46, .42)
				for i = 0, 4 do p(.09 + i * .055, .28, .14 + i * .055, .28, .11 + i * .055, .36) end for i = 0, 3 do p(.15 + i * .06, .43 + m * (1 - i * .2), .19 + i * .06, .43 + m * (1 - i * .2), .17 + i * .06, .36 + m * (1 - i * .2)) end
				p(.42, .17, .4, -.0, .54, .2) p(.5, .2, .56, .01, .63, .28) for i = 0, 5 do p(.66 + i * .1, .41 + i * .004, .73 + i * .1, .33, .78 + i * .1, .44) end
				pole({ { .34 * h, .2 * h }, { .42 * h, .22 * h }, { .35 * h, .255 * h } }, c(PAL.czer))
			end)
			s.ox, s.oy = -w // 2, -h
			return s
		end)
	end
	-- księżyc z kocimi uszami
	local function ksiezyc(x, y, r)
		local k = c(PAL.blyskj) blask(x, y, r, r * 1.9, mie(PAL.fioletc, PAL.blyskj, .35), max(6, floor(r / 14)))
		for q = -1, 1, 2 do pole({ { x + q * r * .16, y - r * .9 }, { x + q * r * .8, y - r * 1.42 }, { x + q * r * .98, y - r * .3 } }, k) pole({ { x + q * r * .42, y - r * .92 }, { x + q * r * .74, y - r * 1.18 }, { x + q * r * .82, y - r * .6 } }, c(PAL.swiatlo)) end
		tarcza(x, y, r, k)
		for _, q in { { -.5, -.28, .15 }, { .42, .34, .2 }, { -.2, .56, .1 }, { .12, -.6, .08 } } do tarcza(x + q[1] * r, y + q[2] * r, q[3] * r, c(PAL.swiatlo)) end
	end
	-- nożyczki: (x, y) = śruba, kat = dokąd celują, o = rozwarcie
	local function nozyczki(x, y, kat, o, s)
		for f = 1, 2 do for q = -1, 1, 2 do
			local a = kat + q * o * .5 local u, v = sin(a), -cos(a) local d = f == 1 and 3 or 0
			pole({ { x - v * (5 * s + d), y + u * (5 * s + d) }, { x + v * (5 * s + d), y - u * (5 * s + d) }, { x + u * (58 * s + d * 2), y + v * (58 * s + d * 2) } }, f == 1 and INK or c(q < 0 and PAL.stalj or PAL.pustka))
			for i = 0, 26 * s do pk(x - u * i - 3 * s - d, y - v * i - 3 * s - d, 6 * s + 2 * d, 6 * s + 2 * d, f == 1 and INK or c(PAL.czer)) end
			tarcza(x - u * 38 * s, y - v * 38 * s, 13 * s + d, f == 1 and INK or c(PAL.czer)) tarcza(x - u * 38 * s, y - v * 38 * s, 7 * s, INK) if f == 2 then tarcza(x - u * 38 * s, y - v * 38 * s, 7 * s - 2, c(PAL.mapac)) end
		end end
		tarcza(x, y, 4 * s, INK) tarcza(x, y, 2 * s, PAP)
	end
	-- złota smycz z łapy maga do obroży psa; oba końce liczy Piesek.luau
	local function smycz(P, g, p, zwis, t)
		local k1, k2 = zao(P, g[4]), zao(P, p[4], 9) / 1.5
		local function ek(x, y, a, b, h) return x + R.KX * (a + b), y - R.KY * (b - a) - R.KZ * h end
		local x0, y0 = ek(g[1], g[2], Ps.reka(g[3], g[5], floor(g[6]), k1)) local x1, y1 = ek(p[1], p[2], Ps.obroza(p[3], p[5], floor(p[6]), p[7] or 1, k2))
		sznur(x0, y0, x1, y1, zwis, max(3, floor(4 * P.k)), t)
	end
	-- mag i pies razem: g = { x, y, rot, k, an, klatka }, p = to samo i stopień; przod = mag stoi bliżej nas
	local function para(P, g, p, zwis, przod)
		local function G() daj(grim(P, g[3], g[4], g[5], g[6]), g[1], g[2]) end
		-- pies pyskiem do nas: smycz idzie zza jego głowy
		if przod then smycz(P, g, p, zwis, P.t) else G() end daj(pies(P, p[3], p[4], p[5], p[6], p[7] or 1), p[1], p[2]) if przod then G() else smycz(P, g, p, zwis, P.t) end
	end
	local function lapka(x, y, k, kol, psia) tarcza(x, y, 5.4 * k, kol) for i = -1, 1, (psia and 1 or 1) do tarcza(x + i * 5.6 * k, y - (7.4 - abs(i) * 1.6) * k, 2.5 * k, kol) end if psia then for i = -1, 1 do pk(x + i * 5.6 * k - 1, y - (11.5 - abs(i) * 1.6) * k, max(1, 1.5 * k), 2.5 * k, kol) end end end
	local function miska(x, y, r, pelna)
		pole({ { x - r - 3, y - r * .62 }, { x + r + 3, y - r * .62 }, { x + r * .8 + 3, y + 3 }, { x - r * .8 - 3, y + 3 } }, INK) O.wz(floor(x - r - 3), floor(y - r * .84), floor(2 * r + 6), floor(r * .46), function(a, b) local d = ((a - r - 3) / (r + 3)) ^ 2 + ((b - r * .23) / (r * .23)) ^ 2 return d < .8 and c(pelna and PAL.skora or PAL.czerc) or d < 1 and INK or nil end)
		pole({ { x - r, y - r * .5 }, { x + r, y - r * .5 }, { x + r * .8, y }, { x - r * .8, y } }, c(PAL.czer)) pk(x - r * .95, y - r * .5, r * 1.9, 3, c(PAL.czerj))
	end
	-- Wielka Włóczka: świecący kłębek wielki jak dom
	local function wielka(r) r = floor(r) return raz("wielka" .. r, function()
		local k = { c(PAL.zloto), c(PAL.zloto), c(PAL.blyskj), c(PAL.zloto), c(PAL.zlotoc) }
		local s = Kx.obraz(2 * r + 8, 2 * r + 8, function() O.wz(0, 0, 2 * r + 8, 2 * r + 8, function(q, v)
			local a, b = (q - r - 4) / r, (v - r - 4) / r local d = a * a + b * b
			if d > (1 + 4 / r) ^ 2 then return nil elseif d > 1 then return INK end
			-- trzy pasma nawinięte w różne strony
			for i, kat in { .5, 2.5, 1.5 } do
				local u, w = a * cos(kat) + b * sin(kat), b * cos(kat) - a * sin(kat)
				local m = w - (.22 - i * .1) + .34 * u * u
				if i == 3 or abs(m) < .36 then
					if i < 3 and abs(m) > .36 - 3 / r then return INK end
					local n = m * r / 7 if n % 1 < .2 then return c(PAL.zlotoc) end
					return d > .8 and k[floor(n) % 2 * 4 + 1] or k[floor(n) % 5 + 1]
				end
			end
			return k[1]
		end) end)
		s.ox, s.oy = -r - 4, -r - 4 return s
	end) end
	local function ksiega(P, k, rot, kart) k = zao(P, k, 9) return raz(`ksg {k} {rot} {kart}`, function() return poza(rot, k, function(o) MO.otwarta(o:at(0, 0, .2, 0, 1, 24), { a = PAL.ppurpura, b = PAL.zloto, o = PAL.zloto, lv = 5 }, 1, kart) end) end) end
	local function miecz(P, k, kat) k = zao(P, k) return raz(`mie {k} {kat}`, function() return poza(45, k, function(o) MO.miecz(o:at(0, 0, .8, 0, 1, 0, kat), {}) end) end) end
	-- ostry bluszcz błysków dookoła punktu
	local function blysk(x, y, r, n, k, t) for f = 1, 2 do for i = 0, n - 1 do local a = i * 2 * pi / n + (t or 0) local d = r * (i % 2 == 0 and 1 or .66) + (f == 1 and 5 or 0) local w = (f == 1 and .16 or .11) pole({ { x + cos(a) * d, y + sin(a) * d }, { x + cos(a + pi / 2) * r * w, y + sin(a + pi / 2) * r * w }, { x - cos(a + pi / 2) * r * w, y - sin(a + pi / 2) * r * w } }, f == 1 and INK or k) end end end
	-- kubeł na śmieci; zly = obudzony magią
	local function kubel(P, k, f, zly) k = zao(P, k) f = floor(f) % 4 return raz(`kub {k} {f} {zly}`, function() return poza(20, k, function(o)
		local d = zly and sin(f * pi / 2) * .5 or 0
		for _, q in { { 10, 5 }, { 5, 10 }, { 8, 8 } } do o:m(d, 0, 0, q[1], q[2], 10, PAL.kosz) o:m(d, 0, 2, q[1] + .4, q[2] + .4, .9, PAL.koszc) o:m(d, 0, 9.6, q[1] + .8, q[2] + .8, 1, PAL.koszc) end
		if zly then
			for q = -1, 1, 2 do o:m(d + q * 2, -5.1, 5.4, 2.6, .5, 2.4, PAL.tusz) o:m(d + q * 2, -5.4, 5.6, 1.7, .4, 1.5, PAL.pgrimb) o:at((d + q * 2) * .1, -.55, .78, 0, 1, 0, q * 24):m(0, 0, 0, 3.4, .5, .9, PAL.koszc) end
			for _, q in { { 9, 4.4 }, { 4.4, 9 }, { 7.2, 7.2 } } do o:m(d, 0, 10.6, q[1], q[2], .2, PAL.tusz) end for i = -2, 2 do o:m(d + i * 1.7, -4, 10.6, 1, 1, 1.7, PAL.papier) end
		end
		local w = o:at(d * .1, .5, 1.06, 0, 1, zly and -20 - f % 2 * 14 or 0)
		for _, q in { { 11.4, 6 }, { 6, 11.4 }, { 9.2, 9.2 } } do w:m(0, -5, 0, q[1], q[2], 1.2, PAL.koszc) end w:m(0, -5, 1.2, 6, 6, 1, PAL.kosz) w:m(0, -5, 2.2, 2.6, 1, 1.2, PAL.latarnia) if zly then for i = -2, 2 do w:m(i * 1.7, -9.2, -1.4, 1, .8, 1.6, PAL.papier) end end
	end) end) end

	-- ---------- miejsca ----------
	-- domy, w których pogasły wszystkie światła
	local function zgaszone(s, n) return raz("zgas" .. n, function()
		local o, m = { col = buffer.create(s.w * s.h * 4), w = s.w, h = s.h }, R.hx(PAL.mapac)
		for i = 0, s.w * s.h - 1 do local v = buffer.readu32(s.col, i * 4) if v ~= 0 then
			local r, g, b = v % 256, v // 256 % 256, v // 65536 % 256
			if v ~= INK then if r > 150 and g > 92 and r > b + 50 then r, g, b = m[1], m[2], m[3] end v = R.u32({ r * .42 + m[1] * .5, g * .42 + m[2] * .5, b * .42 + m[3] * .58 }) end
			buffer.writeu32(o.col, i * 4, v) end end
		return o
	end) end
	-- ulica: kiedy = "wieczor", "noc" (ciemno, światła zgasły) albo "zmierzch"; prz = przesunięcie domów
	local function domy(P, y, kiedy, prz)
		dyw(P, 0, kiedy == "wieczor" and y * .8 or y, kiedy == "wieczor" and { PAL.pindygo, PAL.ppurpura, PAL.ppurpuraj, PAL.czerj, PAL.blyskj } or kiedy == "zmierzch" and { PAL.mapac, PAL.mapaj, PAL.fioletc, PAL.ppurpuraj } or { PAL.tusz, PAL.mapac, PAL.mapa }, 8) if kiedy == "wieczor" then pk(0, floor(y * .8), P.w, y * .2 + 1, c(PAL.blyskj)) end gwiazdy(P, kiedy == "wieczor" and 10 or 34, y * (kiedy == "wieczor" and .25 or .5), 6)
		local dal, bli = Tl.domy() if kiedy == "noc" then dal, bli = zgaszone(dal, 1), zgaszone(bli, 2) end
		pas(P, dal, 260 + (prz or 0) * .3, y - dal.h * (kiedy == "wieczor" and .42 or .72)) pas(P, bli, 120 + (prz or 0), y - bli.h * (kiedy == "wieczor" and .52 or .74))
	end
	local function chodnik(P, y, a, b)
		y = floor(y) pk(0, y, P.w, P.h, a) pk(0, y, P.w, 3, INK) pk(0, y + 3, P.w, 4, mie(PAL.papier, PAL.fiolet, .4))
		local v, s, n = y + 12, 14, 0 while v < P.h do pk(0, floor(v), P.w, 2, b) for x = -1, P.w // (s * 4) + 1 do pk(floor((x + n % 2 * .5) * s * 4), floor(v), 2, floor(s), b) end v += s s *= 1.3 n += 1 end
	end
	local JASNY, JASNYC = mie(PAL.chodnik, PAL.ppurpuraj, .42), mie(PAL.chodnikc, PAL.ppurpura, .56)
	local CIEM, CIEMC = mie(PAL.fioletc, PAL.mapac, .45), mie(PAL.fioletc, PAL.mapac, .7)
	local function lampy(P, xs, y, h, pali, s) for i, x in xs do if pali then blask(P.w * x, y - h + 22 * (s or 1), 12 * (s or 1), h * .55, c(PAL.blyskj), 6) end end for i = 1, #xs - 1 do sznur(P.w * xs[i], y - h + 8, P.w * xs[i + 1], y - h + 8, h * .16, 3) end for _, x in xs do latarnia(P.w * x, y, h, pali, s) end end
	local function oczy(x, y, k, t, i, kol) if (t + i * .7) % 3 > .16 then x, y = floor(x), floor(y) for e = 0, 1 do pk(x + e * k * 7 - 1, y - 1, k * 4 + 2, k * 3 + 2, INK) pk(x + e * k * 7, y, k * 4, k * 3, kol or c(PAL.blyskj)) pk(x + e * k * 7 + k + k // 2, y, k, k * 3, INK) end end end
	local function wykrz(x, y, s) x, y = floor(x), floor(y) for f = 1, 2 do local d, k = f == 1 and 3 or 0, f == 1 and INK or c(PAL.czer) pk(x - 3 * s - d, y - 16 * s - d, 6 * s + 2 * d, 11 * s + 2 * d, k) pk(x - 3 * s - d, y - 3 * s - d, 6 * s + 2 * d, 5 * s + 2 * d, k) end end
	local function zety(P, x, y, n, k) for i = 0, n - 1 do local e = (P.t * .35 + i / n) % 1 O.napisSr("Z", floor(x + e * 46 + sin(e * 6 + i) * 8), floor(y - e * P.h * .34), k, 2 + floor(e * 3)) end end
	local function tlum(P, l) for i, q in l do daj(kot(P, q[1], q[5] or 20, q[4], q[6], P.t * (q[7] or 2) + i * 3), P.w * q[2], P.h * q[3] - (q[8] and abs(sin(P.t * q[8] + i)) * 9 or 0)) end end
	local function konfetti(P, n) for i = 0, n do local e = (P.t * .3 + i * .137) % 1 pk(floor((i * 97 + sin(P.t * 2 + i) * 14) % P.w), floor(e * P.h), 5, 4 + i % 3, c(({ PAL.zloto, PAL.czer, PAL.pturkusj, PAL.fioletj, PAL.papier })[i % 5 + 1])) end end

	Kx.O.poczatek = { tyt = "THE ALLEY CATS", strony = {
		{
			{ tlo = function(P) -- okładka: gang na dachu i mały pies z wielkim cieniem
				promienie(P, P.w * .5, P.h * .4, 26, PAL.fioletc, PAL.mapaj, .02) ksiezyc(P.w * .5, P.h * .4, P.h * .28)
				daj(ogar(P.h * .6, 6, "mapac", "czer"), P.w * .5, P.h * .76)
				local dal = Tl.domy() pas(P, zgaszone(dal, 1), 500, P.h * .8 - dal.h * .62)
				-- dach
				local y = P.h * .74 pk(0, floor(y), P.w, P.h, c(PAL.czerc)) pk(0, floor(y) - 5, P.w, 12, INK) pk(0, floor(y) - 2, P.w, 6, c(PAL.czerj)) for r = 0, 5 do for x = -1, P.w // 34 do pk(x * 34 + r % 2 * 17, floor(y) + 9 + r * 14, 31, 3, INK) pk(x * 34 + r % 2 * 17, floor(y) + 9 + r * 14, 2, 14, INK) end end
				local kx, ky = floor(P.w * .9), floor(P.h * (P.tel and .56 or .5)) pk(kx - 47, ky, 94, P.h, INK) pk(kx - 44, ky + 3, 88, P.h, c(PAL.ceglac)) for r = 1, 20 do pk(kx - 44, ky + r * 13, 88, 2, c(PAL.cegla)) pk(kx - 30 + r % 2 * 26, ky + r * 13, 2, 13, c(PAL.cegla)) pk(kx + 22 + r % 2 * 14, ky + r * 13, 2, 13, c(PAL.cegla)) end pk(kx - 54, ky - 10, 108, 16, INK) pk(kx - 51, ky - 7, 102, 10, c(PAL.ceglaj))
				local m = P.tel and .84 or 1 daj(grimek(P, 8, 2.6 * m, "siedzi", 0), kx, ky - 4)
				for _, q in { { "plotka1", .13, .77, 1.9, 60 }, { "hydraulik", .78, .78, 1.9, 20, "macha" }, { "brama", .2, .8, 1.9, 60, "rece" }, { "sklep", .69, .79, 2, 20 }, { "dziad", P.tel and .27 or .3, .8, 2.3, 60 }, { "maly", .61, .81, 1.4, 10, "rece" } } do daj(kot(P, q[1], q[5], q[4] * m, q[6], 2), P.w * q[2], P.h * q[3]) end
				daj(kot(P, "rudek", 24, 2.6 * m, "gotowy"), P.w * (P.tel and .5 or .48), P.h * .82) daj(pies(P, 30, P.tel and 2.4 or 2.2, "stoi", 1), P.w * .385, P.h * (P.tel and .785 or .805))
				okladka(P, 1, "THE ALLEY CATS", "NINE LIVES EACH. ONE VERY SMALL DOG.")
			end },
		},
		{
			{ -- nasza ulica
				sam = true, tlo = function(P)
					domy(P, P.h * .64, "wieczor") chodnik(P, P.h * .64, JASNY, JASNYC) lampy(P, { -.06, .2, .5, .8, 1.06 }, P.h * .69, P.h * .5, true)
					for _, x in { .2, .5, .8 } do blask(P.w * x, P.h * .8, 6, P.h * .2, mie(PAL.chodnik, PAL.blyskj, .5), 6) end
					daj(pudlo(P, 1.7, 1), P.w * .3, P.h * .86) daj(pudlo(P, 1.3, 2), P.w * .93, P.h * .8) daj(kubel(P, 1.3, 0), P.w * .07, P.h * .8)
				end,
				rys = function(P)
					tlum(P, { { "brama", .055 + (P.t * .02) % .03, .87, 1.35, 90, "idzie", 7 }, { "plotka1", .4, .8, 1.35, 90, "stoi", 3 }, { "plotka2", .47, .81, 1.35, 0, P.t % 2 < 1 and "macha" or "stoi", 4 }, { "straznik", .62, .79, 1.3, 20, "siedzi", 2 } })
					daj(grimek(P, -20, 1.35, "siedzi", P.t * 2), P.w * .855, P.h * .8)
					tlum(P, { { "dziad", .3, .8, 1.45, 60, P.t % 3 < 1.6 and "macha" or "stoi", 4 }, { "sklep", .18, .97, 1.5, 70, "macha", 4 }, { "rybak", .74, .95, 1.5, 90, "stoi", 2 } })
					local a = P.t * 2.2 % (2 * pi) for i = 0, 1 do local b = a - i * .9 daj(kot(P, i == 0 and "maly" or "rudek", cos(b) > 0 and 95 or -5, .95, "biegnie", P.t * 10 + i * 3), P.w * (.53 + sin(b) * .09), P.h * (.95 - cos(b) * .03)) end
					-- rybak łowi w kałuży
					local x, y = P.w * .86, P.h * .95 O.wz(floor(x - 34), floor(y - 9), 68, 18, function(q, r) local d = ((q - 34) / 34) ^ 2 + ((r - 9) / 9) ^ 2 return d < .72 and c(PAL.kaluza) or d < 1 and INK or nil end) pk(floor(x - 8 + sin(P.t * 2) * 3), floor(y - 2), 16, 2, c(PAL.kaluzaj))
				end,
				pod = { { "This is our street. Every lamp, every box and every fish bone on it is ours.", "gl" } }, dym = { { "Evening, Mog!", .115, .5, .17, .74, od = .8, mw = 130 } }, dz = { { "g_miech", .4, 1.2, .5 } },
			},
			{ -- zabawa
				tlo = function(P) mur(P, P.h * .66, PAL.ceglaj, PAL.cegla) chodnik(P, P.h * .66, JASNY, JASNYC) blask(P.w * .5, P.h * .6, P.h * .2, P.h * .8, mie(PAL.ceglaj, PAL.blyskj, .6), 8) end,
				rys = function(P)
					local d = sin(P.t * 9) * 6
					-- w kartonie też ktoś jest
					local s = kot(P, "maly", 10, 1.9, "rece", P.t * 8) local h = abs(sin(P.t * 4)) * 30 * P.k dajDo(s, P.w * .87, P.h * .84 - h, P.h * .8) daj(pudlo(P, 2.7, 1), P.w * .87, P.h * .88)
					daj(wloczka(P, 3.2, P.t * 6, "pturkus", "pturkusj"), P.w * .46 + d, P.h * .9)
					for q = -1, 1, 2 do for i = 0, 1 do nic(P.w * .46 + q * 26 * P.k + d, P.h * (.77 + i * .05), P.w * (q < 0 and .27 or .63) + d, P.h * (.72 + i * .05), 4 + i * 5, c(PAL.pturkusj)) end end
					for i = 0, 2 do local e = (P.t * 1.3 + i / 3) % 1 for q = -1, 1, 2 do pk(floor(P.w * .46 + d + q * (40 + e * 30)), floor(P.h * (.6 - e * .14) + i * 9), 4, 4, c(PAL.blyskj)) end end
					daj(kot(P, "rudek", 92, 2.6, "ciagnie", 0), P.w * .23 + d, P.h * .96) daj(kot(P, "plotka2", -2, 2.6, "ciagnie", 0), P.w * .67 + d, P.h * .96)
				end,
				pod = { { "We play.", "gl" } }, dym = { { "MINE!", .34, .25, .26, .46, od = .4, mw = 100 }, { "NO, MINE!", .8, .17, .69, .4, od = .9, mw = 120 } }, dz = { { "karton", .8, 1.2, .2 }, { "pisk", .6, 1, .9 } },
			},
			{ -- drzemka
				tlo = function(P)
					dyw(P, 0, P.h * .7, { PAL.mapaj, PAL.fioletc, PAL.ppurpuraj }) local dal = Tl.domy() pas(P, dal, 700, P.h * .7 - dal.h * .8) chodnik(P, P.h * .7, CIEM, CIEMC) blask(P.w * .5, P.h * .66, P.h * .2, P.h * .74, mie(PAL.fioletc, PAL.blyskj, .5), 8)
				end,
				rys = function(P)
					local x, y, D = P.w * .5, P.h * .96, 1.16 * P.k
					-- poduszka, a na niej góra kotów
					for f = 1, 2 do local d = f == 1 and 3 or 0 pole({ { x - 168 * D - d, y - 26 - d }, { x + 168 * D + d, y - 26 - d }, { x + 156 * D + d, y + 6 + d }, { x - 156 * D - d, y + 6 + d } }, f == 1 and INK or c(PAL.guzik)) end for i = -4, 4 do pk(floor(x + i * 36 * D), floor(y - 24), 3, 28, c(PAL.pasek)) end
					for i, q in { { "spioch", -.5, 84, 0, 20 }, { "hydraulik", .52, 82, 0, 60 }, { "maly", .02, 128, 1, 40 }, { "brama", -1.15, 10, 0, 60 }, { "plotka1", 1.18, 10, 0, 10 }, { "dziad", -.38, 8, 0, 60 }, { "rybak", .46, 6, 0, 20 }, { "rudek", .03, 196, 2, 120 } } do
						local o = sin(P.t * 1.8 + i) * 2.5 daj(kot(P, q[1], q[5], q[4] == 1 and 1.35 or q[4] == 2 and 1.3 or 2.02, q[4] == 2 and "lezy" or "spi", 0), x + q[2] * 86 * D, y - 20 - q[3] * D * .86 + o)
					end
					zety(P, x + 14, y - 190 * D, 4, PAP) zety(P, x - 120 * D, y - 120 * D, 3, c(PAL.fioletj))
				end,
				pod = { { "We nap. We are very good at both.", "gl" } }, dz = { { "g_miech", .3, .7, .2 } },
			},
			{ -- szósta wieczorem
				sam = true, tlo = function(P)
					domy(P, P.h * .66, "wieczor", 300) chodnik(P, P.h * .66, JASNY, JASNYC)
					-- róg domu, a na nim cień
					local x = P.w * .7 pole({ { x, -2 }, { P.w, -2 }, { P.w, P.h * .8 }, { x, P.h * .72 } }, INK) pole({ { x + 4, -2 }, { P.w, -2 }, { P.w, P.h * .8 - 4 }, { x + 4, P.h * .72 - 4 } }, mie(PAL.ceglaj, PAL.blyskj, .35))
					for r = 0, 20 do for q = 0, 9 do local a, b = x + 6 + q * 38 + r % 2 * 19, r * 15 if b < P.h * .7 then pk(floor(a), b, 36, 2, c(PAL.cegla)) pk(floor(a), b, 2, 15, c(PAL.cegla)) end end end
					pk(floor(P.w * .115) - 5, floor(P.h * .5), 10, floor(P.h * .3), INK) zegar(P.w * .115, P.h * .44, P.h * .13, 6, 0)
				end,
				rys = function(P)
					daj(wilczur(P.h * (P.tel and .4 or .46), P.t % .5 < .2 and .09 or .02, "mrok"), P.w * .86, P.h * .755)
					local d = P.t < .5 and sin(P.t * 70) * 3 or 0
					for i, q in { { "plotka1", .2, .86, 1.7 }, { "dziad", .3, .93, 1.9 }, { "maly", .385, .88, 1.3 }, { "sklep", .47, .94, 1.9 }, { "rudek", .555, .9, 1.35 }, { "brama", .635, .95, 1.9 } } do
						daj(kot(P, q[1], 92, q[4], "czujny", 0), P.w * q[2] + d, P.h * q[3]) if P.t > .25 + i * .07 then wykrz(P.w * q[2] + 4, P.h * q[3] - (q[1] == "dziad" and 69 or q[1] == "sklep" and 60 or 56) * q[4] * P.k - 4 - abs(sin(P.t * 5 + i)) * 4, P.tel and 1 or 1.5) end
					end
				end,
				pod = { { "And every evening, at six o'clock...", "gl" } }, zz = { { "ARF!", .82, .13, 6, PAL.czer, od = .2 } }, dz = { { "g_dzwon", .3, 1.4 }, { "g_wilk", .7, 1.8, .2 } },
			},
		},
		{
			{ -- ucieczka
				sam = true, tlo = function() end,
				rys = function(P)
					local v = P.t * 260 domy(P, P.h * .6, "wieczor", v) chodnik(P, P.h * .6, JASNY, JASNYC)
					for i = 0, 11 do pk((i * 211 - v * 3) % (P.w + 200) - 160, P.h * (.06 + i * 23 % 88 / 100), 60 + i * 17 % 90, 2, PAP) end
					local L = { { "rybak", .49, .82, 1.75, 96 }, { "plotka1", .615, .79, 1.75, 100 }, { "hydraulik", .755, .8, 1.75, 96 }, { "brama", .9, .81, 1.75, 100 }, { "rudek", .375, .93, 1.35, 92 }, { "sklep", .465, .99, 1.9, 96 }, { "maly", .565, .97, 1.35, 92 }, { "dziad", .67, .99, 1.95, 92 } }
					for i, q in L do for n = 0, 1 do local e = (P.t * 1.9 + n / 2 + i * .3) % 1 chmura(P.w * q[2] - (16 + e * 34) * P.k, P.h * q[3] - 4 - e * 14, (3 + e * 6) * P.k, c(PAL.krem)) end end
					for i, q in L do daj(kot(P, q[1], q[5], q[4], "panika", P.t * 13 + i * 3), P.w * q[2] + sin(P.t * 2.3 + i * 2) * 6, P.h * q[3] - abs(sin(P.t * 11 + i)) * 11 * P.k) if i == 4 then daj(grimek(P, 92, 1.8, "idzie", P.t * 13), P.w * .83 + sin(P.t * 2) * 6, P.h * .94 - abs(sin(P.t * 11)) * 10) end end
					-- kapelusz i ość zostały w powietrzu
					daj(osc(P, 1.3, floor(P.t * 8) % 8 * 45), P.w * .3, P.h * .5 + sin(P.t * 5) * 8)
					local x, y = P.w * .17 + sin(P.t * 3) * 12, P.h * .92 cien(x, y, 24 * P.k) daj(pies(P, 92, 2, "idzie", P.t * 12), x, y - abs(sin(P.t * 9)) * 16)
				end,
				pod = { { "Nine cats. Nine lives each. One very small dog.", "gl", mw = 360 } }, dym = { { "IT'S PICKLE! RUN!", .78, .15, .73, .5, od = .5, r = "krzyk", mw = 190 } }, zz = { { "ARF! ARF!", .17, .5, 5, PAL.papier, od = .2 } }, dz = { { "g_wilk", .8, 1.8, .15 }, { "g_piskK", .8, 1, .5 }, { "g_wilk", .8, 1.9, .8 } },
			},
			{ -- wszyscy na latarni
				sam = true, tlo = function(P) domy(P, P.h * .76, "wieczor", 620) chodnik(P, P.h * .76, JASNY, JASNYC) blask(P.w * .47, P.h * .3, P.h * .1, P.h * .62, c(PAL.blyskj), 7) end,
				rys = function(P)
					local x, y, h = P.w * .47, P.h * .965, P.h * .73 local b = sin(P.t * 2.2) * 12
					latarnia(x, y, h, true, 1.15, b)
					local function a(v) return x + b * ((y - P.h * v) / h) ^ 2 end
					for i, q in { { "dziad", -1, .9, 1.2 }, { "plotka1", 1, .85, 1.15 }, { "brama", -1, .69, 1.15 }, { "hydraulik", 1, .64, 1.15 }, { "rybak", -1, .54, 1.15 }, { "maly", 1, .5, .9 } } do
						daj(kot(P, q[1], q[2] < 0 and 92 or -4, q[4], "trzyma", 0), a(q[3] - .1) + q[2] * 23 * P.k, P.h * q[3] + sin(P.t * 9 + i * 2) * 1.5)
					end
					daj(kot(P, "sklep", 100, 1, "trzyma", 0), a(.27) - 44 * P.k, P.h * .4) daj(kot(P, "rudek", 20, .95, "rece", P.t * 6), a(.24), P.h * .235 + 2)
					daj(grimek(P, -4, 1.1, "mowi", P.t * 4), a(.27) + 40 * P.k, P.h * .37)
					local f = P.t * 11 daj(pies(P, 8, 1.9, "stoi", f), P.w * .7, P.h * .95 - abs(sin(P.t * 7)) * 7)
				end,
				dym = { { "He is wagging at us!", .18, .3, .4, .46, od = .3, mw = 130 }, { "THAT IS HOW IT STARTS!", .79, .33, .54, .53, od = 1.1, r = "krzyk", mw = 150 } }, zz = { { "arf?", .84, .72, 3, PAL.papier, od = .7 } }, dz = { { "g_wilk", .4, 2, .7 }, { "drewno", .6, 1.3, .1 } },
			},
			{ -- narada na dachu
				sam = true, tlo = function(P)
					dyw(P, 0, P.h * .8, { PAL.mapac, PAL.mapaj, PAL.fioletc, PAL.ppurpuraj }) gwiazdy(P, 34, P.h * .5, 8) ksiezyc(P.w * .66, P.h * .31, P.h * .17) local dal = Tl.domy() pas(P, dal, 420, P.h * .86 - dal.h * .44)
					local y = P.h * .76 pk(0, y, P.w, P.h, c(PAL.czerc)) pk(0, y - 5, P.w, 12, INK) pk(0, y - 2, P.w, 6, c(PAL.czerj)) for r = 0, 6 do for x = -1, P.w // 30 do pk(x * 30 + r % 2 * 15, y + 8 + r * 13, 27, 3, INK) pk(x * 30 + r % 2 * 15, y + 8 + r * 13, 2, 13, INK) end end
				end,
				rys = function(P)
					tlum(P, { { "hydraulik", .09, .84, 1.7, 60, "siedzi" }, { "sklep", .25, .86, 2, 60, P.t % 1.6 < .8 and "macha" or "stoi", 4 }, { "plotka1", .41, .85, 1.7, 20, "siedzi" }, { "brama", .55, .85, 1.7, 0, "siedzi" }, { "maly", .665, .85, 1.25, 0, "siedzi" }, { "dziad", .8, .87, 1.9, -5, "spi", 0 } })
					zety(P, P.w * .755, P.h * .54, 3, PAP) daj(grimek(P, 0, 1.8, "stoi", P.t * 2), P.w * .94, P.h * .85)
				end,
				dym = { { "This can not go on. We need a leader.", .14, .2, .25, .46, od = .3, mw = 160 }, { "Not me!", .42, .44, .53, .56, od = 1.2, mw = 120 }, { "Me! ME!", .88, .2, .935, .46, od = 1.9, r = "zly", mw = 90 } }, dz = { { "g_wilk", .2, 1.9, .2 } },
			},
		},
		{
			{ -- głosowanie
				sam = true, tlo = function(P) mur(P, P.h * .68, PAL.fioletc, PAL.mapa) chodnik(P, P.h * .68, CIEM, CIEMC) blask(P.w * .56, P.h * .5, P.h * .24, P.h * .8, mie(PAL.fioletc, PAL.swiatlo, .6), 8) for i = 0, 15 do pk(i * P.w / 15 - 2, P.h * .1 + sin(i * 1.1) * 7, P.w / 15 + 3, 2, INK) pole({ { i * P.w / 15, P.h * .1 + sin(i * 1.1) * 7 }, { i * P.w / 15 + 22, P.h * .1 + sin(i * 1.1 + .5) * 7 }, { i * P.w / 15 + 11, P.h * .1 + sin(i * 1.1) * 7 + 20 } }, c(({ PAL.czer, PAL.zloto, PAL.guzik })[i % 3 + 1])) end end,
				rys = function(P)
					local x, y = P.w * .6, P.h * .91
					-- karton z otworem
					local k = zao(P, 4.2) local s = raz("urna" .. k, function() return poza(45, k, function(o) o:m(0, 0, 0, 14, 11, 12, PAL.karton) o:m(0, 0, 12, 14.4, 11.4, .5, PAL.kartonj) o:m(0, -1, 12.5, 7.4, 1.8, .2, PAL.tusz) o:m(0, -5.6, 2.4, 11.6, .3, 6, PAL.papier) end) end)
					daj(s, x, y) O.napisSr("VOTE", floor(x), floor(y - 16 * P.k), c(PAL.czer), P.tel and 2 or 3)
					local e = P.t * .9 % 1 local ly = y - 118 * P.k if e < .8 then local u = e / .8 local q = osc(P, 1.6, 90) dajDo(q, x + (1 - u) * -92 * P.k, ly + 22 - sin(u * pi) * 62 * P.k + u * 24, ly + 8) end
					tlum(P, { { "maly", .06, .95, 1.5, 92, "rece", 4, 4 }, { "plotka2", .17, .93, 1.8, 92, "niesie", 5 }, { "brama", .3, .95, 1.8, 92, "niesie", 5 }, { "hydraulik", .435, .96, 1.9, 92, "daje", 3 } })
					for i, q in { { .06, .95, 1.5, 62 }, { .17, .93, 1.8, 64 }, { .3, .95, 1.8, 64 } } do daj(osc(P, 1.5, 0), P.w * q[1] + 4, P.h * q[2] - q[4] * q[3] * P.k - abs(sin(P.t * 4 + i)) * 5) end
					tlum(P, { { "straznik", .785, .93, 1.9, 10, "siedzi" }, { "dziad", .91, .93, 1.9, 0, "stoi" } })
				end,
				pod = { { "So they had a vote.", "gl" } }, dym = { { "Can I eat my vote?", .14, .34, .075, .6, od = .8, mw = 150 }, { "No. Next!", .84, .34, .79, .55, od = 1.7, mw = 110 } }, dz = { { "osc", 1, 1, .4 }, { "osc", 1, .9, 1.4 }, { "karton", .5, 1.2, .5 } },
			},
			{ -- wynik
				sam = true, tlo = function(P)
					promienie(P, P.w * .3, P.h * .6, 20, PAL.zloto, PAL.swiatlo) promienie(P, P.w * .3, P.h * .6, 20, PAL.blyskj, PAL.zloto, .02)
					pole({ { P.w * .62, -2 }, { P.w + 2, -2 }, { P.w + 2, P.h + 2 }, { P.w * .54, P.h + 2 } }, INK) pole({ { P.w * .62 + 6, -2 }, { P.w + 2, -2 }, { P.w + 2, P.h + 2 }, { P.w * .54 + 6, P.h + 2 } }, c(PAL.mapaj)) blask(P.w * .8, P.h * .9, 10, P.h * .5, c(PAL.fioletc), 8)
				end,
				rys = function(P)
					daj(kot(P, "dziad", 60, 2.5, P.t % 2 < 1.2 and "macha" or "stoi", P.t * 4), P.w * .14, P.h * .97)
					-- jedenaście ości spada na stos
					for i = 0, 10 do local e = min(1, max(0, P.t * 2.4 - i * .16) / .4) if e > 0 then local r, q = i < 5 and 0 or i < 9 and 1 or 2, i < 5 and i or i < 9 and i - 5 or i - 9 daj(osc(P, 1.7, 0), P.w * (.276 + r * .025 + q * .055), P.h * (.97 - r * .1) - (1 - e) * P.h * .7) end end
					daj(osc(P, 1.7, 0), P.w * .69, P.h * .97) daj(grimek(P, 0, 3.9, "stoi", P.t * 2), P.w * .855, P.h * .99)
				end,
				pod = { { "MOG: eleven fish bones.", "gl" }, { "GRIMALKIN: one.", "gp", od = .9 } }, dym = { { "I voted for myself.", .7, .32, .8, .5, od = 1.5, r = "cicho", mw = 130 } }, dz = { { "osc", 1, 1, .3 }, { "osc", 1, 1.1, .6 }, { "osc", 1, 1.2, .9 } },
			},
			{ -- zasady
				tlo = function(P) promienie(P, P.w * .36, P.h * .5, 22, PAL.czerj, PAL.czer, .02) blask(P.w * .36, P.h * .46, P.h * .2, P.h * .6, c(PAL.blyskj), 9) end,
				rys = function(P)
					konfetti(P, 40)
					daj(pudlo(P, 3, 1), P.w * .36, P.h * .86) daj(kot(P, "dziad", 50, 2.3, P.t % 1.4 < .7 and "macha" or "stoi", P.t * 5), P.w * .36, P.h * .86 - 60 * P.k)
					for i, q in { { "brama", .05, 1.7, 175 }, { "plotka1", .17, 1.6, 180 }, { "maly", .27, 1.2, 190 }, { "rudek", .47, 1.2, 215 }, { "hydraulik", .58, 1.7, 240 }, { "sklep", .7, 1.75, 245 }, { "rybak", .83, 1.7, 250 }, { "plotka2", .95, 1.6, 255 } } do daj(kot(P, q[1], q[4], q[3], "rece", P.t * 8 + i * 3), P.w * q[2], P.h * (1.05 + i % 2 * .03) - abs(sin(P.t * 7 + i * 1.3)) * 14) end
				end,
				dym = { { "Rule one: everybody eats.\nRule two: everybody naps.", .71, .16, .43, .3, od = .3, mw = 250 } }, zz = { { "HOORAY!", .76, .5, 5, PAL.zloto, od = 1 } }, dz = { { "wiwat", .8, 1, .9 } },
			},
			{ -- jeden nie klaskał
				sam = true, tlo = function(P)
					mur(P, P.h * .84, PAL.mapa, PAL.mapac) blask(P.w * .58, P.h * .5, 10, P.h * .8, mie(PAL.mapa, PAL.pgrim, .8), 9)
					-- na końcu zaułka jest jasno i wesoło
					pole({ { P.w * .07, P.h * .12 }, { P.w * .25, P.h * .12 }, { P.w * .25, P.h * .86 }, { P.w * .02, P.h * .86 } }, INK) pole({ { P.w * .07, P.h * .12 + 4 }, { P.w * .25 - 4, P.h * .12 + 4 }, { P.w * .25 - 4, P.h * .86 }, { P.w * .02, P.h * .86 } }, c(PAL.zloto))
					pk(0, P.h * .84, P.w, P.h, c(PAL.mapac)) pk(0, P.h * .84, P.w, 3, INK) pole({ { P.w * .03, P.h * .84 }, { P.w * .25, P.h * .84 }, { P.w * .36, P.h }, { P.w * -.02, P.h } }, c(PAL.zlotoc))
				end,
				rys = function(P)
					for i = 0, 2 do sylw(kot(P, ({ "sklep", "maly", "brama" })[i + 1], 20, i == 1 and 1 or 1.3, "rece", P.t * 8 + i * 3), P.w * (.085 + i * .055), P.h * (.83 + i % 2 * .05) - abs(sin(P.t * 7 + i)) * 9, c(PAL.rdza)) end
					daj(kubel(P, 2, 0), P.w * .88, P.h * .92)
					daj(grimek(P, 24, 5.2, "zly", P.t * 2), P.w * .62, P.h * 1.06)
					daj(osc(P, 2, 70), P.w * .78, P.h * .93)
				end,
				pod = { { "One cat did not cheer.", "gp" } }, dym = { { "ONE fish bone?!", .38, .3, .55, .52, od = .7, r = "zly", mw = 150 } }, zz = { { "hooray!", .165, .3, 3, PAL.papier, od = .1 } }, dz = { { "wiwat", .2, .9, .1 } },
			},
		},
		{
			{ -- strych
				sam = true, tlo = function(P)
					dyw(P, 0, P.h, { PAL.mapac, PAL.mapa, PAL.mapac }) for i = 0, 9 do pole({ { P.w * (.5 + (i - 5) * .05), -4 }, { P.w * (.5 + (i - 5) * .05) + 7, -4 }, { P.w * (.5 + (i - 5) * .16) + 10, P.h * .8 }, { P.w * (.5 + (i - 5) * .16), P.h * .8 } }, c(PAL.mapac)) end
					-- krokwie i okrągłe okno z księżycem
					local x, y, r = P.w * .8, P.h * .34, P.h * .2 tarcza(x, y, r + 9, INK) tarcza(x, y, r + 5, c(PAL.kzbel)) tarcza(x, y, r, c(PAL.pindygo)) tarcza(x + r * .1, y + r * .05, r * .52, c(PAL.blyskj)) for q = -1, 1, 2 do pole({ { x + r * .1 + q * r * .12, y - r * .36 }, { x + r * .1 + q * r * .44, y - r * .78 }, { x + r * .1 + q * r * .5, y - r * .1 } }, c(PAL.blyskj)) end pk(x - 3, y - r, 6, 2 * r, c(PAL.kzbel)) pk(x - r, y - 3, 2 * r, 6, c(PAL.kzbel))
					for q = -1, 1, 2 do local a, b = P.w * (.5 + q * .02), P.w * (.5 + q * .56) pole({ { a - 12, -4 }, { a + 12, -4 }, { b + 12, P.h * .8 }, { b - 12, P.h * .8 } }, INK) pole({ { a - 8, -4 }, { a + 8, -4 }, { b + 8, P.h * .8 }, { b - 8, P.h * .8 } }, c(PAL.kzbel)) end
					pk(0, P.h * .8, P.w, P.h, c(PAL.kzbel)) pk(0, P.h * .8, P.w, 3, INK) for i = 0, 3 do pk(0, P.h * .8 + 9 + i * 16, P.w, 2, INK) pk(P.w * (.13 + i * 37 % 10 / 10), P.h * .8 + 9 + i * 16, 2, 16, INK) end
					blask(P.w * .45, P.h * .6, P.h * .1, P.h * .56, mie(PAL.mapa, PAL.ogienj, .7), 8)
					-- pajęczyna w kącie
					for i = 0, 4 do local a = pi * (.5 + i * .125) for d = 0, P.h * .26 do pk(P.w * .995 + cos(a) * d, sin(a) * d, 1, 1, c(PAL.szaryj)) end if i < 4 then for n = 1, 4 do for e = 0, 1, .03 do local q, d = a + pi * .125 * e, P.h * .06 * n * (1 - .16 * sin(e * pi)) pk(P.w * .995 + cos(q) * d, sin(q) * d, 1, 1, c(PAL.szaryj)) end end end end
					-- kartony, na których leży księga
					daj(pudlo(P, 3.2, 1), P.w * .45, P.h * .99) daj(pudlo(P, 1.8, 2), P.w * .12, P.h * .88) daj(pudlo(P, 1.7, 1), P.w * .2, P.h * .9)
				end,
				rys = function(P)
					daj(grim(P, 0, 3, P.t % 3 < 1.5 and "mowi" or "stoi", P.t * 4), P.w * .62, P.h * .93)
					daj(ksiega(P, 3.1, 40, P.t % 1.6 < .8 and floor(P.t % 1.6 * 10) / 8 or nil), P.w * .45, P.h * .99 - 60 * P.k)
					for i, q in { { .33, .98, 30 }, { .365, .93, 46 }, { .545, .995, 26 }, { .08, .8, 24 } } do swieczka(P.w * q[1], P.h * q[2] - (i == 4 and 4 or 0), q[3] * P.k, P.t, i) end
					for i = 0, 8 do local e = (P.t * .3 + i / 9) % 1 pk(P.w * .45 + sin(e * 7 + i * 2) * 40, P.h * (.66 - e * .5), 3, 3, c(i % 2 == 0 and PAL.pgrimb or PAL.pgrimj)) end
					miska(P.w * .85, P.h * .96, 26 * P.k, true) daj(osc(P, 1.1, -30), P.w * .85, P.h * .96 - 16 * P.k)
				end,
				pod = { { "He stopped coming to dinner. He found a book that nobody should open.", "gl", mw = 360 } }, dym = { { "'Do not open'? I will open it twice.", .3, .36, .585, .5, od = .7, r = "zly", mw = 170 } }, dz = { { "papier", .8, .9, .3 }, { "ogien", .3, 1 } },
			},
			{ -- słowo
				tlo = function(P) dyw(P, 0, P.h, { PAL.tusz, PAL.pgrim, PAL.pgrimj }) end,
				rys = function(P)
					local x, y = P.w * .5, P.h * .86
					for i = 0, 8 do local a = -pi * (.08 + i * .105) + sin(P.t * .9 + i) * .03 pole({ { x - 8, y }, { x + cos(a - .05) * P.w, y + sin(a - .05) * P.w }, { x + cos(a + .05) * P.w, y + sin(a + .05) * P.w }, { x + 8, y } }, mie(PAL.pgrimj, PAL.blyskj, .3 + i % 2 * .32)) end
					-- litery uciekają z kartek
					for i = 0, 13 do local e = (P.t * .35 + i * .31) % 1 O.napisSr(("AKOMWZSREUNYIT"):sub(i + 1, i + 1), floor(x + (i - 6.5) * P.w * .07 * (.4 + e)), floor(y - e * P.h * .8), c(i % 3 == 0 and PAL.blyskj or PAL.pgrimb), 2) end
					if P.t > .6 then blysk(P.w * .55, P.h * .4, P.h * (.44 + sin(P.t * 4) * .02), 20, c(PAL.pgrimj), P.t * .2) end
					daj(grim(P, 20, 3.3, "stoi", P.t * 3), P.w * .16, P.h * 1.06)
					daj(ksiega(P, 5.4, 45, nil), x + 10, P.h * 1.02)
				end,
				pod = { { "In that book there was a word.", "gl" } }, zz = { { "CERBERUS", .55, .4, 6, PAL.blyskj, od = .6 } }, dz = { { "g_gong", .7, .7, .5 }, { "g_wilk", .5, .6, .9 } },
			},
			{ -- cień na ścianie
				sam = true, tlo = function(P)
					mur(P, P.h * .86, PAL.ceglaj, PAL.cegla) blask(P.w * .56, P.h * .5, P.h * .44, P.h * 1.05, mie(PAL.ceglaj, PAL.ogienj, .55), 9) pk(0, P.h * .86, P.w, P.h, c(PAL.kzbel)) pk(0, P.h * .86, P.w, 3, INK)
				end,
				rys = function(P)
					local d = floor(sin(P.t * 9) * 1.6)
					daj(ogar(P.h * .76, floor(abs(sin(P.t * 2)) * 3) * 4, "mrokc", "ogienj"), P.w * .62 + d, P.h * .87)
					swieczka(P.w * .3, P.h * .97, 24 * P.k, P.t, 1) daj(grim(P, 60, 2.4, "czaruje", P.t * 5), P.w * .14, P.h * .99)
				end,
				pod = { { "Say it to a dog, and the dog grows.", "gl", mw = 300 }, { "Say it enough times, and the king of all hounds does what YOU want.", "dp", od = 1, mw = 270 } }, dz = { { "g_lew", .8, .6, .2 }, { "g_wilk", .7, .7, .9 } },
			},
			{ -- uśmiech w ciemności
				tlo = function(P) pk(0, 0, P.w, P.h, c(PAL.tusz)) blask(P.w * .5, P.h * .55, 10, P.h * .8, c(PAL.mapac), 10) end,
				rys = function(P)
					local x, y, r, e = P.w * .5, P.h * .63, min(P.h * .4, P.w * .3), min(1, max(0, P.t - .3) / .5)
					local o = P.t % 3.4 < .14 and .1 or min(1, P.t / .25)
					for q = -1, 1, 2 do
						O.wz(floor(x + q * r * .8 - r * .42), floor(y - r * 1.02), floor(r * .84), floor(r * .56), function(a, b)
							local u, v = (a - r * .42) / (r * .42), (b - r * .28) / (r * .28) v += u * q * .5 if abs(v) > (1 - u * u) * o then return nil end
							return abs(u) < .13 and INK or v < -.5 and c(PAL.pgrimj) or c(PAL.pgrimb)
						end)
					end
					-- zęby od ucha do ucha
					O.wz(floor(x - r * 1.5), floor(y - r * .4), floor(r * 3), floor(r * 1.3), function(a, b)
						local u, v = (a - r * 1.5) / (r * 1.45), b / r if abs(u) > e then return nil end
						local g, n = .62 - u * u * .58, .98 - u * u * .9 if v < g or v > n then return nil end
						if v < g + .035 or v > n - .035 then return c(PAL.pgrimj) end
						local m = (g + n) / 2 if abs(v - m) < .014 or abs(u * 7.5 % 1 - .5) > .46 then return INK end return v < m and PAP or c(PAL.krem)
					end)
				end,
				dym = { { "I know a dog.", .5, .12, .5, .12, od = 1, r = "zly", mw = 170 } }, dz = { { "g_smiechM", .9, .8, .5 } },
			},
		},
		{
			{ -- nikt nie szczeka
				sam = true, tlo = function(P)
					domy(P, P.h * .62, "zmierzch", 300) chodnik(P, P.h * .62, CIEM, CIEMC) lampy(P, { -.1, .33, .76, 1.2 }, P.h * .68, P.h * .5, true) blask(P.w * .55, P.h * .86, P.h * .08, P.h * .34, mie(PAL.fioletc, PAL.swiatlo, .55), 7)
					pk(P.w * .12 - 5, P.h * .5, 10, P.h * .3, INK) zegar(P.w * .12, P.h * .5, P.h * .13, 6, 0)
				end,
				rys = function(P)
					-- koty czekają w kryjówkach
					local s = function(k, x, y, r, a, yd) dajDo(kot(P, k, r, a, "czujny", 0), P.w * x, P.h * y + sin(P.t * 1.6 + x * 9) * 3, P.h * yd) end
					s("sklep", .26, .84, 90, 1.7, .76) daj(pudlo(P, 2.1, 1), P.w * .26, P.h * .9) s("plotka1", .87, .82, 0, 1.6, .76) daj(kubel(P, 2, 0), P.w * .87, P.h * .87)
					daj(kot(P, "maly", -5, 1, "trzyma", 0), P.w * .76 + 18 * P.k, P.h * .5) daj(kot(P, "hydraulik", 92, 1.2, "trzyma", 0), P.w * .33 - 22 * P.k, P.h * .5)
					miska(P.w * .55, P.h * .9, 34 * P.k, false) O.napisSr("PICKLE", floor(P.w * .55), floor(P.h * .9 - 9 * P.k), PAP, P.tel and 1 or 2)
					-- pusto: przetacza się tylko kłębek kurzu
					local e = P.t * .09 % 1 local x = P.w * (1.05 - e * 1.1) daj(wloczka(P, .9, P.t * 5, "szary", "szaryj"), x, P.h * .99 - abs(sin(P.t * 4)) * 9)
				end,
				pod = { { "Six o'clock.", "gl" }, { "Nobody barked. That was worse.", "gp", od = .9 } }, dym = { { "He is never late.", .44, .46, .305, .62, od = 1.7, r = "cicho", mw = 130 } }, dz = { { "g_dzwon", .4, 1 }, { "g_wiatr", .6, 1, .6 } },
			},
			{ -- Wielka Włóczka
				tlo = function(P)
					dyw(P, 0, P.h, { PAL.tusz, PAL.mapac, PAL.mapa }) local x, y, r = P.w * .68, P.h * .58, P.h * .34 blask(x, y, r, P.h * .95, c(PAL.zlotoc), 9)
					for i = -2, 2 do sznur(x + i * r * .3, y - r * .7, x + i * P.w * .14, -6, i * 4, 3) end daj(wielka(r), x, y)
					pk(0, P.h * .88, P.w, P.h, c(PAL.mrokc)) pk(0, P.h * .88, P.w, 3, INK) for i = 0, 12 do local a = i * P.w / 12 pole({ { a - 20, -2 }, { a + 20, -2 }, { a + i % 3 * 5 - 5, 14 + i * 7 % 22 } }, INK) end
				end,
				rys = function(P)
					local x, y, r = P.w * .68, P.h * .58, P.h * .34 local po = P.t > .9
					-- nić do latarni: cała, a po cięciu jeden koniec wisi, a drugi spada magowi do stóp
					local ax, ay, bx, by = x - r * .8, y - r * .5, P.w * .42, -6
					if po then sznur(bx, by, P.w * .45 + sin(P.t * 4) * 4, P.h * .26, 2, 4, P.t) sznur(ax, ay, P.w * .4, P.h * .93, -P.h * .05, 5, P.t) sznur(P.w * .4, P.h * .93, P.w * .27, P.h * .95, 7, 5, P.t) else sznur(ax, ay, bx, by, 0, 4, P.t) end
					daj(grim(P, 50, 3.1, po and "smieje" or "mowi", P.t * 5), P.w * .2, P.h * .97)
					nozyczki(P.w * .405, P.h * .46, .95, po and .5 + sin(P.t * 6) * .1 or 1, 1.25 * P.k)
					for i = 0, 6 do local e = (P.t * .6 + i / 7) % 1 pk(x + cos(i * 2.4) * P.h * (.3 + e * .3), y + sin(i * 2.4) * P.h * (.3 + e * .3), 4, 4, c(PAL.blyskj)) end
				end,
				pod = { { "Only one thread can hold such a dog: the GREAT YARN, the one that lights our city.", "gl", mw = 300 } }, zz = { { "SNIP!", .205, .365, 5, PAL.papier, od = .9 } }, dz = { { "ciecie1", 1, 1.3, .9 }, { "nawija", 1, .9, .1 }, { "g_smiechM", .6, .9, 1.2 } },
			},
			{ -- światła gasną
				sam = true, tlo = function(P)
					domy(P, P.h * .8, "noc", 0)
				end,
				rys = function(P)
					-- od lewej gasną domy i latarnie; ostatnia jeszcze mruga
					local xs, n = { .1, .29, .48, .67, .86 }, min(4, floor(max(0, P.t - .2) / .42))
					local g = n == 0 and 0 or n == 4 and .77 or xs[n] + .095
					local s = raz(`miasto {P.w} {P.h}`, function() return Kx.obraz(P.w, P.h, function() domy(P, P.h * .8, "zmierzch", 0) end) end)
					local x0 = floor(P.w * g) O.platW(s, 0, 0, x0, 0, P.w, P.h)
					pk(0, P.h * .8, P.w, P.h, INK) pk(0, P.h * .8 + 3, P.w, P.h, c(PAL.mapac)) pk(x0, P.h * .8 + 3, P.w, P.h, CIEM)
					for i, q in xs do
						local pali = i > n and not (i == 5 and P.t > 2 and P.t % 1.3 < .1)
						if pali then local b = raz(`blk {P.h}`, function() local r = floor(P.h * .3) return Kx.obraz(2 * r, 2 * r, function() blask(r, r, 12, r, c(PAL.blyskj), 6) end) end) O.plat(b, P.w * q - b.w // 2, P.h * .38 - b.h // 2) end
						if i < 5 then sznur(P.w * q, P.h * .36, P.w * xs[i + 1], P.h * .36, i <= n and P.h * .2 or P.h * .08, i <= n and 1 or 3) end
						latarnia(P.w * q, P.h * .93, P.h * .62, pali, 1.05)
					end
					for i, q in { { .05, .62 }, { .2, .9 }, { .24, .34 }, { .38, .66 }, { .42, .94 }, { .57, .5 }, { .6, .92 }, { .03, .88 } } do if q[1] < g then oczy(P.w * q[1], P.h * q[2], P.tel and 2 or 3, P.t, i) end end
				end,
				zz = { { "CLICK!", .2, .17, 4, PAL.papier, od = .6 }, { "CLICK!", .43, .22, 4, PAL.papier, od = 1.05 }, { "CLICK!", .66, .15, 4, PAL.papier, od = 1.5 } }, dz = { { "klik", 1.2, .8, .6 }, { "klik", 1.2, .7, 1.05 }, { "klik", 1.2, .6, 1.5 } },
			},
			{ -- przemiana
				tlo = function(P) mur(P, P.h * .8, PAL.mapaj, PAL.mapac) pk(0, P.h * .8, P.w, P.h, c(PAL.mapac)) pk(0, P.h * .8, P.w, 3, INK) blask(P.w * .66, P.h * .6, P.h * .2, P.h * .95, mie(PAL.mapaj, PAL.pgrimb, .5), 9) end,
				rys = function(P)
					local w = P.t > .75 local x, y = P.w * .67, P.h * .94
					if w then daj(ogar(P.h * .72, floor(abs(sin(P.t * 2)) * 3) * 3, "tusz", "czer"), P.w * .68 + sin(P.t * 11), P.h * .82) end
					local d = P.t > .5 and P.t < 1.2 and sin(P.t * 70) * 3 or 0
					para(P, { P.w * .24, P.h * .98, 60, 3.2, w and "smieje" or "czaruje", P.t * 6 }, { x + d, y, 25, 4, "siedzi", P.t * 5, w and 1 or 0 }, 22, true)
					if P.t > .5 and P.t < .95 then blysk(x, y - 50 * P.k, 150 * P.k, 18, c(PAL.pgrimb), P.t * 3) end
					for i = 0, 9 do local a = i * .63 + P.t * 2 local r = (60 + i % 3 * 16) * P.k pk(x + cos(a) * r, y - 46 * P.k + sin(a) * r * .8, 5, 5, c(i % 2 == 0 and PAL.pgrimb or PAL.pgrimj)) end
				end,
				dym = { { "CERBERUS!", .4, .17, .29, .4, od = .2, r = "zly", mw = 190 }, { "...arf?", .86, .56, .74, .7, od = 1.5, mw = 110 } }, dz = { { "grom", .8, 1.2, .5 }, { "g_wilk", .4, 1.5, 1.5 } },
			},
		},
		{
			{ -- oddawaj psa
				sam = true, tlo = function(P)
					domy(P, P.h * .7, "noc", 500) ksiezyc(P.w * .61, P.h * .25, P.h * .1) chodnik(P, P.h * .7, CIEM, CIEMC) pk(P.w * .74, 0, P.w, P.h * .78, INK)
					for r = 0, 20 do for q = 0, 8 do pk(P.w * .74 + 4 + q * 42 + r % 2 * 21, r * 15, 39, 12, c(PAL.mapaj)) end end pk(P.w * .74 - 4, P.h * .76, P.w, 4, INK) pk(P.w * .74, P.h * .76 + 4, P.w, P.h, CIEM)
					blask(P.w * .2, P.h * .84, 20, P.h * .6, mie(PAL.fioletc, PAL.swiatlo, .55), 8) blask(P.w * .68, P.h * .9, 20, P.h * .3, mie(PAL.fioletc, PAL.swiatlo, .4), 7)
				end,
				rys = function(P)
					para(P, { P.w * .88, P.h * .94, -4, 2.8, "patrzy", P.t * 2 }, { P.w * .675, P.h * .96, -2, 2.8, "stoi", P.t * 9, 1 }, 14)
					tlum(P, { { "straznik", .04, .8, 1.6, 90, "stoi" }, { "rybak", .14, .8, 1.6, 90, "stoi" }, { "brama", .25, .81, 1.6, 90, "stoi" }, { "hydraulik", .06, .96, 1.9, 90, "gotowy" }, { "plotka1", .17, .97, 1.8, 90, "wskazuje" }, { "maly", .28, .98, 1.3, 90, "rece", 6, 5 }, { "sklep", .385, .97, 1.9, 90, "wskazuje" } })
					daj(kot(P, "dziad", 88, 2.2, P.t % 2 < 1 and "wskazuje" or "stoi", P.t * 3), P.w * .5, P.h * .97)
				end,
				dym = { { "Give back the dog!", .31, .13, .49, .46, od = .2, r = "krzyk", mw = 170 }, { "You HATE that dog!", .79, .16, .865, .4, od = 1, r = "zly", mw = 150 }, { "Yes. But he is OUR dog.", .22, .42, .375, .6, od = 1.8, mw = 150 } }, dz = { { "g_miech", .6, .8, .1 }, { "g_wilk", .4, 1.7, 2 } },
			},
			{ -- rozlana magia
				sam = true, tlo = function(P) domy(P, P.h * .66, "noc", 900) chodnik(P, P.h * .66, CIEM, CIEMC) blask(P.w * .2, P.h * .84, 30, P.h * .56, mie(PAL.fioletc, PAL.pgrimb, .5), 8) blask(P.w * .5, P.h * .9, 10, P.h * .3, mie(PAL.fioletc, PAL.pgrimb, .4), 7) end,
				rys = function(P)
					local v = P.t * 2
					-- ślad iskier
					for i = 0, 34 do local e = i / 34 local x = P.w * (.78 - e * .82) local y = P.h * (.82 + sin(i * 1.9) * .1 + e * .04) local s = 2 + (i + floor(P.t * 8)) % 4 if i % 4 == 0 then O.gwiazdka(floor(x), floor(y), s + 2, c(PAL.pgrimb)) else pk(x, y, s + 1, s + 1, c(i % 2 == 0 and PAL.pgrimb or PAL.pgrimj)) end end
					daj(kubel(P, 2.5, P.t * 7, true), P.w * .14, P.h * .9 - abs(sin(P.t * 8)) * 10) daj(kubel(P, 1.9, P.t * 7 + 1, true), P.w * .33, P.h * .8 - abs(sin(P.t * 8 + 1)) * 8)
					for i, q in { { .25, .99 }, { .38, .95 }, { .05, .99 }, { .46, .84 } } do local f = floor(P.t * 12 + i * 2) % 8 + 4 daj(raz(`szcz {f}`, function() return Be.szczur(92, f) end), P.w * q[1] + sin(P.t * 2 + i) * 8, P.h * q[2]) end
					para(P, { P.w * .85, P.h * .94, 96, 3, "ciagnie", P.t * 8 }, { P.w * .62, P.h * .97, 92, 2.6, "zapiera", P.t * 8, 1 }, 8)
				end,
				pod = { { "His magic spilled behind him. Everything it touched woke up angry.", "gl", mw = 280 } }, zz = { { "CLANG!", .3, .42, 4, PAL.pgrimb, od = .4 } }, dz = { { "puszka", 1.4, .7, .3 }, { "pisk", 1, .7, .5 }, { "g_smiechM", .6, 1, .9 } },
			},
			{ -- miecz
				tlo = function(P) mur(P, P.h * .74, PAL.fioletc, PAL.mapa) chodnik(P, P.h * .74, CIEM, CIEMC) blask(P.w * .55, P.h * .62, P.h * .16, P.h * .8, mie(PAL.fioletc, PAL.blyskj, .65), 8) end,
				rys = function(P)
					daj(pudlo(P, 3, 1), P.w * .2, P.h * .99) daj(kot(P, "dziadb", 62, 2.5, "siedzid", P.t), P.w * .22, P.h * .99 - 58 * P.k)
					local x, y = P.w * .57, P.h * .76 + sin(P.t * 2.4) * 4 blysk(x, y - 6, (64 + sin(P.t * 3) * 6) * P.k, 16, c(PAL.blyskj), P.t * .4) daj(miecz(P, 2.9, 64), x - 26 * P.k, y + 22 * P.k)
					daj(kot(P, "rudek", 0, 2.4, "daje", P.t * 3), P.w * .84, P.h * .98)
				end,
				dym = { { "I chased him. It cost me eight lives and one good knee.", .58, .15, .3, .36, od = .2, mw = 250 }, { "Your turn, kitten.", .6, .44, .33, .5, od = 1.3, mw = 180 } }, dz = { { "rzmiecz", .7, 1, 1.2 } },
			},
			{ -- ślady
				sam = true, tlo = function(P)
					dyw(P, 0, P.h * .6, { PAL.tusz, PAL.mapac, PAL.mapaj }) gwiazdy(P, 40, P.h * .4, 12) ksiezyc(P.w * .62, P.h * .24, P.h * .12)
					local X, Y = P.w * .62, P.h * .47
					pk(0, Y, P.w, P.h, CIEM)
					-- dwa rzędy ciemnych domów schodzą się w oddali
					for q = -1, 1, 2 do for i = 0, 4 do
						local a, b = ({ 1, .56, .32, .18, .1 })[i + 1], ({ .56, .32, .18, .1, .05 })[i + 1] local u, v = X + q * P.w * .62 * a, X + q * P.w * .62 * b local h = ({ .5, .62, .44, .58, .5 })[i + 1] * P.h * 1.2
						pole({ { u, Y + P.h * .46 * a }, { v, Y + P.h * .46 * b }, { v, Y - h * b }, { u, Y - h * a } }, INK) pole({ { u - q * 3, Y + P.h * .46 * a - 3 }, { v + q * 2, Y + P.h * .46 * b - 2 }, { v + q * 2, Y - h * b + 4 }, { u - q * 3, Y - h * a + 4 } }, mie(({ PAL.cegla, PAL.tynk, PAL.fioletc })[(i + (q + 1)) % 3 + 1], PAL.mapac, .62))
						for r = 0, 2 do for s = 0, 1 do local e = .28 + s * .44 local m, g = a + (b - a) * e, a + (b - a) * (e + .2) local o, p_ = X + q * P.w * .62 * m, X + q * P.w * .62 * g local j = .12 + r * .3 pole({ { o, Y - h * m * (.86 - j) }, { p_, Y - h * g * (.86 - j) }, { p_, Y - h * g * (.66 - j) }, { o, Y - h * m * (.66 - j) } }, c(PAL.tusz)) end end
					end end
					for i = 4, 1, -1 do local a = ({ .82, .44, .25, .14 })[i] for q = -1, 1, 2 do latarnia(X + q * P.w * .4 * a, Y + P.h * .44 * a, P.h * .8 * a, false, 1.5 * a) end end
				end,
				rys = function(P)
					local X, Y = P.w * .62, P.h * .47
					-- ślady kota i psa, coraz mniejsze
					for i = 0, 11 do local e = (1 - i / 12) ^ 1.7 local k = .25 + e * 1.5 local j = P.t * 3 % 12 local s = abs(i - j) < 1.2 and c(PAL.blyskj) or c(PAL.zloto) local x, y = X + (P.w * -.1) * e + sin(i * .8) * 26 * e, Y + P.h * .5 * e lapka(x + (i % 2 == 0 and -9 or 9) * k, y, k * P.k, s, false) lapka(x + (i % 2 == 0 and 22 or 40) * k, y + 5 * k, k * P.k * .9, s, true) end
					oczy(X - 12, Y - P.h * .055, 3, P.t, 1, c(PAL.pgrimb)) O.gwiazdka(floor(X + 12), floor(Y - 2), 3 + floor(sin(P.t * 5) * 1.5), c(PAL.zloto))
					daj(kot(P, "rudekm", 180, 2.5, "uniesiony", P.t * 3), P.w * .34, P.h * .97)
				end,
				pod = { { "Follow the paw prints. Bring back the light.", "gl" }, { "And bring back that silly dog.", "dp", od = 1 } }, dz = { { "g_wiatr", .7, .9 }, { "rzmiecz", .5, 1, .3 }, { "g_wilk", .2, 1.9, 1.4 } },
			},
		},
	} }
end
