--!native
--!optimize 2
-- Miasto z boiskiem, poziom 1: boss COLONEL KERNEL, kolba kukurydzy pułkownik.
-- Pomysł, prażenie: wystrzelone ziarna zostają na ziemi. Pułkownik puszcza falę gorąca, pierwsze trafione ziarno się zapala, a od niego po kolei wszystkie w pobliżu. Ziarno można uderzyć, wtedy odlatuje; gdy zapalone pęknie przy nim, wystrzeli mu czubek i siedzi ogłuszony.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Azt1n)
local B = { POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZC, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.krem
local KU, KJ, PR, PRC, LI, LC, LJ, PA, PC, NI, MS = PAL.a3kuk, PAL.a3kukj, PAL.a3pra, PAL.a3prac, PAL.a3lis, PAL.a3lisc, PAL.a3lisj, PAL.a3pap, PAL.a3papc, PAL.a3nie, PAL.a3mas
local kr = Na.kr

-- ---------- pułkownik. an: stoi 4, idzie 4 (defiluje), strzela 2, komenda 2 (0 ręka w lewo, 1 w prawo), maslo 2, zar 2 (tupie laską, czerwony z gorąca), trzesie 4 (pęcznieje), jedzie 1 (na brzuchu), oglusz 2 (bez kapelusza, z prażoną na głowie) ----------
function B.pulk(rot, an, f)
	local o = R.model(rot, 2.55)
	local z, prze, bok, tw, l, p, lb, pb, s, sz, usta, goraco, czapka = 0, 0, 0, 0, 14, 14, 14, 14, 0, 1, 0, false, true
	if an == "stoi" then z, sz = ({ 0, .3, .5, .3 })[f + 1], ({ 1, 1.01, 1.02, 1.01 })[f + 1] elseif an == "idzie" then local q = f / 4 * 2 * pi s, z, bok = sin(q + .4), abs(sin(q)) * .8, cos(q) * 5 l = 14 + s * 40 p = 60 elseif an == "strzela" then l, p, lb, pb, prze, usta = 88, 88, -10, -10, f == 0 and -6 or 5, 1 z = f * .4 elseif an == "komenda" then usta = 2.4 if f == 0 then l, lb = 0, 100 p = 60 else p, pb = 0, 100 l = 60 end bok = f == 0 and -6 or 6 elseif an == "maslo" then l, p, prze, usta = f == 0 and 170 or 50, f == 0 and 170 or 50, f == 0 and -12 or 18, 1.4 elseif an == "zar" then goraco, usta, p, z = true, 2, f == 0 and 130 or 60, f == 0 and .8 or 0 elseif an == "trzesie" then goraco, sz, bok, usta, l, p, lb, pb = true, 1 + f * .035, f % 2 * 8 - 4, 2.6, 0, 0, 70, 70 elseif an == "jedzie" then prze, z, l, p, usta = 78, -.4, 172, 172, 2.6 elseif an == "oglusz" then czapka, prze, bok, l, p, lb, pb = false, 6, f == 0 and 9 or -9, 0, 0, 24, 24 end
	-- buty z cholewami
	if an ~= "jedzie" then for q = -1, 1, 2 do local e = s * q o:m(q * 1.9, -e * 1.8, max(0, e) * 1.2, 2.3, 2.4, 3.2, INK) o:m(q * 1.9, -.9 - e * 1.8, max(0, e) * 1.2, 2.5, 3.6, 1.2, INK) o:m(q * 1.9, -e * 1.8, 2.8 + max(0, e) * 1.2, 2.6, 2.7, .7, ZL) end end
	local b = o:at(0, 0, (an == "jedzie" and .5 or .32) + z * .1, tw, sz, prze, bok)
	-- kolba: rzędy ziaren na okrągło
	local K1, K2 = goraco and PAL.a3tykj or KU, goraco and PAL.a3papj or KJ
	kr(b, 0, 0, 0, 5.6, 1.4, LC) kr(b, 0, 0, 1, 7, 9.4, ZC)
	for w = 0, 5 do for i = 0, 11 do local a = i * pi / 6 + (w % 2) * pi / 12 b:m(cos(a) * 3.2, sin(a) * 3.2, 1.2 + w * 1.6, 1.7, 1.7, 1.45, (i + w) % 3 == 0 and K2 or K1) end end
	kr(b, 0, 0, 10.4, 6, 1.2, K1) kr(b, 0, 0, 11.4, 4.4, .9, K2)
	-- liście jak rozpięty płaszcz, epolety, szarfa z orderami
	for i = 0, 5 do local a = i * 60 + 120 if i < 5 then b:at(sin(math.rad(a)) * .34, -cos(math.rad(a)) * .34, 0, a, 1, -9):m(0, 0, -.8, 3.4, 1, 7.6 - (i == 2 and -1 or 0), i % 2 == 0 and LI or LC) end end
	for q = -1, 1, 2 do b:at(q * .32, -.24, .05, 0, 1, 8, q * 10):m(0, 0, -.8, 1.9, 1, 6, LJ) b:m(q * 4.3, 0, 6.4, 3, 3.6, 1.1, ZL) b:m(q * 4.5, 0, 7.4, 1.8, 2.4, .5, PAL.blyskj) for i = -1, 1 do b:m(q * 5.1, i * 1.2, 5.3, .9, .8, 1.3, ZC) end end
	b:at(0, -.42, .36, 0, 1, 0, 40):m(0, 0, -3.4, 1.3, .5, 6.6, PA) for i = 0, 2 do b:m(1.4 + i * .5 - 1, -4.5, 1.6 + i * 1.2, 1.1, .5, 1.1, ({ ZL, PAL.a3turj, PAP })[i + 1]) end
	-- twarz: krzaczaste brwi i wąs z kukurydzianych nitek
	for q = -1, 1, 2 do if an == "oglusz" then b:at(q * .18, -.44, .82, 0, 1, 0, 45):m(0, 0, -1, .7, .5, 2, INK) b:at(q * .18, -.44, .82, 0, 1, 0, -45):m(0, 0, -1, .7, .5, 2, INK) else b:m(q * 1.7, -4.2, 7.3, 2, .6, 2, PAP) b:m(q * 1.5, -4.5, 7.4, .9, .4, 1.4, INK) b:at(q * .18, -.46, .94, 0, 1, 0, -q * (usta > 1 and 22 or 10)):m(0, 0, 0, 2.6, 1, 1, PRC) end
		b:at(q * .1, -.46, .64, 0, 1, 0, q * 100):m(0, 0, 0, 1.4, 1.1, 3.2, PRC) b:at(q * .38, -.46, .62, 0, 1, 0, q * 30):m(0, 0, 0, 1.1, .9, 1.8, PRC) end
	b:m(0, -4.4, 6.4, 1.6, 1.2, 1.2, PAL.a3tykj) if usta > 0 then b:m(0, -4.2, 5.2 - usta * .4, 2 + usta * .3, .6, .6 + usta * .5, INK) if usta > 1.5 then b:m(0, -4.5, 5.2 - usta * .4, 1.4, .4, .6, PA) end end
	-- kapelusz: dwurożny, z kokardą i piórem z kukurydzianej wiechy
	if czapka then local c = b:at(0, 0, 1.18, 0, 1, -4) c:m(0, 0, 0, 11, 3.6, 1.6, NI) c:m(0, 0, 1.4, 8.4, 3.2, 1.8, NI) c:m(0, 0, 3, 4.6, 2.8, 1.4, NI) c:m(0, -1.9, .2, 10.6, .5, .8, ZL) for q = -1, 1, 2 do c:m(q * 5.2, 0, .8, 1.8, 2.8, 1.5, ZL) end kr(c, 0, -2, 1.4, 2.4, 2.2, PA) c:m(0, -3, 2, 1, .4, 1, ZL) for i = -1, 1 do c:at(i * .06, .1, .4, 0, 1, -10, i * 18):m(0, 0, 0, .9, .8, 3.4, i == 0 and PAP or PRC) end
	else for i = 0, 4 do local a = i * 1.26 + f b:m(cos(a) * 1.5, sin(a) * 1.5, 11.8 + i % 2, 2.4, 2.4, 2.2, i % 2 == 0 and PR or PRC) end b:m(0, 0, 13.6, 2.2, 2.2, 1.8, PR) end
	for q = -1, 1, 2 do local e, w = q < 0 and l or p, q < 0 and lb or pb local r = b:at(q * .4, 0, .64, 0, 1, -e, q * w) r:m(q * .3, 0, -4, 1.6, 1.6, 4.2, LI) r:m(q * .3, 0, -4.4, 1.9, 1.9, .9, ZL) r:m(q * .3, 0, -5.8, 2, 2, 1.7, PAP) if q > 0 and an ~= "strzela" and an ~= "maslo" and an ~= "trzesie" and an ~= "oglusz" then r:m(.3, -2.6, -5.4, .9, 7, .9, PAL.a3dre) r:m(.3, -6, -5.6, 1.4, 1.2, 1.3, ZL) elseif an == "strzela" then r:m(q * .3, -.4, -8.4, 1.7, 2, 3.4, PAL.a3gum) r:m(q * .3, .4, -6.8, 1.3, 1.8, 1.4, PAL.a3dre) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- ziarno z miną: st 0 leży, 1 zapalone (czerwone, trzęsie się), 2 leci
function B.ziarno(f, st)
	local o = R.model(45, 1.7) local d = st == 1 and (f % 2 * .8 - .4) or 0 local a = st == 2 and f * 90 or 0
	local b = o:at(d * .1, 0, st == 2 and .4 or 0, 0, 1, 0, a) local z = st == 2 and -3 or 0 local K, J = st == 1 and PAL.a3papj or KU, st == 1 and PAL.blyskj or KJ
	kr(b, 0, 0, z, 3.4, 1.4, KRE) kr(b, 0, 0, z + 1.2, 5.4, 2.6, K) kr(b, 0, 0, z + 3.7, 4.4, 1.2, J) for q = -1, 1, 2 do b:m(q * 1.1, -2.9, z + 1.9, .9, .5, st == 1 and 1.7 or 1.2, INK) end b:m(0, -2.9, z + 1.2, st == 1 and 1.4 or .9, .5, st == 1 and .8 or .4, INK)
	if st == 1 then for i = 0, 2 do local e = (f + i) % 3 b:m(cos(i * 2.1) * 2, sin(i * 2.1) * 2, z + 5.4 + e, 1, 1, 1.4, i == 1 and ZL or PAP) end end
	return R.duszek(o, { prog = .55 })
end
-- prażona: kłębuszki; k = kształt, s = skala
function B.prazona(k, s) local o = R.model(k * 70, s or 1.9) for i = 0, 5 do local a = i * 1.05 + k local r = i % 2 == 0 and 1.7 or 1.2 o:m(cos(a) * r, sin(a) * r, (i * 7 + k * 3) % 5 * .5, 2.7, 2.7, 2.5, i % 3 == 0 and PRC or PR) end o:m(0, 0, 1.8, 2.6, 2.6, 2.4, PR) o:m(.4, -.6, .6, 1.2, 1.2, 1, KU) return R.duszek(o, { prog = .55 }) end
function B.POC.a3poc(f) local o = R.model(f * 45, 1.35) local b = o:at(0, 0, .3, 0, 1, 90) b:m(0, 0, -1.6, 1.8, 1.6, 3, KU) b:m(0, 0, 1.2, 1.4, 1.2, 1, KJ) b:m(0, 0, -2.2, 1.1, 1, .8, KRE) return R.duszek(o, { prog = .55 }) end
function B.POC.a3praz(f) return B.prazona(f % 4, 1.7) end
function B.POC.a3kopa(f) return B.prazona(f % 4, 3) end
function B.POC.a3kost(f) local o = R.model(f * 45, 1.6) o:m(0, 0, 0, 4.4, 2.6, 2.4, MS) o:m(0, 0, 2.3, 3.8, 2, .4, PAL.a3kukj) o:m(-1.6, 0, -.1, 1.4, 2.8, 2.7, PAL.niebj) return R.duszek(o, { prog = .5 }) end
function B.POC.a3maslo(f) local o = R.model(45, 2.6) kr(o, 0, 0, 0, 11, .5, MS) kr(o, .6, -.4, .4, 7.4, .3, PAL.a3kukj) o:m(-2, 1.4, .6, 2, .8, .3, PAP) o:m(6, 2, 0, 2, 2, .4, MS) o:m(-5.4, -3, 0, 2.4, 2, .4, MS) return R.duszek(o, { prog = .5 }) end
function B.POC.a3czap(f) local o = R.model(f * 45, 2.4) o:m(0, 0, 0, 11, 3.6, 1.6, NI) o:m(0, 0, 1.4, 8.4, 3.2, 1.8, NI) o:m(0, 0, 3, 4.6, 2.8, 1.4, NI) o:m(0, -1.9, .2, 10.6, .5, .8, ZL) kr(o, 0, -2, 1.4, 2.4, 2.2, PA) return R.duszek(o, { prog = .5 }) end

B.T = {
	a3pulk = { n = "COLONEL KERNEL", hp = 238000, bije = 3.1, exp = 168, zl = { 338, 440 }, r = 1.4, wys = 4.6, pas = 7, prog = 32, hoj = 6, od = 30, odr = .01, panc = 32, boss = true, dud = true, kol = { KU, KJ, LI, ZL } },
	a3ziar = { n = "KERNEL", hp = 90, exp = 2, zl = { 1, 2 }, r = .6, wys = 1.2, pas = 2.4, prog = 99, hoj = 0, od = 60, re = 0, odr = 0, stoi = true, kol = { KU, KJ, KRE } },
}
B.STANY = { "a3salwa", "a3zar", "a3wybuch", "a3masl", "a3jazda", "a3komen", "a3plonie", "a3leci" }
local TALIA = {
	{ "a3salwa", "a3salwa", "a3salwa", "a3zar", "a3masl" },
	{ "a3salwa", "a3salwa", "a3salwa", "a3zar", "a3masl", "a3komen", "a3komen", "a3wybuch" },
	{ "a3salwa", "a3salwa", "a3salwa", "a3zar", "a3zar", "a3masl", "a3komen", "a3wybuch" },
}
local ZIA, PRA = { KU, KJ, KRE }, { PR, PRC, PAP, KU }
local MAKS = 14
local G_, Be_

-- masło jest śliskie: kto na nim stoi, jedzie dalej w tę stronę, w którą biegł. Każdy liczy to swojemu kotkowi u siebie
local S = { x = 0, y = 0 }
local function slizg()
	if not G_ then return end
	local kot, t = G_.kot, G_.czas() local dt = min(.1, t - (S.t or t)) S.t = t if dt <= 0 then return end
	local u, v = (kot.x - (S.kx or kot.x)) / dt, (kot.y - (S.ky or kot.y)) / dt if abs(u) + abs(v) > 40 then u, v = 0, 0 end
	local na = false for _, p in Be_.poc do if p.typ == "a3maslo" and (p.x - kot.x) ^ 2 + (p.y - kot.y) ^ 2 < 2.6 then na = true end end
	local e = 1 - math.exp(-(na and 1.6 or 9) * dt) S.x += (u - S.x) * e S.y += (v - S.y) * e
	if na and kot.hp > 0 and kot.zz < .3 then G_.rusz(kot, S.x * .75 * dt, S.y * .75 * dt) end
	S.kx, S.ky = kot.x, kot.y
end

function B.start(N, RU)
	local G, Be, obrot, idz, los, sila, sypnij, poc, kot = N.G, N.Be, N.obrot, N.idz, N.los, N.sila, N.sypnij, N.poc, N.kot
	G_, Be_ = G, Be S.t = nil
	local stan, napis = Na.stan, Na.napis
	local cKU, cPA, cMS, cPR = O.c(KU), O.c(PA), O.c(MS), O.c(PRC)
	local gosc = function() return G.gosc and G.gosc() end
	local A = {}
	local function ziarna(w) local l = {} for _, v in G.wrogowie do if v.typ == "a3ziar" and v.pan == w and v.hp > 0 then l[#l + 1] = v end end return l end
	local function poloz(w, X, Y) if gosc() or w.hp <= 0 or G.wysokie(X, Y) or (X - w.dx) ^ 2 + (Y - w.dy) ^ 2 > 400 then return end local l = ziarna(w) if #l >= MAKS then Na.zgas(G, l[1]) sypnij(l[1].x, l[1].y, .4, 4, ZIA, 4) end local v = G.nowy("a3ziar", X, Y, w.mo) v.x, v.y, v.dx, v.dy, v.zly, v.pan, v.bezl, v.vx, v.vy = X, Y, X, Y, true, w, true, 0, 0 stan(v, "stoi") end
	local function m_zar(w) return w.wol and w.wol.zar ~= nil end -- idzie fala gorąca: kopnięte w niego ziarno też wybucha
	local function zapal(v) if v.stan ~= "a3plonie" then stan(v, "a3plonie") G.dzwiek("g_syk", .5, 1.4) end end
	-- zwykły atak: serie po trzy ziarna; każda następna celuje tam, dokąd kotek biegnie
	function A.a3salwa(w, dt, dx, dy, d, fa, m)
		local n, co = 1 + fa, .62 local X, Y = G.za(w, .35) obrot(w, G.kat(X - w.x, Y - w.y), 300 * dt)
		local k = floor(w.kro / 3) if k < n and w.t > .45 + k * co + (w.kro % 3) * .1 then
			local i = w.kro % 3 w.kro += 1 local x, y = G.kier(w.rot + (i - 1) * 4) G.dzwiek("g_p5strzaly", .5, 1.1 + i * .1) G.dzwiek("g_pop", .4, 1.4)
			table.insert(poc, { typ = "a3poc", x = w.x + x * 1.8 - y * .5, y = w.y + y * 1.8 + x * .5, z = 1.4, vx = x * 13, vy = y * 13, t = 0, dl = los(.75, 1.05), dmg = sila(w, 15, 20), kto = w, r = .65, po = function(a, b) if (kot.x - a) ^ 2 + (kot.y - b) ^ 2 > 1.4 then poloz(w, a, b) end end })
			sypnij(w.x + x * 2, w.y + y * 2, .3, 2, { ZL, PAP }, 4)
		end
		if w.t > .45 + n * co + .4 then stan(w, "stoi") w.odp = .35 end
	end
	-- fala gorąca: idzie powoli od niego; pierwsze ziarno, do którego dojdzie, zapala się, a reszta od niego
	function A.a3zar(w, dt, dx, dy, d, fa, m)
		if w.kro == 0 then w.kro = 1 G.dzwiek("g_p4para", .9, .8) local l = ziarna(w) if #l < 3 then stan(w, "a3salwa") return end if not m.info then m.info = true napis(G, "HIT A KERNEL! SEND IT TO HIM!", ZL, 2.8) end end
		if w.kro == 1 and w.t > .75 then w.kro = 2 G.wstrzas(5) G.dzwiek("ogien", 1, .8) sypnij(w.x, w.y, 1.6, 18, { PA, ZL, PAP }, 8) local f = Be.fala(w.x, w.y, 1.6, 17, 7.5, sila(w, 18, 23), w, { ef = "ogien", kolor = cPA }) m.zar = { f = f, x = w.x, y = w.y, r = 1.6, n = fa > 2 and 2 or 1 } end
		if w.t > 1.5 then stan(w, "stoi") w.odp = .5 end
	end
	-- wybuch: sam pęcznieje i strzela prażoną na całe pole; kopy leżą kilka sekund i zasłaniają ziarna
	function A.a3wybuch(w, dt, dx, dy, d, fa, m)
		if w.kro == 0 then w.kro = 1 G.dzwiek("g_babelki", 1, .8) Be.strefa(w.x, w.y, 3.6, 1.05, sila(w, 27, 34), w, function() end, cPR) end
		if w.kro == 1 and w.t > 1.05 then
			w.kro = 2 G.wstrzas(9) G.dzwiek("wybuch", 1, 1.1) G.dzwiek("g_p5strzaly", 1, .8) sypnij(w.x, w.y, 2.4, 40, PRA, 11)
			local n, a0 = 13 + fa * 2, los(0, 6) for i = 1, n do local a, r = a0 + i * 2.4, 3.6 + sqrt(i / n) * 10.5 local X, Y = w.x + cos(a) * r, w.y + sin(a) * r if not G.wysokie(X, Y) and (X - w.dx) ^ 2 + (Y - w.dy) ^ 2 < 400 then local t = .75 + r * .05
				table.insert(poc, { typ = "a3kopa", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = t, kto = w }) Be.strefa(X, Y, 1.6, t, sila(w, 18, 23), w, function(u, v) G.dzwiek("g_pop", .4, .8 + i % 5 * .1) sypnij(u, v, 1, 5, PRA, 5) table.insert(poc, { typ = "a3kopa", x = u, y = v, z = 0, vx = 0, vy = 0, stoi = true, t = 0, dl = 4.5, kto = w, r = 0 }) if i % 3 == 0 then poloz(w, u, v) end end, cPR) end end
		end
		if w.t > 2 then stan(w, "stoi") w.odp = .3 end
	end
	-- masło: rzuca kostki w rząd aż za kotka, a potem jedzie po nich na brzuchu
	function A.a3masl(w, dt, dx, dy, d, fa, m)
		if w.t < .45 then obrot(w, G.cel(w, dx, dy), 400 * dt) end
		if w.kro == 0 and w.t > .5 then w.kro = 1 local x, y = G.kier(w.rot) m.jx, m.jy, m.jl = x, y, max(4, Na.wolno(G, w.x, w.y, x, y, min(16, d + 7))) G.dzwiek("g_slina", .9, .7)
			for i = 1, floor(m.jl / 2.2) do local X, Y = w.x + x * i * 2.2, w.y + y * i * 2.2 table.insert(poc, { typ = "a3kost", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .3 + i * .06, kto = w, po = function(u, v) G.dzwiek("g_p1plask", .4, 1.3) sypnij(u, v, .8, 4, { MS, KJ }, 4) table.insert(poc, { typ = "a3maslo", x = u, y = v, z = 0, vx = 0, vy = 0, stoi = true, t = 0, dl = 5.5, kto = w, r = 0 }) end }) end end
		if w.t > 1.05 and w.kro == 1 then w.kro = 2 Be.pas(w.x, w.y, G.kat(m.jx, m.jy), m.jl, 1.5, .6, sila(w, 27, 34), w, function() end, { kolor = cMS }) end
		if w.t > 1.65 then m.jz = m.jl stan(w, "a3jazda") G.dzwiek("g_smiechM", 1, 1.3) G.dzwiek("g_plusk", .7, 1.2) end
	end
	function A.a3jazda(w, dt, dx, dy, d, fa, m)
		w.rot = G.kat(m.jx, m.jy) if w.t < .45 then idz(w, m.jx, m.jy, m.jl / .45, dt) sypnij(w.x, w.y, .8, 1, { MS, KJ }, 5)
			for _, v in ziarna(w) do if (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < 3 and v.stan ~= "a3leci" then local s = los(0, 1) < .5 and 1 or -1 v.vx, v.vy = -m.jy * s * 11, m.jx * s * 11 stan(v, "a3leci") end end
		elseif w.t > 1.1 then stan(w, "stoi") w.odp = .3 end
	end
	-- musztra: woła LEFT albo RIGHT i ta połowa placu dostaje; od 33% życia zdarza mu się pomylić strony
	function A.a3komen(w, dt, dx, dy, d, fa, m)
		local n, co = 2 + fa, 1.02
		if w.kro == 0 and w.t < .3 then w.rot = 45 end
		if w.kro < n and w.t > .35 + w.kro * co then
			w.kro += 1 local s = w.kro == 1 and (los(0, 1) < .5 and 1 or -1) or (los(0, 1) < .7 and -(m.str or 1) or m.str) m.str = s local myl = fa > 2 and w.kro == n m.poz = s
			napis(G, s < 0 and "LEFT!" or "RIGHT!", s < 0 and PAL.a3turj or ZL, .8) G.dzwiek("werbel", .9, s < 0 and 1.2 or .9) G.dzwiek("g_kruk", .4, s < 0 and .8 or .6)
			if myl then s = -s end
			-- połowa placu: na ekranie lewo to (−x, −y)
			local X, Y = w.dx + s * 7.9, w.dy + s * 7.9 Be.pas(X - 15.6, Y + 15.6, 45, 44, 10.9, co * .84, sila(w, 24, 30), w, function() G.wstrzas(7) G.dzwiek("wybuch", .7, 1.2) if myl then napis(G, "THE OTHER RIGHT!", PA, 1.6) end for i = 1, 12 do sypnij(w.dx + s * los(2, 14) + los(-8, 8), w.dy + s * los(2, 14) + los(-8, 8), 1, 3, PRA, 8) end end, { kolor = s < 0 and O.c(PAL.a3turj) or cKU })
		end
		if w.t > .35 + n * co + .3 then stan(w, "stoi") w.odp = .4 end
	end
	function RU.a3ziar(v, dt, dx, dy, d)
		v.t += dt v.kx, v.ky = 0, 0 local w = v.pan if not w or w.hp <= 0 or not w.wol then if not gosc() then Na.zgas(G, v) end return end
		if gosc() then return end
		v.vx, v.vy = v.vx or 0, v.vy or 0
		if v.hp < v.mhp then v.hp, v.pasek = v.mhp, 0 local r = max(.1, d) if v.stan ~= "a3leci" then local pl = v.stan == "a3plonie" and v.t v.vx, v.vy = -dx / r * 17, -dy / r * 17 stan(v, "a3leci") v.pal = pl or nil G.dzwiek("rzskora", .7, 1.4) G.dzwiek("g_pop", .5, 1.7) end end
		if v.stan == "a3leci" then
			local X, Y = v.x + v.vx * dt, v.y + v.vy * dt if G.wysokie(X, Y) then v.vx, v.vy = -v.vx * .4, -v.vy * .4 else v.x, v.y = X, Y end v.z = sin(min(1, v.t / .5) * pi) * 1.4
			local tr = (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < 4.4 if v.t > .5 or tr then v.z = 0 v.dx, v.dy = v.x, v.y if v.pal or tr and m_zar(w) then stan(v, "a3plonie") v.t = tr and .5 or min(v.pal or 0, .3) v.pal = nil else stan(v, "stoi") end end
		elseif v.stan == "a3plonie" then
			if v.kro == 0 then v.kro = 1 Be.strefa(v.x, v.y, 2.1, max(.12, .72 - v.t), sila(w, 21, 27), w, function(a, b)
				if v.hp <= 0 then return end G.wstrzas(3) G.dzwiek("g_pop", 1, .8 + los(0, .4)) sypnij(a, b, 1.2, 14, PRA, 8) for i = 0, 2 do local x, y = G.kier(los(0, 360)) table.insert(poc, { typ = "a3praz", x = a, y = b, z = 1, vx = x * 4, vy = y * 4, t = 0, dl = .6, kto = w, r = 0 }) end
				-- iskra idzie dalej do ziaren w pobliżu
				for _, q in ziarna(w) do if q ~= v and q.stan ~= "a3plonie" and (q.x - a) ^ 2 + (q.y - b) ^ 2 < 30 then zapal(q) end end
				if (w.x - a) ^ 2 + (w.y - b) ^ 2 < 8.4 and w.stan ~= "oglusz" and w.stan ~= "ryczy" and not w.pod then Na.posprzataj(Be, w) napis(G, "POPPED HIS TOP!", ZL, 2.6) G.dzwiek("wybuch", 1, .9) G.dzwiek("g_wycie", .7, 1.3) G.wstrzas(9) sypnij(w.x, w.y, 2, 34, PRA, 10) table.insert(poc, { typ = "a3czap", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = w.x + los(-4, 4), Y = w.y + los(-4, 4), t = 0, dl = 1.3, kto = w, r = 0 }) w.hp = max(1, w.hp - w.mhp * .025) stan(w, "oglusz") w.ile = 3.6 end
				Na.zgas(G, v) end, cPA) end
		end
	end
	RU.a3pulk = Na.boss({ N = N, A = A, TALIA = TALIA, rykT = 1.3, ogl = 2,
		zawsze = function(w, dt, dx, dy, d, fa, m)
			slizg() if gosc() then return end
			local q = m.zar if q then q.r = q.f.r if q.n > 0 then local b, br = nil, 1e9 for _, v in ziarna(w) do local r = sqrt((v.x - q.x) ^ 2 + (v.y - q.y) ^ 2) if r < q.r and r < br and v.stan ~= "a3plonie" then b, br = v, r end end if b then q.n -= 1 zapal(b) end end if q.r > 19 or q.r >= q.f.ro then m.zar = nil end end
		end,
		czysc = function(w, fa, m) Na.posprzataj(Be, w) m.zar = nil w.z = 0 end,
		wstal = function(w, fa, m) G.dzwiek("g_pop", .8, .7) sypnij(w.x, w.y, 1, 10, { NI, ZL }, 6) end,
		ryk = function(w, fa, m) G.dzwiek("werbel", 1.1, .9) G.dzwiek("g_smiechM", 1, .9) G.wstrzas(8) G.krag(w.x, w.y, 7, .6, cKU) sypnij(w.x, w.y, 3, 30, ZIA, 9) for i = 0, 5 do local a = i * pi / 3 + .4 poloz(w, w.x + cos(a) * 5.4, w.y + sin(a) * 5.4) end end,
		idz = function(w, dt, dx, dy, d, r, fa, m) if d > 6.5 then w.stan = "idzie" N.gonKota(w, dx, dy, 3.8 + fa * .3, dt) elseif d < 3.2 then w.stan = "idzie" N.gonKota(w, -dx, -dy, 3.4, dt) else w.stan = "stoi" end end })
end
-- rozbite ziarno sypie się po cichu
function B.zginal(v) if v.typ == "a3ziar" and G_ then G_.dzwiek("g_pop", .5, 1.5) end end

function B.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "a3ziar" then local s, f = st == "a3plonie" and 1 or st == "a3leci" and 2 or 0, floor(czas * 14 + w.dx) % 4 if s == 0 then f = 0 end return duszek(`a3zia{f}{s}`, B.ziarno, f, s) end
	local an, f = "stoi", floor(czas * 3) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza * .6) % 4 elseif st == "a3salwa" then an, f = "strzela", t > .4 and floor(t * 10) % 2 or 0 elseif st == "a3zar" then an, f = "zar", t < .75 and 0 or 1 elseif st == "a3wybuch" then if t < 1.05 then an, f = "trzesie", min(3, floor(t * 4)) else an, f = "stoi", 0 end elseif st == "a3masl" then an, f = "maslo", t < .5 and 0 or 1 elseif st == "a3jazda" then an, f = t < .75 and "jedzie" or "stoi", 0 elseif st == "a3komen" then an, f = "komenda", (floor(max(0, t - .35) / 1.02) % 2) if w.wol and w.wol.poz then f = w.wol.poz < 0 and 0 or 1 end elseif st == "ryczy" or st == "scena" then an, f = "komenda", floor(t * 5) % 2 elseif st == "oglusz" then an, f = "oglusz", floor(czas * 3) % 2 end
	return duszek(`a3pul{an}{r}{f}`, B.pulk, r * 22.5, an, f)
end
function B.zadania(d)
	for f = 0, 3 do for s = 0, 2 do if s > 0 or f == 0 then d(`a3zia{f}{s}`, B.ziarno, f, s) end end end
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 4, strzela = 2, komenda = 2, maslo = 2, zar = 2, trzesie = 4, jedzie = 1, oglusz = 2 } do for f = 0, n - 1 do d(`a3pul{an}{r}{f}`, B.pulk, r * 22.5, an, f) end end end
end
function B.duszki() slizg() end

-- ---------- wejście: odlicza sobie krok, salutuje i strzela w górę, a z góry sypie się ziarno ----------
B.SCENKI.a3pulk = { dl = 4.2, im = 2.7, f = function(w, t, N)
	local G = N.G w.rot = 45
	if N.raz("start") then w.scx, w.scy = w.x, w.y end
	if t < 1.7 then local e = t / 1.7 w.x, w.y = w.scx - 6 * (1 - e), w.scy + 6 * (1 - e) w.stan, w.t, w.faza = "idzie", t, t * 11 for i = 1, 4 do if t > i * .4 - .2 and N.raz("k" .. i) then G.dzwiek("werbel", .8, i % 2 == 0 and .8 or 1.1) G.wstrzas(2) end end
	elseif t < 2.5 then w.x, w.y = w.scx, w.scy w.stan, w.t = "a3salwa", t % .2 < .1 and .4 or .55 for i = 1, 3 do if t > 1.8 + i * .16 and N.raz("s" .. i) then G.dzwiek("g_p5strzaly", .8, 1) for q = 0, 3 do local a = i * 2 + q * 1.6 table.insert(G.poc(), { wy = true, typ = "a3poc", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = w.x + cos(a) * 4.5, Y = w.y + sin(a) * 4.5, t = 0, dl = 1, r = 0, kto = w }) end end end
	else N.ryk(w, "ryk", 2.7) if N.raz("gong") then G.dzwiek("g_smiechM", 1, .9) G.dzwiek("werbel", 1, 1.4) end w.stan, w.t = t > 3.8 and "stoi" or "scena", t end
end }
-- ---------- koniec: salutuje, czerwienieje, pęcznieje i cały wystrzeliwuje w jedną wielką prażoną; spada sam kapelusz ----------
B.SMIERC.a3pulk = { dl = 3.8, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G w.z, w.tar, w.pod, w.rot = 0, nil, nil, 45
	if N.raz("st") and G_ then for _, v in G_.wrogowie do if v.typ == "a3ziar" and v.hp > 0 then v.hp, v.umar, v.t = 0, true, 0 N.pyl(v.x, v.y, .8, 8, PRA, 6) end end end
	if t < .9 then w.stan, w.t = "a3komen", .4 if N.raz("sal") then G.dzwiek("g_wdech", .9, .8) end
	elseif t < 2.3 then w.stan, w.t = "a3wybuch", (t - .9) * .72 w.x = w.sx + sin(t * 60) * .08 * (t - .9) for i = 1, 5 do if t > 1 + i * .22 and N.raz("p" .. i) then G.dzwiek("g_pop", .7, .7 + i * .15) N.pyl(w.x, w.y, 1.2, 8, PRA, 7) end end
	elseif N.raz("bum") then w.pod, w.schow = true, true G.dzwiek("wybuch", 1.2, .9) G.dzwiek("g_p5strzaly", 1, .7) G.wstrzas(11) N.pyl(w.x, w.y, 2.4, 80, PRA, 13, 1.6) for i = 0, 15 do local a = i * .8 local r = 2 + i % 4 * 1.7 table.insert(G.poc(), { wy = true, typ = "a3kopa", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = w.x + cos(a) * r, Y = w.y + sin(a) * r, t = 0, dl = .9 + i % 3 * .15, r = 0, kto = w, przez = true }) end table.insert(G.poc(), { wy = true, typ = "a3czap", x = w.x, y = w.y, z = 9, X0 = w.x, Y0 = w.y, X = w.x + .1, Y = w.y, t = 0, dl = 1.4, r = 0, kto = w }) end
end }
B.GLOSY = {
	P = { a3ziar = { cz = { "g_pop", .2, 1.8 }, at = { "g_pop", .3, 1.6 } } },
	B = { a3pulk = { ryczy = { "g_smiechM", 1, .9 }, scena = { "g_smiechM", .9, 1 }, a3salwa = { "g_kruk", .5, .7 }, a3zar = { "g_p4para", .8, .7 }, a3wybuch = { "g_wdech", 1, .8 }, a3masl = { "g_smiechM", .7, 1.4 }, a3komen = { "g_kruk", .6, .8 }, oglusz = { "g_wycie", .8, 1.2 } } },
}
return B
