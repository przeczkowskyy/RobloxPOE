--!native
--!optimize 2
-- Walka z PURRKHANEM, dżinem trzech życzeń. Wygląd jest w Pus2d.luau.
-- Runda: krótki pojedynek z dżinem (dymne pięści wychodzą z dywaników po bokach kotka i klaszczą) -> życzenie, które zmienia całą arenę -> lampa wsysa go z powrotem -> trzy lampy mieszają się jak kubki -> trafiona prawdziwa wypluwa oszołomionego dżina.
-- 1 „I WISH FOR RAIN”: arena pod wodą, bańki łapią kotka (przewrót uwalnia), dżin pływa i wyskakuje, na koniec idzie fala od brzegu do brzegu: trzeba wejść do bańki i przelecieć nad nią.
-- 2 „I WISH FOR GOLD”: kaskady monet, złote koty skaczą po szachownicy w stałym rytmie, z lampy toczą się po spirali wielkie monety.
-- 3 „I WISH TO BE HUGE”: arena robi się stołem, zza krawędzi patrzy ogromna twarz, a dwie dłonie klaszczą, pstrykają, bębnią palcami i zgarniają okruchy.
-- fazaB = numer rundy (od 1), życzenie = (fazaB - 1) % 3 + 1; każda następna trójka życzeń jest trudniejsza.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local R = require(script.Parent.Rysik)
local D = require(script.Parent.Pus2d)
local UKL = require(script.Parent.UkladPus2)
local Bo = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local ru8, ru16, ru32, wu8, wu32 = buffer.readu8, buffer.readu16, buffer.readu32, buffer.writeu8, buffer.writeu32
local g = Random.new()
local WODA, DYM, ZLO = { PAL.p2wodaj, PAL.p2woda, PAL.papier }, { PAL.p2dymj, PAL.p2dym, PAL.pustka }, { PAL.zloto, PAL.blyskj, PAL.zlotoc }
local cW, cP, cZ, cD, cC = O.c(PAL.p2wodaj), O.c(PAL.papier), O.c(PAL.zloto), O.c(PAL.p2dymj), O.c(PAL.czer)
local Q = .70710678 -- (Q, Q) = w prawo na ekranie, (Q, -Q) = w stronę patrzącego
Bo.STANY = { "p2piesc", "p2spod", "p2wiruje", "p2zycz", "p2nurek", "p2plynie", "p2chlup", "p2skacze", "p2lezy", "p2sciana", "p2macha", "p2wielki", "p2ssie", "p2kubki", "p2wybor", "p2wyskok",
	"p2drga", "p2smiech", "p2dymi", "p2hwisi", "p2hklask", "p2hpstryk", "p2hbebni", "p2hzgarnia" }
-- kiedy podłoga jest zaczarowana
local ZYCZ = { p2zycz = true, p2nurek = true, p2plynie = true, p2chlup = true, p2skacze = true, p2lezy = true, p2sciana = true, p2macha = true, p2wielki = true }
local MOKRO = { p2nurek = true, p2plynie = true, p2chlup = true, p2skacze = true, p2lezy = true }
local KUBKI = { p2kubki = true, p2wybor = true }
local N, G, Be, kot
local wo = {} -- pamięć tego komputera: w = dżin, st = jego poprzedni stan, dx, dy = ostatnie dobre miejsce, kx, ky = gdzie jest własny kotek

-- ---------- arena ----------
local POK, SX, SY, POL, NRP, ktory = {}, 0, 0, "", 0, nil
local function uklad()
	local z = O.zlozona and O.zlozona("pus2")
	local u = z and z.u or UKL
	if u == ktory then return end
	ktory, POK, SX, SY = u, u.pok, #u[1] * 2, #u * 2
	for j = 1, #u do local i = u[j]:find("M", 1, true) if i then POL = POK[j]:sub(i, i) NRP = z and z.arena and z.arena.l or string.byte(POL) - 96 end end
end
local function swoja(x, y) return (POK[floor((SY - y) / 4) + 1] or ""):sub(floor((x + SX) / 4) + 1, floor((x + SX) / 4) + 1) == POL end
Bo.swoja = swoja
-- odcinek areny na prostej przez x, y w stronę u, v: od którego do którego kroku leży na arenie (nil = wcale)
local function odcinek(x, y, u, v)
	local a, b
	for s = -30, 30 do if swoja(x + u * s, y + v * s) then a = a or s b = s end end
	return a, b
end
local function wArenie(w, x, y) -- najbliższe miejsce na arenie, idąc w stronę lampy
	for i = 0, 20 do local e = i / 20 local X, Y = x + (w.dx - x) * e, y + (w.dy - y) * e if swoja(X, Y) and not G.zajete(X, Y) then return X, Y end end
	return w.dx, w.dy
end
local function runda(w) local f = (w.fazaB or 1) - 1 return f % 3 + 1, min(3, f // 3 + 1) end -- życzenie, trudność
Bo.runda = runda
local function stan(w, s) N.nowyStan(w, s) w.bum = nil end
local function usun(v) if v.hp > 0 then if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 end end
local function wezwij(w, typ, x, y)
	local v = G.nowy(typ, x, y, w.mo)
	v.x, v.y, v.zly, v.pan, v.bezl, v.rot = x, y, true, w, true, 45
	return v
end
local function odprawTyp(w, typ) for _, v in G.wrogowie do if v.typ == typ and v.pan == w then usun(v) end end end

-- ---------- zwykłe ataki ----------
-- z dwóch dywaników wychodzą pięści i klaszczą tam, gdzie był kotek; a = kierunek klaśnięcia
local PO, PD = 5.4, .9
local function klaszcz(w, kx, ky, a, dl)
	local u, v = G.kier(a)
	for s = -1, 1, 2 do
		table.insert(N.poc, { typ = "p2dywan", x = kx - u * PO * s, y = ky - v * PO * s, z = 0, vx = 0, vy = 0, t = 0, dl = dl + .35, stoi = true, kto = w })
		table.insert(N.poc, { typ = "p2piesc", x = kx - u * PO * s, y = ky - v * PO * s, z = 0, vx = u * s, vy = v * s, X0 = kx - u * PO * s, Y0 = ky - v * PO * s, X = kx - u * s * .9, Y = ky - v * s * .9, t = 0, dl = dl + .28, r = dl, stoi = true, kto = w })
	end
	Be.pas(kx - u * PO, ky - v * PO, a, PO * 2, 1.55, dl, N.sila(w, 22, 27), w, function() G.dzwiek("g_p2klask", 1, .8) G.wstrzas(4) N.sypnij(kx, ky, 1, 12, DYM, 8) G.krag(kx, ky, 1.8, .25, cD) end)
	N.sypnij(kx - u * PO, ky - v * PO, .8, 5, DYM, 4) N.sypnij(kx + u * PO, ky + v * PO, .8, 5, DYM, 4) G.dzwiek("szmata", .7, .7)
end
-- pięść z dywanika, który podjechał pod kotka
local function spod(w, x, y, dl)
	table.insert(N.poc, { typ = "p2dywan", x = x, y = y, z = 0, vx = 0, vy = 0, t = 0, dl = dl + .4, stoi = true, kto = w })
	table.insert(N.poc, { typ = "p2piesc", x = x, y = y, z = 0, vx = 0, vy = 0, X0 = x, Y0 = y, X = x, Y = y, t = 0, dl = dl + .4, r = dl, stoi = true, kto = w })
	Be.strefa(x, y, 2.1, dl, N.sila(w, 19, 24), w, function(X, Y) G.dzwiek("uderzenie", .9, .8) G.wstrzas(3) N.sypnij(X, Y, 1.2, 10, DYM, 8) end)
	G.dzwiek("szmata", .6, 1)
end

-- ---------- życzenie 2: złoto. Wszystko wynika z czasu stanu, więc szachownicę każdy gracz liczy sobie sam ----------
local function zlotoCz(k) -- { początek szachownicy, ile uderzeń, co ile sekund, początek monet, koniec }
	local od, n, be = 5, ({ 7, 9, 10 })[k], ({ 1.2, 1.02, .9 })[k]
	return od, n, be, od + n * be + .3, od + n * be + ({ 7.3, 7, 9 })[k]
end
Bo.zlotoCz = zlotoCz
local PAD = .72 -- w której części uderzenia posągi spadają
local function kaskada(w, kx, ky, nr)
	local a = nr % 2 == 0 and 45 or 135 local u, v = G.kier(a)
	local j = ({ -3, -2, 1, 2 })[g:NextInteger(1, 4)]
	for i = -6, 6 do
		if i ~= j and i ~= j + 1 then
			local X, Y = kx + u * i * 2.5, ky + v * i * 2.5
			if swoja(X, Y) then
				local dl = .95 + (i + 6) * .045
				table.insert(N.poc, { typ = "p2moneta", x = X, y = Y, z = 12, X0 = X, Y0 = Y, X = X, Y = Y, spad = 12, t = 0, dl = dl, kto = w })
				Be.strefa(X, Y, 1.35, dl, N.sila(w, 17, 22), w, function(x, y) N.sypnij(x, y, .8, 5, ZLO, 6) if i % 2 == 0 then G.dzwiek("g_p2monety", .4, .8 + i * .05) end end)
			end
		end
	end
	G.dzwiek("exp", .6, .6)
end
-- COIN SPIRAL: z lampy wychodzą ramiona spirali, a po każdym toczy się kilka monet, jedna za drugą. Bezpiecznie jest między ramionami; następna spirala kręci się w drugą stronę.
-- Miejsce monety wynika z jej czasu, więc każdy gracz liczy je sobie sam. n = ile ramion, b = o ile się rozwijają, v = klocków na sekundę, m = monet na ramieniu, ile = ile spiral, co = co ile sekund
local SPI = { { n = 3, b = 3.2, v = 14, m = 2, ile = 2, co = 2.3 }, { n = 4, b = 3.8, v = 16, m = 3, ile = 2, co = 2.4 }, { n = 5, b = 4.4, v = 18, m = 3, ile = 3, co = 2.5 } }
local SR, SZAP, SCO = 2.4, .95, .4 -- jak daleko od lampy ruszają, ile wcześniej widać tor, co ile sekund rusza następna
local function naSpirali(q, a, s, r) local e = a + s * (r - SR) / q.b return cos(e) * r, sin(e) * r end
local function kresSpirali(w, q, a, s) -- dokąd ramię biegnie po arenie
	local r = SR
	while r < 30 do local x, y = naSpirali(q, a, s, r + .5) if not swoja(w.dx + x, w.dy + y) and not swoja(w.dx + x * .9, w.dy + y * .9) then break end r += .5 end
	return r
end
local function spirala(w, nr, k)
	local q = SPI[k] local s, a0 = nr % 2 == 0 and -1 or 1, N.los(0, 2 * pi)
	for i = 1, q.n do
		local a = a0 + i * 2 * pi / q.n local r = kresSpirali(w, q, a, s)
		local x, y, u, v = w.dx + cos(a) * SR, w.dy + sin(a) * SR, -sin(a) * s * q.v, cos(a) * s * q.v
		-- ta moneta kręci się przy lampie i pokazuje tor; toczą się następne
		table.insert(N.poc, { typ = "p2kolo", x = x, y = y, z = 0, vx = u, vy = v, t = 0, dl = SZAP + (q.m - 1) * SCO, stoi = true, kto = w })
		for j = 0, q.m - 1 do table.insert(w.mon, { t = w.t + SZAP + j * SCO, x = x, y = y, u = u, v = v, dl = (r * r - SR * SR) / (2 * q.b * q.v), gra = i == 1 }) end
	end
	G.dzwiek("g_p2monety", .9, .7)
end
local function monety(w)
	for i = #w.mon, 1, -1 do local m = w.mon[i] if w.t >= m.t then
		table.remove(w.mon, i) table.insert(N.poc, { typ = "p2kolo", x = m.x, y = m.y, z = 0, vx = m.u, vy = m.v, t = 0, dl = m.dl, dmg = N.sila(w, 24, 30), kto = w, r = 1.55, przez = true })
		if m.gra then G.dzwiek("puszka", 1, .5) G.dzwiek("g_turla", .5, 1.3) G.wstrzas(2) end
	end end
end

-- ---------- życzenie 1: deszcz ----------
-- wszyscy kotkowie na arenie (kot to w tej chwili tylko cel dżina)
local function koty()
	local l = {}
	if wo.kx and swoja(wo.kx, wo.ky) then table.insert(l, { wo.kx, wo.ky }) end
	for _, q in require(script.Parent.Razem).inni do if q.gotowy and q.hp > 0 and swoja(q.x, q.y) then table.insert(l, { q.x, q.y }) end end
	return l
end
-- BUBBLE LIFT: fala od brzegu do brzegu, bez dziury i za gruba na przewrót. Zanim ruszy, spadają bańki i czekają na ziemi: kto w którąś wejdzie, przelatuje nad wodą (Bo.krok)
local FV = 11 -- jak szybko biegnie fala
local ZAP, BLI = { 2.3, 2, 1.8 }, { 2.6, 3.4, 4.2 } -- ile sekund fala się zbiera; jak daleko od kotka spada najbliższa bańka
local function sciana(w, a, k)
	local u, v = G.kier(a) local p, q = -v, u local dl = ZAP[k]
	local tu, naT = {}, {}
	for i = -10, 10 do
		local x, y = w.dx + p * i * 2.5, w.dy + q * i * 2.5 local s0, s1 = odcinek(x, y, u, v)
		if s0 then
			local f = { x = x, y = y, i = i, s0 = s0, s1 = s1 } table.insert(tu, f) naT[i + 11] = f
			table.insert(N.poc, { typ = "p2fala", x = x + u * s0, y = y + v * s0, z = 0, vx = u * FV, vy = v * FV, t = 0, dl = dl + .3, stoi = true, kto = w }) -- strużki przed falą rysuje Bo.podloga
		end
	end
	w.fal = { w.t + dl, function()
		for _, f in tu do
			table.insert(N.poc, { typ = "p2fala", x = f.x + u * f.s0, y = f.y + v * f.s0, z = 0, vx = u * FV, vy = v * FV, t = 0, dl = (f.s1 - f.s0) / FV, dmg = N.sila(w, 24, 30), kto = w, r = 1.6, przez = true })
			-- za grzywą płynie jeszcze niska woda
			if f.i % 2 == 0 then for j = 1, 2 do local s = f.s0 - .3 - j * 3.3 table.insert(N.poc, { typ = "p2piana", x = f.x + u * s, y = f.y + v * s, z = 0, vx = u * FV, vy = v * FV, t = 0, dl = (f.s1 - s) / FV, dmg = N.sila(w, 24, 30), kto = w, r = 3, przez = true }) end end
		end
		G.dzwiek("g_p2fala", 1, .8) G.wstrzas(5)
	end }
	-- bańki czekają, aż dojdzie do nich woda: przy każdym kotku jedna blisko i jedna dalej, reszta po całej arenie
	local jest = {}
	local function winda(x, y)
		x, y = wArenie(w, x, y)
		if (x - w.dx) ^ 2 + (y - w.dy) ^ 2 < 7 then return false end
		for _, b in jest do if (b[1] - x) ^ 2 + (b[2] - y) ^ 2 < 8 then return false end end
		local f = naT[floor(((x - w.dx) * p + (y - w.dy) * q) / 2.5 + .5) + 11] if not f then return false end
		local do_ = dl + ((x - w.dx) * u + (y - w.dy) * v - f.s0 - 1.6) / FV if do_ < 1.6 then return false end
		table.insert(jest, { x, y }) table.insert(N.poc, { typ = "p2winda", x = x, y = y, z = 11, vx = 0, vy = 0, t = 0, dl = do_, stoi = true, kto = w })
		return true
	end
	for _, c in koty() do for j = 0, 1 do local b = N.los(0, 360) for i = 0, 11 do local x, y = G.kier(b + i * 30) local r = BLI[k] + j * 3.2 if winda(c[1] + x * r, c[2] + y * r) then break end end end end
	for _ = 1, 5 - k do local x, y = G.kier(N.los(0, 360)) local r = N.los(5, 14) winda(w.dx + x * r, w.dy + y * r) end
	G.dzwiek("g_p2fala", .7, 1.3) G.dzwiek("g_babelki", .8, 1.1)
end
local function banka(w, kx, ky)
	local a, r = N.los(0, 360), N.los(0, 4.5) local x, y = G.kier(a) local X, Y = wArenie(w, kx + G.zx(w, .65) + x * r, ky + G.zy(w, .65) + y * r)
	table.insert(N.poc, { typ = "p2banka", x = X, y = Y, z = 11, X0 = X, Y0 = Y, X = X, Y = Y, spad = 11, t = 0, dl = 1.25, kto = w })
	Be.strefa(X, Y, 1.9, 1.25, 0, w, function(p, q) N.sypnij(p, q, 1.2, 6, WODA, 4) G.dzwiek("g_babelki", .5, 1.3) end, cW)
end

-- ---------- życzenie 3: dwie dłonie ----------
local function lec(v, X, Y, Z, dt, ile) local e = 1 - math.exp(-(ile or 9) * dt) v.x += (X - v.x) * e v.y += (Y - v.y) * e v.z += (Z - v.z) * e end
local PLAN = { { "klask", "pstryk", "bebni", "zgarnia" }, { "klask", "pstryk", "bebni", "zgarnia", "klask", "zgarnia" }, { "klask", "bebni", "pstryk", "zgarnia", "klask", "zgarnia", "klask" } }
local KLA, ZGA = 1.1, 1.05 -- po ilu sekundach dłonie klaszczą, kiedy dłoń rusza zgarniać
-- co robią dłonie w tej klatce; zwraca true, gdy atak się skończył. t = czas ataku, l, p = lewa i prawa dłoń, k = trudność
local HU = {}
function HU.klask(w, t, dt, l, p, kx, ky, k)
	if not w.hx then
		w.hx, w.hy = wArenie(w, kx, ky) w.raz2 = nil
		Be.pas(w.hx - Q * 8, w.hy - Q * 8, 135, 16, 2.5, KLA, N.sila(w, 32, 40), w, function() G.dzwiek("g_p2klask", 1, .5) G.dzwiek("wielkie", 1, .8) G.wstrzas(9) G.krag(w.hx, w.hy, 4.5, .35, cD) N.sypnij(w.hx, w.hy, 1.6, 26, DYM, 9) if k > 1 then Be.fala(w.hx, w.hy, 2, 11, 9, N.sila(w, 18, 23), w) end end)
	end
	local e = t < KLA - .16 and 8 + min(1, t / .5) * 1.4 or t < KLA and 9.4 - (t - KLA + .16) / .16 * 8 or 1.4
	for s, v in { [-1] = l, [1] = p } do
		if v.stan ~= "p2hklask" then stan(v, "p2hklask") end
		v.t = t v.rot = s < 0 and 135 or 315 lec(v, w.hx + Q * s * e, w.hy + Q * s * e, t < KLA - .16 and .6 or 0, dt, t < KLA - .16 and 12 or 60)
	end
	return t > KLA + 1.15
end
function HU.pstryk(w, t, dt, l, p, kx, ky, k)
	local ile, prz = 2 + k, .95
	local n = floor(t / prz)
	if n < ile then
		local v, inna = n % 2 == 0 and l or p, n % 2 == 0 and p or l
		local e = t - n * prz
		if w.pn ~= n then
			w.pn = n stan(v, "p2hpstryk") w.pa = N.los(0, 360)
			local x, y = G.kier(w.pa) w.hx, w.hy = wArenie(w, kx - x * 7.5, ky - y * 7.5)
			w.pa = nil
		end
		if e < .3 then w.pr = G.kat(kx - w.hx, ky - w.hy) v.rot = w.pr
		elseif not w.pa then
			w.pa = true local r = w.pr local x, y = G.kier(r) local X, Y = w.hx + x * 1.5, w.hy + y * 1.5
			Be.pas(X, Y, r, 19, 1.35, .5, 0, w, function() table.insert(N.poc, { typ = "p2cukier", x = X, y = Y, z = .9, vx = x * 34, vy = y * 34, t = 0, dl = 19 / 34, dmg = N.sila(w, 23, 28), kto = w, r = 1.35, przez = true }) G.dzwiek("g_p2pstryk", 1, .8) G.dzwiek("rzut", .8, .7) end)
		end
		v.t = e lec(v, w.hx, w.hy, .4, dt, 16) lec(inna, w.dx + (inna == l and -9 or 9), w.dy + 8, 3, dt, 4) if inna.t > .9 then inna.stan = "p2hwisi" end
	end
	return t > ile * prz + .5
end
function HU.bebni(w, t, dt, l, p, kx, ky, k)
	-- cztery palce bębnią po kolei, za każdym razem bliżej kotka
	local ile = 4 + k local prz = .62
	local n = floor(t / prz)
	for i, v in { l, p } do if v.stan ~= "p2hbebni" then stan(v, "p2hbebni") end v.t = t end
	if n < ile then
		if w.pn ~= n then
			w.pn = n local a = N.los(0, 360) local x, y = G.kier(a) local v = n % 2 == 0 and l or p
			w.hx, w.hy = wArenie(w, kx + G.zx(w, .6), ky + G.zy(w, .6))
			v.hx, v.hy = w.hx, w.hy
			for i = -1, 1 do local X, Y = w.hx + Q * i * 2.7, w.hy + Q * i * 2.7 Be.strefa(X, Y, 1.55, .66 + (i + 1) * .13, N.sila(w, 17, 22), w, function(q, r) G.dzwiek("drewno", .9, .7 + i * .12) G.wstrzas(2) N.sypnij(q, r, .8, 5, DYM, 5) end) end
		end
	end
	for i, v in { l, p } do local X, Y = v.hx or v.x, v.hy or v.y v.rot = 45 lec(v, X + Q * 1.6, Y - Q * -1.6, .2, dt, 10) end
	return t > ile * prz + .7
end
function HU.zgarnia(w, t, dt, l, p, kx, ky, k)
	-- jedna dłoń kantem zgarnia wszystko przez całą arenę; trzeba przeturlać się przez nią
	if not w.zd then
		w.zd = (w.zs or 0) % 2 == 0 and 135 or 315 w.zs = (w.zs or 0) + 1
		local u, v = G.kier(w.zd) local s0, s1 = odcinek(w.dx, w.dy, u, v) w.z0, w.z1 = s0 or -14, s1 or 14 w.zc = ((kx - w.dx) * -v + (ky - w.dy) * u) * .7 w.zp = nil
		Be.pas(w.dx + u * w.z0 - v * w.zc, w.dy + v * w.z0 + u * w.zc, w.zd, w.z1 - w.z0, 6.2, ZGA, 0, w)
		G.dzwiek("g_p2ssie", .8, .8)
	end
	local v, inna = w.zd == 135 and l or p, w.zd == 135 and p or l
	local x, y = G.kier(w.zd) local V = 13
	if v.stan ~= "p2hzgarnia" then stan(v, "p2hzgarnia") end
	v.t, v.rot = t, w.zd
	local s = w.z0 + max(0, t - ZGA) * V
	local X, Y = w.dx + x * s - y * w.zc, w.dy + y * s + x * w.zc
	lec(v, X, Y, 0, dt, t < ZGA and 8 or 60) lec(inna, w.dx, w.dy + 9, 3.4, dt, 4) if inna.t > .9 then inna.stan = "p2hwisi" end
	if t > ZGA and not w.zp then
		w.zp = true G.dzwiek("grzeb", 1, .5) G.dzwiek("g_wiatr", .8, 1.2)
		for i = -2, 2 do table.insert(N.poc, { typ = "p2kurz", x = X - y * i * 2.5, y = Y + x * i * 2.5, z = .1, vx = x * V, vy = y * V, t = 0, dl = (w.z1 - w.z0) / V, dmg = N.sila(w, 26, 32), kto = w, r = 1.5, przez = true }) end
	end
	if t > ZGA and g:NextNumber() < dt * 30 then N.sypnij(X, Y, 4, 2, DYM, 4) end
	return s > w.z1
end

-- ---------- dżin ----------
local MOCNIEJ = 1.6 -- o ile więcej boli oszołomionego (1.6 = razem 2.6 raza)
local PROG = { { .74, .57 }, { .45, .3 }, { .27, 0 } } -- [runda] = próg życia w czasie życzenia i w czasie oszołomienia; w trzeciej rundzie próg znika, gdy dżin już urośnie
local function naLampe(w) w.x, w.y, w.z = w.dx, w.dy, 0 end
local SL = { [-1] = { -Q * 5.6, -Q * 5.6 }, [0] = { 0, 0 }, [1] = { Q * 5.6, Q * 5.6 } } -- trzy miejsca na lampy, w rzędzie na ekranie
function Bo.start(n, RU)
	N, G, Be, kot = n, n.G, n.Be, n.kot
	function RU.p2dzin(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.fazaB == nil or not w.ile then
			odprawTyp(w, "p2lampa") odprawTyp(w, "p2dlon")
			w.fazaB, w.ile, w.odp, w.lam, w.dlo, w.hpP, w.pod, w.skoki, w.nrk = w.fazaB or 1, 2, .7, nil, nil, w.hp, nil, nil, nil
		end
		uklad()
		local zy, k = runda(w)
		local st, t = w.stan, w.t
		local kx, ky = w.x + dx, w.y + dy
		if MOKRO[st] then w.bn = (w.bn or .5) - dt if w.bn <= 0 then w.bn = ({ 1.15, .85, .7 })[k] banka(w, kx, ky) end end
		-- oszołomiony dostaje mocniej: to jest nagroda za znalezienie prawdziwej lampy
		if st == "oglusz" and w.hpP and w.hp < w.hpP then w.hp = max(1, w.hp - (w.hpP - w.hp) * MOCNIEJ) end
		-- każde życzenie musi się wydarzyć: dopóki dżin nie dostał w prawdziwej lampie, nie schodzi poniżej progu, a przy progu życzenie kończy się wcześniej
		local pr = PROG[w.fazaB] pr = pr and not (w.fazaB == 3 and (st == "p2wielki" or st == "p2ssie" or st == "oglusz" or KUBKI[st])) and pr[st == "oglusz" and 2 or 1] * w.mhp
		if pr and w.hpP and w.hpP > pr and w.hp < w.hpP and w.hp > 0 then w.hp = max(pr + 1, w.hpP - (w.hpP - w.hp) * math.clamp((w.hpP - pr) / (w.mhp * .1), .02, 1)) end -- im bliżej progu, tym słabiej boli
		local dno = pr and w.hp < pr + w.mhp * .02
		w.hpP = w.hp
		if st == "p2piesc" then
			N.obrot(w, G.cel(w, dx, dy), 300 * dt) w.z = .5 + sin(t * 4) * .15
			local prz = ({ .72, .62, .54 })[k]
			if w.kl > 0 and t > (w.kn or 0) then
				w.kl -= 1 w.kn = t + prz w.ka = (w.ka or 135) + (w.kl % 2 == 0 and 90 or 45)
				local X, Y = wArenie(w, kx + G.zx(w, .5), ky + G.zy(w, .5)) klaszcz(w, X, Y, w.ka, PD)
			end
			if w.kl <= 0 and t > w.kn - prz + PD + .3 then stan(w, "stoi") w.odp = .5 end
		elseif st == "p2spod" then
			N.obrot(w, G.cel(w, dx, dy), 300 * dt) w.z = .5 + sin(t * 4) * .15
			if w.kl > 0 and t > w.kn then w.kl -= 1 w.kn = t + .48 local X, Y = wArenie(w, kx + G.zx(w, .6), ky + G.zy(w, .6)) spod(w, X, Y, .74) end
			if w.kl <= 0 and t > w.kn + .5 then stan(w, "stoi") w.odp = .5 end
		elseif st == "p2wiruje" then
			w.rot += min(1, t / .5) * 900 * dt
			if not w.bum then w.bum = true Be.strefa(w.x, w.y, 4.6, .75, N.sila(w, 20, 25), w, function(X, Y) G.dzwiek("g_wiatr", 1, 1.2) G.wstrzas(4) N.sypnij(X, Y, 3, 26, DYM, 9) end, cD) G.dzwiek("zryw", .8, .5) end
			if t > 1.1 then stan(w, "stoi") w.odp = .4 end
		elseif st == "p2zycz" then
			-- wypowiada życzenie: z lampy rozchodzi się nowa podłoga
			N.obrot(w, 45, 300 * dt) w.z = min(2.2, t * 2.4)
			local X, Y = w.dx, w.dy + .01 lec(w, w.dx - Q * 1.5, w.dy + Q * 1.5, w.z, dt, 3)
			if t > 2.1 then
				w.z = 0
				if zy == 1 then stan(w, "p2nurek") w.skoki, w.bn = ({ 2, 3, 3 })[k], .4
				elseif zy == 2 then stan(w, "p2macha") w.nrk, w.kn, w.mon = 0, 0, {}
				else
					stan(w, "p2wielki") w.pod = true naLampe(w) N.sypnij(w.x, w.y, 3, 50, DYM, 12) G.dzwiek("wielkie", 1, .5) G.wstrzas(12)
					local l, p = wezwij(w, "p2dlon", w.dx - Q * 9, w.dy - Q * 9), wezwij(w, "p2dlon", w.dx + Q * 9, w.dy + Q * 9)
					for i, v in { l, p } do v.z = 12 v.bez = i == 2 or nil stan(v, "p2hwisi") end
					w.dlo, w.nrk, w.kt, w.zs = { l, p }, 0, 0, g:NextInteger(0, 1)
				end
			end
		-- ---------- deszcz ----------
		elseif st == "p2nurek" then
			w.gl = nil w.z = max(-3.2, .8 - t * 9)
			if not w.bum then w.bum = true G.dzwiek("g_plusk", 1, .7) N.sypnij(w.x, w.y, 2, 24, WODA, 8) G.krag(w.x, w.y, 3.4, .4, cW) end
			if t > .5 then w.pod = true w.z = 0 stan(w, w.skoki > 0 and "p2plynie" or "p2sciana") w.kl, w.fal = 0, nil end
		elseif st == "p2plynie" then
			-- krąży pod wodą, widać tylko uszy, gogle i fale
			w.pod = true
			N.obrot(w, G.cel(w, dx, dy) + sin(t * 3) * 50, 260 * dt) local x, y = G.kier(w.rot)
			local X, Y = w.x + x * 8 * dt, w.y + y * 8 * dt if swoja(X + x, Y + y) then w.x, w.y = X, Y else w.rot += 200 * dt end
			if g:NextNumber() < dt * 14 then N.sypnij(w.x, w.y, .6, 1, WODA, 4) end
			if t > 1.9 or t > .9 and d < 3.4 then
				stan(w, "p2chlup") local a, b = wArenie(w, kx + G.zx(w, .75), ky + G.zy(w, .75)) w.sx, w.sy, w.x0, w.y0 = a, b, w.x, w.y
				Be.strefa(a, b, 2.9, 1, N.sila(w, 28, 35), w, function(X_, Y_) G.dzwiek("g_p2chlup", 1, 1) G.dzwiek("wielkie", .8, 1) G.wstrzas(6) N.sypnij(X_, Y_, 2.2, 34, WODA, 11) end)
			end
		elseif st == "p2chlup" then
			local e = min(1, t / .8) w.x, w.y = w.x0 + (w.sx - w.x0) * e, w.y0 + (w.sy - w.y0) * e if e < 1 then w.rot = G.kat(w.sx - w.x0, w.sy - w.y0) end
			if t > 1 then stan(w, "p2skacze") w.pod = nil w.rot = 45 + g:NextInteger(0, 1) * 90 - 45 end
		elseif st == "p2skacze" then
			local e = min(1, t / .62) w.z = sin(e * pi) * 5.4
			if e >= 1 then
				w.z = 0 stan(w, "p2lezy") G.dzwiek("g_p2chlup", 1, .8) G.dzwiek("cialo", 1, .5) G.wstrzas(7) N.sypnij(w.x, w.y, 2.6, 30, WODA, 10)
				Be.fala(w.x, w.y, 2.2, 12, 10, N.sila(w, 18, 23), w, { kolor = cW })
			end
		elseif st == "p2lezy" then
			if t > ({ 1.9, 1.6, 1.4 })[k] then w.skoki = dno and 0 or w.skoki - 1 stan(w, "p2nurek") end
		elseif st == "p2sciana" then
			w.pod = true lec(w, w.dx, w.dy, 0, dt, 2) w.rot = 45
			local ile, co = ({ 1, 2, 2 })[k], ({ 0, 5, 4.6 })[k]
			if w.kl < ile and t > .3 + w.kl * co then sciana(w, ({ 135, 315, 45, 225 })[g:NextInteger(1, w.kl > 0 and 4 or 2)], k) w.kl += 1 end
			if w.fal and t >= w.fal[1] then local f = w.fal[2] w.fal = nil f() end
			if t > .3 + (ile - 1) * co + ZAP[k] + 4.2 then stan(w, "p2ssie") w.x0, w.y0 = w.x, w.y end
		-- ---------- złoto ----------
		elseif st == "p2macha" then
			N.obrot(w, 45, 240 * dt) lec(w, w.dx - Q * 1.5, w.dy + Q * 1.5, .6 + sin(t * 3) * .2, dt, 3)
			local od, n, be, ko, kon = zlotoCz(k)
			local bi = floor((t - od) / be) local cel = n - 1 - (n - 1 - bi) % 2 -- po dojściu do progu posągi przeskakują do ostatnich uderzeń (na te same pola)
			if dno and bi > 1 and bi < cel and (t - od) / be % 1 < .08 then w.t += (cel - bi) * be t = w.t end
			if w.nrk < 3 and t > .4 + w.nrk * 1.25 then w.nrk += 1 local X, Y = wArenie(w, kx + G.zx(w, .6), ky + G.zy(w, .6)) kaskada(w, X, Y, w.nrk) end
			if t > ko + w.kn * SPI[k].co and w.kn < SPI[k].ile then w.kn += 1 spirala(w, w.kn, k) end
			monety(w)
			if t > kon then stan(w, "p2ssie") w.x0, w.y0 = w.x, w.y end
		-- ---------- ogromny ----------
		elseif st == "p2wielki" then
			w.pod = true naLampe(w)
			local l, p = w.dlo and w.dlo[1], w.dlo and w.dlo[2]
			if not l or l.hp <= 0 or p.hp <= 0 then stan(w, "p2ssie") w.x0, w.y0 = w.x, w.y return end
			for _, v in w.dlo do -- cios w dłoń boli całego dżina
				if v.hp < v.mhp then w.hp = max(w.mhp * .01, w.hp - (v.mhp - v.hp) * .85) v.hp = v.mhp w.pasek = 3 end
				v.pasek = 0
			end
			w.hpP = w.hp
			local kon = false
			if t < 1.1 then for i, v in w.dlo do local s = i * 2 - 3 v.t = t lec(v, w.dx + Q * s * 8, w.dy + Q * s * 8, 1.5, dt, 5) end
			else
				w.kt += dt
				local a = PLAN[k][w.nrk + 1]
				if not a then kon = true elseif HU[a](w, w.kt, dt, l, p, kx, ky, k) then w.nrk, w.kt = w.nrk + 1, 0 w.hx, w.pn, w.zd, w.pa = nil, nil, nil, nil l.hx, p.hx = nil, nil end
			end
			if kon or w.hp <= w.mhp * .0101 then for _, v in w.dlo do N.sypnij(v.x, v.y, 2, 26, DYM, 9) usun(v) end w.dlo = nil stan(w, "p2ssie") w.x0, w.y0 = w.x, w.y w.gl = nil end
		-- ---------- trzy lampy ----------
		elseif st == "p2ssie" then
			w.pod = true w.rot = 45
			if not w.bum then w.bum = true G.dzwiek("g_p2ssie", 1, 1) G.dzwiek("chaos", .6, .6) end
			local e = min(1, t / 1) w.x, w.y, w.z = w.x0 + (w.dx - w.x0) * e, w.y0 + (w.dy - w.y0) * e, 0
			if g:NextNumber() < dt * 40 then local a = N.los(0, 360) local x, y = G.kier(a) N.sypnij(w.dx + x * 3, w.dy + y * 3, .3, 1, DYM, 3) end
			if t > 1.2 then
				naLampe(w) stan(w, "p2kubki") w.lam, w.wym, w.blad, w.kn, w.a = {}, 0, 0, .95, nil
				for i = -1, 1 do local v = wezwij(w, "p2lampa", w.dx + SL[i][1], w.dy + SL[i][2]) v.sl, v.praw, v.pod, v.z = i, i == 0 or nil, true, i == 0 and 0 or 7 stan(v, i == 0 and "p2drga" or "stoi") table.insert(w.lam, v) end
				G.dzwiek("puszka", 1, 1.3)
			end
		elseif st == "p2kubki" then
			w.pod = true naLampe(w)
			local ile, D_ = ({ 4, 6, 7 })[k] + zy - 1, ({ .56, .44, .37 })[k]
			for _, v in w.lam do v.pod = true v.t += 0 if t < .9 then if not v.praw then v.z = max(0, 7 - t * t * 24) end else v.z = 0 if v.stan == "p2drga" then stan(v, "stoi") end end end
			if t > w.kn then
				if w.a then local a, b = w.a, w.b a.sl, b.sl = b.sl, a.sl for _, v in { a, b } do v.x, v.y = w.dx + SL[v.sl][1], w.dy + SL[v.sl][2] end w.a = nil end
				if w.wym >= ile then
					stan(w, "p2wybor") for _, v in w.lam do v.pod, v.hp, v.pasek = nil, v.mhp, 0 end G.dzwiek("klik", 1, .7)
				else
					w.wym += 1 local i = g:NextInteger(1, 3) local j = (i + g:NextInteger(0, 1)) % 3 + 1 w.a, w.b, w.k0, w.kn, w.kz = w.lam[i], w.lam[j], t, t + D_, g:NextInteger(0, 1) * 2 - 1 G.dzwiek("szur", .8, 1.1 + w.wym * .05)
				end
			elseif w.a then
				-- jedna jedzie z przodu, druga z tyłu
				local e = (t - w.k0) / D_ e = e * e * (3 - 2 * e)
				for q, v in { w.a, w.b } do
					local A, B = SL[v.sl], SL[(q == 1 and w.b or w.a).sl] local s = (q == 1 and 1 or -1) * w.kz * sin(e * pi) * 2.3
					v.x, v.y = w.dx + A[1] + (B[1] - A[1]) * e + Q * s, w.dy + A[2] + (B[2] - A[2]) * e - Q * s
				end
			end
		elseif st == "p2wybor" then
			w.pod = true naLampe(w)
			local traf
			for i = #w.lam, 1, -1 do local v = w.lam[i]
				if v.zla then if v.t > .95 then N.sypnij(v.x, v.y, 1.6, 26, DYM, 8) usun(v) table.remove(w.lam, i) end
				elseif v.hp < v.mhp or v.hp <= 0 then
					v.hp, v.pasek = v.mhp, 0
					if v.praw then traf = v else
						v.zla, v.pod = true, true w.blad += 1 stan(v, "p2smiech") G.dzwiek("g_smiechM", 1, 1.3)
						Be.strefa(v.x, v.y, 3.2, .85, N.sila(w, 15, 20), w, function() G.dzwiek("wybuch", .6, 1.3) end, cD)
					end
				elseif v.praw and t > 3 and v.stan == "stoi" then stan(v, "p2dymi") G.dzwiek("pyk", .6, .6) end
			end
			if traf or t > 9 then
				local x, y = w.dx, w.dy
				for _, v in w.lam do if v.praw then x, y = v.x, v.y end N.sypnij(v.x, v.y, 1.2, 12, DYM, 6) usun(v) end
				w.lam = nil w.pod = nil w.x, w.y, w.z = x, y, 0
				G.wstrzas(8) G.krag(x, y, 4, .4, cD) N.sypnij(x, y, 2, 34, DYM, 10)
				if traf then stan(w, "oglusz") w.kn = ({ 6, 4.8, 4 })[min(3, w.blad + 1)] w.hpP = w.hp G.dzwiek("wielkie", 1, 1.2) G.dzwiek("rzmetal", 1, .8)
				else stan(w, "p2wyskok") G.dzwiek("g_smiechM", 1, .8) Be.strefa(x, y, 5, .8, N.sila(w, 20, 26), w, nil, cD) end
			end
		elseif st == "oglusz" then w.z = 0 if t > w.kn then w.fazaB = min(240, w.fazaB + 1) stan(w, "p2wyskok") N.sypnij(w.x, w.y, 2, 20, DYM, 8) end
		elseif st == "p2wyskok" then -- otrząsa się i śmieje; to samo, gdy nikt nie wybrał lampy
			w.pod = nil w.z = min(.5, t) N.obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.blad == nil then w.blad = 0 end
			if t > 1 then if w.lam == nil and w.blad and w.hpP and w.nast_ then w.nast_ = nil end stan(w, "stoi") w.odp, w.ile = .3, ({ 2, 3, 3 })[k] end
		elseif st == "ryczy" then if t > .6 then stan(w, "stoi") end
		else
			-- unosi się przy kotku, dym ciągnie się za nim z lampy
			w.pod = nil w.z = .5 + sin(G.czas() * 2.4) * .25
			if not gon then w.stan = "stoi" return end
			w.odp = max(0, (w.odp or .5) - dt)
			N.obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.odp <= 0 then
				if w.ile <= 0 or dno then stan(w, "p2zycz") G.dzwiek("g_gong", 1, .8) return end
				w.ile -= 1
				if d < 3.6 and w.ost ~= "p2wiruje" then w.ost = "p2wiruje" stan(w, "p2wiruje") return end
				w.ost = w.ost == "p2piesc" and "p2spod" or "p2piesc" stan(w, w.ost) w.kn = .1
				w.kl = w.ost == "p2piesc" and ({ 2, 3, 4 })[k] or ({ 3, 4, 5 })[k]
				return
			end
			if d > 6.5 then w.stan = "idzie" N.gonKota(w, dx, dy, 6.6, dt) elseif d < 3.6 then w.stan = "idzie" N.gonKota(w, -dx, -dy, 3.6, dt) else w.stan = "stoi" end
		end
	end
	-- lampy i dłonie rusza dżin; tu tylko sprzątają po sobie, gdy go zabraknie
	function RU.p2lampa(w, dt) w.t += dt w.kx, w.ky = 0, 0 local p = w.pan if not p or p.hp <= 0 or p.czeka or not (p.stan == "p2kubki" or p.stan == "p2wybor") then usun(w) end end
	function RU.p2dlon(w, dt) w.t += dt w.kx, w.ky = 0, 0 local p = w.pan if not p or p.hp <= 0 or p.czeka or p.stan ~= "p2wielki" then usun(w) end end
end

-- ---------- podłoga: rozchodzi się kręgiem od lampy ----------
local pl = { co = 0, r = 99, cel = 0 } -- co = co rozchodzi się teraz (0 zwykła, 1 woda, 2 złoto, 3 obrus), r = dokąd doszło
local LUTY, IND = {}, {} -- barwy podłogi i numer najbliższej barwy z palety planszy (z numerów gra liczy cienie)
local BAR = { { { PAL.p2woda, .72 } }, { { PAL.zloto, .74 }, { PAL.zlotoc, .78 } }, { { PAL.papier, .84 }, { PAL.czerj, .72 }, { PAL.czer, .8 } } }
local function luty(p, co)
	if LUTY.p ~= p then LUTY, IND = { p = p }, {} end
	if not LUTY[co] then
		LUTY[co], IND[co] = {}, {}
		local kr, kg, kb = {}, {}, {}
		for i = 0, 255 do local c = ru32(p.lut, i * 4) kr[i], kg[i], kb[i] = c % 256, c // 256 % 256, c // 65536 % 256 end
		for n, q in BAR[co] do
			local l, d, b = buffer.create(1024), buffer.create(256), R.hx(q[1])
			local br, bg, bb = b[1], b[2], b[3]
			for i = 0, 255 do
				wu32(l, i * 4, R.u32(R.mix({ kr[i], kg[i], kb[i] }, b, q[2])))
				local x, y, z = kr[i] + (br - kr[i]) * q[2], kg[i] + (bg - kg[i]) * q[2], kb[i] + (bb - kb[i]) * q[2]
				local naj, jak = i, 1e9
				for j = 0, 255 do local e = abs(kr[j] - x) + abs(kg[j] - y) + abs(kb[j] - z) if e < jak then naj, jak = j, e end end
				wu8(d, i, naj)
			end
			LUTY[co][n], IND[co][n] = l, d
		end
	end
	return LUTY[co], IND[co]
end
-- kopia numerów barw z całej areny: z niej wraca zwykła podłoga
local za = nil -- { p, b, x0, y0, w, h }
local function zapas(p)
	if za and za.p == p then return end
	local o, x0, x1, y0, y1 = p.obs, 1e9, 0, 1e9, 0
	for i = o.od[NRP], o.od[NRP] + o.ile[NRP] - 1 do local y, a, b = ru16(o.b, i * 6), ru16(o.b, i * 6 + 2), ru16(o.b, i * 6 + 4) x0, x1, y0, y1 = min(x0, a), max(x1, b), min(y0, y), max(y1, y) end
	za = { p = p, x0 = x0, y0 = y0, w = x1 - x0 + 1, h = y1 - y0 + 1 }
	za.b = buffer.create(za.w * za.h)
	for y = 0, za.h - 1 do buffer.copy(za.b, y * za.w, p.kol, (y + y0) * p.w + x0, za.w) end
end
local function oddaj() if za and za.brud then za.brud = false for y = 0, za.h - 1 do buffer.copy(za.p.kol, (y + za.y0) * za.p.w + za.x0, za.b, y * za.w, za.w) end end end
local function maluj(p, co, r0, r1, X, Y)
	zapas(p)
	local o, w, kol, zn, wy, mapa = p.obs, p.w, p.kol, p.znak, p.wys, p.mapa
	local L, I = nil, nil if co > 0 then L, I = luty(p, co) za.brud = true end
	local A, B, C = L and L[1] or p.lut, L and L[2], L and L[3]
	local IA, IB, IC = I and I[1], I and I[2], I and I[3]
	local W2, H2 = w // 2, p.h // 2
	local Cx, Cy = W2 + (X + Y) * 15, H2 + (X - Y) * 9
	local X9, Y9 = floor(X * 90 + .5) - 180, floor(Y * 90 + .5) - 180
	local zb = za.b
	local function pas(y, od, do_)
		local r = y * w local a5 = (y - H2) * 5 local s = (y - za.y0) * za.w - za.x0 - r
		for x = r + od, r + do_ do
			local z = ru8(zn, x)
			if z < 4 and z % 2 == 1 and ru8(wy, x) < 19 then
				local a3 = (x - r - W2) * 3
				local k = ru8(zb, x + s)
				if co == 0 then wu32(mapa, x * 4, ru32(A, k * 4)) wu8(kol, x, k)
				elseif co == 1 then wu32(mapa, x * 4, ((a3 + a5) % 180 < 3 or (a3 - a5) % 180 < 3) and cW or ru32(A, k * 4)) wu8(kol, x, ru8(IA, k))
				else
					local a, b = a3 + a5 - X9, a3 - a5 - Y9
					local n
					if co == 2 then n = (a // 360 + b // 360) % 2 else n = a // 135 % 2 + b // 135 % 2 end
					wu32(mapa, x * 4, co == 2 and (a % 360 < 5 or b % 360 < 5) and cZ or ru32(n == 0 and A or n == 1 and B or C, k * 4)) wu8(kol, x, ru8(n == 0 and IA or n == 1 and IB or IC, k))
				end
			end
		end
	end
	for i = o.od[NRP], o.od[NRP] + o.ile[NRP] - 1 do
		local y, x0, x1 = ru16(o.b, i * 6), ru16(o.b, i * 6 + 2), ru16(o.b, i * 6 + 4) - 1
		local d = abs(y - Cy) / 12.73
		if d < r1 then
			local h1 = sqrt(r1 * r1 - d * d) * 21.21 local h0 = d < r0 and sqrt(r0 * r0 - d * d) * 21.21 or 0
			local a, b, e, f = max(x0, floor(Cx - h1)), min(x1, floor(Cx - h0)), max(x0, floor(Cx + h0) + 1), min(x1, floor(Cx + h1))
			if a <= b then pas(y, a, b) end
			if e <= f then pas(y, e, f) end
		end
	end
end
Bo.podl = pl
local MAXR = 40

-- ---------- co klatkę u każdego gracza ----------
local ba = nil -- bańka dookoła własnego kotka: { t, x, y }; win = ta, która przenosi nad falą, h = jak wysoko, pek = od kiedy pękła
local sz = nil -- które uderzenie szachownicy już ma swoje pola
local st_ = { r = {} } -- rzeczy na stole: r[i] = { t, x, y } od chwili, gdy zgarnęła je dłoń
local tw = { x = 0, y = 0, z = -9 } -- ogromna twarz
Bo.rzeczy, Bo.twarz = st_, tw
local STOL = { { 1, -7, 5 }, { 2, 7, 7 }, { 3, 9, -4 }, { 4, -3, -9 }, { 5, -11, -3 }, { 2, -4, 12 }, { 3, 2, 14 }, { 1, 11, 3 } }
local function szukaj()
	local w = wo.w
	if w and w.typ == "p2dzin" and table.find(G.wrogowie, w) then return w end
	for _, v in G.wrogowie do if v.typ == "p2dzin" then wo.w = v return v end end
	wo.w = nil
	return nil
end
Bo.szukaj = szukaj
local BAN = { { '"I WISH FOR RAIN!"', '"MORE RAIN!"', "roll out of the bubbles" }, { '"I WISH FOR GOLD!"', '"MORE GOLD!"', "step to the beat" }, { '"I WISH TO BE HUGE!"', '"EVEN BIGGER!"', "mind the thumbs" } }
function Bo.krok(dt)
	uklad()
	local w = szukaj()
	local zywy = w and w.hp > 0 and not w.czeka
	local st = zywy and w.stan or nil
	wo.kx, wo.ky = kot.x, kot.y if kot.hp <= 0 then wo.kx = nil end
	if zywy and not (G.gosc and G.gosc()) then if swoja(w.x, w.y) then wo.dx, wo.dy = w.x, w.y elseif wo.dx then w.x, w.y = wo.dx, wo.dy end end
	local zy, k = 1, 1 if zywy then zy, k = runda(w) end
	if st ~= wo.st then
		if st == "p2zycz" then pcall(function() require(script.Parent.Kampania).baner(BAN[zy][k > 1 and 2 or 1], BAN[zy][3], ({ cW, cZ, cD })[zy]) end)
		elseif st == "p2sciana" then pcall(function() require(script.Parent.Kampania).napis("BIG WAVE! HOP IN A BUBBLE!", cW) end)
		elseif st == "p2kubki" then pcall(function() require(script.Parent.Kampania).baner("WHICH LAMP?", "follow the shaking one", cZ) end)
		elseif st == "oglusz" then pcall(function() require(script.Parent.Kampania).napis("DIZZY DJINN!", cZ) end) end
		if st == "p2wielki" then table.clear(st_.r) end
		wo.st = st
	end
	-- podłoga
	local cel = st and ZYCZ[st] and (st ~= "p2zycz" or w.t > .7) and zy or 0
	local p = O.wczytajPlansze("pus2")
	if pl.p ~= p then pl.p, pl.co, pl.r = p, 0, MAXR end
	if w and p.obs and p.mg and p.mg.krok and p.mg.krok[NRP] == O.STOP then
		if cel ~= pl.co then pl.co, pl.r = cel, 0 end
		if pl.r < MAXR then local r = min(MAXR, pl.r + dt * 26) maluj(p, pl.co, pl.r, r, w.dx, w.dy) pl.r = r end
	end
	-- bańka łapie tego, kto stoi pod nią, i unosi go, dopóki się nie przeturla
	for _, q in Be.poc do if q.typ == "p2banka" and not q.byl and q.t >= q.dl - dt * 1.5 then
		q.byl = true
		if not ba and kot.hp > 0 and kot.niet <= 0 and kot.anim ~= "zryw" and (kot.x - q.X) ^ 2 + (kot.y - q.Y) ^ 2 < 4.4 then ba = { t = 0, x = kot.x, y = kot.y } G.dzwiek("g_babelki", 1, .8) if not wo.rada then wo.rada = true pcall(function() require(script.Parent.Kampania).napis("ROLL TO POP IT!", cW) end) end end
	end end
	-- jedna fala uderza raz: kogo już zmoczyła, tego reszta wody tylko opływa
	if st == "p2sciana" and (kot.mig or 0) > .75 then wo.mokry = 1.1 end
	if (wo.mokry or 0) > 0 then wo.mokry -= dt kot.niet = max(kot.niet, .1) end
	-- bańka, która czeka na falę: wystarczy w nią wejść
	if not ba and kot.hp > 0 and kot.zz <= 0 and not kot.scena and kot.anim ~= "skill" then for _, q in Be.poc do if q.typ == "p2winda" and q.t > .6 and (kot.x - q.x) ^ 2 + (kot.y - q.y) ^ 2 < 3 then
		ba = { t = 0, x = q.x, y = q.y, win = true, h = 0 } q.dl = 0 if kot.anim ~= "tnie" then kot.anim, kot.t = "stoi", 0 end
		G.dzwiek("g_babelki", 1, 1.2) N.sypnij(q.x, q.y, 1, 10, WODA, 5) break
	end end end
	if ba and not ba.win and st == "p2sciana" then ba.win, ba.t, ba.h = true, 0, 0 end -- zwykła bańka też zabiera nad falę i już nie boli
	if ba and ba.win then
		ba.t += dt
		if kot.hp <= 0 or kot.scena or not zywy then ba, kot.zz = nil, 0
		elseif ba.pek then -- pękła za falą: kotek spada na cztery łapy
			ba.pek += dt kot.zz = max(0, ba.h * (1 - (ba.pek / .24) ^ 2))
			if ba.pek > .24 then ba, kot.zz = nil, 0 G.dzwiek("krok", 1, .7) N.sypnij(kot.x, kot.y, .8, 8, WODA, 4) end
		else
			-- czy fala dopiero nadciąga; leci się jej naprzeciw
			local nad = false
			for _, q in Be.poc do
				if q.typ == "p2fala" and q.stoi then if q.t > ba.t + .3 then nad = true end
				elseif q.typ == "p2fala" or q.typ == "p2piana" then
					local s = (kot.x - q.x) * q.vx / FV + (kot.y - q.y) * q.vy / FV
					if abs((kot.x - q.x) * q.vy / FV - (kot.y - q.y) * q.vx / FV) < 3.4 and s > -q.r - .7 then
						nad = true
						if s < 9 and not ba.ruch then ba.ruch = true local X, Y = ba.x - q.vx / FV * 3 * dt, ba.y - q.vy / FV * 3 * dt if swoja(X, Y) and not G.zajete(X, Y) then ba.x, ba.y = X, Y end end
					end
				end
			end
			ba.ruch = nil
			ba.h = (1 - (1 - min(1, ba.t / .4)) ^ 2) * 2.6 + sin(ba.t * 4) * .14
			local e = 1 - math.exp(-14 * dt) kot.x += (ba.x - kot.x) * e kot.y += (ba.y - kot.y) * e kot.vx, kot.vy, kot.zz, kot.niet = 0, 0, ba.h, max(kot.niet, .12)
			if not nad and ba.t > .5 or ba.t > 8 then ba.pek = 0 G.dzwiek("pyk", 1, 1) N.sypnij(kot.x, kot.y, 1.2, 22, WODA, 7) end
		end
	elseif ba then
		ba.t += dt
		if kot.hp <= 0 or kot.scena or not zywy then ba = nil
		elseif kot.anim == "zryw" then ba = nil G.dzwiek("pyk", 1, 1.2) N.sypnij(kot.x, kot.y, 1, 16, WODA, 7)
		elseif ba.t > 1.9 then
			ba = nil G.dzwiek("pyk", 1, .7) N.sypnij(kot.x, kot.y, 1, 20, WODA, 7) G.boli(N.sila(w, 20, 25), 0, 0, 0, w)
		else
			kot.x, kot.y, kot.vx, kot.vy = ba.x, ba.y, 0, 0
			local h = min(1, ba.t / .7) * 2.2 + sin(ba.t * 5) * .15
			if kot.st and kot.st.s and kot.st.s.z then kot.st.s.z[1], kot.st.s.z[2] = h, 0 end
		end
	end
	Bo.ba = ba
	-- monety jadą po spirali: skąd wyszły i w którą stronę skręcają, widać z miejsca i kierunku, w jakim ruszyły
	if w then for _, m in Be.poc do if m.typ == "p2kolo" then
		local q = SPI[k]
		if not m.sp then
			local x, y = m.x - w.dx, m.y - w.dy local r = max(SR, sqrt(x * x + y * y)) local s = x * m.vy - y * m.vx > 0 and 1 or -1
			m.sp = { a = math.atan2(y, x) - s * (r - SR) / q.b, s = s } m.sp.r = kresSpirali(w, q, m.sp.a, s) Bo.pocisk(m)
		end
		if not m.stoi then
			local r, s = sqrt(SR * SR + 2 * q.b * q.v * m.t), m.sp.s local e = m.sp.a + s * (r - SR) / q.b local c, i = cos(e), sin(e) local n = q.v / sqrt(r * r + q.b * q.b)
			m.x, m.y, m.vx, m.vy, m.sr = w.dx + c * r, w.dy + i * r, (c * q.b - s * i * r) * n, (i * q.b + s * c * r) * n, r
		end
	end end end
	-- szachownica: pola, na które za chwilę spadną posągi
	if st == "p2macha" then
		local od, n, be = zlotoCz(k) local b = floor((w.t - od) / be)
		if b >= 0 and b < n and b ~= sz then
			sz = b
			local i0, j0 = floor((kot.x - w.dx + 2) / 4), floor((kot.y - w.dy + 2) / 4)
			for i = i0 - 3, i0 + 3 do for j = j0 - 3, j0 + 3 do
				local X, Y = w.dx + i * 4, w.dy + j * 4
				if (i + j) % 2 == b % 2 and swoja(X, Y) then local s = Be.pas(X, Y + 1.7, 0, 3.4, 1.7, be * PAD, N.sila(w, 21, 26), w, nil) s.wy = true end
			end end
		end
		local e = ((w.t - od) / be) % 1
		if b >= 0 and b < n and e >= PAD and wo.bit ~= b then wo.bit = b G.dzwiek("g_gong", .55, b % 2 == 0 and 1 or 1.25) G.dzwiek("rzmetal", .5, .7) G.wstrzas(3) end
	else sz, wo.bit = nil, nil end
	-- stół olbrzyma: rzeczy spadają na obrus, dłoń je zmiata, a kotek się o nie opiera
	if st == "p2wielki" then
		for i, q in STOL do
			local X, Y = w.dx + q[2], w.dy + q[3]
			if not st_.r[i] and w.t > .5 and swoja(X, Y) then
				local a, b = kot.x - X, kot.y - Y local n = sqrt(a * a + b * b)
				if n < 1.7 and n > .05 and kot.anim ~= "zryw" then G.rusz(kot, a / n * (1.7 - n), b / n * (1.7 - n)) end
				for _, v in G.wrogowie do if v.typ == "p2dlon" and v.hp > 0 and v.stan == "p2hzgarnia" and v.t > ZGA then
					local x, y = G.kier(v.rot) local s, bok = (X - v.x) * x + (Y - v.y) * y, abs((X - v.x) * y - (Y - v.y) * x)
					if s < 1.5 and bok < 7 then st_.r[i] = { t = 0, x = x, y = y } G.dzwiek(q[1] == 1 and "rozbicie" or "drewno", .7, 1.2) end
				end end
			end
		end
		for _, q in st_.r do q.t += dt end
		-- twarz jest zawsze za górną krawędzią, ale nie dalej, niż sięga ekran
		local _, s1 = odcinek(w.dx, w.dy, -Q, Q)
		local bok, gora = (kot.x - w.dx) * Q + (kot.y - w.dy) * Q, (kot.y - w.dy) * Q - (kot.x - w.dx) * Q
		local cg = min((s1 or 14) + 1.5, gora + 10.5) local cb = math.clamp(bok * .7, -12, 12)
		if w.t < .1 then tw.b, tw.g, tw.z = cb, cg, -8 end
		local e = 1 - math.exp(-3 * dt) tw.b += (cb - (tw.b or cb)) * e tw.b = tw.b or cb tw.g = (tw.g or cg) + (cg - (tw.g or cg)) * e tw.z += (0 - tw.z) * e
		tw.x, tw.y = w.dx + tw.b * Q - tw.g * Q, w.dy + tw.b * Q + tw.g * Q
	end
end
function Bo.czysc() if ba and ba.win and kot then kot.zz = 0 end oddaj() if pl.co ~= 0 then pl.co, pl.r = -1, 0 end ba, sz = nil, nil wo.dx, wo.dy, wo.kx = nil, nil, nil table.clear(st_.r) end
-- ruch pocisków liczony u każdego: pięści wysuwają się z dywanika i zderzają
function Bo.pocisk(p)
	if p.typ == "p2piesc" then
		local r = floor((G.kat(p.vx, p.vy) % 360) / 45 + .5) % 8
		if p.vx == 0 and p.vy == 0 then r = 1 end
		p.fr = function() return r end
	elseif p.typ == "p2dywan" or p.typ == "p2kurz" then p.fr = function(q) return floor(q.t * 9) % 4 end
	elseif p.typ == "p2moneta" then p.fr = function(q) return floor(q.t * 12 + p.x) % 8 end
	elseif p.typ == "p2kolo" then p.fr = function(q) return floor((G.kat(q.vx or 0, q.vy or 1) % 180) / 45 + .5) % 4 * 4 + floor(q.t * 14) % 4 end -- sieć pyta o klatkę samym czasem, bez kierunku
	elseif p.typ == "p2winda" or p.typ == "p2piana" then p.fr = function(q) return floor(q.t * 7) % 4 end
	elseif p.typ == "p2banka" then p.fr = function(q) return floor(q.t * 7) % 4 end
	elseif p.typ == "p2fala" then p.fr = p.stoi and function(q) return min(3, floor(q.t / p.dl * 4)) end or function(q) return 4 + floor(q.t * 9) % 4 end
	elseif p.typ == "p2cukier" then p.fr = function() return 2 end end
end
function Bo.piesci() -- położenie pięści i baniek w tej klatce
	for _, p in Be.poc do if p.typ == "p2winda" then
		if not p.moj then p.moj = true Bo.pocisk(p) end
		p.z = p.t < .6 and 11 * (1 - (p.t / .6) ^ 2) or .3 + abs(sin((p.t - .6) * 3)) * .35
	elseif p.typ == "p2kolo" and p.stoi then p.z = p.t < .3 and sin(p.t / .3 * pi) * 2 or 0
	elseif p.typ == "p2piesc" and p.X0 then
		local ud = p.r or .9 -- chwila ciosu
		if p.X == p.X0 and p.Y == p.Y0 then p.z = p.t < ud - .14 and -3.4 + p.t / (ud - .14) * 1.4 or min(1.8, -2 + (p.t - ud + .14) / .14 * 3.8)
		else local e = p.t < ud - .16 and -.05 * sin(p.t * 20) or min(1, (p.t - ud + .16) / .16) p.x, p.y, p.z = p.X0 + (p.X - p.X0) * e, p.Y0 + (p.Y - p.Y0) * e, p.t < .28 and -2.4 + p.t / .28 * 2.6 or .2 end
	end end
end
local PUSTY = { col = buffer.create(4), z = buffer.create(1), w = 1, h = 1, ox = 0, oy = 0 }
Bo.PUSTY = PUSTY
Bo.POC = { p2piesc = D.piesc, p2dywan = D.dywanik, p2moneta = D.moneta, p2kolo = D.kolo, p2banka = D.banka, p2fala = D.fala, p2piana = D.piana, p2winda = D.winda, p2cukier = function() return D.zeStolu(2) end, p2kurz = function(f) return D.dym(f, 2, 0) end }

-- ---------- na ziemi i dookoła ----------
function Bo.podloga(ekran, O_)
	local w = szukaj()
	if not w or w.hp <= 0 or w.czeka then return end
	local st, t = w.stan, G.czas()
	local zy = runda(w)
	if zy == 1 and ZYCZ[st] and st ~= "p2zycz" then
		-- krople robią kręgi na wodzie
		for i = 0, 9 do local e = (t * .9 + i * .37) % 1 local n = floor(t * .9 + i * .37) local x, y = kot.x + sin(n * 12.9 + i * 7.1) * 11, kot.y + cos(n * 7.7 + i * 3.3) * 11 if swoja(x, y) then local X, Y = ekran(x, y) O_.krag(X, Y, .3 + e * 1.3, 0, cP) end end
		if w.pod then local X, Y = ekran(w.x, w.y) for i = 0, 1 do O_.krag(X, Y, 1.8 + (t * 1.6 + i * .8) % 1.6, 0, cP) end end
	end
	-- zanim ruszy fala, po podłodze biegną od brzegu strużki wody: widać, skąd przyjdzie i dokąd
	if st == "p2sciana" then for _, m in Be.poc do if m.typ == "p2fala" and m.stoi then
		local u, v = m.vx / FV, m.vy / FV
		if not m.kon then local n = 0 for s = 1, 60 do if swoja(m.x + u * s, m.y + v * s) then n = s end end m.kon = n end
		local X, Y = ekran(m.x, m.y) O_.pasmo(X, Y, (u + v) * Q, (u - v) * Q, 0, m.kon * min(1, m.t / (m.dl - .5)), .5, 1, cW, cP)
	end end end
	-- tor spirali: najpierw całe ramię, potem kawałek przed każdą monetą (chyba że już widać tor następnej spirali)
	if st == "p2macha" then
		local _, k = runda(w) local q = SPI[k] local cale = false
		for _, m in Be.poc do if m.typ == "p2kolo" and m.stoi then cale = true break end end
		for _, m in Be.poc do if m.typ == "p2kolo" and m.sp and (m.stoi or not cale) then
			local r, kon = m.stoi and SR or m.sr or SR, m.sp.r local f = m.stoi and min(.95, m.t / SZAP) or .95
			if not m.stoi then kon = min(kon, r + 4) end
			while r < kon do
				local d = min(kon - r, 1.7 * q.b / sqrt(r * r + q.b * q.b))
				local x, y = naSpirali(q, m.sp.a, m.sp.s, r) local x1, y1 = naSpirali(q, m.sp.a, m.sp.s, r + d) local a, b = x1 - x, y1 - y local n = sqrt(a * a + b * b) if n < .05 then break end
				local X, Y = ekran(w.dx + x, w.dy + y) O_.pasmo(X, Y, (a + b) / n * Q, (a - b) / n * Q, -.12, n + .12, 1.5, f, cC, cC)
				r += d
			end
		end end
	end
	if st == "p2wybor" then for _, v in G.wrogowie do if v.typ == "p2lampa" and v.hp > 0 and not v.pod then local X, Y = ekran(v.x, v.y) O_.krag(X, Y, 1.9 + sin(t * 6) * .12, 0, cZ) end end end
end
-- jedna kropla deszczu
local function kropla() local o = R.model(0, 1) o:m(0, 0, 0, 1.2, 1.2, 13, PAL.p2wodaj) o:m(0, 0, 0, 1.2, 1.2, 4, PAL.papier) return R.duszek(o, { cien = false }) end
local function lampaWid(w) return not KUBKI[w.stan] end
local PALE = {}
function Bo.duszki(dodaj, duszek, czas)
	Bo.piesci()
	local w = szukaj()
	if Bo.po and (not w or w.hp <= 0) then dodaj(duszek("p2L001", D.lampa, 0, 0, 1), Bo.po, Bo.po.z or 0) if Bo.po.tab then dodaj(duszek("p2tab", D.tabliczka), { x = Bo.po.x + 1.7, y = Bo.po.y - 1.9 }, 0) end return end
	if not w or w.hp <= 0 and not w.kona then return end
	local st, t = w.stan, w.t
	local lx, ly = w.dx, w.dy
	local M = { x = lx, y = ly }
	if w.czeka or w.ukr then
		-- lampa śpi na środku i czasem drgnie
		local p = pl.p local jas = p and p.mg and (p.mg.krok or {})[NRP] or 0
		if jas > 2 then local an = czas % 3.4 < .4 and 1 or 0 local f = an == 1 and floor(czas * 16) % 2 or 0 dodaj(duszek(`p2L{an}{f}1`, D.lampa, an, f, 1), M, 0) end
		return
	end
	if w.kona or st == "scena" or lampaWid(w) then
		local an, f = 0, 0
		if st == "p2ssie" or w.lamD or st == "p2macha" and t > select(4, zlotoCz(select(2, runda(w)))) then an, f = 1, floor(czas * 18) % 2 end
		if not Bo.po then dodaj(duszek(`p2L{an}{f}1`, D.lampa, an, f, 1), M, 0) end
	end
	if w.kona or st == "scena" then return end
	local zy = runda(w)
	-- smuga dymu od lampy do dżina
	if not w.pod then
		local a, b = w.x - lx, w.y - ly local n = sqrt(a * a + b * b)
		if n > 1.6 then local ile = math.clamp(floor(n / 1.5), 1, 9) for i = 1, ile do local e = i / (ile + 1) local f = (floor(czas * 5) + i) % 4 local wy = ZYCZ[st] and st ~= "p2zycz" and zy < 3 and zy or 0
			local bok = sin(czas * 3 + i * 1.3) * .5 * sin(e * pi) dodaj(duszek(`p2dy{f}{2 - (i % 2)}{wy}`, D.dym, f, 2 - (i % 2), wy), { x = lx + a * e - b / n * bok, y = ly + b * e + a / n * bok }, .3 + sin(e * pi) * .5 + (1 - e) * .5) end end
	end
	if zy == 1 and ZYCZ[st] and (st ~= "p2zycz" or t > 1) then
		for i = 0, 21 do local c = czas * 1.9 + i * .618 local e, q = c % 1, floor(c) dodaj(duszek("p2kropla", kropla), { x = kot.x + sin(q * 12.9 + i * 78.2) * 15, y = kot.y + cos(q * 37.7 + i * 11.3) * 15 }, 11 * (1 - e)) end
	end
	if ba and not ba.pek then local f = floor(czas * 7) % 4 dodaj(duszek("bep2banka" .. f, D.banka, f), { x = kot.x + .05, y = kot.y - .05 }, max(0, (ba.win and ba.h or kot.st and kot.st.s and kot.st.s.z and kot.st.s.z[1] or 0) - .5)) end
	if st == "p2sciana" then for _, q in require(script.Parent.Razem).inni do if q.gotowy and q.hp > 0 and q.zz > 1 and q.anim ~= "skill" then local f = floor(czas * 7) % 4 dodaj(duszek("bep2banka" .. f, D.banka, f), { x = q.x + .05, y = q.y - .05 }, q.zz - .5) end end end
	-- złote koty skaczą z pola na pole; każdy chodzi tam i z powrotem
	if st == "p2macha" then
		local _, k = runda(w) local od, n, be = zlotoCz(k) local c = (t - od) / be local b = floor(c)
		if c > -.6 and c < n + .5 then
			local e = c - b local kon = b >= n
			if b < 0 then b, e = 0, 0 end
			if kon then b = n - 1 e = 1 end
			local s = b % 2 == 0 and 1 or -1 -- skąd przyszedł: z sąsiedniego pola
			local i0, j0 = floor((kot.x - lx + 2) / 4), floor((kot.y - ly + 2) / 4)
			local h = math.clamp((e - .2) / (PAD - .2), 0, 1)
			for i = i0 - 4, i0 + 4 do for j = j0 - 3, j0 + 3 do
				local X, Y = lx + i * 4, ly + j * 4
				if (i + j) % 2 == b % 2 and swoja(X, Y) then
					local x, z = X, 0
					if b == 0 then z = 12 * (1 - h * h) if c < 0 then z = 12 end else x, z = X + 4 * s * (1 - h), sin(h * pi) * 2.6 end
					if kon then z = (c - n) * 26 end
					local f = (h > 0 and h < 1 or kon) and 1 or (h >= 1 and e < .95) and 2 or 0
					if not (b == 0 and c < 0) then dodaj(duszek("p2pos" .. f, D.posag, f), { x = x, y = Y }, z) end
				end
			end end
		end
	end
	if st == "p2wielki" then
		for i, q in STOL do
			local r = st_.r[i] local X, Y = lx + q[2], ly + q[3]
			if swoja(X, Y) then
				if not r then dodaj(duszek("p2st" .. q[1], D.zeStolu, q[1]), { x = X, y = Y }, max(0, 12 - (t - .1 * i) ^ 2 * 40))
				elseif r.t < .8 then dodaj(duszek("p2st" .. q[1], D.zeStolu, q[1]), { x = X + r.x * r.t * 26, y = Y + r.y * r.t * 26 }, sin(min(1, r.t / .8) * pi) * 5) end
			end
		end
		local an, f = "ot", floor(czas * 1.4) % 5 == 0 and 1 or 0
		for _, v in G.wrogowie do if v.typ == "p2dlon" and v.hp > 0 then
			if v.bl > 0 then an, f = "au", 0 elseif an ~= "au" then
				if v.stan == "p2hklask" then an, f = v.t < KLA and "zly" or "sm", v.t < KLA and 0 or floor(czas * 8) % 2 elseif v.stan == "p2hzgarnia" then an, f = "dmucha", floor(czas * 6) % 2 elseif v.stan == "p2hpstryk" then an, f = "sm", floor(czas * 5) % 2 elseif v.stan == "p2hbebni" then an, f = "zly", 0 end
			end
			-- przedramię: kłęby dymu od nadgarstka w stronę twarzy
			local a, b = tw.x - v.x, tw.y - v.y
			for i = 1, 5 do local e = i * .15 local q = (floor(czas * 5) + i) % 4 dodaj(duszek(`p2dy{q}{4 - i % 2}0`, D.dym, q, 4 - i % 2, 0), { x = v.x + a * e, y = v.y + b * e }, v.z + .8 + i * .9 + sin(czas * 3 + i) * .2) end
		end end
		dodaj(duszek(`p2T{an}{f}`, D.twarz, an, f), tw, tw.z + sin(czas * 1.6) * .2)
	end
end

-- ---------- obrazek ----------
function Bo.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "p2lampa" then
		local an, f = 0, 0
		if st == "p2drga" then an, f = 1, floor(czas * 16) % 2 elseif st == "p2smiech" then an, f = 2, floor(czas * 11) % 2 elseif st == "p2dymi" then an, f = 3, floor(czas * 5) % 4 end
		return duszek(`p2L{an}{f}1`, D.lampa, an, f, 1)
	elseif w.typ == "p2dlon" then
		local an, f = "wisi", floor(czas * 2) % 2
		if st == "p2hklask" then an, f = "plaska", t < KLA - .1 and 0 or 1
		elseif st == "p2hpstryk" then an, f = "pstryk", t < .5 and 0 or t < .8 and 1 or 2
		elseif st == "p2hbebni" then an, f = "puka", floor(t * 7) % 2
		elseif st == "p2hzgarnia" then an, f = "brzeg", 0 end
		r = floor((r + 1) / 2) % 8 * 2
		local q = w.bez and 1 or -1
		return duszek(`p2H{q}{an}{r}{f}`, D.dlon, r * 22.5, q, an, f)
	end
	local zy = runda(w)
	local an, f, wy, sk = "stoi", floor(czas * 4) % 4, 0, 1
	if st == "scena" then
		an, f, sk = w.an or "pusty", w.fr or 0, w.sk or 1
		if an == "pusty" then return PUSTY elseif an == "lej" then return duszek(`p2lej{f}0{floor(czas * 10) % 4}`, D.lej, f, 0, floor(czas * 10) % 4) elseif an == "balon" then return duszek(`p2bal{r}{f}{sk}`, D.balon, r * 22.5, f, sk) end
	elseif st == "idzie" then an = "idzie"
	elseif st == "p2piesc" or st == "p2spod" then local e = (t % .72) if t < .12 then an, f = "rozklada", 0 elseif e < .5 then an, f = "rozklada", 1 else an, f = "klaszcze", floor(czas * 9) % 2 end
	elseif st == "p2wiruje" then an, f = "rozklada", 1
	elseif st == "p2zycz" then an, f, wy = "zyczy", floor(czas * 8) % 2, t > 1.1 and zy < 3 and zy or 0
	elseif st == "p2nurek" then an, f, wy = "skacze", 1, 1
	elseif st == "p2plynie" or st == "p2chlup" then r = floor((r + 1) / 2) % 8 * 2 f = floor(czas * 6) % 4 return duszek(`p2pl{r}{f}`, D.pletwa, r * 22.5, f)
	elseif st == "p2skacze" then an, f, wy = "skacze", t < .34 and 0 or 1, 1
	elseif st == "p2lezy" then an, f, wy = "oglusz", floor(czas * 5) % 2, 1
	elseif st == "p2sciana" then return PUSTY
	elseif st == "p2macha" then an, wy = "macha", 2
	elseif st == "p2wielki" or KUBKI[st] then return PUSTY
	elseif st == "p2ssie" then
		if t > 1 then return PUSTY end
		local e = min(3, floor(t / .25)) wy = zy < 3 and zy or 0 return duszek(`p2lej{e}{wy}{floor(czas * 12) % 4}`, D.lej, e, wy, floor(czas * 12) % 4)
	elseif st == "oglusz" then an, f = "oglusz", floor(czas * 5) % 2
	elseif st == "p2wyskok" or st == "ryczy" then an, f = "smiech", floor(czas * 8) % 4 end
	r = floor((r + 1) / 2) % 8 * 2
	return duszek(`p2Z{an}{r}{f}{wy}{sk}`, D.dzin, r * 22.5, an, f, wy, sk)
end
function Bo.zadania(l, duszek)
	local function d(...) local q = { ... } table.insert(l, function() duszek(table.unpack(q)) end) end
	for r = 0, 14, 2 do
		for an, n in { stoi = 4, idzie = 4, rozklada = 2, klaszcze = 2, smiech = 4, oglusz = 2 } do for f = 0, n - 1 do d(`p2Z{an}{r}{f}01`, D.dzin, r * 22.5, an, f, 0, 1) end end
		for f = 0, 3 do d(`p2pl{r}{f}`, D.pletwa, r * 22.5, f) end
	end
	for f = 0, 3 do d(`p2Zmacha2{f}21`, D.dzin, 45, "macha", f, 2, 1) end
	for f = 0, 1 do for wy = 0, 2 do d(`p2Zzyczy2{f}{wy}1`, D.dzin, 45, "zyczy", f, wy, 1) end end
	for e = 0, 3 do for f = 0, 3 do for wy = 0, 2 do d(`p2lej{e}{wy}{f}`, D.lej, e, wy, f) end end end
	for an, n in { ot = 2, zly = 1, sm = 2, dmucha = 2, au = 1 } do for f = 0, n - 1 do d(`p2T{an}{f}`, D.twarz, an, f) end end
	for f = 0, 2 do d("p2pos" .. f, D.posag, f) end
	for f = 0, 3 do for q = 1, 4 do d(`p2dy{f}{q}0`, D.dym, f, q, 0) end end
	for q = -1, 1, 2 do
		local r = q < 0 and 6 or 14
		for f = 0, 1 do d(`p2H{q}plaska{r}{f}`, D.dlon, r * 22.5, q, "plaska", f) d(`p2H{q}puka2{f}`, D.dlon, 45, q, "puka", f) d(`p2H{q}wisi2{f}`, D.dlon, 45, q, "wisi", f) end d(`p2H{q}brzeg{r}0`, D.dlon, r * 22.5, q, "brzeg", 0)
	end
	for k, n in { p2piesc = 8, p2dywan = 4, p2moneta = 8, p2kolo = 16, p2banka = 4, p2fala = 8, p2piana = 4, p2winda = 4 } do for f = 0, n - 1 do d("be" .. k .. f, Bo.POC[k], f) end end
end

-- ---------- wejście: lampa drży, z dziobka leci dym, a dym okazuje się kotem ----------
Bo.SCENA = { dl = 4.9, im = 3, f = function(w, t, M)
	local G = M.G
	Bo.po = nil
	w.stan, w.rot, w.x, w.y, w.z, w.pod, w.sk, w.lamD = "scena", 45, w.dx - .4, w.dy + .4, 0, nil, 1, t < 1.7
	if t < 1.5 then
		w.an = "pusty"
		if M.raz(floor(t / .3)) then G.dzwiek("puszka", .5 + t * .3, 1.2 - t * .2) G.wstrzas(1 + t * 1.5) M.pyl(w.dx, w.dy, 1, 5 + floor(t * 6), DYM, 4, 1.4) end
	elseif t < 2.3 then
		w.an, w.fr = "lej", 3 - min(3, floor((t - 1.5) / .2))
		if M.raz("dym") then G.dzwiek("g_miech", 1, .7) G.dzwiek("wybuch", .6, .7) G.wstrzas(8) G.krag(w.dx, w.dy, 5, .6, cD) M.pyl(w.dx, w.dy, 1.6, 40, DYM, 10, 1) end
	elseif t < 2.9 then w.an, w.fr = "rozklada", t < 2.6 and 0 or 1 w.z = .6 if M.raz("roz") then G.dzwiek("g_gong", 1, .7) M.pyl(w.dx, w.dy, 2.6, 26, ZLO, 8, 3) end
	elseif t < 3.9 then w.an, w.fr, w.z = "smiech", floor(t * 8) % 4, .6 if M.raz("ha") then G.dzwiek("g_smiechM", 1, .7) G.wstrzas(6) G.krag(w.x, w.y, 6, .6) end
	else w.an, w.fr, w.z = "zyczy", floor(t * 7) % 2, .6 + (t - 3.9) if M.raz("trzy") then G.dzwiek("wezel", 1, .7) M.pyl(w.x, w.y, 2, 20, ZLO, 8, 5) end end
end }
-- ---------- pokonany: puszcza powietrze jak balonik, lata po arenie, lampa go wciąga, a na koniec ktoś wiesza na niej „nieczynne” ----------
Bo.PADA = { dl = 5.2, tempo = .3, cicho = true, f = function(w, t, M)
	local G = M.G
	w.stan, w.pod, w.gl, w.sk, w.lamD = "scena", nil, nil, 1, false
	if t < .7 then w.an, w.fr, w.x, w.y, w.z, w.rot = "oglusz", floor(t * 8) % 2, w.sx, w.sy, 0, 45 if M.raz("au") then G.dzwiek("g_p2ssie", 1, .8) G.wstrzas(5) local po = G.poc() for i = #po, 1, -1 do local p = po[i] if p.kto == w then M.pyl(p.x, p.y, .8, 8, DYM, 5, 1.2) table.remove(po, i) end end end
	elseif t < 3.1 then
		local e = (t - .7) / 2.4 local a = e * 13
		w.an, w.fr, w.sk = "balon", floor(t * 10) % 2, e < .35 and 1 or e < .7 and .8 or .6
		local q = (1 - e) * 5.5 local bx, by = w.sx + (w.dx - w.sx) * e, w.sy + (w.dy - w.sy) * e
		w.x, w.y, w.z = bx + cos(a) * q * sin(min(1, e * 5) * pi / 2), by + sin(a * 1.4) * q * sin(min(1, e * 5) * pi / 2), 1 + abs(sin(a * .9)) * 3.4 * (1 - e * .6)
		w.rot = G.kat(-sin(a), cos(a))
		if M.raz(floor(t / .16)) then G.dzwiek("g_miech", .7, 1.1 + e * 1) M.pyl(w.x, w.y, .5, 5, DYM, 4, w.z + 1) end
	elseif t < 3.7 then
		w.an, w.fr, w.x, w.y, w.z, w.rot, w.lamD = "lej", 1 + min(2, floor((t - 3.1) / .2)), w.dx, w.dy, 0, 45, true
		if M.raz("ssie") then G.dzwiek("g_p2ssie", 1, 1.4) end
	else
		w.an = "pusty" w.x, w.y = w.dx - 2.8, w.dy - 4.4 -- łup spada obok lampy, żeby jej nie zasłonił
		local e = t - 3.7
		Bo.po = { x = w.dx, y = w.dy, z = e < .5 and sin(e * 2 * pi) * 1.3 or 0, tab = t > 4.5 }
		if M.raz("pyk") then G.dzwiek("puszka", 1, 1.2) end
		if e > .5 and M.raz("bek") then G.dzwiek("g_ptero", .9, .5) G.wstrzas(3) M.pyl(w.dx, w.dy, .8, 16, DYM, 6, 1.6) end
		if t > 4.5 and M.raz("tab") then G.dzwiek("drewno", 1, 1.1) end
	end
end }
return Bo
