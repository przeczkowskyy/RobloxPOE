--!native
--!optimize 2
-- Kraina pustyni 4, poziom 2: MIDNIGHT BAZAAR, nocny targ: stragany, dywany, kosze, herbaciarnie i namioty kuglarzy. Nowy potwór: kosz, w którym ktoś mieszka.
-- Boss FAKIR FELIX mieszka w Pus4p2b.luau, wygląd w Pus4p2d.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local D, M, Bo, W = require(script.Parent.Pus4p1d), require(script.Parent.Pus4p2d), require(script.Parent.Pus4p2b), require(script.Parent.Pus4w)
local L = { POC = Bo.POC, RU = {} }
local sin, cos, abs, max, min, floor, pi = math.sin, math.cos, math.abs, math.max, math.min, math.floor, math.pi
local INK, PAP, ZLO, ZB = PAL.tusz, PAL.papier, PAL.zloto, PAL.p4zlb
L.N, L.MO = "MIDNIGHT BAZAAR", 4.6

-- ---------- mapa ----------
L.LOSUJ = { gr = { r = 4, p = 5, a = 5, o = 4, s = 3, f = 3, g = 3 }, ile = 36, N = 2 }
L.ODC = { PAL.p4gra, .3, .94 }
L.KRAJ = {
	-- arena to wielki okrągły dywan: frędzle, szlak w zęby, a pośrodku medalion
	zie = function(x, y, q)
		if q.r then
			local r, a = q.r, math.atan2(q.dy, q.dx)
			local zab = floor(a / pi * 14) % 2 == 0
			-- pole dywanu jest ciemne, żeby czerwone ostrzeżenia było na nim widać
			if r < 2.2 then return "p4mozj", 1 elseif r < 4.4 + 1.4 * cos(a * 8) then return "czerc", 1
			elseif r < 7.6 then return q.k == 1 and "p4spod" or "p4spodc", 1 elseif r < 8.4 then return "p4mozj", 1
			elseif r < 11 then return (floor(r * 1.4) + (zab and 1 or 0)) % 2 == 0 and "p4szkc" or "p4spod", 1
			elseif r < 11.8 then return "p4mozj", 1 elseif r < 15.4 then return q.k == 1 and "p4spod" or "p4spodc", 1
			elseif r < 16.4 then return "czerc", 1 elseif r < 17.4 then return zab and "p4mozj" or "czerc", 1 end
			return q.k == 1 and "p4noc" or "p4nocc", 0
		end
		-- ulice targu: co kawałek leży dywanik
		if q.sz < 1.5 then local i = (floor(x / 3) + floor(y / 3)) % 7 if i == 0 then return "czerc", 1 elseif i == 1 then return "p4szkc", 1 end end
		return L.baza.KRAJ.zie(x, y, q)
	end,
	sciany = { { "stragan", 4, 13 }, { "dzban", 12, 7 }, { "kosz", 10, 8 }, { "lampa", 12, 11 }, { "namiot", 3, 18 }, { "lampiony", 5, 14 } },
	luz = { { "dywan", 12, 8 }, { "lampka", 34, 3 }, { "zylka", 8, 6 }, { "plyta", 5, 12 } },
	arena = { tyl = { "namiot" }, mur = { { "kosz", 3 }, { "loze", 2 }, { "szable", 2 }, { "straganl", 2 }, { "waz", 2 } }, krag = { { "lampka", 18.6, 16 } } },
	duza = { tyl = { "namiot" }, mur = { { "stragan", 3 }, { "lampiony", 2 }, { "kosz", 2 } }, luz = { { "dywan", 3 }, { "lampka", 4 } } },
	tematy = {
		{ mur = { { "stragan", 3 }, { "dzban", 3 } }, luz = { { "dywan", 1 } } }, -- stragany z garnkami
		{ mur = { { "waz", 3 }, { "kosz", 3 } }, luz = { { "lampka", 3 } } }, -- zaklinacze węży
		{ mur = { { "herbata", 2 }, { "lampiony", 2 }, { "dzban", 1 } }, luz = { { "dywan", 2 }, { "lampka", 2 } } }, -- herbaciarnia
		{ tyl = { "namiot" }, mur = { { "loze", 2 }, { "szable", 2 } }, luz = { { "lampka", 3 } } }, -- kuglarze
		{ mur = { { "sznur", 3 }, { "straganl", 2 } }, luz = { { "dywan", 2 } } }, -- farbiarze i suszące się tkaniny
		{ tyl = { "wieza" }, mur = { { "straganl", 2 }, { "lampa", 2 } }, luz = { { "lampka", 3 } } }, -- plac pod wieżą
		{ mur = { { "kosz", 4 }, { "stragan", 1 }, { "sznur", 1 } }, luz = { { "dywan", 1 } } }, -- koszykarze
	},
}

-- ---------- potwory ----------
L.T = {
	p4koszyk = { n = "BASKET CASE", hp = 250, exp = 88, zl = { 23, 36 }, r = .95, wys = 1.9, pas = 3.3, prog = 9, hoj = 1, od = 21, go = 38, re = .3, glos = { "karton", .7, 1.1 }, odr = .5, zyw = 14, kol = { PAL.p4mos, PAL.p4mosj, PAL.p4kopj } },
}
for k, t in Bo.T do L.T[k] = t end
L.STANY = { "p4kzerka", "p4kkasa", "p4kdyszy" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.KTO = {
	r = "p4koszyk p4piach p4piach", p = "p4dywan p4dywan p4koszyk", a = "p4koszyk p4koszyk", o = "p4klep p4koszyk", s = "p4skarab p4dywan p4dywan",
	f = "p4koszyk p4dywan p4dywan", g = "p4slon p4koszyk", N = "p4huta",
}
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "p4fakir", "it only hurts when he sits", Bo.SCENKI, Bo.SMIERC
L.RADA = "Stuck in his basket? One side is always free of swords. When he climbs a rope, run from the one that wobbles."

local G_ = nil
function L.start(N)
	G_ = N.G
	Bo.start(N, L.RU) W.start(N)
	local G, Be, obrot, idz, gonKota, sila, los, sypnij = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.sila, N.los, N.sypnij
	local cCZ = O.c(PAL.czer)
	local WIK = { PAL.p4mos, PAL.p4mosj, PAL.p4mosc }
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	-- kosz: skacze zamknięty i nic mu nie zrobisz od przodu. Uchyla wieko, kąsa w lewo, prosto i w prawo, a potem nie ma siły się zamknąć
	function L.RU.p4koszyk(w, dt, dx, dy, d, gon)
		w.t += dt
		w.tar = (w.stan == "stoi" or w.stan == "idzie") and true or nil
		if w.stan == "p4kzerka" then
			obrot(w, G.cel(w, dx, dy), 400 * dt)
			if w.t > .5 then stan(w, "p4kkasa") w.nr, w.a0 = 0, w.rot end
		elseif w.stan == "p4kkasa" then
			if not w.bum then
				w.bum = 1 w.nr += 1 w.a0 += math.clamp((G.cel(w, dx, dy) - w.a0 + 180) % 360 - 180, -35, 35) w.rot = w.a0 + (w.nr - 2) * 34 * (w.lewy and -1 or 1)
				local rot = w.rot
				Be.pas(w.x, w.y, rot, 6.6, .85, .42, sila(w, 17, 22), w, function(X, Y) local x, y = G.kier(rot) G.dzwiek("g_syk", .5, 1.4) G.dzwiek("g_p5klaps", .4, 1.6) for i = 1, 4 do sypnij(X + x * i * 1.5, Y + y * i * 1.5, .5, 2, { PAL.p4kopj, PAP }, 4) end end, { od = .5, kolor = cCZ })
			end
			if w.t > .64 then if w.nr < 3 then stan(w, "p4kkasa") else w.lewy = not w.lewy stan(w, "p4kdyszy") G.dzwiek("g_miech", .4, 1.8) end end
		elseif w.stan == "p4kdyszy" then
			if w.t > 2.1 then stan(w, "stoi") w.odp = los(.5, 1.1) G.dzwiek("karton", .5, 1.4) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .7)) - dt)
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if w.odp <= 0 and d < 5.4 then stan(w, "p4kzerka") G.dzwiek("g_grzechot", .6, 1.2) return end
			-- skacze rytmicznie: naprzód leci tylko w powietrzu
			local f = w.t % .46 if f > .12 and f < .4 then w.stan = "idzie" gonKota(w, dx, dy, 9, dt) else w.stan = "stoi" end
			if f < dt then sypnij(w.x, w.y, .6, 2, WIK, 3) end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st, t = w.stan, w.t
	local f = floor(czas * 6 + w.x) % 4
	if st == "p4kzerka" then f = 8 + floor(t * 7) % 2 elseif st == "p4kkasa" then f = t > .4 and t < .58 and 11 or 10 elseif st == "p4kdyszy" then f = 12 + floor(t * 5) % 2
	elseif st == "idzie" or st == "stoi" and w.odp and w.zly then f = 4 + min(3, floor(t % .46 / .115)) end
	return duszek(`p4kosz{r}/{f}`, M.koszyk, r * 22.5, f)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, a[1], a[2], a[3]) end) end
	for r = 0, 15 do for f = 0, 13 do d(`p4kosz{r}/{f}`, M.koszyk, r * 22.5, f) end end
	Bo.zadania(d)
end

-- ---------- haki poziomu ----------
function L.krok(dt) if G_ then Bo.krok(dt) end end
function L.czysc() Bo.czysc() end
function L.podloga(ekran) W.podloga(ekran) if G_ then Bo.podloga(ekran) end end
function L.duszki(dodaj, duszek, czas) W.pyl(dodaj, duszek, czas, "p4iskra", PAL.p4zlb, PAL.p4fioj) if G_ then Bo.duszki(dodaj, duszek, czas) end end

-- ---------- zadanie od kota ----------
-- czajnik, który śpiewa, gdy mu ciepło
local function czajnik(f)
	local o = R.model(45, 1.6)
	local z = ({ 0, .4, .8, .4 })[f % 4 + 1]
	local b = o:at(0, 0, .1 + z * .1, 0, 1, 0, f % 2 * 6 - 3)
	D.kr(b, 0, 0, 0, 8, 1.4, PAL.p4mosc) D.kr(b, 0, 0, 1.2, 11, 5, PAL.p4kop) D.kr(b, 0, 0, 3.2, 11.6, 1.6, PAL.p4mosj) D.kr(b, 0, 0, 6, 9, 1.8, PAL.p4kopj) D.kr(b, 0, 0, 7.6, 5.4, 1.4, PAL.p4mosj) D.kula(b, 0, 0, 10, 2.6, ZLO, ZB)
	-- dzióbek i ucho
	for i = 0, 3 do b:m(-6 - i * 1.3, 0, 2.4 + i * 1.7, 2.2, 2, 2.4, i == 3 and PAL.p4mosj or PAL.p4kop) end for i, q in { { 6, 7 }, { 8, 6 }, { 8.6, 4 }, { 7.4, 2.2 } } do b:m(q[1], 0, q[2], 2, 1.6, 2, PAL.p4mosj) end
	-- śpi z uśmiechem
	for q = -1, 1, 2 do b:m(q * 2.4, -5.6, 4.4, 2, .6, .6, INK) end b:m(0, -5.8, 2.6, 1.8, .6, .6, INK)
	for i = 0, 2 do local e = (f + i * 1.3) % 4 o:m(-11 - sin(e * 2) * 1.2, 0, 11 + e * 2.6, 2.6 - e * .4, 2.6 - e * .4, 2.2, PAP) end
	return R.duszek(o, { prog = .55 })
end
L.MOWA = {
	kot = "p4ciotka", n = "AUNTIE OOLONG",
	nowe = "My kettle walked off!\nIt sings when it's hot.\nIt's never hot. Find it?", ma = "Listen for a hum on\nthe side squares. No, not\nthat hum. That's a snake.", gotowe = "There you are, dear!\nSay sorry to the nice cat.\nTea's on the house.", koniec = "One lump or two?\nOf sugar. Not snakes.",
	ile = function() return require(script.Parent.Kampania).st.p4p2czaj and 1 or 0 end, trzeba = 1, zl = 4400, exp = 3800,
	rzecz = { k = "p4p2czaj", tab = "SINGING KETTLE", n = "KETTLE FOUND", m = czajnik }, nag = "piers", jak = 4,
}
L.RADAK = "Auntie's kettle got bored and wandered off to one of the side squares. It hums."
-- ciotka od herbaty: fioletowa chusta w gwiazdki, okulary i dzbanek na głowie zamiast koka
L.KOT = { "p4ciotka", function(fut) return {
	fut = fut("bury"), stroj = { t = PAL.p4fio, n = PAL.p4kop, b = PAL.p4gra, szal = PAL.p4kopj },
	tulow = function(b) b:m(0, -3.1, -1, 5.6, .6, 6.6, PAL.papier) b:m(0, -3.4, 1.4, 2.6, .5, 1.8, PAL.p4kopj) for q = -1, 1, 2 do b:m(q * 3.4, -3, 1, .8, .5, 1, ZLO) b:m(q * 3, -3, 4, .8, .5, 1, ZLO) end end,
	glowa = function(h)
		for q = -1, 1, 2 do h:m(q * 2.7, -6.7, 3, 4.2, .5, 3.8, PAL.p4mosc) h:m(q * 2.7, -7, 3.5, 3.2, .4, 2.8, PAL.p4lus) h:m(q * 2.5, -7.2, 4, 1.2, .4, 1.8, INK) end h:m(0, -6.8, 4.6, 1.4, .4, .8, PAL.p4mosc)
		h:m(0, .4, 9.8, 14.9, 12.9, 2, PAL.p4fio) h:m(0, 1, 11.6, 13, 11, 2, PAL.p4fioj) for q = -1, 1 do h:m(q * 5, -6.2, 10.2, 1.4, .5, 1.3, ZB) end
		h:m(0, 1, 13.4, 7, 7, 4, PAP) h:m(0, 1, 17.2, 4.8, 4.8, 1, PAL.p4kopj) h:m(0, 1, 18, 1.8, 1.8, 1.6, ZLO) h:m(-4.6, 1, 14.8, 2.8, 1.6, 1.6, PAP) h:m(-6, 1, 16, 1.6, 1.6, 1.6, PAP) h:m(4.4, 1, 14.4, 1.6, 1.6, 2.6, PAL.p4kopj)
	end,
} end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { p4koszyk = { cz = { "karton", .4, 1.5 }, at = { "g_syk", .7, 1.2 }, st = { p4kzerka = { "g_grzechot", .7, 1.1 }, p4kdyszy = { "g_miech", .5, 1.8 } } } },
	B = { p4fakir = {
		ryczy = { "g_piskK", 1.3, .6 }, scena = { "karton", .8, 1 }, p4fgwoz = { "g_smiechM", .7, 1.3 }, p4fkosz = { "g_smiechM", 1, 1.15 }, p4fszable = { "bron", 1, 1.2 }, p4fszok = { "g_p5pyta", 1, 1 }, p4flina = { "g_p2flet", 1, 1.2 },
		p4fwegle = { "g_smiechK", .9, .8 }, p4fweze = { "g_p2flet", 1.1, .9 }, p4fpedzi = { "g_smiechM", 1.2, 1.4 }, p4fogien = { "g_p5wdech", 1.1, .9 }, p4fokno = { "g_miech", 1, 1.4 }, p4fprzest = { "g_piskK", 1.4, .55 }, oglusz = { "g_miech", 1, 1.2 },
	} },
}
return L
