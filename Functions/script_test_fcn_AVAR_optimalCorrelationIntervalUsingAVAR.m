%% script_test_fcn_AVAR_optimalCorrelationIntervalUsingAVAR.m
% This script provides examples for
% 'fcn_AVAR_optimalCorrelationIntervalUsingAVAR'
%
% This script was written on 2021_05_15 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

%% Define constants and parameters
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = NaN;

number_of_time_steps = 65537;

%% Noise generation: Random Walk+White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1))';

[ireg_random_walk, ireg_time_vector, reg_random_walk] = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk
[ireg_white_noise, ~, reg_white_noise] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise
ireg_noise_signal = ireg_random_walk+ireg_white_noise; % random walk plus white noise (irregularly sampled)
reg_noise_signal  = reg_random_walk+reg_white_noise; % random walk plus white noise (regularly sampled)

%% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % list of correlation time

%% Allan variance: AVAR-I
sampling_interval = 1/sampling_frequency;
min_time = time_vector(1);
max_time = time_vector(end);
ireg_avar = fcn_AVAR_avarI(ireg_noise_signal, ireg_time_vector, ...
    list_of_correlation_time, sampling_interval, min_time, max_time); % calculate allan variance using normal algorithm
fcn_AVAR_optimalCorrelationIntervalUsingAVAR(ireg_avar, ...
                   list_of_correlation_intervals, 12345);

%% Allan variance: FAVAR-I
%%% Data preprocessing into intervals and calculation of weights and average
[input_data, input_weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_noise_signal, ...
    ireg_time_vector, sampling_interval, min_time, max_time);
ireg_favar = fcn_AVAR_favarI(input_data, input_weights, ...
    list_of_correlation_intervals); % calculate allan variance of irregularly sampled data using FAVAR
fcn_AVAR_optimalCorrelationIntervalUsingAVAR(ireg_favar, ...
                   list_of_correlation_intervals, 12346);

%% Allan Variance: AVAR
reg_avar = fcn_AVAR_avar(reg_noise_signal, list_of_correlation_intervals); % calculate allan variance uisng AVAR algorithm
fcn_AVAR_optimalCorrelationIntervalUsingAVAR(reg_avar, ...
                   list_of_correlation_intervals, 12347);

%% Allan Variance: FAVAR
reg_favar = fcn_AVAR_favar(reg_noise_signal, list_of_correlation_intervals); % calculate allan variance uisng FAVAR algorithm
fcn_AVAR_optimalCorrelationIntervalUsingAVAR(reg_favar, ...
                   list_of_correlation_intervals, 12348);

%% Allan Variance: FAVAR Random Walk
reg_favar = fcn_AVAR_favar(reg_random_walk, list_of_correlation_intervals); % calculate allan variance uisng FAVAR algorithm
fcn_AVAR_optimalCorrelationIntervalUsingAVAR(reg_favar, ...
                   list_of_correlation_intervals, 12349);
               
%% Allan Variance: FAVAR White Noise
reg_favar = fcn_AVAR_favar(reg_white_noise, list_of_correlation_intervals); % calculate allan variance uisng FAVAR algorithm
fcn_AVAR_optimalCorrelationIntervalUsingAVAR(reg_favar, ...
                   list_of_correlation_intervals, 12350);