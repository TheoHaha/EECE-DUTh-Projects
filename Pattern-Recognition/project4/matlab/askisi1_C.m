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
w_init = [-1 1]';
[w,iters,~] = batch_perceptron(X, Y, w_init, 0.1);

disp("iterations: "+iters)
if (w(2) < 0) 
    disp("decision surface: y = "+w(1)+"*x - "+abs(w(2)));
else
    disp("decision surface: y = "+w(1)+"*x + "+abs(w(2)));
end

%% Plot stuff
% seperate samples of each class
omega1 = X(:,find(Y==1));
omega2 = X(:,find(Y==2));

% define plottable lines of batch perceptron classifier
g_init = @(x) w_init(1) * x + w_init(2);
g = @(x) w(1) * x + w(2);

% plot everything
hold on
scatter(omega1(1,:), omega1(2,:))
scatter(omega2(1,:), omega2(2,:))
fplot(g_init);
fplot(g);
hold off
xlim([-12 6]); ylim([-2 5]);
legend("class 1","class 2","initial","batch perceptron")
xlabel("x1"); ylabel("x2");