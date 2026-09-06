% Θεόδωρος Μιχαηλίδης 57798
clc; clear;

% define the problem's values
p = 1/3;
mu1 = [0 0 0]';
mu2 = [1 2 2]';
mu3 = [3 3 4]';
sigma = [.8 .2 .1 ; .2 .8 .2 ; .1 .2 .8];

% set up the arguments
mu = [mu1 mu2 mu3];
S(:,:,1) = sigma; S(:,:,2) = sigma; S(:,:,3) = sigma;
P = [p p p]';

% utilise the generate_gauss_classes function from Book-Software-CC
X = generate_gauss_classes(mu, S, P, 10000);    % training set
x1 = generate_gauss_classes(mu, S, P, 1000);    % test set