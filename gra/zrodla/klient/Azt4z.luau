--!native
--!optimize 2
-- SMOKING MOUNTAIN: zadania od kotów na trzech poziomach, ich zguby i znajdźka krainy.
local PAL = require(script.Parent.Paleta)
local R, A = require(script.Parent.Rysik), require(script.Parent.Azt4m)
local sin, cos, abs, pi = math.sin, math.cos, math.abs, math.pi
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local CY, RO, KU, JA = PAL.aztcyn, PAL.aztroz, PAL.aztkuk, PAL.aztjad
local kr, kula = A.kr, A.kula
local ODD = { 0, .6, 1, .6 }
local M = { P1 = {}, P2 = {}, P3 = {} }
local function ma(k) return function() return require(script.Parent.Kampania).st[k] and 1 or 0 end end

-- piniata: osiołek z bibuły, podskakuje na sam dźwięk słowa PARTY
local function piniata(f)
	local o = R.model(35, 1.5) local z = ODD[f % 4 + 1] local b = o:at(0, 0, .3 + z * .16, 0, 1, z * 5)
	for i, q in { { -1, -1 }, { 1, -1 }, { -1, 1 }, { 1, 1 } } do b:m(q[1] * 2, q[2] * 3.4, -3, 1.8, 1.8, 3.4, i % 2 == 0 and CY or KU) end
	for i, k in { RO, KU, JA, CY, RO } do b:m(0, -5 + i * 1.9, 0, 6 + i % 2 * .6, 1.8, 5.4, k) end
	local h = b:at(0, -.5, .5, 0, 1, -16) h:m(0, 0, -.6, 3.4, 3, 5, JA) h:m(0, -1.6, 2.6, 3.8, 5.6, 3.4, KU) h:m(0, -4, 2.4, 3.9, 1.6, 2.8, RO) for q = -1, 1, 2 do h:m(q * 2, -1.4, 4.2, .5, 1.5, 1.7, INK) h:m(q * 2.2, -1.8, 5, .4, .5, .5, PAP) h:m(q * 1.2, .8, 6, 1.1, 1, 3, CY) end
	b:m(0, 5.4, 3, 1, 1.8, 1, RO) b:m(0, 6.6, 1.6, 1.6, 1, 2.2, PAP)
	for i = 0, 5 do local a = i * 1.05 + f * .5 o:m(cos(a) * 8, sin(a) * 7, 1 + (i * 3 + f * 2) % 7, 1, 1, 1, ({ CY, KU, RO, JA })[i % 4 + 1]) end
	return R.duszek(o, { prog = .5 })
end
-- lusterko, które pokazuje jutro
local function jutro(f)
	local o = R.model(20, 1.5) local b = o:at(0, 0, .14 + ODD[f % 4 + 1] * .08, 0, 1, 12) b:m(0, 0, 0, 1.8, 1.6, 4, PAL.a4zie) b:m(0, 0, 3.6, 3, 2, 1, ZLO)
	for i = 0, 7 do local a = i * pi / 4 b:m(cos(a) * 4, 0, 8.6 + sin(a) * 4 - 1, 2.6, 1.8, 2.6, i % 2 == 0 and JA or CY) end b:m(0, -.6, 5, 5.6, 1.6, 7, PAL.a4lus) b:m(0, -.6, 6, 7, 1.6, 5, PAL.a4lus)
	-- w środku jutro: słońce i mały kotek
	b:m(0, -1.6, 9.2 + f % 2 * .3, 2, .4, 2, PAL.a4lawj) b:m(-1.2, -1.6, 6, 1.8, .4, 1.8, PAP) b:m(-1.8, -1.6, 7.6, .6, .4, .7, PAP) b:m(-.6, -1.6, 7.6, .6, .4, .7, PAP) b:m(2, -1.6, 5.6, .5, .4, 4, PAL.a4lusj)
	return R.duszek(o, { prog = .5 })
end
-- pozytywka: kręci się na niej malutka góra z uszami i mruczy
local function pozytywka(f)
	local o = R.model(28, 1.5) o:m(0, 0, 0, 11, 9, 5, PAL.a4lawc) o:m(0, 0, 5, 11.8, 9.8, 1, ZLO) o:m(0, 0, 0, 11.8, 9.8, .9, ZLO) for q = -1, 1 do o:m(q * 3.2, -4.7, 1.8, 1.8, .5, 1.8, KU) end
	local k = o:at(.62, 0, .28, 0, 1, f * 45) k:m(0, 0, -.5, 2.4, 1, 1, ZLO) k:m(1, 0, -1.6, .8, .9, 3.2, ZLO)
	local b = o:at(0, 0, .6, f * 45) b:m(0, 0, 0, 5.6, 5.6, 2, PAL.a4baz) b:m(0, 0, 2, 4, 4, 1.8, PAL.a4bazj) b:m(0, 0, 3.8, 2.4, 2.4, .8, PAL.a4law) for q = -1, 1, 2 do b:m(q * 1.6, 0, 3.6, 1, 1, 1.6, PAL.a4baz) b:m(q * .9, -2.9, 1.2, .9, .4, .4, INK) end
	for i = 0, 1 do local z = (f * 2 + i * 5) % 9 o:m(-4 + i * 7, -2, 12 + z, 1.5, .8, 1.1, INK) o:m(-3.4 + i * 7, -2, 13 + z, .5, .6, 2.6, INK) end
	return R.duszek(o, { prog = .5 })
end
-- znajdźka: oswojony wulkan w doniczce
M.ZNAJ = { n = "PET VOLCANO", rys = function(f)
	local o = R.model(24, 1.5) kr(o, 0, 0, 0, 7, 3.6, PAL.a4lawc) kr(o, 0, 0, 3.6, 8.6, 1.4, PAL.a4lawr) kr(o, 0, 0, 5, 7.6, 1.8, PAL.a4baz) kr(o, 0, 0, 6.8, 5.8, 1.8, PAL.a4baz) kr(o, 0, 0, 8.6, 4, 1.6, PAL.a4bazj) kr(o, 0, 0, 10.2, 2.6, .7, PAL.a4law)
	for q = -1, 1, 2 do o:m(q * 1.6, -3.2, 6.4, 1.1, .5, f % 4 == 3 and .5 or 1.4, INK) end o:m(0, -3.4, 5.6, 1, .5, .5, PAL.a4lawr)
	for i = 0, 2 do local z = (f * 1.4 + i * 2) % 6 kr(o, sin(z + i) * 1, 0, 11 + z, 2.6 - z * .2, 1.4, i % 2 == 0 and PAL.a4par or PAL.a4popj) end
	return R.duszek(o, { prog = .5 })
end }

M.P1.MOWA = {
	kot = "a4rolnik", n = "DON AGAVE",
	nowe = "My pinata ran away!\nI only said the word\nPARTY. She knew.", ma = "She is full of candy\nand very fast. Look\non the side squares!", gotowe = "She is back! Nobody\nis hitting anybody.\nWe hug pinatas here.", koniec = "She picked the music\nfor the party. It is\njust maracas. I love it.",
	ile = ma("a4p1pin"), trzeba = 1, zl = 9800, exp = 9400, rzecz = { k = "a4p1pin", tab = "RUNAWAY PINATA", n = "PINATA FOUND", m = piniata }, nag = "helms", jak = 4,
}
M.P1.RADAK = "The runaway pinata hides on one of the side squares. She does not like the word party."
-- rolnik: wielki słomkowy kapelusz i poncho w pasy
M.P1.KOT = { "a4rolnik", function(fut) return {
	fut = fut("bury"), stroj = { t = CY, n = PAL.a4sc, b = PAL.a4zie, szal = KU },
	tulow = function(b) for i, k in { CY, KU, RO, CY } do b:m(0, 0, 7.4 - i * 1.8, 9.4 + i * .5, 6.8, 1.8, k) end for i = -3, 3 do b:m(i * 1.6, -3.5, -.8, .8, .5, 1.2, PAP) end end,
	glowa = function(h) h:m(0, .4, 9.8, 22, 13, 1.2, KU) h:m(0, .4, 9.8, 16, 19, 1.2, KU) h:m(0, .4, 10.9, 20, 11, .6, ZLO) h:m(0, .8, 11, 10, 9, 3.4, KU) h:m(0, .8, 14.4, 7, 6, 2, KU) h:m(0, .8, 11, 10.5, 9.5, 1.3, RO) for i = -2, 2 do h:m(i * 4.4, -8.6 + abs(i) * 1.3, 8.4, 1.4, 1.4, 1.4, i % 2 == 0 and CY or JA) end h:m(-5.4, -6, 1.6, 4.6, .6, .6, PAL.a4kak) h:m(-8, -6, 1.8, 1.6, .8, 1.6, PAL.a4aga) end,
} end }
M.P2.MOWA = {
	kot = "a4szlifierz", n = "LADY SHINE",
	nowe = "I dropped the mirror\nthat shows tomorrow.\nI should have seen it.", ma = "Tomorrow says you find it\non a side square.\nTomorrow is so bossy.", gotowe = "It shows me saying thanks!\nThanks! It also shows you\ntaking this. Go on.", koniec = "Tomorrow: a nap.\nDay after: a longer nap.\nThe future is bright.",
	ile = ma("a4p2lus"), trzeba = 1, zl = 10000, exp = 9700, rzecz = { k = "a4p2lus", tab = "MIRROR OF TOMORROW", n = "TOMORROW FOUND", m = jutro }, nag = "helms", jak = 4,
}
M.P2.RADAK = "The mirror of tomorrow lies on one of the side squares. It already knows you will find it."
-- szlifierka szkła: gogle na czole, skórzany fartuch
M.P2.KOT = { "a4szlifierz", function(fut) return {
	fut = fut("czarny"), stroj = { t = PAL.a4lus, n = PAL.a4zie, b = PAL.a4lusj, szal = PAL.a4lawr },
	tulow = function(b) b:m(0, -3.2, -.8, 6.6, .8, 7, PAL.a4zie) b:m(0, -3.6, .4, 4.4, .6, 2.2, PAL.a4ziec) for q = -1, 1, 2 do b:m(q * 1.4, -4, 1.4, .8, .6, 2.6, q < 0 and PAL.a4lusj or ZLO) b:m(q * 2.8, -3.2, 6, 1, .8, 2, PAL.a4ziec) end end,
	glowa = function(h) h:m(0, .2, 8.4, 13.6, 11.4, 1.6, PAL.a4ziec) for q = -1, 1, 2 do h:m(q * 3, -5.8, 7.4, 4.6, 1.2, 3.8, ZLO) h:m(q * 3, -6.4, 8, 3.2, .6, 2.6, PAL.a4lusj) h:m(q * 2.4 + .4, -6.8, 9.4, .9, .3, .7, PAP) end h:m(5.6, -1, 10.6, 1.8, 1.8, 2.6, PAL.a4obsb) end,
} end }
M.P3.MOWA = {
	kot = "a4wulkanka", n = "DR. TREMOR",
	nowe = "The mountain falls asleep\nto a music box. The box\nis gone. It noticed.", ma = "Hurry, it is humming!\nThe box is somewhere\non the side squares.", gotowe = "Listen... it purrs again.\nWait. Mountains\ndo not purr. Do they?", koniec = "Note to self: check\nif the mountain has ears.\nAnd a tail.",
	ile = ma("a4poz"), trzeba = 1, zl = 10400, exp = 10000, rzecz = { k = "a4poz", tab = "MUSIC BOX", n = "MUSIC BOX FOUND", m = pozytywka }, nag = "helms", jak = 4,
}
M.P3.RADAK = "A little music box is playing somewhere on the side squares. The mountain misses it."
-- badaczka wulkanów: kask z lampką, okulary i notes
M.P3.KOT = { "a4wulkanka", function(fut) return {
	fut = fut("popiel"), stroj = { t = PAL.a4lawr, n = PAL.a4weg, b = PAP, szal = PAL.a4lawj },
	tulow = function(b) for q = -1, 1, 2 do b:m(q * 2.4, -3.2, -.4, 1.4, .6, 7.4, PAL.a4sia) end b:m(0, -3.2, 2, 7, .6, 1.2, PAL.a4sia) b:m(4.6, -3.4, 1.4, 3, .9, 3.6, PAP) for i = 0, 2 do b:m(4.6, -3.9, 2 + i, 2, .3, .4, INK) end end,
	glowa = function(h) h:m(0, .4, 9, 13.6, 11.8, 2.6, PAL.a4sia) h:m(0, .6, 11.6, 10.4, 9, 1.8, PAL.a4sia) h:m(0, .6, 9.4, 3, 12.6, 4.4, PAL.a4siac) h:m(0, -6, 10, 3, 1.4, 2.6, PAL.a4bazj) h:m(0, -6.8, 10.4, 2, .5, 1.8, PAL.a4lawb) for q = -1, 1, 2 do h:m(q * 2.7, -5.9, 3.4, 3.8, .5, 3.8, PAL.a4lawc) h:m(q * 2.7, -6.1, 3.9, 2.8, .4, 2.8, PAL.a4lusj) end end,
} end }
return M
