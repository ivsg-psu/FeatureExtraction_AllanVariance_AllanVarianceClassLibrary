%% script_test_fcn_AVAR_avarRateRamp.m
% This script tests 'fcn_AVAR_avarRateRamp'
%
% This script was written on 2021_07_01 by Satya Prasad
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
number_of_time_steps = 2^p+1;
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals

%% Example 1: Regularly Sampled Rate Ramp
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

[~, rate_ramp] = fcn_AVAR_generateRateRamp(rate_ramp_noise_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate rate ramp
% estimate AVAR
avar_estimate = fcn_AVAR_avar(rate_ramp, list_of_correlation_intervals); % Normal
favar_estimate = fcn_AVAR_favar(rate_ramp, list_of_correlation_intervals); % Favar
% actual AVAR
avar_actual = fcn_AVAR_avarRateRamp(rate_ramp_noise_coefficient, ...
    list_of_correlation_time);

fcn_AVAR_plotCompareAvar('Actual',avar_actual,'AVAR',avar_estimate,...
                         list_of_correlation_time,12346); % Plot for AVAR
fcn_AVAR_plotCompareAvar('Actual',avar_actual,'FAVAR',favar_estimate,...
                         list_of_correlation_time,12347); % Plot for AVAR
