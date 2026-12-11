function [c, Liste] = successeurs(s, M)
c = 0;
Liste = [];
J = length(M(s,:));
for j = 1:J
    if M(s,j) ~= 0
        c = c + 1;
        Liste = [Liste j];
    end
end
end
