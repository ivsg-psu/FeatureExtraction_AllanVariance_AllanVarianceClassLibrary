%% script_test_fcn_AVAR_irregular2regularWeightedData.m
% This script tests 'fcn_AVAR_irregular2regularWeightedData', which sorts
% irregularly timed samples into equal time steps. Each step gets the mean
% of its samples and a weight, the number of samples.
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_irregular2regularWeightedData
%   % * Wrote the script
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_irregular2regularWeightedData
%   % * Sections as in IVSG template v1.11 (test script v1.3)

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

%% Set up the workspace
close all

% With the input checks off, this function needs no DebugTools
oldCheckFlag = getenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS');
oldDebugFlag = getenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG');
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 1

fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

%% DEMO case 10001: four samples in time steps of 0.1 s
fprintf(1,'DEMO case 10001: four samples in time steps of 0.1 s\n');
values       = [1; 3; 5; 7];         % measured values
sampleTimes  = [0; 0.05; 0.1; 0.3];  % when each was measured [s]
timeStep     = 0.1;                  % length of each time step [s]
startTime    = 0;                    % [s]
endTime      = 0.3;                  % [s]
[stepMeans, stepWeights] = fcn_AVAR_irregular2regularWeightedData(values, ...
    sampleTimes, timeStep, startTime, endTime);

% Two samples in the first step, one in the second, none in the third
assert(max(abs(stepMeans-[2; 5; 0; 7]))<1e-12);
assert(isequal(stepWeights,[2; 1; 0; 1]));

%% Check assertions for basic path operations and function testing
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                              _   _                 
%      /\                     | | (_)                
%     /  \   ___ ___  ___ _ __| |_ _  ___  _ __  ___ 
%    / /\ \ / __/ __|/ _ \ '__| __| |/ _ \| '_ \/ __|
%   / ____ \\__ \__ \  __/ |  | |_| | (_) | | | \__ \
%  /_/    \_\___/___/\___|_|   \__|_|\___/|_| |_|___/
%                                                    
%                                                    
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Assertions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

fprintf(1,'Figure: 2XXXXXX: TEST cases\n');

%% TEST case 20001: NaN limits mean the first and last sample time
fprintf(1,'TEST case 20001: NaN limits\n');
[meansFromNaN, weightsFromNaN] = fcn_AVAR_irregular2regularWeightedData(values, ...
    sampleTimes, timeStep, NaN, NaN);
assert(isequal(meansFromNaN,stepMeans));
assert(isequal(weightsFromNaN,stepWeights));

%% TEST case 20002: regular samples come back unchanged, with weight 1
fprintf(1,'TEST case 20002: regular samples\n');
regularTimes = (0:0.05:5)';
regularData  = sin(regularTimes);
[sameData, sameWeights] = fcn_AVAR_irregular2regularWeightedData(regularData, ...
    regularTimes, 0.05, 0, 5);
assert(isequal(sameData,regularData));
assert(isequal(sameWeights,ones(size(regularData))));

%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 8

fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% FAST case 80001: fast mode gives the same values
fprintf(1,'FAST case 80001: fast mode\n');
[fastMeans, fastWeights] = fcn_AVAR_irregular2regularWeightedData(values, ...
    sampleTimes, timeStep, startTime, endTime, -1);
assert(isequal(fastMeans,stepMeans) && isequal(fastWeights,stepWeights));

%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

%% BUG case: none so far


%% Fail conditions
if 1==0
    % More values than sample times (refused when the input checks are on)
    fcn_AVAR_irregular2regularWeightedData([values; 1], sampleTimes, timeStep, startTime, endTime);
end

%% Put back the settings
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS',oldCheckFlag);
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG',oldDebugFlag);

%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
