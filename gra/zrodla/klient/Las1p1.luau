--!native
--!optimize 2
-- Słoneczne łąki, poziom 1: miasteczko kowbojów. Zakurzone polany, saloon, wieża ciśnień i listy gończe; po polu toczą się wściekłe biegacze (GRUMBLEWEED). Boss: Las1p1b.luau.
-- Czego tu nie ma, bierze się z Las1.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo, W = require(script.Parent.Las1p1b), require(script.Parent.Lasp)
local L = { POC = Bo.POC, T = {}, RU = Bo.RU }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local g, kr = W.g, W.kr

-- ---------- wygląd ----------
-- GRUMBLEWEED: kłąb suchych gałęzi ze złymi oczami. f: 0-3 stoi i dyszy, 4-11 toczy się, 12, 13 trzęsie się przed rozpędem, 14, 15 leży z zawrotem głowy
function L.chwast(rot, f)
	local o = R.model(rot, 1.75)
	local tocz, trz, lezy = f > 3 and f < 12, f > 11 and f < 14, f > 13
	local s = ({ 0, .3, .5, .3 })[f % 4 + 1]
	local k = o:at(trz and (f == 12 and .05 or -.05) or 0, 0, .64 + (trz and -.04 or 0), 0, 1, tocz and (f - 4) * 45 or lezy and -24 or -8, trz and (f == 12 and 6 or -6) or 0)
	kr(k, 0, 0, -3.4, 7.4, 6.8, PAL.l1jutac) k:m(0, 0, -4.6, 5.4, 5.4, 9.2, PAL.l1jutac)
	-- gałązki we wszystkie strony, na końcach kolce
	for i = 0, 17 do
		local a, b = i * 137, (i * 53) % 180
		if sin(math.rad(b)) * cos(math.rad(a)) < .5 then -- przed twarzą nic nie sterczy
			local q = k:at(0, 0, 0, a, 1, b) q:m((i % 3 - 1) * 1.2, 0, 3.6, 1, 1.1, 2.4 + (i + f) % 2 * .5, i % 3 == 0 and PAL.l1siano or i % 3 == 1 and PAL.skora or PAL.wieko) if i % 2 == 0 then q:at((i % 3 - 1) * .12, 0, .52, 0, 1, 40):m(0, 0, 0, .7, .7, 2, PAL.l1zbozec) end
		end
	end
	for i = 0, 3 do k:at(0, 0, 0, i * 45, 1, 90 * (i % 2)):m(0, 0, 3.9, 8.4 - i % 2, 1, .9, i % 2 == 0 and PAL.wieko or PAL.l1siano) end
	-- twarz: jamka, krzywe brwi z patyków, oczy i kłapiąca szczęka
	local h = k:at(0, -.38, .08)
	h:m(0, .4, -2.4, 6.4, 1.2, 5, PAL.buryp)
	for q = -1, 1, 2 do
		if lezy then for e = -1, 1, 2 do h:at(q * .16, -.04, .08, 0, 1, 0, e * 45):m(0, 0, -1, .6, .4, 2, PAP) end
		else h:m(q * 1.6, -.3, -.6, 2.3, .5, 2.4, PAP) h:m(q * 1.3, -.6, -.2, 1.1, .4, 1.4, trz and PAL.czer or INK) h:at(q * .16, -.05, .2, 0, 1, 0, q * 24):m(0, 0, 0, 2.6, .9, .8, PAL.pien) end
	end
	local pa = (trz or tocz) and 1.5 or lezy and 1 or .7
	h:m(0, -.3, -1.6 - pa * .5, 3.6, .6, pa, PAL.czerc) for i = -1, 1 do h:m(i * 1.2, -.6, -1.6 - s * .4, .7, .4, .7, PAP) end
	if lezy then for i = 0, 2 do local a = i * 2.1 + f o:m(cos(a) * 5, sin(a) * 5, 13, 1.3, 1.3, 1.3, PAL.zloto) end end
	return R.duszek(o, { prog = .6, hatch = true })
end
-- ---------- liczby ----------
L.T = {
	l1pchwast = { n = "GRUMBLEWEED", hp = 125, exp = 15, zl = { 4, 8 }, r = .9, wys = 2, pas = 3, prog = 8, od = 20, go = 38, re = .25, kol = { PAL.l1jutac, PAL.wieko, PAL.l1siano } },
}
for k, v in Bo.T do L.T[k] = v end
L.STANY = { "l1ptrzes", "l1ptoczy", "l1plezy" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.KTO = {
	t = "l1pchwast l1pchwast l1pchwast", p = "l1zajac l1zajac", o = "l1suslik l1suslik", b = "l1baran l1pchwast l1pchwast",
	g = "l1baran l1zajac", s = "l1suslik l1pchwast l1zajac", e = "l1skunks l1pchwast", r = "l1pszczola l1pszczola l1pszczola", N = "l1ul",
}
L.N = "DUSTY GULCH"
L.BOSS, L.WEJ, L.SCENKI = "l1pbilly", "wanted: for eating the wanted posters", { l1pbilly = Bo.SCENKA }
L.SMIERC = { l1pbilly = Bo.PADA }
L.RADA = "High noon: swing right after he yells DRAW! Never stand behind him."

-- ---------- ruch ----------
local G_ = nil
function L.start(N)
	G_ = N.G
	Bo.start(N)
	local G, kot, Be = N.G, N.kot, N.Be
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local KURZ, GAL = { PAL.piasek, PAL.pyl, PAL.l1zbozec }, { PAL.l1jutac, PAL.wieko, PAL.l1siano }
	-- biegacz: trzęsie się, rusza z rozpędu i skręca za kotkiem, odbija się od jednego muru, a potem kręci mu się w głowie
	function L.RU.l1pchwast(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l1ptrzes" then
			if w.t > .55 then nowyStan(w, "l1ptoczy") w.traf, w.odb = false, 0 G.dzwiek("g_sloma", .6, 1.3) end
		elseif w.stan == "l1ptoczy" then
			obrot(w, G.cel(w, dx, dy), 62 * dt)
			local u, v = G.kier(w.rot) local x, y = w.x, w.y local V = min(15.5, 9 + w.t * 14)
			G.rusz(w, u * V * dt, v * V * dt) w.faza += dt * 15 w.z = abs(sin(w.t * 9)) * .7
			if g:NextNumber() < dt * 14 then G.kostka(w.x, w.y, .1, KURZ[g:NextInteger(1, 3)], 3) end
			if not w.traf and d < 1.7 and kot.zz < 1.2 then w.traf = true G.boli(sila(w, 14, 19), u, v, 9, w, "lep") sypnij(kot.x, kot.y, .8, 8, GAL, 5) end
			if abs(w.x - x) + abs(w.y - y) < V * dt * .4 then
				if w.odb == 0 then w.odb = 1 w.rot = G.cel(w, dx, dy) + los(-14, 14) w.t = min(w.t, .55) w.traf = false G.dzwiek("g_sloma", .5, 1.6) sypnij(w.x, w.y, .7, 7, GAL, 5) else w.t = 9 end
			end
			if w.t > 1.15 then w.z = 0 nowyStan(w, "l1plezy") sypnij(w.x, w.y, .7, 6, GAL, 4) end
		elseif w.stan == "l1plezy" then if w.t > 1.35 then nowyStan(w, "stoi") w.odp = los(.5, 1.2) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.1, .8)) - dt)
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if w.odp <= 0 and d < 10.5 and d > 2 then w.rot = G.cel(w, dx, dy) nowyStan(w, "l1ptrzes") Be.pas(w.x, w.y, w.rot, min(13, d + 5), .8, .55, 0, w) G.dzwiek("g_sloma", .4, 1.7) return end
			if d > 5 then w.stan = "idzie" w.z = abs(sin(w.faza * .8)) * .35 gonKota(w, dx, dy, 6, dt) elseif d < 3 then w.stan = "idzie" gonKota(w, -dx, -dy, 5, dt) else w.stan = "stoi" w.z = 0 end
		else return true end
	end
end
-- ---------- który obrazek ----------
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st, t = w.stan, w.t
	local f = (st == "idzie" or st == "l1ptoczy") and 4 + floor(w.faza) % 8 or st == "l1ptrzes" and 12 + floor(t * 18) % 2 or st == "l1plezy" and 14 + floor(t * 5) % 2 or floor(czas * 4 + w.x) % 4
	return duszek(`l1pchwast{r}{f}`, L.chwast, r * 22.5, f)
end
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 15 do table.insert(l, function() duszek(`l1pchwast{r}{f}`, L.chwast, r * 22.5, f) end) end end
	for r = 0, 15 do for _, q in { { "stoi", 4 }, { "idzie", 8 }, { "kop", 4 }, { "bek", 4 }, { "plot", 6 }, { "duel", 5 }, { "strzela", 2 }, { "pusty", 2 }, { "wola", 4 }, { "oglusz", 2 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`l1pbilly{q[1]}{r}{f}10`, Bo.billy, r * 22.5, q[1], f, 1, nil) end) end end end
end
-- ---------- haki poziomu ----------
local PO = {} for _, n in Bo.POCISKI do PO[n] = true end
function L.krok(dt)
	Bo.krok(G_.wrogowie, G_)
	for _, p in require(script.Parent.Bestie).poc do if PO[p.typ] and not p.fr then Bo.pocisk(p) end end
end
L.podloga = Bo.podloga
function L.czysc() Bo.w = nil end

-- ---------- mapa ----------
L.ODC = { PAL.zloto, .1 }
L.LOSUJ = { gr = { t = 6, p = 3, o = 3, b = 4, g = 2, s = 3, e = 2, r = 1 }, ile = 35, N = 1, staw = 0 }
local function fala(x, y) return sin((x - y) * .36 + 1.7 * sin((x + y) * .11) + .8 * sin(x * .23)) end
L.KRAJ = {
	areny = "zboze",
	-- ubity, zakurzony trakt i wypalona słońcem trawa; na arenie słońce w samo południe i kreska, od której liczy się kroki
	zie = function(x, y, q)
		if q.r then
			if q.r < 3 then return q.r < 2.2 and "l1zboze" or "l1zbozec", 1 end
			local a = math.deg(math.atan2(q.dy, q.dx)) % 45
			if q.r < 6.4 and q.r > 3.6 and abs(a - 22.5) < 9 then return "l1zboze", 1 end
			if q.r > 11 and q.r < 12 then return "l1zbozec", 1 end
			return q.s > .5 and "l1siano" or q.k == 1 and "skoraj" or "piasek", 1
		end
		if q.sz < 2 or q.rd and (q.rd < 3.4 or q.rd > 11 and q.rd < 12.2) then return q.s > .4 and "skoraj" or "piasek", 1 end
		if q.pole then return ({ "l1zboze", "piasek", "piasek" })[floor(y + 200) % 3 + 1], 1 end
		local f = fala(x, y) + q.s * .6
		return f > .62 and "l1zboze" or f > -.1 and "l1siano" or "l1laka", 0
	end,
	spod = function(_, _, q) return q.pole and "l1zbozec" or "l1lakac" end,
	sciany = { { "kamien", 12, 6 }, { "krzak", 10, 6 }, { "barylki", 10, 9 }, { "lampa", 12, 14 }, { "kolo", 7, 11 }, { "czacha", 7, 12 }, { "afisz", 7, 12 }, { "drogowskaz", 2, 20 } },
	luz = { { "kepa", 90, 1.6 }, { "scier", 110, 1.2 }, { "mak", 20, 1.4 } },
	jezioro = { "studnia" },
	arena = { tyl = { "saloon", "wieza" }, mur = { { "afisz", 4 }, { "barylki", 5 }, { "plotX", 4 }, { "plotY", 4 }, { "kolo", 2 } } },
	duza = { tyl = { "saloon" }, mur = { { "lampa", 2 }, { "barylki", 2 }, { "siodlo", 2 } }, luz = { { "scier", 12 } } },
	tematy = {
		{ tyl = { "saloon" }, mur = { { "koryto", 1 }, { "siodlo", 2 }, { "afisz", 1 } } },
		{ tyl = { "wieza" }, mur = { { "koryto", 2 }, { "plotX", 3 }, { "plotY", 3 } } },
		{ mur = { { "czacha", 4 }, { "kolo", 2 }, { "kamien", 3 } }, luz = { { "scier", 16 } } },
		{ mur = { { "woz", 1 }, { "barylki", 3 }, { "siodlo", 1 } }, luz = { { "scier", 12 } } },
		{ mur = { { "bela", 4 }, { "widly", 1 }, { "woz", 1 } }, luz = { { "scier", 18 } }, pole = "zboze" },
		{ mur = { { "strach", 1 }, { "kolo", 1 }, { "barylki", 1 } }, luz = { { "slonecznik", 10 } }, pole = "kuku" },
	},
}

-- ---------- zadanie od kota ----------
-- gwiazda szeryfa, na niej odbita łapka
local function gwiazda(f)
	local o = R.model(30, 1.35)
	local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	local b = o:at(0, 0, z * .1 + .5, 0, 1, -28)
	for i = 0, 4 do b:at(0, 0, 0, 0, 1, 0, i * 72):m(0, 0, 0, 3.2, 1.6, 5.6, PAL.zloto) b:at(0, 0, 0, 0, 1, 0, i * 72):m(0, 0, 5.2, 1.8, 1.8, 1.6, PAL.zlotoc) end
	b:m(0, -1.1, -1.6, 2.6, .4, 2, PAL.zlotoc) for i = -1, 1 do b:m(i * 1.2, -1.1, .8, .8, .4, .9, PAL.zlotoc) end
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 8, sin(a) * 8, 3 + (i + f) % 4 * 1.6, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "l1pszeryf", n = "SHERIFF WHISKERS",
	nowe = "That goat ate my badge!\nThen spat it out.\nThen lost it. Find it?", ma = "Look around the glades.\nIt is shiny, star shaped\nand a bit chewed.", gotowe = "My badge! Still sticky.\nYou are my deputy now.\nThe pay is this. Once.", koniec = "Howdy, deputy.\nMind the goat.",
	ile = function() return require(script.Parent.Kampania).st.l1p1gwi and 1 or 0 end, trzeba = 1, zl = 1900, exp = 1200,
	rzecz = { k = "l1p1gwi", tab = "SHERIFF'S BADGE", n = "BADGE FOUND", m = gwiazda }, nag = "butys", jak = 4,
}
L.RADAK = "The badge glitters on one of the side glades."
L.KOT = { "l1pszeryf", function(fut)
	return { fut = fut("bialy"), stroj = { t = PAL.niebc, n = PAL.skora, b = PAL.pien, szal = PAL.czer },
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 2.8, -3.1, -.4, 2.2, .7, 7, PAL.skora) end b:m(0, -3.4, -.4, 2.2, .6, 1.8, PAL.zloto) b:m(2.8, -3.7, 3.4, 1.8, .4, 1.8, PAL.krem) end,
		-- jasny kapelusz szeryfa i sumiaste wąsy
		glowa = function(h) h:m(0, .6, 10.2, 17, 13, 1.2, PAL.skoraj) h:m(0, .6, 10.2, 13.4, 16, 1.2, PAL.skoraj) for q = -1, 1, 2 do h:m(q * 8.6, .6, 11, 1.8, 11, 1.6, PAL.skoraj) end h:m(0, 1, 11.4, 9.6, 8.6, 5, PAL.skoraj) h:m(0, 1, 11.4, 10, 9, 1.6, PAL.czerc) for q = -1, 1, 2 do h:m(q * 3, 1, 16.4, 3, 8, 1.4, PAL.skoraj) end h:m(0, -3.8, 12, 2.6, .6, 2.6, PAL.zloto)
			for q = -1, 1, 2 do h:m(q * 2.3, -6.6, .9, 4, 1, 1.7, PAL.bialyp) h:m(q * 4.8, -6.4, 1.9, 1.8, 1, 1.5, PAL.bialyp) end end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { l1pchwast = { cz = { "g_sloma", .4, 1.5 }, at = { "g_sloma", .8, 1.4 }, st = { l1plezy = { "g_piskK", .5, 1.5 } } } },
	B = { l1pbilly = { ryczy = { "g_owca", 1.5, .5 }, scena = { "g_wiatr", .8, 1.1 }, l1pkop = { "g_owca", 1, .75 }, l1pbeka = { "g_brzuch", 1, 1.1 }, l1pplot = { "g_trzask", 1, .8 }, l1psze = { "g_owca", .8, 1.15 }, l1ppusty = { "g_owca", .8, 1.4 }, l1pbecz = { "g_turla", 1, 1 }, l1ppoj = { "g_wiatr", .9, 1.3 }, oglusz = { "g_owca", 1, 1.3 } } },
}
return L
