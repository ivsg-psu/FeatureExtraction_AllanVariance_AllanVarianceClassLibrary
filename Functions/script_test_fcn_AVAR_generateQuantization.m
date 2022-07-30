%% script_test_fcn_AVAR_avarQuantization.m
% This script tests 'fcn_AVAR_avarQuantization'
%
% This function was written on 2021_05_14 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

%% Example 1: Reference
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_generateQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12345);
