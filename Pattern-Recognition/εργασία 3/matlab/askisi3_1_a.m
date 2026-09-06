% Θεόδωρος Μιχαηλίδης 57798
clc; clear;

mu1 = [0 0 0];
mu2 = [3 3 3];
sigma = [1.1 0.3 0.3 ; 0.3 1.9 0.3 ; 0.3 0.3 1.1];
x = [1 2.2 3.3]

g1 = decisionSurface(x, mu1, sigma, 0.5);
g2 = decisionSurface(x, mu2, sigma, 0.5);

disp("g1(x) = "+g1);
disp("g2(x) = "+g2);
if(g1 > g2)
    disp("x belongs to omega1");
else
    disp("x belongs to omega2");
end