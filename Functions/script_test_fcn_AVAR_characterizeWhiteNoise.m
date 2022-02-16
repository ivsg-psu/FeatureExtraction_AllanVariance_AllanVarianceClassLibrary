%% script_test_fcn_AVAR_characterizeWhiteNoise.m
% This script tests the function 'fcn_AVAR_characterizeWhiteNoise'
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
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 20000;

%% Noise generation: White Noise
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
              sampling_frequency, number_of_time_steps); % generate white noise

%% Allan variance: White Noise
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(white_noise, list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: White Noise
est_power_spectral_density = fcn_AVAR_characterizeWhiteNoise(avar, ...
                             list_of_correlation_time); % estimate noise coefficient

fprintf('White noise is generated using a noise coefficient of %d\n', power_spectral_density)
fprintf('Estimated noise coefficient is %d\n', est_power_spectral_density);

fcn_AVAR_plotAVAR(avar,list_of_correlation_time,12345);
