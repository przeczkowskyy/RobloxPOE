-- Celowanie i pogoń wszystkich potworów i bossów w jednym miejscu.
-- Potwór nie mierzy w kotka, tylko w miejsce, do którego kotek dobiegnie. Kto biegnie prosto przed siebie, dostanie; kto skręci w ostatniej chwili albo się przeturla, wyjdzie cało.
-- W plikach potworów: G.cel(w, dx, dy) = kierunek zamiast G.kat(dx, dy), G.za(w, s) = gdzie kotek będzie za s sekund, G.zx i G.zy = o ile się przesunie, G.zar = kierunek w radianach. Pogoń (gonKota) poprawia się sama.
local M = {}
local min, max, sqrt, exp, cos, sin, clamp = math.min, math.max, math.sqrt, math.exp, math.cos, math.sin, math.clamp
local g = Random.new()
local G, Ra = nil, nil

-- ---------- liczby do strojenia ----------
-- ile sekund naprzód mierzy gatunek; bez wpisu zależy to od odległości: blisko mało, daleko więcej
M.T = {}
-- to samo dla jednego ataku (stanu); ważniejsze niż gatunek
M.S = {}
-- prędkość pocisku: strzelec sam liczy, gdzie pocisk spotka kotka
M.V = {}
local NAJV = 9.5 -- przewrotu i odrzutu nikt nie przewiduje
local SIEC = .14 -- kota innego gracza widać z małym opóźnieniem, więc mierzy się o tyle dalej
local GONI, GONMAX = 1.25, 7.4 -- o ile szybciej biegnie za uciekającym i do jakiej prędkości (kotek biegnie 8,6)

-- ---------- jak biegnie kotek ----------
local ped = setmetatable({}, { __mode = "k" }) -- [kotek] = { x, y = wygładzona prędkość, l = szybkość, om = jak szybko skręca, wol = ile klocków wolnej drogi przed nim, t }
local function bieg(k)
	local c, e = G.czas(), ped[k]
	if not e then e = { x = 0, y = 0, l = 0, om = 0, wol = 0, t = -9 } ped[k] = e end
	local dt = c - e.t
	if dt <= 0 and dt > -1 then return e end
	e.t = c
	local vx, vy = k.vx or 0, k.vy or 0
	if dt > .5 or dt < 0 then e.x, e.y, e.om = vx, vy, 0
	elseif k.anim ~= "zryw" and k.anim ~= "skill" then
		local h, a = 1 - exp(-10 * dt), math.atan2(e.y, e.x)
		local l0 = e.l
		e.x += (vx - e.x) * h e.y += (vy - e.y) * h
		if l0 > 3 and vx * vx + vy * vy > 9 then
			local q = (math.atan2(e.y, e.x) - a + math.pi) % (2 * math.pi) - math.pi
			e.om += (clamp(q / dt, -3, 3) - e.om) * (1 - exp(-5 * dt))
		else e.om *= exp(-6 * dt) end
	end
	e.l = sqrt(e.x * e.x + e.y * e.y)
	e.wol = 0
	if e.l > 1 then
		local u, v, n = e.x / e.l, e.y / e.l, 0
		while n < 6 and not G.zajete(k.x + u * (n + .5), k.y + v * (n + .5)) do n += .5 end
		e.wol = n
	end
	return e
end

-- kot.wx, kot.wy w kodzie potworów (Razem.luau): prędkość wygładzona, bez przewrotu
function M.ped(k, os) if not G then return 0 end local e = bieg(k) local v = os == "wx" and e.x or e.y return e.l > NAJV and v / e.l * NAJV or v end

-- gdzie goniony kotek będzie za s sekund; nigdy za ścianą. Każdy potwór ma chwilami lepsze i gorsze oko, więc grupa nie strzela w jeden punkt
function M.za(w, s)
	local k = Ra.kogo()
	local e = bieg(k)
	if e.l < 1.2 then return k.x, k.y end
	local c = G.czas()
	if (w.okoT or 0) < c or (w.okoT or 0) > c + 9 then w.okoT, w.oko = c + g:NextNumber(1.4, 3.2), w.bt and w.bt.boss and g:NextNumber(.85, 1.1) or g:NextNumber(.4, 1.1) end
	s *= w.oko or 1
	if k.ost then s += SIEC end
	local o = clamp(e.om, -2, 2) * s * .5 -- biegnie łukiem, więc nie zgadujemy po prostej
	local u, v = e.x / e.l, e.y / e.l
	u, v = u * cos(o) - v * sin(o), u * sin(o) + v * cos(o)
	local n = min(e.l, NAJV) * s * (1 - o * o / 6)
	if n > e.wol then n = max(min(n, e.wol), G.zajete(k.x + u * n, k.y + v * n) and 0 or n) end
	return k.x + u * n, k.y + v * n
end

-- o ile klocków kotek przesunie się za s sekund: do ataków rzucanych w miejsce, np. kot.x + G.zx(w, .8)
function M.zx(w, s) return M.za(w, s) - Ra.kogo().x end
function M.zy(w, s) local _, y = M.za(w, s) return y - Ra.kogo().y end

-- to samo jako kąt w radianach: dla promieni i pocisków
function M.zar(w, s) local x, y = M.za(w, s) return math.atan2(y - w.y, x - w.x) end

-- kierunek, w którym potwór ma się ustawić do ciosu albo strzału; dx, dy = do kotka (albo do rogu, za którym się schował)
function M.cel(w, dx, dy)
	if w.omX and not (w.bt and w.bt.boss) then return G.kat(dx, dy) end
	local d = sqrt(dx * dx + dy * dy)
	local s, vp = M.S[w.stan] or M.T[w.typ], M.V[w.typ]
	if vp then
		s = (s or 0) + d / vp
		local x, y = M.za(w, min(s, .9)) s = (M.S[w.stan] or M.T[w.typ] or 0) + sqrt((x - w.x) ^ 2 + (y - w.y) ^ 2) / vp
	end
	local x, y = M.za(w, min(s or clamp(.28 + .04 * d, .32, .6), .95))
	x -= w.x y -= w.y
	if x * x + y * y < 1 then return G.kat(dx, dy) end -- kotek przebiega przez samego potwora
	return G.kat(x, y)
end

-- pogoń: biegnie na przecięcie, każdy z grupy z trochę innej strony, a za uciekającym przyspiesza
function M.gon(w, dx, dy, v)
	local k = Ra.kogo()
	if not k then return dx, dy, v end
	local X, Y = k.x - w.x, k.y - w.y
	local d, l = sqrt(X * X + Y * Y), sqrt(dx * dx + dy * dy)
	if l < .01 or d < .01 then return dx, dy, v end
	local boss = w.bt and w.bt.boss
	if w.omX and not boss then return dx, dy, v end -- właśnie omija róg
	if dx * X + dy * Y < .55 * l * d then return dx, dy, v end -- cofa się albo krąży
	if w.omX then
		local x, y = w.omX - w.x, w.omY - w.y
		if x * x + y * y > .3 then return x, y, v end
	end
	if d < 2.4 then return dx, dy, v end
	local e = bieg(k)
	if e.l > 2 then
		if d > 4.5 and e.x * X + e.y * Y > 0 then v = max(v, min(GONMAX, v * GONI)) end
		-- punkt spotkania: pierwsze miejsce na drodze kotka, do którego potwór zdąży przed nim. Bez tego goniłby go w kółko i nigdy nie dogonił
		local c = G.czas()
		if (w.spoT or 0) < c or (w.spoT or 0) > c + 1 then
			w.spoT = c + .12
			local x, y
			for i = 1, 8 do local t = i * .2 x, y = M.za(w, t) if sqrt((x - w.x) ^ 2 + (y - w.y) ^ 2) <= v * t + .8 then break end end
			w.spoX, w.spoY = x - k.x, y - k.y
		end
		dx += w.spoX dy += w.spoY
	end
	if d > 3.4 and not boss then
		w.stro_ = w.stro_ or g:NextNumber(-1, 1)
		local q = w.stro_ * min(.6, (d - 3.4) * .13)
		dx, dy = dx - dy * q, dy + dx * q
	end
	return dx, dy, v
end

-- odległość, według której potwór decyduje, czy już atakować: liczy się miejsce, w którym kotek będzie, gdy cios spadnie.
-- Kto biegnie w jego stronę, tego przywita wcześniej, a za kimś, kto właśnie ucieka, nie macha na próżno
M.W = { osilek = .7, l3mis = .85, zbroja = .7, p1skorpion = .6, l2mul = .7 } -- ile sekund trwa zamach gatunku; bez wpisu .5
local WOLNY = { stoi = true, idzie = true, leci = true }
function M.blisko(w, d)
	if not WOLNY[w.stan] or d > 16 or w.omX and not (w.bt and w.bt.boss) then return d end
	local x, y = M.za(w, M.W[w.typ] or .5)
	return sqrt((x - w.x) ^ 2 + (y - w.y) ^ 2)
end

function M.start(x)
	G, Ra = x, require(script.Parent.Razem)
	x.cel, x.za, x.zx, x.zy, x.zar = M.cel, M.za, M.zx, M.zy, M.zar
end
return M
