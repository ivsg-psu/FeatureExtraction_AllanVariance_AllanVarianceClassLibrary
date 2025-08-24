%% script_test_fcn_AVAR_synthesizeQuantization.m
% This script tests 'fcn_AVAR_synthesizeQuantization'
%
% Author: Satya Prasad (szm888@psu.edu)
% Updated: 2025/08/23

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
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12345);

%% Example 2: Increase signal amplitude
K = 1; % Should be in the range (1,2)
signal_amplitude = 6;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12346);

%% Example 3: Increase signal frequency
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 2;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12347);

%% Example 4: Increase power spectral density
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = 2*(0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12348);

%% Example 5: Increase sampling frequency
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 2*20; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12349);

%% Example 6: Increase K
K = 1.5; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12350);

%% Example 7: Error in K
K = 3; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12351);
