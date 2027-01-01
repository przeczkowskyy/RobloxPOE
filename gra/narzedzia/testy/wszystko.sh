# cały zestaw testów na kopii gry, jeden po drugim (NARAZ=2 przyspiesza, ale zajmuje dużo pamięci): bash testy/wszystko.sh [folder na obrazki, np. C:/x]. Studio otwarte, nikt nie gra. Szukać: BLEDY inne niż 0, BLAD, BRAK, Error
cd "$(dirname "$0")/.." || exit 1; [ -n "$1" ] && export OBRAZKI="$1"
export PYTHONIOENCODING=utf8 PYTHONPATH=testy
k(){ MIEJSCE=${2:-zaulek} python -B testy/walka.py $1 2>&1 | tail -1 | cut -c1-600 | sed "s/^/$1: /"; }
t(){ EKR=667,375 DOT=1 TOP=110,0,667,58 MIEJSCE=zaulek python -B testy/walka.py $1 2>&1 | tail -1 | cut -c1-600 | sed "s/^/$1 telefon: /"; }
export -f k t
python -B testy/obok.py testy/szanse.luau 2>&1 | grep -v ContentId
printf '%s\n' "k cechy" "t cechy" "k okna_1" "t okna_1" "k okna_2" "t okna_2" "k okna_3" "t okna_3" "k okna_4" "t okna_4" "k malpa_1" "t malpa_2" "k kartony_zakupy" "t kartony_zakupy" \
 "k kartony_karty" "k zadania_1" "k zadania_2" "k zadania_lista" "k zlecenia" "t zlecenia" "k ciagi" "k podroz" "k mapa_poziomy" "t mapa_poziomy" "k przejscia" "k klikanie" "k lapki_1" "k lapki_2" "k lapki_3" "k pasek proba" \
 "k dziadek" "k drabina" "k malpa_las" "k skoki" "t skoki" "k poziom" "t poziom" "k bronie_1 proba" "k bronie_2 proba" "k bazy" "t bazy" "k runy" "t runy" "k obrazenia" "t obrazenia" "k strzaly proba" "k krew proba" "k tempo" "k zamachy" "k rysowanie" "k dawny_zapis" "k dwa_koty proba" | xargs -d '\n' -P "${NARAZ:-1}" -I{} bash -c '{}'
