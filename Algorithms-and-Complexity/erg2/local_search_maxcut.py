import random

def local_search_maxcut(G, A, B, seed):
    rng = random.Random(seed)
    
    max_iters = 100
    count = 0
    max_same_results = 25
    same_result_count = 0

    oldA = A.copy()
    oldB = B.copy()

    while not (count > max_iters or same_result_count > max_same_results):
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

        oldSum = evaluate(G, oldA, oldB)
        newSum = evaluate(G, newA, newB)

        if oldSum < newSum:
            oldA = newA.copy()
            oldB = newB.copy()
            same_result_count = 0
        else:
            same_result_count += 1
    
    return oldA, oldB

def evaluate(G, A, B):
    graphWeight = G.size(weight='weight')

    sum_A = 0
    sum_B = 0
    
    for edge in G.edges(A,'weight'):
        if edge[1] in A:
            sum_A += edge[2]

    for edge in G.edges(B,'weight'):
        if edge[1] in B:
            sum_B += edge[2]
    
    return graphWeight - (sum_A + sum_B)