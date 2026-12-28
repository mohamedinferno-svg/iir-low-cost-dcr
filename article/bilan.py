import pickle,numpy as np
from bancs import B
from algos import plant,W,N
from scipy.stats import mannwhitneyu
R={**pickle.load(open('p1.pkl','rb')),**pickle.load(open('p2.pkl','rb'))};NT='Deb_5_100_1'
M=['PSO+BWO','NSGA-II',NT,'LS+arrondi','Q-NSGA-II','DCR']
BON=eval(open('crit.txt',encoding='utf-8').read().split('\n')[-2])
at=lambda F,l:min(F[F[:,0]<=l,1],default=np.inf)
def hv(F,ms,cr,L):
    s=0;m=1.
    for J,c in F:
        x=max(0,np.log10(J/ms)/L);y=c/cr
        if x<1 and y<m: s+=(1-x)*(m-y);m=y
    return s
if __name__=='__main__':
  for x in B:
    ms=min(f[0][:,0].min() for m in M for f in R[x,m]);h=plant(x)[0];L=min(1,np.log10(.5*np.sum(W*h[:N]**2)/ms));p=np.array([f[0][0] for f in R[x,'PSO+BWO']]);cr=1.1*np.median(p[:,1]);JP,cp=np.median(p,0)
    H={m:np.array([hv(f[0],ms,cr,L) for f in R[x,m]]) for m in M}
    print(f"{x} {B[x][4]} {'[BON]' if x in BON else ''} J*={ms:.3e} PSO J/J* {JP/ms:.2f}")
    for m in M:
        v=[f[0] for f in R[x,m]]
        q=[(np.median(a),np.isfinite(a).sum()) for a in ([at(f,l) for f in v] for l in (1.05*ms,2*ms,1.05*JP))]
        print(f'   {m:12} HV {H[m].mean():.3f}±{H[m].std(ddof=1):.3f} Jmin/J* {np.median([f[0,0] for f in v])/ms:7.2f} |1.05J* {q[0][0]:.0f}({q[0][1]}) |2J* {q[1][0]:.0f}({q[1][1]}) |MSE de PSO {q[2][0]:.0f}({q[2][1]}) p/DCR {mannwhitneyu(H[m],H["DCR"]).pvalue if m!="DCR" and (H[m].std()+H["DCR"].std()>0) else 1:.0e}')
