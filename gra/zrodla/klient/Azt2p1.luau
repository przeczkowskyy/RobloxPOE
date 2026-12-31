--!native
--!optimize 2
-- Zatopione studnie, poziom 1: FLOATING GARDENS. Poranek na pływających ogrodach: grządki aksamitek i kukurydzy, deski między kanałami, topole na brzegach. Boss: Azt2p1b.luau. Czego tu nie ma, bierze się z Azt2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na, Bo = require(script.Parent.Azt1n), require(script.Parent.Azt2p1b)
local L = { RU = {}, T = Bo.T, POC = Bo.POC, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC, STANY = Bo.STANY }
local sin, cos, abs, floor = math.sin, math.cos, math.abs, math.floor
local INK, PAP, ZL = PAL.tusz, PAL.papier, PAL.zloto
local kr = Na.kr
L.N, L.MO, L.WAGA = "FLOATING GARDENS", 6.95, { 4.5, 3 }
L.BOSS, L.WEJ = "a2axel", "the smile is permanent. the legs are not"
L.RADA = "Catch the runaway parts before they crawl back. When he stands on guard, keep your claws to yourself."
function L.start(N) Bo.start(N, L.RU) end
L.rysuj = Bo.rysuj
function L.zadania(l, duszek) Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end) end
function L.podloga(ekran) Na.napisy(ekran, O) end

L.ODC = { PAL.a2mar, .1 }
L.LOSUJ = { gr = { r = 5, s = 4, b = 4, c = 3, g = 2, m = 4, p = 3 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 5, jez = 1, bagno = 10 }
L.KTO = { r = "a2rybka a2rybka a2rybka", p = "a2krab a2krab", s = "a2krab a2rybka a2rybka", b = "a2rozdym a2rozdym a2rybka", c = "a2kapi a2rybka a2rybka", g = "a2kapi a2krab", m = "a2rozdym a2krab a2rybka", N = "a2wanna" }
L.KRAJ = {
	-- zagony: rzędy ziemi i zieleni, ścieżki z desek, wszędzie kanały; arena to pomost na środku stawu z kwietnym słońcem
	zie = function(x, y, q)
		if q.r then
			local r, a = q.r, math.deg(math.atan2(q.dy, q.dx)) % 45
			if r < 3 then return "a2des", 1 end
			if r < 9.4 and abs(a - 22.5) < 7 + (9.4 - r) then return "a2nie", 1 end
			if r < 10.4 then return q.k == 1 and "a2wap" or "a2wapj", 1 end
			if r < 11.8 then return "a2des", 1 end
			if r < 17.4 then return (floor(r) % 2 == 0) and "a2des" or "a2desj", 1 end
			return q.k == 1 and "a2lisj" or "a2trz", 0
		end
		if q.mokro then return "a2bagc", 0 end
		if q.sz < 1.5 then return (floor(x) + floor(y)) % 3 == 0 and "a2des" or "a2desj", 1 end
		if q.rd and q.rd > 9.4 and q.rd < 10.8 then return "a2desj", 1 end
		if q.dw < 1.4 then return "a2lisj", 0 end
		local z = floor(x) % 5 if z == 0 or z == 1 then return q.k == 1 and "a2bag" or "a2bagc", 0 end
		return q.s > .4 and "a2trzj" or q.k == 1 and "a2lisj" or "a2trz", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "a2trzc" or "a2bagc" end,
	brzeg = { "trzcinki", .5, "kwiatki", .14 }, naWodzie = { { "lilia", .14 }, { "kaczka", .014 } },
	sciany = { { "grzadka", 24, 6 }, { "taro", 14, 6 }, { "trzcina", 14, 6 }, { "dzbany", 7, 9 }, { "pal", 12, 11 }, { "kamien", 6, 8 } },
	luz = { { "kwiatki", 90, 1.8 }, { "kepa", 60, 1.8 }, { "paproc", 30, 2.6 }, { "muszelki", 12, 3 } },
	jezioro = { "lodz" },
	arena = { tyl = { "tarasyD", "wierzbaD" }, mur = { { "grzadka", 6 }, { "pal", 5 }, { "dzbany", 3 }, { "lodz", 2 } }, krag = { { "kwiatki", 17.6, 26 } }, tron = false },
	duza = { tyl = { "wierzbaD" }, mur = { { "grzadka", 4 }, { "pal", 2 } }, krag = { { "kwiatki", 9, 14 } } },
	tematy = {
		{ mur = { { "grzadka", 5 }, { "pal", 1 } }, luz = { { "kwiatki", 14 } } }, -- zagony
		{ tyl = { "wierzbaD" }, mur = { { "trzcina", 3 }, { "taro", 2 } }, luz = { { "kepa", 8 } } }, -- wierzba
		{ mur = { { "lodz", 2 }, { "pal", 2 }, { "dzbany", 2 } }, luz = { { "kwiatki", 6 } } }, -- przystań ogrodników
		{ tyl = { "tarasyD" }, mur = { { "taro", 4 } }, luz = { { "kaluza", 6 } } }, -- źródło
		{ mur = { { "koc", 1 }, { "grzadka", 2 }, { "dzbany", 2 } }, luz = { { "kwiatki", 6 } } }, -- obóz ogrodnika
		{ mur = { { "trzcina", 6 } }, luz = { { "kepa", 12 }, { "muszelki", 4 } } }, -- trzciny
	},
}
-- ---------- zadanie od kota: złota kaczka ogrodniczki ----------
local function kaczka(f)
	local o = R.model(30, 1.4) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] local b = o:at(0, 0, .3 + z * .1, 0, 1, 0, -6)
	b:m(0, 1, 0, 6, 8, 4, ZL) b:m(0, 4.6, 2.4, 3, 2.4, 2.4, ZL) b:m(0, -2.6, 3.4, 4.4, 4.4, 4.2, ZL) b:m(0, -5.4, 4.6, 2.6, 2, 1.1, PAL.a2kor) for q = -1, 1, 2 do b:m(q * 1.4, -4.9, 5.6, 1, .4, 1.2, INK) b:m(q * 3.1, 1.4, 1, .6, 4.6, 2.4, PAL.zlotoc) end b:m(0, -2.6, 7.6, 3, 3, .8, PAL.a2desj) b:m(0, -2.6, 8.2, 1.8, 1.8, .9, PAL.a2desj)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 8, sin(a) * 8, 3 + (i + f) % 4 * 1.6, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "a2kot1", n = "MARY GOLD",
	nowe = "My lucky duck is gone!\nNo duck, no luck.\nJust look at my corn.", ma = "He is made of wood.\nHe did not swim far.\nHe is a terrible duck.", gotowe = "Sir Quacks! My corn\nis waving at you.\nTake this, sailor.", koniec = "He told me everything.\nHe is a duck of few words.",
	ile = function() return require(script.Parent.Kampania).st.a2p1kon and 1 or 0 end, trzeba = 1, zl = 11000, exp = 1400,
	rzecz = { k = "a2p1kon", tab = "LUCKY DUCK", n = "DUCK FOUND", m = kaczka }, nag = "piere", jak = 4,
}
L.RADAK = "The lucky duck sits on one of the side glades."
L.KOT = { "a2kot1", function(fut)
	return { fut = fut("bialy"), stroj = { t = PAL.a2nie, n = PAL.a2desc, b = PAL.a2bag, szal = PAL.a2mar },
		tulow = function(b) b:m(0, -3.2, -.8, 7.4, .8, 7, PAL.a2desj) b:m(0, -3.6, 1, 4, .6, 2.6, PAL.a2des) for i = -1, 1 do b:m(i * 1.2, -4, 2.8, .9, .6, 2 + abs(i), PAL.a2lisj) b:m(i * 1.2, -4, 4.8 + abs(i), 1.3, .9, 1.1, i == 0 and PAL.a2lil or PAL.a2mar) end end,
		-- słomkowy kapelusz, a na nim gniazdo po kaczce
		glowa = function(h) kr(h, 0, .4, 10, 17, 1, PAL.a2desj) kr(h, 0, .6, 10.9, 10.4, 2.6, PAL.a2desj) kr(h, 0, .6, 11, 10.8, 1, PAL.a2kor) kr(h, 0, .6, 13.4, 7.4, 1.4, PAL.a2des) kr(h, 0, .6, 14.6, 5, .3, INK) h:m(1.6, -1.4, 14.4, .8, 1.8, .6, ZL) for q = -1, 1, 2 do h:m(q * 5.4, -4, 11, 2, 2, 1, PAL.a2mar) end end }
end }
L.GLOSY = Bo.GLOSY
return L
