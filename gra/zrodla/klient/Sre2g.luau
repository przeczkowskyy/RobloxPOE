--!native
--!optimize 2
-- BLACKBRIAR ABBEY: głosy potworów i bossów (dźwięki, które gra już ma) i odgłosy tła
local P = {
	s2knot = { cz = { "pisk", .4, 1.4 }, at = { "g_wdech", .5, 1.8 }, st = { s2zgasl = { "g_syk", .4, 1.5 } } },
	s2kret = { cz = { "g_borsuk", .5, .7 }, at = { "g_p4brzdek", .5, .8 }, st = { s2kreci = { "g_borsuk", .6, .9 } } },
	s2ksieg = { cz = { "papier", .8, .8 }, at = { "g_syk", .5, .8 }, st = { s2zam = { "szmata", .5, .8 } } },
	s2gar = { cz = { "g_kamien", .8, .8 }, at = { "g_kamien", .7, 1.1 }, st = { s2leje = { "g_babelki", .8, .7 } } },
	s2kleks = { cz = { "g_babelki", .5, 1.6 }, at = { "g_slina", .5, 1.7 }, st = {} },
	s2kalam = { cz = { "g_babelki", .6, .6 }, at = { "g_babelki", .7, .9 }, st = {} },
	s2nagrob = { cz = { "g_kamien", .7, .7 }, at = { "g_kamien", .9, .6 }, st = { s2pada = { "g_wdech", .8, .6 }, s2wstaje = { "grzeb", .6, .8 } } },
	s2szyba = { cz = { "g_p4szklo", .5, 1.4 }, at = { "g_p4blask", .5, 1.2 }, st = {} },
}
return {
	dzwieki = {}, P = P,
	B = {
		s2wit = { ryczy = { "g_p4szklo", 1.2, .7 }, s2piora = { "g_skrzydelka", .9, .8 }, s2kolory = { "g_p4gong", .8, 1 }, s2rozbicie = { "g_wdech", .8, 1.6 }, s2rozeta = { "rzut", .8, .8 }, s2pryzmat = { "g_p4blask", .9, .8 }, s2golebie = { "g_lopot", 1, 1.2 }, oglusz = { "g_p4szklo", .8, 1.2 } },
	},
	petla = { 9114057104, .08 },
}
