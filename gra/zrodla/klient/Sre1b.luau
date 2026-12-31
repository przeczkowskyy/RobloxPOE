--!native
--!optimize 2
-- SIR LOIN, CHAMPION OF THE GREEN: boss krainy TOURNAMENT GREEN. Wygląd jest w Sre1bm.luau.
-- Zwykły atak: krótko tarczą (odpycha), potem długo mieczem, którego bezpieczny środek jest tuż przy byku. Pomysł: PUBLICZNOŚĆ. Za trafienia i uniki biją brawa, w końcu rzucają puchar prosto na jego głowę; gdy kotek oberwie, lecą pomidory.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = require(script.Parent.Sre1bm)
local B = { POC = M.POC, ILE = M.ILE, SCENKI = {}, RU = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZLO = PAL.papier, PAL.zloto
local g = Random.new()
local PIA, KON, SOK = { PAL.s1pias, PAL.s1dep, PAL.s1piasc }, { PAL.s1czer, PAL.s1nieb, PAL.s1zolt, PAL.s1bial, PAL.s1zie }, { PAL.s1czer, PAL.s1czerj, PAL.s1czerc }
local kot, G, Be, N_ = nil, nil, nil, nil
B.T = { s1byk = { n = "SIR LOIN", boss = true, hp = 265000, bije = 2.4, exp = 500, zl = { 700, 940 }, r = 1.9, wys = 6, pas = 8.2, prog = 40, hoj = 7, od = 36, go = 60, re = 0, glos = { "g_byk", 1, .8 }, odr = 0, panc = 34, zyw = 16, kol = { PAL.s1byk, PAL.s1stal, PAL.s1nieb, PAL.zloto } } }
B.STANY = { "s1tarcza", "s1szpada", "s1topor", "s1kula2", "s1wlecze", "s1fleks", "s1plachta", "s1fala", "s1puchar", "s1lezy", "s1sbyk" }

-- kroki zwykłego ataku: { początek, długość, tarcza czy miecz }
local KR = { { 0, .55, 1 }, { .55, .85, 2 }, { 1.4, .62, 1 }, { 2.02, .8, 2 } }
local ILEK = { 2, 3, 4 }
local function krok_(t) for i = #KR, 1, -1 do if t >= KR[i][1] then return i, t - KR[i][1] end end return 1, 0 end
local CIE = 1.02 -- co ile sekund cięcie na pół areny
local KRE = 5.6 -- ile sekund kręci kulą
local function rKuli(t) return t < .6 and 1.6 + t * 3 or 3.4 + 7 * (.5 - .5 * cos((t - .6) / (KRE - .6) * 4 * pi)) end
local BIEG, SZA = 1.32, .62 -- jedna szarża za płachtą; kiedy rusza
local WYG = M.WYG.s1byk.st
WYG.s1tarcza = function(w) local i, e = krok_(w.t) local k = KR[i] local c = e < k[2] - .16 if k[3] == 1 then return "tarcza", c and 0 or 1 end return "tarcza", c and 2 or 3 end
WYG.s1szpada = function(w) local i = floor(w.t / CIE) local e = w.t - i * CIE local s = (i + floor(w.rot / 90)) % 2 return "szpada", (i % 2 == 0 and 0 or 2) + (e < .84 and 0 or 1) end
WYG.s1topor = function(w) local e = w.t % .66 if type(w.wol) == "table" and w.wol.d and w.wol.d.ile and w.t > w.wol.d.ile * .66 + .1 then return "topor", 2 end return "topor", e < .46 and 0 or 1 end
WYG.s1kula2 = function(w, cz) return "kula", floor(cz * 6) % 2 end
WYG.s1wlecze = function(w, cz) if w.t < .5 then return "kula", floor(cz * 6) % 2 elseif w.t < .72 then return "topor", 1 end return "wlecz", floor(cz * 12) % 2 end
WYG.s1fleks = function(w) return "fleks", floor(w.t / .9) % 4 end
WYG.s1plachta = function(w, cz) local e = w.t < .7 and 0 or (w.t - .7) % BIEG if w.t < .7 or e < SZA then return "grzebie", floor(cz * 5) % 2 end return "szarza", floor(cz * 13) % 4 end
WYG.s1fala = function(w) local e = (w.t - .9) % 2.1 if w.t < .9 then return "tup", 0 end return "tup", e < .5 and 2 or e < 1.02 and 0 or e < 1.5 and 1 or 2 end
WYG.s1puchar = function(w, cz) if w.t < .55 then return "fleks", 0 end return "puchar", floor(cz * 5) % 4 end
WYG.s1lezy = { "pad", 2, tempo = 4 }
WYG.s1sbyk, WYG.ryczy, WYG.oglusz = { "ryczy", 4, tempo = 8 }, { "ryczy", 4, tempo = 8 }, { "oglusz", 4, tempo = 5 }

function B.start(N)
	N_ = N G, kot, Be = N.G, N.kot, N.Be
	local poc, obrot, los, sypnij = N.poc, N.obrot, N.los, N.sypnij
	local cZO, cBI, cCZ = R.u32(R.hx(PAL.s1zolt)), R.u32(R.hx(PAL.s1bial)), R.u32(R.hx(PAL.s1czer))
	local S, Bo = {}, nil
	-- skąd z trybun coś leci
	local function trybuna(w) local a = los(0, 6.28) return w.dx + cos(a) * 20, w.dy + sin(a) * 20 end
	local function rzuc(w, typ, X, Y, dl) local x, y = trybuna(w) local p = { typ = typ, x = x, y = y, z = 4.5, X0 = x, Y0 = y, X = X, Y = Y, t = 0, dl = dl or .9, kto = w, fr = function(q) return floor(q.t * 14) % 8 end } table.insert(poc, p) return p end
	local function roza(w, X, Y, dl) rzuc(w, "s1roz", X, Y, .8) table.insert(poc, { typ = "s1rozl", x = X, y = Y, z = 0, t = -.8, dl = dl or 6, stoi = true, kto = w, fr = function(p) return floor(max(0, p.t) * 6) % 4 end }) end
	local function brawa(w, q, ile) q.ap = min(100, (q.ap or 0) + ile) end

	-- 1. zwykły atak: tarczą krótko i odpycha, mieczem długo, ale nie sięga tuż przy sobie
	function S.s1tarcza(w, dt, dx, dy, d, q, fa)
		local i, e = krok_(w.t) if i > ILEK[fa] or i == ILEK[fa] and e > KR[i][2] + .25 then Bo.wolny(w) return end
		local k = KR[i]
		if e < k[2] - .5 or e < .12 then obrot(w, G.cel(w, dx, dy), 700 * dt)
		elseif Bo.raz(w, "c" .. i) then
			local dl = k[2] - e - .14
			if k[3] == 1 then Be.stozek(w.x, w.y, w.rot, 70, 4.1, dl, Bo.sila(w, 20, 25), w, function() G.dzwiek("g_patelnia", .8, .7) G.dzwiek("uderzenie", .8, .9) G.wstrzas(4) Be.ciag(w.x, w.y, 6.4, -13, .24, w) local x, y = G.kier(w.rot) sypnij(w.x + x * 2.6, w.y + y * 2.6, 1, 12, PIA, 7) end, { od = .4 })
			else Be.stozek(w.x, w.y, w.rot, 78, 9.4, dl, Bo.sila(w, 33, 40), w, function() G.dzwiek("ciecie3", 1.1, .7) G.dzwiek("rzmiecz", .7, .8) G.wstrzas(3) for a = -60, 60, 30 do local x, y = G.kier(w.rot + a) sypnij(w.x + x * 7, w.y + y * 7, .7, 3, PIA, 5) end end, { od = 3.7 }) end
			G.dzwiek(k[3] == 1 and "zryw" or "bron", .7, .8)
		end
		if k[3] == 1 and e > k[2] - .2 and d > 1.6 then local x, y = G.kier(w.rot) G.rusz(w, x * 9 * dt, y * 9 * dt) end
	end
	-- 2. MIECZ OBURĄCZ: tnie raz jedną, raz drugą połowę areny, coraz szybciej się odwracając do kotka
	function S.s1szpada(w, dt, dx, dy, d, q, fa)
		local ile = fa == 1 and 3 or 4 local i = floor(w.t / CIE) local e = w.t - i * CIE
		if i >= ile then Bo.wolny(w) return end
		if Bo.raz(w, "n") and not q.nS then q.nS = true H.napis("SWORD ROUND!", PAL.s1zolt) G.dzwiek("g_miech", .7, 1.6) end
		if i == 0 and e < .2 then obrot(w, G.cel(w, dx, dy), 800 * dt)
		elseif i == 0 and e < .4 or i > 0 and e < .1 then return
		elseif Bo.raz(w, "c" .. i) then
			local s = i % 2 == 0 and 1 or -1
			Be.stozek(w.x, w.y, w.rot + s * 90, 90, 17.5, .86 - e, Bo.sila(w, 29, 36), w, function() G.dzwiek("ciecie3", 1.2, .55) G.dzwiek("g_wiatr", .6, 1.6) G.wstrzas(5) for r = 3, 15, 3 do local x, y = G.kier(w.rot) sypnij(w.x + x * r, w.y + y * r, .6, 3, PIA, 6) end end, { od = .3 }) G.dzwiek("bron", .8, .6)
		end
	end
	-- 3. TOPORY: wielkie topory wbijają się dookoła kotka, a potem każdy przewraca się w jego stronę
	function S.s1topor(w, dt, dx, dy, d, q, fa)
		local ile = fa + 2 q.d.ile = ile local i = floor(w.t / .66) local e = w.t - i * .66
		if Bo.raz(w, "n") then q.d.wb = {} if not q.nT then q.nT = true H.napis("AXE ROUND!", PAL.s1zolt) G.dzwiek("g_miech", .7, 1.6) end end
		if i < ile then
			if e < .4 then obrot(w, G.cel(w, dx, dy), 700 * dt) end
			if e > .46 and Bo.raz(w, "s" .. i) then
				-- pierwszy leci prosto w kotka, następne w miejsca obok
				local a = i * 2.2 + G.zar(w, .8) local r = i == 0 and 0 or 3.6 local X, Y = Bo.wArenie(w, kot.x + G.zx(w, .5) + cos(a) * r, kot.y + G.zy(w, .5) + sin(a) * r, 16.5)
				local x, y = X - w.x, Y - w.y local l = max(3, sqrt(x * x + y * y)) local v = 24 G.dzwiek("rzut", 1, .6) G.dzwiek("g_byk", .5, 1.4)
				table.insert(poc, { typ = "s1topl", x = w.x + x / l * 1.8, y = w.y + y / l * 1.8, z = 1, vx = x / l * v, vy = y / l * v, t = 0, dl = (l - 1.8) / v, dmg = Bo.sila(w, 24, 30), kto = w, r = 1.2, przez = true, fr = function(p) return floor(p.t * 16) % 8 end })
				Be.strefa(X, Y, 1.7, (l - 1.8) / v, Bo.sila(w, 24, 30), w, function(xx, yy)
					G.dzwiek("wbita", 1.2, .6) G.wstrzas(4) sypnij(xx, yy, .8, 12, PIA, 6)
					local T = ile * .66 + .5 + i * .52 - w.t if type(w.wol) ~= "table" or w.stan ~= "s1topor" then T = 1 end
					local p = { typ = "s1topw", x = xx, y = yy, z = 0, t = 0, dl = max(.3, T + .55), stoi = true, kto = w, fr = function(z) return z.t < .35 and floor(z.t * 16) % 3 or z.dl - z.t < .62 and floor(z.t * 14) % 3 or 0 end } table.insert(poc, p)
					if q.d.wb then table.insert(q.d.wb, { x = xx, y = yy, t0 = ile * .66 + .5 + i * .52 }) end
				end)
			end
		else obrot(w, G.cel(w, dx, dy), 200 * dt) end
		for n, z in q.d.wb do if Bo.raz(w, "p" .. n, z.t0) then
			local r = H.k8(G.kat(kot.x - z.x, kot.y - z.y)) local a = r * 45 G.dzwiek("g_drzewo", .7, 1.2)
			Be.pas(z.x, z.y, a, 6.6, 1.25, .55, Bo.sila(w, 28, 35), w, function() G.dzwiek("uderzenie", .9, .8) G.wstrzas(4) local x, y = G.kier(a) for k = 2, 6, 2 do sypnij(z.x + x * k, z.y + y * k, .6, 4, PIA, 5) end end, { od = 0 })
			table.insert(poc, { typ = "s1topk" .. r, x = z.x, y = z.y, z = 0, t = -.42, dl = 1.3, stoi = true, kto = w, fr = function(p) return p.t < .07 and 0 or p.t < .13 and 1 or 2 end })
		end end
		if w.t > ile * .66 + .5 + ile * .52 + .5 then Bo.wolny(w) end
	end
	-- 4. KULA: kręci nią na łańcuchu, raz bliżej, raz dalej (biała obręcz pokazuje, gdzie teraz leci); na koniec puszcza, a łańcuch ciągnie go za sobą. Uderzenia kulą liczy B.krok
	function S.s1kula2(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "n") then if not q.nK then q.nK = true H.napis("BALL ROUND!", PAL.s1zolt) G.dzwiek("g_miech", .7, 1.6) end end
		w.rot = (w.rot + (w.t < .6 and 200 or 290 + fa * 25) * dt) % 360
		if Bo.raz(w, "s" .. floor(w.t / .55)) then G.dzwiek("rzut", .6, .6) end
		if d > 2.2 and w.t > .6 then local l = max(d, .1) G.rusz(w, dx / l * 1.8 * dt, dy / l * 1.8 * dt) end
		if w.t > KRE then Bo.stan(w, "s1wlecze") end
	end
	function S.s1wlecze(w, dt, dx, dy, d, q, fa)
		if w.t < .3 then obrot(w, G.cel(w, dx, dy), 1400 * dt)
		elseif Bo.raz(w, "c") then
			local x, y = G.kier(w.rot) local l = 15 while l > 5 and (w.x + x * l - w.dx) ^ 2 + (w.y + y * l - w.dy) ^ 2 > 17 * 17 do l -= .5 end q.d.l = l q.d.sk0 = nil
			Be.pas(w.x, w.y, w.rot, l + 1.4, 1.5, .4, Bo.sila(w, 34, 42), w, function() G.dzwiek("rzut", 1.2, .5) G.dzwiek("g_byk", 1, 1.6) end, { od = .5, ef = "podrzut" })
		end
		if q.d.l and w.t > .72 then
			local x, y = G.kier(w.rot) if not q.d.x0 then q.d.x0, q.d.y0 = w.x, w.y end
			local e = min(1, (w.t - .72) / .5) e = 1 - (1 - e) * (1 - e) w.x, w.y = q.d.x0 + x * (q.d.l - 3) * e, q.d.y0 + y * (q.d.l - 3) * e
			if g:NextNumber() < dt * 40 then sypnij(w.x, w.y, .9, 2, PIA, 5) end
			if w.t > 1.24 then Bo.stan(w, "s1lezy") w.ile = 2.7 G.wstrzas(8) G.dzwiek("wielkie", 1, .8) G.dzwiek("g_byk", .8, 1.8) sypnij(w.x + x * 3, w.y + y * 3, 1.6, 24, PIA, 8) brawa(w, q, 6) end
		end
	end
	function S.s1lezy(w) if w.t > (w.ile or 2.7) then Bo.wolny(w, .35) end end
	-- 5. PRĘŻY SIĘ: publiczność rzuca mu róże. Które podniesie kotek, leczą kotka; które zostaną, leczą byka
	function S.s1fleks(w, dt, dx, dy, d, q, fa)
		obrot(w, G.kat(dx, dy), 160 * dt)
		if Bo.raz(w, "a") then q.d.r = {} if (q.fn or 0) < 2 then q.fn = (q.fn or 0) + 1 H.napis("GRAB HIS ROSES!", PAL.s1roza) end end
		local i = floor(w.t / .9)
		if i < 4 and Bo.raz(w, "f" .. i) then G.dzwiek("wiwat", .7, 1 + i * .08) G.dzwiek("g_byk", .4, 1.6 + i * .1) Be.fala(w.x, w.y, .8, 6.6, 8, Bo.sila(w, 15, 19), w, { kolor = cZO }) end
		if w.t > .3 and w.t < 3.3 and Bo.raz(w, "r" .. floor((w.t - .3) / .5)) then local a = los(0, 6.28) local r = los(4.5, 10) local X, Y = Bo.wArenie(w, w.x + cos(a) * r, w.y + sin(a) * r, 16) roza(w, X, Y, 5.2 - w.t) end
		if w.t > 4.6 then
			local n = 0 for k = #poc, 1, -1 do local p = poc[k] if p.typ == "s1rozl" and p.kto == w and p.t < p.dl then n += 1 sypnij(p.x, p.y, .5, 6, SOK, 5) table.remove(poc, k) end end
			if n > 0 then w.hp = min(w.mhp, w.hp + w.mhp * .007 * n) G.dzwiek("mikstura", .8, .8) sypnij(w.x, w.y, 2, 6 * n, { PAL.s1roza, PAP }, 6) end Bo.wolny(w, .2)
		end
	end
	-- 6. od 66% PŁACHTA: każdy kotek dostaje czerwoną płachtę. Kto da bykowi przebiec tuż obok siebie, zbiera brawa; po dwóch takich ucieczkach byk potyka się i leży
	function S.s1plachta(w, dt, dx, dy, d, q, fa)
		local ile = fa == 3 and 4 or 3
		if Bo.raz(w, "a") then q.d.ole = 0 if (q.pn or 0) < 2 then q.pn = (q.pn or 0) + 1 H.baner("OLE!", "let him rush past, as close as you dare", PAL.s1czerj) end G.dzwiek("g_byk", 1, 1) end
		if w.t < .7 then obrot(w, G.cel(w, dx, dy), 600 * dt) return end
		local i = floor((w.t - .7) / BIEG) local e = (w.t - .7) - i * BIEG
		if i >= ile then Bo.wolny(w) return end
		if e < SZA - .42 then obrot(w, G.cel(w, dx, dy), 900 * dt) if g:NextNumber() < dt * 14 then local x, y = G.kier(w.rot) sypnij(w.x - x * 1.4, w.y - y * 1.4, .5, 2, PIA, 5) end
		elseif Bo.raz(w, "c" .. i) then
			local x, y = G.kier(w.rot) local l = 24 while l > 6 and (w.x + x * l - w.dx) ^ 2 + (w.y + y * l - w.dy) ^ 2 > 16.5 * 16.5 do l -= .5 end q.d.l, q.d.x0, q.d.y0 = l, w.x, w.y
			G.dzwiek("grzeb", .8, .8)
			Be.pas(w.x, w.y, w.rot, l, 1.35, .42, Bo.sila(w, 31, 38), w, function() G.dzwiek("g_kroki", 1, 1.3) G.wstrzas(4) end, { od = .3, ef = "podrzut" })
		end
		if e >= SZA and q.d.l then
			local x, y = G.kier(w.rot)
			if Bo.raz(w, "o" .. i) then
				-- jak blisko przebiegł
				local u, b = dx * x + dy * y, abs(dx * y - dy * x) if u > -1 and u < q.d.l + 1 and (b > 1.2 and b < 3.9 or b <= 1.35 and kot.anim == "zryw") then q.d.ole += 1 brawa(w, q, 16) H.napis("OLE!", ZLO) G.dzwiek("wiwat", 1.1, 1.1) sypnij(kot.x, kot.y, 1.4, 16, KON, 7) end
			end
			local f = min(1, (e - SZA) / .38) w.x, w.y = q.d.x0 + x * q.d.l * f, q.d.y0 + y * q.d.l * f
			if g:NextNumber() < dt * 40 then sypnij(w.x, w.y, .7, 2, PIA, 5) end
			if f >= 1 and q.d.ole >= 2 and Bo.raz(w, "k") then Bo.stan(w, "s1lezy") w.ile = 4 G.wstrzas(9) G.dzwiek("wielkie", 1.1, .7) G.dzwiek("g_patelnia", 1, .6) G.dzwiek("wiwat", 1.2, 1) sypnij(w.x, w.y, 2, 30, PIA, 8) H.napis("STEAKED!", ZLO) return end
		end
	end
	-- 7. od 33% FALA: publiczność robi falę dookoła areny, a on na środku tupie w jej rytm; kręci mu się od tego w głowie
	function S.s1fala(w, dt, dx, dy, d, q, fa)
		if not Bo.skok(w, .02, .6, w.dx, w.dy, 4) then return end
		if Bo.raz(w, "l") then G.wstrzas(6) G.dzwiek("uderzenie", 1, .6) sypnij(w.x, w.y, 2, 16, PIA, 7) w.rot = 37 + floor(los(0, 5)) * 4 H.baner("THE WAVE", "watch the crowd, watch his hooves", PAL.s1nieb) end
		local t = w.t - .9 if t < 0 then return end
		if t < 8 and Bo.raz(w, "f" .. floor(t / .3)) then for s = 0, 1 do Be.stozek(w.x, w.y, B.katFali(w, t + .75, s), 27, 18.5, .75, Bo.sila(w, 25, 31), w, s == 0 and function() G.dzwiek("wiwat", .25, 1.2) end or nil, { od = 9, kolor = cCZ }) end end
		local i = floor(t / 2.1) if i < 4 and t - i * 2.1 > .12 and Bo.raz(w, "t" .. i) then Be.strefa(w.x, w.y, 9.4, .9, Bo.sila(w, 28, 35), w, function() G.wstrzas(8) G.dzwiek("wielkie", 1, .7) for a = 0, 330, 30 do local x, y = G.kier(a) sypnij(w.x + x * 5, w.y + y * 5, 1, 3, PIA, 7) end end) end
		if t > 8.7 then Bo.okno(w, 2.6) end
	end
	-- puchar od publiczności: spada mu na głowę
	function S.s1puchar(w, dt, dx, dy, d, q)
		if Bo.raz(w, "a") then q.ap = 0 table.insert(poc, { typ = "s1puch", x = w.x, y = w.y, z = 16, X0 = w.x, Y0 = w.y, X = w.x, Y = w.y, spad = 16, t = 0, dl = .55, kto = w }) G.dzwiek("wiwat", 1.2, 1) H.baner("CROWD FAVOURITE!", "and the trophy goes to... his head", ZLO) for _ = 1, 3 do local a = los(0, 6.28) roza(w, kot.x + cos(a) * 3, kot.y + sin(a) * 3, 5) end end
		if w.t > .55 and Bo.raz(w, "b") then G.dzwiek("g_patelnia", 1.3, .6) G.dzwiek("g_dzwon", 1, .8) G.wstrzas(9) sypnij(w.x, w.y, 2, 34, { ZLO, PAP, PAL.s1czer }, 9) end
		if w.t > .55 then local x, y = G.kier(w.t * 160) G.rusz(w, x * 2.2 * dt, y * 2.2 * dt) w.rot = (w.rot + sin(w.t * 3) * 120 * dt) % 360 end
		if w.t > 4.6 then G.dzwiek("g_pop", 1, .8) sypnij(w.x, w.y, 1.4, 20, { ZLO, PAL.zlotoc }, 9) Bo.wolny(w, .3) end
	end

	Bo = H.boss(N, B.RU, "s1byk", {
		S = S, za = "s1tarcza", popis = { { "s1topor", "s1kula2", "s1szpada", "s1fleks" }, { "s1plachta", "s1kula2", "s1topor", "s1szpada", "s1fleks" }, { "s1fala", "s1plachta", "s1topor", "s1kula2", "s1szpada", "s1fleks" } },
		przest = "s1sbyk", v = 5.8, do_ = 3, odp = { .75, .55, .4 },
		stale = function(w, dt, dx, dy, d, q, fa)
			-- brawa: rosną, gdy kotek trafia, spadają, gdy obrywa
			local dw = (q.whp or w.hp) - w.hp if dw > 0 then brawa(w, q, dw / w.mhp * 170) end q.whp = w.hp
			local dk = (q.khp or kot.hp) - kot.hp q.khp = kot.hp
			if dk > kot.mhp * .04 then
				q.ap = max(0, (q.ap or 0) - 13)
				if (q.pom or 0) < G.czas() and kot.hp > 0 then q.pom = G.czas() + 3.4 G.dzwiek("nie", .8, .6) for k = 1, 3 do local X, Y = kot.x + los(-3, 3), kot.y + los(-3, 3) rzuc(w, "s1pomi", X, Y, .95 + k * .1) Be.strefa(X, Y, 1.35, .95 + k * .1, Bo.sila(w, 8, 11), w, function(x, y) G.dzwiek("g_slina", .7, 1.2) sypnij(x, y, .5, 8, SOK, 5) table.insert(poc, { typ = "s1klek", x = x, y = y, z = 0, t = 0, dl = 2.4, stoi = true, kto = w }) end, cCZ) end end
			end
			-- po drodze do pucharu lecą róże dla kotka
			local pr = floor((q.ap or 0) / 34) if pr > (q.pr or 0) and pr < 3 then local a = los(0, 6.28) roza(w, kot.x + cos(a) * 3.2, kot.y + sin(a) * 3.2, 6) G.dzwiek("wiwat", .8, 1.2) end q.pr = pr
			-- miernik braw: lampiony na skraju areny (B.podloga); jako pocisk, żeby widział go też gość
			q.lt = (q.lt or 0) - dt local n = floor((q.ap or 0) / 5) if n ~= q.ln or q.lt <= 0 then q.ln, q.lt = n, 2 for k = #poc, 1, -1 do if poc[k].typ:sub(1, 4) == "s1br" then table.remove(poc, k) end end table.insert(poc, { typ = "s1br" .. n, x = w.dx, y = w.dy, z = 0, t = 0, dl = 2.2, stoi = true, kto = w }) end
			if q.ap and q.ap >= 100 and (w.stan == "stoi" or w.stan == "idzie") and w.hp > w.mhp * .02 then Bo.stan(w, "s1puchar") end
		end,
		faza = function(w, fa, q) for k = 0, 9 do local a = k / 10 * 2 * pi table.insert(poc, { typ = "s1topl", x = w.x + cos(a) * 1.8, y = w.y + sin(a) * 1.8, z = 1, vx = cos(a) * 9, vy = sin(a) * 9, t = 0, dl = 1.9, dmg = Bo.sila(w, 14, 18), kto = w, r = 1, fr = function(p) return floor(p.t * 14) % 8 end }) end G.dzwiek("g_byk", 1.3, .6) end,
	})
end
for n = 0, 20 do B.POC["s1br" .. n] = function() local o = R.model(0, 1) o:m(0, 0, -2, .1, .1, .1, PAL.s1dep) return R.duszek(o, { prog = 1, hatch = false, cien = false }) end B.ILE["s1br" .. n] = 1 end
-- fala publiczności: kąt w stopniach. Skąd rusza i w którą stronę, mówi drobne odchylenie w.rot (37, 41, 45, 49, 53), takie samo u gościa
function B.katFali(w, t, s) local k = floor((w.rot - 35) / 4) return k * 50 + s * 180 + (k % 2 == 0 and 1 or -1) * t * 62 end

-- ---------- u każdego gracza osobno: róże, kula na łańcuchu ----------
local wo = {}
function B.czysc() table.clear(wo) end
local function kula_(w) local x, y = G.kier(w.rot) local r = rKuli(w.t) return w.x + x * r, w.y + y * r, r end
function B.krok(dt)
	local w = H.szukaj(G, "s1byk") if not w or w.czeka then return end
	local zyje = kot.hp > 0 and not kot.scena
	for i = #Be.poc, 1, -1 do local p = Be.poc[i] if p.typ == "s1rozl" and zyje and p.t > 0 and (kot.x - p.x) ^ 2 + (kot.y - p.y) ^ 2 < 2.2 then table.remove(Be.poc, i) kot.hp = min(kot.mhp, kot.hp + kot.mhp * .05) G.dzwiek("exp", .7, 1.3) N_.sypnij(p.x, p.y, .6, 8, SOK, 5) end end
	wo.k = max(0, (wo.k or 0) - dt)
	if w.stan == "s1kula2" and w.t > .6 and w.hp > 0 and zyje and wo.k <= 0 and kot.niet <= 0 and kot.anim ~= "zryw" then
		local X, Y = kula_(w) if (X - kot.x) ^ 2 + (Y - kot.y) ^ 2 < 2.9 then wo.k = .7 local l = max(.1, sqrt((kot.x - w.x) ^ 2 + (kot.y - w.y) ^ 2)) G.boli(N_.sila(w, 30, 37), (kot.x - w.x) / l, (kot.y - w.y) / l, 20, w, "podrzut") G.dzwiek("g_patelnia", 1, .5) G.wstrzas(6) end
	end
end
function B.duszki(dodaj, duszek, czas)
	local w = H.szukaj(G, "s1byk") if not w or w.hp <= 0 or w.czeka then return end
	if w.stan == "s1kula2" or w.stan == "s1wlecze" then
		local x, y = G.kier(w.rot) local X, Y, z, r = w.x, w.y, .3, 0
		if w.stan == "s1kula2" then X, Y, r = kula_(w) z = .5 + sin(w.t * 9) * .15
		elseif w.t < .56 then r, z = 1.6, 3.4 X, Y = w.x - x * 1.6, w.y - y * 1.6
		else local d = type(w.wol) == "table" and w.wol.d or {} local l = d.l or 12 local e = min(1, (w.t - .56) / .16) if d.x0 then X, Y = d.x0 + x * l, d.y0 + y * l else r = 1 + (l - 1) * e X, Y = w.x + x * r, w.y + y * r end z = .3 end
		local f = floor(czas * 10) % 12 dodaj(duszek("s1kul" .. f, M.kulka, f), { x = X, y = Y }, z)
		local dx, dy = X - w.x, Y - w.y local n = floor(sqrt(dx * dx + dy * dy) / .62) for i = 2, n - 1 do local e = i / n dodaj(duszek("s1ogn" .. i % 2, M.ogniwo, i % 2), { x = w.x + dx * e, y = w.y + dy * e }, 1.5 + (z - 1) * e - sin(e * pi) * .35) end
	elseif w.stan == "s1plachta" then local dx, dy = w.x - kot.x, w.y - kot.y local l = max(.1, sqrt(dx * dx + dy * dy)) local f = floor(czas * 8) % 4 dodaj(duszek("s1plch" .. f, M.plachta, f), { x = kot.x - dy / l * 1.3 + dx / l * .3, y = kot.y + dx / l * 1.3 + dy / l * .3 }, .5 + abs(sin(czas * 7)) * .25)
	end
	-- publiczność na skraju areny: przy fali wstają po kolei, a przy pucharze wszyscy naraz
	if w.stan == "s1fala" or w.stan == "s1puchar" or w.stan == "s1fleks" then
		for i = 0, 39 do
			local a = i * 9 local x, y = G.kier(a) local h = 0
			if w.stan == "s1fala" then if w.t > .9 then for s = 0, 1 do local r = (a - B.katFali(w, w.t - .9, s) + 180) % 360 - 180 h = max(h, 1 - abs(r) / 34) end end else h = abs(sin(czas * 6 + i * 1.7)) end
			local f = h > .25 and 1 or 0 local k = i * 7 % 4 dodaj(duszek("s1kib" .. k .. f, M.kibic, k, f), { x = w.dx + x * 19.6, y = w.dy + y * 19.6 }, max(0, h) * 1.3)
		end
	end
end
function B.podloga(ekran, O)
	local w = H.szukaj(G, "s1byk") if not w or w.hp <= 0 or w.czeka then return end
	-- lampiony braw: 20 pól na białej obręczy areny
	local n for _, p in Be.poc do if p.typ:sub(1, 4) == "s1br" then n = tonumber(p.typ:sub(5)) break end end
	if n then for i = 0, 19 do local a = i * 18 + 9 local x, y = G.kier(a) local X, Y = ekran(w.dx + x * 17.95, w.dy + y * 17.95) O.krag(X, Y, .62, 1, O.c(PAL.tusz)) O.krag(X, Y, .44, 1, O.c(i < n and (n >= 19 and PAP or ZLO) or PAL.s1depc)) end end
	if w.stan == "s1kula2" then local X, Y = ekran(w.x, w.y) O.krag(X, Y, rKuli(w.t), 0, O.c(PAP)) O.krag(X, Y, rKuli(w.t) + .16, 0, O.c(PAP)) end
end

-- ---------- scenki ----------
-- Trąbka. Zamiast rumaka wjeżdża na koniku z kijka, robi dumne kółko, odrzuca konika i pręży się przed publicznością.
B.SCENKI.s1byk = { dl = 6.2, im = 3.9, f = function(w, t, N)
	local G = N.G w.fazaB, w.stan, w.wol, w.nic = 1, "scena", nil, nil
	if N.raz("tr") then G.dzwiek("g_miech", 1, 1.7) end if t > .3 and N.raz("tr2") then G.dzwiek("g_miech", 1, 2) end
	if t < 2.9 then
		local e = min(1, max(0, t - .5) / 2.4) local r = 15 * (1 - e) + .01 local a = e * 1.6 * pi - .6
		local x, y = w.x, w.y w.x, w.y = w.dx + cos(a) * r, w.dy + sin(a) * r w.rot = G.kat(w.x - x + 1e-4, w.y - y) if e >= 1 then w.rot = 45 end
		w.an, w.fr = "konik", floor(t * 10) % 4 w.z = abs(sin(t * 10)) * .5
		if t > .5 and N.raz("k" .. floor(t * 5)) then G.dzwiek("g_drzewo", .7, 1.8 + (floor(t * 5) % 2) * .3) N.pyl(w.x, w.y, .8, 4, PIA, 4) end
	elseif t < 3.4 then w.x, w.y, w.z, w.rot = w.dx, w.dy, 0, 45 w.an, w.fr = "topor", 1 if N.raz("rz") then G.dzwiek("rzut", 1, .8) table.insert(G.poc(), { wy = true, typ = "s1kij", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = w.x + 7, Y = w.y - 3, t = 0, dl = .5 }) end
	elseif t < 5.2 then w.rot = 45 w.an, w.fr = "fleks", floor((t - 3.4) / .45) % 4 if N.raz("f" .. floor((t - 3.4) / .45)) then G.dzwiek("wiwat", .9, 1 + t * .03) G.wstrzas(2) N.pyl(w.x, w.y, 4, 12, KON, 7, 3) end if N.raz("kij") then G.dzwiek("drewno", .8, 1.2) table.insert(G.poc(), { wy = true, typ = "s1kij", x = w.x + 7, y = w.y - 3, z = 0, t = 0, dl = 3.4, stoi = true, fr = function() return 0 end }) end
	else N.ryk(w, "ryk", .8) w.stan, w.an, w.fr = "scena", "ryczy", floor(t * 8) % 4 end
end }
-- Kłania się, a zbroja odpada z niego kawałek po kawałku. Zostają gacie w serduszka. Publiczność się śmieje, a mistrz ucieka cały czerwony.
B.SMIERC = { s1byk = { dl = 5.6, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.z, w.pod, w.stan = 0, nil, "scena"
	if t < .9 then w.x, w.y, w.rot, w.an, w.fr = w.sx, w.sy, 45, "tup", 2
	elseif t < 2.3 then w.x, w.y, w.rot, w.an, w.fr = w.sx, w.sy, 45, "oglusz", floor(t * 7) % 4 local n = floor((t - .9) / .17) if N.raz("z" .. n) then local a = n * 2.4 G.dzwiek("puszka", .9, .7 + n * .08) G.dzwiek("g_patelnia", .5, 1 + n * .1) table.insert(G.poc(), { wy = true, typ = "s1zbr", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = w.x + cos(a) * (2.6 + n * .3), Y = w.y + sin(a) * (2.6 + n * .3), t = 0, dl = .45, fr = function() return n % 8 end }) table.insert(G.poc(), { wy = true, typ = "s1zbr", x = w.x + cos(a) * (2.6 + n * .3), y = w.y + sin(a) * (2.6 + n * .3), z = 0, t = -.45, dl = 5, stoi = true, fr = function() return n % 8 end }) end
	elseif t < 3.9 then w.x, w.y, w.rot, w.an, w.fr = w.sx, w.sy, 45, "gacie", floor(t * 5) % 2 if N.raz("g") then G.dzwiek("g_pop", 1.1, 1) G.dzwiek("nie", 1, .6) N.pyl(w.x, w.y, 2, 24, { PAL.s1stal, PAL.s1stalj, ZLO }, 7, 2) end if t > 2.8 and N.raz("sm") then G.dzwiek("g_smiechK", 1, 1) G.dzwiek("wiwat", .8, 1.2) end
	elseif t < 5.1 then local e = (t - 3.9) / 1.2 w.rot, w.an, w.fr = 225, "ucieka", floor(t * 13) % 4 w.x, w.y = w.sx - e * 15, w.sy + e * 15 w.rot = G.kat(-1, 1) if N.raz("u") then G.dzwiek("g_piskK", 1, .6) end if N.raz("d" .. floor(t * 12)) then G.dzwiek("krok", 1, .8) N.pyl(w.x, w.y, .7, 4, PIA, 5) end
	else w.x, w.y, w.nic = w.sx, w.sy, true if N.raz("k") then G.dzwiek("wiwat", 1.2, 1) G.wstrzas(5) N.pyl(w.x, w.y, 3, 50, KON, 10, 2) end end
end } }
-- klatki pocisków u gościa (H.rejestr w Sre1n)
B.FR = { s1rozl = function(p) return max(0, p.t) * 6 end, s1topw = function(p) return p.t < .35 and p.t * 16 or p.dl - p.t < .62 and p.t * 14 or 0 end, s1topk = function(p) return p.t < .07 and 0 or p.t < .13 and 1 or 2 end }
return B
