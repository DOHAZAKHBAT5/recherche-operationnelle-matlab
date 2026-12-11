function [c, Liste] = predecesseurs(s, M)
c = 0;
Liste = [];
J = length(M(:,s));
for j = 1:J
    if M(j,s) ~= 0
        c = c + 1;
        Liste = [Liste j];
    end
end
end
