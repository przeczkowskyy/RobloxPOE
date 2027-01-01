--!native
--!optimize 2
-- Kotek rysowany na żywo w każdej klatce: sprężyny, rozpęd, bieg, trzy różne cięcia, przewrót, zryw, rzut i upadek.
-- Klocki są te same co w bazowym koncepcie, zmienia się tylko to, jak się poruszają.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local MO = require(script.Parent.Rzeczy).model
local K = {}
local sin, cos, abs, pi, min, max, clamp = math.sin, math.cos, math.abs, math.pi, math.min, math.max, math.clamp
local OR, DO, CR = PAL.rudy, PAL.rudyc, PAL.krem
local NB, BR, TE, RE, YE, INK, PAP, RO = PAL.portki, PAL.skora, PAL.kamizelka, PAL.peleryna, PAL.zloto, PAL.tusz, PAL.papier, PAL.roz
K.k = 1.0 -- wielkość kotka
local FUT = { a = OR, p = DO, b = CR } -- futerko gracza: całość, pręgi, pyszczek

-- czasy: początek zamachu, koniec zamachu, całość, chwila trafienia
K.CIOSY = {
	{ a0 = -112, a1 = 104, z = .055, s = .165, t = .29, traf = .1 },
	{ a0 = 112, a1 = -104, z = .05, s = .16, t = .29, traf = .1 },
	{ a0 = -60, a1 = 330, z = .08, s = .27, t = .44, traf = .15 },
	-- ruchy broni, które nie machają na boki (d.cios w Rzeczy): moc = razy obrażenia, pch = rozpęd kotka, dz = dźwięk zamachu
	-- młot: zamach znad głowy i walnięcie w ziemię; od = jak daleko przed kotkiem spada, rdzen = w tym promieniu cały cios, wali = dokąd sięga wstrząs (Ground Slam Damage)
	{ a0 = 0, a1 = 0, z = .16, s = .23, t = .37, traf = .22, moc = 1.15, od = 1.8, rdzen = 1.6, wali = 3.5, pch = 6, dz = { "ciecie3", .9, .75 } },
	-- włócznia: cofnięcie i pchnięcie; luk = ile stopni w bok od kierunku ciosu jeszcze trafia
	{ a0 = 0, a1 = 0, z = .09, s = .15, t = .34, traf = .12, moc = 1.3, luk = 26, pch = 8, dz = { "ciecie1", 1, 1.2 } },
}
function K.nowy() return { s = {}, faza = 0, bieg = 0, czas = 0 } end
local function sp(st, n, cel, w, tl, dt)
	-- sprężyna: w = szybkość, tl = tłumienie (1 = bez przelotu)
	local q = st.s[n]
	if not q then q = { cel, 0 } st.s[n] = q return cel end
	local n = math.max(2, math.ceil(dt * w * 2)) -- przy małej liczbie klatek na sekundę kroki muszą być drobniejsze, inaczej sprężyna się rozbujuje i kotek wylatuje z obrazka
	local h = dt / n
	for _ = 1, n do
		q[2] += ((cel - q[1]) * w * w - 2 * tl * w * q[2]) * h
		q[1] += q[2] * h
	end
	return q[1]
end
function K.pchnij(st, n, v) local q = st.s[n] if q then q[2] += v end end
local function we(a, b, x) x = clamp(x, 0, 1) return a + (b - a) * x end
local function gladko(x) x = clamp(x, 0, 1) return x * x * (3 - 2 * x) end
local function wyj(x) x = clamp(x, 0, 1) return 1 - (1 - x) ^ 3 end

-- blok = tarcza w górze, dlugi = miecz oburącz
-- we: v (0..1 prędkość), skret (st./s), przysp (przód/tył), glowa (st.), cios, tc, zryw, pada, mruga
-- rol = 0..1 przewrót do przodu
-- czyta = { d = wygląd księgi, g = 0..1 księga nad głową, o = rozchylenie, k = lot kartki }: stoi z księgą w łapach
-- siedzi = nogi wyciągnięte do przodu; miesza = kąt, na którym jest teraz łyżka w misce; gra = kąt w takcie, gdy kot gra na gitarze; spi = głowa opada
-- trz = "dwie": kusza albo armatka przed sobą w obu łapach, "fokus": coś w lewej łapie do kostura
-- luk = naciąg cięciwy 0..1 (gora = celuje w niebo), czar = czas od początku czaru (czarG = obie łapy w górę), wir = kąt ostrza w młynku, skok = 0..1 lot, potem lądowanie, maLuk = trzyma łuk
function K.krok(st, dt, i)
	st.czas += dt
	local t = st.czas
	st.bieg += (i.v - st.bieg) * (1 - math.exp(-14 * dt))
	local b = st.bieg
	st.faza += dt * 2 * pi * (1.1 + 1.45 * b) * (b > .04 and 1 or 0)
	if b < .04 then st.faza = 0 end
	local f = st.faza
	local s, c = sin(f), cos(f)
	local p = st.p or {}
	st.p = p
	-- cele dla sprężyn: spokój ↔ bieg
	local yaw, pit, wri = -14, 34 + 3 * sin(t * 2.6), 118
	if b > .15 then yaw, pit, wri = -26 + 6 * s, we(20, -44, b) + 13 * c, we(118, 232, b) end
	local poch, skr, sq, z, lpit, lyaw = 14 * b + clamp(i.przysp * .9, -12, 12), 11 * s * b, 1 + .018 * sin(t * 2.6) * (1 - b) + .05 * cos(2 * f) * b, .17 * abs(s) * b, 6 + 4 * sin(t * 2.6 + 1) * (1 - b) - 62 * s * b, 0
	p.spin = 0
	local pch = 0 -- włócznia: o ile wysunięta wzdłuż drzewca
	p.noga = 50 * b * s
	p.nogaR = nil
	local szyb, tlu = 17, .72
	if i.dlugi then pit, wri = 74 + 3 * sin(t * 2.6) + 6 * c * b, 24 - 8 * b end -- ciężki miecz leży na ramieniu
	if i.trz == "dwie" then pit, yaw, lpit, lyaw = 62 + 2 * sin(t * 2.6) + 4 * c * b, -30, 62 + 2 * sin(t * 2.6) + 4 * c * b, 30 poch = 9 * b + 2
	elseif i.trz == "fokus" then lpit, lyaw = 46 + 4 * sin(t * 2.6) + 5 * c * b, 6 end
	if i.blok then lpit, lyaw, pit, wri, yaw, poch, sq = 66, 24, 12, 96, -34, 9, .94 szyb = 34 end
	if i.cios == 4 then
		-- młot w obu łapach: w górę za głowę, a potem z całym ciałem w ziemię
		local C, x = K.CIOSY[4], i.tc
		p.ostrze = 0 tlu = .9
		if x < C.z then szyb = 26 pit, wri, yaw, lpit, lyaw, sq, poch, p.nogaR = 168, 140, -14, 160, 18, 1.12, -12, -10
		else szyb = 60 pit, wri, yaw, lpit, lyaw, poch, p.nogaR = 62, 132, -14, 66, 30, 30, 34 sq = x < C.t * .75 and .8 or .92 end
	elseif i.cios == 5 then
		-- włócznia: skręt i cofnięcie, potem proste pchnięcie z wykrokiem
		local C, x = K.CIOSY[5], i.tc
		p.ostrze, szyb, tlu = 0, 60, .9
		if x < C.z then pit, wri, skr, poch, p.nogaR, lpit, lyaw, pch, sq = 60, 156, -30, -4, -16, 60, 30, -.7, .95
		else pit, wri, skr, poch, p.nogaR, lpit, lyaw, sq = 86, 166, 24, 14, 40, 82, 20, 1.04 pch = x < C.s + .06 and .8 or .1 end
		yaw = -12 - skr
	elseif i.cios then
		local C, x = K.CIOSY[i.cios], i.tc
		szyb = 60 tlu = .9
		local a
		if x < C.z then a = we(C.a0 * .55, C.a0 * 1.08, wyj(x / C.z))
		elseif x < C.s then a = we(C.a0 * 1.08, C.a1, gladko((x - C.z) / (C.s - C.z)) ^ .8)
		else a = C.a1 + (i.cios == 3 and 0 or (C.a1 > 0 and 7 or -7) * sin(min(1, (x - C.s) / .1) * pi)) end
		p.ostrze = a
		local e = clamp((x - C.z) / (C.s - C.z), 0, 1)
		if i.cios == 3 then
			p.spin = a - 80 yaw = 80 z = .55 * sin(clamp(x / .32, 0, 1) * pi) sq = x < C.z and .84 or 1.1 poch = 8 lpit, lyaw = 80, -80 p.nogaR = 30
			if x > .32 then sq = .82 end
		else
			yaw = a skr = we(-1, 1, e) * (C.a1 > 0 and 36 or -36) * .8
			yaw -= skr
			poch = x < C.z and -7 or 19 sq = x < C.z and .93 or 1.05 lpit, lyaw = -50, 0 p.nogaR = x < C.z and -14 or 40
		end
		pit, wri = 86, 176
		if i.dlugi then lpit, lyaw = 82, clamp(yaw * .6 + 24, -60, 100) end
		st.s.yaw = { yaw, 0 }
	elseif i.rol then
		-- przewrót: skulenie, pełny obrót nisko nad ziemią, wyjście na nogi
		szyb = 70
		local e = i.rol
		if e < .8 then poch, sq, z, yaw, pit, wri, lpit, lyaw, skr = 46, .94, 0, 24, 96, 60, 96, -20, 0
		else poch, sq, pit, wri, lpit, yaw = 26, .84, 40, 118, 30, -14 end
	elseif i.zryw then
		poch, sq, z, yaw, pit, wri, lpit, p.nogaR = 44, .86, .12, -20, -62, 214, -70, 62
		szyb = 40
	elseif i.wir then
		p.ostrze, p.spin = i.wir, i.wir - 80
		yaw, pit, wri, lpit, lyaw, poch, sq, z, p.nogaR = 80, 86, 176, 80, -80, 6, 1.06, .1, 26
		szyb = 60 st.s.yaw = { 80, 0 }
	elseif i.skok then
		szyb = 45
		if i.skok < 1 then yaw, pit, wri, lpit, lyaw, sq, poch, p.nogaR = 0, 172 - 40 * i.skok, 150, 130, 10, 1.14, -16 + 34 * i.skok, 44
		else yaw, pit, wri, lpit, sq, poch, p.nogaR = 0, 46, 158, 40, .74, 36, 34 end
	elseif i.luk then
		szyb = 50
		lpit, lyaw, skr, poch, p.nogaR = i.gora and 138 or 84, 34, -34, i.gora and -10 or 2 + 4 * i.luk, 20
		pit, yaw, wri = i.gora and 104 or 74, 52 + 62 * i.luk, 90 -- prawa łapa ciągnie cięciwę do siebie
		if i.trz == "dwie" then pit, yaw, lpit, lyaw, skr, poch = i.gora and 118 or 80, -30, i.gora and 118 or 80, 30, 0, i.luk == 0 and -13 or 5 end
	elseif i.czar then
		szyb = 52
		if i.czarG then pit, wri, lpit, lyaw, yaw, poch, z, sq = 164, 176, 164, 10, -6, i.czar < .12 and 8 or -12, i.czar < .12 and 0 or .22, i.czar < .12 and .88 or 1.12
		elseif i.czar < .09 then pit, wri, yaw, skr, poch = 150, 130, -20, -26, -8
		else pit, wri, yaw, skr, poch, p.nogaR = 80, 172, 6, 22, 15, 26 end
	end
	if i.czyta then
		-- księga nad głową: obie łapy w górze; potem trzyma ją przed sobą i czyta
		local q = i.czyta
		szyb = 30
		if q.g > .5 then lpit, lyaw, pit, yaw, poch, sq = 158, 12, 158, -12, -7, 1.06 + .02 * sin(t * 5) else lpit, lyaw, pit, yaw, poch = 60 + 2 * sin(t * 2.6), 24, 60 - 2 * sin(t * 2.6), -24, 4 end
	end
	if i.miesza then szyb = 30 pit, yaw, wri, lpit, lyaw = 113 + 4 * sin(i.miesza), -14 + 13 * cos(i.miesza), 213 + 4 * sin(i.miesza), 24, 14
	elseif i.siedzi and not i.gest then pit, yaw, lpit, lyaw = 30 + 2 * sin(t * 2.6), 10, 30 + 2 * sin(t * 2.6), -10 end
	if i.gra then szyb = 30 pit, yaw, lpit, lyaw = 66 + 12 * sin(i.gra * 3), -34 + 5 * cos(i.gra * 3), 80 + 3 * sin(i.gra), -20 + 9 * sin(i.gra) end -- gitara: prawa łapa trąca struny, lewa wędruje po gryfie
	if i.gest then szyb = 26 pit, yaw = 128 + 6 * sin(t * 9), -14 + 20 * sin(t * 9) end -- macha łapą
	if i.siedzi then poch = i.spi and 7 or 3 end
	p.siad = i.siedzi
	p.czyta = i.czyta
	p.nac = i.luk or 0
	-- kąt obrotu i skulenie (0 = stoi, 1 = kulka)
	p.rol = i.rol and 360 * (.35 * i.rol + .65 * gladko(i.rol / .92)) or nil
	p.kul = i.rol and min(gladko(i.rol / .2), gladko((1 - i.rol) / .26)) or 0
	p.mier = sp(st, "mier", i.luk and 1 or 0, 26, .85, dt)
	p.lad = clamp(sp(st, "lad", i.luk == 0 and 0 or 1, i.luk == 0 and 90 or 13, 1, dt), 0, 1) -- kusza i armatka: 1 = załadowana, po strzale ładuje się od nowa
	p.odr = sp(st, "odr", 0, 20, .7, dt) -- odrzut armatki
	p.cela = sp(st, "cela", i.gora and i.luk and 58 or 0, 24, .8, dt)
	p.pch = sp(st, "pch", pch, 50, .9, dt)
	p.yaw = (i.cios and i.cios < 4 or i.wir) and yaw or sp(st, "yaw", yaw, szyb, tlu, dt)
	p.pit, p.wri = sp(st, "pit", pit, szyb, tlu, dt), sp(st, "wri", wri, szyb * .9, tlu, dt)
	p.lpit, p.lyaw = sp(st, "lpit", lpit, max(szyb, 26), .8, dt), sp(st, "lyaw", lyaw, szyb, .8, dt)
	p.poch, p.skr = sp(st, "poch", poch, 16, .55, dt), sp(st, "skr", skr, (i.cios or i.luk or i.czar) and 60 or 30, .8, dt)
	p.bok = sp(st, "bok", clamp(-i.skret * .032, -17, 17), 13, .5, dt)
	p.sq = clamp(sp(st, "sq", sq, 24, .38, dt), .62, 1.38)
	p.z = max(0, sp(st, "z", z, 40, .9, dt)) - (i.siedzi and .32 or 0)
	p.gl = sp(st, "gl", i.glowa, 12, .8, dt)
	p.glp = sp(st, "glp", (i.spi and 9 + 3 * sin(t * 1.3) or i.miesza and 5 or i.czyta and (i.czyta.g > .5 and -13 or 17) or 0) - p.poch * .75 + 3 * sin(2 * f + .8) * b, 15, .5, dt)
	p.glb = sp(st, "glb", p.bok * -.5 + 3.5 * s * b, 11, .45, dt)
	-- peleryna i ogon ciągną się za ruchem
	p.pel = sp(st, "pel", 9 + 58 * b + (i.zryw and 38 or 0) + (i.cios and 26 or 0) + i.przysp * 1.4, 10, .42, dt)
	p.pelb = sp(st, "pelb", clamp(i.skret * .06, -34, 34) + (i.cios and p.skr * -.7 or 0), 8, .4, dt)
	p.ucho = sp(st, "ucho", -p.poch * .5 - 16 * b + (i.zryw and -30 or 0) + 9 * cos(2 * f) * b + (sin(t * .9) > .985 and 22 or 0), 18, .3, dt)
	p.tar = clamp(sp(st, "tar", i.blok and 1 or 0, 30, .62, dt), -.25, 1.3)
	p.mruga, p.f, p.b, p.t, p.pada = i.mruga, f, b, t, i.pada
	return p
end

local function glowa(h, p, f)
	local OR, DO, CR = f.a, f.p, f.b
	h:m(0, 0, 0, 14, 12, 11.6, OR) h:m(0, -6.1, 0, 8, .5, 4.4, CR) h:m(0, -6.1, 4.4, 4, .5, 1, CR)
	for q = -1, 1, 2 do
		local u = h:at(q * .46, 0, 1.15, 0, 1, p.ucho, q * 4)
		u:m(0, 0, 0, 4.4, 3, 2.1, OR) u:m(q * .2, 0, 2, 3, 3, 1.6, OR) u:m(q * .4, 0, 3.6, 1.6, 3, 1.2, OR) u:m(q * .1, -1.6, .2, 2.2, .4, 2.4, RO)
		if p.mruga or p.pada then h:m(q * 3.9, -6.2, 5.4, 2.9, .5, 1.1, INK)
		else h:m(q * 3.9, -6.2, 4, 2.7, .5, 4.3, INK) h:m(q * 3.9 - .6, -6.4, 6.5, 1.2, .4, 1.3, PAP) end
		h:m(q * 5.9, -6.2, 2.4, 2, .4, 1.3, RO)
		for i = 0, 2 do h:m(q * 7.1, -1, 3 + i * 3, .4, 5, 1.1, DO) end
		h:m(q * 1.1, -6.5, 1.5, 1.4, .3, .8, BR)
	end
	h:m(0, -6.5, 3, 1.6, .5, 1.1, RO)
	for a = -3, 3, 3 do h:m(a, -3.6, 11.4, 1.3, 5, .4, DO) h:m(a, -6.1, 9.2, 1.3, .4, 2.3, DO) end
end
function K.portret(k, wy)
	local o = R.model(30, k)
	glowa(o, { ucho = 0 }, wy and wy.fut or FUT)
	if wy and wy.glowa then wy.glowa(o) end
	return R.duszek(o, { prog = .42 * k, cien = false })
end
local PUSTY = {}
local STROJ = { t = TE, n = NB, b = BR, pel = RE } -- zwykłe ubranie: kamizelka, portki, buty, peleryna z kołnierzem
-- wy = co ma na sobie; inne koty mają też fut (futerko), stroj, glowa i tulow (funkcje dokładające klocki: czapka, fartuch)
-- bezC = bez cienia pod łapami
-- unikaty (UniModele.luau) mogą mieć własne klocki zamiast zwykłych: nos (hełm, tułów, nogawka, but, łapa), bark (naramiennik) i pas (góra spodni)
function K.rysuj(st, rot, wy, k, bezC)
	local p = st.p
	k = k or K.k
	wy = wy or PUSTY
	local zb, sd, bu, re = wy.zbroja, wy.spodnie, wy.buty, wy.rece
	local fu, sr = wy.fut or FUT, wy.stroj or STROJ
	local cz, cl = zb and zb.a or sr.t, re and re.a or fu.a -- rękaw i łapa
	local o = R.model(rot + p.spin, k)
	if p.pada then
		local e = clamp(p.pada / .38, 0, 1)
		o = o:at(0, 0, .5 * sin(e * pi) + .25 * e + (p.pada > .38 and p.pada < .56 and .22 * sin((p.pada - .38) / .18 * pi) or 0), p.pada < .38 and 180 * e or 180, 1, -88 * e)
	end
	if p.rol then
		-- cała postać kręci się wokół środka kulki, który zniża się ku ziemi
		o = o:at(0, 0, we(1.05, .8, p.kul), 0, 1, p.rol):at(0, .3 * p.kul, -1.05)
	end
	-- nogi na zawiasach w biodrach
	for q = -1, 1, 2 do
		local kat = we(p.siad and 83 + 4 * q or p.nogaR and p.nogaR * q or p.noga * q, 104 + 8 * q, p.kul)
		local l = o:at(q * .24, 0, .48 + p.z + (abs(kat) > 20 and .03 or 0), 0, 1, -kat)
		l:m(0, .2, -3.6, 3, 3.3, 3.9, sd and sd.a or sr.n)
		if sd then if sd.nos then sd.nos(l, q, p) else l:m(0, .1, -1.6, 3.4, 3.7, 1, sd.b) end end
		if bu and bu.nos then bu.nos(l, q, p)
		else
			l:m(0, -.3, -4.8, 3.4, 4.7, 1.7, bu and bu.a or sr.b)
			if bu then l:m(0, .1, -3.2, 3.6, 3.9, 1, bu.b) end
		end
	end
	local b = o:at(0, 0, .44 + p.z, p.skr, 1, p.poch, p.bok)
	b:m(0, 0, 0, 8, 5.4, 7, cz) b:m(0, -.2, .2, 8.4, 5.8, 1.2, BR) b:m(0, -3, .2, 1.6, .6, 1.3, YE) b:m(0, -2.8, 2.4, 3.4, .4, 3.2, zb and zb.b or fu.b)
	if sd and sd.pas then sd.pas(b, p) end
	if zb and zb.nos then zb.nos(b, p) end
	if wy.tulow then wy.tulow(b, p) end
	if wy.amulet then b:m(0, -3.3, 4, 1.9, .7, 1.9, wy.amulet.b) end
	-- peleryna: łańcuch pięciu pasów, który faluje w biegu
	local c = b:at(0, .34, .72, 0, 1, p.pel * .42 + 6, p.pelb * .3)
	for i = 0, sr.pel and not p.siad and 4 or -1 do
		c:m(0, 0, -2.3, 8.6 + i * .9, 1.1, 2.5, i < 4 and sr.pel or YE)
		local fala = sin(p.t * (5 + 9 * p.b) - i * 1.05) * (3 + 13 * p.b)
		c = c:at(0, 0, -.215, 0, 1, p.pel * .13 + fala, p.pelb * .24)
	end
	-- ogon
	local t = b:at(-.12, .26, .16, 0, 1, 62 + p.pel * .25, 24 + p.pelb * .4)
	for i = 0, 4 do
		t:m(0, 0, -2, 1.9, 1.9, 2.2, i % 2 == 1 and fu.a or fu.p)
		t = t:at(0, 0, -.19, 0, 1, 15, sin(p.t * (2.4 + 6 * p.b) - i * .7) * (13 + 8 * p.b))
	end
	b:m(0, -.1, 6.4, 9.4, 6.8, 1.6, sr.szal or sr.pel or cz)
	-- lewa łapa
	local l = b:at(-.52, -.02, .62, p.lyaw, 1, -p.lpit, 7)
	l:m(0, 0, -3.2, 2.8, 3, 3.6, cz) if re and re.nos then re.nos(l, -1, p) else l:m(0, 0, -5.9, 2.4, 2.6, 2.8, cl) end
	if zb then if zb.bark then zb.bark(l, -1) else l:m(-.2, 0, -1.2, 3.8, 3.8, 1.9, zb.b) end end
	local lw, pr = wy.lewa, wy.prawa
	if p.czyta then
		-- na czas czytania broń znika, a księga zjeżdża znad głowy prosto w łapy
		local q = p.czyta
		lw, pr = nil, nil
		if q.d and q.g > .35 then MO.tom(b:at(0, -.2 - .5 * (1 - q.g), 1.1 + 2.1 * q.g + .05 * sin(p.t * 5), 8 * sin(p.t * 3), q.s or 1, 74), q.d)
		elseif q.d then MO.otwarta(b:at(0, -.98, .5 + 1.3 * q.g + .02 * sin(p.t * 2.6), 0, q.s or 1, -4), q.d, q.o, q.k) end
	end
	if pr and pr.trz then
		-- kusza i armatka: przed kotkiem, w obu łapach, równolegle do ziemi
		local w = b:at(0, -.9 + p.odr, .36 + .1 * p.mier + .006 * p.cela, 0, .92, 7 * (1 - p.mier) - p.poch - p.cela)
		MO[pr.m](w, pr, p.lad)
		if pr.zyw then MO.zywiol(w, pr, p.t) end if pr.runy then MO.runy(w, pr, p.t) end
		pr = nil
	elseif pr and pr.typ == "luk" then
		-- łuk siedzi w lewej łapie na ukos; przy strzale wychodzi przed kotka, lekko położony, żeby głowa nie zasłaniała ramion i cięciwy
		local w = l:at(0, -.06, -.5, 0, 1, p.lpit + 52)
		w.cf = w.cf:Lerp(b:at(0, 0, .3, -p.skr, 1, -p.poch - p.cela):at(-.1, -1.08, .1, 0, 1, 0, -38).cf, clamp(p.mier, 0, 1))
		MO[pr.m](w, pr, p.nac)
		if pr.zyw then MO.zywiol(w, pr, p.t) end if pr.runy then MO.runy(w, pr, p.t) end
		pr = nil
	end
	if lw and lw.tarcza then
		-- tarcza wisi przy boku, a przy bloku staje przed kotkiem
		local e = p.tar
		MO[lw.m](b:at(-.8 + .66 * e, -.06 - .74 * e - (1 - e) * .3 * sin(math.rad(p.lpit)), (lw.m == "wielka" and .3 or .12) + .3 * e, -78 * (1 - e), .92, -6 * e), lw)
	elseif lw and lw.para == "luk" then
		-- kołczan na plecach, na pelerynie
		MO[lw.m](b:at(.2, .66, .66, 0, .95, p.pel * .3 + 5, 24 + p.pelb * .2), lw)
	elseif lw and lw.para then
		-- kula, księga, dzwonek...: na wyciągniętej lewej łapie, zawsze prosto
		MO[lw.m](l:at(0, -.1, -.66, 0, 1, p.lpit), lw)
	elseif lw then
		local w = l:at(0, 0, -.5, 0, 1, 84 + p.lpit * .8)
		MO[lw.m](w, lw)
		if lw.zyw then MO.zywiol(w, lw, p.t + .4) end if lw.runy then MO.runy(w, lw, p.t + .4) end
	end
	-- prawa łapa z mieczem
	local r = b:at(.5, -.04, .62, p.yaw, 1, -p.pit)
	r:m(0, 0, -3.2, 2.8, 3, 3.6, cz) if re and re.nos then re.nos(r, 1, p) else r:m(0, 0, -6, 2.7, 2.7, 2.9, cl) end
	if zb then if zb.bark then zb.bark(r, 1) else r:m(.2, 0, -1.2, 3.8, 3.8, 1.9, zb.b) end end
	if pr then
		local w = r:at(0, 0, -.5, 0, 1, p.wri)
		if abs(p.pch) > .02 then w = w:at(0, 0, p.pch) end
		MO[pr.m](w, pr)
		if pr.zyw then MO.zywiol(w, pr, p.t) end if pr.runy then MO.runy(w, pr, p.t) end
	end
	-- głowa
	local h = b:at(0, 0, .74, p.gl - p.skr * .8, 1, p.glp + 62 * p.kul, p.glb)
	glowa(h, p, fu)
	if wy.glowa then wy.glowa(h, p) end
	local he = wy.helm
	if he and he.nos then he.nos(h, p)
	elseif he then
		h:m(0, .1, 7.5, 14.9, 12.9, 4.6, he.a) h:m(0, -.1, 7.1, 15.6, 13.6, 1.5, he.b) if he.pio then h:at(.72, .1, .86, 0, 1, 24, 16):m(0, 0, 0, 1.2, 3, 9, PAL.papier) else h:m(0, 0, 11.9, 2.2, 9.4, 2, he.kita or RE) end
		for q = -1, 1, 2 do h:m(q * 7.2, 1.6, 1.4, .9, 7.4, 6, he.a) end
	end
	return R.duszek(o, { prog = .42 * k, sq = p.sq, r0 = k < 1.8 and 70 or 0, r1 = k < 1.8 and 312 or nil, cien = not bezC }) -- duży kotek (komiks) zajmuje cały brudnopis
end
return K
