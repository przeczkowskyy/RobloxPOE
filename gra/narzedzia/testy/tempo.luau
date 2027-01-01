-- tempo gry: z którym poziomem wychodzi się z każdej mapy i ile z niej łupów. Trzech graczy: dokładny (wszystko), zwykły (85% potworów), biegnący (55%, bez zadań)
-- MAPY = lista map albo nic = po jednej trzeciej z każdej strefy; liczby potworów pochodzą z prawdziwych map
local Ka_, El_, Rz_, Las_ = require(X.Kampania), require(X.Elity), require(X.Rzeczy), require(X.Las)
local w = {}
local mapy = { "kanal1", "kanal2", "kanal3", "zlom1", "zlom2", "zlom3", "muzeum1", "muzeum2", "muzeum3", table.unpack(Las_.N) }
-- sam rachunek poziomów
local GR = { { "dokladny", 1, 1, .06, 1.15 }, { "zwykly", .85, 1, 0, 1 }, { "biegnacy", .55, 0, 0, 1 } }
local STR = { kanal1 = 1 } for i, n in mapy do if i == 9 or i > 9 and (i - 9) % 15 == 0 then STR[n] = i == 9 and 1 or (i - 9) // 15 + 1 end end
for _, q in GR do
	local lv, xp, t = 1, 0, {}
	local function daj_(v) xp += v while xp >= Ka_.potrzeba(lv) do xp -= Ka_.potrzeba(lv) lv += 1 end end
	for i, n in mapy do
		local p = Ka_.POZ[n]
		for _ = 1, 20 do daj_(p.bud * .6 / .85 * q[2] * q[5] / 20 * Ka_.tempo(n, lv)) end
		daj_(p.bud * .25 * Ka_.tempo(n, lv)) daj_(Ka_.expZad(n) * q[3]) daj_(p.bud * q[4])
		if STR[n] then table.insert(t, `{n} {lv}`) local cel = Ka_.CEL[STR[n]] if n ~= "kanal1" and q[1] == "zwykly" and math.abs(lv - cel) > 1 then table.insert(w, `ZLE {n}: poziom {lv}, mialo byc {cel}`) end end
	end
	table.insert(w, q[1] .. ": " .. table.concat(t, ", "))
end
-- łup z prawdziwych map: wartości oczekiwane przy pokonaniu wszystkich
trybProbny()
local wyb = WS:GetAttribute("Mapy") or "kanal1 kanal2 zlom1 muzeum2 las1p1 las5 pus3p1 sre3 azt5p1 pie5"
for n in wyb:gmatch("%S+") do
	przenies(n) Mi.wszedl() _szyb = true czasu(.3) _szyb = false
	local ile, rz, wl, tom, xp, el = 0, 0, 0, 0, 0, 0
	local function wlo(k) local s = 0 for _ = 1, 300 do s += #Rz_.losWlo(k, 0) end return s / 300 end
	local W = { wlo(1), wlo(2), [6] = wlo(6) }
	for _, v in wrogowie do if v.bt and v.hp > 0 then
		local h = v.bt.hoj or 1
		ile += 1 xp += (Ka_.exp(v, Ka_.POZ[n].lv) or 0) * (v.el and El_.EXP[v.el.rz] or 1)
		if h >= 1 then
			rz += h > 5 and 2 or h > 4 and 1 or h > 1 and Rz_.SZ.silny or Rz_.SZ.slaby
			wl += h >= 5 and W[6] or h >= 2 and W[2] or W[1]
			tom += h > 5 and 1 or h > 4 and .5 or h > 1 and Rz_.SZ.tomS or Rz_.SZ.tomL
		end
		if v.bt.stoi then rz += 1 end
		if v.el then for _ = 1, 200 do for _, it in El_.lup(v) do if it.d.wlo or it.ile then wl += 1 / 200 elseif it.tom then tom += 1 / 200 else rz += 1 / 200 end end end el += 1 end
	end end
	table.insert(w, ("%s: wrogow %d (dowodcow %d), rzeczy %.1f, wloczek %.1f, tomow %.1f, exp %d z %d"):format(n, ile, el, rz, wl, tom, xp, Ka_.POZ[n].bud))
end
dane_ = table.concat(w, "\n")
kl(0, 0, O.FW, O.FH) return gotowe(1)
