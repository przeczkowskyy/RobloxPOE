# Ściąga z paletą gry: python paleta_png.py  -> gra/paleta.png
import os
from PIL import Image,ImageDraw,ImageFont
from paleta import P
G=[('Druk',{'kontury':'tusz','biel':'papier','papier':'krem','cień':'cien'}),
('Ziemia i ścieżki',{'trawa':'trawa','trawa 2':'trawac','ścieżka':'piasek','fugi':'piasekc'}),
('Drzewa i krzaki',{'zielenie':'drzewo2',' ':'drzewo1','  ':'drzewo3','   ':'drzewo5','    ':'drzewo7','pień':'pien'}),
('Kamień i woda',{'mury':'mur','mury 2':'murc','skały':'skala','skały 2':'skalaj','woda':'woda','woda 2':'wodaj'}),
('Dodatki planszy',{'latarnie':'latarnia','światło':'swiatlo','skrzynie':'skrzynia','grzyby':'grzyb'}),
('Kotek',{'futro':'rudy','paski':'rudyc','peleryna':'peleryna','kamizelka':'kamizelka','spodnie':'portki'}),
('Potężne stwory',{'ciało':'wrog','jasne':'wrogj','ciemne':'wrogc','mech':'mech','ślepia':'slepia','kły, rogi':'pazur'}),
('Króliki',{'zaczepne':'krolik','brązowe':'futro2','piaskowe':'futro3'}),
('Przedmioty',{'stal':'stal','stal 2':'stalj','skóra':'skora','skóra 2':'skoraj','złoto':'zloto','złoto 2':'zlotoc'}),
('Znaczenia',{'życie, atak':'czer','mana, obrona':'nieb','leczenie, zwinność':'ziel','doświadczenie':'fiolet','monety':'zloto'}),
('Żywioły',{'ogień':'ogien','zimno':'zimno','błyskawica':'blysk','osłona':'oslona','rdzeń golema':'rdzen'}),
('Rzadkość, włóczki',{'common':'rzad1','rare':'rzad2','epic':'rzad3','legendary':'rzad4','tomy':'rzad5'}),
('Okna',{'umiejętności':'guzik','pasek':'pasek','postać':'oknop','ekwipunek':'okno','drzewko':'oknod','mapa drzewka':'mapa'})]
f=lambda n,s:ImageFont.truetype('C:/Windows/Fonts/'+n,s);a,b=f('segoeuib.ttf',22),f('segoeui.ttf',15)
im=Image.new('RGB',(1130,len(G)*86+30),'#'+P['krem']);d=ImageDraw.Draw(im)
for i,(n,k) in enumerate(G):
    y=20+i*86;d.text((24,y+14),n,font=a,fill='#'+P['tusz'])
    for j,(t,c) in enumerate(k.items()):
        x=250+j*144;d.rounded_rectangle((x,y,x+130,y+48),8,fill='#'+P[c],outline='#'+P['tusz'],width=3);d.text((x+2,y+51),t,font=b,fill='#'+P['tusz'])
im.save(os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),'paleta.png'))
