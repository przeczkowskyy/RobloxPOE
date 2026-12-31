-- Dwie gry przez prawdziwy serwer pokoi: node sucho/razem.mjs "testy/razem.luau|wynik.png". A zaczyna jako gospodarz, B jest gościem.
local function razem(s, co) for i = 1, math.ceil(s * 60) do if co then co(i) end A.krok(1 / 60) B.krok(1 / 60) SIEC.krok(1 / 60) end end
local ok, zle = 0, 0
local function spr(n, w, d) if w then ok += 1 else zle += 1 print("ŹLE " .. n, d) end end
local EA, EB, FA, FB = A.X.Elity, B.X.Elity, A.X.Efekty, B.X.Efekty
EA, EB, FA, FB = require(EA), require(EB), require(FA), require(FB)
local function poId(l) local t = {} for _, w in l do if w.id then t[w.id] = w end end return t end
local function zero() table.clear(SIEC.ile) table.clear(SIEC.baj) table.clear(SIEC.maks) end
A.trybProbny() B.trybProbny() A.szyb(true) B.szyb(true)

-- 1. pełna plansza dla gościa: wszystkie potwory, elity, życie
A.przenies("kanal2") A.Mi.wszedl() razem(.5)
local kot, wr = A.kot, A.wrogowie
local X0, Y0 = kot.x, kot.y
local TY = { "szczur", "proca", "osilek", "szlam" }
local i = 0
while #wr < 85 do i += 1 local a, r = i * 2.4, 3 + i % 9 local x, y = X0 + math.cos(a) * r, Y0 + math.sin(a) * r A.bestia(TY[i % 4 + 1], x, y, 1.25) end
for q, m in EA.MOCE do EA.ustaw(wr[#wr - q], q % 2 + 1, { m.id }) end
wr[3].hp *= .4
B.przenies("kanal2") B.Mi.wszedl() razem(3, function() kot.niet = 9 B.kot.niet = 9 end)
spr("role", A.Ra.gosp and not B.Ra.gosp and A.Ra.ile == 2 and B.Ra.ile == 2)
local function porownaj(n, luz)
	local b, el, dal, roz = poId(B.wrogowie), 0, 0, 0
	for _, w in wr do
		if w.bt and w.hp > 0 and w.id then
			local v = b[w.id]
			if not v then spr(n .. " brak potwora", false, w.typ) else
				if w.typ ~= v.typ or w.mhp ~= v.mhp or EA.kod(w) ~= EB.kod(v) or w.el and EA.nazwa(w) ~= EB.nazwa(v) then roz += 1 end
				if math.abs(w.hp - v.hp) > w.mhp * .03 then roz += 1 print("życie", w.typ, w.hp, v.hp, w.mhp, w.czeka) end
				if w.el then el += 1 end
				local d = math.sqrt((w.x - v.x) ^ 2 + (w.y - v.y) ^ 2) if d > luz then dal += 1 end
			end
		end
	end
	spr(n .. " opis i życie", roz == 0, roz) spr(n .. " miejsca", dal == 0, dal)
	print(n, "potwory", #wr, #B.wrogowie, "elity", el)
end
porownaj("plansza", 1.6)
print("największa paczka", SIEC.maks["1zd"], "wiadomości o potworach", SIEC.ile["#n"])

-- 2. ruch 85 rozzłoszczonych potworów
zero()
razem(5, function(k) kot.niet = 9 B.kot.niet = 9 kot.hp = kot.mhp B.kot.hp = B.kot.mhp if k < 200 then kot.x, kot.y = X0 + math.sin(k / 40) * 3, Y0 end for _, w in wr do if w.bt and w.hp > 0 then w.zly = true w.czeka = nil end end end)
print("ruch: klatek/s", SIEC.ile["1kl"] / 5, "bajtów/s", SIEC.baj["1kl"] / 5, "największa", SIEC.maks["1kl"], "zdarzeń/s", (SIEC.ile["1zd"] or 0) / 5, "bajtów/s", (SIEC.baj["1zd"] or 0) / 5, "gość/s", SIEC.ile["2kl"] / 5)
porownaj("ruch", 3)
spr("limit klatek", SIEC.S.gracze[1].zek > 5, SIEC.S.gracze[1].zek)

-- 3. każdy rodzaj ataku z nowymi polami
local function czysto() for _, G in { A, B } do G.Be.czysc() end end
for _, w in wr do w.zly = false w.dosc = 9 w.czeka = true end
czysto() razem(.3) czysto()
local w
for _, v in wr do if v.id and v.hp > 0 and not v.el then w = v break end end
kot.x, kot.y, B.kot.x, B.kot.y = X0, Y0, X0 + 1, Y0 + 1
local Be = A.Be
local dl = 20
table.insert(Be.poc, { typ = "elrzep", x = X0 + 30, y = Y0, z = 1, vx = .1, vy = 0, t = 0, dl = dl, dmg = 5, kto = w, ef = "jad", r = 1.7, goni = 90, przez = true })
table.insert(Be.poc, { typ = "kamyk", x = X0 + 30, y = Y0, z = 1, vx = .1, vy = .1, t = 0, dl = dl, dmg = 5, kto = w, wraca = true, przez = true })
table.insert(Be.poc, { typ = "ser", x = X0, y = Y0, z = 3, X0 = X0, Y0 = Y0, X = X0 + 5, Y = Y0 + 4, t = 0, dl = dl })
Be.strefa(X0 + 30, Y0, 2, dl, 7, w, nil, A.O.c("ff00ff"), "ogien")
Be.stozek(X0 + 30, Y0, 77, 40, 6, dl, 8, w, nil, { od = 1.5, ef = "mroz" })
Be.pas(X0 + 30, Y0, 33, 9, 1.2, dl, 9, w, nil, { od = .5, ef = "lep" })
Be.fala(X0 + 60, Y0, .5, 40, .6, 4, w, { ef = "oglusz", rot = 120, luk = 50 })
Be.promien({ x = X0 + 60, y = Y0, a = 10, da = 5, od = 1, za = 6, uprz = 9, dl = dl, sz = .8, dmg = 4, kto = w, ef = "ogien" })
Be.kaluza(X0 + 60, Y0, 2, dl, { dmg = 3, ef = "jad", moc = 2, kolor = A.O.c("33ff33") })
Be.ciag(X0 + 60, Y0, 9, -5, dl, w)
razem(.4)
local POLA = { poc = { "typ", "dl", "dmg", "ef", "r", "goni", "wraca", "przez", "X", "Y" }, strefy = { "ks", "ro", "dl", "dmg", "kolor", "ef", "rot", "luk", "sz", "od" }, fale = { "ro", "v", "dmg", "ef", "rot", "luk", "kolor" }, prom = { "da", "od", "za", "uprz", "dl", "sz", "dmg", "ef" }, kal = { "ro", "dl", "dmg", "ef", "moc", "kolor" }, cia = { "ro", "sila", "dl" } }
for n, pola in POLA do
	local a, b = A.Be[n], B.Be[n]
	spr("ile " .. n, #a > 0 and #a == #b, #a .. " " .. #b)
	for k, q in a do
		local v = b[k]
		if v then for _, p in pola do if (q[p] or false) ~= (v[p] or false) and not (p == "dmg" and not q[p] and v[p] == 0) and not (n == "strefy" and p == "od" and not q.ks) then spr(n .. "." .. p, false, tostring(q[p]) .. " u gościa " .. tostring(v[p])) end end if q.kto then spr(n .. ".kto", v.kto and v.kto.id == q.kto.id) end end
	end
end
czysto()

-- 4. gość bije elitę, wampir się leczy, efekt widać u drugiego gracza, wybuch po śmierci
local function elita(m) local v = A.bestia("szczur", X0 + 4, Y0, 1.25) v.czeka, v.ukr, v.zly, v.dosc = nil, nil, false, 99 EA.ustaw(v, 1, { m }) razem(.4) return v, poId(B.wrogowie)[v.id] end
local a, b = elita("wampir")
spr("nowa elita dociera", b and b.el and b.el.ma.wampir)
b.x, b.y = a.x, a.y
local h0 = a.hp
B.zran(b, a.mhp * .1, 0, 0, 0) razem(.5)
spr("cios gościa", a.hp < h0 * .97, a.hp / h0)
local h1 = a.hp
EB.uderzyl(b) razem(.4)
spr("wampir leczy się u gospodarza", a.hp > h1, a.hp .. " z " .. h1)
FB.czysc() FB.daj("lod", 1) razem(.3)
spr("efekt gościa widać", (A.Ra.inni[2].ef or 0) > 0, A.Ra.inni[2].ef)
FB.czysc()
a, b = elita("bomba") czysto()
B.zran(b, 1e5, 0, 0, 0) razem(.4)
spr("śmierć od gościa", a.hp <= 0 and b.hp <= 0) spr("wybuch u obu", #A.Be.strefy > 0 and #B.Be.strefy > 0, #A.Be.strefy .. " " .. #B.Be.strefy)
razem(1.5) czysto()

-- 5. gość dostaje cios z efektem
B.S.unik = 0
local v = elita("kolce")
B.kot.x, B.kot.y, kot.x, kot.y = X0 + 4, Y0 + 1.4, X0, Y0 B.kot.niet, B.kot.hp = 0, B.kot.mhp
razem(.3)
table.insert(A.Be.poc, { typ = "elrzep", x = B.kot.x + 2, y = B.kot.y, z = 1, vx = -6, vy = 0, t = 0, dl = 2, dmg = 12, kto = v, ef = "jad", przez = true })
B.kot.niet = 0 razem(.9, function() if B.kot.niet > 1 then B.kot.niet = 0 end end)
spr("pocisk zatruł gościa", FB.ma("jad"), B.kot.hp / B.kot.mhp)
FB.czysc() czysto()

-- 6. gospodarz wychodzi: gość przejmuje potwory z elitami, a potem dawny gospodarz wraca jako gość
local n0, e0 = 0, 0 for _, q in B.wrogowie do if q.hp > 0 then n0 += 1 if q.el then e0 += 1 end end end
A.przenies("zaulek") A.Mi.wszedl() razem(1, function() kot.niet = 9 B.kot.niet = 9 end)
spr("gość został gospodarzem", B.Ra.gosp and B.Ra.ile == 1)
razem(3, function() B.kot.niet = 9 B.kot.hp = B.kot.mhp for _, q in B.wrogowie do if q.hp > 0 then q.czeka = nil q.zly = true end end end)
local n1, e1 = 0, 0 for _, q in B.wrogowie do if q.hp > 0 then n1 += 1 if q.el then e1 += 1 end end end
spr("elity zostały", e1 == e0 and e0 > 5, e0 .. " " .. e1) print("po przejęciu", n0, n1, "elity", e1)
A.przenies("kanal2") A.Mi.wszedl() razem(2.5, function() kot.niet = 9 B.kot.niet = 9 end)
spr("dawny gospodarz jest gościem", not A.Ra.gosp and B.Ra.gosp)
local e2 = 0 local pa = poId(A.wrogowie) for _, q in B.wrogowie do if q.el and q.hp > 0 and pa[q.id] and EA.kod(pa[q.id]) == EB.kod(q) and pa[q.id].mhp == q.mhp then e2 += 1 end end
spr("elity po powrocie", e2 == e1, e2 .. " " .. e1)

-- 7. zepsute wiadomości od gospodarza: gra gościa nie może się wywalić
local g = Random.new()
local ZLE = { 0, -1, 1e8, -1e8, .5, 3, 7, 255, 65536, true, false, "", "ogien", "jad", "st", "pas", "elrzep", "szczur", "kamyk", "../..", "nil", "%s" }
local NAZ = { "sk", "n", "z", "o", "x", "p", "s", "f", "r", "k", "wej", "b", "zl", "d", "w", "kr", "cg", "u", "pok", "mur", "gotowe", "zeg", "skp", "c", "zab", "lod", "stun", "roz", "bos", "wsk", "wam", "czysc" }
local bl, ile = {}, 0
A.Ra.scisle, B.Ra.scisle = true, true
local TYP = { "szczur", "proca", "osilek", "szlam", "krol", "nic" }
local function smiec(G, od, nz)
	local e = { nz }
	for k = 2, g:NextInteger(1, 26) do e[k] = ZLE[g:NextInteger(1, #ZLE)] end
	if g:NextNumber() < .5 then -- połowa: pierwsze pole ma sens, żeby dojść dalej
		if nz == "p" then e[2] = ({ "elrzep", "kamyk", "ser", "rkostka", "trumna", "bandaz" })[g:NextInteger(1, 6)]
		elseif nz == "n" then e[2], e[3] = 50000 + g:NextInteger(1, 400), TYP[g:NextInteger(1, #TYP)] e[17] = g:NextInteger(0, 2 ^ 30)
		elseif nz == "u" then e[2] = ({ "_luk", "_roz", "_dwie", "doskok", "kula" })[g:NextInteger(1, 5)]
		else for _, q in G.wrogowie do if q.id and g:NextNumber() < .1 then e[2] = q.id break end end end
	end
	return e
end
local function proba(n, f) local o, e = xpcall(f, debug.traceback) if not o then e = tostring(e) local s = e:split("\n")[1]:sub(1, 90) local il = 0 for _, l in e:split("\n") do if l:find("luau:") and il < 4 then il += 1 s ..= " <" .. (l:match("%(([%w_/]+%.luau:%d+)") or l:sub(1, 60)) end end e = s bl[n .. " " .. tostring(e):sub(1, 200)] = (bl[n .. " " .. tostring(e):sub(1, 200)] or 0) + 1 end end
for tura = 1, 60 do
	for _, nz in NAZ do ile += 1
		if nz ~= "czysc" or tura % 10 == 0 then proba("A " .. nz, function() A.Ra.przyszlo("zd", 2, { smiec(A, 2, nz) }) end) end
		if nz ~= "czysc" then proba("B " .. nz, function() B.Ra.przyszlo("zd", 1, { smiec(B, 1, nz) }) end) end
	end
	for _ = 1, 4 do local d = g:NextInteger(2, 200) local q = buffer.create(d) for j = 0, d - 1 do buffer.writeu8(q, j, g:NextInteger(0, 255)) end buffer.writeu8(q, 0, g:NextInteger(1, 2)) proba("klatka", function() A.Ra.klatka(2, q) B.Ra.klatka(1, q) end) end
	for _ = 1, 6 do proba("gra A", function() A.kot.hp, A.kot.niet = A.kot.mhp, 0 A.krok(1 / 60) end) proba("gra B", function() B.kot.hp, B.kot.niet = B.kot.mhp, 0 B.krok(1 / 60) end) end
end
local nb = 0 for k, q in bl do nb += 1 print("BŁĄD×" .. q, k) end
spr("zepsute wiadomości", nb == 0, nb) print("zepsutych wiadomości", ile * 2)
print("dobrze " .. ok .. ", źle " .. zle)
A.kl(0, 0, A.O.FW, A.O.FH) B.kl(0, 0, B.O.FW, B.O.FH) table.insert(A.arkusz, B.arkusz[1])
return A.gotowe(1)
