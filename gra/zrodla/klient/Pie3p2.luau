--!native
--!optimize 2
-- Piekło 3, poziom 2: NO BITE LAKE, zamarznięte jezioro wędkarzy. Namioty, przeręble, suszące się ryby i łódki, które nie zdążyły odpłynąć. Rządzi OLD MAN FROSTBITE (Pie3p2b.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Bo, Rz = require(script.Parent.Pie3p2b), require(script.Parent.Pie3c)
local L = { RU = {} }
local sin, cos, abs, pi, max, min, floor, atan2, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.atan2, math.sqrt
L.N, L.MO = "NO BITE LAKE", 8.7
L.LOSUJ = { gr = { r = 4, p = 3, b = 3, o = 3, s = 2, e = 3, f = 4, g = 2, w = 5, y = 3 }, ile = 35, N = 3, staw = 5, jez = 2 }
L.ODC = { PAL.i3wodj, .1, 1.02 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			-- środek jeziora: gruby, granatowy lód z siatką jaśniejszych spękań, dookoła przywiany śnieg
			local r = q.r
			if r > 20 then return q.k == 1 and "i3sni" or "i3snic", 0 elseif r > 18.6 + (q.k == 1 and .8 or 0) then return "i3snij", 0 end
			local u, v = q.dx + sin(q.dy * .7) * 1.4, q.dy + sin(q.dx * .6) * 1.4
			if abs(u % 7.4 - 3.7) < .42 and q.k == 1 or abs(v % 8.6 - 4.3) < .42 then return "i3lodc", 0 end
			return r > 15 and (q.k == 1 and "i3glej" or "i3gle") or q.k == 1 and "i3gle" or "i3glec", 0
		end
		-- szlak to wydeptana w śniegu ścieżka po lodzie, poza nią goły lód w łatach śniegu
		if q.sz < 1.5 then return q.k == 1 and "i3snij" or "i3sni", 0 elseif q.sz < 2 then return "i3snic", 0 end
		if q.rd and (q.rd < 2.4 or q.rd > 10.6 and q.rd < 12) then return "i3snij", 0 end
		if q.s > .4 then return q.k == 1 and "i3sni" or "i3snic", 0 end
		local u, v = x + sin(y * .6) * 1.6, y + sin(x * .5) * 1.6
		if abs(u % 9 - 4.5) < .4 or abs(v % 11 - 5.5) < .4 then return "i3lodc", 0 end
		return q.k == 1 and "i3glej" or "i3gle", 0
	end,
	sciany = { { "namiot", 8, 13 }, { "suszarnia", 10, 11 }, { "zaspa", 13, 6 }, { "bryla", 10, 8 }, { "beczka", 10, 9 }, { "skrzynia", 9, 9 }, { "lampa", 12, 13 }, { "sopel", 9, 9 }, { "sanki", 7, 13 }, { "lodka", 6, 17 }, { "tablica", 7, 15 }, { "jodla", 7, 9 }, { "iglo", 3, 26 } },
	luz = { { "przerebel", 24, 5 }, { "wedka", 26, 5 }, { "okruch", 60, 1.9 }, { "platki", 40, 2.2 }, { "trawka", 34, 2.2 }, { "rekaw", 10, 7 } },
	arena = { tron = false, tyl = { "chatka" }, mur = { { "namiot", 4 }, { "suszarnia", 3 }, { "beczka", 3 }, { "lodka", 2 }, { "lampa", 3 }, { "skrzynia", 2 } }, luz = { { "okruch", 8 }, { "platki", 6 } } },
	duza = { tyl = { "chatka" }, mur = { { "suszarnia", 2 }, { "namiot", 2 }, { "beczka", 2 }, { "lampa", 2 } }, luz = { { "wedka", 5 }, { "okruch", 8 } } },
	tematy = {
		{ tyl = { "namiot", "namiot" }, mur = { { "beczka", 2 }, { "skrzynia", 2 }, { "lampa", 1 } }, luz = { { "wedka", 5 } } }, -- obóz wędkarzy
		{ mur = { { "suszarnia", 6 }, { "beczka", 1 } }, luz = { { "okruch", 10 } } }, -- suszarnia ryb
		{ mur = { { "lodka", 4 }, { "sopel", 3 } }, luz = { { "okruch", 14 } } }, -- przystań, z której nikt nie odpłynął
		{ tyl = { "chatka" }, mur = { { "sanki", 2 }, { "beczka", 2 }, { "tablica", 1 } }, luz = { { "platki", 10 } } },
		{ mur = { { "tablica", 5 }, { "lampa", 1 } }, luz = { { "przerebel", 7 } } }, -- cienki lód
		{ mur = { { "zamro", 5 }, { "bryla", 2 } }, luz = { { "okruch", 12 } } },
		{ tyl = { "iglo", "iglo" }, mur = { { "zaspa", 3 }, { "skrzynia", 2 } }, luz = { { "wedka", 4 } } }, -- osiedle
	},
}
L.KTO = {
	r = "i3rozek i3rozek i3rozek", p = "i3balw i3balw", b = "i3mors i3rozek i3rozek", o = "i3nart i3rozek", s = "i3nart i3balw", e = "i3mors i3balw", f = "i3rozek i3balw i3rozek", g = "i3mors i3nart", w = "i3foka i3rozek i3rozek", y = "i3foka i3balw", N = "i3zamr",
}
-- ---------- foka: sędzia wszystkiego, tylko tu ----------
local INK, PAP = PAL.tusz, PAL.papier
local ME, MEJ, SNJ, CZ, ZL, GR, GRJ, KO, LOK = PAL.i3met, PAL.i3metj, PAL.i3snij, PAL.i3czer, PAL.i3zlo, PAL.i3gra, PAL.i3graj, PAL.i3kos, PAL.i3lodk
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function pilka(b, x, y, z, k, f) local u = b:at(x * .1, y * .1, z * .1, f * 30, k or 1) kr(u, 0, 0, 0, 5, 5, CZ) kr(u, 0, 0, 1, 6, 3, SNJ) for i = 0, 2 do local a = i * 2.09 u:m(cos(a) * 2.6, sin(a) * 2.6, .8, 2, 2, 3.4, CZ) end kr(u, 0, 0, 4.4, 2.6, .8, ZL) end
-- an: stoi 4 (piłka na nosie), idzie 8 (podskakuje na brzuchu), podbija 2, klaszcze 4 (bez piłki, czeka aż wróci)
function L.foka(rot, an, f)
	local o = R.model(rot, 1.8)
	local z, chyl, gl, ma, le = 0, 0, 0, true, 40
	if an == "stoi" then z = ({ 0, .2, .4, .2 })[f + 1] gl = ({ 0, 2, 4, 2 })[f + 1] elseif an == "idzie" then local a = f / 8 * 2 * pi z = max(0, sin(a)) * 2 chyl = sin(a) * 9 le = 40 + sin(a) * 40 elseif an == "podbija" then gl = f == 0 and 22 or -26 z = f == 0 and -.2 or .6 ma = f == 0 le = f == 0 and 20 or 70 else ma = false gl = 8 le = f % 2 == 0 and 14 or 58 end
	local t = o:at(0, .3, z * .1, 0, 1, chyl) kr(t, 0, 0, 0, 9.4, 5.4, ME) kr(t, 0, 3.4, 0, 7, 4, ME) kr(t, 0, 5.8, .2, 4.4, 2.8, ME) for q = -1, 1, 2 do t:at(q * .1, .78, .1, q * 30, 1, 24 + (an == "klaszcze" and f % 2 * 20 or 0)):m(0, 1.6, 0, 2.6, 4.6, 1, GRJ) end
	local b = t:at(0, -.16, .3, 0, 1, -6) kr(b, 0, 0, 0, 8.6, 5, ME) kr(b, 0, 0, 4.4, 7.2, 3, ME) b:m(0, -3.6, 0, 5, 1, 6, MEJ) b:m(0, -3.2, 5.6, 4, .8, 1.4, MEJ)
	kr(b, 0, 0, 6.2, 7.8, 1.4, GR) b:m(0, -4, 5.4, 3, .6, 2.2, CZ) b:m(0, -4.2, 6, 1, .5, 1, ZL) -- muszka
	for q = -1, 1, 2 do local r = b:at(q * .38, -.1, .34, 0, 1, an == "klaszcze" and -70 or -20, -q * (an == "klaszcze" and (f % 2 == 0 and -14 or 30) or le)) r:m(0, 0, -5, 1.6, 3, 5.4, GRJ) r:m(0, 0, -5.4, 1.9, 3.4, 1.2, ME) end
	local h = b:at(0, -.04, .74, 0, 1, gl) h:m(0, 0, 0, 6.6, 6, 4.6, ME) h:m(0, 0, .7, 7.2, 5.4, 3, ME) h:m(0, -3.4, .4, 4, 1.6, 2.2, MEJ) h:m(0, -4.4, 1.8, 1.6, .8, 1.1, INK) for q = -1, 1, 2 do for i = 0, 1 do h:m(q * 2.8, -3.6, .8 + i * .8, 2, .3, .3, PAP) end h:m(q * 1.9, -3, 2.2, 1.7, .5, 1.8, PAP) h:m(q * 1.7, -3.3, 2.3, .9, .4, 1.3, INK) h:at(q * .19, -.32, .42, 0, 1, 0, q * -24):m(0, 0, 0, 2.8, .7, 1, GR) end h:m(0, -4.3, .3, 1.8, .4, .5, INK)
	if ma then pilka(h, 0, -.8, an == "podbija" and 5 or 4.8, 1, f) end
	if an == "klaszcze" then for i = 0, 1 do h:m((i * 2 - 1) * 4.4, -2, 6 + (f + i) % 2 * 1.4, .8, .8, 1.6, ZL) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
function Bo.POC.i3pilka(f) local o = R.model(45, 1.8) pilka(o, 0, 0, 0, 1.15, f) return R.duszek(o, { prog = .4 }) end
L.T = { i3foka = { n = "SEAL OF DISAPPROVAL", hp = 260, exp = 118, zl = { 54, 82 }, r = 1, wys = 2.7, pas = 3.9, prog = 11, hoj = 1, od = 23, go = 40, re = .35, glos = { "g_wilk", .5, 1.6 }, odr = .3, kol = { ME, MEJ, GRJ, CZ } } }
L.STANY = { "i3podbija", "i3klaszcze" }
for k, v in Bo.T do L.T[k] = v end for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.POC, L.SCENKI, L.SMIERC = Bo.POC, Bo.SCENKI, Bo.SMIERC
local RU = L.RU
function L.start(N)
	Bo.start(N, RU)
	local G, Be, obrot, gonKota, los, sila, sypnij = N.G, N.Be, N.obrot, N.gonKota, N.los, N.sila, N.sypnij
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	-- foka: podbija piłkę nosem, a ta odbija się trzy razy, za każdym razem bliżej kotka, i sama wraca na nos
	function RU.i3foka(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i3podbija" then
			w.kx, w.ky = 0, 0 if w.t < .35 then obrot(w, G.cel(w, dx, dy), 500 * dt) end
			if w.t > .5 then stan(w, "i3klaszcze") w.px, w.py, w.od_ = w.x, w.y, 0 end
		elseif st == "i3klaszcze" then
			w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 200 * dt)
			if w.kro < 3 and w.t > w.od_ then
				-- każdy skok celuje od nowa, ale leci najwyżej 5 klocków
				w.kro += 1 local X, Y = w.x + dx, w.y + dy local a, b = X - w.px, Y - w.py local l = max(.1, sqrt(a * a + b * b)) local s = min(l, w.kro == 1 and 6 or 4.4) X, Y = w.px + a / l * s, w.py + b / l * s local T = w.kro == 1 and .62 or .56 w.od_ += T
				table.insert(N.poc, { typ = "i3pilka", x = w.px, y = w.py, z = w.kro == 1 and 3 or .4, X0 = w.px, Y0 = w.py, X = X, Y = Y, t = 0, dl = T, kto = w, fr = function(p) return floor(p.t * 12) % 4 end }) w.px, w.py = X, Y
				Be.strefa(X, Y, 1.75, T, sila(w, 16, 22), w, function(x, y) G.dzwiek("g_p2guma", .8, 1.2) G.wstrzas(2) sypnij(x, y, 1.2, 8, { SNJ, LOK }, 5) end)
			elseif w.kro == 3 and w.t > w.od_ then w.kro = 4 table.insert(N.poc, { typ = "i3pilka", x = w.px, y = w.py, z = .4, X0 = w.px, Y0 = w.py, X = w.x, Y = w.y, t = 0, dl = .7, kto = w, fr = function(p) return floor(p.t * 10) % 4 end }) end
			if w.t > 2.6 then stan(w, "stoi") w.odp = los(.9, 1.6) G.dzwiek("g_p2klask", .4, 1.3) end
		elseif gon then
			w.odp = max(0, (w.odp or .4) - dt) obrot(w, G.cel(w, dx, dy), 340 * dt)
			if w.odp <= 0 and d < 10 then stan(w, "i3podbija") return end
			if d > 7 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) elseif d < 3.6 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.2, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st, an, f = w.stan, "stoi", floor(czas * 4 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8 elseif st == "i3podbija" then an, f = "podbija", w.t < .38 and 0 or 1 elseif st == "i3klaszcze" or st == "oglusz" then an, f = "klaszcze", floor(czas * 7) % 4 end
	return duszek(`i3foka{an}{r}{f}`, L.foka, r * 22.5, an, f)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, podbija = 2, klaszcze = 4 } do for f = 0, n - 1 do d(`i3foka{an}{r}{f}`, L.foka, r * 22.5, an, f) end end end
	Bo.zadania(d)
end
-- ---------- boss i kot ----------
L.krok, L.podloga, L.czysc = Bo.krok, Bo.podloga, Bo.czysc
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas) Bo.duszki(dodaj, duszek, czas) end
L.BOSS, L.WEJ = "i3dziad", "it was THIS big. nobody believes him"
L.RADA = "The fish jump straight at you. Keep his red float between you and the hole, and they take him instead."
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P2.MOWA, Rz.P2.KOT, Rz.P2.RADAK, Rz.Z2
return L
