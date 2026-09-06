% Θεόδωρος Μιχαηλίδης 57798
clc; clear;
% define no of dice rolls
N = 1000;
% N random dice rolls
Z1 = randi(6,1,N);

h = histogram(Z1);
title("N="+N);

% Expected value
E = mean(Z1);
% Variance
Var = var(Z1);
% Skewness
Skew = skewness(Z1);
% Kurtosis
Kurt = kurtosis(Z1);

disp("Expected Value E(Z1) = "+E);
disp("Variance Var(Z1) = "+Var);
disp("Skewness(Z1) = "+Skew);
disp("Kurtosis(Z1) = "+Kurt);

