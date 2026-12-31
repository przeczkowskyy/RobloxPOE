--!native
--!optimize 2
-- Kraina ruin 4, poziom 2: BLACK GLASS PASS, pola obsydianu o zachodzie. Nowy potwór: EDGELORD. Boss LAVA LLAMA mieszka w Azt4p2b.luau, wygląd w Azt4p2d.luau.
local PAL = require(script.Parent.Paleta)
local O, M = require(script.Parent.Obraz), require(script.Parent.Azt4m)
local Bo = require(script.Parent.Azt4p2b)
local L = { POC = Bo.POC, T = Bo.T, RU = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
L.N, L.MO = "BLACK GLASS PASS", 7.1
L.LOSUJ = { gr = { r = 5, p = 3, b = 3, o = 3, s = 3, e = 3, f = 3, g = 2 }, ile = 35, N = 2, staw = 3, bagno = 5 }
L.ODC = { PAL.a4lawr, .2, 1 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			-- arena: zastygła kałuża, płyty jak plaster miodu z żarem w szparach
			local r = q.r
			if r > 19.6 then return q.k == 1 and "a4obs" or "a4obsc", 0 end
			if r > 18.4 then return "a4bazc", 1 end
			local d1, d2, n = 1e9, 1e9, 0
			local w0 = floor(q.dy / 5.2 + .5)
			for j = w0 - 1, w0 + 1 do for i = floor(q.dx / 6) - 1, floor(q.dx / 6) + 1 do local a, b = q.dx - i * 6 - j % 2 * 3, q.dy - j * 5.2 local d = math.sqrt(a * a + b * b) if d < d1 then d1, d2, n = d, d1, i * 2 + j * 3 elseif d < d2 then d2 = d end end end
			if d2 - d1 < .85 then return n % 4 == 1 and "a4lawc" or "a4obsc", 1 end
			return n % 3 == 0 and "a4bazj" or n % 3 == 1 and "a4baz" or "a4pop", 1
		end
		if q.mokro then return "a4bazc", 0 end
		if q.sz < 1.8 then return q.k == 1 and "a4scc" or "a4sc", 1 end
		if q.sz < 2.6 and (floor(x) + floor(y)) % 3 == 0 then return "a4sc", 1 end
		if q.rd then local r = q.rd if r < 2 or r > 5 and r < 6 or r > 10.4 and r < 11.4 then return "a4obsj", 1 end end
		if q.dw < 2.4 and q.s > 0 then return q.k == 1 and "a4pop" or "a4popc", 0 end
		-- tafle szkła: wielkie, spokojne, z jasną krawędzią co kilka klocków
		local a, b = floor((x + y * .5) / 7), floor((y - x * .35) / 5.5)
		local e, f = (x + y * .5) % 7, (y - x * .35) % 5.5
		if (a * 3 + b) % 2 == 0 and (e < 1 or f < 1) then return "a4obsj", 0 end
		return (a + b) % 2 == 0 and "a4obs" or "a4obsc", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "a4obsc" or "a4obsc" end,
	sciany = { { "iglice", 22, 7 }, { "slupy", 5, 14 }, { "misa", 9, 13 }, { "glaz", 8, 10 }, { "spalone", 5, 13 }, { "komin", 4, 16 } },
	luz = { { "okruchy", 60, 2 }, { "zyla", 14, 6 }, { "popiol", 14, 5 }, { "plyta", 10, 8 } },
	arena = { tyl = { "kuznia" }, mur = { { "misa", 4 }, { "glaz", 3 } }, luz = { { "okruchy", 5 } } },
	duza = { tyl = { "kuznia" }, mur = { { "iglice", 4 }, { "misa", 2 } }, luz = { { "plyta", 3 }, { "okruchy", 6 } } },
	tematy = {
		{ tyl = { "kuznia" }, mur = { { "stolo", 2 }, { "beczki", 1 } }, luz = { { "okruchy", 7 } } }, -- szklarze
		{ mur = { { "lustro", 2 }, { "iglice", 3 } }, luz = { { "plyta", 2 }, { "okruchy", 5 } } }, -- lustra
		{ mur = { { "iglice", 7 } }, luz = { { "okruchy", 9 } } }, -- las iglic
		{ mur = { { "stolo", 2 }, { "dzbany", 1 }, { "misa", 1 } }, luz = { { "okruchy", 7 } } }, -- warsztat noży
		{ mur = { { "spalone", 4 }, { "zebra", 1 } }, luz = { { "popiol", 6 } } },
		{ mur = { { "glaz", 3 }, { "gejzer", 2 } }, luz = { { "zyla", 5 } } },
		{ tyl = { "posag" }, mur = { { "misa", 2 }, { "slupy", 2 } }, luz = { { "plyta", 2 } } },
	},
}

-- ---------- potwory ----------
-- nowy: wojownik z czarnego szkła, który traktuje siebie śmiertelnie poważnie
L.T.a4ostrze = { n = "EDGELORD", hp = 178, exp = 98, zl = { 25, 39 }, r = .85, wys = 3, pas = 4, prog = 9, hoj = 1, od = 23, go = 40, re = .3, glos = { "ciecie", .6, .7 }, odr = .4, panc = 15, zyw = 10, kol = { PAL.a4obs, PAL.a4obsj, PAL.a4obsb, PAL.aztcync } }
L.KTO = { r = "a4gornik a4gornik a4ostrze", p = "a4ostrze a4ostrze", b = "a4kaktus a4gornik a4gornik", o = "a4salam a4ostrze", s = "a4salam a4salam", e = "a4kaktus a4ostrze", f = "a4ostrze a4chili a4gornik", g = "a4kaktus a4salam", N = "a4kopiec" }
L.STANY = { "a4zamach", "a4poza" } for _, s in Bo.STANY do table.insert(L.STANY, s) end
local G_ = nil
function L.start(N)
	G_ = N.G Bo.start(N, L.RU)
	local G, Be, obrot, gonKota, sila, los, sypnij = N.G, N.Be, N.obrot, N.gonKota, N.sila, N.los, N.sypnij
	local cOK, SZK = O.c(PAL.a4obsb), { PAL.a4obs, PAL.a4obsj, PAL.a4obsb }
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	-- dwa cięcia w X przez miejsce, w którym stoi kotek; w końcach X zostają okruchy, które zaraz pękają. Potem zarzuca grzywą i nie patrzy
	function L.RU.a4ostrze(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a4zamach" then
			if w.t < .5 then obrot(w, G.cel(w, dx, dy), 400 * dt) end
			if w.kro < 2 and w.t > .1 + w.kro * .34 then
				w.kro += 1
				if w.kro == 1 then w.px, w.py, w.ka = w.x + dx + G.zx(w, .3), w.y + dy + G.zy(w, .3), G.kat(dx, dy) end
				local a = w.ka + (w.kro == 1 and 42 or -42) local x, y = G.kier(a)
				Be.pas(w.px - x * 3.6, w.py - y * 3.6, a, 7.2, .7, .6, sila(w, 16, 21), w, function() G.dzwiek("ciecie1", .8, w.kro == 1 and .8 or 1) for i = -3, 3 do sypnij(w.px + x * i, w.py + y * i, .3, 2, SZK, 5) end end, { kolor = cOK })
				for q = -1, 1, 2 do Be.strefa(w.px + x * q * 3.6, w.py + y * q * 3.6, 1.15, 1.25, sila(w, 9, 12), w, function(X, Y) sypnij(X, Y, 1, 9, SZK, 7) G.dzwiek("g_p4szklo", .4, 1.3) end, cOK) end
			end
			if w.t > 1.15 then stan(w, "a4poza") end
		elseif w.stan == "a4poza" then if w.t > 1.5 then stan(w, "stoi") w.odp = los(.5, 1.1) end
		elseif gon then
			w.odp = max(0, (w.odp or .3) - dt) obrot(w, G.cel(w, dx, dy), 380 * dt)
			if w.odp <= 0 and d < 5.4 then stan(w, "a4zamach") G.dzwiek("zryw", .6, .7) return end
			if d > 3.6 then w.stan = "idzie" gonKota(w, dx, dy, 6.2, dt) else w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if w.typ == "a4lama" then return Bo.rysuj(w, duszek, czas, r) end
	local st, t = w.stan, w.t local an, f = "stoi", floor(czas * 5 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8 elseif st == "a4zamach" then if t < .66 then an, f = "zamach", min(2, floor(t / .2)) else an, f = "tnie", t < .74 and 0 or t < .9 and 1 or 2 end elseif st == "a4poza" then an, f = "poza", floor(czas * 3) % 2 end
	return duszek(`a4ostrze{an}{r}{f}`, M.ostrze, r * 22.5, an, f)
end
function L.zadania(l, duszek)
	Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end)
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, zamach = 3, tnie = 3, poza = 2 } do for f = 0, n - 1 do table.insert(l, function() duszek(`a4ostrze{an}{r}{f}`, M.ostrze, r * 22.5, an, f) end) end end end
end
for _, k in { "a4ostrze" } do L.T[k].hp *= 2.3 L.T[k].bije = 2.2 end
local Z = require(script.Parent.Azt4z) L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Z.P2.MOWA, Z.P2.KOT, Z.P2.RADAK, Z.ZNAJ
L.GLOSY = {
	P = { a4ostrze = { cz = { "g_upior", .2, 1.6 }, at = { "ciecie", .8, .8 }, st = { a4poza = { "g_wdech", .5, .8 } } } },
	B = { a4lama = {
		ryczy = { "g_wielblad", 1.4, 1 }, scena = { "g_plusk", .8, .8 }, a4lpluj = { "g_p5kamlot", .7, 1.3 }, a4lpodloga = { "g_wielblad", 1.2, 1.1 }, a4lotrz = { "g_wielblad", .8, 1.4 }, a4lskala = { "g_kamien", 1, .7 }, a4ldrama = { "g_wielblad", 1.3, 1.5 },
		a4lklebek = { "g_wielblad", 1, .8 }, a4ltup = { "g_byk", .9, 1.3 }, a4lokno = { "g_wielblad", 1, 1.8 }, a4lprzest = { "g_wielblad", 1.3, .8 }, oglusz = { "g_wielblad", 1, 1.7 },
	} },
}
-- ---------- haki poziomu ----------
function L.krok(dt) if G_ then Bo.krok(dt) end end
function L.czysc() Bo.czysc() end
function L.podloga(ekran) L.baza.lonty(ekran) if G_ then Bo.podloga(ekran) end end
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas, 1) end
function L.zginal(w) L.baza.zginal(w) end
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "a4lama", "too hot to pet, too proud to care", Bo.SCENKI, Bo.SMIERC
L.RADA = "When the floor turns to lava, get on a paw stone. Hit her statue hard and fast: there is no wool under the rock."
return L
