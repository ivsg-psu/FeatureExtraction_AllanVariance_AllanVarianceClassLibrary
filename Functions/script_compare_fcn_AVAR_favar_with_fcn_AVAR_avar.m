%% script_compare_fcn_AVAR_favar_with_fcn_AVAR_avar.m
% This script compares 'fcn_AVAR_favar' with 'fcn_AVAR_avar' on a noise signal 
% (Random Walk + White Noise)
%
% This script was written on 2021_05_15 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities')

%% Intialization
rng('default') % set random seeds

%% Define constants and parameters
random_walk_coefficient = 0.025; % random walk coefficient [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]

number_of_time_steps = 16385;

%% Noise generation: Random Walk+White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1))';

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ....
    sampling_frequency, number_of_time_steps); % generate random walk
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
noise_signal = random_walk+white_noise; % random walk plus white noise

%% Data trimming and Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
noise_signal = noise_signal(number_of_time_steps-2^p:number_of_time_steps);
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % list of correlation time

%% Allan variance: Compare FAVAR and Normal algorithm
favar = fcn_AVAR_favar(noise_signal, list_of_correlation_intervals); % calculate allan variance uisng FAVAR algorithm
avar  = fcn_AVAR_avar(noise_signal, list_of_correlation_intervals); % calculate allan variance using AVAR algorithm

%% Plots for noise, allan variance
fcn_AVAR_plotNoiseSignal(noise_signal,time_vector,12345); % Plot for noise signal
fcn_AVAR_plotCompareAvar2('FAVAR',favar,'AVAR',avar,list_of_correlation_time,12346); % Plot for AVAR
