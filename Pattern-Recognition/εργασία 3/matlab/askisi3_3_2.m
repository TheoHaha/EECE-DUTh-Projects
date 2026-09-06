% Θεόδωρος Μιχαηλίδης 57798
clc; clear;

% define results for 10, 1, and 5 coin flips
D10 = [1 1 0 1 0 1 1 1 0 1];    % 1 = heads, 0 = tails
D1 = D10(1);
D5 = D10(1:5);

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

% find                    th * p(th|D0) 
%       p(th|D1) = -------------------------
%                    integral(th * p(th|D0))
% calculate integral(th) & apply u
integral(th) = int(th,th,0,1);
integral_u = arrayfun(@(x0) double(integral(x0)),u);
% get y1 = p(th|D1)
y1 = u .* p_D0_u ./ (integral_u .* p_D0_prime_u);

% find                   th^3 * (1-th)^2 * p(th|D0) 
%       p(th|D5) = --------------------------------------
%                    integral(th^3 * (1-th)^2 * p(th|D0))
% count heads & tails on D5
heads = sum(D5(:)==1);
tails = sum(D5(:)==0);
% calculate integral(th^3 * (1-th)^2) & apply u
integral(th) = int((th.^heads).*((1-th).^tails),th,0,1);
integral_u = arrayfun(@(x0) double(integral(x0)),u);
% get y5 = p(th|D5)
y5 = (u.^heads).*((1-u).^tails) .* p_D0_u ./ (p_D0_prime_u .* integral_u);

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

% plot y1, y5 and y10
hold on;
plot(u,y1,'r'),xlabel('\theta'), ylabel('p(\theta|D^n)');
plot(u,y5,'b'); 
plot(u,y10,'g');
grid on
h = legend('p(th|D^1)','p(th|D^5)','p(th|D^10)','Location','NorthWest');
set(h,'Interpreter','none')
hold off
