--!native
--!optimize 2
-- Główny boss strefy pustyni: THE SPHINX. Pierwsza postać jest kamienna i ciężka, jej pomysłem są zagadki: pokazuje znak, a kotek ma stanąć na takiej samej płycie.
-- Gdy padnie, kamień pęka i wychodzi złoty sfinks ze skrzydłami: lata, odwraca klepsydrę (dzień i noc), stawia ściany z odłamków, a w co trzeciej zagadce kłamie. Wygląd: Pus5d.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local D = require(script.Parent.Pus5d)
local B = { RU = {}, SCENKI = {}, SMIERC = {}, PRZEM = {}, POC = D.POC }
local sin, cos, abs, pi, max, min, floor, ceil, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.ceil, math.sqrt
local PAP, ZL, ZC, NOC, IND, TUR, BL = PAL.papier, PAL.zloto, PAL.zlotoc, PAL.pnoc, PAL.pindygo, PAL.pturkus, PAL.blyskj
local g = Random.new()
local function kol(h) return R.u32(R.hx(h)) end
local AX, AY = -2, 35 -- środek sali
B.T = {
	p5sfinks = { n = "THE SPHINX", hp = 190000, exp = 470, zl = { 756, 1008 }, r = 2, wys = 7, pas = 9.4, prog = 40, hoj = 6, od = 30, odr = 0, panc = 45, zyw = 25, bije = 2.2, boss = true, dud = true, druga = "p5sfinks2", kol = { PAL.pskala, PAL.pskalaj, PAL.pskalac, PAL.p5murj } },
	p5sfinks2 = { n = "SPHINX, UNSTONED", hp = 220000, exp = 470, zl = { 756, 1008 }, r = 1.9, wys = 6.6, pas = 9.4, prog = 40, hoj = 6, od = 30, odr = 0, panc = 30, zyw = 30, bije = 2.2, boss = true, dud = true, pierw = "p5sfinks", kol = { ZL, BL, TUR, IND } },
}
B.STANY = { "p5pyta", "p5klamie", "p5laser", "p5lapy", "p5strac", "p5lomot", "p5kropka", "p5trzy", "p5sciany", "p5klep", "p5gwiazdy", "p5oglusz" }

local G_, Be_, kot_ = nil, nil, nil
-- zwykły atak kamiennego w trzech fazach: ile razy kropka skoczy przed każdym łapnięciem (różne liczby = nierówny rytm), ile widać odcisk łapy i ile trwa skok
local LAPIE = { { 3, 1, 3, zap = .62, sk = .28 }, { 3, 1, 1, 3, zap = .56, sk = .25 }, { 2, 1, 1, 1, 3, zap = .5, sk = .22 } }
local OBE = { 1.6, 2.4, 3.1, 3.8, 3.9 } -- kiedy rusza kolejny obelisk
-- koty z gwiazd: { u, v } = klocki w prawo i w dół ekranu (w pionie rozciągnięte, bo posadzka jest widziana z ukosa), l = linie w kolejności rysowania
local FIG = {
	{ p = { { -5.6, -9 }, { -2.2, -5 }, { 2.2, -5 }, { 5.6, -9 }, { 6.6, 1 }, { 3.6, 7 }, { -3.6, 7 }, { -6.6, 1 }, { 10.4, .4 }, { 2.6, 2.2 }, { 10.4, 5.6 }, { 2.6, 4 }, { -10.4, .4 }, { -2.6, 2.2 }, { -10.4, 5.6 }, { -2.6, 4 } },
		l = { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 5 }, { 5, 6 }, { 6, 7 }, { 7, 8 }, { 8, 1 }, { 9, 10 }, { 11, 12 }, { 13, 14 }, { 15, 16 } } }, -- pysk z wąsami
	{ p = { { -5.8, -9.5 }, { -4.4, -6.4 }, { -2.2, -6.4 }, { -.8, -9.5 }, { -.4, -3.2 }, { 3.6, 1.4 }, { 4.6, 8 }, { -4.4, 8 }, { -3.4, -.4 }, { -6.6, -3.2 }, { 8.6, 6.4 }, { 9.6, 1 }, { 7.4, -2 } },
		l = { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 5 }, { 5, 6 }, { 6, 7 }, { 7, 11 }, { 11, 12 }, { 12, 13 }, { 7, 8 }, { 8, 9 }, { 9, 10 }, { 10, 1 } } }, -- siedzi
	{ p = { { -9.4, -7.6 }, { -8, -4.6 }, { -5.8, -4.6 }, { -4.4, -7.6 }, { -3.8, -1.8 }, { 5, -1.8 }, { 8, -5 }, { 7.2, -10 }, { 6.6, 7.4 }, { 3.6, 7.4 }, { 2.6, 2.6 }, { -2.4, 2.6 }, { -3, 7.4 }, { -6, 7.4 }, { -5.8, 1.4 }, { -10, 0 } },
		l = { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 5 }, { 5, 6 }, { 6, 7 }, { 7, 8 }, { 6, 9 }, { 9, 10 }, { 10, 11 }, { 11, 12 }, { 12, 13 }, { 13, 14 }, { 14, 15 }, { 15, 16 }, { 16, 1 } } }, -- idzie z ogonem w górze
}
local KRE, CZG, SZG = .075, { 1.35, 1.2, 1.05 }, .85 -- co ile sekund przybywa linii, po jakim czasie wybucha i jej pół szerokości
local WLK = {} -- własny kotek gracza, przy którym liczy się walka (x, y)
local SKALY = { PAL.p5mur, PAL.p5murj, PAL.p5murc, PAL.pskala }
local PIACH = { PAL.ppiasek, PAL.ppiasekj, ZL }
local ISKRY = { ZL, BL, PAP }
function B.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	G_, Be_, kot_ = G, Be, kot
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local cPIA, cZLO, cLAS, cSLO = kol(PAL.pterakj), kol(ZL), kol(PAL.czer), kol(PAL.oslonaj)
	local inni = nil
	-- wszystkie żywe koty w sali: ataki, które celują po kolei, nie gonią wciąż tego samego gracza
	local function koty()
		inni = inni or require(script.Parent.Razem)
		local l = {}
		local function dodaj(x, y) if (x - AX) ^ 2 + (y - AY) ^ 2 < 625 then local v = (x - kot.x) ^ 2 + (y - kot.y) ^ 2 < 1 and .25 or 0 table.insert(l, { x + kot.vx * v, y + kot.vy * v }) end end
		if WLK.x then dodaj(WLK.x, WLK.y) end
		for _, q in inni.inni do if q.gotowy and q.hp > 0 then dodaj(q.x, q.y) end end
		return #l > 0 and l or { { kot.x, kot.y } }
	end
	-- pamięć walki; ozyw i uspokoj zerują w.wol. nr = numer ataku, sp = numer popisowego, zag = ile zagadek już było
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0, zag = 0 } w.wol = q end return q end
	local function stan(w, s) w.bum = nil nowyStan(w, s) end
	local function wolny(w, odp) stan(w, "stoi") w.odp = odp or .4 end
	local function okno(w, dl) stan(w, "p5oglusz") mozg(w).okno = dl end -- chwila na bicie
	local function przed(w, r, bok) local x, y = G.kier(w.rot + (bok or 0)) return w.x + x * r, w.y + y * r end
	-- punkt w sali: nie dalej niż r od środka
	local function wSali(x, y, r) local a, b = x - AX, y - AY local d = sqrt(a * a + b * b) if d > r then x, y = AX + a * r / d, AY + b * r / d end return x, y end
	local function bloki() local l = {} for _, p in poc do if p.typ == "p5blok" then table.insert(l, p) end end return l end
	local function daleko(x, y, r) for _, p in poc do if p.typ == "p5blok" and (p.x - x) ^ 2 + (p.y - y) ^ 2 < r * r then return false end end return true end
	local function stoi(typ, x, y, dl, kto, fr, z) local p = { typ = typ, x = x, y = y, z = z or 0, t = 0, dl = dl, stoi = true, kto = kto, fr = fr or function() return 0 end } table.insert(poc, p) return p end
	local function spada(typ, X, Y, dl, kto) table.insert(poc, { typ = typ, x = X, y = Y, z = 14, X0 = X, Y0 = Y, X = X, Y = Y, t = 0, dl = dl, spad = 14, kto = kto, fr = function(p) return min(2, floor(p.t * 6)) end }) end
	local S = {} -- S[stan](w, dt, dx, dy, d, q, fa)
	function S.p5oglusz(w, dt, dx, dy, d, q) if g:NextNumber() < dt * 5 then sypnij(w.x, w.y, 2, 1, PIACH, 3) end if w.t > (q.okno or 1.5) then wolny(w, .2) end end

	-- ---------- kamienny ----------
	-- zwykły atak: po posadzce biega czerwona kropka. Goni kotka i wybiega mu przed nos, a gdy stanie, sfinks łapie ją łapą jak każdy kot. Kto wtedy zawróci, ten zostawia łapę w pustym miejscu.
	-- Znak na ziemi to odcisk łapy: poduszka i trzy palce, które tupią chwilę później
	local function kropka(w, X, Y, dl) local q = w.wol table.insert(poc, { typ = "p5kropka", x = q.kx, y = q.ky, z = .02, X0 = q.kx, Y0 = q.ky, X = X, Y = Y, t = 0, dl = dl, stoi = true, kto = w }) q.kx, q.ky = X, Y end
	function S.p5kropka(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.sko, q.nt = true, 0, 0, .35 q.kx, q.ky = przed(w, 4.4) kropka(w, q.kx, q.ky, .36) end
		obrot(w, G.kat(q.kx - w.x, q.ky - w.y), 420 * dt)
		q.nt -= dt if q.nt > 0 then return end
		local l = LAPIE[fa] if q.ile >= #l then wolny(w, fa == 1 and .6 or .35) return end
		local wyp = l.sk + l.zap * .78 local X, Y = wSali(kot.x + G.zx(w, wyp), kot.y + G.zy(w, wyp), 22) local x, y = X - q.kx, Y - q.ky local r = sqrt(x * x + y * y) -- wyprzedza akurat o tyle, że kto biegnie dalej prosto, ten wbiega pod łapę
		if q.sko < l[q.ile + 1] or r > 4 and q.sko < l[q.ile + 1] + 1 then
			q.sko += 1 local e = min(1, (r > 9 and 6.8 or 5.2) / max(r, .1)) local bok = q.sko < l[q.ile + 1] and los(-.45, .45) * min(r, 4) / max(r, .1) or 0
			X, Y = wSali(q.kx + x * e - y * bok, q.ky + y * e + x * bok, 22) kropka(w, X, Y, l.sk + .02) q.nt = l.sk G.dzwiek("g_p5znak", .35, 1.7)
			return
		end
		q.ile += 1 q.sko = 0 local duza = q.ile == #l local p = duza and .68 or l.zap
		X, Y = q.kx, q.ky kropka(w, X, Y, p) local a = G.kat(X - w.x, Y - w.y)
		Be.strefa(X, Y, duza and 2.6 or 2.1, p, duza and sila(w, 27, 32) or sila(w, 17, 21), w, function(x, y) sypnij(x, y, 2, duza and 22 or 12, SKALY, duza and 8 or 6) G.wstrzas(duza and 7 or 4) G.dzwiek("g_p5lapa", 1, duza and .8 or 1) end, cPIA)
		spada("p5lapaK", X, Y, p, w)
		for i = -1, 1 do local x, y = G.kier(a + i * 38) local e = duza and 3.5 or 2.8 Be.strefa(X + x * e, Y + y * e, duza and 1.15 or .85, p + .13, sila(w, 13, 16), w, function(u, v) sypnij(u, v, .7, 3, SKALY, 4) end, cPIA) end
		q.nt = p + (duza and .45 or .22)
	end
	-- zagadka: znak nad głową i płyty z obrazkami. Na końcu bezpieczna jest tylko jedna płyta. Dobra odpowiedź obraża sfinksa tak, że długo dochodzi do siebie. Złoty pyta szybciej, po dwa razy, a w co trzeciej kłamie
	function S.p5pyta(w, dt, dx, dy, d, q, fa)
		local zl = w.typ == "p5sfinks2" local klam = w.stan == "p5klamie"
		local n, tq, tz = zl and 2 or 3, zl and 1.45 or 2.3, zl and .8 or 1
		if not w.bum then
			w.bum, q.ile, q.hp0 = true, 0, nil w.z = 0
			local zn = { 1, 2, 3, 4 } for i = 4, 2, -1 do local j = g:NextInteger(1, i) zn[i], zn[j] = zn[j], zn[i] end
			-- ustawienie płyt: równo dookoła kotka, w sali, nie na blokach i nie pod sfinksem
			local naj, nw = nil, -99 local ro = zl and 5 or 6.2
			for _ = 1, 26 do
				local a0, l, oc = los(0, 2 * pi), {}, 0
				local cx, cy = wSali(kot.x, kot.y, 13)
				for i = 1, n do local a = a0 + i * 2 * pi / n local x, y = wSali(cx + cos(a) * ro, cy + sin(a) * ro, 20) l[i] = { x, y } if G.wysokie(x, y) or G.zajete and G.zajete(x, y) then oc -= 30 end if not daleko(x, y, 3.6) then oc -= 10 end oc += min(0, sqrt((x - w.x) ^ 2 + (y - w.y) ^ 2) - 5) * 3 for j = 1, i - 1 do oc += min(0, sqrt((x - l[j][1]) ^ 2 + (y - l[j][2]) ^ 2) - 6.4) * 4 end end
				if oc > nw then naj, nw = l, oc end if oc >= 0 then break end
			end
			q.ply, q.dob = naj, g:NextInteger(1, n)
			local pok = q.dob if klam then pok = q.dob % n + 1 end -- kłamie: pokazuje złą
			for i, p in naj do p[3] = zn[i] stoi("p5ply" .. zn[i], p[1], p[2], tq + tz, w, function(e) return e.t > tq and i == q.dob and 1 or 0 end) sypnij(p[1], p[2], 1.6, 8, PIACH, 4) end
			stoi("p5zn" .. zn[pok], w.x + .7, w.y - .7, tq + tz, w, function(e) return floor(e.t * 7) % 4 end, zl and 9 or 8.7)
			w.rot = 45 G.dzwiek(klam and "g_p5klam" or "g_p5pyta", 1, zl and 1.2 or 1) G.wstrzas(2)
		end
		if q.ile == 0 and w.t > tq then
			q.ile, q.hp0 = 1, kot.hp + (kot.os or 0) local p = q.ply[q.dob]
			Be.stozek(p[1], p[2], 0, 180, 46, tz, sila(w, zl and 30 or 34, zl and 35 or 40), w, function()
				G.wstrzas(9) G.dzwiek("wielkie", 1, 1.2) G.dzwiek("g_p5blad", .9, 1)
				for i, e in q.ply or {} do if i ~= q.dob then sypnij(e[1], e[2], 2, 26, { D.ZB[e[3]][1], D.ZB[e[3]][2], BL }, 9) G.krag(e[1], e[2], 3.4, .4) end end
				for _ = 1, 16 do local a, r = los(0, 2 * pi), los(4, 15) sypnij(kot.x + cos(a) * r, kot.y + sin(a) * r, .6, 2, ISKRY, 7) end
			end, { od = 2.55, kolor = cZLO })
		end
		if w.t > tq + tz + .12 then
			local ok = q.hp0 and kot.hp > 0 and kot.hp + (kot.os or 0) >= q.hp0 - 1 q.ply = nil
			if ok then G.dzwiek("g_p5brawo", .9, 1) end
			q.ser = (q.ser or 1) - 1
			if q.ser > 0 then q.zag += 1 stan(w, zl and q.zag % 3 == 0 and "p5klamie" or "p5pyta") return end
			q.ser = nil okno(w, ok and (zl and 2 or 2.7) or 1)
		end
	end
	S.p5klamie = S.p5pyta
	-- wzrok: z oczu idą dwa promienie i rysują wokół kotka piramidę (potem słońce), z dwóch stron naraz. Gdy rysunek się zamknie, środek wybucha
	local function boki(q, cx, cy, a0, n, ro) -- dwie drogi po obwodzie wielokąta: od wierzchołka naprzeciw sfinksa w obie strony
		local pk = {} for i = 0, n do local a = a0 + i * 2 * pi / n pk[i] = { cx + cos(a) * ro, cy + sin(a) * ro } end
		if n == 3 then local m = { (pk[1][1] + pk[2][1]) / 2, (pk[1][2] + pk[2][2]) / 2 } return { { pk[0], pk[1], m }, { pk[0], pk[2], m } } end
		local a, b = {}, {} for i = 0, n / 2 do a[i + 1] = pk[i] b[i + 1] = pk[(n - i) % n] end return { a, b }
	end
	function S.p5laser(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.rys = true, 0, nil end
		local ile = fa == 1 and 1 or 2 local cykl = 2.75
		if q.ile < ile and w.t > .55 + q.ile * cykl then
			q.ile += 1 local n = q.ile == 1 and 3 or 8 local ro = n == 3 and 6.4 or 5
			local cx, cy = wSali(kot.x + G.zx(w, .4), kot.y + G.zy(w, .4), 17)
			local a0 = math.atan2(w.y - cy, w.x - cx) + (n == 3 and pi or 0)
			q.rys = { t = 0, v = n == 3 and 10.4 or 9.4, dr = boki(q, cx, cy, a0, n, ro), nr = { 1, 1 }, od = { 0, 0 }, p = {}, s = { 0, 0 } } w.rot = G.kat(cx - w.x, cy - w.y)
			local dl = n == 3 and (ro * 1.732 * 1.5) / 10.4 or 8 * ro * sin(pi / 8) / 9.4
			Be.strefa(cx, cy, n == 3 and 4.3 or 4.6, dl + .35, sila(w, 28, 33), w, function(x, y) G.wstrzas(7) G.dzwiek("wielkie", 1, 1.3) G.dzwiek("g_p5laser", 1, 1.3) sypnij(x, y, 3.4, 34, { PAL.czer, ZL, BL }, 9) G.krag(x, y, 6, .5) end, cLAS)
			G.dzwiek("g_p5laser", 1, 1)
		end
		local r = q.rys
		if r then
			local zyje = false
			for k = 1, 2 do local dr, i = r.dr[k], r.nr[k]
				if i < #dr then
					zyje = true local A, C = dr[i], dr[i + 1] local x, y = C[1] - A[1], C[2] - A[2] local l = max(.1, sqrt(x * x + y * y))
					if r.od[k] == 0 then table.insert(poc, { typ = "p5iskr", x = A[1], y = A[2], z = .2, vx = x / l * r.v, vy = y / l * r.v, t = 0, dl = l / r.v + .03, dmg = sila(w, 16, 20), kto = w, przez = true, r = .8 }) r.s[k] = 0 end
					r.od[k] += r.v * dt r.s[k] -= r.v * dt
					if r.s[k] <= 0 then r.s[k] = 1.25 local e = min(1, r.od[k] / l) local X, Y = A[1] + x * e, A[2] + y * e local u = Be.kaluza(X, Y, .85, 2.1, { dmg = sila(w, 7, 9), kolor = cLAS }) u.kto = w end
					if r.od[k] >= l then r.nr[k] += 1 r.od[k] = 0 end
				end
			end
			if not zyje then q.rys = nil end
		end
		if w.t > .55 + ile * cykl - .1 then q.rys = nil okno(w, 1.5) end
	end
	-- klatka: przysiada jak do zabawy i wpycha łapy w posadzkę, a one wychodzą wokół kotka. Jedna przerwa zostaje na ucieczkę, bo z góry leci największa łapa
	function S.p5lapy(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile = true, 0 end obrot(w, G.cel(w, dx, dy), 140 * dt)
		local ile = fa == 3 and 2 or 1
		if q.ile < ile and w.t > .5 + q.ile * 2.9 then
			q.ile += 1 local x, y, a0 = kot.x, kot.y, los(0, 6)
			for i = 0, 8 do local a = a0 + i * pi / 5.5 local X, Y = x + cos(a) * 4.1, y + sin(a) * 4.1
				if not G.wysokie(X, Y) then Be.strefa(X, Y, 1.35, .75, sila(w, 15, 19), w, function(u, v) stoi("p5lapaG", u, v, 2, w, function(p) return p.t < .08 and 0 or p.t < .16 and 1 or p.t > 1.86 and 0 or 2 end) sypnij(u, v, 1, 5, SKALY, 5) if i % 3 == 0 then G.dzwiek("rozpad", .7, .8) G.wstrzas(3) end end, cPIA) end
			end
			Be.strefa(x, y, 3.2, 2, sila(w, 31, 37), w, function(u, v) G.wstrzas(8) G.dzwiek("g_p5lapa", 1, .65) sypnij(u, v, 2.6, 30, SKALY, 9) end) G.dzwiek("grzeb", 1, .5)
			q.kl = { x, y }
		end
		if q.kl and w.t > .5 + (q.ile - 1) * 2.9 + 1.4 then spada("p5lapaK", q.kl[1], q.kl[2], .6, w) q.kl = nil end
		if w.t > .5 + ile * 2.9 - .5 then okno(w, 1.5) end
	end
	-- strąca obeliski jak kubki ze stołu: wyrastają na brzegu sali, a kamienna łapa puka w nie raz, drugi i spycha. Suną po prostej, aż na coś trafią: na mur, blok, kotka albo na samego sfinksa
	local VOB = 20
	function S.p5strac(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum, q.ile, q.puk, q.ob, q.ogl = true, 0, 0, {}, nil local a0 = los(0, 2 * pi)
			for i = 1, #OBE do for j = 0, 9 do local a = a0 + i * 2 * pi * 2 / #OBE + j * .11 local x, y = AX + cos(a) * 20, AY + sin(a) * 20
				if not G.wysokie(x, y) and not G.wysokie(x + 1, y) and not G.wysokie(x - 1, y) and not G.wysokie(x, y + 1) and not G.wysokie(x, y - 1) and daleko(x, y, 3) and (x - w.x) ^ 2 + (y - w.y) ^ 2 > 25 and (x - kot.x) ^ 2 + (y - kot.y) ^ 2 > 12 then table.insert(q.ob, { x, y }) stoi("p5kubek", x, y, OBE[#q.ob], w) break end
			end end
			G.dzwiek("g_kamien", 1, .8) G.wstrzas(5)
		end
		obrot(w, 45, 300 * dt)
		local n = q.puk + 1 local o = q.ob[n]
		if o and w.t > OBE[n] - .95 then
			q.puk = n local l = koty() local c = l[(n - 1) % #l + 1] local x, y = c[1] - o[1], c[2] - o[2] local r = max(.1, sqrt(x * x + y * y)) x, y = x / r, y / r
			-- tor kończy się na pierwszej przeszkodzie
			local dl, wS = 2, false while dl < 46 do local X, Y = o[1] + x * dl, o[2] + y * dl if (X - w.x) ^ 2 + (Y - w.y) ^ 2 < 5.3 then wS = true break end if G.wysokie(X, Y) then break end dl += .25 end
			table.insert(poc, { typ = "p5trac", x = o[1] - x * 2, y = o[2] - y * 2, z = 0, vx = x, vy = y, t = 0, dl = 1.5, stoi = true, kto = w }) G.dzwiek("g_p5stuk", .8, .8)
			Be.pas(o[1], o[2], G.kat(x, y), dl, 1.2, OBE[n] - w.t, 0, w, function()
				G.dzwiek("g_p5wlocz", 1, 1.3) G.dzwiek("g_p5lapa", .8, 1.2) G.wstrzas(3)
				table.insert(poc, { typ = "p5kubekL", x = o[1], y = o[2], z = 0, vx = x * VOB, vy = y * VOB, t = 0, dl = dl / VOB, dmg = sila(w, 21, 26), kto = w, przez = true, r = 1.3, po = function(X, Y)
					stoi("p5gruz", X, Y, 1.6, w) G.dzwiek("rozbicie", .9, .7) G.dzwiek("g_p5peka", .8, 1.1) G.wstrzas(5)
					if wS and w.stan == "p5strac" and (X - w.x) ^ 2 + (Y - w.y) ^ 2 < 12 then q.ogl = true end -- oberwał własnym kubkiem: dłużej dochodzi do siebie
				end })
			end, { kolor = cPIA, od = 1 })
		end
		if w.t > OBE[#OBE] + 1.7 then q.ob = nil okno(w, q.ogl and 2.8 or 1.7) end
	end
	-- tupnięcie: staje dęba i wali łapami, z sufitu lecą bloki i zostają jako osłony. Sam je potem rozdeptuje
	function S.p5lomot(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.bl = true, 0, {} local X, Y = przed(w, 1) Be.strefa(X, Y, 5, .85, sila(w, 25, 30), w, function(x, y) G.wstrzas(11) G.dzwiek("wielkie", 1, .6) G.dzwiek("rozpad", 1, .5) sypnij(x, y, 4, 36, SKALY, 9) G.krag(x, y, 7, .5) end, cPIA) end
		if w.t < .4 then obrot(w, G.cel(w, dx, dy), 200 * dt) end
		local n = 6 + fa
		if q.ile < n and w.t > .9 + q.ile * .13 then
			q.ile += 1 local i, zost = q.ile, #bloki() < 6
			local X, Y = kot.x + G.zx(w, .65), kot.y + G.zy(w, .65) if i > 1 then local a, r = los(0, 2 * pi), los(3.4, 9) X, Y = wSali(kot.x + cos(a) * r, kot.y + sin(a) * r, 20) end
			local wol = true for _, p in q.bl do if (p[1] - X) ^ 2 + (p[2] - Y) ^ 2 < 14 then wol = false end end
			if wol and not G.wysokie(X, Y) and daleko(X, Y, 3.7) and (X - w.x) ^ 2 + (Y - w.y) ^ 2 > 20 then
				table.insert(q.bl, { X, Y }) Be.strefa(X, Y, 1.9, 1.05, sila(w, 21, 26), w, function(x, y) G.wstrzas(4) G.dzwiek("uderzenie", .9, .7) sypnij(x, y, 1.4, 9, SKALY, 6) if zost then stoi("p5blok", x, y, 45, w) end end) spada("p5blokS", X, Y, 1.05, w)
			end
		end
		if w.t > 3 then okno(w, 1.3) end
	end

	-- ---------- złoty ----------
	local function lec(w, x, y, v, dt) local a, b = x - w.x, y - w.y local d = sqrt(a * a + b * b) if d < .05 then return true end local k = min(1, v * dt / d) w.x, w.y = w.x + a * k, w.y + b * k return k >= 1 end
	-- zwykły atak: trzy przeloty po bokach złotego trójkąta, a na koniec błyska jego środek
	function S.p5trzy(w, dt, dx, dy, d, q)
		if not w.bum then
			w.bum, q.ile = true, 0 local a0 = math.atan2(w.y - kot.y, w.x - kot.x) q.tr = {}
			for i = 0, 3 do local a = a0 + i % 3 * 2 * pi / 3 q.tr[i + 1] = { wSali(kot.x + cos(a) * 6.6, kot.y + sin(a) * 6.6, 21) } end
			local cx, cy = 0, 0
			for i = 1, 3 do
				local A, C = q.tr[i], q.tr[i + 1] cx += A[1] / 3 cy += A[2] / 3 local x, y = C[1] - A[1], C[2] - A[2] local l = max(1, sqrt(x * x + y * y))
				Be.pas(A[1], A[2], G.kat(x, y), l, 1.35, .7 + (i - 1) * .36, sila(w, 18, 22), w, function() G.dzwiek("przewrot", 1, .8 + i * .12) for k = 1, 5 do sypnij(A[1] + x * k / 6, A[2] + y * k / 6, .5, 2, ISKRY, 5) end end, { kolor = cZLO })
			end
			Be.strefa(cx, cy, 3.3, 2.15, sila(w, 25, 30), w, function(x, y) G.wstrzas(6) G.dzwiek("g_p5blask", 1, 1) sypnij(x, y, 2.6, 30, ISKRY, 9) G.krag(x, y, 5, .5) end, cZLO) G.dzwiek("g_p5skrz", .9, .8)
		end
		local t = w.t
		if t < .62 then lec(w, q.tr[1][1], q.tr[1][2], 26, dt) w.rot = G.kat(q.tr[2][1] - q.tr[1][1], q.tr[2][2] - q.tr[1][2])
		elseif t < 1.78 then
			local i = min(3, floor((t - .66) / .36) + 1) i = max(1, i) local e = math.clamp((t - .66 - (i - 1) * .36) / .24, 0, 1) local A, C = q.tr[i], q.tr[i + 1]
			w.x, w.y, w.rot = A[1] + (C[1] - A[1]) * e, A[2] + (C[2] - A[2]) * e, G.kat(C[1] - A[1], C[2] - A[2])
		else obrot(w, G.cel(w, dx, dy), 400 * dt) end
		if t > 2.4 then q.tr = nil wolny(w, .55) end
	end
	-- odłamki kamienia, które krążą wokół niego, odlatują i składają się w ściany. Zza ścian trzeba przeczekać wachlarze piór, a potem ściany się rozpadają
	function S.p5sciany(w, dt, dx, dy, d, q)
		if not w.bum then
			w.bum, q.ile, q.kat, q.str, q.sc = true, 0, math.atan2(w.y - AY, w.x - AX), g:NextInteger(0, 1) * 2 - 1, {}
			G.dzwiek("g_p5kamlot", 1, 1) local a0 = los(0, 6) local cx, cy = wSali(kot.x, kot.y, 6)
			for i = 0, 4 do local a = a0 + i * 2 * pi / 5 local X, Y = cx + cos(a) * 5.4, cy + sin(a) * 5.4
				for k = -1, 1 do local x, y = X - sin(a) * k * 1.5, Y + cos(a) * k * 1.5
					if not G.wysokie(x, y) then
						table.insert(poc, { typ = "p5odl", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = x, Y = y, t = 0, dl = .75, kto = w })
						Be.strefa(x, y, 1.1, .8, sila(w, 11, 14), w, function(u, v) stoi("p5scian", u, v, 5.1, w, function(p) return p.t < .07 and 0 or p.t < .14 and 1 or p.t > 4.95 and 0 or 2 end) sypnij(u, v, .8, 3, SKALY, 4) if k == 0 then G.wstrzas(3) G.dzwiek("uderzenie", .7, .8) end end, cPIA) table.insert(q.sc, { x, y })
					end
				end
			end
		end
		-- krąży dookoła sali
		if w.t > .5 and w.t < 5.7 then q.kat += q.str * .62 * dt lec(w, AX + cos(q.kat) * 13, AY + sin(q.kat) * 12, 15, dt) end
		obrot(w, G.cel(w, dx, dy), 500 * dt)
		if q.ile < 6 and w.t > 1.5 + q.ile * .68 then
			q.ile += 1 local a = G.cel(w, dx, dy) + (q.ile % 2 == 0 and 5 or 0) G.dzwiek("g_p5pior", .8, .9 + q.ile * .03)
			for i = -4, 4 do local x, y = G.kier(a + i * 10) table.insert(poc, { typ = "p5zpior", x = w.x + x * 2, y = w.y + y * 2, z = 1.1, vx = x * 13, vy = y * 13, t = 0, dl = 1.9, dmg = sila(w, 14, 18), kto = w, r = .85, fr = function() return floor(G.kat(x, y) / 45 + .5) % 8 end }) end
		end
		if q.ile == 6 and w.t > 5.35 then
			q.ile = 7 for i, p in q.sc do Be.strefa(p[1], p[2], 1.5, .62, sila(w, 15, 19), w, function(u, v) sypnij(u, v, 1, 5, SKALY, 6) table.insert(poc, { typ = "p5odl", x = u, y = v, z = 1, X0 = u, Y0 = v, X = w.x, Y = w.y, t = 0, dl = .5, kto = w }) if i % 4 == 0 then G.wstrzas(3) G.dzwiek("rozpad", .7, 1) end end, cPIA) end q.sc = {}
		end
		if w.t > 6.5 then okno(w, 1.7) end
	end
	-- odwraca klepsydrę: fala czasu z przerwą, a dzień zamienia się w noc albo noc w dzień. W dzień biją słupy słońca, w nocy zapalają się gwiazdy
	function S.p5klep(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.sl = true, 0, 0 w.rot = 45 G.dzwiek("g_p5klep", 1, 1) end
		if q.ile == 0 and w.t > .95 then
			q.ile = 1 w.fazaB = fa == 1 and 2 or 1 G.dzwiek("g_gong", 1, w.fazaB == 2 and .6 or 1) G.wstrzas(7) G.krag(w.x, w.y, 8, .6)
		end
		if q.ile > 0 and q.ile < 3 and w.t > .95 + (q.ile - 1) * .95 then
			local s = q.ile == 1 and 1 or -1 q.ile += 1 q.kk = q.kk or (g:NextInteger(0, 1) * 2 - 1) local ga = G.cel(w, dx, dy) + q.kk * s * 55
			Be.fala(w.x, w.y, 2, 32, 11, sila(w, 20, 25), w, { rot = ga + 180, luk = 152, kolor = cZLO })
		end
		if w.fazaB == 2 then if w.t > 2.7 then q.kk = nil q.ile = 3 stan(w, "p5gwiazdy") end return end
		if w.t > 2.3 and q.ile == 3 and q.sl < 7 and w.t > 2.3 + q.sl * .4 then
			q.sl += 1 local X, Y = wSali(kot.x + G.zx(w, .6), kot.y + G.zy(w, .6), 22)
			Be.strefa(X, Y, 2, .8, sila(w, 19, 24), w, function(x, y) stoi("p5slup", x, y, .42, w, function(p) return min(3, floor(p.t * 10)) end) G.dzwiek("g_p5blask", .7, 1.2) G.wstrzas(2) sypnij(x, y, 1.4, 8, ISKRY, 7) end, cSLO)
		end
		if w.t > 6 then q.kk = nil okno(w, 1.5) end
	end
	-- noc: rysuje gwiazdą na pazurze. Na posadzce zapalają się gwiazdy, linie między nimi składają się w kota, a potem wybuchają w tej samej kolejności, w jakiej powstały. Trzy koty, jeden po drugim
	function S.p5gwiazdy(w, dt, dx, dy, d, q)
		if not w.bum then w.bum, q.ile, q.lin, q.nt = true, 0, nil, .3 G.dzwiek("g_p5skrz", 1, .6) end
		obrot(w, 45, 400 * dt) if q.mx then lec(w, q.mx, q.my, 17, dt) end
		q.nt -= dt
		if not q.lin and q.nt <= 0 then
			if q.ile >= 3 then q.mx = nil okno(w, 2) return end
			q.ile += 1 q.fig = (q.fig or 0) % #FIG + 1 local f, l = FIG[q.fig], koty() local c = l[(q.ile - 1) % #l + 1]
			-- kot z gwiazd leży tak, żeby środek którejś linii wypadł pod kotkiem gracza
			local k = f.l[g:NextInteger(1, #f.l)] local A, C = f.p[k[1]], f.p[k[2]] local u, v = (A[1] + C[1]) / 2, (A[2] + C[2]) / 2
			q.cx, q.cy = wSali(c[1] - (u + v) * .7071, c[2] - (u - v) * .7071, 15) q.lin, q.nt = 0, 0
			q.mx, q.my = wSali(q.cx - 9.2, q.cy + 9.2, 19) G.dzwiek("g_p5czar", .8, 1 + q.ile * .1)
		end
		while q.lin and q.nt <= 0 do
			q.lin += 1 q.nt += KRE local f = FIG[q.fig] local k = f.l[q.lin]
			if not k then q.lin, q.nt = nil, 2.15 - #f.l * KRE break end
			local A, C = f.p[k[1]], f.p[k[2]] local x, y, X, Y = q.cx + (A[1] + A[2]) * .7071, q.cy + (A[1] - A[2]) * .7071, q.cx + (C[1] + C[2]) * .7071, q.cy + (C[1] - C[2]) * .7071
			local cz, nr = CZG[q.ile], q.lin local r = sqrt((X - x) ^ 2 + (Y - y) ^ 2)
			table.insert(poc, { typ = "p5linia", x = x, y = y, z = .1, X0 = x, Y0 = y, X = X, Y = Y, t = 0, dl = cz + .3, r = cz, stoi = true, kto = w })
			Be.pas(x, y, G.kat(X - x, Y - y), r, SZG, cz, sila(w, 24, 29), w, nr % 3 == 1 and function() G.dzwiek("g_p5blask", .8, .9 + nr * .04) G.wstrzas(3) end or nil, { kolor = cZLO })
			if nr % 2 == 1 then G.dzwiek("g_p5znak", .5, 1.2 + nr * .05) end
		end
	end

	-- popisowe ataki po kolei; pierwszy raz zawsze w tej samej kolejności, żeby dało się ich nauczyć
	local POPIS = { { "p5pyta", "p5laser", "p5lomot" }, { "p5lapy", "p5pyta", "p5laser", "p5lomot" }, { "p5strac", "p5pyta", "p5lapy", "p5lomot", "p5laser" } }
	function B.RU.p5sfinks(w, dt, dx, dy, d, gon)
		w.t += dt
		local q = mozg(w) local e = w.hp / w.mhp local fa = e > .66 and 1 or e > .33 and 2 or 3
		if (w.fazaB or 1) ~= fa then w.fazaB, q.sp = fa, 0 end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		if not gon then return true end
		w.odp = max(0, (w.odp or .8) - dt)
		local r = obrot(w, G.cel(w, dx, dy), 130 * dt)
		if w.odp <= 0 then
			if q.nr % 2 == 0 and abs(r) > 60 then return end
			q.nr += 1
			if q.nr % 2 == 1 and d < 17 then stan(w, "p5kropka") return end
			local l = POPIS[fa] q.sp += 1 local s = l[(q.sp - 1) % #l + 1] if s == "p5pyta" then q.zag += 1 q.ser = 1 end stan(w, s) return
		end
		if d > 5.4 then w.stan = "idzie" gonKota(w, dx, dy, 3.6, dt) local h = floor(w.faza * .75 / 4) if h ~= q.kr then q.kr = h G.dzwiek("g_p5krok", .7, los(.9, 1.1)) G.wstrzas(1.6) end else w.stan = "stoi" end
	end
	local POPIS2 = { { "p5sciany", "p5pyta", "p5klep" }, { "p5pyta", "p5sciany", "p5klep" } }
	local NIZ = { p5pyta = true, p5klamie = true, p5oglusz = true, p5klep = true }
	function B.RU.p5sfinks2(w, dt, dx, dy, d, gon)
		w.t += dt
		local q = mozg(w) w.fazaB = w.fazaB == 2 and 2 or 1
		local cel = NIZ[w.stan] and 0 or .9 + sin(G.czas() * 2.4) * .18 w.z += (cel - w.z) * min(1, dt * 9)
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, w.fazaB) return end
		if not gon then if G.wysokie(w.x, w.y) then lec(w, AX, AY, 9, dt) return end return true end -- przelot skończony w murze: kraty uznają go za odciętego, więc najpierw wylatuje na salę
		w.odp = max(0, (w.odp or .6) - dt)
		obrot(w, G.cel(w, dx, dy), 340 * dt)
		if w.odp <= 0 then
			q.nr += 1
			if q.nr % 2 == 1 and d < 18 then stan(w, "p5trzy") return end
			local l = POPIS2[w.fazaB] if q.dz ~= w.fazaB then q.dz, q.sp = w.fazaB, 0 end q.sp += 1 local s = l[(q.sp - 1) % #l + 1]
			if s == "p5pyta" then q.zag += 1 q.ser = 2 if q.zag % 3 == 0 then s = "p5klamie" end end stan(w, s) return
		end
		w.stan = "idzie" w.faza += dt * 9
		if d > 4.6 then local X, Y = wSali(w.x + dx, w.y + dy, 21) lec(w, X, Y, 7.4, dt) end
	end
end

-- ---------- sceny ----------
-- wejście: otwiera oczy, przeciąga się jak każdy kot po drzemce, tyle że trzytysiącletniej, i ryczy
B.SCENKI.p5sfinks = { dl = 5, im = 3.3, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.rot, w.z, w.fazaB, w.stan = w.dx, w.dy, 45, 0, 1, "scena"
	if t < 1.1 then w.an, w.fr = "lezy", t < .35 and 1 or 2 if N.raz("a") then G.dzwiek("g_p5sfinks", 1, .8) G.wstrzas(4) N.pyl(w.x, w.y, 3, 20, PIACH, 4, 3) end
	elseif t < 2.6 then w.an, w.fr = "lapy", floor(t * 5) % 2 if N.raz("b") then G.dzwiek("g_kamien", 1, .6) G.wstrzas(5) N.pyl(w.x, w.y, 3.4, 40, SKALY, 6, 2) end if N.raz("b" .. floor(t * 4)) then N.pyl(w.x, w.y, 3, 6, PIACH, 3, 3) end
	elseif t < 3.2 then w.an, w.fr = "stoi", floor(t * 6) % 4 if N.raz("c") then G.dzwiek("g_p5krok", 1, .8) G.wstrzas(5) end
	else w.an, w.fr = "ryczy", floor(t * 9) % 2 if N.raz("d") then G.dzwiek("g_lew", 1, .55) G.dzwiek("wielkie", 1, .6) G.wstrzas(12) G.krag(w.x, w.y, 8, .6) G.krag(w.x, w.y, 5, .5) N.pyl(w.x, w.y, 4, 60, SKALY, 10, 2) end end
end }
local function sprzataj() if Be_ then for i = #Be_.poc, 1, -1 do local p = Be_.poc[i] if D.POC[p.typ] then table.remove(Be_.poc, i) end end table.clear(Be_.prom) table.clear(Be_.kal) table.clear(Be_.strefy) end end
-- przemiana: pęknięcia, z których bije złoto, i spod kamienia wychodzi ten prawdziwy
B.PRZEM.p5sfinks = { dl = 6.6, zm = 3.5, im = 4.9, pod = "the stone was just pajamas", f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.rot, w.z, w.stan = w.sx, w.sy, 45, 0, "scena"
	if N.raz("cz") then sprzataj() end
	if t < 3.5 then
		w.skl = t < .7 and 0 or t < 1.9 and 1 or 2 w.an, w.fr = t < 1.9 and "oglusz" or "siedzi", floor(t * (t < 1.9 and 2 or 9)) % (t < 1.9 and 2 or 4)
		if t > .7 and N.raz("p1") then G.dzwiek("g_p5peka", 1, 1.2) G.wstrzas(5) N.pyl(w.x, w.y, 2.4, 20, SKALY, 6, 3) end
		if t > 1.9 and N.raz("p2") then G.dzwiek("g_p5peka", 1, .9) G.dzwiek("g_gong", .7, 1.3) G.wstrzas(8) N.pyl(w.x, w.y, 2.6, 34, SKALY, 8, 3) end
		if t > 1.9 and N.raz("i" .. floor(t * 8)) then N.pyl(w.x, w.y, 1.8, 7, ISKRY, 7, 4) G.wstrzas(2 + (t - 1.9) * 4) G.krag(w.x, w.y, 3 + (t - 1.9) * 3, .3) end
	else
		w.skl = nil
		if N.raz("bum") then
			G.dzwiek("wielkie", 1, .7) G.dzwiek("rozbicie", 1, .6) G.dzwiek("g_p5blask", 1, .8) G.wstrzas(14) N.pyl(w.x, w.y, 3, 60, SKALY, 12, 3) N.pyl(w.x, w.y, 2, 50, ISKRY, 12, 4) for i = 1, 3 do G.krag(w.x, w.y, 3 + i * 3, .4 + i * .12) end
			for i = 0, 9 do local a = i * pi / 5 table.insert(G.poc(), { wy = true, typ = "p5odl", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = w.x + cos(a) * 9, Y = w.y + sin(a) * 9, t = 0, dl = .8 }) end
		end
		if t < 4.3 then w.an, w.fr = "lapy", 0 if N.raz("i" .. floor(t * 8)) then N.pyl(w.x, w.y, 2.4, 8, ISKRY, 5, 1) end
		elseif t < 4.9 then w.an, w.fr = "leci", floor(t * 7) % 4 w.z = min(1, (t - 4.3) * 2) if N.raz("sk") then G.dzwiek("g_p5skrz", 1, .6) end
		else w.an, w.fr = "ryczy", floor(t * 9) % 2 w.z = max(0, 1 - (t - 4.9) * 5) if N.raz("ryk") then G.dzwiek("g_lew", 1, .8) G.dzwiek("wielkie", 1, .8) G.wstrzas(12) G.krag(w.x, w.y, 9, .6) G.krag(w.x, w.y, 5, .5) N.pyl(w.x, w.y, 4, 50, ISKRY, 9, 3) end end
	end
end }
-- śmierć: siada, zamyka oczy i od czubka uszu rozsypuje się w złoty piach. Piach płynie do Bramy Czasu, a za nim kamera
local KOP = nil -- kopiec, który po nim zostaje: { x, y, e }
B.SMIERC.p5sfinks2 = { dl = 7.4, tempo = .45, cicho = true, f = function(w, t, N)
	local G = N.G local F = require(script.Parent.Pus5f)
	if N.raz("p") then sprzataj() w.wx, w.wy = w.x, w.y G.dzwiek("g_p5peka", 1, 1.5) G.wstrzas(9) N.pyl(w.x, w.y, 2.4, 40, ISKRY, 9, 3) end
	w.x, w.y, w.z, w.rot, w.stan, w.pod = w.wx, w.wy, max(0, .9 - t * 3), 45, "scena", nil
	if t < 1.5 then w.an, w.fr, w.skl = "oglusz", floor(t * 4) % 2, nil
	else
		local e = min(1, (t - 1.5) / 3) w.an, w.fr, w.skl = "siedzi", 0, e KOP = { w.wx, w.wy, e }
		if N.raz("s") then G.dzwiek("g_p5sypie", 1, 1) end
		if e < 1 and N.raz("k" .. floor(t * 14)) then N.pyl(w.x, w.y, 1.7, 7, PIACH, 3.4, max(.4, 6.4 * (1 - e))) end
		if t > 2.6 then
			-- smuga piachu do bramy; kamera jedzie za nią
			local u = min(1, (t - 3.2) / 1.9) u = max(0, u) u = u * u * (3 - 2 * u) w.sx, w.sy = w.wx + (F.CX - w.wx) * u, w.wy + (F.CY - w.wy) * u
			if t < 6.4 and N.raz("m" .. floor(t * 22)) then local z = (t * 1.6) % 1 for i = 0, 2 do local v = (z + i / 3) % 1 G.kostka(w.wx + (F.CX - w.wx) * v + g:NextNumber(-.5, .5), w.wy + (F.CY - w.wy) * v + g:NextNumber(-.5, .5), 1 + sin(v * pi) * 3, PIACH[g:NextInteger(1, 3)], 2) end end
			if t > 5.2 and N.raz("g") then G.dzwiek("g_gong", 1, .7) G.dzwiek("g_p5czar", .8, .7) G.wstrzas(5) G.krag(F.CX, F.CY, 6, .8) for _ = 1, 40 do G.kostka(F.CX + g:NextNumber(-2, 2), F.CY + g:NextNumber(-2, 2), g:NextNumber(1, 7), ISKRY[g:NextInteger(1, 3)], 6) end end
		end
	end
end }

-- ---------- który obrazek ----------
local LAP = { po = 0 } -- łapa, która właśnie spada: e = jak nisko już jest (0..1), po = ile jeszcze leży na posadzce
local MOJ = {} -- [1 kamienny, 2 złoty][klucz] = obrazek; trzyma się tylko tego, który właśnie walczy
local function obraz(fa, k, f, ...) local m = MOJ[fa] if not m then m = {} MOJ[fa] = m MOJ[3 - fa] = nil end local s = m[k] if not s then s = f(...) m[k] = s end return s end
function B.klatka(fa, an, f, r, pek)
	if an ~= "idzie" and an ~= "leci" then r = floor((r + 1) / 2) % 8 * 2 end
	pek = fa == 1 and pek or 0
	return obraz(fa, `{an}{r}/{f}/{pek}`, D.sfinks, r * 22.5, an, f, fa == 2, pek > 0 and pek or nil)
end
function B.poza(w, czas)
	local st, t, zl = w.stan, w.t, w.typ == "p5sfinks2"
	local f2, f4 = floor(czas * 6) % 2, floor(czas * 3 + (w.faza or 0) * 0) % 4
	if st == "scena" then return w.an or "siedzi", w.fr or 0
	elseif st == "stoi" and not w.zly and not zl then return "lezy", 0
	elseif st == "idzie" then return zl and "leci" or "idzie", zl and floor(czas * 7) % 4 or floor(w.faza * .75) % 8
	elseif st == "ryczy" then return "ryczy", floor(czas * 9) % 2
	elseif st == "p5oglusz" then return "oglusz", floor(czas * 2.4) % 2
	elseif st == "p5kropka" then if LAP.e then return "pac", LAP.e < .5 and 0 or 1 elseif LAP.po > 0 then return "pac", 2 end return "czai", floor(czas * 7) % 2
	elseif st == "p5pyta" then return "pyta", f2
	elseif st == "p5klamie" then return "klamie", floor(czas * 9) % 4
	elseif st == "p5laser" then return "laser", f2
	elseif st == "p5lapy" then return "lapy", floor(czas * 5) % 2
	elseif st == "p5strac" then local f = 0 for _, o in OBE do if t > o - .12 and t < o + .28 then f = t < o and 1 or 2 end end return "strac", f
	elseif st == "p5lomot" then return "lomot", t < .45 and 0 or t < .82 and 1 or 2
	elseif st == "p5trzy" then if t > .62 and t < 1.78 then return "pika", 0 end return "leci", floor(czas * 9) % 4
	elseif st == "p5sciany" then if t < .5 then return "ryczy", f2 end return "leci", floor(czas * 7) % 4
	elseif st == "p5klep" then return "klep", t < .7 and 0 or t < .95 and 1 or 2
	elseif st == "p5gwiazdy" then return "rysuje", floor(czas * 4) % 2 end
	return zl and "leci" or "siedzi", zl and floor(czas * 6) % 4 or f4
end
local SYP = {}
function B.rysuj(w, czas, r)
	local fa = w.typ == "p5sfinks2" and 2 or 1
	local an, f = B.poza(w, czas)
	if fa == 2 and w.kona and w.skl then -- rozsypuje się
		local n = floor(w.skl * 14) if n >= 14 then return nil end
		if not SYP[n] then SYP[n] = D.sypie(B.klatka(2, "siedzi", 0, 2), n / 14) end return SYP[n]
	end
	return B.klatka(fa, an, f, r, w.stan == "scena" and w.skl or 0)
end
-- co policzyć zawczasu, po jednym obrazku na klatkę gry
local GRZ = { { { "idzie", 8, 1 }, { "siedzi", 4, 2 }, { "pac", 3, 2 }, { "czai", 2, 2 }, { "strac", 3, 8 }, { "pyta", 2, 8 }, { "laser", 2, 2 }, { "lomot", 3, 2 }, { "lapy", 2, 2 } }, { { "leci", 4, 1 }, { "pika", 1, 2 }, { "pyta", 2, 8 }, { "klamie", 4, 8 }, { "klep", 3, 8 }, { "rysuje", 2, 8 }, { "oglusz", 2, 2 } } }
-- to samo dla nowych pocisków: { nazwa, ile klatek }
local GRP = { { { "p5kropka", 3 }, { "p5kubek", 12 }, { "p5kubekL", 16 }, { "p5trac", 24 }, { "p5gruz", 1 } }, { { "p5linia", 4 } } }
local gn, gfa, gt = 0, 0, 0
local function grzej(fa, scena)
	if fa ~= gfa then gfa, gn = fa, 0 end
	gt += 1 if not scena and gt % 3 > 0 then return end
	local od = 0
	for _, q in GRZ[fa] do local ile = 16 // q[3] local n = q[2] * ile if gn - od < n then local r = (gn - od) % ile * q[3] if ile == 2 then r = 2 end B.klatka(fa, q[1], (gn - od) // ile, r, 0) gn += 1 return end od += n end
end

-- ---------- haki ----------
local boss, noc = nil, 0
local cNOC, cPIA, cPAP, cBL, cZL = kol(PAL.pnoc), kol(PAL.pterakj), kol(PAP), kol(BL), kol(ZL)
-- klatki nowych pocisków liczone z czasu i kierunku, żeby gość widział to samo co gospodarz (sieć ich nie przysyła)
local function kier8(p) return p.vx and floor(G_.kat(p.vx, p.vy) / 45 + .5) % 8 or 0 end -- sieć pyta o klatkę samym czasem, bez kierunku
local function pcha(t) return (t < .16 or t > 1.34) and 0 or (t > .34 and t < .44 or t > .62 and t < .72 or t > .93) and 2 or 1 end
local FR = {
	p5kropka = function() return 0 end, p5gruz = function() return 0 end,
	p5kubek = function(p) return p.pch and 4 + p.pch or min(3, floor(p.t * 7)) end,
	p5kubekL = function(p) return kier8(p) * 2 + floor(p.t * 12) % 2 end,
	p5trac = function(p) return kier8(p) * 3 + pcha(p.t) end,
	p5linia = function(p) return floor(p.t * 9 + (p.X0 or 0)) % 4 end,
}
function B.podloga(ekran, O)
	if noc > .02 and kot_ then local X, Y = ekran(kot_.x, kot_.y) O.noc(X, Y, 20 - 11 * noc, noc * .82, cNOC) end
	if boss then for _, p in Be_.poc do
		if p.typ == "p5linia" then -- linia między gwiazdami świeci ponad nocą, a im bliżej wybuchu, tym jest grubsza
			local x, y = p.X - p.X0, p.Y - p.Y0 local d = max(.1, sqrt(x * x + y * y)) x, y = x / d * .7071, y / d * .7071 local X, Y = ekran(p.X0, p.Y0) local e = p.t / p.r
			if e < 1 then O.pasmo(X, Y, x + y, x - y, 0, d * min(1, p.t * 9), .12 + .16 * e * e, 1, e > .75 and cPAP or cBL, cPAP) if e > .25 then O.pasmo(X, Y, x + y, x - y, 0, d, SZG, (e - .25) * .9, cZL, cZL) end
			else O.pasmo(X, Y, x + y, x - y, -.3, d + .3, SZG * max(.2, 1.15 - (p.t - p.r) * 3.4), 1, cZL, cPAP) end
		elseif p.typ == "p5kubekL" then -- tor widać do końca, dopóki obelisk jedzie
			local v = sqrt(p.vx * p.vx + p.vy * p.vy) local x, y = p.vx / v * .7071, p.vy / v * .7071 local X, Y = ekran(p.x, p.y) O.pasmo(X, Y, x + y, x - y, 0, max(.1, (p.dl - p.t) * v), 1.2, .3, cPIA, cPIA)
		end
	end end
	if boss and boss.hp > 0 and boss.typ == "p5sfinks2" and boss.z > .25 and not boss.pod and boss.stan ~= "p5klep" then local X, Y = ekran(boss.x, boss.y) O.krag(X, Y, 2.1, 1, R.INK) end
end
-- kropla światła bez konturu: z takich kropel układa się promień z oczu. Leży na wierzchu, żeby nie ginęła za plecami
local function blask(f)
	local n = f == 0 and 11 or 9 local s = { w = n, h = n, col = buffer.create(n * n * 4), z = buffer.create(n * n), ox = -(n // 2), oy = -(n // 2) }
	local c, zl, bi = kol(PAL.czer), kol(PAL.zloto), kol(PAL.papier) local m = n // 2
	for y = 0, n - 1 do for x = 0, n - 1 do local d = sqrt((x - m) ^ 2 + (y - m) ^ 2) if d <= m + .3 then buffer.writeu32(s.col, (y * n + x) * 4, d < 1.6 and bi or d < 3 and zl or c) buffer.writeu8(s.z, y * n + x, 250) end end end
	return s
end
function B.duszki(dodaj, duszek, czas)
	if KOP then local f = min(3, floor(KOP[3] * 4)) if KOP[3] > .15 then dodaj(duszek("p5kopiec" .. f, D.kopiec, f), { x = KOP[1], y = KOP[2] }, 0) end end
	local w = boss if not w or w.hp <= 0 and not w.kona then return end
	-- odłamki krążą wokół złotego
	if w.typ == "p5sfinks2" and not w.pod and not w.kona and w.stan ~= "scena" and w.stan ~= "p5sciany" then for i = 0, 5 do local a = czas * 1.7 + i * pi / 3 local f = floor(czas * 6 + i) % 8 dodaj(duszek("bep5odl" .. f, D.POC.p5odl, f), { x = w.x + cos(a) * 3.7, y = w.y + sin(a) * 3.7 }, 1.6 + sin(czas * 2 + i * 2) * .5) end end
	-- kropka biegnie po swoim odcinku, a gdy stoi, drży; ciągnie za sobą smugę
	if w.stan == "p5kropka" then for _, p in Be_.poc do if p.typ == "p5kropka" then
		local e = min(1, p.t / (p.dl - .02)) local x, y = p.X - p.X0, p.Y - p.Y0 local bieg = x * x + y * y > .01
		p.x, p.y = p.X0 + x * e, p.Y0 + y * e
		if bieg then for i = 1, 3 do local u = e - i * .13 if u > 0 then local f = i == 1 and 1 or 2 dodaj(duszek("bep5kropka" .. f, D.POC.p5kropka, f), { x = p.X0 + x * u, y = p.Y0 + y * u }, .01) end end
		else p.x += sin(czas * 47) * .09 p.y += cos(czas * 39) * .09 end
	end end end
	-- obrazki nowych pocisków liczą się przed walką, po jednym na klatkę
	local l, n = GRP[w.typ == "p5sfinks2" and 2 or 1], GRP.n or 0 if GRP.l ~= l then GRP.l, n = l, 0 end
	for _, q in l do if n < q[2] then duszek("be" .. q[1] .. n, D.POC[q[1]], n) GRP.n = (GRP.l == l and GRP.n or 0) + 1 break end n -= q[2] end
	-- promienie z oczu do miejsca, które właśnie rysują
	if w.stan == "p5laser" and Be_ then
		local k, X, Y = -1, G_.kier(w.rot)
		for _, p in Be_.poc do if p.typ == "p5iskr" and k < 2 then
			local x, y = w.x + X * 3 - Y * k * .5, w.y + Y * 3 + X * k * .5
			local l = sqrt((p.x - x) ^ 2 + (p.y - y) ^ 2) local n = math.clamp(ceil(l * 2.6), 8, 44)
			for i = 0, n do local e = (i + czas * 12 % 1) / (n + 1) local f = (i + floor(czas * 12)) % 3 == 0 and 0 or 1 dodaj(duszek("p5bl" .. f, blask, f), { x = x + (p.x - x) * e, y = y + (p.y - y) * e }, 2.75 * (1 - e) + .3) end k += 2
		end end
	end
end
-- bloki, łapy i ściany stoją naprawdę: wpisują się w kolizje sali na każdym komputerze, a gdy znikną, sala wraca do siebie
local POLE = { p5blok = 1.25, p5lapaG = 1.2, p5scian = .8, p5kubek = .9 }
local STO = {}
local UCZ = {}
local Ka, Ob = nil, nil
local function wbij(p)
	local r, b, l = POLE[p.typ], Ob.kolizje, {}
	for x = p.x - r, p.x + r, .5 do for y = p.y - r, p.y + r, .5 do local i, j = floor((x + 85) * 2), floor((y + 85) * 2) if i >= 0 and j >= 0 and i < 340 and j < 340 then local k = j * 340 + i if buffer.readu8(b, k) == 0 then buffer.writeu8(b, k, 2) table.insert(l, k) end end end end
	STO[p] = { b, l } Ka.wersjaT = (Ka.wersjaT or 0) + 1
	for _, o in { kot_, boss } do if o and o.x and abs(o.x - p.x) < r + .3 and abs(o.y - p.y) < r + .3 then o.x, o.y = G_.wolne(o.x, o.y) end end
end
local function wyjmij(p) local s = STO[p] STO[p] = nil for _, k in s[2] do buffer.writeu8(s[1], k, 0) end if Ka then Ka.wersjaT = (Ka.wersjaT or 0) + 1 end end
function B.krok(dt)
	if not G_ then return end
	if not Ka then Ka, Ob = require(script.Parent.Kampania), require(script.Parent.Obraz) end
	boss = nil for _, w in G_.wrogowie do if w.typ == "p5sfinks" or w.typ == "p5sfinks2" then boss = w break end end
	local jest = {}
	WLK.x, WLK.y = nil, nil if kot_.hp > 0 then WLK.x, WLK.y = kot_.x, kot_.y end
	LAP.po -= dt if LAP.e then LAP.e, LAP.po = nil, .26 end
	for i = #Be_.poc, 1, -1 do local p = Be_.poc[i]
		local fr = FR[p.typ]
		if fr then
			p.fr = fr
			if p.typ == "p5trac" then local pch = pcha(p.t) == 2 for _, o in Be_.poc do if o.typ == "p5kubek" and (o.x - p.x) ^ 2 + (o.y - p.y) ^ 2 < 6 then o.pch = pch and kier8(p) or nil end end
			elseif p.typ == "p5kubekL" then if g:NextNumber() < dt * 45 then G_.kostka(p.x + g:NextNumber(-.8, .8), p.y + g:NextNumber(-.8, .8), .2, PIACH[g:NextInteger(1, 3)], 3) end
			elseif p.typ == "p5gruz" and not p.pyl then p.pyl = true for _ = 1, 22 do G_.kostka(p.x + g:NextNumber(-1, 1), p.y + g:NextNumber(-1, 1), g:NextNumber(.2, 2.6), SKALY[g:NextInteger(1, 4)], 7) end
			elseif p.typ == "p5linia" and p.t >= p.r and not p.pyl then p.pyl = true for _ = 1, 7 do local e = g:NextNumber() G_.kostka(p.X0 + (p.X - p.X0) * e, p.Y0 + (p.Y - p.Y0) * e, .3, ISKRY[g:NextInteger(1, 3)], 6) end end
		elseif p.typ == "p5lapaK" and p.kto == boss then LAP.e = min(1, p.t / p.dl) end
		if POLE[p.typ] then
			-- sfinks rozdeptuje bloki, na które wejdzie
			if p.typ == "p5blok" and boss and boss.hp > 0 and (boss.x - p.x) ^ 2 + (boss.y - p.y) ^ 2 < 13 then
				table.remove(Be_.poc, i) for _ = 1, 22 do G_.kostka(p.x + g:NextNumber(-1.2, 1.2), p.y + g:NextNumber(-1.2, 1.2), g:NextNumber(.2, 2), SKALY[g:NextInteger(1, 4)], 7) end G_.dzwiek("rozpad", .9, .8) G_.wstrzas(4)
			else jest[p] = true if not STO[p] then wbij(p) end end
		end
	end
	for p in STO do if not jest[p] then wyjmij(p) end end
	local w = boss
	-- pierwsza zagadka i pierwsze kłamstwo: jedno zdanie, co robić (raz na sesję, u każdego gracza)
	if w and w.hp > 0 and w.zly then local k = w.stan == "p5pyta" and 1 or w.stan == "p5klamie" and 2 or nil if k and not UCZ[k] then UCZ[k] = true Ka.baner(k == 1 and "RIDDLE TIME!" or "HE IS LYING!", k == 1 and "stand on the picture he shows" or "green eyes, wagging tail: pick the other plate", kol(k == 1 and PAL.zloto or PAL.pgrimb)) end end
	local cel = w and w.hp > 0 and w.typ == "p5sfinks2" and w.fazaB == 2 and w.zly and 1 or 0
	noc += math.clamp(cel - noc, -dt * 1.6, dt * 1.6)
	if w and w.hp > 0 and (w.zly or w.stan == "scena") then grzej(w.typ == "p5sfinks2" and 2 or 1, w.stan == "scena") end
end
function B.czysc() for p in STO do wyjmij(p) end noc, KOP, boss = 0, nil, nil table.clear(SYP) end
return B
