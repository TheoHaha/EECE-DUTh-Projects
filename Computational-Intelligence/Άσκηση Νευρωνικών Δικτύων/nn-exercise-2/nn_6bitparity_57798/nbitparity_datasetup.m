function [x,t] = nbitparity_datasetup(n,num_of_tests)
% set up input and target output data

% this ensures that we can run this file without specifying the num_of_tests
% argument
if ~exist('num_of_tests', 'var')
    num_of_tests = 0;
end

if num_of_tests == 0
    x = transpose(dec2bin(0:2^n-1)-'0');
    t = zeros(2,2^n);
else
    x = round(rand(n,num_of_tests));
    t = zeros(2,num_of_tests);
end

col = 1;
for i = 1:n:n*size(x,2)
    count = 0;
    for j = i:i+n-1
        if x(j) == 0
            count = count + 1;
        end
    end
    %t(col) = mod(count,2);
    if mod(count,2) == 0
        t(col) = 0;
        t(col+1) = 1;
    else
        t(col) = 1;
        t(col+1) = 0;
    end
    col = col + 2;
end