%% script_test_fcn_AVAR_characterizeFlicker.m
% This script tests the function 'fcn_AVAR_characterizeFlicker'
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
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]

number_of_time_steps = 20000;

%% Noise generation: Flicker
[bias_instability, flicker_noise] = fcn_AVAR_synthesizeFlicker(...
    flicker_noise_coefficient, flicker_frequency, sampling_frequency, ...
    number_of_time_steps); % synthesize flicker

%% Allan variance: Flicker
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-1)'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(flicker_noise, list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: Flicker
est_flicker_noise_coefficient = fcn_AVAR_characterizeFlicker(avar, ...
    list_of_correlation_time, 12345); % estimate noise coefficient

fprintf('Flicker noise is synthesized using a noise coefficient of %d\n', flicker_noise_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_flicker_noise_coefficient);
