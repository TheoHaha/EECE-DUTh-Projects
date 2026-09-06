% Θεόδωρος Μιχαηλίδης 57798
function gi = decisionSurface(x, mu, sigma, p)
	d = size(x,1);
	gi = -0.5 * (x - mu) * sigma^(-1) * (x - mu).' - d/2 * log(2*pi) - 0.5 * log(det(sigma)) + log(p);
end