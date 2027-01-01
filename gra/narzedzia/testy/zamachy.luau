-- barwa zamachu każdej broni do walki z bliska: po kolei miecze, długie, wersje z żywiołem; potem sprawdza, że lód jest niebieski, a zwykły miecz szary
local L = { { "miecz" }, { "mieczm" }, { "mieczl" }, { "mieczk" }, { "mieczs" }, { "mieczg" }, { "dlugi" }, { "dlugik" }, { "dlugic" }, { "dlugit" }, { "xmiecz1" }, { "xmiecz2" }, { "xdlugi2" }, { "miecz", "frost" }, { "dlugi", "pyro" }, { "miecz", "thunder" } }
local OX, OY = 14.14, -15.56
table.clear(wrogowie) kot.awans = 9 kot.lvl, Po.lvl = 12, 12
local zle = {}
for _, l in L do
	local it = Rz.nowy(l[1]) if l[2] then Rz.wersja(it, l[2]) end
	Po.eq.bron1, Po.eq.bron2 = it, nil Po.licz() kot.hp = kot.mhp
	kot.x, kot.y, kot.rot, kot.rotp, kot.anim, kot.t, kot.camx = OX, OY, 70, 70, "stoi", 0, nil
	czasu(.4) mysz.jest = false kot.rot = 70 atakuj() kot.cel = 70
	local C = K.CIOSY[S.cios or 1]
	for _ = 1, 40 do czasu(1 / 60) if kot.t > C.s - .005 then break end end
	przy({ x = OX, y = OY }, 220, 170)
	dane_ ..= l[1] .. (l[2] or "") .. "=" .. S.smuga .. " "
	local ma = ({ frost = "zimno", pyro = "ogien", thunder = "blysk" })[l[2]] or l[1] == "miecz" and "zwykle"
	if ma and S.smuga ~= ma then table.insert(zle, l[1]) end
end
dane_ ..= " ZLE " .. #zle .. table.concat(zle, " ")
return gotowe(4)
