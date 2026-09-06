locations= [57 78; 98 34; 74 23; 32 95; 45 45; 50 69; 
                89 70; 90 30; 70  80; 80  41]; 
 
% plot(locations(:,1),locations(:,2),'bo'); 
n= size(locations,1);%number of variables 
distances = zeros(n); 
for count1=1:n, 
    for count2=1:count1, 
        x1 = locations(count1,1); 
        y1 = locations(count1,2); 
        x2 = locations(count2,1); 
        y2 = locations(count2,2); 
        distances(count1,count2)=sqrt((x1-x2)^2+(y1-y2)^2); 
        distances(count2,count1)=distances(count1,count2); 
    end; 
end; 
% type tsp_create_permutations.m 
% type tsp_crossover_permutation.m 
% type tsp_mutate_permutation.m 
% type tsp_fitness.m 
% type tsp_traveling_salesman_plot.m 
FitnessFcn = @(x) clust_fitness(x,distances); 
% tsp_my_plot = @(options,state,flag)   tsp_traveling_salesman_plot(options, ... 
%            state,flag,locations); 
options = gaoptimset('PopulationType', 'custom','PopInitRange', ... 
                     [1;n]); 
options = gaoptimset(options,'CreationFcn',@clust_create_permutations, ... 
                             'CrossoverFcn',@clust_crossover_permutation, ... 
                             'MutationFcn',@clust_mutate_permutation, ... 
                             'PlotFcn', @gaplotbestf, ... 
                             'Generations',1000,'PopulationSize',60, ... 
                             'StallGenLimit',200,'Vectorized','on'); 
numberOfVariables = n; 
[x,fval,reason,output] = ga(FitnessFcn,numberOfVariables,options)

p = x{1};
clust1_vect = find(p==1); %find the indices of p with value 1
clust2_vect = find(p==2); %find the indices of p with value 2
clust3_vect = find(p==3); %find the indices of p with value 3

plot(locations(clust1_vect,1),locations(clust1_vect,2),'bo')
hold on
plot(locations(clust2_vect,1),locations(clust2_vect,2),'r+');
hold on
plot(locations(clust3_vect,1),locations(clust3_vect,2),'g*');
xlabel('velocity')
ylabel('salinity')
