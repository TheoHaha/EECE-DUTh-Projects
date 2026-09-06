% Θεόδωρος Μιχαηλίδης 57798
function [training_set, validation_set, testing_set] = split_into_sets(data, training_perc, validation_perc, testing_perc)  
    % get number of samples
    n = size(data,1);
    
    % split 1:n according to the given percentages
    tr_index = 1:(n * training_perc);
    vld_index = (size(tr_index,2)+1):(n*validation_perc+size(tr_index,2));
    test_index = (size(tr_index,2)+size(vld_index,2)+1):(n*testing_perc+size(tr_index,2)+size(vld_index,2));
    
    % get a random sequence of numbers from 1 to n
    rand_index = randperm(n);
    
    % index the random sequence according to the split 1:n parts
    training_set = data(rand_index(tr_index), :);
    validation_set = data(rand_index(vld_index), :);
    testing_set = data(rand_index(test_index), :);
end