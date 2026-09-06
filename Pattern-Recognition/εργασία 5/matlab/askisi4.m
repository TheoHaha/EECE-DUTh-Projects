% Θεόδωρος Μιχαηλίδης 57798
clc; clear; close all;
addpath('include/');

% seed for repeatable results
seed = 123;

% import data from txt file
opts = delimitedTextImportOptions('VariableTypes','double','Delimiter',{' ','\t'},'ConsecutiveDelimitersRule','join');
data = readmatrix("seeds_dataset.txt",opts);

% seperate data from labels
X = data(:,1:7);
Y = data(:,8);

% set no of repetitions
n = 5;

% we're going to repeat this process n times
for i=1:n
    rng(i*seed);
    % do the k means for k=3
    c = kmeans(X, 3, 'Distance', 'sqeuclidean');
    
    % calculate rand index with function and store to array
    % it's labels from kmeans vs given labels
    [ris(i), m] = rand_index(c, Y);
    % calculate classification error for each class
    errs(:,:,i) = 1 - max(m)/70;
end

% calculate mean and variance of results
avg = mean(ris)
var = var(ris)

% calculate avg classification error for each class
errs = mean(errs,3)