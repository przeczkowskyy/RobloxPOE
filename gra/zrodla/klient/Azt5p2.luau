--!native
--!optimize 2
-- Kraina ruin 5, poziom 2: TURQUOISE VAULTS, skarbce w środku piramidy. Nowy potwór: BIG MOUTH. Boss THE THREE WISE IDOLS mieszka w Azt5p2b.luau, wygląd w Azt5p2d.luau.
local PAL = require(script.Parent.Paleta)
local O, M = require(script.Parent.Obraz), require(script.Parent.Azt5m)
local Bo = require(script.Parent.Azt5p2b)
local L = { POC = Bo.POC, T = Bo.T, RU = {} }
local abs, floor, max, min, pi, sin, sqrt = math.abs, math.floor, math.max, math.min, math.pi, math.sin, math.sqrt
L.N, L.MO = "TURQUOISE VAULTS", 7.6
L.LOSUJ = { gr = { r = 5, p = 3, b = 3, o = 3, s = 3, e = 3, f = 3, g = 2 }, ile = 36, N = 2, boss = "M" }
L.ODC = { PAL.a5tuc, .24, .96 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			-- arena: trójkąt trzech bożków, w środku złota tarcza
			local r = q.r
			if r > 19.6 then return "a5tuc", 0 end
			if r > 18.4 then return "a5zlc", 1 end
			if r > 16.8 then return floor(math.atan2(q.dy, q.dx) / pi * 15 + 30) % 3 == 0 and "a5zl" or "aztcync", 1 end
			if r > 16 then return "a5zlc", 1 end
			if r < 4.4 then return r > 3.4 and "a5zlc" or r < 1.4 and "aztcync" or "a5zl", 1 end
			for i = 0, 2 do local a = (i * 120 - 45) * pi / 180 local u, v = q.dx - math.cos(a) * 10, q.dy - math.sin(a) * 10 local e = math.sqrt(u * u + v * v) if e < 3.4 then return e > 2.4 and "a5zlc" or "aztcync", 1 end
				local s, t = q.dx * math.cos(a) + q.dy * math.sin(a), abs(q.dy * math.cos(a) - q.dx * math.sin(a)) if s > 0 and s < 10 and t < 1 then return "a5tuj", 1 end end
			local e = r % 4 if r > 5 and e < .9 then return "a5tuc", 1 end
			return q.k == 1 and "a5tu" or "a5tuc", 1
		end
		if q.sz < 1.7 then return q.k == 1 and "aztplyt" or "aztplytc", 1 end
		if q.sz < 2.5 then return "a5zlc", 1 end
		if q.rd then local r = q.rd if r < 3 then return "a5zl", 1 elseif r > 6 and r < 7 or r > 11 and r < 12 then return "a5zl", 1 end end
		local a, b = floor(x) % 5, floor(y) % 5
		if a == 0 or b == 0 then return "a5tuc", 0 end
		if a == 2 and b == 2 and (floor(x / 5) + floor(y / 5)) % 2 == 0 then return "a5tuj", 0 end
		return (floor(x / 5) + floor(y / 5)) % 2 == 0 and "a5tu" or "aztkamc", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "a5tuc" or "a5tu" end,
	sciany = { { "skarb", 12, 10 }, { "polka", 12, 10 }, { "skrzynie", 8, 12 }, { "misa", 12, 11 }, { "filar", 9, 11 }, { "dzbany", 8, 10 } },
	luz = { { "monety", 46, 2.4 }, { "plyta", 14, 6 }, { "pioro", 6, 9 }, { "lapka", 8, 8 } },
	arena = { tyl = { "dmaska" }, mur = { { "misa", 5 }, { "skarb", 3 }, { "filar", 2 } }, luz = {} },
	duza = { tyl = { "tron" }, mur = { { "skarb", 3 }, { "polka", 2 }, { "posag", 2 } }, luz = { { "monety", 8 } }, pole = "kuku" },
	tematy = {
		{ mur = { { "skarb", 3 }, { "skrzynie", 2 } }, luz = { { "monety", 8 } }, pole = "kuku" }, -- skarbiec
		{ mur = { { "polka", 4 }, { "dzbany", 1 } }, luz = { { "plyta", 2 } }, pole = "kuku" }, -- magazyn masek
		{ tyl = { "dmaska" }, mur = { { "misa", 2 }, { "skrzynie", 1 } }, luz = { { "monety", 4 }, { "krpl", 1 } }, pole = "zboze" }, -- wielka maska
		{ mur = { { "filar", 4 }, { "posag", 1 } }, luz = { { "plyta", 4 } }, pole = "kuku" }, -- sala kolumn
		{ mur = { { "zebatka", 3 }, { "kalendarz", 1 } }, luz = { { "plyta", 2 } }, pole = "kuku" }, -- zapasowe koła kalendarza
		{ tyl = { "oltarz" }, mur = { { "misa", 2 }, { "posag", 2 } }, luz = { { "mata", 2 }, { "monety", 3 } }, pole = "zboze" }, -- grobowiec
		{ mur = { { "stol", 1 }, { "gong", 1 }, { "polka", 1 } }, luz = { { "mata", 1 }, { "monety", 5 } }, pole = "kuku" }, -- liczenie złota
	},
}
-- ---------- potwory ----------
-- nowy: wielka maska z turkusu. Rzuca własną szczęką jak pułapką, a potem musi po nią wrócić
L.T.a5czacha = { n = "BIG MOUTH", hp = 440, exp = 104, zl = { 26, 41 }, r = .95, wys = 2.4, pas = 3.6, prog = 10, hoj = 1, od = 23, go = 40, re = .3, glos = { "drewno", .6, 1.3 }, odr = .35, panc = 15, dud = true, bije = 2.2, kol = { PAL.a5tu, PAL.a5tuj, PAL.a5tuc, PAL.a5per } }
L.KTO = { r = "a5kakao a5kakao a5czacha", p = "a5czacha a5czacha", b = "a5dzien a5kakao a5jajo", o = "a5plaszcz a5czacha", s = "a5plaszcz a5czacha", e = "a5dzien a5czacha", f = "a5plaszcz a5jajo a5czacha", g = "a5dzien a5plaszcz", N = "a5skarb" }
L.STANY = { "a5pluje", "a5bez" } for _, s in Bo.STANY do table.insert(L.STANY, s) end
local G_, poc_ = nil, nil
function L.start(N)
	G_, poc_ = N.G, N.poc Bo.start(N, L.RU)
	local G, Be, obrot, gonKota, sila, los, sypnij, poc = N.G, N.Be, N.obrot, N.gonKota, N.sila, N.los, N.sypnij, N.poc
	local cTU, KAF = O.c(PAL.a5tuj), { PAL.a5tu, PAL.a5tuj, PAL.a5per }
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	-- szczęka leci łukiem pod kotka i leży rozwarta; kto na nią wejdzie, tego łapie. Maska bez szczęki jest bezbronna i skacze po swoją zgubę
	function L.RU.a5czacha(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a5pluje" then
			if w.t < .4 then obrot(w, G.cel(w, dx, dy), 380 * dt)
			elseif w.kro == 0 then
				w.kro = 1 local X, Y = w.x + dx + G.zx(w, .4), w.y + dy + G.zy(w, .4) X, Y = G.wolne(X, Y) w.sz = { X, Y } G.dzwiek("rzut", .8, .8)
				table.insert(poc, { typ = "a5szczeka", x = w.x, y = w.y, z = 1, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .6, kto = w, po = function(x, y) local p = { typ = "a5szczeka", x = x, y = y, z = 0, stoi = true, t = 0, dl = 9, kto = w } w.szp = p table.insert(poc, p) end })
				Be.strefa(X, Y, 1.7, .6, sila(w, 17, 23), w, function(x, y) sypnij(x, y, 1, 8, KAF, 5) G.dzwiek("g_trzask", .7, .8) end, cTU)
			end
			if w.t > .8 then stan(w, "a5bez") G.dzwiek("g_piskK", .4, .6) end
		elseif w.stan == "a5bez" then
			local p = w.szp local a, b = (p and p.x or w.sz and w.sz[1] or w.x) - w.x, (p and p.y or w.sz and w.sz[2] or w.y) - w.y local e = sqrt(a * a + b * b)
			-- rozwarta szczęka na podłodze: druga szansa
			if p and p.t > .5 and not w.lap and (w.x + dx - p.x) ^ 2 + (w.y + dy - p.y) ^ 2 < 1.7 then w.lap = true p.a5z = p.t + .3 Be.strefa(p.x, p.y, 1.5, .3, sila(w, 13, 17), w, function(x, y) G.dzwiek("g_sidla", .8, 1.1) sypnij(x, y, .8, 5, KAF, 4) end, cTU, "korzen") end
			if w.t > .7 then obrot(w, G.kat(a, b), 500 * dt) gonKota(w, a, b, 3.4, dt) end
			if e < 1 and w.t > .8 or w.t > 6 then if p then p.t = p.dl + 1 end w.szp, w.sz, w.lap = nil, nil, nil stan(w, "stoi") w.odp = los(.8, 1.4) G.dzwiek("g_p4klik", .8, .7) sypnij(w.x, w.y, .8, 6, KAF, 4) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .9)) - dt) obrot(w, G.cel(w, dx, dy), 360 * dt)
			if w.odp <= 0 and d < 7.5 then stan(w, "a5pluje") G.dzwiek("drewno", .7, .8) return end
			if d > 3.4 then w.stan = "idzie" gonKota(w, dx, dy, 5.8, dt) else w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if w.typ ~= "a5czacha" then return Bo.rysuj(w, duszek, czas, r) end
	local st, t = w.stan, w.t local an, f = "stoi", floor(czas * 5 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8 elseif st == "a5pluje" then an, f = "rzuca", t < .2 and 0 or t < .4 and 1 or 2 elseif st == "a5bez" then an, f = "bez", floor(czas * 6) % 4 end
	return duszek(`a5czacha{an}{r}{f}`, M.czacha, r * 22.5, an, f)
end
function L.zadania(l, duszek)
	Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end)
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, rzuca = 3, bez = 4 } do for f = 0, n - 1 do table.insert(l, function() duszek(`a5czacha{an}{r}{f}`, M.czacha, r * 22.5, an, f) end) end end end
end
local Z = require(script.Parent.Azt5z) L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Z.P2.MOWA, Z.P2.KOT, Z.P2.RADAK, Z.ZNAJ
L.GLOSY = {
	P = { a5czacha = { cz = { "drewno", .3, 1.5 }, at = { "g_trzask", .7, 1 }, st = { a5pluje = { "drewno", .8, 1.2 }, a5bez = { "g_piskK", .5, .6 } } } },
	-- trzeci bożek przy swoim ciosie milczy i tak ma być
	B = { a5tri = {
		ryczy = { "g_gong", 1.3, .6 }, scena = { "g_dzwon", .8, .7 }, a5tza1 = { "g_lew", .5, 1 }, a5tza2 = { "g_kroki", .8, .8 }, a5tpokaz = { "g_dzwon", 1, .7 }, a5tzle = { "g_smiechM", .9, .8 }, a5tzam = { "g_kamien", 1, .6 }, a5twieko = { "g_lew", .8, .7 },
		a5tgada = { "g_p5kamlot", 1.2, .9 }, a5tszal = { "g_lew", 1.3, 1.1 }, a5tklask = { "g_lew", .6, 1.2 }, a5tokno = { "g_mysz", 1, 1.2 }, a5tprzest = { "g_gong", 1.3, .5 }, oglusz = { "g_mysz", 1, 1 },
	} },
}
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "a5tri", "see no evil, hear no evil, bite no evil", Bo.SCENKI, Bo.SMIERC
L.RADA = "One life for three. When they show numbers, hit them in that order: one tap each is enough."
-- ---------- haki poziomu ----------
local SZ = function(p) return p.stoi and (p.a5z and p.t > p.a5z and 9 or 8) or floor(p.t * 14) % 8 end
function L.krok(dt) L.baza.krok(dt) if not G_ then return end Bo.krok(dt) for _, p in poc_ do if p.typ == "a5szczeka" then p.fr = SZ end end end
function L.czysc() Bo.czysc() end
function L.podloga(ekran) if G_ then Bo.podloga(ekran) end end
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas, 0) if G_ then Bo.duszki(dodaj, duszek, czas) end end
function L.zginal(w) L.baza.zginal(w) end
return L
