%% script_test_fcn_AVAR_avar.m
% This script tests 'fcn_AVAR_avar' on different type of noise signals
%
% This script was written on 2021_05_14 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals

%% Example 1: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]

white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
fcn_AVAR_avar(white_noise, list_of_correlation_intervals, 12345);

%% Example 2: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate random walk
fcn_AVAR_avar(random_walk, list_of_correlation_intervals, 12346);

%% Example 3: Rate Random Walk
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency           = 20; % [Hz]

[~,rate_random_walk] = fcn_AVAR_generateRateRandomWalk(rate_random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate rate random walk
fcn_AVAR_avar(rate_random_walk, list_of_correlation_intervals, 12347);

%% Example 4: Rate Ramp
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]

[~,rate_ramp] = fcn_AVAR_generateRateRamp(rate_ramp_noise_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate rate ramp
fcn_AVAR_avar(rate_ramp, list_of_correlation_intervals, 12348);

%% Example 5: Flicker
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]

[~,flicker_noise] = fcn_AVAR_generateFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps); % generate flicker
fcn_AVAR_avar(flicker_noise, list_of_correlation_intervals, 12349);

%% Example 6: Mean Reverting Random Walk
time_constant   = 1;
diffusion_coeff = 0.3;
drift_coeff     = 0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

mean_reverting_rw = fcn_AVAR_generateMeanRevertingRW(time_constant,...
    diffusion_coeff,drift_coeff,sampling_frequency,number_of_time_steps); % generate mean returning random walk
fcn_AVAR_avar(mean_reverting_rw,list_of_correlation_intervals,12350);

%% Example 7: Error in input 'data'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]

white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
data = [white_noise, white_noise];
fcn_AVAR_avar(data, list_of_correlation_intervals);

%% Example 8: Error in 'list_of_correlations_intervals'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]

white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
list_of_correlation_intervals = [list_of_correlation_intervals, list_of_correlation_intervals];
fcn_AVAR_avar(white_noise, list_of_correlation_intervals);
