--!native
--!optimize 2
-- CERBERUS, etap 2: rządzi DROOLER, głowa głupkowata i pełna śliny.
-- Zwykły atak: liźnięcie przez całą arenę. Jego pomysł: kałuże śliny są lustrami, z których wyskakują kocie demony, a on sam biega za kotkiem i ślizga się na własnej ślinie prosto w ścianę.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Pie4n)
local sin, cos, abs, max, min, floor = math.sin, math.cos, math.abs, math.max, math.min, math.floor
local SL, SLJ, SLC, ROZ, ZL = PAL.i5sli, PAL.i5slij, PAL.i5slic, PAL.i5roz, PAL.i5zlo
local MOK, BRU, DEM = { SL, SLJ, SLC }, { PAL.i5mur, PAL.i5murj, PAL.i5murc }, { PAL.i0law, PAL.i0lawj, SLJ }
local E = {}
function E.start(N, B)
	local G, Be, los, sypnij, poc, obrot = N.G, N.Be, N.los, N.sypnij, N.poc, N.obrot
	local cSL, cRO = O.c(SL), O.c(ROZ)
	local S = {}
	local U = Na.boss({ N = N, S = S, ZA = "i5lize", SILA = { 1.05, 1.12, 1.2 }, odp = { .7, .5, .35 },
		POPIS = { { "i5kaluze", "i5banki", "i5smigla" }, { "i5smigla", "i5kaluze", "i5oddech", "i5banki" }, { "i5kaluze", "i5smigla", "i5banki", "i5oddech" } },
		przed = function() B.jez, B.smig = nil, nil end,
		gniew = function(w, fa) G.dzwiek("g_wilk", 1.1, .8) G.dzwiek("g_slina", 1.2, .7) G.wstrzas(8) sypnij(w.x, w.y, 3.4, 60, MOK, 11) Na.nap(fa == 2 and "HE IS SO HAPPY!" or "TOO MUCH DROOL!", SLJ) end,
		idz = function(w, dt, dx, dy, d) obrot(w, G.cel(w, dx, dy), 260 * dt) if d > 6 then w.stan = "idzie" N.gonKota(w, dx, dy, 6.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end end })
	local stan, wolny, oglusz, sila = U.stan, U.wolny, U.oglusz, U.sila
	local function pysk(w, r) local x, y = G.kier(w.rot) return w.x + x * (r or 3.6), w.y + y * (r or 3.6) end
	local function kal(x, y, r, dl, w) Be.kaluza(x, y, r, dl, { dmg = sila(w, 5, 7), ef = "lep", kolor = cSL }) end
	-- jedno liźnięcie w stronę a (liże też w trzecim etapie)
	function B.liz(w, a, si)
		Be.pas(w.x, w.y, a, 26, 1.25, .56, si(w, 22, 28), w, function() B.jez = { w = w, a = a, t = G.czas(), dl = 26 } G.dzwiek("g_slina", 1.2, .8) G.dzwiek("g_lopot", .7, .7) local x, y = G.kier(a) for r = 4, 24, 4 do sypnij(w.x + x * r, w.y + y * r, .8, 3, MOK, 5) end end, { od = 2.4, kolor = cRO })
	end
	-- BIG KISS: język przez całą arenę
	function S.i5lize(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum = true q.ile += 1 q.ug = nil G.dzwiek("g_wdech", .7, 1.3) end
		if w.t < (q.ile > 1 and .34 or .6) then obrot(w, G.cel(w, dx, dy), 560 * dt)
		elseif not q.ug then q.ug = w.t B.liz(w, w.rot, sila) end
		if q.ug and w.t > q.ug + 1.02 then if q.ile < fa + 1 then stan(w, "i5lize") else wolny(w) end end
	end
	-- DROOL POOLS: lustra ze śliny, demony i poślizg
	function S.i5kaluze(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.nr_, q.ka, q.sk_ = true, 0, {}, 0 G.dzwiek("g_slina", 1, .8) Na.baner("DROOL POOLS!", "slippery. especially for dogs", SLJ) end
		local n = 4 + fa
		if q.nr_ < n and w.t > .4 + q.nr_ * .16 then
			q.nr_ += 1 local i, ka = q.nr_, q.ka local x0, y0 = pysk(w) local X, Y if i <= 2 then X, Y = G.za(w, .3) X += los(-3, 3) Y += los(-3, 3) else local a = i * 2.4 + w.t local r = 6 + i % 3 * 3 X, Y = w.dx + cos(a) * r, w.dy + sin(a) * r end X, Y = Na.przytnij(w, X, Y, 14.6) G.dzwiek("g_pop", .7, .6 + i * .06)
			table.insert(poc, { typ = "i5flej", x = x0, y = y0, z = 3.6, X0 = x0, Y0 = y0, X = X, Y = Y, t = 0, dl = .8, kto = w, po = function(u, v) kal(u, v, 2.3, 9, w) sypnij(u, v, 1.6, 12, MOK, 6) G.dzwiek("g_plusk", .8, .8) table.insert(ka, { u, v }) Na.obraz(N, w, "i5odbic", u, v, .03, 8.8, function(p) return floor(p.t * 2 + i) % 4 end) end }) Be.strefa(X, Y, 1.9, .8, sila(w, 16, 21), w, nil, cSL)
		end
		if w.t < 1.5 then w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 300 * dt) return end
		-- z luster wyskakują demony
		if q.sk_ < 6 + fa * 2 and w.t > 1.6 + q.sk_ * (.62 - fa * .06) and #q.ka > 0 then
			q.sk_ += 1 local k = q.ka[floor(los(1, #q.ka + .99))] local X, Y = G.za(w, .45) X, Y = Na.przytnij(w, X, Y, 17) G.dzwiek("g_plusk", .7, 1.3) G.dzwiek("g_smiechK", .35, 1.9) sypnij(k[1], k[2], 1, 8, MOK, 7)
			table.insert(poc, { typ = "i5kocz", x = k[1], y = k[2], z = 0, X0 = k[1], Y0 = k[2], X = X, Y = Y, t = 0, dl = .72, kto = w, fr = function(p) return p.t < .4 and 0 or 1 end, po = function(u, v) sypnij(u, v, .9, 10, DEM, 6) G.dzwiek("g_pop", .6, 1.4) end }) Be.strefa(X, Y, 1.4, .72, sila(w, 17, 22), w)
		end
		-- a on biegnie za kotkiem, aż wdepnie
		local cx, cy, v = dx, dy, 6.6 + fa * .5
		if w.t > 5.6 and #q.ka > 0 then local nl = 1e9 for _, k in q.ka do local u = (k[1] - w.x) ^ 2 + (k[2] - w.y) ^ 2 if u < nl then nl = u cx, cy = k[1] - w.x, k[2] - w.y end end v = 9 end
		obrot(w, G.kat(cx, cy), 420 * dt) if cx * cx + cy * cy > 1 then N.gonKota(w, cx, cy, v, dt) else w.kx, w.ky = 0, 0 end
		if w.t > 2 then for _, k in q.ka do if (k[1] - w.x) ^ 2 + (k[2] - w.y) ^ 2 < 1.9 ^ 2 then local a, b = G.kier(w.rot) q.sx, q.sy, q.sam = a, b, w.t > 5.6 stan(w, "i5slizg") return end end end
		if w.t > 9 then wolny(w) end
	end
	function S.i5slizg(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum = true q.ud = nil G.dzwiek("g_p2chlup", 1, .9) G.dzwiek("g_piskK", 1, 1.3) G.dzwiek("zryw", 1, .7) sypnij(w.x, w.y, 2, 20, MOK, 8) end
		local x, y = w.x + q.sx * 17 * dt, w.y + q.sy * 17 * dt if floor(w.t / .07) ~= floor((w.t - dt) / .07) then sypnij(w.x, w.y, 1.2, 2, MOK, 4) end
		if d < 2.7 and not q.ud then q.ud = true G.boli(sila(w, 20, 26), q.sx, q.sy, 13, w) end
		if (x - w.dx) ^ 2 + (y - w.dy) ^ 2 < 15.4 ^ 2 and w.t < 2.4 then w.x, w.y = x, y return end
		G.dzwiek("wielkie", 1.1, .9) G.dzwiek("g_p5klaps", 1, .7) G.dzwiek("rozpad", .8, 1) G.wstrzas(13) sypnij(w.x + q.sx * 2, w.y + q.sy * 2, 3, 40, BRU, 10) G.krag(w.x, w.y, 6, .5)
		Na.sprzataj(Be, w, true) q.ka = {} Na.baner("BONK!", q.sam and "he forgot about his own drool" or "you made him slip", ZL) if not q.sam then G.dzwiek("poziom", .8, 1.2) end oglusz(w, q.sam and 2.6 or 4.4)
	end
	-- BUBBLES: bańki śliny płyną do kotka; trzeba je przebić, zanim się przykleją
	function S.i5banki(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 300 * dt)
		if not w.bum then w.bum, q.nr_ = true, 0 G.dzwiek("g_babelki", 1, .8) end
		local n = 3 + fa
		if q.nr_ < n and w.t > .5 + q.nr_ * .22 then
			q.nr_ += 1 local v = N.przywolaj(w, 1, "i5banka") if v then local x, y = G.kier(w.rot + (q.nr_ - (n + 1) / 2) * 34) v.x, v.y = Na.przytnij(w, w.x + x * 3.6, w.y + y * 3.6, 16) v.dx, v.dy, v.el, v.t = v.x, v.y, nil, 0 v.mhp = max(120, w.mhp * .0045) v.hp = v.mhp v.sx, v.sy = x, y G.dzwiek("g_pop", .7, .9 + q.nr_ * .08) end
		end
		if w.t > 1.9 then wolny(w, .3) end
	end
	function N.RU_.i5banka(w, dt, dx, dy, d)
		w.t += dt w.stan = "stoi"
		if not w.pan or w.pan.hp <= 0 or w.pan.stan == "ryczy" or w.pan.stan == "scena" then sypnij(w.x, w.y, 1, 8, MOK, 5) Na.zgas(G, w) return end
		local s = max(.1, d) local a = min(1, w.t / .7) local vx, vy = (w.sx or 0) * 5 * (1 - a) + dx / s * 3.5 * a + sin(w.t * 2 + w.dx) * .8, (w.sy or 0) * 5 * (1 - a) + dy / s * 3.5 * a + cos(w.t * 2 + w.dy) * .8 w.kx, w.ky = 0, 0 G.rusz(w, vx * dt, vy * dt) w.z = .3 + sin(w.t * 3) * .25
		if d < 1.35 and w.t > .4 and G.kot.anim ~= "zryw" or w.t > 9 then if d < 1.8 then G.boli(sila(w.pan, 16, 21), dx / s, dy / s, 6, w.pan, "lep") end G.dzwiek("g_pop", 1, .6) G.dzwiek("g_plusk", .7, 1.2) sypnij(w.x, w.y, 1.4, 16, MOK, 7) Na.zgas(G, w) end
	end
	-- TONGUE-COPTER: język kręci się jak śmigło, pies prawie odlatuje
	function S.i5smigla(w, dt, dx, dy, d, q, fa)
		local ra = fa == 3 and 3 or 2 local dl = 4.6
		if not w.bum then w.bum = true q.a, q.str, q.zd, q.tik = G.cel(w, dx, dy) + 90, los(0, 1) < .5 and 1 or -1, 0, 0 G.dzwiek("g_wilk", .9, 1.4) Na.baner("TONGUE-COPTER!", "roll through it", ROZ) end
		local roz = min(1, max(0, w.t - .5) / .7) local v = (70 + fa * 14) * (.35 + .65 * min(1, w.t / 2)) q.a += q.str * v * dt B.smig = { w = w, a = q.a, n = ra, r = 3 + 8.4 * roz * min(1, max(0, dl - w.t) / .3) } w.z = roz * (.5 + sin(w.t * 9) * .15)
		if d > 3 then N.gonKota(w, dx, dy, 2.6 + fa * .3, dt) else w.kx, w.ky = 0, 0 end
		q.tik -= dt if q.tik < 0 then q.tik = .22 G.dzwiek("g_lopot", .7, 1.3) end q.zd = max(0, q.zd - dt)
		if roz > .5 and q.zd <= 0 and d < B.smig.r and w.t < dl - .1 then
			local ka = G.kat(dx, dy) for i = 0, ra - 1 do local r = (ka - q.a - i * 360 / ra + 180) % 360 - 180 if abs(r) < 90 and abs(sin(math.rad(r))) * d < .95 then q.zd = .8 local x, y = G.kier(ka + 90 * q.str) G.boli(sila(w, 19, 24), x, y, 12, w) G.dzwiek("g_p5klaps", .9, 1.2) break end end
		end
		if w.t > dl then B.smig = nil w.z = 0 G.dzwiek("g_piskK", .8, .8) Na.nap("DIZZY DOG!", ZL) oglusz(w, 1.8) end
	end
	-- DOG BREATH: trzy chuchnięcia, z lewej, z prawej i na wprost
	function S.i5oddech(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.nr_, q.str, q.a = true, 0, los(0, 1) < .5 and 1 or -1, nil Na.nap("DOG BREATH!", SLJ) G.dzwiek("g_wdech", 1, .7) end if w.t < .4 then obrot(w, G.cel(w, dx, dy), 500 * dt) q.a = w.rot end
		local n = fa == 3 and 4 or 3
		if q.nr_ < n and w.t > .45 + q.nr_ * .6 then
			q.nr_ += 1 local a = q.nr_ == 4 and G.cel(w, dx, dy) or (q.a or w.rot) + ({ -46, 46, 0 })[q.nr_] * q.str
			Be.stozek(w.x, w.y, a, 40, 15, .72, sila(w, 20, 25), w, function() w.rot = a G.dzwiek("g_miech", 1, .7) for r = 3, 13, 2.5 do for i = -1, 1 do local x, y = G.kier(a + i * 24) sypnij(w.x + x * r, w.y + y * r, 1, 2, MOK, 4) end end end, { od = 1.4, kolor = cSL, ef = "jad" })
		end
		if w.t > .45 + n * .6 + .6 then wolny(w, .4) end
	end
	N.RU_.i5cer2 = U.mysl
end
return E
