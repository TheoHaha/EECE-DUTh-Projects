% Θεόδωρος Μιχαηλίδης 57798
function [w, iter, mis_clas] = batch_perceptron(X, y, w_ini, rho)
    %from function [w,iter,mis_clas]=perce(X,y,w_ini,rho)
    [l, N] = size(X);
    max_iter = 20000;   % Maximum allowable number of iterations
    w = w_ini;          % Initilaization of the parameter vector
    iter = 0;           % Iteration counter
    mis_clas = N;       % Number of misclassfied vectors
    
    % convert classes from 1/2 to -1/1 format
    for i = 1:N
        if (y(i) == 1)
            y(i) = -1;
        else
            y(i) = 1;
        end
    end
    
    while (mis_clas > 0) && (iter < max_iter)
        iter = iter + 1;
        mis_clas = 0;
        % initialize the "gradient" term
        gradi = zeros(l, 1);
        
        % for every mistakenly classified element, update the gradient term
        for i = 1:N
            if ((X(:, i)' * w) * y(i) < 0)
                mis_clas = mis_clas + 1;
                gradi = gradi + rho * (-y(i) * X(:, i));
            end
        end
        
        if (iter == 1)
            fprintf('\n First Iteration: # Misclassified points = %g \n', mis_clas);
        end
        
        w = w - rho * gradi; % Updating the parameter vector
    end
end