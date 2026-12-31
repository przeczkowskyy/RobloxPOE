--!native
--!optimize 2
-- Kraina pustyni 3, poziom 1: chwiejny płaskowyż i stara bocznica kolejowa: szyby, semafory, wieże ciśnień i ciuchcia, która nigdzie nie jedzie. Nowy potwór: HANDCAR GOPHERS, dwa susły na jednej drezynie.
-- Boss TUSKER THE TILTER: walka w Pus3p1b.luau, wygląd w Pus3p1c.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo = require(script.Parent.Pus3p1b)
local W = Bo.W
local L = {}
local abs, max, min, floor, sqrt = math.abs, math.max, math.min, math.floor, math.sqrt
local PAP, ZL, INK = PAL.papier, PAL.zloto, PAL.tusz

-- ---------- losowa mapa ----------
L.LOSUJ = { gr = { r = 4, p = 5, b = 4, s = 2, e = 3, g = 2, o = 2 }, ile = 35, N = 2, staw = 0 }
L.ODC = { PAL.p3krem, .1, 1.03 }
L.KRAJ = {
	-- arena to wielka obrotnica: deski, dwie pary szyn na krzyż i żelazna obręcz
	zie = function(x, y, q)
		if q.r then
			if q.r > 21.4 then return "p3scc", 1 end
			if q.r > 19.6 then return q.k == 1 and "p3kop" or "p3kopj", 1 end
			if q.r > 18.8 then return "zloto", 1 end
			if q.r < 3.4 then return q.r < 1.3 and "czer" or q.r < 2.4 and "zloto" or "p3kop", 1 end
			local u, v = (q.dx + q.dy) * .7071, (q.dx - q.dy) * .7071
			if abs(abs(v) - 2.1) < .5 then return "p3kopj", 1 end
			if abs(v) < 2.6 then return floor(u / 1.4) % 2 == 0 and "p3krem" or "p3scc", 1 end
			return floor(v / 1.8) % 2 == 0 and "p3sc" or "p3krem", 1
		end
		-- szlak wygląda jak stary nasyp z podkładami
		if q.sz < 1.7 and not (q.rd and q.rd < 11) then return q.sz < .9 and (x + y) % 3 == 0 and "p3kopj" or q.k == 1 and "p3sc" or "p3scc", 1 end
		return L.baza.KRAJ.zie(x, y, q)
	end,
	sciany = { { "glaz", 14, 6 }, { "semafor", 8, 11 }, { "wagonik", 9, 9 }, { "koziol", 6, 12 }, { "kaktus", 10, 8 }, { "grzybek", 6, 13 }, { "opuncja", 7, 9 }, { "beczka", 9, 9 }, { "ruda", 7, 11 } },
	luz = { { "kamyki", 120, 1.4 }, { "kepka", 110, 1.4 }, { "krzaczek", 26, 3.4 }, { "torS", 24, 5 }, { "bagaz", 16, 7 }, { "zwrotnica", 8, 9 }, { "kosci", 12, 6 } },
	arena = { tyl = { "ciuchcia" }, mur = { { "semafor", 4 }, { "koziol", 2 }, { "wagonik", 3 }, { "wieza", 1 }, { "bagaz", 3 }, { "glaz", 3 } }, luz = { { "bagaz", 3 }, { "kamyki", 8 } } },
	duza = { tyl = { "szyb" }, mur = { { "wagonik", 3 }, { "lampka", 3 }, { "stempel", 1 }, { "ruda", 2 } }, luz = { { "torS", 4 }, { "kamyki", 8 } } },
	tematy = {
		{ tyl = { "ciuchcia" }, mur = { { "semafor", 1 }, { "bagaz", 3 }, { "beczka", 2 } }, luz = { { "torS", 4 } } }, -- odstawiony pociąg
		{ tyl = { "wieza" }, mur = { { "semafor", 2 }, { "zwrotnica", 1 }, { "bagaz", 4 } }, luz = { { "torS", 3 } } }, -- stacja
		{ tyl = { "szyb" }, mur = { { "wagonik", 2 }, { "lampka", 2 }, { "ruda", 3 } }, luz = { { "kamyki", 6 } } }, -- kopalnia
		{ tyl = { "szopa" }, mur = { { "drezyna", 1 }, { "koziol", 1 }, { "kolo", 2 }, { "beczka", 2 } }, luz = { { "torS", 4 } } }, -- warsztat drezyn
		{ mur = { { "krysztal", 3 }, { "ruda", 3 }, { "lampka", 2 } }, luz = { { "kamyki", 8 } } }, -- żyła kryształów
		{ mur = { { "tnt", 2 }, { "beczka", 3 }, { "tablica", 1 } }, luz = { { "bagaz", 2 } } }, -- skład dynamitu
		{ tyl = { "skala" }, mur = { { "glaz", 5 }, { "grzybek", 2 } }, luz = { { "kosci", 3 } } }, -- głazy, które zaraz spadną
	},
}

-- ---------- potwory ----------
L.T = {
	p3drez = { n = "HANDCAR GOPHERS", hp = 270, exp = 84, zl = { 19, 31 }, r = 1, wys = 2.6, pas = 3.8, prog = 11, hoj = 1.2, od = 22, go = 42, re = .35, glos = { "drewno", .6, 1.2 }, odr = .3, panc = 15, dud = true, kol = { PAL.p3drewj, PAL.p3sur, PAL.czer } },
}
for k, v in Bo.T do L.T[k] = v end
L.STANY = { "p3dzwoni", "p3jedzie", "p3kloca" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.POC = Bo.POC
L.KTO = {
	r = "p3str p3drez", p = "p3drez p3drez", b = "p3sur p3sur p3sur", s = "p3pan p3pan p3drez", e = "p3koz p3koz", g = "p3koz p3drez p3sur", o = "p3kak p3drez", N = "p3tnt",
}
L.N, L.WAGA = "TILTING MESA", { 3.1, 2.2 }
L.MO = 4.1
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "p3tusk", "please stay on your side of the platform", { p3tusk = Bo.SCENKA }, { p3tusk = Bo.PADA }
L.RADA = "He leans where you stand. Put a boulder between you and him, and go bowling."

L.RU = Bo.RU
local RU = L.RU
function L.start(N)
	Bo.start(N)
	local G, kot, Be = N.G, N.kot, N.Be
	local obrot, nowyStan, sila, los, sypnij = N.obrot, N.nowyStan, N.sila, N.los, N.sypnij
	local ISK = { PAL.blyskj, ZL, PAP }
	-- drezyna: dzwoni, rusza prosto przed siebie i nie umie skręcać; gdy stanie, susły kłócą się, czyja to wina
	function RU.p3drez(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p3dzwoni" then
			if not w.bum then
				w.bum = true w.rot = G.cel(w, dx, dy) w.leci = min(11, d + 4) G.dzwiek("g_dzwon", .35, 2.4)
				Be.pas(w.x, w.y, w.rot, w.leci, 1, .56, sila(w, 21, 27), w, nil, { od = .6 })
			end
			if w.t > .56 then w.bum = nil nowyStan(w, "p3jedzie") G.dzwiek("rzmetal", .6, 1.3) end
		elseif w.stan == "p3jedzie" then
			local u, v = G.kier(w.rot) local x, y = w.x, w.y G.rusz(w, u * 19 * dt, v * 19 * dt) w.faza = (w.faza or 0) + dt * 24
			if los(0, 1) < dt * 24 then sypnij(w.x - u, w.y - v, .5, 1, ISK, 4) end
			local s = sqrt((w.x - x) ^ 2 + (w.y - y) ^ 2)
			local wbity = s < 19 * dt * .4
			if wbity then G.dzwiek("cialo", .7, 1.1) G.dzwiek("drewno", .7, .9) sypnij(w.x + u, w.y + v, .8, 10, ISK, 6) end
			if wbity or w.t > (w.leci or 8) / 19 then w.dluzej = wbity and .9 or 0 nowyStan(w, "p3kloca") end
		elseif w.stan == "p3kloca" then
			local n = floor(w.t / .45) if n ~= w.bum then w.bum = n G.dzwiek("g_mysz", .4, n % 2 == 0 and 1.3 or 1.7) end
			if w.t > 1.3 + (w.dluzej or 0) then w.bum = nil w.odp = los(.5, 1.3) nowyStan(w, "stoi") end
		elseif gon then
			w.odp = max(0, (w.odp or los(0, 1)) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 200 * dt)
			if d < 8 and w.odp <= 0 and abs(r) < 30 then w.bum = nil nowyStan(w, "p3dzwoni") return end
			if d > 5 then w.stan = "idzie" N.gonKota(w, dx, dy, 6, dt) else w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st = w.stan
	local f = st == "idzie" and floor((w.faza or 0) * .7) % 4 or st == "p3jedzie" and floor((w.faza or 0)) % 4 or st == "p3kloca" and 4 + floor(w.t * 7) % 2 or st == "p3dzwoni" and floor(w.t * 16) % 4 or 0
	return duszek(`p3drz{r}{f}`, W.drezyna, r * 22.5, f)
end
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 5 do table.insert(l, function() duszek(`p3drz{r}{f}`, W.drezyna, r * 22.5, f) end) end end
	Bo.zadania(l, duszek)
end
function L.krok(dt) L.baza.krok(dt) Bo.krok(dt) end
function L.podloga(ekran, O) L.baza.podloga(ekran, O) Bo.podloga(ekran, O) end
function L.duszki(dodaj, duszek, czas) L.baza.duszki(dodaj, duszek, czas) Bo.cialo(dodaj, duszek, czas) end
function L.czysc() L.baza.czysc() Bo.czysc() end
function L.zginal(w) L.baza.zginal(w) end

-- ---------- kot z zadaniem: zawiadowca, który czeka na pociąg od czterdziestu lat ----------
L.MOWA = {
	kot = "p3zawiadowca", n = "STATIONMASTER STAN",
	nowe = "The 9:15 is a bit late.\nForty years late.\nWho took my TIMETABLE?!", ma = "Without the timetable\nnobody knows how late\nwe are!", gotowe = "My timetable! Let me see...\n\"NO TRAINS. EVER.\"\nWell, that explains a lot.", koniec = "Next train: never.\nPlease stand behind\nthe yellow line.",
	ile = function() return require(script.Parent.Kampania).st.p3rozklad and 1 or 0 end, trzeba = 1, zl = 4800, exp = 3400,
	rzecz = { k = "p3rozklad", tab = "THE OLD TIMETABLE", n = "TIMETABLE FOUND", m = W.rozklad }, nag = "helmz", jak = 4,
}
L.RADAK = "The timetable blew off the platform and landed near the rails."
L.KOT = { "p3zawiadowca", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAL.p3dren, n = PAL.p3drenc, b = INK, szal = PAL.czer },
		-- mundur: guziki, kieszonkowy zegarek na łańcuszku, chorągiewka za pasem
		tulow = function(b)
			for i = 0, 2 do for q = -1, 1, 2 do b:m(q * 1.4, -3.6, 1.4 + i * 1.8, .8, .4, .8, ZL) end end b:m(0, -3.4, .2, 8.4, .8, 1.2, INK)
			for i = 0, 2 do b:m(-3 + i * .8, -3.8, 2.4 - abs(i - 1) * .5, .6, .4, .5, ZL) end b:m(-3.6, -3.9, 1, 1.6, .7, 1.6, ZL) b:m(-3.6, -4.3, 1.3, 1, .3, 1, PAP)
			b:at(.4, -.1, .1, 0, 1, 0, 20):m(0, 0, 0, .7, .7, 7, PAL.p3drewj) b:at(.4, -.1, .1, 0, 1, 0, 20):m(1.8, 0, 4, 3, .4, 2.8, PAL.p3kak)
		end,
		-- czerwona czapka zawiadowcy z daszkiem, siwe wąsy i monokl
		glowa = function(h)
			h:m(0, .3, 9.4, 10.6, 9.6, 1.6, INK) h:m(0, .3, 10.9, 12, 11, 2, PAL.czer) h:m(0, .3, 12.8, 11, 10, .7, PAL.czerj) h:m(0, -5.6, 9.2, 7.6, 3, .8, INK) h:m(0, -5, 10.8, 2.4, .7, 1.8, ZL)
			for q = -1, 1, 2 do h:at(q * .16, -.56, .24, 0, 1, 0, q * 18):m(q * 1.2, 0, 0, 3.4, .9, 1.1, PAP) end
			h:m(2.4, -5.5, 4.2, 3, .3, 3, ZL) h:m(2.4, -5.7, 4.6, 2.2, .3, 2.2, PAL.blyskj) h:m(3.8, -5.4, 1, .4, .3, 3.4, ZL)
		end }
end }

-- ---------- dźwięki (słoń i gwizdek: te same nagrania, co mosiężny słoń, dmuchawa i czajnik w innych krainach, tylko niżej) ----------
L.GLOSY = {
	dzwieki = {
		g_p3slon = { { { 9114300941, 0, .7, 1, 1.8 } }, { { 9114300947, 0, .7, 1, 1.8 } } },
		g_p3gwizd = { { { 9125580555, 0, .5, .9, 1.5 }, { 9117654124, .05, .6, 1.7, .9 } } },
	},
	P = { p3drez = { cz = { "g_mysz", .4, 1.4 }, at = { "g_dzwon", .3, 2.4 }, st = { p3kloca = { "g_szczur", .5, 1.5 } } } },
	B = {
		p3tusk = {
			ryczy = { "g_p3slon", 1.4, .8 }, p3zwir = { "g_wdech", .9, .7 }, p3depcze = { "g_p3slon", .6, 1.2 }, p3ciska = { "g_p3slon", .8, 1 }, p3skok = { "g_p3slon", 1, 1.2 }, p3napiera = { "g_goliat", .7, .8 }, p3hustawka = { "g_p3slon", 1.2, 1.4 },
			p3lezy = { "g_p3slon", .9, .7 }, p3rozk = { "g_p3gwizd", 1, 1 }, p3wdech = { "g_wdech", 1.2, .5 }, p3salwa = { "g_p3slon", 1, 1.1 }, p3kich = { "g_slina", 1, .7 }, oglusz = { "g_p3slon", .8, .8 },
		},
	},
	petla = { 9114057104, .35 },
}
return L
