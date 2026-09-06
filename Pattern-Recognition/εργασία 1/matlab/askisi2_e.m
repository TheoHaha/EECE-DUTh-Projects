% Θεόδωρος Μιχαηλίδης 57798
% unfinished
clc; clear;
% define no of dice rolls
N = 1000;
% theoretical values
E_theory = 3.5;
Var_theory = 2.9167;
Skew_theory = 0;
Kurt_theory = 1.7315;

% define no of tests for stationarity
no_of_tests = 1000;
% initialize avg differences from theoretical vals
E_avg_diff = 0;
Var_avg_diff = 0;
Skew_avg_diff = 0;
Kurt_avg_diff = 0;

for i = 1:no_of_tests
    % N random dice rolls
    Z1 = randi(6,1,N);

    % Expected value
    E = mean(Z1);
    % Variance
    Var = var(Z1);
    % Skewness
    Skew = skewness(Z1);
    % Kurtosis
    Kurt = kurtosis(Z1);
    
    % add the absolute difference between the theoretical and practical
    % vals to the sum
    E_avg_diff = E_avg_diff + abs(E - E_theory);
    Var_avg_diff = Var_avg_diff + abs(Var - Var_theory);
    Skew_avg_diff = Skew_avg_diff + abs(Skew - Skew_theory);
    Kurt_avg_diff = Kurt_avg_diff + abs(Kurt - Kurt_theory);
end

% then calculate the mean avg of each metric
E_avg_diff = E_avg_diff / no_of_tests;
Var_avg_diff = Var_avg_diff / no_of_tests;
Skew_avg_diff = Skew_avg_diff / no_of_tests;
Kurt_avg_diff = Kurt_avg_diff / no_of_tests;

% then calculate the mean avg of the differences
score = (E_avg_diff + Var_avg_diff + Skew_avg_diff + Kurt_avg_diff) / 4;

disp(score);
