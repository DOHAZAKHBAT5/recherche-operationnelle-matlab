# Recherche opérationnelle avec MATLAB

Travaux pratiques de recherche opérationnelle réalisés en MATLAB : graphes, plus courts chemins, flot maximal et problème de transport.

## TP 1 : graphes

Représentation d'un graphe par sa matrice d'adjacence, recherche des successeurs, des prédécesseurs et des voisins d'un sommet, puis calcul de la longueur d'un chemin dans un graphe pondéré.

## TP 2 : plus courts chemins

Implémentation des algorithmes de Dijkstra et de Ford-Bellman, testés sur un graphe de 10 sommets. Les deux méthodes donnent les mêmes distances depuis le sommet 1, avec un plus court chemin de longueur 10 jusqu'au sommet 10.

## TP 3 : flot maximal

Implémentation de l'algorithme de Ford-Fulkerson : on cherche un chemin où il reste de la capacité, on y envoie le maximum possible, et on recommence jusqu'à ce qu'il n'y ait plus de chemin. Sur le réseau d'exemple, le flot maximal vaut 23.

## TP 4 : problème de transport

Répartition des livraisons de trois villes vers quatre entrepôts au coût minimal. La méthode du coin nord-ouest donne une première solution de coût 480 900. La méthode de Balas-Hammer (Vogel) donne une solution de coût 383 300, qui est ici la solution optimale.

