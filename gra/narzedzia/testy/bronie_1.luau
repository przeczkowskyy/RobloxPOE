-- każda broń z żywiołem bije w grupę przeciwników: ile ciosów na sekundę, ile obrażeń komu (P = przód, D = dalej z przodu, B = bok, T = tył, X = daleko), obrazki zamachu i trafienia
local LISTA = { { "mieczm" }, { "mieczk", "frost" }, { "mieczs", "frost" }, { "mieczg", "pyro" }, { "dlugic", "thunder" }, { "dlugik", "thunder" }, { "dlugit" }, { "dlugih", "pyro" }, { "dlugip", "frost" } }
local OX, OY = 14.14, -15.56
local function wrogi(r)
	table.clear(wrogowie)
	-- kierunek ciosu to prawo i lekko w dół ekranu
	for n, q in { P = { 2.1, 0 }, D = { 4.6, .3 }, B = { .3, 2.4 }, T = { -2.4, 0 }, X = { 9, 0 } } do
		local a = math.rad(r) local dx, dy = math.sin(a), -math.cos(a)
		table.insert(wrogowie, { typ = "golem", k = 1, n_ = n, x = OX + dx * q[1] - dy * q[2], y = OY + dy * q[1] + dx * q[2], dx = OX, dy = OY, hp = 1e6, mhp = 1e6, r = 1.1, rot = 45, stan = "stoi", t = 0, bl = 0, kx = 0, ky = 0, z = 0, pasek = 0, faza = 0 })
	end
	for _, w in wrogowie do w.x0, w.y0 = w.x, w.y end
end
kot.awans = 9 kot.lvl, Po.lvl = 12, 12
for _, l in LISTA do
	local it = Rz.nowy(l[1], 1) if l[2] then Rz.wersja(it, l[2]) end
	Po.eq.bron1, Po.eq.bron2 = it, nil Po.licz() kot.hp, kot.mp = kot.mhp, kot.mmp
	wrogi(70) kot.x, kot.y, kot.camx, kot.rot, kot.rotp, kot.anim, kot.t = OX, OY, nil, 70, 70, "stoi", 0 kot.vx, kot.vy, kot.kx, kot.ky = 0, 0, 0, 0
	local n, by, zd = 0, 9, 0
	local C = K.CIOSY[S.cios or 1]
	for i = 1, 120 do
		for _, w in wrogowie do w.x, w.y, w.kx, w.ky, w.stan, w.t = w.x0, w.y0, 0, 0, "stoi", 0 end
		kot.x, kot.y, kot.hp, stopklatka = OX, OY, kot.mhp, 0
		local w = wrogowie[1] for _, q in wrogowie do if q.n_ == "P" then w = q end end
		mysz.jest = false kot.rot = 70
		atakuj() if kot.anim == "tnie" then kot.cel = 70 end
		czasu(1 / 60)
		if kot.anim == "tnie" then
			if kot.t < by then n += 1 end by = kot.t
			if n == 2 and (zd == 0 and kot.t > C.z * .7 or zd == 1 and kot.t > C.s or zd == 2 and kot.t > C.t * .8) then zd += 1 przy({ x = OX + .8, y = OY }, 260, 210) end
		else by = 9 end
	end
	while zd < 3 do zd += 1 przy({ x = OX + .8, y = OY }, 260, 210) end
	dane_ ..= `\n{Rz.nazwa and Rz.nazwa(it) or it.d.n} {l[2] or ""}: {("%.2f"):format(n / 2)}/s atak {floor(S.amin)}-{floor(S.amax)} wz {floor(S.wz.ogien)}/{floor(S.wz.zimno)}/{floor(S.wz.blysk)}`
	table.sort(wrogowie, function(a, b) return a.n_ < b.n_ end)
	for _, w in wrogowie do dane_ ..= ` {w.n_}{floor((1e6 - w.hp) / 2)}` end
end
return gotowe(3)
