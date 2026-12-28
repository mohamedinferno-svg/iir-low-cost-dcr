import sys,glob,pickle,numpy as np
import bancs
at=lambda F,l:min(F[F[:,0]<=l,1],default=np.inf)
def hv(F,ms,cr,L):
    s=0;m=1.
    for J,c in F:
        x=max(0,np.log10(J/ms)/L);y=c/cr
        if x<1 and y<m: s+=(1-x)*(m-y);m=y
    return s
from algos import plant,W,N
NT='Deb_5_100_1';M=['PSO+BWO',NT,'LS+arrondi','Q-NSGA-II','DCR']
def an(R,x):
    F={m:[f[0] for f in R[x,m]] for m in M};n=len(F['DCR']);ms=min(f[:,0].min() for m in M for f in F[m])
    h=plant(x)[0];l=min(1,np.log10(.5*np.sum(W*h[:N]**2)/ms));P=np.array([f[0] for f in F['PSO+BWO']]);JP,cp=np.median(P,0);cr=1.1*np.median(P[:,1])
    H={m:np.mean([hv(f,ms,cr,l) for f in F[m]]) for m in M};c={(m,r):np.median([at(f,r*ms) for f in F[m]]) for m in M for r in(1.05,2)}
    k=sum(bool(((f[:,0]<=1.05*JP)&(f[:,1]<=cp)).any()) for f in F[NT]);A=k>=n/2
    d={r:100*(c['DCR',r]/c['Q-NSGA-II',r]-1) for r in(1.05,2)};dl={r:100*(c['DCR',r]/c['LS+arrondi',r]-1) for r in(1.05,2)}
    return dict(x=x,nom=bancs.B[x][4],ms=ms,l=l,JP=JP/ms,cp=cp,k=k,n=n,A=A,H=H,c=c,d=d,dl=dl,B=H['DCR']>H['Q-NSGA-II'] and d[1.05]<=-5,Bp=H['DCR']>H['Q-NSGA-II'] and d[1.05]<=-10,cPSO={m:np.median([at(f,1.05*JP) for f in F[m]]) for m in M})
def lire(fs):
    R={}
    for f in fs: R.update(pickle.load(open(f,'rb')))
    return R
if __name__=='__main__':
    R=lire(sys.argv[1:]);r=[an(R,x) for x in bancs.B if (x,'DCR') in R]
    for q in r: print(f"{q['x']:4}{q['nom']:34} J* {q['ms']:.1e} Jpso/J* {q['JP']:7.2f} A {q['k']:2}/{q['n']} {'A' if q['A'] else '-'} {'B+' if q['Bp'] else 'B ' if q['B'] else '- '} HV N{q['H'][NT]:.3f} L{q['H']['LS+arrondi']:.3f} Q{q['H']['Q-NSGA-II']:.3f} D{q['H']['DCR']:.3f} | 1.05: L{q['c']['LS+arrondi',1.05]:.0f} Q{q['c']['Q-NSGA-II',1.05]:.0f} D{q['c']['DCR',1.05]:.0f} ({q['d'][1.05]:+.0f}%) | 2: Q{q['c']['Q-NSGA-II',2]:.0f} D{q['c']['DCR',2]:.0f} ({q['d'][2]:+.0f}%)")
    n=len(r);C=lambda g:sum(map(bool,map(g,r)))
    print('n',n,'A',C(lambda q:q['A']),'B',C(lambda q:q['B']),'B+',C(lambda q:q['Bp']),'A&B',[q['x'] for q in r if q['A'] and q['B']],'A&B+',[q['x'] for q in r if q['A'] and q['Bp']])
    print('Q gagne >=5% a 1.05',C(lambda q:q['d'][1.05]>=5),[q['x'] for q in r if q['d'][1.05]>=5],'a 2',C(lambda q:q['d'][2]>=5),'HV DCR>Q',C(lambda q:q['H']['DCR']>q['H']['Q-NSGA-II']),'HV DCR>NSGA',C(lambda q:q['H']['DCR']>q['H'][NT]),'HV DCR>PSO',C(lambda q:q['H']['DCR']>q['H']['PSO+BWO']),'HV DCR>LS',C(lambda q:q['H']['DCR']>q['H']['LS+arrondi']))
    for r0 in(1.05,2): print('mediane DCR/Q',r0,np.median([q['d'][r0] for q in r]),'DCR/LS',np.median([q['dl'][r0] for q in r]))
