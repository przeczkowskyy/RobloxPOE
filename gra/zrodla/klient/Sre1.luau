--!native
--!optimize 2
-- Średniowiecze 1: TOURNAMENT GREEN, trzeci poziom i cała kraina. Łąka turniejowa: namioty w pasy, trybuny pełne kotów, szranki i proporce. Tu są liczby i zachowania potworów, mapa i teren za ścianami.
-- Wygląd: Sre1m.luau, koty z zadaniami: Sre1z.luau, SIR LOIN: Sre1b.luau, głosy: Sre1g.luau, wspólne narzędzia: Sre1n.luau, rzeczy na mapie: narzedzia/las/mapa_sre1.py.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = require(script.Parent.Sre1m)
local Z = require(script.Parent.Sre1z)
local Bo = require(script.Parent.Sre1b)
local L = { RU = Bo.RU, POC = Bo.POC, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC }
L.BOSS, L.WEJ = "s1byk", "undefeated champion, medium rare"
L.RADA = "Hit well, dodge well, and the crowd will throw him a trophy. Right on the head. Stay close when he swings the long sword."
L.N, L.MO, L.MAPA, L.WAGA = "TOURNAMENT GREEN", 5.3, "s1traw", { 3.6, 2.5 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local g = Random.new()

-- ---------- lista (opis pól w Bestie.luau) ----------
L.T = {
	s1mysz = { n = "BUCKETHEAD", hp = 116, exp = 62, zl = { 17, 29 }, r = .72, wys = 2.6, pas = 3.4, prog = 7, hoj = 1, od = 20, go = 38, re = .2, glos = { "g_mysz", .6, .9 }, odr = .8, zyw = 10, kol = { PAL.s1stal, PAL.popiel, PAL.s1czer, PAL.s1drew } },
	s1kogut = { n = "SIR CLUCKSWORTH", hp = 265, exp = 108, zl = { 28, 44 }, r = .9, wys = 3, pas = 3.8, prog = 9, hoj = 2, od = 22, go = 42, re = .3, glos = { "g_sowa", .7, 1.6 }, odr = .4, panc = 15, zyw = 10, kol = { PAL.s1bial, PAL.s1czer, PAL.s1nieb, PAL.s1zolt } },
	s1bard = { n = "OUT OF TUNE", hp = 190, exp = 98, zl = { 24, 38 }, r = .8, wys = 2.8, pas = 3.7, prog = 9, hoj = 2, od = 22, go = 40, re = .3, glos = { "g_zaba", .7, 1.5 }, odr = .6, zyw = 10, kol = { PAL.s1fio, PAL.s1zie, PAL.s1zolt, PAL.s1drew } },
	s1namiot = { n = "LOOSE CANVAS", hp = 410, exp = 132, zl = { 34, 54 }, r = 1.25, wys = 3.4, pas = 4.8, prog = 11, hoj = 2, od = 20, go = 38, re = .3, glos = { "szmata", 1, .6 }, odr = .12, dud = true, kol = { PAL.s1czer, PAL.s1bial, PAL.zloto, PAL.s1fioj } },
	s1kukla = { n = "SPIN DOCTOR", hp = 260, exp = 112, zl = { 28, 44 }, r = .85, wys = 3.2, pas = 4.1, prog = 10, hoj = 2, od = 20, go = 38, re = .3, glos = { "g_drzewo", .7, 1.2 }, odr = .2, panc = 20, tar = true, kol = { PAL.s1siano, PAL.s1czer, PAL.s1drew, PAL.s1nieb } },
	s1kurcze = { n = "TINY TERROR", hp = 62, exp = 26, zl = { 8, 14 }, r = .55, wys = 1.6, pas = 2.6, prog = 5, hoj = 1, od = 22, go = 40, re = .2, glos = { "pisk", .5, 1.6 }, odr = 1, kol = { PAL.s1zolt, PAL.s1bial, PAL.s1zoltc } },
	s1kurnik = { n = "CHICKEN COOP", hp = 640, exp = 190, zl = { 54, 84 }, r = 1.35, wys = 3.2, pas = 4.4, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "s1kurcze", kon = "COOP CLOSED", kol = { PAL.s1drew, PAL.s1czer, PAL.s1bial, PAL.s1siano } },
}
for k, v in Bo.T do L.T[k] = v end
L.KTO = {
	r = "s1mysz s1mysz s1mysz", t = "s1mysz s1mysz s1mysz s1mysz", o = "s1kogut s1kogut", s = "s1bard s1mysz s1mysz", e = "s1namiot", f = "s1kogut s1bard", g = "s1namiot s1mysz s1mysz", p = "s1bard s1bard s1kogut", b = "s1kogut s1mysz s1mysz", u = "s1kukla s1kukla", c = "s1kukla s1bard s1mysz", N = "s1kurnik",
}
for k, f in { s1nutka = M.nutka } do L.POC[k] = f end
L.STANY = { "s1tnie", "s1slepy", "s1mierzy", "s1gal", "s1wbity", "s1gra", "s1hop", "s1piesc", "s1sapie", "s1dziob", "s1krec", "s1chwieje" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end

-- ---------- zachowania ----------
function L.start(N)
	local G, kot, Be, poc, RU = N.G, N.kot, N.Be, N.poc, L.RU
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local u32 = function(k) return R.u32(R.hx(k)) end
	local cFIO, cSTA, cPIA = u32(PAL.s1fioj), u32(PAL.s1stalj), u32(PAL.s1pias)
	local TRAWA, GWI, PIO, SIA = { PAL.s1trawc, PAL.s1traw, PAL.s1dep }, { PAL.zloto, PAP, PAL.s1czerj }, { PAL.s1bial, PAL.s1bialc, PAL.s1czer }, { PAL.s1siano, PAL.s1sianoc, PAL.s1zolt }
	local function przed(w, r, bok) local x, y = G.kier(w.rot + (bok or 0)) return w.x + x * r, w.y + y * r end
	local function dalej(w, s) w.bum = nil nowyStan(w, s) end
	local function odpocz(w, a, b) w.bum = nil nowyStan(w, "stoi") w.odp = los(a, b) end
	L.przed, L.dalej, L.odpocz = przed, dalej, odpocz

	-- BUCKETHEAD: doskakuje i tnie drewnianym mieczem. Zamach przekręca mu wiadro na głowie: biega na oślep, aż je poprawi
	function RU.s1mysz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s1tnie" then
			if w.t < .22 then obrot(w, G.cel(w, dx, dy), 360 * dt) elseif not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 86, 3.2, .22, sila(w, 16, 21), w, function() G.dzwiek("ciecie2", .5, 1.3) end, { od = .3 }) end
			if w.bum and w.t < .52 and w.t > .4 then local x, y = G.kier(w.rot) G.rusz(w, x * 9 * dt, y * 9 * dt) end
			if w.t > .72 then if g:NextNumber() < .55 then dalej(w, "s1slepy") w.ile_ = los(1.5, 2.2) G.dzwiek("puszka", .6, 1.2) else odpocz(w, .3, .7) end end
		elseif w.stan == "s1slepy" then
			w.faza += dt * 12 w.rot += (sin(w.t * 5 + w.dx) * 260 + 60) * dt
			local x, y = G.kier(w.rot) G.rusz(w, x * 6.4 * dt, y * 6.4 * dt)
			if d < 1.4 and (w.od2 or 0) < G.czas() then w.od2 = G.czas() + .8 G.boli(sila(w, 6, 8), dx / max(.1, d), dy / max(.1, d), 9, w) G.dzwiek("puszka", .7, .8) end
			if g:NextNumber() < dt * 5 then G.kostka(w.x, w.y, 2.4, GWI[g:NextInteger(1, 3)], 2) end
			if w.t > (w.ile_ or 2) then odpocz(w, .3, .7) G.dzwiek("puszka", .4, 1.6) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.1, .6)) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d < 2.8 and w.odp <= 0 and abs(r) < 50 then dalej(w, "s1tnie") return end
			-- podbiega raz z lewej, raz z prawej, z tarczą przed sobą
			local s = w.dx * 7 % 2 < 1 and 1 or -1 local q = d > 4 and .45 * s or 0
			if d > 1.7 then w.stan = "idzie" gonKota(w, dx - dy * q, dy + dx * q, w.odp > 0 and d < 4 and 2 or 6.4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- SIR CLUCKSWORTH: drapie ziemię, opuszcza kopię i pędzi po linii. Czasem zawraca na drugi przejazd; na końcu kopia wbija się w ziemię i wisi na niej do góry nogami
	function RU.s1kogut(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s1mierzy" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 420 * dt) if not w.kro_ then w.kro_ = true G.dzwiek("grzeb", .6, 1.3) end
			elseif not w.bum then w.bum = true w.sx, w.sy = G.kier(w.rot) Be.pas(w.x, w.y, w.rot, 12.5, 1.05, .5, sila(w, 28, 35), w, function() G.dzwiek("zryw", .8, .7) end, { od = .4, ef = "podrzut" }) end
			if g:NextNumber() < dt * 16 then local X, Y = przed(w, -1) sypnij(X, Y, .4, 1, TRAWA, 4) end
			if w.t > .8 then w.kro_ = nil dalej(w, "s1gal") end
		elseif w.stan == "s1gal" then
			w.faza += dt * 14 G.rusz(w, (w.sx or 0) * 27 * dt, (w.sy or 0) * 27 * dt)
			if g:NextNumber() < dt * 30 then sypnij(w.x, w.y, .5, 1, TRAWA, 3) end
			if w.t > .44 then
				w.nr = (w.nr or 0) + 1
				if w.nr % 3 ~= 0 and d < 14 and g:NextNumber() < .6 then dalej(w, "s1mierzy") else w.nr = 0 dalej(w, "s1wbity") G.dzwiek("drewno", .9, .8) G.wstrzas(2) sypnij(w.x, w.y, .8, 8, PIO, 4) end
			end
		elseif w.stan == "s1wbity" then if g:NextNumber() < dt * 6 then sypnij(w.x, w.y, .6, 1, PIO, 2) end if w.t > 1.9 then odpocz(w, .8, 1.5) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .9)) - dt)
			obrot(w, G.cel(w, dx, dy), 340 * dt)
			if w.odp <= 0 and d < 11 and d > 2.5 then dalej(w, "s1mierzy") return end
			if d > 8.5 then w.stan = "idzie" gonKota(w, dx, dy, 6, dt) elseif d < 5 then w.stan = "idzie" gonKota(w, -dx - dy * .5, -dy + dx * .5, 5, dt) else w.stan = "idzie" local s = w.dy * 5 % 2 < 1 and 1 or -1 gonKota(w, -dy * s, dx * s, 3, dt) end
		else return true end
	end
	-- OUT OF TUNE: trzy fałszywe akordy lecą łukami, trzeci to pisk dookoła, od którego łapy idą w złą stronę
	function RU.s1bard(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s1gra" then
			w.nr = w.bum and w.nr or 0 w.bum = true
			obrot(w, G.cel(w, dx, dy), (w.nr > 0 and 60 or 300) * dt)
			local t = ({ .5, .95, 1.6 })[w.nr + 1]
			if t and w.t > t then
				w.nr += 1 G.dzwiek("g_skrzypce", .5, ({ 1.3, 1.1, .7 })[w.nr])
				if w.nr < 3 then Be.fala(w.x, w.y, 1, 8.5, 8.5, sila(w, 16, 21), w, { rot = w.rot, luk = 64, kolor = cFIO }) else Be.fala(w.x, w.y, .6, 5.2, 7, sila(w, 19, 24), w, { ef = "mieta", kolor = cSTA }) G.wstrzas(1) end
				for i = -1, 1 do local x, y = G.kier(w.rot + i * 26 + (w.nr == 3 and i * 90 or 0)) table.insert(poc, { typ = "s1nutka", x = w.x + x, y = w.y + y, z = 1.6, vx = x * 5, vy = y * 5, t = 0, dl = .9, dmg = 0, r = .01, kto = w }) end
			end
			if w.t > 2 then odpocz(w, .9, 1.6) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1)) - dt)
			obrot(w, G.cel(w, dx, dy), 380 * dt)
			if w.odp <= 0 and d < 8 then dalej(w, "s1gra") return end
			if d > 7 then w.stan = "idzie" gonKota(w, dx, dy, 5.4, dt) elseif d < 4 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- LOOSE CANVAS: namiot skacze i siada na kotku, a gdy ten stoi przed wejściem, dostaje rękawicą na sprężynie
	function RU.s1namiot(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s1hop" then
			if not w.bum then w.bum = true local X, Y = G.za(w, .85) local x, y = X - w.x, Y - w.y local l = max(.1, sqrt(x * x + y * y)) local m = min(l, 7) w.sx, w.sy, w.tx, w.ty = w.x, w.y, w.x + x / l * m, w.y + y / l * m Be.strefa(w.tx, w.ty, 2.7, .85, sila(w, 26, 33), w, function(a, b) sypnij(a, b, 1.6, 14, TRAWA, 6) G.wstrzas(4) G.dzwiek("szmata", 1, .5) G.dzwiek("uderzenie", .7, .7) end) end
			if w.t > .3 and w.t < .85 then local e = (w.t - .3) / .55 G.rusz(w, w.sx + (w.tx - w.sx) * e - w.x, w.sy + (w.ty - w.sy) * e - w.y) w.z = sin(e * pi) * 3.4 elseif w.t >= .85 then w.z = 0 end
			if w.t > 1.15 then if d < 7 then dalej(w, "s1piesc") else odpocz(w, .8, 1.4) end end
		elseif w.stan == "s1piesc" then
			if w.t < .2 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif not w.bum then w.bum = true G.dzwiek("g_prad", .4, 1.8) Be.pas(w.x, w.y, w.rot, 5.2, .95, .44, sila(w, 30, 37), w, function() local X, Y = przed(w, 4.4) G.dzwiek("g_pop", 1, .6) sypnij(X, Y, .6, 6, GWI, 5) G.wstrzas(3) end, { od = 1, ef = "podrzut" }) end
			if w.t > 1.2 then dalej(w, "s1sapie") end
		elseif w.stan == "s1sapie" then if w.t > 1.3 then odpocz(w, .4, 1) end
		elseif gon then
			w.odp = max(0, (w.odp or .5) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.odp <= 0 and d < 8 then dalej(w, d < 4 and abs(r) < 40 and "s1piesc" or "s1hop") return end
			if d > 3 then w.stan = "idzie" gonKota(w, dx, dy, 4.2, dt) else w.stan = "stoi" end
		else return true end
	end
	-- TINY TERROR: pisklę biegnie zygzakiem i dziobie w łapę
	function RU.s1kurcze(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s1dziob" then
			if not w.bum then w.bum = true local X, Y = przed(w, .8) Be.strefa(X, Y, 1.2, .24, sila(w, 9, 13), w, function() G.dzwiek("pyk", .5, 1.6) end) end
			if w.t > .5 then odpocz(w, .5, 1) end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt)
			obrot(w, G.cel(w, dx, dy), 600 * dt)
			if d < 1.7 and w.odp <= 0 then dalej(w, "s1dziob") return end
			local q = sin(G.czas() * 7 + w.dx * 3) * .7
			if d > 1.2 then w.stan = "idzie" gonKota(w, dx - dy * q, dy + dx * q, 7.4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- SPIN DOCTOR: kukła do ćwiczeń, zasłania się tarczą. Uderzona obraca się na słupku i workiem z piaskiem kosi wszystko dookoła, a potem kręci jej się w głowie
	function RU.s1kukla(w, dt, dx, dy, d, gon)
		w.t += dt
		w.tar = w.stan ~= "s1krec" and w.stan ~= "s1chwieje" or nil
		if w.stan == "s1krec" then
			w.rot += 700 * dt
			if not w.bum then w.bum = true Be.strefa(w.x, w.y, 3, .42, sila(w, 20, 25), w, function(x, y) sypnij(x, y, 2.4, 10, SIA, 6) G.dzwiek("rzut", .9, .7) end) G.dzwiek("g_drzewo", .8, 1.4) end
			if w.t > .42 then local v = max(d, .1) if d > .8 then G.rusz(w, dx / v * 3.6 * dt, dy / v * 3.6 * dt) end if not w.drugi then w.drugi = true Be.strefa(w.x, w.y, 3, .5, sila(w, 18, 23), w, function() G.dzwiek("rzut", .9, .8) end) end end
			if w.t > 1.05 then w.drugi = nil dalej(w, "s1chwieje") end
		elseif w.stan == "s1chwieje" then if g:NextNumber() < dt * 6 then G.kostka(w.x, w.y, 3, GWI[g:NextInteger(1, 3)], 2) end if w.t > 1.7 then w.hp_ = w.hp odpocz(w, 1.2, 2) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.4, 1)) - dt)
			obrot(w, G.cel(w, dx, dy), 230 * dt)
			local dostal = w.hp < (w.hp_ or w.hp) - 1 w.hp_ = w.hp
			if (dostal and w.odp < .8 or w.odp <= 0) and d < 3.6 then dalej(w, "s1krec") return end
			if d > 2.2 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) else w.stan = "stoi" end
		else w.hp_ = nil return true end
	end
	RU.s1kurnik = N.gniazdo
	Bo.start(N) L.kot = kot
end

-- ---------- wygląd ----------
for k, v in M.WYG3 do M.WYG[k] = v end
M.WYG.s1byk = require(script.Parent.Sre1bm).WYG.s1byk
function L.rysuj(w, duszek, czas, r) local q = M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(M.WYG, l, duszek) H.pociski(L.POC, l, duszek, Bo.ILE) end
L.podloga, L.czysc = Bo.podloga, Bo.czysc
H.rejestr(L.POC, Bo.ILE, Bo.FR)
function L.krok(dt) H.goscie() Bo.krok(dt) end
-- konfetti nad łąką
local function konf(f) local o = R.model(f * 45, 1) o:m(0, 0, 0, 1.4, f % 2 == 0 and 1.4 or .7, .5, ({ PAL.s1czer, PAL.s1nieb, PAL.s1zolt, PAL.s1bial })[f % 4 + 1]) return R.duszek(o, { prog = .4, hatch = false, cien = false }) end
function L.duszki(dodaj, duszek, czas) H.pylki(dodaj, duszek, czas, L.kot, "s1konfe", konf, 4, { co = 8, rzad = 3, v = .2, opada = true, wx = 2, wy = 2 }) Bo.duszki(dodaj, duszek, czas) end
for k, v in { krata = M.krata, RUP = M.RUP, RUPKOL = M.RUPKOL, rupiec = M.rupiec, SCHOWKI = M.SCHOWKI } do L[k] = v end

-- ---------- mapa ----------
-- strzyżona trawa: jasne i ciemne pasy na skos
local function pasy(x, y, q) return floor((x + y) * .28 + 400) % 2 == 0 and "s1traw" or "s1trawc" end
L.pasy = pasy
-- szachownica z herbu: pola 2 na 2 klocki
local function szach(dx, dy, k) return (floor(dx / k + 200) + floor(dy / k + 200)) % 2 == 0 end
L.szach = szach
L.LOSUJ = { gr = { r = 4, t = 3, o = 4, s = 3, e = 3, f = 4, g = 3, p = 2, b = 3, u = 5, c = 3 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 0 }
L.KRAJ = {
	rozstaw = 5.2, prog = 6.8,
	zie = function(x, y, q)
		if q.r then
			-- szranki: piasek, w środku herb w szachownicę, na skraju biały pas
			local r, u, v = q.r, (q.dx + q.dy) * .7071, (q.dy - q.dx) * .7071
			if r > 17.4 and r < 18.5 then return "s1bial", 1 end
			local w = v > 0 and v < 5.6 and 4.8 or v <= 0 and v > -6.6 and 4.8 * sqrt(1 - (v / 6.6) ^ 2) or 0 -- tarcza herbowa na środku
			if abs(u) < w then return u * (v + .6) > 0 and "s1czer" or "s1bial", 1 end
			if w > 0 and abs(u) < w + 1 or v >= 5.6 and v < 6.6 and abs(u) < 5.8 then return "s1dep", 1 end
			if r < 17.4 then return abs(q.dy) % 5.6 < .5 and "s1dep" or "s1pias", 1 end
			return pasy(x, y, q), 0
		end
		if q.sz < 1.7 then return q.sz < 1.2 and "s1pias" or "s1dep", 1 end
		if q.rd and (q.rd < 3.4 or q.rd > 11 and q.rd < 12.2) then return q.rd < 3.4 and (szach(x, y, 1.7) and "s1czer" or "s1bial") or "s1pias", 1 end
		return pasy(x, y, q), 0
	end,
	spod = function(x, y, q) return q.s and q.s > .3 and "s1ziec" or "s1trawc" end,
	woda = { "s1woda", "s1woda", "s1wodaj" }, brzeg = { "sitowie", .4, "kwiat", .2 }, naWodzie = { { "lilia", .08 }, { "kaczka", .02 } },
	sciany = { { "lukw", 10, 8 }, { "krzak", 12, 6 }, { "beczka", 10, 9 }, { "tarczownik", 8, 12 }, { "lampa", 12, 13 }, { "kopie", 7, 14 }, { "skrzynka", 8, 10 }, { "palisada", 8, 12 } },
	luz = { { "kepa", 90, 1.5 }, { "slomka", 60, 2 }, { "kwiat", 60, 1.6 }, { "podkowa", 14, 5 }, { "konfetti", 60, 2 } },
	jezioro = { "fontanna" },
	arena = { tyl = { "loza", "trybuna", "trybuna" }, mur = { { "trybuna", 2 }, { "tarczownik", 4 }, { "kopie", 2 }, { "lawa", 2 }, { "lampa", 4 } }, luz = { { "konfetti", 26 }, { "podkowa", 5 }, { "slomka", 14 } } },
	duza = { tyl = { "trybuna", "bramaT" }, mur = { { "szrankiX", 2 }, { "tarczownik", 3 }, { "beczka", 2 } }, luz = { { "konfetti", 16 } } },
	tematy = {
		{ tyl = { "trybuna" }, mur = { { "szrankiX", 2 }, { "szrankiY", 1 }, { "tarczownik", 2 } }, luz = { { "podkowa", 6 }, { "konfetti", 12 } } }, -- plac do gonitw
		{ tyl = { "katapulta" }, mur = { { "kostka", 3 }, { "bela", 2 } }, luz = { { "slomka", 14 } } },
		{ tyl = { "smok" }, mur = { { "skrzynka", 2 }, { "beczka", 2 } }, luz = { { "konfetti", 14 } } },
		{ mur = { { "kowal", 1 }, { "zbroja", 3 }, { "kopie", 2 }, { "lawa", 1 } }, luz = { { "podkowa", 8 } } }, -- zbrojownia pod chmurką
		{ mur = { { "ognisko", 1 }, { "lawa", 3 }, { "beczka", 3 } }, luz = { { "slomka", 12 } } }, -- obóz giermków
		{ mur = { { "quintain", 3 }, { "bela", 3 } }, luz = { { "slomka", 16 }, { "podkowa", 3 } } },
		{ tyl = { "bramaT" }, mur = { { "podium", 1 }, { "tarczownik", 3 } }, luz = { { "konfetti", 22 } } }, -- rozdanie nagród
		{ mur = { { "konik", 2 }, { "wozek", 1 }, { "jablka", 2 } }, luz = { { "slomka", 10 }, { "podkowa", 5 } } }, -- stajnia
	},
}

-- ---------- teren za ścianami: dalszy ciąg łąki turniejowej, obozowiska namiotów i rzepak ----------
local Kr_
local function pole(a, b)
	Kr_ = Kr_ or require(script.Parent.Krance)
	local u = floor(a / 13) local p = b + floor(Kr_.los(u, 4, 11) * 9) local v = floor(p / 10)
	return u, v, a - u * 13, p - v * 10
end
L.TEREN = {
	mrok = PAL.s1mrok, zasieg = 32, moc = .6, lip = 5, prog = 1, gleb = 9, drzewa = { "sre1" }, drz = "drzewo",
	grunt = {
		{ b = { PAL.s1traw, PAL.s1trawc, PAL.s1trawj }, g = function(fx, fy) return floor((fx + fy) * .28 + 400) % 2 == 0 and 1 or 2 end },
		{ b = { PAL.s1trawj, PAL.s1zolt, PAL.s1traw }, g = function(fx, fy, w, px, py) return (px * 7 + py * 13) % 11 < 3 and 2 or (px * 3 + py * 5) % 7 < 2 and 3 or 1 end },
		{ b = { PAL.s1pias, PAL.s1dep, PAL.s1piasc }, g = function(fx, fy, w, px, py) return (px * 5 + py * 11) % 17 < 2 and 2 or 1 end },
		{ b = { PAL.s1ziec, PAL.s1zie, PAL.s1trawc }, g = function(fx, fy, w, px, py) return (px * 3 + py * 7) % 5 < 2 and 2 or 1 end },
		{ b = { PAL.s1siano, PAL.s1sianoc, PAL.s1zolt }, g = function(fx, fy) return fx % .7 < .2 and 2 or 1 end },
	},
	s = { { PAL.s1trawc, 3 }, { PAL.s1dep, 9 }, { PAL.s1depc, 40 } },
	h = function(a, b, d)
		local u, v, x, y = pole(a, b)
		if (x == 0 or y == 0) and d > 1 then return .2, 3 end -- dróżki między polami
		if (x == 1 or y == 1) and d > 1 and Kr_.los(u, v, 6) > .55 then return 1.1, 4 end
		return floor(Kr_.los(u, v, 4) * 3) * .5, ({ 1, 1, 2, 5, 1, 2 })[floor(Kr_.los(u, v, 5) * 6) + 1]
	end,
	r = function(a, b, d, z, gr, cap, ile)
		if gr == 3 or gr == 4 or gr == 5 or cap < 8 then return nil end
		local u, v = pole(a, b) if Kr_.los(a, b, 21) > (Kr_.los(u, v, 7) > .5 and .3 or .06) then return nil end
		return floor(Kr_.los(a, b, 22) * ile) + 1, floor((Kr_.los(a, b, 23) - .5) * 20), floor((Kr_.los(a, b, 24) - .5) * 10)
	end,
}

for k, v in Z.sre1 do L[k] = v end
L.GLOSY = require(script.Parent.Sre1g)
return L
