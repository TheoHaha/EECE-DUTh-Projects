n = 6;
[x, t] = nbitparity_datasetup(n);
x = [x x]; t = [t t];
neurons = 20;
validRatio = 5/100;
testRatio = 5/100;

tests = 100;
avgPerf = 0;
avgError = 0;

for i = 1:tests
    [perf, error] = nbitparity_patternnet(x,t,neurons,validRatio,testRatio);
    avgPerf = avgPerf + perf;
    avgError = avgError + error;
end

avgPerf = avgPerf / tests;
avgError = avgError / tests;

results = struct('SampleCount',size(x,2), ...
                 'TrainRatio',1 - (validRatio + testRatio),...
                 'ValidRatio',validRatio, ...
                 'TestRatio',testRatio, ...
                 'Neurons',neurons, ...
                 'Tests',tests, ...
                 'AvgPerformance',avgPerf, ...
                 'AvgErrorRate',avgError)