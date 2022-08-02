%% script_test_fcn_AVAR_favarI.m
% This script tests the function 'fcn_AVAR_favarI'
%
% This script was written on 2021_05_15 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities')

%% Intialization
rng('default') % set random seeds

number_of_time_steps = 16385; % Length of the data
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals

%% Example 1: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
upsampling_factor      = 25;
ireg_time_vector       = NaN;
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_white_noise, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 12345); % calculate allan variance of irregularly sampled data using FAVAR

%% Example 2: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = NaN;
[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_random_walk, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 12346); % calculate allan variance of irregularly sampled data using FAVAR

%% Example 3: Error in 'data'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
upsampling_factor      = 25;
ireg_time_vector       = NaN;
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_white_noise, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
data = [data; 1];
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 12347); % calculate allan variance of irregularly sampled data using FAVAR

%% Example 4: Error in 'weights'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
upsampling_factor      = 25;
ireg_time_vector       = NaN;
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_white_noise, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
weights = [weights; 1];
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 12348); % calculate allan variance of irregularly sampled data using FAVAR

%% Example 5: Error in 'list_of_correlation_intervals'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
upsampling_factor      = 25;
ireg_time_vector       = NaN;
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_white_noise, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
list_of_correlation_intervals = [list_of_correlation_intervals; 100];
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 12349); % calculate allan variance of irregularly sampled data using FAVAR
