% Θεόδωρος Μιχαηλίδης 57798
clc; clear; close all;
addpath('include/');

% seed for repeatable results
rng(123);

% define the problem's values
p = 1/2;
mu1 = [2 2]';
mu2 = [-8 2]';
sigma1 = [2 -0.5; -0.5 1];
sigma2 = [1 0.5; 0.5 1];

% set up the arguments
mu = [mu1 mu2];
S(:, :, 1) = sigma1; S(:, :, 2) = sigma2;
P = [p p]';

% utilise the generate_gauss_classes function from Book-Software-CC
[X, Y] = generate_gauss_classes(mu, S, P, 150);

% batch perceptron
disp("Batch perceptron")
w_init = [-1 1]';
[w,iters,~] = batch_perceptron(X, Y, w_init, 0.1);

disp("iterations: "+iters)
if (w(2) < 0) 
    disp("decision surface: y = "+w(1)+"*x - "+abs(w(2)));
else
    disp("decision surface: y = "+w(1)+"*x + "+abs(w(2)));
end

% SVM
disp("===================")
disp("SVM")
svm = svmtrain(Y',X','-t 0');
sv = svm.SVs;

%% Plot stuff
% seperate samples of each class
omega1 = X(:,find(Y==1));
omega2 = X(:,find(Y==2));

% define plottable line of batch perceptron classifier
g_perc = @(x) w(1) * x + w(2);

% define plottable line of SVM classifier
w = sv' * svm.sv_coef;
w0 = -svm.rho;
g_svm = @(x) - w(1)/w(2)*x - w0/w(2);

% plot everything
hold on
scatter(omega1(1,:), omega1(2,:))
scatter(omega2(1,:), omega2(2,:))
fplot(g_perc)
plot(sv(:,1),sv(:,2),'ko','MarkerSize',10)
fplot(g_svm)
hold off
xlim([-12 6]); ylim([-2 5]);
legend("class 1","class 2","batch perceptron","support vectors","SVM")
xlabel("x1"); ylabel("x2");