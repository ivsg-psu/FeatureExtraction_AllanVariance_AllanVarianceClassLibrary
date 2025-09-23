%% script_test_fcn_AVAR_synthesizeRateRandomWalk.m
% This script tests the function 'fcn_AVAR_synthesizeRateRandomWalk'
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
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = 20.3; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,sampling_frequency,....
    number_of_time_steps,12345); % synthesize rate random walk

%% Example 2: Increase 'sampling_frequency'
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = 40; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,sampling_frequency,....
    number_of_time_steps,12346); % synthesize rate random walk

%% Example 3: Increase 'rate_random_walk_coefficient'
rate_random_walk_coefficient = 0.0002; % [unit/s^(3/2)]
sampling_frequency         = 20.3; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,sampling_frequency,....
    number_of_time_steps,12347); % synthesize rate random walk

%% Example 4: Error in 'rate_random_walk_coefficient'
rate_random_walk_coefficient = -0.0001; % [unit/s^(3/2)]
sampling_frequency         = 20; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,sampling_frequency,....
    number_of_time_steps,12348); % synthesize rate random walk

%% Example 5: Error in 'sampling_frequency'
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = -20; % [Hz]
number_of_time_steps       = 1000;

fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,sampling_frequency,....
    number_of_time_steps,12349); % synthesize rate random walk

%% Example 6: Error in 'number_of_time_steps'
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency         = 20; % [Hz]
number_of_time_steps       = 1000.2;

fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,sampling_frequency,....
    number_of_time_steps,12350); % synthesize rate random walk
