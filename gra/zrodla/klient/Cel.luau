--!native
--!optimize 2
-- Pasek u góry ekranu: kogo kotek ostatnio trafił, jak ten przeciwnik się nazywa, ile życia mu zostało, a pod paskiem po prawej co go chroni.
local PAL = require(script.Parent.Paleta)
local R, O, St = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Stany)
local El = require(script.Parent.Elity) -- ulepszone potwory: imię i moce
local Ce = {}
local floor, max, min, ceil = math.floor, math.max, math.min, math.ceil
local c, INK, PAP = O.c, R.INK, R.PAP
local cCZ, cCZJ, cCZC, cPU, cPUC, cZOL, cSZ = c(PAL.czer), c(PAL.czerj), c(PAL.czerc), c(PAL.mapa), c(PAL.mapac), c(PAL.zloto), c(PAL.szaryj)

-- im groźniejszy przeciwnik, tym dłuższy pasek i ozdobniejsza ramka; sz = długość paska, ram = barwa ramki (bez niej sam tusz)
local TYP = {
	krolik = { sz = 220 },
	kulka = { sz = 280, ram = PAL.stal },
	golem = { sz = 320, ram = PAL.mechj },
	duzy = { sz = 440, ram = PAL.rzad4, romby = true },
	-- bestie z kanałów: małe, silniejsze i bossowie
	bestia = { sz = 240 }, silna = { sz = 300, ram = PAL.szlam }, boss = { sz = 520, ram = PAL.rzad4, romby = true },
}
local ZY = { ogien = "FIRE", zimno = "COLD", blysk = "LIGHTNING" }
-- krotko = bez nazwy żywiołu (zdradza go wtedy kolor nazwy)
function Ce.nazwa(w, krotko)
	if w.el then return El.nazwa(w, krotko) end
	if w.bt then return w.bt.n end
	if w.typ == "krolik" then return krotko and "BUNNY" or "GRUMPY BUNNY" elseif w.typ == "kulka" then return "TRAINING BALL" end
	return `{w.k > 1 and "GIANT " or ""}{w.zyw and not krotko and ZY[w.zyw] .. " " or ""}GOLEM`
end

-- ikonki pod paskiem: żywioł (false = zwykłe ciosy), znak i kolor liczby; p = ile procent teraz zatrzymuje
local OCH = { { false, "panc", c(PAL.stalj) }, { "ogien", "pancog", c(PAL.ogienj) }, { "zimno", "panczi", c(PAL.zimnoj) }, { "blysk", "pancbl", c(PAL.blyskj) } }
local odpor = nil -- odpor(w, żywioł) = procent obrażeń, które przeciwnik zatrzymuje po przebiciu z drzewka
function Ce.start(f) odpor = f end

local q = nil -- pokazywany przeciwnik: w, t = kiedy oberwał, tg = ostatni cios (nie podpalenie), a = wysunięcie paska 0..1, g = dokąd sięga jasny ślad po ciosie
-- wołane przy każdej utracie życia; przed = ile życia miał chwilę wcześniej, dot = podpalenie
function Ce.trafiony(w, przed, czas, dot)
	if not q or q.w ~= w then
		-- przy ciosie w kilku naraz zostaje ten, którego już widać, chyba że oberwał też ktoś groźniejszy
		if dot or q and q.w.hp > 0 and czas - q.tg < .8 and w.mhp <= q.w.mhp then return end
		q = { w = w, a = q and q.a or 0, g = przed / w.mhp }
	end
	q.t = czas
	if not dot then q.tg = czas end
end

function Ce.ukryj() q = nil end

local M = 12 -- miejsce po bokach paska na ramkę i romby
-- lewo, prawo = wolny kawałek góry ekranu; lewoZ, prawoZ = to samo dla zawieszki pod paskiem, która sięga niżej, między serca a przyciski
function Ce.rysuj(dt, czas, lewo, prawo, lewoZ, prawoZ)
	if not q then return end
	local w = q.w
	local zyje = w.hp > 0
	Ce.zajety = true
	q.a = math.clamp(q.a + (czas - q.t < (zyje and (w.bt and w.bt.boss and 14 or 5) or 1) and dt / .16 or -dt / .18), 0, 1)
	if q.a <= 0 then q = nil return end
	local ile = max(0, w.hp) / w.mhp
	-- jasny ślad pokazuje, ile zabrał cios; po chwili dogania pasek
	q.g = max(ile, q.g - dt * (czas - q.tg > .35 and 1.2 or .1))
	local T = TYP[w.bt and (w.bt.boss and "boss" or w.bt.dud and "silna" or "bestia") or w.k > 1 and "duzy" or w.typ]
	local B = min(T.sz + (w.el and 70 * w.el.rz or 0), prawo - lewo - 2 * M)
	-- nazwa dużym pismem; gdy brak miejsca, krótsza, a w ostateczności małym
	local naz, k, krotka = Ce.nazwa(w), 2, false
	if O.dlN(naz, 2) > B + 8 then krotka = true naz = Ce.nazwa(w, true) if O.dlN(naz, 2) > B + 8 then k = 1 end end
	local W, H = B + 2 * M, 54
	local x = math.clamp(floor((O.FW - W) / 2), lewo, max(lewo, prawo - W))
	local y = 4 - floor((1 - q.a) ^ 2 * (H + 32))
	local r = (T.ram or w.el) and 3 or 0 -- o ile grubsza jest ozdobna ramka
	-- zawieszka pod paskiem, co go chroni: pancerz na zwykłe ciosy i pancerze na żywioły, z procentem zatrzymanych obrażeń
	local kl = ""
	for _, z in OCH do z.p = floor(odpor(w, z[1]) + .5) if z.p > 0 then kl ..= `{z[2]}{z.p} ` end end
	Ce.dol = max(0, y + (kl ~= "" and 71 + r or H)) + 5 -- odtąd w dół jest już wolne
	if kl ~= "" then
		if q.kl ~= kl then
			local function szer(zn) local s = 7 for _, z in OCH do if z.p > 0 then s += 24 + O.szer(z.p .. zn) end end return s end
			q.kl, q.zn, q.sz = kl, "%", szer("%")
			if q.sz > prawoZ - lewoZ then q.zn, q.sz = "", szer("") end -- na wąskim ekranie bez znaku procentu
		end
		local sz, zn = q.sz, q.zn
		O.zPamieci("celo", kl .. zn, sz, 28, min(x + M + B - sz - 6, prawoZ - sz), y + 43 + r, function()
			O.owal(0, 0, sz, 28, 5, PAP) O.owal(1, 1, sz - 2, 26, 5, INK)
			local X = 5
			for _, z in OCH do if z.p > 0 then O.znak(z[2], X, 7) O.tekst(z.p .. zn, X + 19, 11, z[3]) X += 24 + O.szer(z.p .. zn) end end
		end)
	end
	-- ramka z nazwą nad paskiem; nazwa pokonanego szarzeje
	O.zPamieci("celr", `{naz} {w.zyw} {B} {zyje} {w.el and w.el.rz}`, W, H, x, y, function()
		local f = R.farba(w.el and El.BARWA[w.el.rz] or T.ram or PAL.papier)
		-- papierowa obwódka, tusz, a u groźniejszych barwny pas i jeszcze raz tusz
		O.owal(M - 3 - r, 24 - r, B + 6 + 2 * r, 24 + 2 * r, 7, PAP) O.owal(M - 2 - r, 25 - r, B + 4 + 2 * r, 22 + 2 * r, 7, INK)
		if r > 0 then O.owal(M - 1 - r, 26 - r, B + 2 + 2 * r, 20 + 2 * r, 5, function(_, b) return b < 2 and f[1] or b > 16 + 2 * r and f[4] or f[2] end) O.owal(M - 2, 25, B + 4, 22, 3, INK) end
		if T.romby then
			for i = 1, 3 do local X = M + floor(B * i / 4) for u = 0, 4 do O.pkt(X - u, 45 + u, 2 * u + 1, 9 - 2 * u, INK) end for u = 0, 2 do O.pkt(X - u, 47 + u, 2 * u + 1, 5 - 2 * u, u == 0 and f[2] or f[1]) end end
			for _, X in { 6, W - 7 } do for u = 0, 5 do O.pkt(X - u, 31 + u, 2 * u + 1, 11 - 2 * u, INK) end for u = 0, 3 do O.pkt(X - u, 33 + u, 2 * u + 1, 7 - 2 * u, u == 0 and f[2] or f[1]) end end
		end
		O.napisSr(naz, W // 2, 11, not zyje and cSZ or w.el and El.kolor(w) or T.romby and not krotka and cZOL or w.zyw and St.KOL[w.zyw] or PAP, k)
	end)
	local p, s = floor(ile * B + .5), floor(q.g * B + .5)
	if zyje and p < 1 then p = 1 end
	O.zPamieci("celz", `{p} {s} {B} {ceil(max(0, w.hp))}`, B, 18, x + M, y + 27, function()
		O.owal(0, 0, B, 18, 3, function(a, b)
			if a < p then
				if b < 2 or b == 3 and a % 4 ~= 0 then return cCZJ end
				return (b > 14 or b > 10 and (a + b) % 4 == 0) and cCZC or cCZ
			elseif a < s then return a > s - 3 and PAP or cCZJ end -- jasnoczerwony, żeby białe cyfry były czytelne
			return (b < 2 or (a + b) % 4 == 0) and cPUC or cPU
		end)
		for i = 1, 3 do local X = floor(B * i / 4) O.pkt(X, 0, 1, 4, INK) O.pkt(X, 14, 1, 4, INK) end -- kreski co ćwierć życia
		local t = `{ceil(max(0, w.hp))} / {ceil(w.mhp)}`
		if O.dlN(t, 2) > B - 4 then t = tostring(ceil(max(0, w.hp))) end
		O.napisSr(t, B // 2, 9, PAP, 2)
	end)
end
return Ce
