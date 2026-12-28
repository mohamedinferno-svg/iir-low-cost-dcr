"""Vérifie la borne de l'arrondi compensé : hausse de J <= 1/4 somme 4^-f_i / P_ii (P_ii au moment où i est fixé).
Exacte si r est linéaire en c ; approchée pour les RII (non linéaires en a)."""

from circuits import *;from heuristique import *;from iir import *
def borne(H,f):
    D=len(f);G=H/2;fr=list(range(D));b=0
    while fr:
        P=np.linalg.inv(G[np.ix_(fr,fr)]+1e-14*np.eye(len(fr)));s=[4.**-f[i]/P[k,k] for k,i in enumerate(fr)];k=int(np.argmax(s));b+=s[k]/4;fr.pop(k)
    return b
g=np.random.default_rng(0)
L=[(e,IIR(e,.1)) for e in PL]+[(k.nom,k()) for k in(FIR,Horner,Cascade)]
for n,C in L:
    if n in PL: seed(1);x=varpro(C.D,C.nb,C.h,W,8000,1)[0][0]
    else: x=C.start(None)
    x,J,_=lm(C,x,np.ones(C.D,bool),80);A=C.jac(x);H=2*A.T@A;P,u=inv(H,2*A.T@C.res(x)[0]);o=''
    for lo in(3,6,9):
        q=[];gain=[];inst=0
        for _ in range(300):
            f=g.integers(lo,lo+3,C.D);d=comp(P,u,-1,0.,x,f,-1e9,1e9);J2=C.res(x+d)[1];y=np.floor(x*2.**f+.5)/2.**f;Jn=C.res(y)[1]
            if not np.isfinite(J2): inst+=1;continue
            q.append((J2-J)/borne(H,f));
            if np.isfinite(Jn): gain.append(max(Jn-J,1e-30)/max(J2-J,1e-30))
        o+=f' | {lo}-{lo+2} bits: ratio max {max(q):.2f}, >1: {100*np.mean(np.array(q)>1):.0f}%, instables {inst}, gain médian x{np.median(gain):.1f}'
    print(n,'J*=%.2e'%J,o)
