--!native
--!optimize 2
-- RAVENGATE TOWN: głosy potworów i bossów (dźwięki, które gra już ma) i odgłosy tła
local P = {
	s3zlod = { cz = { "g_kroki", .4, 1.5 }, at = { "rzut", .5, 1.3 }, st = { s3liczy = { "kasa", .4, 1.4 } } },
	s3sowa = { cz = { "g_sowa", .6, .9 }, at = { "g_sowa", .8, 1.2 }, st = { s3swie = { "g_p4klik", .6, 1.2 } } },
	s3piek = { cz = { "g_brzuch", .5, 1.2 }, at = { "rzut", .6, 1 }, st = { s3je = { "g_sidla", .5, 1.4 } } },
	s3drzw = { cz = { "g_drzewo", .7, .8 }, at = { "drewno", .8, .6 }, st = { s3wcia = { "g_wdech", 1, .7 }, s3luzne = { "g_drzewo", .7, 1.2 } } },
	s3mysz = { cz = { "g_mysz", .4, 1.3 }, at = { "pisk", .4, 1.7 }, st = {} },
	s3krat = { cz = { "g_szczur", .5, 1.2 }, at = { "g_szczur", .6, 1 }, st = {} },
	s3wilk = { cz = { "g_wilk", .6, 1 }, at = { "g_dzwon", .5, 1.6 }, st = { s3wyje = { "g_wycie", .9, 1.1 }, s3skok = { "g_wilk", .8, .9 } } },
}
return { dzwieki = {}, P = P, B = { s3kat = { ryczy = { "g_goliat", 1.3, .7 }, s3rab = { "g_goliat", .7, 1 }, s3utkw = { "g_goliat", .8, 1.3 }, s3tnie = { "g_goliat", 1, .8 }, s3dziura = { "g_goliat", 1, 1.5 }, s3wir = { "g_goliat", .9, 1.1 }, s3drwa = { "g_goliat", .7, .9 }, s3cebula = { "g_brzuch", .9, .8 }, s3placz = { "g_goliat", .8, 1.7 }, s3timb = { "g_goliat", 1.2, .9 }, s3szyb = { "g_goliat", 1.1, 1.2 }, oglusz = { "g_goliat", .7, 1.3 } } }, petla = { 9114894498, .07 } }
