--!native
--!optimize 2
-- Średniowiecze 2: BLACKBRIAR ABBEY, trzeci poziom i cała kraina. Opactwo w czarnych jeżynach: krużganki, witraże, cmentarz, ogród ziołowy i skryptorium. Tu są liczby i zachowania potworów, mapa i teren za ścianami.
-- Wygląd: Sre2m.luau, koty z zadaniami: Sre2z.luau, DUKE GLASSWHISKER: Sre2b.luau, głosy: Sre2g.luau, wspólne narzędzia: Sre1n.luau, rzeczy na mapie: narzedzia/las/mapa_sre2.py.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = require(script.Parent.Sre2m)
local Z = require(script.Parent.Sre2z)
local Bo = require(script.Parent.Sre2b)
local L = { RU = Bo.RU, POC = Bo.POC, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC }
L.BOSS, L.WEJ = Bo.BOSS, Bo.WEJ
L.RADA = Bo.RADA
L.N, L.MO, L.MAPA, L.WAGA = "BLACKBRIAR ABBEY", 5.8, "s2pod", { 3.9, 2.6 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local g = Random.new()

-- ---------- lista (opis pól w Bestie.luau) ----------
L.T = {
	s2knot = { n = "LITTLE WICK", hp = 122, exp = 66, zl = { 18, 31 }, r = .68, wys = 2.3, pas = 3.2, prog = 7, hoj = 1, od = 20, go = 38, re = .2, glos = { "pisk", .5, 1.5 }, odr = .8, zyw = 10, kol = { PAL.s2wosk, PAL.s2plom, PAL.s2braz, PAL.s2pergc } },
	s2kret = { n = "OLD MUMBLE", hp = 285, exp = 115, zl = { 30, 47 }, r = .9, wys = 2.9, pas = 3.8, prog = 9, hoj = 2, od = 22, go = 40, re = .3, glos = { "g_borsuk", .7, .7 }, odr = .4, zyw = 10, kol = { PAL.s2hab, PAL.s2jezc, PAL.s2rozj, PAL.s2braz } },
	s2ksieg = { n = "BAD BOOK", hp = 205, exp = 104, zl = { 26, 41 }, r = .85, wys = 2.6, pas = 3.7, prog = 9, hoj = 2, od = 22, go = 42, re = .3, glos = { "papier", .8, .8 }, odr = .6, lata = true, kol = { PAL.s2dyw, PAL.s2perg, PAL.s2wosk, PAL.zloto } },
	s2gar = { n = "GUTTERMOUTH", hp = 440, exp = 140, zl = { 37, 58 }, r = 1.3, wys = 3.3, pas = 4.8, prog = 11, hoj = 2, od = 20, go = 38, re = .3, glos = { "g_kamien", .9, .8 }, odr = .1, dud = true, kol = { PAL.s2mur, PAL.s2murj, PAL.s2murc, PAL.s2cisj } },
	s2kleks = { n = "BLOT", hp = 66, exp = 28, zl = { 9, 15 }, r = .55, wys = 1.6, pas = 2.6, prog = 5, hoj = 1, od = 22, go = 40, re = .2, glos = { "g_babelki", .5, 1.6 }, odr = 1, kol = { PAL.s2atr, PAL.s2atrj, PAL.s2atr, PAL.papier } },
	s2kalam = { n = "SPILLED INKWELL", hp = 680, exp = 200, zl = { 58, 90 }, r = 1.35, wys = 3, pas = 4.4, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "s2kleks", kon = "INKWELL CORKED", kol = { PAL.s2atr, PAL.s2dach, PAL.s2braz, PAL.s2atrj } },
	s2szyba = { n = "PANE IN THE TAIL", hp = 275, exp = 120, zl = { 31, 48 }, r = .85, wys = 2.9, pas = 4, prog = 10, hoj = 2, od = 22, go = 40, re = .3, glos = { "g_p4szklo", .7, 1.3 }, odr = .4, panc = 12, kol = { PAL.s2szcz, PAL.s2szni, PAL.s2szzl, PAL.s2szzi } },
}
for k, v in Bo.T do L.T[k] = v end
L.KTO = {
	r = "s2knot s2knot s2knot", t = "s2knot s2knot s2knot s2knot", o = "s2kret s2kret", s = "s2ksieg s2ksieg", e = "s2gar", f = "s2kret s2ksieg", g = "s2gar s2knot s2knot", p = "s2szyba s2szyba", b = "s2szyba s2knot s2knot", u = "s2szyba s2kret", c = "s2ksieg s2knot s2knot", N = "s2kalam",
}
for k, f in M.POC do L.POC[k] = f end
L.STANY = { "s2dmuch", "s2zgasl", "s2kreci", "s2rzuca", "s2nurk", "s2kartk", "s2zam", "s2leje", "s2spada", "s2chlap", "s2zbiera", "s2blysk" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end

-- ---------- zachowania ----------
function L.start(N)
	local G, kot, Be, poc, RU = N.G, N.kot, N.Be, N.poc, L.RU
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local u32 = function(k) return R.u32(R.hx(k)) end
	local cWOS, cDYM, cATR, cCZ, cNI, cZL, cWOD = u32(PAL.s2pergc), u32(PAL.s2szfi), u32(PAL.s2atrj), u32(PAL.s2szcz), u32(PAL.s2szni), u32(PAL.s2szzl), u32(PAL.s2dachj)
	local OGN, KAM, KAR, ATR, SZK = { PAL.s2plom, PAL.s2szcz, PAL.s2wosk }, { PAL.s2mur, PAL.s2murj, PAL.s2murc }, { PAL.s2perg, PAL.s2wosk, PAL.s2pergc }, { PAL.s2atr, PAL.s2atrj, PAL.s2atr }, { PAL.s2szcz, PAL.s2szni, PAL.s2szzl, PAL.s2szzi }
	local function przed(w, r, bok) local x, y = G.kier(w.rot + (bok or 0)) return w.x + x * r, w.y + y * r end
	local function dalej(w, s) w.bum = nil nowyStan(w, s) end
	local function odpocz(w, a, b) w.bum = nil nowyStan(w, "stoi") w.odp = los(a, b) end

	-- LITTLE WICK: bierze wdech i zieje własnym płomieniem albo pluje woskiem, w którym łapy się lepią. Czasem dmuchnie za mocno i sama się zgasi
	function RU.s2knot(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s2dmuch" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif not w.bum then w.bum = true
				if w.wos then local X, Y = G.za(w, .5) table.insert(poc, { typ = "s2wosk_", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = -.2, dl = .5, kto = w }) Be.strefa(X, Y, 1.35, .72, sila(w, 13, 17), w, function(x, y) Be.kaluza(x, y, 1.3, 2.6, { ef = "lep", kolor = cWOS }) G.dzwiek("g_slina", .5, 1.3) end)
				else Be.stozek(w.x, w.y, w.rot, 32, 3.8, .24, sila(w, 16, 21), w, function() G.dzwiek("ogien", .5, 1.6) for i = 1, 7 do local x, y = przed(w, .8 + i * .4, los(-22, 22)) sypnij(x, y, .3, 1, OGN, 4) end end, { od = .4, ef = "ogien" }) end
			end
			if w.t > .95 then if not w.wos and g:NextNumber() < .5 then dalej(w, "s2zgasl") G.dzwiek("g_syk", .4, 1.6) else odpocz(w, .5, 1) end end
		elseif w.stan == "s2zgasl" then if w.t > 1.6 then G.dzwiek("ogien", .3, 2) sypnij(w.x, w.y, .4, 5, OGN, 3) odpocz(w, .3, .7) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.1, .7)) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.odp <= 0 and abs(r) < 50 and (d < 3.2 or d < 7 and d > 4.4 and g:NextNumber() < dt * 1.6) then dalej(w, "s2dmuch") w.wos = d > 3.4 return end
			if d > 2.4 then w.stan = "idzie" gonKota(w, dx, dy, w.odp > 0 and d < 5 and 2.4 or 6.2, dt) else w.stan = "stoi" end
		else return true end
	end
	-- OLD MUMBLE: kręci garnkiem dymiących ziół na łańcuchu i idzie na kotka, a gdy ten ucieka, rzuca nią przed siebie. Zostaje gęsty dym
	local function dym(w, x, y, ro, dl) Be.kaluza(x, y, ro, dl, { dmg = sila(w, 4, 6), kolor = cDYM }) for i = 0, 2 do local a = i * 2.1 + los(0, 1) table.insert(poc, { typ = "s2dymek", x = x + cos(a) * ro * .55, y = y + sin(a) * ro * .55, z = .1, t = 0, dl = dl - .2, stoi = true, dmg = 0, r = .01, kto = w, fr = function(p) return floor(p.t * 5 + i) % 4 end }) end end
	function RU.s2kret(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s2kreci" then
			w.nr = w.bum and w.nr or 0 w.bum = true
			if w.t > .35 and d > 1.4 then local v = max(d, .1) G.rusz(w, dx / v * 3.8 * dt, dy / v * 3.8 * dt) end
			if w.nr < 3 and w.t > .05 + w.nr * .56 then w.nr += 1 Be.strefa(w.x + dx / max(.1, d) * (w.nr > 1 and 1.2 or 0), w.y + dy / max(.1, d) * (w.nr > 1 and 1.2 or 0), 2.7, .5, sila(w, 18, 23), w, function() G.dzwiek("rzut", .7, .8) sypnij(w.x, w.y, 2.2, 6, KAM, 3) end) end
			if w.t > 1.95 then dym(w, w.x, w.y, 1.7, 2.6) G.dzwiek("g_p4para", .5, .8) odpocz(w, 1, 1.7) end
		elseif w.stan == "s2rzuca" then
			if w.t < .16 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif not w.bum then w.bum = true local a = w.rot Be.pas(w.x, w.y, a, 7.4, .85, .44, sila(w, 22, 28), w, function() local x, y = G.kier(a) G.dzwiek("g_p4brzdek", .8, .7) G.dzwiek("uderzenie", .5, 1.3) dym(w, w.x + x * 6, w.y + y * 6, 2, 3.2) end, { od = .8 }) end
			if w.t > 1.4 then odpocz(w, 1, 1.8) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .9)) - dt)
			obrot(w, G.cel(w, dx, dy), 340 * dt)
			if w.odp <= 0 and d < 7.6 then dalej(w, d < 3.6 and "s2kreci" or "s2rzuca") return end
			if d > 3 then w.stan = "idzie" gonKota(w, dx, dy, 4.8, dt) else w.stan = "stoi" end
		else return true end
	end
	-- BAD BOOK: krąży w powietrzu i strzela wyrwanymi stronami. Potem rozdziawia okładki i spada na kotka: KŁAP. Zatrzaśnięta nie umie się otworzyć
	function RU.s2ksieg(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s2nurk" then
			if w.t < .24 then obrot(w, G.cel(w, dx, dy), 520 * dt) elseif not w.bum then w.bum = true w.sx, w.sy = G.kier(w.rot) Be.pas(w.x, w.y, w.rot, 6.6, .95, .46, sila(w, 24, 30), w, function() G.dzwiek("g_p4klik", 1, .5) G.dzwiek("drewno", .9, .7) G.wstrzas(3) sypnij(w.x, w.y, 1, 9, KAR, 6) end, { od = .3 }) G.dzwiek("g_skrzydelka", .8, .9) end
			if w.t > .5 and w.t < .74 then G.rusz(w, (w.sx or 0) * 25 * dt, (w.sy or 0) * 25 * dt) end
			if w.t > 1.02 then dalej(w, "s2zam") end
		elseif w.stan == "s2zam" then if g:NextNumber() < dt * 7 then sypnij(w.x, w.y, .5, 1, KAR, 3) end if w.t > 1.7 then G.dzwiek("g_pop", .7, 1.2) odpocz(w, .7, 1.3) end
		elseif w.stan == "s2kartk" then
			obrot(w, G.cel(w, dx, dy), 300 * dt) w.nr = w.bum and w.nr or 0 w.bum = true
			if w.nr < 3 and w.t > .3 + w.nr * .24 then local x, y = G.kier(w.rot + (w.nr - 1) * 15) w.nr += 1 table.insert(poc, { typ = "s2strona", x = w.x + x, y = w.y + y, z = 1.6, vx = x * 11, vy = y * 11, t = 0, dl = 1.3, dmg = sila(w, 11, 15), kto = w, r = .75 }) G.dzwiek("papier", .7, 1.3) end
			if w.t > 1.2 then odpocz(w, .5, 1) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1)) - dt)
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.odp <= 0 and d < 8 then w.lk = (w.lk or 0) + 1 dalej(w, w.lk % 3 == 1 and d > 3 and "s2kartk" or "s2nurk") return end
			local s = w.dx * 3 % 2 < 1 and 1 or -1
			if d > 7 then w.stan = "idzie" gonKota(w, dx, dy, 6.4, dt) elseif d < 4 then w.stan = "idzie" gonKota(w, -dx - dy * s, -dy + dx * s, 5.4, dt) else w.stan = "idzie" gonKota(w, -dy * s, dx * s, 4, dt) end
		else return true end
	end
	-- GUTTERMOUTH: siedzi jak posąg i nic go nie rusza, dopóki nie zacznie pluć rynnową wodą albo nie spadnie kotkowi na głowę. Po skoku długo się zbiera
	function RU.s2gar(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s2leje" then
			local n = floor(w.t / .85) local e = w.t - n * .85 w.nr = w.bum and w.nr or 0 w.bum = true
			if n < 3 then
				if e < .12 then obrot(w, G.cel(w, dx, dy), 700 * dt) end
				if w.nr <= n and e >= .12 then w.nr = n + 1 local a = w.rot Be.pas(w.x, w.y, a, 9.5, .8, .4, sila(w, 18, 23), w, function() G.dzwiek("g_plusk", .8, 1.2) for i = 1, 8 do local x, y = G.kier(a) sypnij(w.x + x * i * 1.1, w.y + y * i * 1.1, .4, 1, { PAL.s2dachj, PAP, PAL.s2dach }, 3) end end, { od = 1.4, kolor = cWOD }) end
			elseif w.t > 3.1 then odpocz(w, 1, 1.6) w.sied = 1.6 end
		elseif w.stan == "s2spada" then
			if not w.bum then w.bum = true local X, Y = G.za(w, .8) local x, y = X - w.x, Y - w.y local l = max(.1, sqrt(x * x + y * y)) local m = min(l, 7.5) w.sx, w.sy, w.tx, w.ty = w.x, w.y, w.x + x / l * m, w.y + y / l * m Be.strefa(w.tx, w.ty, 2.8, .86, sila(w, 28, 35), w, function(a, b) sypnij(a, b, 1.8, 16, KAM, 7) G.wstrzas(5) G.dzwiek("g_kamien", 1, .6) G.dzwiek("uderzenie", .8, .7) end) end
			if w.t > .3 and w.t < .86 then local e = (w.t - .3) / .56 G.rusz(w, w.sx + (w.tx - w.sx) * e - w.x, w.sy + (w.ty - w.sy) * e - w.y) w.z = sin(e * pi) * 3.8 elseif w.t >= .86 then w.z = 0 end
			if w.t > 2 then odpocz(w, .3, .8) w.sied = 0 end
		elseif gon then
			w.odp = max(0, (w.odp or .6) - dt) w.sied = max(0, (w.sied or 0) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 240 * dt)
			if w.odp <= 0 and d < 9 and abs(r) < 60 then dalej(w, d > 4.5 and g:NextNumber() < .6 and "s2leje" or "s2spada") return end
			if d > 3.4 and w.sied <= 0 then w.stan = "idzie" gonKota(w, dx, dy, 3.8, dt) else w.stan = "stoi" end
		else w.tar = nil return true end
		w.tar = w.stan == "stoi" or nil
	end
	-- BLOT: skacze i rozbryzguje się, zostawia lepką plamę
	function RU.s2kleks(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s2chlap" then
			if not w.bum then w.bum = true Be.strefa(w.x, w.y, 1.5, .3, sila(w, 10, 14), w, function(x, y) G.dzwiek("g_plusk", .5, 1.7) sypnij(x, y, 1, 7, ATR, 4) Be.kaluza(x, y, 1.2, 2, { ef = "lep", kolor = cATR }) end) end
			if w.t > .8 then odpocz(w, .7, 1.3) end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt)
			obrot(w, G.cel(w, dx, dy), 600 * dt)
			if d < 1.5 and w.odp <= 0 then dalej(w, "s2chlap") return end
			if d > 1.1 then w.stan = "idzie" gonKota(w, dx, dy, w.faza % 8 < 4 and 9.5 or 1, dt) else w.stan = "stoi" end
		else return true end
	end
	-- PANE IN THE TAIL: puszcza biały promień, który na końcu rozpada się na trzy kolory: trzeba stanąć między nimi
	function RU.s2szyba(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s2zbiera" then
			if w.t < .35 then obrot(w, G.cel(w, dx, dy), 360 * dt) elseif not w.bum then
				w.bum = true local l = min(5.5, max(2.5, d - 2)) w.dlg = l local x, y = G.kier(w.rot) local X, Y = w.x + x * l, w.y + y * l
				Be.pas(w.x, w.y, w.rot, l, .5, .6, sila(w, 20, 25), w, nil, { od = .6 })
				for i = -1, 1 do Be.pas(X, Y, w.rot + i * 32, 7.5, .6, .72, sila(w, 20, 25), w, i == 0 and function() G.dzwiek("g_p4blask", .9, 1.3) for k = -1, 1 do local u, v = G.kier(w.rot + k * 32) for j = 1, 6 do sypnij(X + u * j * 1.2, Y + v * j * 1.2, .3, 1, { SZK[k + 2] }, 4) end end end or nil, { kolor = ({ cCZ, cNI, cZL })[i + 2] }) end
				G.dzwiek("g_p4blask", .5, .8)
			end
			if w.t > .95 then dalej(w, "s2blysk") end
		elseif w.stan == "s2blysk" then if w.t > .9 then odpocz(w, .9, 1.6) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1.1)) - dt)
			obrot(w, G.cel(w, dx, dy), 340 * dt)
			if w.odp <= 0 and d < 10 and d > 1.6 then dalej(w, "s2zbiera") return end
			local s = w.dy * 5 % 2 < 1 and 1 or -1
			if d > 8 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) elseif d < 4.5 then w.stan = "idzie" gonKota(w, -dx + dy * s * .6, -dy - dx * s * .6, 5.2, dt) else w.stan = "idzie" gonKota(w, dy * s, -dx * s, 3, dt) end
		else return true end
	end
	RU.s2kalam = N.gniazdo
	Bo.start(N) L.kot = kot
end

-- ---------- wygląd ----------
for k, v in Bo.WYG do M.WYG[k] = v end
function L.rysuj(w, duszek, czas, r) local q = M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(M.WYG, l, duszek) H.pociski(L.POC, l, duszek, Bo.ILE) end
L.podloga, L.czysc = Bo.podloga, Bo.czysc
H.rejestr(L.POC, Bo.ILE, Bo.FR)
function L.krok(dt) H.goscie() Bo.krok(dt) end
-- świetliste pyłki i czarne płatki w powietrzu
local function pyl(f) local o = R.model(f * 45, 1) o:m(0, 0, 0, 1.2, f % 2 == 0 and 1.2 or .7, .6, ({ PAL.s2plom, PAL.s2wosk, PAL.s2roz, PAL.s2szfi })[f % 4 + 1]) return R.duszek(o, { prog = .4, hatch = false, cien = false }) end
L.pyl = pyl
function L.duszki(dodaj, duszek, czas) H.pylki(dodaj, duszek, czas, L.kot, "s2pylek", pyl, 4, { co = 8, rzad = 3, v = .14, opada = true, wx = 1.4, wy = 1.4 }) Bo.duszki(dodaj, duszek, czas) end

-- ---------- mapa ----------
-- kamienne płyty krużganka: szachownica co dwa klocki; dywan wzdłuż środka komnaty
local function plyty(x, y, k) k = k or 2 return (floor(x / k + 200) + floor(y / k + 200)) % 2 == 0 and "s2pod" or "s2podj" end
L.plyty = plyty
-- ciemny trawnik z plamami
local function trawnik(x, y) return sin(x * .45 + 1.4 * sin(y * .21)) + sin(y * .38 + 1.2 * sin(x * .17)) > .2 and "s2trawa" or "s2trawac" end
L.trawnik = trawnik
L.LOSUJ = { gr = { r = 4, t = 3, o = 3, s = 3, e = 3, f = 4, g = 3, p = 3, b = 4, u = 4, c = 3 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 0 }
L.KRAJ = {
	rozstaw = 5, prog = 6.6,
	zie = function(x, y, q)
		if q.r then
			-- światło wielkiej rozety na posadzce: płatki czerwone i niebieskie w kamiennych ramach
			local r = q.r local a = (math.atan2(q.dy, q.dx) / (2 * pi) * 12 + 24) % 1 local n = floor(math.atan2(q.dy, q.dx) / (2 * pi) * 12 + 24) % 2
			if r > 18.6 then return plyty(x, y), 1 end
			if r > 17.4 or r > 10.4 and r < 11.4 or r > 4 and r < 5 then return "s2podj", 1 end
			if r < 4 then return r < 1.8 and "s2rozz" or "s2rozc", 1 end
			if abs(a - .5) > .5 - .8 / r then return "s2podj", 1 end
			if r < 10.4 then return n == 0 and "s2rozn" or "s2rozc", 1 end
			local e = (r - 14.4) / 3 local h = (a - .5) * 2.1 if e * e + h * h < .55 then return n == 0 and "s2rozz" or "s2rozn", 1 end
			return "s2pod", 1
		end
		if q.sz < 1.1 then return "s2dyw", 1 end
		if q.sz < 2.3 then return plyty(x, y, 1), 1 end
		-- wirydarz: trawnik z kamienną ścieżką dookoła środka
		if q.rd then if q.rd < 2.6 or q.rd > 6.4 and q.rd < 8.4 then return plyty(x, y, 1), 1 end if q.rd < 6.4 then return trawnik(x, y), 0 end end
		return plyty(x, y), 1
	end,
	spod = function(x, y, q) return q.s and q.s > .3 and "s2trawac" or "s2pod" end,
	woda = { "s2atr", "s2atr", "s2atrj" }, brzeg = { "lisc", .3, "kamyki", .2 }, naWodzie = { { "lilia", .06 } },
	sciany = { { "arkada", 9, 14 }, { "kolumna", 14, 8 }, { "swiecznik", 14, 10 }, { "posag", 7, 15 }, { "witraz", 8, 14 }, { "lawka", 8, 10 }, { "jezyny", 14, 7 }, { "swiece", 14, 8 } },
	luz = { { "lisc", 90, 1.8 }, { "swieczka", 50, 2.6 }, { "kamyki", 46, 2.4 }, { "dzwoneczki", 30, 2.4 }, { "kepa", 40, 2 } },
	jezioro = { "studnia" },
	arena = { tyl = { "rozeta", "organy" }, mur = { { "kolumna", 5 }, { "swiecznik", 5 }, { "witraz", 3 }, { "posag", 2 } }, luz = { { "swieczka", 14 }, { "lisc", 12 } } },
	duza = { tyl = { "organy" }, mur = { { "kolumna", 4 }, { "swiecznik", 3 }, { "lawka", 2 } }, luz = { { "swieczka", 12 } } },
	tematy = {
		{ mur = { { "studnia", 1 }, { "arkada", 2 }, { "lawka", 2 } }, luz = { { "kepa", 12 }, { "lisc", 12 } } }, -- wirydarz ze studnią
		{ tyl = { "organy" }, mur = { { "lawka", 4 }, { "swiecznik", 2 } }, luz = { { "kartki", 8 }, { "swieczka", 8 } } }, -- sala organowa
		{ mur = { { "grzadka", 5 }, { "posag", 1 }, { "studnia", 1 } }, luz = { { "dzwoneczki", 14 }, { "grzyb", 6 } } }, -- ogród ziołowy
		{ tyl = { "rozeta" }, mur = { { "kolumna", 4 }, { "swiece", 3 } }, luz = { { "swieczka", 12 } } },
		{ mur = { { "witraz", 4 }, { "kolumna", 3 } }, luz = { { "swieczka", 8 }, { "lisc", 8 } } }, -- pracownia witraży
		{ mur = { { "nagrob", 4 }, { "grobowiec", 1 }, { "jezyny", 4 } }, luz = { { "lisc", 16 }, { "dzwoneczki", 6 } } }, -- krypta
		{ mur = { { "regal", 2 }, { "pulpit", 3 }, { "ksiazki", 2 } }, luz = { { "kartki", 16 }, { "pioro", 6 } } }, -- czytelnia
		{ tyl = { "dzwonnica" }, mur = { { "dzwonek", 1 }, { "arkada", 2 }, { "jezyny", 3 } }, luz = { { "lisc", 14 } } },
	},
}

-- ---------- teren za ścianami: dalsze dziedzińce, zagony ziół i zdziczały cmentarz ----------
local Kr_
local function pole(a, b)
	Kr_ = Kr_ or require(script.Parent.Krance)
	local u = floor(a / 12) local p = b + floor(Kr_.los(u, 6, 14) * 8) local v = floor(p / 11)
	return u, v, a - u * 12, p - v * 11
end
L.TEREN = {
	mrok = PAL.s2mrok, zasieg = 31, moc = .6, lip = 5, prog = 1, gleb = 9, drzewa = { "sre2" }, drz = "drzewo",
	grunt = {
		{ b = { PAL.s2trawa, PAL.s2trawac, PAL.s2trawaj }, g = function(fx, fy, w, px, py) return (px * 7 + py * 5) % 13 < 2 and 3 or (px * 3 + py * 7) % 7 < 3 and 2 or 1 end },
		{ b = { PAL.s2pod, PAL.s2podc, PAL.s2podj }, g = function(fx, fy) return (fx * 2 % 1 < .12 or fy * 2 % 1 < .12) and 2 or (floor(fx * 2) + floor(fy * 2)) % 2 == 0 and 3 or 1 end },
		{ b = { PAL.s2habc, PAL.s2cisj, PAL.s2roz }, g = function(fx, fy, w, px, py) return fx % .5 < .2 and ((px * 5 + py * 3) % 11 < 4 and 3 or 2) or 1 end },
		{ b = { PAL.s2cis, PAL.s2cisc, PAL.s2jezj }, g = function(fx, fy, w, px, py) return (px * 3 + py * 7) % 5 < 2 and 2 or (px * 5 + py * 11) % 23 < 2 and 3 or 1 end },
		{ b = { PAL.s2dach, PAL.s2dachc, PAL.s2dachj }, g = function(fx, fy) return fy * 3 % 1 < .25 and 2 or (floor(fx * 3) + floor(fy * 3)) % 3 == 0 and 3 or 1 end },
	},
	s = { { PAL.s2murj, 2 }, { PAL.s2mur, 12 }, { PAL.s2murc, 40 } },
	h = function(a, b, d)
		local u, v, x, y = pole(a, b)
		if (x == 0 or y == 0) and d > 1 then return .2, 2 end
		if (x == 1 or y == 1) and d > 1 and Kr_.los(u, v, 6) > .5 then return 1.3, 4 end
		local k = floor(Kr_.los(u, v, 5) * 6) + 1
		return k == 5 and x > 3 and x < 9 and y > 3 and y < 8 and 3.4 or floor(Kr_.los(u, v, 4) * 3) * .5, ({ 1, 1, 3, 3, x > 3 and x < 9 and y > 3 and y < 8 and 5 or 1, 4 })[k]
	end,
	r = function(a, b, d, z, gr, cap, ile)
		if gr ~= 1 and gr ~= 4 or cap < 8 or z > 2 then return nil end
		local u, v = pole(a, b) if Kr_.los(a, b, 21) > (Kr_.los(u, v, 7) > .5 and .2 or .05) then return nil end
		return floor(Kr_.los(a, b, 22) * ile) + 1, floor((Kr_.los(a, b, 23) - .5) * 20), floor((Kr_.los(a, b, 24) - .5) * 10)
	end,
}

for k, v in Z.sre2 do L[k] = v end
L.GLOSY = require(script.Parent.Sre2g)
return L
