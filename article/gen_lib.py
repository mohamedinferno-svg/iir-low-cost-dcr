import pickle,sys,numpy as np,os
import bancs
from bilan import hv,at
from algos import plant,W,N
from scipy.stats import mannwhitneyu
D='../';L=lambda f:pickle.load(open(f,'rb'))
os.makedirs('tab',exist_ok=True)
p={**L('p1.pkl'),**L('p2.pkl'),**L('p3_Boyd.pkl')};fr=L('b20.pkl');B=list(bancs.B);HI=['B6','B7','B11','B12','B13','B14','B15']
NT='Deb_5_100_1';M=['PSO+BWO','NSGA-II',NT,'LS+arrondi','Skaf-Boyd','FR','Q-NSGA-II','DCR']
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
