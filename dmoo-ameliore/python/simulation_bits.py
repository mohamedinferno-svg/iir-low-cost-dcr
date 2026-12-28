import pickle,glob,numpy as np,sys
from fx import sim
from bwo import falloc
from algos import PL,W
from data import load
R=load()
r=np.random.default_rng(0)
for (ex,E,m),v in sorted(R.items()):
    if m!='Q-NSGA-II': continue
    nb=PL[ex][2];ms=min(f[0][:,0].min() for k,vv in R.items() if k[0]==ex for f in vv)
    worst=0;ovt=0;n=0;lc=0;neff=[]
    for F,X in v:
        i=np.where(F[:,0]<=1.05*ms)[0]
        if len(i)==0: continue
        i=i[np.argmin(F[i,1])];b=X[i][:nb];a=-X[i][nb:]
        c,ez,Fa,Fb,V,fx_,fz,IBz=falloc(a,b,E)
        # entrées : uniforme ±100, sinus, et pire cas (signe de la réponse impulsionnelle)
        h=np.zeros(3000);
        for k in range(3000): h[k]=(b[k] if k<nb else 0)+sum(a[j]*h[k-1-j] for j in range(min(len(a),k)))
        L=[r.uniform(-100,100,20000),100*np.sin(np.arange(20000)*r.uniform(.05,3)),100*np.sign(h[::-1]+1e-300)]
        for x in L:
            y,yr,ov=sim(x,b,a,Fb,Fa,V,fx_,fz,IBz);worst=max(worst,np.max(np.abs(y-yr)));ovt+=ov
        x=np.r_[r.uniform(-100,100,500),np.zeros(5000)];y,_,_=sim(x,b,a,Fb,Fa,V,fx_,fz,IBz);lc=max(lc,np.max(np.abs(y[-500:])));n+=1
    print(f'{ex} E={E} : {n} filtres, erreur max simulée {worst:.4f} (limite {E}), débordements {ovt}, oscillation résiduelle max {lc:.4f}',flush=True)
