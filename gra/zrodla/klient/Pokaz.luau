--!native
--!optimize 2
-- Pokaz: mały filmik nad kartą heksu w drzewku. Kotek na scence robi dokładnie to, co daje heks: bije mocniej, mrozi, unika, wstaje z martwych.
-- Scenka to zwykła funkcja: robi coś, czeka, robi dalej; po końcu zaczyna się od nowa. Nic tu nie zmienia prawdziwej gry.
local PAL = require(script.Parent.Paleta)
local R, O, K = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Kotek)
local M, Be = require(script.Parent.Modele), require(script.Parent.Bestie)
local Rz, Po = require(script.Parent.Rzeczy), require(script.Parent.Postac)
local floor, max, min, abs, sin, cos, pi = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi
local sqrt = math.sqrt
local c = O.c
local INK, PAP = R.INK, R.PAP
local Pk = { H = 164 } -- wysokość całego filmiku z ramką
local g = Random.new()
local cSTA = c(PAL.stalj)
local cZOL, cCZE, cCZJ, cNIE, cNIJ, cZIE = c(PAL.zloto), c(PAL.czer), c(PAL.czerj), c(PAL.nieb), c(PAL.niebj), c(PAL.zielj)
local BARWA = { ogien = c(PAL.ogien), zimno = c(PAL.zimnoj), blysk = c(PAL.blysk) }
local ZYW = { "ogien", "zimno", "blysk" }
local BRON = { "rozdzka", "luk", "miecz" } -- broń klasy: mag, ranger, wojownik

-- ---------- scena ----------
local S, klucz, watek = nil, nil, nil -- stan scenki, dla którego heksu, funkcja w toku
local W, H = 0, Pk.H - 6
local pam = {}
local function duszek(n, f, ...) local s = pam[n] if not s then s = f(...) pam[n] = s end return s end
local function bron(b) S.br, S.wy.prawa = b, Rz.B[b] end
local function czek(t) S.czek = t coroutine.yield() end
-- scenka jest w tym samym rzucie co gra: kotek stoi wyżej po lewej, przeciwnik niżej po prawej, a krok w bok to też krok w dół
local GY, SPAD, ROT = 66, .6, 76
local function gx() return floor(W * .25) end -- gdzie stoi kotek
local function wx(i) return gx() + (i == 2 and 122 or 74) end -- gdzie stoi przeciwnik
local function ziem(x) return floor(GY + (x - gx()) * SPAD) end -- wysokość podłogi pod punktem x
local function nowa(br)
	local kl = Po.klasa and BRON[Po.klasa]
	S = { t = 0, czek = 0, st = K.nowy(), br = br or kl or "miecz", v = 0, dx = 0, dy = 0, zz = 0, w = {}, poc = {}, num = {}, cz = {}, wyb = {}, ziem = 0, sk = 1, hp = 1, mp = nil, nap = "" }
	S.wy = table.clone(Po.wyglad or {})
	S.wy.prawa = Rz.B[S.br]
	S.wy.lewa = nil
end
local function wrog(i, o)
	local w = { x = wx(i), y = ziem(wx(i)), i = i, hp = 1, t = 0, dx = 0, st = 0 }
	for k, v in o or {} do w[k] = v end
	S.w[i] = w
	return w
end
local function num(t, x, y, kol, k, op) table.insert(S.num, { t = -(op or 0), n = t, x = x, y = y, kol = kol, k = k or 2 }) end
local function iskry(x, y, kol, n) for _ = 1, n or 8 do table.insert(S.cz, { x = x, y = y, vx = g:NextNumber(-60, 60), vy = g:NextNumber(-90, -10), t = 0, kol = kol[g:NextInteger(1, #kol)], w = g:NextInteger(2, 4) }) end end
local function traf(w, n, o)
	o = o or {}
	if not w or w.hp <= 0 then return end
	w.bl, w.dx = .07, 7
	w.hp = max(o.min or 0, w.hp - (o.zab or .12))
	num(n, w.x, w.y - 44, o.kol or PAP, o.k or 2)
	if o.plus then num(o.plus, w.x + (O.dlN(n, o.k or 2) + O.dlN(o.plus, 2)) // 2 + 3, w.y - 44, o.pkol or cZIE, 2, .12) end
	iskry(w.x, w.y - 16, o.isk or { PAP, cZOL }, 6)
	if o.el then table.insert(S.wyb, { x = w.x, y = w.y, t = 0, el = o.el }) end
	if w.hp <= 0 then w.pada = 0 end
end
local nrc = 0
-- jeden zwykły cios albo strzał; tr(w) wywołuje się, gdy dojdzie do celu
local function atak(tr, o)
	o = o or {}
	local te = o.te or 1
	if S.br == "miecz" then
		nrc = o.nr or nrc % 2 + 1
		local C = K.CIOSY[nrc]
		S.cios, S.tc, S.te = nrc, 0, te
		S.dx = wx(1) - gx() - 34
		czek(C.traf / te)
		if tr then tr(S.w[1]) end
		czek((C.t - C.traf) / te)
		S.cios = nil
		czek(.06 / te)
	else
		local luk = S.br == "luk"
		if luk then S.luk = 0 for i = 1, 6 do S.luk = i / 6 czek(.035 / te) end S.luk = nil else S.czar = 0 czek(.12 / te) end
		for i = 1, o.ile or 1 do table.insert(S.poc, { x = gx() + 18, y = GY - 18, x1 = wx(o.do_ or 1), t = 0, typ = o.el and "kula" or luk and "strzala" or "gwiazda", el = o.el, ro = (i - ((o.ile or 1) + 1) / 2) * 13, prz = o.prz, odb = o.odb, tr = function(w) if tr then tr(w, i) end end }) end
		czek(.24 / te)
		S.czar = nil
		czek(.12 / te)
	end
end
-- umiejętność: obie łapy w górę i pocisk żywiołu
local function skill(el, tr)
	S.czar, S.czarG = 0, true
	czek(.24)
	table.insert(S.poc, { x = gx() + 14, y = GY - 24, x1 = wx(1), t = 0, typ = "kula", el = el, ro = 0, tr = function(w) table.insert(S.wyb, { x = wx(1), y = ziem(wx(1)), t = 0, el = el, k = 1.5 }) tr(w) end })
	czek(.42)
	S.czar, S.czarG = nil, nil
	czek(.1)
end
-- szczur skacze na kotka
local function skacze(tr)
	local w = S.w[1]
	w.anim = "sklad" czek(.24)
	w.anim = "bieg" w.leci = 0
	local d = wx(1) - gx() - 30
	for i = 1, 7 do w.dx = -d * i / 7 czek(.024) end
	w.anim = "gryzie"
	tr(w)
	czek(.2)
	w.anim = "bieg"
	for i = 1, 8 do w.dx = -d * (1 - i / 8) czek(.03) end
	w.anim = nil
end
local function boli(n, o)
	o = o or {}
	S.bl = .14
	S.hp = max(o.min or .1, S.hp - (o.zab or .25))
	num(n, gx(), GY - 58, o.kol or cCZJ, 2)
	if o.plus then num(o.plus, gx() + (O.dlN(n, 2) + O.dlN(o.plus, 2)) // 2 + 3, GY - 58, o.pkol or cNIJ, 2, .12) end
	iskry(gx(), GY - 20, { cCZE, PAP }, 5)
end
local function leczy(n, kol) num(n, gx(), GY - 60, kol or cZIE, 2) iskry(gx(), GY - 20, { kol or cZIE, PAP }, 7) end
local function stos(w, el, n, na) w.sto = { el = el, n = min(na, n), na = na } end
local function ukl(z) local s = "" .. z return z > 0 and "+" .. s or s end

-- ---------- scenki statystyk: v = ile daje heks, br = broń klasy ----------
local ST = {}
local function mocniej(nap, pr, el)
	return function(v) S.nap = nap wrog(1) for _ = 1, 3 do atak(function(w) traf(w, "100", { plus = ukl(v) .. (pr or ""), pkol = v < 0 and cCZJ or el and BARWA[el] or cZIE, el = el }) end, { el = el and S.br ~= "miecz" and el or nil }) czek(.25) end czek(.4) end
end
ST.atk, ST.czar = mocniej("ATTACKS HIT HARDER"), mocniej("SPELLS HIT HARDER")
for _, el in ZYW do ST[el] = mocniej(el == "ogien" and "FIRE JOINS YOUR HITS" or el == "zimno" and "COLD JOINS YOUR HITS" or "LIGHTNING JOINS YOUR HITS", "", el) end
function ST.el(v) S.nap = "FIRE, COLD AND LIGHTNING" wrog(1) for _, el in ZYW do atak(function(w) traf(w, "100", { plus = "+" .. v, pkol = BARWA[el], el = el }) end, { el = S.br ~= "miecz" and el or nil }) czek(.3) end czek(.3) end
function ST.umd(v) S.nap = "SKILLS HIT HARDER" wrog(1) for _, el in { "ogien", "zimno" } do skill(el, function(w) traf(w, "100", { plus = "+" .. v, k = 3 }) end) czek(.6) end end
function ST.kryt(v) S.nap = `+{v}% CHANCE FOR A CRIT` wrog(1) for i = 1, 4 do atak(function(w) if i == 4 then traf(w, "200!", { kol = cZOL, k = 4, zab = .3, isk = { cZOL, PAP, cCZE } }) else traf(w, "100") end end) czek(.12) end czek(.8) end
function ST.krytm(v) S.nap = "CRITS HIT HARDER" wrog(1) for _ = 1, 2 do atak(function(w) traf(w, "200!", { kol = cZOL, k = 4, plus = "+" .. v, zab = .2 }) end) czek(.8) end end
function ST.tempo(v)
	wrog(1)
	S.nap = "BEFORE" for _ = 1, 2 do atak(function(w) traf(w, "100", { zab = .05 }) end, { te = .7 }) czek(.12) end czek(.3)
	S.nap = `FASTER ATTACKS +{v}%` for _ = 1, 5 do atak(function(w) traf(w, "100", { zab = .05, kol = cZOL }) end, { te = 1.5 }) end czek(.6)
end
function ST.szyb(v)
	S.nap = "BEFORE" S.v = .6 S.bieg = 60 czek(1.1)
	S.nap = `FASTER RUN {ukl(v)}%` S.v = 1 S.bieg = v < 0 and 36 or 130 S.kurz = v > 0 czek(1.7) S.v, S.bieg, S.kurz = 0, 0, nil czek(.2)
end
local function pasek(rodz, nap, kol)
	return function(v)
		S.nap = nap S.pas = { rodz = rodz, ile = 1, dod = 0 } czek(.5)
		for i = 1, 10 do S.pas.dod = i / 10 * (v < 0 and -.25 or .35) czek(.03) end
		num(ukl(v), gx(), GY - 66, v < 0 and cCZJ or kol, 3) iskry(gx(), GY - 20, { kol, PAP }, 10) czek(1.6)
	end
end
-- cechy: siła rośnie w życie, inteligencja w manę, a zręczność ubywa pudeł
ST.str, ST.int = pasek("hp", "1 STRENGTH = 1 HEALTH", cCZJ), pasek("mp", "1 INTELLIGENCE = 1 MANA", cNIJ)
function ST.cel()
	if S.br == "rozdzka" then bron("luk") end
	S.nap = "BEFORE" wrog(1) for i = 1, 2 do atak(function(w) if i == 1 then num("MISS", w.x, w.y - 50, cSTA, 2) else traf(w, "100", { zab = .08 }) end end) czek(.2) end czek(.3)
	S.nap = "FEWER ATTACKS MISS" for _ = 1, 4 do atak(function(w) traf(w, "100", { zab = .08, kol = cZOL }) end) czek(.1) end czek(.6)
end
ST.dex = ST.cel
ST.hp, ST.mp, ST.os = pasek("hp", "MORE HEALTH", cCZJ), pasek("mp", "MORE MANA", cNIJ), nil
function ST.os(v) S.nap = "SHIELD TAKES THE HIT FIRST" S.os = 1 wrog(1) for _ = 1, 2 do skacze(function(w) S.osb = .2 num("-10", gx(), GY - 58, cNIJ, 2) iskry(gx() + 14, GY - 22, { cNIJ, PAP }, 8) end) czek(.4) end num("+" .. v, gx(), GY - 60, cNIJ, 3) czek(.8) end
local function wraca(rodz, nap, kol)
	return function(v)
		S.nap = nap S.pas = { rodz = rodz, ile = .3, dod = 0 }
		for _ = 1, 4 do czek(.55) S.pas.ile = min(1, S.pas.ile + .17) num(ukl(v), gx(), GY - 60, v < 0 and cCZJ or kol, 2) iskry(gx(), GY - 22, { kol }, 4) end czek(.5)
	end
end
ST.hpr, ST.mpr = wraca("hp", "HEALTH COMES BACK EVERY SECOND", cZIE), wraca("mp", "MANA COMES BACK EVERY SECOND", cNIJ)
function ST.armor(v) S.nap = v < 0 and "LESS ARMOR" or "ARMOR MAKES HITS WEAKER" wrog(1) skacze(function() boli("20") end) czek(.3) S.tarcz = "armor" czek(.3) skacze(function() if v < 0 then boli("26", { plus = "+6", pkol = cCZJ }) else boli("13", { plus = "-7", kol = PAP }) end end) czek(.8) end
function ST.blok(v) S.nap = `BLOCK STOPS {v}% MORE` S.wy.lewa = Rz.B.tarczad if S.wy.prawa and S.wy.prawa.dwu then S.wy.prawa = nil end wrog(1) for _ = 1, 2 do S.blok = true czek(.15) skacze(function() num("BLOCKED", gx(), GY - 60, cNIJ, 2) iskry(gx() + 16, GY - 24, { PAP, cNIJ }, 9) end) S.blok = nil czek(.4) end end
function ST.unik(v) S.nap = `{v}% CHANCE TO DODGE` wrog(1) for _ = 1, 2 do skacze(function() S.usk = .3 num("DODGE!", gx() - 10, GY - 62, cZOL, 2) end) czek(.5) end end
local function odporny(els)
	return function(v)
		S.nap = v < 0 and "ELEMENTS HURT MORE" or #els > 1 and "ELEMENTS HURT LESS" or els[1] == "ogien" and "FIRE HURTS LESS" or els[1] == "zimno" and "COLD HURTS LESS" or "LIGHTNING HURTS LESS"
		for i, el in #els > 1 and els or { els[1], els[1] } do
			S.poc = {} table.insert(S.poc, { x = W + 10, y = ziem(W + 10) - 20, x1 = gx() + 8, t = 0, typ = "kula", el = el, ro = 0, zly = true, tr = function() S.osb, S.osk = .2, BARWA[el] boli(v < 0 and "24" or "14", { plus = v < 0 and "+4" or "-6", pkol = BARWA[el], zab = .1 }) end })
			czek(.95)
		end
		czek(.3)
	end
end
ST.res, ST.rogien, ST.rzimno, ST.rblysk = odporny(ZYW), odporny({ "ogien" }), odporny({ "zimno" }), odporny({ "blysk" })
-- nakładanie stanów: znaczki nad głową szybciej dochodzą do końca
local function skutek(w, el, dl)
	if el == "ogien" then w.ogn = dl or 1.2 elseif el == "zimno" then w.lod = dl or 1.2 num("FROZEN", w.x, w.y - 50, BARWA.zimno, 2, .4) else w.pra = .5 num("SHOCK", w.x, w.y - 50, BARWA.blysk, 2, .4) end
	w.sto = nil
end
local function szybciej(el, nap)
	return function() S.nap = nap local w = wrog(1) for i = 1, 3 do atak(function(q) traf(q, "100", { zab = .05, el = el }) if i < 3 then stos(w, el, i * 2, 5) else skutek(w, el) end end) czek(.15) end czek(1.3) end
end
ST.nogien, ST.nzimno, ST.nblysk = szybciej("ogien", "ENEMIES BURN SOONER"), szybciej("zimno", "ENEMIES FREEZE SOONER"), szybciej("blysk", "ENEMIES GET SHOCKED SOONER")
local function plonie(n, plus, dl, nap) return function(v) S.nap = nap local w = wrog(1) atak(function(q) traf(q, "100", { el = "ogien", zab = .05 }) end) w.ogn = dl * .4 + .3 for _ = 1, dl do czek(.4) if w.hp > 0 then num(n, w.x, w.y - 44, BARWA.ogien, 2) if plus then num("+" .. v .. "%", w.x + 30, w.y - 44, cZIE, 2, .08) end w.hp = max(.05, w.hp - .08) end end czek(.6) end end
ST.podp = plonie("8", true, 4, "FIRE BURNS HARDER")
function ST.roz(v) S.nap = "FROZEN ENEMIES SHATTER HARDER" local w = wrog(1) w.lod = 9 czek(.5) atak(function(q) w.lod = nil traf(q, "300", { k = 4, kol = BARWA.zimno, plus = "+" .. v .. "%", zab = 1, isk = { BARWA.zimno, PAP } }) end) czek(1.2) end
function ST.por(v) S.nap = "SHOCK HITS HARDER" local w = wrog(1) for _ = 1, 2 do w.pra = .4 czek(.1) traf(w, "60", { kol = BARWA.blysk, plus = "+" .. v .. "%", zab = .3 }) czek(.9) end end
local function przebija(nap, el) return function(v) S.nap = nap local w = wrog(1, { pan = true }) atak(function(q) traf(q, "60", { kol = cSTA, zab = .05, el = el }) end) czek(.4) atak(function(q) w.pan = nil traf(q, "60", { plus = "+" .. v .. "%", k = 3, zab = .3, el = el, isk = { PAP, cSTA } }) end) czek(1) end end
ST.prza, ST.prz = przebija("HITS GO THROUGH ARMOR"), przebija("ELEMENTS GO THROUGH RESISTANCE", "ogien")
local function pada(nap, f) return function(v) S.nap = nap local w = wrog(1, { hp = .1 }) atak(function(q) traf(q, "100", { zab = 1 }) end) czek(.12) f(v, w) czek(1.5) end end
local function lup(id, dx, jak) table.insert(S.cz, { ik = id, x = wx(1), y = ziem(wx(1)) - 14, vx = dx, vy = -120, t = 0, jak = jak }) end
ST.luck = pada("BETTER LOOT", function(v) lup("dlugil", -14, 4) num("+" .. v .. "% LUCK", wx(1), ziem(wx(1)) - 54, cZOL, 2, .5) end)
ST.zl = pada("MORE GOLD", function(v) for i = 1, 9 do table.insert(S.cz, { mo = i, x = wx(1), y = ziem(wx(1)) - 16, vx = g:NextNumber(-46, 46), vy = g:NextNumber(-150, -80), t = 0 }) end num("+" .. v .. "% GOLD", wx(1), ziem(wx(1)) - 54, cZOL, 2, .5) end)
function ST.krad(v) S.nap = "HITS GIVE YOU HEALTH" S.pas = { rodz = "hp", ile = .4, dod = 0 } wrog(1) for _ = 1, 4 do atak(function(w) traf(w, "100", { zab = .08 }) leczy("+" .. v) S.pas.ile = min(1, S.pas.ile + .14) end) czek(.22) end czek(.4) end
function ST.kolc(v) S.nap = "WHO BITES YOU GETS HURT" wrog(1) for _ = 1, 2 do skacze(function(w) boli("10", { zab = .1 }) w.bl = .15 num(tostring(v), w.x + w.dx + 10, w.y - 40, cZOL, 3) end) czek(.5) end end
function ST.odn(v) wrog(1) local function raz(t) skill("blysk", function(w) traf(w, "100", { zab = .08 }) end) S.odn = 0 for i = 1, 12 do S.odn = i / 12 czek(t / 12) end end S.nap = "BEFORE" raz(.9) S.nap = `SKILLS COME BACK FASTER +{v}%` raz(.35) skill("ogien", function(w) traf(w, "100") end) S.odn = nil czek(.5) end

-- ---------- scenki dużych heksów ----------
local SP = {}
function SP.gwiazdy() bron("rozdzka") S.nap = "THREE STARS AT ONCE" wrog(1) for _ = 1, 2 do atak(function(w, i) traf(w, "100", { zab = .06 }) if i ~= 2 then S.num[#S.num].x += (i - 2) * 46 S.num[#S.num].y += abs(i - 2) * 9 end end, { ile = 3 }) czek(.7) end end
function SP.dwie() bron("luk") S.nap = "TWO ARROWS AT ONCE" wrog(1) for _ = 1, 3 do atak(function(w, i) traf(w, "100", { zab = .06 }) S.num[#S.num].x += (i - 1.5) * 48 end, { ile = 2 }) czek(.4) end end
function SP.manat() S.nap = "MANA TAKES 30% OF THE HIT" S.pas = { rodz = "mp", ile = 1, dod = 0 } wrog(1) for _ = 1, 2 do skacze(function() boli("70", { plus = "30", pkol = cNIJ }) S.pas.ile -= .3 S.osb = .2 end) czek(.6) end end
function SP.mana() S.pas = { rodz = "mp", ile = 1, dod = 0 } wrog(1) S.nap = "BEFORE" skill("zimno", function(w) traf(w, "100") end) num("-10", gx(), GY - 60, cNIJ, 2) S.pas.ile = .6 czek(.7) S.nap = "SKILLS COST 20% LESS" S.pas.ile = 1 skill("zimno", function(w) traf(w, "100") end) num("-8", gx(), GY - 60, cZIE, 3) S.pas.ile = .68 czek(1) end
function SP.echo() S.nap = "SOMETIMES A SKILL IS FREE" wrog(1) skill("blysk", function(w) traf(w, "100") end) num("FREE!", gx(), GY - 64, cZOL, 3) iskry(gx(), GY - 24, { cZOL, PAP }, 10) czek(.15) skill("blysk", function(w) traf(w, "100") end) czek(.9) end
function SP.burza() S.nap = "SHOCK HITS TWICE" local w = wrog(1) atak(function(q) traf(q, "100", { el = "blysk" }) end) for i = 1, 2 do w.pra = .35 traf(w, "60", { kol = BARWA.blysk, k = 3, zab = .1 }) czek(.32) end czek(1) end
function SP.zywiolak() S.nap = "FREEZE AND SHOCK COME SOONER" for _, el in { "zimno", "blysk" } do local w = wrog(1) for i = 1, 2 do atak(function(q) traf(q, "100", { zab = .04, el = el }) if i == 1 then stos(w, el, 2, 4) else skutek(w, el, .7) end end) czek(.1) end czek(.8) end end
function SP.nadmiar() S.nap = "FULL MANA: SKILLS HIT 40% HARDER" S.pas = { rodz = "mp", ile = 1, dod = 0, blask = true } wrog(1) skill("ogien", function(w) traf(w, "140", { k = 4, kol = cZOL }) end) S.pas.ile, S.pas.blask = .6, nil czek(.6) skill("ogien", function(w) traf(w, "100") end) S.pas.ile = .3 czek(.8) end
function SP.spektrum() S.nap = "HITS ADD A RANDOM ELEMENT" local w = wrog(1) for i = 1, 4 do local el = ZYW[(i * 2) % 3 + 1] atak(function(q) traf(q, "100", { zab = .05, el = el }) stos(w, el, i % 3 + 1, 5) end) czek(.2) end czek(.6) end
function SP.kataliz() S.nap = "SKILLS ADD 3 STACKS" local w = wrog(1) skill("ogien", function(q) traf(q, "100", { zab = .05 }) stos(w, "ogien", 3, 6) num("+3", w.x + 44, w.y - 44, BARWA.ogien, 3) end) czek(.5) skill("ogien", function(q) traf(q, "100", { zab = .05 }) skutek(w, "ogien", 1.4) end) czek(1.4) end
local function turla() S.rol = 0 for i = 1, 14 do S.rol = i / 14 S.dx = 34 * sin(i / 14 * pi) czek(.028) end S.rol, S.dx = nil, 0 end
function SP.wiatr() S.nap = "ROLL COMES BACK TWICE AS FAST" for _ = 1, 3 do turla() num("ROLL!", gx(), GY - 60, cZIE, 2) czek(.22) end czek(.5) end
function SP.przebicie() bron("luk") S.nap = "ARROWS GO THROUGH ENEMIES" wrog(1) wrog(2) for _ = 1, 2 do atak(function(w) traf(w, "100") end, { prz = true }) czek(.8) end end
SP.skarb = pada("ENEMIES DROP A SECOND ITEM", function() lup("dlugi", -26, 3) lup("helmz", 20, 2) num("X2", wx(1), ziem(wx(1)) - 54, cZOL, 4, .5) end)
function SP.lowca() S.nap = "FIRST HIT ALWAYS CRITS" for _ = 1, 2 do local w = wrog(1) atak(function(q) traf(q, "200!", { kol = cZOL, k = 4, zab = .5 }) end) czek(.3) atak(function(q) traf(q, "100", { zab = 1 }) end) czek(.6) end end
function SP.cien() S.nap = "AFTER A ROLL YOU HIT TWICE AS HARD" wrog(1) turla() S.aur = c(PAL.fioletj) czek(.12) atak(function(w) traf(w, "200", { kol = c(PAL.fioletj), k = 4, zab = .3 }) S.aur = nil end) czek(1) end
function SP.dystans() bron("luk") S.nap = "FAR ENEMIES TAKE MORE" local w = wrog(1) w.x = floor(W * .52) atak(function(q) traf(q, "100") end) czek(.5) S.w[1] = nil wrog(2) S.w[1] = S.w[2] S.w[2] = nil atak(function(q) traf(q, "140", { kol = cZOL, k = 3 }) end, { do_ = 2 }) czek(1) end
function SP.grot() S.nap = "CRITS IGNORE ARMOR" local w = wrog(1, { pan = true }) atak(function(q) traf(q, "60", { kol = cSTA, zab = .05 }) end) czek(.3) atak(function(q) w.pan = nil traf(q, "200!", { kol = cZOL, k = 4, zab = .4 }) end) czek(1) end
function SP.przewod() S.nap = "CRITS ADD TWICE THE STACKS" local w = wrog(1) atak(function(q) traf(q, "100", { zab = .05 }) stos(w, "blysk", 1, 5) end) czek(.3) atak(function(q) traf(q, "200!", { kol = cZOL, k = 3, zab = .05 }) stos(w, "blysk", 3, 5) end) czek(.4) atak(function(q) traf(q, "200!", { kol = cZOL, k = 3, zab = .05 }) skutek(w, "blysk") end) czek(1) end
function SP.fala() bron("miecz") S.nap = "EVERY 3RD STRIKE SENDS A WAVE" wrog(1) wrog(2) for i = 1, 3 do atak(function(w) traf(w, "100", { zab = .08 }) if i == 3 then S.fal = 0 end end, { nr = i }) czek(.05) end czek(.25) traf(S.w[2], "100", { kol = cZOL, k = 3 }) czek(.9) end
function SP.kolce() S.nap = "BLOCKING HURTS THE ATTACKER" S.wy.lewa = Rz.B.tarczad if S.wy.prawa and S.wy.prawa.dwu then S.wy.prawa = Rz.B.miecz end wrog(1) for _ = 1, 2 do S.blok = true czek(.15) skacze(function(w) num("BLOCKED", gx(), GY - 62, cNIJ, 2) w.bl = .15 num("40", w.x + w.dx + 12, w.y - 38, cZOL, 3) iskry(gx() + 16, GY - 24, { PAP, cZOL }, 9) end) S.blok = nil czek(.4) end end
function SP.mikst() S.nap = "HEALTH POTION HEALS TWICE AS MUCH" S.pas = { rodz = "hp", ile = .15, dod = 0 } czek(.4) S.pij = .5 czek(.25) leczy("+50") for i = 1, 6 do S.pas.ile = .15 + .4 * i / 6 czek(.03) end czek(.12) num("+50", gx() + 52, GY - 58, cZOL, 3) for i = 1, 6 do S.pas.ile = .55 + .4 * i / 6 czek(.03) end czek(1) end
function SP.kat() S.nap = "WEAK ENEMIES TAKE 50% MORE" local w = wrog(1) atak(function(q) traf(q, "100", { zab = .35 }) end) czek(.2) atak(function(q) traf(q, "100", { zab = .38 }) end) czek(.3) w.slab = true czek(.2) atak(function(q) traf(q, "150", { k = 4, kol = cCZJ, zab = 1 }) end) czek(1) end
function SP.szal() S.nap = "LOW HEALTH: YOU HIT 40% HARDER" S.pas = { rodz = "hp", ile = .9, dod = 0 } wrog(1) atak(function(w) traf(w, "100") end) czek(.15) S.pas.ile = .3 S.bl = .15 S.aur = cCZE czek(.35) for _ = 1, 2 do atak(function(w) traf(w, "140", { k = 3, kol = cCZJ }) end) czek(.2) end czek(.6) end
function SP.olbrzym() S.nap = "MORE HEALTH, STRONGER HITS" S.pas = { rodz = "hp", ile = 1, dod = 0 } wrog(1) czek(.3) for i = 1, 10 do S.sk = 1 + .28 * i / 10 S.pas.dod = .25 * i / 10 czek(.03) end czek(.2) atak(function(w) traf(w, "130", { k = 4, kol = cZOL, zab = .3 }) end) czek(.9) end
function SP.mlot() S.nap = "EACH HIT MAKES THE NEXT STRONGER" wrog(1) for i = 0, 4 do atak(function(w) traf(w, tostring(100 + i * 4), { k = 2 + i // 2, kol = i > 2 and cZOL or PAP, zab = .06 }) end) czek(.08) end czek(.8) end
function SP.uczta() S.nap = "A BEATEN ENEMY HEALS YOU" S.pas = { rodz = "hp", ile = .4, dod = 0 } for _ = 1, 2 do wrog(1, { hp = .1 }) atak(function(w) traf(w, "100", { zab = 1 }) end) leczy("+10%") S.pas.ile += .2 czek(.8) end end
function SP.zelazo() S.nap = "BURNING HOLDS 12 STACKS" local w = wrog(1) w.ogn = 5 for i = 1, 4 do atak(function(q) traf(q, tostring(i * 24), { kol = BARWA.ogien, k = 1 + (i + 1) // 2, zab = .05 }) stos(w, "ogien", i * 3, 12) end) czek(.12) end czek(.8) end
function SP.mroz() S.nap = "ENEMIES STAY FROZEN LONGER" local w = wrog(1) atak(function(q) traf(q, "100", { el = "zimno" }) end) w.lod, w.lodM = 2.4, 2.4 num("FROZEN", w.x, w.y - 50, BARWA.zimno, 2, .3) czek(.8) for _ = 1, 3 do atak(function(q) traf(q, "100", { zab = .08 }) end) czek(.12) end czek(.7) end
function SP.odbij() if S.br == "miecz" then bron("luk") end S.nap = "SHOTS BOUNCE TO ANOTHER ENEMY" wrog(1) wrog(2) for _ = 1, 2 do atak(function(w) traf(w, "100") end, { odb = true }) czek(.9) end end
function SP.lawina() S.nap = "SHATTER REACHES TWICE AS FAR" local w = wrog(1) wrog(2) w.lod = 9 czek(.5) atak(function(q) w.lod = nil traf(q, "300", { kol = BARWA.zimno, k = 3, zab = 1, el = "zimno" }) end) S.kra = { x = w.x, t = 0 } czek(.12) traf(S.w[2], "300", { kol = BARWA.zimno, k = 3, zab = 1 }) czek(1.1) end
function SP.taniec() S.nap = "EACH DODGE HEALS YOU" S.pas = { rodz = "hp", ile = .4, dod = 0 } wrog(1) for _ = 1, 2 do skacze(function() S.usk = .3 num("DODGE!", gx() - 10, GY - 66, cZOL, 2) end) leczy("+8%") S.pas.ile += .2 czek(.5) end end
function SP.zwinny() S.nap = "FAST PAWS, FAST ATTACKS" S.v, S.bieg, S.kurz = 1, 130, true czek(.8) S.v, S.bieg, S.kurz = 0, 0, nil wrog(1) for _ = 1, 5 do atak(function(w) traf(w, "100", { zab = .05, kol = cZOL }) end, { te = 1.6 }) end czek(.6) end
function SP.rozped() S.nap = "CRITS SPEED UP YOUR ATTACKS" wrog(1) for i = 1, 6 do atak(function(w) traf(w, "200!", { kol = cZOL, zab = .04, k = 3 }) end, { te = .8 + i * .2 }) end czek(.7) end
SP.zar = plonie("8", false, 7, "ENEMIES BURN TWICE AS LONG")
function SP.runy() if S.br == "rozdzka" then bron("miecz") end S.nap = "SPELL DAMAGE POWERS YOUR WEAPON" S.aur = c(PAL.fioletj) wrog(1) for _ = 1, 3 do atak(function(w) traf(w, "100", { plus = "+SPELL", pkol = c(PAL.fioletj) }) end) czek(.25) end czek(.4) end
function SP.feniks() S.nap = "ONCE A MINUTE YOU RISE FROM DEATH" wrog(1) skacze(function() boli("99", { zab = 1, min = 0 }) end) S.pada = 0 czek(.95) S.feni = 0 for i = 1, 12 do S.feni = i / 12 czek(.04) end S.pada = nil S.hp = 1 iskry(gx(), GY - 24, { BARWA.ogien, cZOL, PAP }, 22) num("I LIVE!", gx() + 6, GY - 66, cZOL, 3) traf(S.w[1], "200", { el = "ogien", zab = 1, kol = BARWA.ogien, k = 3 }) czek(.4) S.feni = nil czek(1) end
-- szczyty z wadą: najpierw moc, potem cena
local function placi(nap, rodz, f) return function() f() S.nap = nap if rodz then S.pas = { rodz = rodz, ile = 1, dod = 0 } czek(.3) for i = 1, 10 do S.pas.ile = 1 - .4 * i / 10 czek(.03) end end czek(1.3) end end
SP.umysl = placi("THE PRICE: LESS HEALTH", "hp", function() S.nap = "INTELLIGENCE POWERS YOUR SPELLS" wrog(1) for _ = 1, 2 do atak(function(w) traf(w, "100", { plus = "+INT", pkol = c(PAL.fioletj), k = 3 }) end) czek(.3) end end)
SP.silacz = placi("THE PRICE: SLOWER PAWS", nil, function() S.nap = "STRENGTH POWERS YOUR HITS" wrog(1) for _ = 1, 3 do atak(function(w) traf(w, "100", { plus = "+STR", pkol = cCZJ, k = 3 }) end) czek(.25) end S.v, S.bieg = .5, 40 czek(1) S.v, S.bieg = 0, 0 end)
SP.taniecl = placi("THE PRICE: NO ARMOR", nil, function() S.nap = "DEXTERITY SPEEDS UP ATTACKS" wrog(1) for _ = 1, 6 do atak(function(w) traf(w, "100", { zab = .05, kol = cZOL }) end, { te = 1.7 }) end czek(.3) skacze(function() boli("26", { plus = "+6", pkol = cCZJ }) end) end)
SP.pewna = placi("THE PRICE: NO CRITS", nil, function() S.nap = "ATTACKS NEVER MISS" wrog(1) for _ = 1, 4 do atak(function(w) traf(w, "125", { zab = .08 }) end) czek(.15) end end)
SP.duch = placi("THE PRICE: LESS HEALTH", "hp", function() S.nap = "ENERGY SHIELD IS DOUBLED" S.os = 1 wrog(1) for _ = 1, 2 do skacze(function(w) S.osb = .2 num("-10", gx(), GY - 58, cNIJ, 2) iskry(gx() + 14, GY - 22, { cNIJ, PAP }, 8) end) czek(.3) end end)
SP.kamien = placi("THE PRICE: YOU NEVER DODGE", nil, function() S.nap = "30% MORE HEALTH" S.pas = { rodz = "hp", ile = 1, dod = 0 } czek(.3) for i = 1, 10 do S.pas.dod = .3 * i / 10 czek(.03) end wrog(1) czek(.5) skacze(function() boli("20", { zab = .1 }) end) end)
-- wybór klasy: krótka walka bronią tej klasy
local KL = {
	function() S.nap = "STARS AND SPELLS FROM AFAR" wrog(1) for _ = 1, 3 do atak(function(w) traf(w, "100", { zab = .06 }) end) end for _, el in { "zimno", "ogien" } do skill(el, function(w) traf(w, "150", { k = 3, zab = .1 }) if el == "zimno" then w.lod = .5 end end) czek(.25) end czek(.6) end,
	function() S.nap = "FAST ARROWS AND BIG CRITS" wrog(1) for i = 1, 5 do atak(function(w) traf(w, i % 2 == 0 and "200!" or "100", { kol = i % 2 == 0 and cZOL or PAP, k = i % 2 == 0 and 3 or 2, zab = .06 }) end, { te = 1.3 }) end turla() czek(.6) end,
	function() S.nap = "UP CLOSE, TOUGH AND STRONG" S.pas = { rodz = "hp", ile = 1, dod = .25 } wrog(1) for i = 1, 3 do atak(function(w) traf(w, "120", { zab = .1, k = 1 + i // 2 + 1 }) end, { nr = i }) end skacze(function() boli("8", { zab = 0 }) S.pas.ile = .95 end) for i = 1, 3 do atak(function(w) traf(w, "120", { zab = .1 }) end, { nr = i }) end czek(.6) end,
}
Pk.ST, Pk.SP = ST, SP

-- co pokazać dla heksu: najpierw jego wyjątkowa zdolność, potem najważniejsza premia
local WAZ = { "krad", "kolc", "blok", "odn", "umd", "mpr", "hpr", "luck", "zl", "roz", "por", "podp", "nogien", "nzimno", "nblysk", "prz", "prza" }
local function wybierz(e)
	local d = e.d
	if e.kl then return KL[e.kl], 0, "k" .. e.kl end
	if d and d.spec and SP[d.spec] then return SP[d.spec], 0, "s" .. d.spec end
	local l = {}
	for _, b in e.st do table.insert(l, b) end
	for _, b in e.bst or {} do table.insert(l, b) end
	-- największa premia na plusie; przy kilku te, które najlepiej widać
	local n, nj = nil, -1
	for i, b in l do
		if ST[b[1]] then
			local w = (b[2] > 0 and 100 or 0) - i + (table.find(WAZ, b[1]) and 5 or 0)
			if w > nj then n, nj = b, w end
		end
	end
	if n then return ST[n[1]], n[2], n[1] .. n[2] end
	return nil
end
local function bronHeksu(e)
	if e.br then return Rz.B[e.gal.rz or e.br].typ end
	return BRON[e.kl or e.s] or Po.klasa and BRON[Po.klasa] or "miecz"
end
function Pk.ma(e) return wybierz(e) ~= nil end

-- ---------- rysowanie ----------
local tlo, buf, bw = nil, nil, 0
-- posadzka kanałów w plamie światła; przesuwa się pod biegnącym kotkiem, a ciemność dookoła stoi w miejscu
local OKX, OKY, mgla = 180, 108, {}
local function zrobTlo()
	local w, h = W + OKX, H + OKY
	tlo = buffer.create(w * h * 4)
	local P, F, K1 = { c(PAL.kanal), c(PAL.kanal), c(PAL.kanalc), c(PAL.kanalj) }, c(PAL.kmurc), c(PAL.szlam)
	O.naBuforze(tlo, w, h, function()
		O.wz(0, 0, w, h, function(q, r)
			local a, b = q / 15, -r / 9
			local x, y = (a - b) / 2, (a + b) / 2
			local j = floor(y / 2)
			local xx = (x + (j % 2) * 1.5) / 3
			local i = floor(xx)
			local los = sin((i % 4) * 12.9898 + (j % 4) * 78.233) * 437.585
			los -= floor(los)
			local fx, fy = (xx - i) * 3, y - j * 2
			if fx < .1 or fy < .1 then return F end
			if los > .86 and (fx - 1.6) ^ 2 + (fy - 1) ^ 2 * 2 < .5 then return K1 end
			return P[floor(los * 97) % 4 + 1]
		end)
	end)
	-- które piksele zasłania mrok: raster gęstnieje ku brzegom
	mgla = {}
	local B = { 0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5 }
	for r = 0, H - 1 do for q = 0, W - 1 do
		local d = sqrt(((q - W * .5) / (W * .56)) ^ 2 + ((r - H * .5) / (H * .62)) ^ 2)
		if (d - .62) * 2.6 > (B[(r // 2 % 4) * 4 + q // 2 % 4 + 1] + .5) / 16 then table.insert(mgla, (r * W + q) * 4) end
	end end
end
local function cien(x, y, r)
	local q0 = max(6, r // 3)
	O.wz(floor(x) - r, floor(y) - q0, 2 * r, 2 * q0, function(q, w) return ((q - r) / r) ^ 2 + ((w - q0) / q0) ^ 2 < 1 and (q + w) % 2 == 0 and INK or nil end)
end
local function plat(s, x, y) if s then O.plat(s, floor(x + .5) + s.ox, floor(y + .5) + s.oy) end end
local function barwi(s, x, y, kol, co) O.wz(floor(x + .5) + s.ox, floor(y + .5) + s.oy, s.w, s.h, function(q, r) return (q + r) % co == 0 and buffer.readu32(s.col, (r * s.w + q) * 4) ~= 0 and kol or nil end) end
local function pasek_(x, y, w, u, kol, tl) x, y = floor(x), floor(y) O.pkt(x - 1, y - 1, w + 2, 7, INK) O.pkt(x, y, w, 5, tl) O.pkt(x, y, floor(w * u + .5), 5, kol) O.pkt(x, y, floor(w * u + .5), 1, PAP) end
local function klatka(dt)
	S.t += dt
	-- scenka idzie dalej, gdy skończy czekać
	S.czek -= dt
	local n = 0
	while S.czek <= 0 and n < 6 do
		n += 1
		if not watek or coroutine.status(watek) == "dead" then return false end
		local ok, co = coroutine.resume(watek)
		if not ok then warn("[pokaz] " .. tostring(co)) S.czek = 9 watek = nil return true end
	end
	local st = S.st
	for _, n_ in { "bl", "osb", "usk", "pij" } do if S[n_] then S[n_] -= dt if S[n_] <= 0 then S[n_] = nil end end end
	if S.cios then S.tc += dt * S.te end
	if S.czar then S.czar += dt end
	if S.pada then S.pada += dt end
	if S.fal then S.fal += dt if S.fal > .5 then S.fal = nil end end
	if S.kra then S.kra.t += dt if S.kra.t > .4 then S.kra = nil end end
	S.ziem = (S.ziem + (S.bieg or 0) * dt) % OKX
	K.krok(st, dt, { v = S.v, skret = 0, przysp = 0, glowa = 0, cios = S.cios, tc = S.tc, rol = S.rol, luk = S.luk, czar = S.czar, czarG = S.czarG, blok = S.blok, pada = S.pada, gest = S.pij and true or nil })
	-- podbiega do ciosu i wraca
	local cel = S.cios and S.dx or S.rol and S.dx or 0
	S.pos = (S.pos or 0) + (cel - (S.pos or 0)) * (1 - math.exp(-(S.cios and 26 or 9) * dt))
	-- rysowanie
	local wt, px, py = W + OKX, floor(S.ziem), floor(S.ziem * SPAD)
	for r = 0, H - 1 do buffer.copy(buf, r * W * 4, tlo, ((r + py) * wt + px) * 4, W * 4) end
	local mrok = c(PAL.mrok)
	for _, p in mgla do buffer.writeu32(buf, p, mrok) end
	O.naBuforze(buf, W, H, function()
		local kx, ky = gx() + S.pos - (S.usk and 22 * sin(min(1, S.usk / .3) * pi) or 0), GY + S.pos * SPAD
		kx, ky = floor(kx + .5), floor(ky + .5)
		-- przeciwnicy
		for i, w in S.w do
			w.t += dt
			for _, n_ in { "bl", "ogn", "lod", "pra" } do if w[n_] then w[n_] -= dt if w[n_] <= 0 then w[n_] = nil end end end
			if w.pada then w.pada += dt if w.pada > .5 then S.w[i] = nil iskry(w.x, w.y - 8, { c(PAL.szczur), PAP, INK }, 9) continue end end
			if not w.anim then w.dx *= math.exp(-10 * dt) end
			w.y = ziem(w.x)
			local x, y = floor(w.x + w.dx), floor(w.y + w.dx * SPAD - (w.pada and 18 * sin(w.pada / .5 * pi) or 0))
			cien(x, w.y + w.dx * SPAD, 20)
			local f = w.lod and 0 or w.pada and 14 or w.anim == "sklad" and 13 or w.anim == "bieg" and 4 + floor(w.t * 20) % 8 or w.anim == "gryzie" and 16 or floor(w.t * 5) % 4
			local s = duszek("s" .. f, Be.szczur, 315, f)
			plat(s, x, y)
			if w.bl then O.ikonaSr({ w = s.w, h = s.h, col = s.col }, floor(x + .5) + s.ox + s.w // 2, floor(y + .5) + s.oy + s.h // 2, PAP) end
			if w.lod then
				barwi(s, x, y, BARWA.zimno, 2)
				for q = -1, 1, 2 do plat(duszek("k" .. q, M.kolec, q + 2, .62), x + q * 13, y + 5) end
				if w.lodM then pasek_(floor(x) - 18, y - 52, 36, w.lod / w.lodM, BARWA.zimno, INK) end
			end
			if w.ogn then for q = -1, 1 do plat(duszek("o" .. (floor(w.t * 12) + q * 3) % 8, M.plomyk, (floor(w.t * 12) + q * 3) % 8, .62), x + q * 11, y - (q == 0 and 12 or 2)) end end
			if w.pra and w.t % .08 < .05 then O.grom(floor(x) + g:NextInteger(-20, 20), 4, floor(x), floor(y) - 12, 5, BARWA.blysk, 3) end
			if w.pan then O.znak("armor", floor(x) - 7, y - 52) end
			if not w.pada and w.hp < 1 and not w.lodM then pasek_(floor(x) - 16, y - 34, 32, w.hp, w.slab and w.t % .2 < .1 and PAP or cCZE, INK) end
			if w.sto then local q = w.sto local sz = min(4, 40 // q.na) local x0 = floor(x) - q.na * (sz + 1) // 2 O.pkt(x0 - 2, y - 45, q.na * (sz + 1) + 3, 8, INK) for j = 1, q.na do O.pkt(x0 + (j - 1) * (sz + 1), y - 43, sz, 4, j <= q.n and BARWA[q.el] or c(PAL.latarnia)) end end
		end
		if S.fal then local x = wx(1) + S.fal * 190 plat(duszek("f" .. floor(S.fal * 14) % 3, R.fala, 90, floor(S.fal * 14) % 3, "ogien"), x, ziem(x)) end
		-- kotek
		cien(kx, ky, floor(22 * S.sk))
		if S.aur and S.t % .3 < .2 then for q = 0, 7 do local a = q * pi / 4 + S.t * 3 O.pkt(floor(kx + cos(a) * 26), floor(ky - 14 + sin(a) * 14), 3, 3, S.aur) end end
		if S.kurz and g:NextNumber() < .3 then table.insert(S.cz, { x = kx - 14, y = ky, vx = -50, vy = -16, t = .2, kol = PAP, w = 3 }) end
		local s = K.rysuj(st, ROT, S.wy, (K.k or 1) * S.sk, true)
		plat(s, kx, ky)
		if S.bl and S.bl > .05 then barwi(s, kx, ky, PAP, 2) end
		if S.cios and S.te < 3 then local C = K.CIOSY[S.cios] if S.tc > C.z and S.tc < C.s + .1 and st.p.ostrze then plat(R.luk(ROT + C.a0, ROT + st.p.ostrze, .82, max(0, (S.tc - C.s) / .1), 1), kx, ky + 1) end end
		if S.os or S.osb then
			local k = S.osk or cNIJ
			for q = 0, 27 do local a = q * pi / 14 if S.osb or (q + floor(S.t * 8)) % 3 > 0 then O.pkt(floor(kx + cos(a) * 28), floor(ky - 24 + sin(a) * 32), 2, 3, S.osb and q % 2 == 0 and PAP or k) end end
		end
		if S.tarcz then O.znak(S.tarcz, floor(kx) - 34, ky - 40) end
		if S.pij then O.znak("hp", floor(kx) + 14, ky - 58) end
		if S.pas then
			local q = S.pas
			local hp = q.rodz == "hp"
			local w0 = 46
			local w1 = floor(w0 * (1 + q.dod))
			local x, y = floor(gx()) - w0 // 2, GY + 12
			pasek_(x, y, max(w0, w1), min(1, q.ile), hp and cCZE or q.blask and S.t % .2 < .1 and PAP or cNIE, c(PAL.latarnia))
			if q.dod > 0 then O.pkt(x + w0, y, w1 - w0, 5, S.t % .3 < .15 and PAP or cZIE) elseif q.dod < 0 then O.pkt(x + w1, y, w0 - w1, 5, INK) end
		end
		if S.odn then pasek_(floor(gx()) - 20, GY + 12, 40, S.odn, S.odn >= 1 and cZOL or BARWA.blysk, INK) end
		if S.feni then plat(duszek("fx" .. floor(S.t * 10) % 4, M.feniks, 112.5, floor(S.t * 10) % 4), kx, ky - 18 * S.feni) end
		-- pociski
		for i = #S.poc, 1, -1 do
			local p = S.poc[i]
			p.t += dt
			p.x0 = p.x0 or p.x
			local zn = p.zly and -1 or 1
			p.x += zn * (p.zly and 200 or 330) * dt
			local y = p.y + (p.x - p.x0) * SPAD + (p.ro or 0) * min(1, p.t * 5) * (p.typ == "strzala" and .6 or 1)
			local f = floor(p.t * 16)
			local sp = p.typ == "strzala" and duszek("st", M.strzala, 90) or p.typ == "gwiazda" and duszek("gw" .. f % 8, R.gwiazda, f % 8) or duszek("ku" .. p.el .. f % 8, M.kula, f % 8, p.el)
			O.plat(sp, floor(p.x) - sp.w // 2, floor(y) - sp.h // 2)
			if zn * (p.x - p.x1) >= 0 then
				local w = S.w[p.cel or 1]
				p.tr(w)
				local d = S.w[2]
				if (p.prz or p.odb) and not p.cel and d then p.cel, p.x1 = 2, d.x if p.odb then p.y -= 12 p.ro = 0 end
				else table.remove(S.poc, i) end
			end
		end
		if S.kra then local r = S.kra.t * 190 for q = 0, 15 do local a = q * pi / 8 O.pkt(floor(S.kra.x + cos(a) * r), floor(ziem(S.kra.x) - 6 + sin(a) * r * .6), 4, 3, q % 2 == 0 and PAP or BARWA.zimno) end end
		for i = #S.wyb, 1, -1 do local q = S.wyb[i] q.t += dt local f = floor(q.t / .06) if f > 6 then table.remove(S.wyb, i) else plat(duszek(`w{q.el}{f}{q.k}`, M.wybuch, f, q.el, (q.k or 1) * .55), q.x, q.y - 6) end end
		-- okruchy, monety i łupy
		for i = #S.cz, 1, -1 do
			local q = S.cz[i]
			q.t += dt
			if q.t > (q.kol and .5 or 1.5) then table.remove(S.cz, i) continue end
			q.x += q.vx * dt q.y += q.vy * dt q.vy += 420 * dt
			if q.y > ziem(q.x) + 4 and q.vy > 0 then q.y, q.vy, q.vx = ziem(q.x) + 4, -q.vy * .35, q.vx * .6 end
			if q.kol then O.pkt(floor(q.x), floor(q.y), q.w, q.w, q.kol)
			elseif q.mo then local m = duszek("mo" .. floor(q.t * 14 + q.mo) % 8, R.moneta, floor(q.t * 14 + q.mo) % 8) O.plat(m, floor(q.x) - m.w // 2, floor(q.y) - m.h)
			else
				local k = R.farba(Rz.JAK[q.jak].ram)
				if q.t > .3 then O.pkt(floor(q.x) - 1, 16, 3, floor(q.y) - 20, k[1]) O.pkt(floor(q.x) - 4, floor(q.y) - 30, 1, 20, k[2]) O.pkt(floor(q.x) + 4, floor(q.y) - 26, 1, 18, k[2]) end
				local it = Rz.ik(q.ik)
				if it then O.ikonaSk(it, floor(q.x), floor(q.y) - 8, .8) end
			end
		end
		for i = #S.num, 1, -1 do
			local q = S.num[i]
			q.t += dt
			if q.t > .85 then table.remove(S.num, i) elseif q.t > 0 then
				local sz = O.dlN(q.n, q.k)
				O.napisSr(q.n, math.clamp(q.x, sz // 2 + 3, W - sz // 2 - 3), max(14, floor(q.y - 16 * (1 - (1 - min(1, q.t * 2.4)) ^ 2))), q.kol, q.t < .07 and q.k + 1 or q.k)
			end
		end
		-- podpis na dole: zdanie zwykłym pismem
		O.pkt(0, H - 20, W, 20, INK)
		if S.nap ~= "" then
			local t = S.nap:sub(1, 1) .. S.nap:sub(2):lower()
			O.tekst(t, W // 2, H - 15, S.nap == "BEFORE" and c(PAL.szaryj) or cZOL, 1)
		end
	end)
	return true
end
local zost, OST = 0, nil
-- rysuje filmik heksu e w miejscu x, y, szeroki na w
function Pk.rysuj(e, x, y, w, dt)
	local f, v, kl = wybierz(e)
	if not f then return false end
	local br = bronHeksu(e)
	kl = kl .. br
	local nW = w - 6
	if nW ~= W or not buf then W = nW buf = buffer.create(W * H * 4) zrobTlo() klucz = nil end
	if klucz ~= kl then klucz = kl watek = nil zost = 1 end
	zost += min(dt, .1)
	if zost >= 1 / 30 then
		local d = min(zost, 1 / 20)
		zost = 0
		if not watek then nowa(br) watek = coroutine.create(function() f(v) end) klatka(d)
		elseif not klatka(d) then watek = nil zost = 1 end
	end
	O.owal(x, y, w, Pk.H, 5, INK) O.owal(x + 1, y + 1, w - 2, Pk.H - 2, 5, PAP) O.pkt(x + 2, y + 2, w - 4, Pk.H - 4, INK)
	O.wklej(buf, W, H, x + 3, y + 3)
	return true
end
return Pk
