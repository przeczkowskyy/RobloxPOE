--!native
--!optimize 2
-- Boss krainy: QUETZALCATL, pierzasty wąż z kocią głową, długi na pół areny. Ciało jedzie dokładnie tą drogą, którą przeszła głowa, i też można je bić.
-- Pomysł, gra w węża: skręca tylko pod kątem prostym, goni kule słońca i od każdej rośnie. Kule można kopać; za kopniętą goni na oślep, więc da się go wprowadzić na jego własny ogon.
-- Długość węża (ile członów) jedzie w w.fazaB, więc gość widzi to samo; drogę głowy każdy zapisuje u siebie.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Azt1n)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZC, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.krem
local P, PJ, PC, KO, KC, MA, LIL, NI = PAL.a2pio, PAL.a2pioj, PAL.a2pioc, PAL.a2kor, PAL.a2korc, PAL.a2mar, PAL.a2lil, PAL.a2nie
local kr = Na.kr
local PIORA = { KO, MA, PJ, NI, LIL }
local CZL, OD, DR = 17, 1.12, .3 -- ile członów na początku, co ile klocków człon, co ile klocków punkt drogi

-- ---------- głowa. an: stoi 4, pelznie 4, unosi 2 (szyja w górze, 1 = syczy), gryzie 1, stroszy 2 (kryza jak słońce), kaszle 2, je 2, oglusz 2 ----------
function B.glowa(rot, an, f)
	local o = R.model(rot, 2.5)
	local z, prze, bok, u, kry, oko, jez = 0, 0, 0, 0, 0, 0, false
	if an == "stoi" then z = ({ 0, .3, .5, .3 })[f + 1] elseif an == "pelznie" then bok = ({ 0, 7, 0, -7 })[f + 1] z = f % 2 * .4 elseif an == "unosi" then z, prze, u, kry = 6.5, f == 0 and -12 or 10, f * 2, 6 jez = f == 1 elseif an == "gryzie" then z, u, prze, jez = .4, 3, 6, true elseif an == "stroszy" then z, prze, kry, oko = 3 + f * .5, -10, 14, 1 elseif an == "kaszle" then z, prze, u, oko = 3, f == 0 and -14 or 22, f == 0 and 0 or 2.4, f elseif an == "je" then z, u = 0, f == 0 and 3 or 0 elseif an == "oglusz" then prze, bok, oko = 14, f == 0 and 9 or -9, 2 end
	-- szyja
	local nz = z + 1 kr(o, 0, 2.6, 0, 6.4, nz, P) o:m(0, -.4, .4, 4.2, .8, nz, KRE) if z > 2 then for i = 0, floor(z / 2) do kr(o, 0, 2.6, i * 2 + .6, 6.8, .6, i % 2 == 0 and PJ or KO) end end
	local h = o:at(0, .06, (z + .6) * .1, 0, 1, prze, bok)
	-- kryza z piór dookoła karku: dwa rzędy
	for i = -5, 5 do local a = i * (18 + kry * .35) local l = (kry > 10 and 7.4 or 5.4) - abs(i) * .22 h:at(sin(math.rad(a)) * .3, .34, .3 + cos(math.rad(a)) * .26, 0, 1, -8 - kry, a):m(0, 0, 0, 1.7, .9, l, PIORA[(i + 5) % 5 + 1]) end
	for i = -4, 4 do local a = i * 21 h:at(sin(math.rad(a)) * .3, .26, .3 + cos(math.rad(a)) * .24, 0, 1, -4, a):m(0, 0, 0, 1.6, .9, 3.2, i % 2 == 0 and PJ or P) end
	-- szczęka, język, czaszka
	h:m(0, -1.4, 0, 6.6, 7, 1.4, PC) h:m(0, -1.8, .4, 5.6, 6.6, 1.2, KRE) if u > 0 then h:m(0, -.6, 1.4, 6, 5.4, 1 + u, PAL.czer) h:m(0, -2.6, 1.5, 2.2, 5, .5, LIL) end if jez then h:m(0, -7, 1.6, .9, 4.4, .5, KO) for q = -1, 1, 2 do h:m(q * .9, -9.6, 1.6, .7, 1.6, .5, KO) end end
	local g = h:at(0, .1, (1.6 + u) * .1, 0, 1, -u * 5)
	g:m(0, 0, 0, 8, 7, 4.6, P) g:m(0, .4, 4.4, 6.6, 5.6, 1.2, P) g:m(0, -.6, 5.4, 2, 5, .7, PJ) for q = -1, 1, 2 do g:m(q * 2.2, 1.2, 5.4, 1.2, 3, .6, PC) g:m(q * 4.1, .6, .6, .5, 3.4, 2.4, PJ) end
	g:m(0, -4.6, .2, 4.6, 2.6, 2.4, KRE) g:m(0, -6, 1.7, 1.6, .5, .9, LIL) g:m(0, -6, .3, .5, .4, 1.3, INK) for q = -1, 1, 2 do g:m(q * 1.7, -5.2, -1.1 - (u > 0 and .6 or 0), .8, .8, 1.6 + (u > 0 and .6 or 0), PAP) g:m(q * 3.9, -4.6, .7, 2.6, .4, .5, PAP) g:m(q * 3.8, -4.6, 1.8, 2.4, .4, .5, PAP) end
	for q = -1, 1, 2 do -- oczy i uszy ze złotem
		if oko == 2 then g:at(q * .21, -.37, .32, 0, 1, 0, 45):m(0, 0, -1.3, .8, .5, 2.6, INK) g:at(q * .21, -.37, .32, 0, 1, 0, -45):m(0, 0, -1.3, .8, .5, 2.6, INK) elseif oko == 1 then g:m(q * 2.1, -3.7, 3, 2.4, .5, .7, INK) else g:m(q * 2.1, -3.7, 2.2, 2.6, .6, 2.2, MA) g:m(q * 2, -4, 2.3, .8, .4, 2, INK) g:at(q * .21, -.38, .44, 0, 1, 0, -q * 16):m(0, 0, 0, 3, .8, .8, PC) end
		g:m(q * 2.7, .8, 5.2, 2.4, 1.8, 1.6, P) g:m(q * 2.9, .8, 6.6, 1.5, 1.5, 1.2, P) g:m(q * 2.7, -.2, 5.4, 1.2, .4, 1.3, LIL) g:m(q * 4.4, .4, 3.4, 1.2, 1.2, 1.2, ZL)
	end
	kr(g, 0, -2.6, 5.6, 3, .7, ZL) g:m(0, -2.6, 6.2, 1.2, 1.2, .6, KO) -- słońce na czole
	return R.duszek(o, { prog = .5, hatch = true })
end
-- człon ciała: k 1 gruby, 2 z obręczą, 3 cieńszy, 4 cienki, 5 wachlarz ogona; r = ósemka obrotu
function B.czlon(k, r)
	local o = R.model(r * 45, 2.3)
	local s = ({ 5.6, 5.6, 4.6, 3.6, 3 })[k]
	kr(o, 0, 0, 0, s, s * .72, P) kr(o, 0, 0, s * .7, s * .62, .7, PJ) kr(o, 0, 0, 0, s + .5, .9, KRE)
	if k == 2 then kr(o, 0, 0, s * .3, s + .7, 1, ZL) else for q = -1, 1, 2 do o:m(q * s * .5, 0, s * .28, .5, s * .44, 1.1, PC) end end
	local c = PIORA[(k * 2) % 5 + 1] for q = -1, 1, 2 do o:at(q * s * .045, .05, s * .05, 0, 1, 26, q * 58):m(0, 0, 0, 1.8, .9, k > 3 and 3 or 4.4, c) end o:at(0, .06, s * .066, 0, 1, 40):m(0, 0, 0, 1.4, .8, 2.6, PIORA[k % 5 + 1])
	if k == 5 then for i = -3, 3 do o:at(i * .05, .1, .16, i * -20, 1, 62):m(0, 0, 0, 1.6, .9, 8 - abs(i) * .8, PIORA[(i + 5) % 5 + 1]) end kr(o, 0, 0, .4, 3.8, 1, ZL) end
	return R.duszek(o, { prog = .55 })
end
-- kula słońca z miną; st 1 = kopnięta (szeroko otwarte oczy)
function B.kula(f, st)
	local o = R.model(45, 1.9) local z = ({ 0, .8, 1.4, .8 })[f % 4 + 1]
	kr(o, 0, 0, z + .4, 4, 5, ZL) kr(o, 0, 0, z + 1.2, 5.4, 3.4, MA) kr(o, 0, 0, z + 5, 2.6, .7, PAL.blyskj)
	for i = 0, 7 do local a = i * pi / 4 + f * .2 o:m(cos(a) * 4.2, sin(a) * 4.2, z + 2.4, 1.3, 1.3, 1.3, i % 2 == 0 and ZL or KO) end
	for q = -1, 1, 2 do o:m(q * 1, -2.9, z + 2.8, st == 1 and 1.3 or .8, .5, st == 1 and 1.6 or 1.1, INK) end o:m(0, -2.9, z + 1.6, st == 1 and 1.2 or 1.8, .5, st == 1 and 1 or .5, INK)
	return R.duszek(o, { prog = .5 })
end
-- studnia otwarta w podłodze: kamienny krąg i woda
function B.studnia(f) local o = R.model(45, 3) for i = 0, 9 do local a = i * pi / 5 o:at(cos(a) * .8, sin(a) * .8, 0, math.deg(a), 1):m(0, 0, 0, 3, 5, 1.2 + i % 2 * .4, i % 3 == 0 and PAL.a2wapj or PAL.a2wap) end kr(o, 0, 0, 0, 15, .5, PAL.a2wodc) kr(o, 0, 0, .3, 11 + f % 2, .5, PAL.a2wod) kr(o, 0, 0, .6, 5 + f % 2 * 2, .4, PAL.a2wodj) return R.duszek(o, { prog = .5 }) end
function B.kamyk() local o = R.model(45, 1) o:m(0, 0, 0, 1.4, 1.4, 1, P) return R.duszek(o, { prog = .5 }) end
function B.pioro(r, k) local o = R.model(r * 45, 1.4) o:m(0, 0, 3, .7, 8, .7, KRE) o:m(-.8, -.6, 2.9, 1.4, 5.4, .7, k) o:m(.8, -.6, 2.9, 1.4, 5.4, .7, k) o:m(0, -3.8, 2.9, 1.6, 1.8, .7, MA) return R.duszek(o, { prog = .5 }) end
function B.POC.a2pior(f) return B.pioro(f, KO) end
function B.POC.a2pusz(f) return B.pioro(({ 1, 2, 3, 2, 1, 0, 7, 0 })[f % 8 + 1], PJ) end
function B.POC.a2stud(f) return B.studnia(f) end
function B.POC.a2klak(f) local o = R.model(f * 45, 1.7) local b = o:at(0, 0, .5, 0, 1, f * 45) kr(b, 0, 0, -2.4, 5, 5, PC) for i = 0, 5 do local a = i * 1.05 b:m(cos(a) * 2.6, sin(a) * 2.6, -1 + i % 3, 1.4, 1.4, 2, PIORA[i % 5 + 1]) end return R.duszek(o, { prog = .5 }) end

B.T = {
	a2wonsz = { n = "QUETZALCATL", hp = 630000, bije = 3.4, exp = 216, zl = { 455, 580 }, r = 1.6, wys = 3.6, pas = 5.4, prog = 32, hoj = 8, od = 32, odr = 0, panc = 34, boss = true, dud = true, kol = { P, PJ, KO, MA } },
	a2luska = { n = "QUETZALCATL'S TAIL", hp = 60000, exp = 0, zl = { 0, 0 }, r = 1.1, wys = 1.6, pas = 99, prog = 99, hoj = 0, od = 60, re = 0, odr = 0, panc = 34, dud = true, stoi = true, kol = { P, PJ, KO, MA } },
	a2kula = { n = "SUN BALL", hp = 900, exp = 0, zl = { 0, 0 }, r = .9, wys = 1.6, pas = 3, prog = 99, hoj = 0, od = 60, re = 0, odr = 0, dud = true, stoi = true, kol = { ZL, MA, KO } },
}
B.STANY = { "a2zjazd", "a2waz", "a2zwoj", "a2nurk", "a2garb", "a2klak", "a2kopn" }
local TALIA = {
	{ "a2zjazd", "a2zjazd", "a2zjazd", "a2zwoj", "a2garb", "a2waz" },
	{ "a2zjazd", "a2zjazd", "a2zjazd", "a2zwoj", "a2garb", "a2nurk", "a2nurk", "a2waz", "a2klak" },
	{ "a2zjazd", "a2zjazd", "a2zjazd", "a2zwoj", "a2garb", "a2nurk", "a2waz", "a2klak", "a2klak" },
}
local PIR = { P, PJ, KO, MA, LIL }
local G_

-- ---------- droga głowy i miejsca członów ----------
local S = {}
local function zacznij(w)
	S.w, S.p = w, {}
	-- na początku leży zwinięty w ślimaka
	local a, l = 0, {} for i = 0, 110 do local r = 1.7 + i * DR * .13 a += DR / r l[#l + 1] = { w.x + cos(a) * r - 1.7, w.y + sin(a) * r, w.z or 0 } end
	for i = #l, 1, -1 do S.p[#S.p + 1] = l[i] end S.p[#S.p + 1] = { w.x, w.y, w.z or 0 }
end
function B.krocz(w)
	if S.w ~= w or not S.p then zacznij(w) end
	local q = S.p[#S.p] local dx, dy, dz = w.x - q[1], w.y - q[2], (w.z or 0) - q[3] local d = sqrt(dx * dx + dy * dy + dz * dz)
	if d > 7 then zacznij(w) return end
	while d >= DR do local e = DR / d q = { q[1] + dx * e, q[2] + dy * e, q[3] + dz * e } S.p[#S.p + 1] = q dx, dy, dz = w.x - q[1], w.y - q[2], (w.z or 0) - q[3] d = sqrt(dx * dx + dy * dy + dz * dz) end
	while #S.p > 180 do table.remove(S.p, 1) end
end
-- miejsce i-tego członu za głową
function B.gdzie(i) local p = S.p local k = #p - floor((.7 + i * OD) / DR) local q = p[max(1, k)] local n = p[max(1, k - 3)] return q[1], q[2], q[3], q[1] - n[1], q[2] - n[2] end
local function dlug(w) return math.clamp(w.fazaB or CZL, 3, 40) end

function B.start(N, RU)
	local G, Be, obrot, idz, los, sila, sypnij, poc, kot = N.G, N.Be, N.obrot, N.idz, N.los, N.sila, N.sypnij, N.poc, N.kot
	G_ = G
	local stan, napis = Na.stan, Na.napis
	local cMA, cKO, cPJ, cWO = O.c(MA), O.c(KO), O.c(PJ), O.c(PAL.a2wod)
	local gosc = function() return G.gosc and G.gosc() end
	local A = {}
	-- sunie naprzód i skręca w stronę kąta; przy brzegu areny zawraca do środka
	local function sun(w, a, v, sk, dt) if (w.x - w.dx) ^ 2 + (w.y - w.dy) ^ 2 > 230 then a = G.kat(w.dx - w.x, w.dy - w.y) end obrot(w, a, sk * dt) local x, y = G.kier(w.rot) idz(w, x, y, v, dt) end
	local function kule(w) local l = {} for _, v in G.wrogowie do if v.typ == "a2kula" and v.pan == w and v.hp > 0 then l[#l + 1] = v end end return l end
	-- zwykły atak: głowa przelatuje przez kotka, a zaraz za nią tą samą drogą jedzie reszta
	function A.a2zjazd(w, dt, dx, dy, d, fa, m)
		local n = fa > 1 and 2 or 1
		if w.kro == 0 then
			local X, Y = G.za(w, .5) obrot(w, G.kat(X - w.x, Y - w.y), 420 * dt)
			if w.t > .42 then local x, y = G.kier(w.rot) m.ln = max(3, min(d + 6, 15, Na.wolno(G, w.x, w.y, x, y, 15))) m.sx, m.sy, m.sr = w.x, w.y, w.rot w.kro = 1 m.raz = (m.raz or 0) + 1
				Be.pas(w.x, w.y, w.rot, m.ln, 1.35, .55, sila(w, 27, 33), w, function() G.wstrzas(4) G.dzwiek("g_p3smig", .9, .7) end, { kolor = cKO }) end
		elseif w.t < .97 then w.rot = m.sr
		elseif w.t < .97 + m.ln / 32 then
			local x, y = G.kier(m.sr) idz(w, x, y, 32, dt) sypnij(w.x, w.y, .8, 1, PIR, 4)
			if w.kro == 1 then w.kro = 2 G.dzwiek("g_lew", .7, 1.5) for i = 1, fa > 1 and 2 or 1 do Be.pas(m.sx, m.sy, m.sr, m.ln, 1.1, .12 + i * .42, sila(w, 17, 22), w, i == 1 and function() G.dzwiek("szmata", .8, .6) end or nil, { kolor = cPJ }) end end
		else
			-- ciało ciągnie się za głową
			if w.kro == 2 then w.kro = 3 m.bk = los(0, 1) < .5 and 1 or -1
				if fa > 2 then local x, y = G.kier(m.sr) for i = 1, floor(m.ln / 2.6) do local X, Y = m.sx + x * i * 2.6, m.sy + y * i * 2.6 table.insert(poc, { typ = "a2pior", x = X, y = Y, z = .4, vx = 0, vy = 0, stoi = true, t = 0, dl = .75, kto = w, r = 0 }) end m.ter = { t = .75, x = m.sx, y = m.sy, r = m.sr, n = floor(m.ln / 2.6) } end end
			sun(w, m.sr + m.bk * 130, 12, 150, dt)
			if w.t > .97 + m.ln / 32 + .85 then if m.raz < n then stan(w, "a2zjazd") else m.raz = 0 stan(w, "stoi") w.odp = .35 end end
		end
	end
	-- gra w węża
	function A.a2waz(w, dt, dx, dy, d, fa, m)
		if w.kro == 0 then
			w.kro = 1 w.rot = floor(w.rot / 90 + .5) * 90 m.zakr, m.zjadl = 0, 0 G.dzwiek("g_p2flet", 1, 1.2) G.dzwiek("poziom", .5, 1.4) napis(G, "KICK THE SUN BALLS! TIE HIM UP!", ZL, 3)
			for i = 1, 3 + fa do local X, Y = Na.miejsce(G, w, 4, 14) local v = G.nowy("a2kula", X, Y, w.mo) v.x, v.y, v.zly, v.pan, v.bezl, v.vx, v.vy = X, Y, true, w, true, 0, 0 v.t, v.stan = i * .1, "stoi" sypnij(X, Y, .8, 8, { ZL, MA, PAP }, 5) end
		end
		if w.t < .8 then return end
		local l = kule(w) if #l == 0 or w.t > 15 then for _, v in l do Na.zgas(G, v) sypnij(v.x, v.y, .8, 8, { ZL, MA }, 5) end G.dzwiek("g_p1pierd", .6, .7) napis(G, m.zjadl > 2 and "BUUURP!" or "HE LOST HIS APPETITE!", MA, 1.6) stan(w, "stoi") w.odp = .5 return end
		-- cel: kopnięta kula kusi bardziej niż bliska
		local v, b = nil, 1e9 for _, q in l do local r = abs(q.x - w.x) + abs(q.y - w.y) - (q.stan == "a2kopn" and 14 or 0) if r < b then v, b = q, r end end
		local vv = 6.6 + fa * .5 + (dlug(w) - CZL) * .14 m.zakr -= dt
		local x, y = G.kier(w.rot) x, y = floor(x + .5), floor(y + .5) local u, q = v.x - w.x, v.y - w.y local wp, bo = u * x + q * y, u * -y + q * x -- ile kula jest przed głową i ile z boku
		local mur = G.wysokie(w.x + x * 1.8, w.y + y * 1.8) or (w.x + x * 2 - w.dx) ^ 2 + (w.y + y * 2 - w.dy) ^ 2 > 290
		if m.zakr <= 0 and (wp < .3 or mur) or mur and m.zakr <= .15 then
			local s = bo > 0 and 1 or -1
			local function zle(t) local a, c = -y * t, x * t if (w.x + a * 3 - w.dx) ^ 2 + (w.y + c * 3 - w.dy) ^ 2 > 290 then return true end if v.stan == "a2kopn" then return false end for i = 4, dlug(w) do local X, Y = B.gdzie(i) for e = 1, 3 do if abs(X - w.x - a * e * 1.2) + abs(Y - w.y - c * e * 1.2) < 1.2 then return true end end end return false end
			if zle(s) and not zle(-s) then s = -s end
			w.rot = G.kat(-y * s, x * s) m.zakr = .34 G.dzwiek("g_p2pstryk", .5, 1.2) x, y = G.kier(w.rot)
		end
		idz(w, x, y, vv, dt)
		-- zjada kulę i rośnie
		for _, k in l do if (k.x - w.x) ^ 2 + (k.y - w.y) ^ 2 < 2 then m.zjadl += 1 Na.zgas(G, k) m.je = .3 w.fazaB = min(36, dlug(w) + 3) w.hp = min(w.mhp, w.hp + w.mhp * .008) G.dzwiek("mikstura", .8, 1 + m.zjadl * .1) G.dzwiek("g_pop", .8, .8) sypnij(w.x, w.y, .8, 12, { ZL, MA, PAP }, 6) end end
		m.je = max(0, (m.je or 0) - dt)
		-- własny ogon
		if w.t > 2.4 then for i = 5, dlug(w) do local X, Y, Z = B.gdzie(i) if abs(Z) < .6 and (X - w.x - x * .5) ^ 2 + (Y - w.y - y * .5) ^ 2 < .85 then
			for _, k in kule(w) do Na.zgas(G, k) sypnij(k.x, k.y, .8, 8, { ZL, MA }, 5) end
			for e = CZL, dlug(w) do local a, c = B.gdzie(e) sypnij(a, c, .8, 5, PIR, 6) end
			w.fazaB = CZL Na.posprzataj(Be, w) napis(G, "HE BIT HIS OWN TAIL!", ZL, 3) G.dzwiek("g_wycie", 1, 1.5) G.dzwiek("rozbicie", .9, .8) G.wstrzas(9) sypnij(w.x, w.y, 1.6, 26, PIR, 9) stan(w, "oglusz") w.ile = 4.5 return
		end end end
		if d < 1.8 and (m.uk or 0) <= 0 then m.uk = 1 G.boli(sila(w, 25, 31), x, y, 13, w) G.dzwiek("g_p2klask", .8, .8) end
	end
	-- zwija się w kłębek, stroszy kryzę i sypie piórami spiralą; w połowie spirala zawraca
	function A.a2zwoj(w, dt, dx, dy, d, fa, m)
		if w.t < .95 then w.rot += 520 * dt local x, y = G.kier(w.rot) idz(w, x, y, 14, dt) if w.kro == 0 then w.kro = 1 G.dzwiek("g_wiatr", .8, 1.4) m.ka = los(0, 360) end return end
		local n, ra = 15 + fa * 2, 2 + fa obrot(w, G.cel(w, dx, dy), 200 * dt)
		if w.kro <= n and w.t > 1.25 + (w.kro - 1) * .13 then
			local i = w.kro w.kro += 1 m.ka += (i <= n / 2 and 1 or -1) * 13 if i % 3 == 0 then G.dzwiek("szmata", .5, 1.4) end
			for s = 0, ra - 1 do local x, y = G.kier(m.ka + s * 360 / ra) table.insert(poc, { typ = "a2pior", x = w.x + x * 1.6, y = w.y + y * 1.6, z = .8, vx = x * 7.6, vy = y * 7.6, t = 0, dl = 2.4, dmg = sila(w, 16, 21), kto = w, r = .6 }) end
		end
		if w.t > 1.25 + n * .13 + .6 then stan(w, "stoi") w.odp = .3 end
	end
	-- studnie: skacze z jednej do drugiej, a ciało przelatuje łukiem nad areną; na koniec plaska brzuchem
	function A.a2nurk(w, dt, dx, dy, d, fa, m)
		if w.kro == 0 then
			w.kro = 1 G.dzwiek("g_babelki", 1, .7) local a = los(0, 90) local st = {} for i = 0, 3 do local x, y = G.kier(a + i * 90) st[i + 1] = { w.dx + x * 9.5, w.dy + y * 9.5 } end
			table.sort(st, function(p, q) return (p[1] - w.x) ^ 2 + (p[2] - w.y) ^ 2 < (q[1] - w.x) ^ 2 + (q[2] - w.y) ^ 2 end)
			-- odcinki: { początek, czas, skąd x, y, z, dokąd x, y, z, wysokość łuku, numer studni }
			local nog, t = {}, .7 local function leg(dl, p, q, z0, z1, h, cel) nog[#nog + 1] = { t, dl, p[1], p[2], z0, q[1], q[2], z1, h, cel } t += dl end
			leg(.75, { w.x, w.y }, st[1], 0, -3, 3.4) local tu = 1
			for i = 1, 1 + fa do local e = (tu + floor(los(1, 3.99)) - 1) % 4 + 1 leg(.85, st[tu], st[e], -3, -3, 0, e) local f = (e + 1) % 4 + 1 if f == e then f = e % 4 + 1 end if i <= fa then leg(1.05, st[e], st[f], -3, -3, 9.5, f) tu = f else leg(1.05, st[e], { w.dx, w.dy }, -3, 0, 8, 9) end end
			m.nog, m.st, m.nk = nog, st, 0 for _, q in st do table.insert(poc, { typ = "a2stud", x = q[1], y = q[2], z = 0, vx = 0, vy = 0, stoi = true, t = 0, dl = t + .4, kto = w, r = 0 }) sypnij(q[1], q[2], 1.6, 10, { PAL.a2wod, PAL.a2wodj, PAP }, 6) end
		end
		local k = 0 for i, q in m.nog do if w.t >= q[1] then k = i end end if k == 0 then obrot(w, G.kat(m.st[1][1] - w.x, m.st[1][2] - w.y), 400 * dt) return end
		local q = m.nog[k] local e = min(1, (w.t - q[1]) / q[2])
		if m.nk ~= k then
			m.nk = k local c = q[10]
			local function plusk(a, b) G.wstrzas(5) G.dzwiek("g_plusk", 1, .8) sypnij(a, b, 2, 22, { PAL.a2wod, PAL.a2wodj, PAP }, 9) end
			if c == 9 then local X, Y = G.za(w, .5) if (X - w.dx) ^ 2 + (Y - w.dy) ^ 2 > 150 or G.wysokie(X, Y) then X, Y = G.wolne(w.dx + (X - w.dx) * .6, w.dy + (Y - w.dy) * .6) end q[6], q[7] = X, Y Be.strefa(X, Y, 3, q[2], sila(w, 30, 37), w, function(a, b) G.wstrzas(9) G.dzwiek("g_p1plask", 1, .7) G.dzwiek("wielkie", .8, 1) sypnij(a, b, 2.4, 24, PIR, 9) Be.fala(a, b, 2.4, 11, 8, sila(w, 18, 23), w, { kolor = cPJ }) end, cKO)
			elseif c then local z = m.st[c] Be.strefa(z[1], z[2], 2.7, q[2], sila(w, 24, 30), w, function(a, b) plusk(a, b) if q[9] > 0 then Be.fala(a, b, 2.4, 8.5, 7, sila(w, 17, 22), w, { kolor = cWO }) end end, cWO) if q[9] == 0 then G.dzwiek("g_babelki", .9, 1) end end
			if q[9] > 0 and k > 1 then G.dzwiek("g_lew", .8, 1.2) end
		end
		local ox, oy = w.x, w.y w.x, w.y = q[3] + (q[6] - q[3]) * e, q[4] + (q[7] - q[4]) * e w.z = q[5] + (q[8] - q[5]) * e + q[9] * sin(e * pi) w.kx, w.ky = 0, 0
		if (w.x - ox) ^ 2 + (w.y - oy) ^ 2 > 1e-5 then w.rot = G.kat(q[6] - q[3], q[7] - q[4]) end w.pod = w.z < -.8 or nil
		if q[9] == 0 and los(0, 1) < dt * 14 then local z = m.st[q[10]] sypnij(z[1], z[2], 1, 2, { PAL.a2wodj, PAP }, 5) end
		if k == #m.nog and e >= 1 then w.z, w.pod = 0, nil stan(w, "stoi") w.odp = .6 end
	end
	-- garby: ciało podskakuje i spada raz co drugim członem, raz pozostałymi
	function A.a2garb(w, dt, dx, dy, d, fa, m)
		local n = 1 + fa obrot(w, G.cel(w, dx, dy), 160 * dt)
		if w.kro < n and w.t > .35 + w.kro * .8 then
			w.kro += 1 local p = w.kro % 2 local raz = true
			for i = 1, dlug(w) do if i // 2 % 2 == p then local X, Y, Z = B.gdzie(i) if abs(Z) < .6 then local g = raz raz = false Be.strefa(X, Y, 1.5, .72, sila(w, 22, 28), w, function(a, b) if g then G.wstrzas(6) G.dzwiek("wielkie", .7, 1.2) G.dzwiek("g_goliat", .7, 1) end sypnij(a, b, .9, 4, { P, PJ, PAL.a2wap }, 6) end, cKO) end end end
		end
		if w.t > .35 + n * .8 + .3 then stan(w, "stoi") w.odp = .3 end
	end
	-- kłaczek: trzy kaszlnięcia; dwa wypluwają puch, który opada kołysząc się na boki, trzecie wielki kłak z piór
	function A.a2klak(w, dt, dx, dy, d, fa, m)
		if w.kro < 3 and w.t % .55 < .3 then obrot(w, G.cel(w, dx, dy), 260 * dt) end
		if w.kro < 3 and w.t > .4 + w.kro * .55 then
			w.kro += 1 G.dzwiek("g_p1ptui", .9, .7 + w.kro * .1) G.dzwiek("g_wycie", .3, 2)
			if w.kro < 3 then for i = -4, 4 do local x, y = G.kier(w.rot + i * 15 + (w.kro - 1) * 7) table.insert(poc, { typ = "a2pusz", x = w.x + x * 2, y = w.y + y * 2, z = 1, vx = x * 5.4, vy = y * 5.4, t = 0, dl = 2.9, dmg = sila(w, 15, 20), kto = w, r = .6, kol = { x, y, i % 2 == 0 and 1 or -1 } }) end
			else local X, Y = G.za(w, .7) table.insert(poc, { typ = "a2klak", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .95, kto = w }) Be.strefa(X, Y, 3, .95, sila(w, 26, 32), w, function(a, b) G.wstrzas(5) G.dzwiek("g_p1plask", 1, .7) sypnij(a, b, 2, 26, PIR, 8) for i = 0, 9 do local x, y = G.kier(i * 36) table.insert(poc, { typ = "a2pior", x = a + x, y = b + y, z = .5, vx = x * 7, vy = y * 7, t = 0, dl = 1.5, dmg = sila(w, 15, 20), kto = w, r = .6 }) end end, cKO) end
		end
		if w.t > 2.6 then stan(w, "stoi") w.odp = .4 end
	end
	-- człon do bicia: stoi tam, gdzie ciało, i oddaje obrażenia głowie
	function RU.a2luska(v, dt) v.t += dt v.kx, v.ky, v.pasek = 0, 0, 0 local w = v.pan if not w or w.hp <= 0 or not w.wol then if not gosc() then Na.zgas(G, v) end end end
	function RU.a2kula(v, dt, dx, dy, d)
		v.t += dt local w = v.pan if not w or w.hp <= 0 or not w.wol then if not gosc() then Na.zgas(G, v) end return end
		v.vx, v.vy = v.vx or 0, v.vy or 0
		-- kopniak łapą albo zwykłe uderzenie
		local bity = v.hp < v.mhp v.hp, v.pasek = v.mhp, 0
		if (d < 1.45 and kot.zz < 1.2 or bity) and (v.stan ~= "a2kopn" or v.t > .5) then local n = max(.1, d) v.vx, v.vy = -dx / n * 14, -dy / n * 14 Na.stan(v, "a2kopn") G.dzwiek("g_p1balon", .8, 1.2) G.dzwiek("rzskora", .6, 1.2) sypnij(v.x, v.y, .6, 6, { ZL, PAP }, 5) end
		v.kx, v.ky = 0, 0 if abs(v.vx) + abs(v.vy) > .3 then local X, Y = v.x + v.vx * dt, v.y + v.vy * dt if G.wysokie(X, Y) or (X - w.dx) ^ 2 + (Y - w.dy) ^ 2 > 270 then v.vx, v.vy = -v.vx * .6, -v.vy * .6 else v.x, v.y = X, Y end local e = math.exp(-1.9 * dt) v.vx *= e v.vy *= e end
		if v.stan == "a2kopn" and v.t > 5 then Na.stan(v, "stoi") end
	end
	local function lusek(w, m)
		if not m.lus then m.lus = {} for i = 1, 6 do local v = G.nowy("a2luska", w.x, w.y, w.mo) v.x, v.y, v.zly, v.pan, v.bezl = w.x, w.y, true, w, true m.lus[i] = v end end
		-- jeden zamach może trafić kilka członów: liczy się najmocniejsze trafienie, a gdy trafił też głowę, to tylko ono
		local n, ile = dlug(w), 0 for i, v in m.lus do
			if v.hp < v.mhp then ile = max(ile, v.mhp - v.hp) v.hp = v.mhp end
			local X, Y, Z = B.gdzie(floor(i * n / 6.4) + 1) v.x, v.y, v.z = X, Y, 0 v.pod = (Z < -.6 or Z > 2.4 or w.pod and Z < 0) or nil
		end
		-- fala albo wir przelatuje przez kilka członów po kolei: w oknie .25 s liczy się tylko nadwyżka
		local t = G.czas() if t - (m.okT or -9) > .25 then m.okT, m.okM = t, 0 end if w.hp < (m.hpP or w.hp) then m.okM = max(m.okM, m.hpP - w.hp) end
		if ile > m.okM then local n = ile - m.okM m.okM = ile w.hp -= n w.pasek = 4 if w.hp <= 0 then w.hp = 0 G.smierc(w) return end end
		m.hpP = w.hp
	end
	RU.a2wonsz = Na.boss({ N = N, A = A, TALIA = TALIA, faza = true, rykT = 1.4, ogl = 2, obrot = 0, blisko = { a2garb = 9 }, zajety = function(w) return w.stan == "a2nurk" or w.stan == "a2waz" end,
		pasuje = function(w, s, d) return s ~= "a2garb" or d < 8 end,
		zawsze = function(w, dt, dx, dy, d, fa, m)
			if gosc() then return end
			if not m.dl then m.dl = true w.fazaB = CZL end
			B.krocz(w) if w.hp > 0 then lusek(w, m) end m.uk = max(0, (m.uk or 0) - dt)
			-- puch kołysze się na boki
			for _, q in poc do if q.kol then local a = cos(q.t * 4.2) * 6.5 * q.kol[3] q.vx, q.vy = q.kol[1] * 4.6 - q.kol[2] * a, q.kol[2] * 4.6 + q.kol[1] * a end end
			-- pióra wbite wzdłuż drogi odpalają w bok
			local t = m.ter if t then t.t -= dt if t.t <= 0 then m.ter = nil local x, y = G.kier(t.r) G.dzwiek("rzut", .8, 1.3) for i = 1, t.n do local s = i % 2 == 0 and 1 or -1 table.insert(poc, { typ = "a2pior", x = t.x + x * i * 2.6, y = t.y + y * i * 2.6, z = .5, vx = -y * s * 8, vy = x * s * 8, t = 0, dl = 1.7, dmg = sila(w, 15, 20), kto = w, r = .6 }) end end end
		end,
		czysc = function(w, fa, m) Na.posprzataj(Be, w) m.ter, m.raz = nil, 0 end,
		ryk = function(w, fa, m) G.dzwiek("g_lew", 1.1, .9) G.dzwiek("g_wycie", .8, 1.2) G.wstrzas(9) G.krag(w.x, w.y, 7, .6, cMA) for i = 1, dlug(w) do local X, Y = B.gdzie(i) sypnij(X, Y, .8, 3, PIR, 7) end sypnij(w.x, w.y, 2, 26, PIR, 9) end,
		idz = function(w, dt, dx, dy, d, r, fa, m)
			-- krąży dookoła kotka, bo wąż nie umie stać
			m.zm = (m.zm or 0) - dt if m.zm <= 0 then m.zm = los(2, 4) m.bk2 = los(0, 1) < .5 and 1 or -1 end
			w.stan = "idzie" sun(w, G.kat(dx, dy) + (d > 7 and sin(G.czas() * 3) * 34 or (m.bk2 or 1) * (d < 3.4 and 120 or 78)), 5.2 + fa * .5, 190, dt)
		end })
end

function B.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "a2luska" then return duszek("a2kamk", B.kamyk) end
	if w.typ == "a2kula" then local f, s = floor(czas * 6 + w.dx) % 4, st == "a2kopn" and 1 or 0 return duszek(`a2kul{f}{s}`, B.kula, f, s) end
	local an, f = "stoi", floor(czas * 3) % 4
	if st == "idzie" then an, f = "pelznie", floor(w.faza * .7) % 4 elseif st == "a2zjazd" then if t < .97 then an, f = "unosi", t < .5 and 0 or 1 elseif w.kro == 2 then an, f = "gryzie", 0 else an, f = "pelznie", floor(czas * 8) % 4 end elseif st == "a2waz" then if t < .8 then an, f = "stroszy", floor(t * 8) % 2 else an, f = "je", floor(czas * 6) % 2 end elseif st == "a2zwoj" then if t < .95 then an, f = "pelznie", floor(t * 10) % 4 else an, f = "stroszy", floor(t * 10) % 2 end elseif st == "a2nurk" then an, f = "gryzie", 0 elseif st == "a2garb" then an, f = "unosi", (t - .35) % .8 > .5 and 1 or 0 elseif st == "a2klak" then an, f = "kaszle", t < 1.6 and t % .55 > .38 and 1 or t > 1.5 and t < 1.9 and 1 or 0 elseif st == "ryczy" or st == "scena" then an, f = "unosi", 1 elseif st == "oglusz" then an, f = "oglusz", floor(czas * 3) % 2 end
	return duszek(`a2won{an}{r}{f}`, B.glowa, r * 22.5, an, f)
end
function B.zadania(d)
	d("a2kamk", B.kamyk) for f = 0, 3 do for s = 0, 1 do d(`a2kul{f}{s}`, B.kula, f, s) end end for k = 1, 5 do for r = 0, 7 do d(`a2wcz{k}{r}`, B.czlon, k, r) end end
	for r = 0, 15 do for an, n in { stoi = 4, pelznie = 4, unosi = 2, gryzie = 1, stroszy = 2, kaszle = 2, je = 2, oglusz = 2 } do for f = 0, n - 1 do d(`a2won{an}{r}{f}`, B.glowa, r * 22.5, an, f) end end end
end
-- ciało: od głowy do ogona, z falowaniem przy garbach
function B.duszki(dodaj, duszek, czas)
	if not G_ then return end
	local w = nil for _, q in G_.wrogowie do if q.typ == "a2wonsz" and not (q.umar and q.hp <= 0 and q.znika) then w = q end end
	if not w or w.ukr or w.schow or (w.x - G_.kot.x) ^ 2 + (w.y - G_.kot.y) ^ 2 > 2500 then return end
	B.krocz(w) local n, st, t = dlug(w), w.stan, w.t
	for i = 1, n do
		local X, Y, Z, u, v = B.gdzie(i)
		if Z > -.7 then
			if st == "a2garb" and t > .35 then local p = (floor((t - .35) / .8) + 1) % 2 if i // 2 % 2 == p then Z += sin(min(1, (t - .35) % .8 / .72) * pi) * 1.7 end end
			local k = i == n and 5 or i > n - 3 and 4 or i > n - 6 and 3 or i % 3 == 0 and 2 or 1
			local r = floor((math.deg(math.atan2(u, -v)) / 45) + .5) % 8
			dodaj(duszek(`a2wcz{k}{r}`, B.czlon, k, r), { x = X, y = Y }, Z, (w.bl or 0) > 0)
		end
	end
end

-- ---------- wejście: spływa z nieba po spirali razem z całym ciałem, ląduje na środku i syczy ----------
B.SCENKI.a2wonsz = { dl = 4.6, im = 3, f = function(w, t, N)
	local G = N.G w.fazaB = CZL
	if N.raz("start") then w.scx, w.scy = w.x, w.y w.x, w.y, w.z = w.scx + 11, w.scy, 9 zacznij(w) for i, p in S.p do p[1], p[2], p[3] = w.scx + 11 + (#S.p - i) * .02, w.scy - (#S.p - i) * .26, 9 + (#S.p - i) * .06 end end
	if t < 2.7 then
		local e = t / 2.7 local a, r = e * 4 * pi, 11 * (1 - e) ^ .8 w.x, w.y, w.z = w.scx + cos(a) * r, w.scy + sin(a) * r, 9 * (1 - e) ^ 1.3
		w.rot = math.deg(math.atan2(-sin(a), -cos(a))) w.stan, w.t = "a2nurk", t if N.raz("wiatr") then G.dzwiek("g_wiatr", 1, .8) G.dzwiek("g_p2flet", .9, .9) end if N.raz("w2", 1.3) and t > 1.3 then G.dzwiek("g_wiatr", .8, 1.1) end
		if floor(t * 12) % 2 == 0 then N.pyl(w.x, w.y, .6, 1, PIR, 4) end
	else w.x, w.y, w.z, w.rot = w.scx, w.scy, 0, 45 N.ryk(w, "ryk", 2.9) if N.raz("hop") then G.dzwiek("g_lew", 1.1, .9) G.dzwiek("g_gong", .8, .9) G.wstrzas(8) N.pyl(w.x, w.y, 2.4, 30, PIR, 9) end w.stan, w.t = t > 4.2 and "stoi" or "scena", t end
end }
-- ---------- koniec: goni własny ogon, zjada się po kawałku i pyk ----------
B.SMIERC.a2wonsz = { dl = 4.4, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.tar = nil
	if N.raz("st") then w.z, w.pod = 0, nil w.dlS = max(CZL, w.fazaB or CZL) w.rS = w.rot G.dzwiek("g_wycie", .9, 1.2) end
	if t < .5 then w.stan, w.t = "oglusz", t
	elseif t < 3 then
		-- kółka w miejscu, coraz ciaśniejsze
		local e = (t - .5) / 2.5 local a = e * 6 * pi local r = 3 * min(1, e * 4) * (1 - e * .75) w.x, w.y = w.sx + cos(a) * r, w.sy + sin(a) * r w.rot = math.deg(math.atan2(-sin(a), -cos(a))) w.stan, w.t = "a2waz", 1
		w.fazaB = max(3, floor(w.dlS - (w.dlS - 3) * e + .5)) for i = 1, 6 do if e > i / 7 and N.raz("gryz" .. i) then G.dzwiek("g_p2klask", .7, .8 + i * .12) local X, Y = B.gdzie(w.fazaB) N.pyl(X, Y, .8, 8, PIR, 6) end end
	elseif t < 3.5 then w.x, w.y, w.rot = w.sx, w.sy, 45 w.stan, w.t = "a2klak", t < 3.25 and .1 or .5 if N.raz("oj") then G.dzwiek("g_wdech", 1, 1.2) end
	elseif N.raz("pyk") then w.pod, w.schow = true, true G.dzwiek("g_pop", 1.2, .6) G.dzwiek("g_gong", .9, 1.2) G.wstrzas(8) N.pyl(w.x, w.y, 2, 60, PIR, 11, 1.5) for i = 0, 11 do local a = i * pi / 6 table.insert(G.poc(), { wy = true, typ = i % 2 == 0 and "a2pusz" or "a2pior", x = w.x + cos(a), y = w.y + sin(a), z = 1.4, vx = cos(a) * 4, vy = sin(a) * 4, r = 0, t = 0, dl = 1.6, kto = w, przez = true }) end end
end }
B.GLOSY = { a2wonsz = { ryczy = { "g_lew", 1, 1 }, scena = { "g_lew", .8, 1.2 }, a2zjazd = { "g_wycie", .8, 1.5 }, a2zwoj = { "g_wdech", 1, .8 }, a2nurk = { "g_wycie", .7, 1.1 }, a2garb = { "g_goliat", .6, 1.4 }, oglusz = { "g_wycie", .9, 1.7 } } }
return B
