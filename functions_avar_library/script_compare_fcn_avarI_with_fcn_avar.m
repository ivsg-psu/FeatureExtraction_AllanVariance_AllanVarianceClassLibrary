%% script_compare_fcn_avarI_with_fcn_avar.m
% This script compares 'fcn_avarI' with 'fcn_avar' on a noise signal 
% (Random Walk + White Noise)
%
% This script was written on 2021_05_14 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

%% Define constants and parameters
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
mean_white_noise        = 0; % mean of white noise
upsampling_factor       = 25;
ireg_time_vector        = NaN;

number_of_time_steps = 50000;

%% Noise generation: Random Walk+White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1))';

[ireg_random_walk, ireg_time_vector, reg_random_walk] = ...
    fcn_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, mean_white_noise, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk
[ireg_white_noise, ~, reg_white_noise] = ...
    fcn_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise
reg_noise_signal  = reg_random_walk+reg_white_noise; % random walk plus white noise (regularly sampled)
ireg_noise_signal = ireg_random_walk+ireg_white_noise; % random walk plus white noise (irregularly sampled)

%% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % list of correlation time

%% Allan variance: Compare AVAR of irregularly and regularly sampled data
ireg_avar = fcn_avarI(ireg_noise_signal, ireg_time_vector, ...
    list_of_correlation_time, (1/sampling_frequency), time_vector(1), ...
    NaN); % calculate allan variance of irregularly sampled data
reg_avar  = fcn_avar(reg_noise_signal, list_of_correlation_intervals); % calculate allan variance of regularly sampled data

%% Plots for noise, allan variance
%%%%%%%%%% Plot for noise signal
figure(12345)
clf
plot(ireg_time_vector, ireg_noise_signal)
grid on
xlabel('Time [s]')
ylabel('Measurement')
title('Noise Signal')

%%%%%%%%%% Plot for AVAR
figure(12346)
clf
hold on
plot(list_of_correlation_time, ireg_avar, 'r.', 'Markersize', 13)
plot(list_of_correlation_time, reg_avar, 'bo', 'Markersize', 13)
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance')
xlabel('Correlation Time [s]')
legend('AVAR-I', 'AVAR')
% title('Allan Variance')

figure(12347)
clf
plot(list_of_correlation_time, abs(ireg_avar-reg_avar))
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Absolute Error')
xlabel('Correlation Time [s]')