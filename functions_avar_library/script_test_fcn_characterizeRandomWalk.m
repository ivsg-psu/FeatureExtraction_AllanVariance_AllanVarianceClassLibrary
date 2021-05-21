%% script_test_fcn_characterizeRandomWalk.m
% This script tests the function 'fcn_characterizeRandomWalk'
%
% This script was written on 2021_05_14 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
clear all %#ok<CLALL>
clc

%% Intialization
rng('default') % set random seeds

%% Define constants and parameters
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
mean_white_noise        = 0; % mean of white noise

number_of_time_steps = 20000;

%% Noise generation: Random Walk
[random_walk, rate_of_random_walk] = fcn_generateRandomWalk(...
    random_walk_coefficient, sampling_frequency, mean_white_noise, ...
    number_of_time_steps); % generate random walk

%% Allan variance: Rate of Random Walk
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_avar(rate_of_random_walk, list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: Random Walk
est_random_walk_coefficient = fcn_characterizeRandomWalk(avar, ...
    list_of_correlation_time); % estimate noise coefficient

fprintf('Random Walk is generated using a noise coefficient of %d\n', random_walk_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_random_walk_coefficient);

figure(12345)
plot(list_of_correlation_time, avar)
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance')
xlabel('Correlation Time [s]')
title('Rate of Random Walk')