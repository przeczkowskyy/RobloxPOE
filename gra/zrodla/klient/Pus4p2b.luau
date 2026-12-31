--!native
--!optimize 2
-- Boss pustyni 4, poziom 2: FAKIR FELIX. Siedzi na łożu z gwoździ, a gwoździe wychodzą z ziemi rzędami tam, gdzie pokaże łapą.
-- Jego własny pomysł to kosz i szable: łapie kotka w wiklinowy kosz i wbija szable przez ścianki, zawsze zostawiając jeden wolny pas. Kto wyjdzie cały, ten go zawstydza.
-- Poza tym zjeżdża z zaczarowanych lin i chodzi po węglach; od 66 % gra kobrom na flecie, od 33 % rozpędza swoje łoże. Wygląd jest w Pus4p2d.luau.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local M, W = require(script.Parent.Pus4p2d), require(script.Parent.Pus4w)
local B = { POC = M.POC, SCENKI = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZLO, ZB, CZ, CZJ, MO, MOJ, ST, STJ = PAL.papier, PAL.zloto, PAL.p4zlb, PAL.czer, PAL.czerj, PAL.p4mos, PAL.p4mosj, PAL.stal, PAL.stalj
local g = Random.new()

B.T = {
	p4fakir = { n = "FAKIR FELIX", hp = 138000, bije = 3.7, exp = 290, zl = { 460, 610 }, r = 1.7, wys = 5.4, pas = 8.6, prog = 40, hoj = 6, od = 40, odr = 0, panc = 26, zyw = 15, boss = true, dud = true, kol = { PAL.p4fio, PAL.p4fioj, PAP, MOJ, STJ } },
}
B.STANY = { "p4fgwoz", "p4fkosz", "p4fszable", "p4fszok", "p4flina", "p4fwegle", "p4fweze", "p4fpedzi", "p4fogien", "p4fokno", "p4fprzest" }
local SILA = { 1, 1.12, 1.25 } -- o ile mocniej bije w kolejnych fazach
local WIK, ZAR, ZIE, TKA = { MO, MOJ, PAL.p4mosc }, { CZ, CZJ, ZB }, { PAL.p4noc, PAL.p4nocj, STJ }, { PAL.p4fio, PAL.p4fioj, PAP, ZLO }
local OD = M.OD
local G_, Be_, N_, kot = nil, nil, nil, nil
local wi = nil -- kotek w koszu: { p = tylna ścianka (pocisk), x, y = środek, t }
local function krzyk(t, pod, k) pcall(function() require(script.Parent.Kampania).baner(t, pod, k) end) end

function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	G_, Be_, N_, kot = G, Be, N, N.kot
	local cZL, cCZ, cFI, cZA = O.c(ZB), O.c(CZ), O.c(PAL.p4fioj), O.c(CZJ)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0, blisko = 0, seria = 0 } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.z = 0 w.odp = odp or ({ .7, .55, .4 })[w.fazaB or 1] end
	local function okno(w, dl) stan(w, "p4fokno") mozg(w).okno = dl w.z = 0 G.dzwiek("g_miech", 1, 1.4) end
	local function sprzataj(...) for _, typ in { ... } do for i = #poc, 1, -1 do if poc[i].typ == typ then table.remove(poc, i) end end end end
	local function naArenie(w, x, y, r) local a, b = x - w.dx, y - w.dy local d = sqrt(a * a + b * b) if d > r then x, y = w.dx + a / d * r, w.dy + b / d * r end return x, y end
	-- jedzie w stronę punktu; prawda, gdy dojechał
	local function dojdz(w, x, y, v, dt) local a, b = x - w.x, y - w.y local d = sqrt(a * a + b * b) if d < v * dt + .05 then w.x, w.y = x, y return true end w.x += a / d * v * dt w.y += b / d * v * dt w.faza += dt * v * 1.6 return false end
	local function kolec(x, y, dl) table.insert(poc, { typ = "p4fgw", x = x, y = y, z = 0, t = 0, dl = dl or .5, stoi = true }) end
	-- jeden rząd gwoździ w poprzek kierunku rot, r klocków od punktu; l = środek przerwy, którą da się przejść
	local function rzad(w, X, Y, rot, r, l, dl)
		local x, y = G.kier(rot) local u, v = G.kier(rot + 90) local P, p = 7.2, 1.42
		local a, b = X + x * r, Y + y * r
		local dmg = sila(w, 21, 26)
		for q = -1, 1, 2 do
			local s0 = l + q * p local dlu = P - s0 * q
			if dlu > .8 then Be.pas(a + u * s0, b + v * s0, rot + 90 * q, dlu, .72, dl, dmg, w, function(X0, Y0)
				if q > 0 or l - p < -P + .8 then G.dzwiek("g_p5kolce", .55, 1 + r * .02) G.wstrzas(2) end
				for i = 0, floor(dlu / 1.3) do kolec(X0 + u * q * (.6 + i * 1.3), Y0 + v * q * (.6 + i * 1.3)) end
			end, { kolor = cCZ }) end
		end
	end
	local S = {} -- S[stan](w, dt, dx, dy, d, q, fa)

	-- NAIL ROWS: wali w deskę i z ziemi wychodzą rzędy gwoździ, każdy dalej. Przerwa w rzędach wije się jak wąż i nią trzeba iść
	function S.p4fgwoz(w, dt, dx, dy, d, q, fa)
		local co = ({ 1.12, 1, .9 })[fa]
		if not w.bum then
			w.bum = 1 w.rot = G.cel(w, dx, dy) q.a0 = q.seria == 0 and los(0, 6) or q.a0 + 2.2
			local X, Y, rot = w.x, w.y, w.rot
			-- trzecia seria (od ostatniej fazy) idzie z boku, w poprzek poprzednich
			if q.seria == 2 then rot += los(0, 1) < .5 and 90 or -90 local x, y = G.kier(rot) X, Y = kot.x - x * 10, kot.y - y * 10 end
			for i = 0, 6 do rzad(w, X, Y, rot, 2.9 + i * 2.3, sin(q.a0 + i * .85) * 3.4, .62 + i * .13) end
			G.dzwiek("g_p4brzdek", .7, .6)
		end
		if w.bum == 1 and w.t > .46 then w.bum = 2 G.dzwiek("uderzenie", 1, .7) G.dzwiek("rzmetal", .7, .8) G.wstrzas(4) local x, y = G.kier(w.rot) sypnij(w.x + x * 1.8, w.y + y * 1.8, 1, 10, ZIE, 6) end
		if w.t > co then
			q.seria += 1
			if q.seria < (fa == 3 and 3 or 2) then stan(w, "p4fgwoz") elseif w.t > co + .5 then q.seria = 0 wolny(w) end
		end
	end
	-- BASKET TRICK: rzuca wielki kosz. Kto pod nim zostanie, siedzi w środku, aż skończą się szable
	function S.p4fkosz(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 340 * dt)
		if not w.bum then w.bum = 1 G.dzwiek("g_p2lina", 1, .7) G.dzwiek("g_smiechM", .9, 1.2) end
		local lot = ({ .95, .88, .8 })[fa]
		if w.bum == 1 and w.t > .6 then
			w.bum = 2 local X, Y = naArenie(w, kot.x + G.zx(w, .35), kot.y + G.zy(w, .35), 16.5) q.cx, q.cy = X, Y
			local x, y = G.kier(w.rot) G.dzwiek("rzut", 1, .6) G.dzwiek("zryw", .7, .7)
			Be.strefa(X, Y, 3.1, lot, 0, w, nil, cZL)
			table.insert(poc, { typ = "p4fkosz", x = w.x + x, y = w.y + y, z = 4.5, X0 = w.x + x, Y0 = w.y + y, X = X, Y = Y, t = 0, dl = lot, kto = w, po = function(a, b)
				G.dzwiek("karton", 1.2, .6) G.dzwiek("uderzenie", 1, .7) G.wstrzas(5) sypnij(a, b, 3.2, 22, WIK, 6)
				-- ścianki stoją, aż skończą się szable; pozycje odsunięte o OD, żeby kotek był między nimi
				local dl = 1.2 + ({ 6, 7, 8 })[fa] * ({ .98, .88, .78 })[fa] + .5
				table.insert(poc, { typ = "p4fkoszt", x = a - OD, y = b + OD, z = 0, t = 0, dl = dl, stoi = true, kto = w }) table.insert(poc, { typ = "p4fkoszp", x = a + OD, y = b - OD, z = 0, t = 0, dl = dl, stoi = true, kto = w })
				q.mam = (kot.x - a) ^ 2 + (kot.y - b) ^ 2 < 9.6 and kot.hp > 0 for _, k in G.inni or {} do if k.gotowy and k.hp > 0 and (k.x - a) ^ 2 + (k.y - b) ^ 2 < 9.6 then q.mam = true end end
			end })
		end
		if w.t > .6 + lot + .1 then
			if q.mam then q.mam = nil stan(w, "p4fszable")
			else -- pudło: biegnie sprawdzić, kogo złapał. Nikogo
				if not q.szuka then q.szuka = true G.dzwiek("g_p5pyta", 1, 1.1) end
				if dojdz(w, q.cx - OD * .9, q.cy + OD * .9, 12, dt) or w.t > 3 then q.szuka = nil sprzataj("p4fkoszt", "p4fkoszp") sypnij(q.cx, q.cy, 3, 18, WIK, 6) G.dzwiek("karton", 1, .9) q.szok = 1.9 stan(w, "p4fszok") end
			end
		end
	end
	-- szable: wbija dwie naraz, a trzeci pas zostaje wolny. Staje po tej stronie, z której pchnie
	function S.p4fszable(w, dt, dx, dy, d, q, fa)
		local n, co = ({ 6, 7, 8 })[fa], ({ .98, .88, .78 })[fa]
		if not w.bum then w.bum, q.ile, q.razy, q.hp, q.dir = true, 0, 0, kot.hp, floor(G.kat(q.cx - w.x, q.cy - w.y) / 90 + .5) * 90 G.dzwiek("bron", 1, 1.2) end
		local x, y = G.kier(q.dir)
		dojdz(w, q.cx - x * 5.9, q.cy - y * 5.9, 26, dt) obrot(w, q.dir, 900 * dt)
		if q.ile < n and w.t > .9 + q.ile * co then
			q.ile += 1 if q.ile > 1 then q.dir = (q.dir + (los(0, 1) < .5 and 90 or -90) * (fa == 3 and los(0, 1) < .3 and 2 or 1)) % 360 end
			x, y = G.kier(q.dir) local u, v = G.kier(q.dir + 90) q.pchnal = w.t + co * .72
			-- zawsze zagrożony jest pas, w którym stoi kotek, i jeden sąsiedni
			local b = (kot.x - q.cx) * u + (kot.y - q.cy) * v local moj = b < -1 and -1 or b > 1 and 1 or 0
			local drugi = moj == 0 and (los(0, 1) < .5 and -1 or 1) or los(0, 1) < .6 and 0 or -moj
			for i, k in { moj, drugi } do
				local X, Y = q.cx + u * k * 2.05 - x * 3.5, q.cy + v * k * 2.05 - y * 3.5
				table.insert(poc, { typ = "p4fsz", x = X, y = Y, z = .6, vx = x, vy = y, t = 0, dl = co * .72 + .3, stoi = true, kto = w })
				Be.pas(X, Y, q.dir, 7, .92, co * .72, sila(w, 16, 20), w, function()
					G.dzwiek(i == 1 and "ciecie" or "bron", .8, 1.2) G.wstrzas(3) sypnij(q.cx - x * 3.2 + u * k * 2, q.cy - y * 3.2 + v * k * 2, .5, 6, WIK, 6)
					if i == 2 then if kot.hp < q.hp - 2 then q.razy += 1 end q.hp = kot.hp end
				end, { kolor = cCZ })
			end
			G.dzwiek("g_p4tik", .8, .8 + q.ile * .06)
		end
		if w.t > .9 + n * co + .25 then
			sprzataj("p4fkoszt", "p4fkoszp") sypnij(q.cx, q.cy, 3.2, 34, WIK, 9) G.dzwiek("karton", 1.2, .8) G.dzwiek("rozpad", .6, 1.3)
			if q.razy < 2 and q.siedzial then -- wyszedł prawie cały: fakir nie wierzy własnym oczom
				w.hp = max(1, w.hp - w.mhp * .025) w.bl = .15 q.szok = 3 G.dzwiek("g_p5brawo", 1, 1) G.wstrzas(5) stan(w, "p4fszok") krzyk("TA-DAAA!", "the crowd loves YOU", O.c(ZB))
			else wolny(w, .8) end
			q.siedzial = nil
		elseif wi then q.siedzial = true end
	end
	function S.p4fszok(w, dt, dx, dy, d, q)
		if not w.bum then w.bum = true w.z = 0 G.dzwiek("g_p5blad", .9, 1) end
		w.rot = 45
		if floor(w.t / .8) ~= floor((w.t - dt) / .8) then G.dzwiek("g_p5pyta", .6, 1.2) end
		if w.t > (q.szok or 2) then wolny(w, .3) end
	end
	-- ROPE TRICK: pięć lin staje dęba. Wspina się po jednej, znika w chmurce i zjeżdża inną: tą, która się trzęsie. Od drugiej fazy trzęsą się dwie, ale fałszywa przestaje
	function S.p4flina(w, dt, dx, dy, d, q, fa)
		local n = ({ 3, 4, 5 })[fa]
		if not w.bum then
			w.bum, q.ile, q.et, q.e0 = true, 0, "biegnie", 0 q.ln = {} local a0 = los(0, 72)
			for i = 1, 5 do
				local x, y = G.kier(a0 + i * 72) x, y = w.dx + x * 9, w.dy + y * 9 q.ln[i] = { x, y }
				table.insert(poc, { typ = "p4flina", x = x, y = y, z = 0, t = -.06 * i, dl = 60, stoi = true, kto = w }) sypnij(x, y, 1, 7, WIK, 5)
			end
			G.dzwiek("g_p2lina", 1.2, 1) G.dzwiek("g_p2flet", .8, 1.2)
			-- najbliższa lina
			local e = 1e9 for i, l in q.ln do local f = (l[1] - w.x) ^ 2 + (l[2] - w.y) ^ 2 if f < e then e, q.nl = f, i end end
		end
		local function etap(e) q.et, q.e0 = e, w.t end
		local t, l = w.t - q.e0, q.ln[q.nl]
		if q.et == "biegnie" then
			w.rot = G.kat(l[1] - w.x, l[2] - w.y) if dojdz(w, l[1], l[2], 17, dt) then etap("gora") G.dzwiek("g_p2lina", .9, 1.3) end
		elseif q.et == "gora" then
			w.rot = 45 w.z = max(0, t / .62) ^ 1.4 * 7.4 if w.z > 4 then w.pod = true end
			if floor(t / .16) ~= floor((t - dt) / .16) then G.dzwiek("g_kroki", .4, 1.4) end
			if t > .62 then
				w.z = 7.4 etap("chmura") q.ile += 1
				-- wybiera linę blisko kotka, ale nigdy tę samą
				local k, e = 1, 1e9 for i, o in q.ln do local f = (o[1] - kot.x) ^ 2 + (o[2] - kot.y) ^ 2 + los(0, 60) if i ~= q.nl and f < e then k, e = i, f end end
				local stara = q.nl q.nl = k l = q.ln[k] q.dl = ({ 1.15, 1, .86 })[fa]
				w.x, w.y = l[1], l[2]
				Be.strefa(l[1], l[2], 3.5, q.dl, sila(w, 25, 30), w, function(X, Y) G.wstrzas(6) G.dzwiek("wielkie", .9, 1.1) G.dzwiek("g_p2lina", .8, .7) sypnij(X, Y, 3, 26, ZIE, 8) for i = 0, 7 do local a = i * pi / 4 kolec(X + cos(a) * 2.7, Y + sin(a) * 2.7, .55) end end, cCZ)
				if fa > 1 then -- fałszywa: trzęsie się krócej i nic z niej nie zjeżdża
					local z = 1 + (k + (los(0, 1) < .5 and 1 or 2)) % 5 if z == stara or z == k then z = 1 + z % 5 end if z == k then z = 1 + z % 5 end
					local o = q.ln[z] Be.strefa(o[1], o[2], 3.5, q.dl * .62, 0, w, function() G.dzwiek("g_smiechM", .5, 1.6) end, cFI)
				end
			end
		elseif q.et == "chmura" then
			w.z = 7.4 if t > q.dl - .22 then etap("zjazd") G.dzwiek("zryw", 1, .8) end
		elseif q.et == "zjazd" then
			w.rot = 45 w.z = 7.4 * max(0, 1 - (t / .22) ^ 2) if t > .22 then w.z = 0 w.pod = nil etap("dol") end
		elseif q.et == "dol" then
			if t > (q.ile >= n and .3 or ({ .95, .8, .66 })[fa]) then if q.ile >= n then for _, p in poc do if p.typ == "p4flina" then p.dl = p.t + .4 end end okno(w, 2.4) else etap("gora") end end
		end
	end
	-- HOT COALS: idzie po rozżarzonych węglach prosto przez kotka, z dumną miną, a ślad płonie za nim i dzieli arenę
	function S.p4fwegle(w, dt, dx, dy, d, q, fa)
		local n, v = fa == 1 and 2 or 3, ({ 10.5, 11.5, 12.5 })[fa]
		if not w.bum then w.bum, q.ile, q.nas = 1, 0, .55 G.dzwiek("ogien", 1, .7) G.dzwiek("g_p2klask", .7, .8) end
		if w.bum == 1 then
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.t > q.nas then
				w.bum = 2 q.ile += 1 q.skr = (q.ile % 2 == 0 and 1 or -1) * los(16, 34) q.s0, q.slad = w.t, w.t
				w.rot = G.cel(w, dx, dy) - q.skr * min(1, d / 14) G.dzwiek("ogien", 1, 1)
			end
			return
		end
		local e = w.t - q.s0 w.rot += q.skr * dt * 1.5
		local x, y = G.kier(w.rot) w.x += x * v * dt w.y += y * v * dt w.faza += dt * v * 1.1
		if w.t > q.slad then
			q.slad += .19 local a, b = w.x - x * .6, w.y - y * .6
			Be.kaluza(a, b, 1.45, 5.6, { dmg = sila(w, 11, 14), ef = "ogien", kolor = cZA }) table.insert(poc, { typ = "p4fzar", x = a, y = b, z = 0, t = 0, dl = 5.6, stoi = true, kto = w })
			-- przed stopami zawsze widać, gdzie zaraz nadepnie
			Be.strefa(w.x + x * v * .36, w.y + y * v * .36, 1.9, .36, sila(w, 20, 25), w, nil, cCZ, "ogien") G.dzwiek("ogien", .25, 1.5)
		end
		local r = sqrt((w.x + x * 2.4 - w.dx) ^ 2 + (w.y + y * 2.4 - w.dy) ^ 2)
		if e > .5 and (r > 17.5 and (w.x - w.dx) * x + (w.y - w.dy) * y > 0 or e > 2.6) then
			if q.ile >= n then okno(w, 2.7) q.stopy = true G.dzwiek("g_piskK", 1, .7) else w.bum, q.nas = 1, w.t + ({ .7, .55, .45 })[fa] end
		end
	end
	-- SNAKE CHARMER: z koszy wychodzą kobry i kąsają wszystkie naraz w tę stronę, w którą pochyla się flet
	function S.p4fweze(w, dt, dx, dy, d, q, fa)
		local n, co = fa == 3 and 7 or 6, fa == 3 and .84 or .98
		if not w.bum then
			w.bum, q.ile, q.wz = 1, 0, {} G.dzwiek("g_p2klask", 1, 1)
			local a0 = los(0, 90) local r = fa == 3 and 5 or 4
			for i = 1, r do
				local x, y = G.kier(a0 + i * 360 / r) x, y = w.dx + x * 8.6, w.dy + y * 8.6 q.wz[i] = { x, y }
				table.insert(poc, { typ = "p4fwaz", x = x, y = y, z = 0, t = 0, dl = 1.5 + n * co + .6, stoi = true, kto = w }) sypnij(x, y, 1.2, 12, WIK, 6) G.krag(x, y, 2, .4, cZL)
			end
		end
		if w.bum == 1 then w.rot = 45 + sin(w.t * 4) * 40 dojdz(w, w.dx, w.dy, 14, dt) end
		if q.ile < n and w.t > 1.1 + q.ile * co then
			w.bum = 2 q.ile += 1
			-- najczęściej tam, gdzie któraś kobra dosięgnie kotka
			local l, e = q.wz[1], 1e9 for _, o in q.wz do local f = (o[1] - kot.x) ^ 2 + (o[2] - kot.y) ^ 2 if f < e then l, e = o, f end end
			local rot = q.ile % 3 == 0 and los(0, 360) or G.kat(kot.x + G.zx(w, .3) - l[1], kot.y + G.zy(w, .3) - l[2])
			rot = floor(rot / 45 + .5) * 45 % 360 q.gra = rot
			G.dzwiek("g_p2flet", 1, ({ 1, 1.12, 1.26, 1.5, 1.33, 1.18, .94, .84 })[rot // 45 + 1])
			for i, o in q.wz do Be.pas(o[1], o[2], rot, 10.5, 1.3, co * .8, sila(w, 22, 27), w, function(X, Y) if i == 1 then G.dzwiek("g_syk", 1, 1.2) G.dzwiek("g_p5klaps", .6, 1.3) G.wstrzas(3) end local x, y = G.kier(rot) for k = 1, 4 do sypnij(X + x * k * 2.4, Y + y * k * 2.4, .7, 2, { PAL.p4kop, PAL.p4kopj, PAP }, 5) end end, { od = .6, kolor = cCZ }) end
		end
		if q.gra then obrot(w, q.gra, 800 * dt) end
		if w.t > 1.1 + n * co + .3 then q.gra = nil okno(w, 1.7) end
	end
	-- MATTRESS EXPRESS: kładzie się na brzuchu i pędzi łożem przez arenę. Gwoździe sypią się na boki, a na końcu jest ściana
	function S.p4fpedzi(w, dt, dx, dy, d, q, fa)
		local n = 4
		if not w.bum then w.bum, q.ile, q.nas = 1, 0, 0 G.dzwiek("g_p5skrz", 1, .8) end
		if w.bum == 1 then
			if not q.tor then
				local rot = G.cel(w, dx, dy) local x, y = G.kier(rot)
				-- jak daleko do krawędzi areny w tym kierunku
				local a, b = w.x - w.dx, w.y - w.dy local k = a * x + b * y local dlu = max(6, -k + sqrt(max(0, k * k - (a * a + b * b) + 17.2 ^ 2)))
				q.tor = { rot, dlu, w.t } w.rot = rot
				Be.pas(w.x, w.y, rot, dlu + 1, 1.8, .7, sila(w, 21, 26), w, nil, { kolor = cCZ })
				G.dzwiek("g_p5wlocz", .8, 1.2)
			end
			if w.t - q.tor[3] > .64 then w.bum, q.jedz, q.gw = 2, 0, 0 q.ile += 1 G.dzwiek("zryw", 1.2, .6) G.dzwiek("g_smiechK", .8, 1.4) end
			return
		end
		local x, y = G.kier(q.tor[1]) local v = 34 local k = min(v * dt, q.tor[2] - q.jedz)
		w.x += x * k w.y += y * k q.jedz += k w.faza += dt * 40
		if q.jedz > q.gw then q.gw += 3.4 for s = -1, 1, 2 do local a, b = G.kier(q.tor[1] + s * 78) table.insert(poc, { typ = "p4flot", x = w.x + a * 1.8, y = w.y + b * 1.8, z = .6, vx = a * 12, vy = b * 12, t = 0, dl = .95, r = .75, dmg = sila(w, 16, 20), kto = w }) end G.dzwiek("g_p4brzdek", .4, 1.4) end
		if q.jedz >= q.tor[2] - .01 then
			q.tor = nil G.wstrzas(q.ile == n and 9 or 5) G.dzwiek(q.ile == n and "wielkie" or "uderzenie", 1, 1) sypnij(w.x, w.y, 2, q.ile == n and 34 or 12, { STJ, MO, PAP }, 9)
			if q.ile >= n then G.dzwiek("rozpad", .9, 1.2) q.szok = 2.9 stan(w, "p4fszok") else w.bum = 1 end
		end
	end
	-- na tego, kto siedzi mu pod łożem: zionie ogniem w lewo, prosto i w prawo
	function S.p4fogien(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum, q.a0, q.ile = true, G.cel(w, dx, dy), 0 G.dzwiek("g_p5wdech", 1, 1)
			for i = -1, 1 do Be.stozek(w.x, w.y, q.a0 + i * 62, 31, 8.6, .72 + (i + 1) * .3, sila(w, 22, 27), w, function(X, Y)
				G.dzwiek("ogien", 1.2, .9 + i * .1) G.wstrzas(4) for k = 1, 5 do local a, b = G.kier(q.a0 + i * 62 + los(-24, 24)) sypnij(X + a * k * 1.6, Y + b * k * 1.6, 1, 6, ZAR, 7) end
			end, { od = 0, kolor = cCZ, ef = "ogien" }) end
		end
		obrot(w, q.a0 + (w.t < .9 and -62 or w.t < 1.2 and 0 or 62), 500 * dt)
		if w.t > 1.75 then wolny(w, .4) end
	end
	function S.p4fokno(w, dt, dx, dy, d, q) if floor(w.t / .7) ~= floor((w.t - dt) / .7) then G.dzwiek("g_miech", .6, 1.5) if los(0, 1) < .5 then G.dzwiek("g_syk", .4, 1.4) end end if w.t > (q.okno or 2) then q.stopy = nil wolny(w, .35) end end
	-- nowa faza: siada z rozmachem i dopiero teraz czuje, na czym siedzi
	function S.p4fprzest(w, dt, dx, dy, d, q)
		if not w.bum then
			w.bum, w.pod, w.z = true, true, 0
			q.nr, q.sp, q.seria, q.ile = 1, 0, 0, 0 q.tor, q.mam, q.szuka, q.siedzial, q.gra, q.et = nil, nil, nil, nil, nil, nil
			sprzataj("p4fkoszt", "p4fkoszp", "p4fkosz", "p4flina", "p4fwaz", "p4fsz")
			for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end Be.ciag(w.x, w.y, 12, -10, .7, w)
		end
		obrot(w, 45, 500 * dt)
		if q.ile == 0 and w.t > .5 then q.ile = 1 G.dzwiek("g_piskK", 1.4, .6) G.wstrzas(8) G.krag(w.x, w.y, 7, .5, cCZ) sypnij(w.x, w.y, 2.4, 24, TKA, 9) for i = 0, 11 do local a = i * pi / 6 kolec(w.x + cos(a) * 5, w.y + sin(a) * 5, .7) end end
		if q.ile == 1 and w.t > 1.1 then q.ile = 2 G.dzwiek("g_p2flet", 1, .8) G.wstrzas(4) for i = 0, 15 do local a = i * pi / 8 kolec(w.x + cos(a) * 7.6, w.y + sin(a) * 7.6, .7) end end
		if w.t > 1.9 then w.pod = nil wolny(w, .25) end
	end
	-- popisowe ataki po kolei, między nimi zawsze gwoździe
	local POPIS = { { "p4fkosz", "p4flina", "p4fwegle" }, { "p4fweze", "p4fkosz", "p4flina", "p4fweze", "p4fwegle" }, { "p4fpedzi", "p4fkosz", "p4fweze", "p4flina", "p4fpedzi", "p4fwegle" } }
	function RU.p4fakir(w, dt, dx, dy, d, gon)
		w.t += dt w.kx, w.ky = 0, 0
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "p4fprzest" and not w.pod and w.hp > 0 and w.stan ~= "p4fszable" and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "p4fprzest") return end
		q.blisko = max(0, q.blisko + (d < 5 and dt or -1.6 * dt))
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		if not gon then w.stan = "stoi" return end
		w.odp = max(0, (w.odp or .8) - dt)
		if w.odp > 0 then
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if d > 8 then w.stan = "idzie" N.gonKota(w, dx, dy, 6, dt) else w.stan = "stoi" end
			return
		end
		if q.blisko > 5 then q.blisko = 0 stan(w, "p4fogien") return end
		q.nr += 1
		if q.nr % 2 == 1 then q.seria = 0 stan(w, "p4fgwoz") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
end

-- ---------- kosz: każdy gracz pilnuje u siebie swojego kotka ----------
local function fakir() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "p4fakir" then return w end end return nil end
-- strefa, która należy do rzeczy stojącej w tym punkcie (lina się trzęsie, kobra szykuje się do ukąszenia)
local function strefaPrzy(p, pas) for _, s in Be_.strefy do if (s.ks == "pas") == pas and abs(s.x - p.x) + abs(s.y - p.y) < .3 then return s end end return nil end
local FR = {
	p4fkoszt = function(p) return p.trz and p.t < p.trz and floor(p.t * 24) % 2 or 0 end,
	p4fkoszp = function(p) return p.trz and p.t < p.trz and floor(p.t * 24) % 2 or 0 end,
	p4fkosz = function(p) return floor(p.t * 11) % 8 end,
	p4fsz = function(p) local e = p.t / max(.1, p.dl) return floor(math.deg(math.atan2(p.vx, -p.vy)) / 90 + .5) % 4 * 3 + (p.t > p.dl - .3 and 2 or e < .3 and 0 or 1) end,
	p4fgw = function(p) local e = p.dl - p.t return p.t < .05 and 1 or e < .1 and 4 or 2 end,
	p4flina = function(p) if p.dl - p.t < .4 then return 4 end return (strefaPrzy(p, false) and 2 or 0) + floor(p.t * 11) % 2 end,
	p4fzar = function(p) return p.dl - p.t < .7 and 3 or floor(p.t * 7 + p.x) % 3 end,
	p4fwaz = function(p)
		local s = strefaPrzy(p, true)
		if s then p.kk, p.os = floor(s.rot / 45 + .5) % 8, p.t + s.dl - s.t return p.kk * 4 + 2 end
		if p.os and p.t < p.os + .26 then return p.kk * 4 + 3 end
		return (p.kk or 1) * 4 + floor(p.t * 3) % 2
	end,
	p4flot = function(p) return floor(math.deg(math.atan2(p.vx, -p.vy)) / 45 + .5) % 8 end,
}
-- Razem.luau pyta o klatkę samym { t = 1 }: taki pocisk nie ma ani rodzaju, ani kierunku
for k, f in FR do FR[k] = function(p) return p.typ and f(p) or 0 end end
local KON, PRZ = { p4fszok = true, p4fprzest = true }, { p4fprzest = true }
local GOSC = { p4fkoszt = KON, p4fkoszp = KON, p4fsz = KON, p4fkosz = PRZ, p4fwaz = PRZ, p4flina = function(st, byl, p) if st ~= "p4flina" and byl == "p4flina" then p.dl = min(p.dl, p.t + .4) end return st == "p4fprzest" end }
function B.krok(dt)
	for _, p in Be_.poc do if FR[p.typ] and not p.fr then p.fr = FR[p.typ] end end
	local w = fakir()
	W.uGoscia(G_, Be_, w, GOSC, PRZ)
	local zywy = w and w.hp > 0 and not w.umar
	if wi then
		wi.t += dt
		if not zywy or kot.hp <= 0 or kot.scena or not table.find(Be_.poc, wi.p) then wi = nil return end
		-- kosz trzyma: można biegać tylko w środku; po każdym pchnięciu ścianki drżą
		local a, b = kot.x - wi.x, kot.y - wi.y local d = sqrt(a * a + b * b)
		if d > 2.6 then kot.x, kot.y = wi.x + a / d * 2.6, wi.y + b / d * 2.6 end
		return
	end
	if not zywy or kot.hp <= 0 or kot.scena then return end
	for _, p in Be_.poc do if p.typ == "p4fkoszt" and p.t < .3 and not p.byl then
		p.byl = true local x, y = p.x + OD, p.y - OD
		if (kot.x - x) ^ 2 + (kot.y - y) ^ 2 < 10.2 then wi = { p = p, x = x, y = y, t = 0 } G_.dzwiek("karton", 1, .7) krzyk("BASKET TRICK!", "shuffle to the free side", O.c(ZB)) return end
	end end
end
function B.czysc() wi = nil end

-- ---------- scenki ----------
-- Na dywanie stoi kosz. Ktoś gra na flecie, z kosza wychodzi wąż... a raczej ogon. Potem turban, potem reszta. Fakir z godnością siada na gwoździach i bardzo stara się nie krzyknąć.
B.SCENKI.p4fakir = { dl = 6, im = 4.1, f = function(w, t, N)
	local G = N.G
	w.rot, w.fazaB, w.wol, w.stan, w.z = 45, 1, nil, "scena", 0
	if t < .9 then w.an, w.fr = "wchodzi", floor(t * 9) % 2 if N.raz("d" .. floor(t / .3)) then G.dzwiek("karton", .7, 1.1) G.wstrzas(1.5) end
	elseif t < 2.2 then
		w.an, w.fr = "wchodzi", 2 + min(2, floor((t - .9) / .36)) if N.raz("flet") then G.dzwiek("g_p2flet", 1.2, 1) end
		if t > 1.9 then w.fr = 3 + floor(t * 6) % 2 end
	elseif t < 2.8 then w.an, w.fr = "wchodzi", 5 if N.raz("turban") then G.dzwiek("pyk", 1.2, .7) G.dzwiek("g_p5pstryk", 1, 1) N.pyl(w.x, w.y, 1.6, 14, TKA, 6, 2) end
	elseif t < 3.3 then -- wyskok
		w.an, w.fr = "zjazd", 0 w.z = sin((t - 2.8) / .5 * pi) * 3.4 if N.raz("hop") then G.dzwiek("zryw", 1.1, 1) N.pyl(w.x, w.y, 2, 24, WIK, 9, 2) end
	elseif t < 4.1 then w.an, w.fr = "siada", 0 if N.raz("siad") then G.dzwiek("uderzenie", .9, .9) G.dzwiek("rzmetal", .8, 1.3) G.wstrzas(4) end
	elseif t < 5 then
		w.an, w.fr = "siada", 1 + floor(t * 14) % 3 w.z = t < 4.3 and sin((t - 4.1) / .2 * pi) * .9 or 0
		if N.raz("au") then G.dzwiek("g_piskK", 1.2, .7) G.wstrzas(7) G.krag(w.x, w.y, 5, .5, O.c(CZ)) N.pyl(w.x, w.y, 2, 16, TKA, 8, 3) end
	else w.an, w.fr = "siada", 4 if N.raz("nic") then G.dzwiek("g_p2klask", 1, 1.1) G.dzwiek("g_p4gong", .8, 1.6) N.pyl(w.x, w.y, 3, 12, { ZLO, PAP }, 7, 4) end end
end }
-- Ostatnia sztuczka: kłania się, wspina po linie i znika w chmurce. Lina opada. Cisza. Z małego kosza wystaje łapa i macha.
B.SMIERC = { p4fakir = { dl = 6.4, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45
	local function lina() for _, p in Be_.poc do if p.typ == "p4flina" then return p end end return nil end
	if t < 1.3 then
		w.an, w.fr = "uklon", t < .8 and 0 or 1 if N.raz("ukl") then G.dzwiek("szmata", 1, .9) G.dzwiek("g_p5brawo", .7, 1.1) end
		if t > .8 and N.raz("lina") then G.dzwiek("g_p2flet", 1.1, 1.2) G.dzwiek("g_p2lina", 1, 1) table.insert(Be_.poc, { typ = "p4flina", x = w.sx - .05, y = w.sy + .05, z = 0, t = 0, dl = 99, stoi = true, fr = FR.p4flina }) N.pyl(w.x, w.y, 1.4, 12, WIK, 6, 1) end
	elseif t < 3.1 then
		w.an, w.fr = "lina", floor(t * 5) % 2 w.z = ((t - 1.3) / 1.8) ^ 1.2 * 7.4 if N.raz("h" .. floor(t * 5)) then G.dzwiek("g_kroki", .7, 1.2) end
	elseif t < 3.9 then
		w.an, w.fr = "nic", 0 if N.raz("puf") then G.dzwiek("pyk", 1.3, .8) N.pyl(w.x, w.y, 1.6, 20, { PAP, PAL.p4lus }, 5, 7) end
	else
		w.an, w.fr = "koniec", t < 4.2 and 0 or t < 5 and 1 or 2 + floor(t * 5) % 2
		if N.raz("spada") then for i = #Be_.poc, 1, -1 do if Be_.poc[i].typ == "p4flina" then table.remove(Be_.poc, i) end end G.dzwiek("g_p2lina", 1, .6) G.dzwiek("uderzenie", 1, .9) G.wstrzas(6) N.pyl(w.x, w.y, 2.4, 26, TKA, 7, 3) end
		if t > 5 and N.raz("pa" .. floor(t / .4)) then G.dzwiek("pisk", .6, 1.6) end
		if t > 6.2 and N.raz("pa") then N.pyl(w.x, w.y, 2, 40, TKA, 9, 2) N.pyl(w.x, w.y, 2, 20, { PAP, ZLO }, 7, 1) G.dzwiek("g_p5pstryk", 1.2, 1.1) end
	end
end } }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t
	if st == "idzie" then return "idzie", floor(w.faza) % 8
	elseif st == "scena" then return w.an or "stoi", w.fr or 0
	elseif st == "ryczy" then return "siada", 1 + floor(czas * 12) % 3
	elseif st == "p4fgwoz" then return "wali", t < .24 and 0 or t < .44 and 1 or 2
	elseif st == "p4fkosz" then return "rzuca", t < .6 and 0 or t < .85 and 1 or 2
	elseif st == "p4fszable" then
		local q = type(w.wol) == "table" and w.wol or nil local e = q and q.pchnal and t - q.pchnal or nil
		if e then return "szable", e > 0 and e < .24 and 1 or 0 end
		return "szable", floor(t * 2.4) % 2 -- u gościa nie ma pamięci bossa
	elseif st == "p4fszok" then return "szok", floor(t * 7) % 4
	elseif st == "p4flina" then local z = w.z if z > 6.6 then return "nic", 0 end local q = type(w.wol) == "table" and w.wol or nil if q and q.et == "biegnie" then return "wegle", floor(w.faza) % 8 end if q and q.et == "zjazd" or z > 0 and w.zp and z < w.zp then return "zjazd", floor(czas * 12) % 2 end if z > 0 then return "lina", floor(z * 1.6) % 2 end return "stoi1", 0
	elseif st == "p4fwegle" then local q = type(w.wol) == "table" and w.wol or nil return "wegle", floor(w.faza) % 8
	elseif st == "p4fweze" then local r = (w.rot + 360) % 360 return "gra", floor(czas * 5) % 2 + ((r > 45 and r < 225) and 2 or 0)
	elseif st == "p4fpedzi" then return "pedzi", floor(czas * 18) % 4
	elseif st == "p4fogien" then return "ogien", t < .6 and 0 or 1 + floor(t * 14) % 2
	elseif st == "p4fokno" or st == "oglusz" then return "okno", floor(t * 5) % 4
	elseif st == "p4fprzest" then return "siada", t < .5 and 0 or 1 + floor(t * 13) % 3 end
	return "stoi", floor(czas * 3) % 4
end
local OSIEM = { okno = true, szok = true, gra = true, lina = true, zjazd = true, siada = true, wegle = true, ogien = true, uklon = true, szable = true, rzuca = true }
function B.rysuj(w, duszek, czas, r)
	local an, f = B.poza(w, czas) w.zp = w.z
	if an == "nic" then return nil elseif an == "wchodzi" then return duszek("p4fwch" .. f, M.wchodzi, f) elseif an == "koniec" then return duszek("p4fkon" .. f, M.koniec, f) elseif an == "stoi1" then an, f = "rzuca", 2 end
	if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`p4f{an}{r}/{f}`, M.felix, r * 22.5, an, f)
end
function B.zadania(d)
	for f = 0, 5 do d("p4fwch" .. f, M.wchodzi, f) end
	for k, n in { p4fkoszt = 2, p4fkoszp = 2, p4fkosz = 8, p4fsz = 12, p4fgw = 5, p4flina = 5, p4fzar = 4, p4flot = 8, p4fnuta = 4 } do for f = 0, n - 1 do d("be" .. k .. f, M.POC[k], f) end end
	for f = 0, 31 do d("bep4fwaz" .. f, M.POC.p4fwaz, f) end
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, wali = 3 } do for f = 0, n - 1 do d(`p4f{an}{r}/{f}`, M.felix, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { okno = 4, szable = 2, rzuca = 3, wegle = 8, gra = 4, ogien = 3 } do for f = 0, n - 1 do d(`p4f{an}{r}/{f}`, M.felix, r * 22.5, an, f) end end end
	end
	for an, n in { szok = 4, lina = 2, zjazd = 2, siada = 5, uklon = 2 } do for f = 0, n - 1 do d(`p4f{an}2/{f}`, M.felix, 45, an, f) end end
	for f = 0, 3 do d("p4fkon" .. f, M.koniec, f) end
end
local cZL, cPA, cCZ = nil, nil, nil
function B.podloga(ekran)
	local w = fakir()
	if not w or w.hp <= 0 or w.umar then return end
	if not cZL then cZL, cPA, cCZ = O.c(ZB), O.c(PAP), O.c(CZ) end
	-- wolny pas w koszu świeci złotem: tam trzeba stanąć
	for _, p in Be_.poc do if p.typ == "p4fkoszt" then local X, Y = ekran(p.x + OD, p.y - OD) O.krag(X, Y, 3.2, 0, cPA) end end
end
function B.duszki(dodaj, duszek, czas)
	-- nuty lecą z fletu w tę stronę, w którą ukąszą kobry
	local w = fakir()
	if w and w.hp > 0 and w.stan == "p4fweze" and w.t > .9 then
		local x, y = G_.kier(w.rot)
		for i = 0, 3 do local e = (czas * .9 + i / 4) % 1 local f = i % 2 * 2 + floor(czas * 5 + i) % 2 dodaj(duszek("bep4fnuta" .. f, M.POC.p4fnuta, f), { x = w.x + x * (1.6 + e * 6), y = w.y + y * (1.6 + e * 6) }, 2.6 + sin(e * 9 + i) * .5) end
	end
end
B.wi = function() return wi end
return B
