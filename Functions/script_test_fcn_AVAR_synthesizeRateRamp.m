%% script_test_fcn_AVAR_synthesizeRateRamp.m
% This script tests the function 'fcn_AVAR_synthesizeRateRamp'
%
% Author: Satya Prasad (szm888@psu.edu)
% Updated: 2025/08/23

%% Prepare worksapce
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

%% Example 1: Reference
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20.3; % [Hz]
number_of_time_steps        = 1000;

fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient,sampling_frequency,...
    number_of_time_steps,12345); % synthesize rate ramp

%% Example 2: Increase 'sampling_frequency'
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 40; % [Hz]
number_of_time_steps        = 1000;

fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient,sampling_frequency,...
    number_of_time_steps,12346); % synthesize rate ramp

%% Example 3: Increase 'rate_ramp_noise_coefficient'
rate_ramp_noise_coefficient = 1e-06; % [unit/s^2]
sampling_frequency          = 20.3; % [Hz]
number_of_time_steps        = 1000;

fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient,sampling_frequency,...
    number_of_time_steps,12347); % synthesize rate ramp

%% Example 4: Error in 'rate_ramp_noise_coefficient'
rate_ramp_noise_coefficient = -1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]
number_of_time_steps        = 1000;

fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient,sampling_frequency,...
    number_of_time_steps,12348); % synthesize rate ramp

%% Example 5: Error in 'sampling_frequency'
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = -20; % [Hz]
number_of_time_steps        = 1000;

fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient,sampling_frequency,...
    number_of_time_steps,12349); % synthesize rate ramp

%% Example 6: Error in 'number_of_time_steps'
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]
number_of_time_steps        = 1000.2;

fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient,sampling_frequency,...
    number_of_time_steps,12350); % synthesize rate ramp
