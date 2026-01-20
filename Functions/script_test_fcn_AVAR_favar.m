%% script_test_fcn_AVAR_favar.m
% This script tests 'fcn_AVAR_favar' on different type of noise signals.
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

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
number_of_time_steps = 2^17+1;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-3)'; % list of correlation intervals

%% Example 1: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]

white_noise = fcn_AVAR_synthesizeWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % synthesize white noise
white_noise = white_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favar(white_noise, list_of_correlation_intervals, 12345);

%% Example 2: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]

random_walk = fcn_AVAR_synthesizeRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % synthesize random walk
random_walk = random_walk(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favar(random_walk, list_of_correlation_intervals, 12346);

%% Example 3: Rate Random Walk
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency           = 20; % [Hz]

[~,rate_random_walk] = fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps);
rate_random_walk = rate_random_walk(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favar(rate_random_walk, list_of_correlation_intervals, 12347);

%% Example 4: Rate Ramp
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]

[~,rate_ramp] = fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient, ...
    sampling_frequency, number_of_time_steps);
rate_ramp = rate_ramp(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favar(rate_ramp, list_of_correlation_intervals, 12348);

%% Example 5: Flicker
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]

[~,flicker_noise] = fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps);
flicker_noise = flicker_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favar(flicker_noise, list_of_correlation_intervals, 12349);

%% Example 6: Error in input 'data'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]

white_noise = fcn_AVAR_synthesizeWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % synthesize white noise
fcn_AVAR_favar([1; white_noise], list_of_correlation_intervals, 12350);

%% Example 7: Error in 'correlations_intervals'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]

white_noise = fcn_AVAR_synthesizeWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % synthesize white noise
white_noise = white_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favar(white_noise, [list_of_correlation_intervals; 100], 12351);
