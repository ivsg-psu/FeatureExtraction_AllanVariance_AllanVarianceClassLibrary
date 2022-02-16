%% script_test_fcn_AVAR_plotAVAR.m
% This script tests 'fcn_AVAR_plotAVAR' on AVAR of white noise
%
% This script was written on 2022_02_16 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Functions')

%% Intialization
rng('default') % set random seeds

%% Plot AVAR of White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 2^14+1;

% generate white noise
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); 

% estimate avar
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;
wn_avar = fcn_AVAR_avar(white_noise, list_of_correlation_intervals);

% Plot AVAR
fcn_AVAR_plotAVAR(wn_avar,list_of_correlation_time,12345)
