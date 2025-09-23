%% script_test_fcn_AVAR_synthesizeWhiteNoise.m
% This script tests the function 'fcn_AVAR_synthesizeWhiteNoise'
%
% Author: Satya Prasad (szm888@psu.edu)
% Updated: 2025/08/22

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

%% Example 1: Reference
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20.3; % [Hz]
number_of_time_steps = 1000;

fcn_AVAR_synthesizeWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,12345); % synthesize white noise

%% Example 2: Increase 'power_spectral_density'
power_spectral_density = 0.005; % PSD of white noise [unit^2-s]
sampling_frequency   = 20.3; % [Hz]
number_of_time_steps = 1000;

fcn_AVAR_synthesizeWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,12346); % synthesize white noise

%% Example 3: Increase 'sampling_frequency'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 40; % [Hz]
number_of_time_steps = 1000;

fcn_AVAR_synthesizeWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,12347); % synthesize white noise

%% Example 4: Error in 'power_spectral_density'
power_spectral_density = -0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;

fcn_AVAR_synthesizeWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,12348); % synthesize white noise

%% Example 5: Error in 'sampling_frequency'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = -20; % [Hz]
number_of_time_steps = 1000;

fcn_AVAR_synthesizeWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,12349); % synthesize white noise

%% Example 6: Error in 'number_of_time_steps'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000.2;

fcn_AVAR_synthesizeWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,12350); % synthesize white noise
