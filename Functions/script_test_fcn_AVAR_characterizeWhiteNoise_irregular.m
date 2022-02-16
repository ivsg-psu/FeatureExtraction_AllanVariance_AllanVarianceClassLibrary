%% script_test_fcn_AVAR_characterizeWhiteNoise_irregular.m
% This script tests the function 'fcn_AVAR_characterizeWhiteNoise' for
% characterizing irregularly sampled white noise
%
% This script was written on 2022_02_07 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities');

%% Intialization
rng('default') % set random seeds

%% Define constants and parameters
power_spectral_density = 0.003; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
sampling_interval      = 1/sampling_frequency;
upsampling_factor      = 25;
ireg_time_vector       = NaN;

number_of_time_steps   = 20000;

%% Noise generation: White Noise
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise

%% Allan variance: White Noise
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

data_x = ireg_white_noise;
data_t = ireg_time_vector;
min_time = NaN;
max_time = NaN;
avar = fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 12345); % calculate allan variance of irregularly sampled data

%% Noise characterization: White Noise
est_power_spectral_density = fcn_AVAR_characterizeWhiteNoise(avar, ...
                             list_of_correlation_time); % estimate noise coefficient

fprintf('White noise is generated using a noise coefficient of %d\n', power_spectral_density)
fprintf('Estimated noise coefficient is %d\n', est_power_spectral_density);

fcn_AVAR_plotAVAR(avar,list_of_correlation_time,12345);
