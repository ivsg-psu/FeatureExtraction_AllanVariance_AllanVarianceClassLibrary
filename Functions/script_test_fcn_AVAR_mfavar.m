%% script_test_fcn_AVAR_mfavar.m
% This script tests 'fcn_AVAR_mfavar' on different type of noise signals
%
% This script was written on 2021_07_08 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
clear
close all
clc

%% Intialization
rng('default') % set random seeds

number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals

%% Example 1: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency   = 20; % [Hz]
mean_white_noise     = 0; % mean of white noise

white_noise1 = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate white noise
white_noise2 = fcn_AVAR_generateWhiteNoise(2*power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate white noise
white_noise3 = fcn_AVAR_generateWhiteNoise(3*power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate white noise
white_noise = [white_noise1, white_noise2, white_noise3];
fcn_AVAR_mfavar(white_noise, list_of_correlation_intervals, 12345);

%% Example 2: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]

random_walk1 = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate random walk
random_walk2 = fcn_AVAR_generateRandomWalk(2*random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate random walk
random_walk3 = fcn_AVAR_generateRandomWalk(3*random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate random walk
random_walk = [random_walk1, random_walk2, random_walk3];
fcn_AVAR_mfavar(random_walk, list_of_correlation_intervals, 12346);

%% Example 3: Rate Random Walk
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = 20; % [Hz]

[~,rate_random_walk1] = fcn_AVAR_generateRateRandomWalk(rate_random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate rate random walk
[~,rate_random_walk2] = fcn_AVAR_generateRateRandomWalk(2*rate_random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate rate random walk
[~,rate_random_walk3] = fcn_AVAR_generateRateRandomWalk(3*rate_random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate rate random walk
rate_random_walk = [rate_random_walk1, rate_random_walk2, rate_random_walk3];
fcn_AVAR_mfavar(rate_random_walk, list_of_correlation_intervals, 12347);

%% Example 4: Rate Ramp
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]

[~,rate_ramp1] = fcn_AVAR_generateRateRamp(rate_ramp_noise_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate rate ramp
[~,rate_ramp2] = fcn_AVAR_generateRateRamp(2*rate_ramp_noise_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate rate ramp
[~,rate_ramp3] = fcn_AVAR_generateRateRamp(3*rate_ramp_noise_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate rate ramp
rate_ramp = [rate_ramp1, rate_ramp2, rate_ramp3];
fcn_AVAR_mfavar(rate_ramp, list_of_correlation_intervals, 12348);

%% Example 5: Flicker
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]

[~,flicker_noise1] = fcn_AVAR_generateFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps); % generate flicker
[~,flicker_noise2] = fcn_AVAR_generateFlicker(2*flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps); % generate flicker
[~,flicker_noise3] = fcn_AVAR_generateFlicker(3*flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps); % generate flicker
flicker_noise = [flicker_noise1, flicker_noise2, flicker_noise3];
fcn_AVAR_mfavar(flicker_noise, list_of_correlation_intervals, 12349);
