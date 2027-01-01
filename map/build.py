# Draws the map: where each film goes, its moods, and the file that the extension reads.
import json,math,re,random,collections,gzip,base64,struct,sys
import numpy as np
import zones; from zones import X,Z,A
from films import REG
def title(f): return f['t']
n=zones.classify(); 
MOODS=['Reír','Llorar','Pasar miedo','Tensión','Adrenalina','Enamorarse','Maravillarse','Darle al coco','Buen rollo','Nostalgia','En familia','Cosas raras','Lado oscuro','Navidad']
def moods(f):
    x=X(f); i=x.any; z=f['z']; heavy=x.S('holocaust|suicid|incest|rape|murder|death|illness|tumor|cancer|terror|violence|slavery|leukemia|mourn|nazi')
    dark=i('Horror','Crime','War','Thriller'); r=f['r']; fam=(i('Family') or x.G("children's|family film")) and not x.G('horror|adult') and not i('Horror','Thriller')
    m=[i('Comedy') and not i('War') and not (i('Drama') and dark),
     i('Drama') and r>=6.8 and (x.S('mourn|death|illness|tumor|cancer|leukemia|holocaust|loss|grief|suicid|autism|old age|slavery|child|parent|dying|orphan|farewell|dog|terminal') or x.G('melodrama|tearjerker')) and not i('Horror','Action','Comedy','Western','Crime','Thriller','Sci-Fi','Mystery') or i('Drama') and i('Romance') and x.G('melodrama') or f['o'] in('Schindler\'s List','The Green Mile','Hachi: A Dog\'s Tale','Titanic','The Notebook','Grave of the Fireflies','Coco','Up','A Star Is Born','Me Before You','The Fault in Our Stars','Miracle in Cell No. 7','Life Is Beautiful','Dancer in the Dark','Brokeback Mountain','Manchester by the Sea','Aftersun','Bambi','The Lion King','Atonement','The Boy in the Striped Pajamas','A Monster Calls','The Father','Cinema Paradiso'),
     i('Horror'),
     i('Thriller') or x.G('thriller|suspense|heist') and not i('Comedy','Animation','Family'),
     i('Action') and not (f['y']<1960),
     i('Romance'),
     i('Fantasy','Sci-Fi') and i('Adventure','Family') or i('Animation') and i('Adventure','Fantasy') or x.G('nature doc|space opera') or x.G('epic film') and i('Adventure'),
     f['o'] in('Inception','The Matrix','Tenet','Looper','Source Code','Memento','Fight Club','Shutter Island','The Prestige','Donnie Darko','Mulholland Drive','Predestination','Coherence','Primer','The Usual Suspects','Oldboy','Arrival','Interstellar','Cube','Dark City','Triangle','Enemy','Being John Malkovich') or not i('Action') and not x.G('superhero') and (x.G('psycholog|time-travel|dystop|surreal|mystery film|twist') and i('Mystery','Sci-Fi','Thriller') and r>=6.4 or x.S('amnesia|time loop|reality|identity|artificial intel|simulat|delusion|obsession|dream|existential|clon') and r>=6.4 and not fam),
     i('Comedy','Musical','Family') and not x.G('drama film') and r>=6.7 and not dark and not heavy and not x.G('black comedy|satir|tragicomedy|documentary'),
     (x.G('coming-of-age|teen') or x.S('adolescen|childhood|youth|summer camp|coming of age')) and not i('Horror','Action','Crime','Thriller') and not x.G('superhero') or 1978<=f['y']<=1999 and i('Comedy','Adventure') and fam,
     fam and not i('Crime'),
     x.G('surreal|experimental|body horror|absurd|magic realist|art film|arthouse|psychedelic|avant|giallo') and not fam and not i('Action'),
     i('Film-Noir') or i('Crime') and not x.G('superhero') and not i('Comedy','Family') and (x.G('noir|serial|prison|gangster|vigilante|rape|psycholog') or x.S('serial killer|organized|drug|heroin|revenge|corruption|prostitution|murder')),
     z[1]=='Navidad' or x.A('christmas') and not i('Horror') ]
    if f['o'] in ('Mulholland Drive','Eraserhead','Being John Malkovich','Holy Motors','The Lobster','Donnie Darko','Synecdoche, New York','The Holy Mountain','Rubber','Swiss Army Man','Brazil','Naked Lunch','Enter the Void','Everything Everywhere All at Once','Dogtooth','House','Poor Things','Beau Is Afraid','Videodrome','Under the Skin','Tetsuo: The Iron Man','Lost Highway','Inland Empire','The Fall'): m[11]=True
    if f['o'] in('The Departed','No Country for Old Men','Jurassic Park','The Wolf of Wall Street'): m[7]=False
    if f['o'] in('The Prestige','The Green Mile','Alien','Trainspotting','Groundhog Day','The Thing','Ex Machina','Black Swan'): m[11]=False
    return sum(1<<k for k,v in enumerate(m) if v)
GEN=[('Acción','Action'),('Animación','Animation'),('Aventura','Adventure'),('Bélica','War'),('Biografía','Biography'),('Ciencia ficción','Sci-Fi'),('Comedia','Comedy'),('Crimen','Crime'),('Deporte','Sport'),('Documental','Documentary'),('Drama','Drama'),('Familia','Family'),('Fantasía','Fantasy'),('Historia','History'),('Misterio','Mystery'),('Musical','Music','Musical'),('Romance','Romance'),('Terror','Horror'),('Thriller','Thriller'),('Western','Western'),('Cine negro','Film-Noir')]
COL={'Hollywood clásico':'c9a45c','Música y escenarios':'e86fb0','Animación':'ffb02e','Fantasía y aventura':'9b7bff','Ciencia ficción':'40bcf4','Acción':'ff8000','Crimen y suspense':'7488a8','Terror':'d8434e','Historia, guerra y western':'a98660','Amor':'ff7a8a','Comedia':'f2d43d','Vidas y dramas':'5fb3a1','Indie':'c6d94a','Documentales':'8fa3b8','Europa':'5a8dee','España y Latinoamérica':'f0653a','Oriente Medio y África':'d99a3d','India':'2fb87a','Asia Oriental':'00c98d'}
POS={'Hollywood clásico':(18,8),'Música y escenarios':(47,4),'Animación':(84,8),'Fantasía y aventura':(84,28),'Ciencia ficción':(88,46),'Acción':(66,40),'Crimen y suspense':(40,44),'Terror':(14,48),'Historia, guerra y western':(18,28),'Amor':(42,20),'Comedia':(60,18),'Vidas y dramas':(38,31),'Indie':(58,56),'Documentales':(8,68),'Europa':(34,68),'España y Latinoamérica':(18,90),'Oriente Medio y África':(50,90),'India':(70,86),'Asia Oriental':(80,66)}
CH,CW=3.0,2.0
conts=list(COL); cz={c:[k for k in n if k[0]==c and n[k]] for c in conts}
sz={c:sum(len(n[k]) for k in cz[c]) for c in conts}
rad={c:math.sqrt(sz[c]*CW*CH/math.pi) for c in conts}
P={c:np.array([POS[c][0]*3.0,POS[c][1]*4.0]) for c in conts}
rng=random.Random(5)
GAP=9
for it in range(4000):
    for a in conts:
        P[a]+= (np.array([150,200])-P[a])*0.0022
        for b in conts:
            if a<b:
                d=P[b]-P[a]; L=np.hypot(*d) or 1; need=(rad[a]+rad[b])*1.02+GAP
                if L<need: s=(need-L)/2*d/L*.5; P[a]-=s; P[b]+=s
def noise(seed):
    r=random.Random(seed); T=[(r.uniform(.02,.13)*r.choice((-1,1)),r.uniform(.02,.13)*r.choice((-1,1)),r.uniform(0,6.3)) for _ in range(7)]
    return lambda x,y: sum(math.sin(a*x+b*y+c) for a,b,c in T)/7
taken={}
for c in sorted(conts,key=lambda c:-sz[c]):
    f=noise(c); R=rad[c]; cx,cy=P[c]; cand=[]
    for i in range(int((cx-R*1.6)/CW),int((cx+R*1.6)/CW)+1):
        for j in range(int((cy-R*1.6)/CH),int((cy+R*1.6)/CH)+1):
            x,y=(i+.5)*CW,(j+.5)*CH; d=math.hypot(x-cx,y-cy)*(1+.42*f(x,y))
            cand.append((d,i,j))
    cand.sort(); got=0
    for d,i,j in cand:
        if got==sz[c]: break
        if any(taken.get((i+u,j+v),c)!=c for u in(-2,-1,0,1,2) for v in(-1,0,1)): continue
        taken[i,j]=c; got+=1
    assert got==sz[c],(c,got,sz[c])
# keep only the main piece: move strays to its edge
def split(cells,zs):
    if len(zs)==1: return [(zs[0],cells)]
    tot=sum(len(n[k]) for k in zs); best=None; s=0
    for k in range(1,len(zs)):
        s+=len(n[zs[k-1]]); q=abs(s/tot-.5)
        if best is None or q<best[0]: best=(q,k,s)
    _,k,s=best; xs=[c[0]*CW for c in cells]; ys=[c[1]*CH for c in cells]; f=noise(zs[0][1])
    ax=(max(xs)-min(xs))>=(max(ys)-min(ys))*1.05
    o=sorted(cells,key=lambda c:(c[0]*CW if ax else c[1]*CH)+4.5*f(c[0]*CW*1.5,c[1]*CH*1.5))
    return split(o[:s],zs[:k])+split(o[s:],zs[k:])
zl=[];films=[]
for ci,c in enumerate(conts):
    cells=[k for k,v in taken.items() if v==c]
    for k,cs in split(cells,cz[c]):
        fs=sorted(n[k],key=lambda f:(f['y'],f['i'])); cols=collections.defaultdict(list)
        for x,y in cs: cols[x].append(y)
        my=sum(y for _,y in cs)/len(cs); mx=sum(x for x,_ in cs)/len(cs); p=0
        for x in sorted(cols):
            ys=sorted(cols[x],key=lambda y:abs(y-my)); part=sorted(fs[p:p+len(ys)],key=lambda f:-f['v']); p+=len(ys)
            for f,y in zip(part,ys): f['x'],f['Y'],f['zi']=x,y,len(zl); films.append(f)
        # label at the inner-most cell
        S=set(cs); 
        zl.append((k[1],ci,round(mx+.5,1),round(my+.5,1),len(cs)))
x0=min(f['x'] for f in films)-4; y0=min(f['Y'] for f in films)-3
for f in films: f['x']-=x0; f['Y']-=y0
zl=[(a,b,round(x-x0,1),round(y-y0,1),k) for a,b,x,y,k in zl]
W=max(f['x'] for f in films)+5; H=max(f['Y'] for f in films)+4
if __name__=='__main__':
    print(len(films),'world',W,H,'aspect',W*CW/(H*CH))
    films.sort(key=lambda f:-f['v'])
    for f in films: f['T1']=title(f); f['mo']=moods(f); f['ge']=sum(1<<k for k,g in enumerate(GEN) if set(g[1:])&set(f['ig']))
    for k,m in enumerate(MOODS):
        l=[f for f in films if f['mo']>>k&1]; print(m,len(l),', '.join(f['T1'] for f in l[:14]))
    print('sin mood',sum(f['mo']==0 for f in films))
    regs=[r[0] for r in REG]
    head=dict(w=W,h=H,moods=MOODS,genres=[g[0] for g in GEN],regions=[r[1] for r in REG],conts=[[c,COL[c]]+[round(float(np.mean([f[q]+.5 for f in films if zl[f['zi']][1]==i])),1) for q in('x','Y')] for i,c in enumerate(conts)],zones=[list(z) for z in zl],date='2026-12')
    plain=lambda t:re.sub('[^a-z0-9]+','-',t.lower()).strip('-')
    line=lambda f:[f['T1'],f['o'] if f['o']!=f['T1'] else '','' if f['lb']==plain(f['o']) else f['lb']]
    txt='\n'.join([json.dumps(head,ensure_ascii=False,separators=(',',':'))]+['\t'.join(re.sub(r'\s+',' ',x) for x in line(f)).rstrip('\t') for f in films]).encode()
    by=collections.defaultdict(list)
    for f in films: by[f['R']].append(f)
    for l in by.values():
        for k,f in enumerate(l): f['known']=round(110*(1-k/len(l)))
    b=struct.pack('>II',len(films),len(txt))+txt
    for fmt,g in (('H',lambda f:f['y']),('H',lambda f:f['m']),('B',lambda f:regs.index(f['R'])),('I',lambda f:f['ge']),('H',lambda f:f['mo']),('H',lambda f:f['x']),('H',lambda f:f['Y']),('B',lambda f:f['zi']),('B',lambda f:f['known'])):
        v=[g(f) for f in films]; size=struct.calcsize(fmt)
        raw=struct.pack('>%d%s'%(len(v),fmt),*v); b+=b''.join(raw[k::size] for k in range(size)) # byte planes: compress better
    g=gzip.compress(b,9,mtime=0); print('raw',len(b),'gz',len(g)); open('../extension/tools/atlas.bin','wb').write(g)
