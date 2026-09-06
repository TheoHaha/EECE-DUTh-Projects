% Θεόδωρος Μιχαηλίδης 57798
clc; clear;

x = [1 2.2]
mu = [0 0]
sigma = [1.1 0.3 ; 0.3 1.9]
d = mahalanobisDistance(x, mu, sigma);

disp("Mahalanobis distance between x and mu: "+d);