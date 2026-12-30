# render + interfejs jednej planszy: bash rob.sh figurki|lowpoly|las|zima|drewno
cd "$(dirname "$0")"; m=$1; D=$(cygpath -m "$PWD"); B="/c/Program Files/Blender Foundation/Blender 5.3/blender.exe"
if [ "$2" != hud ]; then if [ $m = drewno ]; then "$B" -b --factory-startup -P swiat.py -- swiat $D/swiat.png 100; else "$B" -b --factory-startup -P plansze.py -- $m $D/$m.png 100; fi 2>&1 | grep -E "^OK|Error|line "; fi
[ $m = zima ] && python pedzel.py zima.png zima_pedzel.png
"/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe" --headless --disable-gpu --hide-scrollbars --allow-file-access-from-files --user-data-dir="$TEMP/edge_$m" --window-size=1920,1080 --virtual-time-budget=4000 --screenshot="$D/hud_$m.png" "file:///$D/hud.html#$m" >/dev/null 2>&1; echo "gotowe $m"
