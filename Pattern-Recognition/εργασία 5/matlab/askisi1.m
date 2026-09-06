% Θεόδωρος Μιχαηλίδης 57798
clc; clear; close all;
addpath('include/');

% import data from txt file
opts = delimitedTextImportOptions('VariableTypes','double','Delimiter',{' ','\t'},'ConsecutiveDelimitersRule','join');
data = readmatrix("seeds_dataset.txt",opts);

% seperate data from labels
X = data(:,1:7);

% calculate pairwise distances of samples
D_eucl = squareform(pdist(X));          % euclidian
D_cos = squareform(pdist(X,'cosine'));  % cosine

% make heatmaps
figure
heatmap(D_eucl, 'Colormap', turbo, 'GridVisible', 'off');
title("Euclidian")

figure
heatmap(D_cos, 'Colormap', turbo, 'GridVisible', 'off');
title("Cosine")