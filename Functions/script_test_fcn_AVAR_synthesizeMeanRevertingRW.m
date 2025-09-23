%% script_test_fcn_AVAR_synthesizeMeanRevertingRW.m
% This script tests the function 'fcn_AVAR_synthesizeMeanRevertingRW'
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
time_constant   = 1;
diffusion_coeff = 0.3;
drift_coeff     = 0.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_synthesizeMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12345); % synthesize mean returning random walk

%% Example 2: Increase 'time_constant'
time_constant   = 2;
diffusion_coeff = 0.3;
drift_coeff     = 0.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_synthesizeMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12346); % synthesize mean reverting random walk

%% Example 3: Increase 'diffusion_coeff'
time_constant   = 1;
diffusion_coeff = 0.6;
drift_coeff     = 0.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_synthesizeMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12347); % synthesize mean reverting random walk

%% Example 4: Increase 'drift_coeff'
time_constant   = 2;
diffusion_coeff = 0.3;
drift_coeff     = 10.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_synthesizeMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12348); % synthesize mean returning random walk

%% Example 5: Error in 'time_constant'
time_constant   = -1;
diffusion_coeff = 0.3;
drift_coeff     = 0.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_synthesizeMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12349); % synthesize mean reverting random walk

%% Example 6: Error in 'diffusion_coeff'
time_constant   = 1;
diffusion_coeff = -0.3;
drift_coeff     = 0.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_synthesizeMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12350); % synthesize mean reverting random walk
