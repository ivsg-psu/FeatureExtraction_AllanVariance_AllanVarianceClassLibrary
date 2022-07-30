%% script_test_fcn_AVAR_avarQuantization.m
% This script tests 'fcn_AVAR_avarQuantization'
%
% This script was written on 2021_05_28 by Satya Prasad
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
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals

%% Example 1: Quantization Noise
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frquency  = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

[quantization_noise,rate_quantization_noise,quantization_noise_coefficient] = ...
    fcn_AVAR_generateQuantization(K,signal_amplitude,signal_frquency,...
    power_spectral_density,sampling_frequency,number_of_time_steps); % generate quantization noise

% estimate AVAR
avar_estimated  = fcn_AVAR_avar(rate_quantization_noise,list_of_correlation_intervals,12345);
% actual AVAR
avar_calculated = fcn_AVAR_avarQuantization(quantization_noise_coefficient,...
                    list_of_correlation_time,12346);

fcn_AVAR_plotCompareAvar('Calculated',avar_calculated,'Estimated',avar_estimated,...
                         list_of_correlation_time,12347); % Plot for AVAR
