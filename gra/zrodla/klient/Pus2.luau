--!native
--!optimize 2
-- Kraina pustyni 2: MIRAGE OASIS, oaza miraży. Flamingi szermierze, wielbłądy z gumą balonową, kraby w kokosach, fenki, które ściemniają, zaklinacze sznurów, hipopotamy w dmuchanych kołach i dzban pełen duszków. W lampie czeka PURRKHAN.
-- Wygląd potworów: Pus2c, dżin: Pus2d (wygląd) i Pus2b (walka), rzeczy na planszy: Pus2e, głosy: Pus2g. Tu są zachowania potworów, przeszkody krainy (miraże i fontanny) i wszystko, co kraina oddaje grze (opis pól: Las.luau).
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local W = require(script.Parent.Pus2c)
local Bo = require(script.Parent.Pus2b)
local E = require(script.Parent.Pus2e)
local L = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local g = Random.new()
L.N, L.MO, L.MAPA = "MIRAGE OASIS", 4, "p2pias"
L.WAGA = { 3.7, 3.1 }
L.UKLAD = require(script.Parent.UkladPus2)
L.KTO = {
	f = "p2flam p2flam p2flam", w = "p2wiel p2krab", c = "p2krab p2krab p2krab", e = "p2fen p2flam", o = "p2zakl p2krab", g = "p2hipo", s = "p2duch p2duch p2duch p2duch", N = "p2dzban",
}
L.BOSS, L.WEJ = "p2dzin", "THREE WISHES, ALL HIS"
L.RADA = "Keep your eyes on his lamp when they shuffle. Only the real one will spit him out!"
L.SCENKI, L.SMIERC = { p2dzin = Bo.SCENA }, { p2dzin = Bo.PADA }

-- ---------- lista ----------
local WODA = { PAL.p2wodaj, PAL.p2woda, PAL.papier }
local GUMA = { PAL.p2gum, PAL.p2flamj, PAL.p2flamc }
local DYM = { PAL.p2dymj, PAL.p2dym, PAL.pustka }
local PIACH = { PAL.p2pias, PAL.p2piasc, PAL.ppiasekj }
local KOK = { PAL.pien, PAL.buryp, PAL.papier }
L.T = {
	p2flam = { n = "FLAMINGARDE", hp = 84, exp = 44, zl = { 12, 19 }, r = .8, wys = 3.4, pas = 4.8, prog = 7, hoj = 1, od = 20, go = 38, re = .2, glos = { "ciecie1", .5, 1.8 }, odr = .8, kol = { PAL.p2flam, PAL.p2flamj, PAL.pindygo } },
	p2wiel = { n = "BUBBLEGUM CAMEL", hp = 250, exp = 88, zl = { 23, 37 }, r = 1.3, wys = 4.2, pas = 5.8, prog = 10, hoj = 2, od = 20, go = 36, re = .4, glos = { "cialo", .8, .6 }, odr = .25, panc = 15, dud = true, kol = { PAL.p2wiel, PAL.p2wielc, PAL.p2gum } },
	p2krab = { n = "COCO CLAWS", hp = 125, exp = 52, zl = { 13, 22 }, r = .9, wys = 1.9, pas = 3, prog = 8, hoj = 1, od = 19, go = 36, re = .3, glos = { "drewno", .7, 1.5 }, odr = .4, panc = 30, kol = { PAL.czer, PAL.pien, PAL.papier } },
	p2fen = { n = "FIBBING FENNEC", hp = 135, exp = 62, zl = { 15, 25 }, r = .7, wys = 2.6, pas = 4, prog = 8, hoj = 1, od = 22, go = 42, re = .25, glos = { "pisk", .6, 1.5 }, odr = .9, kol = { PAL.p2fen, PAL.papier, PAL.pgrimj } },
	p2kopia = { n = "FIBBING FENNEC?", hp = 6, exp = 0, zl = { 0, 0 }, r = .7, wys = 2.6, pas = 4, prog = 99, hoj = 0, od = 40, go = 60, re = 0, odr = .9, kol = { PAL.pustka, PAL.papier, PAL.fioletj } },
	p2zakl = { n = "KNOT CHARMER", hp = 175, exp = 74, zl = { 18, 30 }, r = .9, wys = 2.8, pas = 4.2, prog = 9, hoj = 2, od = 22, go = 38, re = .4, glos = { "pisk", .5, .8 }, odr = .5, zyw = 15, kol = { PAL.bury, PAL.ppurpura, PAL.skoraj } },
	p2hipo = { n = "HIPPOFLOATAMUS", hp = 420, exp = 116, zl = { 28, 45 }, r = 1.5, wys = 3, pas = 4.6, prog = 12, hoj = 2, od = 18, go = 38, re = .5, glos = { "cialo", 1, .4 }, odr = .05, panc = 25, zyw = 10, dud = true, kol = { PAL.p2hip, PAL.p2gum, PAL.papier } },
	p2dzban = { n = "BOTTOMLESS JUG", hp = 560, exp = 135, zl = { 38, 58 }, r = 1.4, wys = 2.6, pas = 4.4, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "p2duch", kon = "CORK IT!", kol = { PAL.pturkus, PAL.zloto, PAL.p2dymj } },
	p2duch = { n = "JUG SPOOK", hp = 48, exp = 20, zl = { 4, 8 }, r = .6, wys = 1.8, pas = 3, prog = 6, hoj = 1, od = 18, go = 34, re = .2, glos = { "pyk", .5, 1.6 }, odr = 1, kol = { PAL.p2dymj, PAL.p2dym, PAL.czer } },
	p2dzin = { n = "PURRKHAN, DJINN OF THREE WISHES", hp = 124000, bije = 3.1, exp = 330, zl = { 500, 680 }, r = 1.9, wys = 7, pas = 10, prog = 30, hoj = 6, od = 30, odr = .01, panc = 30, zyw = 20, boss = true, kol = { PAL.p2dym, PAL.p2dymj, PAL.zloto, PAL.papier } },
	p2lampa = { n = "WHICH LAMP?", hp = 20000, exp = 0, zl = { 0, 0 }, r = 1.3, wys = 2, pas = 4.2, prog = 99, hoj = 0, od = 60, go = 90, re = 0, odr = 0, stoi = true, dud = true, kol = { PAL.zloto, PAL.zlotoc, PAL.blyskj } },
	p2dlon = { n = "PURRKHAN'S PAW", hp = 60000, exp = 0, zl = { 0, 0 }, r = 1.9, wys = 3.4, pas = 8, prog = 99, hoj = 0, od = 60, go = 90, re = 0, odr = 0, panc = 30, zyw = 20, bije = 3, kol = { PAL.p2dym, PAL.p2dymj, PAL.zloto } },
}
L.STANY = { "p2salut", "p2wypad", "p2odskok", "p2wbity", "p2dmucha", "p2pluje", "p2bierze", "p2czaruje", "p2krazy", "p2kuca", "p2skok", "p2smieje", "p2gra", "p2celuje", "p2slizg", "p2leb", "p2bu" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end

-- ---------- zachowania ----------
local RU = {}
L.RU = RU
local G, Be, kot, N_
local cG, cW, cP, cC, cZ = O.c(PAL.p2gum), O.c(PAL.p2wodaj), O.c(PAL.papier), O.c(PAL.czer), O.c(PAL.zloto)
local ODB, CZ = { 4.6, 8.2, 11, 13 }, { .62, 1.1, 1.48, 1.78 } -- kokos: jak daleko i kiedy odbija się od ziemi
local function zniknij(v) if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 end
function L.start(N)
	N_ = N
	Bo.start(N, RU)
	RU.p2dzban = N.gniazdo
	G, Be, kot = N.G, N.Be, N.kot
	local stan, los, sila = N.nowyStan, N.los, N.sila
	local function gosc() return G.gosc and G.gosc() end
	-- flaming: pojedynek. Salut dziobem, trzy pchnięcia (po każdym odskok), a po ostatnim, najgłębszym, dziób zostaje w ziemi
	function RU.p2flam(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "p2salut" then
			local ost = (w.ile or 1) <= 1
			local prz = w.pier and .62 or .4
			if w.t < prz - .24 then N.obrot(w, G.cel(w, dx, dy), 560 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, ost and 8.4 or 6.4, ost and .6 or .45, .24, 0, w) G.dzwiek("osc", .5, ost and 1.3 or 1.8) end
			if w.t > prz then stan(w, "p2wypad") w.bum, w.traf = nil, false w.sx, w.sy = G.kier(w.rot) G.dzwiek("ciecie1", .7, ost and 1.1 or 1.5) end
		elseif st == "p2wypad" then
			local ost = (w.ile or 1) <= 1
			if w.t < .16 then G.rusz(w, w.sx * (ost and 34 or 22) * dt, w.sy * (ost and 34 or 22) * dt) end
			local a, b = dx * w.sx + dy * w.sy, abs(dx * w.sy - dy * w.sx)
			if not w.traf and w.t < .2 and a > -.4 and a < 3.4 and b < (ost and .95 or .8) then w.traf = true G.boli(sila(w, ost and 13 or 9, ost and 17 or 12), w.sx, w.sy, 6, w) end
			if w.t > .26 then w.ile = (w.ile or 1) - 1 if w.ile <= 0 then stan(w, "p2wbity") G.dzwiek("wbita", .7, 1.6) N.sypnij(w.x + w.sx * 3, w.y + w.sy * 3, .4, 6, PIACH, 4) else stan(w, "p2odskok") w.bo = g:NextInteger(0, 1) * 2 - 1 end end
		elseif st == "p2odskok" then
			local e = min(1, w.t / .26) w.z = sin(e * pi) * 1.1
			if e < 1 then G.rusz(w, (-w.sx * 9 + w.sy * w.bo * 7) * dt, (-w.sy * 9 - w.sx * w.bo * 7) * dt) else w.z = 0 end
			N.obrot(w, G.cel(w, dx, dy), 500 * dt)
			if w.t > .34 then w.z = 0 if d < 8 then stan(w, "p2salut") w.pier, w.bum = nil, nil else stan(w, "stoi") w.odp = .4 end end
		elseif st == "p2wbity" then if w.t > 1.5 then stan(w, "stoi") w.odp = los(.7, 1.4) end
		elseif gon then
			w.odp = max(0, (w.odp or los(0, .8)) - dt)
			N.obrot(w, G.cel(w, dx, dy), 460 * dt)
			if d < 6 and w.odp <= 0 then stan(w, "p2salut") w.ile, w.pier, w.bum = 3, true, nil return end
			-- krąży jak na planszy szermierczej, dopóki nie przyjdzie jego kolej
			w.str = w.str or (g:NextInteger(0, 1) * 2 - 1)
			w.stan = "idzie" local r = d > 5 and 1 or d < 3.4 and -1 or 0 N.gonKota(w, dx * r - dy * w.str * .6, dy * r + dx * w.str * .6, d > 9 and 7.4 or 5.4, dt)
		else w.z = 0 return true end
	end
	-- wielbłąd: żuje, żuje, robi balon większy od głowy i puszcza go w stronę kotka; pęknięta guma klei łapy
	function RU.p2wiel(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "p2dmucha" then
			if w.t < 1 then N.obrot(w, G.cel(w, dx, dy), 200 * dt) end
			if not w.bum then w.bum = true G.dzwiek("g_miech", .8, 1.2) end
			if w.t > 1.25 then
				stan(w, "p2pluje") w.bum = nil G.dzwiek("pyk", 1, .5)
				local x, y = G.kier(w.rot)
				table.insert(N.poc, { typ = "p2balon", x = w.x + x * 2.2, y = w.y + y * 2.2, z = 1.1, vx = x * 6.4, vy = y * 6.4, t = 0, dl = 2.6, dmg = sila(w, 10, 13), kto = w, ef = "lep", r = 1.35, goni = 95, przez = true, po = function(X, Y)
					G.dzwiek("pyk", 1, .8) G.dzwiek("cialo", .6, 1.5) N.sypnij(X, Y, 1.8, 16, GUMA, 6) Be.kaluza(X, Y, 2.3, 4.2, { dmg = sila(w, 3, 4), ef = "lep", kolor = cG, moc = w.mo })
				end })
			end
		elseif st == "p2pluje" then if w.t > .5 then stan(w, "stoi") w.odp = los(1.4, 2.2) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1.2)) - dt)
			local r = N.obrot(w, G.cel(w, dx, dy), 240 * dt)
			if d < 13 and w.odp <= 0 and abs(r) < 30 then stan(w, "p2dmucha") w.bum = nil return end
			if d > 9 then w.stan = "idzie" N.gonKota(w, dx, dy, 4.8, dt) elseif d < 4.5 then w.stan = "idzie" N.gonKota(w, -dx, -dy, 3.4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- krab: podnosi kokos nad głowę i ciska; kokos odbija się od ziemi cztery razy, za każdym razem bliżej
	function RU.p2krab(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p2bierze" then
			if w.t < .4 then N.obrot(w, G.cel(w, dx, dy), 300 * dt)
			elseif not w.bum then
				w.bum = true local x, y = G.kier(w.rot)
				for i = 1, 4 do Be.strefa(w.x + x * ODB[i], w.y + y * ODB[i], 1.45, .25 + CZ[i], sila(w, 11, 15), w, function(X, Y) N.sypnij(X, Y, .8, 5, i == 4 and KOK or PIACH, 5) G.dzwiek("g_p2kokos", 1 - i * .1, .8 + i * .12) end) end
			end
			if w.t > .65 then
				stan(w, "rzut") w.bum = nil G.dzwiek("rzut", .8, .8)
				local x, y = G.kier(w.rot)
				table.insert(N.poc, { typ = "p2kokos", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = w.x + x * ODB[4], Y = w.y + y * ODB[4], t = 0, dl = CZ[4], stoi = true, kto = w })
			end
		elseif w.stan == "rzut" then if w.t > .5 then stan(w, "stoi") w.odp = los(1.5, 2.4) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1.4)) - dt)
			local r = N.obrot(w, G.cel(w, dx, dy), 300 * dt)
			if d < 13.5 and w.odp <= 0 and abs(r) < 25 then stan(w, "p2bierze") w.bum = nil return end
			-- chodzi bokiem, jak to krab
			w.str = w.str or (g:NextInteger(0, 1) * 2 - 1)
			w.stan = "idzie" local q = d > 8.5 and 1 or d < 5 and -.8 or 0 N.gonKota(w, dx * q - dy * w.str, dy * q + dx * w.str, 4.4, dt) if g:NextNumber() < dt * .5 then w.str = -w.str end
		else return true end
	end
	-- fenek: rozstawia dookoła kotka trzy swoje kopie i wszystkie skaczą po kolei. Kopie nie mają cienia ani koła na ziemi i znikają od jednego ciosu
	local function skacze(w, dt, dx, dy, d, praw) -- wspólne dla fenka i kopii; oddaje true, gdy już po skoku
		if w.stan == "p2krazy" then
			-- wszystkie krążą wokół kotka
			w.kat_ = (w.kat_ or 0) + 95 * dt
			local x, y = G.kier(w.kat_) local X, Y = w.x + dx + x * 5.6, w.y + dy + y * 5.6
			local a, b = X - w.x, Y - w.y local n = sqrt(a * a + b * b) if n > .2 then local v = min(11 * dt, n) G.rusz(w, a / n * v, b / n * v) end
			w.rot = G.cel(w, dx, dy) w.faza += dt * 9
			if w.t > w.kol_ then stan(w, "p2kuca") w.bum = nil end
		elseif w.stan == "p2kuca" then
			if w.t < .18 then w.rot = G.cel(w, dx, dy)
			elseif not w.bum then w.bum = true local q = min(1, 7.4 / max(d, .1)) w.cx, w.cy = G.wolne(w.x + dx * q, w.y + dy * q) if praw then Be.strefa(w.cx, w.cy, 1.8, .62, sila(w, 16, 21), w, function(X, Y) N.sypnij(X, Y, 1.2, 8, PIACH, 5) G.dzwiek("cialo", .8, 1.2) end) end end
			if w.t > .42 then stan(w, "p2skok") w.x0, w.y0 = w.x, w.y G.dzwiek("zryw", .5, praw and 1.4 or 1.8) end
		elseif w.stan == "p2skok" then
			local e = min(1, w.t / .38) G.rusz(w, w.x0 + (w.cx - w.x0) * e - w.x, w.y0 + (w.cy - w.y0) * e - w.y) w.z = sin(e * pi) * 2.4
			if e >= 1 then w.z = 0 return true end
		end
		return false
	end
	function RU.p2fen(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "p2czaruje" then
			w.rot = G.cel(w, dx, dy)
			if w.t > .6 and not w.bum then
				w.bum = true G.dzwiek("chaos", .5, 1.7) G.dzwiek("pyk", .8, 1.4)
				local a0, ja = los(0, 360), g:NextInteger(0, 3)
				local kx, ky = w.x + dx, w.y + dy
				for i = 0, 3 do
					local x, y = G.kier(a0 + i * 90) local X, Y = G.wolne(kx + x * 5.6, ky + y * 5.6)
					if i == ja or gosc() then if i == ja then N.sypnij(w.x, w.y, .8, 8, DYM, 5) w.x, w.y = X, Y w.kat_ = a0 + i * 90 w.kol_ = .7 + i * .42 end
					else local v = G.nowy("p2kopia", X, Y, w.mo) v.zly, v.pan, v.bezl = true, w, true stan(v, "p2krazy") v.kat_, v.kol_ = a0 + i * 90, .7 + i * .42 end
					N.sypnij(X, Y, .8, 8, DYM, 5)
				end
				stan(w, "p2krazy")
			end
		elseif st == "p2krazy" or st == "p2kuca" or st == "p2skok" then if skacze(w, dt, dx, dy, d, true) then stan(w, "p2smieje") G.dzwiek("pisk", .7, 1.1) end
		elseif st == "p2smieje" then w.rot = G.cel(w, dx, dy) if w.t > 1.5 then stan(w, "stoi") w.odp = los(1.4, 2.4) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1)) - dt)
			N.obrot(w, G.cel(w, dx, dy), 520 * dt)
			if d < 9 and w.odp <= 0 then stan(w, "p2czaruje") w.bum = nil return end
			if d > 7 then w.stan = "idzie" N.gonKota(w, dx, dy, 7.8, dt) elseif d < 4 then w.stan = "idzie" w.rot = G.kat(-dx, -dy) N.gonKota(w, -dx, -dy, 6.4, dt) else w.stan = "stoi" end
		else w.z = 0 return true end
	end
	function RU.p2kopia(w, dt, dx, dy, d)
		w.t += dt w.kx, w.ky = 0, 0
		local kon = not w.pan or w.pan.hp <= 0 or skacze(w, dt, dx, dy, d, false)
		if kon or w.t > 6 then zniknij(w) N.sypnij(w.x, w.y, 1, 12, DYM, 5) G.dzwiek("pyk", .6, 1.7) end
	end
	-- zaklinacz: gra na flecie, a z trzech koszy wstają liny, kołyszą się i po kolei walą w stronę kotka
	function RU.p2zakl(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p2gra" then
			N.obrot(w, G.cel(w, dx, dy), 260 * dt)
			if not w.bum then w.bum, w.ko = true, 0 w.a0 = los(0, 360) G.dzwiek("pisk", .6, .6) end
			if w.ko < 3 and w.t > .25 + w.ko * .42 then
				local a = w.a0 + w.ko * 120 + los(-20, 20) w.ko += 1
				local x, y = G.kier(a) local kx, ky = w.x + dx + G.zx(w, .45), w.y + dy + G.zy(w, .45)
				local X, Y = G.wolne(kx + x * 4.2, ky + y * 4.2) local r = floor(G.kat(kx - X, ky - Y) / 22.5 + .5) * 22.5 local u, v = G.kier(r)
				table.insert(N.poc, { typ = "p2kosz", x = X, y = Y, z = 0, vx = u, vy = v, t = 0, dl = 1.75, stoi = true, kto = w })
				N.sypnij(X, Y, .6, 6, PIACH, 4) G.dzwiek("szur", .6, 1 + w.ko * .15)
				Be.pas(X, Y, r, 7.6, .85, 1.22, sila(w, 14, 18), w, function() N.sypnij(X + u * 5, Y + v * 5, 1, 7, PIACH, 5) G.dzwiek("rzluk", .9, .7) G.wstrzas(1.5) end)
			end
			if w.t > 2.4 then stan(w, "stoi") w.odp = los(1.8, 2.8) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1.2)) - dt)
			N.obrot(w, G.cel(w, dx, dy), 300 * dt)
			if d < 13 and w.odp <= 0 then stan(w, "p2gra") w.bum = nil return end
			if d > 10 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.2, dt) elseif d < 5.5 then w.stan = "idzie" N.gonKota(w, -dx, -dy, 4.6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- hipopotam: rozpędza się na kole i ślizga się po arenie jak krążek, odbijając się od ścian; potem kręci mu się w głowie
	local function odbicia(w, a, dl)
		local l, x, y = { { w.x, w.y } }, w.x, w.y local u, v = G.kier(a)
		local s, ile = 0, 0
		while s < dl and ile < 4 do
			local X, Y = x + u * .5, y + v * .5
			if G.zajete(X + u * 1.4, Y + v * 1.4) then
				local bx, by = G.zajete(x + (u > 0 and 1.9 or -1.9), y), G.zajete(x, y + (v > 0 and 1.9 or -1.9))
				if bx or not by then u = -u end if by or not bx then v = -v end
				ile += 1 table.insert(l, { x, y }) s += .5
			else x, y = X, Y s += .5 end
		end
		table.insert(l, { x, y })
		return l
	end
	function RU.p2hipo(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "p2celuje" then
			if w.t < .3 then N.obrot(w, G.cel(w, dx, dy), 300 * dt)
			elseif not w.bum then
				w.bum = true w.tor = odbicia(w, w.rot, 24)
				for i = 1, #w.tor - 1 do local p, q = w.tor[i], w.tor[i + 1] local a, b = q[1] - p[1], q[2] - p[2] local n = sqrt(a * a + b * b) if n > .6 then Be.pas(p[1], p[2], G.kat(a, b), n, 1.5, .85, 0, w) end end
				G.dzwiek("g_miech", .9, .6)
			end
			if g:NextNumber() < dt * 20 then N.sypnij(w.x, w.y, 1.4, 1, PIACH, 4) end
			if w.t > 1.1 then stan(w, "p2slizg") w.bum, w.od_, w.dr = nil, 1, 0 w.traf = false G.dzwiek("zryw", 1, .5) end
		elseif st == "p2slizg" then
			local krok_ = 17 * dt
			w.rot += 620 * dt
			while krok_ > 0 do
				local p, q = w.tor[w.od_], w.tor[w.od_ + 1]
				if not q then break end
				local a, b = q[1] - p[1], q[2] - p[2] local n = max(.01, sqrt(a * a + b * b))
				w.sx, w.sy = a / n, b / n
				local z = min(krok_, n - w.dr) w.dr += z krok_ -= z
				w.x, w.y = p[1] + a / n * w.dr, p[2] + b / n * w.dr
				if w.dr >= n - .01 then
					w.od_ += 1 w.dr = 0 w.traf = false
					if w.tor[w.od_ + 1] then G.dzwiek("pyk", 1, .45) G.wstrzas(3) G.krag(w.x, w.y, 2.6, .3) N.sypnij(w.x, w.y, 1.4, 9, WODA, 6) end
				else break end
			end
			if not w.traf and d < 2.15 then w.traf = true G.boli(sila(w, 21, 27), w.sx, w.sy, 14, w) G.dzwiek("pyk", 1, .6) end
			if not w.tor[w.od_ + 1] then stan(w, "p2leb") G.dzwiek("cialo", 1, .5) end
		elseif st == "p2leb" then if w.t > 2 then stan(w, "stoi") w.odp = los(.8, 1.4) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .8)) - dt)
			local r = N.obrot(w, G.cel(w, dx, dy), 220 * dt)
			if d < 13 and w.odp <= 0 and abs(r) < 30 then stan(w, "p2celuje") w.bum = nil return end
			if d > 3.4 then w.stan = "idzie" N.gonKota(w, dx, dy, 4.4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- duszek z dzbana: podpływa slalomem, puchnie i robi BU
	function RU.p2duch(w, dt, dx, dy, d, gon)
		w.t += dt w.z = .35 + sin(G.czas() * 3 + w.dx * 2) * .2
		if w.stan == "p2bu" then
			if not w.bum then w.bum = true Be.strefa(w.x, w.y, 2, .5, sila(w, 8, 11), w, function(X, Y) N.sypnij(X, Y, 1.4, 8, DYM, 5) G.dzwiek("chaos", .4, 1.6) end, O.c(PAL.p2dym)) end
			if w.t > .85 then stan(w, "stoi") w.bum = nil w.odp = los(1, 1.8) end
		elseif gon then
			w.odp = max(0, (w.odp or los(0, .6)) - dt)
			N.obrot(w, G.cel(w, dx, dy), 400 * dt)
			if d < 1.8 and w.odp <= 0 then stan(w, "p2bu") w.bum = nil return end
			local a = sin(G.czas() * 2.6 + w.dx * 3) * .9 local r = w.odp > 0 and d < 5 and -.6 or 1
			w.stan = "idzie" N.gonKota(w, dx * r - dy * a, dy * r + dx * a, 5.6, dt)
		else return true end
	end
end

-- ---------- obrazki ----------
local function co(l, t) for i = 1, #l, 2 do if t < l[i] then return l[i + 1] end end return l[#l] end
function L.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	if ty == "p2dzin" or ty == "p2lampa" or ty == "p2dlon" then return Bo.rysuj(w, duszek, czas, r) end
	local f4 = floor(czas * 5 + w.dx) % 4
	local an, f = "stoi", f4
	if ty == "p2flam" then
		if st == "idzie" then an, f = "idzie", floor(w.faza * .7) % 8 elseif st == "p2salut" then an, f = t < .22 and w.pier ~= false and "salut" or "zamach", 0 elseif st == "p2wypad" then an, f = "cios", t < .1 and 0 or 1 elseif st == "p2odskok" then an, f = "hop", 0 elseif st == "p2wbity" then an, f = "wbity", floor(czas * 8) % 2 end
		return duszek(`p2a{an}{r}{f}`, W.flam, r * 22.5, an, f)
	elseif ty == "p2wiel" then
		if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8 elseif st == "p2dmucha" then an, f = "dmucha", min(3, floor(t / .3)) elseif st == "p2pluje" then an, f = "pluje", t < .15 and 0 or 1 end
		return duszek(`p2b{an}{r}{f}`, W.wielb, r * 22.5, an, f)
	elseif ty == "p2krab" then
		if st == "idzie" then an, f = "idzie", floor(w.faza) % 6 elseif st == "p2bierze" then an, f = "bierze", t < .2 and 0 or 1 elseif st == "rzut" then an, f = "rzuca", t < .12 and 0 or 1 end
		return duszek(`p2c{an}{r}{f}`, W.krab, r * 22.5, an, f)
	elseif ty == "p2fen" or ty == "p2kopia" then
		local kop = ty == "p2kopia"
		if st == "idzie" or st == "p2krazy" then an, f = "idzie", floor(w.faza) % 8 elseif st == "p2czaruje" then an, f = "czaruje", floor(czas * 10) % 2 elseif st == "p2kuca" then an, f = "kuca", 0 elseif st == "p2skok" then an, f = "skok", t < .2 and 0 or 1 elseif st == "p2smieje" then an, f = "smieje", floor(czas * 9) % 2 end
		return duszek(`p2{kop and "k" or "d"}{an}{r}{f}`, W.fenek, r * 22.5, an, f, kop)
	elseif ty == "p2zakl" then
		if st == "idzie" then an = "idzie" elseif st == "p2gra" then an, f = "gra", floor(czas * 7) % 4 end
		return duszek(`p2e{an}{r}{f}`, W.zakl, r * 22.5, an, f)
	elseif ty == "p2hipo" then
		if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8 elseif st == "p2celuje" then an, f = "celuje", floor(czas * 14) % 2 elseif st == "p2slizg" then an, f = "slizg", 0 elseif st == "p2leb" then an, f = "leb", floor(czas * 5) % 2 end
		return duszek(`p2f{an}{r}{f}`, W.hipo, r * 22.5, an, f)
	elseif ty == "p2duch" then
		if st == "p2bu" then an, f = "bu", t < .3 and 0 or 1 else an = "leci" end
		return duszek(`p2g{an}{r}{f}`, W.duszek, r * 22.5, an, f)
	end
	local otw = w.drzy and w.drzy > 0 and 1 + floor(czas * 12) % 3 or 0
	return duszek(`p2n{otw}{otw > 0 and 1 or 0}`, W.dzban, otw, otw > 0 and 1 or 0)
end
function L.zadania(l, duszek)
	local function d(...) local q = { ... } table.insert(l, function() duszek(table.unpack(q)) end) end
	for f = 0, 7 do d("bep2balon" .. f, W.balon, f) d("bep2kokos" .. f, W.kokos, f) end
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, salut = 1, zamach = 1, cios = 2, hop = 1, wbity = 2 } do for f = 0, n - 1 do d(`p2a{an}{r}{f}`, W.flam, r * 22.5, an, f) end end
		for an, n in { stoi = 4, idzie = 8, dmucha = 4, pluje = 2 } do for f = 0, n - 1 do d(`p2b{an}{r}{f}`, W.wielb, r * 22.5, an, f) end end
		for an, n in { stoi = 4, idzie = 6, bierze = 2, rzuca = 2 } do for f = 0, n - 1 do d(`p2c{an}{r}{f}`, W.krab, r * 22.5, an, f) end end
		for an, n in { stoi = 4, idzie = 8, czaruje = 2, kuca = 1, skok = 2, smieje = 2 } do for f = 0, n - 1 do d(`p2d{an}{r}{f}`, W.fenek, r * 22.5, an, f, false) if an == "idzie" or an == "skok" or an == "kuca" then d(`p2k{an}{r}{f}`, W.fenek, r * 22.5, an, f, true) end end end
		for an, n in { stoi = 4, idzie = 4, gra = 4 } do for f = 0, n - 1 do d(`p2e{an}{r}{f}`, W.zakl, r * 22.5, an, f) end end
		for an, n in { stoi = 4, idzie = 8, celuje = 2, slizg = 1, leb = 2 } do for f = 0, n - 1 do d(`p2f{an}{r}{f}`, W.hipo, r * 22.5, an, f) end end
		for an, n in { leci = 4, bu = 2 } do for f = 0, n - 1 do d(`p2g{an}{r}{f}`, W.duszek, r * 22.5, an, f) end end
	end
	Bo.zadania(l, duszek)
end
L.POC = { p2balon = W.balon, p2kokos = W.kokos, p2kosz = function(f) return W.kosz(f // 8 * 22.5, math.min(f % 8, 6)) end }
for k, f in Bo.POC do L.POC[k] = f end
-- co klatkę u każdego gracza: skaczący kokos i lina, która wstaje z kosza i pada
local function pocisk(p, dt)
	if p.typ == "p2kokos" and p.X0 then
		local od, cz = 0, 0
		for i = 1, 4 do
			if p.t <= CZ[i] then local e = (p.t - cz) / (CZ[i] - cz) local s = (od + (ODB[i] - od) * e) / ODB[4] p.x, p.y, p.z = p.X0 + (p.X - p.X0) * s, p.Y0 + (p.Y - p.Y0) * s, sin(e * pi) * (3.6 - i * .6) + (i == 1 and 2 * (1 - e) or 0) break end
			od, cz = ODB[i], CZ[i]
		end
	elseif p.typ == "p2kosz" and not p.fr then
		local r = floor(G.kat(p.vx, p.vy) / 22.5 + .5) % 16
		p.fr = function(q) local t = q.t return r * 8 + (t < .15 and 0 or t < .3 and 1 or t < 1 and 2 + floor(t * 6) % 2 or t < 1.12 and 4 or t < 1.2 and 5 or 6) end
	elseif not p.fr then Bo.pocisk(p) end
end

-- kokos, kosz i guma w poziomach 1 i 2 (mają własne krok i podloga)
function L.pociski(dt) for _, p in Be.poc do if p.typ == "p2kokos" or p.typ == "p2kosz" then pocisk(p, dt) end end end
function L.balony(ekran, O_) for _, p in Be.poc do if p.typ == "p2balon" then local X, Y = ekran(p.x, p.y) O_.krag(X, Y, 2.3, min(1, p.t / p.dl), cG) end end end

-- ---------- przeszkody: miraże i fontanny ----------
-- Miraż: skrzynia albo palmowy pień, które falują i nie mają cienia. Dotknięty rozpływa się, a czasem coś w nim siedziało.
-- Fontanna co kilka sekund sika wodą na podłogę: strumień odpycha kotka i potwory, a przy okazji gasi ogień.
local FONT = { { 26.4, 5.4 }, { 35, 4.6 }, { 25.6, 11.9 }, { 31.1, 15.9 } } -- kratki układu, te same liczby są w narzedzia/las/mapa_pus2.py
local FC, FU, FW, FR = 8, 1.1, 1.5, 6.4 -- co ile sekund, jak długo bulgocze przedtem, jak długo sika i jak daleko
local mi, fo, ktory = {}, {}, nil
local function widac(x, y) return require(script.Parent.Kampania).widziane(x, y) end -- czy to miejsce jest już odkryte
local function przygotuj()
	local z = O.zlozona and O.zlozona("pus2")
	local u = z and z.u or L.UKLAD
	if ktory == u then return end
	ktory = u table.clear(mi) table.clear(fo)
	local SX, SY = #u[1] * 2, #u * 2
	local function sr(i, j) return i * 4 + 2 - SX, SY - j * 4 - 2 end
	for i, q in z and z.gdzie and z.gdzie.fontanna or FONT do local x, y if z then x, y = q.x or q[1], q.y or q[2] else x, y = sr(q[1], q[2]) end table.insert(fo, { x = x, y = y, od = i * 2.3, r = 0 }) end
	-- miejsca miraży wynikają z samego układu, więc u każdego gracza są takie same
	local zn = {}
	for j = 1, #u do for i = 1, #u[1] do local c = u[j]:sub(i, i) if c ~= " " and c ~= "." and c ~= "~" and c ~= "=" then table.insert(zn, { i - 1, j - 1, c }) end end end
	local boss = nil for _, q in zn do if q[3] == "M" then boss = u.pok[q[2] + 1]:sub(q[1] + 1, q[1] + 1) end end
	local kand = {}
	for j = 1, #u do for i = 1, #u[1] do if u[j]:sub(i, i) == "." and u.pok[j]:sub(i, i) ~= boss then table.insert(kand, { i - 1, j - 1, (i * 7919 + j * 104729 + i * j * 31) % 9973 }) end end end
	table.sort(kand, function(a, b) return a[3] < b[3] end)
	for _, k in kand do
		if #mi >= 11 then break end
		local ok = true
		for _, q in zn do if (q[1] - k[1]) ^ 2 + (q[2] - k[2]) ^ 2 < (q[3] == "S" and 40 or 4.5) then ok = false end end
		local x, y = sr(k[1], k[2])
		for _, q in mi do if (q.x - x) ^ 2 + (q.y - y) ^ 2 < 420 then ok = false end end
		for _, q in fo do if (q.x - x) ^ 2 + (q.y - y) ^ 2 < 80 then ok = false end end
		if ok and not (G.zajete(x + 1, y) or G.zajete(x - 1, y) or G.zajete(x, y + 1) or G.zajete(x, y - 1)) then table.insert(mi, { x = x, y = y, typ = #mi % 3 == 2 and 2 or 1, los = k[3] % 5 }) end
	end
end
L.miraze, L.fontanny = mi, fo -- do prób
function L.krok(dt)
	Bo.krok(dt)
	for _, p in Be.poc do if p.typ:sub(1, 2) == "p2" then pocisk(p, dt) end end
	przygotuj()
	for _, m in mi do
		if m.nie then m.nie += dt
		elseif kot.hp > 0 and (m.x - kot.x) ^ 2 + (m.y - kot.y) ^ 2 < 5.5 then
			m.nie = 0 G.dzwiek("szur", 1, 1.7) G.dzwiek("pyk", .6, .5) N_.sypnij(m.x, m.y, 1.4, 14, { PAL.ppiasekj, PAL.p2wodaj, PAL.papier }, 5)
			pcall(function() require(script.Parent.Kampania).napis(m.los < 3 and "JUST A MIRAGE" or "MIRAGE BITES BACK!", cW) end)
			if m.los >= 3 and not (G.gosc and G.gosc()) then
				for i = 1, m.los == 4 and 3 or 1 do local x, y = G.kier(i * 120) x, y = G.wolne(m.x + x * 2, m.y + y * 2) local v = G.nowy(m.los == 4 and "p2duch" or "p2fen", x, y, L.MO) v.zly, v.odp = true, .8 end
			end
		end
	end
	for _, f in fo do
		local t = (G.czas() + f.od) % FC
		local stary = f.t or 0
		f.t = t
		local blisko = (f.x - kot.x) ^ 2 + (f.y - kot.y) ^ 2 < 500
		if blisko and t > FC - FU - FW and stary <= FC - FU - FW then G.dzwiek("mikstura", .5, .7) end
		if t > FC - FW then
			if stary <= FC - FW and blisko then G.dzwiek("przewrot", .8, .6) end
			local e = min(1, (t - FC + FW) / .3)
			local x, y = kot.x - f.x, kot.y - f.y local d = sqrt(x * x + y * y)
			if d < FR * e and d > .3 and kot.hp > 0 and kot.anim ~= "zryw" and not kot.scena then
				local v = 11 * (1 - .45 * d / FR) * dt G.rusz(kot, x / d * v, y / d * v)
				local Ef = require(script.Parent.Efekty) if Ef.l.ogien then Ef.l.ogien = nil G.dzwiek("lod", .5, 1.4) end
			end
			if not (G.gosc and G.gosc()) then for _, w in G.wrogowie do if w.hp > 0 and w.bt and not w.bt.stoi and not w.bt.boss and not w.pod then
				local a, b = w.x - f.x, w.y - f.y local n = sqrt(a * a + b * b) if n < FR and n > .3 then G.rusz(w, a / n * 7 * dt, b / n * 7 * dt) end
			end end end
			if blisko and g:NextNumber() < dt * 40 then local a = g:NextNumber(0, 2 * pi) G.kostka(f.x + cos(a) * FR * .85, f.y + sin(a) * FR * .85, .2, WODA[g:NextInteger(1, 3)], 4) end
		end
	end
end
function L.czysc() Bo.czysc() ktory = nil end
function L.podloga(ekran, O_)
	Bo.podloga(ekran, O_)
	for _, p in Be.poc do if p.typ == "p2balon" then local X, Y = ekran(p.x, p.y) O_.krag(X, Y, 2.3, min(1, p.t / p.dl), cG) end end
	for _, f in fo do
		if (f.x - kot.x) ^ 2 + (f.y - kot.y) ^ 2 < 900 and f.t and widac(f.x, f.y) then
			local X, Y = ekran(f.x, f.y)
			if f.t > FC - FW then local e = min(1, (f.t - FC + FW) / .3) O_.krag(X, Y, FR * e, .7, cW) O_.krag(X, Y, FR * ((f.t * 2) % 1), 0, cP)
			elseif f.t > FC - FU - FW then O_.krag(X, Y, FR, (f.t - FC + FU + FW) / FU * .5, cW)
			elseif f.t < 2.4 then O_.krag(X, Y, FR * (1 - f.t / 2.4 * .4), .45 * (1 - f.t / 2.4), cW) end
		end
	end
end
-- faluje obrazkiem: wiersze przesuwają się na boki; roz = 0..1 rozpływa się
local ru32, wu32, ru8, wu8 = buffer.readu32, buffer.writeu32, buffer.readu8, buffer.writeu8
local function faluj(s, f, roz)
	local M = 5 + floor(roz * 22) local w, h = s.w + 2 * M, s.h
	local col, z = buffer.create(w * h * 4), buffer.create(w * h)
	for y = 0, h - 1 do
		local p = floor(sin(y * .28 + f * pi / 4) * (2.2 + roz * 18) + .5)
		if roz > 0 then p = floor(p + (y // 3 % 2 == 0 and 1 or -1) * roz * 8) end
		for x = 0, s.w - 1 do
			local c = ru32(s.col, (y * s.w + x) * 4)
			if c ~= 0 and (roz == 0 or (x * 7 + y * 13) % 17 / 17 > roz) and not ((y + f * 2) % 16 < 1) then local i = y * w + x + M + p wu32(col, i * 4, c) wu8(z, i, ru8(s.z, y * s.w + x)) end
		end
	end
	return { col = col, w = w, h = h, z = z, ox = s.ox - M, oy = s.oy }
end
local function miraz(typ, f, roz) return faluj(typ == 1 and E.skrzynia(0, false, false) or E.pien(), f, roz) end
function L.duszki(dodaj, duszek, czas)
	Bo.duszki(dodaj, duszek, czas)
	for _, m in mi do
		if (m.x - kot.x) ^ 2 + (m.y - kot.y) ^ 2 < 1100 and widac(m.x, m.y) then
			if not m.nie then local f = floor(czas * 9) % 8 dodaj(duszek(`p2mir{m.typ}{f}`, miraz, m.typ, f, 0), m, .1 + sin(czas * 2 + m.x) * .06)
			elseif m.nie < .6 then local q = min(4, 1 + floor(m.nie / .15)) dodaj(duszek(`p2mix{m.typ}{q}`, miraz, m.typ, q * 2, q * .22), m, .1 + m.nie * 1.4) end
		end
	end
	for i, f in fo do
		if f.t and (f.x - kot.x) ^ 2 + (f.y - kot.y) ^ 2 < 1100 and widac(f.x, f.y) then
			if f.t > FC - FW then
				local q = floor(czas * 14) % 4
				for a = 0, 7 do
					local x, y = cos(a * pi / 4), sin(a * pi / 4)
					for k = 0, 2 do local e = (k + (czas * 2.6) % 1) / 3 dodaj(duszek("p2stru" .. (a + k + q) % 4, E.strumien, (a + k + q) % 4), { x = f.x + x * FR * e, y = f.y + y * FR * e }, 3 + sin(e * pi) * 1.6 - e * 3) end
				end
			elseif f.t > FC - FU - FW then dodaj(duszek("p2bulg" .. floor(czas * 12) % 4, E.bulgot, floor(czas * 12) % 4), { x = f.x + .1, y = f.y - .1 }, 3.3) end
		end
	end
end

-- ---------- rzeczy krainy i kot z zadaniem ----------
for k, v in E.RZECZY do L[k] = v end
L.MOWA = {
	kot = "p2ratownik", n = "LIFEGUARD PADDLES",
	nowe = "Swimmer in trouble!\nMy best diver, SIR QUACK,\nswam off. I can't swim!", ma = "He is by the far fountain,\npast the bazaar.\nHe is rubber. And brave.", gotowe = "SIR QUACK! You're alive!\nPsst: a wall by the\ngarden is not a wall.", koniec = "No running by the pool!\nNo swimming either.\nWho would save you?",
	ile = function() return require(script.Parent.Kampania).st.p2kaczka and 1 or 0 end, trzeba = 1, zl = 4200, exp = 2600,
	rzecz = { k = "p2kaczka", tab = "SIR QUACK", n = "SIR QUACK RESCUED", m = E.kaczka }, nag = "helms", jak = 4,
}
L.RADAK = "Sir Quack floats by the far fountain, past the bazaar."
-- ---------- losowe mapy poziomów 1 i 2 (opis pól: Skladak.luau; rzeczy rysuje atlas w narzedzia/las/mapa_pus2.py) ----------
L.LOSUJ = { gr = { f = 4, w = 3, c = 4, e = 3, o = 3, g = 2, s = 3 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 2 }
-- kępy trawy tam, gdzie pod piaskiem jest woda
local function kepa(x, y) return sin(x * .19 + 1.4 * sin(y * .11)) + sin(y * .23 + 1.2 * sin(x * .15 + 2)) end
L.kepa = kepa
L.KRAJ = {
	rozstaw = 4.2, prog = 3.3,
	zie = function(x, y, q)
		if q.sz < 1.5 and not q.r then return q.sz < .9 and q.k == 1 and "p2plyt" or "p2piasc", 1 end
		if q.mokro then return "p2traw", 0 end
		if q.rd and q.rd < 11 then return q.rd > 10 and "p2kaf" or q.rd < 2.6 and (q.k == 1 and "p2kaf" or "p2plyt") or q.k == 1 and "p2plyt" or "p2plytc", 1 end
		local f = kepa(x, y)
		return f > .95 and "p2traw" or f > .7 and "p2trawc" or f > -.5 and "p2pias" or f > -1.1 and "ppiasekj" or "p2piasc", 0
	end,
	spod = function(x, y) return kepa(x, y) > .3 and "p2trawc" or "p2piasc" end,
	woda = { "p2woda", "p2woda", "p2woda", "p2wodaj" }, brzeg = { "palki", .4, "trawka", .3 }, naWodzie = { { "lotos", .16 } },
	sciany = { { "palma", 14, 7 }, { "krzak", 16, 5 }, { "agawa", 10, 8 }, { "glaz", 8, 9 }, { "dzban", 6, 12 }, { "ostaniec", 5, 14 } },
	luz = { { "trawka", 170, 1.2 }, { "kwiat", 60, 2 }, { "poduszka", 8, 9 }, { "worki", 10, 8 }, { "skrzynka", 10, 8 } },
	jezioro = {},
	arena = { mur = { { "dzban", 5 } } },
	duza = { mur = { { "fontanna", 1 }, { "palma", 3 }, { "dzban", 3 } }, luz = { { "kwiat", 10 } } },
	tematy = {
		{ mur = { { "studnia", 1 }, { "palma", 2 }, { "siodlo", 2 } }, luz = { { "trawka", 10 } } }, -- postój karawany
		{ tyl = { "namiot" }, mur = { { "koksownik", 2 }, { "stolik", 1 } }, luz = { { "poduszka", 4 } } }, -- herbatka
	},
}
L.GLOSY = require(script.Parent.Pus2g)
L.OTOCZ = require(script.Parent.Pus2o)
return L
