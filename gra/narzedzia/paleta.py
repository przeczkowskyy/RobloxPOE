# Barwy z zrodla/klient/Paleta.luau. SWIAT: kod koloru z Blendera -> nazwa barwy (każda rzecz na planszy ma swoją).
import os,re
T=open(os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),'zrodla','klient','Paleta.luau'),encoding='utf8').read()
P=dict(re.findall(r'(\w+) = "([0-9a-f]{6})"',T))
SWIAT={}
for n,k in dict(trawa='7be39a',trawac='70da92',piasek='f3d9a6',drzewo1='ff8fa8',drzewo2='ffabba',drzewo3='ff8a5f',drzewo4='ffa677',drzewo5='38bfa4 45c07a',drzewo6='5dd6b6 6bdb93 54cf7e',drzewo7='b58cf2',drzewo8='caa6ff',
 pien='8a5a44 9b6750',mur='f8ead8 f6ead2 fff2d6',murc='ecd9c4',posadzka='f7e6cf',posadzkac='e8cfe0',skala='d9cdea',skalaj='e6dcf2',woda='2fc4d6 3bd0df',wodaj='8cecf0',
 latarnia='6a4a9c ff7466',swiatlo='ffd65a ffc94a ffc83d ffd34d fff3a8',papier='ffffff ff9fb4 ff9fc0 ff7f8f',krem='fff1dc b98cff ff9a5c@',grzyb='ff6675 ff9a5c 8d6cf0',skrzynia='a8603c',wieko='ffd23f@ ff7a45',
 czer='ff5f6d ff9440',zloto='ffd23f',nieb='35b6f0 2fd2b0',niebj='a06bff').items():
    for c in k.split():
        if '@' not in c: SWIAT[c]=n
SWIAT['3a9c62']='drzewo5'   # łodyżki kwiatów
hexy={k:P[v] for k,v in SWIAT.items()}
def rgb(n): h=P[n];return [int(h[i:i+2],16) for i in(0,2,4)]
