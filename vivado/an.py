"""Tableaux Vivado, à partir de results_vivado.csv et filters.csv"""
import csv,sys,numpy as np
R={r['run']:r for r in csv.DictReader(open('results_vivado.csv'))}
F=list(csv.DictReader(open('filters.csv')))
D={(r['system'],r['error_limit'],r['method']):r['circuit'] for r in F if r['circuit']};C={r['circuit']:float(r['model_cost']) for r in F if r['circuit']}
g=lambda i,cfg,k:float(R[f'{i}_{cfg}'][k]) if f'{i}_{cfg}' in R else np.nan
S=[f'B{i}' for i in range(1,16)]+['C18','C23','C51'];HI=['B6','B7','B11','B12','B13','B14','B15'];T=['B3','B7','B11','B12','B13','B14','B15','C18','C23','C51']
Q=[('coût',lambda i:C[i]),('LUT csd',lambda i:g(i,'csd_nodsp_20ns','LUT')),('LUT const',lambda i:g(i,'const_nodsp_20ns','LUT')),('LUT 5ns',lambda i:g(i,'csd_nodsp_5ns','LUT')),('Fmax 5ns',lambda i:g(i,'csd_nodsp_5ns','Fmax_MHz')),('Fmax 20ns',lambda i:g(i,'csd_nodsp_20ns','Fmax_MHz')),('Pdyn',lambda i:g(i,'csd_nodsp_20ns','P_dynamic_W')*1e3),('Ptot',lambda i:g(i,'csd_nodsp_20ns','P_total_W')*1e3),('FF',lambda i:g(i,'csd_nodsp_20ns','FF')),('DSP',lambda i:g(i,'const_dsp_20ns','DSP')),('LUT dsp',lambda i:g(i,'const_dsp_20ns','LUT'))]
if __name__=='__main__':
    for niv in('1.05*J_best','1.05*J_PSO'):
        print('\n==',niv);
        for x in S:
            for m in('PSO+BWO','LS+rounding','Q-NSGA-II','DCR'):
                if (x,niv,m) in D: i=D[x,niv,m];print(f'{x:4}{m:12}{i}',*[f'{n}={f(i):g}' for n,f in Q if np.isfinite(f(i))])
    for niv in('1.05*J_best','1.05*J_PSO','1.05*J_NSGA'):
        for b in('PSO+BWO','NSGA-II (standard)','LS+rounding','Q-NSGA-II'):
            for nom,G in(('B1-B15',S[:15]),('B1-5,8-10',[x for x in S[:15] if x not in HI]),('B ordres5-8',HI),('C',S[15:]),('table10',T)):
                o=[]
                for n,f in Q:
                    v=[f(D[x,niv,'DCR'])/f(D[x,niv,b]) for x in G if (x,niv,b) in D and f(D[x,niv,b])>0];v=[z for z in v if np.isfinite(z)]
                    if v: o.append(f'{n} {100*(np.median(v)-1):+.0f}%(n{len(v)}, +{sum(z<1 for z in v) if "Fmax" not in n else sum(z>1 for z in v)}/={sum(z==1 for z in v)})')
                if o: print(niv[5:],'DCR/',b,nom,'|',' '.join(o))
    from scipy.stats import spearmanr
    Y={(r['circuit'],r['style']):float(r['LUT']) for r in csv.DictReader(open('reference_yosys.csv'))}
    I=[i for i in C if f'{i}_csd_nodsp_20ns' in R];print(len(I),'rang coût/LUT Vivado csd',spearmanr([C[i] for i in I],[Q[1][1](i) for i in I]).statistic,'yosys/vivado',spearmanr([Y[i,'csd'] for i in I],[Q[1][1](i) for i in I]).statistic)
    J=[i for i in I if int(i[1:])<119];print(len(J),spearmanr([C[i] for i in J],[Q[1][1](i) for i in J]).statistic)
