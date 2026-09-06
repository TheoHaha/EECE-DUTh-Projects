% Θεόδωρος Μιχαηλίδης 57798
clc; clear; close all;
addpath('include/');

% import data from txt file
opts = delimitedTextImportOptions('VariableTypes','double','Delimiter',{' ','\t'},'ConsecutiveDelimitersRule','join');
data = readmatrix("seeds_dataset.txt",opts);

% seperate data from labels
X = data(:,1:7);

% we're going to repeat this process for k=2...10
figure
for k=2:10
    % do the k means
    c = kmeans(X, k, 'Distance', 'sqeuclidean');
    % calculate the silhouette coefficient
    s = mean(silhouette(X, c, 'sqEuclidean'));
    
    % make silhouette diagrams
    subplot(3,3,k-1)
    silhouette(X, c, 'sqEuclidean')
    title("k="+k)
    subtitle("silhouette coef="+s)
end

% use matlab's 'evalclusters' function
eval = evalclusters(X, 'kmeans', 'silhouette', 'KList', [2:10], 'Distance', 'sqEuclidean')