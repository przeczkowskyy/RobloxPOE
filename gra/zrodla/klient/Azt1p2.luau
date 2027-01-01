--!native
--!optimize 2
-- Szepcząca dżungla, poziom 2: zielony półmrok pod koronami. Wielkie dzbaneczniki, raflezje, bajorka i wodospady; w krzakach dzbanecznik w czapce miota piłkami (PITCHER PERFECT). Boss: Azt1p2b.luau.
-- Czego tu nie ma, bierze się z Azt1.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na, Bo = require(script.Parent.Azt1n), require(script.Parent.Azt1p2b)
local L = { RU = {}, T = Bo.T, POC = Bo.POC, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC, STANY = Bo.STANY }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.krem
local kr = Na.kr
L.N, L.MO, L.WAGA = "PITCHER HOLLOW", 6.7, { 12, 4.6 }
L.BOSS, L.WEJ = "a1wenus", "look, sniff, but do not touch"
L.RADA = "Let a mouth bite a fly and it will choke. Then chop it off! No mouths, no diva."

-- ---------- dzbanecznik miotacz. an: stoi 4, idzie 8 (skacze na korzeniu), zamach 3, rzuca 2, zmecz 4, trzask 2 (macha rękawicą) ----------
function L.dzbanek(rot, an, f)
	local o = R.model(rot, 1.75)
	local V, VC, VJ, P = PAL.a1ven, PAL.a1venc, PAL.a1venj, PAL.a1pys
	local bob, prze, sk, l, p, noga = 0, 0, 0, 24, 24, false
	if an == "stoi" then bob = ({ 0, .2, .5, .2 })[f + 1] elseif an == "idzie" then bob = abs(sin(f / 8 * 2 * pi)) * 2.2 prze = cos(f / 8 * 4 * pi) * 6 elseif an == "zamach" then prze, sk, p, l, noga = ({ -4, -12, -16 })[f + 1], ({ 20, 50, 60 })[f + 1], ({ 80, 130, 168 })[f + 1], 60, f > 0 elseif an == "rzuca" then prze, sk, p, l = f == 0 and 18 or 10, f == 0 and -40 or -20, f == 0 and 60 or 20, 30 elseif an == "zmecz" then prze, bob, l, p = 14, ({ 0, .6, 1, .6 })[f + 1] - .6, 0, 0 elseif an == "trzask" then prze, sk, l = f == 0 and -8 or 16, f == 0 and 30 or -46, f == 0 and 130 or 70 end
	for q = -1, 1, 2 do o:m(q * 2.2, .4, noga and q < 0 and 2.4 or 0, 2.2, 3.4, 1.4, PAL.a1pien) o:m(q * 3.4, -1, noga and q < 0 and 2.8 or 0, 1.6, 1.6, 1, PAL.a1pienj) end
	local b = o:at(0, 0, (1.2 + bob) * .1, sk * .4, 1, prze)
	kr(b, 0, 0, 0, 5.4, 2, VC) kr(b, 0, 0, 1.6, 7.4, 6, V) kr(b, 0, 0, 7.4, 6.4, 2, V) for i = 0, 5 do local a = i * pi / 3 + .5 b:m(cos(a) * 3.3, sin(a) * 3.3, 2, .9, .9, 6, i % 2 == 0 and PAL.a1pysc or VJ) end
	kr(b, 0, 0, 9.2, 8.6, 1.4, P) kr(b, 0, 0, 10.2, 6, .5, PAL.szlamj) -- brzeg dzbana i kwas w środku
	-- twarz
	for q = -1, 1, 2 do if an == "zmecz" then b:m(q * 1.7, -3.7, 5.6, 1.9, .5, .7, INK) else b:m(q * 1.7, -3.6, 4.8, 2.1, .5, 2.4, PAP) b:m(q * 1.4, -3.9, 5, 1, .4, 1.6, INK) b:at(q * .17, -.38, .74, 0, 1, 0, q * -20):m(0, 0, 0, 2.6, .6, .8, VC) end end
	b:m(0, -3.7, 2.8, an == "zmecz" and 1.6 or 3.2, .5, an == "zmecz" and 1.4 or .8, INK) if an ~= "zmecz" then b:m(1.2, -4, 2.4, 2, .6, .8, PAL.a1magj) end -- guma w policzku
	-- wieczko w baseballówce
	local w = b:at(0, .3, 1.08, 0, 1, an == "zmecz" and -30 or -6 + bob * 5)
	w:m(0, -2.6, 0, 6.6, 7.4, 1, VJ) kr(w, 0, -2.4, .8, 6.8, 2.4, PAL.a1tur) kr(w, 0, -2.4, 3, 4.4, 1, PAL.a1tur) w:m(0, -6.8, .9, 5, 3.4, .7, PAL.a1turj) w:m(0, -5.9, 1.4, 2, .4, 1.6, PAP) w:m(0, -2.4, 3.9, 1.2, 1.2, .7, ZL)
	-- liść z piłką i liść-rękawica
	for q = -1, 1, 2 do
		local r = b:at(q * .38, 0, .6, 0, 1, q > 0 and -p or -l, q * 20)
		r:m(q * .4, 0, -4, 1.3, 1.3, 4.4, VC) if q > 0 then r:m(q * .4, 0, -6, 2.4, 2.4, 2.2, V) if an ~= "rzuca" and an ~= "zmecz" then kr(r, q * .4, -.4, -8, 2.8, 2.4, PAL.szlamj) r:m(q * .4, -1.9, -7.2, 1.6, .3, .5, PAL.czer) end else r:m(q * .4, -.4, -7.6, 4.4, 2.6, 4, PAL.a1pienj) for n = -1, 1 do r:m(q * .4 + n * 1.5, -.4, -9, 1.2, 2, 1.6, PAL.a1pien) end end
	end
	if an == "zmecz" then for q = -1, 1, 2 do o:m(q * 5, -2, 9 + (f + q) % 3 * 1.4, 1, 1, 1.4, PAL.niebj) end end
	return R.duszek(o, { prog = .55, hatch = true })
end
function L.POC.a1pilka(f) local o = R.model(f * 45, 1.35) local b = o:at(0, 0, .5, 0, 1, f * 45) kr(b, 0, 0, -2, 4.4, 4, PAL.szlamj) b:m(0, 0, -2.4, 2.8, 2.8, 4.8, PAL.szlamj) for q = -1, 1, 2 do b:m(q * 1.4, 0, -1.6, .5, 4.7, 3.2, PAL.czer) end return R.duszek(o, { prog = .55 }) end
L.T.a1dzbanek = { n = "PITCHER PERFECT", hp = 176, exp = 100, zl = { 36, 58 }, r = .9, wys = 2.8, pas = 4, prog = 10, hoj = 1, od = 24, go = 42, re = .3, glos = { "g_babelki", .6, 1.3 }, odr = .4, zyw = 20, kol = { PAL.a1ven, PAL.a1pys, PAL.a1tur, PAL.szlamj } }
for _, s in { "a1zamach", "a1rzuca", "a1zmecz", "a1trzask" } do table.insert(L.STANY, s) end
L.KTO = { r = "a1mrow a1mrow a1mrow", m = "a1mrow a1mrow a1zaba", t = "a1tukan a1tukan", z = "a1zaba a1zaba a1mrow", l = "a1len a1mrow a1mrow", p = "a1tukan a1zaba a1mrow", g = "a1len a1dzbanek", b = "a1zaba a1zaba a1tukan", y = "a1dzbanek a1mrow a1mrow", c = "a1dzbanek a1dzbanek", f = "a1dzbanek a1zaba a1tukan", N = "a1hotel" }

function L.start(N)
	Bo.start(N, L.RU)
	local G, Be, obrot, gonKota, los, sila, sypnij, poc = N.G, N.Be, N.obrot, N.gonKota, N.los, N.sila, N.sypnij, N.poc
	local stan, odp = Na.stan, Na.odp local cKW = O.c(PAL.szlamj)
	-- trzy rzuty: podkręcona z prawej, podkręcona z lewej i szybka prosta (ją widać na ziemi); potem musi odsapnąć
	function L.RU.a1dzbanek(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a1zamach" then
			local n = w.rzut or 1 if w.t < (n == 3 and .3 or .45) then obrot(w, G.cel(w, dx, dy), 420 * dt) end
			if n == 3 and w.kro == 0 and w.t >= .3 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 13, .6, .4, 0, w, nil, { kolor = cKW }) end
			if w.t > (n == 3 and .7 or .5) then
				stan(w, "a1rzuca") local bok = n == 1 and 42 or n == 2 and -42 or 0 local x, y = G.kier(w.rot + bok) local v = n == 3 and 19 or 11.5
				table.insert(poc, { typ = "a1pilka", x = w.x + x, y = w.y + y, z = 1.2, vx = x * v, vy = y * v, t = 0, dl = n == 3 and .75 or 1.5, dmg = sila(w, n == 3 and 22 or 15, n == 3 and 28 or 20), kto = w, r = .8, goni = n < 3 and 118 or nil, ef = n < 3 and "jad" or nil, po = function(X, Y) sypnij(X, Y, .6, 6, { PAL.szlamj, PAL.szlam }, 5) end }) G.dzwiek("g_p3smig", .5, n == 3 and 1.6 or 1.1)
			end
		elseif w.stan == "a1rzuca" then if w.t > .32 then w.rzut = (w.rzut or 1) + 1 if w.rzut > 3 then w.rzut = 1 stan(w, "a1zmecz") else stan(w, d < 14 and "a1zamach" or "stoi") end end
		elseif w.stan == "a1zmecz" then if w.t > 1.5 then stan(w, "stoi") w.odp = los(.3, .8) end
		elseif w.stan == "a1trzask" then
			if w.kro == 0 then w.kro = 1 Be.stozek(w.x, w.y, w.rot, 60, 3.2, .4, sila(w, 18, 23), w, function() G.dzwiek("g_p5klaps", .6, 1.1) end) end
			if w.t > .85 then stan(w, "stoi") w.odp = los(.4, .8) end
		elseif gon then
			local got, r = odp(w, dt, .5), obrot(w, G.cel(w, dx, dy), 300 * dt)
			if got and abs(r) < 40 then if d < 2.7 then stan(w, "a1trzask") return elseif d < 12 then stan(w, "a1zamach") return end end
			if d > 8.5 then w.stan = "idzie" gonKota(w, dx, dy, 4.6, dt) elseif d < 4.4 and d > 2.7 then w.stan = "idzie" gonKota(w, -dx, -dy, 4, dt) else w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if w.typ ~= "a1dzbanek" then return Bo.rysuj(w, duszek, czas, r) end
	local st, t, an, f = w.stan, w.t, "stoi", floor(czas * 3 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8 elseif st == "a1zamach" then an, f = "zamach", min(2, floor(t / .16)) elseif st == "a1rzuca" then an, f = "rzuca", t < .16 and 0 or 1 elseif st == "a1zmecz" then an, f = "zmecz", floor(czas * 5) % 4 elseif st == "a1trzask" then an, f = "trzask", t < .36 and 0 or 1 end
	return duszek(`a1dzb{an}{r}{f}`, L.dzbanek, r * 22.5, an, f)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, zamach = 3, rzuca = 2, zmecz = 4, trzask = 2 } do for f = 0, n - 1 do d(`a1dzb{an}{r}{f}`, L.dzbanek, r * 22.5, an, f) end end end
	Bo.zadania(d)
end
function L.podloga(ekran) Na.napisy(ekran, O) end
L.duszki = Bo.duszki
function L.zginal(w) Bo.zginal(w) end

-- ---------- mapa ----------
L.ODC = { PAL.a1lisc, .2, .97 }
L.LOSUJ = { gr = { r = 3, m = 3, t = 3, z = 4, l = 3, p = 2, g = 2, b = 3, y = 4, c = 2, f = 3 }, ile = 35, N = 2, staw = 4, bagno = 7 }
L.KRAJ = {
	-- mech i ciemna trawa, ścieżki z butwiejących liści; arena to polana z wielkim okręgiem płatków
	zie = function(x, y, q)
		if q.r then
			local a = math.atan2(q.dy, q.dx) local pl = 8.4 + 3 * abs(cos(a * 3)) -- kwiat z sześciu płatków na ziemi
			if q.r < 4.2 then return q.k == 1 and "a1spod" or "a1spodc", 1 end
			if q.r < pl then return q.k == 1 and "a1mch" or "a1trawj", 0 end
			if q.r < pl + 1.3 then return "a1magj", 1 end
			if q.r > 17.6 then return "a1spod", 0 end
			return q.s > .4 and "a1mch" or q.k == 1 and "a1trawc" or "a1traw", 0
		end
		if q.sz < 1.7 or q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return q.s > .35 and "a1mch" or q.k == 1 and "a1kam" or "a1kamc", 1 end
		if q.mokro then return "a1mch", 0 end
		if q.dw < 1.8 then return "a1spod", 0 end
		return q.s > .5 and "a1mch" or q.s < -.45 and "a1spod" or q.k == 1 and "a1trawc" or "a1traw", 0
	end,
	brzeg = { "papirus", .4, "kamien", .12 }, naWodzie = { { "lilia", .14 } },
	sciany = { { "dzban", 16, 7 }, { "raflezja", 7, 12 }, { "skrzydlo", 20, 6 }, { "krzak", 12, 6 }, { "korzen", 8, 9 }, { "helikonia", 8, 8 }, { "lampa", 9, 14 }, { "kamien", 8, 7 } },
	luz = { { "paproc", 70, 2 }, { "grzybek", 40, 2.2 }, { "platek", 30, 2 }, { "orchidea", 30, 2.4 }, { "kepa", 50, 1.8 }, { "lisciol", 24, 2 } },
	arena = { tyl = { "figD", "wodospad" }, mur = { { "raflezja", 4 }, { "dzban", 6 }, { "helikonia", 4 }, { "lampa", 4 }, { "skrzydlo", 4 } }, luz = { { "platek", 26 }, { "orchidea", 8 } }, tron = false },
	duza = { tyl = { "wodospad" }, mur = { { "raflezja", 3 }, { "dzban", 3 }, { "lampa", 2 } }, luz = { { "platek", 12 } } },
	tematy = {
		{ mur = { { "dzban", 6 }, { "skrzydlo", 2 } }, luz = { { "grzybek", 8 }, { "paproc", 6 } } }, -- dzbaneczniki
		{ mur = { { "raflezja", 4 }, { "kamien", 2 } }, luz = { { "platek", 16 } } }, -- raflezje
		{ tyl = { "wodospad" }, mur = { { "helikonia", 4 }, { "kamien", 3 } }, luz = { { "orchidea", 10 } } }, -- wodospad
		{ tyl = { "figD" }, mur = { { "korzen", 4 }, { "krzak", 2 } }, luz = { { "grzybek", 12 } } }, -- korzenie wielkiego figowca
		{ tyl = { "glowaD" }, mur = { { "skrzydlo", 4 }, { "dzban", 2 } }, luz = { { "paproc", 10 } } }, -- zapomniana głowa
		{ mur = { { "papugi", 3 }, { "palma", 2 }, { "helikonia", 3 } }, luz = { { "orchidea", 8 }, { "platek", 6 } } }, -- papugi
		{ mur = { { "koc", 1 }, { "lampa", 2 }, { "dzban", 2 } }, luz = { { "orchidea", 8 } } }, -- obóz
	},
}

-- ---------- zadanie od kota: konewka ----------
local function konewka(f)
	local o = R.model(30, 1.35) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] local b = o:at(0, 0, .3 + z * .1, 0, 1, 0, -10)
	kr(b, 0, 0, 0, 7, 6.4, PAL.a1tur) kr(b, 0, 0, 6, 7.6, 1, PAL.a1turj) kr(b, 0, 0, 6.8, 5.4, .3, INK) b:at(.36, 0, .2, 0, 1, 0, 48):m(0, 0, 0, 1.6, 1.6, 7, PAL.a1turj) b:at(.36, 0, .2, 0, 1, 0, 48):m(0, 0, 6.6, 3.6, 3.6, 1.2, ZL) for q = 0, 1 do b:m(-4.4 - q * .6, 0, 1.6 + q * 3.4, 2.6 - q, 1, 1.2, PAL.a1turj) end b:m(-5.4, 0, 2.4, 1, 1, 3.4, PAL.a1turj)
	b:m(0, -3.7, 2, 3, .4, 2.4, PAL.a1magj) b:m(0, -3.9, 3, 1, .4, 1, ZL)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 8, sin(a) * 8, 3 + (i + f) % 4 * 1.6, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "a1kot2", n = "ROSE THORNBY",
	nowe = "I grew a prize flower.\nIt ate the prize.\nAnd my watering can!", ma = "It is blue, it has a spout\nand it is somewhere\noff the main path.", gotowe = "My can! Now I can\nwater her. From\nvery far away.", koniec = "Never name a plant\nafter your mother in law.",
	ile = function() return require(script.Parent.Kampania).st.a1p2kon and 1 or 0 end, trzeba = 1, zl = 9800, exp = 1200,
	rzecz = { k = "a1p2kon", tab = "WATERING CAN", n = "CAN FOUND", m = konewka }, nag = "butys", jak = 4,
}
L.RADAK = "The watering can glitters on one of the side glades."
L.KOT = { "a1kot2", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAL.a1magj, n = PAL.a1lis, b = PAL.a1lisc, szal = PAL.zloto },
		tulow = function(b) b:m(0, -3.2, -.8, 7.4, .8, 7, PAL.a1lis) b:m(0, -3.6, 1, 4, .6, 2.6, PAL.a1lisj) b:m(-1, -4, 2.6, .9, .6, 2.6, PAL.a1pienj) b:m(1, -4, 2.6, .9, .6, 2, PAL.stalj) for q = -1, 1, 2 do b:m(q * 2.6, -3.2, 5.6, 1.2, .8, 2.6, PAL.a1lis) end end,
		-- słomkowy kapelusz z kwiatami, jednego płatka brakuje
		glowa = function(h) kr(h, 0, .4, 10, 17.4, 1, PAL.l1zboze) kr(h, 0, .6, 10.9, 11, 3.6, PAL.l1siano) kr(h, 0, .6, 11, 11.4, 1.2, PAL.a1mag) for i = 0, 4 do local a = i * 1.257 + .8 if i ~= 2 then h:m(-4 + cos(a) * 1.4, -5.4, 12.4 + sin(a) * 1.4, 1.6, .9, 1.6, PAL.papier) end end h:m(-4, -5.8, 12.4, 1.3, .9, 1.3, PAL.zloto) h:m(5.6, -4, 11, 1, 1, 3, PAL.a1lisj) h:m(5.6, -4, 14, 2, 1.4, 1.6, PAL.a1pys) end }
end }
L.GLOSY = Bo.GLOSY
return L
