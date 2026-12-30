# szuka krótkich fanfar z oficjalnych źródeł: szukaj_fanfary.py "hasło" ...
import sys,json;sys.path.insert(0,'.');sys.dont_write_bytecode=True
import okno,studio_mcp as SM
sys.stdout.reconfigure(encoding='utf-8')
with SM.StudioMCP(timeout=25) as s:
    o=okno.okno(s)
    for q in sys.argv[1:]:
        d={}
        for w in ({'audioMaxDuration':8},{'audioMaxDuration':14}):
            try: l=json.loads(s.call('search_asset',dict(query=q,assetType='Audio',scope='creator_store',studio_id=o['id'],maxResults=30,**w))['text']).get('results',[])
            except Exception as e: print(q,str(e)[:100]);continue
            for x in l:
                if x.get('creatorName') in ('APMOfficial','APM Music','ProSoundEffects','DistrokidOfficial','Monstercat','Roblox'): d[x['assetId']]=(x['name'][:44],x.get('creatorName')[:4],x.get('duration') or x.get('audioDuration'))
        print('##',q,' ; '.join('%s %s'%(k,v) for k,v in list(d.items())[:14]))
