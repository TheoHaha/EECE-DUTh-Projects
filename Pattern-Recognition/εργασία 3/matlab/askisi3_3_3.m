% Θεόδωρος Μιχαηλίδης 57798
clc; clear;

% define results for 10 coin flips
D10 = [1 1 0 1 0 1 1 1 0 1];    % 1 = heads, 0 = tails

% define p(th|D0) & its integral (will come in handy later)
syms th
A = 1.2361; % found in askisi3_3_1.m
p_D0(th) = A * sin(pi * th); % given
p_D0_prime(th) = int(p_D0(th),th,0,1);

% get values to apply to the functions
u=0:0.01:1;

% apply u to p(th|D0) & its integral
p_D0_u = arrayfun(@(x0) double(p_D0(x0)),u);
p_D0_prime_u = arrayfun(@(x0) double(p_D0_prime(x0)),u);

% find                   th^7 * (1-th)^3 * p(th|D0) 
%       p(th|D10) = --------------------------------------
%                    integral(th^7 * (1-th)^3 * p(th|D0))
% count heads & tails on D10
heads = sum(D10(:)==1);
tails = sum(D10(:)==0);
% calculate integral(th^7 * (1-th)^3) & apply u
integral(th) = int((th.^heads).*((1-th).^tails),th,0,1);
integral_u = arrayfun(@(x0) double(integral(x0)),u);
% get y10 = p(th|D10)
y10 = (u.^heads).*((1-u).^tails) .* p_D0_u ./ (p_D0_prime_u .* integral_u);

% clear temporary variables
clear heads tails integral integral_u;

[q,w]=max(double(y10));
disp(['p(x=k | D10) = ' num2str(q)])
disp(['for x = ' num2str((w-1)/100)])