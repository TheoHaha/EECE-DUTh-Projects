% Θεόδωρος Μιχαηλίδης 57798
clc; clear; close all;
addpath('include/');

% import data from txt file
opts = delimitedTextImportOptions('VariableTypes','double','Delimiter',{' ','\t'},'ConsecutiveDelimitersRule','join');
data = readmatrix("seeds_dataset.txt",opts);

% define percentages for training, validation and testing sets
% 40:15:15
tr_perc = 40/70;
vld_perc = 15/70;
test_perc = 15/70;

% get the sets (see get_even_sets.m)
[training_set, validation_set, testing_set] = get_even_sets(data, tr_perc, vld_perc, test_perc);

% clear up unneeded variables
clear opts tr_perc vld_perc test_perc