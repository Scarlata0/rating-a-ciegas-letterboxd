# The films of the map, from Wikidata alone (CC0): what a film is, where it's from and how many Wikipedias have it.
import json,glob,re,collections,os
REG=[('us','EE. UU. y Canadá',['United States','Canada']),('uk','Reino Unido e Irlanda',['United Kingdom','Republic of Ireland','Ireland']),
('es','España',['Spain']),('la','Latinoamérica',['Mexico','Brazil','Argentina','Chile','Colombia','Uruguay','Peru','Venezuela','Guatemala','Cuba']),
('fr','Francia y Bélgica',['France','Belgium','Luxembourg']),('it','Italia',['Italy','Kingdom of Italy']),('de','Alemania, Austria y Suiza',['Germany','Austria','Switzerland','West Germany','Weimar Republic','German Reich','Nazi Germany']),
('no','Países nórdicos',['Sweden','Denmark','Norway','Finland','Iceland']),('ee','Europa del Este y Rusia',['Russia','Poland','Hungary','Czech Republic','Soviet Union','Romania','Serbia','Yugoslavia','Ukraine','Bulgaria','Czechoslovakia','Croatia','Federal Republic of Yugoslavia','Estonia','Slovakia','Georgia','Lithuania','Slovenia','Latvia','Socialist Federal Republic of Yugoslavia','North Macedonia','Bosnia and Herzegovina','Kazakhstan','Armenia','Belarus','Montenegro','Serbia and Montenegro']),
('eu','Portugal, Grecia y Países Bajos',['Portugal','Greece','Netherlands','Cyprus','Malta','Kingdom of the Netherlands']),
('jp','Japón',['Japan']),('kr','Corea del Sur',['South Korea']),('cn','China, Hong Kong y Taiwán',["People's Republic of China",'Hong Kong','Taiwan','British Hong Kong']),
('in','India y alrededores',['India','Bangladesh','Pakistan','Bhutan']),('se','Sudeste asiático',['Thailand','Indonesia','Philippines','Singapore','Malaysia','Vietnam','Cambodia']),
('me','Turquía y Oriente Medio',['Turkey','Iran','Israel','Egypt','Lebanon','Saudi Arabia','Jordan','Palestine','Iraq','Syria','Qatar','United Arab Emirates']),
('af','África',['South Africa','Morocco','Tunisia','Algeria','Senegal']),('oc','Australia y Nueva Zelanda',['Australia','New Zealand'])]
C2R={c:k for k,_,cs in REG for c in cs}
LANG={'Spanish':('la','es'),'French':('fr','de','af'),'Italian':('it',),'German':('de',),'Swedish':('no',),'Danish':('no',),'Norwegian':('no',),'Finnish':('no',),'Icelandic':('no',),'Bokmål':('no',),
'Russian':('ee',),'Polish':('ee',),'Hungarian':('ee',),'Czech':('ee',),'Romanian':('ee',),'Serbian':('ee',),'Serbo-Croatian':('ee',),'Ukrainian':('ee',),'Bulgarian':('ee',),'Estonian':('ee',),'Japanese':('jp',),'Korean':('kr',),
'Mandarin':('cn',),'Chinese':('cn',),'Cantonese':('cn',),'Mandarin Chinese':('cn',),'Standard Mandarin':('cn',),'Hindi':('in',),'Tamil':('in',),'Telugu':('in',),'Malayalam':('in',),'Bangla':('in',),'Yue Chinese':('cn',),'Standard Chinese':('cn',),'Putonghua':('cn',),'Standard Taiwanese Mandarin':('cn',),'Catalan':('es',),'Bengali':('in',),'Kannada':('in',),'Marathi':('in',),'Punjabi':('in',),'Urdu':('in',),
'Thai':('se',),'Indonesian':('se',),'Turkish':('me',),'Persian':('me',),'Hebrew':('me',),'Arabic':('me','af'),'Egyptian Arabic':('me',),'Portuguese':('la','eu'),'Dutch':('eu','fr'),'Greek':('eu',),'Modern Greek':('eu',),'Afrikaans':('af',)}
def region(w):
    rs=[C2R[c] for c in w['c'] if c in C2R]; cnt=collections.Counter(rs)
    if not rs: 
        for l in w['l']:
            if l in LANG: return LANG[l][0]
        return None
    if 'English' in w['l'] or not w['l']:
        if 'us' in cnt: return 'us'
        if 'uk' in cnt and 'English' in w['l']: return 'uk'
        if 'oc' in cnt: return 'oc'
    if 'English' in w['l'] and len(w['l'])==1 and 'es' not in cnt and 'la' not in cnt: return 'uk' if 'uk' in cnt else 'us'
    for l in sorted(w['l'],key=lambda l:l=='English'):
        for r in LANG.get(l,()):
            if r in cnt: return r
    if w['l']==['English'] and not any(c=='Spain' for c in w['c'][:1]) and len(cnt)>1: return 'us'
    if 'us' in cnt and len(cnt)>1 and any(l in LANG for l in w['l']): cnt.pop('us')
    return cnt.most_common(1)[0][0]
BAD=re.compile(r'erotic|sexploitation|pornogra|sex comedy|nazisploitation|softcore|hentai|adult film',re.I)
def clean(t): return re.sub(r'\s*\((pel[ií]cula|film|filme|telefilm|serie|cortometraje|documental|anime|\d{4}|desambig|largometraje)[^)]*\)','',t).strip()
lab=json.load(open('data/labels.json')); I=json.load(open('data/ids.json'))
GENRE=[('Action',r'action|martial arts|kung fu|superhero|swashbuckler|girls with guns|ninja|samurai'),('Adventure',r'adventure|swashbuckler|treasure|pirate|sword|superhero|space opera|quest'),('Animation',r'animat|anime'),
('War',r'\bwar\b(?! comedy)|partisan'),('Biography',r'biograph|docudrama'),('Sci-Fi',r'science fiction|cyberpunk|dystop|apocalyp|time-travel|kaiju|mecha|biopunk|steampunk|alien inv'),('Comedy',r'comedy|parody|satir|slapstick|mockument|comedic|screwball'),
('Crime',r'crime|gangster|heist|prison|hood film|giallo|detective|police|mafia|buddy cop|vigilante|noir'),('Sport',r'sport|boxing|football|baseball|basketball|racing|hockey'),('Documentary',r'documentary|rockument|concert film'),
('Drama',r'drama|coming-of-age|melodrama|biograph|war film|trial|historical film|period'),('Family',r"children|family|fairy tale"),('Fantasy',r'fantasy|fairy tale|supernatural|magic real|sword and sorcery|superhero'),('History',r'histor|sword-and-sandal|medieval|period'),
('Mystery',r'mystery|giallo|detective|whodunit'),('Music',r'music|concert|rockument|dance film'),('Musical',r'^musical film|animated musical|musical comedy'),('Romance',r'roman(ce|tic)'),
('Horror',r'horror|slasher|zombie|vampire|werewolf|splatter|ghost film|satanic|giallo|found footage'),('Thriller',r'thriller|suspense|heist|spy|slasher|giallo'),('Western',r'western'),('Film-Noir',r'^film noir')]
SHORT=re.compile(r'short|series|episode|album|special|program|project|conflation|music video|trailer|miniseries|trilogy|video game')
W={};F={}
MUL={r['f']['value'].rsplit('/',1)[1]:(r.get('mul',{}).get('value',''),r.get('m',{}).get('value','')) for p in glob.glob('data/names/*.json') for r in json.load(open(p))}
def minutes(s): # Some are in seconds; of several cuts, the shortest.
    v=[x/60 if x>1000 else x for x in map(num,s.split('|')) if x>0]
    return min([x for x in v if x>=45] or v or [0])
def num(s):
    try: return float(s)
    except ValueError: return 0
def read():
    for p in glob.glob('data/films/*.json'):
        for r in json.load(open(p)):
            g=lambda k:r.get(k,{}).get('value','')
            q=lambda k:[lab[x.rsplit('/',1)[1]] for x in g(k).split('|') if x and x.rsplit('/',1)[1] in lab]
            k=g('f').rsplit('/',1)[1]
            mul,mm=MUL.get(k,('',''))
            w=dict(en=g('enl') or mul,es=g('esl') or mul,sl=I[k][1],lb=I[k][0],y=int(num(g('y'))),m=minutes(mm),g=q('gs'),c=q('cs'),s=q('ss'),l=q('ls'),t=q('ts'),im=g('i'))
            low=' ; '.join(w['g']).lower(); ig=[n for n,p2 in GENRE if any(re.search(p2,x.lower()) for x in w['g'])]
            if any('anim' in t for t in w['t']) and 'Animation' not in ig and not re.search('live-action',low): ig.append('Animation')
            if 'live-action/animated' in low and 'Animation' in ig and not any('anim' in t for t in w['t']): ig.remove('Animation')
            # A label alone is too wide for these.
            if 'Horror' in ig and not re.search('horror|slasher|zombie|splatter|satanic|found footage|giallo',low) and re.search('comedy|children|romance',low): ig.remove('Horror')
            scary=[x for x in w['g'] if re.search('horror|slasher|zombie|splatter|satanic|giallo|found footage|vampire|werewolf',x.lower())]
            if 'Horror' in ig and len(scary)<0.2*len(w['g']): ig.remove('Horror')
            if 'Romance' in ig and not re.search('romance|romantic',low): ig.remove('Romance')
            W[k]=w; F[k]=dict(t=w['en'],o=w['en'],y=str(w['y']),g=ig,v=w['sl']*3000,r=7)
read()
WANT=dict(us=5600,uk=1000,es=520,la=340,fr=1000,it=620,de=430,no=340,ee=480,eu=130,jp=640,kr=360,cn=380,se=90,me=210,af=90,oc=220); WANT['in']=430
EXPLICIT={'Ken Park','Shortbus','Pink Flamingos','The Brown Bunny','9 Songs','Desperate Living','In the Realm of the Senses','Salò, or the 120 Days of Sodom','Caligula','Love','Nymphomaniac','Nymphomaniac: Vol. I','Nymphomaniac: Vol. II','Baise-moi','Deep Throat','Emmanuelle','Romance','Intimacy','A Serbian Film'}
def usable():
    for k,w in W.items():
        if not re.fullmatch('[a-z0-9_-]+',w['lb']) or not w['en'] or not 1895<w['y']<=2026: continue
        if any(SHORT.search(t) for t in w['t']) and not 'film' in w['t'] or any('short' in x.lower() for x in w['t']+w['g']) or 0<w['m']<45 or not w['g']: continue
        if w['en'] in EXPLICIT or any(BAD.search(x) for x in w['g']) or any(re.search('pornogra',s) for s in w['s']) and 'documentary film' not in w['g']: continue
        r=region(w)
        if r: yield k,w,r
if __name__=='__main__':
    import indie # Reads data/signs, which fetch.py needs this file to choose.
    by=collections.defaultdict(list)
    for k,w,r in usable():
        f=F[k]; ind=indie.is_indie(k,[x.lower() for x in w['g']],f,r)
        boost=1.0+(1.3 if ind else 0)+(0.25 if 'Animation' in f['g'] else 0)+(0.4 if 'Documentary' in f['g'] else 0)+(0.15 if w['y']>=2022 else 0)
        by[r].append((w['sl']*boost,k,ind))
    out=[];seen=set()
    for r,l in by.items():
        l.sort(reverse=True); print(r,len(l),'cut',round(l[min(len(l),WANT[r])-1][0],1),end=' | ')
        for _,k,ind in l[:WANT[r]]:
            w=W[k];f=F[k]
            if w['lb'] in seen: continue
            seen.add(w['lb'])
            out.append(dict(i=k,t=clean(w['es']) or w['en'],o=clean(w['en']),y=w['y'],m=int(w['m']) if w['m']<1000 else 0,v=w['sl'],r=7,sl=w['sl'],R=r,ig=f['g'],g=[x.lower() for x in w['g']],s=[x.lower() for x in w['s']],T=w['t'],ind=ind,lb=w['lb'],c=w['c']))
    json.dump(out,open('data/films.json','w'))
    print('\n',len(out),'indie',sum(f['ind'] for f in out),'sin duración',sum(f['m']==0 for f in out)); print(sorted(collections.Counter(f['y']//10*10 for f in out).items())); print(collections.Counter(g for f in out for g in f['ig']))
