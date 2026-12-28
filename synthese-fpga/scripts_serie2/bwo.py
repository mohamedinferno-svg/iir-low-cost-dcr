"""Portage exact du calcul de coût MATLAB (iir_filter_IB_FB_ERR_COST) + MSE attendue."""
import numpy as np
from numba import njit
from math import log2,floor,ceil
CAP=20000
@njit(cache=True)
def rnd(x,f): 
    s=2.0**f
    return np.floor(x*s+.5)/s
@njit(cache=True)
def trim(x,f):
    # retire les bits de poids faible nuls
    v=rnd(x,f)
    if v==0: return 0
    while f>0 and rnd(v,f-1)==v: f-=1
    return f
@njit(cache=True)
def zrange(a,b,X):
    la=len(a);lb=len(b);h=np.zeros(la);S=0.;n=0;last=0.
    B=np.zeros(CAP+1)
    while True:
        z=b[n] if n<lb else 0.
        for i in range(la): z+=a[i]*h[i]
        for i in range(la-1,0,-1): h[i]=h[i-1]
        h[0]=z
        S+=abs(z)*X; n+=1; B[n]=S
        if n>=lb and n>60 and np.max(np.abs(h))<1e-13: return S
        if n>1000 and B[n]-B[n-1000]<1: return S
        if n>=CAP or S>1e9: return -1.
@njit(cache=True)
def err(a,b,af,bf,FBsa,FBsb,FBx,FBz,E,w,e,X):
    la=len(a);lb=len(b);c=np.zeros(la);cf=np.zeros(la);q=np.zeros(la)
    B=np.zeros(CAP+1);n=0;sA=0.;g=0.;ex=0.
    while True:
        z=b[n] if n<lb else 0.; zf=bf[n] if n<lb else 0.; A=1. if n==0 else 0.
        for i in range(la): z+=a[i]*c[i]; zf+=af[i]*cf[i]; A+=af[i]*q[i]
        for i in range(la-1,0,-1): c[i]=c[i-1];cf[i]=cf[i-1];q[i]=q[i-1]
        c[0]=z;cf[0]=zf;q[0]=A
        n+=1; sA+=abs(A)
        if n==1:
            ZF=2.**-(FBsb[0]+1)+(2.**-(FBz+1) if FBz<FBsb[0] else 0.)
        else:
            ZF=2.**-(FBz+1)
            for i in range(min(la,n-1)): ZF+=2.**-(FBsa[i]+1)
            for i in range(min(lb,n)): ZF+=2.**-(FBsb[i]+1)
        g+=abs(z-zf)*X; ex+=2.**-(FBx+1)*abs(zf)
        ez=g+ex+abs(sA*ZF)
        if not ez<=E: return ez,sA,g+ex
        B[n]=max(B[n-1],ez)
        if n>w and B[n]-B[n-w]<e: return ez,sA,g+ex
        if n>=CAP: return 1e9,sA,g+ex
@njit(cache=True)
def ib(x): return max(floor(log2(x))+2,1) if x>0 else 1
@njit(cache=True)
def cmul(i,f,j,g): return (i+f)*(j+g)
@njit(cache=True)
def cadd(i,f,j,g): return max(i,j)+min(f,g)
@njit(cache=True)
def alloc(a,b,E,X=100.):
    """a : convention MATLAB (y = Σ b x + Σ a y). Renvoie coût, erreur, FBa,FBb,FBs,FBx,FBz,IBz"""
    la=len(a);lb=len(b);w=150;e=E/1000
    FBa=np.zeros(la,np.int64);FBb=np.zeros(lb,np.int64)
    R=zrange(a,b,X)
    if R<=0: return 1e9,1e9,FBa,FBb,0,0,0,0
    U=int(-log2(E/(R*la+lb*X)))-1
    af=np.zeros(la);bf=np.zeros(lb);sa=np.zeros(la,np.int64);sb=np.zeros(lb,np.int64)
    while True:
        for i in range(la): FBa[i]=0 if abs(a[i])%1==0 else U; af[i]=rnd(a[i],FBa[i]); sa[i]=U
        for i in range(lb): FBb[i]=0 if abs(b[i])%1==0 else U; bf[i]=rnd(b[i],FBb[i]); sb[i]=U
        ez,sA,q=err(a,b,af,bf,sa,sb,U,U,E,w,e,X)
        if ez<=E: break
        U+=1
        if U>45: return 1e9,1e9,FBa,FBb,0,0,0,0
    for i in range(la): FBa[i]=trim(a[i],FBa[i])
    for i in range(lb): FBb[i]=trim(b[i],FBb[i])
    V=ceil(abs(log2((E-q)/(sA*(la+lb+1)))-1))
    sa[:]=V;sb[:]=V
    fx=U;fz=U
    ez=err(a,b,af,bf,sa,sb,fx,fz,E,w,e,X)[0]
    while ez<=E: fz-=1;fx-=1;ez=err(a,b,af,bf,sa,sb,fx,fz,E,w,e,X)[0]
    fz+=1;fx+=1
    ez=err(a,b,af,bf,sa,sb,fx,fz,E,w,e,X)[0]
    while ez<=E: fz-=1;ez=err(a,b,af,bf,sa,sb,fx,fz,E,w,e,X)[0]
    fz+=1
    ez=err(a,b,af,bf,sa,sb,fx,fz,E,w,e,X)[0]
    while ez<=E: fx-=1;ez=err(a,b,af,bf,sa,sb,fx,fz,E,w,e,X)[0]
    fx+=1
    ez=err(a,b,af,bf,sa,sb,fx,fz,E,w,e,X)[0]
    # largeurs entières
    IBx=max(int(log2(X))+2,1); IBz=floor(log2(R))+2
    c=0.
    for i in range(lb):
        c+=cmul(IBx,fx,ib(abs(b[i])),FBb[i])
        if i<lb-1:
            if i<lb-2:
                s=0.
                for k in range(i+1,lb): s+=abs(b[k])*X
                c+=cadd(ib(abs(b[i])*X),V,(floor(log2(s))+2) if s>0 else 1,V)+fx+FBb[i]+V+V
            else: c+=cadd(ib(abs(b[i])*X),V,ib(abs(b[i+1])*X),V)+fx+FBb[i]+V
    for i in range(la):
        c+=cmul(IBz,fz,ib(abs(a[i])),FBa[i])
        if i<la-1:
            if i<la-2:
                s=0.
                for k in range(i+1,la): s+=abs(a[k])*R
                c+=cadd(ib(abs(a[i])*R),V,(int(log2(s))+2) if s>0 else 1,V)+fz+FBa[i]+V+V
            else: c+=cadd(ib(abs(a[i])*R),V,ib(abs(a[i+1])*R),V)+fz+FBa[i]+V
    s1=0.;s2=0.
    for k in range(la): s1+=abs(a[k])*R
    for k in range(lb): s2+=abs(b[k])*X
    c+=cadd((int(log2(s1))+2) if s1>0 else 1,V,(floor(log2(s2))+2) if s2>0 else 1,V)+V+V
    return c,ez,FBa,FBb,V,fx,fz,IBz

@njit(cache=True)
def seq(a,b,af,bf,X):
    la=len(a);lb=len(b);c=np.zeros(la);cf=np.zeros(la);q=np.zeros(la);M=CAP
    G=np.empty(M);C=np.empty(M);S=np.empty(M);g=0.;ex=0.;sA=0.;n=0
    while n<M:
        z=b[n] if n<lb else 0.; zf=bf[n] if n<lb else 0.; A=1. if n==0 else 0.
        for i in range(la): z+=a[i]*c[i]; zf+=af[i]*cf[i]; A+=af[i]*q[i]
        for i in range(la-1,0,-1): c[i]=c[i-1];cf[i]=cf[i-1];q[i]=q[i-1]
        c[0]=z;cf[0]=zf;q[0]=A
        g+=abs(z-zf)*X;ex+=abs(zf);sA+=abs(A);G[n]=g;C[n]=ex;S[n]=sA;n+=1
        if n>lb and np.max(np.abs(c))<1e-13 and np.max(np.abs(cf))<1e-13 and np.max(np.abs(q))<1e-13: break
        if sA>1e8: break
    return G,C,S,n
@njit(cache=True)
def ferr(Q,la,lb,V,fx,fz,E,w,e):
    G,C,S,m=Q;kx=2.**-(fx+1);kz=2.**-(fz+1);kv=2.**-(V+1);prev=0.
    def_n=max(la+1,lb)
    n=1
    # avant n=w+1 : seule la valeur maximale compte (suite croissante)
    n=w+1
    while True:
        i=min(n,m)-1; j=min(n-w,m)-1
        zi=kz+kv*(min(la,n-1)+min(lb,n)); ez=G[i]+kx*C[i]+S[i]*zi
        if ez>E or not ez==ez: return ez,S[i],G[i]+kx*C[i]
        nj=n-w
        zj=(kv+(kz if fz<V else 0.)) if nj==1 else kz+kv*(min(la,nj-1)+min(lb,nj))
        if ez-(G[j]+kx*C[j]+S[j]*zj)<e: return ez,S[i],G[i]+kx*C[i]
        n+=1
        if n>=CAP: return 1e9,S[i],0.
@njit(cache=True)
def falloc(a,b,E,X=100.):
    """a : convention MATLAB (y = Σ b x + Σ a y). Renvoie coût, erreur, FBa,FBb,FBs,FBx,FBz,IBz"""
    la=len(a);lb=len(b);w=150;e=E/1000
    FBa=np.zeros(la,np.int64);FBb=np.zeros(lb,np.int64)
    R=zrange(a,b,X)
    if R<=0: return 1e9,1e9,FBa,FBb,0,0,0,0
    U=int(-log2(E/(R*la+lb*X)))-1
    af=np.zeros(la);bf=np.zeros(lb);sa=np.zeros(la,np.int64);sb=np.zeros(lb,np.int64)
    while True:
        for i in range(la): FBa[i]=0 if abs(a[i])%1==0 else U; af[i]=rnd(a[i],FBa[i]); sa[i]=U
        for i in range(lb): FBb[i]=0 if abs(b[i])%1==0 else U; bf[i]=rnd(b[i],FBb[i]); sb[i]=U
        Q=seq(a,b,af,bf,X); ez,sA,q=ferr(Q,la,lb,U,U,U,E,w,e)
        if ez<=E: break
        U+=1
        if U>45: return 1e9,1e9,FBa,FBb,0,0,0,0
    for i in range(la): FBa[i]=trim(a[i],FBa[i])
    for i in range(lb): FBb[i]=trim(b[i],FBb[i])
    V=ceil(abs(log2((E-q)/(sA*(la+lb+1)))-1))
    sa[:]=V;sb[:]=V
    fx=U;fz=U
    ez=ferr(Q,la,lb,V,fx,fz,E,w,e)[0]
    while ez<=E: fz-=1;fx-=1;ez=ferr(Q,la,lb,V,fx,fz,E,w,e)[0]
    fz+=1;fx+=1
    ez=ferr(Q,la,lb,V,fx,fz,E,w,e)[0]
    while ez<=E: fz-=1;ez=ferr(Q,la,lb,V,fx,fz,E,w,e)[0]
    fz+=1
    ez=ferr(Q,la,lb,V,fx,fz,E,w,e)[0]
    while ez<=E: fx-=1;ez=ferr(Q,la,lb,V,fx,fz,E,w,e)[0]
    fx+=1
    ez=ferr(Q,la,lb,V,fx,fz,E,w,e)[0]
    # largeurs entières
    IBx=max(int(log2(X))+2,1); IBz=floor(log2(R))+2
    if IBx+fx<1 or IBz+fz<1: return 1e9,ez,FBa,FBb,V,fx,fz,IBz   # largeur de signal nulle ou négative : solution invalide
    c=0.
    for i in range(lb):
        c+=cmul(IBx,fx,ib(abs(b[i])),FBb[i])
        if i<lb-1:
            if i<lb-2:
                s=0.
                for k in range(i+1,lb): s+=abs(b[k])*X
                c+=cadd(ib(abs(b[i])*X),V,(floor(log2(s))+2) if s>0 else 1,V)+fx+FBb[i]+V+V
            else: c+=cadd(ib(abs(b[i])*X),V,ib(abs(b[i+1])*X),V)+fx+FBb[i]+V
    for i in range(la):
        c+=cmul(IBz,fz,ib(abs(a[i])),FBa[i])
        if i<la-1:
            if i<la-2:
                s=0.
                for k in range(i+1,la): s+=abs(a[k])*R
                c+=cadd(ib(abs(a[i])*R),V,(int(log2(s))+2) if s>0 else 1,V)+fz+FBa[i]+V+V
            else: c+=cadd(ib(abs(a[i])*R),V,ib(abs(a[i+1])*R),V)+fz+FBa[i]+V
    s1=0.;s2=0.
    for k in range(la): s1+=abs(a[k])*R
    for k in range(lb): s2+=abs(b[k])*X
    c+=cadd((int(log2(s1))+2) if s1>0 else 1,V,(floor(log2(s2))+2) if s2>0 else 1,V)+V+V
    return c,ez,FBa,FBb,V,fx,fz,IBz

