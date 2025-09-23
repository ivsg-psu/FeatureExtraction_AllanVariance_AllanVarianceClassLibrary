%% script_test_fcn_AVAR_synthesizeFlicker.m
% This script tests 'fcn_AVAR_synthesizeFlicker'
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
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20.3; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,12345); % synthesize flicker noise

%% Example 2: Increase 'sampling_frequency'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 40; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,12346); % synthesize flicker noise

%% Example 3: Increase 'flicker_frequency'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.02; % [Hz]
sampling_frequency        = 20.3; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,12347); % synthesize flicker noise

%% Example 4: Increase 'flicker_noise_coefficient'
flicker_noise_coefficient = 0.0448; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20.3; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,12348); % synthesize flicker noise

%% Example 5: Error in 'flicker_noise_coefficient'
flicker_noise_coefficient = -0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,12349); % synthesize flicker noise

%% Example 6: Error in 'flicker_frequency'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = -0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,12350); % synthesize flicker noise

%% Example 7: Error in 'sampling_frequency'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = -20; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,12351); % synthesize flicker noise

%% Example 8: Error in 'number_of_time_steps'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000.2;

fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,12352); % synthesize flicker noise
