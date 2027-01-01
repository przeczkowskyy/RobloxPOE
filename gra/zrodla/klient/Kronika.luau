--!native
--!optimize 2
-- Kronika: dwie zakładki okna QUESTS. FRIENDS = wszystkie koty z map, strefa po strefie: kto już mieszka w bazie i jaką ma robotę. STORY = komiksy do czytania od nowa i kartki z pamiętnika Grimalkina.
-- Okno, zakładki i tablica z zadaniami są w Questy.luau, a stan kotów w Zlecenia.luau.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local J = O.J
local Sf = require(script.Parent.Strefy)
local floor, max, min, ceil = math.floor, math.max, math.min, math.ceil
local c = O.c
local INK, PAP = R.INK, R.PAP
local cSZ, cZOL, cZIE, cCIE, cKREM = c(PAL.szary), c(PAL.zloto), c(PAL.zielc), c(PAL.mapa), c(PAL.krem)
local Kr = { strefa = nil, kot = nil, kartka = nil } -- co wybrane
local H, X, Zl = nil, nil, nil
Kr.komiksy, Kr.komiks = nil, nil -- komiksy() = lista { id, tyt, jest }, komiks(id) = otwiera (podaje Samouczek.luau)
function Kr.start(h, zl) H = h X = h.X Zl = zl end
local function kraj(n) return n:match("^%a+") end
-- koty strefy w siatce: kolumna = kraina, rząd = poziom
local function siatka(z)
	local l = {}
	local kr = Sf.L[z].kraje
	for i, k in kr do
		for j = 1, 3 do
			local n = z == 1 and k:gsub("1$", "") .. j or Sf.poziomy(k)[j]
			if n and Zl.ZL[n] and table.find(Zl.KOLEJ, n) then table.insert(l, { n = n, i = i, j = j }) end
		end
	end
	return l, #kr
end
local function wybrana() return Kr.strefa or Sf.strefa(O.gdzie) end
local function wybrany()
	local z = wybrana()
	if Kr.kot and Sf.strefa(Kr.kot) == z then return Kr.kot end
	local l = siatka(z)
	for _, e in l do local s = Zl.stan(e.n) if s == "ma" or s == "gotowe" then return e.n end end
	for _, e in l do if Zl.stan(e.n) == "nowe" then return e.n end end
	return l[1] and l[1].n
end
local function ostatnia() if Kr.kartka then return Kr.kartka end local w = nil for i, q in Zl.KART do if Zl.kartka(q.n) then w = i end end return w end
function Kr.klucz(tab) return tab == "kot" and `{wybrana()} {wybrany()} {O.gdzie}` or `{ostatnia()}` end
function Kr.ileKartek() local n = 0 for _, q in Zl.KART do if Zl.kartka(q.n) then n += 1 end end return n, #Zl.KART end

-- ---------- układ ----------
-- y0 = pod zakładkami
function Kr.rozloz(p, tab, y0)
	local w = p.w - 24
	if tab == "kot" then
		local ile = #Sf.L
		local cw = (w - (ile - 1) * 4) // ile
		for i = 1, ile do table.insert(p.st, { typ = "kstr", id = i, x = 12 + (i - 1) * (cw + 4), y = y0, w = cw, h = 22 }) end
		local l, kol = siatka(wybrana())
		local kw, kh = (w - (kol - 1) * 4) // kol, (p.h - y0 - 26 - 64) // 3 - 4
		for _, e in l do table.insert(p.st, { typ = "kkot", id = e.n, x = 12 + (e.i - 1) * (kw + 4), y = y0 + 27 + (e.j - 1) * (kh + 4), w = kw, h = kh }) end
		p.kd = { x = 12, y = p.h - 66, w = w, h = 58 }
		local n = wybrany()
		if n and Zl.stan(n) == "ma" then table.insert(p.st, 1, { typ = "kdrop", id = n, x = 12 + w - 84, y = p.h - 66 + 15, w = 76, h = 28 }) end
	else
		local l = Kr.komiksy and Kr.komiksy() or {}
		local cw = (w - (max(7, #l) - 1) * 4) // max(7, #l)
		for i, k in l do table.insert(p.st, { typ = "kkom", id = k.id, jest = k.jest, t = k.tyt, nr = i, x = 12 + (i - 1) * (cw + 4), y = y0 + 17, w = cw, h = 62 }) end
		local qw = (w - 13 * 4) // 14
		for i, q in Zl.KART do table.insert(p.st, { typ = "kkar", id = i, x = 12 + (i - 1) % 14 * (qw + 4), y = y0 + 102 + (i - 1) // 14 * 27, w = qw, h = 23 }) end
		p.kd = { x = 12, y = y0 + 102 + 56, w = w, h = p.h - (y0 + 102 + 56) - 10 }
	end
end

-- ---------- rysunek ----------
local function wpasuj(s, x, y, m) local k = m / max(s.w, s.h) if k >= 1 then O.ikonaSr(s, x, y) else O.ikonaSk(s, x, y, k) end end
local function plytka(s, k, wyb) O.owal(s.x, s.y, s.w, s.h, 5, wyb and cZOL or INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, k) end
local function ptaszek(x, y) for i = 0, 3 do O.pkt(x + i, y + 4 + i, 3, 3, cZIE) end for i = 0, 6 do O.pkt(x + 4 + i, y + 6 - i, 3, 3, cZIE) end end
-- drobny napis w tylu wierszach, ile trzeba, wyśrodkowany; zwraca ile wierszy
local function wiersze(t, w)
	t = J.t(t)
	local l, a = {}, ""
	local slowa = {}
	for s in t:gmatch("%S+") do -- słowo szersze niż kafelek dzieli się łącznikiem na pół
		if O.szer(J.got(s)) > w and #s > 5 then local p = #s // 2 table.insert(slowa, s:sub(1, p) .. "-") table.insert(slowa, s:sub(p + 1)) else table.insert(slowa, s) end
	end
	for _, s in slowa do local b = a == "" and s or a .. " " .. s if O.szer(J.got(b)) > w and a ~= "" then table.insert(l, a) a = s else a = b end end
	table.insert(l, a)
	for _, q in l do J.got(q) end
	return l
end
-- imię, które mieści się w kafelku: całe, a jak za długie, to bez tytułu (SHERIFF WHISKERS -> WHISKERS, JEEVES THE CATERER -> JEEVES)
local function krotkie(t, w)
	t = J.t(t)
	if O.szer(t) <= w then return J.got(t) end
	local s = t:split(" ")
	return J.got(s[2] == "THE" and s[1] or s[#s])
end
local function srodek(t, x, y, w, k, maks) local l = wiersze(t, w) for i = 1, min(#l, maks or 9) do O.tekst(l[i], x, y + (i - 1) * (#l > 2 and 12 or 13), k, 1) end return #l end
function Kr.rys(p, tab, y0)
	local wyb = wybrany()
	if tab == "kot" then
		for _, s in p.st do
			if s.typ == "kstr" then
				local a, b = Zl.ilu(s.id)
				local ten = s.id == wybrana()
				local f = R.farba(ten and PAL.guzik or PAL.mapaj)
				O.owal(s.x, s.y, s.w, s.h, 5, ten and PAP or INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, f[2])
				local t = `{s.id}: {a}/{b}`
				O.napisSr(t, s.x + s.w // 2, s.y + s.h // 2 - 1, a == b and cZOL or PAP, 2)
			elseif s.typ == "kkot" then
				local st = Zl.stan(s.id)
				plytka(s, st and (st == "gotowe" and c(PAL.tlorz) or PAP) or cCIE, s.id == wyb)
				local m = min(s.h - 20, st and 42 or 20)
				H.okienko(s.x + 5, s.y + 5, m, m, c(st and PAL.trawa or PAL.mapac), false)
				local sx, sy = s.x + 5 + m // 2, s.y + 5 + m // 2
				if st then wpasuj(Zl.glowa(s.id, .9), sx, sy, m - 4) else O.napisSr("?", sx, sy, c(PAL.szaryj), 1) end
				-- obok głowy: co słychać z jego robotą
				local X_ = s.x + 5 + m + (s.w - 10 - m) // 2
				if st == "nowe" then O.napisSr("!", X_, sy, cZOL, 4)
				elseif st == "ma" then O.napisSr(`{Zl.ile(s.id)}/{Zl.ZL[s.id].ile}`, X_, sy, cZOL, 2)
				elseif st == "gotowe" then O.napisSr("?", X_, sy, cZOL, 4)
				elseif st == "koniec" then ptaszek(X_ - 6, sy - 6)
				elseif st == "zam" then O.ikonaSk(O.znakS("mp_klod"), X_, sy, 1) end
				if st then O.tekst(krotkie(Zl.imie(s.id), s.w - 8), s.x + s.w // 2, s.y + s.h - 14, INK, 1)
				else
					local w = wiersze(Zl.nazwaMapy(s.id), s.w - 8)
					for i, q in w do O.tekst(q, s.x + s.w // 2, s.y + s.h - 14 - (#w - i) * 12, c(PAL.szaryj), 1) end
				end
			end
		end
		-- pasek z opisem wybranego kota
		local d = p.kd
		O.owal(d.x, d.y, d.w, d.h, 5, INK) O.owal(d.x + 2, d.y + 2, d.w - 4, d.h - 4, 3, cCIE)
		if not wyb then return end
		local st, z = Zl.stan(wyb), Zl.ZL[wyb]
		local x, y = d.x + 12, d.y + 10
		local dom = Sf.DOM[Sf.strefa(wyb)]
		if not st then
			O.napisSr("SOMEBODY NEEDS HELP", x, y + 5, c(PAL.szaryj), 2, true)
			O.tekst(`Look for a lantern in {Zl.nazwaMapy(wyb)}.`, x, y + 20, cKREM)
			return
		end
		O.napisSr(Zl.imie(wyb), x, y + 5, cZOL, 2, true)
		if st == "ma" or st == "gotowe" then O.tekst(z.tyt, d.x + d.w // 2 - 26, y, PAP) end
		if st == "nowe" then O.tekst(`Has a job for you. Go and talk in {dom}.`, x, y + 20, cKREM)
		elseif st == "zam" then O.tekst("Will have a job for you later.", x, y + 20, cKREM)
		elseif st == "koniec" then O.tekst("Job done. What a team!", x, y + 20, cKREM)
		elseif st == "gotowe" then O.tekst(`Done! Your reward is waiting in {dom}.`, x, y + 20, cKREM)
		else
			O.tekst(`{Zl.coRobic(wyb)}  {Zl.ile(wyb)}/{z.ile}`, x, y + 18, PAP)
			O.tekst(`Where: {Zl.mapa(wyb)}`, x, y + 32, cKREM)
		end
		if st == "nowe" or st == "ma" then
			local zlo, xp = Zl.nagroda(wyb)
			local xx = d.x + d.w - (st == "ma" and 250 or 160)
			O.znak("zl", xx, y + 31) O.tekst(tostring(zlo), xx + 17, y + 33, PAP) O.tekst(`{xp} EXP`, xx + 30 + O.szer(tostring(zlo)), y + 33, c(PAL.zielj))
		end
	else
		local a, b = Kr.ileKartek()
		O.napisSr("COMICS", 14, y0 + 7, PAP, 2, true)
		O.napisSr(`GRIMALKIN'S DIARY  {a}/{b}`, 14, y0 + 91, PAP, 2, true)
		local wk = ostatnia()
		for _, s in p.st do
			if s.typ == "kkom" then
				local f = R.farba(s.jest and ({ PAL.niebc, PAL.zielc, PAL.zlotoc, PAL.fioletc, PAL.ziel, PAL.czerc, PAL.nieb })[(s.nr - 1) % 7 + 1] or PAL.mapa)
				O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(q, r) return r < 2 and f[1] or r > s.h - 18 and (q + r) % 3 == 0 and f[4] or f[2] end)
				O.napisSr(s.jest and `NO. {s.nr}` or "?", s.x + s.w // 2, s.y + (s.jest and 13 or 30), s.jest and cZOL or c(PAL.szaryj), s.jest and 2 or 4)
				if s.jest then srodek(s.t, s.x + s.w // 2, s.y + 22, s.w - 8, PAP, 3) end
			elseif s.typ == "kkar" then
				local ma = Zl.kartka(Zl.KART[s.id].n)
				plytka(s, ma and cKREM or cCIE, s.id == wk)
				O.napisSr(ma and tostring(s.id) or "?", s.x + s.w // 2, s.y + s.h // 2 - 1, ma and INK or c(PAL.szaryj), 2)
			end
		end
		local d = p.kd
		O.owal(d.x, d.y, d.w, d.h, 5, INK) O.owal(d.x + 2, d.y + 2, d.w - 4, d.h - 4, 3, wk and cKREM or cCIE)
		if wk then
			local m = min(64, d.h - 12)
			H.okienko(d.x + 8, d.y + 6, m, m, c(PAL.fioletc), false)
			wpasuj(Zl.grim(1), d.x + 8 + m // 2, d.y + 6 + m // 2, m - 6)
			for i, t in wiersze(J.t(Zl.KART[wk].t):gsub("\n", " "), d.w - m - 44) do O.tekst(t, d.x + m + 24, d.y + 9 + (i - 1) * 17, INK) end
		else
			for i, t in wiersze("Torn pages lie on the maps, far from the path. Find them and read what he was up to.", d.w - 28) do O.tekst(t, d.x + 14, d.y + 12 + (i - 1) * 17, cKREM) end
		end
	end
	for _, s in p.st do
		if s.typ == "kdrop" then
			local f = R.farba(PAL.szary)
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(_, r) return r < 2 and f[1] or r > s.h - 9 and f[4] or f[2] end)
			O.napisSr("DROP", s.x + s.w // 2, s.y + s.h // 2 - 1, PAP, 2)
		end
	end
end
function Kr.wcisk(s)
	if s.typ == "kstr" then Kr.strefa, Kr.kot = s.id, nil X.dzwiek("kartka", .8) H.ulozone()
	elseif s.typ == "kkot" then Kr.kot = s.id X.dzwiek("klik") H.ulozone()
	elseif s.typ == "kdrop" then Zl.porzuc(s.id) H.ulozone()
	elseif s.typ == "kkom" then if s.jest then Kr.komiks(s.id) else H.nie("NOT YET", H.PAN.quest) end
	elseif s.typ == "kkar" then if Zl.kartka(Zl.KART[s.id].n) then Kr.kartka = s.id X.dzwiek("kartka") else H.nie("NOT FOUND YET", H.PAN.quest) end
	else return false end
	return true
end
return Kr
