function distance = dijkstra(M, source, destination)
n = length(M);
distances = inf(1, n);
distances(source) = 0;
visited = false(1, n);
for i = 1:n
    d = distances;
    d(visited) = inf;
    [dmin, u] = min(d);
    if dmin == inf
        break;
    end
    visited(u) = true;
    for v = 1:n
        if M(u, v) ~= inf && ~visited(v)
            alt = distances(u) + M(u, v);
            if alt < distances(v)
                distances(v) = alt;
            end
        end
    end
end
distance = distances(destination);
end
