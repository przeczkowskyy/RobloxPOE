--!native
--!optimize 2
-- Łup na ziemi: wypada z przeciwnika albo z plecaka i świeci słupem w kolorze rzadkości. Podnosi się go tylko kliknięciem w tabliczkę z nazwą; rzecz leci wtedy łukiem do plecaka.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Rz, Po, Um = require(script.Parent.Rzeczy), require(script.Parent.Postac), require(script.Parent.Umiejetnosci)
local Qu = require(script.Parent.Questy)
local Lu = { lista = {} }
local floor, sin, cos, abs, min, max, pi = math.floor, math.sin, math.cos, math.abs, math.min, math.max, math.pi
local g = Random.new()
local G, kot = nil, nil -- kot, zajete, rusz, kostka, krag, dzwiek, nagroda, wstrzas, dotyk, cel (dokąd leci rzecz), wpadlo (doleciała)
local c = O.c
function Lu.start(x) G = x kot = x.kot end

-- według rzadkości (numery jak w Rz.JAK): sz = połowa szerokości słupa, h = jego wysokość, barwy jasna i pełna, dz = dźwięk spadania, il = iskry
local J = {
	{ sz = 2, h = 46, a = PAL.papier, b = PAL.krem, dz = "lup1", il = 0 },
	{ sz = 4, h = 96, a = PAL.niebj, b = PAL.rzad2, dz = "lup2", il = 6 },
	{ sz = 5, h = 146, a = PAL.fioletj, b = PAL.rzad3, dz = "lup3", il = 12 },
	{ sz = 8, h = 220, a = PAL.blyskj, b = PAL.rzad4, dz = "lup4", il = 26 },
	{ sz = 4, h = 96, a = PAL.wodaj, b = PAL.rzad5, dz = "lup2", il = 6 },
	{ sz = 3, h = 60, a = PAL.papier, b = PAL.stal, dz = "lup1", il = 0 },
	{ sz = 8, h = 200, a = PAL.papier, b = PAL.zloto, dz = "lup4", il = 26, tecza = true },
	{ sz = 6, h = 160, a = PAL.chaosj, b = PAL.chaos, dz = "lup3", il = 14 },
}
for i = 9, #Rz.JAK do J[i] = { sz = 6, h = 160, a = Rz.JAK[i].c, b = Rz.JAK[i].ram, dz = "lup3", il = 14 } end -- włóczki stylów
J[Rz.UNI] = { sz = 10, h = 260, a = PAL.unikj, b = PAL.unik, dz = "lup4", il = 34 } -- unikat: najgrubszy i najwyższy słup
for _, q in J do q.ca, q.cb = c(q.a), c(q.b) end
local TEC = {} for i, k in Rz.TECZA do TEC[i] = c(k) end
local JAKC = {} for i, q in Rz.JAK do JAKC[i] = c(q.c) end
local cRE = c(PAL.czer)

-- rzut = gracz wyrzuca z ekwipunku; dx, dy = w którą stronę (bez tego losowo)
function Lu.upusc(it, x, y, rzut, dx, dy)
	if #Lu.lista >= 40 then
		-- za dużo rzeczy na ziemi: znika najstarsza z najmniej cennych
		local k = 1
		for i, l in Lu.lista do if J[l.it.jak].sz < J[Lu.lista[k].it.jak].sz then k = i end end
		table.remove(Lu.lista, k)
	end
	local a = dx and math.atan2(dy, dx) + g:NextNumber(-.2, .2) or g:NextNumber(0, 2 * pi)
	local v = rzut and (dx and 5.5 or 2.5) or 3.5
	table.insert(Lu.lista, { it = it, x = x, y = y, z = 1, vx = cos(a) * v, vy = sin(a) * v, vz = 7, t = 0, rzut = rzut, faza = g:NextNumber(0, 6) })
end
local function nazwa(it) return it.ile and it.ile > 1 and `{Rz.nazwa(it)} x{it.ile}` or Rz.nazwa(it) end
-- jak długo rzecz leży, zanim zniknie: zwykłe dwie minuty, cenniejsze dłużej
local function trwa(it) local n = it.jak return (n == 1 or n == 6) and 120 or (n == 2 or n == 5) and 240 or 420 end
local function pelno(it) G.nagroda(it.tom and "TOME SHELF FULL" or "BAG FULL", kot.x, kot.y, 3.6, cRE, 2, 0) G.dzwiek("nie") end
local loty = {} -- rzeczy w drodze do plecaka
Lu.wzial = false -- czy gracz podniósł już cokolwiek (do tego czasu przy łupie jest podpowiedź)
-- bierze łup: rzecz od razu ma swoje miejsce, ale na ekranie dopiero do niego leci (it.leci = jeszcze jej tam nie widać)
local function bierz(l)
	local it = l.it
	local t, przed = nazwa(it), it.ile
	local jest
	if it.tom then jest = Um.znajdz(it.tom) else jest = Po.dodaj(it) end
	if jest or przed and it.ile < przed then
		if not jest then t = `{Rz.nazwa(it)} x{przed - it.ile}` end -- na stos weszła tylko część
		local q = J[it.jak]
		if it.tom then Um.wLocie += 1 elseif jest and (not przed or it.ile > 0) then it.leci = true end
		table.insert(loty, { it = it, swoje = l.rzut, jak = it.jak, ik = Rz.ikona(it), t = 0, nap = t, x = l.x, y = l.y, tw = l.tw, th = l.th, tx = l.tx, ty = l.ty, dx = l.ex, dy = l.ey })
		G.dzwiek("rzut", .55, 1.35)
		for n = 1, 6 + q.il // 2 do G.kostka(l.x, l.y, .4, q.tecza and Rz.TECZA[n % 5 + 1] or n % 2 == 0 and q.a or q.b, 3, .2) end
		G.krag(l.x, l.y, .9, .25, q.cb, true)
		Lu.wzial = true
	end
	if not jest then pelno(it) end
	return jest
end

-- ---------- dojście do klikniętego łupu ----------
-- fala rozchodzi się od łupu po wolnych polach planszy (pole = pół klocka); każde pamięta, ile kroków dzieli je od celu
local N = 340
local SAS = { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 }, { 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 } }
local function pole(x, y) return floor((x + 85) * 2), floor((y + 85) * 2) end
local function zaj(i, j)
	if i < 0 or j < 0 or i >= N or j >= N then return true end
	local v = buffer.readu8(O.kolizje, j * N + i)
	return v > 0 and not (v == 4 and kot.przez) -- 4 = krata sali bossa: do środka wolno, na zewnątrz nie
end
local function trasa(tx, ty)
	local a, b = pole(tx, ty)
	local k, l = pole(kot.x, kot.y)
	local i0, j0 = max(0, min(a, k) - 30), max(0, min(b, l) - 30)
	local w, h = min(N - 1, max(a, k) + 30) - i0 + 1, min(N - 1, max(b, l) + 30) - j0 + 1
	local od = buffer.create(w * h * 2)
	local kol, n, cel = { (b - j0) * w + a - i0 }, 1, (l - j0) * w + k - i0
	buffer.writeu16(od, kol[1] * 2, 1)
	while kol[n] do
		local p = kol[n]
		if p == cel then return { od = od, w = w, h = h, i0 = i0, j0 = j0 } end
		n += 1
		local i, j, o = p % w, p // w, buffer.readu16(od, p * 2)
		for q = 1, 8 do
			local s = SAS[q]
			local x, y = i + s[1], j + s[2]
			if x >= 0 and y >= 0 and x < w and y < h then
				local r = y * w + x
				if buffer.readu16(od, r * 2) == 0 and not zaj(x + i0, y + j0) and (q < 5 or not zaj(i + i0, y + j0) and not zaj(x + i0, j + j0)) then buffer.writeu16(od, r * 2, o + 1) table.insert(kol, r) end
			end
		end
	end
	return nil
end
local function prosto(x, y)
	local dx, dy = x - kot.x, y - kot.y
	local n = math.ceil(math.sqrt(dx * dx + dy * dy) / .35)
	for i = 1, n do if G.zajete(kot.x + dx * i / n, kot.y + dy * i / n, kot.przez) then return false end end
	return true
end
local ide = nil
function Lu.stoj() ide = nil end
function Lu.cel() return ide and ide.l end
-- dojście do kogoś albo czegoś na planszy: x, y = dokąd, zas = jak blisko, gdy = co zrobić na miejscu
function Lu.dojdz(o)
	local pr = prosto(o.x, o.y)
	local tr = not pr and trasa(o.x, o.y) or nil
	if not pr and not tr then G.dzwiek("nie") G.nagroda("CAN'T REACH", kot.x, kot.y, 3.6, JAKC[1], 2, 0) return end
	ide = { l = o, tr = tr, t = 0, nd = 1e9, st = 0 }
	G.dzwiek("klik", .7)
end
-- kliknięta tabliczka: z bliska rzecz od razu leci do plecaka, z daleka kotek najpierw podchodzi
function Lu.idz(l)
	local it = l.it
	if it.tom and #Um.tomy >= Um.ILE or not it.tom and not Po.zmiesci(it) then ide = nil l.nie = G.czas() pelno(it) return end
	local d = (l.x - kot.x) ^ 2 + (l.y - kot.y) ^ 2
	if d < 16 then
		if bierz(l) then local i = table.find(Lu.lista, l) if i then table.remove(Lu.lista, i) end end
		ide = nil
		return
	end
	local tr = not prosto(l.x, l.y) and trasa(l.x, l.y) or nil
	if not tr and not prosto(l.x, l.y) then G.dzwiek("nie") G.nagroda("CAN'T REACH", kot.x, kot.y, 3.6, JAKC[1], 2, 0) return end
	ide = { l = l, tr = tr, t = 0, nd = 1e9, st = 0 }
	G.dzwiek("klik", .7)
end
-- w którą stronę iść (kierunek na planszy) albo nic
function Lu.kierunek(dt)
	if not ide then return nil end
	local l = ide.l
	if not l.gdy and not table.find(Lu.lista, l) then ide = nil return nil end
	local dx, dy = l.x - kot.x, l.y - kot.y
	local d = math.sqrt(dx * dx + dy * dy)
	if l.gdy and d < l.zas then ide = nil l.gdy() return nil end
	if not l.gdy and d < 2.6 then
		if bierz(l) then table.remove(Lu.lista, table.find(Lu.lista, l)) end
		ide = nil
		return nil
	end
	-- stoi w miejscu dłużej niż chwilę: rezygnuje
	ide.t += dt ide.st += dt
	if d < ide.nd - .3 then ide.nd, ide.st = d, 0 end
	if ide.st > (ide.tr and 4 or 1) or ide.t > 12 then ide = nil return nil end
	local tr = ide.tr
	if tr and not prosto(l.x, l.y) then
		local i, j = pole(kot.x, kot.y)
		i -= tr.i0 j -= tr.j0
		if i < 0 or j < 0 or i >= tr.w or j >= tr.h or buffer.readu16(tr.od, (j * tr.w + i) * 2) == 0 then
			ide.tr = trasa(l.x, l.y) -- odepchnięty poza zbadany teren
			if not ide.tr then ide = nil end
			return nil
		end
		for _ = 1, 4 do
			local naj, a, b = buffer.readu16(tr.od, (j * tr.w + i) * 2), nil, nil
			for q = 1, 8 do
				local x, y = i + SAS[q][1], j + SAS[q][2]
				if x >= 0 and y >= 0 and x < tr.w and y < tr.h then
					local o = buffer.readu16(tr.od, (y * tr.w + x) * 2)
					if o > 0 and o < naj and (q < 5 or not zaj(i + tr.i0, y + tr.j0) and not zaj(x + tr.i0, j + tr.j0)) then naj, a, b = o, x, y end
				end
			end
			if not a then break end
			i, j = a, b
		end
		dx, dy = (i + tr.i0 + .5) / 2 - 85 - kot.x, (j + tr.j0 + .5) / 2 - 85 - kot.y
		d = max(.01, math.sqrt(dx * dx + dy * dy))
	end
	return dx / d, dy / d
end

-- ---------- upływ czasu ----------
function Lu.krok(dt)
	for i = #Lu.lista, 1, -1 do
		local l = Lu.lista[i]
		local q = J[l.it.jak]
		l.t += dt l.vz -= 24 * dt l.z = max(0, l.z + l.vz * dt)
		if l.z == 0 then
			if not l.lezy then
				-- pierwsze dotknięcie ziemi: dźwięk, krąg i iskry tym bogatsze, im rzadsza rzecz
				l.lezy = l.t
				local d = math.sqrt((l.x - kot.x) ^ 2 + (l.y - kot.y) ^ 2)
				if d < 26 then G.dzwiek(q.dz, (l.rzut and .45 or 1) * (1 - d / 34), 1, .06) end
				if q.il > 0 and not l.rzut then
					G.krag(l.x, l.y, 1 + q.sz * .3, .45, q.cb, true) if q.il > 20 then G.krag(l.x, l.y, 1.4, .3, R.PAP, true) G.wstrzas(3) end
					for n = 1, q.il do G.kostka(l.x, l.y, .3, q.tecza and Rz.TECZA[n % 5 + 1] or n % 3 == 0 and PAL.papier or n % 2 == 0 and q.a or q.b, 3 + q.sz * .5, .2) end
				end
			end
			if l.vz < -3 then l.vz *= -.35 end
		end
		if l.t < .5 then G.rusz(l, l.vx * dt, l.vy * dt) end
		-- z najrzadszych co chwilę ulatuje iskra
		if l.lezy and q.sz > 5 and g:NextNumber() < dt * 5 then G.kostka(l.x + g:NextNumber(-.5, .5), l.y + g:NextNumber(-.5, .5), .4, q.tecza and Rz.TECZA[g:NextInteger(1, 5)] or g:NextInteger(0, 1) == 1 and q.a or q.b, .8, .16) end
		if l.t > trwa(l.it) then table.remove(Lu.lista, i) end
	end
end

-- ---------- rysowanie ----------
function Lu.duszki(dodaj, czas)
	for _, l in Lu.lista do
		if trwa(l.it) - l.t < 6 and l.t % .4 < .14 then continue end -- miga, zanim zniknie
		local fala = J[l.it.jak].sz > 3 and l.lezy and .16 + .1 * sin(czas * 3 + l.faza) or 0 -- cenniejsze rzeczy unoszą się nad ziemią
		dodaj(Rz.naZiemi(l.it, floor(czas * 5 + l.faza) % 2), l, l.z + fala)
	end
end
-- krąg pod rzadszą rzeczą, rysowany przed postaciami
function Lu.podloga(ekran, czas)
	for _, l in Lu.lista do
		local q = J[l.it.jak]
		if l.lezy and q.il > 0 then local X, Y = ekran(l.x, l.y) O.pierscien(X, Y, .55 + q.sz * .09 + .06 * sin(czas * 4 + l.faza), q.sz > 3 and .7 or 0, q.tecza and TEC[floor(czas * 6) % 5 + 1] or q.cb) end
	end
end
function Lu.slupy(ekran, czas)
	for _, l in Lu.lista do
		if l.lezy then
			local q = J[l.it.jak]
			local X, Y = ekran(l.x, l.y)
			local e = l.t - l.lezy
			local h = q.h * (1 - (1 - min(1, e * 3)) ^ 3) + (e < .5 and sin(e * 2 * pi) * q.h * .15 or 0)
			local w = q.sz + (e < .25 and floor((.25 - e) * 16) or floor(sin(czas * 5 + l.faza) * .8 + .5))
			O.slup(X, Y - 2, w, floor(h), q.ca, q.tecza and TEC[floor(czas * 6 + l.faza) % 5 + 1] or q.cb, czas + l.faza)
		end
	end
end
-- tabliczki z nazwami: nie zasłaniają się nawzajem, tylko układają jedna nad drugą; mx, my = mysz (albo nic), zaj = zajęte prostokąty { tx, ty, tw, th }
function Lu.tabliczki(ekran, czas, mx, my, zaj)
	local w = {}
	for _, l in Lu.lista do
		l.tw = nil
		if l.t > .45 then
			local X, Y = ekran(l.x, l.y)
			X -= O.cx Y -= O.cy
			l.ex, l.ey = X, Y
			if X > -60 and X < O.FW + 60 and Y > -30 and Y < O.FH + 40 then
				if not l.nap or l.napI ~= l.it.ile then l.napI, l.nap = l.it.ile, nazwa(l.it) l.sz, l.wy = O.wymLup(l.nap, l.it.jak) end
				l.tw, l.th = l.sz, l.wy
				l.tx, l.ty = X - l.tw // 2, Y - 34 - l.th + 9
				table.insert(w, l)
			end
		end
	end
	table.sort(w, function(a, b) if a.ty ~= b.ty then return a.ty > b.ty end return a.faza < b.faza end)
	for _, l in w do
		local proby = 0
		while proby < 30 do
			local kol
			for _, q in zaj do if l.tx < q.tx + q.tw + 2 and q.tx < l.tx + l.tw + 2 and l.ty < q.ty + q.th + 2 and q.ty < l.ty + l.th + 2 then kol = q break end end
			if not kol then break end
			l.ty = kol.ty - l.th - 2 proby += 1
		end
		table.insert(zaj, l)
	end
	local nad = mx and Lu.pod(mx, my, 1)
	local naj, best = 100, nil
	for _, l in w do
		-- brak miejsca w plecaku: kliknięta tabliczka kręci się na boki
		local dr = l.nie and czas - l.nie < .35 and floor(sin((czas - l.nie) * 50) * 4) or 0
		O.tabLup(l.nap, l.it.jak, l.tx + dr, l.ty, czas, l == nad or ide ~= nil and l == ide.l)
		local d = (l.x - kot.x) ^ 2 + (l.y - kot.y) ^ 2
		if d < naj then naj, best = d, l end
	end
	if best and not Lu.wzial then
		-- pierwszy łup w grze: strzałka i podpowiedź nad najwyższą tabliczką w tym miejscu
		for _, l in w do if l.ty < best.ty and l.tx < best.tx + best.tw and best.tx < l.tx + l.tw then best = l end end
		local t = G.dotyk and "TAP THE NAME" or "CLICK THE NAME"
		local sz = O.dlN(t, 2)
		local x, gy = best.tx + best.tw // 2, best.ty
		for _ = 1, 4 do for _, q in zaj do if q ~= best and x - sz // 2 < q.tx + q.tw and q.tx < x + sz // 2 and gy - 46 < q.ty + q.th and q.ty < gy then gy = q.ty end end end -- nad cudzymi napisami
		local y = gy - 7 - floor(abs(sin(czas * 5)) * 5)
		for q = 0, 1 do local k, o = q == 0 and R.INK or JAKC[4], 2 - 2 * q O.pkt(x - 2 - o, y - 14 - o, 5 + 2 * o, 8 + 2 * o, k) for i = 0, 6 do O.pkt(x - 6 + i - o, y - 7 + i, 13 - 2 * i + 2 * o, 1 + o, k) end end
		O.napisSr(t, x, y - 28, JAKC[4], 2)
	end
	return nad
end
-- ---------- lot do plecaka ----------
local HOP = .2 -- tyle trwa podskok znad ziemi
local function w4(p, a, b, d) local r = 1 - p return r * r * a + 2 * r * p * b + p * p * d end
local function doszlo(l)
	local q = J[l.jak]
	if l.it.tom then Um.wLocie -= 1 Um.wersja += 1 elseif l.it.leci then l.it.leci = nil Po.wersja += 1 end
	G.dzwiek("wez")
	if q.il > 0 then G.dzwiek(q.dz, .4, 1.3) end
	G.wpadlo(l.it, l.nap, l.jak)
	if not l.swoje then Qu.zdarzenie("lup") end -- wyrzucone i podniesione z powrotem się nie liczy
end
-- przejście do innego miejsca: co było w locie, od razu jest w plecaku
function Lu.dokoncz() for _, l in loty do doszlo(l) end table.clear(loty) end
function Lu.lot(ekran, dt, czas)
	for i = #loty, 1, -1 do
		local l = loty[i]
		local q = J[l.jak]
		l.t += dt
		local X, Y = ekran(l.x, l.y)
		X -= O.cx Y -= O.cy + 8
		local x1, y1 = G.cel(l.it)
		if l.t < .1 and l.tw then
			-- tabliczka błyska i składa się w kreskę
			local h = max(2, floor(l.th * (1 - l.t / .1)))
			O.pkt(l.tx, l.ty + (l.th - h) // 2, l.tw, h, R.PAP)
		end
		if l.t < HOP then
			local u = l.t / HOP
			local y = Y - floor(sin(u * pi / 2) * 36)
			O.ikonaSr(l.ik, X, y, u < .5 and R.PAP or nil)
		else
			l.dl = l.dl or math.clamp(math.sqrt((x1 - X) ^ 2 + (y1 - Y) ^ 2) / 1150, .34, .58)
			local p = min(1, (l.t - HOP) / l.dl)
			local y0 = Y - 36
			local xs, ys = X + (x1 - X) * .25, min(y0, y1) - 46
			local function gdzie(u) u = u ^ 1.9 return floor(w4(u, X, xs, x1)), floor(w4(u, y0, ys, y1)) end
			-- ogon z iskier: im rzadsza rzecz, tym dłuższy
			local n = q.il > 20 and 9 or q.il > 0 and 7 or 4
			for j = n, 1, -1 do
				local u = p - j * .045
				if u > 0 then
					local x, y = gdzie(u)
					local k = q.tecza and TEC[(j + floor(czas * 14)) % 5 + 1] or j % 2 == 0 and q.ca or q.cb
					O.gwiazdka(x + (j * 7 + floor(czas * 30)) % 7 - 3, y + (j * 5 + floor(czas * 24)) % 7 - 3, max(1, (q.il > 0 and 5 or 3) - j // 2), k)
				end
			end
			local x, y = gdzie(p)
			if p > .72 then O.ikonaSk(l.ik, x, y, 1 - (p - .72) / .28 * .5) else O.ikonaSr(l.ik, x, y) end
			if p >= 1 then
				table.remove(loty, i)
				doszlo(l)
			end
		end
	end
end
-- łup, którego tabliczka jest pod punktem ekranu; zapas = margines dla palca
function Lu.pod(x, y, zapas)
	for i = #Lu.lista, 1, -1 do
		local l = Lu.lista[i]
		if l.tw and x >= l.tx - zapas and x < l.tx + l.tw + zapas and y >= l.ty - zapas and y < l.ty + l.th + zapas then return l end
	end
	return nil
end
return Lu
