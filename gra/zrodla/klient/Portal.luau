--!native
--!optimize 2
-- Portal: kocie drzwiczki w obręczy z włóczki. Kotek rysuje łapką koło, wskakuje i jest w bazie strefy, a drzwiczki idą za nim: stoją obok i prowadzą z powrotem dokładnie tam, gdzie skończył.
-- Jedne na raz: znikają po powrocie, przy wyprawie zwykłą drogą i gdy powstaną nowe. Póki trwa powrót, Pt.wraca = true, więc potwory się nie odnawiają (init.client.luau, przenies).
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Sf, Sc, Mi = require(script.Parent.Strefy), require(script.Parent.Scenka), require(script.Parent.Miejsca)
local Pt = { wraca = false }
local floor, max, min, sin, cos, pi, sqrt = math.floor, math.max, math.min, math.sin, math.cos, math.pi, math.sqrt
local c = O.c
local INK, PAP = R.INK, R.PAP
local g = Random.new()
local G, kot = nil, nil -- opis pól: q w init.client.luau
local Ka_ = nil
local function Ka() Ka_ = Ka_ or require(script.Parent.Kampania) return Ka_ end
local DL = 1.5 -- ile sekund otwierają się drzwiczki
local HOP = .36 -- ile trwa skok do środka i ze środka

-- ---------- wygląd ----------
local WLO = { PAL.fiolet, PAL.fioletj, PAL.oslona }
-- e = jak daleko jest otwieranie (0..6), f = klatka obrotu 0..7
local function drzwiczki(e, f)
	local o = R.model(38, 1.4)
	local zs, ro = 14.4, 12.6
	-- obręcz: dwie splecione nitki; przy otwieraniu rośnie tam, gdzie kotek prowadzi łapkę
	local ile = e >= 3 and 24 or 24 * (e + 1) / 4
	for n = 0, 1 do for i = 0, 23 do if i < ile then
		local a = i * pi / 12 + f * pi / 32 + (n == 0 and 0 or pi / 24)
		if e < 3 then a = pi / 2 - i * pi / 12 end
		local r = ro + (n == 0 and .5 or -.7)
		local s = o:at(cos(a) * r * .1, (n == 0 and -.09 or .09), (zs + sin(a) * r) * .1, 0, 1, 0, 90 - a * 180 / pi)
		s:m(0, 0, -1.4, 3.8, 2.4, 2.8, WLO[(i + n) % 3 + 1])
	end end end
	-- kłębek, z którego idzie nitka
	for _, q in { { 6, 3.6, 3.6 }, { 3.6, 6, 3.6 }, { 4.8, 4.8, 5.4 } } do o:m(11, -6, 0 + (6 - q[3]) / 4, q[1], q[2], q[3], PAL.fiolet) end o:m(11, -9.1, 1.6, 4, .5, .9, PAL.fioletj) o:m(11, -8.8, 3, 3, .5, .9, PAL.oslona)
	for i = 0, 4 do o:m(8 - i * 1.9, -5 + i, 0, 2.2, 1.2, .8, i % 2 == 0 and PAL.fioletj or PAL.fiolet) end
	if e < 3 then return R.duszek(o, { prog = .5 }) end
	-- kocie uszy na obręczy, a w środku wyrasta rama drzwiczek
	for q = -1, 1, 2 do
		local u = o:at(q * .82, -.02, 2.42, 0, e == 3 and .6 or 1, 0, q * 24)
		for i = 0, 3 do u:m(0, 0, i * 1.7, 7.4 - i * 1.9, 3 - i * .4, 1.8, i % 2 == 0 and PAL.fiolet or PAL.fioletj) end
		u:m(0, -1.6, .6, 3.4, .5, 2.6, PAL.roz) u:m(0, -1.5, 3, 1.6, .5, 1.6, PAL.roz)
	end
	local h = e == 3 and .5 or e == 4 and .8 or 1
	local W, H = 15 * h, 18 * h
	local z0 = zs - H / 2
	for q = -1, 1, 2 do o:m(q * (W / 2 - .9), -.6, z0, 1.9, 3, H, PAL.krem) o:m(0, -.6, q < 0 and z0 or z0 + H - 1.8, W, 3, 1.8, PAL.krem) o:m(q * (W / 2 - 1.6), -.4, zs - H / 2 + .9, 3, 2.2, 2, PAL.krem) o:m(q * (W / 2 - 1.6), -.4, zs + H / 2 - 2.9, 3, 2.2, 2, PAL.krem) end
	local function lapa(y, z, m, k) o:m(0, y, z - 2.8 * m, 4.6 * m, .5, 3.2 * m, k) for i = -1, 1 do o:m(i * 2.5 * m, y, z + (i == 0 and 1.9 or 1.1) * m, 1.8 * m, .5, 2.2 * m, k) end end
	local Wi, Hi = W - 3.6, H - 3.6
	-- wir w środku kręci się wokół świecącej łapki
	o:m(0, .6, z0 + 1.8, Wi, .6, Hi, PAL.mapa)
	if e > 4 then
		for i = 0, 2 do for j = 0, 2 do
			local a = i * 2 * pi / 3 - f * pi / 12 + j * .42
			o:m(cos(a) * 4.7, .1, zs + sin(a) * 6 - .8, 2.2 - j * .5, .5, 2 - j * .4, j == 0 and PAL.oslonaj or j == 1 and PAL.oslona or PAL.fiolet)
		end end
		lapa(-.3, zs - 2, 1.05, f % 4 < 2 and PAL.oslonaj or PAL.papier)
	end
	-- klapka: zamknięta ma łapkę, a otwarta zwisa spod ramy i się kołysze
	local kl = e < 5 and Hi or e == 5 and Hi * .55 or 2.3 + floor(sin(f * pi / 4) * .8 + .5)
	o:m(0, -.9, z0 + H - 1.8 - kl, Wi - .4, 1, kl, PAL.fiolet) o:m(0, -1.1, z0 + H - 1.8 - kl, Wi, 1.2, 1.2, PAL.fioletj)
	if e < 5 then lapa(-1.6, zs - .4, h, PAL.krem) end
	return R.duszek(o, { prog = .5 })
end
Pt.drzwiczki = drzwiczki
local PAM = {}
local function obraz(e, f) if e < 3 then f = 0 end local k = e * 8 + f if not PAM[k] then PAM[k] = drzwiczki(e, f) end return PAM[k] end

-- ---------- stan ----------
local por = nil -- otwarte drzwiczki: { n = kraina, x, y = gdzie stoją, rx, ry, rot = gdzie i jak stał kotek, baza }
local ot = nil -- otwieranie: { t, mig, e }
local ob = nil -- drzwiczki w bazie, wpis na liście Miejsca.OB
local hop = nil -- skok: { t, x0, y0, x1, y1, po = co na końcu }
local zam = nil -- drzwiczki, które się właśnie zamykają: { n, x, y, t }
local wola = -9 -- kiedy kotek ostatnio narzekał
local przycisk, widac = nil, false
local function klatka() return floor(G.czas() * 12) % 8 end
local function iskry(x, y, n, v) for _ = 1, n do local a = g:NextNumber(0, 6.28) G.kostka(x + cos(a) * .6, y + sin(a) * .6, 1.4 + sin(a) * 1.2, ({ PAL.fioletj, PAL.oslonaj, PAL.papier, PAL.fiolet })[g:NextInteger(1, 4)], v or 4, .22) end end
local function nie(t) if G.czas() - wola > .8 then wola = G.czas() G.dzwiek("nie") G.napis(t, PAP) end end
local function zdejmij() -- drzwiczki w bazie znikają
	if not ob then return end
	local l = Mi.OB[ob.baza] or {}
	for i = #l, 1, -1 do if l[i] == ob then table.remove(l, i) end end
	ob = nil
end
-- gdzie w krainie n stoją otwarte drzwiczki (nil = nigdzie); dla minimapy
function Pt.miejsce(n) if por and por.n == n then return por.x, por.y end return nil end
-- dokąd prowadzą drzwiczki stojące w bazie (nil = nie ma ich)
function Pt.dokad() return por and por.n or nil end
local function skocz(x, y, po) hop = { t = 0, x0 = kot.x, y0 = kot.y, x1 = x, y1 = y, po = po } kot.scena = { v = 0 } kot.cel = G.kat(x - kot.x, y - kot.y) G.dzwiek("zryw", .9, 1.2) end
local function wskocz(x, y, n)
	skocz(x, y, function()
		kot.zz = 0 kot.scena = nil
		G.dzwiek("karton", .6, 1.3) iskry(x, y, 16, 5)
		Mi.przejdz(n)
		kot.scena = { v = 0, ukr = true }
	end)
end
local function wroc()
	if not por or Mi.zajety() or kot.hp <= 0 then return end
	local n = por.n
	wskocz(ob.x, ob.y, n)
	Pt.wraca = true
end
function Pt.uzyj()
	if not G or kot.hp <= 0 or ot or hop then return end
	if Sc.jest() then nie("NOT DURING THE SHOW") return end
	if Mi.zajety() or kot.anim == "czyta" then return end
	local n = O.gdzie
	if not Ka().jest(n) then nie(Sf.wBazie(n) and (por and "THE CAT DOOR IS OVER THERE" or "ALREADY HOME") or "NO CAT DOORS HERE") return end
	if Ka().zamknieta() and not kot.przez then nie("THE ARENA IS SEALED") return end
	if require(script.Parent.Samouczek).trzyma() then return end
	-- wolne miejsce obok kotka, najchętniej z tyłu, żeby drzwiczki go nie zasłaniały
	local x, y = nil, nil
	for _, r in { 2.4, 1.9, 3 } do for _, a in { 135, 160, 110, 180, 90, 0, 270, 315, 225, 45 } do
		local X, Y = kot.x + cos(a * pi / 180) * r, kot.y + sin(a * pi / 180) * r
		if not x and not G.zajete(X, Y) and not G.zajete(X - .6, Y + .3) and not G.zajete(X + .6, Y - .3) and G.prosto(kot.x, kot.y, X, Y) then x, y = X, Y end
	end end
	if not x then x, y = kot.x, kot.y end
	G.zamknij()
	kot.anim, kot.t, kot.blok = "stoi", 0, false
	kot.scena = { v = 0, gest = true }
	kot.cel = G.kat(x - kot.x, y - kot.y)
	ot = { t = 0, mig = kot.mig, x = x, y = y, rot = kot.rot, e = 0 }
	if zam then zam = nil end
	G.dzwiek("g_portal", .8, 1) G.dzwiek("nawija", .9, 1.1) G.dzwiek("szur", .7, 1.3)
end
local function przerwij(t)
	local q = ot
	ot = nil
	if kot.scena and kot.scena.gest then kot.scena = nil end
	iskry(q.x, q.y, 14, 3) G.dzwiek("zaciska", .8, .8)
	if t then G.napis(t, c(PAL.czerj)) end
end
local function gotowe()
	local q = ot
	ot = nil
	zdejmij()
	local n = O.gdzie
	por = { n = n, x = q.x, y = q.y, rx = kot.x, ry = kot.y, rot = q.rot, baza = Sf.baza(n) }
	wskocz(q.x, q.y, por.baza)
end

function Pt.krok(dt)
	if not widac and przycisk then przycisk.Visible = false end
	widac = false
	if zam then zam.t += dt if zam.t > .7 then zam = nil end end
	if ot then
		local q = ot
		-- cios przerywa rysowanie, a śmierć tym bardziej
		if kot.hp <= 0 then przerwij() return end
		if kot.mig > q.mig + .01 then przerwij("INTERRUPTED!") return end
		q.mig = kot.mig
		q.t += dt
		local e = min(6, floor(q.t / DL * 7))
		if e ~= q.e then
			q.e = e
			if e < 3 then G.dzwiek("szur", .5, 1.2 + e * .12) elseif e == 3 then G.dzwiek("wezel", .9, 1.1) G.krag(q.x, q.y, 1.8, .3, c(PAL.fioletj)) elseif e == 5 then G.dzwiek("otworz", .8, 1.4) G.krag(q.x, q.y, 2.6, .35, c(PAL.oslonaj)) iskry(q.x, q.y, 12, 5) end
		end
		if g:NextNumber() < dt * 26 then
			-- iskry spod łapki, tam gdzie rośnie obręcz
			local a = pi / 2 - min(1, q.t / DL * 2) * 2 * pi
			G.kostka(q.x + cos(a) * .9, q.y - cos(a) * .9, 1.6 + sin(a) * 1.4, g:NextInteger(0, 1) == 1 and PAL.fioletj or PAL.oslonaj, 1.4, .2)
		end
		if q.t >= DL then gotowe() end
		return
	end
	if hop then
		local q = hop
		q.t += dt
		local e = math.clamp(q.t / HOP, 0, 1)
		if q.t > 0 then kot.scena = kot.scena or { v = 0 } kot.scena.ukr = nil end
		kot.x, kot.y, kot.zz = q.x0 + (q.x1 - q.x0) * e, q.y0 + (q.y1 - q.y0) * e, sin(e * pi) * 1.5
		if e >= 1 then hop = nil kot.zz = 0 q.po() end
	end
	-- kraina odnowiła się, gdy kotek był w bazie: nie ma już miejsca, do którego prowadziły drzwiczki
	if por and ob and not hop and not Mi.zajety() and O.gdzie == ob.baza and require(script.Parent.Odnowa).minelo(por.n) then
		iskry(ob.x, ob.y, 14, 3) G.dzwiek("zaciska", .8, .8) G.napis("THE MAP HAS RESET", PAP)
		zdejmij() por = nil
	end
	if por and g:NextNumber() < dt * 7 then
		local x, y = nil, nil
		if ob and O.gdzie == ob.baza then x, y = ob.x, ob.y elseif O.gdzie == por.n then x, y = por.x, por.y end
		if x then iskry(x, y, 1, 1.4) end
	end
end
-- kotek wyskakuje z drzwiczek na podane miejsce
local function wyskocz(x, y, X, Y, rot)
	kot.x, kot.y = x, y
	kot.scena = { v = 0, ukr = true }
	kot.cel = G.kat(X - x, Y - y) kot.rot, kot.rotp = kot.cel, kot.cel
	hop = { t = -.3, x0 = x, y0 = y, x1 = X, y1 = Y, po = function() kot.scena = nil kot.niet = max(kot.niet, 1.5) kot.cel = rot or kot.cel G.dzwiek("krok") end }
end
-- po każdym wejściu na planszę
function Pt.wszedl(n)
	ot, hop, zam = nil, nil, nil
	if not por then Pt.wraca = false return end
	if Pt.wraca and n == por.n then
		-- z powrotem dokładnie tam, gdzie kotek skończył; drzwiczki zamykają się za nim
		local q = por
		Pt.wraca = false
		zdejmij() por = nil
		zam = { n = n, x = q.x, y = q.y, t = -.9 }
		wyskocz(q.x, q.y, q.rx, q.ry, q.rot)
		return
	end
	Pt.wraca = false
	if n == por.baza and not ob then
		local p = Mi.PORTAL[n] or Mi.START[n]
		local x, y = G.wolne(p[1], p[2])
		ob = { id = "kociedrzwi", baza = n, x = x, y = y, z = 0, st = { G.wolne(x + 2.2, y - .7) }, tab = `BACK TO {Ka().POZ[por.n].n}`, ik = "mp_por", kol = PAL.fiolet, wz = 4.4, portal = true, rys = function() return obraz(6, klatka()) end, gdy = wroc }
		Mi.OB[n] = Mi.OB[n] or {}
		table.insert(Mi.OB[n], ob)
		wyskocz(x, y, ob.st[1], ob.st[2], 45)
	elseif not Sf.wBazie(n) and n ~= "trening" and n ~= por.n or n == por.n then
		-- nowa wyprawa zwykłą drogą: stare drzwiczki przepadają
		zdejmij() por = nil
	end
end
function Pt.duszki(dodaj, ekran, czas)
	if ot then dodaj(obraz(ot.e, klatka()), ot, 0)
	elseif por and O.gdzie == por.n then dodaj(obraz(6, klatka()), por, 0)
	elseif zam and O.gdzie == zam.n then dodaj(obraz(zam.t < 0 and 6 or max(0, 5 - floor(zam.t * 8)), klatka()), zam, 0) end
end
-- przycisk pod kołem zębatym (Ustawienia.luau), obok flaszek
local ikona, zapas = nil, 0
local function rysIkony()
	local o = R.model(45, .68)
	for i = 0, 15 do local a = i * pi / 8 o:at(cos(a) * 1.15, 0, 1.3 + sin(a) * 1.15, 0, 1, 0, 90 - a * 180 / pi):m(0, 0, -1.4, 4.8, 3, 2.8, WLO[i % 3 + 1]) end
	o:m(0, 0, 5, 14, 1, 16, PAL.oslonac) for q = -1, 1, 2 do o:m(q * 4, -.6, 20, 4.4, 2, 2, PAL.krem) o:m(q * 4.4, -.6, 22, 2.4, 2, 1.8, PAL.krem) end
	o:m(0, -1.4, 7.4, 6.4, 1, 5, PAL.krem) for i = -1, 1 do o:m(i * 3.6, -1.4, 13.4 + (i == 0 and 1 or 0), 2.4, 1, 2.8, PAL.krem) end
	return R.duszek(o, { prog = .5, cien = false })
end
function Pt.start(x)
	G = x kot = x.kot
	local b = Instance.new("TextButton")
	b.BackgroundTransparency = 1 b.Text = "" b.AutoButtonColor = false b.ZIndex = 5 b.Name = "Przycisk_portal" b.Visible = false b.Parent = O.gui
	b.InputBegan:Connect(function(e) if e.UserInputType == Enum.UserInputType.MouseButton1 or e.UserInputType == Enum.UserInputType.Touch then Pt.uzyj() end end)
	przycisk = b
end
function Pt.rysuj(gora, czas)
	if not Ka().jest(O.gdzie) or kot.hp <= 0 or Sc.jest() then return end
	ikona = ikona or rysIkony()
	if zapas < 14 * 9 then zapas += 1 if zapas % 9 == 0 then local k = zapas // 9 - 1 if k < 6 then obraz(k, 0) else obraz(6, k - 6) end end end -- klatki liczą się po cichu, zanim będą potrzebne
	local s = 30
	local X, Y = 3 * O.serceW + 8, gora + 42
	local zamk = Ka().zamknieta() and not kot.przez
	O.kafel("portal", "portal", X, Y, s, ikona, G.dotyk and "" or "T", ot and 1 - min(1, ot.t / DL) or 0, zamk, false, nil, 0)
	przycisk.Position, przycisk.Size, przycisk.Visible = UDim2.fromOffset(X * O.sk, Y * O.sk), UDim2.fromOffset((s + 10) * O.sk, (s + 14) * O.sk), true
	widac = true
end
return Pt
