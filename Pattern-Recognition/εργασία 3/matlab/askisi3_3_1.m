% Θεόδωρος Μιχαηλίδης 57798
clc; clear;

D10 = [1 1 0 1 0 1 1 1 0 1];    % 1 = heads, 0 = tails
N = length(D10);
k = sum(D10(:)==1);

th = k / N;
A = 1 / sin(pi * th);

disp("A = "+A)
disp("therefore, p(th | D0) = "+A+" * sin(pi*th)")