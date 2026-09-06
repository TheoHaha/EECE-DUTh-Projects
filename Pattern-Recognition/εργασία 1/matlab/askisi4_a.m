% Θεόδωρος Μιχαηλίδης 57798
clc; clear;

% define f(x) and its derivative
syms f(x)
f(x) = (x-5)^4 + 3*x;
df(x) = diff(f,x);

% find the derivative's roots
df_poly = sym2poly(df);
df_roots = roots(df_poly);

% keep the real one
disp("Finding the roots of f'")
disp("f(x) = "+string(f));
disp("f'(x) = "+string(df));
disp("Minimum found at x = "+string(real(df_roots(imag(df_roots) == 0))));