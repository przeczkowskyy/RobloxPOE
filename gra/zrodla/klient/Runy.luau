--!native
--!optimize 2
-- Runy: kocie zawieszki wkładane w miejsca na runy. Tu jest ich lista, liczby, modele, miejsca w przedmiotach i szanse na wypadnięcie.
-- Zlecił Paweł 1.01.2027: trzy stopnie, broń 2 miejsca (z chaosem 3), hełm, spodnie i buty 1 (z chaosem 2), zbroja 2, biżuteria bez miejsc. Nazwy, liczby i rękawice to nasza propozycja.
local PAL = require(script.Parent.Paleta)
local Ru = {}
-- k = początek nazwy (potem stopień 1-3), cz = na co pasuje, co = statystyka, w = wartość na kolejnych stopniach, a i b = barwy, zn = litera w napisie dla innych graczy
-- liczby są małe celowo: dwie najlepsze runy na broni to razem około 14% jej siły, bo życie bossów jest dobrane bez run
Ru.L = {
	{ k = "rpaz", n = "CLAW CHARM", cz = "bron", co = "atk", w = { 3, 6, 10 }, a = PAL.pazur, b = PAL.czer },
	{ k = "rskr", n = "STATIC CHARM", cz = "bron", co = "blysk", w = { 3, 5, 7 }, a = PAL.blysk, b = PAL.blyskj },
	{ k = "rzar", n = "EMBER CHARM", cz = "bron", co = "ogien", w = { 3, 5, 7 }, a = PAL.ogien, b = PAL.ogienj },
	{ k = "rlod", n = "FROZEN FISH", cz = "bron", co = "zimno", w = { 3, 5, 7 }, a = PAL.zimno, b = PAL.zimnoj },
	{ k = "rwas", n = "WHISKER CHARM", cz = "bron", co = "kryt", w = { 1, 2, 4 }, a = PAL.papier, b = PAL.roz },
	{ k = "rdzw", n = "BELL CHARM", cz = "bron", co = "tempo", w = { 2, 4, 6 }, a = PAL.zloto, b = PAL.zlotoc },
	{ k = "rtun", n = "TUNA CHARM", cz = "panc", co = "hp", w = { 5, 10, 16 }, a = PAL.nieb, b = PAL.czerj },
	{ k = "rpok", n = "TIN LID CHARM", cz = "panc", co = "armor", w = { 2, 4, 7 }, a = PAL.stalj, b = PAL.stal },
	{ k = "rpod", n = "PILLOW CHARM", cz = "panc", co = "os", w = { 4, 8, 13 }, a = PAL.fioletj, b = PAL.fiolet },
	{ k = "rmle", n = "MILK CHARM", cz = "panc", co = "hpr", w = { 1, 2, 3 }, a = PAL.papier, b = PAL.niebj },
	{ k = "rpio", n = "FEATHER CHARM", cz = "panc", co = "unik", w = { 1, 2, 3 }, a = PAL.ziel, b = PAL.zielj },
	{ k = "rfut", n = "WARM FUR CHARM", cz = "panc", co = "res", w = { 2, 4, 6 }, a = PAL.bury, b = PAL.buryb },
}
Ru.RZYM = { "I", "II", "III" }
local PO = {} -- litera na runę, do napisu z wyglądem broni
-- rzeczy do listy Rz.W: stopień ma barwę jak włóczki (1 niebieski, 2 fioletowy, 3 złoty)
function Ru.wpisz(W)
	for i, q in Ru.L do
		q.zn = string.char(96 + i) PO[q.zn] = q
		for t = 1, 3 do
			W[q.k .. t] = { n = `{q.n} {Ru.RZYM[t]}`, rodz = q.cz == "bron" and "Weapon rune" or "Armor rune", m = "zawieszka", kr = "runa", jak = t + 1, ru = q, tr = t, a = q.a, b = q.b, lep = t < 3 and q.k .. t + 1 or nil }
		end
	end
	W.otw = { n = "CAN OPENER", rodz = "Tool", m = "otwieracz", kr = "gniazdo", jak = 6 }
	Ru.W = W
end

-- ---------- miejsca na runy ----------
local function jestBron(d) return d.typ ~= nil end
-- ile miejsc zrobi otwieracz i ile najwięcej razem z tym od włóczki chaosu
function Ru.maks(d)
	if d.unik or d.kr then return 0, 0 end
	if jestBron(d) then return 2, 3 end
	local g = d.gdzie
	if g == "zbroja" then return 2, 2 end
	if g == "helm" or g == "spodnie" or g == "buty" or g == "rece" then return 1, 2 end
	return 0, 0 -- pierścienie, amulety, tarcze, kołczany i kule
end
function Ru.limit(it) local a, b = Ru.maks(it.d) return it.chaos and it.chaos.t == "gniazdo" and b or a end
function Ru.pasuje(d, w) return jestBron(d) == (w.ru.cz == "bron") end
-- premia runy na tej rzeczy; pazur na broni magicznej podnosi czary
function Ru.premia(d, id)
	local w = Ru.W[id]
	local co = w.ru.co
	return { co == "atk" and d.cdmg and "czar" or co, w.ru.w[w.tr], runa = id }
end
function Ru.premie(it) local l = {} for i, id in it.run or {} do l[i] = Ru.premia(it.d, id) end return l end
-- czemu runa albo otwieracz tu nie pasuje
function Ru.moze(it, w)
	local a = Ru.maks(it.d)
	if it.d.unik then return false, "UNIQUES HAVE NO RUNE SLOTS" end
	if a < 1 then return false, "RUNES DO NOT FIT HERE" end
	if w.d.kr == "gniazdo" then
		if it.chaos and it.chaos.t == "pieczec" then return false, "SEALED BY CHAOS" end
		return (it.gn or 0) < Ru.limit(it), "NO ROOM FOR MORE SLOTS"
	end
	if not Ru.pasuje(it.d, w.d) then return false, w.d.ru.cz == "bron" and "ONLY FOR WEAPONS" or "ONLY FOR ARMOR" end
	return (it.gn or 0) > 0, "NO RUNE SLOT YET"
end
-- wkłada runę; nr = miejsce, z którego stara wypada i się kruszy
function Ru.wloz(it, id, nr)
	it.run = it.run or {}
	if #it.run < (it.gn or 0) then table.insert(it.run, id) else it.run[nr or 1] = id end
	return Ru.premia(it.d, id)
end
function Ru.gniazdo(it) it.gn = math.min(Ru.limit(it), (it.gn or 0) + 1) return it.gn end

-- ---------- szanse ----------
-- średnio sztuk ze słabego, silnego i bossa; razem niecała jedna runa na całą mapę z bossem (propozycja)
Ru.SZ = { runa = { .0022, .007, .42 }, otw = { .0006, .002, .13 } }
Ru.SZGN = { .12, .03 } -- rzecz wypada już z jednym miejscem, z dwoma (jeśli tyle mieści)
local STOP = { { 92, 7.6, .4 }, { 82, 16, 2 }, { 56, 34, 10 } } -- stopień 1, 2, 3
-- runa dla przeciwnika klasy k (1 słaby, 2 silny, 3 boss albo wielki skarb); poz = poziom miejsca, wyżej częściej trafiają się lepsze
function Ru.los(g, k, poz)
	local s, m = STOP[k], math.clamp((poz or 1) / 40, .3, 1)
	local r = g:NextNumber() * 100
	local t = r < s[3] * m and 3 or r < (s[2] + s[3]) * m and 2 or 1
	return Ru.L[g:NextInteger(1, #Ru.L)].k .. t
end
function Ru.lup(g, k, luck, poz)
	local l, m = {}, 1 + (luck or 0) / 100
	if g:NextNumber() < Ru.SZ.runa[k] * m then table.insert(l, Ru.los(g, k, poz)) end
	if g:NextNumber() < Ru.SZ.otw[k] * m then table.insert(l, "otw") end
	return l
end
-- świeżo wylosowany przedmiot czasem ma już miejsce na runę
function Ru.losGn(g, it)
	local a, r = Ru.maks(it.d), g:NextNumber()
	it.gn = a > 1 and r < Ru.SZGN[2] and 2 or a > 0 and r < Ru.SZGN[1] + Ru.SZGN[2] and 1 or nil
end

-- ---------- wygląd ----------
-- litery run w napisie, który idzie do innych graczy (najdłuższy ma 20 znaków)
function Ru.litery(it) if not it.run or #it.run < 1 or not jestBron(it.d) then return nil end local s = "" for _, id in it.run do s ..= Ru.W[id].ru.zn end return s end
function Ru.zLiter(s) local l = {} for i = 1, math.min(3, #s) do local q = PO[s:sub(i, i)] if q then table.insert(l, q) end end return #l > 0 and l or nil end
local INK, ST, ZL = PAL.tusz, PAL.stalj, PAL.zloto
local KSZ = {}
function KSZ.rpaz(o, q) for i = -1, 1 do o:m(i * 3, 0, 3, 2, 2.4, 5, q.a) o:m(i * 3, -.8, .6, 1.4, 1.6, 2.6, q.a) end o:m(0, 0, 7.6, 9, 3, 2, q.b) end
function KSZ.rskr(o, q) o:m(0, 0, 1, 7, 7, 7, q.a) o:m(0, 0, 2.5, 9.4, 3.4, 3.4, q.b) o:m(0, 0, -.4, 3, 3, 10, q.b) o:m(0, 0, 2.5, 3.4, 9.4, 3.4, q.b) end
function KSZ.rzar(o, q) o:m(0, 0, 0, 7.4, 7.4, 5, PAL.ogienc) o:m(0, 0, 3.6, 6, 6, 3.4, q.a) o:m(0, 0, 6.6, 3.2, 3.2, 3, q.b) o:m(2, -3.8, 1.4, 2.4, .6, 2, q.b) end
function KSZ.rlod(o, q) o:m(0, 0, 1, 10, 3.4, 5.6, q.a) o:m(6, 0, .4, 2.6, 2.4, 6.8, q.b) o:m(-3.4, -1.9, 3.8, 1.2, .4, 1.2, INK) o:m(0, 0, 6.4, 4.4, 2.2, 1.4, q.b) end
function KSZ.rwas(o, q) o:m(0, 0, 2, 4, 3.4, 3.4, q.b) for i = -1, 1 do o:m(5.4, 0, 3 + i * 2.2, 7.4, 1, 1, q.a) o:m(-5.4, 0, 3 + i * 2.2, 7.4, 1, 1, q.a) end end
function KSZ.rdzw(o, q) o:m(0, 0, 1.4, 8, 8, 5.4, q.a) o:m(0, 0, 6.4, 5, 5, 1.8, q.a) o:m(0, 0, .2, 9.4, 9.4, 1.6, q.b) o:m(0, 0, -1, 2.4, 2.4, 1.6, INK) end
function KSZ.rtun(o, q) o:m(0, 0, 0, 9, 9, 5.4, q.a) o:m(0, 0, 5.2, 9.6, 9.6, 1, ST) o:m(0, -4.7, 1.4, 5, .5, 2.6, q.b) end
function KSZ.rpok(o, q) o:m(0, 0, 0, 10, 10, 1.6, q.b) o:m(0, 0, 1.4, 8, 8, 1, q.a) o:m(0, 0, 2.3, 3, 1.4, 2, INK) end
function KSZ.rpod(o, q) o:m(0, 0, 0, 10, 8, 3.6, q.a) o:m(0, 0, 3.4, 7.4, 5.4, 1.2, q.a) for i = -1, 1, 2 do for j = -1, 1, 2 do o:m(i * 5, j * 4, 1, 1.8, 1.8, 1.8, q.b) end end end
function KSZ.rmle(o, q) o:m(0, 0, 0, 7, 7, 6.4, q.a) o:m(0, 0, 6.2, 4, 4, 2.6, q.a) o:m(0, 0, 8.6, 4.8, 4.8, 1.4, q.b) o:m(0, -3.6, 1.6, 4.6, .5, 3, q.b) end
function KSZ.rpio(o, q) o:m(0, 0, 0, 1, 1, 12, PAL.papier) for i = 0, 3 do o:m(-1.8, 0, 2.4 + i * 2.3, 3.2 - i * .5, 1, 2, q.a) o:m(1.8, 0, 3 + i * 2.3, 3.2 - i * .5, 1, 2, q.b) end end
function KSZ.rfut(o, q) o:m(0, 0, 0, 7.4, 6.4, 7, q.a) for i = -1, 1 do o:m(i * 2.6, -3.2, -.8, 2, 1.4, 4, q.b) end o:m(0, 0, 6.8, 5, 4.6, 1.6, q.b) end
function Ru.modele(MO)
	-- leży na ziemi: uszko ze sznurka i zawieszka
	function MO.zawieszka(o, d)
		KSZ[d.ru.k](o:at(0, 0, 0, 0, 1.15), d.ru)
		o:m(5, 5.4, 0, 1.2, 6, 1.2, ZL) o:m(7.6, 7.8, 0, 6, 1.2, 1.2, ZL)
	end
	-- otwieracz do puszek: dwa trzonki, kółko tnące i motylek
	function MO.otwieracz(o)
		local w = o:at(0, 0, .1, 34)
		w:m(-2.2, -4.4, 0, 3, 13, 2, PAL.czer) w:m(2.2, -4.4, 0, 3, 13, 2, PAL.czer) w:m(0, 3.6, 0, 6, 5, 2.4, ST) w:m(0, 7.4, 0, 3.4, 4, 2, PAL.stal) w:m(0, 3.6, 2.4, 2.4, 2.4, 2, INK) w:m(0, 3.6, 4.2, 8, 2.4, 1.2, ST)
	end
	-- zawieszki dyndają przy rękojeści; żywioły iskrzą swoją barwą
	function MO.runy(w, d, t)
		for i, q in d.runy do
			local a = math.sin(t * 3.1 + i * 1.9)
			local x = (i - (#d.runy + 1) / 2) * 3.2 + a * .4
			local y = 2.4 + a * .4
			w:m(x * .6, y * .5, -2, .8, .8, 2.2, ZL)
			local zyw = q.co == "ogien" or q.co == "zimno" or q.co == "blysk"
			w:m(x, y, -4.4, 2.1, 2.1, 2.6, zyw and math.floor(t * 9 + i) % 4 == 0 and q.b or q.a) w:m(x, y + 1, -3.8, 1.2, .5, 1.2, q.b)
		end
	end
end
return Ru
