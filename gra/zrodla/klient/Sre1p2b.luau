--!native
--!optimize 2
-- THE MERRY MAYPOLE: boss drugiego poziomu krainy TOURNAMENT GREEN. Wygląd jest w Sre1p2m.luau.
-- Zwykły atak: strzela wstążką jak ręcznikiem, najmocniej boli sam koniec. Pomysł: wstążka łapie kotka i nawija go na słup; trzeba obiec go w drugą stronę, żeby się odwinąć (wtedy zaplątuje się sam słup).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = require(script.Parent.Sre1p2m)
local B = { POC = M.POC, SCENKI = {}, RU = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZLO = PAL.papier, PAL.zloto
local g = Random.new()
local KWI, TRA = { PAL.s1roza, PAL.s1bial, PAL.s1zolt, PAL.s1niebj }, { PAL.s1trawc, PAL.s1trawj, PAL.s1dep }
local kot, G, Be, N_ = nil, nil, nil, nil

B.T = {
	s1slup = { n = "THE MERRY MAYPOLE", boss = true, hp = 190000, bije = 2.3, exp = 480, zl = { 660, 880 }, r = 1.6, wys = 8, pas = 10.5, prog = 40, hoj = 6, od = 34, go = 60, re = 0, glos = { "g_drzewo", 1, .8 }, odr = 0, panc = 34, zyw = 16, dud = true, kol = { PAL.s1czer, PAL.s1bial, PAL.s1zie, PAL.s1roza } },
	s1tanc = { n = "MORRIS DANCER", hp = 70, exp = 10, zl = { 2, 4 }, r = .6, wys = 2.4, pas = 3.2, prog = 99, hoj = 1, od = 60, go = 90, re = .1, glos = { "pisk", .5, 1.4 }, odr = 0, kol = { PAL.s1bial, PAL.s1fio, PAL.s1roza } },
	s1dzwon = { n = "DANCE BELL", hp = 4000, exp = 1, zl = { 1, 2 }, r = .9, wys = 3.4, pas = 4.6, prog = 9999, hoj = 1, od = 60, go = 90, re = 0, glos = { "g_dzwon", .4, 2 }, odr = 0, stoi = true, dud = true, kol = { PAL.zloto, PAL.zlotoc, PAL.s1zie } },
}
B.STANY = { "s1strzep", "s1nawija", "s1tance", "s1kwiat", "s1krzesla", "s1warkocz", "s1zapl", "s1pad", "s1sprz", "s1tkrok", "s1tlez", "s1ding" }
local SNAP, LAP = .95, .95 -- ile trwa jedno strzelenie wstążką; kiedy wstążka łapie
local WYG = M.WYG.s1slup.st
WYG.s1strzep = function(w) local e = w.t % SNAP return "strzep", e < .3 and 0 or e < .74 and 1 or e < .86 and 2 or 3 end
WYG.s1nawija = function(w, cz) return "nawija", w.t < .35 and 3 or w.t < LAP and 0 or floor(cz * 7) % 4 end
WYG.s1tance = function(w, cz) if w.t < .6 then return "idzie", floor(w.t * 7) % 4 end return "tance", floor(cz * 7) % 4 end
WYG.s1kwiat = function(w) if w.t < .6 then return "idzie", floor(w.t * 7) % 4 end local e = (w.t - .6) % 1 return "kwiat", e < .3 and 0 or e < .55 and 1 or (floor(w.t - .6) % 2 == 0 and 2 or 3) end
WYG.s1krzesla = function(w, cz) return "idzie", floor(cz * 7) % 4 end
WYG.s1warkocz = function(w, cz) if w.t < .6 then return "idzie", floor(w.t * 7) % 4 end return "warkocz", floor(cz * 12) % 4 end
WYG.s1zapl, WYG.s1pad, WYG.s1sprz = { "zapl", 4, tempo = 5 }, function(w) return "pada", w.t < .16 and 0 or 1 end, { "ryczy", 4, tempo = 8 }
WYG.s1siad, WYG.ryczy, WYG.oglusz = { "siedzi", 2, tempo = 4 }, { "ryczy", 4, tempo = 8 }, { "oglusz", 4, tempo = 5 }
table.insert(B.STANY, "s1siad")

function B.start(N)
	N_ = N G, kot, Be = N.G, N.kot, N.Be
	local poc, obrot, los, sypnij, gonKota = N.poc, N.obrot, N.los, N.sypnij, N.gonKota
	local cRO, cBI = R.u32(R.hx(PAL.s1roza)), R.u32(R.hx(PAL.s1bial))
	local S, Bo = {}, nil
	-- hops na środek areny (kilka ataków zaczyna się pośrodku)
	local function naSrodek(w, dl) if w.t < .02 then G.dzwiek("zryw", .8, .6) end local r = Bo.skok(w, .02, dl or .55, w.dx, w.dy, 3) if r and Bo.raz(w, "lad") then G.wstrzas(5) G.dzwiek("uderzenie", 1, .6) sypnij(w.x, w.y, 2, 16, TRA, 7) end return r end

	-- 1. zwykły atak: wstążka strzela jak ręcznik; sam koniec boli najmocniej
	function S.s1strzep(w, dt, dx, dy, d, q, fa)
		local ile = fa == 1 and 2 or 3 local i = floor(w.t / SNAP) local e = w.t - i * SNAP
		if i >= ile then Bo.wolny(w) return end
		if e < .32 then obrot(w, G.cel(w, dx, dy), 640 * dt)
		elseif Bo.raz(w, "c" .. i) then
			local l = math.clamp(d + .4, 4.5, 10.5) local x, y = G.kier(w.rot) q.d.l = l G.dzwiek("g_lopot", .8, 1.4)
			Be.pas(w.x, w.y, w.rot, l, .7, .42, Bo.sila(w, 18, 23), w, function() G.dzwiek("g_p4brzdek", .1, 1) end, { od = 1.4 })
			Be.strefa(w.x + x * l, w.y + y * l, 1.55, .42, Bo.sila(w, 30, 37), w, function(X, Y) G.dzwiek("g_trzask", 1.1, 1.7) G.dzwiek("strzal", .8, 1.6) G.wstrzas(4) sypnij(X, Y, .8, 12, KWI, 8) end, nil, "podrzut")
		end
	end
	-- 2. pomysł: łapie wstążką i nawija na słup. Samo łapanie i bieganie dookoła liczy B.krok, u każdego gracza osobno
	function S.s1nawija(w, dt, dx, dy, d, q, fa)
		if w.t < .32 then obrot(w, G.cel(w, dx, dy), 640 * dt) elseif Bo.raz(w, "c") then Be.pas(w.x, w.y, w.rot, 12, .8, LAP - .34, 0, w, nil, { od = 1.4 }) G.dzwiek("g_lopot", 1, .8) end
		if w.t > LAP and Bo.raz(w, "l") then G.dzwiek("g_lopot", 1, 1.5) end
		if B.ba then w.rot = G.kat(kot.x - w.x, kot.y - w.y) q.d.mam = true end
		if q.d.mam and not B.ba then
			if B.odwin then B.odwin = nil Bo.stan(w, "s1zapl") w.ile = 3.8 G.dzwiek("g_p4spr", 1, .8) G.dzwiek("wiwat", .8, 1.1) H.napis("ALL TANGLED UP!", ZLO) sypnij(w.x, w.y, 2, 24, KWI, 8) else Bo.wolny(w) end
		elseif not q.d.mam and w.t > LAP + .6 then
			q.nw = (q.nw or 0) + 1 if fa >= 2 and q.nw % 2 == 1 then Bo.stan(w, "s1nawija") else Bo.wolny(w) end
		end
		if w.t > 6 then Bo.wolny(w) end
	end
	function S.s1zapl(w) if w.t > (w.ile or 3.6) then Bo.wolny(w, .3) end end
	-- 3. tancerze w kółku; dzwonek zmienia kierunek, a dwa dzwonki plączą cały taniec
	function S.s1tance(w, dt, dx, dy, d, q, fa)
		if not naSrodek(w) then return end
		local ile = fa == 1 and 6 or fa == 2 and 7 or 8
		if Bo.raz(w, "a", .62) then
			q.d.kier, q.d.a, q.d.dz = g:NextNumber() < .5 and 1 or -1, los(0, 6.28), {} G.dzwiek("g_skrzypce", 1, 1.3)
			for i = 0, ile - 1 do local v = Bo.postaw(w, "s1tanc", w.x + cos(i) * 3, w.y + sin(i) * 3) if v then v.nrT = i v.stan, v.t = "s1tkrok", 0 end end
			for i = 0, 1 do local a = q.d.a + i * pi + .5 local v = Bo.postaw(w, "s1dzwon", w.dx + cos(a) * 12.5, w.dy + sin(a) * 12.5) if v then q.d.dz[i + 1] = v v.stan, v.t = "stoi", 0 end end
			if (q.tn or 0) < 2 then q.tn = (q.tn or 0) + 1 H.napis("RING BOTH BELLS", PAL.s1zolt) end
		end
		if w.t < .7 then return end
		q.d.potk = max(0, (q.d.potk or 0) - dt)
		q.d.a += q.d.kier * (q.d.potk > 0 and 0 or 1.15 + fa * .15) * dt
		local r = 6.6 + 3.4 * sin((w.t - .7) * 1.1 - pi / 2) local n = 0
		for _, v in Bo.sludzy(w, "s1tanc") do n += 1
			local a = q.d.a + v.nrT / ile * 2 * pi local X, Y = w.x + cos(a) * r, w.y + sin(a) * r
			if q.d.potk > 0 then if v.stan ~= "s1tlez" then v.stan, v.t = "s1tlez", 0 end else if v.stan ~= "s1tkrok" then v.stan, v.t = "s1tkrok", 0 end v.x, v.y = v.x + (X - v.x) * min(1, dt * 7), v.y + (Y - v.y) * min(1, dt * 7) v.rot = G.kat(-sin(a) * q.d.kier, cos(a) * q.d.kier) end
			v.dx, v.dy = v.x, v.y
		end
		if Bo.raz(w, "m" .. floor(w.t / .32)) then G.dzwiek("g_skrzypce", .35, ({ 1.3, 1.5, 1.7, 1.5, 1.95, 1.7, 1.5, 1.3 })[floor(w.t / .32) % 8 + 1]) end
		local bije = 0
		for _, v in q.d.dz do
			if v.dzw then bije += 1 elseif v.hp < v.mhp then v.dzw = true v.stan, v.t = "s1ding", 0 q.d.kier = -q.d.kier q.d.potk = 1.1 G.dzwiek("g_dzwon", 1, 1.6) G.krag(v.x, v.y, 4, .4) G.wstrzas(3) sypnij(v.x, v.y, 1, 12, { ZLO, PAP }, 6) bije += 1 end
			v.hp = max(v.hp, 1)
		end
		if bije >= 2 or n == 0 then
			for _, v in Bo.sludzy(w) do sypnij(v.x, v.y, .8, 8, KWI, 6) Bo.usun(v) end
			Bo.stan(w, "s1zapl") w.ile = 4 G.dzwiek("g_p4spr", 1, .7) G.dzwiek("wiwat", 1, 1) G.wstrzas(7) H.napis("WHAT A KNOT!", ZLO)
		elseif w.t > (fa == 1 and 10 or 11) then for _, v in Bo.sludzy(w) do Bo.usun(v) end Bo.wolny(w) end
	end
	-- 4. LOVES ME, LOVES ME NOT: skubie stokrotkę; połowa płatków wybucha, na jednym z dobrych leży serce i leczy
	function S.s1kwiat(w, dt, dx, dy, d, q, fa)
		if not naSrodek(w) then return end
		if Bo.raz(w, "a") then q.d.a = los(0, 45) end
		local ile = 4 + fa local i = floor((w.t - .6) / 1) if w.t < .6 then return end
		if i >= ile then Bo.wolny(w) return end
		if Bo.raz(w, "p" .. i) then
			local lubi = i % 2 == 0 H.napis(lubi and "LOVES ME" or "LOVES ME NOT", lubi and PAL.s1roza or PAL.s1czerj) G.dzwiek("g_liscie", .8, 1.2 + i * .06) sypnij(w.x, w.y, 1, 6, { PAP, PAL.s1bial }, 5)
			for k = 0, 3 do Be.stozek(w.x, w.y, q.d.a + (k * 2 + i % 2) * 45, 22, 16, .84, Bo.sila(w, 24, 30), w, k == 0 and function() G.dzwiek("g_pop", .9, .8) G.wstrzas(4) for _ = 1, 3 do local a = math.rad(q.d.a or 0) + los(0, 6.28) sypnij(w.x + cos(a) * 7, w.y + sin(a) * 7, 2, 5, KWI, 7) end end or nil, { od = 1.7 }) end
			local k = g:NextInteger(0, 3) local x, y = G.kier(q.d.a + (k * 2 + 1 - i % 2) * 45) local r = los(5, 10) table.insert(poc, { typ = "s1serce", x = w.x + x * r, y = w.y + y * r, z = 0, t = 0, dl = 1.9, stoi = true, kto = w, fr = function(p) return floor(p.t * 6) % 4 end })
		end
	end
	-- 5. od 66%: gorące krzesła. Gdy muzyka cichnie, trzeba stać przy stołku; w ostatniej rundzie jest tylko jeden i kto pierwszy, ten lepszy
	local function runda(w, q, ile) -- rozstawia stołki
		q.d.st = {} local a0 = los(0, 6.28) for i = 1, ile do local a = a0 + i / ile * 2 * pi + los(-.3, .3) local r = los(6, 9.5) q.d.st[i] = { w.dx + cos(a) * r, w.dy + sin(a) * r } table.insert(poc, { typ = "s1stolek", x = q.d.st[i][1], y = q.d.st[i][2], z = 0, t = 0, dl = q.d.gra + 1.65, stoi = true, kto = w }) sypnij(q.d.st[i][1], q.d.st[i][2], .6, 5, TRA, 4) end
	end
	function S.s1krzesla(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then q.d.r, q.d.t0, q.d.gra = fa == 3 and 3 or 2, w.t + .2, los(1.9, 3) if (q.kn or 0) < 2 then q.kn = (q.kn or 0) + 1 H.baner("MUSICAL CHAIRS", "when the music stops, take a stool", PAL.s1zolt) end end
		local e = w.t - q.d.t0 if e < 0 then return end
		local r, n = q.d.r, q.d.r
		if Bo.raz(w, "s" .. r) then runda(w, q, r) end
		if e < q.d.gra then
			-- muzyka gra: słup podskakuje w kółko
			local a = math.atan2(w.y - w.dy, w.x - w.dx) + .5 local X, Y = w.dx + cos(a) * 4.5, w.dy + sin(a) * 4.5 local x, y = X - w.x, Y - w.y local l = max(.1, sqrt(x * x + y * y)) G.rusz(w, x / l * 6.5 * dt, y / l * 6.5 * dt) w.rot = G.kat(x, y) w.z = abs(sin(w.t * 6)) * 1.2
			local k = floor(e / .2) if Bo.raz(w, "m" .. r .. "_" .. k) then G.dzwiek("g_skrzypce", .5, ({ 1.3, 1.5, 1.7, 1.95, 1.7, 1.5, 1.7, 1.3 })[k % 8 + 1]) end
		elseif e < q.d.gra + 1.1 then
			w.z = 0
			if Bo.raz(w, "h" .. r) then G.dzwiek("nie", 1, .7) G.dzwiek("g_piskK", .8, .7) H.napis("SIT!", PAL.s1czerj) for _, s in q.d.st do table.insert(poc, { typ = "s1strz", x = s[1], y = s[2], z = 2.4, t = 0, dl = 1.12, stoi = true, kto = w, fr = function(p) return floor(p.t * 12) % 4 end }) end
				-- słup biegnie do najbliższego sobie stołka
				local nd = 99 for i, s in q.d.st do local l = (s[1] - w.x) ^ 2 + (s[2] - w.y) ^ 2 if l < nd * nd then nd = sqrt(l) q.d.cel = s end end q.d.v = nd / 1.05
			end
			local s = q.d.cel local x, y = s[1] - w.x, s[2] - w.y local l = max(.1, sqrt(x * x + y * y)) if l > .3 then local v = min(q.d.v, 7.6) w.rot = G.kat(x, y) G.rusz(w, x / l * v * dt, y / l * v * dt) end
		elseif Bo.raz(w, "k" .. r) then
			local s = q.d.cel local moj = (kot.x - s[1]) ^ 2 + (kot.y - s[2]) ^ 2 < 2.6 or false
			if moj and r == 1 then
				for i = #poc, 1, -1 do if poc[i].kto == w then table.remove(poc, i) end end
				Bo.stan(w, "s1pad") w.ile = 3.8 G.dzwiek("wielkie", 1, .9) G.dzwiek("drewno", 1, .5) G.dzwiek("wiwat", 1, 1) G.wstrzas(10) sypnij(w.x, w.y, 2.4, 30, TRA, 8) H.napis("NO SEAT FOR YOU!", ZLO) return
			end
			q.d.siad = 1 G.dzwiek("drewno", .8, 1)
		elseif e > q.d.gra + 1.7 then
			q.d.r = r - 1 q.d.siad = nil q.d.t0, q.d.gra = w.t, los(1.6, 2.8) if q.d.r < 1 then Bo.wolny(w) end
		end
	end
	function S.s1pad(w) if w.t > (w.ile or 3.6) then G.dzwiek("g_pop", 1, .7) sypnij(w.x, w.y, 2, 14, TRA, 7) Bo.wolny(w, .3) end end
	-- 6. od 33%: warkocz z płatków: dwa strumienie w jedną stronę, dwa w drugą
	function S.s1warkocz(w, dt, dx, dy, d, q, fa)
		if not naSrodek(w) then return end
		local t = w.t - .75
		if t > 0 and t < 3.9 and Bo.raz(w, "p" .. floor(t / .16)) then
			local k = floor(t / .16) if k % 3 == 0 then G.dzwiek("g_liscie", .5, 1.3) end
			for i = 0, 3 do local a = i * pi / 2 + (i % 2 == 0 and 1 or -1) * t * 1.02 + (i % 2) * .4 local x, y = cos(a), sin(a) table.insert(poc, { typ = "s1plk", x = w.x + x * 1.8, y = w.y + y * 1.8, z = 1, vx = x * 7, vy = y * 7, t = 0, dl = 2.8, dmg = Bo.sila(w, 16, 20), kto = w, r = .8, przez = true, ef = nil, fr = function(p) return (floor(p.t * 10) + i) % 8 end }) end
		end
		if t > 4.4 then Bo.wolny(w, .7) end
	end

	B.RU.s1tanc = function(w, dt) w.t += dt w.faza += dt * 10 if not w.pan or w.pan.hp <= 0 or w.pan.stan ~= "s1tance" then if Bo then Bo.usun(w) end end end
	B.RU.s1dzwon = function(w, dt) w.t += dt if w.stan == "s1ding" and w.t > 1.2 then w.stan = "stoi" end if not w.pan or w.pan.hp <= 0 or w.pan.stan ~= "s1tance" then if Bo then Bo.usun(w, { ZLO, PAP }) end end end
	Bo = H.boss(N, B.RU, "s1slup", {
		S = S, za = "s1strzep", popis = { { "s1nawija", "s1tance", "s1kwiat" }, { "s1krzesla", "s1nawija", "s1tance", "s1kwiat" }, { "s1warkocz", "s1krzesla", "s1nawija", "s1kwiat", "s1tance" } },
		przest = "s1sprz", do_ = 3.6, odp = { .8, .6, .45 },
		chodzi = function(w, dt, dx, dy, d) -- chodzi podskokami
			obrot(w, G.cel(w, dx, dy), 420 * dt) local e = (w.hopT or 0) + dt * 1.75 w.hopT = e % 1 w.faza = floor(w.hopT * 4)
			if d > 3.6 then w.stan = "idzie" if w.hopT < .5 then gonKota(w, dx, dy, 9, dt) end if e >= 1 then G.dzwiek("krok", 1.6, .5) end else w.stan = "stoi" end
		end,
		faza = function(w, fa) B.puscic() for k = 0, 11 do local a = k / 12 * 2 * pi table.insert(poc, { typ = "s1plk", x = w.x + cos(a) * 1.8, y = w.y + sin(a) * 1.8, z = 1, vx = cos(a) * 8, vy = sin(a) * 8, t = 0, dl = 2, dmg = Bo.sila(w, 14, 18), kto = w, r = .75, fr = function(p) return (floor(p.t * 10) + k) % 8 end }) end G.dzwiek("g_drzewo", 1.3, .6) end,
	})
end

-- ---------- nawijanie na słup, krzesła, serca i tancerze: u każdego gracza osobno ----------
B.ba = nil -- { a = kąt, r = promień, k = kierunek nawijania, t }
local wo = {}
function B.puscic() B.ba = nil end
function B.czysc() B.ba, B.odwin = nil, nil table.clear(wo) end
function B.krok(dt)
	local w = H.szukaj(G, "s1slup") if not w or w.hp <= 0 or w.czeka then B.ba = nil return end
	local dx, dy = kot.x - w.x, kot.y - w.y local d = max(.1, sqrt(dx * dx + dy * dy))
	local zyje = kot.hp > 0 and not kot.scena
	-- wstążka łapie
	if w.stan == "s1nawija" and (wo.t or 9) < LAP and w.t >= LAP and zyje and kot.niet <= 0 and kot.anim ~= "zryw" then
		local x, y = G.kier(w.rot) local u, b = dx * x + dy * y, dx * y - dy * x
		if u > .8 and u < 12.4 and abs(b) < 1.15 then
			B.ba = { a = math.atan2(dy, dx), r = min(d, 7.6), k = g:NextNumber() < .5 and 1 or -1, t = 0 } B.odwin = nil
			G.dzwiek("g_lopot", 1.2, .7) if not wo.rada or wo.rada < 3 then wo.rada = (wo.rada or 0) + 1 H.napis("RUN AROUND TO UNWIND!", PAL.s1zolt) end
		end
	end
	wo.t = w.stan == "s1nawija" and w.t or 0
	local ba = B.ba
	if ba then
		ba.t += dt
		if not zyje or w.stan ~= "s1nawija" then B.ba = nil
		else
			-- styczna do koła w stronę nawijania; bieg w przeciwną stronę odwija
			local tx, ty = -sin(ba.a) * ba.k, cos(ba.a) * ba.k
			local c = -((kot.rx or 0) * tx + (kot.ry or 0) * ty) if kot.anim == "zryw" then local x, y = G.kier(kot.cel) c = max(c, -(x * tx + y * ty)) end
			if c > .25 then ba.a -= ba.k * 5.2 / max(2.5, ba.r) * dt * (1 + c * .5) ba.r += (2.4 + c * 1.6) * dt ba.od = true else ba.a += ba.k * 7.4 / max(2.5, ba.r) * dt ba.r -= 1.75 * dt ba.od = false end
			local X, Y = w.x + cos(ba.a) * ba.r, w.y + sin(ba.a) * ba.r
			G.rusz(kot, X - kot.x, Y - kot.y) kot.vx, kot.vy = 0, 0 if kot.anim == "stoi" or kot.anim == "idzie" then kot.anim = "idzie" end
			if g:NextNumber() < dt * 12 then N_.sypnij(kot.x, kot.y, .4, 1, TRA, 3) end
			if ba.r > 8.6 then B.ba, B.odwin = nil, true G.dzwiek("g_trzask", 1, 1.4) N_.sypnij(kot.x, kot.y, 1, 14, KWI, 6)
			elseif ba.r < 2.6 then B.ba = nil G.boli(N_.sila(w, 34, 41), cos(ba.a), sin(ba.a), 22, w, "oglusz") G.dzwiek("uderzenie", 1, .7) G.wstrzas(6) N_.sypnij(kot.x, kot.y, 1, 14, KWI, 7) end
		end
	end
	-- serca leczą, muzyka cichnie
	for i = #Be.poc, 1, -1 do local p = Be.poc[i]
		if p.typ == "s1serce" and zyje and p.t > .2 and (kot.x - p.x) ^ 2 + (kot.y - p.y) ^ 2 < 2 then table.remove(Be.poc, i) kot.hp = min(kot.mhp, kot.hp + kot.mhp * .07) G.dzwiek("exp", .7, 1.3) N_.sypnij(p.x, p.y, .6, 8, { PAL.s1roza, PAP }, 5)
		elseif p.typ == "s1strz" and p.t >= 1.04 and not p.byl then
			local ok = false for _, s in Be.poc do if s.typ == "s1strz" then s.byl = true if (kot.x - s.x) ^ 2 + (kot.y - s.y) ^ 2 < 2.8 then ok = true end end end
			if ok then if zyje then G.dzwiek("exp", .5, 1.5) end elseif zyje and kot.niet <= 0 then G.boli(N_.sila(w, 28, 35), dx / d, dy / d, 10, w) H.napis("TOO SLOW!", PAL.s1czerj) G.wstrzas(4) end
		end
	end
	-- tancerze trącają w biegu
	wo.trac = max(0, (wo.trac or 0) - dt)
	if wo.trac <= 0 and zyje and kot.niet <= 0 and kot.anim ~= "zryw" then for _, v in G.wrogowie do if v.typ == "s1tanc" and v.hp > 0 and v.stan == "s1tkrok" and v.t > .5 and (v.x - kot.x) ^ 2 + (v.y - kot.y) ^ 2 < 1.5 then wo.trac = .8 local l = max(.1, sqrt((v.x - kot.x) ^ 2 + (v.y - kot.y) ^ 2)) G.boli(N_.sila(w, 15, 19), (kot.x - v.x) / l, (kot.y - v.y) / l, 13, w) G.dzwiek("g_dzwon", .5, 2) break end end end
end

-- ---------- wstążki i ziemia ----------
-- wstążka z klocków od (x0, y0, z0) do (x1, y1, z1); fal = jak mocno faluje
local function wstazka(dodaj, duszek, x0, y0, z0, x1, y1, z1, k, fal, czas)
	local dx, dy = x1 - x0, y1 - y0 local d = max(.1, sqrt(dx * dx + dy * dy)) local n = max(2, floor(d / .42))
	for i = 1, n do local e = i / n local s = sin(e * 9 - czas * 14) * fal * sin(e * pi) local f = (i + floor(czas * 10)) % 2 dodaj(duszek("s1ws" .. k .. f, M.wstega, k, f), { x = x0 + dx * e - dy / d * s, y = y0 + dy * e + dx / d * s }, max(.05, z0 + (z1 - z0) * e - sin(e * pi) * .5 + abs(s) * .3)) end
end
function B.duszki(dodaj, duszek, czas)
	local w = H.szukaj(G, "s1slup") if not w or w.hp <= 0 or w.czeka then return end
	local x, y = G.kier(w.rot)
	if w.stan == "s1strzep" then
		local e = w.t % SNAP local l = type(w.wol) == "table" and w.wol.d and w.wol.d.l or 8 local k = floor(w.t / SNAP) % 5 + 1
		if e > .7 and e < .92 then local r = min(1, (e - .7) / .07) wstazka(dodaj, duszek, w.x + x, w.y + y, 2.2, w.x + x * l * r, w.y + y * l * r, .6, k, .35, czas) elseif e < .7 then wstazka(dodaj, duszek, w.x + y * 1.4, w.y - x * 1.4, 4.4, w.x - x * 3.4 + y * 2, w.y - y * 3.4 - x * 2, 3 + e, k, .7, czas) end
	elseif w.stan == "s1nawija" then
		if B.ba then wstazka(dodaj, duszek, w.x, w.y, 2.6, kot.x, kot.y, 1, 1, .12, czas) elseif w.t > LAP - .12 and w.t < LAP + .35 then local r = 12 * min(1, (w.t - LAP + .12) / .12) wstazka(dodaj, duszek, w.x + x, w.y + y, 2.4, w.x + x * r, w.y + y * r, .8, 1, .4, czas) end
	elseif w.stan == "s1tance" then local i = 0 for _, v in G.wrogowie do if v.typ == "s1tanc" and v.hp > 0 then i += 1 local xx, yy = v.x - w.x, v.y - w.y wstazka(dodaj, duszek, w.x + xx * .12, w.y + yy * .12, 7.2, v.x, v.y, 2.6, i % 5 + 1, .1, czas) end end end
end
function B.podloga(ekran, O)
	local w = H.szukaj(G, "s1slup") if not w or w.hp <= 0 or w.czeka then return end
	local X, Y = ekran(w.x, w.y)
	if B.ba then
		-- strzałki: tędy trzeba biec
		local ba = B.ba local kz, kj = O.c(PAL.s1fio), O.c(PAP) O.krag(X, Y, 8.6, 0, kj) O.krag(X, Y, 2.6, 0, O.c(PAL.s1czer))
		for i = 1, 4 do local a = ba.a - ba.k * (.35 + i * .3 + (ba.t * 2 % 1) * .3) local x, y = w.x + cos(a) * ba.r, w.y + sin(a) * ba.r local kt = a - ba.k * pi / 2 for s = -1, 1, 2 do H.pasek(ekran, x + cos(kt) * .5, y + sin(kt) * .5, kt + pi + s * .7, 0, 1, .22, 1, kz) end end
	elseif w.stan == "s1kwiat" and w.t > .6 then for i = 0, 7 do O.luk(X, Y, ((type(w.wol) == "table" and w.wol.d.a) or 0) + i * 45, 20.5, 1.7, 15.6 - i % 2 * .6, 0, O.c(PAP)) end O.krag(X, Y, 1.6, .4, O.c(PAL.s1zolt)) end
end

-- ---------- scenki ----------
-- Króliki tańczą dookoła zwykłego słupa. Słup otwiera jedno oko, króliki zamierają, a potem w nogi.
B.SCENKI.s1slup = { dl = 5.2, im = 3.2, f = function(w, t, N)
	local G = N.G w.fazaB, w.rot, w.stan, w.x, w.y, w.wol, w.nic = 1, 45, "scena", w.dx, w.dy, nil, nil
	if N.raz("kr") then wo.sc = {} for i = 0, 5 do local p = { wy = true, typ = "s1krol", x = w.x, y = w.y, z = 0, t = 0, dl = 9, stoi = true, i = i } p.fr = function() return p.f or 0 end table.insert(G.poc(), p) table.insert(wo.sc, p) end end
	for _, p in wo.sc or {} do
		local tt = min(t, 2.1) local a = p.i / 6 * 2 * pi + tt * 1.6 local r = 4.2 + (t > 2.75 and (t - 2.75) * 13 or 0) p.x, p.y = w.dx + cos(a) * r, w.dy + sin(a) * r p.f = (t < 2.1 or t > 2.75) and floor(t * (t > 2.75 and 22 or 13) + p.i) % 8 or 0
		if t > 4.1 then p.t = 99 end
	end
	if t < 2.1 then w.an, w.fr = "siedzi", 0 if N.raz("m" .. floor(t / .26)) then G.dzwiek("g_skrzypce", .6, ({ 1.3, 1.5, 1.7, 1.5, 1.95, 1.7, 1.5, 1.3 })[floor(t / .26) % 8 + 1]) end
	elseif t < 2.75 then w.an, w.fr = "stoi", 0 if N.raz("oko") then G.dzwiek("nie", .8, .6) G.dzwiek("g_drzewo", 1, .8) end
	elseif t < 4.3 then N.ryk(w, "ryk", .8) w.stan, w.an, w.fr = "scena", "ryczy", floor(t * 8) % 4 if N.raz("ucie") then G.dzwiek("pisk", 1, 1.3) G.dzwiek("g_drzewo", 1.2, .5) N.pyl(w.x, w.y, 2.4, 40, KWI, 9, 4) end
	else w.an, w.fr = "strzep", t < 4.7 and 1 or 2 if t > 4.7 and N.raz("tr") then G.dzwiek("g_trzask", 1.2, 1.7) G.wstrzas(5) end end
end }
-- Zaplątuje się we własne wstążki, rozkręca jak bąk i wwierca w ziemię. Zostaje korona z kwiatów.
B.SMIERC = { s1slup = { dl = 4.8, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.x, w.y, w.z, w.pod, w.stan = w.sx, w.sy, 0, nil, "scena"
	if t < 1.4 then w.an, w.fr = "zapl", floor(t * 8) % 4 w.rot = (45 + t * t * 260) % 360 if N.raz("z" .. floor(t * 5)) then G.dzwiek("g_lopot", .9, .8 + t * .4) N.pyl(w.x, w.y, 2, 6, KWI, 6, 3) end
	elseif t < 3.4 then
		local e = (t - 1.4) / 2 w.an, w.fr = "warkocz", floor(t * 18) % 4 w.rot = (t * 900) % 360 w.gl = max(0, (e - .25) / .75) * 1.7
		if N.raz("w" .. floor(t * 10)) then G.dzwiek("g_turla", .7, .8 + e) G.wstrzas(2 + e * 4) N.pyl(w.x, w.y, 2.4, 8, e > .3 and { PAL.s1depc, PAL.s1trawc, PAL.s1roza } or KWI, 9, 1 + (1 - e) * 5) end
	else w.gl, w.nic = nil, true if N.raz("k") then G.dzwiek("wielkie", 1, .8) G.dzwiek("wiwat", 1, 1) G.wstrzas(9) N.pyl(w.x, w.y, 2.4, 50, KWI, 10, 1) table.insert(G.poc(), { wy = true, typ = "s1koro", x = w.x, y = w.y, z = 0, t = 0, dl = 6, stoi = true, fr = function() return 0 end }) end end
end } }
-- klatki pocisków u gościa (H.rejestr w Sre1n)
B.FR = { s1serce = function(p) return p.t * 6 end }
return B
