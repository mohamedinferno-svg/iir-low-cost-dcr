"""Algorithme de Brglez (IEEE Trans. CAS 25(12), 1978), lu en entier, transpose a notre probleme.
Fidele : grille 2^-f commune ; variables par paires ; jusqu'a 16 points de grille autour de l'optimum continu courant ;
regle 1 (points classes par erreur) ; critere 1 (variable d'erreur moyenne maximale sur ses 4 meilleurs points en premier) ;
NF points gardes, reoptimisation continue des autres variables pour chacun, meilleur garde ; enumeration finale des points gardes.
Transpose : critere J (MSE) au lieu du gabarit de frequence ; paires de coefficients voisins de la forme directe au lieu des
paires d'une section d'ordre 2 ; f balaye de 0 a 16 pour obtenir un front (Brglez rend un seul filtre).
En sa faveur : toute solution entierement discrete rencontree est aussi chiffree en cout."""
import sys,pickle,time,itertools
from multiprocessing import Pool
import bancs
EE=float(sys.argv[4])
from iir import *;from heuristique import *;from filt import keep
def groupes(nb,D,t):
    return [list(range(i,min(i+t,m))) for l,m in((0,nb),(nb,D)) for i in range(l,m,t)]
def one(a):
    k,s,bud=a;C=IIR(k,EE);seed(1000+s);rg=np.random.default_rng(s);D=C.D
    S,_,e=varpro(D,C.nb,C.h,W,2000,20);S=sorted(S,key=lambda z:C.res(z)[1]);J0=C.res(S[0])[1];S=[z for z in S if C.res(z)[1]<=10*J0]
    F=[];X=[];vu=set()
    def ev(y,J):
        b=(y+0.).tobytes()
        if b in vu: return
        vu.add(b);c=C.cost(y+0.)
        if c<1e8: F.append((J,c));X.append(y+0.)
    ev(S[0],J0)
    def grille(x,g,f):
        nonlocal e
        w=2.**f;o=[]
        for d in itertools.product(*[(np.floor(x[i]*w)+np.arange(-1,3))/w for i in g]):
            if min(d)<C.lo or max(d)>C.hi: continue
            y=x.copy();y[g]=d;r,J=C.res(y);e+=1
            if r is not None: o.append((J,d))
        o.sort(key=lambda t:t[0]);return o[:16]
    pas=[(2,1),(1,1),(2,3),(1,3)]
    n=0
    while e<bud:
        t,NF=pas[n%4];x0=S[0] if n<4 else S[rg.integers(len(S))];n+=1
        for f in range(17):
            if e>=bud: break
            x=x0.copy();act=np.ones(D,bool);G=groupes(C.nb,D,t);gard=[]
            while G and e<bud:
                Q=[grille(x,g,f) for g in G]
                if any(not q for q in Q): break
                i=max(range(len(G)),key=lambda i:np.mean([q[0] for q in Q[i][:4]]));g=G.pop(i);act[g]=False;pts=Q[i][:NF];b=None
                if not G:
                    for J,d in Q[i]: y=x.copy();y[g]=d;ev(y,J)
                    b=(pts[0][0],None);x[g]=pts[0][1]
                else:
                    for J,d in pts:
                        y=x.copy();y[g]=d;y,J,m=lm(C,y,act,3);e+=m
                        if b is None or J<b[0]: b=(J,y)
                    x=b[1]
                gard.append((g,[p[1] for p in pts]))
            else:
                if G or e>=bud: break
                if NF>1:                      # enumeration finale, au plus 81 combinaisons (son exemple 1)
                    for co in itertools.islice(itertools.product(*[p for _,p in gard[::-1]]),81):
                        if e>=bud: break
                        y=x.copy()
                        for (g,_),d in zip(gard[::-1],co): y[g]=d
                        r,J=C.res(y);e+=1
                        if r is not None: ev(y,J)
    return a[:2],front(np.array(F),np.array(X)),n
if __name__=='__main__':
    ks=['Ex1','Ex2','Ex3','Ex4'];R={};ns=int(sys.argv[1]);bud=int(sys.argv[2]);P={}
    with Pool(4) as p:
        for a,f,n in p.imap_unordered(one,[(k,s,bud) for k in ks for s in range(ns)],1): R.setdefault(a[0],{})[a[1]]=f;P.setdefault(a[0],[]).append(n)
    print({k:np.median(v) for k,v in P.items()})
    pickle.dump({k:keep(k,EE,[v[s] for s in range(ns)]) for k,v in R.items()},open(sys.argv[3],'wb'))
