# zapisuje miejsce, zamyka je i otwiera w tym samym oknie Studia (zwalnia pamięć); tylko gdy nikt nie gra
import sys,time;sys.path.insert(0,'.');sys.dont_write_bytecode=True
import okno,studio_mcp as SM
sys.stdout.reconfigure(encoding='utf-8')
with SM.StudioMCP(timeout=90) as s:
    o=okno.okno(s)
    if o.get('mode')!='Edit': print('ktos gra, nie ruszam',o.get('mode'));sys.exit(1)
    r=s.call('save_place',dict(studio_id=o['id']))['text'];print(r[:80])
    if 'Saved' not in r: sys.exit('nie zapisane, nie zamykam')
    print(s.call('close_place',dict(studio_id=o['id']))['text'][:160])
time.sleep(3)
