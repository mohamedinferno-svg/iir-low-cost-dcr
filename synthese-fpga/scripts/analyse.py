"""Tableaux : rapport de LUT face au rapport de coût modèle, à précision égale."""
import json,os,pickle,numpy as np
from scipy.stats import spearmanr
o=pickle.load(open('choix.pkl','rb'));ST=['csd','const','prog']
g=lambda i,s:json.load(open(f's/{i}_{s}.json'))['LUT'] if os.path.exists(f's/{i}_{s}.json') else np.nan
D={(d['sys'],d['niv'],d['m']):d for d in o if 'id' in d}
for d in D.values():
    for s in ST: d[s]=g(d['id'],s)
    p=f"s/{d['id']}_ecp5.res";d['F']=json.load(open(p)) if os.path.exists(p) else None
S=[f'B{i}' for i in range(1,16)];MM=['PSO+BWO','NSGA-II','Deb_5_100_1','LS+arrondi','Q-NSGA-II','DCR']
print('LUT après synthèse (csd / const / prog), coût modèle entre parenthèses')
for niv in('PSO','NSGA','fin'):
    print(f'\n== plafond {niv} ==');print('sys '+''.join(f'{m:>28}' for m in MM))
    for x in S: print(f'{x:4}'+''.join(f"{(('%d/%d/%d (%d)'%(D[x,niv,m]['csd'],D[x,niv,m]['const'],D[x,niv,m]['prog'],D[x,niv,m]['cout'])) if np.isfinite(D[x,niv,m]['prog']+D[x,niv,m]['const']) else 'en cours') if (x,niv,m) in D else '-':>28}" for m in MM))
print('\nVariation médiane sur les systèmes (coût modèle | csd | const | prog) ; [systèmes où la méthode est strictement meilleure / égale / moins bonne en LUT csd ; même chose en const]')
for niv in('PSO','NSGA','fin'):
    for a in('DCR','Q-NSGA-II'):
        for b in MM:
            if a==b: continue
            K=[x for x in S if (x,niv,a) in D and (x,niv,b) in D]
            if not K: continue
            r=lambda s,K=K:100*(np.median([D[x,niv,a][s]/D[x,niv,b][s] for x in K])-1)
            c=lambda s:'/'.join(str(sum(np.sign(D[x,niv,a][s]-D[x,niv,b][s])==t for x in K)) for t in(-1,0,1))
            G=[x for x in K if int(x[1:]) in(6,7,11,12,13,14,15)]
            print(f"{niv:4} {a:9} contre {b:11} n={len(K):2} : {r('cout'):+4.0f} % | {r('csd'):+4.0f} % | {r('const'):+4.0f} % | {r('prog'):+4.0f} %  [{c('csd')} ; {c('const')}]"+(f"   ordres 5-8 (n={len(G)}) : {r('cout',G):+4.0f} | {r('csd',G):+4.0f} | {r('const',G):+4.0f} | {r('prog',G):+4.0f}" if G else ''))
from synthese import liste
U=liste()[1];nt=lambda d:sum(len([1 for z in csd(abs(c[2]))])>1 for c in U[d['id']].c)
from gen import csd
for d in D.values(): d['mult']=nt(d)
print('\nMultiplications non triviales (ni 0 ni puissance de 2), donc blocs DSP si on les autorise : médiane des rapports et nombres par système, plafond PSO')
for b in('PSO+BWO','LS+arrondi','Q-NSGA-II'): print('DCR contre',b,[f"{x}:{D[x,'PSO','DCR']['mult']}/{D[x,'PSO',b]['mult']}" for x in S if (x,'PSO',b) in D],f"{100*(np.median([D[x,'PSO','DCR']['mult']/D[x,'PSO',b]['mult'] for x in S if (x,'PSO',b) in D and D[x,'PSO',b]['mult']])-1):+.0f} %")
print('\nCorrélation de rang coût modèle / LUT, circuits distincts :',{s:round(float(spearmanr(*zip(*{d['id']:(d['cout'],d[s]) for d in D.values() if np.isfinite(d[s])}.values())).statistic),3) for s in ST if sum(np.isfinite(d[s]) for d in D.values())>9})
F=[x for x in S if all((x,'PSO',m) in D and D[x,'PSO',m]['F'] for m in('PSO+BWO','LS+arrondi','Q-NSGA-II','DCR'))]
print(f'\nECP5 après placement-routage, csd, plafond PSO ({len(F)} systèmes) : LUT4 / Fmax MHz')
for x in F: print(x,{m:(D[x,'PSO',m]['F']['LUT4'],D[x,'PSO',m]['F']['Fmax']) for m in MM if (x,'PSO',m) in D and D[x,'PSO',m]['F']})
for b in('PSO+BWO','LS+arrondi','Q-NSGA-II'):
    if F: print('DCR contre',b,{k:f"{100*(np.median([D[x,'PSO','DCR']['F'][k]/D[x,'PSO',b]['F'][k] for x in F])-1):+.0f} %" for k in('LUT4','Fmax')})
