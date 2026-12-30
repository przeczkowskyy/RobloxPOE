# szuka utworów od 50 s z oficjalnych źródeł: szukaj_muzyki.py "hasło" ...
import sys,json,re;sys.path.insert(0,'.')
import studio_mcp as SM, okno
wid={}
with SM.StudioMCP(timeout=60) as s:
    sid=okno.okno(s).get('id')
    for q in sys.argv[1:]:
        r=s.call('search_asset',dict(query=q,scope='creator_store',assetType='Audio',maxResults=20,audioMinDuration=50,studio_id=sid));t=r['text']
        try: J=json.loads(t[t.index('{'):t.rindex('}')+1])['results']
        except Exception as e: print(q,'??',t[:200]);continue
        print('==',q)
        for a in J:
            if a['assetId'] in wid: continue
            wid[a['assetId']]=1;d=a.get('description','')
            print(a['assetId'],a['creatorName'],'|',a['name'],'|',re.sub(r'\s+',' ',d)[:230])
