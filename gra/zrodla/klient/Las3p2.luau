--!native
--!optimize 2
-- Stary las, poziom 2: jedwabna dolina. Pajęczyny, szpule większe od kotka, manekiny i szafy między drzewami; po ściółce chodzą na ostrzach nożyce MISTER SNIPS. Boss: Las3p2b.luau.
-- Czego tu nie ma, bierze się z Las3.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo, W = require(script.Parent.Las3p2b), require(script.Parent.Lasp)
local L = { POC = Bo.POC, T = Bo.T, RU = Bo.RU, STANY = Bo.STANY, rysuj = Bo.rysuj }
local sin, cos, abs, floor = math.sin, math.cos, math.abs, math.floor
local INK, PAP, kr = PAL.tusz, PAL.papier, W.kr

L.KTO = {
	n = "l3pnozyk l3pnozyk l3pnozyk", c = "l3pnozyk l3pnozyk l3pajaczek l3pajaczek", p = "l3pajak l3pajak l3pajak", q = "l3pajak l3pajaczek l3pajaczek l3pajaczek", j = "l3jez l3jez l3jez",
	s = "l3sowa l3sowa", t = "l3borsuk l3pajak", m = "l3mis", N = "l3kokon",
}
L.N = "SILKEN HOLLOW"
L.BOSS, L.WEJ, L.SCENKI = "l3pwdowa", "one size fits all. forever", { l3pwdowa = Bo.SCENKA }
L.SMIERC = { l3pwdowa = Bo.PADA }
L.RADA = "When she rides her web, smash the bobbin she is sliding to. She falls on her back."

-- ---------- haki poziomu ----------
local G_, PO = nil, {} for _, n in Bo.POCISKI do PO[n] = true end
function L.start(N) G_ = N.G Bo.start(N) end
function L.krok(dt)
	Bo.krok(G_.wrogowie, G_, dt)
	for _, p in require(script.Parent.Bestie).poc do if PO[p.typ] and not p.fr then Bo.pocisk(p) end end
end
L.podloga, L.duszki, L.czysc = Bo.podloga, Bo.duszki, Bo.czysc
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 12 do table.insert(l, function() duszek(`l3pnoz{r}{f}`, Bo.nozyk, r * 22.5, f) end) end end
	for r = 0, 15 do for _, q in { { "stoi", 4 }, { "idzie", 8 }, { "scieg", 2 }, { "ciagnie", 4 }, { "rzuca", 2 }, { "slizg", 1 }, { "kuca", 4 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`l3pwdowa{q[1]}{r}{f}1`, Bo.wdowa, r * 22.5, q[1], f, 1) end) end end end
end

-- ---------- mapa ----------
L.ODC = { PAL.fioletj, .15 }
L.LOSUJ = { gr = { n = 7, c = 4, p = 4, q = 3, j = 3, s = 2, t = 3, m = 1 }, ile = 34, N = 2, staw = 0, jez = 0 }
local LATY = { "l3ptkz", "l3pwrz", "l3traw", "l3pwrzc" }
L.KRAJ = {
	-- ciemna ściółka ze ścieżką jak wstążka; arena to patchworkowa kołdra zszyta białą nicią
	zie = function(x, y, q)
		if q.r then
			if q.r > 20 and q.r < 21.2 then return "krem", 1 end
			if q.r > 21.2 then return q.k == 1 and "l3dabj" or "l3trawc", 0 end
			local a, b = floor(q.dx + .5), floor(q.dy + .5)
			local i, j = a // 5, b // 5
			if a % 5 == 0 and b % 2 == 0 or b % 5 == 0 and a % 2 == 0 then return "krem", 1 end
			return LATY[(i * 3 + j * 2 + (i * j) % 2) % 4 + 1], 0
		end
		if q.sz < 1.7 then return floor(x * .7 + y * .7) % 5 == 0 and "krem" or "l3pwrz", 1 end
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12) then return "krem", 1 end
		if q.s > .45 then return q.k == 1 and "l3pwrz" or "l3pwrzc", 0 end
		return q.s > .05 and (q.k == 1 and "l3dabj" or "l3trawc") or (q.los() < .12 and "l3smuga" or q.k == 1 and "l3trawc" or "l3dabj"), 0
	end,
	spod = function(_, _, q) return q.los() < .35 and "l3pwrzc" or q.k == 1 and "l3dab" or "l3iglyc" end,
	sciany = { { "kamien", 8, 6 }, { "jagody", 6, 6 }, { "huby", 8, 7 }, { "pajeczyna", 9, 9 }, { "kokon", 12, 7 }, { "szpula", 11, 9 }, { "manekin", 9, 10 }, { "nozyce", 4, 14 }, { "lampa", 10, 14 } },
	luz = { { "paproc", 50, 1.9 }, { "guziki", 40, 3 }, { "grzybek", 26, 2 }, { "patyk", 20, 2 } },
	jezioro = {},
	arena = { tyl = { "maszyna" }, mur = { { "manekin", 5 }, { "szpula", 5 }, { "poduszka", 2 }, { "nozyce", 1 }, { "lampa", 3 } }, luz = { { "guziki", 8 } } },
	duza = { tyl = { "szafa" }, mur = { { "kokon", 4 }, { "pajeczyna", 2 }, { "lampa", 2 } }, luz = { { "guziki", 6 } } },
	tematy = {
		{ tyl = { "szafa" }, mur = { { "manekin", 3 } }, luz = { { "guziki", 7 } } },
		{ mur = { { "sznurp", 2 }, { "szpula", 2 } }, luz = { { "patyk", 6 } } },
		{ tyl = { "maszyna" }, mur = { { "szpula", 3 } }, luz = { { "guziki", 6 } } },
		{ mur = { { "kokon", 6 }, { "pajeczyna", 2 } }, luz = { { "kosc", 5 } } },
		{ mur = { { "poduszka", 2 }, { "nozyce", 1 }, { "szpula", 1 } } },
		{ tyl = { "olbrzym" }, mur = { { "huby", 4 }, { "pajeczyna", 1 } } },
	},
}

-- ---------- zadanie od kota ----------
-- naparstek: srebrna czapeczka z dołkami
local function naparstek(f)
	local o = R.model(35, 1.6)
	local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	kr(o, 0, 0, z, 6.4, 1, PAL.zloto) kr(o, 0, 0, z + 1, 5.6, 3, PAL.stalj) kr(o, 0, 0, z + 4, 4.8, 1.6, PAL.stalj) kr(o, 0, 0, z + 5.6, 3.2, .7, PAP)
	for i = 0, 5 do local a = i * 1.05 for j = 0, 1 do o:m(cos(a + j * .5) * 2.7, sin(a + j * .5) * 2.7, z + 1.8 + j * 1.6, .7, .7, .7, PAL.stal) end end
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 6, sin(a) * 6, z + 2 + (i + f) % 2 * 3, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "l3pkrawiec", n = "TAILOR PINS",
	nowe = "She took my shop,\nmy cloth, my thimble!\nNow my paws are bare.", ma = "One silver thimble.\nPlease hurry.\nNeedles are pointy.", gotowe = "My thimble! Bless you.\nLet me measure you.\nHmm. Round.", koniec = "I am making her\na farewell card.\nIt has one word: BYE.",
	ile = function() return require(script.Parent.Kampania).st.l3p2nap and 1 or 0 end, trzeba = 1, zl = 2600, exp = 1600,
	rzecz = { k = "l3p2nap", tab = "SILVER THIMBLE", n = "THIMBLE FOUND", m = naparstek }, nag = "zbrojas", jak = 4,
}
L.RADAK = "A tiny silver hat shines on one of the side glades."
L.KOT = { "l3pkrawiec", function(fut)
	return { fut = fut("bialy"), stroj = { t = PAL.guzik, n = PAL.latarnia, b = PAP, szal = PAL.blysk },
		-- centymetr na szyi, kamizelka z kieszonką pełną szpilek
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 1.8, -3.5, .6 - q, .9, .4, 5.4, PAL.blysk) for i = 0, 1 do b:m(q * 1.8, -3.8, 1.6 + i * 1.8, .9, .2, .4, INK) end end b:m(2.4, -3.2, 2.4, 1.8, .5, 1.6, PAL.pasek) for i = 0, 1 do b:m(2 + i * .8, -3.3, 4, .4, .4, 1, PAL.stalj) b:m(2 + i * .8, -3.3, 4.9, .7, .6, .6, i == 0 and PAL.czer or PAL.nieb) end end,
		-- okularki na nosie i ołówek za uchem
		glowa = function(h) for q = -1, 1, 2 do h:m(q * 2.4, -6.7, 2.8, 2.8, .4, .5, PAL.zloto) h:m(q * 2.4, -6.7, 5, 2.8, .4, .5, PAL.zloto) h:m(q * 3.7, -6.7, 2.8, .5, .4, 2.6, PAL.zloto) h:m(q * 1.1, -6.7, 2.8, .5, .4, 2.6, PAL.zloto) end h:m(0, -6.7, 4, 1.8, .4, .5, PAL.zloto) local o = h:at(.62, -.1, .74, 0, 1, 80) o:m(0, 0, -3, 1, 1, 6, PAL.blysk) o:m(0, 0, 3, .8, .8, .9, PAL.krem) o:m(0, 0, -3.8, 1, 1, .9, PAL.czerj) h:m(0, .8, 10, 9, 8, 1, PAL.pasek) kr(h, 0, .8, 10.8, 6.4, 1.2, PAL.guzik) end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { l3pnozyk = { cz = { "bron", .3, 2 }, at = { "g_trzask", .5, 1.8 }, st = { l3putk = { "wbita", .5, 1.8 } } } },
	B = { l3pwdowa = { ryczy = { "g_pajak", 1.4, .7 }, scena = { "g_nozki", .7, .8 }, l3pscieg = { "g_syk", .7, 1.3 }, l3psiec = { "g_smiechK", 1.1, .8 }, l3pkok = { "g_slina", .9, 1.1 }, l3pwykr = { "g_smiechK", .8, 1.1 }, l3pdywan = { "g_pajak", .9, 1.2 }, oglusz = { "g_piskK", 1, .7 } } },
}
return L
