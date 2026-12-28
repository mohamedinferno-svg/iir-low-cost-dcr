% Lance Q-NSGA-II sur les quatre exemples. Copier ces trois fichiers dans un meme dossier.
clear; clc;
ex(1).B = [-0.3 0.4 -0.5];                  ex(1).A = [1 -1.2 0.5 -0.1];                     ex(1).nb = 2; ex(1).na = 2;
ex(2).B = [1 0 -0.4 0 -0.65 0 0.26];        ex(2).A = [1 0 -0.77 0 -0.8498 0 0.6486];        ex(2).nb = 5; ex(2).na = 4;
ex(3).B = [1 -0.9 0.81 -0.729];             ex(3).A = [1 0.04 0.2775 -0.2101 0.14];          ex(3).nb = 3; ex(3).na = 3;
ex(4).B = ex(2).B;                          ex(4).A = ex(2).A;                               ex(4).nb = 6; ex(4).na = 5;
E = 0.1; budget = 20000; executions = 30;
for k = 1:4
    for s = 1:executions
        [front, coeffs, bits] = Q_NSGAII_Design_BWO(ex(k).B, ex(k).A, ex(k).nb, ex(k).na, E, budget, 1000+s);
        res(k,s).front = front; res(k,s).coeffs = coeffs; res(k,s).bits = bits;
        fprintf('Exemple %d, execution %d : MSE min %.3e, %d solutions\n', k, s, front(1,1), size(front,1));
    end
end
save('resultats_Q_NSGAII.mat','res','ex','E','budget');
