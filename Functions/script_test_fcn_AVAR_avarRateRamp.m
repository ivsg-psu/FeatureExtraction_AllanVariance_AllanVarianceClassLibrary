%% script_test_fcn_AVAR_avarRateRamp.m
% This script tests 'fcn_AVAR_avarRateRamp'
%
% Author: Satya Prasad
% Updated: 2025/09/20

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities')

%% Intialization
rng('default') % set random seeds

number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
number_of_time_steps = 2^p+1;
list_of_correlation_intervals = 2.^(0:p-1)'; % list of correlation intervals

%% Example 1: Regularly Sampled Rate Ramp
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

[~, rate_ramp] = fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient, ...
    sampling_frequency, number_of_time_steps); % synthesize rate ramp
% estimate AVAR
avar_estimated  = fcn_AVAR_avar(rate_ramp, list_of_correlation_intervals, 12345); % Normal
% actual AVAR
avar_calculated = fcn_AVAR_avarRateRamp(rate_ramp_noise_coefficient, ...
    list_of_correlation_time,12346);

fcn_AVAR_plotCompareAvar('Property',avar_calculated,'Numerical',avar_estimated,...
                         list_of_correlation_time,12347); % Plot for AVAR
