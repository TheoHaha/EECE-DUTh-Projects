% Θεόδωρος Μιχαηλίδης 57798
clc; clear;
% define starter value
xi = 0;
% define ε
epsilon = 1e-06;

% define f(x) and its derivatives
syms f(x)
f(x) = (x-5)^4 + 3*x;
df(x) = diff(f,x);
ddf(x) = diff(df,x);

xprev = xi;
% give a maximum of 1000 iterations so that the algorithm will time out if
% it takes too long
no_of_iters = 1000;
for i = 1:no_of_iters
    % xn+1 = xn - (f''(xn))^-1 * f'(xn) 
    xnext = double(xprev - (1/ddf(xprev)) * df(xprev));
    % if |xn+1 - xn| < ε, the algorithm ends and the loop breaks
    if abs(xnext - xprev) < epsilon
        break
    % else set xn = xn+1 and the loop continues
    else
        xprev = xnext;
    end
end

disp("Newton Iterative Method")
disp("f(x) = "+string(f));
disp("f'(x) = "+string(df));
disp("f''(x) = "+string(ddf));
disp("Minimum found at x = "+xnext);
disp("Ended at "+i+" iterations");