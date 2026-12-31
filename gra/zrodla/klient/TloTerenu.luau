--!native
--!optimize 2
-- Tło minimapy i dużej mapy: zamiast pustki dookoła krainy rośnie las, stoją stragany złomu, kolumny albo rury. Każde tło rysuje się raz i zostaje w pamięci.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Sf = require(script.Parent.Strefy)
local floor, max, min, sin, cos, pi = math.floor, math.max, math.min, math.sin, math.cos, math.pi
local Tt = {}
local MROKC = R.hx(PAL.mrokc)
local function mie(a, b, t) return R.u32(R.mix(R.hx(a), R.hx(b), t)) end
local function wal(o, x, y, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z, q[1] * r, q[2] * r, h, k) end end

-- ---------- rzeczy w tle ----------
local function lisc(a, b, d) return function(o) o:box(0, 0, 0, .9, .9, 1.8, PAL.pien) wal(o, 0, 0, 1.4, 3.8, 1.4, a) wal(o, 0, 0, 2.8, 4.1, 1.3, b) wal(o, 0, 0, 4.1, 2.8, 1.1, d) end end
local function swierk(a, b) return function(o) o:box(0, 0, 0, .8, .8, 1.1, PAL.pien) for i = 0, 4 do wal(o, 0, 0, 1 + i * 1.25, 4 - i * .75, 1.25, i % 2 == 0 and a or b) end end end
local function krzak(a, b) return function(o) wal(o, 0, 0, 0, 3, 1.1, a) wal(o, .2, 0, 1.1, 1.9, .8, b) end end
local function grzyb(a, b) return function(o) o:box(0, 0, 0, 1.1, 1.1, 2.6, PAL.l4trz) wal(o, 0, 0, 2.4, 4.2, 1.1, a) wal(o, 0, 0, 3.5, 2.6, .9, a) o:box(-.9, -1.2, 3, .8, .6, .7, b) o:box(1, -.3, 3.6, .7, .7, .5, b) end end
local function glaz(a, b) return function(o) o:box(0, 0, 0, 2.8, 2.2, 1.4, a) o:box(.3, .1, 1.4, 1.8, 1.4, .7, b) end end
local function kloda(o) o:box(0, 0, 0, 4.4, 1.3, 1.3, PAL.l2kora) o:box(-2.1, 0, .1, .3, 1, 1, PAL.karton) o:box(.8, .3, 1.3, .6, .6, 1.2, PAL.l2kora) end
local function siano(o) o:box(0, 0, 0, 3.4, 2.6, 2, PAL.l1siano) o:box(0, 0, 2, 2.6, 1.8, .8, PAL.l1zboze) end
local function rura(o) o:box(0, 0, 0, 1.8, 5, 1.8, PAL.kmurj) for q = -1, 1, 2 do o:box(0, q * 1.8, -.1, 2.3, .6, 2.2, PAL.kmurc) end end
local function komora(o) o:box(0, 0, 0, 4.4, 4.4, 1.6, PAL.kmur) o:box(0, 0, 1.6, 4.8, 4.8, .5, PAL.kmurj) o:box(0, 0, 2.1, 2.6, 2.6, .1, PAL.szlam) end
local function mur(o) for i = 0, 2 do o:box(i % 2 * .5 - .2, 0, i * 1.1, 4.4, 1.8, 1, i % 2 == 0 and PAL.kmur or PAL.kmurc) end end
local function opony(o) for i = 0, 2 do wal(o, 0, 0, i, 3, .8, PAL.olej) wal(o, 0, 0, i + .8, 2.4, .2, PAL.latarnia) end end
local function wrak(k) return function(o) o:box(0, 0, .3, 5, 2.8, 1.3, k) o:box(-.2, 0, 1.6, 2.8, 2.4, 1.1, PAL.szyba) for q = -1, 1, 2 do o:box(q * 1.5, -1.4, 0, 1, .4, 1, PAL.olej) end end end
local function sterta(o) o:box(0, 0, 0, 4.6, 4, 1.2, PAL.rdzac) o:box(-.4, .3, 1.2, 3, 2.6, 1.2, PAL.rdza) o:box(.5, 0, 2.4, 1.6, 1.4, 1, PAL.szaryj) o:box(1.4, -1, 1.2, .3, .3, 3, PAL.rdzaj) end
local function kolumna(o) o:box(0, 0, 0, 3, 3, .7, PAL.posadzkac) wal(o, 0, 0, .7, 1.9, 4.6, PAL.mur) o:box(0, 0, 5.3, 3, 3, .8, PAL.posadzka) end
local function gablota(o) o:box(0, 0, 0, 3.4, 2.4, 1.3, PAL.skrzynia) o:box(0, 0, 1.3, 3, 2, 1.6, PAL.szybaj) o:box(0, 0, 1.4, .9, .9, 1, PAL.zloto) o:box(0, 0, 2.9, 3.4, 2.4, .3, PAL.wieko) end
local function skrzynia(o) o:box(0, 0, 0, 2.8, 2.8, 2.4, PAL.karton) o:box(0, 0, 2.4, 3, 3, .3, PAL.kartonj) end
local function kaktus(o) o:box(0, 0, 0, 1.3, 1.3, 4.6, PAL.drzewo3) o:box(1.3, 0, 1.6, 1.4, .9, .9, PAL.drzewo3) o:box(1.7, 0, 2.4, .9, .9, 1.4, PAL.drzewo1) o:box(-1.2, 0, 2.2, 1.2, .9, .9, PAL.drzewo5) end
local function wydma(o) wal(o, 0, 0, 0, 5.4, .7, PAL.piasekc) wal(o, 0, 0, .7, 3.6, .7, PAL.piasek) end
-- pustynia: każda kraina ma w tle swoje rzeczy
local function wydmy(a, b) return function(o) wal(o, 0, 0, 0, 5.4, .7, a) wal(o, .3, 0, .7, 3.6, .7, b) wal(o, .7, 0, 1.4, 1.9, .5, b) end end
local function zebra(o) for i = -1, 1 do for q = -1, 1, 2 do o:box(i * 1.3, q * 1.1, 0, .45, .45, 2, PAL.p1kosc) o:box(i * 1.3, q * .7, 2, .45, .8, .4, PAL.p1kosc) end end o:box(0, 0, 2.3, 4, .5, .4, PAL.p1koscc) end
local function palma(o) for i = 0, 3 do o:box(i * i * .12, 0, i * 1.3, .9, .9, 1.35, i % 2 == 0 and PAL.ppien or PAL.pien) end for i = 0, 5 do local a = o:at(1.2, 0, 5.2, i * 60 + 15) a:box(1.1, 0, .2, 2, .9, .4, PAL.ppalma) a:box(2.4, 0, -.3, 1.2, .7, .4, PAL.ppalmac) end end
local function namiot(a, b) return function(o) o:box(0, 0, 0, 3.6, 3.6, 1.6, a) for i = 0, 2 do o:box(0, 0, 1.6 + i * .8, 4.2 - i * 1.3, 4.2 - i * 1.3, .8, i % 2 == 0 and b or a) end end end
local function oczko(o) wal(o, 0, 0, 0, 4.6, .3, PAL.p2woda) wal(o, -.3, .2, .3, 2.6, .1, PAL.p2wodaj) o:box(1, -.6, .3, .9, .9, .5, PAL.p2lotos) end
local function stolowa(o) wal(o, 0, 0, 0, 4.6, 1.8, PAL.p3skalac) wal(o, 0, 0, 1.8, 4, 1.6, PAL.p3skala) wal(o, 0, 0, 3.4, 3.4, 1.4, PAL.p3skalaj) wal(o, 0, 0, 4.8, 3.6, .5, PAL.p3krem) end
local function iglica(o) for i = 0, 3 do o:box(0, 0, i * 1.6, 2.6 - i * .5, 2.6 - i * .5, 1.6, i % 2 == 0 and PAL.p3skala or PAL.p3fio) end end
local function wieza(a, b) return function(o) o:box(0, 0, 0, 2.6, 2.6, 4.2, PAL.p4mur) o:box(0, -1.35, 2.2, .8, .1, 1.2, PAL.p4zlb) o:box(0, 0, 4.2, 3, 3, .4, PAL.p4murj) wal(o, 0, 0, 4.6, 2.6, 1, a) wal(o, 0, 0, 5.6, 1.6, .8, b) o:box(0, 0, 6.4, .3, .3, 1, PAL.p4mosj) end end
local function szklo(o) for _, q in { { 0, 0, 3.6, 1 }, { 1.1, -.4, 2.2, .8 }, { -.9, .5, 1.7, .7 } } do o:box(q[1], q[2], 0, q[4], q[4], q[3], PAL.p4szk) o:box(q[1], q[2], q[3], q[4] * .6, q[4] * .6, .5, PAL.p4szkj) end end
local function filar(o) o:box(0, 0, 0, 2.8, 2.8, .8, PAL.p5murc) for i = 0, 2 do o:box(0, 0, .8 + i * 1.5, 1.9, 1.9, 1.5, i % 2 == 0 and PAL.p5mur or PAL.p5murj) end o:box(0, 0, 5.3, 2.8, 2.8, .8, PAL.p5murj) end
local function bloki(o) o:box(-.8, 0, 0, 2.6, 2.4, 1.5, PAL.p5mur) o:box(1.6, .3, 0, 1.9, 2, 1.2, PAL.p5murc) o:box(-.4, .1, 1.5, 2.2, 1.9, 1.3, PAL.p5murj) end
local function sarkofag(o) o:box(0, 0, 0, 4.2, 2, 1.2, PAL.p5murc) o:box(0, 0, 1.2, 3.8, 1.6, .7, PAL.zlotoc) o:box(-1.2, 0, 1.9, 1.1, 1.1, .5, PAL.zloto) end
-- k = barwa ziemi, r = co rośnie (częstsze rzeczy wpisane kilka razy), g = jak gęsto, t = jak mocno tonie w mroku
local T = {
	las1 = { k = PAL.l1lakac, r = { lisc(PAL.drzewo5, PAL.drzewo3, PAL.drzewo1), lisc(PAL.drzewo3, PAL.drzewo1, PAL.drzewo2), krzak(PAL.drzewo3, PAL.drzewo2), siano }, g = .8, t = .46 },
	las2 = { k = PAL.l2blotoc, r = { lisc(PAL.l2liscc, PAL.l2lisc, PAL.l2skorj), krzak(PAL.l2liscc, PAL.l2lisc), kloda, krzak(PAL.l2skor, PAL.l2skorj) }, g = .8, t = .42 },
	las3 = { k = PAL.l3sw, r = { swierk(PAL.l3sw, PAL.l3swj), swierk(PAL.l3swj, PAL.l3dab), swierk(PAL.l3sw, PAL.l3dabj), glaz(PAL.skala, PAL.skalaj) }, g = .92, t = .36 },
	las4 = { k = PAL.l4las, r = { grzyb(PAL.l4mag, PAL.l4trz), grzyb(PAL.l4kap, PAL.l4blask), swierk(PAL.l4las, PAL.l4turc), krzak(PAL.l4turc, PAL.l4tur) }, g = .85, t = .4 },
	las5 = { k = PAL.l5sciolc, r = { lisc(PAL.l5lis, PAL.l5lisj, PAL.l5zlo), lisc(PAL.l5sciol, PAL.l5lis, PAL.l5lisj), krzak(PAL.l5lis, PAL.l5zlo), glaz(PAL.l5kam, PAL.l5sciez) }, g = .88, t = .42 },
	kanal = { k = PAL.kmurc, r = { mur, rura, mur, komora }, g = .62, t = .5 },
	zlom = { k = PAL.rdzac, r = { sterta, wrak(PAL.lakier), opony, wrak(PAL.kosz) }, g = .72, t = .46 },
	muzeum = { k = PAL.fioletc, r = { kolumna, gablota, kolumna, skrzynia }, g = .6, t = .5 },
	pus1 = { k = PAL.p1wydmac, r = { wydmy(PAL.p1wydmac, PAL.p1wydma), wydmy(PAL.p1cien, PAL.p1wydma), kaktus, zebra, wydmy(PAL.p1wydma, PAL.p1wydmaj) }, g = .66, t = .42 },
	pus2 = { k = PAL.p2trawc, r = { palma, palma, oczko, namiot(PAL.p2wiel, PAL.p2lotos), krzak(PAL.ppalmac, PAL.ppalma), palma }, g = .76, t = .42 },
	pus3 = { k = PAL.p3piasc, r = { stolowa, iglica, stolowa, glaz(PAL.p3skalac, PAL.p3skala), kaktus }, g = .78, t = .42 },
	pus4 = { k = PAL.p4noc, r = { wieza(PAL.p4kop, PAL.p4kopj), szklo, wieza(PAL.p4gra, PAL.p4graj), wydmy(PAL.p4wydc, PAL.p4wyd), wieza(PAL.p4fio, PAL.p4fioj) }, g = .72, t = .4 },
	pus5 = { k = PAL.p5gora, r = { filar, bloki, sarkofag, bloki, filar }, g = .54, t = .46 },
	pus = { k = PAL.piasekc, r = { wydma, wydma, kaktus, glaz(PAL.skala, PAL.piasek) }, g = .6, t = .42 },
}
-- dalsze strefy mają tło mapy w swoich plikach: pole MINI krainy albo całej strefy (ten sam zapis co wyżej)
for z = 4, #Sf.L do
	local Las = require(script.Parent.Las)
	local s = Las.STREFA[Sf.L[z].pre] or {}
	T[Sf.L[z].baza] = s.MINI or T.oboz or T.las1
	for _, n in Sf.L[z].kraje do T[n] = Las.L[n].MINI or s.MINI or T.las1 end
end
local function motyw(n) -- pus1..pus5 mają swoje wiersze, karawana bierze "pus"
	n = Sf.kraj(Sf.rodzic(n))
	return T[n] or T[n:match("^%a+")] or T.las1, T[n] and n or n:match("^%a+") end

local PAM = {}
local function rzecz(nm, m, i, sk)
	local kl = `{nm}{i}{sk}`
	if not PAM[kl] then
		local o = R.model(0, sk) m.r[i](o)
		local s = R.duszek(o, { prog = .5 * sk, cien = false })
		-- wszystko tonie w barwie nocy, żeby kraina na wierzchu była wyraźna
		for q = 0, s.w * s.h - 1 do
			local p = buffer.readu32(s.col, q * 4)
			if p ~= 0 then buffer.writeu32(s.col, q * 4, R.u32(R.mix({ bit32.band(p, 255), bit32.extract(p, 8, 8), bit32.extract(p, 16, 8) }, MROKC, m.t + .12))) end
		end
		PAM[kl] = s
	end
	return PAM[kl]
end
local TLA, kolej = {}, {}
-- gotowe tło w na h pikseli; sk = wielkość rzeczy
function Tt.tlo(n, w, h, sk)
	local m, nm = motyw(n)
	local kl = `{nm} {w} {h} {sk}`
	if TLA[kl] then return TLA[kl] end
	local b = buffer.create(w * h * 4)
	O.naBuforze(b, w, h, function()
		local z1, z2 = mie(m.k, PAL.mrokc, m.t + .3), mie(m.k, PAL.mrokc, m.t + .22)
		O.pkt(0, 0, w, h, z1)
		for y = 0, h - 1 do for x = (y * 7) % 11, w - 1, 11 do O.pkt(x, y, 2, 1, (x * 3 + y * 5) % 4 == 0 and z2 or z1) end end
		local g = Random.new(41)
		local kx, ky = 62 * sk, 27 * sk
		for r = -1, floor(h / ky) + 3 do for i = -1, floor(w / kx) + 1 do
			local x, y, los, co = (i + (r % 2) * .5) * kx + g:NextNumber(-.2, .2) * kx, r * ky + g:NextNumber(-.3, .3) * ky, g:NextNumber(), g:NextInteger(1, #m.r)
			if los < m.g then local s = rzecz(nm, m, co, sk) O.plat(s, x + s.ox, y + s.oy) end
		end end
	end)
	table.insert(kolej, kl) TLA[kl] = b
	if #kolej > 3 then TLA[table.remove(kolej, 1)] = nil end
	return b
end
return Tt
