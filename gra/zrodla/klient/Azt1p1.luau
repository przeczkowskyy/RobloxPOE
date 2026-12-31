--!native
--!optimize 2
-- Szepcząca dżungla, poziom 1: mrówcza dzielnica o świcie. Kopce z czerwonej gliny, bananowce i obóz botanika, któremu mrówki zjadły piknik. Boss: Azt1p1b.luau.
-- Czego tu nie ma, bierze się z Azt1.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na, Bo = require(script.Parent.Azt1n), require(script.Parent.Azt1p1b)
local L = { RU = {}, T = Bo.T, POC = Bo.POC, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC, STANY = Bo.STANY }
local sin, cos, abs, floor = math.sin, math.cos, math.abs, math.floor
L.N, L.MO, L.WAGA = "ANTHILL ACRES", 6.6, { 4.5, 3 }
L.BOSS, L.WEJ = "a1milion", "one boss. about 999,999 legs too many"
L.RADA = "The shape tells you the attack. Scattered? Squash every squad before they regroup."
function L.start(N) Bo.start(N, L.RU) end
L.rysuj = Bo.rysuj
function L.zadania(l, duszek) Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end) end
function L.podloga(ekran) Bo.podloga(ekran) Na.napisy(ekran, O) end
L.duszki = Bo.duszki

-- ---------- mapa ----------
L.ODC = { PAL.a1magj, .12, 1.03 }
L.LOSUJ = { gr = { r = 6, m = 4, t = 4, z = 3, l = 3, p = 3, g = 1, b = 2 }, ile = 35, N = 3, staw = 1 }
local function fala(x, y) return sin((x + y) * .3 + 1.6 * sin((x - y) * .13)) end
L.KRAJ = {
	-- wydeptane mrówcze trakty z czerwonej gliny, na arenie wielkie gliniane podwórko w kręgi
	zie = function(x, y, q)
		if q.r then
			local r = q.r + q.s * .5
			if r < 2.4 then return "a1glic", 1 end
			if r > 17.4 then return q.k == 1 and "a1traw" or "a1trawj", 0 end
			if floor(r / 2.9) % 2 == 1 then return q.k == 1 and "a1gli" or "a1glij", 1 end
			return q.s > .45 and "a1glic" or "a1gli", 1
		end
		if q.sz < 1.9 or q.rd and (q.rd < 3 or q.rd > 11 and q.rd < 12.2) then return q.s > .3 and "a1glij" or q.k == 1 and "a1gli" or "a1glic", 1 end
		local f = fala(x, y) + q.s * .7
		if f > 1 then return "a1glij", 0 end
		return f > .5 and "a1trawj" or f < -.8 and "a1trawc" or q.k == 1 and "a1traw" or "a1trawj", 0
	end,
	sciany = { { "mrowisko", 13, 9 }, { "krzak", 16, 6 }, { "skrzydlo", 16, 6 }, { "kamien", 10, 7 }, { "helikonia", 10, 8 }, { "papugi", 3, 18 }, { "lampa", 9, 14 }, { "bananowiec", 6, 11 } },
	luz = { { "skrawki", 40, 2.4 }, { "kepa", 80, 1.8 }, { "lisciol", 40, 2 }, { "paproc", 24, 2.6 }, { "orchidea", 12, 3 } },
	arena = { tyl = { "mrowiskoD", "figD" }, mur = { { "mrowisko", 6 }, { "bananowiec", 3 }, { "lampa", 4 }, { "skrzydlo", 3 }, { "koc", 1 } }, luz = { { "skrawki", 16 } }, tron = false },
	duza = { tyl = { "mrowiskoD" }, mur = { { "mrowisko", 3 }, { "bananowiec", 2 }, { "lampa", 2 } }, luz = { { "skrawki", 10 } } },
	tematy = {
		{ tyl = { "mrowiskoD" }, mur = { { "mrowisko", 3 }, { "skrzydlo", 2 } }, luz = { { "skrawki", 10 } } }, -- mrówcze miasto
		{ mur = { { "bananowiec", 5 }, { "krzak", 2 } }, luz = { { "lisciol", 10 }, { "skrawki", 4 } } }, -- bananowy gaj
		{ mur = { { "koc", 1 }, { "lampa", 2 }, { "kamien", 2 } }, luz = { { "orchidea", 8 }, { "skrawki", 6 } } }, -- obóz botanika
		{ tyl = { "figD" }, mur = { { "korzen", 3 }, { "krzak", 2 } }, luz = { { "paproc", 8 }, { "grzybek", 5 } } }, -- wielki figowiec
		{ mur = { { "papugi", 2 }, { "helikonia", 4 }, { "palma", 2 } }, luz = { { "platek", 8 }, { "orchidea", 5 } } }, -- papugi
		{ tyl = { "glowaD" }, mur = { { "bloki", 2 }, { "mrowisko", 2 } }, luz = { { "skrawki", 6 }, { "glif", 2 } } }, -- głowa, w której mieszkają mrówki
	},
}

-- ---------- zadanie od kota: kanapka botanika ----------
local function kanapka(f)
	local o = R.model(30, 1.3) local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	local b = o:at(0, 0, .5 + z * .1, 0, 1, -24)
	for i, q in { { PAL.pieczywo or PAL.a1glij, 1.6 }, { PAL.a1lim, .8 }, { PAL.a1czr, .9 }, { PAL.krem, .7 }, { PAL.a1glij, 2 } } do local zz = ({ 0, 1.6, 2.3, 3.1, 3.7 })[i] b:m(0, 0, zz, 9 + (i == 2 and .8 or 0), 7 + (i == 2 and .8 or 0), q[2], q[1]) end
	b:m(4, -3, 3.6, 2.4, 2.2, 2.4, PAL.papier) for i = 0, 2 do b:m(-2.4 + i * 2.2, -1 + i % 2 * 2, 5.6, .7, .7, .5, PAL.papier) end b:m(0, 0, 5.4, .6, .6, 5, PAL.a1pienj) b:m(.9, 0, 8.6, 2.2, .5, 1.6, PAL.a1mag)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 8, sin(a) * 8, 3 + (i + f) % 4 * 1.6, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "a1kot", n = "PROF. BOTANICAT",
	nowe = "Ants took my sandwich!\nOne million ants,\none cheese sandwich.", ma = "It walked off by itself\ndown some side path.\nLook for the toothpick!", gotowe = "My sandwich! Only\nslightly marched on.\nTake this, brave friend.", koniec = "Shh. I am studying\nwhat ants do to cheese.",
	ile = function() return require(script.Parent.Kampania).st.a1p1kan and 1 or 0 end, trzeba = 1, zl = 9400, exp = 1200,
	rzecz = { k = "a1p1kan", tab = "CHEESE SANDWICH", n = "SANDWICH SAVED", m = kanapka }, nag = "helms", jak = 4,
}
L.RADAK = "A sandwich with a pink flag lies on one of the side glades."
L.KOT = { "a1kot", function(fut)
	return { fut = fut("bialy"), stroj = { t = PAL.l1siano, n = PAL.wieko, b = PAL.a1pien, szal = PAL.a1lis },
		-- kamizelka z kieszeniami i lupa
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 2.6, -3.2, -.2, 2.4, .7, 7, PAL.wieko) b:m(q * 2.6, -3.6, 1, 2, .5, 2, PAL.a1pienj) b:m(q * 2.6, -3.6, 4, 1.8, .5, 1.6, PAL.a1pienj) end b:m(5.2, -3, 1, .9, .9, 3, PAL.a1pienc) b:m(5.2, -3, 4, 3.2, .8, 3.2, PAL.zloto) b:m(5.2, -3.3, 4.6, 2, .6, 2, PAL.a1wodj) end,
		-- hełm korkowy z orchideą i okulary
		glowa = function(h) h:m(0, .4, 10, 16.4, 13.6, 1.1, PAL.krem) h:m(0, .4, 10, 13, 16, 1.1, PAL.krem) h:m(0, .8, 11, 11, 9.6, 3.4, PAL.krem) h:m(0, .8, 14.2, 7.4, 6.4, 1.6, PAL.krem) h:m(0, .8, 11, 11.4, 10, 1.1, PAL.a1lis) h:m(0, .8, 15.6, 1.8, 1.8, 1, PAL.zloto)
			for i = 0, 3 do local a = i * 1.57 h:m(4.4 + cos(a) * 1.1, -4.6, 12 + sin(a) * 1.1, 1.3, .8, 1.3, PAL.a1mag) end h:m(4.4, -5, 12, 1, .8, 1, PAL.zloto)
			for q = -1, 1, 2 do h:m(q * 2.6, -5.9, 3.6, 3.6, .5, 3.6, PAL.zloto) h:m(q * 2.6, -6.1, 4.1, 2.6, .4, 2.6, PAL.a1wodj) end h:m(0, -5.9, 5.1, 1.6, .5, .6, PAL.zloto) end }
end }
L.GLOSY = Bo.GLOSY
return L
