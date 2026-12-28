"""IGD, taille et espacement des fronts, intervalles de confiance (bootstrap) et tailles d'effet A12 sur B1 à B15.
Produit tab/igd.tex, tab/div.tex, tab/ci.tex et indic.txt."""
from gen_lib import *
from algos import front
rng=np.random.default_rng(1);O={};NB=10000
def A12(a,b): # probabilité que a soit plus petit que b (égalités : 1/2)
    a=np.asarray(a)[:,None];b=np.asarray(b)[None];return np.mean((a<b)+.5*(a==b))
def ci(a,b):
    a=np.asarray(a);b=np.asarray(b);A=np.median(rng.choice(a,(NB,len(a))),1);Bm=np.median(rng.choice(b,(NB,len(b))),1)
    return 100*(1-np.median(a)/np.median(b)),*np.percentile(100*(1-A/Bm),[2.5,97.5])
for x in B:
    h=plant(x)[0];l=min(1,np.log10(.5*np.sum(W*h[:N]**2)/ms[x]));cr=1.1*np.median([f[0][0,1] for f in p[x,'PSO+BWO']])
    Z=lambda F:np.c_[np.log10(F[:,0]/ms[x])/l,F[:,1]/cr]
    U=np.concatenate([f[0] for m in M for f in p[x,m]]);P=front(U,U)[0];P=P[P[:,0]<=ms[x]*10**l];R0=Z(P)
    for m in M:
        ig=[];n=[];s=[]
        for f in p[x,m]:
            z=Z(f[0]);ig.append(np.mean(np.min(np.hypot(R0[:,None,0]-z[:,0],R0[:,None,1]-z[:,1]),1)));k=z[z[:,0]<=1];n.append(len(k))
            if len(k)>2: d=np.abs(k[:,None]-k[None]).sum(2);np.fill_diagonal(d,9);s.append(d.min(1).std(ddof=1))
        O[x,m]=dict(igd=np.array(ig),n=np.mean(n),sp=np.mean(s) if len(s)>=15 else None,nref=len(P))
o=''
for x in B:
    b=min(O[x,m]['igd'].mean() for m in M);o+=x+''.join(' & '+(('\\textbf{%.3f}' if O[x,m]['igd'].mean()<=b+5e-4 else '%.3f')%O[x,m]['igd'].mean()) for m in M)+'\\\\\n'
open('tab/igd.tex','w').write(o);print(o)
m5=['LS+arrondi','Skaf-Boyd','FR','Q-NSGA-II','DCR'];o=''
for x in B: o+=f"{x} & {O[x,'DCR']['nref']}"+''.join(f" & {O[x,m]['n']:.0f}" for m in m5)+''.join(' & '+('--' if O[x,m]['sp'] is None else f"{O[x,m]['sp']:.3f}") for m in m5)+'\\\\\n'
open('tab/div.tex','w').write(o);print(o)
for m in M[:-1]:
    d=[(O[x,'DCR']['igd'].mean(),O[x,m]['igd'].mean()) for x in B];pv=[mannwhitneyu(O[x,'DCR']['igd'],O[x,m]['igd']).pvalue if O[x,'DCR']['igd'].std()+O[x,m]['igd'].std()>0 else 1 for x in B]
    print('IGD',m,'DCR meilleur',sum(a<b-5e-4 for a,b in d),'pire',[x for x,(a,b) in zip(B,d) if a>b+5e-4],'pmax*7',max(pv)*7,'A12 HV min',min(1-A12(HV[x,'DCR'],HV[x,m]) for x in B), 'A12 IGD min',min(A12(O[x,'DCR']['igd'],O[x,m]['igd']) for x in B))
print('A12 HV QN',[(x,round(1-A12(HV[x,'DCR'],HV[x,'Q-NSGA-II']),3)) for x in B])
co=lambda x,m,r:np.array([at(f[0],r*ms[x]) for f in p[x,m]])
S={}
for r in(1.05,2):
    o=''
    for x in B:
        o+=x
        for m in('LS+arrondi','FR','Q-NSGA-II'):
            a,b=co(x,'DCR',r),co(x,m,r);fin=np.isfinite(a).sum(),np.isfinite(b).sum()
            with np.errstate(all='ignore'): c,lo,hi=ci(a,b)
            S[x,m,r]=(c,lo,hi,A12(a,b));z=lambda v:'0' if abs(v)<.5 else '$%.0f$'%v
            if min(fin)<30: print('!!',x,m,r,fin,c,lo,hi)
            o+=f" & {z(c)} & [{z(lo)}, {z(hi)}] & {S[x,m,r][3]:.2f}"
        o+='\\\\\n'
    MI=lambda m,g:(lambda v:(np.median(v),*np.percentile(np.median(rng.choice(v,(400000,len(v))),1),[2.5,97.5])))(np.array([S[x,m,r][0] for x in g]))
    for n,g in(('All systems',B),('Order 5 to 8',HI)):
        o+=('\\midrule\n' if g is B else '')+n+''.join(' & %s & [%s, %s] & '%tuple(z(k) for k in MI(m,g)) for m in('LS+arrondi','FR','Q-NSGA-II'))+'\\\\\n'
    open(f'tab/ci{"" if r<2 else "2"}.tex','w').write(o);print(r);print(o)
    for m in('LS+arrondi','FR','Q-NSGA-II'):
        for n,g in(('all',B),('hi',HI)):
            v=np.array([S[x,m,r][0] for x in g]);t=np.median(rng.choice(v,(400000,len(v))),1);print(r,m,n,'med %.1f'%np.median(v),'IC systèmes',np.percentile(t,[2.5,97.5]).round(1),'IC excluant 0 (+)',[x for x in g if S[x,m,r][1]>0],'(-)',[x for x in g if S[x,m,r][2]<0])
pickle.dump((O,S),open('indic.pkl','wb'))
