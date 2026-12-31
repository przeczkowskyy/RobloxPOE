--!native
--!optimize 2
-- PROFESSOR FIZZWICK: boss poziomu ALCHEMIST ROW. Wygląd jest w Sre3p1m.luau.
-- Zwykły atak: kolba, która odbija się od bruku trzy razy, za każdym razem chlapie szerzej i zostawia kałużę. Pomysł: KAŁUŻE SIĘ MIESZAJĄ. Czerwona z niebieską wybucha, niebieska z żółtą mrozi, żółta z czerwoną goni jak żywy ogień. Reakcję można podsunąć jemu samemu.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = require(script.Parent.Sre3p1m)
local B = { POC = M.POC, SCENKI = {}, RU = {}, ILE = M.ILE, WYG = M.WYG }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, KOL = PAL.papier, M.KOL
local g = Random.new()
local BRU = { PAL.s3kamj, PAL.s3brukj, PAL.s3len }
local KAL = 1.75 -- promień kałuży

B.T = { s3fiz = { n = "PROFESSOR FIZZWICK", boss = true, hp = 235000, bije = 2.6, exp = 520, zl = { 700, 940 }, r = 1.35, wys = 4.4, pas = 6.4, prog = 40, hoj = 6, od = 34, go = 60, re = 0, glos = { "g_szczur", 1, .8 }, odr = 0, panc = 34, zyw = 16, kol = { PAL.s3tynkj, PAL.s3alaj, PAL.s3mied, PAL.s3fio } } }
B.STANY = { "s3butl", "s3miesz", "s3rosnie", "s3maly", "s3domino", "s3kocio", "s3wywrot", "s3kokt", "s3p1prz" }
local KT = 1.15 -- co ile sekund tupie olbrzym
M.WYG.s3fiz.st = {
	s3butl = function(w) local e = w.t % 1.25 return "rzuca", e < .3 and 0 or e < .5 and 1 or 2 end,
	s3miesz = { "miesza", 4, tempo = 10 }, s3domino = function(w) return "stuka", w.t < 1 and 0 or 1 end,
	s3rosnie = function(w) if w.t < .5 then return "pije", 0 elseif w.t < .95 then return "pije", 1 end local e = (w.t - 1.2) % KT if w.t < 1.2 then return "w_tupie", 2 end return "w_tupie", e < .3 and 2 or e < .8 and 0 or 1 end,
	s3maly = { "m_ucieka", 8, tempo = 18 }, s3kocio = { "kociol", 4, tempo = 9 }, s3wywrot = { "przew", 2, tempo = 6 },
	s3kokt = function(w) local b = floor((w.faza or 0) + .5) return "koktajl", b > 0 and b < 4 and b - 1 or floor(w.t * 6) % 3 end,
	s3p1prz = { "ryczy", 4, tempo = 9 }, ryczy = { "ryczy", 4, tempo = 9 }, oglusz = { "oglusz", 4, tempo = 6 },
}
local G, kot, Be
function B.start(N)
	G, kot, Be = N.G, N.kot, N.Be
	local poc, obrot, los, sypnij = N.poc, N.obrot, N.los, N.sypnij
	local u32 = function(k) return R.u32(R.hx(k)) end
	local cK = {} for i = 1, 6 do cK[i] = u32(KOL[i]) end
	local S, Bo = {}, nil
	-- ---------- kałuże ----------
	local function kaluze(w) local l = {} for _, p in poc do if p.kal and p.kto == w and p.t < p.dl then table.insert(l, p) end end return l end
	local function kaluza(w, x, y, k)
		if (x - w.dx) ^ 2 + (y - w.dy) ^ 2 > 19 ^ 2 then return end
		local l = kaluze(w) if #l > 8 then l[1].t = l[1].dl end
		for _, p in l do if p.kal == k and (p.x - x) ^ 2 + (p.y - y) ^ 2 < 1.4 then p.t = 0 return end end -- ta sama barwa: tylko się odświeża
		table.insert(poc, { typ = "s3pl" .. k, kal = k, x = x, y = y, z = 0, t = 0, dl = 9, dmg = 0, r = .01, stoi = true, kto = w, fr = function(p) return floor(p.t * 5 + k) % 4 end })
	end
	local function plusk(w, X, Y, ro, dl, k, a, b, zost) Be.strefa(X, Y, ro, dl, Bo.sila(w, a, b), w, function(x, y) G.dzwiek("g_p4szklo", .6, 1.1) G.dzwiek("g_plusk", .5, 1.2) sypnij(x, y, ro * .7, 12, { KOL[k], KOL[k], PAP }, 6) if zost then kaluza(w, x, y, k) end end, cK[k]) end
	local function kolba(w, x0, y0, X, Y, dl, k, opoz) table.insert(poc, { typ = "s3ko" .. k, x = x0, y = y0, z = 2.4, X0 = x0, Y0 = y0, X = X, Y = Y, t = -(opoz or 0), dl = dl, kto = w }) end
	-- dostał własną reakcją
	local function sam(w, q, co) if w.stan == "s3rosnie" or w.stan == "s3p1prz" or w.stan == "oglusz" or w.pod or w.stan == "s3kocio" then return end H.baner(co, "tested on himself", KOL[6]) G.wstrzas(8) G.dzwiek("wybuch", 1, .9) sypnij(w.x, w.y, 2, 30, { PAL.s3zelj, KOL[4], KOL[6], PAP }, 9) Bo.okno(w, 3.6, true) end
	local function reakcja(w, q, a, b)
		local X, Y = (a.x + b.x) / 2, (a.y + b.y) / 2 a.t, b.t = a.dl, b.dl
		local s = (a.kal == 1 or b.kal == 1) and ((a.kal == 2 or b.kal == 2) and 1 or 3) or 2 q.re = (q.re or 0) + 1
		if (q.pod or 0) < 3 then q.pod = (q.pod or 0) + 1 H.napis(({ "RED + BLUE = BOOM", "BLUE + YELLOW = BRRR", "YELLOW + RED = RUN" })[s], KOL[s + 3]) end
		table.insert(poc, { typ = "s3re" .. s, x = X, y = Y, z = .2, t = 0, dl = .95, dmg = 0, r = .01, stoi = true, kto = w, fr = function(p) return floor(p.t * 10) % 4 end }) G.dzwiek("g_babelki", 1, 1.3)
		if s == 1 then Be.strefa(X, Y, 4, .95, Bo.sila(w, 27, 33), w, function(x, y) G.dzwiek("wybuch", 1, .9) G.wstrzas(6) G.krag(x, y, 5, .4) sypnij(x, y, 2.6, 26, { KOL[4], PAP, KOL[1], KOL[2] }, 10) if (w.x - x) ^ 2 + (w.y - y) ^ 2 < 5.2 ^ 2 then sam(w, q, "BAD CHEMISTRY!") end end, cK[4])
		elseif s == 2 then Be.strefa(X, Y, 4.3, .95, Bo.sila(w, 21, 26), w, function(x, y) G.dzwiek("lod", 1, 1) G.krag(x, y, 5, .5) sypnij(x, y, 2.8, 24, { KOL[5], PAP, PAL.s3alaj }, 7) if (w.x - x) ^ 2 + (w.y - y) ^ 2 < 5.4 ^ 2 then sam(w, q, "CHILL OUT, PROF!") end end, cK[5], "mroz")
		else
			Be.strefa(X, Y, 2.2, .95, Bo.sila(w, 20, 25), w, function(x, y) G.dzwiek("ogien", 1, 1.2) sypnij(x, y, 1.4, 14, { KOL[6], KOL[3], KOL[1] }, 7)
				local a_ = math.atan2(kot.y - y, kot.x - x) table.insert(poc, { typ = "s3ogi", ogi = true, x = x, y = y, z = .4, vx = cos(a_) * 5, vy = sin(a_) * 5, t = 0, dl = 5, dmg = Bo.sila(w, 23, 29), kto = w, r = .85, goni = 5.4, ef = "ogien", fr = function(p) return floor(p.t * 9) % 4 end })
			end, cK[6])
		end
	end
	local function barwa(q) local k repeat k = g:NextInteger(1, 3) until k ~= q.ob q.ob = k return k end

	-- 1. zwykły atak: kolba odbija się trzy razy po linii przez kotka: przed nim, w nim i za nim, coraz szerzej
	function S.s3butl(w, dt, dx, dy, d, q, fa)
		local n = fa == 3 and 2 or 1 local i = floor(w.t / 1.25) local e = w.t - i * 1.25
		if i >= n then if w.t > n * 1.25 + .45 then Bo.wolny(w) end return end
		if e < .24 then obrot(w, G.cel(w, dx, dy), 700 * dt) end
		if e >= .28 and Bo.raz(w, "r" .. i) then
			local X, Y = kot.x + G.zx(w, .55), kot.y + G.zy(w, .55) local x, y = X - w.x, Y - w.y local l0 = max(.1, sqrt(x * x + y * y)) local l = max(3, l0) x, y = x / l0, y / l0
			local k = barwa(q) local px, py, to = w.x, w.y, 0 G.dzwiek("rzut", .9, 1)
			local lp = { l * .52, l, l + 4.2 } if fa > 1 then lp[4] = l + 8.2 end
			for j, m in lp do local X1, Y1 = w.x + x * m, w.y + y * m kolba(w, px, py, X1, Y1, .4, k, to) to += .4 plusk(w, X1, Y1, 1.2 + j * .38, to, k, 19 + j, 25 + j, j == 2 or j == #lp) px, py = X1, Y1 end
		end
	end
	-- 2. pomysł: lekcja chemii. Rzuca parami różnych barw tuż obok siebie, kałuże mieszają się same; gdy kotek podejdzie do profesora, wybuchnie jemu
	function S.s3miesz(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 420 * dt)
		if Bo.raz(w, "s") then G.dzwiek("g_babelki", .9, 1.2) if (q.sn or 0) < 2 then q.sn = (q.sn or 0) + 1 H.baner("CHEMISTRY LESSON", "mixed puddles react", KOL[4]) end end
		local n, KR = fa + 1, fa == 3 and 1.05 or 1.3
		for i = 0, n - 1 do if Bo.raz(w, "p" .. i, .6 + i * KR) then
			local a = los(0, 6.28) local X, Y = kot.x + G.zx(w, .5), kot.y + G.zy(w, .5) local k1 = barwa(q) local k2 = barwa(q) G.dzwiek("rzut", .8, 1.2)
			kolba(w, w.x, w.y, X, Y, .62, k1) plusk(w, X, Y, 1.8, .62, k1, 18, 23, true) local X2, Y2 = X + cos(a) * 2.7, Y + sin(a) * 2.7 kolba(w, w.x, w.y, X2, Y2, .62, k2, .4) plusk(w, X2, Y2, 1.8, 1.02, k2, 18, 23, true)
		end end
		if d > 7 and w.t > .5 then N.idz(w, dx, dy, 3, dt) end
		if w.t > .6 + n * KR + .9 then Bo.wolny(w, .3) end
	end
	-- 3. wypija miksturę: rośnie i skacze kotkowi na głowę, a potem maleje i ucieka. Małego szczura można złapać
	function S.s3rosnie(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then G.dzwiek("mikstura", 1, .7) if (q.rn or 0) < 2 then q.rn = (q.rn or 0) + 1 H.napis("DRINK ME", KOL[4]) end end
		if Bo.raz(w, "b", .95) then G.dzwiek("wielkie", 1, 1.3) G.dzwiek("g_pop", 1, .6) G.wstrzas(5) sypnij(w.x, w.y, 2.4, 26, { PAL.s3len, PAP, KOL[4] }, 9) G.krag(w.x, w.y, 5, .4) end
		local n = fa + 1 local i = floor((w.t - 1.2) / KT) local e = w.t - 1.2 - i * KT
		if w.t > 1.2 and i < n then
			if Bo.raz(w, "c" .. i) then q.d.x0, q.d.y0 = w.x, w.y q.d.X, q.d.Y = Bo.wArenie(w, kot.x + G.zx(w, .55), kot.y + G.zy(w, .55), 16) obrot(w, G.kat(q.d.X - w.x, q.d.Y - w.y), 720)
				Be.strefa(q.d.X, q.d.Y, 3.9, .8, Bo.sila(w, 28, 34), w, function(x, y) G.wstrzas(8) G.dzwiek("wielkie", 1, .7) sypnij(x, y, 3, 24, BRU, 9) if fa > 1 then Be.fala(x, y, 4, 13, 10, Bo.sila(w, 20, 25), w, { kolor = cK[6] }) end end) end
			if e > .28 and e < .8 then local u = (e - .28) / .52 w.x, w.y = q.d.x0 + (q.d.X - q.d.x0) * u, q.d.y0 + (q.d.Y - q.d.y0) * u w.z = sin(u * pi) * 5 elseif e >= .8 then w.x, w.y, w.z = q.d.X, q.d.Y, 0 end
		end
		if w.t > 1.2 + n * KT + .1 then G.dzwiek("g_pop", 1, 1.5) sypnij(w.x, w.y, 1.6, 20, { PAL.s3len, PAP, KOL[4] }, 7) w.z = 0 Bo.stan(w, "s3maly") end
	end
	function S.s3maly(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then q.hp0 = w.hp q.ma = los(0, 6.28) H.napis("CATCH HIM!", KOL[5]) end
		-- biega zygzakiem po arenie, z dala od kotka, i gubi kolby
		local X, Y = w.dx + cos(q.ma) * 9, w.dy + sin(q.ma) * 9 if (X - w.x) ^ 2 + (Y - w.y) ^ 2 < 4 then q.ma += los(1.6, 3) end
		local x, y = X - w.x - dx * (d < 4 and .9 or 0), Y - w.y - dy * (d < 4 and .9 or 0) local l = max(.1, sqrt(x * x + y * y)) x, y = x / l, y / l local b = sin(w.t * 9) * .5 G.rusz(w, (x - y * b) * 7.4 * dt, (y + x * b) * 7.4 * dt) w.rot = G.kat(x - y * b, y + x * b)
		if Bo.raz(w, "k" .. floor(w.t / .85)) and w.t > .5 then kaluza(w, w.x, w.y, barwa(q)) G.dzwiek("pisk", .5, 1.6) end
		if w.hp < q.hp0 - w.mhp * .012 then H.baner("OH, RATS!", "small mistake", KOL[5]) G.dzwiek("g_piskK", 1, 1.5) sypnij(w.x, w.y, 1, 16, { PAP, KOL[5] }, 6) Bo.okno(w, 3.2, true) return end
		if w.t > 3.6 then G.dzwiek("g_pop", 1, .9) sypnij(w.x, w.y, 1.6, 16, { PAL.s3len, PAP }, 6) Bo.wolny(w, .4) end
	end
	-- 4. domino z probówek: ustawia je krętą ścieżką przez całą arenę i popycha pierwszą. Przewracają się jedna po drugiej i chlapią na swoją stronę
	function S.s3domino(w, dt, dx, dy, d, q, fa)
		local n, KR = fa == 1 and 11 or 13, fa == 3 and .15 or .18 local rz = fa > 1 and 2 or 1
		if Bo.raz(w, "a", .15) then
			G.dzwiek("g_p4klik", .9, 1.3) if (q.dn or 0) < 2 then q.dn = (q.dn or 0) + 1 H.napis("TEST TUBE DOMINO", KOL[3]) end q.d.l = {}
			for j = 1, rz do local a = G.kat(dx, dy) + (j == 2 and 70 or 0) local x, y = G.kier(a) local bx, by = kot.x + G.zx(w, .6), kot.y + G.zy(w, .6) local s = g:NextNumber() < .5 and 1 or -1
				for i = 0, n - 1 do local m = (i - (n - 1) / 2) * 2.5 local b = sin(i * .8) * 2.6 * s local X, Y = bx + x * m - y * b, by + y * m + x * b
					if (X - w.dx) ^ 2 + (Y - w.dy) ^ 2 < 19 ^ 2 then local T = 1.05 + i * KR + (j - 1) * .5 local k = (i + j) % 3 + 1 local bok = cos(i * .8) * s > 0 and 1 or -1
						table.insert(q.d.l, { X, Y, T, k, X - y * 1.5 * bok, Y + x * 1.5 * bok }) table.insert(poc, { typ = "s3pr" .. k, x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .4, kto = w }) end end end
		end
		if q.d.l then for i, l in q.d.l do
			if Bo.raz(w, "s" .. i, .55) then table.insert(poc, { typ = "s3pr" .. l[4], x = l[1], y = l[2], z = 0, t = 0, dl = l[3] - .55, dmg = 0, r = .01, stoi = true, kto = w, fr = function() return 0 end }) Be.strefa(l[5], l[6], 1.75, l[3] - .55 + .16, Bo.sila(w, 22, 28), w, function(x, y) G.dzwiek("g_p4szklo", .5, 1.2 + (i % 5) * .08) sypnij(x, y, 1.2, 9, { KOL[l[4]], PAP }, 5) if i % 4 == 0 then kaluza(w, x, y, l[4]) end end, cK[l[4]]) end
			if w.t > l[3] and Bo.raz(w, "f" .. i) then table.insert(poc, { typ = "s3pd" .. l[4], x = l[1], y = l[2], z = 0, t = 0, dl = .5, dmg = 0, r = .01, stoi = true, kto = w, fr = function(p) return min(2, floor(p.t / .08)) end }) G.dzwiek("drewno", .4, 1.6) end
		end end
		if w.t > 1.05 + n * KR + .9 then Bo.wolny(w, .4) end
	end
	-- 5. od 66%: wskakuje do kotła i kica w nim za kotkiem. Każdy skok chlapie na cztery strony, a po ostatnim kocioł się przewraca
	local KS = .92
	function S.s3kocio(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then G.dzwiek("g_plusk", 1.2, .6) sypnij(w.x, w.y, 2, 20, { KOL[5], PAL.s3ziej, PAP }, 8) if (q.kn or 0) < 2 then q.kn = (q.kn or 0) + 1 H.napis("SOUP'S ON!", KOL[5]) end end
		local n = fa + 2 local i = floor((w.t - .6) / KS) local e = w.t - .6 - i * KS
		if w.t > .6 and i < n then
			if Bo.raz(w, "c" .. i) then q.d.x0, q.d.y0 = w.x, w.y q.d.X, q.d.Y = Bo.wArenie(w, kot.x + G.zx(w, .5), kot.y + G.zy(w, .5), 16) local X, Y = q.d.X, q.d.Y
				Be.strefa(X, Y, 3.1, .66, Bo.sila(w, 24, 30), w, function(x, y) G.wstrzas(6) G.dzwiek("g_gong", .8, .6) G.dzwiek("g_plusk", 1, .8) sypnij(x, y, 2.2, 18, { KOL[5], PAL.s3zelj, PAP }, 8) end, cK[5])
				local a = i % 2 * .785 for j = 0, 3 do local X1, Y1 = X + cos(a + j * 1.571) * 5.4, Y + sin(a + j * 1.571) * 5.4 local k = (i + j) % 3 + 1 kolba(w, X, Y, X1, Y1, .5, k, .66) plusk(w, X1, Y1, 1.7, 1.16, k, 18, 23, j % 2 == 0) end end
			if e > .16 and e < .66 then local u = (e - .16) / .5 w.x, w.y = q.d.x0 + (q.d.X - q.d.x0) * u, q.d.y0 + (q.d.Y - q.d.y0) * u w.z = sin(u * pi) * 3.6 elseif e >= .66 then w.x, w.y, w.z = q.d.X, q.d.Y, 0 end
		end
		if w.t > .6 + n * KS + .1 then w.z = 0 G.dzwiek("g_gong", 1, .5) G.dzwiek("g_plusk", 1.2, .5) Be.kaluza(w.x + 2, w.y - 2, 2.2, 2.4, { ef = "lep", kolor = cK[5] }) H.napis("OOPS.", KOL[5]) Bo.stan(w, "s3wywrot") end
	end
	function S.s3wywrot(w, dt, dx, dy, d, q, fa) if w.t > 2.4 then G.dzwiek("g_pop", 1, .8) Bo.wolny(w, .4) end end
	-- 6. od 33%: pije wszystko naraz i świeci tym, co zaraz zrobi: fiolet wybucha dookoła, zieleń puszcza mroźne koło, złoto rzuca goniące ognie. Na koniec go odcina
	function S.s3kokt(w, dt, dx, dy, d, q, fa)
		if w.t < .5 then Bo.skok(w, 0, .5, w.dx, w.dy, 3) end w.rot = 45
		if Bo.raz(w, "a") then G.dzwiek("mikstura", 1, .6) H.baner("ONE OF EACH!", "watch his glow", KOL[6]) q.d.k = { 1, 2, 3, 1, 2, 3 } g:Shuffle(q.d.k) q.d.b = 4 end w.faza = q.d.b or 4
		local KR, n = 1.15, 6
		for i = 1, n do local k = q.d.k and q.d.k[i] if k and Bo.raz(w, "k" .. i, .8 + (i - 1) * KR) then q.d.b = k G.dzwiek("g_babelki", 1, .8 + k * .3)
			if k == 1 then Be.strefa(w.x, w.y, 7.6, 1.1, Bo.sila(w, 26, 32), w, function(x, y) G.dzwiek("wybuch", 1.1, .8) G.wstrzas(8) G.krag(x, y, 9, .5) sypnij(x, y, 6, 50, { KOL[4], PAP, KOL[1], KOL[2] }, 11) end, cK[4])
			elseif k == 2 then for j = 0, 1 do Be.fala(w.x, w.y, -4 - j * 5, 19, 11, Bo.sila(w, 21, 26), w, { kolor = cK[5], ef = "mroz" }) end G.dzwiek("lod", .8, 1.2)
			else for j = 0, 2 do local a = los(0, 6.28) + j * 2.1 table.insert(poc, { typ = "s3ogi", ogi = true, x = w.x + cos(a) * 2.4, y = w.y + sin(a) * 2.4, z = .4, vx = cos(a) * 7, vy = sin(a) * 7, t = 0, dl = 3.6, dmg = Bo.sila(w, 21, 26), kto = w, r = .85, goni = 5, ef = "ogien", fr = function(p) return floor(p.t * 9) % 4 end }) end G.dzwiek("ogien", 1, 1) end
		end end
		if w.t > .8 + n * KR + .3 then H.napis("I FEEL SICK...", KOL[5]) Bo.okno(w, 2.8) end
	end

	Bo = H.boss(N, B.RU, "s3fiz", {
		S = S, za = "s3butl", popis = { { "s3miesz", "s3rosnie", "s3domino" }, { "s3kocio", "s3miesz", "s3rosnie", "s3domino" }, { "s3kokt", "s3miesz", "s3kocio", "s3rosnie", "s3domino" } }, przest = "s3p1prz",
		v = 5, od = 3.4, do_ = 7, odp = { .75, .6, .45 },
		-- co chwila sprawdza, czy kałuże się stykają i czy ogień dopadł profesora
		stale = function(w, dt, dx, dy, d, q, fa)
			local l = kaluze(w) for i, a in l do for j = i + 1, #l do local b = l[j] if a.t < a.dl and b.t < b.dl and a.t > .12 and b.t > .12 and a.kal ~= b.kal and (a.x - b.x) ^ 2 + (a.y - b.y) ^ 2 < (KAL * 2 - .2) ^ 2 then reakcja(w, q, a, b) return end end end
			for _, p in poc do if p.ogi and p.t > 1.1 and p.t < p.dl and w.stan ~= "s3kokt" and (p.x - w.x) ^ 2 + (p.y - w.y) ^ 2 < 2.1 ^ 2 then p.t = p.dl sam(w, q, "HOT TAIL!") return end end
		end,
		faza = function(w, fa, q) for i = 0, 7 do local a = i * .785 local k = i % 3 + 1 local X, Y = w.x + cos(a) * 6.5, w.y + sin(a) * 6.5 kolba(w, w.x, w.y, X, Y, .7, k) plusk(w, X, Y, 1.8, .7, k, 18, 23, i % 4 == 0) end G.dzwiek("g_smiechM", 1.2, 1.4) end,
	})
	B.Bo = Bo
end
function B.czysc() B.pad = nil end
function B.krok() end
function B.podloga(ekran, O)
	if not Be then return end
	for _, p in Be.poc do local r = p.typ:sub(1, 4) if r == "s3pl" then
		local k = tonumber(p.typ:sub(5)) local X, Y = ekran(p.x, p.y) local c, cp = O.c(KOL[k]), O.c(PAP) local zan = p.dl and p.dl - p.t < 1 and max(.3, p.dl - p.t) or 1 local ro = KAL * min(1, .4 + p.t * 3) * zan
		O.krag(X, Y, ro, 1, c) O.krag(X, Y, ro * .72, 1, c) O.krag(X, Y, ro * .45, 1, c) local X2, Y2 = ekran(p.x + ro * .8, p.y - ro * .5) O.krag(X2, Y2, ro * .4, 1, c) local X3, Y3 = ekran(p.x - ro * .7, p.y + ro * .7) O.krag(X3, Y3, ro * .3, 1, c) O.krag(X, Y, ro * (.3 + p.t * .7 % .7), 0, cp)
	end end
end
function B.duszki(dodaj, duszek, czas) if B.pad then local p = B.pad dodaj(duszek("s3gogle", M.POC.s3kieszen, 0), { x = p[1], y = p[2] }, p[3] or 0) end end

-- ---------- scenki ----------
-- Najpierw wybuch. Z fioletowego dymu wychodzi czarny od sadzy profesor, kaszle, przeciera gogle i jest zachwycony.
B.SCENKI.s3fiz = { dl = 5, im = 3.4, f = function(w, t, N)
	local G_ = N.G w.fazaB, w.rot, w.stan = 1, 45, "scena" w.wol = nil w.x, w.y, w.z = w.dx, w.dy, 0
	if t < .9 then w.an, w.fr = "miesza", floor(t * 12) % 4 if N.raz("b" .. floor(t * 6)) then G_.dzwiek("g_babelki", .8, 1 + t) N.pyl(w.x, w.y, 1, 4, { KOL[1], KOL[2], KOL[4] }, 4, 4) end
	elseif t < 2.3 then w.an, w.fr = "kaszle", t < 1.2 and 1 or floor(t * 5) % 2 if N.raz("bum") then G_.dzwiek("wybuch", 1.3, .8) G_.wstrzas(12) G_.krag(w.x, w.y, 8, .6) N.pyl(w.x, w.y, 3, 70, { KOL[4], PAL.s3zelj, PAL.s3len, PAP }, 11, 2) end if N.raz("k" .. floor(t * 2.6)) then G_.dzwiek("g_wdech", .6, 1.8) N.pyl(w.x, w.y, .8, 6, { PAL.s3zelj, PAL.s3zel }, 3, 4) end
	elseif t < 3.5 then w.an, w.fr = t < 2.8 and "kaszle" or "stoi", t < 2.8 and 2 or floor(t * 5) % 4 if N.raz("prz") then G_.dzwiek("szmata", .8, 1.2) N.pyl(w.x, w.y, 1.4, 24, { PAL.s3zel, PAL.s3zelj }, 5, 4) end
	else N.ryk(w, "ryk", 1.3) w.stan, w.an, w.fr = "scena", "ryczy", floor(t * 9) % 4 if N.raz("r2") then G_.dzwiek("g_smiechM", 1.2, 1.4) N.pyl(w.x, w.y, 2.4, 34, { KOL[1], KOL[2], KOL[3], KOL[4], KOL[5] }, 9, 2) end end
end }
-- Dumnie wypija ostatnią kolbę. Nic. Wzrusza ramionami. Maleje, maleje i znika: zostają same gogle.
B.SMIERC = { s3fiz = { dl = 5, tempo = .35, cicho = true, f = function(w, t, N)
	local G_ = N.G w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45 B.pad = nil
	if t < .8 then w.an, w.fr = "oglusz", floor(t * 7) % 4
	elseif t < 1.7 then w.an, w.fr = "pije", 0 if N.raz("p") then G_.dzwiek("mikstura", 1, .8) H.napis("FOR SCIENCE!", KOL[4]) end
	elseif t < 2.5 then w.an, w.fr = "stoi", floor(t * 3) % 4
	elseif t < 3 then w.an, w.fr = "w_tupie", 2 if N.raz("w") then G_.dzwiek("wielkie", 1, 1.4) G_.wstrzas(4) N.pyl(w.x, w.y, 2, 20, { PAL.s3len, PAP }, 7, 2) end
	elseif t < 3.3 then w.an, w.fr = "ryczy", floor(t * 9) % 4 if N.raz("n") then G_.dzwiek("g_pop", 1, 1) N.pyl(w.x, w.y, 1.6, 14, { PAL.s3len, PAP }, 6, 2) end
	elseif t < 3.9 then w.an, w.fr = "m_ucieka", floor(t * 18) % 8 w.rot = floor(t * 8) % 4 * 90 + 45 if N.raz("m") then G_.dzwiek("g_pop", 1, 1.6) G_.dzwiek("g_piskK", .8, 1.8) N.pyl(w.x, w.y, .8, 10, { PAL.s3len, PAP }, 5, 1) end
	else w.nic = true B.pad = { w.x, w.y, max(0, .8 - (t - 3.9) * 4) } if N.raz("z") then G_.dzwiek("g_pop", 1, 2.2) N.pyl(w.x, w.y, .3, 6, { KOL[4], PAP }, 4, 1) end if N.raz("b") and t > 4.1 then G_.dzwiek("g_p4szklo", .8, 1.4) end end
end } }
-- klatki pocisków u gościa (H.rejestr w Sre1n)
B.FR = { s3pl = function(p) return p.t * 5 end, s3pr = function(p) return p.stoi and 0 or p.t * 8 end, s3pd = function(p) return min(2, p.t / .08) end }
return B
