-- Wyprawa: przygotowuje nową losową mapę lasu, zanim kotek do niej dojdzie. Układ zależy od ziarna: we wspólnej grze daje je serwer (Pokoje.luau), więc wszyscy w pokoju mają tę samą mapę.
-- Liczenie idzie po kawałku w czasie jazdy taksówką albo biegu ścieżką. Nowa mapa powstaje, gdy minie czas odnowy (Odnowa.luau); wcześniej kotek wraca na tę samą.
local O, Lo, Sl = require(script.Parent.Obraz), require(script.Parent.Losuj), require(script.Parent.Skladak)
local Mi, Ka, Pt, Ra = require(script.Parent.Miejsca), require(script.Parent.Kampania), require(script.Parent.Portal), require(script.Parent.Razem)
local Od, No = require(script.Parent.Odnowa), require(script.Parent.Nory)
local Wy = {}
local CZEKA = 1.5 -- ile sekund czekać na ziarno z serwera
local g = Random.new()
local zad = nil -- { n = dokąd, t = od ilu sekund, z = zadanie Skladaka }
local function licz(ziarno) zad.ziarno = ziarno zad.z = Sl.zacznij(zad.n, ziarno) end
local nast = nil -- odnowa krainy (Odnowa.luau): { n, z = z jakiego ziarna ma powstać nowa mapa }
function Wy.odnow(n, z) nast, zad = { n = n, z = z }, nil end
-- kotek wraca na mapę, którą już zna: czeka na niego taka, jaką zostawił (portal albo nie minął jeszcze kwadrans)
local function zostaje(n) return O.ziarno[n] ~= nil and (Pt.wraca or Ka.byla(n) and not Od.minelo(n)) end
-- znana mapa mogła wypaść z pamięci, gdy kotek był w innej krainie; wtedy układa się jeszcze raz z tego samego ziarna
local function znana() zad.stara = true if not O.zlozona(zad.n) then licz(O.ziarno[zad.n]) end end
function Wy.krok(dt)
	local n, ciemno = Mi.dokad()
	if not n or not Lo.jest(n) or not O.jest(n) then return end -- atlas krainy może jeszcze jechać z serwera
	if not zad or zad.n ~= n then
		zad = { n = n, t = 0 }
		if nast and nast.n == n then licz(nast.z) elseif Pt.wraca and O.ziarno[n] then znana() else Ra.prosZiarno(n) end
	end
	zad.t += dt
	if not zad.z and not zad.stara then
		local z, ile = Ra.ziarno(n)
		if z or zad.t > CZEKA then
			-- na znaną mapę wraca się sam, chyba że inni gracze są teraz na innej: wtedy idzie się do nich
			if zostaje(n) and not (z and (ile or 0) > 0 and z ~= O.ziarno[n]) then znana() else licz(z or g:NextInteger(1, 2 ^ 31 - 2)) end
		end
	end
	if zad.z and not zad.z.gotowe then Sl.rob(zad.z, ciemno and .028 or .005) end -- na czarnym ekranie wolno liczyć dłużej
end
-- czy można już zmienić planszę (inaczej ekran zostaje jeszcze chwilę ciemny)
function Wy.mozna(n)
	if not Lo.jest(n) then return true end
	if not zad or zad.n ~= n then return false end
	if zad.z then return zad.z.gotowe == true end
	return zad.stara == true
end
-- wołane tuż przed wejściem na planszę; true = kraina zaczyna się od nowa, więc stare potwory i łup przepadają
function Wy.wez(n)
	local od = nast and nast.n == n and nast.z or nil
	nast = nil
	if not Lo.jest(n) then
		-- miasto i pustynia mają stałe mapy: po odnowie wracają potwory, przeszkody i skarby, a ziarno tylko odróżnia nowy pokój od starego
		if Pt.wraca then return false end
		O.ziarno[n] = od
		if not od and not Od.minelo(n) and not No.stara(n) and (n:sub(1, 3) == "las" or not n:match("^%a%a%a%d") or Ka.byla(n)) then return false end
		O.odswiez(n) Ka.nowa(n)
		return true
	end
	if not zad or zad.n ~= n then zad = { n = n, t = 0 } end
	if not zad.z and not zad.stara then if not od and zostaje(n) then znana() else licz(od or g:NextInteger(1, 2 ^ 31 - 2)) end end
	local q = zad
	zad = nil
	if q.z then Sl.rob(q.z) O.wstaw(n, q.z.w, q.ziarno, q.stara) end
	if q.stara then return false end
	Ka.nowa(n, q.z.w.u)
	return true
end
return Wy
