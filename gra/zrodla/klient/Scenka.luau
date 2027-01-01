--!native
--!optimize 2
-- Scenka: krótkie filmiki z bossami. Wejście: kamera odjeżdża do bossa, na ekranie zostają czarne pasy, boss robi swoje i pokazuje się jego imię.
-- Koniec walki: czas zwalnia, boss miga i pęka, a dopiero potem spada nagroda. Pierwszego wejścia nie da się przeklikać (w walce klika się bez przerwy), każde następne trwa połowę krócej.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Ps = require(script.Parent.Piesek) -- Grimalkin, jego pies i złota smycz
local Sc = {}
local sin, cos, pi, floor, max, min = math.sin, math.cos, math.pi, math.floor, math.max, math.min
local g = Random.new()
local c = O.c
local G, kot = nil, nil
local s = nil -- wejście bossa: { w, t, v = jak szybko, d = opis, pod = drugi wiersz, kon = co potem, by = co już się stało }
local k = nil -- koniec walki: { w, t, kon, n = miejsce }
local wid = {} -- kogo gracz już widział
local OBR = {} -- obrazki aktorów sceny po kluczu
function Sc.start(x) G = x kot = x.kot require(script.Parent.Bestie).aktor = function(k_) local q = OBR[k_] return q[1](table.unpack(q, 2, q.n)) end end
-- dla scenek z krain leśnych: f(w, t, N), gdzie N = { G, pyl, raz, ryk, ZIEM, KOSC, ISK, PIA }
local N
function Sc.jest() return s ~= nil end

local ZIEM, KOSC, ISK, PIA = { PAL.skala, PAL.kanalj, PAL.piasek }, { PAL.papier, PAL.krem, PAL.sylw }, { PAL.blyskj, PAL.zloto, PAL.stalj }, { PAL.piasek, PAL.zloto, PAL.skoraj }
local function pyl(x, y, ro, n, kol, v, z) for _ = 1, n do G.kostka(x + g:NextNumber(-ro, ro), y + g:NextNumber(-ro, ro), z or .2, kol[g:NextInteger(1, #kol)], v or 5) end end
local function raz(id) local q = s or k if q.by[id] then return false end q.by[id] = true return true end
local function ryk(w, id, wys)
	w.stan = "ryczy"
	if raz(id) then G.dzwiek("wielkie", 1, wys or .8) G.wstrzas(9) G.krag(w.x, w.y, 6, .6) G.krag(w.x, w.y, 4, .45) end
end
N = { G = setmetatable({}, { __index = function(_, k_) return G[k_] end }), pyl = pyl, raz = raz, ryk = ryk, ZIEM = ZIEM, KOSC = KOSC, ISK = ISK, PIA = PIA }
-- aktorzy, których nie ma wśród potworów: N.akt(id, klucz, x, y, z, f, ...) pokazuje obrazek f(...) w tej klatce; kto w następnej nie dostanie obrazka, znika
local AKT, nrk = {}, 0
function N.akt(id, kl, x, y, z, f, ...)
	if not OBR[kl] then OBR[kl] = table.pack(f, ...) end
	local p = AKT[id]
	if not p or not table.find(G.poc(), p) then p = { wy = true, typ = "aktor", stoi = true, dl = 1, fr = function(q) return q.kl end } AKT[id] = p table.insert(G.poc(), p) end
	p.kl, p.x, p.y, p.z, p.t, p.nrk = kl, x, y, z, 0, nrk
end
local function schodza() for id, p in AKT do if p.nrk ~= nrk then AKT[id] = nil local i = table.find(G.poc(), p) if i then table.remove(G.poc(), i) end end end nrk += 1 end
-- Grimalkin i pies na smyczy (opis pól: Ps.para)
function N.para(m, p, luz, t) Ps.para(N.akt, m, p, luz, t) end
-- na co patrzy kamera zamiast na bossa
function N.kam(x, y) if s then s.kx, s.ky = x, y end end
-- dymek nad głową; zly = fioletowy, dla Grimalkina. Poza ekranem przysuwa się do brzegu
local function dymek(t, zly)
	local l = O.J.gora(O.J.t(t)):split("\n")
	local sw = 0 for _, q in l do sw = max(sw, O.szer(O.J.got(q))) end
	local w_, h = sw + 30, #l * 18 + 20
	local ink, pap, lit = c(zly and PAL.pgrimj or PAL.tusz), c(zly and PAL.mapac or PAL.papier), c(zly and PAL.pgrimb or PAL.tusz)
	local o = { w = w_, h = h + 12, col = buffer.create(w_ * (h + 12) * 4), z = buffer.create(w_ * (h + 12)), ox = -(w_ // 2), oy = -(h + 12) }
	buffer.fill(o.z, 0, 250)
	O.naBuforze(o.col, w_, h + 12, function()
		O.owal(0, 0, w_, h, 7, R.PAP) O.owal(1, 1, w_ - 2, h - 2, 7, ink) O.owal(3, 3, w_ - 6, h - 6, 5, pap)
		local dx = w_ // 2 for i = 0, 9 do O.pkt(dx - 9 + i, h - 3 + i, 19 - 2 * i, 1, ink) end for i = 0, 7 do O.pkt(dx - 7 + i, h - 4 + i, 15 - 2 * i, 1, pap) end
		for i, q in l do O.tekst(q, w_ // 2, 11 + (i - 1) * 18, lit, 1) end
	end)
	return o
end
function N.dymek(t, x, y, z, zly)
	local a, b = s.kx or s.w.dx, s.ky or s.w.dy local u, v = x + y - a - b, x - y - a + b local mu, mv = O.FW / 30 - 7, O.FH / 18 * .76
	u, v = math.clamp(u, -mu, mu), math.clamp(v, -mv + z * 1.9 + 7, mv) x, y = a + (u + v) / 2, b + (u - v) / 2
	N.akt("dymek", `dymek{O.J.pl}{t}`, x, y, z, dymek, t, zly)
end
-- dl = ile trwa, im = kiedy pokazuje się imię, f(w, t) ustawia bossa na chwilę t; pelna = { gdy(), dl, im, f }: dłuższa scena, dopóki gdy() i gdy gracz jeszcze tego bossa nie widział
local WEJ = {
	-- Gnaw krąży pod posadzką i wyskakuje na środku
	kopacz = { dl = 3.1, im = 1.45, f = function(w, t)
		if t < 1.35 then
			local a, r = t * 6.5, 3.8 * (1 - t / 1.35)
			w.pod, w.gl, w.stan, w.x, w.y = true, 1, "pod", w.dx + cos(a) * r, w.dy + sin(a) * r
			if g:NextNumber() < .5 then pyl(w.x, w.y, .3, 1, ZIEM, 3) end if raz(floor(t / .22)) then G.dzwiek("grzeb", .6, .8) end
		else
			w.pod, w.stan, w.x, w.y, w.rot, w.gl = nil, "wychodzi", w.dx, w.dy, 45, max(0, 1 - (t - 1.35) / .18)
			if raz("hop") then G.dzwiek("wielkie", 1, .8) G.dzwiek("rozpad", .8, .8) G.wstrzas(9) G.krag(w.x, w.y, 5, .6) pyl(w.x, w.y, 2, 36, ZIEM, 9) end
		end
	end },
	-- Big Gloop spada z sufitu
	szlamkrol = { dl = 2.7, im = 1.15, f = function(w, t)
		local e = min(1, max(0, t - .35) / .65)
		w.x, w.y, w.rot, w.z = w.dx, w.dy, 45, 17 * (1 - e * e)
		w.stan, w.t = e < 1 and "skok" or "stoi", .3
		if t > .1 and raz("gw") then G.dzwiek("zryw", .8, .5) end
		if e >= 1 and raz("plask") then G.dzwiek("wielkie", 1, .7) G.dzwiek("cialo", 1, .6) G.wstrzas(10) G.krag(w.x, w.y, 6, .6) pyl(w.x, w.y, 2.6, 44, w.bt.kol, 9) end
	end },
	-- Król Szczurów siedzi tyłem, powoli się odwraca i ryczy
	krol = { dl = 3.4, im = 1.55, f = function(w, t)
		w.rot = 225 - 180 * min(1, max(0, t - .6) / .7)
		w.stan = "stoi"
		if t > .6 and t < 1.3 and raz(floor(t / .24)) then G.dzwiek("krok", 2, .6) G.wstrzas(1.5) end
		if t > 1.5 then ryk(w, "ryk", .7) end
	end },
	-- Brutus przeskakuje przez auta i szczeka
	brutus = { dl = 3.2, im = 1.3, f = function(w, t)
		local e = min(1, t / .85)
		w.x, w.y, w.z, w.rot = w.dx - 8 * (1 - e), w.dy + 8 * (1 - e), sin(e * pi) * 4, 0
		w.stan = e < 1 and "skok" or "stoi"
		if raz("hop") then G.dzwiek("zryw", 1, .6) end
		if e >= 1 and raz("lad") then G.dzwiek("uderzenie", 1, .6) G.wstrzas(8) pyl(w.x, w.y, 2.2, 26, ZIEM, 7) end
		if t > 1.25 then ryk(w, "ryk", 1.25) end
	end },
	-- Don Racco: kubeł się trzęsie, ktoś z niego zerka, a potem Don wyskakuje na środek
	racco = { dl = 3.6, im = 2.05, f = function(w, t)
		local ox, oy = w.dx - 1.7, w.dy + 1.7
		w.rot = 45
		if t < 1.5 then
			w.pod, w.stan, w.x, w.y = true, "stoi", ox, oy
			if raz("ku") then table.insert(G.poc(), { wy = true, typ = "kubelS", x = ox, y = oy, z = 0, t = 0, dl = 3.5 / s.v, stoi = true, fr = function() return s and s.t < 1.5 and (s.t > .55 and s.t < 1.15 and 1 or 2 + floor(s.t * 16) % 2) or 4 end }) end
			if (t < .5 or t > 1.15) and raz(floor(t / .16)) then G.dzwiek("puszka", 1, .7) G.wstrzas(3) pyl(ox, oy, 1.2, 5, ZIEM, 4) end
		else
			local e = min(1, (t - 1.5) / .45)
			w.pod, w.x, w.y, w.z = nil, ox + (w.dx - ox) * e, oy + (w.dy - oy) * e, sin(e * pi) * 2.6 + (1 - e) * 1.4
			w.stan = e < 1 and "skok" or "stoi"
			if raz("hop") then G.dzwiek("zryw", 1, .8) pyl(ox, oy, 1, 16, ISK, 8, 1.6) end
			if e >= 1 and raz("lad") then G.dzwiek("uderzenie", 1, .7) G.wstrzas(7) pyl(w.x, w.y, 1.8, 20, ZIEM, 7) end
			if t > 2.15 then ryk(w, "ryk", 1.4) end
		end
	end },
	-- Magnus stoi zgaszony jak zwykły dźwig; zapala jeden reflektor, drugi, podnosi magnes i trąbi
	magnus = { dl = 4.3, im = 2.5, f = function(w, t)
		w.rot = 90 -- lekko bokiem, bo na wprost magnes zasłania reflektory
		if t < 2.45 then
			w.stan, w.an, w.fr = "scena", t < 1.55 and "oglusz" or "gora", t < 1.55 and 0 or floor(t * 10) % 2
			w.skl = t < .7 and 0 or t < 1.2 and 1 or 2
			if t < 1.55 then w.an = "stoi" end
			if t > .7 and raz("ok1") then G.dzwiek("rzmetal", 1, 1.5) G.dzwiek("klik", 1, .6) end
			if t > 1.2 and raz("ok2") then G.dzwiek("rzmetal", 1, 1.2) G.dzwiek("klik", 1, .7) end
			if t > 1.55 then
				if raz("mag") then G.dzwiek("chaos", 1, .6) end
				if raz(floor(t / .14)) then
					G.wstrzas(3 + (t - 1.5) * 4) local a = t * 9
					table.insert(G.poc(), { wy = true, typ = "zlomek", x = w.x, y = w.y, z = 1, X0 = w.x + cos(a) * 10, Y0 = w.y + sin(a) * 10, X = w.x + 2, Y = w.y - 2, t = 0, dl = .5 / s.v })
				end
			end
		else w.skl = nil ryk(w, "ryk", .5) if raz("dr") then G.dzwiek("rozpad", 1, .6) G.wstrzas(12) pyl(w.x, w.y, 2.8, 40, ISK, 9) end end
	end },
	-- Sir Clanks: stoją same buty, a reszta zbroi wskakuje na miejsce
	clanks = { dl = 3.6, im = 2.2, f = function(w, t)
		w.rot = 45
		if t < 2.15 then
			local n = math.clamp(floor((t - .25) / .21) + 1, 1, 9)
			w.stan, w.an, w.fr, w.skl = "scena", "stoi", 0, n
			if n > 1 and raz(n) then G.dzwiek("rzmetal", 1, .75 + n * .05) G.dzwiek("uderzenie", .35, 1.3 + n * .06) G.wstrzas(2) pyl(w.x, w.y, 1, 7, ISK, 5, .3 + n * .35) end
		else w.skl = nil ryk(w, "ryk", 1.1) end
	end },
	-- Purramses: trumna trzęsie się coraz mocniej, wieko odlatuje
	faraon = { dl = 3.7, im = 1.8, f = function(w, t)
		w.rot = 45
		if t < 1.6 then
			w.pod, w.stan = true, "stoi"
			if raz("tr") then table.insert(G.poc(), { wy = true, typ = "trumna", x = w.x - .5, y = w.y + .5, z = 0, t = 0, dl = 2.7 / s.v, stoi = true, fr = function() return s and (s.t > 1.6 and 2 or s.t % .5 < .2 and floor(s.t * 20) % 2) or 2 end }) end
			if raz(floor(t / .5)) and t > .4 then G.dzwiek("puszka", 1, .6) G.wstrzas(3 + t * 2) pyl(w.x, w.y, 1.4, 8, PIA, 4) end
		else
			w.pod = nil
			w.z = sin(min(1, (t - 1.6) / 2) * pi) * 1.3
			if raz("hop") then pyl(w.x, w.y, 1.6, 30, PIA, 8) end
			ryk(w, "ryk", .95)
		end
	end },
	-- Bonezilla: kości zlatują się na stertę i składają od łap po czaszkę
	trex = { dl = 4.2, im = 2.45, f = function(w, t)
		w.rot = 0
		if t < .8 then
			w.pod, w.bum, w.stan = true, nil, "stoi"
			if raz(floor(t / .2)) then G.dzwiek("puszka", .7, .7) G.wstrzas(1.5) end
		elseif t < 2.35 then
			local n = math.clamp(floor((t - .8) / .21) + 1, 1, 7)
			w.pod, w.stan, w.an, w.fr, w.skl = nil, "scena", "stoi", 0, n
			if raz(n) then
				G.dzwiek("drewno", .9, 1.1 + n * .06) G.wstrzas(2.5) pyl(w.x, w.y, 1.2, 7, KOSC, 5, .4 + n * .5)
				if n < 7 then for i = 1, 2 do local a = n * 2.4 + i * pi table.insert(G.poc(), { wy = true, typ = "kosc", x = w.x, y = w.y, z = 1, X0 = w.x + cos(a) * 8, Y0 = w.y + sin(a) * 8, X = w.x, Y = w.y, t = 0, dl = .34 / s.v }) end end
			end
		else w.pod, w.skl = nil, nil ryk(w, "ryk", .6) if raz("dr") then G.dzwiek("rozpad", 1, .6) G.wstrzas(13) pyl(w.x, w.y, 2.6, 40, KOSC, 9) end end
	end },
}
for k, f in require(script.Parent.Las).SCENKI do WEJ[k] = f end
-- Bonezilla za pierwszym razem: koty prawie mają Grimalkina. Wbiega z psem (stopień 1), dobiega do ściany, żartuje, a potem laską budzi kości i wymyka się bokiem w kłębie dymu. Kości składają się tak samo jak zawsze (od TK), na końcu T-Rex podskakuje w stronę kotka.
local TK, CZAR = 4.5, { PAL.pgrimj, PAL.fiolet, PAL.fioletj, PAL.papier }
WEJ.trex.pelna = { gdy = function() local st = require(script.Parent.Kampania).st return (st.trex or 0) < 1 end, dl = TK + 4.7, im = TK + 2.45, f = function(w, t)
	local X, Y, T = w.dx, w.dy, t - TK
	local ax, ay, sx, sy = X - 15, Y - 1, X + 5, Y + 18.6 -- skąd biegnie i gdzie jest ściana
	local function sc(e) return ax + (sx - ax) * e, ay + (sy - ay) * e end
	w.rot, w.stan = 0, "stoi"
	local g = O.FH < 500 and t > 2.5 and t < 4.5 and 2 or 0 if T < 2.2 then N.kam(X + 3.5 - g, Y + 8.5 + g) else N.kam() end -- g: na telefonie kamera unosi się, żeby dymek nie zasłaniał maga
	-- mag i pies
	local bieg = G.kat(sx - ax, sy - ay)
	local m = { x = sx, y = sy, rot = 45, an = "stoi", f = t * 4 }
	local p = { x = sx - 3.3, y = sy - 1.3, rot = G.kat(kot.x - sx, kot.y - sy), an = "siedzi", f = t * 7, st = 1 }
	local luz = .5
	if t < 1.3 then
		local e = t / 1.3 m.x, m.y = sc(e) m.rot, m.an, m.f = bieg, "idzie", t * 13
		p.x, p.y = sc(e - .12) p.rot, p.an, p.f = bieg, "idzie", t * 15 luz = .2
		if raz("kr" .. floor(t / .14)) then G.dzwiek("g_nozki", .8, 1.2) pyl(p.x, p.y, .4, 2, ZIEM, 3) end
	elseif t < 1.75 then
		m.rot, m.an = bieg, "stoi" local e = min(1, (t - 1.3) / .3) local a, b = sc(.88) p.x, p.y, p.rot, p.an = a + (p.x - a) * e, b + (p.y - b) * e, bieg, "idzie"
		if raz("sciana") then G.dzwiek("uderzenie", .9, .8) G.dzwiek("g_piskK", .7, .9) G.wstrzas(5) pyl(sx, sy + .8, 1, 16, ZIEM, 6, 1.6) end
	elseif t < 2.85 then m.an = t < 2.1 and "patrzy" or "stoi" p.an = "stoi" if raz("arf") then G.dzwiek("g_wilk", .5, 2.1) end
	elseif t < 4.25 then m.an, m.f = "mowi", t * 6 if raz("zart") then G.dzwiek("g_smiechM", .7, 1.35) end
	elseif T < .75 then
		m.rot, m.an, m.f = G.kat(X - sx, Y - sy), "czaruje", t * 10 p.rot = m.rot
		if raz("czar") then G.dzwiek("chaos", .8, 1.4) G.dzwiek("g_portal", .8, .8) G.krag(sx, sy, 2.4, .4, c(PAL.pgrimj)) end
		-- iskry lecą z laski na stertę
		local u = ((t - 4.25) * 1.9) % 1 for i = 0, 2 do local e = min(1, u + i * .05) pyl(sx + (X - sx) * e, sy + (Y - sy) * e, .35, 2, CZAR, 2.4, 4.6 * (1 - e) + sin(e * pi) * 2.6 + .3) end
		if t > 4.7 and raz("is" .. floor(t * 7)) then pyl(X, Y, 1.4, 7, CZAR, 5, .6) G.krag(X, Y, 2.6, .35, c(PAL.fiolet)) end
	elseif T < 1.2 then m.an, m.f = "smieje", t * 9 if raz("ha") then G.dzwiek("g_smiechM", 1, 1.1) end
	elseif T < 2.1 then
		-- bokiem pod ścianą
		local e = (T - 1.2) / .9 m.x, m.rot, m.an, m.f = sx + 7.5 * e, 90, "idzie", t * 12 p.x, p.y, p.rot, p.an, p.f = sx - 3.3 + 7.5 * e, sy - 1.3 + 1 * e, 90, "idzie", t * 14 luz = .25
		if raz("uc" .. floor(t / .15)) then G.dzwiek("g_nozki", .6, 1.3) end
	else
		if raz("puf") then G.dzwiek("g_pop", 1, .7) G.dzwiek("szmata", .9, .8) pyl(sx + 7, sy - .3, 1.5, 40, { PAL.fiolet, PAL.fioletj, PAL.pgrimj, PAL.popielb }, 6, 1.6) pyl(sx + 5, sy - .5, 1, 16, { PAL.popielb, PAL.fioletj }, 4, .6) G.krag(sx + 6.5, sy - .3, 3, .5, c(PAL.pgrimj)) end
		m, p = nil, nil
	end
	N.para(m, p, luz, t)
	if t > 1.6 and t < 2.85 then N.dymek("Nowhere to run,\nGrimalkin!", kot.x, kot.y, 2.9) elseif t >= 2.85 and t < 4.35 then N.dymek("A dead end? Lovely.\nI have a bone to pick.", sx, sy, 5.6, true) end
	if T < 3.1 then WEJ.trex.f(w, max(0, T))
	else
		local e = min(1, (T - 3.1) / .55) w.pod, w.skl = nil, nil w.rot = G.kat(kot.x - X, kot.y - Y)
		if e < 1 then w.stan, w.z = "skok", sin(e * pi) * 2.4 if raz("hop") then G.dzwiek("zryw", 1, .6) end
		else w.z = 0 ryk(w, "ryk2", .55) if raz("lad") then G.dzwiek("uderzenie", 1, .5) G.dzwiek("rozpad", .8, .7) G.wstrzas(13) pyl(X, Y, 2.6, 36, KOSC, 8) end end
	end
end }
-- śmierć bossa: { dl = ile trwa, f(w, t, N) ustawia bossa na chwilę t, tempo = jak szybko płynie wtedy gra (.3), cicho = bez wspólnego wybuchu na końcu }. Kto tu nie ma wpisu, miga i pęka jak dawniej.
local SMIERC = {}
for k, f in require(script.Parent.Kanaly).SMIERC do SMIERC[k] = f end -- bossowie kanałów
-- druga faza (T[typ].druga = nowy typ, a w nim pierw = stary): { dl, zm = kiedy stary model zamienia się w nowy, im = kiedy widać nowe imię, pod = drugi wiersz, f(w, t, N) }; miejsce bossa: w.sx, w.sy
local PRZEM = {}
for _, m in { require(script.Parent.Las), require(script.Parent.Zlom), require(script.Parent.Muzeum) } do
	for k, f in m.SMIERC or {} do SMIERC[k] = f end
	for k, f in m.PRZEM or {} do PRZEM[k] = f end
end
Sc.SMIERC, Sc.PRZEM = SMIERC, PRZEM
Sc.WEJ = WEJ
function Sc.kto() return s and s.w end -- kto właśnie wchodzi na scenę
-- w wchodzi na scenę; pod = drugi wiersz pod imieniem, kon() = po wszystkim
function Sc.wejscie(w, pod, kon)
	local d = WEJ[w.typ]
	if not d then kon() return end
	if d.pelna and not wid[w.typ] and d.pelna.gdy() then d = d.pelna end
	kot.scena = { v = 0 }
	kot.anim, kot.t, kot.blok, kot.zz, kot.vx, kot.vy = "stoi", 0, false, 0, 0, 0
	kot.cel = G.kat(w.dx - kot.x, w.dy - kot.y)
	s = { w = w, t = 0, v = wid[w.typ] and 2 or 1, d = d, pod = pod:upper(), kon = kon, by = {} }
	wid[w.typ] = true
	d.f(w, 0, N)
end
-- filmik bez bossa, np. przy strzeżonej skrzyni: w = { dx, dy, x, y, hp = 1, bt = { n = napis } }, d = { dl, im, f }
function Sc.wlasna(w, d, pod, kon)
	kot.scena = { v = 0 }
	kot.anim, kot.t, kot.blok, kot.zz, kot.vx, kot.vy = "stoi", 0, false, 0, 0, 0
	kot.cel = G.kat(w.dx - kot.x, w.dy - kot.y)
	s = { w = w, t = 0, v = 1, d = d, pod = pod:upper(), kon = kon, by = {} }
	d.f(w, 0, N)
end
-- pierwsza faza padła: scena przemiany; podmien() zamienia bossa w jego drugą postać, kon() = po wszystkim
function Sc.przemiana(w, podmien, kon)
	local d = PRZEM[w.typ]
	w.sx, w.sy = w.x, w.y
	if not d then podmien() kon() return end
	kot.scena = { v = 0 }
	kot.anim, kot.t, kot.blok, kot.zz, kot.vx, kot.vy = "stoi", 0, false, 0, 0, 0
	kot.cel = G.kat(w.x - kot.x, w.y - kot.y)
	s = { w = w, t = 0, v = 1, d = d, pod = (d.pod or "it is not over yet"):upper(), kon = kon, by = {}, zm = podmien, faza = true }
	d.f(w, 0, N)
end
-- w właśnie padł
function Sc.zgon(w, kon)
	if not w.bt then kon() return end
	w.kona, w.pod, w.gl, w.lod, w.skl = true, nil, nil, nil, nil
	w.stan = w.typ == "szlamkrol" and "stoi" or "ryczy"
	k = { w = w, t = 0, kon = kon, n = O.gdzie, i = 0, d = SMIERC[w.typ], by = {} }
	w.sx, w.sy = w.x, w.y
end
-- f() dopiero po scenie śmierci w, żeby napisy i łup jej nie zasłaniały; gdy sceny nie ma, od razu
function Sc.potem(w, f)
	if not (k and k.w == w) then f() return end
	local a = k.kon
	k.kon = function() f() a() end
end
-- wołane co klatkę; oddaje, ile razy wolniej płynie teraz czas gry
function Sc.krok(dt)
	if s then
		local w, d = s.w, s.d
		s.t += dt * s.v
		kot.niet = max(kot.niet, .4)
		if s.zm and s.t >= (d.zm or d.dl * .5) then local f = s.zm s.zm = nil f() end
		d.f(w, min(s.t, d.dl), N)
		if s.t >= d.dl or w.hp <= 0 then
			if s.zm then local f = s.zm s.zm = nil f() end
			w.pod, w.skl, w.an, w.fr, w.gl, w.z, w.x, w.y = nil, nil, nil, nil, nil, 0, s.faza and w.sx or w.dx, s.faza and w.sy or w.dy
			w.stan, w.t = "stoi", w.typ == "szlamkrol" and .5 or 0
			w.odp = .5
			kot.scena = nil kot.niet = max(kot.niet, 1)
			local f = s.kon s = nil f()
		end
	end
	if not k and (s or next(AKT)) then schodza() end
	if k then
		local w = k.w
		k.t += dt
		local tu = O.gdzie == k.n
		kot.niet = max(kot.niet, .5) -- to, co jeszcze leci, już nie rani
		if k.d and k.t < k.d.dl and tu then
			w.bl = 0
			k.d.f(w, k.t, N) schodza()
			return k.d.tempo or .3
		end
		if not k.d and k.t < 1.15 and tu then
			w.bl = k.t % .13 < .07 and .1 or 0
			if k.t > k.i * .16 then
				k.i += 1 local wys = w.bt.wys or 4
				for _ = 1, 7 do G.kostka(w.x + g:NextNumber(-1, 1) * w.r, w.y + g:NextNumber(-1, 1) * w.r, g:NextNumber(.4, wys), w.bt.kol[g:NextInteger(1, #w.bt.kol)], 7) end
				G.wstrzas(2 + k.i * .7) G.dzwiek("uderzenie", .5, .8 + k.i * .09)
			end
			return .22
		end
		w.kona, w.bl = nil, 0
		if tu and not (k.d and k.d.cicho) then
			G.dzwiek("wielkie", 1, .8) G.dzwiek("rozpad", 1, .7) G.wstrzas(12)
			for i = 0, 2 do G.krag(w.x, w.y, 7 - i * 1.8, .5 + i * .12) end
			for _ = 1, 60 do G.kostka(w.x + g:NextNumber(-1.4, 1.4), w.y + g:NextNumber(-1.4, 1.4), g:NextNumber(.3, w.bt.wys or 4), w.bt.kol[g:NextInteger(1, #w.bt.kol)], 10) end
		end
		local f = k.kon k = nil f()
	end
	return 1
end
-- gdzie ma patrzeć kamera (nil = na kotka); px, py = gdzie patrzyłaby bez scenki
function Sc.kamera(ekran, px, py)
	if s then local X, Y = ekran(s.kx or s.faza and s.w.sx or s.w.dx, s.ky or s.faza and s.w.sy or s.w.dy) return X, Y - 34 end
	if k and O.gdzie == k.n then local X, Y = ekran(k.w.sx, k.w.sy) local e = k.d and .85 or .6 return px + (X - px) * e, py + (Y - 30 - py) * e end
	return px, py
end
function Sc.rysuj()
	local t, d = s.t, s.d
	local e = max(0, min(1, t * 4, (d.dl - t) * 4))
	local h = floor(O.FH * .12 * e * (2 - e))
	O.pkt(0, 0, O.FW, h, R.INK) O.pkt(0, O.FH - h, O.FW, h, R.INK)
	O.pkt(0, h, O.FW, 2, c(PAL.zlotoc)) O.pkt(0, O.FH - h - 2, O.FW, 2, c(PAL.zlotoc))
	if t > d.im then
		local q = min(1, (t - d.im) * 4.5) q = 1 - (1 - q) ^ 3
		local duzy = O.FH > 500
		local n = s.w.bt.n
		local r = duzy and O.dlN(n, 6) < O.FW - 60 and 6 or O.dlN(n, 4) < O.FW - 40 and 4 or 3
		local y = O.FH - floor(O.FH * .12) - (duzy and 74 or 46)
		for i = 0, (duzy and 84 or 52), 2 do O.pkt(0, y - (duzy and 34 or 22) + i, floor(O.FW * q), 1, R.INK) end
		local x = O.FW // 2 - floor((1 - q) * 160)
		O.napisSr(n, x, y - (duzy and 6 or 4), c(PAL.czerj), r)
		O.napisSr(s.pod, O.FW // 2 + floor((1 - q) * 160), y + (duzy and 32 or 18), R.PAP, 2)
	end
end
return Sc
