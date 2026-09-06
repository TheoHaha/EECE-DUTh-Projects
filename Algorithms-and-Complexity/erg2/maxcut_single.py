from ast import Return
from copy import copy
from tempfile import tempdir
import networkx as nx
import random

def create_weighted_graph(n, p, max_weight = 10, seed=None):
    G = nx.gnp_random_graph(n, p, seed=seed, directed=False)

    rng = random.Random(seed)
    for (u, v, w) in G.edges(data=True):
        w['weight'] = rng.randint(1, max_weight)

    return G

def total_weight_of_sides(G, v, A, B):
    sum_own_side = 0
    sum_other_side = 0
    
    if v in A:
        for edge in G.edges(v,'weight'):
            if edge[1] in A:
                sum_own_side += edge[2]
    elif v in B:
        for edge in G.edges(v,'weight'):
            if edge[1] in B:
                sum_own_side += edge[2]
    
    return sum_own_side, sum_other_side

def local_search_maxcut(G, A, B, seed):
    # Random Number Generator
    rng = random.Random(seed)

    # max_iters = 50
    done = 0
    count = 0

    oldA = A.copy()
    oldB = B.copy()

    while done == 0:
        count += 1
        node = rng.sample(list(G),1)[0]

        newA = oldA.copy()
        newB = oldB.copy()

        if node in oldA:
            newA.remove(node)
            newB.append(node)
        else:
            newB.remove(node)
            newA.append(node)

        print(oldA, oldB)
        print(newA, newB)

        oldSum = evaluate(G, oldA, oldB)
        newSum = evaluate(G, newA, newB)

        if oldSum < newSum:
            oldA = newA.copy()
            oldB = newB.copy()
        else:
            done = 1
    
    return newA, newB

def evaluate(G, A, B):
    sum_A = 0
    sum_B = 0
    
    for edge in G.edges(A,'weight'):
        if edge[1] in A:
            sum_A += edge[2]
    
    for edge in G.edges(B,'weight'):
        if edge[1] in B:
            sum_B += edge[2]
    
    return sum_A + sum_B

def check_cut_value(G, A, B, threshold):
    cut_value = nx.algorithms.cut_size(G, A, weight='weight')
    if cut_value >= threshold:
        return str(True)
    else:
        return f'The cut_value is {cut_value} but should be at least {threshold}.'

G = create_weighted_graph(12, 0.7, seed=12)

# Create a random partition (partition_A, partition_B)
# Complete the code

# Run local search
# A, B = local_search_maxcut(G, partition_A, partition_B, seed=123)

# Check the value
# print(check_cut_value(G, A, B, 199))
