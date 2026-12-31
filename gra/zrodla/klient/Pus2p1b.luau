--!native
--!optimize 2
-- HAGGLEBEARD, baran, który sprzedaje dywany i nie zna słowa „nie”. Walka, wejście na arenę i śmierć; wygląd jest w Pus2p1c.luau.
-- Pomysł: rozwija dywan długim pasem, a potem zwija go razem ze wszystkim, co na nim stoi. Jeśli na dywanie leży sterta poduszek, też do niego przyjedzie i go zasypie.
-- Od początku: trzepaczka, dywan, wieża z poduszek, targ o cenę. Od 66% życia: szarpie wielkim dywanem areny i idą fałdy. Od 33%: loki z brody strzelają jak sprężyny.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Pus2p1c)
local Bo = { T = {}, RU = {}, POC = W.POC, W = W }
local sin, cos, abs, pi, max, min, floor, sqrt, rad, deg = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.rad, math.deg
local g = Random.new()
local FI, IN, ZL, PAP, CZ, TU = PAL.ppurpura, PAL.pindygo, PAL.zloto, PAL.papier, PAL.czer, PAL.pturkus
local PYL = { PAL.p2pias, PAL.ppiasekj, PAL.p2piasc }
local PIE = { PAP, PAL.krem, PAL.p2lotos } -- pierze z poduszek
local ZLO = { ZL, PAL.zlotoc, PAP }
Bo.T = {
	p2kupiec = { n = "HAGGLEBEARD", hp = 114000, bije = 2, exp = 290, zl = { 430, 580 }, r = 1.7, wys = 6.6, pas = 9.6, prog = 34, hoj = 6, od = 34, odr = 0, panc = 28, zyw = 20, boss = true, dud = true, kol = { FI, TU, ZL, PAP } },
}
Bo.STANY = { "p2trz", "p2zbiera", "p2dywan", "p2zasyp", "p2poduchy", "p2targ", "p2rozp", "p2brzeg", "p2fald", "p2loki" }
-- niewidoczne znaczniki; to, co widać, rysują podloga i cialo
for _, k in { "p2dyw", "p2wroz", "p2wpad", "p2cena", "p2lok" } do W.POC[k] = W.POC.p2znak end
local c = function(h) return R.u32(R.hx(h)) end
local cINK, cPAP, cCZ, cZL, cTU = c(PAL.tusz), c(PAP), c(CZ), c(ZL), c(TU)
local cWZ = {} for i, w in W.WZD do cWZ[i] = { c(w[1]), c(w[2]), c(w[3]) } end
local Be_, G_, kot_ = nil, nil, nil
local boss_, gran, zl, rzut, zap, wid = nil, 0, nil, nil, 0, nil
local function napis(t, k) require(script.Parent.Kampania).baner(t, nil, k) end
local function kot2() return G_.kot or kot_ end

-- ---------- dywan: rozwija się, leży, zwija się do kupca ----------
local RO, SZ = .34, 1.9 -- jak długo się rozwija, połowa szerokości
-- znacznik p2dyw: X = długość, Y = wzór, X0 = ile leży, Y0 = ile się zwija
local function brzeg(p) -- dokąd teraz sięga dywan i co robi
	local t = p.t
	if t < RO then return p.X * t / RO, 0 end
	t -= RO if t < p.X0 then return p.X, 1, t / p.X0 end
	local e = min(1, (t - p.X0) / p.Y0) return p.X * (1 - e ^ 1.35), 2, e
end
-- cena: od której chwili na tablicach są inne liczby; X = serca, Y = ile razy zamienia
local function cena(p) if p.Y > 0 and p.t > p.dl * .4 then return 4 - p.X end return p.X end
local PLACI = { { 1, "WHAT A DEAL!", PAL.zdroj }, { 2.1, "FAIR PRICE.", ZL }, { 3.3, "RIP-OFF!", PAL.czerj }, { 4, "NO DEAL!", PAL.czerj } }

local function pusc() if zl or rzut then kot2().zz = 0 end zl, rzut = nil, nil end
function Bo.krok(dt)
	boss_ = nil
	if not Be_ then return end
	for _, w in G_.wrogowie do if w.typ == "p2kupiec" and w.hp > 0 then boss_ = w end end
	local ja, w = kot2(), boss_
	if not w then pusc() for _, p in Be_.poc do if p.typ == "p2stos" then p.t = p.dl end end return end
	local ceny, ile, moja, bije = false, 0, nil, 0
	for _, p in Be_.poc do
		if p.typ == "p2dyw" then
			local f, co = brzeg(p)
			if co == 2 then
				-- sterty jadą razem z rolką
				for _, q in Be_.poc do if q.typ == "p2stos" then
					local a, b = q.x - p.x, q.y - p.y local s, k = a * p.vx + b * p.vy, abs(a * p.vy - b * p.vx)
					if q.wiezie == p or k < 2.3 and s > max(1, f - .4) and s < f + 1.6 then
						q.wiezie = p local e = max(2, f + .6) q.x, q.y = p.x + p.vx * e, p.y + p.vy * e
						if f < 2.4 then q.t = q.dl if p.kto then p.kto.zasyp = true end end
					end
				end end
				-- i kotek też
				local a, b = ja.x - p.x, ja.y - p.y local s, k = a * p.vx + b * p.vy, abs(a * p.vy - b * p.vx)
				if not zl and not rzut and not ja.scena and ja.hp > 0 and k < SZ and abs(s - f) < .9 and f > 2.6 and ja.anim ~= "zryw" and ja.zz < .4 then zl = p G_.dzwiek("szmata", 1, 1.4) napis("ROLLED UP!", cPAP) end
			end
			if zl == p then
				if f < 2.4 or ja.hp <= 0 then
					-- wyrzuca kotka za siebie jak pustą rolkę
					local bok = (ja.x * 7 // 1) % 2 == 0 and 50 or -50 local u, v = G_.kier(deg(math.atan2(p.vx, -p.vy)) + bok) zl = nil
					local X, Y = G_.wolne(p.x + u * 8.5, p.y + v * 8.5) rzut = { t = 0, x = ja.x, y = ja.y, X = X, Y = Y, u = u, v = v, dmg = p.dmg, kto = p.kto } G_.dzwiek("rzut", 1, .7) G_.wstrzas(4)
				else ja.x, ja.y, ja.kx, ja.ky, ja.zz = p.x + p.vx * f, p.y + p.vy * f, 0, 0, .9 + abs(sin(p.t * 16)) * .4 end
			end
		elseif p.typ == "p2cena" then
			ceny = true if not p.byl then p.byl = true if p.X == 1 then require(script.Parent.Kampania).baner("PICK ONE!", p.Y > 0 and "prices may change" or "every carpet has a price", cZL) end end
			if p.Y > 0 and p.t > p.dl * .4 and not p.zam then p.zam = true if p.X == 1 then G_.dzwiek("kasa", .9, .8) napis("PRICES CHANGED!", cCZ) end end
			bije = max(bije, p.dmg)
			if p.t > p.dl - .1 then ile += 1 if (ja.x - p.x) ^ 2 + (ja.y - p.y) ^ 2 < 8.4 then moja = cena(p) end end
		elseif p.typ:sub(1, 5) == "p2pod" and p.X0 then
			local e = min(1, p.t / p.dl) p.x, p.y, p.z = p.X0 + (p.X - p.X0) * e, p.Y0 + (p.Y - p.Y0) * e, 3 + ((p.spad or 0) - 3) * e + sin(e * pi) * 3.2
		end
	end
	-- czas minął: kto gdzie stoi, tyle płaci
	zap = max(0, zap - dt)
	if ile > 0 and zap <= 0 and not ja.scena and ja.hp > 0 then
		zap = 1 local q = PLACI[moja or 4]
		napis(q[2], c(q[3])) G_.dzwiek("kasa", 1, moja == 1 and 1.4 or .7) if moja ~= 1 then G_.dzwiek("cialo", .8, .8) end
		G_.boli(bije * q[1], 0, 0, moja and 0 or 5, w) if moja == 1 then w.tani = true end
	end
	if rzut then
		local q = rzut q.t += dt local e = min(1, q.t / .5)
		ja.x, ja.y, ja.kx, ja.ky, ja.zz = q.x + (q.X - q.x) * e, q.y + (q.Y - q.y) * e, 0, 0, .9 * (1 - e) + sin(e * pi) * 3
		if e >= 1 then ja.zz = 0 rzut = nil G_.boli(q.dmg, q.u, q.v, 6, q.kto) G_.dzwiek("cialo", 1, .8) G_.wstrzas(5) for _ = 1, 10 do G_.kostka(ja.x, ja.y, .2, PYL[g:NextInteger(1, 3)], 5) end end
	end
end

-- wzór dywanu liczony po kawałku: s = wzdłuż, a = odległość od środka
local function farba(k, s, a, dl, alarm, czas)
	if a > SZ - .09 or s < .07 or s > dl - .07 then return cINK end
	if alarm and (s + a * .8 + czas * 7) % 2.4 < .5 and a < 1.3 then return cPAP end -- strzałki do kupca: zaraz szarpnie
	if a > SZ - .42 or s < .4 or s > dl - .4 then return alarm and czas * 8 % 1 < .5 and cCZ or k[1] end
	if a > SZ - .56 then return k[3] end
	local q = s % 3.2 - 1.6 local d = abs(q) / 1.35 + a / 1.2
	if d < .28 then return k[3] elseif d < .56 then return k[1] elseif d < .7 then return k[3] elseif abs(q) > 1.42 then return k[3] end
	return k[2]
end
local function dywan(O, X, Y, ux, uy, dl, k, alarm, czas)
	-- kierunek na ekranie: X w prawo, Y w dół
	local ku, kv = (ux + uy) * .7071, (ux - uy) * .7071
	X -= O.cx Y -= O.cy
	local y0, y1 = max(0, floor(Y + (min(0, kv * dl) - SZ) * 12.73)), min(O.FH - 1, floor(Y + (max(0, kv * dl) + SZ) * 12.73))
	for y = y0 // 2 * 2, y1, 2 do
		local v = (y + 1 - Y) / 12.73
		local a, b = -1e9, 1e9
		if abs(kv) > .001 then local p, q = (v * ku - SZ) / kv, (v * ku + SZ) / kv a, b = max(a, min(p, q)), min(b, max(p, q)) elseif abs(v * ku) > SZ then a, b = 1, 0 end
		if abs(ku) > .001 then local p, q = -v * kv / ku, (dl - v * kv) / ku a, b = max(a, min(p, q)), min(b, max(p, q)) elseif v * kv < 0 or v * kv > dl then a, b = 1, 0 end
		local x0, x1 = max(0, floor(X + a * 21.21)), min(O.FW - 1, floor(X + b * 21.21))
		local od, kol = x0, nil
		for x = x0, x1, 3 do
			local u = (x + 1.5 - X) / 21.21
			local q = farba(k, min(dl, max(0, u * ku + v * kv)), min(SZ, abs(u * kv - v * ku)), dl, alarm, czas)
			if q ~= kol then if kol then O.pkt(od, y, x - od, 2, kol) end od, kol = x, q end
		end
		if kol and x1 >= od then O.pkt(od, y, x1 - od + 1, 2, kol) end
	end
end
Bo.dywan = dywan
function Bo.podloga(ekran, O)
	if not Be_ then return end
	for _, p in Be_.poc do
		if p.typ == "p2dyw" then
			local f, co, e = brzeg(p)
			if f > .6 then local X, Y = ekran(p.x, p.y) dywan(O, X, Y, p.vx, p.vy, f, cWZ[p.Y], co == 1 and e > .3, p.t) end
		elseif p.typ == "p2cena" then
			-- ile zostało czasu: obręcz dookoła oferty
			local X, Y = ekran(p.x, p.y) local k = cena(p) O.luk(X, Y, 180, 178 * max(.02, 1 - p.t / p.dl), 3.1, 3.5, 1, k == 1 and cTU or k == 2 and cZL or cCZ)
		elseif p.typ == "p2wroz" then local X, Y = ekran(p.x, p.y) O.krag(X, Y, 1.3, min(1, p.t / p.dl), cPAP) end
	end
end
function Bo.cialo(dodaj, duszek, czas)
	if not Be_ then return end
	local ja = kot2()
	for _, p in Be_.poc do
		if p.typ == "p2dyw" then
			local f, co, e = brzeg(p)
			if co ~= 1 and f > .3 then
				local r = floor(deg(math.atan2(p.vx, -p.vy)) / 22.5 + .5) % 16 local gr = co == 0 and 2 - floor(p.t / RO * 2.9) or min(2, floor(e * 3.2)) local o = (p.Y - 1) * 4 + floor(czas * 18) % 4
				dodaj(duszek(`p2koniec{r}{gr}{o}`, W.koniec, r * 22.5, gr, o), { x = p.x + p.vx * f, y = p.y + p.vy * f }, .05)
			end
		elseif p.typ == "p2wroz" then
			local n = min(5, floor(p.t / .13)) if n > 0 then dodaj(duszek("p2wiezaS" .. n, W.wieza, 45, n, 0), p, .05) end
		elseif p.typ == "p2wpad" then
			-- chwieje się, chwieje… i leci
			local r = floor(deg(math.atan2(p.vx, -p.vy)) / 22.5 + .5) % 16 local e = p.t / p.dl
			local b = e < .58 and floor(sin(p.t * 17) * 1.6 + .5) or min(6, 1 + floor(((e - .58) / .42) ^ 1.7 * 6))
			dodaj(duszek(`p2wieza{r}{b}`, W.wieza, r * 22.5, 5, b * 3.4), p, .05)
		elseif p.typ == "p2cena" then
			local k, f = cena(p), floor(czas * 3) % 2 dodaj(duszek(`p2oferta{k}{f}`, W.oferta, k, f), p, .02)
		elseif p.typ == "p2lok" then
			-- sprężyna: wyskakuje, wbija się, wraca
			local t = p.t local e = t < .1 and t / .1 or t < .42 and 1 or max(0, 1 - (t - .42) / .28) local l = p.X * e
			for i = 0, floor(l / .95) do local s = i * .95 + .8 if s < l then local f = (i + floor(czas * 14)) % 8 dodaj(duszek("p2lokO" .. f, W.lok, f), { x = p.x + p.vx * s, y = p.y + p.vy * s }, .5 + sin(s / max(1, l) * pi) * .5 + (t > .1 and t < .42 and sin(t * 60 + i) * .12 or 0)) end end
			dodaj(duszek("p2lokK", W.lokK), { x = p.x + p.vx * max(.8, l), y = p.y + p.vy * max(.8, l) }, .4)
		end
	end
	local w = boss_
	if not w then return end
	-- fałdy na wielkim dywanie: długie łuki o ogromnym promieniu
	for _, f in Be_.fale do if f.r > 30 and f.rot then
		local n = floor(20 / 2.3) for i = -n, n do
			local x, y = G_.kier(f.rot + deg(i * 2.3 / f.r)) x, y = f.x + x * f.r, f.y + y * f.r
			if (x - w.dx) ^ 2 + (y - w.dy) ^ 2 < 400 and (x - ja.x) ^ 2 + (y - ja.y) ^ 2 < 500 then local r, k = floor(f.rot / 22.5 + .5) % 16, floor(czas * 9 + i) % 2 dodaj(duszek(`p2fal{r}{k}`, W.falda, r * 22.5, k), { x = x, y = y }, .02) end
		end
	end end
end
function Bo.czysc() pusc() boss_, zap = nil, 0 end

-- ---------- walka ----------
local RU = Bo.RU
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	Be_, G_, kot_ = Be, G, kot
	local obrot, nowyStan, sila, los, sypnij = N.obrot, N.nowyStan, N.sila, N.los, N.sypnij
	local function mozg(w) local m = w.wol if type(m) ~= "table" then m = { nr = 0 } w.wol = m end if not m.stT then m.stT, m.nr = 0, m.nr or 0 end return m end
	local function w2(x, y, a, r) local u, v = G.kier(a) return x + u * r, y + v * r end
	local function naArenie(w, r, x, y) local a, b = x - w.dx, y - w.dy local d = sqrt(a * a + b * b) if d > r then x, y = w.dx + a * r / d, w.dy + b * r / d end return G.wolne(x, y) end
	local function stan(w, s) w.bum = nil nowyStan(w, s) end
	local function dalej(w, zw) mozg(w).czeka = zw stan(w, "stoi") end
	local function znacz(w, typ, x, y, dl, q) local p = { typ = typ, x = x, y = y, z = 0, vx = 0, vy = 0, t = 0, dl = dl, stoi = true, dmg = 0, kto = w } for k, v in q or {} do p[k] = v end table.insert(poc, p) return p end
	local function stos(w, x, y) znacz(w, "p2stos", x, y, 70) sypnij(x, y, 1, 12, PIE, 6) G.dzwiek("szmata", .8, .8) end
	-- zawsze leżą gdzieś ze dwie sterty: to na nie trzeba go złapać
	local function sterty(w, dt)
		local m = mozg(w) local n = 0
		for _, p in poc do if p.typ == "p2stos" then n += 1 end end
		m.stT -= dt
		if n < 2 and m.stT <= 0 then
			m.stT = m.stB and 9 or .1 if n == 1 then m.stB = true end
			for _ = 1, 8 do local x, y = w2(w.dx, w.dy, los(0, 360), los(6.5, 11)) local ok = (x - w.x) ^ 2 + (y - w.y) ^ 2 > 20 and (x - kot.x) ^ 2 + (y - kot.y) ^ 2 > 9 for _, p in poc do if p.typ == "p2stos" and (p.x - x) ^ 2 + (p.y - y) ^ 2 < 80 then ok = false end end if ok then stos(w, x, y) break end end
		end
	end

	local ATAK, ZACZNIJ = {}, {}
	-- ---------- wybór ----------
	local function wybierz(w, fa)
		local m = mozg(w)
		if m.nast then local n = m.nast m.nast = nil return n end
		m.nr += 1
		if m.nr % 2 == 1 then return "p2trz" end
		if m.nr == 2 then m.ost = "p2dywan" return "p2dywan" end
		local l = {}
		local function daj(n, q) if m.ost ~= n and m.ost2 ~= n then for _ = 1, q do table.insert(l, n) end end end
		daj("p2dywan", 6) daj("p2poduchy", 3) daj("p2targ", 3)
		if fa > 1 then daj("p2brzeg", 4) end
		if fa > 2 then daj("p2loki", 5) end
		local n = l[g:NextInteger(1, #l)]
		m.ost2, m.ost = m.ost, n
		return n
	end

	-- ---------- 1. zwykły atak: trzepaczka do dywanów, jeden duży zamach i jeden mały ----------
	-- w drugiej fazie kolejność bywa odwrotna, w trzeciej dochodzi trzeci zamach
	function ZACZNIJ.p2trz(w, fa) local m = mozg(w) m.cio = fa == 1 and { 1, 2 } or fa == 2 and (g:NextNumber() < .5 and { 2, 1 } or { 1, 2 }) or ({ { 1, 2, 1 }, { 2, 2, 1 }, { 2, 1, 2 } })[g:NextInteger(1, 3)] m.ic, m.idz = 1, 1.6 stan(w, "p2trz") w.ileS = nil end
	function ATAK.p2trz(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if not w.bum then
			obrot(w, G.cel(w, dx, dy), 460 * dt)
			if m.ic == 1 and m.idz > 0 and d > 4.4 then m.idz -= dt w.t = 0 G.rusz(w, dx / d * 9.4 * dt, dy / d * 9.4 * dt) w.faza = (w.faza or 0) + dt * 18 return end
			w.bum = true w.rot = G.cel(w, dx, dy) w.t = 0
			local duzy = m.cio[m.ic] == 1 w.ileS = duzy and 1 or 2
			m.kd = duzy and ({ .68, .62, .56 })[fa] or ({ .46, .42, .38 })[fa]
			Be.stozek(w.x, w.y, w.rot, duzy and 64 or 26, duzy and 7.2 or 5.4, m.kd, duzy and sila(w, 26, 31) or sila(w, 17, 21), w, function()
				G.dzwiek("szmata", 1.2, duzy and .7 or 1.2) G.dzwiek("uderzenie", 1, duzy and .8 or 1.3) G.wstrzas(duzy and 5 or 2)
				for i = -2, 2 do local X, Y = w2(w.x, w.y, w.rot + i * (duzy and 26 or 10), duzy and 5.2 or 4) sypnij(X, Y, .7, duzy and 4 or 2, PYL, 6) end
			end)
			G.dzwiek("rzut", .6, duzy and .7 or 1.3)
			return
		end
		if w.t > m.kd + (m.cio[m.ic] == 1 and .34 or .24) then
			m.ic += 1
			if m.cio[m.ic] then w.bum = nil w.t = 0 else stan(w, "p2zbiera") end
		end
	end
	function ATAK.p2zbiera(w, dt, dx, dy, d, fa) if w.t > ({ 1.1, .95, .8 })[fa] then dalej(w, .3) end end

	-- ---------- 2. dywan: rozwija, tupie, szarpie i zwija ze wszystkim, co na nim stoi ----------
	function ZACZNIJ.p2dywan(w, fa) w.zasyp = nil stan(w, "p2dywan") w.ileS = 0 end
	function ATAK.p2dywan(w, dt, dx, dy, d, fa)
		local m = mozg(w) local le, zw, zam = ({ 1.25, 1.1, 1 })[fa], ({ 1.05, .95, .85 })[fa], .85
		w.kx, w.ky = 0, 0
		if w.t < .42 then obrot(w, G.cel(w, dx, dy), 420 * dt) return end
		if w.ileS == 0 then
			w.ileS = 1 w.rot = floor(G.cel(w, dx, dy) / 22.5 + .5) * 22.5 m.dyw = {}
			for _, a in ({ { 0 }, { -22.5, 22.5 }, { 0, -45, 45 } })[fa] do
				local r = w.rot + a -- nie za brzeg areny
				local u, v = G.kier(r) local L = 6 while L < 16 and (w.x + u * (L + 1) - w.dx) ^ 2 + (w.y + v * (L + 1) - w.dy) ^ 2 < 380 do L += 1 end
				table.insert(m.dyw, { r = r, u = u, v = v, L = L }) Be.pas(w.x, w.y, r, L, SZ, zam - .42, sila(w, 18, 22), w, nil, { od = 1.4 })
			end
			G.dzwiek("g_wdech", .9, .8)
		end
		if w.ileS == 1 and w.t > zam then
			w.ileS = 2 G.dzwiek("rzut", 1.1, .6) G.dzwiek("szmata", 1.2, .6) G.wstrzas(5) m.kon = 0
			for i, q in m.dyw do local le_ = le + (i - 1) * .4 m.kon = max(m.kon, zam + RO + le_ + zw) znacz(w, "p2dyw", w.x + q.u * 1.2, w.y + q.v * 1.2, RO + le_ + zw, { vx = q.u, vy = q.v, X = q.L - 1.2, Y = (m.wz or 0) % 4 + 1, X0 = le_, Y0 = zw, dmg = sila(w, 32, 38) }) m.wz = (m.wz or 0) + 1 end
		end
		if w.ileS == 2 and w.t > zam + RO then
			w.ileS = 3 -- szarpnięcie, po którym rolka rusza z powrotem
			for i, q in m.dyw do Be.pas(w.x, w.y, q.r, q.L, SZ, le + (i - 1) * .4, sila(w, 9, 12), w, function() G.dzwiek("g_lopot", 1.1, .8) G.wstrzas(3) end, { od = 1.4 }) end
		end
		if w.ileS == 3 then
			if floor(w.t * 9) % 2 == 0 and w.t > zam + RO + le then sypnij(w.x, w.y, 1, 1, PYL, 4) end
			if w.zasyp then
				w.zasyp = nil stan(w, "p2zasyp") w.ileS = nil sypnij(w.x, w.y, 2, 34, PIE, 9) G.dzwiek("cialo", 1.2, .7) G.dzwiek("g_brzuch", 1, 1.2) G.dzwiek("wielkie", .8, 1) G.wstrzas(8) napis("BURIED IN STOCK!", cZL)
			elseif w.t > m.kon + .15 then w.ileS = nil dalej(w, .7) end
		end
	end
	function ATAK.p2zasyp(w, dt, dx, dy, d, fa)
		w.kx, w.ky = 0, 0
		if g:NextNumber() < dt * 5 then sypnij(w.x, w.y, 1.6, 1, PIE, 5) end
		if w.t > ({ 4, 3.6, 3.3 })[fa] then G.dzwiek("g_pop", 1, .7) sypnij(w.x, w.y, 2, 24, PIE, 9) dalej(w, .4) end
	end

	-- ---------- 3. wieża z poduszek: rośnie obok kotka, chwieje się i przewraca; na jej miejscu zostaje sterta ----------
	function ZACZNIJ.p2poduchy(w, fa) mozg(w).wie = {} stan(w, "p2poduchy") w.ileS = 0 end
	function ATAK.p2poduchy(w, dt, dx, dy, d, fa)
		local m = mozg(w) local n, co = fa + 1, ({ 1.05, .85, .7 })[fa]
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if w.ileS < n and w.t > .3 + w.ileS * co then
			w.ileS += 1
			local x, y = naArenie(w, 16.5, w2(kot.x, kot.y, los(0, 360), 5)) table.insert(m.wie, { x = x, y = y, t = 0, n = 0 })
			znacz(w, "p2wroz", x, y, .95) G.dzwiek("rzut", .8, 1.2)
		end
		local trwa = w.ileS < n
		for _, q in m.wie do if q.t then
			q.t += dt trwa = true
			if q.n < 5 and q.t > q.n * .13 then znacz(w, "p2pod" .. (q.n % 4), w.x, w.y, .3, { X0 = w.x, Y0 = w.y, X = q.x, Y = q.y, spad = .4 + q.n * .5 }) q.n += 1 end
			if q.t > .95 and not q.pada then
				q.pada = true local a, b = kot.x + G.zx(w, .4) - q.x, kot.y + G.zy(w, .4) - q.y local r = floor(G.kat(a, b) / 22.5 + .5) * 22.5 local u, v = G.kier(r)
				local dl = ({ .95, .88, .8 })[fa] znacz(w, "p2wpad", q.x, q.y, dl, { vx = u, vy = v }) G.dzwiek("g_lopot", .5, 1.4)
				Be.pas(q.x, q.y, r, 8.6, 1.35, dl, sila(w, 24, 29), w, function() q.t = nil for i = 1, 4 do sypnij(q.x + u * i * 2, q.y + v * i * 2, .9, 6, PIE, 6) end G.dzwiek("cialo", 1, .7) G.dzwiek("szmata", 1, .9) G.wstrzas(4) local ile = 0 for _, p in poc do if p.typ == "p2stos" then ile += 1 end end if ile < 4 then stos(w, q.x, q.y) end end)
			end
		end end
		if not trwa and w.t > .3 + n * co then w.ileS = nil dalej(w, .8) end
		if w.t > 9 then w.ileS = nil dalej(w, .3) end
	end

	-- ---------- 4. targ: trzy dywaniki, trzy ceny. Kto stoi na tańszym, mniej płaci; kto nie wybierze, płaci najwięcej ----------
	function ZACZNIJ.p2targ(w, fa) stan(w, "p2targ") w.ileS = 0 w.tani = nil end
	function ATAK.p2targ(w, dt, dx, dy, d, fa)
		local dl = ({ 3.3, 3.5, 3.2 })[fa]
		w.kx, w.ky = 0, 0 obrot(w, 45, 400 * dt)
		if w.t < .55 then local a, b = w.dx - w.x, w.dy - w.y local r = sqrt(a * a + b * b) if r > .3 then local v = min(1, dt * 8) w.x += a * v w.y += b * v end end
		if w.ileS == 0 and w.t > .55 then
			w.ileS = 1 G.dzwiek("g_p2monety", 1.1, 1) G.dzwiek("g_smiechK", .8, .7)
			-- najtańsza leży najdalej od kotka
			local a0, l = 45 + los(-18, 18), {} for i = 0, 2 do local x, y = w2(w.dx, w.dy, a0 + i * 120, 7) x, y = G.wolne(x, y) table.insert(l, { x, y, (x - kot.x) ^ 2 + (y - kot.y) ^ 2 }) end
			table.sort(l, function(a, b) return a[3] > b[3] end)
			for k, q in l do znacz(w, "p2cena", q[1], q[2], dl, { X = fa > 1 and 4 - k or k, Y = fa > 1 and 1 or 0, dmg = sila(w, 10, 12) }) sypnij(q[1], q[2], 1.2, 8, ZLO, 5) end
		end
		if w.tani then w.tani = nil w.ileS = nil stan(w, "p2rozp") G.dzwiek("g_piskK", 1.1, .6) return end
		if w.t > .55 + dl + .7 then w.ileS = nil dalej(w, .5) end
	end
	-- sprzedał za grosze: rozpacza i nie widzi świata
	function ATAK.p2rozp(w, dt, dx, dy, d, fa) w.kx, w.ky = 0, 0 if w.t > ({ 2.9, 2.6, 2.4 })[fa] then dalej(w, .3) end end

	-- ---------- 5. od 66%: skacze na brzeg i szarpie wielkim dywanem areny; fałdy trzeba przeturlać ----------
	function ZACZNIJ.p2brzeg(w, fa)
		local m = mozg(w) local a = G.kat(w.dx - kot.x, w.dy - kot.y) + los(-25, 25)
		m.x0, m.y0 = w.x, w.y m.cx, m.cy = naArenie(w, 14.5, w2(w.dx, w.dy, a, 14.5)) w.rot = G.kat(m.cx - w.x, m.cy - w.y) stan(w, "p2brzeg") G.dzwiek("zryw", 1, .7)
	end
	function ATAK.p2brzeg(w, dt, dx, dy, d, fa)
		local m = mozg(w) if not m.x0 then dalej(w, .3) return end
		local e = min(1, w.t / .62) w.kx, w.ky = 0, 0 w.x, w.y, w.z = m.x0 + (m.cx - m.x0) * e, m.y0 + (m.cy - m.y0) * e, 4 * 3 * e * (1 - e)
		if e >= 1 then w.z = 0 sypnij(w.x, w.y, 2, 16, PYL, 7) G.dzwiek("cialo", 1, .7) G.wstrzas(5) w.rot = floor(G.kat(w.dx - w.x, w.dy - w.y) / 22.5 + .5) * 22.5 stan(w, "p2fald") w.ileS = 0 end
	end
	function ATAK.p2fald(w, dt, dx, dy, d, fa)
		local n = fa > 2 and 5 or 4 w.kx, w.ky = 0, 0
		-- w trzeciej fazie co druga fałda goni poprzednią
		local kiedy = fa > 2 and ({ .6, 1.05, 2.25, 2.7, 3.9 })[w.ileS + 1] or .6 + w.ileS * 1.15
		if w.ileS < n and w.t > kiedy then
			w.ileS += 1 local u, v = G.kier(w.rot)
			Be.fala(w.x - u * 60, w.y - v * 60, 61.2, 96, 10.5, sila(w, 20, 24), w, { rot = w.rot % 360, luk = 22, kolor = c(FI) })
			G.dzwiek("g_lopot", 1.3, .6) G.dzwiek("wielkie", .6, 1.2) G.wstrzas(5)
			for i = -4, 4 do sypnij(w.x + u * 1.5 - v * i * 2, w.y + v * 1.5 + u * i * 2, .8, 2, PYL, 6) end
		end
		if w.ileS >= n and w.t > kiedy + (fa > 2 and -.2 or .1) then w.ileS = nil dalej(w, 1) end
	end

	-- ---------- 6. od 33%: broda strzela lokami jak sprężynami, wachlarz za wachlarzem ----------
	function ZACZNIJ.p2loki(w, fa) mozg(w).lk = 0 stan(w, "p2loki") w.ileS = 0 end
	function ATAK.p2loki(w, dt, dx, dy, d, fa)
		local m = mozg(w) local co, dl = 1.08, .72 w.kx, w.ky = 0, 0
		local e = w.t - m.lk * co
		if m.lk < 5 and e < .16 then obrot(w, G.cel(w, dx, dy), 700 * dt) end
		if m.lk < 5 and e > .16 and w.ileS == m.lk then
			w.ileS += 1 w.rot = G.cel(w, dx, dy) local x, y, r = w.x, w.y, w.rot
			for i = -3, 3 do
				local a = r + i * 27 + (m.lk % 2 == 1 and 13.5 or 0) local u, v = G.kier(a)
				Be.pas(x, y, a, 13.5, .82, dl, sila(w, 22, 27), w, i == 0 and function() G.dzwiek("g_pop", 1.2, 1.3) G.dzwiek("rzluk", 1, .6) G.wstrzas(4) end or nil, { od = 1.5 })
				m.lo = m.lo or {} table.insert(m.lo, { t = dl, x = x + u, y = y + v, u = u, v = v })
			end
		end
		for i = #(m.lo or {}), 1, -1 do local q = m.lo[i] q.t -= dt if q.t <= .06 then znacz(w, "p2lok", q.x, q.y, .7, { vx = q.u, vy = q.v, X = 12.4 }) table.remove(m.lo, i) end end
		if m.lk < 5 and e > co then m.lk += 1 end
		if m.lk >= 5 and w.t > 5 * co + 1.1 then w.ileS = nil dalej(w, .8) end
	end

	-- ---------- ryk między fazami ----------
	function ATAK.ryczy(w, dt, dx, dy, d, fa)
		if not w.bum and w.t > .35 then w.bum = true G.dzwiek("g_owca", 1.4, .6) G.wstrzas(8) sypnij(w.x, w.y, 3, 26, ZLO, 9) Be.ciag(w.x, w.y, 10, -11, .5, w) end
		if w.t > 1.5 then dalej(w, .1) end
	end
	local CZEKA = { p2trz = true, p2dywan = true, p2zasyp = true, p2poduchy = true, p2targ = true, p2rozp = true, p2brzeg = true, p2fald = true, p2loki = true }
	function RU.p2kupiec(w, dt, dx, dy, d, gon)
		w.t += dt
		local m = mozg(w)
		if gon then sterty(w, dt) end
		local fa = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if fa ~= (w.fazaB or 1) and not CZEKA[w.stan] then
			w.fazaB = fa w.ileS = nil m.nast = fa == 2 and "p2brzeg" or "p2loki" m.ost = m.nast w.z = 0 stan(w, "ryczy") return
		end
		fa = w.fazaB or 1
		local f = ATAK[w.stan]
		if f then f(w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		m.czeka = (m.czeka or .5) - dt
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if d > 5 then if w.stan ~= "idzie" then w.stan = "idzie" end N.gonKota(w, dx, dy, 5.6, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if m.czeka <= 0 then ZACZNIJ[wybierz(w, fa)](w, fa) end
	end
end

-- ---------- który obrazek ----------
local ILE = { { "stoi", 5 }, { "idzie", 8 }, { "zamach", 6 }, { "dywan", 4 }, { "rzuca", 2 }, { "targ", 4 }, { "rozpacz", 2 }, { "falda", 3 }, { "loki", 4 }, { "oglusz", 4 }, { "ryczy", 2 }, { "wita", 2 } }
function Bo.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	local function s(an, f) return duszek(`p2kup{an}{r}{f}`, W.kup, r * 22.5, an, f) end
	if st == "scena" then
		if w.an == "zawiniety" then return duszek(`p2zaw{r}{w.fr}`, W.zawiniety, r * 22.5, w.fr) end
		return s(w.an or "stoi", w.fr or 0)
	elseif st == "idzie" then return s("idzie", floor(w.faza * .8) % 8)
	elseif st == "p2trz" then
		if not w.bum then return t == 0 and s("idzie", floor((w.faza or 0) * .5) % 8) or s("stoi", 0) end
		if w.ileS == 2 then return s("zamach", t < .38 and 4 or 5) end
		return s("zamach", t < .54 and floor(t * 14) % 2 or t < .66 and 2 or 3)
	elseif st == "p2zbiera" then return s("stoi", t < .8 and 4 or floor(czas * 4) % 4)
	elseif st == "p2dywan" then
		return s("dywan", t < .82 and 0 or t < 1.22 and 1 or 2 + floor(t * 7) % 2)
	elseif st == "p2zasyp" then return duszek(`p2zas{r}{floor(t * 6) % 4}`, W.zasypany, r * 22.5, floor(t * 6) % 4)
	elseif st == "p2poduchy" then return s("rzuca", floor(t * 7) % 2)
	elseif st == "p2targ" then return s(t < .55 and "stoi" or "targ", t < .55 and 0 or floor(t * 7) % 4)
	elseif st == "p2rozp" then return s("rozpacz", floor(t * 8) % 2)
	elseif st == "p2brzeg" then return s("rzuca", 1)
	elseif st == "p2fald" then
		-- przed każdym szarpnięciem schyla się po brzeg dywanu
		local f = w.fazaB == 3 and ({ .6, 1.05, 2.25, 2.7, 3.9, 9 }) or { .6, 1.75, 2.9, 4.05, 9 } local ost, nas = -9, 9 for _, q in f do if q <= t then ost = q elseif nas == 9 then nas = q end end
		return s("falda", t - ost < .32 and 2 or nas - t < .2 and 1 or 0)
	elseif st == "p2loki" then local e = t % 1.08 return s("loki", t > 5.4 and 3 or e < .1 and 3 or e < .84 and floor(t * 12) % 2 or 2)
	elseif st == "oglusz" then return s("oglusz", floor(t * 5) % 4)
	elseif st == "ryczy" then return s("ryczy", floor(t * 10) % 2) end
	return s("stoi", floor(czas * 4) % 4)
end
function Bo.zadania(l, duszek)
	for r = 0, 15 do
		for _, q in ILE do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`p2kup{q[1]}{r}{f}`, W.kup, r * 22.5, q[1], f) end) end end
		for f = 0, 3 do table.insert(l, function() duszek(`p2zas{r}{f}`, W.zasypany, r * 22.5, f) end) end
	end
	for f = 0, 5 do table.insert(l, function() duszek(`p2zaw2{f}`, W.zawiniety, 45, f) end) end
end

-- ---------- wejście: przez arenę toczy się rolka dywanu z baranem w środku, staje, a on wyskakuje, kłania się i zaciera ręce ----------
Bo.SCENKA = { dl = 5.4, im = 3.6, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y = "scena", 45, 0, w.dx, w.dy
	if t < 1.5 then
		local e = 1 - (1 - t / 1.5) ^ 1.7
		w.x, w.y = w.dx + (1 - e) * 9, w.dy + (1 - e) * 9 w.z = abs(sin(t * 8)) * .5 * (1 - e)
		w.rot, w.an, w.fr = 45, "zawiniety", floor(e * 14) % 4
		if N.raz("t" .. floor(t / .2)) then G.dzwiek("g_lopot", .6, 1.2 - e * .4) N.pyl(w.x, w.y, 1.4, 4, PYL, 4) end
	elseif t < 2 then w.an, w.fr = "zawiniety", 0 w.x = w.dx + sin(t * 60) * .08 if N.raz("st") then G.dzwiek("cialo", 1, .8) G.wstrzas(4) N.pyl(w.x, w.y, 2, 14, PYL, 5) end
	elseif t < 2.5 then local e = (t - 2) / .5 w.z = sin(e * pi) * 2.8 w.an, w.fr = "wita", 0 if N.raz("hop") then G.dzwiek("g_pop", 1.2, .7) G.dzwiek("szmata", 1.2, .7) N.pyl(w.x, w.y, 2, 26, ZLO, 9) end
	elseif t < 3 then w.an, w.fr = "wita", 0 if N.raz("lad") then G.dzwiek("cialo", 1, .9) G.dzwiek("g_owca", 1.1, .8) G.wstrzas(4) end
	elseif t < 3.7 then w.an, w.fr = "wita", 1
	elseif t < 4.6 then w.an, w.fr = "targ", floor(t * 7) % 4 if N.raz("mon") then G.dzwiek("g_p2monety", 1, 1) G.dzwiek("g_smiechK", .8, .7) end
	else w.an, w.fr = "ryczy", floor(t * 10) % 2 if N.raz("ryk") then G.dzwiek("g_owca", 1.3, .6) G.dzwiek("kasa", 1, 1) G.wstrzas(6) N.pyl(w.x, w.y, 3, 24, ZLO, 8) G.krag(w.x, w.y, 7, .5, cZL) end end
end }
-- ---------- pokonany: własny dywan zawija go i toczy na bok, a na wierzch spada metka SOLD ----------
Bo.PADA = { dl = 5, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y = "scena", 45, 0, w.sx, w.sy
	if t < 1 then w.an, w.fr = "oglusz", floor(t * 7) % 4 if N.raz("a") then G.dzwiek("g_owca", 1.1, .9) end
	elseif t < 1.35 then w.an, w.fr = "rozpacz", 0 if N.raz("b") then G.dzwiek("szmata", 1.2, .7) N.pyl(w.x, w.y, 2, 16, PIE, 6) end
	elseif t < 2.7 then
		local e = (t - 1.35) / 1.35 local k = 1 - (1 - e) ^ 2
		w.x, w.y = w.sx + k * 3.4, w.sy + k * 3.4 w.an, w.fr = "zawiniety", floor(k * 11) % 4
		if N.raz("t" .. floor(t / .2)) then G.dzwiek("g_lopot", .7, 1.1) N.pyl(w.x, w.y, 1.4, 4, PYL, 4) end
	else
		w.x, w.y = w.sx + 3.4, w.sy + 3.4 w.an, w.fr = "zawiniety", t < 3.5 and 4 or 5
		if N.raz("l") then G.dzwiek("wielkie", 1, .8) G.wstrzas(7) N.pyl(w.x, w.y, 2.4, 26, PYL, 7) end
		if t > 3.5 and N.raz("metka") then G.dzwiek("kasa", 1.3, 1) G.dzwiek("g_dzwon", .8, 1.6) N.pyl(w.x, w.y, 1.6, 16, ZLO, 6) end
	end
end }
return Bo
