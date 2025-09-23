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

%% Example 2: Increase 'signal_amplitude'
K = 1; % Should be in the range (1,2)
signal_amplitude = 6;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12346);

%% Example 3: Increase 'signal_frequency'
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 2;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12347);

%% Example 4: Increase 'power_spectral_density'
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = 2*(0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12348);

%% Example 5: Increase 'signal_frequency'
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 40; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12349);

%% Example 6: Increase 'K'
K = 1.5; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12350);

%% Example 7: Error in 'K'
K = 3; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12351);

%% Example 8: Error in 'signal_amplitude'
K = 1; % Should be in the range (1,2)
signal_amplitude = -3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12352);

%% Example 9: Error in 'signal_frequency'
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = -1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12353);

%% Example 10: Error in 'power_spectral_density'
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = -(0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12354);

%% Example 11: Error in 'sampling_frequency'
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = -20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12355);
