%% script_test_fcn_AVAR_characterizeQuantization.m
% This script tests the function 'fcn_AVAR_characterizeQuantization'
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
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frquency  = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 16385;

%% Noise generation: Quantization Noise
[quantization_noise,rate_quantization_noise,quantization_noise_coefficient] = ...
    fcn_AVAR_generateQuantization(K,signal_amplitude,signal_frquency,...
    power_spectral_density,sampling_frequency,number_of_time_steps);

%% Allan variance: Quantization Noise
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(rate_quantization_noise,list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: Quantization Noise
est_quantization_noise_coefficient = fcn_AVAR_characterizeQuantization(avar, ...
                                     list_of_correlation_time); % estimate noise coefficient

fprintf('True quantization noise coeffecient is %d\n', quantization_noise_coefficient)
fprintf('Estimated quantization noise coefficient is %d\n', est_quantization_noise_coefficient);

fcn_AVAR_plotAVAR(avar,list_of_correlation_time,12345);
