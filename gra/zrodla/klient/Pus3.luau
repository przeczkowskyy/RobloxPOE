--!native
--!optimize 2
-- Kraina pustyni 3: THUNDER CANYON, kanion z mostami nad przepaścią. Tu są liczby, zachowania potworów, przeszkody i teksty.
-- Wygląd potworów i rzeczy: Pus3b.luau, walka z Mamą Roc: Pus3d.luau (wygląd Pus3c.luau), otoczenie i niebo: Pus3o.luau, dźwięki: Pus3g.luau, układ: UkladPus3.luau (robi go narzedzia/las/mapa_pus3.py).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = require(script.Parent.Pus3b)
local B = require(script.Parent.Pus3d)
local W3 = require(script.Parent.Pus3c)
local L = {}
L.UKLAD = require(script.Parent.UkladPus3)
L.N, L.MO, L.MAPA, L.WAGA = "THUNDER CANYON", 4.3, "p3skala", { 3.1, 2.2 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local g = Random.new()
local function kol(h) return R.u32(R.hx(h)) end
local PYL, ZIEM, ISK = { PAL.p3pyl, PAL.p3piasj, PAL.p3krem }, { PAL.p3skala, PAL.p3skalaj, PAL.p3pyl, PAL.p3fio }, { PAL.blyskj, PAL.zloto, PAL.czerj }

-- ---------- lista (opis pól w Bestie.luau) ----------
L.T = {
	p3pan = { n = "ROLLY DILLO", hp = 215, exp = 74, zl = { 17, 28 }, r = .9, wys = 1.7, pas = 2.8, prog = 10, hoj = 1, od = 22, go = 42, re = .3, glos = { "cialo", .6, 1.2 }, odr = .4, panc = 30, kol = { PAL.p3pan, PAL.p3panc, PAL.p3panj } },
	p3sur = { n = "BOOMKAT", hp = 160, exp = 66, zl = { 16, 26 }, r = .7, wys = 2.2, pas = 3.2, prog = 8, hoj = 1, od = 23, go = 42, re = .25, glos = { "pisk", .6, 1.3 }, odr = .8, kol = { PAL.p3sur, PAL.p3surc, PAL.zloto } },
	p3kak = { n = "PRICKLY THE KID", hp = 300, exp = 88, zl = { 21, 34 }, r = .9, wys = 2.7, pas = 4, prog = 12, hoj = 2, od = 21, go = 42, re = .4, glos = { "drewno", .7, 1.1 }, odr = .2, panc = 20, kol = { PAL.p3kak, PAL.p3kakc, PAL.p3kakj, PAL.czer } },
	p3str = { n = "SPEEDING TICKET", hp = 165, exp = 66, zl = { 16, 26 }, r = .75, wys = 2.2, pas = 3.2, prog = 8, hoj = 1, od = 25, go = 46, re = .15, glos = { "pisk", .6, .9 }, odr = .8, kol = { PAL.p3str, PAL.p3strj, PAL.p3strc } },
	p3gek = { n = "STICKY RICKY", hp = 205, exp = 72, zl = { 17, 28 }, r = .85, wys = 1.4, pas = 2.6, prog = 10, hoj = 1, od = 20, go = 38, re = .35, glos = { "cialo", .6, 1.4 }, odr = .5, zyw = 15, kol = { PAL.pturkus, PAL.pturkusj, PAL.ppurpura } },
	p3koz = { n = "BILLY ROCKS", hp = 340, exp = 94, zl = { 23, 36 }, r = 1, wys = 2.4, pas = 3.6, prog = 12, hoj = 2, od = 20, go = 42, re = .35, glos = { "cialo", .7, .8 }, odr = .15, panc = 25, kol = { PAL.p3koz, PAL.p3kozc, PAL.p3rog } },
	p3mal = { n = "POKEY", hp = 56, exp = 24, zl = { 6, 11 }, r = .55, wys = 1.2, pas = 2, prog = 6, hoj = 0, od = 22, go = 40, re = .15, glos = { "pisk", .5, 1.7 }, odr = 1, kol = { PAL.p3kak, PAL.p3kakj, PAL.roz } },
	p3tnt = { n = "TNT DAYCARE", hp = 700, exp = 145, zl = { 40, 62 }, r = 1.35, wys = 2, pas = 4.2, prog = 99, hoj = 2, od = 17, go = 22, re = 0, odr = 0, stoi = true, dud = true, rodzi = "p3mal", kon = "DAYCARE CLOSED", kol = { PAL.czer, PAL.czerj, PAL.p3drew, PAL.zloto } },
	p3jajko = { n = "GRUMPY EGG", hp = 40, exp = 0, zl = { 0, 0 }, r = .8, wys = 1.9, pas = 2.6, prog = 99, hoj = 0, od = 60, go = 90, re = 0, odr = 0, dud = true, kol = { PAL.p3jajo, PAL.papier, PAL.zloto } },
	p3galaz = { n = "NEST WALL", hp = 75, exp = 0, zl = { 0, 0 }, r = .8, wys = 1.6, pas = 2.4, prog = 99, hoj = 0, od = 60, go = 90, re = 0, odr = 0, dud = true, glos = { "drewno", .7, .8 }, kol = { PAL.p3drew, PAL.p3drewj, PAL.p3drewc } },
	p3piskle = { n = "MOMMY'S BOY", hp = 36, exp = 0, zl = { 0, 0 }, r = .6, wys = 1.5, pas = 2.4, prog = 99, hoj = 0, od = 60, go = 90, re = 0, odr = 1, kol = { PAL.zloto, PAL.papier, PAL.zlotoc } },
	p3roc = { n = "MAMA ROC", hp = 275000, bije = 3.3, exp = 360, zl = { 540, 720 }, r = 2.1, wys = 6.4, pas = 9.4, prog = 38, hoj = 6, od = 34, odr = 0, panc = 28, zyw = 20, boss = true, dud = true, kol = { PAL.p3pio, PAL.p3pioj, PAL.p3piok, PAL.stalj } },
}
L.STANY = { "p3zwija", "p3toczy", "p3kreci", "p3rzuca", "p3zatyka", "p3mierzy", "p3strzela", "p3chlodzi", "p3gapi", "p3rwie", "p3pedzi", "p3dyszy", "p3wspina", "p3jezyk", "p3jezykS", "p3ciagnie", "p3chrup", "p3dlawi", "p3sklad", "p3skacze", "p3tupie", "p3beczy", "p3hopp", "p3hop" }
for _, s in B.STANY do table.insert(L.STANY, s) end
L.KTO = {
	r = "p3str p3str", p = "p3pan p3pan p3pan", b = "p3sur p3sur p3sur", o = "p3kak p3kak", s = "p3kak p3mal p3mal p3mal", e = "p3koz p3koz",
	f = "p3gek p3gek p3gek", g = "p3koz p3pan p3sur", N = "p3tnt",
}
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "p3roc", "please do not touch the eggs", B.SCENKI, B.SMIERC
L.RADA = "Iron feathers attract lightning, and lightning attracts Mama. Lure her into it, then hit hard. Smash the eggs before they hatch!"
L.RADAK = "Buttercup leans against a broken wagon, far in the east, past the mine."

L.POC = {}
for k, f in B.POC do L.POC[k] = f end
L.POC.p3kula = M.kula
function L.POC.p3dyn(f) return M.dynamit(f % 8) end
function L.POC.p3dynL(f) return M.dynamit(8 + f % 4) end
function L.POC.p3kurz(f) return M.kurz(f % 6) end
-- cień spadającego kamienia rysuje silnik, tu sam kamień w większej wersji
function L.POC.p3glazik(f) local o = R.model(f * 45, 1.5) local b = o:at(0, 0, .6, 0, 1, f * 45, f * 30) b:m(0, 0, -3.4, 7, 6, 6.8, PAL.p3skala) b:m(0, 0, -2.4, 8.2, 4.6, 4.6, PAL.p3skalac) b:m(.6, .4, 3, 4, 4, 1.2, PAL.p3skalaj) b:m(-3.6, 0, -1, 1.4, 3, 3, PAL.p3fio) return R.duszek(o, { prog = .5 }) end
local FRP = { p3dynL = function(q) return floor(q.t * (6 + q.t * 9)) % 4 end, p3kurz = function(q) local e = q.t / q.dl return e < .06 and 0 or e < .12 and 1 or e > .92 and 5 or e > .8 and 4 or 2 + floor(q.t * 5) % 2 end }

-- ---------- ruch ----------
L.RU = B.RU
local RU = L.RU
local G_, kot_, Be_, NN = nil, nil, nil, nil
local DYN = {} -- leżące laski dynamitu (tylko u gospodarza)
local poj = nil -- kto teraz stoi do pojedynku: zawsze najwyżej jeden kaktus
-- obrażenia od przeszkód i wybuchów, które nie mają właściciela
local ZIEMIA = { mo = L.MO, bt = { bije = 1.7 } }
-- ile godnych sekund trwa pojedynek i jakie słowo kaktus krzyknie dla zmyłki; liczone z miejsca, w którym stoi, więc u wszystkich graczy wychodzi to samo
local ZMYL = { "DRAPES!", "DRUMS!", "DRY SOCKS!", "DRAGON!" }
local function pojedynek(w) local h = floor(abs((w.dx or w.x) * 3.7 + (w.dy or w.y) * 5.3) + (w.ile or 0) * 7) return 1.25 + h % 5 * .16, h % 3 ~= 0 and ZMYL[h % 4 + 1] or nil end

function L.start(N)
	NN = N B.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	G_, kot_, Be_ = G, G.kot or kot, Be
	local St = require(script.Parent.Stany)
	local obrot, idz, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.idz, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local cP, cJ = kol(PAL.p3pyl), kol(PAL.roz)
	local function traf(w, d, dx, dy, ro, a, b, moc, ef) if w.traf or d > ro then return end w.traf = true G.boli(sila(w, a, b), dx / max(d, .1), dy / max(d, .1), moc, w, ef) end
	local function jedz(w, v, dt) local x, y = w.x, w.y G.rusz(w, w.sx * v * dt, w.sy * v * dt) w.faza += dt * v * 1.5 return abs(w.x - x) < abs(w.sx) * v * dt * .4 and abs(w.sx) > .15, abs(w.y - y) < abs(w.sy) * v * dt * .4 and abs(w.sy) > .15 end
	local function widzi(w, dx, dy, d) for i = 1, floor(d) do if G.wysokie(w.x + dx / d * i, w.y + dy / d * i) then return false end end return true end
	-- przeszkody i dynamit krzywdzą też potwory: cz = jaka część ich życia; dobija krwawienie, więc nagroda jest zwykła
	function L.ran(w, cz) if w.hp <= 0 or w.bt.boss or w.ukr or w.pod then return end w.hp = max(1, w.hp - w.mhp * cz) w.zly = true w.bl = .12 St.krwaw(w, w.mhp * .25) end
	-- wybuch dynamitu; wrog = kotek go odkopnął, więc boli głównie potwory
	local function wybuch(x, y, ro, wrog)
		G.dzwiek("wybuch", .8, 1.1) G.wstrzas(5) sypnij(x, y, ro * .8, 22, ISK, 9) sypnij(x, y, ro * .7, 12, ZIEM, 7)
		for _, v in G.wrogowie do if v.hp > 0 and (v.x - x) ^ 2 + (v.y - y) ^ 2 < (ro + v.r) ^ 2 then L.ran(v, wrog and .55 or .25) end end
	end
	L.wybuch = wybuch
	local function lezy(w, x, y, lont, ro, dmg, wrog)
		local q = { x = x, y = y, ro = ro, dmg = dmg, w = w, zegar = lont }
		q.p = { typ = "p3dynL", x = x, y = y, z = 0, t = 0, dl = lont, stoi = true, kto = w, fr = FRP.p3dynL } table.insert(poc, q.p)
		q.s = Be.strefa(x, y, ro, lont, dmg, nil, function(X, Y) q.zegar = 0 wybuch(X, Y, ro, wrog) end)
		table.insert(DYN, q) G.dzwiek("wbita", .4, 1.6)
	end
	-- odkopnięcie: laska leci dalej z resztą lontu
	function L.kopnij(q, x, y)
		for i = #Be.strefy, 1, -1 do if Be.strefy[i] == q.s then table.remove(Be.strefy, i) end end q.p.dl = 0 q.zegar = 0
		local X, Y = G.wolne(q.x + x * 7, q.y + y * 7)
		G.dzwiek("bron", .8, 1.3) G.krag(q.x, q.y, 1.4, .25)
		table.insert(poc, { typ = "p3dyn", x = q.x, y = q.y, z = .5, X0 = q.x, Y0 = q.y, X = X, Y = Y, t = 0, dl = .42, dmg = 0, kto = q.w, po = function(a, b) lezy(q.w, a, b, .4, q.ro + .4, q.dmg * .5, true) end })
	end

	-- pancernik: zwija się i jako kula odbija się od ścian, aż zakręci mu się w głowie
	function RU.p3pan(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p3zwija" then
			if w.t < .22 then obrot(w, G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)), 700 * dt)
			elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 11, .95, .42, 0, w) G.dzwiek("szur", .6, 1.3) end
			if w.t > .66 then w.bum = nil nowyStan(w, "p3toczy") w.sx, w.sy = G.kier(w.rot) w.odb, w.traf = 0, false G.dzwiek("zryw", .6, .8) end
		elseif w.stan == "p3toczy" then
			local a, b = jedz(w, 13.5, dt)
			w.z = abs(sin(w.t * 9)) * .25
			if a or b then
				if a then w.sx = -w.sx end if b then w.sy = -w.sy end
				-- przy odbiciu trochę skręca w stronę kotka
				local e = max(d, .1) local x, y = w.sx + dx / e * .45, w.sy + dy / e * .45 local n = max(.2, sqrt(x * x + y * y)) if not a or x * w.sx > 0 then if not b or y * w.sy > 0 then w.sx, w.sy = x / n, y / n end end
				w.odb += 1 w.traf = false w.rot = G.kat(w.sx, w.sy) G.dzwiek("uderzenie", .6, 1.5) sypnij(w.x, w.y, .8, 7, ZIEM, 6)
				if w.odb < 4 then Be.pas(w.x, w.y, w.rot, 6, .8, .3, 0, w) end
			end
			if g:NextNumber() < dt * 26 then G.kostka(w.x - w.sx * .6, w.y - w.sy * .6, .1, PYL[g:NextInteger(1, 3)], 2.4) end
			traf(w, d, w.sx, w.sy, 1.4, 14, 18, 10)
			if w.odb >= 4 or w.t > 2.3 then w.z = 0 nowyStan(w, "p3kreci") end
		elseif w.stan == "p3kreci" then if w.t > 1.5 then nowyStan(w, "stoi") w.odp = los(.8, 1.7) end
		else
			w.z = 0
			if not gon then return true end
			w.odp = max(0, (w.odp or los(.2, .9)) - dt)
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d < 10 and d > 1.6 and w.odp <= 0 and widzi(w, dx, dy, d) then nowyStan(w, "p3zwija") return end
			if d > 5 then w.stan = "idzie" gonKota(w, dx, dy, 4.6, dt) elseif d < 3.4 then w.stan = "idzie" idz(w, -dx, -dy, 3.4, dt) else w.stan = "stoi" end
		end
	end
	-- surykatka: rzuca dynamit z długim lontem, zatyka uszy i czeka; laskę można odkopnąć ciosem albo przewrotem
	function RU.p3sur(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p3rzuca" then
			if w.t < .5 then obrot(w, G.cel(w, dx, dy), 500 * dt) end
			if w.t > .55 and not w.bum then
				w.bum = true local X, Y = G.wolne(kot.x + G.zx(w, .75) + los(-.6, .6), kot.y + G.zy(w, .75) + los(-.6, .6)) local dmg = sila(w, 20, 26)
				table.insert(poc, { typ = "p3dyn", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .7, dmg = 0, kto = w, po = function(a, b) if w.hp > 0 then lezy(w, a, b, 1.35, 2.7, dmg) end end })
				G.dzwiek("zryw", .5, 1.4)
			end
			if w.t > .85 then w.bum = nil nowyStan(w, "p3zatyka") end
		elseif w.stan == "p3zatyka" then if w.t > 1.5 then nowyStan(w, "stoi") w.odp = los(.9, 1.7) end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or los(.2, 1.2)) - dt)
			if d < 11 and w.odp <= 0 then nowyStan(w, "p3rzuca") return end
			if d < 4.6 then w.stan = "idzie" w.rot = G.kat(-dx, -dy) gonKota(w, -dx, -dy, 5.6, dt)
			elseif d > 8.6 then w.stan = "idzie" obrot(w, G.cel(w, dx, dy), 420 * dt) gonKota(w, dx, dy, 5, dt)
			else w.stan = "stoi" obrot(w, G.cel(w, dx, dy), 420 * dt) end
		end
	end
	-- kaktus: pojedynek w samo południe. Kotek zastyga w celowniku i musi się przeturlać dokładnie na „DRAW!”
	function RU.p3kak(w, dt, dx, dy, d, gon)
		w.t += dt
		if poj == w and w.stan ~= "p3mierzy" and w.stan ~= "p3strzela" then poj = nil end
		if w.stan == "p3mierzy" then
			poj = w obrot(w, G.cel(w, dx, dy), 500 * dt)
			-- kto pierwszy, ten lepszy: porządny cios w trakcie celowania psuje mu cały pojedynek
			if w.hp < (w.hpP or w.hp) - w.mhp * .16 then G.dzwiek("pyk", .8, .8) nowyStan(w, "p3gapi") return end
			if kot.hp <= 0 or d > 15 then nowyStan(w, "stoi") w.odp = 1 return end
			if w.t > pojedynek(w) then nowyStan(w, "p3strzela") G.dzwiek("g_gong", 1, 1.5) G.dzwiek("grom", .4, 1.6) end
		elseif w.stan == "p3strzela" then
			if w.t < .36 then obrot(w, G.cel(w, dx, dy), 900 * dt)
			elseif not w.bum then
				w.bum = true w.ile = (w.ile or 0) + 1
				local x, y = G.kier(w.rot) G.dzwiek("strzal", 1, .7) G.wstrzas(3) sypnij(w.x + x * 1.2, w.y + y * 1.2, .4, 6, ISK, 6)
				local czysto = widzi(w, dx, dy, d) and kot.anim ~= "zryw" and kot.niet <= 0 and kot.hp > 0
				for q = -1, 1, 2 do table.insert(poc, { typ = "p3kula", x = w.x + x - y * q * .5, y = w.y + y + x * q * .5, z = 1.4, vx = x * 52, vy = y * 52, t = 0, dl = czysto and max(.03, (d - 1) / 52) or .3, dmg = 0, r = 0, kto = w }) end
				if czysto then G.boli(sila(w, 26, 32), dx / max(d, .1), dy / max(d, .1), 12, w) else w.pud = true end
			end
			if w.t > .5 then w.bum = nil local p = w.pud w.pud = nil nowyStan(w, p and "p3gapi" or "p3chlodzi") if p then G.dzwiek("pyk", .8, .7) end end
		elseif w.stan == "p3chlodzi" then if w.t > 1 then nowyStan(w, "stoi") w.odp = los(1.4, 2.4) end
		elseif w.stan == "p3gapi" then if w.t > 2.2 then nowyStan(w, "stoi") w.odp = los(1, 1.8) end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or los(.2, .8)) - dt)
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if poj and (poj.hp <= 0 or poj.stan ~= "p3mierzy" and poj.stan ~= "p3strzela") then poj = nil end
			if w.odp <= 0 and not poj and d > 2.2 and d < 9.5 and widzi(w, dx, dy, d) then poj = w w.hpP = w.hp nowyStan(w, "p3mierzy") G.dzwiek("g_grzechot", .8, .8) return end
			if d > 7 then w.stan = "idzie" gonKota(w, dx, dy, 3.8, dt) elseif d < 4 then w.stan = "idzie" idz(w, -dx, -dy, 3, dt) else w.stan = "stoi" end
		end
	end
	-- struś: grzebie nogą i rusza po prostej, a za nim zostaje ściana gryzącego kurzu
	function RU.p3str(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p3rwie" then
			if w.t < .24 then obrot(w, G.cel(w, dx, dy), 800 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 21, .95, .46, 0, w) end
			if g:NextNumber() < dt * 24 then G.kostka(w.x, w.y, .1, PYL[g:NextInteger(1, 3)], 4) end
			if w.t > .7 then w.bum = nil nowyStan(w, "p3pedzi") w.sx, w.sy = G.kier(w.rot) w.traf, w.kur = false, 0 G.dzwiek("g_ptero", .9, 1) G.dzwiek("zryw", .8, 1.5) end
		elseif w.stan == "p3pedzi" then
			local a, b = jedz(w, 27, dt)
			traf(w, d, w.sx, w.sy, 1.35, 13, 17, 9)
			w.kur -= 27 * dt
			if w.kur <= 0 then
				w.kur = 1.7 Be.kaluza(w.x, w.y, 1.25, 2.5, { dmg = sila(w, 5, 7), kolor = cP })
				table.insert(poc, { typ = "p3kurz", x = w.x, y = w.y, z = 0, t = 0, dl = 2.5 + los(0, .3), stoi = true, kto = w, fr = FRP.p3kurz })
			end
			if a or b or w.t > .74 then if a or b then G.dzwiek("uderzenie", .7, 1.3) sypnij(w.x, w.y, .8, 8, PYL, 6) end nowyStan(w, "p3dyszy") end
		elseif w.stan == "p3dyszy" then if w.t > 1 then nowyStan(w, "stoi") w.odp = los(.9, 1.7) end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or los(.1, .8)) - dt)
			if w.odp <= 0 and d < 15 and widzi(w, dx, dy, d) then nowyStan(w, "p3rwie") return end
			w.str = w.str or (g:NextInteger(0, 1) * 2 - 1)
			local x, y, r = dx / max(d, .1), dy / max(d, .1), math.clamp((d - 7) * .6, -1, 1)
			local px, py = w.x, w.y
			w.stan = "idzie" idz(w, x * r - y * w.str, y * r + x * w.str, 6.4, dt) w.rot = G.kat(x * r - y * w.str, y * r + x * w.str)
			if abs(w.x - px) + abs(w.y - py) < 1.8 * dt then w.str = -w.str end
		end
	end
	-- gekon: wspina się na najbliższą ścianę i stamtąd strzela językiem; złapanego przyciąga i gryzie
	local function sciana(w) return G.wysokie(w.x - 1.25, w.y) or G.wysokie(w.x, w.y + 1.25) end
	function RU.p3gek(w, dt, dx, dy, d, gon)
		w.t += dt
		-- mieszka na skale: szuka najbliższej ściany, od której widać go z przodu
		if not w.szuk then
			w.szuk = true
			for i = 0, 13 do
				local x, y = w.x - i * .5, w.y + i * .5
				if not G.wysokie(x, w.y) and G.wysokie(x - 1.25, w.y) then w.x, w.dx = x, x break elseif not G.wysokie(w.x, y) and G.wysokie(w.x, y + 1.25) then w.y, w.dy = y, y break end
			end
		end
		if w.stan == "p3jezyk" or w.stan == "p3jezykS" then
			if w.t < .24 then obrot(w, G.cel(w, dx, dy), 700 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 9.4, .7, .34, 0, w, nil, { kolor = cJ }) end
			if w.t > .6 and not w.str_ then
				w.str_ = true G.dzwiek("g_slina", .9, 1) local x, y = G.kier(w.rot) local u, v = dx * x + dy * y, dx * y - dy * x
				if u > 0 and u < 9.8 and abs(v) < 1.05 and kot.anim ~= "zryw" and kot.niet <= 0 and kot.hp > 0 and widzi(w, dx, dy, d) then
					w.bum, w.str_ = nil, nil nowyStan(w, "p3ciagnie") w.cg = max(.12, (d - 1.9) / 21) Be.ciag(w.x, w.y, d + 1.4, 30, w.cg, w) G.boli(sila(w, 7, 10), 0, 0, 0, w) return
				end
			end
			if w.t > .86 then w.bum, w.str_ = nil, nil nowyStan(w, "p3dlawi") end
		elseif w.stan == "p3ciagnie" then
			obrot(w, G.cel(w, dx, dy), 900 * dt)
			if w.t > (w.cg or .36) + .04 then nowyStan(w, "p3chrup") local x, y = G.kier(w.rot) Be.strefa(w.x + x * 1.2, w.y + y * 1.2, 1.9, .45, sila(w, 17, 22), w, function(X, Y) sypnij(X, Y, 1, 6, ZIEM, 5) G.dzwiek("uderzenie", .7, 1.1) end) end
		elseif w.stan == "p3chrup" then if w.t > .85 then nowyStan(w, "stoi") w.odp = los(1.1, 1.9) end
		elseif w.stan == "p3dlawi" then if w.t > 1.4 then nowyStan(w, "stoi") w.odp = los(.9, 1.6) end
		else
			local s = sciana(w)
			if not gon then if s and (w.x - w.dx) ^ 2 + (w.y - w.dy) ^ 2 < 2 then w.stan = "p3wspina" return end return true end
			w.odp = max(0, (w.odp or los(.2, .9)) - dt)
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d < 9 and w.odp <= 0 and d > 1.4 and widzi(w, dx, dy, d) then nowyStan(w, s and "p3jezykS" or "p3jezyk") return end
			if s and d < 10 and d > 2.6 then w.stan = "p3wspina" w.kx, w.ky = 0, 0 return end
			if d > 6 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt)
			else
				-- szuka skały za plecami, żeby się na nią wdrapać
				w.stan = "idzie" local x, y = -dx - 2.6, -dy + 2.6 idz(w, x, y, 4.4, dt) w.rot = G.kat(x, y)
				if d < 2 then w.stan = "stoi" end
			end
		end
	end
	-- koza: trzy skoki z półki na półkę dookoła kotka, każde lądowanie strąca kamienie; trzeci skok celuje w kotka i kończy się beczeniem
	function RU.p3koz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p3sklad" then
			if not w.cx then
				w.nr = (w.nr or 0) + 1 local X, Y
				if w.nr < 3 then local a = math.atan2(w.y - kot.y, w.x - kot.x) + (w.str or 1) * 1.7 X, Y = kot.x + cos(a) * 4.8, kot.y + sin(a) * 4.8 else X, Y = kot.x + G.zx(w, .75), kot.y + G.zy(w, .75) end
				w.cx, w.cy = G.wolne(X, Y) w.x0, w.y0 = w.x, w.y
				if w.nr == 3 then Be.strefa(w.cx, w.cy, 2.2, .86, sila(w, 24, 30), w, function(x, y) sypnij(x, y, 1.6, 14, ZIEM, 7) G.dzwiek("wielkie", .8, 1.2) G.wstrzas(4) end) end
			end
			obrot(w, G.kat(w.cx - w.x, w.cy - w.y), 900 * dt)
			if w.t > (w.nr == 1 and .42 or .24) then nowyStan(w, "p3skacze") G.dzwiek("zryw", .6, 1.1) end
		elseif w.stan == "p3skacze" then
			local e = min(1, w.t / .5)
			w.x, w.y, w.z = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e, sin(e * pi) * 3.2
			if e >= 1 then
				w.z, w.cx = 0, nil G.dzwiek("wbita", .8, 1.1) sypnij(w.x, w.y, 1, 6, ZIEM, 5) nowyStan(w, w.nr >= 3 and "p3beczy" or "p3tupie")
				if w.nr < 3 then
					-- kamienie lecą z góry tam, gdzie kotek właśnie biegnie
					for i = 0, 1 do local a = los(0, 2 * pi) local X, Y = G.wolne(kot.x + G.zx(w, .7) + cos(a) * i * 2.4, kot.y + G.zy(w, .7) + sin(a) * i * 2.4)
						table.insert(poc, { typ = "p3glazik", x = X, y = Y, z = 13, X0 = X, Y0 = Y, X = X, Y = Y, spad = 13, t = -i * .12, dl = .78, dmg = 0, kto = w }) Be.strefa(X, Y, 1.45, .78 + i * .12, sila(w, 13, 17), w, function(x, y) sypnij(x, y, 1, 8, ZIEM, 6) G.dzwiek("rozpad", .6, 1.1) end) end
				end
			end
		elseif w.stan == "p3tupie" then if w.t > .26 then nowyStan(w, "p3sklad") end
		elseif w.stan == "p3beczy" then if w.t > 1.6 then w.nr = 0 nowyStan(w, "stoi") w.odp = los(1.1, 1.9) end
		else
			w.z = 0
			if not gon then return true end
			w.odp = max(0, (w.odp or los(.3, 1)) - dt)
			obrot(w, G.cel(w, dx, dy), 320 * dt)
			if d < 9.5 and w.odp <= 0 then w.nr, w.cx, w.str = 0, nil, g:NextInteger(0, 1) * 2 - 1 nowyStan(w, "p3sklad") return end
			if d > 4.5 then w.stan = "idzie" gonKota(w, dx, dy, 4.8, dt) else w.stan = "stoi" end
		end
	end
	-- mały kaktusik: przysiada i wskakuje na kotka
	function RU.p3mal(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p3hopp" then obrot(w, G.cel(w, dx, dy), 400 * dt) if w.t > .34 then nowyStan(w, "p3hop") w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("pyk", .5, 1.6) end
		elseif w.stan == "p3hop" then
			local e = w.t / .38 w.z = max(0, sin(min(1, e) * pi)) * 1.1 G.rusz(w, w.sx * 11 * dt, w.sy * 11 * dt) traf(w, d, w.sx, w.sy, 1.15, 8, 11, 5)
			if e >= 1 then w.z = 0 nowyStan(w, "stoi") w.odp = los(.6, 1.3) end
		else
			w.z = 0
			if not gon then return true end
			w.odp = max(0, (w.odp or los(0, .6)) - dt) obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d < 3.8 and w.odp <= 0 then nowyStan(w, "p3hopp") return end
			if d > 1.6 then w.stan = "idzie" gonKota(w, dx, dy, 5.4, dt) else w.stan = "stoi" end
		end
	end
	RU.p3tnt = N.gniazdo
	return RU
end
-- rozbite gniazdo jeszcze syczy: po chwili wybucha cała skrzynia
function L.zginal(w)
	B.zginal(w)
	if w.typ == "p3tnt" and not (G_.gosc and G_.gosc()) then
		local x, y = w.x, w.y G_.dzwiek("g_syk", 1, 1.2)
		for i = 0, 2 do table.insert(NN.poc, { typ = "p3dynL", x = x + cos(i * 2.1) * .9, y = y + sin(i * 2.1) * .9, z = 0, t = i * .05, dl = 1.35, stoi = true, fr = FRP.p3dynL }) end
		Be_.strefa(x, y, 3.8, 1.35, NN.sila(ZIEMIA, 20, 26), nil, function(X, Y) L.wybuch(X, Y, 3.8, true) G_.wstrzas(8) end)
	end
end

-- ---------- obrazki: stan potwora na pozę i klatkę ----------
local function kl(w, czas) return w.stan == "idzie" and "idzie" or "stoi", w.stan == "idzie" and floor(w.faza * .55) % 8 or floor(czas * 4) % 4 end
local KL = {
	p3pan = { "pancernik", function(w, c) local s, t = w.stan, w.t if s == "p3zwija" then return "zwija", min(1, floor(t / .3)) elseif s == "p3toczy" then return "kula", floor(t * 24) % 8 elseif s == "p3kreci" then return "kreci", floor(c * 6) % 2 end return kl(w, c) end },
	p3sur = { "surykatka", function(w, c) local s, t = w.stan, w.t if s == "p3rzuca" then return "rzuca", t < .22 and 0 or t < .4 and 1 or t < .55 and 2 or 3 elseif s == "p3zatyka" then return "zatyka", floor(c * 9) % 2 end return kl(w, c) end },
	p3kak = { "kaktus", function(w, c) local s, t = w.stan, w.t if s == "p3mierzy" then return "mierzy", floor(c * 6) % 4 elseif s == "p3strzela" then return t < .36 and "mierzy" or "strzal", t < .36 and 0 or t < .43 and 0 or 1 elseif s == "p3chlodzi" then return "chlodzi", floor(c * 5) % 2 elseif s == "p3gapi" then return "gapi", floor(c * 6) % 2 end local an, f = kl(w, c) return an, f % 4 end },
	p3str = { "strus", function(w, c) local s = w.stan if s == "p3rwie" then return "rwie", floor(c * 13) % 2 elseif s == "p3pedzi" then return "pedzi", floor(c * 26) % 4 elseif s == "p3dyszy" then return "dyszy", floor(c * 6) % 2 end return kl(w, c) end },
	p3gek = { "gekon", function(w, c) local s, t = w.stan, w.t if s == "p3wspina" then return "sciana", floor(c * 4) % 4 elseif s == "p3jezykS" then return "scjezyk", t > .6 and 1 or 0 elseif s == "p3jezyk" or s == "p3ciagnie" then return "jezyk", (t > .6 or s == "p3ciagnie") and 1 or 0 elseif s == "p3chrup" then return "jezyk", floor(t * 9) % 2 elseif s == "p3dlawi" then return "dlawi", floor(c * 8) % 2 end local an, f = kl(w, c) return an, f % 4 end },
	p3koz = { "koza", function(w, c) local s = w.stan if s == "p3sklad" then return "sklad", 0 elseif s == "p3skacze" then return "skok", 0 elseif s == "p3tupie" then return "tupie", floor(c * 10) % 2 elseif s == "p3beczy" then return "beczy", floor(c * 7) % 2 end return kl(w, c) end },
	p3mal = { "kaktusik", function(w, c) if w.stan == "p3hop" then return "skok", 0 elseif w.stan == "p3hopp" then return "idzie", 3 end local an, f = kl(w, c) return an, f % 4 end },
}
local PELNE = { idzie = true, stoi = true, mierzy = true, strzal = true } -- te pozy mają wszystkie szesnaście obrotów, reszta osiem
function L.rysuj(w, duszek, czas, r)
	local ty = w.typ
	local q = KL[ty]
	if q then
		local an, f = q[2](w, czas)
		if an == "sciana" or an == "scjezyk" then r = G_ and G_.wysokie(w.x - 1.25, w.y) and 12 or 8 -- przyklejony do skały: brzuchem do niej
		elseif not PELNE[an] then r = floor(r / 2 + .5) % 8 * 2 end
		return duszek(`{ty}{an}{r}/{f}`, M[q[1]], r * 22.5, an, f)
	end
	if ty == "p3tnt" then local f, z = (w.drzy or 0) > 0 and floor(czas * 16) % 4 or floor(czas * 3) % 4, w.hp < w.mhp * .5 and 2 or 1 return duszek(`p3tnt{f}{z}`, M.gniazdo, f, z) end
	return B.rysuj(w, duszek, czas, r)
end
-- co policzyć zawczasu po wejściu do krainy: to, co widać najczęściej
function L.zadania(l, duszek)
	for ty, q in KL do for r = 0, 15 do
		for an, n in ty == "p3kak" and { idzie = 4, stoi = 4, mierzy = 4 } or (ty == "p3gek" or ty == "p3mal") and { idzie = 4 } or { idzie = 8 } do
			for f = 0, n - 1 do table.insert(l, function() duszek(`{ty}{an}{r}/{f}`, M[q[1]], r * 22.5, an, f) end) end
		end
	end end
	for r = 0, 14, 2 do
		for f = 0, 7 do table.insert(l, function() duszek(`p3pankula{r}/{f}`, M.pancernik, r * 22.5, "kula", f) end) end
		for f = 0, 3 do table.insert(l, function() duszek(`p3strpedzi{r}/{f}`, M.strus, r * 22.5, "pedzi", f) end) end
	end
	for f = 0, 3 do table.insert(l, function() duszek(`p3tnt{f}1`, M.gniazdo, f, 1) end) end
	B.zadania(l, duszek)
end

-- ---------- przeszkody ----------
-- te same tory są namalowane na planszy (mapa_pus3.py: TORY): głaz albo wagonik rusza z miejsca x, y i po dl klockach spada w przepaść
local TORY = {
	{ x = -70, y = 14, sx = 1, sy = 0, rot = 90, dl = 38, v = 13, ok = 8.4, od = 0, ro = 1.75 },
	{ x = -26, y = -22, sx = 0, sy = 1, rot = 180, dl = 34, v = 13, ok = 9.2, od = 3.1, ro = 1.75 },
	{ x = 62, y = 2, sx = -1, sy = 0, rot = 270, dl = 30, v = 14.5, ok = 7.6, od = 5.2, ro = 1.55, woz = true },
}
-- mosty: skrzynka x0..x1, y0..y1 i kierunek, wzdłuż którego wieje
local MOSTY = { { -32, -20, 24, 32, 1, 0, 0 }, { -12, -4, 12, 24, 0, 1, 2.2 }, { 20, 32, -12, -4, 1, 0, 4.4 } }
L.TORY, L.MOSTY = TORY, MOSTY
local DRZY, SPADA = 1.5, .8 -- ile głaz drży, zanim ruszy, i ile spada w przepaść
local WI, WOST, WDL = 6.8, 1.1, 1.8 -- wiatr na moście: co ile sekund, ile zapowiedzi, ile wieje
local zeg = 0
-- gdzie jest głaz: faza, x, y, z, przebyta droga
local function gdzieT(q)
	local t = (zeg + q.od) % q.ok
	if t < DRZY then return "drzy", q.x, q.y, 0, 0, t end
	local u = (t - DRZY) * q.v
	if u < q.dl then return "toczy", q.x + q.sx * u, q.y + q.sy * u, 0, u, t end
	local s = (t - DRZY) - q.dl / q.v
	if s < SPADA then return "spada", q.x + q.sx * (q.dl + s * 7), q.y + q.sy * (q.dl + s * 7), -s * s * 22, u, s end
	local e = q.ok - t if e < .9 then return "nowy", q.x, q.y, e * e * 16, 0, e end
	return "nic", q.x, q.y, 0, 0, t
end
L.gdzieT = gdzieT
-- podmuch: siła od 0 do 1 i kierunek; w = zapowiedź
local function podmuch(q) local t = (zeg + q[7]) % WI local n = floor((zeg + q[7]) / WI) % 2 * 2 - 1 if t < WOST then return 0, n, t / WOST elseif t < WOST + WDL then return min(1, (t - WOST) * 5), n, 1 end return 0, n, 0 end
local czasGr, GROM = 2, {} -- pioruny bijące w głąb kanionu, daleko od kotka: sama ozdoba
local PRZEP = {} -- kratki przepaści
for i, w in ipairs(L.UKLAD) do local j = i - 1 for k = 1, #w do if w:sub(k, k) == "~" then table.insert(PRZEP, { x = (k - 1) * 4 - 78, y = 62 - j * 4 }) end end end
-- czy kaktus celuje w tego kotka (przy dwóch graczach tylko w jednego z nich)
local function wCelu(w, ja) local x, y = ja.x - w.x, ja.y - w.y return x * x + y * y < 230 and abs((G_.kat(x, y) - w.rot + 180) % 360 - 180) < 14 end
-- głazy, mosty i burza należą do stałej planszy; poziomy 1 i 2 wołają te same funkcje dla samych potworów
local NIC = {}
local function tu() return require(script.Parent.Obraz).gdzie == "pus3" end
function L.krok(dt)
	if not G_ then return end
	local st = tu()
	-- wspólny zegar serwera, żeby u wszystkich graczy głazy toczyły się tak samo
	local t = workspace.GetServerTimeNow and workspace:GetServerTimeNow() zeg = type(t) == "number" and t % 100000 or zeg + dt
	B.krok(dt)
	local G, ja = G_, G_.kot or kot_
	local gosc = G.gosc and G.gosc()
	for _, p in NN.poc do local f = FRP[p.typ] if f and p.fr ~= f then p.fr = f end end
	-- odkopywanie dynamitu
	for i = #DYN, 1, -1 do
		local q = DYN[i] q.zegar -= dt
		if q.zegar <= 0 then table.remove(DYN, i)
		else local x, y = q.x - ja.x, q.y - ja.y local d = max(.1, sqrt(x * x + y * y)) if d < 1.9 and ja.hp > 0 and (ja.anim == "zryw" or ja.anim == "tnie" and ja.traf) then table.remove(DYN, i) if ja.anim == "tnie" or d < .5 then x, y = G.kier(ja.rot) d = 1 end L.kopnij(q, x / d, y / d) end end
	end
	-- w celowniku kaktusa kotek stoi jak wryty; przewrót działa
	if ja.hp > 0 and ja.anim ~= "zryw" then for _, w in G.wrogowie do if w.stan == "p3mierzy" and w.hp > 0 or w.stan == "p3strzela" and w.t < .36 then if wCelu(w, ja) then ja.vx, ja.vy = 0, 0 break end end end end
	-- głazy i wagonik
	for _, q in st and TORY or NIC do
		local f, x, y, z, u, t = gdzieT(q)
		local dx, dy = ja.x - x, ja.y - y
		local bl = dx * dx + dy * dy < 1100
		if f ~= q.f then
			q.f = f q.traf = nil
			if bl then
				if f == "drzy" then G.dzwiek("g_kamien", .8, .8) elseif f == "toczy" then G.dzwiek(q.woz and "g_p3wagon" or "g_turla", 1, .8) G.wstrzas(2) elseif f == "spada" then G.dzwiek("zryw", .7, .5) elseif f == "drzy" then NN.sypnij(x, y, 1.6, 10, ZIEM, 5) end
			end
			if f == "drzy" and bl then G.dzwiek("wbita", .8, .6) NN.sypnij(x, y, 1.8, 12, ZIEM, 6) end
			if f == "nic" and bl then G.dzwiek("wielkie", .35, .8) end
		end
		if f == "toczy" then
			if bl and g:NextNumber() < dt * 40 then G.kostka(x - q.sx * 1.4 + g:NextNumber(-1, 1), y - q.sy * 1.4 + g:NextNumber(-1, 1), .1, q.woz and ISK[g:NextInteger(1, 3)] or PYL[g:NextInteger(1, 3)], 4) end
			if not q.traf and dx * dx + dy * dy < (q.ro + .35) ^ 2 and ja.hp > 0 and ja.anim ~= "zryw" and ja.niet <= 0 and not ja.scena then
				q.traf = true local b = dx * -q.sy + dy * q.sx local s = b < 0 and -1 or 1
				G.boli(NN.sila(ZIEMIA, 26, 32), -q.sy * s * .8 + q.sx * .5, q.sx * s * .8 + q.sy * .5, 13, nil)
			end
			if not gosc then for _, w in G.wrogowie do if w.hp > 0 and not w.pod and (w.z or 0) < 1 and not w.bt.boss and not w.bt.stoi and w.mia ~= floor((zeg + q.od) / q.ok) and (w.x - x) ^ 2 + (w.y - y) ^ 2 < (q.ro + w.r) ^ 2 then w.mia = floor((zeg + q.od) / q.ok) L.ran(w, .75) local b = (w.x - x) * -q.sy + (w.y - y) * q.sx local s = b < 0 and -1 or 1 w.kx, w.ky = (w.kx or 0) - q.sy * s * 9, (w.ky or 0) + q.sx * s * 9 G.dzwiek("uderzenie", 1, .8) end end end
		elseif f == "drzy" and ja.hp > 0 and dx * dx + dy * dy < (q.ro + .4) ^ 2 and not ja.scena then
			local d = max(.1, sqrt(dx * dx + dy * dy)) G.rusz(ja, dx / d * (q.ro + .4 - d), dy / d * (q.ro + .4 - d)) -- stojący głaz jest twardy
		end
	end
	-- wiatr na mostach
	for _, q in st and MOSTY or NIC do if ja.x > q[1] - 1 and ja.x < q[2] + 1 and ja.y > q[3] - 1 and ja.y < q[4] + 1 and ja.hp > 0 and not ja.scena then
		local s, n, zap = podmuch(q)
		if zap > 0 and not q.gra then q.gra = true G.dzwiek("g_wiatr", .9, 1.1) elseif zap <= 0 then q.gra = nil end
		if s > 0 and ja.anim ~= "zryw" then G.rusz(ja, q[5] * n * s * 6.4 * dt, q[6] * n * s * 6.4 * dt) end
	end end
	-- burza w oddali
	czasGr -= dt
	if st and czasGr <= 0 then
		czasGr = g:NextNumber(2.6, 6)
		for _ = 1, 12 do local q = PRZEP[g:NextInteger(1, #PRZEP)] local d = (q.x - ja.x) ^ 2 + (q.y - ja.y) ^ 2 if d > 60 and d < 620 then table.insert(GROM, { x = q.x + g:NextNumber(-1.5, 1.5), y = q.y + g:NextNumber(-1.5, 1.5), t = 0 }) G.dzwiek("grom", .22, g:NextNumber(.6, .85)) break end end
	end
	for i = #GROM, 1, -1 do GROM[i].t += dt if GROM[i].t > .42 then table.remove(GROM, i) end end
end
local cCZ, cTOR, cZL, cPAP, cINK = kol(PAL.czer), kol(PAL.czerj), kol(PAL.zloto), kol(PAL.papier), kol(PAL.tusz)
function L.podloga(ekran, O)
	if not G_ then return end
	local ja = G_.kot or kot_
	for _, q in tu() and TORY or NIC do
		local f, x, y, z, u, t = gdzieT(q)
		if (f == "drzy" and t > .15 or f == "toczy") and (abs(ja.x - q.x - q.sx * q.dl / 2) < q.dl / 2 * abs(q.sx) + 24 and abs(ja.y - q.y - q.sy * q.dl / 2) < q.dl / 2 * abs(q.sy) + 18) then
			local X, Y = ekran(x, y) O.tor(X, Y, q.rot, 0, q.dl - u, q.ro, f == "toczy" and 1 or min(.98, t / DRZY), cCZ)
		elseif f == "nowy" then local X, Y = ekran(x, y) O.krag(X, Y, 1.7 * (1 - t * .7), 1, cINK) end
	end
	for _, w in G_.wrogowie do if w.typ == "p3kak" and w.hp > 0 then
		local st, dx, dy = w.stan, ja.x - w.x, ja.y - w.y
		if (st == "p3mierzy" or st == "p3strzela") and dx * dx + dy * dy < 260 then
			-- przerywana linia pojedynku i słowa kaktusa
			local X, Y = ekran(w.x, w.y)
			if st == "p3mierzy" or w.t < .36 then for i = 0, 7 do local a = (i + (G_.czas() * 2) % 1) / 8 if a > .12 and a < .9 then local U, V = ekran(w.x + dx * a, w.y + dy * a) O.krag(U, V, .22, 1, st == "p3mierzy" and cZL or cCZ) end end end
			local T, zm = pojedynek(w)
			local s = st == "p3strzela" and "DRAW!" or w.t < T * .36 and "READY..." or w.t < T * .68 and "STEADY..." or zm or "..."
			local U, V = ekran(ja.x, ja.y) local gora = abs(U - X) < 150 and V < Y + 20 and min(Y - 104, V - 128) or Y - 104 -- kotek stoi za kaktusem: napis nad celownikiem
			if st == "p3mierzy" or w.t < .7 then O.napisSr(s, X - O.cx, gora - O.cy, st == "p3strzela" and cCZ or s == zm and cZL or cPAP, st == "p3strzela" and 5 or 3) end
		elseif st == "p3gapi" and w.t < 1.2 then local X, Y = ekran(w.x, w.y) O.napisSr("TOO SLOW!", X - O.cx, Y - O.cy - 96 - w.t * 12, cZL, 3) end
	end end
	B.podloga(ekran, O)
end
function L.duszki(dodaj, duszek, czas)
	if not G_ then return end
	local ja = G_.kot or kot_
	for i, q in tu() and TORY or NIC do
		local f, x, y, z, u, t = gdzieT(q)
		if f ~= "nic" and (x - ja.x) ^ 2 + (y - ja.y) ^ 2 < 1200 then
			local k = q.woz and (f == "toczy" and floor(czas * 16) % 4 or 0) or f == "toczy" and floor(u * .75) % 8 or f == "spada" and floor(czas * 14) % 8 or 0
			local d = f == "drzy" and sin(czas * 50) * .07 * t or 0
			local r = q.rot dodaj(q.woz and duszek("p3wagon" .. k, M.wagonik, k, r) or duszek(`p3glaz{r}/{k}`, M.glaz, k, r), { x = x + d, y = y + d }, z)
		end
	end
	for _, q in GROM do local f = q.t < .1 and 0 or q.t < .18 and 1 or q.t < .28 and 2 or 3 dodaj(duszek("bep3piorun" .. f, W3.piorun, f), q, -1) end
	-- wiatr na mostach: smugi i gnane krzaki
	for i, q in tu() and MOSTY or NIC do
		local s, n, zap = podmuch(q)
		local X, Y = (q[1] + q[2]) / 2, (q[3] + q[4]) / 2
		if zap > 0 and (X - ja.x) ^ 2 + (Y - ja.y) ^ 2 < 900 then
			for j = 1, s > 0 and 12 or 5 do
				local e = (czas * (s > 0 and 2 or .9) * (1 + j % 3 * .2) + j * .377) % 1 local b = (j * 7.31 % 1 - .5) * 8 local v = (e - .5) * 18 * n
				local f = j % 3 dodaj(duszek("p3wi" .. (q[5] == 0 and "p" or "") .. f, M.wiatr, f, q[5] == 0 and 90 or 0), { x = X + q[5] * v + q[6] * b, y = Y + q[6] * v + q[5] * b }, .5 + j % 4 * .7)
			end
			if s > 0 then local e = ((zeg + q[7]) % WI - WOST) / WDL local v = (e - .5) * 20 * n local f = floor(czas * 16) % 8 dodaj(duszek("p3bieg" .. f, M.biegacz, f), { x = X + q[5] * v + q[6] * 1.6, y = Y + q[6] * v + q[5] * 1.6 }, abs(sin(e * 9)) * 1.2) end
		end
	end
	for _, w in G_.wrogowie do
		if w.hp > 0 and w.typ == "p3gek" and (w.stan == "p3ciagnie" or (w.stan == "p3jezyk" or w.stan == "p3jezykS") and w.t > .54) then
			-- język: rząd kulek z wielkim końcem
			local x, y = G_.kier(w.rot) local t = w.t local D
			if w.stan == "p3ciagnie" then D = min(10, sqrt((ja.x - w.x) ^ 2 + (ja.y - w.y) ^ 2)) else t -= .54 D = t < .1 and t * 94 or max(1, 9.4 - (t - .1) * 38) end
			for a = 1, D - .3, .32 do dodaj(duszek("p3jez0", M.jezyk, 0), { x = w.x + x * a, y = w.y + y * a }, .75) end dodaj(duszek("p3jez1", M.jezyk, 1), { x = w.x + x * D, y = w.y + y * D }, .7)
		elseif w.hp > 0 and w.typ == "p3kak" and (w.stan == "p3mierzy" or w.stan == "p3strzela" and w.t < .4) and wCelu(w, ja) then
			local T = pojedynek(w) local f = w.stan == "p3strzela" and 3 or min(2, floor(w.t / T * 3)) dodaj(duszek("p3cel" .. f, M.cel, f), { x = ja.x + .02, y = ja.y - .02 }, 3.4)
		end
	end
	B.duszki(dodaj, duszek, czas, M)
	-- od czasu do czasu samotny krzak przetacza się obok kotka
	local n = floor(czas / 16) local e = czas / 7 % (16 / 7) if e < 1 then local X, Y = ja.x + (e - .5) * 50, ja.y + (n % 2 == 0 and 1 or -1) * (6 + n * 37 % 4) if not G_.wysokie(X, Y) then local a, b = G_.wolne(X, Y) if abs(a - X) + abs(b - Y) < .3 then local f = floor(czas * 11) % 8 dodaj(duszek("p3bieg" .. f, M.biegacz, f), { x = X, y = Y }, abs(sin(czas * 4)) * .9) end end end
end
function L.czysc() table.clear(DYN) table.clear(GROM) poj = nil B.czysc() end

-- ---------- rzeczy krainy ----------
for _, k in { "RUP", "RUPKOL", "rupiec", "krata", "murek", "skrzynia", "strongbox", "oltarz", "powrot", "SCHOWKI", "dziura", "wyjscie", "ZNAJ" } do L[k] = M[k] end

-- ---------- kot z zadaniem: szeryf bez konia ----------
L.MOWA = {
	kot = "p3szeryf", n = "SHERIFF MITTENS",
	nowe = "Someone stole my horse!\nBUTTERCUP. Fast as wind.\nAlso, she is a stick.", ma = "Look by the broken wagon,\neast, past the mine.\nBring sugar. Just in case.", gotowe = "BUTTERCUP! Did they\nmake you gallop?\nPsst: poke the odd wall\nsouth of the duel square.", koniec = "We ride at dawn.\nI do the running,\nshe does the looks.",
	ile = function() return require(script.Parent.Kampania).st.p3kon and 1 or 0 end, trzeba = 1, zl = 5000, exp = 3700,
	rzecz = { k = "p3kon", tab = "BUTTERCUP", n = "BUTTERCUP FOUND", m = M.buttercup }, nag = "zbrojaz", jak = 4,
}
L.KOT = { "p3szeryf", function(fut)
	return { fut = fut("bury"), stroj = { t = PAL.p3skalac, n = PAL.niebc, b = PAL.p3drewc, szal = PAL.czer },
		-- kamizelka, złota gwiazda i pas z wielką klamrą
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 2.7, -3.3, 1.4, 2.6, .6, 6.4, PAL.p3drew) end b:m(0, -3.2, .2, 8.4, .7, 1.5, PAL.p3drewc) b:m(0, -3.7, 0, 2.6, .5, 1.9, PAL.zloto) b:m(2.6, -3.8, 4.4, 2.6, .5, 1, PAL.zloto) b:m(2.6, -3.8, 3.6, 1, .5, 2.6, PAL.zloto) b:m(2.6, -4, 4.4, .9, .4, .9, PAL.blyskj) end,
		-- wielki kapelusz z zagiętym rondem
		glowa = function(h) h:m(0, 0, 9.4, 20, 11, 1.1, PAL.p3drew) h:m(0, 0, 9.4, 13, 16, 1.1, PAL.p3drew) for q = -1, 1, 2 do h:m(q * 9.8, 0, 10, 1.4, 10, 2.2, PAL.p3drew) end h:m(0, .3, 10.5, 11, 9.4, 1.8, PAL.czer) h:m(0, .3, 12.3, 10.4, 9, 3.6, PAL.p3drew) for q = -1, 1, 2 do h:m(q * 2.8, .3, 15.9, 4.4, 8, 1.3, PAL.p3drew) end h:m(0, -4.7, 10.6, 2.2, .7, 2, PAL.zloto) end }
end }

-- ---------- losowe mapy poziomów 1 i 2 (opis pól: Skladak.luau; rzeczy rysuje atlas w narzedzia/las/mapa_pus3.py) ----------
L.LOSUJ = { gr = { r = 4, p = 3, b = 4, o = 3, s = 3, e = 3, f = 3, g = 2 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 0 }
-- warstwy skały wychodzą na wierzch pasami
local function pasy(x, y) return sin((x * .82 - y * .57) * .23 + 1.3 * sin((x * .57 + y * .82) * .1)) end
L.pasy = pasy
L.KRAJ = {
	rozstaw = 3.6, prog = 3.3,
	zie = function(x, y, q)
		if q.sz < 1.6 and not q.r and not (q.rd and q.rd < 11) then return q.k == 1 and "p3sc" or "p3scc", 1 end
		if q.rd and q.rd < 11 then return q.rd > 10 and "p3skala" or q.rd > 9.2 and "p3krem" or q.rd < 2.4 and "p3skalaj" or q.k == 1 and "p3sc" or "p3scc", 1 end
		local f = pasy(x, y)
		return f > .93 and "p3skalaj" or f > .8 and "p3piasj" or f > .1 and (q.k == 1 and "p3pias" or "p3piasc") or f > .02 and "p3piasj" or f > -.8 and "p3pias" or "p3piasc", 0
	end,
	spod = function(x, y) return pasy(x, y) > .2 and "p3skala" or "p3skalaj" end,
	woda = { "p3dol", "p3dol", "p3dol", "p3mgla" }, brzeg = { "kamyki", .6 },
	sciany = { { "glaz", 14, 6 }, { "kaktus", 12, 7 }, { "grzybek", 8, 12 }, { "opuncja", 10, 8 }, { "skala", 8, 11 }, { "totem", 4, 18 } },
	luz = { { "kamyki", 120, 1.4 }, { "kepka", 120, 1.4 }, { "krzaczek", 34, 3 }, { "kosci", 20, 4 }, { "biegacz", 12, 6 }, { "czaszka", 8, 9 } },
	jezioro = {},
	arena = { mur = { { "glaz", 5 } } },
	duza = { mur = { { "totem", 3 }, { "ognisko", 1 } }, luz = { { "kosci", 5 } } },
	tematy = {
		{ mur = { { "namiot", 2 }, { "ognisko", 1 }, { "beczka", 2 } }, luz = { { "krzaczek", 4 } } }, -- obóz
		{ mur = { { "kaktus", 5 }, { "opuncja", 4 } }, luz = { { "czaszka", 2 } } }, -- ogród kaktusów
	},
}
-- teren za ścianami: przepis kanionu (Krance.luau) jest pod stałą planszę; na losowych mapach półki zaczynają się poniżej podłogi, żeby nie zasłaniały skał z brzegu
local Kr = require(script.Parent.Krance)
local stary = Kr.TEREN.pus3.h
Kr.TEREN.pus3.h = function(x, y, d)
	if tu() then return stary(x, y, d) end
	local z = -1.5 - floor(Kr.gl(1, 24, d + (Kr.szum(x / 7, y / 7, 3) - .5) * 8) * 4.99) * 3
	local m = Kr.szum(x / 6 + 40, y / 6, 4) -- samotne stoliwa
	if d > 14 and m > .66 then z = -5 + floor((m - .66) * 20) * 3 end
	return z, z < -11 and 2 or 1
end
L.OTOCZ = require(script.Parent.Pus3o)
L.GLOSY = require(script.Parent.Pus3g)
return L
