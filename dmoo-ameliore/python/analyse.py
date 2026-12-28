"""Tableau de tous les indicateurs (hypervolume, IGD, tests, économies)."""
import pickle,glob,numpy as np
from scipy.stats import mannwhitneyu,friedmanchisquare
from algos import *
from bwo import falloc
def hv(F,ms,cr,L):
    x=(np.log10(F[:,0])-np.log10(ms))/L;y=F[:,1]/cr           
    ok=(x<1)&(y<1);x=np.maximum(x[ok],0);y=y[ok]
    if len(x)==0:return 0.
    o=np.lexsort((y,x));s=0;m=1.
    for i in o:
        if y[i]<m: s+=(1-x[i])*(m-y[i]);m=y[i]
    return s
def at(F,lim):
    v=F[F[:,0]<=lim,1];return v.min() if len(v) else np.inf
from data import load
R=load()
ALL=['GA+BWO','ABC+BWO','PSO+BWO','PSO+arrondi','LS+arrondi','NSGA-II','DMOO actuel','Q-NSGA-II','sans treillis','sans moindres carrés','sans phase MSE','sans balayage']
rng=np.random.default_rng(1)
def boot(x,n=5000): return np.percentile(np.median(rng.choice(x,(n,len(x))),1),[2.5,97.5])
def ref(ex,E):
    ms=min(f[0][:,0].min() for k,v in R.items() if k[0]==ex for f in v);cr=1.1*np.median([f[0][0,1] for m in METH[:3] for f in R[ex,E,m]])
    h,nb,na=plant(ex);return ms,cr,min(1.,np.log10(.5*np.sum(W*h*h)/ms))
T={}
if __name__=='__main__':
    for ex in PL:
        for E in(.1,.01):
            ms,cr,L=ref(ex,E);U=np.concatenate([f[0] for m in ALL for f in R[ex,E,m]]);P=front(U,U)[0];P=P[P[:,0]<=ms*10**L];Z=np.c_[np.log10(P[:,0]/ms),P[:,1]/cr]
            HV={m:np.array([hv(f[0],ms,cr,L) for f in R[ex,E,m]]) for m in ALL}
            # Holm sur les 11 comparaisons
            pv={m:mannwhitneyu(HV['Q-NSGA-II'],HV[m]) for m in ALL if m!='Q-NSGA-II'}
            o=sorted(pv,key=lambda m:pv[m].pvalue);ph={};c=0
            for i,m in enumerate(o): c=max(c,min(1,pv[m].pvalue*(len(o)-i)));ph[m]=c
            print(ex,E,'J*=%.4e Cref=%.0f L=%.2f'%(ms,cr,L))
            for m in ALL:
                v=R[ex,E,m];mm=np.array([f[0][0,0] for f in v])
                igd=np.mean([np.mean(np.min(np.hypot(Z[:,None,0]-np.log10(f[0][:,0]/ms),Z[:,None,1]-f[0][:,1]/cr),1)) for f in v])
                q=[np.array([at(f[0],k*ms) for f in v]) for k in(1.05,1.5,2)]
                sp=[]
                for f in v:
                    F=f[0][f[0][:,0]<=ms*10**L]
                    if len(F)>2: z=np.c_[np.log10(F[:,0]/ms),F[:,1]/cr];d=np.abs(z[:,None]-z[None]).sum(2);np.fill_diagonal(d,9);sp.append(d.min(1).std(ddof=1))
                nf=np.mean([np.sum(f[0][:,0]<=ms*10**L) for f in v])
                s=[]
                if m!='Q-NSGA-II':
                    for qq,cc in zip(R[ex,E,'Q-NSGA-II'],v):
                        # économie contre CHAQUE solution du front adverse la plus précise dont le coût est minimal
                        k=qq[0][:,0]<=cc[0][0,0]*(1+1e-9)
                        if k.any(): s.append(100*(1-qq[0][k,1].min()/cc[0][0,1]))
                T[ex,E,m]=dict(med=np.median(mm),mean=mm.mean(),sd=mm.std(ddof=1),hv=HV[m].mean(),hvs=HV[m].std(ddof=1),igd=igd,q=[(int(np.isfinite(a).sum()),np.median(a)) for a in q],nf=nf,sp=np.mean(sp) if len(sp)>14 else None,
                    p=ph.get(m),A=pv[m].statistic/900 if m in pv else None,sav=(len(s),np.median(s),*boot(np.array(s))) if s else None,costs=np.array([f[0][0,1] for f in v]))
                t=T[ex,E,m];print(f"  {m:21} med {t['med']:.3e} mean {t['mean']:.2e} sd {t['sd']:.1e} HV {t['hv']:.3f}±{t['hvs']:.3f} IGD {igd:.3f} n {nf:.0f} sp {t['sp']} q {[(a,round(b,0)) for a,b in t['q']]} pH {t['p']} A {t['A']} sav {t['sav'] and np.round(t['sav'],1)}")
    pickle.dump(T,open('T.pkl','wb'))
