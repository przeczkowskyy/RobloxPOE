--!native
--!optimize 2
-- Potwór drugiego poziomu: BALL & CHAIN. Kolczasta kula z kocią miną i łańcuchem zamiast ogona. Zahacza się hakiem o ziemię, zatacza koło jak młot na zawodach, a potem się puszcza i ląduje z hukiem na nosie.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Na = require(script.Parent.Pie4n)
local B = { T = {}, POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, kr, kula = PAL.tusz, PAL.papier, Na.kr, Na.kula
local LA, LAC, LAJ, CZJ, ZL, MU = PAL.i5lan, PAL.i5lanc, PAL.i5lanj, PAL.i0lawj, PAL.i5zlo, PAL.i5murc
-- an: idzie 8 (toczy się), zaczep 2, kreci 2, leci 2, plask 2
function B.model(rot, an, f)
	local o = R.model(rot, 1.7) local tur = an == "idzie" and f * 45 or an == "leci" and f * 40 or an == "plask" and 60 or an == "zaczep" and -16 or 0
	local b = o:at(0, 0, .56 + (an == "idzie" and abs(sin(f * pi / 4)) * .1 or 0), 0, 1, tur, an == "plask" and f * 10 - 5 or 0)
	kula(b, 0, 0, -5, 10, MU, INK) kula(b, 0, 0, -4.6, 9.4, LAC, MU) b:m(-2.4, -3, 2.6, 2, 1.4, 1.2, LAJ)
	for i = 0, 5 do local a = i * pi / 3 + .5 b:at(cos(a) * .42, sin(a) * .42, 0, math.deg(a) + 90, 1, -90):m(0, 0, 0, 1.6, 1.6, 2, LA) b:at(cos(a) * .6, sin(a) * .6, 0, math.deg(a) + 90, 1, -90):m(0, 0, 0, .8, .8, 1.2, LAJ) end b:m(0, 0, 4.6, 1.6, 1.6, 1.6, LA) b:m(0, 0, 6, .8, .8, 1.2, LAJ)
	for q = -1, 1, 2 do local u = b:at(q * .28, 0, .4, 0, 1, 0, q * 22) u:m(0, 0, 0, 2.6, 1.8, 1.8, LAC) u:m(0, 0, 1.6, 1.5, 1.3, 1.3, LAC) u:m(0, -.9, .2, 1.2, .4, 1.6, PAL.i5roz)
		if an == "plask" then for _, a in { 45, -45 } do b:at(q * .2, -.47, .08, 0, 1, 0, a):m(0, 0, -1.1, .7, .6, 2.2, ZL) end else b:m(q * 2, -4.4, -.4, 2, .9, 2, PAP) b:m(q * 1.8, -4.8, -.3, .9, .5, 1.4, INK) b:at(q * .2, -.47, .17, 0, 1, 0, q * -24):m(0, 0, 0, 2.6, .7, .8, INK) end end
	if an == "kreci" or an == "leci" then b:m(0, -4.7, -3, 3.4, .7, 2.2, INK) b:m(0, -5, -2.8, 2, .4, 1, CZJ) else b:m(0, -4.7, -2.2, 3, .6, .6, INK) end b:m(1, -4.9, -2.8, .7, .5, 1, PAP)
	-- łańcuch z hakiem: przy toczeniu wlecze się z tyłu, przy kręceniu jest napięty (rysuje go hak podloga)
	if an ~= "kreci" then for i = 0, 5 do local zz = an == "zaczep" and 6 + sin(i * .7) * 6 or max(0, 4 - i * 1.4) o:at(sin(i + f * .6) * .08, .5 + i * .22, zz * .1, 0, 1, i % 2 * 90):m(0, 0, 0, i % 2 == 0 and 2 or 1, 2, .8, i % 2 == 0 and LA or LAJ) end local hz = an == "zaczep" and 5 or 0 o:m(0, 18.6, hz, 1, 2, 1, LAC) for q = -1, 1, 2 do o:m(q * 1.4, 18, hz, 2, 1, 1, LAC) o:m(q * 2.2, 17, hz, .8, 1.6, .9, LAJ) end end
	if an == "plask" then Na.gwiazdki(o, 13, 5, f, ZL) end
	return R.duszek(o, { prog = .5 })
end
function B.POC.i5hak(f) local o = R.model(45 + f * 90, 1.5) o:m(0, 0, 0, 1.4, 1.4, 4, LAC) for q = -1, 1, 2 do o:m(q * 1.6, 0, 0, 2.4, 1.2, 1.2, LAC) o:m(q * 2.8, 0, .6, 1, 1, 1.8, LAJ) end kr(o, 0, 0, 4, 2.4, 1, LAJ) return R.duszek(o, { prog = .5 }) end
B.T.i5kula = { n = "BALL & CHAIN", hp = 240, exp = 118, zl = { 62, 94 }, r = .95, wys = 2, pas = 3.4, prog = 11, hoj = 1, od = 22, go = 42, re = .3, glos = { "rzmetal", .6, .7 }, odr = .15, panc = 20, kol = { LA, LAC, LAJ, MU } }
B.STANY = { "i5zaczep", "i5kreci", "i5puszcza", "i5plask" }
local G_ = nil
function B.start(N, RU)
	local G, Be, los, sypnij, poc, sila, obrot, gonKota = N.G, N.Be, N.los, N.sypnij, N.poc, N.sila, N.obrot, N.gonKota
	local stan, odp = Na.stan, Na.odp G_ = G local ISKR = { ZL, LAJ, PAP }
	function RU.i5kula(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i5zaczep" then -- hak leci w kotka; koło, które zatoczy kula, widać na ziemi
			w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 500 * dt)
			if w.kro == 0 and w.t > .25 then
				w.kro = 1 local X, Y = G.za(w, .25) local a, b = X - w.x, Y - w.y local s = max(.1, sqrt(a * a + b * b)) if s > 4.6 then X, Y = w.x + a / s * 4.6, w.y + b / s * 4.6 elseif s < 2.6 then X, Y = w.x + a / s * 2.6, w.y + b / s * 2.6 end
				w.hx, w.hy = X, Y w.pro = sqrt((X - w.x) ^ 2 + (Y - w.y) ^ 2) w.kat = math.atan2(w.y - Y, w.x - X) w.str = los(0, 1) < .5 and 1 or -1 G.dzwiek("g_p5lancuch", .7, 1.3)
				table.insert(poc, { typ = "i5hak", x = w.x, y = w.y, z = 1, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .4 }) Be.stozek(X, Y, 0, 180, w.pro + .9, .75, sila(w, 17, 23), w, function() G.wstrzas(2) G.dzwiek("rzmetal", .8, .7) end, { od = max(.2, w.pro - 1) })
			end
			if w.t > .95 then stan(w, "i5kreci") end
		elseif st == "i5kreci" then
			local v = min(9, 4 + w.t * 7) w.kat += w.str * v * dt local x, y = w.hx + cos(w.kat) * w.pro, w.hy + sin(w.kat) * w.pro if G.zajete(x, y) then w.str = -w.str w.kat += w.str * v * dt * 2 G.dzwiek("rzmetal", .7, .6) else w.x, w.y = x, y end w.z = .4 -- o ścianę odbija się i kręci w drugą stronę
		 w.rot = math.deg(w.kat) + 90 + 90 * w.str
			local a, b = G.kot.x - w.x, G.kot.y - w.y if a * a + b * b < 2 and w.kro == 0 then w.kro = 1 local s = max(.1, sqrt(a * a + b * b)) G.boli(sila(w, 15, 20), a / s, b / s, 10, w) end if floor(w.t / .1) ~= floor((w.t - dt) / .1) then sypnij(w.x, w.y, .4, 2, ISKR, 4) end
			if w.t > 1.1 then stan(w, "i5puszcza") w.sx, w.sy = G.kier(w.rot) G.dzwiek("zryw", .7, .7) end
		elseif st == "i5puszcza" then
			local x, y = w.x, w.y G.rusz(w, w.sx * 15 * dt, w.sy * 15 * dt) w.z = max(0, sin(min(1, w.t / .4) * pi) * 1.2) if w.kro == 0 and d < 1.4 then w.kro = 1 G.boli(sila(w, 15, 20), dx / max(d, .1), dy / max(d, .1), 10, w) end
			if w.t > .4 or abs(w.x - x) + abs(w.y - y) < 3 * dt then w.z = 0 stan(w, "i5plask") G.dzwiek("uderzenie", .8, .7) G.dzwiek("rzmetal", .7, .5) G.wstrzas(3) sypnij(w.x, w.y, 1.2, 12, { PAL.i5ziej, MU, ZL }, 6) end
		elseif st == "i5plask" then w.kx, w.ky = 0, 0 if w.t > 1.9 then stan(w, "stoi") w.odp = los(.8, 1.4) end
		elseif gon then
			local got = odp(w, dt, .5) obrot(w, G.cel(w, dx, dy), 320 * dt) if got and d < 6 then stan(w, "i5zaczep") return end
			if d > 3 then w.stan = "idzie" gonKota(w, dx, dy, 7, dt) else w.stan = "stoi" end
		else return true end
	end
end
function B.rysuj(w, duszek, czas, r)
	local st = w.stan local an, f = "idzie", st == "idzie" and floor(w.faza) % 8 or 0
	if st == "i5zaczep" then an, f = "zaczep", w.t > .25 and 1 or 0 elseif st == "i5kreci" then an, f = "kreci", floor(czas * 12) % 2 elseif st == "i5puszcza" then an, f = "leci", floor(czas * 14) % 2 elseif st == "i5plask" or st == "oglusz" then an, f = "plask", floor(czas * 6) % 2 end
	return duszek(`i5kula{an}{r}{f}`, B.model, r * 22.5, an, f)
end
function B.zadania(d) for r = 0, 15 do for an, n in { idzie = 8, zaczep = 2, kreci = 2, leci = 2, plask = 2 } do for f = 0, n - 1 do d(`i5kula{an}{r}{f}`, B.model, r * 22.5, an, f) end end end end
-- napięty łańcuch od haka do kuli
function B.podloga(ekran)
	if not G_ then return end local O = require(script.Parent.Obraz)
	for _, w in G_.wrogowie do if w.typ == "i5kula" and w.hp > 0 and w.stan == "i5kreci" and w.hx then for i = 0, 7 do local X, Y = ekran(w.hx + (w.x - w.hx) * i / 8, w.hy + (w.y - w.hy) * i / 8) O.krag(X, Y, i % 2 == 0 and .3 or .2, 1, O.c(i % 2 == 0 and LAJ or LA)) end end end
end
return B
