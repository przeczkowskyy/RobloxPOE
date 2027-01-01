--!native
--!optimize 2
-- Minimapa krainy z licznikiem „ENEMIES REMAINING". Na komputerze stoi w prawym dolnym rogu, na telefonie pod przyciskami okien.
-- Kształt polan liczy się raz na każdą zmianę (nowa polana, otwarta skrzynia, zmiana ekranu) i zostaje w pamięci; co klatkę idą tylko ruchome znaczniki.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Tt = require(script.Parent.TloTerenu)
local Qu, Po, Tm = require(script.Parent.Questy), require(script.Parent.Postac), require(script.Parent.TloMapy)
require(script.Parent.ZnakiMapy)
local floor, max, min, abs, sin, cos, pi, sqrt = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi, math.sqrt
local Mm = { ile = 0, z = 0 } -- ile = żywi wrogowie, z = wszyscy na tej mapie
local c = O.c
local INK, PAP = R.INK, R.PAP
local cZOL, cCZE, cMAP, cMAPC, cMAPJ = c(PAL.zloto), c(PAL.czer), c(PAL.mapa), c(PAL.mapac), c(PAL.mapaj)
local function mie(a, b, t) return R.u32(R.mix(R.hx(a), R.hx(b), t)) end
local K, G = nil, nil -- co daje Kampania: G, POZ, SALA, OBI, POK, znak
function Mm.start(x) K = x G = x.G end
local function Ka() return require(script.Parent.Kampania) end -- dopiero w grze: Kampania sama wczytuje ten plik

-- ---------- rzut ----------
-- kratka układu to romb o połowie szerokości a i połowie wysokości .6 a, tak samo obrócony jak plansza
local MIA = {} -- [plansza] = zakres zajętych kratek na ekranie: x0, x1, y0, y1 (w jednostkach a)
local function zakres(n)
	if not MIA[n] then
		local m, q = O.mgla[n], { 1e9, -1e9, 1e9, -1e9 }
		for j = 0, m.wier - 1 do for i = 0, m.kol - 1 do if K.znak(n, i, j) ~= " " then q[1], q[2], q[3], q[4] = min(q[1], i - j - 1), max(q[2], i - j + 1), min(q[3], i + j), max(q[4], i + j + 2) end end end
		MIA[n] = q
	end
	return MIA[n]
end
function Mm.zapomnij(n) MIA[n] = nil Mm.nrU = (Mm.nrU or 0) + 1 end -- kraina dostała nowy układ
local ukl = { kl = "" } -- układ okienka: x, y, w, h, a = skala, gx, gy = gdzie leży kratka 0, 0
local function uloz(n, gora)
	local tel = O.FH < 515
	local prz = Po.S and Po.S.tarcza
	local wyk = tel and require(script.Parent.Panele).nowe
	local sto = (Mm.z or 0) > 99 -- przy setce wrogów licznik potrzebuje więcej miejsca
	local kl = `{n} {O.FW} {O.FH} {gora} {prz} {wyk} {Mm.nrU} {sto}`
	if ukl.kl == kl then return ukl end
	local iw, ih = tel and 170 or 262, tel and 84 or 156
	local u = { kl = kl, tel = tel, gl = tel and 23 or 33 } -- gl = wysokość nagłówka z licznikiem
	u.w, u.h = max(iw + 20, O.dlN("ENEMIES REMAINING", tel and 1 or 2) + O.dlN(sto and "188" or "88", tel and 2 or 3) + (tel and 0 or O.dlN(sto and "/188" or "/88", 2)) + 21), -- na telefonie sama liczba żywych, bez „z ilu"
		 u.gl + ih + 4
	-- okienko na mapę: sama mapa jest większa i przesuwa się za kotkiem
	u.ow, u.oh = u.w - 6, ih
	local q, a, mx, my = zakres(n), tel and 5 or 7, u.ow // 2, u.oh // 2
	local m = { tel = tel, a = a, gl = 0, sk = tel and .3 or .36, w = max(u.ow, math.ceil((q[2] - q[1]) * a) + mx), h = max(u.oh, math.ceil((q[4] - q[3]) * a * .6) + my) }
	m.gx, m.gy = floor(m.w / 2 - (q[1] + q[2]) / 2 * a), floor(m.h / 2 - (q[3] + q[4]) / 2 * a * .6)
	u.m = m
	-- na telefonie z prawej strony leżą okrągłe przyciski ataku, przewrotu i tarczy: okienko staje obok nich
	u.x, u.y = O.FW - u.w - 8, tel and gora + O.ikonaH + 10 or O.FH - u.h - 8
	-- w wąskim oknie okienko staje nad paskiem doświadczenia, a w jeszcze węższym nad umiejętnościami
	if not tel and u.x < O.FW // 2 + 236 then u.y -= u.x < O.FW // 2 + 145 and 104 or 36 end
	if tel then u.x -= u.y + u.h > O.FH - (prz and 206 or 142) and 66 or wyk and 42 or 0 end -- wyk: wykrzyknik pod przyciskiem drzewka
	u.ks = `{n} {m.w} {m.h} {a} {Mm.nrU}` -- od tego zależy sam kształt: przesunięcie okienka go nie zmienia
	ukl = u
	return u
end
-- miejsce w świecie na okienko
local function rzut(u, n, x, y)
	local m = O.mgla[n]
	local i, j = (x + m.kol * m.bok / 2) / m.bok, (m.wier * m.bok / 2 - y) / m.bok
	return floor(u.gx + (i - j) * u.a + .5), floor(u.gy + (i + j) * u.a * .6 + .5)
end
Mm.rzut = rzut
-- ten sam rzut dla dużej mapy (Teren.luau): największa skala, przy której wszystko, co już widać, mieści się w w na h pikseli
function Mm.uklad(n, w, h, tel)
	local mg, q, cel = O.mgla[n], { 1e9, -1e9, 1e9, -1e9 }, O.mgla[n].cel or {}
	for r, k in K.POK[n].nr do if mg.odk[r] or (cel[k] or 0) > 0 then local i, j = r % 1000, r // 1000 q[1], q[2], q[3], q[4] = min(q[1], i - j - 1), max(q[2], i - j + 1), min(q[3], i + j), max(q[4], i + j + 2) end end
	if q[1] > q[2] then q = zakres(n) end
	local a = min(tel and 11 or 16, (w - 70) / (q[2] - q[1]), (h - 84) / ((q[4] - q[3]) * .6))
	return { kl = `{n} {w} {h} {Mm.nrU} {a} {q[1] + q[2]} {q[3] + q[4]}`, sk = tel and .42 or .6, tel = tel, a = a, gl = 0, w = w, h = h, gr = tel and 3 or 5, gx = floor(w / 2 - (q[1] + q[2]) / 2 * a), gy = floor(h / 2 - (q[3] + q[4]) / 2 * a * .6) + (tel and 2 or 4) }
end

-- ---------- kształt mapy ----------
local function woda(n)
	-- barwa wody: kraina leśna może mieć własną (MAPAW), w muzeum to piasek, w kanałach szlam
	local p = K.POZ[n]
	if p.las then return PAL[require(script.Parent.Las).L[n].MAPAW or "woda"] or PAL.woda end
	return p.muz and PAL.karton or PAL.szlam
end
local function podloga(n) local p = K.POZ[n] return p.mapa and PAL[p.mapa] or p.zlom and PAL.pylj or PAL.kanalj end
-- jak dobrze widać kratkę: 2 = odkryta, 1 = w półmroku, bo sąsiaduje z odkrytą, 0 = nieznana
local function stany(n)
	local m, w = O.mgla[n], {}
	local cel = m.cel or {}
	for q, k in K.POK[n].nr do w[q] = m.odk[q] and 2 or (cel[k] or 0) > 0 and 1 or 0 end
	return w
end
-- praca nad kształtem dzieli się na kawałki po parę wierszy, żeby odkrycie polany nie przycinało gry; oddaje { krok(ile wierszy) -> gotowe?, ob = obrazek }
local function ksztalt(u, n)
	local W, H, a, b = u.w, u.h - u.gl, u.a, u.a * .6
	local gx, gy = u.gx, u.gy - u.gl
	local m, st, sala = O.mgla[n], stany(n), K.SALA[n]
	local kol, wier = m.kol, m.wier
	-- pola: ile widać (0..2), woda, kładka, sala bossa; z ramką, żeby nie sprawdzać brzegów
	local S = kol + 4
	local po = { jest = {}, jas = {}, wo = {}, kl = {}, sa = {} }
	for i = 0, S * (wier + 4) do for _, t in po do t[i] = 0 end end
	local boss = sala and not Ka().st.mini[n]
	for j = 0, wier - 1 do for i = 0, kol - 1 do
		local z, q = K.znak(n, i, j), j * 1000 + i
		local s = st[q] or 0
		if z ~= " " and s > 0 and not (z == "L" and Ka().mur(n, q)) then
			local k = (j + 2) * S + i + 2
			po.jest[k] = 1 po.jas[k] = s == 2 and 1 or 0
			po.wo[k] = (z == "~" or z == "=") and 1 or 0 po.kl[k] = z == "=" and 1 or 0
			po.sa[k] = boss and K.POK[n].nr[q] == sala.nr and 1 or 0
		end
	end end
	local las = K.POZ[n].las
	local kPod, kWod = podloga(n), woda(n)
	local C = {
		pod = { mie(kPod, PAL.mrok, .58), c(kPod) }, podk = { mie(kPod, PAL.mrok, .64), mie(kPod, PAL.tusz, .12) }, podj = { mie(kPod, PAL.mrok, .46), mie(kPod, PAL.papier, .4) },
		wod = { mie(kWod, PAL.mrok, .6), c(kWod) }, wodj = { mie(kWod, PAL.mrok, .5), mie(kWod, PAL.papier, .45) },
		sal = { mie(kPod, PAL.mrok, .56), mie(kPod, PAL.czerc, .34) }, salk = { mie(kPod, PAL.mrok, .56), mie(kPod, PAL.czerc, .5) },
		des = { mie(PAL.wieko, PAL.mrok, .5), c(PAL.wieko) }, desk = { mie(PAL.skrzynia, PAL.mrok, .5), c(PAL.skrzynia) },
	}
	local bok, bokc = { mie(kPod, PAL.mrokc, .74), mie(kPod, PAL.mrokc, .52) }, { mie(kPod, PAL.mrokc, .82), mie(kPod, PAL.mrokc, .66) }
	-- piksel po pikselu: wygładzone pole (średnia czterech kratek) daje zaokrąglone brzegi polan i przejść
	local kl = buffer.create(W * H) -- 0 nic, 1 półmrok, 2 odkryte
	local jest, jas, wo, kla, sa = po.jest, po.jas, po.wo, po.kl, po.sa
	local function wiersz(y)
		local vy = (y + .5 - gy) / b
		for x = 0, W - 1 do
			local vx = (x + .5 - gx) / a
			local p, q = (vy + vx) / 2 + 1.5, (vy - vx) / 2 + 1.5
			-- w lesie brzegi lekko falują
			if las then p, q = p + sin(q * 2.3 + p) * .13, q + sin(p * 2.7) * .13 end
			if p >= 0 and q >= 0 and p < S - 1 and q < wier + 3 then
				local i, j = floor(p), floor(q)
				local f, g = p - i, q - j
				local k = j * S + i
				if jest[k] + jest[k + 1] + jest[k + S] + jest[k + S + 1] == 0 then continue end
				local w1, w2, w3, w4 = (1 - f) * (1 - g), f * (1 - g), (1 - f) * g, f * g
				if jest[k] * w1 + jest[k + 1] * w2 + jest[k + S] * w3 + jest[k + S + 1] * w4 > .47 then
					local s = jas[k] * w1 + jas[k + 1] * w2 + jas[k + S] * w3 + jas[k + S + 1] * w4 > .47 and 2 or 1
					buffer.writeu8(kl, y * W + x, s)
					local t = C.pod[s]
					local krat = (floor(p + .5) + floor(q + .5)) % 2 == 0
					if wo[k] * w1 + wo[k + 1] * w2 + wo[k + S] * w3 + wo[k + S + 1] * w4 > .5 then
						if kla[k] * w1 + kla[k + 1] * w2 + kla[k + S] * w3 + kla[k + S + 1] * w4 > .4 then t = floor((p + q) * 2.4) % 2 == 0 and C.des[s] or C.desk[s]
						else t = (y + floor(sin(x * .5) * 1.2)) % 5 == 0 and x % 7 < 4 and C.wodj[s] or C.wod[s] end
					elseif sa[k] * w1 + sa[k + 1] * w2 + sa[k + S] * w3 + sa[k + S + 1] * w4 > .5 then t = (x + y) % 4 == 0 and C.salk[s] or C.sal[s]
					elseif krat and not las and (x + y) % 2 == 0 or las and (x * 7 + y * 13) % 23 == 0 then t = C.podk[s] end
					O.pkt(x, y, 1, 1, t)
				end
			end
		end
	end
	-- jasny brzeg z góry, bok bryły na dole i obwódka z tuszu, jak wyspa na mapie
	local gr = u.gr or u.tel and 2 or 3
	local function k_(x, y) return x >= 0 and y >= 0 and x < W and y < H and buffer.readu8(kl, y * W + x) or 0 end
	local function brzeg(y) for x = 1, W - 2 do
		local s = buffer.readu8(kl, y * W + x)
		if s > 0 then
			if k_(x, y - 1) == 0 then O.pkt(x, y, 1, 1, C.podj[s]) end
		else
			local g = 0
			for d = 1, gr do g = k_(x, y - d) if g > 0 then break end end
			if g > 0 then O.pkt(x, y, 1, 1, x % 3 == 0 and bokc[g] or bok[g])
			else
				for d = -1, gr + 1 do if k_(x - 1, y - d) > 0 or k_(x + 1, y - d) > 0 or k_(x, y - d) > 0 then O.pkt(x, y, 1, 1, INK) break end end
			end
		end
	end end
	local ob, r = { col = buffer.create(W * H * 4), w = W, h = H }, 0
	buffer.copy(ob.col, 0, Tt.tlo(n, W, H, u.sk or .36))
	return { ob = ob, krok = function(ile)
		O.naBuforze(ob.col, W, H, function()
			for _ = 1, ile do
				if r < H then wiersz(r) elseif r - H >= 1 and r - H <= H - 2 then brzeg(r - H) end
				r += 1
				if r >= 2 * H then break end
			end
		end)
		return r >= 2 * H
	end }
end
Mm.ksztalt = ksztalt

-- ---------- co się zmienia ----------
local TIK = .2 -- co ile sekund liczą się wrogowie i rzeczy
local nast, gdzie_, syg, sta, wid = 0, nil, "", {}, {}
local czyste = { t = 9, czek = nil } -- t = jak dawno mapa została wyczyszczona, czek = za ile ma się pokazać napis
local function zbierz(n, czas)
	local kot = G.kot
	local ile, z = 0, 0
	table.clear(wid)
	local bossT = -99
	for _, w in G.wrogowie do
		-- nie liczą się przywołani, pomocnicy z fal skarbów i worki treningowe
		if w.bt and not w.tren then
			if not w.bezl then z += 1 if w.hp > 0 then ile += 1 end end
			if w.bt.boss and w.hp <= 0 then bossT = max(bossT, w.zgon or -99) end
			if w.hp > 0 then table.insert(wid, w) end
		end
	end
	if gdzie_ == n and Mm.ile > 0 and ile == 0 and z > 0 then
		czyste.t = 0
		-- po bossie najpierw idzie jego własny napis
		czyste.czek = czas - bossT < 9 and 5 or .6
	end
	if gdzie_ ~= n then czyste.czek = nil czyste.t = 9 end
	Mm.ile, Mm.z = ile, z
	-- rzeczy na odkrytych polanach
	local od = O.mgla[n].odk
	local l = {}
	for _, o in K.OBI[n] or {} do
		if not o.rup and not o.krata and not o.mur and od[o.q] and not o.nie then
			local k = nil
			if o.mini then k = not o.otw and (o.mini == "strongbox" and "mp_box" or o.mini == "oltarz" and "mp_olt" or o.mini == "schowek" and "mp_sch") or nil
			elseif o.wlaz then k = o.tab == "LOCKED" and "mp_klod" or "mp_dol"
			elseif o.skrz then k = not o.otw and (o.boss and "mp_box" or "mp_skrz") or nil
			elseif o.ozd then k = nil
			elseif o.wez or o.zlec and not o.po then k = "mp_zad"
			elseif o.kot then local s = o.stan and o.stan() k = s and (s == "ma" and "mp_zads" or "mp_zad") or nil
			elseif o.drap then k = o.ik
			elseif o.nora then k = o.zn and "mp_dol" or nil
			elseif o.ik == "dom" then k = "mp_dom" end
			if k then table.insert(l, { k, o.x, o.y }) end
		end
	end
	local Pt = require(script.Parent.Portal)
	if Pt.miejsce then local x, y = Pt.miejsce(n) if x then table.insert(l, { "mp_por", x, y }) end end
	-- ważniejsze znaczki na wierzchu
	table.sort(l, function(a, b) return a[1] == "mp_sch" and b[1] ~= "mp_sch" or (a[1] == "mp_sch") == (b[1] == "mp_sch") and a[3] > b[3] end)
	local t = {}
	for _, e in l do table.insert(t, `{e[1]}{floor(e[2] * 4)},{floor(e[3] * 4)}`) end
	sta, syg = l, table.concat(t, " ")
	gdzie_ = n
end
-- strzałka kotka w szesnastu kierunkach
local STR = {}
local function strzalka(k, m)
	local kl = k + m * 100
	if not STR[kl] then
		local a = k * pi / 8
		local kx, ky = cos(a), sin(a)
		local n = m + 3
		local s = { w = 2 * n + 1, h = 2 * n + 1, col = buffer.create((2 * n + 1) ^ 2 * 4) }
		local function w(q, r, d) local p, b = q * kx + r * ky, abs(-q * ky + r * kx) return p > -m * .75 - d and p + d * .4 < m and b < (m - p) * .56 + d and b < p + m * 1.25 + d end
		for r = -n, n do for q = -n, n do
			local t = w(q, r, 0) and (abs(-q * ky + r * kx) < 1 and c(PAL.ogienj) or c(PAL.rudy)) or w(q, r, 1.1) and PAP or w(q, r, 2.2) and INK or nil
			if t then buffer.writeu32(s.col, ((r + n) * s.w + q + n) * 4, t) end
		end end
		STR[kl] = s
	end
	return STR[kl]
end
local function kropka(x, y, r, k, ob)
	-- r = 1: 3 na 3, r = 2: 5 na 5 ze ściętymi rogami; dookoła obwódka
	O.pkt(x - r - 1, y - r, 2 * r + 3, 2 * r + 1, ob) O.pkt(x - r, y - r - 1, 2 * r + 1, 2 * r + 3, ob)
	if r > 1 then O.pkt(x - r, y - r + 1, 2 * r + 1, 2 * r - 1, k) O.pkt(x - r + 1, y - r, 2 * r - 1, 2 * r + 1, k) else O.pkt(x - 1, y - 1, 3, 3, k) end
end
local function romb(x, y, r, k) for q = -r, r do local s = r - abs(q) O.pkt(x - s, y + q, 2 * s + 1, 1, k) end end

-- to, co duża mapa bierze z minimapy: znaczki na odkrytych polanach, potwory, inne koty i strzałka kotka
function Mm.znaki() return syg end
function Mm.znaczki() return sta end
function Mm.widoczne() return wid end
function Mm.inne(u, n, x0, y0) for _, k in G.inni do if k.gotowy then local X, Y = rzut(u, n, k.x, k.y) kropka(x0 + X, y0 + Y, 2, k.kol, PAP) O.pkt(x0 + X, y0 + Y, 1, 1, INK) end end end
function Mm.kotek(u, n, x0, y0, czas, m)
	local kot = G.kot
	local X, Y = rzut(u, n, kot.x, kot.y)
	local a = math.rad(kot.rot or 45)
	local wx, wy = sin(a), -cos(a)
	local s = strzalka(floor(math.atan2((wx - wy) * .6, wx + wy) / (pi / 8) + .5) % 16, m)
	if czas % 1.6 < .3 then local r = floor(czas % 1.6 / .3 * 7) + m for q = 0, 15 do O.pkt(floor(x0 + X + cos(q * pi / 8) * r), floor(y0 + Y + sin(q * pi / 8) * r * .7), 1, 1, PAP) end end
	O.plat(s, x0 + X - s.w // 2, y0 + Y - s.h // 2)
end
-- czy w tym miejscu ekranu leży minimapa (stuknięcie otwiera dużą mapę)
local pole = nil
function Mm.pod(x, y) return pole ~= nil and pole[5] == O.gdzie and G.czas() - pole[6] < .3 and x >= pole[1] and y >= pole[2] and x < pole[1] + pole[3] and y < pole[2] + pole[4] end

-- ---------- rysunek ----------
local function naglowek(u)
	local w, g, gotowe = u.w, u.gl, Mm.ile == 0 and Mm.z > 0
	local f = R.farba(gotowe and PAL.ziel or PAL.mapaj)
	O.owal(3, 3, w - 6, g - 2, 5, function(q, r) return r < 1 and f[1] or r > g - 8 and (q + r) % 3 == 0 and f[4] or f[2] end)
	O.pkt(3, g - 1, w - 6, 2, INK)
	local y = 3 + (g - 4) // 2
	if gotowe then O.napisSr("MAP CLEARED!", u.tel and 12 or 16, y, PAP, u.tel and 2 or 3, true) return end
	-- ile zostało i pasek, który ubywa z każdym pokonanym
	local t = tostring(Mm.ile)
	local w2 = u.tel and 3 or O.dlN(`/{Mm.z}`, 2)
	local w1 = O.dlN(t, u.tel and 2 or 3)
	O.napisSr("ENEMIES REMAINING", 9, y - (u.tel and 1 or 2), PAP, u.tel and 1 or 2, true)
	O.napisSr(t, w - 8 - w2 - w1 + 3, y - 1, cZOL, u.tel and 2 or 3, true) if not u.tel then O.napisSr(`/{Mm.z}`, w - 8 - w2, y + 2, c(PAL.fioletj), 2, true) end
	local dl = w - 18
	O.pkt(8, g - 6, dl + 2, 4, INK) O.pkt(9, g - 5, dl, 2, cMAPC) O.pkt(9, g - 5, floor(dl * Mm.ile / max(1, Mm.z) + .5), 2, cCZE)
end
function Mm.rysuj(gora, czas)
	if not K then return false end
	local n = O.gdzie
	local dt = max(0, min(.1, czas - (Mm.cz or czas))) Mm.cz = czas
	if gdzie_ ~= n or czas > nast or czas < nast - 2 then nast = czas + TIK zbierz(n, czas) end
	czyste.t += dt
	local u = uloz(n, gora)
	local Pa = require(script.Parent.Panele)
	local tel = u.tel
	Qu.przes = tel and u.y + u.h - gora - O.ikonaH - 8 + 8 or nil
	if czyste.czek then
		czyste.czek -= dt
		if czyste.czek <= 0 then czyste.czek = nil Ka().baner("ALL CLEAR!", "not a whisker left on this map", cZOL) G.dzwiek("poziom", .6, 1.25) end
	end
	local m = u.m
	if Pa.zaslania(u.x, u.y, u.w, u.h) then return true end -- pod otwartym oknem minimapa znika
	local x0, y0 = u.x, u.y
	pole = { x0, y0, u.w, u.h, n, G.czas() }
	local sala = K.SALA[n]
	-- sama mapa zmienia się rzadziej niż licznik: ma własny obrazek, a nowy powstaje przez kilka klatek obok starego
	local kl = `{u.ks} {Ka().wersjaM or 0} {Ka().murow or 0} {Ka().st.mini[n]}`
	if Mm.klK ~= kl then Mm.klK = kl Mm.praca = ksztalt(m, n) end
	if Mm.praca and Mm.praca.krok(Mm.klU == u.ks and 36 or 9999) then Mm.obr, Mm.klU, Mm.praca, Mm.wob = Mm.praca.ob, u.ks, nil, (Mm.wob or 0) + 1 end
	O.zPamieci("minim", `{u.kl} {Mm.ile}/{Mm.z}`, u.w, u.h, x0, y0, function()
		O.owal(0, 0, u.w, u.h, 7, PAP) O.owal(1, 1, u.w - 2, u.h - 2, 7, INK)
		O.owal(3, 3, u.w - 6, u.h - 6, 5, function(q, r) return (q % 12 == 0 and r % 12 == 0 or (q + 6) % 12 == 0 and (r + 6) % 12 == 0) and cMAPJ or cMAPC end)
		naglowek(u)
	end)
	local kot = G.kot
	-- wycinek mapy z kotkiem pośrodku; przy brzegu mapy okienko się zatrzymuje
	local ow, oh, wx, wy = u.ow, u.oh, x0 + 3, y0 + u.gl
	local kx, ky = rzut(m, n, kot.x, kot.y)
	local ox, oy = math.clamp(kx - ow // 2, 0, m.w - ow), math.clamp(ky - oh // 2, 0, m.h - oh)
	local mb = Mm.obr
	if mb.w == m.w and mb.h == m.h then O.wytnij(mb.col, mb.w, ox, oy, ow, oh, wx, wy) end
	O.pkt(wx, wy + oh - 1, 2, 1, INK) O.pkt(wx, wy + oh - 2, 1, 1, INK) O.pkt(wx + ow - 2, wy + oh - 1, 2, 1, INK) O.pkt(wx + ow - 1, wy + oh - 2, 1, 1, INK)
	local bx, by = wx - ox, wy - oy -- gdzie na ekranie leży róg całej mapy
	local function na(x, y) -- miejsce na ekranie albo nic, gdy wypada poza okienkiem
		local X, Y = rzut(m, n, x, y)
		X += bx Y += by
		if X > wx + 5 and Y > wy + 5 and X < wx + ow - 6 and Y < wy + oh - 6 then return X, Y end
		return nil, nil
	end
	for _, e in sta do
		local s = O.znakS(e[1])
		local X, Y = rzut(m, n, e[2], e[3])
		O.platW(s, bx + X - s.w // 2, by + Y - s.h // 2 - 1, wx, wy, wx + ow, wy + oh)
	end
	-- krata zamkniętej sali bossa
	if sala and sala.zam then for _, o in sala.kr do if o.pierw and not o.ukr then local X, Y = na(o.x0, o.y0) if X then O.pkt(X - 3, Y - 1, 7, 3, INK) O.pkt(X - 2, Y, 5, 1, cCZE) end end end end
	-- potwory: zwykłe tylko w pobliżu kotka, gniazda, elity i boss na całej odkrytej mapie
	local boss = nil
	for _, w in wid do
		if w.hp > 0 then
			local d = (w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2
			if w.bt.boss then boss = w
			elseif not w.ukr and not w.pod and (d < 620 or w.el or w.bt.stoi) then
				local X, Y = na(w.x, w.y)
				if not X then
				elseif w.el then
					local r = (tel and 3 or 4) + (czas % .8 < .4 and 1 or 0)
					romb(X, Y, r + 2, INK) romb(X, Y, r, c(w.el.rz == 2 and PAL.zloto or PAL.niebj)) O.pkt(X - 1, Y - 1, 2, 2, PAP)
				elseif w.bt.stoi then O.pkt(X - 3, Y - 3, 7, 7, INK) O.pkt(X - 2, Y - 2, 5, 5, cCZE) O.pkt(X - 1, Y - 1, 3, 3, INK)
				else kropka(X, Y, 1, cCZE, INK) end
			end
		end
	end
	if boss and (not boss.ukr or boss.czeka and Ka().widziane(boss.x, boss.y)) then
		local s = O.znakS(tel and "mp_bossm" or "mp_boss")
		-- boss poza okienkiem trzyma się jego brzegu, więc zawsze widać, w którą stronę iść
		local X, Y = rzut(m, n, boss.x, boss.y)
		X, Y = math.clamp(X + bx, wx + s.w // 2 + 2, wx + ow - s.w // 2 - 3), math.clamp(Y + by, wy + s.h // 2 + 5, wy + oh - s.h // 2 - 3)
		O.plat(s, X - s.w // 2, Y - s.h // 2 - (not boss.czeka and floor(abs(sin(czas * 6)) * 3) or 0))
	end
	for _, k in G.inni do if k.gotowy then local X, Y = rzut(m, n, k.x, k.y) X, Y = math.clamp(X + bx, wx + 4, wx + ow - 5), math.clamp(Y + by, wy + 4, wy + oh - 5) kropka(X, Y, 2, k.kol, PAP) O.pkt(X, Y, 1, 1, INK) end end
	if not G.dotyk and not tel then O.napisSr("M", x0 + 8, y0 + u.h - 13, PAP, 2, true) end -- klawisz dużej mapy
	Mm.kotek(m, n, bx, by, czas, tel and 6 or 7) -- strzałka w stronę, w którą kotek patrzy
	-- odznaka za czystą mapę: spada na róg okienka i błyska
	if Mm.ile == 0 and Mm.z > 0 then
		local e = min(1, czyste.t / .28)
		local mx, my = x0 + u.w - (tel and 16 or 20), y0 + (tel and 13 or 17) - floor((1 - e) ^ 2 * 40)
		Tm.medal(mx, my)
		if czyste.t < 1.4 then for q = 0, 7 do local r = 14 + czyste.t * 26 O.gwiazdka(floor(mx + cos(q * pi / 4) * r), floor(my + sin(q * pi / 4) * r), max(1, floor(4 - czyste.t * 3)), cZOL) end end
	end
	return true
end
return Mm
