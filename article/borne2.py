import bancs
from iir import *;import heur_p;from heur_p import *;heur_p.TOL=1e-12
def borne(H,f):
    D=len(f);G=H/2;fr=list(range(D));b=0
    while fr:
        P=np.linalg.inv(G[np.ix_(fr,fr)]+1e-14*np.eye(len(fr)));s=[4.**-f[i]/P[k,k] for k,i in enumerate(fr)];k=int(np.argmax(s));b+=s[k]/4;fr.pop(k)
    return b
g=np.random.default_rng(0)
for n in ['Ex1','Ex2','Ex3','Ex4']+list(bancs.B):
    C=IIR(n,.1);seed(1);x=varpro(C.D,C.nb,C.h,W,20000,1)[0][0];
    for _ in range(6): x,J,_=lm(C,x,np.ones(C.D,bool),80)
    A=C.jac(x);H=2*A.T@A;P,u=inv(H,2*A.T@C.res(x)[0]);o=''
    for lo in(3,6,9):
        q=[];ga=[];ins=0
        for _ in range(300):
            f=g.integers(lo,lo+3,C.D);d=comp(P,u,-1,0.,x,f,-1e9,1e9);J2=C.res(x+d)[1];Jn=C.res(np.floor(x*2.**f+.5)/2.**f)[1]
            if not np.isfinite(J2): ins+=1;continue
            q.append((J2-J)/borne(H,f))
            if np.isfinite(Jn): ga.append(max(Jn-J,1e-30)/max(J2-J,1e-30))
        o+=f' & {100*np.mean(np.array(q)>1) if q else float("nan"):.1f} [{ins}] x{np.median(ga) if ga else 0:.1f}'
    print(n,o,flush=True)
