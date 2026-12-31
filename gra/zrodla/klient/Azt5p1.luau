--!native
--!optimize 2
-- Kraina ruin 5, poziom 1: SUN TERRACES, wiszące ogrody na tarasach piramidy. Boss KEEPER OF THE LONG COUNT mieszka w Azt5p1b.luau, wygląd w Azt5p1d.luau.
local PAL = require(script.Parent.Paleta)
local Bo = require(script.Parent.Azt5p1b)
local L = { POC = Bo.POC, T = Bo.T, RU = {}, STANY = Bo.STANY }
local abs, floor, max, pi = math.abs, math.floor, math.max, math.pi
L.N, L.MO = "SUN TERRACES", 7.4
L.LOSUJ = { gr = { r = 5, p = 3, b = 3, o = 3, s = 3, e = 3, f = 3, g = 2 }, ile = 36, N = 2, boss = "M" }
L.ODC = { PAL.aztslo, .1, 1.06 }
L.KRAJ = {
	-- arena: kalendarz z trzema pierścieniami znaków (te same pierścienie kręci boss: granice 8 i 13.4)
	zie = function(x, y, q)
		if q.r then
			local r = q.r
			if r > 19.6 then return q.k == 1 and "aztzie" or "aztziec", 0 end
			-- granice pierścieni: 8 i 13.4
			if r > 18.8 or r > 13 and r < 13.9 or r > 7.6 and r < 8.4 then return "aztcync", 1 end
			if r < 2.6 then return r < 1.4 and "a5zl" or "a5zlc", 1 end
			if r > 8 and r < 13.4 then return q.k == 1 and "aztkamc" or "aztplytc", 1 end
			return q.k == 1 and "aztplyt" or "aztplytc", 1
		end
		if q.sz < 1.8 then return q.k == 1 and "aztplyt" or "aztplytc", 1 end
		if q.sz < 2.5 then return "aztkamc", 1 end
		if q.rd then
			local r = q.rd if r < 2.4 then return "a5zl", 1 elseif r < 3.4 then return "aztcync", 1 elseif r > 7 and r < 8 or r > 12 and r < 13 then return "aztkamc", 1 elseif r < 7 then return q.k == 1 and "aztplyt" or "aztplytc", 1 end
		end
		-- taras: kwadraty ogrodu w kamiennych ramach
		local a, b = floor(x) % 9, floor(y) % 9
		if a == 0 or b == 0 then return "aztkamc", 1 end
		if a == 1 or b == 1 then return q.k == 1 and "aztplyt" or "aztplytc", 1 end
		if (floor(x / 9) + floor(y / 9)) % 3 == 0 then return (a + b) % 4 == 0 and "a5zlc" or q.k == 1 and "aztplyt" or "aztplytc", 1 end
		return q.k == 1 and "aztzie" or "aztziec", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "aztzie" or "aztziec" end,
	sciany = { { "rabata", 14, 8 }, { "donica", 16, 7 }, { "palma", 12, 9 }, { "drzewko", 9, 11 }, { "misa", 7, 14 }, { "waz", 6, 14 } },
	luz = { { "kwiat", 50, 1.8 }, { "platki", 30, 3 }, { "trawka", 40, 1.8 }, { "mech", 10, 6 }, { "pioro", 6, 8 } },
	arena = { tyl = { "kalendarz" }, mur = { { "misa", 4 }, { "drzewko", 3 }, { "donica", 3 } } },
	duza = { tyl = { "fontanna" }, mur = { { "posag", 2 }, { "rabata", 2 }, { "drzewko", 2 } }, luz = { { "platki", 5 }, { "kwiat", 5 } }, pole = "kuku" },
	tematy = {
		{ tyl = { "fontanna" }, mur = { { "rabata", 2 }, { "donica", 2 } }, luz = { { "platki", 5 } }, pole = "zboze" }, -- ogród z wodą
		{ tyl = { "dysk" }, mur = { { "misa", 2 }, { "palma", 2 } }, luz = { { "mata", 2 }, { "kwiat", 3 } }, pole = "kuku" }, -- taras słońca
		{ mur = { { "stol", 1 }, { "dzbany", 2 }, { "palma", 1 } }, luz = { { "mata", 2 }, { "platki", 3 } }, pole = "zboze" }, -- uczta
		{ mur = { { "kalendarz", 1 }, { "zebatka", 1 }, { "donica", 2 } }, luz = { { "plyta", 3 } }, pole = "kuku" }, -- warsztat kalendarza
		{ mur = { { "drzewko", 4 }, { "rabata", 2 } }, luz = { { "platki", 8 } }, pole = "kuku" }, -- kwitnący sad
		{ tyl = { "oltarz" }, mur = { { "waz", 1 }, { "misa", 2 } }, luz = { { "krpl", 1 }, { "platki", 3 } }, pole = "zboze" }, -- ołtarz pierzastego kota
		{ mur = { { "posag", 1 }, { "donica", 3 } }, luz = { { "plyta", 3 }, { "kwiat", 4 } }, pole = "kuku" },
	},
}
L.KTO = { r = "a5kakao a5kakao a5jajo", p = "a5jajo a5jajo", b = "a5dzien a5kakao a5kakao", o = "a5plaszcz a5jajo a5kakao", s = "a5plaszcz a5plaszcz", e = "a5dzien a5jajo", f = "a5plaszcz a5jajo a5kakao", g = "a5dzien a5plaszcz", N = "a5skarb" }
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "a5kal", "he has been counting since the first Monday", Bo.SCENKI, Bo.SMIERC
L.RADA = "The floor is his calendar. When the golden signs line up, make sure he stands in the line and you do not."
local Z = require(script.Parent.Azt5z) L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Z.P1.MOWA, Z.P1.KOT, Z.P1.RADAK, Z.ZNAJ
L.GLOSY = { B = { a5kal = {
	ryczy = { "g_goliat", 1.3, .8 }, scena = { "g_kamien", .8, .8 }, a5kstomp = { "g_goliat", .5, .9 }, a5kznaki = { "g_zebatka", .9, .7 }, a5kzator = { "g_trzask", .9, .6 }, a5kliczy = { "g_goliat", .7, 1.3 }, a5kskor = { "g_turla", 1, .8 },
	a5kcofka = { "g_wdech", 1.1, 1.4 }, a5kodlicza = { "g_goliat", 1.1, .6 }, a5kokno = { "g_wielblad", .9, .6 }, a5kprzest = { "g_goliat", 1.3, .6 }, oglusz = { "g_goliat", 1, 1.4 },
} } }
-- ---------- haki poziomu ----------
local G_ = nil
function L.start(N) G_ = N.G Bo.start(N, L.RU) end
function L.rysuj(w, duszek, czas, r) return Bo.rysuj(w, duszek, czas, r) end
function L.zadania(l, duszek) Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end) end
function L.krok(dt) L.baza.krok(dt) if G_ then Bo.krok(dt) end end
function L.czysc() Bo.czysc() end
function L.podloga(ekran) if G_ then Bo.podloga(ekran) end end
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas, 1) end
function L.zginal(w) L.baza.zginal(w) end
return L
