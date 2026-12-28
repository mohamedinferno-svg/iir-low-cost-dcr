import pickle
def load():
    from filt import keep
    R=pickle.load(open('resultats_bruts.pkl','rb'))
    for k in list(R):
        if k[2] in('Q-NSGA-II','sans balayage','sans moindres carrés','sans phase MSE'): R[k]=keep(k[0],k[1],R[k])
    return R
