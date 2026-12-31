--!native
--!optimize 2
-- Mieszkańcy złomowiska: szop złodziej, wrona, opona z jeżem w środku, pies stróżujący, kontener (gniazdo szopów) i boss Brutus.
-- Dokłada się do Bestie.luau: wpisy w Be.T, ruch w Z.RU, wygląd w Z.rysuj. Reszta gry pyta dalej tylko o Bestie.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Kn = require(script.Parent.Kanaly) -- wspólny mózg bossów miasta
local Z = { RU = {}, POC = {}, KL = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local g = Random.new()

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- szop na dwóch łapach: czarna maska, ogon w paski, łom w łapie; an: stoi (4), idzie (8), bije (6)
function Z.szop(rot, an, f)
	local m = R.model(rot, 1.35)
	local c, cj, cc = PAL.popielp, PAL.popielb, PAL.czarnyp
	local s, bob, prze, l, p = 0, 0, 0, 8, 8
	if an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) l, p, prze = s * 34, -s * 26, 9
	elseif an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1]
	else p = ({ -60, -120, -150, -40, 0, 6 })[f + 1] prze = ({ -4, -9, -11, 18, 14, 5 })[f + 1] end
	for q = -1, 1, 2 do m:m(q * 1.9, -s * q * 2.2, max(0, s * q) * 1.8, 2.4, 3.6, 2.8, cc) end
	-- ogon: paski na przemian, zadarty
	local t = m:at(0, .22, .34, s * 12, 1, -24)
	for i = 0, 4 do t:m(0, 1.2, -1.2, 2.7 - (i == 4 and .8 or 0), 2.4, 2.5, i % 2 == 0 and c or cc) t = t:at(0, .22, .03, s * 7) end
	local b = m:at(0, 0, (2.4 + bob) * .1, 0, 1, prze)
	b:m(0, 0, 0, 6.2, 5, 6.2, c) b:m(0, -2.4, .5, 4.2, .6, 4.8, cj) b:m(0, 0, 5.2, 6.6, 5.4, 1.3, PAL.czer) b:m(2, -2.9, 3.4, 1.8, .6, 2, PAL.czer)
	local h = b:at(0, -.08, .68, 0, 1, -prze * .5)
	h:m(0, 0, 0, 7.4, 6, 5.4, c) h:m(0, -3.1, 1.7, 7, .6, 2.1, cc) h:m(0, -3.2, 3.9, 6, .5, .9, cj) h:m(0, -3.8, .1, 3.2, 1.7, 1.9, cj) h:m(0, -4.8, 1.2, 1.4, .6, .9, INK)
	for q = -1, 1, 2 do h:m(q * 1.8, -3.5, 2.1, 1.3, .4, 1.3, PAL.blyskj) h:m(q * 1.5, -3.8, 2.2, .6, .3, .9, INK) h:m(q * 2.8, .4, 5.2, 2.2, 1.6, 2, cc) h:m(q * 2.8, -.5, 5.4, 1.2, .4, 1.2, cj) end
	for q = -1, 1, 2 do
		local r = b:at(q * .41, 0, .52, 0, 1, q > 0 and p or l, q * 6)
		r:m(0, 0, -4.4, 1.9, 2.1, 4.8, c) r:m(0, 0, -5.4, 2, 2.2, 1.4, cc)
		if q > 0 then local w = r:at(0, -.02, -.5) w:m(0, -3.4, -.5, 1.1, 9.4, 1.1, PAL.czerc) w:m(.8, -8, -.5, 2.6, 1.1, 1.1, PAL.stal) end
	end
	return R.duszek(m, { prog = .5 })
end
-- wrona: f 0-3 leci (skrzydła), 4 pikuje, 5-6 dziobie na ziemi
function Z.wrona(rot, f)
	local o = R.model(rot, 1.35)
	local c, cj = PAL.czarnyp, PAL.czarny
	local ziem, pik = f > 4, f == 4
	local b = o:at(0, 0, ziem and .3 or .2, 0, 1, pik and 34 or ziem and (f == 5 and 0 or 26) or -4)
	b:m(0, .4, 0, 3.8, 6, 3.4, c) b:m(0, 4.6, 1, 3, 3.6, 1.2, c) b:m(0, 6.2, .9, 4.2, 1.6, .9, cj)
	b:m(0, -3.2, 1.6, 3.4, 3.4, 3.4, c) b:m(0, -5.6, 2.2, 1.3, 2.4, 1.3, PAL.zlotoc) b:m(0, -3, 5, 1, 2.6, 1, cj)
	for q = -1, 1, 2 do b:m(q * 1.5, -4.5, 3.2, .8, .6, 1.1, PAL.czerj) end
	b:m(0, -1.6, .6, 4, 1, 1.6, PAL.stalj) -- skradziona obroża
	for q = -1, 1, 2 do
		if ziem then b:m(q * 2.2, .9, .4, .9, 5.6, 2.6, cj) o:m(q * 1, 0, 0, .7, 1.8, 3, PAL.zlotoc)
		else
			local w = b:at(q * .18, 0, .28, 0, 1, 0, q * (pik and 58 or ({ 38, 6, -32, 4 })[f + 1]))
			w:m(q * 2.6, .2, -.3, 5, 4.6, .8, c) w:m(q * 6.4, .8, -.2, 3.6, 3.6, .7, cj) w:m(q * 8.6, 1.4, -.1, 1.6, 2.4, .6, c)
		end
	end
	return R.duszek(o, { prog = .45 })
end
-- opona z jeżem w środku; lezy = przewrócona (jeż kręci oczami), f = obrót
function Z.opona(rot, f, lezy)
	local o = R.model(rot, 1.35)
	local function kolo(w, x)
		for i = 0, 7 do
			local a = i * pi / 4 + f * pi / 16
			w:m(x, cos(a) * 5.4, 6.6 + sin(a) * 5.4 - 1.9, 4.6, 3.9, 3.9, PAL.latarnia) w:m(x, cos(a) * 6.9, 6.6 + sin(a) * 6.9 - .9, 3.4, 1.8, 1.8, i % 2 == 0 and PAL.mrokj or PAL.latarnia)
		end
		w:m(x, 0, 2.7, 3.6, 7.6, 7.8, PAL.olej)
	end
	if lezy then
		for _, q in { { 14.6, 7 }, { 7, 14.6 }, { 11.6, 11.6 } } do o:m(0, 0, 0, q[1], q[2], 4.6, PAL.latarnia) end
		for _, q in { { 8, 4 }, { 4, 8 }, { 6.4, 6.4 } } do o:m(0, 0, 4.6, q[1], q[2], .2, PAL.olej) end
		o:m(0, 0, 3, 5.2, 5, 4, PAL.buryp) for i = -1, 1 do for e = -1, 1 do o:m(i * 1.8, e * 1.6 + 1, 6.8, .9, .9, 1.6 + (i + e + f) % 2, PAL.buryb) end end
		o:m(0, -2.6, 4.4, 3.6, 1.4, 2, PAL.krem) for q = -1, 1, 2 do o:m(q * 1, -3.4, 5.4, 1, .4, 1, f % 2 == 0 and INK or PAP) end o:m(0, -3.6, 4.9, .8, .5, .7, INK)
	else
		kolo(o, 0)
		-- jeż wygląda z obu stron felgi
		for q = -1, 1, 2 do o:m(q * 2.2, 0, 3.6, .9, 5.4, 5.6, PAL.buryp) o:m(q * 2.8, 0, 4.4, .5, 3.6, 3.4, PAL.krem) for e = -1, 1, 2 do o:m(q * 3.2, e * 1, 6, .4, 1, 1.3, INK) end o:m(q * 3.3, 0, 5, .6, .9, .8, INK) end
	end
	return R.duszek(o, { prog = .5 })
end
-- pozy samego Brutusa: siad, lezy, plecy, wolny = bez obroży, jez = język, kosc = w pysku, lanc = rozkręcony łańcuch, wir = łańcuch kręcony nad głową (kąt), boki = przechył tułowia, skret i przech = głowa w bok
local BP = {
	szarpie = function(f) return { gl = f == 2 and 26 or 18, tul = f == 2 and 12 or 8, skret = ({ -34, 34, 0 })[f + 1], przech = ({ 16, -16, 0 })[f + 1], szcz = f == 2 and 0 or 5, og = f * 20 - 20, y = -1, nog = { .8, .8, -.6, -.6 } } end,
	czai = function(f) return { bob = -1.8, gl = 10 - f * 4, tul = 11, szcz = 8 + f * 6, og = 40, y = 1.6, nog = { -.6, -.6, .6, .6 } } end,
	wyje = function(f) return { siad = true, tul = -30, gl = -46 + f * 8, szcz = 30 - f * 12, og = f * 24 - 12, bob = -.6 } end,
	kreci = function(f) return { lanc = f < 2 and 3 or f < 4 and 6 or 1, kat = 0, skret = 50, gl = 4, szcz = 10, og = 60, boki = f % 2 * 10 - 5, nog = f % 2 == 0 and { 1, -1, -1, 1 } or { -1, 1, 1, -1 } } end,
	otrzep = function(f) return { boki = f == 0 and 17 or -17, skret = f == 0 and -20 or 20, przech = f == 0 and -26 or 26, szcz = 12, jez = true, og = f == 0 and 44 or -44, bob = .4, nog = { .3, -.3, -.3, .3 } } end,
	ziaje = function(f) return { siad = true, tul = -20, gl = 10 + f % 2 * 4, szcz = 20 + f % 2 * 8, jez = true, og = f % 2 * 16, bob = -.6, gwiazdy = true } end,
	gryzie_ = function(f) return { lezy = true, bob = -3.2, gl = f % 2 == 0 and 16 or 6, przech = f < 2 and 12 or -12, szcz = f % 2 == 0 and 6 or 16, kosc = true, og = ({ -30, 0, 30, 0 })[f + 1] } end,
	plecy = function(f) local q = ({ 1, .3, -1, -.3 })[f + 1] return { plecy = true, wolny = true, boki = q * 7, nog = { q, -q, -q * .8, q * .8 }, szcz = 16, jez = true, og = q * 40, skret = q * 12 } end,
	siad = function(f) return { siad = true, wolny = true, tul = -22, gl = 8, przech = f < 2 and 20 or -20, szcz = 14, jez = true, og = f % 2 == 0 and 42 or -42, bob = -.6 } end,
	siad_ = function(f) return { siad = true, tul = -22, gl = -24, przech = f < 2 and 10 or -10, szcz = 14, jez = true, og = f % 2 == 0 and 42 or -42, bob = -.6 } end,
	siadk = function(f) return { siad = true, wolny = true, tul = -22, gl = 4, kosc = true, og = f % 2 == 0 and 48 or -48, bob = -.6, szcz = 4 } end,
	wija = function(f) return { wir = f * 60, gl = -16, szcz = 6, tul = -5, y = .8, og = f % 2 * 30 - 15, nog = { .8, -.4, -.8, .5 } } end,
	ciagnie = function(f) local q = f % 2 return { tul = -17 - q * 5, gl = -4 + q * 14, szcz = 14 + q * 10, jez = true, bob = .5, y = q * .9, og = f < 2 and -36 or -20, przech = f < 2 and 10 or -10, nog = { 1.6 - q, .6 + q, -1 - q * .5, -1.4 + q * .5 } } end,
	skokk = function() return { wolny = true, bob = 1.4, tul = -16, gl = -8, kosc = true, szcz = 4, og = 30, nog = { 1.6, 1.6, -1.6, -1.6 } } end,
}
-- pies na czterech łapach; f zależnie od an: stoi 4, idzie 8, sklad 1, skok 1, bije 6, szczeka 2; o = barwy i ozdoby
function Z.pies(rot, an, f, k, o)
	local m = R.model(rot, k)
	local c, cj, cc = o.c, o.cj, o.cc
	local bob, gl, tul, szcz, og, nog = 0, 0, 0, 0, 0, {}
	local boki, skret, przech, poz = 0, 0, 0, nil
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] og = ({ -14, 0, 14, 0 })[f + 1]
	elseif an == "idzie" then local fa = f / 8 * 2 * pi bob = abs(sin(fa)) * 1.2 og = sin(fa) * 20 gl = sin(fa) * 5 for i = 1, 4 do nog[i] = sin(fa + ({ 0, pi, pi, 0 })[i]) end
	elseif an == "sklad" then bob, gl, tul, og = -1.6, 14, 9, 30
	elseif an == "skok" then bob, gl, tul, szcz = 1.4, -14, -16, 20 nog = { 1.6, 1.6, -1.6, -1.6 }
	elseif an == "bije" then gl = ({ -16, -26, -30, 22, 16, 4 })[f + 1] tul = ({ -4, -8, -10, 8, 5, 1 })[f + 1] szcz = ({ 16, 28, 34, 4, 0, 0 })[f + 1]
	elseif BP[an] then
		local P = BP[an](f)
		bob, gl, tul, szcz, og, nog = P.bob or 0, P.gl or 0, P.tul or 0, P.szcz or 0, P.og or 0, P.nog or {}
		boki, skret, przech, poz = P.boki or 0, P.skret or 0, P.przech or 0, P
		if P.y then m = m:at(0, P.y * .1, 0) end
	else gl, szcz, tul, og = f % 2 == 0 and -24 or -12, f % 2 == 0 and 34 or 8, f % 2 == 0 and -6 or 0, f % 2 * 20 end
	for i = 1, 4 do
		local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1
		local r = nog[i] or 0
		if poz and (poz.plecy or p > 0 and poz.siad or poz.lezy) then
			-- na plecach macha łapami w powietrzu, a gdy siedzi albo leży, ma je podkulone
			if poz.plecy then local n = m:at(q * .27, p * .42, .62, 0, 1, r * 26, q * 14) n:m(0, 0, 0, 2.4, 2.8, 5, p < 0 and c or cc) n:m(0, -.5, 4.6, 2.6, 3.8, 1.6, cj)
			elseif p > 0 then m:m(q * 3.4, 4.2, 0, 2.6, 5.4, 3, cc) m:m(q * 3.8, 1.4, 0, 2.4, 3.4, 1.4, cj)
			else m:m(q * 2.7, -6.6, 0, 2.4, 5.6, 2, c) m:m(q * 2.7, -9.6, 0, 2.6, 2.6, 1.5, cj) end
			continue
		end
		m:m(q * 2.7, p * 4.2 - r * 2.4, max(0, r) * .8, 2.4, 2.8, 5 + min(0, bob) + (an == "skok" and p < 0 and 3.6 or 0), p < 0 and c or cc) m:m(q * 2.7, p * 4.2 - r * 2.4 - .9, max(0, r) * .8, 2.6, 4, 1.4, cj)
	end
	local b = m:at(0, 0, (4.6 + bob) * .1, 0, 1, tul, boki)
	if poz and poz.plecy then b = m:at(0, 0, .64, 0, 1, 0, 180 + boki) end
	b:m(0, 1.6, 0, 6.6, 8.4, 5.2, c) b:m(0, -3.4, -.4, 8, 5.6, 6.6, c) b:m(0, -4.6, -.8, 5.4, 4, 3, cj) b:m(0, 1.4, 5, 3.6, 8, .8, cc)
	if o.lata then b:m(2.6, 2.6, 2.6, 2, 3.6, 2.9, o.lata) b:m(-2.8, -2.6, 3.4, 2.8, 3.6, 3, o.lata) end
	-- ogon
	local t = b:at(0, .56, .4, og, 1, -48) t:m(0, 1.6, -.8, 1.9, 4, 1.8, c) t:m(0, 4, -.7, 1.4, 2.4, 1.5, cc)
	-- obroża z kolcami i urwany łańcuch
	local n = b:at(0, -.62, .34, 0, 1, -8)
	if not (poz and poz.wolny) then n:m(0, -.2, -2.8, 6.8, 2.4, 6.6, PAL.czerc) for _, q in { { -3.8, 0 }, { 3.8, 0 }, { -3.8, 2.4 }, { 3.8, 2.4 }, { -1.6, 3.9 }, { 1.6, 3.9 } } do n:m(q[1], -.2, q[2] - .6, 1.4, 1, 1.4, PAL.stalj) end end
	if poz and poz.lanc then
		-- rozkręcony łańcuch z betonowym ciężarkiem; lanc = długość w ogniwach
		local l = m:at(0, -.5, .5, poz.kat or 0)
		for i = 1, poz.lanc do l:m(i % 2 * .5, -i * 2 - 3, sin(i * .9) * .5, i % 2 == 0 and 1.7 or 1, 2.2, i % 2 == 0 and 1 or 1.7, i % 2 == 0 and PAL.stal or PAL.latarnia) end
		l:m(0, -poz.lanc * 2 - 6.4, -1.6, 4.2, 4.2, 4.2, PAL.beton) l:m(0, -poz.lanc * 2 - 6.4, 2.6, 2, 2, .8, PAL.stalj)
	elseif poz and poz.wir then
		local l = m:at(0, -.5, 1.72, poz.wir, 1, 5)
		for i = 0, 3 do l:m(i % 2 * .4, -i * 2 - 1, 0, i % 2 == 0 and 1.7 or 1, 2.2, i % 2 == 0 and 1 or 1.7, i % 2 == 0 and PAL.stal or PAL.latarnia) end
		l:m(0, -10.4, -1.4, 4.2, 4.2, 4.2, PAL.beton) l:m(0, -10.4, 2.8, 2, 2, .8, PAL.stalj)
	elseif o.boss and not (poz and poz.wolny) then for i = 0, 4 do b:m(3.6 + (i % 2) * .8, -5 + i * 1.1, -1.2 - i * .9, 1.3, 1.1, 1, i % 2 == 0 and PAL.stal or PAL.latarnia) end n:m(0, -1.8, -3.6, 2.6, .9, 2.6, PAL.zloto) end
	local h = b:at(0, -.78, .36, skret, 1, gl, przech)
	h:m(0, -1.4, 0, 7.2, 6, 6, c) h:m(0, -5.4, 1.4, 4.8, 4, 3, cj) h:m(0, -7.3, 3.2, 2.2, 1.2, 1.6, INK) h:m(0, -1.2, 5.6, 4, 4.4, .8, cc)
	local s = h:at(0, -.2, .14, 0, 1, szcz) s:m(0, -3.2, -1.5, 4.2, 4.4, 1.6, cj) if szcz > 10 then h:m(0, -5, .9, 3.6, 3, .6, PAL.czerc) s:m(0, -4, .1, 2.2, 3, .5, PAL.roz) end
	for q = -1, 1, 2 do
		h:m(q * 1.8, -7, .5, .9, .8, 1.3, PAP) s:m(q * 1.6, -5, .1, .8, .7, 1.2, PAP)
		h:m(q * 2.1, -4.5, 3.3, 2.2, .5, 1.8, INK) h:m(q * 2, -4.8, 3.5, 1.3, .4, 1.2, o.ok or PAL.blyskj) h:at(q * .22, -.47, .53, 0, 1, 0, q * 14):m(0, 0, 0, 2.8, .6, .8, cc)
		if o.boss and q < 0 then h:m(-3.2, .4, 5.4, 2, 1.8, 1.6, cc) else h:at(q * .3, .04, .56, q * 10, 1, 0, q * -14):m(0, 0, 0, 2.2, 1.8, 3.2, cc) end
	end
	if o.boss then h:m(-1.9, -4.7, 2.2, .6, .5, 3.6, PAL.roz) end
	if poz then
		if poz.jez then s:m(.9, -6.4, .2, 2, 3.4, .6, PAL.roz) s:m(.9, -7.8, -1.2, 2, .6, 1.6, PAL.roz) end -- wywieszony język
		if poz.kosc then s:m(0, -5.6, .2, 9, 1.9, 1.9, PAP) for q = -1, 1, 2 do for e = -1, 1, 2 do s:m(q * 4.8, -5.6 + e * 1.1, 0, 2.2, 2, 2.3, PAP) end end end
		if poz.gwiazdy then for i = 0, 2 do local a = i * 2 * pi / 3 + f * pi / 6 h:m(cos(a) * 5.4, sin(a) * 4.6 - 1.4, 8.6, 1.3, 1.3, 1.3, i == 0 and PAP or PAL.zloto) end end
	end
	return R.duszek(m, { prog = .45 * k, hatch = k > 1.6 })
end
local PSY = {
	pies = { c = PAL.buryp, cj = PAL.buryb, cc = PAL.wrogc, ok = PAL.blyskj, lata = PAL.wrogj },
	brutus = { c = PAL.skala, cj = PAL.gzyms, cc = PAL.latarnia, ok = PAL.czerj, lata = PAL.szczurc, boss = true },
}
-- kontener na śmieci, z którego wyskakują szopy
function Z.kontener(f, z)
	local o = R.model(0, 1.3)
	local d = ({ 0, .5, 0, -.5 })[f % 4 + 1]
	o:m(0, 0, 1.6, 22, 13, 10, PAL.kosz) for q = -1, 1 do o:m(q * 8, -6.8, 2, 2, .8, 9.4, PAL.koszc) o:m(q * 8, 0, 0, 2.6, 11, 1.8, PAL.latarnia) end o:m(0, 0, 10.8, 23, 14, 1.4, PAL.koszc)
	o:m(4, -6.9, 4.6, 7, .4, 3.4, z == 2 and PAL.rdza or PAL.papier) o:m(-4, -6.9, 3, 4, .4, 2, PAL.rdza)
	o:m(0, 0, 12, 20, 11, .5, INK) o:m(-5 + d, 1, 12, 7, 7, 3, PAL.latarnia) o:m(4, 2 - d, 12, 6, 5, 2.4, PAL.karton) o:m(8, -2, 12, 3, 3, 3.6 + d, PAL.czer) o:m(-9 - d, -3, 12, 2, 2, 4, PAL.stal)
	o:at(0, z == 2 and 1 or .68, 1.24, 0, 1, z == 2 and 20 or -62 + d * 6):m(0, 0, 0, 22, 1.4, 11, PAL.koszc)
	-- dwoje oczu w środku
	for q = -1, 1, 2 do o:m(.4 + q * 1.5 + d, -3.6, 12.6, 1.3, .5, 1.3, PAL.blyskj) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- to, czym rzucają: sprasowane auto (Magnus ze Zlom2.luau) i kość
function Z.auto(f) local o = R.model(f * 45, 1.9) local b = o:at(0, 0, .6, 0, 1, f * 9, f * 12) b:m(0, 0, -5, 11, 10, 9, PAL.nieb) b:m(0, -5.2, -3, 8, .6, 2, PAL.rdza) b:m(5.6, 0, -2, .6, 6, 3, PAL.stal) b:m(-2, -5.3, 0, 3, .5, 2.4, PAL.szyba) b:m(1, 1, 4, 5, 4, .6, PAL.latarnia) b:m(-5.6, 1, -4, .6, 5, 2, PAL.rdzac) return R.duszek(o, { prog = .7 }) end
function Z.kosc(f) local o = R.model(f * 45, 1.2) o:m(0, 0, 0, 7, 1.6, 1.6, PAP) for q = -1, 1, 2 do for e = -1, 1, 2 do o:m(q * 3.8, e * 1, -.2, 2, 1.8, 2, PAP) end end return R.duszek(o, { prog = .5 }) end

function Z.POC.bkosc() local o = R.model(25, 2.6) o:m(0, 0, .5, 9, 2.2, 2.2, PAP) for q = -1, 1, 2 do for e = -1, 1, 2 do o:m(q * 4.8, e * 1.4, .2, 2.6, 2.5, 2.8, PAP) end end o:m(1, -.2, 2.6, 2.4, .8, .3, PAL.gzyms) return R.duszek(o, { prog = .5 }) end
function Z.POC.bolej(f) local o = R.model(f * 45, 1) o:m(0, 0, 2, 4.4, 4.4, 4, PAL.olej) o:m(0, 0, 1.2, 3, 3, 5.6, PAL.olej) o:m(-.6, -2.4, 4, 1.4, .4, 1.2, PAL.wodaj) return R.duszek(o, { prog = .6 }) end
Z.KL.bkosc = function() return 0 end
-- łańcuch, którym rzuca Brutus: ciężarek w locie i kawałki łańcucha. Kawałek ustawia się sam między psem a ciężarkiem (kto = pies, r = która część drogi, X0..X = lot ciężarka), więc u każdego gracza wygląda tak samo; f 0..7 = kierunek, 8 = ciężarek wbity w ziemię
local LANCV = 24
function Z.POC.bciezar(f) local o = R.model(f * 45, 2.4) local b = o:at(0, 0, .3, 0, 1, f * 20) b:m(0, 0, -2.2, 4.6, 4.6, 4.6, PAL.beton) b:m(0, 0, -2.6, 5, 5, 1.2, PAL.betonc) b:m(0, 0, 2.4, 2, 2, 1, PAL.stalj) return R.duszek(o, { prog = .6 }) end
function Z.POC.bogniwo(f)
	if f > 7 then
		local o = R.model(20, 2.4)
		for i = 0, 6 do local a = i * 2 * pi / 7 o:at(cos(a) * .42, sin(a) * .42, 0, math.deg(a)):m(0, 0, 0, 2 + i % 2, 1.6, 1 + i % 3 * .5, i % 2 == 0 and PAL.skala or PAL.latarnia) end
		local b = o:at(0, 0, .06, 0, 1, 14, 8) b:m(0, 0, 0, 4.6, 4.6, 3.6, PAL.beton) b:m(0, 0, 3.6, 2, 2, 1, PAL.stalj)
		return R.duszek(o, { prog = .5 })
	end
	local o = R.model(f * 22.5, 1.3)
	for i = -1, 1 do if i % 2 == 0 then o:m(0, i * 5, 0, 1.6, 6.4, 4.2, PAL.stal) else for q = -1, 1, 2 do o:m(q * 1.7, i * 5, 1.3, 1.3, 6, 1.6, PAL.stalj) o:m(0, i * 5 + q * 2.6, 1.3, 3.4, 1.2, 1.6, PAL.stalj) end end end
	return R.duszek(o, { prog = .5 })
end
function Z.KL.bogniwo(p)
	local w, dl = p.kto, sqrt((p.X - p.X0) ^ 2 + (p.Y - p.Y0) ^ 2) / LANCV
	local uw = w.stan == "buwiaz"
	if not uw and (w.stan ~= "bsmycz" or p.t > dl + .1 or p.r == 1) then p.x = 1e4 return 0 end
	local e = min(1, p.t / dl)
	local dx, dy = p.X0 + (p.X - p.X0) * e - w.x, p.Y0 + (p.Y - p.Y0) * e - w.y
	p.x, p.y, p.z = w.x + dx * p.r, w.y + dy * p.r, 2.6 * (1 - p.r) + .2 + (uw and sin(p.t * 38 + p.r * 9) * .05 - sin(p.r * pi) * .5 or sin(p.r * pi) * .4)
	if p.r == 1 then p.z = 0 return 8 end
	return floor(math.deg(math.atan2(dx, -dy)) / 22.5 + .5) % 8
end

-- ---------- lista ----------
Z.T = {
	szop = { n = "TRASH BANDIT", hp = 92, exp = 20, zl = { 6, 11 }, r = .7, wys = 1.9, pas = 2.6, prog = 7, hoj = 1, od = 12, go = 27, re = .2, glos = { "pisk", .5, .85 }, kol = { PAL.popielp, PAL.popielb, PAL.czarnyp, PAL.czer } },
	wrona = { n = "SCRAP CROW", hp = 70, exp = 22, zl = { 6, 10 }, r = .7, wys = 1.6, pas = 2.2, prog = 6, hoj = 1, od = 22, go = 30, re = .35, glos = { "pisk", .6, .7 }, odr = .5, kol = { PAL.czarnyp, PAL.czarny, PAL.zlotoc } },
	opona = { n = "TIRE ROLLER", hp = 150, exp = 28, zl = { 7, 12 }, r = .95, wys = 1.9, pas = 2.8, prog = 9, hoj = 1, od = 15, go = 23, re = .5, glos = { "szur", .8, .8 }, odr = .35, panc = 45, zyw = 0, dud = true, kol = { PAL.latarnia, PAL.mrokj, PAL.buryp } },
	pies = { n = "GUARD DOG", hp = 330, exp = 52, zl = { 14, 22 }, r = 1.05, wys = 2.4, pas = 3.3, prog = 11, hoj = 2, od = 19, go = 38, re = .15, glos = { "pisk", 1, .5 }, odr = .25, panc = 20, zyw = 10, dud = true, kol = { PAL.buryp, PAL.buryb, PAL.wrogc, PAL.czerc } },
	kontener = { n = "RACCOON DUMPSTER", hp = 460, exp = 70, zl = { 20, 34 }, r = 1.5, wys = 2.4, pas = 3.6, prog = 99, hoj = 2, od = 16, go = 17, re = 0, odr = 0, stoi = true, dud = true, rodzi = "szop", kol = { PAL.kosz, PAL.koszc, PAL.rdza, PAL.papier } },
	brutus = { n = "BRUTUS", hp = 19000, exp = 80, zl = { 120, 160 }, r = 1.9, wys = 5, pas = 6.4, prog = 28, hoj = 6, od = 26, odr = .02, panc = 35, zyw = 25, boss = true, dud = true, kol = { PAL.skala, PAL.gzyms, PAL.czerc, PAL.latarnia } },
}

-- ---------- ruch: N = narzędzia z Bestii (G, kot, Be, obrot, idz, gonKota, nowyStan, sila, los, przywolaj, dzieci, zamach, sypnij, poc, odlamki, ZIEM) ----------
local RU = Z.RU
function Z.start(N)
	local G, kot, Be = N.G, N.kot, N.Be
	local obrot, idz, gonKota, nowyStan, sila, los, zamach, sypnij = N.obrot, N.idz, N.gonKota, N.nowyStan, N.sila, N.los, N.zamach, N.sypnij
	-- szop: podbiega bokiem, wali łomem i zwiewa z monetami; kto go dogoni, odbiera je z nawiązką
	function RU.szop(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "sklad" then
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.t > .38 then nowyStan(w, "gryzie") w.sx, w.sy = G.kier(w.rot) w.traf = false end
		elseif w.stan == "gryzie" then
			if w.t < .18 then G.rusz(w, w.sx * 13 * dt, w.sy * 13 * dt) end
			if not w.traf and d < 1.5 then
				w.traf = true
				local hp = kot.hp
				G.boli(sila(w, 11, 15), dx / max(d, .1), dy / max(d, .1), 6, w)
				if kot.hp < hp and not w.worek and G.zabierz then w.worek = G.zabierz(g:NextInteger(6, 14)) if w.worek > 0 then w.ucieka = 3.4 else w.worek = nil end end
			end
			if w.t > .4 then nowyStan(w, "stoi") w.odp = los(.5, 1) end
		elseif w.ucieka and w.ucieka > 0 and kot.hp > 0 then
			w.ucieka -= dt w.stan = "idzie" w.rot = G.kat(-dx, -dy) gonKota(w, -dx, -dy, 7.2, dt)
			if g:NextNumber() < dt * 5 then G.kostka(w.x, w.y, .9, PAL.zloto, 3) end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt)
			if d < 2.6 and w.odp <= 0 then nowyStan(w, "sklad") return end
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d > 1.8 then w.stan = "idzie" local a = sin(G.czas() * 1.6 + w.x * 2) * .7 gonKota(w, dx - dy * a, dy + dx * a, 6.4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- wrona: krąży nad głową, pikuje w zaznaczone koło, a potem przez chwilę siedzi na ziemi i dziobie
	function RU.wrona(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "pikuje" then
			local e = min(1, w.t / .5)
			w.x, w.y, w.z = w.x0 + (w.cx - w.x0) * e * e, w.y0 + (w.cy - w.y0) * e * e, 2.6 * (1 - e * e)
			if w.t >= .5 then w.z = 0 nowyStan(w, "ziemia") end
			return
		elseif w.stan == "mierzy" then
			obrot(w, G.kat(w.cx - w.x, w.cy - w.y), 400 * dt)
			if w.t > .45 then nowyStan(w, "pikuje") w.x0, w.y0 = w.x, w.y G.dzwiek("zryw", .5, 1.6) end
			return
		elseif w.stan == "ziemia" then
			w.z = 0
			if w.t > 1.5 then nowyStan(w, "leci") w.odp = los(1.4, 2.4) end
			return
		end
		w.stan = "leci" w.z = min(2.6, w.z + dt * 6) + sin(G.czas() * 5 + w.faza) * .015
		if not gon then return true end
		w.odp = max(0, (w.odp or 1) - dt)
		w.str = w.str or (g:NextInteger(0, 1) * 2 - 1)
		local r = (d - 5.5) * .5
		local x, y = dx / max(d, .1), dy / max(d, .1)
		local vx, vy = x * r - y * w.str, y * r + x * w.str
		w.rot = G.kat(vx, vy) idz(w, vx, vy, 6, dt)
		if w.odp <= 0 and d < 10 then
			nowyStan(w, "mierzy") w.cx, w.cy = G.wolne(G.za(w, .7))
			Be.strefa(w.cx, w.cy, 1.5, .95, sila(w, 17, 23), w, function(X, Y) sypnij(X, Y, 1, 8, { PAL.czarnyp, PAL.czarny, PAL.rdza }) G.dzwiek("uderzenie", .5, 1.4) end)
		end
	end
	-- opona: chwilę się rozkręca (widać tor), toczy się na wprost, odbija od stert, a potem przewraca i leży
	function RU.opona(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "celuje" then
			if w.t < .45 then obrot(w, G.cel(w, dx, dy), 420 * dt) end
			w.faza += dt * 14
			if g:NextNumber() < dt * 16 then G.kostka(w.x, w.y, .1, N.ZIEM[g:NextInteger(1, 3)], 3) end
			if w.t > .75 then nowyStan(w, "szarza") w.sx, w.sy = G.kier(w.rot) w.traf, w.odb = false, 0 G.dzwiek("przewrot", .7, 1.2) end
		elseif w.stan == "szarza" then
			local x, y = w.x, w.y
			G.rusz(w, w.sx * 14 * dt, 0) local bx = abs(w.x - x) < abs(w.sx) * 14 * dt * .4
			G.rusz(w, 0, w.sy * 14 * dt) local by = abs(w.y - y) < abs(w.sy) * 14 * dt * .4
			w.faza += dt * 26
			if (bx or by) and w.t > .06 then
				w.odb += 1 w.t = min(w.t, .5) w.traf = false
				if bx then w.sx = -w.sx end if by then w.sy = -w.sy end
				w.rot = G.kat(w.sx, w.sy) G.dzwiek("uderzenie", .5, 1.3) sypnij(w.x, w.y, .8, 6, w.bt.kol)
			end
			if not w.traf and d < w.r + .8 then w.traf = true G.boli(sila(w, 20, 27), w.sx, w.sy, 14, w) end
			if w.odb > 2 or w.t > 1.3 then nowyStan(w, "oglusz") end
		elseif w.stan == "oglusz" then if w.t > 1.7 then nowyStan(w, "stoi") w.odp = los(.5, 1.1) end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or .3) - dt)
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			if d < 9 and w.odp <= 0 then nowyStan(w, "celuje") return end
			if d > 5 then w.stan = "idzie" gonKota(w, dx, dy, 4.4, dt) else w.stan = "stoi" end
		end
	end
	-- skok w zaznaczone miejsce: wspólny dla psa i Brutusa; prawda, gdy wylądował
	local function susem(w, dt, dl, wys)
		local e = min(1, w.t / dl)
		w.x, w.y, w.z = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e, sin(e * pi) * wys
		if e >= 1 then w.z = 0 return true end
		return false
	end
	-- pies stróżujący: warczy, przysiada i skacze; z bliska kłapie
	function RU.pies(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "sklad" then
			obrot(w, G.kat(w.cx - w.x, w.cy - w.y), 500 * dt)
			if w.t > .55 then nowyStan(w, "skok") w.x0, w.y0 = w.x, w.y G.dzwiek("zryw", .6, .9) end
		elseif w.stan == "skok" then if susem(w, dt, .4, 1.5) then nowyStan(w, "stoi") w.odp = los(.9, 1.5) end
		elseif w.stan == "bije" then if zamach(w, dt, .5, .35, 1.9, 1.7, 22, 29, 2) then nowyStan(w, "stoi") w.odp = .5 end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or .4) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.odp <= 0 and d < 2.8 and abs(r) < 45 then nowyStan(w, "bije") return end
			if w.odp <= 0 and d > 3.6 and d < 8.5 then
				nowyStan(w, "sklad") w.cx, w.cy = G.wolne(G.za(w, .85))
				Be.strefa(w.cx, w.cy, 2, .95, sila(w, 25, 33), w, function(X, Y) sypnij(X, Y, 1.6, 12, N.ZIEM) G.wstrzas(2.5) G.dzwiek("uderzenie", .8) end) return
			end
			if d > 2.2 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) else w.stan = "stoi" end
		end
	end
	-- ---------- BRUTUS ----------
	local A = {}
	local zacznij, koniec = Kn.zacznij, Kn.koniec
	local ZIEM = N.ZIEM
	local function brzeg(x, y, u, v, ile) return Kn.brzeg(G, x, y, u, v, ile) end
	-- kłapie w biegu, a na koniec warczy i szarpie głową na boki
	function A.bgryz(w, dt, dx, dy, d, fa, q)
		q.n, q.od = q.n or 0, q.od or 0
		local t, ile = w.t - q.od, fa == 1 and 1 or 2
		if t < .12 then obrot(w, G.cel(w, dx, dy), 700 * dt)
		elseif not q.x then q.x = true Be.stozek(w.x, w.y, w.rot, 27, 5, .45, sila(w, 24, 30), w, function() G.dzwiek("g_aligator", .7, 1.1) G.dzwiek("uderzenie", .5, 1.1) end, { od = .8 }) end
		if t > .5 and t < .66 and d > 2.6 then local x, y = G.kier(w.rot) G.rusz(w, x * 15 * dt, y * 15 * dt) end
		if t > .85 then q.n += 1 local n = q.n zacznij(w, n < ile and "bgryz" or "bszarpie") w.q.n = n end
	end
	function A.bszarpie(w, dt, dx, dy, d, fa, q)
		if w.t < .3 then obrot(w, G.cel(w, dx, dy), 500 * dt)
		elseif not q.x then q.x = true Be.stozek(w.x, w.y, w.rot, 46, 6, .8, sila(w, 34, 41), w, function() local x, y = G.kier(w.rot) sypnij(w.x + x * 3, w.y + y * 3, 2, 16, ZIEM, 7) G.dzwiek("g_wilk", 1, .6) G.dzwiek("uderzenie", 1, .7) G.wstrzas(5) end) end
		if w.t > 1.12 and w.t < 1.24 and d > 2.8 then local x, y = G.kier(w.rot) G.rusz(w, x * 13 * dt, y * 13 * dt) end
		if w.t > 1.95 then koniec(w, .8 - fa * .12) end
	end
	-- skacze jak taran w zaznaczone koło, w każdej fazie raz więcej; po ostatnim skoku siada zdyszany
	function A.sklad(w, dt, dx, dy, d, fa, q)
		if not q.x then
			q.x = true w.susy = w.susy or fa w.cx, w.cy = G.wolne(G.za(w, .85))
			Be.strefa(w.cx, w.cy, 3.4, .55 + .55, sila(w, 38, 46), w, function(X, Y) sypnij(X, Y, 2.6, 26, ZIEM, 8) end) G.dzwiek("g_borsuk", 1, .6)
		end
		obrot(w, G.kat(w.cx - w.x, w.cy - w.y), 500 * dt)
		if w.t > .55 then zacznij(w, "skok") w.x0, w.y0 = w.x, w.y G.dzwiek("przewrot", 1, .6) end
	end
	function A.skok(w, dt, dx, dy, d, fa)
		if susem(w, dt, .55, 4) then
			G.wstrzas(8) G.dzwiek("wielkie")
			if fa > 1 then N.odlamki(w, 6 + fa * 2, los(0, 1), sila(w, 14, 18), 8.5) end
			w.susy = (w.susy or 1) - 1
			if w.susy > 0 then zacznij(w, "sklad") else w.susy = nil zacznij(w, "bziaje") end
		end
	end
	function A.bziaje(w) if w.t > 1.8 then koniec(w, .3) end end
	-- szczeka tak, że powietrze faluje: każde szczeknięcie leci tylko tam, gdzie patrzy
	function A.szczeka(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		local t = w.t - q.n * .85
		if q.n > 1 + fa then if t > .35 then koniec(w, .7) end return end
		if t < .2 then obrot(w, G.cel(w, dx, dy), 600 * dt)
		elseif not q.x then
			q.x = fa == 3 and q.n % 2 == 1 and { -38, 38 } or { 0 }
			for _, a in q.x do Be.stozek(w.x, w.y, w.rot + a, 26, 6.5, .5, 0, w) end
		end
		if t > .7 then
			for _, a in q.x do Be.fala(w.x, w.y, 2, 14, 11, sila(w, 20, 25), w, { rot = w.rot + a, luk = 26 }) end
			G.wstrzas(3) G.dzwiek("g_wilk", 1.1, .75) G.dzwiek("uderzenie", .7, .6) q.x = nil q.n += 1
		end
	end
	-- goni własny ogon, a urwany łańcuch z ciężarkiem zatacza koła: najpierw daleko (trzeba podejść), potem tuż przy nim (trzeba uciec)
	function A.blancuch(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		w.rot = (w.rot + (w.t < .4 and 300 or 900) * dt) % 360
		if q.n < 1 + fa and w.t > .3 + q.n * 1.15 then
			q.n += 1 local da = q.n % 2 == 1
			local function f() G.dzwiek("rzmetal", 1, .7) G.dzwiek("zryw", .9, .6) G.wstrzas(3) for i = 0, 11 do local a = i * pi / 6 local r = da and 6.4 or 3 sypnij(w.x + cos(a) * r, w.y + sin(a) * r, .4, 1, { PAL.stalj, PAL.latarnia, PAL.beton }, 5) end end
			if da then Be.stozek(w.x, w.y, 0, 180, 8, 1, sila(w, 27, 33), w, f, { od = 3.8 }) else Be.strefa(w.x, w.y, 4.4, 1, sila(w, 27, 33), w, f) end
		end
		if w.t > .3 + (1 + fa) * 1.15 + .15 then zacznij(w, "bziaje") w.t = .7 end
	end
	-- aport! z dźwigu spada wielka kość, a on rusza po nią na oślep; przy kości zapomina o walce
	function A.baport(w, dt, dx, dy, d, fa, q)
		if not q.x then
			q.x, q.y = G.wolne(G.za(w, .6))
			q.p = { typ = "bkosc", x = q.x, y = q.y, z = 14, X0 = q.x, Y0 = q.y, X = q.x, Y = q.y, t = 0, dl = 1.05, spad = 14, po = function(X, Y) if w.hp > 0 then w.kosc = { typ = "bkosc", x = X, y = Y, z = 0, t = 0, dl = 4, stoi = true, kto = w } table.insert(N.poc, w.kosc) end end }
			table.insert(N.poc, q.p)
			Be.strefa(q.x, q.y, 2, 1.05, sila(w, 20, 25), w, function(X, Y) sypnij(X, Y, 1.4, 12, ZIEM, 6) G.dzwiek("rzdeska", 1.1, .7) G.wstrzas(3) end) G.dzwiek("g_zebatka", .8, 1.3)
		end
		obrot(w, G.kat(q.x - w.x, q.y - w.y), 400 * dt)
		if w.t > 1 and not q.tor then
			q.tor = true local x, y = q.x - w.x, q.y - w.y local l = max(.1, sqrt(x * x + y * y))
			w.rot = G.kat(x, y) Be.pas(w.x, w.y, w.rot, l + 1, 1.9, .7, 0, w)
		end
		if w.t > 1.7 then local x, y, ile = q.x, q.y, q.ile or 0 zacznij(w, "bbieg") w.q.x, w.q.y, w.q.ile = x, y, ile G.dzwiek("g_kroki", 1.1, 1.3) end
	end
	function A.bbieg(w, dt, dx, dy, d, fa, q)
		if not q.x then koniec(w, .3) return end
		local x, y = q.x - w.x, q.y - w.y local l = max(.01, sqrt(x * x + y * y)) local v = min(l, 19 * dt)
		local x0, y0 = w.x, w.y
		w.rot = G.kat(x, y) G.rusz(w, x / l * v, y / l * v) w.faza += dt * 24
		if g:NextNumber() < dt * 30 then G.kostka(w.x, w.y, .1, ZIEM[g:NextInteger(1, 3)], 4) end
		if not q.tr and d < w.r + 1.1 then q.tr = true G.boli(sila(w, 32, 39), x / l, y / l, 18, w) end
		if l < .5 or abs(w.x - x0) + abs(w.y - y0) < v * .3 or w.t > 2 then
			if w.kosc then w.kosc.t = w.kosc.dl w.kosc = nil end
			-- rozjuszony porywa kość i od razu leci druga
			local ile = q.ile + 1
			if ile < fa then zacznij(w, "baport") w.q.ile = ile else zacznij(w, "bchrup") end
		end
	end
	function A.bchrup(w) if w.t > 2.3 then koniec(w, .4) end end
	-- otrzepuje się z oleju: krople lecą kręgami, a każdy krąg w przerwy poprzedniego
	function A.botrzep(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		if not q.x then q.x = los(0, 6) Be.strefa(w.x, w.y, 3.2, .7, sila(w, 15, 19), w) end
		if q.n < 2 + fa and w.t > .7 + q.n * .5 then
			q.n += 1
			for i = 1, 10 do local a = q.x + (i + q.n % 2 * .5) * pi / 5 table.insert(N.poc, { typ = "bolej", x = w.x + cos(a) * 2, y = w.y + sin(a) * 2, z = .6, vx = cos(a) * 7, vy = sin(a) * 7, t = 0, dl = 1.9, dmg = sila(w, 15, 19), kto = w }) end
			G.dzwiek("g_plusk", .6, 1.4) G.dzwiek("rzmetal", .5, 1.2)
		end
		if w.t > .7 + (2 + fa) * .5 + .2 then koniec(w, .7) end
	end
	-- LEASHED: kręci łańcuchem nad głową i ciska nim po zaznaczonej linii. Trafiony kotek jest na smyczy (efekt "smycz"), a gdy chybi, ciężarek wbija się w ziemię i uwiązany jest Brutus. Najbardziej rozjuszony ma drugi rzut
	function A.bsmycz(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		local rzut = 1.35 - fa * .12
		local t, ost = w.t - q.n * (rzut + .75), q.n >= (fa == 3 and 1 or 0)
		if t < .45 then local x, y = G.za(w, .75) obrot(w, G.kat(x - w.x, y - w.y), 420 * dt)
		elseif not q.l then
			q.u, q.v = G.kier(w.rot)
			q.l = max(4, brzeg(w.x, w.y, q.u, q.v, min(13, max(8, d + 3))))
			Be.pas(w.x, w.y, w.rot, q.l, 1.05, rzut - .45, 0, w)
		elseif not q.p and t > rzut then
			local x, y, X, Y = w.x + q.u * 1.6, w.y + q.v * 1.6, w.x + q.u * q.l, w.y + q.v * q.l
			q.p = { typ = "bciezar", x = x, y = y, z = 1, vx = q.u * LANCV, vy = q.v * LANCV, t = 0, dl = (q.l - 1.6) / LANCV, r = 1.15, dmg = sila(w, 20, 25), kto = w, ef = "smycz", po = function(p, e) q.X, q.Y = p, e end }
			table.insert(N.poc, q.p)
			for i = 1, 9 do table.insert(N.poc, { typ = "bogniwo", x = x, y = y, z = 1, X0 = x, Y0 = y, X = X, Y = Y, t = 0, dl = q.p.dl + (ost and 3.2 or .1), r = i / 9, kto = w }) end
			G.dzwiek("rzmetal", 1.2, 1) G.dzwiek("rzut", 1, .6)
		elseif q.p then
			-- innego gracza gospodarz pyta o miejsce: czy ciężarek przeleciał przez niego, gdy nie robił przewrotu
			if kot.hp > 0 and kot.niet <= 0 and kot.anim ~= "zryw" and not kot.blok and (kot.x - q.p.x) ^ 2 + (kot.y - q.p.y) ^ 2 < 1.3 then q.tr = true end
			if q.X then
				if q.tr or q.p.t < q.p.dl and not kot.blok and not G.wysokie(q.X, q.Y) then w.zlap = G.czas() koniec(w, .3) return end
				sypnij(q.X, q.Y, 1, 14, ZIEM, 6) G.dzwiek("uderzenie", 1, .6) G.wstrzas(4)
				if ost then local X, Y = q.X, q.Y zacznij(w, "buwiaz") w.q.X, w.q.Y = X, Y else q.n += 1 q.l, q.p, q.X = nil, nil, nil end
			end
		end
	end
	-- uwiązany: rzuca się do kotka, a łańcuch szarpie go z powrotem; przez ten czas nie atakuje
	function A.buwiaz(w, dt, dx, dy, d, fa, q)
		if not q.x then q.x, q.y, q.n = w.x, w.y, 0 end
		local e = w.t % .6
		obrot(w, G.cel(w, dx, dy), 260 * dt)
		local x, y = G.kier(w.rot)
		if e < .2 then G.rusz(w, x * 6 * dt, y * 6 * dt) if g:NextNumber() < dt * 30 then G.kostka(w.x, w.y, .1, ZIEM[g:NextInteger(1, 3)], 4) end
		else local h = 1 - math.exp(-9 * dt) G.rusz(w, (q.x - w.x) * h, (q.y - w.y) * h) end
		if w.t > q.n * .6 + .2 then q.n += 1 G.dzwiek("bron", .9, .8) G.wstrzas(1.6) end
		if w.t > 3 - fa * .2 then
			if q.X then sypnij(q.X, q.Y, 1, 12, ZIEM, 7) end
			G.dzwiek("rzmetal", 1, .8) koniec(w, .5)
		end
	end
	function A.ryczy(w, dt, dx, dy, d, fa, q)
		if not q.r then q.r = true w.susy, w.kosc = nil, nil G.dzwiek("wielkie", 1, .8) G.wstrzas(6) G.krag(w.x, w.y, 5, .6) end
		if w.t > .7 and not q.w then q.w = true N.przywolaj(w, fa, "szop") N.przywolaj(w, fa - 1, "pies") end
		if w.t > 1.3 then koniec(w, .2) end
	end
	RU.brutus = Kn.mozg(N, { A = A, st = { .66, .33 }, blisko = "bgryz", zas = 5, v = 4.6, LI = { { "sklad", 3, 40 }, { "szczeka", 2, 40 }, { "baport", 3, 40 }, { "blancuch", 0, 9 }, { "botrzep", 0, 40 }, { "bsmycz", 0, 13, 1, function(w) return G.czas() - (w.zlap or -99) > 9 end } } })
	RU.kontener = N.gniazdo
end

-- ---------- który obrazek ----------
function Z.rysuj(w, duszek, czas, r)
	local ty, st = w.typ, w.stan
	if ty == "szop" then
		local an, f = "stoi", floor(czas * 4 + w.faza) % 4
		if st == "idzie" then an, f = "idzie", floor(w.faza) % 8 elseif st == "sklad" then an, f = "bije", min(2, floor(w.t / .13)) elseif st == "gryzie" then an, f = "bije", 3 + min(2, floor(w.t / .14)) end
		return duszek(`Zs{an}{r}{f}`, Z.szop, r * 22.5, an, f)
	elseif ty == "wrona" then
		local f = st == "pikuje" and 4 or st == "ziemia" and 5 + floor(w.t * 5) % 2 or floor(czas * 9 + w.faza) % 4
		return duszek(`Zw{r}{f}`, Z.wrona, r * 22.5, f)
	elseif ty == "opona" then
		local l = st == "oglusz"
		local f = l and floor(czas * 5) % 2 or floor(w.faza) % 4
		return duszek(`Zo{r}{f}{l}`, Z.opona, r * 22.5, f, l)
	elseif ty == "kontener" then
		local f, z = w.drzy and w.drzy > 0 and floor(czas * 16) % 4 or 0, w.hp < w.mhp * .5 and 2 or 1
		return duszek(`Zk{f}{z}`, Z.kontener, f, z)
	end
	local an, f = "stoi", floor(czas * 4 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8
	elseif st == "sklad" or st == "skok" then an, f = st, 0
	elseif ty == "brutus" and st ~= "stoi" then
		local t = w.t
		if st == "ryczy" then an, f = "wyje", floor(czas * 7) % 2
		elseif st == "szczeka" then local e = t % .85 an, f = "szczeka", e > .68 and 0 or e < .12 and t > .8 and 0 or 1
		elseif st == "bgryz" then an, f = "bije", t < .57 and min(2, floor(t / .16)) or t < .66 and 3 or t < .76 and 4 or 5
		elseif st == "bszarpie" then if t < 1.1 then an, f = "czai", floor(t * 12) % 2 elseif t < 1.7 then an, f = "szarpie", floor((t - 1.1) * 13) % 2 else an, f = "szarpie", 2 end
		elseif st == "bziaje" then an, f = "ziaje", floor(t * 7) % 2
		elseif st == "blancuch" then local e = (t - .3) % 1.15 an, f = "kreci", (t < 1.3 or t > 2.5 and t < 3.65) and (e > .5 and 2 or 0) or 4 f += floor(t * 14) % 2
		elseif st == "baport" then if t < 1 then an, f = "siad_", floor(t * 7) % 4 else an, f = "czai", floor(t * 12) % 2 end
		elseif st == "bbieg" then an, f = "idzie", floor(w.faza) % 8
		elseif st == "bchrup" then an, f = "gryzie_", floor(t * 6) % 4
		elseif st == "botrzep" then an, f = "otrzep", floor(t * 15) % 2
		elseif st == "bsmycz" then
			local rz = 1.35 - (w.fazaB or 1) * .12 local e = t % (rz + .75)
			if e < rz then an, f, r = "wija", floor(e * e * 9 + e * 7) % 6, r // 2 * 2 else an, f = "bije", e < rz + .12 and 3 or e < rz + .3 and 4 or 5 end
		elseif st == "buwiaz" then an, f, r = "ciagnie", (t % .6 < .2 and 0 or 1) + floor(t / .6) % 2 * 2, r // 2 * 2
		elseif st == "bpies" then an, f = w.an, w.fr
		elseif st == "bpusto" then return nil end
	elseif st == "bije" then local prz = .5 an, f = "bije", w.t < prz and min(2, floor(w.t / prz * 3)) or min(5, 3 + floor((w.t - prz) / .1))
	end
	return duszek(`Zp{ty}{an}{r}{f}`, Z.pies, r * 22.5, an, f, ty == "brutus" and 3.5 or 1.5, PSY[ty])
end
Z.PSY = PSY
-- Brutus pokonany: pęka mu łańcuch, przewraca się na plecy i macha łapami, dostaje kość i szczęśliwy wyskakuje z placu
Z.SMIERC.brutus = { dl = 4, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.t, w.stan = t, "bpies"
	local function poza(an, f) w.an, w.fr = an, f end
	if t < .5 then
		poza("ziaje", floor(t * 10) % 2)
		if N.raz("bum") then G.dzwiek("g_wilk", 1.2, .6) G.wstrzas(6) if w.kosc then w.kosc.t = w.kosc.dl w.kosc = nil end end
		if t > .3 and N.raz("lancuch") then G.dzwiek("rzmetal", 1.4, .8) G.dzwiek("bron", 1, 1.2) N.pyl(w.x, w.y, 1.4, 10, N.ISK, 8, 2.4) end
	elseif t < 1.65 then
		w.rot = 0 poza("plecy", floor(t * 8) % 4)
		if N.raz("pad") then G.dzwiek("pada", 1.2, .7) G.dzwiek("g_wilk", .8, 1.6) G.wstrzas(7) N.pyl(w.x, w.y, 2.2, 12, N.ZIEM, 6) end
		if N.raz("h" .. floor(t / .22)) then N.pyl(w.x, w.y, .8, 2, { PAL.roz, PAL.czerj, PAP }, 4, 2.6) end
	elseif t < 2.75 then
		w.rot = 45
		poza(t < 2.2 and "siad" or "siadk", floor(t * 9) % 4)
		if N.raz("kosc") then G.dzwiek("g_wilk", .9, 1.4) table.insert(G.poc(), { wy = true, typ = "bkosc", x = w.x + 1.9, y = w.y - 1.9, z = 9, t = 0, dl = .165, stoi = true, fr = function(p) local e = min(1, p.t / .1) p.z = 9 * (1 - e * e) return 0 end }) end
		if t > 2 and N.raz("spadla") then G.dzwiek("rzdeska", 1, .8) N.pyl(w.x + 1.9, w.y - 1.9, .6, 8, N.ZIEM, 4) end
		if t > 2.2 and N.raz("ma") then G.dzwiek("g_aligator", .6, 1.4) end
	else
		local e = min(1, (t - 2.75) / .75)
		if e < 1 then
			w.rot = 225 w.x, w.y, w.z = w.sx - 9 * e, w.sy + 9 * e, sin(e * pi * .8) * 6 poza("skokk", 0)
			if N.raz("hop") then G.dzwiek("zryw", 1, .7) G.dzwiek("g_wilk", 1, 1.3) N.pyl(w.sx, w.sy, 1.4, 14, N.ZIEM, 5) end
		else
			w.stan, w.x, w.y, w.z = "bpusto", w.sx, w.sy, 0
			if N.raz("poszedl") then G.dzwiek("rozpad", .6, 1.1) N.pyl(w.sx - 9, w.sy + 9, 1.4, 12, N.ZIEM, 5) end
		end
	end
end }
-- co policzyć zawczasu, gdy kotek jedzie na złomowisko
function Z.zadania(l, duszek)
	for r = 0, 15 do
		for an, n in { idzie = 8, bije = 6, stoi = 4 } do for f = 0, n - 1 do table.insert(l, function() duszek(`Zs{an}{r}{f}`, Z.szop, r * 22.5, an, f) end) end end
		for f = 0, 6 do table.insert(l, function() duszek(`Zw{r}{f}`, Z.wrona, r * 22.5, f) end) end
		for f = 0, 3 do table.insert(l, function() duszek(`Zo{r}{f}false`, Z.opona, r * 22.5, f, false) end) end
		for an, n in { idzie = 8, stoi = 4, sklad = 1, skok = 1, bije = 6 } do for f = 0, n - 1 do table.insert(l, function() duszek(`Zppies{an}{r}{f}`, Z.pies, r * 22.5, an, f, 1.5, PSY.pies) end) end end
	end
	for r = 0, 14, 2 do for an, n in { wija = 6, ciagnie = 4 } do for f = 0, n - 1 do table.insert(l, function() duszek(`Zpbrutus{an}{r}{f}`, Z.pies, r * 22.5, an, f, 3.5, PSY.brutus) end) end end end
	for f = 0, 8 do table.insert(l, function() duszek("bebogniwo" .. f, Z.POC.bogniwo, f) if f < 8 then duszek("bebciezar" .. f, Z.POC.bciezar, f) end end) end
end
return Z
