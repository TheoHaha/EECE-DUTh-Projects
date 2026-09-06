function state = cards_plot_text(options,state,flag)
% show what the best permutation looks like and how it measures up
persistent t
switch flag
    case 'init'
        axis off;
        t = text(0,0.5,'');
    case 'iter'
        [~,best] = min(state.Score);
        last = state.Generation;
        [x1,x2,x3,score] = cards_calculate_fitness(state.Population{best});
        str = [strcat('Generations: [',num2str(last),']'),newline, ...
               strcat('Best Permutation: [',num2str(state.Population{best}),']'),newline, ...
               strcat('Sum of cards 1 to 5: [',num2str(x1),']'),newline, ...
               strcat('Sum of cards 6 to 10: [',num2str(x2),']'),newline, ...
               strcat('Product of cards 11 to 15: [',num2str(x3),']'),newline, ...
               strcat('Score: [',num2str(score),']')];
        set(t,'String',str);
    case 'done'
        title('Results');
end