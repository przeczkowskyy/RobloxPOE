--!native
--!optimize 2
-- Średniowiecze 4: trzy krótkie zadania kotków. Składacz balist zgubił instrukcję, rzeźbiarka ciemne okulary, a agent ubezpieczeniowy druk o smokach.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre4n)
local PAP, INK = PAL.papier, PAL.tusz
local function ma(pole) return function() return require(script.Parent.Kampania).st[pole] and 1 or 0 end end
local function unosi(f) return ({ 0, .5, 1, .5 })[f % 4 + 1] end

-- instrukcja składania balisty: otwarta książeczka z obrazkiem i mały kluczyk obok
local function instrukcja(f)
	local o, z = R.model(35, 1.55), unosi(f)
	for q = -1, 1, 2 do local b = o:at(q * .02, 0, (z + 2) * .1, 0, 1, 0, -q * 16) b:m(q * 3.4, 0, 0, 6.8, 8.6, .7, PAL.srgra) b:m(q * 3.3, 0, .6, 6.2, 8, .9, PAP) for i = 0, 2 do b:m(q * 3.3, 2.4 - i * 1.4, 1.4, 4.4 - i % 2, .6, .2, PAL.srzelj) end b:m(q * 3.3, -2.4, 1.4, 3.6, 1.8, .2, q > 0 and PAL.srher or PAL.srdrej) end
	local k = o:at(.62, -.66, (z + 1) * .1, 30) k:m(0, 0, 0, 1, 5.4, 1, PAL.srzelj) k:m(-1.4, 2.4, 0, 3, 1, 1, PAL.srzelj)
	for i = 0, 2 do o:m(-6 + i * 1.6, -5 - i % 2 * 1.4, 0, 1.3, 1.3, 1.1 + i * .3, i == 1 and PAL.s4zlo or PAL.srzel) end
	return R.duszek(o, { prog = .5 })
end
-- ciemne okulary na kawałku marmuru
local function okulary(f)
	local o, z = R.model(40, 1.6), unosi(f) o:m(0, 0, 0, 9, 6, 3, PAL.s4glac) o:m(0, 0, 3, 8, 5.2, .8, PAL.s4glaj) o:m(3.4, -2.8, 0, 2.6, 2, 1.6, PAL.s4gla)
	for q = -1, 1, 2 do H.tar(o, q * 2.5, -1.6, z + 7.4, 4.4, 1, INK) H.tar(o, q * 2.5, -2, z + 7.4, 3, .7, PAL.s4bazc) o:m(q * 2.5 - .8, -2.5, z + 7.6, .9, .3, 1, PAP) o:m(q * 4.7, 1, z + 7.6, .7, 5.6, .8, INK) end o:m(0, -1.6, z + 7.4, 1.6, .9, .8, INK)
	return R.duszek(o, { prog = .5 })
end
-- druk ubezpieczenia od ognia: przypalony na rogu, z czerwoną pieczęcią
local function druk(f)
	local o, z = R.model(45, 1.6), unosi(f) local b = o:at(0, 0, (z + 1) * .1, 0, 1, -12)
	b:m(0, 0, 0, 8.4, 1, 11, PAP) b:m(3.6, -.1, 9, 2, 1.1, 2.2, PAL.s4zwe) b:m(2.4, -.1, 10.2, 1.4, 1.1, 1, PAL.s4zwej) b:m(4, -.2, 8.4 + f % 2 * .4, .9, 1, 1, PAL.s4law) for i = 0, 3 do b:m(-.6, -.7, 7.8 - i * 1.5, 5.4 - i % 2 * 1.4, .4, .6, PAL.srzelc) end
	H.tar(b, 2.2, -.8, 1.9, 2.8, .7, PAL.srher) H.tar(b, 2.2, -1.2, 1.9, 1.4, .4, PAL.srherj) b:m(-2.4, -.7, 1.4, 2.6, .4, .5, INK)
	return R.duszek(o, { prog = .5 })
end

return {
	sre4p1 = {
		RADAK = "Loose bolts lie on one of the side glades.",
		MOWA = {
			kot = "s4pskrzat", n = "SPROCKET",
			nowe = "This ballista came flat,\nin forty-one pieces.\nI lost the instructions!", ma = "I dropped the manual\nrunning from a cow.\nThe cow was flying.", gotowe = "Step one: do not panic.\nI wish I had read that\nbefore step nine.", koniec = "It is done! Mostly.\nThese six bolts\nare surely spares.",
			ile = ma("s4p1ins"), trzeba = 1, zl = 4200, exp = 3600, rzecz = { k = "s4p1ins", tab = "BALLISTA MANUAL", n = "MANUAL FOUND", m = instrukcja }, nag = "helms", jak = 4,
		},
		KOT = { "s4pskrzat", function(fut)
			return { fut = fut("bury"), stroj = { t = PAL.srgra, n = PAL.srgrac, b = PAL.srdrec, szal = PAL.srher },
				-- fartuch z kieszenią pełną śrub, miarka przez ramię
				tulow = function(b) b:m(0, -3.2, -.6, 6, .7, 6.4, PAL.srdrej) b:m(0, -3.6, .2, 3.6, .7, 2.4, PAL.srdre) for i = -1, 1 do b:m(i * 1.1, -3.7, 2.4, .7, .7, 1.4, i == 0 and PAL.s4zlo or PAL.srzelj) end for q = -1, 1, 2 do b:m(q * 3.6, -3.3, 1, 1, .9, 6, PAL.s4zlo) end end,
				-- gogle na czole i ołówek za uchem
				glowa = function(h) h:m(0, .6, 9.4, 12.8, 11.4, 1.5, PAL.srdrec) for q = -1, 1, 2 do H.tar(h, q * 2.7, -5.4, 10.2, 4.6, 1.6, PAL.srzel) H.tar(h, q * 2.7, -6.3, 10.2, 3, .7, PAL.srnie4) h:m(q * 2.7 - .6, -6.8, 10.5, .9, .3, .9, PAP) end h:at(.7, -.1, .92, 0, 1, 74):m(0, 0, 0, 1, 1, 7, PAL.s4zlo) h:at(.7, -.1, .92, 0, 1, 74):m(0, 0, 7, .8, .8, 1.4, PAL.s4koz) end }
		end },
	},
	sre4p2 = {
		RADAK = "Something shiny and dark waits on a side glade.",
		MOWA = {
			kot = "s4pdluto", n = "MADAME CHISELLE",
			nowe = "Such lifelike statues!\nI never carved one.\nFind my dark glasses!", ma = "I peeked at him once.\nMy tail is still marble.\nIt is very elegant.", gotowe = "Ah! Now I can look\nat my rival's work.\nHmph. No soul.", koniec = "Stand still, darling.\nNo, not that still.\nBreathe!",
			ile = ma("s4p2oku"), trzeba = 1, zl = 4300, exp = 3700, rzecz = { k = "s4p2oku", tab = "DARK GLASSES", n = "GLASSES FOUND", m = okulary }, nag = "reces", jak = 4,
		},
		KOT = { "s4pdluto", function(fut)
			return { fut = fut("bialy"), stroj = { t = PAL.s4malc, n = PAL.s4malc, b = PAL.s4glac, szal = PAL.srher },
				tulow = function(b) b:m(0, -3.2, -.6, 6.4, .7, 6.8, PAL.srtyn) for i = 0, 3 do b:m(-2 + i * 1.4, -3.6, 1 + i % 2 * 2.2, .9, .3, .7, PAL.s4glac) end b:m(3.6, -2.6, 1, 1, 1, 5, PAL.srdrej) b:m(3.6, -2.6, 5.4, 2.6, 1.6, 1.8, PAL.srzel) end,
				-- wielki beret, korale i pył z marmuru na nosie
				glowa = function(h) H.kr(h, .8, .6, 9.6, 14.4, 2, PAL.s4mal) H.kr(h, 1.6, .8, 11.4, 10.6, 1.4, PAL.s4malj) h:m(1.6, .8, 12.7, 1, 1, 1.7, PAL.s4malc) h:m(0, -6.2, 3.4, 2, .4, .8, PAL.s4glaj) for q = -1, 1, 2 do h:m(q * 5.8, -1.6, 1.6, 1, 1.2, 2.4, PAL.s4zlo) end end }
		end },
	},
	sre4 = {
		RADAK = "A singed paper flutters on a side glade.",
		MOWA = {
			kot = "s4polisa", n = "AGENT PAWLICY",
			nowe = "Fire insurance, my friend?\nThe dragon burned my form.\nI had one more copy.", ma = "The last form flew away.\nIt was only\na little on fire.", gotowe = "Sign here, here and here.\nDragons are not covered.\nRead the tiny print.", koniec = "Your claim is denied.\nHave a lovely day\nand mind the lava.",
			ile = ma("s4druk"), trzeba = 1, zl = 4600, exp = 3900, rzecz = { k = "s4druk", tab = "FIRE INSURANCE FORM", n = "FORM FOUND", m = druk }, nag = "butys", jak = 4,
		},
		KOT = { "s4polisa", function(fut)
			return { fut = fut("popiel"), stroj = { t = PAL.s4sad, n = PAL.s4sad, b = PAL.srdrec, szal = PAL.srgra },
				-- garnitur, krawat z nadpalonym końcem i teczka
				tulow = function(b) b:m(0, -3.1, .4, 3.2, .6, 6, PAP) b:m(0, -3.5, .6, 1.2, .5, 5.6, PAL.srher) b:m(0, -3.6, 0, 1.4, .5, 1, PAL.s4zwe) b:m(5.6, -1, -3.4, 1.6, 6, 4.4, PAL.srdre) b:m(5.6, -1, 1, .8, 2, .9, PAL.srdrec) b:m(6.5, -1, -1.6, .4, 1.2, 1.2, PAL.s4zlo) end,
				-- melonik, z którego się dymi, i małe okulary
				glowa = function(h) h:m(0, .4, 9.8, 13.6, 12.6, 1, PAL.s4sad) H.kr(h, 0, .4, 10.8, 9.6, 3.8, PAL.s4sad) H.kr(h, 0, .4, 14.4, 7, 1, PAL.srzelc) H.kr(h, 0, .4, 10.8, 10, 1.1, PAL.srgra) h:m(3, 2, 15, 1.8, 1.6, 1.6, PAL.s4par) h:m(3.8, 2.4, 17, 1.3, 1.2, 1.3, PAL.s4par) for q = -1, 1, 2 do h:m(q * 2.8, -6, 6.4, 3.4, .4, .6, INK) h:m(q * 2.8, -6, 3.8, 3.4, .4, .6, INK) for p = -1, 1, 2 do h:m(q * 2.8 + p * 1.6, -6, 4, .5, .4, 2.8, INK) end end end }
		end },
	},
}
