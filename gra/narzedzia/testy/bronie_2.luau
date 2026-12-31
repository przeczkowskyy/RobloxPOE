-- obrazki: jak kotek trzyma bronie i to, co ma w drugiej łapie, jak bierze zamach i jak trafia; drugie = wersja, trzecie = druga łapa
local LISTA = { { "mieczm" }, { "mieczk", nil, "mieczg" }, { "mieczg", "frost", "tarczadm" }, { "miecz", nil, "tarczazw" }, { "mieczl", nil, "tarczazk" }, { "dlugih" }, { "dlugih", "thunder" }, { "dlugic" }, { "dlugic", "pyro" }, { "dlugit" }, { "lukh", "thunder", "kolczan" }, { "luks", nil, "kolczanf" }, { "luks", "frost" }, { "luka", nil, "kolczank" }, { "luka", "frost" }, { "rozdzka", nil, "fokus" }, { "rozdzkag", nil, "fokusk" }, { "rozdzkae", nil, "fokusl" }, { "rozdzkaf", nil, "tarczads" }, { "rozdzkaz" }, { "rozdzkap", nil, "fokusc" } }
local OX, OY = 14.14, -15.56
table.clear(Mi.OB.proba) -- drogowskaz zasłaniałby kotka
kot.awans = 9 kot.lvl, Po.lvl = 12, 12
local function wrogi()
	table.clear(wrogowie)
	for _, q in { { 3.2, .2 }, { 3.6, 2.2 } } do
		table.insert(wrogowie, { typ = "krolik", k = 1, x = OX + q[1], y = OY + q[2], x0 = OX + q[1], y0 = OY + q[2], dx = OX, dy = OY, hp = 900, mhp = 900, r = .7, rot = 45, stan = "stoi", t = 0, bl = 0, kx = 0, ky = 0, z = 0, pasek = 0, faza = 0 })
	end
end
local function zdj() local X_, Y_ = ekran(OX + 1, OY) kl(X_ - O.cx - 65, Y_ - O.cy - 78, 130, 110) end
for _, l in LISTA do
	local it = Rz.nowy(l[1], 1) if l[2] then Rz.wersja(it, l[2]) else it.wers = nil end
	Po.eq.bron1, Po.eq.bron2 = it, l[3] and Rz.nowy(l[3]) or nil Po.licz() wrogi() table.clear(liczby) table.clear(kregi)
	kot.x, kot.y, kot.camx, kot.rot, kot.rotp, kot.anim, kot.t, kot.cel = OX, OY, nil, 80, 80, "stoi", 0, 80 kot.vx, kot.vy, kot.kx, kot.ky = 0, 0, 0, 0
	local zd, st, C = 0, 0, K.CIOSY[S.cios or 1]
	for i = 1, 110 do
		for _, w in wrogowie do w.x, w.y, w.kx, w.ky, w.stan, w.t = w.x0, w.y0, 0, 0, "stoi", 0 end
		kot.x, kot.y, kot.hp, kot.mp, stopklatka = OX, OY, kot.mhp, kot.mmp, 0
		mysz.jest = false
		if i > 22 then atakuj() end
		if i < 22 then kot.rot, kot.cel = 60, 60 end
		czasu(1 / 60)
		if i == 20 then zdj() end
		if kot.anim ~= "stoi" and kot.anim ~= "idzie" then st += 1 end
		if S.typ == "miecz" then
			if zd == 0 and st > 0 and kot.t > C.z * .8 then zd = 1 zdj() elseif zd == 1 and kot.t > C.s then zd = 2 zdj() elseif zd == 2 and kot.t > C.t * .8 then zd = 3 zdj() break end
		else if zd == 0 and st == 6 then zd = 1 zdj() elseif zd == 1 and st == 15 then zd = 2 zdj() elseif zd == 2 and st == 24 then zd = 3 zdj() break end end
	end
	while zd < 3 do zd += 1 dane_ ..= " BRAK " .. l[1] zdj() end
end
return gotowe(8)
