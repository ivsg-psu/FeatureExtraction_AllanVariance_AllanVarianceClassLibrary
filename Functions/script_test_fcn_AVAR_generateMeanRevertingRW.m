%% script_test_fcn_AVAR_generateMeanRevertingRW.m
% This script tests the function 'fcn_AVAR_generateMeanRevertingRW'
% 
% This script was written on 2022_03_27 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/03/27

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

fcn_AVAR_generateMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12345); % generate mean returning random walk

%% Example 2: Increase 'time_constant'
time_constant   = 2;
diffusion_coeff = 0.3;
drift_coeff     = 0.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_generateMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12346); % generate mean reverting random walk

%% Example 3: Increase 'diffusion_coeff'
time_constant   = 1;
diffusion_coeff = 0.6;
drift_coeff     = 0.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_generateMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12347); % generate mean reverting random walk

%% Example 4: Increase 'drift_coeff'
time_constant   = 2;
diffusion_coeff = 0.3;
drift_coeff     = 10.0;
sampling_frequency   = 100; % [Hz]
number_of_time_steps = 10000;

fcn_AVAR_generateMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps,12348); % generate mean returning random walk
