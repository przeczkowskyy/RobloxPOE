--!native
--!optimize 2
-- Kraina leśna 5: HEARTWOOD, serce lasu. Tu są liczby, zachowania potworów i strażnika oraz teksty. Wygląd: Las5c.luau, główny boss: Las5b.luau i jego druga postać: Las5d.luau, układ planszy: UkladLas5.luau (robi go narzedzia/las/mapa_las5.py).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = require(script.Parent.Las5c)
local B = require(script.Parent.Las5b)
local L = {}
L.N, L.MO, L.MAPA = "HEARTWOOD", 3.4, "l5ziem"
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local LIS, LISJ, ZLO, KOR, KORJ, KAM, BL = PAL.l5lis, PAL.l5lisj, PAL.l5zlo, PAL.l5kora, PAL.l5koraj, PAL.l5kam, PAL.blyskj
local g = Random.new()

-- ---------- lista (opis pól w Bestie.luau) ----------
L.T = {
	l5duch = { n = "LEAF GHOST", hp = 74, exp = 34, zl = { 9, 15 }, r = .7, wys = 2.2, pas = 3, prog = 7, hoj = 1, od = 22, go = 40, re = .2, glos = { "papier", .6, .7 }, odr = .9, zyw = 10, kol = { LIS, LISJ, ZLO, PAL.papier } },
	l5dzialo = { n = "ACORN CANNON", hp = 150, exp = 52, zl = { 13, 21 }, r = .95, wys = 1.8, pas = 3, prog = 9, hoj = 1, od = 24, go = 40, re = .4, glos = { "drewno", .7, 1.3 }, odr = .5, panc = 15, kol = { KOR, KORJ, PAL.wieko } },
	l5drzewiec = { n = "GRUMPY TIMBER", hp = 390, exp = 84, zl = { 21, 33 }, r = 1.2, wys = 4.4, pas = 5.4, prog = 13, hoj = 2, od = 18, go = 38, re = .5, glos = { "drewno", 1, .5 }, odr = .08, panc = 25, dud = true, kol = { KOR, LIS, ZLO, KORJ } },
	l5posag = { n = "SHY STATUE", hp = 230, exp = 66, zl = { 16, 26 }, r = .95, wys = 2.4, pas = 3.4, prog = 11, hoj = 2, od = 20, go = 42, re = .15, glos = { "rozpad", .5, 1.4 }, odr = .1, panc = 35, zyw = 10, tar = true, kol = { KAM, PAL.skala, PAL.skalaj } },
	l5korzen = { n = "GRABBY ROOT", hp = 135, exp = 50, zl = { 12, 20 }, r = .9, wys = 2.4, pas = 3.4, prog = 8, hoj = 1, od = 20, go = 38, re = .15, glos = { "grzeb", .7, .8 }, odr = 0, kol = { KOR, KORJ, PAL.l5sciol } },
	l5jelen = { n = "MOONLIT STAG", hp = 210, exp = 64, zl = { 15, 25 }, r = 1, wys = 2.8, pas = 4.2, prog = 10, hoj = 2, od = 24, go = 45, re = .3, glos = { "pisk", .7, .5 }, odr = .4, zyw = 20, kol = { PAL.niebj, PAL.oslonaj, PAL.krem } },
	l5totem = { n = "GOSSIP TOTEM", hp = 560, exp = 104, zl = { 29, 45 }, r = 1.3, wys = 3.6, pas = 5.4, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "l5duch", kon = "GOSSIP OVER", kol = { KORJ, PAL.fiolet, ZLO, PAL.krem } },
	l5totemk = { n = "ROYAL TOTEM", hp = 78, exp = 0, zl = { 0, 0 }, r = 1.3, wys = 3.6, pas = 5.4, prog = 99, hoj = 0, od = 60, go = 60, re = 0, odr = 0, dud = true, kol = { PAL.l5kam, PAL.zimnoj, PAL.papier } },
	l5straz = { n = "OLD STONEPAW", hp = 2300, exp = 140, zl = { 90, 130 }, r = 1.9, wys = 4, pas = 6.2, prog = 26, hoj = 6, od = 19, go = 34, re = .1, glos = { "cialo", 1, .4 }, odr = .01, panc = 35, zyw = 20, dud = true, kol = { KAM, PAL.skalaj, LIS, PAL.zloto } },
	l5krol = { n = "KING SCRATCHBARK", hp = 140000, bije = 2.6, exp = 260, zl = { 420, 560 }, r = 2, wys = 5, pas = 11.4, prog = 40, hoj = 6, od = 40, odr = .01, panc = 30, zyw = 25, boss = true, dud = true, druga = "l5krol2", kol = { KOR, KORJ, LIS, ZLO, PAL.karton } },
	l5krol2 = { n = "THE ROYAL CAT TREE", hp = 168000, bije = 2.6, exp = 260, zl = { 420, 560 }, r = 2, wys = 6, pas = 12.8, prog = 40, hoj = 6, od = 40, odr = .01, panc = 30, zyw = 25, boss = true, dud = true, pierw = "l5krol", kol = { PAL.krem, PAL.fiolet, PAL.l5kwiat, PAL.karton, KOR } },
}
L.KTO = {
	r = "l5duch l5duch l5duch", p = "l5dzialo l5duch l5duch", b = "l5drzewiec l5duch", s = "l5posag l5posag", e = "l5jelen l5jelen",
	o = "l5korzen l5korzen l5korzen", g = "l5drzewiec l5dzialo l5jelen", f = "l5posag l5dzialo l5dzialo", N = "l5totem", w = "l5straz",
}
L.BOSS, L.WEJ, L.SCENKI = "l5krol", "a thousand years as your scratching post", B.SCENKI
L.FIN = { baner = "FOREST CLEARED!", pod = "he only wanted a hug", tab = "ROYAL HOLLOW", wej = "a thousand years as your scratching post" }
L.RADA = "Antlers stuck in the ground? Scratch away! In a storm, run to the little bird: it always finds the safe spot."
L.POC = B.POC
L.POC.l5zoladz, L.POC.l5kulaK = M.l5zoladz, M.l5kulaK
L.STANY = { "l5znika", "l5zjawa", "l5pada", "l5lezy", "l5wstaje", "l5chrup", "l5wyrasta", "l5lapie", "l5piesc", "l5chowa", "l5hop", "l5spi", "l5budzi", "l5pacl", "l5pacp", "l5pac", "l5paci", "l5zadek", "l5susl", "l5laser", "l5mruczy", "l5ogon", "l5kula", "l5kopiec" }
for _, s in B.STANY do table.insert(L.STANY, s) end

-- ---------- zachowania ----------
local RU = B.RU
L.RU = RU
function L.start(N)
	B.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, idz, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.idz, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local cKORA, cMROZ = R.u32(R.hx(KORJ)), R.u32(R.hx(PAL.zimno))
	local LISCIE, KAMYKI, KORZ, MGLA = { LIS, LISJ, ZLO, PAL.zloto }, { KAM, PAL.skala, PAL.skalaj }, { KOR, KORJ, PAL.l5sciol }, { PAL.oslonaj, PAL.niebj, PAL.papier }
	local function przed(w, r, bok) local x, y = G.kier(w.rot + (bok or 0)) return w.x + x * r, w.y + y * r end
	local function odpocz(w, a, b) w.bum = nil nowyStan(w, "stoi") w.odp = los(a, b) end
	-- duch z liści: rozsypuje się na wietrze i skleja za plecami kotka; koło na ziemi zdradza, gdzie
	function RU.l5duch(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l5znika" then
			w.pod = w.t > .3 or nil
			if w.t > .95 then
				local x, y = G.kier(kot.rot) local X, Y = G.wolne(kot.x - x * 2.3, kot.y - y * 2.3)
				if (X - kot.x) ^ 2 + (Y - kot.y) ^ 2 < 14 then w.x, w.y = X, Y end
				w.pod = nil w.rot = G.kat(kot.x - w.x, kot.y - w.y) nowyStan(w, "l5zjawa") w.bum = nil sypnij(w.x, w.y, .8, 8, LISCIE, 4) G.dzwiek("papier", .6, 1)
			end
		elseif w.stan == "l5zjawa" then
			if not w.bum then w.bum = true local X, Y = przed(w, 1.3) Be.strefa(X, Y, 1.7, .55, sila(w, 11, 15), w, function(x, y) sypnij(x, y, 1, 6, LISCIE, 5) G.dzwiek("ciecie2", .4, 1.4) end) end
			if w.t > .85 then odpocz(w, 1.6, 2.8) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1.4)) - dt)
			if w.odp <= 0 and d < 13 then if d < 2.4 then nowyStan(w, "l5zjawa") w.bum = nil w.rot = G.kat(dx, dy) else nowyStan(w, "l5znika") G.dzwiek("szur", .4, 1.6) sypnij(w.x, w.y, .7, 7, LISCIE, 4) end return end
			obrot(w, G.kat(dx, dy), 400 * dt) w.stan = "idzie"
			-- czekając na swoją kolej, krąży wokół kotka
			local v = d > 7 and 6.4 or 3.6 local s = w.dx * 7 % 2 < 1 and 1 or -1
			if d > 6 then local q = sin(G.czas() * 2 + w.dy) * .5 gonKota(w, dx - dy * q, dy + dx * q, v, dt) else gonKota(w, -dy * s - dx * .3, dx * s - dy * .3, v, dt) end
		else return true end
	end
	-- pień moździerz: dwa żołędzie łukiem, drugi leci tam, dokąd kotek ucieka; po każdym zostają kolczaste łupiny
	function RU.l5dzialo(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "mierzy" then
			w.ile_ = w.bum and w.ile_ or 0 w.bum = true obrot(w, G.kat(dx, dy), 200 * dt)
			if w.ile_ < 2 and w.t > .55 + w.ile_ * .5 then
				w.ile_ += 1 local X, Y = G.wolne(kot.x + kot.vx * (w.ile_ == 1 and .1 or .7), kot.y + kot.vy * (w.ile_ == 1 and .1 or .7)) local x, y = przed(w, 1.2)
				table.insert(poc, { typ = "l5zoladz", x = x, y = y, z = 4.5, X0 = x, Y0 = y, X = X, Y = Y, t = 0, dl = 1.05 })
				Be.strefa(X, Y, 2, 1.05, sila(w, 15, 19), w, function(u, v) sypnij(u, v, 1.3, 9, { PAL.wieko, PAL.skrzynia, PAL.krem }, 6) G.dzwiek("uderzenie", .5, 1.3) Be.kaluza(u, v, 1.5, 2.6, { dmg = sila(w, 3, 4), kolor = cKORA }) end) G.dzwiek("strzal", .8, .6)
			end
			if w.t > 1.5 then odpocz(w, 1.6, 2.5) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .8)) - dt)
			if d < 5 then w.rot = G.kat(-dx, -dy) w.stan = "idzie" gonKota(w, -dx, -dy, 4.8, dt)
			elseif d > 13 then obrot(w, G.kat(dx, dy), 360 * dt) w.stan = "idzie" gonKota(w, dx, dy, 4.8, dt)
			else obrot(w, G.kat(dx, dy), 360 * dt) if w.stan == "idzie" then w.stan = "stoi" end if w.odp <= 0 then nowyStan(w, "mierzy") w.bum = nil G.dzwiek("drewno", .4, 1.4) end end
		else return true end
	end
	-- drzewiec: z bliska macha konarem, a z dalszej odległości woła TIMBER! i przewraca się jak ścięte drzewo; potem długo wstaje
	function RU.l5drzewiec(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "bije" then
			if not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 62, 4.2, .68, sila(w, 17, 22), w, function() local x, y = przed(w, 2.6) sypnij(x, y, 1.2, 8, KORZ, 5) G.dzwiek("przewrot", .8, .6) G.wstrzas(2) end) end
			if w.t > 1.15 then odpocz(w, .5, .9) end
		elseif w.stan == "celuje" then
			if w.t < .4 then obrot(w, G.kat(dx, dy), 260 * dt) elseif not w.bum then
				w.bum = true local rot = w.rot
				Be.pas(w.x, w.y, rot, 8, 1.6, .85, sila(w, 28, 34), w, function(x, y) local a, b = G.kier(rot) for i = 1, 4 do sypnij(x + a * i * 1.9, y + b * i * 1.9, 1, 7, LISCIE, 7) end G.wstrzas(5) G.dzwiek("wielkie", .8, 1.1) end) G.dzwiek("drewno", 1, .4)
			end
			if w.t > 1.05 then nowyStan(w, "l5pada") end
		elseif w.stan == "l5pada" then if w.t > .22 then nowyStan(w, "l5lezy") end
		elseif w.stan == "l5lezy" then if w.t > 2.3 then nowyStan(w, "l5wstaje") end
		elseif w.stan == "l5wstaje" then if w.t > .5 then odpocz(w, .5, 1) end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt)
			local r = obrot(w, G.kat(dx, dy), 200 * dt)
			if w.odp <= 0 and abs(r) < 30 then if d < 3.4 and (w.nr or 0) % 2 == 0 then w.nr = (w.nr or 0) + 1 nowyStan(w, "bije") w.bum = nil return elseif d < 7 then w.nr = 1 + (w.nr or 0) nowyStan(w, "celuje") w.bum = nil return end end
			if d > 2.6 then w.stan = "idzie" gonKota(w, dx, dy, 4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- nieśmiały posąg: stoi, dopóki kotek na niego patrzy, i biegnie, gdy się odwróci. Od przodu osłania go tarcza, więc trzeba go obejść
	function RU.l5posag(w, dt, dx, dy, d, gon)
		w.t += dt
		w.tar = w.stan ~= "l5chrup" and not (w.stan == "bije" and w.t > .6) or nil
		if w.stan == "bije" then
			if not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 48, 3.6, .6, sila(w, 18, 23), w, function() local x, y = przed(w, 2) sypnij(x, y, .9, 9, KAMYKI, 5) G.dzwiek("blokz", .9, .7) G.wstrzas(2) end, { ef = "oglusz" }) end
			if w.t > .6 and w.t < .75 then local x, y = G.kier(w.rot) G.rusz(w, x * 9 * dt, y * 9 * dt) end
			if w.t > .95 then w.bum = nil nowyStan(w, "l5chrup") end
		elseif w.stan == "l5chrup" then if w.t > 1.2 then odpocz(w, .3, .8) end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt)
			local x, y = G.kier(kot.rot) local patrzy = (x * -dx + y * -dy) / max(d, .1) > .25 and d < 15
			w.widz = patrzy and (w.widz or 0) + dt or 0
			if d < 2.8 and w.odp <= 0 and (not patrzy or w.widz > 1.1) and abs(obrot(w, G.kat(dx, dy), patrzy and 90 * dt or 500 * dt)) < 40 then nowyStan(w, "bije") w.bum = nil return end
			if patrzy and w.widz < 4 then if w.stan ~= "stoi" then w.stan = "stoi" G.dzwiek("rozpad", .25, 1.9) end return end
			obrot(w, G.kat(dx, dy), 460 * dt) if d > 1.9 then w.stan = "idzie" gonKota(w, dx, dy, patrzy and 3.4 or 9.4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- dłoń z korzeni: pełznie pod ziemią, łapie za łapy i wali pięścią. Dopiero gdy wystaje, da się ją uderzyć
	function RU.l5korzen(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l5wyrasta" then
			if not w.bum then w.bum = true Be.strefa(w.x, w.y, 1.8, .7, sila(w, 8, 11), w, function(x, y) sypnij(x, y, 1.1, 10, KORZ, 6) G.dzwiek("rozpad", .6, 1.1) if (kot.x - x) ^ 2 + (kot.y - y) ^ 2 < 5 then w.mam = true end end, cKORA, "korzen") end
			if w.t > .7 then w.pod = nil end
			if w.t > .95 then w.bum = nil if w.mam or d < 3.4 then w.mam = nil w.rot = G.kat(dx, dy) nowyStan(w, "l5piesc") else nowyStan(w, "l5lapie") end end
		elseif w.stan == "l5piesc" then
			if not w.bum then w.bum = true local X, Y = przed(w, min(2.6, d)) Be.strefa(X, Y, 2.3, .85, sila(w, 20, 26), w, function(x, y) sypnij(x, y, 1.6, 14, KORZ, 7) G.wstrzas(3.5) G.dzwiek("uderzenie", .9, .7) end) end
			if w.t > 1.2 then w.bum = nil nowyStan(w, "l5lapie") end
		elseif w.stan == "l5lapie" then if w.t > 2.4 then nowyStan(w, "l5chowa") end obrot(w, G.kat(dx, dy), 120 * dt)
		elseif w.stan == "l5chowa" then if w.t > .3 then w.pod = true odpocz(w, .5, 1.5) end
		else
			w.pod = true
			if not gon then return true end
			w.odp = max(0, (w.odp or 0) - dt)
			if d < 1.3 and w.odp <= 0 then nowyStan(w, "l5wyrasta") w.bum = nil return end
			if g:NextNumber() < dt * 9 then G.kostka(w.x, w.y, .2, KORZ[g:NextInteger(1, 3)], 3) end
			if d > .6 then w.stan = "idzie" gonKota(w, dx + kot.vx * .2, dy + kot.vy * .2, 7, dt) end
		end
	end
	-- duch jelenia: odskakuje, gdy podejść za blisko, i szarżuje, zostawiając szron
	function RU.l5jelen(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "celuje" then
			if w.t < .45 then obrot(w, G.kat(dx, dy), 340 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 15, 1.3, .45, 0, w, nil, { kolor = cMROZ }) end
			if w.t > .9 then nowyStan(w, "szarza") w.bum = nil w.sx, w.sy = G.kier(w.rot) w.traf, w.slad = false, 0 G.dzwiek("przewrot", .7, 1.1) end
		elseif w.stan == "szarza" then
			local x, y = w.x, w.y G.rusz(w, w.sx * 21 * dt, w.sy * 21 * dt) w.faza += dt * 24
			if not w.traf and d < w.r + .9 then w.traf = true G.boli(sila(w, 19, 24), w.sx, w.sy, 13, w) end
			w.slad -= dt if w.slad <= 0 then w.slad = .14 Be.kaluza(w.x, w.y, 1.3, 3, { dmg = sila(w, 2, 3), ef = "mroz", kolor = cMROZ }) end
			if w.t > .7 or w.t > .06 and abs(w.x - x) + abs(w.y - y) < 21 * dt * .4 then odpocz(w, 1.2, 2.2) end
		elseif w.stan == "l5hop" then
			local e = min(1, w.t / .42) G.rusz(w, w.sx * 14 * dt, w.sy * 14 * dt) w.z = sin(e * pi) * 1.9 if e >= 1 then w.z = 0 sypnij(w.x, w.y, .8, 6, MGLA, 4) odpocz(w, .1, .5) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .7)) - dt)
			if d < 3.2 and (w.hop or 0) < G.czas() then w.hop = G.czas() + 3 w.rot = G.kat(dx, dy) local s = g:NextInteger(0, 1) * 2 - 1 local x, y = -dx - dy * s * .7, -dy + dx * s * .7 local q = max(.1, sqrt(x * x + y * y)) w.sx, w.sy = x / q, y / q nowyStan(w, "l5hop") return end
			obrot(w, G.kat(dx, dy), 400 * dt)
			if w.odp <= 0 and d < 13 then nowyStan(w, "celuje") w.bum = nil return end
			if d > 8 then w.stan = "idzie" gonKota(w, dx, dy, 7, dt) elseif d < 5 then w.stan = "idzie" gonKota(w, -dy, dx, 5, dt) else w.stan = "stoi" end
		else return true end
	end
	RU.l5totem = N.gniazdo
	function RU.l5totemk(w, dt) w.kx, w.ky, w.rot = 0, 0, 45 w.t += dt w.drzy = max(0, (w.drzy or 0) - dt) if w.t > 1.4 then w.t, w.drzy = 0, .4 end end -- totemy króla tylko stoją i mruczą

	-- strażnik w połowie drogi: wielki kamienny kot i wszystkie kocie nawyki. Pacie łapą, skacze po kręceniu zadkiem, goni czerwoną kropkę i kamienny kłębek, chlasta ogonem, a gdy mruczy, trzęsie się wszystko oprócz miejsca tuż przy nim
	local function pac(bok, prz)
		return function(w, dt, dx, dy)
			if not w.bum then w.bum = true obrot(w, G.kat(dx, dy), 60) Be.stozek(w.x, w.y, w.rot + bok * 24, 34, 6.4, prz, sila(w, 19, 24), w, function() local x, y = przed(w, 4, bok * 24) sypnij(x, y, 1.2, 8, KAMYKI, 6) G.wstrzas(3) G.dzwiek("uderzenie", .8, .9) end) end
			return w.t > prz + .14
		end
	end
	local pacl, pacp = pac(-1, .55), pac(1, .36)
	local function dalej(w, s) w.bum = nil nowyStan(w, s) end
	function RU.l5straz(w, dt, dx, dy, d, gon)
		w.t += dt w.k = 1.3
		local zly = w.hp < w.mhp * .5
		w.fazaB = zly and 2 or 1
		if w.stan == "l5budzi" then
			if not w.bum then w.bum = true G.dzwiek("wielkie", 1, .7) G.dzwiek("rozpad", 1, .7) G.wstrzas(8) sypnij(w.x, w.y, 2.4, 30, KAMYKI, 8) G.krag(w.x, w.y, 6, .5) end
			if w.t > 1.1 then w.zbud = true odpocz(w, .1, .2) end
		-- szybkie pac-pac jak w zabawkę, na zmianę łapami (zły: cztery razy), a po chwili PAC obiema
		elseif w.stan == "l5pacl" then if pacl(w, dt, dx, dy) then dalej(w, "l5pacp") end
		elseif w.stan == "l5pacp" then if pacp(w, dt, dx, dy) then w.ile_ = (w.ile_ or 1) - 1 dalej(w, w.ile_ > 0 and "l5pacl" or "l5pac") end
		elseif w.stan == "l5pac" then -- obie łapy każą na siebie czekać
			if w.t < .5 then obrot(w, G.kat(dx, dy), 220 * dt) elseif not w.bum then w.bum = true local X, Y = przed(w, 3.8) Be.strefa(X, Y, 3.7, .5, sila(w, 30, 36), w, function(x, y) sypnij(x, y, 2.6, 22, KAMYKI, 8) G.wstrzas(6) G.dzwiek("wielkie", 1, .9) end) end
			if w.t > 1 then dalej(w, "l5paci") end
		elseif w.stan == "l5paci" then if w.t > 1.5 then odpocz(w, .3, .5) end -- łapy ugrzęzły: chwila na bicie
		elseif w.stan == "l5ogon" then -- kto zajdzie go od tyłu, dostaje ogonem z kamiennym dzwonem
			if not w.bum then w.bum, w.rot0 = true, w.rot Be.stozek(w.x, w.y, w.rot + 180, 80, 6.6, .6, sila(w, 21, 26), w, function(x, y) sypnij(x, y, 3, 14, KAMYKI, 6) G.wstrzas(4) G.dzwiek("g_dzwon", .8, 1.5) G.dzwiek("przewrot", 1, .7) end) end
			if w.t > .5 then w.rot = w.rot0 + 360 * min(1, (w.t - .5) / .3) end
			if w.t > 1.05 then odpocz(w, .2, .4) end
		elseif w.stan == "l5kula" then -- trąca kamienny kłębek: odbija się od skał, a on zaraz za nim skacze
			if w.t < .45 then obrot(w, G.kat(dx, dy), 320 * dt)
			elseif not w.bum then
				w.bum = true local x, y = G.kier(w.rot) local rot = w.rot
				Be.pas(w.x, w.y, rot, 13, 1.2, .5, 0, w, function() for i = zly and -1 or 0, zly and 1 or 0 do local u, v = G.kier(rot + i * 28) local X, Y = G.wolne(w.x + u * 3, w.y + v * 3) table.insert(poc, { typ = "l5kulaK", x = X, y = Y, z = 0, vx = u * 11, vy = v * 11, t = 0, dl = 3.4, dmg = sila(w, 17, 22), kto = w, odb = true, r = 1.4 }) end sypnij(w.x + x * 3, w.y + y * 3, 1, 10, KAMYKI, 6) G.dzwiek("g_turla", 1, .8) G.dzwiek("uderzenie", .8, 1.2) end, { od = 2 })
			end
			if w.t > 1.5 then dalej(w, "l5zadek") w.t = .2 w.susy = 1 end
		elseif w.stan == "l5zadek" then
			obrot(w, G.kat(dx, dy), 300 * dt)
			if w.t > .9 then
				w.x0, w.y0 = w.x, w.y w.cx, w.cy = G.wolne(kot.x + kot.vx * .25, kot.y + kot.vy * .25) nowyStan(w, "l5susl") G.dzwiek("zryw", 1, .6)
				Be.strefa(w.cx, w.cy, 3.8, .72, sila(w, 29, 35), w, function(x, y)
					sypnij(x, y, 2.6, 24, KAMYKI, 8) G.wstrzas(7) G.dzwiek("wielkie", 1, .8)
					if zly then local a0 = los(0, 6) for i = 0, 4 do local a = a0 + i * 2 * pi / 5 Be.strefa(x + cos(a) * 5.6, y + sin(a) * 5.6, 1.5, .5, sila(w, 13, 17), w, function(u, v) sypnij(u, v, 1, 6, KAMYKI, 5) G.dzwiek("rozpad", .3, 1.4) end) end end -- kamyki z grzbietu
				end)
			end
		elseif w.stan == "l5susl" then
			local e = min(1, w.t / .72) w.x, w.y, w.z = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e, sin(e * pi) * 5
			if e >= 1 then w.z = 0 w.susy = (w.susy or 1) - 1 if w.susy > 0 then nowyStan(w, "l5zadek") w.t = .4 else dalej(w, "l5paci") end end
		elseif w.stan == "l5laser" then
			-- czerwona kropka goni kotka, a na końcu strażnik sam na nią skacze: kot to kot
			if not w.bum then w.bum = true w.lx, w.ly = przed(w, 4) w.co = 0 G.dzwiek("pisk", .8, 2) end
			local x, y = kot.x - w.lx, kot.y - w.ly local q = max(.1, sqrt(x * x + y * y)) local v = min(q, (zly and 8 or 7.2) * dt) w.lx += x / q * v w.ly += y / q * v
			obrot(w, G.kat(w.lx - w.x, w.ly - w.y), 300 * dt) w.co -= dt
			if w.t > .5 and w.co <= 0 then w.co = .15 Be.strefa(w.lx, w.ly, 1.15, .3, sila(w, 11, 14), w, function(a, b) G.kostka(a, b, .2, PAL.czer, 4) end, nil, "ogien") end
			if w.t > 3.6 then dalej(w, "l5zadek") w.t = .45 w.susy = 1 end
		elseif w.stan == "l5mruczy" then
			-- zwija się w bochenek i mruczy: ziemia pęka dookoła, a spokojnie jest tylko tuż przy futrze. Na koniec przeciąga się i to miejsce też przestaje być dobre
			w.ile_ = w.bum and w.ile_ or 0 w.bum = true
			local n = zly and 3 or 2
			if w.ile_ <= n and w.t > .2 + w.ile_ * 1.25 then
				w.ile_ += 1
				if w.ile_ <= n then Be.stozek(w.x, w.y, 0, 180, 12, 1.15, sila(w, 19, 24), w, function(X, Y) G.wstrzas(5) G.dzwiek("wielkie", .6, .5) for i = 0, 11 do local a = i * pi / 6 sypnij(X + cos(a) * 7.4, Y + sin(a) * 7.4, 1.4, 2, KAMYKI, 5) end end, { od = 4.7 }) G.dzwiek("g_goliat", .7, .6)
				else Be.strefa(w.x, w.y, 4.5, .8, sila(w, 24, 29), w, function(X, Y) G.wstrzas(5) G.dzwiek("uderzenie", 1, .7) sypnij(X, Y, 3, 18, KAMYKI, 7) end) end
			end
			if w.t > .2 + n * 1.25 + 1 then odpocz(w, .9, 1.2) end
		else
			if not gon then w.zbud, w.nr = nil, 0 if (w.x - w.dx) ^ 2 + (w.y - w.dy) ^ 2 < 1 then w.stan = "l5spi" w.rot = 45 return end return true end
			if not w.zbud then dalej(w, "l5budzi") return end
			w.odp = max(0, (w.odp or .3) - dt)
			local za = d < 6 and abs((G.kat(dx, dy) - w.rot + 180) % 360 - 180) > 115
			if za and (w.og or 0) < G.czas() then w.og = G.czas() + 5 dalej(w, "l5ogon") return end
			local r = obrot(w, G.kat(dx, dy), 200 * dt)
			if w.odp <= 0 then
				if d < 6 and abs(r) < 50 and (w.nr or 0) % 2 == 0 then w.nr = (w.nr or 0) + 1 w.ile_ = zly and 2 or 1 dalej(w, "l5pacl") return end
				w.sp = (w.sp or 0) + 1 w.nr = 0 local k = w.sp % 4
				if k == 1 then w.susy = zly and 2 or 1 dalej(w, "l5zadek") elseif k == 2 then dalej(w, "l5laser") elseif k == 3 then dalej(w, "l5mruczy") else dalej(w, "l5kula") end
				return
			end
			if d > 4.6 then w.stan = "idzie" gonKota(w, dx, dy, zly and 5.6 or 4.6, dt) else w.stan = "stoi" end
		end
	end
	return RU
end
-- strażnik zasypia na dobre: zatacza kółko jak kot przed snem, kładzie się, ziewa i rozsypuje w kopczyk, na którym zostaje dzwonek i kwiatek
L.SMIERC = B.SMIERC
L.PRZEM = B.PRZEM
L.SMIERC.l5straz = { dl = 2.9, tempo = .6, cicho = true, f = function(w, t, N)
	local G = N.G local K = { KAM, PAL.skala, PAL.skalaj }
	w.x, w.y, w.z, w.gl = w.sx, w.sy, 0, nil w.stan, w.t = "l5kopiec", t
	if t < 1.1 then w.rot = 45 + 360 * t / 1.1 w.faza = t * 14 if N.raz("a" .. floor(t / .22)) then G.dzwiek("krok", 1.6, .6) G.dzwiek("g_kamien", .4, 1.2) N.pyl(w.x, w.y, 2, 4, K, 3) end
	elseif t < 1.8 then w.rot = 45 if N.raz("b") then G.dzwiek("g_lew", .8, .5) G.dzwiek("uderzenie", .8, .5) G.wstrzas(4) N.pyl(w.x, w.y, 2.4, 14, K, 4) end
	else local n = min(2, floor((t - 1.8) / .16)) if N.raz("c" .. n) then G.dzwiek("rozpad", .9, .8 + n * .15) G.wstrzas(5 - n) N.pyl(w.x, w.y, 2.2, 18, K, 6, 1.6) end if t > 2.4 and N.raz("d") then G.dzwiek("g_dzwon", .8, 1.8) G.krag(w.x, w.y, 2.4, .5) end if t > 2.8 and N.raz("e") then G.dzwiek("rozpad", .5, 1.4) N.pyl(w.x, w.y, 2, 30, { KAM, PAL.skalaj, LIS, PAL.l5kwiat }, 6, 1) end end
end }
-- nie jest głównym bossem, więc scenę woła sama kraina
function L.zginal(w) if w.typ == "l5straz" then require(script.Parent.Scenka).zgon(w, function() end) end end

-- ---------- który obrazek ----------
local KL = {} -- KL[typ](w, czas) -> funkcja, poza, klatka
local function f4(w, czas) return floor(czas * 4 + w.faza) % 4 end
local function f8(w) return floor(w.faza) % 8 end
function KL.l5duch(w, czas) local st = w.stan return "duch", nil, st == "l5znika" and (w.t < .15 and 6 or 7) or st == "l5zjawa" and (w.t < .55 and 4 or 5) or f4(w, czas) end
function KL.l5dzialo(w, czas) if w.stan == "idzie" then return "dzialo", "idzie", f8(w) elseif w.stan == "mierzy" then local t = w.t - .55 return "dzialo", "mierzy", (t > 0 and t < .12 or t > .5 and t < .62) and 2 or floor(czas * 9) % 2 end return "dzialo", "stoi", f4(w, czas) end
function KL.l5drzewiec(w, czas)
	local st, t = w.stan, w.t
	if st == "idzie" then return "drzewiec", "idzie", f8(w) elseif st == "bije" then return "drzewiec", "bije", t < .68 and min(2, floor(t / .23)) or t < .8 and 3 or 4
	elseif st == "celuje" then return "drzewiec", "celuje", floor(czas * 10) % 2 elseif st == "l5pada" then return "drzewiec", "pada", min(2, floor(t / .08)) elseif st == "l5lezy" then return "drzewiec", "lezy", floor(czas * 6) % 2
	elseif st == "l5wstaje" then return "drzewiec", "pada", max(0, 2 - floor(t / .17)) end
	return "drzewiec", "stoi", f4(w, czas)
end
function KL.l5posag(w) if w.stan == "idzie" then return "posag", "idzie", f8(w) elseif w.stan == "bije" then return "posag", "bije", w.t < .6 and min(2, floor(w.t / .2)) or 3 elseif w.stan == "l5chrup" then return "posag", "bije", 4 end return "posag", "stoi", 0 end
function KL.l5korzen(w, czas)
	local st, t = w.stan, w.t
	return "korzen", nil, st == "l5wyrasta" and (t < .8 and 4 or 5) or st == "l5chowa" and (t < .15 and 5 or 4) or st == "l5piesc" and (t < .25 and 6 or t < .85 and 7 or 8) or floor(czas * 5 + w.faza) % 4
end
function KL.l5jelen(w, czas) local st = w.stan if st == "idzie" or st == "szarza" then return "jelen", "idzie", f8(w) elseif st == "celuje" then return "jelen", "celuje", floor(czas * 7) % 2 elseif st == "l5hop" then return "jelen", "skok", 0 end return "jelen", "stoi", f4(w, czas) end
function KL.l5straz(w, czas)
	local st, t = w.stan, w.t
	if st == "l5spi" or st == "l5mruczy" then return "straz", "spi", floor(czas * (st == "l5spi" and 1.5 or 12)) % 2 elseif st == "l5budzi" then return "straz", t < .5 and "spi" or "stoi", floor(czas * 12) % 2
	elseif st == "idzie" then return "straz", "idzie", f8(w) elseif st == "l5pacl" then return "straz", "bije", t < .3 and 0 or t < .6 and 1 or 2 elseif st == "l5pacp" then return "straz", "bije", t < .2 and 3 or t < .42 and 4 or 5
	elseif st == "l5pac" then return "straz", "bije", 6 elseif st == "l5paci" then return "straz", t < .35 and "bije" or "oglusz", t < .35 and 7 or floor(czas * 4) % 2
	elseif st == "l5zadek" then return "straz", "sklad", floor(czas * 9) % 2 elseif st == "l5susl" then return "straz", "skok", 0 elseif st == "l5laser" then return "straz", "laser", floor(czas * 8) % 2
	elseif st == "l5ogon" then return "straz", "sklad", floor(czas * 9) % 2 elseif st == "l5kula" then return "straz", "bije", t < .45 and 0 or t < .95 and 1 or 2
	elseif st == "l5kopiec" then if t < 1.1 then return "straz", "idzie", f8(w) elseif t < 1.8 then return "straz", "spi", floor(t * 3) % 2 end return "straz", "kopiec", min(2, floor((t - 1.8) / .16)) end
	return "straz", "stoi", f4(w, czas)
end
local cNIE = PAL.zimnoj
function L.rysuj(w, duszek, czas, r)
	local ty = w.typ
	if ty == "l5krol" or ty == "l5krol2" then return B.rysuj(w, czas, r) end
	if ty == "l5totem" or ty == "l5totemk" then
		local f, z = (w.drzy or 0) > 0 and floor(czas * 16) % 4 or 0, w.hp < w.mhp * .5 and 2 or 1
		return duszek(`{ty}{f}{z}`, M.l5totem, f, z, ty == "l5totemk" and cNIE or nil)
	end
	if w.pod and ty == "l5duch" then return nil end
	if w.pod and ty == "l5korzen" and w.stan ~= "l5wyrasta" then local f = floor(czas * 9) % 4 return duszek("l5kop" .. f, M.kopczyk, f) end
	local fn, an, f = KL[ty](w, czas)
	if not an then return duszek(`{ty}{r}/{f}`, M[fn], r * 22.5, f) end
	if ty == "l5straz" then if an ~= "idzie" and an ~= "bije" and an ~= "stoi" then r = floor((r + 1) / 2) % 8 * 2 end local p = w.fazaB == 2 return duszek(`{ty}{an}{r}/{f}{p and 1 or 0}`, M.straz, r * 22.5, an, f, p) end
	return duszek(`{ty}{an}{r}/{f}`, M[fn], r * 22.5, an, f)
end
-- co policzyć zawczasu po wejściu do krainy: to, co widać najczęściej
function L.zadania(l, duszek)
	for r = 0, 15 do
		for f = 0, 7 do table.insert(l, function() duszek(`l5duch{r}/{f}`, M.duch, r * 22.5, f) end) end
		for f = 0, 8 do table.insert(l, function() duszek(`l5korzen{r}/{f}`, M.korzen, r * 22.5, f) end) end
		for _, q in { { "l5posag", "posag", "idzie", 8 }, { "l5posag", "posag", "bije", 5 }, { "l5posag", "posag", "stoi", 1 }, { "l5dzialo", "dzialo", "idzie", 8 }, { "l5dzialo", "dzialo", "mierzy", 3 }, { "l5jelen", "jelen", "idzie", 8 }, { "l5jelen", "jelen", "celuje", 2 }, { "l5drzewiec", "drzewiec", "idzie", 8 }, { "l5drzewiec", "drzewiec", "bije", 5 } } do
			for f = 0, q[4] - 1 do table.insert(l, function() duszek(`{q[1]}{q[3]}{r}/{f}`, M[q[2]], r * 22.5, q[3], f) end) end
		end
	end
	for f = 0, 3 do table.insert(l, function() duszek("l5kop" .. f, M.kopczyk, f) end) end
end

-- ---------- rzeczy krainy ----------
for _, k in { "RUP", "RUPKOL", "rupiec", "krata", "murek", "skrzynia", "strongbox", "oltarz", "powrot", "SCHOWKI" } do L[k] = M[k] end

-- ---------- kot z zadaniem: królewski ogrodnik ----------
L.MOWA = {
	kot = "l5ogrodnik", n = "SNIPS",
	nowe = "I'm the royal gardener.\nI trimmed one antler.\nONE. Now he's furious!", ma = "My golden shears fell\nbehind the giant nests.\nPlease don't run with them!", gotowe = "Snip snip! Thank you.\nPsst: one root wall glows.\nScratch it open.", koniec = "He'll calm down.\nGive him a century\nand a good scratch.",
	ile = function() return require(script.Parent.Kampania).st.l5noz and 1 or 0 end, trzeba = 1, zl = 3600, exp = 2600,
	rzecz = { k = "l5noz", tab = "GOLDEN SHEARS", n = "SHEARS FOUND", m = M.nozyce }, nag = "helmz", jak = 4,
}
L.RADAK = "The shears glitter behind the giant nests, far in the south-east."
L.KOT = { "l5ogrodnik", function(fut)
	return { fut = fut("bialy"), stroj = { t = PAL.fioletc, n = PAL.niebc, b = PAL.skora, szal = PAL.zielj },
		-- fartuch z kieszenią, a w kieszeni liść i sekator
		tulow = function(b) b:m(0, -3.4, .4, 6, .7, 7.4, PAL.ziel) for q = -1, 1, 2 do b:m(q * 2.4, -3.3, 7, 1, .6, 2.4, PAL.ziel) end b:m(0, -3.9, 1.4, 4.2, .5, 2.6, PAL.zielc) b:m(1, -3.9, 3.6, .8, .5, 1.8, PAL.zloto) b:m(-1, -3.9, 3.6, 1.8, .4, 1.4, LIS) end,
		-- słomkowy kapelusz z wstążką, a na rondzie gąsienica
		glowa = function(h) h:m(0, 0, 9.4, 19, 13, 1, PAL.sylw) h:m(0, 0, 9.4, 14, 17.4, 1, PAL.sylw) h:m(0, .2, 10.4, 11, 10, 1.6, PAL.fiolet) h:m(0, .2, 12, 10.6, 9.6, 2.6, PAL.sylw) h:m(0, .2, 14.6, 7.6, 7, 1.2, PAL.sylw) h:m(4, -4.6, 10.4, 3.4, 1, 2.6, LIS) for i = 0, 2 do h:m(-6.4 + i * 1.5, -4.4, 10.4 + i % 2 * .6, 1.6, 1.6, 1.5, i == 0 and PAL.ziel or PAL.zielj) end h:m(-7, -5.2, 11.4, .5, .5, .5, PAL.tusz) end }
end }

-- ---------- żywe rzeczy krainy ----------
local LIST = {} for i = 1, 10 do LIST[i] = { a = i * 2.39, v = .55 + i % 4 * .13, k = i % 4 + 1 } end -- liście wiecznie spadają z koron
local function listek(f, k) local o = R.model(f * 45, 1.2) local b = o:at(0, 0, .3, 0, 1, f % 2 == 0 and 30 or -24, f * 14 - 40) b:m(0, 0, 0, 2.6, 1.6, .5, ({ LIS, ZLO, LISJ, PAL.fiolet })[k]) b:m(1.5, 0, .1, 1.4, .5, .4, KOR) return R.duszek(o, { prog = .4 }) end
local kot_, G_, Be_ = nil, nil, nil
local start0 = L.start
function L.start(N) kot_, G_, Be_ = N.G.kot or N.kot, N.G, N.Be return start0(N) end
function L.duszki(dodaj, duszek, czas)
	-- ptaszek w koronie siada w bezpiecznym miejscu burzy
	for _, s in require(script.Parent.Bestie).strefy do if s.ks == "st" and s.luk >= 179 and s.od < 3.5 then local f = floor(czas * 10) % 4 dodaj(duszek("l5ptak" .. f, B.ptaszek, f), s, .2) end end
	if not kot_ then return end
	for i, q in LIST do
		local e = (czas * q.v * .45 + q.a) % 1
		local n = floor(czas * q.v * .45 + q.a) local x, y = floor(kot_.x / 9) * 9 + sin(n * 7.7 + q.a) * 15 + sin(czas + q.a) * 1.2, floor(kot_.y / 9) * 9 + cos(n * 5.3 + q.a * 2) * 15
		local f = floor(czas * 5 + i) % 8 dodaj(duszek(`l5lst{f}{q.k}`, listek, f, q.k), { x = x, y = y }, 9 * (1 - e))
	end
end
-- świetliste nici łączą klęczącego króla z totemami: widać, co trzeba rozbić
function L.podloga(ekran, O)
	for _, q in Be_ and Be_.prom or {} do if q.dz and q.t > q.uprz then local X, Y = ekran(q.x, q.y) local c, s = math.cos(q.a) * .7071, sin(q.a) * .7071 O.pasmo(X, Y, c + s, c - s, q.od, q.dz, q.sz, 1, O.c(PAL.zloto), O.c(PAL.papier)) end end -- promienie z serca są złote
	for _, w in G_ and G_.wrogowie or {} do
		if w.typ == "l5krol" and w.stan == "l5modli" and w.hp > 0 then
			local X, Y = ekran(w.x, w.y)
			for _, v in G_.wrogowie do if v.typ == "l5totemk" and v.hp > 0 then
				local dx, dy = v.x - w.x, v.y - w.y local d = max(.1, sqrt(dx * dx + dy * dy)) dx, dy = dx / d * .7071, dy / d * .7071
				O.pasmo(X, Y, dx + dy, dx - dy, 2, d, .22, 1, O.c(PAL.zimno), O.c(PAL.oslonaj))
			end end
		end
	end
end
local widz, boss, por, co = nil, nil, 1, 0
function L.krok(dt)
	if not G_ then return end
	co -= dt
	if co <= 0 then
		co = .3 boss = nil
		for _, w in G_.wrogowie do
			if (w.typ == "l5krol" or w.typ == "l5krol2") and w.hp > 0 and not w.ukr then boss = w
			elseif w.typ == "l5straz" and w.hp > 0 then
				if w.stan == "l5budzi" and widz ~= w then widz = w require(script.Parent.Kampania).baner("OLD STONEPAW", "guardian of the Heartwood", R.u32(R.hx(PAL.zloto))) end
				if w.stan == "l5spi" then widz = nil end
			end
		end
		if not boss then por = 1 end
	end
	if boss then
		local fa, st = boss.typ == "l5krol2" and 3 or min(2, boss.fazaB or 1), boss.stan
		if fa ~= por then por = fa if fa == 2 then require(script.Parent.Kampania).baner("WINTER IS HERE", "break the totems, keep your paws warm", R.u32(R.hx(PAL.zimnoj))) end end
		B.grzej((st == "l5peka" and 3) or st == "l5otrzep" and 2 or fa, st)
	end
end
function L.czysc() boss, por, widz = nil, 1, nil end
return L
