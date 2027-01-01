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
	-- PICKLE, pies Grimalkina: futro na kolejnych stopniach (Piesek.luau); pikop = oczy, zanim się rozpalą
	pik0 = "c9a67c", pik0c = "94704f", pik1 = "b08a66", pik1c = "5e4638", pik2 = "755440", pik2c = "45332f", pik2j = "96705a", pik5 = "3b2542", pik5c = "281b36", pik5j = "6d3350", pikop = "b3402f",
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
	l2pzab = "86b45e", l2pzabc = "5c8a48", l2pbrzu = "e2e2a2", l2pfrak = "7c3a58", l2pfrakc = "5a2742", l2pryb = "3f7280", l2prybc = "2b4f5e", l2prybj = "a8cdbd",
	-- [las3]
	l3traw = "7c9c7e", l3trawc = "6f8f74", l3igly = "9d8768", l3iglyc = "8a745a", l3smuga = "b3c28c", l3sw = "2d544d", l3swj = "3b695b", l3dab = "476a4d", l3dabj = "5a8059", l3kora = "5a4440", l3lampa = "e8d98a", l3pwilk = "75829c",
	l3pwilkc = "535d7a", l3pwilkj = "b9c3d3", l3pwrz = "a994ae", l3pwrzc = "957f9e", l3ptkr = "c77f94", l3ptkz = "7fa39a", l3ptkf = "9b8bbf", l3pcera = "c4b0d4", l3pcerac = "9d86b5", l3pfrak = "3a5296", l3pfrakc = "263a72", l3ppod = "b3305f",
	l3ppodc = "7e2149",
	-- [las4]
	l4zie = "746f9f", l4ziec = "6c739b", l4tur = "638b9a", l4turc = "5b8192", l4sci = "968ab4", l4las = "454472", l4trz = "dcd3ea", l4blask = "8df5df", l4blaskf = "d6a8ff", l4kap = "5e409c", l4mag = "b5478f", l4pluna = "c4ecc4",
	l4plunac = "86c79f", l4psuk = "2c3f86", l4psukc = "1d2a60", l4psukj = "5b74c4", l4pgas = "9fbf57", l4pgasc = "6d8f45", l4ppod = "a65a86", l4ppodc = "8c4a74",
	-- [las5]
	l5ziem = "b8a59d", l5ziemc = "ad9993", l5sciez = "d4c3a8", l5sciol = "85606a", l5sciolc = "775562", l5kora = "5a4549", l5koraj = "7f666c", l5lis = "a63a4c", l5lisj = "c65a6b", l5zlo = "d3b047", l5kwiat = "e2a9cf", l5kam = "93899c",
	l5pziel = "5c8a4e", l5pzielc = "426838", l5psier = "cdd3df", l5psierc = "9ba4b8", l5pmech = "8fae5d", l5pperg = "e6d6b4", l5ppergc = "d3bf98",
	-- [oboz]
	obtrawa = "8dae78", obtrawac = "81a270", obglina = "c4a478", obglinac = "a3825a", obsciol = "6f9468", obplotno = "7f9a86", obplotnoc = "64806f",
	-- [mapa, portal, elity]
	-- napisy statystyk na kartach: każda ma swój kolor i ikonkę
	sogien = "cf3f1c", szimno = "2b7dbd", sblysk = "a87400", skryt = "c4376f", skrytm = "8d3a86", sczar = "7350bf", satk = "84583e", stempo = "2f8a4e",
	shp = "b32636", sarmor = "505a78", sos = "1c8894", sunik = "6d8420", sluck = "3f7a2c", sszyb = "b0622a", smp = "35538c", sumd = "5b55c4", sodn = "23756f", szl = "94690f", sprz = "9a4a86", sprza = "6b6358", snogien = "a63d1c", snzimno = "2f7fa8", snblysk = "9c7a12", snakl = "7a4a8c", skrwaw = "9e1b2c", sstr = "a5402f", sdex = "3c7a34", sint = "3a5cb0", scel = "7a6a1f", skryc = "a83a9e", sslam = "7a5b2e", swybt = "b5521f",
	-- rzadkość przedmiotów i włóczki: zwykły, rzadki, epicki, legendarny; na końcu tomy
	unik = "c9304f", unikj = "ff9aa9", unikc = "8e2140", uniktlo = "f3cfd0", -- unikaty: rubin (pomarańczowy jest tylko kotka)
	rzad1 = "fffaf0", rzad2 = "4a72b0", rzad3 = "9262c9", rzad4 = "f2b52e", rzad5 = "2f7f7a",
	-- strefa pustyni: najpierw barwy wspólne, potem każda kraina ma swoje wiersze (dopisywać tylko między swoim znacznikiem a następnym)
	-- [pustynia]
	ppiasek = "e2c68f", ppiasekc = "cfae74", ppiasekj = "efdcae", pskala = "c6a577", pskalac = "a07f59", pskalaj = "ddc497", pterak = "ad5f45", pterakc = "7f4335", pterakj = "cb8a68",
	pindygo = "3b4684", pindygoj = "6a7bbd", pturkus = "3f9f9b", pturkusj = "86cdc2", ppalma = "6d9652", ppalmac = "4d7547", ppien = "8f6a48", pkosc = "ece0c4", pnoc = "2b2a55", ppurpura = "7d3a72", pgrim = "4b2f6b", pgrimj = "9a5fd0", pgrimb = "c9f06b",
	-- [pus1]
	p1wydma = "ecca7f", p1wydmac = "dcb468", p1wydmaj = "f8e6b0", p1cien = "b0895a", p1cienc = "8a6a4c", p1ubite = "f3e1b8", p1kosc = "f4ecd6", p1koscc = "d3c19c", p1koscd = "9c8768", p1kaktus = "5c9468", p1kaktusc = "3c6b50", p1kaktusj = "8cbf7c",
	p1kwiat = "dd5f8f", p1jama = "5b4a78", p1jamac = "473b64", p1jamaj = "78659a", p1jamad = "2e2647", p1sol = "86ded8", p1solj = "dcfaf4", p1solr = "e39ad0", p1plat = "7b4268", p1platc = "553050", p1platj = "a8668c", p1brzuch = "e9cba6",
	p1brzuchc = "c39a86", p1dziaslo = "c23a55", p1gardlo = "4a1730", p1mok = "b98a55", p1mokc = "9a6f45", p1sir = "8f5d50", p1sirc = "664043", p1sirj = "b5836d", p1slina = "a9c46a", p1slinaj = "d8e8a0", p1slinac = "76953f", p1fen = "f1dcbe",
	p1fenc = "c79a86", p1fenj = "fff5e4", p1fend = "8d6472",
	-- [pus2]
	p2traw = "a8ad62", p2trawc = "9aa158", p2pias = "ecc98a", p2piasc = "dcb573", p2plyt = "efe3cd", p2plytc = "dccdb2", p2kaf = "5aa9a4", p2kafc = "3c7f86", p2woda = "4fb3ae", p2wodaj = "8fdccb", p2lotos = "e58fb0", p2gum = "ee7fa8",
	p2flam = "e8758f", p2flamc = "b84a6c", p2flamj = "f6a9b4", p2dym = "6d5fc0", p2dymc = "46398f", p2dymj = "a79bea", p2cyst = "5f7f92", p2cystc = "4b687e", p2cystj = "7f9fac", p2wiel = "d0a068", p2wielc = "a87848", p2hip = "8d8aa6",
	p2hipc = "6b6788", p2fen = "ead3a2", p2fenc = "c4a26c", p2twarz = "6b4a4e", p2twarzj = "94696a", p2wel = "efe6d6", p2welc = "cbb9ac", p2brod = "3f58a8", p2brodj = "7f9ade", p2brodc = "2b3a78", p2rog = "e2bd84", p2rogc = "b78a5a",
	p2paw = "8d93a3", p2pawc = "3b3d4c", p2pawj = "eceae0", p2pysk = "b23a4a", p2pyskn = "5c6173", p2oliw = "8a782c", p2oliwj = "d2ba50", p2oliwc = "4a3f22",
	-- [pus3]
	p3skala = "a6473f", p3skalac = "7b2f3a", p3skalaj = "c46a5d", p3fio = "6b3f69", p3fioj = "92608c", p3krem = "e2bf9f", p3pias = "cd9680", p3piasc = "c38a75", p3piasj = "dcab93", p3sc = "e3bda0", p3scc = "d9ae92", p3fuga = "a0645a",
	p3dol = "2b1b3b", p3dolc = "21142f", p3mgla = "46345a", p3mglaj = "63507a", p3drew = "7e5346", p3drewc = "583833", p3drewj = "a87e66", p3kop = "57424f", p3kopc = "4b3845", p3kopj = "6f5766", p3ruda = "4fc3b4", p3rudaj = "a8f0dc",
	p3burza = "3d3a5e", p3burzaj = "6c6896", p3prad = "b59cff", p3gromj = "fdf9dc", p3pio = "5a3352", p3pioc = "3c2342", p3pioj = "8d4b60", p3piok = "e9cda9", p3pan = "987089", p3panc = "694765", p3panj = "dcc0b8", p3sur = "c8a17c",
	p3surc = "8d6852", p3surj = "ecd4b0", p3kak = "5c986a", p3kakc = "3d7159", p3kakj = "8ac68b", p3str = "4a7ca4", p3strc = "315679", p3strj = "8dbfd8", p3koz = "ddd6d0", p3kozc = "a8999c", p3rog = "6a4b46", p3afisz = "ecdbb0",
	p3jajo = "ded3e6", p3jajoc = "a593ba", p3pyl = "e8cdb8", p3slon = "8b95ab", p3slonc = "666e88", p3slonj = "b6bfd0", p3dren = "3f6591", p3drenc = "2d4a72", p3drenj = "6c93bd", p3koj = "9c8c7c", p3kojc = "6a5a55", p3kojj = "e2d4bd",
	p3rogj = "b59a7c",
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
	kzmur = "8089a6", kzmurc = "59617f", kzmurj = "aab2c8", kzdal = "6d6f9c", kzflag = "b23a52", kzlaka = "86a86a", kzlakac = "5f8259", kzslom = "d3b877", kzslomc = "a58a55", kzbiel = "efe4cf", kzbel = "5e4538", kzrano = "e8b7a4",
	kzdz1 = "2f6d58", kzdz2 = "4b9470", kzdz3 = "8cc586", kzdzc = "1d4446", kzkam = "cbbd92", kzkamc = "8f8566", kzkamj = "e6dcb6", kzp1 = "2a1030", kzp2 = "5a1838", kzp3 = "a02c40", kzp4 = "dc5a50", kzlaw = "ffd98a",
	-- [sre1]
	s1traw = "a4cf6c", s1trawc = "93c05f", s1trawj = "c0df8c", s1dep = "d9c08e", s1depc = "c4a872", s1pias = "ecdcb0", s1piasc = "dccb9a", s1czer = "cc3b52", s1czerc = "8e2a45", s1czerj = "ee8791", s1nieb = "3f78c9", s1niebc = "2b4f94",
	s1niebj = "8db9ec", s1zolt = "f3d65b", s1zoltc = "bd9a34", s1zie = "3f9c66", s1ziec = "2a6b4d", s1ziej = "88cc93", s1fio = "8b5ab8", s1fioc = "5e3c86", s1fioj = "c3a0e2", s1bial = "fbf4e2", s1bialc = "dccdb2", s1drew = "a87c52",
	s1drewc = "74503a", s1drewj = "cda373", s1stal = "aab4c8", s1stalc = "727c96", s1stalj = "dfe6f0", s1siano = "e6cd78", s1sianoc = "bd9d4e", s1roza = "ea7d9c", s1jez = "8b6d58", s1jezc = "57423b", s1jezj = "e2c7a4", s1byk = "7a4a3c",
	s1bykc = "4e2e2a", s1bykj = "a5705a", s1pysk = "e8bda0", s1woda = "66b3c4", s1wodaj = "a5dbe0", s1mrok = "35523f",
	-- [pie]
	i0ska = "5f3d63", i0skac = "462a4e", i0skaj = "81577f", i0skad = "2c1735", i0pop = "8d6c84", i0popc = "745569", i0popj = "ac8b9f", i0law = "e2375a", i0lawj = "ff7d9c", i0lawc = "a31d49", i0iskr = "ffe27a", i0kosc = "eadcc6",
	i0koscc = "c5ac9e", i0zel = "4b4260", i0zelj = "7a6b92", i0zelc = "2f2741", i0pur = "8f2d70", i0purj = "c04f98", i0purc = "5f1b4f", i0dusz = "86e6dc", i0duszj = "d6fff4", i0duszc = "4aa9b0", i0dre = "6a3b4d", i0drec = "49273b",
	i0drej = "8e5665", i0rog = "dcc49c", i0noc = "1d0c28", i0mgla = "93406f",
	-- [azt]
	aztkam = "b6ab90", aztkamc = "8a8172", aztkamj = "dad1b6", aztmech = "7f9c4f", aztmechc = "587a45", aztmechj = "a9c06c", aztjad = "35a082", aztjadc = "1f6e62", aztjadj = "8ee0bb", aztcyn = "c2453f", aztcync = "8a2d3b", aztroz = "e2719a",
	aztslo = "f8d95c", aztlis = "4d8a54", aztlisc = "33664c", aztlisj = "80b663", aztzie = "a3b070", aztziec = "96a466", aztplyt = "cfc4a3", aztplytc = "bfb392", aztsc = "c9a77d", aztscc = "a98660", aztwoda = "3f9aa0", aztwodaj = "82d2c6",
	aztmrok = "17303a", aztnoc = "27485c", aztnieb = "5ea9b4", aztzorz = "f1c9a4", aztpien = "6f5440", aztkuk = "f2d46b", aztglin = "b5674c", aztglinj = "d6977a",
	-- [sre]
	srkam = "9e97a0", srkamj = "bdb5b4", srkamc = "746d80", srdre = "7b5543", srdrej = "a5795a", srdrec = "573b38", srslo = "d9bd72", srsloc = "b5935a", srsloj = "ecd89c", srher = "a5324b", srherc = "742541", srherj = "cf6470",
	srgra = "3d5a9a", srgrac = "2b3f70", srgraj = "7593cf", srtra = "9cb873", srtrac = "8caa68", srtraj = "bccf8c", srblo = "a58a6c", srbloc = "87705a", srtyn = "ebdfc6", srtync = "c9b89c", srzel = "6f6c7e", srzelj = "9c99a9",
	srzelc = "484556", srzie = "5f8450", srziec = "46683f", srnie1 = "3d4279", srnie2 = "7873ad", srnie3 = "c596b1", srnie4 = "f0d3c4", srgor = "8482a8", srgorc = "66648f", srsad = "d98f9c",
	-- [azt1]
	a1traw = "63a866", a1trawc = "5a9c62", a1trawj = "8fc76a", a1spod = "2f5c50", a1spodc = "29514a", a1gli = "c07a66", a1glic = "a3604f", a1glij = "dba58c", a1lis = "2f8a5e", a1lisc = "236b55", a1lisj = "58b45f", a1lim = "a8dc5a",
	a1pien = "7a5a52", a1pienc = "5c4246", a1pienj = "9a7a66", a1mag = "d9438a", a1magj = "ff9fc4", a1magc = "96285f", a1fio = "8e55c9", a1fioj = "c4a0f0", a1kam = "8c9c92", a1kamc = "6c7c7a", a1kamj = "b4c0a8", a1mch = "6fae55",
	a1wod = "3aa79b", a1wodj = "9fe8d4", a1tur = "28a79c", a1turj = "7fe0cf", a1czr = "c23a48", a1czrc = "8a2438", a1mro = "8e2a3f", a1mroj = "c24a58", a1mroc = "571a30", a1ven = "74c043", a1venc = "4a9340", a1venj = "c2ee72",
	a1pys = "e2447c", a1pysc = "a02458", a1mgla = "cfe8c8", a1glif = "5fd0a8",
	-- [pie1]
	i1pop = "a99fb6", i1popc = "8f86a3", i1popj = "cbc3d4", i1zar = "5d5170", i1spal = "443a56", i1bru = "73678a", i1bruc = "574c6d", i1bruj = "9387a6", i1dusz = "2f9c97", i1duszj = "8ae8d6", i1duszc = "1d6a74", i1drz = "4f4358",
	i1drzj = "75647a", i1szn = "c9b08c", i1sznc = "9c846a", i1wosk = "f4ead8", i1woskc = "d3c3b4", i1plom = "ffdc55", i1roz = "ff74aa", i1czer = "e23a55", i1bord = "8c2242", i1bordc = "5c1630", i1mar = "dcd6e2", i1marc = "b1a8c0",
	i1zl = "dcb94e", i1zlc = "9c8038", i1gran = "33335c", i1granj = "52568e", i1dia = "e0608a", i1diac = "a83c68", i1duch = "c4f4ea", i1duchc = "86cfc6", i1atr = "272340",
	-- [przystan]
	i0pl = "8b7596", i0plc = "79638a", i0plj = "a690ad", i0pls = "5e4a70", i0szl = "b79dab", i0szlc = "a08596", i0mech = "4c8c79", i0mechj = "7cc09a", i0mechc = "386a63", i0woda = "3aa3ab", i0wodaj = "7fe0d6", i0wodac = "2b7f90",
	i0plo = "c9b2a6", i0ploc = "9d8278", i0lod = "74405a", i0lodj = "9d5f72",
	-- [pie4]
	i4zie = "5d4066", i4ziec = "503659", i4ziej = "6e4e78", i4des = "c58a9d", i4desc = "a56f86", i4desj = "ddb0b4", i4kar = "d42c4c", i4karc = "96203f", i4karj = "ff6f86", i4kre = "fff0d8", i4krec = "dcc0b6", i4tur = "2fb3b0",
	i4turc = "1b7a83", i4turj = "86ecd8", i4zlo = "f4cc43", i4zloc = "b7952e", i4zar = "ffeb94", i4zarg = "857690", i4wat = "ff9ccb", i4watj = "ffd2e6", i4watb = "93cffa", i4fio = "8445b8", i4fioc = "4f2a80", i4fioj = "bd8aec",
	i4gra = "2a2342", i4graj = "463b6c", i4met = "9490b8", i4metc = "655f8a", i4metj = "cfcbe8", i4fut = "86584f", i4futc = "603c3d", i4futj = "b88d80", i4ski = "e2486a", i4skic = "a62a56", i4suk = "2a9468", i4sukc = "1e6a50",
	i4mur = "382546",
	-- [azt4]
	a4obs = "2a2140", a4obsc = "1b152c", a4obsj = "4f4372", a4obsb = "a79fd6", a4lus = "39406a", a4lusj = "b9c6f0", a4law = "e4404b", a4lawj = "ffd65a", a4lawb = "fff4c2", a4lawc = "8f2342", a4lawr = "f57a92", a4baz = "4a4254",
	a4bazc = "342d3f", a4bazj = "6b6176", a4pop = "8a7f8c", a4popc = "766b79", a4popj = "a89ca8", a4zie = "9b7a68", a4ziec = "876a5c", a4ziej = "b89682", a4sc = "c9b3a2", a4scc = "b39c8d", a4aga = "6ba39c", a4agac = "447a7c",
	a4agaj = "a9d6c4", a4kak = "5f9a58", a4kakc = "3f7349", a4kakj = "93c274", a4sia = "ecdc6c", a4siac = "bda94a", a4par = "efe8f2", a4weg = "2b2530", a4spod = "3a2f44", a4spodc = "30273a",
	-- [sre4]
	s4ska = "88727f", s4skac = "645062", s4skaj = "ad98a0", s4skag = "483649", s4zie = "a98f80", s4ziec = "957c70", s4ziej = "c4ab98", s4traw = "98a56c", s4trawc = "829160", s4trawj = "b9c088", s4weg = "695562", s4wegc = "554456",
	s4wegj = "836f7c", s4law = "e5405a", s4lawj = "ffd65e", s4lawc = "9a2c4c", s4zlo = "f3cb48", s4zloc = "c69c3a", s4zloj = "fff0ae", s4kos = "efe4cc", s4kosc = "cbb8a4", s4smo = "a83450", s4smoc = "752340", s4smoj = "d65e68",
	s4brz = "f2d8a8", s4brzc = "d0a98a", s4blo = "e88684", s4bloc = "b04a62", s4baz = "3f957e", s4bazc = "296a66", s4bazj = "86cf95", s4szy = "e8c156", s4szyc = "b98c44", s4oko = "b9ff74", s4gla = "aeacb8", s4glac = "85849a",
	s4glaj = "d2d1d6", s4par = "f1ecf2", s4zwe = "4d3d46", s4zwej = "6f585c", s4mal = "7f72bd", s4malc = "584d90", s4malj = "b7aae4", s4tro = "6f9c80", s4troc = "4c7265", s4troj = "a2c79e", s4mch = "7b9a64", s4szr = "8f8390",
	s4szrc = "6a5f72", s4sad = "332c3e", s4koz = "d9a7a0",
	-- [pie2]
	i2zuz = "7d4a58", i2zuzc = "6a3d4c", i2zuzj = "925d6a", i2sad = "472b3f", i2sadc = "321d31", i2bl = "74839f", i2blc = "5b6886", i2blj = "98a7c1", i2blk = "c6d2e2", i2zel = "3d4463", i2zelc = "2a2f49", i2zelj = "596388",
	i2law = "e2314f", i2lawj = "ff7189", i2lawc = "9a1c40", i2zar = "ffd84a", i2zarj = "fff3b0", i2pat = "4fb09c", i2patc = "36796f", i2patj = "93e0c6", i2mos = "dcbb4c", i2mosc = "a28736", i2ceg = "ab5160", i2cegc = "873a4c",
	i2cegj = "c76d78", i2fio = "7856b4", i2fioc = "57398a", i2fioj = "a585de", i2sko = "85584c", i2skoc = "5f3a3b", i2par = "ecf1f8", i2parc = "bcc9da", i2wod = "3d9dd4", i2wodj = "a3e0f6", i2weg = "2b2339", i2wegj = "483c5c",
	i2roz = "ff9db4",
	-- [sre2]
	s2mur = "a59db8", s2murc = "7a7192", s2murj = "cfc8dc", s2pod = "8a83a3", s2podc = "726a8d", s2podj = "a8a1bd", s2dach = "4c5f93", s2dachc = "34426e", s2dachj = "7c92c8", s2cis = "2f6352", s2cisc = "214539", s2cisj = "5a9474",
	s2jez = "553059", s2jezc = "371f3f", s2jezj = "8a5286", s2roz = "c8385c", s2rozj = "f28a9c", s2trawa = "56866a", s2trawac = "436f5a", s2trawaj = "82ab7c", s2deska = "95634a", s2deskac = "754a3a", s2deskaj = "bb8762", s2dyw = "93304c",
	s2dywc = "6e2140", s2dywj = "bf5470", s2atr = "2c2a52", s2atrj = "555394", s2perg = "f2e3bd", s2pergc = "d6bd8c", s2wosk = "fff3cf", s2plom = "ffd663", s2szcz = "e4485e", s2szni = "3f8ee6", s2szzl = "f6c93f", s2szzi = "3eb57c",
	s2szfi = "a062d6", s2hab = "6d4d40", s2habc = "4c3431", s2habj = "93705c", s2zel = "5a5d72", s2zelj = "9599b0", s2braz = "bd9240", s2brazc = "8c6432", s2brazj = "e8c26e", s2mrok = "2a2444", s2kot = "7d7896", s2kotc = "5c5776",
	s2kotj = "b0aac6", s2bor = "6f6b7c", s2klep = "655359", s2klepj = "7a676b", s2rozc = "b05f7a", s2rozn = "5f82bd", s2rozz = "c8bcb0",
	-- [pie5]
	i5zie = "434a70", i5ziec = "373d61", i5ziej = "58628e", i5mur = "8280a8", i5murc = "5d5b85", i5murj = "aeadd0", i5pla = "d5cfe0", i5plac = "b1a8c6", i5zlo = "f2c94e", i5zloc = "b28f33", i5lan = "9fabc9", i5lanc = "66708f",
	i5lanj = "d8e2f4", i5otch = "1b1b3a", i5otc = "2b2c55", i5nie = "6cc4ff", i5niej = "c4ecff", i5chm = "fffcf2", i5tra = "6bc46a", i5trac = "43925c", i5slo = "fff0a2", i5fio = "7a4fc4", i5fioc = "4a2f86", i5fioj = "b797f0",
	i5fut = "5a3d7e", i5futc = "3f2a5e", i5futj = "8a69b2", i5roz = "ff8fb8", i5rozc = "c4527f", i5psi = "93344f", i5psic = "64223f", i5psij = "c25f78", i5psib = "f0cfbd", i5sli = "a4dd5c", i5slij = "e0ffa4", i5slic = "659f3e",
	i5ton = "4fb8ee", i5tonj = "c0efff", i5tonc = "2a73b4", i5nin = "2c2549", i5ninj = "5d4f8c", i5sztc = "7c1f45",
	-- [azt2]
	a2wap = "ece0c4", a2wapc = "c2b096", a2wapj = "faf3dc", a2wapm = "93a894", a2wod = "2fb4bc", a2wodj = "86e4dc", a2wodc = "1f8ba0", a2gleb = "17607c", a2trz = "86ac4c", a2trzc = "557f42", a2trzj = "c4d868", a2lis = "3a8c74",
	a2lisc = "2a6b62", a2lisj = "6cc49a", a2des = "b58a62", a2desc = "86634c", a2desj = "dcb88a", a2lil = "f07fae", a2lilj = "ffc8dc", a2nie = "4668cc", a2niej = "8ca8f0", a2kor = "e04e66", a2korc = "ac3654", a2mar = "f8cc4a",
	a2marc = "cc9c30", a2bag = "6c5c5a", a2bagc = "54464a", a2pia = "e2cc9a", a2mch = "90b86c", a2aks = "f6a4be", a2aksj = "ffd4e0", a2aksc = "d27698", a2osm = "8a5cd2", a2osmc = "60409e", a2osmj = "b892f0", a2kap = "a4745a",
	a2kapc = "785244", a2kapj = "c89c7c", a2gar = "c0644e", a2garc = "8e4438", a2weg = "38487a", a2wegj = "7088ca", a2pio = "1c9c7c", a2pioj = "62e0a4", a2pioc = "126a5c",
	-- [azt5]
	a5zl = "e3ae45", a5zlc = "a8763a", a5zlj = "ffe390", a5tu = "3f9b9c", a5tuc = "2c7079", a5tuj = "8bd6c8", a5fi = "67558f", a5fic = "4a3d70", a5fij = "9a86bf", a5ob = "3a2f55", a5obc = "291f40", a5cie = "191430",
	a5ciej = "2f2553", a5cieb = "5b469a", a5kor = "ffd257", a5korj = "fff3c0", a5rub = "c9365a", a5rubj = "f07a92", a5per = "efe6cf", a5spod = "52465e", a5spodc = "43384f",
	-- [sre5]
	s5mur = "8f8ca3", s5murc = "6d6a86", s5murj = "b9b6c6", s5murg = "47455f", s5mar = "d6d0d3", s5marc = "aea7b4", s5mag = "4c4766", s5magj = "686386", s5dyw = "a92a48", s5dywc = "7a1f3b", s5dywj = "cf5068", s5zlo = "efc24c",
	s5zloc = "b88a3a", s5zloj = "fff0ac", s5dre = "7f5748", s5drec = "593a3a", s5drej = "a87c62", s5zel = "69738a", s5zelc = "454b62", s5zelj = "a9b3c5", s5dac = "41639f", s5dacc = "2f477a", s5dacj = "7391c9", s5tra = "6b995f",
	s5trac = "517b51", s5traj = "99bd7b", s5bru = "8d8798", s5bruc = "746e83", s5brj = "a8a2b1", s5pla = "e9e3d6", s5plac = "9db7c0", s5ogi = "e8455a", s5ogj = "ffdc68", s5okn = "ffe9a0", s5fio = "7c50a5", s5fioc = "55366f",
	s5fioj = "ab84cd", s5zie = "3f906c", s5ziec = "2b6a57", s5ziej = "7cc598", s5roz = "e795b2", s5rozc = "bb6088", s5szy = "d98d88", s5chl = "dcae6c", s5chlc = "a97c48", s5noc = "8fb0e0", s5swi = "f3ead6", s5gob = "6e4a86",
	s5kap = "c9ccda", s5paw = "2f7fa6", s5pawc = "1f5678", s5pawj = "62bfc6", s5mys = "a99aa6", s5mysc = "7e6f80", s5kor = "9a6a4e", s5cie = "2c2740",
	-- [pie3]
	i3sni = "c9d4f2", i3snic = "a3aede", i3snij = "eef3ff", i3zie = "6a66b0", i3ziec = "544f98", i3ziej = "8781cd", i3lod = "7cc4ee", i3lodc = "4f97d4", i3lodj = "b6e6fb", i3lodk = "e6fbff", i3gle = "35509e", i3glec = "273b7c",
	i3glej = "4c70c4", i3wod = "2a5fb0", i3wodc = "1e458a", i3wodj = "4f92da", i3ska = "5a4a8f", i3skac = "42356f", i3skaj = "7b69b4", i3zor = "5fe3c0", i3zorj = "b5fbe2", i3zof = "d37cf0", i3zofj = "f0bdff", i3drz = "7a5a72",
	i3drzc = "553d58", i3drzj = "a07d92", i3czer = "d9365f", i3czec = "9e2450", i3czej = "f77a97", i3zlo = "f3cf5a", i3zloc = "b8963f", i3gra = "2f2c5a", i3graj = "4b4784", i3roz = "ffb3d1", i3cho = "2f7f86", i3choc = "225d69",
	i3choj = "58aeb0", i3met = "8c93b8", i3metj = "c3c9e4", i3kos = "efe3cc",
	-- [sre3]
	s3bruk = "6a6f94", s3brukj = "8488ae", s3brukc = "525680", s3brukf = "766b96", s3plyt = "979cbd", s3plytj = "b3b8d3", s3blo = "6d6480", s3bloc = "574f6c", s3bloj = "877d98", s3ala = "3f8f96", s3alaj = "6fc0bd", s3tynk = "e8dcd0",
	s3tynkc = "c2b2bb", s3tynkr = "d98fa4", s3tynkn = "86a8cf", s3tynkz = "93bfa4", s3tynkf = "ac94ca", s3tynkj = "fff3e2", s3bel = "4a3346", s3belj = "70505f", s3belc = "33233a", s3dach = "5f4a86", s3dachc = "463466", s3dachj = "8a71ad",
	s3dacr = "a23c58", s3dacrc = "7a2a48", s3dacrj = "c96277", s3dact = "2f7180", s3dactc = "215664", s3dactj = "549fa8", s3okno = "ffdf82", s3oknoj = "fff6cf", s3zel = "3a3c57", s3zelj = "7478a0", s3des = "7b6474", s3desj = "a18898",
	s3desc = "574459", s3kam = "8f8aa8", s3kamj = "b8b3cd", s3kamc = "686484", s3woda = "2f5a90", s3wodaj = "6597cf", s3zie = "4d8a6a", s3ziec = "33604f", s3ziej = "7fc08c", s3kwi = "e86a92", s3mrok = "211d3f", s3mied = "b0666a",
	s3miedc = "84455a", s3miedj = "dc9a92", s3cze = "e8455c", s3nie = "4a90f2", s3zol = "f6cf43", s3zii = "5fd08a", s3fio = "a86be2", s3czem = "a65672", s3niem = "5277b4", s3zolm = "b3a77e", s3czr = "2e2a45", s3czrj = "544f76",
	s3czrc = "1f1c33", s3dzi = "ece2c8", s3dzic = "c4b698", s3ska = "5e3c4a", s3skaj = "8d5c6c", s3nied = "6b5058", s3niedj = "93737a", s3niedc = "4c3742", s3sta = "aab4d2", s3staj = "e4e9f8", s3stac = "737da2", s3sier = "83809c",
	s3sierj = "b1aec6", s3sierc = "5c5977", s3skora = "f0b8b0", s3szal = "5fae9e", s3len = "d8d2e2", s3chl = "c09468", s3chlj = "e8cb98",
	-- [azt3]
	a3tyk = "c2564e", a3tykc = "8e3a40", a3tykj = "e08a80", a3kam = "b8a8a4", a3kamc = "8f8088", a3kamj = "dcd0c4", a3kamm = "8a9478", a3kre = "f2e6cc", a3krec = "cfbfa4", a3tur = "2f9c98", a3turc = "1f6c74", a3turj = "7cd4c4",
	a3zol = "f4c63e", a3zolc = "bc922e", a3zolj = "ffe896", a3nie = "3c5cb8", a3niej = "7e9ce8", a3roz = "f088b0", a3rozc = "c45c8c", a3rozj = "ffc4d8", a3zie = "b48e86", a3ziec = "97736f", a3ziej = "cfaea4", a3lis = "4f8c4c",
	a3lisc = "386a44", a3lisj = "88bc5c", a3kak = "7c4a3c", a3kakc = "56302f", a3kakj = "a87460", a3pap = "dc3244", a3papc = "9c2038", a3papj = "ff7484", a3kuk = "ffd650", a3kukj = "fff0a0", a3pra = "fff8e4", a3prac = "e4d2ac",
	a3kol = "1fb07c", a3kolj = "7cf0b0", a3kolc = "107058", a3gar = "d8306c", a3oce = "e2c08c", a3ocec = "b08c66", a3ocej = "f8e6c4", a3cet = "4a3038", a3gum = "4c4450", a3gumj = "7c7484", a3gumc = "342e3c", a3dre = "8c6454",
	a3drej = "b48e74", a3wod = "3ca0b8", a3wodj = "98dce4", a3wodc = "2c7890", a3fio = "7c58b0", a3fioj = "b090dc", a3mas = "ffe878",
}
