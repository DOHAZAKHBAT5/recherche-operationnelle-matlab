function [flotmax, Mf] = ford_fulkerson(Md, Mf, Si, Sf)
flotmax = 0;
chemin = chemin_augmentant(Md, Mf, Si, Sf);
while ~isempty(chemin)
    alpha = inf;
    for i = 1:length(chemin)-1
        x = chemin(i);
        y = chemin(i+1);
        alpha = min(alpha, Md(x,y) - Mf(x,y));
    end
    for i = 1:length(chemin)-1
        x = chemin(i);
        y = chemin(i+1);
        Mf(x,y) = Mf(x,y) + alpha;
        Mf(y,x) = Mf(y,x) - alpha;
    end
    flotmax = flotmax + alpha;
    chemin = chemin_augmentant(Md, Mf, Si, Sf);
end
Mf = max(Mf, 0);
end
