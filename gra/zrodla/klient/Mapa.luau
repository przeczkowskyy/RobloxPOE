--!native
--!optimize 2
-- Mapa: okno ze strefami (aktami) i ich krainami. Strefy i kolejność krain są w Strefy.luau, tła w TloMapy.luau.
-- Nowa kraina to wpis w KRAJ i plansza w dane (jej obrazek robi narzedzia/pakuj.py); nowa strefa to wpis w Strefy.luau i tło: wyspy układają się same wzdłuż szlaku.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local J = O.J -- tłumaczenie napisów
local Sf, Tm = require(script.Parent.Strefy), require(script.Parent.TloMapy)
require(script.Parent.ZnakiMapy)
local floor, max, min, abs, sin, cos, pi, sqrt = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi, math.sqrt
local Ma = { dokad = {}, akt = 1 } -- dokad[wyspa] = funkcja: na którą planszę naprawdę prowadzi podróż; akt = która strefa jest otwarta
local c = O.c
local INK, PAP = R.INK, R.PAP
local cZOL, cMAP, cMAPC, cZJ = c(PAL.zloto), c(PAL.mapa), c(PAL.mapac), c(PAL.blyskj)
local H, X, PAN = nil, nil, nil -- cegiełki z Panele.luau
function Ma.start(h) H = h X = h.X PAN = h.PAN end

-- n = nazwa (krainom leśnym wpisuje ją Samouczek.luau z ich własnych plików), znak = obrazek zamiast wycinka planszy, mini = na której planszy stoi boss tej krainy
Ma.KRAJ = {
	zaulek = { n = "ALLEY" }, trening = { n = "TRAINING" },
	kanal1 = { n = "THE SEWERS", znak = "kanaly", mini = "kanal3" },
	zlom1 = { n = "THE JUNKYARD", znak = "zlom", mini = "zlom3" },
	muzeum1 = { n = "THE MUSEUM", znak = "muzeum", mini = "muzeum3" },
	oboz = { n = "CAMP" }, karawan = { n = "CARAVAN" },
}
Ma.TLO = { "miasto", "las", "pustynia" } -- tło każdej strefy (TloMapy.luau); dalsze strefy rysują je same (pole MAPA w plikach Sre, Azt, Pie)
for i = 3, #Sf.L do local b = Sf.L[i].baza Ma.KRAJ[b] = Ma.KRAJ[b] or { n = Sf.DOM[i]:gsub("^THE ", "") .. "" } end
-- wyspy każdej strefy po kolei: baza, trening, krainy; z = skąd prowadzi szlak, gl = główny boss strefy
local KOL = {}
for i, s in Sf.L do
	local l = { s.baza }
	if s.trening then table.insert(l, s.trening) end
	local z = s.baza
	for j, n in s.kraje do
		Ma.KRAJ[n] = Ma.KRAJ[n] or {}
		local k = Ma.KRAJ[n]
		k.z, k.gl, k.nr, k.mini = z, j == #s.kraje, j, k.mini or n
		table.insert(l, n) z = n
	end
	if s.trening then Ma.KRAJ[s.trening].z = s.baza end
	for _, n in l do Ma.KRAJ[n].akt = i end
	KOL[i] = l
end
Ma.zamek = {} -- zamek[wyspa] = funkcja: dlaczego jeszcze nie wolno tam jechać (nil = wolno)
local function zamek(n) return Ma.zamek[n] and Ma.zamek[n]() or nil end
-- czy boss krainy jest pokonany (Samouczek.luau podaje Ma.stan = Ka.st)
local function zrobiona(n) local k, s = Ma.KRAJ[n], Ma.stan and Ma.stan() return k.mini ~= nil and s ~= nil and s.mini[k.mini] == true end
-- ---------- poziomy krainy ----------
-- kliknięta kraina pokazuje okienko z trzema poziomami (Ma.wyb = która); WYB = który poziom gracz wybrał ostatnio, bez wyboru najgłębszy otwarty
local WYB = {}
local function zamekP(n) return Ma.zamekP and Ma.zamekP(n) or nil end
local function pokonany(n) local s = Ma.stan and Ma.stan() return s ~= nil and s.mini[n] == true end
local MIASTO = { kanal1 = { "kanal1", "kanal2", "kanal3" }, zlom1 = { "zlom1", "zlom2", "zlom3" }, muzeum1 = { "muzeum1", "muzeum2", "muzeum3" } }
local function poziomy(k) local l = MIASTO[k] or Sf.poziomy(k) return #l > 1 and l or nil end
local function poziom(k)
	local l = poziomy(k)
	if not l then return nil end
	if WYB[k] and not zamekP(l[WYB[k]]) then return WYB[k], l end
	for i = 3, 1, -1 do if not zamekP(l[i]) then return i, l end end
	return 1, l
end
local function cel(k) local i, l = poziom(k) return i and l[i] or Ma.dokad[k] and Ma.dokad[k]() or k end
Ma.doKrainy = cel
-- na której wyspie jest kotek (głębsze poziomy to ta sama wyspa)
function Ma.kraj(m) m = Sf.kraj(Sf.rodzic(m)) return m:sub(1, 5) == "kanal" and "kanal1" or m:sub(1, 6) == "muzeum" and "muzeum1" or m:sub(1, 4) == "zlom" and "zlom1" or m end
local function tu() return Ma.kraj(O.gdzie) end
local function moja() return Sf.strefa(O.gdzie) end -- strefa, w której jest kotek
-- z innej strefy najpierw jedzie się do bazy, a dopiero stamtąd idzie do krainy
local function obca(n) return Ma.KRAJ[n].akt ~= moja() and n ~= Sf.L[Ma.KRAJ[n].akt].baza end
-- cała strefa zamknięta: powód jest ten sam, co przy jej bazie
local function zamekStrefy(i) return i ~= moja() and zamek(Sf.L[i].baza) or nil end
Ma.zlec = nil -- zlec(mapa) = nazwy robót, które gracz ma tam do zrobienia (Zlecenia.luau)
local function roboty(l) local w = {} if Ma.zlec then for _, m in l do for _, t in Ma.zlec(m) do table.insert(w, t) end end end return w end
-- złota plakietka z wykrzyknikiem: tu czeka robota
local function plakietka(x, y, ile) O.owal(x - 13, y - 13, 27, 27, 7, PAP) O.owal(x - 12, y - 12, 25, 25, 7, INK) O.owal(x - 10, y - 10, 21, 21, 5, c(PAL.zlotoc)) O.napisSr(ile > 1 and tostring(ile) or "!", x + 1, y, PAP, 2) end
Ma.koty = {} -- inni gracze z serwera: { n = imię, m = plansza, kol } (podaje Razem.luau)
local JAZDA = .8 -- ile sekund znacznik idzie jednym odcinkiem szlaku

-- ---------- wyspy ----------
-- wyspa to pomniejszony obrazek planszy; kanały mają zamiast niego właz, żeby mapa nie zdradzała korytarzy
local SK = 1 -- skala wysp: na telefonie są mniejsze, żeby dwie zmieściły się jedna pod drugą
local function sk() return SK * .9 end
local function kanaly()
	local o = R.model(0, 2.3 * sk())
	for _, q in { { 34, 16 }, { 16, 34 }, { 27, 27 } } do o:m(0, 0, 0, q[1], q[2], 2.6, PAL.kanal) o:m(0, 0, 2.6, q[1] - 1, q[2] - 1, .6, PAL.kanalj) end
	for _, q in { { 24, 11 }, { 11, 24 }, { 18, 18 } } do o:m(0, 0, 3.2, q[1], q[2], 1.2, PAL.latarnia) o:m(0, 0, 4.4, q[1] - 3.4, q[2] - 3.4, .1, PAL.tusz) o:m(0, 0, 4.5, q[1] - 7, q[2] - 7, .1, PAL.szlam) end
	for q = -1, 1, 2 do o:m(q * 3, 6, 4.4, 1.2, 1.2, 11, PAL.stal) end for i = 0, 2 do o:m(0, 6, 7 + i * 3.4, 6, .9, 1, PAL.stalj) end
	o:m(9, -10, 3.2, 5, 3, .4, PAL.szlam) o:m(11, 4, 3.2, 3, 4, .4, PAL.szlamj) o:m(-11, -5, 3.2, 3, 5, .4, PAL.szlam)
	return R.duszek(o, { prog = 1.2, cien = false })
end
-- złomowisko: sterta sprasowanych aut z oponą na szczycie
local function zlom()
	local o = R.model(0, 2.15 * sk())
	for _, q in { { 40, 18 }, { 18, 40 }, { 32, 32 } } do o:m(0, 0, 0, q[1], q[2], 2.4, PAL.pylc) o:m(0, 0, 2.4, q[1] - 1, q[2] - 1, .6, PAL.pyl) end
	local function auto(x, y, z, k, w) local a = o:at(x * .1, y * .1, z * .1, w) a:m(0, 0, 0, 12, 7, 3, k) a:m(-.6, 0, 3, 6.4, 6.4, 2.4, k) a:m(-.6, -3.2, 3.3, 5, .4, 1.6, PAL.szyba) a:m(2.7, 0, 3.3, .4, 5, 1.6, PAL.szyba) for i = -1, 1, 2 do a:m(i * 3.8, -3.6, -.6, 2.6, .8, 2.4, PAL.latarnia) end a:m(6, -2, 1, .3, 1.4, 1, PAL.blyskj) end
	auto(-3, 6, 3, PAL.nieb, 0) auto(-3, 6, 8.4, PAL.czerc, 8) auto(-3, 6, 13.8, PAL.zlotoc, -6) auto(5, -6, 3, PAL.guzik, 14) auto(7, 5, 3, PAL.rdza, 84)
	for i = 0, 1 do o:m(-11, -5, 3 + i * 2.6, 6, 6, 2.4, PAL.latarnia) end o:m(-11, -5, 8.2, 2.6, 2.6, .2, PAL.tusz)
	o:m(-3, 6, 19.4, 5, 5, 2.2, PAL.latarnia) o:m(-3, 6, 21.6, 2.2, 2.2, .2, PAL.tusz)
	return R.duszek(o, { prog = 1.2, cien = false })
end
-- muzeum: schody, kolumny i czaszka dinozaura nad wejściem
local function muzeum()
	local o = R.model(0, 2.15 * sk())
	for _, q in { { 40, 18 }, { 18, 40 }, { 32, 32 } } do o:m(0, 0, 0, q[1], q[2], 2.4, PAL.fioletc) o:m(0, 0, 2.4, q[1] - 1, q[2] - 1, .6, PAL.fiolet) end
	for i = 0, 2 do o:m(0, 3 - i * .4, 3 + i * 1.3, 27 - i * 2.4, 19 - i * 2.4, 1.3, i % 2 == 0 and PAL.murc or PAL.mur) end
	o:m(0, 4, 6.9, 20, 12, 11, PAL.mrokj) o:m(0, -2.2, 6.9, 5, .6, 8, PAL.okno)
	for i = -2, 2 do if i ~= 0 then o:m(i * 4.6, -4, 6.9, 2.6, 2.6, 11, PAL.papier) o:m(i * 4.6, -4, 6.9, 3.4, 3.4, 1.2, PAL.mur) end end
	o:m(0, 1.6, 17.9, 24, 15, 2, PAL.mur) for i = 0, 3 do o:m(0, 1.6, 19.9 + i * 1.5, 21 - i * 5.4, 13, 1.5, i % 2 == 0 and PAL.murc or PAL.mur) end
	o:m(0, -5.6, 19.6, 6, 2, 4.6, PAL.papier) o:m(0, -6.8, 18.6, 4.4, 2, 2.4, PAL.krem) for q = -1, 1, 2 do o:m(q * 1.6, -6.8, 21.4, 1.3, .5, 1.4, PAL.oslona) end
	return R.duszek(o, { prog = 1.2, cien = false })
end
local ZNAK = { kanaly = kanaly, zlom = zlom, muzeum = muzeum }
-- obrazek k razy mniejszy albo większy
local function skaluj(s, k)
	if abs(k - 1) < .03 then return s end
	local w, h = floor(s.w * k + .5), floor(s.h * k + .5)
	local b = buffer.create(w * h * 4)
	for y = 0, h - 1 do
		local y0 = floor(y / k + .001) local y1 = max(y0, min(s.h - 1, math.ceil((y + 1) / k - .001) - 1))
		for x = 0, w - 1 do
			local x0 = floor(x / k + .001) local x1 = max(x0, min(s.w - 1, math.ceil((x + 1) / k - .001) - 1))
			if k > .95 then x1, y1 = x0, y0 end
			local r, g, n, ile, wsz = 0, 0, 0, 0, 0
			local l = {}
			for yy = y0, min(y1, s.h - 1) do for xx = x0, x1 do
				local p = buffer.readu32(s.col, (yy * s.w + xx) * 4)
				wsz += 1
				if p ~= 0 then ile += 1 l[ile] = p r += bit32.band(p, 255) g += bit32.extract(p, 8, 8) n += bit32.extract(p, 16, 8) end
			end end
			if ile * 2 > wsz then
				-- z zakrytych pikseli wygrywa ten najbliższy średniej, więc zostają barwy z planszy
				r /= ile g /= ile n /= ile
				local lep, lo = l[1], 1e9
				if ile > 1 then for i = 1, ile do local p = l[i] local o = (bit32.band(p, 255) - r) ^ 2 + (bit32.extract(p, 8, 8) - g) ^ 2 + (bit32.extract(p, 16, 8) - n) ^ 2 if o < lo then lep, lo = p, o end end end
				buffer.writeu32(b, (y * w + x) * 4, lep)
			end
		end
	end
	return { w = w, h = h, col = b }
end
local WYS, OBR, ostSk = {}, {}, nil
local function wyspa(n)
	if ostSk ~= SK then ostSk = SK table.clear(WYS) table.clear(OBR) end
	if not WYS[n] then
		local k = Ma.KRAJ[n]
		if k.znak then WYS[n] = ZNAK[k.znak]()
		else
			-- kraina głównego bossa jest większa od pozostałych
			local s = O.mapka(n)
			WYS[n] = skaluj(s, SK * (k.gl and max(1, 206 / s.w) or min(1, 176 / s.w)))
		end
	end
	return WYS[n]
end
local function obrazek(n)
	if not OBR[n] then
		local s = wyspa(n)
		OBR[n] = { s = s, ob = R.obwodka({ w = s.w, h = s.h, ox = 0, oy = 0, col = s.col, z = buffer.create(s.w * s.h) }, cZOL, 2) }
	end
	return OBR[n]
end
-- szlak między dwiema wyspami: łagodne S, którego końce chowają się pod wyspami
local function szlak(x0, y0, x1, y1)
	local l, d = {}, 0
	local ile = max(20, floor(sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2) / 3))
	local zx = (x1 - x0) * .55
	for i = 0, ile do
		local u = i / ile
		local r = 1 - u
		local a, b, e, f = r * r * r, 3 * r * r * u, 3 * r * u * u, u * u * u
		l[i + 1] = { a * x0 + b * (x0 + zx) + e * (x1 - zx) + f * x1, a * y0 + b * y0 + e * y1 + f * y1 }
	end
	return l
end

-- ---------- układ ----------
local AX, AY = 6, 28 -- gdzie w oknie zaczyna się obraz strefy
local HZ = 32 -- wysokość zakładek
-- rozmiar okna i skala wysp zależą tylko od ekranu; oddaje szerokość, wysokość, miejsce na wyspy (od, do) i o ile nazwa z przyciskiem wystają pod wyspę
local function rozmiar()
	local tel = O.FH < 515
	local w, h = min(1080, O.FW - 12), tel and O.FH - 10 or min(560, O.FH - 130)
	local y0, y1 = AY + 7 + HZ, h - 12
	local dod = tel and 40 or 48
	SK = math.clamp(floor(min((w - 2 * AX) / 930, ((y1 - y0) - 2 * dod) / 292 * .92) * 50) / 50, .5, 1)
	return w, h, y0, y1, dod
end
function Ma.rozloz(p)
	local tel = O.FH < 515
	local y0, y1, dod
	p.tel = tel
	p.w, p.h, y0, y1, dod = rozmiar()
	p.x, p.y = (O.FW - p.w) // 2, tel and 5 or O.FH - p.h - 5 - max(0, O.FH - 130 - p.h) // 2
	p.aw, p.ah = p.w - 2 * AX, p.h - AY - 6
	p.st = { { typ = "x", x = p.w - 27, y = 5, w = 21, h = 21 } }
	-- zakładki stref
	local ile, hz = #Sf.L, HZ
	local tw = min(262, (p.aw - 8 - (ile - 1) * 6) // ile)
	-- przy wielu strefach pełną nazwę ma tylko otwarta zakładka, na pozostałych jest numer i łapki
	local duza = max(tw, min(262, 60 + O.dlN(Sf.L[Ma.akt].n, 2)))
	local mala = duza > tw and min(tw, (p.aw - 8 - (ile - 1) * 6 - duza) // (ile - 1)) or tw
	local zx = AX + 8
	for i = 1, ile do local sz = i == Ma.akt and duza or mala table.insert(p.st, { typ = "akt", id = i, x = zx, y = AY + 7, w = sz, h = hz }) zx += sz + 6 end
	-- wyspy na przemian w dwóch rzędach
	local ly, bh = tel and 24 or 30, tel and 28 or 30 -- wysokość wstążki z nazwą i przycisku
	p.ly, p.bh = ly, bh
	p.kr, p.dr = {}, {}
	local l = KOL[Ma.akt]
	local s_ = Sf.L[Ma.akt]
	local N = #s_.kraje
	for _, n in l do
		local k, s = Ma.KRAJ[n], wyspa(n)
		local nr = k.nr or 0
		local gora = n == s_.trening or nr % 2 == 1
		local fx = .115 + nr * (.755 / N)
		local q = { id = n, w = s.w, h = s.h }
		q.x = math.clamp(floor(p.w * fx) - s.w // 2, AX + 8, p.w - AX - 8 - s.w) q.sx = q.x + s.w // 2
		-- w górnym rzędzie co druga wyspa stoi trochę niżej, żeby szlak nie był równą falą
		local luz = max(0, (y1 - y0) - 2 * (floor(146 * SK) + dod))
		q.y = gora and y0 + 6 + (k.gl and 0 or floor(luz * (nr % 4 == 3 and .28 or .1))) or y1 - dod - s.h - (nr % 4 == 2 and 0 or floor(luz * .16))
		q.sy = q.y + s.h // 2
		q.ly = q.y + s.h - 14 -- góra wstążki
		q.by = q.ly + ly + 1
		-- wstążka z nazwą nie wychodzi za brzeg okna
		local dl = max(O.dlN(k.n or "?", tel and 2 or 3) + (k.gl and (tel and 44 or 50) or 26), 116)
		q.lw, q.lx = dl, math.clamp(q.sx, AX + 5 + dl // 2, p.w - AX - 5 - (dl + 1) // 2)
		p.kr[n] = q
		if n ~= tu() or poziomy(n) then
			-- przycisk leży pod nazwą, a klikać można też w samą wyspę
			local bw = tel and 108 or 124
			q.bw, q.bx = bw, q.sx - bw // 2
			table.insert(p.st, { typ = "jedz", id = n, x = q.bx, y = q.by, w = bw, h = bh })
			table.insert(p.st, { typ = "kraj", id = n, x = q.x + 6, y = q.y + 6, w = s.w - 12, h = q.by - q.y - 7 })
		end
	end
	for _, n in l do
		local k, b = Ma.KRAJ[n], p.kr[n]
		if k.z then local a = p.kr[k.z] p.dr[n] = szlak(a.sx, a.sy + 14 * SK, b.sx, b.sy + 14 * SK)
		else p.dr[n] = szlak(-AX - 26, b.sy + 60 * SK, b.sx, b.sy + 14 * SK) end -- do bazy szlak wchodzi spoza obrazu, z poprzedniej strefy
	end
	-- wybrana kraina: na środku okienko z trzema poziomami. Zasłania wyspy, więc klikać można tylko w nie, w zakładki albo obok (zamyka)
	p.po = nil
	local po = Ma.wyb and p.kr[Ma.wyb] and poziomy(Ma.wyb)
	if po then
		local w = min(p.aw - 16, 792)
		local kw, kh = (w - 24 - 2 * 8) // 3, tel and 176 or 208
		local h = kh + 52
		local x, y = (p.w - w) // 2, max(y0 + 2, (y0 + y1 - h) // 2)
		p.po = { n = Ma.wyb, l = po, x = x, y = y, w = w, h = h }
		for j = #p.st, 1, -1 do if p.st[j].typ == "jedz" or p.st[j].typ == "kraj" then table.remove(p.st, j) end end
		table.insert(p.st, { typ = "pozx", x = x + w - 31, y = y + 8, w = 23, h = 23 })
		for j = 1, 3 do table.insert(p.st, { typ = "poz", id = Ma.wyb, i = j, x = x + 12 + (j - 1) * (kw + 8), y = y + 40, w = kw, h = kh }) end
		table.insert(p.st, { typ = "okn", x = x, y = y, w = w, h = h })
		table.insert(p.st, { typ = "pozx", x = AX, y = y0, w = p.aw, h = p.h - y0 - 6, tlo = true })
	end
	-- świetliki i gwiazdy krążą tylko tam, gdzie nie ma wysp ani napisów
	p.sw = {}
	local g = Random.new(9)
	for _ = 1, 60 do
		local x, y = g:NextInteger(AX + 12, p.w - AX - 12), g:NextInteger(AY + 48, p.h - 16)
		local ok = true
		for _, q in p.kr do if x > q.x - 24 and x < q.x + q.w + 24 and y > q.y - 8 and y < q.by + bh + 8 then ok = false end end
		if ok then table.insert(p.sw, { x, y, g:NextNumber(0, 6.28), g:NextNumber(.7, 1.6) }) end
	end
end
-- co policzyć w wolnych chwilach: domy i drzewa z tła, a po wejściu do strefy także jej wyspy, żeby pierwsze otwarcie mapy nie przycięło gry
local kolejka, gotowa = nil, nil
function Ma.zadania(l) kolejka = l Tm.zadania(l) end
function Ma.klucz()
	if kolejka and gotowa ~= moja() then gotowa = moja() for _, n in KOL[gotowa] do table.insert(kolejka, function() rozmiar() obrazek(n) end) end end
	-- przy każdym otwarciu mapa pokazuje strefę, w której jest kotek
	local p = PAN and PAN.mapa
	if p and p.a <= 0 and not p.otw then Ma.akt, Ma.wyb = moja(), nil end
	return `{tu()} {Ma.akt} {Ma.wyb}`
end
function Ma.kluczR()
	local t = { Ma.wersja or 0 }
	for i in Sf.L do table.insert(t, zamekStrefy(i) and 1 or 0) end
	for _, n in KOL[Ma.akt] do
		table.insert(t, (zamek(n) and 1 or 0) + (zrobiona(n) and 2 or 0) + 4 * #roboty(MIASTO[n] or Sf.poziomy(n)))
		local i, l = poziom(n)
		if i then table.insert(t, i) for _, q in l do table.insert(t, (zamekP(q) and 1 or 0) + (pokonany(q) and 2 or 0)) end end
	end
	return table.concat(t)
end
-- lv = poziom wybrany w okienku; bez niego kraina z poziomami najpierw pokazuje okienko
local function jedz(n, lv)
	local p = PAN.mapa
	if p.jazda or n == tu() and not poziomy(n) then return end
	local z = zamek(n)
	if z then H.nie(z, p) return end
	-- z miasta nie wchodzi się prosto do leśnej krainy: miga przycisk bazy
	if obca(n) then p.mig = 1.6 H.nie(`TRAVEL TO THE {Ma.KRAJ[Sf.L[Ma.KRAJ[n].akt].baza].n} FIRST`, p) return end
	if poziomy(n) and not lv then Ma.wyb = n X.dzwiek("kartka", .8) H.ulozone() return end
	if lv then
		local m = poziomy(n)[lv]
		if m == O.gdzie then return end
		local zp = zamekP(m)
		if zp then H.nie(zp, p) return end
		WYB[n], Ma.wyb = lv, nil
		H.ulozone()
	end
	X.dzwiek("wezel")
	-- droga znacznika: do bazy z innej strefy wchodzi się z brzegu obrazu, a w swojej idzie się szlakiem przez kolejne wyspy
	local od, do_, a, b = {}, {}, tu(), n
	if n == tu() then -- inny poziom tej samej krainy: znacznik podskakuje w miejscu
	elseif Ma.KRAJ[n].akt ~= moja() then do_ = { n }
	else
		local przod = {}
		while a and Ma.KRAJ[a] do przod[a] = #od + 1 table.insert(od, a) a = Ma.KRAJ[a].z end
		while b and not przod[b] do table.insert(do_, 1, b) b = Ma.KRAJ[b].z end
		while #od > 0 and od[#od] ~= b do table.remove(od) end table.remove(od)
	end
	local tr = {}
	for _, q in od do local l = p.dr[q] for i = #l, 1, -1 do table.insert(tr, l[i]) end end
	for _, q in do_ do for _, e in p.dr[q] do table.insert(tr, e) end end
	if #tr == 0 then tr = { { p.kr[n].sx, p.kr[n].sy + 6 } } end
	O.jest(cel(n)) -- kraina dojeżdża z serwera, więc prośba idzie już teraz
	p.jazda, p.cel, p.trasa, p.ileJ = 0, n, tr, min(1.5, JAZDA * (.6 + .4 * (#od + #do_)))
end
function Ma.wcisk(s, prawy)
	if PAN.mapa.jazda then return true end
	if s.typ == "akt" then if not prawy and Ma.akt ~= s.id then H.odznacz() Ma.akt, Ma.wyb = s.id, nil X.dzwiek("kartka", .8) H.ulozone() end return true end
	if s.typ == "poz" then if not prawy then H.odznacz() jedz(s.id, s.i) end return true end
	if s.typ == "pozx" then if not prawy then H.odznacz() Ma.wyb = nil X.dzwiek("kartka", .8) H.ulozone() end return true end
	if s.typ == "okn" then return true end
	if s.typ == "jedz" or s.typ == "kraj" then if not prawy then H.odznacz() jedz(s.id) end return true end
	return false
end

-- ---------- rysunek ----------
local lapka, medal = Tm.lapka, Tm.medal
local TLA = {} -- gotowe tła stref: [strefa] = { klucz, b }
local function tlo(p)
	local i = Ma.akt
	local kl = `{p.aw} {p.ah} {SK}`
	if not TLA[i] or TLA[i].kl ~= kl then
		local dr, pl = {}, {}
		for _, l in p.dr do local q = {} for j, e in l do q[j] = { e[1] - AX, e[2] - AY } end table.insert(dr, q) end
		for _, q in p.kr do table.insert(pl, { q.sx - AX, q.sy - AY, q.w / 2, q.h / 2 }) end
		local hz = max(floor(p.ah * .22), 74)
		local kr = Sf.L[i].kraje
		local b, a2 = p.kr[KOL[i][1]], p.kr[kr[2]]
		-- strumyk płynie między wyspami: u góry za pierwszą krainą, na dole za drugą
		local function miedzy(a, d) a, d = p.kr[kr[a]], p.kr[kr[d]] return a and d and (a.x + a.w + d.x) / 2 - AX or p.aw / 2 end
		local og = Ma.TLO[i] ~= "miasto" and a2 and { (b.lx + b.lw // 2 + a2.lx - a2.lw // 2) // 2 - AX, floor(p.ah * .88) } or nil -- ognisko między napisami obozu i drugiej krainy
		TLA[i] = { kl = kl, og = og, b = Tm.rys(Ma.TLO[i] or (require(script.Parent.Las).STREFA[Sf.L[i].pre] or {}).MAPA or "pustynia", p.aw, p.ah, { drogi = dr, plac = pl, hz = hz, mx = floor(p.aw * (#Sf.L[i].kraje > 3 and .715 or .615)), my = floor(hz * .62), mr = p.tel and 11 or 17, sx = miedzy(1, 3), sx1 = miedzy(2, 4), og = og, ma = p.tel and .76 or 1 }) }
	end
	return TLA[i]
end
-- wstążka z nazwą krainy
local function wstazka(q, t, gl, ly, k)
	local w, x = q.lw, q.lx
	O.owal(x - w // 2, q.ly, w, ly, 5, gl and cZOL or PAP) O.owal(x - w // 2 + 1, q.ly + 1, w - 2, ly - 2, 5, INK) O.owal(x - w // 2 + 3, q.ly + 3, w - 6, ly - 6, 3, cMAP)
	O.napisSr(t, x + (gl and 11 or 0), q.ly + ly // 2 - 1, gl and cZOL or PAP, k)
	if gl then O.znak(k > 2 and "mp_boss" or "mp_bossm", x - w // 2 + 8, q.ly + ly // 2 - (k > 2 and 8 or 6)) end
end
-- tabliczka z drobnym napisem, z kłódką albo bez; za długi napis idzie w dwa wiersze
local function tabliczka(x, y, t, tlo_, kol, kl, maks)
	t = J.t(t)
	local l = { t }
	if O.szer(t) + 36 > maks then
		local sr, lep = #t / 2, nil
		for i = 1, #t do if t:sub(i, i) == " " and (not lep or abs(i - sr) <= abs(lep - sr)) then lep = i end end
		if lep then l = { J.got(t:sub(1, lep - 1)), J.got(t:sub(lep + 1)) } end
	end
	local w = 0
	for _, e in l do w = max(w, O.szer(e)) end
	local z = kl and 17 or 0
	local W, h = w + 18 + z, 10 + #l * 13
	x = math.clamp(x, AX + 3 + W // 2, PAN.mapa.w - AX - 3 - (W + 1) // 2)
	O.owal(x - W // 2, y, W, h, 5, INK) O.owal(x - W // 2 + 2, y + 2, W - 4, h - 4, 3, tlo_)
	if kl then O.znak("mp_klod", x - W // 2 + 7, y + h // 2 - 7) end
	for i, e in l do O.tekst(e, x + (z + 1) // 2 + 1, y + 6 + (i - 1) * 13, kol, 1) end
	return h
end
function Ma.rys(p)
	local i = Ma.akt
	local s_ = Sf.L[i]
	H.ramka(p.w, p.h, "MAP", PAL.ziel)
	O.tekst(s_.pod, max(66, O.dlN("MAP", 2) + 20), 10, PAP)
	local T = tlo(p)
	O.pkt(AX - 1, AY - 1, p.aw + 2, p.ah + 2, INK)
	O.wklej(T.b, p.aw, p.ah, AX, AY)
	local zs = zamekStrefy(i)
	-- ślady łapek na szlaku: jasne tam, dokąd wolno iść
	for _, n in KOL[i] do
		local l = p.dr[n]
		local d, nr, ox, oy = 8, 0, l[1][1], l[1][2]
		local k = zamek(n) and c(PAL.mapaj) or PAP
		for j = 2, #l do
			local x, y = l[j][1], l[j][2]
			local e = sqrt((x - ox) ^ 2 + (y - oy) ^ 2)
			d += e
			if d > 17 and e > 0 then d -= 17 nr += 1 local z = nr % 2 == 0 and 4 or -4 if x > AX + 8 then lapka(floor(x - (y - oy) / e * z), floor(y + (x - ox) / e * z), k) end end
			ox, oy = x, y
		end
	end
	local kn = p.tel and 2 or 3
	local maks = max(150, floor(1.51 / #s_.kraje * p.w) - 12) -- tyle miejsca ma napis, zanim wejdzie na sąsiada
	local mtr = s_.trening and floor(.755 / #s_.kraje * p.w) - 4 or maks -- trening i pierwsza kraina stoją tuż obok siebie
	local cJAS = c(PAL.krem)
	for _, n in KOL[i] do
		local q, k = p.kr[n], Ma.KRAJ[n]
		local zam = zamek(n)
		-- cień pod wyspą, wyspa, a na zamkniętej kłódka
		for r = 0, 13 do local v = floor(q.w * .46 * sqrt(1 - ((r - 6.5) / 7) ^ 2)) for x = q.sx - v + r % 2, q.sx + v, 2 do O.pkt(x, q.y + q.h - 10 + r, 1, 1, INK) end end
		O.plat(zam and O.przygas(obrazek(n).s) or obrazek(n).s, q.x, q.y)
		if zam then O.ikonaSk(O.znakS("mp_klod"), q.sx, q.sy - 4, p.tel and 2 or 3) end
		wstazka(q, k.n or "?", k.gl, p.ly, kn)
		if zrobiona(n) then medal(q.x + q.w - (p.tel and 16 or 24), q.y + (p.tel and 14 or 24)) end
		do local ile = zam and 0 or #roboty(MIASTO[n] or Sf.poziomy(n)) if ile > 0 then plakietka(q.x + (p.tel and 14 or 22), q.y + (p.tel and 14 or 24), ile) end end
		-- kto z innych graczy tam teraz jest
		local ile = 0
		for _, e in Ma.koty do if Ma.kraj(e.m) == n and ile < 3 then O.napisSr(e.n:upper():sub(1, 14), q.sx, q.ly - 12 - ile * 17, e.kol, 2) ile += 1 end end
		-- pod nazwą: jesteś tu, przycisk, powód zamknięcia albo skąd się tam idzie
		local po = poziomy(n)
		if n == tu() and not po then tabliczka(q.sx, q.by, "You are here", PAP, c(PAL.zielc), false, 200)
		elseif zam then if not zs then tabliczka(q.lx, q.by, zam, cMAPC, cJAS, true, maks) end
		elseif obca(n) then tabliczka(q.sx, q.by, `Start from the {Ma.KRAJ[s_.baza].n}`, cMAPC, cJAS, false, (n == s_.trening or k.nr == 1) and mtr or maks)
		else
			local bw = p.tel and 108 or 124
			local f = R.farba(PAL.ziel)
			O.owal(q.sx - bw // 2, q.by, bw, p.bh, 5, INK) O.owal(q.sx - bw // 2 + 2, q.by + 2, bw - 4, p.bh - 4, 3, function(_, r) return r < 2 and f[1] or r > p.bh - 9 and f[4] or f[2] end)
			O.napisSr(n == tu() and "LEVELS" or "TRAVEL", q.sx, q.by + p.bh // 2 - 1, PAP, 2)
			-- trzy kropki: złota = boss pokonany, jasna = otwarty, ciemna = zamknięty
			for j, m in po or {} do
				local y = q.by + p.bh // 2 - 16 + (j - 1) * 11
				O.owal(q.sx + bw // 2 + 3, y, 11, 11, 3, INK) O.owal(q.sx + bw // 2 + 5, y + 2, 7, 7, 3, pokonany(m) and cZOL or zamekP(m) and cMAP or PAP)
			end
		end
	end
	-- zakładki stref: numer, nazwa i łapki za pokonanych bossów
	for _, s in p.st do
		if s.typ == "akt" then
			local a, zam = Sf.L[s.id], zamekStrefy(s.id)
			local wl = s.id == i
			local f = R.farba(zam and wl and PAL.szary or wl and PAL.guzik or zam and PAL.mapa or PAL.mapaj)
			O.owal(s.x, s.y, s.w, s.h, 5, wl and PAP or INK) O.owal(s.x + 1, s.y + 1, s.w - 2, s.h - 2, 5, INK)
			O.owal(s.x + 3, s.y + 3, s.w - 6, s.h - 6, 3, function(q, r) return r < 2 and f[1] or r > s.h - 11 and (q + r) % 3 == 0 and f[4] or f[2] end)
			O.owal(s.x + 6, s.y + 6, 20, s.h - 12, 3, INK)
			if zam then O.znak("mp_klod", s.x + 10, s.y + s.h // 2 - 7) else O.napisSr(tostring(s.id), s.x + 16, s.y + s.h // 2 - 1, wl and cZOL or PAP, 2) end
			local miesci = s.w > O.dlN(a.n, 2) + #a.kraje * 13 + 42
			local kr_ = miesci and 13 or 7 -- gdy łapki się nie mieszczą, zostają kropki
			local sz = #a.kraje * kr_ + (miesci and 0 or 4)
			local pelna = s.w > O.dlN(a.n, 2) + 38
			if pelna then O.napisSr(a.n, s.x + 32, s.y + s.h // 2 - 1, wl and PAP or c(zam and PAL.szaryj or PAL.fioletj), 2, true)
			elseif not zam and s.w > 74 then for j, n in a.kraje do local x = s.x + 32 + (j - 1) * 7 O.owal(x - 1, s.y + s.h // 2 - 4, 7, 7, 3, INK) O.owal(x, s.y + s.h // 2 - 3, 5, 5, 3, zrobiona(n) and cZOL or f[4]) end end
			if not miesci and not zam and s.w > O.dlN(a.n, 2) + sz + 38 then for j, n in a.kraje do local x = s.x + s.w - sz + (j - 1) * kr_ O.owal(x - 1, s.y + s.h // 2 - 4, 7, 7, 3, INK) O.owal(x, s.y + s.h // 2 - 3, 5, 5, 3, zrobiona(n) and cZOL or f[4]) end end
			if miesci and not zam then for j, n in a.kraje do lapka(s.x + s.w - sz + (j - 1) * 13 + 2, s.y + s.h // 2 + 1, INK) lapka(s.x + s.w - sz + (j - 1) * 13 + 1, s.y + s.h // 2, zrobiona(n) and cZOL or f[4]) end end
		end
	end
	-- cała strefa zamknięta: widać, co w niej czeka, a pośrodku stoi powód i miejsce, w którym stoi boss poprzedniej strefy
	p.ban = nil
	if zs then
		local t = `{s_.n} IS LOCKED`
		local gd = i > 1 and i - 1 == moja() and `Look for the boss in {Ma.KRAJ[Sf.L[i - 1].kraje[#Sf.L[i - 1].kraje]].n}.` or nil
		local w, h = max(O.dlN(t, kn), O.dlN(zs, 2), gd and O.szer(gd) or 0) + 84, (p.tel and 58 or 72) + (gd and 17 or 0)
		local x, y = (p.w - w) // 2, AY + 44 + (p.ah - 44 - h) // 2
		p.ban = { x, y, x + w, y + h }
		O.owal(x, y, w, h, 7, PAP) O.owal(x + 1, y + 1, w - 2, h - 2, 7, INK) O.owal(x + 4, y + 4, w - 8, h - 8, 5, function(q, r) return (q + r) % 6 == 0 and cMAPC or cMAP end)
		O.ikonaSk(O.znakS("mp_klod"), x + 34, y + h // 2, p.tel and 2 or 3)
		O.napisSr(t, x + 62, y + (p.tel and 18 or 23), PAP, kn, true) O.napisSr(zs, x + 62, y + (p.tel and 39 or 50), cZOL, 2, true) if gd then O.tekst(gd, x + 63, y + h - 21, cJAS) end
	end
end
-- napis łamany na najwyżej dwa wiersze: duży (napisSr) albo drobny (tekst)
local function dwa(t, x, y, maks, kol, duzy, maly)
	t = J.t(t)
	local function szer(q) return duzy and O.dlN(q, 2) or O.szer(q) end
	local l = { t }
	if szer(t) > maks then
		local sr, lep = #t / 2, nil
		for i = 1, #t do if t:sub(i, i) == " " and (not lep or abs(i - sr) <= abs(lep - sr)) then lep = i end end
		if lep then l = { J.got(t:sub(1, lep - 1)), J.got(t:sub(lep + 1)) } end
	end
	local wy = duzy and 20 or 14
	if duzy then y += (#l - 1) * wy // 2 end -- nazwa rośnie w dół, bo nad nią jest numer
	-- ciemna tabliczka pod napisem, żeby był czytelny na obrazku
	local sz = 0 for _, e in l do sz = max(sz, min(szer(e), maks)) end
	local hh = #l * wy + (duzy and 8 or 7)
	local y1 = y - (#l - 1) * wy // 2 - (wy + (duzy and 8 or 7)) // 2 + (duzy and 0 or 1)
	O.owal(x - sz // 2 - 8, y1, sz + 16, hh, 5, INK)
	for i, e in l do
		local Y = y + (i - 1) * wy - (#l - 1) * wy // 2
		if duzy then O.napisSr(e, x, Y, kol, szer(e) > maks and 1 or 2) else O.tekst(e, x, Y - 6, kol, 1) end
	end
	return (#l - 1) * wy
end
-- obrazki kart otwartej krainy; przy następnej krainie stare znikają z pamięci
local KARTY, kluczK = {}, nil
local function tloKarty(q, m, w, h, zam)
	local kl = `{q.n}{w}x{h}`
	if kluczK ~= kl then kluczK = kl table.clear(KARTY) end
	local k = zam and m .. "z" or m
	if KARTY[k] == nil then local s = O.karta(m, w, h) KARTY[k] = s and zam and O.przygas(s) or s or false end
	return KARTY[k]
end
-- okienko z trzema poziomami wybranej krainy
local function okPoziomow(p, px, py)
	local q = p.po
	local x0, y0 = px + q.x, py + q.y
	O.owal(x0, y0, q.w, q.h, 7, PAP) O.owal(x0 + 1, y0 + 1, q.w - 2, q.h - 2, 7, INK) O.owal(x0 + 4, y0 + 4, q.w - 8, q.h - 8, 5, cMAPC)
	O.napisSr(Ma.KRAJ[q.n].n or "?", x0 + 16, y0 + 21, cZOL, p.tel and 2 or 3, true)
	for _, s in p.st do
		if s.typ == "pozx" and not s.tlo then
			O.owal(px + s.x, py + s.y, s.w, s.h, 5, INK) O.owal(px + s.x + 2, py + s.y + 2, s.w - 4, s.h - 4, 3, c(PAL.czer)) O.napisSr("X", px + s.x + s.w // 2, py + s.y + s.h // 2 - 1, PAP, 2)
		elseif s.typ == "poz" then
			local m = q.l[s.i]
			local zp, jest, po = zamekP(m), m == O.gdzie, pokonany(m)
			local nazwa, boss = Ma.nazwaP(m)
			local x, y, sx = px + s.x, py + s.y, px + s.x + s.w // 2
			O.owal(x, y, s.w, s.h, 5, INK) O.owal(x + 2, y + 2, s.w - 4, s.h - 4, 3, zp and cMAP or c(PAL.mapaj))
			local tl = tloKarty(q, m, s.w - 4, s.h - 4, zp ~= nil)
			if tl then O.plat(tl, x + 2 + (s.w - 4 - tl.w) // 2, y + 2 + (s.h - 4 - tl.h) // 2) end
			-- numer na krążku, medal za pokonanego bossa
			O.owal(sx - 17, y + 10, 34, 34, 7, INK) O.owal(sx - 15, y + 12, 30, 30, 7, zp and cMAPC or po and c(PAL.zlotoc) or c(PAL.guzik))
			if zp then O.znak("mp_klod", sx - 5, y + 20) else O.napisSr(tostring(s.i), sx, y + 26, PAP, 3) end
			if po and not zp then medal(x + s.w - 24, y + 24) end
			local nizej = dwa(nazwa, sx, y + 62, s.w - 22, zp and c(PAL.szaryj) or PAP, true)
			if zp then dwa(zp, sx, y + s.h - 26, s.w - 24, c(PAL.krem))
			else
				if boss then dwa(`Boss: {boss}`, sx, y + 62 + 33 + nizej, s.w - 24, c(PAL.krem)) end
				-- robota od kota z obozu: plakietka przy numerze i jej nazwa
				local ro = roboty({ m })
				if #ro > 0 then plakietka(x + 20, y + 24, #ro) if s.h > 190 then dwa(ro[1], sx, y + 127, s.w - 20, cZOL, true) end end
				local t, k = require(script.Parent.Odnowa).napis(m)
				if t and #ro == 0 and s.h > 190 then O.napisSr(t, sx, y + 131, k, 2) end
				local bw, bh = min(132, s.w - 20), 32
				local bx, by = sx - bw // 2, y + s.h - bh - 9
				local f = R.farba(jest and PAL.szary or PAL.ziel)
				O.owal(bx, by, bw, bh, 5, INK) O.owal(bx + 2, by + 2, bw - 4, bh - 4, 3, function(_, r) return r < 2 and f[1] or r > bh - 9 and f[4] or f[2] end)
				O.napisSr(jest and "HERE" or "TRAVEL", sx, by + bh // 2 - 1, PAP, 2)
			end
		end
	end
end
-- znacznik z głową kotka podskakuje nad miejscem, w którym kotek jest, a po wyborze idzie szlakiem; nad tłem migają świetliki
local function zywe(p, px, py, czas, dt)
	local i = Ma.akt
	local las = Ma.TLO[i] == "las"
	local bn = p.ban
	for j, s in p.sw do
		local e = sin(czas * s[4] + s[3])
		if bn and s[1] > bn[1] - 12 and s[1] < bn[3] + 12 and s[2] > bn[2] - 10 and s[2] < bn[4] + 10 then continue end
		if las and j % 9 == 0 then
			-- ślepia w ciemnym lesie: czasem mrugną, czasem znikają
			local x, y = px + s[1], py + s[2]
			if (czas * .23 + s[3]) % 1 < .62 and (czas + s[3]) % 2.7 > .14 then O.pkt(x - 6, y - 2, 12, 5, INK) O.pkt(x - 5, y - 1, 3, 3, c(PAL.zielj)) O.pkt(x + 2, y - 1, 3, 3, c(PAL.zielj)) O.pkt(x - 4, y - 1, 1, 3, INK) O.pkt(x + 3, y - 1, 1, 3, INK) end
		elseif las then
			local x, y = floor(px + s[1] + sin(czas * .5 + s[3] * 3) * 9), floor(py + s[2] + cos(czas * .7 + s[3]) * 6)
			if e > .1 then O.pkt(x, y, 2, 2, cZJ) if e > .6 then O.pkt(x - 1, y, 4, 2, cZOL) O.pkt(x, y - 1, 2, 4, cZOL) O.pkt(x, y, 2, 2, PAP) end end
		elseif s[2] < AY + p.ah * .18 and e > .4 then O.pkt(px + s[1], py + s[2], 1, 1, PAP) if e > .85 then O.pkt(px + s[1] - 1, py + s[2], 3, 1, PAP) O.pkt(px + s[1], py + s[2] - 1, 1, 3, PAP) end end
	end
	local T = TLA[i]
	if T and T.og then local s = Tm.ognisko(floor(czas * 7) % 4, p.tel and .76 or 1) O.plat(s, px + AX + T.og[1] + s.ox, py + AY + T.og[2] + s.oy) end
	-- baza, od której trzeba zacząć
	if p.mig then
		p.mig -= dt
		if p.mig <= 0 then p.mig = nil elseif p.mig % .3 < .17 then for _, b in p.st do if b.typ == "jedz" and b.id == Sf.L[i].baza then O.obrys(px + b.x - 2, py + b.y - 2, b.w + 4, b.h + 4, 3, cZOL) end end end
	end
	-- odnowa: za ile kraina zacznie się od nowa (Odnowa.luau); na tej, w której kotek jest, zegar milczy
	for _, n in KOL[i] do
		local q = p.kr[n]
		local t, k = nil, nil
		if q and n ~= tu() then t, k = require(script.Parent.Odnowa).napis(Ma.cel and Ma.cel[n] and Ma.cel[n]() or cel(n)) end
		if t then
			local sk = p.tel and 2 or 3
			local w, h = O.dlN(t, sk) + 30, sk == 3 and 25 or 19
			local x, y = floor(px + q.sx - w / 2), max(py + AY + 2, floor(py + q.y - (p.tel and 8 or 15)))
			local m = y + h // 2
			O.owal(x, y, w, h, 5, INK) O.owal(x + 1, y + 1, w - 2, h - 2, 5, k) O.owal(x + 3, y + 3, w - 6, h - 6, 3, cMAP)
			O.owal(x + 8, m - 6, 13, 13, 5, k) O.pkt(x + 14, m - 4, 2, 5, INK) O.pkt(x + 14, m, 4, 2, INK) -- tarcza ze wskazówkami
			O.napisSr(t, x + 25, m, k, sk, true)
		end
	end
	-- mała głowa na zakładce strefy, w której kotek jest, gdy ogląda inną
	for _, s in p.st do if s.typ == "akt" and s.id == moja() and i ~= s.id then O.ikonaSk(H.glowa(.72), px + s.x + s.w - 12, py + s.y + 2 - floor(abs(sin(czas * 3.2)) * 3), .7) end end
	local a = p.kr[tu()]
	if not a and not p.jazda then return end
	local x, y
	local skok = abs(sin(czas * 3.2)) * 6
	if p.jazda then
		p.jazda += dt
		local u = min(1, p.jazda / p.ileJ)
		u = u * u * (3 - 2 * u)
		local e = p.trasa[max(1, floor(u * (#p.trasa - 1)) + 1)]
		x, y = max(e[1], AX + 24), e[2] - 14
		skok = abs(sin(p.jazda * 16)) * 9
		local h = floor(p.jazda * 16 / pi) if p.hop ~= h then p.hop = h X.dzwiek("krok", 2, 1, .05) end
		if p.jazda > p.ileJ + .12 then local n = p.cel p.jazda, p.cel, p.trasa = nil, nil, nil local m = cel(n) if poziomy(n) and Ma.ruszam then Ma.ruszam(m) end if not (Ma.komiks and Ma.komiks(m)) then X.podroz(m) end end
	else x, y = a.sx, a.sy - 8 end
	x, y = floor(px + x), floor(py + y - skok)
	O.owal(x - 21, y - 50, 42, 42, 7, PAP) O.owal(x - 20, y - 49, 40, 40, 7, INK) O.owal(x - 17, y - 46, 34, 34, 7, c(PAL.guzik))
	for q = 0, 9 do O.pkt(x - 9 + q, y - 12 + q, 19 - 2 * q, 1, INK) end
	O.ikonaSr(H.glowa(.72), x, y - 30)
end
function Ma.zywe(p, px, py, czas, dt) zywe(p, px, py, czas, dt) if p.po and not p.jazda then okPoziomow(p, px, py) end end
function Ma.karta(s, p)
	if p.jazda then return end
	if s.typ == "akt" then if s.id ~= Ma.akt then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, cZOL) end
	elseif s.typ == "poz" then
		local m = poziomy(s.id)[s.i]
		if not zamekP(m) and m ~= O.gdzie then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, cZOL) end
	elseif s.typ == "pozx" and not s.tlo then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP)
	elseif s.typ == "jedz" or s.typ == "kraj" then
		local q = p.kr[s.id]
		O.zPamieci("mapob", `{s.id}{SK}`, q.w + 4, q.ly - q.y, p.x + q.x - 2, p.y + q.y - 2, function() O.plat(obrazek(s.id).ob, 0, 0) end)
		if zrobiona(s.id) then medal(p.x + q.x + q.w - (p.tel and 16 or 24), p.y + q.y + (p.tel and 14 or 24)) end
		if zamek(s.id) then O.ikonaSk(O.znakS("mp_klod"), p.x + q.sx, p.y + q.sy - 4, p.tel and 2 or 3) return end
		if obca(s.id) then return end
		for _, b in p.st do if b.typ == "jedz" and b.id == s.id then O.obrys(p.x + b.x, p.y + b.y, b.w, b.h, 2, s.typ == "jedz" and PAP or cZOL) end end
	end
end
return Ma
