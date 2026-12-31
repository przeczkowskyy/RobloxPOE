--!native
--!optimize 2
-- Obóz: baza strefy leśnej. Kto gdzie siedzi i co mówi, wygląd obozowych kotów, ogień, lampki na sznurach, świetliki, napisy na deskach i kłębki na polanie treningowej.
-- To, co stoi na stałe (namioty, stragan, łuk, tarcze, staw), jest namalowane na planszy: narzedzia/las/mapa_oboz.py. Okna, rozmowy i podróże prowadzi Miejsca.luau tak samo jak w zaułku.
local PAL = require(script.Parent.Paleta)
local R, O, Ms = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Miasto)
local Qu = require(script.Parent.Questy)
local MO = require(script.Parent.Rzeczy).model
local floor, max, min, abs, sin, cos, sqrt, pi = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.sqrt, math.pi
local Ob = {}
local c = O.c
local INK, PAP = R.INK, R.PAP
local G, kot = nil, nil -- kot, dzwiek, kostka (to samo, co dostają Miejsca)
local P = nil -- z Samouczka: wrogowie i kulka(x, y)

-- ---------- miejsca ----------
Ob.START = { -28, -22 }
Ob.PORTAL = { -27, -13 }
Ob.TAXI, Ob.PRZYST = { -37, -17 }, { -34.4, -20.6 } -- gdzie czeka taksówka i skąd kotek do niej wskakuje
Ob.CWICZ = { 31, -18 } -- dokąd kotek idzie, gdy dziadek wysyła go na trening
Ob.SZLAK = { { 10, 12.5 }, { 10, 27 } } -- pod łukiem i dalej między drzewa
Ob.POWROT = { 10, 18.4, 10, 12.2 } -- z krainy kotek wbiega spod łuku na polanę
Ob.BAZA = { ogn = { 0, -4 }, lada = { -5.4, 8 }, brama = { x0 = 4, x1 = 16, y0 = 13.2, y1 = 15.2 } }
local POLANA, KULKI = { 32, -18, 9 }, { { 28.4, -13 }, { 36.6, -16.4 }, { 30, -23.4 } } -- polana treningowa: środek i promień, kłębki do bicia
-- cała plansza jest odkryta od początku (wszystkie cztery polany w pełnej jasności), a dookoła widać ciemny las z Tlo.luau
O.mgla.oboz = { kol = 25, wier = 20, bok = 4, odk = {}, krok = { O.STOP, O.STOP, O.STOP, O.STOP } }

-- ---------- koty ----------
local function fut(n) return { a = PAL[n], p = PAL[n .. "p"], b = PAL[n .. "b"] } end
-- patyk z pianką, kubek, latarenka
function MO.patyk(w) w:m(0, 0, -2, 1.1, 1.1, 15, PAL.pien) w:m(0, 0, 12, 2.8, 2.8, 3.2, PAL.papier) w:m(0, -1.3, 12, 2.2, .4, 1, PAL.skoraj) end
function MO.kubek(w) w:m(0, -1, -.6, 3.2, 3.2, 3.6, PAL.czer) w:m(0, -1, 3, 2.4, 2.4, .2, PAL.buryp) w:m(2.1, -1, .4, 1, 1, 2, PAL.czerc) end
function MO.latarenka(w) w:m(0, 0, -1.4, .8, .8, 2.4, PAL.latarnia) w:m(0, 0, -6.6, 3.6, 3.6, 1, PAL.latarnia) w:m(0, 0, -5.6, 2.8, 2.8, 3.4, PAL.swiatlo) w:m(0, 0, -2.2, 3.8, 3.8, 1, PAL.latarnia) end
-- gitara na brzuchu: pudło po stronie prawej łapy, gryf idzie w górę do lewej
local function gitara(b)
	local w = b:at(.14, -.46, .16, 0, 1, 0, 24)
	for _, q in { { 3.2, 6, 6.4 }, { -1.4, 3.6, 5 } } do w:m(q[1], 0, -q[3] / 2, q[2], 1.9, q[3], PAL.skoraj) w:m(q[1], .2, -q[3] / 2 - .5, q[2] + .9, 1.4, q[3] + 1, PAL.pien) end
	w:m(1, -1, -1, 2.2, .3, 2, PAL.tusz) w:m(4.7, -1.1, -1.3, .8, .5, 2.6, PAL.pien)
	w:m(-7.4, -.3, -.7, 9.4, 1.2, 1.4, PAL.pien) w:m(-12.8, -.2, -1.1, 2.6, 1.3, 2.2, PAL.latarnia) for q = -1, 1, 2 do w:m(-12.6, -.2, q * 1.6 - .35, 1.4, .8, .7, PAL.zloto) end
	w:m(-3.6, -1.1, -.35, 16.4, .2, .25, PAL.papier) w:m(-3.6, -1.1, .15, 16.4, .2, .25, PAL.papier)
end
local KO = Ms.KOTY
KO.o_zaklinacz = { fut = fut("czarny"), stroj = KO.zaklinacz.stroj, glowa = KO.zaklinacz.glowa, tulow = function(b) KO.zaklinacz.tulow(b) gitara(b) end }
-- przy ogniu: harcerz z pianką na patyku i zmarzluch w kocu
KO.o_skaut = { fut = fut("bury"), stroj = { t = PAL.skoraj, n = PAL.zielc, b = PAL.skora, szal = PAL.czer }, prawa = { m = "patyk" },
	tulow = function(b) for q = -1, 1, 2 do b:m(q * 2.6, -3, 3, 2, .5, 1.8, PAL.piasekc) end b:m(0, -3.2, 4.4, 2, .6, 1.6, PAL.zloto) b:m(0, -3, 0, 1, .4, 4.4, PAL.czerc) end,
	glowa = function(h) h:m(0, .2, 10.4, 19.6, 17.6, 1.1, PAL.piasekc) h:m(0, .3, 11.5, 11.6, 10, 2.6, PAL.skoraj) h:m(0, .3, 11.5, 12, 10.4, 1.1, PAL.czerc) h:m(0, .3, 14.1, 7, 6, 1.2, PAL.skoraj) h:m(0, -5.2, 12, 1.8, .5, 1.6, PAL.zloto) end }
KO.o_koc = { fut = fut("popiel"), stroj = { t = PAL.niebc, n = PAL.guzik, b = PAL.skora, szal = PAL.krem }, prawa = { m = "kubek" },
	tulow = function(b) b:m(0, .7, -1.4, 10.6, 6.8, 8.8, PAL.fiolet) for i = 0, 2 do b:m(0, .7, -.8 + i * 3, 10.9, 7.1, .9, PAL.fioletj) end for q = -1, 1, 2 do b:m(q * 3.6, -3.1, -1.4, 3, .6, 8.4, PAL.fiolet) end end,
	glowa = function(h) h:m(0, .2, 9.4, 14.9, 12.9, 2.2, PAL.krem) h:m(0, .3, 11.6, 12.8, 11, 2.2, PAL.czer) h:m(0, .3, 13.8, 9, 7.6, 1.2, PAL.czer) h:m(0, .3, 15, 3.4, 3.4, 2.8, PAL.papier) end }
-- strażniczka szlaku pod łukiem, z latarenką
KO.o_szlak = { fut = fut("bialy"), stroj = { t = PAL.zielc, n = PAL.buryp, b = PAL.latarnia, szal = PAL.skoraj }, prawa = { m = "latarenka" },
	tulow = function(b) b:m(0, -2.95, .2, 1.4, .5, 6.2, PAL.skora) b:m(2.8, -3.1, 3.4, 1.8, .5, 1.8, PAL.zloto) b:m(-4.7, -.6, -1.4, 2.2, 4.6, 3.8, PAL.skora) end,
	glowa = function(h) h:m(-3.9, -6.02, 3.3, 5, .3, 6, PAL.bialyp) h:m(0, .1, 10.5, 20, 18, 1.1, PAL.zielc) h:m(0, .2, 11.6, 12, 10.4, 3.4, PAL.ziel) h:m(0, .2, 11.6, 12.4, 10.8, 1.2, PAL.skora) h:m(-6.4, 1.4, 12.4, 1, 2.4, 5, PAL.papier) h:m(0, -5.4, 13, 2, .5, 1.6, PAL.zloto) end }
-- nad stawem: słomkowy kapelusz i wędka
KO.o_ryby = { fut = fut("czarny"), stroj = { t = PAL.krem, n = PAL.niebc, b = PAL.zielc, szal = PAL.niebj }, prawa = { m = "wedka" },
	tulow = function(b) b:m(0, -2.95, -.2, 6.8, .5, 4.6, PAL.niebc) for q = -1, 1, 2 do b:m(q * 2.4, -3, 4, 1.4, .6, 3, PAL.niebc) end end,
	glowa = function(h) h:m(0, .4, 10.4, 21, 19, .9, PAL.skoraj) h:m(0, .4, 11.3, 14, 12, 1.4, PAL.krem) h:m(0, .4, 12.7, 10, 8.6, 1.4, PAL.skoraj) h:m(0, .4, 11.3, 14.4, 12.4, .7, PAL.czerc) h:m(3.4, -6.4, .4, 5, .5, .6, PAL.drzewo2) end }
KO.o_spioch = { fut = fut("popiel"), stroj = { t = PAL.ziel, n = PAL.ziel, b = PAL.zielj, szal = PAL.zielj }, tulow = function(b) b:m(0, -.5, -.6, 9.8, 7.6, 3.2, PAL.ziel) b:m(0, -.6, 1, 10.2, 8, .9, PAL.zielj) end,
	-- opaska na oczy
	glowa = function(h) h:m(0, .1, 4, 14.6, 12.9, 3.2, PAL.fioletc) for q = -1, 1, 2 do h:m(q * 3.6, -6.8, 4.6, 3.4, .4, .7, PAL.fioletj) end end }
-- kociak w czapce z liścia
KO.o_maly = { fut = fut("bury"), stroj = { t = PAL.zielj, n = PAL.skora, b = PAL.buryp, szal = PAL.czer }, glowa = function(h) h:m(0, .2, 10.6, 13, 11, 1.2, PAL.drzewo5) h:m(0, .4, 11.8, 9, 7.4, 1.2, PAL.drzewo2) h:m(.6, .6, 13, 1.4, 1.4, 3, PAL.drzewo5) end }

-- ---------- co stoi w obozie ----------
local TAX = {}
local function taxi(f) if not TAX[f] then TAX[f] = Ms.auto(5, true, f) end return TAX[f] end
Ob.taxi = { id = "o_taxi", x = -37, y = -17, z = 0, st = { -34.2, -20.8 }, tab = "TAXI TO TOWN", ik = "dom", kol = PAL.zlotoc, wz = 4.2, dokad = "zaulek", rys = function(_, o) return taxi(floor(o.x * .9) % 2) end }
-- pola jak w OB.zaulek (Miejsca.luau); stoi = karton rysuje się zawsze, bo nie ma go na planszy; gra = gra na gitarze
Ob.OB = {
	Ob.taxi,
	{ id = "o_stash", x = -12.4, y = -7.4, z = 0, st = { -10.2, -8 }, tab = "STASH", ik = "karton", kol = PAL.karton, wz = 2.4, okno = "skryt", karton = true, stoi = true, blok = true },
	{ id = "o_sklep", kot = "sklep", x = -5.4, y = 10.35, z = 0, rot = 28, st = { -5.4, 5.4 }, tab = "SHOPKEEPER", ik = "zl", kol = PAL.guzik, wz = 3.7, sklep = "sklep", mowi = { "Same dumpster,\nmore fresh air.", "I carried all of this here.\nBuy it, so I can walk back light.", "Pine cones? Very funny.\nGold only." } },
	{ id = "o_zaklinacz", kot = "o_zaklinacz", x = .7, y = 1.9, z = .86, rot = 12, st = { 3, .4 }, siedzi = true, gra = true, tab = "ENCHANTER", ik = "czar", kol = PAL.fiolet, wz = 4, sklep = "zaklinacz", mowi = { "I know three chords.\nTwo of them are spells.", "This song wakes up yarn.\nThe encore costs extra.", "The cauldron stayed in town.\nThe potions did not." } },
	{ id = "o_brama", x = 10, y = 16.9, z = 4.4, st = { 10, 14.6 }, szyld = { 6.05, 13.95, 4.4, 6.4 }, okno = "mapa" },
	{ id = "o_quest", kot = "quest", x = 4.6, y = 11, z = 0, rot = 40, st = { 4.2, 8.6 }, tab = "QUESTS", ik = "zadanie", kol = PAL.zlotoc, wz = 3.9, okno = "quest", mowi = Qu.mowi },
	{ id = "o_skaut", kot = "o_skaut", x = -3.6, y = -.2, z = .86, rot = 45, st = { -5.6, -1.8 }, siedzi = true, mowi = { "Golden brown in one minute.\nI have been saying that for an hour.", "Ghost story? Fine.\nThe bowl was EMPTY. The end.", "I earned a badge\nfor napping outdoors." } },
	{ id = "o_koc", kot = "o_koc", x = 5.7, y = -2.3, z = .86, rot = 0, st = { 5.6, -5 }, siedzi = true, mowi = { "Something howled last night.\nIt was me.", "I came for the mice.\nI stayed for the blanket.", "The trees whisper here.\nMostly about you." } },
	{ id = "o_szlak", kot = "o_szlak", x = 15, y = 11.8, z = 0, rot = 24, st = { 13, 10.4 }, mowi = { "Past this arch the path\nmoves when you blink.", "Follow the trail.\nIf it follows you, run.", "One trail, five lands.\nPack a snack for each." } },
	{ id = "o_spioch", kot = "o_spioch", x = 18.9, y = 3.6, z = 1.24, rot = 45, st = { 16.4, 1 }, siedzi = true, spi = true, mowi = { "Zzz... rock me again...", "Zzz... bugs... crunchy...", "Zzz... wake me in spring..." } },
	{ id = "o_ryby", kot = "o_ryby", x = -9.2, y = -22.4, z = .68, rot = 0, st = { -8.6, -19.8 }, siedzi = true, mowi = { "Shhh. They can hear\nyour stomach.", "Caught one THIS big.\nIt was a boot.", "The boat is cardboard.\nSo is the anchor." } },
	{ id = "o_maly", kot = "o_maly", x = 12, y = -8, z = 0, rot = 0, biega = { 12, -8, 3.7 }, k = .72, mowi = { "I'm a wolf! Awooo!", "Race you to the fire!", "Do the trees really bite?!" } },
}

-- ---------- obrazki ----------
-- ognisko w kamiennym kręgu; f = 0..7, płomienie wracają do początku
local OGI = {}
local function ogien(f)
	if OGI[f] then return OGI[f] end
	local o, fa = R.model(0, 1), f * pi / 4
	for i = 0, 4 do local a = i * 72 + 20 o:at(cos(math.rad(a)) * .95, sin(math.rad(a)) * .95, 0, a + 90, 1, 38):box(0, 0, 0, .34, .34, 1.7, PAL.pien) end
	for i = 0, 5 do
		local a = i * pi / 3 + .3
		local h = 11 + 4 * sin(fa * (i % 2 + 1) + i * 2.1)
		local x, y, u = cos(a) * 7.4, sin(a) * 7.4, 1.4 * sin(fa + i)
		o:m(x, y, .6, 5, 5, h * .5, PAL.ogien) o:m(x * .84 + u * .5, y * .84, .6 + h * .5, 3.6, 3.6, h * .36, PAL.ogien) o:m(x * .7 + u, y * .7, .6 + h * .86, 2, 2, h * .26, PAL.ogienj)
	end
	for i = 0, 2 do
		local a = i * pi * 2 / 3 + .9
		local h = 21 + 5 * sin(fa * (i % 2 + 1) + i * 1.7)
		local x, y, u = cos(a) * 2.6, sin(a) * 2.6, 1.8 * sin(fa * 2 + i * 2)
		o:m(x, y, 2, 6, 6, h * .42, PAL.ogienj) o:m(x + u * .5, y, 2 + h * .42, 4.6, 4.6, h * .3, i == 1 and PAL.zloto or PAL.ogienj) o:m(x + u, y, 2 + h * .72, 2.8, 2.8, h * .2, PAL.zloto) o:m(x + u * 1.5, y, 2 + h * .92, 1.4, 1.4, h * .14, PAL.blyskj)
	end
	o:m(-1, -4.6, 1.4, 5, 4, 7 + 2 * sin(fa * 2), PAL.blyskj)
	OGI[f] = R.duszek(o, { prog = .55 })
	return OGI[f]
end
-- napis namalowany na desce, która patrzy na -y: litery schodzą w dół razem z deską. Środek dolnego brzegu jest punktem zaczepienia
local DES = {}
local function deska(t, k, kolor)
	if DES[t] then return DES[t] end
	local w, h0 = O.dlN(t, k) + 2, 7 * k + 14
	local b = buffer.create(w * h0 * 4)
	O.naBuforze(b, w, h0, function() O.napisSr(t, 1, h0 // 2, kolor, k, true) end)
	local h = h0 + floor(w * .6) + 1
	local col, z = buffer.create(w * h * 4), buffer.create(w * h)
	for x = 0, w - 1 do
		local g = floor(x * R.KY / R.KX)
		for y = 0, h0 - 1 do
			local q = buffer.readu32(b, (y * w + x) * 4)
			if q ~= 0 then buffer.writeu32(col, ((y + g) * w + x) * 4, q) buffer.writeu8(z, (y + g) * w + x, floor((h0 - 1 - y) / R.KZ * 15.5)) end
		end
	end
	DES[t] = { col = col, z = z, w = w, h = h, ox = -(w // 2), oy = -(floor(w // 2 * R.KY / R.KX) + h0 - 1), pol = h0 / 2 / R.KZ }
	return DES[t]
end
-- x, y = środek przedniej ściany deski, z = środek liter, wielkość pisma, barwa
local NAPISY = { { "ADVENTURE", 9.9, 17, 5.42, 3, PAP }, { "TRAINING", 26, -9.5, 2.55, 2, PAP }, { "SHOP", -5.45, 6.85, .72, 3, c(PAL.czerj) } }
-- sznury z lampkami: od, do (x, y, wysokość), ile lampek; f = 0..5, kołyszą się i mrugają
local SZN = { { -1.3, 12.1, 6.2, 1.2, 15.8, 7.2, 3 }, { 1.2, 15.8, 7.2, 5.6, 17.2, 7.6, 3 }, { -10.2, 6.4, 6.4, -9.5, 12.1, 6.2, 4 }, { 24.8, -9.4, 6.6, 35.4, -8.8, 6.6, 7 } }
local LAM = {}
local KOL = { PAL.swiatlo, PAL.czerj, PAL.zielj, PAL.niebj }
local function lampki(nr, f, q)
	local k = nr * 8 + f
	if LAM[k] then return LAM[k] end
	q = q or SZN[nr]
	local dx, dy = q[4] - q[1], q[5] - q[2]
	local W, dY = floor(abs(dx + dy) * R.KX), -(dx * -1 + dy) * R.KY -- na ekranie: w prawo i w dół
	local L = 8
	local pts, y0, y1 = {}, 1e9, -1e9
	local zwis = 1 + W / 260 + .16 * sin(f / 6 * 2 * pi)
	for i = 0, W do
		local e = i / W
		local z = q[3] + (q[6] - q[3]) * e - 4 * e * (1 - e) * zwis
		local y = floor(dY * e - z * R.KZ)
		pts[i] = { y, z } y0, y1 = min(y0, y), max(y1, y)
	end
	local w, h = W + 2 * L, y1 - y0 + 2 * L + 8
	local s = { col = buffer.create(w * h * 4), z = buffer.create(w * h), w = w, h = h, ox = -L, oy = y0 - L }
	local function pkt(x, y, sz, wy, kol, z) for r = y, y + wy - 1 do for u = x, x + sz - 1 do if u >= 0 and r >= 0 and u < w and r < h then buffer.writeu32(s.col, (r * w + u) * 4, kol) buffer.writeu8(s.z, r * w + u, min(230, floor(z * 15.5))) end end end end
	for i = 0, W do pkt(L + i, pts[i][1] - y0 + L, 1, 2, INK, pts[i][2]) end
	for i = 1, q[7] do
		local p = pts[floor(W * (i - .5) / q[7])]
		local x, y = L + floor(W * (i - .5) / q[7]) + (f % 3 == 1 and 1 or 0), p[1] - y0 + L + 2
		local kol = KOL[(i + nr) % 4 + 1]
		local jas = (i + f) % 3 ~= 0
		pkt(x - 3, y + 1, 7, 6, INK, p[2]) pkt(x - 2, y, 5, 8, INK, p[2]) pkt(x - 1, y - 1, 3, 2, INK, p[2])
		pkt(x - 2, y + 2, 5, 4, c(kol), p[2]) pkt(x - 1, y + 1, 3, 6, c(kol), p[2]) pkt(x - 1, y + 2, jas and 3 or 1, jas and 3 or 1, jas and c(PAL.blyskj) or PAP, p[2])
	end
	LAM[k] = s
	return s
end
Ob.ogien, Ob.deska, Ob.lampki = ogien, deska, lampki -- korzysta z nich też karawana na pustyni
function Ob.zadania(l)
	for f = 0, 7 do table.insert(l, function() ogien(f) end) end
	for i = 1, #SZN do for f = 0, 5 do table.insert(l, function() lampki(i, f) end) end end
	for f = 0, 1 do table.insert(l, function() taxi(f) end) end
end

-- ---------- życie obozu ----------
local g = Random.new(21)
local SWI = {} -- świetliki: miejsce, faza, tempo
for i = 1, 26 do
	local a, r = i * 2.4, 9 + (i * 7) % 11
	SWI[i] = i > 21 and { POLANA[1] + cos(a) * 8, POLANA[2] + sin(a) * 6, g:NextNumber(0, 6), g:NextNumber(.7, 1.3) } or { cos(a) * r * 1.5 - 4, sin(a) * r - 6, g:NextNumber(0, 6), g:NextNumber(.7, 1.3) }
end
function Ob.start(x) G, kot = x, x.kot end
-- Samouczek podaje listę stworów i to, jak postawić kłębek
function Ob.gra(p) P = p end
-- co dziadek mówi w obozie na pytanie, dokąd iść: i = numer ostatniej otwartej krainy leśnej, n = jej nazwa
local DOKAD = {
	"Soft grass, sharp stings. A good place to stretch.", "Keep your paws dry and do not trust the water.", "It is dark there, even at noon. Something watches.", "Do not lick the mushrooms. I did. Twice.", "The oldest trees grow there. They remember everything.",
}
function Ob.dokad(i, n) return `Walk under the big arch and follow the trail.\nIt leads to {n}.\n{DOKAD[i]}` end
local zajeta = false
function Ob.wszedl()
	Ob.taxi.x, Ob.taxi.y, Ob.taxi.tab = Ob.TAXI[1], Ob.TAXI[2], "TAXI TO TOWN"
	if zajeta then return end
	zajeta = true
	-- taksówka stoi na planszy, której malarz jej nie widział
	for x = -41.4, -32.6, .5 do for y = -18.8, -15.2, .5 do buffer.writeu8(O.kolizje, floor((y + 85) * 2) * 340 + floor((x + 85) * 2), 1) end end
end
local sprawdz, iskra = 0, 0
function Ob.krok(dt)
	if abs(Ob.taxi.x - Ob.TAXI[1]) > .05 then Ob.taxi.tab = nil end
	sprawdz -= dt
	if sprawdz <= 0 and P then
		-- kłębki na polanie zawsze są trzy, także u gościa, któremu gospodarz wyczyścił listę stworów
		sprawdz = .6
		for _, q in KULKI do
			local jest = false
			for _, w in P.wrogowie do if w.typ == "kulka" and abs(w.dx - q[1]) + abs(w.dy - q[2]) < .1 then jest = true break end end
			if not jest then P.kulka(q[1], q[2]) end
		end
	end
	-- na polanie treningowej mana szybko wraca, tak jak na dachu
	if (kot.x - POLANA[1]) ^ 2 + (kot.y - POLANA[2]) ^ 2 < POLANA[3] ^ 2 then kot.mp = min(kot.mmp, kot.mp + kot.mmp * .12 * dt) end
end
function Ob.duszki(dodaj, _, czas)
	dodaj(ogien(floor(czas * 9) % 8), { x = Ob.BAZA.ogn[1], y = Ob.BAZA.ogn[2] }, 0)
	for _, q in NAPISY do local s = deska(q[1], q[5], q[6]) dodaj(s, { x = q[2], y = q[3] }, q[4] - s.pol) end
	for i, q in SZN do dodaj(lampki(i, floor(czas * 2.4 + i * 1.7) % 6), { x = q[1], y = q[2] }, 0) end
end
local ISK = { c(PAL.blyskj), c(PAL.ogienj), c(PAL.zloto), c(PAL.ogien) }
local cSWI, cSWJ = c(PAL.zloto), c(PAL.blyskj)
-- dym i iskry nad ogniskiem w (x, y)
function Ob.dym(ekran, czas, x_, y_)
	local X, Y = ekran(x_, y_)
	X -= O.cx Y -= O.cy
	if X > -200 and X < O.FW + 200 and Y > -60 and Y < O.FH + 220 then
		for i = 0, 3 do
			local t = (czas * .22 + i / 4) % 1
			local r = floor(4 + t * 9)
			local x, y = X + floor(t * 34 + sin(t * 6 + i * 2) * 5) - r, Y - 46 - floor(t * 92) - r
			O.wz(x, y, 2 * r, 2 * r, function(q, s) return (q - r + .5) ^ 2 + (s - r + .5) ^ 2 < r * r and (x + q + y + s) % 2 == 0 and (t < .35 or (x + q) % 2 == 0) and (t < .7 or (y + s) % 4 == 0) and PAP or nil end)
		end
		for i = 0, 11 do
			local t = (czas * (.5 + i % 4 * .11) + i * .37) % 1
			local m = t < .55 and 2 or 1
			O.pkt(X + floor(sin(i * 2.3) * 13 + sin(t * 7 + i) * (4 + t * 10)), Y - 18 - floor(t * (58 + i % 3 * 22)), m, m, ISK[(i + floor(t * 3)) % 4 + 1])
		end
	end
end
-- nutki lecą od grającego kota
function Ob.nutki(ekran, czas, x_, y_)
	local nx, ny = ekran(x_, y_)
	nx -= O.cx ny -= O.cy
	for i = 0, 2 do
		local t = (czas * .3 + i / 3) % 1
		if t < .85 then
			local x, y = nx - 20 - floor(t * 26) + floor(sin(t * 9 + i * 2) * 5), ny - 48 - floor(t * 40)
			local k = i == 1 and cSWI or c(PAL.fioletj)
			O.pkt(x - 1, y - 9, 4, 12, INK) O.pkt(x - 5, y - 1, 7, 6, INK) O.pkt(x + 2, y - 9, 5, 5, INK)
			O.pkt(x, y - 8, 2, 10, k) O.pkt(x - 4, y, 5, 4, k) O.pkt(x + 2, y - 8, 4, 2, k)
		end
	end
end
-- pod tabliczkami i dymkami rozmów: dym, iskry, nutki i świetliki
function Ob.napisy(ekran, czas)
	Ob.dym(ekran, czas, Ob.BAZA.ogn[1], Ob.BAZA.ogn[2])
	Ob.nutki(ekran, czas, .7, 1.9)
	for i, q in SWI do
		local f = sin(czas * 1.7 * q[4] + q[3])
		if f > -.1 then
			local x, y = ekran(q[1] + sin(czas * .5 * q[4] + q[3]) * 1.6, q[2] + cos(czas * .37 * q[4] + q[3] * 2) * 1.4)
			x, y = floor(x - O.cx), floor(y - O.cy - (1.5 + sin(czas * .8 + i) * .7) * R.KZ)
			if x > -4 and y > -4 and x < O.FW + 4 and y < O.FH + 4 then
				if f > .45 then O.pkt(x - 1, y, 4, 2, cSWI) O.pkt(x, y - 1, 2, 4, cSWI) end
				O.pkt(x, y, 2, 2, cSWJ)
			end
		end
	end
end
return Ob
