import pickle,numpy as np
from algos import PL
from analyse import ref,hv,at
from scipy.stats import mannwhitneyu
from filt import keep
from job import CF
S=pickle.load(open('sens.pkl','rb'));o=''
NM={'reference':'Reference setting','P=50':'Population $M=50$','P=200':'Population $M=200$','phase1=5%':'Phase 1: 5\\,\\% of budget','phase1=20%':'Phase 1: 20\\,\\%','phase1=40%':'Phase 1: 40\\,\\%','refit=0':'Refit probability 0','refit=0.2':'Refit probability 0.2','refit=0.8':'Refit probability 0.8','drop=0.15':'Bit removal probability 0.15','drop=0.55':'Bit removal probability 0.55','budget=5000':'Budget $T=5\\,000$','budget=10000':'Budget $T=10\\,000$','budget=40000':'Budget $T=40\\,000$'}
H={}
for n,_ in CF:
    o+=NM[n];p=n
    for ex in PL:
        ms,cr,L=ref(ex,.1);v=keep(ex,.1,S[ex,n]);h=H[ex,n]=np.array([hv(f[0],ms,cr,L) for f in v]);q=np.array([at(f[0],1.05*ms) for f in v]);k=np.isfinite(q).sum()
        o+=f' & {h.mean():.3f} & {np.median(q):.0f}'+('' if k==30 else f' ({k})');p+=f' | {h.mean():.4f}±{h.std():.3f} {np.median(q):.0f} ({k}) p={mannwhitneyu(h,H[ex,"reference"]).pvalue:.1e}'
    o+=' \\\\\n';print(p)
    if n in('reference','P=200','phase1=40%','refit=0.8','drop=0.55'): o+='\\midrule\n'
open('sens.tex','w').write(o)
