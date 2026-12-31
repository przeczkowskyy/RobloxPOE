-- skróty ekipy studia w ustawieniach: po kolei każda kraina lasu jednym kliknięciem w przycisk, z kotkiem gotowym do walki
Us.tester = true
local PAN = Pa.PAN_()
local w = {}
local function okno() Pa.otworz("ust") czasu(.4) end
local function klik(id)
	local p = PAN.ust
	for _, s in p.st do if s.typ == "skok" and s.id == id then local x, y = p.x + s.x + s.w // 2, p.y + s.y + s.h // 2 Pa.wcisk(x, y) czasu(.05) Pa.pusc(x, y) return end end
	table.insert(w, "BRAK przycisku " .. id)
end
okno() kl(0, 0, O.FW, O.FH)
for _, n in { "las1", "las2", "las3", "las4", "las5", "oboz" } do
	okno() klik(n) czasu(2.5)
	local q = 0 for _ in Po.kup do q += 1 end
	table.insert(w, `{n}:{O.gdzie == n and "ok" or "BLAD " .. O.gdzie} lv{kot.lvl} heksy{q} um{Um.wSlocie(4) or "BRAK"} hp{kot.hp // 1}/{kot.mhp} wrogow{#wrogowie}`)
	if n == "las3" then okno() kl(0, 0, O.FW, O.FH) klik("las3") czasu(1) if O.gdzie ~= "las3" then table.insert(w, "BLAD szary przycisk przenosi") end Pa.zamknijWszystko() end
end
dane_ = table.concat(w, " | ") .. (Ko.zapis and " BLAD zapis wlaczony" or " zapis wylaczony")
return gotowe(1)
