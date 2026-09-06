% Θεόδωρος Μιχαηλίδης 57798
function [training_set, validation_set, testing_set] = get_even_sets(data, training_perc, validation_perc, testing_perc)
    % seperate data from class labels
    X = data(:,1:7);
    Y = data(:,8);

    % seperate data by class
    class1 = X(find(Y==1), :);
    class2 = X(find(Y==2), :);
    class3 = X(find(Y==3), :);

    % sample each class with the given percentages seperately
    % this way we get equal number of samples from each class in the final sets
    [tr1, vld1, test1] = split_into_sets(class1, training_perc, validation_perc, testing_perc);
    [tr2, vld2, test2] = split_into_sets(class2, training_perc, validation_perc, testing_perc);
    [tr3, vld3, test3] = split_into_sets(class3, training_perc, validation_perc, testing_perc);

    % sum all sets up and label them according to class
    training_set = [tr1, ones(size(tr1,1),1) ; tr2, 2*ones(size(tr2,1),1) ; tr3, 3*ones(size(tr3,1),1)];
    validation_set = [vld1, ones(size(vld1,1),1) ; vld2, 2*ones(size(vld2,1),1) ; vld3, 3*ones(size(vld3,1),1)];
    testing_set = [test1, ones(size(test1,1),1) ; test2, 2*ones(size(test2,1),1) ; test3, 3*ones(size(test3,1),1)];
end