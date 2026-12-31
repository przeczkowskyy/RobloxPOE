--!native
--!optimize 2
-- SIEGE PASS, część druga: wygląd BIG BERTHY (chodząca katapulta z załogą szczurów) i jej amunicji. Walka jest w Sre4p1b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre4n)
local M = { POC = {}, ILE = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, KRE = PAL.tusz, PAL.papier, PAL.krem
local DR, DC, DJ, ST, SC, SJ = PAL.srdre, PAL.srdrec, PAL.srdrej, PAL.srzel, PAL.srzelc, PAL.srzelj
local HE, HC, HJ, GR, GC, SAD, ZL = PAL.srher, PAL.srherc, PAL.srherj, PAL.srgra, PAL.srgrac, PAL.s4sad, PAL.s4zlo
local kr, tar, walec, oko, iks, reka, lina, chod, dus = H.kr, H.tar, H.walec, H.oko, H.iks, H.reka, H.lina, H.chod, H.d

-- ---------- amunicja (rysowana w łyżce i w locie) ----------
-- krowa: ok. 12 na 9; o = uchwyt, stoi na z = 0. min_ = mina: 0 spokojna, 1 zdziwiona
local function krowa(o, min_, nogi)
	if nogi ~= false then for q = -1, 1, 2 do for p = -1, 1, 2 do o:m(q * 2.4, p * 3.6, 0, 1.6, 1.6, 3.2, PAP) o:m(q * 2.4, p * 3.6, 0, 1.8, 1.8, 1, SAD) end end end
	local b = o:at(0, 0, .3) b:m(0, 0, 0, 7, 11, 5.6, PAP) b:m(0, .4, 5.2, 5.4, 9, .8, PAP) b:m(3.2, 2, 2, 1, 4.4, 3.8, SAD) b:m(-3.2, -2, 1, 1, 4, 3.4, SAD) b:m(1.6, 1.6, 5.4, 3.4, 4, .9, SAD) b:m(0, 4.6, -.7, 2.4, 2, 1.2, PAL.s4koz)
	b:m(0, 5.7, 3, .8, .8, 2.4, PAP) b:m(0, 6, .4, 1.2, 1, 2.8, SAD)
	local h = b:at(0, -.62, .3) h:m(0, 0, 0, 5.2, 4.4, 4.8, PAP) h:m(-1.5, -.1, 1.8, 2.4, 4.6, 3.1, SAD) h:m(0, -2.7, -.2, 4.8, 2, 2.6, PAL.s4koz) for q = -1, 1, 2 do h:m(q * 1.2, -3.8, .8, .8, .3, .9, SAD) h:m(q * 3.6, .4, 3, 2.4, 1.2, 1.4, PAP) h:m(q * 1.8, .4, 4.7, 1, 1, 1.4, PAL.s4kos) if min_ == 1 then h:m(q * 1.3, -2.4, 2.5, 1.7, .4, 2.1, PAP) h:m(q * 1.3, -2.7, 3.1, .8, .3, .9, INK) else h:m(q * 1.3, -2.4, 2.7, 1.3, .4, 1.3, PAP) h:m(q * 1.3, -2.7, 2.7, .8, .3, .9, INK) end end
	if min_ == 1 then h:m(0, -3.8, -.1, 1.4, .3, .7, HC) end b:m(0, -4.8, -.4, 1.8, 1.4, 1.8, ZL)
end
local function ul(o) kr(o, 0, 0, 0, 7.6, 2, PAL.srslo) kr(o, 0, 0, 1.8, 9, 2.2, PAL.srsloc) kr(o, 0, 0, 3.8, 9.2, 2, PAL.srslo) kr(o, 0, 0, 5.6, 7.8, 1.8, PAL.srsloc) kr(o, 0, 0, 7.2, 5.4, 1.4, PAL.srslo) kr(o, 0, 0, 8.4, 2.6, 1, PAL.srsloc) o:m(0, -4.6, 1.4, 2.4, .6, 2, INK) for q = -1, 1, 2 do o:m(q * 1.8, -4.7, 4, 1.4, .5, 1.6, PAP) o:m(q * 1.6, -5, 4.2, .7, .3, .8, INK) o:at(q * .18, -.5, .62, 0, 1, 0, q * 24):m(0, 0, 0, 2, .4, .6, INK) end end
local function beczka(o, pali, f) kr(o, 0, 0, 0, 7.4, 2.4, DR) kr(o, 0, 0, 2.2, 8.6, 4, DJ) kr(o, 0, 0, 6, 7.4, 2.4, DR) kr(o, 0, 0, 1.8, 8.8, .9, SC) kr(o, 0, 0, 5.8, 8.8, .9, SC) kr(o, 0, 0, 8.3, 5.6, .3, SAD) o:m(0, -4.3, 2.8, 3.4, .5, 2.8, PAP) o:m(0, -4.5, 3.4, 1.6, .4, 1.6, SAD) if pali then kr(o, 0, 0, 8.4, 4.4, 1.6, PAL.s4law) o:m(({ 0, .6, 0, -.6 })[(f or 0) % 4 + 1], 0, 9, 2.6, 2.6, 3.4, PAL.s4lawj) end end
local function glaz(o) kr(o, 0, 0, 0, 9, 2.6, PAL.s4skac) kr(o, 0, 0, 2.2, 11.4, 4.4, PAL.s4ska) kr(o, 0, 0, 6.2, 9, 2.4, PAL.s4skaj) kr(o, .4, .4, 8.4, 5.4, 1, PAL.s4skaj) o:m(3.6, -3.4, 2.6, 3, 2.4, 2.6, PAL.s4skaj) o:m(-3.4, -3.8, 4, 2.6, 1.6, 2, PAL.s4skac) o:m(-1, 1, 8.9, 4, 3, .6, PAL.s4mch) end
M.krowaM, M.ulM, M.beczkaM, M.glazM = krowa, ul, beczka, glaz

-- ---------- szczur z załogi ----------
-- poza: "stoi", "macha" (chorągiewką), "pcha", "drze" (łapy w górę), "leci"; co = 1 kapitan w kapeluszu, 2 i 3 ładowniczy w hełmach
local function szczurek(o, x, y, z, k, rot, poza, f, co)
	local s = o:at(x * .1, y * .1, z * .1, rot or 0, k or 1) local FU, FJ = co == 2 and PAL.szczurj or PAL.szczur, PAL.szczurj
	local l, p, bob = -20, -20, 0 if poza == "macha" then p = f % 2 == 0 and -150 or -176 l = -40 elseif poza == "pcha" then l, p = -84, -84 elseif poza == "drze" or poza == "leci" then l, p, bob = -160 - f % 2 * 16, -160 + f % 2 * 16, f % 2 * .5 end
	for q = -1, 1, 2 do s:m(q * 1.2, poza == "leci" and q * 1.4 or 0, 0, 1.4, 2.4, 1.8, PAL.roz) end
	local b = s:at(0, 0, (1.6 + bob) * .1, 0, 1, poza == "pcha" and 14 or 0) b:m(0, 0, 0, 4.2, 3.6, 3.8, co == 1 and GR or co == 2 and HE or PAL.srzie) b:m(0, -1.9, .6, 1, .4, 2.6, co == 1 and ZL or PAP) lina(b, 0, 2, .6, 0, 6, 2, .8, 4, .7, PAL.roz)
	local h = b:at(0, 0, .36, 0, 1, poza == "leci" and -10 or 0) h:m(0, 0, 0, 4.6, 4, 3.4, FU) h:m(0, -2.6, .2, 2.4, 1.8, 1.7, FJ) h:m(0, -3.7, 1.1, 1, .6, .8, PAL.roz) for q = -1, 1, 2 do oko(h, q * 1.3, -2.1, 1.4, 1.1, poza == "leci" and 1.9 or 1.4) tar(h, q * 2.7, .5, 2.8, 2.3, .7, FU) tar(h, q * 2.7, .1, 2.8, 1.3, .7, PAL.roz) end
	if co == 1 then h:m(0, .2, 3.2, 6.4, 4.4, .8, GC) h:m(0, .4, 3.8, 4, 3, 1.6, GR) h:m(1.6, 1, 4.4, .7, 1.8, 2, HE) h:m(0, -1.4, 3.8, 1.2, .4, 1.2, ZL) else kr(h, 0, .2, 3.1, 4.8, 1.2, ST) h:m(0, .2, 4.2, 2.6, 2.6, .8, SJ) end
	for q = -1, 1, 2 do local a = reka(b, q, 2.3, 3.4, q > 0 and p or l, 10, co == 1 and GR or FU, PAL.roz, 1.2, 2.2) if poza == "macha" and q > 0 then local w = a:at(0, 0, 0, 0, 1, -p) w:m(0, 0, -1, .6, .6, 9, DJ) w:m(2.4, 0, 4.6, 4.4, .4, 3.2, HE) w:m(2.4, -.2, 5.4, 1.6, .4, 1.6, PAP) end end
	return s
end

-- ---------- BIG BERTHA ----------
-- an: stoi 4, idzie 8, ladunek 12 (f // 2 = co w łyżce: 1 krowa, 2 ul, 3 beczka, 4 głaz, 5 szczury, 0 wszystko naraz), strzal 3, lyzka 4 (0-1 zamach, 2 wbita, 3 podnosi), tupie 2, oglusz 4, krzyk 4, stos 3 (udaje stertę drewna), pada 3
function M.berta(rot, an, f)
	local o = R.model(rot, 2.3)
	local s, bob, prze, k, zal, mina, am, leg = 0, 0, 0, -10, "stoi", 0, 0, 5
	if an == "ladunek" then am = floor(f / 2) k = -24 bob = f % 2 * .3 zal = "macha" if am == 0 then am = 6 end mina = 1
	elseif an == "strzal" then k = ({ 64, 128, 112 })[f + 1] prze = ({ 9, -5, -2 })[f + 1] zal = "drze" mina = 2
	elseif an == "lyzka" then k = ({ -34, 30, 206, 188 })[f + 1] prze = ({ -9, -5, 12, 6 })[f + 1] bob = ({ .6, 1, -.8, 0 })[f + 1] mina = f == 2 and 2 or 1 zal = f == 2 and "drze" or "stoi"
	elseif an == "tupie" then bob = f == 0 and 3 or -.8 leg = f == 0 and 8 or 4.2 prze = f == 0 and -8 or 2 mina = 2 zal = "drze"
	elseif an == "oglusz" then k = 150 + ({ 0, 6, 10, 4 })[f + 1] prze = ({ 0, 2, 0, -2 })[f + 1] bob = -1.6 leg = 3.4 mina = 3 zal = nil
	elseif an == "krzyk" then k = 60 + f % 2 * 24 prze = -7 mina = 2 zal = "drze" bob = f % 2 * .5
	elseif an == "stos" then k = 0 leg = 0 bob = -5 mina = f == 0 and 4 or 1 zal = f == 2 and "stoi" or nil
	elseif an == "pada" then k = ({ 96, 176, 184 })[f + 1] leg = ({ 3, 0, 0 })[f + 1] bob = ({ -2, -5, -5 })[f + 1] prze = ({ -6, 3, 0 })[f + 1] mina = 3 zal = nil
	else s, bob = chod(an, f, .4, 1.4) k = -10 + bob * 3 if an == "idzie" then prze = s * 2 end end
	-- cztery krótkie nogi w podkutych butach
	if leg > 0 then for q = -1, 1, 2 do for p = -1, 1, 2 do local u = s * q * p local z = max(0, u) * 2.6 + (an == "tupie" and f == 0 and p < 0 and 3 or 0) o:m(q * 6, p * 6 - u * 2.6, z + 1.6, 3, 3, leg - z * .5 + 1, DC) o:m(q * 6, p * 6 - u * 2.6 - .7, z, 4.2, 5.6, 1.9, SC) o:m(q * 6, p * 6 - u * 2.6 - 2.8, z + .4, 4.4, 1.4, 1.2, SJ) end end end
	local b = o:at(0, 0, (5.6 + bob) * .1, 0, 1, prze, an == "idzie" and s * 3 or 0)
	-- rama
	for q = -1, 1, 2 do b:m(q * 6.4, 0, 0, 2.6, 21, 3, DR) b:m(q * 6.4, 0, .6, 3, 1.2, 1.8, SC) b:m(q * 6.4, 7, .6, 3, 1.2, 1.8, SC) for i = 0, 2 do b:m(q * 7.8, -7 + i * 6.6, 1, .5, 1, 1, SJ) end end
	b:m(0, 9.4, -.2, 15.4, 2.4, 3.2, DC) b:m(0, 2, .2, 11, 2.4, 2.2, DC) b:m(0, -3, .3, 11, 1.8, 1.8, DR) b:m(0, 5.6, 2.4, 10, 6, .7, DJ)
	-- kozły po bokach i belka oporowa z poduszką
	for q = -1, 1, 2 do b:at(q * .64, -.1, .28, 0, 1, 24):m(0, 0, 0, 1.8, 2, 13, DR) b:at(q * .64, .34, .28, 0, 1, -8):m(0, 0, 0, 1.6, 1.8, 12, DC) b:m(q * 6.4, -3.2, 13.6, 2.6, 3, 2.2, SC) end
	b:m(0, -3.4, 13.8, 15, 2.6, 2.4, DR) walec(b, 0, -2, 15, 4, 7, HE) b:m(0, -4, 14.4, 3, .5, 1.4, ZL)
	-- twarz z przodu: deska z oczami, szminka, kokarda
	local t = b:at(0, -.98, -.24, 0, 1, -4) t:m(0, 0, 0, 14.6, 1.8, 10.4, DJ) for i = 0, 2 do t:m(0, -.2, 3.2 + i * 3.4, 14.8, 1.7, .4, DC) end for q = -1, 1, 2 do t:m(q * 6.8, -.4, .6, 1.4, 1.8, 9.4, SC) t:m(q * 6.8, -1.4, 1.4, .8, .4, .8, SJ) t:m(q * 6.8, -1.4, 8, .8, .4, .8, SJ) end
	for q = -1, 1, 2 do
		if mina == 3 then iks(t, q * 3, -1.4, 5.4, 3) elseif mina == 4 then t:m(q * 3, -1.3, 5.6, 3.2, .5, .7, INK) for i = -1, 1 do t:m(q * 3 + i * 1.1, -1.5, 5, .4, .4, .8, INK) end
		else t:m(q * 3, -1.2, 4.4, 3.6, .7, 3.6, PAP) t:m(q * (2.8 - (an == "ladunek" and .3 or 0)), -1.7, 4.8, 1.7, .5, 2.2, INK) t:m(q * 2.6 - .5, -2, 6, .7, .4, .7, PAP) t:at(q * .3, -.14, .82, 0, 1, 0, -q * (mina > 0 and 24 or 6)):m(0, 0, .2, 4.4, .8, 1, SAD) for i = 0, 2 do t:at(q * (.38 + i * .06), -.14, .76, 0, 1, 0, q * (26 + i * 22)):m(0, 0, 0, .5, .5, 1.6, INK) end end
		t:m(q * 5.2, -1.2, 2.6, 1.6, .5, 1, HJ)
	end
	if mina == 2 then t:m(0, -1.3, .4, 6, .7, 3.2, HC) t:m(0, -1.6, .7, 4.8, .5, 2.4, INK) for i = -1, 1 do t:m(i * 1.5, -1.8, 2.3, 1, .4, .9, PAP) end elseif mina == 3 then t:m(0, -1.3, 1.4, 4, .6, 1.2, HC) t:m(1.2, -1.6, .2, 1.4, .5, 1.6, HJ) else t:m(0, -1.3, 1.6, 4.6, .6, 1.4, HE) t:m(0, -1.6, 2.1, 3.6, .4, .4, HC) for q = -1, 1, 2 do t:m(q * 1.1, -1.4, 2.8, 1.4, .5, .6, HE) end end
	local kk = t:at(-.5, -.04, 1.04, 0, 1, 0, -10) for q = -1, 1, 2 do kk:at(0, 0, .08, 0, 1, 0, q * 62):m(0, -.6, .6, 2.8, 1.4, 3.4, HE) end kk:m(0, -1, -.2, 1.6, 1.8, 1.6, HJ)
	-- skręcona lina i ramię z łyżką; k: -24 naciągnięte, 128 po strzale, 206 w ziemi przed nią
	walec(b, 0, 1.6, 4.6, 4.4, 10, KRE) for i = -2, 2 do walec(b, i * 2.2, 1.6, 4.6, 4.8, .7, PAL.srtync) end
	local a = b:at(0, .16, .46, 0, 1, k)
	a:m(0, 6.4, -1.3, 2.4, 15, 2.6, DR) a:m(0, 5, 1, 1, 12, .5, DC) for i = 0, 2 do a:m(0, 3 + i * 4.6, -1.5, 2.8, 1.2, 3, SC) end
	kr(a, 0, 17, -1.6, 10.4, 1.4, DC) kr(a, 0, 17, -.4, 11.6, 1.6, DJ) kr(a, 0, 17, 1, 9, .3, DC) a:m(0, 17, -2.4, 2, 9, 1.2, SC)
	if am > 0 then
		local u = a:at(0, 1.7, .12, 0, 1, -k)
		if am == 1 then krowa(u:at(0, 0, 0, 90), 0) elseif am == 2 then ul(u) elseif am == 3 then beczka(u) elseif am == 4 then glaz(u) elseif am == 5 then szczurek(u, -2.6, 0, 0, 1, 0, "drze", f, 3) szczurek(u, 2.6, .8, 0, 1, 0, "drze", f + 1, 2)
		else glaz(u) beczka(u:at(0, 0, .92, 0, .9)) krowa(u:at(0, 0, 1.68, 90, .9), 1) ul(u:at(0, 0, 2.5, 0, .7)) end
	end
	-- załoga: kapitan na belce, dwóch ładowniczych z tyłu
	if zal then
		szczurek(b, 4.6, -3.2, 16.2, 1.15, 0, zal, f, 1)
		if am ~= 5 and an ~= "idzie" then szczurek(b, -5.6, 7, 3.1, 1.1, zal == "macha" and -30 or 0, zal == "macha" and "pcha" or zal, f, 2) szczurek(b, 5.6, 7.6, 3.1, 1.1, zal == "macha" and 30 or 0, zal == "macha" and "pcha" or zal, f + 1, 3) elseif an == "idzie" then szczurek(b, -5.6, 7, 3.1, 1.1, 0, "stoi", f, 2) szczurek(b, 5.6, 7.6, 3.1, 1.1, 0, "stoi", f, 3) end
	end
	if an == "oglusz" or an == "pada" then for i = 0, 3 do local v = i * pi / 2 + f * .4 o:m(cos(v) * 9, sin(v) * 7 - 4, 22 + i % 2 * 2, 1.8, 1.8, 1.8, ZL) end end
	if an == "stos" and f == 0 then for i = 0, 2 do o:m(3 + i * 1.6, -10, 12 + i * 3.4, 1.6 + i * .6, .6, .5, PAP) o:m(3.4 + i * 1.6, -10, 13.4 + i * 3.4, 1.6 + i * .6, .6, .5, PAP) end end
	return dus(o, { prog = .56 })
end

-- ---------- w locie i na ziemi ----------
-- krowa: f 0-3 koziołkuje w powietrzu, 4-7 ślizga się na brzuchu i kręci, 8-9 stoi i się rozgląda, 10-11 idzie obrażona
function M.krowaP(f)
	local o
	if f < 4 then o = R.model(45 + f * 30, 2) krowa(o:at(0, 0, .5, 0, 1, f * 90), 1) elseif f < 8 then o = R.model(45 + (f - 4) * 90, 2) krowa(o, 1, false) for i = 0, 5 do local a = i * pi / 3 + f o:m(cos(a) * 8, sin(a) * 8, 0, 2, 2, 1.6, PAL.s4ziej) end elseif f < 10 then o = R.model(30 + (f - 8) * 30, 2) krowa(o, 0) else o = R.model(-45, 2) krowa(o:at(0, 0, (f - 10) * .06, 0, 1, 0, (f - 10) * 6 - 3), 0) end
	return R.duszek(o, { prog = .5, hatch = true })
end
function M.ulP(f) local o = R.model(45 + f * 45, 2) ul(o:at(0, 0, .3, 0, 1, f * 45 - 60)) return R.duszek(o, { prog = .5, hatch = true }) end
-- beczka: r = kierunek toczenia (leży w poprzek), f = obrót; pali = smoła się pali
function M.beczkaP(r, f, pali)
	local o = R.model(r * 22.5, 2) local b = o:at(0, 0, .44, 0, 1, -f * 45) walec(b, 0, 0, 0, 7.4, 9.6, DR) walec(b, 0, 0, 0, 8.6, 5.4, DJ) for q = -1, 1, 2 do walec(b, q * 2.8, 0, 0, 8.9, 1, SC) end b:m(0, 0, 3.6, 7, 2.4, 1, PAP) b:m(4.9, 0, -2, .3, 4, 4, DC)
	if pali then for i = 0, 2 do o:m(-2.6 + i * 2.6, 1, 8 + (i + f) % 2 * 1.2, 2.4, 2.4, 2.6, i % 2 == 0 and PAL.s4law or PAL.s4lawj) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
function M.glazP(f) local o = R.model(45, 2.3) glaz(o:at(0, 0, .4, f * 40, 1, f * 50)) return R.duszek(o, { prog = .55, hatch = true }) end
-- krater z głazem w środku
function M.krater(f) local o = R.model(45, 2.3) for i = 0, 11 do local a = i * pi / 6 o:at(cos(a) * 1.02, sin(a) * 1.02, 0, i * 30):m(0, 0, 0, 3.4, 5.6, 1.4 + i % 3 * .7, i % 2 == 0 and PAL.s4ziec or PAL.s4skac) end glaz(o:at(0, 0, -.3, 20)) return R.duszek(o, { prog = .5, hatch = true }) end
function M.pszczola(f) local o = R.model(45 + (f > 1 and 180 or 0), 1.5) o:m(0, 0, 1, 2, 3.2, 2, ZL) o:m(0, .2, 1, 2.1, .8, 2.1, INK) o:m(0, -1.5, 1.4, 1.5, .5, 1, INK) for q = -1, 1, 2 do o:at(q * .08, 0, .3, 0, 1, 0, -q * (f % 2 * 50 + 10)):m(q * 1.2, 0, 0, 2, 1.4, .3, PAP) end o:m(0, 2, 1.6, .5, .8, .5, INK) return R.duszek(o, { prog = .35 }) end
-- chorągiewka celu: powiewa; f 4-5 = wbija ją szczur
function M.cel(f) local o = R.model(20, 1.7) o:m(0, 0, 0, 3, 3, .8, SAD) o:m(0, 0, 0, .9, .9, 15, DJ) o:m(0, 0, 15, 1.6, 1.6, 1.4, ZL) for i = 0, 3 do o:m(1.6 + i * 1.8, sin(i * 1.1 + f * 1.57) * .7, 9 + (i > 2 and .8 or 0), 1.9, .5, 5 - (i > 2 and 1.6 or 0), i % 2 == 0 and HE or PAP) end if f > 3 then szczurek(o, -3, -2, 0, 1.3, 0, "drze", f, 2) end return R.duszek(o, { prog = .4 }) end
-- szczur wystrzelony z katapulty: 0-1 leci, 2-3 opada pod parasolką
function M.szczurP(f) local o = R.model(45, 1.6) if f < 2 then szczurek(o:at(0, 0, .6, 0, 1, 80 + f * 180), 0, 0, 0, 1.2, 0, "leci", f, 3) else local s = szczurek(o, 0, 0, 0, 1.2, 0, "leci", f, 3) s:m(1.4, 0, 6, .7, .7, 8, DC) kr(s, 1.4, 0, 13, 12, 1.4, HE) kr(s, 1.4, 0, 14.2, 8, 1.2, PAP) kr(s, 1.4, 0, 15.2, 4, 1, HE) end return R.duszek(o, { prog = .45 }) end
-- załogant biegnący z powrotem do Berthy. an: idzie 8, stoi 4, bije 3 (hełmem w kolano)
function M.zaloga(rot, an, f) local o = R.model(rot, 1.65) local s = an == "idzie" and sin(f / 8 * 2 * pi) or 0 local q = szczurek(o, 0, 0, an == "idzie" and abs(cos(f / 8 * 2 * pi)) * 1 or 0, 1.2, 0, an == "idzie" and "drze" or an == "bije" and "pcha" or "stoi", f, 3) for p = -1, 1, 2 do o:m(p * 1.5, -s * p * 2.4, 0, 1.8, 3, 1.4, PAL.roz) end if an == "bije" then q:m(0, -5 - f, 3, 1, 5, 1, DJ) end return dus(o, { prog = .42 }) end
-- drobny gruz do zagrody ogniowej
function M.gruz(f) local o = R.model(45 + f * 30, 1.6) local b = o:at(0, 0, .3, 0, 1, f * 45) local k = f % 4 if k == 0 then b:m(0, 0, -1, 3.4, 3, 2.6, PAL.s4ska) b:m(0, 0, 1.4, 2, 2, .8, PAL.s4skaj) elseif k == 1 then kr(b, 0, 0, -1, 4, 2, ST) b:m(2.6, 0, 0, 2.4, .8, .6, SC) elseif k == 2 then b:m(0, 0, -1, 2.4, 2.4, 3, HE) b:m(0, 0, 1.8, 1, 1, 1.6, PAL.srzie) else b:m(0, 0, -.6, 5, 1.4, 1.2, DJ) b:m(2.2, 0, -1, 1, 1, 2.2, DC) end return R.duszek(o, { prog = .4 }) end

M.POC = { s4krowa = M.krowaP, s4ulP = M.ulP, s4glazP = M.glazP, s4krater = M.krater, s4pszcz = M.pszczola, s4cel = M.cel, s4szczP = M.szczurP, s4gruz = M.gruz }
M.ILE = { s4krowa = 12, s4ulP = 8, s4glazP = 8, s4krater = 1, s4pszcz = 4, s4cel = 6, s4szczP = 4, s4gruz = 8 }
for r = 0, 15 do for p = 0, 1 do M.POC[`s4bec{p}_{r}`] = function(f) return M.beczkaP(r, f % 8, p == 1) end M.ILE[`s4bec{p}_{r}`] = p == 0 and r % 2 == 0 and 8 or 1 end end

M.WYG = {
	s4berta = { f = M.berta, n = { stoi = 4, idzie = 8, ladunek = 12, strzal = 3, lyzka = 4, tupie = 2, oglusz = 4, krzyk = 4, stos = 3, pada = 3 }, osiem = { ladunek = true, tupie = true, oglusz = true, krzyk = true, stos = true, pada = true, strzal = true }, nie = { stos = true, pada = true } },
	s4zaloga = { f = M.zaloga, n = { stoi = 4, idzie = 8, bije = 3 }, osiem = { bije = true, stoi = true }, st = { s4wali = { "bije", 3, .12 } } },
}
return M
