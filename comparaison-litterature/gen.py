import pickle
O='./'
r=pickle.load(open('out.pkl','rb'));key={('CMES 2026','HSFOADE'):'ekincihsf',('Sci Rep 2025','EAO'):'cinar',('Electrica 2023','PS-AOA'):'ekincipsaoa'}
L=[]
for k,s,m,sg,j,d,fl,q,c,r0,r5,D0,n,D5,n5 in r:
    if (s,m) not in key: continue
    e=lambda v:'--' if v is None else ('%.3e'%v).replace('e-0','\\times10^{-').join(['$','}$'])
    L.append(f"{k} & {m} \\cite{{{key[s,m]}}} & {e(d+fl)} & {q:.2f} & {c:.0f} & {r5:.0f} & {D0:.0f} & {D5:.0f} & $-{100*(1-D0/c):.0f}$ & ${100*(D5/r5-1):.0f}$\\\\")
    print(k,m,j,d+fl,round(q,2),c,r5,D0,D5,'%.0f %.0f'%(100*(D0/c-1),100*(D5/r5-1)))
open(O+'tableau_comparaison.tex','w').write(r"""% Tableau 1 : coefficients publies, reevalues avec NOTRE esperance de MSE et NOTRE modele de cout (E_req = 0,1).
% Les MSE imprimees dans ces articles ne sont pas reprises : autre signal d'entree, autre variance.
\begin{table}[t]\centering\footnotesize
\caption{Filters published in recent identification papers, re-evaluated with the expected MSE $J$ of Eq.~(2) and the cost model of Section~3.3 ($E_{\mathrm{req}}=0.1$). The published coefficients have four decimals. ``Rounded'' is the cheapest uniform rounding of the published coefficients that keeps $J$ within 5\,\% of the re-evaluated value. DCR values are medians over 30 runs. The published methods minimize the MSE only and were not designed for a low cost.}\label{tab:published}
\begin{tabular}{@{}llcccccccc@{}}\toprule
 & & & & \multicolumn{2}{c}{Published filter, cost} & \multicolumn{2}{c}{DCR, cost} & \multicolumn{2}{c}{Change (\%)}\\
System & Source & $J$ & $J/J^\star$ & as printed & rounded & $J\le J_{\mathrm{pub}}$ & $J\le1.05J_{\mathrm{pub}}$ & vs printed & vs rounded\\\midrule
"""+'\n'.join(L)+r"""
\bottomrule\end{tabular}\end{table}
""")
