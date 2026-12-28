import pickle,sys,numpy as np,os
import bancs
from bilan import hv,at
from algos import plant,W,N
from scipy.stats import mannwhitneyu
D='../';L=lambda f:pickle.load(open(f,'rb'))
os.makedirs('tab',exist_ok=True)
p={**L('p1.pkl'),**L('p2.pkl'),**L('p3_Boyd.pkl')};fr=L('b20.pkl');B=list(bancs.B);HI=['B6','B7','B11','B12','B13','B14','B15']
NT='Deb_5_100_1';M=['PSO+BWO','LS+arrondi','Skaf-Boyd','FR','NSGA-II',NT,'Q-NSGA-II','DCR']
for x in B: p[x,'FR']=fr[x]
abl={**L('p3_tion.pkl')}
if os.path.exists('p3_gage.pkl'): abl.update(L('p3_gage.pkl'))
p.update(abl)
R={};ms={};HV={}
def setup(x):
    ms[x]=min(f[0][:,0].min() for m in M for f in p[x,m]);h=plant(x)[0];l=min(1,np.log10(.5*np.sum(W*h[:N]**2)/ms[x]));cr=1.1*np.median([f[0][0,1] for f in p[x,'PSO+BWO']])
    for (y,m),v in p.items():
        if y==x: HV[x,m]=np.array([hv(f[0],ms[x],cr,l) for f in v])
for x in B: setup(x)
def med(x,m,lim):
    q=[at(f[0],lim) for f in p[x,m]];n=int(np.isfinite(q).sum());return (np.median(q),n)
def cel(v,best=None):
    c,n=v
    if n<15 or not np.isfinite(c): return '--'
    s=f'{c:.0f}'+(f'$^{{{n}}}$' if n<30 else '');return '\\textbf{'+s+'}' if best is not None and round(c)<=round(best) else s
o='';S=[]
for x in B:
    b=max(HV[x,m].mean() for m in M);o+=x+''.join(' & '+(('\\textbf{%.3f}' if HV[x,m].mean()>=b-5e-4 else '%.3f')%HV[x,m].mean()) for m in M)+'\\\\\n'
    q=[(m,mannwhitneyu(HV[x,'DCR'],HV[x,m]) if HV[x,m].std()+HV[x,'DCR'].std()>0 or HV[x,m][0]!=HV[x,'DCR'][0] else None) for m in M[:-1]]
    pv=sorted((1. if a is None or np.isnan(a.pvalue) else a.pvalue,m) for m,a in q);c=0
    for i,(v,m) in enumerate(pv): c=max(c,min(1,v*(len(pv)-i)));S.append((x,m,c,np.sign(round(HV[x,'DCR'].mean()-HV[x,m].mean(),9)),dict(q)[m].statistic/900 if dict(q)[m] else .5))
open('tab/hv.tex','w').write(o)
for m in M[:-1]:
    z=[s for s in S if s[1]==m];print('HV DCR vs',m,'sig+',sum(s[2]<.05 and s[3]>0 for s in z),'sig-',sum(s[2]<.05 and s[3]<0 for s in z),'ns',[s[0] for s in z if s[2]>=.05],'max p sig',max([s[2] for s in z if s[2]<.05],default=None),'min A',min(s[4] for s in z))
m5=['LS+arrondi','Skaf-Boyd','FR','Q-NSGA-II','DCR'];o='';C={}
for x in B:
    o+=x
    for r in(1.05,1.5,2):
        v=[med(x,m,r*ms[x]) for m in m5]
        for m,k in zip(m5,v): C[x,m,r]=k[0]
        if r!=1.5: b=min(k[0] for k in v if k[1]>=15);o+=''.join(' & '+cel(k,b) for k in v)
    o+='\\\\\n'
open('tab/cost.tex','w').write(o)
for r in(1.05,1.5,2):
    for m in m5[:-1]:
        for n,g in(('all',B),('hi',HI),('lo',[x for x in B if x not in HI])):
            d=np.array([100*(C[x,'DCR',r]/C[x,m,r]-1) for x in g]);print(r,m,n,'med %.1f min %.1f max %.1f'%(np.median(d),d.min(),d.max()),(d<-.05).sum(),(abs(d)<=.05).sum(),(d>.05).sum(),end=' | ')
        print()
o=''
JP={x:np.median([f[0][0,0] for f in p[x,'PSO+BWO']]) for x in B}
for x in ['B1','B3','B8','B9','B11','B15']:
    cp=np.median([f[0][0,1] for f in p[x,'PSO+BWO']]);v=[med(x,m,1.05*JP[x]) for m in m5[:3]+[NT]+m5[3:]];b=min(k[0] for k in v if k[1]>=15)
    o+=f"{x} & {JP[x]/ms[x]:.2f} & {cp:.0f}"+''.join(' & '+cel(k,b) for k in v)+'\\\\\n';print(x,JP[x]/ms[x],cp,v)
open('tab/six.tex','w').write(o)
# ablation
AB=[m for m in('DCR','sans compensation','sans élagage') if (B[0],m) in p]
o=''
for x in B:
    o+=x+''.join(f" & {HV[x,m].mean():.3f}" for m in AB)
    for r in (1.05,2): o+=''.join(' & '+cel(med(x,m,r*ms[x])) for m in AB)
    o+='\\\\\n'
open('tab/abl.tex','w').write(o);print(o)
for m in AB[1:]:
    for r in(1.05,1.5,2):
        for n,g in(('all',B),('hi',HI)):
            d=np.array([100*(med(x,m,r*ms[x])[0]/med(x,'DCR',r*ms[x])[0]-1) for x in g]);print(m,r,n,'surcoût méd %.1f max %.1f min %.1f'%(np.median(d),d.max(),d.min()),(d>.05).sum(),(d<-.05).sum())
    print(m,'HV sig',sum(mannwhitneyu(HV[x,'DCR'],HV[x,m]).pvalue<.05/15 and HV[x,'DCR'].mean()>HV[x,m].mean() for x in B),'inverse',[x for x in B if HV[x,'DCR'].mean()<HV[x,m].mean()-1e-6])
for x in B: print(x,'%.3e'%ms[x],end='; ')
pickle.dump((ms,HV,C),open('gen.pkl','wb'))
print()
print([(s[0],s[2],s[3]) for s in S if s[1]=='Q-NSGA-II'])
from scipy.stats import wilcoxon
for m in M[:-1]: a=np.array([HV[x,'DCR'].mean() for x in B]);b=np.array([HV[x,m].mean() for x in B]);print('wilcoxon systèmes',m,wilcoxon(a,b).pvalue,(a>b).sum())
