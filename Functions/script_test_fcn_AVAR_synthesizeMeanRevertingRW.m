%% script_test_fcn_AVAR_synthesizeMeanRevertingRW.m
% This script tests the function 'fcn_AVAR_synthesizeMeanRevertingRW'
% 
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_synthesizeMeanRevertingRW
%   % * Added checks of the numbers, which run before the examples
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_synthesizeMeanRevertingRW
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
[checkWalk,checkTime] = fcn_AVAR_synthesizeMeanRevertingRW(1,0.3,0.5,100,2e5,-1);
assert(isequal(size(checkWalk),[2e5 1]) && isequal(size(checkTime),[2e5 1]));
% Long-run mean = drift*time constant; variance = diffusion^2*time constant/2
assert(abs(mean(checkWalk)-0.5)<0.03);
assert(abs(var(checkWalk)/(0.3^2/2)-1)<0.15);
% The options Seed and FigNum, by name
checkInputs  = {{100,0.025,0.01,20,1000}};
expectedSums = 1024.286608982727; % from release AVAR_2026_12_25b, with rng(5,'twister')
numOutputs   = 2;
for ithCase = 1:numel(checkInputs)
    theseInputs = checkInputs{ithCase};
    [seeded,seededAgain,otherSeed,seedOldForm,afterRng,emptySeed] = deal(cell(1,numOutputs));
    rng(7,'twister')
    stateBefore = rng;
    [seeded{:}]      = fcn_AVAR_synthesizeMeanRevertingRW(theseInputs{:},'Seed',5,'FigNum',-1);
    [seededAgain{:}] = fcn_AVAR_synthesizeMeanRevertingRW(theseInputs{:},'FigNum',-1,'Seed',5);
    [seedOldForm{:}] = fcn_AVAR_synthesizeMeanRevertingRW(theseInputs{:},-1,'Seed',5);
    [otherSeed{:}]   = fcn_AVAR_synthesizeMeanRevertingRW(theseInputs{:},'Seed',6,'FigNum',-1);
    assert(isequal(rng,stateBefore));                % MATLAB's own numbers are left alone
    assert(isequal(seeded,seededAgain,seedOldForm)); % same seed, same numbers
    assert(~isequal(seeded{1},otherSeed{1}));        % another seed, other numbers
    rng(5,'twister')
    [afterRng{:}] = fcn_AVAR_synthesizeMeanRevertingRW(theseInputs{:},-1);
    assert(isequal(seeded,afterRng));                % as rng(5) and a call without a seed
    rng(5,'twister')
    [emptySeed{:}] = fcn_AVAR_synthesizeMeanRevertingRW(theseInputs{:},'Seed',[],'FigNum',-1);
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
        fcn_AVAR_synthesizeMeanRevertingRW(theseInputs{:},badOptions{ithCase}{:});
    catch ME
        errorID = ME.identifier;
    end
    if ithCase<=6
        assert(strcmp(errorID,'AVAR:synthesizeMeanRevertingRW:badSeed'));
    elseif 7==ithCase
        assert(strcmp(errorID,'AVAR:synthesizeMeanRevertingRW:figNumTwice'));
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
time_constant   = 1;
diffusion_coeff = 0.3;
drift_coeff     = 0.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_synthesizeMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12345); % synthesize mean returning random walk

%% Example 2: Increase 'time_constant'
time_constant   = 2;
diffusion_coeff = 0.3;
drift_coeff     = 0.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_synthesizeMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12346); % synthesize mean reverting random walk

%% Example 3: Increase 'diffusion_coeff'
time_constant   = 1;
diffusion_coeff = 0.6;
drift_coeff     = 0.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_synthesizeMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12347); % synthesize mean reverting random walk

%% Example 4: Increase 'drift_coeff'
time_constant   = 2;
diffusion_coeff = 0.3;
drift_coeff     = 10.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_synthesizeMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12348); % synthesize mean returning random walk

%% Example 5: Error in 'time_constant'
time_constant   = -1;
diffusion_coeff = 0.3;
drift_coeff     = 0.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

messageText = '';
try
    fcn_AVAR_synthesizeMeanRevertingRW(time_constant,diffusion_coeff,...
        drift_coeff,sampling_frequency,number_of_time_steps,12349); % synthesize mean reverting random walk
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The time_constant input must be')); % the error names the input

%% Example 6: Error in 'diffusion_coeff'
time_constant   = 1;
diffusion_coeff = -0.3;
drift_coeff     = 0.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

messageText = '';
try
    fcn_AVAR_synthesizeMeanRevertingRW(time_constant,diffusion_coeff,...
        drift_coeff,sampling_frequency,number_of_time_steps,12350); % synthesize mean reverting random walk
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The diffusion_coeffcient input must be')); % the error names the input

%% Example: The same numbers at every call, with Seed
% Seed: any whole number, 0 or larger; use another one for each signal.
% FigNum: the figure to plot into
time_constant = 100;
diffusion_coefficient = 0.025;
drift_coefficient = 0.01;
sampling_frequency = 20;
number_of_time_steps = 1000;

fcn_AVAR_synthesizeMeanRevertingRW(time_constant, diffusion_coefficient, drift_coefficient, sampling_frequency, number_of_time_steps, ...
    Seed=5, FigNum=12360);
assert(~isempty(findobj(findall(groot,'Type','figure','Number',12360),'Type','axes')));
