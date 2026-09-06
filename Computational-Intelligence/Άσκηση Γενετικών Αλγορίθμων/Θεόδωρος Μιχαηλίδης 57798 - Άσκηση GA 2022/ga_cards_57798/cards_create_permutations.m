function pop = cards_create_permutations(NVARS,FitnessFcn,options)
% create a population of randomly shuffled decks
totalPopulationSize = sum(options.PopulationSize);
pop = cell(totalPopulationSize,1); 
for i = 1:totalPopulationSize 
    pop{i} = randperm(15); % decks will always have 15 cards so no need for NVARS
end