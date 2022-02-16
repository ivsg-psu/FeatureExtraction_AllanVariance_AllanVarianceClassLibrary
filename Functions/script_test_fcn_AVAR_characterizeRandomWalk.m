%% script_test_fcn_AVAR_characterizeRandomWalk.m
% This script tests the function 'fcn_AVAR_characterizeRandomWalk'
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
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]

number_of_time_steps = 20000;

%% Noise generation: Random Walk
[random_walk, rate_of_random_walk] = fcn_AVAR_generateRandomWalk(...
    random_walk_coefficient, sampling_frequency, number_of_time_steps); % generate random walk

%% Allan variance: Rate of Random Walk
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(rate_of_random_walk, list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: Random Walk
est_random_walk_coefficient = fcn_AVAR_characterizeRandomWalk(avar, ...
    list_of_correlation_time); % estimate noise coefficient

fprintf('Random Walk is generated using a noise coefficient of %d\n', random_walk_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_random_walk_coefficient);

fcn_AVAR_plotAVAR(avar,list_of_correlation_time,12345);
