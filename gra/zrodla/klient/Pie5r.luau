--!native
--!optimize 2
-- Potwór trzeciego poziomu: SHADOW BOXER. Cień kota, który uciekł swojemu kotu i zapisał się na boks. Podskakuje, bije lewą, prawą, a na koniec wypuszcza rękawicę na sprężynie. Potem długo łapie oddech.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Na = require(script.Parent.Pie4n)
local B = { T = {}, POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, kr, kula = PAL.tusz, PAL.papier, Na.kr, Na.kula
local NI, NIJ, FI, FIJ, CZ, CZJ, CZC, ZL, LAJ, LA = PAL.i5nin, PAL.i5ninj, PAL.i5fio, PAL.i5fioj, PAL.i0law, PAL.i0lawj, PAL.i0lawc, PAL.i5zlo, PAL.i5lanj, PAL.i5lan
local function rekawica(g, x, y, z) kula(g, x, y, z - 2.4, 4.8, CZ, CZC) g:m(x - 1, y - 1.9, z + .8, 1.5, .8, 1, CZJ) g:m(x, y + 2, z - 1.2, 3, 1, 2.4, PAP) end
-- an: stoi 4 (tańczy na palcach), idzie 8, garda 2, lewy 1, prawy 1, spre 2 (rękawica na sprężynie), sapie 2
function B.model(rot, an, f)
	local o = R.model(rot, 1.55) local a = f * pi / 4 local hop = an == "stoi" and abs(sin(f * pi / 2)) or an == "idzie" and abs(sin(a)) or 0
	local skr = an == "lewy" and -26 or an == "prawy" and 26 or an == "spre" and 30 or an == "garda" and 12 or 0 local poch = (an == "lewy" or an == "prawy") and 14 or an == "spre" and 18 or an == "garda" and -8 or an == "sapie" and 30 or 4
	-- cień przyklejony do ziemi: nogi rozlewają się w plamę
	kr(o, 0, 0, 0, 8.4, .4, NI) kr(o, .6, 1, .1, 5, .5, FI) for q = -1, 1, 2 do local s = an == "idzie" and sin(a + (q > 0 and 0 or pi)) * 26 or q * 10 o:at(q * .17, 0, .62 + hop * .12, 0, 1, s):m(0, 0, -5.4, 2.2, 2.4, 5.6, NI) o:at(q * .17, 0, .62 + hop * .12, 0, 1, s):m(0, -.6, -5.6, 2.5, 3.2, 1.3, ZL) end
	local b = o:at(0, 0, .6 + hop * .16, skr, 1, poch) b:m(0, 0, 0, 5.6, 4, 5.2, NI) b:m(0, 0, 4.4, 6.2, 4.2, 2.6, NIJ) b:m(0, -.1, 0, 5.8, 4.2, 1.4, CZ) b:m(0, -2.2, 0, 1.6, .5, 1.6, ZL)
	-- ogon jak dym
	for i = 0, 4 do b:m(sin(i * .9 + f) * 1, 2.4 + i * 1.1, 1 + i * 1.2, 1.8 - i * .22, 1.8 - i * .22, 1.6, i % 2 == 0 and NI or FI) end
	local h = b:at(0, -.06, .78, -skr * .7, 1, -poch * .6 + (an == "sapie" and 10 + f * 8 or 0)) h:m(0, 0, 0, 6.6, 5.4, 5, NI) h:m(0, 0, .8, 7.2, 4.8, 3.4, NI) h:m(0, 0, 3.4, 6.9, 5.7, 1.1, CZ) h:m(3.4, 1.8, 3, 1, 2.4, .9, CZJ)
	for q = -1, 1, 2 do h:m(q * 2.3, .2, 5, 2, 1.6, 2, NI) h:m(q * 2.6, .2, 6.8, 1.1, 1.2, 1.2, NI) h:m(q * 2.3, -.7, 5.1, .9, .3, 1.2, FIJ) if an == "sapie" then h:m(q * 1.6, -2.9, 2, 1.8, .4, .5, ZL) else h:m(q * 1.6, -2.9, 1.5, 1.8, .4, 1.6, ZL) h:m(q * 1.3, -3.1, 1.6, .8, .3, 1.1, INK) end end
	if an == "sapie" then h:m(0, -3, -.2, 2, .5, 1.4, FI) h:m(0, -3.3, -1.4, 1.4, .5, 1.8, PAL.i5roz) for i = 0, 1 do h:m(4.6 - i * 9.2, -1, 4 + (f + i) % 2 * 1.6, 1, .8, 1.6, PAL.i5niej) end else h:m(0, -3, .3, 2.6, .4, .6, PAP) end
	-- rękawice
	for q = -1, 1, 2 do
		local bije = an == "lewy" and q < 0 or an == "prawy" and q > 0 local rm = b:at(q * .34, -.06, .6, 0, 1, bije and -88 or an == "sapie" and 6 or an == "spre" and q > 0 and -92 or -58) local dl = bije and 7.4 or 3.4
		rm:m(0, 0, -dl, 1.7, 1.7, dl, NI) if an == "spre" and q > 0 then for i = 0, 2 do rm:m(i % 2 * 1.2 - .6, 0, -dl - 1.6 - i * 1.5, 1.4, 1.4, .8, LAJ) end else local rg = rm:at(0, 0, -(dl + 1.6) * .1) rekawica(rg, 0, 0, 0) end
	end
	return R.duszek(o, { prog = .5 })
end
-- lecąca rękawica: f = kierunek (0-15); 16 = oczko sprężyny
function B.POC.i5rekaw(f) if f >= 16 then local o = R.model(45, 1.5) kr(o, 0, 0, 0, 3, .9, f % 2 == 0 and LAJ or LA) kr(o, 0, 0, .9, 1.8, .7, LA) return R.duszek(o, { prog = .5 }) end local o = R.model(f * 22.5, 1.9) rekawica(o, 0, 0, 2.4) return R.duszek(o, { prog = .5 }) end
B.T.i5boks = { n = "SHADOW BOXER", hp = 250, exp = 124, zl = { 64, 98 }, r = .85, wys = 2.8, pas = 4.2, prog = 11, hoj = 1, od = 22, go = 42, re = .3, glos = { "g_smiechK", .5, 1.2 }, odr = .4, kol = { NI, NIJ, FI, CZ } }
B.STANY = { "i5garda", "i5lewy", "i5prawy", "i5spre", "i5sapie" }
local G_ = nil
function B.start(N, RU)
	local G, Be, los, sypnij, poc, sila, obrot, gonKota = N.G, N.Be, N.los, N.sypnij, N.poc, N.sila, N.obrot, N.gonKota
	local stan, odp = Na.stan, Na.odp G_ = G
	function RU.i5boks(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i5garda" then
			w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 600 * dt) if w.t > .4 then stan(w, "i5lewy") w.cio = 0 end
		elseif st == "i5lewy" or st == "i5prawy" then -- lewa, prawa, po kroku do przodu
			if w.kro == 0 then w.kro = 1 w.cio = (w.cio or 0) + 1 local a = w.rot Be.stozek(w.x, w.y, a, 30, 3.5, .3, sila(w, 11, 16), w, function() G.dzwiek("traf1", .7, los(.9, 1.2)) local x, y = G.kier(a) sypnij(w.x + x * 2.6, w.y + y * 2.6, .5, 5, { CZ, CZJ, PAP }, 5) end) end
			if w.t < .3 then local x, y = G.kier(w.rot) G.rusz(w, x * 4 * dt, y * 4 * dt) end
			if w.t > .46 then obrot(w, G.cel(w, dx, dy), 60) if w.cio < 3 then stan(w, st == "i5lewy" and "i5prawy" or "i5lewy") else stan(w, "i5spre") end end
		elseif st == "i5spre" then -- rękawica leci na sprężynie na sześć klocków i wraca
			w.kx, w.ky = 0, 0
			if w.kro == 0 then w.kro = 1 G.dzwiek("g_kamien", .5, 1.6) local a = w.rot Be.pas(w.x, w.y, a, 7.4, .8, .6, sila(w, 17, 23), w, function()
				G.dzwiek("rzut", .8, 1.2) G.dzwiek("g_pop", .7, .8) local x, y = G.kier(a) local k = floor(a / 22.5 + .5) % 16
				for i = 0, 4 do Na.obraz(N, w, "i5rekaw", w.x, w.y, 1, .42, function(p, e) local r = 1.4 + 5.6 * (e < .25 and e / .25 or 1 - (e - .25) / .75) * (i / 4) p.x, p.y, p.z = w.x + x * r, w.y + y * r, 1 return i == 4 and k or 16 + i % 2 end) end
			end, { od = 1 }) end
			if w.t > 1.05 then stan(w, "i5sapie") G.dzwiek("g_p5wdech", .5, 1.4) end
		elseif st == "i5sapie" then w.kx, w.ky = 0, 0 if w.t > 1.7 then stan(w, "stoi") w.odp = los(.7, 1.3) end
		elseif gon then
			local got = odp(w, dt, .5) obrot(w, G.cel(w, dx, dy), 420 * dt) if got and d < 3.6 then stan(w, "i5garda") return end
			local a = sin(G.czas() * 2.4 + w.dx * 3) * .7 w.stan = "idzie" if d > 2.6 then gonKota(w, dx - dy * a, dy + dx * a, 7.4, dt) else gonKota(w, -dy * a, dx * a, 4, dt) end
		else return true end
	end
end
function B.rysuj(w, duszek, czas, r)
	local st = w.stan local an, f = "stoi", floor(czas * 6 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8 elseif st == "i5garda" then an, f = "garda", floor(czas * 10) % 2 elseif st == "i5lewy" or st == "i5prawy" then an, f = w.t < .24 and "garda" or st == "i5lewy" and "lewy" or "prawy", 0
	elseif st == "i5spre" then an, f = w.t < .58 and "garda" or w.t < 1 and "spre" or "garda", w.t < .58 and floor(czas * 14) % 2 or 0 elseif st == "i5sapie" or st == "oglusz" then an, f = "sapie", floor(czas * 5) % 2 end
	return duszek(`i5boks{an}{r}{f}`, B.model, r * 22.5, an, f)
end
function B.zadania(d) for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, garda = 2, lewy = 1, prawy = 1, spre = 1, sapie = 2 } do for f = 0, n - 1 do d(`i5boks{an}{r}{f}`, B.model, r * 22.5, an, f) end end end end
function B.podloga() end
return B
