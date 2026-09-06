% Θεόδωρος Μιχαηλίδης 57798
clc; clear;

% define the problem's values
p1 = 1/6;
p2 = 1/6;
p3 = 2/3;
mu1 = [0 0 0];
mu2 = [1 2 2];
mu3 = [3 3 4];
sigma1 = [.8 .2 .1 ; .2 .8 .2 ; .1 .2 .8];
sigma2 = [.6 .2 .01 ; .2 .8 .01 ; .01 .01 .6];
sigma3 = [.6 .1 .1 ; .1 .6 .1 ; .1 .1 .6];

% set up the arguments
mu = [mu1' mu2' mu3'];
S(:,:,1) = sigma1; S(:,:,2) = sigma2; S(:,:,3) = sigma3;
P = [p1 p2 p3]';

% utilise the generate_gauss_classes function from Book-Software-CC
[X, Y] = generate_gauss_classes(mu, S, P, 10000);     % training set
[x1, y1] = generate_gauss_classes(mu, S, P, 1000);    % test set

% convert the test set into cell array of 1-by-3 samples
x1_c = num2cell(x1,1);
x1_c = cellfun(@(A) transpose(A),x1_c, 'UniformOutput', false);

% apply the decision surface function on all test samples for each class
g1_vals = cellfun(@(x0) double(decisionSurface(x0, mu1, sigma1, p1)), x1_c, 'UniformOutput', false);
g2_vals = cellfun(@(x0) double(decisionSurface(x0, mu2, sigma2, p2)), x1_c, 'UniformOutput', false);
g3_vals = cellfun(@(x0) double(decisionSurface(x0, mu3, sigma3, p3)), x1_c, 'UniformOutput', false);

% convert cell arrays of results into numerical arrays
g1_vals = cell2mat(g1_vals);
g2_vals = cell2mat(g2_vals);
g3_vals = cell2mat(g3_vals);

% classify each test sample based on the max g value
% y_est will contain 1 for class1, 2 for class2, 3 for class3
y_est1 = zeros(1,size(x1,2));
for i=1:size(x1,2)
    decision = max([g1_vals(i) g2_vals(i) g3_vals(i)]);
    if (decision == g1_vals(i))
        y_est1(i) = 1;
    elseif (decision == g2_vals(i))
        y_est1(i) = 2;
    else
        y_est1(i) = 3;
    end
end

err = compute_error(y1, y_est1);
disp("Classifier error: "+err);

% seperate training samples of each class
class1_samples = X(:,find(Y==1));
class2_samples = X(:,find(Y==2));
class3_samples = X(:,find(Y==3));

% utilise the Gaussian_ML_estimate function from Book-Software-CC
% estimate each seperate mu and sigma value
[mu1_est, sigma1_est] = Gaussian_ML_estimate(class1_samples);
[mu2_est, sigma2_est] = Gaussian_ML_estimate(class2_samples);
[mu3_est, sigma3_est] = Gaussian_ML_estimate(class3_samples);

% apply the decision surface function on all samples for each class
g1_vals = cellfun(@(x0) double(decisionSurface(x0, mu1_est, sigma1_est, p1)), x1_c, 'UniformOutput', false);
g2_vals = cellfun(@(x0) double(decisionSurface(x0, mu2_est, sigma2_est, p2)), x1_c, 'UniformOutput', false);
g3_vals = cellfun(@(x0) double(decisionSurface(x0, mu3_est, sigma3_est, p3)), x1_c, 'UniformOutput', false);

% convert cell arrays of results into numerical arrays
g1_vals = cell2mat(g1_vals);
g2_vals = cell2mat(g2_vals);
g3_vals = cell2mat(g3_vals);

% classify each sample based on the max g value
% y_est will contain 1 for class1, 2 for class2, 3 for class3
y_est2 = zeros(1,size(x1,2));
for i=1:size(x1,2)
    decision = max([g1_vals(i) g2_vals(i) g3_vals(i)]);
    if (decision == g1_vals(i))
        y_est2(i) = 1;
    elseif (decision == g2_vals(i))
        y_est2(i) = 2;
    else
        y_est2(i) = 3;
    end
end

% utilise the compute_error function from Book-Software-CC
err = compute_error(y1, y_est2);
disp("ML error: "+err);