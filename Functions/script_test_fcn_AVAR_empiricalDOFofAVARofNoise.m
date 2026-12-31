%% script_test_fcn_AVAR_empiricalDOFofAVARofNoise.m
% This script tests 'fcn_AVAR_empiricalDOFofAVARofNoise', the formulas for
% the degrees of freedom (DOF) of an AVAR estimate. For white noise and
% random walk the formulas are compared with a count made from many
% simulated signals.
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_empiricalDOFofAVARofNoise
%   % * Wrote the script
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_empiricalDOFofAVARofNoise
%   % * Sections as in IVSG template v1.11 (test script v1.3)

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

%% Set up the workspace
close all

% With the input checks off, these functions need no DebugTools
oldCheckFlag = getenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS');
oldDebugFlag = getenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG');
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');
rng('default')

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

%% DEMO case 10001: DOF of white noise
fprintf(1,'DEMO case 10001: DOF of white noise\n');
listOfIntervals   = [1; 2; 4; 8]; % correlation intervals, in samples
numberOfTimeSteps = 1025;         % length of the signal
noiseType         = 'wn';         % white noise
dofWhiteNoise = fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, noiseType);

assert(isequal(size(dofWhiteNoise),[4 1]));
assert(all(diff(dofWhiteNoise)<0)); % longer intervals leave less information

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

%% TEST case 20001: the formulas agree with simulated signals
fprintf(1,'TEST case 20001: formulas against 2000 simulated signals\n');
numberOfSimulations = 2000;
simulatedAvar = nan(4,numberOfSimulations,2);
for ithSimulation = 1:numberOfSimulations
    whiteNoise = randn(numberOfTimeSteps,1);
    simulatedAvar(:,ithSimulation,1) = fcn_AVAR_favar(whiteNoise,listOfIntervals,-1);
    simulatedAvar(:,ithSimulation,2) = fcn_AVAR_favar(cumsum(whiteNoise),listOfIntervals,-1);
end
simulatedDof  = 2*mean(simulatedAvar,2).^2./var(simulatedAvar,0,2);
dofRandomWalk = fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, 'rw');
assert(max(abs(dofWhiteNoise./simulatedDof(:,1,1)-1))<0.2);
assert(max(abs(dofRandomWalk./simulatedDof(:,1,2)-1))<0.2);

%% TEST case 20002: flicker noise lies between white noise and random walk
% Flicker noise is the case between the other two, so its DOF at interval 1
% must lie between theirs. Without the square on (N-2) it would be near 0.9.
fprintf(1,'TEST case 20002: flicker noise at interval 1\n');
dofFlicker = fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, 'fn');
assert(dofFlicker(1)>dofWhiteNoise(1) && dofFlicker(1)<dofRandomWalk(1));

%% TEST case 20003: flicker noise at interval 1 against the exact value
% Differences of neighboring flicker samples are white noise passed through
% the filter (1 - 1/z)^(1/2). Their covariance S gives the exact DOF,
% trace(S)^2 / (sum of the squared elements of S). The formula is an
% approximation, about 7 % too high here. (Method: FIRandIIRfilters' W009.)
fprintf(1,'TEST case 20003: flicker noise, exact value\n');
shortLength  = 257; % length of the signal
filterLength = 20000;
filterTerms  = cumprod([1; ((1:filterLength)'-1.5)./(1:filterLength)']);
numDifferences = shortLength-2; % the function that finds AVAR uses this many
covarianceByLag = nan(numDifferences,1);
for ithLag = 1:numDifferences
    covarianceByLag(ithLag) = sum(filterTerms(1:end-ithLag+1).*filterTerms(ithLag:end));
end
covarianceMatrix = toeplitz(covarianceByLag);
exactDof   = trace(covarianceMatrix)^2/sum(covarianceMatrix(:).^2);
formulaDof = fcn_AVAR_empiricalDOFofAVARofNoise(1, shortLength, 'fn');
fprintf(1,'   formula %.1f, exact %.1f\n',formulaDof,exactDof);
assert(abs(formulaDof/exactDof-1)<0.1);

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
fastDof = fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, 'wn', -1);
assert(isequal(fastDof,dofWhiteNoise));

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
    % A noise type the function does not know
    fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, 'rrw');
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
