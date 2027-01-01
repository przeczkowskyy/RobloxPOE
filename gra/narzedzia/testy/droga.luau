-- zwykły gracz w opublikowanej grze (WYDANA=1, bez trybu próbnego): każda strefa jest zamknięta, dopóki nie padnie boss poprzedniej, a potem da się wejść do jej bazy i pierwszej krainy
local Sf, Las = require(X.Strefy), require(X.Las) local zle = 0
local function spr(co, ok, ile) if not ok then zle += 1 print("ZLE " .. co, ile or "") end end
spr("nie jest to wersja opublikowana", not game:GetService("RunService"):IsStudio()) spr("liczba stref", #Sf.L == 6, #Sf.L)
Ka.st.sam, Ka.st.lek, Ka.st.wszedl = true, 2, true _szyb = true
spr("las na starcie", Ka.zamek("oboz") ~= nil)
Ka.st.krol, Ka.st.magnus, Ka.st.trex, Ka.st.naj, Ka.st.zlo, Ka.st.muz = 1, 1, 1, 3, 3, 3
for z = 2, #Sf.L do
	local q = Sf.L[z]
	if z > 2 then spr(q.n .. " otwarta za wcześnie", Ka.zamek(q.baza) ~= nil) Ka.st[Las.L[Sf.L[z - 1].kraje[5]].BOSS] = 1 end
	while kot.lvl < Ka.CEL[z - 1] do kot.exp = math.max(kot.exp, potrzeba()) awans() end
	Po.licz() kot.hp = kot.mhp
	local p1 = Sf.poziomy(q.kraje[1])[1]
	for _, n in { q.baza, p1 } do
		spr(n .. " zamknięta", Ka.zamek(n) == nil, Ka.zamek(n))
		przenies(n) Mi.wszedl() czasu(1.5)
		spr(n .. " kotek nie tam", O.gdzie == n, O.gdzie) spr(n .. " kotek w ścianie", not zajete(kot.x, kot.y))
		_szyb = false czasu(.1) kl(nil, nil, 1388, 690) _szyb = true
	end
	spr(p1 .. " bez potworów", #wrogowie > 3, #wrogowie)
end
dane_ ..= " ZLE " .. zle
return gotowe(2)
