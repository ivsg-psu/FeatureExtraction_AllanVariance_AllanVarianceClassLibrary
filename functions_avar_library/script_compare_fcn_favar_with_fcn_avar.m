%% script_compare_fcn_favar_with_fcn_avar.m
% This script compares 'fcn_favar' with 'fcn_avar' on a noise signal 
% (Random Walk + White Noise)
%
% This script was written on 2021_05_15 by Satya Prasad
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

number_of_time_steps = 16385;

%% Noise generation: Random Walk+White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1))';

random_walk = fcn_generateRandomWalk(random_walk_coefficient, ....
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate random walk
white_noise = fcn_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate white noise
noise_signal = random_walk+white_noise; % random walk plus white noise

%% Data trimming and Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
noise_signal = noise_signal(number_of_time_steps-2^p:number_of_time_steps);
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % list of correlation time

%% Allan variance: Compare FAVAR and Normal algorithm
favar = fcn_favar(noise_signal, list_of_correlation_intervals); % calculate allan variance uisng FAVAR algorithm
avar  = fcn_avar(noise_signal, list_of_correlation_intervals); % calculate allan variance using AVAR algorithm

%% Plots for noise, allan variance
%%%%%%%%%% Plot for noise signal
figure(12345)
clf
plot(time_vector, noise_signal)
grid on
xlabel('Time [s]')
ylabel('Measurement')
title('Noise Signal')

%%%%%%%%%% Plot for AVAR
figure(12346)
clf
hold on
plot(list_of_correlation_time, favar, 'r.', 'Markersize', 13)
plot(list_of_correlation_time, avar, 'bo', 'Markersize', 13)
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance')
xlabel('Correlation Time [s]')
legend('FAVAR', 'AVAR', 'Location', 'best')

figure(12347)
clf
plot(list_of_correlation_time, abs(favar-avar))
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Absolute Error')
xlabel('Correlation Time [s]')