%% script_test_fcn_AVAR_avarRandomWalk.m
% This script tests 'fcn_AVAR_avarRandomWalk'
%
% This script was written on 2021_05_28 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
clear
close all
clc

%% Intialization
rng('default') % set random seeds

number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals

%% Example 1: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
mean_white_noise        = 0; % mean of white noise
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate random walk
% estimate AVAR
avar_estimate = fcn_AVAR_avar(random_walk, list_of_correlation_intervals, 12345);
% actual AVAR
avar_actual   = fcn_AVAR_avarRandomWalk(random_walk_coefficient, list_of_correlation_time, 12346);

figure(12347)
clf
plot(list_of_correlation_time, avar_actual, 'r', 'Linewidth', 1.2)
hold on
plot(list_of_correlation_time, avar_estimate, 'b--', 'Linewidth', 1.2)
grid on
legend('Actual', 'Estimate')
set(gca,'YScale','log')
set(gca,'XScale','log')
ylabel('AVAR')
xlabel('Correlation Time [s]')
title('Random Walk')