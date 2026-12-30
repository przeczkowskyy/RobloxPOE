# buduj.sh <plansza> <folder na warstwy, pełna ścieżka>: Blender liczy warstwy w kilku procesach, potem druk; po błędzie stop
[ -n "$2" ] || { echo "podaj planszę i folder"; exit 1; }
cd "$(dirname "$0")/.." || exit 1; BL="/c/Program Files/Blender Foundation/Blender 5.3/blender.exe"; mkdir -p "$2"
for w in kolor,swiatlo,swiatlo_ziemia id,typ glow,poz; do WARSTWY=$w "$BL" -b --factory-startup -P $1.py -- "$2" > "$2/log_${w%%,*}.txt" 2>&1 & done; wait
if grep -h -A6 "Traceback\|Error" "$2"/log_*.txt | head -12 | grep .; then exit 1; fi
grep -h "OK sciany" "$2/log_kolor.txt"; PYTHONIOENCODING=utf8 python -B druk.py "$2"
