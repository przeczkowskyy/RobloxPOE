--!native
--!optimize 2
-- Miasto z boiskiem, poziom 2: PLUMED STEPS. Wiszące ogrody nad miastem: schodkowe tarasy z trawą, turkusowe murki, kwiaty, sadzawki, różowe popołudnie. Nowy potwór: STEP INSTRUCTOR (żywe schody). Boss: Azt3p2b.luau. Czego tu nie ma, bierze się z Azt3.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na, Bo = require(script.Parent.Azt1n), require(script.Parent.Azt3p2b)
local L = { RU = {}, T = Bo.T, POC = Bo.POC, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC, STANY = Bo.STANY }
local sin, cos, abs, floor, min, max, pi, sqrt = math.sin, math.cos, math.abs, math.floor, math.min, math.max, math.pi, math.sqrt
local INK, PAP, ZL = PAL.tusz, PAL.papier, PAL.zloto
local kr = Na.kr
L.N, L.MO, L.WAGA = "PLUMED STEPS", 7.42, { 12, 3.8 }
L.BOSS, L.WEJ = "a3huitz", "weighs less than his hat. never says so twice"
L.RADA = "Every flower he drinks makes him faster. Cut all four and he runs out of fuel."

-- ---------- żywe schody. an: stoi 4 (przestępuje z nogi na nogę), idzie 8 (wysokie kolana), tupie 2, dyszy 2 (siadł na własnym stopniu) ----------
function L.schod(rot, an, f)
	local o = R.model(rot, 1.75) local K, KJ, KC, KR = PAL.a3kam, PAL.a3kamj, PAL.a3kamc, PAL.a3kre
	local z, bok, prze, l, p, rl, rp, usta = .34, 0, 0, 0, 0, 30, 30, 0
	if an == "stoi" then local q = f / 4 * 2 * pi z += abs(sin(q)) * .05 bok = sin(q) * 5 l, p = max(0, sin(q)) * 3, max(0, -sin(q)) * 3 rl, rp = 100, 100 elseif an == "idzie" then local q = f / 8 * 2 * pi l, p = max(0, sin(q)) * 5, max(0, -sin(q)) * 5 z += abs(sin(q)) * .12 bok = cos(q) * 6 rl, rp = 60 + sin(q) * 60, 60 - sin(q) * 60 elseif an == "tupie" then usta = 1 if f == 0 then l, rl, rp, bok, prze = 7, 165, 165, -9, -9 else rl, rp, prze, z = 40, 40, 9, .28 end else z, prze, rl, rp, usta = .2 + f * .03, 8, 0, 0, 2 end
	-- nogi w różowych getrach
	if an ~= "dyszy" then for q = -1, 1, 2 do local e = (q < 0 and l or p) o:m(q * 2, -e * .35, e * .32, 1.7, 1.7, 3.4, KC) o:m(q * 2, -e * .35, 1.2 + e * .32, 2.3, 2.3, 1.9, PAL.a3roz) o:m(q * 2, -e * .35, 1.8 + e * .32, 2.4, 2.4, .5, PAL.a3rozj) o:m(q * 2, -.5 - e * .35, e * .32, 2.2, 3, 1, PAP) o:m(q * 2, -1.8 - e * .35, .3 + e * .32, 2.2, .5, .6, PAL.a3pap) end end
	local b = o:at(0, 0, z, 0, 1, prze, bok)
	-- trzy stopnie: najniższy z przodu
	b:m(0, -3.3, 0, 8, 2.7, 2.2, K) b:m(0, -3.3, 2, 8.4, 3, .6, KJ) b:m(0, -.6, 0, 8, 2.8, 5, K) b:m(0, -.6, 4.9, 8.4, 3, .6, KJ) b:m(0, 2.2, 0, 8, 2.8, 7.6, K) b:m(0, 2.2, 7.5, 8.4, 3.1, .7, KJ)
	for i = -2, 2 do b:m(i * 1.6, -4.8, .7, .9, .4, .9, i % 2 == 0 and PAL.a3tyk or PAL.a3tur) end for q = -1, 1, 2 do b:m(q * 4.1, 2.2, 2, .4, 2, 3.4, PAL.a3tyk) b:m(q * 4.1, -.6, 1.4, .4, 1.6, 2, PAL.a3tur) end b:m(-3, .4, 5.4, 1.6, 1.2, .5, PAL.a3lisj) b:m(3.2, 3, 8, 1.4, 1.4, .5, PAL.a3lisj)
	-- twarz na środkowym i górnym stopniu, frotka, gwizdek
	for q = -1, 1, 2 do if an == "dyszy" then b:m(q * 1.7, .7, 6.2, 1.9, .5, .5, INK) else b:m(q * 1.7, .8, 5.7, 1.9, .5, 1.6, PAP) b:m(q * 1.5, .5, 5.8, .9, .4, 1.2, INK) end end
	b:m(0, 2.2, 8, 8.6, 3.3, 1.3, PAL.a3pap) b:m(0, 2.2, 8.4, 8.8, 3.4, .5, PAP) b:m(0, -2.2, 3.4, 2.6 + usta * .4, .5, .6 + usta * .5, INK) if usta == 2 then b:m(.3, -2.6, 2.6, 1.2, .5, 1, PAL.a3roz) else b:m(.2, -2.8, 3.4, 1.4, 1.2, .9, ZL) end
	for q = -1, 1, 2 do local r = b:at(q * .44, -.02, .46, 0, 1, -(q < 0 and rl or rp), q * 14) r:m(q * .3, 0, -3.4, 1.5, 1.5, 3.6, KC) r:m(q * .3, 0, -3.2, 1.9, 1.9, 1, PAL.a3roz) r:m(q * .3, 0, -4.8, 2.1, 2.1, 1.7, KJ) end
	return R.duszek(o, { prog = .55 })
end
-- stopnie, które wychodzą z ziemi: każdy następny wyższy
for i = 1, 8 do L.POC["a3sto" .. i] = function() local o = R.model(45, 1.7) local h = 1.2 + i * .85 o:m(0, 0, 0, 7.4, 7.4, h, PAL.a3kam) o:m(0, 0, h, 7.9, 7.9, .7, PAL.a3kamj) for q = -1, 1 do o:m(q * 2.3, -3.7, h * .4, 1.2, .5, 1, q == 0 and PAL.a3tyk or PAL.a3tur) o:m(3.7, q * 2.3, h * .4, .5, 1.2, 1, q == 0 and PAL.a3tyk or PAL.a3tur) end o:m(-3, 2.6, 0, 3, 3, .8, PAL.a3ziec) o:m(2.8, -3.6, 0, 2.6, 2, .7, PAL.a3zie) return R.duszek(o, { prog = .55 }) end end
L.T.a3schod = { n = "STEP INSTRUCTOR", hp = 230, exp = 112, zl = { 41, 66 }, r = 1, wys = 2.7, pas = 4, prog = 14, hoj = 1, od = 25, go = 42, re = .3, glos = { "g_kruk", .4, .7 }, odr = .25, zyw = 44, kol = { PAL.a3kam, PAL.a3kamj, PAL.a3roz, PAL.a3tyk } }
for _, s in { "a3tup", "a3usiad" } do table.insert(L.STANY, s) end
L.KTO = { r = "a3chili a3chili a3chili", p = "a3panc a3panc", s = "a3panc a3chili a3chili", c = "a3kubek a3kubek a3chili", i = "a3indyk a3chili a3chili", e = "a3schod a3chili a3chili", y = "a3schod a3schod", f = "a3schod a3indyk a3kubek", N = "a3pinata" }

function L.start(N)
	Bo.start(N, L.RU)
	local G, Be, obrot, gonKota, los, sila, sypnij, poc = N.G, N.Be, N.obrot, N.gonKota, N.los, N.sila, N.sypnij, N.poc
	local stan, odp = Na.stan, Na.odp local cTY = O.c(PAL.a3tyk)
	-- tupie trzy razy; za każdym razem z ziemi wychodzi do kotka rząd stopni, coraz wyższych, a potem siada zmęczony
	function L.RU.a3schod(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a3tup" then
			local co = 1.05 local k = floor(w.t / co) local e = w.t - k * co
			if k >= 3 then stan(w, "a3usiad") return end
			if e < .4 then local X, Y = G.za(w, .3) obrot(w, G.kat(X - w.x, Y - w.y), 420 * dt) end
			if w.kro == k and e > .45 then w.kro = k + 1 G.wstrzas(2) G.dzwiek("wielkie", .5, 1.3) G.dzwiek("g_kruk", .3, 1) sypnij(w.x, w.y, 1, 7, { PAL.a3krec, PAL.a3kamj }, 5) local x, y = G.kier(w.rot)
				for i = 1, 7 do local X, Y = w.x + x * (.6 + i * 1.3), w.y + y * (.6 + i * 1.3) if G.wysokie(X, Y) then break end
					Be.strefa(X, Y, .8, .38 + i * .085, sila(w, 13 + i, 17 + i), w, function(a, b) G.dzwiek("drewno", .35, .5 + i * .09) sypnij(a, b, .7, 3, { PAL.a3ziec, PAL.a3kamj }, 4) table.insert(poc, { typ = "a3sto" .. i, x = a, y = b, z = -.9, X0 = a, Y0 = b, X = a, Y = b, vx = 0, vy = 0, stoi = true, t = 0, dl = .75, kto = w, r = 0 }) end, cTY) end end
		elseif w.stan == "a3usiad" then if w.t > 1.7 then stan(w, "stoi") w.odp = los(.4, .9) end
		elseif gon then
			local got = odp(w, dt, .5) local r = obrot(w, G.cel(w, dx, dy), 300 * dt)
			if got and d < 8.6 and abs(r) < 50 then stan(w, "a3tup") return end
			if d > 5 then w.stan = "idzie" gonKota(w, dx, dy, 4.4, dt) else w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if w.typ ~= "a3schod" then return Bo.rysuj(w, duszek, czas, r) end
	local st, t, an, f = w.stan, w.t, "stoi", floor(czas * 5 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8 elseif st == "a3tup" then an, f = "tupie", t % 1.05 < .45 and 0 or 1 elseif st == "a3usiad" then an, f = "dyszy", floor(czas * 4) % 2 end
	return duszek(`a3sch{an}{r}{f}`, L.schod, r * 22.5, an, f)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, tupie = 2, dyszy = 2 } do for f = 0, n - 1 do d(`a3sch{an}{r}{f}`, L.schod, r * 22.5, an, f) end end end
	Bo.zadania(d)
end
function L.podloga(ekran) Na.napisy(ekran, O) end
L.duszki, L.zginal = Bo.duszki, Bo.zginal

-- ---------- mapa: tarasy ogrodów, murki, sadzawki; na arenie kwiat z mozaiki ----------
L.ODC = { PAL.a3roz, .12 }
L.LOSUJ = { gr = { r = 3, p = 3, s = 3, c = 3, i = 3, e = 5, y = 2, f = 3 }, ile = 36, N = 2, boss = "M", duze = "EAE", staw = 5, jez = 2, bagno = 0 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			local r, a = q.r, math.deg(math.atan2(q.dy, q.dx)) % 45
			if r < 2.2 then return "a3zol", 1 end
			if r < 2.9 then return "a3kre", 1 end
			if r < 11.4 and abs(a - 22.5) < 21 * sin(max(0, (r - 1.6) / 9.8) * pi) then local k = floor(math.deg(math.atan2(q.dy, q.dx)) % 360 / 45) return abs(a - 22.5) < 2.4 and r < 9 and "a3kre" or k % 2 == 0 and "a3roz" or "a3tyk", 1 end
			if r > 12.4 and r < 13.4 then return "a3tur", 1 end
			if r < 12.4 then return "a3lisj", 0 end
			if r < 17 then return (floor(x / 2) + floor(y / 2)) % 2 == 0 and "a3kre" or "a3kamj", 1 end
			return q.k == 1 and "a3lis" or "a3lisj", 0
		end
		if q.mokro then return "a3tur", 0 end
		if q.sz < 1.9 then return floor(x - y) % 3 == 0 and "a3kamj" or "a3kre", 1 end -- ścieżki to schody
		if q.rd and q.rd < 3 then return q.rd < 1.2 and "a3zol" or "a3roz", 1 end
		if q.dw < 1.2 then return q.k == 1 and "a3lisj" or "a3ziej", 0 end
		if q.dw < 2 then return "a3tur", 1 end
		if q.dw > 4.6 and q.dw < 5.2 then return "a3kre", 1 end
		return q.dw > 5 and (q.k == 1 and "a3kre" or "a3kamj") or q.k == 1 and "a3lis" or "a3lisj", q.dw > 5 and 1 or 0
	end,
	spod = function(_, _, q) return q.k == 1 and "a3lis" or "a3lisj" end,
	woda = { "a3wod", "a3turc", "a3wodc" }, brzeg = { "kwietnik", .16, "paproc", .16 }, naWodzie = { { "lotos", .16 } },
	sciany = { { "kwietnik", 26, 6 }, { "blok", 14, 7 }, { "kakaowiec", 14, 8 }, { "stela", 6, 12 }, { "maszt", 5, 15 }, { "paproc", 20, 5 }, { "ognisko", 6, 15 } },
	luz = { { "platki", 70, 2 }, { "kepa", 50, 2 }, { "paproc", 26, 3 }, { "glif", 14, 6 } },
	jezioro = { "fontannaD" },
	arena = { tyl = { "piramidaD", "ceibaD" }, mur = { { "kwietnik", 8 }, { "maszt", 4 }, { "stela", 3 }, { "ognisko", 3 }, { "kakaowiec", 3 } }, luz = { { "platki", 14 } }, krag = {}, tron = false },
	duza = { tyl = { "piramidaD" }, mur = { { "kwietnik", 5 }, { "maszt", 2 }, { "blok", 2 } }, luz = { { "platki", 8 } } },
	tematy = {
		{ tyl = { "piramidaD" }, mur = { { "stela", 2 }, { "kwietnik", 3 } }, luz = { { "platki", 6 } } }, -- świątynia ogrodników
		{ tyl = { "fontannaD" }, mur = { { "kwietnik", 5 } }, luz = { { "platki", 10 } } }, -- fontanna
		{ tyl = { "ceibaD" }, mur = { { "paproc", 4 }, { "kakaowiec", 2 } }, luz = { { "kepa", 8 } } }, -- wielkie drzewo
		{ mur = { { "blok", 5 }, { "maszt", 1 } }, luz = { { "glif", 6 } } }, -- niedokończony taras
		{ mur = { { "kwietnik", 7 } }, luz = { { "platki", 14 } } }, -- rabaty
		{ mur = { { "stela", 4 }, { "ognisko", 2 } }, luz = { { "glif", 8 } } }, -- schody z glifami
	},
}
-- ---------- zadanie od kota: konewka ogrodniczki ----------
local function konewka(f)
	local o = R.model(35, 1.4) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] local b = o:at(0, 0, .3 + z * .1, 0, 1, 0, -10)
	kr(b, 0, 0, 0, 5.4, 1, PAL.a3turc) kr(b, 0, 0, .9, 5, 3.6, PAL.a3tur) kr(b, 0, 0, 4.4, 5.4, .7, ZL) kr(b, 0, 0, 5, 3.8, .3, PAL.a3wodj) b:at(.24, 0, .1, 0, 1, 0, 44):m(0, 0, 0, 1.2, 1.2, 6, PAL.a3tur) b:at(.24, 0, .1, 0, 1, 0, 44):m(0, 0, 5.8, 2.8, 2.8, .8, ZL) b:m(-3.6, 0, 1, .8, .8, 4, ZL) b:m(-2.6, 0, 5, 2.6, .8, .8, ZL) b:m(0, -2.6, 1.8, 1.6, .5, 1.6, PAL.a3roz) b:m(0, -2.9, 2.3, .7, .4, .7, ZL)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 8, sin(a) * 8, 3 + (i + f) % 4 * 1.6, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "a3kot2", n = "FLORA DELL",
	nowe = "That tiny bird drinks\nmy whole garden dry.\nI refill, he refuels.\nNow my can is gone!", ma = "Turquoise, gold spout.\nIt drips a little. So\ndo I, when I think\nabout those stairs.", gotowe = "My watering can!\nThe roses missed you.\nThe weeds did not.", koniec = "Left leg first on the\nstairs. They keep score.",
	ile = function() return require(script.Parent.Kampania).st.a3p2kon and 1 or 0 end, trzeba = 1, zl = 12900, exp = 1660,
	rzecz = { k = "a3p2kon", tab = "WATERING CAN", n = "CAN FOUND", m = konewka }, nag = "amus", jak = 4,
}
L.RADAK = "The watering can glitters on one of the side glades."
L.KOT = { "a3kot2", function(fut)
	return { fut = fut("bialy"), stroj = { t = PAL.a3roz, n = PAL.a3lis, b = PAL.a3kak, szal = PAL.a3zol },
		tulow = function(b) b:m(0, -3.2, -.6, 6.2, .6, 6.4, PAL.a3lis) b:m(0, -3.6, .4, 3.4, .5, 2, PAL.a3lisj) b:m(-.8, -3.8, 1.6, .5, .4, 2, PAL.a3kak) b:m(.8, -3.8, 1.8, 1, .4, 1.4, PAL.a3roz) end,
		-- słomkowy kapelusz, na nim cała rabata
		glowa = function(h) kr(h, 0, .4, 9.8, 16, 1, PAL.a3kukj) kr(h, 0, .4, 10.6, 8.6, 2.2, PAL.a3kuk) kr(h, 0, .4, 10.7, 9, .9, PAL.a3pap) for i = 0, 5 do local a = i * 1.05 h:m(cos(a) * 5, .4 + sin(a) * 5, 10.6, 2, 2, 1.3, ({ PAL.a3roz, PAL.a3fioj, PAP })[i % 3 + 1]) h:m(cos(a) * 5, .4 + sin(a) * 5, 11.8, .8, .8, .4, ZL) end h:m(0, .4, 12.8, 1.2, 1.2, 2.4, PAL.a3lis) h:m(0, .4, 15, 3, 3, 1, PAL.a3roz) h:m(0, .4, 15.8, 1.2, 1.2, .5, ZL) end }
end }
L.GLOSY = Bo.GLOSY
L.GLOSY.P.a3schod = { cz = { "g_kruk", .3, .7 }, at = { "g_kruk", .5, .9 } }
return L
