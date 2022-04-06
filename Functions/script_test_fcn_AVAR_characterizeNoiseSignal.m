%% script_test_fcn_AVAR_characterizeNoiseSignal.m
% This script tests the function 'fcn_AVAR_characterizeNoiseSignal'
%
% This script was written on 2022_04_06 by Satya Prasad
% Questions or comments? szm888@psu.edu

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities');

%% Intialization
rng('default') % set random seeds

%% White Noise
% Define constants and parameters
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 20000;
noise_type             = {'wn'};

% Noise generation: White Noise
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
              sampling_frequency, number_of_time_steps); % generate white noise

% Allan variance: White Noise
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(white_noise, list_of_correlation_intervals); % calculate allan variance

% Noise characterization: White Noise
est_power_spectral_density = fcn_AVAR_characterizeNoiseSignal(avar, ...
                             list_of_correlation_time, noise_type); % estimate noise coefficient

fprintf('White noise is generated using a noise coefficient of %d\n', power_spectral_density)
fprintf('Estimated noise coefficient is %d\n\n', est_power_spectral_density{1,1});

%% Random Walk
% Define constants and parameters
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 20000;
noise_type              = {'rw'};

% Noise generation: Random Walk
random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ...
              sampling_frequency, number_of_time_steps); % generate random walk

% Allan variance: Random Walk
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(random_walk, list_of_correlation_intervals); % calculate allan variance

% Noise characterization: Random Walk
est_random_walk_coefficient = fcn_AVAR_characterizeNoiseSignal(avar, ...
                              list_of_correlation_time, noise_type); % estimate noise coefficient

fprintf('Random Walk is generated using a noise coefficient of %d\n', random_walk_coefficient)
fprintf('Estimated noise coefficient is %d\n\n', est_random_walk_coefficient{2,1});

%% Flicker Noise
% Define constants and parameters
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 20000;
noise_type                = {'fn'};

% Noise generation: Flicker
[~, flicker_noise] = fcn_AVAR_generateFlicker(flicker_noise_coefficient, ...
    flicker_frequency, sampling_frequency, number_of_time_steps); % generate flicker

% Allan variance: Flicker
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(flicker_noise, list_of_correlation_intervals); % calculate allan variance

% Noise characterization: Flicker
est_flicker_noise_coefficient = fcn_AVAR_characterizeNoiseSignal(avar, ...
                                list_of_correlation_time, noise_type); % estimate noise coefficient

fprintf('Flicker noise is generated using a noise coefficient of %d\n', flicker_noise_coefficient)
fprintf('Estimated noise coefficient is %d\n\n', est_flicker_noise_coefficient{3,1});
