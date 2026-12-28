import pickle,sys,os,numpy as np;Q=os.path.abspath('../dmoo-ameliore/python')
from tableaux import table
r1=pickle.load(open('r1.pkl','rb'));rb=pickle.load(open('rb.pkl','rb'));r2=pickle.load(open('r2.pkl','rb'));sc,si=pickle.load(open('rs.pkl','rb'))
r2.update(sc);r1.update(si);table(r2)
sys.path.append(Q);os.chdir(Q);from analyse import ref,hv,at,R;from filt import keep;from scipy.stats import mannwhitneyu
S=pickle.load(open('sens.pkl','rb'))
q=lambda v,ms:' '.join(f'{k}:{np.median([at(f[0],k*ms) for f in v]):.0f}({sum(np.isfinite(at(f[0],k*ms)) for f in v)})' for k in(1.05,1.5,2))
for ex in('Ex1','Ex2','Ex3','Ex4'):
  for E in(.1,.01):
    ms,cr,L=ref(ex,E);ms=min(ms,*[f[0][:,0].min() for k,v in r1.items() if k[0]==ex for f in v]);print(ex,E)
    V=[('Q-NSGA-II',R[ex,E,'Q-NSGA-II']),('LS+arrondi',R[ex,E,'LS+arrondi'])]+[(k[2],v) for k,v in r1.items() if k[:2]==(ex,E)]
    H={n:np.array([hv(f[0],ms,cr,L) for f in v]) for n,v in V}
    for n,v in V: print(f'  {n:18} HV {H[n].mean():.4f}±{H[n].std(ddof=1):.4f} p={mannwhitneyu(H[n],H["DCR"]).pvalue:.0e} {q(v,ms)}')
  a=keep(ex,.1,S[ex,'budget=5000']);ms,cr,L=ref(ex,.1)
  for n,v in(('Q-NSGA-II 5000',a),('DCR 5000',rb[ex,5000])): h=[hv(f[0],ms,cr,L) for f in v];print(f'  {n:18} HV {np.mean(h):.4f}±{np.std(h):.4f} {q(v,ms)}')
