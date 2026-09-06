% Θεόδωρος Μιχαηλίδης 57798
clc; clear; close all;
addpath('include/');

% import data from txt file
opts = delimitedTextImportOptions('VariableTypes','double','Delimiter',{' ','\t'},'ConsecutiveDelimitersRule','join');
data = readmatrix("seeds_dataset.txt",opts);

% hand-picked C value (from 2_B)
C = 100;

% seed for repeatable results
rng(1234);

% define percentages for training, validation and testing sets
% 40:15:15
tr_perc = 40/70;
vld_perc = 15/70;
test_perc = 15/70;

% call get_even_sets()
[training_set, ~, testing_set] = get_even_sets(data, tr_perc, vld_perc, test_perc);

% seperate training data from labels
tr_X = training_set(:,1:7);
tr_Y = training_set(:,8);

% seperate testing data from labels
tst_X = testing_set(:,1:7);
tst_Y = testing_set(:,8);

% we'll need 3 types of training sets, one for each combination of
% classes (2-3, 1-3, 1-2)
tr_X1 = tr_X(find(~(tr_Y==1)),:);
tr_Y1 = tr_Y(find(~(tr_Y==1)),:);

tr_X2 = tr_X(find(~(tr_Y==2)),:);
tr_Y2 = tr_Y(find(~(tr_Y==2)),:);

tr_X3 = tr_X(find(~(tr_Y==3)),:);
tr_Y3 = tr_Y(find(~(tr_Y==3)),:);

% train 3 different svms for each training set we made
svm1 = svmtrain(tr_Y1, tr_X1, append('-t 0 -q -c ', num2str(C)));
svm2 = svmtrain(tr_Y2, tr_X2, append('-t 0 -q -c ', num2str(C)));
svm3 = svmtrain(tr_Y3, tr_X3, append('-t 0 -q -c ', num2str(C)));

% then apply each one to our testing set and take 
[predicted_labels1] = svmpredict(tst_Y, tst_X, svm1, '-q');
[predicted_labels2] = svmpredict(tst_Y, tst_X, svm2, '-q');
[predicted_labels3] = svmpredict(tst_Y, tst_X, svm3, '-q');

% then do the one-vs-one and vote thing using the 'decide_with_votes()' function
% (function declared below)
final_Y = decide_with_votes(predicted_labels1, predicted_labels2, predicted_labels3);

% find the error using the Book-Software-CC function 'compute_error()'
error = compute_error(tst_Y, final_Y)

% find the confusion matrix (matlab function)
confusion_matrix = confusionmat(tst_Y, final_Y)

% make a figure out of it (optional, comment if it doesn't work)
confusionchart(confusion_matrix);
title("error = "+error);

function decision = decide_with_votes(labels1, labels2, labels3)
   % same training percentage, so we assume all labels arrays are of the same size
   N = size(labels1, 1);
   
   % initialize the decided labels array
   decision = zeros(N,1);
   
   % loop through all 3 given labels arrays
   for i=1:N
       % store the "vote" of each svm
       votes = [labels1(i) labels2(i) labels3(i)];
       % count them and store the count 
       % vote count index matches the appropriate class label
       no_of_votes = [sum(votes(:)==1) sum(votes(:)==2) sum(votes(:)==3)];
       % get the index of the max no of votes and that's our decision
       [~, decision(i)] = max(no_of_votes);
   end
end