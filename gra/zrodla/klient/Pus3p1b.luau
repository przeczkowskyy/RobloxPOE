--!native
--!optimize 2
-- TUSKER THE TILTER, słoń kolejarz na wielkiej obrotnicy. Walka, wejście na arenę i śmierć; wygląd jest w Pus3p1c.luau.
-- Pomysł: tupie na brzegu i cała arena się przechyla. Kotek, głazy i skrzynie zsuwają się w jego stronę, a skacze zawsze na ten brzeg, po którym stoi kotek. Kto ustawi się po drugiej stronie głazu, ten zagra nim w kręgle: STRIKE.
-- Od początku: żwir z trąby i tupnięcie, rzuca głazami (zostają), przechył, rozkład jazdy (pociąg jedzie po numerach stacji). Od 66% życia: huśtawka i zjazd na siedzeniu. Od 33%: wciąga wszystko, co leży, i strzela tym z trąby.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Pus3p1c)
local Bo = { T = {}, RU = {}, POC = W.POC, W = W }
local sin, cos, abs, pi, max, min, floor, sqrt, deg = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.deg
local g = Random.new()
local PAP, ZL, CZ = PAL.papier, PAL.zloto, PAL.czer
local SKA = { PAL.p3skala, PAL.p3skalaj, PAL.p3skalac, PAL.p3krem }
local DRE = { PAL.p3drewj, PAL.p3drew, PAL.skora, PAL.pindygo }
local PYL = { PAL.p3pyl, PAL.p3piasj, PAL.p3krem }
local PARA = { PAP, PAL.stalj, PAL.p3slonj }
Bo.T = {
	p3tusk = { n = "TUSKER THE TILTER", hp = 138000, bije = 3.5, exp = 320, zl = { 470, 640 }, r = 1.9, wys = 6.9, pas = 10, prog = 36, hoj = 6, od = 34, odr = 0, panc = 28, zyw = 20, boss = true, dud = true, kol = { PAL.p3slon, PAL.p3dren, CZ, ZL } },
}
Bo.STANY = { "p3zwir", "p3depcze", "p3ciska", "p3skok", "p3napiera", "p3hustawka", "p3siad", "p3lezy", "p3rozk", "p3wdech", "p3salwa", "p3kich" }
-- znaczniki: to, co widać, rysują podloga i cialo
for _, k in { "p3tilt", "p3rz", "p3lot", "p3stac", "p3trab" } do W.POC[k] = W.POC.p3znak end
local c = function(h) return R.u32(R.hx(h)) end
local cPAP, cCZ, cZL, cKOP, cSTA, cDRE, cPYL = c(PAP), c(CZ), c(ZL), c(PAL.p3kopc), c(PAL.stalj), c(PAL.p3drew), c(PAL.p3krem)
local Be_, G_, kot_ = nil, nil, nil
local boss_, zapW, sro = nil, 0, nil -- sro = środek obrotnicy, zostaje też po walce
local function napis(t, k, p) require(script.Parent.Kampania).baner(t, p, k) end
local function kot2() return G_.kot or kot_ end

-- ---------- przechył: p3tilt ma kierunek w dół (vx, vy) i chwilę, od której wszystko jedzie (X0) ----------
local VR, BRZ = 13, 18.2 -- jak szybko toczą się rzeczy, jak daleko od środka stają
local function ile(p) local t = p.t if t < p.X0 then return 0 end return min(1, (t - p.X0) / .35, max(0, (p.dl - t) / .35)) end
local function jaki(p) return p.X > 2 and DRE or SKA end
local function rozbij(p, ile_) p.t = p.dl for _ = 1, ile_ or 14 do local k = jaki(p) G_.kostka(p.x + g:NextNumber(-.8, .8), p.y + g:NextNumber(-.8, .8), g:NextNumber(.2, 1.4), k[g:NextInteger(1, #k)], 7) end end

-- ---------- rozkład jazdy: stacje 1, 2, 3… wyznaczają trasę pociągu ----------
local T0, VP = 1.5, 17
-- X = numer stacji, Y = ile ich jest, X0, Y0 = skąd wjeżdża albo dokąd wyjeżdża (stacja pierwsza i ostatnia)
local function trasa()
	local l, n = {}, 0
	for _, p in Be_.poc do if p.typ == "p3stac" then l[p.X] = p n = p.Y end end
	if n == 0 or not l[1] or not l[n] then return nil end
	local q = { { l[1].X0, l[1].Y0 } } for i = 1, n do if not l[i] then return nil end q[i + 1] = { l[i].x, l[i].y } end q[n + 2] = { l[n].X0, l[n].Y0 }
	local s = { 0 } for i = 2, #q do s[i] = s[i - 1] + sqrt((q[i][1] - q[i - 1][1]) ^ 2 + (q[i][2] - q[i - 1][2]) ^ 2) end
	return q, s, (l[1].t - T0) * VP, l
end
local function naTrasie(q, s, d) for i = 2, #q do if d <= s[i] then local e = (d - s[i - 1]) / max(.01, s[i] - s[i - 1]) return q[i - 1][1] + (q[i][1] - q[i - 1][1]) * e, q[i - 1][2] + (q[i][2] - q[i - 1][2]) * e, i end end end

function Bo.krok(dt)
	boss_ = nil
	if not Be_ then return end
	for _, w in G_.wrogowie do if w.typ == "p3tusk" and w.hp > 0 then boss_ = w sro = sro or { x = w.dx, y = w.dy } end end
	local ja, w, poc = kot2(), boss_, Be_.poc
	if not w then for _, p in poc do if p.typ == "p3rz" then p.t = p.dl end end return end
	zapW = max(0, zapW - dt)
	for _, p in poc do
		if p.typ == "p3tilt" then
			local a = ile(p)
			if a > 0 then
				if ja.hp > 0 and ja.anim ~= "zryw" and not ja.scena and (ja.x - p.x) ^ 2 + (ja.y - p.y) ^ 2 < 420 then local v = p.r * a * dt G_.rusz(ja, p.vx * v, p.vy * v) if g:NextNumber() < dt * 16 then G_.kostka(ja.x, ja.y, .1, PYL[g:NextInteger(1, 3)], 3) end end
				for _, q in poc do if q.typ == "p3rz" then
					local x, y = q.x + p.vx * VR * a * dt, q.y + p.vy * VR * a * dt
					local s = (x - p.x) * p.vx + (y - p.y) * p.vy
					if (x - p.x) ^ 2 + (y - p.y) ^ 2 < BRZ * BRZ or s < 0 then
						q.x, q.y, q.dr = x, y, (q.dr or 0) + VR * a * dt q.kk = floor(deg(math.atan2(p.vx, -p.vy)) / 45 + .5) % 8 q.stal = nil
						if g:NextNumber() < dt * 12 then G_.kostka(q.x, q.y, .1, PYL[g:NextInteger(1, 3)], 4) end
						-- kręgle
						if w.stan == "p3napiera" and (q.x - w.x) ^ 2 + (q.y - w.y) ^ 2 < 5.8 then rozbij(q, 24) if q.kto then q.kto.strike = true end end
					elseif not q.stal then q.stal = true G_.dzwiek("cialo", .6, .8) end
				end end
			end
		elseif p.typ == "p3lot" then
			local e = min(1, p.t / p.dl) p.x, p.y, p.z = p.X0 + (p.X - p.X0) * e, p.Y0 + (p.Y - p.Y0) * e, 4.4 * (1 - e) + sin(e * pi) * 3.4
		elseif p.typ == "p3trab" then
			-- wszystko, co leży, jedzie do trąby
			for _, q in poc do if q.typ == "p3rz" then
				if q.wx ~= p.kto then q.wx, q.sx, q.sy = p.kto, q.x, q.y end
				local e = min(1, p.t / p.dl) ^ 2 q.x, q.y, q.dr = q.sx + (p.x - q.sx) * e, q.sy + (p.y - q.sy) * e, (q.dr or 0) + dt * 12 * e
				if e > .96 then rozbij(q, 5) G_.dzwiek("g_pop", .8, .7) end
			end end
		end
	end
	-- pociąg
	local q, s, d, l = trasa()
	if q and d > -3 then
		for i = 0, 3 do
			local x, y = naTrasie(q, s, d - i * 2.5) if x and d - i * 2.5 > 0 then
				if i == 0 then
					for _, r in poc do if r.typ == "p3rz" and (r.x - x) ^ 2 + (r.y - y) ^ 2 < 4 then rozbij(r, 20) G_.dzwiek("rozbicie", .9, .8) end end
					if g:NextNumber() < dt * 22 then G_.kostka(x, y, 2.6, PARA[g:NextInteger(1, 3)], 3) end
				end
				if zapW <= 0 and ja.hp > 0 and ja.anim ~= "zryw" and not ja.scena and ja.niet <= 0 and (ja.x - x) ^ 2 + (ja.y - y) ^ 2 < 1.7 then zapW = .9 local a, b = ja.x - x, ja.y - y local r = max(.1, sqrt(a * a + b * b)) G_.boli(l[1].dmg, a / r, b / r, 7, w) end
			end
		end
		for i, p in l do if not p.byl and d > s[i + 1] then p.byl = true G_.dzwiek("g_dzwon", .5, 1.7) for _ = 1, 8 do G_.kostka(p.x, p.y, 1, i % 2 == 0 and PAP or CZ, 7) end end end
	end
end

-- strzałki jadące w dół pochyłości
local function strzalka(O, X, Y, ku, kv, kol)
	-- ku, kv = kierunek na ekranie w klockach; dwa ramiona daszka
	X -= O.cx Y -= O.cy
	if X < -30 or Y < -30 or X > O.FW + 30 or Y > O.FH + 30 then return end
	for n = 0, 1 do for q = -1, 1, 2 do for i = 0, 6 do local a = i * .2 local s = -a * .9 - n * 1.15 O.pkt(floor((X + (ku * s - kv * q * a) * 21.21) / 3) * 3, floor((Y + (kv * s + ku * q * a) * 12.73) / 3) * 3, 8, 4, kol) end end end
end
local function szyny(O, ekran, x0, y0, x1, y1, od, za)
	local L = sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2) if L < .1 then return end
	local u, v = (x1 - x0) / L, (y1 - y0) / L
	local function p(s, b, w, h, k) local X, Y = ekran(x0 + u * s - v * b, y0 + v * s + u * b) O.pkt(floor((X - O.cx) / 2) * 2, floor((Y - O.cy) / 2) * 2, w, h, k) end
	for s = max(0, od), min(L, za), .9 do for b = -1.1, 1.1, .22 do p(s, b, 6, 4, cDRE) end end
	for s = max(0, od), min(L, za), .16 do for q = -.7, .7, 1.4 do p(s, q, 4, 3, cKOP) p(s - .04, q, 3, 1, cSTA) end end
end
function Bo.podloga(ekran, O)
	if not Be_ then return end
	for _, p in Be_.poc do
		if p.typ == "p3tilt" then
			local a = max(p.t < p.X0 and .4 or 0, ile(p))
			if a > 0 then
				local ku, kv = (p.vx + p.vy) * .7071, (p.vx - p.vy) * .7071
				local f = p.t * (p.t < p.X0 and 1.5 or 5) % 5.2
				for i = -3, 3 do for j = -4, 3 do local s, b = j * 5.2 + f, i * 5.2 local x, y = p.vx * s - p.vy * b, p.vy * s + p.vx * b if x * x + y * y < 340 then local X, Y = ekran(p.x + x, p.y + y) strzalka(O, X, Y, ku, kv, p.t < p.X0 and cPYL or cPAP) end end end
			end
		end
	end
	local q, s, d = trasa()
	if q then for i = 2, #q do if d > s[i - 1] - VP * 1.05 and d - 9 < s[i] then szyny(O, ekran, q[i - 1][1], q[i - 1][2], q[i][1], q[i][2], d - 9 - s[i - 1], min(1, (d - s[i - 1] + VP * 1.05) / 7) * (s[i] - s[i - 1])) end end end
end
function Bo.cialo(dodaj, duszek, czas)
	if not Be_ then return end
	local ja, w, ti = kot2(), sro, nil
	for _, p in Be_.poc do
		if p.typ == "p3rz" and p.t < p.dl then
			local f, k = floor((p.dr or 0) / .9) % 8, p.kk or 0
			if p.X > 2 then f = 0 end
			dodaj(duszek(`p3bryl{p.X}{f}{k}`, W.bryla, p.X, f, k), p, p.X > 2 and abs(sin((p.dr or 0) * 1.6)) * .35 or 0)
		elseif p.typ == "p3lot" then local f = floor(czas * 16) % 8 dodaj(duszek(`p3bryl{p.r}{p.r > 2 and 0 or f}1`, W.bryla, p.r, p.r > 2 and 0 or f, 1), p, p.z)
		elseif p.typ == "p3tilt" then ti = p
		elseif p.typ == "p3stac" and not p.byl then local e = min(1, p.t / .25) dodaj(duszek("p3stacja" .. p.X, W.stacja, p.X), p, (1 - e) * 5) end
	end
	-- obrzeże obrotnicy: jeden brzeg idzie w górę, na niskim palą się czerwone lampy
	if w then
		local a = ti and ile(ti) or 0
		for i = 0, 31 do
			local x, y = G_.kier(i * 11.25) local X, Y = w.x + x * 20.6, w.y + y * 20.6
			if (X - ja.x) ^ 2 + (Y - ja.y) ^ 2 < 1000 then
				local s = ti and x * ti.vx + y * ti.vy or 0
				local f = ti and (s > .55 and (floor(czas * 6) % 2 == 0 and 1 or 0) or s < -.55 and 2) or 0
				local r = floor(i / 2 + .5) % 8 dodaj(duszek(`p3obrz{r}{f}`, W.obrzeze, r * 22.5, f), { x = X, y = Y }, max(0, -s) * 1.5 * a + (ti and ti.t < ti.X0 and sin(ti.t * 40 + i) * .06 or 0))
			end
		end
	end
	local q, s, d = trasa()
	if q and d > 0 then for i = 0, 3 do
		local x, y, n = naTrasie(q, s, d - i * 2.5)
		if x and d - i * 2.5 > 0 then
			local r = floor(deg(math.atan2(q[n][1] - q[n - 1][1], -(q[n][2] - q[n - 1][2]))) / 22.5 + .5) % 16 local k = i == 0 and floor(czas * 10) % 2 or 0
			dodaj(duszek(`p3eks{r}{min(i, 2 - i % 2)}{k}`, W.ekspres, r * 22.5, i == 0 and 0 or 2 - i % 2, k), { x = x, y = y }, abs(sin(czas * 26 + i)) * .05)
		end
	end end
end
function Bo.czysc() boss_, zapW, sro = nil, 0, nil end

-- ---------- walka ----------
local RU = Bo.RU
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	Be_, G_, kot_ = Be, G, kot
	local obrot, nowyStan, sila, los, sypnij = N.obrot, N.nowyStan, N.sila, N.los, N.sypnij
	local function mozg(w) local m = w.wol if type(m) ~= "table" then m = { nr = 0 } w.wol = m end if not m.rzT then m.rzT, m.nr = .1, m.nr or 0 end return m end
	local function w2(x, y, a, r) local u, v = G.kier(a) return x + u * r, y + v * r end
	local function naArenie(w, r, x, y) local a, b = x - w.dx, y - w.dy local d = sqrt(a * a + b * b) if d > r then x, y = w.dx + a * r / d, w.dy + b * r / d end return G.wolne(x, y) end
	local function stan(w, s) w.bum = nil nowyStan(w, s) end
	local function dalej(w, zw) mozg(w).czeka = zw stan(w, "stoi") end
	local function znacz(w, typ, x, y, dl, q) local p = { typ = typ, x = x, y = y, z = 0, vx = 0, vy = 0, t = 0, dl = dl, stoi = true, dmg = 0, kto = w } for k, v in q or {} do p[k] = v end table.insert(poc, p) return p end
	local function lezy() local l = {} for _, p in poc do if p.typ == "p3rz" and p.t < p.dl then table.insert(l, p) end end return l end
	local function rzecz(w, x, y, k) local l = lezy() if #l >= 5 then rozbij(l[1]) end return znacz(w, "p3rz", x, y, 80, { X = k }) end
	-- na początku leżą dwie skrzynie; gdy długo nic nie leży, dorzuca następne
	local function rzeczy(w, dt)
		local m = mozg(w) m.rzT -= dt
		if m.rzT <= 0 then
			m.rzT = 13
			if #lezy() == 0 then for i = 0, 1 do local x, y = naArenie(w, 12, w2(w.dx, w.dy, los(0, 90) + i * 180, los(6, 10))) if (x - kot.x) ^ 2 + (y - kot.y) ^ 2 > 7 then rzecz(w, x, y, 3 + i) sypnij(x, y, 1.2, 14, DRE, 6) G.dzwiek("drewno", .9, .7) end end end
		end
	end

	local ATAK, ZACZNIJ = {}, {}
	-- ---------- wybór ----------
	local function wybierz(w, fa)
		local m = mozg(w)
		if m.nast then local n = m.nast m.nast = nil return n end
		m.nr += 1
		if m.nr % 2 == 1 then return "p3zwir" end
		if m.nr == 2 then m.ost = "p3ciska" return "p3ciska" end
		if m.nr == 4 then m.ost = "p3przech" return "p3przech" end
		local l = {}
		local function daj(n, q) if m.ost ~= n and m.ost2 ~= n then for _ = 1, q do table.insert(l, n) end end end
		daj("p3ciska", 4) daj("p3rozk", 4) daj("p3przech", 6)
		if fa > 1 then daj("p3hust", 5) end
		if fa > 2 then daj("p3wdech", 5) end
		local n = l[g:NextInteger(1, #l)]
		m.ost2, m.ost = m.ost, n
		return n
	end

	-- ---------- 1. zwykły atak: trąba nabiera żwiru i miota go wachlarzem z lewa na prawo, potem słoń depcze ----------
	function ZACZNIJ.p3zwir(w, fa) local m = mozg(w) m.idz, m.str = 1.5, g:NextNumber() < .5 and 1 or -1 stan(w, "p3zwir") w.ileS = 0 end
	function ATAK.p3zwir(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if w.ileS == 0 then
			obrot(w, G.cel(w, dx, dy), 380 * dt)
			if m.idz > 0 and d > 5 then m.idz -= dt w.t = 0 G.rusz(w, dx / d * 8.4 * dt, dy / d * 8.4 * dt) w.faza = (w.faza or 0) + dt * 16 return end
			w.ileS = 1 w.t = 0 w.rot = G.cel(w, dx, dy) G.dzwiek("g_wdech", 1, .7)
			local n = fa == 1 and 3 or 6
			for i = 1, n do
				local k = i <= 3 and i - 2 or 5 - i local a = w.rot + k * 38 * m.str * (i > 3 and 1 or 1) local dl = .53 + (i - 1) * .15 + (i > 3 and .1 or 0)
				Be.stozek(w.x, w.y, a, 21, 8, dl, sila(w, 20, 25), w, function()
					G.dzwiek("rzut", .9, .8) G.dzwiek("g_kamien", .5, 1.5) w.kat = k * m.str
					for j = -1, 1 do local u, v = G.kier(a + j * 13) table.insert(poc, { typ = "p3zwir", x = w.x + u * 2, y = w.y + v * 2, z = 1.4, vx = u * 17, vy = v * 17, t = 0, dl = .34, dmg = 0, kto = w, stoi = true }) end
				end)
			end
			m.kon = .53 + (n - 1) * .15 + (n > 3 and .1 or 0)
			return
		end
		if w.t < .5 and floor(w.t * 14) % 2 == 0 then local u, v = G.kier(w.rot) sypnij(w.x + u * 2.4, w.y + v * 2.4, .9, 1, SKA, 3) end
		if w.t > m.kon + .12 then stan(w, "p3depcze") w.ileS = 0 end
	end
	function ATAK.p3depcze(w, dt, dx, dy, d, fa)
		local n, co = fa > 1 and 2 or 1, .46
		if w.ileS < n and w.t >= w.ileS * (co + .12) then
			w.ileS += 1 local ro = 3.5 + (w.ileS - 1) * 2
			Be.strefa(w.x, w.y, ro, co, sila(w, 23, 28), w, function(X, Y) G.dzwiek("wielkie", .9, .8) G.dzwiek("cialo", 1, .6) G.wstrzas(6) sypnij(X, Y, ro * .8, 14, PYL, 7) end)
		end
		if w.t > n * (co + .12) + .6 then w.ileS = nil dalej(w, .3) end
	end

	-- ---------- 2. wyrywa z ziemi głaz i rzuca; głaz zostaje na arenie ----------
	function ZACZNIJ.p3ciska(w, fa) stan(w, "p3ciska") w.ileS = 0 end
	function ATAK.p3ciska(w, dt, dx, dy, d, fa)
		local n, co = fa == 1 and 2 or 3, ({ 1.15, 1, .9 })[fa]
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		local e = w.t - w.ileS * co
		if w.ileS < n and e > 0 and not w.bum then w.bum = true G.dzwiek("g_drzewo", .7, .7) local u, v = G.kier(w.rot) sypnij(w.x + u * 2, w.y + v * 2, 1.2, 14, SKA, 6) end
		if w.ileS < n and e > .55 then
			w.ileS += 1 w.bum = nil
			local x, y = naArenie(w, 17, kot.x + G.zx(w, .5), kot.y + G.zy(w, .5)) local k, dl = g:NextNumber() < .7 and g:NextInteger(1, 2) or g:NextInteger(3, 4), .64
			local u, v = G.kier(w.rot)
			G.dzwiek("rzut", 1.1, .6)
			znacz(w, "p3lot", w.x, w.y, dl, { X0 = w.x + u * 1.6, Y0 = w.y + v * 1.6, X = x, Y = y, r = k })
			local a0 = los(0, 60)
			Be.strefa(x, y, 2.2, dl, sila(w, 25, 30), w, function(X, Y)
				G.dzwiek("wielkie", 1, .9) G.dzwiek("g_kamien", .8, .8) G.wstrzas(5) sypnij(X, Y, 1.4, 16, k > 2 and DRE or SKA, 7) rzecz(w, X, Y, k)
				if fa > 1 then for i = 0, 5 do local p, q = G.kier(a0 + i * 60) table.insert(poc, { typ = "p3zwir", x = X + p, y = Y + q, z = .6, vx = p * 8.5, vy = q * 8.5, t = 0, dl = 1, dmg = sila(w, 11, 14), kto = w }) end end
			end)
		end
		if w.t > n * co + .45 then w.ileS = nil w.bum = nil dalej(w, .35) end
	end

	-- ---------- 3. przechył ----------
	-- u, v = w dół; tn = ile trwa samo zsuwanie. Każda leżąca rzecz ma swój czerwony tor
	local function pochyl(w, u, v, t0, tn, vk)
		znacz(w, "p3tilt", w.dx, w.dy, t0 + tn, { vx = u, vy = v, X0 = t0, r = vk })
		local rot = G.kat(u, v)
		for _, p in lezy() do
			local a, b = p.x - w.dx, p.y - w.dy local s, k = a * u + b * v, a * v - b * u local L = min(sqrt(max(0, BRZ * BRZ - k * k)) - s, VR * (tn - .5))
			for i = 0, floor(L / 3.6) do local od, za = i * 3.6 + (i == 0 and .6 or 0), min(L, i * 3.6 + 3.6) if za - od > .8 then Be.pas(p.x, p.y, rot, za, 1.25, max(.2, t0 + .175 + (od + za) / 2 / VR), sila(w, 26, 32), w, nil, { od = od }) end end
		end
	end
	-- skacze na ten brzeg, po którego stronie jest kotek
	local function naBrzeg(w, a) local m = mozg(w) m.x0, m.y0 = w.x, w.y m.cx, m.cy = w2(w.dx, w.dy, a, 15.4) m.ka = a w.rot = a w.strike = nil stan(w, "p3skok") G.dzwiek("g_p3slon", 1, 1.1) end
	local function gdzieKot(w) local a, b = kot.x - w.dx, kot.y - w.dy if a * a + b * b < 2 then return w.rot end return G.kat(a, b) end
	function ZACZNIJ.p3przech(w, fa) local m = mozg(w) if #lezy() == 0 then m.nast = "p3przech" ZACZNIJ.p3ciska(w, fa) return end m.hust = 0 naBrzeg(w, gdzieKot(w)) end
	function ZACZNIJ.p3hust(w, fa) local m = mozg(w) m.hust = fa == 3 and 2 or 1 naBrzeg(w, gdzieKot(w)) end
	function ATAK.p3skok(w, dt, dx, dy, d, fa)
		local m = mozg(w) if not m.x0 then dalej(w, .3) return end
		w.kx, w.ky = 0, 0
		if w.t < .3 then return end
		local e = min(1, (w.t - .3) / .7) w.x, w.y, w.z = m.x0 + (m.cx - m.x0) * e, m.y0 + (m.cy - m.y0) * e, 4 * 3.6 * e * (1 - e)
		if e >= 1 then
			w.z = 0 local u, v = G.kier(m.ka) G.dzwiek("wielkie", 1.3, .6) G.dzwiek("cialo", 1, .5) G.wstrzas(10) sypnij(w.x, w.y, 2.4, 26, PYL, 8)
			m.tn = ({ 2.6, 2.7, 2.8 })[fa] pochyl(w, u, v, .75, m.tn, ({ 4.6, 5.1, 5.5 })[fa]) w.rot = m.ka + 180 stan(w, "p3napiera") w.ileS = 0 w.strike = nil
			if not m.byl then m.byl = true napis("HOLD ON!", cZL, "he leans where you stand") end
		end
	end
	function ATAK.p3napiera(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0
		if w.strike then
			w.strike = nil w.ileS = nil m.hust = 0 G.dzwiek("g_p3slon", 1.2, 1.5) G.dzwiek("wielkie", 1.2, .9) G.dzwiek("rozbicie", 1, .8) G.wstrzas(10) napis("STRIKE!", cZL) stan(w, "p3lezy") w.rot = floor(m.ka / 90 + .5) * 90 + 45 return
		end
		if w.t > .7 and w.t < .7 + m.tn and floor(w.t * 2.5) ~= w.bum then w.bum = floor(w.t * 2.5) G.dzwiek("g_drzewo", .5, .6) G.wstrzas(2) end
		-- kto się do niego zsunie, dostaje trąbą
		if w.ileS == 0 and w.t > .75 + m.tn - 1.35 then w.ileS = 1 Be.stozek(w.x, w.y, w.rot, 56, 7.2, .95, sila(w, 26, 31), w, function() G.dzwiek("rzut", 1.1, .6) G.dzwiek("uderzenie", 1, .7) G.wstrzas(5) for i = -2, 2 do local X, Y = w2(w.x, w.y, w.rot + i * 22, 5) sypnij(X, Y, .7, 4, PYL, 6) end end) end
		if w.t > .75 + m.tn + .1 then
			w.ileS = nil
			if (m.hust or 0) > 0 then m.hust -= 1 stan(w, "p3hustawka") w.ileS = 0 else dalej(w, .4) end
		end
	end
	function ATAK.p3lezy(w, dt, dx, dy, d, fa)
		w.kx, w.ky = 0, 0 if w.t > ({ 3.8, 3.4, 3.1 })[fa] then G.dzwiek("g_p3slon", .9, .9) sypnij(w.x, w.y, 2, 16, PYL, 7) dalej(w, .4) end
	end

	-- ---------- 4. rozkład jazdy: znaki z numerami, a potem ekspres jedzie od jedynki do ostatniej stacji ----------
	function ZACZNIJ.p3rozk(w, fa) stan(w, "p3rozk") w.ileS = 0 end
	function ATAK.p3rozk(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0
		obrot(w, 45, 200 * dt)
		if w.ileS == 0 and w.t > .4 then
			w.ileS = 1 local n = 3 + fa local naj, nw = nil, -1
			-- trasa omija słonia i nie robi drobnych kroków
			for _ = 1, 40 do
				local a = los(0, 360) local x, y = w2(w.dx, w.dy, a, 19.6) local q, wy = { { x, y } }, 1e9
				for i = 1, n + 1 do
					local X, Y
					if i > n then local A = G.kat(q[#q][1] - q[#q - 1][1], q[#q][2] - q[#q - 1][2]) X, Y = q[#q][1], q[#q][2] for s = 1, 40 do local e, f = w2(q[#q][1], q[#q][2], A, s) if (e - w.dx) ^ 2 + (f - w.dy) ^ 2 > 390 then break end X, Y = e, f end
					else X, Y = w2(w.dx, w.dy, los(0, 360), los(5, 15)) end
					local px, py = q[#q][1], q[#q][2] local L = sqrt((X - px) ^ 2 + (Y - py) ^ 2)
					wy = min(wy, L < 8 and i <= n and L - 8 or 1e9)
					local e = L > 0 and math.clamp(((w.x - px) * (X - px) + (w.y - py) * (Y - py)) / (L * L), 0, 1) or 0 local od = sqrt((px + (X - px) * e - w.x) ^ 2 + (py + (Y - py) * e - w.y) ^ 2)
					wy = min(wy, (od - 3.4) * 2)
					for k = 2, #q do wy = min(wy, sqrt((q[k][1] - X) ^ 2 + (q[k][2] - Y) ^ 2) - 5) end
					q[#q + 1] = { X, Y }
				end
				if wy > nw then naj, nw = q, wy end
			end
			for i = 1, n do znacz(w, "p3stac", naj[i + 1][1], naj[i + 1][2], 14, { X = i, Y = n, X0 = i == 1 and naj[1][1] or naj[n + 2][1], Y0 = i == 1 and naj[1][2] or naj[n + 2][2], dmg = sila(w, 20, 24) }) end
			m.tr, m.gdzie, m.ts = naj, 0, 0 m.dt = {}
			-- kawałki toru: kiedy pociąg tam będzie
			local s = 0 for i = 2, #naj do local x, y = naj[i - 1][1], naj[i - 1][2] local a, b = naj[i][1] - x, naj[i][2] - y local L = sqrt(a * a + b * b) local r, k = G.kat(a, b), max(1, floor(L / 3.4 + .5)) for j = 0, k - 1 do table.insert(m.dt, { t = T0 + (s + (j + .5) * L / k) / VP, x = x, y = y, r = r, od = j * L / k, za = (j + 1) * L / k }) end s += L end
			m.kon = T0 + (s + 7) / VP
			G.dzwiek("g_p3gwizd", 1.2, 1) G.dzwiek("g_p3wagon", .6, 1.2) if not m.byl2 then m.byl2 = true napis("ALL ABOARD!", cZL, "it stops at every number, in order") end
		end
		if w.ileS == 1 then
			m.ts += dt
			while m.dt[1] and m.ts > m.dt[1].t - .95 do local q = table.remove(m.dt, 1) Be.pas(q.x, q.y, q.r, q.za, 1.3, max(.1, q.t - m.ts), sila(w, 28, 34), w, nil, { od = q.od }) end
			local n = floor(m.ts / .5) if n ~= w.bum and m.ts > T0 then w.bum = n G.dzwiek("g_p3wagon", .5, 1.3) G.wstrzas(2) end
			if m.ts > m.kon then w.ileS = nil w.bum = nil for _, p in poc do if p.typ == "p3stac" then p.t = p.dl end end dalej(w, .3) end
		end
	end

	-- ---------- 5. od 66%: huśtawka. Deska odbija, a on zjeżdża na siedzeniu na drugi brzeg ----------
	function ATAK.p3hustawka(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0
		local t0, L, v = .8, 30.8, 21
		if w.ileS == 0 then
			w.ileS = 1 m.x0, m.y0 = w.x, w.y w.rot = m.ka + 180 local u, q = G.kier(m.ka + 180) m.tn = ({ 2.4, 2.4, 2.4 })[fa]
			pochyl(w, u, q, t0, m.tn + .6, ({ 4.6, 5, 5.4 })[fa]) G.dzwiek("g_drzewopada", .8, .8) G.dzwiek("g_p3slon", 1, 1.3)
			for i = 0, 6 do Be.pas(w.x, w.y, w.rot, min(L, (i + 1) * 4.4), 2.1, t0 + (i + .5) * 4.4 / v, sila(w, 30, 36), w, nil, { od = i * 4.4 }) end
		end
		if w.t > t0 then
			local s = min(L, (w.t - t0) * v) local u, q = G.kier(w.rot) w.x, w.y = m.x0 + u * s, m.y0 + q * s
			if g:NextNumber() < dt * 40 then sypnij(w.x - u * 1.6, w.y - q * 1.6, 1.2, 2, PYL, 6) end
			if s >= L then
				m.ka = w.rot G.dzwiek("wielkie", 1.2, .7) G.dzwiek("cialo", 1.2, .6) G.wstrzas(9) sypnij(w.x, w.y, 2.4, 24, PYL, 8)
				w.ileS = 0 w.rot = m.ka + 180 w.strike = nil
				-- dalszy ciąg tego samego przechyłu: stoi na brzegu i macha trąbą
				stan(w, "p3napiera") m.tn = max(1.4, m.tn + .6 - L / v - .5)
			end
		end
	end

	-- ---------- 6. od 33%: wciąga trąbą wszystko, co leży, i strzela tym; gdy nic nie leży, wciąga sam kurz i kicha ----------
	function ZACZNIJ.p3wdech(w, fa) local m = mozg(w) m.n = #lezy() stan(w, "p3wdech") w.rot = G.cel(w, kot.x - w.x, kot.y - w.y) local u, v = G.kier(w.rot) znacz(w, "p3trab", w.x + u * 2.2, w.y + v * 2.2, 1.2) G.dzwiek("g_wdech", 1.4, .5) G.dzwiek("g_wiatr", 1, 1.4) end
	function ATAK.p3wdech(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0
		if g:NextNumber() < dt * 30 then local X, Y = w2(w.x, w.y, los(0, 360), los(3, 7)) G.kostka(X, Y, .3, PYL[g:NextInteger(1, 3)], 2) end
		if w.t > 1.35 then
			if (m.n or 0) == 0 then stan(w, "p3kich") w.ileS = 0 napis("NOTHING LEFT!", cPAP) else stan(w, "p3salwa") w.ileS = 0 end
		end
	end
	function ATAK.p3salwa(w, dt, dx, dy, d, fa)
		local m = mozg(w) local n, co = min(8, (m.n or 1) * 2), .42
		obrot(w, G.cel(w, dx, dy), 260 * dt)
		if w.ileS < n and w.t > .15 + w.ileS * co then
			w.ileS += 1
			-- co drugi strzał idzie obok, tam, gdzie kotek pewnie ucieknie
			local x, y = kot.x + G.zx(w, .7), kot.y + G.zy(w, .7) if w.ileS % 2 == 0 then x, y = w2(kot.x, kot.y, los(0, 360), 3.4) end
			x, y = naArenie(w, 18, x, y) local k, dl, u, v = w.ileS % 4 + 1, .68, G.kier(w.rot)
			G.dzwiek("g_pop", 1.2, .5) G.dzwiek("wybuch", .5, 1.4) G.wstrzas(3) sypnij(w.x + u * 2.4, w.y + v * 2.4, .8, 6, PARA, 6)
			znacz(w, "p3lot", w.x, w.y, dl, { X0 = w.x + u * 2.4, Y0 = w.y + v * 2.4, X = x, Y = y, r = k })
			local ost = w.ileS > n - 2
			Be.strefa(x, y, 2, dl, sila(w, 23, 28), w, function(X, Y) G.dzwiek("wielkie", .7, 1.1) G.wstrzas(3) sypnij(X, Y, 1.4, 14, k > 2 and DRE or SKA, 7) if ost then rzecz(w, X, Y, k) end end)
		end
		if w.t > .15 + n * co + .9 then w.ileS = nil dalej(w, .6) end
	end
	function ATAK.p3kich(w, dt, dx, dy, d, fa)
		w.kx, w.ky = 0, 0
		if w.ileS < 3 and w.t > .3 + w.ileS * .5 then w.ileS += 1 local u, v = G.kier(w.rot) G.dzwiek("g_p3slon", 1, 1.7) G.dzwiek("g_slina", 1, .8) sypnij(w.x + u * 2.4, w.y + v * 2.4, 1.4, 16, PARA, 8) end
		if w.t > 3.4 then w.ileS = nil dalej(w, .3) end
	end

	-- ---------- ryk między fazami ----------
	function ATAK.ryczy(w, dt, dx, dy, d, fa)
		if not w.bum and w.t > .35 then w.bum = true G.dzwiek("g_p3gwizd", 1.1, .8) G.wstrzas(8) sypnij(w.x, w.y, 3, 26, PARA, 9) Be.ciag(w.x, w.y, 10, -11, .5, w) end
		if w.t > 1.5 then dalej(w, .1) end
	end
	local CZEKA = { p3zwir = true, p3depcze = true, p3ciska = true, p3skok = true, p3napiera = true, p3hustawka = true, p3lezy = true, p3rozk = true, p3wdech = true, p3salwa = true, p3kich = true }
	function RU.p3tusk(w, dt, dx, dy, d, gon)
		w.t += dt
		local m = mozg(w)
		if gon then rzeczy(w, dt) end
		local fa = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if fa ~= (w.fazaB or 1) and not CZEKA[w.stan] then
			w.fazaB = fa w.ileS = nil m.nast = fa == 2 and "p3hust" or "p3wdech" m.ost = m.nast w.z = 0 stan(w, "ryczy") return
		end
		fa = w.fazaB or 1
		local f = ATAK[w.stan]
		if f then f(w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		m.czeka = (m.czeka or .5) - dt
		obrot(w, G.cel(w, dx, dy), 260 * dt)
		if d > 5.4 then if w.stan ~= "idzie" then w.stan = "idzie" end N.gonKota(w, dx, dy, 5, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if m.czeka <= 0 then ZACZNIJ[wybierz(w, fa)](w, fa) end
	end
end

-- ---------- który obrazek ----------
local ILE = { { "stoi", 5 }, { "idzie", 8 }, { "miota", 4 }, { "tupie", 2 }, { "ciska", 2 }, { "napiera", 3 }, { "zegarek", 2 }, { "przew", 4 }, { "oglusz", 4 }, { "ryczy", 2 }, { "zjezdza", 2 } }
function Bo.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	local function s(an, f) return duszek(`p3tus{an}{r}{f}`, W.tus, r * 22.5, an, f) end
	if st == "scena" then
		if w.an == "pompuje" then return duszek(`p3pomp{r}{w.fr}`, W.pompuje, r * 22.5, w.fr) elseif w.an == "koniec" then return duszek(`p3konT{r}{w.fr}`, W.koniec, r * 22.5, w.fr) end
		return s(w.an or "stoi", w.fr or 0)
	elseif st == "idzie" then return s("idzie", floor(w.faza * .8) % 8)
	elseif st == "p3zwir" then
		if w.ileS == 0 then return t == 0 and s("idzie", floor((w.faza or 0) * .5) % 8) or s("stoi", 0) end
		return s("miota", t < .4 and 0 or t < .58 and 1 or floor((t - .58) / .34) % 2 == 0 and 2 or 3)
	elseif st == "p3depcze" then return s("tupie", t < .46 and 0 or t < .62 and 1 or t < 1.02 and w.fazaB ~= 1 and 0 or t < 1.3 and 1 or 0 + 1)
	elseif st == "p3ciska" then local co = ({ 1.15, 1, .9 })[w.fazaB or 1] local e = t % co return e < .16 and s("miota", 0) or e < .55 and s("ciska", 0) or s("ciska", 1)
	elseif st == "p3skok" then return t < .3 and s("tupie", 0) or s("napiera", 0)
	elseif st == "p3napiera" then return s("napiera", 1 + floor(t * 5) % 2)
	elseif st == "p3hustawka" then return s("zjezdza", floor(t * 10) % 2)
	elseif st == "p3lezy" then return s("przew", floor(t * 7) % 4)
	elseif st == "p3rozk" then return s("zegarek", floor(t * 4) % 2)
	elseif st == "p3wdech" then return s("ryczy", floor(t * 16) % 2)
	elseif st == "p3salwa" then return s("ciska", t > .15 and (t - .15) % .42 < .22 and 1 or 0)
	elseif st == "p3kich" then local e = (t - .3) % .5 return t < 1.8 and s(e < .3 and "miota" or "ryczy", e < .3 and 2 or 0) or s("oglusz", floor(t * 5) % 4)
	elseif st == "p3siad" or st == "oglusz" then return s("oglusz", floor(t * 5) % 4)
	elseif st == "ryczy" then return s("ryczy", floor(t * 10) % 2) end
	return s("stoi", floor(czas * 4) % 4)
end
function Bo.zadania(l, duszek)
	for r = 0, 15 do for _, q in ILE do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`p3tus{q[1]}{r}{f}`, W.tus, r * 22.5, q[1], f) end) end end end
	for r = 0, 7 do for f = 0, 2 do table.insert(l, function() duszek(`p3obrz{r}{f}`, W.obrzeze, r * 22.5, f) end) end end
	for r = 0, 15 do for f = 0, 2 do for k = 0, f == 0 and 1 or 0 do table.insert(l, function() duszek(`p3eks{r}{f}{k}`, W.ekspres, r * 22.5, f, k) end) end end end
end

-- ---------- wejście: nadjeżdża na malutkiej drezynie, pompuje jak szalony, drezyna rozpada się pod nim, a cała obrotnica się chwieje ----------
Bo.SCENKA = { dl = 5.4, im = 3.8, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y = "scena", 45, 0, w.dx, w.dy
	if t < 1.9 then
		local e = 1 - (1 - t / 1.9) ^ 1.6
		w.x, w.y = w.dx - (1 - e) * 11, w.dy - (1 - e) * 11 w.rot, w.an, w.fr = 135, "pompuje", floor(t * 11) % 4 w.z = abs(sin(t * 13)) * .1
		if N.raz("t" .. floor(t / .24)) then G.dzwiek("g_drzewo", .5, 1.6) G.dzwiek("rzmetal", .4, 1.2) N.pyl(w.x, w.y, 1.2, 4, PYL, 4) end
		if N.raz("gw") then G.dzwiek("g_p3gwizd", 1, 1.2) end
	elseif t < 2.4 then w.rot, w.an, w.fr = 45, "pompuje", 1 w.x = w.dx + sin(t * 70) * .09 if N.raz("st") then G.dzwiek("g_drzewo", 1, .7) end
	elseif t < 2.9 then local e = (t - 2.4) / .5 w.z = sin(e * pi) * 2.2 w.an, w.fr = "napiera", 0 if N.raz("bum") then G.dzwiek("rozbicie", 1.2, .8) G.dzwiek("drewno", 1, .7) G.wstrzas(5) N.pyl(w.x, w.y, 2, 34, DRE, 9) end
	elseif t < 3.6 then w.an, w.fr = "tupie", 1 if N.raz("lad") then G.dzwiek("wielkie", 1.3, .6) G.wstrzas(10) N.pyl(w.x, w.y, 3, 30, PYL, 9) G.krag(w.x, w.y, 6, .5, cPAP) end
	elseif t < 4.3 then w.an, w.fr = "zegarek", floor(t * 5) % 2 if N.raz("zeg") then G.dzwiek("g_dzwon", .7, 2) end
	else w.an, w.fr = "ryczy", floor(t * 10) % 2 if N.raz("ryk") then G.dzwiek("g_p3slon", 1.4, .8) G.dzwiek("g_p3gwizd", .9, .8) G.wstrzas(7) N.pyl(w.x, w.y, 3, 26, PARA, 8) G.krag(w.x, w.y, 7, .5, cZL) end end
end }
-- ---------- pokonany: kręci się jak bąk, siada, przewraca się na grzbiet, a na brzuchu ląduje mu skrzynia z tabliczką ostatniej stacji ----------
Bo.PADA = { dl = 5, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y = "scena", 45, 0, w.sx, w.sy
	if t < 1.5 then w.an, w.fr = "oglusz", floor(t * 8) % 4 w.rot = 45 + (1 - (1 - t / 1.5) ^ 2) * 720 if N.raz("a" .. floor(t / .3)) then G.dzwiek("g_p3slon", .7, 1.5 - t * .4) end
	elseif t < 1.9 then w.an, w.fr = "napiera", 0 w.z = sin((t - 1.5) / .4 * pi) * 1.1 if N.raz("b") then G.dzwiek("g_wdech", 1, .8) end
	elseif t < 3 then w.an, w.fr = "przew", floor(t * 6) % 4 if N.raz("c") then G.dzwiek("wielkie", 1.3, .6) G.dzwiek("cialo", 1.1, .6) G.wstrzas(11) N.pyl(w.x, w.y, 3, 34, PYL, 9) end
	else w.an, w.fr = "koniec", floor(t * 2) % 2 if N.raz("d") then G.dzwiek("drewno", 1.2, .8) G.dzwiek("cialo", 1, .8) G.dzwiek("g_dzwon", .9, 1.4) G.wstrzas(5) N.pyl(w.x, w.y, 1.6, 18, DRE, 7) end if t > 3.7 and N.raz("e") then G.dzwiek("g_p3gwizd", .7, .6) N.pyl(w.x, w.y, 1.4, 10, PARA, 5) end end
end }
return Bo
