%% script_test_fcn_AVAR_avarRateRamp.m
% This script tests 'fcn_AVAR_avarRateRamp'
%
% This script was written on 2021_07_01 by Satya Prasad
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
avar_estimated  = fcn_AVAR_avar(rate_ramp, list_of_correlation_intervals); % Normal
% actual AVAR
avar_calculated = fcn_AVAR_avarRateRamp(rate_ramp_noise_coefficient, ...
    list_of_correlation_time,12345);

fcn_AVAR_plotCompareAvar('Calculated',avar_calculated,'Estimated',avar_estimated,...
                         list_of_correlation_time,12346); % Plot for AVAR
