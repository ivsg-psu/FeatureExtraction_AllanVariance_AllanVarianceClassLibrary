%% script_test_fcn_AVAR_characterizeRateRandomWalk.m
% This script tests the function 'fcn_AVAR_characterizeRateRandomWalk'
%
% This script was written on 2021_05_14 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities');

%% Intialization
rng('default') % set random seeds

%% Define constants and parameters
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency = 20; % [Hz]

number_of_time_steps = 20000;

%% Noise generation: Rate Random Walk
[bias_instability, rate_random_walk] = fcn_AVAR_generateRateRandomWalk(...
    rate_random_walk_coefficient, sampling_frequency, number_of_time_steps); % generate rate random walk

%% Allan variance: Rate Random Walk
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(rate_random_walk, list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: Rate Random Walk
end_index = 10;
est_rate_random_walk_coefficient = fcn_AVAR_characterizeRateRandomWalk(avar(1:end_index), ...
    list_of_correlation_time(1:end_index)); % estimate noise coefficient

fprintf('Rate Random Walk is generated using a noise coefficient of %d\n', rate_random_walk_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_rate_random_walk_coefficient);

fcn_AVAR_plotAVAR(avar,list_of_correlation_time,12345)
