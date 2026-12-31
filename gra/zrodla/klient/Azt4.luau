--!native
--!optimize 2
-- Kraina ruin 4: dymiąca góra (SMOKING MOUNTAIN).
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local M, Ok = require(script.Parent.Azt4m), require(script.Parent.Azt4o)
local L = { RU = {}, T = {}, POC = {}, SCENKI = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
L.N, L.MO, L.MAPA, L.WAGA = "SMOKING MOUNTAIN", 7.2, "a4spod", { 4.9, 3.05 }
L.OTOCZ, L.TEREN, L.MINI = Ok.OTOCZ, Ok.TEREN, Ok.MINI
-- ---------- losowa mapa ----------
L.LOSUJ = { gr = { r = 5, p = 3, b = 3, o = 3, s = 3, e = 3, f = 3, g = 2 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 3, jez = 0, bagno = 7 }
L.ODC = { PAL.a4law, .16, .96 }
-- krater: popiół z bazaltowymi płytami, szlak z jasnych kamieni, między skałami lawa
L.KRAJ = {
	rozstaw = 3.9, prog = 3.6,
	zie = function(x, y, q)
		if q.r then
			local r = q.r
			if r > 19.4 then return q.k == 1 and "a4baz" or "a4bazc", 0 end
			if r > 18 then return "a4lawc", 1 end
			if r > 17 then return "a4bazj", 1 end
			-- na dnie krateru kocia łapa z jaśniejszego bazaltu
			local X, Y = (q.dx + q.dy) * .7071, (q.dy - q.dx) * .7071
			local pod = (X / 5.4) ^ 2 + ((Y + 4.6) / 6) ^ 2 < 1
			for i = -1.5, 1.5 do local a, b = X - i * 4.6, Y - 7 + abs(i) * 2.2 if (a / 1.8) ^ 2 + (b / 3.2) ^ 2 < 1 then pod = true end end
			if pod then return q.k == 1 and "a4sc" or "a4pop", 1 end
			return q.k == 1 and "a4bazj" or "a4baz", 1
		end
		if q.mokro then return "a4bazc", 0 end
		if q.sz < 1.8 then return q.k == 1 and "a4sc" or "a4pop", 1 end
		if q.sz < 2.6 and (floor(x) + floor(y)) % 3 == 0 then return "a4lawc", 1 end
		if q.rd then
			local r = q.rd
			if r < 2 then return "a4lawc", 1 elseif r > 4 and r < 5 or r > 10 and r < 11 then return "a4bazj", 1 end
		end
		if q.s > .42 then return q.k == 1 and "a4baz" or "a4bazc", 0 end
		return q.k == 1 and "a4popc" or "a4baz", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "a4bazc" or "a4obsc" end,
	woda = { "a4law", "a4law", "a4law", "a4lawj" }, brzeg = { "pumeks", .06, "okruchy", .1 }, naWodzie = { { "glazl", .03 } },
	sciany = { { "misa", 12, 12 }, { "komin", 8, 12 }, { "slupy", 8, 10 }, { "glaz", 10, 8 }, { "gejzer", 4, 18 } },
	luz = { { "zyla", 26, 5 }, { "popiol", 24, 3 }, { "okruchy", 20, 3 }, { "znak", 6, 10 }, { "trawka", 14, 3 } },
	jezioro = {},
	arena = { tyl = { "posag" }, mur = { { "misa", 4 }, { "lapa", 2 } }, luz = { { "popiol", 4 } } },
	duza = { tyl = { "posag" }, mur = { { "misa", 2 }, { "slupy", 2 }, { "komin", 2 } }, luz = { { "zyla", 4 }, { "znak", 2 } } },
	tematy = {
		{ tyl = { "posag" }, mur = { { "misa", 2 }, { "dzwont", 1 }, { "dzbany", 1 } } }, -- święte miejsce góry
		{ mur = { { "komin", 3 }, { "gejzer", 2 } }, luz = { { "zyla", 5 }, { "popiol", 4 } } }, -- kominki
		{ mur = { { "lapa", 2 }, { "glaz", 2 } }, luz = { { "popiol", 5 } } }, -- łapy wystające ze skały
		{ mur = { { "slupy", 5 } }, luz = { { "pumeks", 3 } } }, -- bazaltowe słupy
		{ tyl = { "kuznia" }, mur = { { "beczki", 1 }, { "stolo", 1 }, { "glaz", 1 } } }, -- kuźnia
		{ mur = { { "spalone", 4 }, { "zebra", 1 }, { "czaszka", 1 } }, luz = { { "popiol", 6 } } }, -- spalony gaj
	},
}

-- ---------- lista (opis pól w Bestiach) ----------
local LA, LJ, LB, LC, LR = PAL.a4law, PAL.a4lawj, PAL.a4lawb, PAL.a4lawc, PAL.a4lawr
L.T = {
	a4chili = { n = "HOT HEAD", hp = 122, exp = 70, zl = { 19, 30 }, r = .8, wys = 2.6, pas = 3.6, prog = 8, hoj = 1, od = 22, go = 40, re = .2, glos = { "zryw", .5, 1.3 }, odr = .7, zyw = 40, kol = { LA, LC, PAL.a4kak } },
	a4gornik = { n = "COAL MINOR", hp = 112, exp = 64, zl = { 17, 27 }, r = .75, wys = 2.5, pas = 3.4, prog = 8, hoj = 1, od = 23, go = 38, re = .25, glos = { "grzeb", .5, 1.4 }, odr = .8, zyw = 20, kol = { PAL.a4weg, PAL.a4sia, PAL.a4lus } },
	a4kaktus = { n = "FREE HUGGER", hp = 236, exp = 104, zl = { 26, 41 }, r = 1, wys = 3.2, pas = 4.4, prog = 11, hoj = 2, od = 21, go = 38, re = .3, glos = { "g_liscie", .6, 1.2 }, odr = .2, panc = 15, kol = { PAL.a4kak, PAL.a4kakj, PAL.a4kakc, PAL.papier } },
	a4salam = { n = "MAGMANDER", hp = 150, exp = 86, zl = { 21, 34 }, r = .95, wys = 1.4, pas = 2.4, prog = 9, hoj = 1, od = 23, go = 38, re = .3, glos = { "g_syk", .6, .8 }, odr = .4, zyw = 70, panc = 10, kol = { PAL.a4baz, LA, LJ } },
	a4kopiec = { n = "BURPING VENT", hp = 560, exp = 168, zl = { 46, 72 }, r = 1.5, wys = 2.5, pas = 4, prog = 99, hoj = 2, od = 19, go = 21, re = 0, odr = 0, zyw = 60, stoi = true, dud = true, rodzi = "a4iskra", kon = "PARDON ME", kol = { PAL.a4baz, PAL.a4bazj, LA, PAL.a4sia } },
	a4iskra = { n = "EMBERLING", hp = 36, exp = 13, zl = { 3, 7 }, r = .55, wys = 1.3, pas = 2, prog = 5, hoj = 0, od = 24, go = 40, re = .1, glos = { "ogien", .3, 1.7 }, zyw = 80, kol = { LA, LJ, LB } },
	a4gar = { n = "PRESSURE COOKER", hp = 270, exp = 118, zl = { 30, 46 }, r = 1.1, wys = 2.6, pas = 3.8, prog = 12, hoj = 2, od = 22, go = 40, re = .3, glos = { "puszka", .6, .8 }, odr = .25, panc = 25, zyw = 30, dud = true, kol = { PAL.a4pop, PAL.a4bazj, LA, PAL.a4par } },
}
-- garnek chodzi tylko po ostatnim poziomie: uczy, czym jest ciśnienie, zanim kotek dojdzie do góry
L.KTO = { r = "a4gornik a4gornik a4chili", p = "a4chili a4chili", b = "a4gar a4gornik a4gornik", o = "a4salam a4gornik a4chili", s = "a4salam a4salam", e = "a4kaktus a4chili", f = "a4gar a4salam a4chili", g = "a4kaktus a4gar", N = "a4kopiec" }
L.STANY = { "a4gryzie", "a4zieje", "a4panika", "a4dysze", "a4rzuca", "a4kwas", "a4glosuje", "a4kilof", "a4tuli", "a4rumieni", "a4smutny", "a4pluje", "a4nurkuje", "a4skok", "a4hop", "a4gwizdze", "a4pusty" }

-- ---------- ruch: N = narzędzia z Bestii ----------
local RU = L.RU
local widz, G_, Be_ = nil, nil, nil
local OGN, POPI = { LA, LJ, LR }, { PAL.a4pop, PAL.a4popc, PAL.a4bazj }
local g = Random.new()
local LONT = 1.75 -- ile pali się lont
local Bo = require(script.Parent.Azt4b)
for _, s in Bo.STANY do table.insert(L.STANY, s) end
function L.start(N)
	Bo.start(N, L.RU)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij, poc = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij, N.poc
	local cLA, cLJ, cRO, cPA = O.c(LA), O.c(LJ), O.c(PAL.aztroz), O.c(PAL.papier)
	G_, Be_, widz = G, Be, N.kot
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	local function odpocznij(w, dt, o) w.odp = max(0, (w.odp or o or 0) - dt) return w.odp <= 0 end
	L.stan_, L.odpocznij_ = stan, odpocznij

	-- papryczka: odgryza kawałek siebie, zieje ogniem i w panice biega w kółko, kapiąc żarem. Potem dyszy i można ją bić
	function RU.a4chili(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a4gryzie" then
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.t > .42 and w.kro == 0 then w.kro = 1 G.dzwiek("g_p4blask", .5, 1.6)
				Be.stozek(w.x, w.y, w.rot, 54, 5.6, .5, sila(w, 15, 20), w, function(X, Y) G.dzwiek("ogien", 1, 1.1) for i = 1, 4 do local x, y = G.kier(w.rot + (i - 2.5) * 13) sypnij(X + x * i * 1.2, Y + y * i * 1.2, .8, 5, OGN, 7) end if w.stan == "a4gryzie" then stan(w, "a4zieje") end end, { ef = "ogien", od = .5, kolor = cLA }) end
			if w.t > 1.3 then stan(w, "a4zieje") end
		elseif w.stan == "a4zieje" then if w.t > .4 then stan(w, "a4panika") w.bieg, w.kap = los(0, 1) < .5 and 1 or -1, 0 G.dzwiek("g_piskK", .7, 1.4) end
		elseif w.stan == "a4panika" then
			-- kółka wokół kotka, za każdym razem trochę szersze
			local q, z = w.bieg, (3 + w.t * .8 - d) * .5 local a, b = -dy * q - dx * z, dx * q - dy * z
			obrot(w, G.kat(a, b), 720 * dt) idz(w, a, b, 8.4, dt) w.faza += dt * 9 w.kap -= dt
			if w.kap <= 0 then w.kap = .3 Be.kaluza(w.x, w.y, .85, 1.7, { dmg = sila(w, 5, 7), ef = "ogien", kolor = cLA }) end
			if w.t > 1.9 then stan(w, "a4dysze") end
		elseif w.stan == "a4dysze" then if w.t > 1.3 then stan(w, "stoi") w.odp = los(.7, 1.4) end
		elseif gon then
			local got = odpocznij(w, dt, .3) obrot(w, G.cel(w, dx, dy), 380 * dt)
			if got and d < 4.6 then stan(w, "a4gryzie") G.dzwiek("wezel", .6, 1.5) return end
			if d > 2 then w.stan = "idzie" gonKota(w, dx, dy, 6.4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- chochlik: rzuca dynamit z długim lontem i zatyka uszy. Kto nadepnie na iskrę, gasi lont; z bliska macha kilofem
	function RU.a4gornik(w, dt, dx, dy, d, gon)
		w.t += dt
		local b = w.bomba
		if b then
			b.t += dt
			if b.t >= 0 and not b.s then
				b.p = { typ = "a4dyn", x = b.x, y = b.y, z = 0, t = 0, dl = LONT, stoi = true, fr = function() return 8 end } table.insert(poc, b.p)
				b.s = Be.strefa(b.x, b.y, 3, LONT, sila(w, 25, 32), w, function(X, Y) sypnij(X, Y, 2.4, 22, OGN, 9) sypnij(X, Y, 1.6, 10, POPI, 6) G.dzwiek("wielkie", .8, 1.3) G.wstrzas(4) G.krag(X, Y, 3.4, .35, cLJ) end, cLA, "ogien") G.dzwiek("g_syk", .7, 1.6)
			elseif b.s and b.t < LONT - .12 then
				local a, q = L.lont(b.x, b.y), 3.4 * (1 - b.t / LONT) + .7 local x, y = b.x + cos(a) * q, b.y + sin(a) * q
				if (w.x + dx - x) ^ 2 + (w.y + dy - y) ^ 2 < 1 then
					local i = table.find(Be.strefy, b.s) if i then table.remove(Be.strefy, i) end b.p.t = b.p.dl w.bomba = nil
					sypnij(x, y, .4, 8, POPI, 4) G.dzwiek("g_syk", .9, .8) G.dzwiek("pyk", .8, .8) stan(w, "a4kwas") return
				end
			end
			if b.t > LONT then w.bomba = nil end
		end
		if w.stan == "a4rzuca" then
			obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.t > .55 and w.kro == 0 then
				w.kro = 1 local X, Y = w.x + dx + G.zx(w, .45), w.y + dy + G.zy(w, .45) w.bomba = { x = X, y = Y, t = -.6 } G.dzwiek("rzut", .7, 1.1)
				table.insert(poc, { typ = "a4dyn", x = w.x, y = w.y, z = 2.4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .6 })
			end
			if w.t > .8 then stan(w, "a4glosuje") end
		elseif w.stan == "a4glosuje" then if not w.bomba then stan(w, "stoi") w.odp = los(1, 1.8) end
		elseif w.stan == "a4kwas" then if w.t > 1.5 then stan(w, "stoi") w.odp = .5 end -- ktoś zepsuł mu wybuch
		elseif w.stan == "a4kilof" then
			if w.t < .2 then obrot(w, G.cel(w, dx, dy), 300 * dt) elseif w.kro == 0 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 3, .7, .3, sila(w, 13, 18), w, function() G.dzwiek("grzeb", .7, 1.2) end, { od = .3 }) end
			if w.t > .85 then stan(w, "stoi") w.odp = los(.6, 1) end
		elseif gon then
			local got = odpocznij(w, dt, los(.2, 1.4)) obrot(w, G.cel(w, dx, dy), 340 * dt)
			if got and d < 2.7 then stan(w, "a4kilof") return end
			if got and d < 11 and not w.bomba then stan(w, "a4rzuca") G.dzwiek("wezel", .5, 1.3) return end
			if d > 6.5 or got and d > 2.4 then w.stan = "idzie" gonKota(w, dx, dy, 5.4, dt) elseif d < 3.6 then w.stan = "idzie" gonKota(w, -dx, -dy, 4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- kaktus biegnie z otwartymi łapami i przytula. Potem ze szczęścia stroszy igły. Kto uskoczy, zostawia go w smutku
	function RU.a4kaktus(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a4tuli" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 320 * dt) if d > 1.4 then idz(w, dx, dy, 6.5, dt) end end
			if w.kro == 0 and w.t > .22 then w.kro = 1 local x, y = G.kier(w.rot) Be.strefa(w.x + x * .8, w.y + y * .8, 1.9, .48, sila(w, 9, 12), w, function(X, Y) sypnij(X, Y, 1.2, 8, { PAL.a4kakj, PAL.aztroz }, 5) G.dzwiek("g_p4klik", .8, .5) end, cRO, "korzen") end
			if w.t > .76 then if d < 1.9 then stan(w, "a4rumieni") G.dzwiek("g_smiechK", .6, .8) else stan(w, "a4smutny") G.dzwiek("g_piskK", .5, .7) end end
		elseif w.stan == "a4rumieni" then
			if w.kro == 0 and w.t > 1 then w.kro = 1 Be.fala(w.x, w.y, .9, 5.4, 7.5, sila(w, 17, 22), w, { kolor = cPA }) sypnij(w.x, w.y, 1.4, 18, { PAL.papier, PAL.a4kakj }, 9) G.dzwiek("g_liscie", .9, 1.5) end
			if w.t > 1.7 then stan(w, "stoi") w.odp = los(.9, 1.5) end
		elseif w.stan == "a4smutny" then if w.t > 1.9 then stan(w, "stoi") w.odp = .3 end
		elseif gon then
			local got = odpocznij(w, dt, .2) obrot(w, G.cel(w, dx, dy), 260 * dt)
			if got and d < 3.1 then stan(w, "a4tuli") return end
			if d > 2 then w.stan = "idzie" gonKota(w, dx, dy, 5.8, dt) else w.stan = "stoi" end
		else return true end
	end
	-- salamandra pluje kałużami lawy i pływa z jednej do drugiej
	function RU.a4salam(w, dt, dx, dy, d, gon)
		w.t += dt
		local kl, cz = w.kl or {}, G.czas() w.kl = kl
		for i = #kl, 1, -1 do if kl[i][3] < cz then table.remove(kl, i) end end
		if w.stan == "a4pluje" then
			obrot(w, G.cel(w, dx, dy), 280 * dt)
			if w.t > .46 and w.kro == 0 then
				w.kro = 1 local X, Y = w.x + dx + G.zx(w, .5), w.y + dy + G.zy(w, .5) G.dzwiek("g_slina", .7, .8)
				table.insert(poc, { typ = "a4plwo", x = w.x, y = w.y, z = 1.4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .62 })
				Be.strefa(X, Y, 1.7, .62, sila(w, 14, 19), w, function(a, e) sypnij(a, e, 1.2, 10, OGN, 6) G.dzwiek("g_plusk", .6, .8) Be.kaluza(a, e, 1.7, 6, { dmg = sila(w, 5, 7), ef = "ogien", kolor = cLA }) table.insert(kl, { a, e, G.czas() + 5.4 }) end, cLA, "ogien")
			end
			if w.t > .85 then stan(w, "stoi") w.odp = los(.5, .9) end
		elseif w.stan == "a4nurkuje" then
			if w.t > .36 and not w.pod then w.pod = true sypnij(w.x, w.y, 1, 12, OGN, 6) G.dzwiek("g_plusk", .8, .7) end
			if w.t > .7 and w.kro == 0 then w.kro = 1 w.x, w.y = w.cx, w.cy w.rot = G.kat(dx, dy) Be.strefa(w.x, w.y, 2.3, .5, sila(w, 18, 24), w, function(X, Y) sypnij(X, Y, 1.8, 16, OGN, 9) G.dzwiek("g_plusk", 1, .9) G.wstrzas(1.5) end, cLJ, "ogien") end
			if w.t > 1.16 then w.pod = nil stan(w, "a4skok") end
		elseif w.stan == "a4skok" then if w.t > .45 then stan(w, "stoi") w.odp = los(1.1, 1.7) end
		elseif gon then
			local got = odpocznij(w, dt, los(.2, .8)) obrot(w, G.cel(w, dx, dy), 340 * dt)
			if got then
				-- kałuża blisko kotka to dla niej drzwi
				local naj, o = nil, 3.2 for _, q in kl do local e = sqrt((q[1] - w.x - dx) ^ 2 + (q[2] - w.y - dy) ^ 2) if e < o and (q[1] - w.x) ^ 2 + (q[2] - w.y) ^ 2 > 6 and G.wolne(q[1], q[2]) then naj, o = q, e end end
				if naj then stan(w, "a4nurkuje") w.cx, w.cy = naj[1], naj[2] return end
				if d < 10 then stan(w, "a4pluje") return end
			end
			if d > 6.5 then w.stan = "idzie" gonKota(w, dx, dy, 5.4, dt) elseif d < 3.4 then w.stan = "idzie" gonKota(w, -dx - dy * .5, -dy + dx * .5, 4.6, dt) else w.stan = "stoi" end
		else return true end
	end
	RU.a4kopiec = N.gniazdo
	function RU.a4iskra(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a4hop" then
			if w.kro == 0 then w.kro = 1 Be.strefa(w.x, w.y, 1.35, .42, sila(w, 7, 10), w, function(X, Y) sypnij(X, Y, 1, 7, OGN, 6) G.dzwiek("ogien", .4, 1.6) end, cLA, "ogien") end
			if w.t > .9 then stan(w, "idzie") w.odp = los(.7, 1.3) end
		elseif gon then
			local got = odpocznij(w, dt, .2) obrot(w, G.cel(w, dx, dy), 360 * dt) w.stan = "idzie"
			if got and d < 1.5 then stan(w, "a4hop") return end
			local a = sin(G.czas() * 2.3 + w.dx * 3) * .5 if d > .8 then gonKota(w, dx - dy * a, dy + dx * a, 5.6, dt) end
		else return true end
	end
	-- garnek: ciśnienie rośnie samo i od każdego ciosu. Gdy gwiżdże, trzeba uciekać; wybuch rani też inne potwory
	function RU.a4gar(w, dt, dx, dy, d, gon)
		w.t += dt
		local byl = w.hpB or w.hp w.hpB = w.hp
		if w.stan == "a4gwizdze" then
			if w.kro == 0 then w.kro = 1 Be.strefa(w.x, w.y, 4.4, 1.1, sila(w, 28, 34), w, function(X, Y)
				sypnij(X, Y, 3.4, 30, { PAL.papier, PAL.a4par, LJ, LA }, 10) G.dzwiek("wielkie", 1, 1) G.dzwiek("g_p4para", 1, .7) G.wstrzas(6) G.krag(X, Y, 4.8, .4, cPA)
				for _, v in G.wrogowie do if v ~= w and v.hp > 0 and v.bt and not v.bt.boss and not v.pod and (v.x - X) ^ 2 + (v.y - Y) ^ 2 < 21 then v.hp = max(v.mhp * .03, v.hp - v.mhp * .45) v.bl, v.zly = .1, true end end
			end, cPA) G.dzwiek("g_p4para", 1.2, 1.6) end
			if w.t > 1.16 then stan(w, "a4pusty") w.cis = 0 end
		elseif w.stan == "a4pusty" then if w.t > 3 then stan(w, "stoi") w.odp = .4 end
		elseif gon then
			w.cis = min(1, (w.cis or 0) + dt * .07 + max(0, byl - w.hp) / w.mhp * 1.5)
			if w.cis >= 1 then stan(w, "a4gwizdze") return end
			local got = odpocznij(w, dt, .3) obrot(w, G.cel(w, dx, dy), 240 * dt)
			-- z bliska podskakuje i chlapie wrzątkiem
			if got and d < 2.5 then w.odp = los(1.2, 1.8) Be.strefa(w.x, w.y, 2.3, .55, sila(w, 14, 19), w, function(X, Y) sypnij(X, Y, 1.8, 14, { PAL.a4par, PAL.papier, LR }, 6) G.dzwiek("g_plusk", .7, 1.2) G.dzwiek("puszka", .6, .7) end) end
			if d > 1.9 then w.stan = "idzie" gonKota(w, dx, dy, 4.6 + w.cis * 2.6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- wulkanik na koniec odbija się mu ostatni raz
	function L.zginal(w)
		if w.typ ~= "a4kopiec" or G.gosc and G.gosc() then return end
		for i = 0, 5 do local a = i * pi / 3 local X, Y = w.x + cos(a) * 3.4, w.y + sin(a) * 3.4
			table.insert(poc, { typ = "a4plwo", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .9 })
			Be.strefa(X, Y, 1.3, .9, sila(w, 12, 16), nil, function(x, y) sypnij(x, y, 1, 8, OGN, 7) G.dzwiek("ogien", .4, 1.2) end, cLA, "ogien")
		end G.dzwiek("g_brzuch", 1, .7)
	end
end
-- w którą stronę leży lont: z miejsca bomby, żeby u wszystkich graczy leżał tak samo
function L.lont(x, y) return (floor(x * 3) * 7 + floor(y * 3) * 13) % 16 * pi / 8 end

-- ---------- rysowanie ----------
function L.rysuj(w, duszek, czas, r)
	if w.typ == "a4popo" or w.typ == "a4komin" then return Bo.rysuj(w, duszek, czas, r) end
	local ty, st, t = w.typ, w.stan, w.t
	local an, f = "stoi", floor(czas * 5 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8 end
	if ty == "a4chili" then
		if st == "a4gryzie" then an, f = "gryzie", min(2, floor(t / .2)) elseif st == "a4zieje" then an, f = "zieje", floor(czas * 14) % 2 elseif st == "a4panika" then an, f = "panika", floor(czas * 18) % 8 elseif st == "a4dysze" then an, f = "panika", floor(czas * 6) % 2 * 4 end
		return duszek(`a4chili{an}{r}{f}`, M.chili, r * 22.5, an, f)
	elseif ty == "a4gornik" then
		if st == "a4rzuca" then an, f = "rzuca", t < .3 and 0 or t < .42 and 1 or t < .56 and 2 or 3 elseif st == "a4glosuje" then an, f = "glosuje", floor(czas * 6) % 2 elseif st == "a4kilof" then an, f = "kilof", t < .2 and 0 or t < .46 and 1 or t < .54 and 2 or 3 end
		return duszek(`a4gornik{an}{r}{f}`, M.gornik, r * 22.5, an, f)
	elseif ty == "a4kaktus" then
		if st == "a4tuli" then an, f = "tuli", t < .2 and 0 or t < .62 and 1 or t < .7 and 2 or 3 elseif st == "a4rumieni" then an, f = "rumieni", floor(czas * (t < 1 and 5 or 14)) % 2 elseif st == "a4smutny" then an, f = "smutny", floor(czas * 3) % 2 end
		return duszek(`a4kaktus{an}{r}{f}`, M.kaktus, r * 22.5, an, f)
	elseif ty == "a4salam" then
		if st == "a4pluje" then an, f = "pluje", t < .24 and 0 or t < .46 and 1 or 2 elseif st == "a4nurkuje" then an, f = "nurkuje", min(3, floor(t / .09)) elseif st == "a4skok" then an, f = "skok", min(2, floor(t / .14)) end
		return duszek(`a4salam{an}{r}{f}`, M.salam, r * 22.5, an, f)
	elseif ty == "a4kopiec" then
		f = min(3, max(0, floor(t / (w.co or 2.4) * 4))) local z = w.hp < w.mhp * .5 and 2 or 1
		return duszek(`a4kopiec{f}{z}`, M.kopiec, f, z)
	elseif ty == "a4iskra" then
		f = st == "a4hop" and 8 + floor(czas * 12) % 2 or floor(czas * 9 + w.x) % 8
		return duszek(`a4iskra{r}{f}`, M.iskra, r * 22.5, f)
	end
	local c = floor((w.cis or min(.9, 1 - w.hp / w.mhp)) * 3.6) c = min(3, c)
	if st == "a4gwizdze" then an, f, c = "gwizdze", floor(czas * 14) % 4, 3 elseif st == "a4pusty" then an, f, c = "pusty", ({ 0, 1, 2, 1 })[floor(czas * 4) % 4 + 1], 0 end
	return duszek(`a4gar{an}{r}{f}{c}`, M.gar, r * 22.5, an, f, c)
end
L.POC = table.clone(M.POC) for k, f in Bo.POC do L.POC[k] = f end
local LI = {
	{ "a4gornik", M.gornik, { stoi = 4, idzie = 8, rzuca = 4, kilof = 4, glosuje = 2 } }, { "a4chili", M.chili, { stoi = 4, idzie = 8, gryzie = 3, zieje = 2, panika = 8 } },
	{ "a4salam", M.salam, { stoi = 4, idzie = 8, pluje = 3, nurkuje = 4, skok = 3 } }, { "a4kaktus", M.kaktus, { stoi = 4, idzie = 8, tuli = 4, rumieni = 2, smutny = 2 } },
}
-- obrazki potworów krainy liczone zawczasu
function L.zadania(l, duszek)
	Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for _, q in LI do for r = 0, 15 do for an, n in q[3] do for f = 0, n - 1 do d(`{q[1]}{an}{r}{f}`, q[2], r * 22.5, an, f) end end end end
	for r = 0, 15 do for f = 0, 9 do d(`a4iskra{r}{f}`, M.iskra, r * 22.5, f) end end
	for f = 0, 3 do d(`a4kopiec{f}1`, M.kopiec, f, 1) end
end

-- ---------- haki krainy ----------
-- lont z pełznącą iskrą
function L.lonty(ekran)
	if not Be_ or not widz then return end
	for _, p in Be_.poc do if p.typ == "a4dyn" and p.stoi and (p.x - widz.x) ^ 2 + (p.y - widz.y) ^ 2 < 900 then
		local a, e = L.lont(p.x, p.y), 1 - p.t / p.dl local c, s = cos(a), sin(a) local od, do_ = .7, .7 + 3.4 * e
		local x1, y1 = ekran(p.x + c * od, p.y + s * od) local x2, y2 = ekran(p.x + c * do_, p.y + s * do_)
		O.lamana({ { x1, y1 }, { x2, y2 } }, O.c(PAL.papier), 1)
		O.krag(x2, y2, .8, .5 + sin(p.t * 20) * .3, O.c(LJ))
		if g:NextNumber() < .4 then G_.kostka(p.x + c * do_, p.y + s * do_, .2, OGN[g:NextInteger(1, 3)], 3) end
	end end
end
function L.krok(dt) if G_ then Bo.krok(dt) end end
function L.podloga(ekran) L.lonty(ekran) if G_ then Bo.podloga(ekran) end end
-- w powietrzu płatki popiołu i iskry
local function pylek(f) local o = R.model(45, 1) local q = ({ .8, 1.2, 1.6, 1.2 })[f % 4 + 1] if f > 3 then o:m(0, 0, 0, .8, .8, q, f % 2 == 0 and LJ or LR) else o:m(0, 0, 0, q, q * .8, .6, f % 2 == 0 and PAL.a4popj or PAL.a4par) end return R.duszek(o, { prog = .95 }) end
function L.pyl(dodaj, duszek, czas, ile)
	if not widz then return end
	local a0, b0 = floor(widz.x / 7 + .5), floor(widz.y / 7 + .5)
	for a = a0 - 1, a0 + 1 do for b = b0 - 1, b0 + 1 do
		local h = (a * 53 + b * 97) % 19 local gora = h % 3 < ile
		local t = czas * (.2 + h * .012) + h local f = floor(czas * 4 + h) % 4 + (gora and 4 or 0) local z = (t * 1.6) % 5
		dodaj(duszek("a4pyl" .. f, pylek, f), { x = a * 7 + sin(t) * 2 + h % 5 - 2, y = b * 7 + cos(t * .7) * 2 + h % 3 }, gora and z or 5 - z)
	end end
end
function L.duszki(dodaj, duszek, czas) L.pyl(dodaj, duszek, czas, 2) end
-- pancerz i łapy podciągnięte do poziomu 91-93
for _, t in L.T do t.hp *= 2.3 t.bije = 2.2 end
L.GLOSY = require(script.Parent.Azt4g)
local Z = require(script.Parent.Azt4z) L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Z.P3.MOWA, Z.P3.KOT, Z.P3.RADAK, Z.ZNAJ
for k, t in Bo.T do L.T[k] = t end
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "a4popo", "please do not pet the volcano", Bo.SCENKI, Bo.SMIERC
L.RADA = "Watch the gauge on his collar. Pop all four valves before it hits red, or hide next to the steam."
return L
