%% script_test_fcn_characterizeRandomWalkirregular.m
% This script tests the function 'fcn_characterizeRandomWalk' for
% irregularly sampled data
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
upsampling_factor       = 25;
ireg_time_vector        = NaN;

number_of_time_steps = 20000;

%% Noise generation: Random Walk
[ireg_random_walk, ireg_time_vector] = ...
    fcn_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, mean_white_noise, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk

%% Allan variance: Rate of Random Walk
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

data_x = ireg_random_walk;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = NaN;
avar = fcn_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time); % calculate allan variance of irregularly sampled data

%% Noise characterization: Random Walk
end_index = 11;
est_random_walk_coefficient = fcn_characterizeRandomWalk(avar(1:end_index), ...
    list_of_correlation_time(1:end_index)); % estimate noise coefficient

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