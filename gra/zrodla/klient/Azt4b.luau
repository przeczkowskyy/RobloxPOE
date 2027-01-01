--!native
--!optimize 2
-- Główny boss ruin 4: POPOCATEPURR, wulkan, który okazał się kotem. Nie chodzi: to on jest górą, a arena leży u jego łap.
-- Zwykły atak: wymach skalną łapą, z której sypie się żar, na koniec obie łapy naraz. Jego pomysł to ciśnienie: rośnie na manometrze i na żyłach na bokach, a cztery zawory przy ziemi spuszczają parę.
-- Kto odetka wszystkie, słyszy kichnięcie i ma długą chwilę dla siebie; kto nie zdąży, dostaje erupcję i szuka schronienia przy odetkanych zaworach. Od 66 % pluje kłaczkiem, od 33 % ugniata ciasto. Wygląd jest w Azt4d.luau.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local M, H = require(script.Parent.Azt4d), require(script.Parent.Azt4h)
local B = { POC = M.POC, SCENKI = {}, SMIERC = {}, L = nil }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local LA, LJ, LB, LC, LR, BA, BC, BJ, PO, PA = PAL.a4law, PAL.a4lawj, PAL.a4lawb, PAL.a4lawc, PAL.a4lawr, PAL.a4baz, PAL.a4bazc, PAL.a4bazj, PAL.a4pop, PAL.a4par
B.T = {
	a4popo = { n = "POPOCATEPURR", hp = 540000, bije = 3.8, exp = 640, zl = { 1150, 1450 }, r = 3.1, wys = 6.4, pas = 9.6, prog = 60, hoj = 8, od = 60, odr = 0, panc = 30, zyw = 40, boss = true, dud = true, kol = { BA, BC, BJ, PO, LA, LJ } },
	a4komin = { n = "STEAM VALVE", hp = 90, exp = 0, zl = { 0, 0 }, r = 1.1, wys = 2.6, pas = 3.6, prog = 99, hoj = 0, od = 60, go = 90, re = 0, odr = 0, stoi = true, kol = { BA, BJ, PA } },
}
B.STANY = { "a4pzamach", "a4pcisn", "a4perup", "a4pkicha", "a4prz", "a4pmrucz", "a4pklak", "a4pbis", "a4pogon", "a4pokno", "a4pprzest" }
local LAWA, SKAL, PARA = { LA, LJ, LB, LC }, { BA, BC, BJ, PO }, { PA, PAL.a4popj, PAL.papier }
local G_, Be_, T = nil, nil, nil
local cA, cJ, cR, cW = O.c(LA), O.c(LJ), O.c(LR), O.c(PA)
local CZAS = { 12, 11, 10 } -- tyle sekund rośnie ciśnienie
local UB = .24 -- ile spuszcza jeden zawór
-- 0..1; liczone ze stanu i z tego, ile zaworów jeszcze stoi, więc każdy gracz widzi to samo
local function cisn(w)
	if w.stan == "a4perup" then return 1 elseif w.stan ~= "a4pcisn" then return w.stan == "a4pokno" and 0 or .1 + (w.fazaB or 1) * .17 end
	local n = 0 for _, v in G_.wrogowie do if v.typ == "a4komin" and v.hp > 0 then n += 1 end end
	return max(0, min(1, w.t / CZAS[w.fazaB or 1] - (w.t > .5 and (4 - n) * UB or 0)))
end

function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc, kot = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc, N.kot
	G_, Be_ = G, Be
	T = H.boss(N, { typ = "a4popo", okno = "a4pokno", przest = "a4pprzest", bliskoS = "a4pogon", blisko = 6, bliskoT = 8, poOkno = function(w) G.dzwiek("g_goliat", .7, 1.5) end })
	local sila, stan, wolny, okno, za, naArenie = T.sila, T.stan, T.wolny, T.okno, T.za, T.naArenie
	local function zawory(w, jak) for _, v in G.wrogowie do if v.typ == "a4komin" and v.pan == w and v.hp > 0 then if jak then sypnij(v.x, v.y, 1, 6, SKAL, 4) end if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 end end end
	-- bomba z krateru leci łukiem
	local function bomba(w, typ, X, Y, r, dl, dmg, f, X0, Y0)
		table.insert(poc, { typ = typ, X0 = X0 or w.x, Y0 = Y0 or w.y, X = X, Y = Y, x = X0 or w.x, y = Y0 or w.y, z = X0 and 1 or 6, t = 0, dl = dl, kto = w })
		Be.strefa(X, Y, r, dl, dmg, w, f)
	end
	local S = {}
	function S.a4pokno(w, dt, dx, dy, d, q) if w.t > (q.okno or 2) then wolny(w, .35) end end
	-- ZWYKŁY: lewa, prawa, na koniec obie. Zamach idzie wycinkami w stronę, w którą leci łapa, a z pazurów sypie się żar
	function S.a4pzamach(w, dt, dx, dy, d, q, fa)
		local n = ({ 2, 3, 3 })[fa] local ost = q.ile == n - 1 local za_ = ({ .72, .64, .58 })[fa]
		if w.t < .16 then obrot(w, G.cel(w, dx, dy), 700 * dt) end
		if not w.bum and w.t >= .16 then
			w.bum = 1 w.co = ost and 2 or q.ile % 2 local a = w.rot G.dzwiek("grzeb", .7, .6)
			if ost then
				Be.pas(w.x, w.y, a, 15, 1.7, za_ + .1, sila(w, 26, 32), w, function(x, y) G.dzwiek("wielkie", 1.1, .7) G.wstrzas(9) local u, v = G.kier(a) for i = 3, 14, 2 do sypnij(x + u * i, y + v * i, 1.4, 5, i % 4 < 2 and LAWA or SKAL, 6) end for s = -1, 1, 2 do local c, e = G.kier(a + s * 34) Be.pas(x, y, a + s * 34, 15, 1, .5, sila(w, 18, 23), w, function() for i = 4, 14, 2 do sypnij(x + c * i, y + e * i, .8, 3, LAWA, 5) end G.dzwiek("g_kamien", .7, .8) end, { od = 3 }) end end, { od = 2.6 })
			else
				local s = w.co == 0 and 1 or -1
				for i = 0, 4 do local b = a + s * (i - 2) * 31 Be.stozek(w.x, w.y, b, 17, 8.4, za_ + i * .06, sila(w, 23, 28), w, function(x, y)
					local u, v = G.kier(b) sypnij(x + u * 6, y + v * 6, 1.6, 5, SKAL, 6) if i == 0 then G.dzwiek("ciecie1", 1, .5) G.dzwiek("wielkie", .6, 1) end G.wstrzas(3)
					local r = los(3.6, 9.4) local p, l = x + u * r, y + v * r if i % 2 == 0 or fa == 3 then bomba(w, "a4piskra", p, l, 1.1, .62, sila(w, 11, 15), function(X, Y) sypnij(X, Y, .6, 4, LAWA, 5) if fa > 1 then T.kaluza(w, X, Y, .9, 2, { dmg = sila(w, 5, 6), ef = "ogien", kolor = cA }) end end) end
				end, { od = 2.6 }) end
			end
		end
		if w.t > (ost and 1.5 or za_ + .55) then q.ile += 1 if ost then wolny(w) else stan(w, "a4pzamach") end end
	end
	-- POMYSŁ: CIŚNIENIE
	function S.a4pcisn(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum, q.kro, q.zaw = true, 1.6, {} zawory(w) G.dzwiek("g_miech", 1, .6) G.wstrzas(5) H.krzyk("UNDER PRESSURE!", "hit the four valves", cR)
			local a0 = los(0, 90)
			for i = 0, 3 do local u, v = G.kier(a0 + i * 90) local x, y = G.wolne(w.dx + u * 9.6, w.dy + v * 9.6) local k = N.przywolaj(w, 1, "a4komin") if k then k.x, k.y, k.dx, k.dy, k.jalowy, k.rot = x, y, x, y, true, 45 k.mhp = max(400, w.mhp * .0042) k.hp = k.mhp sypnij(x, y, 1.4, 10, SKAL, 6) table.insert(q.zaw, k) end end
		end
		obrot(w, G.cel(w, dx, dy), 90 * dt)
		-- odetkany zawór dmucha parą i będzie schronieniem
		local zyje = 0
		for i = #q.zaw, 1, -1 do local k = q.zaw[i] if k.hp > 0 then zyje += 1 elseif not k.odet then k.odet = true G.dzwiek("g_p4para", 1.2, 1) G.dzwiek("g_plusk", .5, 1.6) G.wstrzas(4) G.krag(k.x, k.y, 3.4, .5, cW) for j = 1, 3 do sypnij(k.x, k.y, .8, 8, PARA, 5 + j * 2) end table.insert(poc, { typ = "a4pdech", x = k.x, y = k.y, z = 0, t = 0, dl = 14 - w.t * .4, stoi = true, kto = w }) end end
		local p = cisn(w)
		if zyje == 0 and w.t > .5 and #q.zaw > 0 then stan(w, "a4pkicha") return end
		if p >= 1 then stan(w, "a4perup") return end
		q.kro -= dt
		if q.kro <= 0 then q.kro = ({ 1.5, 1.25, 1.05 })[fa] local X, Y = naArenie(w, w.x + dx + G.zx(w, .5) + los(-1, 1), w.y + dy + G.zy(w, .5) + los(-1, 1), 17.5) bomba(w, "a4pbomba", X, Y, 1.9, 1.05, sila(w, 17, 22), function(x, y) sypnij(x, y, 1.2, 10, LAWA, 7) G.dzwiek("g_kamien", .7, .8) G.dzwiek("ogien", .5, 1) G.wstrzas(2.5) end) G.dzwiek("g_pop", .8, .6) end
		if floor(w.t / .9) ~= floor((w.t - dt) / .9) then G.dzwiek("g_babelki", .4 + p * .8, .6 + p * .8) if p > .7 then G.dzwiek("g_p4para", .5, 1.4) G.wstrzas(2) end end
	end
	function S.a4pkicha(w, dt, dx, dy, d, q)
		if not w.bum then w.bum = 1 G.dzwiek("g_wdech", 1.2, .6) end
		if w.t > .95 and w.bum == 1 then w.bum = 2 G.dzwiek("g_pop", 1.3, .5) G.dzwiek("g_piskK", .7, .6) G.wstrzas(6) local u, v = G.kier(w.rot) for i = 0, 5 do sypnij(w.x + u * (4 + i), w.y + v * (4 + i), 1, 6, PARA, 5) end w.hp = max(1, w.hp - w.mhp * .025) w.bl = .12 H.krzyk("BLESS YOU!", "all that steam, one tiny sneeze", cW) zawory(w) end
		if w.t > 1.5 then okno(w, 4) end
	end
	-- ERUPCJA: bomby na całą arenę, tylko przy odetkanych zaworach spokój
	function S.a4perup(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum, q.ile, q.sch = true, 0, {} G.dzwiek("g_smok", 1.3, .5) G.wstrzas(10) H.krzyk("KA-BOOM!", "hide next to the steam", cA)
			for _, k in q.zaw or {} do if k.odet then table.insert(q.sch, k) end end zawory(w, true)
		end
		if q.ile < 5 and w.t > .7 + q.ile * .62 then
			q.ile += 1 G.dzwiek("wielkie", 1, .6 + q.ile * .05) G.dzwiek("ogien", 1, .7) G.wstrzas(7) local l = {}
			local function moze(x, y, r) for _, k in q.sch do if (k.x - x) ^ 2 + (k.y - y) ^ 2 < (r + 2.4) ^ 2 then return false end end for _, k in l do if (k[1] - x) ^ 2 + (k[2] - y) ^ 2 < 14 then return false end end return true end
			local kx, ky = naArenie(w, w.x + dx, w.y + dy, 24)
			for i = 1, 90 do
				if #l >= 16 then break end
				local a, r = los(0, 6.28), 4.6 + sqrt(los(0, 1)) * 18 local x, y = w.dx + cos(a) * r, w.dy + sin(a) * r if i == 1 then x, y = kx, ky end
				if Be.wSali(x, y) and moze(x, y, 2.2) then table.insert(l, { x, y }) local o = #l bomba(w, "a4pbomba", x, y, 2.2, 1.3 + o * .02, sila(w, 25, 31), function(X, Y) sypnij(X, Y, 1.6, 7, LAWA, 7) if o % 4 == 1 then G.dzwiek("wielkie", .5, 1.1) end G.wstrzas(1.5) end) end
			end
		end
		if w.t > 5.4 then T.sprzataj(w, "a4pdech") okno(w, 1.8) end
	end
	-- KORYTA: lawa spływa, stygnie w skorupę, a pod skorupą dalej rośnie
	function S.a4prz(w, dt, dx, dy, d, q, fa)
		local n = ({ 4, 5, 6 })[fa]
		if not w.bum then w.bum, q.ile, q.a = true, 0, G.kat(dx, dy) G.dzwiek("g_babelki", 1.2, .6) end
		if q.ile < 2 and w.t > .3 + q.ile * 2.1 then
			local a0 = q.a + q.ile * 180 / n q.ile += 1 G.dzwiek("grzeb", .8, .6)
			for i = 0, n - 1 do
				local a = a0 + i * 360 / n local u, v = G.kier(a)
				Be.pas(w.x, w.y, a, 19, 1.15, .95, sila(w, 22, 27), w, function() if i == 0 then G.dzwiek("ogien", 1, .7) G.dzwiek("g_plusk", .9, .6) G.wstrzas(5) end end, { od = 3 })
				for j = 0, 4 do local r = 5.4 + j * 2.9 local x, y = w.x + u * r, w.y + v * r
					za(w, .9 + j * .05, function() sypnij(x, y, 1, 4, LAWA, 5) T.kaluza(w, x, y, 1.25, 1.5, { dmg = sila(w, 6, 8), ef = "ogien", kolor = cA }) table.insert(poc, { typ = "a4pskor", x = x, y = y, z = .02, t = 0, dl = 3.1, stoi = true, kto = w }) end)
				end
				za(w, 3.1, function() Be.pas(w.x, w.y, a, 19, 2.1, .9, sila(w, 24, 29), w, function() if i == 0 then G.dzwiek("rozbicie", 1.1, .7) G.dzwiek("wielkie", .8, .9) G.wstrzas(8) end for j = 0, 4 do local r = 5.4 + j * 2.9 table.insert(poc, { typ = "a4pkolec", x = w.x + u * r, y = w.y + v * r, z = 0, t = 0, dl = .55, stoi = true, kto = w }) sypnij(w.x + u * r, w.y + v * r, 1.4, 4, SKAL, 7) end end, { od = 3 }) end)
			end
		end
		obrot(w, G.cel(w, dx, dy), 90 * dt)
		if w.t > 6.6 then okno(w, 1.3) end
	end
	-- MRUCZENIE: fale z przerwą, która wędruje dookoła
	function S.a4pmrucz(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.a, q.kr = true, 0, G.kat(dx, dy), los(0, 1) < .5 and 1 or -1 G.dzwiek("g_brzuch", 1.4, .5) H.krzyk("PURRRRRR", "run with the gap", cJ) end
		local n, co = ({ 5, 6, 7 })[fa], ({ 1.05, .95, .85 })[fa]
		if q.ile < n and w.t > .7 + q.ile * co then q.ile += 1 Be.fala(w.x, w.y, 3.2, 19.5, 8, sila(w, 19, 24), w, { rot = (q.a + 180) % 360, luk = 146 }) q.a += q.kr * los(34, 62) if los(0, 1) < .3 then q.kr = -q.kr end G.dzwiek("g_brzuch", 1, .5 + q.ile * .04) G.dzwiek("wielkie", .5, .6) G.wstrzas(7) end
		if w.t > .7 + n * co + 1 then okno(w, 1.6) end
	end
	-- KŁACZEK (od 66 %): spada, rozpada się na trzy, a każdy z nich na trzy następne
	local MNIE = { { "a4pklaka", 2.9, .98 }, { "a4pklakb", 2.1, .8 }, { "a4pklakc", 1.4, .7 } }
	local function klak(w, X, Y, st, a0, X0, Y0)
		local m = MNIE[st]
		bomba(w, m[1], X, Y, m[2], m[3], sila(w, 27 - st * 4, 33 - st * 5), function(x, y)
			sypnij(x, y, 2 - st * .4, 14 - st * 3, st == 1 and LAWA or SKAL, 7) G.dzwiek("g_p5klep", 1 - st * .2, .5 + st * .2) G.wstrzas(7 - st * 2)
			if st < 3 then for i = 0, 2 do local u, v = G.kier(a0 + i * 120) local r = st == 1 and 5.4 or 3.1 klak(w, x + u * r, y + v * r, st + 1, a0 + 60 + los(-20, 20), x, y) end end
		end, X0, Y0)
	end
	function S.a4pklak(w, dt, dx, dy, d, q, fa)
		local n = fa == 3 and 3 or 2
		if not w.bum then w.bum, q.ile = true, 0 G.dzwiek("g_brzuch", 1, 1.4) if not q.klakW then q.klakW = true H.krzyk("HAIRBALL!", "a thousand years in the making", cR) end end
		if w.t < .9 then obrot(w, G.cel(w, dx, dy), 200 * dt) end
		if q.ile < n and w.t > 1.05 + q.ile * 1.7 then q.ile += 1 G.dzwiek("g_slina", 1.2, .6) G.dzwiek("rzut", .9, .6) local X, Y = naArenie(w, w.x + dx + G.zx(w, .7), w.y + dy + G.zy(w, .7), 16) if (X - w.x) ^ 2 + (Y - w.y) ^ 2 < 36 then local u, v = G.kier(G.kat(dx, dy)) X, Y = w.x + u * 6, w.y + v * 6 end klak(w, X, Y, 1, los(0, 120)) end
		if w.t > 1.05 + (n - 1) * 1.7 + 2.7 then okno(w, 1.9) end
	end
	-- UGNIATANIE CIASTA (od 33 %): lewa, prawa, lewa, prawa, coraz szybciej
	function S.a4pbis(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.kro = true, 0, .8 G.dzwiek("g_brzuch", 1.2, .7) H.krzyk("MAKING BISCUITS!", "you are the dough", cJ) end
		obrot(w, G.cel(w, dx, dy), 120 * dt) q.kro -= dt
		if q.kro <= 0 and q.ile < 10 then
			q.ile += 1 q.kro = max(.44, .84 - q.ile * .05) local s = q.ile % 2 == 0 and 1 or -1 local e = max(.1, d) local a = G.kat(dx, dy) local dl = .82
			local X, Y = naArenie(w, w.x + dx + G.zx(w, .55) - dy / e * s * 1.3, w.y + dy + G.zy(w, .55) + dx / e * s * 1.3, 17) local dm = sila(w, 23, 28)
			table.insert(poc, { typ = "a4plapa", X0 = X, Y0 = Y, X = X, Y = Y, x = X, y = Y, z = 15, spad = 15, t = 0, dl = dl, kto = w })
			Be.strefa(X, Y, 2.3, dl, dm, w, function(x, y) G.dzwiek("wielkie", .8, .8) G.dzwiek("g_p5klep", .8, .6) G.wstrzas(6) sypnij(x, y, 2, 14, SKAL, 7) table.insert(poc, { typ = "a4plapa", x = x, y = y, z = 0, t = 0, dl = .3, stoi = true, kto = w }) end)
			for i = -1, 1 do local u, v = G.kier(a + i * 36) Be.strefa(X + u * 3, Y + v * 3, .95, dl, dm, w) end
		end
		if q.ile >= 10 and q.kro < -.9 then okno(w, 2.2) end
	end
	-- OGON: gdy ktoś długo siedzi mu w futrze, zmiata wszystko dookoła
	function S.a4pogon(w, dt, dx, dy, d, q)
		if not w.bum then w.bum = 1 G.dzwiek("g_lopot", 1, .5) local s = los(0, 1) < .5 and 1 or -1 for i = 0, 9 do local a = w.rot + 180 + s * i * 36 Be.stozek(w.x, w.y, a, 19, 7.8, .75 + i * .075, sila(w, 22, 27), w, function(x, y) local u, v = G.kier(a) sypnij(x + u * 6, y + v * 6, 1.2, 5, SKAL, 7) if i % 3 == 0 then G.dzwiek("ciecie1", .8, .5) G.wstrzas(3) end end, { od = 2.6 }) end end
		if w.t > 1.9 then wolny(w, .4) end
	end
	function S.a4pprzest(w, dt, dx, dy, d, q)
		if not w.bum then w.bum, w.pod, w.z, q.nr, q.sp, q.ile = true, true, 0, 1, 0, 0 zawory(w, true) T.sprzataj(w, nil, true) Be.ciag(w.x, w.y, 14, -11, .8, w) end
		obrot(w, 45, 200 * dt)
		if q.ile < 5 and w.t > .2 + q.ile * .32 then q.ile += 1 G.dzwiek("g_smok", 1, .5 + q.ile * .06) G.dzwiek("wielkie", .8, .6) G.wstrzas(4 + q.ile * 1.6) G.krag(w.x, w.y, 4 + q.ile * 3, .5, cR) sypnij(w.x, w.y, 4, 18, LAWA, 11) end
		if w.t > 2 then w.pod = nil wolny(w, .25) end
	end
	local POPIS = { { "a4pcisn", "a4prz", "a4pmrucz" }, { "a4pklak", "a4pcisn", "a4pmrucz", "a4prz" }, { "a4pbis", "a4pcisn", "a4pklak", "a4prz", "a4pbis", "a4pmrucz" } }
	RU.a4popo = T.petla(S, POPIS, "a4pzamach", function(w, dt, dx, dy, d) obrot(w, G.cel(w, dx, dy), 130 * dt) w.stan = "stoi" end)
	function RU.a4komin(w, dt) w.kx, w.ky = 0, 0 w.t += dt end
	B.zawory = zawory
end
function B.zginal(w) if w.typ == "a4popo" and B.zawory then B.zawory(w, true) end end

local FR = { a4pbomba = function(p) return floor(p.t * 12) % 8 end, a4piskra = function(p) return floor(p.t * 16) % 8 end, a4plapa = function() return 0 end, a4pskor = function(p) local o = p.dl - p.t return p.t < 1.1 and 0 or p.t < 1.6 and 1 or o < .45 and 4 or o < .9 and 3 or 2 end, a4pkolec = function(p) return min(7, floor(p.t / p.dl * 8)) end, a4pdech = function(p) return floor(p.t * 7) % 4 end }
for _, k in { "a", "b", "c" } do FR["a4pklak" .. k] = function(p) return floor(p.t * 13) % 8 end end
M.POC.a4pdech = function(f) return M.komin(2, f) end
M.POC.a4piskra = require(script.Parent.Azt4m).POC.a4plwo
function B.krok(dt) for _, p in Be_.poc do if FR[p.typ] then p.fr = FR[p.typ] end end end
function B.podloga(ekran)
	-- para jest schronieniem tylko w czasie erupcji, ale widać ją od razu
	for _, p in Be_.poc do if p.typ == "a4pdech" then local X, Y = ekran(p.x, p.y) O.krag(X, Y, 2.4, 0, cW) end end
	local w = H.szukaj(G_, "a4popo")
	-- strzałki do zaworów, które jeszcze gwiżdżą
	if w and w.stan == "a4pcisn" then for _, v in G_.wrogowie do if v.typ == "a4komin" and v.hp > 0 then local X, Y = ekran(v.x, v.y) O.krag(X, Y, 1.8 + sin(w.t * 6) * .25, 0, cJ) end end end
end

-- ---------- scenki ----------
-- Zwykła zielona góra z dymkiem. Drży. Otwiera jedno oko, potem drugie, ziewa na pół areny i dopiero wtedy widać, że to kot.
B.SCENKI.a4popo = { dl = 6.4, im = 4.2, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.rot, w.fazaB, w.wol, w.stan = w.dx, w.dy, 0, 45, 1, nil, "scena"
	if t < 1.6 then w.an, w.fr = "spi", floor(t * 2) % 4 if N.raz("chr" .. floor(t / .8)) then G.dzwiek("g_brzuch", 1, .5) end if t > .9 then w.x += sin(t * 70) * .05 if N.raz("t" .. floor(t / .16)) then G.wstrzas(3) N.pyl(w.x, w.y, 4, 5, SKAL, 4) end end
	elseif t < 2.3 then w.an, w.fr = "stoi", 0 if N.raz("oko") then G.dzwiek("g_kamien", 1.2, .6) G.wstrzas(5) N.pyl(w.x, w.y, 4, 24, { PAL.a4kak, PAL.a4kakj, BA, PO }, 7, 3) end
	elseif t < 3.7 then w.an, w.fr = "pada", t < 2.6 and 0 or 1 if N.raz("ziew") then G.dzwiek("g_lew", 1.2, .5) end
	elseif t < 5.4 then w.an, w.fr = t < 4 and "prezy" or "erup", floor(t * 9) % 2 if t > 4 and N.raz("bum") then G.dzwiek("g_smok", 1.4, .5) G.dzwiek("wielkie", 1.2, .6) G.wstrzas(13) G.krag(w.x, w.y, 9, .7, cA) G.krag(w.x, w.y, 6, .5, cJ) end if t > 4 and N.raz("la" .. floor(t / .1)) then N.pyl(w.x, w.y, 2.4, 7, LAWA, 9, 6) end
	else w.an, w.fr = "stoi", floor(t * 3) % 4 end
end }
-- Koniec: w kraterze gaśnie, kot ziewa, zwija się i znowu jest górą. Zakwita i cicho zapada się w ziemię, żeby spać dalej.
B.SMIERC.a4popo = { dl = 7.6, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45
	if t < .5 then w.an, w.fr = "kicha", 0 if N.raz("w") then G.dzwiek("g_wdech", 1, .7) end
	elseif t < 1.2 then w.an, w.fr = "kicha", 1 if N.raz("psik") then G.dzwiek("g_pop", 1, .8) N.pyl(w.x + 3, w.y - 3, 1, 10, PARA, 4, 1) G.wstrzas(4) end
	elseif t < 2 then w.an, w.fr = "kicha", 2
	elseif t < 3.4 then w.an, w.fr = "pada", t < 2.3 and 0 or 1 if N.raz("ziew") then G.dzwiek("g_lew", 1, .6) end
	else
		w.an, w.fr = "pada", t < 4.2 and 2 or t < 5 and 3 or 4 if N.raz("leg") then G.dzwiek("wielkie", .8, .6) G.wstrzas(6) N.pyl(w.x, w.y, 4, 26, SKAL, 6) end
		if t > 4.2 and N.raz("k" .. w.fr) then G.dzwiek("g_liscie", 1, 1.3) N.pyl(w.x, w.y, 4, 16, { PAL.aztroz, PAL.aztkuk, PAL.papier, PAL.a4kakj }, 5, 4) end if N.raz("chr" .. floor(t / .9)) then G.dzwiek("g_brzuch", .8, .5) end
		if t > 6.1 then local e = (t - 6.1) / 1.5 w.z = -8.4 * e * e if N.raz("z" .. floor(t / .12)) then G.wstrzas(3) G.dzwiek("grzeb", .4, .6) N.pyl(w.x, w.y, 4.4, 6, SKAL, 4) end end
	end
end }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t
	if st == "scena" then return w.an or "stoi", w.fr or 0 elseif st == "ryczy" or st == "a4pprzest" then return "ryk", floor(czas * 8) % 2
	elseif st == "a4pzamach" then local c = w.co or 0 if c == 2 then return "obie", t < .74 and 0 or t < 1.1 and 1 or 2 end return c == 0 and "lapaL" or "lapaP", t < .62 and 0 or t < .84 and 1 or 2
	elseif st == "a4pcisn" then return cisn(w) > .55 and "prezy" or "mruczy", floor(czas * (cisn(w) > .55 and 11 or 6)) % 2
	elseif st == "a4perup" then return t < .7 and "prezy" or "erup", floor(czas * 10) % 2
	elseif st == "a4pkicha" then return "kicha", t < .95 and 0 or t < 1.2 and 1 or 2
	elseif st == "a4prz" then return t < 1.4 and "obie" or "stoi", t < .3 and 0 or t < 1.4 and 1 or floor(czas * 3) % 4
	elseif st == "a4pmrucz" then return "mruczy", floor(czas * 14) % 2
	elseif st == "a4pklak" then local c = t < 1.05 and t or .55 + (t - 1.05) % 1.7 if t > 1.05 + 3.8 then c = .7 end return "klak", c < .5 and 0 or (t > 1.05 and c < .85 or t <= 1.05 and false) and 2 or 1
	elseif st == "a4pbis" then return "ugniata", floor(t * 2.6) % 2
	elseif st == "a4pogon" then return "prezy", floor(czas * 6) % 2
	elseif st == "a4pokno" or st == "oglusz" then return "okno", floor(t * 5) % 4 end
	return "stoi", floor(czas * 3) % 4
end
function B.rysuj(w, duszek, czas, r)
	if w.typ == "a4komin" then local b = H.szukaj(G_, "a4popo") local s = b and cisn(b) > .45 and 1 or 0 return duszek(`a4pkom{s}{floor(czas * 8) % 2}`, M.komin, s, floor(czas * 8) % 2) end
	local an, f = B.poza(w, czas) r = floor((r + 1) / 2) % 8 * 2
	if w.kona and w.z < -8 then return nil end
	local c = G_ and floor(cisn(w) * 4 + .3) or 0 if an == "okno" or an == "pada" or an == "spi" then c = 0 elseif an == "erup" then c = 4 end
	return duszek(`a4p{an}{r}/{f}/{c}`, M.popo, r * 22.5, an, f, c)
end
function B.zadania(d)
	for r = 0, 14, 2 do
		for an, n in { stoi = 4, lapaL = 3, lapaP = 3, obie = 3, ugniata = 2, mruczy = 2, prezy = 2, ryk = 2, erup = 2, kicha = 3, klak = 3, okno = 4 } do
			for f = 0, n - 1 do local od, za = 1, 2 if an == "okno" then od, za = 0, 0 elseif an == "erup" then od, za = 4, 4 elseif an == "prezy" then od, za = 2, 4 elseif an == "mruczy" then od, za = 0, 2 elseif an == "ugniata" or an == "klak" then za = 2 od = an == "ugniata" and 2 or 1 end
				for c = od, za do d(`a4p{an}{r}/{f}/{c}`, M.popo, r * 22.5, an, f, c) end end
		end
	end
	for f = 0, 4 do d(`a4ppada2/{f}/0`, M.popo, 45, "pada", f, 0) end for f = 0, 3 do d(`a4pspi2/{f}/0`, M.popo, 45, "spi", f, 0) end
	for s = 0, 1 do for f = 0, 1 do d(`a4pkom{s}{f}`, M.komin, s, f) end end
	for k, n in { a4pbomba = 8, a4piskra = 8, a4pklaka = 8, a4pklakb = 8, a4pklakc = 8, a4plapa = 1, a4pskor = 5, a4pkolec = 8, a4pdech = 4 } do for f = 0, n - 1 do d("be" .. k .. f, M.POC[k], f) end end
end
return B
