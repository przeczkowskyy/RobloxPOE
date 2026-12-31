# bash las/atlas.sh 3  → atlas krainy 3 (zrodla/klient/dane/las3): Blender, druk, pakowanie
cd "$(dirname "$0")/.." || exit 1; export PYTHONIOENCODING=utf8 PYTHONDONTWRITEBYTECODE=1
BL="/c/Program Files/Blender Foundation/Blender 5.3/blender.exe"; W="$TEMP/atlas_lasu/las$1"; mkdir -p "$W"; t0=$SECONDS
for w in kolor,swiatlo,id typ,glow,poz; do WARSTWY=$w "$BL" -b --factory-startup -P las/atlas.py -- "$W" $1 > "$W/log_${w%%,*}.txt" 2>&1 & done; wait
if grep -h -A8 "Traceback\|Error:" "$W"/log_*.txt | head -14 | grep .; then exit 1; fi
grep -h "rzeczy\|OK sciany" "$W/log_kolor.txt"; echo "blender $((SECONDS-t0)) s"
python -B las/druk_las.py "$W" && python -B las/pakuj_atlas.py "$1" "$W" && echo "razem $((SECONDS-t0)) s"
