% Θεόδωρος Μιχαηλίδης 57798
clc; clear;
N=1000;

z = randn(N,1);
gm1 = gmdistribution(2,0.5);
gm2 = gmdistribution(1.5,0.2);

gm1PDF = @(x) arrayfun(@(x0) pdf(gm1,x0),x);
gm2PDF = @(x) arrayfun(@(x0) pdf(gm2,x0),x);

omega1 = pdf(gm1, z);
omega2 = pdf(gm2, z);

d = omega1 > omega2;
decision = zeros(N,1);
o1_count = 0;

for i=1:N
    if d(i)
        decision(i) = omega1(i);
        o1_count = o1_count + 1;
    else
        decision(i) = omega2(i);
    end
end
o2_count = N - o1_count;

figure
hold on
fplot(gm1PDF);
fplot(gm2PDF);
scatter(z,decision);
hold off

xlim([0,4.5]);
ylim([0,1]);

disp("omega1 count: "+o1_count);
disp("omega2 count: "+o2_count);
