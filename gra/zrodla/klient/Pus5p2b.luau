--!native
--!optimize 2
-- Boss pustyni 5, poziom 2: BLOCK BOSS, bawół brygadzista. Wali kielnią w kotka i zostawia mokry mur, który zaraz twardnieje i zagradza drogę.
-- Jego własny pomysł to układanka: kamienne klocki spadają z góry i układają się w dwa rzędy z jedną dziurą. Złoty klocek leci tam, gdzie stoi kotek: kto stanie w dziurze i w porę ucieknie, zapełni rzędy, a te wybuchają razem z brygadzistą.
-- Poza tym spycha bloki z rampy; od 66 % gwiżdże na zmianę robotników, od 33 % stawia pokoje według planu i zamyka je płytami. Wygląd jest w Pus5p2d.luau.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local M, W = require(script.Parent.Pus5p2d), require(script.Parent.Pus5w)
local B = { POC = M.POC, SCENKI = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, KRE, ZLO, ZLJ, CZ, IND, INJ, MU, MUJ, MUC, TYN = PAL.papier, PAL.krem, PAL.zloto, PAL.blyskj, PAL.czer, PAL.pindygo, PAL.pindygoj, PAL.p5mur, PAL.p5murj, PAL.p5murc, PAL.p5tynk
local g = Random.new()

B.T = {
	p5bawol = { n = "BLOCK BOSS", hp = 150000, bije = 3.9, exp = 310, zl = { 500, 660 }, r = 1.9, wys = 5.6, pas = 8.6, prog = 40, hoj = 6, od = 40, odr = 0, panc = 28, zyw = 15, boss = true, dud = true, kol = { ZLO, PAL.pgrimb, PAL.p5sciana, MU, MUJ } },
}
B.STANY = { "p5bmur", "p5btetris", "p5brampa", "p5bzmiana", "p5bplan", "p5bbodz", "p5blunch", "p5bszok", "p5bprzest" }
local SILA = { 1, 1.12, 1.25 } -- o ile mocniej bije w kolejnych fazach
local CEG, KUR, PYL = { MU, MUJ, MUC }, { TYN, KRE, MUJ }, { PAP, ZLJ, ZLO }
local G_, Be_, N_, kot = nil, nil, nil, nil
local mig = nil -- rzędy mrugają (0) albo pękają (1): to samo widzi każdy gracz
local function krzyk(t, pod, k) pcall(function() require(script.Parent.Kampania).baner(t, pod, k) end) end
-- plansza ma 8 na 8 pól po 3 klocki; pole i = 0..7
local function pole(i) return i * 3 - 10.5 end
-- z czego składa się pas 2 na 4 i 2 na 2: { rodzaj, {kolumna, rząd} … }
local P2 = { { 2, { 0, 0 }, { 1, 0 }, { 0, 1 }, { 1, 1 } } }
local P4 = {
	{ { 3, { 0, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 } }, { 4, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 3, 1 } } },
	{ { 1, { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }, { 5, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } } },
	{ { 4, { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }, { 3, { 3, 0 }, { 3, 1 }, { 2, 1 }, { 1, 1 } } },
}
local WOLNE = { { 1, { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }, { 5, { 0, 0 }, { 1, 0 }, { 2, 0 }, { 1, 1 } }, { 6, { 0, 0 }, { 1, 0 }, { 1, 1 }, { 2, 1 } } } -- klocki, które tylko spadają i pękają

function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	G_, Be_, N_, kot = G, Be, N, N.kot
	local cCZ, cZL, cPA, cIN, cKR = O.c(CZ), O.c(ZLO), O.c(PAP), O.c(INJ), O.c(KRE)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0, blisko = 0, ile = 0 } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.z = 0 w.odp = odp or ({ .7, .55, .4 })[w.fazaB or 1] end
	local function przerwa(w, dl) w.z = 0 mozg(w).okno = dl stan(w, "p5blunch") end
	local function dojdz(w, x, y, v, dt) local a, b = x - w.x, y - w.y local d = sqrt(a * a + b * b) if d < v * dt + .05 then w.x, w.y = x, y return true end w.x += a / d * v * dt w.y += b / d * v * dt w.faza += dt * v * 1.4 w.rot = G.kat(a, b) return false end
	local function doBrzegu(w, x, y, a, b, R) local ox, oy = x - w.dx, y - w.dy local k = a * ox + b * oy return -k + sqrt(max(1, k * k - (ox * ox + oy * oy) + R * R)) end -- jak daleko do kręgu o promieniu R w kierunku (a, b)
	local function zburz(w, jak, dl) table.insert(poc, { typ = "p5bmig", x = w.dx, y = w.dy, z = 30, vx = jak, vy = 0, t = 0, dl = dl, stoi = true, kto = w }) end
	local function czysto(w) for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end for i = #poc, 1, -1 do local t = poc[i].typ if t:sub(1, 4) == "p5bk" or t == "p5bstrz" or t == "p5brampa" or t == "p5bsan" or t == "p5bplyta" or t:sub(1, 6) == "p5brob" then table.remove(poc, i) end end zburz(w, 1, .1) end
	-- klocek z kilku pól: c = { {x, y} … }; zost = zostaje na planszy
	local function spada(w, k, c, dl, dmg, zost)
		for i, q in c do
			Be.pas(q[1] - 1.5, q[2], 90, 3, 1.5, dl, dmg, w, i == 1 and function() G.wstrzas(5) G.dzwiek("uderzenie", 1, .7) G.dzwiek("g_kamien", 1, 1) end or nil, { kolor = cCZ })
			table.insert(poc, { typ = "p5bk" .. k, x = q[1], y = q[2], z = 14, X0 = q[1], Y0 = q[2], X = q[1], Y = q[2], spad = 14, t = 0, dl = dl, kto = w, po = function(a, b)
				if zost then sypnij(a, b, 1.6, 5, KUR, 5) table.insert(poc, { typ = "p5bl" .. k, x = a, y = b, z = 0, t = 0, dl = 40, stoi = true, kto = w }) else sypnij(a, b, 1.6, 12, { M.KOL[k][1], M.KOL[k][2], KRE }, 8) end
			end })
		end
	end
	local S = {} -- S[stan](w, dt, dx, dy, d, q, fa)

	-- WET CEMENT: klask kielnią przed siebie, a w tym miejscu zostaje mur. Mokry klei, po chwili jest twardy
	function S.p5bmur(w, dt, dx, dy, d, q, fa)
		local n, cz = fa == 1 and 2 or 3, ({ .66, .58, .5 })[fa]
		if not w.bum then w.bum, q.ile, q.t0 = 1, 0, 0 G.dzwiek("g_p2lina", .5, .7) end
		local t = w.t - q.t0
		if w.bum == 1 then
			obrot(w, G.cel(w, dx, dy), 420 * dt) if d > 7 then N.gonKota(w, dx, dy, 9, dt) w.idz = true else w.idz = nil end
			if t > ({ .34, .28, .24 })[fa] and (d < 9 or t > .9) then
				w.idz = nil w.bum, q.t0 = 2, w.t q.ile += 1 local rot = G.cel(w, dx, dy) w.rot = rot local len = math.clamp(d + 3, 8, 12.5)
				Be.pas(w.x, w.y, rot, len, 1.2, cz, sila(w, 21, 26), w, function(X, Y)
					local x, y = G.kier(rot) G.dzwiek("uderzenie", 1, .9) G.dzwiek("g_slina", 1.1, .7) G.wstrzas(5)
					for i = 0, floor((len - 3) / 1.5) do
						local r = 3 + i * 1.5 local a, b = X + x * r, Y + y * r table.insert(poc, { typ = "p5bmurk", x = a, y = b, z = 0, vx = i % 2, vy = 0, t = 0, dl = 6.4, stoi = true, kto = w }) sypnij(a, b, .8, 3, KUR, 5)
						if i % 2 == 0 then Be.kaluza(a, b, 1.5, .95, { dmg = sila(w, 4, 6), ef = "lep", kolor = cKR }) end
					end
				end, { od = 1.6, kolor = cCZ })
			end
		elseif t > cz + .3 then if q.ile < n then w.bum, q.t0 = 1, w.t elseif t > cz + .55 then wolny(w) end end
	end
	-- LINE CLEAR: klocki układają się w dwa rzędy z dziurą 2 na 2. Złoty klocek wisi nad kotkiem, potem zatrzymuje się i spada
	function S.p5btetris(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum, q.et, q.ile, q.dod = 1, "idzie", 0, 0
			q.os, q.r0, q.dz, q.str = los(0, 1) < .5 and 1 or 2, floor(los(2, 4.99)), los(0, 1) < .5 and 2 or 4, 1 -- kierunek rzędów, pierwszy rząd, kolumna dziury, po której stronie stoi
			local s = q.os == 1 and w.x - w.dx or w.y - w.dy q.str = s < 0 and -1 or 1
			G.dzwiek("g_p5budzi", 1.2, 1.1)
		end
		local function xy(c, r) local a, b = pole(c), pole(q.r0 + r) if q.os == 1 then return w.dx + a, w.dy + b end return w.dx + b, w.dy + a end
		local t = w.t - (q.t0 or 0)
		local sx, sy = q.str * 15.2, pole(q.r0) + 1.5 if q.os == 2 then sx, sy = sy, sx end
		if q.et == "idzie" then
			w.idz = true
			if dojdz(w, w.dx + sx, w.dy + sy, 17, dt) or w.t > 2 then
				w.idz = nil q.et, q.t0, q.kl, q.nk = "rzedy", w.t, {}, 0
				local function kawalki(l, od) for _, k in l do local c = {} for i = 2, #k do local x, y = xy(k[i][1] + od, k[i][2]) table.insert(c, { x, y }) end table.insert(q.kl, { k[1], c }) end end
				local d4 = P4[floor(los(1, 3.99))] if q.dz == 2 then kawalki(P2, 0) kawalki(d4, 4) else kawalki(d4, 0) kawalki(P2, 6) end
				G.dzwiek("g_p5budzi", .8, 1.6)
			end
			return
		end
		obrot(w, G.kat(w.dx - w.x, w.dy - w.y), 400 * dt)
		if q.et == "rzedy" then
			if q.nk < #q.kl and t > .2 + q.nk * .34 then q.nk += 1 local k = q.kl[q.nk] spada(w, k[1], k[2], .95, sila(w, 24, 29), true) G.dzwiek("rzut", .7, .6) end
			if t > .2 + #q.kl * .34 + .8 then
				q.et, q.t0 = "wisi", w.t local a, b = xy(q.dz, 0) local c, e = xy(q.dz + 1, 1) q.hx, q.hy = (a + c) / 2, (b + e) / 2
				table.insert(poc, { typ = "p5bstrz", x = q.hx, y = q.hy, z = 1.2, vx = 0, vy = 0, t = 0, dl = 12, stoi = true, kto = w }) krzyk("FILL THE GAP!", "stand in it, then run", cZL)
			end
		elseif q.et == "wisi" then
			local dl = ({ 1.9, 1.7, 1.45 })[fa]
			-- lewy dolny róg klocka 2 na 2 trzyma się pól planszy
			local function rog(v) return math.clamp(floor((v + 12) / 3 - 1 + .5), 0, 6) end
			q.ox, q.oy = rog(kot.x - w.dx), rog(kot.y - w.dy) q.lx, q.ly = w.dx + pole(q.ox) + 1.5, w.dy + pole(q.oy) + 1.5
			if floor(t / .4) ~= floor((t - dt) / .4) then G.dzwiek("g_p4tik", .7, 1 + t * .3) end
			if fa > 1 and t > .5 + q.dod * .8 and q.dod < fa - 1 then -- dorzuca klocek, który nie zostaje
				q.dod += 1 local k = WOLNE[floor(los(1, 3.99))] local ox, oy = math.clamp(floor((kot.x - w.dx + 12) / 3) + floor(los(-2, 1.99)), 0, 5), math.clamp(floor((kot.y - w.dy + 12) / 3) + floor(los(-1, 1.99)), 0, 6) local c = {} for i = 2, #k do table.insert(c, { w.dx + pole(min(7, ox + k[i][1])), w.dy + pole(min(7, oy + k[i][2])) }) end spada(w, k[1], c, .95, sila(w, 20, 25), false)
			end
			if t > dl then
				q.et, q.t0 = "leci", w.t q.ile += 1 q.dod = 0 q.pasuje = abs(q.lx - q.hx) + abs(q.ly - q.hy) < .1
				local c = {} for i = 0, 1 do for j = 0, 1 do local x, y = w.dx + pole(q.ox + i), w.dy + pole(q.oy + j) local zaj = false for _, p in poc do if p.typ:sub(1, 4) == "p5bl" and abs(p.x - x) + abs(p.y - y) < 1 then zaj = true end end if not zaj then table.insert(c, { x, y }) end end end
				spada(w, 2, c, .82, sila(w, 27, 32), true) G.dzwiek("g_p4klik", 1.2, .8) G.dzwiek("rzut", 1, .5)
			end
		elseif q.et == "leci" then
			if t > .9 then
				if q.pasuje then
					q.et, q.t0 = "pelny", w.t for i = #poc, 1, -1 do if poc[i].typ == "p5bstrz" then table.remove(poc, i) end end
					local x, y = w.dx, w.dy local rot = q.os == 1 and 90 or 180 local a, b = G.kier(rot) local e = pole(q.r0) + 1.5 if q.os == 1 then y += e else x += e end
					Be.pas(x - a * 17, y - b * 17, rot, 34, 3.5, 1.05, sila(w, 27, 32), w, nil, { kolor = cCZ }) zburz(w, 0, 1) G.dzwiek("g_p4gong", 1.2, 1.4) G.dzwiek("g_p5znak", 1, 1.4) krzyk("ROW CLEAR!", "the foreman was in it", cZL)
				elseif q.ile >= (fa == 1 and 3 or 4) then q.et, q.t0 = "koniec", w.t zburz(w, 1, .7) G.dzwiek("g_p5peka", 1, 1) else q.et, q.t0 = "wisi", w.t G.dzwiek("g_smiechM", .7, .8) end
			end
		elseif q.et == "pelny" then
			if t > 1.02 then
				w.hp = max(1, w.hp - w.mhp * .035) w.bl = .15 G.wstrzas(12) G.dzwiek("wielkie", 1.3, .9) G.dzwiek("wybuch", 1.2, .9) G.krag(w.x, w.y, 5, .5, cZL) sypnij(w.x, w.y, 2.4, 34, PYL, 10) q.szok = 3.5 q.et = nil stan(w, "p5bszok")
			end
		elseif t > .8 then for i = #poc, 1, -1 do if poc[i].typ == "p5bstrz" then table.remove(poc, i) end end q.et = nil wolny(w) end
	end
	-- LOOK OUT BELOW: z brzegu areny wyrasta rampa, a po niej zjeżdża blok na saniach. Ostatni wraca i trafia tego, kto go pchnął
	function S.p5brampa(w, dt, dx, dy, d, q, fa)
		local n, cz = fa == 1 and 2 or 3, ({ .95, .84, .74 })[fa]
		if not w.bum then w.bum, q.ile = 1, 0 end
		if w.bum == 1 then
			if not q.rx then local a, b = w.x - w.dx, w.y - w.dy if a * a + b * b < 4 then a, b = -dx, -dy end local r = G.kat(a, b) + (q.ile == 0 and 0 or (q.ile % 2 == 0 and -1 or 1) * los(75, 115)) local x, y = G.kier(r) q.rx, q.ry, q.t0 = w.dx + x * 15.4, w.dy + y * 15.4, w.t end
			w.idz = true
			if dojdz(w, q.rx, q.ry, 21, dt) or w.t - q.t0 > 2.2 then
				w.idz = nil w.bum, q.t0 = 2, w.t q.ile += 1 w.z = 3 local rot = G.cel(w, kot.x - w.x, kot.y - w.y) local do_ = G.kat(w.dx - w.x, w.dy - w.y) rot = do_ + math.clamp((rot - do_ + 180) % 360 - 180, -46, 46) q.rot = rot w.rot = rot
				local x, y = G.kier(rot) q.sx, q.sy = w.x + x * 5.4, w.y + y * 5.4 q.dlu = doBrzegu(w, q.sx, q.sy, x, y, 17.4)
				table.insert(poc, { typ = "p5brampa", x = w.x + x * 2.6, y = w.y + y * 2.6, z = 0, vx = x, vy = y, t = 0, dl = cz + (q.ile == n and 3 or 1.1), stoi = true, kto = w })
				table.insert(poc, { typ = "p5bsan", x = w.x + x * 1.8, y = w.y + y * 1.8, z = 2.7, vx = x, vy = y, t = 0, dl = cz, stoi = true, kto = w })
				Be.pas(w.x, w.y, rot, q.dlu + 5.4, 2.15, cz + .06, 0, w, nil, { od = 4.6, kolor = cCZ }) G.dzwiek("g_kamien", 1.2, .8) G.dzwiek("g_p5wlocz", .9, 1) G.wstrzas(4) sypnij(w.x + x * 2.4, w.y + y * 2.4, 2, 16, KUR, 7)
			end
		elseif w.bum == 2 then
			w.z = 3
			if w.t - q.t0 > cz then
				w.bum, q.t0 = 3, w.t local x, y = G.kier(q.rot) local v = ({ 30, 33, 36 })[fa] local ost = q.ile == n
				local X, Y, rot, dlu = q.sx, q.sy, q.rot, q.dlu
				table.insert(poc, { typ = "p5bsan", x = X - x * 2, y = Y - y * 2, z = 0, vx = x * v, vy = y * v, t = 0, dl = (dlu + 1) / v, r = 2, dmg = sila(w, 27, 32), przez = true, kto = w, po = function(a, b)
					G.dzwiek("wielkie", .9, 1) G.dzwiek("g_kamien", 1.1, .7) G.wstrzas(7) sypnij(a, b, 2.4, 24, CEG, 9)
					if ost and w.hp > 0 and w.stan == "p5brampa" then -- odbija się i wraca prosto pod rampę
						Be.pas(X, Y, rot, dlu, 2.15, .5, 0, w, function() table.insert(poc, { typ = "p5bsan", x = X + x * dlu, y = Y + y * dlu, z = 0, vx = -x * 30, vy = -y * 30, t = 0, dl = (dlu + 1.5) / 30, r = 2, dmg = sila(w, 24, 29), przez = true, kto = w }) G.dzwiek("g_p5wlocz", 1, 1.2) q.wraca = w.t + (dlu + 2.5) / 30 end, { kolor = cCZ }) G.dzwiek("g_p5pyta", 1, 1)
					end
				end })
				G.dzwiek("g_p5wlocz", 1.2, 1.3) G.dzwiek("zryw", 1, .7)
			end
		else
			w.z = 3
			if q.ile < n then if w.t - q.t0 > .55 then w.z = 0 w.bum, q.rx = 1, nil end
			elseif q.wraca and w.t > q.wraca or w.t - q.t0 > 3.4 then
				if q.wraca then q.szok = 2.6 G.dzwiek("wybuch", 1, 1) G.wstrzas(9) sypnij(w.x, w.y, 2.4, 30, CEG, 10) w.hp = max(1, w.hp - w.mhp * .01) w.bl = .15 end
				for i = #poc, 1, -1 do if poc[i].typ == "p5brampa" then table.remove(poc, i) end end
				w.z = 0 q.rx = nil if q.wraca then q.wraca = nil local x, y = G.kier(q.rot) w.x += x * 3 w.y += y * 3 stan(w, "p5bszok") else wolny(w) end
			end
		end
	end
	-- SHIFT CHANGE: gwizdek i robotnicy maszerują torami, co drugi w przeciwną stronę. Między torami jest wąski, bezpieczny pas
	function S.p5bzmiana(w, dt, dx, dy, d, q, fa)
		local v, co, dl = fa == 3 and 9 or 8, fa == 3 and 1.05 or 1.2, 5.4
		if not w.bum then
			w.bum = 1 q.os = los(0, 1) < .5 and 1 or 2 q.tory = {} G.dzwiek("g_p2flet", 1.4, 1.9) G.dzwiek("g_p2flet", 1.2, 2.2) krzyk("SHIFT CHANGE!", "mind the traffic", cZL)
			for i = -3, 3 do local l = i * 4.2 local s = sqrt(18.4 ^ 2 - l * l) local k = i % 2 == 0 and 1 or -1 local x, y, rot = w.dx - k * s, w.dy + l, k * 90 if q.os == 2 then x, y, rot = w.dx + l, w.dy - k * s, k > 0 and 180 or 0 end
				q.tory[i + 4] = { x = x, y = y, rot = rot, dl = 2 * s, nas = 1 + los(0, co) } Be.pas(x, y, rot, 2 * s, 1.05, 1, 0, w, nil, { kolor = cZL }) end
		end
		obrot(w, G.kat(dx, dy), 200 * dt)
		if w.t < 1 then return end
		if w.t < dl then for _, t in q.tory do if w.t > t.nas then
			t.nas += co * los(.9, 1.25) local x, y = G.kier(t.rot) t.k = ((t.k or floor(los(0, 3))) + 1) % 3
			table.insert(poc, { typ = "p5brob" .. t.k, x = t.x, y = t.y, z = 0, vx = x * v, vy = y * v, t = 0, dl = t.dl / v, r = 1.05, dmg = sila(w, 17, 21), przez = true, kto = w }) G.dzwiek("g_kroki", .3, 1.3)
		end end end
		if floor(w.t / 1.6) ~= floor((w.t - dt) / 1.6) then G.dzwiek("g_p2flet", .6, 2) end
		if w.t > dl + 2.4 then przerwa(w, 2.6) end
	end
	-- BLUEPRINT: na posadzce zapalają się linie planu, z linii wyrastają mury z drzwiami, a na pokój, w którym stoi kotek, spada płyta
	function S.p5bplan(w, dt, dx, dy, d, q, fa)
		local n, co, cz = 5, 1.02, 1.05
		if not w.bum then
			w.bum, q.ile = 1, 0 krzyk("BLUEPRINT!", "every room has a door. use it", O.c(INJ)) G.dzwiek("papier", 1.3, .7) G.dzwiek("g_p5znak", .9, 1.2)
			local dmg = sila(w, 15, 18)
			for _, os in { 1, 2 } do for _, l in { -3.5, 3.5 } do for _, o in { { -8, 4.4 }, { -3.6, 2.2 }, { 1.4, 2.2 }, { 3.6, 4.4 } } do
				local x, y, rot = w.dx + o[1], w.dy + l, 90 if os == 2 then x, y, rot = w.dx + l, w.dy + o[1], 180 end
				Be.pas(x, y, rot, o[2], .7, 1.35, dmg, w, function(X, Y)
					local a, b = G.kier(rot) for r = .7, o[2] - .4, 1.45 do table.insert(poc, { typ = "p5bmurk", x = X + a * r, y = Y + b * r, z = 0, vx = floor(r) % 2, vy = 0, t = .9, dl = 1.2 + n * co + cz + .9, stoi = true, kto = w }) end
					sypnij(X + a * o[2] / 2, Y + b * o[2] / 2, 1.4, 6, CEG, 7) if l < 0 and o[1] == -8 then G.dzwiek("g_kamien", 1.2, .8) G.wstrzas(6) end
				end, { kolor = cIN })
			end end end
		end
		if w.t < 1.4 then obrot(w, 45, 500 * dt) else obrot(w, G.kat(dx, dy), 300 * dt) end
		if q.ile < n and w.t > 1.7 + q.ile * co then
			q.ile += 1
			-- płyta celuje w kotka, ale mieści się w pokoju
			local function wPokoju(v) return v < -3.5 and min(v, -7.4) or v > 3.5 and max(v, 7.4) or 0 end
			local function plyta(X, Y, i) local a, b = X - w.dx, Y - w.dy local e = sqrt(a * a + b * b) if e > 14.5 then X, Y = w.dx + a / e * 14.5, w.dy + b / e * 14.5 end
				Be.pas(X - 3.3, Y, 90, 6.6, 3.3, cz, sila(w, 27, 32), w, function() if i == 1 then G.dzwiek("wielkie", 1, .8) G.dzwiek("g_kamien", 1.1, .7) G.wstrzas(8) end end, { kolor = cCZ })
				table.insert(poc, { typ = "p5bplyta", x = X, y = Y, z = 15, X0 = X, Y0 = Y, X = X, Y = Y, spad = 15, t = 0, dl = cz, kto = w, po = function(c, f) sypnij(c, f, 3.4, 26, CEG, 9) table.insert(poc, { typ = "p5bplyta", x = c, y = f, z = 0, vx = 1, vy = 0, t = 0, dl = .55, stoi = true, kto = w }) end })
			end
			local X, Y = w.dx + wPokoju(kot.x - w.dx), w.dy + wPokoju(kot.y - w.dy) plyta(X, Y, 1)
			if q.ile % 2 == 0 then local k = los(0, 1) < .5 local a = k and 7.4 or 0 local b = k and 0 or 7.4 if X - w.dx + a > 9 then a = -a end if Y - w.dy + b > 9 then b = -b end plyta(X + a, Y + b, 2) end
			G.dzwiek("rzut", 1, .5) G.dzwiek("g_p4klik", .8, .8)
		end
		if w.t > 1.7 + n * co + cz + .2 then przerwa(w, 2.8) end
	end
	-- na tego, kto stoi mu pod brzuchem: cofa się, bodzie i wbija się kaskiem w posadzkę
	function S.p5bbodz(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum = 1 w.rot = G.cel(w, dx, dy) q.rot = w.rot G.dzwiek("g_byk", 1.2, .9) Be.pas(w.x, w.y, w.rot, 9.5, 2.3, .62, sila(w, 24, 29), w, function(X, Y) local x, y = G.kier(q.rot) Be.ciag(X, Y, 12, -15, .3, w) G.dzwiek("uderzenie", 1.2, .7) G.wstrzas(7) sypnij(X + x * 6, Y + y * 6, 1.8, 22, CEG, 9) end, { od = 0, kolor = cCZ }) end
		if w.t > .5 and w.t < .66 then local x, y = G.kier(q.rot) if doBrzegu(w, w.x, w.y, x, y, 17) > 1 then w.x += x * 26 * dt w.y += y * 26 * dt end end
		if w.t > 1.5 then wolny(w, .4) end
	end
	function S.p5blunch(w, dt, dx, dy, d, q) w.rot = 45 if not w.bum then w.bum = true G.dzwiek("g_p4gong", .8, 1.6) end if floor(w.t / .6) ~= floor((w.t - dt) / .6) then G.dzwiek("g_babelki", .5, 1.4) G.dzwiek("papier", .3, 1.2) end if w.t > (q.okno or 2.4) then wolny(w, .35) end end
	function S.p5bszok(w, dt, dx, dy, d, q) if not w.bum then w.bum = true w.z = 0 G.dzwiek("g_byk", 1, 1.4) G.dzwiek("rzmetal", .9, 1.5) end w.rot = 45 if floor(w.t / .6) ~= floor((w.t - dt) / .6) then G.dzwiek("rzmetal", .35, 1.8) end if w.t > (q.szok or 2.4) then wolny(w, .3) end end
	-- nowa faza: tupie, para bucha z nozdrzy, a dookoła podskakują cegły
	function S.p5bprzest(w, dt, dx, dy, d, q)
		if not w.bum then
			w.bum, w.pod, w.z = true, true, 0 q.nr, q.sp, q.ile, q.et, q.rx, q.wraca = 1, 0, 0, nil, nil, nil w.idz = nil czysto(w) Be.ciag(w.x, w.y, 12, -10, .7, w)
		end
		obrot(w, 45, 500 * dt)
		if q.ile < 2 and w.t > .5 + q.ile * .5 then q.ile += 1 G.dzwiek("g_byk", 1.4, .7) G.dzwiek("uderzenie", 1.2, .6) G.wstrzas(9) G.krag(w.x, w.y, 7, .5, cCZ) Be.fala(w.x, w.y, 2, 17, 9.5, sila(w, 17, 21), w, {}) for i = 0, 11 do local a = i * pi / 6 sypnij(w.x + cos(a) * 4.4, w.y + sin(a) * 4.4, .6, 3, CEG, 9) end end
		if w.t > 1.9 then w.pod = nil wolny(w, .25) end
	end
	-- popisowe ataki po kolei, między nimi zawsze kielnia
	local POPIS = { { "p5btetris", "p5brampa" }, { "p5bzmiana", "p5btetris", "p5brampa" }, { "p5bplan", "p5btetris", "p5bzmiana", "p5bplan", "p5brampa" } }
	function RU.p5bawol(w, dt, dx, dy, d, gon)
		w.t += dt w.kx, w.ky = 0, 0
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "p5bprzest" and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "p5bprzest") return end
		q.blisko = max(0, q.blisko + (d < 5.2 and dt or -1.6 * dt))
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		w.idz = nil
		if not gon then w.stan = "stoi" return end
		w.odp = max(0, (w.odp or .8) - dt)
		if w.odp > 0 then
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if d > 7 then w.stan = "idzie" N.gonKota(w, dx, dy, 6, dt) else w.stan = "stoi" end
			return
		end
		if q.blisko > 5.5 then q.blisko = 0 stan(w, "p5bbodz") return end
		q.nr += 1
		if q.nr % 2 == 1 then stan(w, "p5bmur") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
end

-- ---------- twarde klocki i mury: każdy gracz pilnuje u siebie swojego kotka ----------
local function boss() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "p5bawol" then return w end end return nil end
local function kier8(p) return floor(math.deg(math.atan2(p.vx, -p.vy)) / 45 + .5) % 8 end
local FR = {
	p5bmurk = function(p) local d = p.vx > .5 and 4 or 0 return d + (p.dl - p.t < .4 and 3 or p.t < .55 and 0 or p.t < .9 and 1 or 2) end,
	p5bstrz = function(p) return floor(p.t * 8) % 4 end, p5brampa = kier8, p5bsan = kier8, p5bplyta = function(p) return p.stoi and 1 or 0 end, p5bmig = function() return 0 end,
}
for k = 0, 2 do FR["p5brob" .. k] = function(p) return kier8(p) * 4 + floor(p.t * 9 + p.x + p.y) % 4 end end
for k = 1, 6 do FR["p5bk" .. k] = function() return 0 end FR["p5bl" .. k] = function(p) return mig == 0 and floor(G_.czas() * 12) % 2 or mig == 1 and 2 or 0 end end
-- Razem.luau pyta o klatkę samym { t = 1 }: taki pocisk nie ma ani rodzaju, ani kierunku
for k, f in FR do FR[k] = function(p) return p.typ and f(p) or 0 end end
M.POC.p5bmig = function() return M.POC.p5bstrz(0) end
local LX, BK = {}, .42 -- twarde klocki w tej klatce; połowa szerokości kotka
local function wKlocku(x, y) for i = 1, #LX, 2 do if abs(x - LX[i]) < 1.5 + BK and abs(y - LX[i + 1]) < 1.5 + BK then return true end end return false end
local bylMig = false
-- wszystkie klocki naraz w drobny mak
local function rozbij()
	local poc, n = Be_.poc, 0
	for j = #poc, 1, -1 do local k = poc[j] if k.typ:sub(1, 4) == "p5bl" then n += 1 table.remove(poc, j) local c = M.KOL[tonumber(k.typ:sub(5)) or 1] N_.sypnij(k.x, k.y, 1.6, 9, { c[1], c[2], PAP }, 9) end end
	if n > 0 then G_.dzwiek("rozpad", 1, .9) end
end
local wyp = nil -- kierunek, w którym kotek wychodzi spod klocka
local PRZ = { p5bprzest = true }
local GOSC = { p5bsan = PRZ, p5bplyta = PRZ, p5brampa = function(st, byl, p) return st ~= "p5brampa" and p.t > .6 end, p5bstrz = function(st, byl, p) return st ~= "p5btetris" and p.t > .6 or mig == 0 end }
for k = 0, 2 do GOSC["p5brob" .. k] = PRZ end
for k = 1, 6 do GOSC["p5bk" .. k] = PRZ end
function B.krok(dt)
	local poc = Be_.poc
	W.uGoscia(G_, Be_, boss(), GOSC, PRZ)
	mig = nil table.clear(LX)
	for i = #poc, 1, -1 do local p = poc[i]
		if FR[p.typ] and not p.fr then p.fr = FR[p.typ] end
		if p.typ == "p5bmig" then
			mig = p.vx
			if p.t > p.dl - .04 then table.remove(poc, i) mig = nil break end
		elseif p.typ:sub(1, 4) == "p5bl" then table.insert(LX, p.x) table.insert(LX, p.y) end
	end
	-- znak zniknął (także wtedy, gdy na wolnym sprzęcie wygasł między klatkami)
	if bylMig and mig == nil then rozbij() table.clear(LX) end
	bylMig = mig ~= nil
	local w = boss()
	if not w or w.hp <= 0 or w.umar or kot.hp <= 0 or kot.scena then wyp = nil return end
	if wKlocku(kot.x, kot.y) then
		if not wyp then -- najbliższe wolne miejsce w jednym z czterech kierunków
			local naj = 99 for _, k in { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } } do local r = .05 while r < 14 and wKlocku(kot.x + k[1] * r, kot.y + k[2] * r) do r += .1 end if r < naj and (kot.x + k[1] * r - w.dx) ^ 2 + (kot.y + k[2] * r - w.dy) ^ 2 < 330 then naj, wyp = r, k end end
			if naj < .7 and wyp then kot.x += wyp[1] * naj kot.y += wyp[2] * naj wyp = nil end
		end
		if wyp then for _ = 1, 8 do kot.x += wyp[1] * 3 * dt kot.y += wyp[2] * 3 * dt if not wKlocku(kot.x, kot.y) then break end end end
	else wyp = nil end
	for _, p in poc do if p.typ == "p5bmurk" and p.t > .9 and p.dl - p.t > .3 then
		local a, b = kot.x - p.x, kot.y - p.y local d2 = a * a + b * b
		if d2 < 1.45 * 1.45 then local d = max(.05, sqrt(d2)) kot.x, kot.y = p.x + a / d * 1.45, p.y + b / d * 1.45 end
	end end
end
function B.czysc() mig, wyp, bylMig = nil, nil, false end

-- ---------- scenki ----------
-- Na budowę spada klocek, a na klocku siedzi brygadzista i czyta plan. Zerka znad kartki, zeskakuje, gwiżdże. Robotnicy przebiegają truchtem. Kielnia w dłoń: jest co murować.
B.SCENKI.p5bawol = { dl = 7, im = 3.5, f = function(w, t, N)
	local G = N.G
	w.rot, w.fazaB, w.wol, w.stan, w.z, w.idz = 45, 1, nil, "scena", 0, nil
	if t < .6 then w.an, w.fr = "siedzi", 0 w.z = 16 * (1 - (t / .6) ^ 2)
	elseif t < 2.2 then w.an, w.fr = "siedzi", floor(t * 2) % 2 if N.raz("bum") then G.dzwiek("wielkie", 1.1, .8) G.dzwiek("g_kamien", 1.2, .8) G.wstrzas(9) N.pyl(w.x, w.y, 3, 34, KUR, 9, 1) end if N.raz("pap" .. floor(t / .5)) then G.dzwiek("papier", .5, 1.1) end
	elseif t < 3 then w.an, w.fr = "siedzi", 2 if N.raz("zer") then G.dzwiek("g_p5pyta", 1, .8) end
	elseif t < 3.5 then w.an, w.fr = "hop", 0 w.z = 1.3 * (1 - (t - 3) / .5) + sin((t - 3) / .5 * pi) * 2.6 if N.raz("hop") then G.dzwiek("zryw", 1, .7) for k = 1, 6 do N.pyl(w.x, w.y, 1.6, 4, { M.KOL[k][1], M.KOL[k][2] }, 8, 1) end end
	elseif t < 5.6 then
		w.an, w.fr = "gwizd", floor(t * 9) % 2 if N.raz("lad") then G.dzwiek("uderzenie", 1.1, .7) G.wstrzas(7) end
		if t > 3.8 and N.raz("gw" .. floor((t - 3.8) / .5)) then G.dzwiek("g_p2flet", 1.2, 2) end
		-- robotnicy przebiegają przed nim i za nim
		if t > 4 then for i = 0, 5 do if t > 4 + i * .22 and N.raz("rob" .. i) then local s = i % 2 == 0 and 1 or -1 local k = 9 / 1.4142 local l = i % 2 == 0 and -3.4 or 3.4 table.insert(Be_.poc, { typ = "p5brob" .. i % 3, x = w.x - s * 7 + l * .7071, y = w.y - s * 7 - l * .7071 + (s > 0 and -1 or 1), z = 0, vx = s * k, vy = s * k, t = 0, dl = 2, r = 0, przez = true, kto = w }) G.dzwiek("g_kroki", .5, 1.3) end end end
	elseif t < 6.2 then w.an, w.fr = "wali", 0
	else w.an, w.fr = "wali", t < 6.6 and 1 or 2 if N.raz("kie") then G.dzwiek("uderzenie", 1.1, .8) G.dzwiek("g_slina", 1, .7) G.wstrzas(7) N.pyl(w.x + 2, w.y - 2, 2, 20, KUR, 8, 1) end end
end }
-- Ostatnia układanka: klocki spadają obok niego, jeden, drugi, trzeci, czwarty. Rozgląda się i rozumie, że brakujący klocek to on. Rząd mruga, wybucha, kask spada z nieba, a najmniejszy robotnik zakłada go i gwiżdże na przerwę.
B.SMIERC = { p5bawol = { dl = 7.4, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.pod, w.stan, w.rot, w.idz = w.sx, w.sy, 0, nil, "scena", 45, nil
	local MIE, WY = { -3.2, 3.2, -6.4, 6.4 }, 1 / 1.4142
	for i, l in MIE do local t0 = .3 + i * .36 if t > t0 and N.raz("kl" .. i) then local x, y = w.x + l * WY, w.y + l * WY table.insert(Be_.poc, { typ = "p5bk" .. ({ 3, 1, 5, 4 })[i], x = x, y = y, z = 14, X0 = x, Y0 = y, X = x, Y = y, spad = 14, t = 0, dl = .4, fr = function() return 0 end, po = function(a, b) table.insert(Be_.poc, { typ = "p5bl" .. ({ 3, 1, 5, 4 })[i], x = a, y = b, z = 0, t = 0, dl = 99, stoi = true, fr = function(p) return p.mr and floor(p.t * 12) % 2 or 0 end }) G.dzwiek("uderzenie", 1, .8) G.dzwiek("g_kamien", 1, 1) G.wstrzas(6) N.pyl(a, b, 1.8, 12, KUR, 7, .5) end }) end end
	if t < 2.2 then w.an, w.fr = "rozgl", t < 1.1 and floor(t * 5) % 2 or floor(t * 3) % 2
	elseif t < 3.4 then
		w.an, w.fr = "rozgl", t < 2.7 and 2 or floor(t * 9) % 2 if N.raz("rz") then G.dzwiek("g_p4gong", 1.2, 1.4) G.dzwiek("g_p5blad", 1, 1) for _, p in Be_.poc do if p.typ:sub(1, 4) == "p5bl" then p.mr = true end end end
	elseif t < 5 then
		if N.raz("bum") then for i = #Be_.poc, 1, -1 do local p = Be_.poc[i] if p.typ:sub(1, 4) == "p5bl" then local c = M.KOL[tonumber(p.typ:sub(5)) or 1] N.pyl(p.x, p.y, 1.8, 16, { c[1], c[2], PAP }, 10, 1) table.remove(Be_.poc, i) end end G.dzwiek("wybuch", 1.3, .8) G.dzwiek("wielkie", 1.2, .8) G.wstrzas(13) G.krag(w.x, w.y, 7, .6, O.c(ZLO)) N.pyl(w.x, w.y, 2.4, 40, PYL, 11, 2) end
		-- kask leci wysoko i spada, wirując
		local e = (t - 3.4) / 1.6 w.an, w.fr = "koniec", floor(t * 9) % 4 w.z = max(0, sin(min(1, e * 1.1) * pi) * 11) if N.raz("wir" .. floor(t / .3)) then G.dzwiek("rzmetal", .3, 1.8) end
	elseif t < 5.5 then w.an, w.fr = "koniec", 4 if N.raz("sp") then G.dzwiek("rzmetal", 1.1, 1.1) G.dzwiek("puszka", 1, .8) G.wstrzas(3) N.pyl(w.x, w.y, 1.4, 10, KUR, 6, .5) end
	elseif t < 6 then w.an, w.fr = "koniec", 5 if N.raz("pod") then G.dzwiek("g_kroki", .8, 1.5) G.dzwiek("pisk", .7, 1.5) end
	elseif t < 6.3 then w.an, w.fr = "koniec", 6 if N.raz("zak") then G.dzwiek("pyk", 1.1, .8) end
	else w.an, w.fr = "koniec", 7 + floor(t * 6) % 2 if N.raz("gw" .. floor(t / .35)) then G.dzwiek("g_p2flet", .9, 2.3) end if t > 7.2 and N.raz("pa") then N.pyl(w.x, w.y, 2, 36, PYL, 8, 2) G.dzwiek("g_p5brawo", .9, 1.2) end end
end } }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t
	local q = type(w.wol) == "table" and w.wol or nil -- u gościa nie ma pamięci bossa
	if st == "scena" then return w.an or "stoi", w.fr or 0
	elseif st == "idzie" or w.idz then return "idzie", floor(w.faza) % 8
	elseif st == "ryczy" or st == "p5bprzest" then return "ryk", floor(czas * 11) % 2
	elseif st == "p5bmur" then if q and w.bum == 2 then local e = t - q.t0 local cz = ({ .66, .58, .5 })[w.fazaB or 1] return "wali", e < cz - .06 and 0 or e < cz + .16 and 1 or 2 end return "wali", t < .7 and 0 or 2
	elseif st == "p5btetris" then local e = q and q.et if e == "leci" or e == "rzedy" and t % .7 < .3 then return "steruje", 2 end return "steruje", floor(czas * 2.6) % 2
	elseif st == "p5brampa" then if w.z > 1 then for _, p in Be_.poc do if p.typ == "p5bsan" and p.stoi then return "pcha", p.dl - p.t < .2 and 1 or 0 end end return "pcha", floor(czas * 4) % 2 == 0 and 2 or 2 end return "idzie", floor(czas * 14) % 8
	elseif st == "p5bzmiana" then if t < 1 or t % 1.6 < .5 then return "gwizd", floor(czas * 10) % 2 end return "steruje", floor(czas * 2.6) % 2
	elseif st == "p5bplan" then return "plan", t % 1 < .4 and 1 or 0
	elseif st == "p5bbodz" then return "bodzie", t < .54 and 0 or 1
	elseif st == "p5blunch" then return "lunch", floor(t * 4) % 4
	elseif st == "p5bszok" or st == "oglusz" then return "szok", floor(t * 7) % 4 end
	return "stoi", floor(czas * 3) % 4
end
local OSIEM = { steruje = true, pcha = true, bodzie = true, plan = true, gwizd = true }
local PRZOD = { ryk = true, lunch = true, szok = true, siedzi = true, hop = true, rozgl = true } -- zawsze przodem do kamery
function B.rysuj(w, duszek, czas, r)
	local an, f = B.poza(w, czas)
	if an == "koniec" then return duszek("p5bkon" .. f, M.koniec, f) end
	if PRZOD[an] then r = 2 elseif OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`p5ba{an}{r}/{f}`, M.bawol, r * 22.5, an, f)
end
function B.zadania(d)
	for k = 1, 6 do d(`bep5bk{k}0`, M.POC["p5bk" .. k], 0) for f = 0, 2 do d(`bep5bl{k}{f}`, M.POC["p5bl" .. k], f) end end
	for k, n in { p5bmurk = 8, p5bstrz = 4, p5brampa = 8, p5bsan = 8, p5bplyta = 2, p5brob0 = 32, p5brob1 = 32, p5brob2 = 32 } do for f = 0, n - 1 do if n < 32 or f // 4 % 2 == 0 then d("be" .. k .. f, M.POC[k], f) end end end
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, wali = 3 } do for f = 0, n - 1 do d(`p5ba{an}{r}/{f}`, M.bawol, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { steruje = 3, pcha = 3, bodzie = 2, plan = 2, gwizd = 2 } do for f = 0, n - 1 do d(`p5ba{an}{r}/{f}`, M.bawol, r * 22.5, an, f) end end end
	end
	for an, n in { ryk = 2, lunch = 4, szok = 4, siedzi = 3, hop = 1, rozgl = 3 } do for f = 0, n - 1 do d(`p5ba{an}2/{f}`, M.bawol, 45, an, f) end end
	for f = 0, 8 do d("p5bkon" .. f, M.koniec, f) end
end
local cZL, cPA, cCZ = nil, nil, nil
local function kwadrat(ekran, x, y, p, sz, k) for _, q in { { -1, -1, 1, 0 }, { 1, -1, 0, 1 }, { 1, 1, -1, 0 }, { -1, 1, 0, -1 } } do W.pasek(ekran, x + q[1] * p, y + q[2] * p, q[3], q[4], 0, 2 * p, sz, 1, k, k) end end
function B.podloga(ekran)
	local w = boss()
	if not w or w.hp <= 0 or w.umar then return end
	if not cZL then cZL, cPA, cCZ = O.c(ZLO), O.c(PAP), O.c(CZ) end
	-- dziura w rzędzie: złota ramka
	for _, p in Be_.poc do if p.typ == "p5bstrz" then local e = p.t * 1.2 % 1 kwadrat(ekran, p.x, p.y, 2.9, .16, cZL) kwadrat(ekran, p.x, p.y, 2.7 * (1 - e) + .3, .1, cPA) end end
	-- gdzie spadnie złoty klocek
	local q = w.stan == "p5btetris" and type(w.wol) == "table" and w.wol or nil
	if q and q.et == "wisi" and q.lx then local dz = abs(q.lx - q.hx) + abs(q.ly - q.hy) < .1 kwadrat(ekran, q.lx, q.ly, 3, .2, dz and cZL or cCZ) kwadrat(ekran, q.lx, q.ly, 2.4, .08, cPA) end
end
function B.duszki(dodaj, duszek, czas)
	local w = boss()
	local q = w and w.hp > 0 and w.stan == "p5btetris" and type(w.wol) == "table" and w.wol or nil
	-- klocek wisi wysoko i kołysze się nad kotkiem
	if q and q.et == "wisi" and q.lx then local s = duszek("bep5bk20", M.POC.p5bk2, 0) for i = 0, 1 do for j = 0, 1 do dodaj(s, { x = q.lx + i * 3 - 1.5, y = q.ly + j * 3 - 1.5 }, 11 + sin(czas * 3) * .3) end end end
end
return B
