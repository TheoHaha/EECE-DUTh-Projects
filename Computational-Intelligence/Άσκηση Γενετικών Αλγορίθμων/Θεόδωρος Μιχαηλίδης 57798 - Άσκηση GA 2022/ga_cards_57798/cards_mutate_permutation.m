function mutationChildren = cards_mutate_permutation(parents,options,NVARS,FitnessFcn,state,thisScore,thisPopulation,mutationRate)
% swap two random elements of the permutation 
% if its score is too high, do this twice
mutationChildren = cell(length(parents),1);
meanScore = sum(thisScore)/length(thisScore);

for i=1:length(parents) 
    parent = thisPopulation{parents(i)};
    child = parent;
    if thisScore(i) >= meanScore
        p = randperm(15,4);%ceil(length(parent) * rand(1,4));
        child(p(1)) = parent(p(2));
        child(p(2)) = parent(p(1));
        child(p(3)) = parent(p(4));
        child(p(4)) = parent(p(3));
    else
        p = randperm(15,2);%ceil(length(parent) * rand(1,2));
        child(p(1)) = parent(p(2));
        child(p(2)) = parent(p(1));
    end

    mutationChildren{i} = child;
end