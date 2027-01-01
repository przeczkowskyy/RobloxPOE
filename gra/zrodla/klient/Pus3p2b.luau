--!native
--!optimize 2
-- COYOTE CAL, jodłujący kojot z banjo. Walka, wejście na arenę i śmierć; wygląd jest w Pus3p2c.luau.
-- Pomysł: echo. Zawołanie idzie od niego pierścieniem do ścian kanionu, a po chwili wraca od brzegów do środka, więc każde trzeba przeturlać dwa razy.
-- Od początku: trzy cięcia struną, echo, skrzynia ACME na gumce (z daleka gumka ściąga ją z powrotem na niego), tunele namalowane na skałach (w ostatni wpada nosem). Od 66% życia: kanon, czyli gramofony powtarzają zawołanie. Od 33%: solo, nuty jadą po strunach.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Pus3p2c)
local Bo = { T = {}, RU = {}, POC = W.POC, W = W }
local sin, cos, abs, pi, max, min, floor, sqrt, deg = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.deg
local g = Random.new()
local PAP, ZL, CZ = PAL.papier, PAL.zloto, PAL.czer
local PYL = { PAL.p3pyl, PAL.p3piasj, PAL.p3krem }
local OGN = { PAL.ogien, PAL.ogienj, PAP, PAL.p3kop }
local FAR = { PAL.tusz, PAP, PAL.p3skala, PAL.p3krem }
Bo.T = {
	p3cal = { n = "COYOTE CAL", hp = 150000, bije = 2.7, exp = 335, zl = { 490, 660 }, r = 1.5, wys = 7, pas = 10, prog = 36, hoj = 6, od = 34, odr = 0, panc = 24, zyw = 20, boss = true, dud = true, kol = { PAL.p3koj, PAL.p3krem, PAL.pturkus, CZ } },
}
Bo.STANY = { "p3strun", "p3jodl", "p3slucha", "p3proca", "p3puszcza", "p3osmal", "p3malu", "p3znika", "p3tunel", "p3plask", "p3kanon", "p3solo", "p3uklon" }
for _, k in { "p3echo", "p3acme", "p3tun", "p3dziur", "p3gram", "p3strs" } do W.POC[k] = W.POC.p3znak2 end
local c = function(h) return R.u32(R.hx(h)) end
local cPAP, cCZ, cZL, cINK, cGUM, cSTA, cFIO = c(PAP), c(CZ), c(ZL), c(PAL.tusz), c(PAL.czerj), c(PAL.stal), c(PAL.p3fio)
local Be_, G_, kot_ = nil, nil, nil
local boss_, sr = nil, nil
local function napis(t, k, p) require(script.Parent.Kampania).baner(t, p, k) end
local function kot2() return G_.kot or kot_ end
local RA = 20.6 -- ściany kanionu, od których odbija się głos
-- kiedy woła (jodłowanie w każdej fazie i kanon): to samo czyta obrazek, bo gość zna tylko czas stanu
local WOLA, KANON = { { .75, 2.35 }, { .7, 1.45, 3 }, { .65, 1.15, 2.4, 3.1 } }, { 1.1, 2.9, 4.7 }

-- echo: X0 = po jakim czasie rusza od ścian, Y0 = prędkość; oddaje promień albo nic
local function echo(p) local t = p.t - p.X0 if t < 0 then return nil end local r = RA - t * p.Y0 return r > .2 and r or nil end
-- skrzynia ACME: X0, Y0 = gdzie stał kojot, X, Y = gdzie spada, r = 1, gdy gumka wystarczająco się naciągnęła i ściąga ją z powrotem
local LOT, WIS, WRO = .7, .55, .4 -- lot, chwila na ziemi, powrót
local function gdzieAcme(p)
	if p.t < LOT then local e = p.t / LOT return p.X0 + (p.X - p.X0) * e, p.Y0 + (p.Y - p.Y0) * e, 1.6 * (1 - e) + sin(e * pi) * 3.6 end
	local t = p.t - LOT
	if p.r < 1 or t < WIS then local d = p.r == 1 and max(0, t / WIS - .4) * .25 or 0 return p.X + (p.X0 - p.X) * .06 * d * sin(t * 40), p.Y + (p.Y0 - p.Y) * .06 * d * sin(t * 40), 0 end
	local e = min(1, (t - WIS) / WRO) ^ 1.6 return p.X + (p.X0 - p.X) * e, p.Y + (p.Y0 - p.Y) * e, sin(e * pi) * 1.4 + .4 * e
end

function Bo.krok(dt)
	boss_ = nil
	if not Be_ then return end
	for _, w in G_.wrogowie do if w.typ == "p3cal" and w.hp > 0 then boss_ = w sr = sr or { x = w.dx, y = w.dy } end end
	local ja, w = kot2(), boss_
	if not w then for _, p in Be_.poc do if p.typ:sub(1, 6) == "p3echo" or p.typ == "p3tun" or p.typ == "p3gram" then p.t = p.dl end end return end
	for _, p in Be_.poc do
		if p.typ == "p3echo" then
			local r = echo(p)
			if r then
				if not p.byl then p.byl = true G_.dzwiek("g_wycie", .7, 1.5) end
				local d = sqrt((ja.x - p.x) ^ 2 + (ja.y - p.y) ^ 2)
				if not p.traf and abs(d - r) < .55 and ja.hp > 0 and ja.anim ~= "zryw" and ja.niet <= 0 and ja.zz < .5 and not ja.scena then
					p.traf = true local x, y = (p.x - ja.x) / max(d, .1), (p.y - ja.y) / max(d, .1) G_.boli(p.dmg, x, y, 7, w)
				end
			end
		elseif p.typ == "p3acme" then
			p.x, p.y, p.z = gdzieAcme(p)
			if p.r == 1 and p.t > LOT + .12 and not p.byl then p.byl = true G_.dzwiek("rzluk", 1, .7) end
		elseif p.typ:sub(1, 6) == "p3nuta" and p.X0 then
			-- nuta jedzie po strunie i kołysze się na boki
			local s = p.t * p.Y0 local b = sin(s * .55 + p.X) * .55 p.x, p.y = p.X0 + p.Y * s - p.r * b, p.spad + p.r * s + p.Y * b p.z = .3 + abs(sin(p.t * 7)) * .5
		end
	end
end

-- pierścień głosu z literami
local function pierscien(O, X, Y, r, k, kj) O.luk(X, Y, 0, 180, max(.1, r - .4), r + .4, 1, k) O.krag(X, Y, r, 0, kj) O.krag(X, Y, max(.2, r - .1), 0, kj) end
local SLOWO = { "HOO!", "HOO...", "hoo..." }
function Bo.podloga(ekran, O)
	if not Be_ then return end
	local ja = kot2()
	for _, p in Be_.poc do
		if p.typ == "p3echo" then
			local X, Y = ekran(p.x, p.y)
			local r = echo(p)
			if r then
				pierscien(O, X, Y, r, cCZ, cPAP)
				for i = 0, 5 do local x, y = G_.kier(i * 60 + 20) if r > 4 then local U, V = ekran(p.x + x * (r + 1.2), p.y + y * (r + 1.2)) O.napisSr(SLOWO[i % 3 + 1]:upper(), U - O.cx, V - O.cy - 14, cPAP, 2) end end
			elseif p.X0 - p.t < .7 then
				-- ściany kanionu już drżą: zaraz odda
				local e = 1 - (p.X0 - p.t) / .7 for i = 0, 2 do O.krag(X, Y, RA + .8 + sin(p.t * 50 + i * 2) * .25 - i * .4 * e, 0, i == 1 and cPAP or cCZ) end
			end
		elseif p.typ == "p3tun" and p.X0 then
			-- namalowana droga od tunelu do tunelu
			local L = p.Y local e = min(1, p.t / .35)
			for s = 1, L * e, 1.6 do for i = 0, 5 do for q = -1, 1 do local b = q * 1.75 if q ~= 0 or i < 4 then local X, Y = ekran(p.x + p.vx * (s + i * .16) - p.vy * b, p.y + p.vy * (s + i * .16) + p.vx * b) O.pkt(floor((X - O.cx) / 2) * 2, floor((Y - O.cy) / 2) * 2, 5, 4, q == 0 and cZL or cPAP) end end end end
		elseif p.typ == "p3strs" then
			-- struny przez całą arenę; ta, po której zaraz pojedzie nuta, drży
			local e = min(1, p.t / .4) local dz = p.t * 46
			for i = -3, 3 do
				local b = i * 3.4 local pol = sqrt(max(0, 19.5 ^ 2 - b * b))
				for s = -pol, -pol + pol * 2 * e, .55 do
					local d = b + sin(dz + s * 1.1 + i) * .06 * (1 + abs(sin(s * .4 + p.t * 5))) local X, Y = ekran(p.x + p.vx * s - p.vy * d, p.y + p.vy * s + p.vx * d) X, Y = floor((X - O.cx) / 2) * 2, floor((Y - O.cy) / 2) * 2 O.pkt(X, Y, 4, 8, cFIO) O.pkt(X, Y, 2, 8, cSTA)
				end
			end
		end
	end
end
function Bo.cialo(dodaj, duszek, czas)
	if not Be_ then return end
	for _, p in Be_.poc do
		if p.typ == "p3acme" then
			local x, y, z = gdzieAcme(p) dodaj(duszek("p3acme" .. floor(p.t * 9) % 4, W.acme, floor(p.t * 9) % 4), { x = x, y = y }, z + (p.t > LOT and abs(sin(p.t * 20)) * .12 or 0))
			-- czerwona gumka od procy do skrzyni
			local a, b = p.X0 - x, p.Y0 - y local n = floor(sqrt(a * a + b * b) / .5) for i = 1, n do local e = i / (n + 1) local lu = p.r == 1 and .15 or 1 dodaj(duszek("p3gumka", W.gumka), { x = x + a * e, y = y + b * e }, .5 + (z - .3) * (1 - e) * .8 + 1.1 * e - sin(e * pi) * lu * .7 + (p.r == 1 and p.t > LOT and sin(p.t * 60 + i) * .06 or 0)) end
		elseif p.typ == "p3tun" then
			-- wyrasta, stoi, chowa się
			local t, o = p.t, p.dl - p.t local f = (t < .1 or o < .1) and 0 or (t < .2 or o < .2) and 1 or t < .28 and 2 or p.r == 2 and 4 or 3
			local r = floor(deg(math.atan2(p.vx, -p.vy)) / 45 + .5) % 8 dodaj(duszek(`p3tunel{r}{f}`, W.tunel, r * 45, f), { x = p.x - p.vx * 1.1, y = p.y - p.vy * 1.1 }, 0)
		elseif p.typ == "p3dziur" then dodaj(duszek("p3dziura" .. min(2, floor(min(p.t, p.dl - p.t) / .08)), W.dziura, min(2, max(0, floor(min(p.t, p.dl - p.t) / .08)))), { x = p.x + .4, y = p.y - .4 }, .02)
		elseif p.typ == "p3gram" then local f = p.gra and p.t - p.gra < .5 and floor(p.t * 14) % 2 or 0 dodaj(duszek("p3gramo" .. f, W.gramofon, 45, f), p, max(0, 1 - p.t / .25) * 3) end
	end
end
function Bo.czysc() boss_, sr = nil, nil end

-- ---------- walka ----------
local RU = Bo.RU
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	Be_, G_, kot_ = Be, G, kot
	local obrot, nowyStan, sila, los, sypnij = N.obrot, N.nowyStan, N.sila, N.los, N.sypnij
	local function mozg(w) local m = w.wol if type(m) ~= "table" then m = { nr = 0 } w.wol = m end m.nr = m.nr or 0 return m end
	local function w2(x, y, a, r) local u, v = G.kier(a) return x + u * r, y + v * r end
	local function naArenie(w, r, x, y) local a, b = x - w.dx, y - w.dy local d = sqrt(a * a + b * b) if d > r then x, y = w.dx + a * r / d, w.dy + b * r / d end return G.wolne(x, y) end
	local function stan(w, s) w.bum = nil nowyStan(w, s) end
	local function dalej(w, zw) w.z = 0 mozg(w).czeka = zw stan(w, "stoi") end
	local function znacz(w, typ, x, y, dl, q) local p = { typ = typ, x = x, y = y, z = 0, vx = 0, vy = 0, t = 0, dl = dl, stoi = true, dmg = 0, kto = w } for k, v in q or {} do p[k] = v end table.insert(poc, p) return p end
	local VO, VE = 12.5, 10 -- jak szybko głos idzie i jak szybko wraca

	local ATAK, ZACZNIJ = {}, {}
	-- ---------- wybór ----------
	local function wybierz(w, fa)
		local m = mozg(w)
		if m.nast then local n = m.nast m.nast = nil return n end
		m.nr += 1
		if m.nr % 2 == 1 then return "p3strun" end
		if m.nr == 2 then m.ost = "p3jodl" return "p3jodl" end
		if m.nr == 4 then m.ost = "p3proca" return "p3proca" end
		local l = {}
		local function daj(n, q) if m.ost ~= n and m.ost2 ~= n then for _ = 1, q do table.insert(l, n) end end end
		daj("p3jodl", 5) daj("p3proca", 4) daj("p3malu", 4)
		if fa > 1 then daj("p3kanon", 5) end
		if fa > 2 then daj("p3solo", 5) end
		local n = l[g:NextInteger(1, #l)]
		m.ost2, m.ost = m.ost, n
		return n
	end

	-- ---------- 1. zwykły atak: trzy cięcia struną, każde pod innym kątem przez miejsce, w którym stoi kotek ----------
	function ZACZNIJ.p3strun(w, fa) local m = mozg(w) m.idz, m.k0 = 1.3, g:NextInteger(0, 2) stan(w, "p3strun") w.ileS = 0 end
	function ATAK.p3strun(w, dt, dx, dy, d, fa)
		local m = mozg(w) local co, dl = ({ .5, .44, .4 })[fa], ({ .6, .54, .5 })[fa]
		if w.ileS == 0 and m.idz > 0 and d > 7 then m.idz -= dt w.t = 0 obrot(w, G.cel(w, dx, dy), 400 * dt) G.rusz(w, dx / d * 10 * dt, dy / d * 10 * dt) w.faza = (w.faza or 0) + dt * 20 return end
		obrot(w, G.cel(w, dx, dy), 360 * dt)
		if w.ileS < 3 and w.t > w.ileS * co then
			w.ileS += 1
			local x, y = kot.x + G.zx(w, .3), kot.y + G.zy(w, .3) local a = G.cel(w, dx, dy) + ({ 0, 60, 120 })[(m.k0 + w.ileS) % 3 + 1] + los(-8, 8) local u, v = G.kier(a)
			Be.pas(x - u * 7.5, y - v * 7.5, a, 15, .8, dl, sila(w, 20, 25), w, function()
				G.dzwiek("rzluk", 1, .8 + w.ileS * .2) G.dzwiek("rzut", .5, 1.6) G.wstrzas(2)
				for i = -6, 6, 2 do sypnij(x + u * i, y + v * i, .3, 1, PYL, 5) end
			end)
			G.dzwiek("g_skrzypce", .5, 1 + w.ileS * .25)
		end
		if w.t > 2 * co + dl + .55 then w.ileS = nil dalej(w, ({ .35, .3, .25 })[fa]) end
	end

	-- ---------- 2. jodłuje: głos idzie do ścian i wraca ----------
	local function wolaj(w, dmg) Be.fala(w.x, w.y, 1, 40, VO, sila(w, dmg, dmg + 4), w) G.dzwiek("g_wycie", 1.1, 1.8) G.dzwiek("g_piskK", .6, .7) G.wstrzas(3) G.krag(w.x, w.y, 3, .3, cPAP) end
	local function odda(w, dmg, za) znacz(w, "p3echo", w.dx, w.dy, za + RA / VE + .1, { X0 = za, Y0 = VE, dmg = sila(w, dmg, dmg + 4) }) end
	function ZACZNIJ.p3jodl(w, fa) stan(w, "p3jodl") w.ileS = 0 G.dzwiek("g_wdech", 1, 1.2) local m = mozg(w) if not m.byl then m.byl = true napis("YODEL-AY-EE-HOO!", cZL, "...and here it comes back") end end
	function ATAK.p3jodl(w, dt, dx, dy, d, fa)
		local l = WOLA[fa] w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 160 * dt)
		if l[w.ileS + 1] and w.t > l[w.ileS + 1] then w.ileS += 1 wolaj(w, 24) odda(w, 22, RA / VO + .35 + Be.CZEK) end
		if w.t > l[#l] + .55 then w.ileS = nil stan(w, "p3slucha") end
	end
	-- przykłada łapę do ucha i słucha, jak wraca: chwila na cios
	function ATAK.p3slucha(w, dt, dx, dy, d, fa) w.kx, w.ky = 0, 0 if w.t > ({ 2.3, 2, 1.7 })[fa] then dalej(w, .3) end end

	-- ---------- 3. skrzynia ACME na gumce: z bliska wybucha przy kotku, z daleka gumka oddaje ją kojotowi ----------
	local DAL = 9.5
	function ZACZNIJ.p3proca(w, fa) stan(w, "p3proca") local m = mozg(w) m.ile = fa == 3 and 2 or 1 G.dzwiek("g_drzewo", .7, 1.4) if not m.byl2 then m.byl2 = true napis("ACMEOW DELIVERY!", cCZ, "the farther it flies, the harder it snaps back") end end
	function ATAK.p3proca(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 400 * dt)
		if w.t > ({ 1.15, 1.05, .95 })[fa] then
			local x, y = naArenie(w, 18, kot.x + G.zx(w, .35), kot.y + G.zy(w, .35)) local r = (x - w.x) ^ 2 + (y - w.y) ^ 2 > DAL * DAL and 1 or 0
			G.dzwiek("rzluk", 1.2, .6) G.dzwiek("rzut", 1, .7) G.dzwiek("g_p3lont", .9, 1)
			w.rot = G.kat(x - w.x, y - w.y)
			znacz(w, "p3acme", w.x, w.y, r == 1 and LOT + WIS + WRO or LOT + .75, { X0 = w.x, Y0 = w.y, X = x, Y = y, r = r })
			Be.strefa(x, y, 1.5, LOT, sila(w, 14, 18), w, function(X, Y) G.dzwiek("drewno", 1, .8) sypnij(X, Y, .8, 6, PYL, 5) end)
			local function bum(X, Y) G.dzwiek("wybuch", 1.2, .9) G.wstrzas(9) sypnij(X, Y, 2.4, 34, OGN, 10) G.krag(X, Y, 4, .35, cZL) end
			if r == 1 then Be.strefa(w.x, w.y, 3.4, LOT + WIS + WRO, sila(w, 26, 32), w, function(X, Y) bum(X, Y) w.osm = true end)
			else Be.strefa(x, y, 3.6, LOT + .75, sila(w, 28, 34), w, bum) end
			w.osm = nil m.dal = r stan(w, "p3puszcza")
		end
	end
	function ATAK.p3puszcza(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0
		if w.osm then w.osm = nil m.ile = 0 stan(w, "p3osmal") G.dzwiek("g_piskK", 1, .5) napis("RETURN TO SENDER!", cZL) return end
		if w.t > (m.dal == 1 and LOT + WIS + WRO + .3 or LOT + .95) then m.ile -= 1 if m.ile > 0 then stan(w, "p3proca") w.t = .35 else dalej(w, .4) end end
	end
	-- osmalony: stoi i mruga
	function ATAK.p3osmal(w, dt, dx, dy, d, fa)
		w.kx, w.ky = 0, 0
		if g:NextNumber() < dt * 7 then table.insert(poc, { typ = "p3dym2", x = w.x + los(-.8, .8), y = w.y + los(-.8, .8), z = 5, vx = 0, vy = 0, t = 0, dl = .5, dmg = 0, kto = w, stoi = true }) end
		if w.t > ({ 3.8, 3.5, 3.2 })[fa] then sypnij(w.x, w.y, 1.4, 20, { PAL.p3kopc, PAL.p3kop }, 7) G.dzwiek("szmata", 1, .8) dalej(w, .3) end
	end

	-- ---------- 4. tunele namalowane na skałach: wskakuje w dziurę i biega od tunelu do tunelu; ostatni to tylko farba ----------
	function ZACZNIJ.p3malu(w, fa) stan(w, "p3malu") mozg(w).bieg = ({ 2, 3, 4 })[fa] w.ileS = 0 G.dzwiek("szmata", .8, 1.5) end
	local VT = 26
	local function para(w)
		-- droga przez kotka, w poprzek areny
		local m = mozg(w) local a = (m.ka or los(0, 360)) + los(60, 120) local u, v = G.kier(a)
		-- ostatni bieg zawsze w górę ekranu: widać farbę i rozpłaszczonego kojota
		if m.bieg == 1 and u - v > 0 then a += 180 u, v = -u, -v end m.ka = a
		local b = math.clamp((kot.x + G.zx(w, .5) - w.dx) * -v + (kot.y + G.zy(w, .5) - w.dy) * u, -14, 14) local L = sqrt(18.6 ^ 2 - b * b)
		local x, y = w.dx - v * b - u * L, w.dy + u * b - v * L
		m.bieg -= 1 local ost = m.bieg == 0 local tb = ({ .95, .85, .75 })[w.fazaB or 1]
		m.d = { x = x, y = y, u = u, v = v, L = 2 * L, a = a, tb = tb, ost = ost }
		local dl = tb + 2 * L / VT + (ost and 3.2 or .35)
		znacz(w, "p3tun", x, y, tb + 2 * L / VT + .2, { vx = u, vy = v, X0 = 1, Y = 2 * L, r = 0 })
		znacz(w, "p3tun", x + u * 2 * L, y + v * 2 * L, dl, { vx = -u, vy = -v, r = ost and 2 or 0 })
		for i = 0, 5 do local q = 2 * L / 6 Be.pas(x, y, a, (i + 1) * q, 1.7, tb + (i + .5) * q / VT, sila(w, 27, 33), w, nil, { od = i * q }) end
		G.dzwiek("g_kamien", 1, .8) G.dzwiek("g_slina", .8, 1) sypnij(x, y, 1.6, 10, FAR, 6) sypnij(x + u * 2 * L, y + v * 2 * L, 1.6, 10, FAR, 6)
	end
	function ATAK.p3malu(w, dt, dx, dy, d, fa)
		w.kx, w.ky = 0, 0 obrot(w, 45, 400 * dt)
		if w.t > .55 and w.ileS == 0 then w.ileS = 1 znacz(w, "p3dziur", w.x, w.y, 1) G.dzwiek("g_pop", 1, .5) end
		if w.t > .75 then w.ileS = 0 G.dzwiek("g_p3smig", .8, 1.4) stan(w, "p3znika") para(w) w.pod = true end
	end
	function ATAK.p3znika(w, dt, dx, dy, d, fa)
		local q = mozg(w).d w.kx, w.ky = 0, 0
		if not q then w.pod = nil dalej(w, .3) return end
		if w.t > .15 then w.x, w.y = q.x, q.y end
		if w.t > q.tb - .3 and not w.bum then w.bum = true G.dzwiek("g_p3smig", 1.1, .8) G.dzwiek("g_wycie", .5, 2.2) end
		if w.t >= q.tb then w.pod = nil w.rot = q.a w.x, w.y = q.x, q.y stan(w, "p3tunel") end
	end
	function ATAK.p3tunel(w, dt, dx, dy, d, fa)
		local m = mozg(w) local q = m.d w.kx, w.ky = 0, 0 if not q then dalej(w, .3) return end
		local s = min(q.L, w.t * VT) w.x, w.y, w.rot = q.x + q.u * s, q.y + q.v * s, q.a
		if g:NextNumber() < dt * 40 then sypnij(w.x - q.u, w.y - q.v, .8, 2, PYL, 5) end
		if q.ost and s >= q.L - 1 then
			w.x, w.y = q.x + q.u * (q.L - .7), q.y + q.v * (q.L - .7) stan(w, "p3plask") G.dzwiek("wielkie", 1.2, .9) G.dzwiek("cialo", 1.2, .8) G.dzwiek("g_slina", .8, .7) G.wstrzas(9) sypnij(w.x, w.y, 1.6, 24, FAR, 8) napis("WET PAINT!", cPAP)
		elseif s >= q.L then stan(w, "p3znika") para(w) w.pod = true end
	end
	-- rozpłaszczony na skale, potem powoli się zsuwa
	function ATAK.p3plask(w, dt, dx, dy, d, fa) w.kx, w.ky = 0, 0 if w.t > ({ 3, 2.8, 2.6 })[fa] then mozg(w).d = nil G.dzwiek("g_pop", 1, .8) local x, y = naArenie(w, 16, w.x, w.y) w.x, w.y = x, y dalej(w, .3) end end

	-- ---------- 5. od 66%: kanon. Trzy gramofony powtarzają zawołanie w chwili, gdy głos do nich dojdzie ----------
	function ZACZNIJ.p3kanon(w, fa)
		stan(w, "p3kanon") w.ileS = 0 local m = mozg(w) m.gr = {}
		local a0 = los(0, 120) for i = 0, fa == 3 and 3 or 2 do local n = fa == 3 and 4 or 3 local x, y = naArenie(w, 15, w2(w.dx, w.dy, a0 + i * 360 / n, los(8, 11))) if (x - w.x) ^ 2 + (y - w.y) ^ 2 > 9 then table.insert(m.gr, { x = x, y = y, p = znacz(w, "p3gram", x, y, 7.4) }) end end
		G.dzwiek("g_zebatka", 1, 1.4) G.dzwiek("drewno", .8, 1)
	end
	function ATAK.p3kanon(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 160 * dt)
		local l = KANON
		if l[w.ileS + 1] and w.t > l[w.ileS + 1] then w.ileS += 1 wolaj(w, 22) for _, q in m.gr do table.insert(q, w.t + sqrt((q.x - w.x) ^ 2 + (q.y - w.y) ^ 2) / VO + .12 + Be.CZEK) end end
		for _, q in m.gr do if q[1] and w.t > q[1] then table.remove(q, 1) q.p.gra = q.p.t G.dzwiek("g_wycie", .6, 2.3) G.dzwiek("g_skrzypce", .5, 1.5) Be.fala(q.x, q.y, .8, fa == 3 and 9 or 8, 9, sila(w, 18, 22), w) sypnij(q.x, q.y, .8, 6, { ZL, PAP }, 6) end end
		if w.t > 7 then w.ileS = nil for _, q in m.gr do sypnij(q.x, q.y, 1, 12, { PAL.p3drew, ZL }, 7) end dalej(w, .6) end
	end

	-- ---------- 6. od 33%: solo. Arena zmienia się w wielkie banjo: siedem strun, a po nich jadą nuty ----------
	-- melodia: na których strunach (-3..3) i po jakiej przerwie; para nut jedzie po dwóch sąsiednich
	local SOLO = { { 0 }, { 2 }, { -2 }, { 1, 3 }, { -1 }, { -3, 0 }, { 2 }, { 1, -2 }, { -1, 3 }, { 0 }, { -3, 2 }, { 1 }, { -2, 0 }, { 3, -1 }, { 0, 1 }, { -3, -2, 2, 3 }, { -1, 0, 1 }, { -3, 3 } }
	function ZACZNIJ.p3solo(w, fa)
		local m = mozg(w) stan(w, "p3solo") w.ileS = 0
		m.x0, m.y0 = w.x, w.y m.sx, m.sy = w2(w.dx, w.dy, 225, 13.5) m.odb = g:NextNumber() < .5 and -1 or 1
		G.dzwiek("zryw", 1, .8) napis("BANJO SOLO!", cZL, "stay between the strings")
	end
	function ATAK.p3solo(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0
		if not m.x0 then dalej(w, .3) return end
		if w.t < .6 then local e = w.t / .6 w.x, w.y, w.z = m.x0 + (m.sx - m.x0) * e, m.y0 + (m.sy - m.y0) * e, sin(e * pi) * 3 w.rot = 45 return end
		if w.ileS == 0 then w.ileS = 1 w.z = 0 w.x, w.y = m.sx, m.sy local u, v = G.kier(45) znacz(w, "p3strs", w.dx, w.dy, 1.2 + #SOLO * .36 + 1.8, { vx = u, vy = v }) G.dzwiek("g_skrzypce", 1.2, .7) G.dzwiek("wielkie", .7, 1.2) G.wstrzas(4) end
		local n = w.ileS
		if SOLO[n] and w.t > 1.3 + n * .36 then
			w.ileS += 1 local u, v = G.kier(45)
			for _, i in SOLO[n] do local b = i * 3.4 * m.odb local pol = sqrt(19.5 ^ 2 - b * b)
				local x, y = w.dx - v * b - u * pol, w.dy + u * b - v * pol local V = 15
				-- nuta: X0, spad = skąd jedzie, Y, r = kierunek, Y0 = prędkość, X = faza kołysania
				table.insert(poc, { typ = "p3nuta" .. (#SOLO[n] > 1 and 1 or 0), x = x, y = y, z = .3, vx = 0, vy = 0, t = 0, dl = 2 * pol / V, dmg = 0, kto = w, stoi = true, X0 = x, spad = y, Y = u, r = v, Y0 = V, X = i })
				for k = 0, 4 do local q = 2 * pol / 5 Be.pas(x, y, 45, (k + 1) * q, .95, max(.25, (k + .5) * q / V), sila(w, 19, 24), w, nil, { od = k * q }) end
			end
			G.dzwiek("rzluk", .8, .7 + (n * 7 % 5) * .18) G.dzwiek("g_skrzypce", .4, .8 + (n * 3 % 6) * .16)
		end
		if n > #SOLO and w.t > 1.3 + n * .36 + 1.1 then w.ileS = nil stan(w, "p3uklon") G.dzwiek("wiwat", .7, 1) sypnij(w.x, w.y, 2, 18, { ZL, PAP, CZ }, 7) end
	end
	-- kłania się publiczności, której nie ma
	function ATAK.p3uklon(w, dt, dx, dy, d, fa) w.kx, w.ky = 0, 0 if w.t > 2.6 then dalej(w, .3) end end

	-- ---------- ryk między fazami ----------
	function ATAK.ryczy(w, dt, dx, dy, d, fa)
		if not w.bum and w.t > .35 then w.bum = true G.dzwiek("g_wycie", 1.3, 1.4) G.wstrzas(8) sypnij(w.x, w.y, 3, 26, PYL, 9) Be.ciag(w.x, w.y, 10, -11, .5, w) end
		if w.t > 1.5 then dalej(w, .1) end
	end
	local CZEKA = {} for _, k in Bo.STANY do CZEKA[k] = true end
	function RU.p3cal(w, dt, dx, dy, d, gon)
		w.t += dt
		local m = mozg(w)
		local fa = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if fa ~= (w.fazaB or 1) and not CZEKA[w.stan] then
			w.fazaB = fa w.ileS = nil m.nast = fa == 2 and "p3kanon" or "p3solo" m.ost = m.nast w.z = 0 stan(w, "ryczy") return
		end
		fa = w.fazaB or 1
		local f = ATAK[w.stan]
		if f then f(w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		m.czeka = (m.czeka or .5) - dt
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if d > 6 then if w.stan ~= "idzie" then w.stan = "idzie" end N.gonKota(w, dx, dy, 6, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if m.czeka <= 0 then ZACZNIJ[wybierz(w, fa)](w, fa) end
	end
end

-- ---------- który obrazek ----------
local ILE = { { "stoi", 5 }, { "idzie", 8 }, { "struna", 3 }, { "jodluje", 4 }, { "proca", 2 }, { "osmal", 4 }, { "pedzi", 4 }, { "maluje", 2 }, { "plask", 2 }, { "oglusz", 4 }, { "solo", 4 }, { "ryczy", 2 }, { "wisi", 3 } }
function Bo.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	local function s(an, f) return duszek(`p3calo{an}{r}{f}`, W.cal, r * 22.5, an, f) end
	if st == "scena" then
		if w.an == "flaga" then return duszek("p3flaga" .. w.fr, W.flaga, w.fr) elseif w.an == "nic" then return duszek("p3nic", W.POC.p3znak2) end
		return s(w.an or "stoi", w.fr or 0)
	elseif st == "idzie" then return s("idzie", floor(w.faza * .8) % 8)
	elseif st == "p3strun" then
		if w.ileS == 0 and t == 0 then return s("idzie", floor((w.faza or 0) * .5) % 8) end
		local co = ({ .5, .44, .4 })[w.fazaB or 1] local e = (t - .1) % co return s("struna", t > co * 3 + .3 and 2 or e < co * .45 and 0 or 1)
	elseif st == "p3jodl" or st == "p3kanon" then
		-- tylko z czasu: u gościa nie ma pól bossa
		for _, v in st == "p3kanon" and KANON or WOLA[w.fazaB or 1] or WOLA[1] do if t > v and t < v + .8 then return s("jodluje", 1 + floor(t * 9) % 2) end end
		return s("jodluje", 0)
	elseif st == "p3slucha" then return s("jodluje", 3)
	elseif st == "p3proca" then return s("proca", 0)
	elseif st == "p3puszcza" then return s("proca", 1)
	elseif st == "p3osmal" then return s("osmal", floor(t * 3) % 4)
	elseif st == "p3malu" then return t < .55 and s("maluje", floor(t * 11) % 2) or s("wisi", 1)
	elseif st == "p3znika" then return t < .1 and s("wisi", 1) or duszek("p3nic", W.POC.p3znak2)
	elseif st == "p3tunel" then return s("pedzi", floor(t * 18) % 4)
	elseif st == "p3plask" then return s("plask", t < 1.2 and 0 or 1)
	elseif st == "p3solo" then return t < .6 and s("ryczy", 0) or s("solo", floor(t * 8) % 4)
	elseif st == "p3uklon" then return s(t < 1 and "ryczy" or "oglusz", t < 1 and floor(t * 6) % 2 or floor(t * 4) % 4)
	elseif st == "oglusz" then return s("oglusz", floor(t * 5) % 4)
	elseif st == "ryczy" then return s("ryczy", floor(t * 10) % 2) end
	return s("stoi", floor(czas * 4) % 4)
end
function Bo.zadania(l, duszek)
	for r = 0, 15 do for _, q in ILE do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`p3calo{q[1]}{r}{f}`, W.cal, r * 22.5, q[1], f) end) end end end
	for r = 0, 7 do for f = 0, 4 do table.insert(l, function() duszek(`p3tunel{r}{f}`, W.tunel, r * 45, f) end) end end
	for f = 0, 3 do table.insert(l, function() duszek("p3acme" .. f, W.acme, f) end) end
end

-- ---------- wejście: na środku wyrasta skała z tunelem, słychać tupot, kojot wypada, hamuje, gra powitanie i jodłuje, aż echo odpowiada ----------
Bo.SCENKA = { dl = 5.4, im = 3.7, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y = "scena", 45, 0, w.dx, w.dy
	if N.raz("tunel") then table.insert(Be_.poc, { typ = "p3tun", x = w.dx - 7.4, y = w.dy + 7.4, z = 0, vx = .7071, vy = -.7071, t = 0, dl = 5, stoi = true, dmg = 0, kto = w, r = 2 }) G.dzwiek("g_kamien", 1, .8) G.wstrzas(4) N.pyl(w.dx - 7, w.dy + 7, 2, 24, FAR, 7) end
	if t < 1.5 then w.an, w.fr = "nic", 0 if t > .5 and N.raz("tup" .. floor(t / .16)) then G.dzwiek("g_kroki", .3 + t * .4, 1.5) end
	elseif t < 2 then local e = (t - 1.5) / .5 w.x, w.y = w.dx - 7 * (1 - e), w.dy + 7 * (1 - e) w.an, w.fr = "pedzi", floor(t * 18) % 4 if N.raz("smig") then G.dzwiek("g_p3smig", 1.2, .9) end N.pyl(w.x, w.y, .8, 1, PYL, 5)
	elseif t < 2.4 then w.an, w.fr = "struna", 0 if N.raz("ham") then G.dzwiek("zryw", 1, .7) G.wstrzas(3) N.pyl(w.x, w.y, 2, 24, PYL, 7) end
	elseif t < 3.6 then w.an, w.fr = "solo", floor(t * 9) % 4 if N.raz("gra" .. floor(t / .2)) then G.dzwiek("rzluk", .7, .8 + floor(t / .2) * 5 % 4 * .2) end
	else w.an, w.fr = "ryczy", floor(t * 10) % 2 if N.raz("ryk") then G.dzwiek("g_wycie", 1.3, 1.7) G.dzwiek("g_piskK", .7, .7) G.wstrzas(5) G.krag(w.x, w.y, 12, .8, cPAP) end if t > 4.5 and N.raz("ech") then G.dzwiek("g_wycie", .5, 1.9) G.krag(w.x, w.y, 9, .6, cZL) end end
end }
-- ---------- pokonany: cofa się nad własną namalowaną dziurę, wisi w powietrzu, patrzy w dół, podnosi tabliczkę HELP! i spada; na koniec biała flaga ----------
Bo.PADA = { dl = 5.4, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y = "scena", 45, 0, w.sx, w.sy
	if t > .5 and t < 5.3 and N.raz("dziu") then table.insert(Be_.poc, { typ = "p3dziur", x = w.sx, y = w.sy, z = 0, vx = 0, vy = 0, t = 0, dl = 9, stoi = true, dmg = 0, kto = nil }) G.dzwiek("g_pop", 1, .5) end
	if t < .7 then w.an, w.fr = "oglusz", floor(t * 8) % 4 if N.raz("a") then G.dzwiek("g_piskK", 1, .6) end
	elseif t < 1.4 then w.an, w.fr = "wisi", 0
	elseif t < 2 then w.an, w.fr = "wisi", 1 if N.raz("b") then G.dzwiek("g_wdech", 1, 1.3) end
	elseif t < 3 then w.an, w.fr = "wisi", 2 w.z = sin(t * 9) * .08 if N.raz("c") then G.dzwiek("g_p3zamek", 1, .8) end
	elseif t < 3.3 then w.an, w.fr = "wisi", 2 w.z = -((t - 3) / .3) ^ 2 * 7 if N.raz("d") then G.dzwiek("g_p3smig", 1, .6) G.dzwiek("g_wycie", .7, 2.2) end
	elseif t < 4.2 then w.an, w.fr = "nic", 0 if t > 3.9 and N.raz("e") then G.dzwiek("cialo", .7, .5) G.dzwiek("wielkie", .5, .6) G.wstrzas(5) N.pyl(w.x, w.y, 1, 16, PYL, 9) end
	else w.an, w.fr = "flaga", floor(t * 5) % 2 if N.raz("f") then G.dzwiek("g_smiechK", .6, .6) end end
end }
return Bo
