--!native
--!optimize 2
-- TOURNAMENT GREEN: głosy potworów i bossów (dźwięki, które gra już ma), odgłosy tła i muzyka
local P = {
	s1mysz = { cz = { "puszka", .5, 1.2 }, at = { "g_mysz", .5, 1.1 }, st = { s1slepy = { "g_smiechM", .35, 1.7 } } },
	s1kogut = { cz = { "g_kruk", .6, 1.5 }, at = { "g_kruk", .7, 1.7 }, st = { s1mierzy = { "g_byk", .4, 2 }, s1wbity = { "g_kruk", .5, 2 } } },
	s1bard = { cz = { "g_zaba", .5, 1.6 }, at = { "g_skrzypce", .5, 1.2 }, st = {} },
	s1namiot = { cz = { "szmata", .8, .7 }, at = { "szmata", 1, .9 }, st = { s1sapie = { "g_wdech", .6, .8 } } },
	s1kurcze = { cz = { "pisk", .4, 1.8 }, at = { "pisk", .4, 2 }, st = {} },
	s1kurnik = { cz = { "g_kruk", .4, 1.3 }, at = { "drewno", .5, 1.3 }, st = {} },
	s1kukla = { cz = { "drewno", .5, .9 }, at = { "g_drzewo", .5, 1.3 }, st = { s1krec = { "g_turla", .6, 1.5 } } },
	s1ges = { cz = { "g_kruk", .8, .8 }, at = { "g_syk", .7, .9 }, st = { s1ghonk = { "g_miech", .8, 1.7 } } },
}
return {
	dzwieki = {}, P = P,
	B = {
		s1byk = { ryczy = { "g_byk", 1, .7 }, s1tarcza = { "g_byk", .6, 1.1 }, s1szpada = { "bron", .8, .7 }, s1topor = { "rzut", .9, .7 }, s1kula2 = { "g_turla", .9, .7 }, s1plachta = { "g_byk", 1, .9 }, s1fala = { "wiwat", .8, 1 }, oglusz = { "g_byk", .7, 1.5 } },
	},
	petla = { 9116390863, .1 }
}
