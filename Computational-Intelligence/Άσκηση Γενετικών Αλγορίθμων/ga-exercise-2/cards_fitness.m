function scores = cards_fitness(x, target)
scores = zeros(size(x,1),1);

for j = 1:size(x,1)
    p = x{j};
    f = [0 0 1];
    for i = 1:5
        f(1) = f(1) + p(i);
    end
    for i = 6:10
        f(2) = f(2) + p(i);
    end
    for i = 11:15
        f(3) = f(3) * p(i);
    end
    scores(j) = f;
end