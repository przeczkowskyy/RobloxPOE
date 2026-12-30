# szuka efektów dźwiękowych ProSoundEffects: szukaj_efektu.py "hasło" ...
import sys,json;sys.path.insert(0,'.');sys.dont_write_bytecode=True
import okno,studio_mcp as SM
sys.stdout.reconfigure(encoding='utf-8')
with SM.StudioMCP(timeout=25) as s:
    o=okno.okno(s)
    for q in sys.argv[1:]:
        l=[]
        for w in ({},{'audioMaxDuration':12}):
            try: l+=json.loads(s.call('search_asset',dict(query=q+' (SFX)',assetType='Audio',scope='creator_store',studio_id=o['id'],maxResults=20,**w))['text']).get('results',[])
            except Exception as e: print(q,str(e)[:100])
        d={x['assetId']:x['name'].replace(' (SFX)','') for x in l if x.get('creatorName')=='ProSoundEffects'}
        print('##',q,' ; '.join(k+' '+v[:46] for k,v in list(d.items())[:12]))
