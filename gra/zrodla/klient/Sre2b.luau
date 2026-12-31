--!native
--!optimize 2
-- DUKE GLASSWHISKER: główny boss krainy BLACKBRIAR ABBEY. Wygląd jest w Sre2bm.luau.
-- Zwykły atak: skrzydło ze szkła gubi pióra, jedno po drugim, od lewej do prawej. Pomysł: trzy KOLOROWE PLAMY światła; książę woła kolor i tylko tam jest bezpiecznie. Bez pomyłki pęka z wrażenia.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = require(script.Parent.Sre2bm)
local B = { POC = M.POC, SCENKI = {}, RU = {}, ILE = M.ILE, WYG = M.WYG }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZLO = PAL.papier, PAL.zloto
local g = Random.new()
local SZK = { PAL.s2szcz, PAL.s2szni, PAL.s2szzl, PAL.s2szzi, PAL.s2szfi, PAL.papier }
local KOL, NAZ, NAN = { PAL.s2szcz, PAL.s2szni, PAL.s2szzl }, { "RED!", "BLUE!", "YELLOW!" }, { "NOT RED!", "NOT BLUE!", "NOT YELLOW!" }
local RP = 4.1 -- promień kolorowej plamy

B.BOSS, B.WEJ = "s2wit", "handle with care"
B.RADA = "Stand in the colour he calls. When he shatters, run to the window that stays bright and hit him before he is whole."
B.T = { s2wit = { n = "DUKE GLASSWHISKER", boss = true, hp = 285000, bije = 2.6, exp = 530, zl = { 720, 960 }, r = 1.6, wys = 5.2, pas = 7.4, prog = 40, hoj = 6, od = 34, go = 60, re = 0, glos = { "g_p4szklo", 1, .7 }, odr = 0, panc = 34, zyw = 16, kol = { PAL.s2szcz, PAL.s2szni, PAL.s2szzl, PAL.s2szzi } } }
B.STANY = { "s2piora", "s2kolory", "s2rozbicie", "s2sklada", "s2rozeta", "s2pryzmat", "s2golebie", "s2p3prz" }
M.WYG.s2wit.st = {
	s2piora = function(w) if w.t < .5 then return "skrz", 0 end local e = (w.t - .5) / .95 local n = floor(e) if n >= (w.fazaB or 1) then return "skrz", 3 end return "skrz", 1 + n % 2 end,
	s2kolory = { "kolor", 3, tempo = 4 }, s2rozbicie = function(w) return "rozpad", w.t < .45 and 0 or w.t < .6 and 1 or w.t < .75 and 2 or 3 end,
	s2sklada = function(w) return "rozpad", w.t < .35 and 3 or w.t < .8 and 2 or w.t < 1.25 and 1 or 0 end,
	s2rozeta = function(w) return "rozeta", w.t < .45 and 0 or w.t < .7 and 1 or 2 end,
	s2pryzmat = { "promien", 2, tempo = 9 }, s2golebie = { "golab", 2, tempo = 5 }, s2p3prz = { "ryczy", 4, tempo = 9 }, ryczy = { "ryczy", 4, tempo = 9 }, oglusz = { "oglusz", 4, tempo = 6 },
}
local G, kot, Be, N_
-- zwężające się koła rozety: chwila startu każdego; prędkość i skąd
local KV, KR0 = 9.5, 18.5
local function kola(w) local l = {} local n = (w.fazaB or 1) + 2 for i = 0, n - 1 do local t = w.t - 1 - i * .85 if t > 0 and t < KR0 / KV then table.insert(l, KR0 - t * KV) end end return l, n end

function B.start(N)
	G, kot, Be, N_ = N.G, N.kot, N.Be, N
	local poc, obrot, los, sypnij = N.poc, N.obrot, N.los, N.sypnij
	local u32 = function(k) return R.u32(R.hx(k)) end
	local cK = { u32(PAL.s2szcz), u32(PAL.s2szni), u32(PAL.s2szzl), u32(PAL.s2szzi), u32(PAL.s2szfi) } local cPA = u32(PAL.papier)
	local S, Bo = {}, nil
	local function odlamki(w, X, Y, n, v, a, b, a0) for k = 0, n - 1 do local u = (a0 or 0) + k / n * 2 * pi table.insert(poc, { typ = "s2odl", x = X + cos(u) * 1.4, y = Y + sin(u) * 1.4, z = 1, vx = cos(u) * v, vy = sin(u) * v, t = 0, dl = 2, dmg = Bo.sila(w, a, b), kto = w, r = .8 }) end end

	-- 1. zwykły atak: pióra spadają wachlarzem od lewej do prawej, potem z powrotem; za ostatnim jest już pusto
	function S.s2piora(w, dt, dx, dy, d, q, fa)
		if w.t < .32 then obrot(w, G.cel(w, dx, dy), 640 * dt) end
		if Bo.raz(w, "a", .32) then q.d.a = w.rot G.dzwiek("g_p4blask", .9, 1) for s = 0, fa - 1 do local st = s % 2 == 0 and 1 or -1 for i = 0, 7 do
			local a = w.rot + st * (i - 3.5) * 15 local t = .42 + s * .95 + i * .11
			Be.pas(w.x, w.y, a, 15, .78, t, Bo.sila(w, 22, 28), w, function() G.dzwiek("g_p4szklo", .5, 1.2 + i * .07) local x, y = G.kier(a) sypnij(w.x + x * 13, w.y + y * 13, .5, 4, SZK, 5) table.insert(poc, { typ = "s2pi" .. H.k16(a), x = w.x + x * 2, y = w.y + y * 2, z = 1.4, vx = x * 46, vy = y * 46, t = 0, dl = .28, dmg = 0, r = .01, kto = w }) end, { od = 1.6, kolor = cK[i % 5 + 1] })
		end end end
		if w.t > .45 + fa * .95 + .35 then Bo.wolny(w) end
	end
	-- 2. pomysł: trzy plamy światła, wołany kolor chroni, reszta areny błyska. W ostatniej fazie woła też "nie ten"
	function S.s2kolory(w, dt, dx, dy, d, q, fa)
		if w.t < .5 then Bo.skok(w, 0, .5, w.dx, w.dy, 3) end w.rot = 45
		if Bo.raz(w, "s") then B.zle, B.ile = 0, 0 q.d.a = los(0, 6.28) if (q.kn or 0) < 2 then q.kn = (q.kn or 0) + 1 H.baner("COLOUR CALL", "stand in the light he calls", PAL.s2szzl) end end
		local n = fa == 1 and 3 or 4 local T = ({ 2.2, 1.95, 1.75 })[fa] local i = floor((w.t - .8) / T)
		if w.t > .8 and i < n and Bo.raz(w, "k" .. i) then
			local nie = fa == 3 and i % 2 == 1 local k repeat k = g:NextInteger(1, 3) until k ~= q.d.k q.d.k = k if fa > 1 and i > 0 then q.d.a += los(.7, 2.4) end
			for j = 1, 3 do local a = q.d.a + (j + (fa > 1 and i or 0)) * 2.094 table.insert(poc, { typ = "s2pw" .. j, x = w.dx + cos(a) * 8.6, y = w.dy + sin(a) * 8.6, z = 0, t = 0, dl = T - .02, stoi = true, kto = w, fr = function(p) return floor(p.t * 8) % 4 end }) end
			table.insert(poc, { typ = (nie and "s2nk" or "s2wk") .. k, x = w.dx, y = w.dy, z = 8.6, t = 0, dl = T, stoi = true, kto = w })
			H.napis((nie and NAN or NAZ)[k], KOL[k]) G.dzwiek("g_p4gong", .9, .8 + k * .2)
		end
		if w.t > .8 + n * T + .1 then
			if (B.zle or 0) == 0 and (B.ile or 0) >= n then H.baner("PICTURE PERFECT!", "he cracks up", PAL.s2szzl) G.dzwiek("g_p4szklo", 1.2, .7) G.wstrzas(6) sypnij(w.x, w.y, 1.8, 24, SZK, 8) Bo.okno(w, 3.6, true) else Bo.wolny(w, .4) end
		end
	end
	-- 3. rozsypuje się i składa w innym oknie; światło skacze po oknach i zostaje w tym właściwym
	function S.s2rozbicie(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then G.dzwiek("g_p4szklo", .8, 1.4) if w.x ~= w.dx then q.d.x0 = true end end
		if Bo.raz(w, "b", .55) then
			w.pod = true G.dzwiek("rozbicie", 1.2, .9) G.wstrzas(6) sypnij(w.x, w.y, 2, 40, SZK, 11) odlamki(w, w.x, w.y, fa == 1 and 10 or 14, 11, 18, 23, los(0, 1)) q.okn = q.okn or 0
			q.d.k = g:NextInteger(1, 4) if q.d.k == q.ost then q.d.k = q.d.k % 4 + 1 end q.ost = q.d.k
			for k = 1, 4 do local x, y = G.kier(45 + k * 90) table.insert(poc, { typ = "s2okn", x = w.dx + x * 13.6, y = w.dy + y * 13.6, z = 0, t = 0, dl = 3.6, stoi = true, kto = w }) sypnij(w.dx + x * 13.6, w.dy + y * 13.6, 1.6, 8, { PAL.s2mur, PAL.s2murj }, 5) end
			if (q.rn or 0) < 2 then q.rn = (q.rn or 0) + 1 H.napis("WATCH THE WINDOWS", PAL.s2szzl) end
		end
		local n = fa == 1 and 8 or 11 local KR = fa == 3 and .13 or .16
		for i = 1, n do if q.d.k and Bo.raz(w, "l" .. i, .9 + i * KR) then
			local k = (q.d.k + (n - i) * 3) % 4 if k == 0 then k = 4 end local x, y = G.kier(45 + k * 90) local dl = i == n and 1.7 or KR
			table.insert(poc, { typ = "s2oknj", x = w.dx + x * 13.6 + .04, y = w.dy + y * 13.6 - .04, z = 0, t = 0, dl = dl, stoi = true, kto = w }) G.dzwiek("g_p4tik", .8, i == n and 1.8 or 1)
			if i == n then local X, Y = w.dx + x * 11.6, w.dy + y * 11.6 q.d = {} w.x, w.y = X, Y q.X, q.Y = X, Y w.rot = 45 Bo.stan(w, "s2sklada") return end
		end end
	end
	function S.s2sklada(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then w.pod = nil q.hp0 = w.hp Be.strefa(w.x, w.y, 6, 1.6, Bo.sila(w, 32, 39), w, function(x, y) G.dzwiek("g_p4szklo", 1.2, .8) G.wstrzas(6) G.krag(x, y, 7, .5) odlamki(w, x, y, fa == 3 and 16 or 12, 10, 18, 23) end, cK[3]) end
		if Bo.raz(w, "k" .. floor(w.t * 7)) then G.dzwiek("g_p4brzdek", .5, .8 + w.t * .6) local a = los(0, 6.28) sypnij(w.x + cos(a) * 2, w.y + sin(a) * 2, .5, 3, SZK, 3) end
		if w.t < 1.55 and w.hp < q.hp0 - w.mhp * .011 then
			for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end
			H.baner("SHATTERED!", "some assembly required", PAL.s2szzl) G.dzwiek("rozbicie", 1.2, 1.1) G.wstrzas(8) sypnij(w.x, w.y, 2, 34, SZK, 10) Bo.okno(w, 3.4, true) return
		end
		if w.t > 1.9 then q.okn = (q.okn or 0) + 1 if fa == 3 and q.okn % 2 == 1 then Bo.stan(w, "s2rozbicie") else Bo.wolny(w, .3) end end
	end
	-- 4. rzuca rozetę na środek: złote koła zbiegają się z brzegów do środka i trzeba się przez nie przeturlać (liczy to B.krok); z góry sypie się szkło
	function S.s2rozeta(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") and (q.on or 0) < 2 then q.on = (q.on or 0) + 1 H.napis("ROLL THROUGH THE RINGS", PAL.s2szzl) end
		if w.t < .45 then obrot(w, G.cel(w, dx, dy), 400 * dt) end
		if Bo.raz(w, "r", .7) then G.dzwiek("g_gong", 1, 1.5) G.dzwiek("rzut", 1, .7) end
		local n = fa + 2 local kon = 1 + (n - 1) * .85 + KR0 / KV
		for i = 0, n - 1 do if Bo.raz(w, "g" .. i, 1 + i * .85) then G.dzwiek("g_p4blask", .8, .8 + i * .1) if fa > 1 or i % 2 == 0 then for k = 0, fa do local X, Y = kot.x + G.zx(w, .5) + (k > 0 and los(-5, 5) or 0), kot.y + G.zy(w, .5) + (k > 0 and los(-5, 5) or 0) Be.strefa(X, Y, 1.7, .8, Bo.sila(w, 20, 25), w, function(x, y) sypnij(x, y, 1, 9, SZK, 6) G.dzwiek("g_p4szklo", .5, 1.3) end, cK[k + 1]) table.insert(poc, { typ = "s2odl", x = X, y = Y, z = 11, X0 = X, Y0 = Y, X = X, Y = Y, spad = 11, t = 0, dl = .8, kto = w }) end end end end
		if w.t > .8 and w.t < kon - 1 then if d > 6 then N.idz(w, dx, dy, 2.6, dt) end obrot(w, G.cel(w, dx, dy), 120 * dt) end
		if w.t > kon + .1 then Bo.wolny(w, .4) end
	end
	-- 5. od 66%: biały promień przechodzi przez niego i rozszczepia się na trzy, które rozjeżdżają się na boki
	function S.s2pryzmat(w, dt, dx, dy, d, q, fa)
		local n = fa == 3 and 3 or 2 local T = fa == 3 and 2.15 or 2.4 local i = floor(w.t / T) local e = w.t - i * T
		if i >= n then if w.t > n * T + .2 then Bo.wolny(w, .4) end return end
		if e < .3 then obrot(w, G.cel(w, dx, dy), 700 * dt) end
		if e >= .3 and Bo.raz(w, "a" .. i) then
			local x, y = G.kier(w.rot) local a = math.atan2(y, x) Be.pas(w.x, w.y, w.rot, 22, .9, .62, Bo.sila(w, 32, 39), w, function() G.wstrzas(4) G.dzwiek("g_p4blask", 1.2, .7) end, { od = 1.6, kolor = cPA })
			for k = -1, 1 do Be.promien({ x = w.x, y = w.y, a = a + k * .1, da = k * (fa == 3 and 1.35 or 1.15), od = 2, za = 22, uprz = .62, dl = T - 1.05, sz = .34, dmg = Bo.sila(w, 24, 30), kto = w, kol = k == 0 and 3 or 1 }) end
			G.dzwiek("g_wdech", .8, 1.4)
		end
	end
	-- 6. od 33%: szklane gołębie siadają dookoła areny i jeden po drugim przelatują przez kotka
	function S.s2golebie(w, dt, dx, dy, d, q, fa)
		if w.t < .5 then Bo.skok(w, 0, .5, w.dx, w.dy, 3) end w.rot = 45 local n, KR, T0 = 12, .36, 1.1
		if Bo.raz(w, "a", .4) then q.d.k, q.d.g = g:NextNumber() < .5 and 1 or -1, {} local a0 = los(0, 6.28) H.napis("BIRDS OF PANE", PAL.s2szzl) for i = 0, n - 1 do local a = a0 + q.d.k * i / n * 2 * pi local X, Y = w.dx + cos(a) * 15.6, w.dy + sin(a) * 15.6 q.d.g[i] = { X, Y } table.insert(poc, { typ = "s2gos", x = w.dx, y = w.dy, z = 4, X0 = w.dx, Y0 = w.dy, X = X, Y = Y, t = 0, dl = .55, kto = w }) end G.dzwiek("g_skrzydelka", 1.2, 1) end
		if q.d.g and Bo.raz(w, "s", .95) then for i = 0, n - 1 do local p = q.d.g[i] table.insert(poc, { typ = "s2gos", x = p[1], y = p[2], z = 0, t = 0, dl = T0 - .95 + i * KR + .46, stoi = true, kto = w, fr = function(p_) return floor(p_.t * 4 + i) % 2 end }) end end
		for i = 0, n - 1 do local p = q.d.g and q.d.g[i] if p then
			local t = T0 + i * KR
			if Bo.raz(w, "c" .. i, t) then local X, Y = kot.x + G.zx(w, .3), kot.y + G.zy(w, .3) p[3] = G.kat(X - p[1], Y - p[2]) Be.pas(p[1], p[2], p[3], 30, .5, .46, 0, w, nil, { od = .6, kolor = cK[i % 5 + 1] }) end
			if p[3] and Bo.raz(w, "l" .. i, t + .46) then local x, y = G.kier(p[3]) table.insert(poc, { typ = "s2go" .. H.k8(p[3]), x = p[1], y = p[2], z = 1.2, vx = x * 25, vy = y * 25, t = 0, dl = 1.25, dmg = Bo.sila(w, 21, 26), kto = w, r = .85 }) G.dzwiek("g_skrzydelka", .7, 1.4) end
		end end
		if w.t > T0 + n * KR + 1 then Bo.wolny(w, .6) end
	end

	Bo = H.boss(N, B.RU, "s2wit", {
		S = S, za = "s2piora", popis = { { "s2kolory", "s2rozbicie", "s2rozeta" }, { "s2pryzmat", "s2kolory", "s2rozeta", "s2rozbicie" }, { "s2golebie", "s2kolory", "s2pryzmat", "s2rozbicie", "s2rozeta" } }, przest = "s2p3prz",
		v = 4.8, od = 3, do_ = 6, odp = { .75, .6, .45 },
		faza = function(w, fa, q) odlamki(w, w.x, w.y, 16, 9, 18, 23) G.dzwiek("g_p4szklo", 1.3, .7) end,
	})
	B.Bo = Bo
end

-- ---------- kolory i koła: u każdego gracza osobno ----------
local wo = { kolo = 0 }
function B.czysc() wo.kolo = 0 B.pad = nil end
function B.krok(dt)
	if not G then return end
	local w = H.szukaj(G, "s2wit") if not w or w.hp <= 0 or w.czeka then return end
	local zyje = kot.hp > 0 and not kot.scena
	for _, p in Be.poc do local r = p.typ:sub(1, 4) if (r == "s2wk" or r == "s2nk") and p.dl and p.t > p.dl - .05 and not p.byl then
		p.byl = true local k = tonumber(p.typ:sub(5)) local ok = false
		for _, u in Be.poc do if u.typ:sub(1, 4) == "s2pw" then if (kot.x - u.x) ^ 2 + (kot.y - u.y) ^ 2 < (RP + .3) ^ 2 and ((tonumber(u.typ:sub(5)) == k) == (r == "s2wk")) then ok = true end end end
		G.krag(w.dx, w.dy, 18, .5) G.krag(w.dx, w.dy, 9, .4) G.dzwiek("g_p4blask", 1.2, .9) for i = 0, 11 do local a = i * .524 N_.sypnij(w.dx + cos(a) * 12, w.dy + sin(a) * 12, 2.6, 3, { KOL[k], PAP }, 5) end
		if ok then B.ile = (B.ile or 0) + 1 if zyje then G.dzwiek("exp", .6, 1.4) N_.sypnij(kot.x, kot.y, .8, 8, { KOL[k], PAP }, 5) end
		elseif zyje then B.zle = (B.zle or 0) + 1 if (kot.niet or 0) <= 0 then local x, y = kot.x - w.x, kot.y - w.y local l = max(.1, sqrt(x * x + y * y)) G.boli((B.Bo and B.Bo.sila or N_.sila)(w, 25, 31), x / l, y / l, 10, w) G.wstrzas(5) end end
	end end
	wo.kolo = max(0, wo.kolo - dt)
	if w.stan == "s2rozeta" and zyje and wo.kolo <= 0 and kot.niet <= 0 and kot.anim ~= "zryw" then local x, y = kot.x - w.dx, kot.y - w.dy local d = sqrt(x * x + y * y) for _, r in kola(w) do if r > 1.2 and abs(d - r) < .6 then wo.kolo = .6 G.boli((B.Bo and B.Bo.sila or N_.sila)(w, 24, 30), -x / max(.1, d), -y / max(.1, d), 9, w) break end end end
end
function B.podloga(ekran, O)
	if not G then return end
	local w = H.szukaj(G, "s2wit") if not w or w.hp <= 0 or w.czeka then return end
	if w.stan == "s2kolory" then
		local czas = w.t local wol, nie for _, p in Be.poc do local r = p.typ:sub(1, 4) if r == "s2wk" or r == "s2nk" then wol, nie = tonumber(p.typ:sub(5)), r == "s2nk" end end
		-- posadzka przygasa, żeby kolory plam nie mieszały się z rozetą
		do local X, Y = ekran(w.dx, w.dy) O.krag(X, Y, 17.5, min(.8, czas * 1.6), O.c(PAL.s2dach)) end
		for _, p in Be.poc do if p.typ:sub(1, 4) == "s2pw" then local k = tonumber(p.typ:sub(5)) local X, Y = ekran(p.x, p.y) O.krag(X, Y, RP, 1, O.c(KOL[k])) O.krag(X, Y, RP - .35, 0, O.c(PAP)) if wol and (wol == k) ~= nie then O.krag(X, Y, RP + .25 + abs(sin(czas * 7)) * .35, 0, O.c(PAP)) end
			-- snop światła od księcia do plamy
			H.odcinek(ekran, w.x, w.y, p.x, p.y, .12, .5, O.c(KOL[k])) end end
	elseif w.stan == "s2rozeta" and w.t > .7 then
		local X, Y = ekran(w.dx, w.dy) local l, n = kola(w)
		if w.t < 1 then O.krag(X, Y, KR0, 0, O.c(PAL.s2szzl)) end O.krag(X, Y, 1.1, .5, O.c(PAL.s2szzl))
		for _, r in l do if r > .6 then O.krag(X, Y, r, 0, O.c(ZLO)) O.krag(X, Y, max(.3, r - .3), 0, O.c(PAP)) O.krag(X, Y, max(.3, r - .55), 0, O.c(ZLO)) for i = 0, 11 do local a = i * pi / 6 + r * .12 H.pasek(ekran, w.dx, w.dy, a, max(.3, r - .5), r, .5, 1, O.c(KOL[i % 3 + 1])) end end end
	end
end
function B.duszki(dodaj, duszek, czas) if B.pad then local p = B.pad dodaj(duszek("s2kolo" .. p[1], M.kolo, p[1]), { x = p[2], y = p[3] }, p[4] or 0) end end

-- ---------- scenki ----------
-- Szkiełka wpadają przez okno i składają się w kota. Za głową zaskakuje rozeta: ting. Poprawia monokl.
B.SCENKI.s2wit = { dl = 5.2, im = 3.5, f = function(w, t, N)
	local G_ = N.G w.fazaB, w.rot, w.stan = 1, 45, "scena" w.wol = nil w.x, w.y, w.z = w.dx, w.dy, 0
	if t < 1.7 then
		local e = t / 1.7 w.z = 5 * (1 - e) w.an, w.fr = "rozpad", e < .35 and 3 or e < .65 and 2 or e < .9 and 1 or 0 if N.raz("s" .. floor(t * 9)) then G_.dzwiek("g_p4brzdek", .5, .8 + t * .5) local a = t * 7 N.pyl(w.x + cos(a) * 3, w.y + sin(a) * 3, .8, 4, SZK, 3, 2) end
	elseif t < 2.5 then w.an, w.fr = "rozeta", 2 if N.raz("cl") then G_.dzwiek("g_p4klik", 1, .8) G_.wstrzas(2) end
	elseif t < 3.75 then w.an, w.fr = "stoi", t < 2.9 and 3 or floor(t * 4) % 3 if N.raz("ti") then G_.dzwiek("g_p4gong", 1.1, 1.8) G_.dzwiek("g_p4blask", 1, 1.2) G_.krag(w.x, w.y, 6, .5) N.pyl(w.x, w.y, 1.6, 20, { ZLO, PAP, PAL.s2szzl }, 6, 4) end
	else N.ryk(w, "ryk", 1.2) w.stan, w.an, w.fr = "scena", "ryczy", floor(t * 9) % 4 if N.raz("r2") then N.pyl(w.x, w.y, 3, 40, SZK, 10, 2) end end
end }
-- Cały w rysach próbuje się nie ruszać. Odpada jedno szkiełko: tink. A potem wszystkie. Zostaje rozeta, która kręci się jak moneta.
B.SMIERC = { s2wit = { dl = 5, tempo = .35, cicho = true, f = function(w, t, N)
	local G_ = N.G w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45 B.pad = nil
	if t < 1 then w.an, w.fr = "oglusz", floor(t * 7) % 4
	elseif t < 2.3 then w.an, w.fr = "rozpad", 0 if t > 1.6 and N.raz("t") then G_.dzwiek("g_p4brzdek", 1, 2) N.pyl(w.x, w.y, .4, 2, SZK, 3, 3) H.napis("TINK.", PAP) end
	elseif t < 2.9 then w.an, w.fr = "rozpad", t < 2.42 and 1 or t < 2.6 and 2 or 3 if N.raz("b") then G_.dzwiek("rozbicie", 1.4, .8) G_.dzwiek("g_p4szklo", 1.2, .6) G_.wstrzas(10) N.pyl(w.x, w.y, 2.4, 60, SZK, 12, 2) end B.pad = { 0, w.x, w.y, 1.6 * max(0, 1 - (t - 2.3) / .3) }
	else
		w.nic = true local e = min(1, (t - 2.9) / .8) B.pad = { t < 3.7 and floor(t * 12) % 4 or t < 4.55 and 4 + min(3, floor((t - 3.7) / .22)) or 8, w.x + e * 2.4, w.y + e * 2.4, 0 }
		if t > 3.7 and t < 4.6 and N.raz("m" .. floor((t - 3.7) * (8 + t * 2))) then G_.dzwiek("g_p4brzdek", .7, 1 + (t - 3.7) * .6) end if t > 4.6 and N.raz("k") then G_.dzwiek("g_p4gong", .7, 1.4) end
	end
end } }
-- klatki pocisków u gościa (H.rejestr w Sre1n)
B.FR = { s2gos = function(p) return p.t * 4 end }
return B
