--!native
--!optimize 2
-- Potwór pechowej alei: SHARD SHARK. Rekin w kapeluszu pływa pod spękanym brukiem, widać tylko kapelusz i płetwę z odłamków lustra. Wyskakuje łukiem na kotka, a potem chwilę trzepocze na podłodze i wtedy najłatwiej go zbić.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Na = require(script.Parent.Pie4n)
local B = { T = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, kr = PAL.tusz, PAL.papier, Na.kr
local ME, MEC, MEJ, KAR, ZL, FIC, FI, GR = PAL.i4met, PAL.i4metc, PAL.i4metj, PAL.i4kar, PAL.i4zlo, PAL.i4fioc, PAL.i4fio, PAL.i4gra
local SZ, TUJ = PAL.i4watb, PAL.i4turj
local KARTY = { SZ, PAP, MEJ, TUJ }
-- płetwa z dwóch odłamków, ostre końce do góry
local function pletwa(o, x, y, z, k) local a = o:at(x * .1, y * .1, z * .1, 90, k, 0, -18) a:m(-.6, 0, 0, 5, .8, 3.4, SZ) a:m(-.1, 0, 3, 3.6, .8, 2.6, SZ) a:m(.4, 0, 5.2, 1.8, .8, 2.2, SZ) for q = -1, 1, 2 do a:m(-1.4, q * .4, .8, .8, .4, 3.6, PAP) end a:at(-.14, .06, 0, 0, 1, 0, -24):m(0, 0, 0, 4, .8, 3, TUJ) a:at(-.14, .06, .28, 0, 1, 0, -24):m(.4, 0, 0, 2.4, .8, 2.2, TUJ) end
local function kapelusz(o, x, y, z) kr(o, x, y, z, 7, .9, FIC) kr(o, x, y, z + .8, 4.8, 2.6, FI) kr(o, x, y, z + 1, 5.2, .9, KAR) o:m(x, y - 1.2, z + 3, 1.6, 1.6, .7, FI) end
function B.model(rot, an, f)
	local o = R.model(rot, 1.55)
	if an == "plywa" then
		local b = f % 2 * .5 pletwa(o, 0, 4 + sin(f * pi / 2), -1 + b, 1) kapelusz(o, 0, -3.4, .6 + b) for q = -1, 1, 2 do o:m(q * 1.4, -6.4, b, 1.3, .8, 1.3, PAP) o:m(q * 1.4, -6.8, b, .7, .4, .8, INK) end
		for i = 0, 5 do local a = i * pi / 3 + f * .5 o:at(cos(a) * .7, sin(a) * .8, .02, i * 50, 1, 24 + i % 2 * 20):m(0, 0, 0, 2.6, .6, 2.2, KARTY[i % 4 + 1]) end
		return R.duszek(o, { prog = .5 })
	end
	local g = an == "skok" and o:at(0, 0, ({ .7, .9, .7 })[f + 1], 0, 1, ({ -46, 0, 46 })[f + 1]) or o:at(0, 0, .42, sin(f * pi / 2) * 18, 1, 0, 78 + cos(f * pi / 2) * 16)
	local og = an == "skok" and 0 or sin(f * pi / 2) * 26
	-- tułów w prążkowanej marynarce, biały brzuch, paszcza z zębami z luster
	g:m(0, 0, 0, 6.4, 9, 6, FIC) for i = -1, 1 do g:m(i * 2, 0, 0, .5, 9.1, 6.1, FI) end g:m(0, -.4, -.8, 5, 9, 1.4, PAP) g:m(0, 5.6, .8, 4.6, 4, 4.2, ME)
	local t = g:at(0, .74, .24, og) t:m(0, 1.4, 0, 2.6, 4, 2.6, ME) t:m(0, 4, -2.6, 1, 2.6, 7.4, ME) t:m(0, 4.6, 3.6, 1, 2, 2.4, MEJ)
	pletwa(g, 0, 1.4, 5.4, .8) for q = -1, 1, 2 do g:at(q * .34, -.05, .14, 0, 1, 20, q * (70 + (an == "trzep" and (f % 2) * 30 or 0))):m(0, 0, -5, 3.4, .8, 5, PAP) end
	local h = g:at(0, -.42, 0, -og * .4) h:m(0, -1.6, .8, 6.8, 5, 5.4, ME) h:m(0, -4.4, 2.4, 5.4, 3, 3.4, ME) h:m(0, -6, 3.2, 3.4, 1.4, 2.2, MEJ) h:m(0, -3, -.8 - (an == "skok" and f < 2 and 1.4 or 0), 5, 4.4, 1.4, MEC) h:m(0, -3.4, .8, 4.8, 4.4, 1.6, INK) for i = -2, 2 do h:m(i * 1.05, -5.7, 1.5, .8, .4, 1, PAP) end
	for q = -1, 1, 2 do h:m(q * 3.5, -2.2, 3.4, .5, 1.6, 1.6, an == "trzep" and INK or PAP) if an ~= "trzep" then h:m(q * 3.7, -2.6, 3.6, .4, .8, 1, INK) end end h:m(0, -1.6, -.2, 3.4, 1.4, 1.6, KAR)
	kapelusz(h, 0, -.8, an == "trzep" and 6.8 or 6)
	return R.duszek(o, { prog = .55 })
end
B.T.i4rekin = { n = "SHARD SHARK", hp = 172, exp = 104, zl = { 56, 86 }, r = .9, wys = 2.4, pas = 3.6, prog = 9, hoj = 1, od = 23, go = 42, re = .3, glos = { "g_slina", .5, 1.4 }, odr = .4, kol = { FIC, PAP, KAR, ME } }
B.STANY = { "i4plywa", "i4mierzyr", "i4skacze", "i4trzep" }
function B.start(N, RU)
	local G, Be, los, sypnij, poc, sila, obrot, gonKota = N.G, N.Be, N.los, N.sypnij, N.poc, N.sila, N.obrot, N.gonKota
	local stan, odp = Na.stan, Na.odp
	function RU.i4rekin(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i4mierzyr" then -- kapelusz zostaje, odłamki wirują: zaraz wyskoczy
			w.kx, w.ky = 0, 0 if w.t < .35 then obrot(w, G.cel(w, dx, dy), 500 * dt) end
			if w.kro == 0 and w.t > .3 then w.kro = 1 w.hx, w.hy = G.za(w, .35) local a, b = w.hx - w.x, w.hy - w.y local s = max(.1, math.sqrt(a * a + b * b)) if s > 6.4 then w.hx, w.hy = w.x + a / s * 6.4, w.y + b / s * 6.4 end if G.zajete(w.hx, w.hy) then w.hx, w.hy = G.wolne(w.hx, w.hy) end w.ox, w.oy = w.x, w.y
				Be.strefa(w.hx, w.hy, 1.8, .7, sila(w, 17, 23), w, function(x, y) sypnij(x, y, 1.4, 14, KARTY, 6) G.wstrzas(2) G.dzwiek("g_p4szklo", .8, .9) end) end
			if w.t > .55 then w.pod = nil stan(w, "i4skacze") G.dzwiek("g_p2chlup", .7, 1.2) G.dzwiek("rozbicie", .7, 1.3) sypnij(w.x, w.y, 1, 12, KARTY, 7) end
		elseif st == "i4skacze" then local e = min(1, w.t / .45) w.x, w.y, w.z = w.ox + (w.hx - w.ox) * e, w.oy + (w.hy - w.oy) * e, sin(e * pi) * 2.6 w.rot = G.kat(w.hx - w.ox, w.hy - w.oy) if e >= 1 then w.z = 0 stan(w, "i4trzep") end
		elseif st == "i4trzep" then w.kx, w.ky = 0, 0 if floor(w.t / .3) ~= floor((w.t - dt) / .3) then G.dzwiek("g_plusk", .5, 1.4) sypnij(w.x, w.y, .8, 3, KARTY, 4) end if w.t > 1.6 then stan(w, "stoi") w.odp = los(1.4, 2.2) sypnij(w.x, w.y, 1, 8, KARTY, 5) end
		elseif gon then
			w.pod = d > 2.2 and w.t > .4 or nil
			w.odp = max(0, (w.odp or .6) - dt) w.stan = "idzie" obrot(w, G.cel(w, dx, dy), 360 * dt)
			if d < 5.6 and w.odp <= 0 then w.pod = nil stan(w, "i4mierzyr") return end
			if d > 3.4 then gonKota(w, dx, dy, 7.4, dt) else local a = math.atan2(dy, dx) + 1.7 gonKota(w, cos(a), sin(a), 5, dt) end
			w.slad = (w.slad or 0) - dt if w.slad < 0 then w.slad = .22 sypnij(w.x, w.y, .5, 2, KARTY, 3) end
		else w.pod = nil return true end
	end
end
function B.rysuj(w, duszek, czas, r)
	local st = w.stan local an, f = "plywa", floor(czas * 9 + w.faza) % 4
	if st == "i4skacze" then an, f = "skok", min(2, floor(w.t / .15)) elseif st == "i4trzep" or st == "oglusz" then an, f = "trzep", floor(czas * 11) % 4 end
	return duszek(`i4rek{an}{r}{f}`, B.model, r * 22.5, an, f)
end
function B.zadania(d) for r = 0, 15 do for an, n in { plywa = 4, skok = 3, trzep = 4 } do for f = 0, n - 1 do d(`i4rek{an}{r}{f}`, B.model, r * 22.5, an, f) end end end end
return B
