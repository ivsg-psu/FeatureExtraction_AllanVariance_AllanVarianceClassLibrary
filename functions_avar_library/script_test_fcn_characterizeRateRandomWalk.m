%% script_test_fcn_characterizeRateRandomWalk.m
% This script tests the function 'fcn_characterizeRateRandomWalk'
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
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency = 20; % [Hz]
mean_white_noise   = 0; % mean of white noise

number_of_time_steps = 20000;

%% Noise generation: Rate Random Walk
[bias_instability, rate_random_walk] = fcn_generateRateRandomWalk(...
    rate_random_walk_coefficient, sampling_frequency, mean_white_noise, ...
    number_of_time_steps); % generate rate random walk

%% Allan variance: Rate Random Walk
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_avar(rate_random_walk, list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: Rate Random Walk
end_index = 10;
est_rate_random_walk_coefficient = fcn_characterizeRateRandomWalk(avar(1:end_index), ...
    list_of_correlation_time(1:end_index)); % estimate noise coefficient

fprintf('Rate Random Walk is generated using a noise coefficient of %d\n', rate_random_walk_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_rate_random_walk_coefficient);

figure(12345)
plot(list_of_correlation_time, avar)
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance')
xlabel('Correlation Time [s]')
title('Rate Random Walk')