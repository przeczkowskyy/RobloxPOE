# otwiera Makieta.rbxl w pustym oknie Studia; okien z otwartą grą nie rusza
import sys;sys.path.insert(0,'.');sys.dont_write_bytecode=True
import studio_mcp as SM,time,os
with SM.StudioMCP(timeout=90) as s:
    l=[x for x in s.studios() if isinstance(x,dict) and x.get('id')]
    if any('Makieta' in str(x.get('name')) for x in l): print('już otwarta');sys.exit()
    p=[x for x in l if not x.get('placeId') and not x.get('name') and 'not open' in str(x.get('state'))]
    if not p: print('brak pustego okna',l);sys.exit()
    try: print(s.call('open_place',dict(studio_id=p[0]['id'],file_path=os.path.abspath('../Makieta.rbxl')),timeout=75)['text'][:300])
    except Exception as e: print('czekam:',e)
    for _ in range(8):
        l=[(x.get('name'),x.get('mode')) for x in s.studios() if isinstance(x,dict)];print(l)
        if any('Makieta' in str(n) for n,_m in l): break
        time.sleep(3)
