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
