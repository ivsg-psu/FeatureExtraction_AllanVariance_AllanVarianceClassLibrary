%% script_test_fcn_AVAR_synthesizeRateRandomWalk.m
% This script tests the function 'fcn_AVAR_synthesizeRateRandomWalk'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_synthesizeRateRandomWalk
%   % * Added checks of the numbers, which run before the examples
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_synthesizeRateRandomWalk
%   % * Added checks of the options Seed and FigNum, and an example

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Set environment flags for input checking
% These are values to set if we want to check inputs or do debugging
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','1');

%% Intialization
rng('default') % set random seeds

%% Number checks
% These run first, in fast mode (-1), so they need no DebugTools.
[~,checkWalk,checkTime] = fcn_AVAR_synthesizeRateRandomWalk(0.0001,20,1e5,-1);
assert(isequal(size(checkWalk),[1e5 1]) && isequal(size(checkTime),[1e5 1]));
% The variance of each step is coefficient^2 times the time step
assert(abs(var(diff(checkWalk))/(0.0001^2*0.05)-1)<0.05);
% The options Seed and FigNum, by name
checkInputs  = {{0.0001,20,1000}};
expectedSums = 2.309294242564571; % from release AVAR_2026_12_25b, with rng(5,'twister')
numOutputs   = 3;
for ithCase = 1:numel(checkInputs)
    theseInputs = checkInputs{ithCase};
    [seeded,seededAgain,otherSeed,seedOldForm,afterRng,emptySeed] = deal(cell(1,numOutputs));
    rng(7,'twister')
    stateBefore = rng;
    [seeded{:}]      = fcn_AVAR_synthesizeRateRandomWalk(theseInputs{:},'Seed',5,'FigNum',-1);
    [seededAgain{:}] = fcn_AVAR_synthesizeRateRandomWalk(theseInputs{:},'FigNum',-1,'Seed',5);
    [seedOldForm{:}] = fcn_AVAR_synthesizeRateRandomWalk(theseInputs{:},-1,'Seed',5);
    [otherSeed{:}]   = fcn_AVAR_synthesizeRateRandomWalk(theseInputs{:},'Seed',6,'FigNum',-1);
    assert(isequal(rng,stateBefore));                % MATLAB's own numbers are left alone
    assert(isequal(seeded,seededAgain,seedOldForm)); % same seed, same numbers
    assert(~isequal(seeded{1},otherSeed{1}));        % another seed, other numbers
    rng(5,'twister')
    [afterRng{:}] = fcn_AVAR_synthesizeRateRandomWalk(theseInputs{:},-1);
    assert(isequal(seeded,afterRng));                % as rng(5) and a call without a seed
    rng(5,'twister')
    [emptySeed{:}] = fcn_AVAR_synthesizeRateRandomWalk(theseInputs{:},'Seed',[],'FigNum',-1);
    assert(isequal(emptySeed,afterRng) && ~isequal(rng,stateBefore));
    assert(abs(sum(abs(afterRng{1}))/expectedSums(ithCase)-1)<1e-12);
end
% Wrong options are errors that say what is wrong
theseInputs = checkInputs{1};
badOptions = {{'Seed',-1},{'Seed',1.5},{'Seed',[1 2]},{'Seed','a'},{'Seed',NaN},{'Seed',2^32}, ...
    {-1,'FigNum',-1},{'Sed',5}};
for ithCase = 1:numel(badOptions)
    errorID = 'no error';
    try
        fcn_AVAR_synthesizeRateRandomWalk(theseInputs{:},badOptions{ithCase}{:});
    catch ME
        errorID = ME.identifier;
    end
    if ithCase<=6
        assert(strcmp(errorID,'AVAR:synthesizeRateRandomWalk:badSeed'));
    elseif 7==ithCase
        assert(strcmp(errorID,'AVAR:synthesizeRateRandomWalk:figNumTwice'));
    else
        assert(~strcmp(errorID,'no error')); % a misspelled name
    end
end
fprintf(1,'Number checks passed.\n');
rng('default') % the examples below use the same random numbers as before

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
% DEMO figures start with 12345

%% Example 1: Reference
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = 20.3; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,sampling_frequency,....
    number_of_time_steps,12345); % synthesize rate random walk

%% Example 2: Increase 'sampling_frequency'
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = 40; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,sampling_frequency,....
    number_of_time_steps,12346); % synthesize rate random walk

%% Example 3: Increase 'rate_random_walk_coefficient'
rate_random_walk_coefficient = 0.0002; % [unit/s^(3/2)]
sampling_frequency         = 20.3; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,sampling_frequency,....
    number_of_time_steps,12347); % synthesize rate random walk

%% Example 4: Error in 'rate_random_walk_coefficient'
rate_random_walk_coefficient = -0.0001; % [unit/s^(3/2)]
sampling_frequency         = 20; % [Hz]
number_of_time_steps       = 1000;

messageText = '';
try
    fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,sampling_frequency,....
        number_of_time_steps,12348); % synthesize rate random walk
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The rate_random_walk_coefficient input must be')); % the error names the input

%% Example 5: Error in 'sampling_frequency'
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = -20; % [Hz]
number_of_time_steps       = 1000;

messageText = '';
try
    fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,sampling_frequency,....
        number_of_time_steps,12348); % synthesize rate random walk
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The sampling_frequency input must be')); % the error names the input

%% Example 6: Error in 'number_of_time_steps'
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = 20; % [Hz]
number_of_time_steps       = 1000.2;

messageText = '';
try
    fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,sampling_frequency,....
        number_of_time_steps,12348); % synthesize rate random walk
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The number_of_time_steps input must be')); % the error names the input

%% Example: The same numbers at every call, with Seed
% Seed: any whole number, 0 or larger; use another one for each signal.
% FigNum: the figure to plot into
rate_random_walk_coefficient = 0.0001;
sampling_frequency = 20;
number_of_time_steps = 1000;

fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient, sampling_frequency, number_of_time_steps, ...
    Seed=5, FigNum=12360);
assert(~isempty(findobj(findall(groot,'Type','figure','Number',12360),'Type','axes')));
