function scores = clust_fitness(x,distances) 
scores = zeros(size(x,1),1); 

% locations= [57 78; 98 34; 74 23; 32 95; 45 45; 50 69; 
%                 89 70; 90 30; 70  80; 80  41]; 
%  
% n= size(locations,1);%n表示问题∧规模（城市个数） 
% distances = zeros(n); 
% for count1=1:n, 
%    for count2=1:count1, 
%        x1 = locations(count1,1); 
%        y1 = locations(count1,2); 
%        x2 = locations(count2,1); 
%        y2 = locations(count2,2); 
%        distances(count1,count2)=sqrt((x1-x2)^2+(y1-y2)^2); 
%        distances(count2,count1)=distances(count1,count2); 
%    end; 
% end; 
% 
% nof_clust =3;
% % x{1} = randi(nof_clust,1,n)
% % x{2} = randi(nof_clust,1,n)
% x{1} = [1 1 2 2 3 3 3 2 1 3]
% %x{2} = [2 3 1 2 2 1 1 3 3 1]

%scores = zeros(size(x,1),1);

for j = 1:length(x) 
    % here is where the special knowledge that the population is a cell 
    % array is used. Normally, this would be pop(j,:); 
    p = x{j};  
    clust1_vect = find(p==1); %find the indices of p with value 1
    clust2_vect = find(p==2); %find the indices of p with value 2
    clust3_vect = find(p==3); %find the indices of p with value 3
    
    %pause
    % next find the mean INTRA cluster distance
    sum_intra1 = 0; sum_intra2 = 0;  sum_intra3 = 0;
    % first for clust1
    for count1 = 1:length(clust1_vect)
        for count2 = 1:count1
            %disp([clust1_vect(count1) clust1_vect(count2)])
        sum_intra1 = sum_intra1 + distances(clust1_vect(count1), clust1_vect(count2));
        end
    end
    mean_intra1 = sum_intra1/length(clust1_vect);
    %pause
    % then for clust2
    for count1 = 1:length(clust2_vect)
        for count2 = 1:count1
            %disp([clust2_vect(count1) clust2_vect(count2)])
        sum_intra2 = sum_intra2 + distances(clust2_vect(count1), clust2_vect(count2));
        end
    end
    
    mean_intra2 = sum_intra2/length(clust2_vect);
    
    % and for clust3
    for count1 = 1:length(clust3_vect)
        for count2 = 1:count1
        sum_intra3 = sum_intra3 + distances(clust3_vect(count1), clust3_vect(count2));
        end
    end
    
    mean_intra3 = sum_intra3/length(clust3_vect);
    
    mean_intra = (mean_intra1+mean_intra2+mean_intra3)/3;
    
    %mean_intra = sum_intra/( length(clust1_vect)+length(clust2_vect)+length(clust3_vect) ) 
    
    % next find the mean INTER cluster distance
    
    sum_inter = 0;
    inter_count = 0;
    % first between clust1 and clust2
    for count1 = 1:length(clust1_vect)
        for count2 = 1:length(clust2_vect)
            inter_count = inter_count +1;
        sum_inter = sum_inter + distances(clust1_vect(count1), clust2_vect(count2));
        end
    end
   % inter_count
    % next between clust1 and clust3
    for count1 = 1:length(clust1_vect)
        for count2 = 1:length(clust3_vect)
            inter_count = inter_count +1;
        sum_inter = sum_inter + distances(clust1_vect(count1), clust3_vect(count2));
        end
    end
   % inter_count
    % finaly between clust2 and clust3
    for count1 = 1:length(clust2_vect)
        for count2 = 1:length(clust3_vect)
            inter_count = inter_count +1;
        sum_inter = sum_inter + distances(clust2_vect(count1), clust3_vect(count2));
        end
    end
   % inter_count
    mean_inter = sum_inter/inter_count;
    
    scores(j) = mean_intra/mean_inter;
         
end