--!native
--!optimize 2
-- TOURNAMENT GREEN: koty z zadaniami i to, czego szukają (trzy poziomy krainy)
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local sin, cos, pi = math.sin, math.cos, math.pi
local INK, PAP, ZLO, ZLC = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc
local Z = {}
local function st() return require(script.Parent.Kampania).st end
local function iskry(o, f, z, k) for i = 0, 2 do local e = f * pi / 2 + i * 2.1 o:m(cos(e) * 6.6, sin(e) * 6.6, z + sin(e * 2) * 3, 1, 1, 2, i == 0 and PAP or k or PAL.blyskj) end end

-- ---------- poziom 1: ROBIN HOODIE i jego szczęśliwa strzała ----------
local function strzala(f)
	local o = R.model(35, 1.4) local b = o:at(0, 0, .02 + f % 2 * .03, 0, 1, 0, 24)
	H.kr(o, 0, 0, 0, 9, .8, PAL.s1trawj) for i = 0, 6 do b:m(0, 0, 1 + i * 1.9, 1.2, 1.2, 1.95, i % 2 == 0 and PAL.s1drewj or PAL.s1drew) end
	for i = 0, 2 do for q = -1, 1, 2 do b:m(q * 1.6, 0, 11 + i * 1.6, 2.2 - i * .3, .6, 1.4, i % 2 == 0 and ZLO or PAP) b:m(0, q * 1.6, 11 + i * 1.6, .6, 2.2 - i * .3, 1.4, i % 2 == 0 and ZLO or PAP) end end
	b:m(0, 0, 7, 2.4, 2.4, 1.4, PAL.s1czer) iskry(o, f, 8) return R.duszek(o, { prog = .5 })
end
Z.sre1p1 = {
	MOWA = {
		kot = "s1robin", n = "ROBIN HOODIE",
		nowe = "I steal from the rich\nand give to me.\nBut I lost my LUCKY ARROW!", ma = "It has golden feathers.\nI shot it straight up.\nIt never came back down.", gotowe = "So it DID come down!\nYou are a merry cat now.\nThe hat costs extra.", koniec = "Next time I'll aim\nat something.\nLike the ground.",
		ile = function() return st().s1p1strz and 1 or 0 end, trzeba = 1, zl = 4700, exp = 4200,
		rzecz = { k = "s1p1strz", tab = "LUCKY ARROW", n = "ARROW FOUND", m = strzala }, nag = "helms", jak = 4,
	},
	RADAK = "The lucky arrow stands in the grass on one of the side greens.",
	KOT = { "s1robin", function(fut) return {
		fut = fut("bury"), stroj = { t = PAL.s1zie, n = PAL.s1drewc, b = PAL.s1drewc, szal = PAL.s1czer },
		tulow = function(b) b:m(0, -2.95, .6, 6.8, .5, 1, PAL.s1drewc) b:m(0, -3.2, .4, 1.4, .5, 1.4, ZLO) for i = 0, 3 do b:m(-1.8 + i * 1.2, -3 - i % 2 * .1, 2 + i * 1.2, 1.2, .5, 1, PAL.s1drew) end b:m(2.6, 3.4, 1.6, 2.6, 2, 6, PAL.s1drew) for i = 0, 2 do b:m(1.9 + i * .8, 3.4, 7.6, .6, 1.4, 1.8 + i % 2 * .6, i % 2 == 0 and PAP or PAL.s1czer) end end,
		glowa = function(h) h:m(0, .6, 8.6, 13, 11.6, 2, PAL.s1zie) h:m(0, -5, 9, 11, 3, 1, PAL.s1ziec) h:m(0, 1.4, 10.4, 9.6, 9, 2, PAL.s1zie) h:m(0, 2.4, 12.2, 6.4, 6.6, 1.8, PAL.s1ziej) h:m(0, 5, 13, 3, 4, 1.4, PAL.s1ziec) h:at(.5, .1, 1, 0, 1, -34, 26):m(0, 0, 0, 1.2, .8, 8, PAL.s1czer) h:at(.5, .1, 1, 0, 1, -34, 26):m(0, 0, 3, 2, .6, 4, PAL.s1czerj) end,
	} end },
}

-- ---------- poziom 2: MAMA BUNS i placek na konkurs ----------
local function placek(f)
	local o = R.model(25, 1.5) local b = o:at(0, 0, f % 2 * .04) H.kr(b, 0, 0, 0, 14, .8, PAL.s1bial) H.kr(b, 0, 0, .8, 11, 2.6, PAL.s1drewj) H.kr(b, 0, 0, 3, 12.6, 1.2, PAL.s1siano) H.kr(b, 0, 0, 4, 9.6, .8, PAL.s1roza)
	for i = -2, 2 do b:m(i * 2, 0, 4.6, .9, 9 - math.abs(i) * 1.6, .8, PAL.s1siano) b:m(0, i * 2, 4.8, 9 - math.abs(i) * 1.6, .9, .8, PAL.s1siano) end
	-- ślad po gęsim dziobie
	b:m(5, -3.6, .8, 3.4, 3.4, 4.6, PAL.s1bial) b:m(4, -2.6, 1, 2, 2, 2.8, PAL.s1roza) for i = 0, 1 do b:m(-1 + i * 2.6, 1, 7 + i * 1.6 + f % 2, .9, .9, 2, PAP) end iskry(o, f, 7) return R.duszek(o, { prog = .5 })
end
Z.sre1p2 = {
	MOWA = {
		kot = "s1mama", n = "MAMA BUNS",
		nowe = "Thief! A goose waddled off\nwith my PRIZE PIE.\nIt didn't even say honk!", ma = "It can't run far with a pie.\nLook on the side greens.\nFollow the crumbs.", gotowe = "One bite missing...\nThe judges will call it\nrustic. Here, sweetie!", koniec = "Second place!\nThe goose won.",
		ile = function() return st().s1p2pie and 1 or 0 end, trzeba = 1, zl = 4800, exp = 4300,
		rzecz = { k = "s1p2pie", tab = "PRIZE PIE", n = "PIE RESCUED", m = placek }, nag = "butys", jak = 4,
	},
	RADAK = "The goose dropped the pie on one of the side greens.",
	KOT = { "s1mama", function(fut) return {
		fut = fut("bialy"), stroj = { t = PAL.s1roza, n = PAL.s1fio, b = PAL.s1drewc, szal = PAL.s1zolt },
		tulow = function(b) b:m(0, -2.95, -.6, 6, .5, 6.4, PAP) b:m(0, -3.2, 3.6, 3.8, .4, .6, PAL.s1czer) b:m(0, -3.2, .6, 3, .4, 1.8, PAL.s1siano) for q = -1, 1, 2 do b:m(q * 2.8, -3.2, 5, .9, .5, 1.4, PAL.s1roza) end end,
		glowa = function(h) h:m(0, .6, 10, 11.6, 10.6, 1.6, PAP) H.kula(h, 0, 1, 10.4, 11, PAP, PAL.s1bial) h:m(0, .6, 10.6, 12.2, 11.2, 1.2, PAL.s1roza) for q = -1, 1, 2 do h:m(q * 2, -5.4, 10.4, 2.6, 1.2, 2.2, PAL.s1czer) end h:m(0, -5.6, 10.8, 1.2, 1.4, 1.4, PAL.s1czerc) h:m(-4, -4.6, 13, 1.6, 1.6, 1.2, PAL.s1siano) end,
	} end },
}

-- ---------- poziom 3: HERALD HUBERT i trąbka ----------
local function trabka(f)
	local o = R.model(30, 1.45) local b = o:at(0, 0, .3 + f % 2 * .05, 0, 1, 0, 14)
	H.kr(o, 0, 0, 0, 11, .8, PAL.s1fio) H.kr(o, 0, 0, .8, 9, .8, PAL.s1fioj)
	b:m(-1, 0, 3, 14, 1.6, 1.6, ZLO) b:m(-7.6, 0, 2.8, 1.4, 2.4, 2, ZLC) for i, r in { 3, 4.4, 6, 7.4 } do b:m(5 + i * 1.2, 0, 3.8 - r / 2, 1.3, r, r, i == 4 and ZLC or ZLO) end b:m(10.6, 0, 1.6, .5, 4.6, 4.6, INK)
	b:m(-1, 0, -3.4, 7, .6, 6.4, PAL.s1czer) b:m(-1, -.4, -2, 1.6, .5, 4, ZLO) b:m(-1, -.4, -.8, 4, .5, 1.4, ZLO) for i = 0, 2 do b:m(-3.8 + i * 2.8, 0, -4.6, 1.4, .6, 1.4, PAL.s1czer) end
	iskry(o, f, 8) return R.duszek(o, { prog = .5 })
end
Z.sre1 = {
	MOWA = {
		kot = "s1herold", n = "HERALD HUBERT",
		nowe = "HEAR YE! HEAR... oh no.\nMy ROYAL TRUMPET is gone!\nNo trumpet, no tournament!", ma = "I've been shouting TOOT\nall morning. The crowd\nis not amused. Find it!", gotowe = "TOOT TOOOOT! Magnificent.\nPsst: if you dodge well,\nthe crowd throws flowers.", koniec = "Toot.\nSorry. Can't stop.\nToot.",
		ile = function() return st().s1p3trab and 1 or 0 end, trzeba = 1, zl = 4900, exp = 4400,
		rzecz = { k = "s1p3trab", tab = "ROYAL TRUMPET", n = "TRUMPET FOUND", m = trabka }, nag = "zbrojas", jak = 4,
	},
	RADAK = "Hubert's trumpet lies on one of the side greens.",
	KOT = { "s1herold", function(fut) return {
		fut = fut("czarny"), stroj = { t = PAL.s1nieb, n = PAL.s1bial, b = PAL.s1czer, szal = ZLO },
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 1.7, -2.95, -.6, 3.4, .5, 7, q > 0 and PAL.s1czer or PAL.s1nieb) b:m(q * 1.7, -3.2, 3, 1.6, .4, 2, ZLO) b:m(q * 1.7, -3.2, .2, 1.6, .4, 1.6, q > 0 and PAL.s1nieb or PAL.s1czer) end b:m(0, -3.1, -1.2, 7, .6, .9, ZLO) end,
		glowa = function(h) h:m(0, .4, 9.8, 12.8, 11.6, 1.4, PAL.s1czerc) h:m(0, .8, 11, 11, 10, 2.4, PAL.s1czer) h:m(0, .4, 10.8, 11.6, 10.6, .8, ZLO) h:m(-1.4, 1.6, 13.2, 7, 7.6, 1.2, PAL.s1czerc) for i = 0, 3 do h:at(.42, .1 + i * .02, 1.2 + i * .1, 0, 1, -30 - i * 12, 30):m(0, 0, 0, 1.6 - i * .2, 1, 4.6, i % 2 == 0 and PAP or PAL.s1niebj) end end,
	} end },
}
return Z
