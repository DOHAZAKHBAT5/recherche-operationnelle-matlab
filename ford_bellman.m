function distance = ford_bellman(M, source, destination)
n = length(M);
dist = inf(1, n);
dist(source) = 0;
for i = 1:n-1
    for j = 1:n
        for k = 1:n
            if M(j, k) ~= inf && dist(j) + M(j, k) < dist(k)
                dist(k) = dist(j) + M(j, k);
            end
        end
    end
end
distance = dist(destination);
end
