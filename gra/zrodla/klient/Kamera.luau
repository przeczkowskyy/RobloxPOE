--!native
--!optimize 2
-- Kamera w krainach: przy krańcu polany odsuwa się od ściany w stronę odkrytego terenu, żeby na ekranie była mapa, a nie pustka za nią.
-- Patrzy, gdzie dookoła kotka leży odkryta ziemia, i przesuwa środek obrazu w jej stronę; kotek zawsze zostaje z zapasem w kadrze.
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local max, abs, exp = math.max, math.abs, math.exp
local Km = {}
local SILA, NAJX, NAJY = 1.1, .22, .2 -- jak mocno idzie za terenem i o jaką część ekranu najwyżej
local ZX, ZY = .72, .8 -- jak daleko od kotka patrzy (część ekranu)
local tx, ty, ox, oy, t, gdzie = 0, 0, 0, 0, 0, nil
-- kx, ky = kotek w pikselach planszy; oddaje przesunięcie środka obrazu
function Km.odsun(kx, ky, dt)
	local m = O.mgla[O.gdzie]
	if not m then ox, oy, gdzie = 0, 0, nil return 0, 0 end
	t -= dt
	if t <= 0 or gdzie ~= O.gdzie then
		t = .12
		local b, zx, zy = m.bok, O.FW * ZX, O.FH * ZY
		local x0, y0 = b / 2 - m.kol * b / 2, m.wier * b / 2 - b / 2
		local s, sx, sy = 0, 0, 0
		-- liczy się przede wszystkim komnata, w której stoi kotek; sąsiednie tylko trochę
		local pok = require(script.Parent.Kampania).pok(O.gdzie)
		local nr = pok and pok.nr
		local X, Y = (kx - O.MW / 2) / R.KX, (O.MH / 2 - ky) / R.KY
		local tu = nr and nr[math.floor((m.wier * b / 2 - (X + Y) / 2) / b) * 1000 + math.floor(((X - Y) / 2 + m.kol * b / 2) / b)]
		for q in m.odk do
			local x, y = x0 + q % 1000 * b, y0 - q // 1000 * b
			local dx, dy = O.MW / 2 + (x + y) * R.KX - kx, O.MH / 2 - (y - x) * R.KY - ky
			local w = max(0, 1 - abs(dx) / zx) * max(0, 1 - abs(dy) / zy) * (nr and nr[q] ~= tu and .2 or 1)
			s += w sx += dx * w sy += dy * w
		end
		tx, ty = 0, 0
		if s > 0 then tx, ty = math.clamp(sx / s * SILA, -O.FW * NAJX, O.FW * NAJX), math.clamp(sy / s * SILA, -O.FH * NAJY, O.FH * NAJY) end
	end
	if gdzie ~= O.gdzie then gdzie, ox, oy = O.gdzie, tx, ty end
	local e = 1 - exp(-2.4 * dt)
	ox += (tx - ox) * e oy += (ty - oy) * e
	return ox, oy
end
return Km
