--!native
--!optimize 2
-- CERBERUS, etap 3: rządzi OLD GROWL, głowa stara i mądra. Dwie pierwsze śpią, ale śnią: SPIKE o hot dogach, DROOLER o kałużach.
-- Zwykły atak: szczeknięcie, które widać jako ścianę liter z cienia. Jego pomysł: siada przed portalem i wyje, a portal otwiera się coraz szerzej, dopóki kotek nie zatrzaśnie trzech kłódek.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Pie4n)
local sin, cos, pi, max, min, floor = math.sin, math.cos, math.pi, math.max, math.min, math.floor
local PAP, CZJ, ISK, SL, SLJ, FI, FIJ, DUJ, ZL, NIE = PAL.papier, PAL.i0lawj, PAL.i0iskr, PAL.i5sli, PAL.i5slij, PAL.i5fio, PAL.i5fioj, PAL.i0duszj, PAL.i5zlo, PAL.i5nie
local CIE, ISKR, MOK, NIEB = { FI, FIJ, PAL.i5nin }, { ISK, CZJ, PAL.i0law }, { SL, SLJ, PAL.i5slic }, { NIE, PAL.i5niej, PAL.i5tra }
local E = {}
E.PO = { -12, 12 } -- portal, licząc od środka areny
local WOOF = { 0, 1, 1, 2, 3 }
function E.start(N, B)
	local G, Be, los, sypnij, poc, obrot = N.G, N.Be, N.los, N.sypnij, N.poc, N.obrot
	local cFI, cCZ, cSL, cNI = O.c(FIJ), O.c(CZJ), O.c(SL), O.c(NIE)
	local PIECZ = require(script.Parent.Pie5).PIECZ
	local S = {}
	local function kladki(w) for _, v in G.wrogowie do if v.typ == "i5klod" and v.pan == w and v.hp > 0 then Na.zgas(G, v) end end B.zam = nil end
	local U = Na.boss({ N = N, S = S, ZA = "i5szczek", SILA = { 1.1, 1.18, 1.26 }, odp = { .7, .5, .35 },
		POPIS = { { "i5wycie", "i5sny", "i5owce" }, { "i5owce", "i5wycie", "i5sny" }, { "i5trojka", "i5wycie", "i5owce", "i5sny" } },
		przed = function(w) kladki(w) B.port = 1 end, wstal = function() B.zam = nil B.port = 1 end,
		gniew = function(w, fa) G.dzwiek("g_wycie", 1.2, .6) G.dzwiek("g_upior", 1, .5) G.wstrzas(11) G.krag(w.x, w.y, 9, .7) sypnij(w.x, w.y, 3.4, 60, CIE, 11) Na.nap(fa == 3 and "NOW HE IS AWAKE!" or "GET OFF MY LAWN!", FIJ) end,
		idz = function(w, dt, dx, dy, d) obrot(w, G.cel(w, dx, dy), 220 * dt) if d > 7 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.6, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end end })
	local stan, wolny, oglusz, sila = U.stan, U.wolny, U.oglusz, U.sila
	-- WOOF: pięć liter w rządku; między nimi można przejść
	function B.hau(w, a, prz, si)
		local x, y = G.kier(a) local u, v = -y, x if u + v < 0 then u, v = -u, -v end
		G.dzwiek("g_wilk", 1.3, .5) G.dzwiek("g_borsuk", .8, .5) G.wstrzas(5) sypnij(w.x + x * 3.4, w.y + y * 3.4, 1.4, 14, CIE, 7)
		for i = 1, 5 do local o = (i - 3) * 3.3 + prz table.insert(poc, { typ = "i5lit", x = w.x + x * 3.4 + u * o, y = w.y + y * 3.4 + v * o, z = .1, vx = x * 10.4, vy = y * 10.4, t = 0, dl = 2.7, dmg = si(w, 19, 24), kto = w, r = 1.1, fr = function(p) return WOOF[i] * 2 + floor(p.t * 12) % 2 end }) end
	end
	function S.i5szczek(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 local te = q.ile > 1 and .5 or .6
		if not w.bum then w.bum = true q.ile += 1 q.ug = nil if q.ile == 1 then q.str = los(0, 1) < .5 and 1 or -1 G.dzwiek("g_borsuk", .7, .5) end end
		if w.t < te then obrot(w, G.cel(w, dx, dy), 520 * dt) elseif not q.ug then q.ug = w.t B.hau(w, w.rot, q.ile % 2 == 0 and 1.65 * q.str or 0, sila) end
		if q.ug and w.t > q.ug + .38 then if q.ile < fa + 1 then stan(w, "i5szczek") else wolny(w) end end
	end
	-- THE GATE IS OPENING: wycie, wiatr z tamtej strony i trzy kłódki
	function S.i5wycie(w, dt, dx, dy, d, q, fa)
		local X, Y = w.dx - 8.2, w.dy + 8.2
		if not w.bum then w.bum = true q.sia, q.nr_, q.v, q.zam, q.bur = nil, 0, {}, 0, nil Na.baner("THE GATE IS OPENING!", "slam the three locks shut", NIE) G.dzwiek("g_p5brama", 1, .7) end
		if not q.sia then
			local a, b = X - w.x, Y - w.y obrot(w, G.kat(a, b), 700 * dt) if a * a + b * b > 1.6 and w.t < 2 then N.gonKota(w, a, b, 13, dt) return end
			q.sia = w.t w.kx, w.ky, w.rot = 0, 0, 45 B.zam = {}
			for i, p in PIECZ do local v = N.przywolaj(w, 1, "i5klod") if v then v.x, v.y = w.dx + p[1], w.dy + p[2] v.dx, v.dy, v.el, v.rot = v.x, v.y, nil, 45 v.mhp = max(300, w.mhp * .02) v.hp = v.mhp q.v[i] = v sypnij(v.x, v.y, 1.4, 20, { ZL, ISK, PAP }, 7) G.dzwiek("g_p5lancuch", .8, .8 + i * .15) end end
			return
		end
		w.kx, w.ky, w.rot = 0, 0, 45 local t = w.t - q.sia
		-- zatrzaśnięte kłódki
		for i, v in q.v do if v.hp <= 0 and not B.zam[i] then B.zam[i] = { v.dx, v.dy, G.czas() } q.zam += 1 G.dzwiek("g_p5klap", 1.2, .9 + q.zam * .12) G.dzwiek("rzmetal", 1, .8) G.wstrzas(6) G.krag(v.dx, v.dy, 3.4, .4) sypnij(v.dx, v.dy, 1.4, 26, { ZL, ISK, PAP }, 8) Na.nap("CLICK!", ZL) end end
		if q.zam >= 3 then B.port = 0 Na.sprzataj(Be, w) G.dzwiek("g_p5brama", 1.3, .5) G.dzwiek("wielkie", 1.1, .7) G.dzwiek("poziom", .9, 1.1) G.wstrzas(12) sypnij(w.dx + E.PO[1], w.dy + E.PO[2], 3, 50, NIEB, 10) Na.baner("GATE SHUT!", "right on his tail", ZL) oglusz(w, 5) return end
		-- każde wycie otwiera portal szerzej
		local co = 1.9 - fa * .1
		if not q.bur and q.nr_ < 7 and t > .7 + q.nr_ * co then
			q.nr_ += 1 B.port = min(3, 1 + floor(q.nr_ / 2)) G.dzwiek("g_wycie", 1.1, .8 - q.nr_ * .03) G.dzwiek("g_wiatr", 1, .8) G.wstrzas(4) G.krag(w.x, w.y, 5 + q.nr_, .6)
			local x0, y0 = w.dx + E.PO[1], w.dy + E.PO[2] local a = G.kat(w.x + dx - x0, w.y + dy - y0) local n = 2 + floor((q.nr_ + fa) / 2)
			for i = -n, n do local r = a + i * 13 + los(-3, 3) local x, y = G.kier(r) local rz, v = floor(los(0, 5.99)), los(8.4, 10.4) table.insert(poc, { typ = "i5rzecz", x = x0 + x * 1.5, y = y0 + y * 1.5, z = 1, vx = x * v, vy = y * v, t = -math.abs(i) * .05, dl = 3.8, dmg = sila(w, 16, 21), kto = w, r = .9, fr = function(p) return rz * 4 + floor(max(0, p.t) * 8) % 4 end }) end
			sypnij(x0, y0, 2.4, 16, NIEB, 9)
		end
		-- za wolno: portal dmucha na całą arenę
		if t > .7 + 7 * co and not q.bur then
			q.bur = w.t Na.baner("TOO SLOW!", "the cat world sneezes", NIE) G.dzwiek("g_wdech", 1.2, .6)
			for k = 0, 1 do for i = -2, 2 + k do local a = 45 + i * 16 - k * 8 Be.pas(w.dx + E.PO[1], w.dy + E.PO[2], a, 34, 1.7, 1.2 + k * .9, sila(w, 26, 32), w, i == 0 and function() G.dzwiek("g_p5grzmot", 1, 1) G.dzwiek("g_wiatr", 1.3, 1.2) G.wstrzas(8) for r = 6, 30, 6 do local x, y = G.kier(45) sypnij(w.dx + E.PO[1] + x * r, w.dy + E.PO[2] + y * r, 4, 8, NIEB, 9) end end or nil, { kolor = cNI }) end end
		end
		if q.bur and w.t > q.bur + 2.6 then kladki(w) B.port = 1 wolny(w, .6) end
	end
	function N.RU_.i5klod(w, dt)
		w.t += dt w.kx, w.ky, w.stan = 0, 0, "stoi"
		if not w.pan or w.pan.hp <= 0 or w.pan.stan ~= "i5wycie" then sypnij(w.x, w.y, 1.2, 14, { ZL, PAP, FIJ }, 6) Na.zgas(G, w) end
	end
	-- COUNTING SHEEP: rzędy owiec skaczą przez arenę; każda ląduje twardo
	function S.i5owce(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 local HO, SK = .52, 3.7
		if not w.bum then
			w.bum = true q.ow = {} Na.baner("COUNTING SHEEP...", "mind the landing", DUJ) G.dzwiek("g_owca", 1, .8) q.be = 0
			for fala = 0, fa > 1 and 1 or 0 do
				local a = ({ 135, 315, 45 })[floor(los(1, 3.99))] if fala == 1 then a = q.kie + 90 end q.kie = a local x, y = G.kier(a)
				for j = -3, 3 do
					local o = { x = w.dx - x * 18.5 - y * j * 4.7, y = w.dy - y * 18.5 + x * j * 4.7, a = x, b = y, t0 = .9 + fala * 2.7 + (j % 2) * HO * .5 + math.abs(j) * .12, n = 1 } table.insert(q.ow, o)
					local k8 = floor(a / 45 + .5) % 8 Na.obraz(N, w, "i5owca", o.x, o.y, 0, HO * 10, function(p) local u = max(0, p.t) / HO local k = floor(u) local e = u - k p.x, p.y, p.z = o.x + x * SK * u, o.y + y * SK * u, sin(e * pi) * 2.6 return k8 * 3 + (e < .16 and 2 or e > .8 and 0 or 1) end).t = -o.t0
				end
			end
		end
		obrot(w, 45, 400 * dt)
		for _, o in q.ow do while o.n <= 10 and w.t > o.t0 + o.n * HO - .92 do
			local X, Y = o.x + o.a * SK * o.n, o.y + o.b * SK * o.n if Na.wArenie(w, X, Y, 18) then Be.strefa(X, Y, 1.45, max(.1, o.t0 + o.n * HO - w.t), sila(w, 19, 24), w, function(u, v) sypnij(u, v, .9, 5, { PAL.i5chm, DUJ }, 5) end, cFI) end o.n += 1
		end end
		if w.t > .9 and floor((w.t - .9) / HO) > q.be then q.be = floor((w.t - .9) / HO) G.dzwiek("cialo", .7, 1) if q.be % 3 == 1 then G.dzwiek("g_owca", .7, .8 + q.be * .05) end end
		if w.t > .9 + HO * 10 + (fa > 1 and 2.7 or 0) - .6 then wolny(w, .4) end
	end
	-- SWEET DREAMS: śpiące głowy chrapią tym, co im się śni; dymek mówi, co zaraz będzie
	local function wachlarz(w, a, dl) for i = -3, 3 do local r = a + i * 25 Be.pas(w.x, w.y, r, 17, 1.05, dl, sila(w, 21, 26), w, function() local x, y = G.kier(r) if i == 0 then G.dzwiek("ogien", 1.1, .8) G.dzwiek("wybuch", .7, 1.2) G.wstrzas(4) end for k = 4, 16, 4 do Na.obraz(N, w, "i5plom", w.x + x * k, w.y + y * k, 0, .4, function(p) return floor(p.t * 10) % 2 end) sypnij(w.x + x * k, w.y + y * k, .6, 3, ISKR, 7) end end, { od = 2.6, kolor = cCZ }) end end
	function S.i5sny(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 160 * dt)
		if not w.bum then w.bum, q.nr_, q.kto_ = true, 0, los(0, 1) < .5 and 1 or 2 Na.baner("SWEET DREAMS!", "watch the bubble, not the dog", DUJ) G.dzwiek("g_brzuch", .8, .6) end
		local n = 3 + fa local co = 1.5 - fa * .1
		if q.nr_ < n and w.t > .7 + q.nr_ * co then
			q.nr_ += 1 q.kto_ = q.nr_ % 3 == 0 and q.kto_ or 3 - q.kto_ local k = q.kto_ local r = math.rad(w.rot) G.dzwiek("g_p5wdech", .8, .6) G.dzwiek("g_borsuk", .6, .45)
			Na.obraz(N, w, "i5sen", w.x + cos(r) * (k == 1 and -2.6 or 2.6), w.y + sin(r) * (k == 1 and -2.6 or 2.6), 6.6, 1.15, function(p) p.z = 6.6 + min(1, p.t * 4) * .8 return (k - 1) * 2 + floor(p.t * 6) % 2 end)
			if k == 1 then wachlarz(w, G.cel(w, dx, dy) + (q.nr_ % 2 == 0 and 12.5 or 0), 1.1)
			else for i = 1, 5 + fa do local X, Y = G.za(w, .5) if i > 1 then local a, ro = i * 2.4 + w.t, 3.6 + i % 3 * 1.9 X += cos(a) * ro Y += sin(a) * ro end X, Y = Na.przytnij(w, X, Y, 17) Be.strefa(X, Y, 2, 1.1, sila(w, 20, 25), w, function(u, v) sypnij(u, v, 1.5, 12, MOK, 7) if i < 3 then G.dzwiek("g_plusk", .9, .8) end if i % 2 == 1 then Be.kaluza(u, v, 1.7, 2.6, { dmg = sila(w, 5, 7), ef = "lep", kolor = cSL }) end end, cSL) end end
		end
		if w.t > .7 + n * co + .5 then wolny(w, .4) end
	end
	-- ALL THREE OF US: budzą się wszystkie naraz i każda robi swoje, jedna po drugiej, coraz szybciej
	local KOL = { 1, 2, 3, 1, 2, 3, 3 }
	function S.i5trojka(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.nr_, q.kie_ = true, 0, 1 Na.baner("ALL THREE OF US!", "even the sleepy ones", ISK) G.dzwiek("g_wilk", 1.2, .7) G.dzwiek("g_lew", 1, .8) G.wstrzas(8) q.nast_ = .9 end
		obrot(w, G.cel(w, dx, dy), 460 * dt)
		if q.nr_ < #KOL and w.t > q.nast_ then
			q.nr_ += 1 local k = KOL[q.nr_] q.kie_ = k q.nast_ = w.t + 1.05 - q.nr_ * .05 q.cz = w.t
			if k == 1 then for i = 1, 4 do local X, Y = G.za(w, .4) if i > 1 then X += los(-6, 6) Y += los(-6, 6) end B.parowka(w, X, Y, sila) end elseif k == 2 then B.liz(w, G.cel(w, dx, dy), sila) else B.hau(w, G.cel(w, dx, dy), q.nr_ % 2 * 1.65, sila) end
		end
		if q.nr_ >= #KOL and w.t > q.nast_ + .5 then Na.nap("THAT WAS A LOT OF WORK...", DUJ) oglusz(w, 2.6) end
	end
	N.RU_.i5cer3 = U.mysl
end
-- cień pod literami i zatrzaśnięte kłódki
function E.podloga(ekran, B, poc)
	for _, p in poc do if p.typ == "i5lit" and p.t > 0 then local X, Y = ekran(p.x, p.y) O.krag(X, Y, 1.5, .5, O.c(PAL.i5nin)) O.krag(X, Y, .9, .5, O.c(PAL.i5nin)) end end
end
return E
