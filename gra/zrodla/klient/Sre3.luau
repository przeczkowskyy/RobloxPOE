--!native
--!optimize 2
-- Średniowiecze 3: RAVENGATE TOWN, trzeci poziom i cała kraina. Miasteczko o zmierzchu: kamieniczki z muru pruskiego, brukowane uliczki, targ, studnie i latarnie. Tu są liczby i zachowania potworów, mapa i teren za ścianami.
-- Wygląd: Sre3m.luau, koty z zadaniami: Sre3z.luau, BIG CHOP: Sre3b.luau, głosy: Sre3g.luau, wspólne narzędzia: Sre1n.luau, rzeczy na mapie: narzedzia/las/mapa_sre3.py.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = require(script.Parent.Sre3m)
local Z = require(script.Parent.Sre3z)
local Bo = require(script.Parent.Sre3b)
local L = { RU = Bo.RU, POC = Bo.POC, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC }
L.BOSS, L.WEJ = Bo.BOSS, Bo.WEJ
L.RADA = Bo.RADA
L.N, L.MO, L.MAPA, L.WAGA = "RAVENGATE TOWN", 6.2, "s3bruk", { 4.1, 2.7 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local g = Random.new()

-- ---------- lista (opis pól w Bestie.luau) ----------
L.T = {
	s3zlod = { n = "CAT BURGLAR", hp = 165, exp = 78, zl = { 34, 55 }, r = .72, wys = 2.3, pas = 3.2, prog = 7, hoj = 2, od = 21, go = 40, re = .25, glos = { "pisk", .5, .9 }, odr = .8, zyw = 10, kol = { PAL.s3sier, PAL.s3czr, PAL.zloto, PAL.s3des } },
	s3sowa = { n = "OWL'S WELL", hp = 320, exp = 124, zl = { 33, 52 }, r = .95, wys = 3, pas = 4, prog = 9, hoj = 2, od = 23, go = 40, re = .3, glos = { "g_sowa", .8, 1 }, odr = .4, zyw = 10, kol = { PAL.s3des, PAL.s3sta, PAL.s3dact, PAL.s3okno } },
	s3piek = { n = "BREADWINNER", hp = 300, exp = 120, zl = { 32, 50 }, r = .95, wys = 3, pas = 3.9, prog = 9, hoj = 2, od = 22, go = 40, re = .3, glos = { "g_borsuk", .7, 1.3 }, odr = .4, zyw = 10, kol = { PAL.s3skora, PAL.s3tynkj, PAL.s3chl, PAL.s3tynkn } },
	s3drzw = { n = "KNOCK KNOCK", hp = 500, exp = 152, zl = { 41, 64 }, r = 1.25, wys = 3.6, pas = 5, prog = 11, hoj = 2, od = 20, go = 38, re = .3, glos = { "drewno", .9, .6 }, odr = .1, dud = true, kol = { PAL.s3dact, PAL.s3kam, PAL.s3dacr, PAL.zloto } },
	s3mysz = { n = "MINOR PEST", hp = 76, exp = 31, zl = { 10, 17 }, r = .5, wys = 1.5, pas = 2.5, prog = 5, hoj = 1, od = 22, go = 40, re = .2, glos = { "g_mysz", .5, 1.4 }, odr = 1, zyw = 10, kol = { PAL.s3sierj, PAL.s3dacrj, PAL.s3mied, PAL.papier } },
	s3krat = { n = "THE GRATE ESCAPE", hp = 760, exp = 215, zl = { 62, 96 }, r = 1.35, wys = 2, pas = 3.4, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "s3mysz", kon = "GRATE SHUT", kol = { PAL.s3kam, PAL.s3zel, PAL.s3zelj, PAL.s3zii } },
	s3wilk = { n = "CRY WOLF", hp = 330, exp = 134, zl = { 35, 55 }, r = .95, wys = 3.2, pas = 4.3, prog = 10, hoj = 2, od = 23, go = 42, re = .3, glos = { "g_wilk", .8, 1 }, odr = .4, zyw = 10, kol = { PAL.s3dacr, PAL.s3sier, PAL.zloto, PAL.s3tynkj } },
}
for k, v in Bo.T do L.T[k] = v end
L.KTO = {
	r = "s3zlod s3zlod s3zlod", t = "s3zlod s3zlod s3piek", o = "s3sowa s3sowa", s = "s3piek s3piek", e = "s3drzw", f = "s3sowa s3zlod s3zlod", g = "s3drzw s3zlod s3zlod", w = "s3wilk s3wilk", b = "s3wilk s3zlod s3zlod", y = "s3wilk s3sowa", c = "s3piek s3sowa", N = "s3krat",
}
for k, f in M.POC do L.POC[k] = f end Bo.ILE.s3nuta = 4
L.STANY = { "s3mija", "s3worek", "s3liczy", "s3dzga", "s3swie", "s3rzuc", "s3pala", "s3je", "s3wcia", "s3luzne", "s3gryz", "s3hear", "s3wyje", "s3skok", "s3kicha", "s3upada" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end

-- ---------- zachowania ----------
function L.start(N)
	local G, kot, Be, poc, RU = N.G, N.kot, N.Be, N.poc, L.RU
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local u32 = function(k) return R.u32(R.hx(k)) end
	local cOK, cCHL, cZLO = u32(PAL.s3okno), u32(PAL.s3chlj), u32(PAL.zloto)
	local PYL, MON, OKR, DRZ = { PAL.s3kamj, PAL.s3brukj, PAL.s3len }, { PAL.zloto, PAL.blyskj, PAL.zlotoc }, { PAL.s3chl, PAL.s3chlj, PAL.papier }, { PAL.s3dact, PAL.s3dactj, PAL.s3kamj }
	local function przed(w, r, bok) local x, y = G.kier(w.rot + (bok or 0)) return w.x + x * r, w.y + y * r end
	local function dalej(w, s) w.bum = nil nowyStan(w, s) end
	local function odpocz(w, a, b) w.bum = nil nowyStan(w, "stoi") w.odp = los(a, b) end

	-- CAT BURGLAR: przemyka obok kotka, za jego plecami bierze zamach workiem, a potem przelicza łup i na nic nie patrzy
	function RU.s3zlod(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s3mija" then
			if w.t < .14 then obrot(w, G.cel(w, dx, dy), 900 * dt) elseif not w.bum then
				w.bum = true local l = min(7.5, d + 2.4) local a = w.rot + (g:NextNumber() < .5 and 1 or -1) * 9 w.rot = a w.sx, w.sy = G.kier(a) w.dlg = l Be.pas(w.x, w.y, a, l, .6, .36, sila(w, 16, 21), w, function() G.dzwiek("rzut", .6, 1.5) sypnij(w.x, w.y, .8, 6, PYL, 4) end, { od = .3 })
			end
			if w.t > .5 and w.t < .74 then G.rusz(w, w.sx * w.dlg / .24 * dt, w.sy * w.dlg / .24 * dt) end
			if w.t > .78 then dalej(w, d < 4 and "s3worek" or "s3liczy") end
		elseif w.stan == "s3worek" then
			if w.t < .12 then obrot(w, G.cel(w, dx, dy), 1500 * dt) elseif not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 58, 3.1, .34, sila(w, 21, 27), w, function() G.dzwiek("cialo", .6, .8) local x, y = przed(w, 2) sypnij(x, y, 1.2, 9, MON, 6) end, { od = .3 }) end
			if w.t > .85 then dalej(w, "s3liczy") end
		elseif w.stan == "s3liczy" then if g:NextNumber() < dt * 5 then G.dzwiek("kasa", .2, 1.7) end if w.t > 1.35 then odpocz(w, .4, .9) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.1, .8)) - dt)
			obrot(w, G.cel(w, dx, dy), 500 * dt)
			if w.odp <= 0 and d < 5.6 then dalej(w, "s3mija") return end
			local s = w.dx * 7 % 2 < 1 and 1 or -1
			if d > 5 then w.stan = "idzie" gonKota(w, dx, dy, 6.8, dt) elseif w.odp > 0 then w.stan = "idzie" gonKota(w, -dy * s, dx * s, 3, dt) else w.stan = "stoi" end
		else return true end
	end
	-- OWL'S WELL: oślepia latarnią i zaraz dźga halabardą na dużą odległość. Z bliska tylko dźga
	function RU.s3sowa(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s3swie" then
			if w.t < .2 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 24, 7, .5, sila(w, 11, 15), w, function() G.dzwiek("g_p4blask", .8, 1.2) for i = 1, 7 do local x, y = przed(w, i, los(-20, 20)) sypnij(x, y, .4, 1, { PAL.s3okno, PAL.s3oknoj }, 3) end end, { od = .8, kolor = cOK }) end
			if w.t > .95 then dalej(w, "s3dzga") end
		elseif w.stan == "s3dzga" then
			if w.t < .2 then obrot(w, G.cel(w, dx, dy), 560 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 6.4, .6, .4, sila(w, 24, 30), w, function() G.dzwiek("ciecie2", .7, .8) local x, y = G.kier(w.rot) for i = 2, 6 do sypnij(w.x + x * i, w.y + y * i, .3, 1, { PAL.s3staj, PAP }, 3) end end, { od = .6 }) end
			if w.t > 1.35 then odpocz(w, .9, 1.6) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1)) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 340 * dt)
			if w.odp <= 0 and abs(r) < 40 and d < 7 then dalej(w, d > 3.4 and "s3swie" or "s3dzga") return end
			if d > 4.6 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) elseif d < 2.4 and w.odp > 0 then w.stan = "idzie" gonKota(w, -dx, -dy, 3, dt) else w.stan = "stoi" end
		else return true end
	end
	-- BREADWINNER: rzuca trzema gorącymi bułkami, z bliska wali bagietką dwa razy. Ranny raz siada do kanapki: trzeba mu przerwać
	function RU.s3piek(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s3rzuc" then
			obrot(w, G.cel(w, dx, dy), 420 * dt) w.nr = w.bum and w.nr or 0 w.bum = true
			if w.nr < 3 and w.t > .24 + w.nr * .5 then w.nr += 1 local X, Y = G.za(w, .35 + w.nr * .1) table.insert(poc, { typ = "s3bula", x = w.x, y = w.y, z = 2.6, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .66, kto = w }) G.dzwiek("rzut", .5, 1.2) Be.strefa(X, Y, 1.5, .68, sila(w, 16, 21), w, function(x, y) G.dzwiek("g_pop", .6, .9) sypnij(x, y, 1, 8, OKR, 5) for i = 0, 2 do local a = los(0, 6.28) table.insert(poc, { typ = "s3okrz", x = x, y = y, z = .8, X0 = x, Y0 = y, X = x + cos(a) * 1.8, Y = y + sin(a) * 1.8, t = 0, dl = .4, kto = w }) end end, cCHL) end
			if w.t > 2.1 then odpocz(w, .8, 1.5) end
		elseif w.stan == "s3pala" then
			local n = floor(w.t / .62) if w.t % .62 < .16 then obrot(w, G.cel(w, dx, dy), 700 * dt) end
			w.nr = w.bum and w.nr or 0 w.bum = true
			if n < 2 and w.nr <= n and w.t % .62 >= .16 then w.nr = n + 1 Be.stozek(w.x, w.y, w.rot, 44, 3.7, .32, sila(w, 21, 27), w, function() G.dzwiek("drewno", .7, 1.1) local x, y = przed(w, 2.4) sypnij(x, y, 1, 6, OKR, 5) end, { od = .4 }) local x, y = G.kier(w.rot) G.rusz(w, x * .7, y * .7) end
			if w.t > 1.9 then odpocz(w, .8, 1.4) end
		elseif w.stan == "s3je" then
			if not w.bum then w.bum = true w.hp0 = w.hp end if g:NextNumber() < dt * 8 then sypnij(w.x, w.y, .5, 1, OKR, 2) end
			if w.t > 1.6 then if w.hp > w.hp0 - w.mhp * .1 then w.hp = min(w.mhp, w.hp + w.mhp * .22) sypnij(w.x, w.y, .8, 10, { PAL.s3zii, PAP }, 5) G.dzwiek("mikstura", .5, 1.2) end odpocz(w, .2, .5) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .9)) - dt)
			obrot(w, G.cel(w, dx, dy), 380 * dt)
			if w.odp <= 0 and not w.jadl and w.hp < w.mhp * .5 then w.jadl = true dalej(w, "s3je") return end
			if w.odp <= 0 and d < 8.5 then dalej(w, d < 3.6 and "s3pala" or "s3rzuc") return end
			if d > 5 then w.stan = "idzie" gonKota(w, dx, dy, 5.2, dt) else w.stan = "stoi" end
		else return true end
	end
	-- KNOCK KNOCK: zamknięte odbija ciosy z przodu. Otwiera się, wciąga do środka i TRZASKA. Potem przez chwilę wisi na jednym zawiasie
	function RU.s3drzw(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s3wcia" then
			if w.t < .24 then obrot(w, G.cel(w, dx, dy), 420 * dt)
			elseif not w.bum then w.bum = true Be.ciag(w.x, w.y, 7.5, 8.5, .8, w) Be.stozek(w.x, w.y, w.rot, 62, 4.3, .92, sila(w, 31, 38), w, function() G.dzwiek("drewno", 1.2, .5) G.dzwiek("uderzenie", .8, .8) G.wstrzas(5) local x, y = przed(w, 2) sypnij(x, y, 1.8, 14, DRZ, 7) end, { od = .3 }) end
			if w.t > 1.45 then dalej(w, "s3luzne") end
		elseif w.stan == "s3luzne" then if w.t > 1.5 then G.dzwiek("g_p4klik", .8, .7) odpocz(w, .6, 1.2) end
		elseif gon then
			w.odp = max(0, (w.odp or .5) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 250 * dt)
			if w.odp <= 0 and d < 5.4 and abs(r) < 40 then dalej(w, "s3wcia") w.tar = nil return end
			if d > 2.8 then w.stan = "idzie" gonKota(w, dx, dy, 4.6, dt) else w.stan = "stoi" end
		else w.tar = nil return true end
		w.tar = (w.stan == "stoi" or w.stan == "idzie") or nil
	end
	-- MINOR PEST: mała, szybka i gryzie w kostki
	function RU.s3mysz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s3gryz" then
			if not w.bum then w.bum = true Be.strefa(w.x + dx / max(d, .1) * .7, w.y + dy / max(d, .1) * .7, 1.2, .28, sila(w, 11, 15), w, function() G.dzwiek("g_sidla", .3, 1.9) end) end
			if w.t > .6 then odpocz(w, .7, 1.3) end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt) obrot(w, G.cel(w, dx, dy), 700 * dt)
			if d < 1.5 and w.odp <= 0 then dalej(w, "s3gryz") return end
			local s = sin(w.t * 5 + w.dx) * .5 if d > 1.1 then w.stan = "idzie" gonKota(w, dx - dy * s, dy + dx * s, 7.4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- CRY WOLF: ogłasza dzwonkiem: trzy łuki dźwięku biegną w stronę kotka. Potem skacze. Wyciem budzi wszystkich dookoła
	function RU.s3wilk(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s3hear" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 420 * dt) end w.nr = w.bum and w.nr or 0 w.bum = true
			if w.nr < 3 and w.t > .42 + w.nr * .42 then w.nr += 1 if w.nr == 1 then H.napis("HEAR YE!", PAL.zloto) end Be.fala(w.x, w.y, 1, 11, 9.5, sila(w, 15, 20), w, { kolor = cZLO, rot = w.rot, luk = 38 }) G.dzwiek("g_dzwon", .6, 1.5 + w.nr * .1) local x, y = G.kier(w.rot) table.insert(poc, { typ = "s3nuta", x = w.x + x, y = w.y + y, z = 2.4, vx = x * 9, vy = y * 9, t = 0, dl = 1.05, dmg = 0, r = .01, kto = w }) end
			if w.t > 2 then odpocz(w, .7, 1.3) end
		elseif w.stan == "s3wyje" then
			if not w.bum and w.t > .5 then w.bum = true G.krag(w.x, w.y, 9, .6) for _, v in G.wrogowie do if v ~= w and (v.hp or 0) > 0 and not (v.b and v.b.boss) and (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < 90 then v.odp = 0 sypnij(v.x, v.y, .5, 5, { PAL.s3cze, PAL.zloto }, 4) end end end
			if w.t > 1.2 then odpocz(w, .2, .5) end
		elseif w.stan == "s3skok" then
			if not w.bum then w.bum = true local X, Y = G.za(w, .5) local x, y = X - w.x, Y - w.y local l = max(.1, sqrt(x * x + y * y)) local m = min(l, 7) w.sx, w.sy, w.tx, w.ty = w.x, w.y, w.x + x / l * m, w.y + y / l * m obrot(w, G.kat(x, y), 720) Be.strefa(w.tx, w.ty, 2.1, .68, sila(w, 24, 30), w, function(a, b) sypnij(a, b, 1.4, 10, PYL, 6) G.dzwiek("cialo", .8, .8) end) end
			if w.t > .26 and w.t < .68 then local e = (w.t - .26) / .42 G.rusz(w, w.sx + (w.tx - w.sx) * e - w.x, w.sy + (w.ty - w.sy) * e - w.y) w.z = sin(e * pi) * 2.4 elseif w.t >= .68 then w.z = 0 end
			if w.t > 1.5 then odpocz(w, .7, 1.3) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.1, .9)) - dt)
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.odp <= 0 and d < 9 then w.lk = (w.lk or 0) + 1 dalej(w, w.lk == 1 and "s3wyje" or d < 6.5 and w.lk % 2 == 0 and "s3skok" or "s3hear") return end
			if d > 5 then w.stan = "idzie" gonKota(w, dx, dy, 6, dt) else w.stan = "stoi" end
		else return true end
	end
	RU.s3krat = N.gniazdo
	Bo.start(N) L.kot = kot
end

-- ---------- wygląd ----------
for k, v in Bo.WYG do M.WYG[k] = v end
function L.rysuj(w, duszek, czas, r) local q = M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(M.WYG, l, duszek) H.pociski(L.POC, l, duszek, Bo.ILE) end
L.podloga, L.czysc = Bo.podloga, Bo.czysc
H.rejestr(L.POC, Bo.ILE, Bo.FR)
function L.krok(dt) H.goscie() Bo.krok(dt) end
-- iskierki z latarni i sadza z kominów
local function pyl(f) local o = R.model(f * 45, 1) o:m(0, 0, 0, 1.2, f % 2 == 0 and 1.2 or .8, .7, ({ PAL.s3okno, PAL.s3len, PAL.s3oknoj, PAL.s3fio })[f % 4 + 1]) return R.duszek(o, { prog = .4, hatch = false, cien = false }) end
L.pyl = pyl
function L.duszki(dodaj, duszek, czas) H.pylki(dodaj, duszek, czas, L.kot, "s3pylek", pyl, 4, { co = 8, rzad = 3, v = .16, wx = 1.2, wy = 1.2 }) Bo.duszki(dodaj, duszek, czas) end

-- ---------- mapa ----------
-- kocie łby: kamienie w wachlarze, co jakiś czas jaśniejszy albo fioletowy
local function bruk(x, y) local n = floor(x + 1.6 * sin(y * .55) + 200) * 3 + floor(y + 200) * 5 return n % 7 < 2 and "s3brukj" or n % 11 < 2 and "s3brukf" or "s3bruk" end
L.bruk = bruk
L.LOSUJ = { gr = { r = 4, t = 4, o = 3, s = 3, e = 3, f = 4, g = 3, w = 3, b = 4, y = 3, c = 3 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 0 }
L.KRAJ = {
	rozstaw = 4.4, prog = 5.6,
	zie = function(x, y, q)
		if q.r then
			-- rynek: pierścienie bruku, osiem promieni z jasnych płyt, w środku tarcza
			local r = q.r local a = (math.atan2(q.dy, q.dx) / (2 * pi) * 8 + 24) % 1
			if r < 2.6 then return "s3plytj", 1 end
			if r > 17 and r < 18.4 or r > 10 and r < 11 then return "s3plyt", 1 end
			if r < 17 and (a < .5 / max(r, 1) * 1.3 or a > 1 - .5 / max(r, 1) * 1.3) then return "s3plyt", 1 end
			return floor(r / 1.5) % 2 == 0 and "s3bruk" or r < 10 and "s3brukj" or "s3brukf", 1
		end
		if q.sz < 1 then return (floor(x) + floor(y)) % 2 == 0 and "s3plyt" or "s3plytj", 1 end
		if q.sz < 1.9 then return "s3brukc", 1 end -- rynsztok
		if q.rd then if q.rd < 2.4 then return "s3plytj", 1 end if q.rd > 5 and q.rd < 6.2 then return "s3plyt", 1 end end
		return bruk(x, y), 1
	end,
	spod = function() return "s3brukc" end,
	woda = { "s3woda", "s3woda", "s3wodaj" }, brzeg = { "kepa", .3, "kamyki", .2 }, naWodzie = { { "lilia", .08 } },
	sciany = { { "kram", 14, 9 }, { "latarnia", 22, 8 }, { "beczka", 16, 6 }, { "skrzynki", 14, 8 }, { "wozek", 9, 12 }, { "slup", 7, 14 }, { "drewno", 7, 13 }, { "pranie", 7, 14 }, { "doniczka", 26, 4 } },
	luz = { { "kamyki", 60, 2 }, { "kepa", 70, 1.6 }, { "lisc", 50, 2.2 }, { "kaluza", 26, 3.4 }, { "siano", 24, 3 }, { "papier", 18, 4 }, { "piorka", 20, 3.4 } },
	jezioro = { "fontanna" },
	arena = { tyl = { "ratusz", "dom" }, mur = { { "kram", 5 }, { "latarnia", 6 }, { "wozek", 2 }, { "skrzynki", 3 }, { "drewno", 3 }, { "pniak", 2 } }, luz = { { "kamyki", 14 }, { "siano", 8 }, { "lisc", 10 } } },
	duza = { tyl = { "ratusz" }, mur = { { "kram", 4 }, { "latarnia", 3 }, { "beczka", 3 } }, luz = { { "siano", 12 } } },
	tematy = {
		{ mur = { { "kram", 6 }, { "skrzynki", 3 }, { "latarnia", 2 } }, luz = { { "siano", 14 }, { "papier", 5 } } }, -- targ
		{ tyl = { "dom" }, mur = { { "fontanna", 1 }, { "latarnia", 3 }, { "doniczka", 6 } }, luz = { { "piorka", 10 }, { "lisc", 8 } } }, -- plac z krukiem
		{ mur = { { "drewno", 5 }, { "pniak", 2 }, { "wozek", 2 } }, luz = { { "lisc", 12 }, { "kamyki", 6 } } }, -- skład drewna
		{ mur = { { "pranie", 4 }, { "studnia", 1 }, { "beczka", 3 } }, luz = { { "kaluza", 8 }, { "kepa", 12 } } }, -- podwórko praczek
		{ tyl = { "ratusz" }, mur = { { "slup", 2 }, { "latarnia", 4 } }, luz = { { "papier", 14 } } },
		{ tyl = { "baszta" }, mur = { { "skrzynki", 4 }, { "beczka", 5 } }, luz = { { "siano", 10 } } }, -- strażnica
		{ mur = { { "studnia", 1 }, { "kram", 3 }, { "wozek", 2 }, { "doniczka", 4 } }, luz = { { "kaluza", 6 }, { "kepa", 10 } } },
	},
}

-- ---------- teren za ścianami: dachy miasta aż po horyzont ----------
local Kr_
local function dom(a, b)
	Kr_ = Kr_ or require(script.Parent.Krance)
	local u = floor(a / 7) local p = b + floor(Kr_.los(u, 3, 14) * 6) local v = floor(p / 8)
	return u, v, a - u * 7, p - v * 8
end
L.TEREN = {
	mrok = PAL.s3mrok, zasieg = 31, moc = .6, lip = 5, prog = 1, gleb = 9, drzewa = { "sre3" }, drz = "drzewo",
	grunt = {
		{ b = { PAL.s3bruk, PAL.s3brukc, PAL.s3brukj }, g = function(fx, fy, w, px, py) return (px * 7 + py * 5) % 13 < 3 and 3 or (px * 3 + py * 7) % 7 < 2 and 2 or 1 end },
		{ b = { PAL.s3dach, PAL.s3dachc, PAL.s3dachj }, g = function(fx, fy, w, px, py) return fy * 4 % 1 < .22 and 2 or (floor(fx * 3) + floor(fy * 4)) % 5 == 0 and 3 or 1 end },
		{ b = { PAL.s3dacr, PAL.s3dacrc, PAL.s3dacrj }, g = function(fx, fy, w, px, py) return fy * 4 % 1 < .22 and 2 or (floor(fx * 3) + floor(fy * 4)) % 5 == 0 and 3 or 1 end },
		{ b = { PAL.s3dact, PAL.s3dactc, PAL.s3dactj }, g = function(fx, fy, w, px, py) return fy * 4 % 1 < .22 and 2 or (floor(fx * 3) + floor(fy * 4)) % 5 == 0 and 3 or 1 end },
		{ b = { PAL.s3zie, PAL.s3ziec, PAL.s3ziej }, g = function(fx, fy, w, px, py) return (px * 3 + py * 7) % 5 < 2 and 2 or (px * 5 + py * 11) % 19 < 2 and 3 or 1 end },
	},
	s = { { PAL.s3bel, 3 }, { PAL.s3tynk, 11 }, { PAL.s3bel, 3 }, { PAL.s3tynkc, 12 }, { PAL.s3kamc, 40 } },
	-- dach rośnie schodkami do kalenicy, między domami uliczki, gdzieniegdzie ogródek
	h = function(a, b, d)
		local u, v, x, y = dom(a, b)
		if x == 0 or y == 0 then return 0, 1 end
		local k = Kr_.los(u, v, 5) if k < .16 then return .3, 5 end
		local o = Kr_.los(u, v, 6) > .5 and abs(x - 3.5) - .5 or abs(y - 4) - .5
		return 2 + floor(Kr_.los(u, v, 4) * 3) + (3 - max(0, floor(o + .5))) * .7, 2 + floor(k * 97) % 3
	end,
	r = function(a, b, d, z, gr, cap, ile) return nil end,
}
for k, v in Z.sre3 do L[k] = v end
L.GLOSY = require(script.Parent.Sre3g)
return L
