%% script_test_fcn_AVAR_avarFlickerNoise.m
% This script tests 'fcn_AVAR_avarFlickerNoise'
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

number_of_time_steps = 2^17+1;
p = floor(log2(number_of_time_steps));
number_of_time_steps = 2^p+1;
list_of_correlation_intervals = 2.^(0:p-3)'; % list of correlation intervals

%% Example 1: Regularly Sampled Flicker Noise
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 200; % [Hz]
list_of_correlation_time  = list_of_correlation_intervals/sampling_frequency;

[bias_instability,flicker_noise] = fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient, ...
    flicker_frequency, sampling_frequency, number_of_time_steps, 12344); % synthesize flicker noise

% estimate AVAR
avar_estimated = fcn_AVAR_avar(flicker_noise, list_of_correlation_intervals, 12345); % Normal
% actual AVAR
avar_calculated = fcn_AVAR_avarFlickerNoise(flicker_noise_coefficient, ...
    list_of_correlation_time,12346);

fcn_AVAR_plotCompareAvar('Property',avar_calculated,'Numerical',avar_estimated,...
                         list_of_correlation_time,12347); % Plot for AVAR
