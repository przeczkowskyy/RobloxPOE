--!native
--!optimize 2
-- BULLSEYE BERTIE: boss pierwszego poziomu krainy TOURNAMENT GREEN. Wygląd jest w Sre1p1m.luau.
-- Zwykły atak: klęka i strzela trzy razy, za każdym razem krok dalej. Pomysł: WIATR. Proporce pokazują, skąd wieje, a deszcz strzał spada przesunięty względem niebieskich znaków.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = require(script.Parent.Sre1p1m)
local B = { POC = M.POC, SCENKI = {}, RU = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZLO = PAL.papier, PAL.zloto
local g = Random.new()
local PIO, TRA, ISK = { PAL.s1czer, PAL.s1bial, PAL.s1nieb, PAL.s1zolt }, { PAL.s1trawc, PAL.s1trawj, PAL.s1dep }, { PAL.zloto, PAL.papier, PAL.s1czerj }
for r = 0, 7 do B.POC["s1wi" .. r] = function(f) return M.wiatr(r, f % 4) end M.ILE["s1wi" .. r] = 4 end

B.T = { s1jez = { n = "BULLSEYE BERTIE", boss = true, hp = 165000, bije = 2.1, exp = 470, zl = { 640, 860 }, r = 1.6, wys = 4.6, pas = 7, prog = 40, hoj = 6, od = 34, go = 60, re = 0, glos = { "g_borsuk", 1, 1.3 }, odr = 0, panc = 34, zyw = 16, kol = { PAL.s1jez, PAL.s1jezj, PAL.s1czer, PAL.s1bial } } }
B.STANY = { "s1luk", "s1deszcz", "s1cele", "s1uklon", "s1kula", "s1utkn", "s1robin", "s1celownik", "s1przest" }
-- strzały w s1luk: kiedy się zaczynają i ile trwają (trzecia, wielka, dłużej)
local STRZ = { { 0, .92 }, { .92, .92 }, { 1.84, 1.5 }, { 3.34, 1.5 } }
local function ktory(t) for i = #STRZ, 1, -1 do if t >= STRZ[i][1] then return i, (t - STRZ[i][1]) / STRZ[i][2], t - STRZ[i][1] end end return 1, 0, 0 end
M.WYG.s1jez.st = {
	s1luk = function(w) local i, e = ktory(w.t) return "luk", e < .18 and 0 or e < .3 and 1 or e < .5 and 2 or e < .78 and 3 or 4 end,
	s1deszcz = function(w) local t = w.t if t < .85 then return "deszcz", t < .2 and 0 or t < .45 and 1 or 2 end local e = (t - .85) % .8 return "deszcz", e < .2 and 3 or e < .4 and 0 or e < .55 and 1 or 2 end,
	s1cele = function(w) local e = w.t < .7 and .9 or (w.t - .7) % .72 / .72 return "robin", e < .16 and 2 or e < .4 and 0 or 1 end,
	s1robin = function(w) local e = w.t < 1.2 and w.t / 1.2 or (w.t - 1.2) % .8 / .8 return "robin", w.t < .3 and 0 or w.t < .55 and 2 or w.t < 1.2 and 0 or e < .72 and 1 or 2 end,
	s1celownik = function(w) local e = w.t < .4 and 0 or (w.t - .4) % 1.5 return "lezy", e > 1.36 and 3 or floor(w.t * 4) % 2 end,
	s1kula = { "kula", 4, tempo = 14 }, s1utkn = { "utkn", 4, tempo = 9 }, s1uklon = { "uklon", 4, tempo = 5 }, s1przest = { "ryczy", 4, tempo = 9 }, ryczy = { "ryczy", 4, tempo = 9 }, oglusz = { "oglusz", 4, tempo = 6 },
}

function B.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, los, sypnij = N.obrot, N.los, N.sypnij
	local u32 = function(k) return R.u32(R.hx(k)) end
	local cBI, cNI, cZO = u32(PAL.s1bial), u32(PAL.s1niebj), u32(PAL.s1zolt)
	local S, Bo = {}, nil
	local function strzel(w, a, v, dmg, duz, X, Y, o)
		local x, y = G.kier(a) o = o or {}
		local p = { typ = (duz and "s1wst" or "s1st") .. H.k16(a), x = X or w.x + x * 2.4, y = Y or w.y + y * 2.4, z = 1.7, vx = x * v, vy = y * v, t = 0, dl = o.dl or 34 / v, dmg = dmg, kto = w, r = dmg == 0 and .01 or duz and 1.25 or .85, ef = o.ef }
		table.insert(poc, p) return p
	end
	-- wiatr: q.wi = 0..7, dmucha w stronę G.kier(wi * 45); 1 i 5 pomijane, bo proporzec patrzy wtedy prosto w kamerę i nic nie widać
	local function wiatr(w, q, nowy)
		if nowy then nowy %= 8 if nowy == 1 or nowy == 5 then nowy += 1 end q.wi = nowy q.wt = 0 G.dzwiek("g_wiatr", .9, los(1, 1.3)) for i = #poc, 1, -1 do if poc[i].kto == w and poc[i].wim then table.remove(poc, i) end end end
	end
	local function wek(q) return G.kier((q.wi or 0) * 45) end
	local function proporce(w, q, dt)
		q.wt = (q.wt or 0) - dt
		if q.wt <= 0 then q.wt = 2.1 for i = 0, 3 do local x, y = G.kier(i * 90) table.insert(poc, { typ = "s1wi" .. (q.wi or 0), x = w.dx + x * 15.6, y = w.dy + y * 15.6, z = 0, t = 0, dl = 2.13, stoi = true, wim = true, kto = w, fr = function() return floor((G.czas and G.czas() or 0) * 7 + i) % 4 end }) end end
	end

	-- 1. zwykły atak: klęka, strzela, odskakuje krok dalej; ostatnia strzała jest wielka i przelatuje przez całą arenę
	function S.s1luk(w, dt, dx, dy, d, q, fa)
		local ile = fa == 3 and 4 or 3 local i, e, t = ktory(w.t) local duz = i >= 3
		if i > ile then Bo.wolny(w) return end
		local cel = duz and .62 or .34
		if t < cel then obrot(w, G.cel(w, dx, dy), 620 * dt) end
		if t >= cel and Bo.raz(w, "a" .. i) then Be.pas(w.x, w.y, w.rot, duz and 26 or 20, duz and .8 or .35, duz and .55 or .36, 0, w, nil, { od = 2 }) G.dzwiek("drewno", .5, duz and .6 or 1.1) end
		if t >= (duz and 1.17 or .7) and Bo.raz(w, "b" .. i) then
			strzel(w, w.rot, duz and 34 or 27, Bo.sila(w, duz and 34 or 19, duz and 42 or 24), duz) G.dzwiek("strzal", 1, duz and .7 or 1.15) if duz then G.wstrzas(4) G.dzwiek("rzluk", 1, .7) sypnij(w.x, w.y, 1, 8, PIO, 6) end
			if fa >= 2 and not duz then for s = -1, 1, 2 do strzel(w, w.rot + s * 24, 20, Bo.sila(w, 14, 18)) end end
		end
		-- krok dalej
		if t > (duz and 1.17 or .7) and t < (duz and 1.36 or .9) then local x, y = G.kier(w.rot) local X, Y = Bo.wArenie(w, w.x - x * 15 * dt, w.y - y * 15 * dt, 14) G.rusz(w, X - w.x, Y - w.y) end
	end
	-- 2. deszcz strzał: niebieskie znaki pokazują, gdzie celował; wiatr znosi strzały na bok
	function S.s1deszcz(w, dt, dx, dy, d, q, fa)
		if w.t < .7 then obrot(w, G.cel(w, dx, dy), 420 * dt) end
		if Bo.raz(w, "wi") then wiatr(w, q, (q.wi or 0) + g:NextInteger(2, 6)) if (q.dn or 0) < 2 then q.dn = (q.dn or 0) + 1 H.napis("WATCH THE FLAGS", PAL.s1zolt) end end
		local salw = fa == 1 and 3 or 4
		for i = 1, salw do
			local t0 = .85 + (i - 1) * .8
			if Bo.raz(w, "s" .. i, t0) then
				G.dzwiek("strzal", .9, 1.2) G.dzwiek("rzluk", .8, 1.1) sypnij(w.x, w.y, .8, 5, PIO, 6)
				if fa >= 2 and i == 3 then wiatr(w, q, q.wi + (g:NextNumber() < .5 and 2 or 6)) end
				local u, v = wek(q) local X, Y = kot.x + G.zx(w, .6), kot.y + G.zy(w, .6) local a0 = los(0, 6.28)
				for k = 0, fa == 3 and 9 or 7 do
					local r = k == 0 and 0 or k <= 5 and 2.9 or 5.6 local a = a0 + k * (k <= 5 and 1.257 or 1.7)
					local x, y = X + cos(a) * r, Y + sin(a) * r local tx, ty = x + u * 4.2, y + v * 4.2
					Be.strefa(x, y, .85, .55, 0, w, nil, cNI)
					if (tx - w.dx) ^ 2 + (ty - w.dy) ^ 2 < 21 * 21 then
						table.insert(poc, { typ = "s1opad", x = x, y = y, z = 9, X0 = x - u * 2, Y0 = y - v * 2, X = tx, Y = ty, t = 0, dl = 1.05, kto = w })
						table.insert(q.d.sp, { G.czas() + .4, tx, ty })
					end
				end
			end
		end
		for i = #q.d.sp, 1, -1 do local p = q.d.sp[i] if G.czas() >= p[1] then table.remove(q.d.sp, i) Be.strefa(p[2], p[3], 1.45, .65, Bo.sila(w, 20, 25), w, function(x, y) sypnij(x, y, .4, 2, TRA, 3) if g:NextNumber() < .4 then G.dzwiek("wbita", .5, los(.9, 1.2)) end end) end end
		if w.t > .85 + salw * .8 + .9 then Bo.wolny(w) end
	end
	-- 3. ruchome tarcze: gdy jego strzała trafi w tarczę, nie może się powstrzymać i kłania się publiczności
	function S.s1cele(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then
			w.rot = G.cel(w, dx, dy) local u, v = G.kier(w.rot) q.d.cel = {}
			for i = 1, fa == 1 and 2 or 3 do
				local s = i % 2 == 0 and 1 or -1 local r = 3.8 + i * 2.1
				local p = { typ = "s1cel", x = w.x + u * r - v * s * 9, y = w.y + v * r + u * s * 9, z = 0, vx = v * s * 3.7, vy = -u * s * 3.7, t = 0, dl = 5.2, przez = true, dmg = 0, r = .01, kto = w, fr = function(p_) return floor(p_.t * 5) % 2 end }
				table.insert(poc, p) table.insert(q.d.cel, p)
			end
			G.dzwiek("g_turla", .8, 1.4) if (q.cn or 0) < 2 then q.cn = (q.cn or 0) + 1 H.napis("HIDE BEHIND A TARGET", PAL.s1zolt) end
		end
		local ile = fa == 3 and 7 or 6
		if w.t > .7 then
			local i = floor((w.t - .7) / .72) local e = (w.t - .7) - i * .72
			if i < ile then
				if e > .12 and e < .36 then obrot(w, G.cel(w, dx, dy), 700 * dt) end
				if e >= .36 and Bo.raz(w, "c" .. i) then Be.pas(w.x, w.y, w.rot, 20, .32, .34, 0, w, nil, { od = 2 }) end
				if e >= .68 and Bo.raz(w, "s" .. i) then strzel(w, w.rot, 25, Bo.sila(w, 19, 24)) G.dzwiek("strzal", .9, 1.2) end
			elseif w.t > .7 + ile * .72 + .7 then Bo.wolny(w) return end
		end
		for _, c_ in q.d.cel do for i = #poc, 1, -1 do local p = poc[i]
			if p.kto == w and p.typ:sub(1, 4) == "s1st" and c_.t < c_.dl and (p.x - c_.x) ^ 2 + (p.y - c_.y) ^ 2 < 2.4 then
				table.remove(poc, i) c_.t = 99 local X, Y = c_.x, c_.y
				table.insert(poc, { typ = "s1celt", x = X, y = Y, z = 0, t = 0, dl = 2.6, stoi = true, kto = w, fr = function(p_) return p_.t < .8 and floor(p_.t * 14) % 2 or 0 end })
				G.dzwiek("wbita", 1.2, .8) G.dzwiek("wiwat", 1, 1) G.wstrzas(4) sypnij(X, Y, 1.4, 22, ISK, 8) H.napis("BULLSEYE!", ZLO)
				Bo.stan(w, "s1uklon") return
			end
		end end
	end
	function S.s1uklon(w, dt, dx, dy)
		obrot(w, G.kat(dx, dy), 200 * dt)
		if w.t % .3 < dt then local a = los(0, 6.28) sypnij(w.x + cos(a) * 3, w.y + sin(a) * 3, .6, 4, { PAL.s1roza, PAL.s1czerj, PAL.s1zolt }, 4) end
		if w.t > 3.4 then Bo.wolny(w, .4) end
	end
	-- 4. zwija się w kulę ze strzał i skacze; po ostatnim skoku kolce więzną w trawie
	function S.s1kula(w, dt, dx, dy, d, q, fa)
		local n = fa == 3 and 4 or 3 local i = floor(max(0, w.t - .45) / .82) local t = w.t - .45 - i * .82
		if w.t < .45 then w.z = sin(w.t / .45 * pi) * 1 return end
		if i < n then
			if Bo.raz(w, "s" .. i) then q.d.sk0 = { w.x, w.y } local X, Y = kot.x + G.zx(w, .7), kot.y + G.zy(w, .7) local x, y = X - w.x, Y - w.y local l = max(.1, sqrt(x * x + y * y)) local m = min(l, 11) q.d.tx, q.d.ty = Bo.wArenie(w, w.x + x / l * m, w.y + y / l * m, 16) w.rot = G.kat(x, y) Be.strefa(q.d.tx, q.d.ty, 2.5, .66, Bo.sila(w, 28, 35), w) G.dzwiek("zryw", 1, .7) end
			local e = min(1, t / .66) w.x, w.y, w.z = q.d.sk0[1] + (q.d.tx - q.d.sk0[1]) * e, q.d.sk0[2] + (q.d.ty - q.d.sk0[2]) * e, sin(e * pi) * 4.6
			if e >= 1 and Bo.raz(w, "l" .. i) then
				w.z = 0 G.wstrzas(5) G.dzwiek("uderzenie", 1, .8) sypnij(w.x, w.y, 1.8, 16, TRA, 7)
				local il = fa == 1 and 8 or 11 for k = 0, il - 1 do local a = (k + i % 2 * .5) / il * 2 * pi table.insert(poc, { typ = "s1kolec", x = w.x + cos(a) * 1.6, y = w.y + sin(a) * 1.6, z = 1, vx = cos(a) * 10.5, vy = sin(a) * 10.5, t = 0, dl = 1.7, dmg = Bo.sila(w, 16, 20), kto = w, r = .75, fr = function() return H.k8(G.kat(cos(a), sin(a))) end }) end
			end
		else Bo.stan(w, "s1utkn") G.dzwiek("wbita", 1.2, .6) G.dzwiek("g_borsuk", .8, 1.7) end
	end
	function S.s1utkn(w) if w.t % .5 < .02 then sypnij(w.x, w.y, 1, 2, TRA, 4) end if w.t > 2.7 then G.dzwiek("g_pop", 1, 1) sypnij(w.x, w.y, 1.2, 12, TRA, 7) Bo.wolny(w, .3) end end
	-- 5. od 66%: wbija strzałę w ziemię, a drugą ją rozłupuje, jak w bajce; drzazgi lecą wachlarzem za nią
	function S.s1robin(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a", .4) then
			q.d.w = {} local a0 = G.zar(w, .6)
			for i = 1, 3 do local X, Y = Bo.wArenie(w, kot.x + cos(a0 + i * 2.094) * 3.4, kot.y + sin(a0 + i * 2.094) * 3.4, 17) q.d.w[i] = { X, Y } Be.strefa(X, Y, 1.1, .62, Bo.sila(w, 18, 23), w, function(x, y) table.insert(poc, { typ = "s1wbita", x = x, y = y, z = 0, t = 0, dl = 1.05 + i * .8 - .62, stoi = true, kto = w, fr = function(p) return p.t < .3 and floor(p.t * 24) % 3 or 1 end }) G.dzwiek("wbita", .8, 1 + i * .1) sypnij(x, y, .5, 5, TRA, 4) end) table.insert(poc, { typ = "s1opad", x = X, y = Y, z = 11, X0 = X, Y0 = Y, X = X, Y = Y, spad = 11, t = 0, dl = .62, kto = w }) end
			G.dzwiek("strzal", 1, 1)
		end
		for i = 1, 3 do
			local t0 = 1.2 + (i - 1) * .8
			local p = q.d.w and q.d.w[i]
			if p and w.t > t0 - .1 and w.t < t0 + .15 then obrot(w, G.kat(p[1] - w.x, p[2] - w.y), 900 * dt) end
			if p and Bo.raz(w, "c" .. i, t0) then
				q.d.a = G.kat(p[1] - w.x, p[2] - w.y) local l = sqrt((p[1] - w.x) ^ 2 + (p[2] - w.y) ^ 2)
				Be.pas(w.x, w.y, q.d.a, max(2.5, l), .3, .56, 0, w, nil, { od = 2, kolor = cBI })
				for k = -2, 2 do Be.pas(p[1], p[2], q.d.a + k * 19, 9.5, .42, .6, Bo.sila(w, 20, 25), w, nil, { od = .4 }) end
			end
			if p and Bo.raz(w, "s" .. i, t0 + .5) then
				strzel(w, q.d.a, 60, 0, false, nil, nil, { dl = max(.05, (sqrt((p[1] - w.x) ^ 2 + (p[2] - w.y) ^ 2) - 2.4) / 60) }) G.dzwiek("strzal", 1, 1.3) G.dzwiek("g_trzask", 1, 1.4)
				for k = -2, 2 do local x, y = G.kier(q.d.a + k * 19) table.insert(poc, { typ = "s1drza", x = p[1], y = p[2], z = 1, vx = x * 26, vy = y * 26, t = -.08, dl = .34, dmg = 0, r = .01, kto = w, fr = function() return H.k8(q.d.a or 0) end }) end
				sypnij(p[1], p[2], .5, 10, { PAL.s1drew, PAL.s1drewj, PAL.s1czer }, 8) G.wstrzas(2)
			end
		end
		if w.t > 3.9 then Bo.wolny(w) end
	end
	-- 6. od 33%: kładzie się, zakłada lunetę i wodzi celownikiem za kotkiem; wiatr spycha mu celownik
	function S.s1celownik(w, dt, dx, dy, d, q, fa)
		local c_ = q.d
		if Bo.raz(w, "a") then wiatr(w, q, (q.wi or 0) + g:NextInteger(1, 7)) c_.cx, c_.cy = w.x + dx * .4, w.y + dy * .4 G.dzwiek("klik", 1, .6) end
		local n = floor((w.t - .4) / 1.5) local e = (w.t - .4) - n * 1.5
		if w.t > .4 and n < 4 then
			if e < .85 then
				local u, v = wek(q) local x, y = kot.x + sin(w.t * 5) * 1 - c_.cx, kot.y + cos(w.t * 4.2) * 1 - c_.cy local l = max(.1, sqrt(x * x + y * y)) local vv = min(l * 9, 12.5)
				c_.cx += (x / l * vv + u * 2.6) * dt c_.cy += (y / l * vv + v * 2.6) * dt w.rot = G.kat(c_.cx - w.x, c_.cy - w.y)
				if Bo.raz(w, "t" .. n .. floor(e / .2)) then G.dzwiek("klik", .5, 1 + e) end
			elseif Bo.raz(w, "z" .. n) then
				c_.zam = true G.dzwiek("klik", 1, 1.8) local X, Y = c_.cx, c_.cy
				Be.strefa(X, Y, 2.4, .55, Bo.sila(w, 34, 42), w, function(x, y) c_.zam = nil G.wstrzas(6) G.dzwiek("wielkie", .8, 1.3) sypnij(x, y, 1.6, 18, TRA, 8) table.insert(poc, { typ = "s1wbita", x = x, y = y, z = 0, t = 0, dl = 1.4, stoi = true, kto = w, fr = function(p) return p.t < .3 and floor(p.t * 24) % 3 or 1 end })
					for k = 0, 5 do local a = k * pi / 3 + n * .5 table.insert(poc, { typ = "s1kolec", x = x + cos(a), y = y + sin(a), z = .8, vx = cos(a) * 9, vy = sin(a) * 9, t = 0, dl = .8, dmg = Bo.sila(w, 14, 18), kto = w, r = .7, fr = function() return H.k8(G.kat(cos(a), sin(a))) end }) end end)
			elseif e > 1.24 and Bo.raz(w, "s" .. n) then local l = sqrt((c_.cx - w.x) ^ 2 + (c_.cy - w.y) ^ 2) strzel(w, w.rot, 70, 0, true, nil, nil, { dl = max(.05, (l - 2) / 70) }) G.dzwiek("strzal", 1.1, .6) end
		end
		if w.t > 6.6 then Bo.wolny(w, .5) end
	end

	Bo = H.boss(N, B.RU, "s1jez", {
		S = S, za = "s1luk", popis = { { "s1deszcz", "s1cele", "s1kula" }, { "s1robin", "s1deszcz", "s1cele", "s1kula" }, { "s1celownik", "s1robin", "s1cele", "s1deszcz", "s1kula" } },
		v = 5.4, od = 5.5, do_ = 9, odp = { .75, .6, .45 },
		start = function(q) q.wi = 3 end,
		stale = function(w, dt, dx, dy, d, q) if q.d.sp == nil then q.d.sp = {} end proporce(w, q, dt) end,
		faza = function(w, fa, q) wiatr(w, q, (q.wi or 0) + 3) for k = 0, 13 do local a = k / 14 * 2 * pi table.insert(poc, { typ = "s1kolec", x = w.x + cos(a) * 1.6, y = w.y + sin(a) * 1.6, z = 1.4, vx = cos(a) * 9, vy = sin(a) * 9, t = 0, dl = 2, dmg = Bo.sila(w, 14, 18), kto = w, r = .75, fr = function() return H.k8(G.kat(cos(a), sin(a))) end }) end G.dzwiek("g_borsuk", 1.2, .9) end,
	})
	B.G = G
end

-- ---------- na ziemi: celownik ----------
function B.podloga(ekran, O)
	local w = H.szukaj(B.G, "s1jez") if not w or w.hp <= 0 or w.stan ~= "s1celownik" or type(w.wol) ~= "table" or not w.wol.d.cx or w.t < .3 then return end
	local c_ = w.wol.d local X, Y = ekran(c_.cx, c_.cy) local k = O.c(c_.zam and PAL.s1czer or PAL.s1bial) local r = c_.zam and 2.4 or 2.7 + sin(w.t * 9) * .15
	O.krag(X, Y, r, 0, k) O.krag(X, Y, r * .5, 0, k) O.krag(X, Y, .3, 1, O.c(PAL.s1czer))
	for i = 0, 3 do local a = i * pi / 2 + pi / 4 H.pasek(ekran, c_.cx, c_.cy, a, r * .72, r * 1.25, .1, 1, k) end
end
-- płatki niesione wiatrem przez całą arenę: widać, dokąd wieje
local function platek(f) local o = R.model(f * 40, 1) o:m(0, 0, 0, 1.6, .8 + f % 2 * .6, .5, f < 2 and PAL.s1roza or PAL.s1bial) return R.duszek(o, { prog = .4, hatch = false, cien = false }) end
function B.duszki(dodaj, duszek, czas)
	local w = H.szukaj(B.G, "s1jez") if not w or w.hp <= 0 or w.czeka then return end
	local r for _, p in B.Be_.poc do if p.typ:sub(1, 4) == "s1wi" then r = tonumber(p.typ:sub(5)) break end end
	if not r then return end
	local u, v = B.G.kier(r * 45)
	for i = 0, 15 do
		local e = (czas * (.32 + i % 5 * .03) + i * .37) % 1 local b = (i * 7.3) % 32 - 16
		local x, y = w.dx + u * (e * 40 - 20) - v * b, w.dy + v * (e * 40 - 20) + u * b + sin(czas * 3 + i) * .5
		if (x - w.dx) ^ 2 + (y - w.dy) ^ 2 < 380 then local f = floor(czas * 7 + i) % 4 dodaj(duszek("s1plat" .. f, platek, f), { x = x, y = y }, 1.2 + sin(czas * 2 + i * 2) * .7 + i % 3 * .6) end
	end
end

-- ---------- scenki ----------
-- Na arenę wtacza się kula strzał, rozwija się, dumnie strzela prosto w niebo. Kłania się. Strzała wraca.
B.SCENKI.s1jez = { dl = 5, im = 2.7, f = function(w, t, N)
	local G = N.G w.fazaB, w.rot, w.stan = 1, 45, "scena" w.wol = nil
	if t < 1.25 then
		local e = t / 1.25 local x = 13 * (1 - e) w.x, w.y, w.z = w.dx + x, w.dy + x * .4, abs(sin(e * pi * 3)) * 2.6 * (1 - e * .6) w.an, w.fr = "kula", floor(t * 16) % 4
		local n = floor(e * 3) if N.raz("o" .. n) then G.dzwiek("uderzenie", .7, 1.1) G.wstrzas(3) N.pyl(w.x, w.y, 1, 10, TRA, 6) end
	elseif t < 2 then w.x, w.y, w.z = w.dx, w.dy, 0 w.an, w.fr = "deszcz", t < 1.45 and 0 or t < 1.65 and 1 or 2 if N.raz("st") then G.dzwiek("g_pop", 1, 1) N.pyl(w.x, w.y, 1.4, 16, PIO, 7, 2) end
	elseif t < 2.35 then w.an, w.fr = "deszcz", 3 if N.raz("bum") then G.dzwiek("strzal", 1.2, .8) G.dzwiek("rzluk", 1, .8) end
	elseif t < 3.75 then w.an, w.fr = "uklon", floor(t * 5) % 4 if N.raz("br") then G.dzwiek("wiwat", 1, 1) end if N.raz("p" .. floor(t / .2)) then N.pyl(w.x, w.y, 3, 4, { PAL.s1roza, PAL.s1czerj, PAL.s1zolt }, 4, 3) end if N.raz("wr") then table.insert(G.poc(), { wy = true, typ = "s1opad", x = w.x, y = w.y, z = 14, X0 = w.x, Y0 = w.y, X = w.x, Y = w.y, spad = 16, t = -1, dl = .42 }) end
	elseif t < 4.1 then w.an, w.fr = "oglusz", floor(t * 10) % 4 if N.raz("au") then G.dzwiek("wbita", 1.2, 1) G.dzwiek("g_borsuk", 1.2, 1.9) G.wstrzas(6) N.pyl(w.x, w.y, 1.6, 20, PIO, 8, 3) end
	else N.ryk(w, "ryk", 1.2) w.stan, w.an, w.fr = "scena", "ryczy", floor(t * 9) % 4 end
end }
-- Kręci się w kółko, wystrzeliwuje wszystkie strzały w niebo, a one wracają i rysują dookoła niego równe kółko. Ostatnia trafia w tarczę na brzuchu.
B.SMIERC = { s1jez = { dl = 4.6, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.x, w.y, w.z, w.pod, w.stan = w.sx, w.sy, 0, nil, "scena"
	if t < 1.5 then
		w.rot = (45 + t * t * 420) % 360 w.an, w.fr = "ryczy", floor(t * 12) % 4
		if N.raz("s" .. floor(t * 9)) then G.dzwiek("strzal", .8, 1 + t * .4) N.pyl(w.x, w.y, 1.4, 5, PIO, 9, 3) G.wstrzas(1 + t) end
	elseif t < 3.1 then
		w.rot, w.an, w.fr = 45, "oglusz", floor(t * 6) % 4
		local n = floor((t - 1.6) / .09) if t > 1.6 and n < 14 and N.raz("d" .. n) then local a = n / 14 * 2 * pi local X, Y = w.x + cos(a) * 3.3, w.y + sin(a) * 3.3 table.insert(G.poc(), { wy = true, typ = "s1wbita", x = X, y = Y, z = 0, t = 0, dl = 2.6, stoi = true, fr = function(p) return p.t < .3 and floor(p.t * 24) % 3 or 1 end }) G.dzwiek("wbita", .6, .9 + n * .04) N.pyl(X, Y, .4, 4, TRA, 4) end
	else
		w.rot, w.an, w.fr = 45, "utkn", t < 4 and floor(t * 9) % 4 or 0
		if N.raz("k") then G.dzwiek("wbita", 1.2, .7) G.dzwiek("wielkie", 1, .9) G.dzwiek("wiwat", 1, 1) G.wstrzas(9) N.pyl(w.x, w.y, 2.4, 40, PIO, 10, 2) H.napis("TEN POINTS!", ZLO) end
		if t > 4.35 and N.raz("p") then N.pyl(w.x, w.y, 2, 40, PIO, 9, 1) G.dzwiek("g_pop", 1, .7) end
	end
end } }
-- klatki pocisków u gościa (H.rejestr w Sre1n)
local function lot(p) return H.k8(math.deg(math.atan2(p.vx or 1, -(p.vy or 0)))) end
B.FR = { s1wi = function(p) return p.t * 7 end, s1cel = function(p) return p.t * 5 end, s1celt = function(p) return p.t < .8 and p.t * 14 or 0 end, s1kolec = lot, s1drza = lot, s1wbita = function(p) return p.t < .3 and p.t * 24 or 1 end }
return B
