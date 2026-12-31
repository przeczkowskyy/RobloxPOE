--!native
--!optimize 2
-- RAVENGATE TOWN: koty z zadaniami i to, czego szukają (trzy poziomy krainy)
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local sin, cos, pi, abs = math.sin, math.cos, math.pi, math.abs
local INK, PAP, ZLO, ZLC = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc
local Z = {}
local function st() return require(script.Parent.Kampania).st end
local function iskry(o, f, z, k) for i = 0, 2 do local e = f * pi / 2 + i * 2.1 o:m(cos(e) * 6.6, sin(e) * 6.6, z + sin(e * 2) * 3, 1, 1, 2, i == 0 and PAP or k or PAL.blyskj) end end

-- ---------- poziom 1: PIPETTE i śmiech w butelce ----------
local function smiech(f)
	local o = R.model(30, 1.5) H.kr(o, 0, 0, 0, 9, .8, PAL.s3bel) H.kr(o, 0, 0, .7, 7.6, .5, PAL.s3belj)
	local b = o:at(0, 0, .14 + f % 2 * .05, 0, 1, 0, f % 2 * 8 - 4) H.kr(b, 0, 0, 0, 6, 1.2, PAL.s3zol) H.kr(b, 0, 0, 1.1, 8, 4.6, PAL.s3zol) H.kr(b, 0, 0, 5.6, 6.4, 1.2, PAL.s3staj) H.kr(b, 0, 0, 6.7, 3, 2.6, PAL.s3staj) H.kr(b, 0, 0, 9.2, 3.8, .8, PAL.s3len) H.kr(b, 0, 0, 9.9, 2.4, 1.4, PAL.s3des)
	for q = -1, 1, 2 do b:m(q * 1.6, -4.1, 3.6, 1.4, .4, .6, INK) b:m(q * 2, -4.1, 3.1, .6, .4, .6, INK) b:m(q * 1.2, -4.1, 3.1, .6, .4, .6, INK) end b:m(0, -4.1, 1.6, 4, .4, 1.2, INK) b:m(0, -4.3, 1.5, 2.4, .4, .6, PAL.s3cze) b:m(-2.6, -3.2, 4.8, 1, .5, 1, PAP)
	iskry(o, f, 8, PAL.s3zol) return R.duszek(o, { prog = .5 })
end
Z.sre3p1 = {
	MOWA = {
		kot = "s3pip", n = "PIPETTE",
		nowe = "I bottled a LAUGH!\nA real one! Then it\ngiggled and rolled away.", ma = "Listen for giggling.\nAnd don't open it,\nwe'd laugh till Tuesday.", gotowe = "Tee-hee! It's the one!\nThe professor will be\nso proud. Or jealous.", koniec = "Next week I'm bottling\na yawn. I already feel\nvery... very... aaah.",
		ile = function() return st().s3p1smi and 1 or 0 end, trzeba = 1, zl = 5300, exp = 4800,
		rzecz = { k = "s3p1smi", tab = "BOTTLED LAUGH", n = "LAUGH FOUND", m = smiech }, nag = "piers", jak = 4,
	},
	RADAK = "The bottled laugh rolled into one of the side workshops.",
	KOT = { "s3pip", function(fut) return {
		fut = fut("bialy"), stroj = { t = PAL.s3tynkj, n = PAL.s3dach, b = PAL.s3bel, szal = PAL.s3dact },
		tulow = function(b) b:m(0, -.2, -1.4, 7.6, 6.2, 3, PAL.s3tynkj) for i, q in { { -2, 1, PAL.s3cze }, { 0, .4, PAL.s3nie }, { 2, 1.2, PAL.s3zii } } do b:m(q[1], -3.2, q[2], 1.1, .6, 1.8, q[3]) b:m(q[1], -3.2, q[2] + 1.8, .7, .6, .7, PAL.s3staj) end b:m(0, -3.05, .2, 6.8, .5, .8, PAL.s3bel) b:m(1.6, -3.1, 4, 1.2, .4, .9, PAL.s3fio) end,
		glowa = function(h) h:m(0, -.2, 9, 12, 11.4, .8, PAL.s3bel) for q = -1, 1, 2 do H.tar(h, q * 2.6, -5.8, 8.2, 4, 1, PAL.s3mied) H.tar(h, q * 2.6, -6.2, 8.2, 2.8, .6, PAL.s3alaj) h:m(q * 2.6 - .6, -6.6, 8.6, .8, .3, .8, PAP) end for i = -1, 1 do h:at(i * .26, .1, .96, 0, 1, -8, i * 22):m(0, 0, 0, 1.5, 1.4, 3.4 - abs(i), PAL.s3zii) end h:m(3.6, -5.8, 2, 1.8, .4, 1.2, PAL.s3fio) end,
	} end },
}

-- ---------- poziom 2: NURSE MITTENS i termofor ----------
local function termofor(f)
	local o = R.model(30, 1.5) H.kr(o, 0, 0, 0, 10, 1.4, PAL.s3tynkz) H.kr(o, 0, 0, 1.2, 9, .6, PAL.s3tynkj)
	local b = o:at(0, 0, .2 + f % 2 * .04, 0, 1, -8) b:m(0, 0, 0, 8.4, 2.6, 8, PAL.s3cze) b:m(0, 0, -.6, 7, 2.6, 1, PAL.s3cze) b:m(0, 0, 8, 6.6, 2.4, 1, PAL.s3cze) b:m(0, 0, 8.8, 2.8, 2, 1.6, PAL.s3dacr) H.kr(b, 0, 0, 10.2, 2.6, 1.6, PAL.s3staj)
	for i = 0, 3 do b:m(0, -1.4, 1 + i * 1.8, 7, .4, .5, PAL.s3dacr) end b:m(0, -1.7, 3, 2, .4, 4.4, PAP) b:m(0, -1.7, 4.2, 4.4, .4, 2, PAP) for i = 0, 2 do local e = (f + i * 1.3) % 4 o:m(sin(e * 1.6 + i) * 2, 0, 14 + e * 1.4, 1.5, 1.5, 1.4, PAL.s3len) end
	iskry(o, f, 9) return R.duszek(o, { prog = .5 })
end
Z.sre3p2 = {
	MOWA = {
		kot = "s3sio", n = "NURSE MITTENS",
		nowe = "The whole street has\nthe SNIFFLES! And my\nHOT WATER BOTTLE is gone!", ma = "Warm paws, warm nose,\nno sniffles. It must be\nin a side yard.", gotowe = "Ahh, still warm! Now\neveryone to bed. You too?\nAll right, you go save us.", koniec = "Blanket. Soup. Nap.\nThe doctor hates it,\nbut it works every time.",
		ile = function() return st().s3p2ter and 1 or 0 end, trzeba = 1, zl = 5400, exp = 4900,
		rzecz = { k = "s3p2ter", tab = "HOT WATER BOTTLE", n = "BOTTLE FOUND", m = termofor }, nag = "zbrojas", jak = 4,
	},
	RADAK = "The hot water bottle steams in one of the side yards.",
	KOT = { "s3sio", function(fut) return {
		fut = fut("popiel"), stroj = { t = PAL.s3tynkn, n = PAL.s3niem, b = PAL.s3bel, szal = PAL.s3cze },
		tulow = function(b) b:m(0, -2.95, -1.2, 5.6, .5, 6.6, PAL.s3tynkj) b:m(0, -.2, -1.4, 7.6, 6.2, 1.4, PAL.s3tynkj) b:m(0, -3.25, 2.4, 1, .4, 3, PAL.s3cze) b:m(0, -3.25, 3.4, 2.8, .4, 1, PAL.s3cze) for q = -1, 1, 2 do b:m(q * 3.6, -1.4, 1.2, 1.8, 2.6, 2, PAL.s3cze) end b:m(-1.8, -3.1, -.6, 1.4, .4, 1.4, PAL.s3tynkc) end,
		glowa = function(h) h:m(0, .6, 9.4, 12, 9.6, 1, PAL.s3tynkj) h:m(0, -2, 10, 9.4, 4.6, 3, PAL.s3tynkj) h:m(0, -4.4, 10.8, 1, .5, 2.2, PAL.s3cze) h:m(0, -4.4, 11.4, 2.6, .5, 1, PAL.s3cze) for q = -1, 1, 2 do h:m(q * 6.2, 1, 3, 1, 8, 6.6, PAL.s3tynkj) end h:m(3, -5.9, 2, 2.2, .4, 1.2, PAL.s3tynkr) end,
	} end },
}

-- ---------- poziom 3: MAYOR PURRVIS i klucz do miasta ----------
local function klucz(f)
	local o = R.model(30, 1.5) H.kr(o, 0, 0, 0, 12, 1.4, PAL.s3dacr) H.kr(o, 0, 0, 1.2, 10.6, .7, PAL.s3dacrj) for i = 0, 3 do local a = i * pi / 2 + .78 H.kr(o, cos(a) * 5.4, sin(a) * 5.4, 0, 2.2, 1.8, ZLO) end
	local b = o:at(0, 0, .34 + f % 2 * .05, 0, 1, 0, 0) b:m(0, 0, 0, 1.8, 1.6, 10, ZLO) b:m(-.4, -.7, 0, .6, .5, 10, PAL.blyskj) b:m(2, 0, .4, 3, 1.4, 1.4, ZLO) b:m(3.2, 0, 1.2, 1, 1.4, 1.2, ZLO) b:m(1.8, 0, 3, 2.4, 1.4, 1.2, ZLO) b:m(0, 0, 9.4, 3.4, 2, .9, ZLC) for q = -1, 1, 2 do b:m(q * 2.6, 0, 11, 1.7, 1.6, 4, ZLO) end b:m(0, 0, 10.2, 5, 1.6, 1.4, ZLO) b:m(0, 0, 14.4, 5, 1.6, 1.4, ZLO) b:m(0, 0, 15.6, 2, 1.6, 1.2, ZLO) b:m(0, -.6, 12, 1.8, 1, 1.8, PAL.s3cze) b:at(.2, .1, 1, 0, 1, 0, -30):m(0, 0, -5, 1.4, .5, 5.6, PAL.s3nie)
	iskry(o, f, 10) return R.duszek(o, { prog = .5 })
end
Z.sre3 = {
	MOWA = {
		kot = "s3bur", n = "MAYOR PURRVIS",
		nowe = "Welcome to my town!\nI'd open it for you, but\nI lost the KEY TO THE CITY.", ma = "It's big. It's golden.\nIt's very embarrassing.\nPlease be discreet!", gotowe = "Splendid! I declare today\na holiday! Wait, that's\nthe wrong speech. Thanks!", koniec = "Vote Purrvis!\nI promise more fish\nand fewer axes.",
		ile = function() return st().s3p3klu and 1 or 0 end, trzeba = 1, zl = 5500, exp = 5000,
		rzecz = { k = "s3p3klu", tab = "KEY TO THE CITY", n = "KEY FOUND", m = klucz }, nag = "butys", jak = 4,
	},
	RADAK = "The key to the city shines on a red cushion in one of the side squares.",
	KOT = { "s3bur", function(fut) return {
		fut = fut("czarny"), stroj = { t = PAL.s3dacr, n = PAL.s3bel, b = PAL.s3czr, szal = PAL.s3tynkj },
		tulow = function(b) b:m(0, -2.95, -.4, 1.8, .5, 5.8, PAL.s3tynkj) for q = -1, 1, 2 do b:m(q * 2.4, -2.95, -1, 1.2, .5, 6.4, PAL.s3tynkj) b:m(q * 1.3, -3.1, 1, .5, .4, 3.4, ZLO) end b:m(0, -.2, -1.6, 8.2, 6.6, 1.8, PAL.s3dacr) b:m(0, -.2, -1.8, 8.6, 7, .9, PAL.s3tynkj) for i = -2, 2 do b:m(i * 1.3, -3.5, 4 - (2 - abs(i)) * .7, 1, .5, 1, ZLO) end H.tar(b, 0, -3.8, 1.8, 2.4, .5, ZLO) end,
		glowa = function(h) h:m(0, 1, 9.6, 13.4, 11.4, .9, PAL.s3czr) H.kr(h, 0, .8, 10.4, 8.6, 5, PAL.s3czr) H.kr(h, 0, .8, 10.6, 9, 1.4, PAL.s3dacr) h:m(0, -3.8, 10.4, 1.8, .5, 1.8, ZLO) for q = -1, 1, 2 do h:at(q * .2, -.6, .14, 0, 1, 0, q * 66):m(0, 0, 0, 1.1, .8, 3.2, PAL.s3len) end end,
	} end },
}
return Z
