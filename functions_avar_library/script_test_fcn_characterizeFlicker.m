%% script_test_fcn_characterizeFlicker.m
% This script tests the function 'fcn_characterizeFlicker'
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
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
mean_white_noise          = 0; % mean of white noise

number_of_time_steps = 20000;

%% Noise generation: Flicker
[bias_instability, flicker_noise] = fcn_generateFlicker(...
    flicker_noise_coefficient, flicker_frequency, sampling_frequency, ...
    mean_white_noise, number_of_time_steps); % generate flicker

%% Allan variance: Flicker
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_avar(flicker_noise, list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: Flicker
est_flicker_noise_coefficient = fcn_characterizeFlicker(avar, ...
    list_of_correlation_time); % estimate noise coefficient

fprintf('Flicker noise is generated using a noise coefficient of %d\n', flicker_noise_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_flicker_noise_coefficient);

figure(12345)
plot(list_of_correlation_time, avar)
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance')
xlabel('Correlation Time [s]')
title('Flicker Noise')