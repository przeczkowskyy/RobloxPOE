--!native
--!optimize 2
-- BASIL THE BASILISK: boss poziomu STONEFEATHER GULCH. Pół kogut, pół wąż, a okulary nosi z grzeczności. Wygląd jest w Sre4p2m.luau.
-- Zwykły atak: dziobie przed siebie, a zaraz potem ogon wali w to samo miejsce od tyłu, zza pleców kotka. Uciekać w bok, nie w tył.
-- Pomysł: NIE PATRZ MU W OCZY. Gdy zdejmie okulary, kotek zwrócony do niego twarzą kamienieje. Trzeba się odwrócić, zejść ze stożka albo stanąć za wypolerowaną tarczą: wtedy Basil zobaczy sam siebie i to on zamienia się w posąg.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local H = require(script.Parent.Sre4n)
local M = require(script.Parent.Sre4p2m)
local B = { POC = M.POC, SCENKI = {}, SMIERC = {}, RU = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZL, OKO = PAL.papier, PAL.s4zlo, PAL.s4oko
local GLA, PIO, ZIE = { PAL.s4gla, PAL.s4glaj, PAL.s4glac }, { PAL.s4szy, PAL.s4szyc, PAL.s4gla }, { PAL.s4trawc, PAL.s4ziec, PAL.s4gla }

B.T = {
	s4basil = { n = "BASIL THE BASILISK", boss = true, hp = 268000, bije = 2.7, exp = 520, zl = { 740, 980 }, r = 1.9, wys = 5.6, pas = 8, prog = 40, hoj = 6, od = 36, go = 60, re = 0, glos = { "g_kruk", 1, .6 }, odr = 0, zyw = 15, kol = { PAL.s4baz, PAL.s4szy, PAL.srher, PAP } },
	s4golab = { n = "STATUE CRITIC", hp = 128, exp = 96, zl = { 25, 40 }, r = .75, wys = 2.4, pas = 3.2, prog = 8, hoj = 2, od = 23, go = 40, re = .3, glos = { "g_sowa", .7, 1.5 }, odr = .7, zyw = 10, kol = { PAL.s4szr, PAL.srzelj, PAL.srher, PAP } },
}
B.STANY = { "s4dziob", "s4wzrok", "s4piora", "s4pianie", "s4waz", "s4slad", "s4przest", "s4nadyma", "s4leci", "s4laduje", "s4dziobie" }
local CYK = 1.75
M.WYG.s4basil.st = {
	s4dziob = function(w) local t = w.t % CYK return "dziob", t < .46 and 0 or t < .74 and 1 or t < 1 and 2 or t < 1.36 and 3 or 4 end,
	s4wzrok = function(w, czas) if w.t < .5 then return "okulary", w.t < .3 and 0 or 1 end return "wzrok", floor(czas * 9) % 4 end,
	s4piora = { "piora", 4, tempo = 11 }, s4pianie = function(w, czas) return "pieje", w.t < .5 and 0 or 1 + floor(czas * 10) % 2 end,
	s4waz = function(w) local t = w.t % 1.02 return "waz", t < .3 and 0 or t < .54 and 1 or t < .8 and 2 or 3 end,
	s4slad = function(w, czas) if w.t < .4 then return "okulary", w.t < .22 and 0 or 1 end return "dol", floor(czas * 7) % 2 end,
	oglusz = function(w, czas) if w.t < .4 then return "zdziw", 0 end return "kamien", w.t > (w.ile or 3) - .9 and 1 or 0 end,
	s4przest = { "pieje", 3, tempo = 9 }, ryczy = { "pieje", 3, tempo = 9 },
}

function B.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, los, sypnij = N.obrot, N.gonKota, N.los, N.sypnij
	local cOK, cPA, cGL, cJA = O.c(OKO), O.c(PAP), O.c(PAL.s4glaj), O.c(PAL.s4baz)
	local S, Bo = {}, nil
	local ZAS, POL = 17, 27 -- jak daleko sięga wzrok i połowa stożka
	local function piora(w) local l = {} for _, p in poc do if p.typ == "s4pioroS" and p.kto == w and not p.dzw then table.insert(l, p) end end return l end
	local function wbij(w, X, Y) if #piora(w) > 15 then return end G.dzwiek("wbita", .4, .8) sypnij(X, Y, .5, 4, GLA, 4) table.insert(poc, { typ = "s4pioroS", x = X, y = Y, z = 0, t = 0, dl = 26, stoi = true, kto = w, fr = function(p) return p.t < .12 and 3 or p.dzw and 1 + floor(p.t * 16) % 2 or 0 end }) end
	-- trzy tarcze na stojakach; wracają z każdą fazą
	local function lustra(w, q)
		for i = #poc, 1, -1 do if poc[i].kto == w and poc[i].lus then table.remove(poc, i) end end q.lus = {}
		for i = 0, 2 do
			local a = i * 2.094 + .52 local X, Y = w.dx + cos(a) * 10.4, w.dy + sin(a) * 10.4 local faz = i * 1.3
			local p = { typ = "s4lus" .. H.k8(G.kat(w.dx - X, w.dy - Y)), x = X, y = Y, z = 0, t = 0, dl = 900, stoi = true, kto = w, lus = true } p.fr = function(z) return z.pek and (z.t < z.pek and 2 or 3) or (z.t + faz) % 2.6 < .22 and 1 or 0 end
			table.insert(poc, p) table.insert(q.lus, p) sypnij(X, Y, .8, 6, GLA, 5)
		end
	end

	-- 1. zwykły atak: dziób, a po nim ogon w to samo miejsce, tylko z drugiej strony
	function S.s4dziob(w, dt, dx, dy, d, q, fa)
		local n = fa == 1 and 1 or 2 local i = floor(w.t / CYK) local t = w.t - i * CYK
		if i >= n then Bo.wolny(w) return end
		if t < .28 then obrot(w, G.cel(w, dx, dy), 520 * dt) return end
		local x, y = G.kier(w.rot)
		if Bo.raz(w, "d" .. i) then Be.strefa(w.x + x * 3.7, w.y + y * 3.7, 2.2, .36, Bo.sila(w, 24, 29), w, function(X, Y) G.dzwiek("drewno", .9, 1.5) G.dzwiek("g_kamien", .6, 1.5) G.wstrzas(3) sypnij(X, Y, 1.2, 10, ZIE, 6) end) end
		if t > .72 and Bo.raz(w, "o" .. i) then G.dzwiek("g_syk", .8, 1.2)
			Be.pas(w.x + x * 9, w.y + y * 9, w.rot + 180, 6.6, 1.3, .4, Bo.sila(w, 28, 34), w, function() G.wstrzas(6) G.dzwiek("uderzenie", 1, .9) for k = 0, 3 do sypnij(w.x + x * (4 + k * 1.6), w.y + y * (4 + k * 1.6), .9, 6, ZIE, 7) end end)
			if fa == 3 then for k = -1, 1, 2 do local a, b = G.kier(w.rot + k * 40) Be.strefa(w.x + a * 7.4, w.y + b * 7.4, 1.6, .75, Bo.sila(w, 18, 22), w, function(X, Y) sypnij(X, Y, .8, 6, GLA, 5) G.dzwiek("g_kamien", .5, 1.3) end) end end
		end
	end
	-- 2. pomysł: wzrok. Oczko nad kotkiem pokazuje, ile jeszcze brakuje do skamienienia
	function S.s4wzrok(w, dt, dx, dy, d, q, fa)
		local T0, DL = fa == 1 and 1.25 or 1.05, fa == 1 and 2.5 or 3.1
		if Bo.raz(w, "a") then q.d.pat = 0 G.dzwiek("g_grzechot", 1, .8) if (q.zn or 0) < 3 then q.zn = (q.zn or 0) + 1 H.napis(q.zn == 2 and "HIDE BEHIND A SHIELD!" or "DON'T LOOK HIM IN THE EYES!", OKO) end end
		if w.t < T0 - .5 then obrot(w, G.cel(w, dx, dy), 460 * dt) return end
		if Bo.raz(w, "s") then Be.stozek(w.x, w.y, w.rot, POL, ZAS, .5, 0, w, nil, { od = 1.6, kolor = cOK }) end
		if w.t < T0 then return end
		if w.t > T0 + DL then Bo.wolny(w, .5) return end
		obrot(w, G.kat(dx, dy), ({ 34, 44, 54 })[fa] * dt)
		if floor(w.t / .28) ~= floor((w.t - dt) / .28) then
			G.dzwiek("g_portal", .35, 1.5) Be.stozek(w.x, w.y, w.rot, POL, ZAS, .28, 0, w, nil, { od = 1.6, kolor = cOK })
			for _, u in { -16, 0, 16 } do local x, y = G.kier(w.rot + u) table.insert(poc, { typ = "s4obr" .. H.k16(w.rot + u), x = w.x + x * 2, y = w.y + y * 2, z = 1.4, vx = x * 15, vy = y * 15, t = 0, dl = 1, r = .01, dmg = 0, przez = true, kto = w, fr = function(p) return min(2, floor(p.t * 3)) end }) end
		end
		-- tarcza między Basilem a kotkiem odbija wzrok
		local r = abs((G.kat(dx, dy) - w.rot + 180) % 360 - 180) local wsrodku = r < POL and d < ZAS
		if wsrodku and d > 4 then for _, p in q.lus or {} do if not p.pek then
			local a, b = p.x - w.x, p.y - w.y local u = (a * dx + b * dy) / d local v = abs(a * dy - b * dx) / d
			if u > 2 and u < d + .3 and v < 1.9 then
				p.pek = p.t + .7 p.dl = p.t + 2.4 G.dzwiek("g_dzwon", 1, 1.6) G.dzwiek("lod", .8, .8) G.wstrzas(6) sypnij(p.x, p.y, 1.2, 16, { OKO, PAP, PAL.s4bazj }, 8)
				Be.pas(p.x, p.y, G.kat(-a, -b), sqrt(a * a + b * b), .8, .3, 0, w, nil, { kolor = cOK }) H.napis("HE LOOKED AT HIMSELF!", ZL)
				w.hp = max(1, w.hp - w.mhp * .015) sypnij(w.x, w.y, 1.6, 24, GLA, 7) Bo.okno(w, 4.2) w.skam = true return
			end
		end end end
		-- twarzą do niego: kamienieje
		local x, y = G.kier(kot.rot or kot.rotp or 0) local patrzy = wsrodku and (x * -dx + y * -dy) / max(d, .1) > .3
		q.d.pat = patrzy and q.d.pat + dt or max(min(q.d.pat, 0), q.d.pat - dt * 1.5) if q.d.pat < 0 then q.d.pat = min(0, q.d.pat + dt) end
		if wsrodku and not q.d.oko then local z = q.d q.d.oko = { typ = "s4oczko", x = kot.x, y = kot.y, z = 4, t = 0, dl = T0 + DL - w.t, stoi = true, kto = w, fr = function() return z.pat > .34 and 3 or z.pat > .12 and 2 or z.pat > 0 and 1 or 0 end } table.insert(poc, q.d.oko) end
		if q.d.oko then q.d.oko.x, q.d.oko.y = kot.x, kot.y end
		if q.d.pat > .62 then
			q.d.pat = -1.5 G.dzwiek("g_kamien", 1, .8) Be.strefa(kot.x, kot.y, 1.3, .04, Bo.sila(w, 30, 36), w, nil, cGL, "oglusz")
			table.insert(poc, { typ = "s4skor", x = kot.x, y = kot.y, z = 0, t = 0, dl = .95, stoi = true, kto = w, fr = function(p) return p.t > .7 and 1 or 0 end, po = function(X, Y) sypnij(X, Y, 1, 16, GLA, 6) G.dzwiek("rozpad", .6, 1.5) end })
		end
	end
	-- 3. otrzepuje się: wachlarze piór, które na końcu lotu wbijają się i kamienieją
	function S.s4piora(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then G.dzwiek("g_lopot", 1, .8) end
		obrot(w, G.cel(w, dx, dy), 160 * dt)
		local n = fa == 1 and 2 or 3
		for i = 1, n do if Bo.raz(w, "f" .. i, .1 + (i - 1) * .75) then Be.stozek(w.x, w.y, w.rot, 48, 12, .5, 0, w, nil, { od = 2, kolor = cPA }) q.d["r" .. i] = w.rot end
			if Bo.raz(w, "p" .. i, .6 + (i - 1) * .75) then
				G.dzwiek("rzut", 1, 1.2) G.dzwiek("g_lopot", .8, 1.2) sypnij(w.x, w.y, 1.6, 10, PIO, 7)
				local m = i % 2 == 0 and 6 or 7 for k = 1, m do local a = q.d["r" .. i] + (k - (m + 1) / 2) * 14 local x, y = G.kier(a) local dal = 8 + (k * 5 + i * 3) % 4 * 1.7
					table.insert(poc, { typ = "s4pioroL" .. H.k16(a), x = w.x + x * 2, y = w.y + y * 2, z = 1.2, vx = x * 14, vy = y * 14, t = 0, dl = dal / 14, r = .7, dmg = Bo.sila(w, 14, 18), kto = w, przez = true, fr = function(p) return floor(p.t * 14) % 4 end, po = function(X, Y) wbij(w, X, Y) end }) end
			end end
		if w.t > .6 + n * .75 then Bo.wolny(w, .5) end
	end
	-- 4. od 66%: pieje. Fala dźwięku idzie po ziemi, a wbite pióra pękają, gdy do nich dobiegnie
	function S.s4pianie(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then
			G.dzwiek("g_wdech", 1, 1) H.napis("COCK-A-DOODLE-DOOM!", ZL)
			local l = piora(w) for i = #l + 1, fa == 3 and 11 or 8 do local X, Y = Bo.wArenie(w, w.dx + los(-14, 14), w.dy + los(-14, 14), 15) if (X - w.x) ^ 2 + (Y - w.y) ^ 2 > 12 then wbij(w, X, Y) end end
			for _, p in piora(w) do p.dzw = true local D = sqrt((p.x - w.x) ^ 2 + (p.y - w.y) ^ 2) local kiedy = 1 + max(0, D - 2) / 8.5 p.dl = p.t + kiedy
				Be.strefa(p.x, p.y, fa == 3 and 2.7 or 2.4, kiedy, Bo.sila(w, 22, 27), w, function(X, Y) G.dzwiek("rozpad", .7, 1.3) sypnij(X, Y, 1.4, 12, GLA, 8) for k = 0, 2 do local a = k * 2.1 + X local x, y = cos(a), sin(a) table.insert(poc, { typ = "s4odlam", x = X, y = Y, z = 1, vx = x * 9, vy = y * 9, t = 0, dl = .4, r = .01, dmg = 0, przez = true, kto = w, fr = function(z) return floor(z.t * 18) % 8 end }) end end) end
		end
		for i = 0, fa == 3 and 1 or 0 do if Bo.raz(w, "k" .. i, 1 + i * .85) then G.dzwiek("g_kruk", 1.2, 1.3) G.dzwiek("wielkie", .8, 1.2) G.wstrzas(7) G.krag(w.x, w.y, 5, .4, cOK) Be.fala(w.x, w.y, 2, 19, 8.5, Bo.sila(w, 22, 27), w, { kolor = cPA }) end end
		if w.t > (fa == 3 and 2.7 or 2.1) then Bo.wolny(w, .7) end
	end
	-- 5. ogon kąsa sam, z daleka i na wyścigi; ślina zostaje w kałużach
	function S.s4waz(w, dt, dx, dy, d, q, fa)
		local n = 2 + fa local i = floor(w.t / 1.02) local t = w.t - i * 1.02
		if i >= n then Bo.wolny(w, .6) return end
		if t < .26 then obrot(w, G.cel(w, dx, dy), 900 * dt)
		elseif Bo.raz(w, "k" .. i) then local x, y = G.kier(w.rot) G.dzwiek("g_syk", .8, 1 + i * .1)
			Be.pas(w.x, w.y, w.rot, 12, .95, .32, Bo.sila(w, 22, 27), w, function() G.dzwiek("rzut", .9, 1.2) G.wstrzas(3) local e = min(11, max(4, d)) Be.kaluza(w.x + x * e, w.y + y * e, 1.5, 3.4, { dmg = N.sila(w, 6, 8), ef = "jad", kolor = cJA }) for k = 1, 5 do sypnij(w.x + x * k * 2.2, w.y + y * k * 2.2, .5, 2, ZIE, 5) end end, { od = 1.6, ef = "jad" }) end
	end
	-- 6. od 33%: patrzy w ziemię pod kotkiem. Kamienny ślad biegnie za nim, a potem pęka po kolei
	function S.s4slad(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then H.napis("DON'T STEP ON YOUR TRAIL!", OKO) G.dzwiek("g_grzechot", 1, .7) q.d.h, q.d.n, q.d.lx, q.d.ly = {}, 0, 99, 99 end
		obrot(w, G.kat(dx, dy), 500 * dt)
		local KON = 3.6
		if w.t > .5 and w.t < KON then
			table.insert(q.d.h, { w.t, kot.x, kot.y })
			while q.d.h[1] and q.d.h[1][1] < w.t - .42 do
				local p = table.remove(q.d.h, 1) local r = (p[2] - q.d.lx) ^ 2 + (p[3] - q.d.ly) ^ 2
				if r > 2.7 or w.t - (q.d.ost or 0) > .7 then
					q.d.lx, q.d.ly, q.d.ost = p[2], p[3], w.t q.d.n += 1 local dl = KON + .35 + q.d.n * .07 - w.t
					Be.strefa(p[2], p[3], 1.55, dl, Bo.sila(w, 24, 29), w, function(X, Y) G.dzwiek("rozpad", .6, 1.1) G.wstrzas(3) sypnij(X, Y, 1, 10, GLA, 8) end, cOK)
					table.insert(poc, { typ = "s4plyta", x = p[2], y = p[3], z = 0, t = 0, dl = dl, stoi = true, kto = w, fr = function(z) return z.dl - z.t < .35 and 2 or z.t > .3 and 1 or 0 end }) G.dzwiek("g_kamien", .35, 1.6)
				end
			end
		end
		if w.t > KON + 1.9 then Bo.wolny(w, .5) end
	end
	Bo = H.boss(N, B.RU, "s4basil", {
		S = S, za = "s4dziob", popis = { { "s4wzrok", "s4piora", "s4waz" }, { "s4pianie", "s4wzrok", "s4waz", "s4piora" }, { "s4slad", "s4wzrok", "s4pianie", "s4waz", "s4piora" } },
		odp = { .75, .55, .4 }, v = 6.2, do_ = 4.4, dlP = 1.6, start = function(q, w) lustra(w, q) end, faza = function(w, fa, q) w.skam = nil lustra(w, q) end,
	})

	-- STATUE CRITIC: puszy się, przelatuje nad kotkiem i zostawia trzy recenzje. Z bliska dziobie
	B.RU.s4golab = function(w, dt, dx, dy, d, gon)
		w.t += dt
		local function dalej(s) w.stan, w.t, w.bum, w.kro = s, 0, nil, 0 end
		if w.stan == "s4nadyma" then
			obrot(w, G.kat(dx, dy), 500 * dt)
			if w.t > .5 then local v = max(d, .1) local dal = min(13, d + 5.5) w.sx_, w.sy_, w.ex_, w.ey_ = w.x, w.y, w.x + dx / v * dal, w.y + dy / v * dal w.rot = G.kat(dx, dy) dalej("s4leci") G.dzwiek("g_lopot", .7, 1.4) end
		elseif w.stan == "s4leci" then
			local e = min(1, w.t / 1) w.z = sin(e * pi) * 3.6 w.pod = nil
			local X, Y = w.sx_ + (w.ex_ - w.sx_) * e, w.sy_ + (w.ey_ - w.sy_) * e G.rusz(w, X - w.x, Y - w.y)
			local n = floor((e - .2) / .22) if n > (w.kro or 0) - 1 and n >= 0 and n < 3 and w.kro < n + 1 then w.kro = n + 1
				local x, y = w.x, w.y table.insert(poc, { typ = "s4kleks", x = x, y = y, z = w.z + 1, X0 = x, Y0 = y, X = x + .3, Y = y + .3, spad = w.z + 1, t = 0, dl = .5, kto = w, fr = function(p) return floor(p.t * 10) % 2 end })
				Be.strefa(x, y, 1.35, .5, N.sila(w, 17, 22), w, function(a, b) sypnij(a, b, .7, 6, { PAP, PAL.s4glaj }, 4) G.dzwiek("szmata", .6, 1.4) Be.kaluza(a, b, 1.1, 2.4, { dmg = 0, ef = "lep", kolor = cPA }) end) end
			if e >= 1 then w.z = 0 dalej("s4laduje") end
		elseif w.stan == "s4laduje" then if w.t > .32 then dalej("stoi") w.odp = los(.9, 1.7) end
		elseif w.stan == "s4dziobie" then
			if not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 46, 2.7, .34, N.sila(w, 19, 24), w, function() G.dzwiek("drewno", .5, 1.8) end) end
			if w.t > .72 then dalej("stoi") w.odp = los(.5, 1) end
		elseif gon then
			w.z = 0 w.odp = max(0, (w.odp or los(.2, 1.2)) - dt) obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.odp <= 0 then if d < 2.6 then dalej("s4dziobie") return elseif d < 9 then dalej("s4nadyma") G.dzwiek("g_sowa", .6, 1.7) return end end
			if d > 2.4 then w.stan = "idzie" gonKota(w, dx, dy, d > 8 and 6 or 4, dt) else w.stan = "stoi" end
		else w.z = 0 return true end
	end
end

-- ---------- scenki ----------
-- Na jego głowie siada gołąb. Basil zsuwa okulary, gołąb robi się kamienny i spada, a Basil poprawia okulary, jakby nic się nie stało.
local function golabek(G, x, y, z, dl, f) table.insert(G.poc(), { wy = true, typ = "s4golP", x = x, y = y, z = z, t = 0, dl = dl, stoi = true, r = .01, dmg = 0, fr = f }) end
B.SCENKI.s4basil = { dl = 6, im = 4.1, f = function(w, t, N)
	local G = N.G w.stan, w.z, w.fazaB, w.wol, w.skam = "scena", 0, 1, nil, nil
	if t < 1.4 then local e = 1 - t / 1.4 w.x, w.y = w.dx + 4.4 * e, w.dy + 4.4 * e w.rot = 225 w.an, w.fr = "idzie", floor(t * 9) % 8 if N.raz("kr" .. floor(t / .35)) then G.dzwiek("g_kroki", .6, .8) end
	else
		w.x, w.y, w.rot = w.dx, w.dy, 45
		if t < 2.2 then w.an, w.fr = "stoi", floor(t * 5) % 4 if N.raz("gol") then G.dzwiek("g_lopot", .8, 1.3) G.dzwiek("g_sowa", .7, 1.6) golabek(G, w.x + 2.8, w.y - 2.8, 0, 2.75, function(p) p.z = max(0, 5 - p.t * 9) if p.t < .55 then return floor(p.t * 12) % 2 elseif p.t < 1.6 then return 2 + floor(p.t * 5) % 2 end return 4 end) end
		elseif t < 2.75 then w.an, w.fr = "okulary", t < 2.5 and 0 or 1 if N.raz("ok") then G.dzwiek("g_grzechot", .9, .8) end
		elseif t < 3.5 then w.an, w.fr = "wzrok", floor(t * 9) % 4 if N.raz("wz") then G.dzwiek("g_portal", .8, 1.4) end if t > 3 and N.raz("kam") then G.dzwiek("g_kamien", 1, .9) G.wstrzas(3) N.pyl(w.x + 2.8, w.y - 2.8, .8, 14, GLA, 5) end
		elseif t < 4.3 then w.an, w.fr = "okulary", 0 if t > 4 then w.an, w.fr = "stoi", 0 end if t > 4.1 and N.raz("puk") then G.dzwiek("rozpad", .8, 1.2) N.pyl(w.x + 2.8, w.y - 2.8, 1, 20, GLA, 7) end
		else w.an, w.fr = "pieje", floor(t * 10) % 3 if N.raz("ryk") then G.dzwiek("g_kruk", 1.3, 1.1) G.dzwiek("wielkie", .9, 1) G.wstrzas(8) G.krag(w.x, w.y, 6, .6) N.pyl(w.x, w.y, 3, 30, PIO, 8, 2) end end
	end
end }
-- Widzi się w ostatniej tarczy, zamiera w najlepszej pozie, a krytyk wystawia ocenę.
B.SMIERC.s4basil = { dl = 6.2, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G w.x, w.y, w.z, w.pod, w.stan, w.rot, w.skam = w.sx, w.sy, 0, nil, "scena", 45, nil
	if N.raz("sprz") then local l = G.poc() for i = #l, 1, -1 do local p = l[i] if type(p.typ) == "string" and (p.lus or p.typ == "s4pioroS" or string.sub(p.typ, 1, 5) == "s4lus") then table.remove(l, i) end end end
	if t < 1.2 then w.an, w.fr = "zdziw", 0 if N.raz("lus") then G.dzwiek("g_kruk", 1, 1.7) table.insert(G.poc(), { wy = true, typ = "s4lus5", x = w.x + 3.4, y = w.y - 3.4, z = 0, t = 0, dl = 1.5, stoi = true, r = .01, dmg = 0, fr = function(p) return p.t > .9 and 2 or floor(p.t * 6) % 2 end }) end
	elseif t < 5 then
		w.an, w.fr = "kamien", t > 4.2 and 1 or 0
		if N.raz("kam") then G.dzwiek("g_kamien", 1.2, .6) G.dzwiek("g_dzwon", .8, 1.2) G.wstrzas(8) G.krag(w.x, w.y, 5, .5, O.c(OKO)) N.pyl(w.x, w.y, 2.4, 34, GLA, 8, 2) end
		if t > 2 and N.raz("gol") then G.dzwiek("g_lopot", .9, 1.3) golabek(G, w.x, w.y, 9, 4, function(p) if p.t < .8 then p.z = 11 - p.t * 5.5 return floor(p.t * 12) % 2 elseif p.t < 2.9 then p.z = 6.6 return 2 + floor(p.t * 5) % 2 end p.z = 6.6 + (p.t - 2.9) * 6 return floor(p.t * 12) % 2 end) end
		if t > 3.4 and N.raz("ocena") then G.dzwiek("g_sowa", .8, 1.6) G.dzwiek("szmata", 1, 1.3) N.pyl(w.x + .4, w.y - .4, .5, 12, { PAP }, 3, 5.4) end
		if t > 4.2 then G.wstrzas(1) if N.raz("pek") then G.dzwiek("g_kamien", 1, 1.3) end end
	else w.an, w.fr = "pada", 2 if N.raz("bum") then G.dzwiek("wielkie", 1.1, .8) G.dzwiek("rozpad", 1.2, .8) G.wstrzas(11) G.krag(w.x, w.y, 6, .5) N.pyl(w.x, w.y, 3, 46, GLA, 11, 3) N.pyl(w.x, w.y, 2.4, 24, { ZL, PAP, PAL.srherj }, 9, 2) end end
end }
B.M = M
return B
