import glob,numpy as np
from bil import *
R=lire(sorted(glob.glob('donnees/s_*.pkl'))+['r4/s.pkl','r8/s.pkl']);r=[an(R,x) for x in bancs.B]
for rr in(1.05,2):
    a=[q for q in r if np.isfinite(q['c']['Q-NSGA-II',rr]) and np.isfinite(q['c']['DCR',rr])];d=np.array([q['d'][rr] for q in a])
    b=[q for q in r if np.isfinite(q['c']['LS+arrondi',rr]) and np.isfinite(q['c']['DCR',rr])];e=np.array([q['dl'][rr] for q in b])
    print(rr,'DCR/Q n',len(a),'med %.1f min %.1f max %.1f'%(np.median(d),d.min(),d.max()),'<=-10',(d<=-10).sum(),'<=-5',(d<=-5).sum(),'>0',[q['x'] for q in a if q['d'][rr]>0],'| DCR/LS n',len(b),'med %.1f min %.1f max %.1f'%(np.median(e),e.min(),e.max()))
    print('  non atteint : Q',[q['x'] for q in r if not np.isfinite(q['c']['Q-NSGA-II',rr])],'DCR',[q['x'] for q in r if not np.isfinite(q['c']['DCR',rr])])
for n in(4,5,6,7): 
    g=[q for q in r if q['nom'].endswith(f'model {n}')];print('modele',n,len(g),'A',[q['x'] for q in g if q['A']],'B',sum(q['B'] for q in g),'d2 med',round(np.median([q['d'][2] for q in g]),1),'HV gain med',round(np.median([q['H']['DCR']-q['H']['Q-NSGA-II'] for q in g]),3))
from scipy.stats import wilcoxon
print('min dHV',min((q['H']['DCR']-q['H']['Q-NSGA-II'],q['x']) for q in r),wilcoxon([q['H']['DCR']-q['H']['Q-NSGA-II'] for q in r]).pvalue)
