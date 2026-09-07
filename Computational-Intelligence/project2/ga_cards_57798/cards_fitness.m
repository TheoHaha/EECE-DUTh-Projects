function scores = cards_fitness(x)
% this function applies the fitness function on all of the population x
n = size(x,1);
scores = zeros(n,1);
for i = 1:n
    p = x{i};
    [~,~,~,scores(i)] = cards_calculate_fitness(p);
end