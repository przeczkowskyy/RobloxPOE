--!native
--!optimize 2
-- Kraina leśna 3: THE OLDWOOD, gęsty stary las. Wataha, jeże, pająki na nitkach, borsuk z sidłami, niedźwiedź i hrabia Hootula, sowa wampir.
-- Tu są zachowania, liczby i kot z zadaniem. Cały wygląd jest w Las3b.luau.
local PAL = require(script.Parent.Paleta)
local W = require(script.Parent.Las3b)
local L = { RU = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK = PAL.tusz
local g = Random.new()
L.N, L.MO, L.MAPA = "THE OLDWOOD", 3.2, "l3sw"
L.BOSS, L.WEJ = "l3hrabia", "dinner is served at midnight"
L.RADA = "Stand right in front when he opens his cape. Step out of his stare. Hit him when his beak is stuck."
L.RADAK = "The spiders have her, south east. Watch for shadows on the ground."
L.KTO = {
	w = "l3wilk l3wilk l3wilk", v = "l3wilk l3wilk l3wilk l3wilk", j = "l3jez l3jez", p = "l3pajak l3pajak l3pajak", b = "l3borsuk l3jez",
	m = "l3mis", s = "l3sowa l3sowa", z = "l3sowa l3wilk l3wilk", t = "l3borsuk l3pajak l3pajak", N = "l3kokon",
}

-- ---------- lista (opis pól: Bestie.luau) ----------
L.T = {
	l3wilk = { n = "HOWLY WOLF", hp = 145, exp = 30, zl = { 9, 15 }, r = .85, wys = 2, pas = 2.9, prog = 8, hoj = 1, od = 24, go = 44, re = .15, glos = { "pisk", .8, .6 }, odr = .6, kol = { PAL.kanalc, PAL.kanalj, PAL.pustka, PAL.kmurc } },
	l3jez = { n = "GRUMPY PINCUSHION", hp = 125, exp = 32, zl = { 9, 15 }, r = .8, wys = 1.6, pas = 2.5, prog = 8, hoj = 1, od = 20, go = 34, re = .35, glos = { "pisk", .6, 1.3 }, odr = .5, panc = 25, zyw = 0, kol = { PAL.buryp, PAL.krem, PAL.wrogc } },
	l3pajak = { n = "DROP-IN SPIDER", hp = 105, exp = 32, zl = { 9, 15 }, r = .9, wys = 1.5, pas = 2.4, prog = 8, hoj = 1, od = 18, go = 36, re = .2, glos = { "szur", .7, 1.6 }, odr = .6, kol = { PAL.mrok, PAL.mrokj, PAL.fiolet, PAL.papier } },
	l3pajaczek = { n = "ITSY BITSY", hp = 34, exp = 8, zl = { 2, 5 }, r = .55, wys = .9, pas = 1.6, prog = 5, hoj = 0, od = 20, go = 32, re = .1, kol = { PAL.mrokj, PAL.fiolet, PAL.papier } },
	l3borsuk = { n = "BADGER TRAPPER", hp = 215, exp = 46, zl = { 14, 22 }, r = .95, wys = 3, pas = 3.9, prog = 10, hoj = 2, od = 20, go = 34, re = .35, glos = { "pisk", .8, .7 }, odr = .4, panc = 15, zyw = 10, dud = true, kol = { PAL.popielp, PAL.popielb, PAL.czarnyp, PAL.stal } },
	l3mis = { n = "BEAR HUGGER", hp = 440, exp = 80, zl = { 22, 34 }, r = 1.35, wys = 3.6, pas = 5, prog = 12, hoj = 2, od = 19, go = 38, re = .4, glos = { "pisk", 1, .35 }, odr = .12, panc = 20, zyw = 10, dud = true, kol = { PAL.buryp, PAL.wrogc, PAL.wrog, PAL.guzik } },
	l3sowa = { n = "NOSY OWL", hp = 110, exp = 34, zl = { 9, 15 }, r = .75, wys = 1.8, pas = 2.6, prog = 7, hoj = 1, od = 26, go = 42, re = .2, glos = { "pisk", .6, .8 }, odr = .6, kol = { PAL.bury, PAL.buryb, PAL.papier } },
	l3kokon = { n = "SPIDER NURSERY", hp = 540, exp = 95, zl = { 26, 40 }, r = 1.5, wys = 2.6, pas = 3.9, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "l3pajaczek", kon = "NURSERY CLOSED", kol = { PAL.papier, PAL.pustka, PAL.czer, PAL.l3kora } },
	l3hrabia = { n = "COUNT HOOTULA", hp = 105000, bije = 2.5, exp = 140, zl = { 240, 320 }, r = 1.75, wys = 5, pas = 6.6, prog = 28, hoj = 6, od = 30, odr = .02, panc = 25, zyw = 20, boss = true, dud = true, kol = { PAL.czarnyp, PAL.czerc, PAL.popielb, PAL.zloto } },
}
L.STANY = { "l3wyje", "l3jezy", "l3kula", "l3toczy", "l3wisi", "l3wspina", "l3spada", "l3staje", "l3tuli", "l3lezy", "l3huka", "l3rozchyla", "l3zamyka", "l3krok", "l3sunie", "l3czai", "l3dyszy", "l3glowa", "l3zwoluje", "l3patrzy", "l3kasa", "l3chmara", "l3nurek", "l3wbity", "l3wzlot", "l3cien", "l3mrok", "l3mnurek", "l3swit", "l3kupka", "l3maly" }
L.POC = { l3pioro = W.pioro, l3wraca = function(f) return W.pioro(f, 2.7) end, l3nietop = W.nietop, l3kolec = W.kolec, l3wbite = W.wbite, l3plaszcz = W.plaszcz, l3sidlo = W.sidlo, l3oczy = W.oczy }
L.skrzynia, L.krata, L.murek, L.rupiec, L.RUP, L.RUPKOL, L.strongbox, L.oltarz, L.powrot, L.SCHOWKI = W.skrzynia, W.krata, W.murek, W.rupiec, W.RUP, W.RUPKOL, W.strongbox, W.oltarz, W.powrot, W.SCHOWKI

-- ---------- ruch ----------
local LISC, PIERZE, PAJ = { PAL.l3igly, PAL.l3iglyc, PAL.l3dabj }, { PAL.czarnyp, PAL.popielb, PAL.czerc }, { PAL.papier, PAL.pustka, PAL.krem }
local MROK = { l3mrok = true, l3mnurek = true } -- stany hrabiego, w których gaśnie światło
local NN -- narzędzia z Bestii, potrzebne też hakom
local O = require(script.Parent.Obraz)
local cINK, cPAP, cCZE, cZLO = O.c(INK), O.c(PAL.papier), O.c(PAL.czer), O.c(PAL.blyskj)
local RU = L.RU
function L.start(N)
	NN = N
	local G, kot, Be = N.G, N.kot, N.Be
	local obrot, idz, gonKota, nowyStan, sila, los, sypnij, poc = N.obrot, N.idz, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij, N.poc
	local function traf(w, d, dx, dy, ro, a, b, moc, ef) -- cios dotykiem, najwyżej raz na jeden atak
		if w.traf or d > ro then return end
		w.traf = true G.boli(sila(w, a, b), dx / max(d, .1), dy / max(d, .1), moc, w, ef)
	end
	local function susem(w, dl, wys) local e = min(1, w.t / dl) w.x, w.y, w.z = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e, sin(e * pi) * wys if e >= 1 then w.z = 0 return true end return false end
	local function cel(w, wyp) return G.wolne(kot.x + G.zx(w, wyp), kot.y + G.zy(w, wyp)) end

	-- wilki: krążą wokół kotka i skaczą po kolei, nigdy wszystkie naraz; pierwszy, który go zobaczy, wyciem dodaje reszcie sił
	local kolej, zew, wyl = 0, 0, 0
	function RU.l3wilk(w, dt, dx, dy, d, gon)
		w.t += dt
		local cz = G.czas()
		if cz < wyl - 60 then kolej, zew, wyl = 0, 0, 0 end
		if w.stan == "l3wyje" then
			if w.t > .25 and not w.bum then w.bum = true zew = cz + 7 G.krag(w.x, w.y, 6, .5) end
			if w.t > .95 then w.bum = nil nowyStan(w, "stoi") end
		elseif w.stan == "sklad" then
			if w.t < .12 then obrot(w, G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)), 900 * dt)
			elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 7.6, .95, .42, 0, w) end
			if w.t > .54 then w.bum = nil nowyStan(w, "skok") w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("zryw", .5, .9) end
		elseif w.stan == "skok" then
			local e = w.t / .46
			w.z = max(0, sin(min(1, e) * pi)) * .9
			G.rusz(w, w.sx * 15.5 * dt, w.sy * 15.5 * dt) traf(w, d, w.sx, w.sy, 1.45, 14, 18, 8)
			if e >= 1 then w.z = 0 nowyStan(w, "stoi") w.odp = los(1.3, 2.2) end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or los(.2, .9)) - dt)
			if d > 7 and d < 20 and cz > wyl then wyl = cz + 14 nowyStan(w, "l3wyje") w.rot = G.cel(w, dx, dy) return end
			if d < 7.2 and w.odp <= 0 and cz > kolej then kolej = cz + los(.55, .85) nowyStan(w, "sklad") return end
			local x, y, v = dx / max(d, .1), dy / max(d, .1), cz < zew and 7.4 or 6.1
			w.stan = "idzie"
			if d > 8.5 then w.rot = G.cel(w, dx, dy) gonKota(w, dx, dy, v, dt) return end
			-- krąg: odsuwa się od najbliższego towarzysza, więc wataha sama się rozstawia
			w.odT = (w.odT or 0) - dt
			if w.odT <= 0 then
				w.odT = .25 w.str = w.str or (g:NextInteger(0, 1) * 2 - 1)
				local nd, n = 16, nil
				for _, q in G.wrogowie do if q ~= w and q.typ == "l3wilk" and q.hp > 0 then local e = (q.x - w.x) ^ 2 + (q.y - w.y) ^ 2 if e < nd then nd, n = e, q end end end
				if n then w.str = (n.x - w.x) * -y + (n.y - w.y) * x > 0 and -1 or 1 end
			end
			local r = math.clamp((d - 5.2) * .7, -1, 1)
			local vx, vy, px, py = x * r - y * w.str, y * r + x * w.str, w.x, w.y
			idz(w, vx, vy, v * .8, dt) w.rot = G.kat(vx, vy)
			if abs(w.x - px) + abs(w.y - py) < v * dt * .3 then w.str = -w.str w.odT = .8 end
		end
	end
	-- jeż: z daleka sieje wachlarzem kolców, z bliska zwija się w kulę, wybucha kolcami i odtacza się
	function RU.l3jez(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l3jezy" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 300 * dt) elseif not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 26, 9, .4, 0, w) end
			if w.t > .72 then
				w.bum = nil
				for i = -2, 2 do local x, y = G.kier(w.rot + i * 11) table.insert(poc, { typ = "l3kolec", x = w.x + x, y = w.y + y, z = .8, vx = x * 13, vy = y * 13, t = 0, dl = .85, dmg = sila(w, 10, 13), kto = w, fr = function(p) return floor(G.kat(p.vx, p.vy) / 45 + .5) % 8 end }) end
				G.dzwiek("strzal", .6, 1.4) nowyStan(w, "stoi") w.odp = los(1.3, 2.1)
			end
		elseif w.stan == "l3kula" then
			if not w.bum then w.bum = true
				Be.strefa(w.x, w.y, 2.9, .6, sila(w, 17, 22), w, function(X, Y) sypnij(X, Y, 2, 12, { PAL.buryp, PAL.krem, PAL.wrogc }) G.dzwiek("wbita", .8, 1.2)
					for i = 0, 7 do local x, y = G.kier(i * 45) table.insert(poc, { typ = "l3kolec", x = X + x, y = Y + y, z = .8, vx = x * 11, vy = y * 11, t = 0, dl = .5, dmg = sila(w, 8, 11), kto = w, fr = function() return i end }) end
				end)
			end
			if w.t > .7 then w.bum = nil nowyStan(w, "l3toczy") w.sx, w.sy = -dx / max(d, .1), -dy / max(d, .1) G.dzwiek("przewrot", .5, 1.4) end
		elseif w.stan == "l3toczy" then
			G.rusz(w, w.sx * 11 * dt, w.sy * 11 * dt) w.faza += dt * 20
			if w.t > .55 then nowyStan(w, "stoi") w.odp = los(.5, 1) w.zwi = 3 end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or .3) - dt) w.zwi = max(0, (w.zwi or 0) - dt)
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if d < 3.2 and w.zwi <= 0 then nowyStan(w, "l3kula") return end
			if d < 10 and w.odp <= 0 then nowyStan(w, "l3jezy") return end
			if d > 7.5 then w.stan = "idzie" gonKota(w, dx, dy, 4.4, dt) elseif d < 4.5 then w.stan = "idzie" w.rot = G.kat(-dx, -dy) gonKota(w, -dx, -dy, 4, dt) else w.stan = "stoi" end
		end
	end
	-- pająk: wisi na nitce, wciąga się w korony, idzie górą za kotkiem (widać cień) i spada w zaznaczone koło; na ziemi kąsa jadem
	function RU.l3pajak(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if not gon and (st == "pod" or st == "l3wspina" or st == "l3spada" or st == "l3wisi" or st == "stoi" and w.z > 0 or (w.x - w.dx) ^ 2 + (w.y - w.dy) ^ 2 < 1) then
			if w.pod then w.pod, w.x, w.y, w.z = nil, w.dx, w.dy, 9 end
			w.stan, w.bum = "l3wisi", nil w.z += (2.5 + sin(G.czas() * 1.4 + w.dx) * .25 - w.z) * min(1, dt * 3)
			return
		end
		if st == "l3wspina" then
			w.z = w.z + dt * (w.t < .25 and 1 or 17)
			if w.t > .75 then nowyStan(w, "pod") w.pod, w.ile, w.bum = true, los(.7, 1.6), nil end
		elseif st == "pod" then
			if w.t < w.ile then idz(w, dx, dy, 8, dt)
			elseif not w.bum then
				w.bum = true w.x, w.y = cel(w, .35)
				Be.strefa(w.x, w.y, 1.8, .8, sila(w, 17, 23), w, function(X, Y) sypnij(X, Y, 1.4, 9, PAJ) G.dzwiek("wbita", .7, .8) Be.kaluza(X, Y, 2, 4.5, { dmg = 6, ef = "lep", kolor = cPAP, moc = 1 }) end)
			elseif w.t > w.ile + .55 then nowyStan(w, "l3spada") w.pod, w.z = nil, 9 end
		elseif st == "l3spada" then
			w.z = max(0, 9 * (1 - (w.t / .25) ^ 2))
			if w.t > .25 then w.z, w.bum = 0, nil if w.t > .75 then nowyStan(w, "stoi") w.kas, w.odp = 2, .1 end end -- po upadku chwilę zbiera nogi
		elseif st == "sklad" then
			obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.t > .4 then nowyStan(w, "gryzie") w.sx, w.sy = G.kier(w.rot) w.traf = false end
		elseif st == "gryzie" then
			if w.t < .18 then G.rusz(w, w.sx * 12 * dt, w.sy * 12 * dt) end
			traf(w, d, dx, dy, 1.55, 11, 15, 6, "jad")
			if w.t > .45 then nowyStan(w, "stoi") w.odp = los(.5, .9) w.kas = (w.kas or 2) - 1 end
		else
			if not gon then return true end
			if st == "l3wisi" or w.z > .1 or (w.kas or 1) <= 0 then nowyStan(w, "l3wspina") w.kas = 2 G.dzwiek("nawija", .5, 1.5) return end
			w.odp = max(0, (w.odp or 0) - dt)
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d < 2.5 and w.odp <= 0 then nowyStan(w, "sklad") return end
			if d > 9 then w.kas = 0 end
			if d > 1.8 then w.stan = "idzie" gonKota(w, dx, dy, 5.4, dt) else w.stan = "stoi" end
		end
	end
	-- mały pajączek: biegnie zygzakiem i podskakuje do kostek
	function RU.l3pajaczek(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "sklad" then
			obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.t > .34 then nowyStan(w, "gryzie") w.sx, w.sy = G.kier(w.rot) w.traf = false end
		elseif w.stan == "gryzie" then
			if w.t < .2 then w.z = sin(w.t / .2 * pi) * .7 G.rusz(w, w.sx * 12 * dt, w.sy * 12 * dt) else w.z = 0 end
			traf(w, d, dx, dy, 1.2, 6, 9, 3)
			if w.t > .4 then w.z = 0 nowyStan(w, "stoi") w.odp = los(.5, 1.1) end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt)
			if d < 2.4 and w.odp <= 0 then nowyStan(w, "sklad") return end
			obrot(w, G.cel(w, dx, dy), 500 * dt)
			if d > 1.5 then w.stan = "idzie" local a = sin(G.czas() * 5 + w.faza * .1 + w.dx) * .8 gonKota(w, dx - dy * a, dy + dx * a, 6.6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- borsuk: rzuca sidła tam, dokąd biegnie kotek; kto w nie wdepnie, stoi jak wryty, a borsuk już leci z łopatą
	function RU.l3borsuk(w, dt, dx, dy, d, gon)
		w.t += dt
		local s = w.sidla or {} w.sidla = s
		for i = #s, 1, -1 do
			local p = s[i]
			if p.t > p.dl then table.remove(s, i)
			elseif p.t > .3 and not p.zam and (kot.x - p.x) ^ 2 + (kot.y - p.y) ^ 2 < 1.1 and kot.zz < .4 and kot.hp > 0 then
				-- przewrót zatrzaskuje sidła na pusto
				p.zam, p.dl = true, p.t + .8 G.dzwiek("g_sidla", 1, 1) sypnij(p.x, p.y, .6, 6, { PAL.stal, PAL.stalj })
				if kot.niet <= 0 and kot.anim ~= "zryw" then Be.strefa(p.x, p.y, 1.1, .05, sila(w, 9, 12), w, nil, nil, "korzen") w.odp = 0 end
			end
		end
		if w.stan == "rzuca" then
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.t > .42 and not w.bum then
				w.bum = true
				local X, Y = cel(w, #s == 0 and .55 or los(-.2, .9))
				if #s > 0 then X, Y = G.wolne(X + los(-2.4, 2.4), Y + los(-2.4, 2.4)) end
				table.insert(poc, { typ = "l3sidlo", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .7, fr = function(p) return 4 + floor(p.t * 12) % 4 end, po = function(x, y)
					if w.hp <= 0 then return end
					local p = { typ = "l3sidlo", x = x, y = y, z = 0, t = 0, dl = 9, stoi = true, fr = function(q) return q.zam and 3 or q.t % 1 < .15 and 1 or 0 end }
					table.insert(poc, p) table.insert(s, p) G.dzwiek("rzmetal", .5, 1.2)
				end }) G.dzwiek("rzut", .7, .9)
			end
			if w.t > .8 then w.bum = nil nowyStan(w, "stoi") w.odp = los(.7, 1.3) end
		elseif w.stan == "bije" then
			if N.zamach(w, dt, .55, .35, 2, 1.9, 23, 29, 3) then nowyStan(w, "stoi") w.odp = .6 end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or .3) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 340 * dt)
			if w.odp <= 0 then
				if d < 2.9 and abs(r) < 45 then nowyStan(w, "bije") return end
				if d > 3.5 and d < 12 and #s < 3 then nowyStan(w, "rzuca") return end
			end
			if d > 2.4 then w.stan = "idzie" gonKota(w, dx, dy, #s > 2 and 5.4 or 4, dt) else w.stan = "stoi" end
		end
	end
	-- niedźwiedź: staje na dwóch łapach i przytula (ogłusza) albo rzuca się na brzuch i chwilę leży plackiem
	function RU.l3mis(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l3staje" then
			if w.t < .22 then obrot(w, G.cel(w, dx, dy), 500 * dt)
			elseif not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 34, 5.4, .85, sila(w, 27, 34), w, function() G.wstrzas(3) G.dzwiek("uderzenie", .9, .7) end, { ef = "oglusz" }) G.dzwiek("pisk", 1, .4) end
			if w.t > 1.02 then w.bum = nil nowyStan(w, "l3tuli") w.sx, w.sy = G.kier(w.rot) end
		elseif w.stan == "l3tuli" then
			if w.t < .16 then G.rusz(w, w.sx * 15 * dt, w.sy * 15 * dt) end
			if w.t > .75 then nowyStan(w, "stoi") w.odp = los(.5, .9) end
		elseif w.stan == "sklad" then
			obrot(w, G.kat(w.cx - w.x, w.cy - w.y), 500 * dt)
			if w.t > .45 then nowyStan(w, "skok") w.x0, w.y0 = w.x, w.y G.dzwiek("zryw", .8, .5) end
		elseif w.stan == "skok" then
			if susem(w, .55, 2.6) then nowyStan(w, "l3lezy") G.wstrzas(5) G.dzwiek("wielkie", .8) end
		elseif w.stan == "l3lezy" then if w.t > 1.7 then nowyStan(w, "stoi") w.odp = .4 end -- leży na brzuchu: chwila na bicie
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or .3) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.odp <= 0 then
				if d < 4.4 and abs(r) < 50 then nowyStan(w, "l3staje") return end
				if d > 4.4 and d < 11 then
					nowyStan(w, "sklad") w.cx, w.cy = cel(w, .85)
					Be.strefa(w.cx, w.cy, 3, 1, sila(w, 28, 35), w, function(X, Y) sypnij(X, Y, 2.2, 18, LISC, 6) Be.fala(X, Y, 2.8, 7.5, 8, sila(w, 13, 17), w) end) return
				end
			end
			if d > 2.6 then w.stan = "idzie" gonKota(w, dx, dy, d > 9 and 6 or 4.6, dt) else w.stan = "stoi" end
		end
	end
	-- sowa: podnosi alarm w całej okolicy, a potem bezszelestnie szybuje po zaznaczonym pasie
	local alarm = 0
	function RU.l3sowa(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l3huka" then
			obrot(w, G.cel(w, dx, dy), 500 * dt)
			if w.t > .4 and not w.bum then
				w.bum = true G.dzwiek("pisk", 1, .75) G.krag(w.x, w.y, 9, .5) G.krag(w.x, w.y, 6, .4)
				for _, q in G.wrogowie do if q.bt and not q.bt.boss and not q.bt.stoi and q.hp > 0 and (q.x - w.x) ^ 2 + (q.y - w.y) ^ 2 < 24 * 24 then q.zly = true end end
			end
			if w.t > .85 then w.bum = nil nowyStan(w, "leci") end
		elseif w.stan == "mierzy" then
			if w.t < .15 then obrot(w, G.kat(dx + G.zx(w, .5), dy + G.zy(w, .5)), 900 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 12.5, 1.1, .6, 0, w) end
			if w.t > .75 then w.bum = nil nowyStan(w, "pikuje") w.sx, w.sy = G.kier(w.rot) w.traf = false end
		elseif w.stan == "pikuje" then
			w.z = max(.5, 2.5 - w.t * 16) G.rusz(w, w.sx * 24 * dt, w.sy * 24 * dt) traf(w, d, w.sx, w.sy, 1.55, 17, 22, 10)
			if w.t > .52 then nowyStan(w, "leci") w.odp = los(1.4, 2.3) end
		else
			w.stan = "leci" w.z += (2.5 + sin(G.czas() * 3 + w.dx) * .2 - w.z) * min(1, dt * 3)
			if not gon then
				-- bez gościa krąży nad domem
				local x, y = w.dx + cos(G.czas() * .5 + w.dy) * 2.4 - w.x, w.dy + sin(G.czas() * .5 + w.dy) * 2.4 - w.y
				w.rot = G.kat(x, y) idz(w, x, y, 2.6, dt) return
			end
			local cz = G.czas()
			if alarm > cz + 60 then alarm = 0 end
			if cz > alarm and d < 24 then alarm = cz + 16 nowyStan(w, "l3huka") return end
			w.odp = max(0, (w.odp or los(.4, 1.2)) - dt) w.str = w.str or (g:NextInteger(0, 1) * 2 - 1)
			local r = math.clamp((d - 6.5) * .5, -1.4, 1.4)
			local x, y = dx / max(d, .1), dy / max(d, .1)
			local vx, vy = x * r - y * w.str, y * r + x * w.str
			w.rot = G.kat(vx, vy) idz(w, vx, vy, 5.8, dt)
			if w.odp <= 0 and d < 10 then nowyStan(w, "mierzy") end
		end
	end
	RU.l3kokon = N.gniazdo

	-- ---------- hrabia Hootula ----------
	local cFI = O.c(PAL.fioletj)
	local function pioro(x, y, a, v, dl, dmg, w, op) local u, s = G.kier(a) local p = { typ = "l3pioro", x = x, y = y, z = 1.3, vx = u * v, vy = s * v, t = 0, dl = dl, dmg = dmg, kto = w, r = .9 } for k, q in op or {} do p[k] = q end if p.typ == "l3pioro" then p.fr = function(q) return floor(G.kat(q.vx, q.vy) / 45 + .5) % 8 end end table.insert(poc, p) end
	-- odpoczynek po ciężkim ataku: dyszy i można go bić
	local function dyszy(w, ile) nowyStan(w, "l3dyszy") w.ileO, w.z, w.pod = ile, 0, nil end
	local function odSrodka(w, x, y) return sqrt((x - w.dx) ^ 2 + (y - w.dy) ^ 2) end
	-- lot po pasie: wspólny dla nalotu i nurkowania w ciemności; prawda, gdy skończył
	local function nurkuje(w, dt, d, v, dl, a, b)
		local x, y = w.x, w.y
		w.z = max(.4, 1.6 - w.t * 6)
		G.rusz(w, w.sx * v * dt, w.sy * v * dt) traf(w, d, w.sx, w.sy, 2.5, a, b, 15)
		if g:NextNumber() < dt * 30 then G.kostka(w.x, w.y, 1, PIERZE[g:NextInteger(1, 3)], 3) end
		return w.t > dl or w.t > .1 and (abs(w.x - x) + abs(w.y - y) < v * dt * .35 or odSrodka(w, w.x, w.y) > 18 and odSrodka(w, w.x, w.y) > odSrodka(w, x, y))
	end
	-- ślizg walca: od miejsca, w którym stoi, przez kotka na drugą stronę
	local function slizg(w, dx, dy, d, dl, za) w.rot = G.cel(w, dx, dy) w.sx, w.sy = G.kier(w.rot) w.ile = math.clamp(d + za, 5, 11) Be.pas(w.x, w.y, w.rot, w.ile, 1.35, dl, 0, w) end
	local ATAK = {}
	-- peleryna: rozrywa ją na boki (bezpiecznie jest na wprost), a zatrzaskuje przed sobą (bezpiecznie jest z boku); w trzeciej fazie nie wiadomo, od czego zacznie
	function ATAK.peler(w, h, fa) h.li, h.i = fa == 1 and { "l3rozchyla", "l3zamyka" } or fa == 2 and { "l3rozchyla", "l3zamyka", "l3zamyka" } or los(0, 1) < .5 and { "l3zamyka", "l3rozchyla", "l3zamyka", "l3rozchyla" } or { "l3rozchyla", "l3rozchyla", "l3zamyka" }, 1 nowyStan(w, h.li[1]) w.bum = nil end
	function ATAK.walc(w, h, fa) nowyStan(w, "l3krok") h.i, h.ile, w.bum = 1, fa == 1 and 3 or 6, nil end
	function ATAK.glowa(w, h, fa) nowyStan(w, "l3glowa") h.i, h.wb = 0, {} G.dzwiek("nawija", 1, .6) end
	function ATAK.hipno(w, h, fa) nowyStan(w, "l3patrzy") h.i, h.ile, w.bum = 0, 1 + fa, nil end
	function ATAK.lot(w, h, fa) nowyStan(w, "l3wzlot") h.ile, h.gora = fa, false G.dzwiek("zryw", 1, .5) end
	function ATAK.cien(w, h, fa) nowyStan(w, "l3wzlot") h.ile, h.gora = fa > 2 and 2 or 1, true G.dzwiek("zryw", 1, .4) end
	function ATAK.chmara(w, h, fa) nowyStan(w, "l3chmara") h.i = 0 end
	function ATAK.mrok(w, h, fa) nowyStan(w, "l3mrok") h.ile, h.i, h.mr = fa + 1, 0, h.nr w.pod, w.z, w.bum = true, 0, nil sypnij(w.x, w.y, 2, 26, PIERZE, 7) G.dzwiek("chaos", .9, .5) end
	-- ściana nietoperzy od brzegu do brzegu z jedną dziurą; najpierw wisi w miejscu, potem leci
	local function sciana(w, a, dziura, stoi)
		local u, v = G.kier(a)
		for i = -8, 8 do
			local x, y = w.x - v * i * 1.6, w.y + u * i * 1.6
			if abs(i - dziura) > 1 and odSrodka(w, x, y) < 21 and not G.wysokie(x, y) then
				if stoi then table.insert(poc, { typ = "l3nietop", x = x, y = y, z = 1.4 + i % 2 * .4, t = 0, dl = stoi, stoi = true, kto = w, fr = function(p) return floor(p.t * 12 + i) % 4 end })
				else pioro(x, y, a, 8.6, 3.1, sila(w, 18, 23), w, { typ = "l3nietop", przez = true, z = 1.4 + i % 2 * .4 }) end
			end
		end
	end
	function RU.l3hrabia(w, dt, dx, dy, d, gon)
		w.t += dt
		-- w przejściu należałby do sąsiedniej, może jeszcze nieodkrytej polany i by zniknął: trzyma się koła wokół środka areny
		local od = odSrodka(w, w.x, w.y)
		if od > 18.5 then w.x, w.y = w.dx + (w.x - w.dx) / od * 18.5, w.dy + (w.y - w.dy) / od * 18.5 end
		local fa = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if not w.fazaB then w.fazaB, w.hr, w.pod, w.bum = fa, { nr = 0, mr = 0 }, nil, nil end
		local h = w.hr or { nr = 0, mr = 0 } w.hr = h
		if fa > w.fazaB then w.fazaB = fa nowyStan(w, "ryczy") w.pod, w.z, w.bum, h.wol, h.po = nil, 0, nil, fa, "mrok" return end
		local st = w.stan
		if st == "ryczy" then
			if h.wol and w.t > .15 and not w.bum then w.bum = true G.dzwiek("wielkie", 1, .8) G.dzwiek("pisk", 1, .4) G.wstrzas(7) G.krag(w.x, w.y, 7, .6) end
			if h.wol and w.t > .8 then N.przywolaj(w, h.wol, h.wol == 2 and "l3sowa" or "l3wilk") h.wol = nil sypnij(w.x, w.y, 3, 26, PIERZE, 9) end
			if w.t > 1.5 then w.bum = nil if h.po then local q = h.po h.po = nil h.nr += 1 ATAK[q](w, h, fa) else nowyStan(w, "stoi") end end
		elseif st == "l3rozchyla" or st == "l3zamyka" then
			local otw = st == "l3rozchyla"
			local pr = h.i == 1 and .74 or .56
			if w.t < .16 then obrot(w, G.cel(w, dx, dy), 700 * dt) if d > 3.8 then local x, y = G.kier(w.rot) G.rusz(w, x * 16 * dt, y * 16 * dt) end
			elseif not w.bum then
				w.bum = true
				for q = -1, 1 do if otw == (q ~= 0) then Be.stozek(w.x, w.y, w.rot + q * 82, otw and 50 or 44, otw and 6 or 6.8, pr - .16, sila(w, 24, 30), w, q < 1 and function(X, Y) G.wstrzas(4) G.dzwiek(otw and "zryw" or "ciecie3", 1, .55) G.dzwiek("szmata", 1, .8) local x, y = G.kier(w.rot) sypnij(X + x * (otw and 0 or 3.4), Y + y * (otw and 0 or 3.4), 3, 12, PIERZE) end) end end
			end
			if w.t > pr + .26 then w.bum = nil h.i += 1 if h.li[h.i] then nowyStan(w, h.li[h.i]) else dyszy(w, .7 + fa * .1) end end
		elseif st == "l3krok" then
			-- walc: raz, dwa, trzy (długo, krótko, krótko), za każdym razem na drugą stronę kotka; na koniec ukłon
			local pr = h.i % 3 == 1 and (fa == 3 and .6 or .72) or .42
			if not w.bum then w.bum = true slizg(w, dx, dy, d, pr, 3) end
			if w.t > pr then w.bum, w.traf = nil, false nowyStan(w, "l3sunie") G.dzwiek("przewrot", .8, .7 + h.i % 3 * .15) end
		elseif st == "l3sunie" then
			G.rusz(w, w.sx * 30 * dt, w.sy * 30 * dt)
			if h.kasa then
				-- ugryzienie: gdy trafi, hrabia odzyskuje trochę życia
				if not w.traf and d < 2.1 and kot.niet <= 0 and kot.anim ~= "zryw" then w.hp = min(w.mhp, w.hp + w.mhp * .012) G.dzwiek("mikstura", 1, .6) G.krag(w.x, w.y, 2.6, .4, cCZE) sypnij(w.x, w.y, 1, 12, { PAL.czerj, PAL.czer }, 6) end
				traf(w, d, w.sx, w.sy, 2.1, 34, 40, 8)
			else traf(w, d, w.sx, w.sy, 1.9, 22, 27, 9) end
			if w.t > w.ile / 30 then
				h.i += 1
				if h.kasa then h.kasa = nil dyszy(w, 1.5) elseif h.i <= h.ile then nowyStan(w, "l3krok") else nowyStan(w, "l3czai") h.cz = fa == 3 and los(.5, 1.15) or .8 end
			end
		elseif st == "l3czai" then
			-- ukłon po tańcu: czeka z dziobem przy ziemi i dopiero skacze
			obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.t > h.cz and not w.bum then w.bum = true w.cx, w.cy = cel(w, .6) Be.strefa(w.cx, w.cy, 3.7, .72, sila(w, 38, 45), w, function(X, Y) sypnij(X, Y, 3, 26, LISC, 8) end) G.dzwiek("pisk", 1, .5) end
			if w.t > h.cz + .2 then w.bum = nil nowyStan(w, "skok") w.x0, w.y0 = w.x, w.y w.rot = G.kat(w.cx - w.x, w.cy - w.y) G.dzwiek("przewrot", 1, .6) end
		elseif st == "skok" then
			if susem(w, .52, 3.4) then G.wstrzas(8) G.dzwiek("wielkie") dyszy(w, fa == 3 and 1.2 or 1.5) end
		elseif st == "l3glowa" then
			-- głowa kręci się w kółko i miota piórami, które wbijają się w ziemię; potem hrabia zwołuje je wszystkie z powrotem do peleryny
			obrot(w, G.cel(w, dx, dy), 140 * dt)
			if h.i < 1 + fa and w.t > .7 + h.i * .44 then
				h.i += 1
				local a, n = G.cel(w, dx, dy), 4 + (fa > 1 and 1 or 0)
				for i = 1, n do
					local b = a + (i - (n + 1) / 2) * 24 + (h.i % 2 == 0 and 12 or 0) local u, v = G.kier(b)
					pioro(w.x + u * 2, w.y + v * 2, b, 13, los(5, 10) / 13, sila(w, 16, 20), w, { po = function(X, Y)
						if w.hp <= 0 or w.stan ~= "l3glowa" and w.stan ~= "l3zwoluje" then return end
						local p = { typ = "l3wbite", x = X, y = Y, z = 0, t = 0, dl = 2.4 + fa * .44 - w.t, stoi = true, kto = w, fr = function(q) return q.dr and floor(q.t * 14) % 2 or 0 end }
						table.insert(poc, p) table.insert(h.wb, p) G.dzwiek("wbita", .35, 1.3)
					end })
				end
				G.dzwiek("strzal", .8, .8) G.dzwiek("szmata", .8, 1.2)
			end
			if w.t > .7 + fa * .44 + .95 then nowyStan(w, "l3zwoluje") w.bum = nil end
		elseif st == "l3zwoluje" then
			if not w.bum then w.bum = true for _, p in h.wb do p.dr = true local x, y = w.x - p.x, w.y - p.y Be.pas(p.x, p.y, G.kat(x, y), sqrt(x * x + y * y), .55, .75, 0, w, nil, { kolor = cFI }) end end
			if w.t > .75 and h.wb then
				for _, p in h.wb do local x, y = w.x - p.x, w.y - p.y pioro(p.x, p.y, G.kat(x, y), 17, sqrt(x * x + y * y) / 17, sila(w, 20, 25), w, { przez = true }) end
				h.wb = nil G.dzwiek("rzut", 1, .6) G.dzwiek("strzal", .9, .6)
			end
			if w.t > 1.7 then w.bum = nil nowyStan(w, "stoi") w.odp = .5 end
		elseif st == "l3patrzy" then
			-- hipnoza: spojrzenia jak snop światła; kogo złapią, ten nie może uciec (chyba że przewrotem), a hrabia już leci go ugryźć
			local co = fa == 3 and .78 or .92
			if h.i < h.ile then
				obrot(w, G.cel(w, dx, dy), (w.t - h.i * co < .22 and 500 or 0) * dt)
				if w.t > h.i * co + .22 then
					h.i += 1
					Be.stozek(w.x, w.y, w.rot, 17, 16, co - .3, sila(w, 12, 16), w, function() G.dzwiek("lod", .7, .6) local x, y = G.kier(w.rot) for i = 3, 15, 3 do G.krag(w.x + x * i, w.y + y * i, i * .28, .3, cFI) end end, { ef = "korzen", kolor = cFI })
				end
			elseif w.t > h.ile * co + .1 then nowyStan(w, "l3kasa") w.bum = nil end
		elseif st == "l3kasa" then
			if not w.bum then w.bum = true slizg(w, dx, dy, d, .72, 2) end
			if w.t > .72 then w.bum, w.traf, h.kasa = nil, false, true nowyStan(w, "l3sunie") G.dzwiek("zryw", 1, .7) end
		elseif st == "l3chmara" then
			-- spod peleryny wylatują nietoperze i ścianą przemierzają arenę: szukać dziury albo przeturlać się przez nie
			local co = 1.25
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 700 * dt) end
			if h.i % 2 == 0 and h.i < fa * 2 and w.t > .3 + h.i / 2 * co then
				-- dziura nigdy nie jest tam, gdzie kotek stoi, ale zawsze da się do niej dobiec
				if h.i == 0 then h.a = w.rot end
				local u, v = G.kier(h.a) local bok = (dy * u - dx * v) / 1.6
				h.dz = floor(math.clamp(bok + (g:NextInteger(0, 1) * 2 - 1) * los(2.5, 4), -6, 6) + .5)
				h.i += 1 sciana(w, h.a, h.dz, .7) G.dzwiek("szmata", 1, .6)
			elseif h.i % 2 == 1 and w.t > .3 + (h.i - 1) / 2 * co + .7 then h.i += 1 sciana(w, h.a, h.dz) G.dzwiek("zryw", 1, .9) end
			if w.t > .3 + fa * co + .5 then dyszy(w, 1.3) end
		elseif st == "l3wzlot" then
			w.z = h.gora and w.t * w.t * 40 or min(1.6, w.t * 4)
			if h.gora and w.t > .55 then nowyStan(w, "l3cien") w.pod, w.bum = true, nil
			elseif not h.gora and w.t > .5 then nowyStan(w, "celuje") w.bum = nil end
		elseif st == "celuje" then
			-- nalot przez całą arenę: pas na ziemi, a potem lot po nim
			w.z = 1.6
			if w.t < .26 then obrot(w, G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)), 1100 * dt)
			elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 26, 2.1, fa == 3 and .55 or .7, 0, w) end
			if w.t > (fa == 3 and .81 or .96) then w.bum = nil nowyStan(w, "l3nurek") w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("zryw", 1, .7) end
		elseif st == "l3nurek" then
			if nurkuje(w, dt, d, 34, .74, 31, 37) then
				h.ile -= 1
				if h.ile > 0 then nowyStan(w, "celuje") else nowyStan(w, "l3wbity") w.ileO = 2.3 w.z = 0 G.wstrzas(8) G.dzwiek("wielkie", 1, 1.2) G.dzwiek("drewno", 1, .7) sypnij(w.x, w.y, 1.6, 22, LISC, 7) end
			end
		elseif st == "l3wbity" or st == "l3dyszy" then if w.t > (w.ileO or 1) then nowyStan(w, "stoi") w.odp = .35 end -- dziób w ziemi albo zadyszka: okno na bicie
		elseif st == "l3cien" then
			-- wysoko nad drzewami; za kotkiem idzie tylko jego cień
			local sto = h.ile > 1 and .95 or 1.35
			if w.t < sto then
				idz(w, dx, dy, d > .4 and 9.6 or 0, dt) if g:NextNumber() < dt * 7 then G.kostka(w.x + los(-1.5, 1.5), w.y + los(-1.5, 1.5), 6, PIERZE[g:NextInteger(1, 3)], 1) end
			elseif not w.bum then w.bum = true Be.strefa(w.x, w.y, 4.3, .7, sila(w, 39, 46), w, function(X, Y) sypnij(X, Y, 3.4, 30, LISC, 9) G.wstrzas(9) G.dzwiek("wielkie") end) end
			if w.t > sto + .45 then w.pod, w.z = nil, 14 nowyStan(w, "l3spada") end
		elseif st == "l3spada" then
			w.z = max(0, 14 * (1 - (w.t / .25) ^ 2))
			if w.t > .25 then w.z, w.bum = 0, nil if w.t > .4 then h.ile -= 1 if h.ile > 0 then nowyStan(w, "l3wzlot") else dyszy(w, 1.7) end end end
		elseif st == "l3mrok" then
			-- północ: gaśnie światło, z ciemności patrzą ślepia; te, które się zaczerwienią, zaraz nadlecą
			local p = h.i == 0 and 1 or .3
			if w.t > p and not w.bum then
				w.bum = true h.i += 1
				-- miejsca w zasięgu wzroku, na samej arenie: od kotka w bok, aż do ściany albo 9,5 klocka
				local mi, a0 = {}, los(0, 360)
				for i = 0, 11 do
					local x, y = G.kier(a0 + i * 30) local q = 1
					while q < 9.5 and odSrodka(w, kot.x + x * q, kot.y + y * q) < 18 and not G.zajete(kot.x + x * (q + 1.6), kot.y + y * (q + 1.6)) do q += .5 end
					if q > 5 and (#mi == 0 or i - mi[#mi].i > 1 and i - mi[1].i < 11) then table.insert(mi, { i = i, x = kot.x + x * q, y = kot.y + y * q }) end
				end
				if #mi == 0 then mi[1] = { x = w.dx, y = w.dy } end
				local ten = table.remove(mi, g:NextInteger(1, #mi)) h.x, h.y = ten.x, ten.y
				while #mi > 2 do table.remove(mi, g:NextInteger(1, #mi)) end
				table.insert(mi, ten)
				for _, q in mi do local jest = q == ten table.insert(poc, { typ = "l3oczy", x = q.x, y = q.y, z = .6, t = 0, dl = jest and 1.35 or .95, stoi = true, fr = function(p_) return (p_.t < .18 or not jest and p_.t > .8) and 0 or jest and p_.t > .5 and 2 or 1 end }) end
				w.x, w.y = h.x, h.y h.p = w.t G.dzwiek("pisk", .8, .5)
			end
			if w.bum and h.p and w.t > h.p + .5 then h.p = nil h.k = w.t w.rot = G.kat(kot.x + G.zx(w, .45) - w.x, kot.y + G.zy(w, .45) - w.y) Be.pas(w.x, w.y, w.rot, 21, 2.1, .8, 0, w) end
			if h.k and w.t > h.k + .8 then h.k = nil w.pod, w.bum = nil, nil nowyStan(w, "l3mnurek") w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("zryw", 1, .7) end
		elseif st == "l3mnurek" then
			if nurkuje(w, dt, d, 34, .6, 29, 35) then
				h.ile -= 1 w.z = 0
				if h.ile > 0 then nowyStan(w, "l3mrok") w.pod = true sypnij(w.x, w.y, 1.6, 12, PIERZE, 5) else nowyStan(w, "l3wbity") w.ileO = 2.6 G.wstrzas(8) G.dzwiek("wielkie", 1, 1.2) G.dzwiek("drewno", 1, .7) sypnij(w.x, w.y, 1.6, 22, LISC, 7) end
			end
		else
			w.z, w.pod = 0, nil
			if not gon then return true end
			w.odp = max(0, (w.odp or .8) - dt)
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.odp <= 0 then
				-- losuje atak; nigdy ten sam dwa razy z rzędu
				h.nr += 1
				local l = { { "peler", d < 7 and 3 or .5 }, { "walc", d < 9 and 2 or 1 }, { "glowa", d > 5 and 1.7 or 1 }, { "hipno", d > 4 and 1.7 or 1 }, { "lot", d > 6 and 1.9 or 1.1 }, { "chmara", fa > 1 and 1.4 or 0 }, { "cien", fa > 1 and 1.6 or 0 }, { "mrok", fa > 1 and h.nr - h.mr > 6 and 2.5 or 0 } }
				local suma, q = 0, nil
				for _, e in l do if e[1] == h.ost then e[2] = 0 elseif e[1] == h.ost2 then e[2] *= .4 end suma += e[2] end
				local x = los(0, suma)
				for _, e in l do x -= e[2] if x <= 0 and e[2] > 0 then q = e[1] break end end
				q = q or "peler" h.ost2, h.ost = h.ost, q w.bum, h.kasa = nil, nil
				ATAK[q](w, h, fa) return
			end
			if d > 3.8 then w.stan = "idzie" gonKota(w, dx, dy, 4.4 + fa * .5, dt) else w.stan = "stoi" end
		end
	end
	L.ATAK = ATAK -- do prób: wywołanie wybranego ataku
end

-- ---------- który obrazek ----------
local function uderz(t, p) return t < p and min(2, floor(t / p * 3)) or min(5, 3 + floor((t - p) / .08)) end
local HR = { l3rozchyla = "rozch", l3zamyka = "zamyk", l3krok = "krok", l3sunie = "sunie", l3czai = "uklon", l3dyszy = "hu", l3glowa = "glowa", l3zwoluje = "wicher", l3patrzy = "hipno", l3kasa = "kasa", l3chmara = "wicher", l3nurek = "nurek", l3mnurek = "nurek", l3wbity = "wbity", l3wzlot = "lot", l3spada = "nurek", celuje = "lot", ryczy = "ryczy", skok = "skok", idzie = "idzie" }
function L.rysuj(w, duszek, czas, r)
	if w.pod then return nil end
	local ty, st, t = w.typ, w.stan, w.t
	local an, f = "stoi", floor(czas * 4 + w.faza) % 4
	if ty == "l3hrabia" then
		-- pokonany: osłania się przed świtem, kurczy się pod peleryną, a na końcu wychodzi spod niej sowiątko
		if st == "l3swit" then
			f = t < .95 and floor(t * 8) % 2 or t < 1.35 and 2 + floor(t * 12) % 2 or 4 + floor(t * 14) % 2
			local k = t < 1.35 and 0 or min(4, floor((t - 1.35) / .09))
			return duszek(`l3hswit{r}{f}{k}`, W.hrabia, r * 22.5, "swit", f, nil, 2.75 - k * .36)
		elseif st == "l3kupka" then f = t < .45 and floor(t * 4) % 2 or t < 1 and 2 + floor(t * 9) % 2 or min(5, 4 + floor((t - 1) / .12)) return duszek("l3hkupka" .. f, W.plaszcz, f)
		elseif st == "l3maly" then f = floor(t * 16) % 4 return duszek(`l3hmaly{r}{f}`, W.sowiatko, r * 22.5, f) end
		an = HR[st] or "stoi"
		if an == "idzie" then f = floor(w.faza * .7) % 8
		elseif an == "rozch" or an == "zamyk" then f = uderz(t, w.hr and w.hr.i == 1 and .74 or .56)
		elseif an == "krok" then f = min(2, floor(t / .12))
		elseif an == "hipno" then f = floor(czas * 7) % 4
		elseif an == "hu" then f = floor(czas * 3) % 2
		elseif an == "glowa" then f = floor(t * 12) % 8
		elseif an == "skok" then f = t < .26 and 0 or 1
		elseif an == "lot" or an == "wicher" then f = floor(czas * (an == "lot" and 8 or 12)) % 4
		elseif an == "wbity" or an == "ryczy" or an == "sunie" or an == "uklon" or an == "kasa" then f = floor(czas * 7) % 2 else f = 0 end
		local ok = w.fazaB == 3 and 2 or nil
		return duszek(`l3h{an}{r}{f}{ok or ""}`, W.hrabia, r * 22.5, an, f, ok)
	elseif ty == "l3wilk" then
		if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8 elseif st == "sklad" or st == "skok" then an, f = st, 0 elseif st == "l3wyje" then an, f = "wyje", floor(czas * 6) % 2 end
		return duszek(`l3w{an}{r}{f}`, W.wilk, r * 22.5, an, f)
	elseif ty == "l3jez" then
		if st == "idzie" then an, f = "idzie", floor(w.faza) % 8 elseif st == "l3jezy" then an, f = "jezy", min(2, floor(t / .24)) elseif st == "l3kula" then an, f = "kula", floor(t * 6) % 4 elseif st == "l3toczy" then an, f = "kula", floor(t * 16) % 4 end
		return duszek(`l3j{an}{r}{f}`, W.jez, r * 22.5, an, f)
	elseif ty == "l3pajak" or ty == "l3pajaczek" then
		local maly = ty == "l3pajaczek"
		if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 4 elseif st == "sklad" then an, f = "gryzie", 0 elseif st == "gryzie" then an, f = "gryzie", 1 elseif st == "l3wisi" or st == "l3wspina" or st == "l3spada" and t < .25 then an, f = "wisi", floor(czas * 2 + w.dx) % 2 end
		return duszek(`l3p{maly and "m" or ""}{an}{r}{f}`, W.pajak, r * 22.5, an, f, maly and .9 or 1.5, maly)
	elseif ty == "l3borsuk" then
		if st == "idzie" then an, f = "idzie", floor(w.faza) % 8 elseif st == "rzuca" then an, f = "rzuca", t < .42 and min(2, floor(t / .14)) or 3 elseif st == "bije" then an, f = "bije", uderz(t, .55) end
		return duszek(`l3b{an}{r}{f}`, W.borsuk, r * 22.5, an, f)
	elseif ty == "l3mis" then
		if st == "idzie" then an, f = "idzie", floor(w.faza * .6) % 8 elseif st == "sklad" then an, f = "staje", 0 elseif st == "l3staje" then an, f = "staje", min(2, floor(t / .2)) elseif st == "l3tuli" then an, f = "tuli", t < .12 and 0 or 1 elseif st == "skok" then an, f = "skok", 0 elseif st == "l3lezy" then an, f = "lezy", floor(czas * 3) % 2 end
		return duszek(`l3m{an}{r}{f}`, W.mis, r * 22.5, an, f)
	elseif ty == "l3sowa" then
		an, f = "leci", floor(czas * 7 + w.dx) % 4
		if st == "pikuje" then an, f = "pika", 0 elseif st == "l3huka" then an, f = "huka", floor(czas * 7) % 2 end
		return duszek(`l3s{an}{r}{f}`, W.sowa, r * 22.5, an, f)
	end
	local fk, z = w.drzy and w.drzy > 0 and floor(czas * 16) % 4 or 0, w.hp < w.mhp * .5 and 2 or 1
	return duszek(`l3k{fk}{z}`, W.kokon, fk, z)
end
-- co policzyć zawczasu, gdy kotek jedzie do lasu
function L.zadania(l, duszek)
	for r = 0, 15 do
		local function dod(kl, f, sk, ...) local op = { ... } for an, n in sk do for i = 0, n - 1 do table.insert(l, function() duszek(`{kl}{an}{r}{i}`, f, r * 22.5, an, i, table.unpack(op)) end) end end end
		dod("l3w", W.wilk, { idzie = 8, sklad = 1, skok = 1 }) dod("l3j", W.jez, { idzie = 8, jezy = 3, kula = 4 })
		dod("l3p", W.pajak, { idzie = 4, gryzie = 2, wisi = 2 }, 1.5, false) dod("l3b", W.borsuk, { idzie = 8, rzuca = 4, bije = 6 })
		dod("l3m", W.mis, { idzie = 8, staje = 3, tuli = 2, skok = 1, lezy = 2 }) dod("l3s", W.sowa, { leci = 4, pika = 1 })
	end
end

-- ---------- haki: cienie z góry, północ i świetliki ----------
local noc, nocT = 0, 0
function L.czysc() noc = 0 end
function L.zginal(w) if w.sidla then for _, p in w.sidla do p.dl = min(p.dl, p.t + .1) end w.sidla = nil end end
function L.podloga(ekran)
	if not NN then return end
	local cz = NN.G.czas()
	local dt = math.clamp(cz - nocT, 0, .1) nocT = cz
	local ciemno, swit = false, nil
	for _, w in NN.G.wrogowie do
		local st = w.stan
		if w.typ == "l3hrabia" and w.hp > 0 and MROK[st] then ciemno = true end
		if w.typ == "l3hrabia" and w.kona and w.swit then swit = w end
		if w.hp > 0 and (st == "pod" and w.typ == "l3pajak" or st == "l3cien") then
			local X, Y = ekran(w.x, w.y) local ro = st == "pod" and 1.1 + sin(cz * 6) * .1 or 2.2 + min(1, w.t) * .9
			O.krag(X, Y, ro, 1, cINK) if st == "l3cien" then O.krag(X, Y, ro * .7, 1, cINK) end
		end
	end
	-- świt po walce: snop światła pada na hrabiego i rozlewa się na cały las
	if swit then noc = 0 local e = swit.swit local X, Y = ekran(swit.x, swit.y) if e < 1 then O.noc(X, Y, 3.4 + e * e * 30, min(1, (1 - e) * 1.6) * .8, cINK) end O.krag(X, Y, min(7, 3 + e * 8), 0, cZLO) return end
	noc = math.clamp(noc + (ciemno and dt * 2.4 or -dt * 2), 0, 1)
	if noc <= 0 then return end
	local kot = NN.kot
	local X, Y = ekran(kot.x, kot.y)
	if abs(X - O.cx - O.FW / 2) > 260 then X, Y = O.cx + O.FW / 2, O.cy + O.FH / 2 end
	O.noc(X, Y, 14 - 7.6 * noc, noc, cINK)
	-- ostrzeżenia mają być widoczne także po ciemku
	for _, s in NN.Be.strefy do local a, b = ekran(s.x, s.y) if s.ks == "st" then O.luk(a, b, s.rot, s.luk, s.od, s.ro, s.t / s.dl, s.kolor or cCZE) elseif s.ks == "pas" then O.tor(a, b, s.rot, s.od, s.ro, s.sz, s.t / s.dl, s.kolor or cCZE) else O.krag(a, b, s.ro, s.t / s.dl, s.kolor or cCZE) end end
	for _, f in NN.Be.fale do local a, b = ekran(f.x, f.y) O.krag(a, b, f.r, 0, cCZE) end
end
function L.duszki(dodaj, duszek, czas)
	if not NN then return end
	local kot = NN.kot
	local a, b = floor(kot.x / 9), floor(kot.y / 9)
	for i = a - 2, a + 2 do for j = b - 2, b + 2 do
		local z = (i * 73 + j * 151) % 97
		local bl = sin(czas * (.7 + z % 5 * .13) + z)
		if z % 3 > 0 and bl > .1 then dodaj(duszek("l3fl" .. (bl > .6 and 1 or 0), W.swietlik, bl > .6 and 1 or 0), { x = i * 9 + z % 8 + sin(czas * .6 + z) * 1.6, y = j * 9 + z % 7 + cos(czas * .5 + z) * 1.6 }, 1.4 + sin(czas * 1.1 + z) * .6) end
	end end
end

-- ---------- wejście hrabiego: gaśnie światło, w dziupli otwierają się ślepia, wylatuje, ląduje w pelerynie i dopiero ją rozkłada ----------
L.SCENKI = { l3hrabia = { dl = 4.3, im = 2.65, f = function(w, t, N)
	local G = N.G
	local x0, y0 = w.dx - 11.6, w.dy + 7
	if t < 1.35 then
		w.pod, w.stan, w.x, w.y, w.z = true, "l3mrok", x0, y0, 0
		if t > .1 and N.raz("gas") then G.dzwiek("chaos", .7, .5) end
		if t > .45 and N.raz("oczy") then table.insert(G.poc(), { wy = true, typ = "l3oczy", x = x0, y = y0, z = 1.6, t = 0, dl = .9, stoi = true, fr = function(q) return q.t < .2 and 0 or q.t > .62 and 2 or 1 end }) G.dzwiek("pisk", .9, .45) end
	elseif t < 2.05 then
		local e = (t - 1.35) / .7
		w.pod, w.stan, w.t = nil, "l3nurek", 0
		w.x, w.y, w.z = x0 + (w.dx - x0) * e, y0 + (w.dy - y0) * e, sin(e * pi) * 3.4 + 1.2 * (1 - e) w.rot = G.kat(w.dx - x0, w.dy - y0)
		if N.raz("lot") then G.dzwiek("zryw", 1, .5) N.pyl(x0, y0, 1.4, 20, PIERZE, 6, 2) end
	elseif t < 2.65 then
		w.x, w.y, w.z, w.rot, w.stan = w.dx, w.dy, 0, 45, "stoi"
		if N.raz("lad") then G.dzwiek("uderzenie", 1, .6) G.wstrzas(6) G.krag(w.x, w.y, 4, .4) N.pyl(w.x, w.y, 2, 22, LISC, 6) end
	else w.x, w.y, w.z, w.rot = w.dx, w.dy, 0, 45 N.ryk(w, "ryk", .9) if N.raz("pi") then G.dzwiek("pisk", 1, .4) N.pyl(w.x, w.y, 3, 26, PIERZE, 8, 2) end end
end } }

-- ---------- koniec hrabiego: wschodzi słońce, a bez peleryny i nocy zostaje z niego sowiątko z monoklem ----------
L.SMIERC = { l3hrabia = { dl = 4.1, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.swit = min(1, t / 3.6)
	-- zatacza się w bok, żeby napisy nagród nie zasłoniły tego, co z niego zostanie
	if N.raz("bok") then
		local n, naj = -1, -1 for q = -1, 1, 2 do local s = 0 while s < 5 and not NN.G.zajete(w.sx + q * (s + 1), w.sy + q * (s + 1)) do s += .5 end s += (NN.kot.x + NN.kot.y - w.sx - w.sy) * q > 0 and 0 or 1 if s > naj then n, naj = q, s end end
		w.bokS, w.bokN = n, min(4.4, naj)
	end
	local s = w.bokS * w.bokN * (1 - (1 - min(1, max(0, t - .25) / 1.1)) ^ 2)
	local mx, my = w.sx + s, w.sy + s
	if t < 1.75 then
		w.x, w.y, w.z, w.rot, w.stan, w.t = mx + (t < 1.35 and sin(t * 60) * .06 or 0), my, t < 1.35 and abs(sin(max(0, t - .25) * 8.5)) * .35 or 0, 45, "l3swit", t
		if N.raz("swit") then G.dzwiek("g_dzwon", .9, 1.3) G.dzwiek("g_pteroR", 1, .7) G.wstrzas(4) end
		if N.raz("dym" .. floor(t / .09)) then N.pyl(w.x, w.y, 1.3, 2, { PAL.popielb, PAL.papier, PAL.blyskj }, 3, 2.5) end
		if N.raz("syk" .. floor(t / .45)) then G.dzwiek("ogien", .5, 1.3) N.pyl(w.x, w.y, 1.2, 5, PIERZE, 5, 2.4) end
		if t > 1.35 and N.raz("kurczy") then G.dzwiek("g_ptero", .9, 1.5) end
	elseif t < 3 then
		w.x, w.y, w.z, w.stan, w.t = mx, my, 0, "l3kupka", t - 1.75
		if N.raz("puf") then
			G.dzwiek("g_lopot", 1.2, .9) G.dzwiek("pyk", 1, .7) G.wstrzas(6) G.krag(w.x, w.y, 4, .5, cZLO) N.pyl(w.x, w.y, 1.6, 34, PIERZE, 8, 1)
			-- nietoperze uciekają na wszystkie strony
			for i = 0, 8 do local a = i * 2 * pi / 9 table.insert(G.poc(), { wy = true, typ = "l3nietop", x = w.x + cos(a), y = w.y + sin(a), z = 1.5 + i % 3 * .7, vx = cos(a) * 26, vy = sin(a) * 26, t = 0, dl = .8, dmg = 0, kto = w, przez = true, r = .1 }) end
		end
		if t > 2.2 and N.raz("rusza" .. floor(t / .22)) and t < 2.75 then G.dzwiek("szmata", .7, 1.3) end
		if t > 2.75 and N.raz("hu") then G.dzwiek("g_sowa", 1, 1.8) end
	else
		-- odlatuje zygzakiem, a peleryna zostaje na ziemi
		local e = t - 3
		if N.raz("lot") then G.dzwiek("g_skrzydelka", 1, 1.2) N.pyl(w.x, w.y, .8, 8, { PAL.popielb, PAL.papier }, 5, 1.5) table.insert(G.poc(), { wy = true, typ = "l3plaszcz", x = mx, y = my, z = 0, t = 0, dl = 1.2 * .3, stoi = true, kto = w, fr = function() return 0 end }) end
		w.stan, w.t, w.rot = "l3maly", e, 45 + w.bokS * 45 + sin(e * 7) * 25
		w.x, w.y, w.z = mx + w.bokS * (e * 3 + sin(e * 7) * .8), my + w.bokS * (e * 3 - sin(e * 7) * .8), .5 + e * e * 5
		if t > 3.98 then w.x, w.y, w.z, w.swit = w.sx, w.sy, 40, nil end
	end
end } }

-- ---------- kot z zadaniem: drwal, który zgubił siekierę Brendę ----------
L.MOWA = {
	kot = "l3drwal", n = "CHOPS",
	nowe = "Spiders took my axe!\nHer name is BRENDA.\nShe is very sensitive.", ma = "Try the web hollow,\nfar south east.\nBRENDA hates cobwebs.", gotowe = "BRENDA! Did they hurt you?\nPsst: the log wall behind\nmy camp sounds hollow.", koniec = "BRENDA says thank you.\nShe also says: timber.",
	ile = function() return require(script.Parent.Kampania).st.l3siek and 1 or 0 end, trzeba = 1, zl = 2600, exp = 2000,
	rzecz = { k = "l3siek", tab = "BRENDA THE AXE", n = "BRENDA FOUND", m = W.brenda }, nag = "zbrojaz", jak = 4,
}
L.KOT = { "l3drwal", function(fut) return { fut = fut("bury"), stroj = { t = PAL.czer, n = PAL.portki, b = PAL.skora, szal = PAL.czerc },
	-- koszula w kratę, szelki i klamra
	tulow = function(b) for i = 0, 2 do b:m(0, -2.95, .5 + i * 2.1, 6.8, .4, .8, PAL.czerc) end for q = -1, 1 do b:m(q * 2.1, -3, 0, .8, .45, 6.4, PAL.latarnia) end for q = -1, 1, 2 do b:m(q * 2.3, -3.3, 0, 1.2, .5, 6.8, PAL.skora) end b:m(0, -3.4, -.3, 2, .5, 1.6, PAL.zloto) end,
	-- wełniana czapka z pomponem, krzaczaste brwi, broda i ołówek za uchem
	glowa = function(h) h:m(0, .3, 10.4, 15.6, 13.4, 2.2, PAL.guzik) h:m(0, .4, 12.6, 13.6, 11.6, 2, PAL.czer) h:m(0, .5, 14.6, 9.6, 8.4, 1.4, PAL.czer) h:m(0, .5, 16, 3.6, 3.6, 2.8, PAL.papier)
		for q = -1, 1, 2 do h:m(q * 3.9, -6.5, 6.6, 4, .8, 1.3, PAL.buryp) end
		h:m(0, -6.2, -1.4, 9.6, 1.6, 2.4, PAL.buryp) h:m(0, -6.4, -3.2, 6.4, 1.6, 2.2, PAL.buryp) h:m(0, -6.6, -4.4, 3.2, 1.4, 1.6, PAL.buryp) h:m(7.9, -3, 7.6, .8, 5, .9, PAL.zloto) h:m(7.9, -5.7, 7.6, .7, .6, .8, INK) end,
} end }
return L
