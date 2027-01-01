--!native
--!optimize 2
-- Ostatni boss gry: CERBERUS, pies Grimalkina, który przy portalu do kociego świata urósł w olbrzyma. Trzy etapy, każda głowa jeden: SPIKE (ogień, Pie5b1), DROOLER (ślina, Pie5b2) i OLD GROWL (cień i sny, Pie5b3). Pokonana głowa zasypia z językiem na wierzchu.
-- Tutaj: wpisy, sceny, rysowanie i portal. Nikt nie ginie: na końcu znów jest małym psem.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local Na, M, Rz = require(script.Parent.Pie4n), require(script.Parent.Pie5bm), require(script.Parent.Pie5bp)
local Ps = require(script.Parent.Piesek)
local E1, E2, E3 = require(script.Parent.Pie5b1), require(script.Parent.Pie5b2), require(script.Parent.Pie5b3)
local B = { T = {}, POC = Rz.POC, SCENKI = {}, SMIERC = {}, PRZEM = {}, port = 1 }
local sin, cos, pi, max, min, floor, rad = math.sin, math.cos, math.pi, math.max, math.min, math.floor, math.rad
local PAP, CZ, CZJ, ISK, SL, SLJ, FI, FIJ, ZL, NIE, DUJ = PAL.papier, PAL.i0law, PAL.i0lawj, PAL.i0iskr, PAL.i5sli, PAL.i5slij, PAL.i5fio, PAL.i5fioj, PAL.i5zlo, PAL.i5nie, PAL.i0duszj
local DYM, NIEB, FUT, GWI = { PAL.i5nin, PAL.i5ninj, PAL.i5fioc }, { NIE, PAL.i5niej, PAL.i5tra }, { PAL.i5psi, PAL.i5psij, PAL.i5psic }, { ZL, PAP, ISK }
local function cer(n, hp, bije, kol) return { n = n, hp = hp, bije = bije, exp = 460, zl = { 2400, 3000 }, r = 2.4, wys = 7, pas = 9.4, prog = 40, hoj = 7, od = 40, odr = 0, panc = 30, zyw = 15, boss = true, dud = true, kol = kol } end
B.T.i5cer, B.T.i5cer2, B.T.i5cer3 = cer("CERBERUS", 475000, 4.9, { CZ, CZJ, ISK, PAL.i5psi }), cer("CERBERUS: DROOLER", 475000, 4.9, { SL, SLJ, PAL.i5roz, PAL.i5psi }), cer("CERBERUS: OLD GROWL", 510000, 4.9, { FI, FIJ, PAL.i5nin, PAL.i5psi })
B.T.i5cer.druga, B.T.i5cer2.pierw, B.T.i5cer2.druga, B.T.i5cer3.pierw = "i5cer2", "i5cer", "i5cer3", "i5cer"
B.T.i5klod = { n = "HIT THE LOCK!", hp = 900, exp = 2, zl = { 1, 3 }, r = 1.4, wys = 3.8, pas = 5, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, stoi = true, dud = true, kol = { ZL, PAL.i5zloc, PAL.i5lan } }
B.T.i5banka = { n = "HIT TO POP", hp = 200, exp = 1, zl = { 1, 2 }, r = 1.1, wys = 3, pas = 4, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, dud = true, kol = { SL, SLJ, PAP } }
B.STANY = { "i5klapie", "i5trzepie", "i5lont", "i5hotdog", "i5tup", "i5kopie", "i5lize", "i5kaluze", "i5slizg", "i5banki", "i5smigla", "i5oddech", "i5szczek", "i5wycie", "i5owce", "i5sny", "i5trojka" }
local ET = { i5cer = 1, i5cer2 = 2, i5cer3 = 3 }
local G_, poc_ = nil, {}
local function mozg(w) return type(w.wol) == "table" and w.wol or {} end
function B.start(N, RU)
	G_, poc_ = N.G, N.poc
	local N1 = setmetatable({ RU_ = RU }, { __index = N })
	E1.start(N1, B) E2.start(N1, B) E3.start(N1, B)
end

-- ---------- poza na każdą chwilę: która głowa rządzi, co robi pies, klatka ----------
function B.poza(w, czas)
	local st, t, q, et = w.stan, w.t, mozg(w), ET[w.typ] local fa = w.fazaB or 1
	local c2 = floor(czas * 9) % 2
	if st == "idzie" then return et, "idzie", floor(w.faza) % 8 elseif st == "ryczy" then return et, "ryczy", c2 elseif st == "oglusz" then return et, "oglusz", floor(czas * 5) % 4
	elseif st == "i5klapie" then local te = .66 - fa * .05 return et, "klap", t < te + .36 and 0 or t < te + .54 and 1 or 2 elseif st == "i5trzepie" then return et, "trzep", floor(t * 14) % 4
	elseif st == "i5lont" then if t < .5 then return et, "nadyma", c2 elseif not q.pal then return et, "zieje", c2 end return et, "siad", floor(czas * 6) % 2
	elseif st == "i5hotdog" then return et, "szczek", t > .55 and t < .55 + (5 + fa) * .27 and (t - .55) % .27 < .14 and 1 or 0
	elseif st == "i5tup" then local n = 3 + fa if t > .55 + n * .62 then return et, "ryczy", c2 end return et, "tup", (q.nr_ or 0) % 2 == (q.str == 1 and 0 or 1) and 1 or 0
	elseif st == "i5kopie" then if q.gnat then return et, "siad", floor(czas * 8) % 2 end return et, "kopie", floor(t * 14) % 4
	elseif st == "i5lize" then return et, "lize", q.ug and t > q.ug + .5 and 1 or 0
	elseif st == "i5kaluze" then if t < 1.5 then return et, "szczek", floor(t * 6) % 2 end return et, "idzie", floor(czas * 14) % 8 elseif st == "i5slizg" then return et, "slizg", floor(t * 12) % 4
	elseif st == "i5banki" then return et, "nadyma", floor(t * 5) % 2 elseif st == "i5smigla" then return et, "smigla", floor(t * 14) % 4
	elseif st == "i5oddech" then local u = (t - .45 - .72) % .6 return et, t > 1.17 and u < .3 and "zieje" or "nadyma", c2
	elseif st == "i5szczek" then return et, "szczek", q.ug and t < q.ug + .3 and 1 or 0
	elseif st == "i5wycie" then if not q.sia then return et, "idzie", floor(czas * 14) % 8 end return et, "wyje", floor(czas * 6) % 2
	elseif st == "i5owce" then return et, "siad", floor(czas * 3) % 2 elseif st == "i5sny" then return et, "chrapie", floor(czas * 3) % 2
	elseif st == "i5trojka" then local k = q.kie_ or 1 local u = q.cz and t - q.cz or 0 if q.nr_ == 0 then return 1, "ryczy", c2 end return k, k == 2 and "lize" or "szczek", (k == 2 and u > .5 or k ~= 2 and u < .3) and 1 or 0
	elseif st == "scena" then return w.et_ or et, w.an or "stoi", w.fr or 0 end
	return et, "stoi", floor(czas * 3) % 4
end
local DUZO = { stoi = true, idzie = true } -- te pozy widać z szesnastu stron, reszta z ośmiu
local LICZ = {
	{ stoi = 4, idzie = 8, klap = 3, zieje = 2, nadyma = 2, tup = 2, kopie = 4, siad = 2, szczek = 2, trzep = 4, ryczy = 2, oglusz = 4 },
	{ stoi = 4, idzie = 8, lize = 2, szczek = 2, nadyma = 2, smigla = 4, zieje = 2, ryczy = 2, slizg = 4, oglusz = 4 },
	{ stoi = 4, idzie = 8, szczek = 2, siad = 2, chrapie = 2, ryczy = 2, wyje = 2, oglusz = 4 },
}
local PRZOD = { slizg = true, wyje = true } -- tylko przodem do widza
local function klucz(et, an, r, f) return `i5ce{et}{an}{r}/{f}` end
local function spis(et, ma, dodaj) for r = 0, 15 do for an, n in LICZ[et] do if (DUZO[an] == ma) and (ma or r % 2 == 0) and (not PRZOD[an] or r == 2) then for f = 0, n - 1 do dodaj(an, r, f) end end end end end
local nast = {} -- obrazki następnego etapu: liczą się po trochu w czasie sceny przemiany
local function doliczaj(duszek, et) if nast.et ~= et then nast = { et = et } spis(et, true, function(an, r, f) table.insert(nast, 1, { an, r, f }) end) spis(et, nil, function(an, r, f) table.insert(nast, { an, r, f }) end) end for _ = 1, 3 do local c = table.remove(nast) if c then duszek(klucz(et, c[1], c[2], c[3]), M.pies, c[2] * 22.5, et, c[1], c[3]) end end end
-- pies przed walką i po niej: { stopień z Piesek.luau, mnożnik }. 1-4 rośnie na olbrzyma, 8-5 maleje i z powrotem przechodzi przez swoje stopnie, aż znów jest wesołym kundelkiem
local SZC = { { 5, 1 }, { 5, 1.14 }, { 5, 1.3 }, { 5, 1.48 }, { 0, 1.15 }, { 2, 1.15 }, { 4, 1.05 }, { 5, 1.2 } }
local function szczeniak(duszek, r, an, f, k) return duszek(`i5szcz{an}{r}{f}{k}`, Ps.rys, r * 22.5, an, f, SZC[k][1], true, SZC[k][2]) end
function B.rysuj(w, duszek, czas, r)
	if w.typ == "i5klod" then local f = w.bl > 0 and 3 + floor(czas * 16) % 2 or floor(czas * 4) % 2 return duszek(`i5klodz{f}`, Rz.klodka, f) end
	if w.typ == "i5banka" then local f = floor(czas * 4 + w.faza) % 2 return duszek("i5banka" .. f, Rz.banka, f) end
	if w.przem and w.stan == "scena" and w.hp > 0 and ET[w.typ] < 3 then doliczaj(duszek, ET[w.typ] + 1) end
	if w.stan == "i5niema" then return duszek("i5cernic", Rz.nic) end
	if w.stan == "scena" and w.maly then return szczeniak(duszek, r, w.an, floor(w.fr) % 4, w.maly) end
	local et, an, f = B.poza(w, czas) if PRZOD[an] or an == "spi" or an == "ziewa" then r = 2 elseif not DUZO[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(klucz(et, an, r, f), M.pies, r * 22.5, et, an, f)
end
function B.zadania(d)
	for et = 1, 3 do spis(et, true, function(an, r, f) d(klucz(et, an, r, f), M.pies, r * 22.5, et, an, f) end) end
	spis(1, nil, function(an, r, f) d(klucz(1, an, r, f), M.pies, r * 22.5, 1, an, f) end)
	for f = 0, 15 do d("i5wir" .. f, Rz.POC.i5wir, f) d("i5jezyk" .. f, Rz.POC.i5jezyk, f) d("i5jezyk" .. f + 16, Rz.POC.i5jezyk, f + 16) end
	for f = 0, 4 do d("i5klodz" .. f, Rz.klodka, f) end for f = 0, 1 do d("i5banka" .. f, Rz.banka, f) end
end

-- ---------- portal, język, kłódki, sen: wszystko, co nie jest samym psem ----------
local por, porT, zamT = 1, 0, nil -- jak szeroki jest teraz portal; kiedy zatrzasnęły się łańcuchy
local PO = E3.PO
function B.srodek() local z = O.zlozona("pie5") return z and z.arena end
local function boss() return Na.szukaj(G_, "i5cer", "i5cer2", "i5cer3") end
local function lin(a, b, e) return a + (b - a) * e end
local function jezor(dodaj, duszek, w, a, r0, r1) local x, y = G_.kier(a) local k = floor(a / 22.5 + .5) % 16 local n = max(1, floor((r1 - r0) / 1.7)) for i = 0, n do local f = i == n and k + 16 or k local r = r0 + i * 1.7 dodaj(duszek("i5jezyk" .. f, Rz.POC.i5jezyk, f), { x = w.x + x * r, y = w.y + y * r }, .5 + max(0, 1.6 - i * .5)) end end
function B.duszki(dodaj, duszek, czas)
	if not G_ then return end
	local s = B.srodek() if not s then return end
	local w = boss() if w and w.hp > 0 and w.stan ~= "scena" then B.kon = nil end if B.kon then B.port = 0 elseif not w or w.hp <= 0 or w.stan ~= "scena" and w.typ ~= "i5cer3" then B.port = 1 end
	-- portal: wielkość goni za tym, co ustawiła walka
	local dt = min(.1, max(0, czas - porT)) porT = czas por += max(-3 * dt, min(1.6 * dt, B.port - por))
	local X, Y = s.x + PO[1] - .4, s.y + PO[2] + .4
	if B.kon and por < .15 then if not zamT then zamT = czas end dodaj(duszek("i5zamek" .. (czas % 3 < .2 and 1 or 0), Rz.POC.i5zamek, czas % 3 < .2 and 1 or 0), { x = X, y = Y }, 1.1 + max(0, 1 - (czas - zamT) * 4) * 4)
	else zamT = nil local f = floor(min(3, max(0, por + .3))) * 4 + floor(czas * 7) % 4 dodaj(duszek("i5wir" .. f, Rz.POC.i5wir, f), { x = X, y = Y }, 1.1 + sin(czas * 2) * .08) end
	if B.kon then local r = czas % 6 local an, f = B.kon[3] or r < 4 and "siedzi" or r < 5.2 and "stoi" or "wyje", floor(czas * (B.kon[3] and 12 or 6)) % 4 dodaj(szczeniak(duszek, B.kon[3] and 14 or 2, an, f, 5), { x = B.kon[1], y = B.kon[2] }, 0) end
	if not w or w.hp <= 0 and not w.kona then return end
	-- zatrzaśnięte kłódki
	if B.zam and w.typ == "i5cer3" then for _, z in B.zam do dodaj(duszek("i5klodz2", Rz.klodka, 2), { x = z[1], y = z[2] }, max(0, .3 - (czas - z[3])) * 4) end end
	-- liźnięcie: język wystrzela na całą arenę i wraca
	local j = B.jez if j then local u = czas - j.t if u > .42 or j.w ~= w or w.hp <= 0 then B.jez = nil else jezor(dodaj, duszek, w, j.a, 3.2, 3.2 + (j.dl - 3.2) * (u < .08 and u / .08 or u < .22 and 1 or 1 - (u - .22) / .2)) end end
	local m = B.smig if m then if w.stan ~= "i5smigla" then B.smig = nil else for i = 0, m.n - 1 do jezor(dodaj, duszek, w, m.a + i * 360 / m.n, 2.4, m.r) end end end
	-- śpiące głowy: literki z nad nosem
	local et = w.stan == "scena" and (w.et_ or ET[w.typ]) or ET[w.typ]
	if w.stan ~= "i5niema" and not w.maly and w.stan ~= "i5trojka" and et > 1 then
		local r = rad(w.rot) local x, y = G_.kier(w.rot)
		for i = 1, et > 3 and 3 or et - 1 do local b = (i == 3 and 0 or i == 1 and -2.4 or 2.4) for k = 0, 1 do local u = (czas * .45 + i * .37 + k * .5) % 1 dodaj(duszek("i5zet" .. (k * 2 + floor(czas * 3) % 2), Rz.POC.i5zet, k * 2 + floor(czas * 3) % 2), { x = w.x + cos(r) * b + x * 2 + u * .9, y = w.y + sin(r) * b + y * 2 + u * .9 }, w.z + 4.6 + u * 3) end end
	end
end
function B.podloga(ekran) if G_ then E1.podloga(ekran, B, G_) E3.podloga(ekran, B, poc_) end Na.napisy(ekran) end
function B.czysc() B.jez, B.smig, B.lont, B.zam, B.kon, B.port = nil, nil, nil, nil, nil, 1 por = 1 end

-- ---------- sceny ----------
-- Pies, którego zna się z poprzednich światów, truchta od portalu, siada i szczeka; dwie boczne głowy jeszcze śpią. Portal błyska, pies rośnie, rośnie i rośnie. Trzy głowy patrzą na siebie: żadna się tego nie spodziewała.
B.SCENKI.i5cer = { dl = 7, im = 5.2, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol, w.pod, w.z, w.stan, w.maly, w.rot, w.et_ = 1, nil, nil, 0, "scena", 1, 45, nil w.x, w.y = w.dx, w.dy
	if t < 1.5 then local e = t / 1.5 w.x, w.y = lin(w.dx - 10, w.dx, e), lin(w.dy + 10, w.dy, e) w.an, w.fr = "idzie", floor(t * 12) % 4 B.port = 1 if N.raz("nu" .. floor(t * 5)) then G.dzwiek("g_nozki", .5, 1.3) end
	elseif t < 2.4 then w.an, w.fr = t > 1.8 and t < 2.1 and "wyje" or "siedzi", floor(t * 8) % 4 if t > 1.8 and N.raz("arf") then G.dzwiek("g_wilk", .7, 2) end
	elseif t < 3.2 then w.rot, w.an, w.fr = 225, "stoi", floor(t * 10) % 4 B.port = 3 if N.raz("bl") then G.dzwiek("g_portal", 1.2, .7) G.dzwiek("g_p5blask", 1, .7) G.wstrzas(6) end if N.raz("isk" .. floor(t * 8)) then N.pyl(w.dx + PO[1], w.dy + PO[2], 3, 12, NIEB, 10, 3) end
	elseif t < 4.1 then
		local k = min(4, 1 + floor((t - 3.2) / .24)) w.maly, w.an, w.fr = k, "warczy", floor(t * 16) % 4 w.x += sin(t * 60) * .1
		if N.raz("ro" .. k) then G.dzwiek("g_brzuch", 1, 1 - k * .12) G.dzwiek("g_wilk", .9, 1.8 - k * .3) G.wstrzas(3 + k * 2) G.krag(w.x, w.y, 2 + k * 1.6, .4) N.pyl(w.x, w.y, 1 + k * .5, 10 + k * 5, FUT, 8, 1) end
	else
		w.maly = nil B.port = 1
		if N.raz("bum") then G.dzwiek("wielkie", 1.3, .6) G.dzwiek("rozpad", 1, .7) G.wstrzas(14) N.pyl(w.x, w.y, 4, 60, FUT, 12, 2) N.pyl(w.x, w.y, 4, 30, NIEB, 11, 4) for i = 1, 3 do G.krag(w.x, w.y, 4 + i * 3, .4 + i * .1) end end
		if t < 5.2 then local k = t < 4.5 and 1 or t < 4.85 and 2 or 3 w.et_, w.an, w.fr = k, "stoi", floor(t * 6) % 4 w.rot = ({ 67.5, 22.5, 45 })[k] if N.raz("gl" .. k) then G.dzwiek(({ "g_borsuk", "g_slina", "g_miech" })[k], .9, ({ .8, 1.1, .6 })[k]) end
		else w.et_, w.an, w.fr = 1, "ryczy", floor(t * 9) % 2 if N.raz("ryk") then G.dzwiek("g_lew", 1.4, .5) G.dzwiek("g_smok", 1, .6) G.wstrzas(13) end if N.raz("rk" .. floor(t * 5)) then G.krag(w.x, w.y, 6 + (t % 1) * 7, .45) N.pyl(w.x, w.y, 4, 8, { CZ, CZJ, ISK }, 9, 2) end end
	end
end }
-- SPIKE wypuszcza dym, ziewa i zasypia. DROOLER rozgląda się, kto teraz rządzi. Długo to trwa, zanim zrozumie, że on.
B.PRZEM.i5cer = { dl = 6.6, zm = 3, im = 4.7, pod = "nobody ever let him drive before", f = function(w, t, N)
	local G = N.G w.x, w.y, w.z, w.stan, w.rot, w.maly = w.sx, w.sy, 0, "scena", 45, nil
	if t < 1.2 then w.et_, w.an, w.fr = 1, "oglusz", floor(t * 6) % 4 if N.raz("dy" .. floor(t * 6)) then N.pyl(w.x + 2, w.y - 2, 1.4, 8, DYM, 5, 4) end if N.raz("ka") then G.dzwiek("g_p5kaszel", 1.1, .7) G.dzwiek("g_syk", 1, .8) end
	elseif t < 2.4 then w.et_, w.an, w.fr = 1, "ziewa", 0 if N.raz("zi") then G.dzwiek("g_p5wdech", 1.2, .5) end
	elseif t < 4.6 then -- cisza, spojrzenie w lewo, w prawo, za siebie
		w.et_, w.an, w.fr = 2, t < 3 and "siad" or "stoi", floor(t * 5) % (t < 3 and 2 or 4) w.rot = t < 3 and 45 or t < 3.4 and 112.5 or t < 3.8 and 337.5 or 45 if N.raz("plum") then G.dzwiek("cialo", 1.1, .6) G.dzwiek("g_borsuk", .7, .5) G.wstrzas(5) end
		if t > 3 and N.raz("hm" .. floor(t * 2.5)) then G.dzwiek("g_slina", .6, 1.2) end if t > 4 and N.raz("aha") then G.dzwiek("g_p5znak", 1.1, 1.2) end
	else w.et_, w.an, w.fr = 2, "ryczy", floor(t * 8) % 2 w.z = math.abs(sin((t - 4.6) * 7)) * 1.8 if N.raz("ha") then G.dzwiek("g_wilk", 1.3, .9) G.dzwiek("wiwat", .6, 1) end if N.raz("hop" .. floor((t - 4.6) * 7 / pi)) then G.dzwiek("uderzenie", .9, .7) G.dzwiek("g_plusk", .8, .8) G.wstrzas(6) N.pyl(w.x, w.y, 3, 26, { SL, SLJ, PAL.i5slic }, 9, 1) end end
end }
-- DROOLER zasypia w pół machnięcia ogonem. Robi się cicho. Trzecia głowa otwiera jedno oko, potem drugie, i odchrząkuje.
B.PRZEM.i5cer2 = { dl = 6.8, zm = 2.7, im = 4.6, pod = "finally. some quiet", f = function(w, t, N)
	local G = N.G w.x, w.y, w.z, w.stan, w.rot, w.maly = w.sx, w.sy, 0, "scena", 45, nil
	if t < 1.1 then w.et_, w.an, w.fr = 2, "oglusz", floor(t * 6) % 4 if N.raz("pi") then G.dzwiek("g_piskK", 1, .8) end
	elseif t < 2.1 then w.et_, w.an, w.fr = 2, "ziewa", 0 if N.raz("zi") then G.dzwiek("g_p5wdech", 1.2, .7) G.dzwiek("g_babelki", .8, .7) end
	elseif t < 3.9 then w.et_, w.an, w.fr = 3, t < 3.2 and "chrapie" or "siad", floor(t * 2) % 2 if N.raz("plum") then G.dzwiek("cialo", 1.1, .6) G.wstrzas(5) end if t > 3.2 and N.raz("ok") then G.dzwiek("g_p5kaszel", 1, .5) end
	elseif t < 4.6 then w.et_, w.an, w.fr = 3, "szczek", t > 4.2 and 1 or 0 if t > 4.2 and N.raz("wo") then G.dzwiek("g_wilk", 1.4, .45) G.wstrzas(8) N.pyl(w.x + 3, w.y - 3, 2, 20, { FI, FIJ, PAL.i5nin }, 8, 3) end
	else w.et_, w.an, w.fr = 3, "wyje", floor(t * 6) % 2 B.port = 2 if N.raz("wy") then G.dzwiek("g_wycie", 1.3, .55) G.dzwiek("g_portal", 1, .5) G.wstrzas(7) end if N.raz("kr" .. floor(t * 3)) then G.krag(w.x, w.y, 5 + (t - 4.6) * 4, .6) N.pyl(w.dx + PO[1], w.dy + PO[2], 3, 10, NIEB, 9, 3) end end
	if t > 6.7 then B.port = 1 end
end }
-- Kołysanka od trzech kociaków. Trzy głowy ziewają po kolei, pies kręci się trzy razy jak przed każdą drzemką, kładzie się i maleje. Portal zamyka się od właściwej strony, a mały pies siada i macha ogonem.
B.SMIERC.i5cer3 = { dl = 10.4, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.x, w.y, w.z, w.pod, w.stan, w.rot, w.maly = w.sx, w.sy, 0, nil, "scena", 45, nil B.zam = nil
	if N.raz("st") then local l = G.poc() for i = #l, 1, -1 do if l[i].kto == w and not l[i].wy then table.remove(l, i) end end end -- owce i hot dogi z ostatniego ataku znikają
	local function nuta(i) if N.raz("nu" .. i) then G.dzwiek("g_dzwon", .5, ({ 1.2, 1, 1.2, 1, 1.35, 1.2, 1 })[i % 7 + 1]) table.insert(G.poc(), { wy = true, typ = "i5nuta", x = w.x, y = w.y, z = 2, t = 0, dl = .9, stoi = true, fr = function(p) local u = p.t / .9 local a = i * 2.1 p.x, p.y, p.z = w.sx + cos(a) * (3 + u * 2), w.sy + sin(a) * (3 + u * 2), 3 + u * 5 return (i % 3 * 4 + floor(p.t * 8) % 2 * 3) % 6 end }) end end
	if t < 6 then nuta(floor(t * 2.6)) end
	if t < 1.3 then w.et_, w.an, w.fr = 3, "oglusz", floor(t * 5) % 4
	elseif t < 3.1 then local k = t < 2.2 and 3 or 2 w.et_, w.an, w.fr = k, "ziewa", 0 if N.raz("zi" .. k) then G.dzwiek("g_p5wdech", 1.1, .3 + k * .1) end
	elseif t < 4.6 then w.et_, w.an, w.fr = 3, "idzie", floor(t * 12) % 8 w.rot = 45 + (t - 3.1) / 1.5 * 1080 if N.raz("ob" .. floor(t * 6)) then G.dzwiek("g_kroki", .7, .8) N.pyl(w.x, w.y, 2.4, 4, { PAL.i5murj, PAL.i5mur }, 4) end
	elseif t < 6 then w.et_, w.an, w.fr = 4, "spi", floor(t * 2) % 2 if N.raz("bec") then G.dzwiek("cialo", 1.2, .5) G.wstrzas(6) N.pyl(w.x, w.y, 3, 26, { PAL.i5murj, PAL.i5mur }, 6) end if N.raz("ch" .. floor(t * 1.2)) then G.dzwiek("g_borsuk", .7, .45) end
	else
		local k = t < 6.3 and 4 or t < 6.55 and 3 or t < 6.8 and 2 or 1 w.maly = 4 + k
		if N.raz("ma" .. k) then G.dzwiek("g_pop", 1, .7 + (4 - k) * .2) N.pyl(w.x, w.y, k * .7, 8 + k * 7, GWI, 7, 1) if k == 4 then N.pyl(w.x, w.y, 4, 50, FUT, 10, 2) G.dzwiek("wielkie", .8, 1.3) end end
		w.an, w.fr = t > 8.3 and t < 8.6 and "wyje" or "siedzi", floor(t * 7) % 4
		if t > 7.2 then local e = min(1, max(0, t - 9.3) / .9) B.kon = { w.sx - 3 * e, w.sy - 3 * e, e > 0 and e < 1 and "idzie" or nil } w.stan = "i5niema" w.maly = nil if N.raz("br") then G.dzwiek("g_p5brama", 1.2, .5) end if t > 7.9 and N.raz("lo") then G.dzwiek("g_p5lancuch", 1.2, .8) G.dzwiek("wielkie", .8, 1) G.wstrzas(7) N.pyl(w.dx + PO[1], w.dy + PO[2], 2, 26, GWI, 8, 3) end end
		if t > 8.3 and N.raz("arf") then G.dzwiek("g_wilk", .8, 2) end
		if t > 8.7 and N.raz("ser") then G.dzwiek("poziom", 1, 1.1) G.dzwiek("wiwat", .8, 1) table.insert(G.poc(), { wy = true, typ = "i5sercp", x = w.sx, y = w.sy, z = 3, t = 0, dl = 1.6, stoi = true, fr = function(p) p.z = 2.6 + p.t * 1.2 return floor(p.t * 5) % 2 end }) end
	end
	if t < 7.2 then B.port = 1 end
end }
return B
