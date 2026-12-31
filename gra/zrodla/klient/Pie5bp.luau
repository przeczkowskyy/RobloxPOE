--!native
--!optimize 2
-- Rzeczy, którymi walczy CERBERUS: hot dogi, kłęby ziemi, język, ślina, bańki, litery szczeknięcia, owce ze snu, kłódki i portal do kociego świata (0,1 klocka, przód patrzy na -y). Walka: Pie5b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Na, Mo = require(script.Parent.Pie4n), require(script.Parent.Pie5m)
local M = { POC = {} }
local P = M.POC
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZLC, kr, kula, tar = PAL.tusz, PAL.papier, PAL.i5zlo, PAL.i5zloc, Na.kr, Na.kula, Na.tar
local FB, CZ, CZC, CZJ, ISK = PAL.i5psib, PAL.i0law, PAL.i0lawc, PAL.i0lawj, PAL.i0iskr
local SL, SLJ, SLC, FI, FIC, FIJ, LA, LAJ, ROZ, ROZC = PAL.i5sli, PAL.i5slij, PAL.i5slic, PAL.i5fio, PAL.i5fioc, PAL.i5fioj, PAL.i5lan, PAL.i5lanj, PAL.i5roz, PAL.i5rozc
local DU, DUJ, NIE, NIEJ, CHM, TRA, TRAC, OT, OTC, MU, MUJ, MUC, NIN, NINJ = PAL.i0dusz, PAL.i0duszj, PAL.i5nie, PAL.i5niej, PAL.i5chm, PAL.i5tra, PAL.i5trac, PAL.i5otch, PAL.i5otc, PAL.i5mur, PAL.i5murj, PAL.i5murc, PAL.i5nin, PAL.i5ninj

function M.nic() local o = R.model(0, 1) o:m(0, 0, 0, .2, .2, .2, INK) return R.duszek(o, { prog = .9 }) end
-- ---------- etap 1: ogień ----------
function P.i5plom(f) local o = R.model(45, 2.1) Na.plomyk(o, 0, 0, 0, 1.7, f) Na.plomyk(o, -3, .4, 0, .9, f + 1) Na.plomyk(o, 2.8, -.6, 0, 1, f + 1) return R.duszek(o, { prog = .4 }) end
-- hot dog: 0-7 leci i się kręci, 8-15 leży (kierunek f - 8 po 22,5 stopnia)
local function parowka(b, f) for q = -1, 1, 2 do b:m(q * 1.7, 0, 0, 1.8, 8, 2.4, FB) b:m(q * 1.7, 0, .2, 1.6, 8.8, 1.6, FB) end b:m(0, 0, 0, 2.4, 8, 1.2, FB) b:m(0, 0, 1, 2.2, 10.4, 2.2, CZ) b:m(0, 0, 1.4, 1.8, 11.2, 1.4, CZC) for i = -2, 2 do b:m((i + f) % 2 == 0 and .5 or -.5, i * 1.8, 3.1, 1, 1.4, .5, ZL) end end
function P.i5hotd(f) if f < 8 then local o = R.model(45, 2.1) parowka(o:at(0, 0, .5, 30, 1, f * 45, 20), f) Na.plomyk(o, 0, 1.6, 5, .8, f) return R.duszek(o, { prog = .4 }) end local o = R.model((f - 8) * 22.5, 2.1) parowka(o, 0) return R.duszek(o, { prog = .4 }) end
-- co wylatuje spod łap: 0-3 gruda, 4-7 kość
function P.i5gruda(f) local o = R.model(45, 1.9) local b = o:at(0, 0, .3, f * 40, 1, f * 80) if f < 4 then kula(b, 0, 0, -2.4, 4.8, MU, MUC) b:m(1.6, -1.6, .6, 1.4, 1.4, 1.4, MUJ) b:m(-1.8, 1, -1, 1.4, 1.4, 1.4, PAL.i5ziec) else b:m(0, 0, -3, 1.8, 1.8, 6, PAP) for _, z in { -4, 2.4 } do for q = -1, 1, 2 do b:m(q * 1.2, 0, z, 2, 1.8, 2, PAP) end end end return R.duszek(o, { prog = .4 }) end
-- olbrzymia kość, którą wykopał
function P.i5gnat(f) local o = R.model(45, 2.3) local b = o:at(0, 0, .5 + f % 2 * .08, 0, 1, 0, 80 + f % 2 * 6) b:m(0, 0, -7, 3, 2.8, 14, PAP) for _, z in { -9.6, 6 } do for q = -1, 1, 2 do kula(b, q * 2, 0, z, 4.2, PAP, FB) end end for i = -1, 1 do b:m(.6, -1.5, i * 3, .8, .4, 1.6, FB) end return R.duszek(o, { prog = .5 }) end
-- ---------- etap 2: ślina ----------
-- kawałek języka leżący na ziemi: f = kierunek (0-15), +16 = czubek
function P.i5jezyk(f) local o = R.model((f % 16) * 22.5, 2.3) if f < 16 then o:m(0, 0, 1, 7, 7.6, 2, ROZ) o:m(0, 0, 3, 1.2, 7.6, .4, ROZC) o:m(-2, 1, 3, 1, 2, .3, PAP) else o:m(0, .8, 1, 7, 6, 2, ROZ) o:m(0, -2.4, 1, 5, 3, 2, ROZ) o:m(0, 1.6, 3, 1.2, 4, .4, ROZC) o:m(-2.6, -2, 0, 1.6, 1.6, 1.4, SL) o:m(1.6, -3.6, 0, 2, 1.6, 1, SLJ) end return R.duszek(o, { prog = .45 }) end
function P.i5flej(f) local o = R.model(45, 2) local e = f % 2 kula(o, 0, 0, 1 + e * .4, 6.4 - e * .6, SL, SLC) o:m(-1.6, -2.8, 5, 1.8, .7, 1.4, SLJ) for i = 0, 2 do o:m(sin(f * .8 + i * 2) * 2.4, .6, 6.8 + i * 1.7, 2 - i * .4, 2 - i * .4, 1.6, i == 1 and SLJ or SL) end return R.duszek(o, { prog = .4 }) end
-- odbicie w kałuży: kotek, który w lustrze ma rogi; f = 0-3
function P.i5odbic(f) local o = R.model(45, 2) for _, q in { { -5, 3.4, 4 }, { 4.6, 4.4, 3 }, { 5.4, -3.4, 4.4 }, { -4.8, -4, 3 } } do o:m(q[1], q[2], .2, q[3], .8, .2, SLJ) end
	local y = f % 2 * .4 o:m(0, y, .2, 5.4, 4.6, .3, SLC) for q = -1, 1, 2 do o:m(q * 1.9, 3 + y, .2, 1.5, 2, .3, SLC) o:m(q * 1.2, 4.6 + y, .3, .8, 1.6, .3, CZ) if f ~= 3 then o:m(q * 1.2, .6 + y, .6, 1, 1.4, .3, ISK) end end o:m(0, -1 + y, .6, 2, .5, .3, CZ) return R.duszek(o, { prog = .4 }) end
function P.i5kocz(f) return Mo.kic(45, f < 1 and "gwizd" or "dzgie", f % 2) end
-- bańka śliny: przezroczysta, w środku pływa rybka z kociego świata
function M.banka(f) local o = R.model(45, 2.3) local r = 5.4 + f % 2 * .4 for i = 0, 15 do local a = i * pi / 8 o:m(cos(a) * r, 0, 6.6 + sin(a) * r - .7, 1.7, 1.2, 1.7, i % 5 == 0 and SLJ or SL) end for i = 0, 7 do local a = i * pi / 4 + .4 o:m(cos(a) * r * .72, sin(a) * r * .72, 6.4, 1, 1, .8, SLJ) end o:m(-2.4, -1.6, 9, 2, .8, 1.6, PAP) o:m(-3.4, -1.6, 7.6, 1, .8, 1.2, PAP) local b = o:at(0, 0, .56 + f % 2 * .05) b:m(0, 0, 0, 3.4, 1.4, 2.2, NIE) b:m(2.2, 0, -.2, 1.2, 1, 2.6, PAL.i5ton) b:m(-1, -.8, 1, .6, .4, .7, INK) return R.duszek(o, { prog = .35 }) end
-- ---------- etap 3: cień i sny ----------
-- litery szczeknięcia: f = litera (0 W, 1 O, 2 F, 3 wykrzyknik) * 2 + drży
local LIT = { { "#...#", "#...#", "#.#.#", "##.##", "#...#" }, { ".###.", "#...#", "#...#", "#...#", ".###." }, { "#####", "#....", "###..", "#....", "#...." }, { "..#..", "..#..", "..#..", ".....", "..#.." } }
function P.i5lit(f) local o = R.model(45, 3) local g = o:at(f % 2 * .05, 0, f % 2 * .08, 0, 1, 0, f % 2 * 4 - 2) for j, l in LIT[floor(f / 2) + 1] do for i = 1, 5 do if l:sub(i, i) == "#" then g:m((i - 3) * 1.9, .7, (5 - j) * 1.9 + .4, 2.3, 1.4, 2.3, FI) g:m((i - 3) * 1.9, -.3, (5 - j) * 1.9 + .4, 1.94, 1.4, 1.94, NIN) end end end for i = 0, 2 do o:m(4 + i * 1.6, 1, 1 + (i * 3 + f) % 5, 1.2, 1, 1.2, i == 1 and FIJ or FI) end return R.duszek(o, { prog = .45 }) end
-- owca ze snu: f = kierunek (0-7) * 3 + klatka (0 odbija się, 1 w locie, 2 ląduje)
function P.i5owca(f)
	local k, e = floor(f / 3), f % 3 local o = R.model(k * 45, 2.4) local g = o:at(0, 0, .3, 0, 1, ({ -16, 0, 14 })[e + 1])
	kula(g, 0, .4, 0, 7, CHM, DUJ) for i = 0, 5 do local a = i * pi / 3 g:m(cos(a) * 3, .4 + sin(a) * 3.2, 2 + i % 2 * 2, 2.6, 2.6, 2.6, i % 2 == 0 and CHM or DUJ) end g:m(0, -4.4, 2.6, 3, 2.8, 3.4, NINJ) g:m(0, -4, 5.6, 3.4, 2.6, 1.6, CHM) for q = -1, 1, 2 do g:m(q * 2.2, -4.2, 4.4, 1.6, 1, .9, NINJ) g:m(q * .8, -5.9, 4.2, .9, .4, .4, PAP) local a = e == 1 and 34 or e == 0 and -10 or 12 g:at(q * .2, -.18, .06, 0, 1, -a):m(0, 0, -2.6, 1.1, 1.1, 3, NINJ) g:at(q * .2, .24, .06, 0, 1, a):m(0, 0, -2.6, 1.1, 1.1, 3, NINJ) end return R.duszek(o, { prog = .5 })
end
function P.i5zet(f) local o = R.model(45, 1.5) local g = o:at(0, 0, 0, 0, 1, 0, f % 2 * 16 - 8) g:m(0, 0, 4.4, 4.6, 1, 1.2, f < 2 and PAP or DUJ) g:m(0, 0, 0, 4.6, 1, 1.2, f < 2 and PAP or DUJ) for i = 0, 2 do g:m(-1.2 + i * 1.2, 0, 1.2 + i * 1.1, 1.4, 1, 1.2, f < 2 and PAP or DUJ) end return R.duszek(o, { prog = .45 }) end
-- dymek ze snem: f = 0-1 hot dog (śni SPIKE), 2-3 kałuża śliny (śni DROOLER)
function P.i5sen(f) local o = R.model(45, 2) local c = f < 2 and CZJ or SLJ for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 6.4, .6, 9 + sin(a) * 4.4 - 1.6, 3.4, 1.4, 3.2, i % 2 == 0 and PAP or c) end o:m(0, .6, 4.6, 11, 1.2, 8.6, PAP) kr(o, -4, 0, 1.6, 2.4, 1.8, PAP) kr(o, -5.6, 0, -.8, 1.4, 1.2, PAP)
	local g = o:at(0, -.1, .84, 0, .8, 0, f % 2 * 8 - 4) if f < 2 then parowka(g:at(0, 0, 0, 90, 1, 0, 0), 0) Na.plomyk(g, 0, -1, 3.6, .8, f) else kr(g, 0, -1, -1, 8.6, 1, SL) for i = -1, 1 do g:m(i * 2.4, -1, .4 + (i + f) % 2 * 2, 1.6, 1, 2.2, i == 0 and SLJ or SL) end end return R.duszek(o, { prog = .4 })
end
-- kłódka na łańcuchu: 0-1 otwarta (kabłąk uniesiony), 2 zatrzaśnięta, 3-4 dostała cios
function M.klodka(f)
	local o = R.model(45, 2.5) local zam = f == 2 local dr = f >= 3 and (f == 3 and .06 or -.06) or 0
	kr(o, 0, 0, 0, 10, 1.2, MUC) kr(o, 0, 0, 1.2, 8, .8, FIC) local g = o:at(dr, 0, .3 + (zam and 0 or .16 + f % 2 * .05)) g:m(0, 0, 0, 8.4, 4, 7, f >= 3 and PAP or ZL) g:m(0, 0, .6, 9.2, 3.4, 5.8, f >= 3 and PAP or ZL) g:m(0, -2, .6, 7, .4, 5.6, ZLC) tar(g, 0, -2.3, 3.8, 2.6, .5, INK) g:m(0, -2.4, 1, 1, .5, 2.2, INK)
	local h = zam and 6.6 or 9 for q = -1, 1, 2 do if zam or q < 0 then g:m(q * 2.6, 0, h - (zam and 0 or 3), 1.6, 1.6, zam and 3.4 or 6, LA) else g:m(q * 2.6, 0, h, 1.6, 1.6, 2.4, LA) end end g:m(0, 0, h + (zam and 3 or 2.4), 6.8, 1.6, 1.6, LAJ) if not zam then for q = -1, 1, 2 do g:m(q * 5.6, -.6, 3 + f % 2, 1, 1, 1.6, CZ) g:m(q * 6.6, -.6, 5 - f % 2, .8, .8, 1.2, ISK) end end
	return R.duszek(o, { prog = .55 })
end
function P.i5klodz(f) return M.klodka(f) end
-- portal: f = wielkość (0-3) * 4 + klatka. W środku wiru widać koci świat: niebo, słońce, wzgórze i domek z kocimi uszami
function P.i5wir(f)
	local w, k = floor(f / 4), f % 4 local o = R.model(45, 2.4) local r = ({ .3, .52, .76, 1 })[w + 1] local cz = 18
	local function kolo(rr, y, c, n, faza) for i = 0, n - 1 do local a = i * 2 * pi / n + faza local x, z = cos(a) * rr * .82, sin(a) * rr o:m(x, y, cz + z - rr * .16, rr * .5, 1, rr * .32, c[i % #c + 1]) end end
	local R0 = 17 * r tar(o, 0, 1, cz, R0 * 1.7, 1, FIC) kolo(R0, .4, { FIJ, FI, NIE, FI }, 14, k * pi / 14) kolo(R0 * .8, 0, { NIEJ, FIJ, NIE }, 12, -k * pi / 12)
	-- okno na drugą stronę
	local q = R0 * .66 for i = -5, 5 do local x = i / 5.6 local h = math.sqrt(1 - x * x) * q o:m(x * q * .86, -.6, cz - h, q * .172, 1, h * 2, NIE) o:m(x * q * .86, -1.1, cz - h, q * .172, .6, h * (.72 + sin(i * .9) * .16), TRA) o:m(x * q * .86, -1.3, cz - h, q * .172, .5, h * .4, TRAC) end
	if w > 0 then o:m(-q * .4, -1.2, cz + q * .36, q * .26, .5, q * .26, PAL.i5slo) local s = sin(k * pi / 2) * .5 o:m(q * .26 + s, -1.2, cz + q * .42, q * .5, .5, q * .16, CHM) o:m(q * .32 + s, -1.3, cz + q * .54, q * .26, .5, q * .12, CHM) local D = q * .3 o:m(q * .12, -1.7, cz - q * .34, D * 1.3, .6, D, FB) o:m(q * .12, -1.9, cz - q * .34, D * .34, .5, D * .6, INK) for u = -1, 1, 2 do o:m(q * .12 + u * D * .5, -1.8, cz - q * .34 + D, D * .34, .6, D * .5, CZ) end o:m(q * .12, -1.8, cz - q * .34 + D, D * 1.5, .6, D * .24, CZ) end
	for i = 0, 5 do local a = i * pi / 3 + k * .5 + w o:m(cos(a) * R0 * 1.02, -.8, cz + sin(a) * R0 * 1.1, 1.2, 1, 1.2, i % 2 == 0 and PAP or DUJ) end
	return R.duszek(o, { prog = .4 })
end
-- zamknięty portal: trzy zwisające łańcuchy i kłódka w kształcie kociej głowy
function P.i5zamek(f) local o = R.model(45, 2.4) for q = -1, 1 do for i = -7, 7 do o:m(i * 2.7, 0, 16 + q * 9 + i * i * .1, i % 2 == 0 and 3.2 or 2.2, i % 2 == 0 and 1 or 2, i % 2 == 0 and 2.6 or 1.2, i % 2 == 0 and LA or LAJ) end end local g = o:at(0, -.3, 1.5) g:m(0, 0, 0, 9, 3, 7.4, ZL) g:m(0, 0, .8, 10, 2.6, 5.4, ZL) for q = -1, 1, 2 do g:m(q * 3.2, 0, 7.2, 2.6, 2.4, 2.2, ZL) g:m(q * 3.4, 0, 9.2, 1.3, 1.8, 1.2, ZLC) g:m(q * 2.2, -1.7, 4, 1.8, .4, f % 2 == 0 and 2 or .7, INK) end g:m(0, -1.8, 1.2, 1.4, .5, 2, INK) g:m(0, -1.8, 2.6, 2.2, .5, 1.2, INK) return R.duszek(o, { prog = .5 }) end
-- rzeczy, które wywiewa z kociego świata: rodzaj (0 poduszka, 1 kłębek, 2 ryba, 3 mleko, 4 karton, 5 klapek) * 4 + obrót
function P.i5rzecz(f)
	local n, k = floor(f / 4), f % 4 local o = R.model(45, 2) local g = o:at(0, 0, .5, k * 90 + 20, 1, k * 22 - 30, k * 30)
	if n == 0 then g:m(0, 0, -1.6, 9, 7, 3.2, ROZ) g:m(0, 0, -.8, 10, 8, 1.6, ROZ) g:m(0, 0, 1.6, 4, 3, .5, PAP) for q = -1, 1, 2 do for u = -1, 1, 2 do g:m(q * 4.8, u * 3.8, -.6, 1.2, 1.2, 1.2, ZL) end end
	elseif n == 1 then kula(g, 0, 0, -3.4, 7, NIE, PAL.i5ton) for i = 0, 2 do g:m(0, -3.5, -2 + i * 1.8, 5, .5, .6, NIEJ) end g:m(3.6, -1, -3.6, 4, .8, .8, NIE)
	elseif n == 2 then g:m(0, 0, -1.6, 3, 7, 3.4, LAJ) g:m(0, -4, -1, 2.4, 2, 2.4, LA) g:m(0, 4.4, -2.2, 1.4, 2, 4.8, LA) for q = -1, 1, 2 do g:m(q * 1.4, -4, .4, .4, .8, .8, INK) end g:m(0, 0, 1.8, 1, 3, 1, LA)
	elseif n == 3 then g:m(0, 0, -4, 5, 5, 7, PAP) g:at(0, 0, .3, 0, 1, 34):m(0, 0, 0, 5, 1.2, 3, PAP) g:m(0, -2.6, -2.6, 5.1, .4, 3, NIE) g:m(0, -2.9, -1.8, 2, .3, 1.4, INK)
	elseif n == 4 then g:m(0, 0, -3, 8, 8, 6, PAL.i5drz or FB) g:m(0, 0, 3, 6.6, 6.6, .4, INK) for q = -1, 1, 2 do g:m(q * 4.8, 0, 2.4, 2.4, 7.6, .6, FB) end g:m(0, -4.1, -1.4, 3, .4, 2.6, CZ)
	else g:m(0, 0, -1, 4.6, 9, 1.4, CZ) g:m(0, -1, .4, 5, 2, 2, ISK) g:m(0, 1.6, .4, 3.6, 4.6, .4, CZJ) end
	return R.duszek(o, { prog = .45 })
end
function P.i5nuta(f) local o = R.model(45, 1.8) local k = ({ CZJ, SL, FIJ })[f % 3 + 1] local g = o:at(0, 0, f % 2 * .06, 0, 1, 0, f % 2 * 14 - 7) for q = -1, 1, 2 do g:m(q * 2, 0, 0, 2.6, 1.4, 2, k) g:m(q * 2 + .9, 0, 1.6, .8, 1, 5, k) end g:m(.9, 0, 6, 4.8, 1, 1.4, k) return R.duszek(o, { prog = .4 }) end
-- co jest napisane na belce uśpionej głowy: serduszko przy końcu gry
function P.i5sercp(f) local o = R.model(45, 1.8 + f % 2 * .2) for q = -1, 1, 2 do o:m(q * 1.6, 0, 3, 3, 1.4, 2.6, CZJ) end o:m(0, 0, 1.6, 5, 1.4, 2.4, CZJ) o:m(0, 0, 0, 2.4, 1.4, 1.8, CZJ) o:m(-1.8, -.8, 4, 1, .5, 1, PAP) return R.duszek(o, { prog = .4 }) end
return M
