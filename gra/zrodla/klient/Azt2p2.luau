--!native
--!optimize 2
-- Zatopione studnie, poziom 2: LANTERN DOCKS. Wieczór na pomostach: łodzie z kwietnymi łukami, lampiony, suszące się sieci, granatowa woda. Nowy potwór: EEL-ECTRICIAN (węgorz elektryk). Boss: Azt2p2b.luau. Czego tu nie ma, bierze się z Azt2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na, Bo = require(script.Parent.Azt1n), require(script.Parent.Azt2p2b)
local L = { RU = {}, T = Bo.T, POC = Bo.POC, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC, STANY = Bo.STANY }
local sin, cos, abs, floor, min, max, pi, sqrt = math.sin, math.cos, math.abs, math.floor, math.min, math.max, math.pi, math.sqrt
local INK, PAP, ZL = PAL.tusz, PAL.papier, PAL.zloto
local kr = Na.kr
L.N, L.MO, L.WAGA = "LANTERN DOCKS", 7.05, { 12, 3.8 }
L.BOSS, L.WEJ = "a2octav", "eight arms, eight drums, no volume knob"
L.RADA = "The drums light up in the order they will play. Smash them to leave holes in the beat."

-- ---------- węgorz elektryk. an: stoi 4, idzie 8, rzuca 2, razi 2 (cały świeci), pada 2 (kask spadł na oczy) ----------
function L.wegorz(rot, an, f)
	local o = R.model(rot, 1.65)
	local W, J = PAL.a2weg, PAL.a2wegj local bob, prze, l, p, sw = 0, 0, 20, 20, false
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] elseif an == "idzie" then bob, l, p = abs(sin(f / 8 * 2 * pi)), 40, 40 elseif an == "rzuca" then p, prze = f == 0 and 170 or 50, f == 0 and -10 or 16 elseif an == "razi" then l, p, sw, bob = 100, 100, true, f * .4 else prze, l, p = 20, 0, 0 end
	local fa = an == "idzie" and f / 8 * 2 * pi or f * .5
	-- ciało jak sprężyna: zwoje leżą, reszta stoi
	kr(o, 0, 1.4, 0, 8, 1.8, W) kr(o, 0, 1.4, 1.6, 6.4, .4, J) o:m(cos(fa) * 1.4, 5.6, 0, 2, 4, 1.6, W) o:m(cos(fa) * 2.6, 8, .2, 1.4, 2.4, 1.6, PAL.a2mar)
	local b = o:at(0, .06, .16 + bob * .1, 0, 1, prze, sin(fa) * 5) b:m(0, 0, 0, 4.6, 4, 4, W) b:m(0, 0, 3.8, 4.2, 3.6, 4, W) b:m(0, -1.9, .4, 3, .6, 7, sw and PAL.blyskj or J) for i = 0, 2 do b:m(0, -2.2, 1 + i * 2.2, 2.6, .4, .7, W) end b:m(0, 2.2, 0, .8, 1.4, 8, PAL.a2mar)
	for q = -1, 1, 2 do for i = 0, 1 do b:m(q * 2.4, 0, 1.6 + i * 3, .5, 1.6, 1.4, sw and PAP or PAL.a2mar) end local r = b:at(q * .22, 0, .56, 0, 1, -(q < 0 and l or p), q * 12) r:m(q * .4, 0, -3, 1.4, 1.4, 3.4, J) r:m(q * .4, 0, -4, 2, 2, 1.4, PAL.czer) if q > 0 then r:m(q * .4, -.9, -6, .7, .7, 2.4, PAL.stal) r:m(q * .4, .9, -6, .7, .7, 2.4, PAL.stal) end end -- rękawice i kombinerki
	local h = b:at(0, 0, .76, 0, 1, -prze * .5) h:m(0, -.4, 0, 5, 5, 4, W) h:m(0, -3.1, .2, 4, 1, 1.8, J) h:m(0, -3.7, 1, 3, .4, .5, INK) for q = -1, 1 do h:m(q * 1, -3.8, .5, .7, .4, .7, PAP) end
	for q = -1, 1, 2 do h:m(q * 1.5, -3, 2.2, 1.6, .5, 1.6, sw and ZL or PAP) h:m(q * 1.3, -3.3, 2.4, .8, .3, 1, INK) end
	local k = h:at(0, an == "pada" and -.1 or 0, an == "pada" and .24 or .38, 0, 1, an == "pada" and 14 or 0) kr(k, 0, -.4, 0, 6.6, 2, ZL) kr(k, 0, -.4, 1.8, 4.6, 1, ZL) k:m(0, -3.8, 0, 5, 2, .7, ZL) k:m(0, -3.6, .8, 1.8, .7, 1.6, sw and PAP or PAL.blyskj) k:m(0, -.4, 2.4, 1.2, 5.4, .8, PAL.zlotoc)
	if sw then for i = 0, 5 do local a = i * pi / 3 + f o:at(cos(a) * .55, sin(a) * .55, .3 + (i * 5 % 4) * .3, math.deg(a), 1, 0, 40):m(0, 0, 0, .8, .8, 2.6, i % 2 == 0 and PAP or PAL.blyskj) end end
	return R.duszek(o, { prog = .55 })
end
-- wbita elektroda: leci, a potem stoi i iskrzy
function L.POC.a2elek(f) local o = R.model(45, 1.6) o:m(0, 0, 0, 2.4, 2.4, .8, PAL.stal) o:m(0, 0, .6, 1, 1, 6, PAL.a2des) for i = 0, 2 do kr(o, 0, 0, 3 + i * 1.4, 2.6, .7, PAL.a2gar) end kr(o, 0, 0, 7, 2.6, 2.4, f % 2 == 0 and PAL.blyskj or PAP) o:m((f % 3 - 1) * 2, 0, 8 + f % 2 * 2, .8, .8, 1.6, PAP) return R.duszek(o, { prog = .5 }) end
L.T.a2wegorz = { n = "EEL-ECTRICIAN", hp = 185, exp = 108, zl = { 39, 63 }, r = .9, wys = 2.9, pas = 4, prog = 10, hoj = 1, od = 25, go = 42, re = .3, glos = { "g_syk", .5, 1.3 }, odr = .4, zyw = 40, kol = { PAL.a2weg, PAL.a2wegj, ZL, PAL.blyskj } }
for _, s in { "a2rzuct", "a2razi", "a2padw" } do table.insert(L.STANY, s) end
L.KTO = { r = "a2rybka a2rybka a2rybka", p = "a2krab a2krab", s = "a2krab a2rybka a2rybka", b = "a2rozdym a2rozdym a2rybka", c = "a2kapi a2rybka a2rybka", e = "a2wegorz a2rybka a2rybka", y = "a2wegorz a2wegorz", f = "a2wegorz a2krab a2rozdym", N = "a2wanna" }

function L.start(N)
	Bo.start(N, L.RU)
	local G, Be, obrot, gonKota, los, sila, sypnij, poc = N.G, N.Be, N.obrot, N.gonKota, N.los, N.sila, N.sypnij, N.poc
	local stan, odp = Na.stan, Na.odp local cBL = O.c(PAL.blyskj)
	-- rzuca elektrodę za kotka, potem trzy razy puszcza prąd między nią a sobą, a w przerwach przesuwa się w bok, więc linia też się przesuwa
	function L.RU.a2wegorz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a2rzuct" then
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if w.kro == 0 and w.t > .35 then w.kro = 1 local x, y = dx / max(d, .1), dy / max(d, .1) local n = d + 3.6 while n > 2 and G.wysokie(w.x + x * n, w.y + y * n) do n -= 1 end w.ex, w.ey = w.x + x * n, w.y + y * n
				table.insert(poc, { typ = "a2elek", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = w.ex, Y = w.ey, t = 0, dl = .55, kto = w, r = 0, po = function(X, Y) sypnij(X, Y, .6, 8, { PAP, PAL.blyskj }, 5) G.dzwiek("wbita", .6, 1.2) if w.hp > 0 then table.insert(poc, { typ = "a2elek", x = X, y = Y, z = 0, vx = 0, vy = 0, stoi = true, t = 0, dl = 3, kto = w, r = 0 }) end end }) end
			if w.t > 1 then stan(w, "a2razi") end
		elseif w.stan == "a2razi" then
			local k = floor(w.t / .8) local u, v = w.ex - w.x, w.ey - w.y local r = max(1, sqrt(u * u + v * v)) w.rot = G.kat(u, v)
			if k < 3 and w.kro == k then w.kro = k + 1 Be.pas(w.x, w.y, w.rot, r, .75, .5, sila(w, 19, 25), w, function() G.dzwiek("g_prad", .7, 1.2) for i = 0, 6 do sypnij(w.x + u * i / 6, w.y + v * i / 6, .4, 2, { PAP, PAL.blyskj }, 6) end end, { kolor = cBL }) end
			local s = w.stro or 1 if w.t % .8 > .5 then local x, y = -v / r * s, u / r * s if G.zajete(w.x + x * 1.4, w.y + y * 1.4) then w.stro = -s else G.rusz(w, x * 9 * dt, y * 9 * dt) end end
			if w.t > 2.5 then w.stro = los(0, 1) < .5 and -1 or 1 stan(w, "a2padw") end
		elseif w.stan == "a2padw" then if w.t > 1.3 then stan(w, "stoi") w.odp = los(.5, 1.1) end
		elseif gon then
			local got = odp(w, dt, .5) obrot(w, G.cel(w, dx, dy), 320 * dt)
			if got and d < 9.5 then stan(w, "a2rzuct") return end
			if d > 6.5 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) elseif d < 3.4 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.2, dt) else w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if w.typ ~= "a2wegorz" then return Bo.rysuj(w, duszek, czas, r) end
	local st, t, an, f = w.stan, w.t, "stoi", floor(czas * 3 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8 elseif st == "a2rzuct" then an, f = "rzuca", t < .35 and 0 or 1 elseif st == "a2razi" then an, f = "razi", floor(czas * 14) % 2 elseif st == "a2padw" then an, f = "pada", floor(czas * 4) % 2 end
	return duszek(`a2weg{an}{r}{f}`, L.wegorz, r * 22.5, an, f)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, rzuca = 2, razi = 2, pada = 2 } do for f = 0, n - 1 do d(`a2weg{an}{r}{f}`, L.wegorz, r * 22.5, an, f) end end end
	Bo.zadania(d)
end
function L.podloga(ekran) Na.napisy(ekran, O) end
L.duszki = Bo.duszki
function L.zginal(w) Bo.zginal(w) end

-- ---------- mapa: granatowy wieczór, wszystko na deskach ----------
L.ODC = { PAL.a2weg, .34, .84 }
L.LOSUJ = { gr = { r = 4, p = 3, s = 3, b = 4, c = 3, e = 5, y = 2, f = 3 }, ile = 36, N = 2, boss = "M", duze = "EAE", staw = 7, jez = 2, bagno = 10 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			-- scena: deski w krąg, na środku wielki bęben z twarzą
			local r, a = q.r, math.atan2(q.dy, q.dx)
			if r < 5 then return r > 4 and "a2nie" or r < 1.6 and "a2nie" or "a2wapj", 1 end
			if r < 6.2 then return "a2des", 1 end
			if r > 14.8 and r < 16 then return "a2nie", 1 end
			if r < 14.8 then return floor(a / pi * 16) % 2 == 0 and "a2des" or "a2desj", 1 end
			return q.k == 1 and "a2des" or "a2bag", 1
		end
		if q.mokro then return "a2wapm", 0 end
		if q.sz < 1.9 then return floor(x) % 2 == 0 and "a2des" or "a2desj", 1 end
		if q.rd and q.rd < 8.6 then return floor(y) % 2 == 0 and "a2des" or "a2desj", 1 end
		if q.dw < 1.8 then return "a2bagc", 0 end
		return q.s > .4 and "a2lis" or q.s < -.4 and "a2pia" or q.k == 1 and "a2trzc" or "a2lis", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "a2bagc" or "a2trzc" end,
	woda = { "a2wodc", "a2gleb", "a2wodc" }, brzeg = { "trzcinki", .3, "kamien", .1 }, naWodzie = { { "lilia", .08 }, { "kaczka", .01 } },
	sciany = { { "pal", 26, 7 }, { "siec", 8, 11 }, { "dzbany", 10, 8 }, { "trzcina", 14, 6 }, { "lodz", 5, 16 }, { "koncha", 5, 12 }, { "kamien", 8, 7 } },
	luz = { { "muszelki", 50, 2.2 }, { "kepa", 40, 2 }, { "kaluza", 40, 2.6 }, { "paproc", 20, 3 } },
	jezioro = { "lodz" },
	arena = { tyl = { "wierzbaD", "cenoteD" }, mur = { { "pal", 9 }, { "lodz", 3 }, { "dzbany", 3 }, { "siec", 2 } }, krag = { { "muszelki", 17, 14 } }, tron = false },
	duza = { tyl = { "cenoteD" }, mur = { { "pal", 4 }, { "lodz", 1 }, { "dzbany", 2 } } },
	tematy = {
		{ mur = { { "lodz", 3 }, { "pal", 2 } }, luz = { { "kaluza", 6 } } }, -- łodzie
		{ mur = { { "siec", 3 }, { "dzbany", 2 }, { "pal", 1 } }, luz = { { "muszelki", 8 } } }, -- suszarnia
		{ tyl = { "wierzbaD" }, mur = { { "pal", 3 }, { "trzcina", 2 } }, luz = { { "kepa", 8 } } }, -- wierzba z lampionami
		{ mur = { { "koc", 1 }, { "pal", 2 }, { "dzbany", 1 } }, luz = { { "muszelki", 6 } } }, -- wędkarz
		{ tyl = { "nurekD" }, mur = { { "pal", 3 }, { "nurek", 1 } }, luz = { { "kaluza", 8 } } }, -- skoczek po zmroku
		{ mur = { { "koncha", 3 }, { "pal", 2 } }, luz = { { "muszelki", 10 } } }, -- muszle
	},
}
-- ---------- zadanie od kota: harmonijka przewoźnika ----------
local function flet(f)
	local o = R.model(35, 1.4) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] local b = o:at(0, 0, .3 + z * .1, 0, 1, 0, -10)
	for i = 0, 5 do b:m(-4 + i * 1.6, 0, -.2 * i, 1.4, 1.6, 7.4 - i * .8, i % 2 == 0 and PAL.a2desj or PAL.a2trzj) b:m(-4 + i * 1.6, 0, 7 - i, .8, 1, .3, INK) end b:m(0, -.9, 3.6, 10, .6, 1.2, PAL.a2kor) b:m(0, .9, 3.6, 10, .6, 1.2, PAL.a2kor) b:m(4.6, -.4, 1, .8, .8, 3, PAL.a2lil)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 8, sin(a) * 8, 3 + (i + f) % 4 * 1.6, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "a2kot2", n = "GONDO LEAR",
	nowe = "I sing on my boat.\nThe octopus drums\nlouder. And my flute\nswam away.", ma = "Pan flute, red ribbon.\nIt whistles when the\nwind blows. Listen!", gotowe = "My flute! Now they\nwill have to listen.\nThey are fish. They\ncannot leave.", koniec = "Next song is sixty verses.\nYou may want to run.",
	ile = function() return require(script.Parent.Kampania).st.a2p2kon and 1 or 0 end, trzeba = 1, zl = 11600, exp = 1500,
	rzecz = { k = "a2p2kon", tab = "PAN FLUTE", n = "FLUTE FOUND", m = flet }, nag = "amus", jak = 4,
}
L.RADAK = "The pan flute glitters on one of the side glades."
L.KOT = { "a2kot2", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAP, n = PAL.a2weg, b = PAL.a2desc, szal = PAL.a2kor },
		tulow = function(b) for i = 0, 2 do b:m(0, -.05, .6 + i * 2.2, 7.5, 6.2, .9, PAL.a2nie) end b:m(4.6, -2, -2, 1, 1, 14, PAL.a2des) b:m(4.6, -2, 11, 2.4, .9, 4, PAL.a2desj) end,
		glowa = function(h) kr(h, 0, .4, 10, 15.4, 1, PAL.a2desj) kr(h, 0, .4, 10.9, 9, 2, PAL.a2desj) kr(h, 0, .4, 11, 9.4, 1.1, PAL.a2kor) h:m(3.6, 4.4, 8, 1.4, .8, 3.4, PAL.a2kor) h:m(0, -5.2, 1.4, 4.6, .5, .7, INK) for q = -1, 1, 2 do h:m(q * 2.6, -5.3, 2, 1.2, .5, 1.2, INK) end end }
end }
L.GLOSY = Bo.GLOSY
return L
