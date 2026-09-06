% BP learning rule
% program created by Y. Boutalis
% It implements the back propagation training algorith
% specially designed to train a 2layers network to perform like the XOR logic function
% The neurons are equiped with the logistic sigmoid function
% The network is feedforward (not strictly forward) see the example in the 
% transparencies of the lesson - Last pages of transparencies_7

logic_function = 1; % 1 for XOR
lr = 0.9; % learning rate
mom = 0.9; % momentum coefficient
goal = 0.01; % Total Error goal 
max_epochs = 1000;
Ls1 = 1;  %size (number o fneurons) of layer 1
Ls2 = 1;  %size (number o fneurons) of layer 2

% First determine the training examples (patterns)
if logic_function == 1 % XOR
    inputs = [0 0; 0 1; 1 0; 1 1]
    des_outputs = [0; 1; 1; 0]
    
else
    disp('wrong logic function number')
    return;
end

[s1 s2] = size(inputs);
nof_pat = s1
aug_inp = [inputs -1*ones(nof_pat,1)] %augmented (with pseudo input) input vector

% next give initial values for the weights
aug_w1 = rand(1,s2+1) % weights connecting the inputs with the neuron of the 1st layer
aug_w2 = rand(1,s2+2) % weights connecting the inputs and the 1st layer neuron output
                      % with the neuron of the 2nd layer
 aug_w1 = 0*aug_w1
 aug_w2 = 0*aug_w2
pause

tot_sum_sq_er = 500;
epochs = 0;
prev_delta1 = 0; prev_delta2 = 0

while tot_sum_sq_er > goal
    if epochs > max_epochs
        disp('sorry can not converge to a solution .. ran out of time');
        break
    end
    epochs = epochs+1
    tot_sum_sq_er = 0;
    for i = 1:nof_pat
        v = aug_inp(i,:);
        s_1 = aug_w1*v';
        y1 = logsig(s_1);
        der_f1 = y1*(1-y1);  % derivative of logsig function 1st layer
        v2 = [v y1];
        s_2 = aug_w2*v2';
        y2 = logsig(s_2);
        der_f2 = y2*(1-y2);  % derivative of logsig function 1st layer
        error = (des_outputs(i) - y2);
        tot_sum_sq_er = tot_sum_sq_er + error^2;
        delta_w2 = lr*error*der_f2*v2 +mom*prev_delta2;
        prev_delta2 = delta_w2;
        aug_w2 = aug_w2 + delta_w2;
        delta_w1 = lr*(error*der_f2*aug_w2(1, s2+2))*der_f1*v+ mom*prev_delta1;
        prev_delta1 = delta_w1;
        aug_w1 = aug_w1 + delta_w1;
    end
    aug_w1
    aug_w2
    tot_sum_sq_er
    pause
end

 if tot_sum_sq_er <= goal
    disp('successfull training at epoch:'); 
    disp(epochs);
    disp('Displaying results:');
    for i = 1:nof_pat
        v = aug_inp(i,:);
        s_1 = aug_w1*v';
        y1 = logsig(s_1);
        der_f1 = y1*(1-y1);  % derivative of logsig function 1st layer
        v2 = [v y1];
        s_2 = aug_w2*v2';
        y2 = logsig(s_2);
        disp([v y2])
    end

%     x = -0.3:0.1:1.2;
%     y = -(aug_w(1)/aug_w(2))*x +(aug_w(3)/aug_w(2)); 
%     line(x,y);
%     hold on
%     plot (inputs(:,1),inputs(:,2),'bo')
% 	axis([-0.5 1.5 -0.5 1.5]);
%     
end
% 




        
        
 
