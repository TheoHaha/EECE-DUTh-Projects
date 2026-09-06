import argparse
import random

import networkx as nx

def compute_maxcut(G):
    # Implement your maxcut algorithm
    n = len(G.nodes)
    middle = int(n / 2)
    A = list(range(0, middle))
    B = list(range(middle, n))
    all = list(range(0,n))
    random.shuffle(all)
    partition_A = all[0:middle]
    partition_B = all[middle:n]

    return partition_A, partition_B

parser=argparse.ArgumentParser()

G = nx.read_weighted_edgelist('maxcut_challenge_graph.edgelist', nodetype=int)
parser.add_argument('-print_partition', action='store_true', help='Print the partition A, B')

A, B = compute_maxcut(G)
cut_size = nx.algorithms.cut_size(G, A, weight='weight')
if cut_size >= 2600000:
    print(True)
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