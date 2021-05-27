%% script_test_fcn_AVAR_favarVarianceWithAvarAsMean.m
% This script tests 'fcn_AVAR_favarVarianceWithAvarAsMean' on different type of 
% noise signals
%
% This script was written on 2021_05_15 by Satya Prasad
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

white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate white noise
white_noise = white_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favarVarianceWithAvarAsMean(white_noise, list_of_correlation_intervals, 12345);

%% Example 2: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
mean_white_noise        = 0; % mean of white noise

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate random walk
random_walk = random_walk(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favarVarianceWithAvarAsMean(random_walk, list_of_correlation_intervals, 12346);

%% Example 3: Rate Random Walk
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = 20; % [Hz]
mean_white_noise           = 0; % mean of white noise

rate_random_walk = fcn_AVAR_generateRateRandomWalk(rate_random_walk_coefficient, ...
    sampling_frequency, mean_white_noise, number_of_time_steps);
rate_random_walk = rate_random_walk(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favarVarianceWithAvarAsMean(rate_random_walk, list_of_correlation_intervals, 12347);

%% Example 4: Rate Ramp
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]

rate_ramp = fcn_AVAR_generateRateRamp(rate_ramp_noise_coefficient, ...
    sampling_frequency, number_of_time_steps);
rate_ramp = rate_ramp(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favarVarianceWithAvarAsMean(rate_ramp, list_of_correlation_intervals, 12348);

%% Example 5: Flicker
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
mean_white_noise          = 0; % mean of white noise

flicker_noise = fcn_AVAR_generateFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, mean_white_noise, number_of_time_steps);
flicker_noise = flicker_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favarVarianceWithAvarAsMean(flicker_noise, list_of_correlation_intervals, 12349);

%% Example 6: Error in input 'data'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency   = 20; % [Hz]
mean_white_noise     = 0; % mean of white noise

white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate white noise
fcn_AVAR_favarVarianceWithAvarAsMean([1; white_noise], list_of_correlation_intervals);

%% Example 7: Error in 'correlations_intervals'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency   = 20; % [Hz]
mean_white_noise     = 0; % mean of white noise

white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate white noise
white_noise = white_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favarVarianceWithAvarAsMean(white_noise, [list_of_correlation_intervals; 100]);
