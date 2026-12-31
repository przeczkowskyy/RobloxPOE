--!native
--!optimize 2
-- Moce unikatów: co robią rzeczy z Unikaty.luau. Każda moc ma nazwę (d.mocN), a Postac.licz zbiera je w Po.S.moc. Zlecił Paweł 31.12.2026; same moce to nasza propozycja.
-- Moce, które tylko zmieniają liczby (szklo, skarpety, wloczka), są w Postac.licz, a te od strzałów (igła, puszka, jez, oko, slepie) w Czary.luau.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local Po, Cz, St = require(script.Parent.Postac), require(script.Parent.Czary), require(script.Parent.Stany)
local Mc = {}
local floor, sin, cos, min, max, pi, sqrt = math.floor, math.sin, math.cos, math.min, math.max, math.pi, math.sqrt
local g = Random.new()
local G, kot = nil, nil -- kot, wrogowie, zran, ubytek, atak, kostka, dzwiek, krag, wstrzas, liczba, napis, monety, czas
local c = O.c
local cZIE, cZOL, cPAP, cOS, cLOD, cOGN, cBLY, cUNI = c(PAL.zielj), c(PAL.zloto), c(PAL.papier), c(PAL.oslona), c(PAL.zimnoj), c(PAL.ogienj), c(PAL.blyskj), c(PAL.unikj)
function Mc.start(x) G = x kot = x.kot end

local s = {} -- liczniki i zegary mocy
local slady = {} -- płonący ślad po przewrocie
local WT = { um = true, wt = true, lk = true } -- cios z mocy: nie nakręca innych mocy i nie zatrzymuje obrazu
-- silny przeciwnik: boss, ulepszony albo wielki
local function silny(w) return w.k > 1 or w.el ~= nil or w.bt ~= nil and (w.bt.boss or (w.bt.hoj or 1) > 5) or false end
local function zyje(w) return w.hp > 0 and not w.ukr and not w.pod end
-- obrażenia mocy: od czarów z kosturem w łapie, od broni przy każdej innej
local function sila(k) local S = Po.S return S.typ == "rozdzka" and g:NextNumber(S.cmin, S.cmax) * k or G.atak(k) end
local function obok(x, y, ro, f, bez)
	for _, w in table.clone(G.wrogowie) do
		if w ~= bez and zyje(w) then
			local dx, dy = w.x - x, w.y - y
			local d = sqrt(dx * dx + dy * dy)
			if d - w.r < ro then f(w, dx / max(d, .1), dy / max(d, .1), d) end
		end
	end
end
-- najbliżsi, najwyżej n
local function najblizsi(x, y, ro, n, bez)
	local l = {}
	obok(x, y, ro, function(w, _, _, d) table.insert(l, { w, d - w.r }) end, bez)
	table.sort(l, function(a, b) return a[2] < b[2] end)
	for i = #l, n + 1, -1 do l[i] = nil end
	return l
end
-- co który atak: kilku trafionych jednym zamachem to jeden atak
local function co(k, n)
	local t = G.czas()
	if t - (s[k .. "T"] or -9) < .13 then return false end
	s[k .. "T"] = t
	s[k] = (s[k] or 0) + 1
	if s[k] < n then return false end
	s[k] = 0
	return true
end
local function odstep(k, t) if G.czas() - (s[k] or -999) < t then return false end s[k] = G.czas() return true end
local function lecz(ile) local q = min(kot.mhp - kot.hp, ile) if q > 0 then kot.hp += q end return q end
local function slaby() return kot.hp < kot.mhp * .5 end

-- ---------- ciosy kotka ----------
-- mnożnik ciosu; o jak w zran
function Mc.przed(w, kryt, o)
	local M = Po.S.moc
	if not next(M) then return 1 end
	local m, wt = 1, o and o.wt
	local duzy = silny(w)
	if duzy and M.olbrzym then m *= 1.3 end
	if duzy and M.kucharz and w.hp < w.mhp * .2 then m *= 1.5 end
	if M.piekarnik and w.og then m *= 1.25 end
	if M.tlum then m *= 1 + .06 * min(6, s.tlum or 0) end
	if M.glod and G.czas() < (s.glodT or 0) then m *= 1 + .03 * s.glod end
	if M.pomysl and o and o.um and not wt then m *= 1.5 end
	if M.trzynascie and not wt then
		s.trz = (s.trz or 0) + 1
		if s.trz >= 13 then
			s.trz = 0 m *= 5
			G.napis("UNLUCKY 13!", cUNI) G.dzwiek("wezel", .8, .7) G.krag(w.x, w.y, 2, .35, cUNI, true)
			for _ = 1, 10 do G.kostka(w.x, w.y, 1.2, g:NextInteger(0, 1) == 1 and PAL.czarny or PAL.unik, 6, .3) end
		end
	end
	return m
end
-- żywioły ciosu: { { żywioł albo false, ile }, ... }
function Mc.zywioly(cz)
	if Po.S.moc.humor and s.humor then for _, q in cz do if q[1] == s.humor then q[2] *= 1.6 end end end
end
function Mc.trafil(w, suma, kryt, o, dx, dy)
	local M = Po.S.moc
	if not next(M) then return end
	if M.kucharz and w.hp > 0 and w.hp < w.mhp * .2 and w.typ ~= "kulka" and not silny(w) then
		G.ubytek(w, { { false, w.hp } })
		G.krag(w.x, w.y, 1.6, .25, cPAP, true) for _ = 1, 6 do G.kostka(w.x, w.y, 1, PAL.czer, 5, .28) end
	end
	if o and o.wt then return end
	local um, lk, S = o and o.um, o and o.lk, Po.S
	if not um then
		if M.pazur and co("pazur", 3) then
			for i = 1, 2 do St.pozniej(.08 * i, function()
				if not zyje(w) then return end
				G.zran(w, G.atak(.5), dx, dy, 3, nil, WT) G.dzwiek("ciecie2", .6, 1.35, .04)
				for q = -1, 1 do G.kostka(w.x + q * .4, w.y - q * .4, 1 + i * .5, PAL.stalj, 4, .22) end
			end) end
		end
		if M.sardynka and co("sard", 4) then
			for i = 0, 3 do G.krag(kot.x, kot.y, 8 - i * 1.9, .45 + i * .05, i % 2 == 0 and cZOL or cPAP) end
			for i = 0, 23 do local a = i * pi / 12 G.kostka(kot.x + cos(a) * 5, kot.y + sin(a) * 5, .1, ({ PAL.piasek, PAL.skala, PAL.stalj })[i % 3 + 1], 6) end
			G.wstrzas(8) G.dzwiek("uderzenie", 1, .75)
			obok(kot.x, kot.y, 8, function(v, x, y) G.zran(v, G.atak(1), x, y, 9, nil, WT) end, w)
		end
		if M.burza and S.typ == "luk" then
			for _, q in najblizsi(w.x, w.y, 7, 3, w) do
				local v = q[1]
				Cz.grom(w.x, w.y, 1.2, v.x, v.y, 1.2)
				G.zran(v, G.atak(.5), (v.x - w.x) / max(q[2], .5), (v.y - w.y) / max(q[2], .5), 3, "blysk", WT)
			end
		end
	end
	if not kryt or lk then return end
	if M.gwiazda and odstep("gwT", .3) then
		local x, y = w.x, w.y
		Cz.gwiazdaSpada(x, y, function()
			Cz.wybuch(x, y, "blysk", 1.1) G.krag(x, y, 2.8, .35, cZOL, true) G.dzwiek("wybuch", .7, 1.3, .05) G.wstrzas(3)
			obok(x, y, 2.8, function(v, a, b) G.zran(v, g:NextNumber(Po.S.cmin, Po.S.cmax) * 1.5, a, b, 6, nil, WT) end)
		end)
	end
	if M.bokser then s.boks, s.boksT = G.czas() < (s.boksT or 0) and min(6, s.boks + 1) or 1, G.czas() + 4 end
	if M.zlodziej and w.typ ~= "kulka" and not w.tren and not w.jalowy and not w.bezl and odstep("zlT", .6) then G.monety(w.x, w.y, g:NextInteger(1, 2) + kot.lvl // 10) end
end
function Mc.zginal(w)
	local M = Po.S.moc
	if not next(M) then return end
	if M.glod then
		s.glod, s.glodT = G.czas() < (s.glodT or 0) and min(10, s.glod + 1) or 1, G.czas() + 8
		local q = lecz(kot.mhp * .05)
		if kot.hp > 0 and q >= 1 then kot.puls = 1 G.liczba("+" .. floor(q + .5), kot.x, kot.y, 3.4, cZIE, 2) end
	end
	if M.zima then
		local x, y = w.x, w.y
		for i = 0, 6 do Cz.lod(x + cos(i * .9) * 1.4, y + sin(i * .9) * 1.4, .95, i * .02) end
		G.krag(x, y, 3.2, .35, cLOD) G.dzwiek("lod", .7, 1.1, .05)
		-- wielkich tylko mocno wychładza, żeby bossowie nie stali bez końca w lodzie
		obok(x, y, 2.6, function(v) St.doloz(v, "zimno", 1, St.prog(v) * (silny(v) and .3 or 1)) end, w)
	end
end
function Mc.tempo() return Po.S.moc.bokser and G.czas() < (s.boksT or 0) and 1 + .08 * s.boks or 1 end
function Mc.krad() return Po.S.moc.kiel and slaby() and 3 or 1 end
function Mc.szyb() return Po.S.moc.ucieczka and slaby() and 1.4 or 1 end
function Mc.unik() return Po.S.moc.ucieczka and slaby() and 25 or 0 end
-- mikstury z głodnymi spodniami albo kłem dają połowę
function Mc.mikstury() local M = Po.S.moc return (M.glod or M.kiel) and .5 or 1 end

-- ---------- obrona ----------
-- bańka: zatrzymuje cały cios; true = nic się nie stało
function Mc.banka()
	if not Po.S.moc.babel or G.czas() < (s.babT or 0) then return false end
	s.babT, s.babJ = G.czas() + 8, false
	kot.niet = max(kot.niet, .6)
	G.napis("BUBBLE!", cOS) G.dzwiek("blokz", .7, 1.5) G.krag(kot.x, kot.y, 1.8, .3, cOS, true)
	for i = 0, 13 do G.kostka(kot.x + cos(i) * .9, kot.y + sin(i) * .9, .6 + i % 4 * .5, i % 2 == 0 and PAL.oslona or PAL.oslonaj, 5, .24) end
	return true
end
function Mc.obrona()
	local M = Po.S.moc
	return (M.kanapa and (s.stoi or 0) > 1 and .55 or 1) * (M.trzynascie and 1.15 or 1)
end
-- zablokowany cios; ile = jego siła przed pancerzem i tarczą
function Mc.odbil(kto, ile, dx, dy)
	if not Po.S.moc.pokrywa or not zyje(kto) then return end
	G.zran(kto, max(ile * 3, G.atak(1)), -dx, -dy, 12, nil, WT)
	G.krag(kto.x, kto.y, 1.6, .25, cPAP, true) G.dzwiek("blokz", 1, .8)
end
-- cios doszedł (także w tarczę)
function Mc.oberwal()
	if not Po.S.moc.kaktus then return end
	local od = g:NextNumber(0, 36)
	for i = 0, 9 do Cz.leci({ typ = "drz", rot = od + i * 36, v = 21, zyc = .34, r = .5, moc = 2, traf = function(p, v) G.zran(v, Po.S.kolc + sila(.5), p.dx, p.dy, 4, nil, WT) end }) end
	G.dzwiek("wbita", .8, 1.4, .05)
end
-- dziewięć żyć: zamiast paść, kotek zrywa się na nogi
function Mc.zycie()
	if not Po.S.moc.zycia or not odstep("zycT", 90) then return false end
	kot.hp = math.ceil(kot.mhp * .4) kot.niet, kot.puls = 2, 1
	G.napis("NINE LIVES!", cUNI) G.dzwiek("poziom", .9, .9) G.wstrzas(6)
	for i = 0, 2 do G.krag(kot.x, kot.y, 3 - i * .7, .45 + i * .08, i == 1 and cPAP or cUNI) end
	for i = 1, 24 do G.kostka(kot.x, kot.y, g:NextNumber(.3, 2.4), i % 3 == 0 and PAL.papier or i % 2 == 0 and PAL.unik or PAL.unikj, 6) end
	return true
end

-- ---------- umiejętności ----------
function Mc.gratis() return Po.S.moc.powtorka == true and (s.powt or 0) >= 3 end
-- zaraz po Cz.przed
function Mc.czar(id, gratis)
	local M = Po.S.moc
	if M.powtorka then
		s.powt = gratis and 0 or (s.powt or 0) + 1
		if gratis then
			Cz.mn[id] = (Cz.mn[id] or 1) * 2
			G.napis("DEJA VU!", c(PAL.fioletj)) G.dzwiek("wezel", .6) G.krag(kot.x, kot.y, 1.8, .35, c(PAL.fioletj), true)
		end
	end
	if M.slepie then kot.slep = 3 end
end

-- ---------- upływ czasu ----------
local ZYW = { "ogien", "zimno", "blysk" }
local HUM = { ogien = { "FIERY MOOD", cOGN }, zimno = { "FROSTY MOOD", cLOD }, blysk = { "STORMY MOOD", cBLY } }
function Mc.czysc() table.clear(slady) end
function Mc.krok(dt)
	local M = Po.S.moc
	-- płonący ślad pali się do końca, nawet gdy buty są już zdjęte
	for i = #slady, 1, -1 do
		local q = slady[i]
		q.t += dt q.u -= dt
		if q.t > 2.6 then table.remove(slady, i) continue end
		if q.u <= 0 then q.u = .5 obok(q.x, q.y, .9, function(v, x, y) if (v.sladT or 0) < G.czas() then v.sladT = G.czas() + .45 G.zran(v, sila(.45), x, y, 1, "ogien", WT) end end) end
	end
	if kot.hp <= 0 or not next(M) then s.byl = nil return end
	local czas = G.czas()
	local rol = kot.anim == "zryw"
	if M.slad and rol and odstep("sladT", .06) then
		table.insert(slady, { x = kot.x, y = kot.y, t = 0, u = 0 })
		Cz.slad(kot.x, kot.y, 2.6)
	end
	if s.byl and not rol and M.lyzwy then
		Cz.pierscien(kot.x, kot.y, 3.2) G.dzwiek("lod", .8, 1)
		obok(kot.x, kot.y, 3.2, function(v, x, y) G.zran(v, sila(.9), x, y, 7, "zimno", { um = true, wt = true, lk = true, nak = 3 }) end)
	end
	s.byl = rol
	if M.poduszka and kot.blok then lecz(kot.mhp * .05 * dt) if g:NextNumber() < dt * 5 then G.kostka(kot.x + g:NextNumber(-.6, .6), kot.y + g:NextNumber(-.6, .6), 1, PAL.zielj, 1.5, .2) end end
	if M.kanapa then
		local stoi = (kot.anim == "stoi" or kot.anim == "tnie" or kot.anim == "skill") and kot.vx ^ 2 + kot.vy ^ 2 < 1.5
		local przed = s.stoi or 0
		s.stoi = stoi and przed + dt or 0
		if s.stoi > 1 then
			lecz(kot.mhp * .03 * dt)
			if przed <= 1 or odstep("kanT", 1.4) then s.kanT = czas G.krag(kot.x, kot.y, 1.3, .5, cZIE, true) end
		end
	end
	if M.tlum and odstep("tlT", .2) then local n = 0 obok(kot.x, kot.y, 5, function() n += 1 end) s.tlum = n end
	if M.babel and czas >= (s.babT or 0) then
		if not s.babJ then s.babJ = true G.dzwiek("mikstura", .4, 1.6) end
		if odstep("babK", 1.1) then G.krag(kot.x, kot.y, 1.25, .8, cOS) end
	end
	if M.humor and czas > (s.humT or 0) then
		s.humT = czas + 6
		s.humor = s.humor and ZYW[(table.find(ZYW, s.humor) + g:NextInteger(0, 1)) % 3 + 1] or ZYW[g:NextInteger(1, 3)]
		if #najblizsi(kot.x, kot.y, 13, 1) > 0 then G.napis(HUM[s.humor][1], HUM[s.humor][2]) G.krag(kot.x, kot.y, 1.5, .4, HUM[s.humor][2], true) end
	end
	if M.dzwon and odstep("dzwT", 4) then
		local l = najblizsi(kot.x, kot.y, 9, 3)
		if #l < 1 then s.dzwT = czas - 3.7 -- nikogo nie ma: dzwon czeka
		else
			G.dzwiek("grom", .6, 1.1) G.krag(kot.x, kot.y, 2, .3, cBLY, true)
			for _, q in l do local v = q[1] Cz.zNieba(v.x, v.y) G.zran(v, sila(1.2), 0, 0, 0, "blysk", WT) end
		end
	end
	if M.ryba and odstep("rybT", 1) then
		local q = najblizsi(kot.x, kot.y, 9, 1)[1]
		if not q then s.rybT = czas - .8
		else
			local w = q[1]
			local p = Cz.leci({ typ = "gwiazda", mala = true, rot = math.deg(math.atan2(w.x - kot.x, kot.y - w.y)) + g:NextInteger(-50, 50), v = 15, zyc = 1.4, r = .6, moc = 1, cel = w, krok = Cz.zaCelem, traf = function(p, v)
				G.zran(v, g:NextNumber(Po.S.cmin, Po.S.cmax) * .9, p.dx, p.dy, 4, nil, WT)
				for _ = 1, 4 do G.kostka(p.x, p.y, 1, PAL.oslonaj, 4, .24) end
			end })
			p.co = "rybka" G.dzwiek("rzut", .4, 1.6)
		end
	end
end
return Mc
