% Θεόδωρος Μιχαηλίδης 57798
clc; clear;

% load the given data
data = getData();

% seperate data of classes 1 & 2 (3 is redundant because p(omega3)=0)
omega1 = data(:,1);
omega2 = data(:,4);

% fit data on a gaussian
% this is needed to get mu and sigma values
gauss1 = fitgmdist(omega1, 1, "SharedCovariance", true);
gauss2 = fitgmdist(omega2, 1, "SharedCovariance", true);

% define decision surfaces
syms x
g1(x) = arrayfun(@(x0) decisionSurface(x0, gauss1.mu, gauss1.Sigma, 0.5),x);
g2(x) = arrayfun(@(x0) decisionSurface(x0, gauss2.mu, gauss2.Sigma, 0.5),x);

% define classification function
% we know that if g1(x) > g2(x) => x belongs to class 1
% therefore, if we take g1(x) - g2(x) we can make a function that
% classifies x at 1 if the value is >0 and at 2 if the value is <=0
g(x) = g1(x) - g2(x);

% calculate the seperation points (the roots of g(x))
seperation_points = double(solve(g(x)==0, x))

% for visualisation, plot g(x) and the seperation points
hold on
fplot(g)
scatter(seperation_points, arrayfun(@(x0) g(x0), seperation_points))
fplot(0)
hold off
xlim([-10 10])