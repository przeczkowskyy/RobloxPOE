--!native
--!optimize 2
-- Wygląd fakira z pustyni 4, poziom 2 (FAKIR FELIX), i wszystkiego, co należy do jego walki. Ruch i ataki są w Pus4p2b.luau.
-- Chudy kot o ciemnym pyszczku, w turbanie większym od niego. Jeździ na łożu z gwoździ, które ma kocie łapy; gdy z niego zsiada, nosi je na plecach jak skorupę.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local D = require(script.Parent.Pus4p1d)
local M = { SK = 2.05, POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local MO, MOC, MOJ = PAL.p4mos, PAL.p4mosc, PAL.p4mosj
local FU, FUJ, MA = PAL.p4wyd, PAL.p4murj, PAL.p4war -- jasne futro i ciemna maska, uszy i łapy
local FIO, FIJ, GRA, KOP, KOJ = PAL.p4fio, PAL.p4fioj, PAL.p4gra, PAL.p4kop, PAL.p4kopj
local CZ, CZC, CZJ, ZB, ST, STJ = PAL.czer, PAL.czerc, PAL.czerj, PAL.p4zlb, PAL.stal, PAL.stalj
local kr, tarcza, kula, odc = D.kr, D.tarcza, D.kula, D.odc
-- ręka: bark a, dłoń b, łokieć odsunięty w bok o e
local function reka(o, q, a, b, e)
	local s = { (a[1] + b[1]) / 2 + q * (e or 2.6), (a[2] + b[2]) / 2 + .8, (a[3] + b[3]) / 2 - 1.6 }
	local f, l = odc(o, a, s) f:m(0, 0, -l, 2.4, 2.4, l + 1, FU) f:m(0, 0, -l * .5, 2.9, 2.9, 1.2, ZLO)
	f, l = odc(o, s, b) f:m(0, 0, -l + .4, 2.1, 2.1, l, FU) f:m(0, 0, -l + .4, 2.5, 2.5, 1.4, MOJ)
	kula(o, b[1], b[2], b[3], 3.6, MA, MA)
end
-- flet zakończony kocim pyszczkiem
local function flet(o, a, b) local f, l = odc(o, a, b) f:m(0, 0, -l, 1.3, 1.3, l, MOC) for i = 0, 3 do f:m(0, -.5, -l * (.35 + i * .15), 1.5, .6, .7, INK) end f:m(0, 0, -l * .22, 1.8, 1.8, .8, MOJ) kula(f, 0, 0, -l - 1, 3.4, MOJ, ZLO) f:m(0, 0, -l - 3, 1.6, 1.6, 1, INK) end
-- krzywa szabla; punkt a = rękojeść, b = kierunek ostrza
local function szabla(o, a, b)
	local f = odc(o, a, b)
	f:m(0, 0, -1.6, 1.4, 1.4, 4, CZC) f:m(0, 0, 2, 2, 2, 1.4, ZLO) f:m(0, 0, -2.4, 4.6, 1.8, 1, ZLO)
	f:m(0, 0, -8, 2.2, .9, 5.8, STJ) f:at(0, 0, -.76, 0, 1, 0, -10):m(0, 0, -5.4, 2.8, .9, 5.8, STJ) f:at(.12, 0, -1.22, 0, 1, 0, -24):m(0, 0, -5, 2.4, .9, 5.4, PAP) f:at(.12, 0, -1.22, 0, 1, 0, -24):m(1, 0, -4.4, .6, 1.1, 4.4, ST)
end
M.szabla = szabla
-- ---------- łoże z gwoździ ----------
-- o = układ środka deski; nogi = klatka chodu (nil = bez nóg)
local function loze(o, nogi, trz)
	if nogi then for a = -1, 1, 2 do for b = -1, 1, 2 do
		local k = sin(nogi / 8 * 2 * pi + (a * b > 0 and pi or 0)) o:m(a * 7.4, b * 5 - k * 2, max(0, k) * 1.6, 3.6, 5, 2, MA) o:m(a * 7.4, b * 5 - k * 2 - 2.2, max(0, k) * 1.6 + .2, 2.4, .8, .9, PAP) o:m(a * 7.2, b * 5 - k * .8, max(0, k) * 1.4 + 1.8, 2.8, 2.8, 3.4, FU)
	end end end
	local z = nogi and 4.8 + abs(cos(nogi / 8 * 2 * pi)) * .6 or 0
	o:m(0, 0, z, 21, 14.6, 2, MOC) o:m(0, 0, z + .5, 22, 13.4, 1.2, PAL.wieko) for q = -1, 1, 2 do o:m(q * 9.8, 0, z + 1.6, 1.6, 14.8, 1.6, MOC) o:m(q * 9.8, 0, z + 3, 2, 3, 1.2, MOJ) end
	for i = -3, 3 do for j = -2, 2 do local h = 3 + ((i + j + (trz or 0)) % 2 == 0 and .6 or 0) o:m(i * 2.7, j * 2.9, z + 1.9, 1.2, 1.2, h, STJ) o:m(i * 2.7, j * 2.9, z + 1.9 + h, .7, .7, .9, PAP) end end
	return z + 2
end
M.loze = loze

-- ---------- pozy ----------
-- siad = po turecku na łożu (jedzie = klatka łap łoża), nog = "stoi" / "krok" / "zwis" / "kuca"
local POZ = {
	stoi = function(f) local s = ({ 0, .3, .5, .3 })[f + 1] return { siad = true, lap = 0, z = s, rp = { -8.4, -5, 4.6 }, rl = { 8.4, -5, 4.6 }, oko = f == 3 and "zamk" or "zwykle", og = f, mudra = true } end,
	idzie = function(f) return { siad = true, lap = f, z = abs(cos(f / 8 * 2 * pi)) * .6, bok = sin(f / 8 * 2 * pi) * 4, flet = true, rp = { -3.4, -9.4, 13 }, rl = { 2, -11.6, 11.4 }, og = f } end,
	-- gra na flecie: 0-1 w lewo, 2-3 w prawo; fletem pokazuje, w którą stronę się kołyszą
	gra = function(f) local q = f < 2 and -1 or 1 return { siad = true, lap = 0, z = f % 2 * .5, bok = q * 7, tw = q * 10, gb = q * 12, flet = true, rp = { -3.4, -9.4, 14 }, rl = { 2, -11.8, 12.6 }, oko = "zamk", pol = 1, og = f } end,
	-- wali łapą w deskę: 0-1 zamach, 2 uderza
	wali = function(f) return f < 2 and { siad = true, lap = 0, chyl = -6, gl = -8, z = 1, rp = { -7, -4, 25 + f }, rl = { 7, -4, 25 + f }, oko = "zlosc", ust = "zab", og = f } or { siad = true, lap = 0, chyl = 24, gl = -10, z = -1, rp = { -6, -13, 1 }, rl = { 6, -13, 1 }, oko = "zlosc", ust = "krzyk", og = 2 } end,
	-- rzuca koszem: 0 trzyma go nad głową, 1 rzut, 2 patrzy, czy trafił
	rzuca = function(f) return f == 0 and { nog = "stoi", chyl = -8, gl = -10, rp = { -8, -3, 27 }, rl = { 8, -3, 27 }, kosz = 32, oko = "zlosc", ust = "zab" } or f == 1 and { nog = "krok", kr = .6, chyl = 16, gl = -4, rp = { -5, -13, 17 }, rl = { 5, -13, 17 }, oko = "duze", ust = "krzyk" } or { nog = "stoi", chyl = 8, gl = -4, rp = { -4, -9.6, 15.6 }, rl = { 8, -2, 7 }, oko = "duze", og = 1 } end,
	-- szable: 0 unosi, 1 wbija
	szable = function(f) return f == 0 and { nog = "stoi", chyl = -8, gl = -6, z = .4, rp = { -10, -5, 23 }, rl = { 10, -5, 23 }, sz = { { -17, -9, 38 }, { 17, -9, 38 } }, oko = "zlosc", ust = "zab", e = 1.4 } or { nog = "krok", kr = .7, chyl = 18, gl = -8, z = -.6, rp = { -4, -14, 13 }, rl = { 4, -14, 13 }, sz = { { -3, -40, 8 }, { 3, -40, 8 } }, oko = "zlosc", ust = "krzyk", e = 1 } end,
	-- wspina się: chwyta linę raz jedną, raz drugą łapą
	lina = function(f) local a = f % 2 == 0 return { nog = "zwis", z = a and 0 or 1.4, kr = a and .6 or -.6, rp = { -1.4, -6, a and 27 or 20 }, rl = { 1.4, -6, a and 20 or 27 }, gl = -14, oko = "zwykle", e = 3.4, og = f } end,
	zjazd = function(f) return { nog = "zwis", kr = .2, chyl = -6, z = 0, rp = { -1.4, -6, 26 }, rl = { 1.4, -6, 24 }, gl = 6, oko = "duze", ust = "krzyk", e = 3, og = f } end,
	-- po rozżarzonych węglach idzie dumnie, z łapami na piersi
	wegle = function(f) local a = f / 8 * 2 * pi return { nog = "krok", kr = sin(a), z = abs(cos(a)) * 1.1, bok = sin(a) * 4, gl = -10, rp = { 4.4, -6.4, 11.6 }, rl = { -4.4, -7.4, 12.6 }, oko = "zamk", og = f, dym = f } end,
	-- a potem siada i dmucha na stopy
	okno = function(f) return { siad = true, ziemia = true, chyl = 8, gl = 8, stopa = f, z = f % 2 * .5, rp = { -4.4, -9.4, 8.6 }, rl = { 2.4, -10, 9.4 }, ust = "o", oko = "boli", og = f, pot = f } end,
	-- zieje ogniem: 0 nabiera, 1-2 zieje
	ogien = function(f) return f == 0 and { siad = true, lap = 0, chyl = -12, gl = -16, rp = { -8, -3, 12 }, rl = { 8, -3, 12 }, pol = 1, oko = "zamk", br = 1.2 } or { siad = true, lap = 0, chyl = 14, gl = -2, z = f % 2 * .4, rp = { -9, -1, 9 }, rl = { 9, -1, 9 }, ust = "ogien", oko = "duze", uf = f, og = f } end,
	-- leży na brzuchu na pędzącym łożu
	pedzi = function(f) return { lezy = true, lap = f * 2 + 1, gl = -30, ust = "krzyk", oko = "duze", rp = { -7, -14, 2.4 }, rl = { 7, -14, 2.4 }, og = f } end,
	-- nie wierzy własnym oczom: ktoś wyszedł z kosza bez szwanku
	szok = function(f) return { nog = "stoi", chyl = -4, gl = f % 2 * 4 - 6, bok = f % 2 * 4 - 2, rp = { -8.6, -5, 19 }, rl = { 8.6, -5, 19 }, ust = "szczeka", oko = "wir", uf = f, og = f, pot = f } end,
	-- wejście: siada na gwoździach i udaje, że nic
	siada = function(f) return f == 0 and { siad = true, lap = 0, z = 0, gl = -8, rp = { -8, -4, 6 }, rl = { 8, -4, 6 }, oko = "zamk" } or f < 4 and { siad = true, lap = 0, z = 2 + f % 2, gl = -14, tr = f % 2, rp = { -9, -6, 16 + f }, rl = { 9, -6, 16 + f }, oko = "duze", ust = "zacisk", og = 3, pot = f } or { siad = true, lap = 0, gl = -2, rp = { -8.4, -5, 4.6 }, rl = { 6, -9, 17 }, oko = "zwykle", ust = "zab", pot = f } end,
	uklon = function(f) return f == 0 and { nog = "stoi", chyl = 34, gl = 8, rp = { -6, -8, 6 }, rl = { 13, 2, 16 }, oko = "zamk", og = 1 } or { nog = "stoi", chyl = -4, gl = -10, rp = { -15, -4, 21 }, rl = { 15, -4, 21 }, oko = "zwykle", ust = "zab", og = f } end,
}
-- ---------- fakir ----------
local function postac(o, an, f)
	local p = POZ[an](f)
	local z, br = p.z or 0, p.br or 1
	local dol = 6.6 -- jak wysoko zaczyna się tułów, gdy stoi
	if p.siad or p.lezy then dol = p.ziemia and 2.4 or loze(o, p.lap or 0) + 3.2 end
	local kk = p.kr or 0
	-- pumpy z szarfą; po turecku albo na chudych nogach
	if p.lezy then o:m(0, 6, dol - .6, 9, 8, 4.4, KOP) for q = -1, 1, 2 do o:m(q * 2.6, 12.4, dol + .2, 2.4, 6, 2.4, FU) o:m(q * 2.6, 16, dol + .4 + (f + q) % 2, 3, 2.6, 3, MA) end
	elseif p.siad then
		o:m(0, .6, dol - 2, 10, 8, 3.6, KOP)
		for q = -1, 1, 2 do
			if p.stopa and q > 0 then o:at(.3, -.7, .5, 0, 1, -30):m(0, -3, 0, 3, 6, 3, KOP) o:m(2.6, -11.6, 6.6 + f % 2, 3.4, 2, 5, MA) o:m(2.6, -12.7, 7.4 + f % 2, 2, .5, 2.4, CZJ)
			else o:m(q * 6, -2.6, dol - 1.6, 6.4, 7, 3.2, KOP) o:m(q * 7.6, -5.6, dol - 1.4, 3.6, 3, 2.8, KOJ) o:m(q * 1.8, -6.4, dol - 1.4, 5, 2.4, 2, MA) end
		end
	else
		for q = -1, 1, 2 do
			local k = kk * q local un = max(0, k) * 1.8
			if p.nog == "zwis" then o:m(q * 2, -4, 3.4 - k * 1.4, 2.6, 5, 2.4, MA) o:m(q * 2.2, -1.4, 4.4 - k * 1.4, 4.6, 5.4, 4.6, KOP)
			else o:m(q * 2.8, -k * 4 - 1, un, 3, 5, 1.8, MA) if p.dym then o:m(q * 2.8, -k * 4 - 1, un - .1, 3.4, 5.4, .7, (f + q) % 2 == 0 and CZJ or ZB) end o:m(q * 2.8, -k * 3, un + 1.6, 1.9, 2.1, 2.6, FU) o:m(q * 3, -k * 2, un + 3.4, 5, 5.6, 4.2, KOP) o:m(q * 3, -k * 2, un + 3, 3.4, 4, 1, ZLO) end
		end
	end
	local b = o:at((p.tr or 0) * .08, p.lezy and .5 or 0, (dol + z) * .1, p.tw or 0, 1, p.lezy and 74 or p.chyl or 0, p.bok or 0)
	-- szarfa, chuda klatka z żebrami, naszyjnik z rybich ości
	b:m(0, 0, -.4, 8.4, 6.4, 2.6, CZC) b:m(0, 0, .2, 8.8, 6.8, 1, CZ) b:m(-3.4, -3.2, -4, 2.2, 1, 4.4, CZ) b:m(-3.4, -3.4, -4.6, 2.6, 1, 1, ZLO)
	b:m(0, 0, 2, 7 * br, 5 * br, 4, FU) b:m(0, 0, 5.4, 8.6 * br, 5.6 * br, 5.4, FU) b:m(0, 0, 10.4, 10, 5, 1.8, FU)
	for i = 0, 2 do b:m(0, -2.9 * br, 5 + i * 1.8, 6.2 * br, .4, .7, MA) end b:m(0, -3 * br, 4.6, 1, .6, 6, FUJ)
	for i = -2, 2 do b:m(i * 1.7, -3, 11 - 1.6 + abs(i) * .7, .8, .8, 1.8, PAP) end b:m(0, -2.8, 11.2, 7.4, .8, .7, MOC)
	-- gdy nie siedzi na łożu, nosi je na plecach
	if not (p.siad or p.lezy) then local w = b:at(0, .44, .76, 0, .86, -90) loze(w) b:m(-3, -3.1, 3, 1.2, .7, 8.4, MOC) b:m(3, -3.1, 3, 1.2, .7, 8.4, MOC) end
	-- ogon jak zaklinany wąż: faluje i zadziera koniec
	for i = 0, 8 do local a = i * .8 + f * 1.1 local x, y, h = sin(a) * (1 + i * .16), 3.6 + min(i, 4) * 1.3, -.6 + (i > 2 and (i - 2) * 1.75 or 0) b:m(x + (p.lezy and 0 or 5.6), y, h, 2.2, 2.2, 2.2, i > 6 and MA or FU) end
	-- ręce i to, co w nich
	if p.sz then szabla(b, p.rp, p.sz[1]) szabla(b, p.rl, p.sz[2]) end
	reka(b, -1, { -4.8, -.4, 11 }, p.rp, p.e) reka(b, 1, { 4.8, -.4, 11 }, p.rl, p.e)
	if p.mudra then for q = -1, 1, 2 do b:m(q * 8.4, -6.4, 7, .8, .8, 1.4, MA) b:m(q * 8.4, -5, 7.2, .8, .8, 1.2, MA) end end
	-- ---------- głowa ----------
	local h = b:at(0, p.lezy and -.02 or -.1, 1.16, 0, 1, (p.gl or 0) - (p.lezy and 42 or 0), p.gb or 0)
	h:m(0, 0, 0, 10.6, 8.4, 7.4, FU) h:m(0, 0, .8, 11.6, 7.6, 5.4, FU) h:m(0, -.6, .2, 7.4, 8.6, 5.6, MA) h:m(0, -4.4, .8, 5, 1.6, 2.6, MA)
	-- wielkie uszy, w jednym gwóźdź zamiast kolczyka
	for q = -1, 1, 2 do local u = h:at(q * .5, .06, .5, 0, 1, 0, q * 38) u:m(0, 0, 0, 3.6, 2, 5.4, MA) u:m(0, 0, 5, 2, 1.6, 2.6, MA) u:m(0, -1.1, 1, 1.8, .3, 4, PAL.roz) if q > 0 then u:m(1.2, 0, 3, 5, .7, .7, STJ) u:m(3.8, 0, 2.6, .8, 1.5, 1.5, ST) end end
	-- nos, policzki, broda w dwa kosmyki
	h:m(0, -5.4, 2.6, 1.8, .8, 1.2, PAL.roz) local pol = p.pol or 0
	for q = -1, 1, 2 do if pol > 0 then kula(h, q * 3.4, -4.6, 2.2, 4.4, MA, PAL.roz) end h:m(q * 4.6, -4.6, 1.8, 4.6, .4, .5, PAP) h:m(q * 4.4, -4.6, .8, 4, .4, .5, PAP) end
	local u = p.ust
	if u ~= "szczeka" then for q = -1, 1, 2 do h:at(q * .1, -.44, 0, 0, 1, u == "ogien" and -30 or 8, q * -12):m(0, 0, -6.4, 1.8, 1.6, 6.8, PAP) h:at(q * .1, -.44, 0, 0, 1, u == "ogien" and -30 or 8, q * -12):m(0, 0, -7.6, 1.2, 1.2, 1.4, MOJ) end end
	if u == "o" or u == "ogien" then h:m(0, -5.3, .4, 2.2, .8, 2, INK) h:m(0, -5.6, .6, 1.2, .6, 1, CZ)
	elseif u == "zab" then h:m(0, -5.2, .3, 4.6, .8, 1.6, INK) h:m(0, -5.5, .6, 4, .6, 1, PAP)
	elseif u == "zacisk" then h:m(0, -5.2, 0, 5.4, .8, 2.2, INK) h:m(0, -5.5, .3, 4.8, .6, 1.6, PAP) for i = -2, 2 do h:m(i, -5.7, .3, .3, .5, 1.6, INK) end
	elseif u == "krzyk" then h:m(0, -5.2, -1.2, 4, .8, 3.4, INK) h:m(0, -5.5, -1, 2.8, .6, 1.4, CZ)
	elseif u == "szczeka" then h:m(0, -5, -7.4, 4.8, 1, 9.4, INK) h:m(0, -5.4, -7.2, 3.2, .8, 5 + p.uf % 2, CZJ) h:m(0, -4.8, -8.6, 5.4, 1.8, 1.8, MA) h:m(0, -4.6, -11, 3.4, 1.2, 3, PAP)
	else h:m(0, -5.2, 1, 2, .6, .6, INK) end
	-- oczy: niebieskie, bardzo jasne na ciemnej masce
	local ok = p.oko or "zwykle"
	for q = -1, 1, 2 do
		if ok == "zamk" then h:m(q * 2.6, -5, 4.2, 2.8, .5, .8, PAP)
		elseif ok == "boli" then h:at(q * .26, -.5, .46, 0, 1, 0, q * 26):m(0, 0, -.4, 3, .5, .8, PAP) h:at(q * .26, -.5, .4, 0, 1, 0, q * -26):m(0, 0, -.4, 3, .5, .8, PAP)
		elseif ok == "wir" then for i, c in { PAP, INK, PAP } do tarcza(h, q * 2.7, -4.9 - i * .3, 4.6, 4.6 - i * 1.1, .6, c) end
		else local wy = ok == "duze" and 4.2 or 3 h:m(q * 2.6, -4.9, 3.2, 3.2, .6, wy, PAP) h:m(q * 2.4, -5.2, 3.2 + wy * .1, 2, .5, wy * .76, PAL.p4szk) h:m(q * 2.2, -5.4, 3.2 + wy * .2, .8, .4, wy * .56, INK) if ok == "zlosc" then h:at(q * .26, -.52, .62, 0, 1, 0, q * 22):m(0, 0, 0, 3.8, .7, 1.1, INK) end end
	end
	-- turban: zwoje, klejnot i pióro
	local t = h:at(0, .06, .66, 0, 1, -4)
	kr(t, 0, 0, 0, 13, 2.6, FIO) for i = -1, 1 do t:at(0, 0, .02 + (i + 1) * .06, 0, 1, 0, i * 9):m(0, 0, 0, 13.4, 9.6, 1.1, i == 0 and FIJ or PAP) end
	kr(t, .4, .4, 2.4, 14.4, 2.8, PAP) kr(t, -.4, .2, 5, 12.4, 2.6, FIJ) kr(t, .6, .4, 7.4, 9, 2.2, PAP) kr(t, 1, .6, 9.4, 4.6, 2, FIO) t:m(1, .6, 11.2, 1.6, 1.6, 1.6, ZLO)
	t:m(0, -6.8, 1.6, 4, 1.6, 4, ZLO) t:m(0, -7.4, 2.2, 2.6, 1.2, 2.8, CZ) t:m(-.5, -8, 3.6, .8, .4, .8, PAP) local pi_ = t:at(0, -.6, .54, 0, 1, -8, f % 2 * 4) pi_:m(0, 0, 0, 1.6, .8, 5, KOP) pi_:m(0, .2, 4, 3, .8, 4.6, KOJ) pi_:m(0, .5, 8, 1.8, .8, 2.4, KOP) pi_:m(0, -.3, 5, 1.2, .8, 1.8, FIO)
	-- to, co wychodzi z paszczy, krople potu, flet, kosz nad głową
	if u == "ogien" then local g_ = h:at(0, -.6, .1, 0, 1, -76)
		-- języki ognia: pośrodku długi i jasny, po bokach krótsze i czerwone
		for j = -2, 2 do local n = 7 - abs(j) * 2 + (j + f) % 2 local q = g_:at(0, 0, 0, 0, 1, (j + f) % 2 * 7 - 3, j * 13)
			for i = 0, n - 1 do local e = i / n local w = (1.8 + sin((.12 + e * .86) * pi) * 4.4) * (1 - abs(j) * .14) q:m(sin(i * 1.3 + f * 2 + j) * .8 * e, 0, -2.4 - i * 2.6, w, w, 2.8, j == 0 and (e < .6 and ZB or CZJ) or e < .34 and ZB or e < .72 and CZJ or CZ) end
		end
		for i = 0, 4 do g_:m(sin(i * 2.4 + f) * 5, cos(i * 1.7) * 3, -13 - i * 2.6 - f % 2, 1.3, 1.3, 1.3, i % 2 == 0 and ZB or CZJ) end end
	if p.pot then for i = 0, 2 do h:m(({ -7.4, 7.6, 6.4 })[i + 1], -2, 5 - (i * 2 + f * 1.6) % 6, 1, 1, 1.7, PAL.p4szkj) end end
	if p.flet then flet(b, { 0, -6.4, 15.4 }, { an == "gra" and (f < 2 and -4 or 4) or 1, -16, 9 }) end
	if p.kosz then M.kosz_(b:at(0, -.3, p.kosz * .1), 11, 9, f, true) end
end
-- pleciony kosz: d = średnica, h = wysokość; wiek = zamknięty
function M.kosz_(o, d, h, f, wiek)
	local n = max(3, floor(h / 1.7 + .5))
	for i = 0, n - 1 do local e = i / (n - 1) local r = d * (.8 + .24 * sin((.18 + e * .72) * pi)) kr(o, 0, 0, i * h / n, r, h / n + .1, i % 2 == 0 and MOJ or MO) for k = 0, 7 do if (k + i) % 2 == 0 then local a = k * pi / 4 o:m(cos(a) * r * .5, sin(a) * r * .5, i * h / n + .2, r * .16, r * .16, h / n * .7, MOC) end end end
	kr(o, 0, 0, h - .2, d * .94, 1.2, CZC)
	if wiek then kr(o, 0, 0, h + 1, d * .88, 1.4, MOJ) kr(o, 0, 0, h + 2.2, d * .6, 1.3, MO) o:m(0, 0, h + 3.4, d * .16, d * .16, 1.8, CZ) else kr(o, 0, 0, h + .8, d * .74, .5, INK) end
end
function M.felix(rot, an, f) local o = R.model(rot, M.SK) postac(o, an, f) return R.duszek(o, { prog = .7 }) end
M.postac = postac
-- ---------- rzeczy na arenie ----------
-- wielki kosz, w którym siedzi kotek: tył ścianki stoi za nim, przód jest niski, więc widać, co się dzieje w środku; f = drganie po wbiciu szabli
local KR = 34 -- promień kosza
-- tył stoi 2,4 klocka w głąb, przód tyle samo bliżej kamery (kolejność rysowania); model jest o to przesunięty z powrotem
M.OD = 2.4 local PRZ = 2.4 * sqrt(2)
local function plecionka(o, od, za, h, f)
	o = o:at(0, od < 13 and -PRZ or PRZ, 0)
	for i = 0, floor(h / 3) - 1 do for k = od, za do
		local a = math.rad(k * 15) local r = KR + sin(i * .5 + .4) * 1.6 + (f == 1 and i % 2 or 0)
		o:at(cos(a) * r * .1, sin(a) * r * .1, i * .3, k * 15 + 90):m(0, 0, 0, 9.4, 2.4, 3.1, (k + i) % 2 == 0 and MOJ or MO) if (k + i) % 2 == 0 then o:at(cos(a) * r * .1, sin(a) * r * .1, i * .3, k * 15 + 90):m(0, -.6, .4, 3, 2.6, 2.2, MOC) o:at(cos(a) * r * .1, sin(a) * r * .1, i * .3, k * 15 + 90):m(0, .6, .4, 3, 2.6, 2.2, MOC) end
	end end
	for k = od, za do local a = math.rad(k * 15) o:at(cos(a) * KR * .1, sin(a) * KR * .1, floor(h / 3) * .3, k * 15 + 90):m(0, 0, 0, 9.6, 3.2, 1.8, CZC) end
end
function M.POC.p4fkoszt(f) local o = R.model(45, 1) plecionka(o, 0, 12, 30, f) return R.duszek(o, { prog = .8 }) end
function M.POC.p4fkoszp(f) local o = R.model(45, 1) plecionka(o, 13, 23, 7, f) return R.duszek(o, { prog = .8 }) end
-- zamknięty kosz w locie (0-7) i rozsypany (8)
function M.POC.p4fkosz(f) local o = R.model(45 + f * 45, 2.6) M.kosz_(o:at(0, 0, .3, 0, 1, f % 2 * 6 - 3, f % 4 < 2 and 5 or -5), 24, 13, f, true) return R.duszek(o, { prog = .8 }) end
-- szabla wbita przez kosz: f = kierunek 0..3 (co 90 stopni) * 3 + (0 wystaje sama rękojeść, 1 drży, 2 wbita na wylot)
function M.POC.p4fsz(f)
	local o = R.model((f // 3) * 90, 1.5) local w = f % 3
	local b = o:at(f % 3 == 1 and .06 or 0, w == 2 and -1.6 or w == 1 and .5 or 0, .9)
	b:m(0, 6, 0, 1.6, 7, 1.6, CZC) b:m(0, 10, -.2, 2.2, 1.6, 2.2, ZLO) b:m(0, 2.4, -.6, 5.4, 1.2, 2.8, ZLO) b:m(0, w == 2 and -20 or -3, 0, .9, w == 2 and 44 or 10, 2.6, STJ) b:m(0, w == 2 and -20 or -3, 2, .7, w == 2 and 44 or 10, .8, PAP) if w == 2 then b:m(0, -43, .5, .8, 3, 1.6, PAP) end
	return R.duszek(o, { prog = .5 })
end
-- gwóźdź wychodzi z ziemi: 0 czubek, 1 pół, 2-3 cały, 4 chowa się
function M.POC.p4fgw(f)
	local o = R.model(45, 1.9) local h = ({ 3, 9, 14, 13, 6 })[f % 5 + 1]
	for i = 0, 5 do local a = i * 1.05 o:m(cos(a) * 3.4, sin(a) * 3.4, 0, 2, 2, 1 + i % 2, i % 2 == 0 and PAL.p4noc or PAL.p4nocj) end
	o:m(0, 0, 0, 3.4, 3.4, h * .4, ST) o:m(0, 0, h * .3, 2.6, 2.6, h * .4, STJ) o:m(0, 0, h * .66, 1.6, 1.6, h * .34, PAP) o:m(-.9, -.9, 0, .7, .7, h * .5, PAP)
	return R.duszek(o, { prog = .5 })
end
-- zaczarowana lina: stoi sama, a jej koniec ginie w chmurce; 0-1 spokojna, 2-3 trzęsie się, 4 opada
function M.POC.p4flina(f)
	local o = R.model(45, 1.6)
	M.kosz_(o, 8, 4, 0, false)
	if f == 4 then for i = 0, 5 do local a = i * 1.1 o:m(cos(a) * (3 + i * .8), sin(a) * (3 + i * .8), 0, 3.4, 3.4, 2, i % 2 == 0 and MOJ or PAP) end return R.duszek(o, { prog = .6 }) end
	local t = f > 1 and 1.6 or .5
	for i = 0, 25 do local x = sin(i * .7 + f * 1.6) * t o:m(x, 0, 4 + i * 2, 2.2, 2.2, 2.1, i % 2 == 0 and MOJ or PAP) end
	-- chmurka na końcu liny
	for i, q in { { 0, 0, 12, 6 }, { -5, 0, 8, 5 }, { 5, 1, 9, 5 }, { 1, -4, 7, 4 } } do kr(o, q[1], q[2], 54 - (i > 1 and 1.6 or 0) + f % 2 * .5, q[3], q[4], i % 2 == 0 and PAL.p4lus or PAP) end
	return R.duszek(o, { prog = .7 })
end
-- gwóźdź w locie: f = kierunek 0..7; nuta z fletu: 0..3
function M.POC.p4flot(f) local o = R.model(f % 8 * 45, 1.6) o:m(0, 3.4, .4, 3.4, 1, 3.4, ST) o:m(0, 0, 1.2, 1.7, 6.4, 1.7, STJ) o:m(0, -4.2, 1.5, 1.1, 2.4, 1.1, PAP) return R.duszek(o, { prog = .55 }) end
function M.POC.p4fnuta(f) local o = R.model(45, 1.5) local b = o:at(0, 0, 0, 0, 1, 0, f % 2 * 16 - 8) kula(b, -1.4, 0, 1.6, 3.2, FIO, FIJ) b:m(0, 0, 1.6, .9, .9, 6.4, FIO) if f > 1 then b:m(3.8, 0, 1.6, .9, .9, 6.4, FIO) kula(b, 2.6, 0, 1.6, 3.2, FIO, FIJ) b:m(1.9, 0, 7.2, 4.6, 1, 1.4, FIO) else b:m(1.4, 0, 6, 2.4, .8, 1.8, FIO) end return R.duszek(o, { prog = .8 }) end
-- żar, po którym chodzi: 0-2 płonie, 3 przygasa
function M.POC.p4fzar(f) local o = R.model(45, 1.4) for i = 0, 6 do local a = i * .9 local r = i == 0 and 0 or 4.6 local x, y = cos(a) * r, sin(a) * r o:m(x, y, 0, 4, 4, 1.8, (i + f) % 3 == 0 and CZJ or (f == 3 or i % 2 == 0) and MA or CZC) if f < 3 and (i + f) % 2 == 0 then o:m(x, y, 1.8, 1.6, 1.6, 1.4 + (i + f) % 3, (i + f) % 3 == 0 and ZB or CZ) end end return R.duszek(o, { prog = .4 }) end
-- kosz z kobrą, która słucha fletu; f = kierunek 0..7 * 4 + (0-1 kołysze się, 2 cofa łeb, 3 kąsa)
local function kobra(o, s, dl, ot) -- s = wygięcie, dl = ile wychyliła się do przodu, ot = paszcza otwarta
	for i = 0, 5 do o:m(s * sin(i * .7), -dl * (i / 6) ^ 2, 6 + i * 2.2 - dl * (i / 6) ^ 2 * .5, 3.4, 3.4, 2.6, i % 2 == 0 and PAL.p4kop or PAL.p4kopj) o:m(s * sin(i * .7), -dl * (i / 6) ^ 2 - 1.5, 6 + i * 2.2 - dl * (i / 6) ^ 2 * .5, 2, .8, 1.6, ZB) end
	local h = o:at(s * sin(4.2) * .1, -dl * .1, (18.6 - dl * .5) * .1, 0, 1, dl > 4 and 8 or 0)
	h:m(0, 1, -4, 9, 1.6, 7, PAL.p4kop) h:m(0, 1, -2.6, 11, 1.4, 4, PAL.p4kop) h:m(0, .2, -3, 5, .6, 5, PAL.p4kopj) h:m(0, 0, -1, 1.4, 1, 1.4, ZB)
	h:m(0, -1.6, 0, 6.4, 6.4, 4, PAL.p4kopj) h:m(0, -2, 3.4, 5, 5, 1, PAL.p4kop) for q = -1, 1, 2 do h:m(q * 2.2, -.4, 4, 1.8, 1.6, 2, PAL.p4kop) h:m(q * 1.7, -4.9, 1.6, 1.8, .5, 1.8, PAP) h:m(q * 1.5, -5.2, 1.8, .8, .4, 1.4, INK) h:m(q * 3.6, -3, .8, 2.6, .4, .4, PAP) end
	if ot then h:m(0, -4, -3, 5, 3, 2.6, CZC) h:m(0, -4, -3.8, 5.4, 4, 1, PAL.p4kopj) for q = -1, 1, 2 do h:m(q * 1.5, -5.2, -1.6, .8, .7, 1.8, PAP) end h:m(0, -7, -2.4, .8, 4, .6, CZ) else h:m(0, -5, .6, 1, .5, .6, INK) h:m(0, -6, -.2, .6, 2.4, .5, CZ) end
end
function M.POC.p4fwaz(f)
	local o = R.model((f // 4) * 45, 1.75) local w = f % 4
	M.kosz_(o, 11, 6.6, 0, false)
	kobra(o, w < 2 and (w == 0 and 2 or -2) or 0, w == 2 and -4 or w == 3 and 13 or 0, w > 1)
	return R.duszek(o, { prog = .5 })
end
M.kobra = kobra
-- ---------- BASKET CASE: kosz, który skacze, i wąż, który z niego wygląda ----------
-- f: 0-3 zamknięty drży, 4-7 skacze, 8-9 wystawia łeb i rozgląda się, 10 cofa się, 11 kąsa, 12-13 zmęczony, z językiem na wierzchu
function M.koszyk(rot, f)
	local o = R.model(rot, 1.6)
	local ot = f > 7
	local sk = f > 3 and f < 8 and ({ 0, 1, 1.4, .6 })[f - 3] or 0
	local ph = f < 4 and f % 2 * 5 - 2.5 or f < 8 and ({ 0, -8, 0, 8 })[f - 3] or 0
	local b = o:at(0, 0, sk * .1, 0, 1, ph)
	M.kosz_(b, 13, f == 4 and 7 or 8.4, 0, not ot)
	-- przez szparę w koszu widać oczy; z przodu wyszyty uśmiech
	for q = -1, 1, 2 do if not ot then b:m(q * 2.6, -6.9, 5, 2.6, .7, 2, INK) b:m(q * 2.4, -7.3, 5.4, 1.2, .4, 1.2, ZB) end b:m(q * 6.4, 2, 9, 1.4, 1.4, 1, CZC) end
	b:m(0, -7, 2, 5, .6, .9, CZ) for q = -1, 1, 2 do b:m(q * 3, -7, 2.8, 1, .6, 1, CZ) end
	if ot then
		if f > 11 then kobra(b, 2.4, 6 + f % 2, false) b:m(1.6, -12, 8, 1.6, .8, 4, CZJ) for i = 0, 2 do local a = f * .8 + i * 2.1 b:m(cos(a) * 6, sin(a) * 6 - 5, 23, 1.3, 1.3, 1.3, i == 0 and ZB or PAP) end
		else kobra(b, f < 10 and (f == 8 and 1.6 or -1.6) or 0, f == 10 and -4 or f == 11 and 14 or 0, f > 9) end
		-- wieko zsunięte na bok
		local w = b:at(.2, .74, .5, 0, 1, -62) kr(w, 0, 0, 0, 11, 1.4, MOJ) kr(w, 0, 0, 1.2, 7, 1.2, MO)
	end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- wejście: 0-1 zamknięty kosz trzęsie się, 2-4 wychodzi z niego „wąż” (to jego ogon), 5 pióro i turban
function M.wchodzi(f)
	local o = R.model(45, 2.4)
	M.kosz_(o:at(0, 0, 0, 0, 1, 0, f == 0 and 3 or f == 1 and -3 or 0), 19, 10, 0, f < 2)
	if f > 1 and f < 5 then for i = 0, (f - 1) * 4 do local x = sin(i * .8 + f * 1.3) * (1 + i * .2) o:m(x, 0, 10 + i * 2.1, 2.8, 2.8, 2.3, i > 5 and MA or FU) if i == 12 then kula(o, x, 0, 38, 4.4, MA, MA) for q = -1, 1, 2 do o:m(x + q, -2.3, 38, .8, .4, 1, PAP) end end end end
	if f == 5 then local t = o:at(0, 0, 1.1) kr(t, 0, 0, -.6, 11, 2.4, FIO) kr(t, 0, 0, 1.6, 12.4, 2.4, PAP) kr(t, 0, 0, 3.8, 10.6, 2.2, FIJ) kr(t, 0, 0, 5.8, 7, 2, PAP) t:m(0, -6, .6, 3.4, 1.4, 3.4, ZLO) t:m(0, -6.6, 1.2, 2.2, 1, 2.2, CZ) t:m(0, -5, 4, 1.6, .8, 9, KOP) for q = -1, 1, 2 do t:m(q * 3, -5.6, -1.6, 2.6, .6, 1.4, PAP) t:m(q * 3, -5.9, -1.6, 1.2, .5, 1.4, INK) end end
	return R.duszek(o, { prog = .7 })
end
-- koniec: 0 lina bez niego opada, 1 turban na stercie rzeczy, 2-3 z kosza wystaje maleńka łapa i macha
function M.koniec(f)
	local o = R.model(45, 2.2)
	for i = 0, 4 do local a = i * 1.25 + 1 o:m(9 + cos(a) * 3.4, 3 + sin(a) * 3.4, i % 2, 4, 4, 2, i % 2 == 0 and MOJ or PAP) end
	local k = o:at(-.4, .2, 0) M.kosz_(k, 14, 8, 0, f < 2)
	local t = o:at(.7, -.7, f == 0 and .5 or 0) kr(t, 0, 0, 0, 10, 2.2, FIO) kr(t, 0, 0, 2, 11, 2.2, PAP) kr(t, 0, 0, 4, 8, 2, FIJ) kr(t, 0, 0, 5.8, 4, 1.4, PAP) t:m(0, -5.4, .6, 3, 1.2, 3, ZLO) t:m(0, -6, 1.1, 2, 1, 2, CZ) t:m(-2.4, -3, 5, 1.4, .8, 7, KOP)
	if f > 1 then local q = f == 2 and 14 or -14 local r = k:at(0, 0, .8, 0, 1, 0, q) r:m(0, 0, 0, 2, 2, 7, FU) kula(r, 0, 0, 8, 3.6, MA, MA) r:m(0, -1.9, 7, 1.6, .4, 1.6, PAL.roz) end
	return R.duszek(o, { prog = .7 })
end
return M
