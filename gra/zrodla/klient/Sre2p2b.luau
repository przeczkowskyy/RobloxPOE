--!native
--!optimize 2
-- QUASIMEOWDO: boss drugiego poziomu krainy BLACKBRIAR ABBEY. Wygląd jest w Sre2p2m.luau.
-- Zwykły atak: serce dzwonu na sznurze, DING blisko i DONG daleko. Pomysł: DZWONY spadają z wieży i zostają. Kto uderzy w dzwon pierwszy, ten ogłusza drugiego; kto stał pod spodem, musi się rozbujać i wyjść.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = require(script.Parent.Sre2p2m)
local B = { POC = M.POC, SCENKI = {}, RU = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZLO = PAL.papier, PAL.zloto
local g = Random.new()
local TRA, BRA, SZN = { PAL.s2trawac, PAL.s2trawaj, PAL.s2habj }, { PAL.s2braz, PAL.s2brazj, PAL.papier }, { PAL.s2pergc, PAL.s2perg }

B.T = {
	s2dzw = { n = "QUASIMEOWDO", boss = true, hp = 215000, bije = 2.5, exp = 520, zl = { 700, 930 }, r = 1.6, wys = 4.6, pas = 7, prog = 40, hoj = 6, od = 34, go = 60, re = 0, glos = { "g_borsuk", 1, .7 }, odr = 0, panc = 34, zyw = 16, kol = { PAL.s2dyw, PAL.s2kot, PAL.s2pergc, PAL.s2kotj } },
	s2bell = { n = "CRACKED BELL", hp = 5000, exp = 1, zl = { 1, 2 }, r = 1.05, wys = 2.6, pas = 3.6, prog = 9999, hoj = 1, od = 60, go = 90, re = 0, glos = { "g_dzwon", .4, 1.4 }, odr = 0, stoi = true, dud = true, kol = { PAL.s2braz, PAL.s2brazc, PAL.s2brazj } },
}
B.STANY = { "s2ser", "s2dzwony", "s2bieg", "s2tryk", "s2lina", "s2hust", "s2kuranty", "s2polnoc", "s2dysz", "s2p2prz", "s2ding" }
local LI0, LI1 = .95, 3.35 -- kiedy sznur zaczyna i kończy zamiatać; w ostatniej fazie wraca
M.WYG.s2dzw.st = {
	s2ser = function(w) local t = w.t return "ser", t < .28 and 0 or t < .55 and 1 or t < .8 and 2 or t < 1.2 and 3 or (w.fazaB or 1) > 1 and t < 1.75 and 4 or 1 end,
	s2dzwony = function(w) return "wola", w.t < .3 and 0 or w.t < .8 and 1 or 2 end,
	s2bieg = { "idzie", 8, tempo = 15 }, s2tryk = function(w) return "tryka", w.t < .5 and 0 or w.t < .75 and 1 or 2 end,
	s2lina = function(w) if w.t < .6 then return "wisi", floor(w.t * 6) % 4 elseif w.t < LI0 then return "wola", 0 end return "lina", floor(w.t * 14) % 4 end,
	s2hust = function(w) local e = w.t % 1.1 return "wisi", e < .5 and 1 or e < .75 and 0 or 2 end,
	s2kuranty = { "gra", 4, tempo = 6 }, s2polnoc = function(w) if w.t < .6 then return "wisi", floor(w.t * 6) % 4 end return "wola", (w.t - .6) % .5 < .2 and 1 or 0 end,
	s2dysz = { "dyszy", 4, tempo = 5 }, s2p2prz = { "ryczy", 4, tempo = 9 }, ryczy = { "ryczy", 4, tempo = 9 }, oglusz = { "oglusz", 4, tempo = 14 },
}
local G, kot, Be, N_
function B.start(N)
	G, kot, Be, N_ = N.G, N.kot, N.Be, N
	local poc, obrot, los, sypnij = N.poc, N.obrot, N.los, N.sypnij
	local u32 = function(k) return R.u32(R.hx(k)) end
	local cZL, cBR = u32(PAL.s2szzl), u32(PAL.s2brazj) local cKU = { u32(PAL.s2szcz), u32(PAL.s2szni), u32(PAL.s2szzl), u32(PAL.s2szzi) }
	local S, Bo = {}, nil
	local function dzwony(w) return Bo.sludzy(w, "s2bell") end
	local function lec(w, X, Y, dl, z) table.insert(poc, { typ = "s2serce", x = w.x, y = w.y, z = z or 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = dl, kto = w }) end

	-- 1. zwykły atak: DING tuż przed sobą, DONG tam, gdzie kotek odskoczył, a potem BONG dookoła miejsca, w które trafił
	function S.s2ser(w, dt, dx, dy, d, q, fa)
		if w.t < .14 or w.t > .56 and w.t < .7 then obrot(w, G.cel(w, dx, dy), 720 * dt) end
		if Bo.raz(w, "a", .1) then local x, y = G.kier(w.rot) Be.strefa(w.x + x * 2.4, w.y + y * 2.4, 2.9, .42, Bo.sila(w, 27, 34), w, function(X, Y) G.wstrzas(4) G.dzwiek("g_dzwon", 1, 1.5) G.dzwiek("uderzenie", .8, 1) sypnij(X, Y, 1.6, 12, TRA, 6) end) end
		if Bo.raz(w, "b", .68) then
			local l = min(9, max(4.6, d + .4)) local x, y = G.kier(w.rot) local X, Y = w.x + x * l, w.y + y * l q.d.bx, q.d.by = X, Y lec(w, X, Y, .5)
			Be.strefa(X, Y, 2.7, .5, Bo.sila(w, 30, 37), w, function(X_, Y_) G.wstrzas(6) G.dzwiek("g_dzwon", 1.2, .9) G.dzwiek("wielkie", .7, 1) sypnij(X_, Y_, 1.8, 16, TRA, 7) if fa > 1 then Be.fala(X_, Y_, 2.6, fa == 3 and 9 or 7, 8, Bo.sila(w, 18, 23), w, { kolor = cBR }) G.dzwiek("g_gong", .7, 1.2) end end)
			Be.pas(w.x, w.y, w.rot, max(1, l - 2.4), .3, .5, 0, w, nil, { od = 2 })
		end
		if w.t > (fa > 1 and 1.75 or 1.55) then Bo.wolny(w) end
	end
	-- 2. pomysł: ciągnie sznur i z wieży spadają pęknięte dzwony; potem biegnie walić w nie głową
	function S.s2dzwony(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "s") then G.dzwiek("g_drzewo", 1, .8) if (q.dn or 0) < 2 then q.dn = (q.dn or 0) + 1 H.baner("HIT THE BELL!", "before his head does, and when he is close", PAL.s2szzl) end end
		if Bo.raz(w, "a", .4) then
			G.dzwiek("g_lopot", 1, .8) local n = fa == 3 and 4 or 3 local a0 = los(0, 6.28)
			for i = 0, n - 1 do local X, Y = kot.x + G.zx(w, .7), kot.y + G.zy(w, .7) if i > 0 then local a = a0 + i / (n - 1) * 2 * pi X, Y = X + cos(a) * 7.5, Y + sin(a) * 7.5 end X, Y = Bo.wArenie(w, X, Y, 14.5)
				local dl = .95 + i * .14 table.insert(poc, { typ = "s2dzsp", x = X, y = Y, z = 16, X0 = X, Y0 = Y, X = X, Y = Y, spad = 18, t = 0, dl = dl, kto = w, fr = function(p) return floor(p.t * 9) % 4 end })
				Be.strefa(X, Y, 1.9, dl, Bo.sila(w, 22, 28), w, function(x, y) table.insert(poc, { typ = "s2bum", x = x, y = y, z = 0, t = 0, dl = .3, stoi = true, kto = w, fr = function(p) return min(3, floor(p.t * 14)) end }) Bo.postaw(w, "s2bell", x, y) G.wstrzas(5) G.dzwiek("g_dzwon", 1, .7 + i * .1) G.dzwiek("uderzenie", .8, .8) sypnij(x, y, 1.8, 14, TRA, 7) end)
			end
		end
		if w.t > 1.75 then Bo.stan(w, "s2bieg") q.ile = fa == 1 and 2 or 3 end
	end
	function S.s2bieg(w, dt, dx, dy, d, q, fa)
		local l = dzwony(w) if #l == 0 or (q.ile or 0) <= 0 or w.t > 3.6 then Bo.wolny(w, .3) return end
		local c = q.d.c if not c or c.hp <= 0 then local m = 1e9 for _, v in l do local r = (v.x - kot.x) ^ 2 + (v.y - kot.y) ^ 2 if v.stan ~= "s2ding" and r < m then m, c = r, v end end q.d.c = c if not c then Bo.wolny(w, .3) return end end
		local x, y = c.x - w.x, c.y - w.y local r = max(.1, sqrt(x * x + y * y)) w.rot = G.kat(x, y) w.faza += dt * 6
		if r > 2.3 then G.rusz(w, x / r * min(r, (fa == 3 and 9.5 or 8) * dt), y / r * min(r, (fa == 3 and 9.5 or 8) * dt)) else q.cel_ = c Bo.stan(w, "s2tryk") end
	end
	function S.s2tryk(w, dt, dx, dy, d, q, fa)
		local c = q.cel_ if not c or c.hp <= 0 or c.stan == "s2ding" then if w.t > .6 then Bo.stan(w, "s2bieg") end return end
		if Bo.raz(w, "a") then G.dzwiek("g_wdech", .9, .8) Be.strefa(c.x, c.y, 6.4, .62, Bo.sila(w, 30, 37), w, function(x, y) if c.hp <= 0 then return end Bo.usun(c, BRA) G.wstrzas(7) G.dzwiek("g_dzwon", 1.4, .6) G.dzwiek("g_gong", .8, .8) G.krag(x, y, 7, .5) q.ile = (q.ile or 1) - 1 end, cZL, "oglusz") end
		if w.t > 1.05 then Bo.stan(w, "s2bieg") end
	end
	-- dzwon na arenie: uderzony przez kotka dzwoni i ogłusza dzwonnika, gdy ten stoi blisko
	B.RU.s2bell = function(v, dt)
		v.t += dt local w = v.pan v.wiek = (v.wiek or 0) + dt
		if not w or w.hp <= 0 then Bo.usun(v, BRA) return end
		if v.stan == "s2ding" then if v.t > .8 then Bo.usun(v, BRA) end return end
		if v.hp < v.mhp then
			v.stan, v.t = "s2ding", 0 G.dzwiek("g_dzwon", 1.3, 1.1) G.krag(v.x, v.y, 7.5, .5) sypnij(v.x, v.y, 1.2, 14, BRA, 7)
			if (w.x - v.x) ^ 2 + (w.y - v.y) ^ 2 < 7.5 ^ 2 and not w.pod and w.stan ~= "oglusz" and w.stan ~= "s2p2prz" and w.stan ~= "s2polnoc" and w.stan ~= "s2hust" and w.stan ~= "s2lina" then
				for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end
				H.napis("DING DONG!", ZLO) G.wstrzas(6) G.dzwiek("g_gong", 1, 1.4) w.z = 0 Bo.okno(w, 3.4, true)
			end
		elseif v.wiek > 15 then Bo.usun(v, BRA) end
	end
	-- 3. przywiązuje sznur do słupka i biegnie z drugim końcem dookoła areny: trzeba się przeturlać pod sznurem
	function S.s2lina(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then
			q.d.k = g:NextNumber() < .5 and 1 or -1 q.d.a = math.atan2(kot.y - w.dy, kot.x - w.dx) + q.d.k * pi * .62 local x, y = w.dx + cos(q.d.a) * 16, w.dy + sin(q.d.a) * 16
			table.insert(poc, { typ = "s2pal", x = x, y = y, z = 0, t = 0, dl = fa == 3 and 6 or 3.7, stoi = true, kto = w }) G.dzwiek("drewno", 1, .8) H.napis("ROLL UNDER THE ROPE", PAL.s2szzl) for _, v in dzwony(w) do Bo.usun(v, BRA) end
		end
		local function na(e) local a = q.d.a + q.d.k * (.62 + e * (2 * pi - 1.24)) return w.dx + cos(a) * 15.4, w.dy + sin(a) * 15.4 end
		if w.t < .6 then local X, Y = na(0) Bo.skok(w, 0, .6, X, Y, 6) return end
		local e = min(1, max(0, (w.t - LI0) / (LI1 - LI0))) if fa == 3 and w.t > LI1 + .3 then e = max(0, 1 - (w.t - LI1 - .3) / 2.2) end
		if w.t >= LI0 then local X, Y = na(e) if abs(X - w.x) + abs(Y - w.y) > .01 then w.rot = G.kat(X - w.x, Y - w.y) end w.x, w.y, w.z = X, Y, 0 if Bo.raz(w, "k" .. floor(w.t * 7)) then G.dzwiek("krok", 1.4, .8) sypnij(X, Y, .5, 3, TRA, 4) end end
		if w.t > LI1 + (fa == 3 and 2.6 or 0) + .2 then Bo.wolny(w, .5) end
	end
	-- 4. huśta się na sznurze z wieży: raz w jedną, raz w drugą stronę; na końcu sznur pęka
	function S.s2hust(w, dt, dx, dy, d, q, fa)
		local n = fa == 3 and 5 or fa == 2 and 4 or 3 local C = 1.1 local i = floor(w.t / C) local e = w.t - i * C
		if i >= n then if Bo.raz(w, "x") then w.z = 0 G.dzwiek("g_trzask", 1.2, 1) G.dzwiek("wielkie", 1, .9) G.wstrzas(8) sypnij(w.x, w.y, 1.8, 24, SZN, 8) H.napis("SNAP!", PAL.s2szzl) Bo.okno(w, 2.7, true) end return end
		if Bo.raz(w, "p" .. i) then
			if i == 0 then for _, v in dzwony(w) do Bo.usun(v, BRA) end end
			local X, Y = kot.x + G.zx(w, .55), kot.y + G.zy(w, .55) local x, y = X - w.x, Y - w.y local l = max(.5, sqrt(x * x + y * y)) x, y = x / l, y / l local L = min(24, max(12, l * 1.9)) local tx, ty = Bo.wArenie(w, w.x + x * L, w.y + y * L, 15.5) x, y = tx - w.x, ty - w.y L = max(4, sqrt(x * x + y * y))
			q.d.s, q.d.k = { w.x, w.y, w.z or 0 }, { tx, ty } w.rot = G.kat(x, y) Be.pas(w.x, w.y, w.rot, L, 1.7, .74, Bo.sila(w, 31, 38), w, function() G.wstrzas(3) end, { od = 1, ef = "podrzut" }) G.dzwiek("g_drzewo", .8, 1.2)
		end
		local s, k = q.d.s, q.d.k if e < .5 then w.z = s[3] + (5.6 - s[3]) * min(1, e / .3) else if Bo.raz(w, "w" .. i) then G.dzwiek("g_lopot", 1.2, .8) end local u = min(1, (e - .5) / .5) u = u * u * (3 - 2 * u) w.x, w.y, w.z = s[1] + (k[1] - s[1]) * u, s[2] + (k[2] - s[2]) * u, max(.2, 5.6 * (2 * u - 1) ^ 2) end
	end
	-- 5. od 66%: cztery kolorowe dzwony grają melodię, a potem ćwiartki areny biją w tej samej kolejności
	function S.s2kuranty(w, dt, dx, dy, d, q, fa)
		local n = fa == 3 and 5 or 3 local T0, KR = .9, fa == 3 and .46 or .56 local T1 = T0 + n * KR + .45 local BI = fa == 3 and .78 or .9
		if w.t < .5 then Bo.skok(w, 0, .5, w.dx, w.dy, 4) end w.rot = 45
		if Bo.raz(w, "a", .5) then
			for _, v in dzwony(w) do Bo.usun(v, BRA) end q.d.m = {} for i = 1, n do local k repeat k = g:NextInteger(1, 4) until k ~= q.d.m[i - 1] q.d.m[i] = k end
			for k = 1, 4 do local x, y = G.kier(45 + k * 90) local X, Y = w.dx + x * 13.5, w.dy + y * 13.5 table.insert(poc, { typ = "s2ku" .. k, x = X, y = Y, z = 0, t = 0, dl = T1 + n * BI + .6 - .5, stoi = true, kto = w, fr = function() return (q.gra or 0) > G.czas() and q.graK == k and 1 + floor(G.czas() * 9) % 2 or 0 end }) sypnij(X, Y, 1.4, 10, TRA, 5) end
			H.napis("REMEMBER THE TUNE", PAL.s2szzl) G.dzwiek("uderzenie", 1, .8)
		end
		local TON = { 1.2, 1.5, 1.8, 1 }
		local function graj(k, dl) q.gra, q.graK = G.czas() + dl, k G.dzwiek("g_dzwon", 1.1, TON[k]) local x, y = G.kier(45 + k * 90) table.insert(poc, { typ = "s2nut" .. k, x = w.dx + x * 13.5, y = w.dy + y * 13.5, z = 5, vx = 0, vy = 0, t = 0, dl = dl, dmg = 0, r = .01, kto = w }) return x, y end
		if q.d.m then for i, k in q.d.m do
			if Bo.raz(w, "g" .. i, T0 + (i - 1) * KR) then local x, y = graj(k, KR * .9) Be.strefa(w.dx + x * 12, w.dy + y * 12, 3.4, KR * .8, 0, w, nil, cKU[k]) end
			if Bo.raz(w, "b" .. i, T1 + (i - 1) * BI) then graj(k, .5) Be.stozek(w.dx, w.dy, 45 + k * 90, 44, 18.5, .5, Bo.sila(w, 30, 37), w, function() G.wstrzas(5) G.dzwiek("g_gong", .8, TON[k]) local x, y = G.kier(45 + k * 90) for j = 1, 5 do sypnij(w.dx + x * j * 3.2, w.dy + y * j * 3.2, 2.4, 7, { PAL[({ "s2szcz", "s2szni", "s2szzl", "s2szzi" })[k]], PAP }, 7) end end, { kolor = cKU[k] }) end
		end end
		if w.t > T1 + n * BI + .1 then Bo.wolny(w, .5) end
	end
	-- 6. od 33%: PÓŁNOC. Dwanaście uderzeń; fale mają przerwę tam, gdzie pokazuje wskazówka, i przerwa idzie jak zegar. Potem nie ma już siły
	function S.s2polnoc(w, dt, dx, dy, d, q, fa)
		if w.t < .6 then Bo.skok(w, 0, .6, w.dx, w.dy, 5) if Bo.raz(w, "a") then for _, v in dzwony(w) do Bo.usun(v, BRA) end q.d.a = G.kat(kot.x - w.dx, kot.y - w.dy) q.d.k = g:NextNumber() < .5 and 1 or -1 H.baner("MIDNIGHT!", "follow the clock hand", PAL.s2szzl) end return end
		local i = floor((w.t - .6) / .5) if i < 12 then w.rot = q.d.a + q.d.k * ((w.t - .6) / .5) * 30 if Bo.raz(w, "u" .. i, .6 + i * .5 + .18) then G.dzwiek("g_dzwon", 1.1, .7) G.wstrzas(2) Be.fala(w.x, w.y, 1.6, 18, 10.5, Bo.sila(w, 14, 18), w, { rot = w.rot + 180, luk = 146, kolor = i % 2 == 0 and cZL or cBR }) end
		elseif w.t > 7.6 then H.napis("TWELVE... PHEW.", PAL.s2szzl) Bo.stan(w, "s2dysz") end
	end
	function S.s2dysz(w) if w.t > 3.4 then Bo.wolny(w, .3) end end

	Bo = H.boss(N, B.RU, "s2dzw", {
		S = S, za = "s2ser", popis = { { "s2dzwony", "s2lina", "s2hust" }, { "s2kuranty", "s2dzwony", "s2lina", "s2hust" }, { "s2polnoc", "s2dzwony", "s2kuranty", "s2hust", "s2lina" } }, przest = "s2p2prz",
		v = 5.4, od = 2.4, do_ = 4.6, odp = { .75, .6, .45 },
		stale = function(w, dt, dx, dy, d, q) if w.stan ~= "s2hust" and w.stan ~= "s2lina" and w.stan ~= "s2kuranty" and w.stan ~= "s2polnoc" and w.stan ~= "stoi" and w.stan ~= "idzie" then w.z = 0 end end,
		faza = function(w, fa, q) for i = 0, 2 do local a = i * 2.1 + 1 local X, Y = w.x + cos(a) * 5, w.y + sin(a) * 5 lec(w, X, Y, .6) Be.strefa(X, Y, 2.4, .6, Bo.sila(w, 18, 23), w, function(x, y) G.dzwiek("g_dzwon", .8, 1 + i * .2) sypnij(x, y, 1.4, 10, TRA, 6) end) end G.dzwiek("g_gong", 1.2, .8) end,
	})
	B.Bo = Bo
end

-- ---------- pod dzwonem i pod sznurem: u każdego gracza osobno ----------
B.zl = nil -- { t, x, y, k = ostatnia strona, ile } kotek pod dzwonem
local wo = { lina = 0 }
function B.czysc() B.zl, B.pad = nil, nil wo.lina = 0 end
local function slupek() for _, p in Be.poc do if p.typ == "s2pal" then return p end end return nil end
function B.krok(dt)
	local w = H.szukaj(G, "s2dzw") if not w or w.hp <= 0 or w.czeka then B.zl = nil return end
	local zyje = kot.hp > 0 and not kot.scena
	for _, p in Be.poc do if p.typ == "s2bum" and p.t < .1 and not B.zl and zyje and kot.anim ~= "zryw" and (p.x - kot.x) ^ 2 + (p.y - kot.y) ^ 2 < 2.3 then B.zl = { t = 2.6, x = p.x, y = p.y, k = 0, ile = 6, b = 0 } H.napis("ROCK LEFT AND RIGHT!", PAL.s2szzl) G.dzwiek("g_dzwon", 1, .6) end end
	local z = B.zl
	if z then
		z.t -= dt z.b = max(0, z.b - dt) kot.x, kot.y, kot.vx, kot.vy = z.x, z.y, 0, 0
		local s = (kot.rx or 0) + (kot.ry or 0) local k = s > .25 and 1 or s < -.25 and -1 or 0
		if k ~= 0 and k ~= z.k then z.k, z.ile, z.b = k, z.ile - 1, .18 G.dzwiek("g_dzwon", .5, 1.6) N_.sypnij(z.x, z.y, 1.2, 3, TRA, 3) end
		if z.t <= 0 or z.ile <= 0 or not zyje then
			B.zl = nil kot.niet = max(kot.niet or 0, .5) local a = math.atan2(w.dy - z.y, w.dx - z.x) kot.x, kot.y = z.x + cos(a) * 1.9, z.y + sin(a) * 1.9 G.dzwiek("g_pop", 1, .8) N_.sypnij(kot.x, kot.y, .8, 10, TRA, 6)
		end
	end
	wo.lina = max(0, wo.lina - dt)
	if w.stan == "s2lina" and w.t > LI0 and w.t < 6 and zyje and wo.lina <= 0 and kot.niet <= 0 and kot.anim ~= "zryw" then
		local p = slupek() if p then
			local x, y = w.x - p.x, w.y - p.y local l = max(.5, sqrt(x * x + y * y)) x, y = x / l, y / l local u, b = (kot.x - p.x) * x + (kot.y - p.y) * y, (kot.y - p.y) * x - (kot.x - p.x) * y
			if u > .6 and u < l - .8 and abs(b) < .62 then wo.lina = .7 G.boli((B.Bo and B.Bo.sila or N_.sila)(w, 27, 33), -y * (b > 0 and 1 or -1), x * (b > 0 and 1 or -1), 15, w, "podrzut") G.dzwiek("g_lopot", 1.2, 1.2) end
		end
	end
end

-- ---------- sznury i zegar ----------
local function sznur(dodaj, duszek, x0, y0, z0, x1, y1, z1, zw, co) local dx, dy, dz = x1 - x0, y1 - y0, z1 - z0 local n = max(2, floor(sqrt(dx * dx + dy * dy + dz * dz) / (co or .42))) for i = 0, n do local e = i / n local f = i % 2 dodaj(duszek("s2szn" .. f, M.sznur, f), { x = x0 + dx * e, y = y0 + dy * e }, max(.05, z0 + dz * e - sin(e * pi) * (zw or 0))) end end
function B.duszki(dodaj, duszek, czas)
	if B.pad and not (B.padW and B.padW.kona) then B.pad = nil end -- po scenie śmierci ucieka z areny, więc nie może na niej zostać
	if B.pad then local p = B.pad dodaj(duszek("be" .. p[1] .. p[2], M.POC[p[1]], p[2]), { x = p[3], y = p[4] }, p[5]) end
	if B.zl then local z = B.zl local f = z.b > 0 and (z.k > 0 and 1 or 3) or 0 dodaj(duszek("bes2dzk" .. f, M.pulapka, f), { x = z.x + .5, y = z.y - .5 }, 0) end
	local w = H.szukaj(G, "s2dzw") if not w or w.hp <= 0 then return end
	if w.stan == "s2lina" and w.t > .6 then local p = slupek() if p then sznur(dodaj, duszek, p.x, p.y, 1.1, w.x, w.y, 1.5, .4) end
	elseif w.stan == "s2hust" or w.stan == "s2polnoc" or w.stan == "s2lina" then sznur(dodaj, duszek, w.x, w.y, (w.z or 0) + 6.4, w.dx + (w.x - w.dx) * .3, w.dy + (w.y - w.dy) * .3, 20, 0, .55) end
end
function B.podloga(ekran, O)
	local w = H.szukaj(G, "s2dzw") if not w or w.hp <= 0 or w.czeka then return end
	if w.stan == "s2polnoc" and w.t > .5 and w.t < 7.2 then
		-- tarcza zegara i wskazówka
		local X, Y = ekran(w.dx, w.dy) local k, j = O.c(PAL.s2szzl), O.c(PAP) O.krag(X, Y, 15.6, 0, k) O.krag(X, Y, 15, 0, j)
		for i = 0, 11 do local a = i * pi / 6 H.pasek(ekran, w.dx, w.dy, a, 13, 14.8, i % 3 == 0 and .3 or .14, 1, i % 3 == 0 and k or j) end
		local x, y = G.kier(w.rot) local a = math.atan2(y, x) H.pasek(ekran, w.dx, w.dy, a, 1.4, 12.4, .3, 1, k, j) for s = -1, 1, 2 do local kx, ky = w.dx + x * 13.2, w.dy + y * 13.2 H.pasek(ekran, kx, ky, a + pi + s * .5, 0, 2.4, .28, 1, k) end
	elseif w.stan == "s2lina" and w.t > .6 then local p = slupek() if p then H.odcinek(ekran, p.x, p.y, w.x, w.y, w.t < LI0 and .5 or .16, w.t < LI0 and .45 or .8, O.c(w.t < LI0 and PAL.s2szcz or PAL.tusz)) end end
end

-- ---------- scenki ----------
-- Zjeżdża z wieży po sznurze, rozgląda się, ciągnie: BONG. Sam trzęsie się najbardziej.
B.SCENKI.s2dzw = { dl = 5, im = 3.4, f = function(w, t, N)
	local G_ = N.G w.fazaB, w.rot, w.stan = 1, 45, "scena" w.wol = nil w.x, w.y = w.dx, w.dy
	if t < 1.35 then w.z = 15 * (1 - t / 1.35) ^ 1.3 w.an, w.fr = "wisi", floor(t * 6) % 4 if N.raz("s" .. floor(t * 5)) then G_.dzwiek("g_drzewo", .5, 1.4 - t * .3) end
	elseif t < 2 then w.z = 0 w.an, w.fr = "stoi", t < 1.7 and 3 or 0 if N.raz("la") then G_.dzwiek("uderzenie", 1, .9) G_.wstrzas(4) N.pyl(w.x, w.y, 1.6, 16, TRA, 6) end
	elseif t < 2.5 then w.an, w.fr = "wola", 0
	elseif t < 2.75 then w.an, w.fr = "wola", 1 if N.raz("b") then G_.dzwiek("g_dzwon", 1.4, .5) G_.dzwiek("g_gong", 1, .6) G_.wstrzas(10) G_.krag(w.x, w.y, 12, .9) G_.krag(w.x, w.y, 7, .6) N.pyl(w.x, w.y, 6, 40, { PAL.s2trawaj, PAL.s2brazj, PAP }, 7, 1) end
	elseif t < 3.75 then w.an, w.fr = "oglusz", floor(t * 16) % 4 if N.raz("b2") then G_.dzwiek("g_dzwon", .8, .52) end
	else N.ryk(w, "ryk", 1.2) w.stan, w.an, w.fr = "scena", "ryczy", floor(t * 9) % 4 end
end }
-- Ciągnie ostatni raz, patrzy w górę... i największy dzwon spada na niego. Dzwon wstaje i na dwóch łapach odchodzi do domu.
B.SMIERC = { s2dzw = { dl = 4.9, tempo = .35, cicho = true, f = function(w, t, N)
	local G_ = N.G w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45 B.zl = nil
	B.pad, B.padW = nil, w -- dzwon rysuje B.duszki, bo pociski w scenie śmierci lecą wolniej
	if t < .8 then w.an, w.fr = "oglusz", floor(t * 12) % 4
	elseif t < 1.78 then
		w.an, w.fr = "wola", t < 1.05 and 0 or t < 1.3 and 1 or 2 if N.raz("c") then G_.dzwiek("g_drzewo", 1, 1) end
		if t > 1.2 then local e = (t - 1.2) / .58 B.pad = { "s2dzsp", floor(t * 9) % 4, w.x + .1, w.y - .1, 16 * (1 - e * e) } end
	elseif t < 4.8 then
		w.nic = true if N.raz("b") then G_.dzwiek("g_dzwon", 1.4, .5) G_.dzwiek("wielkie", 1, .8) G_.wstrzas(10) G_.krag(w.x, w.y, 9, .7) N.pyl(w.x, w.y, 2.4, 30, TRA, 9, 1) H.napis("BONG.", PAL.s2szzl) end
		if t < 2.8 then B.pad = { "s2dzk", t < 2.25 and 0 or floor(t * 9) % 4, w.x, w.y, 0 } else if N.raz("w") then G_.dzwiek("g_pop", 1, .8) end B.pad = { "s2dzn", floor(t * 9) % 4, w.x, w.y - (t - 2.8) * 5, 0 } if N.raz("k" .. floor(t * 4.5)) then G_.dzwiek("krok", 1.2, .8) G_.dzwiek("g_dzwon", .25, 1.3) end end
	else w.nic = true end
end } }
-- klatki pocisków u gościa (H.rejestr w Sre1n)
B.FR = { s2bum = function(p) return min(3, p.t * 14) end, s2ku = function() return 0 end }
return B
