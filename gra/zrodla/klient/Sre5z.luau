--!native
--!optimize 2
-- Średniowiecze 5: trzy krótkie zadania kotków z zamku. Kucharzowi uciekła trzepaczka, ogrodnikowi utknęły nożyce, a doradca szuka kulek, które król zgubił naprawdę.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre5n)
local Mz = require(script.Parent.Sre5m)
local PAP, INK = PAL.papier, PAL.tusz
local ZL, ZJ, DY, DC, SJ, ST = PAL.s5zlo, PAL.s5zloj, PAL.s5dyw, PAL.s5dywc, PAL.s5zelj, PAL.s5zel
local function ma(pole) return function() return require(script.Parent.Kampania).st[pole] and 1 or 0 end end
local function unosi(f) return ({ 0, .5, 1, .5 })[f % 4 + 1] end

-- królewska trzepaczka, jeszcze w kremie
local function trzepaczka(f)
	local o, z = R.model(40, 1.6), unosi(f) H.kr(o, 0, 0, 0, 8, 1.4, PAL.s5roz) H.kr(o, .6, -.4, 1.2, 5, 1, PAP)
	local b = o:at(0, 0, (z + 1) * .1, 0, 1, 0, 14) for i = 0, 2 do local r = b:at(0, 0, 0, i * 60) for q = -1, 1, 2 do r:m(q * 2, 0, 1.6, .5, .5, 4, SJ) r:m(q * 1.4, 0, .8, 1.2, .5, .5, SJ) r:m(q * 1.4, 0, 5.4, 1.2, .5, .5, SJ) end end
	H.kr(b, 0, 0, 5.8, 1.8, 1, ZL) b:m(0, 0, 6.6, 1.3, 1.3, 5, PAL.s5dre) H.kr(b, 0, 0, 11.4, 2, .9, ZL) b:m(.6, -.6, 1, 1.4, 1.2, 1.6, PAL.s5roz)
	return R.duszek(o, { prog = .5 })
end
-- nożyce ogrodnika wbite w kawałek żywopłotu
local function nozyce(f)
	local o, z = R.model(40, 1.6), unosi(f) o:m(0, 0, 0, 7, 5.6, 3.4, PAL.s5tra) o:m(0, 0, 3.4, 6.2, 5, .6, PAL.s5traj) o:m(2, -2.9, 1, 1.4, .4, 1.4, PAL.s5roz) o:m(-2, -2.9, 1.8, 1.2, .4, 1.2, PAL.s5trac)
	for q = -1, 1, 2 do local b = o:at(0, 0, (z + 3) * .1, 0, 1, 0, q * 16) b:m(0, 0, 0, 1.2, .8, 5.6, SJ) b:m(0, 0, 5.4, 1.5, 1.4, 4.4, DY) b:m(0, 0, 9.4, 1.8, 1.7, .9, DC) end o:m(0, -.7, z + 7, 1.2, .8, 1.2, ZL)
	return R.duszek(o, { prog = .5 })
end
-- woreczek ze szklanymi kulkami
local function kulki(f)
	local o, z = R.model(40, 1.6), unosi(f) local b = o:at(0, 0, z * .1) H.kr(b, 0, 0, 0, 7, 4.4, PAL.s5fio) H.kr(b, 0, 0, 4.2, 5, 1.2, PAL.s5fioc) H.kr(b, 0, 0, 5.2, 3.8, .7, ZL) H.kr(b, 0, 0, 5.8, 5, 1.2, PAL.s5fioj) b:m(0, -3.6, 1.4, 1.8, .5, 1.6, ZJ)
	for i, k in { PAL.s5noc, DY, ZJ, PAL.s5ziej, PAL.s5roz } do local a = i * 1.25 + .3 H.kula(o, math.cos(a) * 5.6, math.sin(a) * 4.8, 0, 2.2, k, PAP) end
	return R.duszek(o, { prog = .5 })
end

return {
	sre5p1 = {
		RADAK = "Something keeps whisking in one of the side rooms.",
		MOWA = {
			kot = "s5kucharz", n = "CHEF SOUFFLE",
			nowe = "Birthday cake number\nforty, and my whisk\nran away. On foot!", ma = "Follow the cream drops.\nIt never cleans up\nafter itself.", gotowe = "My whisk! Bad whisk.\nThe king has a birthday\nevery single week.", koniec = "Taste this, please.\nIf the spoon bites,\nit is a mimic.",
			ile = ma("s5trzep"), trzeba = 1, zl = 4700, exp = 4000, rzecz = { k = "s5trzep", tab = "ROYAL WHISK", n = "WHISK FOUND", m = trzepaczka }, nag = "pierr", jak = 4,
		},
		KOT = { "s5kucharz", function(fut)
			return { fut = fut("bialy"), stroj = { t = PAP, n = PAL.s5kap, b = INK, szal = DY },
				-- fartuch w plamach z kremu, łyżka za pasem
				tulow = function(b) b:m(0, -3.2, -.8, 6.6, .7, 7, PAL.s5swi) for i = 0, 2 do b:m(-1.8 + i * 1.7, -3.6, 1 + i % 2 * 2.4, 1.2, .3, 1, i == 1 and PAL.s5chl or PAL.s5roz) end for i = 0, 2 do for q = -1, 1, 2 do b:m(q * 1.2, -3.3, 5.6 - i * .1, .1, .1, .1, INK) end end b:m(4, -2.4, .2, .9, .9, 5, PAL.s5dre) b:m(4, -2.4, 5, 2, 1.2, 2, PAL.s5drej) end,
				-- czapa jak suflet, wąsy z kremu
				glowa = function(h) H.kr(h, 0, .4, 9.6, 10.4, 2.4, PAL.s5kap) H.kr(h, 0, .4, 11.8, 13.4, 3, PAP) H.kr(h, .8, .6, 14.6, 10.4, 2, PAP) h:m(-2.6, -4.6, 13, 1.4, .8, 1.6, PAL.s5kap) h:m(2.8, -4.4, 12.6, 1.2, .8, 1.6, PAL.s5kap) for q = -1, 1, 2 do h:m(q * 2, -6.4, 2.2, 3, .7, 1, PAL.s5roz) h:m(q * 3.6, -6.4, 2.8, 1, .7, 1, PAL.s5roz) end end }
		end },
	},
	sre5p2 = {
		RADAK = "Shears are stuck in a hedge on a side yard.",
		MOWA = {
			kot = "s5ogrodnik", n = "OLD SNIPPER",
			nowe = "I trimmed a hedge\ninto a cat. It meowed\nand kept my shears!", ma = "They stick out of\na hedge somewhere.\nThe hedge is upset.", gotowe = "My good shears!\nNow it will be a dog.\nLet it think about that.", koniec = "Forty years of this.\nThe roses still\ndo not say hello.",
			ile = ma("s5nozyce"), trzeba = 1, zl = 4900, exp = 4150, rzecz = { k = "s5nozyce", tab = "GARDEN SHEARS", n = "SHEARS FOUND", m = nozyce }, nag = "luk", jak = 4,
		},
		KOT = { "s5ogrodnik", function(fut)
			return { fut = fut("bury"), stroj = { t = PAL.s5zie, n = PAL.s5ziec, b = PAL.s5drec, szal = PAL.s5chl },
				-- ogrodniczki, w kieszeni marchewka-róża, rękawice w ziemi
				tulow = function(b) b:m(0, -3.2, -.8, 5.4, .7, 5.4, PAL.s5dre) for q = -1, 1, 2 do b:m(q * 1.9, -3.3, 4, 1, .8, 3.4, PAL.s5dre) b:m(q * 1.9, -3.7, 4, .9, .4, .9, ZL) end b:m(0, -3.7, .6, 3, .5, 2.4, PAL.s5drec) b:m(.4, -3.8, 2.6, .6, .5, 2.2, PAL.s5trac) b:m(.4, -3.9, 4.4, 1.6, 1, 1.5, DY) end,
				-- słomkowy kapelusz z ptasim gniazdem
				glowa = function(h) H.kr(h, 0, .4, 9.4, 17, 1, PAL.s5chl) H.kr(h, 0, .4, 10.2, 9.6, 3, PAL.s5chl) H.kr(h, 0, .4, 10.2, 10, 1, DY) H.kr(h, 1.4, .6, 13, 5.4, 1.3, PAL.s5chlc) H.kula(h, 1.4, .4, 13.8, 2.8, PAL.s5noc, PAP) h:m(1.4, -1.3, 15, 1, .9, .6, ZL) for q = -1, 1, 2 do h:m(q * 3.6, -5.9, 7.2, 3, .6, 1.1, PAP) end end }
		end },
	},
	sre5 = {
		RADAK = "Little glass things rattle in one of the side chambers.",
		MOWA = {
			kot = "s5doradca", n = "ADVISOR HUSH",
			nowe = "Shh. The king has\nlost his marbles.\nA whole bag of them!", ma = "They rolled off\nsomewhere. Do not\nstep on them. I did.", gotowe = "All of them! Good.\nHe will still be mad,\nbut he will be busy.", koniec = "I advised him once.\nI now live behind\nthis curtain.",
			ile = ma("s5kulki"), trzeba = 1, zl = 5400, exp = 4500, rzecz = { k = "s5kulki", tab = "KING'S MARBLES", n = "MARBLES FOUND", m = kulki }, nag = "helms", jak = 5,
		},
		KOT = { "s5doradca", function(fut)
			return { fut = fut("czarny"), stroj = { t = PAL.s5fioc, n = PAL.s5fioc, b = INK, szal = ZL },
				-- długa szata, łańcuch z medalem i zwój pod pachą
				tulow = function(b) b:m(0, -.2, -3, 9.4, 7.6, 3.4, PAL.s5fio) b:m(0, -4, -3, 2, .5, 9, PAL.s5fioj) for i = -2, 2 do b:m(i * 1.3, -3.9, 4.6 - (2 - math.abs(i)) * .9, 1, .6, 1, ZL) end H.tar(b, 0, -4.2, 2, 2.6, .6, ZJ) b:m(5.2, -1, 1, 2, 7, 2, PAL.s5swi) b:m(5.2, -1, .9, 2.2, 1.2, 2.3, DY) end,
				-- miękki kapelusz, monokl i siwa bródka
				glowa = function(h) H.kr(h, 0, .4, 9.6, 14.4, 1.6, PAL.s5fio) H.kr(h, 1, .6, 11, 11, 1.8, PAL.s5fioc) h:m(4.8, .4, 9.4, 1, 1, 4.4, PAL.s5fioc) h:m(4.8, .4, 8, 2, 2, 1.8, ZL) H.tar(h, 2.8, -6, 5.2, 4, .5, ZL) H.tar(h, 2.8, -6.2, 5.2, 2.6, .4, PAL.s5noc) h:m(2.8, -6.4, 4.4, 1, .3, 1.8, INK) h:m(4.5, -6, 1.4, .4, .4, 3.2, ZL) h:m(0, -5.8, -.8, 2.4, 1, 2.6, PAP) end }
		end },
	},
}
