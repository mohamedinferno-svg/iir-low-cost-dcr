from algos import *
@njit(cache=True)
def rj(x,nb,h,W,want):
    na=len(x)-nb;D=len(x);y=np.zeros(N);r=np.empty(N+1);r[N]=np.sqrt(h[N]);A=np.zeros((N+1,D))
    for n in range(N):
        z=x[n] if n<nb else 0.
        for j in range(min(na,n)): z-=x[nb+j]*y[n-1-j]
        y[n]=z;r[n]=np.sqrt(W[n])*(z-h[n])
    if want:
        for d in range(D):
            u=np.zeros(N)
            for n in range(N):
                if d<nb: z=1. if n==d else 0.
                else: z=-y[n-1-(d-nb)] if n>=1+d-nb else 0.
                for j in range(min(na,n)): z-=x[nb+j]*u[n-1-j]
                u[n]=z;A[n,d]=z*np.sqrt(W[n])
    return r,A
class IIR:
    lo,hi=-2.,2.
    def __init__(s,ex,E): s.h,s.nb,s.na=plant(ex);s.E=E;s.D=s.nb+s.na
    def res(s,x):
        if not stable(x[s.nb:]): return None,np.inf
        r=rj(x,s.nb,s.h,W,False)[0];return r,r@r
    def jac(s,x): return rj(x,s.nb,s.h,W,True)[1]
    def cost(s,x): return cost(x,s.nb,s.E)
