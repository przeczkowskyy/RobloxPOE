--!native
--!optimize 2
-- Mama Roc: walka. Jeden pomysł: burza, którą kotek kieruje. Pioruny biją w żelazne pióra i w ślad kotka, a gdy Mama stoi za blisko, dostaje sama i pada ogłuszona.
-- Drugi pomysł to jajka: nierozbite pękają, a pisklę woła mamę tam, gdzie akurat biega. Wygląd: Pus3c.luau, liczby: Pus3.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = require(script.Parent.Pus3c)
local B = { RU = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local g = Random.new()
local function kol(h) return R.u32(R.hx(h)) end
local cSZP, cPIO, cISK, cJAJ, cINK = kol(PAL.czerj), kol(PAL.blysk), kol(PAL.p3prad), kol(PAL.zloto), kol(PAL.tusz)
local ISK, PIERZE, ZIEM, SKOR = { PAL.blysk, PAL.p3gromj, PAL.p3prad }, { PAL.p3pio, PAL.p3pioj, PAL.p3piok, PAL.stalj }, { PAL.p3skala, PAL.p3skalaj, PAL.p3pyl, PAL.p3fio }, { PAL.p3jajo, PAL.papier, PAL.zloto }
local DREW = { PAL.p3drew, PAL.p3drewj, PAL.p3drewc, PAL.p3krem }
B.PIERZE = PIERZE

-- pociski: funkcje znoszą każdą klatkę 0..15, bo u gości kolegi klatkę wybiera zwykły zegar, dopóki B.pocisk jej nie ustawi
B.POC = {
	p3piorun = function(f) return M.piorun(f % 4) end, p3chmurka = function(f) return M.chmurka(f % 4) end, p3pioroL = function(f) return M.pioro(f % 8) end, p3pioroW = function() return M.pioro(8) end,
	p3pioroN = function(f) return M.pioro(9 + f % 4) end, p3pioroS = function() return M.pioro(13) end, p3jajolot = function(f) return M.jajolot(f % 8) end, p3zoltko = function(f) return M.zoltko(min(1, f)) end,
	p3szpon = function(f) return M.szpon(f % 16 * 22.5) end, p3piorko = function(f) return M.piorko(f % 8) end,
	p3slad = function(f) local o = R.model(f % 16 * 22.5, 1.6) for i = -1, 1 do o:m(i * 4, 0, 0, 1.6, 21 - abs(i) * 4, .3, PAL.p3skalac) o:m(i * 4 + 1.2, abs(i) * 2, 0, .8, 17 - abs(i) * 4, .7, PAL.p3skalaj) end return R.duszek(o, { prog = .4, cien = false }) end,
	p3ucieka = function(f) return M.piskle(f % 2 * 45, "wola", f % 2) end,
}
-- gałęzie na gniazdo lecą całym rojem, więc ich obrazki liczą się raz i zawczasu (B.zadania)
for n, f in { p3galazL = M.wiazka, p3galazS = function(k) return M.galaz(k * 45, 2) end } do local go = {} B.POC[n] = function(k) k %= 8 go[k] = go[k] or f(k) return go[k] end end
function B.pocisk(p)
	local ty = p.typ p.p3 = true
	if ty == "p3piorun" then p.fr = function(q) return q.t > .22 and 3 or floor(q.t * 18) % 3 end
	elseif ty == "p3chmurka" then p.fr = function(q) return q.t > q.dl - .16 and 3 or floor(q.t * 9) % 3 end
	elseif ty == "p3zoltko" then p.fr = function(q) return q.t < .08 and 0 or 1 end
	elseif ty == "p3szpon" then local f = floor(math.deg(math.atan2(p.vy or 0, p.vx or 1)) / 22.5 + 4.5) % 16 p.fr = function() return f end
	elseif ty == "p3slad" then local f = floor((p.r or .25) * 4 - .5) % 16 p.fr = function() return f end
	elseif ty == "p3galazS" then local f = floor((p.r or .25) * 4 - .5) % 8 p.fr = function() return f end
	elseif ty:sub(1, 7) == "p3pioro" then p.fr = function(q) return floor(q.t * 11) % 8 end end
end

B.STANY = { "p3ryk", "p3dziob", "p3utkw", "p3piora", "p3jaja", "p3start", "p3cien", "p3laduje", "p3zbiera", "p3chmura", "p3lapie", "p3trzyma", "p3gniazdo", "p3prad", "p3oglusz", "p3wezwij", "p3czule", "p3peka", "p3wola", "p3wlot", "p3pada", "p3tuli", "p3odlot" }
-- jaka poza do jakiego stanu; prawda w drugim polu = wystarczy osiem obrotów (mniej obrazków w pamięci)
local POZA = {
	p3ryk = "krzyk", p3chmura = "krzyk", p3utkw = "utkw", p3piora = "piora", p3jaja = "siada", p3start = "leci", p3laduje = "szpony", p3zbiera = "zadysz", p3lapie = "szpony", p3trzyma = "utkw",
	p3prad = "prad", p3oglusz = "oglusz", p3wezwij = "szpony", p3czule = "tuli", p3wlot = "leci", p3pada = "lezy", p3tuli = "tuli", p3odlot = "leci", ryczy = "krzyk",
}
local TAKT = .56 -- jedno dziobnięcie
-- gniazdo: promień ścianki i chwile: kiedy Mama wzlatuje, znika nad chmurami, wraca, siada, wstaje
local GN, G1, G2, G3, G4, G5 = 4, 1.25, 1.95, 3.95, 4.35, 6.1
function B.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "p3jajko" then local f = st == "p3peka" and 4 + floor(czas * 14) % 4 or floor(czas * (2 + t * .8)) % 4 return duszek("p3jj" .. f, M.jajo, f) end
	if w.typ == "p3piskle" then local an = st == "p3wola" and "wola" or "biega" local f = an == "wola" and floor(czas * 12) % 2 or floor(czas * 9) % 4 return duszek(`p3ps{an}{r}{f}`, M.piskle, r * 22.5, an, f) end
	if w.typ == "p3galaz" then local f = w.hp < w.mhp * .6 and 1 or 0 return duszek(`p3gl{r}{f}`, M.galaz, r * 22.5, f) end
	if w.pod and (st == "p3gniazdo" or st == "p3cien" or st == "p3laduje") then return nil end -- jest nad chmurami: widać tylko cień i szpony
	local an, f = POZA[st] or "stoi", floor(czas * 4) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza * .55) % 8
	elseif st == "p3dziob" then local e = t % TAKT an, f = "dziob", e < .2 and 0 or e < .4 and 1 or 2
	elseif st == "p3piora" then f = t < .5 and 0 or t < .62 and 1 or 2
	elseif st == "p3gniazdo" then
		if t < G1 then an, f = "piora", t < .45 and 0 or 1 + floor(t * 9) % 2
		elseif t < G2 then an, f = "leci", floor(czas * 8) % 4
		elseif t < G4 then an, f = "szpony", floor(czas * 6) % 2
		else an, f = "siada", floor(czas * 3) % 2 end
	elseif an == "leci" then f = floor(czas * 8) % 4
	elseif an == "prad" then f = floor(t * 16) % 2
	elseif an == "oglusz" then f = floor(czas * 5) % 4
	elseif an ~= "stoi" then f = floor(czas * (an == "krzyk" and 12 or an == "utkw" and 7 or 4)) % 2 end
	if an ~= "stoi" and an ~= "idzie" and an ~= "dziob" then r = floor(r / 2 + .5) % 8 * 2 end
	local z = w.fazaB == 3 and "z" or ""
	return duszek(`p3r{an}{r}{f}{z}`, M.roc, r * 22.5, an, f, w.fazaB == 3)
end
function B.zadania(l, duszek)
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, dziob = 3 } do for f = 0, n - 1 do table.insert(l, function() duszek(`p3r{an}{r}{f}`, M.roc, r * 22.5, an, f, false) end) end end end
	for r = 0, 14, 2 do for f = 0, 1 do table.insert(l, function() duszek(`p3gl{r}{f}`, M.galaz, r * 22.5, f) end) end end
	for f = 0, 7 do table.insert(l, function() B.POC.p3galazL(f) B.POC.p3galazS(f) end) end
end

local NN, G, kot, Be, poc = nil, nil, nil, nil, nil
-- pierwsza liczba to waga, druga: od której części walki
B.ATAK = { p3dziob = { 3, 1 }, p3piora = { 2.6, 1 }, p3jaja = { 1.7, 1 }, p3start = { 2, 1 }, p3chmura = { 2.4, 2 }, p3lapie = { 2, 2 }, p3gniazdo = { 3.4, 3 } }
function B.start(N)
	NN, G, kot, Be, poc = N, N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, sila, los, sypnij, przywolaj = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij, N.przywolaj
	local S = {}
	B.S = S
	local function st(w, s) w.s = {} nowyStan(w, s) end
	local function wolny(w, odp) st(w, "stoi") w.odp = odp or .5 end
	-- miejsce na arenie: elipsa 16 na 12 klocków wokół środka; r = jak blisko brzegu wolno
	local function naPol(w, x, y, r) local a, b = (x - w.dx) / 16, (y - w.dy) / 12 local d = sqrt(a * a + b * b) if d > r then x, y = w.dx + a / d * r * 16, w.dy + b / d * r * 12 end return G.wolne(x, y) end
	local function mozg(w) if not w.wol then w.wol = { slad = {}, sT = 0, odpr = 0, ost = "" } w.s = {} end return w.wol end
	local function rzuc(p) p.t = p.t or 0 B.pocisk(p) table.insert(poc, p) return p end
	-- gdzie był kotek przed chwilą (t sekund)
	local function dawniej(q, t) local n = #q.slad local p = q.slad[max(1, n - floor(t / .05))] if p then return p[1], p[2] end return kot.x, kot.y end
	local BEZ = { p3prad = true, p3oglusz = true, p3gniazdo = true, p3ryk = true, p3start = true, p3cien = true, p3laduje = true, p3wezwij = true }
	local function porazona(w, q)
		if q.odpr > 0 or BEZ[w.stan] or w.pod or (w.z or 0) > 1.2 or w.hp <= 0 then return end
		q.odpr = 9 st(w, "p3prad") w.z = 0 G.dzwiek("grom", 1, .7) G.dzwiek("pisk", 1, .4) G.wstrzas(8) sypnij(w.x, w.y, 2.4, 22, ISK, 9)
		for i = 1, 5 do rzuc({ typ = "p3piorko", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = w.x + los(-5, 5), Y = w.y + los(-5, 5), dl = los(.9, 1.4), dmg = 0, kto = w }) end
	end
	B.porazona = porazona
	local function piorun(w, X, Y)
		rzuc({ typ = "p3piorun", x = X, y = Y, z = 0, dl = .34, stoi = true, kto = w })
		G.dzwiek("grom", .75, los(.9, 1.15)) G.wstrzas(4) sypnij(X, Y, 1.2, 9, ISK, 8)
		local q = w.wol
		if q and (w.x - X) ^ 2 + (w.y - Y) ^ 2 < 9.6 then porazona(w, q) end
	end
	-- ---------- burza: żyje własnym życiem, bez względu na to, co robi Mama ----------
	local function burza(w, dt, q, fa)
		local b = q.burza
		if b then
			b.t += dt
			for i, p in b.p do
				local T = 1.25 + i * .28
				if not p.zn and b.t > T then p.zn = true Be.strefa(p.x, p.y, 2.3, .9, sila(w, 22, 28), w, function(X, Y) piorun(w, X, Y) p.nal = true if p.d then p.d.dl = 0 end p.d = rzuc({ typ = "p3pioroN", x = X, y = Y, z = 0, dl = 9, stoi = true, kto = w }) end, cPIO) end
			end
			local n = #b.p
			if not b.siec and b.t > 1.25 + n * .28 + 1.1 then
				b.siec, b.lin = b.t, {}
				local krok = fa == 3 and n > 4 and 2 or 1 -- pod koniec walki prąd układa się w gwiazdę
				for i = 1, n do local a, c = b.p[i], b.p[(i - 1 + krok) % n + 1] local x, y = c.x - a.x, c.y - a.y local d = sqrt(x * x + y * y) if d > 1.4 then table.insert(b.lin, { a.x, a.y, x / d, y / d, d }) Be.promien({ x = a.x, y = a.y, a = math.atan2(y, x), da = 0, od = .4, za = d - .4, uprz = .75, dl = 2.3, sz = .42, dmg = sila(w, 16, 22), kto = w }) end end
				G.dzwiek("chaos", .8, 1.7)
			end
			if b.siec then
				local e = b.t - b.siec
				if e > .75 and e < 3 then for _, l in b.lin do local x, y = w.x - l[1], w.y - l[2] local u = x * l[3] + y * l[4] if u > 0 and u < l[5] and abs(x * l[4] - y * l[3]) < 1.5 then porazona(w, q) break end end end
				if e > 3.1 then for _, p in b.p do if p.d then p.d.dl = 0 rzuc({ typ = "p3pioroS", x = p.x, y = p.y, z = 0, dl = 1.6, stoi = true, kto = w }) end end q.burza = nil end
			end
		end
		-- chmurka idzie za kotkiem i co chwilę bije w miejsce, w którym stał: da się ją zaprowadzić pod Mamę
		local c = q.chm
		if c then
			c.t -= dt
			if c.t <= 0 then
				c.n -= 1 c.t = c.n % 3 == 0 and .95 or .6
				local X, Y = naPol(w, kot.x + G.zx(w, .1), kot.y + G.zy(w, .1), 1.15)
				rzuc({ typ = "p3chmurka", x = X, y = Y, z = 7.4, dl = .98, stoi = true, kto = w }) Be.strefa(X, Y, 2.1, .92, sila(w, 20, 26), w, function(x, y) piorun(w, x, y) end, cPIO)
				if c.n <= 0 then q.chm = nil end
			end
		end
	end
	-- ---------- ataki ----------
	function S.p3ryk(w)
		if not w.s.r and w.t > .4 then w.s.r = true G.dzwiek("wielkie", 1, .6) G.dzwiek("pisk", 1, .35) G.wstrzas(9) Be.fala(w.x, w.y, 2.4, 19, 9.5, sila(w, 18, 24), w, { kolor = cISK }) for i = 0, 3 do local a = i * pi / 2 + .6 rzuc({ typ = "p3piorun", x = w.dx + cos(a) * 17, y = w.dy + sin(a) * 13, z = 0, t = -i * .12, dl = .4, stoi = true, kto = w }) end G.dzwiek("grom", 1, .8) end
		if w.t > 1.35 then wolny(w, .35) end
	end
	-- DZIOBANIE (zwykły atak): skubie jak kura, w miejsca, gdzie kotek był przed chwilą, raz z lewej, raz z prawej; ostatni raz dziób więźnie w ziemi
	function S.p3dziob(w, dt, dx, dy, d, q, fa)
		local s, n = w.s, ({ 4, 5, 7 })[fa]
		local i = floor(w.t / TAKT)
		if i >= n then st(w, "p3utkw") G.dzwiek("uderzenie", .8, .7) return end
		if s.i ~= i then
			s.i = i
			local X, Y = dawniej(q, .22) local x, y = X - w.x, Y - w.y local e = max(.1, sqrt(x * x + y * y)) local b = (i % 2 == 0 and 1 or -1) * .8
			s.X, s.Y = naPol(w, X - y / e * b, Y + x / e * b, 1.2) s.bije = nil
			Be.strefa(s.X, s.Y, 1.75, .42, sila(w, 17, 22), w, function(u, v) sypnij(u, v, 1, 7, ZIEM, 6) G.dzwiek("wbita", .9, .6) G.dzwiek("uderzenie", .35, 1.5) G.wstrzas(1.6) end)
		end
		local x, y = s.X - w.x, s.Y - w.y local e = max(.1, sqrt(x * x + y * y))
		obrot(w, G.kat(x, y), 760 * dt)
		local r = e - 3.7 if abs(r) > .2 and w.t % TAKT < .42 then local v = math.clamp(r * 11, -9, 15) G.rusz(w, x / e * v * dt, y / e * v * dt) end
	end
	function S.p3utkw(w, dt, dx, dy, d, q, fa) if w.t > ({ 1.45, 1.25, 1.1 })[fa] then G.dzwiek("pyk", .8, .6) sypnij(w.x, w.y, 2, 6, ZIEM, 6) wolny(w, ({ .7, .55, .4 })[fa]) end end
	-- ŻELAZNE PIÓRA: wbijają się wokół kotka, potem w każde bije piorun, a między nimi rozpina się sieć prądu
	function S.p3piora(w, dt, dx, dy, d, q, fa)
		if w.t < .5 then obrot(w, G.cel(w, dx, dy), 240 * dt) end
		if not w.s.r and w.t > .55 then
			w.s.r = true
			local n, a0 = ({ 4, 5, 6 })[fa], los(0, 2 * pi)
			local cx, cy = naPol(w, (kot.x * 2 + w.x) / 3, (kot.y * 2 + w.y) / 3, .55)
			local b = { t = 0, p = {} } q.burza = b
			for i = 1, n do
				local a = a0 + i * 2 * pi / n
				local X, Y = naPol(w, cx + cos(a) * 7, cy + sin(a) * 6.2, 1.05)
				local p = { x = X, y = Y } b.p[i] = p
				rzuc({ typ = "p3pioroL", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = -i * .05, dl = .85, dmg = 0, kto = w, po = function(u, v) if w.hp > 0 and q.burza == b and not p.nal then p.d = rzuc({ typ = "p3pioroW", x = u, y = v, z = 0, dl = 9, stoi = true, kto = w }) end end })
				Be.strefa(X, Y, 1.2, .85 + i * .05, sila(w, 14, 18), w, function(u, v) sypnij(u, v, .8, 6, ZIEM, 6) G.dzwiek("wbita", .7, .7) end)
			end
			G.dzwiek("zryw", 1, .6) G.dzwiek("bron", .7, .7)
		end
		if w.t > 1.25 then wolny(w, .35) end
	end
	-- JAJKA: przysiada i wypluwa je dookoła
	function S.p3jaja(w, dt, dx, dy, d, q, fa)
		if not w.s.r and w.t > .6 then
			w.s.r = true
			for i = 1, fa == 1 and 2 or 3 do
				local a = los(0, 2 * pi) + i * 2 local X, Y = naPol(w, w.x + cos(a) * los(5, 9), w.y + sin(a) * los(5, 8), .95)
				rzuc({ typ = "p3jajolot", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = -i * .1, dl = .8, dmg = 0, kto = w, po = function(x, y) if w.hp <= 0 then return end local v = przywolaj(w, 1, "p3jajko") if v then v.x, v.y, v.dx, v.dy, v.jalowy, v.t = x, y, x, y, true, los(0, .8) v.el = nil end G.dzwiek("uderzenie", .5, 1.6) end })
			end
			G.dzwiek("pyk", 1, .6) G.dzwiek("pisk", .7, .6) sypnij(w.x, w.y, 2, 9, PIERZE, 6)
		end
		if w.t > 1.5 then wolny(w, .5) end
	end
	-- CIEŃ I SZPONY: wzlatuje poza ekran, widać tylko cień, a dwie łapy orzą dwa rowy; pośrodku między nimi jest bezpiecznie
	function S.p3start(w, dt)
		w.z = max(0, w.t - .3) ^ 2 * 34
		if not w.s.r and w.t > .3 then w.s.r = true G.dzwiek("zryw", 1, .45) sypnij(w.x, w.y, 2.6, 22, ZIEM, 8) Be.ciag(w.x, w.y, 9, -5, .5, w) end
		if w.t > .95 then w.pod, w.z = true, 0 st(w, "p3cien") w.s.n = 0 end
	end
	local ROZ = 2.7
	function S.p3cien(w, dt, dx, dy, d, q, fa)
		local s = w.s
		w.pod = true
		if not s.T or w.t > s.T + 1.42 then
			if s.n >= fa then st(w, "p3laduje") return end
			s.n += 1 s.T = w.t s.sz = nil
			local a = floor(los(0, 16)) * 22.5
			if s.a then a = (s.a + ({ 90, 45, 135 })[s.n]) % 360 end s.a = a
			local x, y = G.kier(a)
			local X, Y = naPol(w, kot.x + G.zx(w, .6), kot.y + G.zy(w, .6), .9)
			s.x, s.y, s.X, s.Y = X - x * 15, Y - y * 15, x, y
			for i = -1, 1, 2 do Be.pas(s.x - y * i * ROZ, s.y + x * i * ROZ, a, 30, i < 0 and 1.15 or 1.16, 1.1, sila(w, 25, 31), w, nil, { kolor = cSZP }) end
			w.x, w.y = X, Y w.rot = a G.dzwiek("zryw", .8, .35)
		end
		local e = w.t - s.T
		if e > .72 and not s.sz then
			s.sz = 0
			for i = -1, 1, 2 do rzuc({ typ = "p3szpon", x = s.x - s.Y * i * ROZ, y = s.y + s.X * i * ROZ, z = 0, vx = s.X * 40, vy = s.Y * 40, dl = .74, dmg = 0, r = 0, przez = true, kto = w }) end
			G.dzwiek("rozpad", 1, .6) G.dzwiek("wielkie", .8, .8) G.wstrzas(6)
		end
		if s.sz then
			-- rowy zostają w ziemi
			local ile = min(30, (e - .72) * 40)
			while s.sz < ile do
				for i = -1, 1, 2 do local x, y = s.x + s.X * s.sz - s.Y * i * ROZ, s.y + s.Y * s.sz + s.X * i * ROZ if not G.wysokie(x, y) then rzuc({ typ = "p3slad", x = x, y = y, z = 0, r = (floor(s.a / 22.5 + .5) % 16 + 1) / 4, dl = 3.4 + los(0, .5), stoi = true, kto = w }) sypnij(x, y, 1, 3, ZIEM, 7) end end
				s.sz += 3.4
			end
		end
	end
	local function lad(w, X, Y, fala)
		G.dzwiek("wielkie", 1, .7) G.wstrzas(9) sypnij(X, Y, 2.8, 26, ZIEM, 9) if fala then Be.fala(X, Y, 3, 12, 9, sila(w, 16, 21), w) end
	end
	function S.p3laduje(w, dt, dx, dy, d, q, fa)
		local s = w.s
		if not s.X then s.X, s.Y = naPol(w, kot.x + G.zx(w, .8), kot.y + G.zy(w, .8), 1) Be.strefa(s.X, s.Y, 3.5, 1.1, sila(w, 28, 34), w, function(x, y) lad(w, x, y, true) end) G.dzwiek("pisk", 1, .5) end
		w.x, w.y = s.X, s.Y w.rot = G.kat(kot.x - w.x, kot.y - w.y)
		w.pod = w.t < .55 or nil w.z = w.pod and 0 or max(0, 15 * (1 - ((w.t - .55) / .55) ^ 2))
		if w.t > 1.1 then w.z, w.pod = 0, nil st(w, "p3zbiera") end
	end
	function S.p3zbiera(w, dt, dx, dy, d, q, fa) if w.t > ({ 1.4, 1.2, 1.05 })[fa] then wolny(w, .4) end end
	-- BURZOWA CHMURKA: krzyczy na niebo, a chmurka przyczepia się do kotka
	function S.p3chmura(w, dt, dx, dy, d, q, fa)
		if not w.s.r and w.t > .35 then w.s.r = true q.chm = { n = fa == 3 and 9 or 6, t = .1 } G.dzwiek("pisk", 1, .4) G.dzwiek("chaos", .7, .7) G.wstrzas(4) end
		if w.t > .95 then wolny(w, .5) end
	end
	-- PORWANIE: niski lot szponami do przodu; złapany kotek musi się wyturlać, zanim Mama przysiądzie
	function S.p3lapie(w, dt, dx, dy, d, q, fa)
		local s = w.s
		if w.t < .3 then obrot(w, G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)), 620 * dt) w.z = w.t * 5
		elseif not s.r then s.r = true s.x, s.y = G.kier(w.rot) Be.pas(w.x, w.y, w.rot, 17, 1.7, .72, 0, w, nil, { kolor = cSZP }) G.dzwiek("pisk", 1, .55)
		elseif w.t > 1.02 then
			if not s.l then s.l = true G.dzwiek("zryw", 1, .5) end
			w.z = max(.5, 1.5 - (w.t - 1.02) * 6)
			local x, y = naPol(w, w.x + s.x * 31 * dt, w.y + s.y * 31 * dt, 1.25) w.x, w.y = x, y
			if g:NextNumber() < dt * 40 then sypnij(w.x, w.y, 1, 2, ZIEM, 5) end
			if d < 2.7 and kot.hp > 0 and kot.niet <= 0 and kot.anim ~= "zryw" then G.boli(sila(w, 14, 18), s.x, s.y, 0, w, "korzen") st(w, "p3trzyma") w.z = 0 return end
			if w.t > 1.55 then w.z = 0 st(w, "p3zbiera") end
		end
	end
	function S.p3trzyma(w, dt, dx, dy, d, q, fa)
		local s = w.s
		if not s.X then s.X, s.Y = w.x + dx, w.y + dy local x, y = G.kier(w.rot) w.x, w.y = s.X - x * 3.4, s.Y - y * 3.4 Be.strefa(s.X, s.Y, 2.3, 1.15, sila(w, 34, 42), w, function(u, v) lad(w, u, v) end, cSZP) G.dzwiek("wbita", 1, .5) end
		if w.t > 1.2 then st(w, "p3zbiera") end
	end
	-- GNIAZDO: obrzuca kotka gałęziami, wokół niego staje plecionka, a Mama wzlatuje i zaraz na niej siada; trzeba rozbić kawałek ścianki i wyjść z cienia
	function S.p3gniazdo(w, dt, dx, dy, d, q, fa)
		local s, t = w.s, w.t
		if t < .45 then obrot(w, G.cel(w, dx, dy), 500 * dt) return end
		if not s.X then s.n, s.X, s.Y = 0, naPol(w, kot.x + G.zx(w, .65), kot.y + G.zy(w, .65), .72) G.dzwiek("zryw", 1, .5) G.dzwiek("drewno", .9, .7) end
		while s.n < 8 and t > .45 + s.n * .06 do
			local a = s.n * 135 % 360 s.n += 1 -- na przemian z różnych stron, więc chwilę widać jeszcze luki
			local x, y = G.kier(a) local X, Y = s.X + x * GN, s.Y + y * GN
			if not G.wysokie(X, Y) then
				Be.strefa(X, Y, 1.4, .75, sila(w, 12, 16), w)
				rzuc({ typ = "p3galazL", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = X, Y = Y, dl = .75, dmg = 0, kto = w, po = function()
					if w.hp <= 0 or w.stan ~= "p3gniazdo" then return end
					local v = przywolaj(w, 1, "p3galaz") if v then v.x, v.y, v.dx, v.dy, v.rot, v.jalowy, v.t = X, Y, X, Y, a, true, 0 v.el = nil end
					G.dzwiek("wbita", .5, .7) sypnij(X, Y, 1.1, 6, DREW, 6)
				end })
			end
		end
		if t < G1 then return end
		if t < G2 then
			if not s.w then s.w = true G.dzwiek("zryw", 1, .45) sypnij(w.x, w.y, 2.6, 18, ZIEM, 8) end
			w.z = (t - G1) ^ 2 * 34
		elseif t < G4 then
			if not s.c then s.c = true w.rot = floor(los(0, 8)) * 45 Be.strefa(s.X, s.Y, GN + 1.6, G4 - G2, sila(w, 34, 42), w, function(x, y) lad(w, x, y) end, cSZP) end
			w.x, w.y, w.pod = s.X, s.Y, t < G3 or nil w.z = w.pod and 0 or 15 * (1 - ((t - G3) / (G4 - G3)) ^ 2)
			if t > G3 - .2 and not s.k then s.k = true G.dzwiek("pisk", 1, .5) end
		else
			w.z, w.pod = 0, nil
			if not s.g then -- ścianka idzie w drzazgi, zostaje wianek
				s.g = true G.dzwiek("rozpad", 1, .7)
				for _, v in G.wrogowie do if v.typ == "p3galaz" and v.pan == w and v.hp > 0 then rzuc({ typ = "p3galazS", x = v.x, y = v.y, z = 0, r = (v.rot / 45 + 1) / 4, dl = G5 - G4 + 1, stoi = true, kto = w }) B.znika(v, DREW) end end
			end
			if t > G5 then wolny(w, .4) end
		end
	end
	-- porażona: najpierw widać kości, potem siedzi oszołomiona; to jest najlepsza chwila na bicie
	function S.p3prad(w) w.z = 0 if g:NextNumber() < .3 then sypnij(w.x, w.y, 2, 1, ISK, 7) end if w.t > .75 then st(w, "p3oglusz") G.dzwiek("wielkie", .8, .6) sypnij(w.x, w.y, 2.4, 16, PIERZE, 7) end end
	function S.p3oglusz(w, dt, dx, dy, d, q, fa) if w.t > ({ 4.2, 3.8, 3.4 })[fa] then wolny(w, .3) end end
	-- PISKLĘ WOŁA: Mama skacze prosto do niego, kotek ma stać gdzie indziej (albo ściągnąć ją tak pod piorun)
	function S.p3wezwij(w, dt, dx, dy, d, q, fa)
		local s = w.s
		if not s.X then s.p = q.wola q.wola = nil s.X0, s.Y0, s.X, s.Y = w.x, w.y, naPol(w, s.p.x, s.p.y, 1.1) Be.strefa(s.X, s.Y, 3.7, 1.1, sila(w, 28, 34), w, function(x, y) lad(w, x, y, fa > 1) end) G.dzwiek("pisk", 1, .5) s.a = G.kat(s.X - w.x, s.Y - w.y) end
		local e = min(1, max(0, w.t - .2) / .9)
		w.x, w.y, w.z = s.X0 + (s.X - s.X0) * e, s.Y0 + (s.Y - s.Y0) * e, sin(e * pi) * 7 obrot(w, s.a, 600 * dt)
		if s.p.hp > 0 then s.p.x, s.p.y = s.p.x + (s.X - s.p.x) * min(1, dt * 6), s.p.y + (s.Y - s.p.y) * min(1, dt * 6) end
		if w.t > 1.12 then w.z = 0 if s.p.hp > 0 then B.znika(s.p) st(w, "p3czule") else st(w, "p3zbiera") end end
	end
	function S.p3czule(w) if not w.s.r then w.s.r = true G.dzwiek("pisk", .6, 1.4) end if w.t > 1.9 then wolny(w, .4) end end

	function B.znika(v, k) if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 sypnij(v.x, v.y, .8, 8, k or SKOR, 5) end
	local function wybierz(w, q, fa, d)
		local l, suma = {}, 0
		for id, a in B.ATAK do
			local m = a[2] <= fa and id ~= q.ost and a[1] or 0
			if (id == "p3piora" or id == "p3chmura") and (q.burza or q.chm) or id == "p3jaja" and N.dzieci(w) > 0 or id == "p3lapie" and d < 5 then m = 0 end
			if q.odpr <= 0 and (id == "p3piora" or id == "p3chmura") then m *= 1.7 end -- burza wraca, gdy znowu może porazić Mamę
			if (q.burza or q.chm) and (id == "p3start" or id == "p3gniazdo") then m = 0 end -- póki trwa burza, zostaje na ziemi
			if m > 0 then suma += m table.insert(l, { id, m }) end
		end
		table.sort(l, function(a, b) return a[1] < b[1] end)
		local x = los(0, suma) for _, e in l do x -= e[2] if x <= 0 then return e[1] end end
		return "p3dziob"
	end
	function B.RU.p3roc(w, dt, dx, dy, d, gon)
		w.t += dt
		local q = mozg(w)
		q.odpr = max(0, q.odpr - dt) q.sT -= dt
		if q.sT <= 0 then q.sT = .05 table.insert(q.slad, { kot.x, kot.y }) if #q.slad > 14 then table.remove(q.slad, 1) end end
		local fa = w.fazaB or 1
		burza(w, dt, q, fa)
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		w.z, w.pod = 0, nil
		if not gon then return true end
		local cz = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if cz > fa then w.fazaB = cz q.ost = "" st(w, "p3ryk") return end
		if q.wola then if q.wola.hp > 0 then st(w, "p3wezwij") return end q.wola = nil end
		w.odp = (w.odp or 1) - dt
		local r = obrot(w, G.cel(w, dx, dy), 210 * dt)
		if w.odp <= 0 and (abs(r) < 60 or w.odp < -1) then local id = fa == 3 and not q.gn and not q.burza and not q.chm and "p3gniazdo" or wybierz(w, q, fa, d) q.gn = q.gn or id == "p3gniazdo" q.ost = id st(w, id) return end
		if d > 4 then w.stan = "idzie" gonKota(w, dx, dy, 4.8 + fa * .5, dt) else w.stan = "stoi" end
	end
	-- jajko: kiwa się coraz szybciej, pęka, wychodzi pisklę
	function B.RU.p3jajko(w, dt)
		w.t += dt w.kx, w.ky = 0, 0
		if w.stan ~= "p3peka" then w.stan = "stoi" if w.t > 5.6 then w.stan = "p3peka" G.dzwiek("pyk", .8, 1.4) end
		elseif w.t > 6.9 then
			local p = w.pan B.znika(w) G.dzwiek("rozbicie", .5, 1.4)
			if p and p.hp > 0 then local v = przywolaj(p, 1, "p3piskle") if v then v.x, v.y, v.dx, v.dy, v.jalowy, v.t, v.wo = w.x, w.y, w.x, w.y, true, 0, .5 v.el = nil end end
		end
	end
	-- ścianka gniazda: stoi jak wbita; znika razem z atakiem
	function B.RU.p3galaz(w, dt)
		w.t += dt w.x, w.y, w.kx, w.ky, w.stan = w.dx, w.dy, 0, 0, "stoi"
		if not w.pan or w.pan.hp <= 0 or w.pan.stan ~= "p3gniazdo" then B.znika(w, DREW) end
	end
	-- pisklę: biega w kółko, co chwilę staje i woła mamę
	function B.RU.p3piskle(w, dt, dx, dy, d)
		w.t += dt w.wo = (w.wo or 1) - dt
		if w.stan == "p3wola" then
			obrot(w, G.cel(w, dx, dy), 500 * dt)
			if w.t > .5 and not w.krz then w.krz = true G.dzwiek("pisk", 1, 1.9) G.krag(w.x, w.y, 2.4, .4) local q = w.pan and w.pan.wol if q and w.pan.hp > 0 and not q.wola then q.wola = w end end
			if w.t > 1.1 then w.krz = nil nowyStan(w, "idzie") w.wo = 2.6 end
		elseif w.wo <= 0 then nowyStan(w, "p3wola")
		else
			w.stan = "idzie" w.kie = (w.kie or los(0, 360)) + sin(w.t * 3) * 260 * dt
			local x, y = G.kier(w.kie) local a, b = w.x, w.y N.idz(w, x, y, 4.6, dt) w.rot = w.kie % 360
			if abs(w.x - a) + abs(w.y - b) < 1.6 * dt then w.kie += 150 end
			if w.pan then local X, Y = (w.x - w.pan.dx) / 16, (w.y - w.pan.dy) / 12 if X * X + Y * Y > 1 then w.kie = G.kat(w.pan.dx - w.x, w.pan.dy - w.y) end end
		end
	end
end
-- rozbite jajko zostawia śliskie żółtko, trafione pisklę odlatuje z piskiem do gniazda (nic mu nie jest)
function B.zginal(w)
	if w.typ == "p3galaz" then G.dzwiek("drewno", 1, .7) G.dzwiek("rozbicie", .5, .8)
	elseif w.typ == "p3jajko" and not (G.gosc and G.gosc()) then table.insert(poc, { typ = "p3zoltko", x = w.x, y = w.y, z = 0, t = 0, dl = 9, stoi = true, kto = w.pan }) G.dzwiek("rozbicie", .7, 1.3) G.dzwiek("mikstura", .6, .7)
	elseif w.typ == "p3piskle" and w.pan then local p = { typ = "p3ucieka", x = w.x, y = w.y, z = 1, t = 0, dl = 1.5, dmg = 0, r = 0, przez = true, vx = (w.pan.dx - 14 - w.x) / 1.5, vy = (w.pan.dy + 16 - w.y) / 1.5, kto = w.pan } table.insert(poc, p) G.dzwiek("pisk", 1, 2) end
end

-- ---------- co dzieje się na ekranie każdego gracza ----------
local boss, szuk = nil, 0
local wEk, tEk = 0, 0
function B.krok(dt)
	if not G then return end
	szuk -= dt
	if szuk <= 0 then szuk = .25 boss = nil for _, w in G.wrogowie do if w.typ == "p3roc" and w.hp > 0 and not w.ukr then boss = w end end end
	for _, p in poc do
		if not p.p3 and p.typ:sub(1, 2) == "p3" then B.pocisk(p) end -- u gościa silnik nadaje stojącym rzeczom własne klatki, więc trzeba je podmienić
		if p.typ == "p3ucieka" then p.z += dt * (3 + p.t * 6)
		elseif p.typ == "p3zoltko" and kot.hp > 0 and p.t > .1 then
			-- ślisko: łapy jadą dalej, niż się chciało
			local x, y = kot.x - p.x, kot.y - p.y
			if x * x + y * y < 3 and kot.zz < .3 then local v = sqrt(kot.vx * kot.vx + kot.vy * kot.vy) if v > 2 then kot.kx, kot.ky = kot.vx * .85, kot.vy * .85 end end
		end
	end
	-- plecionki nie da się przejść ani przeturlać: kotek zostaje po tej stronie, po której był
	for _, w in G.wrogowie do
		if w.typ == "p3galaz" and w.hp > 0 and kot.hp > 0 and kot.zz < 1.4 then
			local ox, oy = G.kier(w.rot) local x, y = kot.x - w.x, kot.y - w.y local a, b = x * ox + y * oy, x * oy - y * ox
			if abs(b) < 1.75 and abs(a) < 1 then local k = (w.str or a < 0 and -1 or 1) - a G.rusz(kot, ox * k, oy * k) else w.str = a < 0 and -1 or 1 end
		end
	end
end
function B.czysc() boss = nil end
-- cień wielkiego ptaka: tułów, dwa łamane skrzydła i ogon
local function cien(O, ekran, x, y, rot, k)
	local X, Y = ekran(x, y)
	O.krag(X, Y, 1.7 * k, 1, cINK)
	for q = -1, 1, 2 do
		O.tor(X, Y, rot + q * 78, 0, 4.6 * k, 1.1 * k, 1, cINK)
		local u, v = NN.G.kier(rot + q * 78) local A, C = ekran(x + u * 4.2 * k, y + v * 4.2 * k) O.tor(A, C, rot + q * 112, 0, 4.2 * k, .75 * k, 1, cINK)
	end
	O.tor(X, Y, rot + 180, 1, 3.6 * k, .9 * k, 1, cINK) O.tor(X, Y, rot, 1, 2.6 * k, .7 * k, 1, cINK)
end
B.cien = cien
-- środek gniazda bierze się z zapowiedzi lądowania: u gościa Mama dopiero tam dojeżdża
local function srodek() for _, s in Be.strefy do if not s.ks and abs(s.ro - GN - 1.6) < .05 then return s.x, s.y end end return boss.x, boss.y end
function B.podloga(ekran, O)
	if not NN then return end
	local cz = G.czas()
	for _, s in Be.strefy do if s.ks == "pas" and s.sz == 1.15 then local x, y = G.kier(s.rot) local e = s.t / s.dl * 21 - 6 cien(O, ekran, s.x + x * e + y * 2.7, s.y + y * e - x * 2.7, s.rot, 1.25) end end
	for i, q in Be.prom do if q.sz == .42 and q.dz and q.t > q.uprz then local c, s = cos(q.a), sin(q.a) local a, b = ekran(q.x + c * q.od, q.y + s * q.od) local u, v = ekran(q.x + c * q.dz, q.y + s * q.dz) O.grom(a, b - 10, u, v - 10, floor(cz * 15) + i * 7, cISK, 4) end end
	if not boss then return end
	local st, t = boss.stan, boss.t
	if st == "p3wlot" then cien(O, ekran, boss.x, boss.y, boss.rot, 1.05) end
	if st == "p3laduje" then cien(O, ekran, boss.x, boss.y, boss.rot, .5 + min(1, t / 1.1) * .7) end
	if st == "p3gniazdo" and boss.pod then
		local u, v = srodek()
		cien(O, ekran, u, v, boss.rot, .6 + min(1, (t - G2) / (G4 - G2)) * .8)
		if (kot.x - u) ^ 2 + (kot.y - v) ^ 2 < (GN - .5) ^ 2 and kot.hp > 0 and floor(cz * 8) % 3 > 0 then local X, Y = ekran(kot.x, kot.y) O.napisSr("BREAK OUT!", X - O.cx, Y - O.cy - 142, O.c(PAL.zloto), 3) end
	end
	if st == "p3trzyma" and require(script.Parent.Efekty).ma("korzen") and floor(cz * 8) % 3 > 0 then local X, Y = ekran(kot.x, kot.y) O.napisSr("ROLL!", X - O.cx, Y - O.cy - 62, O.c(PAL.zloto), 3) end
end
-- pióra opadają z góry na gniazdo, zanim spadnie na nie Mama
function B.duszki(dodaj, duszek, czas)
	if not boss or boss.stan ~= "p3gniazdo" or not boss.pod then return end
	local t, u, v = boss.t - G2, srodek()
	for i = 0, 7 do local a, z = i * 2.4 + t * 1.3, 9 + i % 4 * 1.6 - t * 5.5 if z > .2 and z < 9.5 then local f = floor(czas * 5 + i) % 8 dodaj(duszek("p3pg" .. f, M.piorko, f), { x = u + cos(a) * (1 + i % 3), y = v + sin(a) * (1 + i % 3) }, z) end end
end

-- ---------- wejście: ciemny cień krąży nad areną, bije piorun, Mama ląduje obok i krzyczy na całe gardło ----------
B.SCENKI = { p3roc = { dl = 4.5, im = 2.75, f = function(w, t, N)
	local G_ = N.G
	if t < 1.75 then
		w.pod, w.stan, w.t = nil, "p3wlot", t w.z = 4.5 + sin(t * 3)
		local a = 2.2 - t * 2.6 w.x, w.y, w.rot = w.dx + cos(a) * 9, w.dy + sin(a) * 7, G_.kat(sin(a), -cos(a))
		if N.raz("wi") then G_.dzwiek("zryw", 1, .35) end
		for i = 0, 2 do if t > .35 + i * .45 and N.raz("gr" .. i) then local X, Y = w.dx + ({ -9, 8, -3 })[i + 1], w.dy + ({ 3, 6, -7 })[i + 1] local p = { wy = true, typ = "p3piorun", x = X, y = Y, z = 0, t = 0, dl = .4, stoi = true } B.pocisk(p) table.insert(G_.poc(), p) G_.dzwiek("grom", 1, .7 + i * .12) G_.wstrzas(5 + i * 2) N.pyl(X, Y, 1.4, 12, ISK, 7) end end
	elseif t < 2.35 then
		local e = (t - 1.75) / .6
		w.pod, w.stan, w.t = nil, "p3laduje", e * .5 + .55 w.x, w.y, w.rot, w.z = w.dx, w.dy, 45, 16 * (1 - e * e)
		if N.raz("lec") then G_.dzwiek("pisk", 1, .45) end
	else
		w.pod = nil w.x, w.y, w.z, w.rot = w.dx, w.dy, 0, 45
		if N.raz("lad") then G_.dzwiek("wielkie", 1, .55) G_.wstrzas(12) G_.krag(w.x, w.y, 6.5, .6) N.pyl(w.x, w.y, 3, 44, ZIEM, 10) N.pyl(w.x, w.y, 3, 24, PIERZE, 8, 3) for i = 1, 6 do local a = i * 1.05 local p = { wy = true, typ = "p3piorko", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = w.x + cos(a) * 7, Y = w.y + sin(a) * 6, t = -i * .06, dl = 1.5 } table.insert(G_.poc(), p) end end
		if t < 2.7 then w.stan, w.t = "p3zbiera", t - 2.35 else N.ryk(w, "ryk", .5) if N.raz("pi") then G_.dzwiek("pisk", 1, .35) G_.dzwiek("grom", 1, .6) end end
	end
end } }
-- ---------- koniec: pada na ogon, ostatnie jajko pęka, pisklę mówi „mama”; Mama tuli je i odlatuje do gniazda ----------
B.SMIERC = { p3roc = { dl = 5.4, tempo = .35, cicho = true, f = function(w, t, N)
	local G_ = N.G
	w.kx, w.ky, w.rot, w.jaZ = 0, 0, 45, t
	if t < 1.5 then
		w.stan, w.t, w.z = "p3pada", t, max(0, sin(min(1, t / .35) * pi) * 1.4)
		if t > .35 and N.raz("pac") then G_.dzwiek("wielkie", 1, .6) G_.wstrzas(8) N.pyl(w.x, w.y, 3, 30, ZIEM, 7) N.pyl(w.x, w.y, 2.4, 30, PIERZE, 8, 3) end
		if N.raz("jajo") then local p = { wy = true, typ = "p3jajolot", x = w.x, y = w.y, z = 6, X0 = w.x, Y0 = w.y, X = w.x + 4.4, Y = w.y - 2.4, t = 0, dl = .8, dmg = 0 } table.insert(G_.poc(), p) w.jaX, w.jaY, w.jaL = p.X, p.Y, p end
		if w.jaL then w.jaL.t = min(t, .79) if t > .8 then w.jaL.dl = 0 end end -- zegar sceny, bo pociski zwalniają razem z grą
		if t > .8 and N.raz("jajo2") then w.jaS = { wy = true, typ = "p3jajkoS", x = w.jaX, y = w.jaY, z = 0, t = 0, dl = 9, stoi = true } w.jaS.fr = function() return w.jaF or 0 end table.insert(G_.poc(), w.jaS) end
	elseif t < 2.7 then
		w.stan, w.t = t < 2.2 and "p3zbiera" or "stoi", t - 1.5
		w.jaF = t > 1.5 and 4 + floor(t * 14) % 4 or 0
		if t > 1.95 and N.raz("pek") then
			if w.jaS then w.jaS.dl = 0 end G_.dzwiek("rozbicie", .7, 1.4) N.pyl(w.jaX, w.jaY, .8, 14, SKOR, 6)
			w.jaP = { wy = true, typ = "p3ucieka", x = w.jaX, y = w.jaY, z = 0, t = 0, dl = 9, stoi = true, fr = function() return floor(w.jaZ * 9) % 2 end } table.insert(G_.poc(), w.jaP) G_.dzwiek("pisk", 1, 1.9)
		end
	elseif t < 4.1 then
		w.stan, w.t = "p3tuli", t - 2.7
		if N.raz("tul") then G_.dzwiek("pisk", .6, 1.3) N.pyl(w.x, w.y, 2, 16, { PAL.roz, PAL.czerj, PAL.papier }, 6, 5) end
		if t > 3.4 and N.raz("tul2") then N.pyl(w.x, w.y, 2, 12, { PAL.roz, PAL.czerj }, 6, 6) end
	else
		local e = (t - 4.1) / 1.3
		w.stan, w.t = "p3odlot", t - 4.1 w.z = e * e * 19 w.x, w.y = w.sx - e * 1.5, w.sy + e * 1.5 w.rot = 225
		if w.jaP then w.jaP.x, w.jaP.y, w.jaP.z = w.x + 1, w.y - 1, max(0, w.z - 1.2) if e > .97 then w.jaP.dl = 0 end end -- pisklę leci w szponach
		if N.raz("odl") then G_.dzwiek("zryw", 1, .4) N.pyl(w.sx, w.sy, 2.6, 24, ZIEM, 8) N.pyl(w.sx, w.sy, 2.6, 20, PIERZE, 7, 2) end
	end
end } }
B.POC.p3jajkoS = function(f) return M.jajo(f % 8) end
return B
