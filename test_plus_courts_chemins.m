graphe_exemple;
for t = 1:length(M)
    fprintf('Sommet %d : Dijkstra = %g, Ford-Bellman = %g\n', t, dijkstra(M, 1, t), ford_bellman(M, 1, t));
end
