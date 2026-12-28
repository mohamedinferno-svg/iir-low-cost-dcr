"""Trois autres circuits vus à travers la même interface (res, jac, cost).
Coût : multiplieurs (largeur x largeur) + additionneurs ; coefficient nul = opérateur supprimé.
Les bits des signaux sont les plus petits qui respectent une borne d'erreur d'arrondi E sur la sortie."""
import numpy as np
from heuristique import nbits
from scipy.signal import lfilter,ellip,tf2sos
def ib(v): return max(int(np.floor(np.log2(abs(v))))+2,1) if v else 0
def alloue(gx,gv,E,cout):
    """fx (bits des entrées de multiplieurs), V (bits des sommes) : gx*2^-(fx+1)+gv*2^-(V+1)<=E, coût minimal"""
    b=1e9
    for V in range(0,31):
        r=E-gv*2.**-(V+1)
        if r<=0: continue
        fx=max(0,int(np.ceil(np.log2(gx/r)-1)));b=min(b,cout(fx,V))
    return b
class Base:
    lo,hi=-2.,2.
    def jac(s,c):
        r=s.res(c)[0];A=np.empty((len(r),s.D))
        for i in range(s.D):
            y=c.copy();h=1e-6;y[i]+=h;q=s.res(y)[0]
            if q is None: h=-h;y[i]=c[i]+h;q=s.res(y)[0]
            A[:,i]=(q-r)/h
        return A
class FIR(Base):
    """RIF passe-bas à phase linéaire, 23 coefficients dont 12 distincts (linéaire en c)"""
    nom='RIF passe-bas (12 coef.)'
    def __init__(s,D=12,E=2.**-10):
        s.D=D;s.E=E;w=np.r_[np.linspace(0,.36*np.pi,60),np.linspace(.5*np.pi,np.pi,80)]
        s.A=np.cos(np.outer(w,np.arange(D)))*np.r_[1,2*np.ones(D-1)]/np.sqrt(140);s.t=(w<.4*np.pi)/np.sqrt(140)
    def res(s,c): r=s.A@c-s.t;return r,r@r
    def jac(s,c): return s.A.copy()
    def cost(s,c):
        nz=np.abs(c)>0;S=np.abs(c[0])+2*np.abs(c[1:]).sum()
        if S==0: return 1e9
        f=[nbits(v) for v in c];n=nz.sum();I=ib(S)
        return alloue(S,n,s.E,lambda fx,V:sum((2+fx-(i==0))*(ib(c[i])+f[i])+(2+fx if i else 0) for i in range(s.D) if nz[i])+(n-1)*(I+V))
    def start(s,g): return np.linalg.lstsq(s.A,s.t,rcond=None)[0]
class Horner(Base):
    """Évaluateur polynomial de Horner, degré 4 : log2(1+x) sur [0,1[ (linéaire en c, mal conditionné)"""
    nom='Polynôme de Horner (5 coef.)'
    def __init__(s,D=5,E=2.**-12):
        s.D=D;s.E=E;s.x=np.linspace(0,1,200,endpoint=False);s.A=np.vander(s.x,D,increasing=True)/np.sqrt(200);s.t=np.log2(1+s.x)/np.sqrt(200)
    def res(s,c): r=s.A@c-s.t;return r,r@r
    def jac(s,c): return s.A.copy()
    def cost(s,c):
        f=[nbits(v) for v in c];p=np.zeros(200)+c[-1];P=[np.abs(p).max()]
        for k in range(s.D-2,-1,-1): p=p*s.x+c[k];P.append(np.abs(p).max())
        if max(P)==0: return 1e9
        n=s.D-1;gx=sum(P[:-1])
        def cout(fx,V):
            t=0
            for k in range(n):                      # étage k : produit P_k * x puis + c
                w=ib(P[k])+(f[-1] if k==0 else V) if P[k] else 0
                t+=w*(1+fx)+(ib(max(P[k+1],P[k]))+V if c[s.D-2-k] and P[k] else 0)
            return t+sum(ib(c[i])+f[i] for i in range(s.D-1) if c[i])   # stockage des constantes
        return alloue(max(gx,1e-9),n,s.E,cout)
    def start(s,g): return np.linalg.lstsq(s.A,s.t,rcond=None)[0]
class Cascade(Base):
    """RII elliptique d'ordre 6 en cascade de 3 cellules du second ordre (non linéaire en c)"""
    nom='Cascade de 3 biquads (13 coef.)';lo,hi=-2.,2.
    def __init__(s,E=2.**-8):
        s.D=13;s.E=E;b,a=ellip(6,.5,40,.35);s.N=120;d=np.zeros(s.N);d[0]=1;s.d=d;s.h=lfilter(b,a,d)+1e-3*np.random.default_rng(0).standard_normal(s.N)   # mesures bruitées
        q=tf2sos(b,a);g=q[:,0].prod();s.c0=np.r_[g*4,*[np.r_[z[1:3]/z[0],z[4:6]] for z in q]]
    def sec(s,c): return [c[1+4*k:5+4*k] for k in range(3)]
    def ok(s,c): return all(abs(z[3])<.999 and abs(z[2])<.999*(1+z[3]) for z in s.sec(c))
    def res(s,c):
        if not s.ok(c): return None,np.inf
        y=s.d*c[0]/4
        for z in s.sec(c): y=lfilter(np.r_[1,z[:2]],np.r_[1,z[2:]],y)
        r=y-s.h;return r,r@r
    def cost(s,c):
        f=[nbits(v) for v in c]
        if c[0]==0: return 1e9
        d=np.zeros(400);d[0]=1;Z=s.sec(c);y=d*c[0]/4;R=[1.];gx=[];gv=[];tail=[]
        for z in Z: y=lfilter(np.r_[1,z[:2]],np.r_[1,z[2:]],y);R.append(np.abs(y).sum())
        for k in range(3):                          # gain L1 d'un bruit injecté dans la somme de la cellule k
            y=lfilter([1.],np.r_[1,Z[k][2:]],d)
            for z in Z[k+1:]: y=lfilter(np.r_[1,z[:2]],np.r_[1,z[2:]],y)
            tail.append(np.abs(y).sum())
        g0=tail[0]*(1+np.abs(Z[0][:2]).sum())
        GX=abs(c[0])/4*g0;GV=g0+sum(tail[k]*(np.count_nonzero(Z[k])) for k in range(3))
        def cout(fx,V):
            t=(1+fx)*(ib(c[0])+f[0])
            for k in range(3):
                for j in range(4):
                    v=Z[k][j]
                    if v: w=ib(R[k] if j<2 else R[k+1])+V;t+=w*(ib(v)+f[1+4*k+j])+ib(max(R[k],R[k+1]))+V
                t+=ib(max(R[k],R[k+1]))+V
            return t
        return alloue(GX,GV,s.E,cout)
    def start(s,g):
        from heuristique import lm
        return lm(s,s.c0,np.ones(13,bool),60)[0]
