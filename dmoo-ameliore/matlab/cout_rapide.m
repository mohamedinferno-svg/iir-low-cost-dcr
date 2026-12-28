function [cout, err_z, FBa, FBb, FBs, FB_x, FBz, IB_z] = cout_rapide(a, b, E, X)
% Meme calcul que iir_filter_IB_FB_ERR_COST.m, sans objets fi (beaucoup plus rapide).
% a : coefficients de retour, convention y(n) = somme b*x + somme a*y (donc a = -a_filtre)
% b : numerateur ; E : erreur requise ; X : amplitude maximale de l'entree (100 dans le code d'origine)
if nargin < 4, X = 100; end
a = a(:)'; b = b(:)'; la = numel(a); lb = numel(b); w = 150; e = E/1000;
FBa = zeros(1,la); FBb = zeros(1,lb); FBs = 0; FB_x = 0; FBz = 0; IB_z = 0; cout = 1e9; err_z = 1e9;
if any(abs(roots([1 -a])) >= 0.9995), return; end
% portee de la sortie
Nh = 1024;
while true
    c = filter(b, [1 -a], [1 zeros(1,Nh-1)]);
    if max(abs(c(end-la+1:end))) < 1e-13 || Nh >= 20000, break; end
    Nh = 2*Nh;
end
R = X*sum(abs(c));
U = fix(-log2(E/(R*la + lb*X))) - 1;
while true
    FBa = U*(mod(abs(a),1) ~= 0); FBb = U*(mod(abs(b),1) ~= 0);
    S = suites(a, b, arr(a,FBa), arr(b,FBb), X, Nh);
    [ez, sA, q] = erreur(S, la, lb, U, U, U, E, w, e);
    if ez <= E, break; end
    U = U + 1; if U > 45, return; end
end
for i = 1:la, FBa(i) = reduire(a(i), FBa(i)); end
for i = 1:lb, FBb(i) = reduire(b(i), FBb(i)); end
V = ceil(abs(log2((E-q)/(sA*(la+lb+1))) - 1));
fx = U; fz = U;
er = @(fx,fz) erreur(S, la, lb, V, fx, fz, E, w, e);
while er(fx,fz) <= E, fx = fx-1; fz = fz-1; end
fx = fx+1; fz = fz+1;
while er(fx,fz) <= E, fz = fz-1; end
fz = fz+1;
while er(fx,fz) <= E, fx = fx-1; end
fx = fx+1; err_z = er(fx,fz);
% cout : Eq. (8) + largeurs des interconnexions
IBx = max(fix(log2(X))+2, 1); IB_z = floor(log2(R))+2; FBs = V; FB_x = fx; FBz = fz;
if IBx+fx < 1 || IB_z+fz < 1, return; end        % largeur de signal nulle ou negative : solution invalide
cout = 0;
for i = 1:lb
    cout = cout + (IBx+fx)*(ib(b(i))+FBb(i));
    if i < lb-1
        cout = cout + max(ib(b(i)*X), ent(sum(abs(b(i+1:lb)))*X,0)) + V + fx + FBb(i) + 2*V;
    elseif i == lb-1
        cout = cout + max(ib(b(i)*X), ib(b(i+1)*X)) + V + fx + FBb(i) + V;
    end
end
for i = 1:la
    cout = cout + (IB_z+fz)*(ib(a(i))+FBa(i));
    if i < la-1
        cout = cout + max(ib(a(i)*R), ent(sum(abs(a(i+1:la)))*R,1)) + V + fz + FBa(i) + 2*V;
    elseif i == la-1
        cout = cout + max(ib(a(i)*R), ib(a(i+1)*R)) + V + fz + FBa(i) + V;
    end
end
cout = cout + max(ent(sum(abs(a))*R,1), ent(sum(abs(b))*X,0)) + V + 2*V;
end

function y = arr(x, f), y = floor(x.*2.^f + 0.5)./2.^f; end
function n = ib(x), if x == 0, n = 1; else, n = max(floor(log2(abs(x)))+2, 1); end, end
function n = ent(s, tronque)
if s == 0, n = 1; elseif tronque, n = fix(log2(s))+2; else, n = floor(log2(s))+2; end
end
function f = reduire(x, f)
v = arr(x,f); if v == 0, f = 0; return; end
while f > 0 && arr(v,f-1) == v, f = f-1; end
end
function S = suites(a, b, af, bf, X, Nh)
d = [1 zeros(1,Nh-1)];
c = filter(b,[1 -a],d); cf = filter(bf,[1 -af],d); A = filter(1,[1 -af],d);
S.G = cumsum(abs(c-cf))*X; S.C = cumsum(abs(cf)); S.S = cumsum(abs(A)); S.m = Nh;
end
function [ez, sA, q] = erreur(S, la, lb, V, fx, fz, E, w, e)
kx = 2^-(fx+1); kz = 2^-(fz+1); kv = 2^-(V+1); n = w+1;
while true
    i = min(n,S.m); q = S.G(i) + kx*S.C(i); sA = S.S(i);
    ez = q + sA*(kz + kv*(min(la,n-1)+min(lb,n)));
    if ~(ez <= E), return; end
    j = n-w;
    if j == 1, zj = kv + kz*(fz < V); else, zj = kz + kv*(min(la,j-1)+min(lb,j)); end
    if ez - (S.G(j) + kx*S.C(j) + S.S(j)*zj) < e, return; end
    n = n+1;
end
end
