import pickle,numpy as np,bancs,csv
from algos import *
P={**pickle.load(open('../article/p1.pkl','rb')),**pickle.load(open('../article/p2.pkl','rb'))}
R=pickle.load(open('../heuristique-dcr/r1.pkl','rb'))
# (banc, source, methode, b, a en convention 1+sum a z^-1, MSE publiee)
T=[]
def add(k,s,m,b,a,j): T.append((k,s,m,b,a,j))
for m,a,b,j in [('HSFOADE',.9244,-.2625,1.1107e-2),('SFOA',.9234,-.2850,1.1923e-2),('AOO',.9167,-.2819,1.2492e-2),('MGO',.9081,-.2462,1.1901e-2),('SMA',.9047,-.3084,1.2967e-2)]: add('B1','CMES 2026',m,[b],[-a],j)
for m,a,b,j in [('EAO',.9141,-.2677,1.1122e-2),('SFOA',.9244,-.3287,1.1939e-2),('HO',.8977,-.3144,1.1531e-2),('GWO',.9018,-.3029,1.1808e-2)]: add('B1','Sci Rep 2025',m,[b],[-a],j)
add('B1','Electrica 2023','PS-AOA',[-.3364],[-.9014],None)
for m,v,j in [('EAO',[-.1527,-.3908,-.2133,-.5956],5.1063e-4),('SFOA',[-.1820,-.3784,-.2129,-.5939],5.6675e-4),('HO',[-.1491,-.3424,-.2208,-.5886],5.4722e-4),('GWO',[-.1664,-.3598,-.2090,-.5903],5.6406e-4)]: add('B3','Sci Rep 2025',m,v[2:],[-v[0],-v[1]],j)
for m,v,j in [('EAO',[-.9953,-.8024,-.13,1.0044,.1080,.6193],3.2158e-3),('SFOA',[-.9178,-.7594,-.1099,1.0510,.1257,.7404],3.3732e-3),('HO',[-.9447,-.7115,-.0781,.9826,-.0087,.4943],3.6601e-3),('GWO',[-.8881,-.7072,-.0603,.9592,-.0373,.5925],3.8161e-3)]: add('Ex3','Sci Rep 2025',m,v[3:],[-x for x in v[:3]],j)
for m,v,j in [('HSFOADE',[-.5754,-.6877,-.1,-.0441,.1088,.4978,.8750,.7033,.2215],3.5746e-7),('SFOA',[-.5899,-.6912,-.1072,-.0441,.1085,.4988,.8808,.7123,.2272],4.0915e-7),('AOO',[-.4173,-.6521,-.0230,-.0516,.1084,.4814,.8020,.5930,.1542],3.4069e-6),('MGO',[.0813,-.5364,.2230,-.0801,.1062,.4269,.5680,.2480,-.0603],3.0968e-5),('SMA',[.3061,-.2742,.3197,-.0308,.1250,.4030,.4602,-.0012,-.2920],2.6389e-4)]: add('B6','CMES 2026',m,v[4:],[-x for x in v[:4]],j)
add('Ex2','Electrica 2023','PS-AOA',[.9991,-.0183,.3675,-.0078,-.3737],[-.0033,.0062,.0024,-.8595],None)
Q={'B2':([.05,-.4],[-1.1314,.25]),'B4':([-.2,-.4,.5],[-.6,.25,-.2]),'B5':([1,-.9,.81,-.729],[.04,.2775,-.2101,.14]),'B7':([.1084,.5419,1.0837,1.0837,.5419,.1084],[.9853,.9738,.3864,.1112,.0113]),'B10':([1.],[-1.4,.49])}
for k,(b,a) in Q.items(): add(k,'ordre exact','coef. du systeme',b,a,0.)
out=[]
for k,s,m,b,a,j in T:
    h,nb,na=plant(k)
    assert len(b)==nb and len(a)==na
    best=None
    for sg in (1,-1):
        x=np.r_[b,sg*np.array(a)].astype(float)
        if not stable(x[nb:]): continue
        J=mse(x,nb,h,W)
        if best is None or J<best[0]: best=(J,sg,x)
    J,sg,x=best;c=cost(x,nb,.1);fl=h[N]
    F=P[(k,'DCR')] if k[0]=='B' else R[(k,.1,'DCR')]
    Js=min(f[0][:,0].min() for f in F)
    def ch(lim):
        v=[f[0][f[0][:,0]<=lim,1] for f in F];v=[u.min() for u in v if len(u)];return (np.median(v),len(v)) if v else (np.nan,0)
    # arrondi uniforme des coefficients publies, a MSE <= 1.05 J publie reevalue
    rr=[]
    for f in range(17):
        y=np.floor(x*2.**f+.5)/2.**f
        if stable(y[nb:]): rr.append((mse(y,nb,h,W),cost(y,nb,.1)))
    r0=min([q[1] for q in rr if q[0]<=J*(1+1e-9)]+[c]);r5=min([q[1] for q in rr if q[0]<=1.05*J]+[c])
    d,n=ch(J*(1+1e-9));d5,n5=ch(1.05*J)
    out.append((k,s,m,sg,j,(J-fl),fl,J/Js,c,r0,r5,d,n,d5,n5));print(k,s,m,'sg',sg,'Jpub',j,'J-fl %.4g fl %.3g J/J* %.3f | cout %d arr0 %d arr5 %d | DCR %s(%d) 5%%: %s(%d)'%((J-fl),fl,J/Js,c,r0,r5,d,n,d5,n5))
pickle.dump(out,open('out.pkl','wb'))
