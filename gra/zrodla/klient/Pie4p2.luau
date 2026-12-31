--!native
--!optimize 2
-- Piekło 4, poziom 2: BAD LUCK LANE, aleja pecha za namiotami. Rozbite lustra, drabiny, otwarte parasole, podkowy do góry nogami i trzynastki; pod spękanym brukiem pływa SHARD SHARK (Pie4p2r.luau), a mieszka tu MADAME JINX (Pie4p2b.luau).
local PAL = require(script.Parent.Paleta)
local Bo, Re, Rz = require(script.Parent.Pie4p2b), require(script.Parent.Pie4p2r), require(script.Parent.Pie4c)
local L = {}
local floor, atan2, pi, abs, sin = math.floor, math.atan2, math.pi, math.abs, math.sin
L.N, L.MO = "BAD LUCK LANE", 8.6
L.LOSUJ = { gr = { r = 4, p = 3, b = 3, o = 3, s = 3, e = 2, f = 4, g = 2, c = 5, d = 3 }, ile = 35, N = 3, staw = 0 }
L.ODC = { PAL.i4fioj, .16, .98 }
-- podłoga areny to wielkie lustro pęknięte na 8 kawałków (od środka do RU1 klocków); z tych samych liczb korzysta MADAME JINX
L.POLA, L.RU1 = 8, 15.8
-- barwy szkła: para na kawałek, sąsiednie zawsze różne
local SZKLO = { { "i4fioc", "i4mur" }, { "i4ziej", "i4fioc" }, { "i4tur", "i4ziej" }, { "i4mur", "i4fioc" }, { "i4fioc", "i4ziej" }, { "i4ziej", "i4mur" }, { "i4tur", "i4fioc" }, { "i4mur", "i4ziej" } }
local BL = { i4fioc = "i4ziej", i4tur = "i4kre", i4ziej = "i4desc", i4mur = "i4fioc" } -- odblask na szkle
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			local r = q.r
			if r < 15.6 then
				local a = (atan2(q.dy, q.dx) / (2 * pi) * 8 + 16) % 8 local n = floor(a) local u = a - n local lu = u * 2 * pi * r / 8
				if lu < .5 or lu > 2 * pi * r / 8 - .5 then return "i4gra", 1 end -- osiem głównych pęknięć
				-- drobne pęknięcia w poprzek: w każdym kawałku gdzie indziej i pod innym kątem
				local s, k = r + (u - .5) * ((n * 5) % 7 - 3) * 1.1, SZKLO[n + 1] local b1, b2, b3 = 3.4 + n * 3 % 5 * .5, 7.2 + n * 7 % 4 * .8, 11.6 + n * 5 % 6 * .5
				if abs(s - b1) < .26 or abs(s - b2) < .26 or abs(s - b3) < .26 then return "i4gra", 1 end
				local z = (s > b1 and 1 or 0) + (s > b2 and 1 or 0) + (s > b3 and 1 or 0) local c = k[z == n % 3 + 1 and 2 or 1]
				local o = floor((z + n) % 2 == 0 and x or y) + n * 4 + z * 3 if o % 8 == 0 then c = BL[c] end return c, 1
			end
			-- rama lustra: srebrny brzeg i fioletowe zęby
			if r < 16.2 then return "i4kre", 1 elseif r < 17.6 then return floor(atan2(q.dy, q.dx) / (2 * pi) * 48 + 48) % 2 == 0 and "i4fioc" or "i4ziej", 1 elseif r < 18.2 then return "i4kre", 1 end
			return q.k == 1 and "i4zie" or "i4ziec", 0
		end
		-- spękane płyty chodnika („nie następuj na szpary”) i pas koniczyny po bokach
		if q.sz < 1.9 then local a, b = x / 1.7, y / 1.7 if a % 1 < .16 or b % 1 < .16 then return "i4ziec", 1 end if (floor(a) * 7 + floor(b) * 5) % 9 == 0 and abs((a % 1) - (b % 1)) < .16 then return "i4gra", 1 end return (floor(a) + floor(b)) % 3 == 0 and "i4des" or "i4desc", 1 end
		if q.sz < 2.6 and (floor(x) * 3 + floor(y) * 5) % 4 ~= 0 then return "i4suk", 0 end
		if q.rd then
			if q.rd < 2.6 then return q.rd > 2 and "i4gra" or (x - y) % 2.4 < .5 and "i4kre" or "i4tur", 1 end -- lusterko w środku placu
			if q.rd > 11 and q.rd < 12.2 then return q.k == 1 and "i4suk" or "i4fioc", 1 end
		end
		-- romby
		if q.s > .1 then return (floor((x + y + 400) / 3) + floor((x - y + 400) / 3)) % 2 == 0 and "i4fioc" or "i4ziec", 0 end
		return L.baza.ziemia(q)
	end,
	sciany = { { "rozbite", 14, 6 }, { "trzynastka", 9, 11 }, { "parasol", 14, 7 }, { "drabina", 12, 8 }, { "lampa", 7, 14 }, { "sznurX", 6, 9 }, { "sznurY", 6, 9 }, { "kocur", 9, 9 }, { "lustro", 4, 12 }, { "girX", 4, 12 }, { "girY", 4, 12 } },
	luz = { { "odlam", 90, 1.6 }, { "listek", 80, 1.7 }, { "sol", 30, 3 }, { "bilet", 14, 3 } },
	arena = { tron = false, tyl = { "fontanna" }, mur = { { "rozbite", 5 }, { "drabina", 3 }, { "trzynastka", 3 }, { "parasol", 3 }, { "sznurX", 1 }, { "sznurY", 1 } }, luz = { { "odlam", 8 } } },
	duza = { tyl = { "fontanna" }, mur = { { "rozbite", 4 }, { "trzynastka", 2 }, { "podkowa", 1 } }, luz = { { "listek", 18 } } },
	tematy = {
		{ mur = { { "rozbite", 8 }, { "trzynastka", 1 } }, luz = { { "odlam", 14 } } }, -- galeria rozbitych luster
		{ mur = { { "drabina", 5 }, { "sznurX", 1 }, { "sznurY", 1 } }, luz = { { "odlam", 10 } } }, -- drabiny, pod którymi trzeba przejść
		{ tyl = { "strachy" }, mur = { { "podkowa", 1 }, { "trzynastka", 2 } }, luz = { { "sol", 8 } } },
		{ mur = { { "solniczka", 1 }, { "parasol", 4 } }, luz = { { "sol", 26 } } }, -- rozsypana sól
		{ mur = { { "parasol", 9 } }, luz = { { "listek", 16 } } }, -- parasole otwarte wszędzie, gdzie nie wolno
		{ tyl = { "fontanna" }, mur = { { "lampa", 2 }, { "lawka", 2 } }, luz = { { "listek", 26 } } }, -- studnia życzeń
		{ mur = { { "kocur", 6 }, { "trzynastka", 1 }, { "sznurX", 1 }, { "sznurY", 1 } }, luz = { { "listek", 12 } } }, -- czarne koty na skrzynkach
	},
}
L.KTO = {
	r = "i4klaun i4klaun i4klaun", p = "i4balon i4balon", b = "i4popc i4klaun i4klaun", o = "i4noga i4klaun i4klaun", s = "i4noga i4balon", e = "i4popc i4noga", f = "i4klaun i4balon i4noga", g = "i4popc i4balon", c = "i4rekin i4klaun", d = "i4rekin i4rekin", N = "i4lapa",
}

-- ---------- pani pecha ----------
L.T, L.POC, L.STANY, L.SCENKI, L.SMIERC, L.RU = Bo.T, Bo.POC, Bo.STANY, Bo.SCENKI, Bo.SMIERC, {}
L.BOSS, L.WEJ = "i4jinx", "she walks under every ladder. on purpose"
L.RADA = "Watch the big clover. Only the piece of the mirror where it lands is safe. Catch it and all her bad luck comes back to her."
L.T.i4rekin = Re.T.i4rekin for _, s in Re.STANY do table.insert(L.STANY, s) end
function L.start(N) Bo.start(N, L.RU) Re.start(N, L.RU) end
function L.rysuj(w, duszek, czas, r) return (w.typ == "i4rekin" and Re or Bo).rysuj(w, duszek, czas, r) end
function L.zadania(l, duszek) for _, q in { Re, Bo } do q.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end) end end
L.podloga = Bo.podloga
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas) end
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P2.MOWA, Rz.P2.KOT, Rz.P2.RADAK, Rz.KONICZ
return L
