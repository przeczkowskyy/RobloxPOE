--!native
--!optimize 2
-- Średniowiecze 4: DRAGON'S CRAG, trzeci poziom i cała kraina. Spalony szczyt pod gniazdem smoka: wieże po pożarze, balisty, wielkie kości, sterty złota i lawa w szczelinach.
-- Tu są liczby i zachowania potworów, mapa i teren za ścianami. Wygląd: Sre4m.luau, SCORCHIBALD: Sre4b.luau i Sre4s.luau, głosy: Sre4g.luau, narzędzia: Sre4n.luau, rzeczy na mapie: narzedzia/las/mapa_sre4.py.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local H = require(script.Parent.Sre4n)
local M = require(script.Parent.Sre4m)
local L = { RU = {}, POC = {}, SCENKI = {} }
L.N, L.MO, L.MAPA, L.WAGA = "DRAGON'S CRAG", 5.9, "s4weg", { 5.2, 3.1 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL = PAL.tusz, PAL.papier, PAL.s4zlo
local g = Random.new()

-- ---------- lista (opis pól w Bestie.luau) ----------
L.T = {
	s4smyk = { n = "HICCUP WHELP", hp = 116, exp = 76, zl = { 21, 35 }, r = .75, wys = 2.3, pas = 3.1, prog = 7, hoj = 1, od = 21, go = 38, re = .2, glos = { "g_smok", .4, 1.9 }, odr = .8, zyw = 25, kol = { PAL.s4mal, PAL.s4malj, PAL.s4brz, PAL.s4law } },
	s4kurcz = { n = "OVERDONE KNIGHT", hp = 240, exp = 122, zl = { 33, 52 }, r = .9, wys = 2.9, pas = 3.7, prog = 9, hoj = 2, od = 21, go = 40, re = .3, glos = { "puszka", .8, .7 }, odr = .35, panc = 18, zyw = 25, tar = true, kol = { PAL.srzel, PAL.srzelj, PAL.s4law, PAL.s4szy } },
	s4bracia = { n = "BOLT BROTHERS", hp = 150, exp = 104, zl = { 27, 43 }, r = .85, wys = 3.1, pas = 3.9, prog = 8, hoj = 2, od = 25, go = 42, re = .3, glos = { "g_szczur", .7, 1.3 }, odr = .6, zyw = 10, kol = { PAL.szczur, PAL.srgra, PAL.srher, PAL.srdrej } },
	s4troll = { n = "TOLL TROLL", hp = 430, exp = 150, zl = { 44, 68 }, r = 1.25, wys = 3.5, pas = 4.9, prog = 12, hoj = 2, od = 20, go = 38, re = .3, glos = { "g_goliat", .7, .9 }, odr = .1, panc = 15, zyw = 15, dud = true, kol = { PAL.s4tro, PAL.s4troj, PAL.s4ska, PAL.srgra } },
	s4pust = { n = "HOARD HERMIT", hp = 185, exp = 110, zl = { 40, 64 }, r = .85, wys = 2.5, pas = 3.3, prog = 9, hoj = 2, od = 20, go = 38, re = .3, glos = { "g_grzechot", .6, 1.4 }, odr = .4, panc = 20, zyw = 20, kol = { PAL.s4zlo, PAL.s4zloj, PAL.srherj, PAL.srgraj } },
	s4sadza = { n = "SOOT PUFF", hp = 58, exp = 24, zl = { 7, 12 }, r = .55, wys = 1.3, pas = 2.2, prog = 5, hoj = 1, od = 22, go = 40, re = .2, glos = { "g_smiechK", .5, 1.8 }, odr = 1, zyw = 30, kol = { PAL.s4sad, PAL.s4wegc, PAL.s4weg } },
	s4komin = { n = "SOOTY CHIMNEY", hp = 680, exp = 210, zl = { 62, 96 }, r = 1.4, wys = 4, pas = 5.4, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "s4sadza", kon = "ALL SWEPT UP", kol = { PAL.s4ska, PAL.s4skaj, PAL.s4sad, PAL.s4law } },
}
L.KTO = {
	r = "s4smyk s4smyk s4smyk", p = "s4bracia s4smyk s4smyk", o = "s4kurcz s4smyk s4smyk", s = "s4pust s4pust", e = "s4troll s4pust", f = "s4kurcz s4bracia s4pust", g = "s4troll s4smyk s4smyk", b = "s4bracia s4bracia", N = "s4komin",
}
for k, f in M.POC do L.POC[k] = f end
L.STANY = { "s4wdech", "s4hik", "s4siad", "s4mierzy", "s4pchnij", "s4trzask", "s4goly", "s4wraca", "s4celuje", "s4strzal", "s4kreci", "s4kloca", "s4most", "s4lapa", "s4klaps", "s4foch", "s4peka", "s4szczyp", "s4chowa", "s4krec", "s4zawrot" }

-- ---------- zachowania ----------
function L.start(N)
	local G, Be, poc, RU = N.G, N.Be, N.poc, L.RU
	local obrot, gonKota, sila, los, sypnij = N.obrot, N.gonKota, N.sila, N.los, N.sypnij
	local cLA, cZL, cPA, cST = O.c(PAL.s4law), O.c(PAL.s4zlo), O.c(PAP), O.c(PAL.srzelj)
	local ISK, KAM, SAD, MON = { PAL.s4law, PAL.s4lawj, PAL.s4sad }, { PAL.s4ska, PAL.s4skaj, PAL.s4skac }, { PAL.s4sad, PAL.s4weg, PAL.s4wegc }, { PAL.s4zlo, PAL.s4zloj, PAL.s4zloc }
	local function przed(w, r, bok) local x, y = G.kier(w.rot + (bok or 0)) return w.x + x * r, w.y + y * r end
	local function dalej(w, s) w.stan, w.t, w.kro, w.bum = s, 0, 0, nil end
	local function odpocz(w, a, b) dalej(w, "stoi") w.odp = los(a, b) end
	L.przed, L.dalej, L.odpocz = przed, dalej, odpocz

	-- HICCUP WHELP: nabiera powietrza i CZKA: płomień leci do przodu, a jego samego odrzuca. Co trzeci raz siada z wrażenia
	function RU.s4smyk(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s4wdech" then
			if w.t < .26 then obrot(w, G.cel(w, dx, dy), 420 * dt)
			elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 4.3, .85, .32, sila(w, 17, 22), w, function(X, Y) local x, y = G.kier(w.rot) for i = 1, 4 do sypnij(X + x * i, Y + y * i, .7, 4, ISK, 5) end Be.kaluza(X + x * 3, Y + y * 3, 1.05, 1.5, { dmg = sila(w, 5, 7), ef = "ogien", kolor = cLA }) end, { od = .4, kolor = cLA, ef = "ogien" }) end
			if w.t > .58 then dalej(w, "s4hik") G.dzwiek("g_smok", .5, 2) G.dzwiek("ogien", .4, 1.5) end
		elseif w.stan == "s4hik" then
			if w.t < .24 then local x, y = G.kier(w.rot) G.rusz(w, -x * 11 * dt, -y * 11 * dt) end
			if w.t > .4 then w.nr = (w.nr or 0) + 1 if w.nr % 3 == 0 then dalej(w, "s4siad") G.dzwiek("pisk", .4, 1.6) else odpocz(w, .5, 1) end end
		elseif w.stan == "s4siad" then if w.t > 1.3 then odpocz(w, .2, .5) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.1, .8)) - dt)
			obrot(w, G.cel(w, dx, dy), 460 * dt)
			if d < 3.7 and w.odp <= 0 then dalej(w, "s4wdech") G.dzwiek("g_wdech", .3, 1.9) return end
			local q = sin(G.czas() * 6 + w.dx * 3) * .5
			if d > 2 then w.stan = "idzie" gonKota(w, dx - dy * q, dy + dx * q, w.odp > 0 and d < 4 and 3 or 6.6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- OVERDONE KNIGHT: dźga widelcem do pieczenia. Gdy zostaje mu pół życia, zbroja strzela mu z grzbietu na wszystkie strony i stoi w gaciach, aż blachy wrócą
	function RU.s4kurcz(w, dt, dx, dy, d, gon)
		w.t += dt
		w.tar = w.stan ~= "s4goly" and w.stan ~= "s4wraca" or nil
		if w.stan == "s4mierzy" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 400 * dt)
			elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 6.4, .7, .4, sila(w, 27, 34), w, function(X, Y) local x, y = G.kier(w.rot) G.dzwiek("rzmiecz", .7, .7) for i = 2, 6 do sypnij(X + x * i, Y + y * i, .4, 2, ISK, 5) end end, { od = .5, ef = "ogien" }) end
			if w.t > .7 then dalej(w, "s4pchnij") end
		elseif w.stan == "s4pchnij" then
			if w.t < .14 then local x, y = G.kier(w.rot) G.rusz(w, x * 12 * dt, y * 12 * dt) end
			if w.t > .5 then w.nr = (w.nr or 0) + 1 if w.nr % 2 == 1 and d < 6 then dalej(w, "s4mierzy") w.t = .12 else odpocz(w, 1, 1.7) end end
		elseif w.stan == "s4trzask" then
			if not w.bum then w.bum = true G.dzwiek("g_syk", .7, 1.3) Be.strefa(w.x, w.y, 2.6, .8, sila(w, 20, 26), w, function(x, y)
				G.dzwiek("puszka", 1.2, .6) G.dzwiek("rozpad", .7, 1.3) G.wstrzas(4) sypnij(x, y, 1.6, 14, ISK, 8)
				for i = 0, 7 do local a = i * pi / 4 + .2 table.insert(poc, { typ = "s4blacha", x = x + cos(a) * 1.2, y = y + sin(a) * 1.2, z = 1.2, vx = cos(a) * 12, vy = sin(a) * 12, t = 0, dl = .62, r = .7, dmg = sila(w, 14, 18), kto = w, fr = function(p) return (i % 4) * 2 + floor(p.t * 12) % 2 end }) end
			end, cLA) end
			if w.t > .82 then dalej(w, "s4goly") G.dzwiek("g_piskK", .7, 1.2) end
		elseif w.stan == "s4goly" then if w.t > 2.6 then dalej(w, "s4wraca") G.dzwiek("puszka", .7, 1.4) end
		elseif w.stan == "s4wraca" then if w.t > .5 then odpocz(w, .5, 1) G.dzwiek("rzmetal", .6, 1.2) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .9)) - dt)
			if w.hp < w.mhp * .55 and not w.golas then w.golas = true dalej(w, "s4trzask") return end
			obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.odp <= 0 and d < 5.6 then dalej(w, "s4mierzy") return end
			if d > 3.6 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) else w.stan = "stoi" end
		else w.golas = nil return true end
	end
	-- BOLT BROTHERS: pierwszy strzał celny, drugi z poprawką „bo ja wiem lepiej”. Potem kręcą korbą albo się kłócą i wtedy najlepiej ich bić
	function RU.s4bracia(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s4celuje" then
			local wy = (w.nr or 0) % 2 == 1 and .75 or .1
			if w.t < .4 then obrot(w, G.cel(w, dx + G.zx(w, wy), dy + G.zy(w, wy)), 420 * dt)
			elseif not w.bum then w.bum = true G.dzwiek("drewno", .4, 1.4) Be.pas(w.x, w.y, w.rot, 14, .3, .3, 0, w, nil, { od = 1.4 }) end
			if w.t > .72 then
				dalej(w, "s4strzal") local x, y = G.kier(w.rot) G.dzwiek("strzal", .8, .9) G.dzwiek("rzluk", .6, .9)
				table.insert(poc, { typ = "s4belt" .. H.k16(w.rot), x = w.x + x * 2, y = w.y + y * 2, z = 1.4, vx = x * 31, vy = y * 31, t = 0, dl = .52, r = .8, dmg = sila(w, 25, 31), kto = w, fr = function(p) return floor(p.t * 16) % 3 end })
			end
		elseif w.stan == "s4strzal" then
			if w.t < .24 then local x, y = G.kier(w.rot) G.rusz(w, -x * 9 * dt, -y * 9 * dt) end
			if w.t > .42 then w.nr = (w.nr or 0) + 1 if w.nr % 2 == 1 then dalej(w, "s4celuje") elseif g:NextNumber() < .42 then dalej(w, "s4kloca") G.dzwiek("g_szczur", .8, 1.5) else dalej(w, "s4kreci") G.dzwiek("g_zebatka", .6, 1.4) end end
		elseif w.stan == "s4kreci" then if w.t > 1.4 then odpocz(w, .4, 1) end
		elseif w.stan == "s4kloca" then
			if floor(w.t / .44) ~= floor((w.t - dt) / .44) then G.dzwiek("drewno", .6, 1.2) sypnij(w.x, w.y, .5, 3, { PAL.zloto, PAP }, 4) end
			if w.t > 1.8 then odpocz(w, .3, .8) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.3, 1.2)) - dt)
			obrot(w, G.cel(w, dx, dy), 380 * dt)
			if w.odp <= 0 and d < 12 and d > 2 then dalej(w, "s4celuje") return end
			if d > 9.5 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) elseif d < 5.5 then w.stan = "idzie" gonKota(w, -dx - dy * .4, -dy + dx * .4, 4.8, dt) else w.stan = "stoi" end
		else return true end
	end
	-- TOLL TROLL: wali własnym mostem. Potem wyciąga łapę po myto: kto stoi za blisko, dostaje klapsa, a gdy nikt nie płaci, troll się obraża
	function RU.s4troll(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s4most" then
			if w.t < .45 then obrot(w, G.cel(w, dx, dy), 260 * dt)
			elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 7.6, 1.55, .42, sila(w, 37, 45), w, function(X, Y) local x, y = G.kier(w.rot) G.wstrzas(7) G.dzwiek("uderzenie", 1.1, .6) G.dzwiek("g_kamien", .9, .7) for i = 1, 4 do sypnij(X + x * i * 1.8, Y + y * i * 1.8, 1.4, 6, KAM, 6) end end, { od = .8 }) end
			if w.t > 2.1 then dalej(w, "s4lapa") G.dzwiek("g_goliat", .7, 1.2) end
		elseif w.stan == "s4lapa" then
			obrot(w, G.cel(w, dx, dy), 200 * dt)
			if not w.bum then w.bum = true G.krag(w.x, w.y, 4, .5, cZL) end
			if w.t > .9 and d < 4.2 then dalej(w, "s4klaps") return end
			if w.t > 1.5 then dalej(w, "s4foch") end
		elseif w.stan == "s4klaps" then
			if not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 62, 4.4, .46, sila(w, 28, 35), w, function() G.dzwiek("uderzenie", .8, 1.2) G.wstrzas(4) end, { ef = "podrzut" }) end
			if w.t > 1.1 then odpocz(w, .7, 1.2) end
		elseif w.stan == "s4foch" then if w.t > 1.5 then odpocz(w, .3, .8) end
		elseif gon then
			w.odp = max(0, (w.odp or .5) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 220 * dt)
			if w.odp <= 0 and d < 6.4 and abs(r) < 50 then dalej(w, "s4most") G.dzwiek("g_drzewo", .7, .6) return end
			if d > 3 then w.stan = "idzie" gonKota(w, dx, dy, 4.3, dt) else w.stan = "stoi" end
		else return true end
	end
	-- HOARD HERMIT: szczypie, a co jakiś czas chowa się w pucharze, wiruje za kotkiem jak bąk i gubi monety. Potem kręci mu się w głowie
	function RU.s4pust(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s4szczyp" then
			if not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 66, 3.1, .38, sila(w, 21, 27), w, function() G.dzwiek("g_grzechot", .6, 1.6) end, { od = .3 }) end
			if w.t > .8 then w.nr = (w.nr or 0) + 1 odpocz(w, .5, 1) end
		elseif w.stan == "s4chowa" then if w.t > .4 then dalej(w, "s4krec") w.vx_, w.vy_ = 0, 0 G.dzwiek("rzmetal", .8, 1.4) end
		elseif w.stan == "s4krec" then
			local v = max(.1, d) w.vx_ += dx / v * 17 * dt w.vy_ += dy / v * 17 * dt
			local s = sqrt(w.vx_ ^ 2 + w.vy_ ^ 2) if s > 8 then w.vx_ *= 8 / s w.vy_ *= 8 / s end G.rusz(w, w.vx_ * dt, w.vy_ * dt)
			w.kro += dt if w.kro > .34 then w.kro -= .34 w.kat_ = (w.kat_ or 0) + 2.4 local a = w.kat_ table.insert(poc, { typ = "s4monetka", x = w.x + cos(a), y = w.y + sin(a), z = .8, vx = cos(a) * 8, vy = sin(a) * 8, t = 0, dl = .8, r = .55, dmg = sila(w, 12, 15), kto = w, fr = function(p) return floor(p.t * 14) % 8 end }) end
			if d < 1.5 and (w.od2 or 0) < G.czas() then w.od2 = G.czas() + .7 G.boli(sila(w, 19, 24), dx / v, dy / v, 10, w) G.dzwiek("rzmetal", .8, .9) w.vx_, w.vy_ = -w.vx_, -w.vy_ end
			if w.t > 2.3 then dalej(w, "s4zawrot") end
		elseif w.stan == "s4zawrot" then if w.t > 1.6 then odpocz(w, .5, 1) w.nr = 0 end
		elseif gon then
			w.odp = max(0, (w.odp or los(.1, .6)) - dt)
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.odp <= 0 then if (w.nr or 1) % 2 == 1 and d < 9 then dalej(w, "s4chowa") return elseif d < 2.7 then dalej(w, "s4szczyp") return end end
			-- krab chodzi bokiem
			local q = w.dx * 5 % 2 < 1 and .8 or -.8 if d > 2 then w.stan = "idzie" gonKota(w, dx - dy * q * min(1, d / 6), dy + dx * q * min(1, d / 6), 5.6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- SOOT PUFF: podskakuje, pęcznieje i pyka chmurą sadzy, w której grzęzną łapy
	function RU.s4sadza(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s4peka" then
			if not w.bum then w.bum = true Be.strefa(w.x, w.y, 1.8, .5, sila(w, 13, 17), w, function(x, y) sypnij(x, y, 1.2, 10, SAD, 5) G.dzwiek("pyk", .6, .7) Be.kaluza(x, y, 1.3, 1.3, { dmg = 0, ef = "lep", kolor = O.c(PAL.s4sad) }) end) end
			if w.t > .54 then odpocz(w, 1, 1.6) end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt) obrot(w, G.cel(w, dx, dy), 600 * dt)
			if d < 1.6 and w.odp <= 0 then dalej(w, "s4peka") return end
			if d > 1.2 then w.stan = "idzie" gonKota(w, dx, dy, w.odp > 0 and 3.4 or 6.4, dt) else w.stan = "stoi" end
		else return true end
	end
	RU.s4komin = N.gniazdo
	if L.startb then L.startb(N) end
end

-- ---------- wygląd ----------
for k, v in M.WYG3 do M.WYG[k] = v end
function L.rysuj(w, duszek, czas, r) local q = M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(M.WYG, l, duszek) H.pociski(M.POC, l, duszek, M.ILE) end

-- ---------- mapa ----------
L.LOSUJ = { gr = { r = 5, p = 4, o = 4, s = 4, e = 3, f = 3, g = 3, b = 3 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 2, jez = 1 }
L.ODC = { PAL.srnie3, .1, 1 }
L.KRAJ = {
	rozstaw = 4.4, prog = 5.4,
	-- wypalona skała; w legowisku smoka osmalone promienie i złoto wdeptane w ziemię
	zie = function(x, y, q)
		if q.r then
			local r, a = q.r, math.atan2(q.dy, q.dx)
			if r < 3.4 then return "s4zloc", 1 end
			if r > 18.6 then return "s4wegc", 0 end
			local s = sin(a * 9 + sin(r * .6) * .7)
			if s > .55 and r > 4.6 then return "s4sad", 1 end
			return (r < 4.6 or r > 11.6 and r < 12.6) and "s4zloc" or q.k == 1 and "s4weg" or "s4wegj", 1
		end
		if q.sz < 1.6 then return q.s > .5 and "s4ziec" or "s4wegj", 1 end
		if q.rd and q.rd < 3.2 then return "s4zloc", 1 end
		if q.s > .5 then return "s4wegc", 0 end
		if q.s < -.5 then return "s4ziec", 0 end
		return "s4weg", 0
	end,
	spod = function(x, y, q) return q.s and q.s > .2 and "s4wegc" or "s4sad" end,
	woda = { "s4law", "s4law", "s4lawj" }, brzeg = { "iskry", .3, "kamyk", .3 }, naWodzie = {},
	sciany = { { "glaz", 18, 5 }, { "kosci", 9, 9 }, { "proporzec", 9, 11 }, { "zwegl", 7, 10 }, { "lampa", 10, 14 }, { "beczka", 6, 11 }, { "tablica", 4, 18 }, { "miecz", 4, 16 }, { "bazalt", 6, 10 } },
	luz = { { "popiol", 70, 1.8 }, { "zlotko", 46, 2.4 }, { "kosc", 26, 3 }, { "szczelina", 18, 5 }, { "iskry", 40, 2 }, { "kamyk", 36, 2 } },
	jezioro = { "czaszka" },
	arena = { tyl = {}, tron = true, mur = { { "zloto", 4 }, { "bazalt", 2 }, { "kielich", 3 }, { "lampa", 4 }, { "kosci", 3 } }, luz = { { "zlotko", 30 }, { "popiol", 14 }, { "kosc", 8 }, { "iskry", 10 } } },
	duza = { tyl = { "wieza", "czaszka" }, mur = { { "zebra", 1 }, { "zloto", 2 }, { "lampa", 2 } }, luz = { { "zlotko", 14 }, { "kosc", 6 } } },
	tematy = {
		{ tyl = { "wieza" }, mur = { { "mur", 2 }, { "proporzec", 2 }, { "beczka", 2 } }, luz = { { "popiol", 14 } } }, -- spalona strażnica
		{ mur = { { "zloto", 3 }, { "kielich", 3 }, { "tarczownik", 1 } }, luz = { { "zlotko", 20 } } }, -- skarbiec pod chmurką
		{ mur = { { "zebra", 1 }, { "czaszka", 1 }, { "kosci", 4 } }, luz = { { "kosc", 12 } } }, -- cmentarzysko
		{ mur = { { "gejzer", 4 }, { "bazalt", 2 } }, luz = { { "szczelina", 5 }, { "iskry", 10 } } }, -- kominki pary
		{ mur = { { "rozen", 1 }, { "beczka", 3 }, { "tablica", 1 } }, luz = { { "kosc", 8 }, { "popiol", 8 } } }, -- smoczy grill
		{ tyl = { "wiezaM", "wiezaM" }, mur = { { "balista", 2 }, { "strzaly", 3 } }, luz = { { "popiol", 12 } } }, -- przegrana bateria balist
		{ mur = { { "zwegl", 5 }, { "glaz", 2 } }, luz = { { "szczelina", 4 }, { "popiol", 14 } } }, -- spalony las
	},
}

-- ---------- teren za ścianami: tarasy skał, między nimi żyły lawy ----------
local Kr_
local function kropki(px, py, n) return (px * 7 + py * 13) % n == 0 end
local function skala(fx, fy, w, px, py) if (fx < .08 or fy < .08) and w % 3 == 0 then return 2 end return w == 5 and (floor(fx) + floor(fy)) % 2 == 0 and 3 or kropki(px, py, 47) and 2 or 1 end
-- co = { grunt skał, grunt żył, próg żył, najwyższy taras }
function L.gory(a, b, d, zyla, wys)
	Kr_ = Kr_ or require(script.Parent.Krance)
	local n = Kr_.szum(a / 9, b / 9, 3) * .7 + Kr_.szum(a / 3.6, b / 3.6, 5) * .3
	local v = abs(Kr_.szum(a / 11 + 4, b / 11, 8) - .5)
	if v < zyla and d > 2 then return 0, 2 end
	local z = floor(max(0, (n - .24) * 1.5 + min(d, 14) * .028) * wys)
	return z * 1.5, z >= 4 and 3 or 1
end
L.TEREN = {
	mrok = PAL.s4skag, zasieg = 32, moc = .6, lip = 4, prog = 1, drzewa = { "sre4" }, drz = "drzewo",
	grunt = {
		{ b = { PAL.s4weg, PAL.s4wegc, PAL.s4wegj }, g = skala },
		{ b = { PAL.s4law, PAL.s4lawj, PAL.s4lawc }, g = function(fx, fy, w, px, py) if w < 5 and py == 12 + w * 3 and px > 14 + w * 3 and px < 34 + w * 2 then return 2 end return w % 4 == 3 and 3 or 1 end },
		{ b = { PAL.s4ska, PAL.s4skac, PAL.s4skaj }, g = skala },
	},
	s = { { PAL.s4skac, 9 }, { PAL.s4skag, 2 }, { PAL.s4ska, 7 }, { PAL.s4skag, 3 } },
	h = function(a, b, d) return L.gory(a, b, d, .035, 5.4) end,
	r = function(a, b, d, z, gr, cap, ile) if gr == 2 or cap < 9 then return nil end if Kr_.los(a, b, 21) > .07 then return nil end return floor(Kr_.los(a, b, 22) * ile) + 1, floor((Kr_.los(a, b, 23) - .5) * 18), floor((Kr_.los(a, b, 24) - .5) * 10) end,
}

-- w powietrzu iskry i popiół
local function iskra(f) local o = R.model(45, 1) local q = ({ .8, 1.2, .8, .5 })[f % 4 + 1] o:m(0, 0, 0, q, q, q, f < 4 and PAL.s4lawj or PAL.s4wegj) return R.duszek(o, { prog = .9, hatch = false, cien = false }) end
L.iskra = iskra
function L.duszki(dodaj, duszek, czas) if L.kot then H.pylki(dodaj, duszek, czas, L.kot, "s4iskra", iskra, 4, { v = .24, rzad = 2, opada = false }) end if L.duszkib then L.duszkib(dodaj, duszek, czas) end end
local start0 = L.start
function L.start(N) L.kot = N.kot start0(N) end

if script.Parent:FindFirstChild("Sre4b") then require(script.Parent.Sre4b).daj(L) end
if script.Parent:FindFirstChild("Sre4z") then for k, v in require(script.Parent.Sre4z).sre4 do L[k] = v end end
if script.Parent:FindFirstChild("Sre4g") then L.GLOSY = require(script.Parent.Sre4g) end
return L
