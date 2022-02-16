%% script_test_fcn_AVAR_movingAverage.m
% This script tests 'fcn_AVAR_movingAverage' on sample data
%
% This script was written on 2022_02_16 by Satya Prasad
% Questions or comments? szm888@psu.edu
% 

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Functions')

%% Define inputs and parameters
rng('default') % set random seeds
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.03; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 16385;
window_length           = 64;

%% Noise generation: Random Walk+White Noise
time_vector = (0:number_of_time_steps-1)'/sampling_frequency;
% generate white noise
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
              sampling_frequency, number_of_time_steps);
% generate random walk
random_walk = fcn_AVAR_generateRandomWalk(...
    random_walk_coefficient, sampling_frequency, number_of_time_steps);
noise_signal = white_noise+random_walk;

%% Estimate moving average of the data
moving_average = fcn_AVAR_movingAverage(noise_signal, window_length);

%% Plots
mag_lb = min(noise_signal);
mag_ub = max(noise_signal);
mag_range = mag_ub-mag_lb;

figure(12345)
clf
plot(time_vector,noise_signal,'b')
hold on
plot(time_vector,random_walk,'g','Linewidth',1.2)
plot(time_vector,moving_average,'r--','Linewidth',1.6)
grid on
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',13)
xlabel('Time $[s]$','Interpreter','latex','FontSize',13)
legend('Raw Data','True','Estimate','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;
xlim([time_vector(1) time_vector(end)])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
