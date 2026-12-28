"""Choix des filtres (règle de PROTOCOLE.md), modèle en entiers et génération du Verilog."""
import pickle,numpy as np
from bwo import falloc,ib,zrange
import bancs  # enregistre B1 à B15
from algos import plant,W
E=.1;X=100.
M=['PSO+BWO','NSGA-II','Deb_5_100_1','LS+arrondi','Q-NSGA-II','DCR']
def choix():
    """même règle que PROTOCOLE.md, sur C18, C23, C51 (30 exécutions de confirmation ; NSGA-II standard seul)"""
    R={}
    for f in 'abc': R.update(pickle.load(open(f'../../deuxieme-serie/donnees/conf_{f}.pkl','rb')))
    MM=[m for m in M if m!='NSGA-II'];o=[]
    for x in ('C18','C23','C51'):
        js=min(f[0][:,0].min() for m in MM for f in R[x,m])
        med=lambda m:np.median([f[0][:,0].min() for f in R[x,m]])
        for niv,L in (('PSO',1.05*med(MM[0])),('NSGA',1.05*med('Deb_5_100_1')),('fin',1.05*js)):
            for m in MM:
                c=[]
                for s,(F,P) in enumerate(R[x,m]):
                    k=np.flatnonzero(F[:,0]<=L)
                    if len(k): i=k[np.argmin(F[k,1])];c.append((F[i,1],s,F[i,0],tuple(P[i])))
                c.sort()
                o.append(dict(sys=x,niv=niv,m=m,n=len(c),L=L,**(dict(zip(('cout','run','mse','x'),c[(len(c)-1)//2])) if len(c)>=10 else {})))
    return o
class Circuit:
    """y[n] = Σ b x[n-i] + Σ a y[n-1-i], tout en entiers"""
    def __init__(s,sys,x):
        nb=plant(sys)[1];x=np.array(x);s.b0=x[:nb];s.a0=-x[nb:]
        s.cout,s.err,FBa,FBb,s.V,s.fx,s.fz,s.IBz=falloc(s.a0,s.b0,E)
        s.V=int(s.V);s.wx=8+int(s.fx);s.wz=int(s.IBz+s.fz);s.wa=int(s.IBz)+s.V
        s.c=[]   # (signal, retard, entier, bits de fraction, largeur)
        for sig,v,f in (('x',s.b0,FBb),('y',s.a0,FBa)):
            for i in range(len(v)):
                k=int(np.floor(v[i]*2.**f[i]+.5))
                # un coefficient comme 0,99998 est arrondi à 1 : le modèle compte alors un bit de moins que nécessaire
                w=max(int(ib(abs(v[i]))+f[i]),(k if k>=0 else -k-1).bit_length()+1);s.c.append((sig,i,k,int(f[i]),w))
        s.nb=nb;s.na=len(s.a0)
    def cle(s): return (s.nb,s.V,s.fx,s.fz,s.wx,s.wz,s.wa,tuple(s.c))
    def simule(s,xi):
        xs=[0]*s.nb;ys=[0]*s.na;o=[]
        def r(v,d): return v<<-d if d<=0 else (v+(1<<(d-1)))>>d
        for x in xi:
            xs=[x]+xs[:-1]
            t=sum(r(k*(xs if g=='x' else ys)[i],(s.fx if g=='x' else s.fz)+f-s.V) for g,i,k,f,_ in s.c)
            y=r(t,s.V-s.fz);assert -(1<<(s.wz-1))<=y<(1<<(s.wz-1)),'débordement'
            ys=[y]+ys[:-1];o.append(y)
        return o
    def ideal(s,xi):
        from scipy.signal import lfilter
        return lfilter(s.b0,np.r_[1,-s.a0],np.array(xi)*2.**-s.fx)
    def pire(s,n=400):
        """entrée ±100 qui maximise |y| au dernier échantillon"""
        d=np.zeros(n);d[0]=1
        from scipy.signal import lfilter
        return np.where(lfilter(s.b0,np.r_[1,-s.a0],d)[::-1]>=0,100,-100)
def csd(k):
    o=[];i=0
    while k:
        if k&1: d=2-(k%4);o.append((i,d));k-=d
        k>>=1;i+=1
    return o
def verilog(C,style,nom='filtre'):
    p=[];d=[];b=[];t=[]
    for j,(g,i,k,f,w) in enumerate(C.c):
        ws=C.wx if g=='x' else C.wz;sig=f'{g}{i}';F=C.fx if g=='x' else C.fz
        if style=='prog': p.append(f'  input signed [{w-1}:0] c{j}, // {k} / 2^{f}');e=f'{sig} * c{j}'
        elif k==0: continue
        elif style=='const': e=f"{sig} * {'-' if k<0 else ''}{w+1}'sd{abs(k)}"
        else: e=None
        wp=ws+w+1;sh=F+f-C.V
        b.append(f'  wire signed [{wp-1}:0] p{j}; // {k} / 2^{f}')
        if e: b.append(f'  assign p{j} = {e};')
        else:
            b.append(f'  wire signed [{wp-1}:0] e{j} = {sig};')
            q=sorted(csd(k),key=lambda z:-z[1]);b.append(f'  assign p{j} = '+' '.join(('+' if s>0 else '-')+f' (e{j} <<< {n})' for n,s in q).lstrip('+ ')+';')
        if sh>0:
            b.append(f"  wire signed [{wp}:0] r{j} = p{j} + {wp+1}'sd{1<<(sh-1)};") if sh-1<wp else 0
            b.append(f'  wire signed [{C.wa-1}:0] t{j} = r{j} >>> {sh};')
        else:
            b.append(f'  wire signed [{C.wa-1}:0] e_{j} = p{j};');b.append(f'  wire signed [{C.wa-1}:0] t{j} = e_{j} <<< {-sh};')
        t.append(f't{j}')
    dv=C.V-C.fz;b.append(f'  wire signed [{C.wa-1}:0] s = '+(' + '.join(t) or '0')+';')
    if dv>0: b+= [f"  wire signed [{C.wa-1}:0] sr = s + {C.wa}'sd{1<<(dv-1)};",f'  wire signed [{C.wz-1}:0] yn = sr >>> {dv};']
    else: b.append(f'  wire signed [{C.wz-1}:0] yn = {{s, {{{-dv}{{1\'b0}}}}}};' if dv<0 else f'  wire signed [{C.wz-1}:0] yn = s;')
    rg=[f'  reg signed [{C.wx-1}:0] x{i};' for i in range(C.nb)]+[f'  reg signed [{C.wz-1}:0] y{i};' for i in range(C.na)]
    L=[f'x{i}' for i in range(C.nb)];Y=[f'y{i}' for i in range(C.na)]
    sq=[f'      {q} <= 0;' for q in L+Y];mv=[f'      {q} <= {r};' for q,r in zip(L,['x']+L[:-1])]+[f'      {q} <= {r};' for q,r in zip(Y,['yn']+Y[:-1])]
    return '\n'.join([f'// x : {C.wx} bits dont {C.fx} de fraction ; y : {C.wz} bits dont {C.fz} de fraction ; accumulateur : {C.V} bits de fraction',
      f'module {nom} (','  input clk, input rst,',*p,f'  input signed [{C.wx-1}:0] x,',f'  output signed [{C.wz-1}:0] y',');',*rg,*b,'  assign y = y0;',
      '  always @(posedge clk)','    if (rst) begin',*sq,'    end else begin',*mv,'    end','endmodule',''])
def banc(C,style,n):
    cs=''.join(f"    .c{j}({'-' if k<0 else ''}{w+1}'sd{abs(k)}),\n" for j,(g,i,k,f,w) in enumerate(C.c)) if style=='prog' else ''
    return f"""`timescale 1ns/1ps
module tb;
  reg clk = 0, rst = 1; reg signed [{C.wx-1}:0] x = 0; wire signed [{C.wz-1}:0] y;
  reg signed [31:0] m [0:{n-1}]; integer i;
  filtre dut (.clk(clk), .rst(rst),\n{cs}    .x(x), .y(y));
  always #50 clk = ~clk;
  initial begin
    $readmemh("x.hex", m);
    repeat (4) @(negedge clk); rst = 0;
    for (i = 0; i < {n} + 1; i = i + 1) begin x = i < {n} ? m[i] : 0; @(negedge clk); if (i > 0) $display("%0d", y); end
    $finish;
  end
endmodule
"""
