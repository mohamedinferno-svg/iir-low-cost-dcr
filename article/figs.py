import pickle,numpy as np,matplotlib;matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter,NullFormatter,LogLocator
import bancs;from bancs import B
from gen_lib import *
plt.rcParams.update({'font.family':['Liberation Sans','DejaVu Sans'],'mathtext.fontset':'dejavusans','font.size':8.5,'axes.spines.top':False,'axes.spines.right':False,'axes.labelcolor':'#0b0b0b','xtick.color':'#52514e','ytick.color':'#52514e','pdf.fonttype':42})
NAME={'B1':'order 2, model 1','B2':'order 2, model 2','B3':'order 3, model 2','B4':'order 3, model 3','B5':'order 4, model 4','B6':'order 5, model 4','B7':'order 5, model 5','B8':'order 2, model 2','B9':'order 2, model 2','B10':'order 2, model 2','B11':'order 6, model 6','B12':'Butterworth 6, model 5','B13':'Chebyshev 6, model 5','B14':'Butterworth 8, model 7','B15':'band-stop 8, model 7'}
BON=['B1','B3','B8','B9','B11','B15']
def fr(v,_):
    if v>=1e-3: return f'{v:g}'
    e=int(np.floor(np.log10(v)+1e-9));return f'{v/10**e:.0f}·10$^{{{e}}}$'
# --- figure 1
V={v[0]:v for v in pickle.load(open('vois.pkl','rb'))};f,A=plt.subplots(1,3,figsize=(7.1,2.75))
for a,x,t in zip(A,['Ex1','B6','B13'],['D1: order 3, model 2','B6: order 5, model 4','B13: Chebyshev 6, model 5']):
    _,J,c,R,Q,n=V[x]
    a.scatter(R[:,0]/J,R[:,1],s=5,color='#eb6834',alpha=.45,lw=0,label='real-valued coefficients',rasterized=True)
    a.scatter(Q[:,0]/J,Q[:,1],s=5,color='#2a78d6',alpha=.45,lw=0,label='coefficients with 0 to 14 fractional bits',rasterized=True)
    a.scatter([1],[c],marker='D',s=34,color='#0b0b0b',ec='white',lw=.8,zorder=5,label='optimum of $J$',clip_on=False)
    a.set_xlim(.998,1.1);a.set_ylim(0,1.05*max(R[:,1].max(),Q[:,1].max()));a.set_title(t,loc='left',fontsize=8.5);a.set_xlabel('MSE ratio $J/J_{opt}$');a.grid(color='#e1e0d9',lw=.5);a.set_axisbelow(True)
A[0].set_ylabel('Cost $\\varphi$ (area model)');h,l=A[0].get_legend_handles_labels();f.tight_layout(rect=(0,0,1,.9));f.legend(h,l,loc='upper center',ncol=3,frameon=False,markerscale=1.6);f.savefig('figures/neighbourhood.pdf',dpi=300);f.savefig('figures/neighbourhood.png',dpi=130)
S=[(NT,'NSGA-II (standard)','#eb6834',1.4,'-',2),('FR','Common-grid refit','#8a8984',1.2,'-',3),('DCR','DCR','#2a78d6',3.6,'-',4),('Q-NSGA-II','Q-NSGA-II','#0b0b0b',1.1,'--',5)]
def fig(xs,nc,out,hh):
    nr=-(-len(xs)//nc);f,A=plt.subplots(nr,nc,figsize=(7.1,hh*nr+.5),squeeze=False)
    for x,a in zip(xs,A.flat):
        ms=min(q[0][:,0].min() for m in M for q in p[x,m]);P=np.array([q[0][0] for q in p[x,'PSO+BWO']]);hi=max(10*ms,2.5*np.median(P[:,0]));g=np.geomspace(ms,hi,400);top=0
        for m,l,c,w,s,z in S:
            y=np.median([[at(q[0],t) for t in g] for q in p[x,m]],0);y[~np.isfinite(y)]=np.nan
            if np.isfinite(y).any(): top=max(top,np.nanmax(y))
            a.step(g,y,where='post',color=c,lw=w,ls=s,zorder=z,label=l)
        i=P[:,0]<=hi;a.scatter(P[i,0],P[i,1],s=14,color='#1baf7a',ec='white',lw=.5,zorder=6,label='PSO + BWO (30 runs)',clip_on=False)
        a.set_xscale('log');a.set_xlim(ms*.96,hi);a.set_ylim(0,1.12*max(top,P[i,1].max()));a.grid(color='#e1e0d9',lw=.5);a.set_axisbelow(True);a.set_title(f'{x}: {NAME[x]}',loc='left',fontsize=8)
        dec=hi/ms>30;a.xaxis.set_major_locator(LogLocator(10,subs=(1,) if dec else (1,2,5)));a.xaxis.set_major_formatter(FuncFormatter(fr));a.xaxis.set_minor_formatter(NullFormatter());a.tick_params(labelsize=7)
        if (~i).any(): a.text(.98,.98,f'PSO: {(~i).sum()} outside',transform=a.transAxes,ha='right',va='top',fontsize=6.3,color='#52514e')
    for a in A[:,0]: a.set_ylabel('Cost $\\varphi$')
    for a in A[-1]: a.set_xlabel('MSE $J$ (log scale)')
    h,l=A[0,0].get_legend_handles_labels();H=hh*nr+.5;f.tight_layout(rect=(0,0,1,1-.33/H));f.legend(h,l,loc='upper center',ncol=5,frameon=False,fontsize=8,columnspacing=1.2);f.savefig(out);f.savefig(out[:-4]+'.png',dpi=120)
fig(BON,3,'figures/fronts6.pdf',2.1);fig(list(B),3,'figures/fronts15.pdf',1.72)
