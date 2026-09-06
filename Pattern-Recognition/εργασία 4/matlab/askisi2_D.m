% Θεόδωρος Μιχαηλίδης 57798
clc; clear; close all;
addpath('include/');

% import data from txt file
opts = delimitedTextImportOptions('VariableTypes','double','Delimiter',{' ','\t'},'ConsecutiveDelimitersRule','join');
data = readmatrix("seeds_dataset.txt",opts);

% hand-picked C value (from 2_B)
C = 100;

% seed for repeatable results
seed = 1234;

% repeat process N times
N = 5;
errs = zeros(4,N);

% 'get_svm_error()' function declared below
for j=0:3
    for i=1:N
        errs(j+1,i) = get_svm_error(data, C, j, i*seed+i^2);
        % the seed changes depending on which iteration of the loop we are
        % this allows for each type of kernel to be tested on the same
        % permutation of data
    end
end

% calculate mean avg and variance of errors for each kernel type
avg_error = mean(errs,2);
variance = var(errs,0,2);

% print results
disp("Linear kernel - Mean = "+avg_error(1)+", Variance = "+variance(1))
disp("Polynomial kernel - Mean = "+avg_error(2)+", Variance = "+variance(2))
disp("Radial basis function - Mean = "+avg_error(3)+", Variance = "+variance(3))
disp("Sigmoid kernel - Mean = "+avg_error(4)+", Variance = "+variance(4))

function error = get_svm_error(data, C, kernel, seed)
    % seed for repeatable results (optional)
    if exist('seed','var')
        rng(seed);
    end
    % define percentages for training, validation and testing sets
    % 40:15:15
    tr_perc = 40/70;
    vld_perc = 15/70;
    test_perc = 15/70;
    
    % call get_even_sets()
    [training_set, ~, testing_set] = get_even_sets(data, tr_perc, vld_perc, test_perc);

    % training
    tr_X = training_set(:,1:7);
    tr_Y = training_set(:,8);

    tr_X = tr_X(find(~(tr_Y==2)),:);
    tr_Y = tr_Y(find(~(tr_Y==2)),:);

    % testing
    tst_X = testing_set(:,1:7);
    tst_Y = testing_set(:,8);

    svm = svmtrain(tr_Y, tr_X, append('-t ',num2str(kernel),' -q -c ', num2str(C)));
    [~, accuracy, ~] = svmpredict(tst_Y, tst_X, svm, '-q');
    
    error = accuracy(2);
end
