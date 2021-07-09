%% script_compare_fcn_AVAR_mfavar_with_fcn_AVAR_mavar.m
% This script compares 'fcn_AVAR_mfavar' with 'fcn_AVAR_mavar' on a 
% 3-dimensional noise signal (Random Walk + White Noise)
%
% This script was written on 2021_07_08 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
clear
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

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ....
    sampling_frequency, number_of_time_steps); % generate random walk
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate white noise
noise_signal1 = random_walk+white_noise; % random walk plus white noise
random_walk = fcn_AVAR_generateRandomWalk(2*random_walk_coefficient, ....
    sampling_frequency, number_of_time_steps); % generate random walk
white_noise = fcn_AVAR_generateWhiteNoise(2*power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate white noise
noise_signal2 = random_walk+white_noise; % random walk plus white noise
random_walk = fcn_AVAR_generateRandomWalk(3*random_walk_coefficient, ....
    sampling_frequency, number_of_time_steps); % generate random walk
white_noise = fcn_AVAR_generateWhiteNoise(3*power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate white noise
noise_signal3 = random_walk+white_noise; % random walk plus white noise
noise_signal = [noise_signal1, noise_signal2, noise_signal3];

%% Data trimming and Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
noise_signal = noise_signal(number_of_time_steps-2^p:number_of_time_steps,:);
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % list of correlation time

%% Allan variance: Compare FAVAR and Normal algorithm
mfavar = fcn_AVAR_mfavar(noise_signal, list_of_correlation_intervals); % calculate allan variance uisng FAVAR algorithm
mavar  = fcn_AVAR_mavar(noise_signal, list_of_correlation_intervals); % calculate allan variance using AVAR algorithm

%% Plots for noise, allan variance
fcn_AVAR_plotCompareAvar('MFAVAR',mfavar,'MAVAR',mavar,list_of_correlation_time,12346); % Plot for AVAR
