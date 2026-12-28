
import pickle,time
from multiprocessing import Pool
from circuits import *;from heuristique import *
from algos import front,select
def lattice_nsga(C,S,bud,seed,P=100):
    """NSGA-II sur réseau (valeur, bits) : mêmes opérateurs que Q-NSGA-II, sans le recalcul de b propre aux filtres RII"""
    g=np.random.default_rng(seed);D=C.D;HF=[];HX=[]
    def ev(x):
        r,J=C.res(x);f=(J,C.cost(x)) if r is not None else (1e9,1e9);HF.append(f);HX.append(x);return f
    X=[];B=[]
    for s in S:
        for k in range(17): X.append(np.floor(s*2.**k+.5)/2.**k);B.append(np.full(D,k))
    while len(X)<P:
        k=2+len(X)%13;b=np.clip(k+g.integers(-1,2,D),1,16);s=S[g.integers(len(S))];X.append(np.floor(s*2.**b+.5)/2.**b);B.append(b)
    X=np.array(X);B=np.array(B);F=np.array([ev(x) for x in X])
    if len(X)>P: o=select(F,P);X,B,F=X[o],B[o],F[o]
    while len(HF)<bud:
        Y=[];Q=[];G=[];old={x.tobytes() for x in X}
        for i in range(P):
            for tr in range(20):
                p=g.integers(0,P,2).min();y=X[p].copy();c=B[p].copy()
                if g.random()<.5: m=g.random(D)<.5;q=g.integers(P);y[m]=X[q][m];c[m]=B[q][m]
                for _ in range(1+(g.random()<.5)+(g.random()<.2)):
                    j=g.integers(D);u=g.random()
                    if u<.35: c[j]=max(0,c[j]-g.integers(1,4));y[j]=np.floor(y[j]*2.**c[j]+.5)/2.**c[j]
                    elif u<.55: c[j]=min(16,c[j]+g.integers(1,3));y[j]+=(g.integers(0,3)-1)*2.**-c[j]
                    elif u<.95: y[j]+=(g.integers(0,2)*2-1)*2.**-c[j]*(1+(g.random()<.2))
                    else: y[j]=np.floor((y[j]+.2*g.standard_normal())*2.**c[j]+.5)/2.**c[j]
                    y[j]=min(2.,max(-2.,y[j]))
                if y.tobytes() not in old: break
            Y.append(y);Q.append(c);G.append(ev(y))
        Z=np.concatenate((X,Y));b=np.concatenate((B,Q));Fz=np.concatenate((F,G));o=select(Fz,P);X,B,F=Z[o],b[o],Fz[o]
    return np.array(HF),np.array(HX)
CI=dict(FIR=FIR,Horner=Horner,Cascade=Cascade)
def one(a):
    k,m,s=a;C=CI[k]();x=C.start(None);J=C.res(x)[1];t=time.time()
    if m=='glouton': F,X,_=glouton(C,x)
    elif m=='arrondi uniforme': X=np.array([np.floor(x*2.**k+.5)/2.**k for k in range(17)]);X=np.array([y for y in X if C.res(y)[0] is not None]);F=np.array([(C.res(y)[1],C.cost(y)) for y in X])
    elif m[:4]=='NSGA':
        S=[x]
        if 'élagage' in m: S+=[y for _,y in elague(C,x,10*J,2000)[0]]
        F,X=lattice_nsga(C,S,20000,s)
    else: F,X,_=optimise(C,[x],20000,compensate=m!='sans compensation')
    return a,front(F,X),time.time()-t
if __name__=='__main__':
    T=[(k,m,s) for k in('Cascade','FIR','Horner') for m,n in(('NSGA-II réseau',8),('NSGA-II réseau + élagage',8),('DCR',1),('sans compensation',1),('glouton',1),('arrondi uniforme',1)) for s in range(n)]
    with Pool(4) as p: r=p.map(one,T,1)
    R={}
    for a,f,t in r: R.setdefault(a[:2],[]).append(f)
    pickle.dump(R,open('r2.pkl','wb'));TT={a[:2]:t for a,f,t in r}
    from tableaux import table
    table(R,TT)
