-- koty w bazach i ich roboty: wszystkie mapy po kolei (co leży, czy jest dość potworów, kartka z pamiętnika, podpowiedź, dokąd iść) i jedna robota od rozmowy do nagrody
-- CZESC = 0, 1 albo 2 (workspace: Czesc) = tylko co trzecia mapa; bez tego wszystkie
trybProbny()
local Zl, Kr = require(X.Zlecenia), require(X.Kronika)
local cz = tonumber(workspace:GetAttribute("Czesc"))
local zle, ile = 0, 0
local function blad(t) zle += 1 dane_ ..= `\nBLAD {t}` end
joyv = Vector2.new()
Ka.st.rady = setmetatable({}, { __index = function() return true end })
Ka.st.zl, Ka.st.kar = {}, {}
for i, n in Zl.KOLEJ do
	local z = Zl.ZL[n]
	if not Ka.POZ[z.na] then blad(`{n}: nie ma mapy {z.na}`) continue end
	if cz and i % 3 ~= cz then continue end
	for _, k in Zl.KOLEJ do Ka.st.zad[k], Ka.st.zl[k] = nil, nil end
	Ka.st.zad[n], Ka.st.zl[n] = "koniec", 0 Ka.wersja += 1
	przenies(z.na) Mi.wszedl() czasu(.1) ile += 1
	local l, wr = {}, 0
	for _, o in Ka.rzeczy(z.na) do if o.zlec == n then table.insert(l, o) if zajete(o.x, o.y) then blad(`{n}: {z.tab} stoi w ścianie na {z.na}`) end end end
	for _, w in wrogowie do if z.typ == "poluj" and w.typ == z.co or z.typ == "boss" and w.bt and w.bt.boss then wr += 1 end end
	if z.typ == "poluj" or z.typ == "boss" then if wr < z.ile then blad(`{n}: na {z.na} jest {wr} z {z.ile} ({z.co or "boss"})`) end
	elseif #l ~= z.ile then blad(`{n}: na {z.na} leży {#l} z {z.ile} ({z.tab})`) end
	for _, q in Zl.KART do if q.n == z.na then local jest = false for _, o in Ka.rzeczy(z.na) do if o.id == "kartka" .. z.na then jest = true end end if not jest then blad(`{z.na}: nie ma kartki`) end end end
	local c_ = Zl.cel(z.na) if not (c_ and c_.x) then blad(`{n}: podpowiedź nie wie, dokąd iść na {z.na}`) end
end
-- cała droga: kot z bazy, robota, powrót, nagroda
for _, k in Zl.KOLEJ do Ka.st.zad[k], Ka.st.zl[k] = nil, nil end
Ka.st.zad.kanal1 = "koniec" Ka.wersja += 1
przenies("zaulek") Mi.wszedl() czasu(.2)
local o = nil for _, q in Mi.OB.zaulek do if q.zl == "kanal1" then o = q end end
if not o or o.ukr then blad("kot nie stoi w zaułku") end
kot.x, kot.y = o.st[1], o.st[2] o.klik() if Zl.stan("kanal1") ~= "ma" then blad("robota się nie zaczęła") end
przenies("kanal2") Mi.wszedl() czasu(.2)
for _, q in Ka.rzeczy("kanal2") do if q.zlec then kot.x, kot.y = q.x, q.y - .5 kot.camx = nil czasu(.1) end end
if Zl.stan("kanal1") ~= "gotowe" then blad(`robota stoi na {Zl.ile("kanal1")}`) end
przenies("zaulek") Mi.wszedl() czasu(.2)
kot.x, kot.y = o.st[1], o.st[2] kot.camx = nil
local zl = kot.zl o.mowi() if Zl.stan("kanal1") ~= "koniec" or kot.zl <= zl then blad("nie ma nagrody") end
czasu(.3)
-- okno: trzy zakładki
local PAN = Pa.PAN_()
for i, n in Zl.KOLEJ do if i % 4 ~= 0 then Ka.st.zad[n] = "koniec" end end Ka.st.kar.kanal2 = true Ka.wersja += 1
for _, t in { "kot", "hist", "tab" } do PAN.quest.tab = t Pa.otworz("quest") czasu(.4) Pa.H.ulozone() czasu(.2) kl() end
dane_ = `mapy {ile} BLEDY {zle}` .. dane_
return gotowe(3)
