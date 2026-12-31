--!native
--!optimize 2
-- Bagno, poziom 1: zatopiony dwór. Ogrody pod wodą, białe kolumny, portrety przodków i czapla w liberii (BUTLER HERON), która dziobie z daleka i rzuca srebrną tacą. Boss: Las2p1b.luau.
-- Czego tu nie ma, bierze się z Las2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo, W = require(script.Parent.Las2p1b), require(script.Parent.Lasp)
local L = { POC = Bo.POC, T = {}, RU = Bo.RU }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local g, kr = W.g, W.kr

-- ---------- wygląd ----------
local function taca(o, z) kr(o, 0, 0, z, 5.6, .7, PAL.stalj) kr(o, 0, 0, z + .6, 4.4, .3, PAP) end
-- BUTLER HERON: f 0-3 stoi na jednej nodze, 4-11 stąpa, 12 cofa szyję, 13 dziobie, 14, 15 dziób utkwił w błocie, 16 zamach tacą, 17 już bez tacy
function L.czapla(rot, f)
	local o = R.model(rot, 1.75)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	local id = f > 3 and f < 12
	local a = id and (f - 4) / 8 * 2 * pi or 0
	local mie, dz, utk = f == 12, f == 13, f == 14 or f == 15
	for q = -1, 1, 2 do
		local gora = id and max(0, sin(a + (q > 0 and pi or 0))) or q > 0 and not (dz or utk) and 1 or 0
		local y = id and cos(a + (q > 0 and pi or 0)) * -2 or 0
		if gora > .8 and not id then o:m(q * 1.4, 0, 6, .8, .8, 3, PAL.zlotoc) o:m(q * 1.4, 1.2, 5.6, .8, 3, .8, PAL.zlotoc) o:m(q * 1.4, 2.8, 4, .8, .8, 2, PAL.zlotoc)
		else o:m(q * 1.4, y - .8, gora * 2.4, 1.6, 3, .6, PAL.zloto) o:m(q * 1.4, y, gora * 2.4, .8, .8, 8.6 - gora * 2.4, PAL.zlotoc) o:m(q * 1.4, y, 4.2 + gora * 1.4, 1.1, 1.1, 1, PAL.zloto) end
	end
	local b = o:at(0, 0, .86 + (id and abs(sin(a)) * .06 or 0), 0, 1, (dz or utk) and 22 or mie and -12 or 4)
	b:m(0, .6, 0, 5, 7.4, 4.2, PAP) b:m(0, 1, .2, 5.4, 7, 3.4, INK) b:m(0, 4.8, .6, 3.4, 3.4, 1.6, INK) for q = -1, 1, 2 do b:m(q * 1.3, 6.4, .2, 1.2, 3, 1.2, INK) end
	b:m(0, -3.2, .6, 3, .6, 3, PAP) b:m(0, -3.6, 3, 2, .6, 1, PAL.czer) for i = 0, 1 do b:m(0, -3.6, 1 + i * 1.1, .6, .3, .6, PAL.zloto) end
	-- skrzydła: jedno za plecami, na drugim taca
	b:m(-3, 1.4, .8, 1, 5, 3, PAL.stal)
	local w = b:at(.28, -.06, .3, 0, 1, f == 16 and -60 or -16, -34) w:m(0, 0, -.6, 1.2, 3.4, 3.6, PAL.stal) if f ~= 17 and not (dz or utk) then taca(b:at(.62, -.34, f == 16 and .6 or .3), 0) if f ~= 16 then b:m(6.2, -3.4, 3.6, 1.6, 1.6, 1.8, PAL.niebj) b:m(5.6, -3, 3.8, .6, .6, 2.6, PAP) end end
	-- szyja jak litera S
	if dz or utk then
		local q = utk and (f == 14 and .6 or -.6) or 0
		for i = 0, 5 do b:m(q * i * .16, -3.6 - i * 1.5, 3.4 - i * 1.4, 1.5, 1.9, 1.7, PAP) end
		local h = b:at(q * .1, -1.26, -.56, q * 8, 1, 48) h:m(0, 0, 0, 2.8, 3, 2.6, PAP) h:m(0, .8, 1.4, 1.2, 4.4, .8, INK) for e = -1, 1, 2 do h:m(e * 1.4, -.8, 1, .4, .8, .9, utk and PAL.czer or INK) end h:m(0, -3.6, .6, 1.1, 5, 1, PAL.zloto) h:m(0, -6, .5, .7, 1.6, .7, PAL.zlotoc)
	else
		local k = mie and { { 0, -2.6, 3.6 }, { 0, -1.6, 5 }, { 0, 0, 6 }, { 0, 1, 7.4 }, { 0, .8, 8.8 } } or { { 0, -2.8, 3.8 }, { 0, -3, 5.4 }, { 0, -2.2, 6.8 }, { 0, -1.4, 8.2 }, { 0, -1.4, 9.8 } }
		for _, q in k do b:m(q[1], q[2], q[3], 1.5, 1.8, 1.8, PAP) end
		local h = b:at(0, mie and .02 or -.18, mie and 1.02 or 1.12 + s4 * .02, 0, 1.2, mie and -20 or -16) h:m(0, 0, 0, 3, 3, 2.8, PAP) h:m(0, 1, 2.6, 2.2, 3, .8, INK) h:m(0, 3.4, 2.4, .9, 3, .7, INK)
		for e = -1, 1, 2 do h:m(e * .9, -1.6, 1.3, .9, .4, mie and .6 or 1.1, INK) end h:m(.9, -1.8, .9, 1.7, .4, 1.8, PAL.zloto) h:m(.9, -2, 1.3, .9, .3, 1, INK) h:m(0, -3.8, .1, 1.1, 5.2, 1, PAL.zloto) h:m(0, -6.4, .4, .7, 1.6, .7, PAL.zlotoc)
	end
	if utk then for i = 0, 3 do o:m(-2 + i * 1.3, -12 - i % 2, 0, 1, 1, .6 + i % 2 * .6, PAL.l2bloto) end end
	return R.duszek(o, { prog = .6, hatch = true })
end
function Bo.POC.l2ptaca(f) local o = R.model(f * 22, 1.8) taca(o:at(0, 0, .2, 0, 1, f % 2 * 10 - 5), 0) o:m(2.6, 0, .9, .8, 1.4, .4, PAL.blyskj) return R.duszek(o, { prog = .4 }) end
-- ---------- liczby ----------
L.T = {
	l2pczapla = { n = "BUTLER HERON", hp = 210, exp = 40, zl = { 10, 16 }, r = .8, wys = 3.8, pas = 4.8, prog = 9, hoj = 1, od = 20, go = 36, re = .35, zyw = 10, kol = { PAP, INK, PAL.stalj } },
}
for k, v in Bo.T do L.T[k] = v end
L.STANY = { "l2pmie", "l2pdzio", "l2putk", "l2prtac" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.KTO = {
	c = "l2pczapla l2kijanka l2kijanka l2kijanka", d = "l2pczapla l2pczapla", r = "l2kijanka l2kijanka l2kijanka l2kijanka", s = "l2komar l2komar l2komar", o = "l2zaba l2pczapla", p = "l2waz l2waz",
	b = "l2mul l2kijanka l2kijanka", e = "l2zaba l2zaba", f = "l2waz l2pczapla", g = "l2kloda", N = "l2skrzek",
}
L.N = "LILYPAD MANOR"
L.BOSS, L.WEJ, L.SCENKI = "l2pbaron", "he had your cousin for dinner", { l2pbaron = Bo.SCENKA }
L.SMIERC = { l2pbaron = Bo.PADA }
L.RADA = "Side-step his tongue. Swallowed? Hit him from the inside, five times is enough."

-- ---------- ruch ----------
local G_ = nil
function L.start(N)
	G_ = N.G
	Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local BLO = { PAL.l2bloto, PAL.l2blotoc, PAL.l2wodaj }
	-- czapla: dostojnie trzyma odstęp, z bliska dziobie długą szyją (pudło = dziób w błocie), z daleka rzuca tacą
	function L.RU.l2pczapla(w, dt, dx, dy, d, gon)
		w.t += dt w.tacT = max(0, (w.tacT or los(0, 2)) - dt)
		if w.stan == "l2pmie" then
			if w.t < .22 then obrot(w, G.cel(w, dx, dy), 300 * dt)
			elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 5.8, .75, .42, sila(w, 18, 24), w, function(X, Y) local u, v = G.kier(w.rot) sypnij(X + u * 5, Y + v * 5, .7, 7, BLO, 5) G.dzwiek("bron", .7, 1.4) end) end
			if w.t > .64 then w.bum = nil nowyStan(w, "l2pdzio") end
		elseif w.stan == "l2pdzio" then if w.t > .12 then local u, v = G.kier(w.rot) if (kot.x - w.x) * u + (kot.y - w.y) * v < 6.4 and kot.niet > 0 and d < 7 then nowyStan(w, "stoi") w.odp = 1 else nowyStan(w, "l2putk") end end
		elseif w.stan == "l2putk" then if w.t > 1.5 then nowyStan(w, "stoi") w.odp = los(.4, .8) end
		elseif w.stan == "l2prtac" then
			obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.t > .5 and not w.bum then w.bum = true local a = G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)) local u, v = G.kier(a) table.insert(poc, { typ = "l2ptaca", x = w.x + u, y = w.y + v, z = 2, vx = u * 13, vy = v * 13, t = 0, dl = 1.1, r = .9, dmg = sila(w, 13, 17), kto = w }) G.dzwiek("rzmetal", .6, 1.5) end
			if w.t > .9 then w.bum = nil w.tacT = 4 nowyStan(w, "stoi") w.odp = .6 end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .9)) - dt)
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.odp <= 0 then
				if d < 5.6 then w.bum = nil nowyStan(w, "l2pmie") G.dzwiek("g_ptero", .4, 1.7) return elseif d < 11 and w.tacT <= 0 then w.bum = nil nowyStan(w, "l2prtac") return end
			end
			if d > 4.8 then w.stan = "idzie" gonKota(w, dx, dy, 4.8, dt) elseif d < 2.6 then w.stan = "idzie" gonKota(w, -dx, -dy, 4, dt) else w.stan = "stoi" end
		else return true end
	end
end
-- ---------- który obrazek ----------
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st, t = w.stan, w.t
	local f = st == "idzie" and 4 + floor(w.faza) % 8 or st == "l2pmie" and 12 or st == "l2pdzio" and 13 or st == "l2putk" and 14 + floor(t * 6) % 2 or st == "l2prtac" and (t < .5 and 16 or 17) or floor(czas * 3 + w.x) % 4
	return duszek(`l2pczapla{r}{f}`, L.czapla, r * 22.5, f)
end
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 17 do table.insert(l, function() duszek(`l2pczapla{r}{f}`, L.czapla, r * 22.5, f) end) end end
	for r = 0, 15 do for _, q in { { "stoi", 4 }, { "idzie", 8 }, { "bicz", 4 }, { "polyka", 3 }, { "brzuch", 4 }, { "skok", 3 }, { "monokl", 2 }, { "herbata", 2 }, { "oglusz", 2 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`l2pbaron{q[1]}{r}{f}`, Bo.baron, r * 22.5, q[1], f, 1) end) end end end
end
-- ---------- haki poziomu ----------
local PO = {} for _, n in Bo.POCISKI do PO[n] = true end
function L.krok(dt)
	Bo.krok(G_.wrogowie, G_, dt)
	for _, p in require(script.Parent.Bestie).poc do if not p.fr then if PO[p.typ] then Bo.pocisk(p) elseif p.typ == "l2ptaca" then p.fr = function(q) return floor(q.t * 18) % 8 end end end end
end
L.podloga, L.duszki, L.czysc = Bo.podloga, Bo.duszki, Bo.czysc

-- ---------- mapa ----------
L.ODC = { PAL.fioletj, .08 }
L.LOSUJ = { gr = { c = 5, d = 3, r = 4, s = 3, o = 3, p = 3, b = 2, e = 2, f = 3, g = 1 }, ile = 35, N = 2, staw = 4, jez = 1, bagno = 4 }
L.KRAJ = {
	-- alejki z jasnych płyt, strzyżona trawa w kratkę; arena to staw z wielkimi liśćmi lilii
	zie = function(x, y, q)
		if q.r then
			if q.r > 18.6 + q.s then return q.r > 20.4 and "l2trawac" or "l2bloto", q.r > 20.4 and 0 or 1 end
			for i, p in Bo.LIS do
				local a, b = q.dx - p[1], q.dy - p[2] local d = math.sqrt(a * a + b * b)
				if d < Bo.RL then
					local k = (math.deg(math.atan2(b, a)) - i * 50) % 360
					if k > 24 or d < 1 then return d > Bo.RL - .9 and "l2skor" or (k % 60 < 13) and d > 1 and "l2skor" or "l2skorj", 0 end
				end
			end
			return q.los() < .1 and "l2wodaj" or "l2woda", 0
		end
		if q.mokro then return q.los() < .35 and "l2blotoc" or "l2bloto", 1 end
		if q.sz < 1.7 then return q.s > .5 and "l2bloto" or (x + y) % 2 < 1 and "krem" or "skala", 1 end
		if q.rd and (q.rd < 3 or q.rd > 11 and q.rd < 12.4) then return (x + y) % 2 < 1 and "krem" or "skala", 1 end
		if q.s < -.72 then return "l2lisc", 0 end
		return (floor(x / 3) + floor(y / 3)) % 2 == 0 and "l2trawa" or "l2trawac", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "l2liscc" or "drzewo7" end,
	sciany = { { "krzak", 16, 4.6 }, { "kolumnaP", 8, 10 }, { "portret", 7, 11 }, { "swiecznik", 12, 13 }, { "filizanka", 5, 13 }, { "fotel", 5, 14 }, { "kamien", 6, 8 } },
	luz = { { "turzyca", 60, 1.6 }, { "kwiat", 90, 1.2 }, { "paproc", 30, 1.8 }, { "lilia", 10, 3 }, { "ognik", 6, 10 } },
	jezioro = { "fontannaZ" },
	arena = { tyl = { "dwor" }, mur = { { "kolumnaP", 5 }, { "swiecznik", 5 }, { "krzak", 6 }, { "portret", 3 } }, luz = { { "palki", 8 } } },
	duza = { tyl = { "dwor" }, mur = { { "swiecznik", 2 }, { "kolumnaP", 2 }, { "krzak", 3 } }, luz = { { "kwiat", 14 } } },
	tematy = {
		{ tyl = { "dwor" }, mur = { { "swiecznik", 2 }, { "krzak", 2 } } },
		{ mur = { { "fotel", 3 }, { "swiecznik", 2 }, { "portret", 2 } } },
		{ mur = { { "filizanka", 3 }, { "fotel", 1 } }, luz = { { "kwiat", 16 } } },
		{ tyl = { "fontannaZ" }, mur = { { "krzak", 4 } }, luz = { { "kwiat", 24 } } },
		{ mur = { { "kolumnaP", 5 } }, luz = { { "turzyca", 10 }, { "paproc", 8 } } },
		{ mur = { { "portret", 4 }, { "swiecznik", 1 } }, luz = { { "paproc", 8 } } },
	},
}

-- ---------- zadanie od kota ----------
-- srebrny dzwonek na służbę
local function dzwonek(f)
	local o = R.model(30, 1.5)
	local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	local b = o:at(0, 0, z * .1, 0, 1, 0, ({ 10, 0, -10, 0 })[f % 4 + 1])
	kr(b, 0, 0, 0, 7, 1.2, PAL.stalj) kr(b, 0, 0, 1.2, 5.6, 3, PAL.stal) kr(b, 0, 0, 4.2, 3.6, 1.4, PAL.stalj) kr(b, 0, 0, 5.6, 1.4, 4, PAL.l2pfrak) kr(b, 0, 0, 9.6, 2, 1.4, PAL.zloto) b:m(-1.4, -2.7, 1.8, .8, .5, 2, PAP)
	for i = 0, 2 do local a = i * 2.1 + f * .5 o:m(cos(a) * 7, sin(a) * 7, 4 + (i + f) % 3 * 2, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "l2plokaj", n = "JEEVES THE CAT",
	nowe = "I resigned, sir. He ate\nthe cook. And my bell!\nWould you find the bell?", ma = "The bell is silver, sir.\nHe spat it somewhere\non a side glade.", gotowe = "Ding! How lovely.\nA small tip, sir.\nIt was his money.", koniec = "Dinner is cancelled, sir.\nFor ever.",
	ile = function() return require(script.Parent.Kampania).st.l2p1dzw and 1 or 0 end, trzeba = 1, zl = 2200, exp = 1350,
	rzecz = { k = "l2p1dzw", tab = "SERVICE BELL", n = "BELL FOUND", m = dzwonek }, nag = "amus", jak = 4,
}
L.RADAK = "Something silver rings on one of the side glades."
L.KOT = { "l2plokaj", function(fut)
	return { fut = fut("czarny"), stroj = { t = INK, n = PAL.latarnia, b = PAP, szal = PAL.czer },
		tulow = function(b) b:m(0, -3.1, -.4, 3.4, .6, 6.6, PAP) b:m(0, -3.5, 5, 2.6, .6, 1.2, PAL.czer) for i = 0, 1 do b:m(0, -3.5, 1 + i * 1.8, .8, .4, .8, PAL.zloto) end for q = -1, 1, 2 do b:m(q * 2.2, 3.4, -2.6, 2.2, .8, 4, INK) end end,
		-- przedziałek na środku i białe serduszko pod szyją
		glowa = function(h) for q = -1, 1, 2 do h:m(q * 2.6, -1.4, 10, 4.4, 8, 1.4, PAL.latarnia) h:m(q * 4.6, -4.6, 9.4, 2, 2, 1.4, PAL.latarnia) end h:m(2.4, -6.4, 4.4, 2.6, .5, 2.6, PAL.zloto) end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { l2pczapla = { cz = { "g_ptero", .35, 1.8 }, at = { "g_ptero", .6, 1.5 }, st = { l2putk = { "g_piskK", .6, .9 } } } },
	B = { l2pbaron = { ryczy = { "g_zaba", 1.6, .5 }, scena = { "g_babelki", .8, .8 }, l2pbicz = { "g_zaba", .8, 1 }, l2pbicp = { "g_zaba", .8, 1.15 }, l2ppolk = { "g_brzuch", 1.1, .9 }, l2ppudl = { "g_zaba", .9, 1.5 }, l2pbrzuch = { "g_brzuch", 1.2, .6 }, l2pkaszl = { "g_brzuch", 1.3, 1.3 }, l2pskok = { "g_zaba", 1, .7 }, l2pmono = { "g_smiechM", .8, 1.2 }, l2pherb = { "g_babelki", 1, 1.3 }, oglusz = { "g_zaba", 1, 1.3 } } },
}
return L
