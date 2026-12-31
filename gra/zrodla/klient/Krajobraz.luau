--!native
--!optimize 2
-- Krajobraz: z czego Skladak.luau układa krainy leśne. Nazwy rzeczy są z atlasów (dane/atlasN, robi je narzedzia/las/atlas.py), farby ziemi też.
-- zie(x, y, q) = farba i rodzaj klocka podłogi (0 trawa, 1 ścieżka); spod = ziemia pod drzewami. q = { l = numer polany, sz = odległość od szlaku, s = szum, k = szachownica 0/1, dw = odległość od ściany, r = odległość od środka areny bossa, rd = od środka dużej polany, los() }
-- sciany = rzeczy przy ścianach na całej mapie, luz = drobiazgi bez kolizji; { nazwa, ile sztuk na całą mapę, odstęp }
-- tematy = co stoi na zwykłej polanie: tyl = duża rzecz w ścianie lasu za polaną, mur = przy ścianach, luz = po całej polanie, pole = jaki łan rośnie dookoła zamiast drzew
local K = {}
local sin, abs = math.sin, math.abs
local function fala(x, y) return sin((x - y) * .36 + 1.7 * sin((x + y) * .11) + .8 * sin(x * .23)) end
-- krąg w zbożu w kształcie kociej łapy (kraina 1)
local LAPA = { { 0, 4.4, 9.2, 7 }, { -11.4, -3, 3.1, 3.7 }, { -4.2, -8.6, 3.1, 3.7 }, { 4.2, -8.6, 3.1, 3.7 }, { 11.4, -3, 3.1, 3.7 } }
local function lapa(dx, dy)
	local u, v, naj = (dx + dy) * .7071, (dy - dx) * .7071, 99
	for i, p in LAPA do local a, b = (i == 1 and u or u - p[1]) / p[3], (i == 1 and v + 4.4 or v + p[2]) / p[4] naj = math.min(naj, (math.sqrt(a * a + b * b) - 1) * math.min(p[3], p[4])) end
	return naj
end
K.las1 = {
	rozstaw = 6.4, prog = 7.4, areny = "kuku",
	zie = function(x, y, q)
		if q.r then local d = lapa(q.dx, q.dy) if d < -.5 then return d < -1.6 and math.floor(-d * 1.1) % 2 == 1 and "krem" or "l1zboze", 1 elseif d < .55 then return "l1zbozec", 1 end return ({ "l1siano", "l1siano", "piasek" })[math.floor(y + 200) % 3 + 1], 1 end
		if q.sz < 1.5 or q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return "piasek", 1 end
		if q.pole then return ({ "l1zboze", "piasek", "piasek" })[math.floor(y + 200) % 3 + 1], 1 end
		local f = fala(x, y) return f > .45 and "l1laka" or f > -.5 and "trawa" or "trawac", 0
	end,
	spod = function(x, y, q) return q.pole == "zboze" and "l1zbozec" or q.pole == "kuku" and "l1lakac" or "trawac" end,
	woda = { "woda", "woda", "wodaj" }, brzeg = { "trzcina", .5 },
	sciany = { { "kamien", 14, 6 }, { "krzak", 18, 5 }, { "bela", 6, 12 }, { "lampa", 12, 14 }, { "snopek", 6, 10 }, { "drogowskaz", 3, 20 } },
	luz = { { "kepa", 120, 1.4 }, { "mak", 110, 1 }, { "scier", 30, 1.6 } },
	jezioro = { "studnia" },
	arena = { mur = { { "strach", 2 }, { "bela", 5 }, { "snopek", 5 } } },
	duza = { mur = { { "lampa", 2 }, { "kostki", 2 }, { "snopek", 3 } }, luz = { { "mak", 14 } } },
	tematy = {
		{ tyl = { "wiatrak" }, mur = { { "kostki", 2 }, { "woz", 1 } }, luz = { { "scier", 14 } }, pole = "zboze" },
		{ mur = { { "ulik", 6 } }, luz = { { "mak", 30 }, { "slonecznik", 6 } } },
		{ tyl = { "jablon", "jablon", "jablon" }, mur = { { "kamien", 2 } }, luz = { { "jablko", 16 }, { "kepa", 10 } } },
		{ mur = { { "studnia", 1 }, { "koryto", 2 }, { "plotX", 2 }, { "plotY", 2 } }, luz = { { "kepa", 12 } } },
		{ mur = { { "bela", 4 }, { "snopek", 4 }, { "widly", 1 }, { "woz", 1 } }, luz = { { "scier", 18 } }, pole = "zboze" },
		{ mur = { { "strach", 2 }, { "snopek", 2 } }, luz = { { "slonecznik", 12 } }, pole = "kuku" },
		{ mur = { { "krzak", 4 }, { "kamien", 3 } }, luz = { { "mak", 34 }, { "kepa", 12 } } },
	},
}
K.las2 = {
	rozstaw = 4, prog = 5.6,
	zie = function(x, y, q)
		if q.sz < 1.55 or q.mokro then return q.mokro and q.los() < .35 and "l2blotoc" or "l2bloto", 1 end
		if q.r then if q.r + q.s < 6.4 then return q.r + q.s > 5.2 and q.los() < .55 and "l2blotoc" or "l2bloto", 1 end elseif q.rd and (q.rd < 2.8 or q.rd > 11 and q.rd < 12.4) then return "l2bloto", 1 end
		if q.s > .62 then return "l2bloto", 1 end
		if q.l % 4 == 1 and q.s < .1 then return q.k == 1 and "l2liscc" or "l2lisc", 0 end
		if q.s < -.6 then return q.los() < .12 and "mech" or "l2lisc", 0 end
		return q.k == 1 and "l2trawa" or "l2trawac", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "l2liscc" or "drzewo7" end,
	woda = { "l2woda", "l2woda", "l2woda", "l2wodaj" }, brzeg = { "turzyca", .4, "palki", .16 }, naWodzie = { { "lilia", .1 }, { "wpien", .025 } },
	sciany = { { "kamien", 14, 6 }, { "krzak", 10, 6 }, { "pniak", 8, 8 }, { "kloda", 8, 9 }, { "lampa", 13, 14 }, { "beczka", 4, 14 } },
	luz = { { "turzyca", 90, 1.6 }, { "grzyb", 24, 2.4 }, { "paproc", 40, 1.8 }, { "kwiat", 50, 1.2 }, { "palki", 20, 2 }, { "ognik", 12, 8 } },
	jezioro = { "chatka", "lodka" },
	arena = { mur = { { "kly", 4 }, { "kamien", 4 }, { "kloda", 2 } }, luz = { { "turzyca", 14 } } },
	duza = { mur = { { "lampa", 2 }, { "pniak", 3 }, { "muchomor", 2 } }, luz = { { "turzyca", 10 } } },
	tematy = {
		{ tyl = { "wielka" }, luz = { { "ognik", 5 }, { "grzyb", 8 }, { "paproc", 6 } } },
		{ mur = { { "stojak", 1 }, { "beczka", 3 }, { "skrzynka", 3 }, { "kotwica", 1 } } },
		{ mur = { { "muchomor", 5 } }, luz = { { "grzyb", 14 }, { "paproc", 10 } } },
		{ mur = { { "kly", 4 }, { "jajo", 2 }, { "kloda", 2 } }, luz = { { "turzyca", 10 } } },
		{ mur = { { "pniak", 4 }, { "kloda", 1 }, { "lampa", 1 } }, luz = { { "kwiat", 24 }, { "paproc", 10 } } },
	},
}
K.las3 = {
	smugi = true,
	rozstaw = 3.7, prog = 6.6,
	zie = function(_, _, q)
		if q.r then if q.r > 6.4 and q.r < 7.5 then return "kanalc", 1 elseif q.r <= 6.4 then return q.k == 1 and "l3trawc" or "l3traw", 0 end return q.k == 1 and "l3dabj" or "l3trawc", 0 end
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return "kanalc", 1 end
		if q.sz < 1.75 then return q.s > .55 and q.k == 0 and "l3iglyc" or "l3igly", 1 end
		if q.smuga then return "l3smuga", 0 end
		if q.s > .38 then return q.los() < .8 and (q.los() < .35 and "l3iglyc" or "l3igly") or "l3trawc", 0 end
		return q.k == 1 and "l3traw" or "l3trawc", 0
	end,
	spod = function(_, _, q) return ({ "l3iglyc", "l3dab", "l3iglyc", "l3dabj" })[math.floor(q.los() * 4) + 1] end,
	sciany = { { "kamien", 18, 6 }, { "jagody", 12, 6 }, { "huby", 12, 7 }, { "kloda", 6, 11 }, { "lampa", 13, 14 } },
	luz = { { "paproc", 95, 1.7 }, { "grzybek", 34, 1.8 }, { "szyszka", 70, 1 }, { "patyk", 50, 1.6 } },
	jezioro = {},
	arena = { tyl = { "krypta" }, mur = { { "swieca", 7 }, { "kamien", 3 } }, luz = { { "kosc", 12 } } },
	duza = { mur = { { "menhir", 7 }, { "lampa", 2 } }, luz = { { "paproc", 12 } } },
	tematy = {
		{ tyl = { "lesniczowka" }, mur = { { "bale", 1 }, { "siekiera", 1 }, { "koziol", 1 } } },
		{ mur = { { "namiot", 1 }, { "ognisko", 1 }, { "bale", 1 }, { "siekiera", 1 } }, luz = { { "patyk", 8 } } },
		{ tyl = { "ambona" }, mur = { { "kamien", 3 } }, luz = { { "paproc", 26 } } },
		{ mur = { { "nora", 3 }, { "kamien", 1 } }, luz = { { "kosc", 5 }, { "patyk", 6 } } },
		{ mur = { { "kokon", 6 } }, luz = { { "paproc", 14 }, { "kosc", 4 } } },
		{ tyl = { "olbrzym" }, mur = { { "huby", 5 } }, luz = { { "grzybek", 16 } } },
		{ mur = { { "jagody", 8 } }, luz = { { "grzybek", 8 }, { "paproc", 8 } } },
	},
}
K.las4 = {
	rozstaw = 3.9, prog = 5.6,
	zie = function(_, _, q)
		if q.r then if q.r > 7.4 and q.r < 8.6 then return "l4sci", 1 end return q.k == 1 and "l4zie" or "l4ziec", 0 end
		if q.sz < 1.45 or q.rd and (q.rd < 2.4 or q.rd > 11 and q.rd < 12.1) then return "l4sci", 1 end
		if q.s > .42 then return q.k == 1 and "l4tur" or "l4turc", 0 end
		return q.k == 1 and "l4zie" or "l4ziec", 0
	end,
	spod = function(_, _, q) return q.s < .3 and "l4las" or q.k == 1 and "l4turc" or "l4las" end,
	woda = { "oslonac", "oslonac", "oslona" }, brzeg = { "grzybek", .35 }, naWodzie = { { "lilia", .16 } },
	sciany = { { "kamien", 16, 6 }, { "krysztal", 16, 7 }, { "grzyby", 26, 5 }, { "lampa", 13, 14 } },
	luz = { { "grzybek", 190, 1.2 }, { "paproc", 60, 1.9 } },
	jezioro = {},
	arena = { mur = { { "kamien", 4 }, { "grzyby", 7 } }, krag = { { "grzybek", 8, 12 } } },
	duza = { mur = { { "krysztal", 5 }, { "lampa", 2 } }, luz = { { "grzybek", 14 } } },
	tematy = {
		{ tyl = { "olbrzym" }, mur = { { "grzyby", 4 } }, luz = { { "grzybek", 14 } } },
		{ tyl = { "domek", "domek" }, mur = { { "studnia", 1 }, { "grzyby", 2 } } },
		{ mur = { { "kopiec", 6 } }, luz = { { "paproc", 6 } } },
		{ mur = { { "skorupa", 3 }, { "krysztal", 2 } }, luz = { { "paproc", 10 } } },
		{ mur = { { "kokon", 3 }, { "grzyby", 2 } }, luz = { { "grzybek", 10 } } },
		{ mur = { { "krysztal", 9 } }, luz = { { "paproc", 6 } } },
		{ tyl = { "misa" }, mur = { { "grzyby", 3 } }, luz = { { "paproc", 10 } } },
	},
}
K.las5 = {
	rozstaw = 4.4, prog = 5.6,
	zie = function(x, y, q)
		if q.r then local d = q.r if d < 3.2 or d > 9.2 and d < 10.3 or d > 16.6 and d < 17.9 then return "l5sciez", 1 end return q.k == 1 and "l5ziem" or "l5ziemc", 0 end
		if q.sz < 1.75 or q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return "l5sciez", 1 end
		if q.s > -.1 and q.dw < 2.5 then local k = (math.floor(x + 200) * 7 + math.floor(y + 200) * 13) % 5 return k < 2 and "l5lisj" or k == 2 and "l5zlo" or "l5ziemc", 0 end
		if q.s > .62 then return q.k == 1 and "l5lisj" or "l5ziemc", 0 end
		if q.s < -.66 then return q.k == 1 and "l5zlo" or "l5ziem", 0 end
		return q.k == 1 and "l5ziem" or "l5ziemc", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "l5sciol" or "l5sciolc" end,
	woda = { "oslonaj", "blyskj", "blyskj" }, brzeg = { "grzybek", .2 }, naWodzie = { { "lilia", .2 } },
	sciany = { { "kamien", 14, 6 }, { "krzew", 24, 5 }, { "menhirek", 12, 8 }, { "wezel", 12, 8 }, { "lampa", 13, 14 } },
	luz = { { "liscie", 260, 1 }, { "grzybek", 50, 1.8 }, { "runa", 16, 6 } },
	jezioro = {},
	arena = { tron = true, mur = { { "misa", 4 }, { "menhir", 9 } }, krag = { { "runa", 13.4, 8 }, { "kreska", 17.2, 24 } } },
	duza = { mur = { { "misa", 2 }, { "menhirek", 4 } }, krag = { { "runa", 5.6, 8 }, { "kreska", 8.6, 24 } } },
	tematy = {
		{ mur = { { "ruina", 2 }, { "kolumna", 4 } }, luz = { { "liscie", 10 } } },
		{ tyl = { "posagD" }, mur = { { "posag", 2 } } },
		{ mur = { { "menhir", 5 } }, luz = { { "runa", 4 } } },
		{ mur = { { "totem", 4 } }, luz = { { "liscie", 10 } } },
		{ mur = { { "gniazdo", 3 }, { "wezel", 2 } }, luz = { { "liscie", 14 } } },
		{ mur = { { "posag", 3 }, { "misa", 2 } }, luz = { { "grzybek", 8 } } },
	},
}
return K
