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
