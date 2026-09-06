% Θεόδωρος Μιχαηλίδης 57798
clc; clear; close all;
addpath('include/');

% seed for repeatable results
rng(246);

% repeat everything from 2_A
askisi2_A;

% seperate class 2 from the training set because we want a classifier for classes 1 & 3
tr_X = training_set(:,1:7);
tr_Y = training_set(:,8);

tr_X = tr_X(find(~(tr_Y==2)),:);
tr_Y = tr_Y(find(~(tr_Y==2)),:);

% seperate the validation set as well since we'll test the classifiers on them
vld_X = validation_set(:,1:7);
vld_Y = validation_set(:,8);

vld_X = vld_X(find(~(vld_Y==2)),:);
vld_Y = vld_Y(find(~(vld_Y==2)),:);

% keep the testing set intact
tst_X = testing_set(:,1:7);
tst_Y = testing_set(:,8);

% train svms for various C values and test them on the validation set
disp("===========================")
disp("Validation data (only classes 1 & 3)")
C = 1;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
disp("C="+C+": "); svmpredict(vld_Y, vld_X, svm); disp(" ");

C = 0.0001;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
disp("C="+C+": "); svmpredict(vld_Y, vld_X, svm); disp(" ");

C = 0.1;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
disp("C="+C+": "); svmpredict(vld_Y, vld_X, svm); disp(" ");

C = 0.2;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
disp("C="+C+": "); svmpredict(vld_Y, vld_X, svm); disp(" ");

C = 0.5;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
disp("C="+C+": "); svmpredict(vld_Y, vld_X, svm); disp(" ");

C = 2;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
disp("C="+C+": "); svmpredict(vld_Y, vld_X, svm); disp(" ");

C = 5;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
disp("C="+C+": "); svmpredict(vld_Y, vld_X, svm); disp(" ");

C = 10;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
disp("C="+C+": "); svmpredict(vld_Y, vld_X, svm); disp(" ");

C = 100;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
disp("C="+C+": "); svmpredict(vld_Y, vld_X, svm); disp(" ");

C = 200;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
disp("C="+C+": "); svmpredict(vld_Y, vld_X, svm); disp(" ");

C = 500;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
disp("C="+C+": "); svmpredict(vld_Y, vld_X, svm); disp(" ");

C = 1000;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
disp("C="+C+": "); svmpredict(vld_Y, vld_X, svm);

disp("===========================")
% test a handpicked C value on the testing set
disp("Testing data (all classes)")
C = 100;
svm = svmtrain(tr_Y, tr_X,append('-t 0 -q -c ',num2str(C)));
[~,acc,~] = svmpredict(tst_Y, tst_X, svm);

disp("Mean squared error: "+acc(2));