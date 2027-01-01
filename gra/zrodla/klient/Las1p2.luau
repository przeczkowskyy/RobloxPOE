--!native
--!optimize 2
-- Słoneczne łąki, poziom 2: królewskie ogrody pszczół. Ścieżki w plastry, rabaty lawendy, ule jak pałace i kwiaty wielkie jak drzewa; w szyku latają halabardnicy (ROYAL DRONE). Boss: Las1p2b.luau.
-- Czego tu nie ma, bierze się z Las1.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo, W = require(script.Parent.Las1p2b), require(script.Parent.Lasp)
local L = { POC = Bo.POC, T = Bo.T, RU = Bo.RU, STANY = Bo.STANY, rysuj = Bo.rysuj }
local sin, cos, abs, floor = math.sin, math.cos, math.abs, math.floor

L.KTO = {
	t = "l1ptruten l1ptruten l1ptruten", y = "l1ptruten l1ptruten l1pszczola l1pszczola", r = "l1pszczola l1pszczola l1pszczola l1pszczola", p = "l1zajac l1zajac",
	b = "l1baran l1ptruten l1ptruten", o = "l1suslik l1suslik", s = "l1swierszcz l1pszczola l1pszczola", e = "l1skunks l1ptruten", f = "l1swierszcz l1ptruten l1zajac", g = "l1baran l1skunks", N = "l1ul",
}
L.N = "HONEY GARDENS"
L.BOSS, L.WEJ, L.SCENKI = "l1pkrol", "please do not step on the royal dress", { l1pkrol = Bo.SCENKA }
L.SMIERC = { l1pkrol = Bo.PADA }
L.RADA = "The swarm flies exactly where she danced. Lead it, and her kisses, into the honey."

-- ---------- haki poziomu ----------
local G_, PO = nil, {} for _, n in Bo.POCISKI do PO[n] = true end
function L.start(N) G_ = N.G Bo.start(N) end
function L.krok(dt)
	Bo.krok(G_.wrogowie, G_)
	for _, p in require(script.Parent.Bestie).poc do if PO[p.typ] and not p.fr then Bo.pocisk(p) end end
end
L.podloga, L.duszki, L.czysc = Bo.podloga, Bo.duszki, Bo.czysc
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 10 do table.insert(l, function() duszek(`l1ptruten{r}{f}`, Bo.truten, r * 22.5, f) end) end end
	for r = 0, 15 do for _, q in { { "stoi", 4 }, { "idzie", 4 }, { "kluje", 2 }, { "tanczy", 8 }, { "miod", 4 }, { "calus", 2 }, { "walc", 8 } } do for f = 0, q[2] - 1 do local sk = f % 4 table.insert(l, function() duszek(`l1pkrol{q[1]}{r}{f}1{sk}`, Bo.krolowa, r * 22.5, q[1], f, 1, sk) end) end end end
end

-- ---------- mapa ----------
L.ODC = { PAL.roz, .07 }
L.LOSUJ = { gr = { t = 5, y = 4, r = 4, p = 2, b = 3, s = 3, f = 3, o = 2, e = 2, g = 1 }, ile = 35, N = 3, staw = 1 }
L.KRAJ = {
	areny = "kuku",
	-- arena i ścieżki z plastrów miodu; dalej strzyżony trawnik w pasy i rabaty lawendy
	zie = function(x, y, q)
		if q.r then
			if q.r > 20.5 then return q.k == 1 and "l1zboze" or "l1laka", 0 end
			local X, Y, m = Bo.plaster(q.dx, q.dy)
			if m > 2.35 then return "l1zbozec", 1 end
			local k = floor(X / 3 + .5) + floor(Y / 5.196 + .5) * 5
			return q.r < 3 and "zloto" or k % 4 == 0 and "l1siano" or k % 7 == 0 and "krem" or "l1zboze", 1
		end
		if q.sz < 1.7 or q.rd and q.rd < 4 then local _, _, m = Bo.plaster(x, y) return m > 2.35 and "l1siano" or q.s > .45 and "krem" or "piasek", 1 end
		if q.pole then return floor(x + 200) % 4 < 2 and "fioletj" or "l1laka", 0 end
		return floor((x + y) / 3) % 2 == 0 and "l1laka" or "trawa", 0
	end,
	spod = function(_, _, q) return q.pole and "l1lakac" or "l1lakac" end,
	sciany = { { "krzak", 14, 5 }, { "tulipan", 14, 7 }, { "plaster", 8, 10 }, { "sloj", 8, 10 }, { "ulek", 4, 12 }, { "lampa", 12, 14 }, { "kamien", 6, 8 } },
	luz = { { "lawenda", 80, 1.5 }, { "kepa", 40, 1.6 }, { "mak", 30, 1.4 } },
	jezioro = { "studnia" },
	arena = { tyl = { "ulW", "altana" }, mur = { { "tulipan", 6 }, { "plaster", 4 }, { "sloj", 5 }, { "lampa", 3 } }, luz = { { "lawenda", 18 } } },
	duza = { tyl = { "ulW" }, mur = { { "tulipan", 3 }, { "sloj", 2 }, { "plaster", 2 } }, luz = { { "lawenda", 14 } } },
	tematy = {
		{ tyl = { "altana" }, mur = { { "tulipan", 3 }, { "krzak", 2 } }, luz = { { "lawenda", 12 } } },
		{ tyl = { "ulW" }, mur = { { "sloj", 2 }, { "plaster", 1 } }, luz = { { "lawenda", 8 } } },
		{ mur = { { "plaster", 3 }, { "sloj", 2 } } },
		{ mur = { { "tulipan", 5 } }, luz = { { "mak", 14 } } },
		{ mur = { { "lampa", 2 }, { "krzak", 2 } }, luz = { { "lawenda", 6 } }, pole = "kuku" },
		{ mur = { { "ulek", 3 }, { "sloj", 1 } }, luz = { { "lawenda", 12 } } },
	},
}

-- ---------- zadanie od kota ----------
-- podkurzacz pszczelarza: puszka z dzióbkiem i mieszkiem, dymi
local function podkurzacz(f)
	local o = R.model(35, 1.5)
	local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	W.kr(o, 0, 0, z, 5.4, 6.4, PAL.stal) W.kr(o, 0, 0, z + 1.4, 5.7, .8, PAL.stalj) W.kr(o, 0, 0, z + 6.4, 4.4, 1.2, PAL.stalj) W.kr(o, .4, -.6, z + 7.6, 2.8, 1.2, PAL.stal) o:at(.05, -.1, z * .1 + .88, 0, 1, 40):m(0, 0, 0, 1.8, 1.8, 2.4, PAL.stalj)
	o:m(0, 3.6, z + 1, 4.4, 1, 5, PAL.pien) o:m(0, 4.6, z + 1.2, 3.8, 1, 4.6, PAL.czer) o:m(0, 5.6, z + 1, 4.4, .8, 5, PAL.pien)
	for i = 0, 2 do o:m(i * .8 - .4, -2.4 - i * 1.2, z + 11 + i * 2.4 + (f + i) % 4 * .5, 1.8 + i * .6, 1.8 + i * .6, 1.6, PAL.papier) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "l1ppszcz", n = "BEEKEEPER POLLEN",
	nowe = "I only borrowed one jar!\nNow the bees want a duel.\nFind my smoker, quick!", ma = "I dropped the smoker\nrunning on a side glade.\nIt smells like toast.", gotowe = "Puff, puff! Better.\nThis was not from the jar.\nThe jar is all gone.", koniec = "Shh. Do not say honey.\nThey can hear it.",
	ile = function() return require(script.Parent.Kampania).st.l1p2dym and 1 or 0 end, trzeba = 1, zl = 2000, exp = 1250,
	rzecz = { k = "l1p2dym", tab = "BEE SMOKER", n = "SMOKER FOUND", m = podkurzacz }, nag = "reces", jak = 4,
}
L.RADAK = "Smoke rises from one of the side glades."
L.KOT = { "l1ppszcz", function(fut)
	return { fut = fut("czarny"), stroj = { t = PAL.papier, n = PAL.papier, b = PAL.krem, szal = PAL.zloto },
		tulow = function(b) b:m(0, -3.2, -.4, .7, .6, 7, PAL.zloto) b:m(2.2, -3.2, 2.8, 2.2, .5, 1.6, PAL.krem) b:m(0, -.2, -.9, 8.6, 6.4, 1, PAL.pien) end,
		-- słomkowy kapelusz z zarzuconą do tyłu siatką i pszczoła na rondzie
		glowa = function(h) h:m(0, .6, 10.2, 17, 13, 1.1, PAL.l1siano) h:m(0, .6, 10.2, 13.4, 16, 1.1, PAL.l1siano) h:m(0, 1, 11.3, 9.4, 8.6, 3.6, PAL.l1zboze) h:m(0, 1, 11.3, 9.9, 9.1, 1.2, PAL.zloto)
			for q = -1, 1, 2 do h:m(q * 7, 3.4, 1.6, .8, 7, 8.6, PAL.oslonaj) end h:m(0, 7, 1.2, 13.6, .8, 9, PAL.oslonaj)
			h:m(5, -4.6, 11.3, 2.2, 3, 2, PAL.zloto) h:m(5, -4.2, 11.2, 2.4, .8, 2.2, PAL.latarnia) h:m(5, -4.4, 13.3, 3.6, 1.2, .4, PAL.zimnoj) end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { l1ptruten = { cz = { "g_pszczola", .35, 1.5 }, at = { "g_pszczola", .7, 1.3 }, st = { l1pwbity = { "g_piskK", .6, 1.4 } } } },
	B = { l1pkrol = { ryczy = { "g_pszczola", 1.5, .6 }, scena = { "g_ul", .7, 1.2 }, l1pzad = { "g_pszczola", 1, 1.3 }, l1ptaniec = { "g_smiechK", .9, 1.3 }, l1pplas = { "g_babelki", 1, .8 }, l1pcal = { "g_smiechK", .8, 1.5 }, l1pgwar = { "g_gong", .8, 1.5 }, l1pwalc = { "g_skrzypce", 1, .9 }, oglusz = { "g_wdech", 1, 1.4 } } },
}
return L
