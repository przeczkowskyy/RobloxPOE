--!native
--!optimize 2
-- Piekło 2, poziom 2: THE SPARK WORKS, uliczka warsztatów. Ceglana droga, zbrojownie, kowadła i całe pola wbitych mieczy. Rządzi SMITHY SMOG (Pie2p2b.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Bo, Rz = require(script.Parent.Pie2p2b), require(script.Parent.Pie2c)
local L = { RU = {} }
local sin, cos, abs, pi, max, min, floor, atan2 = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.atan2
L.N, L.MO = "THE SPARK WORKS", 8.4
L.LOSUJ = { gr = { r = 4, p = 3, b = 4, o = 2, s = 2, e = 3, f = 4, g = 2, w = 5, y = 3 }, ile = 35, N = 3, staw = 1, jez = 0 }
L.ODC = { PAL.i2zar, .06, 1.02 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			-- podwórze kuźni: cegła w jodełkę, trzy ciemne podstawy pod kowadła, dookoła rozżarzony rynsztok z kratą
			local r = q.r
			if r > 20 then return q.k == 1 and "i2zuz" or "i2zuzc", 0 elseif r > 18.8 then return floor(atan2(q.dy, q.dx) / pi * 30 + 90) % 2 == 0 and "i2zelc" or "i2bl", 1 end
			for i = 0, 2 do local a = math.rad(15 + i * 120) local l = (q.dx - cos(a) * 8.6) ^ 2 + (q.dy - sin(a) * 8.6) ^ 2 if l < 11 then return l > 6 and "i2bl" or "i2blj", 1 end end
			if r < 2.6 then return "i2blj", 1 end
			if r > 11.2 and r < 12.2 then return "i2bl", 1 end
			local X, Y = floor(x + 200), floor(y + 200) return (X + Y) % 4 < 2 and "i2zuz" or "i2cegc", 1
		end
		if q.sz < 1.9 then local X, Y = floor(x + 200), floor(y + 200) return q.sz > 1.3 and "i2cegc" or (X // 2 + Y) % 2 == 0 and "i2ceg" or "i2cegj", 1 end
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return "i2cegj", 1 end
		if q.pole then return floor(x + y + 400) % 4 < 2 and "i2zuzj" or "i2zuz", 0 end
		return L.baza.zuzel(q)
	end,
	spod = function(_, _, q) return q.pole and "i2zuzc" or q.k == 1 and "i2sad" or "i2sadc" end,
	sciany = { { "stojak", 11, 11 }, { "kowadlo", 11, 10 }, { "manekin", 8, 12 }, { "lampa", 13, 13 }, { "piecyk", 8, 12 }, { "beczka", 9, 9 }, { "skrzynia", 8, 9 }, { "tablica", 8, 14 }, { "miech", 6, 14 }, { "wegiel", 8, 9 }, { "mlot", 3, 22 } },
	luz = { { "trawka", 60, 1.8 }, { "narzedzia", 40, 3 }, { "iskry", 50, 2 }, { "sruby", 40, 2.6 }, { "puszka", 10, 8 } },
	arena = { tron = false, tyl = { "huta", "huta" }, mur = { { "stojak", 3 }, { "manekin", 3 }, { "miech", 2 }, { "piecyk", 2 }, { "lampa", 2 }, { "wegiel", 2 } }, luz = { { "narzedzia", 6 }, { "iskry", 8 } } },
	duza = { tyl = { "huta" }, mur = { { "stojak", 2 }, { "kowadlo", 2 }, { "lampa", 2 }, { "miech", 1 } }, luz = { { "iskry", 12 } } },
	tematy = {
		{ mur = { { "manekin", 4 }, { "stojak", 2 } }, luz = { { "narzedzia", 5 } }, pole = "zboze" }, -- pole mieczy, dojrzałe do zbioru
		{ tyl = { "huta" }, mur = { { "kowadlo", 4 }, { "miech", 2 } }, luz = { { "iskry", 16 } } }, -- kuźnia
		{ mur = { { "stojak", 6 }, { "skrzynia", 2 } }, luz = { { "narzedzia", 8 } } }, -- zbrojownia
		{ mur = { { "manekin", 7 }, { "tablica", 1 } }, luz = { { "sruby", 10 } } }, -- przymierzalnia zbroi
		{ tyl = { "stolowka" }, mur = { { "beczka", 3 }, { "tablica", 1 } }, luz = { { "puszka", 12 } } },
		{ mur = { { "mlot", 2 }, { "sztabki", 5 } }, luz = { { "iskry", 10 } } }, -- skład sztabek
		{ mur = { { "piecyk", 5 }, { "wegiel", 3 } }, luz = { { "iskry", 18 } }, pole = "kuku" },
	},
}
L.KTO = {
	r = "i2iskr i2iskr i2iskr", p = "i2miech i2miech", b = "i2kow i2iskr i2iskr", o = "i2wozek i2iskr", s = "i2wozek i2miech", e = "i2kow i2miech", f = "i2iskr i2miech i2iskr", g = "i2kow i2wozek", w = "i2kociol i2iskr i2iskr", y = "i2kociol i2miech", N = "i2hut",
}

-- ---------- kociołek: BOILING POINT ----------
local INK, PAP, ZE, ZEC, ZEJ, MO, MOC = PAL.tusz, PAL.papier, PAL.i2zel, PAL.i2zelc, PAL.i2zelj, PAL.i2mos, PAL.i2mosc
local LA, LAJ, ZR, PT, PTC, PTJ, PR, PRC, SK, RO = PAL.i2law, PAL.i2lawj, PAL.i2zar, PAL.i2pat, PAL.i2patc, PAL.i2patj, PAL.i2par, PAL.i2parc, PAL.i2sko, PAL.i2roz
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function tarcza(o, x, y, z, r, g, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], g, r * q[2], k) end end
-- saganek z zupą na trzech nóżkach, pokrywka zamiast czapki. an: stoi 4, idzie 8, gwizd 2 (policzki pełne pary), zupa 3 (przechyla się, chlusta, zagląda do środka)
function L.kociol(rot, an, f)
	local o = R.model(rot, 1.85)
	local s, bob, chyl, bok, pok, buch = 0, 0, 0, 0, 0, 0
	if an == "stoi" then pok = f % 2 * .5 bob = ({ 0, .2, .4, .2 })[f + 1] elseif an == "idzie" then local a = f / 8 * 2 * pi s = sin(a) bob = abs(cos(a)) * 1.2 bok = s * 9 pok = abs(cos(a)) * .8
	elseif an == "gwizd" then buch = 1 pok = f == 0 and 1 or 2.6 bok = f * 6 - 3 else chyl = ({ -20, 42, 16 })[f + 1] pok = f == 0 and .4 or 0 end
	for i = 0, 2 do local a = i * 2.09 + .52 + (i == 1 and 0 or 0) local x, y = cos(a) * 3.6, sin(a) * 3 local u = max(0, s * (i - 1)) * 1.6 o:m(x, y, u, 2, 2.4, 3.6, ZEC) o:m(x, y - .6, u, 2.6, 3, 1.1, MOC) end
	local b = o:at(0, 0, (3 + bob) * .1, 0, 1, chyl, bok)
	kr(b, 0, 0, 0, 8, 1.4, buch == 1 and LA or ZEC) kr(b, 0, 0, 1.2, 11 + buch, 2, buch == 1 and LAJ or ZE) kr(b, 0, 0, 3, 12.6 + buch * 1.4, 4.4, ZE) kr(b, 0, 0, 7.2, 11 + buch, 1.6, ZE) kr(b, 0, 0, 8.6, 11.8, 1.4, MO) kr(b, 0, 0, 9.4, 10, .7, ZR) -- zupa po brzegi
	for i = 0, 2 do local a = i * 2.1 + f b:m(cos(a) * 3, sin(a) * 3, 9.8, 1.4, 1.4, .8, i == 0 and LAJ or i == 1 and PTJ or PAP) end
	for q = -1, 1, 2 do b:m(q * 6.8, 0, 6.6, 1.8, 2.6, 1, MO) b:m(q * 7.6, 0, 4.6, 1, 2.6, 2.6, MO) b:m(q * 6.8, 0, 3.8, 1.6, 2.6, 1, MO) end -- uszy garnka
	-- buzia
	local y = -6.4 - buch * .7
	for q = -1, 1, 2 do if buch == 1 then b:at(q * .24, y * .1, .56, 0, 1, 0, q * 24):m(0, 0, -.4, 2.4, .5, .8, INK) kr(b, q * 3.4, y + .2, 2.6, 3, 2.2, LAJ) else b:m(q * 2.4, y, 4.6, 2.6, .6, 2.6, PAP) b:m(q * 2.1, y - .3, 4.8, 1.2, .5, 1.6, INK) b:at(q * .25, y * .1, .74, 0, 1, 0, q * -18):m(0, -.2, 0, 3, .7, .8, MO) end end
	if buch == 1 then tarcza(b, 0, y - .2, 3.4, 2.6, .8, INK) else b:m(0, y, 2.6, an == "zupa" and 2 or 4, .6, an == "zupa" and 2 or .8, INK) b:m(1, y - .2, 2.8, .8, .5, .8, PAP) end
	b:m(-4.6, -5, 6.4, 1.6, 1, 3, LAJ) b:m(-4.6, -5.2, 5.4, 1, .8, 1.4, LAJ) -- zaciek
	-- chochla i pokrywka
	if an ~= "zupa" or f == 0 then
		local p = b:at(0, 0, (1 + pok * .22), 0, 1, 0, an == "gwizd" and f * 14 - 7 or s * -6) kr(p, 0, 0, 0, 11.4, 1.2, PTC) kr(p, 0, 0, 1, 8.6, 1.3, PT) kr(p, 0, 0, 2, 5, 1, PTJ) kr(p, 0, 0, 2.9, 2.4, 1.6, MO) p:at(.42, .2, .1, 0, 1, 0, 34):m(0, 0, 0, 1, 1, 6.4, SK)
		if pok > .4 then for i = 0, 3 do local a = i * pi / 2 + .6 + f kr(b, cos(a) * (5.6 + pok), sin(a) * (5.6 + pok), 9.6 + i % 2, 2.4 + pok * .3, 1.6 + pok * .4, i % 2 == 0 and PR or PRC) end end
	else local c = b:at(.56, -.3, .7, 0, 1, 20, 40) c:m(0, 0, 0, 1, 1, 9, SK) kr(c, 0, 0, 8.6, 3.4, 1.6, MO) if f == 1 then kr(b, 0, -4, 10, 6, 1.6, ZR) kr(b, 0, -6.6, 9, 4, 2, LAJ) end end
	return R.duszek(o, { prog = .5 })
end
-- pokrywka w locie i chlust zupy: 0-3 leci, potem plama
function Bo.POC.i2zupa(f) local o = R.model(45, 1.6) for i = 0, 3 do local a = i * pi / 2 + f * .8 kr(o, cos(a) * 1.8, sin(a) * 1.8, 1 + (i + f) % 3, 3.2 - i * .3, 2.4, i % 2 == 0 and ZR or LAJ) end o:m(0, 0, 3.4, 1.6, 1.6, 1.4, PTJ) o:m(1.4, -1, 1, 1.4, 1.4, 1.2, PAP) return R.duszek(o, { prog = .4 }) end
L.T = { i2kociol = { n = "BOILING POINT", hp = 430, exp = 156, zl = { 70, 104 }, r = 1.3, wys = 2.9, pas = 4, prog = 13, hoj = 2, od = 21, go = 40, re = .4, glos = { "g_babelki", .5, .9 }, odr = .1, panc = 25, dud = true, kol = { ZE, MO, ZR, PR } } }
L.STANY = { "i2gwizd", "i2zupa" }
for k, v in Bo.T do L.T[k] = v end for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.POC, L.SCENKI, L.SMIERC = Bo.POC, Bo.SCENKI, Bo.SMIERC
local RU = L.RU
function L.start(N)
	Bo.start(N, RU)
	local G, Be, obrot, gonKota, los, sila, sypnij = N.G, N.Be, N.obrot, N.gonKota, N.los, N.sila, N.sypnij
	local cPR, PARA, ZUP = O.c(PR), { PR, PRC }, { ZR, LAJ, PTJ }
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	-- kociołek: gwiżdże parą na krzyż, potem jeszcze raz na ukos, albo chlusta zupą w trzy miejsca, każde następne dalej
	function RU.i2kociol(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i2gwizd" then
			w.kx, w.ky = 0, 0
			if w.kro == 0 then w.kro = 1 w.a0 = G.cel(w, dx, dy) end
			for i = 1, 2 do if w.kro == i and w.t > .1 + (i - 1) * .85 then w.kro += 1 G.dzwiek("g_p5wieko", .6, 1.6 + i * .2) for k = 0, 3 do local r = w.a0 + (i - 1) * 45 + k * 90 local a, b = G.kier(r) Be.pas(w.x, w.y, r, 6.6, .72, .7, sila(w, 17, 23), w, function(X, Y) if k == 0 then G.dzwiek("g_p2deszcz", .7, 1.5) G.wstrzas(2) end for q = 1, 3 do sypnij(w.x + a * q * 2, w.y + b * q * 2, .6, 4, PARA, 5) end end, { od = 1, kolor = cPR }) end end end
			if w.t > 2 then stan(w, "stoi") w.odp = los(1, 1.7) end
		elseif st == "i2zupa" then
			if w.t < .4 then obrot(w, G.cel(w, dx, dy), 500 * dt)
			elseif w.kro == 0 then w.kro = 1 local a, b = G.kier(w.rot) local l = max(2.6, min(d, 7)) G.dzwiek("g_p2chlup", .9, .9) for i = -1, 1 do local e = l + i * 2.6 if e > 1.4 then local X, Y, dl = w.x + a * e, w.y + b * e, .62 + (i + 1) * .16 table.insert(N.poc, { typ = "i2zupa", x = w.x + a, y = w.y + b, z = 2, X0 = w.x + a, Y0 = w.y + b, X = X, Y = Y, t = 0, dl = dl, kto = w, fr = function(p) return floor(p.t * 12) % 4 end }) Be.strefa(X, Y, 1.7, dl, sila(w, 18, 24), w, function(x, y) sypnij(x, y, 1.4, 10, ZUP, 5) G.dzwiek("g_plusk", .5, 1) Be.kaluza(x, y, 1.3, 2.4, { dmg = sila(w, 5, 7), kolor = O.c(ZR) }) end, O.c(LAJ)) end end end
			if w.t > 1.6 then stan(w, "stoi") w.odp = los(.9, 1.5) end
		elseif gon then
			w.odp = max(0, (w.odp or .3) - dt) obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.odp <= 0 and d < 9 then stan(w, d < 5 and "i2gwizd" or "i2zupa") G.dzwiek("g_babelki", .7, 1.2) return end
			if d > 3.4 then w.stan = "idzie" gonKota(w, dx, dy, 4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st, an, f = w.stan, "stoi", floor(czas * 4 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8 elseif st == "i2gwizd" then an, f = "gwizd", floor(czas * 12) % 2 elseif st == "i2zupa" then an, f = "zupa", w.t < .4 and 0 or w.t < .8 and 1 or 2 end
	return duszek(`i2koc{an}{r}{f}`, L.kociol, r * 22.5, an, f)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, gwizd = 2, zupa = 3 } do for f = 0, n - 1 do d(`i2koc{an}{r}{f}`, L.kociol, r * 22.5, an, f) end end end
	Bo.zadania(d)
end
-- ---------- boss i kot ----------
L.krok, L.podloga, L.czysc = Bo.krok, Bo.podloga, Bo.czysc
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas) Bo.duszki(dodaj, duszek, czas) end
L.BOSS, L.WEJ = "i2kowal", "he only takes rush orders"
L.RADA = "Put an anvil between you and his swing. Forged weapons snap on it, and then he has nothing left to hold."
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P2.MOWA, Rz.P2.KOT, Rz.P2.RADAK, Rz.Z2
return L
