import glob,numpy as np,matplotlib;matplotlib.use('Agg')
import matplotlib.pyplot as plt
from bil import *
plt.rcParams.update({'font.family':['Liberation Sans','DejaVu Sans'],'font.size':10,'axes.spines.top':False,'axes.spines.right':False,'xtick.color':'#52514e','ytick.color':'#52514e','pdf.fonttype':42})
R=lire(sorted(glob.glob('donnees/s_*.pkl'))+['r4/s.pkl','r8/s.pkl']);r=[an(R,x) for x in bancs.B]
f,a=plt.subplots(figsize=(6.4,3.7))
for k,(rr,c,l) in enumerate(((1.05,'#86b6ef','MSE at most 5% above the best'),(2,'#1c5cab','MSE at most twice the best'))):
    for i,n in enumerate((4,5,6,7)):
        d=-np.array([q['d'][rr] for q in r if q['nom'].endswith(f'model {n}') and np.isfinite(q['c']['Q-NSGA-II',rr]) and np.isfinite(q['c']['DCR',rr])]);m=np.median(d)
        print(rr,n,len(d),'med %.1f min %.1f max %.1f'%(m,d.min(),d.max()))
        x=i+(k-.5)*.36;a.bar(x,m,.34,color=c,label=l if i==0 else None);a.text(x,m+.35,f'{m:.0f}%',ha='center',color='#0b0b0b',fontsize=10)
a.set_xticks(range(4),['4','5','6','7']);a.set_xlabel('Order of the filter');a.set_ylabel('Median cost reduction\nof DCR vs Q-NSGA-II (%)');a.set_ylim(0,20);a.set_yticks(range(0,21,5));a.grid(axis='y',color='#e1e0d9',lw=.5);a.set_axisbelow(True);a.tick_params(length=0)
a.legend(frameon=False,loc='upper left',fontsize=9);f.tight_layout();f.savefig('serie2_barres.pdf');f.savefig('serie2_barres.png',dpi=170)
