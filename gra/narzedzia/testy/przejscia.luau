-- czy po każdej ścieżce losowych krain da się przejść: litery grup, rzeczy i woda na środku drogi, checkpointy, ołtarz za ości. STREFA = las, pus, sre, azt, pie (albo nic = po jednym poziomie)
local Lo, Sl, Las = require(X.Losuj), require(X.Skladak), require(X.Las)
local STR, ZIA = WS:GetAttribute("Strefa") or "", tonumber(WS:GetAttribute("Ziaren") or 1)
local w, ile = {}, 0
local function zle(t) table.insert(w, t) end
for _, n in Las.N do
	if not Lo.jest(n) or STR ~= "" and n:sub(1, 3) ~= STR or STR == "" and not n:find("1p1") then continue end
	for l in Lo.KR[n].gr do if Lo.ZAJETE:find(l, 1, true) then zle(`{n} litera {l}`) end if not (Las.L[n].KTO or {})[l] then zle(`{n} brak grupy {l}`) end end
	for zi = 1, ZIA do
		local z = Sl.zacznij(n, zi * 7 + 3) Sl.rob(z)
		local u, k, zat, waskie, prob = z.w.u, z.w.kolizje, 0, 0, 0
		ile += 1
		local function wol(x, y) local i, j = math.floor((x + 85) * 2), math.floor((y + 85) * 2) return buffer.readu8(k, j * 340 + i) == 0 end
		for _, l in u.szlak do for i = 1, #l - 1 do
			local x0, y0, x1, y1 = l[i][1] * 4 + 2 - u.kol * 2, u.wier * 2 - l[i][2] * 4 - 2, l[i + 1][1] * 4 + 2 - u.kol * 2, u.wier * 2 - l[i + 1][2] * 4 - 2
			local d = math.sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2)
			for s = 0, d, .5 do
				local x, y = x0 + (x1 - x0) * s / d, y0 + (y1 - y0) * s / d
				prob += 1
				if not wol(x, y) then zat += 1
				else local sz = 0 for q = -1, 1, 2 do for r = .5, 3, .5 do if wol(x - (y1 - y0) / d * r * q, y + (x1 - x0) / d * r * q) then sz += .5 else break end end end if sz < 2 then waskie += 1 end end
			end
		end end
		local jez = 0 for _, s in u.sale do if s.jez then jez += 1 end end
		dane_ ..= `{n}/{zi}: zatkane {zat} waskie {waskie} z {prob} jezior {jez}{z.w.zle and " NIEDOSTEPNE " .. #z.w.zle or ""}\n`
		if zat > 20 then zle(`{n}/{zi} zatkane {zat}`) end -- do 13 to sama brama startu i krata bossa
		if z.w.zle and #z.w.zle > 2 then zle(`{n}/{zi} niedostepne {#z.w.zle}`) end
	end
end
dane_ ..= `map {ile} ZLE {#w}: {table.concat(w, " | ")}`
kl(0, 0, 40, 40)
return gotowe(1)
