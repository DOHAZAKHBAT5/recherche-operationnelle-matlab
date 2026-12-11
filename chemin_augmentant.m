function chemin = chemin_augmentant(Md, Mf, Si, Sf)
n = length(Md);
pred = zeros(1, n);
pred(Si) = Si;
file = Si;
while ~isempty(file)
    u = file(1);
    file(1) = [];
    for v = 1:n
        if pred(v) == 0 && Md(u,v) > Mf(u,v)
            pred(v) = u;
            file(end+1) = v;
        end
    end
end
chemin = [];
if pred(Sf) == 0
    return;
end
chemin = Sf;
while chemin(1) ~= Si
    chemin = [pred(chemin(1)) chemin];
end
end
