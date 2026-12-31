--!native
--!optimize 2
-- Boss ruin 5, poziom 1: KEEPER OF THE LONG COUNT, żółw, który nosi kalendarz na plecach. Zwykły atak: stawia łapę i cały pierścień podłogi pod kotkiem podskakuje.
-- Jego pomysł: arena to trzy pierścienie kalendarza, każdy kręci się w swoją stronę i niesie wszystko, co na nim stoi. Gdy złote znaki się ustawią, z nieba bije w cztery sektory; żółwia też wiozą, więc można go tam zwabić i wtedy leży na plecach.
-- Poza tym: TIME JAM (zatrzymany pierścień, iskry na brzegach), liczby z kropek i prętów, wirująca skorupa z bliska, od 66 % REWIND (kotek wraca tam, gdzie stał), od 33 % wielkie odliczanie, w którym żółw się myli. Wygląd jest w Azt5p1d.luau.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local M, H = require(script.Parent.Azt5p1d), require(script.Parent.Azt4h)
local B = { POC = M.POC, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local ZL, ZJ, TU, TJ, K, KC, KJ, CY, KU, JA, PAP = PAL.a5zl, PAL.a5zlj, PAL.a5tu, PAL.a5tuj, PAL.aztkam, PAL.aztkamc, PAL.aztkamj, PAL.aztcyn, PAL.aztkuk, PAL.aztjad, PAL.papier
B.T = { a5kal = { n = "KEEPER OF THE LONG COUNT", hp = 310000, bije = 3.8, exp = 470, zl = { 820, 1060 }, r = 2.2, wys = 5, pas = 8.2, prog = 40, hoj = 6, od = 40, odr = 0, panc = 30, boss = true, dud = true, kol = { JA, PAL.aztjadj, KU, K, KJ } } }
B.STANY = { "a5kstomp", "a5kznaki", "a5kzator", "a5kliczy", "a5kskor", "a5kcofka", "a5kodlicza", "a5kokno", "a5kprzest" }
local GRUZ, ISK, KONF = { K, KJ, KC, CY }, { ZL, ZJ, PAP }, { PAL.aztroz, KU, TJ, JA, PAP }
local G_, Be_, N_, kot, T = nil, nil, nil, nil, nil
local cK, cZ, cC, cT = O.c(KJ), O.c(ZJ), O.c(CY), O.c(TJ)
-- ---------- pierścienie: granice, prędkości (stopnie na sekundę), ile płytek ----------
local RB, OM, ILE = { 0, 8, 13.4, 23 }, { 19, -12, 8 }, { 8, 12, 16 }
local SRO = { 5.2, 10.7, 15.7 } -- promień, na którym leżą płytki
local LUK = 12.5 -- połowa złotego sektora
local ang, om, skok = { 20, 65, 10 }, { 0, 0, 0 }, { 0, 0, 0 }
local function ktory(r) return r < RB[2] and 1 or r < RB[3] and 2 or 3 end

function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	G_, Be_, N_, kot = G, Be, N, N.kot
	T = H.boss(N, { typ = "a5kal", okno = "a5kokno", przest = "a5kprzest", bliskoS = "a5kskor", blisko = 5.4, bliskoT = 5 })
	local sila, stan, wolny, okno, za = T.sila, T.stan, T.wolny, T.okno, T.za
	local function mniej(w) return sqrt((kot.x - w.dx) ^ 2 + (kot.y - w.dy) ^ 2) end
	-- cały pierścień podskakuje
	local function podskok(w, i, dl, a, b)
		Be.stozek(w.dx, w.dy, 0, 180, RB[i + 1], dl, sila(w, a or 21, b or 27), w, function(X, Y)
			G.dzwiek("wielkie", .8, .8 + i * .08) G.wstrzas(5) local r = SRO[i] for q = 0, 9 do local e = q * pi / 5 sypnij(X + cos(e) * r, Y + sin(e) * r, 1.2, 4, GRUZ, 8) end
		end, { od = RB[i], kolor = i == 1 and cC or nil })
	end
	local S = {}
	function S.a5kokno(w, dt, dx, dy, d, q) if w.t > (q.okno or 2) then q.plecy = nil wolny(w, .4) end end
	-- ZWYKŁY: łapa w górę, łapa w dół. Ostatnie tupnięcie serii bierze dwa pierścienie naraz
	function S.a5kstomp(w, dt, dx, dy, d, q, fa)
		local n, dl = fa + 1, ({ 1, .92, .84 })[fa]
		if w.t < .3 then obrot(w, G.cel(w, dx, dy), 260 * dt) end
		if not w.bum and w.t > .12 then
			w.bum = 1 q.ile += 1 local i = ktory(mniej(w)) podskok(w, i, dl)
			if q.ile >= n then podskok(w, i == 2 and (los(0, 1) < .5 and 1 or 3) or 2, dl) end
			G.dzwiek("g_kamien", .7, .7) G.dzwiek("g_p5wlocz", .5, .8)
		end
		if w.bum == 1 and w.t > .12 + dl then w.bum = 2 sypnij(w.x, w.y, 1.8, 10, GRUZ, 6) end
		if w.t > .5 + dl then if q.ile < n then stan(w, "a5kstomp") else wolny(w) end end
	end
	-- POMYSŁ: znaki się ustawiają. Złote płytki trzech pierścieni zjeżdżają się w cztery linie; jedna zawsze przechodzi przez kotka
	function S.a5kznaki(w, dt, dx, dy, d, q, fa)
		local n, zap = ({ 2, 3, 3 })[fa], ({ 1.3, 1.2, 1.1 })[fa] local c = zap + 1.15
		if not w.bum then w.bum, q.ile = 1, 0 G.dzwiek("g_gong", 1, .8) G.dzwiek("g_zebatka", .8, .7) H.krzyk("THE SIGNS ALIGN!", "stand behind him when they do", cZ) end
		-- póki koła się rozpędzają, żółw drepcze w stronę kotka, żeby dać się powieźć
		if q.ile < n and w.t > .9 + q.ile * c then
			q.ile += 1 local a, b = kot.x - w.dx, kot.y - w.dy if a * a + b * b < 1 then a, b = 1, 0 end local ka = G.kat(a, b)
			G.dzwiek("g_zebatka", 1, 1.2) G.dzwiek("g_p5znak", .9, .8 + q.ile * .1)
			for i = 0, 3 do local k = ka + i * 90 local x, y = G.kier(k)
				Be.stozek(w.dx, w.dy, k, LUK, RB[4], zap, sila(w, 25, 31), w, function(X, Y)
					for e = 2, 20, 2 do sypnij(X + x * e, Y + y * e, .5 + e * .06, 4, ISK, 9) end
					if i == 0 then G.dzwiek("g_p5laser", 1, .7) G.dzwiek("wielkie", .8, 1.2) G.wstrzas(7) end
					-- żółwia też wożą
					local u, v = w.x - w.dx, w.y - w.dy local e = u * x + v * y
					if w.stan == "a5kznaki" and not q.plecy and e > 1.4 and abs(u * y - v * x) < e * .26 + 1 then
						q.plecy = true G.boli(0, 0, 0, 0, w) w.hp = max(1, w.hp - w.mhp * .025) w.bl = .12 q.pot = {} T.sprzataj(w, nil, true) okno(w, 3.8) G.dzwiek("przewrot", 1.2, .7) G.dzwiek("g_goliat", .9, 1.5) sypnij(w.x, w.y, 2.4, 24, ISK, 9) H.krzyk("FLIPPED!", "nobody hurry, he says", cT)
					end
				end, { kolor = cZ, ef = "oglusz" })
			end
		end
		if w.stan == "a5kznaki" then
			local r = sqrt((w.x - w.dx) ^ 2 + (w.y - w.dy) ^ 2) obrot(w, G.cel(w, dx, dy), 160 * dt)
			if r < 5 then local a, b = dx, dy if r > .6 then a, b = w.x - w.dx, w.y - w.dy end N.idz(w, a, b, 3.4, dt) end
			if w.t > .9 + n * c then wolny(w) end
		end
	end
	-- zatyka jeden pierścień kamienną łapką: czas na nim stoi, a na obu brzegach krzeszą się iskry. Kotek siedzi w środku, a z góry lecą liczby
	local function liczba(w, X, Y, ile, dl)
		local pr, kr = ile // 5, ile % 5 local ex, ey, fx, fy = .7071, .7071, .7071, -.7071 -- ekranowe w prawo i w górę
		local wys = (pr + (kr > 0 and 1 or 0) - 1) * 2.7 / 2
		local function poz(u, v) return X + ex * u + fx * v, Y + ey * u + fy * v end
		for i = 1, pr do local x, y = poz(0, (i - 1) * 2.7 - wys) local a, b = poz(-5, (i - 1) * 2.7 - wys)
			Be.pas(a, b, 135, 10, 1, dl, sila(w, 17, 22), w, function() sypnij(x, y, 2.6, 12, GRUZ, 5) G.dzwiek("uderzenie", .7, .7) G.wstrzas(2) end, { kolor = cK })
			za(w, max(0, dl - .3), function() table.insert(poc, { typ = "a5kbar", x = x, y = y, z = 9, X0 = x, Y0 = y, X = x, Y = y, spad = 9, t = 0, dl = .3, kto = w, po = function() table.insert(poc, { typ = "a5kbar", x = x, y = y, z = 0, stoi = true, t = 0, dl = .8, kto = w }) end }) end) end
		for i = 1, kr do local x, y = poz((i - (kr + 1) / 2) * 3.2, pr * 2.7 - wys)
			Be.strefa(x, y, 1.5, dl + .08, sila(w, 17, 22), w, function() sypnij(x, y, 1, 7, GRUZ, 5) G.dzwiek("g_kamien", .6, 1 + i * .1) end, cK)
			za(w, max(0, dl - .22), function() table.insert(poc, { typ = "a5kdot", x = x, y = y, z = 9, X0 = x, Y0 = y, X = x, Y = y, spad = 9, t = 0, dl = .3, kto = w, po = function() table.insert(poc, { typ = "a5kdot", x = x, y = y, z = 0, stoi = true, t = 0, dl = .8, kto = w }) end }) end) end
	end
	function S.a5kzator(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum = 1 local i = ktory(mniej(w)) q.zat = i local a = G.kat(w.x - w.dx, w.y - w.dy) local x, y = G.kier(a)
			table.insert(poc, { typ = "a5kzat", x = w.dx + x * SRO[i], y = w.dy + y * SRO[i], z = 0, stoi = true, t = 0, dl = 6.2, kto = w })
			G.dzwiek("g_zebatka", 1, .5) G.dzwiek("g_trzask", 1, .6) G.wstrzas(6) H.krzyk("TIME JAM!", "stay on the stopped ring", cT)
			for e = 1, 2 do local r = e == 1 and RB[i] or min(19, RB[i + 1]) if r > 1 then local ile = (r > 12 and 5 or r > 9 and 4 or 3) + fa // 2 for k = 0, ile - 1 do
				table.insert(poc, { typ = "a5kiskra", x = w.dx, y = w.dy, X0 = w.dx, Y0 = w.dy, X = w.dx, Y = w.dy, z = .2, stoi = true, t = -.7, dl = 4.6, vx = r, vy = (k * 360 / ile + (e == 1 and 0 or 30)) / 10, a5s = 1, kto = w }) end end end
			za(w, 1.2, function() liczba(w, kot.x, kot.y, ({ 2, 3, 4 })[fa], .95) end) za(w, 2.9, function() liczba(w, kot.x, kot.y, ({ 6, 6, 7 })[fa], .95) end)
			if fa > 1 then za(w, 4, function() liczba(w, kot.x, kot.y, 3, .9) end) end
			za(w, 5.1, function() podskok(w, i, 1.1, 26, 32) G.dzwiek("g_zebatka", 1, 1.5) end)
		end
		obrot(w, G.cel(w, dx, dy), 140 * dt)
		if w.t > 6.5 then wolny(w) end
	end
	-- liczy na głos: każda liczba spada na kotka jako kropki i pręty
	function S.a5kliczy(w, dt, dx, dy, d, q, fa)
		local l = ({ { 3, 6, 8 }, { 4, 7, 11 }, { 6, 9, 13 } })[fa] local c = ({ 1.35, 1.25, 1.12 })[fa]
		if not w.bum then w.bum, q.ile = 1, 0 G.dzwiek("g_kamien", .8, 1.3) end
		obrot(w, G.cel(w, dx, dy), 160 * dt)
		if q.ile < 3 and w.t > .45 + q.ile * c then q.ile += 1 liczba(w, kot.x + G.zx(w, .4), kot.y + G.zy(w, .4), l[q.ile], 1) G.dzwiek("g_kruk", .3, .6) G.dzwiek("klik", .8, .5 + q.ile * .2) end
		if w.t > .7 + 3 * c then wolny(w) end
	end
	-- z bliska: chowa się i wiruje, fala idzie od skorupy na zewnątrz
	function S.a5kskor(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum = 1 G.dzwiek("g_kamien", .9, .6) G.dzwiek("g_turla", .9, 1.2)
			for i = 1, fa > 1 and 3 or 2 do Be.stozek(w.x, w.y, 0, 180, 1.8 + i * 3, .6 + (i - 1) * .42, sila(w, 20, 26), w, function(X, Y) local r = 1 + i * 3 for e = 0, 7 do local a = e * pi / 4 sypnij(X + cos(a) * r, Y + sin(a) * r, .6, 3, GRUZ, 7) end G.dzwiek("uderzenie", .8, .8 + i * .1) G.wstrzas(3) end, { od = i == 1 and 0 or i * 3 - 1.2 }) end
		end
		if w.t > .35 and w.t < 1.9 then w.rot = (w.rot + 1100 * dt) % 360 end
		if w.t > 2.2 then wolny(w, .3) end
	end
	-- OD 66 %: REWIND. Dwa pierścienie zaświecają się od razu. Tam, gdzie kotek stoi na znak zegara, za chwilę wróci, chce czy nie chce
	function S.a5kcofka(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum = 1 local i = ktory(mniej(w)) local s = i == 2 and (los(0, 1) < .5 and 1 or 3) or 2 q.dobry = s -- bezpieczny jest pierścień obok
			for k = 1, 3 do if k ~= s then podskok(w, k, 4.5, 27, 33) end end
			G.dzwiek("g_p4tik", 1, .7) H.krzyk("REWIND!", "you will come back to the paw print", cT)
			za(w, 1.7, function() table.insert(poc, { typ = "a5kcof", x = kot.x, y = kot.y, z = 0, stoi = true, t = 0, dl = 2.5, kto = w }) G.dzwiek("g_p4gong", .8, 1.4) end)
			za(w, 2, function() liczba(w, kot.x, kot.y, fa == 3 and 8 or 6, .9) end) za(w, 3.05, function() liczba(w, kot.x, kot.y, 3, .85) end)
		end
		obrot(w, G.cel(w, dx, dy), 160 * dt) if w.t > .1 and w.t < 4.2 then local k = floor(w.t / .5) if q.tik ~= k then q.tik = k G.dzwiek("g_p4tik", .6, 1.4 - k * .06) end end
		if w.t > 4.9 then q.tik = nil wolny(w) end
	end
	-- OD 33 %: wielkie odliczanie. Pierścienie podskakują coraz szybciej, arena drży, wszyscy wstrzymują oddech... i nic. Pomyliły mu się dni
	function S.a5kodlicza(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile = 1, 0 G.dzwiek("g_gong", 1.2, .6) H.krzyk("THE BIG COUNTDOWN!", "something huge comes at zero", cC) end
		obrot(w, G.cel(w, dx, dy), 160 * dt)
		local KO = { 3, 2, 1, 3, 2, 1, 2 }
		if q.ile < 6 and w.t > 1 + q.ile * .82 then
			q.ile += 1 local i = q.ile % 3 == 1 and ktory(mniej(w)) or KO[(q.ile + (q.sp or 0)) % 7 + 1] podskok(w, i, .95, 20, 26) if q.ile > 4 then podskok(w, i % 3 + 1, .95, 20, 26) end
			G.dzwiek("g_gong", .8, .7 + q.ile * .08) H.krzyk(tostring(6 - q.ile), "", cC)
		end
		if q.ile == 6 and w.t > 6.6 and w.bum == 1 then w.bum = 2 H.krzyk("0", "", cC) G.wstrzas(9) G.dzwiek("g_wdech", 1.2, .5) end
		if w.t > 7.7 then
			q.wst = true G.dzwiek("g_p3slon", .9, .8) G.dzwiek("g_pop", 1, 1) sypnij(w.x, w.y, 2.6, 60, KONF, 12) H.krzyk("OOPS. WRONG DAY.", "he was off by one", cT) okno(w, 3.6)
		end
	end
	function S.a5kprzest(w, dt)
		if not w.bum then w.bum = 1 w.nieczula = true T.sprzataj(w, nil, true) T.mozg(w).wst = nil G.dzwiek("g_kamien", 1.1, .5) G.dzwiek("g_zebatka", 1.1, 1.4) G.wstrzas(7) H.krzyk(w.fazaB == 2 and "FASTER, YEARS!" or "SPIN, DAYS, SPIN!", w.fazaB == 2 and "he can also turn it back" or "he starts counting down", cZ) end
		w.rot = (w.rot + 700 * dt) % 360 if los(0, 1) < dt * 16 then sypnij(w.x, w.y, 2.2, 2, ISK, 9) end
		if w.t > 1.9 then w.nieczula = nil wolny(w, .3) end
	end
	local POPIS = { { "a5kznaki", "a5kliczy", "a5kzator" }, { "a5kcofka", "a5kznaki", "a5kliczy", "a5kzator" }, { "a5kodlicza", "a5kznaki", "a5kcofka", "a5kzator", "a5kliczy" } }
	RU.a5kal = T.petla(S, POPIS, "a5kstomp", function(w, dt, dx, dy, d)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if d > 4.5 and (w.x + dx * .1 - w.dx) ^ 2 + (w.y + dy * .1 - w.dy) ^ 2 < 90 then w.stan = "idzie" N.gonKota(w, dx, dy, 3.2, dt) else w.stan = "stoi" end
	end)
end

-- ---------- pierścienie: kręcą się u każdego gracza, każdy wiezie własnego kotka ----------
local FR = { a5kiskra = function(p) return floor(p.t * 14 + p.vy) % 4 end, a5kzat = function(p) return p.t < .08 and 0 or p.t < .16 and 1 or 2 end, a5kcof = function(p) return floor(p.t * 9) % 8 end }
local bol, KOF, ZAT, SEK = 0, nil, nil, nil
local function wiez(o, w, dt) -- przesuwa po łuku; o = kotek albo żółw
	local a, b = o.x - w.dx, o.y - w.dy local r = sqrt(a * a + b * b) if r < .3 or r > 20.5 then return end
	local v = math.clamp(om[ktory(r)] * pi / 180 * r, -3.4, 3.4) G_.rusz(o, -b / r * v * dt, a / r * v * dt)
end
function B.krok(dt)
	KOF, ZAT, SEK, bol = nil, nil, nil, max(0, bol - dt)
	local w = H.szukaj(G_, "a5kal")
	for _, p in Be_.poc do local f = FR[p.typ] if f then p.fr = f end
		if p.typ == "a5kcof" then KOF = p elseif p.typ == "a5kzat" and p.dl - p.t > .25 and w then ZAT = ktory(sqrt((p.x - w.dx) ^ 2 + (p.y - w.dy) ^ 2))
		elseif p.typ == "a5kiskra" and w then
			local a = (p.vy * 10 + max(0, p.t + .7) * (p.vx > 10 and 44 or -52)) * pi / 180 p.x, p.y = p.X0 + sin(a) * p.vx, p.Y0 - cos(a) * p.vx p.z = p.t < 0 and -1.5 * (-p.t / .7) or .2
			if p.t > 0 and bol <= 0 and kot.hp > 0 and kot.niet <= 0 and w.hp > 0 and (p.x - kot.x) ^ 2 + (p.y - kot.y) ^ 2 < .95 then bol = .6 G_.boli(N_.sila(w, 13, 17), 0, 0, 0, w, "ogien") G_.dzwiek("g_prad", .7, 1.3) end
		end
	end
	for _, s in Be_.strefy do if s.ks == "st" and s.kto and s.kto.typ == "a5kal" then
		if s.luk == LUK then if not SEK then SEK = s end elseif s.luk > 170 and s.dl - s.t < .03 and (s.ro == RB[2] or s.ro == RB[3] or s.ro == RB[4]) then skok[s.od < 1 and 1 or s.od < 10 and 2 or 3] = .3 end
	end end
	for i = 1, 3 do skok[i] = max(0, skok[i] - dt) end
	if not w then return end
	local zyw = w.hp > 0 and not w.umar and not w.czeka local moc = zyw and w.stan ~= "scena" and ({ 1, 1.2, 1.4 })[w.fazaB or 1] or .25
	if w.stan == "a5kznaki" and not SEK then moc *= 2.3 elseif w.stan == "a5kcofka" then moc *= -1.3 elseif w.stan == "a5kprzest" then moc *= 3 end
	for i = 1, 3 do
		om[i] = OM[i] * moc if ZAT == i then om[i] = 0 end
		-- złote znaki są na każdym pierścieniu co 90 stopni i muszą zdążyć na miejsce: pierścień sam dobiera pęd
		if SEK then local o = max(.03, SEK.dl - SEK.t) local r = (SEK.rot - ang[i] + 45) % 90 - 45 om[i] = math.clamp(r / o * 1.6, -90, 90) end
		ang[i] = (ang[i] + om[i] * dt) % 360
	end
	if not zyw or w.stan == "scena" then return end
	if kot.hp > 0 and not kot.scena and (kot.x - w.dx) ^ 2 + (kot.y - w.dy) ^ 2 < 420 then
		wiez(kot, w, dt)
		-- cofka: na chwilę przed końcem kotek ślizga się tam, gdzie zostawił łapkę
		if KOF then
			if not KOF.mx then KOF.mx, KOF.my = kot.x, kot.y end
			KOF.x, KOF.y = KOF.mx, KOF.my local o = KOF.dl - KOF.t
			if o < .34 then local e = 1 - math.exp(-13 * dt) G_.rusz(kot, (KOF.mx - kot.x) * e, (KOF.my - kot.y) * e) if not KOF.sz then KOF.sz = true G_.dzwiek("g_wdech", .9, 1.8) end for _ = 1, 2 do G_.kostka(kot.x, kot.y, .6, TJ, 3) end end
		end
	end
	if not (G_.gosc and G_.gosc()) and w.stan ~= "a5kokno" then wiez(w, w, dt) end
end
function B.czysc() KOF, ZAT, SEK = nil, nil, nil ang = { 20, 65, 10 } skok = { 0, 0, 0 } end
local PL, wal = {}, nil
local function plytka(r, i, z, s) local k = r * 100 + i * 20 + z * 2 + (s and 1 or 0) if not PL[k] then PL[k] = M.plytka(r * 22.5, i, z, s) end return PL[k] end
function B.podloga(ekran)
	local w = H.szukaj(G_, "a5kal") if not w or (w.dx - kot.x) ^ 2 + (w.dy - kot.y) ^ 2 > 1400 then return end
	wal = wal or H.plyn(KJ, PAL.a5per, KC, K, 6)
	for i = 1, 3 do if skok[i] > 0 then wal(ekran, w.dx, w.dy, min(19.5, RB[i + 1]), 1, 0, nil, i == 1 and 0 or RB[i] + 1) end end
	for i = 1, 3 do
		local n, z = ILE[i], skok[i] > 0 and .7 * sin(skok[i] / .3 * pi) + .4 or 0
		for k = 0, n - 1 do
			local a = ang[i] + k * 360 / n local x, y = sin(a * pi / 180), -cos(a * pi / 180) local X, Y = ekran(w.dx + x * SRO[i], w.dy + y * SRO[i])
			local zl = k % (n // 4) == 0 -- przy ustawianiu złote świecą
			if X > O.cx - 60 and X < O.cx + O.FW + 60 and Y > O.cy - 40 and Y < O.cy + O.FH + 50 then O.duszek(plytka(floor(a / 22.5 + .5) % 16, i, zl and 0 or k % 4 + 1, zl and SEK ~= nil), X, Y, z) end
		end
	end
	if ZAT then local X, Y = ekran(w.dx, w.dy) O.krag(X, Y, min(19.4, RB[ZAT + 1]), 0, cT) if ZAT > 1 then O.krag(X, Y, RB[ZAT], 0, cT) end end
	-- płytki zakryły ostrzeżenia, więc idą na wierzch jeszcze raz
	for _, s in Be_.strefy do local X, Y = ekran(s.x, s.y) if s.ks == "st" then O.luk(X, Y, s.rot, s.luk, s.od, min(s.ro, 21), s.t / s.dl, s.kolor or cC) elseif s.ks == "pas" then O.tor(X, Y, s.rot, s.od, s.ro, s.sz, s.t / s.dl, s.kolor or cC) else O.krag(X, Y, s.ro, s.t / s.dl, s.kolor or cC) end end
end

-- ---------- scenki ----------
-- Kalendarz leży na środku areny jak zwykły kamień. Zaczyna się kręcić, wstaje, spod spodu wychodzą łapy, potem bardzo powoli głowa. Ziewa. Zapomniał, po co wstał. Przypomina sobie.
B.SCENKI.a5kal = { dl = 6.4, im = 3.6, f = function(w, t, N)
	local G = N.G
	w.fazaB, w.wol, w.stan, w.z, w.x, w.y = 1, nil, "scena", 0, w.dx, w.dy
	if t < 1.8 then w.rot, w.an, w.fr = 45 + max(0, t - .5) ^ 2 * 130, "skorupa", 0 if t > .5 and N.raz("kr" .. floor(t / .22)) then G.dzwiek("g_zebatka", .5 + t * .2, .5 + t * .3) N.pyl(w.x, w.y, 2.4, 4, GRUZ, 4) end
	elseif t < 3.1 then w.rot, w.an, w.fr = 45, "wstyd", 0 w.an = t < 2.3 and "skorupa" or "pada" w.fr = t < 2.3 and 0 or 1 if N.raz("wst") then G.dzwiek("g_kamien", 1, .6) G.wstrzas(5) N.pyl(w.x, w.y, 2.6, 24, GRUZ, 6) end if t > 2.4 and N.raz("chr") then G.dzwiek("g_wdech", 1, .5) end
	elseif t < 4 then w.an, w.fr = "pada", 0 if N.raz("zi") then G.dzwiek("g_wielblad", .8, .5) end
	elseif t < 4.8 then w.an, w.fr = "licz", floor((t - 4) * 5) % 4 if N.raz("kl" .. floor(t / .2)) then G.dzwiek("klik", .7, 1 + (t - 4) * .5) end
	else w.an, w.fr = "ryk", floor(t * 6) % 2 if N.raz("ry") then G.dzwiek("g_goliat", 1.3, .8) G.dzwiek("g_gong", 1, .7) G.wstrzas(9) G.krag(w.x, w.y, 8, .7, cZ) G.krag(w.x, w.y, 13.4, .9, cT) N.pyl(w.x, w.y, 3, 24, ISK, 9) end end
end }
-- Koniec: ziewa, mruczy „jutro dokończę”, chowa się w skorupie. Koło zwalnia, staje, z kalendarza spada jedna kartka-płytka, a na wierzchu wyrasta kwiatek.
B.SMIERC.a5kal = { dl = 6.4, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.pod, w.stan, w.rot, w.wol = w.sx, w.sy, 0, nil, "scena", 45, nil
	if t < 1.3 then w.an, w.fr = "plecy", floor(t * 7) % 4 w.z = abs(sin(t * 5)) * (1.3 - t) if N.raz("p" .. floor(t / .4)) then G.dzwiek("przewrot", .8, .7) end
	elseif t < 2.3 then w.an, w.fr = "pada", 0 if N.raz("z") then G.dzwiek("g_wielblad", .9, .45) end
	elseif t < 3.2 then w.an, w.fr = "pada", 1
	else
		w.an, w.fr = "pada", 2 local v = max(0, 5 - t) w.rot = 45 + 200 * (1 - v / 1.8) - 20 if N.raz("k" .. floor((t - 3.2) ^ .6 * 7)) and t < 5 then G.dzwiek("g_zebatka", .6, 1.1 - (t - 3.2) * .3) end
		if t > 5 then w.rot = 45 if N.raz("kw") then G.dzwiek("g_pop", .8, 1.3) G.dzwiek("g_dzwon", .8, 1.2) N.pyl(w.x, w.y, 1.4, 26, KONF, 6, 4) end end
	end
end }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza) % 8 elseif st == "scena" then return w.an or "stoi", w.fr or 0 elseif st == "ryczy" then return "ryk", floor(czas * 6) % 2
	elseif st == "a5kstomp" then local dl = ({ 1, .92, .84 })[w.fazaB or 1] + .12 return "lapa", t < .2 and 0 or t < dl - .06 and 1 or t < dl + .1 and 2 or 3
	elseif st == "a5kznaki" then return "znaki", floor(czas * 7) % 2 elseif st == "a5kzator" then if t < .7 then return "lapa", t < .2 and 1 or 2 end return "licz", floor(t * 3) % 4
	elseif st == "a5kliczy" then return "licz", floor(t * 4) % 4 elseif st == "a5kskor" or st == "a5kprzest" then return "skorupa", floor(czas * 12) % 2
	elseif st == "a5kcofka" then return "znaki", floor(czas * 5) % 2 elseif st == "a5kodlicza" then if t > 6.6 then return "ryk", floor(czas * 9) % 2 end return "licz", floor(t / .82) % 4
	elseif st == "a5kokno" or st == "oglusz" then if q and q.wst then return "wstyd", floor(t * 3) % 2 end return "plecy", floor(t * 6) % 4 end
	return "stoi", floor(czas * 2.4) % 4
end
local OSI = { stoi = true, idzie = true }
function B.rysuj(w, duszek, czas, r)
	local an, f = B.poza(w, czas)
	if an == "plecy" then r = (r + 8) % 16 end if not OSI[an] and an ~= "skorupa" then r = floor((r + 1) / 2) % 8 * 2 end
	local szyb = an == "znaki" and 14 or an == "skorupa" and 18 or 3 local k = floor(czas * szyb) % 4 if an == "idzie" then k = f // 2 end if an == "stoi" then k = f end
	return duszek(`a5k{an}{r}/{f}/{k}`, M.zolw, r * 22.5, an, f, k)
end
function B.zadania(d)
	for r = 0, 15 do
		for f = 0, 3 do d(`a5kstoi{r}/{f}/{f}`, M.zolw, r * 22.5, "stoi", f, f) end for f = 0, 7 do d(`a5kidzie{r}/{f}/{f // 2}`, M.zolw, r * 22.5, "idzie", f, f // 2) end
		if r % 2 == 0 then for f = 0, 3 do for k = 0, 3 do d(`a5klapa{r}/{f}/{k}`, M.zolw, r * 22.5, "lapa", f, k) if f < 2 then d(`a5kznaki{r}/{f}/{k}`, M.zolw, r * 22.5, "znaki", f, k) end end end end
	end
	for r = 0, 15 do for i = 1, 3 do for z = 0, 4 do d(`a5kpl{r}{i}{z}`, function() return plytka(r, i, z, false) end) end end end
end
return B
