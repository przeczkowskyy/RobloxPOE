--!native
--!optimize 2
-- Boss pustyni 5, poziom 1: ANU-PAWS THE EMBALMER, szakal balsamista. Rzuca hakiem na bandażu obok kotka i szarpie w bok.
-- Jego własny pomysł to cztery urny w rogach: serce go leczy, płuca dmuchają, żołądek pluje kwasem, wątroba truje. Rozbita urna zabiera mu tę moc do końca walki. Rozbija je kotek, ale też hak i skarabeusze.
-- Poza tym oblewa wonnym olejkiem, który wabi skarabeusze, i soli z góry; od 66 % bierze miarę, od 33 % rozwija bandaże. Wygląd jest w Pus5p1d.luau.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local M, W = require(script.Parent.Pus5p1d), require(script.Parent.Pus5w)
local B = { POC = M.POC, SCENKI = {} }
local sin, cos, abs, pi, max, min, floor, sqrt, rad = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.rad
local PAP, KRE, ZLO, ZLC, ZLJ, CZ, CZJ, TUR, TUJ, KOSC = PAL.papier, PAL.krem, PAL.zloto, PAL.zlotoc, PAL.blyskj, PAL.czer, PAL.czerj, PAL.pturkus, PAL.pturkusj, PAL.pkosc
local g = Random.new()
for k = 0, 3 do M.POC["p5aorg" .. k] = function(f) return M.POC.p5aorg(k * 2 + f) end end

local function urna(n, kol) return { n = n, hp = 1500, exp = 8, zl = { 2, 6 }, r = 1.15, wys = 3.6, pas = 4.6, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, stoi = true, dud = true, kol = kol } end
B.T = {
	p5anu = { n = "ANU-PAWS THE EMBALMER", hp = 92000, bije = 4.2, exp = 300, zl = { 480, 640 }, r = 1.6, wys = 6, pas = 8.6, prog = 40, hoj = 6, od = 40, odr = 0, panc = 27, zyw = 15, boss = true, dud = true, kol = { KRE, PAP, PAL.czarny, TUR, ZLO } },
	p5aserce = urna("JAR OF HEART", { PAP, KOSC, CZ, ZLO }), p5apluca = urna("JAR OF LUNGS", { PAP, KOSC, PAL.roz, ZLO }), p5azolad = urna("JAR OF GUTS", { PAP, KOSC, PAL.ziel, ZLO }), p5awatr = urna("JAR OF LIVER", { PAP, KOSC, PAL.ppurpura, ZLO }),
}
B.STANY = { "p5aurny", "p5ahak", "p5aolej", "p5apatrz", "p5asoli", "p5amiara", "p5anos", "p5arolki", "p5azapl", "p5apuder", "p5aszok", "p5aprzest", "p5amoc" }
local UR = { "p5aserce", "p5apluca", "p5azolad", "p5awatr" }
local NR = { p5aserce = 1, p5apluca = 2, p5azolad = 3, p5awatr = 4 }
local ROG = { { 9.6, 9.6 }, { -9.6, 9.6 }, { -9.6, -9.6 }, { 9.6, -9.6 } } -- rogi, w których stoją urny
local PEKLO = { { "HEARTBROKEN!", "no more healing" }, { "OUT OF BREATH!", "no more wind" }, { "NO GUTS!", "no more acid" }, { "LIVER LET DIE!", "no more poison" } }
local SILA = { 1, 1.12, 1.25 } -- o ile mocniej bije w kolejnych fazach
local BAN, SOL, OLE, SKO = { KRE, PAP, KOSC }, { PAP, PAL.p5tynk, KRE }, { ZLO, ZLC, ZLJ, PAL.roz }, { PAP, KOSC, ZLC }
local WIATR = 6.4 -- jak mocno dmuchają płuca, klocki na sekundę
local G_, Be_, N_, kot = nil, nil, nil, nil
local wo = nil -- ten kotek pachnie olejkiem: ile sekund temu
local function krzyk(t, pod, k) pcall(function() require(script.Parent.Kampania).baner(t, pod, k) end) end

function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	G_, Be_, N_, kot = G, Be, N, N.kot
	local cCZ, cZL, cPA, cZI, cPU, cRO = O.c(CZ), O.c(ZLO), O.c(PAP), O.c(PAL.zielj), O.c(PAL.ppurpuraj), O.c(PAL.roz)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0, blisko = 0, ile = 0, s = 1 } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.z = 0 w.odp = odp or ({ .7, .55, .4 })[w.fazaB or 1] end
	local function naArenie(w, x, y, r) local a, b = x - w.dx, y - w.dy local d = sqrt(a * a + b * b) if d > r then x, y = w.dx + a / d * r, w.dy + b / d * r end return x, y end
	local function dojdz(w, x, y, v, dt) local a, b = x - w.x, y - w.y local d = sqrt(a * a + b * b) if d < v * dt + .05 then w.x, w.y = x, y return true end w.x += a / d * v * dt w.y += b / d * v * dt w.faza += dt * v * 1.6 return false end
	local function czysto(w) for _, l in { Be.strefy, Be.prom } do for i = #l, 1, -1 do if l[i].kto == w then table.remove(l, i) end end end for i = #poc, 1, -1 do local t = poc[i].typ if t == "p5arol" or t == "p5apas" or t == "p5asolp" or t == "p5aflak" or t == "p5ahakl" then table.remove(poc, i) end end end
	-- urna obrywa od jego własnych sztuczek
	local function stluc(u, ile) if u.hp <= 0 then return end u.hp -= u.mhp * ile u.bl = .15 sypnij(u.x, u.y, 1, 9, SKO, 7) G.dzwiek("g_p5stuk", .9, 1.1) if u.hp <= 0 then if G.znikl then G.znikl(u) end u.hp, u.umar, u.t = 0, true, 0 u.hak = true end end
	-- pękła: narząd ucieka na własnych nóżkach, a balsamista łapie się za głowę
	local function pekla(w, q, i, u)
		local k = PEKLO[i] krzyk(k[1], k[2], O.c(ZLO))
		G.dzwiek("rozpad", 1.1, 1.2) G.dzwiek("g_p4szklo", 1, .7) G.wstrzas(6) G.krag(u.x, u.y, 4, .5, cPA) sypnij(u.x, u.y, 1.8, 26, SKO, 9)
		local a, b = u.x - w.dx, u.y - w.dy local l = max(.1, sqrt(a * a + b * b)) table.insert(poc, { typ = "p5aorg" .. i - 1, x = u.x, y = u.y, z = .1, vx = -b / l * 7, vy = a / l * 7, t = 0, dl = 2.6, r = 0, przez = true, kto = w })
		q.zbite = (q.zbite or 0) + 1 w.hp = max(1, w.hp - w.mhp * (q.zbite == 4 and .045 or .03)) w.bl = .15
		if not w.pod then czysto(w) q.et, q.szok = nil, (q.zbite == 4 and 3.4 or 2.1) + (u.hak and .6 or 0) stan(w, "p5aszok") end
	end
	local S = {} -- S[stan](w, dt, dx, dy, d, q, fa)

	-- FOUR JARS: rozkłada łapy i w czterech rogach wyrastają urny
	function S.p5aurny(w, dt, dx, dy, d, q, fa)
		obrot(w, 45, 500 * dt)
		if not w.bum then w.bum, q.ur, q.ile = true, {}, 0 G.dzwiek("g_p5znak", 1, .8) G.dzwiek("g_p5smiech", .8, .9) end
		if q.ile < 4 and w.t > .45 + q.ile * .28 then
			q.ile += 1 local i = q.ile local x, y = w.dx + ROG[i][1], w.dy + ROG[i][2]
			local v = N.przywolaj(w, 1, UR[i]) if v then v.x, v.y = x, y v.dx, v.dy, v.el, v.t, v.rot = x, y, nil, 0, 45 q.ur[i] = v end
			G.dzwiek("g_kamien", .9, .9 + i * .08) G.dzwiek("g_p4gong", .5, 1 + i * .12) G.wstrzas(3) G.krag(x, y, 3, .5, cZL) sypnij(x, y, 1.6, 16, SKO, 7)
		end
		if w.t > 1.9 then q.um, q.tura = 1, 0 wolny(w, .3) end
	end
	-- urny działają po kolei, ale zbita opuszcza swoją kolejkę
	local function moce(w, dt, q, fa)
		if not q.ur then return end
		for i = 1, 4 do local u = q.ur[i] if u and u.hp <= 0 then q.ur[i] = false pekla(w, q, i, u) return end end
		q.um -= dt
		if q.um <= 0 then
			q.um = ({ 4.4, 3.8, 3.2 })[fa] q.tura = q.tura % 4 + 1
			local u = q.ur[q.tura] if u and u.stan ~= "p5amoc" and not w.pod then u.rusz = true end
		end
	end
	local MOC = {}
	-- serce: wysyła życie w serduszkach
	MOC[1] = { 3.1, function(u, p, dt) if u.t > .8 + u.ile * .4 and u.ile < 5 then u.ile += 1 table.insert(poc, { typ = "p5aser", x = u.x, y = u.y, z = 3, X0 = u.x, Y0 = u.y, X = p.x, Y = p.y, t = 0, dl = .75, kto = p, po = function(a, b) if p.hp > 0 then p.hp = min(p.mhp, p.hp + p.mhp * .003) G.krag(p.x, p.y, 2.2, .3, cRO) G.dzwiek("pyk", .5, 1.6) end end }) G.dzwiek("g_p5kap", .8, 1.3) end end }
	-- płuca: mocny wiatr w stronę kotka; samo dmuchanie liczy każdy u siebie (B.krok)
	MOC[2] = { 3.2, function(u, p, dt)
		if u.t < .8 then obrot(u, G.kat(kot.x - u.x, kot.y - u.y), 300 * dt) elseif not u.bum then u.bum = true Be.stozek(u.x, u.y, u.rot, 25, 27, .35, sila(p, 8, 11), u, nil, { od = 1, kolor = O.c(PAL.zimnoj) }) G.dzwiek("g_wiatr", 1.3, 1) G.dzwiek("g_p4para", .8, .7) end
	end }
	-- żołądek: beka kwasem
	MOC[3] = { 2.6, function(u, p, dt)
		local n = 2 + (p.fazaB or 1)
		if u.t > .8 + u.ile * .3 and u.ile < n then
			u.ile += 1 local X, Y = kot.x + G.zx(u, .5), kot.y + G.zy(u, .5) if u.ile > 1 then local x, y = G.kier(los(0, 360)) local r = los(2.5, 5.5) X += x * r Y += y * r end X, Y = naArenie(p, X, Y, 17)
			Be.strefa(X, Y, 2, .95, sila(p, 16, 20), p, nil, cZI)
			table.insert(poc, { typ = "p5akwas", x = u.x, y = u.y, z = 3, X0 = u.x, Y0 = u.y, X = X, Y = Y, t = 0, dl = .95, kto = p, po = function(a, b) Be.kaluza(a, b, 1.9, 5, { dmg = sila(p, 9, 12), kolor = cZI }) G.dzwiek("g_slina", .9, .9) G.dzwiek("lod", .3, .6) sypnij(a, b, 1.4, 10, { PAL.ziel, PAL.zielj }, 6) end }) G.dzwiek("g_brzuch", .9, 1.1 + u.ile * .08)
		end
	end }
	-- wątroba: wypuszcza dwie chmurki, które powoli idą za kotkiem
	MOC[4] = { 2.4, function(u, p, dt)
		if u.t > .8 + u.ile * .7 and u.ile < 2 then u.ile += 1 local x, y = G.kier(G.kat(kot.x - u.x, kot.y - u.y) + (u.ile == 1 and 40 or -40)) table.insert(poc, { typ = "p5achm", x = u.x + x * 1.6, y = u.y + y * 1.6, z = .4, vx = x * 3.6, vy = y * 3.6, t = 0, dl = 7, dmg = sila(p, 12, 15), ef = "jad", r = 1.5, goni = 75, przez = true, kto = u }) G.dzwiek("g_babelki", .9, .8) G.dzwiek("g_p5kaszel", .7, .8) end
	end }
	local function urnaRu(w, dt)
		w.t += dt w.kx, w.ky, w.odp = 0, 0, 9
		local p = w.pan
		if not p or p.hp <= 0 then if G.znikl then G.znikl(w) end w.hp, w.umar, w.t = 0, true, 0 return end
		if w.stan ~= "p5amoc" then w.stan = "stoi" if w.rusz then w.rusz = nil stan(w, "p5amoc") w.ile = 0 G.dzwiek("g_p5wieko", .9, 1.2) G.krag(w.x, w.y, 2.6, .5, cZL) end return end
		local m = MOC[NR[w.typ]] m[2](w, p, dt) if w.t > m[1] then stan(w, "stoi") end
	end
	for _, k in UR do RU[k] = urnaRu end

	-- HOOK, LINE & JACKAL: hak pada obok kotka. Dopiero szarpnięcie w bok jest groźne: bandaż przejeżdża po wszystkim, co stoi pomiędzy
	local LUK = 88
	function S.p5ahak(w, dt, dx, dy, d, q, fa)
		local n, cz, sw = fa == 1 and 2 or 3, ({ .55, .48, .42 })[fa], .4
		if not w.bum then w.bum, q.ile, q.nas = 1, 0, ({ .5, .42, .36 })[fa] G.dzwiek("g_p2lina", .8, 1.2) end
		if w.bum == 1 then
			obrot(w, G.cel(w, dx, dy), 460 * dt) if floor(w.t / .2) ~= floor((w.t - dt) / .2) then G.dzwiek("szmata", .4, 1.5) end
			if w.t > q.nas then
				w.bum = 2 q.ile += 1 q.s = -q.s q.a0 = G.cel(w, dx, dy) + q.s * 25 q.len = math.clamp(d + 3.6, 9, 14.4) q.t0 = w.t w.rot = q.a0
				local x, y = G.kier(q.a0) local v = (q.len - 1.6) / .28
				table.insert(poc, { typ = "p5ahakl", x = w.x + x * 1.6, y = w.y + y * 1.6, z = 1.6, vx = x * v, vy = y * v, t = 0, dl = .28, dmg = sila(w, 13, 17), r = 1, przez = true, kto = w })
				Be.stozek(w.x, w.y, q.a0 - q.s * LUK / 2, LUK / 2, q.len + .7, .28 + cz, 0, w, nil, { od = 1.6, kolor = cCZ })
				G.dzwiek("rzut", .9, 1) G.dzwiek("zryw", .5, 1.3)
			end
		elseif w.bum == 2 then
			if w.t > q.t0 + .28 then
				w.bum = 3 G.dzwiek("rzmetal", .8, 1.2) G.dzwiek("g_p5klaps", .5, .8) G.wstrzas(2) local x, y = G.kier(q.a0) sypnij(w.x + x * q.len, w.y + y * q.len, .7, 8, BAN, 5)
				Be.promien({ x = w.x, y = w.y, a = rad(q.a0 - 90), da = -q.s * rad(LUK) / sw, od = 1.4, za = q.len, uprz = cz, dl = sw, sz = .78, dmg = sila(w, 20, 25), kto = w, kol = 1 })
			end
		elseif w.bum == 3 then
			if w.t > q.t0 + .28 + cz then
				w.bum = 4 G.dzwiek("ciecie1", 1, .7) G.dzwiek("zryw", 1, .7) G.wstrzas(4)
				-- hak nie patrzy, co zahacza: urna na drodze też obrywa
				for i, u in q.ur or {} do if u and u.hp > 0 then local a, b = u.x - w.x, u.y - w.y local r = (G.kat(a, b) - q.a0 + 180) % 360 - 180 if sqrt(a * a + b * b) < q.len + 1.4 and r * -q.s > -8 and r * -q.s < LUK + 6 then stluc(u, .5) end end end
			end
		else
			local e = min(1, (w.t - q.t0 - .28 - cz) / sw) w.rot = q.a0 - q.s * LUK * e
			if e >= 1 then if q.ile < n then w.bum, q.nas = 1, w.t + ({ .42, .34, .28 })[fa] elseif w.t > q.t0 + .28 + cz + sw + .3 then wolny(w) end end
		end
	end
	-- EAU DE TOMB: flakon wonnego olejku. Kto jest mokry, za tym lecą skarabeusze; gdy nikt, zlatują się do plamy
	function S.p5aolej(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 340 * dt)
		if not w.bum then w.bum = 1 G.dzwiek("g_babelki", .7, 1.3) G.dzwiek("g_p5sypie", .5, 1.3) end
		if w.bum == 1 and w.t > .75 then
			w.bum = 2 local X, Y = naArenie(w, kot.x + G.zx(w, .4), kot.y + G.zy(w, .4), 16.5) q.cx, q.cy = X, Y local x, y = G.kier(w.rot) G.dzwiek("rzut", 1, 1.2)
			Be.strefa(X, Y, 3.2, .82, 0, w, nil, cZL)
			table.insert(poc, { typ = "p5aflak", x = w.x + x, y = w.y + y, z = 4, X0 = w.x + x, Y0 = w.y + y, X = X, Y = Y, t = 0, dl = .82, kto = w, po = function(a, b)
				G.dzwiek("g_p4szklo", 1, 1.1) G.dzwiek("g_slina", .9, 1.2) G.wstrzas(3) sypnij(a, b, 2.6, 26, OLE, 7) table.insert(poc, { typ = "p5aplama", x = a, y = b, z = 0, t = 0, dl = 6, stoi = true, kto = w })
				q.mam = nil if (kot.x - a) ^ 2 + (kot.y - b) ^ 2 < 12.2 and kot.hp > 0 and kot.zz < 1 then q.mam = kot end for _, k in G.inni or {} do if not q.mam and k.gotowy and k.hp > 0 and (k.x - a) ^ 2 + (k.y - b) ^ 2 < 12.2 then q.mam = k end end
				-- chrząszcze lecą z brzegu areny, jeden za drugim
				q.sk = { kto = q.mam, n = q.mam and ({ 9, 11, 13 })[fa] or 6, od = .5, x = a, y = b }
			end })
		end
		if w.t > 1.9 then if q.mam then q.mam = nil wolny(w) else stan(w, "p5apatrz") end end
	end
	local function chrzaszcze(w, dt, q, fa)
		-- urna pachnie tak samo ładnie: kto przeleci obok niej, ten ją nadgryzie
		if q.ur then for i = #poc, 1, -1 do local p = poc[i] if p.typ == "p5askar" and p.dmg and p.dmg > 0 then for _, u in q.ur do if u and u.hp > 0 and (u.x - p.x) ^ 2 + (u.y - p.y) ^ 2 < 3 then table.remove(poc, i) stluc(u, .08) break end end end end end
		local s = q.sk if not s then return end
		s.od -= dt
		if s.od > 0 then return end
		s.od = ({ .42, .36, .3 })[fa] s.n -= 1
		local k = s.kto local X, Y = s.x, s.y if k then if k.hp <= 0 then q.sk = nil return end X, Y = k.x, k.y if k == kot then X += G.zx(w, .45) Y += G.zy(w, .45) end end
		local a, b = 0, 0 for _ = 1, 8 do local x, y = G.kier(los(0, 360)) a, b = w.dx + x * 17.5, w.dy + y * 17.5 if (a - X) ^ 2 + (b - Y) ^ 2 > 81 then break end end
		local e = max(.1, sqrt((X - a) ^ 2 + (Y - b) ^ 2)) local v = k and 11 or 13
		table.insert(poc, { typ = "p5askar", x = a, y = b, z = .9, vx = (X - a) / e * v, vy = (Y - b) / e * v, t = 0, dl = k and 3 or e / v, dmg = k and sila(w, 13, 16) or 0, r = k and .85 or 0, goni = k == kot and 28 or nil, przez = true, kto = w })
		G.krag(a, b, 1.3, .35, cZL) G.dzwiek("g_owad", .5, 1.2) if s.n <= 0 then q.sk = nil end
	end
	-- pudło: podchodzi sprawdzić, czemu tak ładnie pachnie posadzka
	function S.p5apatrz(w, dt, dx, dy, d, q) local a, b = q.cx - w.x, q.cy - w.y local e = sqrt(a * a + b * b) w.rot = G.kat(a, b) if e > 3.6 and w.t < 1 then w.idz = true dojdz(w, q.cx, q.cy, 10, dt) q.t0 = w.t else w.idz = nil if not w.bum then w.bum = true G.dzwiek("g_p5pyta", 1, 1) end end if w.t > (q.t0 or 0) + 1.9 then q.t0, w.idz = nil, nil wolny(w, .3) end end
	-- PASS THE SALT: wielka solniczka. Sól spada tak, jak są dziurki w sitku: jedna w środku i sześć dookoła, za drugim razem przekręcone
	function S.p5asoli(w, dt, dx, dy, d, q, fa)
		local n, co, cz = ({ 4, 5, 6 })[fa], ({ .84, .74, .64 })[fa], ({ .82, .74, .66 })[fa]
		if not w.bum then w.bum, q.ile, q.a0 = 1, 0, los(0, 60) G.dzwiek("g_grzechot", .8, .8) end
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if q.ile < n and w.t > .55 + q.ile * co then
			q.ile += 1 q.a0 += 30 local X, Y = kot.x + G.zx(w, .3), kot.y + G.zy(w, .3) local dmg = sila(w, 20, 25)
			local function dziurka(x, y, i) if (x - w.dx) ^ 2 + (y - w.dy) ^ 2 > 330 then return end
				Be.strefa(x, y, 1.45, cz, dmg, w, function(a, b) sypnij(a, b, 1, 6, SOL, 6) table.insert(poc, { typ = "p5asol", x = a, y = b, z = 0, t = 0, dl = .6, stoi = true, kto = w }) if i == 0 then G.dzwiek("g_p4piasek", 1, 1.2) G.dzwiek("uderzenie", .5, 1.4) G.wstrzas(3) end end, cCZ)
				table.insert(poc, { typ = "p5asolp", x = x, y = y, z = 9, X0 = x, Y0 = y, X = x, Y = y, spad = 9, t = 0, dl = cz, kto = w })
			end
			dziurka(X, Y, 0) for i = 1, 6 do local x, y = G.kier(q.a0 + i * 60) dziurka(X + x * 4.4, Y + y * 4.4, i) end
			if fa > 1 then local m = fa * 3 for i = 1, m do local x, y = G.kier(q.a0 + 30 + i * 360 / m) dziurka(X + x * 8.8, Y + y * 8.8, i) end end
			G.dzwiek("g_grzechot", .9, 1 + q.ile * .05)
		end
		if w.t > .55 + n * co + .5 then wolny(w) end
	end
	-- MADE TO MEASURE: wyciąga miarkę do kotka i zapamiętuje odległość. Bije dokładnie w tej odległości, dookoła siebie: trzeba podejść albo odejść
	function S.p5amiara(w, dt, dx, dy, d, q, fa)
		local n, mie, co = fa == 3 and 4 or 3, fa == 3 and .55 or .66, fa == 3 and 1.16 or 1.34
		if not w.bum then w.bum, q.ile, q.t0 = 1, 0, 0 end
		local t = w.t - q.t0
		if w.bum == 1 then
			obrot(w, G.kat(dx, dy), 700 * dt) if floor(w.t / .11) ~= floor((w.t - dt) / .11) then G.dzwiek("g_p4tik", .5, 1.4 + t) end
			if t > mie then
				w.bum = 2 q.ile += 1 local r = math.clamp(d, 3.4, 15.5) local dmg = sila(w, 23, 28)
				local function obrecz(od, za) Be.stozek(w.x, w.y, 0, 180, za, co - mie, dmg, w, function() G.wstrzas(4) G.dzwiek("ciecie1", .9, .8) for i = 0, 17 do local x, y = G.kier(i * 20 + los(-6, 6)) sypnij(w.x + x * (od + za) / 2, w.y + y * (od + za) / 2, .5, 2, { ZLO, PAP, CZ }, 6) end end, { od = od, kolor = cCZ }) end
				obrecz(r - 1.6, r + 1.6) if fa == 3 then if r > 8 then obrecz(r - 6, r - 3.9) else obrecz(r + 3.9, r + 6) end end
				G.dzwiek("g_p4klik", 1.2, 1) G.dzwiek("g_p5pstryk", .8, 1.3)
			end
		elseif t > co then if q.ile < n then w.bum, q.t0 = 1, w.t else w.bum = 1 q.szok = 2.3 stan(w, "p5anos") end end
	end
	-- miarka zwija się z rozpędu prosto w nos
	function S.p5anos(w, dt, dx, dy, d, q) if not w.bum then w.bum = true G.dzwiek("g_p2lina", 1, 1.6) G.dzwiek("g_p5klaps", 1.2, 1.1) G.dzwiek("g_piskK", 1, 1.1) G.wstrzas(4) sypnij(w.x, w.y, 1, 10, { ZLO, CZJ }, 7) end w.rot = 45 if w.t > (q.szok or 2.2) then wolny(w, .3) end end
	-- WRAP PARTY: rolki rozwijają bandaże przez całą arenę, a potem ciągnie za wszystkie końce naraz
	function S.p5arolki(w, dt, dx, dy, d, q, fa)
		local n, co, cz = 6, .5, .72
		if not w.bum then w.bum, q.ile, q.a0, q.pasy = 1, 0, los(0, 45), {} G.dzwiek("g_p5skrz", .9, 1.2) G.dzwiek("g_smiechM", .9, .9) end
		if w.bum == 1 then
			obrot(w, 45, 400 * dt)
			if q.ile < n and w.t > .5 + q.ile * co then
				q.ile += 1 local rot = q.a0 + (q.ile % 2) * 90 + (q.ile > 4 and 45 or 0) + (los(0, 1) < .5 and 180 or 0) local x, y = G.kier(rot)
				local X, Y = kot.x + G.zx(w, .35), kot.y + G.zy(w, .35) if q.ile % 3 == 0 then X += los(-4, 4) Y += los(-4, 4) end X, Y = naArenie(w, X, Y, 14)
				-- cięciwa areny przez ten punkt
				local a, b = X - w.dx, Y - w.dy local k = a * x + b * y local s = sqrt(max(4, k * k - (a * a + b * b) + 18 ^ 2)) local ax, ay, dlu = X - x * (k + s), Y - y * (k + s), 2 * s
				table.insert(q.pasy, { ax, ay, rot, dlu })
				Be.pas(ax, ay, rot, dlu, 1.15, cz, sila(w, 20, 25), w, function()
					local v = 46 table.insert(poc, { typ = "p5arol", x = ax, y = ay, z = 0, vx = x * v, vy = y * v, t = 0, dl = dlu / v, r = 0, przez = true, kto = w })
					table.insert(poc, { typ = "p5apas", x = ax, y = ay, z = 0, vx = x * dlu, vy = y * dlu, t = 0, dl = .5 + n * co + cz + 1.6 - (w.t - .1), stoi = true, kto = w }) G.dzwiek("g_turla", .9, 1.3) G.wstrzas(3)
				end, { kolor = cCZ })
			end
			if w.t > .5 + n * co + cz + .1 then
				w.bum, q.t0 = 2, w.t G.dzwiek("g_p2lina", 1.2, .7) G.dzwiek("g_p5brama", .5, 1.6)
				for _, p in q.pasy do Be.pas(p[1], p[2], p[3], p[4], 1.15, .95, sila(w, 25, 30), w, function(X, Y) local x, y = G.kier(p[3]) for i = 1, floor(p[4] / 2.4) do sypnij(X + x * i * 2.4, Y + y * i * 2.4, .7, 2, BAN, 9) end end, { kolor = cCZ, ef = "korzen" }) end
			end
		elseif w.t > q.t0 + .95 then
			for i = #poc, 1, -1 do if poc[i].typ == "p5apas" then table.remove(poc, i) end end
			G.wstrzas(9) G.dzwiek("wielkie", 1, 1.1) G.dzwiek("szmata", 1.2, .7) sypnij(w.x, w.y, 2.4, 30, BAN, 9) q.szok = 3 stan(w, "p5azapl")
		end
	end
	function S.p5azapl(w, dt, dx, dy, d, q) w.rot = 45 if floor(w.t / .5) ~= floor((w.t - dt) / .5) then G.dzwiek("szmata", .6, 1.2) sypnij(w.x, w.y, 1, 3, BAN, 5) end if w.t > (q.szok or 2.8) then wolny(w, .3) end end
	-- na tego, kto stoi przy nim za długo: puder w nos, aż sam kicha
	function S.p5apuder(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum = 1 w.rot = G.kat(dx, dy) G.dzwiek("g_p5wdech", 1, 1.1) Be.strefa(w.x, w.y, 6.2, .68, sila(w, 22, 27), w, function(X, Y) Be.ciag(X, Y, 11, -17, .45, w) G.dzwiek("g_p4para", 1, 1.1) G.dzwiek("g_p5kaszel", 1.1, 1.2) G.wstrzas(5) for i = 0, 11 do local x, y = G.kier(i * 30) sypnij(X + x * 4, Y + y * 4, 1.4, 4, { PAP, PAL.roz, CZJ }, 6) end end, cCZ) end
		if w.t > 1.7 then wolny(w, .4) end
	end
	function S.p5aszok(w, dt, dx, dy, d, q) if not w.bum then w.bum = true w.z = 0 G.dzwiek("g_piskK", 1.2, .8) end w.rot = 45 if floor(w.t / .7) ~= floor((w.t - dt) / .7) then G.dzwiek("g_p5blad", .5, 1.2) end if w.t > (q.szok or 2) then wolny(w, .3) end end
	-- nowa faza: rozkłada łapy, a całe urny plują tym, co mają
	function S.p5aprzest(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum, w.pod, w.z = true, true, 0 q.nr, q.sp, q.ile, q.et, q.mam, q.sk = 1, 0, 0, nil, nil, nil w.idz = nil
			czysto(w) Be.ciag(w.x, w.y, 12, -10, .7, w)
		end
		obrot(w, 45, 500 * dt)
		if q.ile == 0 and w.t > .5 then q.ile = 1 G.dzwiek("g_wilk", 1.3, .8) G.wstrzas(8) G.krag(w.x, w.y, 7, .5, cPA) sypnij(w.x, w.y, 2.4, 26, BAN, 9) for _, u in q.ur or {} do if u and u.hp > 0 then Be.fala(u.x, u.y, 1.2, 6.5, 9, sila(w, 13, 17), w, {}) G.krag(u.x, u.y, 3, .5, cZL) sypnij(u.x, u.y, 1.4, 14, u.bt.kol, 8) end end end
		if w.t > 1.7 then w.pod = nil q.um = 1 wolny(w, .25) end
	end
	-- popisowe ataki po kolei, między nimi zawsze hak
	local POPIS = { { "p5aolej", "p5asoli" }, { "p5amiara", "p5aolej", "p5amiara", "p5asoli" }, { "p5arolki", "p5amiara", "p5aolej", "p5arolki", "p5asoli" } }
	function RU.p5anu(w, dt, dx, dy, d, gon)
		w.t += dt w.kx, w.ky = 0, 0
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "p5aprzest" and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "p5aprzest") return end
		q.blisko = max(0, q.blisko + (d < 5 and dt or -1.6 * dt))
		if q.ur and w.stan ~= "p5aurny" then moce(w, dt, q, fa) end chrzaszcze(w, dt, q, fa)
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		if not gon then w.stan = "stoi" return end
		w.odp = max(0, (w.odp or .8) - dt)
		if w.odp > 0 then
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if d > 8 then w.stan = "idzie" N.gonKota(w, dx, dy, 6, dt) else w.stan = "stoi" end
			return
		end
		if not q.ur and q.nr > 0 then stan(w, "p5aurny") return end
		if q.blisko > 5 then q.blisko = 0 stan(w, "p5apuder") return end
		q.nr += 1
		if q.nr % 2 == 1 then stan(w, "p5ahak") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
end

-- ---------- to, co każdy gracz liczy u siebie ----------
local function anu() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "p5anu" then return w end end return nil end
local function kier8(p) return floor(math.deg(math.atan2(p.vx, -p.vy)) / 45 + .5) % 8 end
local FR = {
	p5ahakl = kier8, p5aflak = function(p) return floor(p.t * 12) % 8 end, p5aplama = function(p) return p.dl - p.t < .8 and 2 or floor(p.t * 3) % 2 end,
	p5askar = function(p) return kier8(p) * 2 + floor(p.t * 18) % 2 end, p5asolp = function() return 0 end, p5asol = function(p) return p.t < .1 and 0 or p.t < .4 and 1 or 2 end,
	p5arol = function(p) return kier8(p) * 4 + floor(p.t * 20) % 4 end, p5akwas = function(p) return floor(p.t * 10) % 2 end, p5achm = function(p) return floor(p.t * 6) % 4 end, p5aser = function(p) return floor(p.t * 8) % 2 end, p5apas = function() return 0 end,
}
for k = 0, 3 do FR["p5aorg" .. k] = function(p) return floor(p.t * 9) % 2 end end
-- Razem.luau pyta o klatkę samym { t = 1 }: taki pocisk nie ma ani rodzaju, ani kierunku
for k, f in FR do FR[k] = function(p) return p.typ and f(p) or 0 end end
M.POC.p5ahakl = M.POC.p5ahak
M.POC.p5apas = function() return M.POC.p5atas(0) end -- pas leży na ziemi (B.podloga), duszek chowa się pod nią
local KON = { p5aszok = true, p5aprzest = true }
local GOSC = { p5arol = KON, p5asolp = KON, p5aflak = KON, p5ahakl = KON, p5apas = { p5aszok = true, p5aprzest = true, p5azapl = true } }
function B.krok(dt)
	for _, p in Be_.poc do if FR[p.typ] and not p.fr then p.fr = FR[p.typ] end end
	local w = anu()
	W.uGoscia(G_, Be_, w, GOSC, KON)
	if not w or w.hp <= 0 or w.umar or kot.hp <= 0 or kot.scena then wo = nil return end
	if wo then wo += dt if wo > 5.4 then wo = nil end end
	for _, p in Be_.poc do if p.typ == "p5aplama" and p.t < .3 and not p.byl then p.byl = true if (kot.x - p.x) ^ 2 + (kot.y - p.y) ^ 2 < 12.2 and kot.zz < 1 then wo = 0 krzyk("YOU SMELL AMAZING!", "the beetles think so too", O.c(ZLO)) end end end
	for _, u in G_.wrogowie do if u.typ == "p5apluca" and u.hp > 0 and u.stan == "p5amoc" and u.t > 1.1 and u.t < 3 and kot.anim ~= "zryw" then
		local a, b = kot.x - u.x, kot.y - u.y local d = sqrt(a * a + b * b)
		if d > .5 and d < 27 and abs((G_.kat(a, b) - u.rot + 180) % 360 - 180) < 27 then G_.rusz(kot, a / d * WIATR * dt, b / d * WIATR * dt) end
	end end
	-- hak szarpie w bok tego, kogo zahaczył
	for _, q in Be_.prom do if q.kto == w and q.t > q.uprz and not q.szarp then
		local a, b, c, s = kot.x - q.x, kot.y - q.y, cos(q.a), sin(q.a) local u = a * c + b * s
		if u > q.od and u < q.za and abs(b * c - a * s) < 1.2 and kot.niet > 0 and kot.anim ~= "zryw" then q.szarp = true local k = q.da > 0 and 1 or -1 kot.kx += -s * k * 15 kot.ky += c * k * 15 end
	end end
end
function B.czysc() wo = nil end

-- ---------- scenki ----------
-- Na wielkim oku leży kłębek bandaży. Chrapie. Wyskakują uszy, potem nos, potem ziewnięcie. Rozwija się jak bąk, przeciąga, wyciąga miarkę do kotka, zapisuje rozmiar i kiwa głową: będzie w sam raz.
B.SCENKI.p5anu = { dl = 7, im = 3.7, f = function(w, t, N)
	local G = N.G
	w.rot, w.fazaB, w.wol, w.stan, w.z = 45, 1, nil, "scena", 0
	if t < 1.2 then w.an, w.fr = "klebek", floor(t * 3) % 2 if N.raz("chr" .. floor(t / .6)) then G.dzwiek("g_miech", .9, .6) end
	elseif t < 1.8 then w.an, w.fr = "klebek", 2 if N.raz("uszy") then G.dzwiek("pyk", 1.2, .9) N.pyl(w.x, w.y, 1.6, 10, BAN, 6, 3) end
	elseif t < 2.7 then w.an, w.fr = "klebek", 3 if N.raz("nos") then G.dzwiek("pyk", 1.2, .7) G.dzwiek("g_wilk", .9, 1.3) end
	elseif t < 3.7 then
		w.an, w.fr = "kreci", floor(t * 18) % 4 w.rot = 45 w.z = sin((t - 2.7) * pi) * 1.4 if N.raz("bak") then G.dzwiek("zryw", 1.1, .8) G.wstrzas(5) end if N.raz("sz" .. floor(t / .12)) then G.dzwiek("szmata", .6, 1 + (t - 2.7) * .4) N.pyl(w.x, w.y, 2.2, 7, BAN, 9, 2) end
	elseif t < 4.4 then w.an, w.fr = "ziewa", 0 if N.raz("ziew") then G.dzwiek("g_p5wdech", 1, .9) G.dzwiek("uderzenie", .7, 1) end
	elseif t < 5.2 then w.an, w.fr = "mierzy", 0 if N.raz("mi" .. floor(t / .12)) then G.dzwiek("g_p4tik", .6, 1.4) end
	elseif t < 5.55 then w.an, w.fr = "mierzy", 1 if N.raz("klap") then G.dzwiek("g_p4klik", 1.2, 1) G.wstrzas(2) end
	elseif t < 6.5 then w.an, w.fr = "pisze", min(3, floor((t - 5.55) / .2)) if N.raz("pi" .. floor(t / .2)) then G.dzwiek("papier", .5, 1.5) end
	else w.an, w.fr = "mierzy", 2 if N.raz("ok") then G.dzwiek("g_p5smiech", 1, 1) G.dzwiek("g_p4gong", .7, 1.3) end end
end }
-- Koniec jest w sam raz na niego: owija się własnym bandażem coraz ciaśniej, wskakuje do sarkofagu, wieko się zatrzaskuje. Po chwili wysuwa się łapa z wywieszką: zamknięte.
B.SMIERC = { p5anu = { dl = 6.8, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45
	if t < 1 then w.an, w.fr = "kreci", floor(t * 20) % 4 if N.raz("kr" .. floor(t / .14)) then G.dzwiek("szmata", .7, 1.3) N.pyl(w.x, w.y, 2, 6, BAN, 8, 2) end
	elseif t < 2.9 then w.an, w.fr = "owija", min(3, floor((t - 1) / .42)) if N.raz("ow" .. w.fr) then G.dzwiek("g_p2lina", 1, 1 + w.fr * .15) G.wstrzas(2) N.pyl(w.x, w.y, 1.6, 10, BAN, 6, 2) end if t > 2.6 then w.z = sin((t - 2.6) / .3 * pi) * 1.6 end
	elseif t < 3.8 then w.an, w.fr = "koniec", 1 if N.raz("hop") then G.dzwiek("g_kamien", 1.2, .8) G.dzwiek("uderzenie", 1, .7) G.wstrzas(7) G.krag(w.x, w.y, 5, .5, O.c(ZLO)) N.pyl(w.x, w.y, 2.6, 26, SKO, 8, 2) end
	elseif t < 4.1 then w.an, w.fr = "koniec", 2 if N.raz("wie") then G.dzwiek("g_p5skrz", 1, 1) end
	else
		w.an, w.fr = "koniec", 3 if N.raz("bum") then G.dzwiek("g_p5wieko", 1.3, .7) G.dzwiek("wielkie", .9, .9) G.wstrzas(9) N.pyl(w.x, w.y, 3, 34, SKO, 8, 2) end
		if t < 4.8 then w.fr = 5 else w.fr = 3 + floor(t * 4) % 2 if N.raz("lapa") then G.dzwiek("pyk", 1.2, 1) G.dzwiek("g_p5kap", 1, 1.4) end end
		if t > 6.5 and N.raz("pa") then N.pyl(w.x, w.y, 2.4, 40, BAN, 9, 3) N.pyl(w.x, w.y, 2, 20, { ZLO, TUJ }, 7, 2) G.dzwiek("g_p5pstryk", 1.2, 1.1) end
	end
end } }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t
	local q = type(w.wol) == "table" and w.wol or nil -- u gościa nie ma pamięci bossa
	if st == "idzie" or w.idz then return "idzie", floor(w.faza) % 8
	elseif st == "scena" then return w.an or "stoi", w.fr or 0
	elseif st == "ryczy" then return "ryk", floor(czas * 12) % 2
	elseif st == "p5aurny" or st == "p5aprzest" then return "ryk", floor(czas * 9) % 2
	elseif st == "p5ahak" then
		-- ciągnie, gdy hak już leży
		for _, p in Be_.prom do if p.kto == w then return "szarpie", p.da > 0 and 1 or 0 end end
		for _, p in Be_.poc do if p.typ == "p5ahakl" then return "rzuca", 2 end end
		return "rzuca", floor(czas * 11) % 2
	elseif st == "p5aolej" then return "olej", t < .7 and 0 or t < 1.1 and 1 or 2
	elseif st == "p5apatrz" then return "olej", 2
	elseif st == "p5asoli" then return "soli", floor(t * 7) % 2
	elseif st == "p5amiara" then if q and w.bum == 2 then local e = w.t - q.t0 return "mierzy", e < .95 and 1 or 2 end return "mierzy", 0
	elseif st == "p5anos" then return "nos", floor(t * 6) % 4
	elseif st == "p5arolki" then if t < 4.3 then return "rolki", floor(t * 4) % 2 == 0 and 0 or 0 end return "rolki", 1 + floor(t * 12) % 2
	elseif st == "p5azapl" or st == "oglusz" then return "zapl", floor(t * 7) % 4
	elseif st == "p5apuder" then return "puder", t < .6 and 0 or t < 1 and 1 or 2
	elseif st == "p5aszok" then return "szok", floor(t * 8) % 4 end
	return "stoi", floor(czas * 4) % 4
end
local OSIEM = { olej = true, soli = true, puder = true, mierzy = true, rzuca = true }
local PRZOD = { ryk = true, nos = true, rolki = true, zapl = true, szok = true, kreci = true, ziewa = true, pisze = true, owija = true } -- zawsze przodem do kamery
function B.rysuj(w, duszek, czas, r)
	local k = NR[w.typ]
	if k then local f = floor(czas * (w.stan == "p5amoc" and 6 or 2) + k) % 2 + (w.stan == "p5amoc" and 2 or 0) return duszek(`p5aur{k}{f}`, M.urna, k, f) end
	local an, f = B.poza(w, czas)
	if an == "klebek" then return duszek("p5akle" .. f, M.klebek, f) elseif an == "koniec" then return duszek("p5akon" .. f, M.koniec, f) end
	if PRZOD[an] then r = 2 elseif OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`p5an{an}{r}/{f}`, M.anu, r * 22.5, an, f)
end
function B.zadania(d)
	for f = 0, 3 do d("p5akle" .. f, M.klebek, f) for k = 1, 4 do d(`p5aur{k}{f}`, M.urna, k, f) end end
	for k, n in { p5ahakl = 8, p5aflak = 8, p5aplama = 3, p5askar = 16, p5asol = 3, p5asolp = 1, p5arol = 32, p5akwas = 2, p5achm = 4, p5aser = 2, p5aorg0 = 2, p5aorg1 = 2, p5aorg2 = 2, p5aorg3 = 2, p5awon = 4, p5atas = 16 } do for f = 0, n - 1 do d("be" .. k .. f, M.POC[k], f) end end
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, szarpie = 2 } do for f = 0, n - 1 do d(`p5an{an}{r}/{f}`, M.anu, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { rzuca = 3, olej = 3, soli = 2, mierzy = 3, puder = 3 } do for f = 0, n - 1 do d(`p5an{an}{r}/{f}`, M.anu, r * 22.5, an, f) end end end
	end
	for an, n in { ryk = 2, nos = 4, rolki = 3, zapl = 4, szok = 4, kreci = 4, ziewa = 1, pisze = 4, owija = 4 } do for f = 0, n - 1 do d(`p5an{an}2/{f}`, M.anu, 45, an, f) end end
	for f = 0, 5 do d("p5akon" .. f, M.koniec, f) end
end
local cKR, cPA, cZL, cCZ, cIN, cKO = nil, nil, nil, nil, nil, nil
function B.podloga(ekran)
	local w = anu()
	if not w or w.hp <= 0 or w.umar then return end
	if not cKR then cKR, cPA, cZL, cCZ, cIN, cKO = O.c(KRE), O.c(PAP), O.c(ZLO), O.c(CZ), O.c(PAL.tusz), O.c(KOSC) end
	-- rozwinięte bandaże: na chwilę przed szarpnięciem czerwienieją
	for _, p in Be_.poc do if p.typ == "p5apas" then
		local l = sqrt(p.vx * p.vx + p.vy * p.vy) local a, b, za = p.vx / l, p.vy / l, min(l, p.t * 46 + .5)
		W.pasek(ekran, p.x, p.y, a, b, 0, za, 1.12, 1, cKO, cPA) W.pasek(ekran, p.x, p.y, a, b, 0, za, .8, 1, cKR, cPA)
		for i = 1, floor(za / 3) do local X, Y = p.x + a * i * 3, p.y + b * i * 3 W.pasek(ekran, X + b * .8, Y - a * .8, -b, a, 0, 1.6, .12, 1, cKO, cKO) end
	end end
	-- miarka od balsamisty do kotka i kółko w tej odległości
	if w.stan == "p5amiara" and w.bum == 1 then
		local a, b = kot.x - w.x, kot.y - w.y local d = max(.1, sqrt(a * a + b * b)) a /= d b /= d
		W.pasek(ekran, w.x, w.y, a, b, 1.4, d, .42, 1, cIN, cIN) W.pasek(ekran, w.x, w.y, a, b, 1.4, d, .3, 1, cZL, cZL)
		for i = 2, floor(d) do W.pasek(ekran, w.x + a * i + b * .3, w.y + b * i - a * .3, -b, a, 0, i % 5 == 0 and .6 or .32, .06, 1, cIN, cIN) end
		local X, Y = ekran(w.x, w.y) O.krag(X, Y, math.clamp(d, 3.4, 15.5), 0, cZL)
	end
	-- gdzie stoi chmura trucizny
	for _, p in Be_.poc do if p.typ == "p5achm" then local X, Y = ekran(p.x, p.y) O.krag(X, Y, 1.4, 0, O.c(PAL.ppurpuraj)) end end
end
function B.duszki(dodaj, duszek, czas)
	local w = anu()
	if not w or w.hp <= 0 then return end
	local function zwoje(x0, y0, z0, x1, y1, z1) -- bandaż z małych kawałków, trochę zwisa
		local a, b = x1 - x0, y1 - y0 local d = sqrt(a * a + b * b) if d < .5 then return end
		local k = floor(math.deg(math.atan2(a, -b)) / 22.5 + .5) % 8 local n = floor(d / .92)
		for i = 1, n do local e = i / (n + 1) local f = k * 2 + i % 2 dodaj(duszek("bep5atas" .. f, M.POC.p5atas, f), { x = x0 + a * e, y = y0 + b * e }, z0 + (z1 - z0) * e - sin(e * pi) * .5) end
	end
	for _, p in Be_.poc do if p.typ == "p5ahakl" then zwoje(w.x, w.y, 2.3, p.x, p.y, 1.7) end end
	for _, q in Be_.prom do if q.kto == w then local c, s = cos(q.a), sin(q.a) local x, y = q.x + c * q.za, q.y + s * q.za zwoje(q.x + c * .9, q.y + s * .9, 2.2, x, y, .3) local f = floor(math.deg(math.atan2(c, -s)) / 45 + .5) % 8 dodaj(duszek("bep5ahakl" .. f, M.POC.p5ahakl, f), { x = x, y = y }, .1) end end
	-- zapach idzie za kotkiem
	if wo then for i = 0, 2 do local e = (czas * .8 + i / 3) % 1 local f = floor(czas * 6 + i) % 4 dodaj(duszek("bep5awon" .. f, M.POC.p5awon, f), { x = kot.x + sin(i * 2.1 + czas) * .9, y = kot.y + cos(i * 2.1 + czas) * .9 }, 1.2 + e * 2.4) end end
	-- wiatr z płuc: strzępki bandaża lecą w tę stronę, w którą dmucha
	for _, u in G_.wrogowie do if u.typ == "p5apluca" and u.hp > 0 and u.stan == "p5amoc" and u.t > .9 then
		for i = 0, 17 do local e = (czas * 1.1 + i * .37) % 1 local rot = u.rot + (i * 47 % 48 - 24) local x, y = G_.kier(rot) local r = 2 + e * 20 local f = floor(rot / 22.5 + .5) % 8 * 2 + i % 2 dodaj(duszek("bep5atas" .. f, M.POC.p5atas, f), { x = u.x + x * r, y = u.y + y * r }, 1 + sin(e * 9 + i) * .6) end
	end end
end
return B
