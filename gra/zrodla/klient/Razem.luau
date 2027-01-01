--!native
--!optimize 2
-- Wspólna gra: do czterech kotów w jednym miejscu. Jeden komputer (gospodarz) liczy tam potwory, a goście dostają ich ruch i ataki.
-- Każdy sam sprawdza, czy coś trafiło jego kotka, i ma własny łup, doświadczenie i zadania. Kto z kim jest i kto jest gospodarzem, mówi serwer (Zapis/Pokoje.luau).
local Run, RS = game:GetService("RunService"), game:GetService("ReplicatedStorage")
local PAL = require(script.Parent.Paleta)
local R, O, K = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Kotek)
local Rz, Po, Um = require(script.Parent.Rzeczy), require(script.Parent.Postac), require(script.Parent.Umiejetnosci)
local Ma, Mz = require(script.Parent.Mapa), require(script.Parent.Mierz)
local St, Be, Ka, Sc = require(script.Parent.Stany), require(script.Parent.Bestie), require(script.Parent.Kampania), require(script.Parent.Scenka)
local El, Ef = require(script.Parent.Elity), require(script.Parent.Efekty)
local floor, sin, cos, abs, min, max, sqrt, exp, clamp = math.floor, math.sin, math.cos, math.abs, math.min, math.max, math.sqrt, math.exp, math.clamp
local g = Random.new()
local c = O.c

-- ---------- ile trudniej, gdy kotów jest więcej ----------
local ZYCIE, ZYCIEB, MOC, WIECEJ = .75, 1.1, .15, 3 -- życie zwykłych, życie bossów, siła ciosów, ilu dodatkowych na dziesięciu za każdego kolejnego kota
local SAMOTNE = { trening = true, proba = true } -- nauka na dachu zawsze w pojedynkę

local Ra = { gosp = true, ile = 1, inni = {}, sam = false, czeka = nil }
local G, kot = nil, nil
local N = nil -- połączenie: zd(lista, cel), klatka(bufor), wejdz(nr, miejsce, sam, wyglad, lvl), wyglad(w, lvl)
local ID, nast = {}, 1 -- potwory po numerze, wspólnym dla wszystkich w pokoju
local nr, zeg = 0, 0
local wych = {} -- co wyśle najbliższa paczka
local nrA, zyje = 0, { p = {}, s = {}, r = {}, k = {}, cg = {} } -- wysłane ataki, które jeszcze trwają: gdy znikną przed czasem, goście też mają je skasować
local akt = nil -- kotek, na którego patrzy właśnie liczony potwór
local tu = nil -- gdzie dzieje się to, co teraz słychać: { x, y }

local NIKT = { nikt = true, hp = 1, mhp = 1, x = 0, y = 0, r = 1, bt = {}, k = 1 } -- właściciel ataku, którego potwora już tu nie ma

local function razem() return Ra.ile > 1 and N ~= nil end
function Ra.gosc() return not Ra.gosp end
local function slij(...) table.insert(wych, { ... }) end
Ra.slij = function(...) if razem() then slij(...) end end

-- ---------- pokój ----------
local function ustawMhp(w)
	-- więcej kotów = więcej życia potworów; każdy komputer liczy to tak samo
	w.mhp0 = w.mhp0 or w.mhp
	local m = floor(w.mhp0 * (1 + (w.bt and w.bt.boss and ZYCIEB or ZYCIE) * (Ra.ile - 1)))
	if m ~= w.mhp then w.hp = w.hp > 0 and max(1, w.hp / w.mhp * m) or w.hp w.mhp = m end
end
local function numer(w) if not w.id then w.id = nast nast = nast % 60000 + 1 end ID[w.id] = w return w.id end
local function wygladIds() local w = {} for k, d in { prawa = "bron1", lewa = "bron2", helm = "helm", zbroja = "zbroja", spodnie = "spodnie", rece = "rece", buty = "buty", amulet = "amulet" } do local it = Po.eq[d] if it then w[k] = Rz.wNapis(it) end end return w end
local function zIds(t) local w = {} for k, id in t do local d = Rz.zNapisu(id) if d then w[k] = d end end return w end
-- każdy towarzysz ma inne futerko, strój i kolor imienia: rudy jest zawsze tylko mój kotek
local MASCI = {}
for i, q in { { "bialy", "nieb", "niebc" }, { "popiel", "fiolet", "fioletc" }, { "czarny", "zloto", "skora" } } do
	MASCI[i] = { fut = { a = PAL[q[1]], p = PAL[q[1] .. "p"], b = PAL[q[1] .. "b"] }, stroj = { t = PAL[q[3]], n = PAL.latarnia, b = PAL.skora, pel = PAL[q[2]] }, kol = c(({ PAL.niebj, PAL.fioletj, PAL.zloto })[i]) }
end
local function ubierz(k, w) k.wyglad = zIds(w) k.wyglad.fut, k.wyglad.stroj = MASCI[k.masc].fut, MASCI[k.masc].stroj k.kol = MASCI[k.masc].kol end
local function wolnaMasc() for i = 1, #MASCI do local w = true for _, k in Ra.inni do if k.masc == i then w = false end end if w then return i end end return 1 end
local function koniecKota(k) if k.CzM then k.CzM:Destroy() end end
local function nowyKot(q)
	local k = { id = q.id, n = tostring(q.n):sub(1, 20), lvl = q.lv or 1, masc = wolnaMasc(), st = K.nowy(), x = 0, y = 0, tx = 0, ty = 0, vx = 0, vy = 0, kx = 0, ky = 0, rot = 45, rotp = 45, cel = 45, zz = 0, tz = 0, anim = "stoi", t = 0, nrc = 1, slad = {}, cd = {},
		hp = 1, mhp = 1, mp = 0, mmp = 1, puls = 0, pulsm = 0, niet = 3, ost = -9, gotowy = false }
	ubierz(k, q.w)
	return k
end
-- wołane po każdym wejściu na planszę (także po zmianie ustawienia „graj z innymi”)
-- wołane, zanim kotek zniknie ze starego miejsca: od tej chwili nic już nie leci do dawnego pokoju
function Ra.wyjdz()
	nr += 1
	for _, k in Ra.inni do koniecKota(k) end
	table.clear(ID) table.clear(wych) table.clear(Ra.inni) nast = 1
	for _, Z in zyje do table.clear(Z) end
	Ra.ile, Ra.gosp, Ra.czeka = 1, true, nil
	for i = #G.wrogowie, 1, -1 do
		local w = G.wrogowie[i]
		w.id, w.celK, w.wst, w.dodM = nil, nil, nil, nil
		if w.dod then table.remove(G.wrogowie, i) end
	end
	Ra.skaluj()
end
function Ra.wejdz(n)
	Ra.wyjdz()
	if not N then return end
	Ra.czeka = SAMOTNE[n] and 0 or 2.5 -- póki serwer nie odpowie, potwory stoją
	N.wejdz(nr, n, Ra.sam or SAMOTNE[n] == true, wygladIds(), kot.lvl, O.ziarno[n])
end
-- ziarno losowej mapy: kto gra z innymi, pyta serwer, a kto gra sam, losuje je u siebie (Wyprawa.luau)
local zia = {}
function Ra.prosZiarno(n) zia[n] = nil if N and N.ziarno and not Ra.sam then N.ziarno(n) end end
-- drugi wynik: ilu graczy już jest na mapie z tego ziarna
function Ra.ziarno(n) if zia[n] then return zia[n][1], zia[n][2] end return (not N or not N.ziarno or Ra.sam) and Random.new():NextInteger(1, 2 ^ 31 - 2) or nil end
local function przejmij()
	-- gospodarz wyszedł: jego potwory biorę ja, od spokojnej chwili
	for _, w in G.wrogowie do if w.id then nast = max(nast, w.id + 1) ID[w.id] = w end if w.hp > 0 then G.uspokoj(w) end w.t = 0 end
end
local function pokoj(nr_, gosp, lista)
	if nr_ ~= nr then return end
	local byl, jest = Ra.gosp, {}
	for _, q in lista do
		jest[q.id] = true
		if not Ra.inni[q.id] then Ra.inni[q.id] = nowyKot(q) if Ra.czeka == nil then G.napis(Ra.inni[q.id].n:upper() .. " JOINED", c(PAL.zielj)) end end
	end
	for id, k in Ra.inni do if not jest[id] then koniecKota(k) Ra.inni[id] = nil G.napis(k.n:upper() .. " LEFT", c(PAL.papier)) end end
	Ra.ile = #lista + 1
	Ra.gosp = gosp == G.ja
	Ra.idGosp = gosp
	if Ra.gosp then
		if not byl then przejmij() end
		Ra.czeka = nil
	else
		-- gość prosi gospodarza o to, co żyje w tym miejscu; bz = bossa jeszcze nie pokonał
		if byl then Ra.czeka = 4 Ra.pros = 0 end
	end
	Ra.skaluj()
end

-- ---------- dodatkowe potwory ----------
local function daleko(x, y, ile)
	if (kot.x - x) ^ 2 + (kot.y - y) ^ 2 < ile * ile then return false end
	for _, k in Ra.inni do if k.gotowy and (k.x - x) ^ 2 + (k.y - y) ^ 2 < ile * ile then return false end end
	return true
end
Ra.daleko = daleko
local tdod = 0
function Ra.skaluj() for _, w in G.wrogowie do if w.bt and not w.tren then ustawMhp(w) end end tdod = 0 end
local function dokladka(dt)
	tdod -= dt
	if tdod > 0 then return end
	tdod = 2
	local n = Ra.ile - 1
	for i = #G.wrogowie, 1, -1 do
		local w = G.wrogowie[i]
		if w.dod and w.dod > n and not w.zly and daleko(w.x, w.y, 24) then slij("x", numer(w)) ID[w.id] = nil if w.dodOd then w.dodOd.dodM = nil end table.remove(G.wrogowie, i) end
	end
	if n < 1 then return end
	for i = 1, #G.wrogowie do
		local w = G.wrogowie[i]
		if w.bt and not w.bt.boss and not w.bt.stoi and not w.bezl and not w.dod and not w.tren and not w.dodM and w.hp > 0 then
			w.los = w.los or g:NextInteger(0, 9)
			if w.los < WIECEJ * n and daleko(w.dx, w.dy, 24) then
				local a = g:NextNumber(0, 6.28)
				local v = G.nowy(w.typ, w.dx + cos(a) * 1.9, w.dy + sin(a) * 1.9, w.mo)
				v.dod, v.dodOd, v.ukr, w.dodM = w.los // WIECEJ + 1, w, w.ukr, v
				ustawMhp(v)
			end
		end
	end
end

-- ---------- cel potwora ----------
-- na którego kota idzie: najbliższego, z małą premią dla tego, którego już goni
function Ra.cel(w)
	if Ra.ile < 2 then akt = kot return kot end
	local n, nd = kot, kot.hp > 0 and not Ka.odciety(w.x, w.y, kot.x, kot.y) and ((w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2) * (w.celK == kot and .7 or 1) or 1e9
	for _, k in Ra.inni do
		if k.gotowy and k.hp > 0 and zeg - k.ost < 2 and not Ka.odciety(w.x, w.y, k.x, k.y) then
			local d = ((w.x - k.x) ^ 2 + (w.y - k.y) ^ 2) * (w.celK == k and .7 or 1)
			if d < nd then n, nd = k, d end
		end
	end
	w.celK, akt = n, n
	return n
end
-- kod potworów widzi „kotka” przez to okienko: raz to mój kot, a raz kot innego gracza
Ra.KOT = setmetatable({}, { __index = function(_, k) if k == "wx" or k == "wy" then return Mz.ped(akt, k) end return akt[k] end, __newindex = function(_, k, v) akt[k] = v end })
function Ra.moj() akt = kot end
function Ra.kogo() return akt end -- prawdziwy kot, na którego patrzy właśnie liczony potwór
function Ra.boli(ile, dx, dy, sila, w, ef, moc)
	if w == NIKT then w = nil end
	if akt == kot then G.boli(ile, dx, dy, sila, w, ef, moc) return end
	local k = akt
	if k.niet > 0 or k.hp <= 0 then return end
	k.niet = .5
	table.insert(wych, { "b", ile, dx, dy, sila, w and w.id or 0, ef or false, moc or false, cel = k.id })
end
function Ra.zabierz(n) if akt == kot then return G.zabierz(n) end table.insert(wych, { "zl", n, cel = akt.id }) return n end
function Ra.moc() return 1 + MOC * (Ra.ile - 1) end
-- dźwięki i wstrząsy robione przez potwory słychać u wszystkich
function Ra.tu(x, y) tu = x and { x, y } or nil end
function Ra.dzwiek(n, a, b, d) G.dzwiek(n, a, b, d) if tu and razem() and Ra.gosp then slij("d", n, a or 1, b or 1, tu[1], tu[2]) end end
function Ra.wstrzas(v) G.wstrzas(v) if tu and razem() and Ra.gosp and v > 1.5 then slij("w", v, tu[1], tu[2]) end end
function Ra.krag(x, y, ro, dl, k) G.krag(x, y, ro, dl, k) if tu and razem() and Ra.gosp then slij("kr", x, y, ro, dl or .3, k or false) end end

-- ---------- zdarzenia o potworach ----------
local function opis(w) return { "n", numer(w), w.typ, w.x, w.y, w.mo or 1, w.mhp0 or w.mhp, w.hp / w.mhp, w.bezl == true, w.czeka == true, w.dx, w.dy, w.rot, w.zly == true, w.dod or 0, w.dodOd and w.dodOd.id or 0, El.kod(w) } end
-- liczba z wiadomości w dozwolonych granicach; wszystko inne (napis, brak, nie-liczba) daje d
local function lb(v, a, b, d) if type(v) ~= "number" or v ~= v then return d end return clamp(v, a, b) end
local PL = 170 -- dalej niż brzeg planszy nic nie stoi
local function zOpisu(e)
	local id, typ = e[2], e[3]
	if type(id) ~= "number" or type(typ) ~= "string" or ID[id] or not Be.T[typ] or #G.wrogowie > 260 then return end
	local x, y = lb(e[4], -PL, PL, 0), lb(e[5], -PL, PL, 0)
	local w = G.nowy(typ, x, y, lb(e[6], .1, 50, 1))
	w.x, w.y, w.dx, w.dy, w.rot = x, y, lb(e[11], -PL, PL, x), lb(e[12], -PL, PL, y), lb(e[13], -1e5, 1e5, 0)
	w.id, w.mhp, w.mhp0, w.bezl, w.zly = id, lb(e[7], 1, 1e8, 1), nil, e[9] == true or nil, e[14] == true
	w.hp = w.mhp ustawMhp(w)
	w.hp = w.mhp * lb(e[8], 0, 1, 1)
	El.zKodu(w, e[17]) -- ulepszony: obwódka, moce i imię; jego życie jest już w e[7]
	if e[10] == true then w.czeka, w.ukr = true, true end
	if w.hp <= 0 then w.umar = true end
	if type(e[15]) == "number" and e[15] > 0 then w.dod, w.dodOd = e[15], ID[e[16]] if w.dodOd then w.dodOd.dodM = w end end
	w.tx, w.ty, w.tz, w.tr, w.wx, w.wy, w.tod = w.x, w.y, 0, w.rot, 0, 0, zeg
	ID[id] = w
end
-- wszystko, co wie gospodarz, dla nowego gościa
local function calosc(cel, bez)
	table.insert(wych, { "czysc", cel = cel })
	for _, w in G.wrogowie do
		if w.bt then
			-- gość nie pokonał jeszcze bossa, który tu leży: wraca dla wszystkich
			if bez and w.bt.boss and w.hp <= 0 and not w.kona and G.czas() - (w.zgon or 0) > 12 then G.ozyw(w) w.czeka, w.ukr = true, true slij("o", numer(w), true) end
			local e = opis(w) e.cel = cel table.insert(wych, e)
		end
	end
	for _, e in Ka.stanMapy() do e.cel = cel table.insert(wych, e) end
	table.insert(wych, { "gotowe", cel = cel })
end
function Ra.padl(w)
	if not razem() or not w.id then return end
	if Ra.gosp then slij("z", w.id) else
		if (w.ws or 0) > 0 then slij("c", w.id, floor(w.ws), 0, 0) w.ws = 0 end
		slij("zab", w.id) w.zabT = zeg
	end
end
-- pierwsza faza bossa padła: decyduje gospodarz, gość tylko daje znać i czeka (wtedy false)
function Ra.faza(w)
	if not razem() or not w.id then return true end
	if Ra.gosp then slij("fz", w.id) return true end
	if zeg - (w.fzT or -9) > .3 then w.fzT = zeg slij("zab", w.id) end
	return false
end
function Ra.ozyl(w) if razem() and Ra.gosp and w.id then slij("o", w.id, w.czeka == true) end end
function Ra.znikl(w) if razem() and Ra.gosp and w.id then slij("x", w.id) end end
function Ra.cios(w, ile) if not Ra.gosp then w.ws = (w.ws or 0) + ile w.wsT = zeg end end
function Ra.stan(co, w, t) if razem() and w.id then if not Ra.gosp then slij(co, w.id, t or 0) end end end
function Ra.wejscie(w) if razem() and Ra.gosp then slij("wej", numer(w)) end end
function Ra.popros(w) if w.id then slij("bos", w.id) end end
function Ra.czar(id, kie, x, y) if razem() then slij("u", id, kie, x, y) end end

-- ataki gospodarza: nowe pociski, koła, fale, promienie i kałuże lecą do gości same, bez zmian w kodzie potworów
local function b_(v) if v == nil then return false end return v end
local function nowyA(co, q) nrA = nrA % 1000000 + 1 q.nw, q.konA = nrA, zeg + (q.uprz or 0) + q.dl - q.t zyje[co][nrA] = q return nrA end
-- klatka stojącego pocisku: pytamy kopię, bo funkcja bossa może sięgnąć po każde jego pole
local function mruga(p) if not p.stoi or not p.fr then return false end local q = table.clone(p) q.t = 1 local ok, f = pcall(p.fr, q) return ok and f == 1 end
-- atak skasowany przed czasem (rozbita pułapka, przerwany cios) znika też u gości; lecące pociski pomijamy, bo znikają u tego, kogo trafią
local function zniklo(co, l)
	local Z, m = zyje[co], nil
	if next(Z) == nil then return end
	for _, q in l do if q.nw then q.widA = zeg end end
	for n, q in Z do if q.widA ~= zeg then
		Z[n] = nil
		if zeg < q.konA - .3 then
			if not m or #m >= 20 then m = { "zn", co } table.insert(wych, m) end
			table.insert(m, n)
		end
	end end
end
local function ataki()
	zniklo("p", Be.poc) zniklo("s", Be.strefy) zniklo("r", Be.prom) zniklo("k", Be.kal) zniklo("cg", Be.cia)
	for _, p in Be.poc do if not p.wy then p.wy = true slij("p", p.typ, p.x, p.y, p.z, b_(p.vx), b_(p.vy), p.t, p.dl, b_(p.dmg), p.kto and p.kto.id or 0, b_(p.X0), b_(p.Y0), b_(p.X), b_(p.Y), b_(p.spad), b_(p.odb), b_(p.r), p.stoi == true, mruga(p), b_(p.ef), b_(p.goni), b_(p.wraca), b_(p.przez), p.stoi and nowyA("p", p) or false) end end
	for _, q in Be.strefy do if not q.wy then q.wy = true slij("s", q.x, q.y, q.ro, q.t, q.dl, q.dmg or 0, q.kto and q.kto.id or 0, b_(q.kolor), b_(q.ef), b_(q.ks), b_(q.rot), b_(q.luk or q.sz), b_(q.od), nowyA("s", q)) end end
	for _, q in Be.fale do if not q.wy then q.wy = true slij("f", q.x, q.y, q.r, q.ro, q.v, q.dmg or 0, q.kto and q.kto.id or 0, b_(q.ef), b_(q.kolor), b_(q.rot), b_(q.luk)) end end
	for _, q in Be.prom do if not q.wy then q.wy = true slij("r", q.x, q.y, q.a, q.da or 0, q.od, q.za, q.t, q.uprz, q.dl, q.sz, q.dmg or 0, q.kto and q.kto.id or 0, b_(q.ef), b_(q.ciag), b_(q.kol), nowyA("r", q)) end end
	for _, q in Be.kal do if not q.wy then q.wy = true slij("k", q.x, q.y, q.ro, q.t, q.dl, b_(q.dmg), b_(q.ef), b_(q.kolor), b_(q.moc), nowyA("k", q)) end end
	for _, q in Be.cia do if not q.wy then q.wy = true slij("cg", q.x, q.y, q.ro, q.sila, q.t, q.dl, q.kto and q.kto.id or 0, nowyA("cg", q)) end end
end
local PYL = { PAL.skala, PAL.kanalj, PAL.latarnia }
local function bum(x, y, ro) return function(X, Y) for _ = 1, clamp(floor(ro * 6), 3, 26) do G.kostka(X + g:NextNumber(-1, 1) * ro * .7, Y + g:NextNumber(-1, 1) * ro * .7, .2, PYL[g:NextInteger(1, 3)], 5) end end end
-- z sieci bierze się tylko to, co zna gra: inaczej zepsuta wiadomość wywaliłaby rysowanie kilka klatek później
local POCISKI = { kamyk = true, ser = true, kleks = true, auto = true, kosc = true, bandaz = true, trumna = true, elrzep = true,
	kgruda = true, kcegla = true, kwozek = true, gbanka = true, rszczur = true, bkosc = true, bolej = true, worek = true, zlomek = true, rpokrywa = true, rkostka = true, bciezar = true, bogniwo = true, rkosc = true, rkosc1 = true, rkosc2 = true, rkosc3 = true, rkosc4 = true, rkosc5 = true, rkosc6 = true, rgazeta = true, rsmuga = true, rreflektor = true, rsmiec = true, mauto = true,
	ckcz1 = true, ckcz2 = true, ckcz3 = true, ckcz4 = true, ckrekaw = true, ckslup = true, ckplyta = true, froko = true, frszar = true, frdziura = true, frkolce = true, frtrz = true, frtru = true, frtro = true, rxczaszka = true, rxzebro = true, rxbursz = true, rxbryla = true, rxslad0 = true, rxslad1 = true, rxslad2 = true, rxslad3 = true, rxslad4 = true, rxslad5 = true, rxslad6 = true, rxslad7 = true } -- bossowie muzeum
for _, l in { require(script.Parent.Kanaly).POC, require(script.Parent.Las).POC, require(script.Parent.Rex2).POC } do for n in l do POCISKI[n] = true end end
local LADY = require(script.Parent.Las).POC
local function ef_(v) return type(v) == "string" and Ef.T[v] and v or nil end
local function kol_(v) return type(v) == "number" and v >= 0 and v < 2 ^ 32 and v % 1 == 0 and v or nil end
local function kto_(id) return ID[id] or NIKT end
local function xy(v) return lb(v, -PL, PL, 0) end
local function ciszej(x, y) return clamp(1.15 - sqrt((kot.x - x) ^ 2 + (kot.y - y) ^ 2) / 24, 0, 1) end

local ZD = {}
-- od gospodarza
function ZD.czysc() table.clear(G.wrogowie) table.clear(ID) Be.czysc() end
ZD.n = zOpisu
function ZD.gotowe() Ra.czeka = nil end
function ZD.z(e) local w = ID[e[2]] if w and not w.umar then w.hp = 0 G.smierc(w) end end
function ZD.fz(e) local w = ID[e[2]] if w and w.bt.druga and not w.umar then G.przemien(w, true) end end
function ZD.o(e) local w = ID[e[2]] if w then G.ozyw(w) w.tx, w.ty, w.tz = w.dx, w.dy, 0 St.czysc(w) if e[3] then w.czeka, w.ukr = true, true end end end
function ZD.x(e) local w = ID[e[2]] if not w then return end ID[e[2]] = nil if w.hp > 0 then w.hp, w.umar, w.bezl, w.t = 0, true, true, 0 bum(w.x, w.y, .8)(w.x, w.y) end end
function ZD.p(e)
	if not POCISKI[e[2]] or #Be.poc > 300 then return end
	local p = { wy = true, typ = e[2], x = xy(e[3]), y = xy(e[4]), z = lb(e[5], -5, 40, 1), vx = lb(e[6], -60, 60), vy = lb(e[7], -60, 60), t = lb(e[8], -5, 60, 0), dl = lb(e[9], .05, 60, 1), dmg = lb(e[10], 0, 1e5, 0), kto = kto_(e[11]), X0 = lb(e[12], -PL, PL), Y0 = lb(e[13], -PL, PL), X = lb(e[14], -PL, PL), Y = lb(e[15], -PL, PL), spad = lb(e[16], 0, 60), odb = e[17] == true or type(e[17]) == "number" or nil, r = lb(e[18], .1, 8), stoi = e[19] == true or nil, ef = ef_(e[21]), goni = lb(e[22], 0, 2000), wraca = e[23] and true or nil, przez = e[24] and true or nil, nw = lb(e[25], 0, 1e6) }
	-- lot łukiem potrzebuje obu końców, a zwykły prędkości i promienia
	if p.odb then p.X0 = nil end
	if p.X0 then if not (p.Y0 and p.X and p.Y) then return end elseif not p.stoi then p.vx, p.vy = p.vx or 0, p.vy or 0 end
	if p.odb then p.r = p.r or 1 end
	if p.stoi then local dr = e[20] p[LADY[p.typ] and "frZ" or "fr"] = function(q) return q.t > 1.5 and 2 or dr and q.t % .3 < .2 and 1 or 0 end end -- frZ = zapasowa klatka: kraina może mieć własną
	table.insert(Be.poc, p)
end
function ZD.s(e)
	if #Be.strefy >= 200 then return end
	local x, y, ro, ks = xy(e[2]), xy(e[3]), lb(e[4], .2, 60, 2), (e[11] == "st" or e[11] == "pas") and e[11] or nil
	table.insert(Be.strefy, { wy = true, x = x, y = y, ro = ro, t = lb(e[5], 0, 20, 0), dl = lb(e[6], .05, 20, 1), dmg = lb(e[7], 0, 1e5, 0), kto = kto_(e[8]), kolor = kol_(e[9]), ef = ef_(e[10]), ks = ks, rot = ks and lb(e[12], -1e5, 1e5, 0), luk = ks == "st" and lb(e[13], .1, 180, 30) or nil, sz = ks == "pas" and lb(e[13], .1, 30, 1) or nil, od = ks and lb(e[14], 0, 60, 0), nw = lb(e[15], 0, 1e6), f = bum(x, y, min(3, ro)) })
end
function ZD.f(e)
	if #Be.fale >= 60 then return end
	local rot = lb(e[11], -1e5, 1e5)
	table.insert(Be.fale, { wy = true, x = xy(e[2]), y = xy(e[3]), r = lb(e[4], 0, 60, 1), ro = lb(e[5], .5, 60, 8), v = lb(e[6], .5, 60, 9), dmg = lb(e[7], 0, 1e5, 0), kto = kto_(e[8]), ef = ef_(e[9]), kolor = kol_(e[10]), rot = rot, luk = rot and lb(e[12], 1, 180) })
end
function ZD.r(e)
	if #Be.prom >= 60 then return end
	table.insert(Be.prom, { wy = true, x = xy(e[2]), y = xy(e[3]), a = lb(e[4], -1e4, 1e4, 0), da = lb(e[5], -20, 20, 0), od = lb(e[6], 0, 40, 0), za = lb(e[7], 0, 40, 10), dz = lb(e[7], 0, 40, 10), t = lb(e[8], 0, 60, 0), uprz = lb(e[9], 0, 20, .8), dl = lb(e[10], .05, 60, 1), sz = lb(e[11], .1, 10, .7), dmg = lb(e[12], 0, 1e5, 0), kto = kto_(e[13]), ef = ef_(e[14]), ciag = lb(e[15], 0, 30), kol = lb(e[16], 1, 3), nw = lb(e[17], 0, 1e6) })
end
function ZD.k(e) if #Be.kal < 120 then table.insert(Be.kal, { wy = true, x = xy(e[2]), y = xy(e[3]), ro = lb(e[4], .3, 30, 1.5), t = lb(e[5], 0, 60, 0), dl = lb(e[6], .1, 60, 3), dmg = lb(e[7], 0, 1e5), ef = ef_(e[8]), kolor = kol_(e[9]), moc = lb(e[10], .1, 50), nw = lb(e[11], 0, 1e6) }) end end
function ZD.cg(e) if #Be.cia < 40 then table.insert(Be.cia, { wy = true, x = xy(e[2]), y = xy(e[3]), ro = lb(e[4], .5, 40, 5), sila = lb(e[5], -14, 14, 0), t = lb(e[6], 0, 30, 0), dl = lb(e[7], .05, 30, 1), kto = kto_(e[8]), nw = lb(e[9], 0, 1e6) }) end end
function ZD.zn(e)
	local l = e[2] == "p" and Be.poc or e[2] == "s" and Be.strefy or e[2] == "r" and Be.prom or e[2] == "k" and Be.kal or e[2] == "cg" and Be.cia
	if not l or Ra.gosp then return end
	for i = #l, 1, -1 do local n = l[i].nw if n and table.find(e, n, 3) then table.remove(l, i) end end
end
function ZD.wej(e) local w = ID[e[2]] if w and w.hp > 0 then Ka.wejscie(w) end end
function ZD.b(e) local w = ID[e[6]] G.boli(min(lb(e[2], 0, 1e5, 1), kot.mhp * .8), lb(e[3], -1, 1, 0), lb(e[4], -1, 1, 0), lb(e[5], 0, 24, 0), w, ef_(e[7]), lb(e[8], .1, 50)) end -- jeden cios nigdy nie zabija od razu
function ZD.zl(e) G.zabierz(floor(lb(e[2], 0, 20, 0))) end
function ZD.d(e) local v = ciszej(xy(e[5]), xy(e[6])) if v > .05 and type(e[2]) == "string" then G.dzwiek(e[2], lb(e[3], 0, 3, 1) * v, lb(e[4], .2, 4, 1)) end end
function ZD.w(e) G.wstrzas(lb(e[2], 0, 14, 0) * ciszej(xy(e[3]), xy(e[4]))) end
function ZD.kr(e) G.krag(xy(e[2]), xy(e[3]), lb(e[4], .2, 40, 2), lb(e[5], .05, 3, .3), kol_(e[6])) end
-- od gościa
local function dla(e) local w = ID[e[2]] return w and w.hp > 0 and w or nil end
function ZD.c(e)
	local w = dla(e)
	if not w or w.czeka or G.trwaPrzemiana(w) then return end
	w.hp -= lb(e[3], 0, 1e7, 0) w.kx += lb(e[4], -30, 30, 0) w.ky += lb(e[5], -30, 30, 0)
	w.zly, w.pasek, w.bl = true, 4, .1
	if w.hp <= 0 then w.hp = 0 G.smierc(w) end
end
function ZD.zab(e) local w = dla(e) if w and not w.czeka and not G.trwaPrzemiana(w) then w.hp = 0 G.smierc(w) end end
function ZD.lod(e) local w = dla(e) if w then St.zewn(w, "lod", lb(e[3], 0, 6, 1)) end end
function ZD.stun(e) local w = dla(e) if w then St.zewn(w, "stun", lb(e[3], 0, 3, 1)) end end
function ZD.wam(e) local w = dla(e) if w and w.el then El.ssie(w) end end -- wampir ugryzł gościa: jego życie leczy gospodarz
function ZD.roz(e) local w = dla(e) if w then w.lod, w.rz, w.nieL = nil, nil, 4 end end
function ZD.bos(e) local w = dla(e) if w and w.czeka then Ra.wejscie(w) Ka.wejscie(w) end end
function ZD.daj(e, od) calosc(od, e[2] == true) end
-- od każdego
function ZD.pok(e) Ka.zdalnie("pok", e[2]) end
function ZD.mur(e) Ka.zdalnie("mur", e[2]) end
function ZD.zeg(e, od) if od == Ra.idGosp then require(script.Parent.Odnowa).zdalnie(e[2], e[3]) end end -- za ile kraina zaczyna się od nowa
-- strzeżone skrzynie i ołtarzyki: sk = gospodarz mówi, co się dzieje, skp = gość prosi o fale
function ZD.sk(e) require(script.Parent.Skarby).zdalnie(e) end
ZD.skp = ZD.sk
function ZD.u(e, od)
	local k = Ra.inni[od]
	if not k or type(e[2]) ~= "string" or not (Um.L[e[2]] or e[2] == "_luk" or e[2] == "_dwie" or e[2] == "_roz") then return end
	if not k.Cz then
		-- drugi egzemplarz modułu z czarami tylko dla tego kota: te same obrazki, żadnych obrażeń
		local m = script.Parent.Czary:Clone() m.Name = "Czary_kota" m.Parent = script.Parent k.CzM = m
		local C = require(m)
		C.start({ obcy = true, kot = k, wrogowie = G.wrogowie, zran = function() end, kostka = G.kostka, dzwiek = function(n, a, b) local v = ciszej(k.x, k.y) * .55 if v > .05 then G.dzwiek(n, (a or 1) * v, b) end end,
			zajete = G.zajete, wysokie = G.wysokie, wolne = G.wolne, kat = G.kat, kier = G.kier, cel = function() return k.cel end, napis = function() end, krag = G.kragR, wstrzas = function() end })
		k.Cz = C
	end
	k.Cz.rzuc(e[2], lb(e[3], -1e5, 1e5, 0), lb(e[4], -PL, PL, k.x), lb(e[5], -PL, PL, k.y))
end
function Ra.przyszlo(co, a, b, d)
	if co == "pokoj" then pokoj(a, b, d)
	elseif co == "ziarno" then if type(a) == "string" and type(b) == "number" then zia[a] = { b, type(d) == "number" and d or 0 } end
	elseif co == "zd" then
		if not Ra.inni[a] then return end
		for _, e in b do
			local f = ZD[e[1]]
			-- zepsuta wiadomość jednego gracza nie może zatrzymać gry drugiego
			if f then local ok, bl = xpcall(f, debug.traceback, e, a) if not ok then if Ra.scisle then error(e[1] .. " " .. bl, 0) end warn("Razem:", e[1], bl) end end
		end
	elseif co == "gdzie" then
		table.clear(Ma.koty)
		for _, q in a do if q.id ~= G.ja and Ma.KRAJ[Ma.kraj(q.m)] or q.id ~= G.ja and q.m == "proba" then table.insert(Ma.koty, { id = q.id, n = q.n, m = q.m, lv = q.lv, kol = Ra.inni[q.id] and Ra.inni[q.id].kol or R.PAP }) end end
		Ma.wersja = (Ma.wersja or 0) + 1
	elseif co == "wyglad" then local k = Ra.inni[a] if k then ubierz(k, b) k.lvl = d or 1 end end
end

-- ---------- klatki: ruch kotów i potworów ----------
local ANIM = { "stoi", "idzie", "tnie", "zryw", "skill", "czyta", "pada" }
local STAN = { "stoi", "idzie", "bije", "sklad", "gryzie", "mierzy", "skok", "ryczy", "szarza", "celuje", "oglusz", "ziemia", "rzuca", "leci", "wychodzi", "wola", "tupie", "szczeka", "ser", "rzut", "promien", "pikuje", "piasek", "ogon", "nalot", "deszcz", "wchodzi", "pod", "scena",
	"kdrap", "kwchodzi", "kkrety", "kwychodzi", "kkopie", "kbeczka", "kzgasla", "koglusz", "kstrop", "klampa", "kwozek", -- Gnaw
	"ghop", "gplask", "gjojo", "ggulp", "gsplit", "gplacek", "gpluj", "gwdech", "gbanki", "gpaczki", -- Big Gloop
	"rwidel", "rplaszcz", "rcel", "rjazda", "roglusz", "rser", "rstos", "rlapka", -- Król Szczurów
	"bgryz", "bszarpie", "bziaje", "blancuch", "baport", "bbieg", "bchrup", "botrzep", "bsmycz", "buwiaz", -- Brutus
	"ckskok", "ckskokd", "ckduel", "ckgora", "ckblok", "ckkontra", "ckdosiad", "ckkon", "ckrozpad", "cklata", "ckskl", "frhak", "frklask", "frbicz", "frklatwa", "frszar", "frspi", "frstoj", "frrzeki", "frbiegt", "frtrumna", "frpedzi", -- Sir Clanks i Purramses
	"rxlapki", "rxwola", "rxpluje", "rxklej", "rxglowa", "rxbezg", "rxosc", "rxsterta", "r2zadlo", "r2wbity", "r2szczyp", "r2meteor", "r2oddech", "r2ksylo", "r2waz", -- T-Rex w obu postaciach
	"rplecy", "rkosci", "rswiatla", "rwryty", "rgazety", "rpokrywy", "rprasy", "mwahadlo", "morbit", "mwir", "mpole", "mrzut" } -- Don Racco i Magnus
for _, s in require(script.Parent.Las).STANY do table.insert(STAN, s) end
local NA, NS = {}, {}
for i, n in ANIM do NA[n] = i end
for i, n in STAN do NS[n] = i end
local function u8(b, i, v) buffer.writeu8(b, i, clamp(floor(v + .5), 0, 255)) end
local function i16(b, i, v) buffer.writei16(b, i, clamp(floor(v + .5), -32000, 32000)) end
local function mojaKlatka()
	local b = buffer.create(20)
	buffer.writeu8(b, 0, 1)
	i16(b, 1, kot.x * 200) i16(b, 3, kot.y * 200)
	u8(b, 5, kot.zz * 25) u8(b, 6, kot.rotp % 360 / 360 * 255) u8(b, 7, (kot.cel or kot.rotp) % 360 / 360 * 255)
	buffer.writeu8(b, 8, NA[kot.anim] or 1) u8(b, 9, kot.nrc) u8(b, 10, kot.t * 50)
	u8(b, 11, kot.hp > 0 and max(1, kot.hp / kot.mhp * 255) or 0) u8(b, 12, max(kot.niet, kot.scena and 1 or 0) * 20)
	buffer.writeu8(b, 13, (kot.blok and 1 or 0) + (kot.scena and kot.scena.ukr and 2 or 0) + ((kot.bl or 0) > 0 and 4 or 0))
	u8(b, 14, kot.vx * 6 + 128) u8(b, 15, kot.vy * 6 + 128) buffer.writeu16(b, 16, min(65535, kot.lvl))
	buffer.writeu8(b, 18, Ef.glowny()) -- co mu dolega: płonie, zamarzł...
	return b
end
local function klatkaKota(k, b)
	if buffer.len(b) < 18 then return end
	local x, y = buffer.readi16(b, 1) / 200, buffer.readi16(b, 3) / 200
	if not k.gotowy or (k.x - x) ^ 2 + (k.y - y) ^ 2 > 64 then k.x, k.y = x, y end
	k.tx, k.ty, k.tz = x, y, buffer.readu8(b, 5) / 25
	k.trp, k.cel = buffer.readu8(b, 6) / 255 * 360, buffer.readu8(b, 7) / 255 * 360
	local an, nrc, t = ANIM[buffer.readu8(b, 8)] or "stoi", buffer.readu8(b, 9), buffer.readu8(b, 10) / 50
	-- czar zaczyna się osobną wiadomością, dlatego sama nazwa „skill” bez niego to zwykłe stanie
	if an == "skill" and not (k.Cz and k.anim == "skill") then an = "stoi" end
	if an ~= k.anim or an == "tnie" and (nrc ~= k.nrc or t < k.t - .2) then
		if not (k.anim == "skill" and an == "stoi" and k.t < .25) then
			if an == "tnie" then G.dzwiek("ciecie" .. clamp(nrc, 1, 3), ciszej(x, y) * .5) end
			k.anim, k.t = an, t
		end
	end
	k.nrc = clamp(nrc, 1, #K.CIOSY)
	local hp = buffer.readu8(b, 11) / 255
	if hp <= 0 and k.hp > 0 then k.puf = nil end
	if hp > 0 and k.hp <= 0 then k.st = K.nowy() k.x, k.y = x, y end
	k.hp = hp
	k.niet = max(k.niet > .3 and k.niet or 0, buffer.readu8(b, 12) / 20)
	local f = buffer.readu8(b, 13)
	k.blok, k.ukr = f % 2 == 1, f // 2 % 2 == 1
	if f // 4 % 2 == 1 then k.bl = .1 end
	k.vx, k.vy, k.lvl = (buffer.readu8(b, 14) - 128) / 6, (buffer.readu8(b, 15) - 128) / 6, buffer.readu16(b, 16)
	k.ef = buffer.len(b) > 18 and buffer.readu8(b, 18) or 0
	k.ost, k.gotowy = zeg, true
end
local function klatkiPotworow()
	local l = {}
	for _, w in G.wrogowie do
		if w.bt and w.hp > 0 and not w.czeka then
			local blisko = w.zly
			if not blisko then for _, k in Ra.inni do if k.gotowy and (w.x - k.x) ^ 2 + (w.y - k.y) ^ 2 < 900 then blisko = true break end end end
			if blisko then
				-- nieruchomy potwór idzie w paczkę raz na sekundę
				local s = floor(w.x * 20) * 7919 + floor(w.y * 20) * 104729 + floor(w.rot / 6) * 31 + (NS[w.stan] or 1) + w.hp * 3 + (w.lod and .5 or 0) + (w.stun and .25 or 0) + floor(w.z * 10) * 17
				if s ~= w.syg or zeg - (w.sygT or -9) > 1 then w.syg, w.sygT = s, zeg table.insert(l, w) end
			end
		end
	end
	for i0 = 0, (#l - 1) // 55 do
		local n = min(55, #l - i0 * 55)
		local b = buffer.create(2 + n * 17)
		buffer.writeu8(b, 0, 2) buffer.writeu8(b, 1, n)
		for i = 1, n do
			local w = l[i0 * 55 + i]
			local q = 2 + (i - 1) * 17
			buffer.writeu16(b, q, numer(w)) i16(b, q + 2, w.x * 200) i16(b, q + 4, w.y * 200)
			u8(b, q + 6, w.z * 20) u8(b, q + 7, w.rot % 360 / 360 * 255) buffer.writeu8(b, q + 8, (NS[w.stan] or 1) % 256) u8(b, q + 9, w.t * 40)
			buffer.writeu16(b, q + 10, clamp(floor(w.hp / w.mhp * 65535), 1, 65535))
			buffer.writeu8(b, q + 12, (w.pod and 1 or 0) + (w.bez and 2 or 0) + (w.bum and 4 or 0) + (w.lod and 8 or 0) + (w.stun and 16 or 0) + (w.zly and 32 or 0) + ((w.drzy or 0) > 0 and 64 or 0) + (w.tar and 128 or 0))
			u8(b, q + 13, (w.gl or 0) * 255) buffer.writeu8(b, q + 14, w.fazaB or 1) u8(b, q + 15, w.faza % 8 * 31) buffer.writeu8(b, q + 16, (NS[w.stan] or 1) // 256) -- krainy mają razem ponad 170 stanów, jeden bajt mógłby nie wystarczyć
		end
		N.klatka(b)
	end
end
local function klatkaPotworow(b)
	local n = buffer.readu8(b, 1)
	if Ra.gosp or buffer.len(b) < 2 + n * 17 then return end
	for i = 1, n do
		local q = 2 + (i - 1) * 17
		local w = ID[buffer.readu16(b, q)]
		if not w or w.umar or Sc.kto() == w then continue end
		local x, y = buffer.readi16(b, q + 2) / 200, buffer.readi16(b, q + 4) / 200
		local od = zeg - (w.tod or -9)
		if (w.x - x) ^ 2 + (w.y - y) ^ 2 > 49 or od > 1.5 then w.x, w.y, w.wx, w.wy = x, y, 0, 0
		else local d = max(.05, od) w.wx, w.wy = clamp((x - w.tx) / d, -20, 20), clamp((y - w.ty) / d, -20, 20) end
		w.tx, w.ty, w.tz, w.tod = x, y, buffer.readu8(b, q + 6) / 20, zeg
		w.tr = buffer.readu8(b, q + 7) / 255 * 360
		local s, t = STAN[buffer.readu8(b, q + 8) + 256 * buffer.readu8(b, q + 16)] or "stoi", buffer.readu8(b, q + 9) / 40
			local dlugo = t > 6.3 -- licznik kończy się na 6,4 s: dłuższy stan goście odliczają sami
		if s ~= w.stan then if w.stan == "skok" and s == "stoi" then w.lad = 0 end w.stan, w.t = s, t elseif abs(w.t - t) > .2 and not (dlugo and w.t > 6) then w.t = t end
		-- moje ciosy są już odjęte, a gospodarz dopiero się o nich dowie: życie w górę dopiero po chwili bez ciosów
		local hp = buffer.readu16(b, q + 10) / 65535 * w.mhp
		if hp < w.hp then if w.hp - hp > w.mhp * .002 then w.pasek = max(w.pasek, 3) end w.hp = hp elseif zeg - (w.wsT or -9) > .6 then w.hp = hp end
		local f = buffer.readu8(b, q + 12)
		if f // 32 % 2 == 1 and not w.zly and not w.bt.boss then w.uw = G.czas() end -- zauważył kogoś: wykrzyknik
		w.pod, w.bez, w.bum, w.zly, w.tar = f % 2 == 1 or nil, f // 2 % 2 == 1 or nil, f // 4 % 2 == 1 or nil, f // 32 % 2 == 1, f // 128 % 2 == 1
		if f // 64 % 2 == 1 then w.drzy = .3 end
		if f // 8 % 2 == 1 then if not w.nieL then if w.lod then w.lod = max(w.lod, .4) else St.zewn(w, "lod", .4) end end end
		if f // 16 % 2 == 1 and not w.nieB then w.stun = max(w.stun or 0, .3) end
		w.gl, w.fazaB = buffer.readu8(b, q + 13) / 255, buffer.readu8(b, q + 14)
		if w.gl < .02 then w.gl = nil end
	end
end
function Ra.klatka(od, b)
	local k = Ra.inni[od]
	if not k or typeof(b) ~= "buffer" or buffer.len(b) < 2 then return end
	local co = buffer.readu8(b, 0)
	if co == 1 then klatkaKota(k, b) elseif co == 2 and od == Ra.idGosp then klatkaPotworow(b) end
end
-- potwór u gościa: nic nie decyduje, płynnie dogania to, co przysłał gospodarz
function Ra.kukla(w, dt)
	if w.hp <= 0 then w.t += dt return end
	w.bl, w.pasek = max(0, w.bl - dt), max(0, w.pasek - dt)
	if w.drzy then w.drzy = max(0, w.drzy - dt) end
	if w.czeka or Sc.kto() == w or G.trwaPrzemiana(w) then return end
	if St.krok(w, dt) == 0 then return end
	if not w.tx then return end
	w.lad = (w.lad or 9) + dt
	if w.bt.skok then w.t = max(0, w.t - dt) else w.t += dt end
	local od = min(zeg - w.tod, .16)
	local X, Y = w.tx + w.wx * od, w.ty + w.wy * od
	local e = 1 - exp(-15 * dt)
	local dx, dy = (X - w.x) * e, (Y - w.y) * e
	w.x += dx w.y += dy w.z += (w.tz - w.z) * (1 - exp(-22 * dt))
	w.faza += sqrt(dx * dx + dy * dy) * 2.1
	w.rot += ((w.tr - w.rot + 180) % 360 - 180) * (1 - exp(-16 * dt))
end

-- ---------- wysyłanie ----------
local tk, tw, tz, tl, osW = 0, 0, 0, 0, ""
local function ciosyGoscia()
	for _, w in G.wrogowie do
		if w.id and w.hp > 0 then
			local s = floor(w.ws or 0)
			if s > 0 or abs(w.kx) + abs(w.ky) > .3 then slij("c", w.id, s, floor(w.kx * 10) / 10, floor(w.ky * 10) / 10) w.ws = (w.ws or 0) - s end
			w.kx, w.ky = 0, 0
		end
	end
end
local function oproznij()
	if #wych < 1 then return end
	-- ta sama paczka idzie do wszystkich; wiadomości do jednego gracza osobno, w swojej kolejności
	local gl, cele = {}, {}
	local l = wych wych = {}
	for _, e in l do
		local t = gl
		if e.cel then t = cele[e.cel] or {} cele[e.cel] = t e.cel = nil end
		table.insert(t, e)
	end
	for cel, t in cele do for i = 1, #t, 80 do N.zd(table.move(t, i, min(#t, i + 79), 1, {}), cel) end end
	for i = 1, #gl, 80 do N.zd(table.move(gl, i, min(#gl, i + 79), 1, {}), nil) end
end
function Ra.krok(dt)
	if not N then return end
	zeg += dt
	if Ra.czeka then
		Ra.czeka -= dt
		if not Ra.gosp and razem() then Ra.pros = (Ra.pros or 0) - dt if Ra.pros <= 0 then Ra.pros = 1.5 slij("daj", Ka.bezBossa()) end end
		if Ra.czeka <= 0 then Ra.czeka = nil end
	end
	for _, k in Ra.inni do Ra.krokKota(k, dt) end
	if Ra.gosp and not Ra.czeka then dokladka(dt) end
	if not razem() then table.clear(wych) return end
	tk += dt tw += dt tz += dt tl += dt
	if tk > 1 / 15 then tk = min(tk - 1 / 15, .05) N.klatka(mojaKlatka()) end
	if Ra.gosp then
		for _, w in G.wrogowie do if w.bt and not w.id then ustawMhp(w) table.insert(wych, opis(w)) end end
		ataki()
		if tw > 1 / 12 then tw = min(tw - 1 / 12, .05) klatkiPotworow() end
	end
	if tz > .05 then tz = 0 if not Ra.gosp then ciosyGoscia() end oproznij() end
	if tl > 1 then
		tl = 0
		local w = wygladIds()
		local s = "" for _, n in { "prawa", "lewa", "helm", "zbroja", "spodnie", "rece", "buty", "amulet" } do s ..= (w[n] or "-") .. " " end
		if osW ~= "" and s ~= osW then N.wyglad(w, kot.lvl) end
		osW = s
	end
end

-- ---------- koty innych graczy ----------
function Ra.krokKota(k, dt)
	if not k.gotowy then return end
	k.t += dt k.niet = max(0, k.niet - dt) k.bl = max(0, (k.bl or 0) - dt)
	local od = min(zeg - k.ost, .14)
	local e = 1 - exp(-14 * dt)
	local px, py = k.x, k.y
	local vx, vy = k.vx, k.vy
	if k.anim == "skill" and k.Cz then
		-- czar prowadzi pozę i wysokość, a miejsce i tak przychodzi od gracza
		local s = k.Cz.ruch(dt)
		k.x, k.y, k.vx, k.vy = px, py, vx, vy
		if not s then k.anim, k.t, k.zz = "stoi", 0, 0 end
	end
	if k.Cz then k.Cz.krok(dt) end
	k.x += (k.tx + vx * od - k.x) * e k.y += (k.ty + vy * od - k.y) * e
	if k.anim ~= "skill" then k.zz += (k.tz - k.zz) * (1 - exp(-22 * dt)) end
	if k.hp <= 0 then
		if k.anim ~= "pada" then k.anim, k.t = "pada", 0 end
		K.krok(k.st, dt, { v = 0, skret = 0, przysp = 0, glowa = 0, pada = k.t })
		if k.t > 1.45 and not k.puf then k.puf = true for _ = 1, 20 do G.kostka(k.x, k.y, .8, ({ k.wyglad.fut.a, k.wyglad.stroj.t, k.wyglad.fut.b })[g:NextInteger(1, 3)], 6) end end
		return
	end
	local rp = k.anim == "skill" and k.cel or k.trp or k.rotp
	local ob = ((rp - k.rotp + 180) % 360 - 180) * (1 - exp(-((k.anim == "tnie" or k.anim == "skill" or k.anim == "zryw") and 34 or 18) * dt))
	k.rotp += ob k.rot = k.rotp
	local pr = sqrt(vx * vx + vy * vy)
	-- jak trzyma broń: ciężką na ramieniu, kuszę i armatkę przed sobą, talizman w lewej łapie
	local pr_, le_ = k.wyglad.prawa, k.wyglad.lewa
	k.dlugi = pr_ ~= nil and pr_.dwu == true and pr_.typ == "miecz"
	local inf = { dlugi = k.dlugi, trz = pr_ and pr_.trz or le_ and le_.para == "rozdzka" and "fokus" or nil, v = k.anim == "zryw" and 1 or min(1, pr / 8), skret = clamp(ob / max(dt, .001), -400, 400), przysp = 0, glowa = 0, cios = k.anim == "tnie" and k.nrc or nil, tc = k.t, rol = k.anim == "zryw" and min(1, k.t / .44) or nil, blok = k.blok, mruga = zeg % 3.4 < .13 }
	if k.anim == "skill" and k.Cz then k.Cz.poza(inf) end
	K.krok(k.st, dt, inf)
end
local cGAS, cGAJ = c(PAL.szary), c(PAL.pustka)
local cSIL, cTL, cRAM = c(PAL.rudy), c(PAL.czerc), c(PAL.zielj)
-- L = lista duszków głównej pętli
local nkl = 0
function Ra.duszki(L, ekran, dodaj, duszek, szes)
	nkl += 1
	for _, k in Ra.inni do
		if k.gotowy and zeg - k.ost < 4 then
			local X, Y = ekran(k.x, k.y)
			if k.Cz then k.Cz.duszki(dodaj, duszek, szes) end
			if not k.ukr and (k.hp > 0 or k.t < 1.5) and X > O.cx - 60 and X < O.cx + O.FW + 60 and Y > O.cy - 40 and Y < O.cy + O.FH + 90 then
				-- obrazek kota to najdroższa rzecz w klatce, więc cudze koty rysują się na nowo co drugą klatkę, na zmianę (ruszają się dalej w każdej)
				if not k.s or (nkl + k.masc) % 2 == 0 then k.s = K.rysuj(k.st, k.rotp, k.wyglad) end
				local s = k.s
				if s then table.insert(L, { s, X, Y, k.zz, k.bl > 0 and 1, cSIL, (k.ef or 0) > 0 and Ef.ton(k.ef) or nil }) end
				if k.anim == "tnie" then
					local C, x = K.CIOSY[k.nrc], k.t
					if not C.moc and x > C.z and x < C.s + .13 and k.st.p.ostrze then local q = R.luk(k.rotp + C.a0, k.rotp + k.st.p.ostrze, .82, max(0, (x - C.s) / .13), k.dlugi and 1.28 or 1, Rz.smuga(k.wyglad.prawa)) if q then table.insert(L, { q, X, Y + 1, 0 }) end end
				elseif k.anim == "skill" and k.Cz then local q = k.Cz.wstega(k.dlugi and 1.28 or 1, Rz.smuga(k.wyglad.prawa)) if q then table.insert(L, { q, X, Y + 1, 0 }) end end
			end
		end
	end
end
function Ra.podloga(ekran, duszek) for _, k in Ra.inni do if k.Cz then k.Cz.podloga(ekran, duszek) end end end
function Ra.gora(ekran) for _, k in Ra.inni do if k.Cz then k.Cz.gora(ekran) end end end
local function pasek(x, y, w, f)
	O.pkt(x - 1, y - 1, w + 2, 6, R.INK) O.pkt(x, y, w, 4, cTL)
	if f > 0 then O.pkt(x, y, max(1, floor(w * f)), 4, f > .35 and cRAM or c(PAL.czerj)) end
end
-- imię i życie nad głową; gdy kot jest poza ekranem, strzałka przy brzegu pokazuje, gdzie go szukać
function Ra.napisy(ekran, gora)
	for _, k in Ra.inni do
		if k.gotowy and zeg - k.ost < 4 and not k.ukr then
			local X, Y = ekran(k.x, k.y)
			X -= O.cx Y -= O.cy
			if X > 8 and X < O.FW - 8 and Y > 30 and Y < O.FH + 30 then
				if k.hp > 0 then O.napis(k.n:upper():sub(1, 14), X, Y - 96 - floor(k.zz * R.KZ), k.kol, 2) pasek(X - 17, Y - 76 - floor(k.zz * R.KZ), 34, k.hp) end
			else
				local sx, sy = O.FW / 2, O.FH / 2
				local dx, dy = X - sx, Y - 24 - sy
				local m = min((sx - 26) / max(1, abs(dx)), (sy - 60) / max(1, abs(dy)))
				local x, y = floor(sx + dx * m), floor(sy + dy * m)
				O.pkt(x - 7, y - 7, 14, 14, R.INK) O.pkt(x - 5, y - 5, 10, 10, k.kol)
				local d = sqrt(dx * dx + dy * dy)
				O.pkt(floor(x + dx / d * 12) - 4, floor(y + dy / d * 12) - 4, 8, 8, R.INK) O.pkt(floor(x + dx / d * 12) - 2, floor(y + dy / d * 12) - 2, 4, 4, k.kol)
				O.napis(k.n:upper():sub(1, 12), clamp(x, 44, O.FW - 44), y + (y > O.FH / 2 and -24 or 10), R.PAP, 1)
			end
		end
	end
end
-- lista drużyny pod złotem
function Ra.lista(x, y)
	local i = 0
	for _, k in Ra.inni do
		if k.gotowy then
			-- poziom, imię i życie; leżący kot ma pusty pasek i przygaszone imię
			O.napis(`{k.lvl} {k.n:upper():sub(1, 12)}`, x, y + i * 32, k.hp > 0 and k.kol or cGAS, 2, true)
			pasek(x + 1, y + 20 + i * 32, 84, k.hp)
			i += 1
		end
	end
	-- pozostali z serwera: gdzie są, żeby można było do nich dojść (mapa pod M pokazuje to samo)
	for _, k in Ma.koty do
		if not Ra.inni[k.id] and i < 3 then
			local kr = Ma.KRAJ[Ma.kraj(k.m)]
			O.napis(`{k.lv} {k.n:upper():sub(1, 12)}`, x, y + i * 32, cGAJ, 2, true)
			O.napis(kr and kr.n or "TRAINING", x, y + 19 + i * 32, cGAJ, 1, true)
			i += 1
		end
	end
end

-- ---------- start ----------
function Ra.start(x)
	G = x kot = x.kot akt = x.kot
	if Ra.siec then N = Ra.siec G.ja = N.ja return end -- próba na udawanym serwerze (narzedzia/sucho/razem.mjs)
	if not Run:IsRunning() then return end
	local F = RS:WaitForChild("Konto", 10)
	local rZ, rK = F and F:WaitForChild("Razem", 5), F and F:WaitForChild("Klatki", 5)
	if not (rZ and rK) then return end
	N = {
		zd = function(l, cel) rZ:FireServer("zd", l, cel) end,
		klatka = function(b) rK:FireServer(b) end,
		wejdz = function(...) rZ:FireServer("wejdz", ...) end,
		wyglad = function(...) rZ:FireServer("wyglad", ...) end,
		ziarno = function(n) rZ:FireServer("ziarno", n) end,
	}
	rZ.OnClientEvent:Connect(Ra.przyszlo)
	rK.OnClientEvent:Connect(Ra.klatka)
end
-- ustawienie „graj z innymi”
function Ra.ustaw(razem_)
	if Ra.sam == not razem_ then return end
	Ra.sam = not razem_
	if G and G.jest() then Ra.wejdz(O.gdzie) end
end
return Ra
