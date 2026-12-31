--!native
--!optimize 2
-- BROTHER INKWELL: boss pierwszego poziomu krainy BLACKBRIAR ABBEY. Wygląd jest w Sre2p1m.luau.
-- Zwykły atak: rysuje piórem kreski; nic nie robią, dopóki nie postawi kropki, wtedy tną wszystkie naraz. Pomysł: OŻYWIONE RYSUNKI z marginesu; gdy kotek je zniszczy, skryba płacze nad swoim dziełem.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = require(script.Parent.Sre2p1m)
local B = { POC = M.POC, SCENKI = {}, RU = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZLO, INK = PAL.papier, PAL.zloto, PAL.tusz
local g = Random.new()
local TUSZ, KART, OKR = { PAL.s2atr, PAL.s2atrj, PAL.tusz }, { PAL.s2perg, PAL.s2wosk, PAL.s2pergc }, { PAL.s2rozj, PAL.s2dywj, PAL.papier }

B.T = {
	s2skr = { n = "BROTHER INKWELL", boss = true, hp = 195000, bije = 2.55, exp = 510, zl = { 690, 920 }, r = 1.6, wys = 4.8, pas = 7, prog = 40, hoj = 6, od = 34, go = 60, re = 0, glos = { "g_borsuk", 1, .9 }, odr = 0, panc = 34, zyw = 16, kol = { PAL.s2hab, PAL.s2perg, PAL.s2atr, PAL.papier } },
	s2slim = { n = "SIR ESCARGOT", hp = 270, exp = 60, zl = { 10, 16 }, r = .95, wys = 2.8, pas = 3.8, prog = 30, hoj = 2, od = 30, go = 60, re = .1, glos = { "g_slina", .8, .8 }, odr = .2, panc = 15, kol = { PAL.s2perg, PAL.papier, PAL.s2szcz, PAL.tusz } },
	s2zaj = { n = "HORN HARE", hp = 165, exp = 50, zl = { 8, 14 }, r = .75, wys = 2.7, pas = 3.5, prog = 30, hoj = 2, od = 30, go = 60, re = .1, glos = { "pisk", .7, 1.2 }, odr = .6, kol = { PAL.s2perg, PAL.papier, PAL.s2szni, PAL.tusz } },
	s2ryb = { n = "LEGGY COD", hp = 135, exp = 45, zl = { 8, 12 }, r = .7, wys = 2.3, pas = 3.3, prog = 30, hoj = 1, od = 30, go = 60, re = .1, glos = { "g_slina", .7, 1.6 }, odr = .8, kol = { PAL.s2perg, PAL.papier, PAL.s2dachj, PAL.tusz } },
}
B.STANY = { "s2kreska", "s2rysuje", "s2kleksy", "s2gumka", "s2abc", "s2podpis", "s2placz", "s2p1prz", "s2pcha", "s2trabi", "s2rskok" }
M.WYG.s2skr.st = {
	s2kreska = function(w) local n = (w.fazaB or 1) + 2 local i = floor((w.t - .12) / .3) if w.t < .12 then return "pisze", 0 elseif i < n then return "pisze", i % 2 == 0 and 1 or 2 end local e = w.t - .12 - n * .3 return "pisze", e < .3 and 0 or 3 end,
	s2rysuje = { "rysuje", 2, tempo = 9 },
	s2kleksy = function(w) local e = w.t % .85 return "chlapie", e < .34 and 0 or e < .52 and 1 or 2 end,
	s2gumka = function(w) return "gumka", floor(w.t * 12) % 2 end,
	s2abc = function(w) return w.t < .5 and "pisze" or "litera", w.t < .5 and 3 or floor(w.t * 4) % 2 end,
	s2podpis = function(w) if w.t < .4 then return "pisze", 0 elseif w.t < 3.5 then return "podpis", floor(w.t * 14) % 4 end return "pisze", w.t < 3.75 and 0 or 3 end,
	s2placz = { "placze", 4, tempo = 6 }, s2p1prz = { "ryczy", 4, tempo = 9 }, ryczy = { "ryczy", 4, tempo = 9 }, oglusz = { "oglusz", 4, tempo = 6 },
}
local cATR, cPLA -- barwa kresek i świeżej plamy
B.plama = 0

function B.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, los, sypnij, gonKota, nowyStan = N.obrot, N.los, N.sypnij, N.gonKota, N.nowyStan
	local u32 = function(k) return R.u32(R.hx(k)) end
	cATR, cPLA = u32(PAL.s2atr), u32(PAL.s2atrj) local cPA, cGU, cZL, cCZ = u32(PAL.papier), u32(PAL.s2rozj), u32(PAL.s2szzl), u32(PAL.s2szcz)
	local S, Bo = {}, nil

	-- 1. zwykły atak: kreski przez kotka, potem kropka i wszystko tnie naraz
	function S.s2kreska(w, dt, dx, dy, d, q, fa)
		local n = fa + 2 local tk = .12 + n * .3 + .36
		if w.t < .12 + n * .3 then obrot(w, G.cel(w, dx, dy), 500 * dt) local x, y = G.kier(w.rot) if d > 5 then G.rusz(w, x * 7 * dt, y * 7 * dt) end end
		for i = 1, n do if Bo.raz(w, "k" .. i, .12 + (i - 1) * .3) then
			local a = (w.rot + ({ 28, -40, 88, 8, -72 })[i] + los(-9, 9)) local x, y = G.kier(a) local X, Y = kot.x + G.zx(w, .32) * (i > 1 and 1 or .4), kot.y + G.zy(w, .32) * (i > 1 and 1 or .4)
			Be.pas(X - x * 8, Y - y * 8, a, 16, .62, tk - w.t + .06, Bo.sila(w, 24, 30), w, nil, { od = 0, kolor = cATR }) G.dzwiek("papier", 1, .9 + i * .15) G.dzwiek("rzut", .5, 1.4)
			for k = 0, 5 do sypnij(X + x * (k * 3 - 8), Y + y * (k * 3 - 8), .3, 1, TUSZ, 3) end
		end end
		if Bo.raz(w, "kr", tk - .36) then local X, Y = w.x, w.y Be.strefa(X, Y, 3, .42, Bo.sila(w, 26, 32), w, function(x, y) sypnij(x, y, 1.6, 14, TUSZ, 7) end, cATR) end
		if Bo.raz(w, "c", tk + .06) then G.wstrzas(5) G.dzwiek("wbita", 1.2, .7) G.dzwiek("ciecie3", 1, .7) G.dzwiek("g_plusk", .8, .8) if fa > 1 then Be.fala(w.x, w.y, 2, 10, 10, Bo.sila(w, 20, 25), w, { kolor = cATR }) end end
		if w.t > tk + .55 then Bo.wolny(w) end
	end
	-- 2. rysuje stworki z marginesu; ożywają i walczą za niego
	local ZEST = { { 1, 3 }, { 2, 3, 3 }, { 1, 2, 3 } } local TYP = { "s2slim", "s2zaj", "s2ryb" }
	function S.s2rysuje(w, dt, dx, dy, d, q, fa)
		local zyje = #Bo.sludzy(w)
		if Bo.raz(w, "a") then q.d.l = zyje > 1 and { 3 } or ZEST[fa] q.d.m = {} local a0 = G.kat(dx, dy) + 180 for i, r in q.d.l do local x, y = G.kier(a0 + (i - (#q.d.l + 1) / 2) * 74 + 180) q.d.m[i] = { Bo.wArenie(w, w.x + x * 5, w.y + y * 5, 15) } end if (q.rn or 0) < 2 then q.rn = (q.rn or 0) + 1 H.napis("MIND THE MARGINS", PAL.s2szzl) end end
		local l = q.d.l
		for i, r in l do local t0 = .15 + (i - 1) * .6 local p = q.d.m[i]
			if w.t > t0 and w.t < t0 + .6 then obrot(w, G.kat(p[1] - w.x, p[2] - w.y), 800 * dt) end
			if Bo.raz(w, "s" .. i, t0) then G.dzwiek("papier", 1, 1 + i * .1) table.insert(poc, { typ = "s2szk" .. r, x = p[1], y = p[2], z = 0, t = 0, dl = .95, stoi = true, kto = w, fr = function(p_) return min(3, floor(p_.t * 5)) end }) end
			if Bo.raz(w, "z" .. i, t0 + .9) then Bo.postaw(w, TYP[r], p[1], p[2]) G.dzwiek("g_pop", 1, .8 + r * .2) G.dzwiek("ksiega", .6, 1.4) sypnij(p[1], p[2], 1.2, 16, TUSZ, 7) q.dzielo = true end
		end
		if w.t > .15 + #l * .6 + .7 then Bo.wolny(w, .2) end
	end
	function S.s2placz(w) if Bo.raz(w, "a") then H.baner("MY MASTERPIECE!", "he worked on it for whole seconds", PAL.s2szzl) G.dzwiek("g_borsuk", 1.2, 1.7) end if w.t % .3 < .02 then sypnij(w.x, w.y, 1.4, 2, { PAL.s2dachj, PAP }, 4) end if w.t > 4.2 then Bo.wolny(w, .3) end end
	-- 3. strząsa atrament z pióra: kleksy lepią się do łap, a świeży chlapie prosto w oczy
	function S.s2kleksy(w, dt, dx, dy, d, q, fa)
		local ile = fa == 3 and 4 or 3 local i = floor(w.t / .85) local e = w.t - i * .85
		if i >= ile then if w.t > ile * .85 + .5 then Bo.wolny(w) end return end
		if e < .34 then obrot(w, G.cel(w, dx, dy), 600 * dt) end
		if e > .36 and Bo.raz(w, "s" .. i) then
			G.dzwiek("rzut", 1, .8) G.dzwiek("g_plusk", .7, 1.4) local a0 = los(0, 6.28) local n = fa == 1 and 5 or 7
			for k = 0, n - 1 do local r = k == 0 and 0 or 3.7 + k % 2 * .9 local a = a0 + k / (n - 1) * 2 * pi local X, Y = Bo.wArenie(w, kot.x + G.zx(w, .5) + cos(a) * r, kot.y + G.zy(w, .5) + sin(a) * r, 19)
				local t = .72 + k * .03 table.insert(poc, { typ = "s2kap", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = t, kto = w })
				Be.strefa(X, Y, 1.55, t, Bo.sila(w, 18, 23), w, function(x, y) Be.kaluza(x, y, 1.5, 3.4, { ef = "lep", kolor = cPLA }) sypnij(x, y, 1, 7, TUSZ, 5) if g:NextNumber() < .5 then G.dzwiek("g_slina", .6, los(.7, 1)) end end)
			end
		end
	end
	-- 4. pcha wielką gumkę przez całą stronę; wytarty pas jest pusty i parzy w łapy, dopóki strona się nie zagoi
	function S.s2gumka(w, dt, dx, dy, d, q, fa)
		local ile = fa == 1 and 2 or 3 local C = 1.5 local i = floor(w.t / C) local e = w.t - i * C
		if i >= ile then if w.t > ile * C + .5 then Bo.wolny(w, .5) end return end
		if Bo.raz(w, "a") and (q.gn or 0) < 2 then q.gn = (q.gn or 0) + 1 H.napis("ERRORS WILL BE ERASED", PAL.s2rozj) end
		if e < .3 then obrot(w, G.cel(w, dx, dy), 760 * dt) end
		if e >= .3 and Bo.raz(w, "p" .. i) then
			local x, y = G.kier(w.rot) q.d.a = w.rot -- do przeciwnego brzegu
			local ux, uy = w.x - w.dx, w.y - w.dy local b = ux * x + uy * y local l = max(5, -b + sqrt(max(0, b * b - (ux * ux + uy * uy) + 17 * 17))) q.d.l, q.d.s0 = l, { w.x, w.y }
			Be.pas(w.x, w.y, w.rot, l + 1.5, 2, .55, Bo.sila(w, 28, 35), w, nil, { od = 1.4, ef = "podrzut" }) G.dzwiek("grzeb", 1, .7)
		end
		if e >= .85 and q.d.s0 then
			w.rot = q.d.a local k = min(1, (e - .85) / .42) local x, y = G.kier(q.d.a) w.x, w.y = q.d.s0[1] + x * q.d.l * k, q.d.s0[2] + y * q.d.l * k
			if Bo.raz(w, "g" .. i) then G.dzwiek("g_turla", 1, 1.4) G.wstrzas(3) end
			local n = floor(k * q.d.l / 2.3) for j = q.d.nn or 0, n do if Bo.raz(w, "w" .. i .. "_" .. j) then Be.kaluza(q.d.s0[1] + x * (j * 2.3 + .8), q.d.s0[2] + y * (j * 2.3 + .8), 2, 4.6, { dmg = Bo.sila(w, 7, 9), kolor = cGU }) table.insert(poc, { typ = "s2okr", x = w.x, y = w.y, z = .6, vx = los(-5, 5), vy = los(-5, 5), t = 0, dl = .5, dmg = 0, r = .01, kto = w }) sypnij(w.x, w.y, 1.6, 4, OKR, 5) end end
			if k >= 1 and Bo.raz(w, "k" .. i) then G.dzwiek("uderzenie", .7, 1.2) G.wstrzas(3) end
		end
	end
	-- 5. od 66%: wielkie litery spadają na stronę i wybuchają po kolei, jak w alfabecie
	function S.s2abc(w, dt, dx, dy, d, q, fa)
		local n = fa == 3 and 7 or 5 local co = fa == 3 and .8 or .95
		if Bo.raz(w, "a", .3) then
			H.napis("IN ALPHABETICAL ORDER!", PAL.s2szzl) q.d.m = {} local a0 = los(0, 6.28) local l = {} for i = 1, n do l[i] = i end for i = n, 2, -1 do local j = g:NextInteger(1, i) l[i], l[j] = l[j], l[i] end
			for i = 1, n do local a = a0 + i / n * 2 * pi local r = i == n and n > 5 and 0 or 10.5 q.d.m[l[i]] = { w.dx + cos(a) * r, w.dy + sin(a) * r } end
			for i = 1, n do local p = q.d.m[i] local dl = 1.5 + i * co Be.strefa(p[1], p[2], 1.2, .5, 0, w, function(x, y) sypnij(x, y, 1.2, 8, KART, 5) G.dzwiek("drewno", .7, .8 + i * .08) end, cPA) table.insert(poc, { typ = "s2li" .. M.KOL[i], x = p[1], y = p[2], z = 9, X0 = p[1], Y0 = p[2], X = p[1], Y = p[2], spad = 10, t = 0, dl = .5, kto = w }) q.d.li = true end
		end
		for i = 1, n do
			if q.d.m and Bo.raz(w, "l" .. i, .82) then local p = q.d.m[i] table.insert(poc, { typ = "s2li" .. M.KOL[i], x = p[1], y = p[2], z = 0, t = 0, dl = 1 + (i - 1) * co + .72 - .52, stoi = true, kto = w, fr = function(p_) return p_.dl and p_.t > p_.dl - .75 and 2 or floor(p_.t * 3 + i) % 2 end }) end
			if q.d.m and Bo.raz(w, "w" .. i, 1.3 + (i - 1) * co) then local p = q.d.m[i] G.dzwiek("klik", 1, .7 + i * .12) Be.strefa(p[1], p[2], fa == 3 and 7 or 7.6, .72, Bo.sila(w, 27, 34), w, function(x, y) G.wstrzas(5) G.dzwiek("wybuch", .8, .9 + i * .05) sypnij(x, y, 4.5, 34, { PAL.s2atr, PAL.s2atrj, ZLO, PAP }, 9) end, i % 2 == 0 and cZL or cCZ) end
		end
		if w.t > .9 then obrot(w, G.kat(dx, dy), 200 * dt) end
		if w.t > 1.3 + n * co + .35 then Bo.wolny(w, .4) end
	end
	-- 6. od 33%: składa zawijasty podpis przez całą stronę; atrament zapala się po kolei, wzdłuż linii. Potem nie ma czym oddychać
	local function wez(q, e) local u, v = -15 + 28 * e + 3.6 * cos(e * 6 * pi + q.d.f), 7 * sin(e * 6 * pi + q.d.f) * (1 - .35 * e) local s = q.d.zn return (u * s - v) * .7071, (u * s + v) * .7071 end -- u w prawo ekranu, v w dół
	function S.s2podpis(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then q.d.f, q.d.zn = los(0, 6.28), g:NextNumber() < .5 and 1 or -1 q.d.p = {} local x, y = wez(q, 0) q.d.x0, q.d.y0 = w.x, w.y q.d.x1, q.d.y1 = w.dx + x, w.dy + y H.napis("SIGN HERE, HERE AND HERE", PAL.s2szzl) end
		if w.t < .4 then local e = w.t / .4 w.x, w.y, w.z = q.d.x0 + (q.d.x1 - q.d.x0) * e, q.d.y0 + (q.d.y1 - q.d.y0) * e, sin(e * pi) * 4
		elseif w.t < 3.5 then
			local e = (w.t - .4) / 3.1 local x, y = wez(q, e) local X, Y = w.dx + x, w.dy + y w.z = 0 if abs(X - w.x) + abs(Y - w.y) > .01 then w.rot = G.kat(X - w.x, Y - w.y) end w.x, w.y = X, Y
			local o = q.d.p[#q.d.p] if not o or (o[1] - X) ^ 2 + (o[2] - Y) ^ 2 > 2.2 then table.insert(q.d.p, { X, Y }) local i = #q.d.p Be.kaluza(X, Y, .95, 3.5 - w.t + .5 + i * .026 + .4, { kolor = cATR }) if i % 4 == 0 then G.dzwiek("papier", .7, los(1.1, 1.5)) end end
		elseif Bo.raz(w, "z") then w.odl = nil G.dzwiek("wbita", 1.2, .8) G.wstrzas(3) for i, p in q.d.p do if i % 2 == 1 then Be.strefa(p[1], p[2], 2.05, .5 + i * .026, Bo.sila(w, 25, 31), w, function(x, y) sypnij(x, y, .8, 5, { PAL.s2atrj, PAL.s2szfi, PAL.s2atr, PAP }, 7) if i % 3 == 0 then G.dzwiek("ciecie1", .5, .6 + i * .01) G.wstrzas(2) end end, cATR) end end end
		if w.t > 5.3 then Bo.okno(w, 2.6) end
	end

	Bo = H.boss(N, B.RU, "s2skr", {
		S = S, za = "s2kreska", popis = { { "s2rysuje", "s2kleksy", "s2gumka" }, { "s2abc", "s2rysuje", "s2gumka", "s2kleksy" }, { "s2podpis", "s2rysuje", "s2abc", "s2gumka", "s2kleksy" } }, przest = "s2p1prz",
		v = 5.2, od = 3.5, do_ = 6.5, odp = { .75, .6, .45 },
		stale = function(w, dt, dx, dy, d, q)
			-- wszystkie rysunki zniszczone: skryba rzuca wszystko i płacze
			if q.dzielo and (w.stan == "stoi" or w.stan == "idzie") and w.hp > 0 and #Bo.sludzy(w) == 0 then q.dzielo = nil Bo.stan(w, "s2placz") end
			if w.hp <= 0 then q.dzielo = nil end
		end,
		faza = function(w, fa, q) q.dzielo = nil for i = 0, 11 do local a = i / 12 * 2 * pi local X, Y = w.x + cos(a) * 6.5, w.y + sin(a) * 6.5 table.insert(poc, { typ = "s2kap", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .8, kto = w }) Be.strefa(X, Y, 1.5, .8, Bo.sila(w, 16, 20), w, function(x, y) sypnij(x, y, 1, 7, TUSZ, 5) end) end G.dzwiek("g_borsuk", 1.2, .7) end,
	})
	B.G, B.Be = G, Be

	-- ---------- ożywione rysunki ----------
	local sila = function(w, a, b) return N.sila(w, a, b) end
	local function odpocz(w, a, b) w.bum = nil nowyStan(w, "stoi") w.odp = los(a, b) end
	local function dalej(w, s) w.bum = nil nowyStan(w, s) end
	-- SIR ESCARGOT: powoli mierzy i dźga kopią daleko przed siebie
	function B.RU.s2slim(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s2pcha" then
			if w.t < .18 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif not w.bum then w.bum = true w.sx, w.sy = G.kier(w.rot) Be.pas(w.x, w.y, w.rot, 6.2, .75, .4, sila(w, 22, 28), w, function() G.dzwiek("bron", .7, 1) end, { od = .5 }) end
			if w.t > .5 and w.t < .75 then G.rusz(w, (w.sx or 0) * 10 * dt, (w.sy or 0) * 10 * dt) end
			if w.t > 1.3 then odpocz(w, .8, 1.4) end
		elseif gon then w.odp = max(0, (w.odp or .6) - dt) obrot(w, G.cel(w, dx, dy), 260 * dt) if d < 5.4 and w.odp <= 0 then dalej(w, "s2pcha") return end if d > 2.6 then w.stan = "idzie" gonKota(w, dx, dy, 3.6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- HORN HARE: trąbi trzy razy wachlarzem nut
	function B.RU.s2zaj(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s2trabi" then
			w.nr = w.bum and w.nr or 0 w.bum = true obrot(w, G.cel(w, dx, dy), 160 * dt)
			if w.nr < 3 and w.t > .5 + w.nr * .34 then w.nr += 1 G.dzwiek("g_miech", .7, 1.3 + w.nr * .15) Be.fala(w.x, w.y, 1, 8, 9, sila(w, 13, 17), w, { rot = w.rot + (w.nr - 2) * 24, luk = 46, kolor = u32(PAL.s2szni) }) end
			if w.t > 2 then odpocz(w, 1.2, 2) end
		elseif gon then w.odp = max(0, (w.odp or 1) - dt) obrot(w, G.cel(w, dx, dy), 400 * dt) if d < 8 and w.odp <= 0 then dalej(w, "s2trabi") return end if d > 7 then w.stan = "idzie" gonKota(w, dx, dy, 6, dt) elseif d < 4.5 then w.stan = "idzie" gonKota(w, -dx + dy * .5, -dy - dx * .5, 6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- LEGGY COD: podbiega i rzuca się na brzuch, a potem trzepie się na ziemi
	function B.RU.s2ryb(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s2rskok" then
			if not w.bum then w.bum = true obrot(w, G.cel(w, dx, dy), 400) w.sx, w.sy = G.kier(w.rot) Be.pas(w.x, w.y, w.rot, 5.4, .8, .5, sila(w, 18, 23), w, function() G.dzwiek("g_plusk", .7, 1.3) sypnij(w.x, w.y, .8, 7, { PAL.s2dachj, PAP }, 5) end, { od = .3 }) end
			if w.t > .28 and w.t < .56 then local e = (w.t - .28) / .28 G.rusz(w, (w.sx or 0) * 16 * dt, (w.sy or 0) * 16 * dt) w.z = sin(e * pi) * 1.6 else w.z = 0 end
			if w.t > 1.6 then w.z = 0 odpocz(w, .5, 1) end
		elseif gon then w.odp = max(0, (w.odp or .3) - dt) obrot(w, G.cel(w, dx, dy), 500 * dt) if d < 4.4 and w.odp <= 0 then dalej(w, "s2rskok") return end if d > 1.6 then w.stan = "idzie" gonKota(w, dx, dy, 6.4, dt) else w.stan = "stoi" end
		else return true end
	end
	B.kot = kot
end
-- świeży kleks pod kotkiem = plama na oczach; turlanie ją strząsa
function B.krok(dt)
	if not B.kot then return end local kot = B.kot
	if B.plama > 0 then B.plama = max(0, B.plama - dt * (kot.anim == "zryw" and 6 or 1)) end
	for _, k in B.Be.kal do if k.t < .12 and k.kolor == cPLA and kot.anim ~= "zryw" and kot.hp > 0 and (k.x - kot.x) ^ 2 + (k.y - kot.y) ^ 2 < 1.7 then if B.plama <= 0 then H.napis("ROLL TO SHAKE IT OFF", PAL.s2szzl) end B.plama = 3.6 end end
end
function B.czysc() B.plama = 0 end
-- kreski piórem: gruba linia z ogonkami na końcach
function B.podloga(ekran, O)
	if not B.Be then return end
	for _, s in B.Be.strefy do if s.kolor == cATR and s.rot and s.sz then local a = math.rad(s.rot) local e = min(1, s.t * 7) local x, y = B.G.kier(s.rot) local b = math.atan2(y, x) H.pasek(ekran, s.x, s.y, b, 0, 16 * e, .26, 1, O.c(PAL.s2atr)) H.pasek(ekran, s.x, s.y, b, .6, max(.7, 16 * e - .6), .1, 1, O.c(PAL.s2atrj)) end end
end
-- plamy na szybie: przy brzegach ekranu, nad wszystkim
function B.duszki(dodaj, duszek, czas)
	if B.plama <= 0 or not B.kot then return end local kot = B.kot local t = B.plama
	local f = t > 3.4 and 0 or t > 1.4 and 1 or t > .5 and 2 or 3
	for i, q in { { -11.4, 3.4 }, { 10.6, 5.6 }, { -8, -6.6 }, { 11.6, -4.6 }, { -13, -1.8 } } do if t > (i - 3) * .3 then local u, v = q[1], q[2] - (3.6 - t) * .3 local r = i % 3 dodaj(duszek("s2plm" .. r .. f, M.POC["s2plm" .. r], f), { x = kot.x + (u - v) * .7071 + 9, y = kot.y + (u + v) * .7071 - 9 }, 9) end end
end

-- ---------- scenki ----------
-- Skryba pisze w skupieniu. Z pióra kapie kropla, prosto na ostatnią stronę. Zgniata ją i patrzy na kotka.
B.SCENKI.s2skr = { dl = 5.4, im = 3.3, f = function(w, t, N)
	local G = N.G w.fazaB, w.rot, w.stan = 1, 45, "scena" w.wol = nil w.x, w.y, w.z = w.dx, w.dy, 0
	local px, py = w.dx + 1.7, w.dy - 1.7
	if N.raz("pu") then for i = 0, 1 do table.insert(G.poc(), { wy = true, typ = "s2pulp", x = px, y = py, z = 0, t = 0, dl = i == 0 and 1.7 or 3.3, stoi = true, fr = function(p) return p.t > 1.66 and 1 or 0 end }) end end
	if t < 1.45 then w.an, w.fr = "rysuje", floor(t * 7) % 2 if N.raz("p" .. floor(t * 5)) then G.dzwiek("papier", .5, 1.2 + floor(t * 5) % 3 * .1) end
	elseif t < 2.1 then w.an, w.fr = "stoi", 0
		if N.raz("kap") then table.insert(G.poc(), { wy = true, typ = "s2kap", x = px, y = py, z = 6, X0 = px, Y0 = py, X = px, Y = py, spad = 6, t = 0, dl = .3 }) end
		if t > 1.75 and N.raz("pl") then G.dzwiek("g_plusk", 1, 1.2) N.pyl(px, py, .8, 12, TUSZ, 5, 2) end
	elseif t < 2.9 then w.an, w.fr = "stoi", 3 if N.raz("ups") then G.dzwiek("g_wdech", 1, .8) end
	elseif t < 3.7 then w.an, w.fr = "pisze", t < 3.3 and 0 or 3 if t > 3.3 and N.raz("trz") then G.dzwiek("wielkie", 1, 1) G.wstrzas(7) N.pyl(px, py, 2, 30, { PAL.s2deska, PAL.s2deskaj, PAL.s2perg }, 9, 1) for i = 0, 4 do local a = i * 1.3 table.insert(G.poc(), { wy = true, typ = "s2kulk", x = px, y = py, z = 1, X0 = px, Y0 = py, X = px + cos(a) * 5, Y = py + sin(a) * 5, t = 0, dl = .8 }) end end
	else N.ryk(w, "ryk", 1.2) w.stan, w.an, w.fr = "scena", "ryczy", floor(t * 9) % 4 if N.raz("tu") then N.pyl(w.x, w.y, 3, 26, TUSZ, 9, 2) end end
end }
-- Pisze ostatnie zdanie, stawia kropkę na własnej stopie i robi się płaskim rysunkiem na stronie. Potem ktoś odwraca kartkę.
B.SMIERC = { s2skr = { dl = 4.8, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45 B.plama = 0
	if t < 1.1 then w.an, w.fr = "oglusz", floor(t * 7) % 4
	elseif t < 2.2 then w.an, w.fr = "rysuje", floor(t * 9) % 2 if N.raz("p" .. floor(t * 6)) then G.dzwiek("papier", .8, 1.2) N.pyl(w.x + 1, w.y - 1, .8, 4, TUSZ, 4) end
	elseif t < 2.6 then w.an, w.fr = "pisze", t < 2.4 and 0 or 3 if t > 2.4 and N.raz("k") then G.dzwiek("wbita", 1.2, .8) H.napis("THE END.", PAL.s2szzl) end
	else
		w.nic = true if N.raz("pl") then G.dzwiek("g_pop", 1.2, .7) G.dzwiek("karton", 1, .8) G.wstrzas(8) N.pyl(w.x, w.y, 2.4, 22, { PAL.s2perg, PAL.s2atr, PAL.s2atrj, PAP }, 11, 1) table.insert(G.poc(), { wy = true, typ = "s2plask", x = w.x, y = w.y, z = 0, t = 0, dl = 2.1, stoi = true, fr = function(p) return floor(p.t * 3) % 2 end }) end
		if t > 3.4 and N.raz("ka") then G.dzwiek("kartka", 1.2, .8) end if t > 4.5 and N.raz("ko") then G.dzwiek("ksiega", 1.2, .8) N.pyl(w.x, w.y, 2.4, 30, KART, 8, 1) end
	end
end } }
B.POC.s2plask = M.plaski M.ILE.s2plask = 2
-- klatki pocisków u gościa (H.rejestr w Sre1n)
B.FR = { s2kap = function(p) return min(3, p.t * 5) end, s2szk = function(p) return p.dl and p.t > p.dl - .75 and 2 or floor(p.t * 3) % 2 end, s2plask = function(p) return p.t * 3 end, s2pulp = function() return 0 end }
return B
