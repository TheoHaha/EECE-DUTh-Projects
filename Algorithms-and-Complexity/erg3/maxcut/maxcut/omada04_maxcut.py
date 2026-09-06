import argparse
import random

import networkx as nx

SEED = 2022

def compute_maxcut(G):
    A,B = create_random_partitions(G, seed=SEED)

    rng = random.Random(SEED)
    
    max_iters = 2000
    count = 0
    max_same_results = 100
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

        oldSum = nx.algorithms.cut_size(G, oldA, weight='weight') + nx.algorithms.cut_size(G, oldB, weight='weight')
        newSum = nx.algorithms.cut_size(G, newA, weight='weight') + nx.algorithms.cut_size(G, newB, weight='weight')

        if oldSum < newSum:
            oldA = newA.copy()
            oldB = newB.copy()
            same_result_count = 0
        else:
            same_result_count += 1
    
    if count >= max_iters:
        print("Max iterations reached")
        
    if same_result_count >= max_same_results:
        print("Many same results in a row: ",same_result_count)
    
    print("Job done")
    print("iterations: ",count)

    return oldA, oldB

def create_random_partitions(G,seed):
    rng = random.Random(seed)

    n = len(G.nodes)
    middle = int(n / 2)
    A = list(range(0, middle))
    B = list(range(middle, n))
    all = list(range(0,n))
    rng.shuffle(all)

    partition_A = all[0:middle]
    partition_B = all[middle:n]

    return partition_A, partition_B

parser=argparse.ArgumentParser()

G = nx.read_weighted_edgelist('maxcut_challenge_graph.edgelist', nodetype=int)
parser.add_argument('-print_partition', action='store_true', help='Print the partition A, B')

A, B = compute_maxcut(G)
cut_size = nx.algorithms.cut_size(G, A, weight='weight')
if cut_size >= 2600000:
    print(f'The cut_size is {cut_size}. This is good enough!')
else:
    print(f'The cut_size is {cut_size} but must be at least 2600000')

args=parser.parse_args()
all_flag_values = parser.parse_args()
flag_print_partition = all_flag_values.print_partition
if flag_print_partition:
    print(f'{A=}')
    print(f'{B=}')

file_out = open("output.txt", "w")
file_out.write("A="+str(A))
file_out.write("\n")
file_out.write("B="+str(B))
file_out.close()