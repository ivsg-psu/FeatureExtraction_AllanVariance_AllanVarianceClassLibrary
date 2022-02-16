%% script_test_fcn_AVAR_generateFlicker.m
% This script tests 'fcn_AVAR_generateFlicker'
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
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_generateFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps, 12345); % generate flicker noise

%% Example 2: Increase 'sampling_frequency'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 40; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_generateFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps, 12346); % generate flicker noise

%% Example 3: Increase 'flicker_frequency'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.02; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_generateFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps, 12347); % generate flicker noise

%% Example 4: Increase 'flicker_noise_coefficient'
flicker_noise_coefficient = 0.0448; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_generateFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps, 12348); % generate flicker noise

%% Example 5: Error in 'flicker_noise_coefficient'
flicker_noise_coefficient = -0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_generateFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps); % generate flicker noise

%% Example 6: Error in 'flicker_frequency'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = -0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_generateFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps); % generate flicker noise

%% Example 7: Error in 'sampling_frequency'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = -20; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_generateFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps); % generate flicker noise

%% Example 8: Error in 'number_of_time_steps'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000.2;

fcn_AVAR_generateFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps); % generate flicker noise
