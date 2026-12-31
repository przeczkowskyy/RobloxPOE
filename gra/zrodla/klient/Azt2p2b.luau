--!native
--!optimize 2
-- Zatopione studnie, poziom 2: boss DRUMMER OCTAVIO, ośmiornica dobosz.
-- Pomysł, bębny: osiem bębnów stoi dookoła. Najpierw bębny świecą w kolejności rytmu, potem macka bije w nie w tym samym porządku i z każdego idzie fala. Rozbity bęben wypada z rytmu i zostawia ciszę; po czterech Octavio gubi takt i siedzi ogłuszony.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Azt1n)
local B = { POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZC, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.krem
local V, VC, VJ, KO, KC, WO, WJ, MA = PAL.a2osm, PAL.a2osmc, PAL.a2osmj, PAL.a2kor, PAL.a2korc, PAL.a2wod, PAL.a2wodj, PAL.a2mar
local kr = Na.kr
local SR = 13.2 -- jak daleko od środka stoją bębny

-- głowa i osiem macek. an: stoi 4, idzie 4, klepie 2 (macki w górze), bebni 4 (rytm), pluje 2, solo 4, talerz 2 (rozkłada talerze i klaszcze), oglusz 2; f = klatka
function B.octav(rot, an, f)
	local o = R.model(rot, 2.7)
	local z, prze, sp, gora, usta, bok = 0, 0, 1, {}, 0, 0
	local q = f / 4 * 2 * pi
	if an == "stoi" then z, sp = ({ 0, .4, .7, .4 })[f + 1], ({ 1, .98, .95, .98 })[f + 1] elseif an == "idzie" then z, bok = abs(sin(q)) * .8, cos(q) * 6 elseif an == "klepie" then z, prze, usta = f == 0 and 1 or -.4, f == 0 and -10 or 12, 1.6 gora = f == 0 and { [2] = true, [7] = true } or {} elseif an == "bebni" then z, usta, bok = f % 2 * .8, 1, (f % 2 == 0 and -1 or 1) * 7 gora = f % 2 == 0 and { [1] = true, [4] = true, [6] = true } or { [3] = true, [5] = true, [8] = true } elseif an == "pluje" then z, prze, sp, usta = f == 0 and .6 or -.2, f == 0 and -12 or 14, f == 0 and 1.1 or .92, f == 0 and .6 or 2.6 elseif an == "solo" then z, usta, bok = f % 2 * .5, 2, (f % 2 == 0 and -1 or 1) * 12 for i = 1, 8 do gora[i] = (i + f) % 2 == 0 end elseif an == "talerz" then z, usta = f == 0 and .6 or 0, 2 gora = { [2] = true, [7] = true } elseif an == "oglusz" then z, prze, sp = -.8, 16, .96 bok = f == 0 and 8 or -8 end
	-- macki: trzy człony, przylgawki od spodu, na końcu pałeczka
	for i = 1, 8 do
		local a = (i - .5) * 45 local m = o:at(sin(math.rad(a)) * .24, -cos(math.rad(a)) * .24, .16, a, 1)
		if gora[i] then
			local t = m:at(0, -.1, .1, 0, 1, an == "talerz" and f == 1 and 10 or -28) t:m(0, -.6, 0, 1.9, 1.9, 3.4, V) t:m(0, -1, 3.2, 1.6, 1.6, 3, V) t:m(0, -1.2, 6, 1.2, 1.2, 1.8, VJ) t:m(0, -1.8, .8, .8, .6, 4.6, VJ)
			if an == "talerz" then kr(t, 0, -1.2, 7.6, 5, .7, ZL) kr(t, 0, -1.2, 8.2, 2, .6, ZC) else t:m(0, -1.6, 7.4, .7, 4.6, .7, PAL.a2desj) t:m(0, -4.4, 7.1, 1.4, 1.4, 1.4, KO) end
		else local w = sin(q + i * 1.6) * (an == "idzie" and 1.1 or .4) m:m(w * .3, -1.4, -.8, 2, 3, 2, V) m:m(w * .8, -3.8, -1.4, 1.7, 2.6, 1.6, V) m:m(w * 1.5, -5.8, -1.6 + max(0, w) * .5, 1.3, 2.2, 1.2, VJ) m:m(w * 2, -7.2, -1.6 + max(0, w), 1, 1.2, 1, VJ) end
	end
	local h = o:at(0, 0, .2 + z * .1, 0, sp, prze, bok)
	kr(h, 0, 0, 0, 5.6, 1.6, VC) kr(h, 0, 0, 1.4, 7, 2.4, V) kr(h, 0, .3, 3.6, 8.2, 3.6, V) kr(h, 0, .5, 7, 7, 1.6, V) kr(h, 0, .6, 8.4, 4.6, 1, VJ)
	for i, s in { { 2.4, 1.8, 7.6, 1.6 }, { -2.8, 1, 6.4, 1.3 }, { 1, 3.4, 6.6, 1.4 }, { -1, -.4, 9, 1.3 } } do h:m(s[1], s[2], s[3], s[4], s[4], 1.2, VC) end
	-- twarz: wielkie oczy, uśmiech, przepaska z piórami
	for s = -1, 1, 2 do if an == "oglusz" then h:at(s * .2, -.42, .42, 0, 1, 0, 45):m(0, 0, -1.3, .8, .5, 2.6, INK) h:at(s * .2, -.42, .42, 0, 1, 0, -45):m(0, 0, -1.3, .8, .5, 2.6, INK) else h:m(s * 2, -3.9, 3.2, 2.4, .7, 2.6, PAP) h:m(s * 1.8, -4.3, 3.3, 1.3, .4, 1.7, INK) h:m(s * 2.1, -4.5, 4.3, .6, .3, .6, PAP) h:at(s * .2, -.42, .6, 0, 1, 0, -s * 14):m(0, 0, 0, 2.8, .8, .8, VC) end h:m(s * 3.3, -3.4, 1.8, 1.3, .6, 1, PAL.a2lil) end
	h:m(0, -3.8, 2 - usta * .6, 2.6 + usta * .3, .7, .6 + usta, INK) if usta > 1 then h:m(0, -4.1, 2 - usta * .6, 1.6, .5, .7, PAL.a2lil) end
	kr(h, 0, .3, 6.2, 8.6, 1.1, KO) h:m(0, -4.3, 6, 1.8, .7, 1.6, ZL) for i = -2, 2 do h:at(i * .16, .1, .78, 0, 1, -16, i * 15):m(0, 0, 0, 1.5, .8, 4.4 - abs(i) * .8, i % 2 == 0 and WO or i > 0 and MA or KO) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- człon macki, która sięga daleko (rysuje się ich rząd); k 1 gruby .. 3 cienki, 4 = koniec z pałką
function B.czlon(k) local o = R.model(45, 1.9) if k == 4 then kr(o, 0, 0, 0, 2.6, 2, VJ) o:m(0, 0, 1.6, 1, 1, 3, PAL.a2desj) kr(o, 0, 0, 4, 2.8, 2.4, KO) else local s = ({ 5, 4, 3.2 })[k] kr(o, 0, 0, 0, s, s * .8, V) kr(o, 0, 0, s * .7, s * .6, .6, VJ) o:m(0, -s * .5, .4, s * .4, .5, s * .4, VJ) end return R.duszek(o, { prog = .55 }) end
-- bęben: skóra na malowanej beczce z kocią twarzą. st 0 zwykły, 1 zaraz zagra (świeci), 2 uderzony (skóra wgięta), 3 rozbity
function B.beben(st, f)
	local o = R.model(45, 2)
	if st == 3 then kr(o, 0, 0, 0, 9, 1.4, PAL.a2desc) for i = 0, 5 do local a = i * pi / 3 + .3 o:at(cos(a) * .42, sin(a) * .42, .1, math.deg(a) + 90, 1, 24 + i % 2 * 20):m(0, 0, 0, 3, 1, 3 + i % 3, i % 2 == 0 and KO or PAL.a2nie) end o:m(1, 1, 1.2, 5, 4, .6, KRE) return R.duszek(o, { prog = .5 }) end
	kr(o, 0, 0, 0, 6.4, 1.6, PAL.a2desc) kr(o, 0, 0, 1.4, 9, 2, KO) kr(o, 0, 0, 3.2, 10.4, 2.4, PAL.a2nie) kr(o, 0, 0, 5.4, 9.6, 2, KO) kr(o, 0, 0, 3.8, 10.8, .8, ZL)
	kr(o, 0, 0, 7.2, 10.6, 1, ZL) kr(o, 0, 0, st == 2 and 7.8 or 8, 9, st == 2 and .3 or .8, st == 1 and (f % 2 == 0 and MA or KC) or KRE) kr(o, 0, 0, st == 2 and 8 or 8.6, 3.6, .3, st == 1 and KO or PAL.a2desj)
	for q = -1, 1, 2 do o:m(q * 1.7, -5.2, 4, 1.7, .7, 1.7, PAP) o:m(q * 1.5, -5.6, 4.2, .8, .4, 1.1, INK) o:m(q * 4, 1, 8, 1.8, 1.8, 2, KO) end o:m(0, -5.3, 2.4, st == 2 and 2 or 2.6, .6, st == 0 and .6 or 1.6, INK)
	if st == 1 then for i = 0, 2 do local a = i * 2.1 + f o:m(cos(a) * 5.6, sin(a) * 5.6, 11 + (i + f) % 3, 1.2, 1.2, 1.2, MA) end end
	return R.duszek(o, { prog = .5 })
end
function B.POC.a2atr(f) local o = R.model(0, 1.5) local q = f % 2 * .5 kr(o, 0, 0, q, 4, 3.2, INK) o:m(0, 0, 3 + q, 2, 2, 1.2, INK) o:m(-.8, -1, 1.4 + q, 1.1, 1.1, 1.2, VC) return R.duszek(o, { prog = .5 }) end
function B.POC.a2nuta(f) local o = R.model(45, 1.6) local k = ({ KO, MA, WO, PAL.a2lil })[f % 4 + 1] kr(o, -1, 0, 0, 3, 2, k) o:m(.2, 0, 1, .8, .8, 6, INK) o:m(1.4, 0, 5.6, 2.4, .8, 1.4, k) return R.duszek(o, { prog = .5 }) end

B.T = {
	a2octav = { n = "DRUMMER OCTAVIO", hp = 172000, bije = 3.8, exp = 162, zl = { 322, 422 }, r = 1.8, wys = 5, pas = 9.4, prog = 32, hoj = 6, od = 30, odr = .01, panc = 30, boss = true, dud = true, kol = { V, VC, VJ, KO } },
	a2beben = { n = "WAR DRUM", hp = 640, exp = 8, zl = { 3, 7 }, r = 1.1, wys = 2.4, pas = 3.4, prog = 99, hoj = 0, od = 60, re = 0, odr = 0, dud = true, kol = { KO, PAL.a2nie, ZL, KRE } },
}
B.STANY = { "a2klep", "a2rytm", "a2atram", "a2solo", "a2talerz", "a2swieci", "a2dudni", "a2pekl" }
local TALIA = {
	{ "a2klep", "a2klep", "a2klep", "a2rytm", "a2atram" },
	{ "a2klep", "a2klep", "a2klep", "a2klep", "a2rytm", "a2atram", "a2solo", "a2solo" },
	{ "a2klep", "a2klep", "a2klep", "a2rytm", "a2rytm", "a2atram", "a2solo", "a2talerz", "a2talerz" },
}
local TUSZ, DRZ = { INK, VC, V }, { KO, PAL.a2nie, ZL, KRE }
-- rytmy: w których ćwierćnutach pada uderzenie
local RYTM = { { 0, 1, 2, 3, 3.5, 4 }, { 0, .5, 1, 2, 2.5, 3, 4 }, { 0, .75, 1.5, 2, 2.75, 3.5, 4, 4.25 } }
local TAKT = .62
local ZAP = 1.15 -- ile trwa pokaz kolejności przed graniem
-- nuta z ośmiu kleksów (prawo, dół): laska, chorągiewka i brzuszek
local NUTA = { { 1.6, -5.4 }, { 1.6, -3 }, { 3.6, -4.4 }, { 5, -2.6 }, { 1.6, -.6 }, { 1.6, 1.8 }, { -.6, 2.4 }, { -2.6, 3.2 } }
local G_ = nil

function B.start(N, RU)
	local G, Be, obrot, idz, los, sila, sypnij, poc, kot = N.G, N.Be, N.obrot, N.idz, N.los, N.sila, N.sypnij, N.poc, N.kot
	G_ = G
	local stan, napis = Na.stan, Na.napis
	local cKO, cMA, cIN, cV = O.c(KC), O.c(ZL), O.c(VC), O.c(V)
	local gosc = function() return G.gosc and G.gosc() end
	local A = {}
	local function miejsceB(w, i) local x, y = G.kier(i * 45 + 22.5) return w.dx + x * SR, w.dy + y * SR end
	local function zywe(m) local l = {} for i = 0, 7 do local v = m.beb and m.beb[i] if v and v.hp > 0 then l[#l + 1] = v end end return l end
	-- dwie macki na krzyż tam, gdzie zaraz będzie kotek; w trzeciej fazie krzyż obraca się i spada drugi raz
	function A.a2klep(w, dt, dx, dy, d, fa, m)
		local n = fa > 1 and 2 or 1 obrot(w, G.cel(w, dx, dy), 260 * dt)
		if w.kro < n and w.t > .3 + w.kro * .95 then
			w.kro += 1 local X, Y = G.za(w, .7) local k = G.kat(X - w.x, Y - w.y) + (w.kro == 2 and 45 or 0) m.kx, m.ky, m.kk, m.kt = X, Y, k, w.t + .78
			for i, s in { 45, -45 } do local x, y = G.kier(k + s) Be.pas(X - x * 5, Y - y * 5, k + s, 10, 1, .72 + (i - 1) * .22, sila(w, 24, 30), w, function(a, b) G.wstrzas(4) G.dzwiek("g_p5klap", .9, .8 + i * .1) G.dzwiek("uderzenie", .5, 1.1) for e = -4, 4, 2 do sypnij(X + x * e, Y + y * e, .5, 3, { V, VJ, WJ }, 6) end end, { kolor = cKO }) end
		end
		if w.t > .3 + n * .95 + .45 then stan(w, "stoi") w.odp = .25 end
	end
	-- rytm: bębny świecą po kolei, potem w tej samej kolejności dudnią i ślą fale do środka
	function A.a2rytm(w, dt, dx, dy, d, fa, m)
		local r = RYTM[fa]
		if w.kro == 0 then
			w.kro = 1 local z = zywe(m) if #z == 0 then stan(w, "a2solo") return end
			m.kol = {} local s = floor(los(0, 7.99)) local kr_ = los(0, 1) < .5 and 1 or -1 for i = 1, #r do m.kol[i] = m.beb[(s + (i - 1) * kr_ * (fa == 1 and 1 or 3)) % 8] end
			G.dzwiek("werbel", .8, 1.2) if not m.info then m.info = true napis(G, "WATCH THE DRUMS! SMASH A FEW", ZL, 2.8) end
		end
		obrot(w, w.rot + 90, 120 * dt)
		-- pokaz
		local i = w.kro if i <= #r then if w.t > .25 + (i - 1) * (ZAP / #r) then w.kro += 1 local v = m.kol[i] if v and v.hp > 0 then stan(v, "a2swieci") v.nrb = i G.dzwiek("g_p2kokos", .7, .8 + i * .08) end end return end
		local j = i - #r local t0 = .25 + ZAP + .35
		if j <= #r and w.t > t0 + r[j] * TAKT then
			w.kro += 1 local v = m.kol[j]
			if v and v.hp > 0 then stan(v, "a2dudni") G.wstrzas(3) G.dzwiek("g_goliat", .7, .9 + j % 3 * .1) G.dzwiek("werbel", .6, .7 + j % 4 * .08) local k = G.kat(w.dx - v.x, w.dy - v.y) Be.fala(v.x, v.y, 1.4, 21, 9.5 + fa, sila(w, 20, 25), w, { rot = k, luk = 96, kolor = ({ cKO, cMA, cV })[j % 3 + 1] }) sypnij(v.x, v.y, 1, 8, DRZ, 6) else G.dzwiek("nie", .5, .8) end
		end
		if j > #r and w.t > t0 + r[#r] * TAKT + .7 then stan(w, "stoi") w.odp = .5 end
	end
	-- atrament: kleksy układają się w nutę, od góry do brzuszka
	function A.a2atram(w, dt, dx, dy, d, fa, m)
		obrot(w, G.cel(w, dx, dy), 260 * dt)
		if w.kro == 0 and w.t > .4 then w.kro = 1 m.ax, m.ay = kot.x, kot.y end
		if w.kro > 0 and w.kro <= 8 and w.t > .4 + w.kro * .11 then
			local q = NUTA[w.kro] w.kro += 1 local X, Y = m.ax + (q[1] + q[2]) * .7071, m.ay + (q[1] - q[2]) * .7071
			if not G.wysokie(X, Y) then
				table.insert(poc, { typ = "a2atr", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .8, kto = w }) G.dzwiek("g_slina", .5, .9 + w.kro * .05)
				Be.strefa(X, Y, w.kro > 7 and 2.1 or 1.5, .8, sila(w, 19, 24), w, function(a, b) sypnij(a, b, 1.2, 8, TUSZ, 5) G.dzwiek("g_p1chlup", .5, .8) Be.kaluza(a, b, 1.5, 5, { dmg = sila(w, 2, 3), ef = "lep", kolor = cIN, moc = w.mo }) end, cIN)
			end
		end
		if w.t > 1.9 then stan(w, "stoi") w.odp = .3 end
	end
	-- solo: bębni po ziemi ośmioma mackami, ślad idzie po spirali od niego na zewnątrz
	function A.a2solo(w, dt, dx, dy, d, fa, m)
		local n = 18 + fa * 4
		if w.kro == 0 then w.kro = 1 m.sa = math.rad(G.kat(dx, dy) - 90) + pi m.ss = los(0, 1) < .5 and 1 or -1 G.dzwiek("werbel", 1, 1.4) end
		if w.kro <= n and w.t > .3 + w.kro * .085 then
			local i = w.kro w.kro += 1 local r = 2.6 + i * .42 m.sa += m.ss * 2 / r
			for s = 0, 1 do local X, Y = w.x + cos(m.sa + s * pi) * r, w.y + sin(m.sa + s * pi) * r if not G.wysokie(X, Y) then Be.strefa(X, Y, 1.35, .6, sila(w, 17, 22), w, function(a, b) sypnij(a, b, .8, 4, { V, VJ, ZL }, 5) if s == 0 then G.dzwiek("g_p2kokos", .45, .8 + (i % 4) * .12) end end, cKO) end end
		end
		if w.t > .3 + n * .085 + .9 then stan(w, "stoi") w.odp = .4 end
	end
	-- talerze: najpierw trzaskają dwa boki areny, potem środek
	function A.a2talerz(w, dt, dx, dy, d, fa, m)
		if w.kro == 0 then w.kro = 1 w.rot = G.cel(w, dx, dy) local x, y = G.kier(w.rot) for s = -1, 1, 2 do Be.pas(w.x - y * s * 6.2 - x * 5, w.y + x * s * 6.2 - y * 5, w.rot, 22, 3.6, .95, sila(w, 27, 34), w, s == 1 and function() G.wstrzas(7) G.dzwiek("g_p4gong", .9, 1.5) G.dzwiek("rzmetal", .8, .8) end or function() end, { kolor = cMA }) end end
		if w.kro == 1 and w.t > 1.05 then w.kro = 2 local x, y = G.kier(w.rot) Be.pas(w.x - x * 5, w.y - y * 5, w.rot, 22, 2.6, .75, sila(w, 27, 34), w, function() G.wstrzas(7) G.dzwiek("g_p4gong", .9, 1.2) G.dzwiek("rzmetal", .8, .6) for i = 1, 6 do sypnij(w.x + x * i * 2.4, w.y + y * i * 2.4, .8, 4, { ZL, PAP }, 6) end end, { kolor = cMA }) end
		if w.t > 2.3 then stan(w, "stoi") w.odp = .4 end
	end
	function RU.a2beben(v, dt, dx, dy, d)
		v.t += dt v.kx, v.ky = 0, 0 v.x, v.y = v.dx, v.dy local w = v.pan if not w or w.hp <= 0 or not w.wol then if not gosc() then Na.zgas(G, v) end return end
		if v.stan == "a2dudni" and v.t > .5 or v.stan == "a2swieci" and v.t > 6 then stan(v, "stoi") end
	end
	RU.a2octav = Na.boss({ N = N, A = A, TALIA = TALIA, rykT = 1.3, ogl = 2, blisko = { a2klep = 14 },
		zawsze = function(w, dt, dx, dy, d, fa, m)
			if gosc() or w.pod or w.hp <= 0 then return end
			if m.wroc and w.stan ~= "oglusz" then m.wroc -= dt if m.wroc <= 0 then m.wroc, m.beb = nil, nil end end
			if m.wroc then return end
			if not m.beb then m.beb, m.pek = {}, 0 for i = 0, 7 do local X, Y = miejsceB(w, i) local v = G.nowy("a2beben", X, Y, w.mo) v.x, v.y, v.dx, v.dy, v.zly, v.pan, v.bezl = X, Y, X, Y, true, w, true v.t, v.stan = i * .1, "stoi" m.beb[i] = v sypnij(X, Y, 1, 8, DRZ, 6) end G.dzwiek("werbel", .8, .9) end
			local n = #zywe(m) if n <= 4 and w.stan ~= "ryczy" and w.stan ~= "oglusz" then
				for i = 0, 7 do local v = m.beb[i] if v and v.hp > 0 then Na.zgas(G, v) sypnij(v.x, v.y, 1, 12, DRZ, 7) end end
				Na.posprzataj(Be, w) napis(G, "HE LOST THE BEAT!", ZL, 2.6) G.dzwiek("rozpad", 1, .9) G.dzwiek("g_p4gong", .8, .7) G.dzwiek("g_wycie", .6, 1.4) G.wstrzas(8) stan(w, "oglusz") w.ile = 4.4 m.brak = true
			end
		end,
		wstal = function(w, fa, m) if m.brak then m.brak, m.wroc, m.beb = nil, 9, {} end end,
		czysc = function(w) Na.posprzataj(Be, w) end,
		ryk = function(w, fa, m) G.dzwiek("werbel", 1.1, .8) G.dzwiek("g_smiechM", .9, 1.2) G.wstrzas(8) G.krag(w.x, w.y, 7, .6, cMA) sypnij(w.x, w.y, 3, 30, { V, VJ, ZL, KO }, 9) for i = 0, 11 do local x, y = G.kier(i * 30) table.insert(poc, { typ = "a2nuta", x = w.x + x * 2, y = w.y + y * 2, z = 2, vx = x * 7, vy = y * 7, r = 0, t = i % 3 * .1, dl = 1, kto = w }) end end,
		idz = function(w, dt, dx, dy, d, r, fa, m) if d > 5 then w.stan = "idzie" N.gonKota(w, dx, dy, 3.6 + fa * .4, dt) else w.stan = "stoi" end end })
end
-- rozbity bęben: huk, a Octavio krzywi się od fałszu
function B.zginal(v) if v.typ == "a2beben" and G_ then G_.dzwiek("rozbicie", .9, .9) G_.dzwiek("werbel", .7, .5) end end

function B.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "a2beben" then local s, f = st == "a2swieci" and 1 or st == "a2dudni" and t < .3 and 2 or 0, st == "a2swieci" and floor(czas * 8) % 2 or 0 return duszek(`a2beb{s}{f}`, B.beben, s, f) end
	local an, f = "stoi", floor(czas * 3) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza * .6) % 4 elseif st == "a2klep" then an, f = "klepie", (t < .75 or t > 1.35 and t < 1.7) and 0 or 1 elseif st == "a2rytm" then an, f = "bebni", floor(t / .31) % 4 elseif st == "a2atram" then an, f = "pluje", t < .4 and 0 or 1 elseif st == "a2solo" then an, f = "solo", floor(t * 12) % 4 elseif st == "a2talerz" then an, f = "talerz", (t > .9 and t < 1.2 or t > 1.75) and 1 or 0 elseif st == "ryczy" or st == "scena" then an, f = "solo", floor(t * 10) % 4 elseif st == "oglusz" then an, f = "oglusz", floor(czas * 3) % 2 end
	return duszek(`a2oct{an}{r}{f}`, B.octav, r * 22.5, an, f)
end
function B.zadania(d)
	for k = 1, 4 do d("a2czl" .. k, B.czlon, k) d("a2nut" .. k - 1, B.POC.a2nuta, k - 1) end for _, q in { { 0, 0 }, { 1, 0 }, { 1, 1 }, { 2, 0 } } do d(`a2beb{q[1]}{q[2]}`, B.beben, q[1], q[2]) end
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 4, klepie = 2, bebni = 4, pluje = 2, solo = 4, talerz = 2, oglusz = 2 } do for f = 0, n - 1 do d(`a2oct{an}{r}{f}`, B.octav, r * 22.5, an, f) end end end
end
-- długa macka do bębna, w który właśnie uderza
function B.duszki(dodaj, duszek, czas)
	if not G_ then return end
	local w = nil for _, q in G_.wrogowie do if q.typ == "a2octav" and q.hp > 0 then w = q end end
	if not w or w.ukr or (w.x - G_.kot.x) ^ 2 + (w.y - G_.kot.y) ^ 2 > 1600 then return end
	for _, v in G_.wrogowie do if v.typ == "a2beben" and v.hp > 0 and v.stan == "a2dudni" and v.t < .42 then
		local dx, dy = v.x - w.x, v.y - w.y local e = sin(min(1, v.t / .42) * pi) local n = 14 local s = min(1, e * 1.5)
		for i = 1, n do local q = i / n * s dodaj(duszek("a2czl" .. (i == n and 4 or i < 6 and 1 or i < 11 and 2 or 3), B.czlon, i == n and 4 or i < 6 and 1 or i < 11 and 2 or 3), { x = w.x + dx * q, y = w.y + dy * q }, 1 + sin(q * pi) * 3.4 + q * 1.4) end
	end
	if v.typ == "a2beben" and v.hp > 0 and v.stan == "a2swieci" then local f = (v.nrb or 1) % 4 dodaj(duszek("a2nut" .. f, B.POC.a2nuta, f), { x = v.x, y = v.y }, 2.6 + abs(sin(czas * 7)) * .5) end end
end

-- ---------- wejście: z wody wychodzą macki z pałeczkami, wybijają rytm, dopiero potem wyłania się głowa ----------
B.SCENKI.a2octav = { dl = 4.2, im = 2.8, f = function(w, t, N)
	local G = N.G w.rot = 45
	if t < 1.9 then
		w.stan, w.t, w.z = "a2rytm", t, -2.6 + min(1, t / .5) * .7
		for i, q in { .5, .9, 1.1, 1.3, 1.7 } do if t > q and N.raz("b" .. i) then G.dzwiek("werbel", .9, .8 + i * .1) G.wstrzas(3) N.pyl(w.x, w.y, 2, 8, { WO, WJ, PAP }, 6) end end
	elseif t < 2.6 then local e = (t - 1.9) / .7 w.stan, w.t = "a2klep", .2 w.z = -1.9 + 1.9 * min(1, e * 2) + sin(e * pi) * 1.6 if N.raz("hop") then G.dzwiek("g_plusk", 1.1, .7) G.wstrzas(7) N.pyl(w.x, w.y, 2.6, 34, { WO, WJ, PAP }, 9) end
	else w.z = 0 N.ryk(w, "ryk", 2) if N.raz("gong") then G.dzwiek("g_p4gong", 1, .9) G.dzwiek("g_smiechM", .9, 1.2) end w.stan, w.t = t > 3.8 and "stoi" or "scena", t end
end }
-- ---------- koniec: ostatnie solo coraz wolniejsze, pstryk pałeczki, plusk ----------
B.SMIERC.a2octav = { dl = 3.6, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G w.z, w.tar, w.pod = 0, nil, nil
	if N.raz("bok") then w.bokS = (G.kot.x + G.kot.y - w.sx - w.sy) > 0 and -1 or 1 if G_ then for _, v in G_.wrogowie do if v.typ == "a2beben" and v.hp > 0 then N.pyl(v.x, v.y, 1.2, 10, DRZ, 7) v.hp, v.umar, v.t = 0, true, 0 end end end end
	local s = w.bokS * 2.6 * min(1, max(0, t - .3)) w.x, w.y, w.rot = w.sx + s, w.sy + s, 45
	if t < 1.6 then w.stan, w.t = "a2solo", t < 1 and t or floor(t * 5) / 12 for i, q in { .1, .25, .4, .6, .85, 1.2 } do if t > q and N.raz("b" .. i) then G.dzwiek("werbel", .8, 1.3 - i * .1) end end
	elseif t < 2.5 then w.stan, w.t = "oglusz", t if N.raz("oj") then G.dzwiek("g_wdech", .9, .8) end
	else local e = min(1, (t - 2.5) / .6) w.stan, w.t = "oglusz", 0 w.z = -e * 4 if e >= 1 then w.pod = true end if N.raz("plum") then G.dzwiek("g_plusk", 1.2, .6) G.dzwiek("g_p4gong", .9, .6) G.wstrzas(7) N.pyl(w.x, w.y, 2.6, 44, { WO, WJ, PAP, V }, 10, 1) for i = 0, 7 do local x, y = sin(i * pi / 4), -cos(i * pi / 4) table.insert(G.poc(), { wy = true, typ = "a2nuta", x = w.x + x, y = w.y + y, z = 1.5, vx = x * 5, vy = y * 5, r = 0, t = i % 2 * .2, dl = 1.3, kto = w, przez = true }) end end end
end }
B.GLOSY = {
	P = { a2beben = { cz = { "werbel", .3, .8 }, at = { "werbel", .4, .7 } }, a2wegorz = { cz = { "g_prad", .4, 1.4 }, at = { "g_syk", .7, 1.2 }, st = { a2rzuct = { "rzut", .6, .9 }, a2razi = { "g_prad", 1, 1.1 } } } },
	B = { a2octav = { ryczy = { "g_smiechM", 1, 1.1 }, scena = { "g_smiechM", .9, 1.2 }, a2klep = { "g_brzuch", .7, 1.3 }, a2rytm = { "g_p2flet", .5, .7 }, a2atram = { "g_p1ptui", .9, .7 }, a2solo = { "g_smiechM", .7, 1.5 }, a2talerz = { "g_wdech", .9, .9 }, oglusz = { "g_wycie", .8, 1.2 } } },
}
return B
