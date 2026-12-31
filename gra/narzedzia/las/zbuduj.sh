# bash las/zbuduj.sh <mapa> <nazwa planszy w grze>, np. bash las/zbuduj.sh mapa1 las1. Układ, Blender, druk, pakowanie. Naraz buduje się tylko jedna plansza (pamięć), kolejna czeka.
[ -n "$2" ] || { echo "podaj mapę i nazwę planszy"; exit 1; }
cd "$(dirname "$0")/.." || exit 1; export PYTHONIOENCODING=utf8 PYTHONDONTWRITEBYTECODE=1
BL="/c/Program Files/Blender Foundation/Blender 5.3/blender.exe"; W="${WARSTWY_W:-$TEMP/plansze_lasu}/$2"; mkdir -p "$W"
python -B las/$1.py || exit 1
Z="$TEMP/plansze_lasu/zamek"; mkdir -p "$TEMP/plansze_lasu"
for i in $(seq 1 180); do if mkdir "$Z" 2>/dev/null; then break; fi; if [ -n "$(find "$Z" -maxdepth 0 -mmin +12 2>/dev/null)" ]; then rmdir "$Z"; fi; [ $i = 180 ] && { echo "zamek zajęty od 15 minut"; exit 1; }; sleep 5; done
trap 'rmdir "$Z" 2>/dev/null' EXIT; t0=$SECONDS
for w in kolor,swiatlo,id typ,glow,poz; do WARSTWY=$w "$BL" -b --factory-startup -P las/las.py -- "$W" $1 > "$W/log_${w%%,*}.txt" 2>&1 & done; wait
if grep -h -A8 "Traceback\|Error:" "$W"/log_*.txt | head -14 | grep .; then exit 1; fi
grep -h "UWAGA\|drzewa\|OK sciany" "$W/log_kolor.txt"; echo "blender $((SECONDS-t0)) s"
python -B las/druk_las.py "$W" && python -B las/pakuj_las.py "$2" "$W" && echo "razem $((SECONDS-t0)) s, obraz $W/plansza.png"
