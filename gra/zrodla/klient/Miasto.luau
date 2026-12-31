--!native
--!optimize 2
-- Klockowe modele zaułka: ubrania i czapki kotów, miska na ogniu, auta, otwierany karton i drogowskaz. Jednostki i kierunki jak w Modele.luau: przód patrzy na -y.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local MO = require(script.Parent.Rzeczy).model
local Ms = {}
local sin, cos, pi, floor = math.sin, math.cos, math.pi, math.floor

-- ---------- koty ----------
local function fut(n) return { a = PAL[n], p = PAL[n .. "p"], b = PAL[n .. "b"] } end
-- drewniana chochla: trzonek w łapie, czerpak na końcu
function MO.lyzka(w) w:m(0, 0, -1.6, 1.1, 1.1, 15, PAL.skora) w:m(0, 0, 12.6, 3, 1.6, 3.2, PAL.skoraj) end
function MO.klucz(w) w:m(0, 0, -2, 1.6, 1.2, 11, PAL.stal) w:m(0, 0, 8.6, 5, 1.6, 2.4, PAL.stalj) for q = -1, 1, 2 do w:m(q * 1.9, 0, 11, 1.4, 1.6, 2.6, PAL.stalj) end end
function MO.wedka(w) w:m(0, 0, -3, 1.3, 1.3, 14, PAL.skora) w:m(0, 0, 11, .9, .9, 11, PAL.skoraj) w:m(0, -1.4, 1.6, 2, 1.6, 2, PAL.stal) w:m(0, -.6, 8, .5, .5, 14, PAL.papier) w:m(0, -.8, 6, 1.6, 1.4, 1.8, PAL.czer) end
-- kij Dziadka stoi obok niego na ziemi: sękate drewno, na końcu świecący kłębek Wielkiej Włóczki i zwisająca nitka; x = z której strony
local function kij(b, x, y)
	b:m(x * .72, y + .6, 2.2, 5.4, 2.6, 2.6, PAL.zielc) b:m(x * .92, y, 2, 2.8, 3, 3, PAL.bialy)
	b:m(x, y, -5.6, 1.8, 1.8, 13, PAL.buryp) b:m(x - .3, y, 7.4, 1.8, 1.8, 9, PAL.pien) b:m(x, y, 16, 2.6, 2.6, 1.8, PAL.buryp) b:m(x, y, 5.4, 2.4, 2.4, 1.2, PAL.zloto)
	for q = -1, 1, 2 do b:m(x + q * 3, y, 17, 1.4, 1.6, 3.6, PAL.buryp) end
	b:m(x, y, 18, 6, 4.6, 5.6, PAL.czer) b:m(x, y, 19, 4.6, 6, 3.6, PAL.czer) b:m(x, y, 17.3, 4.2, 4.2, 7, PAL.czerj)
	b:m(x, y - 3.1, 19.2, 4.4, .4, .9, PAL.blyskj) b:m(x, y - 3.1, 21.2, 3.4, .4, .9, PAL.blyskj) b:m(x - 2.4, y - 2.6, 11.6, .8, .8, 7, PAL.czerj) b:m(x - 3, y - 2.6, 10.6, 1.8, .8, 1, PAL.czerj)
end
-- zwinięte pergaminy z zadaniami, przewiązane wstążką
function MO.zwoj(w) w:m(0, 0, -2, 3, 3, 10, PAL.papier) w:m(0, 0, -2.4, 2.2, 2.2, .6, PAL.skoraj) w:m(0, 0, 7.8, 2.2, 2.2, .6, PAL.skoraj) w:m(0, 0, 2, 3.5, 3.5, 1.4, PAL.czer) end
-- wy = to, co K.rysuj dostaje jako ubranie
Ms.KOTY = {
	sklep = { fut = fut("popiel"), stroj = { t = PAL.krem, n = PAL.portki, b = PAL.skora, szal = PAL.guzik },
		tulow = function(b) b:m(0, -2.95, -.2, 6.6, .5, 6, PAL.guzik) b:m(0, -3.3, .9, 3.6, .4, 2, PAL.pasek) b:m(.6, -3.5, 1.7, 1.5, .4, 1.5, PAL.zloto) end,
		-- płaska czapka z daszkiem, uszy wystają
		glowa = function(h) h:m(0, .3, 10.7, 15.4, 13.2, 1.9, PAL.skora) h:m(0, .5, 12.6, 12.2, 10.6, 1.3, PAL.skora) h:m(0, -7.6, 10.2, 10.4, 3.2, 1.1, PAL.buryp) h:m(0, .5, 13.9, 2, 2, .8, PAL.skoraj) end },
	zaklinacz = { fut = fut("czarny"), stroj = { t = PAL.fioletc, n = PAL.fioletc, b = PAL.latarnia, szal = PAL.oknod }, prawa = { m = "lyzka" },
		tulow = function(b) b:m(0, -3, .3, 1.8, .5, 5.4, PAL.fiolet) b:m(0, -3.4, 4.4, 1.8, .6, 1.8, PAL.zloto) end,
		-- wysoki spiczasty kapelusz, czubek opada do tyłu
		glowa = function(h)
			for q = -1, 1, 2 do h:m(q * 3.9, -6.06, 3.5, 3.8, .3, 5.3, PAL.zielj) end
			local k = h:at(0, .12, 1.12, 0, 1, 13) -- zsunięty na tył głowy, żeby było widać pyszczek
			k:m(0, .6, 0, 16.4, 13.4, 1.1, PAL.fioletc) k:m(0, .8, 1.1, 10.6, 9.6, 3.4, PAL.fioletc) k:m(0, .8, 1.1, 11.2, 10.2, 1.2, PAL.zloto)
			k:m(.2, 1.4, 4.5, 7.8, 7, 3.2, PAL.fioletc) k:m(.8, 2.3, 7.7, 5, 4.6, 3, PAL.fioletc) k:m(1.9, 3.6, 10.5, 2.8, 2.8, 2.2, PAL.fiolet)
			k:m(-1.4, -2.3, 5, 2, .6, 2, PAL.blyskj)
		end },
	-- śpi na skrzynce pod kocykiem
	spioch = { fut = fut("bialy"), stroj = { t = PAL.nieb, n = PAL.nieb, b = PAL.nieb, szal = PAL.niebj }, tulow = function(b) b:m(0, -.5, -.6, 9.8, 7.6, 3.2, PAL.nieb) b:m(0, -.6, 1, 10.2, 8, .9, PAL.niebj) end,
		glowa = function(h) h:m(3.9, -6.02, 3.3, 5, .3, 6, PAL.bialyp) h:m(-3.4, 1, 11.3, 5, 6, .5, PAL.bialyp) end },
	-- przy bramie: czapka listonosza i torba
	brama = { fut = fut("bury"), stroj = { t = PAL.niebc, n = PAL.latarnia, b = PAL.skora, szal = PAL.zloto }, tulow = function(b) b:m(0, -2.9, 0, 1.4, .5, 6.6, PAL.skoraj) b:m(4.6, -.6, -1.4, 2.4, 5, 4, PAL.skora) b:m(5.7, -.6, .6, .5, 5.2, 2, PAL.skoraj) end,
		glowa = function(h) h:m(0, .2, 10.7, 14.8, 12.8, 1.2, PAL.niebc) h:m(0, .4, 11.9, 13, 11.2, 2, PAL.nieb) h:m(0, -7.2, 10.4, 9.6, 2.8, 1, PAL.latarnia) h:m(0, -5.6, 12, 2.4, .5, 1.7, PAL.zloto) end },
	-- rozdaje zadania: kapelusz podróżnika z piórkiem, chusta i zwój w łapie
	quest = { fut = fut("bialy"), stroj = { t = PAL.ziel, n = PAL.skora, b = PAL.latarnia, szal = PAL.czer }, prawa = { m = "zwoj" },
		tulow = function(b) b:m(0, -3, 0, 1.6, .5, 6.4, PAL.skora) b:m(0, -3.4, 3.4, 2.2, .5, 2.2, PAL.zloto) end,
		glowa = function(h) h:m(3.9, -6.02, 3.3, 5, .3, 6, PAL.bialyp) h:m(0, 0, 10.6, 19, 17, 1.2, PAL.skora) h:m(0, .2, 11.8, 12.4, 10.8, 3.6, PAL.skora) h:m(0, .2, 11.8, 13, 11.4, 1.4, PAL.czer) h:m(0, .2, 15.4, 9.6, 7.6, 1, PAL.wieko) h:m(6.8, 1.5, 12.6, 1, 2.6, 5.6, PAL.zielj) h:m(6.8, 2.6, 17.4, 1, 2.2, 2, PAL.papier) end },
	plotka1 = { fut = fut("czarny"), stroj = { t = PAL.czerc, n = PAL.latarnia, b = PAL.skora, szal = PAL.czarnyb },
		glowa = function(h) for q = -1, 1, 2 do h:m(q * 3.9, -6.7, 8.2, 4.4, .4, .8, PAL.zloto) h:m(q * 3.9, -6.7, 3.2, 4.4, .4, .8, PAL.zloto) h:m(q * 6, -6.7, 3.2, .8, .4, 5.6, PAL.zloto) h:m(q * 1.8, -6.7, 3.2, .8, .4, 5.6, PAL.zloto) end end },
	plotka2 = { fut = fut("popiel"), stroj = { t = PAL.skoraj, n = PAL.guzik, b = PAL.skora, szal = PAL.ziel },
		glowa = function(h) h:m(0, .2, 9.4, 14.9, 12.9, 2.2, PAL.zielj) h:m(0, .3, 11.6, 12.8, 11, 2.2, PAL.ziel) h:m(0, .3, 13.8, 3.4, 3.4, 2.6, PAL.papier) end },
	-- kanały: hydraulik w czerwonej czapce z kluczem i rybak w żółtym sztormiaku
	hydraulik = { fut = fut("bury"), stroj = { t = PAL.czer, n = PAL.portki, b = PAL.skora, szal = PAL.portki }, prawa = { m = "klucz" },
		tulow = function(b) b:m(0, -2.95, -.2, 6.8, .5, 5, PAL.portki) for q = -1, 1, 2 do b:m(q * 2.4, -3, 4, 1.4, .6, 3, PAL.portki) b:m(q * 2.4, -3.4, 4.2, 1, .4, 1, PAL.zloto) end end,
		glowa = function(h) h:m(0, .3, 10.6, 15, 13, 2, PAL.czer) h:m(0, .5, 12.6, 12, 10.4, 1.5, PAL.czer) h:m(0, -7.4, 10.4, 10, 3, 1.1, PAL.czerc) h:m(0, -6.2, 12.2, 3.4, .5, 1.8, PAL.papier) for q = -1, 1, 2 do h:m(q * 2.6, -6.8, 1.4, 4, .8, 1.4, PAL.buryp) end end },
	rybak = { fut = fut("popiel"), stroj = { t = PAL.zloto, n = PAL.zlotoc, b = PAL.zielc, szal = PAL.nieb }, prawa = { m = "wedka" },
		tulow = function(b) for i = 0, 2 do b:m(0, -3, .4 + i * 2, 1.2, .5, 1.1, PAL.zlotoc) end end,
		glowa = function(h) h:m(0, .8, 10.4, 17.4, 16.4, 1.2, PAL.zlotoc) h:m(0, .3, 11.4, 14.4, 12.6, 2, PAL.zloto) h:m(0, .4, 13.4, 11, 9.6, 1.6, PAL.zloto) h:m(0, -6.4, .8, 6.4, .8, 2.4, PAL.popielb) end },
	-- Dziadek Mog: śnieżnobiały kot w zielonym płaszczu w łaty, w wysokiej włóczkowej czapce z dzwonkiem, z wielką brodą związaną czerwoną nitką
	dziad = { fut = fut("bialy"), stroj = { t = PAL.zielc, n = PAL.zielc, b = PAL.buryp, szal = PAL.czer },
		tulow = function(b)
			-- płaszcz do ziemi, rozchylony z przodu, ze złotą lamówką
			b:m(0, .4, -3.4, 9.6, 6.6, 4, PAL.zielc) b:m(0, .4, -3.8, 10.4, 7.4, 1.2, PAL.zloto) for q = -1, 1, 2 do b:m(q * 1.5, -3.2, -2.6, .9, .5, 8, PAL.zloto) end
			b:m(3.3, -3.2, -1.4, 2.4, .5, 2.2, PAL.fiolet) b:m(-3.4, -3.2, .6, 2, .5, 2, PAL.niebj) b:m(5, .4, -1.8, .5, 2.4, 2.4, PAL.rudyc)
			kij(b, -11.4, -3.4)
			-- futrzany kołnierz
			b:m(0, .2, 5.6, 10.2, 7.6, 1.6, PAL.krem)
		end,
		glowa = function(h)
			-- czapka: gruby ściągacz, trzy piętra w paski i czubek opadający na bok z dzwonkiem
			h:m(0, .4, 9.8, 16.4, 14.4, 2.6, PAL.czerc) for i = -3, 3 do h:m(i * 2.3, -6.9, 9.9, .7, .4, 2.4, PAL.czer) end
			h:m(0, .8, 12.4, 13.6, 12, 2.4, PAL.ziel) h:m(0, .9, 14.2, 13.8, 12.2, .8, PAL.zloto) h:m(.4, 1.2, 15, 10.6, 9.4, 2.6, PAL.ziel) h:m(1, 1.6, 17.6, 7.6, 7, 2.2, PAL.zielj)
			h:m(3.4, 2, 19, 6, 4.8, 2, PAL.ziel) h:m(6.6, 2, 17.4, 3, 3.4, 2.6, PAL.ziel) h:m(7.6, 2, 14.2, 3, 3, 3, PAL.zloto) h:m(7.6, .4, 14.4, 1.2, .4, 1, PAL.tusz)
			-- krzaczaste brwi i okulary-połówki
			for q = -1, 1, 2 do
				h:m(q * 4.1, -7, 8, 5.4, 1.3, 1.7, PAL.papier) h:m(q * 6.6, -7, 7.2, 1.4, 1.2, 1.6, PAL.papier)
				h:m(q * 3.9, -6.8, 2.8, 5, .5, .8, PAL.zloto) h:m(q * 6.2, -6.8, 2.8, .8, .5, 3.4, PAL.zloto) h:m(q * 1.6, -6.8, 2.8, .8, .5, 3.4, PAL.zloto)
			end
			h:m(0, -7, 4.6, 2.4, .5, .8, PAL.zloto)
			-- wąsy i broda: szerokie u góry, warstwami do pasa, na dole związana nitką
			for q = -1, 1, 2 do h:m(q * 3, -7.2, 1, 4.6, 1.6, 1.8, PAL.papier) h:m(q * 5.6, -7, -.2, 2, 1.4, 1.8, PAL.papier) end
			h:m(0, -6.4, -2.2, 12, 2, 3.6, PAL.papier) h:m(0, -7, -4.8, 10, 2.4, 3.2, PAL.bialyb) h:m(0, -7.4, -7.4, 7.2, 2.4, 3, PAL.papier) h:m(0, -7.4, -8.6, 4.8, 2.6, 1.3, PAL.czer) h:m(0, -7.4, -11, 3.6, 2, 2.6, PAL.papier)
			for q = -1, 1, 2 do h:m(q * 2.6, -8.3, -5.6, .7, .4, 3.4, PAL.szaryj) end h:m(0, -8.7, -7, .7, .4, 3, PAL.szaryj)
		end },
	-- złomowisko: mechanik w kombinezonie, gogle spawacza na czole
	sparky = { fut = fut("czarny"), stroj = { t = PAL.nieb, n = PAL.nieb, b = PAL.skora, szal = PAL.zloto },
		tulow = function(b) b:m(0, -2.95, -.2, 6.8, .5, 5, PAL.niebc) for q = -1, 1, 2 do b:m(q * 2.4, -3, 4, 1.4, .6, 3, PAL.niebc) b:m(q * 2.4, -3.4, 4.2, 1, .4, 1, PAL.zloto) end b:m(1.8, -3.4, .8, 2.2, .5, 2, PAL.olej) b:m(-4.6, -.4, 0, 1.6, 2, 5, PAL.stal) end,
		glowa = function(h) h:m(0, .2, 9.2, 15, 13, 1.6, PAL.buryp) for q = -1, 1, 2 do h:m(q * 3.4, -6.4, 8.6, 5.2, 1.2, 3.4, PAL.stal) h:m(q * 3.4, -7.1, 9.2, 3.8, .4, 2.2, PAL.guzik) h:m(q * 3.4 - .8, -7.3, 10.2, 1, .3, .8, PAL.oslonaj) end h:m(4.6, -6.1, 1.6, 2.4, .3, 1.6, PAL.olej) end },
	-- hala pras: majster w za dużym kasku; plac magnesu: operator dźwigu w odblaskach
	bolt = { fut = fut("bialy"), stroj = { t = PAL.zlotoc, n = PAL.olej, b = PAL.latarnia, szal = PAL.czer },
		tulow = function(b) b:m(0, -2.95, -.2, 6.6, .5, 5.4, PAL.skora) b:m(0, -3.3, .6, 4, .4, 2, PAL.wieko) b:m(1.2, -3.6, 1.6, .8, .5, 3, PAL.stal) b:m(-1, -3.6, 1.6, .7, .5, 2.4, PAL.czer) b:m(4.6, -.4, -.4, 1.6, 2, 4, PAL.stal) end,
		glowa = function(h) h:m(0, .3, 9.6, 16, 14.2, 1.2, PAL.zlotoc) h:m(0, .4, 10.8, 13.6, 12.2, 3, PAL.zloto) h:m(0, .4, 13.8, 10, 9, 1.2, PAL.zloto) h:m(0, .4, 10.8, 2.4, 12.8, 4.6, PAL.papier) h:m(0, -7.4, 9.6, 9, 2.6, 1, PAL.zlotoc) end },
	otis = { fut = fut("popiel"), stroj = { t = PAL.kamizelka, n = PAL.niebc, b = PAL.skora, szal = PAL.zloto },
		tulow = function(b) b:m(0, 0, 1.2, 7, 5.8, 1.1, PAL.blyskj) b:m(0, 0, 4, 7, 5.8, 1.1, PAL.blyskj) for q = -1, 1, 2 do b:m(q * 2.2, -3, .2, 1, .5, 5.6, PAL.blyskj) end b:m(-4.6, -.4, 0, 1.4, 2, 2.6, PAL.latarnia) b:m(-4.6, -.4, 2.6, .5, .5, 2.4, PAL.stal) end,
		glowa = function(h) h:m(0, .3, 9.6, 15.6, 13.8, 1.1, PAL.czer) h:m(0, .4, 10.7, 13.2, 11.8, 3.4, PAL.czer) h:m(0, -6.2, 11.4, 4, .5, 2, PAL.papier) for q = -1, 1, 2 do h:m(q * 7.8, .4, 4.4, 1.6, 4, 4.6, PAL.latarnia) h:m(q * 7, .4, 9, 1, 1.4, 3, PAL.latarnia) h:m(q * 2.8, -7.6, 2.4, 3.6, .9, 1.4, PAL.popielp) end end },
	-- muzeum: zaspany strażnik w za dużej czapce, archeolożka w kapeluszu i profesor od dinozaurów
	straznik = { fut = fut("popiel"), stroj = { t = PAL.guzik, n = PAL.latarnia, b = PAL.latarnia, szal = PAL.latarnia },
		tulow = function(b) b:m(0, -2.9, 0, 1.4, .5, 6.6, PAL.latarnia) b:m(-2.6, -3.1, 3.2, 2.2, .5, 2.2, PAL.zloto) b:m(0, -.2, -2, 9.6, 6.8, 1.4, PAL.latarnia) b:m(4.8, -.4, -3.4, 1.6, 2.4, 2.6, PAL.zloto) end,
		glowa = function(h) h:m(0, .3, 9.8, 15.4, 13.4, 1.8, PAL.latarnia) h:m(0, .4, 11.6, 17, 14.6, 2.6, PAL.guzik) h:m(0, -7.6, 9.6, 11, 3.4, 1, PAL.tusz) h:m(0, -7.2, 11.8, 3.4, .5, 2.6, PAL.zloto) for q = -1, 1, 2 do h:m(q * 3.9, -6.5, 5.2, 4.6, .5, 1.8, PAL.popielp) end end },
	archeo = { fut = fut("bury"), stroj = { t = PAL.piasek, n = PAL.piasekc, b = PAL.skora, szal = PAL.czer },
		tulow = function(b) b:m(0, -3, 0, 1.6, .5, 6.4, PAL.skora) for q = -1, 1, 2 do b:m(q * 2.8, -3.1, 2.6, 2, .5, 1.8, PAL.piasekc) end b:m(4.8, -.4, -1.6, 2.2, 4.6, 3.8, PAL.skora) b:m(5.8, -.4, .4, .5, 4.8, 1.6, PAL.wieko) end,
		glowa = function(h) h:m(0, .2, 10.4, 20, 18, 1.1, PAL.piasekc) h:m(0, .3, 11.5, 12.6, 11, 3, PAL.piasek) h:m(0, .3, 11.5, 13, 11.4, 1.2, PAL.skora) h:m(0, .3, 14.5, 9, 8, 1.4, PAL.piasek) for q = -1, 1, 2 do h:m(q * 3.9, -6.7, 6.2, 4.6, .4, .8, PAL.skora) h:m(q * 3.9, -6.7, 2.4, 4.6, .4, .8, PAL.skora) end end },
	prof = { fut = fut("bialy"), stroj = { t = PAL.papier, n = PAL.guzik, b = PAL.latarnia, szal = PAL.fiolet },
		tulow = function(b) b:m(0, .3, -3.2, 9.4, 6.6, 3.8, PAL.papier) for q = -1, 1, 2 do b:m(q * 2.6, -3.2, -.6, 2.2, .5, 2, PAL.pustka) end b:m(-2.6, -3.5, 1.2, .7, .4, 2.6, PAL.czer) b:m(-1.6, -3.5, 1.2, .7, .4, 2.2, PAL.nieb) b:m(0, -3.3, 4, 2.4, .6, 1.4, PAL.fiolet) end,
		glowa = function(h) for i = -2, 2 do h:m(i * 3.2, 1, 9.8, 3, 9 - (i % 2) * 2, 3.6 + (i % 2) * 1.8, PAL.pustka) end for q = -1, 1, 2 do h:m(q * 7.6, 1, 5, 2.4, 6, 5.4, PAL.pustka) h:m(q * 3.9, -6.8, 6.6, 5.2, .4, .8, PAL.tusz) h:m(q * 3.9, -6.8, 2.4, 5.2, .4, .8, PAL.tusz) h:m(q * 6.2, -6.8, 2.4, .8, .4, 5, PAL.tusz) h:m(q * 1.6, -6.8, 2.4, .8, .4, 5, PAL.tusz) h:m(q * 2.8, -6.8, .8, 4, .8, 1.4, PAL.pustka) end end },
	maly = { fut = fut("bialy"), stroj = { t = PAL.kamizelka, n = PAL.skoraj, b = PAL.bialyp, szal = PAL.czer }, glowa = function(h) h:m(-3.9, -6.02, 3.3, 5, .3, 6, PAL.bialyp) end },
}

-- koty z krain leśnych: KOT = { nazwa, function(fut) return opis end } w pliku krainy
do local Las = require(script.Parent.Las) for _, n in Las.N do local q = Las.L[n].KOT if q then Ms.KOTY[q[1]] = q[2](fut) end end end
-- ---------- miska na ogniu ----------
-- ośmiokąt z trzech klocków
local function kolko(o, x, y, z, r, h, k) for _, q in { { 2, .84 }, { .84, 2 }, { 1.5, 1.5 } } do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end
-- f = 0..7, płomienie i bąble wracają do początku
function Ms.ognisko(f)
	local o, fa = R.model(0, 1), f * pi / 4
	for i = 0, 7 do
		local a = i * pi / 4 + .2
		local h = 5.6 + 2.6 * sin(fa * (i % 2 + 1) + i * 2.1)
		local x, y = cos(a) * 8.6, sin(a) * 8.6
		o:m(x, y, .6, 3.4, 3.4, h * .62, PAL.ogien) o:m(x * .97, y * .97, .6 + h * .5, 2.4, 2.4, h * .5, PAL.ogienj) o:m(x * .95, y * .95, .6 + h * .9, 1.3, 1.3, h * .36, PAL.blyskj)
	end
	kolko(o, 0, 0, 3.6, 5, 2.4, PAL.latarnia) kolko(o, 0, 0, 6, 6.8, 3.4, PAL.latarnia) kolko(o, 0, 0, 9.2, 7.6, 1.3, PAL.stal) kolko(o, 0, 0, 10.5, 6, .3, PAL.zielj)
	for i, q in { { -2.6, -1.4 }, { 2, -2.8 }, { 1.4, 2.6 }, { -1.6, 3 } } do
		local e = (f + i * 2) % 8 -- bąbel rośnie, a potem pęka
		if e < 6 then local s = 1 + e * .32 o:m(q[1], q[2], 10.8, s, s, s * .7, e == 5 and PAL.papier or PAL.drzewo2) end
	end
	return R.duszek(o, { prog = .3 })
end

function Ms.poduszka()
	local o = R.model(40, 1)
	o:box(0, -.1, 0, 1.7, 1.7, .12, PAL.fiolet) o:box(0, -.1, .12, 1.5, 1.5, .1, PAL.fioletj)
	return R.duszek(o, { prog = .3 })
end

-- ---------- karton ze skrytką ----------
-- e = 0 zamknięty (jak na planszy), 1 klapy odgięte na boki
function Ms.karton(e)
	local o = R.model(0, 1)
	local W, D, H = 1.7, 2.6, 1.35
	o:box(0, 0, 0, W, D, H, PAL.karton)
	if e == 0 then o:box(0, 0, H, .3, D, .03, PAL.kartonj) return R.duszek(o, { prog = .3 }) end
	o:box(0, 0, H, W - .2, D - .2, .02, PAL.mrokc)
	-- to, co wystaje ze środka
	for _, q in { { -.3, -.7, .5, .5, .34, "rzad2" }, { .2, .1, .62, .5, .22, "stal" }, { -.25, .75, .5, .55, .4, "rzad3" } } do o:box(q[1], q[2], H, q[3], q[4], q[5] * e, PAL[q[6]]) end
	for q = -1, 1, 2 do
		o:at(q * W / 2, 0, H, 0, 1, 0, q * (-88 + 152 * e)):box(0, 0, 0, .07, D, W * .48, PAL.kartonj)
		o:at(0, q * D / 2, H, 0, 1, q * (88 - 146 * e)):box(0, 0, 0, W - .1, .07, .8, PAL.karton)
	end
	return R.duszek(o, { prog = .3 })
end

-- ---------- auta ----------
-- długość wzdłuż y; k = lakier, f = 0/1 obrót kół
local function kola(o, w, y1, y2, f)
	for q = -1, 1, 2 do for _, y in { y1, y2 } do
		o:box(q * (w / 2 - .22), y, .16, .5, 1.5, .98, PAL.latarnia) o:box(q * (w / 2 - .22), y, 0, .5, 1, 1.3, PAL.latarnia)
		if f == 0 then o:box(q * (w / 2 + .05), y, .5, .06, .8, .3, PAL.stalj) else o:box(q * (w / 2 + .05), y, .25, .06, .3, .8, PAL.stalj) end
	end end
end
local function swiatla(o, w, l, z)
	for q = -1, 1, 2 do o:box(q * (w / 2 - .5), -l / 2 - .03, z, .7, .12, .42, PAL.blyskj) o:box(q * (w / 2 - .45), l / 2 + .03, z, .6, .12, .4, PAL.czer) end
	for q = -1, 1, 2 do o:box(0, q * (l / 2 + .08), .45, w + .1, .3, .42, PAL.stal) o:box(0, q * (l / 2 + .25), .5, 1, .06, .3, PAL.papier) end
end
local AU = {}
function AU.osobowe(o, k, f, taxi)
	kola(o, 3.5, -2.5, 2.6, f) swiatla(o, 3.5, 8.2, .95)
	o:box(0, 0, .5, 3.5, 8.2, .7, k) o:box(0, 0, 1.2, 3.4, 7.8, .35, k)
	-- kabina: szyby, słupki, dach
	o:box(0, .45, 1.55, 3.1, 4.5, .62, PAL.szyba) o:box(0, .5, 2.17, 2.9, 3.8, .55, PAL.szyba) o:box(0, .5, 2.72, 2.95, 3.7, .2, k)
	for _, y in { -1.15, .7, 2.3 } do o:box(0, y, 1.55, 3.16, .22, 1.2, k) end
	for _, y in { -.6, 1.1 } do o:box(1.5, y, 1.75, .14, .35, .75, PAL.szybaj) o:box(-1.5, y, 1.75, .14, .35, .75, PAL.szybaj) end
	for q = -1, 1, 2 do o:box(q * 1.76, .1, 1.18, .06, .5, .12, PAL.stalj) end
	if taxi then
		o:box(0, .5, 2.92, 1.3, .6, .42, PAL.papier)
		for q = -1, 1, 2 do for i = -4, 4 do o:box(q * 1.77, i * .5 + .3, i % 2 == 0 and .95 or 1.15, .05, .5, .2, PAL.latarnia) end end
	end
end
function AU.furgon(o, k, f, _)
	kola(o, 3.6, -2.7, 2.6, f) swiatla(o, 3.6, 8.4, .95)
	o:box(0, 0, .5, 3.6, 8.4, .95, k) o:box(0, 1, 1.45, 3.6, 6.4, 2.05, PAL.papier) o:box(0, 1, 2, 3.66, 6.42, .5, k)
	o:box(0, -2.65, 1.45, 3.4, 1.3, .8, PAL.szyba) o:box(0, -2.45, 2.25, 3.3, .9, .7, PAL.szyba) o:box(0, -2.4, 2.95, 3.4, 1, .2, k)
end
-- jakie auta jeżdżą ulicą: rodzaj, lakier, częstość
Ms.AUTA = { { "osobowe", PAL.niebc, 3 }, { "osobowe", PAL.czerc, 3 }, { "osobowe", PAL.guzik, 2 }, { "osobowe", PAL.szaryj, 2 }, { "osobowe", PAL.zloto, 1, true }, { "furgon", PAL.ziel, 2 } }
function Ms.auto(nr, wPrawo, f)
	local a = Ms.AUTA[nr]
	local o = R.model(type(wPrawo) == "number" and wPrawo or wPrawo and 90 or 270, 1) -- liczba = dokładny kąt
	AU[a[1]](o, a[2], f, a[4])
	return R.duszek(o, { prog = .3 })
end

-- ---------- drogowskaz w krainie: strzałka do domu ----------
function Ms.drogowskaz()
	local o = R.model(45, 1)
	o:box(0, 0, 0, .5, .5, 3.5, PAL.pien) o:box(0, 0, 3.5, .7, .7, .2, PAL.wieko)
	o:box(-.1, -.35, 1.9, 3.1, .24, 1.15, PAL.skrzynia) o:box(-.1, -.4, 1.8, 3.2, .3, .18, PAL.wieko) o:box(-.1, -.4, 3, 3.2, .3, .18, PAL.wieko)
	-- grot strzałki po lewej i domek namalowany na desce
	for i = 0, 3 do o:box(-1.8 - i * .22, -.38, 1.75 + i * .2, .24, .28, 1.46 - i * .4, PAL.wieko) end
	for i = 0, 2 do o:box(.2, -.5, 2.42 + i * .14, 1.1 - i * .34, .06, .15, PAL.czer) end
	o:box(.2, -.5, 2.05, .8, .06, .38, PAL.papier) o:box(.2, -.54, 2.05, .24, .06, .26, PAL.skora)
	return R.duszek(o, { prog = .3 })
end
return Ms
