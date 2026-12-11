function a = longueur_chemin(L, M)
a = 0;
J = length(L) - 1;
for i = 1:J
    x = L(i);
    y = L(i+1);
    if M(x,y) == -1
        a = -1;
        return;
    else
        a = a + M(x,y);
    end
end
end
