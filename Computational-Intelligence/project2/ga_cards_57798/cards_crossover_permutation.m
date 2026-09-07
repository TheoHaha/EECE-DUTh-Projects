function xoverKids  = cards_crossover_permutation(parents,options,NVARS,FitnessFcn,thisScore,thisPopulation)
% there is no actual crossover happening here because each card must appear only once on each child
nKids = length(parents)/2;
xoverKids = cell(nKids,1);
index = 1; 
 
for i=1:nKids
    parent = thisPopulation{parents(index)};
    index = index + 2;
    [x1,x2,~,~] = cards_calculate_fitness(parent);

    child = parent;
    
    % if the sum of cards 1-5 is bigger than the sum of 6-10, swap those
    % sets of cards with each other (and leave 11-15 intact)
    if (x1 < x2)
        child(1:5) = parent(6:10);
        child(6:10) = parent(1:5);
    else
    % else flip a randomly selected section of the chosen parent
        p1 = ceil((length(parent)-1) * rand); 
        p2 = p1 + ceil((length(parent)-p1-1) * rand);
        child(p1:p2) = fliplr(child(p1:p2)); 
    end

    xoverKids{i} = child;
end