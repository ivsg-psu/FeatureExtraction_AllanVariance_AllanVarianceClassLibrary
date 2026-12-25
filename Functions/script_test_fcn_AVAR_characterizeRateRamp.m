%% script_test_fcn_AVAR_characterizeRateRamp.m
% This script tests the function 'fcn_AVAR_characterizeRateRamp'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_characterizeRateRamp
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
% An exact AVAR, coefficient^2*time^2/2, must give its own coefficient back
assert(abs(fcn_AVAR_characterizeRateRamp(1e-8^2*times.^2/2,times,-1)/1e-8-1)<1e-10);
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
