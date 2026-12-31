-- obrazki: łuki w czterech kierunkach (napięte i tuż po strzale) i pocisk każdego kostura w locie, z żywiołem i z kilkoma ulepszeniami
local OX, OY = 14.14, -15.56
table.clear(Mi.OB.proba)
kot.awans = 9 kot.lvl, Po.lvl = 12, 12
local function wrog(kat)
	table.clear(wrogowie)
	local dx, dy = kier(kat)
	table.insert(wrogowie, { typ = "krolik", k = 1, x = OX + dx * 5.4, y = OY + dy * 5.4, x0 = OX + dx * 5.4, y0 = OY + dy * 5.4, dx = OX, dy = OY, hp = 1e5, mhp = 1e5, r = .7, rot = 45, stan = "stoi", t = 0, bl = 0, kx = 0, ky = 0, z = 0, pasek = 0, faza = 0 })
end
local function zdj(kat, w, h) local dx, dy = kier(kat) local X_, Y_ = ekran(OX + dx * 2.4, OY + dy * 2.4) kl(X_ - O.cx - w // 2, Y_ - O.cy - h // 2 - 14, w, h) end
local function strzel(it, druga, kat, kiedy, w, h)
	Po.eq.bron1, Po.eq.bron2 = it, druga and Rz.nowy(druga) or nil Po.licz() wrog(kat) table.clear(liczby) table.clear(kregi)
	kot.x, kot.y, kot.camx, kot.rot, kot.rotp, kot.anim, kot.t, kot.cel = OX, OY, nil, kat, kat, "stoi", 0, kat kot.vx, kot.vy, kot.kx, kot.ky = 0, 0, 0, 0
	local st, nr = 0, 1
	for i = 1, 90 do
		for _, q in wrogowie do q.x, q.y, q.kx, q.ky, q.stan, q.t = q.x0, q.y0, 0, 0, "stoi", 0 end
		kot.x, kot.y, kot.hp, kot.mp, stopklatka, mysz.jest = OX, OY, kot.mhp, kot.mmp, 0, false
		if i > 6 then kot.cel = kat atakuj() end
		czasu(1 / 60)
		if kot.anim ~= "stoi" and kot.anim ~= "idzie" then st += 1 end
		if st >= kiedy[nr] then zdj(kat, w, h) nr += 1 if nr > #kiedy then return end end
	end
	dane_ ..= " BRAK " .. it.id
end
for _, id in { "luk", "lukh", "lukk", "luks" } do for _, kat in { 90, 0, 225, 315 } do strzel(Rz.nowy(id), "kolczan", kat, { 8, 16 }, 150, 124) end end
for _, l in { { "rozdzka" }, { "rozdzka", "pyro" }, { "rozdzkag" }, { "rozdzkae" }, { "rozdzkaf" }, { "rozdzkaz" }, { "rozdzkap" }, { "rozdzkap", "frost" } } do
	local it = Rz.nowy(l[1]) if l[2] then Rz.wersja(it, l[2]) end
	for _, kat in { 90, 250 } do strzel(it, nil, kat, { 12, 17 }, 150, 124) end
end
return gotowe(8)
