--!native
--!optimize 2
-- WHISPERLEAF JUNGLE: głosy potworów i totemu. Zapis jak w Glosy.luau; wszystkie dźwięki są z gry, nowych tu nie ma.
return {
	P = {
		a1mrow = { cz = { "g_nozki", .4, 1.6 }, at = { "rzskora", .5, 1.6 }, st = { a1skok = { "pisk", .5, 1.7 }, a1laduje = { "g_owad", .4, 1.6 } } },
		a1tukan = { cz = { "g_p2ptak", .5, 1 }, at = { "g_kruk", .5, 1.6 }, st = { a1utknal = { "g_drzewo", .9, 1.5 }, a1rzut = { "g_p2pstryk", .6, 1.2 } } },
		a1zaba = { cz = { "g_zaba", .4, 1.5 }, at = { "g_zaba", .7, 1.8 }, st = { a1nabiera = { "g_wdech", .5, 1.7 }, a1dmucha = { "g_p1ptui", .8, 1.3 } } },
		a1len = { cz = { "g_wdech", .4, .7 }, at = { "g_goliat", .5, 1.4 }, st = { a1ziewa = { "g_wdech", .8, .6 }, a1strzep = { "szmata", .9, .8 }, a1spi = { "g_p2chrum", .7, .8 } } },
		a1hotel = { cz = { "g_nozki", .5, 1.2 }, at = { "g_dzwon", .5, 1.8 } },
		a1tiki = { cz = { "g_drzewo", .4, 1.3 }, at = { "g_goliat", .7, 1.2 }, st = { a1odwraca = { "g_zebatka", .6, 1.3 }, a1placze = { "g_p5placz", .7, 1.3 }, a1zieje = { "ogien", .7, 1 } } },
	},
	B = require(script.Parent.Azt1b).GLOSY.B,
}
