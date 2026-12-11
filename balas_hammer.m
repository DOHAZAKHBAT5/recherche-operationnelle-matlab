function A = balas_hammer(C, offre, demande)
[n, m] = size(C);
A = zeros(n, m);
lignes = true(1, n);
colonnes = true(1, m);
while any(lignes) && any(colonnes)
    pl = -inf(1, n);
    pc = -inf(1, m);
    for i = find(lignes)
        c = sort(C(i, colonnes));
        if length(c) > 1
            pl(i) = c(2) - c(1);
        else
            pl(i) = c(1);
        end
    end
    for j = find(colonnes)
        c = sort(C(lignes, j));
        if length(c) > 1
            pc(j) = c(2) - c(1);
        else
            pc(j) = c(1);
        end
    end
    [ml, i] = max(pl);
    [mc, j] = max(pc);
    if ml >= mc
        cj = find(colonnes);
        [~, k] = min(C(i, cj));
        j = cj(k);
    else
        ci = find(lignes);
        [~, k] = min(C(ci, j));
        i = ci(k);
    end
    q = min(offre(i), demande(j));
    A(i,j) = q;
    offre(i) = offre(i) - q;
    demande(j) = demande(j) - q;
    if offre(i) == 0
        lignes(i) = false;
    end
    if demande(j) == 0
        colonnes(j) = false;
    end
end
end
