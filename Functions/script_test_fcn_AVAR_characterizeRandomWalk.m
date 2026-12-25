%% script_test_fcn_AVAR_characterizeRandomWalk.m
% This script tests the function 'fcn_AVAR_characterizeRandomWalk'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_characterizeRandomWalk
%   % * Added checks of the numbers, which run before the examples

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

%% Number checks
% These run first, in fast mode (-1), so they need no DebugTools.
times = 0.05*2.^(0:6)'; % correlation times [s]
% The AVAR of the rate of a random walk is coefficient^2/time
assert(abs(fcn_AVAR_characterizeRandomWalk(0.025^2./times,times,-1)/0.025-1)<1e-10);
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

%% Define constants and parameters
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]

number_of_time_steps = 20000;

%% Noise generation: Random Walk
[random_walk, rate_of_random_walk] = fcn_AVAR_synthesizeRandomWalk(...
    random_walk_coefficient, sampling_frequency, number_of_time_steps); % synthesize random walk

%% Allan variance: Rate of Random Walk
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-2)'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(rate_of_random_walk, list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: Random Walk
est_random_walk_coefficient = fcn_AVAR_characterizeRandomWalk(avar, ...
    list_of_correlation_time, 12345); % estimate noise coefficient

fprintf('Random Walk is synthesized using a noise coefficient of %d\n', random_walk_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_random_walk_coefficient);
