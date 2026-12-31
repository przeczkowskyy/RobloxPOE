--!native
--!optimize 2
-- Kraina pustyni 5, poziom 1: THE WRAPPING ROOMS, zakład balsamisty: kąpiele w soli, poczekalnia z trumnami, magazyn bandaży. Nowy potwór: rolka bandaża, która bardzo o siebie dba.
-- Boss ANU-PAWS mieszka w Pus5p1b.luau, wygląd w Pus5p1d.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local D, M, Bo, W = require(script.Parent.Pus4p1d), require(script.Parent.Pus5p1d), require(script.Parent.Pus5p1b), require(script.Parent.Pus5w)
local L = { POC = Bo.POC, RU = {} }
local sin, cos, abs, max, min, floor, pi = math.sin, math.cos, math.abs, math.max, math.min, math.floor, math.pi
local INK, PAP, KRE, ZLO, ZLC, KOSC = PAL.tusz, PAL.papier, PAL.krem, PAL.zloto, PAL.zlotoc, PAL.pkosc
L.N, L.MO = "THE WRAPPING ROOMS", 4.8

-- ---------- mapa ----------
L.LOSUJ = { gr = { r = 5, v = 4, t = 3, s = 3, w = 4, o = 2 }, ile = 35, N = 2 }
L.ODC = { PAL.pturkusj, .16, .98 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r and q.dw > 2.5 then
			local r, u, v = q.r, (q.dx + q.dy) * .7071, (q.dy - q.dx) * .7071
			-- na posadzce leży wielkie oko: patrzy, kogo by tu zabalsamować
			local p = 5.6 * (1 - (u / 12) ^ 2)
			if r < 1.7 then return "pindygo", 1 elseif r < 3.8 then return "pturkus", 1 end
			if abs(u) < 12 and abs(v) < p then return q.k == 1 and "p5tynk" or "p5szlak", 1 end
			if abs(u) < 13.6 and abs(v) < p + 1.3 then return "pindygo", 1 end
			if v < 0 and abs(u - 4 + v * .6) < .8 and v > -12 or v > 7 and v < 8.4 and abs(u) < 9 - (v - 7) * 2 then return "pindygo", 1 end
			if r > 15.6 and r < 16.8 then return "zlotoc", 1 end
			return q.k == 1 and "p5pos" or "p5posc", 0
		end
		return L.baza.KRAJ.zie(x, y, q)
	end,
	sciany = { { "waza", 12, 7 }, { "trumna", 7, 11 }, { "misa", 8, 13 }, { "sznurb", 3, 18 }, { "gruz", 6, 9 } },
	luz = { { "rolka", 26, 4 }, { "okruch", 44, 2 }, { "lapka", 22, 4 }, { "osc", 14, 7 }, { "piach", 6, 8 } },
	arena = { tyl = { "wrota" }, mur = { { "regal", 2 }, { "trumna", 3 }, { "misa", 4 }, { "sznurb", 1 }, { "stolb", 1 } } },
	duza = { tyl = { "kolos" }, pole = "kuku", krag = { { "lapkaz", 4, 12 } }, mur = { { "trumna", 4 }, { "misa", 3 }, { "urny", 2 } }, luz = { { "rolka", 4 } } },
	tematy = {
		{ pole = "kuku", mur = { { "stolb", 2 }, { "regal", 1 }, { "misa", 1 } }, luz = { { "rolka", 5 } } }, -- pracownia
		{ pole = "kuku", mur = { { "wanna", 3 }, { "sznurb", 1 } }, luz = { { "rolka", 2 } } }, -- kąpiele w soli
		{ pole = "kuku", tyl = { "grob" }, mur = { { "trumna", 4 }, { "misa", 1 } } }, -- poczekalnia
		{ pole = "kuku", mur = { { "urny", 3 }, { "waza", 3 } } }, -- skład urn
		{ pole = "kuku", mur = { { "regal", 3 }, { "sznurb", 2 } }, luz = { { "rolka", 6 } } }, -- magazyn bandaży
		{ pole = "kuku", mur = { { "lezacy", 3 }, { "posag", 1 } } }, -- sypialnia
		{ pole = "kuku", tyl = { "skarbiec" }, mur = { { "skarb", 2 }, { "posag", 2 } }, luz = { { "monety", 8 } } }, -- kasa
	},
}

-- ---------- potwory ----------
L.T = {
	p5rolka = { n = "ROLL MODEL", hp = 260, exp = 96, zl = { 25, 39 }, r = .9, wys = 2.2, pas = 3.3, prog = 9, hoj = 1, od = 22, go = 38, re = .3, glos = { "szmata", .7, 1.2 }, odr = .6, zyw = 14, kol = { KRE, PAP, KOSC } },
}
for k, t in Bo.T do L.T[k] = t end
L.STANY = { "p5rpoza", "p5rjedz", "p5rpusta", "p5rzwija" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.KTO = {
	r = "p5rolka p5mal p5mal", v = "p5urna p5rolka p5mal", t = "p5luk p5luk p5rolka", s = "p5rolka p5rolka", w = "p5urna p5mal p5mal", o = "p5obe p5rolka", N = "p5gniazdo",
}
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "p5anu", "he already has your size", Bo.SCENKI, Bo.SMIERC
L.RADA = "Smash the four jars! Each one lends him a power. His own hook breaks them too, if you stand in the right spot."

local G_, N_ = nil, nil
function L.start(N)
	G_, N_ = N.G, N
	Bo.start(N, L.RU) W.start(N)
	local G, Be, obrot, gonKota, sila, los, sypnij, poc = N.G, N.Be, N.obrot, N.gonKota, N.sila, N.los, N.sypnij, N.poc
	local cCZ = O.c(PAL.czer)
	local BAN = { KRE, PAP, KOSC }
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	-- rolka: poprawia lok, kładzie się i toczy przez kotka, a za nią zostaje lepki bandaż. Na końcu jest z niej sama tekturka i chwilę to potrwa, zanim się zwinie
	function L.RU.p5rolka(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p5rpoza" then
			if not w.bum then
				w.bum = true local rot = G.cel(w, dx, dy) w.rot, w.a0 = rot, rot
				local x, y = G.kier(rot) local n = 2 while n < min(11, d + 4.5) and not G.wysokie(w.x + x * n, w.y + y * n) do n += .5 end w.dlu = n - .6
				Be.pas(w.x, w.y, rot, w.dlu + .6, .95, .62, sila(w, 19, 25), w, nil, { kolor = cCZ })
			end
			if w.t > .6 then stan(w, "p5rjedz") w.prz, w.sl = 0, 0 G.dzwiek("g_turla", .6, 1.5) end
		elseif w.stan == "p5rjedz" then
			local x, y = G.kier(w.a0) local k = min(24 * dt, w.dlu - w.prz) G.rusz(w, x * k, y * k) w.prz += k w.faza += dt * 16
			if w.prz > w.sl then w.sl += 1.5 Be.kaluza(w.x, w.y, .95, 3.4, { dmg = sila(w, 5, 7), ef = "lep", kolor = O.c(KRE) }) table.insert(poc, { typ = "p5rslad", x = w.x, y = w.y, z = 0, vx = x, vy = y, t = 0, dl = 3.4, stoi = true, kto = w }) end
			if w.prz >= w.dlu - .05 or w.t > .8 then stan(w, "p5rpusta") sypnij(w.x, w.y, .8, 8, BAN, 6) G.dzwiek("karton", .5, 1.5) end
		elseif w.stan == "p5rpusta" then
			if w.t > 2 then stan(w, "p5rzwija") G.dzwiek("szmata", .6, 1.4) end
		elseif w.stan == "p5rzwija" then
			if w.t > .5 then stan(w, "stoi") w.odp = los(.7, 1.4) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .8)) - dt)
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if w.odp <= 0 and d < 8.5 then stan(w, "p5rpoza") G.dzwiek("szmata", .6, 1.6) return end
			if d > 5 then w.stan = "idzie" gonKota(w, dx, dy, 5.4, dt) else w.stan = "stoi" end
		else return true end
	end
end
-- lepki bandaż po rolce; f = kierunek 0..7
function L.POC.p5rslad(f) local o = R.model(f * 22.5, 1.9) o:m(0, 0, 0, 8, 8.4, .5, KRE) o:m(0, 0, .3, 8.4, 1, .4, KOSC) o:m(0, 3.4, .3, 8.4, 1, .4, KOSC) return R.duszek(o, { prog = .3 }) end
local function frSlad(p) return not p.typ and 0 or floor(math.deg(math.atan2(p.vx, -p.vy)) / 22.5 + .5) % 8 end
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st, t = w.stan, w.t
	local f = floor(czas * 3 + w.x) % 4
	if st == "p5rpoza" then f = 12 elseif st == "p5rjedz" then f = 4 + floor(czas * 18) % 4 elseif st == "p5rpusta" then f = 8 + floor(t * 6) % 2 elseif st == "p5rzwija" then f = t < .25 and 10 or 11 elseif st == "idzie" then f = floor(czas * 8 + w.x) % 2 end
	return duszek(`p5rol{r}/{f}`, M.rolka, r * 22.5, f)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, a[1], a[2], a[3]) end) end
	for r = 0, 15 do for f = 0, 12 do d(`p5rol{r}/{f}`, M.rolka, r * 22.5, f) end end
	for f = 0, 7 do d("bep5rslad" .. f, L.POC.p5rslad, f) end
	Bo.zadania(d)
end

-- ---------- haki poziomu ----------
function L.krok(dt) if not G_ then return end for _, p in N_.poc do if p.typ == "p5rslad" and not p.fr then p.fr = frSlad end end Bo.krok(dt) end
function L.czysc() Bo.czysc() end
function L.podloga(ekran) W.podloga(ekran) if G_ then Bo.podloga(ekran) end end
function L.duszki(dodaj, duszek, czas) W.pyl(dodaj, duszek, czas, "p5kurz", PAL.zloto, PAL.ppiasekj) if G_ then Bo.duszki(dodaj, duszek, czas) end end

-- ---------- zadanie od kota ----------
-- drugie śniadanie w urnie: wystaje z niej rybi ogon
local function sniadanie(f)
	local o = R.model(45, 1.7) local s = ({ 0, 5, 0, -5 })[f % 4 + 1]
	D.kr(o, 0, 0, 0, 9, 1.4, ZLC) D.kr(o, 0, 0, 1.2, 11.4, 3, PAL.pturkus) D.kr(o, 0, 0, 4, 12.6, 4.6, PAL.pturkusj) D.kr(o, 0, 0, 8.4, 11, 1.6, PAL.pturkus) D.kr(o, 0, 0, 9.8, 9, 1.2, ZLO) D.kr(o, 0, 0, 11, 7, .5, INK)
	o:m(0, -6.4, 4.4, 5, .6, 3.4, PAP) o:m(-.6, -6.8, 5.2, 2.4, .4, 1.6, PAL.p5ryba) o:m(1.4, -6.8, 5, 1, .4, 2, PAL.p5ryba) o:m(-1.2, -7, 6, .5, .3, .5, PAP)
	local r = o:at(0, 0, 1.1, 0, 1, 0, s) r:m(0, 0, -1, 4, 2.4, 5, PAL.p5ryba) r:m(0, -1.3, 0, 2.6, .4, 3.4, PAL.pturkusj) r:m(0, 0, 4, 2.4, 1.8, 2, PAL.p5ryba) for q = -1, 1, 2 do r:at(q * .12, 0, .56, 0, 1, 0, q * 30):m(0, 0, 0, 2.6, 1.4, 4.6, PAL.p5ryba) end
	local h = o:at(.36, .1, 1.08, 0, 1, 0, 26 + s) h:m(0, 0, 0, 3, 1.2, 5, PAL.p5tynk) h:m(0, 0, 4.6, 2, 1.2, 1.2, PAL.p5tynk)
	for i = 0, 2 do local e = (f + i * 1.3) % 4 o:m(-9 + sin(e * 2) * 1.4, 0, 10 + e * 2.4, 1.3, 1.3, 1.3, i == 1 and ZLO or PAP) end
	return R.duszek(o, { prog = .55 })
end
L.MOWA = {
	kot = "p5tut", n = "KITTY TUT",
	nowe = "I came for a massage.\nNow I'm a mummy and my\nlunch is in a jar. Help!", ma = "A small blue jar with a\nfish tail sticking out.\nTry the side rooms.", gotowe = "My sardines! Still fresh.\nWow, embalming works.\nHere, treat yourself.", koniec = "Five stars for the jar.\nNo stars for the massage.",
	ile = function() return require(script.Parent.Kampania).st.p5p1sniad and 1 or 0 end, trzeba = 1, zl = 4700, exp = 4100,
	rzecz = { k = "p5p1sniad", tab = "PACKED LUNCH", n = "LUNCH FOUND", m = sniadanie }, nag = "helmz", jak = 4,
}
L.RADAK = "Kitty Tut's lunch jar is in one of the side rooms. Follow the smell of sardines."
-- kotek-mumia: bandaże na głowie, wystaje jedno ucho i korona, której nikt nie miał serca mu zabrać
L.KOT = { "p5tut", function(fut) return {
	fut = fut("bialy"), stroj = { t = KRE, n = PAP, b = KOSC, szal = PAL.pturkus },
	tulow = function(b) for i = 0, 3 do b:at(0, 0, (i * 1.9 - .6) * .1, 0, 1, 0, i % 2 * 12 - 6):m(0, 0, 0, 7.4, 6.4, 1, i % 2 == 0 and PAP or KOSC) end b:m(0, -3.3, 2.4, 2, .6, 2, ZLO) b:m(0, -3.7, 2.9, 1, .4, 1, PAL.pturkus) for q = -1, 1, 2 do b:m(q * 4.4, .6, -1.6, 1.4, .6, 4.4, PAP) end end,
	glowa = function(h)
		-- zwoje na czole i pod brodą, jedno oko zasłonięte
		h:m(0, .2, 9.6, 14.6, 12.4, 1.8, PAP) h:at(0, 0, .82, 0, 1, 0, 5):m(0, .2, 0, 14.4, 12.6, 1.6, KOSC) h:at(0, 0, 1.14, 0, 1, 0, -6):m(0, .4, 0, 13.4, 11, 1.4, KRE) h:at(0, 0, .02, 0, 1, 0, -4):m(0, .2, 0, 14.5, 12.5, 1.5, PAP)
		h:at(-.34, -.68, .44, 0, 1, 0, 14):m(0, 0, -.8, 7.4, .8, 2.8, PAP) h:at(-.34, -.69, .68, 0, 1, 0, 6):m(0, 0, -.6, 7.2, .8, 2.6, KOSC)
		-- podwójna korona, której nikt nie miał serca mu zabrać
		h:m(0, .6, 12, 9.4, 8.4, 1.4, ZLO) h:m(0, .6, 13.2, 8, 7, 2.2, PAL.pindygo) h:m(0, .6, 15.2, 8.6, 7.6, 1, ZLO) h:m(0, -4, 12.4, 2.2, 1.2, 4, PAL.pturkus) h:m(0, -4.7, 15, 1.4, 1.2, 2.4, ZLO)
		h:at(.72, .2, .7, 0, 1, 0, 118):m(0, 0, 0, 1.8, .8, 6, PAP) h:at(.72, .2, .7, 0, 1, 0, 118):m(.5, 0, 5.4, 1.8, .8, 3, KOSC)
	end,
} end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { p5rolka = { cz = { "szmata", .4, 1.6 }, at = { "zryw", .5, 1.6 }, st = { p5rpoza = { "g_smiechM", .4, 1.9 }, p5rpusta = { "g_miech", .5, 1.8 } } } },
	B = { p5anu = {
		ryczy = { "g_wilk", 1.3, .7 }, scena = { "szmata", .8, 1 }, p5aurny = { "g_p5znak", 1, .8 }, p5ahak = { "g_p2lina", .8, 1 }, p5aolej = { "g_babelki", .9, 1.2 }, p5apatrz = { "g_p5pyta", 1, 1 }, p5asoli = { "g_grzechot", 1, .8 },
		p5amiara = { "g_p4tik", 1, 1.2 }, p5anos = { "g_piskK", 1, .9 }, p5arolki = { "g_smiechM", 1.1, .9 }, p5azapl = { "g_miech", 1, 1.2 }, p5apuder = { "g_p5wdech", 1, 1.1 }, p5aszok = { "g_p5blad", 1, 1 }, p5aprzest = { "g_wilk", 1.4, .7 }, oglusz = { "g_miech", 1, 1.2 },
	} },
}
return L
