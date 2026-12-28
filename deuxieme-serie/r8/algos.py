"""Toutes les méthodes utilisent la même MSE attendue, le même coût et le même nombre d'évaluations.
Génome : [b0..bP, a1..aQ], convention A(z)=1+Σ a_j z^-j."""
import numpy as np
from numba import njit
from bwo import falloc,rnd
N=100;SIG2=.25
W=SIG2*(N-np.arange(N))/N           # poids exacts de E[MSE] pour un bruit blanc sigma=0,5 et 100 échantillons
PL={'Ex1':([-.3,.4,-.5],[1,-1.2,.5,-.1],2,2),
    'Ex2':([1,0,-.4,0,-.65,0,.26],[1,0,-.77,0,-.8498,0,.6486],5,4),
    'Ex3':([1,-.9,.81,-.729],[1,.04,.2775,-.2101,.14],3,3),      # littérature (Springer 10.1186/s43067-023-00102-4)
    'Ex4':([1,0,-.4,0,-.65,0,.26],[1,0,-.77,0,-.8498,0,.6486],6,5)} # tel qu'imprimé (ordre 6)
BR={}   # systèmes identifiés à l'ordre exact : bruit de mesure de RSB 40 dB
def plant(ex):
    from scipy.signal import lfilter
    B,A,nb,na=PL[ex];d=np.zeros(N);d[0]=1;h=lfilter(B,A,d)
    return np.r_[h,1e-4*np.sum(W*h*h) if ex in BR else 0.],nb,na
@njit(cache=True)
def stable(a,m=.999):
    c=a.copy();n=len(c)
    for i in range(n-1,-1,-1):
        k=c[i]
        if abs(k)>=m: return False
        d=1-k*k
        t=c[:i].copy()
        for j in range(i): c[j]=(t[j]-k*t[i-1-j])/d
    return True
@njit(cache=True)
def k2a(k):
    a=np.zeros(len(k))
    for i in range(len(k)):
        t=a[:i].copy()
        for j in range(i): a[j]=t[j]+k[i]*t[i-1-j]
        a[i]=k[i]
    return a
@njit(cache=True)
def mse(x,nb,h,W):
    s=h[N];na=len(x)-nb;y=np.zeros(N)
    for n in range(N):
        z=x[n] if n<nb else 0.
        for j in range(min(na,n)): z-=x[nb+j]*y[n-1-j]
        y[n]=z;s+=W[n]*(h[n]-z)**2
        if s>1e6: return 1e6
    return s
@njit(cache=True)
def fitb(a,nb,h,W):
    """b optimal (moindres carrés) pour a fixé"""
    na=len(a);g=np.zeros(N)
    for n in range(N):
        z=1. if n==0 else 0.
        for j in range(min(na,n)): z-=a[j]*g[n-1-j]
        g[n]=z
    M=np.zeros((nb,nb));v=np.zeros(nb)
    for i in range(nb):
        for n in range(i,N): v[i]+=W[n]*g[n-i]*h[n]
        for j in range(i,nb):
            t=0.
            for n in range(j,N): t+=W[n]*g[n-i]*g[n-j]
            M[i,j]=t;M[j,i]=t
        M[i,i]+=1e-12
    b=np.linalg.solve(M,v)
    return np.minimum(np.maximum(b,-8.),8.)
@njit(cache=True)
def cost(x,nb,E): return falloc(-x[nb:],x[:nb],E)[0]
@njit(cache=True)
def seed(s): np.random.seed(s)
@njit(cache=True)
def rstab(D,nb):
    while True:
        x=np.random.uniform(-2,2,D)
        if stable(x[nb:]): return x
# ---------- mono-objectif ----------
@njit(cache=True)
def pso(D,nb,h,W,bud,H):
    P=100;X=np.empty((P,D));V=np.zeros((P,D));B=np.empty((P,D));f=np.empty(P);e=0
    for i in range(P): X[i]=rstab(D,nb);B[i]=X[i];f[i]=mse(X[i],nb,h,W);H[e]=B[np.argmin(f[:i+1])];e+=1
    w=1.;T=bud//P;w0=.9
    for t in range(1,T):
        g=np.argmin(f);w=w0-(w0-.4)*t/T
        for i in range(P):
            for d in range(D):
                V[i,d]=w*V[i,d]+1.5*np.random.random()*(B[i,d]-X[i,d])+2*np.random.random()*(B[g,d]-X[i,d])
                X[i,d]=min(8.,max(-8.,X[i,d]+V[i,d]))
            v=mse(X[i],nb,h,W) if stable(X[i,nb:]) else 1e9
            if v<f[i]: f[i]=v;B[i]=X[i]
            e+=1
    g=np.argmin(f);return B[g].copy(),f[g]
@njit(cache=True)
def ga(D,nb,h,W,bud):
    P=100;X=np.empty((P,D));f=np.empty(P)
    for i in range(P): X[i]=rstab(D,nb);f[i]=mse(X[i],nb,h,W)
    for t in range(1,bud//P):
        Y=np.empty((P,D));g=np.empty(P)
        for i in range(P):
            while True:
                a,b,c,d=np.random.randint(0,P,4);p=a if f[a]<f[b] else b;q=c if f[c]<f[d] else d
                y=X[p].copy();k=np.random.randint(1,D);y[k:]=X[q,k:]
                for j in range(D):
                    if np.random.random()<.1: y[j]=min(8.,max(-8.,y[j]+.2*np.random.standard_normal()))
                if stable(y[nb:]): break
            Y[i]=y;g[i]=mse(y,nb,h,W)
        Z=np.concatenate((X,Y));fz=np.concatenate((f,g));o=np.argsort(fz)[:P];X=Z[o];f=fz[o]
    return X[0].copy(),f[0]
@njit(cache=True)
def abc(D,nb,h,W,bud):
    P=50;X=np.empty((P,D));f=np.empty(P);tr=np.zeros(P)
    for i in range(P): X[i]=rstab(D,nb);f[i]=mse(X[i],nb,h,W)
    e=P;bx=X[np.argmin(f)].copy();bf=f.min()
    while e<bud:
        q=1/(1+f);q=np.cumsum(q/q.sum())
        for i in range(2*P):
            s=i if i<P else min(P-1,np.searchsorted(q,np.random.random()))
            k=np.random.randint(0,P);d=np.random.randint(0,D);y=X[s].copy()
            y[d]=min(8.,max(-8.,y[d]+np.random.uniform(-1,1)*(y[d]-X[k,d])));e+=1
            v=mse(y,nb,h,W) if stable(y[nb:]) else 1e9
            if v<f[s]: X[s]=y;f[s]=v;tr[s]=0
            else: tr[s]+=1
        i=np.argmin(f)
        if f[i]<bf: bf=f[i];bx=X[i].copy()
        i=np.argmax(tr)
        if tr[i]>40: X[i]=rstab(D,nb);f[i]=mse(X[i],nb,h,W);tr[i]=0;e+=1
    return bx,bf
# ---------- outils NSGA-II ----------
@njit(cache=True)
def select(F,P):
    """rang de non-domination + distance d'encombrement ; renvoie P indices triés"""
    n=len(F);o=np.argsort(F[:,1],kind='mergesort');o=o[np.argsort(F[o,0],kind='mergesort')]
    left=np.ones(n,np.bool_);out=np.empty(P,np.int64);k=0
    while k<P:
        fr=[];m=np.inf
        for i in o:
            if left[i] and F[i,1]<m: m=F[i,1];fr.append(i)
        if len(fr)==0: break
        fr=np.array(fr);left[fr]=False;L=len(fr)
        if k+L>P:
            d=np.full(L,np.inf);r0=np.log(F[fr[-1],0]/F[fr[0],0])+1e-300;r1=F[fr[0],1]-F[fr[-1],1]+1e-300
            for j in range(1,L-1): d[j]=np.log(F[fr[j+1],0]/F[fr[j-1],0])/r0+(F[fr[j-1],1]-F[fr[j+1],1])/r1
            fr=fr[np.argsort(-d)][:P-k]
        out[k:k+len(fr)]=fr;k+=len(fr)
    return out
@njit(cache=True)
def select_roi(F,P,rho):
    """règle de Deb : les solutions de MSE <= rho x meilleure MSE d'abord, puis les autres par MSE croissante"""
    if rho<=0: return select(F,P)
    lim=rho*F[:,0].min();ok=np.where(F[:,0]<=lim)[0]
    if len(ok)>=P: return ok[select(F[ok],P)]
    ko=np.where(F[:,0]>lim)[0];ko=ko[np.argsort(F[ko,0])][:P-len(ok)]
    return np.concatenate((ok[select(F[ok],len(ok))] if len(ok)>1 else ok,ko))
@njit(cache=True)
def nsga(D,nb,h,W,E,bud,X0,HF,HX,e):
    """NSGA-II du dossier : croisement 1 point pc=.9, mutation gaussienne pm=.5, ms=.05*(xmax-xmin)"""
    P=len(X0);X=X0.copy();F=np.empty((P,2))
    for i in range(P): F[i,0]=mse(X[i],nb,h,W);F[i,1]=cost(X[i],nb,E);HF[e]=F[i];HX[e]=X[i];e+=1
    while e<bud:
        Y=np.empty((P,D));G=np.empty((P,2))
        for i in range(P):
            while True:
                y=X[i].copy()
                if np.random.random()<.9: k=np.random.randint(1,D+1);y[k:]=X[np.random.randint(0,P),k:]
                for j in range(D):
                    if np.random.random()<.5: y[j]=min(8.,max(-8.,y[j]+.2*np.random.standard_normal()))
                if stable(y[nb:]): break
            Y[i]=y
            if e<bud: G[i,0]=mse(y,nb,h,W);G[i,1]=cost(y,nb,E);HF[e]=G[i];HX[e]=y;e+=1
            else: G[i]=1e9
        Z=np.concatenate((X,Y));Fz=np.concatenate((F,G));o=select(Fz,P);X=Z[o];F=Fz[o]
    return e
@njit(cache=True)
def nsga_deb(D,nb,h,W,E,bud,X0,HF,HX,e,ec,em,pm):
    """NSGA-II standard (Deb 2002) : tournoi binaire, SBX pc=.9, mutation polynomiale, bornes [-2,2], rejet des filtres instables"""
    P=len(X0);X=X0.copy();F=np.empty((P,2));L=16.
    for i in range(P): F[i,0]=mse(X[i],nb,h,W);F[i,1]=cost(X[i],nb,E);HF[e]=F[i];HX[e]=X[i];e+=1
    o=select(F,P);X=X[o];F=F[o]                       # triés par rang puis encombrement
    while e<bud:
        Y=np.empty((P,D));G=np.empty((P,2))
        for i in range(P):
            while True:
                p=min(np.random.randint(0,P),np.random.randint(0,P));q=min(np.random.randint(0,P),np.random.randint(0,P));y=X[p].copy()
                if np.random.random()<.9:
                    for j in range(D):
                        if np.random.random()<.5:
                            u=np.random.random();be=(2*u)**(1/(ec+1)) if u<.5 else (1/(2*(1-u)))**(1/(ec+1))
                            if np.random.random()<.5: be=-be
                            y[j]=.5*((1+be)*X[p,j]+(1-be)*X[q,j])
                for j in range(D):
                    if np.random.random()<pm:
                        u=np.random.random();de=(2*u)**(1/(em+1))-1 if u<.5 else 1-(2*(1-u))**(1/(em+1));y[j]+=de*L
                    y[j]=min(8.,max(-8.,y[j]))
                if stable(y[nb:]): break
            Y[i]=y
            if e<bud: G[i,0]=mse(y,nb,h,W);G[i,1]=cost(y,nb,E);HF[e]=G[i];HX[e]=y;e+=1
            else: G[i]=1e9
        Z=np.concatenate((X,Y));Fz=np.concatenate((F,G));o=select(Fz,P);X=Z[o];F=Fz[o]
    return e
@njit(cache=True)
def seeded(x,D,nb,P):
    """initialisation actuelle : moitié aléatoire, moitié copies bruitées (awgn 50-100 dB)"""
    X=np.empty((P,D))
    for i in range(P):
        if i<P//2: X[i]=rstab(D,nb)
        else:
            while True:
                s=10**(-(50+50*np.random.random())/20)
                X[i]=x+s*np.random.standard_normal(D)
                if stable(X[i,nb:]): break
    return X
# ---------- version améliorée ----------
@njit(cache=True)
def resid(t,nb,h,W):
    a=k2a(.98*np.tanh(t));b=fitb(a,nb,h,W);na=len(a);y=np.zeros(N);r=np.empty(N)
    for n in range(N):
        z=b[n] if n<nb else 0.
        for j in range(min(na,n)): z-=a[j]*y[n-1-j]
        y[n]=z;r[n]=np.sqrt(W[n])*(z-h[n])
    return r,np.concatenate((b,a))
@njit(cache=True)
def varpro(D,nb,h,W,bud,keep):
    """moindres carrés séparables multi-départs (Levenberg-Marquardt) sur les coefficients de réflexion :
    b est optimal pour chaque a, et tous les filtres visités sont stables par construction"""
    Q=D-nb;A=np.empty((bud+50,D));g=np.empty(bud+50);n=0;m=0
    while n<bud:
        t=np.arctanh(np.random.uniform(-.95,.95,Q));r,x=resid(t,nb,h,W);n+=1;f=np.sum(r*r);lam=1e-2
        for it in range(60):
            if n+Q+1>bud: n=bud;break
            J=np.empty((N,Q))
            for q in range(Q):
                u=t.copy();u[q]+=1e-6;J[:,q]=(resid(u,nb,h,W)[0]-r)/1e-6
            n+=Q;G=J.T@J;gr=J.T@r;ok=False;f0=f
            for _ in range(6):
                M=G.copy()
                for q in range(Q): M[q,q]+=lam*(G[q,q]+1e-9)
                u=t-np.linalg.solve(M,gr);u=np.minimum(np.maximum(u,-4.),4.);r2,x2=resid(u,nb,h,W);n+=1;f2=np.sum(r2*r2)
                if f2<f: t=u;r=r2;x=x2;f=f2;lam=max(lam/5,1e-9);ok=True;break
                lam*=5
                if n>=bud: break
            if not ok or f0-f<1e-6*f0 or n>=bud: break
        A[m]=x;g[m]=mse(x,nb,h,W);m+=1
    o=np.argsort(g[:m])[:keep]
    return A[o].copy(),g[o].copy(),n
@njit(cache=True)
def nsgaq(D,nb,h,W,E,bud,S,HF,HX,e,P,refit,rho,sweep,pr=.4,pb=.35):
    """NSGA-II sur le réseau quantifié : gène = (valeur, nb de bits fractionnaires)"""
    X=np.empty((P,D));B=np.empty((P,D),np.int64);F=np.empty((P,2))
    n0=0
    if sweep:                                        # arrondi uniforme de la meilleure solution, 0 à 16 bits
        for f in range(17):
            y=np.floor(S[0]*2.**f+.5)/2.**f
            if stable(y[nb:]):
                for r in range(2):
                    if n0<P:
                        if r==1:
                            b=fitb(y[nb:],nb,h,W)
                            for j in range(nb): y[j]=rnd(b[j],f)
                        X[n0]=y;B[n0]=f;F[n0,0]=mse(y,nb,h,W);F[n0,1]=cost(y,nb,E);HF[e]=F[n0];HX[e]=y;e+=1;n0+=1
    for i in range(n0,P):
        while True:
            f=2+i%13;x=S[np.random.randint(0,min(len(S),1+i//13))]
            for j in range(D): B[i,j]=min(16,max(1,f+np.random.randint(-1,2)));X[i,j]=rnd(x[j],B[i,j])
            if refit:
                if stable(X[i,nb:]):
                    b=fitb(X[i,nb:],nb,h,W)
                    for j in range(nb): X[i,j]=rnd(b[j],B[i,j])
            if stable(X[i,nb:]): break
            S=S+1e-3*np.random.standard_normal(S.shape)
        F[i,0]=mse(X[i],nb,h,W);F[i,1]=cost(X[i],nb,E);HF[e]=F[i];HX[e]=X[i];e+=1
    while e<bud:
        Y=np.empty((P,D));C=np.empty((P,D),np.int64);G=np.empty((P,2))
        for i in range(P):
            tries=0
            while True:
                tries+=1
                p=min(np.random.randint(0,P),np.random.randint(0,P));q=np.random.randint(0,P)
                y=X[p].copy();c=B[p].copy()
                if np.random.random()<.5:
                    for j in range(D):
                        if np.random.random()<.5: y[j]=X[q,j];c[j]=B[q,j]
                m=1+int(np.random.random()<.5)+int(np.random.random()<.2)
                for _ in range(m):
                    j=np.random.randint(0,D);u=np.random.random()
                    if u<pb: c[j]=max(0,c[j]-np.random.randint(1,4));y[j]=rnd(y[j],c[j])          # retirer des bits
                    elif u<pb+.2: k=np.random.randint(1,3);c[j]=min(16,c[j]+k);y[j]+=(np.random.randint(0,3)-1)*2.**-c[j]  # affiner
                    elif u<.95: y[j]+=(np.random.randint(0,2)*2-1)*2.**-c[j]*(1+int(np.random.random()<.2))  # ±1 LSB
                    else: y[j]=rnd(y[j]+.2*np.random.standard_normal(),c[j])
                    y[j]=min(8.,max(-8.,y[j]))
                if not stable(y[nb:]): continue
                if refit and np.random.random()<pr:       # recalcul de b, puis arrondi au même nombre de bits
                    b=fitb(y[nb:],nb,h,W)
                    for j in range(nb): y[j]=rnd(b[j],c[j])
                dup=False
                for r in range(P):
                    if np.all(X[r]==y): dup=True;break
                if not dup or tries>20: break
            Y[i]=y;C[i]=c
            if e<bud: G[i,0]=mse(y,nb,h,W);G[i,1]=cost(y,nb,E);HF[e]=G[i];HX[e]=y;e+=1
            else: G[i]=1e9
        Z=np.concatenate((X,Y));Zb=np.concatenate((B,C));Fz=np.concatenate((F,G));o=select_roi(Fz,P,rho);X=Z[o];B=Zb[o];F=Fz[o]
    return e
def front(F,X):
    o=np.lexsort((F[:,1],F[:,0]));m=np.inf;k=[]
    for i in o:
        if F[i,1]<m: m=F[i,1];k.append(i)
    return F[k],X[k]
RHO=0.
METH=['GA+BWO','ABC+BWO','PSO+BWO','NSGA-II','DMOO actuel','Q-NSGA-II','sans treillis','sans moindres carrés','sans phase MSE','sans balayage','LS+arrondi','PSO+arrondi']
def run(ex,E,m,s,bud=20000):
    h,nb,na=plant(ex);D=nb+na;seed(s);HF=np.full((bud+200,2),1e9);HX=np.zeros((bud+200,D));e=0
    if m.endswith('+BWO'):
        x=pso(D,nb,h,W,bud,np.zeros((bud,D)))[0] if m[0]=='P' else ga(D,nb,h,W,bud)[0] if m[0]=='G' else abc(D,nb,h,W,bud)[0]
        return np.array([[mse(x,nb,h,W),cost(x,nb,E)]]),x[None]
    if m=='NSGA-II': e=nsga(D,nb,h,W,E,bud,np.array([rstab(D,nb) for _ in range(100)]),HF,HX,0)
    elif m[:3]=='Deb': _,ec,em,pm=m.split('_');e=nsga_deb(D,nb,h,W,E,bud,np.array([rstab(D,nb) for _ in range(100)]),HF,HX,0,float(ec),float(em),float(pm)/D)
    elif m=='DMOO actuel':
        x,_=pso(D,nb,h,W,bud//2,np.zeros((bud,D)));e=nsga(D,nb,h,W,E,bud//2,seeded(x,D,nb,100),HF,HX,0)
    else:
        b1=bud//10
        if m=='sans phase MSE': S=np.array([rstab(D,nb) for _ in range(20)]);b1=0
        elif m=='sans moindres carrés': S=pso(D,nb,h,W,b1,np.zeros((bud,D)))[0][None]
        else: S,_,_=varpro(D,nb,h,W,b1,20)
        if m=='sans treillis': 
            X0=seeded(S[0],D,nb,100);X0[0]=S[0];e=nsga(D,nb,h,W,E,bud-b1,X0,HF,HX,0)
        else: e=nsgaq(D,nb,h,W,E,bud-b1,S,HF,HX,0,100,m!='sans moindres carrés',RHO,m!='sans balayage')
    return front(HF[:e],HX[:e])
if __name__=='__main__':
    import time
    for ex in PL:
        h,nb,na=plant(ex)
        for m in METH:
            t=time.time();r=[run(ex,.1,m,s) for s in (1,2)];t=(time.time()-t)/2
            ms=min(f[0][:,0].min() for f in r)
            print(ex,f'{m:22} {t:5.1f}s MSEmin {[round(f[0][0,0],6) for f in r]} coût@MSEmin {[f[0][0,1] for f in r]} front {[len(f[0]) for f in r]}',flush=True)
