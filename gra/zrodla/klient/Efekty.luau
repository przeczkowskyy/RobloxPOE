--!native
--!optimize 2
-- Efekty na kotku gracza: podpalenie, trucizna, mróz, zamrożenie, lepkość, korzenie, ogłuszenie. Nakładają je ciosy potworów (pole ef) i moce elit.
-- Reszta gry woła tylko Ef.daj(nazwa, moc), a główna pętla Ef.krok i rysowanie. Obrażenia są częścią życia kotka, więc tak samo dotkliwe na każdym poziomie.
local PAL = require(script.Parent.Paleta)
local R, O, M = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Modele)
local Zn = require(script.Parent.Znaki)
local Ef = {}
local min, max, floor, ceil, sin, cos, pi = math.min, math.max, math.floor, math.ceil, math.sin, math.cos, math.pi
local g = Random.new()
local G, kot = nil, nil -- kot, rani(ile, barwa), odp(żywioł) = procent odporności, red() = ile obrażeń zatrzymuje pancerz (0..1), kostka, dzwiek, napis, krag
-- dl = ile trwa, cz = jaką część życia zabiera na sekundę jeden stos, wolno = ile zostaje z biegu, maks = ile stosów, stoi = nie chodzi, sztyw = nic nie może,
-- zryw = przewrót zrywa, zyw = która odporność pomaga, zn = znak nad głową, n = napis, kol = barwy
Ef.T = {
	ogien = { n = "BURNING", dl = 3, cz = .032, maks = 3, zyw = "ogien", zn = "ogien", kol = { PAL.ogien, PAL.ogienj, PAL.zloto } },
	jad = { n = "POISONED", dl = 6, cz = .015, maks = 4, zn = "ejad", kol = { PAL.szlamj, PAL.szlam, PAL.zielj } },
	mroz = { n = "CHILLED", dl = 2.6, wolno = .68, maks = 3, zyw = "zimno", zn = "zimno", kol = { PAL.zimnoj, PAL.papier, PAL.zimno } }, -- trzeci stos zamraża
	lod = { n = "FROZEN", dl = 1, stoi = true, sztyw = true, zyw = "zimno", zn = "elod", kol = { PAL.zimnoj, PAL.papier, PAL.zimno } },
	lep = { n = "STUCK", dl = 2, wolno = .5, zryw = true, zn = "elep", kol = { PAL.krem, PAL.papier, PAL.skoraj } },
	korzen = { n = "ROOTED", dl = 1.4, stoi = true, zryw = true, zn = "ekorzen", kol = { PAL.mechj, PAL.mech, PAL.skrzynia } },
	oglusz = { n = "DAZED", dl = .7, stoi = true, sztyw = true, zyw = "blysk", zn = "eoglusz", kol = { PAL.zloto, PAL.papier, PAL.blyskj } },
}
Ef.LISTA = { "lod", "oglusz", "korzen", "lep", "ogien", "jad", "mroz" } -- kolejność znaków nad głową; numerami z tej listy idą do innych graczy
local STOS = { 1, 1.6, 2.1, 2.5 } -- ile razy mocniej przy tylu stosach: kolejne dokładają coraz mniej
local WOLNE, WOLNEK = 3, 1.6 -- po zamrożeniu i ogłuszeniu, a także po korzeniach: chwila, w której nie da się przytrzymać znowu
Ef.l = {} -- [nazwa] = { t = ile jeszcze, dl = z ilu, s = stosy, moc, r = ułamek obrażeń, tk = do następnej rany }
Ef.odp, Ef.odpK = 0, 0
local nap = {} -- kiedy ostatnio był napis z tą nazwą, żeby aura nie krzyczała co chwilę
local zeg = 0
function Ef.start(x) G = x kot = x.kot end
function Ef.czysc() table.clear(Ef.l) Ef.odp, Ef.odpK = 0, 0 if kot then kot.sztyw = nil end end
local function odpor(t) return t.zyw and G.odp and math.clamp(G.odp(t.zyw), -50, 75) / 100 or 0 end
-- nakłada efekt; moc = jak groźny (zwykle mo potwora), naj = do ilu stosów wolno dołożyć temu, kto nakłada (bez tego do pełna)
function Ef.daj(id, moc, naj)
	local t = Ef.T[id]
	if not t or not kot or kot.hp <= 0 or kot.scena then return end
	if t.sztyw and Ef.odp > 0 or id == "korzen" and Ef.odpK > 0 then return end
	local e, nowy = Ef.l[id], false
	if not e then
		if (id == "mroz" or id == "korzen") and Ef.l.lod then return end
		e = { s = 0, moc = 1, t = 0, tk = .5, r = 0, od = zeg } Ef.l[id] = e nowy = true
	end
	if e.s < min(t.maks or 1, naj or 9) then e.s += 1 end
	e.moc = max(e.moc, type(moc) == "number" and moc == moc and moc or 1)
	e.dl = t.dl * (t.sztyw and 1 - .5 * max(0, odpor(t)) or 1) e.t = max(e.t, e.dl)
	if id == "mroz" and e.s >= 3 then
		if Ef.odp > 0 then e.s = 2 else Ef.l.mroz = nil Ef.daj("lod", moc) return end
	end
	if t.sztyw then
		Ef.odp = e.dl + WOLNE
		if kot.anim == "tnie" or kot.anim == "idzie" then kot.anim, kot.t, kot.nast = "stoi", 0, false end
		kot.blok = false
	elseif id == "korzen" then Ef.odpK = e.dl + WOLNEK end
	if not nowy then return end
	if zeg - (nap[id] or -9) > 3.5 then nap[id] = zeg G.napis(t.n, t.kol[1]) end
	if id == "lod" then
		G.dzwiek("lod", 1, 1.15) G.krag(kot.x, kot.y, 1.7, .35, O.c(PAL.zimno))
		for _ = 1, 14 do G.kostka(kot.x, kot.y, g:NextNumber(.2, 2.4), t.kol[g:NextInteger(1, 3)], 4.5, .28) end
	elseif id == "ogien" then G.dzwiek("ogien", .5, 1.3) elseif id == "jad" then G.dzwiek("mikstura", .6, .6) elseif id == "korzen" then G.dzwiek("szur", .9, .7) elseif id == "lep" then G.dzwiek("szmata", .8, .8) elseif id == "oglusz" then G.dzwiek("blokz", .7, .7) elseif id == "mroz" then G.dzwiek("lod", .4, 1.7) end
end
function Ef.ma(id) return Ef.l[id] ~= nil end
-- który efekt widać najbardziej (numer z Ef.LISTA, 0 = żaden): tyle wiedzą o kotku inni gracze
function Ef.glowny() for i, id in Ef.LISTA do if Ef.l[id] then return i end end return 0 end
local cT = {}
local function barwa(id) cT[id] = cT[id] or O.c(Ef.T[id].kol[1]) return cT[id] end
local TON = { "ogien", "jad", "mroz" }
-- barwa kropek na kotku (nil = żadna); nr = efekt innego kota
function Ef.ton(nr)
	if type(nr) == "number" then local id = Ef.LISTA[nr] return (id == "lod" or table.find(TON, id)) and barwa(id) or nil end
	for _, id in TON do if Ef.l[id] then return barwa(id) end end
	return nil
end
-- co klatkę; zryw = kotek się turla; oddaje, ile zostaje z szybkości biegu
function Ef.krok(dt, zryw)
	zeg += dt
	Ef.odp, Ef.odpK = max(0, Ef.odp - dt), max(0, Ef.odpK - dt)
	local w, sztyw = 1, nil
	for id, e in Ef.l do
		local t = Ef.T[id]
		e.t -= dt
		if e.t <= 0 or zryw and t.zryw or kot.hp <= 0 then
			Ef.l[id] = nil
			-- przewrót rozrywa pnącza i bandaże, a lód pęka sam
			local n = id == "lod" and 16 or e.t > 0 and kot.hp > 0 and 12 or 0
			if n > 0 then G.dzwiek(id == "lod" and "rozbicie" or "szmata", .6, 1.3) for _ = 1, n do G.kostka(kot.x + g:NextNumber(-.6, .6), kot.y + g:NextNumber(-.6, .6), g:NextNumber(.1, id == "lod" and 2.4 or 1), t.kol[g:NextInteger(1, 3)], 5, .26) end end
			continue
		end
		if t.cz then
			-- co pół sekundy zabiera część życia; żywioł w połowie zatrzymuje pancerz, a w połowie odporność, na truciznę pancerz działa słabo
			e.tk -= dt
			if e.tk <= 0 then
				e.tk += .5
				local red, odp = G.red and G.red() or 0, odpor(t)
				e.r += kot.mhp * t.cz * .5 * STOS[e.s] * math.clamp(.88 + .06 * e.moc, .9, 1.2) * (t.zyw and .5 * (1 - red) + .5 * (1 - odp) or 1 - .4 * red)
				if e.r >= 1 then local n = floor(e.r) e.r -= n G.rani(n, t.kol[1]) end
			end
		end
		if t.stoi then w = 0 elseif t.wolno then w = min(w, t.wolno + (1 - t.wolno) * .6 * max(0, odpor(t))) end
		if t.sztyw then sztyw = true end
		if id ~= "lod" and g:NextNumber() < dt * (3 + 3 * e.s) then G.kostka(kot.x + g:NextNumber(-.5, .5), kot.y + g:NextNumber(-.5, .5), g:NextNumber(.1, 2), t.kol[g:NextInteger(1, #t.kol)], 1.4, .2) end
	end
	kot.sztyw = sztyw
	if w == 0 and not zryw then local h = math.exp(-16 * dt) kot.vx *= h kot.vy *= h end -- bez tego kotek jechałby dalej rozpędem
	if Ef.l.lod then kot.mig = 0 end -- bryła lodu nie mruga po ciosie
	return w
end

-- ---------- wygląd ----------
Zn.ejad = { f = { PAL.szlam, PAL.szlamj, PAL.papier }, w = ".....1...../....121..../....121..../...12221.../..1222221../.122222221./12322222221/12332222221/12222222221/.122222221./..1111111.." }
Zn.elod = { f = { PAL.zimno, PAL.zimnoj, PAL.papier }, w = ".1111111111/13333332221/13222222221/13222322221/13223222321/13222223221/13222232221/12222222221/12222222211/12222222111/11111111111" }
Zn.elep = { f = { PAL.skoraj, PAL.krem, PAL.papier }, w = "...11111.../..1222221../.122333221./12231113221/12311111321/12311.11321/12311111321/12231113221/.1223332222/..122222222/...11112222" }
Zn.ekorzen = { f = { PAL.mech, PAL.mechj, PAL.skrzynia }, w = "..1.....1../.121...121./.122...221./..121.121../...12121.../....323..../...32.23.../..32...23../.32.121.23./.32..1..23./33.......33" }
Zn.eoglusz = { f = { PAL.zloto, PAL.papier, PAL.zlotoc }, w = ".....1...../.....1...../....121..../....121..../11112221111/.122222221./..1222221../...12221.../..1221221../.121...121./.1.......1." }
-- bąbel trucizny, f = 0..3 (rośnie i pęka)
function Ef.babel(f)
	local o = R.model(45, 1)
	local k = ({ .22, .32, .4, .46 })[f + 1]
	if f < 3 then o:box(0, 0, 0, k, k, k, PAL.szlamj) o:box(-k * .3, -k * .52, k * .5, k * .3, .06, k * .3, PAL.papier) else for i = 0, 3 do local a = i * pi / 2 + .4 o:box(cos(a) * .3, sin(a) * .3, .1 + i % 2 * .2, .14, .14, .14, PAL.szlamj) end end
	return R.duszek(o, { prog = 1, cien = false })
end
-- pnącza oplatające łapy; f = 0..3, jak wysoko już wyrosły
function Ef.pnacza(f)
	local o = R.model(0, 1)
	local n = 5 + f * 2
	for q = 0, 2 do
		for i = 0, n do
			local a = q * 2.1 + i * .42
			local r = .92 - i * .022
			local s = o:at(cos(a) * r, sin(a) * r, i * .13, math.deg(a), 1, 0, 0)
			s:box(0, 0, 0, .24, .46, .22, i % 3 == 0 and PAL.skrzynia or PAL.mech)
			if i % 3 == 1 then s:box(.16, 0, .16, .3, .26, .12, PAL.mechj) elseif i % 4 == 2 then s:box(.14, 0, .1, .1, .1, .22, PAL.krem) end
		end
	end
	for i = 0, 5 do local a = i * pi / 3 + .3 o:box(cos(a) * 1.05, sin(a) * 1.05, 0, .5, .5, .16, i % 2 == 0 and PAL.skala or PAL.skrzynia) end
	return R.duszek(o, { prog = .5, cien = false })
end
-- lepkie bandaże na łapach
function Ef.wstegi(f)
	local o = R.model(f * 9, 1)
	for q = 0, 1 do for i = 0, 9 do
		local a = i * pi / 5 + q * .3
		o:at(cos(a) * .74, sin(a) * .74, .12 + q * .36 + sin(a + q) * .08, math.deg(a)):box(0, 0, 0, .12, .5, .22, (i + q) % 4 == 0 and PAL.skoraj or i % 2 == 0 and PAL.papier or PAL.krem)
	end end
	o:at(.7, -.5, .02, 30):box(0, 0, 0, .9, .24, .08, PAL.krem) o:at(-.5, -.8, .02, -50):box(0, 0, 0, .8, .24, .08, PAL.papier)
	return R.duszek(o, { prog = .4, cien = false })
end
-- kotek zamknięty w lodzie: rzeźba z klatki, w której zamarzł
function Ef.obrazek(s)
	local e = Ef.l.lod
	if not e or not s or kot.anim == "skill" or kot.anim == "zryw" then return s end
	if not e.rz then e.rz = R.rzezba(s, 0, 1) end
	return e.rz
end
local PLO = { { 1.35, .5, .15 }, { -1.35, .4, .05 }, { -.2, 1.5, 0 }, { 1.2, -.3, 1.1 }, { -1.1, -.2, 1.3 } } -- gdzie palą się płomyki: w bok, w przód, wysokość
-- płomyki, kryształy, bąble, pnącza, bandaże i gwiazdki wokół kotka
function Ef.duszki(dodaj, duszek, czas)
	if not next(Ef.l) or kot.hp <= 0 or kot.scena then return end
	local x, y, z, l = kot.x, kot.y, kot.zz, Ef.l
	if l.ogien then
		for i = 1, min(#PLO, 2 * l.ogien.s) do
			local q, f, k = PLO[i], floor(czas * 13 + i * 2.7) % 8, i % 2 == 0 and .56 or .72
			dodaj(duszek(`pl{f}{k}`, M.plomyk, f, k), { x = x + (q[1] + q[2]) * .42, y = y + (q[1] - q[2]) * .42 }, z + q[3])
		end
	end
	if l.lod or l.mroz then
		-- im bliżej zamrożenia, tym więcej kryształów wokół łap
		local n, k = l.lod and 7 or 1 + 2 * l.mroz.s, l.lod and .85 or .34 + .12 * l.mroz.s
		for i = 1, n do local a = i * 2 * pi / n + .4 dodaj(duszek(`ko{i % 4}{k}`, M.kolec, i % 4, k), { x = x + cos(a) * .85, y = y + sin(a) * .85 }, 0) end
	end
	if l.jad then
		for i = 1, 2 + l.jad.s do
			local t = (czas * 1.1 + i * .37) % 1
			local a = i * 2.4 + floor(czas * 1.1 + i * .37)
			local f = t > .88 and 3 or floor(t * 3.3)
			dodaj(duszek("efb" .. f, Ef.babel, f), { x = x + cos(a) * .65, y = y + sin(a) * .65 }, z + .3 + t * 2.6)
		end
	end
	if l.korzen then local f = min(3, floor((zeg - l.korzen.od) / .06)) dodaj(duszek("efk" .. f, Ef.pnacza, f), kot, 0) end
	if l.lep then local f = floor(czas * 5) % 2 dodaj(duszek("efw" .. f, Ef.wstegi, f), kot, 0) end
	if l.oglusz then
		for i = 0, 2 do local a = czas * 6 + i * 2.094 dodaj(duszek(`efg{i}`, R.gwiazda, i * 2, .62), { x = x + cos(a) * .8, y = y + sin(a) * .8 }, z + 1.75 + sin(a * 2) * .1) end
	end
end
-- plama pod łapami: od czego teraz boli
function Ef.podloga(ekran, czas)
	if not next(Ef.l) or kot.hp <= 0 then return end
	for _, id in Ef.LISTA do
		if Ef.l[id] then local X, Y = ekran(kot.x, kot.y) O.pierscien(X, Y, 1.05 + floor(sin(czas * 7) * 1.5 + .5) * .06, Ef.l[id].t / Ef.l[id].dl * .9, barwa(id)) return end
	end
end
-- znaki nad głową: który efekt, ile stosów i ile jeszcze potrwa; X, Y = łapy kotka na ekranie
local TLO = O.c(PAL.pasekc)
function Ef.rysuj(X, Y, czas)
	if not next(Ef.l) or kot.hp <= 0 or kot.scena then return end
	local n = 0
	for _, id in Ef.LISTA do if Ef.l[id] then n += 1 end end
	local Y0 = Y
	Y -= 80 + floor(kot.zz * R.KZ) + (kot.nab and 16 or 0)
	local x, zryw = X - n * 9 + 2, false
	for _, id in Ef.LISTA do
		local e = Ef.l[id]
		if e then
			local t = Ef.T[id]
			local k, s = barwa(id), O.znakS(t.zn)
			O.pkt(x - 2, Y - 2, 17, 23, R.INK) O.pkt(x - 1, Y - 1, 15, 15, TLO)
			if e.t > min(.6, e.dl * .3) or czas % .2 < .13 then O.plat(s, x, Y) end
			O.pkt(x - 1, Y + 16, 15, 3, TLO) O.pkt(x - 1, Y + 16, ceil(15 * math.clamp(e.t / e.dl, 0, 1)), 3, k)
			if e.s > 1 then O.napis(tostring(e.s), x + 13, Y + 5, R.PAP, 1) end
			zryw = zryw or t.zryw
			x += 18
		end
	end
	-- to, co zrywa przewrót, mówi o tym wprost
	if zryw and czas % .5 < .34 then O.napis("ROLL!", X, Y0 + 10, R.PAP, 2) end
end
return Ef
