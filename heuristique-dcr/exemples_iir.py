import pickle,sys
from multiprocessing import Pool
from iir import *;from heuristique import *
from filt import keep
def one(a):
    ex,E,m,s=a;C=IIR(ex,E);seed(1000+s)
    S,_,n=varpro(C.D,C.nb,C.h,W,2000,20)
    if m=='glouton': F,X,e=glouton(C,S[0])
    else: F,X,e=optimise(C,list(S),20000,compensate=m!='sans compensation',prune=m!='sans élagage',e=n)
    return a,front(F,X),e
if __name__=='__main__':
    ns=int(sys.argv[1]);s0=int(sys.argv[2]) if len(sys.argv)>2 else 0;T=[(x,E,m,s) for x in ('Ex4','Ex2','Ex3','Ex1') for E in(.1,.01) for m in('DCR','sans compensation','glouton','sans élagage') for s in range(s0,s0+ns)]
    with Pool(4) as p: r=p.map(one,T,1)
    R={}
    for a,f,e in r: R.setdefault(a[:3],[]).append(f);
    print({(a[0],a[2]):e for a,f,e in r})
    for k in R: R[k]=keep(k[0],k[1],R[k])
    pickle.dump(R,open('r1.pkl','wb'))
