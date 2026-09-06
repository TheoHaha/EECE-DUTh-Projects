% Θεόδωρος Μιχαηλίδης 57798
clc; clear;
N = 1000;
% N random dice rolls
Z1 = randi(6,1,N);
Z2 = randi(6,1,N);

y = Z1+Z2;

h = histogram(y);
title("N="+N);