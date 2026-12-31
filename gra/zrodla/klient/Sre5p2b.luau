--!native
--!optimize 2
-- JINGLES THE JESTER: boss poziomu GRIMHOLD COURTYARDS. Łasica w dzwonkach, z berłem w kształcie własnej głowy. Wygląd jest w Sre5p2m.luau.
-- Zwykły atak: berło trzaska raz z przodu, raz z tyłu; najpierw dzwoni dzwonek po tej stronie, po której spadnie.
-- Pomysł: DZIEŃ NA OPAK. Gdy błazen ma smutną maskę, czerwone pola są bezpieczne, a wybucha wszystko poza nimi. W ostatniej fazie maska potrafi zmienić się w trakcie.
-- Pudełka z rękawicą można uderzyć: odwracają się i biją błazna. Po żonglerce zawsze się kłania i spadają mu spodnie.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local H = require(script.Parent.Sre5n)
local M = require(script.Parent.Sre5p2m)
local B = { POC = M.POC, SCENKI = {}, SMIERC = {}, RU = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZL = PAL.papier, PAL.s5zlo
local g = Random.new()
local KON, KRE, SPR, KUR = { PAL.s5fioj, PAL.s5ziej, PAL.s5zloj, PAL.s5dywj, PAP }, { PAP, PAL.s5roz, PAL.s5swi }, { PAL.s5zelj, PAL.s5zel, PAL.s5dyw }, { PAL.s5bruc, PAL.s5bru, PAL.s5magj }

B.T = {
	s5jing = { n = "JINGLES THE JESTER", boss = true, hp = 288000, bije = 2.8, exp = 560, zl = { 820, 1090 }, r = 1.4, wys = 5, pas = 6.8, prog = 40, hoj = 6, od = 36, go = 60, re = 0, glos = { "g_dzwon", .6, 2 }, odr = 0, panc = 26, zyw = 10, kol = { PAL.s5fio, PAL.s5zie, PAL.s5zlo, PAL.s5dyw } },
	s5pudlo = { n = "SURPRISE BOX", hp = 80, exp = 6, zl = { 2, 4 }, r = .9, wys = 1.9, pas = 2.8, prog = 6, hoj = 0, od = 60, go = 90, re = 0, glos = { "g_zebatka", .5, 1.7 }, odr = 0, stoi = true, kol = { PAL.s5fio, PAL.s5zie, PAL.s5zlo } },
}
B.STANY = { "s5berlo", "s5przod", "s5tyl", "s5naopak", "s5naprost", "s5zongl", "s5uklon", "s5pudla", "s5torty", "s5szczudla", "s5bec", "s5gra", "s5drzy", "s5pyk", "s5przest" }
local UD = .82 -- jedno trzaśnięcie berła: dzwonek .3, znak .42
M.WYG.s5jing.st = {
	s5berlo = { "kreci", 4, tempo = 12 }, s5przod = function(w) return "przod", w.t < .7 and 0 or w.t < .78 and 1 or 2 end, s5tyl = function(w) return "tyl", w.t < .7 and 0 or w.t < .78 and 1 or 2 end,
	s5naopak = function(w, czas) return "maska", floor(czas * 6) % 2 end, s5naprost = function(w, czas) return "maska", 2 + floor(czas * 6) % 2 end,
	s5zongl = function(w, czas) if w.t < 1.15 then return "zongl", floor(czas * 9) % 4 end local t = (w.t - 1.15) % .52 return "rzuca", t < .14 and 0 or t < .3 and 1 or 2 end,
	s5uklon = function(w) return "uklon", w.t < .3 and 0 or w.t < .42 and 1 or 2 end, s5pudla = function(w, czas) if w.t < .5 then return "rzuca", w.t < .16 and 0 or 1 end return "krzyk", floor(czas * 9) % 4 end,
	s5torty = function(w) local t = w.t % .95 return "tort", t < .3 and 0 or t < .55 and 1 or 2 end, s5szczudla = function(w) if w.t < .7 then return "krzyk", floor(w.t * 9) % 4 end return "szczud", floor((w.t - .7) / .24) % 4 end, s5bec = { "szczud", 1, 1 },
	s5przest = { "krzyk", 4, tempo = 10 }, ryczy = { "krzyk", 4, tempo = 9 }, oglusz = { "oglusz", 4, tempo = 4 },
}
M.WYG.s5pudlo.st = { s5gra = { "gra", 4, tempo = 7 }, s5drzy = { "drzy", 2, tempo = 14 }, s5pyk = { "pyk", 3, .12 } }

local G_, kot_
local function boss() return H.szukaj(G_, "s5jing") end
-- dzień na opak: zielona obwódka dookoła areny i wielka maska nad błaznem
function B.podloga(ekran) local w = boss() if w and w.stan == "s5naopak" then local X, Y = ekran(w.dx, w.dy) local e = sin(os.clock() * 9) * .25 O.krag(X, Y, 17.6 + e, 0, O.c(PAL.s5ziej)) O.krag(X, Y, 17.1 + e, 0, O.c(PAP)) end end
function B.duszki(dodaj, duszek, czas)
	local w = boss() if not w or w.hp <= 0 then return end
	if w.stan == "s5naopak" or w.stan == "s5naprost" then local f = (w.stan == "s5naopak" and 0 or 2) + floor(czas * 5) % 2 dodaj(duszek("bes5maskaD" .. f, M.maskaD, f), w, 6.2 + sin(czas * 4) * .2)
	elseif w.stan == "s5zongl" and w.t < 1.15 + 5 * .52 then
		local zost = min(5, 5 - floor(max(0, w.t - 1.15) / .52)) for i = 1, zost do local a = czas * 5.2 + i / 5 * 2 * pi local u = sin(a) dodaj(duszek("bes5pilka" .. (i % 4 * 4 + floor(czas * 10) % 4), M.pilka, i % 4 * 4 + floor(czas * 10) % 4), { x = w.x + cos(a) * 1.5, y = w.y + cos(a) * 1.5 }, 5 + u * 1.7) end end
end

function B.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	G_, kot_ = G, kot
	local obrot, gonKota, los, sypnij = N.obrot, N.gonKota, N.los, N.sypnij
	local cPA, cZL, cKR, cEJ = O.c(PAP), O.c(ZL), O.c(PAL.s5swi), O.c(PAL.s5ziej)
	local S, Bo = {}, nil
	local function lec(w, typ, x, y, X, Y, dl, fr, z) table.insert(poc, { typ = typ, x = x, y = y, z = z or 4, X0 = x, Y0 = y, X = X, Y = Y, t = 0, dl = dl, kto = w, fr = fr }) end
	local function konf(x, y, k) sypnij(x, y, 1.6 * (k or 1), floor(18 * (k or 1)), KON, 7) end

	-- 1. zwykły atak: młynek, a potem trzask z przodu, trzask z tyłu; dzwonek mówi, gdzie następny
	local function nast(w, q) q.il = (q.il or 0) + 1 local s = q.sek and q.sek[q.il] if not s then q.il = 0 Bo.wolny(w) return end Bo.stan(w, s) end
	function S.s5berlo(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 520 * dt) if d > 3.4 then gonKota(w, dx, dy, 9, dt) end
		if w.t > .34 then q.il = 0 if fa == 1 then q.sek = { "s5przod", "s5tyl" } elseif fa == 2 then q.sek = { "s5przod", "s5tyl", "s5przod" } else q.sek = {} for i = 1, 4 do q.sek[i] = g:NextNumber() < .5 and "s5przod" or "s5tyl" end if q.sek[1] == q.sek[2] and q.sek[2] == q.sek[3] then q.sek[3] = q.sek[1] == "s5tyl" and "s5przod" or "s5tyl" end end nast(w, q) end
	end
	local function trzask(tyl) return function(w, dt, dx, dy, d, q, fa)
		local rot = w.rot + (tyl and 180 or 0)
		if Bo.raz(w, "d") then if q.il == 1 then w.rot = G.kat(dx, dy) rot = w.rot + (tyl and 180 or 0) end local x, y = G.kier(rot) G.dzwiek("g_dzwon", .9, tyl and 1.5 or 2) table.insert(poc, { typ = "s5dzwon", x = w.x + x * 2.8, y = w.y + y * 2.8, z = 2.4, stoi = true, t = 0, dl = .7, kto = w, fr = function(p) return floor(p.t * 16) % 2 end }) end
		if w.t > .28 and Bo.raz(w, "s") then Be.stozek(w.x, w.y, rot, 84, 6.4, .44, Bo.sila(w, 26, 32), w, function(X, Y) local x, y = G.kier(rot) G.dzwiek("uderzenie", 1, .9) G.dzwiek("g_smiechK", .5, 1.6) G.wstrzas(6) sypnij(X + x * 3, Y + y * 3, 1.8, 18, KUR, 8) end) end
		if w.t > UD + .06 then nast(w, q) end
	end end
	S.s5przod, S.s5tyl = trzask(false), trzask(true)

	-- 2. dzień na opak. Smutna maska: stać na czerwonym. Wesoła: jak zawsze
	local function maskaNast(w, q, fa)
		q.op = (q.op or ({ 3, 4, 5 })[fa]) - 1
		if q.op < 0 then q.op = nil Bo.wolny(w, .6) return end
		local st = "s5naopak" if fa == 3 and q.op < 4 and q.op % 2 == 1 and g:NextNumber() < .75 then st = "s5naprost" end
		if st ~= w.stan then G.dzwiek("g_pop", 1, st == "s5naprost" and 1.4 or .8) end Bo.stan(w, st)
	end
	local DL = { 1.75, 1.55, 1.4 }
	local function wybuch(w, X, Y) G.dzwiek("wielkie", .9, 1.3) G.dzwiek("g_smiechM", .5, 1.7) G.wstrzas(7) for i = 0, 11 do local a = i * pi / 6 konf(w.dx + cos(a) * (5 + i % 3 * 4.5), w.dy + sin(a) * (5 + i % 3 * 4.5), .6) end end
	function S.s5naopak(w, dt, dx, dy, d, q, fa)
		local e, dl = q.d, DL[fa]
		if Bo.raz(w, "a") then
			if not q.op then q.op = ({ 3, 4, 5 })[fa] - 1 end
			if q.op == ({ 3, 4, 5 })[fa] - 1 then H.napis(fa == 3 and "WATCH THE MASK!" or "OPPOSITE DAY! STAND ON RED!", PAL.s5ziej) G.dzwiek("werbel", .8, 1.1) end
			q.ks = (q.ks or 0) % 3 + 1 e.k = q.ks G.dzwiek("g_dzwon", .8, 1.2)
			local a = los(0, 6.28)
			if e.k == 1 then e.X, e.Y = Bo.wArenie(w, kot.x + cos(a) * 5, kot.y + sin(a) * 5, 14) Be.strefa(e.X, e.Y, 2.9, dl, 0, w)
			elseif e.k == 2 then -- pas w poprzek areny, obok kotka
				local c, s = cos(a), sin(a) local X, Y = Bo.wArenie(w, kot.x - s * 4.4, kot.y + c * 4.4, 13) e.X, e.Y, e.rot = X - c * 26, Y - s * 26, math.deg(a) + 90 Be.pas(e.X, e.Y, e.rot, 52, 2, dl, 0, w)
			else local b = math.deg(math.atan2(dy, dx)) + 90 + (g:NextNumber() < .5 and 1 or -1) * los(62, 84) e.X, e.Y, e.rot = w.x, w.y, b Be.stozek(w.x, w.y, b, 27, 18, dl, 0, w) end
		end
		if w.t > dl - .3 and Bo.raz(w, "b") then -- na chwilę widać, co naprawdę wybuchnie: wszystko dookoła
			local si, f = Bo.sila(w, 26, 32), function(X, Y) wybuch(w, X, Y) end
			if e.k == 1 then Be.stozek(e.X, e.Y, 0, 180, 36, .3, si, w, f, { od = 3, kolor = cEJ })
			elseif e.k == 2 then for q_ = -1, 1, 2 do local x, y = G.kier(e.rot + 90 * q_) Be.pas(e.X + x * 17.2, e.Y + y * 17.2, e.rot, 52, 15, .3, si, w, q_ == 1 and f or nil, { kolor = cEJ }) end
			else Be.stozek(e.X, e.Y, e.rot + 180, 151, 36, .3, si, w, f, { kolor = cEJ }) end
		end
		if w.t > dl + .35 then maskaNast(w, q, fa) end
	end
	function S.s5naprost(w, dt, dx, dy, d, q, fa)
		local dl = 1.05
		if Bo.raz(w, "a") then q.ks = (q.ks or 0) % 3 + 1 G.dzwiek("g_dzwon", .8, 1.9) local X, Y = kot.x + G.zx(w, .4), kot.y + G.zy(w, .4) local si = Bo.sila(w, 26, 32) local f = function(x, y) G.dzwiek("wielkie", .8, 1.4) G.wstrzas(6) konf(X, Y, 1.4) end
			if q.ks == 1 then Be.strefa(X, Y, 4.2, dl, si, w, f) elseif q.ks == 2 then local a = los(0, 6.28) Be.pas(X - cos(a) * 26, Y - sin(a) * 26, math.deg(a) + 90, 52, 2.6, dl, si, w, f) else Be.stozek(w.x, w.y, G.kat(X - w.x, Y - w.y), 40, 18, dl, si, w, f) end end
		if w.t > dl + .3 then maskaNast(w, q, fa) end
	end

	-- 3. żonglerka: rzuca wszystkim, co ma; każda rzecz odbija się jeszcze dwa razy w tę samą stronę. Na koniec ukłon i spodnie
	function S.s5zongl(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 420 * dt)
		if Bo.raz(w, "z") then G.dzwiek("werbel", .8, 1.3) end
		for i = 0, 4 do if Bo.raz(w, "r" .. i, 1.29 + i * .52) then
			local k = (i + 1) % 4 local fr = function(p) return k * 4 + floor(p.t * 14) % 4 end
			for j = 0, fa == 3 and 1 or 0 do
				local X, Y = kot.x + G.zx(w, .5), kot.y + G.zy(w, .5) if j == 1 then local a = los(0, 6.28) X, Y = X + cos(a) * 4.4, Y + sin(a) * 4.4 end X, Y = Bo.wArenie(w, X, Y, 17)
				local a = math.atan2(Y - w.y, X - w.x) G.dzwiek("rzut", .8, 1 + i * .08) lec(w, "s5pilka", w.x, w.y, X, Y, .72, fr)
				local function odbij(x, y, n) G.dzwiek("g_pop", .7, 1 + n * .2) sypnij(x, y, 1, 8, KUR, 5) if n >= (fa == 1 and 1 or 2) then return end local x2, y2 = x + cos(a) * 3.7, y + sin(a) * 3.7 lec(w, "s5pilka", x, y, x2, y2, .5, fr, .3) Be.strefa(x2, y2, 1.6, .5, Bo.sila(w, 15, 19), w, function(p, r) odbij(p, r, n + 1) end) end
				Be.strefa(X, Y, 1.9, .72, Bo.sila(w, 19, 24), w, function(p, r) odbij(p, r, 0) end)
			end
		end end
		if w.t > 1.29 + 5 * .52 + .5 then Bo.stan(w, "s5uklon") end
	end
	function S.s5uklon(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then w.rot = G.kat(dx, dy) G.dzwiek("wiwat", .7, 1) Be.stozek(w.x, w.y, w.rot, 50, 4.6, .42, Bo.sila(w, 18, 22), w, function() G.dzwiek("g_dzwon", 1, 1.6) end) end
		if w.t > .8 then G.dzwiek("szmata", 1.2, .8) G.dzwiek("g_pop", 1, .7) G.dzwiek("g_smiechK", .9, 1.2) H.napis("OOPS! MY TROUSERS!", PAL.s5roz) Bo.okno(w, 3.1) end
	end

	-- 4. pudełka niespodzianki: grają, po kolei wyskakuje z nich rękawica. Uderzone pudełko odwraca się do błazna
	function S.s5pudla(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 360 * dt)
		if Bo.raz(w, "a") then
			q.cios = 0 if (q.znP or 0) < 2 then q.znP = (q.znP or 0) + 1 H.napis("HIT A BOX, TURN THE JOKE!", ZL) end G.dzwiek("rzut", 1, .8)
			local n = ({ 4, 5, 6 })[fa] local a0 = los(0, 6.28)
			for i = 1, n do local a = a0 + i / n * 2 * pi local X, Y = Bo.wArenie(w, kot.x + cos(a) * 5.4, kot.y + sin(a) * 5.4, 16) lec(w, "s5pilka", w.x, w.y, X, Y, .7, function(p) return floor(p.t * 12) % 4 end)
				Be.strefa(X, Y, 1.5, .7, Bo.sila(w, 16, 20), w, function(x, y) local v = Bo.postaw(w, "s5pudlo", x, y) if v then v.t, v.stan, v.s5kol = 0, "s5gra", i end sypnij(x, y, .8, 8, KON, 5) G.dzwiek("g_pop", .8, 1.2) end) end
		end
		if w.t > 1.6 then w.kro += dt if w.kro > 1.5 then w.kro = 0 local X, Y = Bo.wArenie(w, kot.x, kot.y, 17) lec(w, "s5skorka", w.x, w.y, X, Y, .7, function(p) return floor(p.t * 10) % 4 end) G.dzwiek("rzut", .6, 1.5) Be.strefa(X, Y, 1.4, .7, Bo.sila(w, 12, 15), w, function(x, y) Be.kaluza(x, y, 1.2, 3, { dmg = 0, ef = "lep", kolor = cZL }) end) end end
		if (q.cios or 0) >= 2 then q.cios = 0 for _, v in Bo.sludzy(w, "s5pudlo") do Bo.usun(v) end Bo.sprzataj(w) H.napis("PUNCHLINE!", ZL) G.wstrzas(8) Bo.okno(w, 3.4) return end
		if w.t > 1.4 and #Bo.sludzy(w, "s5pudlo") == 0 then Bo.wolny(w, .4) end
	end
	B.RU.s5pudlo = function(w, dt, dx, dy, d, gon)
		w.t += dt local p = w.pan if not p or p.hp <= 0 or p.stan == "s5przest" then Bo.usun(w) return end
		w.z = 0
		if w.stan == "s5pyk" then if w.t > .5 then konf(w.x, w.y, .5) Bo.usun(w) end return end
		if w.hp < w.mhp and not w.s5obr then w.s5obr = true w.stan, w.t = "s5drzy", 0 G.dzwiek("g_zebatka", 1, 1.9) end
		if w.s5obr then
			w.hp = max(1, w.hp) w.rot = G.kat(p.x - w.x, p.y - w.y)
			if w.t > .4 then w.stan, w.t = "s5pyk", 0 G.dzwiek("g_pop", 1, .8) local X, Y = p.x, p.y local r = sqrt((X - w.x) ^ 2 + (Y - w.y) ^ 2) local dl = max(.12, r / 30) table.insert(poc, { typ = "s5rekaw" .. H.k16(w.rot), wy = nil, x = w.x, y = w.y, z = 1, vx = (X - w.x) / dl, vy = (Y - w.y) / dl, t = 0, dl = dl, r = .01, dmg = 0, przez = true, kto = p, fr = function() return 0 end,
				po = function(x, y) if p.hp > 0 then p.hp = max(1, p.hp - p.mhp * .012) p.bl = .15 G.dzwiek("uderzenie", 1.2, 1) G.dzwiek("g_dzwon", .9, 1.7) G.wstrzas(5) konf(x, y, 1) local q = Bo.mozg(p) q.cios = (q.cios or 0) + 1 end end }) end
			return
		end
		local pop = 1.5 + (w.s5kol or 1) * .62
		if w.t < pop - .55 then w.stan = "s5gra" w.rot = floor(G.kat(kot.x - w.x, kot.y - w.y) / 45 + .5) * 45
		elseif not w.s5zap then w.s5zap, w.stan = true, "s5drzy" w.rot = G.kat(kot.x - w.x, kot.y - w.y) G.dzwiek("g_zebatka", .8, 1.5) Be.pas(w.x, w.y, w.rot, 9, 1, .55, Bo.sila(p, 21, 26), p, function() G.dzwiek("uderzenie", .9, 1.3) end, { od = .8 }) end
		if w.t > pop then w.stan, w.t = "s5pyk", 0 G.dzwiek("g_pop", 1, 1.1) local x, y = G.kier(w.rot) table.insert(poc, { typ = "s5rekaw" .. H.k16(w.rot), x = w.x, y = w.y, z = .6, vx = x * 40, vy = y * 40, t = 0, dl = .2, r = .01, dmg = 0, przez = true, kto = p, fr = function() return 0 end }) end
	end

	-- 5. od 66%: torty. Trzy serie po trzy, krem się klei, a na deser jeden na dwanaście osób
	function S.s5torty(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 360 * dt)
		for i = 0, 2 do if Bo.raz(w, "t" .. i, .55 + i * .95) then G.dzwiek("rzut", .9, .9) local a = los(0, 6.28)
			for k = 0, 2 + (fa == 3 and 1 or 0) do local X, Y = kot.x + G.zx(w, .4), kot.y + G.zy(w, .4) if k > 0 then local b = a + k * (fa == 3 and 2.09 or pi) X, Y = X + cos(b) * 4.3, Y + sin(b) * 4.3 end X, Y = Bo.wArenie(w, X, Y, 17.5)
				lec(w, "s5tortP", w.x, w.y, X, Y, .8, function(p) return floor(p.t * 12) % 4 end) Be.strefa(X, Y, 2, .8, Bo.sila(w, 19, 24), w, function(x, y) G.dzwiek("g_plusk", .8, 1.2) sypnij(x, y, 1.6, 14, KRE, 7) Be.kaluza(x, y, 1.8, 2.6, { dmg = 0, ef = "lep", kolor = cKR }) end, nil, k == 0 and "mieta" or nil) end
		end end
		if Bo.raz(w, "W", 3.4) then H.napis("DESSERT!", PAL.s5roz) G.dzwiek("g_smiechM", 1, 1.4) G.dzwiek("rzut", 1.2, .5) local X, Y = Bo.wArenie(w, kot.x, kot.y, 15) lec(w, "s5tortP", w.x, w.y, X, Y, 1.35, function(p) return 4 + floor(p.t * 8) % 4 end, 6)
			Be.strefa(X, Y, 5.4, 1.35, Bo.sila(w, 32, 39), w, function(x, y) G.dzwiek("wielkie", 1, 1) G.dzwiek("g_plusk", 1.2, .6) G.wstrzas(10) sypnij(x, y, 4, 44, KRE, 11) Be.fala(x, y, 5, 13, 9, Bo.sila(w, 17, 21), w, { kolor = cKR }) end) end
		if w.t > 5 then Bo.wolny(w, .5) end
	end

	-- 6. od 33%: szczudła. Coraz szybsze kroki prosto na kotka; dość ciosów w szczudła i leci jak kłoda
	function S.s5szczudla(w, dt, dx, dy, d, q, fa)
		local e = q.d
		if Bo.raz(w, "a") then e.hp0, e.i, e.nast = w.hp, 0, .75 H.napis("KNOCK HIM OFF THE STILTS!", ZL) G.dzwiek("drewno", 1, 1.4) end
		obrot(w, G.cel(w, dx, dy), 240 * dt)
		if w.t > .7 then
			local v = min(5.4, 2.6 + w.t * .45) if d > 1.2 then gonKota(w, dx, dy, v, dt) end
			if w.t > e.nast then e.i += 1 local co = max(.36, .56 - e.i * .014) e.nast += co local bok = e.i % 2 == 0 and 1 or -1 local x, y = G.kier(w.rot) local X, Y = w.x + x * (v * .4 + .8) - y * bok * 1.25, w.y + y * (v * .4 + .8) + x * bok * 1.25
				Be.strefa(X, Y, 1.95, .42, Bo.sila(w, 21, 26), w, function(p, r) G.dzwiek("drewno", 1, .6) G.wstrzas(4) sypnij(p, r, 1, 8, KUR, 6) end) end
			if e.hp0 - w.hp > w.mhp * .032 then e.hp0 = -1e9 G.dzwiek("g_drzewopada", 1, 1.4) H.napis("TIMBER!", ZL) Bo.stan(w, "s5bec") w.rot = G.kat(dx, dy) return end
		end
		if w.t > 8.4 then Be.strefa(w.x, w.y, 4.4, .6, Bo.sila(w, 24, 29), w, function(X, Y) G.wstrzas(7) G.dzwiek("uderzenie", 1, .8) konf(X, Y, 1.6) end) Bo.wolny(w, .8) end
	end
	function S.s5bec(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then Be.pas(w.x, w.y, w.rot, 8.4, 1.6, .55, Bo.sila(w, 24, 29), w, function(X, Y) G.dzwiek("wielkie", 1, 1) G.wstrzas(9) local x, y = G.kier(w.rot) for i = 1, 4 do sypnij(X + x * i * 1.8, Y + y * i * 1.8, 1.2, 8, KON, 7) end end) end
		if w.t > .6 then Bo.okno(w, 3.8) end
	end

	Bo = H.boss(N, B.RU, "s5jing", {
		S = S, za = "s5berlo", do_ = 3.6, v = 6.6, odp = { .7, .5, .35 },
		popis = { { "s5naopak", "s5zongl", "s5pudla" }, { "s5torty", "s5naopak", "s5pudla", "s5zongl" }, { "s5szczudla", "s5naopak", "s5torty", "s5pudla", "s5zongl" } },
		faza = function(w, fa, q) q.op, q.il, q.sek, q.cios = nil, 0, nil, 0 konf(w.x, w.y, 2.4) if fa == 2 then H.napis("WHO ORDERED PIE?", PAL.s5roz) else H.napis("GRAND FINALE!", ZL) end end,
	})
end

-- ---------- scenki ----------
-- Na scenie stoi wielkie pudło z korbką. Gra, gra, gra… i nic. A potem wyskakuje błazen, kłania się i spadają mu spodnie
B.SCENKI.s5jing = { dl = 6, im = 4.3, f = function(w, t, N)
	local G = N.G w.rot, w.stan, w.z, w.fazaB, w.wol = 45, "scena", 0, 1, nil
	if N.raz("paka") then table.insert(G.poc(), { wy = true, typ = "s5paka", x = w.x - .06, y = w.y + .06, z = 0, stoi = true, t = 0, dl = 6, fr = function(p) return p.t < 1.7 and 0 or p.t < 2.5 and floor(p.t * 14) % 2 or 2 end }) end
	if t < 2.5 then
		w.an, w.fr, w.z = "krzyk", 0, -30 -- jeszcze w pudle
		if t < 1.7 and N.raz("n" .. floor(t / .2)) then G.dzwiek("g_dzwon", .5, ({ 1.5, 1.7, 1.9, 1.5, 1.7, 2, 1.9, 1.7, 1.5 })[floor(t / .2) + 1]) end
		if t > 1.7 and N.raz("d" .. floor(t / .16)) then G.dzwiek("g_zebatka", .6, 1.4) G.wstrzas(2) end
	elseif t < 3.3 then local e = (t - 2.5) / .8 w.an, w.fr = e < .75 and "szczud" or "krzyk", floor(t * 10) % 4 w.z = 2.2 + sin(e * pi) * 7 w.x, w.y = w.dx + e * 2.6, w.dy - e * 2.6 if N.raz("hop") then G.dzwiek("g_pop", 1.3, .6) G.dzwiek("wiwat", 1, 1) G.wstrzas(9) N.pyl(w.x, w.y, 2, 50, KON, 11, 2) end w.z *= 1 - max(0, e - .75) * 4
	elseif t < 4.1 then w.an, w.fr = "uklon", t < 3.45 and 0 or t < 3.6 and 1 or 2 if N.raz("lad") then G.dzwiek("uderzenie", .8, 1.3) N.pyl(w.x, w.y, 1.6, 14, KUR, 6) G.dzwiek("g_dzwon", .9, 1.8) end
	elseif t < 5 then w.an, w.fr = "oglusz", floor(t * 6) % 4 if N.raz("sp") then G.dzwiek("szmata", 1.2, .8) G.dzwiek("g_smiechK", 1.1, 1.2) end
	else w.an, w.fr = "krzyk", floor(t * 9) % 4 if N.raz("ryk") then G.dzwiek("g_smiechM", 1.3, 1.5) G.dzwiek("g_dzwon", 1, 1.3) G.wstrzas(7) G.krag(w.x, w.y, 6, .6) N.pyl(w.x, w.y, 2.4, 30, KON, 10, 2) end end
end }
-- Poślizgnie się na własnej skórce, wpada do pudła, wieko trzask. Po chwili wyskakuje chorągiewka
B.SMIERC.s5jing = { dl = 6.2, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45
	if t < 1.2 then w.an, w.fr = "krzyk", floor(t * 10) % 4 if N.raz("sm" .. floor(t / .5)) then G.dzwiek("g_smiechM", 1, 1.5 - t * .3) end if N.raz("skor") then table.insert(G.poc(), { wy = true, typ = "s5skorka", x = w.x + .9, y = w.y - .9, z = 0, stoi = true, t = 0, dl = 2, fr = function() return 0 end }) end
	elseif t < 2.1 then local e = (t - 1.2) / .9 w.an, w.fr = "pada", 0 w.z = sin(e * pi) * 5 if N.raz("sl") then G.dzwiek("g_plusk", 1, 1.6) G.dzwiek("g_piskK", 1, 1.3) G.wstrzas(4) end
	elseif t < 3.3 then w.an, w.fr = "pada", 1 + floor(t * 5) % 2 if N.raz("bec") then G.dzwiek("wielkie", 1, 1.1) G.dzwiek("g_dzwon", 1, .8) G.wstrzas(9) N.pyl(w.x, w.y, 2.4, 24, KUR, 7) end
		if N.raz("paka") then table.insert(G.poc(), { wy = true, typ = "s5paka", x = w.x + .1, y = w.y - .1, z = 16, stoi = true, t = 0, dl = 4.6, fr = function(p) p.z = p.t < .9 and 16 or max(0, 16 - (p.t - .9) ^ 2 * 90) return p.t < 2.4 and (p.t > 1.5 and floor(p.t * 14) % 2 or 0) or 3 end }) end
	else w.an, w.fr, w.z = "pada", 1, -30
		if t > 3.4 and N.raz("trz") then G.dzwiek("drewno", 1.3, .5) G.wstrzas(10) G.krag(w.x, w.y, 5, .5) N.pyl(w.x, w.y, 2.6, 26, KUR, 8) end
		if t > 4.5 and N.raz("fl") then G.dzwiek("g_pop", 1.2, 1) G.dzwiek("wiwat", 1, .9) N.pyl(w.x, w.y, 2, 40, KON, 10, 3) end
		if t > 5.7 and N.raz("koniec") then N.pyl(w.x, w.y, 2.4, 40, KON, 11, 2) G.dzwiek("g_smiechK", .9, 1.4) end end
end }
B.M = M
return B
