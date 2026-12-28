"""Test set : ablation de DCR et référence Skaf-Boyd adaptée (mêmes graines, même phase 1, même budget)."""
import sys,pickle,time
from multiprocessing import Pool
import bancs
from iir import *;from heuristique import *;from filt import keep
def skaf(C,x0,bud,sd,e=0):
    g=np.random.default_rng(sd);J0=C.res(x0)[1];F=[];X=[];R=np.geomspace(1.01,10,20);t=0
    while e<bud:
        lim=R[t%20]*J0;t+=1;x=np.floor(x0*2.**16+.5)/2.**16;ch=True
        while ch and e<bud:
            ch=False
            for i in g.permutation(len(x)):
                for k in range(nbits(x[i])):
                    a=np.floor(x[i]*2.**k)/2.**k;ok=False
                    for v in ((a,a+2.**-k) if x[i]-a<=2.**-k/2 else (a+2.**-k,a)):
                        y=x.copy();y[i]=v;J=C.res(y)[1];e+=1
                        if J<=lim: ok=True;break
                    if ok: x=y;ch=True;break
        J=C.res(x)[1];c=C.cost(x);e+=1
        if c<1e8 and np.isfinite(J): F.append((J,c));X.append(x)
    return front(np.array(F),np.array(X))
def one(a):
    x,m,s=a;C=IIR(x,.1);seed(1000+s);S,_,n=varpro(C.D,C.nb,C.h,W,2000,20)
    if m=='Skaf-Boyd': f=skaf(C,S[0],20000,s,n)
    else: F,X,_=optimise(C,list(S),20000,compensate=m!='sans compensation',prune=m!='sans élagage',e=n);f=front(F,X)
    return a,keep(x,.1,[f])[0]
if __name__=='__main__':
    m=sys.argv[1];R={}
    with Pool(int(sys.argv[2])) as p:
        for a,f in p.imap_unordered(one,[(x,m,s) for x in list(bancs.B)[::-1] for s in range(30)],1): R.setdefault(a[0],{})[a[2]]=f
    pickle.dump({(k,m):[v[s] for s in range(30)] for k,v in R.items()},open(f'p3_{m[-4:]}.pkl','wb'));print('fini',m)
