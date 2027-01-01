-- czy szybkie rysowanie (po cztery piksele) daje dokładnie ten sam obraz co wolne: duszki i cienie nad ziemią, przy murach i jedne na drugich
trybProbny() local zle, ile, szyb = 0, 0, {}
for _, n in { "kanal1", "zlom1", "las1p1", "sre3" } do
	przenies(n) Mi.wszedl() czasu(.4)
	local L = {}
	for _, w in wrogowie do if w.bt and w.ostS then table.insert(L, w.ostS) end end
	if #L < 8 then for _, w in wrogowie do if w.bt and not w.bt.boss and #L < 30 then kot.x, kot.y = wolne(w.x + 2, w.y + 2) kot.camx = nil czasu(.05) if w.ostS then table.insert(L, w.ostS) end end end end
	local W, H = O.FW, O.FH
	local function obraz(wolno)
		O.klatka(kot.camx, kot.camy, 1)
		for i = 1, 140 do
			local s = L[i * 7 % #L + 1] local X, Y = O.cx + i * 97 % (W + 80) - 40, O.cy + i * 61 % (H + 60) - 10
			local z = s.odcs
			if wolno and s.sh then O.cien(s, O.cx - 9000, O.cy) local o = {} for k = 1, #s.odcs, 3 do for x = s.odcs[k + 1], s.odcs[k + 2] - 1 do table.insert(o, s.odcs[k]) table.insert(o, x) table.insert(o, x + 1) end end z = s.odcs s.odcs = o end
			O.cien(s, X, Y) s.odcs = z
			O.duszek(s, X, Y, i % 9 * .3, nil, i % 2 == 0 and R.PAP or nil, nil, wolno and {} or nil)
		end
		local b = buffer.create(W * H * 4) buffer.copy(b, 0, O.bufor(), 0, W * H * 4) return b
	end
	local a = obraz(true) local t = os.clock() local b = obraz(false)
	local r = 0 for i = 0, W * H * 4 - 4, 4 do if buffer.readu32(a, i) ~= buffer.readu32(b, i) then r += 1 end end
	zle += r ile += 1 dane_ ..= `{n}: duszkow {#L}, roznych pikseli {r}; `
end
-- łapka w każdej wielkości po kolei, w przód i w tył: zapamiętany obrazek jednej nie może zepsuć drugiej
for i = 0, 800 do local ro = (i < 400 and i or 800 - i) * .01 O.lapka(O.cx + O.FW / 2, O.cy + O.FH / 2, ro, R.PAP, R.PAP, R.PAP) end
dane_ ..= ` ZLE {zle}`
kl() return gotowe(1)
