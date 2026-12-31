--!native
--!optimize 2
-- BLACKBRIAR ABBEY: koty z zadaniami i to, czego szukają (trzy poziomy krainy)
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local sin, cos, pi, abs = math.sin, math.cos, math.pi, math.abs
local INK, PAP, ZLO, ZLC = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc
local Z = {}
local function st() return require(script.Parent.Kampania).st end
local function iskry(o, f, z, k) for i = 0, 2 do local e = f * pi / 2 + i * 2.1 o:m(cos(e) * 6.6, sin(e) * 6.6, z + sin(e * 2) * 3, 1, 1, 2, i == 0 and PAP or k or PAL.blyskj) end end

-- ---------- poziom 1: NIB i złote pióro ----------
local function pioro(f)
	local o = R.model(30, 1.45) H.kr(o, 0, 0, 0, 9, .8, PAL.s2atr) o:m(-3, -3, .6, 1.6, .8, .3, PAL.s2atrj)
	local b = o:at(0, 0, .06 + f % 2 * .04, 0, 1, 4, 24) b:m(0, 0, 0, .7, .7, 2, PAL.s2atrj) b:m(0, 0, 1.8, 1.3, 1.3, 3, ZLC) for i = 0, 8 do local s = ({ 2.4, 4, 5.4, 6.2, 6.4, 6, 5, 3.6, 2 })[i + 1] b:m(.4 + i * i * .04, 0, 4.4 + i * 1.5, s, 1, 1.55, i % 3 == 1 and PAL.s2szzl or ZLO) b:m(i * i * .04 - .2, -.4, 4.4 + i * 1.5, .7, .6, 1.55, PAP) end
	iskry(o, f, 9) return R.duszek(o, { prog = .5 })
end
Z.sre2p1 = {
	MOWA = {
		kot = "s2nib", n = "NIB",
		nowe = "Psst! Quiet, please.\nI lost the master's\nGOLDEN QUILL. He'll faint!", ma = "It must be in a nook.\nCheck the side rooms.\nAnd don't smudge it!", gotowe = "You found it! Now I can\nfinish chapter one.\nOnly nine hundred to go.", koniec = "Page one: The Cat.\nPage two: ...\nOuch, my paw hurts.",
		ile = function() return st().s2p1pior and 1 or 0 end, trzeba = 1, zl = 5000, exp = 4500,
		rzecz = { k = "s2p1pior", tab = "GOLDEN QUILL", n = "QUILL FOUND", m = pioro }, nag = "reces", jak = 4,
	},
	RADAK = "The golden quill stands in an ink stain in one of the side rooms.",
	KOT = { "s2nib", function(fut) return {
		fut = fut("bialy"), stroj = { t = PAL.s2hab, n = PAL.s2habc, b = PAL.s2habc, szal = PAL.s2perg },
		tulow = function(b) b:m(0, -.2, -1.4, 7.4, 6, 3, PAL.s2hab) b:m(0, -2.95, 1.2, 6.8, .5, .9, PAL.s2perg) b:m(1.4, -3.2, -1.4, .8, .5, 2.8, PAL.s2pergc) for i, q in { { -1.6, 3.4 }, { 1.2, 2.6 }, { .4, 5 } } do b:m(q[1], -3, q[2], 1.4, .4, 1.2, PAL.s2atr) end b:m(-2.6, 3.2, 1, 3, 2, 4, PAL.s2dyw) b:m(-2.6, 4, 1.4, 2.4, .8, 3.2, PAL.s2perg) end,
		glowa = function(h) h:m(0, 1, 9.6, 11, 10, 1, PAL.s2habc) H.kr(h, 0, .6, 10.2, 9, 1.6, PAL.s2dyw) H.kr(h, 0, .6, 11.6, 3, .9, PAL.s2dywj) for q = -1, 1, 2 do h:m(q * 2.6, -6.1, 3.4, 3.6, .4, .6, ZLC) h:m(q * 2.6, -6.1, 6.2, 3.6, .4, .6, ZLC) for p = -1, 1, 2 do h:m(q * 2.6 + p * 1.6, -6.1, 3.4, .6, .4, 3.4, ZLC) end end h:m(0, -6.1, 5, 1.6, .4, .6, ZLC) h:at(.62, .1, .9, 0, 1, -20, 20):m(0, 0, 0, 1, .8, 5, PAP) h:m(-3.4, -5.8, 1.8, 2, .4, 1.4, PAL.s2atr) end,
	} end },
}

-- ---------- poziom 2: DIGBY i łopata ----------
local function lopata(f)
	local o = R.model(30, 1.5) for i, q in { { 0, 0, 12 }, { 1, 1, 9 }, { -1, .6, 6 } } do H.kr(o, q[1], q[2], (i - 1) * 1.1, q[3], 1.2, i % 2 == 0 and PAL.s2habj or PAL.s2hab) end
	local b = o:at(0, 0, .14, 0, 1, f % 2 * 3 - 1.5, 12) b:m(0, 0, 0, 5.6, 1, 4, PAL.s2murj) b:m(0, 0, 3.8, 4.6, 1.2, 1.2, PAL.s2mur) b:m(0, 0, 4.8, 1.8, 1.8, 1.4, PAL.s2zelj) for i = 0, 4 do b:m(0, 0, 6 + i * 2, 1.4, 1.4, 2.05, i % 2 == 0 and PAL.s2deskaj or PAL.s2deska) end b:m(0, 0, 16, 5, 1.6, 1.4, PAL.s2deskac) for q = -1, 1, 2 do b:m(q * 2.2, 0, 16, 1, 1.8, 3, PAL.s2deska) end b:m(0, 0, 18.6, 5.4, 1.6, 1.2, PAL.s2deskac)
	b:m(0, -.9, 8, 2.2, .6, 2.2, PAL.s2szcz) iskry(o, f, 9) return R.duszek(o, { prog = .5 })
end
Z.sre2p2 = {
	MOWA = {
		kot = "s2kop", n = "DIGBY",
		nowe = "I dug such a fine hole\nthat I fell in it.\nMy SHOVEL stayed outside.", ma = "I climbed out. It took\ntwo days. Now I can't\nfind the shovel!", gotowe = "There she is! My holes\nmissed her so much.\nTake this for your trouble.", koniec = "Can you dig it?\nI can.\nI have a shovel.",
		ile = function() return st().s2p2lop and 1 or 0 end, trzeba = 1, zl = 5100, exp = 4600,
		rzecz = { k = "s2p2lop", tab = "TRUSTY SHOVEL", n = "SHOVEL FOUND", m = lopata }, nag = "spodnies", jak = 4,
	},
	RADAK = "Digby's shovel stands in a heap of dirt on one of the side yards.",
	KOT = { "s2kop", function(fut) return {
		fut = fut("popiel"), stroj = { t = PAL.s2trawaj, n = PAL.s2habc, b = PAL.s2habc, szal = PAL.s2dyw },
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 1.8, -2.95, 2, 1.1, .5, 4, PAL.s2deska) b:m(q * 1.8, -3.2, 4.4, 1.2, .5, 1.2, PAL.s2braz) end b:m(0, -2.95, -.6, 6.6, .5, 3, PAL.s2deska) b:m(0, -3.2, 0, 3, .4, 1.6, PAL.s2deskac) b:m(2, -3.1, -.6, 1.4, .4, 1.2, PAL.s2hab) b:m(-3, 0, -1, 1.6, 5, 1.6, PAL.s2hab) end,
		glowa = function(h) H.kr(h, 0, .6, 9.6, 16, 1, PAL.s2habc) h:m(0, .6, 10.4, 10.6, 9.8, 2.4, PAL.s2hab) h:m(0, .6, 10.8, 11, 10.2, 1, PAL.s2braz) h:m(.8, 1, 12.6, 8, 7.6, 1.2, PAL.s2habj) h:m(2.6, -5, 11, 1.4, 1, 2.6, PAL.s2wosk) h:m(2.6, -5.2, 13.4, .8, .8, 1.2, PAL.s2plom) h:m(-4, -5.8, 2.4, 1.8, .4, 1, PAL.s2hab) end,
	} end },
}

-- ---------- poziom 3: SHUSH i wielki ser ----------
local function ser(f)
	local o = R.model(25, 1.5) H.kr(o, 0, 0, 0, 15, 1.2, PAL.s2dyw) H.kr(o, 0, 0, 1, 13.6, .8, PAL.s2dywj) local b = o:at(0, 0, .18 + f % 2 * .04)
	H.kr(b, 0, 0, 0, 11, 1, ZLC) H.kr(b, 0, 0, 1, 11.6, 4, PAL.s2szzl) H.kr(b, 0, 0, 5, 11, .9, PAL.s2wosk) for i, q in { { -3, -5.2, 2 }, { 1.6, -5.6, 3 }, { 4.6, -3, 1.6 }, { -.6, -5.8, 1.4 } } do b:m(q[1], q[2], q[3], 1.8, .6, 1.5, PAL.s2brazc) end for i, q in { { -2, 1 }, { 2, -2 }, { 1, 3 } } do H.kr(b, q[1], q[2], 5.7, 2, .3, PAL.s2brazc) end
	b:m(3.6, -3.6, 1.2, 4.4, 4.4, 4.9, PAL.s2wosk) b:m(4.6, -4.6, 1, 3.4, 3.4, 5.2, PAL.s2dyw) -- wycięty kawałek
	b:m(-1, 0, 5.8, .8, .8, 5, PAL.s2deska) b:m(1, 0, 8, 3.4, .5, 2.4, PAL.s2szcz) iskry(o, f, 8) return R.duszek(o, { prog = .5 })
end
Z.sre2 = {
	MOWA = {
		kot = "s2cichy", n = "SHUSH",
		nowe = "I promised to be quiet!\nBut listen, LISTEN:\nsomeone moved our CHEESE!", ma = "The GRAND CHEESE!\nForty years old! Oh dear,\nI'm talking again.", gotowe = "It still glows! It still\nsmells! Thank you, kitty.\nNow I shall be silent.", koniec = "...\n...\nOkay, it was delicious.",
		ile = function() return st().s2p3ser and 1 or 0 end, trzeba = 1, zl = 5200, exp = 4700,
		rzecz = { k = "s2p3ser", tab = "GRAND CHEESE", n = "CHEESE FOUND", m = ser }, nag = "amus", jak = 4,
	},
	RADAK = "The grand cheese lies in one of the side courts. Follow your nose.",
	KOT = { "s2cichy", function(fut) return {
		fut = fut("bury"), stroj = { t = PAL.s2habc, n = PAL.s2habc, b = PAL.s2deska, szal = PAL.s2habj },
		tulow = function(b) b:m(0, -.2, -1.4, 8, 6.6, 3.4, PAL.s2habc) b:m(0, -.2, 1.4, 7.6, 6.4, 1, PAL.s2perg) b:m(-1.6, -3.4, -1.4, .8, .5, 3, PAL.s2pergc) b:m(0, -3.1, 3, 2.4, .5, 2.4, PAL.s2braz) b:m(0, -3.4, 3.5, 1.2, .4, 1.4, PAL.s2szzl) end,
		glowa = function(h) h:m(0, 1.6, 9, 13, 10, 1.6, PAL.s2habc) h:m(0, 2.4, 10.4, 11, 9, 2, PAL.s2hab) h:m(0, 3.6, 12, 7.6, 7, 1.6, PAL.s2habj) for q = -1, 1, 2 do h:m(q * 6.3, 1.6, 2, 1.2, 9, 8, PAL.s2hab) end h:m(0, 6.6, 1, 12, 1.4, 10, PAL.s2habc) h:at(.05, -.62, .14, 0, 1, 0, 8):m(0, 0, 0, 1.4, 1, 3.6, PAL.s2hab) end,
	} end },
}
return Z
