cards = [1 2 3 4 5 6 7 8 9 10 11 12 13 14 15];
n = length(cards);
target = [49 33 12600];

type cards_create_permutations.m 
type cards_crossover_permutation.m 
type cards_mutate_permutation.m 
type cards_fitness.m

FitnessFcn = @(x) cards_fitness(x, target);
options = gaoptimset('PopulationType', 'custom','PopInitRange', ... 
                     [1;n]); 
options = gaoptimset(options,'CreationFcn',@cards_create_permutations, ... 
                             'CrossoverFcn',@cards_crossover_permutation, ... 
                             'MutationFcn',@cards_mutate_permutation, ...
                             'PlotFcn', @gaplotbestf, ... 
                             'Generations',1000,'PopulationSize',60, ... 
                             'StallGenLimit',200,'Vectorized','on'); 
numberOfVariables = n; 
[x,fval,reason,output] = ga(FitnessFcn,numberOfVariables,options)