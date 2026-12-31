--!native
--!optimize 2
-- Karawan: baza strefy pustynnej. Kto gdzie siedzi i co mówi, wygląd kotów, wóz z zamykanymi drzwiami i wielbłąd Humphrey, ogień, lampiony i plac treningowy.
-- To, co stoi na stałe (kram, namioty, wodopój, tarcze), jest namalowane na planszy: narzedzia/las/mapa_karawan.py. Okna, rozmowy i podróże prowadzi Miejsca.luau tak samo jak w obozie.
local PAL = require(script.Parent.Paleta)
local R, O, Ms = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Miasto)
local Qu, Ob, Wo = require(script.Parent.Questy), require(script.Parent.Oboz), require(script.Parent.Woz)
local MO = require(script.Parent.Rzeczy).model
local floor, max, min, abs, sin, cos, pi = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi
local Kw = {}
local c = O.c
local INK, PAP = R.INK, R.PAP
local G, kot = nil, nil -- kot, dzwiek, kostka (to samo, co dostają Miejsca)
local P = nil -- z Samouczka: wrogowie i kulka(x, y)

-- ---------- miejsca ----------
Kw.START = { -24, -16 }
Kw.PORTAL = { -20, -13.6 }
Kw.WOZ = { 9, 17.4 } -- gdzie stoi wóz
Kw.PRZYST, Kw.DRZWI = { 9, 12.8 }, { 9, 15 } -- skąd kotek wskakuje i gdzie są drzwi
Kw.CWICZ = { 31, -17 }
Kw.BAZA = { ogn = { 0, -4 }, lada = { -8.4, 8.6 }, brama = { x0 = 5.4, x1 = 12.6, y0 = 10.2, y1 = 11.8 } }
local PLAC, KULKI = { 32.4, -17, 9 }, { { 28.8, -12 }, { 37, -15.4 }, { 30.4, -22.4 } }
O.mgla.karawan = { kol = 28, wier = 21, bok = 4, odk = {}, krok = { O.STOP, O.STOP, O.STOP, O.STOP } }

-- ---------- koty ----------
local function fut(n) return { a = PAL[n], p = PAL[n .. "p"], b = PAL[n .. "b"] } end
local function turban(h, k, kj, kam) h:m(0, .2, 9.8, 17, 15, 2.6, k) h:m(0, .2, 12, 14, 12.4, 2.4, kj) h:m(0, .4, 14.2, 9.6, 8.4, 1.8, k) h:m(-3, -7.4, 10.4, 6, .7, 1.6, kj) h:m(0, -7.8, 10.6, 2.4, .8, 2.6, kam or PAL.zloto) h:m(5.6, 5.6, 6, 3, 2, 5, kj) end
function MO.wachlarz(w) w:m(0, 0, -2, 1, 1, 5, PAL.wieko) for i = -2, 2 do w:at(0, 0, .3, 0, 1, 0, i * 24):m(0, 0, 0, 2.2, .7, 7, i % 2 == 0 and PAL.krem or PAL.pturkusj) end end
function MO.bat(w) w:m(0, 0, -2, 1, 1, 9, PAL.pien) w:m(0, 0, 7, .6, .6, 7, PAL.skoraj) w:m(1.2, 0, 13, 2.4, .6, .8, PAL.skoraj) end
function MO.karta(w) w:m(0, -1, 0, 7, .5, 5.4, PAL.krem) w:m(-1.4, -1.4, 1.4, 2, .2, .8, PAL.czer) w:m(1.2, -1.4, 3, 2.6, .2, .6, PAL.pturkus) end
local function flet(b) local w = b:at(.1, -.5, .5, 0, 1, -38) w:m(0, 0, -4, 1.3, 1.3, 9, PAL.wieko) w:m(0, 0, -5.4, 2.6, 2.6, 2, PAL.zloto) for i = 0, 2 do w:m(0, -.7, -2 + i * 2, .6, .3, .7, PAL.tusz) end end
local KO = Ms.KOTY
KO.k_zaklinacz = { fut = fut("czarny"), stroj = { t = PAL.ppurpura, n = PAL.pindygo, b = PAL.zlotoc, szal = PAL.pturkus }, tulow = function(b) b:m(0, -3, 0, 2, .5, 6, PAL.zloto) flet(b) end, glowa = function(h) turban(h, PAL.pindygo, PAL.pindygoj, PAL.pturkusj) end }
KO.k_skaut = { fut = KO.o_skaut.fut, stroj = { t = PAL.krem, n = PAL.zielc, b = PAL.skora, szal = PAL.czer }, prawa = { m = "patyk" }, tulow = KO.o_skaut.tulow, glowa = function(h) turban(h, PAL.krem, PAL.piasekc, PAL.czer) end }
-- zmarzluchowi z obozu jest teraz za gorąco: mokry ręcznik na głowie i wachlarz
KO.k_upal = { fut = KO.o_koc.fut, stroj = { t = PAL.pturkusj, n = PAL.krem, b = PAL.skora, szal = PAL.pturkus }, prawa = { m = "wachlarz" },
	glowa = function(h) h:m(0, .2, 9.6, 15.4, 13.4, 1.6, PAL.papier) h:m(0, .3, 11.2, 12, 10, 1.4, PAL.papier) for q = -1, 1, 2 do h:m(q * 7.6, .6, 4.4, 1.4, 9, 6, PAL.papier) h:m(q * 7.7, .6, 5.4, 1.4, 9.2, 1, PAL.niebj) end h:m(4.4, -6.9, 7.4, 1.4, .5, 2, PAL.niebj) end }
-- przewodniczka z szlaku: teraz prowadzi wielbłądy
KO.k_szlak = { fut = KO.o_szlak.fut, stroj = { t = PAL.pterak, n = PAL.buryp, b = PAL.skora, szal = PAL.pturkus }, prawa = { m = "bat" }, tulow = KO.o_szlak.tulow, glowa = function(h) turban(h, PAL.pturkus, PAL.pturkusj) h:m(6.4, -2, 13, 1, 2.4, 5.4, PAL.papier) end }
KO.k_ryby = { fut = KO.o_ryby.fut, stroj = { t = PAL.krem, n = PAL.niebc, b = PAL.zielc, szal = PAL.czerj }, prawa = { m = "wedka" }, tulow = KO.o_ryby.tulow, glowa = KO.o_ryby.glowa }
KO.k_gwiazdy = { fut = fut("popiel"), stroj = { t = PAL.pindygo, n = PAL.ppurpura, b = PAL.latarnia, szal = PAL.zloto }, prawa = { m = "karta" }, tulow = function(b) for _, q in { { -3, 4 }, { 2.6, 5.4 }, { 1, 1.6 }, { -2, 0 } } do b:m(q[1], -3, q[2], 1, .5, 1, PAL.zloto) end end,
	glowa = function(h) h:m(0, .2, 10, 16, 14, 1.4, PAL.pindygo) for i = 0, 4 do h:m(i * .5, .4, 11.4 + i * 2.4, 11 - i * 2.2, 10 - i * 2, 2.6, i % 2 == 0 and PAL.pindygo or PAL.pindygoj) end h:m(0, -5.2, 13, 2, .6, 2, PAL.zloto) for q = -1, 1, 2 do h:m(q * 3.2, -6.9, 4.4, 3.8, .5, 3.4, PAL.zlotoc) h:m(q * 3.2, -7.1, 5, 2.6, .5, 2.2, PAL.szybaj) end end }
KO.k_maly = { fut = KO.o_maly.fut, stroj = { t = PAL.pturkus, n = PAL.skora, b = PAL.buryp, szal = PAL.krem }, glowa = function(h) h:m(0, .2, 10, 14, 12, 2.2, PAL.krem) h:m(0, .3, 12.2, 9, 8, 1.6, PAL.krem) h:m(0, 6.4, 3, 12, 1, 8, PAL.krem) h:m(0, .2, 10, 14.3, 12.3, .8, PAL.czer) end }

-- ---------- co stoi w karawanie ----------
Kw.dx, Kw.otw, Kw.bieg = 0, 1, 0 -- o ile wóz odjechał, jak otwarte są drzwi 0..1, jak długo już jedzie
local TX, TY = -15.4, -5 -- latający dywan zaklinacza
Kw.OB = {
	{ id = "k_stash", x = -10.8, y = -10.4, z = 0, st = { -8.6, -11 }, tab = "STASH", ik = "karton", kol = PAL.karton, wz = 2.4, okno = "skryt", karton = true, stoi = true, blok = true },
	{ id = "k_sklep", kot = "sklep", x = -8.4, y = 10.95, z = 0, rot = 28, st = { -8.4, 5.8 }, tab = "SHOPKEEPER", ik = "zl", kol = PAL.guzik, wz = 3.7, sklep = "sklep", mowi = { "Same dumpster,\nmuch more sand.", "I followed you across a desert.\nThe least you can do is shop.", "Water? Ten gold.\nSand? Free with every sword." } },
	{ id = "k_zaklinacz", kot = "k_zaklinacz", x = TX, y = TY, z = 1.2, rot = 30, st = { -13.6, -8 }, siedzi = true, gra = true, tab = "ENCHANTER", ik = "czar", kol = PAL.fiolet, wz = 4, sklep = "zaklinacz", mowi = { "The carpet flies.\nThe tent does not. I tried.", "Hot sand, cold magic.\nThe brew never had it so good.", "I play for the snakes.\nThey tip better than cats." } },
	{ id = "k_brama", x = 9, y = 14.4, z = 6.9, st = { 9, 12 }, szyld = { 5.05, 12.95, 6.8, 8.7 }, okno = "mapa", woz = true },
	{ id = "k_quest", kot = "quest", x = 1.8, y = 12.4, z = 0, rot = 40, st = { 1.6, 9.9 }, tab = "QUESTS", ik = "zadanie", kol = PAL.zlotoc, wz = 3.9, okno = "quest", mowi = Qu.mowi },
	{ id = "k_skaut", kot = "k_skaut", x = -3.6, y = -.2, z = .36, rot = 45, st = { -5.6, -2 }, siedzi = true, mowi = { "Cactus on a stick.\nDo not ask how I hold it.", "My compass points at dinner.\nI trust it completely.", "New badge: SAND EVERYWHERE.\nEverybody got one." } },
	{ id = "k_upal", kot = "k_upal", x = 5.7, y = -2.3, z = .36, rot = 0, st = { 5.6, -5 }, siedzi = true, mowi = { "I complained about the cold.\nI take it all back.", "Day one: hot.\nDay two: also hot.", "If you find snow out there,\nbring me a bowl." } },
	{ id = "k_szlak", kot = "k_szlak", x = 18.6, y = 12.2, z = 0, rot = 30, st = { 16.8, 10.8 }, mowi = { "The door closes, Humphrey walks,\nand you are there. Simple.", "Humphrey knows every dune.\nHe just does not care.", "Five lands past this road.\nThe last one has a door in time." } },
	{ id = "k_humph", x = 19.8, y = 17.4, z = 0, st = { 21.6, 14.6 }, tab = "HUMPHREY", ik = "zadanie", kol = PAL.kwielc, wz = 8, wielb = true, mowi = { "*chews slowly*", "*chews, but louder*", "*looks at you*\n*looks away*\n*chews*" } },
	{ id = "k_spioch", kot = "o_spioch", x = 17.3, y = -4.6, z = 2.5, rot = 45, st = { 14.8, -6.6 }, siedzi = true, spi = true, mowi = { "Zzz... it's soft...\nZzz... it's breathing...", "Zzz... two humps... one nap...", "Zzz... wake me when\nthe sand is over..." } },
	{ id = "k_ryby", kot = "k_ryby", x = -9.4, y = -21.4, z = .42, rot = 0, st = { -8.8, -18.8 }, siedzi = true, mowi = { "One puddle in the whole desert.\nI found it in five minutes.", "Caught a sandal.\nThat is almost a fish.", "The fish here are shy.\nOr imaginary." } },
	{ id = "k_gwiazdy", kot = "k_gwiazdy", x = 12.4, y = -11.2, z = 0, rot = 20, st = { 11.4, -13.6 }, mowi = { "Three stars went out last night.\nStars do not do that.", "Somebody out there\nis pulling on time itself.", "See that dark spot?\nIt has ears." } },
	{ id = "k_maly", kot = "k_maly", x = 3, y = -15, z = 0, rot = 0, biega = { 3, -15, 3.3 }, k = .72, mowi = { "I'm a camel! Ptooey!", "This sandbox is HUGE!", "Is the pyramid haunted?\nPlease say yes!" } },
}

-- ---------- obrazki ----------
-- x, y = środek przedniej ściany deski, z = środek liter, wielkość pisma, barwa
local SZYLD = { "ADVENTURE", 8.9, 14.36, 7.75, 3, PAP }
local NAPISY = { { "TRAINING", 26, -8.6, 2.55, 2, PAP }, { "SHOP", -8.45, 7.44, .64, 3, c(PAL.ppurpura) } }
local SZN = { { -16.6, 14.4, 6.9, -12.5, 12.9, 6.5, 3 }, { -4.3, 12.9, 6.5, -3.6, 6.4, 6.9, 4 }, { -14.6, 3.2, 6.9, -12.5, 9.4, 5.6, 4 }, { 24, -7.6, 6.7, 37, -6.4, 6.7, 7 } }
local DYW = {}
local function dywan(f)
	if DYW[f] then return DYW[f] end
	local o = R.model(12, 1)
	for i = -4, 4 do
		local z = sin(i * .8 + f * pi / 4) * .14
		o:box(i * .56, 0, z, .57, 3.4, .16, PAL.zloto) o:box(i * .56, 0, z + .16, .57, 3, .05, abs(i) == 4 and PAL.ppurpura or abs(i) == 3 and PAL.pturkus or PAL.ppurpura) o:box(i * .56, 0, z + .2, .57, 1.7, .04, abs(i) < 3 and PAL.pindygo or PAL.pturkus)
		if abs(i) == 4 then for q = -3, 3 do o:box(i * .56 + (i > 0 and .42 or -.42), q * .46, z, .4, .16, .1, PAL.krem) end end
	end
	DYW[f] = R.duszek(o, { prog = .4 })
	return DYW[f]
end
function Kw.zadania(l)
	for f = 0, 7 do table.insert(l, function() Ob.ogien(f) end) table.insert(l, function() dywan(f) end) table.insert(l, function() Wo.wielblad(0, f) end) end
	for i = 1, #SZN do for f = 0, 5 do table.insert(l, function() Ob.lampki(20 + i, f, SZN[i]) end) end end
	for f = -2, -1 do table.insert(l, function() Wo.wielblad(0, f) end) end
	for d = 0, 4 do table.insert(l, function() Wo.woz(0, d, 0) end) end
	for f = 1, 3 do table.insert(l, function() Wo.woz(0, 0, f) end) end
	for f = 0, 3 do table.insert(l, function() Wo.woz(45, 0, f) end) end
	for f = 0, 7 do table.insert(l, function() Wo.wielblad(45, f) end) end
end

-- ---------- życie bazy ----------
local g = Random.new(23)
local PYL = {} -- piasek niesiony wiatrem
for i = 1, 30 do PYL[i] = { g:NextNumber(-50, 50), g:NextNumber(-36, 34), g:NextNumber(0, 9), g:NextNumber(.7, 1.4) } end
function Kw.start(x) G, kot = x, x.kot end
function Kw.gra(p) P = p end
-- co dziadek mówi w karawanie na pytanie, dokąd iść: i = numer krainy pustyni, n = jej nazwa
local DOKAD = {
	"The dunes there hum at night. Something big hums back.", "Do not believe your eyes there. Or the free snacks.", "Look up. Then look up again. Then run.", "The sun melted that city into glass. Walk softly.", "The tomb of the FIRST CAT. Three crystals open its gate.\nGrimalkin wants what is behind it. Be faster.",
}
function Kw.dokad(i, n) return `Step into the wagon and pick a place on the map.\nHumphrey will take you to {n}.\n{DOKAD[i]}` end
local zajeta = false
local function zajmij(x0, x1, y0, y1) for x = x0, x1, .5 do for y = y0, y1, .5 do buffer.writeu8(O.kolizje, floor((y + 85) * 2) * 340 + floor((x + 85) * 2), 1) end end end
function Kw.wszedl()
	Kw.dx, Kw.otw, Kw.bieg = 0, 1, 0
	if zajeta then return end
	zajeta = true
	-- wóz i wielbłąd stoją na planszy, której malarz ich nie widział
	zajmij(3.4, 15.4, 14.2, 20.4) zajmij(17.2, 24, 16.2, 18.6)
end
local sprawdz = 0
function Kw.krok(dt, czas)
	local jedzie = abs(Kw.dx) > .02
	for _, o in Kw.OB do if o.id == "k_zaklinacz" then o.z = 1.2 + sin(czas * 1.5) * .14 elseif o.wielb then o.tab = not jedzie and "HUMPHREY" or nil o.x = 19.8 + Kw.dx elseif o.woz then o.nie = jedzie end end
	sprawdz -= dt
	if sprawdz <= 0 and P then
		sprawdz = .6
		for _, q in KULKI do
			local jest = false
			for _, w in P.wrogowie do if w.typ == "kulka" and abs(w.dx - q[1]) + abs(w.dy - q[2]) < .1 then jest = true break end end
			if not jest then P.kulka(q[1], q[2]) end
		end
	end
	if (kot.x - PLAC[1]) ^ 2 + (kot.y - PLAC[2]) ^ 2 < PLAC[3] ^ 2 then kot.mp = min(kot.mmp, kot.mp + kot.mmp * .12 * dt) end
	-- kurz spod kół
	if jedzie and g:NextNumber() < dt * 40 then G.kostka(Kw.WOZ[1] + Kw.dx + g:NextNumber(-5, 5), Kw.WOZ[2] - 2.6, .2, ({ PAL.kpiasek, PAL.kkolej, PAL.krem })[g:NextInteger(1, 3)], 3) end
end
function Kw.duszki(dodaj, _, czas)
	dodaj(Ob.ogien(floor(czas * 9) % 8), { x = Kw.BAZA.ogn[1], y = Kw.BAZA.ogn[2] }, 0)
	for _, q in NAPISY do local s = Ob.deska(q[1], q[5], q[6]) dodaj(s, { x = q[2], y = q[3] }, q[4] - s.pol) end
	for i, q in SZN do dodaj(Ob.lampki(20 + i, floor(czas * 2.4 + i * 1.7) % 6, q), { x = q[1], y = q[2] }, 0) end
	dodaj(dywan(floor(czas * 6) % 8), { x = TX + .1, y = TY + .1 }, .95 + sin(czas * 1.5) * .14)
	local dx = Kw.dx
	local jedzie = abs(dx) > .02
	local pod = jedzie and abs(sin(dx * 2.2)) * .12 or 0
	dodaj(Wo.woz(0, floor(Kw.otw * 4 + .5), floor(dx * 5) % 4), { x = Kw.WOZ[1] + dx, y = Kw.WOZ[2] }, pod)
	local s = Ob.deska(SZYLD[1], SZYLD[5], SZYLD[6]) dodaj(s, { x = SZYLD[2] + dx, y = SZYLD[3] }, SZYLD[4] - s.pol + pod)
	dodaj(Wo.wielblad(0, jedzie and floor(dx * 2.4) % 8 or czas % 5 < 2.4 and czas % .5 < .25 and -2 or -1), { x = 19.8 + dx, y = Kw.WOZ[2] }, 0)
end
local cPYL = { c(PAL.krem), c(PAL.ppiasekj) }
function Kw.napisy(ekran, czas)
	Ob.dym(ekran, czas, Kw.BAZA.ogn[1], Kw.BAZA.ogn[2])
	Ob.nutki(ekran, czas, TX, TY)
	for i, q in PYL do
		local t = (czas * .16 * q[4] + q[3]) % 1
		local x, y = ekran(q[1] + t * 9, q[2] + sin(t * 5 + i) * .6)
		x, y = floor(x - O.cx), floor(y - O.cy - (.6 + i % 3 * .4) * R.KZ)
		if t > .08 and t < .92 and x > -8 and y > -4 and x < O.FW + 4 and y < O.FH + 4 then O.pkt(x, y, 3 + i % 4 * 2, 1, cPYL[i % 2 + 1]) end
	end
end

-- ---------- jazda przez ekran (Tlo.luau) ----------
-- t = czas, d = droga w pikselach, x, y = gdzie stoi wóz, jedzie, dr = drzwi 0..1
function Kw.jazda(t, d, x, y, jedzie, dr)
	local pod = jedzie and floor(abs(sin(d / 26)) * 2.6) or 0
	for r = 0, 18 do local s = floor(150 * math.sqrt(1 - ((r - 9) / 10) ^ 2)) O.pkt(x - s, y - 7 + r, 2 * s, 1, c(PAL.kkolej)) end
	local w = Wo.wielblad(45, jedzie and floor(d / 17) % 8 or t % .5 < .25 and -2 or -1)
	O.plat(w, x + 214 + w.ox, y + w.oy)
	local z = Wo.woz(45, floor(dr * 4 + .5), jedzie and floor(d / 9) % 4 or 0)
	O.plat(z, x + z.ox, y + z.oy - pod)
	O.napisSr("ADVENTURE", x + 1, y - 95, PAP, 2)
	if jedzie then for i = 0, 5 do local e = (t * 1.9 + i / 6) % 1 local r = floor(3 + e * 9) O.wz(x - 96 - floor(e * 90) + i % 2 * 150 - r, y - 4 - floor(e * 16) - r, 2 * r, 2 * r, function(q, s) return (q - r + .5) ^ 2 + (s - r + .5) ^ 2 < r * r and (q + s) % 2 == 0 and (e < .6 or q % 2 == 0) and PAP or nil end) end end
end
return Kw
