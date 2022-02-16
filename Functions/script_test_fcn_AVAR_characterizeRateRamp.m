%% script_test_fcn_AVAR_characterizeRateRamp.m
% This script tests the function 'fcn_AVAR_characterizeRateRamp'
%
% This script was written on 2021_05_14 by Satya Prasad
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
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency = 20; % [Hz]
sampling_interval = 1/sampling_frequency; % [seconds]

number_of_time_steps = 20000;

%% Noise generation: Rate Ramp
[rate_ramp_amp, rate_ramp] = fcn_AVAR_generateRateRamp(...
    rate_ramp_noise_coefficient, sampling_frequency, ...
    number_of_time_steps); % generate rate ramp

%% Allan variance: Rate Ramp
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(rate_ramp, list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: Rate Ramp
est_rate_ramp_noise_coefficient = fcn_AVAR_characterizeRateRamp(avar, ...
    list_of_correlation_time); % estimate noise coefficient

fprintf('Rate Ramp is generated using a noise coefficient of %d\n', rate_ramp_noise_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_rate_ramp_noise_coefficient);

fcn_AVAR_plotAVAR(avar,list_of_correlation_time,12345);
