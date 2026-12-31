-- krwawienie i wybuch: rany nad przeciwnikiem, ile obrażeń oddają; kula z armatki rani tych obok; sklep i kartony z nowymi rzeczami
local PAN = Pa.PAN_()
local OX, OY = 14.14, -15.56
kot.awans = 9 kot.lvl, Po.lvl = 12, 12 kot.zl = 9000
table.clear(Mi.OB.proba)
local function wrogi()
	table.clear(wrogowie)
	for _, q in { { 3.4, 0 }, { 4.6, 1.6 }, { 9, 0 } } do table.insert(wrogowie, { typ = "krolik", k = 1, x = OX + q[1], y = OY + q[2], x0 = OX + q[1], y0 = OY + q[2], dx = OX, dy = OY, hp = 1e5, mhp = 1e5, r = .7, rot = 45, stan = "stoi", t = 0, bl = 0, kx = 0, ky = 0, z = 0, pasek = 0, faza = 0 }) end
end
local function bij(id, druga, set, ile)
	Po.eq.bron1, Po.eq.bron2 = Rz.nowy(id), druga and Rz.nowy(druga) or nil Po.licz() for k, v in set do S[k] = v end
	wrogi() kot.x, kot.y, kot.camx, kot.rot, kot.rotp, kot.anim, kot.t, kot.cel = OX, OY, nil, 90, 90, "stoi", 0, 90
	for i = 1, ile do
		for _, w in wrogowie do w.x, w.y, w.kx, w.ky, w.stan, w.t = w.x0, w.y0, 0, 0, "stoi", 0 end
		kot.x, kot.y, kot.hp, kot.mp, stopklatka, mysz.jest = OX, OY, kot.mhp, kot.mmp, 0, false
		atakuj() czasu(1 / 60)
	end
	dane_ ..= `\n{id}:` for i, w in wrogowie do dane_ ..= ` {floor(1e5 - w.hp)}{w.kr and "k" .. #w.kr.l or ""}{w.og and " ogień " .. #w.og.l or ""}{w.bk and " prąd " .. w.bk or ""}` end
	local X_, Y_ = ekran(OX + 2.5, OY) kl(X_ - O.cx - 130, Y_ - O.cy - 110, 260, 180)
end
bij("dlugit", nil, { krwaw = 0, kryt = 0 }, 150) bij("dlugit", nil, { krwaw = 100, kryt = 0 }, 150)
bij("luka", "kolczank", { krwaw = 0, kryt = 0, wybt = 50 }, 150) bij("luks", "kolczan", { krwaw = 100, kryt = 0 }, 60)
bij("rozdzkae", "fokusl", { kryt = 0 }, 60) bij("rozdzkaf", nil, { kryt = 0 }, 90)
return gotowe(3)
