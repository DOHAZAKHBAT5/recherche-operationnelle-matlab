function [n, Liste] = voisins(s, M)
[~, L1] = successeurs(s, M);
[~, L2] = predecesseurs(s, M);
Liste = unique([L1 L2]);
Liste(Liste == s) = [];
n = length(Liste);
end
