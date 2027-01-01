# Downloads what the map needs from Wikidata (CC0) into data/. Run first; films.py and build.py go after.
import collections,glob,json,os,time,urllib.parse,urllib.request
from concurrent.futures import ThreadPoolExecutor
def ask(q):
    for k in range(5):
        try:
            r=urllib.request.Request('https://query.wikidata.org/sparql',data=urllib.parse.urlencode(dict(query=q,format='json')).encode(),headers={'User-Agent':'film-map/2.0','Accept':'application/sparql-results+json'})
            return json.load(urllib.request.urlopen(r,timeout=75))['results']['bindings']
        except Exception as e: print(k,e,flush=True); time.sleep(5*(k+1))
    raise SystemExit('fail')
FILMS='''SELECT ?f (SAMPLE(?im) AS ?i) (SAMPLE(?en) AS ?enl) (SAMPLE(?es) AS ?esl) (MIN(YEAR(?d)) AS ?y) (MAX(?du) AS ?m)
(GROUP_CONCAT(DISTINCT ?g;separator="|") AS ?gs) (GROUP_CONCAT(DISTINCT ?c;separator="|") AS ?cs) (GROUP_CONCAT(DISTINCT ?s;separator="|") AS ?ss) (GROUP_CONCAT(DISTINCT ?l;separator="|") AS ?ls) (GROUP_CONCAT(DISTINCT ?t;separator="|") AS ?ts)
WHERE { VALUES ?f {%s}
OPTIONAL{?f wdt:P345 ?im} OPTIONAL{?f rdfs:label ?en FILTER(lang(?en)="en")} OPTIONAL{?f rdfs:label ?es FILTER(lang(?es)="es")} OPTIONAL{?f wdt:P577 ?d} OPTIONAL{?f wdt:P2047 ?du}
OPTIONAL{?f wdt:P136 ?g} OPTIONAL{?f wdt:P495 ?c} OPTIONAL{?f wdt:P921 ?s} OPTIONAL{?f wdt:P364 ?l} OPTIONAL{?f wdt:P31 ?t} } GROUP BY ?f'''
NAMES='''SELECT ?f (SAMPLE(?l) AS ?mul) (GROUP_CONCAT(DISTINCT ?du;separator="|") AS ?m) WHERE { VALUES ?f {%s} OPTIONAL{?f rdfs:label ?l FILTER(lang(?l)="mul")} OPTIONAL{?f wdt:P2047 ?du} } GROUP BY ?f'''
# Companies, awards, directors and budgets: what tells an independent film.
SIGNS='''SELECT ?i (GROUP_CONCAT(DISTINCT ?x;separator="|") AS ?xs) (MAX(?bu) AS ?b) WHERE { VALUES ?f {%s} BIND(STRAFTER(STR(?f),"entity/") AS ?i)
OPTIONAL{?f wdt:P2130 ?bu} OPTIONAL{ VALUES (?p ?k) {(wdt:P272 "c") (wdt:P750 "d") (wdt:P166 "a") (wdt:P1411 "a") (wdt:P57 "r")} ?f ?p ?o . ?o rdfs:label ?l FILTER(lang(?l) IN ("en","mul")) BIND(CONCAT(?k,":",?l) AS ?x)} } GROUP BY ?i'''
def batches(name,ids,size,query):
    os.makedirs('data/'+name,exist_ok=True); parts=[ids[i:i+size] for i in range(0,len(ids),size)]
    def go(n):
        p='data/%s/%d.json'%(name,n)
        if not os.path.exists(p):
            rows=ask(query%' '.join('wd:'+i for i in parts[n])); json.dump(rows,open(p,'w'))
    with ThreadPoolExecutor(5) as x: list(x.map(go,range(len(parts))))
def labels():
    n=collections.Counter(u.rsplit('/',1)[1] for p in glob.glob('data/films/*.json') for r in json.load(open(p)) for k in('gs','cs','ss','ts','ls') for u in r.get(k,{}).get('value','').split('|') if u)
    need=[q for q,v in n.items() if v>=3 and q[0]=='Q']; lab={}
    for lang in('mul','en'):
        for i in range(0,len(need),400):
            for b in ask('SELECT ?q ?l WHERE{VALUES ?q {%s} ?q rdfs:label ?l FILTER(lang(?l)="%s")}'%(' '.join('wd:'+x for x in need[i:i+400]),lang)): lab[b['q']['value'].rsplit('/',1)[1]]=b['l']['value']
    json.dump(lab,open('data/labels.json','w'))
if __name__=='__main__':
    os.makedirs('data',exist_ok=True)
    R={}
    # by sitelinks buckets
    for a,b in [(40,999),(30,40),(24,30),(20,24),(17,20),(15,17),(13,15),(12,13),(11,12),(10,11),(9,10)]:
        rows=ask('SELECT ?f ?s ?sl WHERE { hint:Query hint:optimizer "None" . ?f wdt:P6127 ?s . ?f wikibase:sitelinks ?sl . FILTER(?sl>=%d && ?sl<%d) }'%(a,b))
        for r in rows: R[r['f']['value'].rsplit('/',1)[1]]=(r['s']['value'],int(r['sl']['value']))
        print(a,b,len(rows),len(R),flush=True)
    json.dump(R,open('data/ids.json','w'))
    ids=sorted(R)
    batches('films',ids,250,FILMS); batches('names',ids,400,NAMES); labels()
    import films
    batches('signs',sorted(k for k,w,r in films.usable() if r in('us','uk') and w['y']>=1959 and not {'Animation','Documentary'}&set(films.F[k]['g'])),250,SIGNS)
