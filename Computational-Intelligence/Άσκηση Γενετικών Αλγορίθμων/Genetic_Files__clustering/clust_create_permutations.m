function pop = clust_create_permutations(NVARS,FitnessFcn,options) 
totalPopulationSize = sum(options.PopulationSize); 
n = NVARS; 
nof_clust = 3;
pop = cell(totalPopulationSize,1); 
for i = 1:totalPopulationSize 
    pop{i} = randi(nof_clust,1,n);  
end