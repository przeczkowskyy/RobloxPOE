-- pasek u góry: każdy rodzaj przeciwnika, pokonany i przebicie odporności
kot.awans = 9 czas = 20
for _ = 1, 3 do _krok(1 / 60) end
local W0 = min(O.FW, 720) local X0 = (O.FW - W0) // 2 local wid = {}
local function pokaz(w, ile)
	local hp = w.hp
	Ce.trafiony(w, w.mhp * min(1, ile + .15), czas) w.hp = w.mhp * ile
	for _ = 1, 16 do Ce.trafiony(w, w.hp, czas) _krok(1 / 60) end
	kl(X0, 0, W0, 132) w.hp = hp
	czas += 9 for _ = 1, 3 do _krok(1 / 60) end
end
local l = {}
for _, w in wrogowie do local k = w.typ .. tostring(w.zyw) .. (w.k > 1 and "D" or "") if not wid[k] then wid[k] = true table.insert(l, w) end end
for _, w in l do w.x, w.y = P(-60, 60) end
for i, w in l do pokaz(w, ({ .8, .55, .3, .62, .45, .9, .7 })[i] or .5) end
Po.S.prz, Po.S.prza = 12, 25 S.prz, S.prza = 12, 25 pokaz(l[2], .5) S.prz, S.prza = 0, 0
do local w = l[3] Ce.trafiony(w, w.mhp * .2, czas) w.hp = 0 for _ = 1, 12 do _krok(1 / 60) end kl(X0, 0, W0, 132) end
return gotowe(O.FW > 900 and 2 or 2)
