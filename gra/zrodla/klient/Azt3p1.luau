--!native
--!optimize 2
-- Miasto z boiskiem, poziom 1: COCOA MARKET. Targ w południe: rzędy straganów, worki kakao, kosze papryki, domy z malowidłami, tkaniny na bruku. Boss: Azt3p1b.luau. Czego tu nie ma, bierze się z Azt3.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na, Bo = require(script.Parent.Azt1n), require(script.Parent.Azt3p1b)
local L = { RU = {}, T = Bo.T, POC = Bo.POC, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC, STANY = Bo.STANY }
local sin, cos, abs, floor = math.sin, math.cos, math.abs, math.floor
local INK, PAP, ZL = PAL.tusz, PAL.papier, PAL.zloto
local kr = Na.kr
L.N, L.MO, L.WAGA = "COCOA MARKET", 7.25, { 5, 3 }
L.BOSS, L.WEJ = "a3pulk", "he has outstanding ears. he hears nothing"
L.RADA = "Kernels he misses stay on the ground. When the heat wave comes, knock a hot one back to him."
function L.start(N) Bo.start(N, L.RU) end
L.rysuj, L.duszki, L.zginal = Bo.rysuj, Bo.duszki, Bo.zginal
function L.zadania(l, duszek) Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end) end
function L.podloga(ekran) Na.napisy(ekran, O) end

L.ODC = { PAL.a3zol, .08 }
L.LOSUJ = { gr = { r = 5, p = 4, s = 3, c = 5, i = 3, j = 2, m = 4 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 3, jez = 1, bagno = 0 }
L.KTO = { r = "a3chili a3chili a3chili", p = "a3panc a3panc", s = "a3panc a3chili a3chili", c = "a3kubek a3kubek a3chili", i = "a3indyk a3chili a3chili", j = "a3indyk a3kubek", m = "a3kubek a3panc a3chili", N = "a3pinata" }
L.KRAJ = {
	-- jasny bruk w dużą kratę, przy domach ubita ziemia; plac defilad: słońce z kolb
	zie = function(x, y, q)
		if q.r then
			local r, a = q.r, math.deg(math.atan2(q.dy, q.dx)) % 30
			if r < 3 then return "a3zol", 1 end
			if r < 10.6 and abs(a - 15) < 3 + (10.6 - r) * .9 then return r < 7 and "a3zol" or "a3kre", 1 end
			if r < 11.4 then return "a3tyk", 1 end
			if r > 16.4 and r < 17.6 then return "a3tyk", 1 end
			return (floor(x / 2) + floor(y / 2)) % 2 == 0 and "a3kre" or "a3krec", 1
		end
		if q.mokro then return "a3kamc", 0 end
		if q.sz < 1.8 then return (floor(x) + floor(y)) % 2 == 0 and "a3kre" or "a3krec", 1 end
		if q.rd and q.rd < 9 then return (floor(x / 2) + floor(y / 2)) % 2 == 0 and "a3kre" or "a3ziej", 1 end
		if q.rd and q.rd < 10.2 then return "a3tyk", 1 end
		if q.dw < 1.5 then return q.k == 1 and "a3zie" or "a3ziec", 0 end
		return q.s > .4 and "a3zie" or q.k == 1 and "a3ziej" or q.s < -.4 and "a3krec" or "a3kamj", 1
	end,
	spod = function(_, _, q) return q.k == 1 and "a3ziec" or "a3zie" end,
	sciany = { { "worki", 14, 8 }, { "kosz", 16, 7 }, { "suszarka", 10, 10 }, { "stragan", 10, 9 }, { "czekolada", 7, 13 }, { "kwietnik", 8, 9 }, { "papryka", 14, 6 }, { "kukurydza", 14, 6 }, { "maszt", 5, 15 }, { "ognisko", 6, 14 } },
	luz = { { "ziarna", 46, 2.4 }, { "papryczki", 34, 2.8 }, { "dywanik", 20, 5 }, { "platki", 20, 3 }, { "kepa", 20, 2.4 } },
	arena = { tyl = { "domD", "piramidaD" }, mur = { { "stragan", 3 }, { "worki", 4 }, { "suszarka", 3 }, { "kosz", 4 }, { "ognisko", 3 } }, luz = { { "ziarna", 12 } }, krag = {}, tron = false },
	duza = { tyl = { "domD" }, mur = { { "stragan", 4 }, { "worki", 2 }, { "kosz", 2 } }, luz = { { "dywanik", 3 } } },
	tematy = {
		{ tyl = { "domD" }, mur = { { "stragan", 2 }, { "kosz", 2 } }, luz = { { "papryczki", 8 } } }, -- papryki
		{ mur = { { "worki", 4 }, { "czekolada", 2 }, { "kakaowiec", 2 } }, luz = { { "ziarna", 10 } } }, -- kakao
		{ mur = { { "stragan", 3 }, { "maszt", 1 } }, luz = { { "dywanik", 5 } } }, -- tkaniny
		{ mur = { { "kukurydza", 6 }, { "suszarka", 2 } }, luz = { { "ziarna", 8 } } }, -- poletko
		{ tyl = { "domD" }, mur = { { "czekolada", 1 }, { "worki", 2 }, { "kwietnik", 2 } }, luz = { { "dywanik", 2 } } }, -- kawiarnia
		{ tyl = { "fontannaD" }, mur = { { "kwietnik", 3 } }, luz = { { "platki", 8 } } }, -- studnia miejska
	},
}
-- ---------- zadanie od kota: tajny przepis na kakao ----------
local function trzepak(f)
	local o = R.model(35, 1.4) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] local b = o:at(0, 0, .4 + z * .1, 0, 1, 0, -24)
	b:m(0, 0, 0, 1.6, 1.6, 9, PAL.a3dre) kr(b, 0, 0, -2, 5, 2.6, PAL.a3drej) kr(b, 0, 0, -2.6, 4, .7, ZL) kr(b, 0, 0, 1, 3.4, .8, PAL.a3tyk) kr(b, 0, 0, 2.4, 3, .8, PAL.a3tur) kr(b, 0, 0, 8.8, 2.4, 1.2, ZL)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 8, sin(a) * 8, 3 + (i + f) % 4 * 1.6, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "a3kot1", n = "COCO LATTE",
	nowe = "Best hot cocoa in town!\nCold cocoa today. Some\npepper ran off with my\nwhisk.", ma = "Wooden whisk, gold ring.\nWithout it, it is just\nbrown water. I would\nnever say that aloud.", gotowe = "My whisk! Froth is\nback on the menu.\nSo is my dignity.", koniec = "On the house. Mind the\nmarshmallows, they bite.",
	ile = function() return require(script.Parent.Kampania).st.a3p1kon and 1 or 0 end, trzeba = 1, zl = 12500, exp = 1620,
	rzecz = { k = "a3p1kon", tab = "COCOA WHISK", n = "WHISK FOUND", m = trzepak }, nag = "amus", jak = 4,
}
L.RADAK = "The cocoa whisk glitters on one of the side glades."
L.KOT = { "a3kot1", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAL.a3kre, n = PAL.a3tyk, b = PAL.a3kak, szal = PAL.a3tur },
		tulow = function(b) b:m(0, -3.2, -.4, 6.4, .6, 6, PAP) b:m(0, -3.6, 1, 2.6, .4, 2, PAL.a3kak) for i = -1, 1 do b:m(i * 2, -3.6, 4.6, 1, .4, .8, PAL.a3tyk) end end,
		-- na głowie kubek z pianką zamiast czapki
		glowa = function(h) kr(h, 1.4, .6, 9.8, 6, 4, PAL.a3tyk) kr(h, 1.4, .6, 11, 6.4, .8, ZL) kr(h, 1.4, .6, 13.6, 5, .5, PAL.a3kak) h:m(.8, 0, 14, 1.6, 1.6, 1.2, PAP) h:m(2.4, 1.2, 14, 1.4, 1.4, 1, PAP) h:m(0, -5.3, 1.6, 3, .4, .7, PAL.a3kak) end }
end }
L.GLOSY = Bo.GLOSY
return L
