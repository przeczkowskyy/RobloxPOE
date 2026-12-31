--!native
--!optimize 2
-- Boss pustyni 4: THE SUNDIAL SULTAN. Mechaniczny sułtan stoi pośrodku tarczy zegara słonecznego, a jego cień jest wskazówką: tyka godzina po godzinie i uderza tam, gdzie zastanie kotka.
-- Jeden pomysł: czas i cień. Południe pali wszystko poza cieniem kolumn, wskazówki zamiatają tarczę, czas staje i rusza, gong wybija godziny, piasek zwęża arenę, a na końcu czas się cofa. Gdy sułtan pomyli godzinę, zacina się i wyskakuje kukułka.
-- Wygląd jest w Pus4d.luau.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local M = require(script.Parent.Pus4d)
local B = { POC = M.POC, SCENKI = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZLO, MO, MOJ = PAL.papier, PAL.zloto, PAL.p4mos, PAL.p4mosj
local g = Random.new()

B.T = {
	p4sultan = { n = "THE SUNDIAL SULTAN", hp = 240000, bije = 3.9, exp = 300, zl = { 480, 640 }, r = 2.4, wys = 6.4, pas = 11.6, prog = 40, hoj = 6, od = 40, odr = 0, panc = 32, zyw = 15, boss = true, dud = true, kol = { ZLO, MO, PAL.p4gra, PAL.p4kop, PAL.p4fio } },
	p4spare = { n = "SPARE TIME", hp = 900, exp = 6, zl = { 1, 4 }, r = 1.2, wys = 3, pas = 4.6, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, stoi = true, dud = true, kol = { ZLO, PAL.p4szkj, PAL.p4mosc, PAL.p4zlb } },
}
B.STANY = { "p4tyka", "p4niebo", "p4wsk", "p4staje", "p4gong", "p4sypie", "p4cofa", "p4okno", "p4wir", "p4przest", "p4rosnie", "p4pada" }
local TIK = { .46, .37, .3 } -- co ile sekund cień przeskakuje o godzinę
local UD = { .64, .56, .5 } -- ile trwa zapowiedź ciosu cienia
local SILA = { 1, 1.12, 1.25 } -- o ile mocniej bije w kolejnych fazach
local PIA, TRYBY, SZKLO = { PAL.ppiasek, PAL.ppiasekj, PAL.ppiasekc }, { ZLO, MO, MOJ, PAL.p4mosc }, { PAL.p4szk, PAL.p4szkj, PAP }
-- godzina na tarczy (0 = XII) -> kierunek w stopniach i na odwrót; tak samo leżą cyfry na planszy (mapa_pus4.py)
local function rotG(h) return (225 - 30 * h) % 360 end
local function godz(r) return floor(((225 - r) % 360) / 30 + .5) % 12 end
local G_, Be_ = nil, nil

function B.start(N, RU)
	local G, Be, kot, obrot, los, sypnij, poc = N.G, N.Be, N.kot, N.obrot, N.los, N.sypnij, N.poc
	G_, Be_ = G, Be
	local cZLO, cFIO, cBL, cPIA = O.c(PAL.p4zlb), O.c(PAL.p4fioj), O.c(PAL.p4blask), O.c(PAL.ppiasekj)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	-- pamięć walki: ozyw i uspokoj zerują w.wol. h = godzina cienia, hist = trzy ostatnie ataki, które umie powtórzyć
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0, h = 6, hist = {}, blisko = 0 } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.odp = odp or ({ .6, .45, .3 })[w.fazaB or 1] end
	local function okno(w, dl) stan(w, "p4okno") mozg(w).okno = dl G.dzwiek("g_p4spr", 1, 1) G.dzwiek("g_p4kuku", 1, 1) sypnij(w.x, w.y, 2, 14, TRYBY, 7) end
	local function pamietaj(q, f) table.insert(q.hist, f) if #q.hist > 3 then table.remove(q.hist, 1) end end
	local function kasuj(w) for _, v in G.wrogowie do if v.pan == w and v.hp > 0 then if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 sypnij(v.x, v.y, 1.2, 16, PIA, 6) end end end
	-- iskry wzdłuż godziny, na którą spadł cień
	local function smuga(w, rot, kol, n) local x, y = G.kier(rot) for i = 1, n or 5 do sypnij(w.x + x * (2 + i * 2.8), w.y + y * (2 + i * 2.8), .8 + i * .2, 3, kol, 6) end end
	-- cień wskazówki pada pasem, nie wycinkiem: O.luk przy każdym wąskim wycinku przegląda cały ekran, a tu bywa ich naraz dziewięć
	local function klin(w, rot, dl, a, b, f, k, sz) return Be.pas(w.x, w.y, rot, 19, sz or 2.3, dl, sila(w, a, b), w, f, { od = 1.5, kolor = k }) end
	-- pas równoległy do kierunku rot, odsunięty o bok w prawo od środka tarczy
	local function plat(w, rot, bok, od, za, sz, dl, dmg, f, op) local x, y = G.kier(rot + 90) op.od = od return Be.pas(w.x + x * bok, w.y + y * bok, rot, za, sz, dl, dmg, w, f, op) end
	-- zatrzymane tryby: linie pokazują, dokąd polecą; po chwili ruszają wszystkie naraz
	local function zamroz(w, l, dl, k)
		for _, t in l do
			local x, y = G.kier(t[3]) table.insert(poc, { typ = "p4stoi", x = t[1], y = t[2], z = .7, t = 0, dl = dl, stoi = true, kto = w, fr = function(p) return floor(p.t * 6 + t[1]) % 2 end })
			Be.pas(t[1], t[2], t[3], 13, .5, dl, 0, w, function() table.insert(poc, { typ = "p4tryb", x = t[1], y = t[2], z = .7, vx = x * 17, vy = y * 17, t = 0, dl = 1.2, dmg = sila(w, 17, 22), kto = w, r = .75 }) end, { od = .6, kolor = k or cBL })
		end
	end
	local S = {} -- S[stan](w, dt, dx, dy, d, q, fa)

	-- TICK-TOCK: cień tyka w stronę kotka i na jego godzinie uderza. Trzeci cios spada na kilka godzin naraz. Trzy pudła z rzędu = zacięty mechanizm
	function S.p4tyka(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.cios, q.pudla, q.tik, q.bije, q.gdzie = true, 0, 0, .2, nil, {} end
		obrot(w, rotG(q.h), 520 * dt)
		if q.bije then
			if w.t > q.bije then
				q.bije, q.tik = nil, TIK[fa] * .6
				if q.cios >= 3 then local l = q.gdzie pamietaj(q, function(k) for _, r in l do klin(w, r, 1.1, 18, 23, function() smuga(w, r, SZKLO) end, k) end end) if q.pudla >= 3 then okno(w, 2.5) else wolny(w) end end
			end
			return
		end
		q.tik -= dt
		if q.tik > 0 then return end
		q.tik = TIK[fa]
		local ile = (godz(G.kat(dx, dy)) - q.h + 6) % 12 - 6
		if ile ~= 0 then
			q.h = (q.h + (ile > 0 and 1 or -1) * (abs(ile) > 3 and 2 or 1)) % 12 G.dzwiek("g_p4tik", .8, q.h % 2 == 0 and 1 or .86) return
		end
		-- jego godzina wybiła
		q.cios += 1 q.bije = w.t + UD[fa] + .12
		local hp, n = kot.hp, q.cios == 3 and (fa == 3 and 4 or 3) or 1
		for i = 0, n - 1 do
			local r = (rotG(q.h) + i * 360 / n) % 360 q.gdzie[q.cios + i] = r
			klin(w, r, UD[fa], n > 1 and 24 or 19, n > 1 and 29 or 24, function()
				smuga(w, r, TRYBY) if i > 0 then return end
				G.wstrzas(n > 1 and 5 or 3) G.dzwiek(n > 1 and "wielkie" or "uderzenie", .9, n > 1 and 1.1 or .8) G.dzwiek("g_p4gong", n > 1 and .8 or .4, n > 1 and .8 or 1.4)
				if kot.hp >= hp - 1 then q.pudla += 1 end
			end)
		end
	end
	-- HIGH NOON: nad turbanem staje słońce i pali całą tarczę. Bezpiecznie jest tylko w cieniu czterech kolumn, a cienie przesuwają się z każdym błyskiem
	function S.p4niebo(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.nas, q.str = true, 0, .5, los(0, 1) < .5 and 1 or -1 q.kat = -q.str * 13 G.dzwiek("g_p4blask", 1, .8) end
		obrot(w, 45, 200 * dt)
		local n = fa == 1 and 3 or 4
		if q.ile < n and w.t > q.nas then
			local dl = q.ile == 0 and 1.75 or fa == 3 and .9 or 1.05
			q.ile += 1 q.nas = w.t + dl + .12 local o = q.kat q.cienie = o q.kat += q.str * (26 / (n - 1))
			-- cztery kwadratowe płaty słońca, między nimi pasy cienia od kolumn; środek tarczy pali się krzyżem
			local dmg, h, l = sila(w, 27, 33), 2.4, 8.2
			for k = 0, 3 do plat(w, k * 90 + o, h + l, h, h + l * 2, l, dl, dmg, k == 0 and function()
				G.wstrzas(5) G.dzwiek("wybuch", .8, 1.3) G.krag(w.x, w.y, 18, .4, cZLO) for _ = 1, 22 do local a, r = los(0, 2 * pi), los(4, 18) sypnij(w.x + cos(a) * r, w.y + sin(a) * r, .8, 2, { PAL.p4zlb, PAP, ZLO }, 7) end
			end or nil, { kolor = cZLO, ef = "ogien" }) end
			for k = 0, 1 do plat(w, k * 90 + o, 0, -9.2, 9.2, h, dl, dmg, nil, { kolor = cZLO, ef = "ogien" }) end
			if q.ile > 1 then G.dzwiek("g_p4tik", 1, .7) end
		end
		if q.ile >= n and w.t > q.nas + .1 then
			local o = q.cienie q.cienie = nil pamietaj(q, function(k) for i = 0, 3 do klin(w, 45 + i * 90 + o, 1.1, 18, 23, function() smuga(w, 45 + i * 90 + o, SZKLO) end, k) end end)
			okno(w, 1.9)
		end
	end
	-- HANDS OF TIME: wskazówki zamiatają tarczę: długa szybko, krótka powoli. Od drugiej fazy w połowie ruszają wstecz
	function S.p4wsk(w, dt, dx, dy, d, q, fa)
		local ile = fa == 1 and 3.6 or 2.6
		if not w.bum then
			w.bum, q.ile, q.str = true, 0, los(0, 1) < .5 and 1 or -1 local a = math.atan2(dy, dx) q.m, q.g = a - q.str * 1.5, a + q.str * 2
			G.dzwiek("g_p4tryby", 1, .9)
		end
		local n = fa == 1 and 1 or 2
		if q.ile < n and w.t > .3 + q.ile * (ile + 1.1) then
			q.ile += 1 local s, up = q.ile == 1 and q.str or -q.str, q.ile == 1 and 1.05 or .8
			q.pm = Be.promien({ x = w.x, y = w.y, a = q.m, da = s * (fa == 3 and 1.25 or 1.05), od = 2.6, za = 19, uprz = up, dl = ile, sz = .55, dmg = sila(w, 20, 25), kto = w, dluga = true })
			q.pg = Be.promien({ x = w.x, y = w.y, a = q.g, da = s * .34, od = 2.6, za = 13, uprz = up, dl = ile, sz = 1, dmg = sila(w, 25, 30), kto = w }) if q.ile == 2 then G.dzwiek("g_p4tryby", 1, 1.4) end
			if q.ile == 1 then local a, da = q.m, s pamietaj(q, function() Be.promien({ x = w.x, y = w.y, a = a, da = da * 1.1, od = 2.6, za = 19, uprz = 1.1, dl = 1.5, sz = .6, dmg = sila(w, 18, 23), kto = w }) end) end
		end
		if q.pm then q.m = q.pm.a q.g = q.pg.a obrot(w, math.deg(q.m) + 90, 400 * dt) if floor(w.t / .3) ~= floor((w.t - dt) / .3) then G.dzwiek("g_p4tik", .6, 1.2) end end
		if w.t > .3 + n * (ile + 1.1) + .1 then q.pm = nil okno(w, 1.8) end
	end
	-- STOP THE CLOCK: rozrzuca tryby, zatrzymuje czas i pokazuje, dokąd polecą; potem ruszają wszystkie naraz, co drugi prosto w kotka
	function S.p4staje(w, dt, dx, dy, d, q, fa)
		local n, ka = fa == 1 and 2 or 3, 8
		if not w.bum then w.bum, q.ile, q.tr, q.a0 = true, 0, {}, los(0, 45) end
		if q.ile < n then
			w.rot = (w.rot + 420 * dt) % 360
			if w.t > .35 + q.ile * .3 then
				q.ile += 1 G.dzwiek("rzut", .9, .8) G.dzwiek("g_p4tryby", .5, 1.5)
				for i = 0, ka - 1 do local r = q.a0 + q.ile * 17 + i * 360 / ka local x, y = G.kier(r) local p = { typ = "p4tryb", x = w.x + x * 2.8, y = w.y + y * 2.8, z = .7, vx = x * 11, vy = y * 11, t = 0, dl = 1.6, dmg = sila(w, 15, 19), kto = w, r = .75, kr_ = r } table.insert(poc, p) table.insert(q.tr, p) end
			end
		elseif q.ile == n and w.t > .35 + n * .3 + .32 then
			q.ile += 1 obrot(w, G.cel(w, dx, dy), 360)
			local l = {}
			for i, p in q.tr do local e = table.find(poc, p) if e and (p.x - w.dx) ^ 2 + (p.y - w.dy) ^ 2 < 400 then table.remove(poc, e) table.insert(l, { p.x, p.y, i % 2 == 0 and G.kat(kot.x + G.zx(w, .35) - p.x, kot.y + G.zy(w, .35) - p.y) or p.kr_ + 180 }) end end
			q.tr = {} G.dzwiek("g_p4klik", 1.2, .6) G.dzwiek("lod", .8, 1.2) G.krag(w.x, w.y, 17, .5, cBL)
			local dl = fa == 3 and 1.15 or 1.35 zamroz(w, l, dl) q.kon = w.t + dl
			local m = {} for i = 1, #l, 2 do table.insert(m, l[i]) end pamietaj(q, function(k) zamroz(w, m, 1.15, k) end)
		end
		if q.ile > n and q.kon and w.t > q.kon then q.kon = nil G.dzwiek("g_p4gong", .9, 1.5) G.dzwiek("zryw", 1, .8) G.wstrzas(4) end
		if q.ile > n and not q.kon and w.t > .35 + n * .3 + 2.2 then okno(w, 1.7) end
	end
	-- THE GONG: trzy uderzenia gongu zapalają trzy godziny. Trzeba je zapamiętać: po chwili w tej samej kolejności tylko one są bezpieczne
	function S.p4gong(w, dt, dx, dy, d, q, fa)
		local sz = fa == 3 and .58 or .7
		if not w.bum then
			w.bum, q.ile, q.lg = true, 0, {} local h = godz(G.kat(dx, dy)) + (los(0, 1) < .5 and 1 or -1)
			for i = 1, 3 do q.lg[i] = h % 12 h += (los(0, 1) < .5 and 1 or -1) * (los(0, 1) < .4 and 1 or 2) end if q.lg[3] == q.lg[1] then q.lg[3] = (q.lg[1] + 1) % 12 end
		end
		if q.ile < 3 and w.t > .4 + q.ile * sz then
			q.ile += 1 local r = rotG(q.lg[q.ile]) q.bam = w.t G.dzwiek("g_p4gong", 1.1, .8 + q.ile * .2) G.wstrzas(2)
			-- godzina zapala się rzędem lamp (samo ostrzeżenie, nie bije)
			local x, y = G.kier(r) for i = 0, 3 do Be.strefa(w.x + x * (4.6 + i * 4), w.y + y * (4.6 + i * 4), 1.5 + i * .3, sz * .92, 0, w, nil, cZLO) end smuga(w, r, { PAL.p4zlb, PAP }, 5)
		end
		if q.ile > 0 and q.ile <= 3 then obrot(w, rotG(q.lg[q.ile]), 700 * dt) end
		local od, co = .4 + 3 * sz + .3, fa == 3 and 1.15 or 1.3
		while q.ile >= 3 and q.ile < 6 and w.t > od + (q.ile - 3) * co do
			q.ile += 1 local r = rotG(q.lg[q.ile - 3]) q.rz = r
			local dmg, dl, h = sila(w, 27, 33), co * .84, 2.9
			for k = -1, 1, 2 do plat(w, r, k * (h + 8.2), -18, 19, 8.2, dl, dmg, nil, {}) end
			plat(w, r + 180, 0, -2.4, 19, h, dl, dmg, function() q.bam = w.t G.dzwiek("g_p4gong", 1.2, .7) G.wstrzas(6) G.krag(w.x, w.y, 17, .35) for i = 1, 11 do if i % 2 == 1 then smuga(w, r + i * 30, TRYBY, 4) end end end, {})
		end
		if q.ile > 3 then obrot(w, q.rz, 700 * dt) end
		if w.t > od + 3 * co + .2 then local l = q.lg pamietaj(q, function(k) for _, h in l do klin(w, rotG(h), 1.1, 18, 23, function() smuga(w, rotG(h), SZKLO) end, k) end end) okno(w, 1.9) end
	end
	-- SANDS RUN OUT: na tarczy staje klepsydra, a piasek zjada arenę od brzegu. Rozbita klepsydra = długie zacięcie; kto nie zdąży, dostaje całym czasem naraz
	function S.p4sypie(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum, q.ile, q.nas, q.R = true, 0, .9, 17.5 q.szk = nil
			local a = (floor(((G.kat(dx, dy) + 180) % 360) / 90) * 90 + 45) % 360 local x, y = G.kier(a)
			local v = N.przywolaj(w, 1, "p4spare") if v then v.x, v.y = w.x + x * 8.6, w.y + y * 8.6 v.dx, v.dy, v.el = v.x, v.y, nil q.szk = v q.sx, q.sy = v.x, v.y sypnij(v.x, v.y, 1.6, 26, PIA, 7) G.krag(v.x, v.y, 2.6, .5, cZLO) end
			G.dzwiek("g_p4piasek", 1.1, 1) G.wstrzas(4)
		end
		if q.sx then obrot(w, G.kat(q.sx - w.x, q.sy - w.y), 260 * dt) end
		local v = q.szk
		if v and (v.hp <= 0 or v.umar) then
			q.szk = nil G.dzwiek("g_p4szklo", 1.2, .8) G.wstrzas(7) sypnij(q.sx, q.sy, 2, 30, SZKLO, 9) for i = #Be.strefy, 1, -1 do if Be.strefy[i].piach == w then table.remove(Be.strefy, i) end end
			pamietaj(q, function(k) Be.stozek(w.x, w.y, 0, 180, 21, 1.1, sila(w, 18, 23), w, nil, { od = 10, kolor = k, ef = "lep" }) end) okno(w, 3.6) return
		end
		if w.t > q.nas and q.ile < 8 then
			q.ile += 1 q.nas += 1.15 local ro = q.R q.R = max(10.6, q.R - 1.4)
			local s = Be.stozek(w.x, w.y, 0, 180, 21, .95, sila(w, 14, 18), w, function() for _ = 1, 16 do local a, r = los(0, 2 * pi), los(ro, 20) sypnij(w.x + cos(a) * r, w.y + sin(a) * r, .8, 2, PIA, 5) end G.dzwiek("g_p4piasek", .7, 1.2) end, { od = ro, kolor = cPIA, ef = "lep" }) s.piach = w
			-- pilnuje klepsydry: co drugi raz wskazuje kotka cieniem
			if q.ile % 2 == 0 then q.h = godz(G.cel(w, dx, dy)) local r = rotG(q.h) klin(w, r, .75, 18, 23, function() smuga(w, r, TRYBY) G.dzwiek("uderzenie", .7, .9) end) end
		end
		if q.ile == 8 and w.t > q.nas then q.ile = 9 Be.stozek(w.x, w.y, 0, 180, 21, 1.2, sila(w, 38, 44), w, function() G.wstrzas(9) G.dzwiek("wielkie", 1, .7) G.dzwiek("g_p4gong", 1.2, .5) kasuj(w) q.szk = nil end) end
		if q.ile == 9 and w.t > q.nas + 1.5 then wolny(w, .8) end
	end
	-- REWIND: cofa czas. Duchy trzech ostatnich ataków wracają naraz w te same miejsca
	function S.p4cofa(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile = true, 0 G.dzwiek("g_p4tryby", 1.1, .6) G.krag(w.x, w.y, 14, .8, cFIO) G.krag(w.x, w.y, 9, .8, cFIO) end
		w.rot = (w.rot - 200 * dt) % 360
		while q.ile < #q.hist and w.t > .75 + q.ile * .28 do q.ile += 1 q.hist[q.ile](cFIO) G.dzwiek("g_p4gong", .7, 1.6 - q.ile * .2) end
		if w.t > 3.2 then okno(w, 2) end
	end
	-- chwila na bicie: kukułka woła, a sułtan nie wie, która godzina
	function S.p4okno(w, dt, dx, dy, d, q)
		if floor(w.t / .9) ~= floor((w.t - dt) / .9) then G.dzwiek("g_p4kuku", .8, 1) end
		if w.t > (q.okno or 2) then q.h = godz(w.rot) G.dzwiek("g_p4klik", 1, .8) wolny(w, .35) end
	end
	-- za długo ktoś siedzi mu pod suknią: kręci torsem i zmiata czterema rękami
	function S.p4wir(w, dt, dx, dy, d, q)
		if not w.bum then w.bum = true G.dzwiek("g_p4tryby", .9, 1.2) Be.strefa(w.x, w.y, 6.2, .8, sila(w, 21, 26), w, function(x, y) G.wstrzas(4) G.dzwiek("przewrot", 1, .6) Be.ciag(x, y, 9, -15, .35, w) sypnij(x, y, 5, 24, TRYBY, 8) end) end
		w.rot = (w.rot + (w.t < .7 and 160 or 900) * dt) % 360
		if w.t > 1.25 then wolny(w, .3) end
	end
	-- nowa faza: wskazówki na twarzy wariują, tryby lecą na boki
	function S.p4przest(w, dt, dx, dy, d, q)
		if not w.bum then w.bum, w.pod, q.nr, q.sp, q.tr, q.pm, q.cienie, q.szk = true, true, 1, 0, {}, nil, nil, nil kasuj(w) for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end for i = #Be.prom, 1, -1 do table.remove(Be.prom, i) end Be.ciag(w.x, w.y, 12, -10, .6, w) q.ile = 0 end
		w.rot = (w.rot + 700 * dt) % 360
		if q.ile < 3 and w.t > .25 + q.ile * .45 then q.ile += 1 G.dzwiek("g_p4gong", 1.2, .55 + q.ile * .12) G.wstrzas(3 + q.ile * 2) G.krag(w.x, w.y, 4 + q.ile * 3, .5, cZLO) sypnij(w.x, w.y, 3, 18, TRYBY, 9) end
		if w.t > 1.7 then w.pod = nil wolny(w, .25) end
	end
	-- popisowe ataki po kolei, między nimi zawsze tyka cień
	local POPIS = { { "p4niebo", "p4wsk", "p4staje" }, { "p4gong", "p4sypie", "p4staje", "p4niebo", "p4wsk" }, { "p4cofa", "p4gong", "p4staje", "p4sypie", "p4cofa", "p4niebo", "p4wsk" } }
	function RU.p4sultan(w, dt, dx, dy, d, gon)
		w.t += dt w.kx, w.ky = 0, 0
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "p4przest" and not w.pod and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "p4przest") return end
		q.blisko = max(0, q.blisko + (d < 5.4 and dt or -2 * dt))
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		if not gon then w.stan = "stoi" return end
		w.stan = "stoi" w.odp = max(0, (w.odp or .8) - dt)
		if w.odp > 0 then return end
		if q.blisko > 7 then q.blisko = 0 stan(w, "p4wir") return end
		q.nr += 1
		if q.nr % 2 == 1 then q.h = godz(w.rot) stan(w, "p4tyka") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
	function RU.p4spare(w, dt)
		w.t += dt w.kx, w.ky, w.stan = 0, 0, "stoi"
		if not w.pan or w.pan.hp <= 0 then w.hp, w.umar, w.t = 0, true, 0 end
		if los(0, 1) < dt * 3 then sypnij(w.x, w.y, 1.4, 1, PIA, 3) end
	end
end

-- ---------- scenki ----------
-- Pośrodku tarczy stoi zwykła kopuła. Coś w niej tyka, kopuła się otwiera i wyjeżdża sułtan. Kukułka psuje mu wejście.
B.SCENKI.p4sultan = { dl = 5.2, im = 2.95, f = function(w, t, N)
	local G = N.G
	w.rot, w.fazaB = 45, 1
	if t < 1.2 then w.stan, w.t = "p4rosnie", 0 if N.raz("a" .. floor(t / .3)) then G.dzwiek("g_p4tik", 1, floor(t / .3) % 2 == 0 and 1 or .8) N.pyl(w.x, w.y, 2.4, 4, PIA, 3, 3) end
	elseif t < 2.7 then
		local f = min(4, 1 + floor((t - 1.2) / .36)) w.stan, w.t = "p4rosnie", f
		if N.raz("b" .. f) then G.dzwiek("g_p4tryby", .9, .8 + f * .1) G.dzwiek("g_p4gong", .5, .7 + f * .15) G.wstrzas(2 + f) N.pyl(w.x, w.y, 2.6, 18, PIA, 7, 3) N.pyl(w.x, w.y, 2.4, 8, TRYBY, 7, 4) end
	elseif t < 3.7 then N.ryk(w, "ryk", .7) if N.raz("bam") then G.dzwiek("g_p4gong", 1.3, .6) end
	elseif t < 4.55 then w.stan, w.t = "p4okno", t - 3.7 if N.raz("ku") then G.dzwiek("g_p4spr", 1, 1.1) G.dzwiek("g_p4kuku", 1.2, 1) N.pyl(w.x, w.y, 2, 10, TRYBY, 6, 4) end
	else w.stan, w.t = "p4gong", t < 4.7 and 0 or .5 w.wol = nil if N.raz("cii") then G.dzwiek("g_p4gong", 1.2, .8) G.dzwiek("uderzenie", .8, 1.2) G.wstrzas(5) end end
end }
-- Wskazówki na twarzy wirują coraz szybciej, ręce odpadają jedna po drugiej, a na kupie trybów zostaje kukułka i woła dalej.
local KONIEC = { 1.5, 1.95, 2.4, 2.8 }
B.SMIERC = { p4sultan = { dl = 5, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.pod, w.stan, w.t = w.sx, w.sy, 0, nil, "p4pada", t
	if t < 1.5 then
		w.rot = (45 + t * t * 460) % 360 if N.raz("t" .. floor(t * t * 7)) then G.dzwiek("g_p4tik", 1, .8 + t * .6) N.pyl(w.x, w.y, 2.2, 5, TRYBY, 6, 4) G.wstrzas(1 + t) end
	else
		w.rot = 45
		for i, e in KONIEC do if t >= e and N.raz("k" .. i) then G.dzwiek(i == 4 and "wielkie" or "uderzenie", 1, i == 4 and .8 or 1.1 - i * .1) G.dzwiek(i == 4 and "g_p4gong" or "g_p4spr", 1, i == 4 and .5 or .7 + i * .15) G.wstrzas(i == 4 and 10 or 4) N.pyl(w.x, w.y, 3, i == 4 and 50 or 16, i == 4 and PIA or TRYBY, i == 4 and 10 or 8, 3) end end
		if t > 3.3 and N.raz("ku" .. floor((t - 3.3) / .62)) then G.dzwiek("g_p4kuku", 1.1, 1) end
	end
end } }

-- ---------- rysowanie ----------
-- stan -> poza i klatka
function B.poza(w, czas)
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	local q = type(w.wol) == "table" and w.wol or nil
	if st == "p4tyka" then return "tyka", q and q.bije and t > q.bije - .16 and 1 or 0
	elseif st == "p4niebo" or st == "ryczy" then return "niebo", floor(czas * 6) % 2
	elseif st == "p4wsk" or st == "p4wir" then return "wiruje", floor(czas * 9) % 2
	elseif st == "p4staje" then return q and q.ile and q.ile > (fa == 1 and 2 or 3) and "stop" or "wiruje", floor(czas * 7) % 2
	elseif st == "p4gong" then return "gong", (q and q.bam and t - q.bam < .22 and t >= q.bam or not q and t > .1) and 1 or 0
	elseif st == "p4sypie" then return "sypie", floor(czas * 1.5) % 2
	elseif st == "p4cofa" or st == "p4przest" then return "cofa", floor(czas * 8) % 2
	elseif st == "p4okno" then return "okno", t < .1 and 0 or floor(t * 7) % 3 + 1
	elseif st == "p4rosnie" then return "rosnie", floor(t)
	elseif st == "p4pada" then return "pada", t < KONIEC[1] and 0 or t < KONIEC[2] and 1 or t < KONIEC[3] and 2 or t < KONIEC[4] and 3 or 4 + floor(max(0, t - 3.3) / .31) % 2 end
	return "stoi", floor(czas * 3) % 4
end
local OSIEM = { okno = true, niebo = true, stop = true, gong = true, sypie = true, cofa = true, rosnie = true, pada = true } -- te pozy starczy mieć w ośmiu kierunkach
function B.rysuj(w, duszek, czas, r)
	if w.typ == "p4spare" then local f, z = floor(min(3, w.t / 2.4)), w.hp < w.mhp * .5 and 2 or 1 return duszek(`p4spare{f}{z}`, M.czas, f, z) end
	local an, f = B.poza(w, czas)
	if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`p4s{an}{r}/{f}`, M.sultan, r * 22.5, an, f)
end
function B.zadania(d)
	for f = 0, 4 do d(`p4srosnie2/{f}`, M.sultan, 45, "rosnie", f) end for f = 0, 2 do d(`p4spare{f}1`, M.czas, f, 1) end
	for r = 0, 15 do
		for an, n in { stoi = 4, tyka = 2, wiruje = 2 } do for f = 0, n - 1 do d(`p4s{an}{r}/{f}`, M.sultan, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { okno = 4, niebo = 2, stop = 2, gong = 2, sypie = 2, cofa = 2 } do for f = 0, n - 1 do d(`p4s{an}{r}/{f}`, M.sultan, r * 22.5, an, f) end end end
	end
	for f = 0, 5 do d(`p4spada2/{f}`, M.sultan, 45, "pada", f) end
end
local function sultan() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "p4sultan" then return w end end return nil end
local cCIE, cCIJ, cBLA, cZL = nil, nil, nil, nil
-- wskazówka na ziemi: pasek i grot
local function wskazowka(X, Y, a, od, za, sz, kol, jas)
	local c, s = cos(a) * .7071, sin(a) * .7071
	O.pasmo(X, Y, c + s, c - s, od, za - 2.6, sz, 1, kol, jas)
	for i = 0, 5 do local u = za - 2.6 + i * .44 O.pasmo(X, Y, c + s, c - s, u, u + .46, sz + 1 - i * (sz + .8) / 5.4, 1, kol, jas) end
end
function B.podloga(ekran)
	local w = sultan()
	if not w or w.hp <= 0 or w.umar or w.stan == "p4rosnie" or w.stan == "p4pada" then return end
	if not cCIE then cCIE, cCIJ, cBLA, cZL = O.c(PAL.p4ton), O.c(PAL.p4spod), O.c(PAL.p4szkj), O.c(PAL.p4zlb) end
	local X, Y = ekran(w.x, w.y)
	local st = w.stan
	-- jego cień to wskazówka
	if st == "stoi" or st == "p4tyka" or st == "p4sypie" or st == "p4staje" or st == "p4wir" then wskazowka(X, Y, math.rad(w.rot - 90), 2.6, 14, .5, cCIE, cCIE) end
	-- HANDS OF TIME: groty na końcach zamiatających wskazówek
	if st == "p4wsk" then for _, q in Be_.prom do if q.kto == w and q.dz and q.t > q.uprz then
		local c, s = cos(q.a) * .7071, sin(q.a) * .7071
		for i = 0, 4 do local u = q.dz - 2.4 + i * .5 O.pasmo(X, Y, c + s, c - s, u, u + .52, q.sz + .95 - i * (q.sz + .7) / 4.4, 1, cZL, cZL) end
	end end end
	-- w południe jedyne ciemne miejsca to cienie kolumn
	if st == "p4niebo" and type(w.wol) == "table" and w.wol.cienie then
		local o = w.wol.cienie
		for k = 0, 3 do
			local a, b = math.rad(k * 90 - 90), math.rad(k * 90 - 90 + o)
			-- od podstawy kolumny skosem do pasa cienia, dalej prosto
			local x0, y0, x1, y1 = cos(a) * 10, sin(a) * 10, cos(b) * 12.6, sin(b) * 12.6
			local dx, dy = x1 - x0, y1 - y0 local d = sqrt(dx * dx + dy * dy)
			local XA, YA = ekran(w.x + x0, w.y + y0) dx, dy = dx / d * .7071, dy / d * .7071
			O.pasmo(XA, YA, dx + dy, dx - dy, 0, d + .5, 1.3, 1, cCIE, cCIE)
			dx, dy = cos(b) * .7071, sin(b) * .7071 O.pasmo(X, Y, dx + dy, dx - dy, 12.4, 18.6, 1.75, 1, cCIE, cCIJ)
		end
	end
end
function B.duszki(dodaj, duszek, czas)
	local w = sultan()
	if w and w.stan == "p4niebo" and w.hp > 0 then local f = floor(czas * 7) % 4 dodaj(duszek("p4slo" .. f, M.POC.p4slonce, f), { x = w.x, y = w.y }, 11.8 + min(1, w.t * 2) * 1.4 + sin(czas * 3) * .2) end
end
return B
