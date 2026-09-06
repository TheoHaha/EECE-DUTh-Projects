% Θεόδωρος Μιχαηλίδης 57798
clc; clear; close all;
addpath('include/');

% seed for repeatable results
seed = 1234;

% import data from data file
opts = delimitedTextImportOptions("NumVariables", 5);
opts.VariableNames = ["sepalLength", "sepalWidth", "petalLength", "petalWidth", "class"];
opts.VariableTypes = ["double", "double", "double", "double", "categorical"];
data = readtable("iris.data",opts);

% define percentages for training and testing sets
tr_perc = 0.8;
test_perc = 0.2;

% get the sets (see split_into_sets.m)
[training_set, testing_set] = split_into_sets(data, tr_perc, test_perc, seed);

% clear up unneeded variables
clear opts tr_perc test_perc