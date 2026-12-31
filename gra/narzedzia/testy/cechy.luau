-- okno postaci: każda grupa cech po kliknięciu naprawdę się rozwija i zwija (zmienia się obraz, a nie tylko dane), a okno nie ucieka spod myszy
local PAN = Pa.PAN_() local p = PAN.postac
kot.lvl, Po.lvl = 2, 2 Po.kupuj(Po.KLASA[3]) Po.licz()
kot.hp, kot.mp, kot.os = Po.S.mhp, Po.S.mmp, Po.S.mos -- pełne serca: nic innego nie odświeża okna
Pa.przelacz("postac") czasu(1)
local bledy, x0, y0 = 0, p.x, p.y
local function zle(...) bledy += 1 print("ZLE", ...) end
-- barwa belki każdej grupy na obrazie: otwarta ma inną niż zwinięta, a po rozwinięciu wszystkie niższe są gdzie indziej
local function belka(s) return buffer.readu32(O.bufor(), ((p.y + s.y + s.h // 2) * O.FW + p.x + s.x + 5) * 4) end
local function belki() local l = {} for _, s in p.st do if s.typ == "grupa" then l[s.id] = belka(s) end end return l end
local zwin = belki()[1]
local function sprawdz(co) local l = belki() for i, b in l do if (b == zwin) == (table.find(p.otwG, i) ~= nil) then zle("obraz nie pasuje do danych", co, "grupa", i) end end end
local function klik(i)
	for _, s in p.st do if s.typ == "grupa" and s.id == i then
		_mx, _my = p.x + s.x + 60, p.y + s.y + 8
		Pa.wcisk(_mx, _my, false) czasu(.05) Pa.pusc(_mx, _my) _mx, _my = 2, O.FH - 2 czasu(.2) return
	end end
end
for i = 1, 5 do
	klik(i)
	if not table.find(p.otwG, i) then zle("nie otwarta", i) end
	sprawdz("po otwarciu " .. i)
	if p.x ~= x0 or p.y ~= y0 then zle("okno odskoczylo", i, p.x, p.y) end
	if p.y + p.h > O.FH then zle("okno za dlugie", i) end
	kl(0, 0, O.FW, O.FH)
end
for i = 1, 5 do if table.find(p.otwG, i) then klik(i) if table.find(p.otwG, i) then zle("nie zwija sie", i) end sprawdz("po zwinieciu " .. i) end end
kl(0, 0, O.FW, O.FH)
print("BLEDY", bledy, "ekran", O.FW, O.FH)
return gotowe(2)
