--!native
--!optimize 2
-- Kraina ruin 4, poziom 1: AGAVE HILLS, tarasy niebieskiej agawy o poranku. Boss TEZCATLIPAWKA mieszka w Azt4p1b.luau, wygląd w Azt4p1d.luau.
local PAL = require(script.Parent.Paleta)
local Bo = require(script.Parent.Azt4p1b)
local L = { POC = Bo.POC, T = Bo.T, RU = {}, STANY = Bo.STANY }
local abs, floor = math.abs, math.floor
L.N, L.MO = "AGAVE HILLS", 7
L.LOSUJ = { gr = { r = 5, p = 3, b = 3, o = 3, s = 3, e = 3, f = 3, g = 2 }, ile = 35, N = 2, staw = 0, bagno = 0 }
L.ODC = { PAL.aztzorz, .12, 1.06 }
L.KRAJ = {
	-- arena: jedno wielkie lustro z obsydianu w malowanej ramie
	zie = function(x, y, q)
		if q.r then
			local r = q.r
			local a = math.atan2(q.dy, q.dx) / math.pi * 8
			if r > 19.6 then return q.k == 1 and "a4zie" or "a4ziec", 0 end
			if r > 18.6 then return "a4bazc", 1 end
			if r > 16.6 then return ({ "aztcync", "a4sc", "a4bazj", "a4sc" })[floor(a + 16.5) % 4 + 1], 1 end
			if r > 15.7 then return "a4bazc", 1 end
			-- krótkie skośne błyski jak na szkle i jeden krąg wprawiony w taflę
			local s, t = (q.dx + q.dy) * .7071, abs(q.dy - q.dx) * .7071
			if s > -8 and s < -6 and t < 8 or s > -4.6 and s < -3.8 and t < 5 or s > 7 and s < 8.6 and t < 4.4 then return "a4bazj", 1 end
			if r > 11 and r < 12 then return "a4bazc", 1 end
			if (floor(q.dx / 3 + 50.5) + floor(q.dy / 3 + 50.5)) % 2 == 0 then return q.k == 1 and "a4baz" or "a4bazc", 1 end
			return "a4obsj", 1
		end
		if q.sz < 1.9 then return q.k == 1 and "a4sc" or "a4scc", 1 end
		if q.rd then
			local r = q.rd
			if r < 2.4 then return "aztcync", 1 elseif r < 3.4 then return "a4sc", 1 elseif r < 7 and (floor(x) + floor(y)) % 2 == 0 or r > 9 and r < 10 then return "a4scc", 1 end
		end
		if q.s > .62 then return q.k == 1 and "a4pop" or "a4popc", 0 end
		-- grządki
		if floor(y) % 3 == 0 then return "a4ziec", 0 end
		return q.s < -.45 and "a4scc" or "a4zie", 0
	end,
	spod = function(_, y) return floor(y) % 3 == 0 and "a4ziec" or "a4zie" end,
	sciany = { { "opuncja", 14, 9 }, { "agawa", 14, 7 }, { "swieca", 8, 12 }, { "glaz", 7, 12 }, { "agawak", 7, 12 }, { "misa", 5, 16 } },
	luz = { { "trawka", 70, 1.6 }, { "kwiat", 34, 2 }, { "okruchy", 14, 5 }, { "popiol", 8, 6 } },
	arena = { tyl = { "chata" }, mur = { { "lustro", 4 }, { "misa", 3 }, { "iglice", 3 } } },
	duza = { tyl = { "chata" }, mur = { { "stosp", 2 }, { "misa", 2 }, { "dzbany", 2 } }, luz = { { "kwiat", 5 } }, pole = "kuku" },
	tematy = {
		{ mur = { { "stosp", 1 }, { "agawa", 2 } }, luz = { { "kwiat", 4 } }, pole = "zboze" }, -- młode pole
		{ tyl = { "chata" }, mur = { { "stosp", 2 }, { "beczki", 1 } }, pole = "kuku" }, -- gospodarstwo
		{ mur = { { "piec", 1 }, { "stosp", 2 }, { "beczki", 1 } }, luz = { { "popiol", 4 } }, pole = "zboze" }, -- pieczenie
		{ mur = { { "zarna", 1 }, { "dzbany", 2 }, { "stosp", 1 } }, pole = "kuku" }, -- młyn
		{ mur = { { "opuncja", 4 }, { "swieca", 3 } }, luz = { { "kwiat", 6 } } }, -- kaktusy
		{ mur = { { "lustro", 1 }, { "iglice", 4 }, { "stolo", 1 } }, luz = { { "okruchy", 6 } } }, -- czarne szkło w polu
		{ mur = { { "agawak", 4 }, { "agawa", 3 } }, luz = { { "kwiat", 4 } }, pole = "kuku" }, -- kwitnący gaj
	},
}

L.KTO = { r = "a4gornik a4gornik a4chili", p = "a4chili a4chili", b = "a4kaktus a4gornik a4gornik", o = "a4salam a4gornik a4chili", s = "a4salam a4salam", e = "a4kaktus a4chili", f = "a4salam a4chili a4gornik", g = "a4kaktus a4salam", N = "a4kopiec" }
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "a4tez", "the smoking mirror never blinks first", Bo.SCENKI, Bo.SMIERC
L.RADA = "Blue is only a reflection: the real claws come from the other side. Lead your mirror twin under his paws."
local Z = require(script.Parent.Azt4z) L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Z.P1.MOWA, Z.P1.KOT, Z.P1.RADAK, Z.ZNAJ
L.GLOSY = { B = { a4tez = {
	ryczy = { "g_lew", 1.4, .7 }, scena = { "g_p4blask", 1, .7 }, a4tlapa = { "g_lew", .4, 1.5 }, a4todbicie = { "g_smiechM", 1, .7 }, a4tmgla = { "g_wdech", .9, .7 }, a4tplytka = { "g_lew", .7, 1.2 },
	a4tpolowa = { "g_smiechM", 1.1, .8 }, a4trysa = { "g_lew", 1.1, .7 }, a4togon = { "g_syk", .8, .8 }, a4tokno = { "g_lew", .8, 1.4 }, a4tprzest = { "g_lew", 1.3, .6 }, oglusz = { "g_p4szklo", 1, 1 },
} } }
-- ---------- haki poziomu ----------
local G_ = nil
function L.start(N) G_ = N.G Bo.start(N, L.RU) end
function L.rysuj(w, duszek, czas, r) return Bo.rysuj(w, duszek, czas, r) end
function L.zadania(l, duszek) Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end) end
function L.krok(dt) if G_ then Bo.krok(dt) end end
function L.czysc() Bo.czysc() end
function L.podloga(ekran) L.baza.lonty(ekran) if G_ then Bo.podloga(ekran) end end
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas, 0) if G_ then Bo.duszki(dodaj, duszek, czas) end end
function L.zginal(w) L.baza.zginal(w) end
return L
