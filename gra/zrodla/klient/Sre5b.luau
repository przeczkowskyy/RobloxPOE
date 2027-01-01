--!native
--!optimize 2
-- Główny boss Średniowiecza. Etap pierwszy: KING MEWLRIC THE MAD, szalony król na tronie, który sam chodzi. Etap drugi: THE KEEP, król zrośnięty z własnym zamkiem.
-- Król. Zwykły atak: tron tupie dwiema nogami naraz, potem dwiema drugimi; bezpiecznie jest po tej stronie, która jeszcze stoi.
-- Pomysł króla: ROZKAZY. Czapla rozwija zwój, nad tronem wisi obrazek: NO ROLLING, COME CLOSER, KEEP MOVING, ATTACK ME. Kto nie posłucha, po tego przychodzi nocna straż. Kto uderzy króla na jego własny rozkaz, zrzuca go z tronu.
-- Zamek. Zwykły atak: most zwodzony spada na kotka jak język i zaraz zatrzaskuje się z powrotem.
-- Pomysł zamku: OBLĘŻENIE. Trzy wieże chodzą razem z zamkiem i każda daje mu jeden atak: łucznicy, zupa, wirujący dach. Zburzona wieża zabiera swój atak na zawsze.
-- Wygląd: Sre5s.luau (król) i Sre5t.luau (zamek).
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local H = require(script.Parent.Sre5n)
local K = require(script.Parent.Sre5s)
local Z = require(script.Parent.Sre5t)
local W = require(script.Parent.Sre5m)
local sin, cos, abs, pi, max, min, floor, sqrt, atan2 = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.atan2
local PAP, ZL = PAL.papier, PAL.s5zlo
local KAM, MON, ISK, DYM, CZA, ZUP, DRE, DYW = { PAL.s5mur, PAL.s5murc, PAL.s5murj }, { PAL.s5zlo, PAL.s5zloj, PAL.s5zloc }, { PAL.s5ogi, PAL.s5ogj, PAP }, { PAL.s5kap, PAP, PAL.s5swi }, { PAL.s5fio, PAL.s5fioj, PAL.s5zloj }, { PAL.s5zie, PAL.s5ziej, PAL.s5ziec }, { PAL.s5dre, PAL.s5drej, PAL.s5swi }, { PAL.s5dyw, PAL.s5dywj, PAL.s5zlo }
local G_, N_, kot_, Be_, poc_ = nil, nil, nil, nil, nil

-- ---------- tempo i pozy ----------
local TR = { 1, .9, .8 } -- król: tempo tupania
local TUP, ILT = .8, { 2, 3, 4 } -- jedno tupnięcie i ile ich w fazie (od drugiej fazy ostatnie jest skokiem)
local ROZ = { 3.2, 2.8, 2.5 } -- ile trwa jeden rozkaz
local NAZ = { "NO ROLLING!", "COME CLOSER!", "KEEP MOVING!", "ATTACK ME!" }
local BLI = 5.4 -- jak blisko to blisko
local CDY, CPI = 2.5, .8 -- jeden dywan, jedna pieczęć
local MO = { 2, 1.75, 1.6 } -- zamek: jeden cykl mostu
local PIE = { .66, .6, .54 }
local BRA = { 1.9, 1.7, 1.45 }
K.WYG.s5krol.st = {
	s5roz0 = { "kaze", 2, tempo = 5 }, s5roz1 = { "kaze", 2, tempo = 3 }, s5roz2 = { "kaze", 2, tempo = 3 }, s5roz3 = { "kaze", 2, tempo = 3 }, s5roz4 = { "dumny", 2, tempo = 3 },
	s5dywan = function(w) local t = w.t % CDY return "dywan", t < .9 and 0 or t < 1.86 and 1 or 2 end,
	s5gward = { "kaze", 2, tempo = 6 }, s5piecz = function(w, czas) local t = (w.t - .3) % CPI return "pieczec", w.t > .3 and t > .62 and 2 or floor(czas * 6) % 2 end,
	s5rodeo = { "rodeo", 4, tempo = 12 }, s5przest = { "ryk", 4, tempo = 9 }, ryczy = { "ryk", 4, tempo = 9 }, oglusz = { "spadl", 2, tempo = 5 },
}
local function pozaTup(w)
	local fa = w.fazaB or 1 local c = TUP * TR[fa] local t = w.t - .3 if t < 0 then return "stoi", 0 end local i = floor(t / c) local u = t / c - i
	if fa > 1 and i >= ILT[fa] - 1 then return "hop", u < .28 and 0 or u < .74 and 1 or 2 end
	return "tup", ((i % 2 == 0) == (w.stan == "s5tupL") and 0 or 2) + (u < .74 and 0 or 1)
end
K.WYG.s5krol.st.s5tupL, K.WYG.s5krol.st.s5tupP = pozaTup, pozaTup
Z.WYG.s5zamcz.st = {
	s5most = function(w) local t = w.t % MO[w.fazaB or 1] return "most", t < .82 and 0 or t < 1.3 and 1 or t < 1.44 and 2 or 3 end,
	s5lucz = { "celuje", 2, tempo = 2 }, s5zupa = function(w) return "leje", w.t < .5 and 0 or 1 + floor(w.t * 3) % 2 end, s5bakr = function(w) return "rzuca", w.t < .5 and 0 or w.t < .74 and 1 or 2 end,
	s5piesc = function(w) local c = PIE[w.fazaB or 1] local i = floor(w.t / c) local u = w.t / c - i if i > 1 then return "oba", u < .8 and i < 3 and 0 or 1 end return "piesc", i * 2 + (u < .8 and 0 or 1) end,
	s5doma = function(w) return "skacze", w.t < .24 and 0 or w.t < .86 and 1 or 2 end, s5brama = { "goscinny", 2, tempo = 4 }, s5meble = { "meble", 4, tempo = 11 },
	s5przest = { "ryk", 4, tempo = 9 }, ryczy = { "ryk", 4, tempo = 9 }, oglusz = { "oglusz", 4, tempo = 5 },
}
local STANY = { "s5tupL", "s5tupP", "s5roz0", "s5roz1", "s5roz2", "s5roz3", "s5roz4", "s5dywan", "s5gward", "s5piecz", "s5rodeo", "s5przest", "s5most", "s5lucz", "s5zupa", "s5bakr", "s5piesc", "s5doma", "s5brama", "s5meble", "peka" }

local function boss() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "s5krol" or w.typ == "s5zamcz" then return w end end return nil end
local function ozdoba(typ, x, y, z, dl, op) local p = { wy = true, typ = typ, x = x, y = y, z = z or 0, t = 0, dl = dl, stoi = true, fr = function() return 0 end } for k, v in op or {} do p[k] = v end table.insert(poc_, p) return p end
local function frGwar(p) return p.t < (p.s5ud or .7) and floor(p.t * 8) % 2 or p.t < p.dl - 1.2 and 2 or 3 + floor(p.t * 3) % 2 end

-- ---------- rozkazy: każdy komputer pilnuje swojego kotka ----------
local Zk = { stan = nil, t = 0 }
local function straz(w)
	G_.dzwiek("g_goliat", 1.1, 1.2) G_.dzwiek("werbel", .8, 1.2) H.napis("GUARDS!", PAL.czerj)
	local x, y = kot_.x, kot_.y local a0 = math.random() * 180
	Be_.strefa(x, y, 2, .66, N_.sila(w, 24, 29), w, function(X, Y) G_.dzwiek("rzmiecz", 1.1, .7) G_.wstrzas(5) N_.sypnij(X, Y, 1.6, 14, KAM, 7) end)
	for i = 0, 1 do local r = a0 + i * 90 local u, v = G_.kier(r) Be_.pas(x - u * 5, y - v * 5, r, 10, .8, .86, N_.sila(w, 20, 24), w) end
	for i = 0, 3 do local r = a0 + i * 90 local u, v = G_.kier(r) ozdoba("s5gwar" .. H.k8(r), x - u * 5.4, y - v * 5.4, 0, 2.4, { fr = frGwar }) end
end
local function rozkazy(dt, w)
	local nr = w and w.hp > 0 and w.stan:sub(1, 5) == "s5roz" and tonumber(w.stan:sub(6)) or nil
	if nr == 0 then nr = nil end
	if not nr then Zk.stan = nil return end
	local dl = ROZ[w.fazaB or 1]
	if Zk.stan ~= w.stan then Zk.stan, Zk.t, Zk.stal, Zk.zle, Zk.hp, Zk.x, Zk.y = w.stan, 0, 0, false, w.hp, kot_.x, kot_.y H.napis(NAZ[nr], nr == 4 and PAL.s5ogj or ZL) G_.dzwiek("wiwat", .6, 1.5) G_.dzwiek("g_kruk", .7, 1.3) end
	Zk.t += dt
	local X, Y = Zk.x, Zk.y Zk.x, Zk.y = kot_.x, kot_.y
	if Zk.zle or kot_.hp <= 0 or (kot_.x - w.dx) ^ 2 + (kot_.y - w.dy) ^ 2 > 500 then return end
	if nr == 1 then Zk.zle = Zk.t > .8 and kot_.anim == "zryw"
	elseif nr == 2 then Zk.zle = Zk.t > dl - .12 and (kot_.x - w.x) ^ 2 + (kot_.y - w.y) ^ 2 > BLI * BLI
	elseif nr == 3 then if Zk.t > .9 and (kot_.x - X) ^ 2 + (kot_.y - Y) ^ 2 < (1.6 * dt) ^ 2 then Zk.stal += dt end Zk.zle = Zk.stal > .55
	elseif Zk.t > dl - .1 then Zk.zle = Zk.hp - w.hp < w.mhp * .006 end
	if Zk.zle then straz(w) end
end

local cZL, cPA, cDY, cDJ, cDC, cOK, cOKJ = O.c(ZL), O.c(PAP), O.c(PAL.s5dyw), O.c(PAL.s5dywj), O.c(PAL.s5dywc), O.c(PAL.s5okn), O.c(PAL.s5zloj)
local function dywany(f) for _, p in poc_ do if p.typ:sub(1, 7) == "s5dywan" then local r = tonumber(p.typ:sub(8)) or 0 local e = p.t < .24 and p.t / .24 or max(0, min(1, (p.dl - p.t) / .22)) f(p, r * 22.5, 1.6 + e * 14.4, p.t < .24 or p.dl - p.t < .22) end end end
local function krok(dt)
	if not G_ then return end
	local w = boss() rozkazy(dt, w)
	for _, p in poc_ do if not p.fr and p.typ:sub(1, 2) == "s5" then p.fr = p.typ:sub(1, 6) == "s5gwar" and frGwar or function(q) return floor(q.t * 9) % max(1, K.ILE[q.typ] or Z.ILE[q.typ] or 1) end end end
end
local function podloga(ekran)
	if not G_ then return end
	dywany(function(p, r, dl) local x, y = G_.kier(r) local a = atan2(y, x) H.pasek(ekran, p.x, p.y, a, 1.5, dl, 1.62, 1, cZL, cZL) H.pasek(ekran, p.x, p.y, a, 1.6, dl - .1, 1.34, 1, cDC, cDY) for i = 1, floor((dl - 1.6) / 2.4) do H.pasek(ekran, p.x + x * (i * 2.4 + .4), p.y + y * (i * 2.4 + .4), a + pi / 4, -.42, .42, .42, 1, cZL, cZL) end end)
	for _, p in poc_ do if p.typ == "s5swiat" then local X, Y = ekran(p.x, p.y) O.krag(X, Y, 1.9, 1, cOK) O.pierscien(X, Y, 1.9, 1, cOKJ) O.pierscien(X, Y, 1, 1, cZL) end end
	local w = boss() if not w or w.hp <= 0 then return end
	if w.stan == "s5roz2" then local X, Y = ekran(w.x, w.y) O.pierscien(X, Y, BLI, 1, cZL) O.pierscien(X, Y, BLI + .25, 1, cZL) O.pierscien(X, Y, BLI + 2.4 - floor(w.t % .8 * 5) * .6, 1, cPA) end
	if w.stan == "s5brama" then local x, y = G_.kier(w.rot) local a = atan2(y, x) H.pasek(ekran, w.x, w.y, a, 2.4, 9, 1.5, 1, cZL, cZL) H.pasek(ekran, w.x, w.y, a, 2.5, 8.9, 1.2, 1, cDC, cDY) end -- przed otwartą bramą leży dywan
end
local ZW = { s5roz1 = 1, s5roz2 = 2, s5roz3 = 3, s5roz4 = 4 }
local function duszki(dodaj, duszek, czas)
	local w = boss() if not w or w.hp <= 0 and not w.kona then return end
	if w.stan ~= "scena" and w.hp > 0 and kot_.hp > 0 then -- kotek za plecami bossa: widać chociaż jego ramkę z uszami
		local dx, dy = kot_.x - w.x, kot_.y - w.y local pr, go, zam = abs(dx + dy) * 15, (dy - dx) * 9, w.typ == "s5zamcz"
		if go > 14 and go < (zam and 185 or 125) and pr < (zam and 66 or 34) then local f = floor(czas * 3) % 2 dodaj(duszek("s5gdzie" .. f, Z.gdzie, f), { x = kot_.x + 13, y = kot_.y - 13 }, 13 * 18 / 16.5) end
	end
	local i = ZW[w.stan] if i then local f = floor(czas * 5) % 4 dodaj(duszek("bes5zwoj" .. i .. f, K.zwoj, i, f), { x = w.x + 3.3, y = w.y + 1.75 }, 3.9) end
	dywany(function(p, r, dl, jedzie) if jedzie then local x, y = G_.kier(r) local k, f = H.k8(r), floor(czas * 14) % 2 dodaj(duszek("s5rolka" .. k .. f, K.rolka, k, f), { x = p.x + x * dl, y = p.y + y * dl }, 0) end end)
end

local SCENKI, SMIERC, PRZEM = {}, {}, {}

-- ---------- etap pierwszy: król ----------
local function startKrola(N, RU)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, los, sypnij = N.obrot, N.gonKota, N.los, N.sypnij
	local cRO, cFI = O.c(PAL.s5dyw), O.c(PAL.s5fioj)
	local S, Bo = {}, nil

	-- 1. zwykły atak: lewe nogi, prawe nogi; od drugiej fazy na koniec skok wszystkimi czterema
	local function tup(w, dt, dx, dy, d, q, fa)
		local c, n, s0 = TUP * TR[fa], ILT[fa], w.stan == "s5tupL" and -1 or 1
		if w.t < .3 then obrot(w, G.cel(w, dx, dy), 520 * dt) if d > 4 then gonKota(w, dx, dy, 12, dt) end return end
		local t = w.t - .3
		for i = 0, n - 1 do if t > i * c and Bo.raz(w, "t" .. i) then
			if fa > 1 and i == n - 1 then
				Be.strefa(w.x, w.y, 5, c * .76, Bo.sila(w, 28, 34), w, function(X, Y) G.dzwiek("wielkie", .9, .8) G.dzwiek("rzmetal", .8, .7) G.wstrzas(9) sypnij(X, Y, 3, 26, KAM, 9) Be.fala(X, Y, 4.6, 14, 10, Bo.sila(w, 16, 20), w, { kolor = cZL }) end) G.dzwiek("zryw", .8, .7)
			else
				local r = w.rot + (i % 2 == 0 and s0 or -s0) * 90 G.dzwiek("g_drzewo", .7, .8)
				Be.stozek(w.x, w.y, r, 88, 7.6, c * .76, Bo.sila(w, 26, 32), w, function(X, Y) local x, y = G.kier(r) G.dzwiek("uderzenie", 1.2, .6) G.dzwiek("rzmetal", .7, .8) G.wstrzas(7) for k = -1, 1 do sypnij(X + x * 3 + y * k * 2.6, Y + y * 3 - x * k * 2.6, 1, 7, KAM, 7) end end)
			end
		end end
		if t > n * c + .1 then Bo.wolny(w) end
	end
	S.s5tupL, S.s5tupP = tup, tup

	-- 2. pomysł: rozkazy. Ostatni jest zawsze ten sam i zawsze jest głupi
	function S.s5roz0(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then
			w.rot = 45 G.dzwiek("wiwat", 1, 1.2) G.dzwiek("werbel", .7, 1.2) H.napis("ROYAL DECREE!", ZL)
			local l = { 1, 2, 3 } for i = 3, 2, -1 do local j = floor(los(1, i + .999)) l[i], l[j] = l[j], l[i] end q.ro = {} for i = 1, fa do table.insert(q.ro, l[i]) end table.insert(q.ro, 4)
			if (q.zr or 0) == 0 then q.ro = { 3, 4 } end q.zr = (q.zr or 0) + 1
			local dl = 1 + #q.ro * ROZ[fa] table.insert(poc, { wy = true, typ = "s5czyta", x = w.x + 3.2, y = w.y + 1.7, z = 0, t = 0, dl = dl, stoi = true, kto = w, fr = function(p) return p.t < .7 and floor(p.t / .24) or 1 + floor(p.t * 3) % 2 end })
		end
		if w.t > 1 then Bo.stan(w, "s5roz" .. table.remove(q.ro, 1)) end
	end
	local function dalejRoz(w, q) if q.ro and #q.ro > 0 then Bo.stan(w, "s5roz" .. table.remove(q.ro, 1)) else Bo.wolny(w, .4) end end
	-- bez turlania: poduszki lecą powoli, da się od nich po prostu odejść
	function S.s5roz1(w, dt, dx, dy, d, q, fa)
		for i = 0, 1 + min(1, fa - 1) do if Bo.raz(w, "p" .. i, .5 + i * .7) then local X, Y = Bo.wArenie(w, kot.x + G.zx(w, .4), kot.y + G.zy(w, .4), 17) G.dzwiek("szmata", .8, 1.3)
			table.insert(poc, { typ = "s5mebW1", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .95, kto = w, fr = function(p) return floor(p.t * 8) % 4 end })
			Be.strefa(X, Y, 1.9, .95, Bo.sila(w, 20, 25), w, function(u, v) G.dzwiek("uderzenie", .8, .9) G.wstrzas(4) sypnij(u, v, 1.4, 12, DRE, 7) end) end end
		if w.t > ROZ[fa] then dalejRoz(w, q) end
	end
	function S.s5roz2(w, dt, dx, dy, d, q, fa) if w.t > ROZ[fa] then dalejRoz(w, q) end end
	-- ruszaj się: podłoga goni po piętach
	function S.s5roz3(w, dt, dx, dy, d, q, fa)
		for i = 0, 4 do if Bo.raz(w, "k" .. i, .7 + i * .42) and .7 + i * .42 < ROZ[fa] - .5 then Be.strefa(kot.x, kot.y, 1.25, .56, Bo.sila(w, 16, 20), w, function(X, Y) G.dzwiek("rzmiecz", .6, 1.3) sypnij(X, Y, .8, 6, KAM, 6) end) end end
		if w.t > ROZ[fa] then dalejRoz(w, q) end
	end
	-- bij mnie: kto posłucha, zrzuca króla z tronu
	function S.s5roz4(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then q.d.hp = w.hp G.dzwiek("g_smiechM", .7, 1.6) end
		if q.d.hp - w.hp > w.mhp * .008 and w.t > .5 then
			G.dzwiek("g_piskK", 1.2, .9) G.dzwiek("rozpad", .9, 1.1) G.wstrzas(10) H.napis("NOT LIKE THAT!", ZL) sypnij(w.x, w.y, 2.4, 34, MON, 10) for i = #poc, 1, -1 do if poc[i].typ == "s5czyta" then table.remove(poc, i) end end
			w.hp = max(1, w.hp - w.mhp * .015) Bo.okno(w, 3.4) return
		end
		if w.t > ROZ[fa] then Bo.wolny(w, .5) end
	end

	-- 3. rozwija dywan pod łapy gościa, a potem go wyszarpuje
	function S.s5dywan(w, dt, dx, dy, d, q, fa)
		local n = fa == 1 and 2 or fa == 2 and 2 or 3 local i = floor(w.t / CDY) local t = w.t - i * CDY
		if i >= n then Bo.wolny(w, .5) return end
		if t < .28 then obrot(w, G.cel(w, dx + G.zx(w, .4), dy + G.zy(w, .4)), 720 * dt) return end
		local il = fa == 1 and { 0 } or i % 2 == 0 and { -22.5, 22.5 } or { -45, 0, 45 }
		if Bo.raz(w, "r" .. i) then
			w.rot = floor(w.rot / 22.5 + .5) * 22.5 G.dzwiek("g_wdech", .7, 1.3) local r0 = w.rot
			for k, b in il do local r = r0 + b Be.pas(w.x, w.y, r, 16, 1.6, .62, Bo.sila(w, 20, 25), w, function(X, Y)
				if k == 1 then G.dzwiek("szmata", 1.3, .7) G.dzwiek("g_turla", .7, 1.4) G.wstrzas(4) end table.insert(poc, { typ = "s5dywan" .. H.k16(r), x = X, y = Y, z = 0, t = 0, dl = CDY - .9 - .06, stoi = true, kto = w, fr = function() return 0 end })
			end, { od = 1.4, kolor = cRO }) end
			if (q.zd or 0) < 1 then q.zd = 1 H.napis("MIND THE RUG!", PAL.s5dywj) end
		end
		if t > 1.4 and Bo.raz(w, "s" .. i) then for k, b in il do Be.pas(w.x, w.y, w.rot + b, 16, 1.6, .54, Bo.sila(w, 20, 25), w, k == 1 and function(X, Y) G.dzwiek("szmata", 1.3, 1.2) G.dzwiek("rzut", 1, .7) G.wstrzas(6) for _, c in il do local x, y = G.kier(w.rot + c) for z = 3, 15, 3 do sypnij(X + x * z, Y + y * z, 1, 4, DYW, 6) end end end or nil, { od = 1.4, kolor = cRO, ef = "podrzut" }) end end
	end

	-- 4. nocna zmiana: straż staje kołem dookoła kotka i pcha halabardami po kolei, jak wskazówka zegara. Potem zasypia na stojąco
	function S.s5gward(w, dt, dx, dy, d, q, fa)
		local n, RU_ = 5 + fa, 6.2 obrot(w, G.cel(w, dx, dy), 300 * dt)
		local ob = fa > 1 and 2 or 1 local co = ({ .2, .17, .15 })[fa] local kon = .8 + ob * n * co + .5
		if Bo.raz(w, "a") then
			local X, Y = Bo.wArenie(w, kot.x + G.zx(w, .3), kot.y + G.zy(w, .3), 12.5) q.d.X, q.d.Y, q.d.a, q.d.k = X, Y, los(0, 6.28), los(0, 1) < .5 and 1 or -1 G.dzwiek("werbel", 1, 1) G.dzwiek("g_goliat", .9, 1.3) H.napis("CHANGING OF THE GUARD!", PAL.s5zelj)
			for i = 0, n - 1 do local a = q.d.a + q.d.k * i * 2 * pi / n local x, y = X + cos(a) * RU_, Y + sin(a) * RU_ sypnij(x, y, .8, 7, DYM, 5) table.insert(poc, { typ = "s5gwar" .. H.k8(G.kat(X - x, Y - y)), x = x, y = y, z = 0, t = 0, dl = kon + 1.5, stoi = true, kto = w, fr = function(p) if p.t > kon then return 3 + floor(p.t * 3) % 2 end for o = 0, ob - 1 do local u = p.t - (.8 + (o * n + i) * co) - .5 if u > 0 and u < .22 then return 2 end end return floor(p.t * 6 + i) % 2 end }) end
		end
		for j = 0, ob * n - 1 do if Bo.raz(w, "h" .. j, .8 + j * co) then
			local i = j < n and j or (2 * n - 1 - j) if ob == 2 and j >= n then i = (n - (j - n)) % n end local a = q.d.a + q.d.k * i * 2 * pi / n local x, y = q.d.X + cos(a) * RU_, q.d.Y + sin(a) * RU_
			Be.pas(x, y, G.kat(-cos(a), -sin(a)), 7.6, .85, .5, Bo.sila(w, 21, 26), w, function() G.dzwiek("rzmiecz", .7, 1 + j * .03) end, { od = .5 })
		end end
		if w.t > kon and Bo.raz(w, "z") then G.dzwiek("g_miech", .8, .5) end
		if w.t > kon + 1.1 then Bo.wolny(w, .3) end
	end

	-- 5. od 66%: ODRZUCONE. Wielka pieczęć spada raz za razem i zostawia lepki lak
	function S.s5piecz(w, dt, dx, dy, d, q, fa)
		local n = fa == 2 and 4 or 5 obrot(w, G.cel(w, dx, dy), 240 * dt)
		if Bo.raz(w, "n") then H.napis("DENIED! DENIED! DENIED!", PAL.czerj) G.dzwiek("g_smiechM", .8, .9) end
		for i = 0, n - 1 do if Bo.raz(w, "p" .. i, .3 + i * CPI) then
			local duza = i == n - 1 local k = duza and 1.5 or 1 local X, Y = Bo.wArenie(w, kot.x + G.zx(w, i % 2 == 0 and .45 or .1), kot.y + G.zy(w, i % 2 == 0 and .45 or .1), 16) local u = .7071
			Be.pas(X - u * 2.8 * k, Y - u * 2.8 * k, G.kat(1, 1), 5.6 * k, 1.35 * k, .64, Bo.sila(w, 26, 32), w, nil)
			table.insert(poc, { typ = duza and "s5pieczW" or "s5piecz", x = X, y = Y, z = 15, X0 = X, Y0 = Y, X = X, Y = Y, spad = 15, t = 0, dl = .64, kto = w, fr = function() return 0 end, po = function(a, b)
				G.dzwiek("uderzenie", 1.2, duza and .5 or .7) G.dzwiek("g_plusk", .7, .7) G.wstrzas(duza and 10 or 6) sypnij(a, b, 2 * k, 18, { PAL.czer, PAL.czerj, PAL.s5zlo }, 7) table.insert(poc, { wy = true, typ = duza and "s5pieczW" or "s5piecz", x = a, y = b, z = 0, t = 0, dl = .4, stoi = true, kto = w, fr = function() return 1 end })
				for e = -1, 1 do Be.kaluza(a + u * e * 1.7 * k, b + u * e * 1.7 * k, 1.15 * k, 2.4 + fa * .4, { dmg = 0, ef = "lep", kolor = O.c(PAL.czer) }) end
			end })
		end end
		if w.t > .3 + n * CPI + .4 then Bo.wolny(w, .4) end
	end

	-- 6. od 33%: tron ma dość. Bryka przez salę, zostawiając ślady po obu stronach, a na koniec zrzuca króla
	function S.s5rodeo(w, dt, dx, dy, d, q, fa)
		local e = q.d
		if Bo.raz(w, "a") then H.napis("BAD THRONE! SIT!", ZL) G.dzwiek("g_byk", 1.1, 1.2) e.l, e.i, e.t0 = {}, 0, .45 local x, y = w.x, w.y
			for k = 1, 3 do local X, Y = kot.x + G.zx(w, .5) + los(-1, 1), kot.y + G.zy(w, .5) + los(-1, 1) if k > 1 then local a = los(0, 6.28) X, Y = w.dx + cos(a) * 9, w.dy + sin(a) * 9 end local a = atan2(Y - y, X - x) X, Y = Bo.wArenie(w, X + cos(a) * 6, Y + sin(a) * 6, 15) table.insert(e.l, { x, y, X, Y }) x, y = X, Y end end
		local o = e.l[e.i + 1]
		if not o then
			if Bo.raz(w, "kon") then e.t1 = w.t G.dzwiek("g_byk", 1, 1.5) Be.strefa(w.x, w.y, 4.2, .7, Bo.sila(w, 28, 34), w, function(X, Y) G.dzwiek("wielkie", 1, .7) G.dzwiek("rozpad", .9, .9) G.wstrzas(11) sypnij(X, Y, 3, 34, MON, 10) end) end
			local u = min(1, (w.t - e.t1) / .7) w.z = 12 * u * (1 - u) if u >= 1 then w.z = 0 Bo.okno(w, 2.8) end return
		end
		-- drugi i trzeci bieg celuje w kotka dopiero wtedy, gdy rusza
		if Bo.raz(w, "c" .. e.i) and e.i > 0 then o[1], o[2] = w.x, w.y local a = atan2(kot.y + G.zy(w, .4) - w.y, kot.x + G.zx(w, .4) - w.x) o[3], o[4] = Bo.wArenie(w, kot.x + cos(a) * 6, kot.y + sin(a) * 6, 15.5) end
		local X, Y = o[3] - o[1], o[4] - o[2] local dl = max(.1, sqrt(X * X + Y * Y)) X /= dl Y /= dl local n = max(2, floor(dl / 1.9)) local v = 15
		if Bo.raz(w, "s" .. e.i) then w.rot = G.kat(X, Y) G.dzwiek("g_kroki", 1.1, .8) for k = 0, n do local s = k % 2 == 0 and 1 or -1 local a, b = o[1] + X * k * dl / n - Y * s * 1.85, o[2] + Y * k * dl / n + X * s * 1.85 Be.strefa(a, b, 1.5, .55 + k * dl / n / v, Bo.sila(w, 22, 27), w, function(u, z) G.dzwiek("uderzenie", .7, .8 + k * .03) G.wstrzas(3) sypnij(u, z, .9, 7, KAM, 6) end) end end
		local t = w.t - e.t0 - .1 if t > 0 then local u = min(1, t * v / dl) w.x, w.y, w.z = o[1] + X * dl * u, o[2] + Y * dl * u, abs(sin(t * 13)) * 1.1 if u >= 1 then e.i += 1 e.t0 = w.t + .22 w.z = 0 end end
	end

	Bo = H.boss(N, RU, "s5krol", {
		S = S, za = function(fa, q) if fa < 3 then return q.nr % 4 == 1 and "s5tupL" or "s5tupP" end return los(0, 1) < .5 and "s5tupL" or "s5tupP" end,
		popis = { { "s5roz0", "s5gward", "s5dywan" }, { "s5piecz", "s5roz0", "s5dywan", "s5gward" }, { "s5rodeo", "s5roz0", "s5gward", "s5piecz", "s5dywan" } },
		odp = { .7, .5, .35 }, v = 5, do_ = 4.2, start = function(q) q.zr = 0 end,
		faza = function(w, fa, q) if fa == 2 then H.napis("I SIGN THE LAWS HERE!", ZL) else H.napis("EVERYBODY IS FIRED!", PAL.czerj) end end,
	})
end

-- ---------- etap drugi: zamek ----------
local GDZIE, RW = { 62, -62, 180 }, 3.7 -- gdzie przy zamku chodzą wieże
local PADLA = { "ARCHERS' TOWER DOWN!", "SOUP TOWER DOWN!", "ROOF TOWER DOWN!" }
local function startZamku(N, RU)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, los, sypnij = N.obrot, N.gonKota, N.los, N.sypnij
	local cZU, cSW, cME = O.c(PAL.s5zie), O.c(PAL.s5okn), O.c(PAL.s5roz)
	local S, Bo = {}, nil
	local function moje(w) for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end for i = #poc, 1, -1 do if poc[i].kto == w then table.remove(poc, i) end end end
	for i = 1, 3 do RU["s5wiez" .. i] = function(v)
		local p = v.pan if not p or p.hp <= 0 or p.typ ~= "s5zamcz" then v.hp, v.umar, v.t = 0, true, 0 return end
		local x, y = G.kier(p.rot + GDZIE[i]) v.x, v.y, v.z = p.x + x * RW, p.y + y * RW, p.z + (p.stan == "idzie" and abs(sin(p.faza * .8 + i * 2)) * .5 or 0) v.kx, v.ky, v.rot, v.pod = 0, 0, 45, p.pod v.stan = v.hp < v.mhp * .5 and "peka" or "stoi"
	end end
	-- wieża padła: zamek traci jej atak i chwieje się; po trzeciej długo nie wie, co się stało
	local function wieze(w, q)
		for i = 1, 3 do local v = q.w[i] if v and (v.hp <= 0 or v.umar) then
			q.w[i] = nil q.ile -= 1 w.hp = max(1, w.hp - w.mhp * .035) G.wstrzas(13) G.dzwiek("rozpad", 1.3, .6) G.dzwiek("g_kamien", 1.1, .6) G.dzwiek("g_drzewopada", .9, .8) sypnij(v.x, v.y, 1.6, 44, KAM, 11) G.krag(v.x, v.y, 4, .5, cSW)
			for k = 0, 7 do local a = k * pi / 4 table.insert(poc, { wy = true, typ = "s5cegla", x = v.x, y = v.y, z = 3, X0 = v.x, Y0 = v.y, X = v.x + cos(a) * 5, Y = v.y + sin(a) * 5, t = 0, dl = .7, fr = function() return k % 4 end }) end
			H.napis(q.ile == 0 and "THE SIEGE IS WON!" or PADLA[i], ZL) q.chwieje = q.ile == 0 and 5 or 2
		end end
		if q.chwieje and not w.pod and w.z <= 0 and w.stan ~= "s5przest" then local dl = q.chwieje q.chwieje = nil moje(w) Bo.okno(w, dl) end
	end
	local function zastep(w, q, fa) q.za_ = (q.za_ or 0) + 1 Bo.stan(w, fa > 1 and q.za_ % 2 == 0 and "s5doma" or "s5piesc") end

	-- 1. zwykły atak: most zwodzony
	function S.s5most(w, dt, dx, dy, d, q, fa)
		local c = MO[fa] local i = floor(w.t / c) local t = w.t - i * c
		if i >= fa then Bo.wolny(w) return end
		if t < .32 then obrot(w, G.cel(w, dx + G.zx(w, .25), dy + G.zy(w, .25)), 620 * dt) if t < .26 and d > 6 then gonKota(w, dx, dy, 10, dt) end return end
		if Bo.raz(w, "m" .. i) then G.dzwiek("g_zebatka", 1, .7) local r = w.rot Be.pas(w.x, w.y, r, 10, 1.7, .5, Bo.sila(w, 30, 36), w, function(X, Y) local x, y = G.kier(r) G.dzwiek("drewno", 1.4, .4) G.dzwiek("wielkie", .8, .9) G.wstrzas(9) for k = 3, 9, 2 do sypnij(X + x * k, Y + y * k, 1.4, 6, DRE, 8) end end, { od = 2 }) end
		if t > .92 and Bo.raz(w, "z" .. i) then G.dzwiek("g_zebatka", .9, 1.3) local r = w.rot Be.pas(w.x, w.y, r, 9.4, 1.5, .42, Bo.sila(w, 20, 25), w, function(X, Y) G.dzwiek("drewno", 1.3, .7) G.dzwiek("rzmetal", 1, .7) G.wstrzas(6) end, { od = 2, ef = "podrzut" }) end
	end
	-- 2. wieża łuczników: reflektor łazi za kotkiem, a tam gdzie świeci, spadają strzały
	function S.s5lucz(w, dt, dx, dy, d, q, fa)
		if not q.w[1] then if w.t < .1 then zastep(w, q, fa) return end end
		obrot(w, G.cel(w, dx, dy), 90 * dt) local e, co = q.d, .5
		if Bo.raz(w, "a") then H.napis("ARCHERS! AIM AT THE LIGHT!", PAL.s5okn) G.dzwiek("g_trzask", .8, 1.2) e.s = {} for i = 1, fa > 1 and 2 or 1 do local a = los(0, 6.28) e.s[i] = { w.x + cos(a) * 5, w.y + sin(a) * 5 } end end
		for k = 0, 8 + fa do if Bo.raz(w, "s" .. k, .4 + k * co) then for i, s in e.s do
			local cx, cy = kot.x, kot.y if i == 2 then cx, cy = kot.x + G.zx(w, 1.1), kot.y + G.zy(w, 1.1) end local X, Y = cx - s[1], cy - s[2] local r = sqrt(X * X + Y * Y) local m = min(r, 2.9 + fa * .2) local nx, ny = s[1] + X / max(r, .1) * m, s[2] + Y / max(r, .1) * m
			table.insert(poc, { typ = "s5swiat", x = s[1], y = s[2], z = 0, X0 = s[1], Y0 = s[2], X = nx, Y = ny, t = 0, dl = co, kto = w, fr = function() return 0 end }) s[1], s[2] = nx, ny
			if q.w[1] then
				Be.strefa(nx, ny, 1.75, co + .1, Bo.sila(w, 17, 21), w, function(u, z) G.dzwiek("rzluk", .7, 1.1) sypnij(u, z, 1, 5, DRE, 5) for j = 0, 3 do local a = j * 1.6 + k table.insert(poc, { wy = true, typ = "s5strzT", x = u + cos(a) * .9, y = z + sin(a) * .9, z = 0, t = 0, dl = .6, stoi = true, kto = w, fr = function() return 1 end }) end end, cSW)
				for j = 0, 3 do local a = j * 1.6 + k table.insert(poc, { wy = true, typ = "s5strzT", x = nx + cos(a) * .9, y = ny + sin(a) * .9, z = 14, X0 = nx, Y0 = ny, X = nx, Y = ny, spad = 14, t = 0, dl = co + .1, kto = w, fr = function() return 0 end }) end
			end
		end end end
		if w.t > .4 + (9 + fa) * co + .3 then Bo.wolny(w, .4) end
	end
	-- 3. wieża z zupą: wylewa gar po kolei, od jednego boku do drugiego
	function S.s5zupa(w, dt, dx, dy, d, q, fa)
		if not q.w[2] and w.t < .1 then zastep(w, q, fa) return end
		local e = q.d if w.t < .3 then obrot(w, G.cel(w, dx, dy), 500 * dt) return end
		if Bo.raz(w, "a") then e.k = los(0, 1) < .5 and 1 or -1 e.r = w.rot H.napis("SOUP OF THE DAY!", PAL.s5ziej) G.dzwiek("g_babelki", 1.1, .8) end
		local n, co = 7, ({ .32, .28, .25 })[fa] local ob = fa == 3 and 2 or 1
		for j = 0, ob * n - 1 do if Bo.raz(w, "z" .. j, .5 + j * co + (j >= n and .5 or 0)) then
			local i = j < n and j or 2 * n - 1 - j local r = e.r + e.k * (-105 + i * 35) local x, y = G.kier(r) w.rot = r
			for k = 1, 3 do local X, Y = w.x + x * (2.6 + k * 2.8), w.y + y * (2.6 + k * 2.8) table.insert(poc, { wy = true, typ = "s5kzupa", x = w.x, y = w.y, z = 6, X0 = w.x + x * 2, Y0 = w.y + y * 2, X = X, Y = Y, t = 0, dl = .6, kto = w, fr = function(p) return floor(p.t * 9) % 2 end }) end
			Be.stozek(w.x, w.y, r, 19, 11.6, .62, Bo.sila(w, 24, 29), w, function(X, Y) G.dzwiek("g_plusk", 1, .8 + i * .05) if i % 2 == 0 then G.wstrzas(4) end for k = 1, 3 do local u, z = X + x * (2.6 + k * 2.8), Y + y * (2.6 + k * 2.8) sypnij(u, z, 1.1, 6, ZUP, 6) if k > 1 then Be.kaluza(u, z, 1.3 + k * .12, 2 + fa * .5, { dmg = N.sila(w, 6, 8), ef = "lep", kolor = cZU }) end end end, { od = 1.6, kolor = cZU })
		end end
		if w.t > .5 + ob * n * co + (ob - 1) * .5 + .8 then Bo.wolny(w, .5) end
	end
	-- 4. wieża z dachami: rzuca dachem, a ten kręci się jak bąk i goni kotka. Zwabiony w zamek, przewraca zamek
	function S.s5bakr(w, dt, dx, dy, d, q, fa)
		if not q.w[3] and w.t < .1 then zastep(w, q, fa) return end
		if w.t < .4 then obrot(w, G.cel(w, dx, dy), 420 * dt) end
		if Bo.raz(w, "a") then G.dzwiek("g_wdech", 1, .7) if (q.zb or 0) < 2 then q.zb = (q.zb or 0) + 1 H.napis("LURE IT INTO THE CASTLE!", PAL.s5dacj) end end
		if w.t > .56 and Bo.raz(w, "r") then
			local X, Y = Bo.wArenie(w, kot.x + G.zx(w, .4), kot.y + G.zy(w, .4), 15) if (X - w.x) ^ 2 + (Y - w.y) ^ 2 < 36 then local x, y = G.kier(w.rot) X, Y = Bo.wArenie(w, w.x + x * 6, w.y + y * 6, 15) end
			G.dzwiek("rzut", 1.2, .5) table.insert(poc, { typ = "s5bakL", x = w.x, y = w.y, z = 6, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .8, kto = w, fr = function(p) return floor(p.t * 14) % 4 end })
			Be.strefa(X, Y, 2.4, .8, Bo.sila(w, 25, 30), w, function(u, z) G.dzwiek("uderzenie", 1.1, .6) G.dzwiek("g_kamien", .9, .9) G.wstrzas(7) sypnij(u, z, 1.8, 18, KAM, 8) local v = Bo.postaw(w, "s5bak", u, z) if v then v.s5vx, v.s5vy, v.s5zy, v.s5hp = 0, 0, 0, v.hp end end)
		end
		if w.t > 1.7 then Bo.wolny(w, .4) end
	end
	RU.s5bak = function(v, dt, dx, dy, d)
		local p = v.pan v.t += dt if not p or p.hp <= 0 or p.typ ~= "s5zamcz" then v.hp, v.umar, v.t = 0, true, 0 return end
		v.s5zy = (v.s5zy or 0) + dt v.stan = "stoi" v.kx, v.ky = 0, 0 local vx, vy = v.s5vx or 0, v.s5vy or 0
		if v.hp < (v.s5hp or v.hp) then vx, vy = vx * .2 - dx / max(d, .1) * 9, vy * .2 - dy / max(d, .1) * 9 G.dzwiek("rzmetal", .7, 1.3) end v.s5hp = v.hp -- uderzony odskakuje
		vx += dx / max(d, .1) * 11 * dt vy += dy / max(d, .1) * 11 * dt local s = sqrt(vx * vx + vy * vy) if s > 6.8 then vx, vy = vx / s * 6.8, vy / s * 6.8 end
		local ox, oy = v.x + vx * dt - p.dx, v.y + vy * dt - p.dy if ox * ox + oy * oy > 290 then vx, vy = -vx * .7, -vy * .7 end
		v.s5vx, v.s5vy = vx, vy v.x += vx * dt v.y += vy * dt v.s5cd = max(0, (v.s5cd or 0) - dt)
		if d < 1.7 and v.s5cd <= 0 then v.s5cd = .9 G.boli(Bo.sila(p, 17, 21), dx / max(d, .1), dy / max(d, .1), 11, p) G.dzwiek("rzmetal", .9, .9) v.s5vx, v.s5vy = -vx * .6, -vy * .6 end
		if floor(v.t * 9) ~= floor((v.t - dt) * 9) then sypnij(v.x, v.y, .4, 2, KAM, 4) if floor(v.t * 3) ~= floor((v.t - dt) * 3) then G.dzwiek("g_turla", .4, 1.8) end end
		local X, Y = v.x - p.x, v.y - p.y
		if v.s5zy > 1.7 and X * X + Y * Y < 12.5 and not p.pod and p.z <= 0 and p.stan ~= "s5przest" and p.stan ~= "oglusz" then
			H.napis("BONK!", ZL) G.dzwiek("g_dzwon", 1.3, .7) G.dzwiek("wielkie", 1, .8) G.wstrzas(13) p.hp = max(1, p.hp - p.mhp * .02) moje(p) Bo.okno(p, 3) Bo.usun(v, KAM) sypnij(v.x, v.y, 1.6, 34, KAM, 11) return
		end
		if v.s5zy > 7.5 then G.dzwiek("g_kamien", .8, .8) Bo.usun(v, KAM) end
	end
	-- 5. pięści: lewa, prawa, a potem obie i fala po całej sali
	function S.s5piesc(w, dt, dx, dy, d, q, fa)
		local c = PIE[fa] if w.t < .2 then obrot(w, G.cel(w, dx, dy), 520 * dt) if d > 5 then gonKota(w, dx, dy, 10, dt) end return end
		for i = 0, 1 do if Bo.raz(w, "p" .. i, .2 + i * c - .15) then local x, y = G.kier(w.rot + (i == 0 and -34 or 34)) Be.strefa(w.x + x * 4.4, w.y + y * 4.4, 3, c * .82 + (i == 0 and -.05 or .1), Bo.sila(w, 27, 33), w, function(X, Y) G.dzwiek("uderzenie", 1.3, .5) G.dzwiek("g_kamien", .8, .9) G.wstrzas(8) sypnij(X, Y, 2, 20, KAM, 9) end) end end
		for i = 0, fa == 1 and 0 or 1 do if Bo.raz(w, "f" .. i, 2.8 * c + i * .75) then G.dzwiek("wielkie", 1.1, .7) G.wstrzas(11) sypnij(w.x, w.y, 4, 30, KAM, 10) Be.fala(w.x, w.y, 2.4, 18, 10.5, Bo.sila(w, 21, 26), w, { kolor = cSW }) end end
		if w.t > 2.8 * c + (fa == 1 and .7 or 1.5) then Bo.wolny(w, .5) end
	end
	-- 6. od 66%: GODZINY OTWARCIA. Wskakuje na środek, otwiera bramę w losową stronę i wali we wszystko poza swoją wycieraczką
	function S.s5doma(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then G.dzwiek("g_kroki", 1.1, .5) H.napis("OPEN HOUSE! RUN TO THE GATE!", ZL) Be.strefa(w.dx, w.dy, 4.8, .86, Bo.sila(w, 28, 34), w, function(X, Y) G.dzwiek("wielkie", 1.2, .6) G.wstrzas(13) sypnij(X, Y, 4, 40, KAM, 11) end) end
		if w.t > .24 then w.pod = nil if Bo.skok(w, .24, .62, w.dx, w.dy, 5) and w.t > 1.1 then q.og = nil Bo.stan(w, "s5brama") end end
	end
	function S.s5brama(w, dt, dx, dy, d, q, fa)
		local c, n = BRA[fa], fa == 3 and 4 or 3 local i = floor(w.t / c) local t = w.t - i * c
		if i >= n then Bo.wolny(w, 1.1) return end
		if Bo.raz(w, "o" .. i) then
			-- brama zawsze od strony kamery (z tyłu zasłaniałby ją sam zamek) i jak najdalej od kotka
			local m, naj = G.kat(dx, dy), nil for k = -1, 3 do local o = abs((k * 45 - m + 180) % 360 - 180) + los(0, 70) - (k * 45 == q.og and 200 or 0) if not naj or o > naj then naj, w.rot = o, k * 45 end end q.og = w.rot G.dzwiek("drewno", 1.1, .7) G.dzwiek("g_dzwon", .7, 1.5)
			Be.stozek(w.x, w.y, w.rot + 180, 152, 18, c * .82, Bo.sila(w, 30, 36), w, function(X, Y) G.dzwiek("wielkie", 1, .8) G.dzwiek("g_kamien", 1, .6) G.wstrzas(11) for k = 0, 17 do local a = k * 20 if abs((a + 180) % 360 - 180) > 30 then local x, y = G.kier(w.rot + a) sypnij(X + x * (4 + k % 3 * 4), Y + y * (4 + k % 3 * 4), 1.2, 5, KAM, 8) end end end, { od = 0 })
		end
	end
	-- 7. od 33%: WYPROWADZKA. Przez bramę i okna wylatuje całe wyposażenie zamku
	function S.s5meble(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then H.napis("MOVING DAY!", PAL.s5roz) G.dzwiek("rozbicie", 1, .7) G.dzwiek("g_smiechM", 1, .8) q.d.a, q.d.n, q.d.k = los(0, 6.28), 0, 1 end
		if w.t > .5 and w.t < 6.1 then
			while w.t > .5 + q.d.n * .15 do
				q.d.n += 1 if q.d.n == 19 then q.d.k = -1 end q.d.a += q.d.k * .33 local m = q.d.n % 8 + 1 if q.d.n % 4 == 0 then G.dzwiek(q.d.n % 8 == 0 and "puszka" or "drewno", .6, 1.2) G.wstrzas(2) end
				for j = 0, 2 do local a = q.d.a + j * 2 * pi / 3 table.insert(poc, { typ = "s5meb" .. (m + j * 3 - 1) % 8 + 1, x = w.x + cos(a) * 2.4, y = w.y + sin(a) * 2.4, z = 1.4, vx = cos(a) * 7.8, vy = sin(a) * 7.8, t = 0, dl = 2.1, r = .72, dmg = Bo.sila(w, 15, 19), kto = w, fr = function(p) return floor(p.t * 8 + j) % 4 end }) end
			end
			for i = 0, 4 do if Bo.raz(w, "w" .. i, .9 + i * 1.05) then local X, Y = Bo.wArenie(w, kot.x + G.zx(w, .3), kot.y + G.zy(w, .3), 17) table.insert(poc, { typ = "s5mebW" .. i % 3 + 1, x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .85, kto = w, fr = function(p) return floor(p.t * 8) % 4 end }) Be.strefa(X, Y, 2.1, .85, Bo.sila(w, 24, 29), w, function(u, z) G.dzwiek("rozbicie", .9, .8) G.wstrzas(6) sypnij(u, z, 1.6, 16, DRE, 8) end, cME) end end
		end
		if w.t > 6.9 then Bo.wolny(w, 1.4) end
	end
	-- przejście między fazami: wieże zostają, znika tylko bąk
	function S.s5przest(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then w.pod, w.tar, w.z = true, nil, 0 Bo.sprzataj(w) for _, v in Bo.sludzy(w, "s5bak") do Bo.usun(v, KAM) end Be.ciag(w.x, w.y, 12, -11, .5, w) G.dzwiek("wielkie", 1.1, .7) G.dzwiek("g_smok", .9, .6) G.wstrzas(11) G.krag(w.x, w.y, 9, .6) sypnij(w.x, w.y, 4, 36, KAM, 10) q.nr, q.sp = 1, 0 H.napis(fa == 2 and "WIPE YOUR PAWS!" or "GET OUT OF MY HOUSE!", fa == 2 and ZL or PAL.czerj) end
		if w.t > 1.6 then w.pod = nil Bo.wolny(w, .3) end
	end
	Bo = H.boss(N, RU, "s5zamcz", {
		S = S, za = "s5most", popis = { { "s5zupa", "s5lucz", "s5bakr", "s5piesc" }, { "s5doma", "s5bakr", "s5zupa", "s5lucz", "s5piesc" }, { "s5meble", "s5lucz", "s5bakr", "s5zupa", "s5doma", "s5piesc" } },
		odp = { .9, .7, .5 }, v = 4.2, do_ = 5.2, dlP = 1.6,
		start = function(q, w) q.w, q.ile = {}, 3 for i = 1, 3 do local x, y = G.kier(w.rot + GDZIE[i]) q.w[i] = Bo.postaw(w, "s5wiez" .. i, w.x + x * RW, w.y + y * RW) end end,
		stale = function(w, dt, dx, dy, d, q) wieze(w, q) end,
	})
end

-- ---------- scenki ----------
local function lec(typ, x, y, X, Y, dl, fr) table.insert(poc_, { wy = true, typ = typ, x = x, y = y, z = 2, X0 = x, Y0 = y, X = X, Y = Y, t = 0, dl = dl, r = .01, dmg = 0, fr = fr or function(p) return floor(p.t * 10) % 4 end }) end
local function klatka(typ, x, y, z, f) ozdoba(typ, x, y, z, .034, { fr = function() return f end }) end -- obrazek na jedną klatkę sceny
local function bez(typ) for i = #poc_, 1, -1 do if poc_[i].typ == typ then table.remove(poc_, i) end end end
-- Dwie czaple trąbią, król siedzi z zamkniętymi oczami i słucha oklasków, których nie ma. Potem widzi kotka. Tron wstaje.
SCENKI.s5krol = { dl = 6.4, im = 4.5, f = function(w, t, N)
	local G = N.G w.rot, w.stan, w.z, w.fazaB, w.wol, w.pod, w.s5kr = 45, "scena", 0, 1, nil, nil, nil
	for q = -1, 1, 2 do if t < 3.4 then local f = t > .3 and t < 1.3 and "s5trabi" or "s5czyta" klatka(f, w.x + q * 3.2 + 1, w.y + q * 3.2 - 1, 0, f == "s5trabi" and floor(t * 9) % 3 or 0) end end
	if t > .3 and N.raz("tr") then G.dzwiek("wiwat", 1.1, 1.3) G.dzwiek("werbel", .8, 1.1) end
	if t < 1.9 then w.an, w.fr = "dumny", floor(t * 3) % 2 if t > .4 and N.raz("k" .. floor(t * 6)) then N.pyl(w.x, w.y, 4, 4, { ZL, PAL.s5dyw, PAL.s5roz }, 3, 9) end
	elseif t < 2.8 then w.an, w.fr = "stoi", floor(t * 6) % 4 if N.raz("co") then G.dzwiek("g_piskK", .9, .7) end
	elseif t < 3.4 then w.an, w.fr = "kaze", floor(t * 6) % 2 if N.raz("ty") then G.dzwiek("g_lew", .9, 1.5) G.wstrzas(4) H.napis("A CAT? IN MY CASTLE?!", ZL) end
	elseif t < 4.4 then local u = (t - 3.4) / .25 local i = floor(u) w.an, w.fr = "tup", i % 4 if i % 2 == 1 and N.raz("t" .. i) then G.dzwiek("uderzenie", 1.1, .6) G.dzwiek("rzmetal", .6, .8) G.wstrzas(7) N.pyl(w.x, w.y, 2.4, 14, KAM, 7) end
		if N.raz("uc") then for q = -1, 1, 2 do lec("s5pioro", w.x + q * 3.2 + 1, w.y + q * 3.2 - 1, w.x + q * 6, w.y + q * 6, .8) N.pyl(w.x + q * 3.2 + 1, w.y + q * 3.2 - 1, 1, 12, DYM, 6, 2) end G.dzwiek("g_kruk", 1, 1.5) end
	else w.an, w.fr = "ryk", floor(t * 9) % 4 if N.raz("ryk") then G.dzwiek("g_lew", 1.3, .9) G.dzwiek("g_smiechM", 1.2, .9) G.dzwiek("wielkie", 1, .8) G.wstrzas(12) G.krag(w.x, w.y, 7, .6, cZL) N.pyl(w.x, w.y, 3, 40, MON, 11, 3) end end
end }
-- Tron się rozsypuje, król siada i płacze. Zza kolumny wychodzi Grimalkin i zaczarowuje koronę: król dostaje to, czego chciał, cały zamek na własność. Dosłownie.
PRZEM.s5krol = { dl = 10.4, zm = 6.3, im = 8.6, pod = "a king's home is his castle", f = function(w, t, N)
	local G = N.G w.x, w.y, w.rot, w.z, w.stan, w.pod = w.sx, w.sy, 45, 0, "scena", nil
	local gx, gy = w.x + 5.4, w.y + 2.6 local f = floor(t * 7) % 4
	if N.raz("cz") then for i = #poc_, 1, -1 do if poc_[i].typ:sub(1, 2) == "s5" then table.remove(poc_, i) end end end
	if t < 1.5 then w.s5kr = nil w.an, w.fr = "trzask", t < .5 and 0 or t < 1 and 1 or 2 local i = t < .5 and 0 or t < 1 and 1 or 2 if N.raz("p" .. i) then G.dzwiek("drewno", 1.2, .5) G.dzwiek("rozpad", .9, 1 - i * .1) G.wstrzas(6 + i * 2) N.pyl(w.x, w.y, 2.4, 22, MON, 9) end
	elseif w.typ == "s5krol" then
		w.s5kr = true
		if N.raz("tr") then ozdoba("s5tronZ", w.x - 3.6, w.y + .4, 0, 4.9) G.dzwiek("g_piskK", 1.1, .8) lec("s5korF", w.x, w.y, w.x + 2.6, w.y - 1.6, .7, function(p) return floor(p.t * 12) % 8 end) end
		if t > 2.2 and t < 3.9 then klatka(t > 3 and "s5korM" or "s5korF", w.x + 2.6, w.y - 1.6, t > 3 and (t - 3) * 1.6 or 0, t > 3 and floor(t * 8) % 8 or 0) end
		if t < 3.6 then w.an, w.fr = "placze", floor(t * 3) % 2 if N.raz("pl" .. floor(t * 1.4)) then G.dzwiek("g_piskK", .7, .6) N.pyl(w.x + .6, w.y - .6, .5, 5, { PAL.s5noc, PAP }, 4, 3) end
		elseif t < 4.5 then w.an, w.fr = t < 4.2 and "czeka" or "patrzy", 0 if t > 3.9 and N.raz("na") then lec("s5korM", w.x + 2.6, w.y - 1.6, w.x, w.y, .34, function() return 0 end) G.dzwiek("g_portal", .9, 1.4) end if t > 4.24 and N.raz("ma") then G.dzwiek("zloto", 1.1, .7) G.krag(w.x, w.y, 3, .4, O.c(PAL.s5fioj)) end
		else
			w.an, w.fr = "rosnie", floor(t * 7) % 2 w.z = (t - 4.5) * 1.1 w.x += sin(t * 60) * .06
			if N.raz("le" .. floor((t - 4.5) * 14)) then local a = t * 9.7 local r = 11 + sin(t * 30) * 3 lec("s5cegla", w.x + cos(a) * r, w.y + sin(a) * r, w.x, w.y, .5, function(p) return floor(a * 3) % 4 end) N.pyl(w.x + cos(a) * r, w.y + sin(a) * r, .6, 4, KAM, 5) end
			if N.raz("dr" .. floor(t * 5)) then G.wstrzas(3 + (t - 4.5) * 5) G.dzwiek("g_kamien", .8, .7 + (t - 4.5) * .2) G.krag(w.x, w.y, 9 - (t - 4.5) * 3, .35, O.c(PAL.s5fio)) end
		end
		-- Grimalkin z psem
		if t > 2 then
			local r = G.kat(w.x - gx, w.y - gy) local an = t < 2.6 and "idzie" or t < 3 and "patrzy" or t < 5.2 and "czaruje" or "smieje" local e = min(1, (t - 2) / .6)
			N.para({ x = gx + (1 - e) * 4, y = gy + (1 - e) * 4, rot = an == "smieje" and 45 or r, an = an, f = f }, { x = gx + 4.4 + (1 - e) * 4, y = gy + .6 + (1 - e) * 4, rot = e < 1 and r or an == "smieje" and 45 or 67.5, an = e < 1 and "idzie" or an == "smieje" and t > 5.6 and "wyje" or "siedzi", f = f, st = 4 }, .8, t)
			if t > 3 and t < 4 and N.raz("is" .. floor(t * 12)) then local u = t % .5 * 2 N.pyl(gx + (w.x + 2.6 - gx) * u, gy + (w.y - 1.6 - gy) * u, .4, 4, CZA, 3, 3) end
			if t > 3 and N.raz("cza") then G.dzwiek("g_portal", 1, .7) end if t > 5.2 and N.raz("sm") then G.dzwiek("g_smiechM", 1.2, .7) end
			if t > 6.1 and N.raz("puf") then N.pyl(gx, gy, 1.6, 30, CZA, 7, 2) end
		end
	else
		w.s5kr = nil w.fazaB = 1 local i = t < 6.7 and 0 or t < 7.2 and 1 or t < 7.7 and 2 or 3
		if N.raz("b" .. i) then G.dzwiek("wielkie", 1 + i * .1, .9 - i * .1) G.dzwiek("g_kamien", 1.2, .6) G.wstrzas(8 + i * 2) N.pyl(w.x, w.y, 3, 40, KAM, 11, 1 + i * 2) N.pyl(w.x, w.y, 2, 16, CZA, 10, 2 + i * 2) G.krag(w.x, w.y, 5 + i * 2, .5) end
		if t < 8.3 then w.an, w.fr = "rosnie", i w.x += sin(t * 70) * .05
		else w.an, w.fr = "ryk", floor(t * 8) % 4 if N.raz("ryk") then G.dzwiek("g_smok", 1.3, .55) G.dzwiek("g_smiechM", 1.2, .6) G.wstrzas(15) end if N.raz("r" .. floor(t * 4)) then G.krag(w.x, w.y, 6 + (t % 1) * 8, .5) N.pyl(w.x, w.y, 4, 10, KAM, 9, 1) G.wstrzas(5) end end
	end
end }
-- Zamek kichnie raz i się rozsypuje. Na gruzach siada król, korona sama spada mu na głowę. Za jego plecami Grimalkin ciągnie psa do złotych wrót: ucieka do cesarstwa słońca.
SMIERC.s5zamcz = { dl = 13.2, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G if N.raz("a") then w.wx, w.wy = w.dx + (w.x - w.dx) * .5, w.dy + (w.y - w.dy) * .5 w.w0, w.w1 = w.x, w.y bez("s5swiat") end
	local X, Y = w.wx, w.wy local PX, PY = X + 6.4, Y + 7.2 -- tu otwierają się wrota
	w.pod, w.stan, w.rot, w.fazaB = nil, "scena", 45, 3 local f = floor(t * 7) % 4 local e = min(1, t / 2.4)
	w.x, w.y, w.z = w.w0 + (X - w.w0) * e, w.w1 + (Y - w.w1) * e, 0
	if t < 2.7 then
		w.s5kr = nil w.an, w.fr = "wali", t < .9 and 0 or t < 1.8 and 1 or 2 w.x += sin(t * 60) * .08 * (1 + t)
		if N.raz("p" .. floor(t * 5)) then G.dzwiek("g_kamien", 1, .9 - t * .1) G.wstrzas(4 + t * 3) N.pyl(w.x, w.y, 3, 12, KAM, 8, 5) local a = t * 7 lec("s5cegla", w.x, w.y, w.x + cos(a) * 7, w.y + sin(a) * 7, .8, function(p) return floor(a * 3) % 4 end) end
		if t > 1.8 and N.raz("ki") then G.dzwiek("g_wdech", 1.3, .5) G.dzwiek("g_drzewopada", 1, .7) end
	else
		w.s5kr = true
		if N.raz("bum") then G.dzwiek("rozpad", 1.5, .5) G.dzwiek("wielkie", 1.4, .5) G.dzwiek("rozbicie", 1, .7) G.wstrzas(18) for i = 1, 3 do G.krag(X, Y, 4 + i * 3, .4 + i * .15) end N.pyl(X, Y, 4.6, 90, KAM, 13, 3) N.pyl(X, Y, 4, 50, DYM, 7, 2) ozdoba("s5gruz", X, Y, 0, 90) for i = 0, 11 do local a = i * pi / 6 lec("s5cegla", X, Y, X + cos(a) * 8, Y + sin(a) * 8, .8, function() return i % 4 end) end end
		-- król spada na czubek gruzów, korona za nim
		if t < 3.5 then w.an, w.fr = "spada", floor(t * 9) % 2 w.z = 14 - (t - 2.7) / .8 * 12.2 else
			w.z = 1.8 if N.raz("sia") then G.dzwiek("przewrot", 1.2, .7) G.dzwiek("g_piskK", 1, .9) G.wstrzas(6) N.pyl(X, Y, 1.6, 20, KAM, 7, 2) end
			if t < 4.3 then w.an, w.fr = "czeka", 0 klatka("s5korF", X + .02, Y - .02, 14 - min(1, (t - 3.5) / .8) ^ 2 * 9.4, floor(t * 10) % 8) else w.an, w.fr = "siedzi", floor(t * 5) % 4 if N.raz("kor") then G.dzwiek("zloto", 1.2, 1.3) N.pyl(X, Y, .8, 12, MON, 5, 5) end end
		end
		-- kamera przejeżdża na wrota
		if t > 4.8 then local u = min(1, (t - 4.8) / 1) - max(0, min(1, (t - 11.4) / .8)) w.sx, w.sy = X + (PX - X) * u * .8, Y + (PY - Y) * u * .8 end
		if t > 4.8 and t < 11.2 then
			local k = t < 5.1 and 1 or t < 5.4 and 2 or t < 10.6 and 3 or t < 10.9 and 2 or 1 klatka("s5wir" .. k, PX, PY, 0, floor(t * 9) % 8)
			if N.raz("wr") then G.dzwiek("g_portal", 1.3, .7) G.dzwiek("g_gong", .9, 1.2) G.krag(PX, PY, 6, .6, cZL) end if N.raz("s" .. floor(t * 1.6)) then N.pyl(PX, PY, 2, 2, { ZL, PAL.s5ogj, PAP }, 4, 3) end
		end
		if t > 4.9 and t < 10.4 then
			-- idą zza gruzów pod wrota; Grimalkin odwraca się, śmieje i ciągnie smycz
			local u = min(1, (t - 4.9) / 1.5) local x, y = X - .6 + (PX - 1 - X + .6) * u, Y + 6 + (PY - 2.4 - Y - 6) * u local r = G.kat(PX - 1 - X + .6, PY - 2.4 - Y - 6) local wej = max(0, min(1, (t - 9) / .5)) x += 1 * wej y += 2.4 * wej
			-- pies biegnie za nim, omija gruzy i siada z przodu
			local v = max(0, min(1, (t - 5) / 1.5)) local m, p = nil, { x = X - 4.6 + 11.8 * v, y = Y + 6.8 - 6 * v, rot = G.kat(11.8, -6), an = "idzie", f = f, st = 4 }
			if t < 9.5 then m = { x = x, y = y, z = wej * .6, rot = r, an = "idzie", f = f } if t > 6.4 then m.an, m.rot = t < 7.6 and "mowi" or t < 8.5 and "smieje" or "ciagnie", t < 8.5 and 22.5 or G.kat(1, 2.4) end end
			if t > 8.5 then local v = min(1, (t - 8.5) / 1.8) v = v * v p.x, p.y = X + 7.2 + (PX - X - 7.2) * v, Y + .8 + (PY - Y - .8) * v p.an, p.rot = "zapiera", G.kat(.8, -6.4) elseif t > 6.5 then p.an, p.rot = "siedzi", 22.5 end
			N.para(m, p, t > 8.5 and .1 or .8, t)
			if t > 6.4 and N.raz("mow") then G.dzwiek("g_smiechM", .9, 1.1) H.baner("DO YOU CATS NEVER SLEEP?!", "sixteen hours a day, actually", PAL.s5fioj) end
			if t > 8.5 and N.raz("cia" .. floor(t * 3)) then G.dzwiek("g_grzechot", .7, 1.2) G.dzwiek("g_nozki", .4, 1.3) end if t > 7.6 and N.raz("sm") then G.dzwiek("g_smiechM", 1.2, .7) end if t > 9.4 and N.raz("w1") then G.dzwiek("g_portal", .9, 1.4) N.pyl(PX, PY, 1, 10, { ZL, PAP, PAL.s5fioj }, 6, 3) end
		end
		if t > 10.4 and N.raz("w2") then G.dzwiek("g_portal", 1, 1.7) N.pyl(PX, PY, 1, 12, { ZL, PAP, PAL.s5fioj }, 6, 3) end
		if t > 11.2 and N.raz("w3") then G.dzwiek("g_pop", 1.1, .8) G.wstrzas(4) N.pyl(PX, PY, 1.4, 34, { ZL, PAL.s5ogj, PAP }, 8, 2) for i = 0, 5 do local a = i * pi / 3 lec("s5pioro", PX, PY, PX + cos(a) * 3, PY + sin(a) * 3, .9, function(p) return floor(p.t * 9) % 8 end) end end
		if t > 12.2 and N.raz("kon") then G.dzwiek("wiwat", 1, 1) G.dzwiek("werbel", .8, 1.2) N.pyl(X, Y, 3.4, 60, { ZL, PAL.s5dyw, PAL.s5roz, PAP }, 12, 4) end
	end
end }

return { daj = function(L)
	L.BOSS, L.WEJ = "s5krol", "he made Mondays illegal"
	L.RADA = "Do what the scroll says, even when it is silly. When the castle wakes up, knock its towers off one by one."
	L.FIN = { baner = "OLD KINGDOM CLEARED!", pod = "the castle is now open plan", tab = "ROYAL TREASURY", wej = "he made Mondays illegal" }
	L.T.s5krol = { n = "KING MEWLRIC THE MAD", boss = true, hp = 530000, bije = 2.9, exp = 640, zl = { 1000, 1300 }, r = 1.9, wys = 7.4, pas = 9.4, prog = 40, hoj = 8, od = 44, go = 70, re = 0, glos = { "g_lew", 1, 1.3 }, odr = 0, panc = 25, zyw = 20, dud = true, druga = "s5zamcz", kol = { PAL.s5zlo, PAL.s5zloj, PAL.s5dyw, PAL.popiel } }
	L.T.s5zamcz = { n = "THE KEEP", boss = true, hp = 740000, bije = 3, exp = 660, zl = { 1100, 1450 }, r = 2.6, wys = 10, pas = 12.6, prog = 60, hoj = 9, od = 60, go = 80, re = 0, glos = { "g_kamien", 1.1, .6 }, odr = 0, panc = 30, zyw = 15, dud = true, pierw = "s5krol", kol = KAM }
	local function wieza(n, kol) return { n = n, hp = 5000, exp = 0, zl = { 0, 0 }, r = 1.15, wys = 5, pas = 6.4, prog = 99, hoj = 0, od = 90, go = 120, re = 0, glos = { "g_kamien", .8, .9 }, odr = 0, stoi = true, dud = true, kol = kol } end
	L.T.s5wiez1, L.T.s5wiez2, L.T.s5wiez3 = wieza("ARCHERS' TOWER", KAM), wieza("SOUP TOWER", KAM), wieza("ROOF TOWER", KAM)
	L.T.s5bak = { n = "RUNAWAY ROOF", hp = 2500, exp = 0, zl = { 0, 0 }, r = 1.1, wys = 3.4, pas = 4.4, prog = 99, hoj = 0, od = 90, go = 120, re = 0, glos = { "rzmetal", .8, .8 }, odr = 0, dud = true, kol = { PAL.s5dac, PAL.s5dacj, PAL.s5mur } }
	for _, m in { K, Z } do for k, v in m.POC do L.POC[k] = v end end
	L.POC.s5czyta, L.POC.s5trabi = function(f) return W.herold(45, "czyta", f) end, function(f) return W.herold(45, "trabi", f) end
	for _, s in STANY do table.insert(L.STANY, s) end
	L.SCENKI, L.SMIERC, L.PRZEM = SCENKI, SMIERC, PRZEM
	L.startb = function(N) G_, N_, kot_, Be_, poc_ = N.G, N, N.kot, N.Be, N.poc startKrola(N, L.RU) startZamku(N, L.RU) end
	L.krok, L.podloga, L.duszkib = krok, podloga, duszki
	local rysuj0, zadania0 = L.rysuj, L.zadania
	function L.rysuj(w, duszek, czas, r)
		if w.s5kr and w.stan == "scena" then return duszek(`s5kr{w.an}{w.fr}`, K.krolik, 45, w.an, w.fr) end
		local q = K.WYG[w.typ] or Z.WYG[w.typ] if q then return H.rysuj(q, w, duszek, czas, r) end return rysuj0(w, duszek, czas, r)
	end
	-- obrazki bossa liczą się z góry tylko na trzecim poziomie: poziomy 1 i 2 pożyczają listę całej krainy
	function L.zadania(l, duszek)
		zadania0(l, duszek) local m = {} for _, q in { K, Z } do H.zadania(q.WYG, m, duszek) H.pociski(q.POC, m, duszek, q.ILE) end for i = 0, 3 do table.insert(m, function() duszek("s5rolka" .. i * 2 .. 0, K.rolka, i * 2, 0) end) end
		for _, f in m do table.insert(l, function() if O.gdzie == "sre5" then f() end end) end
	end
end }
