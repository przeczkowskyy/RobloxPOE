--!native
--!optimize 2
-- Średniowiecze 5: wspólne rzeczy trzech poziomów zamku: narzędzia z Sre4n.luau, wzory posadzek i mury za ścianami.
local PAL = require(script.Parent.Paleta)
local H = table.clone(require(script.Parent.Sre4n))
local floor, sin, abs, max, min = math.floor, math.sin, math.abs, math.max, math.min
-- szkielet walki ten sam co na DRAGON'S CRAG, tylko stan przejścia ma swoją nazwę
local boss0 = H.boss
function H.boss(N, RU, typ, def) def.przest = def.przest or "s5przest" return boss0(N, RU, typ, def) end

-- ---------- posadzki ----------
-- prosta odległość od szlaku (silnik dodaje falę, dobrą na leśną ścieżkę, ale nie na dywan)
function H.szlak(x, y, q) return max(0, q.sz - .7 * sin(x * .55 + y * .2) - .5 * sin(y * .7 - x * .3)) end
-- dywan ze złotym brzegiem; nic, gdy to nie dywan
function H.dywan(x, y, q, sz, k, kr) local s = H.szlak(x, y, q) if s < sz then return k or "s5dyw" elseif s < sz + .62 then return kr or "s5zlo" end return nil end
-- korona wdeptana w posadzkę: (dx, dy) od środka, m = pół szerokości; czyta się prosto, gdy patrzy kamera
function H.korona(dx, dy, m)
	local r, u = (dx + dy) * .7071 / m, (dy - dx) * .7071 / m
	if abs(r) > 1 or u < -.72 or u > .8 then return false end
	if u < -.2 then return true end
	return u < .8 - abs((abs(r) * 1.5 + .25) % 1 - .25) * 2.6 or u < .02
end
-- kocia łapa na wielkiej monecie
function H.lapa(dx, dy, m)
	local r, u = (dx + dy) * .7071 / m, (dy - dx) * .7071 / m
	if (r / .5) ^ 2 + ((u + .3) / .4) ^ 2 < 1 then return true end
	for _, p in { { -.68, .1 }, { -.25, .52 }, { .25, .52 }, { .68, .1 } } do if (r - p[1]) ^ 2 + (u - p[2]) ^ 2 < .046 then return true end end
	return false
end

-- ---------- za ścianami: reszta zamku. Bloki murów z blankami, niebieskie dachy i podwórka na dnie ----------
local function kam(fx, fy, w, px, py) if fx < .07 or fy < .07 then return 2 end return (floor(fx * 2) + floor(fy * 2) * 3 + w) % 5 == 0 and 3 or 1 end
local function dach(fx, fy, w, px, py) if fy % .5 < .12 then return 2 end return (floor(fx * 2) + floor(fy * 2) + w) % 3 == 0 and 3 or 1 end
local function traw(fx, fy, w, px, py) return (px * 7 + py * 13) % 29 == 0 and 3 or (floor(fx) + floor(fy)) % 2 == 0 and 1 or 2 end
function H.teren(op)
	local los
	return {
		mrok = PAL.s5cie, zasieg = 32, moc = op.moc or .6, lip = 5, prog = 1, drzewa = { "sre5" }, drz = "drzewo",
		grunt = { { b = { PAL.s5mur, PAL.s5murc, PAL.s5murj }, g = kam }, { b = op.dach or { PAL.s5dac, PAL.s5dacc, PAL.s5dacj }, g = dach }, { b = { PAL.s5tra, PAL.s5trac, PAL.s5traj }, g = traw } },
		s = { { PAL.s5mur, 8 }, { PAL.s5murg, 1 }, { PAL.s5murc, 8 }, { PAL.s5murg, 1 } },
		h = function(a, b, d)
			los = los or require(script.Parent.Krance).los
			local A, B = floor(a / 8), floor(b / 8) local x, y = a - A * 8, b - B * 8
			local h = los(A, B, 3) local z = 1.5 + floor(h * 4.99) * 1.5 + min(3, floor(d / 9)) * 1.5
			if x > 5 or y > 5 then return h > .5 and 1.5 or 0, 3 end                       -- podwórka i zaułki między skrzydłami
			if h > .62 then local e = min(x, 5 - x) return z + min(2, floor(e)) * 1.5, 2 end -- skrzydło pod dachem
			local br = x == 0 or y == 0 or x == 5 or y == 5
			return z + (br and (x + y) % 2 == 0 and 1.2 or 0), 1
		end,
		r = function(a, b, d, z, gr, cap, ile) if gr ~= 3 or cap < 8 then return nil end if los(a, b, 21) > .05 then return nil end return floor(los(a, b, 22) * ile) + 1, floor((los(a, b, 23) - .5) * 10), floor((los(a, b, 24) - .5) * 6) end,
	}
end
return H
