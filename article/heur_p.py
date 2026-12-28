"""Descente compensée sur réseau (sans population, croisement ni tri NSGA-II).
Le circuit n'est vu qu'à travers trois fonctions :
  res(c) -> (résidu r, J=||r||^2) ; res renvoie (None, inf) si c est irrecevable (instable...)
  jac(c) -> dr/dc                 ; facturé D évaluations
  cost(c) -> coût matériel des coefficients exactement représentés
"""
import numpy as np
from numba import njit
FM=16;NS=20;BB=3;TOL=1e-4
@njit(cache=True)
def nbits(v):
    for f in range(FM+1):
        if np.floor(v*2.**f+.5)/2.**f==v: return f
    return FM
@njit(cache=True)
def inv(H,g):
    D=len(g);A=H.copy()
    for i in range(D): A[i,i]=A[i,i]*(1+1e-10)+1e-14
    P=np.linalg.inv(A);return P,-P@g
@njit(cache=True)
def comp(P0,u0,i0,v0,x,f,lo,hi):
    """Compensation : d[i0]=v0 imposé (i0=-1 : aucun) ; chaque autre coefficient est arrondi à son tour sur sa grille 2^-f
    au minimum conditionnel du modèle quadratique J + g'd + d'Hd/2, le plus coûteux à arrondir d'abord.
    P (inverse du hessien des coefficients libres) et u (leur optimum) sont mis à jour en O(D^2)."""
    D=len(u0);P=P0.copy();u=u0.copy();d=np.zeros(D);fr=np.ones(D,np.bool_);b=i0;v=v0
    for _ in range(D+1):
        if b>=0:
            d[b]=v;fr[b]=False;pb=P[b,b];t=(v-u[b])/pb
            for p in range(D):
                if fr[p]: u[p]+=P[p,b]*t
            for p in range(D):
                if fr[p]:
                    w=P[p,b]/pb
                    for q in range(D):
                        if fr[q]: P[p,q]-=w*P[b,q]
        b=-1;m=-1.
        for p in range(D):
            if fr[p]:
                s=4.**-f[p]/abs(P[p,p])
                if s>m: m=s;b=p
        if b<0: break
        w=2.**f[b];v=min(hi,max(lo,np.floor((x[b]+u[b])*w+.5)/w))-x[b]
    return d
@njit(cache=True)
def moves(H,g,J,x,f,Jmax,lo,hi,compensate):
    """Tous les mouvements : (a) coefficient i ramené à k<f_i bits, (b) i déplacé d'un pas,
    (c) i affiné d'un bit, (d) bits retirés à i et un bit rendu au coefficient j le plus utile."""
    D=len(x);out=[];P,u=inv(H,g)
    for i in range(D):
        vals=[]
        for k in range(f[i]):
            a=np.floor(x[i]*2.**k)/2.**k;vals.append((a,k));vals.append((a+2.**-k,k))
        for k in (f[i],f[i]+1):
            if k<=FM: vals.append((x[i]+2.**-k,k));vals.append((x[i]-2.**-k,k))
        for v,k in vals:
            if v<lo or v>hi: continue
            for mode in range(3 if compensate else 1):
                d=np.zeros(D);d[i]=v-x[i]
                if mode==1:
                    d=comp(P,u,i,v-x[i],x,f,lo,hi)
                elif mode==2:
                    if k>=f[i]: continue
                    best=np.inf;bd=d
                    for j in range(D):
                        if j==i or f[j]>=FM: continue
                        f2=f.copy();f2[j]+=1;e=comp(P,u,i,v-x[i],x,f2,lo,hi);q=g@e+.5*(e@(H@e))
                        if q<best: best=q;bd=e
                    d=bd
                p=J+g@d+.5*(d@(H@d))
                if p<=Jmax: out.append((p,x+d))
    return out
def lm(C,x,act,itm=15):
    """réajustement continu (Levenberg-Marquardt) des seuls coefficients actifs"""
    r,J=C.res(x);e=1;lam=1e-3;I=np.where(act)[0]
    if r is None: return x,np.inf,e
    for _ in range(itm):
        A=C.jac(x)[:,I];e+=len(I);G=A.T@A;g=A.T@r;J0=J;ok=False
        for _ in range(5):
            y=x.copy();y[I]=np.clip(x[I]-np.linalg.solve(G+lam*np.diag(np.diag(G)+1e-12),g),C.lo,C.hi);q,Jy=C.res(y);e+=1
            if q is not None and Jy<J: x,r,J=y,q,Jy;lam=max(lam/10,1e-10);ok=True;break
            lam*=10
        if not ok or J0-J<TOL*J0: break
    return x,J,e
def elague(C,x,Jm,bud,B=None):
    """Suppression de coefficients un à un : les B de plus faible saillance c_i^2/[H^-1]_ii sont essayés,
    les autres sont réajustés, le meilleur est gardé. Fournit des départs dont certains coefficients sont nuls."""
    B=B or BB;act=np.ones(len(x),bool);out=[];e=0
    while act.sum()>1 and e<bud:
        I=np.where(act)[0];A=C.jac(x)[:,I];e+=len(I);P=np.linalg.inv(A.T@A+1e-12*np.eye(len(I)));o=np.argsort(x[I]**2/np.abs(np.diag(P)))[:B];b=None
        for i in I[o]:
            t=act.copy();t[i]=False;y=x.copy();y[i]=0.
            if C.res(y)[0] is None: e+=1;continue
            y,J,n=lm(C,y,t);e+=n
            if J<=Jm: out.append((J,y))
            if b is None or J<b[0]: b=(J,y,t)
        if b is None or b[0]>Jm: break
        x,act=b[1],b[2]
    return out,e
def optimise(C,starts,bud,rho=10.,compensate=True,K=10,e=0,prune=True):
    """starts : optima continus. Renvoie F (J, coût), X : toutes les solutions évaluées."""
    seen={};F=[];X=[];lo,hi=C.lo,C.hi
    J0=[C.res(s)[1] for s in starts];o=np.argsort(J0);Jm=rho*J0[o[0]];keep=[]
    for i in o:
        if J0[i]<=Jm and all(np.max(np.abs(starts[i]-s))>1e-3 for s in keep): keep.append(starts[i])
    e+=len(starts);keep=keep[:K]
    if prune:
        extra,n=elague(C,keep[0],Jm,bud//10);e+=n;keep+=[y for _,y in extra]
    def ev(x):
        nonlocal e
        k=x.tobytes()
        if k in seen or e>=bud: return
        seen[k]=1;r,J=C.res(x);e+=1
        if r is None: return
        c=C.cost(x)
        if c<1e8: F.append((J,c));X.append(x)
    D=len(starts[0])
    for s in keep:                               # amorçage : même nombre de bits partout, avec compensation
        r,J=C.res(s);A=C.jac(s);e+=D;H=2*A.T@A;g=2*A.T@r;P,u=inv(H,g)
        for k in range(FM+1):
            fk=np.full(D,k);ev(np.clip(np.floor(s*2.**k+.5)/2.**k,lo,hi)+0.)
            if compensate:
                ev(s+comp(P,u,-1,0.,s,np.where(s==0,0,fk),lo,hi)+0.) 
    done=set();ns=NS;cnt=np.zeros(ns)
    while e<bud:
        A=np.array(F);Jb=A[:,0].min();oo=np.lexsort((A[:,1],A[:,0]));m=np.minimum.accumulate(A[oo,1])
        ex=np.empty(len(A));ex[oo]=A[oo,1]/m-1;ex[A[:,0]>rho*Jb]=np.inf
        if done: ex[list(done)]=np.inf
        b=ex.min()
        if not np.isfinite(b): break
        I=np.where(ex<=b+1e-12)[0];sec=np.minimum(ns-1,(np.log(A[I,0]/Jb)/np.log(rho)*ns).astype(int))
        j=I[np.lexsort((A[I,1],cnt[sec]))[0]]       # le moins loin du front, puis zone du front la moins explorée
        cnt[min(ns-1,int(np.log(A[j,0]/Jb)/np.log(rho)*ns))]+=1;done.add(j)
        x=X[j];r,J=C.res(x);Q=C.jac(x);e+=D
        f=np.array([nbits(v) for v in x])
        for p,y in sorted(moves(2*Q.T@Q,2*Q.T@r,J,x,f,rho*Jb,lo,hi,compensate),key=lambda t:t[0]): ev(y+0.)
    return np.array(F),np.array(X),e
def glouton(C,x0,rho=10.,f0=14):
    """Référence classique : retirer un bit à la fois là où (hausse de J)/(coût gagné) est minimal, sans compensation."""
    D=len(x0);f=np.full(D,f0);x=np.floor(x0*2.**f+.5)/2.**f;J=C.res(x)[1];c=C.cost(x);F=[(J,c)];X=[x];e=1;J0=J
    while True:
        b=None
        for i in range(D):
            if f[i]==0: continue
            k=f[i]-1;y=x.copy();y[i]=np.floor(x0[i]*2.**k+.5)/2.**k;r,Jy=C.res(y);e+=1
            if r is None: continue
            cy=C.cost(y);F.append((Jy,cy));X.append(y);s=(Jy-J)/max(c-cy,1e-3) if Jy>J else (Jy-J)
            if b is None or s<b[0]: b=(s,i,y,Jy,cy)
        if b is None or b[3]>rho*J0*3: break
        x,J,c=b[2:];f[b[1]]-=1
    return np.array(F),np.array(X),e
