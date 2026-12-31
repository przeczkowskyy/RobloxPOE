--!native
--!optimize 2
-- Piekło 1, poziom 2: THE WAITING FIELDS, poczekalnia bez końca. Pola świec, sznury, ławki i namioty tych, co czekają od wczoraj.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Bo, Rz = require(script.Parent.Pie1p2b), require(script.Parent.Pie1c)
local L = { RU = {} }
local floor, atan2 = math.floor, math.atan2
local sin, cos, abs, pi, max, min, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.sqrt
L.N, L.MO = "THE WAITING FIELDS", 8.1
L.LOSUJ = { gr = { r = 4, p = 3, b = 3, o = 5, s = 4, e = 3, f = 4, g = 2, w = 5 }, ile = 35, N = 3, staw = 0 }
L.ODC = { PAL.i1roz, .1, 1.02 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			-- arena jak siatka na motyle: obręcze i promienie
			local r = q.r
			if r < 19 then local a = (atan2(q.dy, q.dx) / (2 * math.pi) * 16 + .5) % 1 if r % 4.7 < 1 or r > 3 and a < 1.6 / (r + 1) then return "i1bruj", 1 end return "i1popj", 0 end
			return q.k == 1 and "i1pop" or "i1popc", 0
		end
		if q.sz < 1.9 then return (floor(x + 200) // 2 + floor(y + 200) // 2) % 2 == 0 and "i1bru" or "i1bruj", 1 end
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return "i1bruj", 1 end
		if q.pole then return floor(x + y + 400) % 4 < 2 and "i1popj" or "i1pop", 0 end
		return L.baza.popiol(q)
	end,
	spod = function(_, _, q) return q.pole and "i1popc" or q.k == 1 and "i1zar" or "i1spal" end,
	sciany = { { "swiece", 14, 8 }, { "lampa", 13, 13 }, { "lawka", 9, 12 }, { "tablica", 9, 12 }, { "automat", 4, 22 }, { "sznurX", 6, 11 }, { "sznurY", 6, 11 }, { "glaz", 8, 9 }, { "bagaz", 6, 14 } },
	luz = { { "bilety", 120, 1.5 }, { "trawka", 60, 1.6 }, { "iskry", 16, 3 }, { "duch", 10, 9 } },
	arena = { tron = false, tyl = { "regal", "regal" }, mur = { { "siatka", 3 }, { "sloik", 6 }, { "gablota", 3 }, { "regal", 1 }, { "lampa", 2 } }, luz = { { "bilety", 8 } } },
	duza = { tyl = { "okienko" }, mur = { { "sznurX", 2 }, { "sznurY", 2 }, { "lampa", 2 }, { "tablica", 2 } }, luz = { { "bilety", 16 } } },
	tematy = {
		{ mur = { { "swieczki", 3 } }, luz = { { "iskry", 6 } }, pole = "zboze" }, -- pole świec
		{ tyl = { "okienko" }, mur = { { "kolejka", 2 }, { "sznurX", 2 }, { "sznurY", 2 }, { "automat", 1 } }, luz = { { "bilety", 18 } } }, -- kasa
		{ mur = { { "biwak", 4 }, { "bagaz", 3 } }, luz = { { "bilety", 6 } } }, -- obozowisko w kolejce
		{ mur = { { "lawka", 5 }, { "tablica", 2 }, { "duch", 3 } }, luz = { { "bilety", 14 } } }, -- poczekalnia
		{ mur = { { "sloik", 5 }, { "siatka", 2 }, { "gablota", 2 } }, luz = { { "trawka", 10 } } }, -- obóz łowcy
		{ mur = { { "swiece", 4 } }, luz = { { "iskry", 10 } }, pole = "kuku" },
		{ tyl = { "kolejka", "kolejka" }, mur = { { "sznurX", 3 }, { "sznurY", 3 }, { "tablica", 1 } }, luz = { { "bilety", 20 } } },
	},
}
L.KTO = {
	r = "i1diab i1diab i1diab", p = "i1waliz i1waliz", b = "i1cerb i1diab i1diab", o = "i1swiec i1diab i1diab", s = "i1swiec i1waliz", e = "i1cerb i1swiec", f = "i1diab i1waliz i1swiec", g = "i1cerb i1waliz", w = "i1bram i1diab i1diab", N = "i1auto",
}

-- ---------- bramkarz: NOT ON THE LIST ----------
local INK, PAP, ZL, ZLC, CZ, BO, BOC = PAL.tusz, PAL.papier, PAL.i1zl, PAL.i1zlc, PAL.i1czer, PAL.i1bord, PAL.i1bordc
local GR, GRJ, AT, WO, DR, DI, DIC = PAL.i1gran, PAL.i1granj, PAL.i1atr, PAL.i1wosk, PAL.i1drz, PAL.i1dia, PAL.i1diac
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
-- barczysty diabeł w garniturze i ciemnych okularach, w łapie lista. an: stoi 4, idzie 8, lista 2 (szuka na liście), stempel 3, sznur 2
function L.bram(rot, an, f)
	local o = R.model(rot, 1.85)
	local s, bob, chyl, pr, le, gb = 0, 0, 2, { -58, 10, -50 }, { -10, 18, -14 }, 0
	if an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] elseif an == "idzie" then local a = f / 8 * 2 * pi s = sin(a) bob = abs(cos(a)) * 1 gb = s * 5 le = { -s * 30, 18, -14 }
	elseif an == "lista" then le = { -70, 0, -60 } gb = f * 12 - 6 chyl = 6 elseif an == "stempel" then le = ({ { -170, 10, 0 }, { -84, 4, 0 }, { -60, 4, 0 } })[f + 1] chyl = ({ -12, 20, 16 })[f + 1]
	else le = f == 0 and { -40, 70, -60 } or { -96, 0, 0 } pr = f == 0 and { -40, 70, -60 } or { -96, 0, 0 } chyl = f == 0 and -8 or 10 end
	for q = -1, 1, 2 do local k = -s * q * 2.4 o:m(q * 2.4, k - .5, max(0, s * q) * 1.6, 3.2, 4.4, 1.6, INK) o:m(q * 2.4, k * .5, 1.4 + max(0, s * q), 2.8, 2.8, 3.4, AT) end
	local b = o:at(0, 0, (4.4 + bob) * .1, 0, 1, chyl)
	-- klata szersza niż drzwi, biała koszula i muszka
	b:m(0, 0, 0, 7.4, 5, 3, GR) b:m(0, 0, 2.6, 10, 6, 3.4, GR) b:m(0, 0, 5.6, 12.4, 6.6, 3, GR) b:m(0, 0, 8, 10, 5.4, 1.2, GR) b:m(0, -3.1, 1, 3, .7, 7, WO) for q = -1, 1, 2 do b:at(q * .22, -.34, .4, 0, 1, 0, q * 12):m(0, 0, -1.4, 1.6, .6, 6, GRJ) b:m(q * 1.2, -3.9, 7, 2, .8, 1.8, CZ) end b:m(0, -4.1, 7.4, 1, .8, 1.1, BO) b:m(0, -3.6, 4, .8, .4, .8, INK) b:m(0, -3.6, 2, .8, .4, .8, INK)
	b:m(3.4, -3.6, 5.4, 2.4, .5, 1.5, ZL) b:m(3.4, -3.9, 5.8, 1.6, .3, .6, INK) -- plakietka
	local t = b:at(0, .26, .08, 0, 1, -40 - s * 8) t:m(0, 1, 0, 1, 1.1, 5, DI) t:m(0, 1, 4.6, 2.8, 1.1, 1.4, DI) t:m(0, 1, 5.8, 1.4, 1, 1, DI)
	local function reka(q, r) local a = b:at(q * .62, 0, .78, 0, 1, r[1], -q * r[2]) a:m(0, 0, -4.4, 3.6, 3.6, 5, GR) local e = a:at(0, 0, -.42, 0, 1, r[3]) e:m(0, 0, -3.4, 3, 3, 3.6, GR) e:m(0, 0, -3.8, 3.2, 3.2, .8, WO) e:m(0, 0, -5.8, 3.4, 3.2, 2.4, DI) return e end
	local P, Q = reka(-1, pr), reka(1, le)
	if an ~= "sznur" then local c = P:at(0, -.1, -.5, 0, 1, 118) c:m(0, 0, -1, 5.4, .8, 7, DR) c:m(0, -.5, -.4, 4.6, .5, 5.8, PAP) for i = 0, 3 do c:m(-.3, -.8, .4 + i * 1.3, 3, .3, .5, INK) c:m(1.8, -.8, .4 + i * 1.3, .6, .3, .6, CZ) end c:m(0, -.6, 5.4, 2, .8, 1.2, ZL) end
	if an == "stempel" then local c = Q:at(0, 0, -.56, 0, 1, 180) c:m(0, 0, 0, 1.4, 1.4, 2.6, DR) c:m(0, 0, 2.2, 5, 4, 1.6, BO) c:m(0, 0, 3.6, 5.4, 4.4, .7, CZ) end
	if an == "sznur" then for _, z in { P, Q } do local c = z:at(0, 0, -.56, 0, 1, 180) c:m(0, 0, -3, 1.2, 1.2, 9, ZL) c:m(0, 0, 5.8, 2, 2, 1.4, ZLC) c:m(0, 0, -4, 3, 3, 1, ZLC) end end
	-- głowa mała jak na te bary: rogi, okulary, słuchawka
	local h = b:at(0, -.05, .9, 0, 1, 0, gb)
	h:m(0, 0, 0, 6.8, 5.8, 6, DI) h:m(0, -.2, 0, 7.4, 5.8, 2.6, DI) for q = -1, 1, 2 do h:m(q * 3, .4, 5.6, 1.9, 1.5, 2.2, DI) h:m(q * 3.1, .4, 7.6, 1, 1.1, 1, DI) local r = h:at(q * .14, -.12, .58, 0, 1, -10, q * 12) r:m(0, 0, 0, 1.7, 1.7, 1.8, WO) r:m(q * .2, 0, 1.6, 1, 1, 1.4, PAL.i1woskc) h:m(q * 1.7, -3.1, 2.9, 2.9, .5, 1.9, INK) h:m(q * 1.7 - .6, -3.4, 3.9, .8, .3, .6, PAP) h:m(q * 3.6, -1.4, 3.6, .5, 3.6, .7, INK) end h:m(0, -3.1, 3.7, 1.4, .5, .6, INK)
	h:m(0, -3.2, 1.9, 1.2, .6, .8, DIC) h:m(0, -3.1, .7, an == "stempel" and 2.6 or 3.2, .5, an == "stempel" and 1 or .5, INK) h:m(1, -3.2, .3, .7, .4, .7, PAP) h:m(-3.8, -.2, 1.8, .8, 1.4, 1.6, INK) for i = 0, 2 do h:m(-3.8, .6 + i * .5, .8 - i * .9, .5, .5, 1, PAP) end
	return R.duszek(o, { prog = .5 })
end
-- słupek ze sznurem wbity w ziemię i pieczątka „DENIED”
function Bo.POC.i1slup(f) local o = R.model(45, 1.5) kr(o, 0, 0, 0, 5, 1.2, ZLC) o:m(0, 0, 1, 1.4, 1.4, 11, ZL) kr(o, 0, 0, 11.6, 2.8, 1.8, ZL) kr(o, 0, 0, 9.4, 2.6, 1, CZ) o:m(0, 0, 13.4, 1, 1, .8, f % 2 == 0 and PAL.i1plom or PAP) return R.duszek(o, { prog = .4 }) end
L.T = { i1bram = { n = "NOT ON THE LIST", hp = 420, exp = 150, zl = { 66, 100 }, r = 1.25, wys = 3.3, pas = 4.6, prog = 13, hoj = 2, od = 21, go = 40, re = .4, glos = { "g_goliat", .4, 1.2 }, odr = .1, panc = 25, dud = true, kol = { GR, DI, CZ, ZL } } }
L.STANY = { "i1lista", "i1stempel", "i1sznur" }
for k, v in Bo.T do L.T[k] = v end for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.POC, L.SCENKI, L.SMIERC = Bo.POC, Bo.SCENKI, Bo.SMIERC
local RU = L.RU
function L.start(N)
	Bo.start(N, RU)
	local G, Be, obrot, gonKota, los, sila, sypnij = N.G, N.Be, N.obrot, N.gonKota, N.los, N.sila, N.sypnij
	local cCZ, cRO = O.c(CZ), O.c(PAL.i1roz)
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	-- bramkarz: sprawdza listę (nikogo na niej nie ma), stawia sznur w poprzek drogi i przybija ODMOWĘ
	function RU.i1bram(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i1lista" then
			obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.t > .7 then stan(w, w.sznur and "i1sznur" or "i1stempel") w.sznur = not w.sznur end
		elseif st == "i1sznur" then
			if w.kro == 0 and w.t > .2 then
				w.kro = 1 w.rot = G.cel(w, dx, dy) local a, b = G.kier(w.rot) local X, Y = w.x + dx + a * .6, w.y + dy + b * .6 local rot = w.rot + 90 local u, v = G.kier(rot)
				G.dzwiek("g_p2lina", .8, 1.1)
				for q = -1, 1, 2 do local x, y = X + u * q * 4.4, Y + v * q * 4.4 if not G.zajete(x, y) then table.insert(Be.poc, { typ = "i1slup", x = x, y = y, z = 0, t = 0, dl = 1.15, stoi = true, kto = w, fr = function(p) return floor(p.t * 8) % 2 end }) end end
				Be.pas(X - u * 4.4, Y - v * 4.4, rot, 8.8, .8, .85, sila(w, 16, 22), w, function() G.dzwiek("g_p2lina", 1, .8) sypnij(X, Y, 2, 12, { CZ, ZL }, 6) end, { kolor = cCZ, ef = "podrzut" })
			end
			if w.t > 1.2 then stan(w, "stoi") w.odp = los(.6, 1) end
		elseif st == "i1stempel" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 400 * dt) if d > 3.2 then gonKota(w, dx, dy, 8, dt) end
			elseif w.kro == 0 then w.kro = 1 local a, b = G.kier(w.rot) local X, Y = w.x + a * 2.8, w.y + b * 2.8 w.sx, w.sy = X, Y Be.strefa(X, Y, 2.3, .55, sila(w, 22, 29), w, function(e, f) G.wstrzas(4) G.dzwiek("wielkie", .8, 1.1) sypnij(e, f, 2, 18, { CZ, BO, PAP }, 7) end, cCZ) end
			if w.t > 1.5 then stan(w, "stoi") w.odp = los(1, 1.7) end
		elseif gon then
			w.odp = max(0, (w.odp or .3) - dt) obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.odp <= 0 and d < 7.5 then stan(w, "i1lista") G.dzwiek("papier", .7, .8) return end
			if d > 3.2 then w.stan = "idzie" gonKota(w, dx, dy, 4.6, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st, an, f = w.stan, "stoi", floor(czas * 4 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8 elseif st == "i1lista" then an, f = "lista", floor(w.t * 5) % 2 elseif st == "i1stempel" then an, f = "stempel", w.t < .82 and 0 or w.t < 1 and 1 or 2 elseif st == "i1sznur" then an, f = "sznur", w.t < .25 and 0 or 1 end
	return duszek(`i1bram{an}{r}{f}`, L.bram, r * 22.5, an, f)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, lista = 2, stempel = 3, sznur = 2 } do for f = 0, n - 1 do d(`i1bram{an}{r}{f}`, L.bram, r * 22.5, an, f) end end end
	Bo.zadania(d)
end
-- ---------- łowca dusz i reszta ----------
L.krok, L.podloga, L.czysc = Bo.krok, Bo.podloga, Bo.czysc
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas) Bo.duszki(dodaj, duszek, czas) end
L.BOSS, L.WEJ = "i1lowca", "he collects souls. yours would complete the set"
L.RADA = "If his net gets you, forget him and run back into your body. He will not believe his eyes."
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P2.MOWA, Rz.P2.KOT, Rz.P2.RADAK, Rz.NUMEREK
return L
