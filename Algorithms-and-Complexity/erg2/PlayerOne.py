from moran_support import Player
import networkx as nx
import random

class PlayerOne(Player):
    def initialize(self, game_info, player_id, my_type, player_seed) -> None:
        # This function is called once before the game starts.
        # Can be used for initializing auxiliary data of the player
        self.name = 'Omada 4'
        self.version = '0.1'

        self.game_info = game_info
        self.player_id = player_id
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
            target_centralities = [nx.closeness_centrality(self.game_info.g, v) for v in targets]
            best_centrality = target_centralities.index(max(target_centralities))
            best_node = targets[best_centrality]
            node = best_node
        return node