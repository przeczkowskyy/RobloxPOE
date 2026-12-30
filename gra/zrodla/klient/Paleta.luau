-- PALETA GRY. Jedyne miejsce z kolorami: plansza, postacie, przedmioty i okna biorą barwy stąd (narzędzia w Pythonie też czytają ten plik).
return {
	-- druk
	tusz = "2a1a3e", papier = "fffaf0", krem = "f3e4c6", cien = "4a3f6b",
	-- ziemia i ścieżki
	trawa = "a9c58b", trawac = "9bb97e", piasek = "dcc596", piasekc = "b8965e",
	-- drzewa, krzaki, pnącza: tylko zielenie, pień brązowy
	drzewo1 = "6b9f5b", drzewo2 = "7fb06a", drzewo3 = "578c54", drzewo4 = "679c5e", drzewo5 = "467a50", drzewo6 = "558a5a", drzewo7 = "39694a", drzewo8 = "477a55", pien = "84583e",
	-- kamień i woda
	mur = "d8cbb0", murc = "c8ba9e", posadzka = "e4d9c1", posadzkac = "d3c6ab", skala = "9c99a6", skalaj = "b4b1bb", woda = "6fa3ad", wodaj = "8dbbbf",
	-- miasto: płyty zaułka, chodnik, jezdnia, cegła, tynk, beton, szyby, śmietnik, kartony i przecięte domy z przodu
	bruk = "aba4ae", brukc = "a099a5", brukj = "b5afb6", chodnik = "cdc6bf", chodnikc = "c1b9b5", asfalt = "797589", asfaltc = "6c687d", kaluza = "7f93a8", kaluzaj = "a4b5c4",
	cegla = "a26c5b", ceglac = "87564b", ceglaj = "b58474", tynk = "8f99ac", tynkc = "78829a", beton = "bdb4ab", betonc = "a39a96", gzyms = "d9d0c1", szyba = "4b5c79", szybaj = "7088a5",
	kosz = "4f7569", koszc = "3b594f", karton = "c79f70", kartonc = "a87f55", kartonj = "dcbc90", mrok = "3b2f57", mrokc = "31264a", mrokj = "54476f",
	-- drobiazgi: latarnie, skrzynie, grzyby
	latarnia = "4a4763", swiatlo = "f2c552", skrzynia = "8d5f3f", wieko = "a97a45", grzyb = "a9553f",
	-- kotek: jedyny pomarańczowy w grze
	rudy = "f0913a", rudyc = "cc6130", roz = "e3a39b", kamizelka = "2f7d78", portki = "4b5f92", peleryna = "c8483c",
	-- futerka kotów z zaułka (pomarańczowy jest tylko kotek gracza): p = pręgi i łaty, b = pyszczek i brzuszek
	popiel = "918ea1", popielp = "69657f", popielb = "e6dcd6", czarny = "4f465c", czarnyp = "382f48", czarnyb = "bdb2c6", bialy = "efe6d8", bialyp = "b3987e", bialyb = "fffaf0", bury = "8c6e54", buryp = "644a3a", buryb = "dfcbab",
	-- potężne stwory (leśne golemy): ciemna kora, oliwkowy mech (inny niż zieleń drzew, żeby było je widać), czerwone ślepia
	wrog = "5d463b", wrogj = "7d6250", wrogc = "3d2e2b", mech = "7b7a35", mechj = "a39c49", slepia = "f0402c", pazur = "e4d8bf",
	-- króliki: zaczepne jasnoszare, spokojne w naturalnych futerkach
	krolik = "e6e2f2", futro2 = "b48e6c", futro3 = "d6bf98",
	-- przedmioty
	stal = "a5a8bd", stalj = "c8cad9", skora = "8d5f3f", skoraj = "d4b988", zloto = "f2c552", zlotoc = "cf943a",
	-- żywioły: ogień, zimno, błyskawice; rdzen = świecąca pierś golema, podmieniana na barwę jego żywiołu
	ogien = "e4572e", ogienj = "f9b04a", ogienc = "9c3322", zimno = "6cbfd9", zimnoj = "cdeff5", zimnoc = "2f7893", blysk = "f3cf3a", blyskj = "fff2a8", blyskc = "9a7212", rdzen = "f0402d",
	-- osłona: drugie życie, schodzi przed zdrowiem
	oslona = "5cc4d6", oslonaj = "d4f4f8", oslonac = "2f8a9e",
	-- chaos: rzeczy i obrażenia spoza żywiołów
	chaos = "c23a9b", chaosj = "f2a6d8", chaosc = "5a1f5c", schaos = "a3247e",
	-- mapa drzewka umiejętności
	mapa = "33254f", mapac = "2c1f45", mapaj = "4b3a70", mapaw = "6a5894",
	-- barwy znaczeń: życie, mana, leczenie, doświadczenie
	czer = "d2493d", czerj = "ea8074", czerc = "a2333a", nieb = "4a72b0", niebj = "86a8d6", niebc = "35538c", ziel = "4f9461", zielj = "8fc48f", zielc = "2c6e47", fiolet = "8a77b8", fioletj = "c0b3e0", fioletc = "65549a",
	-- okna
	guzik = "2f7f7a", pasek = "245f5d", pasekc = "1c4c4c", -- dół ekranu: umiejętności i tło paska doświadczenia
	okno = "8d5f3f", oknop = "e08434", oknod = "7a68ae", -- przycisk i nagłówek: ekwipunek, postać, drzewko
	 kropka = "e6d2aa", slot = "e0cda6", slotc = "cdb68a", sylw = "bfa577", duch = "a3895f", szary = "8a7480", szaryj = "a09cb4", pustka = "d5d3e2", tlozw = "efe2c6", tlomag = "c3d2ea", tloep = "d9cbec", tlorz = "f3dfa0",
	-- napisy statystyk na kartach: każda ma swój kolor i ikonkę
	sogien = "cf3f1c", szimno = "2b7dbd", sblysk = "a87400", skryt = "c4376f", skrytm = "8d3a86", sczar = "7350bf", satk = "84583e", stempo = "2f8a4e",
	shp = "b32636", sarmor = "505a78", sos = "1c8894", sunik = "6d8420", sluck = "3f7a2c", sszyb = "b0622a", smp = "35538c", sumd = "5b55c4", sodn = "23756f", szl = "94690f", sprz = "9a4a86", sprza = "6b6358", snogien = "a63d1c", snzimno = "2f7fa8", snblysk = "9c7a12", snakl = "7a4a8c",
	-- rzadkość przedmiotów i włóczki: zwykły, rzadki, epicki, legendarny; na końcu tomy
	rzad1 = "fffaf0", rzad2 = "4a72b0", rzad3 = "9262c9", rzad4 = "f2b52e", rzad5 = "2f7f7a",
}
