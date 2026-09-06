import networkx as nx
from moran_challenge_support import Player

import random
from collections import Counter

class PlayerOmada04(Player):
    def initialize(self, game_info, player_id, my_type, player_seed) -> None:
        # This function is called once before the game starts.
        # Can be used for initializing auxiliary data of the player
        self.name = 'omada04'
        self.version = '1.0'
        self.game_info = game_info
        self.id = player_id
        self.my_type = my_type
        self.player_seed = player_seed
        self.rng = random.Random(self.player_seed)

    def move(self, node) -> int:
        # This function is called everytime player b has been selected for a move

        neighbors = self.game_info.g.neighbors(node)
        list_of_neighbors = list(neighbors)
        node_types = nx.get_node_attributes(self.game_info.g, "types")

        targets = [v for v in list_of_neighbors if node_types[v] != self.my_type]
        
        node = None

        if targets:
            node = max(targets, key=lambda item: self.game_info.g.degree(item))
            
            # find how many nodes each node type has
            node_count = Counter(node_types.values())
            node_count_rank = sorted(node_count.items(), key=lambda kv: kv[1], reverse=True)

            # find how many nodes each node type has taken from us
            history = self.game_info.history
            took_from_me = [move.player_type for move in history if move.type_from==self.my_type]
            revenge_count = Counter(took_from_me)
            revenge_count_rank = sorted(revenge_count.items(), key=lambda kv: kv[1], reverse=True)
            
            # if we are the winning player, choose target based on the revenge count
            if node_count_rank[0][0] == self.my_type:
                chosen_rank = revenge_count_rank
            # else, choose target based on the node count
            else:
                chosen_rank = node_count_rank
            
            # choose a target that belongs to the highest rank and has the best degree
            for t,c in chosen_rank:
                if t != self.my_type:
                    specific_targets = [v for v in list_of_neighbors if node_types[v]==t]
                    if specific_targets:
                        node = max(specific_targets, key=lambda item: self.game_info.g.degree(item))
                        return node
        
        return node