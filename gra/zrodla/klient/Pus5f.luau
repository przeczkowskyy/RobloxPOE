--!native
--!optimize 2
-- Kraina pustyni 5, to, co się dzieje na planszy: trzy kryształy i kocia brama, Brama Czasu, scena z Grimalkinem oraz pułapki (kolce w rytmie, strzały z płytki, toczący się głaz).
-- Postęp trzyma Ka.st: p5k1..3 = mam kryształ, p5w1..3 = włożony w bramę, p5scena = scenę już widziałem.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = require(script.Parent.Pus5c)
local E = require(script.Parent.Pus5e)
local D = require(script.Parent.Pus5d)
local F = { POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZC, NOC, IND, TUR, TER, BL = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.pnoc, PAL.pindygo, PAL.pturkus, PAL.pterak, PAL.blyskj
local MO = 5
local g = Random.new()
local G, Be, kot0, L_ = nil, nil, nil, nil
local Ka, Sc, O = nil, nil, nil
local PAM = {}
local function pam(k, f, ...) local s = PAM[k] if not s then s = f(...) PAM[k] = s end return s end
local function K(i, j) return i * 4 + 2 - 80, 62 - 4 * j end
local function kol(h) return R.u32(R.hx(h)) end
local function los(a, b) return g:NextNumber(a, b) end
local function ja() return G.kot or kot0 end
local BX, BY = K(19, 13.5) -- środek bramy
local SX, SY = K(19, 6) -- tu leży sfinks
local CX, CY = K(14.35, 3.05) CX, CY = CX + .42, CY + .42 -- podest Bramy Czasu
F.SX, F.SY, F.CX, F.CY = SX, SY, CX, CY
function F.start(N, L) G, Be, kot0, L_ = N.G, N.Be, N.kot, L Ka, Sc, O = nil, nil, nil end
local function silnik() if not Ka then Ka, Sc, O = require(script.Parent.Kampania), require(script.Parent.Scenka), require(script.Parent.Obraz) end return Ka end

-- ---------- kocia brama ----------
-- wielki pysk kota na dwóch skrzydłach: oczami są rubin i szmaragd, a klejnotem na czole szafir. m = które kryształy już siedzą (bity 1, 2, 4), e = rozsunięcie 0..10, sw = oczy płoną
local function brama(m, e, sw, f)
	local o = R.model(0, 1)
	local W, H = 6, 9
	o:box(0, .2, 0, 12.4, 1.6, .12, PAL.p5murc) o:box(0, -.5, .1, 12.2, .3, .1, ZC)
	local u = W * (1 - e / 10 * .94) -- tyle skrzydła jeszcze widać; reszta wjechała w słup
	for q = -1, 1, 2 do
		-- s(x, …): klocek w miejscu x skrzydła (0 = środek bramy), przycięty do tego, co wystaje ze słupa
		local prz = W - u
		local function s(x, y, z, w, d, h, k) local a, b = x - w / 2 + prz, x + w / 2 + prz b = min(b, W) if b - a > .05 then o:box(q * (a + b) / 2, y, z, b - a, d, h, k) end end
		s(3, .3, 0, 6, 1, H, PAL.p5mur) s(3, -.25, 0, 6, .2, 1, PAL.p5murc) s(3, -.25, H - .7, 6, .24, .7, IND) for i = 0, 5 do s(.5 + i, -.4, H - .55, .5, .14, .4, i % 2 == 0 and ZL or TUR) end
		s(5.6, -.25, 1, .5, .2, H - 1.7, ZC) for i = 0, 3 do s(5.6, -.38, 1.5 + i * 1.7, .34, .12, .7, i % 2 == 0 and TER or IND) end
		-- pysk
		s(2.1, -.35, 1.7, 4.2, .4, 4.6, NOC) s(1.9, -.35, 1.2, 3, .4, 1, NOC) s(2.4, -.35, 6, 3.6, .4, .8, NOC) s(3.3, -.35, 6.7, 1.9, .4, .8, NOC) s(3.6, -.35, 7.4, 1.1, .4, .6, NOC) s(3.3, -.58, 6.6, .9, .14, .9, TER)
		s(.95, -.62, 1.7, 1.9, .24, 1.3, PAL.czarny) s(.4, -.72, 2.9, .8, .2, .5, TER) s(.1, -.78, 1.9, .2, .1, 1, INK) s(.7, -.78, 1.75, 1.1, .1, .22, INK)
		for i = 0, 2 do s(3.4, -.62, 1.9 + i * .5, 2, .1, .13, PAP) end
		s(1, -.6, 5, 1.6, .16, .3, ZL) s(2.6, -.6, 5.4, 1.6, .16, .3, ZL) s(3.9, -.6, 4.4, .5, .16, 1.2, ZL) -- złote brwi i kreska przy oku
		-- oko: gniazdo na kryształ
		local i = q < 0 and 1 or 2 local mam = floor(m / i) % 2 == 1 local c = E.KR[i]
		s(2.2, -.6, 3.3, 2.5, .2, 1.9, ZC) s(2.2, -.72, 3.5, 2.1, .16, 1.5, INK)
		if mam then s(2.2, -.95, 3.55, 1.5, .5, 1.4, c.c) s(2.2, -1.15, 3.75, .9, .3, 1, sw and (f % 2 == 0 and PAP or c.j) or c.j) s(1.85, -1.32, 4.4, .35, .1, .3, PAP) if sw then for a = 0, 7 do local x, z = cos(a * pi / 4 + f * .2) * 1.7, sin(a * pi / 4 + f * .2) * 1.4 s(2.2 + x, -.9, 4.15 + z, .34, .16, .34, c.j) end end else s(2.2, -.82, 3.95, .5, .1, .6, c.d) end
	end
	-- klejnot na czole jedzie z lewym skrzydłem
	local x = -(W - u)
	if -x < 4.6 then
		local c = E.KR[3] o:box(x, -.62, 6.1, 1.9, .24, 1.7, ZC) o:box(x, -.74, 6.3, 1.5, .16, 1.3, INK)
		if m >= 4 then o:box(x, -1, 6.35, 1.1, .5, 1.2, c.c) o:box(x, -1.2, 6.55, .6, .3, .8, sw and (f % 2 == 0 and PAP or c.j) or c.j) else o:box(x, -.84, 6.7, .4, .1, .5, c.d) end
	end
	-- nadproże
	o:box(0, .3, H, 13, 1.5, 1, PAL.p5murj) o:box(0, -.5, H + .15, 13, .2, .3, ZL) o:box(0, .3, H + 1, 11, 1.3, .5, PAL.p5mur) for i = -2, 2 do o:box(i * 2.2, -.55, H + .5, .9, .14, .36, i % 2 == 0 and TUR or TER) end o:box(0, -.6, H + .3, 1.7, .3, 1.1, ZL) o:box(0, -.8, H + .5, 1, .12, .7, IND)
	return R.duszek(o, { prog = .3, hatch = true })
end
F.brama = brama

-- ---------- Brama Czasu ----------
-- pierścień z zegarową tarczą; st = 0 przygasła, 1 otwarta; f = 0..7
local function zegar(st, f)
	local o = R.model(45, 1)
	local b = o:at(0, 0, 5.4)
	local r0 = 3.9
	for i = 0, 23 do local a = i * pi / 12 b:at(sin(a) * r0, 0, cos(a) * r0, 0, 1, 0, a * 180 / pi):box(0, 0, -.45, 1.12, 1, .95, i % 2 == 0 and ZL or ZC) end
	for i = 0, 11 do local a = i * pi / 6 local w = b:at(sin(a) * r0, -.56, cos(a) * r0, 0, 1, 0, a * 180 / pi) w:box(0, 0, -.32, i % 3 == 0 and .5 or .26, .12, i % 3 == 0 and .66 or .5, i % 3 == 0 and (st > 0 and PAL.oslonaj or IND) or NOC) end
	for i = 0, 3 do local a = i * pi / 2 b:at(sin(a) * (r0 + .7), 0, cos(a) * (r0 + .7), 0, 1, 0, a * 180 / pi):box(0, 0, -.3, 1.3, 1.2, .8, TUR) end
	b:box(0, 0, 4.9, .9, .9, 1.1, NOC) for q = -1, 1, 2 do b:box(q * .3, 0, 6, .26, .4, .5, NOC) b:box(q * .2, -.5, 5.4, .22, .1, .22, BL) end -- kot na szczycie
	-- to, co w środku: wir z epok
	local K_ = st == 0 and { NOC, IND, NOC, IND } or { PAL.chaos, PAL.fiolet, PAL.oslona, PAL.oslonaj }
	b:box(0, .3, -3.2, 4.4, .2, 6.4, K_[1]) b:box(0, .3, -2.2, 6.4, .2, 4.4, K_[1]) b:box(0, .3, -2.8, 5.6, .2, 5.6, K_[1])
	for k = 0, 2 do for i = 0, 7 do local a = i * pi / 4 + k * .5 - f * pi / 16 * (st == 0 and .5 or 1) local r = 2.9 - k * .85 + (i % 2) * .2 b:at(sin(a) * r, .1 - k * .06, cos(a) * r, 0, 1, 0, a * 180 / pi + 64):box(0, 0, -.2, 1.5 - k * .3, .14, .38, K_[(k + i) % 2 + 2]) end end
	if st > 0 then b:box(0, -.12, -.5, 1, .14, 1, PAP) b:box(0, -.14, -.75, .5, .14, 1.5, PAP) b:box(0, -.14, -.25, 1.5, .14, .5, PAP) end
	-- wskazówki kręcą się do tyłu
	b:at(0, -.4, 0, 0, 1, 0, -f * 45):box(0, 0, -.2, .3, .16, 3.1, st > 0 and PAP or ZC) b:at(0, -.46, 0, 0, 1, 0, -f * 11 + 60):box(0, 0, -.2, .44, .16, 2.1, st > 0 and PAP or ZC) b:box(0, -.5, -.3, .6, .2, .6, ZL)
	if st > 0 then for i = 0, 5 do local a = i * 1.05 + f * .3 local r = 5.2 + (f + i) % 4 * .35 b:box(sin(a) * r, -.2, cos(a) * r, .28, .28, .28, i % 2 == 0 and PAL.oslonaj or PAP) end end
	return R.duszek(o, { prog = .3 })
end
F.zegar = zegar
local function tablica()
	local o = R.model(30, 1.25)
	o:m(0, 0, 0, 8, 7, 2, PAL.p5murj) o:m(0, 0, 0, 2.2, 2.2, 12, PAL.ppien) o:m(0, -1.4, 8, 17, 1.4, 9, PAL.wieko) o:m(0, -1.4, 7.6, 18, 1.8, 1, PAL.skrzynia) o:m(0, -1.4, 16.6, 18, 1.8, 1, PAL.skrzynia)
	for i = 0, 1 do o:m(-1 + i, -2.3, 13.6 - i * 2.4, 12 - i * 3, .4, 1, PAL.krem) end for _, q in { { 4.4, 2 }, { 2, 4.4 }, { 3.6, 3.6 } } do o:m(5.4, -2.3, 11 - q[2] / 2, q[1], .5, q[2], PAL.zloto) end o:m(5.4, -2.7, 11, .5, .4, 1.7, INK) o:m(5.9, -2.7, 10.8, 1.4, .4, .5, INK)
	return R.duszek(o, { prog = .5 })
end

-- ---------- dymek z tekstem ----------
local function dymek(t, zly)
	silnik()
	local l = t:upper():split("\n") local sw = 0 for _, q in l do sw = max(sw, O.szer(q)) end
	local w, h = sw + 30, #l * 18 + 20
	local ink, pap, lit = kol(zly and PAL.pgrimj or PAL.tusz), kol(zly and PAL.mapac or PAL.papier), kol(zly and PAL.pgrimb or PAL.tusz)
	local s = { w = w, h = h + 12, col = buffer.create(w * (h + 12) * 4), z = buffer.create(w * (h + 12)), ox = -(w // 2), oy = -(h + 12) }
	buffer.fill(s.z, 0, 250)
	O.naBuforze(s.col, w, h + 12, function()
		O.owal(0, 0, w, h, 7, R.PAP) O.owal(1, 1, w - 2, h - 2, 7, ink) O.owal(3, 3, w - 6, h - 6, 5, pap)
		local dx = w // 2 for i = 0, 9 do O.pkt(dx - 9 + i, h - 3 + i, 19 - 2 * i, 1, ink) end for i = 0, 7 do O.pkt(dx - 7 + i, h - 4 + i, 15 - 2 * i, 1, pap) end
		for i, q in l do O.tekst(q, w // 2, 11 + (i - 1) * 18, lit, 1) end
	end)
	return s
end

-- ---------- scena: Brama Czasu i sfinks ----------
F.TEKST = { "Ah. The kitty.\nYou are three thousand\nyears late.", "My friend loves riddles.\nWrong answers\nhe has for lunch." }
local SCE = nil -- to, co teraz rysuje hak duszki: { t = czas sceny }
local CZ = { otw = 1.7, arena = 3.3, stoja = 6.6, t1 = 7, t2 = 9.8, czar = 12.5, sfinks = 13.1, wraca = 15.2, znika = 17, dl = 18 }
F.CZ = CZ
local TX, TY = CX + 3.2, CY - 3.2 -- przed samym podestem
local PX, PY = CX + 14.5, CY - 3 -- stąd ciągnie psa
local function sciezka(e) return PX + (TX - PX) * e, PY + (TY - PY) * e end
local function ryba(e) e = max(0, min(1, e)) return e * e * (3 - 2 * e) end
local function otworz(o) o.B.otworz() o.pc = o.pc or 0 end
local function klik(d) -- za drugim razem scenę można pominąć jednym kliknięciem
	local ok, c = pcall(function() local UIS = game:GetService("UserInputService") return UIS.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch or i.KeyCode == Enum.KeyCode.Space then d.dl = 0 end end) end)
	return ok and c or nil
end
local function pokazArene() local q = Ka.pok(L_.n_ or "pus5") local nr = q.nr[6 * 1000 + 19] if nr then Ka.zdalnie("pok", nr) end end
function F.scena(o)
	silnik()
	if SCE or Sc.jest() then return end
	local st = o.B.st local drugi = st.p5scena == true
	local w = { dx = BX, dy = BY - 1, x = BX, y = BY - 1, hp = 1, stan = "stoi", t = 0, bt = { n = drugi and "CLICK TO SKIP" or "THE GATE OF TIME" } }
	SCE = { t = 0 }
	local pol = nil
	local d = { dl = CZ.dl, im = drugi and .2 or 99 }
	if drugi then pol = klik(d) end
	function d.f(q, t, N)
		if not SCE then return end
		SCE.t = t
		local function raz(id, od) return t >= od and N.raz(id) end
		-- 1. kryształy zapalają się po kolei, brama z hukiem się rozsuwa
		for i = 1, 3 do if raz("k" .. i, .15 + i * .38) then o.sw = true G.dzwiek("g_gong", .8, .8 + i * .2) G.wstrzas(2 + i) G.krag(BX, BY - 1, 2 + i * 1.4, .4) N.pyl(BX + (i - 2) * 2.2, BY - 1.4, .5, 8, { E.KR[i].c, E.KR[i].j, PAP }, 5, 5) end end
		if raz("o", CZ.otw) then otworz(o) pokazArene() G.dzwiek("g_p5brama", 1.2, 1) G.dzwiek("wielkie", 1, .6) G.wstrzas(12) end
		if t > CZ.otw then o.pc = min(1, (t - CZ.otw) / 1.5) if t < CZ.otw + 1.5 then G.wstrzas(3) if g:NextNumber() < .6 then N.pyl(BX, BY, 5.6, 1, { PAL.p5mur, PAL.p5murj, PAL.ppiasek }, 5, .3) end end end
		if raz("o2", CZ.otw + 1.5) then G.dzwiek("wielkie", .9, .8) G.wstrzas(8) N.pyl(BX - 5, BY, 1, 10, { PAL.p5mur, PAL.ppiasek }, 6) N.pyl(BX + 5, BY, 1, 10, { PAL.p5mur, PAL.ppiasek }, 6) end
		-- kamera: brama, potem w głąb grobowca, na sfinksa i z powrotem
		local x, y = BX, BY - 1
		local gx, gy = CX + 5.4, CY - 3.6
		if t > CZ.arena - .9 then local e = ryba((t - CZ.arena + .9) / 1.9) x, y = x + (gx - x) * e, y + (gy - y) * e end
		if t > CZ.sfinks - .35 then local e = ryba((t - CZ.sfinks + .35) / .7) - ryba((t - CZ.wraca + .3) / .8) x, y = x + (SX - x) * e, y + (SY - y) * e end
		q.dx, q.dy, q.x, q.y = x, y, x, y
		-- 2. Grimalkin i pies
		if t > CZ.arena and t < CZ.stoja then if N.raz("l" .. floor(t / .55)) then G.dzwiek("g_p5lancuch", .7, los(.9, 1.15)) end if N.raz("s" .. floor(t / 1.1)) then G.dzwiek("g_p5skom", .7, los(1, 1.2)) end if g:NextNumber() < .3 then local a, b = sciezka(ryba((t - CZ.arena) / (CZ.stoja - CZ.arena)) * .8) N.pyl(a + 2.4, b, .4, 1, { PAL.ppiasek, PAL.p5posc }, 3) end end
		if raz("t1", CZ.t1) then G.dzwiek("g_p5smiech", .9, 1.05) end
		if raz("t2", CZ.t2) then G.dzwiek("g_p5smiech", .8, .85) end
		if raz("cz", CZ.czar) then G.dzwiek("g_p5czar", 1, 1) for i = 0, 8 do N.pyl(TX + (SX - TX) * i / 9, TY + (SY - TY) * i / 9, .4, 2, { PAL.pgrimb, PAL.fiolet, PAP }, 3, 3 + sin(i / 9 * pi) * 3) end end
		if raz("oc", CZ.sfinks + .3) then G.dzwiek("rozpad", .8, .6) G.wstrzas(5) N.pyl(SX, SY, 2, 14, { PAL.p5mur, PAL.p5murj }, 4, 3) end
		if raz("oc2", CZ.sfinks + 1) then G.dzwiek("g_gong", 1, .6) G.dzwiek("g_p5sfinks", 1, .8) G.wstrzas(7) G.krag(SX, SY, 5, .5) end
		if raz("w", CZ.wraca + .4) then G.dzwiek("g_p5smiech", 1, 1.15) end
		if raz("w2", CZ.wraca + .9) then G.dzwiek("g_p5skom", 1, 1.3) end
		if raz("zn", CZ.znika) then G.dzwiek("g_p5wrota", 1.1, 1) G.dzwiek("chaos", .8, .8) G.wstrzas(9) for i = 0, 2 do G.krag(CX + 1, CY - 1, 5 - i * 1.4, .5) end N.pyl(CX + .8, CY - .8, 2, 34, { PAL.oslonaj, PAL.fiolet, PAP, PAL.pgrimb }, 7, 4) end
	end
	Sc.wlasna(w, d, drugi and "you know how this ends" or "", function()
		if pol then pcall(function() pol:Disconnect() end) end
		SCE = nil st.p5scena = true
		if not o.otw then otworz(o) pokazArene() end o.pc = 1
		Ka.wersja += 1
		Ka.baner("THE TOMB IS OPEN", "somebody is awake in there", kol(PAL.pgrimb))
	end)
end
-- które kryształy już siedzą w bramie
local function maska(st) return (st.p5w1 and 1 or 0) + (st.p5w2 and 2 or 0) + (st.p5w3 and 4 or 0) end
F.BRAMA = {
	tab = "THE CAT GATE", kol = PAL.zlotoc, wz = 10.8, st = { 0, -3.4 }, zostaje = true,
	rys = function(cz, o)
		local m = o.B and maska(o.B.st) or 0 if o.otw then m = 7 end
		local e = o.otw and floor((o.pc or 0) * 10 + .5) or 0 local sw = m == 7 and (o.sw or o.otw) and e < 10
		local f = sw and floor(cz * 8) % 4 or 0
		return pam(`br{m}{e}{sw}{f}`, brama, m, e, sw, f)
	end,
	-- wszystko już włożone i boss pokonany w poprzedniej wyprawie: brama stoi otworem
	start = function(o, B) silnik() F.o = o o.pc = 0 o.q, o.y = 14 * 1000 + 19, B.y - 1.7 if maska(B.st) == 7 and B.st.mini and B.st.mini[B.n] then o.pc = 1 B.otworz(true) end end,
	gdy = function(o, B)
		silnik()
		if o.otw or SCE then return end
		local st = B.st
		if maska(st) < 7 then
			local wl = nil for i = 1, 3 do if not wl and st["p5k" .. i] and not st["p5w" .. i] then wl = i end end
			if not wl then
				local br = {} for i = 1, 3 do if not st["p5w" .. i] then table.insert(br, E.KR[i].n:lower()) end end
				G.dzwiek("nie") B.baner("THE GATE IS BLIND", "it still needs the " .. table.concat(br, " and the "), kol(PAL.czerj)) return
			end
			st["p5w" .. wl] = true Ka.wersja += 1
			local X = BX + ({ -2.2, 2.2, 0 })[wl] G.dzwiek("g_gong", .9, .8 + wl * .15) G.dzwiek("blokz", .7, 1.2) G.wstrzas(4) G.krag(X, BY - 1.2, 2.4, .5)
			for _ = 1, 20 do G.kostka(X + los(-.6, .6), BY - 1.4, wl == 3 and 6.8 or 4.2, ({ E.KR[wl].c, E.KR[wl].j, PAP })[g:NextInteger(1, 3)], 5) end
			B.napis(E.KR[wl].n .. " SET", kol(E.KR[wl].j))
			if maska(st) < 7 then return end
			F.zaraz = .7 return
		end
		F.scena(o)
	end,
}

-- ---------- kryształy i strażnicy na planszy ----------
local LIS = nil
function F.buduj(n, l, t)
	silnik() LIS = l L_.n_ = n
	for j, w in L_.UKLAD do if type(j) == "number" then for i = 0, #w - 1 do
		-- znak 1 = rubin, 2 = szmaragd, 3 = szafir
		local k = ({ ["1"] = 1, ["2"] = 2, ["3"] = 3 })[w:sub(i + 1, i + 1)]
		if k then local x, y = t.srodek(n, i, j - 1) local b = G.nowy(E.KR[k].typ, x, y, MO) b.rot = 45
			-- niewidoczne znaczniki: drapak (checkpoint) nie stanie w kręgu strażnika
			for m, p in { { 0, 0 }, { 2, 0 }, { -2, 0 }, { 0, 2 }, { 0, -2 } } do table.insert(l, { id = `p5st{k}{m}`, sk = "straz", nie = true, x = x + p[1], y = y + p[2], z = 0, q = (j - 1) * 1000 + i, st = { x, y }, tab = "", wz = 1, rys = false }) end
		end
	end end end
	-- także nie na drodze głazu ani strzał
	for m, p in { { 10, 8.5 }, { 10, 11 }, { 10, 13.5 }, { 10, 16 }, { 10, 18.5 }, { 35, 10 }, { 35, 13 }, { 35, 16 } } do local x, y = K(p[1], p[2]) table.insert(l, { id = `p5st0{m}`, sk = "straz", nie = true, x = x, y = y, z = 0, q = 13 * 1000 + p[1], st = { x, y }, tab = "", wz = 1, rys = false }) end
	local x, y = CX + 9.4, CY + 1.4
	table.insert(l, { id = "p5tab", x = x, y = y, z = 0, q = floor((62 - y) / 4 + .5) * 1000 + floor((x + 78) / 4 + .5), st = { x + .6, y - 1.8 }, tab = "ONE-WAY SIGN", ik = "zadanie", kol = PAL.zloto, wz = 3.2, nie = true, p5tab = true, rys = function() return pam("tab", tablica) end,
		gdy = function() G.dzwiek("kartka", 1) Ka.baner("THE ROAD AHEAD OPENS SOON", "please wait. history is loading", kol(PAL.oslonaj)) end })
end
local function kladzKrysztal(i, w)
	local st, id = Ka.st, "p5kr" .. i
	if st["p5k" .. i] or st["p5w" .. i] or not LIS then return end
	for _, o in LIS do if o.id == id and not o.nie then return end end
	local c, x, y = E.KR[i], G.wolne(w.x, w.y)
	table.insert(LIS, { id = id, x = x, y = y, z = 0, q = floor((62 - y) / 4 + .5) * 1000 + floor((x + 78) / 4 + .5), st = { x, y - .6 }, wez = true, tab = c.n, ik = "zadanie", kol = c.c, wz = 3, rys = function(cz) local f = floor(cz * 5) % 4 return pam("kr" .. i .. f, E.krysztal, i, f) end, gdy = function(o)
		st["p5k" .. i] = true o.nie = true Ka.wersja += 1
		G.dzwiek("wez") G.dzwiek("g_gong", .8, 1.3) G.krag(x, y, 3, .5) G.wstrzas(3) for _ = 1, 24 do G.kostka(x, y, 1, ({ c.c, c.j, PAP })[g:NextInteger(1, 3)], 6) end
		local ile = 0 for k = 1, 3 do if st["p5k" .. k] or st["p5w" .. k] then ile += 1 end end
		Ka.baner(`THE {c.n}!`, ile < 3 and `{ile} of 3. the cat gate wants its eyes back` or "all three. to the cat gate!", kol(c.j))
	end })
	G.krag(x, y, 2.6, .5) G.dzwiek("g_gong", .7, 1.6)
end
function F.upadl(w) silnik() for i, q in E.KR do if q.typ == w.typ then kladzKrysztal(i, w) end end end

-- ---------- pułapki ----------
-- kolce: kratki na przemian, okres OK; najpierw szczyty wyglądają z dziurek (słychać trzask), potem wyskakują całe
local OK, SPO, OST = 2.9, 1.55, .6
local KOLCE = {}
for _, q in { { 18, 22 }, { 19, 22 }, { 20, 22 }, { 18, 23 }, { 19, 23 }, { 20, 23 }, { 18, 24 }, { 19, 24 }, { 20, 24 }, { 5, 8 }, { 6, 8 }, { 7, 26 }, { 8, 26 }, { 7, 27 }, { 8, 27 } } do local x, y = K(q[1], q[2]) table.insert(KOLCE, { x = x, y = y, od = (q[1] + q[2]) % 2 * OK / 2 }) end
F.KOLCE = KOLCE
local function kolce(h) -- h: 0 schowane, 1 wyglądają, 2 w połowie, 3 całe
	local o = R.model(0, 1)
	o:box(0, 0, 0, 3.7, 3.7, .06, PAL.p5murc) o:box(0, 0, .06, 3.3, 3.3, .04, PAL.p5posd)
	for i = -1, 1 do for j = -1, 1 do
		local x, y = i * 1.08, j * 1.08 o:box(x, y, .1, .62, .62, .03, INK)
		local z = ({ 0, .25, .9, 1.7 })[h + 1] if z > 0 then o:box(x, y, .1, .42, .42, z * .55, PAL.stal) if h > 1 then o:box(x, y, .1 + z * .55, .3, .3, z * .3, PAL.stalj) end o:box(x, y, .1 + z * (h > 1 and .85 or .55), .15, .15, z * .2 + .06, PAP) end
	end end
	return R.duszek(o, { prog = .3 })
end
-- strzały: kto nadepnie na płytkę, ten słyszy pstryk i ma pół sekundy, żeby zejść z linii
local PLYTKI = {}
for i, j in { 10, 13, 16 } do local x, y = K(35 + (i % 2 == 0 and .5 or -.5), j) table.insert(PLYTKI, { x = x, y = y, cd = 0, xs = 62 }) end
F.PLYTKI = PLYTKI
local STR = {} -- strzały w locie: { x, y, v, t }
local function plytka(e) local o = R.model(0, 1) o:box(0, 0, 0, 2.6, 2.6, .08, PAL.p5murc) o:box(0, 0, .08, 2.1, 2.1, e and .04 or .2, e and PAL.czer or TER) o:box(0, 0, e and .12 or .28, .9, .9, .05, ZL) for i = -1, 1 do o:box(i * .55, .75, e and .12 or .28, .36, .36, .05, ZL) end return R.duszek(o, { prog = .3 }) end
local function strzala(z) local o = R.model(0, 1.3) o:m(0, 0, 8, 11, 1, 1, PAL.ppien) o:m(z * 6.4, 0, 7.6, 3, 1.8, 1.8, PAL.stalj) o:m(z * 8, 0, 8, 1.4, 1, 1, PAP) for q = -1, 1, 2 do o:m(-z * 5, q * .9, 8.3, 3, 1, .5, PAL.czer) end o:m(-z * 5, 0, 8.8, 3, .5, 1.2, PAL.czer) return R.duszek(o, { prog = .4 }) end
-- głaz: spada z sufitu i toczy się korytarzem raz lewą, raz prawą stroną; tor widać na posadzce
local GLAZ = { t = 0, nr = 0, faza = "czeka", z = 0 }
F.GLAZ = GLAZ
local GX, GY0, GY1, GV = -38, 31, -4, 13.5
local function glaz(f)
	local o = R.model(0, 1) local b = o:at(0, 0, 2.3, 0, 1, f * 45)
	for _, q in { { 4.4, 2.6 }, { 2.6, 4.4 }, { 3.7, 3.7 } } do b:box(0, 0, -q[2] / 2, 3, q[1], q[2], PAL.pskala) b:box(0, 0, -q[2] / 2 * .86, 4, q[1] * .86, q[2] * .86, PAL.pskala) b:box(0, 0, -q[2] / 2 * .6, 4.7, q[1] * .6, q[2] * .6, PAL.pskalaj) end
	for i = 0, 3 do local a = b:at(0, 0, 0, 0, 1, i * 90) a:box(0, 0, 2.1, 1, .9, .2, PAL.pskalac) for k = -1, 1 do a:box(k * .6, .9, 2.02, .4, .5, .2, PAL.pskalac) end end
	for q = -1, 1, 2 do b:box(q * 2.36, 0, -.6, .12, 1.2, 1.2, PAL.pskalac) end
	return R.duszek(o, { prog = .3, hatch = true })
end
F.glaz, F.kolce, F.plytka = glaz, kolce, plytka
local zeg, pol3 = 0, 0
local function rani(k, ile, dx, dy, od) if k.hp > 0 and k.niet <= 0 and k.zz < .9 and not k.scena and k.anim ~= "zryw" then G.boli(ile * MO, dx or 0, dy or 0, od or 0, nil) return true end end
local LOT = {} -- kogo podrzuciła pułapka: { w, t }
local function podrzuc(x, y, ro)
	if G.gosc and G.gosc() then return end
	for _, w in G.wrogowie do if w.hp > 0 and not w.pod and not w.ukr and (w.z or 0) < .1 and w.bt and not w.bt.boss and not w.bt.stoi and not E.T[w.typ] and (w.x - x) ^ 2 + (w.y - y) ^ 2 < ro * ro then
		local a, b = w.x - x, w.y - y local d = max(.3, sqrt(a * a + b * b)) w.kx, w.ky = (w.kx or 0) + a / d * 7, (w.ky or 0) + b / d * 7 table.insert(LOT, { w = w, t = 0 })
	end end
end
local function lotW(dt) for i = #LOT, 1, -1 do local q = LOT[i] q.t += dt local e = q.t / .5 if e >= 1 or q.w.hp <= 0 then q.w.z = 0 table.remove(LOT, i) else q.w.z = sin(e * pi) * 1.8 end end end
local function pulapki(dt)
	local k = ja() zeg += dt
	for _, q in KOLCE do
		local f = (zeg + q.od) % OK local d2 = (k.x - q.x) ^ 2 + (k.y - q.y) ^ 2 q.h = f < SPO and 0 or f < SPO + OST and 1 or f < SPO + OST + .06 and 2 or f < OK - .08 and 3 or 1
		if q.h ~= q.ph then
			if d2 < 150 then if q.h == 1 and q.ph == 0 then G.dzwiek("g_p5trzask", .25, 1.3) elseif q.h >= 2 and (q.ph or 0) < 2 then G.dzwiek("g_p5kolce", .4, los(.95, 1.1)) end end
			if q.h >= 2 and (q.ph or 0) < 2 then podrzuc(q.x, q.y, 2.2) end q.ph = q.h
		end
		if q.h >= 2 and d2 < 9 and abs(k.x - q.x) < 1.95 and abs(k.y - q.y) < 1.95 and (q.cd or 0) <= zeg and rani(k, 14, 0, 0, 0) then q.cd = zeg + .9 end
	end
	for _, q in PLYTKI do
		q.cd = max(0, q.cd - dt)
		if q.t then
			q.t += dt
			if q.t > .55 and not q.s1 then q.s1 = true G.dzwiek("g_p5strzaly", .8, 1) for i = -1, 1 do table.insert(STR, { x = q.xs - 5.6, y = q.y + i * 1.5, v = 23, t = 0 }) end end
			if q.t > .95 and not q.s2 then q.s2 = true G.dzwiek("g_p5strzaly", .7, 1.1) for i = -1, 1, 2 do table.insert(STR, { x = q.xs + 5.6, y = q.y + i * .75, v = -23, t = 0 }) end end
			if q.t > 1.4 then q.t, q.s1, q.s2 = nil, nil, nil q.cd = 1.6 end
		elseif q.cd <= 0 and k.hp > 0 and k.zz < .3 and not k.scena and abs(k.x - q.x) < 1.3 and abs(k.y - q.y) < 1.3 then q.t = 0 G.dzwiek("g_p5trzask", .9, .8) end
	end
	for i = #STR, 1, -1 do local s = STR[i] s.t += dt s.x += s.v * dt if (k.x - s.x) ^ 2 + (k.y - s.y) ^ 2 < .8 and rani(k, 12, s.v > 0 and 1 or -1, 0, 8) or s.t > 11.6 / 23 then table.remove(STR, i) for _ = 1, 3 do G.kostka(s.x, s.y, 1.1, PAL.ppien, 3) end end end
	-- głaz rusza, gdy ktoś jest w korytarzu
	local q = GLAZ q.t += dt
	local w = abs(k.x - GX) < 7 and k.y > GY1 - 4 and k.y < GY0 + 5 and k.hp > 0
	if q.faza == "czeka" then if w and q.t > 3 then q.faza, q.t = "grozi", 0 q.nr += 1 q.x = GX + (q.nr % 2 == 0 and -3 or 3) G.dzwiek("g_p5grzmot", .8, 1) end
	elseif q.faza == "grozi" then if w and g:NextNumber() < dt * 14 then G.kostka(q.x + los(-2, 2), GY0 + los(-2, 2), 9, PAL.p5mur, 1) end if q.t > 1.1 then q.faza, q.t, q.y = "spada", 0, GY0 end
	elseif q.faza == "spada" then q.z = 12 * (1 - (q.t / .4) ^ 2) if q.t > .4 then q.z = 0 q.faza, q.t = "toczy", 0 if w then G.wstrzas(7) G.dzwiek("wielkie", .8, .9) end podrzuc(q.x, q.y, 3.4) for _ = 1, 16 do G.kostka(q.x + los(-2, 2), q.y + los(-2, 2), .3, PAL.p5murj, 6) end end
	elseif q.faza == "toczy" then
		q.y -= GV * min(1, .4 + q.t) * dt podrzuc(q.x, q.y, 2.8)
		if w then G.wstrzas(1.4) if q.dz == nil or q.t - q.dz > .5 then q.dz = q.t G.dzwiek("g_turla", .8, .8) end end
		if g:NextNumber() < dt * 20 then G.kostka(q.x + los(-2, 2), q.y + 1, .2, PAL.p5mur, 4) end
		if abs(k.x - q.x) < 2.7 and abs(k.y - q.y) < 2.4 then rani(k, 24, k.x < q.x and -.8 or .8, -.4, 16) end
		if q.y < GY1 then q.faza, q.t, q.dz = "czeka", 0, nil if (k.x - q.x) ^ 2 + (k.y - q.y) ^ 2 < 900 then G.wstrzas(6) G.dzwiek("rozpad", 1, .7) end for _ = 1, 34 do G.kostka(q.x + los(-2, 2), q.y + los(-2, 2), los(.3, 4), ({ PAL.pskala, PAL.pskalaj, PAL.pskalac })[g:NextInteger(1, 3)], 8) end end
	end
end
function F.krok(dt)
	if not G then return end
	silnik()
	pulapki(dt) lotW(dt)
	pol3 -= dt
	if pol3 <= 0 then
		pol3 = .3
		-- strażnik padł, także daleko od tego gracza: kryształ czeka tam, gdzie leżał
		for _, w in G.wrogowie do if E.T[w.typ] and w.hp <= 0 and not w.kona and (w.zgon == nil or G.czas() - w.zgon > 1) then F.upadl(w) end end
		if LIS then for _, o in LIS do if o.p5tab then o.nie = not (Ka.st.mini and Ka.st.mini[L_.n_]) or nil end end end
	end
	if F.zaraz then F.zaraz -= dt if F.zaraz <= 0 then F.zaraz = nil if F.o and not F.o.otw then F.scena(F.o) end end end
	-- drugi gracz otworzył bramę: tu też się rozsuwa
	local o = F.o
	if o and o.otw and not SCE and (o.pc or 0) < 1 then
		if o.pc == 0 then pokazArene() G.dzwiek("g_p5brama", 1, 1) G.wstrzas(9) end
		o.pc = min(1, (o.pc or 0) + dt / 1.5)
	end
end
function F.czysc() table.clear(STR) table.clear(LOT) for _, q in PLYTKI do q.t, q.s1, q.s2, q.cd = nil, nil, nil, 0 end GLAZ.faza, GLAZ.t = "czeka", 0 F.zaraz = nil end
local cCZ = kol(PAL.czer)
function F.podloga(ekran, O_)
	local k = ja()
	for _, q in PLYTKI do if q.t and q.t < .95 then
		local x, y = q.xs - 5.8, q.y
		if q.t < .55 then for i = -1, 1 do local X, Y = ekran(x, y + i * 1.5) O_.tor(X, Y, 90, 0, 11.6, .35, q.t / .55, cCZ) end end
		if q.t > .4 then for i = -1, 1, 2 do local X, Y = ekran(x + 11.6, y + i * .75) O_.tor(X, Y, -90, 0, 11.6, .35, (q.t - .4) / .55, cCZ) end end
	end end
	local q = GLAZ
	if q.faza == "grozi" or q.faza == "spada" then local X, Y = ekran(q.x, GY0 + 1) O_.tor(X, Y, 0, 0, GY0 - GY1 + 3, 2.5, q.faza == "spada" and .99 or q.t / 1.5, cCZ)
	elseif q.faza == "toczy" and (k.x - q.x) ^ 2 + (k.y - q.y) ^ 2 < 1600 then local X, Y = ekran(q.x, q.y) O_.tor(X, Y, 0, 2, max(2.2, q.y - GY1 + 2), 2.5, 0, cCZ) end
end

local function ogniwo(f) local o = R.model(45, 1.5) if f == 0 then o:m(0, 0, 0, 2.6, 1, 1.4, PAL.stalj) o:m(0, -.6, .4, 1.2, .3, .6, INK) else o:m(0, 0, 0, 1.2, 1.4, 1.6, PAL.stal) end return R.duszek(o, { prog = .5, cien = false }) end
-- ---------- rysowanie ----------
function F.duszki(dodaj, duszek, czas)
	silnik()
	local k = ja() local cx, cy = k.x, k.y
	if SCE then cx, cy = CX, CY end
	for _, q in KOLCE do if (q.x - cx) ^ 2 + (q.y - cy) ^ 2 < 1100 and Ka.widziane(q.x, q.y) then dodaj(pam("kol" .. (q.h or 0), kolce, q.h or 0), q, 0) end end
	for _, q in PLYTKI do if (q.x - cx) ^ 2 + (q.y - cy) ^ 2 < 1100 and Ka.widziane(q.x, q.y) then local e = q.t ~= nil dodaj(pam(`ply{e}`, plytka, e), q, 0) end end
	for _, s in STR do local z = s.v > 0 and 1 or -1 dodaj(pam("str" .. z, strzala, z), s, 0) end
	local q = GLAZ if (q.faza == "spada" or q.faza == "toczy") and Ka.widziane(q.x, min(30, q.y)) then local f = floor((GY0 - q.y) / 2.3 / (pi / 4)) % 8 dodaj(pam("gl" .. f, glaz, f), { x = q.x, y = q.y }, q.z or 0) end
	-- Brama Czasu i czekający sfinks: widać je, gdy odkryta jest sala
	if not Ka.widziane(SX, SY) then return end
	local t = SCE and SCE.t
	local st = 1 if t and t < CZ.arena + .5 then st = 0 end
	local f = floor(czas * (t and t > CZ.wraca and 16 or 7)) % 8
	dodaj(pam(`zeg{st}{f}`, zegar, st, f), { x = CX, y = CY }, .8)
	for _, w in G.wrogowie do if w.typ == "p5sfinks" and w.hp > 0 and (w.czeka or w.zap) then
		local oc = 0 if t and t > CZ.sfinks + .3 then oc = t > CZ.sfinks + 1 and 2 or 1 elseif Ka.st.p5scena and not t then oc = 2 end
		dodaj(pam("sf" .. oc, D.sfinks, 45, "lezy", oc), { x = w.x, y = w.y }, 0)
	end end
	if t and t > CZ.arena - .9 then
		local Pu = require(script.Parent.Pustynia)
		local e, an, rot, fa = 1, "ciagnie", nil, floor(t * 6) % 4
		local pan, prot, pf = "zapiera", nil, floor(t * 9) % 4
		local wej = G.kat(TX - PX, TY - PY)
		if t < CZ.stoja then e = ryba((t - CZ.arena) / (CZ.stoja - CZ.arena)) end rot = wej prot = 90 -- pies patrzy tam, dokąd wolałby pójść: w przeciwną stronę
		if t >= CZ.stoja then
			if t < CZ.t1 then an, rot = "patrzy", 0 pan, prot = "siedzi", 45
			elseif t < CZ.czar then local mowi = t < CZ.t1 + 2.3 or t > CZ.t2 and t < CZ.t2 + 2.2 an, rot = mowi and "mowi" or "stoi", 20 fa = floor(t * 5) % 4 pan, prot = t < CZ.t2 and "siedzi" or "warczy", t < CZ.t2 and 45 or 20
			elseif t < CZ.wraca then an, rot = "czaruje", G.kat(SX - TX, SY - TY) fa = floor(t * 10) % 4 pan, prot = "siedzi", 90
			else an, rot, fa = "smieje", 20, floor(t * 9) % 4 pan, prot = "wyje", 45 end
		end
		local x, y = sciezka(e) local lx, ly = PX - TX, PY - TY local l = sqrt(lx * lx + ly * ly) local px, py = x + lx / l * 4.1, y + ly / l * 4.1
		if t >= CZ.wraca + .9 then -- do bramy: on pierwszy, pies na końcu łańcucha
			local h = min(1, (t - CZ.wraca - .9) / (CZ.znika - CZ.wraca - .9)) an, rot, pan = "ciagnie", 225, "zapiera" prot = 90 fa = floor(t * 7) % 4
			x, y = TX + (CX - TX) * min(1, h * 1.5), TY + (CY - TY) * min(1, h * 1.5) px, py = px + (CX - px) * max(0, h * 1.25 - .25), py + (CY - py) * max(0, h * 1.25 - .25)
			if h * 1.5 >= 1 then an = nil end if h >= 1 then pan = nil end
		end
		if an then dodaj(pam(`gr{an}{floor(rot)}{fa}`, Pu.grimalkin, rot, an, fa), { x = x, y = y }, t > CZ.wraca + 1.3 and .9 or 0) end
		if pan then dodaj(pam(`pi{pan}{floor(prot)}{pf}`, Pu.pies, prot, pan, pf), { x = px, y = py }, t > CZ.znika - .4 and .9 or 0) end
		if an and pan then -- łańcuch zwisa między nimi
			for i = 0, 7 do local e = (i + .5) / 8 dodaj(pam("ogn" .. i % 2, ogniwo, i % 2), { x = x + (px - x) * (.12 + e * .74), y = y + (py - y) * (.12 + e * .74) }, 2.3 - e * 1.1 - sin(e * pi) * (pan == "zapiera" and .25 or 1) + (t > CZ.wraca + 1.3 and .5 or 0)) end
		end
		local tx = t > CZ.t1 and t < CZ.t1 + 2.6 and 1 or t > CZ.t2 and t < CZ.t2 + 2.5 and 2 or nil
		if tx then dodaj(pam("dym" .. tx, dymek, F.TEKST[tx], true), { x = x, y = y }, 5.1) end
	end
end
return F
