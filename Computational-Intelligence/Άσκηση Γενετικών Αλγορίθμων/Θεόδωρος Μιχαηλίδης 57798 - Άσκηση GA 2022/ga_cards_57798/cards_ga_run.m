% run the GA n times and get stats
n = 1000;
wins = 0;
avgWinGeneration = 0;
avgScore = 0;
solutions = cell(1,n);
solution = zeros(1,15);

for i=1:n
    result = cards_ga(false);
    solutions{i} = '';
    if result.Score == 0
        wins = wins + 1;
        avgWinGeneration = avgWinGeneration + result.Generations;
        solution(1:5) = sort(result.BestPermutation(1:5));
        solution(6:10) = sort(result.BestPermutation(6:10));
        solution(11:15) = sort(result.BestPermutation(11:15));
        solutions{i} = num2str(solution);
    end
    avgScore = avgScore + result.Score;
end

winRate = wins / n;
avgWinGeneration = avgWinGeneration / wins;
avgScore = avgScore / n;
uniqueSolutions = length(unique(solutions)) - 1;

results = struct('Runs',n, ...
                 'Wins',wins, ...
                 'WinRate',winRate, ...
                 'AvgWinGeneration',avgWinGeneration, ...
                 'AvgScore',avgScore, ...
                 'UniqueSolutions',uniqueSolutions)