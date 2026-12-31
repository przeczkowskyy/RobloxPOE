-- wymagany poziom: rzecz i tom na za niski poziom kotka, zapis i wczytanie, czego wymaga świeży łup
local Ks, Ko = require(X.Ksiegi), require(X.Konto)
local PAN = Pa.PAN_()
local function mysza(x, y) _mx, _my = x * O.sk, y * O.sk mysz.jest = not dotyk palec = dotyk and { x, y } or nil end
local function klik(x, y, pr) mysza(x, y) czasu(.02) Pa.wcisk(x, y, pr) czasu(.02) Pa.pusc(x, y) czasu(.02) palec = nil end
local function gdzie(n, typ, id) for _, s in PAN[n].st do if s.typ == typ and s.id == id then return PAN[n].x + s.x + s.w / 2, PAN[n].y + s.y + s.h / 2 end end end
kot.awans = 9 Ka.st.lek = 2 kot.lvl, Po.lvl = 3, 3 Po.licz() czasu(.2)
Po.plecak = {} Um.tomy = {}
local a, b, d = Rz.nowy("dlugik", 3), Rz.nowy("dlugih", 1), Rz.nowy("lukh", 1)
Rz.wersja(a, "thunder") a.lv = Rz.poziom(a) b.lv = Rz.poziom(b) d.lv = 1
Po.plecak[1], Po.plecak[2], Po.plecak[3] = a, b, d
dane_ ..= `\npoziomy: {a.lv} {b.lv} {d.lv}`
for i = 1, 3 do local ok, co = Po.zaloz(i) dane_ ..= ` | {i} {tostring(ok)} {tostring(co)}` end
if not PAN.ekw.otw then Pa.przelacz("ekw") end czasu(.5)
for i = 1, 2 do local x, y = gdzie("ekw", "pl", i) mysza(x, y) if dotyk then klik(x, y) end czasu(.4) kl(0, 0, O.FW, O.FH) end
do local x, y = gdzie("ekw", "pl", 1) klik(x, y, true) czasu(.3) kl(0, 0, O.FW, O.FH) dane_ ..= ` po kliknięciu: {Po.eq.bron1 and Po.eq.bron1.d.n}` end
Pa.przelacz("ekw") czasu(.4)
-- tomy
table.insert(Um.tomy, 10) table.insert(Um.tomy, 2) Um.wersja += 1
Pa.przelacz("um") czasu(.5)
do local x, y = gdzie("um", "tom", 1) mysza(x, y) czasu(.3) kl(0, 0, O.FW, O.FH) klik(x, y, not dotyk) czasu(1.6) dane_ ..= ` | tom 10 otwarty: {tostring(PAN.tom.otw)}`
	x, y = gdzie("um", "tom", 2) klik(x, y, not dotyk) if not PAN.tom.otw then klik(x, y - 34) end czasu(2.6) dane_ ..= ` tom 2 otwarty: {tostring(PAN.tom.otw)}` kl(0, 0, O.FW, O.FH) end
-- zapis i wczytanie przez tekst, jak na serwerze
local J = game:GetService("HttpService")
Po.plecak = {} kot.lvl, Po.lvl = 12, 12
local id_ = {} for q in Rz.B do table.insert(id_, q) end table.sort(id_)
local zle, ile = 0, 0
for _, q in id_ do for jak = 1, 4 do for _, w in { false, "pyro", "frost" } do
	if w and not Rz.B[q].typ then continue end
	local it = Rz.nowy(q, jak) if w then Rz.wersja(it, w) it.lv = Rz.poziom(it) end
	local r = Ko.zRzeczy(J:JSONDecode(J:JSONEncode(Ko.rzecz(it)))) ile += 1
	if not r or r.wers ~= it.wers or r.lv ~= it.lv or r.jak ~= it.jak or r.pre[1] ~= it.pre[1] or math.abs(r.pre[2] - it.pre[2]) > .001 or #r.bon ~= #it.bon or Rz.nazwa(r) ~= Rz.nazwa(it) then zle += 1 if zle < 4 then dane_ ..= ` | ZLE {q} {jak} {tostring(w)}: {r and r.lv}/{it.lv} {r and r.pre[1]}/{it.pre[1]}` end end
end end end
dane_ ..= `\nzapis: {ile} rzeczy, źle {zle}`
-- świeży łup: ile razy wymaga więcej, niż kotek ma, i jak często trafia się wersja
for _, lv in { 1, 3, 5, 10 } do
	kot.lvl, Po.lvl = lv, lv Po.licz()
	local n, za, mx, wer, uni = 0, 0, 0, 0, 0
	for i = 1, 3000 do local it = Rz.los(2, 0)
		if it and it.d and not it.d.kr then n += 1 if (it.lv or 1) > lv then za += 1 end mx = math.max(mx, it.lv or 1) if it.wers then wer += 1 end if it.d.uni then uni += 1 end end end
	dane_ ..= `\npoziom {lv}: rzeczy {n}, za wysokie {za}, najwyższy {mx}, wersje {wer}, stare żywiołowe {uni}`
end
return gotowe(2)
