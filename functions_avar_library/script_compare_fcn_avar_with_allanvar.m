%% script_compare_fcn_avar_with_allanvar.m
% This script compares 'fcn_avar' with 'allanvar' on a noise signal 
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
random_walk_coefficient = 0.025; % random walk coefficient [unit/sqrt(s)]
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

%% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % list of correlation time

%% Allan variance: Compare Normal and MATLAB algorithm
custom_avar = fcn_avar(noise_signal, list_of_correlation_intervals); % calculate allan variance uisng Custom Function
matlab_avar = allanvar(noise_signal, list_of_correlation_intervals); % calculate allan variance using Inbuilt Function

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
plot(list_of_correlation_time, custom_avar, 'r.', 'Markersize', 13)
plot(list_of_correlation_time, matlab_avar, 'bo', 'Markersize', 13)
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance')
xlabel('Correlation Time [s]')
legend('Custom', 'Inbuilt', 'Location', 'best')
% title('Allan Variance')

figure(12347)
clf
plot(list_of_correlation_time, abs(custom_avar-matlab_avar))
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Absolute Error')
xlabel('Correlation Time [s]')