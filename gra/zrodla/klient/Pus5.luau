--!native
--!optimize 2
-- Kraina pustyni 5: TOMB OF THE FIRST CAT, wnętrze piramidy i finał strefy. Tu są liczby, zachowania potworów i teksty.
-- Wygląd potworów: Pus5c.luau, trzej strażnicy kryształów: Pus5e.luau, brama, kryształy, scena z Grimalkinem i pułapki: Pus5f.luau, rzeczy krainy: Pus5r.luau, sfinks: Pus5b.luau (walka) i Pus5d.luau (wygląd), głosy: Pus5g.luau, układ: UkladPus5.luau (robi go narzedzia/las/mapa_pus5.py).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = require(script.Parent.Pus5c)
local E = require(script.Parent.Pus5e)
local F = require(script.Parent.Pus5f)
local Bo = require(script.Parent.Pus5b)
local L = {}
L.N, L.MO, L.MAPA, L.WAGA = "TOMB OF THE FIRST CAT", 5, "p5pos", { 3.5, 2.4 }
L.UKLAD = require(script.Parent.UkladPus5)
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, NOC, TUR, TER, BL = PAL.tusz, PAL.papier, PAL.zloto, PAL.pnoc, PAL.pturkus, PAL.pterak, PAL.blyskj
local g = Random.new()

-- ---------- lista (opis pól w Bestie.luau) ----------
L.T = {
	p5mal = { n = "PEELING TOM", hp = 96, exp = 62, zl = { 16, 27 }, r = .75, wys = 2.6, pas = 3.6, prog = 7, hoj = 1, od = 20, go = 38, re = .2, glos = { "papier", .7, .8 }, odr = .8, zyw = 10, kol = { NOC, PAL.p5tynk, ZL, TUR } },
	p5urna = { n = "URNOLD", hp = 210, exp = 98, zl = { 24, 38 }, r = .95, wys = 2.6, pas = 3.8, prog = 9, hoj = 1, od = 20, go = 38, re = .35, glos = { "rozpad", .5, 1.4 }, odr = .4, panc = 20, kol = { TER, PAL.pkosc, TUR, ZL } },
	p5luk = { n = "ANUBARK", hp = 165, exp = 104, zl = { 26, 40 }, r = .8, wys = 2.9, pas = 4, prog = 9, hoj = 2, od = 24, go = 42, re = .4, glos = { "pisk", .7, .5 }, odr = .6, zyw = 10, kol = { PAL.czarny, ZL, PAL.pindygo, PAL.pkosc } },
	p5dlon = { n = "HIGH FIVE", hp = 260, exp = 112, zl = { 28, 44 }, r = 1.1, wys = 2.8, pas = 4.2, prog = 10, hoj = 2, od = 19, go = 38, re = .3, glos = { "grzeb", .8, .7 }, odr = .15, panc = 15, dud = true, kol = { PAL.ppiasek, PAL.ppiasekj, PAL.ppiasekc } },
	p5obe = { n = "SHOCKELISK", hp = 190, exp = 96, zl = { 24, 38 }, r = .85, wys = 3.2, pas = 4.4, prog = 10, hoj = 1, od = 22, go = 40, re = .3, glos = { "drewno", .7, .6 }, odr = .15, panc = 35, dud = true, kol = { PAL.pskala, PAL.pskalaj, ZL, PAL.oslonaj } },
	p5gwa = { n = "PAWLANX GUARD", hp = 200, exp = 92, zl = { 22, 36 }, r = .8, wys = 2.8, pas = 4, prog = 10, hoj = 1, od = 20, go = 40, re = .3, glos = { "bron", .7, .8 }, odr = .25, panc = 30, tar = true, kol = { PAL.pkosc, PAL.czer, ZL, PAL.pindygo } },
	p5gniazdo = { n = "CURSED CATNAP", hp = 640, exp = 187, zl = { 52, 81 }, r = 1.4, wys = 2.4, pas = 3.8, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "p5mal", kon = "NAP TIME IS OVER", kol = { ZL, PAL.pindygo, TUR, PAL.pskala } },
}
for k, v in E.T do L.T[k] = v end
for k, v in Bo.T do L.T[k] = v end
L.KTO = {
	r = "p5mal p5mal p5mal", t = "p5luk p5luk", g = "p5gwa p5gwa p5gwa p5gwa", o = "p5obe p5obe p5obe", s = "p5dlon p5dlon", v = "p5urna p5urna",
	w = "p5urna p5mal p5mal", c = "p5gwa p5gwa p5luk", m = "p5dlon p5luk", y = "p5obe p5urna", N = "p5gniazdo",
}
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC, L.PRZEM = "p5sfinks", "answer me these questions three", Bo.SCENKI, Bo.SMIERC, Bo.PRZEM
L.FIN = { baner = "DESERT CLEARED!", pod = "curiosity did not kill the cat", tab = "RIDDLE HOARD", wej = "answer me these questions three" }
L.RADA = "Three keepers hold three crystals for the gate. And when he asks, stand on the picture he shows."
L.POC = {}
for _, m in { E.POC, Bo.POC, F.POC } do for k, f in m do L.POC[k] = f end end
for i = 1, 4 do L.POC["p5gl" .. i] = M["p5gl" .. i] end
L.STANY = { "p5slizg", "p5wstaje", "p5klaps", "p5chwieje", "p5pada", "p5wciaga", "p5klapn", "p5kaszle", "p5pisze", "p5strzela", "p5hop", "p5staje", "p5pac", "p5wbita", "p5trzyma", "p5pstryk", "p5laduje", "p5razi", "p5mierzy", "p5pchn", "p5opusc" }
for _, m in { E.STANY, Bo.STANY } do for _, s in m do table.insert(L.STANY, s) end end

-- ---------- zachowania ----------
local RU = {}
L.RU = RU
local N_ = nil
function L.start(N)
	N_ = N
	E.start(N) Bo.start(N) F.start(N, L)
	for _, m in { E.RU, Bo.RU } do for k, f in m do RU[k] = f end end
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local u32 = function(k) return R.u32(R.hx(k)) end
	local cNOC, cTUR, cPIA, cBL = u32(PAL.pindygoj), u32(PAL.pturkusj), u32(PAL.pterakj), u32(PAL.oslonaj)
	local FARBA, GLINA, PIACH, KAM, ISKR = { NOC, PAL.pindygo, PAL.p5tynk }, { TER, PAL.pkosc, TUR }, { PAL.ppiasek, PAL.ppiasekj, PAL.ppiasekc }, { PAL.p5mur, PAL.p5murj, PAL.p5murc }, { BL, PAL.oslonaj, PAP }
	local function przed(w, r, bok) local x, y = G.kier(w.rot + (bok or 0)) return w.x + x * r, w.y + y * r end
	local function dalej(w, s) w.bum = nil nowyStan(w, s) end
	local function odpocz(w, a, b) w.bum = nil nowyStan(w, "stoi") w.odp = los(a, b) end

	-- PEELING TOM: malunek leży na posadzce jak plama, podpływa pod łapy (zostawia smugę farby), odkleja się i daje płaskiego klapsa. Potem faluje jak źle przyklejony plakat i to jest chwila na bicie
	function RU.p5mal(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p5slizg" then
			w.pod = true
			obrot(w, G.cel(w, dx, dy), 420 * dt) w.faza += dt * 9
			if d > .7 then local q = sin(G.czas() * 3 + w.dx) * .5 gonKota(w, dx - dy * q + G.zx(w, .15), dy + dx * q + G.zy(w, .15), 7.2, dt) end
			w.co = (w.co or 0) - dt if w.co <= 0 then w.co = .34 Be.kaluza(w.x, w.y, .75, 1.3, { dmg = sila(w, 2, 3), kolor = cNOC }) end
			if d < 1.4 and w.t > .5 or w.t > 6 then dalej(w, "p5wstaje") end
		elseif w.stan == "p5wstaje" then
			if not w.bum then w.bum = true Be.strefa(w.x, w.y, 1.9, .55, sila(w, 13, 17), w, function(x, y) sypnij(x, y, 1.2, 8, FARBA, 5) G.dzwiek("g_p5klaps", .7, los(.95, 1.15)) end, cNOC) G.dzwiek("papier", .6, .7) end
			if w.t > .42 then w.pod = nil end
			if w.t > .55 then dalej(w, "p5klaps") end
		elseif w.stan == "p5klaps" then w.pod = nil if w.t > .3 then dalej(w, "p5chwieje") end
		elseif w.stan == "p5chwieje" then w.pod = nil if w.t > 1.7 then w.ile_ = los(1.2, 2.4) odpocz(w, 1, 2) end
		elseif w.stan == "p5pada" then if w.t > .22 then sypnij(w.x, w.y, .8, 5, FARBA, 3) dalej(w, "p5slizg") end
		elseif gon then
			w.pod = nil w.odp = max(0, (w.odp or los(.1, .9)) - dt)
			if w.odp <= 0 then dalej(w, "p5pada") G.dzwiek("papier", .5, 1.2) return end
			-- drepcze bokiem jak na malowidle
			obrot(w, G.cel(w, dx, dy), 400 * dt) w.stan = "idzie" local s = w.dx * 7 % 2 < 1 and 1 or -1 gonKota(w, -dy * s - dx * (d < 4 and .6 or -.4), dx * s - dy * (d < 4 and .6 or -.4), 3.4, dt)
		else w.pod = nil return true end
	end
	-- URNOLD: duch wychyla się z urny i wciąga wszystko do środka; kto nie ucieknie, tego przytrzaśnie wieko. Potem kaszle kurzem
	function RU.p5urna(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p5wciaga" then
			if not w.bum then w.bum = true Be.ciag(w.x, w.y, 9.5, 6.4, 1.7, w) Be.strefa(w.x, w.y, 2.5, 1.75, sila(w, 24, 30), w, function(x, y) sypnij(x, y, 1.4, 12, GLINA, 6) G.wstrzas(3) G.dzwiek("g_p5wieko", 1, 1) end, cTUR) G.dzwiek("g_p5wdech", .9, 1) end
			obrot(w, G.cel(w, dx, dy), 160 * dt)
			if g:NextNumber() < dt * 22 then local a, r = los(0, 6.28), los(3, 8) G.kostka(w.x + cos(a) * r, w.y + sin(a) * r, .3, ISKR[g:NextInteger(1, 3)], 2) end
			if w.t > 1.75 then dalej(w, "p5klapn") end
		elseif w.stan == "p5klapn" then if w.t > .35 then dalej(w, "p5kaszle") G.dzwiek("g_p5kaszel", .8, los(.9, 1.1)) end
		elseif w.stan == "p5kaszle" then if g:NextNumber() < dt * 8 then sypnij(w.x, w.y, .7, 1, PIACH, 3) end if w.t > 1.6 then odpocz(w, 1.4, 2.4) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .9)) - dt)
			obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.odp <= 0 and d < 7.5 then dalej(w, "p5wciaga") return end
			if d > 4 then w.stan = "idzie" gonKota(w, dx, dy, 4.8, dt) else w.stan = "stoi" end
		else return true end
	end
	-- ANUBARK: pisze w powietrzu cztery znaki, które wiszą obok niego, a potem wystrzeliwuje je po kolei, za każdym razem celując od nowa
	function RU.p5luk(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p5pisze" then
			obrot(w, G.cel(w, dx, dy), 200 * dt) w.ile_ = w.bum and w.ile_ or 0 if not w.bum then w.bum, w.hie = true, {} end
			if w.ile_ < 4 and w.t > .2 + w.ile_ * .22 then
				w.ile_ += 1 local X, Y = przed(w, 1.5, (w.ile_ - 2.5) * 62) local n = g:NextInteger(1, 4) w.hie[w.ile_] = { n, X, Y }
				table.insert(poc, { typ = "p5gl" .. n, x = X, y = Y, z = 1.6, t = 0, dl = .95 - w.ile_ * .22 + .2 + w.ile_ * .3, stoi = true, kto = w }) G.dzwiek("g_p5znak", .5, .9 + w.ile_ * .12)
			end
			if w.t > 1.25 then dalej(w, "p5strzela") end
		elseif w.stan == "p5strzela" then
			obrot(w, G.cel(w, dx, dy), 360 * dt) w.ile_ = w.bum and w.ile_ or 0 w.bum = true
			if w.ile_ < 4 and w.t > w.ile_ * .3 then
				w.ile_ += 1 local q = w.hie and w.hie[w.ile_] if q then
					local x, y = kot.x + G.zx(w, .5) - q[2], kot.y + G.zy(w, .5) - q[3] local l = max(.1, sqrt(x * x + y * y))
					table.insert(poc, { typ = "p5gl" .. q[1], x = q[2], y = q[3], z = 1.1, vx = x / l * 15, vy = y / l * 15, t = 0, dl = 1.3, dmg = sila(w, 11, 14), kto = w, r = .9 }) G.dzwiek("g_p5strzal", .5, 1 + w.ile_ * .06) sypnij(q[2], q[3], .3, 3, ISKR, 3)
				end
			end
			if w.t > 1.5 then odpocz(w, 1.3, 2.2) end
		elseif w.stan == "p5hop" then
			local e = min(1, w.t / .4) G.rusz(w, w.sx * 13 * dt, w.sy * 13 * dt) w.z = sin(e * pi) * 1.7 if e >= 1 then w.z = 0 sypnij(w.x, w.y, .7, 5, PIACH, 4) odpocz(w, .1, .4) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .9)) - dt)
			if d < 3.4 and (w.hop or 0) < G.czas() then w.hop = G.czas() + 3.4 w.rot = G.kat(dx, dy) local s = g:NextInteger(0, 1) * 2 - 1 local x, y = -dx - dy * s * .6, -dy + dx * s * .6 local q = max(.1, sqrt(x * x + y * y)) w.sx, w.sy = x / q, y / q dalej(w, "p5hop") G.dzwiek("zryw", .5, 1.2) return end
			obrot(w, G.cel(w, dx, dy), 400 * dt)
			if w.odp <= 0 and d < 14 then dalej(w, "p5pisze") return end
			if d > 10 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) elseif d < 5.5 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- HIGH FIVE: dłoń z piasku pełznie na palcach, staje dęba i przybija piątkę. Trafi: łapie, trzyma i pstryka kotkiem jak groszkiem. Chybi: palce grzęzną w posadzce
	function RU.p5dlon(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p5staje" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 340 * dt) elseif not w.bum then
				w.bum, w.mam = true, nil local X, Y = przed(w, 2.2)
				Be.strefa(X, Y, 2.1, .5, sila(w, 14, 18), w, function(x, y) sypnij(x, y, 1.6, 12, PIACH, 6) G.wstrzas(3) G.dzwiek("g_p5klaps", 1, .7) if (kot.x - x) ^ 2 + (kot.y - y) ^ 2 < 5.8 and kot.niet <= .5 and kot.hp > 0 then w.mam = true end end, cPIA, "korzen")
			end
			if w.t > .82 then dalej(w, w.mam and "p5trzyma" or "p5wbita") end
		elseif w.stan == "p5trzyma" then
			if w.t < .1 then w.rot = G.cel(w, dx, dy) end
			if w.t > .75 then dalej(w, "p5pstryk") end
		elseif w.stan == "p5pstryk" then
			if not w.bum and w.t > .16 then w.bum = true G.dzwiek("g_p5pstryk", 1, 1) if d < 3.6 then local x, y = G.kier(w.rot) G.boli(sila(w, 12, 16), x, y, 26, w) sypnij(kot.x, kot.y, .8, 10, PIACH, 7) end end
			if w.t > .5 then dalej(w, "p5wbita") w.t = .7 end
		elseif w.stan == "p5wbita" then if g:NextNumber() < dt * 7 then local X, Y = przed(w, 1.8) sypnij(X, Y, .8, 1, PIACH, 3) end if w.t > 2 then odpocz(w, .3, .8) end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 320 * dt)
			if d < 3.2 and w.odp <= 0 and abs(r) < 45 then dalej(w, "p5staje") G.dzwiek("grzeb", .7, .7) return end
			if d > 1.8 then w.stan = "idzie" gonKota(w, dx, dy, 6.2, dt) if g:NextNumber() < dt * 8 then G.kostka(w.x, w.y, .1, PIACH[g:NextInteger(1, 3)], 2) end else w.stan = "stoi" end
		else return true end
	end
	-- SHOCKELISK: obeliski ustawiają się tak, żeby kotek był między nimi, i puszczają przez niego prąd. Sam, bez pary, iskrzy na krzyż
	local function para(w)
		local naj, nd = nil, 15
		for _, v in G.wrogowie do if v ~= w and v.typ == "p5obe" and v.hp > 0 and (v.stan == "stoi" or v.stan == "idzie") and v.zly then local e = sqrt((v.x - w.x) ^ 2 + (v.y - w.y) ^ 2) if e < nd and e > 2 then naj, nd = v, e end end end
		return naj, nd
	end
	local function prad(w, a, za, da) Be.promien({ x = w.x, y = w.y, a = a, da = da or 0, od = .7, za = za, uprz = .8, dl = .85, sz = .55, dmg = sila(w, 17, 22), kto = w, ef = "blysk" }) end
	function RU.p5obe(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p5laduje" then
			if not w.bum then w.bum = true G.dzwiek("g_p5buczy", .6, 1) end
			if w.t > .8 then dalej(w, "p5razi") G.dzwiek("g_p5prad", .9, los(.9, 1.1)) end
		elseif w.stan == "p5razi" then if g:NextNumber() < dt * 14 then sypnij(w.x, w.y, .8, 1, ISKR, 5) end if w.t > .85 then odpocz(w, 1.3, 2.2) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.3, 1.1)) - dt)
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			local v, e = para(w)
			if w.odp <= 0 and d < 12 then
				if v then
					-- czy kotek stoi mniej więcej między nimi
					local x, y = (v.x - w.x) / e, (v.y - w.y) / e local u, b = dx * x + dy * y, abs(dx * y - dy * x)
					if u > 0 and u < e and b < 2.6 or w.czek and w.czek > 2.6 then w.czek = 0 prad(w, math.atan2(v.y - w.y, v.x - w.x), e) dalej(w, "p5laduje") dalej(v, "p5laduje") return end
				elseif d < 5 then w.czek = 0 for i = 0, 3 do prad(w, i * pi / 2 + pi / 4 * ((w.nr or 0) % 2), 5.4, .35) end w.nr = (w.nr or 0) + 1 dalej(w, "p5laduje") return end
				w.czek = (w.czek or 0) + dt
			end
			-- para: na drugą stronę kotka; bez pary: do kotka
			local X, Y = dx, dy
			if v then local x, y = kot.x - v.x, kot.y - v.y local l = max(.1, sqrt(x * x + y * y)) X, Y = kot.x + x / l * 3.6 - w.x, kot.y + y / l * 3.6 - w.y if l < 3.6 then X, Y = dx * .4 - dy, dy * .4 + dx end end
			if X * X + Y * Y > 1.4 and (v or d > 3) then w.stan = "idzie" gonKota(w, X, Y, 5, dt) else w.stan = "stoi" end
		else return true end
	end
	-- PAWLANX GUARD: idą ramię w ramię za ścianą tarcz (od przodu nic im nie zrobi) i razem pchają włóczniami. Po pchnięciu opuszczają tarcze: wtedy bić, albo zajść ich od tyłu
	local function szereg(w)
		local l = {}
		for _, v in G.wrogowie do if v.typ == "p5gwa" and v.hp > 0 and v.zly and (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < 200 then table.insert(l, v) end end
		table.sort(l, function(a, b) return (a.id or 0) < (b.id or 0) end)
		local nr = 1 for i, v in l do if v == w then nr = i end end
		return l, nr
	end
	function RU.p5gwa(w, dt, dx, dy, d, gon)
		w.t += dt
		w.tar = w.stan ~= "p5opusc" and not (w.stan == "p5pchn") or nil
		if w.stan == "p5mierzy" then
			if w.t < .2 then obrot(w, G.cel(w, dx, dy), 160 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 5.6, .75, .5, sila(w, 15, 19), w, function() local x, y = przed(w, 4) sypnij(x, y, .5, 3, KAM, 4) if w.nr == 1 then G.dzwiek("g_p5wlocz", .9, 1) G.wstrzas(2) end end, { od = .6 }) end
			if w.t > .7 then dalej(w, "p5pchn") w.sx, w.sy = G.kier(w.rot) end
		elseif w.stan == "p5pchn" then if w.t < .16 then G.rusz(w, w.sx * 8 * dt, w.sy * 8 * dt) end if w.t > .4 then dalej(w, "p5opusc") end
		elseif w.stan == "p5opusc" then if w.t > 1.6 then odpocz(w, .7, 1.1) G.dzwiek("bron", .4, .8) end
		elseif gon then
			w.odp = max(0, (w.odp or .6) - dt)
			local l, nr = szereg(w) w.nr = nr
			local h = l[1]
			if h == w then
				w.wol = w.wol or G.kat(dx, dy) local q = (G.kat(dx, dy) - w.wol + 180) % 360 - 180 w.wol += math.clamp(q, -95 * dt, 95 * dt) -- szereg obraca się powoli
				local got, ile = true, #l for i, v in l do if v.stan ~= "stoi" and v.stan ~= "idzie" or v.odp and v.odp > 0 then got = false end end
				if got and d < 5 + ile * .3 and abs(q) < 40 then for _, v in l do dalej(v, "p5mierzy") v.rot = w.wol end return end
			end
			local a = (h and h.wol) or G.kat(dx, dy) local ux, uy = G.kier(a) local b = (nr - (#l + 1) / 2) * 1.75
			local X, Y = kot.x - ux * 3.5 - uy * b - w.x, kot.y - uy * 3.5 + ux * b - w.y
			w.rot = a
			if X * X + Y * Y > .3 then w.stan = "idzie" gonKota(w, X, Y, min(5.4, 2.4 + sqrt(X * X + Y * Y) * 1.4), dt) else w.stan = "stoi" end
		else w.tar, w.wol = nil, nil return true end
	end
	RU.p5gniazdo = N.gniazdo
	return RU
end
function L.zginal(w)
	if E.T[w.typ] then require(script.Parent.Scenka).zgon(w, function() F.upadl(w) end) end
end

-- ---------- który obrazek ----------
local KL = {} -- KL[typ](w, czas, r) -> funkcja, poza, klatka
local function f4(w, czas) return floor(czas * 4 + w.faza) % 4 end
local function f8(w) return floor(w.faza) % 8 end
function KL.p5urna(w, czas) local st = w.stan if st == "idzie" then return "urna", "idzie", f8(w) elseif st == "p5wciaga" then return "urna", "wciaga", floor(czas * 9) % 4 elseif st == "p5klapn" then return "urna", "klap", w.t < .15 and 0 or 1 elseif st == "p5kaszle" then return "urna", "kaszle", floor(czas * 7) % 4 end return "urna", "stoi", f4(w, czas) end
function KL.p5luk(w, czas) local st = w.stan if st == "idzie" then return "szakal", "idzie", f8(w) elseif st == "p5pisze" then return "szakal", "pisze", floor(czas * 12) % 4 elseif st == "p5strzela" then return "szakal", "strzela", w.t < 1.2 and (w.t % .3 < .1 and 1 or 0) or 1 elseif st == "p5hop" then return "szakal", "hop", 0 end return "szakal", "stoi", f4(w, czas) end
function KL.p5dlon(w, czas) local st, t = w.stan, w.t if st == "idzie" then return "dlon", "idzie", f8(w) elseif st == "p5staje" then return "dlon", t < .78 and "staje" or "pac", t < .78 and min(2, floor(t / .2)) or 0 elseif st == "p5wbita" then return "dlon", "pac", 1 elseif st == "p5trzyma" then return "dlon", "trzyma", floor(czas * 8) % 2 elseif st == "p5pstryk" then return "dlon", "pstryk", t < .16 and 0 or 1 end return "dlon", "stoi", f4(w, czas) end
function KL.p5obe(w, czas) local st = w.stan if st == "idzie" then return "obelisk", "idzie", f8(w) elseif st == "p5laduje" then return "obelisk", "laduje", floor(czas * 10) % 4 elseif st == "p5razi" then return "obelisk", "razi", floor(czas * 16) % 4 end return "obelisk", "stoi", f4(w, czas) end
function KL.p5gwa(w, czas) local st = w.stan if st == "idzie" then return "gwardia", "idzie", f8(w) elseif st == "p5mierzy" then return "gwardia", "celuje", floor(czas * 6) % 2 elseif st == "p5pchn" then return "gwardia", "pchniecie", w.t < .2 and 0 or 1 elseif st == "p5opusc" then return "gwardia", "opuszcza", floor(czas * 3) % 2 end return "gwardia", "stoi", f4(w, czas) end
function L.rysuj(w, duszek, czas, r)
	local ty, st = w.typ, w.stan
	if ty == "p5sfinks" or ty == "p5sfinks2" then return Bo.rysuj(w, czas, r) end
	if E.T[ty] then return E.rysuj(w, duszek, czas, r) end
	if ty == "p5gniazdo" then local drz = (w.drzy or 0) > 0 local f, z = floor(czas * (drz and 16 or 3)) % 4, w.hp < w.mhp * .5 and 2 or 1 return duszek(`p5sark{f}{z}{drz}`, M.sarkofag, f, z, drz) end
	if ty == "p5mal" then
		if st == "p5slizg" or st == "p5wstaje" and w.t < .42 or st == "p5pada" and w.t > .12 or st == "stoi" and not w.zly then local f = st == "p5slizg" and floor(czas * 9 + w.faza) % 4 or st == "p5wstaje" and floor(czas * 20) % 4 or 0 r = floor((r + 1) / 2) % 8 * 2 return duszek(`p5pl{r}{f}`, M.plaski, r * 22.5, f) end
		local lus = r >= 6 and r <= 13 -- patrzy w prawo albo w lewo ekranu
		local an, f = "stoi", floor(czas * 3) % 2
		if st == "idzie" then an, f = "idzie", f8(w) elseif st == "p5wstaje" then an, f = "macha", 0 elseif st == "p5klaps" then an, f = "macha", w.t < .06 and 1 or 2 elseif st == "p5chwieje" or st == "p5pada" then an, f = "chwieje", floor(czas * 7) % 4 end
		return duszek(`p5ma{lus}{an}{f}`, M.malunek, lus, an, f)
	end
	local fn, an, f = KL[ty](w, czas)
	return duszek(`{ty}{an}{r}/{f}`, M[fn], r * 22.5, an, f)
end
-- co policzyć zawczasu po wejściu do krainy: to, co widać najczęściej
function L.zadania(l, duszek)
	for _, lus in { true, false } do for _, q in { { "idzie", 8 }, { "macha", 3 }, { "chwieje", 4 }, { "stoi", 2 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`p5ma{lus}{q[1]}{f}`, M.malunek, lus, q[1], f) end) end end end
	for r = 0, 15 do
		for _, q in { { "p5urna", "urna", "idzie", 8 }, { "p5luk", "szakal", "idzie", 8 }, { "p5luk", "szakal", "strzela", 2 }, { "p5dlon", "dlon", "idzie", 8 }, { "p5dlon", "dlon", "staje", 3 }, { "p5obe", "obelisk", "idzie", 8 }, { "p5gwa", "gwardia", "idzie", 8 }, { "p5gwa", "gwardia", "celuje", 2 }, { "p5gwa", "gwardia", "opuszcza", 2 } } do
			for f = 0, q[4] - 1 do table.insert(l, function() duszek(`{q[1]}{q[3]}{r}/{f}`, M[q[2]], r * 22.5, q[3], f) end) end
		end
		if r % 2 == 0 then for f = 0, 3 do table.insert(l, function() duszek(`p5pl{r}{f}`, M.plaski, r * 22.5, f) end) end end
	end
end

-- ---------- losowe mapy poziomów 1 i 2 ----------
-- Grobowiec to korytarze i sale: mur układa się sam z kawałków 2 na 2 klocki ("kuku" wysoki, "zboze" niski bliżej kamery), a wzdłuż ścian biegnie malowany pas posadzki.
L.LOSUJ = { gr = { r = 5, t = 3, g = 3, o = 3, s = 3, v = 3, w = 2 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 0 }
L.KRAJ = {
	rozstaw = 2.5, prog = 3.2, areny = "kuku",
	zie = function(x, y, q)
		local i, j = floor(x), floor(y)
		if q.dw < 1.5 then return "p5posd", 0 end
		if q.dw < 2.5 then return (i + j) % 4 == 0 and "zlotoc" or "pindygo", 1 end
		if q.sz < 1.5 then return "p5szlak", 1 end
		if q.rd then
			local r = q.rd
			if r < 1.5 or r > 5.6 and r < 6.6 then return "pturkus", 1 elseif r < 5.6 then return q.k == 1 and "p5tynk" or "p5szlak", 1 end
		end
		if q.s > .6 then return "ppiasek", 1 end
		return q.k == 1 and "p5pos" or "p5posc", 0
	end,
	spod = function() return "p5spod" end,
	sciany = { { "waza", 12, 7 }, { "misa", 9, 13 }, { "gruz", 9, 8 }, { "kolumna", 6, 12 } },
	luz = { { "okruch", 60, 2 }, { "lapka", 26, 4 }, { "piach", 14, 6 }, { "monety", 24, 4 }, { "osc", 8, 9 } },
	jezioro = {},
	arena = { tyl = { "wrota" }, mur = { { "misa", 5 }, { "posag", 4 } } },
	duza = { tyl = { "kolos" }, pole = "kuku", mur = { { "posag", 4 }, { "misa", 3 } }, luz = { { "monety", 6 } } },
	tematy = {
		{ pole = "kuku", mur = { { "posag", 3 }, { "misa", 2 } } },
		{ pole = "kuku", mur = { { "lezacy", 2 }, { "waza", 2 } } },
		{ pole = "kuku", mur = { { "skarb", 3 }, { "misa", 1 } }, luz = { { "monety", 5 } } },
	},
}

-- ---------- haki ----------
local cPRA, cPRJ = R.u32(R.hx(PAL.oslonaj)), R.u32(R.hx(PAP))
function L.podloga(ekran, O)
	if not N_ then return end
	F.podloga(ekran, O)
	-- prąd obelisków: łamana błyskawica zamiast prostego promienia
	for _, q in N_.Be.prom do if q.dz and q.sz > .54 and q.sz < .56 and q.t > q.uprz then
		local X, Y = ekran(q.x + cos(q.a) * q.od, q.y + sin(q.a) * q.od) local X2, Y2 = ekran(q.x + cos(q.a) * q.dz, q.y + sin(q.a) * q.dz) local n = floor(N_.G.czas() * 20) + floor(q.a * 10)
		O.grom(X, Y - 12, X2, Y2 - 12, n, cPRA, 4) O.grom(X, Y - 22, X2, Y2 - 22, n + 7, cPRJ, 2)
	end end
	for _, w in N_.G.wrogowie do if w.hp > 0 and w.pod and (w.typ == "p5szafir" or w.typ == "p5sfinks2") then local X, Y = ekran(w.x, w.y) O.krag(X, Y, w.typ == "p5szafir" and 1.4 or 2.4, 1, R.INK) end end -- cień tego, co lata
	Bo.podloga(ekran, O)
end
function L.duszki(dodaj, duszek, czas) if N_ then F.duszki(dodaj, duszek, czas) Bo.duszki(dodaj, duszek, czas) end end
local widz, co = {}, 0
function L.krok(dt)
	if not N_ then return end
	F.krok(dt) Bo.krok(dt)
	co -= dt
	if co <= 0 then
		co = .3
		for _, w in N_.G.wrogowie do if E.T[w.typ] and w.hp > 0 then
			if w.stan == "p5budzi" and not widz[w.typ] then widz[w.typ] = true require(script.Parent.Kampania).baner(w.bt.n, E.OPIS[w.typ], R.u32(R.hx(ZL))) elseif w.stan == "p5czuwa" then widz[w.typ] = nil end
		end end
	end
end
function L.czysc() widz = {} F.czysc() Bo.czysc() end
L.buduj, L.BRAMA = F.buduj, F.BRAMA
for k, f in E.SMIERC do L.SMIERC[k] = f end
for k, v in require(script.Parent.Pus5r) do L[k] = v end
L.GLOSY = require(script.Parent.Pus5g)
return L
