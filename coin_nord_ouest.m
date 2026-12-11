function A = coin_nord_ouest(offre, demande)
n = length(offre);
m = length(demande);
A = zeros(n, m);
i = 1;
j = 1;
while i <= n && j <= m
    A(i,j) = min(offre(i), demande(j));
    if offre(i) < demande(j)
        demande(j) = demande(j) - offre(i);
        i = i + 1;
    else
        offre(i) = offre(i) - demande(j);
        j = j + 1;
    end
end
end
