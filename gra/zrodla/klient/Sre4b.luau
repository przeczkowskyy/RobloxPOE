--!native
--!optimize 2
-- SCORCHIBALD: boss krainy DRAGON'S CRAG. Stary, dumny, prawdziwy smok na stercie złota. Wygląd jest w Sre4s.luau.
-- Zwykły atak: paszcza, skrzydło, ogon. Trzy różne strony i zawsze w tej kolejności: przód, jego prawy bok, tył.
-- Pomysł: BALISTY. Gdy wzbija się i lata nad areną z pasem ognia, przy brzegach czekają naładowane balisty. Uderzona strzela sama i ściąga go na ziemię.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local H = require(script.Parent.Sre4n)
local M = require(script.Parent.Sre4s)
local Bb = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZL = PAL.papier, PAL.s4zlo
local ISK, MON, KAM, DYM = { PAL.s4law, PAL.s4lawj, PAP }, { PAL.s4zlo, PAL.s4zloj, PAL.s4zloc }, { PAL.s4weg, PAL.s4wegj, PAL.s4zloc }, { PAL.s4par, PAP, PAL.s4wegj }
local TR = { 1, .88, .78 } -- tempo trzech ciosów w fazach
M.WYG.s4smok.st = {
	s4trzy = function(w) local t = w.t % (2.3 * TR[w.fazaB or 1]) / TR[w.fazaB or 1] if t < .72 then return "gryz", t < .56 and 0 or 1 elseif t < .84 then return "gryz", 2 elseif t < 1.3 then return "skrz", t < 1.14 and 0 or 1 elseif t < 1.4 then return "skrz", 2 elseif t < 1.95 then return "ogo", t < 1.66 and 0 or 1 end return "ogo", 2 end,
	s4lot = function(w, czas) if w.t < .5 then return "wieje", floor(w.t / .13) % 4 end return "lot", floor(czas * 9) % 4 end,
	s4spada = { "lezy", 2, tempo = 10 }, oglusz = function(w, czas) if w.wstal then return "budzi", 1 end return "lezy", floor(czas * 4) % 2 end,
	s4kolka = function(w) local t = w.t % (w.co or 1) return "dym", t < .3 and 0 or t < .55 and 1 or 2 end,
	s4fale = function(w) local t = w.t % .74 return "zgarnia", t < .3 and 0 or t < .56 and 1 or 2 end,
	s4wiatr = function(w, czas) if w.t < .8 then return "zieje", w.t < .35 and 0 or 1 + floor(czas * 8) % 3 end return "wieje", floor(czas * 7) % 4 end,
	s4drzemka = function(w, czas) return "spi", floor(w.t / .42) % 2 end, s4zlote = function(w, czas) return "zieje", w.t < .5 and 0 or 1 + floor(czas * 8) % 3 end,
	s4przest = { "krzyk", 4, tempo = 10 }, ryczy = { "krzyk", 4, tempo = 10 },
}
local SCENKI, SMIERC = {}, {}

local function start(N, RU)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, los, sypnij = N.obrot, N.los, N.sypnij
	local cLA, cZL, cPA, cPAR = O.c(PAL.s4law), O.c(ZL), O.c(PAP), O.c(PAL.s4par)
	local S, Bo = {}, nil

	-- balisty: pod plandeką to tylko ozdoba, na czas lotu odkryte i do uderzenia
	local function plandeki(w, q)
		for i = #poc, 1, -1 do if poc[i].kto == w and poc[i].bal then table.remove(poc, i) end end
		for i = 0, 3 do local a = i * pi / 2 + .12 local X, Y = w.dx + cos(a) * 14.6, w.dy + sin(a) * 14.6 table.insert(poc, { typ = "s4bal" .. H.k8(G.kat(w.dx - X, w.dy - Y)), x = X, y = Y, z = 0, t = 0, dl = 900, stoi = true, bal = true, kto = w, fr = function() return 0 end }) end
	end
	local function odkryj(w) for i = #poc, 1, -1 do local p = poc[i] if p.kto == w and p.bal then table.remove(poc, i) sypnij(p.x, p.y, 1, 8, { PAL.srtyn, PAL.srtync }, 6) Bo.postaw(w, "s4balw", p.x, p.y) end end end
	local function koniecLotu(w, q) for _, v in Bo.sludzy(w, "s4balw") do Bo.usun(v, { PAL.srdre, PAL.srdrej }) end plandeki(w, q) end
	function RU.s4balw(v) local p = v.pan if not p or p.hp <= 0 or p.stan ~= "s4lot" then v.hp, v.umar, v.t = 0, true, 0 return end v.rot = G.kat(p.x - v.x, p.y - v.y) v.stan = "stoi" end

	-- 1. zwykły atak: paszcza, skrzydło, ogon
	function S.s4trzy(w, dt, dx, dy, d, q, fa)
		local k = TR[fa] local t = w.t / k
		if t < .28 then obrot(w, G.cel(w, dx, dy), 420 * dt) return end
		if Bo.raz(w, "p") then Be.stozek(w.x, w.y, w.rot, 38, 7.2, .44 * k, Bo.sila(w, 30, 36), w, function(X, Y) local x, y = G.kier(w.rot) G.wstrzas(5) G.dzwiek("uderzenie", 1, .9) sypnij(X + x * 5, Y + y * 5, 1.6, 14, KAM, 7) end, { od = .6 }) end
		if t > .85 and Bo.raz(w, "s") then Be.stozek(w.x, w.y, w.rot + 92, 56, 8, .45 * k, Bo.sila(w, 26, 32), w, function(X, Y) local x, y = G.kier(w.rot + 92) G.dzwiek("g_lopot", 1.1, .7) sypnij(X + x * 5, Y + y * 5, 2, 12, KAM, 9) end, { od = .6 }) end
		if t > 1.4 and Bo.raz(w, "o") then Be.stozek(w.x, w.y, w.rot + 190, 74, 8.8, .5 * k, Bo.sila(w, 30, 36), w, function(X, Y) local x, y = G.kier(w.rot + 180) G.wstrzas(7) G.dzwiek("uderzenie", 1.2, .6) sypnij(X + x * 5, Y + y * 5, 2.4, 18, KAM, 9) end, { od = .6 }) end
		if t > 2.3 then Bo.wolny(w) end
	end
	-- 2. pomysł: lot z pasem ognia, a na ziemi balisty
	function S.s4lot(w, dt, dx, dy, d, q, fa)
		local PR, ile = ({ 1.95, 1.75, 1.6 })[fa], fa == 1 and 3 or 4
		if Bo.raz(w, "a") then
			G.dzwiek("g_smok", 1.2, .8) G.dzwiek("g_lopot", 1.3, .6) Be.ciag(w.x, w.y, 9, -9, .5, w) sypnij(w.x, w.y, 3, 26, KAM, 9) w.pod = true odkryj(w)
			if (q.zn or 0) < 3 then q.zn = (q.zn or 0) + 1 H.napis("STRIKE A BALLISTA!", ZL) end q.d.sx, q.d.sy = w.x, w.y
		end
		w.z = min(5.6, max(0, w.t - .3) * 9)
		-- uderzona balista strzela
		if not q.d.traf then for _, v in Bo.sludzy(w, "s4balw") do if v.hp < v.mhp - 1 and w.t > .8 then
			q.d.traf = w.t + .34 G.dzwiek("strzal", 1.2, .5) G.dzwiek("rzluk", 1, .6) G.wstrzas(4)
			table.insert(poc, { typ = "s4beW" .. H.k16(G.kat(w.x - v.x, w.y - v.y)), x = v.x, y = v.y, z = 2, vx = (w.x - v.x) / .34, vy = (w.y - v.y) / .34, t = 0, dl = .34, r = .01, dmg = 0, przez = true, kto = w, fr = function(p) p.z = 2 + p.t / .34 * 4.4 return 0 end }) break
		end end elseif w.t > q.d.traf then
			w.hp = max(1, w.hp - w.mhp * .035) w.bl = .15 G.dzwiek("g_smok", 1.2, 1.5) G.dzwiek("wbita", 1.3, .7) sypnij(w.x, w.y, 2, 24, ISK, 9) H.napis("DRAGON DOWN!", ZL) koniecLotu(w, q) for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end Bo.stan(w, "s4spada") return
		end
		if w.t < .8 then return end
		local i = floor((w.t - .8) / PR) local t = w.t - .8 - i * PR
		if i >= ile then
			-- nikt nie strzelił: ląduje z hukiem na środku
			if Bo.raz(w, "l") then q.d.lx, q.d.ly, q.d.lt = w.x, w.y, w.t Be.strefa(w.dx, w.dy, 5.4, .95, Bo.sila(w, 30, 36), w, function(X, Y) G.wstrzas(11) G.dzwiek("wielkie", 1.1, .7) sypnij(X, Y, 4, 30, KAM, 10) end) end
			local e = min(1, (w.t - q.d.lt) / .95) w.x, w.y = q.d.lx + (w.dx - q.d.lx) * e, q.d.ly + (w.dy - q.d.ly) * e w.z = 5.6 * (1 - e * e) if e >= 1 then w.z, w.pod = 0, nil koniecLotu(w, q) Bo.wolny(w, .4) end return
		end
		if Bo.raz(w, "n" .. i) then
			-- nalot: z brzegu, przez kotka, na drugą stronę
			local a = math.atan2(w.y - w.dy, w.x - w.dx) + (i == 0 and 0 or (i % 2 == 0 and 2 or -2)) local X, Y = w.dx + cos(a) * 17, w.dy + sin(a) * 17
			local kx, ky = Bo.wArenie(w, kot.x + G.zx(w, .5), kot.y + G.zy(w, .5), 15) local r = G.kat(kx - X, ky - Y) q.d.ox, q.d.oy, q.d.ex, q.d.ey, q.d.r = w.x, w.y, X, Y, r
			Be.pas(X, Y, r, 34, 2.1, PR * .52, 0, w, nil, { kolor = cLA })
			local x, y = G.kier(r) for k = 0, 9 do Be.strefa(X + x * (1.5 + k * 3.4), Y + y * (1.5 + k * 3.4), 2.1, PR * .52 + k * .055, Bo.sila(w, 26, 32), w, function(u, v) sypnij(u, v, 1.4, 7, ISK, 7) if k % 3 == 0 then G.dzwiek("ogien", .7, .9) end if (u - w.dx) ^ 2 + (v - w.dy) ^ 2 < 300 then Be.kaluza(u, v, 1.7, fa == 1 and 2 or 2.8, { dmg = N.sila(w, 9, 12), ef = "ogien", kolor = cLA }) end end, cLA, "ogien") end
			G.dzwiek("g_lopot", 1, .7)
		end
		local e1 = PR * .5
		if t < e1 then local e = t / e1 e = e * e * (3 - 2 * e) w.x, w.y = q.d.ox + (q.d.ex - q.d.ox) * e, q.d.oy + (q.d.ey - q.d.oy) * e w.rot = t < e1 * .7 and G.kat(q.d.ex - q.d.ox, q.d.ey - q.d.oy) or q.d.r
		else local x, y = G.kier(q.d.r) local e = min(1, (t - e1) / (PR * .4)) w.rot = q.d.r w.x, w.y = q.d.ex + x * 33 * e, q.d.ey + y * 33 * e w.x, w.y = Bo.wArenie(w, w.x, w.y, 17.5) end
	end
	function S.s4spada(w, dt)
		local X, Y = Bo.wArenie(w, w.x, w.y, 11) w.x += (X - w.x) * min(1, dt * 7) w.y += (Y - w.y) * min(1, dt * 7) w.z = max(0, 5.6 - w.t * w.t * 40) if w.z <= 0 then w.pod = nil G.wstrzas(13) G.dzwiek("wielkie", 1.2, .6) G.krag(w.x, w.y, 7, .5, cZL) sypnij(w.x, w.y, 3, 40, MON, 12) w.wstal = nil Bo.okno(w, 4.6) end
	end
	-- 3. kółka z dymu: bezpiecznie jest tylko w środku kółka
	function S.s4kolka(w, dt, dx, dy, d, q, fa)
		local n, co = fa == 1 and 3 or 4, ({ 1.15, 1, .88 })[fa] w.co = co
		if Bo.raz(w, "n") and (q.zk or 0) < 2 then q.zk = (q.zk or 0) + 1 H.napis("HOP INTO THE SMOKE RING!", PAP) end
		obrot(w, G.cel(w, dx, dy), 240 * dt)
		for i = 0, n - 1 do if Bo.raz(w, "k" .. i, .32 + i * co) then
			local a = los(0, 6.28) local X, Y = Bo.wArenie(w, kot.x + cos(a) * (i == 0 and 2.4 or 3.4), kot.y + sin(a) * (i == 0 and 2.4 or 3.4), 15) local x, y = G.kier(w.rot) G.dzwiek("g_miech", .9, 1.2)
			table.insert(poc, { typ = "s4kolko", x = w.x + x * 3, y = w.y + y * 3, z = 5, X0 = w.x + x * 3, Y0 = w.y + y * 3, X = X, Y = Y, t = 0, dl = 1.05, kto = w, fr = function(p) return min(5, floor(p.t / 1.05 * 6)) end })
			Be.stozek(X, Y, 0, 180, 5.4, 1.1, Bo.sila(w, 26, 31), w, function(u, v) G.dzwiek("ogien", 1, .8) G.wstrzas(4) for j = 0, 11 do local b = j * pi / 6 sypnij(u + cos(b) * 3.7, v + sin(b) * 3.7, .6, 3, j % 2 == 0 and ISK or DYM, 6) end end, { od = 2, ef = "ogien", kolor = cPAR })
		end end
		if w.t > n * co + 1 then Bo.wolny(w, .5) end
	end
	-- 4. zgarnia złoto łapami: fale monet pod różnymi kątami
	function S.s4fale(w, dt, dx, dy, d, q, fa)
		local n = 2 + fa
		if w.t < .25 then obrot(w, G.cel(w, dx, dy), 420 * dt) end
		for i = 0, n - 1 do if Bo.raz(w, "f" .. i, .4 + i * .74) then
			local r = G.kat(dx, dy) + (n - i == 1 and 0 or i % 2 == 0 and 24 or -24) w.rot = r G.dzwiek("zloto", 1.1, .8) G.dzwiek("g_kamien", .6, 1.4) G.wstrzas(4)
			Be.fala(w.x, w.y, 2.6, 18, 9.4, Bo.sila(w, 20, 25), w, { rot = r, luk = 40, kolor = cZL })
			for k = -2, 2 do local x, y = G.kier(r + k * 15) table.insert(poc, { typ = "s4faZ" .. H.k16(r + k * 15), x = w.x + x * 2.6, y = w.y + y * 2.6, z = 0, vx = x * 9.4, vy = y * 9.4, t = 0, dl = 15.4 / 9.4, r = .01, dmg = 0, przez = true, kto = w, fr = function(p) return floor(p.t * 9 + k) % 3 end }) end
		end end
		if w.t > .4 + n * .74 + .5 then Bo.wolny(w, .5) end
	end
	-- 5. zapala kępy na ziemi, a potem przegania je skrzydłami: na zewnątrz, z powrotem i dookoła
	function S.s4wiatr(w, dt, dx, dy, d, q, fa)
		local n, ETAP = ({ 9, 11, 13 })[fa], fa == 3 and 3 or 2
		local function kepy(vx) for _, p in q.d.pl do local a, r = p.a, p.r local x, y = cos(a), sin(a) local u, v = vx(a, r) table.insert(poc, { typ = "s4plon", x = w.x + x * r, y = w.y + y * r, z = 0, vx = u, vy = v, t = 0, dl = 1.5, r = 1.05, przez = true, dmg = Bo.sila(w, 15, 19), ef = "ogien", kto = w, fr = function(z) return floor(z.t * 9 + a * 3) % 4 end }) end end
		if Bo.raz(w, "a") then
			G.dzwiek("g_wdech", 1, .7) q.d.pl = {} local a0 = los(0, 6.28)
			for i = 1, n do local a, r = a0 + i * 2.4, 3.6 + (i * 5 % n) / n * 7.4 table.insert(q.d.pl, { a = a, r = r }) Be.strefa(w.x + cos(a) * r, w.y + sin(a) * r, 1.3, .75, Bo.sila(w, 15, 19), w, function(X, Y) sypnij(X, Y, .8, 6, ISK, 6) if i % 3 == 0 then G.dzwiek("ogien", .8, 1) end end, cLA, "ogien") end
			for _, p in q.d.pl do table.insert(poc, { typ = "s4plon", x = w.x + cos(p.a) * p.r, y = w.y + sin(p.a) * p.r, z = 0, t = -.75, dl = .45, stoi = true, kto = w, fr = function(z) return floor(abs(z.t) * 9) % 4 end }) end
		end
		if w.t > 1.2 and Bo.raz(w, "1") then G.dzwiek("g_wiatr", 1, 1.2) G.dzwiek("g_lopot", 1.2, .7) kepy(function(a) return cos(a) * 5, sin(a) * 5 end) Be.ciag(w.x, w.y, 17, -5, 1.4, w) for _, p in q.d.pl do p.r += 7.5 end end
		if w.t > 2.7 and Bo.raz(w, "2") then G.dzwiek("g_lopot", 1.2, .9) kepy(function(a) return -cos(a) * 5.2, -sin(a) * 5.2 end) Be.ciag(w.x, w.y, 17, 4, 1.4, w) for _, p in q.d.pl do p.r = max(3, p.r - 7.8) end end
		if ETAP == 3 and w.t > 4.2 and Bo.raz(w, "3") then G.dzwiek("g_lopot", 1.2, 1) kepy(function(a, r) return -sin(a) * (2.5 + r * .6) + cos(a) * 2, cos(a) * (2.5 + r * .6) + sin(a) * 2 end) end
		if floor(w.t / .5) ~= floor((w.t - dt) / .5) and w.t > 1.2 then G.krag(w.x, w.y, 9, .5, cPA) end
		if w.t > 1.2 + ETAP * 1.5 then Bo.wolny(w, .5) end
	end
	-- 6. od 66%: ucina drzemkę w środku walki. Chrapie ogniem raz z lewej, raz z prawej dziurki; obudzony porządnym łomotem nie wie, gdzie jest
	function S.s4drzemka(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then q.d.hp = w.hp G.dzwiek("zloto", 1, .7) sypnij(w.x, w.y, 3, 26, MON, 8) H.napis("IS HE... NAPPING?", PAP) w.rot = floor(G.kat(dx, dy) / 45 + .5) * 45 end
		for i = 0, 5 do if Bo.raz(w, "c" .. i, .7 + i * .84) then
			local r = w.rot + (i % 2 == 0 and -30 or 30) G.dzwiek("g_miech", 1, .5) Be.stozek(w.x, w.y, r, 27, 10, .6, Bo.sila(w, 22, 27), w, function(X, Y) local x, y = G.kier(r) G.dzwiek("ogien", .9, .8) for k = 1, 4 do sypnij(X + x * k * 2.2, Y + y * k * 2.2, .5 + k * .3, 5, ISK, 6) end end, { od = 1.2, ef = "ogien", kolor = cLA })
			table.insert(poc, { typ = "s4zet", x = w.x, y = w.y, z = 6, vx = .8, vy = .8, t = 0, dl = 1.3, r = .01, dmg = 0, przez = true, kto = w, fr = function(p) p.z = 6 + p.t * 2 return min(2, floor(p.t * 2.4)) end })
		end end
		if w.hp < q.d.hp - w.mhp * .045 then G.dzwiek("g_smok", 1, 1.7) H.napis("RUDE AWAKENING!", ZL) sypnij(w.x, w.y, 3, 26, MON, 9) for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end Bo.okno(w, 2.6) w.wstal = true return end
		if w.t > 5.9 then Bo.wolny(w, .3) end
	end
	-- 7. od 33%: topi własny skarb. Trzy złote rzeki płyną przez arenę i zostają, a walka toczy się dalej
	function S.s4zlote(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then H.napis("MIND THE MELTED GOLD!", ZL) G.dzwiek("g_wdech", 1.1, .6) q.d.f = los(0, 6.28) end
		w.rot = 225
		if w.t > .55 then
			for k = 0, 13 do if Bo.raz(w, "r" .. k, .55 + k * .12) then
				if k % 2 == 0 then G.dzwiek("ogien", .8, 1.2) G.dzwiek("zloto", .5, .7) end
				for i = -1, 1 do local u = -16 + k * 2.4 local v = i * 7.4 + sin(k * .62 + q.d.f + i * 1.9) * 2.6 local X, Y = w.dx + (u + v) * .7071, w.dy + (-u + v) * .7071
					if (X - w.dx) ^ 2 + (Y - w.dy) ^ 2 < 300 then Be.strefa(X, Y, 1.6, .7, Bo.sila(w, 16, 20), w, function(a, b)
						Be.kaluza(a, b, 1.45, 5, { dmg = N.sila(w, 9, 12), ef = "ogien", kolor = cZL }) table.insert(poc, { typ = "s4stop", x = a, y = b, z = 0, t = 0, dl = 5.5, stoi = true, kto = w, fr = function(p) return p.t > 5 and 2 or floor(p.t * 4 + k) % 2 end }) sypnij(a, b, .8, 4, MON, 4)
					end, cZL, "ogien") end end
			end end
		end
		if w.t > 2.5 then Bo.wolny(w, .3) end
	end
	Bo = H.boss(N, RU, "s4smok", {
		S = S, za = "s4trzy", popis = { { "s4lot", "s4kolka", "s4fale", "s4wiatr" }, { "s4drzemka", "s4lot", "s4kolka", "s4fale", "s4wiatr" }, { "s4zlote", "s4lot", "s4fale", "s4drzemka", "s4kolka", "s4wiatr" } },
		odp = { .8, .6, .45 }, v = 4.8, do_ = 5, dlP = 1.8, start = function(q, w) plandeki(w, q) end, faza = function(w, fa, q) w.wstal = nil plandeki(w, q) end,
	})
end

-- ---------- scenki ----------
-- Śpi na złocie w szlafmycy. Kotkowi wypada moneta; smok otwiera jedno oko, potem drugie, wkłada monokl i dopiero wtedy się obraża.
local function moneta(G, x, y, X, Y, dl) table.insert(G.poc(), { wy = true, typ = "s4dukat", x = x, y = y, z = 2, X0 = x, Y0 = y, X = X, Y = Y, t = 0, dl = dl, r = .01, dmg = 0, fr = function(p) return floor(p.t * 14) % 8 end }) end
local function chrap(G, w) table.insert(G.poc(), { wy = true, typ = "s4zet", x = w.x, y = w.y, z = 6, vx = .8, vy = .8, t = 0, dl = 1.4, r = .01, dmg = 0, przez = true, fr = function(p) p.z = 6 + p.t * 2 return min(2, floor(p.t * 2.2)) end }) end
SCENKI.s4smok = { dl = 6.4, im = 4.4, f = function(w, t, N)
	local G = N.G w.rot, w.stan, w.z, w.fazaB, w.wol, w.pod, w.wstal = 45, "scena", 0, 1, nil, nil, nil
	if t < 2 then w.an, w.fr = "spi", floor(t / .5) % 2 if N.raz("c" .. floor(t / .9)) then G.dzwiek("g_miech", .9, .5) chrap(G, w) end if t > 1.2 and N.raz("mon") then G.dzwiek("rzut", .5, 1.6) moneta(G, w.x + 6, w.y - 6, w.x + 1.6, w.y - 1.6, .7) end if t > 1.88 and N.raz("din") then G.dzwiek("zloto", 1.2, 1.4) end
	elseif t < 2.9 then w.an, w.fr = "budzi", 0 if N.raz("oko") then G.dzwiek("g_wdech", .8, .8) end
	elseif t < 3.7 then w.an, w.fr = "budzi", 1 if N.raz("mk") then G.dzwiek("rzmetal", .7, 1.6) end
	elseif t < 4.2 then w.an, w.fr = "zieje", 0 if N.raz("wd") then G.dzwiek("g_wdech", 1.2, .5) G.dzwiek("zloto", 1, .7) N.pyl(w.x, w.y, 3.4, 40, MON, 10) end
	else w.an, w.fr = "krzyk", floor(t * 10) % 4 if N.raz("ryk") then G.dzwiek("g_smok", 1.5, .7) G.dzwiek("wielkie", 1.1, .7) G.wstrzas(13) G.krag(w.x, w.y, 8, .6, O.c(PAL.s4law)) N.pyl(w.x + 2, w.y - 2, 3, 40, ISK, 12, 4) end if N.raz("m" .. floor(t * 5)) then N.pyl(w.x + 2, w.y - 2, 2, 8, ISK, 9, 5) end end
end }
-- Nikt go nie pokonał: po prostu przeszedł na emeryturę. Siada na złocie, wkłada szlafmycę i zasypia.
SMIERC.s4smok = { dl = 7, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45
	if N.raz("sprz") then local l = G.poc() for i = #l, 1, -1 do if l[i].bal then table.remove(l, i) end end end
	if t < 1.4 then w.an, w.fr = "chora", floor(t * 5) % 2 if N.raz("k" .. floor(t / .45)) then G.dzwiek("g_smok", .7, 1.6) N.pyl(w.x + 1.6, w.y - 1.6, .7, 8, DYM, 4, 3) table.insert(G.poc(), { wy = true, typ = "s4kolko", x = w.x + 2, y = w.y - 2, z = 4, vx = 1.4, vy = -1.4, t = 0, dl = 1, r = .01, dmg = 0, przez = true, fr = function(p) return min(2, floor(p.t * 3)) end }) end
	elseif t < 2.7 then w.an, w.fr = "lezy", floor(t * 6) % 2 if N.raz("bum") then G.dzwiek("wielkie", 1.2, .6) G.wstrzas(14) G.krag(w.x, w.y, 7, .6) N.pyl(w.x, w.y, 3.4, 60, MON, 13, 1) table.insert(G.poc(), { wy = true, typ = "s4monokl", x = w.x + 1, y = w.y - 1, z = 3, X0 = w.x + 1, Y0 = w.y - 1, X = w.x + 5, Y = w.y - 4, t = 0, dl = .8, r = .01, dmg = 0, fr = function(p) return floor(p.t * 12) % 8 end }) end
	elseif t < 3.6 then w.an, w.fr = "budzi", 0 if N.raz("sia") then G.dzwiek("zloto", 1.2, .7) G.dzwiek("g_wdech", .8, .6) N.pyl(w.x, w.y, 3.4, 40, MON, 9) end
	else w.an, w.fr = "spi", floor(t / .5) % 2 if N.raz("z" .. floor(t / .9)) then G.dzwiek("g_miech", .8, .5) chrap(G, w) end if N.raz("d" .. floor(t * 5)) then N.pyl(w.x, w.y, 4, 6, MON, 7, 6) end if t > 6.3 and N.raz("kon") then G.dzwiek("wiwat", .8, 1) N.pyl(w.x, w.y, 3, 40, { ZL, PAP, PAL.s4smoj }, 11, 2) end end
end }

return { daj = function(L)
	L.BOSS, L.WEJ = "s4smok", "older than the castle, and prouder"
	L.RADA = "Bite, wing, tail: always in that order. When he flies, strike a ballista to bring him down."
	L.T.s4smok = { n = "SCORCHIBALD", boss = true, hp = 560000, bije = 2.9, exp = 640, zl = { 980, 1280 }, r = 2.4, wys = 6.2, pas = 8.6, prog = 40, hoj = 8, od = 36, go = 60, re = 0, glos = { "g_smok", 1, .8 }, odr = 0, panc = 25, zyw = 35, dud = true, kol = { PAL.s4smo, PAL.s4smoj, PAL.s4brz, PAL.s4law } }
	L.T.s4balw = { n = "LOADED BALLISTA", hp = 4000, exp = 0, zl = { 0, 0 }, r = 1.3, wys = 2.6, pas = 3.4, prog = 99, hoj = 0, od = 90, go = 120, re = 0, glos = { "drewno", .8, .8 }, odr = 0, stoi = true, dud = true, kol = { PAL.srdre, PAL.srdrej, PAL.srzelj } }
	for k, v in M.WYG do require(script.Parent.Sre4m).WYG[k] = v end
	for k, v in M.POC do L.POC[k] = v end
	local ILE = require(script.Parent.Sre4m).ILE for k, v in M.ILE do ILE[k] = v end
	for _, s in { "s4trzy", "s4lot", "s4spada", "s4kolka", "s4fale", "s4wiatr", "s4drzemka", "s4zlote", "s4przest" } do table.insert(L.STANY, s) end
	L.SCENKI, L.SMIERC = SCENKI, SMIERC
	L.startb = function(N) start(N, L.RU) end
end }
