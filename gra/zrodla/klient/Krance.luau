--!native
--!optimize 2
-- Krance: teren za ścianami krain. Zaczyna się przy samej ścianie, tworzy jedną spokojną całość (wydmy, urwisko, woda, dachy, las) i ginie w ciemności, im dalej od mapy.
-- Każda kraina ma w TEREN własny przepis: wysokość i grunt pola, warstwy na ściankach oraz (rzadko) rzeczy, które na nim rosną. Rysuje się raz, przy wczytaniu planszy (Tlo.luau).
-- Pole terenu ma 2 na 2 klocki. Odległości d są w klockach od najbliższego pomieszczenia, wysokości z w klockach (0 = podłoga krainy).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local floor, max, min, abs, sin, ceil = math.floor, math.max, math.min, math.abs, math.sin, math.ceil
local ru32, wu32, copy = buffer.readu32, buffer.writeu32, buffer.copy
local KX, KY, KZ = R.KX, R.KY, R.KZ
local Kr = {}
local STP = 14 -- ile jest stopni jasności
local MOC = .64 -- ile barwy zostaje przy samej ścianie (reszta to ciemność krainy)
local cINK, cPAP, cFIO = R.hx(PAL.tusz), R.hx(PAL.papier), R.hx(PAL.cien)

-- ---------- szum ----------
local function los(a, b, z) local n = sin(a * 127.1 + b * 311.7 + z * 74.7) * 43758.5453 return n - floor(n) end
Kr.los = los
-- gładki szum 0..1, plamy wielkości ok. 1
local function szum(x, y, z)
	local i, j = floor(x), floor(y)
	local u, v = x - i, y - j
	u, v = u * u * (3 - 2 * u), v * v * (3 - 2 * v)
	local a, b, c, d = los(i, j, z), los(i + 1, j, z), los(i, j + 1, z), los(i + 1, j + 1, z)
	return (a + (b - a) * u) * (1 - v) + (c + (d - c) * u) * v
end
Kr.szum = szum
local function gl(a, b, x) x = math.clamp((x - a) / (b - a), 0, 1) return x * x * (3 - 2 * x) end
Kr.gl = gl

-- ---------- grunty ----------
-- g = wzór góry: (fx, fy, w, px, py) -> numer barwy z listy b; fx, fy = miejsce w polu 0..2 klocka, w = odmiana 0..15 (losowa albo z przepisu)
-- s = warstwy ścianki od góry świata w dół: lista { barwa, wysokość w pikselach }, powtarza się; lip = ile pikseli pod krawędzią ma barwę góry
-- h = (a, b, d) -> wysokość, grunt, odmiana; r = (a, b, d, z, grunt, cap, ile) -> numer rzeczy i przesunięcie (cap = jak wysoka rzecz niczego nie zasłoni)
local function szach(fx, fy) return (floor(fx) + floor(fy)) % 2 end
local function kropki(px, py, n) return (px * 7 + py * 13) % n == 0 end

Kr.TEREN = {}
local TE = Kr.TEREN
-- wspólne wzory gruntu
local function trawa(fx, fy, w, px, py) return szach(fx, fy) == 0 and 1 or w == 3 and kropki(px, py, 37) and 3 or 2 end
local function tafla(fx, fy, w, px, py) if w < 4 and py == 12 + w * 3 and px > 14 + w * 3 and px < 32 + w * 2 then return 3 end return w % 5 == 4 and 2 or 1 end -- woda z krótkimi błyskami
local function piach(fx, fy, w, px, py) return (fx + fy) % 1 < .1 and 2 or w == 3 and kropki(px, py, 61) and 3 or 1 end
local function glaz(fx, fy, w, px, py) if (fx < .08 or fy < .08) and w % 3 == 0 then return 2 end return w == 5 and szach(fx, fy) == 0 and 3 or 1 end
-- wydmy: długie grzbiety ułożone przez wiatr, z jednej strony łagodne, z drugiej strome
local function wydmy(wys, dl, z0)
	return function(a, b, d)
		local k = (a * .5 + b * .86) / dl + szum(a / 15, b / 15, 1) * 1.6
		local q = k - floor(k)
		local prof = q < .74 and gl(-.1, .74, q) or 1 - gl(.74, .92, q)
		local z = prof * (.45 + .8 * szum(a / 12 + 9, b / 12, 2)) * wys * gl(0, 8, d) + (z0 or 0)
		return floor(z + .5), q > .74 and 3 or prof > .82 and 2 or 1
	end
end
-- domy: teren podzielony na budynki o różnej wysokości, każdy ma płaski dach z murkiem; w = na których krawędziach jest murek (1, 2, 4, 8)
local function dom(a, b)
	local L = 11
	local la = floor(a / L)
	local lb = floor((b + la % 3 * 4) / L)
	local x, y = a - la * L, b + la % 3 * 4 - lb * L
	local cx, cy = 3 + floor(los(la, lb, 11) * 5), 3 + floor(los(la, lb, 12) * 5)
	local n = la * 64 + lb * 4
	if los(la, lb, 13) < .45 then return n + (x < cx and 0 or y < cy and 1 or 2) end
	return n + (y < cy and 0 or x < cx and 1 or 2)
end
local function murki(fx, fy, w, gr) return w % 2 == 1 and fx < gr or w // 2 % 2 == 1 and fx > 2 - gr or w // 4 % 2 == 1 and fy < gr or w // 8 == 1 and fy > 2 - gr end
local function dachy(ile, sk)
	return function(a, b, d)
		local n = dom(a, b)
		local w = (dom(a - 1, b) ~= n and 1 or 0) + (dom(a + 1, b) ~= n and 2 or 0) + (dom(a, b - 1) ~= n and 4 or 0) + (dom(a, b + 1) ~= n and 8 or 0)
		local q = los(n, 3, 5)
		if q < .16 then return -4, 3, 0 end -- podwórko
		return 1 + floor(q * ile) * sk - floor(d / 9), los(n, 7, 6) < .3 and 2 or 1, w
	end
end

-- ---------- miasto ----------
-- kanały: betonowe bloki, a między nimi kolejne ścieki
local function kanal(a, b, d)
	local la, lb = floor(a / 9), floor(b / 7)
	if (a - la * 9 < 2 and los(la, floor(b / 28), 3) < .6) or (b - lb * 7 < 2 and los(floor(a / 36), lb, 4) < .45) then return -2.5, 2 end
	local w = (a % 3 == 0 and 1 or 0) + (b % 3 == 0 and 4 or 0)
	return 1 + floor(los(la, lb, 5) * 3) - floor(d / 8) * 1.5, 1, w
end
TE.kanal = {
	mrok = PAL.mrokc, zasieg = 24, lip = 5,
	grunt = {
		{ b = { PAL.kmur, PAL.kmurc, PAL.kmurj }, g = function(fx, fy, w, px, py) if murki(fx, fy, w, .07) then return 2 end return kropki(px, py, 113) and 3 or 1 end },
		{ b = { PAL.szlam, PAL.koszc, PAL.szlamj }, g = tafla },
	},
	s = { { PAL.kmur, 7 }, { PAL.kmurc, 2 }, { PAL.kanalc, 7 }, { PAL.kmurc, 2 } }, h = kanal,
}
-- złomowisko: hałdy sprasowanych aut
TE.zlom = {
	mrok = PAL.mrokc, zasieg = 26, krat = true,
	grunt = {
		{ b = { PAL.pylc, PAL.pyl, PAL.pylj }, g = trawa },
		{ b = { PAL.rdza, PAL.rdzac, PAL.rdzaj }, g = function(fx, fy, w) if fx < .14 or fy < .14 then return 2 end return fx > .6 and fx < 1.4 and fy > .5 and fy < 1.5 and 3 or 1 end },
		{ b = { PAL.szary, PAL.latarnia, PAL.szaryj }, g = function(fx, fy, w) if fx < .14 or fy < .14 then return 2 end return fx > .5 and fx < 1.6 and fy > .7 and fy < 1.3 and 2 or 1 end },
		{ b = { PAL.kosz, PAL.koszc, PAL.szary }, g = function(fx, fy, w) if fx < .14 or fy < .14 then return 2 end return fx > .6 and fx < 1.4 and fy > .5 and fy < 1.5 and 3 or 1 end },
	},
	s = { { PAL.rdza, 13 }, { PAL.latarnia, 4 }, { PAL.szary, 12 }, { PAL.latarnia, 4 }, { PAL.rdzac, 14 }, { PAL.latarnia, 4 } },
	h = function(a, b, d)
		local n = szum(a / 6, b / 6, 1) * .75 + szum(a / 2.6, b / 2.6, 2) * .25
		if n < .42 then return -floor(d / 9), 1 end
		return floor((n - .42) * 14 * gl(-2, 6, d)) * 1.5 + 1.5, 2 + floor(los(a, b, 5) ^ 1.6 * 3)
	end,
}
-- muzeum: dachy sąsiednich skrzydeł
TE.muzeum = {
	mrok = PAL.mrokc, zasieg = 26, lip = 6,
	grunt = {
		{ b = { PAL.tynkc, PAL.mur, PAL.tynk }, g = function(fx, fy, w, px, py) return murki(fx, fy, w, .34) and 2 or kropki(px, py, 113) and 3 or 1 end },
		{ b = { PAL.szyba, PAL.mur, PAL.szybaj }, g = function(fx, fy, w) if murki(fx, fy, w, .34) then return 2 end return (fx < .1 or fy < .1) and 3 or 1 end },
		{ b = { PAL.mrokj, PAL.mrok, PAL.mrokj }, g = trawa },
	},
	s = { { PAL.murc, 30 }, { PAL.mur, 4 } }, h = dachy(5, 1.5),
}
-- lita skała dookoła podziemi i sekretnych miejsc
TE.ziemia = {
	mrok = PAL.mrokc, zasieg = 18, moc = .5,
	grunt = { { b = { PAL.skala, PAL.szary, PAL.skalaj }, g = glaz } }, s = { { PAL.szary, 15 }, { PAL.skala, 12 } },
	h = function(a, b, d) return 1 + floor(szum(a / 4, b / 4, 6) * 4) * 1.5 - floor(d / 6) * 1.5, 1 end,
}

-- ---------- las ----------
local function gaj(gest) -- drzewa w sztukach na pole; blisko pomieszczenia tylko tam, gdzie go nie zasłonią
	return function(a, b, d, z, g, cap, ile)
		if cap < 8 or los(a, b, 21) > gest(a, b, d, g) then return nil end
		return floor(los(a, b, 22) * ile) + 1, floor((los(a, b, 23) - .5) * 26), floor((los(a, b, 24) - .5) * 14)
	end
end
-- równiny: pola, łąki i miedze
local function pole(a, b)
	local la = floor(a / 12)
	local lb = floor((b + la % 2 * 5) / 9)
	return la * 128 + lb, a - la * 12, b + la % 2 * 5 - lb * 9
end
TE.las1 = {
	mrok = PAL.mrokc, zasieg = 34, lip = 5, drzewa = { "las1" },
	grunt = {
		{ b = { PAL.trawa, PAL.trawac, PAL.l1laka }, g = trawa },
		{ b = { PAL.l1zboze, PAL.l1zbozec, PAL.l1siano }, g = function(fx, fy) return fx % .5 < .16 and 2 or fx % 1 < .5 and 3 or 1 end },
		{ b = { PAL.l1jutac, PAL.l1jutowy, PAL.skora }, g = function(fx, fy) return fy % .5 < .2 and 3 or 1 end },
		{ b = { PAL.l1laka, PAL.l1lakac, PAL.trawa }, g = trawa },
	},
	s = { { PAL.l1jutac, 12 }, { PAL.skora, 3 } },
	h = function(a, b, d)
		local n, x, y = pole(a, b)
		if x == 0 or y == 0 then return 0, 1 end
		return floor(los(n, 1, 4) * 3) * .5, ({ 2, 4, 3, 2, 4 })[floor(los(n, 2, 4) * 5) + 1]
	end,
	r = gaj(function(a, b, d, g) local _, x, y = pole(a, b) if x == 0 or y == 0 then return .26 end return szum(a / 7, b / 7, 8) > .7 and .4 or 0 end),
}
-- bagna: ciemna woda i kępy drzew na wysepkach
TE.las2 = {
	mrok = PAL.mrokc, zasieg = 30, drzewa = { "las2" },
	grunt = {
		{ b = { PAL.l2trawa, PAL.l2trawac, PAL.l2sluz }, g = trawa }, { b = { PAL.l2bloto, PAL.l2blotoc, PAL.l2kora }, g = trawa }, { b = { PAL.l2woda, PAL.l2wodaj, PAL.krem }, g = tafla },
	},
	s = { { PAL.l2blotoc, 9 }, { PAL.l2kora, 4 } },
	h = function(a, b, d)
		local n = szum(a / 6, b / 6, 1) * .8 + szum(a / 2.5, b / 2.5, 2) * .2 + .5 * (1 - gl(1, 7, d))
		return n > .6 and .5 or n > .52 and 0 or -.5, n > .6 and 1 or n > .52 and 2 or 3
	end,
	r = gaj(function(a, b, d, g) return g == 1 and .34 or 0 end),
}
-- stary bór: wzgórza porośnięte świerkami, w zboczach widać skałę
TE.las3 = {
	mrok = PAL.mrokc, zasieg = 28, lip = 6, prog = 1.5, drzewa = { "las3" },
	grunt = { { b = { PAL.l3traw, PAL.l3trawc, PAL.l3smuga }, g = trawa }, { b = { PAL.l3iglyc, PAL.l3igly, PAL.l3kora }, g = trawa } },
	s = { { PAL.skala, 14 }, { PAL.szary, 5 }, { PAL.skala, 11 }, { PAL.latarnia, 4 } },
	h = function(a, b, d) local n = szum(a / 8, b / 8, 3) return (floor(n * 4.4) - 1) * 2.5 * gl(1, 7, d), szum(a / 5, b / 5, 9) > .55 and 2 or 1 end,
	r = gaj(function(a, b, d, g) return .3 end),
}
-- zaczarowany las: tarasy i świecące stawy
TE.las4 = {
	mrok = PAL.mrokc, zasieg = 30, lip = 5, drzewa = { "las4" },
	grunt = {
		{ b = { PAL.l4zie, PAL.l4ziec, PAL.l4sci }, g = trawa }, { b = { PAL.l4tur, PAL.l4turc, PAL.l4sci }, g = trawa },
		{ b = { PAL.l4blask, PAL.oslona, PAL.oslonaj }, g = tafla },
	},
	s = { { PAL.l4las, 13 }, { PAL.l4kap, 4 } },
	h = function(a, b, d)
		local n = szum(a / 7, b / 7, 3)
		if n < .27 and d > 3 then return -1, 3 end
		return floor((n - .27) * 5) * 1.5, szum(a / 4, b / 4, 9) > .6 and 2 or 1
	end,
	r = gaj(function(a, b, d, g) return g ~= 3 and .26 or 0 end),
}
-- pradawny las: gęste korony nad wąwozami
TE.las5 = {
	mrok = PAL.mrokc, zasieg = 28, lip = 5, prog = 1.5, drzewa = { "las5" },
	grunt = { { b = { PAL.l5ziem, PAL.l5ziemc, PAL.l5sciez }, g = trawa }, { b = { PAL.l5sciol, PAL.l5sciolc, PAL.l5lisj }, g = trawa } },
	s = { { PAL.l5kam, 14 }, { PAL.l5kora, 3 } },
	h = function(a, b, d) local n = szum(a / 9, b / 9, 3) return (1 - floor(n * 4)) * 2.5 * gl(1, 7, d), szum(a / 4, b / 4, 9) > .5 and 2 or 1 end,
	r = gaj(function(a, b, d, g) return .3 end),
}
-- obóz: spokojny las z dwóch najbliższych krain
TE.oboz = {
	mrok = PAL.mrokc, zasieg = 30, lip = 5, drzewa = { "las1", "las3" },
	grunt = { { b = { PAL.obtrawa, PAL.obtrawac, PAL.l1laka }, g = trawa }, { b = { PAL.obsciol, PAL.obtrawac, PAL.obplotnoc }, g = trawa } },
	s = { { PAL.obglinac, 13 }, { PAL.skora, 4 } },
	h = function(a, b, d) local n = szum(a / 9, b / 9, 3) return floor(n * 3) * 1 * gl(1, 7, d), szum(a / 5, b / 5, 9) > .5 and 2 or 1 end,
	r = gaj(function(a, b, d, g) return .3 end),
}

-- ---------- pustynia ----------
TE.karawan = {
	mrok = PAL.wrogc, zasieg = 32, moc = .58,
	grunt = {
		{ b = { PAL.kpiasek, PAL.kpiasekc, PAL.ppiasekj }, g = piach }, { b = { PAL.ppiasekj, PAL.kpiasek, PAL.papier }, g = piach }, { b = { PAL.kpiasekd, PAL.kdroga, PAL.kpiasek }, g = piach },
	},
	s = { { PAL.kpiasekc, 9 }, { PAL.kpiasekd, 8 } }, h = wydmy(5, 13),
}
TE.pus1 = {
	mrok = PAL.wrogc, zasieg = 32, moc = .56,
	grunt = {
		{ b = { PAL.p1wydma, PAL.p1wydmac, PAL.p1wydmaj }, g = piach }, { b = { PAL.p1wydmaj, PAL.p1wydma, PAL.p1ubite }, g = piach }, { b = { PAL.p1wydmac, PAL.p1cien, PAL.p1wydma }, g = piach },
	},
	s = { { PAL.p1wydmac, 9 }, { PAL.p1cien, 8 } }, h = wydmy(7, 15),
}
-- oaza: brzeg z palmami, dalej laguna
TE.pus2 = {
	mrok = PAL.p4fuga, moc = .8, zasieg = 36, lip = 4,
	grunt = {
		{ b = { PAL.p2traw, PAL.p2trawc, PAL.p2pias }, g = trawa }, { b = { PAL.p2pias, PAL.p2piasc, PAL.papier }, g = piach },
		{ b = { PAL.p2wodaj, PAL.p2woda, PAL.papier }, g = tafla }, { b = { PAL.p2woda, PAL.p2kaf, PAL.p2wodaj }, g = tafla }, { b = { PAL.p2kaf, PAL.p2kafc, PAL.p2wodaj }, g = tafla },
	},
	s = { { PAL.p2piasc, 9 }, { PAL.p2pias, 5 } },
	h = function(a, b, d)
		local n = szum(a / 5, b / 5, 1)
		local e = d + (n - .5) * 9
		if d > 14 and szum(a / 5 + 30, b / 5, 4) > .74 then e = 5 end -- wysepka
		if e < 4 then return .5, 1 elseif e < 7 then return 0, 2 elseif e < 9.5 then return -.5, 3 elseif e < 15 then return -.5, 4 end
		return -.5, 5
	end,
	rz = function() return require(script.Parent.Pus2o).rz end, rzile = 2,
	r = gaj(function(a, b, d, g) return g == 1 and .16 or g == 2 and .05 or 0 end),
}
-- kanion: od ściany skała schodzi półkami do wąwozu, z mgły na dnie wystają samotne stoliwa
TE.pus3 = {
	mrok = PAL.p3dolc, zasieg = 34, gleb = 10, prog = 2,
	grunt = {
		{ b = { PAL.p3skalaj, PAL.p3skala, PAL.p3pias }, g = glaz }, { b = { PAL.p3mgla, PAL.p3dol, PAL.p3mglaj }, g = function(fx, fy, w, px, py) return kropki(px, py, 97) and 3 or 1 end },
	},
	s = { { PAL.p3krem, 6 }, { PAL.p3skala, 17 }, { PAL.p3skalac, 8 }, { PAL.p3skalaj, 14 }, { PAL.p3fio, 6 } },
	h = function(a, b, d)
		local n = szum(a / 7, b / 7, 3)
		local st = gl(2, 28, d + (n - .5) * 9)
		local z = 2.5 - floor(st * 5.99) * 3
		local m = szum(a / 6 + 40, b / 6, 4) -- stoliwa
		if d > 9 and m > .64 then z = -2 + floor((m - .64) * 20) * 3 end
		return z, z < -11 and 2 or 1
	end,
}
-- miasto ze szkła: nocne dachy sąsiednich dzielnic
TE.pus4 = {
	mrok = PAL.p4ton, zasieg = 32, lip = 6,
	grunt = {
		{ b = { PAL.p4noc, PAL.p4murc, PAL.p4nocj }, g = function(fx, fy, w, px, py) return murki(fx, fy, w, .34) and 2 or kropki(px, py, 113) and 3 or 1 end },
		{ b = { PAL.p4moz, PAL.p4murc, PAL.p4mozj }, g = function(fx, fy, w) if murki(fx, fy, w, .34) then return 2 end return (fx < .12 or fy < .12) and 3 or 1 end },
		{ b = { PAL.p4spod, PAL.p4spodc, PAL.p4nocc }, g = trawa },
	},
	s = { { PAL.p4murc, 30 }, { PAL.p4gra, 4 } }, h = dachy(6, 1.5),
}
-- grobowiec: jesteśmy w środku piramidy, więc od ścian schodzą w ciemność jej wielkie kamienne stopnie
TE.pus5 = {
	mrok = PAL.p1jamad, zasieg = 26,
	grunt = { { b = { PAL.p5sciana, PAL.p5gora, PAL.p5piwc }, g = function(fx, fy, w, px, py) if fx < .07 or fy < .07 then return 2 end return kropki(px, py, 113) and 3 or 1 end } },
	s = { { PAL.p5gora, 11 }, { PAL.p5spod, 2 }, { PAL.p5gora, 11 }, { PAL.p5spod, 2 } },
	h = function(a, b, d) return 1 - floor(max(0, d - 1) / 5) * 2, 1 end,
}

-- ---------- barwy ----------
-- wszystkie farby krainy w STP stopniach jasności; stopień 0 = całkiem ciemno
local FARBY = {}
local function farby(k)
	if FARBY[k] then return FARBY[k] end
	local t = TE[k]
	local dal = R.hx(t.mrok)
	local f = { cdal = dal, dal = R.u32(dal), g = {}, gs = {}, s = {}, b = {}, bk = {}, ink = {}, jas = {} }
	for l = 0, STP do
		local q = l / STP * (t.moc or MOC)
		local function p(c, ile) return R.u32(R.mix(dal, c, q * (ile or 1))) end
		f.g[l], f.gs[l], f.s[l], f.b[l], f.bk[l] = {}, {}, {}, {}, {}
		for i, g in t.grunt do
			f.g[l][i], f.gs[l][i] = {}, {}
			for j, h in g.b do f.g[l][i][j] = p(R.hx(h)) f.gs[l][i][j] = p(R.mix(R.hx(h), dal, .38)) end
		end
		-- ścianki: na każdy piksel wysokości jedna barwa
		local n = 0
		for _, w in t.s do
			local c = R.hx(w[1])
			for i = 1, w[2] do
				local cc = i == 1 and R.mix(c, dal, .3) or c
				f.s[l][n] = p(R.mix(cc, cFIO, .1)) f.b[l][n] = p(R.mix(R.mul(cc, .78), cFIO, .24)) f.bk[l][n] = p(R.mix(R.mul(cc, .62), cINK, .3))
				n += 1
			end
		end
		f.n = n
		f.ink[l] = R.u32(R.mix(dal, cINK, min(1, l / 3) * (.3 + .55 * q)))
		f.jas[l] = p(R.mix(R.hx(t.grunt[1].b[1]), cPAP, .5))
	end
	FARBY[k] = f
	return f
end

-- ---------- rysowanie ----------
-- góra pola: romb 60 na 36, wzór liczy się raz na odmianę i jasność
local X0, X1 = {}, {}
for r = 0, 35 do local q = (r < 18 and r + .5 or 35.5 - r) * 5 / 3 X0[r], X1[r] = floor(30 - q + .5), floor(30 + q + .5) end
local ROMB = {}
local function romb(k, i, w, l, c)
	local kl = (((i * 16 + w) * (STP + 1)) + l) * 2 + (c and 1 or 0)
	local m = ROMB[k]
	if not m then ROMB[k] = {} m = ROMB[k] end
	local b = m[kl]
	if b then return b end
	b = buffer.create(60 * 36 * 4)
	local g = TE[k].grunt[i]
	local f = (c and farby(k).gs or farby(k).g)[l][i]
	for r = 0, 35 do for x = X0[r], X1[r] - 1 do
		local u, v = (x + .5 - 30) / KX, (r + .5 - 18) / KY
		wu32(b, (r * 60 + x) * 4, f[g.g(math.clamp(1 + (u + v) / 2, 0, 1.999), math.clamp(1 + (u - v) / 2, 0, 1.999), w, x, r)])
	end end
	m[kl] = b
	return b
end
function Kr.zapomnij() table.clear(ROMB) end

-- rzeczy krainy (drzewa z jej atlasu albo z przepisu) w STP / 2 stopniach jasności; odc = odcinki pełnych pikseli
local RZ = {}
local function rzeczy(k)
	if RZ.k == k then return RZ.l end
	local t, l = TE[k], {}
	-- atlas krainy może jeszcze jechać z serwera: czekanie tutaj zatrzymałoby całą grę, więc na razie teren jest bez drzew i nic się nie zapamiętuje
	for _, n in t.drzewa or {} do if not require(script.Parent.Obraz).jest(n) then return l, true end end
	for _, n in t.drzewa or {} do for _, s in require(script.Parent.Skladak).sztuki(n, t.drz or "drzewo") do table.insert(l, { s = s, j = {} }) end end
	if t.rz then for i, f in t.rz() do if i <= t.rzile then table.insert(l, { s = f(), j = {} }) end end end
	RZ = { k = k, l = l }
	return l
end
local function zgas(e, l, f, moc)
	l = l // 2
	if e.j[l] then return e.j[l] end
	local s, zam = e.s, {}
	local b, dal, q = buffer.create(s.w * s.h * 4), f.cdal, l * 2 / STP * moc * .92
	if not e.o then
		e.o = {}
		for r = 0, s.h - 1 do
			local od = nil
			for x = 0, s.w do
				local pel = x < s.w and ru32(s.col, (r * s.w + x) * 4) ~= 0
				if pel then od = od or x elseif od then table.insert(e.o, { r, od, x }) od = nil end
			end
		end
	end
	for _, o in e.o do for x = o[2], o[3] - 1 do
		local i = (o[1] * s.w + x) * 4
		local p = ru32(s.col, i)
		local c = zam[p]
		if not c then c = p == R.INK and f.ink[l * 2] or R.u32(R.mix(dal, { bit32.band(p, 255), bit32.extract(p, 8, 8), bit32.extract(p, 16, 8) }, q)) zam[p] = c end
		wu32(b, i, c)
	end end
	e.j[l] = b
	return b
end

-- rysuje teren na obrazie w * h; jest(x, y) mówi, czy to miejsce (w klockach) należy do pomieszczenia; bez niej cały obraz to teren w tej samej odległości od ściany
function Kr.rysuj(k, ma, w, h, jest)
	local t, f = TE[k], farby(k)
	local W2, H2 = w // 2, h // 2
	local RA = ceil((w / 2 / KX + h / 2 / KY) / 4) + 8
	local N = 2 * RA + 1
	local function ix(a, b) return (b + RA) * N + a + RA + 1 end
	-- odległość od pomieszczeń (a, b = numer pola, pole zaczyna się w a * 2, b * 2)
	local D, CAP = table.create(N * N, 999), table.create(N * N, 99)
	if jest then
		for b = -RA, RA do for a = -RA, RA do if jest(a * 2 + 1, b * 2 + 1) then D[ix(a, b)] = 0 end end end
		for b = -RA + 1, RA - 1 do for a = -RA + 1, RA - 1 do local i = ix(a, b) D[i] = min(D[i], D[i - 1] + 2, D[i - N] + 2, D[i - N - 1] + 2.8, D[i - N + 1] + 2.8) end end
		for b = RA - 1, -RA + 1, -1 do for a = RA - 1, -RA + 1, -1 do local i = ix(a, b) D[i] = min(D[i], D[i + 1] + 2, D[i + N] + 2, D[i + N + 1] + 2.8, D[i + N - 1] + 2.8) end end
		-- przed pomieszczeniem (niżej na ekranie) teren nie może go zasłonić: tym wyższy, im dalej
		for s = -2 * RA, 2 * RA do for a = -RA, RA do
			local b = a + s
			if b >= -RA and b <= RA then local i = ix(a, b) if D[i] == 0 then for q = 1, 12 do if a + q <= RA and b - q >= -RA then local j = ix(a + q, b - q) CAP[j] = min(CAP[j], q * 2.1 - .4) end end end end
		end end
	else for i = 1, N * N do D[i] = 13 end end
	-- E = jak głęboko w pomieszczeniu leży pole: nieodkryta sala wygląda jak ziemia, która w głębi ginie w ciemności
	local E = table.create(N * N, 0)
	if jest then
		for i = 1, N * N do if D[i] == 0 then E[i] = 99 end end
		for b = -RA + 1, RA - 1 do for a = -RA + 1, RA - 1 do local i = ix(a, b) E[i] = min(E[i], E[i - 1] + 2, E[i - N] + 2, E[i - N - 1] + 2.8, E[i - N + 1] + 2.8) end end
		for b = RA - 1, -RA + 1, -1 do for a = RA - 1, -RA + 1, -1 do local i = ix(a, b) E[i] = min(E[i], E[i + 1] + 2, E[i + N] + 2, E[i + N + 1] + 2.8, E[i + N - 1] + 2.8) end end
	end
	-- wysokości i grunty
	local Z, G, V = table.create(N * N, 0), table.create(N * N, 1), {}
	local ch = t.h
	for b = -RA, RA do for a = -RA, RA do
		local i = ix(a, b)
		local d = D[i]
		if d > 0 then
			local z, g, v = ch(a, b, d)
			z = min(z, CAP[i])
			Z[i], G[i] = floor(floor(z * 2 + .5) / 2 * KZ + .5), g or 1
			V[i] = v
		end
	end end
	local zas, gleb = t.zasieg or 24, t.gleb or 9
	local dal, nS = f.dal, f.n
	for r = 0, h - 1 do if r == 0 then for x = 0, w - 1 do wu32(ma, x * 4, dal) end else copy(ma, r * w * 4, ma, 0, w * 4) end end
	-- od najdalszych (góra ekranu) do najbliższych
	local prog = floor((t.prog or .4) * KZ)
	local rz, brak = nil, nil
	if t.r then rz, brak = rzeczy(k) end
	for s = floor(H2 / KY / 2) + 3, -floor(H2 / KY / 2) - 12, -1 do
		-- s = b - a; pola jednego rzędu ekranu mają tę samą różnicę
		for a = -RA + 1, RA - 1 do
			local b = a + s
			if b <= -RA or b >= RA then continue end
			local cx = W2 + (a + b + 1) * 2 * KX
			if cx < -30 or cx >= w + 30 then continue end
			local i = ix(a, b)
			local z, d = Z[i], D[i]
			local cy = H2 - s * 2 * KY - z
			-- jasność: gaśnie z odległością od mapy i w głąb
			local q = d == 0 and .1 + .75 * (1 - gl(0, 11, E[i])) or (1 - gl(0, zas, d - 1)) * (z < 0 and max(0, 1 + z / KZ / gleb * .55) or 1)
			local l = floor(q * STP + .5)
			if l == 0 then continue end -- całkiem ciemno, a tak jest pomalowany cały obraz
			local zl, zp = Z[i - N], Z[i + 1] -- sąsiedzi z przodu: w lewo i w prawo
			local ink, jas = f.ink[l], f.jas[l]
			-- ścianki
			for bok = 0, 1 do
				local dz = z - (bok == 0 and zl or zp)
				if dz > 0 then
					-- róg: obok nie ma ciągu dalszego tej samej ściany
					local ob = bok == 0 and i - 1 or i + N
					local rog = Z[ob] ~= z or Z[bok == 0 and ob - N or ob + 1] >= z
					for x = 0, 29 do
						local X = bok == 0 and cx - 30 + x or cx + x
						if X >= 0 and X < w then
							local y0 = cy + (bok == 0 and floor(x * .6 + .5) or 18 - floor(x * .6 + .5)) - 1
							local lg, lipB = t.lip or 0, f.g
							local kra = (t.krat or rog) and (x == 0 and bok == 0 or x == 29 and bok == 1)
							for y = max(0, y0), min(h - 1, y0 + dz) do
								local p = y - y0
								local ll = max(0, l - floor(p / KZ / gleb * .55 * STP * .8))
								local e = (z - p) % nS
								local kol = bok == 0 and f.s[ll][e] or ((X + y * 2) % 6 < 2 and f.bk[ll][e] or f.b[ll][e])
								if p < lg then kol = (bok == 0 and lipB or f.gs)[ll][G[i]][bok == 0 and 1 or 2] elseif p == lg and lg > 0 then kol = f.ink[ll] end
								if kra or p >= dz - 1 then kol = f.ink[ll] end
								wu32(ma, (y * w + X) * 4, kol)
							end
						end
					end
				end
			end
			-- góra
			local cien = false
			for q2 = 1, 5 do
				local a2, b2 = a - floor(q2 * .44 + .3), b - q2
				if b2 < -RA or a2 < -RA then break end
				if Z[ix(a2, b2)] - z > (q2 * 2.3 - 1) * KZ then cien = true break end
			end
			local ro = romb(k, G[i], V[i] or floor(los(a, b, 7) * 8), l, cien)
			for r = 0, 35 do
				local y = cy - 18 + r
				if y >= 0 and y < h then
					local x0, x1 = X0[r], X1[r]
					local X = cx - 30
					if X + x0 < 0 then x0 = -X end
					if X + x1 > w then x1 = w - X end
					if x1 > x0 then copy(ma, (y * w + X + x0) * 4, ro, (r * 60 + x0) * 4, (x1 - x0) * 4) end
				end
			end
			-- kreski: jasny brzeg nad uskokiem z przodu, ciemny za plecami i u stóp wyższego pola
			local function pkt(x, y, c) if x >= 0 and x < w and y >= 0 and y < h then wu32(ma, (y * w + x) * 4, c) end end
			if z - zl > 0 then for x = 0, 29 do pkt(cx - 30 + x, cy + floor(x * .6 + .5) - 1, jas) end end
			if z - zp > 0 then for x = 0, 29 do pkt(cx + x, cy + 17 - floor(x * .6 + .5), jas) end end
			local tl, tp = Z[i - 1], Z[i + N] -- sąsiedzi z tyłu: w lewo i w prawo
			if abs(z - tl) >= prog then for x = 0, 29 do local y = cy - floor(x * .6 + .5) pkt(cx - 30 + x, y, ink) if z > tl then pkt(cx - 30 + x, y - 1, ink) end end end
			if abs(z - tp) >= prog then for x = 0, 29 do local y = cy - 17 + floor(x * .6 + .5) pkt(cx + x, y, ink) if z > tp then pkt(cx + x, y - 1, ink) end end end
			-- to, co tu rośnie
			if rz and d > 0 and l > 1 then
				local nr, dx, dy = t.r(a, b, d, z, G[i], CAP[i], #rz)
				if nr then
					local e = rz[nr]
					local bu, s2 = zgas(e, l, f, t.moc or MOC), e.s
					local X, Y = cx + dx + s2.ox, cy + dy + s2.oy
					for _, o in e.o do
						local y, x0, x1 = Y + o[1], o[2], o[3]
						if y >= 0 and y < h then
							if X + x0 < 0 then x0 = -X end
							if X + x1 > w then x1 = w - X end
							if x1 > x0 then copy(ma, (y * w + X + x0) * 4, bu, (o[1] * s2.w + x0) * 4, (x1 - x0) * 4) end
						end
					end
				end
			end
		end
	end
	ROMB[k] = nil
	RZ = {}
	return not brak -- false = teren bez drzew, warto narysować go później jeszcze raz
end

return Kr
