clc;clear;

dataInpts = readmatrix('data.txt');
[row, col] = find(isnan(dataInpts));
ID = dataInpts(:, 1);
dataInpts(:, 1) = [];

classID = dataInpts(:, 10);
dataInpts(:, 10) = [];

dataTrgts = zeros(size(classID, 1), 6);

indx = 1;
count = 1;

[m, n] =  size(dataTrgts);

for i = 1:m
    if classID(i, :) > count
        count = classID(i, :);
        indx = indx + 1;
    end
    
    classID(i, :) = indx;
    
    for j = 1:n
        if j == indx
            dataTrgts(i, j) = 1;
        end
    end
end

dataInpts = [classID dataInpts];

temp = [];
dataTrain = [];
dataTest = [];

for i =1:6
    temp = spr8Class(dataInpts , i);
    temp = temp(randperm(size(temp, 1)), :);
    dataTest = [dataTest; temp(1:5, :)];
    temp(1:5, :) = [];
    dataTrain = [dataTrain; temp];
end

dataInptsFinal = [dataTrain; dataTest];
dataInptsFinal(:, 1) = [];

% [m, n] =  size(dataWthID);
% temp = [];
% count = 1;
% IDcount = 1;
% 
% dataTrain = [];
% dataTest = [];
% 
% for i = 1:m
%     if dataWthID(1, :) > count
%         
%         count = dataWthID(1, :);
%         IDcount = IDcount + 1;
%         temp = [];
%     end
%     
%     temp = [temp; dataWthID(i, :)]
%     
%     for j = 1:n
%         if j == indx
%             dataTrgts(i, j) = 1;
%         end
%     end
% end





% [m, n] =  size(dataWthID);
% 
% group = [];
% 
% for i = 1:m
%     disp(dataWthID(i, 1));
%     if dataWthID(i, 1) == 6
%         disp('shiiit');
%         group = [group; dataWthID(i, :)];
%     end
%     
% end







