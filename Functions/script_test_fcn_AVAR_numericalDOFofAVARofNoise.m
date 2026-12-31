%% script_test_fcn_AVAR_numericalDOFofAVARofNoise.m
% This script tests 'fcn_AVAR_numericalDOFofAVARofNoise', which finds the
% degrees of freedom (DOF) of an AVAR estimate from simulated signals.
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_numericalDOFofAVARofNoise
%   % * Wrote the script
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_numericalDOFofAVARofNoise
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

%% DEMO case 10001: DOF of white noise from 1000 simulated signals
fprintf(1,'DEMO case 10001: DOF of white noise\n');
listOfIntervals   = [1; 2; 4; 8]; % correlation intervals, in samples
numberOfTimeSteps = 1025;         % length of each signal, 2^p+1
noiseProperties.power_spectral_density = 0.0025; % [unit^2 s]
noiseProperties.sampling_frequency     = 20;     % [Hz]
numberOfSimulations = 1000;
dofWhiteNoise = fcn_AVAR_numericalDOFofAVARofNoise(listOfIntervals, ...
    numberOfTimeSteps, 'wn', noiseProperties, numberOfSimulations);

expected = fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, 'wn', -1);
assert(isequal(size(dofWhiteNoise),[4 1]));
assert(max(abs(dofWhiteNoise./expected-1))<0.25);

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

%% TEST case 20001: random walk agrees with the formula
fprintf(1,'TEST case 20001: random walk\n');
walkProperties.random_walk_coefficient = 0.025; % [unit/sqrt(s)]
walkProperties.sampling_frequency      = 20;    % [Hz]
dofRandomWalk = fcn_AVAR_numericalDOFofAVARofNoise(listOfIntervals, ...
    numberOfTimeSteps, 'rw', walkProperties, numberOfSimulations);
expected = fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, 'rw', -1);
assert(max(abs(dofRandomWalk./expected-1))<0.25);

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

%% FAST case 80001: fast mode gives the same values for the same random numbers
fprintf(1,'FAST case 80001: fast mode\n');
rng('default')
slowDof = fcn_AVAR_numericalDOFofAVARofNoise(listOfIntervals, ...
    numberOfTimeSteps, 'wn', noiseProperties, 10);
rng('default')
fastDof = fcn_AVAR_numericalDOFofAVARofNoise(listOfIntervals, ...
    numberOfTimeSteps, 'wn', noiseProperties, 10, -1);
assert(isequal(slowDof,fastDof));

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
    % Properties that belong to another noise type
    fcn_AVAR_numericalDOFofAVARofNoise(listOfIntervals, ...
        numberOfTimeSteps, 'rw', noiseProperties, 10);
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
