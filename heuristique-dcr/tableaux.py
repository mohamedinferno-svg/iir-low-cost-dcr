import numpy as np
from circuits import *
CI=dict(FIR=FIR,Horner=Horner,Cascade=Cascade)
def hv(F,ms,cr):
    s=0;m=1.
    for J,c in F:
        x=max(0,np.log10(J/ms));y=c/cr
        if x<1 and y<m: s+=(1-x)*(m-y);m=y
    return s
at=lambda F,l:min(F[F[:,0]<=l,1],default=np.inf)
def table(R,TT={}):
    for k in CI:
        C=CI[k]();x=C.start(None);ms=min(f[0][:,0].min() for q,v in R.items() if q[0]==k for f in v);cr=C.cost(np.floor(x*2.**14+.5)/2.**14)
        print(C.nom,'J*=%.3e'%ms,'Cref=%.0f'%cr)
        for q,v in R.items():
            if q[0]==k: h=[hv(f[0],ms,cr) for f in v];print(f'   {q[1]:26} HV {np.mean(h):.4f} [{min(h):.4f}-{max(h):.4f}]',*[f'{r}:{np.median([at(f[0],r*ms) for f in v]):.0f}' for r in(1.05,1.5,2,5)],'%.0fs'%TT.get(q,0))
