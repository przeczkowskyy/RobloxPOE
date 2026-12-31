-- drabina w zaułku: klik w nią, wspinanie, dach treningowy, powrót i zejście; do tego kąt Dziadka
Ka.st.lek = 2 kot.awans = 9 if Ty.jest() then Ty.klawisz() end czasu(1)
local function sr(x, y, z) local X, Y = ekran(x, y) return X - O.cx, Y - O.cy - z * R.KZ end
local function gdzie() dane_ ..= ` {O.gdzie}({kot.x//.1/10},{kot.y//.1/10},{kot.zz//.1/10})` end
kot.x, kot.y, kot.camx = 11, -1, nil czasu(.6) gdzie() kl(0,0,O.FW,O.FH)
local x, y = sr(8.45, 3.05, 3) dane_ ..= ` klik {tostring(Mi.wcisk(x, y, 1))}`
czasu(.9) gdzie() kl(0,0,O.FW,O.FH) czasu(.5) gdzie() kl(0,0,O.FW,O.FH) czasu(1.6) gdzie() kl(0,0,O.FW,O.FH)
Mi.podroz("zaulek") for i = 1, 4 do czasu(.25) end gdzie() czasu(.2) gdzie() kl(0,0,O.FW,O.FH) czasu(1.4) gdzie() kl(0,0,O.FW,O.FH)
-- czy kotek po zejściu może iść i czy dojdzie do Dziadka
local T0 = os.clock()
Lu.dojdz({ x = 24.6, y = -16.6, zas = .9, gdy = function() dane_ ..= " DOSZEDL" end }) for i = 1, 35 do czasu(.2) if os.clock() - T0 > 20 then dane_ ..= " ZA WOLNO" break end end gdzie() kl(0,0,O.FW,O.FH)
return gotowe(2)
