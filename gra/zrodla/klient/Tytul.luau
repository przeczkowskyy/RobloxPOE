--!native
--!optimize 2
-- Ekran startowy: żywy zaułek w tle, logo i dwa przyciski. Reszta interfejsu pojawia się dopiero po PLAY.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local floor, max, min, sin = math.floor, math.max, math.min, math.sin
local c = O.c
local INK, PAP = R.INK, R.PAP
local Ty = { G = nil }
local st = nil -- { t, kon }: jak długo widać tytuł i od kiedy znika
function Ty.wlacz(x) Ty.G = x st = { t = 0 } end
function Ty.jest() return st ~= nil end
local PRZ = {}
local function uloz()
	local tel = O.FH < 515
	local w, h = tel and 200 or 260, tel and 44 or 54
	local y = floor(O.FH * (tel and .6 or .62))
	PRZ = { { id = "graj", t = Ty.G.nowy() and "PLAY" or "CONTINUE", k = tel and 4 or 5, kol = PAL.ziel, x = (O.FW - w) // 2, y = y, w = w, h = h }, { id = "ust", t = "SETTINGS", k = 3, kol = PAL.niebc, x = (O.FW - w + 60) // 2, y = y + h + 10, w = w - 60, h = tel and 34 or 40 } }
end
local function koniec(co) if st.kon then return end st.kon, st.co = st.t, co Ty.G.dzwiek("wezel") Ty.G.dzwiek("poziom", .35, 1.2) end
function Ty.klawisz() if st and st.t > .4 then koniec("graj") end end
function Ty.wcisk(x, y)
	if not st then return false end
	uloz()
	for _, b in PRZ do if x >= b.x - 4 and x < b.x + b.w + 4 and y >= b.y - 4 and y < b.y + b.h + 4 then koniec(b.id) end end
	return true
end
-- kamera leniwie krąży nad zaułkiem
function Ty.kamera(czas) if not st then return 0, 0 end local s = 1 - min(1, st.kon and (st.t - st.kon) / .5 or 0) return sin(czas * .22) * 70 * s, (sin(czas * .17) * 26 - 30) * s end
function Ty.rysuj(dt, czas, mx, my)
	st.t += dt
	uloz()
	local e = 1 - (1 - min(1, st.t / .7)) ^ 3
	local z = st.kon and min(1, (st.t - st.kon) / .45) or 0
	local L = O.logo(O.FH < 515 and 2 or 1)
	local ly = floor(O.FH * (O.FH < 515 and .29 or .3)) - floor((1 - e) * 200) - floor(z * z * O.FH * .7) + floor(sin(czas * 1.6) * 3)
	O.ikonaSr(L, O.FW // 2, ly)
	for i, b in PRZ do
		local y = b.y + floor((1 - min(1, max(0, st.t - .25 - i * .1) / .4)) ^ 3 * 260) + floor(z * z * 300)
		local nad = mx and mx >= b.x and mx < b.x + b.w and my >= b.y and my < b.y + b.h
		local f = R.farba(b.kol)
		O.zPamieci("tyt" .. i, `{b.t}{nad}{b.w}`, b.w, b.h, b.x, y - (nad and 2 or 0), function()
			O.owal(0, 0, b.w, b.h, 7, PAP) O.owal(2, 2, b.w - 4, b.h - 4, 7, INK)
			O.owal(5, 5, b.w - 10, b.h - 10, 5, function(_, r) return r < 3 and f[1] or r > b.h - 19 and f[4] or f[2] end)
			O.napisSr(b.t, b.w // 2, b.h // 2 - 2, nad and c(PAL.zloto) or PAP, b.k)
		end)
	end
	if st.t > 1 and z == 0 then O.napisSr("FIGHT. LOOT. GET THE GREAT YARN BACK.", O.FW // 2, PRZ[2].y + PRZ[2].h + 24, PAP, 2) end
	if z >= 1 then local co = st.co st = nil Ty.G.start(co) end
end
return Ty
