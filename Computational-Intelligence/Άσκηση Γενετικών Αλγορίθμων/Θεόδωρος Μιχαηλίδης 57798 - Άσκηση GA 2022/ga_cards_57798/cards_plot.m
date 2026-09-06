function state = cards_plot(options,state,flag)
% gaplotbestf but add some stuff to it
state = gaplotbestf(options,state,flag);
ax = gca;
%ax.YLim = [0 1];
ax.Subtitle.String = strcat('PopulationSize: [',num2str(options.PopulationSize),'] - StallGenLimit: [',num2str(options.StallGenLimit),']');