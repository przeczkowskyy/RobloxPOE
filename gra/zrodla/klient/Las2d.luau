--!native
--!optimize 2
-- Walka z OLD MOSSBACKIEM: ataki, trzy fazy i powódź na wyspie. Wygląd jest w Las2c.luau.
-- Faza 1: szyja, która strzela przez pół areny, maczuga na ogonie, skorupa odbijana od brzegów, otrząsanie się z całej wyspy, curling maluchami w skorupach i język udający robaka. Faza 2: szyja jeszcze zamiata, fontanna z dziur w skorupie i pętla z błota, której środek wybucha.
-- Na początku drugiej i trzeciej fazy woda zalewa wyspę: sucho jest tylko na sześciu kępach, a on na nie skacze.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local R = require(script.Parent.Rysik)
local Zo = require(script.Parent.Las2c)
local Bo = { RU = {}, WYGLAD = Zo }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local ru8, ru16, ru32, wu32 = buffer.readu8, buffer.readu16, buffer.readu32, buffer.writeu32
local g = Random.new()
-- środek i polana bossa z bieżącego układu planszy; układ jest przy każdej wyprawie inny, więc przed użyciem woła się uklad()
local POK, SX, SY, SRX, SRY, POL, NRP = {}, 84, 68, 0, 0, "", 0 -- NRP = numer obszaru polany na planszy
local ktory = nil
local function uklad()
	local z = O.zlozona("las2")
	if not z or z == ktory then return end
	ktory = z
	POK, SX, SY, SRX, SRY, NRP = z.u.pok, #z.u[1] * 2, #z.u * 2, z.arena.x, z.arena.y, z.arena.l
	POL = POK[floor((SY - SRY) / 4) + 1]:sub(floor((SRX + SX) / 4) + 1, floor((SRX + SX) / 4) + 1)
end
-- suche kępy (środki, w klockach) wyznacza ustawKepy, gdy woda zaczyna się podnosić
Bo.KEPY = {}
for i = 1, 6 do Bo.KEPY[i] = { 0, 0 } end
local KEPY, KEPR = Bo.KEPY, 2.9
local BLOTO = { PAL.l2bloto, PAL.l2blotoc, PAL.l2kora }
local PLUSK = { PAL.l2wodaj, PAL.l2woda, PAL.papier }
local JADK = { PAL.l2sluz, PAL.szlamj, PAL.szlam }
Bo.STANY = { "l2szyja", "l2szyjd", "l2zamiata", "l2ogon", "l2kryje", "l2wir", "l2plecy", "l2padl", "l2trzep", "l2curl", "l2wabi", "l2zatrz", "l2czka", "l2font", "l2tonie", "l2petla", "l2nurek", "l2plynie", "l2skacze", "l2lezy" }
local ZALEWA = { l2nurek = true, l2plynie = true, l2skacze = true, l2lezy = true }
local N, G, Be, kot
function Bo.start(n) N, G, Be, kot = n, n.G, n.Be, n.kot end
local cL = O.c(PAL.wodaj)
local cN, cC = O.c(PAL.niebj), O.c(PAL.czerj)
local cB, cJ, cP, cZ, cO = O.c(PAL.l2blotoc), O.c(PAL.szlamj), O.c(PAL.papier), O.c(PAL.zloto), O.c(PAL.ogien)

-- ---------- pomocnicze ----------
local function stan(w, s) N.nowyStan(w, s) w.bum = nil end
local function pusto(w, przerwa) stan(w, "stoi") w.odp = przerwa or ({ .8, .5, .3 })[w.fazaB or 1] end
local function kepaKolo(x, y) -- kępa najbliższa temu miejscu i odległość do niej
	local b, bd = 1, 1e9
	for i, q in KEPY do local d = (q[1] - x) ^ 2 + (q[2] - y) ^ 2 if d < bd then b, bd = i, d end end
	return b, sqrt(bd)
end
-- jak daleko od x, y w stronę u, v da się dojechać skorupą, zanim zatrzyma ją brzeg wyspy
local function tor(x, y, u, v)
	local s = 0
	while s < 34 and Bo.swoja(x + u * (s + 1.8), y + v * (s + 1.8)) and not G.zajete(x + u * (s + 1.8), y + v * (s + 1.8)) and not G.zajete(x + u * (s + 1.4) - v * 1.4, y + v * (s + 1.4) + u * 1.4) and not G.zajete(x + u * (s + 1.4) + v * 1.4, y + v * (s + 1.4) - u * 1.4) do s += .5 end
	return s
end
-- czy to miejsce leży na wyspie bossa; za kratą boss byłby ukryty i zamarłby na zawsze
local function swoja(x, y) uklad() return (POK[floor((SY - y) / 4) + 1] or ""):sub(floor((x + SX) / 4) + 1, floor((x + SX) / 4) + 1) == POL end
Bo.swoja = swoja
-- ile klocków wolnego miejsca od punktu w daną stronę, nie dalej niż za
local function brzeg(x, y, a, za) local u, v = G.kier(a) local n = 0 while n < za and swoja(x + u * (n + 1), y + v * (n + 1)) and not G.wysokie(x + u * (n + 1), y + v * (n + 1)) do n += .5 end return n end
local function obok(x, y, a, r) local u, v = G.kier(a) return x + u * r, y + v * r end
-- kępy na czas powodzi: sześć dookoła środka areny (u każdego gracza takie same)
local function ustawKepy()
	uklad()
	for i = 1, 6 do
		do
			local a, r = i * 60, i % 2 == 0 and 12 or 8.5
			while r > 4 do local x, y = obok(SRX, SRY, a, r + 2.4) local X, Y = obok(SRX, SRY, a, r) if swoja(x, y) and not G.zajete(X, Y) and not G.wysokie(x, y) then break end r -= .5 end
			local x, y = obok(SRX, SRY, a, r) KEPY[i] = { x, y }
		end
	end
end
-- rzecz z wyspy na skorupie leci łukiem; każda robi co innego: błoto lepi, grzyb truje, latarnia pali, tabliczka wali najmocniej
local RZECZY = { l2bloto = { 2.1, 18, 23, "lep", 1.9, 5 }, l2grzyb = { 2.1, 16, 21, "jad", 2.2, 6 }, l2latar = { 2.3, 20, 25, "ogien", 2, 4.5 }, l2tabl = { 1.7, 28, 34 } }
local function rzecz(w, typ, X, Y, dl)
	local q = RZECZY[typ]
	table.insert(N.poc, { typ = typ, x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = dl })
	Be.strefa(X, Y, q[1], dl, N.sila(w, q[2], q[3]), w, function(x, y)
		N.sypnij(x, y, 1.6, 12, typ == "l2grzyb" and JADK or typ == "l2latar" and { PAL.ogienj, PAL.ogien, PAL.zloto } or BLOTO, 6)
		if typ == "l2tabl" then G.dzwiek("drewno", 1, .7) G.dzwiek("uderzenie", .8, .8) elseif typ == "l2latar" then G.dzwiek("rozbicie", .8, .9) G.dzwiek("ogien", .8, .9) else G.dzwiek("cialo", .8, typ == "l2grzyb" and 1.1 or .7) end G.wstrzas(2)
		if q[4] then Be.kaluza(x, y, q[5], q[6], { dmg = N.sila(w, 3, 4), ef = q[4], moc = w.mo, kolor = typ == "l2grzyb" and cJ or typ == "l2latar" and cO or cB }) end
	end, nil, typ == "l2bloto" and "lep" or nil)
end

-- ---------- wybór ataku ----------
Bo.SZ = 10.5 -- jak daleko sięga głowa na wyciągniętej szyi
Bo.OGON = { .6, .95, 1.6 } -- kiedy spada maczuga
Bo.FONT = { { ile = 1, v = .5, dl = 3 }, { ile = 1, v = .55, dl = 4 }, { ile = 2, v = .62, dl = 2.8 } } -- zraszacz w kolejnych fazach
-- jak daleko jest teraz głowa (nil = schowana jak zwykle) i która klatka; każdy gracz liczy to z samego stanu
function Bo.wyciag(w)
	local st, t = w.stan, w.t
	if st == "l2szyja" or st == "l2szyjd" then
		local cz = st == "l2szyjd"
		local q, lez = t - (cz and 1.15 or .52) + .06, cz and 1.25 or .12
		if cz and (w.fazaB or 1) > 1 then lez = 9 end
		if q < 0 then return nil end
		if q < .08 then return 3.4 + (Bo.SZ - 3.4) * q / .08, 0 elseif q < .08 + lez then return Bo.SZ, cz and q > .3 and 2 or 1 end
		local e = (q - .08 - lez) / .24 if e < 1 then return Bo.SZ + (3.4 - Bo.SZ) * e, 1 end
	elseif st == "l2zamiata" then
		if t < 1.5 then return Bo.SZ, t > 1 and 2 or t > .5 and 0 or 1 end
		local e = (t - 1.5) / .25 if e < 1 then return Bo.SZ + (3.4 - Bo.SZ) * e, 1 end
	end
	return nil
end
-- curling: ile kamieni i co ile sekund w kolejnych fazach; START = kiedy rzuca pierwszy, ZAP = na ile przed rzutem widać cały tor
local CURL = { { 3, 1.15 }, { 4, .95 }, { 5, .78 } }
local START, ZAP, VKAM = 1.15, .8, 13
-- tor kamienia od x, y w stronę u, v: L = na ile starczy rozpędu, t = o której rusza. Trafiony kamień przejmuje rozpęd, a ten, który uderzył, skręca; kam = gdzie i od kiedy leżą kamienie
local function trasa(kam, ja, x, y, u, v, L, t, gl)
	local s, traf = 0, nil
	while s < L and not traf do
		local X, Y = x + u * (s + .25), y + v * (s + .25)
		if not Bo.swoja(X + u * 1.2, Y + v * 1.2) or G.zajete(X + u * .9, Y + v * .9) then break end
		s += .25
		for j, k in kam do if j ~= ja and k.od <= t + s / VKAM and (X - k.x) ^ 2 + (Y - k.y) ^ 2 < 3.8 and (k.x - X) * u + (k.y - Y) * v > 0 then traf = k break end end
	end
	local X, Y, te = x + u * s, y + v * s, t + s / VKAM
	local q, ten = { i = ja, x = x, y = y, u = u, v = v, l = s, t = t, nast = {} }, kam[ja]
	ten.x, ten.y, ten.od = X, Y, te
	if traf and gl < 4 then
		local a, b = traf.x - X, traf.y - Y local r = max(.1, sqrt(a * a + b * b)) a /= r b /= r
		local c, reszta = u * a + v * b, max(5, L - s)
		q.nast[1] = trasa(kam, traf.i, traf.x, traf.y, a, b, reszta * max(.6, c), te, gl + 1)
		local p, o = u - c * a, v - c * b local e = sqrt(p * p + o * o)
		if e > .35 then q.dalej = true q.nast[2] = trasa(kam, ja, X, Y, p / e, o / e, reszta * e, te, gl + 1) end
	end
	return q
end
local function zapowiedz(w, q, f) if q.l > .3 or f then Be.pas(q.x, q.y, G.kat(q.u, q.v), q.l + .9, .95, max(.05, q.t - G.czas()), 0, w, f, { od = 0 }) end for _, n in q.nast do zapowiedz(w, n) end end
local function rusza(w, q, kon)
	if w.hp <= 0 then return end
	local function dojechal(x, y)
		if #q.nast > 0 then G.dzwiek("blokz", .8, 1.2) G.dzwiek("uderzenie", .5, 1.4) G.wstrzas(1.5) N.sypnij(x + q.u, y + q.v, .4, 6, PLUSK, 6) end
		for _, n in q.nast do rusza(w, n, kon) end
		if not q.dalej then table.insert(N.poc, { typ = "l2maly", x = x, y = y, z = 0, vx = 0, vy = 0, X = q.i, t = 0, dl = max(.4, kon - G.czas()), stoi = true, dmg = 0, kto = w }) end
	end
	if q.l < .3 then dojechal(q.x, q.y) return end
	local p = { typ = "l2maly", x = q.x, y = q.y, z = 0, vx = q.u * VKAM, vy = q.v * VKAM, X = q.i, t = 0, dl = q.l / VKAM, r = 1.15, przez = true, dmg = N.sila(w, 21, 27), kto = w }
	-- kto oberwie, ten zatrzymuje kamień: dalszego ciągu toru już nie ma
	p.po = function(x, y) if p.t >= p.dl then dojechal(q.x + q.u * q.l, q.y + q.v * q.l) else N.sypnij(x, y, .6, 10, { PAL.mrokj, PAL.szary }, 6) G.dzwiek("rozbicie", .5, 1.2) end end
	table.insert(N.poc, p)
end
-- pętla z błota: środek i promień koła dookoła kotka, które w całości mieści się na wyspie
local function kolo(X, Y)
	uklad()
	for R_ = 6.6, 4.6, -.5 do
		local x, y = X, Y
		for _ = 1, 24 do
			local ok = true
			for i = 0, 15 do local a, b = obok(x, y, i * 22.5, R_ + 1.6) if not swoja(a, b) or G.wysokie(a, b) then ok = false break end end
			if ok then return x, y, R_ end
			local dx, dy = SRX - x, SRY - y local r = sqrt(dx * dx + dy * dy) if r < .4 then break end
			x += dx / r * min(.5, r) y += dy / r * min(.5, r)
		end
	end
	return SRX, SRY, 4.6
end
-- { od której fazy, najbliżej, najdalej, ile sekund przerwy }: z możliwych bierze ten, którego nie było najdłużej
local ATAKI = {
	l2szyja = { 1, 0, 11.5, 3.6 }, l2wabi = { 1, 0, 12, 15 }, l2trzep = { 1, 0, 40, 11 }, l2kryje = { 1, 3, 40, 15 }, l2curl = { 1, 0, 40, 13 },
	l2font = { 2, 0, 12, 17 }, l2tonie = { 2, 0, 40, 14 },
}
local PETLA = { 3, 3, 2.5 } -- ile sekund trwa okrążenie w kolejnych fazach
local function wybierz(w, d)
	local naj, jak = nil, -1
	for a, q in ATAKI do
		local od = w.zeg - (w.cd[a] or -30 - q[4])
		if (w.fazaB or 1) >= q[1] and d >= q[2] and d <= q[3] and od > q[4] then
			local j = od / q[4] + N.los(0, 1.2)
			if j > jak then naj, jak = a, j end
		end
	end
	return naj
end

function Bo.RU.l2zolw(w, dt, dx, dy, d, gon)
	w.t += dt
	if w.fazaB == nil or not w.cd then w.fazaB, w.cd, w.zeg, w.sko, w.kla, w.nK, w.nO, w.nC, w.tory, w.raz_, w.odp = 1, {}, 0, nil, nil, nil, nil, nil, nil, nil, .6 end
	w.zeg += dt
	local fa = w.fazaB
	local st = w.stan
	local ux, uy = G.kier(w.rot)
	if st == "l2szyja" or st == "l2szyjd" then
		-- długa szyja: chowa głowę w skorupie i wystrzeliwuje ją wąskim torem; po ostatnim, najdłużej wstrzymywanym strzale szyja leży na ziemi
		local prz = st == "l2szyja" and .52 or 1.15
		if w.t < prz - .4 then N.obrot(w, G.cel(w, dx, dy), (st == "l2szyja" and 420 or 230) * dt) end
		if not w.bum and w.t > prz - (st == "l2szyja" and .42 or .7) then
			w.bum = true
			local dl = prz - w.t
			N.obrot(w, G.cel(w, dx, dy), 45) ux, uy = G.kier(w.rot)
			local cz = st == "l2szyjd"
			Be.pas(w.x, w.y, w.rot, Bo.SZ + 1.2, cz and 1.9 or 1.35, dl, cz and N.sila(w, 34, 42) or N.sila(w, 20, 25), w, function(x, y)
				G.dzwiek("drewno", 1, cz and .5 or .75) G.dzwiek("zryw", .8, .6) G.wstrzas(cz and 7 or 3) if cz then G.dzwiek("wielkie", 1, .8) end
				N.sypnij(x + ux * Bo.SZ, y + uy * Bo.SZ, 1.4, cz and 22 or 9, BLOTO, cz and 8 or 5)
			end, { od = 1.6 })
		end
		if st == "l2szyja" and w.t > prz + .42 then
			w.kla = (w.kla or 1) - 1
			if d > 14 then w.kla = nil pusto(w) elseif w.kla > 0 then stan(w, "l2szyja") else stan(w, "l2szyjd") end
		elseif st == "l2szyjd" then
			if fa > 1 and w.t > prz + .35 then w.kla = nil w.bok = ((G.kat(dx, dy) - w.rot + 180) % 360 - 180) < 0 and -1 or 1 stan(w, "l2zamiata")
			elseif w.t > prz + 1.6 then w.kla = nil pusto(w, .3) end
		end
	elseif st == "l2zamiata" then
		-- wyciągnięta szyja zamiata w stronę kotka: ucieka się na drugą stronę albo pod sam bok skorupy
		if not w.bum then w.bum = true w.rot0 = w.rot Be.stozek(w.x, w.y, w.rot + w.bok * 62, 64, Bo.SZ + 1, .72, N.sila(w, 28, 34), w, function(x, y) G.dzwiek("przewrot", 1, .5) G.dzwiek("uderzenie", .8, .7) G.wstrzas(4) for i = 0, 4 do local X, Y = obok(x, y, w.rot0 + w.bok * i * 28, 8) N.sypnij(X, Y, 1.2, 4, BLOTO, 6) end end, { od = 3.4 }) end
		if w.t > .62 then w.rot = w.rot0 + w.bok * 124 * min(1, (w.t - .62) / .24) end
		if w.t > ({ 2, 2, 1.8 })[fa] then w.rot0 = nil pusto(w, .3) end
	elseif st == "l2ogon" then
		-- maczuga na ogonie młóci to, co stoi za nim: raz z lewej, raz z prawej, a od drugiej fazy jeszcze raz środkiem, z opóźnieniem
		w.nO = w.nO or 0
		local C = Bo.OGON
		if w.nO < (fa > 1 and 3 or 2) and w.t > C[w.nO + 1] - .5 then
			w.nO += 1
			local a = w.rot + 180 + ({ -34, 34, 0 })[w.nO]
			Be.pas(w.x, w.y, a, 9.6, 1.9, .5, N.sila(w, 25, 30), w, function(x, y) local X, Y = obok(x, y, a, 7.4) G.dzwiek("uderzenie", 1, .6) G.dzwiek("drewno", .9, .6) G.wstrzas(5) N.sypnij(X, Y, 1.8, 14, BLOTO, 7) end, { od = 2 })
		end
		if w.t > C[fa > 1 and 3 or 2] + .5 then w.nO = nil pusto(w, .4) end
	elseif st == "l2kryje" then
		-- chowa się w skorupie i pokazuje całą drogę: pojedzie i odbije się od brzegów jak kula bilardowa
		if not w.bum then
			w.bum = true w.rot = G.cel(w, dx, dy) ux, uy = G.kier(w.rot)
			local x, y, cz, v = w.x, w.y, 1.15, 14 + fa * 2.5
			w.tory = {}
			for i = 1, fa + 1 do
				local dal = tor(x, y, ux, uy)
				-- za krótko: skręca w najbliższą stronę, w której jest miejsce
				local a0 = G.kat(ux, uy)
				for k = 1, 16 do
					if dal >= 6 then break end
					local a, b = G.kier(a0 + (k % 2 == 0 and 1 or -1) * (k + 1) // 2 * 22.5) local q = tor(x, y, a, b)
					if q > dal then ux, uy, dal = a, b, q end
				end
				if dal < 2 then break end
				table.insert(w.tory, { ux, uy, dal })
				Be.pas(x, y, G.kat(ux, uy), dal + 2.2, 2.5, cz, 0, w)
				x += ux * dal y += uy * dal cz += dal / v
				-- odbicie: odwraca tę składową, w którą trafił w brzeg
				local bx, by = tor(x, y, ux > 0 and 1 or -1, 0) < .6, tor(x, y, 0, uy > 0 and 1 or -1) < .6
				if bx == by then ux, uy = -ux, -uy local s_ = i % 2 == 0 and .5 or -.5 ux, uy = ux * .866 - uy * s_, uy * .866 + ux * s_ elseif bx then ux = -ux else uy = -uy end
				local r = sqrt(ux * ux + uy * uy) ux /= r uy /= r
			end
			G.dzwiek("rzmetal", .8, .5)
		end
		if w.t > 1.15 then
			local q = table.remove(w.tory, 1)
			if q then stan(w, "l2wir") w.sx, w.sy, w.dal, w.jazda, w.traf, w.slad = q[1], q[2], q[3], 0, 0, 0 G.dzwiek("przewrot", 1, .6) else pusto(w) end
		end
	elseif st == "l2wir" then
		local v = 14 + fa * 2.5
		local k = min(v * dt, max(0, w.dal - w.jazda))
		w.x += w.sx * k w.y += w.sy * k w.jazda += k w.slad += k w.rot = (w.rot + 900 * dt) % 360 w.traf -= dt
		if w.traf <= 0 and d < w.r + .85 then w.traf = .9 G.boli(N.sila(w, 26, 32), w.sx * .6 + dx / max(d, .1) * .6, w.sy * .6 + dy / max(d, .1) * .6, 16, w) end
		if g:NextNumber() < dt * 40 then G.kostka(w.x - w.sx * 2, w.y - w.sy * 2, .2, BLOTO[g:NextInteger(1, 3)], 6) end
		if w.slad > 7 then w.slad = 0 Be.kaluza(w.x - w.sx * 2, w.y - w.sy * 2, 1.6, 3.5, { dmg = N.sila(w, 2, 3), ef = "lep", kolor = cB }) end
		if w.jazda >= w.dal - .01 then
			G.dzwiek("blokz", 1, .6) G.dzwiek("uderzenie", 1, .5) G.wstrzas(6) N.sypnij(w.x + w.sx * 2.4, w.y + w.sy * 2.4, 1.6, 20, PLUSK, 8)
			local q = table.remove(w.tory, 1)
			if q then w.sx, w.sy, w.dal, w.jazda, w.t = q[1], q[2], q[3], 0, 0
			else w.tory = nil w.rot = G.kat(-w.sx, -w.sy) G.dzwiek("wielkie", 1, .9) stan(w, "l2plecy") w.lezy = ({ 3, 2.8, 2.6 })[fa] end
		end
	elseif st == "l2plecy" then
		-- leży na grzbiecie i przebiera łapami: najlepsza chwila na bicie
		if w.t < .3 then w.z = sin(w.t / .3 * pi) * 1.4 elseif w.z > 0 then w.z = 0 G.wstrzas(5) G.dzwiek("uderzenie", 1, .6) end
		if w.t > (w.lezy or 2.8) then w.z = 0 w.rot = G.cel(w, dx, dy) pusto(w, .5) G.krag(w.x, w.y, 4, .3) end
	elseif st == "l2padl" then
		if w.t > ({ 1.7, 1.5, 1.3 })[fa] then pusto(w, .4) end
	elseif st == "l2trzep" then
		-- otrząsa się jak mokry pies i leci z niego wszystko, co miał na wyspie
		local ile = ({ 5, 7, 9 })[fa]
		w.nK = w.nK or 0
		if w.t < .4 then N.obrot(w, G.cel(w, dx, dy), 200 * dt) end
		if w.t > .5 + w.nK * .2 and w.nK < ile then
			w.nK += 1
			-- co trzecia rzecz leci w kotka, reszta spada kręgiem dookoła żółwia
			local X, Y
			if w.nK % 3 == 1 then X, Y = kot.x + G.zx(w, .6), kot.y + G.zy(w, .6) else X, Y = obok(w.x, w.y, w.nK * 137, N.los(5, 10)) end
			if brzeg(w.x, w.y, G.kat(X - w.x, Y - w.y), 40) > sqrt((X - w.x) ^ 2 + (Y - w.y) ^ 2) - 1 then rzecz(w, ({ "l2tabl", "l2bloto", "l2grzyb", "l2latar", "l2bloto" })[w.nK % 5 + 1], X, Y, 1.1) G.dzwiek("rzut", .8, .5 + w.nK % 3 * .1) end
			G.wstrzas(1.5) N.sypnij(w.x, w.y, 2.4, 4, { PAL.mechj, PAL.drzewo2, PAL.l2lisc }, 8)
		end
		if w.t > .5 + ile * .2 + .5 then w.nK = nil pusto(w) end
	elseif st == "l2curl" then
		-- curling: popycha łapą maluchy schowane w skorupach. Kamień staje tam, gdzie był kotek, a następne odbijają się od tych, które już leżą; cały tor razem z odbiciami widać przed rzutem
		local C = CURL[fa]
		if not w.bum then w.bum = true w.kam = {} w.nR, w.odC = 0, G.czas() table.insert(N.poc, { typ = "l2dom", x = kot.x, y = kot.y, z = -.05, vx = 0, vy = 0, t = 0, dl = START + C[1] * C[2] + 2, stoi = true, dmg = 0, kto = w }) G.dzwiek("rzmetal", .6, .7) end
		w.t = G.czas() - w.odC
		N.obrot(w, G.cel(w, dx, dy), 200 * dt)
		if w.nR < C[1] and w.t > START - ZAP + w.nR * C[2] then
			w.nR += 1
			local i, kam = w.nR, w.kam
			local x, y = obok(w.x, w.y, G.cel(w, dx, dy), 2.2)
			local u, v = G.kier(G.kat(kot.x - x, kot.y - y))
			-- od drugiego kamienia celuje bokiem w leżący tak, żeby odbity poleciał prosto na kotka
			local naj = 70
			if i > 1 then for _, k in kam do
				local a, b = k.x - x, k.y - y local r = sqrt(a * a + b * b)
				if r > 3.5 and r < 17 then for _, o in { -1.4, -.9, -.4, .4, .9, 1.4 } do
					local p, s = a / r, b / r
					local X, Y = k.x - s * o - x, k.y + p * o - y local l = sqrt(X * X + Y * Y) X /= l Y /= l
					local c = sqrt(max(0, 3.8 - o * o)) local h = G.kat(k.x - (k.x - s * o - X * c), k.y - (k.y + p * o - Y * c))
					local q = abs((G.kat(kot.x - k.x, kot.y - k.y) - h + 180) % 360 - 180)
					if q < naj then naj, u, v = q, X, Y end
				end end
			end end
			kam[i] = { i = i, x = x, y = y, od = 1e9 }
			local L = min(17, sqrt((kot.x - x) ^ 2 + (kot.y - y) ^ 2) + (i > 1 and 5 or 1.5))
			local kon = w.odC + START + (C[1] - 1) * C[2] + 2.9
			local q = trasa(kam, i, x, y, u, v, max(6, L), G.czas() + ZAP, 1)
			zapowiedz(w, q, function() G.dzwiek("przewrot", .8, 1.1) G.dzwiek("pisk", .5, 1.3) N.sypnij(q.x, q.y, .7, 8, PLUSK, 6) rusza(w, q, kon) end)
		end
		if w.t > START + (C[1] - 1) * C[2] + 1.7 then w.kam, w.nR, w.odC = nil, nil, nil pusto(w, .9) end
	elseif st == "l2wabi" then
		-- otwiera pysk i macha językiem jak robakiem; woda lekko ciągnie w paszczę. Zatrzaśnie się, gdy ktoś podejdzie z przodu, a z boku można go spokojnie bić
		if w.t < .6 then N.obrot(w, G.kat(dx, dy), 260 * dt) else N.obrot(w, G.kat(dx, dy), (10 + fa * 6) * dt) end
		if w.t > .5 and not w.bum then w.bum = true Be.ciag(w.x + ux * 4, w.y + uy * 4, 14, 3.6 + fa * .5, 2.6, w) end
		if w.t > .8 and (d < 7 and abs((G.kat(dx, dy) - w.rot + 180) % 360 - 180) < 46) or w.t > 3 then stan(w, "l2zatrz") end
	elseif st == "l2zatrz" then
		if not w.bum then w.bum = true G.dzwiek("wezel", 1, .5) Be.stozek(w.x, w.y, w.rot, 46, 7.4, .5, N.sila(w, 40, 48), w, function(x, y) G.dzwiek("wielkie", 1, .7) G.dzwiek("drewno", 1, .45) G.wstrzas(9) N.sypnij(x + ux * 5, y + uy * 5, 2, 20, BLOTO, 7) end) end
		if w.t > .8 then stan(w, "l2czka") end
	elseif st == "l2czka" then
		-- przygryzł sobie język
		if w.t > (w.nC or 0) * .45 + .2 then w.nC = (w.nC or 0) + 1 G.dzwiek("pyk", .9, .5) G.krag(w.x + ux * 4.4, w.y + uy * 4.4, 1.2, .3) end
		if w.t > 1.6 then w.nC = nil pusto(w, .3) end
	elseif st == "l2font" then
		-- chowa łapy, a z czterech dziur w skorupie bije woda i kręci się jak zraszacz; w trzeciej fazie drugi raz, w przeciwną stronę
		local C = Bo.FONT[fa]
		if not w.bum then w.bum = true w.nF = 0 G.dzwiek("rzmetal", .8, .6) end
		local kon = C.dl + 1.1
		if w.nF < C.ile and w.t > w.nF * kon + .3 then
			w.kF = w.nF == 0 and (g:NextInteger(0, 1) * 2 - 1) or -w.kF w.nF += 1
			for i = 0, 3 do Be.promien({ x = w.x, y = w.y, a = math.rad(w.rot - 45 + i * 90), da = C.v * w.kF, od = 2.4, za = 18, uprz = .95, dl = C.dl - .3, sz = .5, dmg = N.sila(w, 22, 27), kto = w }) end
			G.dzwiek("mikstura", 1, .5)
		end
		local t = w.t - (w.nF - 1) * kon - 1.25
		if w.nF > 0 and t > 0 and t < C.dl - .3 then w.rot += math.deg(C.v * w.kF) * dt if g:NextNumber() < dt * 30 then local X, Y = obok(w.x, w.y, w.rot + 45 + g:NextInteger(0, 3) * 90, N.los(3, 7)) G.kostka(X, Y, .6, PLUSK[g:NextInteger(1, 3)], 4) end end
		if w.t > C.ile * kon + .3 then w.nF, w.kF = nil, nil pusto(w, .8) end
	elseif st == "l2tonie" then
		-- zakopuje się w błocie i zaraz wypływa obok kotka
		w.gl = min(1, w.t / .6) * .5
		if g:NextNumber() < dt * 50 then G.kostka(w.x + N.los(-3, 3), w.y + N.los(-3, 3), .2, BLOTO[g:NextInteger(1, 3)], 7) end
		if w.t > .6 then
			w.raz_ = w.raz_ or fa - 1
			stan(w, "l2petla") w.pod, w.gl = true, 1 G.dzwiek("wybuch", .5, .5)
			w.kX, w.kY, w.kR = kolo(kot.x, kot.y)
			w.aW, w.odP, w.nP, w.kier_ = G.kat(w.x - w.kX, w.y - w.kY), G.czas(), 0, w.kier_ and -w.kier_ or g:NextInteger(0, 1) * 2 - 1
			-- środek czerwienieje przez całe okrążenie i wybucha, gdy pętla się zamknie
			Be.strefa(w.kX, w.kY, w.kR - .8, PETLA[fa], N.sila(w, 38, 46), w, function(x, y)
				if w.hp <= 0 then return end
				G.dzwiek("wybuch", 1.1, .6) G.dzwiek("wielkie", 1, .6) G.wstrzas(11) N.sypnij(x, y, 4, 44, BLOTO, 11)
				table.insert(N.poc, { typ = "l2gejzer", x = x, y = y, z = 0, vx = 0, vy = 0, t = 0, dl = .7, stoi = true, dmg = 0, kto = w })
				for i = 0, 4 do local X, Y = obok(x, y, i * 72 + 20, w.kR * .58) table.insert(N.poc, { typ = "l2gejzer", x = X, y = Y, z = -.6, vx = 0, vy = 0, t = -.05 - i % 2 * .08, dl = .6, stoi = true, dmg = 0, kto = w }) end
			end)
		end
	elseif st == "l2petla" then
		-- opływa kotka dookoła i ciągnie za sobą błoto; z pętli trzeba wybiec albo przeturlać się przez błoto, zanim się domknie
		w.gl = 1
		local T, u = PETLA[fa], G.czas() - w.odP
		local a = w.aW + w.kier_ * 360 * min(1, u / T)
		w.x, w.y = obok(w.kX, w.kY, a, w.kR) w.rot = a + w.kier_ * 90
		local n = 18
		while w.nP < n and u >= (w.nP - 2.4) * T / n do
			local X, Y = obok(w.kX, w.kY, w.aW + w.kier_ * w.nP * 360 / n, w.kR) local dl = max(.1, w.nP * T / n - u)
			w.nP += 1
			Be.strefa(X, Y, 1.7, dl, dl > .3 and N.sila(w, 24, 30) or 0, w, function(x, y) N.sypnij(x, y, 1.2, 5, BLOTO, 5) Be.kaluza(x, y, 1.75, max(.6, w.odP + T - G.czas() + .9), { dmg = N.sila(w, 2, 3), ef = "lep", kolor = cB }) end, cB)
		end
		if g:NextNumber() < dt * 40 then G.kostka(w.x + N.los(-2, 2), w.y + N.los(-2, 2), .3, BLOTO[g:NextInteger(1, 3)], 6) end
		if u > T + .25 then
			w.raz_ = (w.raz_ or 1) - 1
			if w.raz_ > 0 then stan(w, "l2tonie") w.t = .1 -- w trzeciej fazie od razu druga pętla, w przeciwną stronę
			else w.raz_, w.pod, w.gl = nil, nil, nil stan(w, "l2padl") G.dzwiek("wybuch", .7, .8) G.wstrzas(5) N.sypnij(w.x, w.y, 2.4, 24, PLUSK, 8) end
		end
	elseif st == "ryczy" then
		if not w.bum and w.t > .15 then w.bum = true G.dzwiek("wielkie", 1, .55) G.dzwiek("rozpad", .7, .5) G.wstrzas(8) G.krag(w.x, w.y, 8, .6) end
		if w.t > 1.3 then ustawKepy() stan(w, "l2nurek") end
	elseif st == "l2nurek" then
		-- zakopuje się, a z ziemi bije woda; jest dość czasu, żeby dobiec na kępę
		w.gl = min(1, w.t / .7) * .5
		if g:NextNumber() < dt * 50 then G.kostka(w.x + N.los(-3, 3), w.y + N.los(-3, 3), .2, PLUSK[g:NextInteger(1, 3)], 7) end
		if w.t > .7 then stan(w, "l2plynie") w.pod, w.gl, w.sko, w.t = true, 1, fa + 1, -1.1 G.dzwiek("wybuch", .6, .5) end
	elseif st == "l2plynie" then
		-- płynie, widać tylko wyspę; wybiera kępę, na której stoi kotek, i skacze na nią
		w.gl = 1
		if w.t < .55 then
			local nr = kepaKolo(kot.x, kot.y) local q = KEPY[nr]
			-- krąży wokół kępy, zanim zaatakuje
			local a = math.atan2(w.y - q[2], w.x - q[1]) + 1.1 local X, Y = q[1] + cos(a) * 9, q[2] + sin(a) * 9
			if G.zajete(X, Y) then X, Y = SRX, SRY end
			local x, y = X - w.x, Y - w.y local r = sqrt(x * x + y * y) if r > .6 then N.obrot(w, G.kat(x, y), 200 * dt) local v = min(9 * dt, r) w.x += x / r * v w.y += y / r * v end
			w.cel_ = nr
		else
			if not w.bum then w.bum = true local q = KEPY[w.cel_ or 1] w.cx, w.cy = q[1], q[2] Be.strefa(w.cx, w.cy, 3.7, 1.15, N.sila(w, 29, 36), w, function(x, y) G.dzwiek("wielkie", 1, .8) G.dzwiek("wybuch", .5, .6) G.wstrzas(9) N.sypnij(x, y, 3, 26, PLUSK, 9) end) G.dzwiek("wielkie", .4, .5) end
			N.obrot(w, G.kat(w.cx - w.x, w.cy - w.y), 420 * dt)
			if w.t > 1.15 then stan(w, "l2skacze") w.pod, w.gl, w.X0, w.Y0 = nil, nil, w.x, w.y G.dzwiek("wybuch", .7, .8) N.sypnij(w.x, w.y, 2.4, 24, PLUSK, 8) end
		end
		if g:NextNumber() < dt * 26 then G.kostka(w.x + N.los(-2.5, 2.5), w.y + N.los(-2.5, 2.5), .3, PLUSK[g:NextInteger(1, 3)], 4) end
	elseif st == "l2skacze" then
		local e = min(1, w.t / .55) w.x, w.y, w.z = w.X0 + (w.cx - w.X0) * e, w.Y0 + (w.cy - w.Y0) * e, sin(e * pi) * 4.5
		if e >= 1 then
			w.z = 0 w.sko = (w.sko or 1) - 1
			if w.sko > 0 then stan(w, "l2lezy") else w.sko = nil stan(w, "l2plecy") w.lezy = 3.6 end -- ostatni skok: przewraca się na grzbiet, a woda opada
		end
	elseif st == "l2lezy" then
		if w.t > 1.15 then stan(w, "l2plynie") w.pod, w.gl = true, 1 N.sypnij(w.x, w.y, 2.4, 20, PLUSK, 7) G.dzwiek("wybuch", .5, .9) end
	else
		if not gon then w.z = 0 return true end
		-- przejście do następnej fazy dopiero, gdy skończy atak
		local ma = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if ma > fa then w.fazaB = ma stan(w, "ryczy") return end
		w.odp = max(0, (w.odp or 0) - dt)
		local r = N.obrot(w, G.cel(w, dx, dy), (120 + fa * 20) * dt)
		if w.odp <= 0 then
			if abs(r) > 95 and d < 8.4 and w.zeg - (w.cd.l2ogon or -9) > 3.4 then w.cd.l2ogon = w.zeg stan(w, "l2ogon") return end
			if abs(r) < 60 then
				local a = wybierz(w, d)
				if a then
					w.cd[a] = w.zeg w.kla = a == "l2szyja" and 1 + g:NextInteger(0, fa > 1 and 2 or 1) or nil
					stan(w, a) return
				end
			end
		end
		if d > 4.6 then w.stan = "idzie" N.gonKota(w, dx, dy, 3.4 + fa * .5, dt) else w.stan = "stoi" end
	end
end

-- ---------- powódź: u każdego gracza liczy się sama ze stanu żółwia, więc nie trzeba jej wysyłać ----------
local KROKI, KAW = 4, 5 -- ile stopni ma woda i na ile klatek rozkłada się przemalowanie jednego stopnia
local wo = { poz = 0, kr = 0, cz = 0, mok = 0, w = nil } -- poz = poziom 0..1, kr = namalowany stopień, mok = od ilu sekund kotek stoi w wodzie
Bo.woda = wo
local LUTY = {}
local function lutW(p, k, fa)
	if k == 0 then return p.lut end
	local id = `{k}{fa == 3 and 1 or 0}`
	if LUTY.p ~= p then LUTY = { p = p } end
	if not LUTY[id] then
		local l, a, b = buffer.create(1024), R.hx(PAL.l2woda), R.hx(fa == 3 and PAL.szlam or PAL.l2wodaj)
		local w_ = R.mix(a, b, fa == 3 and .34 or .2)
		for i = 0, 255 do local c = ru32(p.lut, i * 4) local q = { c % 256, c // 256 % 256, c // 65536 % 256 } wu32(l, i * 4, R.u32(R.mix(q, w_, ({ .3, .52, .7, .82 })[k]))) end
		LUTY[id] = l
	end
	return LUTY[id]
end
-- jeden kawałek polany przemalowany na wodę (albo z powrotem): tylko płaska ziemia, kępy i rośliny zostają
local function maluj(p, k, od, ile, fa)
	local o, w, kol, zn, wy, mapa, lut = p.obs, p.w, p.kol, p.znak, p.wys, p.mapa, lutW(p, k, fa)
	local n, W2, H2 = o.ile[NRP], w // 2, p.h // 2
	local kr = k > 2 and cL or nil -- jasna kratka, taka jak na wodzie dookoła wyspy
	for i = o.od[NRP] + floor(n * od), o.od[NRP] + floor(n * (od + ile)) - 1 do
		local y = ru16(o.b, i * 6)
		local r = y * w
		local a5 = (y - H2) * 5
		for x = r + ru16(o.b, i * 6 + 2), r + ru16(o.b, i * 6 + 4) - 1 do
			local z = ru8(zn, x)
			if z < 4 and z % 2 == 1 and ru8(wy, x) < 19 then local a3 = (x - r - W2) * 3 wu32(mapa, x * 4, kr and ((a3 + a5) % 180 < 3 or (a3 - a5) % 180 < 3) and kr or ru32(lut, ru8(kol, x) * 4)) end
		end
	end
end
local function szukaj()
	local w = wo.w
	if w and w.typ == "l2zolw" and table.find(G.wrogowie, w) then return w end
	for _, v in G.wrogowie do if v.typ == "l2zolw" then wo.w = v return v end end
	wo.w = nil
	return nil
end
function Bo.krok(dt)
	local w = szukaj()
	if w and w.hp > 0 and not w.czeka and not (G.gosc and G.gosc()) then -- cokolwiek go wypchnie, wraca tam, gdzie był na wyspie
		if swoja(w.x, w.y) then wo.dx, wo.dy = w.x, w.y elseif wo.dx then w.x, w.y = wo.dx, wo.dy end
	end
	local zal = w and w.hp > 0 and not w.czeka and ZALEWA[w.stan]
	if zal and wo.poz == 0 then ustawKepy() wo.fa = w.fazaB or 2 pcall(function() require(script.Parent.Kampania).baner("HIGH GROUND!", "the water is rising", cZ) end) end
	wo.poz = math.clamp(wo.poz + (zal and dt / 1.7 or -dt / 2.2), 0, 1)
	uklad()
	local p = O.wczytajPlansze("las2")
	if wo.p ~= p then wo.p, wo.kr, wo.cz = p, 0, 0 end
	local cel = floor(wo.poz * KROKI + .001)
	if (cel ~= wo.kr or wo.cz > 0) and p.obs and p.mg.krok[NRP] == O.STOP then
		wo.na = wo.cz > 0 and wo.na or wo.kr + (cel > wo.kr and 1 or -1)
		maluj(p, wo.na, wo.cz / KAW, 1 / KAW, wo.fa) wo.cz += 1
		if wo.cz >= KAW then wo.kr, wo.cz = wo.na, 0 end
	end
	-- woda parzy tylko własnego kotka: każdy gracz pilnuje swojego
	local k = kot
	if wo.poz > .96 and k.hp > 0 and k.zz < .5 and k.anim ~= "zryw" and swoja(k.x, k.y) then
		local _, d = kepaKolo(k.x, k.y)
		wo.mok = d > KEPR and wo.mok + dt or 0
		if wo.mok > .6 then wo.mok = .25 G.boli(20 * (w and w.mo or 2.7), 0, 0, 0, nil, wo.fa == 3 and "jad" or "lep", w and w.mo) end
	else wo.mok = 0 end
end
function Bo.czysc() wo.w, wo.dx, wo.dy = nil, nil, nil end
-- na ziemi: jasne obręcze dookoła kęp, kręgi na wodzie, bezpieczne kółko przy padającym żółwiu i wir wdechu
function Bo.podloga(ekran, O_)
	local t = G.czas()
	if wo.poz > 0 then
		local w = wo.w
		if w and ZALEWA[w.stan] then for i, q in KEPY do local X, Y = ekran(q[1], q[2]) O_.krag(X, Y, KEPR + .15 + sin(t * 5 + i) * .12, 0, wo.poz < 1 and floor(t * 6) % 2 == 0 and cZ or cP) end end
		if wo.poz > .5 then for i = 0, 4 do local e = (t * .45 + i * .37) % 1 local a = floor(t * .45 + i * .37) * 2.4 + i * 1.7 local X, Y = ekran(SRX + cos(a) * (5 + i * 2.6), SRY + sin(a) * (4 + i * 1.9)) O_.krag(X, Y, .3 + e * 1.8, 0, cP) end end
		if w and w.hp > 0 and w.pod then local X, Y = ekran(w.x, w.y) O_.krag(X, Y, 3.4 + (t * 2.4) % 1.6, 0, cP) end
	end
	-- dom z curlingu: trzy obręcze, do których lecą kamienie
	for _, p in N.poc do if p.typ == "l2dom" then local X, Y = ekran(p.x, p.y) local e = min(1, p.t * 4) for i, c in { cN, cP, cC } do for k = 0, 2 do O_.krag(X, Y, (4.6 - i * 1.15 - k * .16) * e, 0, c) end end end end
	local w = wo.w
	if w and w.hp > 0 and not w.czeka then
		-- zasięg pułapki z robakiem: przerywany łuk przed pyskiem
		if w.stan == "l2wabi" and w.t > .3 then local X, Y = ekran(w.x, w.y) for i = 0, 5 do if (i + floor(t * 4)) % 2 == 0 then O_.luk(X, Y, w.rot - 38 + i * 15.3, 7, 6.6, 7.1, 1, cZ) end end O_.luk(X, Y, w.rot, 46, 3, 7, 0, cJ) end
	end
end
-- śpiąca wyspa na środku areny, zanim się obudzi; z sąsiedniej polany widać ją przyciemnioną, tak jak planszę w półmroku
local function ciemna(...)
	local s = table.clone(Zo.zolw(...))
	local col, m = buffer.create(s.w * s.h * 4), R.hx(PAL.mrok)
	for i = 0, s.w * s.h - 1 do local c = ru32(s.col, i * 4) if c ~= 0 then wu32(col, i * 4, R.u32(R.mix(m, { c % 256, c // 256 % 256, c // 65536 % 256 }, .24))) end end
	s.col, s.odc = col, nil
	return s
end
function Bo.duszki(dodaj, duszek, czas)
	local w = szukaj()
	Bo.kamienie()
	if wo.poz > 0 then for i, q in KEPY do dodaj(duszek("l2kepa" .. i, Zo.kepa, i), { x = q[1], y = q[2] }, min(0, wo.poz * 1.2 - 1.2)) end end
	-- wyciągnięta szyja: kręgi i głowa to osobne duszki, więc sięga dalej niż obrazek żółwia
	if w and w.hp > 0 and not w.pod then
		local n, f = Bo.wyciag(w)
		if n then
			local r, u, v = floor(w.rot / 22.5 + .5) % 16, G.kier(w.rot) local bl = w.bl > 0 and 2 or nil
			for q = 2.6, n - 1, .8 do local e = q / n dodaj(duszek(`l2krag{r % 8}{floor(q / .8) % 2}`, Zo.krag, r % 8 * 22.5, floor(q / .8) % 2), { x = w.x + u * q, y = w.y + v * q }, max(0, 1 - e * (f == 2 and 1.1 or .3)), bl) end
			dodaj(duszek(`l2leb{r}{f}{w.fazaB == 3 and 3 or 1}`, Zo.leb, r * 22.5, f, w.fazaB == 3 and 3 or 1), { x = w.x + u * n, y = w.y + v * n }, f == 2 and .1 or .8, bl)
		end
	end
	local jas = w and w.czeka and w.hp > 0 and wo.p and (wo.p.mg.krok or {})[NRP] or 0
	if jas > 2 then dodaj(duszek("l2Zspi1", Zo.zolw, 45, "spi", 0, 1), { x = w.dx, y = w.dy }, sin(czas * 1.3) * .06) elseif jas > 0 then dodaj(duszek("l2Zspi0", ciemna, 45, "spi", 0, 1), { x = w.dx, y = w.dy }, 0) end
end

-- ---------- obrazek ----------
local function kl(l, t) for i = 1, #l, 2 do if t < l[i] then return l[i + 1] end end return l[#l] end
function Bo.rysuj(w, duszek, czas, r)
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	local an, f = "stoi", floor(czas * 3) % 4
	local r8 = true -- ataki mają 8 kierunków, stanie i chód 16: mniej obrazków w pamięci
	if st == "scena" then an, f = w.an or "stoi", w.fr or 0
	elseif st == "idzie" then an, f, r8 = "idzie", floor(w.faza * .8) % 8, false
	elseif st == "stoi" then r8 = false
	elseif st == "ryczy" then an, f = "ryk", floor(czas * 9) % 4
	elseif st == "l2szyja" then if Bo.wyciag(w) then an, f = "bezgl", 0 else an, f = "klap", t < .22 and 0 or t < .7 and 1 or 0 end
	elseif st == "l2szyjd" then if Bo.wyciag(w) then an, f = "bezgl", 0 else an, f = "klap", t < .3 and 0 or t < 1.3 and 1 or 0 end
	elseif st == "l2zamiata" then if Bo.wyciag(w) then an, f, r8 = "bezgl", 1, false else an, f = "klap", 0 end
	elseif st == "l2ogon" then an, f = "ogon", kl({ .3, 4, .5, 3, .6, 0, .84, 1, .95, 4, 1.2, 3, 1.5, 2, 9, 2 }, t)
	elseif st == "l2kryje" then an, f = "kryje", t < .18 and 0 or 1
	elseif st == "l2wir" then an, f, r8 = "wir", 0, false
	elseif st == "l2plecy" then an, f = "plecy", floor(czas * 7) % 4
	elseif st == "l2trzep" then an, f = "trzep", t < .3 and 0 or floor(t * 14) % 4
	elseif st == "l2curl" then
		-- zamach tuż przed każdym rzutem, pchnięcie, a potem zamiata tor miotłą
		local C = CURL[fa] local u = (t - START + .4) % C[2]
		if t > START + (C[1] - 1) * C[2] + .4 or t < START - .4 then u = 9 end
		an, f = "curl", u < .4 and 0 or u < .62 and 1 or 2 + floor(t * 7) % 2
	elseif st == "l2wabi" then an, f = "wabi", floor(czas * 8) % 4
	elseif st == "l2zatrz" then an, f = "wabi", t < .48 and floor(czas * 20) % 4 or 4
	elseif st == "l2font" then an, f, r8 = "kryje", t < .2 and 0 or 1, false
	elseif st == "l2tonie" then an, f = "kryje", 1
	elseif st == "l2petla" then an, f = "garb", 4 + floor(czas * 7) % 4
	elseif st == "l2padl" or st == "l2lezy" then an, f = "staje", 3
	elseif st == "l2czka" then an, f = "lyk", t % .45 < .14 and 1 or 3
	elseif st == "l2nurek" then an, f = "kryje", 1
	elseif st == "l2plynie" then an, f = "garb", floor(czas * 5) % 4
	elseif st == "l2skacze" then an, f = "skok", t < .3 and 0 or 1
 end
	if r8 then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`l2Z{an}{r}{f}{fa}`, Zo.zolw, r * 22.5, an, f, fa)
end
function Bo.zadania(l, duszek)
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, wir = 1 } do for f = 0, n - 1 do table.insert(l, function() duszek(`l2Z{an}{r}{f}1`, Zo.zolw, r * 22.5, an, f, 1) end) end end end
	for r = 0, 14, 2 do for an, n in { klap = 2, bezgl = 1, kryje = 2, wabi = 5, trzep = 4, curl = 4, ogon = 5, ryk = 4, skok = 2 } do for f = 0, n - 1 do table.insert(l, function() duszek(`l2Z{an}{r}{f}1`, Zo.zolw, r * 22.5, an, f, 1) end) end end end
	for r = 0, 14, 2 do for f = 4, 7 do table.insert(l, function() duszek(`l2Zgarb{r}{f}2`, Zo.zolw, r * 22.5, "garb", f, 2) end) end end
	for n, ile in { maly = 16, gejzer = 4, dom = 1 } do for f = 0, ile - 1 do table.insert(l, function() duszek(`bel2{n}{f}`, Zo[n], f) end) end end
end
-- klatki tego, co robi żółw, liczy u siebie każdy gracz (z sieci przychodzi samo miejsce i czas); X = numer kamienia, vx i vy = czy jedzie
function Bo.pocisk(p)
	if p.typ == "l2dom" then p.fr = function() return 0 end
	elseif p.typ == "l2gejzer" then p.fr = function(q) return q.t < .08 and 0 or q.t < .5 and 1 + floor(q.t * 12) % 2 or 3 end
	elseif p.typ == "l2maly" then p.fr = function(q) return floor((q.X or 0) + .5) % 2 * 8 + (q.stoi and floor((q.X or 0) * 3 + .5) or floor(q.t * 14)) % 8 end end
end
-- leżący kamień znika, gdy ktoś go popchnął (jedzie już ten sam numer); na koniec zapada się w błoto
function Bo.kamienie()
	for _, p in N.poc do
		if p.typ:sub(1, 2) == "l2" and p.stoi and not p.kl_ then p.kl_ = true Bo.pocisk(p) end
		if p.typ == "l2maly" and p.stoi then
			p.z = -max(0, p.t - p.dl + .45) * 2.4
			for _, q in N.poc do if q ~= p and q.typ == "l2maly" and q.t < p.t and abs((q.X or 0) - (p.X or 0)) < .5 then p.dl = 0 end end
		end
	end
end
-- ---------- pokonany ----------
-- wraca do tego, czym był na początku: ziewa, chowa się po kolei i zasypia, skorupa zarasta kwiatami, siada na niej kaczka, a wyspa powoli odpływa w błoto
Bo.PADA = { dl = 4.4, tempo = .3, cicho = true, f = function(w, t, M)
	local G = M.G
	w.stan, w.rot, w.x, w.y, w.z, w.gl, w.fr = "scena", 45, w.sx, w.sy, 0, nil, 0
	if t < .7 then w.an, w.fr = "ryk", floor(t * 5) % 2 if M.raz("zi") then G.dzwiek("g_smok", 1, .5) end
	elseif t < 1 then w.an, w.fr = "staje", 3 if M.raz("pada") then G.dzwiek("wielkie", 1, .7) G.wstrzas(8) M.pyl(w.x, w.y, 3.4, 34, BLOTO, 7) end
	elseif t < 1.2 then w.an = "kryje" if M.raz("ch") then G.dzwiek("g_kamien", .9, .7) end
	elseif t < 1.4 then w.an, w.fr = "kryje", 1
	else
		local f = floor((t - 1.4) / .2)
		w.an, w.fr = "kwitnie", f < 4 and f or t < 2.7 and 4 or t < 3 and 5 or t < 3.25 and 6 or 4
		if t < 2.3 and M.raz(f) then G.dzwiek("pyk", .8, .7 + f * .13) M.pyl(w.x, w.y, 2.4, 9, { PAL.roz, PAL.papier, PAL.fioletj, PAL.drzewo2 }, 4, 2.4) end
		if f >= 4 and M.raz("kaczka") then G.dzwiek("g_lopot", .6, 1.5) end
		if t > 2.7 and M.raz("oko") then G.dzwiek("wezel", .7, .8) end
		if t > 3 and M.raz("kwa") then G.dzwiek("g_ptero", .7, 1.7) end
		if t > 3.25 then
			local e = min(1, (t - 3.25) / 1.05) w.gl = e * e * .95 w.x = w.sx + sin(t * 40) * .05 * (1 - e)
			if M.raz(floor(t / .12) + 50) then G.dzwiek("mikstura", .6, .9 - e * .5) M.pyl(w.x, w.y, 3.2, 8, BLOTO, 4) end
		end
		if t > 4.28 and M.raz("kon") then G.dzwiek("g_plusk", 1, .7) M.pyl(w.x, w.y, 2.6, 30, PLUSK, 7) G.krag(w.x, w.y, 4, .6) end
	end
end }
-- wejście: samotna wyspa bulgocze, trzęsie się, wstaje i okazuje się żółwiem
Bo.SCENA = { dl = 4.4, im = 2.7, f = function(w, t, M)
	w.rot, w.stan, w.fr = 45, "scena", 0
	if t < .9 then w.an, w.z = "spi", sin(t * 4) * .08 if M.raz(floor(t / .3)) and t > .2 then M.G.dzwiek("mikstura", .6, .5 + t * .2) M.pyl(w.x, w.y, 3.4, 6, PLUSK, 3) end
	elseif t < 1.9 then
		w.an = "spi" w.x = w.dx + sin(t * 60) * .12 w.z = (t - .9) * .5
		if M.raz(floor(t / .16) + 100) then M.G.wstrzas(2 + t * 1.6) M.G.dzwiek("grzeb", .8, .5) M.pyl(w.x, w.y, 3.2, 8, BLOTO, 5) end
	elseif t < 2.45 then
		w.an, w.fr, w.x, w.z = "kryje", t < 2.12 and 1 or 0, w.dx, max(0, .6 - (t - 1.9) * 2)
		if M.raz("wst") then M.G.dzwiek("wielkie", 1, .6) M.G.dzwiek("wybuch", .7, .5) M.G.wstrzas(10) M.G.krag(w.x, w.y, 6, .6) M.pyl(w.x, w.y, 3.4, 46, BLOTO, 9) end
	else w.z = 0 M.ryk(w, "ryk", .5) end
end }
return Bo
