--!native
--!optimize 2
-- CERBERUS, etap 1: rządzi SPIKE, głowa wściekła i ognista.
-- Zwykły atak: kłapie, a kto da się złapać, tym potrząsa jak szmacianą zabawką. Jego pomysł: farba z paszczy goni kotka po podłodze i zostawia lont, po którym zaraz pobiegnie ogień. Lont kończy się tam, gdzie był kotek, więc można doprowadzić go z powrotem pod łapy Spike'a.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Pie4n)
local sin, cos, abs, pi, max, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.floor
local PAP, CZ, CZJ, CZC, ISK, ZL = PAL.papier, PAL.i0law, PAL.i0lawj, PAL.i0lawc, PAL.i0iskr, PAL.i5zlo
local ISKR, BRU = { ISK, CZJ, CZ }, { PAL.i5mur, PAL.i5murj, PAL.i5murc }
local E = {}
function E.start(N, B)
	local G, Be, los, sypnij, poc, obrot = N.G, N.Be, N.los, N.sypnij, N.poc, N.obrot
	local cCZ, cISK = O.c(CZJ), O.c(ISK)
	local S = {}
	local U = Na.boss({ N = N, S = S, ZA = "i5klapie", SILA = { 1, 1.08, 1.16 }, odp = { .7, .5, .35 },
		POPIS = { { "i5lont", "i5kopie", "i5hotdog" }, { "i5hotdog", "i5lont", "i5tup", "i5kopie" }, { "i5lont", "i5tup", "i5hotdog", "i5kopie" } },
		przed = function() B.lont = nil end,
		gniew = function(w, fa) G.dzwiek("g_lew", 1.2, .8) G.dzwiek("wielkie", 1, .8) G.wstrzas(11) G.krag(w.x, w.y, 8, .6) sypnij(w.x, w.y, 3.4, 50, ISKR, 11) Na.nap(fa == 3 and "SPIKE IS BOILING!" or "SPIKE IS STEAMING MAD!", CZJ) end,
		idz = function(w, dt, dx, dy, d) obrot(w, G.cel(w, dx, dy), 240 * dt) if d > 5.6 then w.stan = "idzie" N.gonKota(w, dx, dy, 6, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end end })
	local stan, wolny, oglusz, sila = U.stan, U.wolny, U.oglusz, U.sila
	local function pysk(w, r) local x, y = G.kier(w.rot) return w.x + x * (r or 4), w.y + y * (r or 4) end
	-- CHEW TOY: kłapnięcie; złapany kotek lata na boki, a potem leci w siną dal
	function S.i5klapie(w, dt, dx, dy, d, q, fa)
		local te = .66 - fa * .05
		if not w.bum then w.bum = true q.ile += 1 q.ug, q.hp0 = nil, nil G.dzwiek("g_borsuk", .8, .7) end
		if w.t < te then obrot(w, G.cel(w, dx, dy), 480 * dt) if d > 5 then N.gonKota(w, dx, dy, 6.4, dt) else w.kx, w.ky = 0, 0 end
		elseif not q.ug then
			q.ug = true w.kx, w.ky = 0, 0
			Be.stozek(w.x, w.y, w.rot, 36, 7.4, .46, sila(w, 19, 24), w, function() local x, y = pysk(w, 5) G.dzwiek("g_p5klap", 1.1, .7) G.wstrzas(4) sypnij(x, y, 1.4, 10, ISKR, 6) end, { od = .6 }) q.hp0 = G.kot.hp + (G.kot.os or 0)
		else
			w.kx, w.ky = 0, 0
			if w.t > te + .5 and q.hp0 then
				local zl = G.kot.hp > 0 and G.kot.hp + (G.kot.os or 0) < q.hp0 - 2 and d < 8.4 and G.kot.anim ~= "zryw" and not G.kot.scena q.hp0 = nil
				if zl then stan(w, "i5trzepie") return end
			end
		end
		if w.t > te + .95 then if q.ile < fa then stan(w, "i5klapie") else wolny(w) end end
	end
	function S.i5trzepie(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 local kot = G.kot
		if not w.bum then w.bum = true q.tik = 0 Na.nap("CHEW TOY!", CZJ) end
		local x, y = G.kier(w.rot) local b = sin(w.t * 21) * 1.5 local X, Y = w.x + x * 4.6 - y * b, w.y + y * 4.6 + x * b
		if kot.hp > 0 and w.t < 1 then if not G.zajete(X, Y) then kot.x, kot.y = X, Y end kot.vx, kot.vy = 0, 0 kot.niet = max(kot.niet or 0, .1) end
		q.tik -= dt if q.tik < 0 then q.tik = .15 G.dzwiek("szmata", .8, 1.1 + los(0, .3)) sypnij(X, Y, .8, 3, { PAP, CZJ }, 5) end
		if w.t > 1 then kot.niet = 0 G.boli(sila(w, 12, 16), x, y, 17, w, "podrzut") G.dzwiek("rzut", 1, .8) q.ile = 9 wolny(w, 1.1) end
	end
	-- THE FUSE: lont, który goni kotka
	function S.i5lont(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		local te = 2.5 + fa * .25
		if not w.bum then w.bum = true B.lont = { p = {}, w = w } q.pal = nil q.px, q.py = pysk(w, 3.8) q.kat_ = nil q.tik = 0 G.dzwiek("g_wdech", 1, .8) Na.baner("THE FUSE!", "lead the paint back to him", CZJ) end
		local l = B.lont if not l then wolny(w) return end
		if w.t < .5 then obrot(w, G.cel(w, dx, dy), 420 * dt) q.px, q.py = pysk(w, 3.8) return end
		if w.t < te + .5 then
			-- pędzel z ognia: skręca za kotkiem, ale trochę ociężale
			local kx, ky = G.kot.x + G.zx(w, .1) - q.px, G.kot.y + G.zy(w, .1) - q.py local a = math.atan2(ky, kx) q.kat_ = q.kat_ or a local r = (a - q.kat_ + pi) % (2 * pi) - pi q.kat_ += math.clamp(r, -4.6 * dt, 4.6 * dt)
			local v = 8.4 + fa * .4 if kx * kx + ky * ky > .5 then q.px += cos(q.kat_) * v * dt q.py += sin(q.kat_) * v * dt end q.px, q.py = Na.przytnij(w, q.px, q.py, 17.2)
			obrot(w, G.kat(q.px - w.x, q.py - w.y), 500 * dt)
			local o = l.p[#l.p] if not o or (o[1] - q.px) ^ 2 + (o[2] - q.py) ^ 2 > 1.21 then table.insert(l.p, { q.px, q.py }) end
			q.tik -= dt if q.tik < 0 then q.tik = .16 G.dzwiek("ogien", .5, 1.3) sypnij(q.px, q.py, .6, 3, ISKR, 5) end
		elseif not q.pal then
			q.pal = w.t local n = #l.p G.dzwiek("g_syk", 1, 1.3) l.start = G.czas() + .3 l.co = .052 -- ogień biegnie od jego paszczy
			for i, p in l.p do if i % 2 == 1 or i == n then Be.strefa(p[1], p[2], 1.5, .3 + i * l.co + .12, sila(w, 19, 24), w, function(x, y) sypnij(x, y, .9, 5, ISKR, 7) Na.obraz(N, w, "i5plom", x, y, 0, .55, function(o_) return floor(o_.t * 10) % 2 end) if i % 6 == 1 then G.dzwiek("ogien", .7, 1) end end, cCZ) end end
			local k = l.p[n] or { w.x, w.y } q.kx, q.ky = k[1], k[2] q.kon = .3 + n * l.co + .4
			Be.strefa(k[1], k[2], 4.6, q.kon, sila(w, 23, 28), w, function(x, y) G.dzwiek("wybuch", 1.2, .8) G.dzwiek("wielkie", .8, 1) G.wstrzas(9) G.krag(x, y, 6, .5) sypnij(x, y, 3, 44, ISKR, 11) end)
		elseif w.t > q.pal + q.kon + .05 then
			B.lont = nil
			if (q.kx - w.x) ^ 2 + (q.ky - w.y) ^ 2 < 5.4 ^ 2 then Na.baner("HE COOKED HIMSELF!", "smells like hot dog", ISK) G.dzwiek("g_p5kaszel", 1.1, .8) G.dzwiek("poziom", .8, 1.2) sypnij(w.x, w.y, 3, 40, { PAL.i5nin, PAL.i5ninj, CZ }, 9) oglusz(w, 3.8) else wolny(w, .5) end
		else obrot(w, G.cel(w, dx, dy), 200 * dt) end
	end
	-- jedna płonąca parówka: leci łukiem, pada i skwierczy na oba końce (rzuca nimi też trzeci etap)
	function B.parowka(w, X, Y, si)
		local x0, y0 = pysk(w, 3.6) X, Y = Na.przytnij(w, X, Y, 16.4) local a = floor(los(0, 7.99)) * 22.5 G.dzwiek("g_pop", .9, .7) G.dzwiek("rzut", .6, .9)
		table.insert(poc, { typ = "i5hotd", x = x0, y = y0, z = 3.4, X0 = x0, Y0 = y0, X = X, Y = Y, t = 0, dl = .85, kto = w, fr = function(p) return floor(p.t * 12) % 8 end, po = function(u, v)
			sypnij(u, v, 1, 8, ISKR, 6) G.dzwiek("szmata", .6, .8) local c, s = G.kier(a) table.insert(poc, { typ = "i5hotd", x = u, y = v, z = .05, t = 0, dl = .85, stoi = true, kto = w, fr = function() return 8 + floor(a / 22.5) end })
			Be.pas(u - c * 4.4, v - s * 4.4, a, 8.8, .95, .8, si(w, 20, 25), w, function() G.dzwiek("ogien", .8, 1.1) for k = -1, 1, 2 do Na.obraz(N, w, "i5plom", u + c * k * 2.8, v + s * k * 2.8, 0, .5, function(o_) return floor(o_.t * 10) % 2 end) sypnij(u + c * k * 3, v + s * k * 3, .9, 6, ISKR, 8) end end, { kolor = cCZ })
		end })
		Be.strefa(X, Y, 1.5, .85, si(w, 18, 23), w)
	end
	-- HOT DOGS: cała seria parówek
	function S.i5hotdog(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 340 * dt)
		if not w.bum then w.bum, q.nr_ = true, 0 G.dzwiek("g_brzuch", 1, .8) Na.nap("HOT DOGS!", ISK) end
		local n = 5 + fa
		if q.nr_ < n and w.t > .55 + q.nr_ * .27 then
			q.nr_ += 1 local X, Y = G.za(w, .4) if q.nr_ % 3 ~= 1 then X += los(-6, 6) Y += los(-6, 6) end B.parowka(w, X, Y, sila)
		end
		if w.t > .55 + n * .27 + 1.7 then wolny(w, .4) end
	end
	-- BIG FEET: lewa, prawa, lewa, prawa... każda łapa trzęsie swoją połową areny, a na koniec obie naraz
	function S.i5tup(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.nr_, q.str = true, 0, los(0, 1) < .5 and 1 or -1 Na.nap("BIG FEET!", ZL) end if w.t < .4 then obrot(w, G.cel(w, dx, dy), 400 * dt) end
		local n = 3 + fa
		if q.nr_ < n and w.t > .55 + q.nr_ * .62 then
			q.nr_ += 1 local kon = q.nr_ == n local s = q.nr_ % 2 == 0 and q.str or -q.str q.lapa = s local x, y = G.kier(w.rot + s * 30) x, y = w.x + (kon and 0 or x * 2.6), w.y + (kon and 0 or y * 2.6)
			G.dzwiek("uderzenie", 1.1, kon and .6 or .8) G.wstrzas(kon and 9 or 5) sypnij(x, y, 1.8, kon and 26 or 12, BRU, 8)
			Be.fala(x, y, 1, 17, 9.4 + fa * .5, sila(w, 18, 23), w, kon and { kolor = cISK } or { kolor = cCZ, rot = w.rot + s * 84, luk = 88 })
		end
		if w.t > .55 + n * .62 + .7 then wolny(w, .4) end
	end
	-- DIGGING: odwraca się tyłem i kopie; ziemia i kości lecą spod ogona. Na koniec wykopuje wielką kość i przez chwilę nic innego go nie obchodzi
	function S.i5kopie(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		local n = 6 + fa
		if not w.bum then w.bum, q.nr_, q.gnat = true, 0, nil G.dzwiek("grzeb", 1, .8) Na.nap("HE IS DIGGING!", ZL) end
		if q.nr_ < n then obrot(w, G.cel(w, dx, dy) + 180, (q.nr_ == 0 and 520 or 60) * dt) end
		if q.nr_ < n and w.t > .7 + q.nr_ * .3 then
			q.nr_ += 1 G.dzwiek("grzeb", .9, los(.8, 1.1)) G.wstrzas(1.5) local pol = q.nr_ % 2 * 9
			for i = -2, 2 do local x, y = G.kier(w.rot + 180 + i * 18 + pol - 4.5) table.insert(poc, { typ = "i5gruda", x = w.x + x * 2.6, y = w.y + y * 2.6, z = 1, vx = x * 11, vy = y * 11, t = 0, dl = 1.7, dmg = sila(w, 15, 20), kto = w, r = .85, fr = function(p) return ((i + q.nr_) % 3 == 0 and 4 or 0) + floor(p.t * 10) % 4 end }) end
			local x, y = G.kier(w.rot) sypnij(w.x + x * 3, w.y + y * 3, 1.2, 6, BRU, 6)
		end
		if q.nr_ >= n and not q.gnat and w.t > .7 + n * .3 + .1 then q.gnat = w.t w.rot = 45 Na.nap("OOH! A BONE!", ZL) G.dzwiek("g_p5znak", 1, 1.3) G.dzwiek("g_piskK", .8, 1.2) Na.obraz(N, w, "i5gnat", w.x + 2.6, w.y - 2.6, 1.6, 1.7, function(p) p.z = 1.6 + abs(sin(p.t * 7)) * .8 return floor(p.t * 7) % 2 end) end
		if q.gnat and w.t > q.gnat + 1.8 then wolny(w, .4) end
	end
	N.RU_.i5cer = U.mysl
end
-- lont na podłodze: farba, a po podpaleniu iskra, która po niej biegnie
function E.podloga(ekran, B, G)
	local l = B.lont if not l or #l.p == 0 then return end if l.w.hp <= 0 or l.w.stan ~= "i5lont" then B.lont = nil return end
	local u = l.start and (G.czas() - l.start) / l.co or -1
	local od = max(1, floor(u) + 1)
	for faza = 1, 3 do
		local gr, k = ({ 11, 9, 5 })[faza], O.c(({ PAL.tusz, CZC, CZ })[faza]) local X0, Y0 = nil, nil
		for i = od, #l.p do local X, Y = ekran(l.p[i][1], l.p[i][2]) if X0 then O.rysa(X0, Y0, X, Y, gr, k) end X0, Y0 = X, Y end
	end
	-- jasne krople na farbie, a na końcu lontu iskra
	for i = od, #l.p do local X, Y = ekran(l.p[i][1], l.p[i][2]) if i % 2 == 0 then O.rysa(X, Y, X + 1, Y, 3, O.c(l.start and ISK or CZJ)) end if i == od and l.start and u > 0 then O.rysa(X, Y, X, Y, 9, O.c(ISK)) O.rysa(X, Y, X, Y, 5, O.c(PAP)) end end
end
return E
