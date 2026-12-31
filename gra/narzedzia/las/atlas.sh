# bash las/atlas.sh 3 albo pus1, sre2…  → atlas krainy (zrodla/klient/dane/atlas3): Blender, druk, pakowanie. Naraz liczy się jeden, kolejny czeka. Podgląd wszystkich rzeczy: $TEMP/atlas_lasu/<kraina>/plansza.png
[ -n "$1" ] || { echo 'podaj krainę'; exit 1; }
cd "$(dirname "$0")/.." || exit 1; export PYTHONIOENCODING=utf8 PYTHONDONTWRITEBYTECODE=1
BL="/c/Program Files/Blender Foundation/Blender 5.3/blender.exe"; W="$TEMP/atlas_lasu/$1"; mkdir -p "$W"; 
Z="$TEMP/plansze_lasu/zamek"; mkdir -p "$TEMP/plansze_lasu"
for i in $(seq 1 180); do if mkdir "$Z" 2>/dev/null; then break; fi; if [ -n "$(find "$Z" -maxdepth 0 -mmin +12 2>/dev/null)" ]; then rmdir "$Z"; fi; [ $i = 180 ] && { echo "zamek zajęty od 15 minut"; exit 1; }; sleep 5; done
trap 'rmdir "$Z" 2>/dev/null' EXIT; t0=$SECONDS
for w in kolor,swiatlo,id typ,glow,poz; do WARSTWY=$w "$BL" -b --factory-startup -P las/atlas.py -- "$W" $1 > "$W/log_${w%%,*}.txt" 2>&1 & done; wait
if grep -h -A8 "Traceback\|Error:" "$W"/log_*.txt | head -14 | grep .; then exit 1; fi
grep -h "rzeczy\|OK sciany" "$W/log_kolor.txt"; echo "blender $((SECONDS-t0)) s"
python -B las/druk_las.py "$W" && python -B las/pakuj_atlas.py "$1" "$W" && echo "razem $((SECONDS-t0)) s"
