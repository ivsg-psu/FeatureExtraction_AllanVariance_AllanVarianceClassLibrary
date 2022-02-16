%% script_test_fcn_AVAR_generateRateRandomWalk.m
% This script tests the function 'fcn_AVAR_generateRateRandomWalk'
%
% This script was written on 2021_05_14 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

%% Example 1: Reference
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = 20; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_generateRateRandomWalk(rate_random_walk_coefficient, sampling_frequency, ....
    number_of_time_steps, 12345); % generate rate random walk

%% Example 2: Increase 'sampling_frequency'
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = 40; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_generateRateRandomWalk(rate_random_walk_coefficient, sampling_frequency, ....
    number_of_time_steps, 12346); % generate rate random walk

%% Example 3: Increase 'rate_random_walk_coefficient'
rate_random_walk_coefficient = 0.0002; % [unit/s^(3/2)]
sampling_frequency         = 20; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_generateRateRandomWalk(rate_random_walk_coefficient, sampling_frequency, ....
    number_of_time_steps, 12347); % generate rate random walk

%% Example 4: Error in 'rate_random_walk_coefficient'
rate_random_walk_coefficient = -0.0001; % [unit/s^(3/2)]
sampling_frequency         = 20; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_generateRateRandomWalk(rate_random_walk_coefficient, sampling_frequency, ....
    number_of_time_steps); % generate rate random walk

%% Example 5: Error in 'sampling_frequency'
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = -20; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_generateRateRandomWalk(rate_random_walk_coefficient, sampling_frequency, ....
    number_of_time_steps); % generate rate random walk

%% Example 6: Error in 'number_of_time_steps'
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = 20; % [Hz]
number_of_time_steps       = 1000.2;

fcn_AVAR_generateRateRandomWalk(rate_random_walk_coefficient, sampling_frequency, ....
    number_of_time_steps); % generate rate random walk
