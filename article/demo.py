"""Essai rapide : DCR (méthode proposée) et Q-NSGA-II sur un système. Usage : python demo.py [système] [graine]
Systèmes : Ex1 à Ex4 (D1 à D4 dans l'article), B1 à B15. Budget de l'article : 20 000 évaluations par méthode."""
import sys
import passe
if __name__=='__main__':
    x=sys.argv[1] if len(sys.argv)>1 else 'B3';s=int(sys.argv[2]) if len(sys.argv)>2 else 0
    for m in('Q-NSGA-II','DCR'):
        _,(F,X),t=passe.one((x,m,s));print(f'\n{m} sur {x}, graine {s} : {len(F)} filtres en {t:.0f} s\n   MSE J       coût   coefficients [b0.. a1..], avec A(z) = 1 + somme a_j z^-j')
        for (J,c),y in zip(F,X): print(f'   {J:.3e} {c:6.0f}  ',' '.join(f'{v:.6g}' for v in y))
