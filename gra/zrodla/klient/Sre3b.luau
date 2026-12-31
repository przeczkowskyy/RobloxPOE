--!native
--!optimize 2
-- BIG CHOP: boss krainy RAVENGATE TOWN. Wygląd jest w Sre3bm.luau.
-- Zwykły atak: topór znad głowy, który wbija się w bruk i na chwilę utyka. Pomysł: TNIE ARENĘ NA KAWAŁKI. Pęknięcia przez cały rynek zostają, a kawałki zapadają się na zmianę; kto zostawi misia na zapadającym się kawałku, ten go ma po pas w dziurze. Na rynku stoją dwa pnie do rąbania: topór wbity w pień trzyma długo.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = require(script.Parent.Sre3bm)
local B = { POC = M.POC, SCENKI = {}, RU = {}, ILE = M.ILE, WYG = M.WYG }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, INK = PAL.papier, PAL.tusz
local g = Random.new()
local BRU, DRW, ISK = { PAL.s3brukj, PAL.s3bruk, PAL.s3plytj }, { PAL.s3chlj, PAL.s3chl, PAL.s3belj }, { PAL.s3okno, PAL.s3oknoj, PAL.s3cze }
B.BOSS, B.WEJ, B.RADA = "s3kat", "he never cuts corners", "When he splits the square, change pieces at the last moment and let him sink. His axe also loves the two stumps."
B.T = { s3kat = { n = "BIG CHOP", boss = true, hp = 490000, bije = 2.6, exp = 560, zl = { 760, 1000 }, r = 1.9, wys = 5.2, pas = 7.6, prog = 40, hoj = 6, od = 34, go = 60, re = 0, glos = { "g_goliat", 1, .8 }, odr = 0, panc = 34, zyw = 16, kol = { PAL.s3dacr, PAL.s3nied, PAL.s3dact, PAL.s3sta } } }
B.STANY = { "s3rab", "s3utkw", "s3tnie", "s3dziura", "s3wir", "s3drwa", "s3cebula", "s3placz", "s3timb", "s3szyb", "s3p3prz" }
-- czasy: cięcie, zapadanie pierwszych i drugich kawałków, jedno drzewo, jedna kłoda
local CIE, ZA1, ZA2, KRZ, KRK = 1.05, 1.6, 1.45, 1.5, 1.2
local RO = 18
local function ileC(w) return (w.fazaB or 1) == 1 and 2 or 3 end
local function czT(w) local a = ileC(w) * CIE + .3 return a, a + ZA1, a + ZA1 + ZA2 end -- początek zapadania, pierwszy łup, drugi łup
M.WYG.s3kat.st = {
	s3rab = function(w) local e = w.t % 1.05 local ost = w.t >= ((w.fazaB or 1) == 3 and 1.05 or 0) if e < .72 then return "rabie", 0 end if e < .9 or not ost then return "rabie", 1 end return "rabie", 2 + floor(w.t * 7) % 2 end,
	s3utkw = { "rabie", 4, tempo = 0 }, s3dziura = { "dziura", 4, tempo = 7 },
	s3tnie = function(w, czas) local n = ileC(w) if w.t < n * CIE then local e = w.t % CIE return "tnie", e < .55 and 0 or e < .82 and 1 or 2 end return "idzie", floor(czas * 7) % 8 end,
	s3wir = function(w, czas) if w.t < .6 then return "tnie", 0 end return "wir", floor(czas * 8) % 2 end,
	s3drwa = function(w) local e = w.t % KRK return "szybko", e < .6 and 0 or 1 end,
	s3cebula = function(w) if w.t < .8 then return "stoi", 0 end local e = (w.t - .8) % .95 return "szybko", e < .5 and 0 or 1 end,
	s3placz = { "placze", 4, tempo = 7 }, s3timb = { "wola", 2, tempo = 5 },
	s3szyb = function(w) if w.t < .5 + 7 * .46 then local e = (w.t - .5) % .46 return "szybko", (w.t < .5 or e < .32) and 0 or 1 end local e = w.t - .5 - 7 * .46 return "rabie", e < 1 and 0 or e < 1.2 and 1 or 2 + floor(w.t * 7) % 2 end,
	s3p3prz = { "ryczy", 4, tempo = 9 }, ryczy = { "ryczy", 4, tempo = 9 }, oglusz = { "oglusz", 4, tempo = 6 },
}
M.WYG.s3kat.st.s3utkw = function(w) return "rabie", 2 + floor(w.t * 7) % 2 end
local G, kot, Be, N_
local function pnie(dx, dy) return { { dx + 5.7, dy + 5.7 }, { dx - 5.7, dy - 5.7 } } end
-- pęknięcia leżą na liście pocisków (goście też je widzą): x, y = punkt, vx, vy = kierunek
local function rysy(w) local l = {} for _, p in Be.poc do if p.typ == "s3szk" and p.t < p.dl and p.t > -.5 then table.insert(l, p) end end return l end
-- cięciwa: od, do (odległości od punktu wzdłuż kierunku) w kole areny
local function cieciwa(w, x, y, ux, uy) local a, b = x - w.dx, y - w.dy local s = a * ux + b * uy local c = s * s - (a * a + b * b) + RO * RO c = sqrt(max(0, c)) return -s - c, -s + c end
-- z której strony pęknięć leży punkt: 0 albo 1, sąsiednie kawałki zawsze różne
local function kawalek(l, x, y) local s = 0 for _, p in l do if (x - p.x) * p.vy - (y - p.y) * p.vx > 0 then s += 1 end end return s % 2 end
function B.start(N)
	G, kot, Be, N_ = N.G, N.kot, N.Be, N
	local poc, obrot, los, sypnij = N.poc, N.obrot, N.los, N.sypnij
	local u32 = function(k) return R.u32(R.hx(k)) end
	local cZL, cCZ, cNI = u32(PAL.s3zol), u32(PAL.s3dacrj), u32(PAL.s3nie)
	local S, Bo = {}, nil
	local function rzecz(w, typ, x, y, dl, fr) local p = { typ = typ, x = x, y = y, z = 0, t = 0, dl = dl, dmg = 0, r = .01, stoi = true, kto = w, fr = fr } table.insert(poc, p) return p end
	-- topór trafił w pień: długo go szarpie
	local function utknal(w, q, X, Y) if (q.pienT or 0) > G.czas() then return false end q.pienT = G.czas() + 11 Bo.stan(w, "s3utkw") q.d.ile = 4.2 w.z = 0 H.baner("STUMPED!", nil, PAL.s3chlj) G.dzwiek("wbita", 1.4, .6) G.dzwiek("g_drzewo", 1.2, .7) G.wstrzas(8) sypnij(X, Y, 1.4, 26, DRW, 8) return true end
	local function wPniu(w, dl, sz) local x, y = G.kier(w.rot) for _, p in pnie(w.dx, w.dy) do local a, b = p[1] - w.x, p[2] - w.y local wz, po = a * x + b * y, abs(-a * y + b * x) if wz > .3 and wz < dl + 1 and po < sz + 1 then return p end end return nil end
	local function lup(w, dl, moc) local x, y = G.kier(w.rot) G.dzwiek("wbita", 1.2, .7) G.dzwiek("wielkie", .7 * moc, 1) G.wstrzas(5 * moc) for i = 1, 3 do sypnij(w.x + x * dl * i / 3, w.y + y * dl * i / 3, .8, 7, BRU, 7) end end
	function S.s3utkw(w, dt, dx, dy, d, q) if g:NextNumber() < dt * 5 then G.dzwiek("g_drzewo", .4, 1.4) sypnij(w.x, w.y, 1, 2, DRW, 4) end if w.t > (q.d.ile or 4) then G.dzwiek("g_pop", 1, .7) Bo.wolny(w, .4) end end

	-- 1. zwykły atak: topór znad głowy, utyka w bruku; od 66% z bruku lecą odłamki, od 33% dwa ciosy
	function S.s3rab(w, dt, dx, dy, d, q, fa)
		local n = fa == 3 and 2 or 1 local i = min(n - 1, floor(w.t / 1.05)) local e = w.t - i * 1.05
		if e < .2 then obrot(w, G.cel(w, dx, dy), 700 * dt) elseif Bo.raz(w, "c" .. i) then Be.pas(w.x, w.y, w.rot, 6.2, 1.2, .54, Bo.sila(w, 29, 36), w, function() end, { od = .4, ef = i == n - 1 and "podrzut" or nil }) end
		if e > .74 and Bo.raz(w, "l" .. i) then
			lup(w, 5, 1) local p = wPniu(w, 6, 1.2) if p and utknal(w, q, p[1], p[2]) then return end
			if fa > 1 then local x, y = G.kier(w.rot) for j = -2, 2 do local a = math.rad(w.rot + j * 21) table.insert(poc, { typ = "s3odl", x = w.x + x * 5, y = w.y + y * 5, z = .6, vx = cos(a), vy = sin(a), t = 0, dl = 1.5, dmg = Bo.sila(w, 15, 19), r = .5, kto = w, fr = function(p) return floor(p.t * 14) % 8 end }) local p_ = poc[#poc] local kx, ky = G.kier(w.rot + j * 21) p_.vx, p_.vy = kx * 11, ky * 11 end end
		end
		if w.t > (n - 1) * 1.05 + 1.95 then Bo.wolny(w) end
	end
	-- 2. pomysł: tnie rynek na kawałki, a kawałki zapadają się na zmianę. Miś idzie za kotkiem: gdy kotek zmieni kawałek w ostatniej chwili, zapadnie się pod misiem
	function S.s3tnie(w, dt, dx, dy, d, q, fa)
		local n = ileC(w) local T0, T1, T2 = czT(w) local KON = T2 + .5 + n * .3
		if Bo.raz(w, "a") then if (q.tn or 0) < 2 then q.tn = (q.tn or 0) + 1 H.baner("SPLIT THE SQUARE", "every other piece will sink", PAL.s3dacrj) end end
		if w.t < n * CIE then
			local i = floor(w.t / CIE) local e = w.t - i * CIE
			if e < .16 then obrot(w, G.cel(w, dx, dy), 1400 * dt)
			elseif Bo.raz(w, "c" .. i) then
				-- każde następne cięcie idzie w innym kierunku niż poprzednie, żeby kawałki były duże
				local r = w.rot for _, p in rysy(w) do local dr = (r - G.kat(p.vx, p.vy) + 90) % 180 - 90 if abs(dr) < 34 then r = G.kat(p.vx, p.vy) + (dr >= 0 and 40 or -40) end end w.rot = r
				local x, y = G.kier(r) local od, za = cieciwa(w, w.x, w.y, x, y) q.d.li = { w.x, w.y, x, y }
				Be.pas(w.x + x * od, w.y + y * od, r, za - od, .85, .62, Bo.sila(w, 25, 31), w, function() end, {})
			end
			if e > .78 and q.d.li and Bo.raz(w, "p" .. i) then local l = q.d.li table.insert(poc, { typ = "s3szk", x = l[1], y = l[2], z = 0, vx = l[3], vy = l[4], t = 0, dl = KON - w.t, dmg = 0, r = .01, stoi = true, kto = w, fr = function() return 0 end }) G.dzwiek("rozpad", 1, .8) G.dzwiek("g_kamien", 1, .8) G.wstrzas(7) for k = -4, 4 do sypnij(w.x + l[3] * k * 3.4, w.y + l[4] * k * 3.4, .7, 5, BRU, 7) end end
			if e > .82 then N.idz(w, dx, dy, 4, dt) end
			return
		end
		local l = rysy(w)
		if Bo.raz(w, "k", T0) then q.d.kl = kawalek(l, w.x + dx, w.y + dy) G.dzwiek("g_turla", 1, .7) end
		if not q.d.kl then return end
		w.faza = w.t < T1 and q.d.kl or 1 - q.d.kl
		-- idzie za kotkiem, ale tuż przed łupnięciem nie zdąży już skręcić
		local T = w.t < T1 and T1 or T2 if w.t < T2 and T - w.t > .3 then obrot(w, G.cel(w, dx, dy), 500 * dt) if d > 2 then N.idz(w, dx, dy, 3.7, dt) end w.faza = w.t < T1 and q.d.kl or 1 - q.d.kl end
		for i, X in { T1, T2 } do if Bo.raz(w, "z" .. i, X) then
			local kl = i == 1 and q.d.kl or 1 - q.d.kl
			if kawalek(l, w.x, w.y) == kl and (q.dzT or 0) < G.czas() then q.dzT = G.czas() + 6 for _, p in l do p.t = p.dl end Bo.stan(w, "s3dziura") H.baner("SUNK!", "cut the floor he stood on", PAL.s3chlj) G.dzwiek("g_piskK", 1, .5) sypnij(w.x, w.y, 2, 30, BRU, 9) return end
		end end
		-- pęknięcia zatrzaskują się jedno po drugim
		for i, p in l do if Bo.raz(w, "s" .. i, T2 + (i - 1) * .3) then local od, za = cieciwa(w, p.x, p.y, p.vx, p.vy) Be.pas(p.x + p.vx * od, p.y + p.vy * od, G.kat(p.vx, p.vy), za - od, .8, .6, Bo.sila(w, 20, 25), w, function() G.dzwiek("wielkie", .8, 1.3) G.wstrzas(5) for k = -4, 4 do sypnij(p.x + p.vx * k * 3.4, p.y + p.vy * k * 3.4, .5, 4, BRU, 7) end end, { ef = "podrzut", kolor = cZL }) end end
		if w.t > KON + .3 then Bo.wolny(w, .4) end
	end
	function S.s3dziura(w, dt, dx, dy, d, q) w.gl = min(.46, w.t * 4) if g:NextNumber() < dt * 3 then G.dzwiek("g_goliat", .4, 1.4) sypnij(w.x, w.y, 1.6, 4, BRU, 4) end if w.t > 3.9 then w.gl = nil G.dzwiek("g_pop", 1, .6) sypnij(w.x, w.y, 2, 20, BRU, 8) Bo.wolny(w, .5) end end
	-- 3. bączek z toporem; rozpędza się i słabo skręca. Zahaczy o pień: utknie. Nie zahaczy: zakręci mu się w głowie
	function S.s3wir(w, dt, dx, dy, d, q, fa)
		local D = q.d if w.t < .6 then obrot(w, G.cel(w, dx, dy), 600 * dt) if Bo.raz(w, "a") then G.dzwiek("g_goliat", .9, 1.1) end D.vx, D.vy = dx / max(d, .1) * 3, dy / max(d, .1) * 3 return end
		local dl = 2.7 + fa * .35 local v = 5 + (w.t - .6) * 1.1 + fa * .4
		D.vx += (dx / max(d, .1) * v - D.vx) * min(1, dt * 2.1) D.vy += (dy / max(d, .1) * v - D.vy) * min(1, dt * 2.1) w.rot = (w.rot + 880 * dt) % 360 G.rusz(w, D.vx * dt, D.vy * dt)
		local X, Y = Bo.wArenie(w, w.x, w.y, 16.5) if X ~= w.x or Y ~= w.y then w.x, w.y = X, Y D.vx, D.vy = -D.vx * .6, -D.vy * .6 end
		if Bo.raz(w, "k" .. floor((w.t - .6) / .32)) then G.dzwiek("rzut", .8, .7) Be.strefa(w.x + D.vx * .28, w.y + D.vy * .28, 3.1, .28, Bo.sila(w, 24, 30), w, function(x, y) sypnij(x, y, 2.4, 5, BRU, 7) end) end
		if w.t > 1 then for _, p in pnie(w.dx, w.dy) do if (p[1] - w.x) ^ 2 + (p[2] - w.y) ^ 2 < 2.3 ^ 2 then w.rot = G.kat(p[1] - w.x, p[2] - w.y) if utknal(w, q, p[1], p[2]) then return end end end end
		if w.t > .6 + dl then Bo.okno(w, 1.9) end
	end
	-- 4. łupie kłody: połówki toczą się na boki od linii cięcia, raz wąsko, raz szeroko
	function S.s3drwa(w, dt, dx, dy, d, q, fa)
		local n = fa + 2 local i = floor(w.t / KRK) local e = w.t - i * KRK
		if i >= n then if w.t > n * KRK + .3 then Bo.wolny(w) end return end
		if i == 0 and Bo.raz(w, "a") and (q.dn or 0) < 2 then q.dn = (q.dn or 0) + 1 H.napis("LOG JAM", PAL.s3chlj) end
		if e < .12 then obrot(w, G.cel(w, dx, dy), 1600 * dt)
		elseif Bo.raz(w, "l" .. i) then
			local x, y = G.kier(w.rot) local X, Y = w.x + x * 2.7, w.y + y * 2.7 q.d.k = { X, Y, w.rot } G.dzwiek("drewno", .9, .8) rzecz(w, "s3klod", X, Y, .62, function(p) return p.t < .48 and 0 or p.t < .55 and 2 or 3 end)
			local l = i % 2 == 0 and { -13, 13 } or { -36, 36 } if fa == 3 then l = i % 2 == 0 and { -13, 13, -52, 52 } or { -34, 34, 0 } elseif fa == 2 and i % 2 == 1 then l = { -36, 36, 0 } end q.d.l = l
			for _, a in l do Be.pas(X, Y, w.rot + a, 24, .85, .52, 0, w, nil, { od = .4, kolor = cCZ }) end
		end
		if e > .62 and q.d.k and Bo.raz(w, "c" .. i) then
			local k = q.d.k lup(w, 2.6, .8) sypnij(k[1], k[2], .8, 14, DRW, 8)
			for _, a in q.d.l do local x, y = G.kier(k[3] + a) table.insert(poc, { typ = "s3po" .. floor((k[3] + a) / 45 + .5) % 4 + 0, x = k[1], y = k[2], z = .1, vx = x * 11.5, vy = y * 11.5, t = 0, dl = 2.4, dmg = Bo.sila(w, 24, 30), r = .95, kto = w, przez = true, fr = function(p) return floor(p.t * 13) % 4 end }) end G.dzwiek("g_turla", .9, 1.2)
		end
	end
	-- 5. kroi wielką cebulę: pół krążka leci w jedną stronę, pół w drugą. Od cebuli płacze, i wtedy można go bić
	function S.s3cebula(w, dt, dx, dy, d, q, fa)
		local n, D = fa + 3, q.d
		if Bo.raz(w, "a") then G.dzwiek("g_pop", 1, .6) D.X0, D.Y0 = Bo.wArenie(w, w.dx + (w.x - w.dx) * .3, w.dy + (w.y - w.dy) * .3, 5) if (q.cn or 0) < 2 then q.cn = (q.cn or 0) + 1 H.napis("ONION RINGS", PAL.s3dachj) end D.b = G.kat(dx, dy) D.oX, D.oY = D.X0 + 1.7, D.Y0 + 1.7 D.ceb = rzecz(w, "s3ceb", D.oX, D.oY, .8 + n * .95 + .2, function(p) return min(3, floor(max(0, (p.t - .8)) / (n * .95) * 4)) end) end
		if w.t < .6 then Bo.skok(w, .05, .5, D.X0, D.Y0, 2.6) return end w.z = 0 w.rot = 45
		for i = 0, n - 1 do
			local a = D.b + (i % 2) * 180 + (fa > 1 and i * 32 or 0)
			if Bo.raz(w, "t" .. i, .8 + i * .95) then if i == 0 then D.b = G.kat(kot.x - D.oX, kot.y - D.oY) a = D.b end Be.stozek(D.oX, D.oY, a, 92, 4.5, .5, 0, w, nil, { od = 1, kolor = cZL }) end
			if Bo.raz(w, "f" .. i, 1.3 + i * .95) then G.dzwiek("ciecie1", 1, .8) G.dzwiek("wbita", .8, 1.3) sypnij(D.oX, D.oY, 1, 10, { PAL.s3tynkj, PAL.s3dachj }, 6) for j = 0, fa == 3 and 1 or 0 do Be.fala(D.oX, D.oY, .8 - j * 2.6, 17, 9.5, Bo.sila(w, 20, 25), w, { kolor = cZL, rot = a, luk = 94 }) end end
		end
		if w.t > .8 + n * .95 + .4 then Bo.stan(w, "s3placz") H.baner("NO MORE TEARS?", "too late", PAL.s3wodaj) end
	end
	function S.s3placz(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "g" .. floor(w.t / .8)) then G.dzwiek("g_goliat", .5, 1.7) end
		if w.t < 2.6 and Bo.raz(w, "l" .. floor(w.t / .55)) then for j = 0, 1 do local a, r = los(0, 6.28), los(3.6, 6.4) local X, Y = Bo.wArenie(w, w.x + cos(a) * r, w.y + sin(a) * r, 17) table.insert(poc, { typ = "s3lza", x = w.x, y = w.y, z = 3.4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .8, kto = w, fr = function(p) return floor(p.t * 8) % 4 end }) Be.strefa(X, Y, 1.3, .8, Bo.sila(w, 13, 17), w, function(x, y) G.dzwiek("g_plusk", .5, 1.5) sypnij(x, y, 1, 8, { PAL.s3nie, PAL.s3wodaj, PAP }, 5) end, cNI) end end
		if w.t > 3.2 then Bo.wolny(w, .4) end
	end
	-- 6. od 66%: TIMBER! Zza domów walą się na rynek całe drzewa, wzdłuż narysowanego cienia
	function S.s3timb(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if Bo.raz(w, "a") then G.dzwiek("g_goliat", 1.2, .9) if (q.mn or 0) < 3 then q.mn = (q.mn or 0) + 1 H.baner("TIMBER!", nil, PAL.s3ziej) end q.d.r = floor(los(0, 8)) * 45 end
		local n = fa + 1
		for i = 0, n - 1 do if Bo.raz(w, "d" .. i, .5 + i * KRZ) then
			q.d.r = q.d.r + 45 * g:NextInteger(1, 3) local x, y = G.kier(q.d.r) local kx, ky = kot.x + G.zx(w, .7), kot.y + G.zy(w, .7) local ile = fa == 3 and 2 or 1
			for j = 1, i % 2 == 1 and 2 or ile do
				local r, ux, uy, X, Y = q.d.r, x, y, kx, ky if j == 2 then if fa == 3 then r += 90 ux, uy = G.kier(r) else X, Y = kx - y * 5.4, ky + x * 5.4 end end
				local od, za = cieciwa(w, X, Y, ux, uy) local bx, by = X + ux * (od - 1.5), Y + uy * (od - 1.5)
				Be.pas(bx, by, r, za - od + 1, 1.45, 1.35, Bo.sila(w, 29, 36), w, function() G.dzwiek("g_drzewopada", 1, 1) G.wstrzas(8) for k = 1, 8 do sypnij(bx + ux * k * 4, by + uy * k * 4, 1.2, 6, k < 6 and DRW or { PAL.s3zie, PAL.s3ziej }, 7) end end, {})
				table.insert(poc, { typ = "s3tim", x = bx, y = by, z = 0, vx = ux, vy = uy, t = 0, dl = 2.35, dmg = 0, r = .01, stoi = true, kto = w, fr = function() return 0 end }) G.dzwiek("g_drzewo", 1, .7)
			end
		end end
		if w.t > .5 + n * KRZ + .9 then Bo.wolny(w, .4) end
	end
	-- 7. od 33%: CHOP CHOP! Siedem szybkich ciosów, a ósmy z całej siły; po nim topór siedzi w bruku
	function S.s3szyb(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then H.baner("CHOP CHOP!", "seven small ones, then the big one", PAL.s3dacrj) G.dzwiek("g_goliat", 1.2, 1.2) end
		if w.t < .5 then obrot(w, G.cel(w, dx, dy), 600 * dt) return end
		local t = w.t - .5
		if t < 7 * .46 then
			local i = floor(t / .46) local e = t - i * .46
			if e < .07 then obrot(w, G.cel(w, dx, dy), 1500 * dt) if d > 3 then N.idz(w, dx, dy, 13, dt) end elseif Bo.raz(w, "c" .. i) then Be.pas(w.x, w.y, w.rot, 4.8, 1, .27, Bo.sila(w, 17, 21), w, function() G.dzwiek("wbita", .8, 1 + i * .06) G.wstrzas(2) local x, y = G.kier(w.rot) sypnij(w.x + x * 3.4, w.y + y * 3.4, .7, 5, BRU, 6) end, { od = .4 }) end
			return
		end
		local e = t - 7 * .46
		if e < .35 then obrot(w, G.cel(w, dx, dy), 500 * dt) elseif Bo.raz(w, "w") then Be.pas(w.x, w.y, w.rot, 10, 2.1, .65, Bo.sila(w, 33, 40), w, function() end, { od = .4, ef = "podrzut" }) end
		if e > 1.02 and Bo.raz(w, "l") then lup(w, 9, 1.6) G.krag(w.x, w.y, 6, .4) local p = wPniu(w, 9.6, 2) if p and utknal(w, q, p[1], p[2]) then return end end
		if e > 1.02 + 2.4 then Bo.wolny(w, .4) end
	end

	Bo = H.boss(N, B.RU, "s3kat", {
		S = S, za = "s3rab", popis = { { "s3tnie", "s3drwa", "s3wir", "s3cebula" }, { "s3timb", "s3tnie", "s3cebula", "s3wir", "s3drwa" }, { "s3szyb", "s3tnie", "s3timb", "s3wir", "s3cebula", "s3drwa" } }, przest = "s3p3prz",
		v = 5.2, od = 0, do_ = 3.6, sila = { 1.08, 1.18, 1.3 }, odp = { .6, .42, .3 },
		stale = function(w) if w.stan ~= "s3dziura" then w.gl = nil end if w.stan ~= "s3tnie" and w.stan ~= "idzie" and w.stan ~= "stoi" then w.faza = 0 end end,
		faza = function(w, fa) for i = 0, 11 do local x, y = G.kier(i * 30) table.insert(poc, { typ = "s3odl", x = w.x + x, y = w.y + y, z = .6, vx = x * 9, vy = y * 9, t = 0, dl = 1.8, dmg = Bo.sila(w, 16, 20), r = .5, kto = w, fr = function(p) return floor(p.t * 14) % 8 end }) end Be.fala(w.x, w.y, 1, 16, 9, Bo.sila(w, 18, 23), w, { kolor = cZL }) G.dzwiek("g_goliat", 1.3, .7) sypnij(w.x, w.y, 2.6, 40, BRU, 11) end,
	})
	B.Bo = Bo
end
function B.czysc() B.pad, B.klod, B.sr, B.lec = nil, nil, nil, nil end
-- własny kotek: pnie nie przepuszczają, a zapadający się kawałek boli
function B.krok(dt)
	if not G then return end
	local w = H.szukaj(G, "s3kat") if not w or w.czeka then return end B.sr = { w.dx, w.dy }
	local zyje = kot.hp > 0 and not kot.scena
	if zyje then for _, p in pnie(w.dx, w.dy) do local x, y = kot.x - p[1], kot.y - p[2] local d = sqrt(x * x + y * y) if d < 1.35 and d > .01 and kot.anim ~= "zryw" then kot.x, kot.y = p[1] + x / d * 1.35, p[2] + y / d * 1.35 end end end
	if w.stan == "s3tnie" and w.hp > 0 then
		local _, T1, T2 = czT(w) local l = rysy(w) if #l == 0 then return end
		for i, X in { T1, T2 } do if w.t >= X and w.t < X + .25 and B.byl ~= X * 100 + l[1].x then
			-- barwa kawałka idzie w w.faza: tuż po pierwszym łupnięciu jest już odwrócona
			B.byl = X * 100 + l[1].x local kl = floor((B.kl or 0) + .5) G.dzwiek("rozpad", 1.2, .6) G.dzwiek("wielkie", 1, .7) G.wstrzas(8)
			for k = 1, 26 do local a, r = N_.los(0, 6.28), sqrt(g:NextNumber()) * 17 local x, y = w.dx + cos(a) * r, w.dy + sin(a) * r if kawalek(l, x, y) == kl then N_.sypnij(x, y, 1, 4, BRU, 7) end end
			if zyje and kawalek(l, kot.x, kot.y) == kl and (kot.x - w.dx) ^ 2 + (kot.y - w.dy) ^ 2 < 19 ^ 2 and kot.niet <= 0 and kot.anim ~= "zryw" then G.boli((B.Bo and B.Bo.sila or N_.sila)(w, 27, 33), 0, 0, 0, w, "podrzut") end
		end end
		if w.t < T2 then B.kl = w.faza end
	end
end
function B.podloga(ekran, O)
	if not G then return end
	local w = H.szukaj(G, "s3kat") if not w or w.czeka or w.hp <= 0 then return end
	for _, p in pnie(w.dx, w.dy) do local X, Y = ekran(p[1], p[2]) O.krag(X, Y, 1.8, .6, O.c(PAL.s3mrok)) O.krag(X, Y, 2.1, 0, O.c(PAL.s3chl)) end
	local l = rysy(w) if #l == 0 then return end
	local ci, cj, cz = O.c(PAL.s3mrok), O.c(PAL.s3plytj), O.c(PAL.s3cze)
	-- kawałek, który zaraz się zapadnie: ciemnieje pasami; pasy przycięte do pęknięć i do koła areny
	local T0, T1, T2 = czT(w)
	if w.stan == "s3tnie" and w.t > T0 and w.t < T2 then
		local kl = floor(w.faza + .5) local od, do_ = w.t < T1 and T0 or T1, w.t < T1 and T1 or T2 local e = (w.t - od) / (do_ - od) local mig = e > .72 and floor(w.t * 12) % 2 == 0
		local KR = 1.5 for i = -11, 11 do local v = i * KR local c = RO * RO - v * v if c > 1 then c = sqrt(c)
			local pr = { -c, c } for _, p in l do if abs(p.vy) > .02 then local u = p.x - w.dx + (v - (p.y - w.dy)) * p.vx / p.vy if abs(u) < c then table.insert(pr, u) end end end table.sort(pr)
			for k = 1, #pr - 1 do local a, b = pr[k], pr[k + 1] if b - a > .3 and kawalek(l, w.dx + (a + b) / 2, w.dy + v) == kl then local dr = mig and .12 or 0 H.odcinek(ekran, w.dx + a, w.dy + v + dr, w.dx + b, w.dy + v + dr, KR * .5, min(1, .35 + e * .8), mig and cz or O.c(PAL.s3dacrc), ci) end end end end
	end
	-- same pęknięcia: łamana ciemna szczelina z jaśniejszą krawędzią
	for _, p in l do local od, za = cieciwa(w, p.x, p.y, p.vx, p.vy) local n = 15 local x0, y0 = nil, nil local ot = min(1, p.t * 5) * (p.dl - p.t < .3 and max(.2, (p.dl - p.t) / .3) or 1)
		for k = 0, n do local s = od + (za - od) * k / n local b = sin(k * 2.3 + p.x) * .42 local x, y = p.x + p.vx * s - p.vy * b, p.y + p.vy * s + p.vx * b if x0 then H.odcinek(ekran, x0, y0 + .18, x, y + .18, .4 * ot, 1, cj) H.odcinek(ekran, x0, y0, x, y, .34 * ot, 1, ci) end x0, y0 = x, y end end
end
function B.duszki(dodaj, duszek, czas)
	if B.klod then local k = B.klod dodaj(duszek("s3kl" .. k[3], M.POC.s3klod, k[3]), { x = k[1], y = k[2] }, 0) end
	if B.pad then local p = B.pad dodaj(duszek("s3ostr" .. p[4], M.ostrze, p[4]), { x = p[1], y = p[2] }, p[3]) end
	if B.lec then local l = B.lec for q = -1, 1, 2 do dodaj(duszek("s3kapt" .. q, M.kaptur, q), { x = l[1] + q * l[3], y = l[2] + q * l[3] }, l[4]) end end
	if not G then return end
	-- pnie do rąbania
	if B.sr then local w = H.szukaj(G, "s3kat") local l = pnie(B.sr[1], B.sr[2]) local function od(p) return w and w.stan == "s3utkw" and (w.x - p[1]) ^ 2 + (w.y - p[2]) ^ 2 or 1e5 end for i, p in l do local z = od(p) < 1e5 and od(p) <= od(l[3 - i]) and 2 or 1 dodaj(duszek("s3pien" .. z, M.pien, z), { x = p[1], y = p[2] }, 0) end end
	-- padające drzewa: pień z kawałków obraca się wokół podstawy
	for _, p in Be.poc do if p.typ == "s3tim" and p.t < p.dl then
		local e = min(1, p.t / 1.35) local a = e ^ 2.6 * pi / 2 if e >= 1 and p.dl - p.t < .35 and floor(p.t * 16) % 2 == 0 then a = nil end
		local os = (floor(H.k8(G.kat(p.vx, p.vy)) + 2) % 4 + 0) local lezy = a and a > .95
		if a then for j = 1, 13 do local r = j * 2.3 local x, z = r * sin(a), r * cos(a) if j >= 12 or j == 10 then dodaj(duszek("s3czub" .. floor(czas * 6) % 2, M.czub, floor(czas * 6) % 2), { x = p.x + p.vx * x, y = p.y + p.vy * x }, z) elseif lezy then dodaj(duszek("s3bel" .. os .. (j % 3 == 0 and 1 or 0), M.belka, os, j % 3 == 0 and 1 or 0), { x = p.x + p.vx * x, y = p.y + p.vy * x }, z) else dodaj(duszek("s3kaw" .. (j % 3 == 0 and 1 or 0), M.pniak, j % 3 == 0 and 1 or 0), { x = p.x + p.vx * x, y = p.y + p.vy * x }, z) end end end
	end end
end
-- znaczniki na liście pocisków: same kamyki, resztę rysuje podłoga i B.duszki
M.POC.s3szk = function() local o = R.model(45, 1.4) o:m(0, 0, 0, 2, 1.6, 1, PAL.s3brukj) o:m(1.4, .6, 0, 1.2, 1.2, .8, PAL.s3bruk) return R.duszek(o, { prog = .5, hatch = false }) end M.ILE.s3szk = 1
M.POC.s3tim = function() return M.pniak(0) end M.ILE.s3tim = 1

-- ---------- scenki ----------
-- Ostrzy topór, aż lecą iskry. Ogląda ostrze pod światło, pach: liść spada i sam się przecina. Potem jednym paluszkiem stuka w kłodę, a ta rozpada się na dwie równe połówki.
B.SCENKI.s3kat = { dl = 5.4, im = 3.7, f = function(w, t, N)
	local G_ = N.G w.fazaB, w.rot, w.stan, w.gl = 1, 45, "scena", nil w.wol = nil w.x, w.y, w.z = w.dx, w.dy, 0 B.sr = { w.dx, w.dy } B.klod = nil
	local X, Y = w.x + 2.2, w.y + 2.2
	if t < 1.5 then w.an, w.fr = "scenka", 0 if N.raz("i" .. floor(t * 12)) then N.pyl(w.x + 1.4, w.y + 1.4, .4, 5, ISK, 7, 2) end if N.raz("o" .. floor(t * 2.6)) then G_.dzwiek("g_p4spr", 1, 1.2 + t * .2) end
	elseif t < 2.4 then w.an, w.fr = "scenka", 1 if t > 1.9 and N.raz("l") then G_.dzwiek("g_p4blask", 1, 1.6) N.pyl(w.x + 1, w.y + 1, .3, 6, { PAL.s3ziej, PAP }, 3, 4) end
	elseif t < 3.6 then B.klod = { X, Y, t < 3.1 and 0 or t < 3.2 and 2 or 3 } w.an, w.fr = "szybko", t < 2.95 and 0 or 1 if N.raz("k") then G_.dzwiek("drewno", .9, .8) end if t > 2.95 and N.raz("t") then G_.dzwiek("klik", 1, 1.4) end if t > 3.1 and N.raz("p") then G_.dzwiek("rozpad", .8, 1.3) N.pyl(X, Y, .6, 14, DRW, 6, 2) end
	else B.klod = { X, Y, 3 } N.ryk(w, "ryk", 1.5) w.stan, w.an, w.fr = "scena", "ryczy", floor(t * 9) % 4 if N.raz("r2") then G_.wstrzas(8) G_.krag(w.x, w.y, 7, .5) N.pyl(w.x, w.y, 2.8, 40, BRU, 9, 1) end end
	if t > 5.2 then B.klod = nil end
end }
-- Zamachuje się ostatni raz, a ostrze zjeżdża z trzonka i leci w niebo. Wraca. Kaptur rozpada się na dwie równe połówki, a pod nim: papiloty.
B.SMIERC = { s3kat = { dl = 5.4, tempo = .35, cicho = true, f = function(w, t, N)
	local G_ = N.G w.z, w.pod, w.stan, w.rot, w.gl = 0, nil, "scena", 45, nil if t < 4 then w.x, w.y = w.sx, w.sy end B.pad, B.lec, B.klod = nil, nil, nil
	if t < .7 then w.an, w.fr = "oglusz", floor(t * 7) % 4
	elseif t < 1.4 then w.an, w.fr = "ryczy", floor(t * 9) % 4 if N.raz("r") then G_.dzwiek("g_goliat", 1, .8) end
	elseif t < 2.9 then local e = (t - 1.4) / 1.5 w.an, w.fr = "scenka", 2 B.pad = { w.x, w.y, 4 + sin(min(1, e) * pi) * 13 - e * 1.5, floor(t * 14) % 8 } if N.raz("s") then G_.dzwiek("g_pop", 1, 1.2) G_.dzwiek("rzut", 1, 1.4) end if t > 1.9 and N.raz("q") then H.napis("?", PAP) end
	elseif t < 4 then local e = (t - 2.9) B.lec = { w.x, w.y, .5 + min(1, e * 2.6) * 1.9, max(0, 3.4 * (1 - e * 2.6)) } B.pad = { w.x + 1.6, w.y + 1.6, 0, 1 } w.an, w.fr = "papiloty", t < 3.4 and 0 or 1 if N.raz("c") then G_.dzwiek("ciecie2", 1.2, 1) G_.dzwiek("wbita", 1.2, .8) G_.wstrzas(7) N.pyl(w.x, w.y, .8, 20, { PAL.s3dacr, PAL.s3dacrj, PAP }, 6, 4) end if t > 3.4 and N.raz("d") then G_.dzwiek("g_piskK", 1, .7) H.napis("DON'T LOOK!", PAL.s3kwi) end
	else local e = (t - 4) * 5 B.lec = { w.sx, w.sy, 2.4, 0 } B.pad = { w.sx + 1.6, w.sy + 1.6, 0, 1 } w.x, w.y, w.rot = w.sx - e * .7, w.sy + e * .7, 135 w.an, w.fr = "papiloty", 2 + floor(t * 9) % 2 if N.raz("u" .. floor(t * 6)) then G_.dzwiek("krok", .8, 1.2) N.pyl(w.x, w.y, .5, 3, BRU, 3, 0) end end
end } }
-- klatki pocisków u gościa (H.rejestr w Sre1n)
B.FR = { s3klod = function(p) return p.t < .48 and 0 or p.t < .55 and 2 or 3 end, s3ceb = function(p) return min(3, max(0, p.t - .8) / max(.1, (p.dl or 5) - 1) * 4) end, s3lza = function(p) return p.t * 8 end }
return B
