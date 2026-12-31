--!native
--!optimize 2
-- MIRAGE OASIS: głosy potworów i dżina, plusk fontann i muzyka. Zapis jak w Dzwieki.luau i Glosy.luau; efekty od ProSoundEffects, muzyka od APMOfficial.
return {
	dzwieki = {
		g_p2klask = { { { 9114763105, 0, 1, .7, .8 } }, { { 9114762817, 0, 1, .7, .8 } }, { { 9114763106, 0, 1, .7, .8 } } }, -- jedno klaśnięcie, niżej, bo dłonie są wielkie
		g_p2pstryk = { { { 9114427575, 0, .9, .9, .6 } }, { { 9114428331, 0, .9, .9, .6 } } },
		g_p2guma = { { { 9113602948, 0, .8, 1, 1.3 } }, { { 9113603093, 0, .8, 1, 1.3 } }, { { 9113603096, 0, .8, 1, 1.3 } } }, -- żucie gumy balonowej
		g_p2wielb = { { { 9113666460, 0, .7, 1, 1.6 } }, { { 9125423531, 0, .7, 1, 1.6 } }, { { 9125423413, 0, .7, 1, 1.6 } } },
		g_p2kokos = { { { 9113845661, 0, .9, 1, .5 } }, { { 9113845809, 0, .9, 1, .5 } }, { { 9113845660, 0, .9, 1, .5 } } },
		g_p2smiech = { { { 9116239333, 0, .8, .9, 2.4 } }, { { 9116453058, 0, .8, .85, 2.4 } } }, -- śmiech dżina
		g_p2chich = { { { 9114571613, 0, .7, 1.2, 1.2 } }, { { 9114572131, 0, .7, 1.2, 1.2 } }, { { 9114571779, 0, .7, 1.2, 1.2 } } },
		g_p2ssie = { { { 9120736369, 0, .9, .9, 1.5 } }, { { 9120735678, 0, .9, .9, 1.5 } } },
		g_p2chlup = { { { 9120585252, 0, .9, .9, 2 } }, { { 9120589559, 0, .9, .9, 2 } } },
		g_p2fala = { { { 9119677305, 0, .8, 1, 3.2 } }, { { 9119677135, 0, .8, 1, 3.2 } } },
		g_p2deszcz = { { { 9112854469, 0, .6, 1, 5 } }, { { 9112855479, 0, .6, 1, 5 } } },
		g_p2chrum = { { { 9117344600, 0, .8, .6, 1.4 } }, { { 9117352464, 0, .8, .6, 1.4 } }, { { 9117351896, 0, .8, .6, 1.4 } } }, -- hipopotam: bardzo wolna świnka
		g_p2ptak = { { { 9114893991, 0, .6, 1, 1 } }, { { 9114893723, 0, .6, 1, 1 } } },
		g_p2flet = { { { 9120223157, 0, .6, .8, .9 } }, { { 9120222159, 0, .6, .8, .9 } }, { { 9120222876, 0, .6, .8, .9 } } },
		g_p2lina = { { { 9118714213, 0, .7, 1.2, 1.2 } }, { { 9118714210, 0, .7, 1.2, 1.2 } } },
		g_p2monety = { { { 9113849651, 0, .8, 1, 1.4 } }, { { 9113849731, 0, .8, 1, 1.4 } }, { { 9113849583, 0, .8, 1, 1.4 } } },
	},
	P = {
		p2flam = { cz = { "g_p2ptak", .5, 1.2 }, at = { "g_p2ptak", .8, 1.35 }, st = { p2wbity = { "g_p2ptak", .8, .8 } } },
		p2wiel = { cz = { "g_p2wielb", .5, 1 }, at = { "g_p2guma", 1, 1 }, st = { p2pluje = { "g_p2wielb", 1, 1.2 } } },
		p2krab = { cz = { "g_nozki", .5, 1.1 }, at = { "g_p2kokos", .8, 1.1 } },
		p2fen = { cz = { "g_piskK", .4, 1.3 }, at = { "g_p2chich", .7, 1.4 }, st = { p2smieje = { "g_smiechK", 1, 1.5 } } },
		p2zakl = { cz = { "g_p2flet", .35, 1.2 }, at = { "g_p2flet", 1, .8 } },
		p2hipo = { cz = { "g_p2chrum", .6, 1 }, at = { "g_p2chrum", 1, .8 }, st = { p2leb = { "g_p2chrum", .8, 1.4 } } },
		p2duch = { cz = { "g_p2chich", .4, 1.3 }, at = { "g_p2chich", .8, 1 } },
		p2dzban = { cz = { "g_p2chich", .5, .7 } },
	},
	B = {
		p2dzin = {
			ryczy = { "g_p2smiech", 1.3, .8 }, p2piesc = { "g_smiechM", .7, .8 }, p2spod = { "g_smiechM", .7, .95 }, p2wiruje = { "g_wiatr", 1, 1.3 }, p2zycz = { "g_p2smiech", 1.2, 1 }, p2plynie = { "g_babelki", .8, .8 }, p2lezy = { "g_brzuch", .8, .9 }, p2sciana = { "g_p2fala", 1.2, 1 },
			p2macha = { "g_p2monety", 1.1, .9 }, p2wielki = { "g_p2smiech", 1.4, .6 }, p2ssie = { "g_p2ssie", 1.2, 1 }, p2wyskok = { "g_p2smiech", 1.1, 1.15 }, oglusz = { "g_brzuch", 1.1, .7 },
		},
	},
	petla = { 9120557577, .16 }, -- fontanna w oddali
	muzyka = { { 1845937879, .19 }, { 9042752056, .22 } }, -- Belly Dance Show (oud, kanun, skrzypce) i spokojny flet Desert Caravan
	boss = { { 1838901202, .26 } }, -- Arabian Percussions
}
