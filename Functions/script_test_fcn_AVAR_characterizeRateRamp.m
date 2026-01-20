%% script_test_fcn_AVAR_characterizeRateRamp.m
% This script tests the function 'fcn_AVAR_characterizeRateRamp'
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
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency = 20; % [Hz]
sampling_interval = 1/sampling_frequency; % [seconds]

number_of_time_steps = 20000;

%% Noise generation: Rate Ramp
[rate_ramp_amp, rate_ramp] = fcn_AVAR_synthesizeRateRamp(...
    rate_ramp_noise_coefficient, sampling_frequency, ...
    number_of_time_steps); % synthesize rate ramp

%% Allan variance: Rate Ramp
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:(p-1))'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(rate_ramp, list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: Rate Ramp
est_rate_ramp_noise_coefficient = fcn_AVAR_characterizeRateRamp(avar, ...
    list_of_correlation_time, 12345); % estimate noise coefficient

fprintf('Rate Ramp is synthesized using a noise coefficient of %d\n', rate_ramp_noise_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_rate_ramp_noise_coefficient);
