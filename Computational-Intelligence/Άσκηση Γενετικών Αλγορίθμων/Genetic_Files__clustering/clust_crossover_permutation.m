function xoverKids  = clust_crossover_permutation(parents,options,NVARS, ... 
    FitnessFcn,thisScore,thisPopulation) 
nKids = length(parents)/2; 
xoverKids = cell(nKids,1); % Normally zeros(nKids,NVARS); 
index = 1; 
 
for i=1:nKids 
    % here is where the special knowledge that the population is a cell 
    % array is used. Normally, this would be thisPopulation(parents(index),:); 
    parent1 = thisPopulation{parents(index)}; 
    index = index + 1; 
    parent2 = thisPopulation{parents(index)};
    index = index + 1;

    xOverPoint = ceil(rand * (length(parent1) - 1));
     % make one child
     child = [ parent1(1:xOverPoint),parent2(( xOverPoint + 1 ):  end )  ];
    xoverKids{i} = child; %[ parent1(1:xOverPoint),parent2(( xOverPoint + 1 ):  end )  ];


    % xoverKids{i} = child; % Normally, xoverKids(i,:); 
end