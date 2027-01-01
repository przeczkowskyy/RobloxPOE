--!native
--!optimize 2
-- DOCTOR CORVUS: boss poziomu QUARANTINE LANE. Wygląd jest w Sre3p2m.luau.
-- Zwykły atak: dziobie laską raz, dwa albo trzy razy i odskakuje, a w miejscu, z którego odskoczył, zostaje dym z ziół. Pomysł: PIJAWKI. Przyczepiają się do kotka i oddają jego zdrowie doktorowi, dopóki ich nie strząśnie turlaniem; najedzona wraca do słoja, a złapana po drodze oddaje serduszka.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = require(script.Parent.Sre3p2m)
local B = { POC = M.POC, SCENKI = {}, RU = {}, ILE = M.ILE, WYG = M.WYG }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, INK = PAL.papier, PAL.tusz
local g = Random.new()
local PIO, DYM, SER = { PAL.s3czr, PAL.s3czrj, PAL.s3dach }, { PAL.s3ziej, PAL.s3zie, PAL.s3tynkz }, { PAL.s3zii, PAL.s3ziej, PAP }

B.T = {
	s3dok = { n = "DOCTOR CORVUS", boss = true, hp = 240000, bije = 2.6, exp = 540, zl = { 720, 960 }, r = 1.35, wys = 4.8, pas = 6.6, prog = 40, hoj = 6, od = 34, go = 60, re = 0, glos = { "g_kruk", 1, .7 }, odr = 0, panc = 34, zyw = 16, kol = { PAL.s3czr, PAL.s3dzi, PAL.s3zie, PAL.s3czrj } },
	s3pij = { n = "LITTLE HELPER", hp = 60, exp = 12, zl = { 5, 9 }, r = .5, wys = 1.4, pas = 2.1, prog = 40, hoj = 1, od = 34, go = 60, re = .2, glos = { "g_slina", .4, 1.4 }, odr = 1, zyw = 10, kol = { PAL.s3zie, PAL.s3ziej, PAL.s3skora } },
}
B.STANY = { "s3dziob", "s3hop", "s3pijaw", "s3kwar", "s3recep", "s3stado", "s3lyz", "s3boi", "s3p2prz", "s3ssie", "s3syta" }
local DZ, KW = .92, 1.45 -- jedno dziobnięcie, jeden sektor
M.WYG.s3dok.st = {
	s3dziob = function(w) local e = w.t % DZ return "dziobie", e < .46 and 0 or e < .7 and 1 or 2 end,
	s3hop = function(w) return "skok", (w.t < .1 or w.t > .42) and 0 or 1 end,
	s3pijaw = function(w) return "sloj", w.t < .7 and floor(w.t * 9) % 2 or w.t < 1.1 and 2 or 3 end,
	s3kwar = { "kadzi", 4, tempo = 5 }, s3recep = { "pisze", 4, tempo = 7 }, s3stado = { "stado", 4, tempo = 6 }, s3boi = { "boi", 2, tempo = 9 },
	s3lyz = function(w, czas) local m = w.kro or 0 if m > 0 then return "karmi", m > 1 and 1 or 0 end return "goni", floor(czas * 13) % 8 end,
	s3p2prz = { "ryczy", 4, tempo = 9 }, ryczy = { "ryczy", 4, tempo = 9 }, oglusz = { "oglusz", 4, tempo = 6 },
}
local G, kot, Be, N_
-- lina kwarantanny: trzy sznury ze środka areny (kąty w stopniach)
local LINY = { 105, 225, 345 }
local function dlug(w) return 1.1 + ((w.fazaB or 1) == 1 and 4 or 5) * KW + .5 end
function B.start(N)
	G, kot, Be, N_ = N.G, N.kot, N.Be, N
	local poc, obrot, los, sypnij = N.poc, N.obrot, N.los, N.sypnij
	local u32 = function(k) return R.u32(R.hx(k)) end
	local cDY, cPI, cZO, cSZ = u32(PAL.s3ziej), u32(PAL.s3zie), u32(PAL.s3zol), u32(PAL.s3czrj)
	local S, Bo = {}, nil
	local function rzecz(w, typ, x, y, dl, n) local p = { typ = typ, x = x, y = y, z = 0, t = 0, dl = dl, dmg = 0, r = .01, stoi = true, kto = w, fr = function(p) return floor(p.t * 5) % (n or 4) end } table.insert(poc, p) return p end
	local function serce(w, x, y, X, Y) table.insert(poc, { typ = "s3serd", x = x, y = y, z = 1.6, X0 = x, Y0 = y, X = X, Y = Y, t = 0, dl = .7, dmg = 0, r = .01, kto = w }) end
	local function serca(w, x, y, n) for i = 1, n do local a = i * 2.4 rzecz(w, "s3serd", x + cos(a) * .9 * (n > 1 and 1 or 0), y + sin(a) * .9 * (n > 1 and 1 or 0), 7).serd = true end end
	local function dym(x, y, ro, n) for i = 1, n do local a, r = los(0, 6.28), sqrt(g:NextNumber()) * ro sypnij(x + cos(a) * r, y + sin(a) * r, .8, 3, DYM, 2) end end

	-- 1. zwykły atak: dziobnięcia laską po linii, a potem odskok; zostaje chmura ziół
	function S.s3dziob(w, dt, dx, dy, d, q, fa)
		local i = floor(w.t / DZ) local e = w.t - i * DZ
		if i >= fa then q.hop = true Bo.stan(w, "s3hop") return end
		if e < .12 then obrot(w, G.cel(w, dx, dy), 1100 * dt)
		elseif Bo.raz(w, "c" .. i) then Be.pas(w.x, w.y, w.rot, 6.6, .95, .4, Bo.sila(w, 22, 28), w, function() G.dzwiek("wbita", .9, .9) G.dzwiek("g_kruk", .4, 1.3) local x, y = G.kier(w.rot) sypnij(w.x + x * 4, w.y + y * 4, .5, 8, { PAL.s3kamj, PAL.s3brukj, PAP }, 6) end, { od = .4 }) end
		if e > .46 and e < .62 then local x, y = G.kier(w.rot) G.rusz(w, x * 17 * dt, y * 17 * dt) end
	end
	function S.s3hop(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then local x, y = G.kier(w.rot) q.d.X, q.d.Y = Bo.wArenie(w, w.x - x * 6, w.y - y * 6, 16) G.dzwiek("g_lopot", .9, 1.2) dym(w.x, w.y, 2.2, 8) rzecz(w, "s3obl", w.x, w.y, 1) Be.kaluza(w.x, w.y, 2.3, 3.4, { dmg = Bo.sila(w, 7, 9), kolor = cDY }) end
		if Bo.skok(w, 0, .45, q.d.X, q.d.Y, 1.6) and w.t > .55 then Bo.wolny(w) end
	end
	-- 2. pomysł: pijawki ze słoja. Strząsa je turlanie; najedzone turlają się z powrotem do doktora
	function S.s3pijaw(w, dt, dx, dy, d, q, fa)
		if not q.d.a and #Bo.sludzy(w, "s3pij") > 0 then Bo.stan(w, "s3recep") return end
		obrot(w, G.cel(w, dx, dy), 420 * dt)
		if Bo.raz(w, "a") then G.dzwiek("g_babelki", .8, .8) if (q.pn or 0) < 2 then q.pn = (q.pn or 0) + 1 H.baner("OPEN WIDE, LITTLE ONES", "roll to shake the leeches off", PAL.s3ziej) end end
		if Bo.raz(w, "b", .75) then G.dzwiek("g_pop", 1, .8) G.dzwiek("g_plusk", .9, 1) q.pij, q.zab, q.odd = {}, 0, 0 local x, y = G.kier(w.rot) for i = 0, fa + 1 do local a = (i - (fa + 1) / 2) * 26 local X, Y = G.kier(w.rot + a) local v = Bo.postaw(w, "s3pij", w.x + X * 3.4, w.y + Y * 3.4) if v then v.nrp, v.syt, v.wiek = i, 0, 0 table.insert(q.pij, v) sypnij(v.x, v.y, .6, 6, SER, 4) end end end
		if w.t > 1.5 then Bo.wolny(w, .6) end
	end
	function B.RU.s3pij(w, dt, dx, dy, d, gon)
		w.t += dt local pan = w.pan w.wiek = (w.wiek or 0) + dt d = sqrt(dx * dx + dy * dy) -- d od silnika celuje w miejsce, do którego kotek biegnie
		if not pan or pan.hp <= 0 then if w.wiek > .5 then Bo.usun(w) end return end
		if w.stan == "s3ssie" then
			-- siedzi na kotku; szybki ruch (turlanie) ją zrywa
			local px, py = w.x + dx, w.y + dy local v = dt > 0 and w.kpx and sqrt((px - w.kpx) ^ 2 + (py - w.kpy) ^ 2) / dt or 0 w.kpx, w.kpy = px, py w.szyb = max(0, (w.szyb or 0) + (v > 10.5 and dt or -dt * .5))
			if w.szyb > .045 or d > 4 then w.szyb, w.z = 0, 0 local a = los(0, 6.28) G.rusz(w, cos(a) * 1.8, sin(a) * 1.8) G.dzwiek("g_pop", .8, 1.6) sypnij(w.x, w.y, .5, 6, SER, 4) N.nowyStan(w, "stoi") w.odp = 1.7 return end
			local a = (w.nrp or 0) * 1.5 w.x += dx + (cos(a) * .35 - (w.ox or 0)) w.y += dy + (sin(a) * .35 - (w.oy or 0)) w.ox, w.oy = 0, 0 w.z = 1.5 + (w.nrp or 0) * .25
			local k = floor(w.t / .7) if k > (w.ssak or 0) then w.ssak = k w.syt = (w.syt or 0) + 1 Be.strefa(w.x, w.y, .9, .02, N.sila(w, 5, 7), w, function() end, cPI) G.dzwiek("g_slina", .6, 1.2 + k * .08) serce(w, w.x, w.y, pan.x, pan.y) pan.hp = min(pan.mhp, pan.hp + pan.mhp * .0014)
				if k >= 5 then w.z = 0 G.dzwiek("g_brzuch", .7, 1.5) N.nowyStan(w, "s3syta") end end
			return
		elseif w.stan == "s3syta" then
			local x, y = pan.x - w.x, pan.y - w.y local l = sqrt(x * x + y * y) obrot(w, G.kat(x, y), 500 * dt) N.idz(w, x, y, 2.6, dt) w.faza += dt * 6
			if l < 2 then w.lic = true local q = Bo.mozg(pan) q.odd = (q.odd or 0) + 1 pan.hp = min(pan.mhp, pan.hp + pan.mhp * .012) G.dzwiek("mikstura", .9, .8) sypnij(pan.x, pan.y, 1.6, 14, SER, 6) Bo.usun(w, SER) end
			return
		end
		w.odp = max(0, (w.odp or .3) - dt) w.z = max(0, (w.z or 0) - dt * 6)
		if w.wiek > 16 then w.lic = true Bo.usun(w) return end
		if d > 1.1 then w.stan = "idzie" obrot(w, G.kat(dx, dy), 500 * dt) local s = sin(w.t * 5 + (w.nrp or 0)) * .4 N.idz(w, dx - dy * s, dy + dx * s, 5.4, dt) w.faza += dt * 7
		elseif w.odp <= 0 then w.szyb, w.ssak, w.kpx = 0, 0, nil G.dzwiek("wbita", .5, 1.6) N.nowyStan(w, "s3ssie") else w.stan = "stoi" end
	end
	-- 3. kwarantanna: trzy sznury dzielą arenę, a doktor okadza części po kolei. Przez sznur przechodzi się turlaniem
	function S.s3kwar(w, dt, dx, dy, d, q, fa)
		w.rot = 45 if w.t < .7 then Bo.skok(w, 0, .6, w.dx, w.dy, 2.4) else w.x, w.y, w.z = w.dx, w.dy, 0 end
		if Bo.raz(w, "a") then G.dzwiek("g_dzwon", .8, 1.2) if (q.kn or 0) < 2 then q.kn = (q.kn or 0) + 1 H.baner("QUARANTINE!", "roll under the ropes", PAL.s3zol) end end
		local n = fa == 1 and 4 or 5
		for i = 0, n - 1 do if Bo.raz(w, "k" .. i, 1.1 + i * KW) then
			-- wskazuje część, w której stoi kotek, żeby musiał się ruszyć; w ostatniej fazie zostaje jedna czysta
			local a = G.kat(kot.x - w.dx, kot.y - w.dy) local moj = floor(((a - 45 + 60) % 360) / 120) local czy = {}
			if fa == 3 then local wol = (moj + g:NextInteger(1, 2)) % 3 for s = 0, 2 do if s ~= wol then table.insert(czy, s) end end else czy = { i % 3 == 2 and (moj + 1) % 3 or moj } end
			G.dzwiek("g_dzwon", .5, 1.6)
			for _, s in czy do local r = 45 + s * 120 Be.stozek(w.dx, w.dy, r, 60, 19, 1.2, Bo.sila(w, 24, 30), w, function() G.dzwiek("g_p4para", .9, .8) for j = 1, 16 do local b, m = math.rad(r + los(-54, 54)), los(3, 17) local x, y = G.kier(math.deg(b)) x, y = w.dx + x * m, w.dy + y * m sypnij(x, y, 1, 3, DYM, 3) if j % 2 == 0 then rzecz(w, "s3obl", x, y, .8) end end end, { od = 1.4, kolor = cDY }) end
		end end
		if w.t > dlug(w) then Bo.wolny(w, .3) end
	end
	-- 4. recepta: trzy tabletki, zażyć w kolejności kropek. Dobrze: kotek zdrowy, a doktor nie ma co robić. Źle: skutki uboczne
	function S.s3recep(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 360 * dt) local D = q.d
		if Bo.raz(w, "a") then G.dzwiek("papier", 1, 1) if (q.rn or 0) < 3 then q.rn = (q.rn or 0) + 1 H.baner("TAKE 3 PILLS", "one dot, two dots, three dots", PAL.s3skora) end end
		if Bo.raz(w, "b", .5) then D.tab, D.nast = {}, 1 local a0 = los(0, 6.28) local kol = { 1, 2, 3 } g:Shuffle(kol) for i, k in kol do local a = a0 + i * 2.1 + los(-.3, .3) local X, Y = Bo.wArenie(w, w.x + dx + cos(a) * los(4.4, 6), w.y + dy + sin(a) * los(4.4, 6), 15.5) D.tab[k] = rzecz(w, "s3tab" .. k, X, Y, 12) G.dzwiek("g_pop", .7, 1 + i * .15) sypnij(X, Y, .6, 6, { PAP, PAL.s3skora }, 4) end end
		if not D.tab then return end
		local KON = fa == 3 and 5.6 or 6.6
		local kx, ky = w.x + dx, w.y + dy
		local function zle(tylko) for k, p in D.tab do if p.t < p.dl then p.t = p.dl Be.strefa(p.x, p.y, tylko == k and 3.2 or 2.6, .55, Bo.sila(w, 24, 30), w, function(x, y) G.dzwiek("wybuch", .8, 1.3) sypnij(x, y, 1.8, 16, { ({ PAL.s3cze, PAL.s3nie, PAL.s3zol })[k], PAP }, 7) end, cPI) end end D.kon = w.t H.napis("SIDE EFFECTS!", PAL.s3cze) end
		if D.kon then if w.t > D.kon + .9 then Bo.wolny(w, .3) end return end
		for k, p in D.tab do if p.t < p.dl and p.t > .3 and (p.x - kx) ^ 2 + (p.y - ky) ^ 2 < 1.25 ^ 2 then
			if k == D.nast then p.t = p.dl D.nast += 1 G.dzwiek("g_p4brzdek", 1, .9 + k * .2) sypnij(p.x, p.y, .7, 10, SER, 5) if D.nast < 4 then H.napis(({ "ONE", "TWO" })[k], ({ PAL.s3cze, PAL.s3nie })[k]) end
			elseif k > D.nast then G.dzwiek("nie", .9, .8) zle(k) return end
		end end
		if D.nast > 3 then H.baner("HEALTHY!", "he hates that", PAL.s3zii) G.dzwiek("exp", 1, 1) serca(w, kx, ky, 3) Bo.okno(w, 3.6, true) return end
		-- poganiając, rzuca słoiczkami
		if w.t > 1.6 and Bo.raz(w, "z" .. floor((w.t - 1.6) / 1.5)) then local X, Y = kx + G.zx(w, .5), ky + G.zy(w, .5) table.insert(poc, { typ = "s3ziol", x = w.x, y = w.y, z = 2.4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .8, kto = w }) Be.strefa(X, Y, 1.9, .8, Bo.sila(w, 17, 22), w, function(x, y) G.dzwiek("g_p4szklo", .6, 1.2) sypnij(x, y, 1.4, 10, DYM, 5) end, cDY) end
		if w.t > KON + .5 then zle() end
	end
	-- 5. od 66%: stado kruków leci kluczem przez arenę; ostatni zawsze się spóźnia
	function S.s3stado(w, dt, dx, dy, d, q, fa)
		if w.t < .6 then Bo.skok(w, 0, .5, w.dx, w.dy, 2.4) end obrot(w, G.cel(w, dx, dy), 300 * dt)
		if Bo.raz(w, "a") then G.dzwiek("g_kruk", 1.1, 1) if (q.un or 0) < 2 then q.un = (q.un or 0) + 1 H.baner("AN UNKINDNESS", "that's what a flock of ravens is called", PAL.s3dachj) end q.d.k = g:NextInteger(0, 7) end
		local n, KR = fa + 1, fa == 3 and 1.35 or 1.6
		local function lec(k, m, bok, tyl, v, typ, dmg, opoz) local a = k * 45 local x, y = G.kier(a) local px, py = -y, x local X, Y = m[1] - x * (21 + tyl) + px * bok, m[2] - y * (21 + tyl) + py * bok
			table.insert(poc, { typ = typ or "s3kr" .. k, x = X, y = Y, z = .9, vx = x * v, vy = y * v, t = -(opoz or 0), dl = 44 / v, dmg = dmg, r = .8, kto = w, przez = true, fr = function(p) return floor(p.t * 11 + bok) % 4 end }) end
		for i = 0, n - 1 do if Bo.raz(w, "f" .. i, .7 + i * KR) then
			q.d.k = (q.d.k + g:NextInteger(2, 6)) % 8 local k = q.d.k local m = { kot.x + G.zx(w, .7), kot.y + G.zy(w, .7) } local x, y = G.kier(k * 45) G.dzwiek("g_kruk", .9, 1.1 + i * .08) G.dzwiek("g_lopot", .8, 1)
			for j = -3, 3 do local bok, tyl = j * 2.5, abs(j) * 1.9 lec(k, m, bok, tyl, 14, nil, Bo.sila(w, 20, 25), .75) Be.pas(m[1] - x * (15 + tyl) - y * bok, m[2] - y * (15 + tyl) + x * bok, k * 45, 30, .28, .95, 0, w, nil, { kolor = cSZ }) end
			if i == n - 1 then lec(k, m, los(-1, 1), 6, 6.5, "s3krm", Bo.sila(w, 12, 15), 2.2) q.d.spo = w.t end
		end end
		if q.d.spo and w.t > q.d.spo + 2.6 then if Bo.raz(w, "sp") then H.napis("wait for me!", PAL.s3dachj) G.dzwiek("g_kruk", .6, 2) end end
		if w.t > .7 + n * KR + 1.9 then Bo.wolny(w, .4) end
	end
	-- 6. od 33%: łyżka syropu. Goni coraz szybciej; na arenie leży jabłko, a przed jabłkiem doktor ucieka
	function S.s3lyz(w, dt, dx, dy, d, q, fa)
		local D = q.d local kx, ky = w.x + dx, w.y + dy
		if Bo.raz(w, "a") then G.dzwiek("g_kruk", 1.2, .7) H.baner("SAY AAAH!", "find the apple", PAL.s3zii) local a = G.kat(dx, dy) + los(-50, 50) local x, y = G.kier(a) local X, Y = Bo.wArenie(w, w.x + dx + x * 11, w.y + dy + y * 11, 14.5) if (X - kx) ^ 2 + (Y - ky) ^ 2 < 36 then X, Y = Bo.wArenie(w, w.dx * 2 - kx, w.dy * 2 - ky, 13) end D.jab = rzecz(w, "s3jab", X, Y, 12) D.mt, D.ile = -1, 0 w.kro = 0 end
		if D.jab and not D.ma and (D.jab.x - kx) ^ 2 + (D.jab.y - ky) ^ 2 < 1.5 ^ 2 then D.ma = true G.dzwiek("exp", .9, 1.3) H.napis("AN APPLE A DAY...", PAL.s3cze) sypnij(kx, ky, .7, 10, { PAL.s3cze, PAL.s3ziej, PAP }, 5) end
		if D.ma then D.jab.x, D.jab.y, D.jab.z = kx, ky, 2.7 if d < 4.6 then D.jab.t = D.jab.dl Bo.stan(w, "s3boi") return end end
		if w.t < .6 then obrot(w, G.cel(w, dx, dy), 600 * dt) return end
		if D.mt >= 0 then
			D.mt += dt w.kro = D.mt < .42 and 1 or 2
			if D.mt < .1 then obrot(w, G.cel(w, dx, dy), 900 * dt) elseif Bo.raz(w, "m" .. D.ile) then Be.stozek(w.x, w.y, w.rot, 52, 4.3, .34, Bo.sila(w, 27, 33), w, function() G.dzwiek("g_patelnia", .9, .8) G.dzwiek("g_slina", .9, .8) local x, y = G.kier(w.rot) sypnij(w.x + x * 2.6, w.y + y * 2.6, 1.2, 14, SER, 7) end, { od = .5, kolor = cPI }) end
			if D.mt > 1.05 then D.mt = -1 D.ile += 1 w.kro = 0 end return
		end
		obrot(w, G.cel(w, dx, dy), 700 * dt) w.kro = 0
		if d < 3 and not D.ma then D.mt = 0 return end
		N.idz(w, dx, dy, min(8.2, 5 + w.t * .5), dt) w.faza += dt * 9
		if w.t > 8.5 or D.ile >= 5 then w.kro = 0 if D.jab then D.jab.t = D.jab.dl end Bo.okno(w, 1.6) end
	end
	function S.s3boi(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then H.baner("KEEPS THE DOCTOR AWAY!", nil, PAL.s3cze) G.dzwiek("g_kruk", 1.2, 1.5) G.wstrzas(4) sypnij(w.x, w.y, 1.6, 20, PIO, 8) end
		local l = max(.1, d) obrot(w, G.kat(dx, dy), 900 * dt) if w.t < .7 then G.rusz(w, -dx / l * 9 * dt, -dy / l * 9 * dt) w.z = sin(w.t / .7 * pi) * 1.2 end
		if w.t > .8 then w.z = 0 sypnij(w.x, w.y, 1.4, 14, PIO, 6) Bo.okno(w, 3.8, true) end
	end

	Bo = H.boss(N, B.RU, "s3dok", {
		S = S, za = "s3dziob", popis = { { "s3pijaw", "s3kwar", "s3recep" }, { "s3stado", "s3pijaw", "s3recep", "s3kwar" }, { "s3lyz", "s3stado", "s3kwar", "s3pijaw", "s3recep" } }, przest = "s3p2prz",
		v = 5.2, od = 2.4, do_ = 5, odp = { .8, .6, .45 },
		-- liczy złapane pijawki: najedzona oddaje serduszka; gdy żadna nie wróci do słoja, doktor jest oburzony
		stale = function(w, dt, dx, dy, d, q, fa)
			if not q.pij then return end local zyje = 0
			for _, v in q.pij do if v.hp > 0 then zyje += 1 elseif not v.lic then v.lic = true q.zab = (q.zab or 0) + 1 if (v.syt or 0) > 0 then serca(w, v.x, v.y, v.stan == "s3syta" and 2 or 1) end end end
			if zyje == 0 then local ok = (q.zab or 0) >= #q.pij and #q.pij > 0 q.pij = nil if ok and not w.pod and w.stan ~= "oglusz" and w.stan ~= "s3p2prz" and w.stan ~= "s3kwar" and w.stan ~= "s3lyz" then H.baner("SECOND OPINION!", "no leeches left", PAL.s3ziej) G.dzwiek("g_kruk", 1, 1.6) Bo.okno(w, 3, true) end end
		end,
		faza = function(w, fa, q) q.pij = nil for k = 0, 7 do local x, y = G.kier(k * 45) table.insert(poc, { typ = "s3kr" .. k, x = w.x + x, y = w.y + y, z = 1, vx = x * 9, vy = y * 9, t = 0, dl = 2.4, dmg = Bo.sila(w, 17, 21), r = .8, kto = w, przez = true, fr = function(p) return floor(p.t * 11) % 4 end }) end G.dzwiek("g_kruk", 1.3, .8) G.dzwiek("g_lopot", 1, .8) sypnij(w.x, w.y, 2.4, 40, PIO, 10) end,
	})
	B.Bo = Bo
end
function B.czysc() B.pad, B.lot, B.bok = nil, nil, nil end
local function kwar() local w = H.szukaj(G, "s3dok") if w and w.hp > 0 and w.stan == "s3kwar" and w.t > .75 and w.t < dlug(w) - .3 then return w end return nil end
-- własny kotek: sznury kwarantanny (tylko turlaniem) i serduszka do podniesienia
function B.krok(dt)
	if not G then return end
	local zyje = kot.hp > 0 and not kot.scena
	for i = #Be.poc, 1, -1 do local p = Be.poc[i] if p.typ == "s3serd" and not p.X0 and zyje and p.t > .25 and (kot.x - p.x) ^ 2 + (kot.y - p.y) ^ 2 < 2 then table.remove(Be.poc, i) kot.hp = min(kot.mhp, kot.hp + kot.mhp * .035) G.dzwiek("exp", .6, 1.4) N_.sypnij(p.x, p.y, .6, 8, SER, 5) end end
	local w = kwar() if not w or not zyje then B.bok = nil return end
	B.bok = B.bok or {}
	for i, a in LINY do
		local x, y = G.kier(a) local X, Y = kot.x - w.dx, kot.y - w.dy local wz, po = X * x + Y * y, -X * y + Y * x
		if wz < 1.6 or wz > 19 then B.bok[i] = nil
		elseif not B.bok[i] then B.bok[i] = po >= 0 and 1 or -1
		elseif kot.anim == "zryw" then if abs(po) > .5 then B.bok[i] = po > 0 and 1 or -1 end
		elseif po * B.bok[i] < .5 then local m = B.bok[i] * .5 - po kot.x, kot.y = kot.x - y * m, kot.y + x * m if (B.szn or 0) < G.czas() then B.szn = G.czas() + 2.5 G.dzwiek("g_sidla", .4, 1.6) H.napis("ROLL UNDER IT", PAL.s3zol) end end
	end
end
function B.podloga(ekran, O)
	if not G then return end local w = kwar() if not w then return end
	local cz, ci = O.c(PAL.s3zol), O.c(INK) local function wys(x, y) local X, Y = ekran(x, y) return X, Y - 9 end
	for _, a in LINY do local x, y = G.kier(a)
		H.odcinek(ekran, w.dx + x * 1.6, w.dy + y * 1.6, w.dx + x * 18, w.dy + y * 18, .16, .5, ci)
		for k = 0, 15 do H.odcinek(wys, w.dx + x * (1.6 + k * 1.03), w.dy + y * (1.6 + k * 1.03), w.dx + x * (2.63 + k * 1.03), w.dy + y * (2.63 + k * 1.03), .24, 1, k % 2 == 0 and cz or ci) end
	end
end
function B.duszki(dodaj, duszek, czas)
	if B.pad and not (B.padW and B.padW.kona) then B.pad = nil end -- po scenie śmierci ucieka z areny, więc nie może na niej zostać
	if B.pad then local p = B.pad dodaj(duszek(`s3goly{p[4]}/{p[3]}`, M.goly, p[4], p[3]), { x = p[1], y = p[2] }, 0) end
	if B.lot then local l = B.lot for i = 0, 8 do local a = i * .7 + l[3] * 3.4 local r = max(0, 13 - l[3] * 7.4 + i * .5) local x, y = l[1] + cos(a) * r, l[2] + sin(a) * r local k = floor((math.deg(a) + 90) / 45 + .5) % 8 dodaj(duszek("s3kl" .. k .. "/" .. floor(czas * 11 + i) % 4, M.POC["s3kr" .. (6 - k) % 8], floor(czas * 11 + i) % 4), { x = x, y = y }, 1 + r * .25) end end
	if not G then return end local w = kwar() if not w then return end
	for i, a in LINY do local x, y = G.kier(a) for k = 1, 5 do dodaj(duszek("s3slup" .. floor(czas * 4 + k) % 2, M.POC.s3slu, floor(czas * 4 + k) % 2), { x = w.dx + x * k * 3.5, y = w.dy + y * k * 3.5 }, 0) end end
end

-- ---------- scenki ----------
-- Kruki zlatują się w wir, wir zamienia się w płaszcz i kapelusz. Doktor zagląda w notes: „następny pacjent!”.
B.SCENKI.s3dok = { dl = 5, im = 3.5, f = function(w, t, N)
	local G_ = N.G w.fazaB, w.rot, w.stan = 1, 45, "scena" w.wol = nil w.x, w.y, w.z = w.dx, w.dy, 0 B.lot = nil
	if t < 1.75 then w.nic = true B.lot = { w.x, w.y, t } if N.raz("k" .. floor(t * 4)) then G_.dzwiek("g_kruk", .5, .9 + t * .3) G_.dzwiek("g_lopot", .5, 1.1) end
	elseif t < 2.4 then w.nic = nil w.an, w.fr = "ryczy", floor(t * 9) % 4 if N.raz("bum") then G_.dzwiek("wielkie", 1, 1) G_.dzwiek("g_kruk", 1.2, .7) G_.wstrzas(9) G_.krag(w.x, w.y, 7, .5) N.pyl(w.x, w.y, 2.6, 60, PIO, 10, 2) end
	elseif t < 3.5 then w.nic = nil w.an, w.fr = "pisze", floor(t * 7) % 4 if N.raz("n") then G_.dzwiek("papier", 1, 1) H.napis("NEXT PATIENT!", PAL.s3ziej) end
	else w.nic = nil N.ryk(w, "ryk", 1.4) w.stan, w.an, w.fr = "scena", t < 4.3 and "klania" or "stoi", t < 4.3 and 0 or floor(t * 5) % 4 if N.raz("d") then G_.dzwiek("g_dzwon", .8, 1.3) end end
end }
-- Bada sobie puls, kręci go w dziobie i kicha: pióra i płaszcz lecą we wszystkie strony. Zostaje różowy ptak w bokserkach w kropki.
B.SMIERC = { s3dok = { dl = 5, tempo = .35, cicho = true, f = function(w, t, N)
	local G_ = N.G w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45 B.pad, B.padW = nil, w if t > 4.8 and N.raz("znik") then N.pyl(w.x - 7, w.y + 1.4, 1, 20, PIO, 5, 1) end
	if t < .7 then w.an, w.fr = "oglusz", floor(t * 7) % 4
	elseif t < 1.7 then w.an, w.fr = "klania", 1 if N.raz("p") then G_.dzwiek("g_wdech", .8, 1.4) H.napis("ah...", PAP) end
	elseif t < 2.2 then w.an, w.fr = "klania", t < 1.95 and 2 or 1 if N.raz("a") then G_.dzwiek("g_wdech", 1, 1.2) H.napis("AAH...", PAP) end
	elseif t < 2.75 then w.an, w.fr = "klania", 2 if N.raz("b") then G_.dzwiek("g_wdech", 1.2, .9) H.napis("AAAAAH...", PAP) end
	else w.nic = true if N.raz("c") then H.baner("CHOO!", nil, PAL.s3ziej) G_.dzwiek("wybuch", 1, 1.4) G_.dzwiek("g_kruk", 1.2, 1.6) G_.wstrzas(9) N.pyl(w.x, w.y, 2.4, 80, PIO, 13, 3) end
		if N.raz("p" .. floor(t * 6)) then N.pyl(w.x, w.y, 5, 4, PIO, 2, 5) end
		if t < 3.9 then B.pad = { w.x, w.y, floor(t * 6) % 2, 45 } if t > 3.2 and N.raz("w") then G_.dzwiek("g_piskK", .8, .9) end else local e = (t - 3.9) * 9 B.pad = { w.x - e * .7071, w.y + e * .7071 * .2, 2 + floor(t * 12) % 4, 225 } if N.raz("u" .. floor(t * 8)) then G_.dzwiek("krok", .8, 1.6) end end end
end } }
-- klatki pocisków u gościa (H.rejestr w Sre1n)
local function wolno(p) return p.t * 5 end
B.FR = { s3tab = wolno, s3jab = wolno, s3obl = wolno, s3serd = wolno }
return B
