function [x1,x2,x3,score] = cards_calculate_fitness(x)
% the actual fitness function is stored here!
x1 = sum(x(1:5));
x2 = sum(x(6:10));
x3 = prod(x(11:15));
score = (abs((x1-49)/49) + abs((x2-33)/33) + abs((x3-12600)/12600))/3;