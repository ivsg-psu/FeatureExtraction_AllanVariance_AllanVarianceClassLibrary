%% script_test_fcn_AVAR_characterizeRateRandomWalk.m
% This script tests the function 'fcn_AVAR_characterizeRateRandomWalk'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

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
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency = 20; % [Hz]

number_of_time_steps = 20000;

%% Noise generation: Rate Random Walk
[bias_instability, rate_random_walk] = fcn_AVAR_synthesizeRateRandomWalk(...
    rate_random_walk_coefficient, sampling_frequency, number_of_time_steps); % synthesize rate random walk

%% Allan variance: Rate Random Walk
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-3)'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(rate_random_walk, list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: Rate Random Walk
est_rate_random_walk_coefficient = fcn_AVAR_characterizeRateRandomWalk(avar, ...
    list_of_correlation_time,12345); % estimate noise coefficient

fprintf('Rate Random Walk is synthesized using a noise coefficient of %d\n', rate_random_walk_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_rate_random_walk_coefficient);
