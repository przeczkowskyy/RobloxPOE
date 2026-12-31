--!native
--!optimize 2
-- TEMPLE OF THE SUN: zadania od kotów na trzech poziomach, ich zguby i znajdźka krainy.
local PAL = require(script.Parent.Paleta)
local R, A = require(script.Parent.Rysik), require(script.Parent.Azt5m)
local sin, cos, abs, pi = math.sin, math.cos, math.abs, math.pi
local INK, PAP = PAL.tusz, PAL.papier
local ZL, ZC, ZJ, TU, TJ, CY, RO, KU, LI, LJ = PAL.a5zl, PAL.a5zlc, PAL.a5zlj, PAL.a5tu, PAL.a5tuj, PAL.aztcyn, PAL.aztroz, PAL.aztkuk, PAL.aztlis, PAL.aztlisj
local kr, tar = A.kr, A.tar
local ODD = { 0, .6, 1, .6 }
local M = { P1 = {}, P2 = {}, P3 = {} }
local function ma(k) return function() return require(script.Parent.Kampania).st[k] and 1 or 0 end end

-- słonecznik w doniczce, w ciemnych okularach: chodzi za słońcem na własnych korzonkach
local function slonecznik(f)
	local o = R.model(35, 1.5) local z = ODD[f % 4 + 1] for q = -1, 1, 2 do o:m(q * 1.6, (f % 2 == 0 and q or -q) * .8, 0, 2, 2.6, 1.2, PAL.aztpien) end
	local b = o:at(0, 0, .1 + z * .08, 0, 1, 0, (f % 4 - 1.5) * 4) kr(b, 0, 0, 0, 6.4, 4, PAL.aztglin) kr(b, 0, 0, 3.6, 7.4, 1.4, CY) b:m(0, 0, 5, 1.2, 1.2, 6, LI) for q = -1, 1, 2 do b:at(q * .16, 0, .66, 0, 1, 0, q * 58):m(0, 0, 0, 1.8, .8, 3.4, LJ) end
	for i = 0, 7 do local a = i * pi / 4 b:m(cos(a) * 3.8, -.4, 13.4 + sin(a) * 3.8 - 1.2, 2.4, 1.2, 2.4, i % 2 == 0 and KU or ZL) end tar(b, 0, -.8, 13.4, 5.4, 1.6, PAL.aztpien)
	for q = -1, 1, 2 do b:m(q * 1.4, -1.9, 13.4, 2.2, .5, 1.5, INK) b:m(q * 1.4 - .4, -2.2, 14.1, .6, .3, .5, TJ) end b:m(0, -1.9, 14.2, 1, .5, .5, INK) b:m(0, -1.8, 11.9, 2, .4, .5, PAP)
	return R.duszek(o, { prog = .5 })
end
-- milion pierwsza moneta: chowa się za własnymi łapkami
local function moneta(f)
	local o = R.model(30, 1.6) local z = ODD[f % 4 + 1] for q = -1, 1, 2 do o:m(q * 1.6, -.4, 0, 2, 2.8, 1.2, CY) end local b = o:at(0, 0, .62 + z * .1, 0, 1, 6)
	tar(b, 0, 0, 0, 10, 2, ZC) tar(b, 0, -.6, 0, 9, 1.8, ZL) tar(b, 0, -1, 0, 7, 1.4, ZJ) for q = -1, 1, 2 do b:m(q * 1.6, -1.9, -.2, 1.4, .5, 2, INK) b:m(q * 1.6, -2.1, .8, .5, .3, .6, PAP) b:m(q * 2.6, 0, 4, 2, 1.6, 1.8, ZL) b:m(q * 2.6, -1.9, -1.4, 1.1, .4, .7, RO) end b:m(0, -1.9, -1.6, 1.4, .4, .5, INK)
	for i = 0, 2 do local a = i * 2.1 + f * .8 o:m(cos(a) * 8, sin(a) * 5, 6 + (i * 3 + f) % 5, .8, .8, .8, PAP) end
	return R.duszek(o, { prog = .5 })
end
-- zapasowe słońce: lampka na sznurku z karteczką SPARE
local function zapas(f)
	local o = R.model(28, 1.6) kr(o, 0, 0, 0, 9, 1.6, TU) kr(o, 0, 0, 1.4, 6, 1, TJ) o:m(0, 0, 2, 1.2, 1.2, 3, ZC)
	local z = .9 + ODD[f % 4 + 1] * .06 local b = o:at(0, 0, z) for i = 0, 7 do local a = i * pi / 4 + f * .2 b:m(cos(a) * 5.2, .4, sin(a) * 5.2 - .8, 1.8, 1.2, 1.8, i % 2 == 0 and ZL or CY) end tar(b, 0, 0, 0, 7.4, 3, ZL) tar(b, 0, -1, 0, 6, 1.8, ZJ)
	for q = -1, 1, 2 do b:m(q * 1.4, -2.1, 0, 1.6, .4, .5, INK) b:m(q * 2.3, -2.1, -1.4, 1, .4, .7, RO) end b:m(0, -2.1, -1.2, 1, .4, .8, INK)
	b:m(5.6, -.6, -4.6, .4, .4, 4, PAP) b:m(5.6, -1, -7.4, 4, .5, 3, PAP) for i = 0, 1 do b:m(5.6, -1.4, -6.6 + i, 2.6, .3, .4, INK) end
	return R.duszek(o, { prog = .7 })
end
-- znajdźka: ciastko w kształcie słońca, nadgryzione przez kogoś z bardzo dużymi zębami
M.ZNAJ = { n = "SUN COOKIE", rys = function(f)
	local o = R.model(24, 1.5) kr(o, 0, 0, 0, 13, 1, PAP) kr(o, 0, 0, .8, 11, .5, TU) local b = o:at(0, 0, .74, 0, 1, -14)
	for i = 0, 9 do if i ~= 2 and i ~= 3 then local a = i * pi / 5 b:m(cos(a) * 4.8, 0, sin(a) * 4.8 - 1, 2.2, 1.8, 2.2, i % 2 == 0 and ZL or PAL.aztglinj) end end tar(b, 0, -.2, 0, 8.4, 2, PAL.aztglinj) tar(b, 0, -.6, 0, 7, 1.8, KU)
	b:m(2.6, -.6, 2.4, 3, 2.6, 2, PAL.aztnoc) for q = -1, 1, 2 do b:m(q * 1.4, -1.6, -.4, 1, .4, 1.5, INK) end b:m(0, -1.6, -1.8, 2.2, .4, .5, INK) b:m(-3, -1.5, .6 + f % 2 * .4, .7, .4, .7, PAP)
	return R.duszek(o, { prog = .5 })
end }

M.P1.MOWA = {
	kot = "a5ogrodnik", n = "OLD BLOOM",
	nowe = "My sunflower walked off!\nShe always looked\nat the sun. Now she\nis going there.", ma = "She has short legs\nand cool sunglasses.\nCheck the side squares!", gotowe = "You talked her into it!\nShe says the sun\nis too far. And too hot.", koniec = "I put her pot on wheels.\nNow I walk her\ntwice a day.",
	ile = ma("a5p1slo"), trzeba = 1, zl = 10800, exp = 10400, rzecz = { k = "a5p1slo", tab = "SUNFLOWER ON THE RUN", n = "SUNFLOWER FOUND", m = slonecznik }, nag = "helms", jak = 4,
}
M.P1.RADAK = "The runaway sunflower rests on one of the side squares. Even flowers get tired of stairs."
-- ogrodnik: kapelusz pełen kwiatów i fartuch z kieszenią na sekator
M.P1.KOT = { "a5ogrodnik", function(fut) return {
	fut = fut("bialy"), stroj = { t = LI, n = PAL.aztpien, b = LJ, szal = RO },
	tulow = function(b) b:m(0, -3.2, -.8, 6.8, .8, 7.4, LJ) b:m(0, -3.7, .6, 4.6, .6, 2.6, LI) b:m(1.2, -4.1, 1.6, .8, .6, 3, TU) b:m(-1.2, -4.1, 2, 1.4, .6, 1.6, RO) b:m(-1.2, -4.3, 2.4, .6, .4, .6, KU) end,
	glowa = function(h) h:m(0, .4, 9.6, 19, 12, 1.1, PAL.a5per) h:m(0, .4, 9.6, 14, 16, 1.1, PAL.a5per) h:m(0, .8, 10.6, 10, 9, 2.6, PAL.a5per) h:m(0, .8, 10.6, 10.6, 9.6, 1.2, LI) for i = 0, 7 do local a = i * pi / 4 h:m(cos(a) * 5.4, .8 + sin(a) * 4.8, 11, 2.2, 2.2, 1.8, ({ RO, KU, CY, PAP })[i % 4 + 1]) h:m(cos(a) * 5.4, .8 + sin(a) * 4.8, 12.6, .9, .9, .5, PAL.aztslo) end h:m(0, .8, 13, 3, 3, 1.6, RO) end,
} end }
M.P2.MOWA = {
	kot = "a5skarbnik", n = "MISS LEDGER",
	nowe = "I counted all the gold.\nOne million coins.\nYesterday it was\none million and one!", ma = "It is a shy coin.\nIt hides on a side square\nwhen it is counted.", gotowe = "One million and one!\nI can sleep again.\nAfter I count to check.", koniec = "Do you know what is\nbetter than gold?\nTidy gold.",
	ile = ma("a5p2mon"), trzeba = 1, zl = 11000, exp = 10700, rzecz = { k = "a5p2mon", tab = "COIN 1,000,001", n = "SHY COIN FOUND", m = moneta }, nag = "helms", jak = 4,
}
M.P2.RADAK = "The shy coin hides on one of the side squares. Do not count out loud when you see it."
-- skarbniczka: okulary na łańcuszku, zielony daszek, liczydło
M.P2.KOT = { "a5skarbnik", function(fut) return {
	fut = fut("popiel"), stroj = { t = TU, n = PAL.a5tuc, b = TJ, szal = ZL },
	tulow = function(b) b:m(0, -3.2, -.4, 1.4, .6, 7, ZL) b:m(4.8, -3.6, .6, 4.6, 1, 4.6, PAL.aztcync) for i = 0, 2 do b:m(4.8, -4.2, 1.2 + i * 1.3, 3.8, .4, .3, PAP) for j = -1, 1 do b:m(4.8 + j * 1.1 + i % 2 * .4, -4.4, 1 + i * 1.3, .8, .5, .8, ({ KU, CY, TJ })[i + 1]) end end end,
	glowa = function(h) h:m(0, .2, 8.6, 13.6, 11.4, 1.4, ZL) h:m(0, -6.4, 8.4, 11, 4.4, .8, LJ) h:m(0, -6.6, 9, 9, 3.6, .4, LI) for q = -1, 1, 2 do h:m(q * 2.7, -5.9, 3.4, 3.8, .5, 3.8, ZL) h:m(q * 2.7, -6.1, 3.9, 2.8, .4, 2.8, TJ) h:m(q * 6.8, -2, 1.4, .5, 6, .5, ZL) end h:m(0, -5.9, 5, 1.6, .5, .6, ZL) h:m(4, 1, 10, 1, 1, 5, PAP) h:m(4, 1, 14, 1.4, .6, 2, TJ) end,
} end }
M.P3.MOWA = {
	kot = "a5slonko", n = "JUNIOR SUNKEEPER",
	nowe = "The wizard wants to eat\nthe sun! We do have\none spare. Had.\nI put it down somewhere.", ma = "Small, round, warm.\nIt says SPARE on the tag.\nTry the side squares!", gotowe = "The spare sun!\nIt is a bit small,\nbut it is trying\nits very best.", koniec = "The big sun is back,\nand the small one\nis my night light now.",
	ile = ma("a5zap"), trzeba = 1, zl = 11600, exp = 11200, rzecz = { k = "a5zap", tab = "SPARE SUN", n = "SPARE SUN FOUND", m = zapas }, nag = "helms", jak = 4,
}
M.P3.RADAK = "The spare sun glows on one of the side squares. In a place this dark it should be easy to spot."
-- młody strażnik słońca: za duża złota korona z promieniami i pelerynka
M.P3.KOT = { "a5slonko", function(fut) return {
	fut = fut("bury"), stroj = { t = CY, n = PAL.aztcync, b = ZJ, szal = ZL },
	tulow = function(b) b:m(0, 3.6, -2.4, 9.6, .8, 9.6, CY) b:m(0, 3.8, -3, 9.8, .7, 1.4, ZL) tar(b, 0, -3.6, 3.6, 4.6, .6, ZL) tar(b, 0, -4, 3.6, 3, .5, ZJ) end,
	glowa = function(h) h:m(0, .4, 8.8, 14, 11.8, 2, ZL) for i = 0, 7 do local a = i * pi / 4 h:m(cos(a) * 6.4, .4 + sin(a) * 5.4, 10.6, 1.6, 1.6, i % 2 == 0 and 4.6 or 3, i % 2 == 0 and ZJ or CY) end h:m(0, -5.8, 8.6, 3.4, .8, 2.6, TU) h:m(0, -6.2, 9, 1.8, .5, 1.6, TJ) end,
} end }
return M
