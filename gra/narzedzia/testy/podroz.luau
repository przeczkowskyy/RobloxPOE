-- podróż: zaułek -> kraina testowa -> zaułek -> kraina testowa
kot.awans = 9 czasu(.6)
local function ile() local n=0 for _ in wrogowie do n+=1 end return n end
dane_ ..= ` {O.gdzie} w{ile()}`
Mi.podroz("proba") for i=1,2 do czasu(.2) end kl(0,0,O.FW,O.FH) czasu(.35) kl(0,0,O.FW,O.FH) czasu(1.2) kl(0,0,O.FW,O.FH)
dane_ ..= ` {O.gdzie} w{ile()} ({kot.x//.1/10},{kot.y//.1/10})`
if wrogowie[1] then wrogowie[1].hp = 1 end
local a = ile() if #wrogowie > 0 then table.remove(wrogowie, #wrogowie) end
local function sr(x, y, z) local X, Y = ekran(x, y) return X - O.cx, Y - O.cy - z * R.KZ end
local x,y=sr(10.6,-17.4,1.5) dane_ ..= ` klik {tostring(Mi.wcisk(x,y,1))}` czasu(3.2) dane_ ..= ` {O.gdzie} w{ile()} ({kot.x//.1/10},{kot.y//.1/10})` kl(0,0,O.FW,O.FH)
Mi.podroz("proba") czasu(1.5) dane_ ..= ` {O.gdzie} w{ile()} przed{a}`
return gotowe(2)
