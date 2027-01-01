--!native
--!optimize 2
-- SIR SPITSALOT, wielbłąd rycerz. Walka, wejście na arenę i śmierć; wygląd jest w Pus1p1c.luau.
-- Od początku: glut, który odbija się raz od ziemi, wąż strażacki (woda robi błoto, a błoto zasycha w murki), siadanie zadem i toboły. Od 66% życia: wielkie kichnięcie. Od 33%: zamek z piasku.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Pus1p1c)
local Bo = { T = {}, RU = {}, POC = W.POC, W = W }
local sin, cos, abs, pi, max, min, floor, sqrt, rad, deg = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.rad, math.deg
local g = Random.new()
local PIA, PIJ, PIC = PAL.p1wydma, PAL.p1wydmaj, PAL.p1wydmac
local PYL = { PIA, PIJ, PIC, PAL.p1cien }
local WODA = { PAL.p2woda, PAL.p2wodaj, PAL.papier }
local SLUZ = { PAL.p1slina, PAL.p1slinaj, PAL.p1slinac }
local BLO = { PAL.p1mok, PAL.p1mokc, PAL.pskala }
Bo.T = {
	p1sir = { n = "SIR SPITSALOT", hp = 98000, bije = 2.05, exp = 260, zl = { 380, 520 }, r = 2, wys = 7, pas = 9.4, prog = 34, hoj = 6, od = 34, odr = 0, panc = 26, zyw = 20, boss = true, dud = true, kol = { PAL.p1sir, PAL.pindygoj, PAL.papier, PAL.stal } },
	p1baszta = { n = "SANDCASTLE", hp = 260, exp = 0, zl = { 0, 0 }, r = 1.25, wys = 2.6, pas = 3, prog = 99, hoj = 0, od = 60, go = 90, re = 0, odr = 0, stoi = true, kol = { PIA, PIJ, PIC } },
}
Bo.STANY = { "p1plu", "p1plud", "p1pije", "p1leje", "p1zalany", "p1tylem", "p1siedzi", "p1trzesie", "p1apsik", "p1zadek", "p1buduje", "p1wzamku", "p1gruz" }
local ZAS, PADA_ = 17, 5.6 -- zasięg węża, z jak bliska rozbryzg od murka zalewa hełm
local SCHN, PEKA = 1.9, .45 -- po ilu sekundach błoto twardnieje, ile się kruszy
local FALA_V, FALA_R = 9.5, 13
local function kat(x, y) return deg(math.atan2(x, -y)) end
local function sz16(r) return floor(r / 22.5 + .5) % 16 end
local Be_, G_, kot_ = nil, nil, nil
local function stoiMur(p) return p.typ == "p1mur" and p.t > SCHN and p.t < p.dl - PEKA end
local function pysk(w) local u, v = G_.kier(w.rot) return w.x + u * 3.4, w.y + v * 3.4 end
-- jak daleko od środka bossa sięga woda, zanim trafi w murek; oddaje też murek
local function dokad(w)
	local u, v = G_.kier(w.rot)
	local n, mur = ZAS, nil
	for _, p in Be_.poc do
		if stoiMur(p) then
			local x, y = p.x - w.x, p.y - w.y local a, b = x * u + y * v, abs(x * v - y * u)
			if a > 2.6 and a < n and b < 1.75 then n, mur = a, p end
		end
	end
	return n, mur
end
Bo.dokad = dokad
local function kruszy(p, w) if p.t < p.dl - PEKA then p.t = max(p.t, p.dl - PEKA) end end
local niesie = 0
-- murki, błoto, strumień i fala: każdy gracz liczy to dla swojego kotka
function Bo.krok(dt)
	if not Be_ then return end
	local boss = nil
	for _, w in G_.wrogowie do if w.typ == "p1sir" and w.hp > 0 then boss = w end end
	-- fala po klapnięciu kruszy murki po drodze
	if boss and boss.stan == "p1siedzi" then
		local r = 0 for _, f in Be_.fale do if f.kto == boss then r = f.r end end
		for _, p in Be_.poc do if p.typ == "p1mur" and p.t > SCHN and (p.x - boss.x) ^ 2 + (p.y - boss.y) ^ 2 < r * r then kruszy(p) end end
	end
	local ja = G_.kot or kot_
	if ja.hp <= 0 or ja.scena then return end
	if boss and boss.stan == "p1leje" then
		local n = dokad(boss)
		local a = rad(boss.rot - 90)
		for _, q in Be_.prom do if q.kto == boss then q.a, q.za, q.x, q.y = a, n, boss.x, boss.y end end
		-- woda spycha
		local u, v = G_.kier(boss.rot) local x, y = ja.x - boss.x, ja.y - boss.y
		local d, b = x * u + y * v, abs(x * v - y * u)
		if d > 2 and d < n and b < 1.3 and ja.zz < .9 and ja.anim ~= "zryw" and boss.t > .55 then G_.rusz(ja, u * 8.6 * dt, v * 8.6 * dt) if g:NextNumber() < dt * 20 then G_.kostka(ja.x, ja.y, 1, WODA[g:NextInteger(1, 3)], 5) end end
	end
	if ja.zz > .6 then return end
	for _, p in Be_.poc do
		if p.typ == "p1mur" and p.t < p.dl - .2 then
			local x, y = ja.x - p.x, ja.y - p.y
			if p.t < SCHN then
				-- w błocie grzęźnie
				if x * x + y * y < 3.2 and ja.anim ~= "zryw" then G_.rusz(ja, -(ja.vx or 0) * .42 * dt, -(ja.vy or 0) * .42 * dt) end
			else
				-- murek: prostokąt w poprzek strumienia
				local u, v = G_.kier(p.X or 0) local a, b = x * u + y * v, x * v - y * u
				local pa, pb = .95 - abs(a), 1.95 - abs(b)
				if pa > 0 and pb > 0 then
					local k = min(10 * dt, min(pa, pb))
					if pa < pb then local s = a < 0 and -1 or 1 G_.rusz(ja, u * s * k, v * s * k) else local s = b < 0 and -1 or 1 G_.rusz(ja, v * s * k, -u * s * k) end
				end
			end
		end
	end
	-- baszty też nie przepuszczają
	for _, w in G_.wrogowie do
		if w.typ == "p1baszta" and w.hp > 0 then
			local x, y = ja.x - w.x, ja.y - w.y local d = sqrt(x * x + y * y)
			if d < 1.7 and d > .05 then local v = min(10 * dt, 1.7 - d) G_.rusz(ja, x / d * v, y / d * v) end
		end
	end
end
local cMOK, cMOC, cWOD, cWOJ, cSLU = R.u32(R.hx(PAL.p1mok)), R.u32(R.hx(PAL.p1mokc)), R.u32(R.hx(PAL.p2woda)), R.u32(R.hx(PAL.p2wodaj)), R.u32(R.hx(PAL.p1slina))
function Bo.podloga(ekran, O)
	if not Be_ then return end
	for _, p in Be_.poc do
		if p.typ == "p1mur" then
			-- mokra plama, która jaśnieje, gdy schnie
			local X, Y = ekran(p.x, p.y) local r = 2.1 * min(1, p.t * 4)
			if p.t < SCHN then O.krag(X, Y, r, 1, cMOK) O.krag(X, Y, r * .6, .99, cMOC) O.luk(X, Y, 0, 180 * p.t / SCHN, r - .1, r + .25, 1, cWOJ)
			elseif p.t < p.dl - .2 then O.krag(X, Y, 2, .6, cMOK) end
		elseif p.typ == "p1odbitka" and p.t < p.dl then
			-- dokąd poleci odbity glut
			local X, Y = ekran(p.x, p.y) local d = sqrt((p.X - p.x) ^ 2 + (p.Y - p.y) ^ 2) O.tor(X, Y, kat(p.X - p.x, p.Y - p.y), .8, d, .35, .99, cSLU)
		end
	end
	for _, w in G_.wrogowie do
		if w.typ == "p1sir" and w.hp > 0 and (w.stan == "p1pije" or w.stan == "p1buduje") then
			local x, y = pysk(w) local X, Y = ekran(x, y) local r = 1 + min(2, w.t * 1.6) + sin(w.t * 16) * .15
			O.krag(X, Y, r, 1, cWOD) O.krag(X, Y, r * (1 - w.t * 1.4 % 1), 0, cWOJ)
		end
	end
end
function Bo.cialo(dodaj, duszek, czas)
	if not Be_ then return end
	for _, p in Be_.poc do
		if p.typ == "p1mur" then
			if p.t > SCHN - .35 then local r, s = sz16(p.X or 0) % 8, p.t < SCHN and 0 or p.t < p.dl - PEKA and 1 or 2 dodaj(duszek(`p1mur{r}{s}`, W.mur, r * 22.5, s), p, p.t > p.dl - .2 and -(p.t - p.dl + .2) * 6 or 0) end
		elseif p.typ == "p1odbitka" then
			local e = min(1, p.t / p.dl) local f = floor(czas * 14) % 8
			dodaj(duszek("bep1glut" .. f, W.POC.p1glut, f), { x = p.x + (p.X - p.x) * e, y = p.y + (p.Y - p.y) * e }, .2 + sin(e * pi) * 3)
		elseif p.typ == "p1pak" then
			local f = p.t > p.dl - .8 and 1 + floor(p.t * 16) % 2 or 0 dodaj(duszek(`p1pak{p.r or 0}{f}`, W.pak, p.r or 0, f), p, 0)
		end
	end
	for _, w in G_.wrogowie do
		if w.typ == "p1sir" and w.hp > 0 and w.stan == "p1leje" and w.t > .35 then
			local n, mur = dokad(w)
			local u, v = G_.kier(w.rot)
			local zasieg = min(n, 2.4 + (w.t - .35) * 34)
			local q = 2.4 + czas * 16 % 1
			while q < zasieg do
				local k = q < 5 and 0 or q < 9 and 1 or 2 local f = floor(czas * 12 + q) % 4
				local z = q < 6 and 3.6 * (1 - ((q - 2.4) / 3.6) ^ 2) + .5 or .5 + sin(q * 2 - czas * 18) * .18
				local b = sin(q * 1.7 - czas * 14) * .22
				dodaj(duszek(`p1woda{k}{f}`, W.woda, k, f), { x = w.x + u * q + v * b, y = w.y + v * q - u * b }, z)
				q += 1
			end
			local f = floor(czas * 14) % 4 dodaj(duszek("p1woda3" .. f, W.woda, 3, f), { x = w.x + u * (zasieg - .6), y = w.y + v * (zasieg - .6) }, .4) dodaj(duszek("p1woda3" .. (f + 2) % 4, W.woda, 3, (f + 2) % 4), { x = w.x + u * (zasieg - .2) + v * .7, y = w.y + v * (zasieg - .2) - u * .7 }, mur and 1.4 or .2)
		end
	end
end
function Bo.czysc() niesie = 0 end

-- ---------- walka ----------
local RU = Bo.RU
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	Be_, G_, kot_ = Be, G, kot
	local obrot, gonKota, nowyStan, sila, los, sypnij, przywolaj = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij, N.przywolaj
	local function mozg(w) local m = w.wol if type(m) ~= "table" then m = { nr = 0 } w.wol = m end return m end
	local function w2(x, y, a, r) local u, v = G.kier(a) return x + u * r, y + v * r end
	local function naArenie(w, r, x, y) local a, b = x - w.dx, y - w.dy local d = sqrt(a * a + b * b) if d > r then x, y = w.dx + a * r / d, w.dy + b * r / d end return G.wolne(x, y) end
	local function stan(w, s) w.bum = nil nowyStan(w, s) end
	local function kasuj(w, typ) for _, v in G.wrogowie do if v.pan == w and v.hp > 0 and v.typ == typ then if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 sypnij(v.x, v.y, 1.2, 14, PYL, 6) end end end
	local function ile(w, typ) local n = 0 for _, v in G.wrogowie do if v.pan == w and v.hp > 0 and v.typ == typ then n += 1 end end return n end

	local ATAK, ZACZNIJ = {}, {}
	-- ---------- wybór ----------
	local function wybierz(w, fa)
		local m = mozg(w)
		if m.nast then local n = m.nast m.nast = nil return n end
		m.nr += 1
		if m.nr % 2 == 1 then return "p1plu" end
		if m.nr == 2 then m.ost = "p1pije" return "p1pije" end
		local l = {}
		local function daj(n, q) if m.ost ~= n and m.ost2 ~= n then for _ = 1, q do table.insert(l, n) end end end
		daj("p1pije", 4) daj("p1tylem", 3) daj("p1trzesie", 3)
		if fa > 1 then daj("p1apsik", 4) end
		if fa > 2 then daj("p1buduje", 5) end
		local n = l[g:NextInteger(1, #l)]
		m.ost2, m.ost = m.ost, n
		return n
	end
	local function dalej(w, zw) mozg(w).czeka = zw stan(w, "stoi") end

	-- ---------- 1. zwykły atak: glut leci łukiem, plaska i odbija się jeszcze raz ----------
	function ZACZNIJ.p1plu(w, fa) mozg(w).plu = fa stan(w, "p1plu") end
	local function pluj(w, X, Y, fa, moc)
		local a = G.kat(X - w.x, Y - w.y) local x, y = w2(w.x, w.y, a, 3.4)
		table.insert(poc, { typ = "p1glut", x = x, y = y, z = 4.5, X0 = x, Y0 = y, X = X, Y = Y, t = 0, dl = .78 })
		Be.strefa(X, Y, 1.9, .78, sila(w, 18, 22) * moc, w, function(u, v)
			sypnij(u, v, 1.4, 10, SLUZ, 6) G.dzwiek("g_p1plask", .9, 1) G.wstrzas(2)
			local x2, y2 = naArenie(w, 17, w2(u, v, a, 4.6))
			table.insert(poc, { typ = "p1odbitka", x = u, y = v, z = 0, X = x2, Y = y2, t = 0, dl = .58, stoi = true, dmg = 0, kto = w })
			Be.strefa(x2, y2, 2.4, .58, sila(w, 22, 27) * moc, w, function(p, q)
				sypnij(p, q, 2, 18, SLUZ, 8) G.dzwiek("g_p1plask", 1.1, .75) G.wstrzas(4)
				Be.kaluza(p, q, 1.7, 3.2, { dmg = sila(w, 6, 8), ef = "lep", kolor = cSLU })
			end)
		end)
		G.dzwiek("g_p1ptui", 1, 1)
	end
	function ATAK.p1plu(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if w.t < .5 then obrot(w, G.cel(w, dx, dy), 340 * dt) elseif not w.bum then
			w.bum = true
			pluj(w, kot.x + G.zx(w, .6), kot.y + G.zy(w, .6), fa, 1) sypnij(w.x, w.y, 1, 3, SLUZ, 4)
		end
		if w.t > .92 then m.plu -= 1 if m.plu > 0 then stan(w, "p1plu") else stan(w, "p1plud") end end
	end
	-- dyszy z wargą na wierzchu
	function ATAK.p1plud(w, dt, dx, dy, d, fa) obrot(w, G.cel(w, dx, dy), 90 * dt) if w.t > ({ 1.25, 1.1, .9 })[fa] then dalej(w, .3) end end

	-- ---------- 2. wąż strażacki: nabiera wody w garby i leje; mokre miejsca zasychają w murki ----------
	function ZACZNIJ.p1pije(w, fa) stan(w, "p1pije") end
	function ATAK.p1pije(w, dt, dx, dy, d, fa)
		if not w.bum then w.bum = true w.rot = G.cel(w, dx, dy) G.dzwiek("g_p1siorb", 1.2, .8) end
		if g:NextNumber() < dt * 26 then local x, y = pysk(w) G.kostka(x + los(-1, 1), y + los(-1, 1), .2, WODA[g:NextInteger(1, 3)], 5) end
		if w.t > 1.35 then obrot(w, G.cel(w, dx, dy), 160 * dt) end
		if w.t > ({ 1.8, 1.6, 1.45 })[fa] then stan(w, "p1leje") w.ileS = 0 end
	end
	local function bloto(w)
		-- plama wypada tam, gdzie leje: raczej przy kotku, ale nie na innej plamie
		local d = sqrt((kot.x - w.x) ^ 2 + (kot.y - w.y) ^ 2) local n = dokad(w)
		for _, r in { los(-2, 1), los(1, 3), los(-4.5, -2), los(3, 5) } do
			local q = max(5, min(n - 1.6, 14, d + r)) local x, y = w2(w.x, w.y, w.rot, q)
			local ok = q < n and not G.wysokie(x, y) and (x - w.dx) ^ 2 + (y - w.dy) ^ 2 < 340
			local ile_, st = 0, nil
			for _, p in poc do if p.typ == "p1mur" and p.t < p.dl - PEKA then ile_ += 1 if not st or p.t > st.t then st = p end if (p.x - x) ^ 2 + (p.y - y) ^ 2 < 8.4 then ok = false end end end
			if ok then
				if ile_ > 8 and st then kruszy(st) end
				table.insert(poc, { typ = "p1mur", x = x, y = y, z = 0, X = floor(w.rot * 10) / 10, Y = 0, t = 0, dl = 15, stoi = true, dmg = 0, kto = w })
				return
			end
		end
	end
	function ATAK.p1leje(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		local dl = ({ 4.2, 4.8, 5.2 })[fa]
		if not w.bum then
			w.bum = true w.ileS = 0 m.zal = 0 m.skr = 0 m.ero = 0
			Be.promien({ x = w.x, y = w.y, a = rad(w.rot - 90), da = 0, od = 2.6, za = ZAS, uprz = .4, dl = dl - .4, sz = .95, dmg = sila(w, 15, 19), kto = w, ciag = -7, kol = 1 })
			G.dzwiek("g_p1waz", 1.3, 1)
		end
		-- goni kotka powoli: z bliska da się obiec, z daleka trzeba schować się za murek
		m.skr = min(1, m.skr + dt * 1.6) obrot(w, G.cel(w, dx, dy), ({ 40, 48, 56 })[fa] * m.skr * dt)
		if g:NextNumber() < dt * 3 then G.wstrzas(1) end
		if w.t > .7 + w.ileS * ({ .52, .46, .4 })[fa] and w.t < dl - .3 then w.ileS += 1 bloto(w) end
		local n, mur = dokad(w)
		if mur then
			if g:NextNumber() < dt * 30 then sypnij(mur.x, mur.y, .8, 1, WODA, 7) end
			if n < PADA_ then m.zal += dt if m.zal > .7 then
				-- odbiło się prosto w hełm
				for i = #Be.prom, 1, -1 do if Be.prom[i].kto == w then table.remove(Be.prom, i) end end
				kruszy(mur) sypnij(w.x, w.y, 2.4, 30, WODA, 9) G.dzwiek("g_p1chlup", 1.3, .8) G.dzwiek("rzmetal", 1, .7) G.wstrzas(6) stan(w, "p1zalany") return
			end else m.ero += dt if m.ero > 1.5 then m.ero = 0 kruszy(mur) G.dzwiek("rozpad", .7, .8) end end
		else m.ero = 0 end
		if w.t > dl then stan(w, "p1plud") end
	end
	function ATAK.p1zalany(w, dt, dx, dy, d, fa)
		local n = floor(w.t / .6) if n ~= w.bum then w.bum = n G.dzwiek("g_babelki", .8, .9 + n % 2 * .2) sypnij(w.x, w.y, 1.4, 4, WODA, 5) end
		if w.t > ({ 4, 3.6, 3.2 })[fa] then G.dzwiek("g_p1ptui", 1, .7) sypnij(w.x, w.y, 2, 16, WODA, 8) dalej(w, .4) end
	end

	-- ---------- 3. siada: odwraca się zadem, cofa i klapie; fala kruszy murki ----------
	function ZACZNIJ.p1tylem(w, fa) mozg(w).sia = ({ 1, 2, 3 })[fa] stan(w, "p1tylem") end
	function ATAK.p1tylem(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		local prz = ({ 1.05, .95, .85 })[fa]
		obrot(w, G.cel(w, dx, dy) + 180, w.t < .5 and 520 * dt or 0)
		if w.t < .5 then local u, v = G.kier(w.rot) if d > 3 then G.rusz(w, -u * 5 * dt, -v * 5 * dt) end
		elseif not w.bum then
			w.bum = true
			local X, Y = naArenie(w, 16, kot.x + G.zx(w, .7), kot.y + G.zy(w, .7))
			local a, b = X - w.x, Y - w.y local r = sqrt(a * a + b * b) if r > 8 then X, Y = w.x + a / r * 8, w.y + b / r * 8 end
			m.x0, m.y0, m.cx, m.cy, m.prz = w.x, w.y, X, Y, prz
			Be.strefa(X, Y, 3.5, prz, sila(w, 32, 38), w, function(x, y)
				sypnij(x, y, 3, 34, PYL, 10) G.dzwiek("wielkie", 1.1, .6) G.dzwiek("g_p1pierd", 1, .8) G.wstrzas(9)
				Be.fala(x, y, 2, FALA_R, FALA_V, sila(w, 20, 25), w)
				w.z = 0 stan(w, "p1siedzi")
			end)
			G.dzwiek("g_p1wiel", 1, 1.2)
		else
			local e = min(1, max(0, (w.t - .5 - m.prz + .42) / .42)) w.x, w.y = m.x0 + (m.cx - m.x0) * e, m.y0 + (m.cy - m.y0) * e w.z = sin(e * pi) * 2
			if w.t > m.prz + .8 then w.z = 0 stan(w, "p1siedzi") end
		end
	end
	function ATAK.p1siedzi(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.z = 0
		if m.sia > 1 then if w.t > .75 then m.sia -= 1 stan(w, "p1tylem") end elseif w.t > ({ 2.4, 2.2, 1.9 })[fa] then dalej(w, .2) end
	end

	-- ---------- 4. gubi toboły: spadają, dygoczą i strzelają zawartością na cztery strony ----------
	function ZACZNIJ.p1trzesie(w, fa) stan(w, "p1trzesie") end
	local TYPY = { "p1tobl", "p1toblb", "p1toblc" }
	function ATAK.p1trzesie(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if not w.bum then w.bum = 0 w.ileS = 0 m.ob = los(0, 360) G.dzwiek("g_p1wiel", 1, 1.35) G.dzwiek("rzmetal", .8, 1.2) end
		local n = 4 + fa
		if w.ileS < n and w.t > .45 + w.ileS * .13 then
			w.ileS += 1 local i = w.ileS
			local X, Y
			if i == 1 then X, Y = naArenie(w, 16, kot.x + G.zx(w, .7), kot.y + G.zy(w, .7)) else X, Y = naArenie(w, 16, w2(kot.x, kot.y, m.ob + i * 137, 3.6 + i % 3 * 2.2)) end
			local wz = g:NextInteger(0, 2)
			table.insert(poc, { typ = TYPY[wz + 1], x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .95 }) G.dzwiek("rzut", .6, .8)
			local zywy = fa > 1 and i == n and ile(w, "p1tobol") < 2
			Be.strefa(X, Y, 1.7, .95, sila(w, 18, 22), w, function(x, y)
				sypnij(x, y, 1.2, 8, PYL, 5) G.dzwiek("cialo", .8, 1.2) G.wstrzas(2)
				if zywy then local v = przywolaj(w, 1, "p1tobol") if v then v.x, v.y, v.dx, v.dy, v.jalowy = x, y, x, y, true end return end
				local a = i * 45 % 90 + los(-8, 8)
				table.insert(poc, { typ = "p1pak", x = x, y = y, z = 0, r = wz, t = 0, dl = 1.05, stoi = true, dmg = 0, kto = w })
				local dmg = sila(w, 17, 21)
				for q = 0, 1 do
					local x0, y0 = w2(x, y, a + q * 90, -5.6)
					Be.pas(x0, y0, a + q * 90, 11.2, .62, 1.05, dmg, w, q == 0 and function()
						G.dzwiek("g_p1brzek", .9, los(.9, 1.2)) sypnij(x, y, 1, 10, { PAL.zloto, PAL.czer, PAL.pturkus, PAL.skora }, 9)
						for k = 0, 3 do local u, v = G.kier(a + k * 90) table.insert(poc, { typ = k % 2 == 0 and "p1czaj" or "p1sand", x = x, y = y, z = .8, vx = u * 15, vy = v * 15, t = 0, dl = .36, r = 0, przez = true, dmg = 0, kto = w }) end
					end or nil)
				end
			end)
		end
		if w.t > .45 + n * .13 + 1.7 then w.ileS = nil dalej(w, .5) end
	end

	-- ---------- 5. od 66%: a… a… psik! trzy kichnięcia, każde dalej od poprzedniego, a jego odrzuca do tyłu ----------
	local PS = { { 6.5, 40, .72 }, { 10, 34, .72 }, { 16, 30, 1.1 } }
	function ZACZNIJ.p1apsik(w, fa) mozg(w).ps = 1 stan(w, "p1apsik") end
	function ATAK.p1apsik(w, dt, dx, dy, d, fa)
		local m = mozg(w) local q = PS[m.ps]
		if not w.bum then
			w.bum = 1 w.rot = G.cel(w, dx, dy) w.ileS = m.ps
			G.dzwiek("g_wdech", .8 + m.ps * .2, 1.3 - m.ps * .15)
			Be.stozek(w.x, w.y, w.rot, q[2], q[1], q[3], m.ps == 3 and sila(w, 34, 40) or sila(w, 19, 24), w, function(X, Y)
				G.dzwiek("g_p1psik", 1 + m.ps * .15, 1.25 - m.ps * .15) G.wstrzas(2 + m.ps * 2)
				for i = 1, 5 + m.ps * 3 do local x, y = w2(X, Y, w.rot + los(-q[2], q[2]) * .8, los(2.5, q[1])) sypnij(x, y, .7, 2, i % 2 == 0 and SLUZ or PYL, 8) end
				for _, p in poc do if stoiMur(p) then local x, y = p.x - X, p.y - Y if sqrt(x * x + y * y) < q[1] and abs((G.kat(x, y) - w.rot + 180) % 360 - 180) < q[2] then kruszy(p) end end end
			end)
		end
		if w.t > q[3] then
			-- odrzut
			local v = (w.t - q[3]) / .3 if v < 1 then local u, s = G.kier(w.rot) local x, y = w.x, w.y G.rusz(w, -u * (6 + m.ps * 4) * (1 - v) * dt, -s * (6 + m.ps * 4) * (1 - v) * dt) end
			if w.t > q[3] + .36 then if m.ps < 3 then m.ps += 1 stan(w, "p1apsik") else stan(w, "p1zadek") G.dzwiek("cialo", 1, .6) sypnij(w.x, w.y, 2, 16, PYL, 6) end end
		end
	end
	function ATAK.p1zadek(w, dt, dx, dy, d, fa) if w.t > 2.4 then dalej(w, .2) end end

	-- ---------- 6. od 33%: buduje dookoła siebie zamek z piasku i pluje zza murów; rozwalony zamek przysypuje go piaskiem ----------
	function ZACZNIJ.p1buduje(w, fa) stan(w, "p1buduje") end
	function ATAK.p1buduje(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if not w.bum then w.bum = 0 m.os = los(0, 60) w.rot = G.cel(w, dx, dy) G.dzwiek("g_p1siorb", 1.2, .9) kasuj(w, "p1baszta") Be.strefa(w.x, w.y, 4.6, 1.5, sila(w, 20, 25), w) end
		if g:NextNumber() < dt * 40 then local x, y = w2(w.x, w.y, los(0, 360), los(3, 4.6)) G.kostka(x, y, .2, g:NextNumber() < .5 and PIC or PAL.p1mok, 6) end
		if w.t > 1.5 then
			for i = 0, 5 do local v = przywolaj(w, 1, "p1baszta") if v then local x, y = w2(w.x, w.y, m.os + i * 60, 3.7) v.x, v.y, v.dx, v.dy, v.jalowy, v.fala_, v.rot = x, y, x, y, true, i, i * 60 sypnij(x, y, 1.4, 12, PYL, 7) end end
			G.dzwiek("wielkie", 1, .7) G.dzwiek("grzeb", 1, .6) G.wstrzas(7) stan(w, "p1wzamku") w.ileS = 0
		end
	end
	function ATAK.p1wzamku(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		-- salwa: jeden glut w kotka, dwa w bok
		if w.t > .9 + w.ileS * 1.7 and w.t < 9.6 then
			w.ileS += 1 local a = G.cel(w, dx, dy)
			pluj(w, kot.x + G.zx(w, .7), kot.y + G.zy(w, .7), fa, 1)
			for _, q in { -1, 1 } do local x, y = naArenie(w, 17, w2(w.x, w.y, a + q * los(65, 125), los(7.5, 9))) pluj(w, x, y, fa, .9) end
		end
		local n = ile(w, "p1baszta")
		if n <= 3 then
			-- zamek runął mu na głowę
			kasuj(w, "p1baszta") for i = 0, 5 do local x, y = w2(w.x, w.y, m.os + i * 60, 2.4) sypnij(x, y, 1.8, 12, PYL, 8) end
			G.dzwiek("g_drzewopada", 1, .8) G.dzwiek("wielkie", 1, .5) G.wstrzas(9) stan(w, "p1gruz")
		elseif w.t > 10.4 then
			-- sam go rozsadza
			local dmg = sila(w, 20, 25) kasuj(w, "p1baszta")
			for i = 0, 11 do local u, v = G.kier(m.os + i * 30) table.insert(poc, { typ = "p1kula", x = w.x + u * 4, y = w.y + v * 4, z = .8, vx = u * 9, vy = v * 9, t = 0, dl = 1.7, r = .85, dmg = dmg, kto = w }) end
			G.dzwiek("wybuch", 1, .7) G.wstrzas(8) dalej(w, .8)
		end
	end
	function ATAK.p1gruz(w, dt, dx, dy, d, fa) if g:NextNumber() < dt * 5 then sypnij(w.x, w.y, 2, 1, PYL, 3) end if w.t > 4 then dalej(w, .3) end end

	-- ---------- ryk między fazami ----------
	function ATAK.ryczy(w, dt, dx, dy, d, fa)
		if not w.bum and w.t > .35 then w.bum = true G.dzwiek("g_p1wiel", 1.4, .7) G.wstrzas(8) sypnij(w.x, w.y, 3, 26, PYL, 9) Be.ciag(w.x, w.y, 10, -11, .5, w) end
		if w.t > 1.5 then dalej(w, .1) end
	end
	-- tych stanów nie wolno przerwać rykiem
	local CZEKA = { p1leje = true, p1pije = true, p1tylem = true, p1siedzi = true, p1apsik = true, p1trzesie = true, p1buduje = true, p1wzamku = true, p1gruz = true, p1zalany = true }
	function RU.p1sir(w, dt, dx, dy, d, gon)
		w.t += dt
		local m = mozg(w)
		local fa = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if fa ~= (w.fazaB or 1) and not CZEKA[w.stan] then
			w.fazaB = fa w.ileS = nil m.nast = fa == 2 and "p1apsik" or "p1buduje" m.ost = m.nast w.z = 0 stan(w, "ryczy") return
		end
		fa = w.fazaB or 1
		local f = ATAK[w.stan]
		if f then f(w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		-- między atakami podchodzi dumnym krokiem
		m.czeka = (m.czeka or .5) - dt
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if d > 7 then if w.stan ~= "idzie" then w.stan = "idzie" end gonKota(w, dx, dy, 5.6, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if m.czeka <= 0 then ZACZNIJ[wybierz(w, fa)](w, fa) end
	end
	function RU.p1baszta(w, dt) w.kx, w.ky = 0, 0 w.t += dt end
end

-- ---------- który obrazek ----------
function Bo.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "p1baszta" then local u, f, n = w.hp < w.mhp * .35 and 2 or w.hp < w.mhp * .7 and 1 or 0, floor(czas * 4) % 2, floor((w.rot or 0) / 60 + .5) % 6 return duszek(`p1baszta{n}{u}{f}`, W.baszta, n, u, f) end
	local f4 = floor(czas * 4) % 4
	local function s(an, f) return duszek(`p1sir{an}{r}{f}`, W.sir, r * 22.5, an, f) end
	if st == "scena" then
		if w.an == "pada" then return duszek(`p1sirpada{r}{w.fr}`, W.pada, r * 22.5, w.fr) end
		return s(w.an or "stoi", w.fr or f4)
	elseif st == "idzie" then return s("idzie", floor(w.faza * .5) % 8)
	elseif st == "p1plu" then return s("pluje", t < .24 and 0 or t < .5 and 1 or t < .78 and 2 or 3)
	elseif st == "p1plud" then return s("pluje", 3)
	elseif st == "p1pije" then return s("pije", min(5, floor(t / .28)))
	elseif st == "p1leje" then return s("leje", min(3, floor(t / 1.2)) * 2 + floor(t * 14) % 2)
	elseif st == "p1zalany" then return s("zalany", floor(t * 6) % 4)
	elseif st == "p1tylem" then if (w.z or 0) > .3 then return s("siada", 4) end return s("siada", floor(t * 9) % 4)
	elseif st == "p1siedzi" then return s("siada", t < .22 and 5 or 6 + floor(t * 3) % 2)
	elseif st == "p1trzesie" then local n = floor(t * 13) % 2 return s("trzesie", t < .6 and n or t < 1.7 and 2 + n or 2)
	elseif st == "p1apsik" then local n = w.ileS or 1 local q = n == 3 and 1.1 or .72 if t > q + .14 then return s("apsik", 4) elseif t > q - .04 then return s("apsik", 3) end return s("apsik", min(n - 1, floor(t / q * n)))
	elseif st == "p1zadek" then return t < .4 and s("siada", 5) or s("siada", 6 + floor(t * 3) % 2)
	elseif st == "p1buduje" then return s("pije", floor(t * 7) % 2 + 1)
	elseif st == "p1wzamku" then local e = (t - .9) % 1.7 return s("pluje", t > .5 and (e > 1.4 and 0 or e < .3 and 2) or 3)
	elseif st == "p1gruz" or st == "oglusz" then return s("oglusz", floor(t * 5) % 4)
	elseif st == "ryczy" then return s("ryczy", floor(t * 10) % 2) end
	return s("stoi", t % 2.8 > 2.66 and 4 or f4)
end
function Bo.zadania(l, duszek)
	for r = 0, 15 do
		for _, q in { { "stoi", 5 }, { "idzie", 8 }, { "pluje", 4 }, { "pije", 6 }, { "leje", 8 }, { "siada", 8 }, { "trzesie", 4 }, { "apsik", 5 }, { "zalany", 4 }, { "oglusz", 4 }, { "ryczy", 2 } } do
			for f = 0, q[2] - 1 do table.insert(l, function() duszek(`p1sir{q[1]}{r}{f}`, W.sir, r * 22.5, q[1], f) end) end
		end
	end
	for r = 0, 7 do for s = 0, 2 do table.insert(l, function() duszek(`p1mur{r}{s}`, W.mur, r * 22.5, s) end) end end
	for k = 0, 3 do for f = 0, 3 do table.insert(l, function() duszek(`p1woda{k}{f}`, W.woda, k, f) end) end end
end

-- ---------- wejście: idzie dumnie, kłania się, a przyłbica spada mu na nos ----------
Bo.SCENKA = { dl = 4.8, im = 3, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z = "scena", 45, 0
	if t < 1.5 then
		local e = t / 1.5 w.x, w.y = w.dx - 7 * (1 - e), w.dy + 7 * (1 - e) w.an, w.fr = "idzie", floor(t * 9) % 8
		if N.raz("k" .. floor(t / .36)) then G.dzwiek("krok", .9, .5) G.dzwiek("rzmetal", .4, 1.3) G.wstrzas(1.5) N.pyl(w.x, w.y, 1, 4, PYL, 3) end
	elseif t < 2.3 then w.x, w.y = w.dx, w.dy w.an, w.fr = "klania", min(2, floor((t - 1.5) / .16)) if N.raz("uklon") then G.dzwiek("g_p1wiel", .8, 1.2) end
	elseif t < 2.7 then w.an, w.fr = "klania", 3 if N.raz("brzdek") then G.dzwiek("rzmetal", 1.2, .8) G.dzwiek("uderzenie", .7, 1.5) G.wstrzas(3) end
	elseif t < 3.2 then w.an, w.fr = "trzesie", floor(t * 13) % 2 if N.raz("trz") then G.dzwiek("g_p1brzek", .8, 1) end
	elseif t < 3.6 then w.an, w.fr = "pluje", t < 3.4 and 0 or 1
	elseif t < 4 then
		w.an, w.fr = "pluje", 2
		if N.raz("ptui") then
			G.dzwiek("g_p1ptui", 1.2, .9) N.pyl(w.x + 2, w.y - 2, .8, 10, SLUZ, 7, 4)
			table.insert(G.poc(), { wy = true, typ = "p1glut", x = w.x, y = w.y, z = 4.5, X0 = w.x + 2.4, Y0 = w.y - 2.4, X = w.x + 6.4, Y = w.y - 6.4, t = 0, dl = .7, dmg = 0 })
		end
	else w.an, w.fr = "ryczy", floor(t * 10) % 2 if N.raz("ryk") then N.ryk(w, "g_p1wiel", .7) G.dzwiek("g_p1wiel", 1.4, .7) G.wstrzas(6) end end
end }
-- ---------- pokonany: z garbów tryska cała woda, klęka, a hełm ląduje mu na zadzie ----------
Bo.PADA = { dl = 4.8, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y = "scena", 45, 0, w.sx, w.sy
	if t < 2 then
		w.an, w.fr = "pusty", min(3, floor(t / .5))
		if N.raz("t" .. floor(t / .12)) then
			N.pyl(w.x, w.y, .8, 5, WODA, 6, 5) local n = floor(t / .12) local a = n * 1.7
			if n % 2 == 0 then table.insert(G.poc(), { wy = true, typ = "p1krop", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = w.x + cos(a) * (3 + n % 5), Y = w.y + sin(a) * (3 + n % 5), t = 0, dl = .8, dmg = 0 }) end
		end
		if N.raz("s" .. floor(t / .5)) then G.dzwiek("g_p1balon", 1, 1.1 - t * .2) G.dzwiek("g_p1chlup", .7, 1) end
	else
		local f = t < 2.45 and 0 or t < 3 and 1 or t < 3.7 and 2 or 3
		w.an, w.fr = "pada", f
		if N.raz("p" .. f) then
			if f < 2 then G.dzwiek("cialo", 1, .8 - f * .2) G.wstrzas(4 + f * 2) N.pyl(w.x, w.y, 2.4, 18, PYL, 6) elseif f == 2 then G.dzwiek("wielkie", 1, .55) G.wstrzas(8) N.pyl(w.x, w.y, 3.2, 34, PYL, 9)
			else G.dzwiek("rzmetal", 1.2, .7) G.dzwiek("g_dzwon", .5, 1.6) end
		end
	end
end }
return Bo
