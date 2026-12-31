--!native
--!optimize 2
-- Kraina pustyni 3, poziom 2: wąwóz, który odpowiada. Ktoś namalował na skałach tunele, porozstawiał skrzynie ACME, kowadła i gramofony. Nowy potwór: JACKALOPE, zając z porożem.
-- Boss COYOTE CAL: walka w Pus3p2b.luau, wygląd w Pus3p2c.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo = require(script.Parent.Pus3p2b)
local W = Bo.W
local L = {}
local abs, max, min, floor, sqrt = math.abs, math.max, math.min, math.floor, math.sqrt
local PAP, ZL, INK = PAL.papier, PAL.zloto, PAL.tusz

-- ---------- losowa mapa ----------
L.LOSUJ = { gr = { r = 2, p = 3, b = 3, o = 4, s = 5, e = 2, f = 5, g = 2 }, ile = 35, N = 2, staw = 0 }
L.ODC = { PAL.p3piasj, .16, 1.02 }
L.KRAJ = {
	-- arena: kręgi jak fale głosu, od środka do ścian
	zie = function(x, y, q)
		if q.r then
			if q.r > 21 then return "p3piasc", 1 end
			if q.r > 19.8 then return "p3fio", 1 end
			local e = q.r % 4.4
			if q.r < 1.6 then return "p3fio", 1 end
			return e < .9 and (q.k == 1 and "p3fioj" or "p3piasj") or q.k == 1 and "p3krem" or "p3sc", 1
		end
		if q.sz < 1.4 and not (q.rd and q.rd < 11) then return q.k == 1 and "p3krem" or "p3sc", 1 end
		return L.baza.KRAJ.zie(x, y, q)
	end,
	sciany = { { "glaz", 12, 6 }, { "kakt", 12, 7 }, { "kaktus", 10, 8 }, { "acme", 12, 8 }, { "grzybek", 8, 11 }, { "totem", 6, 13 }, { "plot", 10, 8 }, { "strzalki", 7, 11 }, { "kowadlo", 7, 11 }, { "gramofon", 5, 14 } },
	luz = { { "kamyki", 110, 1.4 }, { "kepka", 120, 1.4 }, { "krzaczek", 34, 3 }, { "biegacz", 18, 5 }, { "czaszka", 10, 8 }, { "banjo", 6, 12 }, { "kosci", 16, 5 } },
	arena = { tyl = { "malunek" }, mur = { { "gramofon", 4 }, { "acme", 4 }, { "kowadlo", 3 }, { "strzalki", 2 }, { "kakt", 3 }, { "totem", 2 } }, luz = { { "kamyki", 6 } } },
	duza = { tyl = { "dylizans" }, mur = { { "fasada", 1 }, { "plot", 3 }, { "ognisko", 1 }, { "kolo", 2 } }, luz = { { "biegacz", 4 }, { "banjo", 1 } } },
	tematy = {
		{ tyl = { "malunek" }, mur = { { "strzalki", 2 }, { "acme", 2 }, { "kowadlo", 1 } }, luz = { { "kamyki", 6 } } }, -- pułapka na strusia
		{ tyl = { "fasada" }, mur = { { "beczka", 3 }, { "plot", 2 }, { "kolo", 1 } }, luz = { { "biegacz", 3 } } }, -- miasteczko z dykty
		{ tyl = { "namiot" }, mur = { { "ognisko", 1 }, { "gramofon", 1 }, { "acme", 1 } }, luz = { { "banjo", 1 }, { "krzaczek", 3 } } }, -- próba zespołu
		{ mur = { { "kakt", 6 }, { "kaktus", 3 } }, luz = { { "czaszka", 2 } } }, -- kaktusy, które na coś patrzą
		{ tyl = { "luk" }, mur = { { "totem", 2 }, { "glaz", 3 } }, luz = { { "kosci", 4 } } }, -- skalna brama
		{ mur = { { "gramofon", 4 }, { "slonce", 1 } }, luz = { { "kamyki", 5 } } }, -- gramofony grają same sobie
		{ mur = { { "acme", 6 }, { "kowadlo", 3 }, { "tnt", 1 } }, luz = { { "kamyki", 4 } } }, -- niezapłacone przesyłki
	},
}

-- ---------- potwory ----------
L.T = {
	p3rog = { n = "JACKALOPE", hp = 235, exp = 86, zl = { 19, 31 }, r = .8, wys = 2.6, pas = 3.8, prog = 10, hoj = 1.1, od = 22, go = 42, re = .25, glos = { "pisk", .6, 1.1 }, odr = .6, kol = { PAL.p3surc, PAL.p3surj, PAL.p3rogj } },
}
for k, v in Bo.T do L.T[k] = v end
L.STANY = { "p3tupta", "p3susy", "p3utknal" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.POC = Bo.POC
L.KTO = {
	r = "p3str p3rog", p = "p3pan p3pan p3rog", b = "p3sur p3sur p3rog", o = "p3kak p3rog", s = "p3kak p3mal p3mal p3mal", e = "p3koz p3rog", f = "p3rog p3rog p3rog", g = "p3gek p3gek p3rog", N = "p3tnt",
}
L.N, L.WAGA = "ECHO GULCH", { 3.1, 2.2 }
L.MO = 4.2
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "p3cal", "he sings it once, the canyon sings it twice", { p3cal = Bo.SCENKA }, { p3cal = Bo.PADA }
L.RADA = "Every yodel comes back, so roll twice. When he aims the ACMEOW crate, run far away: the rubber band returns it."

L.RU = Bo.RU
local RU = L.RU
function L.start(N)
	Bo.start(N)
	local G, kot, Be = N.G, N.kot, N.Be
	local obrot, nowyStan, sila, los, sypnij = N.obrot, N.nowyStan, N.sila, N.los, N.sypnij
	local KURZ = { PAL.p3pyl, PAL.p3piasj, PAL.p3krem }
	local KAT = { 34, -34, 0 } -- zygzak: w bok, w drugi bok i prosto rogami
	local SUS, VS = 3.5, 15
	-- zając: tupie, potem trzy susy zygzakiem; ostatni kończy z porożem w ziemi
	function RU.p3rog(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p3tupta" then
			if not w.bum then
				w.bum = true local a = G.cel(w, dx, dy) local s = los(0, 1) < .5 and -1 or 1 local x, y = w.x, w.y w.p3tr = {}
				for i, k in KAT do local r = i == 3 and G.kat(w.x + dx - x, w.y + dy - y) or a + k * s
					if i == 3 and abs((r - a + 180) % 360 - 180) > 70 then r = a end
					local u, v = G.kier(r) table.insert(w.p3tr, r) Be.pas(x, y, r, SUS, .85, .5 + (i - .5) * SUS / VS, sila(w, i == 3 and 21 or 15, i == 3 and 27 or 19), w) x, y = x + u * SUS, y + v * SUS end
				w.rot = w.p3tr[1]
			end
			local n = floor(w.t / .13) if n ~= w.tup then w.tup = n G.dzwiek("g_kroki", .3, 1.8) sypnij(w.x, w.y, .4, 1, KURZ, 3) end
			if w.t > .5 then w.bum = nil w.tup = nil w.i = 0 nowyStan(w, "p3susy") end
		elseif w.stan == "p3susy" then
			local T = SUS / VS local i = min(3, floor(w.t / T) + 1)
			if not w.p3tr then nowyStan(w, "stoi") return end
			if i ~= w.i then w.i = i w.rot = w.p3tr[i] G.dzwiek("rzut", .4, 1.7) end
			local u, v = G.kier(w.rot) G.rusz(w, u * VS * dt, v * VS * dt) w.z = abs(math.sin(w.t / T * math.pi)) * .8
			if w.t > T * 3 then w.z = 0 G.dzwiek("wbita", .6, 1.4) sypnij(w.x + u, w.y + v, .6, 8, KURZ, 5) nowyStan(w, "p3utknal") end
		elseif w.stan == "p3utknal" then
			if w.t > 1.5 then w.odp = los(.5, 1.3) G.dzwiek("g_pop", .4, 1.5) nowyStan(w, "stoi") end
		elseif gon then
			w.z = 0
			w.odp = max(0, (w.odp or los(0, 1)) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d < 9 and w.odp <= 0 and abs(r) < 40 then w.bum = nil nowyStan(w, "p3tupta") return end
			if d > 5.5 then w.stan = "idzie" N.gonKota(w, dx, dy, 6.8, dt) elseif d < 3 then w.stan = "idzie" N.gonKota(w, -dx, -dy, 5, dt) else w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st, t = w.stan, w.t
	local f = st == "idzie" and floor((w.faza or 0) * .6) % 4 or st == "p3tupta" and (floor(t * 15) % 2 == 0 and 4 or 0) or st == "p3susy" and (t * 15 / 3.5 % 1 < .6 and 5 or 6) or st == "p3utknal" and 7 + floor(t * 9) % 2 or 0
	return duszek(`p3rogz{r}{f}`, W.rogacz, r * 22.5, f)
end
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 8 do table.insert(l, function() duszek(`p3rogz{r}{f}`, W.rogacz, r * 22.5, f) end) end end
	Bo.zadania(l, duszek)
end
function L.krok(dt) L.baza.krok(dt) Bo.krok(dt) end
function L.podloga(ekran, O) L.baza.podloga(ekran, O) Bo.podloga(ekran, O) end
function L.duszki(dodaj, duszek, czas) L.baza.duszki(dodaj, duszek, czas) Bo.cialo(dodaj, duszek, czas) end
function L.czysc() L.baza.czysc() Bo.czysc() end
function L.zginal(w) L.baza.zginal(w) end

-- ---------- kot z zadaniem: stroiciel kanionu; kanion fałszuje o pół tonu ----------
L.MOWA = {
	kot = "p3stroiciel", n = "PITCH-PERFECT PETE",
	nowe = "Hear that echo?\nHalf a note too low!\nI lost my TUNING FORK.", ma = "La, la, la...\nNo. The canyon is still\nout of tune.", gotowe = "My fork! PLING!\n...\n(PLING!) Perfect.\nThis is for you (you).", koniec = "Do not clap here.\nIt takes four hours\nto stop.",
	ile = function() return require(script.Parent.Kampania).st.p3kamerton and 1 or 0 end, trzeba = 1, zl = 4900, exp = 3550,
	rzecz = { k = "p3kamerton", tab = "A VERY SERIOUS FORK", n = "TUNING FORK FOUND", m = W.kamerton }, nag = "piers", jak = 4,
}
L.RADAK = "The tuning fork still hums somewhere among the crates."
L.KOT = { "p3stroiciel", function(fut)
	return { fut = fut("czarny"), stroj = { t = PAP, n = PAL.p3fio, b = INK, szal = PAL.p3fioj },
		-- kamizelka z nutą, szelki, kamertony w kieszeni
		tulow = function(b)
			for q = -1, 1, 2 do b:m(q * 2.9, -3.4, 1, 2.4, .6, 6.6, PAL.p3fio) end b:m(0, -3.6, 1, .8, .4, 6, ZL)
			b:m(-2.6, -3.9, 2, 1.5, .5, 1.2, INK) b:m(-2, -3.9, 3, .5, .5, 2.4, INK) b:m(-1.4, -3.9, 4.8, 1.2, .5, .6, INK)
			for i = 0, 1 do b:m(2.2 + i * 1.4, -3.9, 4, .5, .5, 2.8, PAL.stalj) end b:m(2.9, -3.9, 3.6, 2.4, .5, .7, PAL.stal)
		end,
		-- melonik, wielka trąbka do ucha, zmrużone oko
		glowa = function(h)
			h:m(0, 0, 9.4, 13, 12, 1, INK) h:m(0, 0, 10.3, 9.4, 9, 2.8, INK) h:m(0, 0, 13, 7, 6.8, 1, INK) h:m(0, 0, 10.4, 9.8, 9.4, 1.2, PAL.p3fioj)
			local t = h:at(.62, -.1, .5, 0, 1, -20, 50) for i = 0, 4 do t:m(0, 0, i * 1.6, 1.4 + i * 1.1, 1.4 + i * 1.1, 1.7, i % 2 == 0 and ZL or PAL.zlotoc) end t:m(0, 0, 8, 4.6, 4.6, .3, INK)
			h:m(-2.6, -5.6, 5, 3, .4, .8, INK)
		end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { p3rog = { cz = { "g_mysz", .4, .9 }, at = { "g_kroki", .5, 1.6 }, st = { p3utknal = { "g_piskK", .5, 1.6 } } } },
	B = {
		p3cal = {
			ryczy = { "g_wycie", 1.4, 1.3 }, p3strun = { "g_wilk", .7, 1.3 }, p3jodl = { "g_wycie", 1, 1.6 }, p3slucha = { "g_wdech", .6, 1.4 }, p3proca = { "g_smiechK", .9, .7 }, p3puszcza = { "g_wilk", .6, 1.6 }, p3osmal = { "g_piskK", 1, .5 },
			p3malu = { "g_smiechK", .9, .8 }, p3plask = { "g_wilk", 1, 1.8 }, p3kanon = { "g_wycie", 1.1, 1.5 }, p3solo = { "g_smiechK", 1.1, .65 }, p3uklon = { "g_smiechK", .8, .9 }, oglusz = { "g_wilk", .9, .8 },
		},
	},
	petla = { 9114057104, .45 },
}
return L
