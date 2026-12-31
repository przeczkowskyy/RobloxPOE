--!native
--!optimize 2
-- Kraina leśna 2: SOGGYPAW SWAMP, bagno. Kijanki z nogami, komary, ropuchy z długim językiem, trzcinowe żmije, kłody, które są krokodylami, i błotni osiłkowie. Na wyspie śpi OLD MOSSBACK.
-- Wygląd potworów: Las2b, żółw: Las2c (wygląd) i Las2d (walka), rzeczy na planszy: Las2e. Tu są zachowania potworów i wszystko, co kraina oddaje grze (opis pól: Las.luau).
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local W = require(script.Parent.Las2b)
local Bo = require(script.Parent.Las2d)
local E = require(script.Parent.Las2e)
local L = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local g = Random.new()
L.N, L.MO, L.MAPA = "SOGGYPAW SWAMP", 3, "l2trawa"
L.KTO = { r = "l2kijanka l2kijanka l2kijanka l2kijanka", s = "l2komar l2komar l2komar", o = "l2zaba l2zaba", p = "l2waz l2waz", g = "l2kloda", b = "l2mul l2kijanka l2kijanka", e = "l2zaba l2komar l2komar", f = "l2waz l2kloda", N = "l2skrzek" }
L.BOSS, L.WEJ = "l2zolw", "THAT WAS NOT AN ISLAND"
L.RADA = "That worm is his tongue. Bite his flank instead! Run out before the mud ring closes."
L.SCENKI, L.SMIERC = { l2zolw = Bo.SCENA }, { l2zolw = Bo.PADA }

-- ---------- lista ----------
local BLOTO = { PAL.l2bloto, PAL.l2blotoc, PAL.l2kora }
local JADK = { PAL.l2sluz, PAL.szlamj, PAL.szlam }
L.T = {
	l2kijanka = { n = "LEGGY TADPOLE", hp = 58, exp = 22, zl = { 5, 9 }, r = .65, wys = 1.4, pas = 2.1, prog = 6, hoj = 1, od = 18, go = 34, re = .15, glos = { "pisk", .5, 1.7 }, kol = { PAL.niebc, PAL.niebj, PAL.blysk } },
	l2komar = { n = "SWORD MOSQUITO", hp = 76, exp = 30, zl = { 6, 11 }, r = .65, wys = 2.6, pas = 3.6, prog = 6, hoj = 1, od = 22, go = 42, re = .25, glos = { "osc", .5, 1.9 }, odr = .8, kol = { PAL.mrokc, PAL.stalj, PAL.czer } },
	l2zaba = { n = "TONGUE TOAD", hp = 180, exp = 52, zl = { 12, 20 }, r = 1, wys = 2.2, pas = 3.2, prog = 9, hoj = 2, od = 18, go = 36, re = .35, glos = { "cialo", .8, .5 }, odr = .4, panc = 15, zyw = 5, kol = { PAL.drzewo7, PAL.l2sluz, PAL.czerj } },
	l2waz = { n = "REED VIPER", hp = 120, exp = 44, zl = { 9, 16 }, r = .8, wys = 2.6, pas = 3.7, prog = 8, hoj = 1, od = 21, go = 34, re = .4, glos = { "szur", .8, 1.6 }, odr = .5, zyw = 10, kol = { PAL.fioletc, PAL.fiolet, PAL.l2sluz } },
	l2kloda = { n = "LOG-ODILE", hp = 250, exp = 62, zl = { 14, 24 }, r = 1.15, wys = 1.6, pas = 2.6, prog = 10, hoj = 2, od = 10, go = 38, re = .3, glos = { "drewno", 1, .6 }, odr = .15, panc = 30, zyw = 5, dud = true, kol = { PAL.l2kora, PAL.l2skor, PAL.mechj } },
	l2mul = { n = "MUCK LUMP", hp = 390, exp = 78, zl = { 18, 30 }, r = 1.3, wys = 3.4, pas = 4.6, prog = 12, hoj = 2, od = 16, go = 32, re = .6, glos = { "cialo", 1, .4 }, odr = .06, panc = 25, zyw = 20, dud = true, kol = { PAL.l2blotoc, PAL.l2bloto, PAL.zielj } },
	l2skrzek = { n = "FROGSPAWN HEAP", hp = 520, exp = 92, zl = { 25, 40 }, r = 1.5, wys = 2.2, pas = 3.4, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "l2kijanka", kon = "SPAWN POINT CLOSED", kol = { PAL.oslonaj, PAL.wodaj, PAL.niebc } },
	l2zolw = { n = "OLD MOSSBACK", hp = 112000, bije = 2, exp = 100, zl = { 160, 210 }, r = 2.5, wys = 4.6, pas = 7.6, prog = 30, hoj = 6, od = 30, odr = .01, panc = 32, zyw = 20, boss = true, dud = true, kol = { PAL.mrokj, PAL.kosz, PAL.mechj, PAL.krem } },
}
L.STANY = { "l2wbity", "l2syty", "l2jezyk", "l2nalot", "l2beczka" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end

-- ---------- zachowania ----------
local RU = {}
L.RU = RU
local cJ = O.c(PAL.szlamj)
function L.start(N)
	Bo.start(N)
	RU.l2zolw = Bo.RU.l2zolw
	RU.l2skrzek = N.gniazdo
	local G, Be, kot, stan, los, sila = N.G, N.Be, N.kot, N.nowyStan, N.los, N.sila
	local function celny() return kot.hp > 0 and kot.niet <= 0 and kot.anim ~= "zryw" end
	-- kijanka: stado; przysiada, pokazuje tor i ślizga się na brzuchu, a po ślizgu leży i kręci jej się w głowie
	function RU.l2kijanka(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "celuje" then
			if w.t < .3 then N.obrot(w, G.cel(w, dx, dy), 400 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 6.4, .7, .28, 0, w) end
			if w.t > .58 then stan(w, "szarza") w.bum = nil w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("szur", .5, 1.6) end
		elseif w.stan == "szarza" then
			G.rusz(w, w.sx * 16 * dt, w.sy * 16 * dt)
			if g:NextNumber() < dt * 22 then G.kostka(w.x, w.y, .1, BLOTO[g:NextInteger(1, 3)], 3) end
			if not w.traf and d < 1.4 then w.traf = true G.boli(sila(w, 8, 12), dx / max(d, .1), dy / max(d, .1), 7, w) end
			if w.t > .4 then stan(w, "oglusz") w.odp = los(.9, 1.7) end
		elseif w.stan == "oglusz" then if w.t > .8 then stan(w, "stoi") end
		elseif gon then
			w.odp = max(0, (w.odp or los(0, .8)) - dt)
			if d < 5.6 and w.odp <= 0 then stan(w, "celuje") w.bum = nil return end
			N.obrot(w, G.cel(w, dx, dy), 460 * dt)
			-- biegną zygzakiem, każda trochę inaczej
			if d > 2.4 then w.stan = "idzie" local a = sin(G.czas() * 3 + w.dx * 3) * .55 N.gonKota(w, dx - dy * a, dy + dx * a, 7, dt) else w.stan = "stoi" end
		else return true end
	end
	-- komar: krąży nad głową, celuje żądłem i nurkuje; trafi = pije i robi się ciężki, spudłuje = żądło zostaje w ziemi
	function RU.l2komar(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		local wys = (st == "szarza" or st == "l2wbity") and 0 or st == "l2syty" and .7 or 1.25 + sin(G.czas() * 4 + w.dx) * .16
		w.z += (wys - w.z) * (1 - math.exp(-(st == "szarza" and 14 or 6) * dt))
		if st == "celuje" then
			if w.t < .42 then N.obrot(w, G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)), 420 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 8.6, .5, .3, 0, w) end
			if w.t > .72 then stan(w, "szarza") w.bum = nil w.sx, w.sy = G.kier(w.rot) G.dzwiek("osc", .7, 1.7) end
		elseif st == "szarza" then
			G.rusz(w, w.sx * 20 * dt, w.sy * 20 * dt)
			if d < 1.35 then
				local jest = celny()
				G.boli(sila(w, 11, 15), w.sx, w.sy, 5, w)
				if jest then w.hp = min(w.mhp, w.hp + w.mhp * .3) stan(w, "l2syty") G.dzwiek("mikstura", .7, 1.4) return end
			end
			if w.t > .42 then stan(w, "l2wbity") G.dzwiek("drewno", .5, 1.8) N.sypnij(w.x, w.y, .4, 5, BLOTO, 4) end
		elseif st == "l2wbity" then if w.t > 1.5 then stan(w, "stoi") w.odp = los(.8, 1.4) end
		elseif st == "l2syty" then
			-- najedzony ucieka, ale ledwo leci
			w.rot = G.kat(-dx, -dy) N.gonKota(w, -dx, -dy, 2.6, dt)
			if w.t > 3 then stan(w, "stoi") w.odp = .6 end
		elseif gon then
			w.odp = max(0, (w.odp or los(.3, 1.4)) - dt)
			N.obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.odp <= 0 and d < 8 then stan(w, "celuje") w.bum = nil return end
			w.stan = "idzie" w.str = w.str or (g:NextInteger(0, 1) * 2 - 1)
			local r = d > 6.4 and 1 or d < 4 and -.8 or 0
			N.gonKota(w, dx * r - dy * w.str * .8, dy * r + dx * w.str * .8, 6.4, dt)
		else return true end
	end
	-- ropucha: skacze, z daleka strzela językiem i przyciąga, z bliska przygniata brzuchem
	function RU.l2zaba(w, dt, dx, dy, d, gon)
		w.t += dt w.jz = max(0, (w.jz or los(.5, 2)) - dt) w.nl = max(0, (w.nl or los(1, 4)) - dt)
		local st = w.stan
		if st == "mierzy" then
			if w.t < .4 then N.obrot(w, G.cel(w, dx, dy), 300 * dt) elseif not w.bum then w.bum = true w.rot = floor(w.rot / 22.5 + .5) * 22.5 Be.pas(w.x, w.y, w.rot, 8.6, .75, .35, 0, w) end
			if w.t > .75 then
				stan(w, "l2jezyk") w.bum = nil G.dzwiek("zryw", .9, 1.5)
				local x, y = G.kier(w.rot)
				local a, b = dx * x + dy * y, abs(dx * y - dy * x)
				if a > 0 and a < 9 and b < 1.15 and celny() then
					-- trafiony leci prosto pod brzuch
					G.boli(sila(w, 9, 13), -x, -y, min(24, a * 4.2), w) Be.ciag(w.x + x * 1.8, w.y + y * 1.8, a + .5, 12, .3, w) w.mam = true G.dzwiek("cialo", 1, 1.2)
				end
			end
		elseif st == "l2jezyk" then if w.t > .42 then if w.mam then w.mam = nil stan(w, "bije") w.bum = nil else stan(w, "stoi") w.odp = .7 end w.jz = los(3.4, 5) end
		elseif st == "bije" then
			if N.zamach(w, dt, .62, .5, 2.5, 1.7, 18, 24, 3) then stan(w, "stoi") w.odp = los(.5, .9) end
		elseif st == "l2nalot" then
			-- wysoki skok prosto na kotka
			if not w.bum then w.bum = true local q = min(1, 9 / max(d, .1)) w.cx, w.cy = G.wolne(w.x + (dx + G.zx(w, .8)) * q, w.y + (dy + G.zy(w, .8)) * q) w.rot = G.kat(w.cx - w.x, w.cy - w.y) Be.strefa(w.cx, w.cy, 2.3, 1.05, sila(w, 17, 22), w, function(X, Y) N.sypnij(X, Y, 1.8, 14, BLOTO, 6) G.wstrzas(3) G.dzwiek("uderzenie", .9, .8) end) end
			if w.t > .35 then local z = max(.02, 1.05 - w.t) if w.t < 1.05 then G.rusz(w, (w.cx - w.x) / z * dt, (w.cy - w.y) / z * dt) w.z = sin((w.t - .35) / .7 * pi) * 3.4 else w.z = 0 end end
			if w.t > 1.5 then w.z = 0 stan(w, "stoi") w.bum = nil w.odp = .3 w.nl = los(4, 6) end
		elseif st == "skok" then
			G.rusz(w, w.sx * 9 * dt, w.sy * 9 * dt) w.z = sin(min(1, w.t / .46) * pi) * 1.5
			if w.t > .46 then w.z = 0 stan(w, "stoi") w.czk = los(.18, .4) end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt) w.czk = max(0, (w.czk or 0) - dt)
			local r = N.obrot(w, G.cel(w, dx, dy), 340 * dt)
			if w.odp <= 0 and abs(r) < 30 then
				if d < 3.1 then stan(w, "bije") w.bum = nil return end
				if d > 3.6 and d < 8.4 and w.jz <= 0 then stan(w, "mierzy") w.bum = nil return end
				if d > 4 and d < 10 and w.nl <= 0 then stan(w, "l2nalot") w.bum = nil return end
			end
			if d > 2.6 and w.czk <= 0 then stan(w, "skok") w.sx, w.sy = G.kier(G.cel(w, dx, dy) + los(-16, 16)) G.dzwiek("krok", .8, .6) else w.stan = "stoi" end
		else w.z = 0 return true end
	end
	-- żmija: trzyma się z daleka i pluje jadem, raz wachlarzem, raz łukiem; z bliska kąsa
	function RU.l2waz(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "mierzy" then
			N.obrot(w, G.cel(w, dx, dy), 220 * dt)
			if w.t > .75 then
				stan(w, "rzut") w.nr = (w.nr or g:NextInteger(0, 1)) + 1 G.dzwiek("rzut", .8, 1.3)
				if w.nr % 2 == 1 then
					for i = -1, 1 do local x, y = G.kier(w.rot + i * 17) table.insert(N.poc, { typ = "l2jad", x = w.x + x, y = w.y + y, z = 1.4, vx = x * 10.5, vy = y * 10.5, t = 0, dl = 1.7, dmg = sila(w, 9, 12), kto = w, ef = "jad" }) end
				else
					-- trzy kleksy: pod łapy i tam, dokąd kotek biegnie
					for i = 0, 2 do
						local X, Y = G.wolne(w.x + dx + G.zx(w, i * .5) + los(-.6, .6), w.y + dy + G.zy(w, i * .5) + los(-.6, .6))
						table.insert(N.poc, { typ = "l2jad", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .95 + i * .16 })
						Be.strefa(X, Y, 1.7, .95 + i * .16, sila(w, 11, 14), w, function(x, y) N.sypnij(x, y, 1.2, 8, JADK, 5) G.dzwiek("cialo", .6, 1.4) Be.kaluza(x, y, 1.6, 4.5, { dmg = sila(w, 3, 4), ef = "jad", moc = w.mo, kolor = cJ }) end, cJ, "jad")
					end
				end
			end
		elseif st == "rzut" then if w.t > .4 then stan(w, "stoi") w.odp = los(1.2, 2) end
		elseif st == "gryzie" then
			if not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 40, 3.8, .46, sila(w, 13, 17), w, function() G.dzwiek("osc", .9, 1.2) end, { ef = "jad" }) end
			if w.t > .95 then stan(w, "stoi") w.bum = nil w.odp = los(.5, 1) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .9)) - dt)
			N.obrot(w, G.cel(w, dx, dy), 380 * dt)
			if d < 3.4 and w.odp < .6 then stan(w, "gryzie") w.bum = nil w.rot = G.cel(w, dx, dy) return end
			if d < 12.5 and w.odp <= 0 then stan(w, "mierzy") return end
			if d < 5.4 then w.stan = "idzie" N.gonKota(w, -dx, -dy, 4.2, dt) elseif d > 10.5 then w.stan = "idzie" N.gonKota(w, dx, dy, 5, dt) else w.stan = "stoi" end
		else return true end
	end
	-- kłoda: leży i udaje drewno; z bliska rzuca się z paszczą, toczy się w poprzek i nurkuje w błocie
	function RU.l2kloda(w, dt, dx, dy, d, gon)
		w.t += dt w.nora = (w.nora or los(3, 5)) - dt w.bek = (w.bek or los(1.5, 3)) - dt
		local st = w.stan
		if st == "mierzy" then
			if w.t < .45 then N.obrot(w, G.cel(w, dx, dy), 260 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 8.2, 1.15, .4, 0, w) G.dzwiek("drewno", .8, .5) end
			if w.t > .85 then stan(w, "szarza") w.bum = nil w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("przewrot", 1, .8) end
		elseif st == "szarza" then
			G.rusz(w, w.sx * 21 * dt, w.sy * 21 * dt)
			local x, y = w.x + w.sx * 2.2 - kot.x, w.y + w.sy * 2.2 - kot.y
			if not w.traf and (d < 1.7 or x * x + y * y < 2.4) then w.traf = true G.boli(sila(w, 22, 28), w.sx, w.sy, 12, w) end
			if w.t > .32 then stan(w, "gryzie") w.odp = .5 G.dzwiek("drewno", 1, .9) G.wstrzas(2.5) N.sypnij(w.x + w.sx * 2.6, w.y + w.sy * 2.6, .8, 8, BLOTO, 5) end
		elseif st == "gryzie" then if w.t > .7 then stan(w, "stoi") end
		elseif st == "l2beczka" then
			-- toczy się bokiem: szeroki pas, przez który trzeba się przeturlać
			if not w.bum then w.bum = true local a = G.cel(w, dx, dy) w.sx, w.sy = G.kier(a) w.rot = a + 90 w.traf = false Be.pas(w.x, w.y, a, 9, 2.6, .7, 0, w) end
			if w.t > .7 then
				G.rusz(w, w.sx * 12 * dt, w.sy * 12 * dt)
				if g:NextNumber() < dt * 26 then G.kostka(w.x + los(-1.6, 1.6) * w.sy, w.y + los(-1.6, 1.6) * w.sx, .2, BLOTO[g:NextInteger(1, 3)], 5) end
				if not w.traf and abs(dx * w.sx + dy * w.sy) < 1.3 and abs(dx * w.sy - dy * w.sx) < 2.7 then w.traf = true G.boli(sila(w, 18, 23), w.sx, w.sy, 13, w) end
			end
			if w.t > 1.42 then stan(w, "stoi") w.bum = nil w.odp = .8 w.bek = los(5, 8) end
		elseif st == "wchodzi" then
			w.gl = min(1, w.t / .45) * .5 N.sypnij(w.x, w.y, 1.4, 1, BLOTO, 4)
			if w.t > .45 then stan(w, "pod") w.pod, w.gl, w.bum, w.sto = true, 1, nil, nil w.ile = los(.9, 1.6) end
		elseif st == "pod" then
			if not w.sto then N.idz(w, dx, dy, 7.6, dt) end
			if g:NextNumber() < dt * 20 then G.kostka(w.x, w.y, .1, BLOTO[g:NextInteger(1, 3)], 3) end
			if w.t > w.ile and not w.sto then w.sto = { w.x, w.y } w.t = w.ile Be.strefa(w.x, w.y, 2.7, .7, sila(w, 24, 30), w, function(X, Y) N.sypnij(X, Y, 2, 20, BLOTO, 8) G.wstrzas(5) G.dzwiek("wielkie", .7, 1.1) end) end
			if w.sto and w.t > w.ile + .68 then w.pod, w.sto, w.gl = nil, nil, nil stan(w, "wychodzi") w.nora = los(6, 9) end
		elseif st == "wychodzi" then
			w.z = w.t < .5 and sin(w.t / .5 * pi) * 1.8 or 0
			if w.t > 1.15 then w.z = 0 stan(w, "stoi") w.odp = .3 end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt)
			local r = N.obrot(w, G.cel(w, dx, dy), 230 * dt)
			if w.odp <= 0 then
				if w.nora <= 0 and d < 14 then stan(w, "wchodzi") G.dzwiek("grzeb", .9, .6) return end
				if w.bek <= 0 and d < 7.5 then stan(w, "l2beczka") w.bum = nil return end
				if d < 7 and abs(r) < 25 then stan(w, "mierzy") w.bum = nil return end
			end
			if d > 3 then w.stan = "idzie" N.gonKota(w, dx, dy, 4.8, dt) else w.stan = "stoi" end
		else return true end
	end
	-- błotny osiłek: wali pięściami, aż ziemia faluje przed nim, a z daleka rzuca lepkim błotem
	function RU.l2mul(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "bije" then
			if not w.bum then w.fal = true end
			if w.fal and w.t > .95 then w.fal = nil local x, y = G.kier(w.rot) Be.fala(w.x + x * 2.4, w.y + y * 2.4, 1.6, 11, 9, sila(w, 13, 17), w, { rot = w.rot, luk = 42, kolor = O.c(PAL.l2bloto) }) end
			if N.zamach(w, dt, .95, .75, 2.9, 2.5, 25, 32, 5) then stan(w, "stoi") w.odp = .6 end
		elseif w.stan == "rzut" then
			if w.t < .5 then N.obrot(w, G.cel(w, dx, dy), 200 * dt) end
			if w.t > .62 and not w.bum then
				w.bum = true G.dzwiek("rzut", 1, .5)
				local X, Y = G.wolne(kot.x + G.zx(w, .75), kot.y + G.zy(w, .75))
				table.insert(N.poc, { typ = "l2bloto", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .95 })
				Be.strefa(X, Y, 2.2, .95, sila(w, 15, 19), w, function(x, y) N.sypnij(x, y, 1.6, 14, BLOTO, 6) G.wstrzas(2.5) G.dzwiek("cialo", .9, .6) end, nil, "lep")
			end
			if w.t > 1.05 then stan(w, "stoi") w.bum = nil w.odp = los(1, 1.6) end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt)
			local r = N.obrot(w, G.cel(w, dx, dy), 200 * dt)
			if d < 3.8 and w.odp <= 0 and abs(r) < 40 then stan(w, "bije") w.bum = nil return end
			if d > 5.5 and d < 14 and w.odp <= 0 then stan(w, "rzut") w.bum = nil return end
			if d > 2.8 then w.stan = "idzie" N.gonKota(w, dx, dy, 3.6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- po osiłku zostaje lepka plama
	L.zginal = function(w) if w.typ == "l2mul" and not (G.gosc and G.gosc()) then Be.kaluza(w.x, w.y, 2.4, 5, { dmg = sila(w, 2, 3), ef = "lep", kolor = O.c(PAL.l2blotoc) }) end end
end

-- ---------- obrazki ----------
local function co(l, t) for i = 1, #l, 2 do if t < l[i] then return l[i + 1] end end return l[#l] end -- która klatka po t sekundach
function L.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	if ty == "l2zolw" then return Bo.rysuj(w, duszek, czas, r) end
	local f4 = floor(czas * 5 + w.dx) % 4
	if ty == "l2kijanka" then
		local f = st == "idzie" and 4 + floor(w.faza) % 8 or st == "celuje" and 12 + floor(czas * 12) % 2 or st == "szarza" and 14 or st == "oglusz" and 15 + floor(czas * 6) % 2 or f4
		return duszek(`l2a{r}{f}`, W.kijanka, r * 22.5, f)
	elseif ty == "l2komar" then
		local f, s = floor(czas * 26 + w.dx) % 4, st == "l2syty"
		if st == "celuje" then f = 4 + floor(czas * 18) % 2 elseif st == "szarza" then f = 6 elseif st == "l2wbity" then f = 7 + floor(czas * 11) % 2 end
		return duszek(`l2b{r}{f}{s and 1 or 0}`, W.komar, r * 22.5, f, s)
	elseif ty == "l2zaba" then
		local an, f = "stoi", f4
		if st == "skok" then an, f = "lot", t < .24 and 0 or 1 elseif st == "stoi" and t < .12 and w.zly then an, f = "lad", 0
		elseif st == "l2nalot" then if t < .35 then an, f = "przys", t < .16 and 0 or 1 elseif t < 1.05 then an, f = "lot", t < .7 and 0 or 1 else an, f = "lad", 0 end
		elseif st == "mierzy" then an, f = "jez", 0 elseif st == "l2jezyk" then an, f = "jez", t < .06 and 1 or t < .3 and 2 or 3
		elseif st == "bije" then an, f = "brz", t < .3 and 0 or t < .62 and 1 or 2 end
		return duszek(`l2c{an}{r}{f}`, W.zaba, r * 22.5, an, f)
	elseif ty == "l2waz" then
		local an, f = "stoi", f4
		if st == "idzie" then an, f = "idzie", floor(w.faza) % 8 elseif st == "mierzy" then an, f = "mierzy", min(2, floor(t / .24)) elseif st == "rzut" then an, f = "pluje", t < .2 and 0 or 1 elseif st == "gryzie" then an, f = "gryzie", t < .44 and 0 or t < .6 and 1 or 2 end
		return duszek(`l2d{an}{r}{f}`, W.waz, r * 22.5, an, f)
	elseif ty == "l2kloda" then
		if w.pod then local f = floor(czas * 9) % 4 return duszek("l2k" .. f, W.kopiec, f) end
		local an, f = "kloda", 0
		if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8 elseif st == "mierzy" then an, f = "mierzy", t < .4 and 0 or 1 elseif st == "szarza" then an = "skok" elseif st == "gryzie" then an = "klap"
		elseif st == "l2beczka" then an, f = "beczka", t < .7 and floor(czas * 14) % 2 or floor(t * 26) % 8 elseif st == "wychodzi" then an, f = t < .6 and "wyskok" or "klap", 0
		elseif w.zly then an = "klap" elseif floor(czas * .7 + w.dx) % 5 == 0 then f = 1 end -- co jakiś czas uchyla oko
		return duszek(`l2e{an}{r}{f}`, W.kloda, r * 22.5, an, f)
	elseif ty == "l2mul" then
		local an, f = "stoi", floor(czas * 3 + w.dx) % 4
		if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8 elseif st == "bije" then an, f = "bije", co({ .2, 0, .42, 1, .7, 2, .93, 3, 1.1, 4, 9, 5 }, t) elseif st == "rzut" then an, f = "rzut", co({ .2, 0, .42, 1, .62, 2, 9, 3 }, t) end
		return duszek(`l2f{an}{r}{f}`, W.mul, r * 22.5, an, f)
	end
	local f, z = w.drzy and w.drzy > 0 and floor(czas * 16) % 4 or floor(czas * 2) % 2 * 2, w.hp < w.mhp * .5 and 2 or 1
	return duszek(`l2n{f}{z}`, W.skrzek, f, z)
end
function L.zadania(l, duszek)
	local function d(...) local q = { ... } table.insert(l, function() duszek(table.unpack(q)) end) end
	for f = 0, 7 do for _, p in { "jad", "bloto" } do d("bel2" .. p .. f, W[p], f) end end
	for r = 0, 15 do
		for f = 0, 16 do d(`l2a{r}{f}`, W.kijanka, r * 22.5, f) end
		for f = 0, 8 do d(`l2b{r}{f}0`, W.komar, r * 22.5, f, false) end
		for an, n in { stoi = 4, lot = 2, przys = 2, lad = 1, jez = 4, brz = 3 } do for f = 0, n - 1 do d(`l2c{an}{r}{f}`, W.zaba, r * 22.5, an, f) end end
		for an, n in { stoi = 4, idzie = 8, mierzy = 3, pluje = 2, gryzie = 3 } do for f = 0, n - 1 do d(`l2d{an}{r}{f}`, W.waz, r * 22.5, an, f) end end
		for an, n in { kloda = 2, idzie = 8, mierzy = 2, skok = 1, klap = 1 } do for f = 0, n - 1 do d(`l2e{an}{r}{f}`, W.kloda, r * 22.5, an, f) end end
		for an, n in { stoi = 4, idzie = 8, bije = 6, rzut = 4 } do for f = 0, n - 1 do d(`l2f{an}{r}{f}`, W.mul, r * 22.5, an, f) end end
	end
	Bo.zadania(l, duszek)
end
L.POC = { l2jad = W.jad, l2bloto = W.bloto }
for _, n in { "grzyb", "latar", "tabl", "maly", "dom", "gejzer" } do L.POC["l2" .. n] = Bo.WYGLAD[n] end

-- ---------- rzeczy krainy i kot z zadaniem ----------
for _, n in { "skrzynia", "krata", "murek", "RUP", "RUPKOL", "rupiec", "strongbox", "oltarz", "powrot", "SCHOWKI", "KOT" } do L[n] = E[n] end
L.MOWA = {
	kot = "kucharz", n = "CHEF GUMBO",
	nowe = "My soup is 90% swamp.\nThe other 10% was my\nGOLDEN LADLE. It sank!", ma = "Look on the far cape,\nbehind the sunken boat.\nDo not trust the logs.", gotowe = "My ladle! Here, a tip:\none beaver dam is hollow.\nSoup? No? Suit yourself.", koniec = "Soup of the day: mud.\nSoup of tomorrow: also mud.",
	ile = function() return require(script.Parent.Kampania).st.l2chochla and 1 or 0 end, trzeba = 1, zl = 2000, exp = 1250,
	rzecz = { k = "l2chochla", tab = "GOLDEN LADLE", n = "LADLE FOUND", m = E.chochla }, nag = "helms", jak = 4,
}
L.RADAK = "The ladle glows on the far cape, behind the sunken boat."
L.krok, L.czysc, L.podloga, L.duszki = function(dt) Bo.krok(dt) for _, p in require(script.Parent.Bestie).poc do if not p.fr and p.typ:sub(1, 2) == "l2" then Bo.pocisk(p) end end end, Bo.czysc, Bo.podloga, Bo.duszki
return L
