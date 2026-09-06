% Θεόδωρος Μιχαηλίδης 57798
clc; clear;
% define no of dice rolls
N = 1000;
% N random dice rolls
Z1 = randi(6,1,N);

h = histogram(Z1);
title("N="+N);

