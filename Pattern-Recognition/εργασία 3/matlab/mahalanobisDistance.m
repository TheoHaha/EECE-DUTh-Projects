% Θεόδωρος Μιχαηλίδης 57798
function dist = mahalanobisDistance(x, mu, sigma)   
    dist = sqrt((x-mu) * sigma^(-1) * (x-mu).');
end