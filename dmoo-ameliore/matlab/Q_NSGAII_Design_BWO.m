function [front, coeffs, bits] = Q_NSGAII_Design_BWO(B, A, nb, na, E, budget, graine)
% NSGA-II sur coefficients quantifies, a partir de NSGAII_Design_BWO.m
%   B, A    : numerateur et denominateur du systeme inconnu (A(1) = 1)
%   nb, na  : nombre de coefficients b0..  et a1..  du filtre
%   E       : erreur requise (0.1 ou 0.01) ; budget : nombre total d'evaluations (20000)
%   front   : [MSE cout] des solutions non dominees ; coeffs : [b a], avec A(z) = 1 + somme a_j z^-j
%   bits    : nombre de bits fractionnaires de chaque coefficient
% Differences avec l'ancien code :
%   1. MSE attendue calculee exactement : plus de tirage aleatoire dans la fonction objectif
%   2. phase MSE par moindres carres separables, toujours stable (coefficients de reflexion)
%   3. la population initiale contient la meilleure solution arrondie sur 0 a 16 bits ; chaque gene est une valeur quantifiee ; les operateurs retirent, ajoutent ou changent des bits
%   4. a la fin, les coefficients sont remplaces par leur valeur realisee et reevalues
%   5. selection de Pareto seule, sans poids v1 et v2
if nargin < 6, budget = 20000; end
if nargin >= 7, rng(graine); end
N = 100; sigma2 = 0.25; P = 100; D = nb+na;
W = sigma2*(N-(0:N-1)')/N;                       % poids exacts de la MSE attendue (100 echantillons)
h = filter(B, A, [1; zeros(N-1,1)]);
% ---------- phase 1 : MSE seule (10 % du budget) ----------
b1 = round(budget/10); S = []; fS = []; n = 0;
while n < b1
    t = atanh(1.9*rand(1,na)-0.95); [r,x] = residu(t,nb,h,W); n = n+1; f = r'*r; lam = 1e-2;
    for it = 1:60
        J = zeros(N,na);
        for q = 1:na, u = t; u(q) = u(q)+1e-6; J(:,q) = (residu(u,nb,h,W)-r)/1e-6; end
        n = n+na; G = J'*J; g = J'*r; ok = false; f0 = f;
        for essai = 1:6
            u = t - ((G + lam*diag(diag(G)+1e-9))\g)'; u = min(max(u,-4),4);
            [r2,x2] = residu(u,nb,h,W); n = n+1;
            if r2'*r2 < f, t = u; r = r2; x = x2; f = r2'*r2; lam = max(lam/5,1e-9); ok = true; break; end
            lam = 5*lam;
        end
        if ~ok || f0-f < 1e-6*f0 || n >= b1, break; end
    end
    S = [S; x]; fS = [fS; f];
end
[fS,o] = sort(fS); S = S(o(1:min(20,end)),:);
% ---------- phase 2 : population initiale ----------
% a) meilleure solution de la phase 1, arrondie sur 0 a 16 bits (avec et sans recalcul de b)
X = zeros(P,D); C = zeros(P,D); F = zeros(P,2); n0 = 0;
for c0 = 0:16
    y = arr(S(1,:),c0);
    if stable(y(nb+1:end))
        for r = 1:2
            if r == 2, y(1:nb) = arr(ajuster_b(y(nb+1:end),nb,h,W),c0); end
            n0 = n0+1; X(n0,:) = y; C(n0,:) = c0; F(n0,:) = objectifs(y,nb,h,W,E);
        end
    end
end
% b) autres bonnes solutions, arrondies sur 1 a 15 bits avec un nombre de bits propre a chaque coefficient
for i = n0+1:P
    Sp = S;
    while true
        k = floor((i-1)/13)+1; x = Sp(randi(min(size(Sp,1),k)),:);
        c = min(16,max(1, 2+mod(i-1,13)+randi(3,1,D)-2)); y = arr(x,c);
        if stable(y(nb+1:end))
            y(1:nb) = arr(ajuster_b(y(nb+1:end),nb,h,W), c(1:nb)); break;
        end
        Sp = Sp + 1e-3*randn(size(Sp));
    end
    X(i,:) = y; C(i,:) = c; F(i,:) = objectifs(y,nb,h,W,E);
end
ev = n+P; HF = F; HX = X; HC = C;
% ---------- phase 3 : NSGA-II ----------
while ev < budget
    Y = zeros(P,D); Cy = Y; G = zeros(P,2);
    for i = 1:P
        essais = 0;
        while true
            essais = essais+1; p = min(randi(P),randi(P)); q = randi(P); y = X(p,:); c = C(p,:);
            if rand < 0.5, m = rand(1,D) < 0.5; y(m) = X(q,m); c(m) = C(q,m); end
            for k = 1:(1+(rand<0.5)+(rand<0.2))
                j = randi(D); u = rand;
                if u < 0.35                       % retirer des bits
                    c(j) = max(0,c(j)-randi(3)); y(j) = arr(y(j),c(j));
                elseif u < 0.55                   % affiner
                    c(j) = min(16,c(j)+randi(2)); y(j) = y(j)+(randi(3)-2)*2^-c(j);
                elseif u < 0.95                   % deplacer d'un ou deux LSB
                    y(j) = y(j)+(2*randi(2)-3)*2^-c(j)*(1+(rand<0.2));
                else                              % exploration
                    y(j) = arr(y(j)+0.2*randn,c(j));
                end
                y(j) = min(2,max(-2,y(j)));
            end
            if ~stable(y(nb+1:end)), continue; end
            if rand < 0.4, y(1:nb) = arr(ajuster_b(y(nb+1:end),nb,h,W), c(1:nb)); end
            if essais > 20 || ~any(all(bsxfun(@eq,X,y),2)), break; end
        end
        Y(i,:) = y; Cy(i,:) = c; G(i,:) = objectifs(y,nb,h,W,E);
    end
    ev = ev+P; HF = [HF; G]; HX = [HX; Y]; HC = [HC; Cy];
    Z = [X;Y]; Cz = [C;Cy]; Fz = [F;G]; o = selection(Fz,P); X = Z(o,:); C = Cz(o,:); F = Fz(o,:);
end
[~,o] = sortrows(HF,[1 2]); m = inf; k = [];
for i = o', if HF(i,2) < m, m = HF(i,2); k(end+1) = i; end, end
front = HF(k,:); coeffs = HX(k,:); bits = HC(k,:);
% ---------- reparation : le filtre realise doit etre exactement le filtre evalue ----------
g = true(size(front,1),1);
for i = 1:size(front,1)
    for r = 1:4
        x = coeffs(i,:); [~,~,FBa,FBb] = cout_rapide(-x(nb+1:end), x(1:nb), E); y = arr(x,[FBb FBa]);
        bits(i,:) = [FBb FBa];
        if isequal(x,y), break; end
        coeffs(i,:) = y;
        if ~stable(y(nb+1:end)), break; end
        front(i,:) = objectifs(y,nb,h,W,E);
    end
    g(i) = isequal(x,y);
end
front = front(g,:); coeffs = coeffs(g,:); bits = bits(g,:);
[~,o] = sortrows(front,[1 2]); m = inf; k = [];
for i = o', if front(i,2) < m, m = front(i,2); k(end+1) = i; end, end
front = front(k,:); coeffs = coeffs(k,:); bits = bits(k,:);
end

function f = objectifs(x, nb, h, W, E)
y = filter(x(1:nb), [1 x(nb+1:end)], [1; zeros(numel(h)-1,1)]);
f = [sum(W.*(h-y).^2), cout_rapide(-x(nb+1:end), x(1:nb), E)];
end
function y = arr(x, f), y = floor(x.*2.^f+0.5)./2.^f; end
function s = stable(a)
c = a; s = false;
for i = numel(c):-1:1
    k = c(i); if abs(k) >= 0.999, return; end
    t = c(1:i-1); c(1:i-1) = (t - k*fliplr(t))/(1-k^2);
end
s = true;
end
function a = refl2a(k)
a = [];
for i = 1:numel(k), a = [a + k(i)*fliplr(a), k(i)]; end
end
function b = ajuster_b(a, nb, h, W)               % b optimal pour a fixe
N = numel(h); g = filter(1,[1 a],[1; zeros(N-1,1)]); M = zeros(N,nb);
for i = 1:nb, M(i:N,i) = g(1:N-i+1); end
q = sqrt(W); b = min(2,max(-2, (bsxfun(@times,M,q)\(q.*h))'));
end
function [r, x] = residu(t, nb, h, W)
a = refl2a(0.98*tanh(t)); b = ajuster_b(a,nb,h,W);
r = sqrt(W).*(filter(b,[1 a],[1; zeros(numel(h)-1,1)])-h); x = [b a];
end
function out = selection(F, P)                    % rang puis distance d'encombrement
[~,o] = sortrows(F,[1 2]); o = o'; out = [];
while numel(out) < P
    m = inf; fr = [];
    for i = o, if F(i,2) < m, m = F(i,2); fr(end+1) = i; end, end
    o = o(~ismember(o,fr)); L = numel(fr);
    if numel(out)+L > P
        d = inf(1,L); l = log(F(fr,1))'; c = F(fr,2)'; 
        if L > 2, d(2:L-1) = (l(3:L)-l(1:L-2))/(l(L)-l(1)+eps) + (c(1:L-2)-c(3:L))/(c(1)-c(L)+eps); end
        [~,s] = sort(d,'descend'); fr = fr(s(1:P-numel(out)));
    end
    out = [out fr];
end
end
