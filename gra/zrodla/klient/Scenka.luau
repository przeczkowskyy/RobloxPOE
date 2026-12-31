--!native
--!optimize 2
-- Scenka: krótkie filmiki z bossami. Wejście: kamera odjeżdża do bossa, na ekranie zostają czarne pasy, boss robi swoje i pokazuje się jego imię.
-- Koniec walki: czas zwalnia, boss miga i pęka, a dopiero potem spada nagroda. Pierwszego wejścia nie da się przeklikać (w walce klika się bez przerwy), każde następne trwa połowę krócej.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Sc = {}
local sin, cos, pi, floor, max, min = math.sin, math.cos, math.pi, math.floor, math.max, math.min
local g = Random.new()
local c = O.c
local G, kot = nil, nil
local s = nil -- wejście bossa: { w, t, v = jak szybko, d = opis, pod = drugi wiersz, kon = co potem, by = co już się stało }
local k = nil -- koniec walki: { w, t, kon, n = miejsce }
local wid = {} -- kogo gracz już widział
function Sc.start(x) G = x kot = x.kot end
-- dla scenek z krain leśnych: f(w, t, N), gdzie N = { G, pyl, raz, ryk, ZIEM, KOSC, ISK, PIA }
local N
function Sc.jest() return s ~= nil end

local ZIEM, KOSC, ISK, PIA = { PAL.skala, PAL.kanalj, PAL.piasek }, { PAL.papier, PAL.krem, PAL.sylw }, { PAL.blyskj, PAL.zloto, PAL.stalj }, { PAL.piasek, PAL.zloto, PAL.skoraj }
local function pyl(x, y, ro, n, kol, v, z) for _ = 1, n do G.kostka(x + g:NextNumber(-ro, ro), y + g:NextNumber(-ro, ro), z or .2, kol[g:NextInteger(1, #kol)], v or 5) end end
local function raz(id) local q = s or k if q.by[id] then return false end q.by[id] = true return true end
local function ryk(w, id, wys)
	w.stan = "ryczy"
	if raz(id) then G.dzwiek("wielkie", 1, wys or .8) G.wstrzas(9) G.krag(w.x, w.y, 6, .6) G.krag(w.x, w.y, 4, .45) end
end
N = { G = setmetatable({}, { __index = function(_, k_) return G[k_] end }), pyl = pyl, raz = raz, ryk = ryk, ZIEM = ZIEM, KOSC = KOSC, ISK = ISK, PIA = PIA }
-- dl = ile trwa, im = kiedy pokazuje się imię, f(w, t) ustawia bossa na chwilę t
local WEJ = {
	-- Gnaw krąży pod posadzką i wyskakuje na środku
	kopacz = { dl = 3.1, im = 1.45, f = function(w, t)
		if t < 1.35 then
			local a, r = t * 6.5, 3.8 * (1 - t / 1.35)
			w.pod, w.gl, w.stan, w.x, w.y = true, 1, "pod", w.dx + cos(a) * r, w.dy + sin(a) * r
			if g:NextNumber() < .5 then pyl(w.x, w.y, .3, 1, ZIEM, 3) end if raz(floor(t / .22)) then G.dzwiek("grzeb", .6, .8) end
		else
			w.pod, w.stan, w.x, w.y, w.rot, w.gl = nil, "wychodzi", w.dx, w.dy, 45, max(0, 1 - (t - 1.35) / .18)
			if raz("hop") then G.dzwiek("wielkie", 1, .8) G.dzwiek("rozpad", .8, .8) G.wstrzas(9) G.krag(w.x, w.y, 5, .6) pyl(w.x, w.y, 2, 36, ZIEM, 9) end
		end
	end },
	-- Big Gloop spada z sufitu
	szlamkrol = { dl = 2.7, im = 1.15, f = function(w, t)
		local e = min(1, max(0, t - .35) / .65)
		w.x, w.y, w.rot, w.z = w.dx, w.dy, 45, 17 * (1 - e * e)
		w.stan, w.t = e < 1 and "skok" or "stoi", .3
		if t > .1 and raz("gw") then G.dzwiek("zryw", .8, .5) end
		if e >= 1 and raz("plask") then G.dzwiek("wielkie", 1, .7) G.dzwiek("cialo", 1, .6) G.wstrzas(10) G.krag(w.x, w.y, 6, .6) pyl(w.x, w.y, 2.6, 44, w.bt.kol, 9) end
	end },
	-- Król Szczurów siedzi tyłem, powoli się odwraca i ryczy
	krol = { dl = 3.4, im = 1.55, f = function(w, t)
		w.rot = 225 - 180 * min(1, max(0, t - .6) / .7)
		w.stan = "stoi"
		if t > .6 and t < 1.3 and raz(floor(t / .24)) then G.dzwiek("krok", 2, .6) G.wstrzas(1.5) end
		if t > 1.5 then ryk(w, "ryk", .7) end
	end },
	-- Brutus przeskakuje przez auta i szczeka
	brutus = { dl = 3.2, im = 1.3, f = function(w, t)
		local e = min(1, t / .85)
		w.x, w.y, w.z, w.rot = w.dx - 8 * (1 - e), w.dy + 8 * (1 - e), sin(e * pi) * 4, 0
		w.stan = e < 1 and "skok" or "stoi"
		if raz("hop") then G.dzwiek("zryw", 1, .6) end
		if e >= 1 and raz("lad") then G.dzwiek("uderzenie", 1, .6) G.wstrzas(8) pyl(w.x, w.y, 2.2, 26, ZIEM, 7) end
		if t > 1.25 then ryk(w, "ryk", 1.25) end
	end },
	-- Don Racco: kubeł się trzęsie, ktoś z niego zerka, a potem Don wyskakuje na środek
	racco = { dl = 3.6, im = 2.05, f = function(w, t)
		local ox, oy = w.dx - 1.7, w.dy + 1.7
		w.rot = 45
		if t < 1.5 then
			w.pod, w.stan, w.x, w.y = true, "stoi", ox, oy
			if raz("ku") then table.insert(G.poc(), { wy = true, typ = "kubelS", x = ox, y = oy, z = 0, t = 0, dl = 3.5 / s.v, stoi = true, fr = function() return s and s.t < 1.5 and (s.t > .55 and s.t < 1.15 and 1 or 2 + floor(s.t * 16) % 2) or 4 end }) end
			if (t < .5 or t > 1.15) and raz(floor(t / .16)) then G.dzwiek("puszka", 1, .7) G.wstrzas(3) pyl(ox, oy, 1.2, 5, ZIEM, 4) end
		else
			local e = min(1, (t - 1.5) / .45)
			w.pod, w.x, w.y, w.z = nil, ox + (w.dx - ox) * e, oy + (w.dy - oy) * e, sin(e * pi) * 2.6 + (1 - e) * 1.4
			w.stan = e < 1 and "skok" or "stoi"
			if raz("hop") then G.dzwiek("zryw", 1, .8) pyl(ox, oy, 1, 16, ISK, 8, 1.6) end
			if e >= 1 and raz("lad") then G.dzwiek("uderzenie", 1, .7) G.wstrzas(7) pyl(w.x, w.y, 1.8, 20, ZIEM, 7) end
			if t > 2.15 then ryk(w, "ryk", 1.4) end
		end
	end },
	-- Magnus stoi zgaszony jak zwykły dźwig; zapala jeden reflektor, drugi, podnosi magnes i trąbi
	magnus = { dl = 4.3, im = 2.5, f = function(w, t)
		w.rot = 90 -- lekko bokiem, bo na wprost magnes zasłania reflektory
		if t < 2.45 then
			w.stan, w.an, w.fr = "scena", t < 1.55 and "oglusz" or "gora", t < 1.55 and 0 or floor(t * 10) % 2
			w.skl = t < .7 and 0 or t < 1.2 and 1 or 2
			if t < 1.55 then w.an = "stoi" end
			if t > .7 and raz("ok1") then G.dzwiek("rzmetal", 1, 1.5) G.dzwiek("klik", 1, .6) end
			if t > 1.2 and raz("ok2") then G.dzwiek("rzmetal", 1, 1.2) G.dzwiek("klik", 1, .7) end
			if t > 1.55 then
				if raz("mag") then G.dzwiek("chaos", 1, .6) end
				if raz(floor(t / .14)) then
					G.wstrzas(3 + (t - 1.5) * 4) local a = t * 9
					table.insert(G.poc(), { wy = true, typ = "zlomek", x = w.x, y = w.y, z = 1, X0 = w.x + cos(a) * 10, Y0 = w.y + sin(a) * 10, X = w.x + 2, Y = w.y - 2, t = 0, dl = .5 / s.v })
				end
			end
		else w.skl = nil ryk(w, "ryk", .5) if raz("dr") then G.dzwiek("rozpad", 1, .6) G.wstrzas(12) pyl(w.x, w.y, 2.8, 40, ISK, 9) end end
	end },
	-- Sir Clanks: stoją same buty, a reszta zbroi wskakuje na miejsce
	clanks = { dl = 3.6, im = 2.2, f = function(w, t)
		w.rot = 45
		if t < 2.15 then
			local n = math.clamp(floor((t - .25) / .21) + 1, 1, 9)
			w.stan, w.an, w.fr, w.skl = "scena", "stoi", 0, n
			if n > 1 and raz(n) then G.dzwiek("rzmetal", 1, .75 + n * .05) G.dzwiek("uderzenie", .35, 1.3 + n * .06) G.wstrzas(2) pyl(w.x, w.y, 1, 7, ISK, 5, .3 + n * .35) end
		else w.skl = nil ryk(w, "ryk", 1.1) end
	end },
	-- Purramses: trumna trzęsie się coraz mocniej, wieko odlatuje
	faraon = { dl = 3.7, im = 1.8, f = function(w, t)
		w.rot = 45
		if t < 1.6 then
			w.pod, w.stan = true, "stoi"
			if raz("tr") then table.insert(G.poc(), { wy = true, typ = "trumna", x = w.x - .5, y = w.y + .5, z = 0, t = 0, dl = 2.7 / s.v, stoi = true, fr = function() return s and (s.t > 1.6 and 2 or s.t % .5 < .2 and floor(s.t * 20) % 2) or 2 end }) end
			if raz(floor(t / .5)) and t > .4 then G.dzwiek("puszka", 1, .6) G.wstrzas(3 + t * 2) pyl(w.x, w.y, 1.4, 8, PIA, 4) end
		else
			w.pod = nil
			w.z = sin(min(1, (t - 1.6) / 2) * pi) * 1.3
			if raz("hop") then pyl(w.x, w.y, 1.6, 30, PIA, 8) end
			ryk(w, "ryk", .95)
		end
	end },
	-- Bonezilla: kości zlatują się na stertę i składają od łap po czaszkę
	trex = { dl = 4.2, im = 2.45, f = function(w, t)
		w.rot = 0
		if t < .8 then
			w.pod, w.bum, w.stan = true, nil, "stoi"
			if raz(floor(t / .2)) then G.dzwiek("puszka", .7, .7) G.wstrzas(1.5) end
		elseif t < 2.35 then
			local n = math.clamp(floor((t - .8) / .21) + 1, 1, 7)
			w.pod, w.stan, w.an, w.fr, w.skl = nil, "scena", "stoi", 0, n
			if raz(n) then
				G.dzwiek("drewno", .9, 1.1 + n * .06) G.wstrzas(2.5) pyl(w.x, w.y, 1.2, 7, KOSC, 5, .4 + n * .5)
				if n < 7 then for i = 1, 2 do local a = n * 2.4 + i * pi table.insert(G.poc(), { wy = true, typ = "kosc", x = w.x, y = w.y, z = 1, X0 = w.x + cos(a) * 8, Y0 = w.y + sin(a) * 8, X = w.x, Y = w.y, t = 0, dl = .34 / s.v }) end end
			end
		else w.pod, w.skl = nil, nil ryk(w, "ryk", .6) if raz("dr") then G.dzwiek("rozpad", 1, .6) G.wstrzas(13) pyl(w.x, w.y, 2.6, 40, KOSC, 9) end end
	end },
}
for k, f in require(script.Parent.Las).SCENKI do WEJ[k] = f end
-- śmierć bossa: { dl = ile trwa, f(w, t, N) ustawia bossa na chwilę t, tempo = jak szybko płynie wtedy gra (.3), cicho = bez wspólnego wybuchu na końcu }. Kto tu nie ma wpisu, miga i pęka jak dawniej.
local SMIERC = {}
for k, f in require(script.Parent.Kanaly).SMIERC do SMIERC[k] = f end -- bossowie kanałów
-- druga faza (T[typ].druga = nowy typ, a w nim pierw = stary): { dl, zm = kiedy stary model zamienia się w nowy, im = kiedy widać nowe imię, pod = drugi wiersz, f(w, t, N) }; miejsce bossa: w.sx, w.sy
local PRZEM = {}
for _, m in { require(script.Parent.Las), require(script.Parent.Zlom), require(script.Parent.Muzeum) } do
	for k, f in m.SMIERC or {} do SMIERC[k] = f end
	for k, f in m.PRZEM or {} do PRZEM[k] = f end
end
Sc.SMIERC, Sc.PRZEM = SMIERC, PRZEM
Sc.WEJ = WEJ
function Sc.kto() return s and s.w end -- kto właśnie wchodzi na scenę
-- w wchodzi na scenę; pod = drugi wiersz pod imieniem, kon() = po wszystkim
function Sc.wejscie(w, pod, kon)
	local d = WEJ[w.typ]
	if not d then kon() return end
	kot.scena = { v = 0 }
	kot.anim, kot.t, kot.blok, kot.zz, kot.vx, kot.vy = "stoi", 0, false, 0, 0, 0
	kot.cel = G.kat(w.dx - kot.x, w.dy - kot.y)
	s = { w = w, t = 0, v = wid[w.typ] and 2 or 1, d = d, pod = pod:upper(), kon = kon, by = {} }
	wid[w.typ] = true
	d.f(w, 0, N)
end
-- filmik bez bossa, np. przy strzeżonej skrzyni: w = { dx, dy, x, y, hp = 1, bt = { n = napis } }, d = { dl, im, f }
function Sc.wlasna(w, d, pod, kon)
	kot.scena = { v = 0 }
	kot.anim, kot.t, kot.blok, kot.zz, kot.vx, kot.vy = "stoi", 0, false, 0, 0, 0
	kot.cel = G.kat(w.dx - kot.x, w.dy - kot.y)
	s = { w = w, t = 0, v = 1, d = d, pod = pod:upper(), kon = kon, by = {} }
	d.f(w, 0, N)
end
-- pierwsza faza padła: scena przemiany; podmien() zamienia bossa w jego drugą postać, kon() = po wszystkim
function Sc.przemiana(w, podmien, kon)
	local d = PRZEM[w.typ]
	w.sx, w.sy = w.x, w.y
	if not d then podmien() kon() return end
	kot.scena = { v = 0 }
	kot.anim, kot.t, kot.blok, kot.zz, kot.vx, kot.vy = "stoi", 0, false, 0, 0, 0
	kot.cel = G.kat(w.x - kot.x, w.y - kot.y)
	s = { w = w, t = 0, v = 1, d = d, pod = (d.pod or "it is not over yet"):upper(), kon = kon, by = {}, zm = podmien, faza = true }
	d.f(w, 0, N)
end
-- w właśnie padł
function Sc.zgon(w, kon)
	if not w.bt then kon() return end
	w.kona, w.pod, w.gl, w.lod, w.skl = true, nil, nil, nil, nil
	w.stan = w.typ == "szlamkrol" and "stoi" or "ryczy"
	k = { w = w, t = 0, kon = kon, n = O.gdzie, i = 0, d = SMIERC[w.typ], by = {} }
	w.sx, w.sy = w.x, w.y
end
-- f() dopiero po scenie śmierci w, żeby napisy i łup jej nie zasłaniały; gdy sceny nie ma, od razu
function Sc.potem(w, f)
	if not (k and k.w == w) then f() return end
	local a = k.kon
	k.kon = function() f() a() end
end
-- wołane co klatkę; oddaje, ile razy wolniej płynie teraz czas gry
function Sc.krok(dt)
	if s then
		local w, d = s.w, s.d
		s.t += dt * s.v
		kot.niet = max(kot.niet, .4)
		if s.zm and s.t >= (d.zm or d.dl * .5) then local f = s.zm s.zm = nil f() end
		d.f(w, min(s.t, d.dl), N)
		if s.t >= d.dl or w.hp <= 0 then
			if s.zm then local f = s.zm s.zm = nil f() end
			w.pod, w.skl, w.an, w.fr, w.gl, w.z, w.x, w.y = nil, nil, nil, nil, nil, 0, s.faza and w.sx or w.dx, s.faza and w.sy or w.dy
			w.stan, w.t = "stoi", w.typ == "szlamkrol" and .5 or 0
			w.odp = .5
			kot.scena = nil kot.niet = max(kot.niet, 1)
			local f = s.kon s = nil f()
		end
	end
	if k then
		local w = k.w
		k.t += dt
		local tu = O.gdzie == k.n
		kot.niet = max(kot.niet, .5) -- to, co jeszcze leci, już nie rani
		if k.d and k.t < k.d.dl and tu then
			w.bl = 0
			k.d.f(w, k.t, N)
			return k.d.tempo or .3
		end
		if not k.d and k.t < 1.15 and tu then
			w.bl = k.t % .13 < .07 and .1 or 0
			if k.t > k.i * .16 then
				k.i += 1 local wys = w.bt.wys or 4
				for _ = 1, 7 do G.kostka(w.x + g:NextNumber(-1, 1) * w.r, w.y + g:NextNumber(-1, 1) * w.r, g:NextNumber(.4, wys), w.bt.kol[g:NextInteger(1, #w.bt.kol)], 7) end
				G.wstrzas(2 + k.i * .7) G.dzwiek("uderzenie", .5, .8 + k.i * .09)
			end
			return .22
		end
		w.kona, w.bl = nil, 0
		if tu and not (k.d and k.d.cicho) then
			G.dzwiek("wielkie", 1, .8) G.dzwiek("rozpad", 1, .7) G.wstrzas(12)
			for i = 0, 2 do G.krag(w.x, w.y, 7 - i * 1.8, .5 + i * .12) end
			for _ = 1, 60 do G.kostka(w.x + g:NextNumber(-1.4, 1.4), w.y + g:NextNumber(-1.4, 1.4), g:NextNumber(.3, w.bt.wys or 4), w.bt.kol[g:NextInteger(1, #w.bt.kol)], 10) end
		end
		local f = k.kon k = nil f()
	end
	return 1
end
-- gdzie ma patrzeć kamera (nil = na kotka); px, py = gdzie patrzyłaby bez scenki
function Sc.kamera(ekran, px, py)
	if s then local X, Y = ekran(s.faza and s.w.sx or s.w.dx, s.faza and s.w.sy or s.w.dy) return X, Y - 34 end
	if k and O.gdzie == k.n then local X, Y = ekran(k.w.sx, k.w.sy) local e = k.d and .85 or .6 return px + (X - px) * e, py + (Y - 30 - py) * e end
	return px, py
end
function Sc.rysuj()
	local t, d = s.t, s.d
	local e = max(0, min(1, t * 4, (d.dl - t) * 4))
	local h = floor(O.FH * .12 * e * (2 - e))
	O.pkt(0, 0, O.FW, h, R.INK) O.pkt(0, O.FH - h, O.FW, h, R.INK)
	O.pkt(0, h, O.FW, 2, c(PAL.zlotoc)) O.pkt(0, O.FH - h - 2, O.FW, 2, c(PAL.zlotoc))
	if t > d.im then
		local q = min(1, (t - d.im) * 4.5) q = 1 - (1 - q) ^ 3
		local duzy = O.FH > 500
		local n = s.w.bt.n
		local r = duzy and O.dlN(n, 6) < O.FW - 60 and 6 or O.dlN(n, 4) < O.FW - 40 and 4 or 3
		local y = O.FH - floor(O.FH * .12) - (duzy and 74 or 46)
		for i = 0, (duzy and 84 or 52), 2 do O.pkt(0, y - (duzy and 34 or 22) + i, floor(O.FW * q), 1, R.INK) end
		local x = O.FW // 2 - floor((1 - q) * 160)
		O.napisSr(n, x, y - (duzy and 6 or 4), c(PAL.czerj), r)
		O.napisSr(s.pod, O.FW // 2 + floor((1 - q) * 160), y + (duzy and 32 or 18), R.PAP, 2)
	end
end
return Sc
