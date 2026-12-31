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
	-- kanały: płyty, mur z cegły, ściek i futro szczurów
	kanal = "7c8590", kanalc = "707a87", kanalj = "8b949c", kmur = "566a78", kmurc = "455766", kmurj = "71858f", szlam = "7f9a3c", szlamj = "a3bd55",
	-- złomowisko: rdza i ubity pył w zachodzącym słońcu
	rdza = "a8593a", rdzac = "743c33", rdzaj = "cf8453", pyl = "b8917a", pylc = "a67f6f", pylj = "caa588", olej = "4a4056", lakier = "c9b35c",
	szczur = "7a6470", szczurc = "5c4855", szczurj = "9c8590", ogon = "d99a92", brat = "4f5a4a", bratj = "6d7a60", korona = "f2c552",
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
	-- strefa leśna: każda kraina ma swoje wiersze (dopisywać tylko między swoim znacznikiem a następnym)
	-- [las1]
	l1zboze = "e2c983", l1zbozec = "c2a35f", l1laka = "bdd18e", l1lakac = "8fb26c", l1siano = "d6b868", l1kuku = "7d9a48", l1kukuc = "5f7f42", l1jutowy = "c4a87c", l1jutac = "97795a", l1futro = "9a7f6b", l1futroj = "cdb79a",
	-- [las2]
	l2trawa = "808e68", l2trawac = "75835f", l2bloto = "82705a", l2blotoc = "5d4e3f", l2woda = "456a6a", l2wodaj = "5c8582", l2lisc = "6a8259", l2liscc = "4f6a4f", l2kora = "6b5c55", l2skor = "4d6251", l2skorj = "79906a", l2sluz = "c9d66b",
	-- [las3]
	l3traw = "7c9c7e", l3trawc = "6f8f74", l3igly = "9d8768", l3iglyc = "8a745a", l3smuga = "b3c28c", l3sw = "2d544d", l3swj = "3b695b", l3dab = "476a4d", l3dabj = "5a8059", l3kora = "5a4440", l3lampa = "e8d98a",
	-- [las4]
	l4zie = "746f9f", l4ziec = "6c739b", l4tur = "638b9a", l4turc = "5b8192", l4sci = "968ab4", l4las = "454472", l4trz = "dcd3ea", l4blask = "8df5df", l4blaskf = "d6a8ff", l4kap = "5e409c", l4mag = "b5478f",
	-- [las5]
	l5ziem = "b8a59d", l5ziemc = "ad9993", l5sciez = "d4c3a8", l5sciol = "85606a", l5sciolc = "775562", l5kora = "5a4549", l5koraj = "7f666c", l5lis = "a63a4c", l5lisj = "c65a6b", l5zlo = "d3b047", l5kwiat = "e2a9cf", l5kam = "93899c",
	-- [oboz]
	obtrawa = "8dae78", obtrawac = "81a270", obglina = "c4a478", obglinac = "a3825a", obsciol = "6f9468", obplotno = "7f9a86", obplotnoc = "64806f",
	-- [mapa, portal, elity]
	-- napisy statystyk na kartach: każda ma swój kolor i ikonkę
	sogien = "cf3f1c", szimno = "2b7dbd", sblysk = "a87400", skryt = "c4376f", skrytm = "8d3a86", sczar = "7350bf", satk = "84583e", stempo = "2f8a4e",
	shp = "b32636", sarmor = "505a78", sos = "1c8894", sunik = "6d8420", sluck = "3f7a2c", sszyb = "b0622a", smp = "35538c", sumd = "5b55c4", sodn = "23756f", szl = "94690f", sprz = "9a4a86", sprza = "6b6358", snogien = "a63d1c", snzimno = "2f7fa8", snblysk = "9c7a12", snakl = "7a4a8c", skrwaw = "9e1b2c", skryc = "a83a9e", sslam = "7a5b2e", swybt = "b5521f",
	-- rzadkość przedmiotów i włóczki: zwykły, rzadki, epicki, legendarny; na końcu tomy
	unik = "c9304f", unikj = "ff9aa9", unikc = "8e2140", uniktlo = "f3cfd0", -- unikaty: rubin (pomarańczowy jest tylko kotka)
	rzad1 = "fffaf0", rzad2 = "4a72b0", rzad3 = "9262c9", rzad4 = "f2b52e", rzad5 = "2f7f7a",
	-- strefa pustyni: najpierw barwy wspólne, potem każda kraina ma swoje wiersze (dopisywać tylko między swoim znacznikiem a następnym)
	-- [pustynia]
	ppiasek = "e2c68f", ppiasekc = "cfae74", ppiasekj = "efdcae", pskala = "c6a577", pskalac = "a07f59", pskalaj = "ddc497", pterak = "ad5f45", pterakc = "7f4335", pterakj = "cb8a68",
	pindygo = "3b4684", pindygoj = "6a7bbd", pturkus = "3f9f9b", pturkusj = "86cdc2", ppalma = "6d9652", ppalmac = "4d7547", ppien = "8f6a48", pkosc = "ece0c4", pnoc = "2b2a55", ppurpura = "7d3a72", pgrim = "4b2f6b", pgrimj = "9a5fd0", pgrimb = "c9f06b",
	-- [pus1]
	p1wydma = "ecca7f", p1wydmac = "dcb468", p1wydmaj = "f8e6b0", p1cien = "b0895a", p1cienc = "8a6a4c", p1ubite = "f3e1b8", p1kosc = "f4ecd6", p1koscc = "d3c19c", p1koscd = "9c8768",
	p1kaktus = "5c9468", p1kaktusc = "3c6b50", p1kaktusj = "8cbf7c", p1kwiat = "dd5f8f", p1jama = "5b4a78", p1jamac = "473b64", p1jamaj = "78659a", p1jamad = "2e2647", p1sol = "86ded8", p1solj = "dcfaf4", p1solr = "e39ad0",
	p1plat = "7b4268", p1platc = "553050", p1platj = "a8668c", p1brzuch = "e9cba6", p1brzuchc = "c39a86", p1dziaslo = "c23a55", p1gardlo = "4a1730",
	-- [pus2]
	p2traw = "a8ad62", p2trawc = "9aa158", p2pias = "ecc98a", p2piasc = "dcb573", p2plyt = "efe3cd", p2plytc = "dccdb2", p2kaf = "5aa9a4", p2kafc = "3c7f86", p2woda = "4fb3ae", p2wodaj = "8fdccb", p2lotos = "e58fb0", p2gum = "ee7fa8", p2flam = "e8758f", p2flamc = "b84a6c", p2flamj = "f6a9b4", p2dym = "6d5fc0", p2dymc = "46398f", p2dymj = "a79bea", p2cyst = "5f7f92", p2cystc = "4b687e", p2cystj = "7f9fac", p2wiel = "d0a068", p2wielc = "a87848", p2hip = "8d8aa6", p2hipc = "6b6788", p2fen = "ead3a2", p2fenc = "c4a26c",
	-- [pus3]
	p3skala = "a6473f", p3skalac = "7b2f3a", p3skalaj = "c46a5d", p3fio = "6b3f69", p3fioj = "92608c", p3krem = "e2bf9f", p3pias = "cd9680", p3piasc = "c38a75", p3piasj = "dcab93", p3sc = "e3bda0", p3scc = "d9ae92", p3fuga = "a0645a",
	p3dol = "2b1b3b", p3dolc = "21142f", p3mgla = "46345a", p3mglaj = "63507a", p3drew = "7e5346", p3drewc = "583833", p3drewj = "a87e66", p3kop = "57424f", p3kopc = "4b3845", p3kopj = "6f5766", p3ruda = "4fc3b4", p3rudaj = "a8f0dc",
	p3burza = "3d3a5e", p3burzaj = "6c6896", p3prad = "b59cff", p3gromj = "fdf9dc", p3pio = "5a3352", p3pioc = "3c2342", p3pioj = "8d4b60", p3piok = "e9cda9", p3pan = "987089", p3panc = "694765", p3panj = "dcc0b8",
	p3sur = "c8a17c", p3surc = "8d6852", p3surj = "ecd4b0", p3kak = "5c986a", p3kakc = "3d7159", p3kakj = "8ac68b", p3str = "4a7ca4", p3strc = "315679", p3strj = "8dbfd8", p3koz = "ddd6d0", p3kozc = "a8999c", p3rog = "6a4b46", p3afisz = "ecdbb0", p3jajo = "ded3e6", p3jajoc = "a593ba", p3pyl = "e8cdb8",
	-- [pus4]
	p4noc = "5d6b98", p4nocc = "566390", p4nocj = "7f89b0", p4wyd = "c6b49a", p4wydc = "9c8d8c", p4spod = "3a3f72", p4spodc = "343868", p4moz = "4a8a9e", p4mozc = "3f7890", p4mozj = "79b9bd", p4fuga = "2f4f74",
	p4mur = "cfc2cb", p4murc = "a497b4", p4murj = "ece0da", p4kop = "2f8c98", p4kopj = "5fbdb6", p4gra = "3c4c9e", p4graj = "6c82d0", p4fio = "6f4fae", p4fioj = "a98ae6", p4szk = "58c2cf", p4szkj = "b5f1ee", p4szkc = "2b7190",
	p4blask = "8ff3ea", p4zlb = "ffe08a", p4mos = "b08a45", p4mosc = "7a5a34", p4mosj = "dfbe72", p4war = "6a5560", p4warc = "5e4b58", p4warj = "8b6f6c", p4ton = "2a2446", p4lus = "dcebf5", p4lusc = "8fabcf", p4ksi = "f4edc4",
	-- [pus5]
	p5pos = "bd9f7b", p5posc = "b09170", p5posd = "997a5e", p5szlak = "d8bd8e", p5mur = "c49b63", p5murc = "9f7549", p5murj = "dcb87e", p5gora = "4a3a5c", p5spod = "35294a", p5tynk = "e6d1a3", p5piw = "8c84a6", p5piwc = "817899", p5sciana = "6b5f88", p5ryba = "1f7d80", p5oko = "96610f",
	-- [karawan]
	kwoz = "2f7f86", kwozc = "24636d", kwozd = "5a3d33", kwozw = "8a4a3a", ppurpuraj = "a65a92", kwiel = "c79a63", kwielc = "a87c4c", kwielj = "dab884", kwield = "6d4d36",
	kpiasek = "d9b48c", kpiasekc = "cda47d", kpiasekd = "b98d6c", kdroga = "c1966f", kkolej = "aa7f5e", kskala = "a9735a", kskalaj = "c8916d", kskalac = "85564b", ksucha = "9a7b52", ktrawa = "9ba463", kwoda = "3f8f9e", kwodaj = "7cc3bd",
	-- [komiks]
}
